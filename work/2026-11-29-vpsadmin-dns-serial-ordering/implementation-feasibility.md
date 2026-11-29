# Concrete DNS publication implementation seams

B3, `implementer1`, ready for architect/lead acceptance. Proposal only at fixed
vpsAdmin **426c87cabd524bb37f37d9f2aa80b1eb35fcd601**, read from the canonical
bare repository. Reuses accepted [B2](multi-primary-feasibility.md); no broad
re-inventory. Only this file changed; no application edits, tests, builds,
production access, index operations, commits or lifecycle actions. Identity and
retained roster reverified; capacity confirmed after B2 acceptance. Architect0
owns D4 and the final schema/defaults.

## One command per target and its API insertion point

Add one capability-gated `Transactions::DnsServerZone::Publish` / node
`Commands::DnsServerZone::Publish` handle. Each target gets one command batching
its authorized operations, canonical JSON/zone commit and required BIND reload.
Its rollback applies the authorized inverse and reloads through the separately
reserved inverse publication. Existing individual mutation/reload handles remain
for drained legacy work; they must not be a fallback for new grouped work.

Add a bounded `append_dns_publication(zone, targets:, operations:, inverse:)`
helper to `TransactionChain`. Replace the mutation-plus-all-primary-reloads loop
with that helper, e.g. `api/models/transaction_chains/dns_zone/create_record.rb:40-59`
and `unset_reverse_record.rb:35-54`; leave their following confirmation NoOp
outside the group. This is one logical zone delta, with the complete target set,
not one group per primary or one group per entire parent chain.

`TransactionChain.fire2` already encloses preparation in a DB transaction
(`api/models/transaction_chain.rb:73-111`). `use_in`/`use_chain` flatten nested work
into `dst_chain` and carry the last transaction ID (`:138-164,383-400`). Group
owner is therefore `dst_chain.id`. Each nested same-zone mutation calls the
helper separately; G1 and G2 remain distinct contiguous groups. Do not infer
boundaries from a nested chain's identity or completion.

```ruby
# Inside the existing root preparation transaction; illustrative new helper
take_publication_order_row_once_for_dst_chain!  # held until DB commit
targets = stable_target_list(targets)
state = lock_zone_publication_state(zone.canonical_name)
group = reserve_forward(state, parent: dst_chain, count: targets.size,
                        batch: root_batch_no) # predecessor = old tail
targets.each_with_index do |target, member|
  append_t(Transactions::DnsServerZone::Publish,
           kwargs: { target:, group:, member:, targets:, operations:, inverse: })
end
```

The helper must reject overlapping groups/`append_to` branches across its body;
ordinary `append_t` keeps the existing chain-local dependency. `do_append`
already centralizes append options and destination ownership (`:496-511`).
No new chain-lifetime resource admission lock is needed.

## Concrete relational shape, reusing transaction members

This is a feasible compact shape for the selected design, not an assertion that
every listed column is mathematically indispensable:

- `dns_publication_order`: singleton row, `next_batch_no`. Lock only during the
  root's preparation batch or one rollback reservation batch.
- `dns_zone_publication_states`: stable canonical `zone_name` unique key,
  `head_id`, `tail_id`, `last_serial`, `committed_id`. Retain through zone deletion
  to avoid treating a recreated DNS name as a fresh serial history. Putting all
  of this on `dns_zones` alone loses it when that model is finally deleted.
- `dns_publications`: `zone_state_id`, `transaction_chain_id`, `predecessor_id`,
  `inverse_of_id` nullable, `direction`, `batch_no`, `position`, `state`,
  `effective_serial` nullable, `base_publication_id` nullable, `member_count`,
  and canonical `content_digest` when established. State values: queued, active,
  complete, canceled, blocked. Inverse rows reference original forward groups.
- Add `transactions.dns_publication_id` and `dns_member_index`. This pointer
  always identifies the original forward group. Reverse scheduling finds its
  unique inverse row; no second set of command rows or ACK table is required.

