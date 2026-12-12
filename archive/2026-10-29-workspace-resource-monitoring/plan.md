# Local container executors and portal resource monitoring

Revised 2026-11-01 following the user's acceptance of local container executors
and request for complete lifecycle integration, a sortable session resource
page, persistent compact counters and low-overhead background-tab behavior.
User approved implementation with “okay, proceed” after this revision.
Implement the plan through its capability gates, checks and independent review.
Default-branch integration, deployment and session lifecycle actions still
require their separate authorization; none are implied by proceeding.

## Architecture and scope

- One existing host Codex App Server, native database and login. Only local,
  runtime-owned container executors are supported. No user-supplied remote
  executor URLs, cross-machine scheduler or native authentication patch.
- Runtime creates and binds one rootless container per new session before
  execution. Lead, team, utilities, supported native children and managed
  terminals share its execution/storage boundary. Missing executor fails closed.
- Host bare Git repositories are shared writable; each session's worktrees
  have separate, stable host-consistent paths. Host `/nix/store` is read-only
  inside containers and clients use the host Nix daemon. Their allocations and
  scoped host-helper effects are shared categories, not duplicated in totals.
- Writable rootfs/home/tmp/cache and exact private worktree backing paths form
  the automatic storage inventory. No agent registration step. On ext4 use
  bounded cached allocated-block directory scans; no quota/image dependency.
- The passed stock-executor demonstration is baseline evidence, not production
  lifecycle proof. See [design](design.md) and [walkthrough](demonstration.md).

## Lifecycle is a core implementation package

All existing CLI and portal paths must use the same identity-bound runtime
adapter, ownership receipt, transition locks and retryable lifecycle journals.
The adapter handles container/executor/storage state within the originating
operation; it does not introduce an independent automatic cleanup policy.

| Operation | Required behavior |
| --- | --- |
| New session / plan-derived creation | Allocate fresh private storage and executor, register local endpoint, bind root and members before any work; retry partial creation idempotently. |
| Attach / terminal sync | Enter the existing session container and reuse its storage; worktree windows use the same unique paths. Opening a page or reading history never starts work. |
| Stop / resume | Preserve storage and existing terminal/execution-hold semantics. Stopping the terminal must not kill the whole container or unrelated background work. Resume cannot release queued/goaled work before the correct binding is verified. |
| Fork | Preserve current conversation/settings inheritance; create a fresh container and writable storage. Do not copy source worktrees, artifacts, temporary data or clusters, or permit execution in the source container. |
| Archive | Under the explicitly authorized archive operation, quiesce exact owned writers and retire executor/container with journaled recovery. Preserve conversations, held prompt records, branches and committed heads; discard checkout contents and disposable container data only at the proven safe phase, with the confirmation describing that loss. |
| Revive | Preserve conversation/team identities and predecessor recovery contract; reconstruct committed worktrees and fresh runtime/container state. Queued prompts remain held. Old file-snapshot archives retain their original restoration semantics. |
| Delete | Preserve existing confirmation, journal and recovery obligations; remove only proven owned resources at the correct phase, retaining Git refs and prescribed recovery metadata. |
| Portal/App Server/container restart; provider/package transition | Reconcile exact generation, endpoint, cgroup and ownership receipts. Keep existing recovery holds, original pending operation policy and uncertain-send receipts; never replay commands or run on the host as a fallback. |

All cases need positive, interrupted, retry and wrong-identity tests. A failed
or uncertain shutdown/removal leaves the operation pending with data retained.
Finishing work, hiding tabs or idle monitoring never grants stop/archive/delete
permission. Legacy sessions retain their current execution mode until migration
is separately proven; initial container rollout is new-session opt-in.

Cold activation is a release gate: restored/forked native bindings must be
correct BEFORE queues/goals or automatic continuations can execute. If the
installed native protocol cannot guarantee this, block production adoption;
rebinding a later explicit turn is not a workaround.

## Compact user interface

Add **Resources** to the global menu, opening **/resources**. Keep the existing
workspace session overview. The resource page lists sessions in a table with
name/link, state, current CPU, current memory, measured disk and freshness.
Default to open sessions sorted by disk descending, with archived/stopped
filters. Column buttons toggle numeric ascending/descending sort; stable ties,
unknown values last, `aria-sort`, retained focus and a shareable URL sort state.
Never wake a session to populate its row. Resource samples remain whole-session
aggregates when a member conversation is selected.

Use current CPU in **cores** for session comparisons (1.0 = one fully occupied
core), charged memory including cache, and cached allocated disk bytes. Host CPU
is percent of total host capacity. Explain shared costs and stale/partial data
in expanded details rather than crowding the compact row. Cumulative CPU time
can be detail only; it is not the primary CPU sorting metric.

Render a common persistent utility strip on ALL portal pages, including pages
without the session sidebar. Host CPU/RAM/disk stay visible while scrolling and
on narrow screens. On a session page add its own compact CPU/RAM/disk group.
Illustrative values, not live measurements:

```text
Host     CPU 18%   RAM 31/94 GiB   Disk 88%   [details]
Session  CPU 0.6 cores   RAM 1.2 GiB   Disk 8.4 GiB   [Actions ▾]
```

