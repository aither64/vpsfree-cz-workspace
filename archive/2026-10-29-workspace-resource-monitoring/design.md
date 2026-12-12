# Local container executors and portal resource monitoring

Revised 2026-11-01. The user has authorized implementation of the accepted
local-executor/resource-monitoring plan. Deployment, default-branch integration,
native upgrades/rebuilds and session lifecycle actions are not authorized.
Architect owns this design and package contracts; implementers own application
changes. The passed demonstration and CI remain baseline evidence, not complete
product acceptance.

**Current release gate: BLOCKED by reproduced stock-native cold-resume failure.**
At `36f068346c02ed61a1769e5ea1240d65579e0546`, the actual installed Codex 0.165.0
returned an empty environment selection after restart/resume; native execution
reported “No usable execution environment is available.” The extended test
exited 1 after 27.654 seconds. Baseline routing still passed before restart;
full accepted functionality cannot ship on this evidenced stock path.
Production adoption and dependent packages remain held. Default-none prevents
host execution but does not restore functionality; a later turn rebind cannot
satisfy pre-automatic-work ordering. Matching source/schema provide no supported
pre-execution restoration mechanism. Inspection of stable 0.166.0 and unreleased
main `4b4a5cf25aa5b064c866218b405c848745fd280f` found no evidenced fix in the
inspected paths, so an upgrade is not a known solution. The exact persistence
proposal, upstream PR #20520, was closed as an unmerged draft; related open and
merged child/transport work does not establish root-thread cold restoration.
See the [current-main source and ordering assessment](verification/upstream-main-environments.md)
and [issue/PR findings](verification/upstream-environment-issues-prs.md).
User decision remains between a separately scoped native execution-binding
fix/build, waiting for an upstream fix/release, or explicit partial scope.
No native changes or reduced scope are authorized by these findings. Existing
single-host authentication remains unchanged.

## Architecture and ownership

One existing host Codex App Server retains its native home/database and current
authentication unchanged. Each new opted-in session has one local rootless
container/stock exec-server, shared by its lead, retained members, utilities,
supported native children and managed terminals. No distributed credentials,
auth patch, remote executors or cross-machine scheduler. Missing executor or
unproven binding fails closed, never to host execution.

```mermaid
flowchart LR
  UI[Visible portal pages] --> C[One portal collector and cached snapshots]
  C --> P[Pressure coordinator]
  R[Existing workspace runtime] --> A[One host App Server and login]
  A --> EA[Local session A executor]
  A --> EB[Local session B executor]
  EA --> DA[Private writable roots and cgroup A]
  EB --> DB[Private writable roots and cgroup B]
  EA --> S[Shared bare Git and host Nix daemon]
  EB --> S
```

Production uses only runtime-created authenticated **local** endpoints, e.g.
loopback WebSocket addresses bound to the exact owned container/generation.
The browser/API accepts a session identity, never a URL/socket/port/token.
No arbitrary remote URL, remote-provider registry or externally supplied
executor is supported. Dynamic `environment/add` registration is required for
new sessions without restarting the shared server; the passed static stdio
fixture does not prove this path. Executor connection secrets remain in private
runtime state; subscription credentials never enter containers.

The existing runtime owns one additive versioned receipt per session incarnation:
logical environment identity, container/generation, exact writable backing roots,
local endpoint ownership and cgroup path. Use the current session/creation and
lifecycle authorities, not a separate generic path registry. Runtime creates
storage automatically on the workspace filesystem outside tracking, proposed
`<workspace>/.dev-workspace-runtime/session-storage/<incarnation>/`, excluded
from Git before creation. Inventory rootfs/home/tmp/cache and private engine
state plus every writable bind. Normal arbitrary writes stay within these roots;
no model CLI registration or TMPDIR compliance is required.

Worktrees retain unique host-consistent absolute paths
`worktrees/<slug>/<project>` inside containers: Git common metadata stores those
paths. Resolve them through existing `session.ActiveRepositories` /
`DiscoverActiveRepositories`; skip unknown group entries. Canonical bare Git
object/ref/worktree metadata remains shared writable storage. No container-side
global worktree prune or shared Git GC based on missing peer paths. Existing
provider-owned cluster/upload data follows its recorded ownership/reference
contract, not naming or exclusive attribution guessed from a directory.

Mount host `/nix/store` read-only at the same path, with the exact host Nix daemon
socket as an explicit authority exception. Store paths/build reuse are retained;
daemon builds, roots and shared store writes are shared costs. The trusted daemon
client identity is not a hostile-tenant boundary. Typed, identity-bound host
helpers preserve deployment/devcluster/coordination workflows. Host MCP/dynamic
tools remain explicit host authority exceptions; no generic host shell, host
root/home mount or unrestricted container-control socket can bypass the boundary.

## Native execution and release gates

Set exactly one owned environment at `thread/start`; every explicit `turn/start`
reuses the runtime-resolved binding. Root/member/utility/terminal/queue/fork paths
must enforce the same identity. Endpoint replacement rotates transport identity
under the receipt; never adopt another container or replay an uncertain command.
Managed terminal commands enter the same container and accounted cgroup subtree.
A member view shows the whole development session, not one native thread.

