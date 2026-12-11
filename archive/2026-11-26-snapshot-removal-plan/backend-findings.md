# Backend investigation: removing all dataset snapshots

Package B, implementer0; investigation only, 2026-11-26. Source is the canonical
bare repository `repos/vpsadmin.git`, pinned to cached `origin/master`
`99207a8dcd92f5907c52dbc99af52b30aa7ecac1`. No fetch was performed; this is not a
claim about the current remote head. Local `master`
`b4ef8535a629ee8c9cd753afecdb05e0895d0eea` differs and was not used for findings.
All source references below mean the pinned revision; paths and line numbers
are repository-relative. No tests, application edits, commits, services or
production operations were performed. No other session's records were used.

## Conclusions for architect0

- User decision relayed by the lead: the proposed action should default
  `disable_plans:true`, stopping scheduled recreation; an explicit false option
  retains plans. Reuse existing plan unregistration for the default path.
- Reuse the existing admin action/task convention, source/all-copy lock pattern,
  preflight checks, and membership-aware snapshot/branch/tree transaction commands.
  `DisableBackups` itself deliberately preserves backup history and removes
  schedules, so its existing semantics cannot simply be renamed to purge.
- Retaining plans is already serialized against ordinary scheduled creation,
  transfer and rotation while the selected dataset copies remain locked. After
  successful chain closure, retained plans may immediately produce new snapshots.
  The guarantee is removal of the selected existing history, not indefinite
  absence of snapshots. No new scheduler mechanism is indicated for that contract.
- Delete backup membership/dependency leaves before their origins, then remaining
  empty branches/trees; preserve backup `DatasetInPool` shells and live source
  datasets. Existing tree deletion's static reference-count order is insufficient
  evidence for arbitrary nested dependencies. Prefer a bounded deletion-order
  helper over a new general storage framework.
- Keep source snapshot cleanup last. Reject external clones/references, unknown
  dependency residuals, cycles, inconsistent ownership and pending transitions
  before queueing work. Existing lower-level deletion does not enforce these
  checks on the caller's behalf.

## API policies and existing behavior

`Dataset.DisableBackups` is a blocking POST at
`/v7.0/datasets/:dataset_id/disable_backups`; its only authorization allowance is
`user.role == :admin`. Input is `recursive:false`, `backup_first:true`; it returns
the ordinary chain-backed action-state receipt with no action-specific output.
Source: `api/lib/vpsadmin/api/resources/dataset.rb:475-500`.

`Dataset.Snapshot.Delete` permits admins or the owning user, but rejects positive
snapshot-copy reference counts and rejects **any** backup DatasetInPool belonging
to the dataset, even if the selected snapshot has no backup copy. It checks
maintenance/lifetimes and invokes `Snapshot::Destroy`, which repeats the backup
prohibition. It cannot implement all-pool purge by repeated API calls.
Sources: `api/lib/vpsadmin/api/resources/dataset.rb:624-659`;
`api/models/transaction_chains/snapshot/destroy.rb:5-20`.

DisableBackups selects the root or existing subtree, requires exactly one
primary/hypervisor source per dataset and the same owner, locks VPSes for
hypervisor sources, sources, all backup copies (including closed pools), then
source snapshot copies. It re-reads scope and object state after resource
acquisition under configured READ-COMMITTED isolation. It checks confirmed rows,
active owners/datasets/VPSes, maintenance and availability, source mounts/clones/
reference counts, backup pending storage rows and inconsistent heads, and
supported automation. Sources:
`api/lib/vpsadmin/api/operations/dataset/disable_backups.rb:48-186`.

With backup-first, every source snapshot must already have confirmed membership
on every open backup destination, or ordinary Transfer must cover it. Retained
non-head membership counts. A missing older/middle snapshot below the current
head can reject construction; there is no forced gap repair. New receives are
checked before the entire recursive cleanup suffix. That suffix unregisters
plans, detaches every backup head, then destroys source snapshot copies; it does
not destroy backup snapshots, branches or trees. Sources:
`api/models/transaction_chains/dataset/disable_backups.rb:5-93`;
`api/models/transaction_chains/dataset_in_pool/detach_backup_heads.rb:7-35`;
`docs/storage/disable-backups.md`.