Use existing styles/native popovers. Details open without expanding a permanent
panel or causing layout jumps. Narrow layouts may use two compact rows; do not
hide host metrics behind the menu. Settings retains the deeper session
breakdown, measurement age/coverage and cleanup outcome.

Replace separate Fork/Archive/Delete controls with one **Actions** dropdown.
Include Revive/Retry actions when applicable. Preserve existing handlers,
identity checks, confirmations, destructive styling and pending-operation
availability; the menu changes presentation, not lifecycle authority.

## One collector, shared snapshots, visibility-aware delivery

- One resource collector per existing workspace portal process, owned by its
  normal startup/shutdown context. One 5-second sampler reads host CPU/memory
  and all owned local session cgroups into a shared cache. No sampler per tab,
  request, row or session; no separate monitoring process per container.
- Filesystem capacity every 30 seconds. One serialized low-priority disk worker
  targets each session every 30 minutes with stagger, bounded traversal slices
  and a shared nonblocking scanner lock across portal instances on the same
  filesystem. Retain complete and partial sample timestamps separately.
- Do not lower the whole Go portal's priority to slow disk walks. Cooperative
  work budgets are required; OS nice/ionice applies only to a scanner helper
  if an out-of-process walker is needed.
- Publish cached snapshots through one resource SSE subscription per visible
  document. It supplies host plus current session, or the table's sessions;
  never one request per row. On connect send the latest snapshot immediately.
- Close resource streams, reconnect timers and render work on document.hidden
  or pagehide. On visible/pageshow reconnect once and receive the latest
  snapshot, without replaying intermediate history or triggering collection.
- Bounded latest-value fan-out: slow/disconnected tabs cannot block the sampler
  or grow queues. Multiple visible tabs have cheap subscriptions to the same
  data. Use existing visibility/lifecycle utilities; no SharedWorker, browser
  leader election or new broker service is needed for v1.
- Collectors and pressure handling continue with zero browser clients. Opening
  details, sorting rows or reconnecting never starts a disk scan or container.

Persist identities/generations and sample timestamps, not a new time-series
system. API reads expose server-resolved cached host/session metrics and
coverage, never arbitrary filesystem paths, cgroups or remote executor targets.

## Pressure cleanup retained

- Enter pressure above 90% for two consecutive 30-second samples; clear only
  below 85% for five minutes. Global filesystem free space is authoritative.
- Include all runnable sessions, prioritizing >=5 GiB measured allocation.
  No more than one outstanding identity-bound request per session; stable IDs,
  persisted reconciliation and minimum hourly cooldown, then 6 h/24 h after
  no reclaim. Clearing pressure does not reset cooldowns.
- Busy sessions coordinate team safe boundaries, clean proven unnecessary owned
  data and resume their task. Safe loaded idle sessions run one maintenance turn
  and return idle. Unsafe queued/goaled/approval/recovery states defer visibly.
- Maintenance-only admission and completion races must pass native tests before
  enabling the idle path. Do not pause/delete/reorder user goals or queues.
- Shared Nix retention/GC stays a host concern. No unrestricted store deletion,
  source/uncommitted work removal, session lifecycle action or arbitrary cleanup
  is authorized by a low-space message.

## Implementation sequence and acceptance

1. Extend the disposable native proof to cold resume, fork and queued/goal
   binding, independent members/utilities/terminals and lost executor recovery.
   Prove local-only registration and generation fencing before enabling creation.
2. Implement the runtime adapter and complete lifecycle matrix with fault
   injection, preserving current and predecessor journals/recovery formats.
3. Implement owned resource collection/cache and visibility-aware fan-out.
   Verify cgroup ownership, metric math, scanner I/O/memory bounds, stale/partial
   data, shared categories and zero work caused by hidden tabs or table sorting.
4. Add utility strip, Resources table, Actions menu and Settings details using
   cached response fixtures; verify all pages, compact/mobile layout, keyboard
   interaction, stable numeric sorting and preserved lifecycle confirmations.
5. Integrate pressure coordination and maintenance admission after its native
   gates pass. Test restart/lost-ack dedup, cooldowns, busy/idle behavior and
   activity independent of browser connections.
6. Complete commits/quick checks and independent final review before long
   lifecycle/browser/native integration. Benchmark executor overhead at realistic
   idle/active session counts and scan overhead. Roll out new sessions opt-in;
   preserve old sessions and existing package/provider recovery contracts.

Design owner architect0 defines dependency contracts. Runtime/protocol/lifecycle
edits remain with one implementer where they overlap; collection and UI can be
separate packages after their interfaces settle. Repositories: dev-workspace
(runtime, lifecycle, collectors, portal) and codex-web (typed experimental
execution binding and native client admission). Site host configuration changes,
if required, need a separate scoped deployment. No remote-executor support,
auto-unload policy, metric-history database or native Codex patch is planned.

## Existing evidence

The opt-in demonstration at `6c3ec46456f2349ad4e6c37d12b676d1a8f42d67` passed
actual command/stdin/patch/image routing in two rootless containers, shared
fixture Git/Nix access and unknown/lost executor refusal without host fallback.
Independent review and exact cleanup acceptance passed. CI run 41247930258
succeeded on that head. This is foundation evidence, not production lifecycle
or UI validation. See [state](state.md) for provenance and [design](design.md)
for the complete specification, ownership and compatibility gates.