**Cold activation gate:** prove the persisted binding is the correct owned
executor before native resume/fork can release queued work, goals or automatic
continuations. A later explicit-turn rebind is insufficient. Unknown/missing
binding refuses activation and keeps recovery held. If stock native cannot
provide this pre-execution guarantee, production adoption is blocked; any native
support would require a separately accepted scope, not an assumed patch.

Keep legacy host sessions unchanged. New containers are opt-in at creation;
no in-place process move or sandbox/TMPDIR change. Mixed-mode acceptance must
prove that existing local sessions still work while container threads cannot
select/fall back to local. The all-container demo's default-none/local-disabled
configuration alone does not establish this. No automatic idle unload policy is
introduced. Package/provider transitions must preserve original holds, retained
settings, uncertain submissions and generation fencing.

## Complete lifecycle contract

All CLI/portal paths use the same existing operation authority, ordered locks
and retryable journals. Resource reads never create/load/activate a container or
native thread. No planning statement authorizes a lifecycle action now.
The guide's existing worktree-directory “containers” must not be confused with
new Linux executor containers.

| Operation | Container, storage, binding and resource behavior |
| --- | --- |
| New session / approved-plan creation | Under original creation receipt, allocate fresh owned roots/container, register local endpoint and prove binding before initial root/member work. Record intent before mutation. Reconcile partial creation; never duplicate initial request or adopt uncertain resources. |
| Attach / start existing / terminal sync | Reuse exact runtime/storage. Managed panes/windows enter its container at stable paths. Preserve existing distinction: explicit start/attach may authorize execution; sync leaves recovered work held. Pure page/history reads do neither. |
| Stop | Preserve current terminal-only contract: stop exact managed tmux and disable automatic restoration as today. Do not kill the whole container, all native tools or detached work. Keep storage/binding and native holds unchanged. A stopped row may still show measured residual usage; pressure does not activate it. |
| Resume / Continue | Resume restores exact retained authority without unsolicited work. Continue/Send retain existing user-activation semantics. Validate binding before any automatic queue/goal release; otherwise refuse. Reuse storage; new process generation resets CPU deltas, not ownership or cooldowns. |
| Fork | Copy conversation and supported settings under existing fork journal only. Destination gets new session/environment/container and fresh writable storage. No source worktrees, tracking, artifacts, tmp/cache or clusters copied. Never execute destination work in source environment; if safe native fork/binding order is unavailable, fail the gate. |
| Explicit Archive | Repeat existing readiness/ownership checks and journal accepted policy. Quiesce proven native/team/utility/container writers, retain heads/prompts/tracking per original contract, then retire owned executor and remove disposable private runtime data only at the durable removal checkpoint. Confirmation explains rootfs/home/tmp/cache and uncommitted checkout loss. Unknown writer/removal leaves journal pending with surviving data protected. |
| Automatic / strict / abandoned archive | Keep the operation's original eligibility, merge/publication/cleanliness and confirmation rules; never turn pressure into archive authority. New-container policy must prove private data is discardable under that policy; otherwise show a storage-data hold and defer. Older accepted operations retain their exact policy, not a new rootfs rule. |
| Revive | Retain exact root/team and held prompts. Restore worktrees according to saved inventory, then fresh executor/rootfs with newly verified generation binding. Current committed-only archives recreate clean committed content; discarded private/uncommitted data does not reappear. Predecessor file/index snapshots restore exactly their recorded contents. Older complete/abandoned archives do not gain worktrees/snapshots. |
| Delete | Existing exact-session approval, dirty/force rules and journal govern. Quiesce only authorized proven writers, preserve required private recovery metadata/Git refs, remove exact owned container/storage at its checkpoint. Missing path is not completion proof; no deletion based only on names. |
| Portal restart | Existing server/executors and work remain intact; reconstruct one collector/cache and reconcile receipts. Resource clients reconnect to new snapshot epoch. No execution replay or session wake. |
| App Server / host / executor loss | Reconcile original session/generation and surviving processes/storage; never launch duplicate writers or infer an empty container from a missing connection. Honor native restoration holds; do not resume tools or goals automatically. Explicit recovery re-establishes binding before permitted work; old uncertain commands remain uncertain. |
| Provider switch | Preserve existing provider pause/resume ordering/settings and supported executor generation. Register/validate local binding on the destination before original resume; failure retains transition/recovery holds. No auth-distribution design added. |
| Package switch / rollback | Existing transition exclusion/quiescence and source/target capability checks apply to receipts, native protocol and retained executor binaries. Refuse incompatible target; keep pending operations recoverable by their original capable executor. Never discard data/receipts or reinterpret a container as local to enable rollback. |
| Failed/interrupted operation | Resume the same journal/operation ID. Prove each already-completed effect and exact ownership; preserve predecessor snapshots, local-first tracking receipts, synchronous predecessor rules and unknown-native outcomes. No broad cleanup or new-ID lifecycle retry. |

**Private data policy:** new rootfs/home/tmp/cache are runtime storage, not a new
archive backup format. Explicit new-container archival warns that these contents
are disposable, just as current checkout loss is explicit. Do not remove them
before writer quiescence and durable ownership/removal evidence. Automatic/strict
paths must not silently discard arbitrary files outside Git: until runtime can
prove their discardability under accepted policy, retain a storage-data hold
and require the existing explicit archive choice. This is a data-loss guard,
not a model-maintained registration list or permission to snapshot everything.
Revive does not recover discarded rootfs, reinstall arbitrary mutable state or
restore uncommitted files absent a supported predecessor snapshot.

