# Kernel livepatch recommendation for node5.brq and node25.prg

Packages A through H are complete for this investigation. The unavailable
current-node snapshot and all activation limits remain explicit.

## Status and scope

This is an investigation and operator recommendation. It authorizes no module
load or unload, kernel transition, process termination, build, configuration
change, deployment, or reboot.

The decision is whether either affected Linux 6.12.113 boot can safely receive
livepatches after the NFS client-lifetime failure, including whether release
`6.12.113.1` can be omitted while later releases are applied. The answer must
cover the exact fix, the numbered-release and loader contracts, the state of
both nodes, recovery, and what remains untested.

## Evidence authorities

- The supplied stacks in `plan.md` show tasks blocked in
  `kernfs_drain` -> `nfs_free_server` on both nodes. They establish the
  symptom reported by the user, but not the dates, complete Oops identity,
  current task state, or current livepatch state.
- The exact production selection is vpsFree.cz configuration
  `9cec687a676a8648df5f8c2167158d8b3bc5c256`, which pins vpsAdminOS
  `7019f933390d65284f5a1b0fc4ce51a35de6f55f` and Linux
  `1dfea587406b7dd79973831d1677fb2418e5e9aa`. Later inspected vpsAdminOS
  heads retain the same one-chain constraint.
- `docs/os/livepatches/6.12.113.md` is the release-specific operator
  authority. `docs/os/livepatches/process.md` is the numbered-stack and
  manager authority.
- Package B (`implementer0`) is complete in
  [`runtime-evidence.md`](runtime-evidence.md). It identifies three matching
  Oopses and provides the bounded operator snapshot needed to close the current
  runtime gap. Direct collection remains blocked by trusted SSH access.
- Package C (`implementer1`) is complete in
  [`livepatch-analysis.md`](livepatch-analysis.md). It supplies the exact
  catalog, module, loader, lineage, later-release, kernel taint-gate, rollback,
  and selective-track analysis.
- Package E (`implementer2`) is complete in
  [`deployment-topology.md`](deployment-topology.md). It supplies the exact
  configuration inputs, machine precedence, branch/pin, dormant deployment,
  activation and rollback topology.
- Package F (`implementer3`) is complete in
  [`vpsadmin-coverage-model.md`](vpsadmin-coverage-model.md). It supplies the
  existing vpsAdmin evidence and event model, security-advisory matching
  semantics, missing coverage/health fields, boot-epoch rules, and the minimum
  fail-closed additive contract.
- Package H (`implementer4`) is complete in
  [`version-variant-analysis.md`](version-variant-analysis.md). It supplies the
  exact catalog/parser limits, registered-variant shape, artifact and
  qualification consequences, version-label hazards, and force mechanics used
  by Package G.

## Settled safety and compatibility invariants

1. A numbered release set is one exact contiguous prefix: native,
   `6.12.113.1`, `.2`, and so on. The manager loads only the next ordinal,
   rejects gaps, and rolls back only from the active tip. An additive later
   module changes only its own functions, but it does not make an earlier
   ordinal optional.
2. The documented `6.12.113.1` eligibility boundary is a healthy native
   6.12.113 boot covered by the applicable artifact and compatibility
   qualification. The target page explicitly excludes a boot that has already
   hit the target failure, an unexplained Oops, or another unreliable state.
3. `6.12.113.1` is preventive. It cannot repair an already-freed client,
   interrupted shutdown work, blocked `kernfs_drain`, uncertain RPC/NFS state,
   application state, or filesystem state.
4. The supported path never forces a transition. Force is considered below only
   as an explicitly unsupported break-glass action under the user's stated risk
   appetite. A timeout, nonzero `transition`, unexpected module, gap, wrong
   identity, warning, or workload regression stops an ordinary operation.
   Disabling automatic loading or rolling back configuration does not restore
   the live kernel state.
5. Version strings alone are insufficient. Any candidate must match the exact
   running kernel build, module and input digest, manifest, emitted function
   closure, lineage, captured realization, and applicable qualification.
6. Later source inclusion or a successful clean-boot qualification does not
   establish safety on these already-Oopsed boots. Production activation would
   need separate authorization even if a technically loadable candidate were
   demonstrated.

## Exact NFS release identity

The reviewed release record identifies `6.12.113.1` as additive
(`replace=0`), payload revision 1, with no livepatch predecessor or prerequisite.
Its downstream source commit is
`vpsfreecz/linux@02beaa9040c47f489991bac14c0bdc00b7a737c9`; no upstream or
stable commit is assigned to this selected v2 change.

The expected emitted replacement closure is:

- `vmlinux:nfs_free_server@0`
- `vmlinux:nfs_init_server.isra.0@1`
- `vmlinux:shutdown_store@1`

The source correction drains NFS server sysfs before releasing client state.
The supplied blocked stacks already contain `nfs_free_server`, and the fresh
Oops trace contains `shutdown_store`; C confirms that both are emitted `.1`
redirects. B could not freshly verify whether the supplied blocked frames still
exist. Regardless of convergence mechanics, the documented eligibility
exclusion prevents treating `.1` as recovery on these boot epochs.

## Observed failure identity

Package B found three matching NULL dereferences in the one-month log window:

- node5.brq at `2026-11-09T23:19:48.010345+01:00`
- node25.prg at `2026-11-12T11:20:27.500753+01:00`
- node5.brq again at `2026-11-21T15:29:05.676532+01:00`