Indexes: unique canonical zone name; unique `(dns_publication_id,dns_member_index)`;
publication `(transaction_chain_id,direction,state)` for cancellation/reservation;
unique `inverse_of_id` for idempotent one-time inverse reservation; indexed
`predecessor_id` for head advancement (one successor in each retained zone list).
Existing transaction node/done/dependency indexes remain
(`api/db/schema.rb:1924-1947`). Parent/group/zone foreign references must not
cascade away retained history or authentication.

Only the zone head runs. **Do not** use `predecessor.state IN (complete,canceled)`
alone: active G1 → canceled G2 → G3 would let G3 jump over G1. Completion advances
head along successor links, skipping canceled groups; canceling a non-head
does not bypass an unfinished predecessor. Tail reservation and head advancement
serialize on the zone-state row. `committed_id`/base identify the last actual
common version, excluding canceled groups.

## Signed grouped input is enough after a legacy drain

No separate manifest or runtime signer is needed under D4's explicit DB trust
boundary. Put the following in each new Publish command's existing signed
`input`: protocol version, group ID, canonical zone/name/ID, member ordinal,
complete target roster and count, forward predecessor, forward/inverse operation
lists, and a named policy delegating common serial allocation and inverse-tail
reservation to the publication tables. Include allowed directions and forbid
keep-going/irreversible overrides for grouped Publish.

`Transaction.fire_chained` signs all command parameters with the current signer
(`api/models/transaction.rb:159-176`). Its unconditional initial save is **after**
signing; a row ID exists earlier only when the confirmation block staged/saved
the row (`:145-147`). Thus use `(group_id,member_index)` as the signed member key,
or deliberately add staging before signing. Do not assume `t.id` is always
available. The node verifies these fields against the relational mapping after
the existing signature check and before effects (`command.rb:41-68,491-496`).

The inverse's future row ID/predecessor cannot be fixed in the original bytes.
Authorize the narrow rule: inverse-of this forward group, same zone/targets and
signed inverse operations, appended at the canonical current tail. The node
checks that relation and obtains the one allocated effective serial from trusted
DB state. This authenticates delegation, not an independently signed runtime
serial. Require a non-null valid signature for the new handle; current generic
code skips verification when signature is absent.

Drain old pending DNS work, upgrade every executor, then enable the new handle
and grouped preparation. No adoption service is necessary for that lane. Keep
grouped input/signature rows through parent closure: change
`command.rb:219-223` to clear signatures only for legacy/non-grouped rows.
Otherwise fatal recovery loses authentication. Generic cleanup/resolve must not
erase the publication witness or release a blocked head.

## Scheduler and execution hooks

Extend `Daemon#select_commands` in both forward branches and the reverse branch
(`daemon.rb:213-274`) with an additional gate **before LIMIT**:

```text
existing ordinary eligibility
AND (ungrouped OR
     direction_publication.id = zone_state.head_id
     AND direction_publication.state IN (queued, active))
```

For forward, direction publication is the row referenced by the transaction.
For reverse, it is `inverse_of_id = transaction.dns_publication_id`. Keep ordinary
`depends_on_id` untouched. Existing reverse traversal is not safe for foreign
edges, as B2 established. `Command#execute`, after signature verification, then
rechecks parent direction/member eligibility under a short DB transaction:

```text
start(group, member, direction):
  lock zone state, group, parent in the agreed order
  if no longer head/eligible: defer with no transaction result/progress update
  if queued:
    capture committed base; allocate effective_serial once; mark active
  return existing effective_serial and base on every replay
```

A raced deferral needs an explicit `Command#deferred?` result flag; in
`Daemon#work` (`daemon.rb:128-134`) remove that finished worker without calling
`c.save`. Existing ok/warning/failed results are terminal, not a defer primitive.
Never block a worker on another publication. No files/rndc belong inside the
retryable DB allocation block.

Publish then uses the accepted locked canonical JSON/receipt path: verify the
expected base, batch operations, persist group/serial/content identity, render
and reload. Replaying the same receipt regenerates/reloads the same version;
it does not independently bump or reapply an old version over a successor.

## Result, failure, cancellation and inverse hooks