Ordinary Plan.Delete removes schedules without deleting history. Reuse plan
unregistration when `disable_plans:true` (the user-selected proposed default),
and leave schedules intact only on explicit false. Preservation-before-source
cleanup has no useful preservation meaning when the same request deletes every
backup copy's history.

## Pool layout, shared membership and teardown

Pool roles are `hypervisor`, `primary`, `backup` (`api/models/pool.rb:12`).
DatasetInPool owns its trees; each tree owns branches; branch membership points
to SnapshotInPool, and may point to an origin membership. SnapshotInPool is shared
across memberships, including across trees. Sources:
`api/models/dataset_in_pool.rb:6-19`; `api/models/dataset_tree.rb:4-13`;
`api/models/branch.rb:4-13`; `api/models/snapshot_in_pool.rb:4-12`;
`api/models/snapshot_in_pool_in_branch.rb:4-19`.

Backup `head` flags select where incoming transfers continue. They do not denote
the live source filesystem: source snapshots use `pool_fs/dataset_name@snapshot`,
while backup snapshots use
`pool_fs/dataset_name/tree.N/branch-N.I@snapshot`. Thus removing selected backup
head trees/branches is compatible with preserving the live primary/hypervisor
dataset. Do not restrict purge to head history: old trees and non-head branches
also contain retained restore points. Sources:
`libnodectld/lib/nodectld/commands/dataset/destroy_snapshot.rb:6-20`;
`api/models/transaction_chains/dataset/transfer.rb:149-198`;
`docs/storage/branching.md`.

`SnapshotInPool::Destroy` takes either a source SnapshotInPool or a backup
SnapshotInPoolInBranch. For membership deletion it marks that entry for removal,
deletes the shared SnapshotInPool only when no live membership remains, deletes
Snapshot only when no live copy remains, decrements its origin's reference count,
then destroys empty branch and tree. Source deletion uses the unbranched command.
Passing a raw backup SnapshotInPool takes the unbranched path and is wrong.
Source: `api/models/transaction_chains/snapshot_in_pool/destroy.rb:8-103`.

`DatasetTree::Destroy` locks the tree, deletes membership rows ordered by static
`snapshot_in_pools.reference_count, snapshot_in_pools.id`, destroys remaining
branches (including already-empty branches), and destroys the tree if nested
cleanup has not already marked it. `Branch::Destroy` itself only locks/marks and
schedules a branch destroy; it does not enumerate snapshots. Sources:
`api/models/transaction_chains/dataset_tree/destroy.rb:5-30`;
`api/models/transaction_chains/branch/destroy.rb:5-10`.

These use existing irreversible storage commands 5212 (snapshot), 5207 (branch),
5214 (tree), each using plain nonrecursive `zfs destroy`, without force,
dependent-clone destruction or hold release. New node commands/wire parameters
are not indicated. Sources:
`api/models/transactions/storage/{destroy_snapshot,destroy_branch,destroy_tree}.rb`;
`libnodectld/lib/nodectld/commands/dataset/destroy_snapshot.rb:15-20`;
`libnodectld/lib/nodectld/commands/branch/destroy.rb:8-9`;
`libnodectld/lib/nodectld/commands/dataset_tree/destroy.rb:8-9`.

`DatasetInPool::Destroy` is broader: it requires recursive mode, traverses dataset
children on the pool, processes mounts/exports, invokes tree deletion for backups,
then removes the copy, resource/property/automation records, and possibly the
logical dataset or sets expiration when only backups remain. It is not a suitable
whole-operation wrapper when shells/plans/live datasets must remain. Reuse its
tree teardown concepts, not copy deletion. Source:
`api/models/transaction_chains/dataset_in_pool/destroy.rb:23-98,144-253`.