All three report address/CR2 `0x28`, RIP `rpc_cancel_tasks+0x4f/0xb0`,
`process.rb:68`, and kernel `6.12.113 #1-vpsAdminOS`, with the observed path
including `shutdown_store` through the kernfs write and VFS write path. This
ties both nodes and node5's repeat event to the NFS client-lifetime failure
class. The first node5 event and the node25 event were untainted at the Oops;
node5's second event reported `G D` from the earlier Oops. Each faulting process
then reported exit with IRQs disabled and `preempt_count 1`. These facts increase
the reason not to infer that the remaining kernel state is reliable.

Current boot continuity, taint, module state, and current task stacks are not
yet observed because the authorized shell key is rejected; host-key verification
is also not established for node5. No verification was bypassed. The exact
read-only snapshot commands and access limits are preserved in the B evidence.

The exact configuration and source identities are recorded above and traced to
their node channel selections, flake input and kernel catalog pin in C evidence.

### Likely reason the waits are permanent

The trace/source combination supports this mechanism: `shutdown_store` faults
inside `kernfs_fop_write_iter` while the kernfs write callback holds an active
reference. Kernel Oops handling takes the faulting task into death/exit rather
than normally unwinding and returning through the callback path, so the
ordinary active-reference release after the callback is not executed. Later NFS
teardown deactivates the sysfs node and waits in `kernfs_drain` for active
references to reach zero; the leaked reference has no ordinary remaining owner
which can decrement it.

The shown node5 task is itself exiting through task-work/mount cleanup. The
shown node25 waiter is a kworker in NFS delegation/RPC/superblock cleanup and
need not be the original Oopsing process; it can be a later teardown consumer
waiting on the leaked reference. This makes spontaneous completion unlikely and
supports the user's long-lived-stuck assumption. It remains a source/trace
inference, not a fresh observation of either node's current boot, reference
count or task identities.

## Decision table

| Candidate | Current conclusion | Evidence boundary |
| --- | --- | --- |
| Load `6.12.113.1` on either affected boot | Do not recommend | The release page excludes a boot after the target failure/Oops and says the patch cannot repair the resulting state. |
| Skip `.1` and load the published `.2` or later modules | Impossible with the current artifacts and manager | The manager requires a contiguous root-to-tip stack, and every later module's `pre_patch` callback checks its exact predecessor release/state and returns `-ESTALE` without it. Names and digests also bind the published lineage. |
| Register target `.5`, variant `b`, which omits `.1` | Recommended engineering model if implementation is authorized | Four new native-rooted stages carry source ordinals `.2-.5`; the logical target groups the plan but does not replace its physical lineage, qualification or explicit omissions. |
| Force `.1`, then normally converge published `.2-.5` | Mechanically viable but unsupported break-glass option under strict evidence and recovery gates | If every pending task is one of the same long-lived stuck identities and never resumes, `.1` can publish its predecessor state and the disjoint later transitions may converge. Force globally bypasses the proof for all pending tasks, current tooling loses that provenance, resumed tasks continue native frames, and upstream says reboot/apply no more patches. |
| Load a later module directly outside the numbered manager | Untested and unsupported unless separately proven | Requires an independently identified artifact built for the native target, no inherited or overlapping lineage, exact-build compatibility, clean transition evidence, and an operator path that does not misrepresent the numbered release. It still would not make an already-Oopsed boot eligible under the current policy. |
| Leave these boots unchanged until controlled recovery | Minimum interim action | Avoids adding another irreversible or stuck transition. It does not fix the NFS state or remove operational risk. |
| Fail over/fence as required and reboot into an approved native-fixed generation | Recommended recovery target | This is the documented recovery class. The exact native-fixed generation and its qualification must be established before execution. |

## Kernel feasibility versus current support policy

The exact target source proves there is no Linux rule that refuses every
livepatch after an Oops. `kernel/livepatch/core.c:1083-1148` contains no generic
`TAINT_DIE`, Oops or taint rejection, and the exact vpsAdminOS callback/manager
paths also contain none. These are separate gates:

- The kernel livepatch consistency model decides transitions from the functions
  replaced by the module and their presence on task stacks. A task blocked in
  `nfs_free_server` is a direct obstacle to `.1`, which replaces that function.
  C's artifact analysis shows that the `.2` through `.5` payload
  functions are disjoint from `.1` and the supplied blocked frames. Those NFS
  frames therefore do not by themselves prevent a rebuilt later-fix module
  from converging.
- The vpsAdminOS release policy makes an already-Oopsed boot ineligible because
  its broader kernel and NFS/RPC state is unreliable. That is a safety/support
  boundary even if an unrelated module is technically loadable.

C reports `.2` has 61 emitted redirects (including
`nfsd:client_has_state`), `.3` has five TCP request-socket redirects, `.4` has
two TCP lookup redirects, and `.5` replaces `nfsd:nfsd4_sequence`. Package B
could not determine whether the observed failure is the only known reliability
defect or whether any current task has one of those later functions on its
stack. No static analysis can prove that an Oops caused no hidden corruption.

## Minimum honest registered coverage variant

The later payloads are function-disjoint from `.1` and are built per batch from
the native target, but their published modules are not independent artifacts:
the declared predecessor, `pre_patch` release/state check, name and digest bind
them to the standard lineage. The smallest credible engineering option is a
new native-rooted alternate lineage beginning with the `.2` payload. It must
not reuse the identity or published release level of `.2` and must not present
a sparse numbered stack as a contiguous tip.

Accept the user's single-release proposal at the logical catalog layer:
`target=6.12.113.5`, `variant=b`. This means “the reviewed plan targets the `.5`
catalog horizon with a declared coverage variant”; it does not mean that the
canonical `.1 -> .5` lineage is present or that every canonical fix is covered.
The physical lineage remains a distinct four-stage native-rooted track.