Insert direction-aware publication finalization inside `Command#save`'s existing
DB transaction, **after** `save_transaction` (`command.rb:93-95,137-164`). Forward
members require done=1/success; inverse members require done=2/success. Compare
their group/serial/content receipts, then mark publication complete and advance
head in that same transaction. Existing `on_save` is forward-only (`:140-143`),
so do not use it as the only inverse ACK hook. Forward complete remains durable
after later inverse updates overwrite member done/status.

At first parent failure that actually enters rollback, before
`rollback_chain`/`fail_followers` (`:122-124,188-195`), initialize rollback once:

```text
take singleton order row first; take affected zone states in stable name order
cancel all this parent's provably unstarted forward groups
advance heads only past terminal groups
reserve inverses of all completed parent groups in reverse traversal order
  (unique inverse_of_id makes retries idempotent; allocate one inverse batch_no)
enter parent rollback direction; commit with the triggering result
```

Also cancel unstarted groups on terminal parent failure paths that do not enter
rollback. Do not silently invent inverses for an irreversible parent failure;
preserve its existing contract and stop for reconciliation if needed. Reserve
all ordinary rollback inverses up front, not one as each member is reached:
completed G1 + abandoned G2 on the same zone otherwise makes inverse(G1) wait
behind G2 forever. Inverse Publish dispatch reuses the original reverse member
traversal, using the reserved inverse row and signed inverse operations.

Grouped Publish failure/unknown effect must bypass immediate local undo in
`handle_exec_failure` (`command.rb:564-571`) and the hard-kill rollback path
(`:270-287`). In `save`, record failed member + blocked publication + fatal
parent, preserving parent cursor, signatures and resource locks; do not run
confirmations, automatic inverse, successor release or ordinary close logic.
`close_chain(true)` currently resets progress and clears signatures, so it
cannot be reused unchanged. An inverse failure follows the same blocked path.

## Batch-order proof and bounded recovery gap

Architect's singleton is compatible with `fire2` and flattened nesting: all
forward groups of one `dst_chain` reserve while its preparation transaction
holds the singleton. Acquire it before the first group and retain it through
DB commit; `requires_new` can be a savepoint under an outer caller transaction,
so method return alone is not the release boundary. Rollback reservation takes
the same singleton **before** member/zone writes in its result transaction.
It is never retained through backups, DNS execution or approval waits.

Give each complete reservation batch a monotonically increasing number and each
group an ordered position. Contiguous forward groups preserve parent append
order; inverse batches reserve completed groups in reverse parent traversal
order after cancellation. Per-zone edges and within-parent publication edges
then point backward in this `(batch_no,position)` order. That is a concrete
group-level DAG proof for multi-zone parents, conditional on enforcing contiguous
groups/no cross-group append-to branches and reserving the entire inverse batch.
SQL deadlock handling and the new-table lock order still need verification;
the proof does not promise successful DNS progress when a target is unavailable.

One targeted recovery read establishes that **existing retry is insufficient**:
`libnodectld/lib/nodectld/remote_commands/chain.rb:146-191` resets an entire suffix
or all done/status fields and always sets parent state=1. It loses inverse
direction, does not unblock publication state, and does not preserve ACKs.
`resolve` (`:73-74`) only sets parent state=6. Neither may release the DNS head.
The minimum implementable recovery addition is a group-aware resume branch in
this existing remote command: validate retained signed identity and local
receipts, retain group/serial/base/direction/head, and requeue only its failed
member/cursor while preserving successful members. Inverse retry must restore
the reverse scheduler cursor deliberately, not invoke generic forward retry.
Absent that addition, label resume a separately required operator task and leave
the group blocked; do not claim restart or existing retry supplies it.

Deterministic construction-order case: A reserves G74 before B reserves G75;
both parents remain queued. Even if B's ordinary DNS prerequisite becomes ready
first, head=G74 blocks only B's DNS. Release A, publish common 74 on every target,
atomically complete G74/advance head, then publish common 75 everywhere. Replay
keeps its group's serial; a later rollback reserves a new common inverse version.

Proof sufficient for the concrete proposal reached. No checks were executed.
Architect selects exact schema/handler defaults and records the scope of the
group-aware resume operation; lead owns acceptance and tracking.

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/).
