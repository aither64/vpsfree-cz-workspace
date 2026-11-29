# Multi-primary DNS ordering feasibility

Investigation B2, owner `implementer1`, ready for acceptance. Proposal only.
All source references are vpsAdmin repository-relative at fixed
**426c87cabd524bb37f37d9f2aa80b1eb35fcd601**, inspected from the canonical bare
repository. No source edits, tests, builds, production access, index operations,
commits or lifecycle actions. Only this file was written. Session identity and
live retained roster verified; team/provider settings unchanged. Required
unchanged guidance was reused; the API contract/testing routes apply to this
internal scheduling proposal. No exported API change is established by this
investigation; implementation must assess its actual diff.

## Conclusion for D3

Many queued chains and multiple generated primaries can coexist using a short
DNS publication boundary. Construction-ordered per-zone groups with a **separate
AND eligibility gate** are feasible; the existing ordinary dependency is not a
safe cross-chain barrier. Such groups admit later chains while making their DNS
phase wait for earlier queued DNS groups, including an earlier group's non-DNS
prerequisite. This is a latency/head-of-line tradeoff, not a chain admission lock.

Architect selected this construction order over readiness-time claiming, with
one common effective serial allocated once when the group becomes executable,
signed prepare-time group authorization delegating allocation to trusted DB
state, and fail-stop on partial/unknown fan-out. Evidence below supports that
route, but does not constitute a released implementation protocol.

## Existing primitives and precise gaps

| Primitive | Exact source | Feasibility / minimum addition |
| --- | --- | --- |
| Atomic preparation and ordinary sequence | `api/models/transaction_chain.rb:73-111,301-303,340-341,496-511`; `api/models/transaction.rb:132-176` | Construction is one DB transaction; append records one predecessor and signs the input. A short zone-tail update during preparation can reserve publication order without a lifetime resource lock. Add explicit group boundaries/tail state; do not reuse chain resource locks. |
| Nested chains | `transaction_chain.rb:138-164,383-400` | `use_in` copies `last_id`, `dst_chain`, shared locks and anchors; transactions are appended to the parent. A nested DNS chain has no independent persisted state or completion event. Group identity/member boundaries must be explicit, not inferred from `transaction_chain_id`. |
| One predecessor | `api/db/schema.rb:1924-1947`; `api/models/transaction.rb:135-136` | `depends_on_id` is a single scalar. Replacing it loses the ordinary parent prerequisite; there is no built-in AND/join edge. Keep it intact and add a DNS-specific predecessor-group gate. |
| Forward eligibility | `libnodectld/lib/nodectld/daemon.rb:213-250` | Selects queued parent, waiting transaction, and no dependency or dependency `done=1`; orders eligible work by priority/ID. Add the publication gate before bounded selection/dispatch. Simply skipping blocked rows after LIMIT can starve a runnable completion/inverse group. |
| Reverse traversal | `daemon.rb:253-274` | Rollback follows `t2.depends_on_id` to transaction `d`, while chain state comes from `t2`'s parent; it does **not** require `d.transaction_chain_id` to equal that parent. A foreign-chain ordinary edge can select another chain's work for undo under incorrect chain metadata. A second gate must never become a rollback traversal edge. |
| Local scheduling | `queues.rb:41-45,116-122,150-155`; `worker.rb:14-16` | Excludes duplicate workers by chain only; rollback uses a separate pool. A cooperative publication check must defer busy groups without occupying workers waiting for their predecessors. Existing NoOp only sleeps (`commands/utils/no_op.rb:5-12`), so it is not a cooperative barrier. |
| DB operations | `libnodectld/lib/nodectld/db.rb:20-30,37-106` | Prepared statements and restartable DB transactions can implement a short serialized claim/allocation/ack transaction. No publication claim helper exists. Keep file writes/rndc outside a retryable SQL block; retries must reuse the same durable allocation. |
| Per-command acknowledgment | `daemon.rb:128-134`; `command.rb:93-164` | Result persistence happens after external effects. Existing rows can witness specific member completions, but publication identity, common serial and group completion are absent. Add atomic publication finalization with member result persistence. |
| Hooks | `commands/base.rb:33-35`; `command.rb:140-143,167-170` | Existing on-save/post-save hooks run only for successful **forward** execution. Inverse acknowledgment needs an explicit direction-aware finalization boundary. |
| Parent completion | `command.rb:93-105,173-175,198-242` | Individual DNS commands can finish before the full parent and confirmations. A group can therefore release after its final required reload acknowledgment; no need to retain the zone through unrelated parent work. Later parent rollback must create a new ordered inverse publication. |

## What done/status can and cannot prove

Reuse member rows rather than inventing another broad transaction engine. A
signed immutable member map must identify each target's required mutation and
reload commands. While a forward group is active, those rows' `done=1` and
`status in (1,2)` can supply its successful-member evidence; require **all**
required members, not just a final reload. Existing keep-going behavior means a
successful later command alone does not prove every earlier effect succeeded.

`done=1` by itself is unsafe: `command.rb:244-255` marks skipped followers
`done=1,status=0` after parent failure. These commands may never have run. Parent
terminal state is also insufficient: completed rollback, fatal and resolved
outcomes are not equivalent to a successful common DNS publication.

Rollback overwrites a command's current `done/status` with `done=2` and the new
result (`command.rb:137-164`). Its output has separate execute/rollback slots
(`command.rb:371-400,427-431`), but these are diagnostic results without a group
identity/common-serial contract. At minimum retain, separately, each publication's
identity, direction, predecessor, assigned serial and durable outcome. In
particular, a forward group's completed fact must survive later undo of its
member rows; otherwise successors can appear blocked retroactively.