### Artifact and catalog

1. Rebuild the `.2` payload against the exact native 6.12.113 kernel inputs as
   the alternate root. Do not reuse `.2` bytes whose callback, digest and
   lineage require `.1`.
2. Register one immutable variant plan with logical target `6.12.113.5`, stable
   variant ID `b`, distinct set/track identity derived from the native base,
   complete selected fix and patch inputs, builder, expected function closure,
   and an explicit coverage digest. Keep the existing `.1`, `.2`, and later
   release identities immutable.
3. Preserve the `.3` then `.4` ordered-stage boundary in the alternate lineage;
   these stages must retain their semantic ordering and each must require the
   newly built alternate predecessor. Keep `.5` as its own successor: it has
   no source prerequisite, but retaining its boundary is the minimum change to
   the reviewed payload and activation sequence. Every module gets a new name,
   digest, predecessor check and qualification.
4. Record selected source ordinals `[2,3,4,5]`, omitted source ordinal `[1]`,
   each stage's source ordinal and physical predecessor, and both
   `includedFixIds` and `omittedFixIds`. The omission record for
   `nfs-sysfs-client-lifetime` must say that its prevention is absent because
   these boot epochs already contain blocked `nfs_free_server` work; it must
   not say the NFS vulnerability is fixed.
5. Preserve payload semantics. The adaptation changes lineage, identities,
   callbacks, manager selection and reporting; it is not an opportunity to
   repair payloads or force a transition.

The existing legacy/owned cumulative mechanism is not the minimum safe path.
It collapses the required `.3` -> `.4` convergence boundary and lacks the
numbered manager's lineage and qualification contract. Atomic replacement is
also a separate design with different reversal semantics; it is not a way to
relabel these additive modules. Treating the selective set as an ordinary
canonical numbered ordinal 1 would be misleading. The catalog therefore needs
a sibling registry of complete plans: logical target and variant for product
grouping, plus a distinct physical track and contiguous stage namespace for
loading and rollback. Do not expose an arbitrary skip-ordinal option; every
registered combination is a separate build and qualification matrix.

### Manager and activation contract

The host configuration must explicitly select exactly one plan for this base:
the standard numbered root-to-tip stack or the native-rooted selective set.
Automatic boot/switch loading should default off for a selective set.

For registered variant `b`, the manager must:

- admit only the exact configured set/module/manifest and native base identity;
- reject coexistence with a numbered stack unless that mixed state is separately
  designed and qualified;
- load, wait for full forward convergence, and verify `enabled=1`,
  `transition=0`, `replace=0`, exact module identity, and exact coverage;
- load only the next alternate predecessor/successor boundary and reverse only
  the exact alternate tip after reverse convergence;
- leave partial/inconsistent state visible and never force convergence or
  removal.

This should be implemented as a registered selective-plan/track in the catalog
and plural manager. C found no current selector or exclusion option, including
on the latest relevant feature heads. A configuration filter, raw `insmod`, or
the existing modules cannot remove the embedded predecessor checks. The legacy
path is useful only if it can be extended to the same multi-stage identity,
coverage and recovery semantics; its scalar version alone is insufficient.

### Logical version, registered variant, and physical identity

Recommended: expose one logical target with registered coverage variants, while
keeping physical lineage as a separate authority:

- logical target `6.12.113.5` identifies the catalog horizon being evaluated;
- registered variant `b` identifies the one reviewed plan which selects source
  ordinals `.2-.5` and skips source ordinal `.1`;
- physical track/stage identity records four contiguous stages, their exact
  predecessor labels, module names and bytes, input/manifest digests, function
  closures and fix IDs; and
- the coverage digest binds all of the above plus the explicit omission.

The earlier alternate-track recommendation remains correct at the physical
layer. The user's proposal improves the product/catalog presentation by placing
that track under target `.5`, variant `b`; it does not permit the canonical
artifacts, predecessor state or qualification to be reused. Manager output must
show both `stage 1/4` and `source ordinal .2`, through `stage 4/4` and `source
ordinal .5`. Rollback follows the actual physical tip, never the logical target.

Human display may say `6.12.113.5 (variant b; includes .2-.5; omits .1)`. Do not
publish `6.12.113.5b`, `6.12.113.5-b` or `6.12.113.5+b` as `uname`: the current
catalog accepts only a numeric ordinal, while the current advisory parser can
read the numeric prefix as canonical `.5` and silently discard the suffix. Use
a nonnumeric-leading exact per-stage label, for example
`lp-6.12.113-t5-vb-s1` through `lp-6.12.113-t5-vb-s4`, so old consumers fail
closed. Each callback checks and publishes its exact physical predecessor and
label; logical `.5` is never a predecessor shortcut.

The letter is only a registered identifier or display alias. It must not imply
ordering, completeness or arithmetic relative to variant `a`. Letters become
ambiguous as combinations grow and cannot encode dependency changes. The
scalable identity is an opaque stable variant/plan ID plus coverage digest and
description; `b` may remain its short human marker. Register reviewed complete
plans only rather than generating arbitrary skip sets.

The structured manager/monitor output remains authoritative for fix coverage.
It reports the logical target, stable variant and physical track; configured
selected/omitted source ordinals; stage/source ordinals; exact module/input
digests; present/enabled/transition/replace state; included fix IDs and emitted
closure; and omitted fix IDs with operator-visible reasons. No consumer may
infer complete protection from `.5`, `b`, a highest stage or `uname`.