After a backup shell's history is empty, ordinary Transfer creates a new tree,
branch and initial full stream; no destination reassociation is needed.
Source: `api/models/transaction_chains/dataset/transfer.rb:28-62,149-198`.

## References, ordering and locking

Rollback clones/promotes backup branches and records every later entry's origin
membership plus a reference-count increment. Send propagates the same origin to
newly appended entries. Shared SnapshotInPool alone is therefore not sufficient
to order physical deletes. Sources:
`api/models/transaction_chains/dataset/rollback.rb:213-259`;
`api/models/transaction_chains/dataset/send.rb:73-123`.

Static ascending reference count is not a topological ordering proof: if A has
one dependent B and B has two leaf dependents, the counts can sort leaves, A, B,
although B must be removed before A. No inspected invariant requires counts to
increase toward origins. This is a source-based counterexample to the ordering
rule, not a reproduced failure or a claim that an existing test topology fails.
Decrements are confirmations applied at chain closure, not live count changes
that dynamically reorder the prepared chain (`docs/transactions.md`). A purge
should explicitly order dependent memberships/branches before origin memberships,
across all selected trees of each backup copy, and ensure the dependent branch is
destroyed before its origin snapshot. Reject cycles, cross-owner/cross-copy
origins and unexplained reference-count excess instead of bypassing protection.

External snapshot clones increment SnapshotInPool.reference_count and have
separate SnapshotInPoolClone rows. UseClone locks the copy and snapshot before
creating/activating a clone. Inactive clones still exist and retain references
until PurgeClones removes them; purge should not force-remove them. Sources:
`api/models/transaction_chains/snapshot_in_pool/use_clone.rb:6-50`;
`api/models/transaction_chains/snapshot_in_pool/free_clone.rb:4-8`;
`api/models/transaction_chains/snapshot_in_pool/purge_clones.rb:6-23`.

Existing DisableBackups checks external use only on source snapshots, because it
does not delete backup history. All-pool deletion must extend inspection to all
backup snapshot copies/memberships and their mounts/clones, validate membership
ownership through branch.tree.dataset_in_pool as well as SIP.dataset_in_pool,
and distinguish internal branch references removed by this request from external
ones. Low-level SnapshotInPool::Destroy does not reject positive reference counts.
Lock all selected copies plus affected snapshots/memberships/trees as appropriate
before fresh reads and complete preflight. Reject pending state across the entire
scope; do not silently skip a closed pool or count it as already cleaned.

Transfer holds both source and destination locks; rotation and ordinary Snapshot
hold their DatasetInPool lock; GroupSnapshot acquires each source lock and skips
locked members; scheduled Backup locks both copies before re-reading its current
action. Plan mutation locks/revalidates the current source. These establish the
keep-plans serialization result above. Sources:
`api/models/transaction_chains/dataset/transfer.rb:5-11`;
`api/models/transaction_chains/dataset/rotate.rb:5-7`;
`api/models/transaction_chains/dataset/snapshot.rb:8-10`;
`api/models/transaction_chains/dataset/group_snapshot.rb:10-24`;
`api/models/transaction_chains/dataset/backup.rb:7-13`;
`api/models/dataset_action.rb:44-54`;
`api/lib/vpsadmin/api/dataset_plans.rb:270-289`.

Incremental-download generation locks both base and target snapshot copies and
the supplying DatasetInPool; fallback transfer uses ordinary copy locks. Existing
completed download cleanup only nulls SnapshotDownload.snapshot_id when deleting
the last snapshot copy; it does not null from_snapshot_id. Record that existing
metadata gap if reused; do not claim full download-reference reconciliation.
Sources: `api/models/transaction_chains/dataset/incremental_download.rb:5-103`;
`api/models/transaction_chains/snapshot_in_pool/destroy.rb:94-101`;
`api/models/snapshot_download.rb:7-10`.

## Failure, retry and lifecycle boundary

Chain construction is one database transaction; a raised preflight/construction
error queues no partial chain (`api/models/transaction_chain.rb:73-113`). Resource
locks reject conflicts by default (`api/models/lockable.rb:17-49`). Nested chains
share locks. Fatal rollback retains locks for reconciliation (`docs/transactions.md`).