Keep `archiveRecoveryPolicy`, tracking-sync/execution capability checks and
original journal projections. New executor receipts need compatible lifecycle
capability declarations; older packages must refuse rather than ignore them.
Archive captures structured queued prompts and leaves them held on revival;
branches remain. Archive/delete can reclaim storage only within their separately
authorized operation. Stopping, finishing work, hiding UI, expiry or disk pressure
never grants new lifecycle/delete authority.

## Accounting and shared collector

**Required for new container sessions:** current CPU cores and charged memory
from the verified cgroup v2 subtree containing the executor, its commands and
managed terminals. Controller/delegation availability and identity are production
release gates. `cpu.stat` delta / elapsed time reports cores (1.0 = one fully busy
core); never substitute lifetime CPU time. `memory.current` includes page cache.
Detached descendants still in that subtree count. Host App Server/model work,
portal and Nix daemon are shared. Missing controller/sample is unavailable, not
zero. Legacy coverage is explicitly partial/unavailable; cgroup I/O is not disk
storage and adds no requested graph feature. Monitoring sets no CPU/memory limit.

Use one collector owned by the existing portal startup/shutdown context. One
5-second sampling loop reads host CPU/memory and all owned session cgroups,
then publishes one immutable versioned cache. No loop/process per tab, request,
row or session. Current deployment is one portal process per registered workspace
(`main.go` passes one workspace to `NewContext`): host samples repeat cheaply if
multiple workspaces share a host, while each inventories only its own sessions.
Do not add a global host daemon merely to remove those few proc reads.

| Sample/policy | Default |
| --- | --- |
| Host CPU/memory | Every 5 s: CPU percent of total host capacity; memory total minus MemAvailable, swap in details. |
| Session CPU/memory | Same 5 s loop; CPU current cores, current charged bytes, controller/identity coverage and age. |
| Filesystem capacity | `statvfs` every 30 s, used/(used+user-available), exact bytes and mount identity. Continues without browsers. |
| Session disk | Target every 30 min, staggered, cached directory allocated bytes on current ext4. Own freshness independent of CPU/memory. |
| Pressure entry/recovery | Above 90% on two consecutive 30-second samples; below 85% for five minutes. Configurable. |
| Cleanup priority/cooldown | All runnable considered; configurable >=5 GiB first. Minimum 1 h; no-reclaim 6 h then 24 h, persisted. |

Disk v1 is a serial cancellable directory walk, not an unproven O(1) container
counter, project quota or sparse image. Count `st_blocks*512` for reachable owned
paths, deduplicate known hardlinks/device-inodes and nested backing roots; do not
follow symlinks/cross unowned mounts. Complete declared writable inventory does
not mean exclusive/reclaimable-byte accounting. Deleted-but-open files retain
blocks outside scans; global statvfs captures their pressure. Shared/reflink/
snapshot/provider limits remain explicit; shared Git/Nix is not charged to each
session. Legacy known-path totals are lower bounds. Unknown/stale/partial is not
zero and totals need not reconcile with host usage.

One nonoverlapping scanner and nonblocking per-filesystem lock serialize scan
work across portal instances. Target slices <=2 s or 10,000 entries, aggregate
30 s per 5 min, bounded memory and fair continuation. Keep last complete and
partial timestamps; interrupted partial walks may restart without deleting the
last result. Kernel I/O is not strictly preemptible: show overruns/backoff, never
force unlimited refresh under pressure. If OS nice/ionice is useful, apply it
only to a scanner helper, not a Go goroutine or the whole portal. Browsers never
trigger walks. Provider/shared scans use the same budget. A future image backend
requires separately proven privilege/capacity/discard semantics and is not v1.

## Permanent counters and Resources table

Add global-menu **Resources**, route **GET /resources**. Keep the existing
workspace overview and POST `/sessions` creation handler unchanged. No existing
exact `/resources` handler was found; reserve it before generic slug routing.
Avoid “Sessions” navigation ambiguity with Codex's transcript selection.

Render one reusable sticky utility row on **all HTML portal pages**, including
operations, clusters and source-file pages without sidebars. Host CPU%, used RAM
and disk% remain visible while scrolling. A popover adds available bytes, swap,
mounts, shared costs, sample ages and errors. Session pages add their own compact
CPU cores/RAM/disk group, aggregating the whole session even in member views.
Settings retains deeper ownership/coverage/cleanup details. Compact narrow
layouts use two short rows; do not hide host metrics behind a menu or obstruct
the composer/content. Values below are illustrative:

```text
Host     CPU 18%   RAM 31/94 GiB   Disk 88%   [details]
Session  CPU 0.6 cores   RAM 1.2 GiB   Disk 8.4 GiB   [Actions ▾]
```

Move Fork/Archive/Delete into one **Actions** native auto-popover, with applicable
Revive/Retry actions. Retain existing button IDs, handlers, pending-state rules,
identity checks, confirmations and destructive styling. This changes placement,
not permission or archive/deletion semantics. Reuse existing sidebar native
popover styles; Escape/light-dismiss/focus return and accessible button labels
are required. Avoid an ARIA menu role unless full menu-keyboard behavior exists.