Open product choice: make `b` either the durable opaque registry ID or a short
display alias for a descriptive stable ID such as `omit-nfs-client-lifetime`.
The latter scales better and is recommended. In either case the user-visible
logical target means “catalog horizon,” not “all fixes through `.5` are active.”
Until structured consumers are deployed, retain the prior track-first display
and the fail-closed nonnumeric `uname`; otherwise old tooling can create false
canonical coverage.

### vpsAdmin evidence and security-advisory contract

The current vpsAdmin evidence is a sound base but cannot represent a selective
track honestly. It binds observations to a `boot_id`, kernel source/build and
booted/current system identities, and reports module ID, kernel/patch version,
loaded/enabled/transition state, timestamps and patch name/version rows. Stable
public events are only `applied` and `removed`; pending or reversed inventories
remain internal observations. It does not report a track or set, module bytes,
coverage manifest, included/omitted fixes, `replace`, pending/cancel intent, or
same-boot taint/incidents.

The current security-advisories evaluator accepts an exact module ID,
patch-version, kernel-version, Linux-source and vpsAdminOS-revision tuple. It
preserves mitigation only under narrow transition rules, but has neither a
fix-manifest query nor a boot-health dimension. A selective track therefore
requires new structured evidence; the canonical tuple path must remain a
legacy path and must not accept selective modules.

For every report, the authoritative identity is the exact boot/source/module
manifest tuple, not `uname`:

- boot ID, booted kernel release/source, booted system closure and clean booted
  vpsAdminOS identity;
- logical target, stable variant ID, track ID, immutable coverage ID and digest
  of a canonical manifest which binds the native base, ordered module IDs and
  byte digests, selected/omitted source ordinals, included fix IDs, and every
  omitted fix with its reason;
- exact configured track stage plus source ordinal and observed per-module
  digest, loaded/enabled/transition/replace state and activation provenance;
  and
- same-boot health, eligibility and incident evidence with stable reason IDs,
  first/last observation, source and source digest.

The effective fix set is the union of included fix IDs only from modules whose
digest belongs to the accepted manifest and which are loaded, enabled,
non-transitioning, qualified for the observed `replace` value, and on this exact
boot/track/coverage tuple. Configured-but-unloaded, disabled, transitioning,
wrong-digest, wrong-track or wrong-boot modules add no coverage. An explicit
omission is not covered; missing or contradictory evidence is `unknown`.

Each advisory dossier should declare its required fix IDs and accepted
structured coverage manifests. A CVE is mitigated only when all required fix
IDs are in the effective set. `reported_release` remains display/predecessor
evidence for an alternate track; native source evaluation uses
`booted_release`. Until every consumer understands structured coverage, the
alternate label must fail old canonical version parsing to `unknown`. A pending,
reversed or cancelled transition never starts mitigation.

Boot health is a separate result. A stable module can provide an exact fix on a
degraded boot, but the node must still be reported degraded/ineligible and must
not be described as fully patched or healthy. Conversely, an omitted unrelated
fix does not erase accurately observed coverage for another CVE. This separation
permits truthful selective coverage without falsifying the incident.

### Required proof before proposing activation

- Static proof that each included fix applies directly to native source and
  has no `.1` semantic, state, symbol or function-owner dependency.
- Exact artifact inspection proving imports, relocations, callbacks, function
  positions and expected closure for the native target.
- Full clean-boot forward/reverse qualification for native -> alternate `.2`
  payload -> alternate `.3` -> alternate `.4` -> alternate `.5` on the exact
  kernel build, including every included-fix oracle. Add a workload that holds
  the known NFS frames while confirming they are outside each candidate
  replacement set.
- Failure/recovery checks for insertion failure, non-convergence, reversal and
  module cleanup, plus monitoring validation for partial coverage.
- A separate incident-risk decision for these already-Oopsed production boots.
  Passing on a clean boot proves artifact mechanics, not absence of hidden
  post-Oops corruption.

## Concrete branch, input, and deployment shape

The smallest isolated implementation has two feature branches and one shared
candidate input, not a separate OS fork or channel for each node:

| Question | Decision |
| --- | --- |
| Dedicated vpsAdminOS branch? | Use one retained vpsAdminOS feature branch for the general variant-plan capability and all four variant `b` stages. Both nodes use the same reviewed full commit. The branch is a development/publication vehicle; the runtime identity is the exact commit, NAR/input graph, kernel target and captured artifacts. After integration into the ordinary production input, the special branch is no longer architecturally required. |
| Dedicated configuration input? | For the initial isolated rollout, add one root input such as `vpsadminosSelective612113` on a vpsFree.cz-configuration feature branch, following `nixpkgsProduction` and `nixpkgsUnstable`. Pin it to the reviewed vpsAdminOS feature commit with confctl. Both nodes share it. |
| Dedicated confctl channel? | No. Keep both machines on their existing `production` channel and set `inputs.overrides.vpsadminos = "vpsadminosSelective612113"` only for node5 and node25. Per-machine overrides already take precedence over channels. |
| Dedicated deployment? | Yes, each node receives and verifies its own exact generated system generation, sequentially. The generation selects target `.5`, variant `b`, and explicitly sets `loadOnBoot=false`, `loadOnSwitch=false`, and automatic task-pause approval false. Deployment installs the manager/artifacts but leaves kernel livepatch state native. |

The vpsAdminOS feature must remain site-neutral. Node names and the two
per-machine overrides belong only in vpsFree.cz configuration. Advancing the
shared `vpsadminosProduction` input is the preferred steady state only after the
generic capability is integrated and suitable for the fleet; it is too broad
for the initial two-node candidate. One extra input isolates the unmerged source
revision without inventing a long-lived cohort channel.

