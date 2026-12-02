# Kernel livepatch recommendation for node5.brq and node25.prg

Package A is complete. Packages B and C are linked below; the unavailable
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
4. No transition may be forced. A timeout, nonzero `transition`, unexpected
   module, gap, wrong identity, warning, or workload regression stops the
   operation. Disabling automatic loading or rolling back configuration does
   not restore the live kernel state.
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

## Decision table

| Candidate | Current conclusion | Evidence boundary |
| --- | --- | --- |
| Load `6.12.113.1` on either affected boot | Do not recommend | The release page excludes a boot after the target failure/Oops and says the patch cannot repair the resulting state. |
| Skip `.1` and load the published `.2` or later modules | Impossible with the current artifacts and manager | The manager requires a contiguous root-to-tip stack, and every later module's `pre_patch` callback checks its exact predecessor release/state and returns `-ESTALE` without it. Names and digests also bind the published lineage. |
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

## Minimum honest selective-patch adaptation

The later payloads are function-disjoint from `.1` and are built per batch from
the native target, but their published modules are not independent artifacts:
the declared predecessor, `pre_patch` release/state check, name and digest bind
them to the standard lineage. The smallest credible engineering option is a
new native-rooted alternate lineage beginning with the `.2` payload. It must
not reuse the identity or published release level of `.2` and must not present
a sparse numbered stack as a contiguous tip.

### Artifact and catalog

1. Rebuild the `.2` payload against the exact native 6.12.113 kernel inputs as
   the alternate root. Do not reuse `.2` bytes whose callback, digest and
   lineage require `.1`.
2. Give the candidate a distinct set/track identity derived from the native
   base, complete selected fix and patch inputs, builder, expected function
   closure, and an explicit coverage manifest. Keep the existing `.1`, `.2`,
   and later release identities immutable.
3. Preserve the `.3` then `.4` ordered-stage boundary in the alternate lineage;
   these stages must retain their semantic ordering and each must require the
   newly built alternate predecessor. Keep `.5` as its own successor: it has
   no source prerequisite, but retaining its boundary is the minimum change to
   the reviewed payload and activation sequence. Every module gets a new name,
   digest, predecessor check and qualification.
4. Record both `includedFixIds` and `omittedFixIds`. The omission record for
   `nfs-sysfs-client-lifetime` must say that it is intentionally absent because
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
canonical numbered ordinal 1 would be misleading, so the catalog needs an
explicit, distinct track namespace.

### Manager and activation contract

The host configuration must explicitly select exactly one plan for this base:
the standard numbered root-to-tip stack or the native-rooted selective set.
Automatic boot/switch loading should default off for a selective set.

For the alternate lineage, the manager must:

- admit only the exact configured set/module/manifest and native base identity;
- reject coexistence with a numbered stack unless that mixed state is separately
  designed and qualified;
- load, wait for full forward convergence, and verify `enabled=1`,
  `transition=0`, `replace=0`, exact module identity, and exact coverage;
- load only the next alternate predecessor/successor boundary and reverse only
  the exact alternate tip after reverse convergence;
- leave partial/inconsistent state visible and never force convergence or
  removal.

This should be implemented as a distinct selective-plan/track in the catalog
and plural manager. C found no current selector or exclusion option, including
on the latest relevant feature heads. A configuration filter, raw `insmod`, or
the existing modules cannot remove the embedded predecessor checks. The legacy
path is useful only if it can be extended to the same multi-stage identity,
coverage and recovery semantics; its scalar version alone is insufficient.

### Release identity and honest coverage reporting

Recommended: retain the existing release-state convention by giving every
alternate batch a distinct published `uname` label, rollback label and
alternate predecessor check. The labels must be in an alternate track namespace
that cannot be mistaken for canonical `6.12.113.1` through `.5`; the exact label
syntax is an implementation design choice. This is the smallest conventional
path because current callbacks already use predecessor system state plus exact
rollback `uname` as their activation guard.

The structured manager/monitor output remains authoritative for fix coverage.
It should report at least:

- base kernel and exact build identity;
- plan type `selective`, set ID and module/input digest;
- configured, present, enabled, transition and replace state;
- exact included fix IDs and emitted function closure; and
- exact omitted fix IDs and operator-visible reason.

Monitoring and alerting must evaluate fix coverage from that manifest rather
than infer complete protection from the highest label or a changed `uname`.

Optional alternative: leave the base `uname` unchanged and move alternate
predecessor identity entirely into explicit KLP/manager state. That can also be
truthful, but it changes more of the callback, receipt and operator contract and
therefore is not the recommended minimum. Neither design may claim the
canonical `.1` -> `.2` lineage or canonical tip.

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

The packages share no mutable production resource. Only A edits this file.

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

The minimum engineering option for selective protection is the alternate track
above: rebuild the canonical `.2` payload as its native-rooted alternate ordinal
1, then rebase `.3`, `.4` and `.5` as alternate successors while preserving the
`.3` -> `.4` convergence boundary. Give every batch new identity, digest,
predecessor callback, published/rollback label and qualification. Report the
omitted NFS fix explicitly. This is feasible source design, not an activation
approval. The existing policy supplies no evidence that loading it on an
already-Oopsed kernel is safe; reboot into approved native-fixed code remains
the supported recovery.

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
  involved.
- Exact runtime module variants/names on the nodes; the intended `.2` through
  `.5` payloads, functions and canonical lineage are established in C evidence.
- Exact approved native-fixed generation and operational failover/reboot plan.
- No activation on an already-Oopsed production kernel has been tested or is
  proposed as a check for this investigation.