Resources table columns: Name/link and status; CPU current cores; Memory current
charged bytes; Disk allocated bytes; freshness/coverage/mode. Default to open
sessions, disk descending; provide stopped/archived filters. Stopped sessions
can retain files/processes; show actual sample or last-known age, never wake
anything to fill a row. Archived rows show retained disk/historical samples
clearly; zero only follows verified absence or an actual measured zero, never
an absent process/unknown controller. Disk has its own timestamp.

Column buttons toggle numeric ascending/descending with visible arrows and
`aria-sort`; default disk descending, stable ties by session ID, unknown/invalid
values last in either direction. Encode sort/filter in URL query. Update order
on shared samples without replacing row nodes or losing focus, selected text or
scroll context. No polling per row, cumulative-CPU default, graph/history database
or chart-heavy dashboard. Partial values retain coverage labels; stale samples
never look live.

## Cache API and visible-document delivery

Minimal interfaces: cached `GET /api/resources` with authorized current-session
or table scope, and one resource SSE endpoint carrying the same snapshots. One
browser resource controller per document feeds host, selected-session and table
widgets. No API accepts arbitrary paths/cgroups/native IDs/endpoints; resolve
from authorized runtime identities. Config holds intervals/budgets/thresholds
and creation policy, not user-registered ownership roots.

Each visible document has at most one SSE stream: host+selected session, or
host+table rows. Server sends a full cache snapshot on subscription with
`{epoch,sequence}` and one bounded latest-wins pending frame per subscriber;
slow clients are disconnected after a write deadline, never block collection
or accumulate history. SSE snapshots are observations, not a new durable log.
A cached GET may paint immediately, then the stream's atomic initial snapshot
replaces it only if newer; reject stale responses, old epochs and generation
results. Reconnect starts from current cache, with no event-history replay.

On `document.hidden` or `pagehide`, close resource SSE, abort reads and cancel
resource UI/reconnect/age timers. On visible/pageshow, reset client generation,
read current cache and subscribe once; use its measured age until the next shared
sample. No catch-up loop or collector wake. Scope this change to resource updates
and preserve existing visibility-aware conversation behavior. Backend sampling,
serial scans and pressure handling continue with zero viewers. Per-visible-tab
streams are cheap: no SharedWorker/BroadcastChannel tab leader election needed.

## Pressure cleanup and admission

One bounded pass considers all executable open sessions, known >=5 GiB first;
stale/shared attribution must not exclude a possible reclaimer. Archived,
stopped, held, creating and lifecycle-recovery sessions are deferred, not revived.
An authenticated operator-policy control event goes through the session's own
lead to coordinate its team. Busy work checkpoints at a safe boundary, removes
proven unnecessary owned outputs and resumes original work. Use expected-turn-ID
steering with fresh admission checks; no SIGSTOP, forced process kill or generic
continuation instruction.

Idle v1 admits only an already loaded executable idle session with no active/
pending goal continuation, queued user work, unresolved approval/question or
uncertain submission. Under existing submission admission, start one direct
maintenance turn **without resume**, preserve saved settings and return idle.
All other idle states are visibly deferred. New explicit user work retains
normal precedence. **Maintenance gate:** prove native completion and racing
input cannot release unrelated queues/goals. If unsupported, do not enable even
this idle path; full idle coverage cannot be advertised. No goal pause/delete/
reorder/requeue surgery. Busy steering remains independently deliverable.

One versioned private resource sidecar persists filesystem/episode, exact session
incarnation/root/generation, stable request ID, prior busy/idle state, sample,
receipt/result and next eligibility. Persist before send, at most one outstanding
request per session, coalesce continued pressure. Same-ID reconciliation for
lost acknowledgements; uncertainty stays pending, never new-ID retry flood.
Retry proven non-submissions with bounded backoff. Cooldown survives restart,
threshold changes and pressure clearing: 1 h minimum, then 6 h/24 h after repeated
no-reclaim. Clear undelivered requests on recovery; accepted work finishes safely.
Archive/delete retire pending requests only within their authorized operation.

Cleanup may release proven obsolete owned files/roots, not source/uncommitted
work, live images, recovery records, branches/worktrees or another owner. Shared
Nix retention/GC remains a host operation protecting deployment/recovery roots;
no unrestricted GC or lifecycle action. Deleted-but-open reclaim may require an
application's safe descriptor release; do not kill live work or promise immediate
reclaim. Report requested/deferred/running/completed/no-reclaim/uncertain states.
Global free-space changes are not proof one session caused them. Shared and
unattributed pressure/inability to reclaim remain visible.

## Engineering packages, dependencies and acceptance

These are authorized implementation packages, released only after their stated
capability gates and contracts. Architect edits only this design. Keep the
runtime/protocol/lifecycle adapter under one implementation owner where files
and invariants overlap. Collector and UI become independent after cached API and
identity contracts are settled. Repositories are `dev-workspace` and `codex-web`;
site host changes, if necessary, require separately scoped deployment. No native
rebuild or new monitoring/storage framework is planned.