### Build and qualification order

1. Implement and review one vpsAdminOS feature revision, preferably based on the
   exact deployed production revision unless a newer baseline is deliberately
   chosen. Publish and retain its exact head.
2. Build and capture all four alternate modules. Prove new identities,
   predecessor checks and exact included/omitted coverage while leaving every
   canonical artifact immutable.
3. On the configuration feature branch, add the shared root input, pin the exact
   feature SHA with confctl, add only the two machine overrides/selectors, and
   inspect the lock diff. Existing production inputs must not move.
4. Build node5 and node25 from the final configuration input graph. Require both
   candidates to select the exact 6.12.113 target and shared producer/artifact
   tuple. Stop an unexpected local kernel build.
5. Qualify the final configured artifacts on an exact-build disposable guest:
   native -> alternate 1 -> 2 -> 3 -> 4 and reverse 4 -> 3 -> 2 -> 1 -> native,
   with full convergence and oracles at every boundary. Alternate 2 (canonical
   `.3` payload) must converge before alternate 3 (canonical `.4` payload).

Any relevant source, configuration or input-graph change invalidates the
affected capture and qualification. A clean guest result proves mechanics and
compatibility, not safety on an already-Oopsed production boot.

### Dormant deployment, activation and recovery order

1. Preflight each node read-only: exact boot and system identity, taint/incidents,
   module/transition state, current stuck stacks, artifact tuple and a usable
   failover/reboot route. Stop on uncertainty that invalidates the plan.
2. Copy the already built generation, dry-activate it, then switch one node at a
   time with both automatic loading hooks false. Verify the alternate manager
   and artifacts are configured while live kernel state remains native. Accept
   node5's dormant deployment before repeating it on node25.
3. Stop there under current policy. Deploying a generation does not authorize
   activation. Manual activation on these boot epochs needs a separate explicit
   incident-risk decision, production authorization and policy basis.
4. If that gate is later satisfied, load one alternate ordinal at a time and
   require exact identity, `enabled=1`, `transition=0`, `replace=0`, published
   alternate label, coverage manifest, health checks and fix oracles before the
   next ordinal. Complete and observe node5 before considering node25.

Before any module loads, rollback is an ordinary switch to the retained
production generation. After a module loads, reconcile kernel state first:
unload only the actual alternate tip, newest-first, with full reverse
convergence and removal at every step. Only after native state and absence of
all alternate modules are proven may configuration switch back or remove the
input override. Configuration rollback does not unload modules. If reverse
convergence or cleanup cannot be proved, retain the selective generation and
receipts, fail over or fence, and reboot through the separately approved
recovery path. Never let a generation which does not understand the active
track adopt it.

## Reusable degraded-boot operation and recovery

A reboot starts a new boot epoch. Do not carry livepatch, omission, eligibility,
health or incident conclusions across a changed boot ID; require fresh evidence.
A zero taint mask alone does not prove that no incident occurred. If the incident
source is unavailable, health is `unknown`. An Oops/`TAINT_DIE` makes that epoch
degraded and ordinarily ineligible even when an independent fix is observed as
covered.

For any exceptional selective operation authorized by policy:

1. Under the manager lock, preflight the exact boot/source/track/coverage tuple,
   current taint and incident digest, existing modules/transitions, current task
   states/stacks, and overlap with the next module's changed functions. A new
   incident or changed digest invalidates the approval and preflight.
   Before load, compare the candidate's exact function closure with separately
   collected read-only task stacks; the manager cannot predict future blockers
   from an inactive module. If a transition is already present or later stalls,
   use `live-patches blockers ORDINAL --json`. It binds the sample to the boot
   ID and unchanged global state and reports task `patch_state`/stack evidence;
   a partial collection is unknown, not clearance to proceed.
2. Load one stage only. The current manager first allows at most 60 polls at a
   one-second interval. Reaching that deadline leaves the receipt and kernel
   transition pending; it is neither convergence nor permission to force. The
   manager can then report/discover blockers and, with separate explicit
   consent, offer task pause/resume assistance. Keep automatic task-pause
   approval off for these nodes and do not consent under this design. Wait for
   the exact module/digest to reach
   `enabled=1`, `transition=0` and the qualified `replace` value before the next
   stage. Record the observed state and manifest; do not infer it from `uname`.
3. If an accidental forward transition is still pending, use the manager's
   `live-patches cancel ORDINAL` operation under the same lock. It writes the
   opposite `enabled` value and invokes ordinary reverse convergence. Tasks
   still in the old/unpatched state are already at the reverse target; tasks
   which reached the patched state must switch back safely. A patched task with
   a function about to be unpatched on its stack is a relevant reverse blocker.
4. Inspect blockers through task `patch_state` and stacks. Normal fake
   notifications and wakeups merely encourage safe points; they are neither
   force nor proof of convergence. Process pause/resume assistance is also
   distinct from force: it asks tasks to reach an ordinary safe point and does
   not overwrite `patch_state`, but it is an operational mutation requiring its
   own approval. In the supported workflow, never force and never remove a
   module with an unfinished transition; the separately gated exception below
   deliberately leaves that workflow.
5. If reverse reaches the exact pre-transition effective set before the forward
   target was ever stable, record an observed cancellation. If forward
   convergence had already completed, disabling is an ordinary new reverse
   transition, not cancellation. If snapshots were missed, do not invent a
   cancel event or exact action time.