Snapshot, branch and tree destruction is irreversible. DisableBackups explicitly
makes every helper, including orphan-download NoOps, irreversible at the cleanup
boundary; the same discipline is needed for all-pool cleanup. A later ZFS hold,
unmanaged clone or command failure can leave partial deletion; successful deletions
and metadata changes cannot be undone by software rollback. Keep task failure
visible, reconcile confirmations and actual storage, then retry known remaining
history after a fresh preflight. Do not auto-resubmit an uncertain API request or
report failure as completed. Source snapshots last retain source restore points
until backup teardown has succeeded; this is a recovery preference, not atomicity.
Sources: `api/models/transaction_chains/dataset/disable_backups.rb:12-25`;
`docs/storage/disable-backups.md`, failure/recovery section.

Closed backup pools still own history. Existing disablement can ignore their node
availability only because it edits metadata there. Physical purge needs an
explicit availability policy for every included destination, including closed
pools; all-or-reject preserves the claimed all-copies result.

Backup-only lifecycle cleanup already exists internally: DatasetInPool::Destroy
can target a backup copy; Dataset's deleted state invokes Dataset::Destroy over
all copies (`api/models/dataset.rb:28-31`;
`api/models/transaction_chains/dataset/destroy.rb:5-12`); user hard deletion also
invokes backup-copy destroy (`api/models/transaction_chains/user/hard_delete.rb:41`).
Ordinary Dataset.Delete and Dataset#destroy require primary_dataset_in_pool!
(`api/lib/vpsadmin/api/resources/dataset.rb:301-308`;
`api/models/dataset.rb:42-50,82-85`). No public backup-only deletion endpoint was
established by this investigation. Extending the new purge to deleted/no-source
datasets is a separate lifecycle/ownership contract, not a trivial relaxation of
DisableBackups's active-source guard.

## Existing evidence and proposed verification gaps

Existing source tests were inspected, not executed:

- `api/spec/api/resources/dataset_disable_backups_spec.rb` covers unauthenticated,
  user/support denial, defaults/opt-out and ordinary task receipts.
- `api/spec/models/operations/dataset/disable_backups_spec.rb` covers recursive
  preflight, all-target preservation, pending states, unavailable targets, unsafe
  automation, source locks and irreversible helpers.
- `api/spec/models/dataset_backup_concurrency_spec.rb:57-136` covers stale loaded
  scheduler actions after plan removal, shared-group members and plan-lock conflict.
- `api/spec/models/transaction_chains/snapshot_in_pool/destroy_spec.rb:14-164`
  covers shared snapshot/copy retention, empty artifacts, downloads and origin
  decrements. `dataset_tree/destroy_spec.rb:20-46` checks one branching fixture.
- `tests/suite/storage/branching-destroy.nix:48-109` uses repeated rollback topology
  and checks removal of the whole backup dataset. Shared pruning and incremental
  continuation have `branching-shared-snapshot-prune.nix`; interrupted transfer
  and partial source deletion are covered in
  `backup-remote-interrupted-send.nix` and `backup-multiple-destinations-remote.nix`.
  Their presence does not establish passing results at this revision.

For implementation, add focused authorization/task tests; all-pool/root/recursive
coverage including closed pools; shared memberships across trees; nested origin
ordering including unequal fanout, cycles and external residual references;
clones/mounts/active downloads/transfers; empty artifacts and repeat cleanup;
failure after a successful backup deletion; retained-plan scheduler exclusion and
fresh full backup after cleanup. Real-ZFS integration must prove source payload,
VPS state, unrelated datasets/history and backup shells survive while selected
snapshots/trees/branches vanish. Reuse existing fixtures/scenarios where possible.
No test execution is authorized in this package.

No migration/storage-format/node-protocol change is indicated by this reuse path.
A new declared API action or parameter still triggers normal schema/client
assessment and synchronization under `docs/api-schema-export.md`; this proposal
does not authorize export, regeneration, deployment or integration.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/