| Order/package | Boundaries and dependency | Acceptance before delivery |
| --- | --- | --- |
| 1. Extend disposable native proof | Existing fixture, codex-web protocol, local dynamic registration; before production creation code. | Cold resume/fork before auto queue/goal work; mixed local/container modes; independent team/utility/native-child/terminal bindings; authenticated local ownership and loss/replacement. Any failed binding gate blocks adoption, not silently drops a lifecycle path. |
| 2. Runtime/lifecycle adapter | Existing launchers, session ownership/creation/fork/archive/revive/delete journals, provider/package transition contracts; depends on proof. | Every matrix row: positive, interrupt before/after effects, retry, wrong generation/identity, uncertain native result and failure with data intact. Current committed-only and predecessor snapshot restores, held prompts, terminal-only Stop, fresh fork storage and rollback refusal. |
| 3. Collection/cache/fan-out | Small resources component in portal lifetime, existing ownership adapters, cgroup receipts, serial scanner and cached/SSE routes; stable receipt/API first. | CPU delta/cores, charged memory, controller/delegation absence not zero; terminal/detached coverage; allocated blocks/hardlinks/sparse/symlink/mount/deleted-open limits; scan I/O/memory fairness; single sampler across viewers; latest-only bounded slow clients/restart epochs. |
| 4. UI | Shared utility-row template, Resources table, session Actions and Settings module/styles; can use API fixtures independently of runtime once contract fixed. | All portal pages, narrow layouts, sticky visibility, keyboard/popover confirmations, numeric missing-last stable sorting with URL state, focus/DOM preservation, whole-session member totals, no per-row polls, hidden zero resource reads/timers and fresh visible resubscribe. |
| 5. Pressure | Existing admission/durable-send/team routing plus resource sidecar; depends on metrics and separate maintenance gate. | Sustained entry/hysteresis, all-runnable priority, held/stopped defer, busy resume, admitted idle return, concurrent user input/goal/queue preservation, no lifecycle authority, restart/lost-ack dedup and 1 h/6 h/24 h backoff with no reclaim. |

Quick checks use deterministic clocks, ownership/metrics/HTTP/browser fixtures
and existing lifecycle regressions. Commit intended implementation and quick
checks before mandatory independent review, then longer actual-native/container
fault-injection and browser integration through the prescribed watcher. Include
executor memory/CPU overhead at realistic idle/active counts and scanner impact.
Architect contract work runs none of these checks. Implementation verification
follows this order. New-session opt-in rollout follows the gates;
observation/UI may ship independently, but do not label the full feature complete
without all required lifecycle and new-session CPU/memory acceptance cases.

## Concrete package contracts and edit ownership

These observational interfaces are stable independently of native persistence;
they do not invent a supported executor receipt or authorize dependent work while
the cold gate is unresolved. Final receipt serialization/binding activation stays
with the runtime owner after the proof. No production collector/UI assignments
are released merely to keep members busy. Lead owns assignment and serial Git
windows in shared worktrees; the owner names below are proposed package owners.

### Internal inventory and cache

`portal/internal/resources/` owns measurement/cache types and algorithms, with
no imports of web/session/native clients and no Podman discovery or lifecycle
mutation. Runtime/web integration supplies a validated `SessionTarget` value:

- `ID` (stable opaque cache key, from current session ObservationIdentity and
  runtime incarnation as applicable), `Slug`, display name/state, archived/stopped
  flags and `Mode` (`container` or `legacy`). Display state is existing cached
  portal state, not new native activity polling.
- `ExecutionGeneration` opaque identity; optional verified `CgroupRoot` with
  expected ownership/filesystem identity. Missing reference explicitly means
  unavailable; collector never guesses PID ancestry or reuses the shared server
  service. Generation change resets CPU baseline; first sample has no CPU rate.
- Exact `DiskRoots` with canonical path, mount identity and private/shared class,
  plus coverage (`ownedPaths` or `knownPathsOnly`). Existing verified worktrees,
  provider ownership and future runtime receipts supply these; no external
  registry, arbitrary browser paths or group-name inference.

The adapter refreshes inventory from the existing session catalog/ownership
readers on a bounded background cadence (30 s, or mutation invalidation), not
per HTTP request. Preserve last inventory with an unavailable/stale marker on
read failure; do not turn failure into all sessions removed. Invalid ownership
invalidates that sample. A disappeared cgroup alone is not measured zero or
proof of a lifecycle completion. Keep archived roots/retained disk distinct
from historical pre-archive usage. This inventory is **never cleanup admission
or lifecycle authority**; actions use fresh original checks.

Minimal collector API: `New(Config)`, `ReplaceInventory([]SessionTarget)`,
`Run(context.Context)`, `Snapshot()` and atomic
`Subscribe() (currentSnapshot, latestChannel, cancel)`. Exact exported Go names
may vary together, but semantics cannot. One Run owns one sampler plus one serial
cancellable walker task; bounded subscriber channels have capacity one and replace
older pending snapshots. No sampler per subscription. Snapshots are immutable
copies, and subscription/current publication is atomic so no initial update gap.
Collector storage uses existing
`userstate.WorkspaceDirectory(UserStateRoot,"resources",Workspace)` namespace
from integration; no new global service/registry. Persist observational complete
and partial disk samples, not process handles or synthetic zero on restart.