6. If reversal cannot converge, retain the active generation, modules, partial
   coverage and receipts; prevent further automatic loads; fail over or fence;
   and reboot into the approved recovery generation. Configuration rollback
   alone neither cancels nor unloads live kernel state.

Once a transition has been forced, the supported recovery remains reboot with
no further livepatches. The break-glass exception below may deliberately depart
from that policy, but it does not become an ordinary safe cancellation or a
supported livepatch state.

Exact manager references at vpsAdminOS `7019f933390d65284f5a1b0fc4ce51a35de6f55f`
are `os/modules/services/livepatches/default.nix:154-175` and
`live_patches.py:1225-1321,1434-1484,1988-2027,2078-2245,2279-2372` in the same
directory.

## What forcing a livepatch transition does

Force cannot directly skip `.1`. The published `.2` module fails its
`pre_patch` predecessor check with `-ESTALE` before it can enter a transition,
so there is no `.2` transition to force. Loading `.1`, forcing `.1` to appear
complete, and then loading `.2` is mechanically different. Under the user's
stated risk appetite it is a viable but explicitly unsupported break-glass
option, subject to the strict evidence and recovery gates below.

During an actual transition, every task has a livepatch `patch_state` and tasks
which have not reached the target state carry `TIF_PATCH_PENDING`. The normal
mechanisms preserve consistency:

- reliable stack checking switches a sleeping task only when no function being
  patched or unpatched is on its stack;
- kernel/user exit, scheduler safe points and the idle-loop hook switch tasks at
  defined safe locations; and
- the kernel periodically sends fake notifications to pending user tasks and
  wakes eligible kthreads. This encourages a safe point but does not deliver a
  real signal or blindly rewrite task state.

Writing `1` to `/sys/kernel/livepatch/<patch>/force` is different. On this exact
kernel, `klp_force_transition()` calls `klp_update_patch_state()` for every
process thread and idle task. That clears `TIF_PATCH_PENDING` and assigns the
current transition target to `task->patch_state` without the ordinary
running-task and affected-stack checks. For an enable operation the target is
patched; for a disable operation it is unpatched. It neither moves nor repairs
the stack, wakes the blocked NFS teardown, releases `kernfs_drain`, nor repairs
the client/RPC state which caused the Oops.

The risk is semantic inconsistency: ftrace begins treating the task as being in
the target universe while it may still be running or sleeping in functions
from the previous universe. For `.1`, the supplied tasks are sleeping in the
very `nfs_free_server` function being replaced, so force would discard the
kernel's evidence that switching them is unsafe. The transition may later show
complete while the original blocked work and uncertain kernel state remain.

### Force-`.1`-then-load-`.2-.5` break-glass option

If an operator starts `.1` and its forward transition stalls, writing `1` to
`.1`'s `force` file marks every pending task patched. On the next completion
pass the kernel clears the per-transition task states to idle and runs `.1`'s
`post_patch` callback. The vpsAdminOS callback then publishes the `.1` KLP
system-state ordinal and `6.12.113.1` uname label. Those are exactly the two
predecessor markers which the published `.2` `pre_patch` callback checks.
Therefore `.2` would be mechanically admitted after the forced `.1` forward
completion, and the canonical manager could then attempt `.2` through `.5` in
order.

If the cited tasks truly never execute again, their old native
`nfs_free_server`/kernfs frames remain quiescent. Native kernel text is not
freed, so merely retaining those frames does not create a module-text
use-after-free. The likely leaked kernfs active reference described above also
makes permanent sleep plausible. In that narrow case `.1` can mechanically
complete and publish, and the function-disjoint `.2-.5` transitions can each
converge normally if they have no blockers of their own.

If any forced task resumes, force has not changed its instruction pointer or
stack: it continues the already-entered native function while livepatch
bookkeeping says patched. `.1` cannot retroactively restart the teardown or
repair the NFS/RPC/client state. Force is also global to every task pending in
the one current transition, not scoped to the known PIDs or frames. A new or
missed pending task, an identity-reuse/race, an incomplete stack read, or hidden
post-Oops corruption invalidates the narrow “permanently quiescent” assumption.

Therefore the break-glass gate is all-or-nothing:

1. Prepare and authorize immediate failover/fencing and reboot, and keep later
   automatic loading disabled. Before starting `.1`, suppress new VPS/container
   shutdown or reboot and NFS lifecycle work for the whole transition window.
   This includes new NFS mounts and mount-failure paths, not only teardown:
   `.1` replaces `nfs_init_server` as well as `nfs_free_server` and
   `shutdown_store`.
2. Freshly prove the exact boot ID and `.1` artifact, start the forward
   transition, and let the ordinary 60-poll window finish without force or
   task-pause assistance.
3. After ordinary polling, take two fresh, complete blocker snapshots separated
   by the manager's 15-second stability interval. Both must show the exact same
   pending transition and only the known long-lived task identities, start
   times and unchanged stacks. Partial/uninspectable discovery, any changed
   identity or stack, or any additional pending task is a stop.
4. Revalidate the boot, artifact and transition under the manager lock, then
   minimize the time from the final snapshot to force. Quiescing the workload
   and using paired snapshots reduces accidental exposure but cannot eliminate
   the race: force still writes every process thread and idle task in the
   transition, including a task which becomes pending after the final snapshot.
5. Record boot-scoped immutable force provenance: module/transition/direction,
   time and operation receipt, both pre-force snapshots, approver and stated
   exception. Mark the boot `forced`, degraded and ordinarily ineligible.