Separate per-target boolean flags are not inherently necessary when exact
member rows can be safely read until group finalization. However, a distinct
inverse publication must distinguish its own acknowledgments from the original
forward rows and from any immediate local rollback of a failed command. The
smallest record/hook shape is an implementation decision; existing `done/status`
alone does not provide that distinction. Local persisted version identity must
also bind replay to the same group/serial, rather than independently bumping or
reapplying an older version after a successor.

## Cancellation and failure stopping boundaries

Cancel **provably unstarted** forward groups when their parent fails, before
reserving/appending an inverse publication. Concrete self-deadlock: parent A has
completed G1 and reserved later G2 on the same zone; it fails before G2. An
inverse of G1 appended behind tail G2 waits forever because the rollbacking
parent can no longer execute G2 forward (`daemon.rb:226-243`). Mark G2 as a
clean canceled predecessor or bypass it consistently; do not wait for full
parent completion to do so.

Cancellation must serialize with claim/allocation and parent direction change.
Only a group that never acquired permission to cause effects may become a clean
canceled predecessor. `fail_followers` does not manage groups; a new group state
update must accompany that existing parent-failure boundary. A claimed/allocated,
partial or uncertain group stays blocked for explicit reconciliation. A failed
status cannot prove absence of external effects.

The chosen fail-stop policy also needs a group-aware failure boundary:
`command.rb:505-575` automatically invokes local `rollback` after an exec
exception, and `command.rb:107-129` then starts chain rollback. Those paths must
not independently undo one target or release the group after partial fan-out.
Likewise an unsuccessful inverse must retain blocked publication state. This
requires explicit integration with existing failure handling; using keep-going
or treating fatal as a completed predecessor is not sufficient. No automatic
all-target compensation protocol is proposed here.

Keep ordinary dependencies intact and publication edges acyclic. Per-zone
linear lists alone do not prove the combined parent/publication graph acyclic;
group boundaries and construction order must provide that proof, including
parents touching several zones. Use a consistent order for short DB row locks;
never retain a SQL lock or worker while waiting for another group. The G2
cancellation rule is required even without a multi-zone cycle.

## Authentication without rewriting existing command bytes

`api/models/transaction.rb:159-173` signs the complete original JSON: chain,
ordinary predecessor, handle, node, reversibility and command parameters.
`command.rb:41-68,491-496` verifies bytes and relational bindings before dispatch.
This authenticates an existing candidate serial but no arbitrary future
effective serial, publication ID or runtime direction. The transaction row ID
itself is not in that signed JSON.

The selected minimal route is a **separate signed immutable manifest** binding
publication/zone identity, exact original input digests and member/target
identities, forward/inverse intent, and an explicit policy delegating common
serial selection to the authoritative DB publication state. Original signed
commands remain byte-for-byte intact. Node execution must verify the manifest,
member association, direction and allocated group before effects; an unsigned
lookup hint is not authorization. Grouping by parent chain, zone name or
candidate serial alone is ambiguous.

This authenticates the delegation and command membership under an explicit DB
trust assumption; it does **not** make the runtime serial itself independently
cryptographically signed. If that stronger contract were required, a separate
signed allocation certificate at readiness would be needed. Existing RSA
primitives are reusable (`api/lib/vpsadmin/api/transaction_signer.rb:43-51`;
`libnodectld/lib/nodectld/transaction_verifier.rb:17-26`), but there is no existing
readiness signing service in the inspected paths. The private signer is unlocked
in the API (`api/lib/vpsadmin/api/resources/api_server.rb:18`), not in nodectld.
The current signer/verifier also permit a missing signature; new manifest
verification must require its promised authentication explicitly.

`command.rb:219-226` clears original transaction signatures when closing a
parent, including fatal closure. Retain required publication authentication
independently of that mutable column. Old pending commands lack group manifests:
drain them or explicitly adopt their exact bytes into a newly authorized
manifest before enabling the guarantee. No silent mutation/re-signing in place,
and no mixed old executor may bypass publication gating.

## Minimum additional durable information and remaining proof

In addition to existing transaction rows, the bounded mechanism needs a per-zone
tail/current effective serial and publication records containing immutable
group/member authorization, direction, predecessor, one assigned common serial,
and outcome sufficient to distinguish unstarted cancellation, active, completed
and blocked/uncertain effects. Names and schema are not settled here. Preserve
the common serial and group identity through forward replay and inverse replay.
An inverse is a new ordered publication with a newer common serial, not a reset
of the original group. Full parent completion is not the DNS release criterion.

Readiness-time claim is also feasible using the same cooperative gate and SQL
primitives, but needs an active group owner and durable assignment race handling;
it does not avoid membership, direction, replay or failure state. Construction
order makes the predecessor explicit at preparation and avoids choosing a winner
among ready groups, at the stated head-of-line cost. Neither approach is supplied
by existing dependency rows alone.

Proof sufficient for proposal reached. Remaining implementation checks: combined
graph acyclicity; all-target mutation/reload membership; atomic cancellation versus
claim; group-aware fail-stop/inverse acknowledgment; replay after lost DB result;
manifest tampering/adoption; and real primary-switch behavior. No such checks
were executed. Architect owns D3 synthesis; lead owns acceptance/tracking.

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/).