### Browser snapshot v1

JSON envelope: `schema:1`, `epoch`, increasing `sequence`, `generatedAt`, `host`,
`sessions` and `pressure`. Host has `cpuPercent`, `memoryBytes`, `memoryTotalBytes`
and filesystem capacity entries (`id`, used/available bytes and usedPercent).
Session row has `id`, `slug`, `name`, existing `state`, `mode`, `cpuCores`,
`memoryBytes`, `diskBytes`, and coverage. Each numeric observation uses the same
small shape `{value:number|null,sampledAt:string|null,status,reason?}`; status is
`ok|stale|partial|unavailable`, timestamp is UTC RFC3339. Slot name fixes units;
byte values are integers. Unknown is null, never fabricated zero. Disk scan age
is independent of CPU/memory; stale values may remain visible with status.
No native IDs, paths, cgroup names, secrets or endpoint URLs appear in snapshots.
`pressure` supplies display state/episode and counts, never a browser command.

Routes: `GET /resources`; cached `GET /api/resources` and
`GET /api/resources/events`. Query `scope=host|session|all`, with validated `slug`
only for session scope. Default host. Both routes authorize/filter the same
snapshot through existing workspace/session lookup rules. `all` serves the table
including visible filter states; no native wake and no per-row API. Browser sort
is `/resources?sort=disk&direction=desc&state=open` (CPU/memory/name alternatives).
SSE sends `event: snapshot`, epoch/sequence event ID and complete scoped JSON;
no history replay. Atomic initial current snapshot closes any GET/stream gap.
Use no-cache, a bounded write deadline and latest-only queue. Each visible page
owns one controller and stream; rejected epoch/sequence/aborted-request callbacks
cannot replace newer state. Hidden means resource streams/timers/reads are off,
not just ignoring their results.

### File and dependency packages

| Proposed owner / release | Exclusive files | Complete output and quick checks |
| --- | --- | --- |
| implementer0: proof now | Existing `container_executor_demo_test.go`, `container_executor_demo_backend_test.go`, `docs/container-executor-demo.md` under dev-workspace | Source/schema evidence plus smallest actual cold regression; complete proof cases as supported. Compile/skip via `env -u CONTAINER_EXECUTOR_DEMO nix develop --command go -C portal test -mod=readonly -tags=container_executor_demo ./cmd/workspace-portal -run '^TestContainerExecutorDemo$' -count=1 -timeout=45s`. Commit/review before uncertain runs. No production native-client changes hidden in fixture. |
| implementer1: collector after release | New `portal/internal/resources/*.go` and tests only; package owns v1 type definitions | Inventory identity/generation resets, proc/cgroup math, missing controllers, allocated scan/budgets, cache persistence and atomic latest subscription. `nix develop --command go -C portal test -mod=readonly ./internal/resources`. No server.go, templates, runtime receipts or go.mod changes. |
| implementer2: UI after v1 contract/release | New `static/resources.js`, `static/resources.css`, `templates/resources.html`, utility partial; existing HTML templates and app.js only for Actions/menu integration; resource browser tests | Consume exact v1 fixtures; all-page strip/Actions, sorting/focus, one visibility-aware stream. `nix develop --command node --check portal/internal/web/static/resources.js` and `nix develop --command node --test portal/internal/web/resources_browser_test.cjs`. Preserve existing action handlers and asset-version tests. No server.go or collector implementation. |
| implementer3: web integration after collector API/release | New `portal/internal/web/resources.go`, `resources_test.go`; sole owner of `server.go` resource fields/routes/lifetime wiring and relevant package-test registration | Build read-only inventory adapter from session catalog/verified roots; start one collector in operationContext/WG, apply normal HTTP authorization, serve cached GET/SSE/page. `nix develop --command go -C portal test -mod=readonly ./internal/web -run 'TestResource'`. No duplicate collector or per-request filesystem work. Coordinate central files with runtime owner before handover. |
| Runtime/protocol: one lead-assigned owner after proof | dev-workspace existing libexec/session/workspacecodex/team/lifecycle/Nix contracts; codex-web typed environment/native admission interfaces in its own worktree | Complete lifecycle matrix plus receipt-backed Target adapter contribution. Do not independently edit server.go while web owner holds it. Codex-web changes stay one dependency-owned package until proven native semantics and typed contract settle; pin/module update has one integration owner afterward. |

If proof blocks, report that result and stop dependent packages; these prepared
contracts are not a claim UI progress fulfills the full request. If work is
released, shared repository Git operations/commits are serialized through lead
and stage only package-owned paths; a shared worktree is not a file-ownership
exception. Runtime and web central-file edits have explicit handover rather than
parallel patching. No other package edits the demo fixture or its evidence.

Acceptance across packages includes one sampler with multiple tabs and zero
viewers, latest-only slow subscriber behavior, cancel/resubscribe races, wrong
session/generation rejection, no absent-as-zero and numeric sorting preserving
row identity. Lifecycle/maintenance native tests remain separate gates. Long or
uncertain suites follow committed quick checks and independent final review,
then the existing watcher procedure; quick-check commands are planned here,
not run by architect. Runtime/protocol docs belong to their existing guides;
collector/UI docs update the portal guide through the integration owner to avoid
multiple writers to one explanation.