6. After mechanical `.1` completion, verify the expected published state but
   record `.1` as `forced`, never skipped or ordinarily converged. If separately
   authorized despite the upstream warning, load `.2-.5` one at a time and
   require normal convergence and exact evidence for each.

The `.1` NFS fix is not ordinary effective coverage on this boot merely because
sysfs, uname and the current manager show a stable prefix. Normally converged,
exact-digest `.2-.5` modules may still contribute their own disjoint fix IDs to
per-CVE coverage. vpsAdmin must present both facts together: forced `.1`
provenance, independent later fix coverage, and a boot which remains degraded
and unsupported—not canonical full `.5` coverage. Force is a runtime incident
state, not registered variant `b` and not a qualified coverage variant.

The current manager and vpsAdmin cannot preserve force provenance and would
misreport `.1` as ordinary. The Linux operator documentation explicitly warns
that force can make future livepatches harmful and directs operators to reboot
and apply no more patches. Proceeding to `.2-.5` is therefore an explicit
unsupported exception even when the mechanical conditions above hold.

There is a source-level nuance about module references. Forward-forcing this
additive `replace=0` `.1` transition does not itself set `.1`'s `forced` flag.
The exact kernel sets that flag when forcing an unpatch, or on affected older
patches during a forced atomic-replace transition. A forced flag prevents the
final `module_put`, retaining the module because its code may still be on a
task stack. This nuance does not restore the invalidated forward proof or make
the break-glass sequence supported. A later ordinary reverse transition may
release `.1` only if it safely converges; the same stuck frame may block it
again. A forced unpatch would additionally pin the affected module reference.

Forced removal is also a recovery boundary. The kernel retains module
references where a forced unpatch or atomic replacement could leave module code
on a task stack; the documented operator contract treats module removal as
permanently unsafe after force. Repeated disable/enable can accumulate
unbounded references, and the inconsistent task states can make later
livepatches unsafe. The supported rule is still no further livepatches and
reboot. If the separately approved break-glass exception nevertheless loads
`.2-.5`, reverse those normally from the actual tip if recovery is needed, do
not force `.1` in reverse, and reboot if ordinary `.1` reversal cannot converge.

Canceling is safer and distinct. Writing the opposite value to `enabled` while
a transition is pending runs `klp_reverse_transition()`: it stops the current
direction, flips the target, marks tasks pending again and lets them converge
back through the ordinary consistency checks. It does not clear the safety
condition by assertion, does not repair the original failure, and can itself
wait if a task cannot safely return. The supported response to a stuck
transition is to inspect blockers and reverse/cancel when the release procedure
allows it. The force path above is a deliberate unsupported exception, not a
replacement for cancellation.

Exact target references are Linux `kernel/livepatch/transition.c:177-207,
443-523,648-692,719-751`, `kernel/livepatch/core.c:423-449,727-743`, and
`Documentation/livepatch/livepatch.rst:154-171,388-395`; vpsAdminOS publishes
and checks predecessor state and uname in
`os/livepatches/framework/release-level.patch:30-77,98-110,129-168`.

## Package boundaries

### A: technical synthesis and recommendation (`architect0`)

- **Files:** this `design.md` only.
- **Dependencies:** completed B and C evidence.
- **Deliverable:** exact proven/untested conclusions, minimum recommendation,
  activation and recovery gates, and remaining gaps.
- **Acceptance:** every requested question has an evidence-backed answer and no
  production action is implied by the written procedure.

### B: log and runtime evidence (`implementer0`)

- **Resources:** read-only log.int and node inspection assigned by the lead.
- **Deliverable:** dated Oops signatures; running kernel/build; configured,
  present, enabled and transitioning livepatch modules; current stuck-task
  states and stacks; kernel reliability indicators; observation limits.
- **Acceptance:** exact commands/timestamps establish the retained Oops identity;
  failed trusted access, unresolved runtime facts and the bounded operator
  snapshot are explicit without changing either node.

### C: release, module and loader evidence (`implementer1`)

- **Resources:** read-only vpsAdminOS/Linux source, artifacts and configuration
  inputs assigned by the lead.
- **Deliverable:** exact `.1` fix/provenance and function closure; all candidate
  later releases and functions; build and lineage dependencies; manager
  selection/ordinal behavior; overlap with blocked frames; smallest faithful
  activation test.
- **Acceptance:** exact revisions, files and artifact identities establish
  whether omission is representable and whether later modules are independently
  loadable, while distinguishing static proof from runtime qualification.

### D: deployment and reusable-operation design (`architect0`)

- **Files:** this `design.md` only.
- **Dependencies:** accepted A-C synthesis and completed E-F evidence.
- **Deliverable:** the smallest branch/input/node-selection shape; distinct
  release and coverage identity; boot-epoch/advisory rules; exact force,
  cancellation, reversal and recovery semantics.
- **Acceptance:** both node-specific questions and the generic degraded-boot
  process are answered without authorizing implementation or production work.

### E: configuration topology (`implementer2`)

- **Files:** [`deployment-topology.md`](deployment-topology.md).
- **Deliverable:** exact current pins, input/channel/override precedence, staged
  build/deploy order and kernel-state-first rollback.
- **Acceptance:** one shared candidate input isolates only node5/node25 while
  production channels and canonical identities remain unchanged.

### F: vpsAdmin/advisory evidence (`implementer3`)

- **Files:** [`vpsadmin-coverage-model.md`](vpsadmin-coverage-model.md).
- **Deliverable:** existing reporter/API/advisory semantics, missing evidence,
  minimum structured coverage and boot-health contract, and fail-closed rollout.