## Source basis and demonstration boundary

Repository planning baseline is the session feature worktree at passed head
`6c3ec46456f2349ad4e6c37d12b676d1a8f42d67`. Relevant contracts read:
`docs/session-archive-recovery.md` in full; `docs/dev-sessions.md` Starting,
Attaching/syncing, Manual archival and Runtime ownership; workspace lifecycle
procedure; and portal recovery/visibility documentation. Original recovery
contracts take precedence over a shorthand matrix description.

Concrete UI/runtime anchors: `portal/internal/web/templates/index.html:107`
(shared native popover), `session.html:38` (existing lifecycle controls),
`static/style.css:398` (popover styles), `static/app.js:2575` (visibility pattern),
`web/server.go:770` (page/creation routing) and
`portal/cmd/workspace-portal/main.go:406` (one workspace `NewContext`).
Use a shared utility-row partial across templates, not a session-sidebar-only
addition or broad unrelated layout refactor.

Native source 0.165.0:
`/nix/store/j4xcz959sk3k5isb6q29gpyivjym37j9-source/codex-rs/`:
`exec-server/src/environment_toml.rs:26` (stdio configuration),
`app-server-protocol/src/protocol/common.rs:1243` (experimental environment/add),
`protocol/v2/thread.rs:136` and `turn.rs:220` (thread/turn selection),
`core/src/tools/runtimes/unified_exec.rs:640`, patch runtime:177 and image
handler:143 (actual tools), `tools/handlers/mod.rs:199` (selection refusal),
`core/src/agent/control.rs:655` (loaded-parent inheritance).
Cold resume releases queues/goals (`codex-web/codex/client.go:4584`);
`workspacecodex/recovery.go:35` preserves the existing activation boundary.
`thread/fork.deferGoalContinuation` resumes normal continuation after the next
explicit turn, so it does not solve maintenance admission.

The completed demo used one isolated stock host App Server, two rootless Podman
minimal rootfs containers and static stdio executors, with synthetic Responses
and fixture-only credentials. It tested actual native tools and failure cases,
not dynamic local registration, complete lifecycle or resource collection.
No demonstration source or evidence was changed for this revision. CI success
at the same head is recorded in
[CI receipt](verification/ci-run-41247930258-result.json); earlier “in progress”
text below is the retained publication checkpoint, now superseded by success.

## Current release-blocker evidence

Architect read the [cold run log](verification/cold-gate-run-1.log),
[result](verification/cold-gate-run-1-result.json),
[command receipt](verification/cold-gate-run-1-command.json) and
[gate artifact](verification/container-executor-1540340711/cold-resume-gate.json).
Tested head is `36f068346c02ed61a1769e5ea1240d65579e0546`; the same opt-in fixture
adds `CONTAINER_EXECUTOR_COLD_RESUME=1`. Command elapsed was 27.654 seconds,
exit 1; Go reports 18.66 seconds for the test. Installed raw binary remains
`codex-cli 0.165.0`. All original command/stdin/patch/image, shared Git/Nix and
unknown/lost-executor baseline assertions passed before the restart.

After host App Server restart, `thread/resume` returned `environments: []` for
the retained alpha thread. The actual native command dispatched once but had
no usable execution environment; alpha, beta and host sentinel paths all stayed
absent. This is a failed required restoration capability, not observed host
fallback or a test timeout. Queue/goal/fork/dynamic-registration expansion stopped
at this prerequisite; those behaviors remain unproven, not removed from scope.
The reviewed/quick-checked gate correctly fails the desired contract.

Implementer0 owns independent exact-resource reconciliation. Lead reports the
fixture root absent and App Server PIDs 648160/650155 gone; final cleanup receipt
is pending that owner. Architect performs no duplicate cleanup or runtime probe.

[Latest-stable investigation](verification/latest-stable-cold-resume.md) reports
0.166.0 exists but its bounded source/release inspection establishes no executor
binding persistence/restoration fix. It was not an upgrade or execution test.
A possible separately approved native fix would persist the selected execution
environment and restore/validate it before any automatic work; fork must bind
the destination safely, not inherit source execution accidentally. This is an
execution problem, not an OAuth-sharing problem. No patch, build, upgrade or
alternate auth architecture is undertaken. The accepted full plan and prepared
interfaces stay pending the dependency/product decision; UI-only progress would
not satisfy the full request.

## Baseline demonstration ledger and limits

**Demo passed; production feature remains a specification.** Architect read
[run 2 log](verification/demo-run-2.log),
[result receipt](verification/demo-run-2-result.json) and
[exact command/environment receipt](verification/demo-run-2-command.json).
Tested head: `6c3ec46456f2349ad4e6c37d12b676d1a8f42d67`, based on
`c2182254d29c4175c3e9fe4267e5a92dd1da6b79`; lead reports one coherent final
commit, three files, +732 lines. Fixture documentation:
[container-executor-demo.md](../../worktrees/2026-10-29-workspace-resource-monitoring/dev-workspace/docs/container-executor-demo.md).

The prescribed fresh Luna/low watcher ran this command in the feature worktree:

```sh
nix develop --command go -C portal test -mod=readonly \
  -tags=container_executor_demo ./cmd/workspace-portal \
  -run '^TestContainerExecutorDemo$' -count=1 -v -timeout=10m
```

Result: **exit 0, 25.818 seconds command elapsed**; the Go test reports 17.92
seconds. The command receipt records all fixture-only enablement and existing
Nix binary paths. Native identity is stock `codex-cli 0.165.0` at the previously
recorded raw binary path. No Codex/kernel/OS image rebuild was used.

| Observed assertion | Run 2 evidence |
| --- | --- |
| Two real executors | Alpha mount/PID namespaces `4026534860`/`4026534863`; beta `4026534920`/`4026534923`. Both map namespace root to host UID1000 and share the Podman rootless user namespace `4026534855`; this is not a claim of different host UIDs. |
| Command and interactive process | `demo-route-alpha` and `demo-route-beta` each dispatch once and return their marker; `demo-stdin-open` creates a running native session, then `demo-stdin-write` returns `stdin-alpha:fixture-input`. |
| Native patch and images | Both `demo-patch-*` calls modify the selected same-path fixture; both `demo-image-*` calls deliver distinct PNG image content to the synthetic backend. Final fixture assertions confirm host/sibling sentinels were unchanged. |
| Shared Nix | Both command outputs reject a store write as read-only, then read daemon version 2.34.9/Trusted1. This is a read-only test operation, not a read-only daemon authority claim. |
| Shared Git/private worktrees | Both report the same fixture `shared.git` with separate object hashes; fixture verifies objects on host and private worktree effects at unique host-consistent paths. No canonical repository was used. |
| Unknown/lost environment | Unknown ID returns RPC -32600; after beta loss, actual native `exec_command` returns `exec-server transport disconnected`. Final sentinels prove no host/sibling fallback in these exercised cases. |
| Auth separation | One private host App Server uses a local synthetic model provider/dummy key. Container local-transport executors run without subscription credentials/login. No real OAuth/refresh behavior was tested. |

Run 2 uses private **persisted** threads, the existing completion-history helper,
and disabled plugins/apps/remote plugins. The final fixture and documentation
replace the first attempt's invalid ephemeral-history assumptions. Evidence
subdirectory is `verification/container-executor-496923579/`; transient owned
root was `/tmp/container-executor-demo-2937670755`, host App Server PID 2174853.
The run exits successfully through fixture teardown. Podman cgroup-session
warnings/fallback to cgroupfs are logged; they do not establish CPU/memory
attribution. Architect read implementer0's independent
[acceptance and cleanup receipt](verification/container-executor-496923579/acceptance-cleanup.json):
the exact fixture root/private store/runtime are absent, App Server PID/process
group 2174853 is gone, and the scoped read-only candidate scan found no remaining
owned processes. Verification did not invoke Podman after private-state removal
or recreate that state. Cleanup is complete; no rerun was needed.

Review history, as reported by lead: reviewer0 covered all four lanes at initial
`dfb76aff35b2a1a33fa610afeb08619920151403` with no Blocking/Important findings;
its advisory was addressed at `0feb8a90`. Focused general/risk review at
`57b4cd0d` caught Blocking use of ephemeral includeTurns before run 2. The
persisted-thread correction at final `6c3ec464` was accepted by direct inspection
and quick checks under the narrow-fix rule. Review alone was not native proof.
Lead reports the feature branch was published over SSH at the same passed head
`6c3ec46456f2349ad4e6c37d12b676d1a8f42d67`, with remote proof and master still at
`c2182254d29c4175c3e9fe4267e5a92dd1da6b79`. It awaits merge approval; no merge or
production deployment occurred. CI run `41247930258` was in progress at that
publication checkpoint. This is a completed demonstration branch, not a ready
production resource-monitoring feature.

Run 1 at `0feb8a90` failed after 26.657 seconds. Implementer0 diagnosed completion
polling of persisted history on an ephemeral thread, despite a successful alpha
native command (251 ms) and isolated private-file effects. The apparent leftover
containers were a harness error treating Podman warning stderr as container-list
stdout. Optional startup plugins also fetched marketplace/unauthenticated
featured-plugin data; **run 1 was not local-only**, although no real auth/model
service was used. That diagnosis, the reviewed correction and run 2 supersede the
initial unexplained-timeout status; no blind retry or native rebuild was used.
See `verification/demo-run-1.log` and its result/evidence artifacts for history.

Session identity checks matched exact tracking cwd/trusted binding, with both
DEV_SESSION variables absent. Earlier namespace/Podman/Nix/Git smoke results are
prerequisites, not substitutes for the actual native run above. Source version
matches the binary; exact build/source correspondence remains unproven outside
the actual capabilities exercised successfully here.

Still unproven and outside this demo: cold resume/fork before queued/goal
execution, migration/mixed legacy operation, universal tool/terminal/
MCP coverage, independent native-child/utility inheritance, production cgroup
ownership, disk-accounting overhead, image discard/trim, and maintenance idle
queue/goal races. Production adoption requires the explicit gates in this
specification; the successful demo does not remove them. No installed runtime,
real credentials or development-session lifecycle state was changed.
Existing host OAuth remains unchanged and is not an unresolved credential-sharing
gate for the chosen single-server design.