- **Acceptance:** exact source locations support per-fix coverage, explicit
  omissions, boot epochs and pending/cancel/reverse rules.

### G: logical-release variant decision (`architect0`)

- **Files:** this `design.md` only.
- **Dependencies:** accepted A-F synthesis and completed H evidence.
- **Deliverable:** logical target versus physical lineage, immutable variant
  registry and labeling, qualification/rollback/reporting consequences, and an
  evidence-gated force break-glass comparison.
- **Acceptance:** target `.5` variant `b` is representable without false
  canonical coverage; forced `.1` is distinguished from skipped or ordinarily
  converged `.1`; open product choice and runtime gaps remain explicit.

### H: variant/parser and force evidence (`implementer4`)

- **Files:** [`version-variant-analysis.md`](version-variant-analysis.md).
- **Deliverable:** exact current parser/catalog constraints, minimum variant
  shape, artifact reuse limits, dependency/qualification cost, label hazards,
  and task-level force behavior.
- **Acceptance:** source locations establish why all four modules need rebuild,
  why canonical-looking suffixes fail open, and what force does and cannot
  prove.

The packages share no mutable production resource. Only `architect0` edits this
file; E, F and H own their linked read-only evidence records.

## Recommended minimum solution

The currently supported recommendation is:

1. Do not attempt `.1`, later numbered releases, or unload/reload experiments
   on the current boot epochs.
2. Keep automatic livepatch-on-switch disabled for any configuration staged on
   these nodes so an ordinary system switch cannot start an unapproved
   transition. Merely changing this option would require separate deployment
   authorization and would not change already loaded state.
3. Prepare service failover or fencing and a controlled reboot into an exact,
   approved native-fixed kernel generation. Establish that generation's
   artifact identity and operator qualification first; source inclusion alone
   is insufficient.
4. After reboot, verify a clean kernel state, reconcile uncertain NFS/RPC and
   filesystem operations, and only then evaluate the livepatch stack appropriate
   to the new booted kernel.

The recommended engineering option for selective protection is logical target
`6.12.113.5`, registered variant `b`: rebuild the canonical `.2` payload as
physical stage 1, then `.3`, `.4` and `.5` as stages 2-4 while preserving the
`.3` -> `.4` convergence boundary and each source ordinal. Give every stage a
new identity, digest, predecessor callback, nonnumeric published/rollback label
and qualification. Report omitted source ordinal `.1` and its NFS fix
explicitly. Implement it once as a site-neutral vpsAdminOS feature revision,
expose it through one additional configuration root input, and select that input
only through the node5/node25 overrides while their production channels remain
unchanged. Roll out the additive vpsAdmin evidence and security-advisory
contract before relying on the plan: the exact structured
boot/target/variant/track/manifest/module/fix tuple alone establishes per-CVE
coverage and reports degraded health separately.

This is feasible source design, not an activation approval. The existing policy
supplies no evidence that loading it on an already-Oopsed kernel is safe; reboot
into approved native-fixed code remains the supported recovery.

Given the user's assessment that the cited waits are effectively permanent,
forcing canonical `.1` and then normally converging `.2-.5` is also mechanically
viable under the break-glass gates above. It avoids rebuilding modules but
forfeits the consistency proof, is invisible to current force provenance, and
contradicts the upstream/current-policy no-more-patches instruction. It is an
explicit risk exception, not the recommended product model. If chosen, `.1`
remains forced/nonordinary while exact normally converged `.2-.5` fixes may be
reported independently; the boot remains degraded and recovery-ready.

## Verification plan

### Quick read-only checks for this investigation

- Correlate each Oops timestamp and signature with the supplied stack and
  current boot ID.
- Record exact `uname`, booted/configured generation identity, kernel taint and
  warning/Oops state.
- Record `live-patches status`/`list` and authoritative livepatch sysfs fields;
  identify gaps, unknown modules, or an active transition.
- Re-read the affected tasks' states and stacks; do not signal them or change
  the NFS/sysfs workload.
- Compare every candidate module manifest and emitted function closure against
  the blocked frames and exact running build.
- Prove from the selected manager/configuration whether a release omission is
  expressible without changing release identity or lineage.

### Longer checks only after separate implementation/deployment authorization

- On an isolated machine or VM with the exact kernel and artifact inputs, run
  the release's complete forward/reverse qualification and every owned oracle.
- For any proposed re-based stack, qualify every contiguous boundary, failure
  state and reverse boundary. A clean test does not claim safety after a
  production Oops.
- Rehearse the native-fixed reboot/failover and reconciliation procedure for the
  exact node role before using it as production recovery.

### Stopping conditions

Stop without activation on any identity mismatch, unsupported gap, overlap or
lineage ambiguity, missing qualification, already active transition, new kernel
warning, or inability to establish a native-fixed recovery path. No production
experiment is required to complete this investigation.

## Open evidence and limits

- Current boot continuity for each node; the exact retained Oops timestamps and
  signatures are established in B evidence.
- Exact current kernel/configuration/artifact identities and livepatch state.
- Whether the blocked tasks and frames persist, and whether other tasks are
  involved; the leaked-kernfs-reference mechanism is likely, not freshly proven.
- Exact runtime module variants/names on the nodes; the intended `.2` through
  `.5` payloads, functions and canonical lineage are established in C evidence.
- No current manager/vpsAdmin field proves that a transition was forced; honest
  use of the break-glass path requires separate immutable boot-scoped
  provenance until that contract is implemented.
- Exact approved native-fixed generation and operational failover/reboot plan.
- No activation on an already-Oopsed production kernel has been tested or is
  proposed as a check for this investigation.
