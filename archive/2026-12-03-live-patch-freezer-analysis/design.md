# Freezer versus STOP/CONT for livepatch transition blockers

Status: freezer investigation complete, 2026-12-03. Owner: architect0. The
STOP/CONT implementation follow-up below is now authorized; freezer changes
and production experiments remain outside scope.
The user is comparing approaches before wider production use; no MariaDB error
or corruption incident is being diagnosed.

Follow-up decision: the user now authorizes **implementation** of scalable
STOP/CONT assistance, with **64 distinct TGIDs per batch by default** and
`--batch-size N` for an explicitly selected positive size. See
[the batching implementation release brief](implementation-plan.md). It retains this
freezer recommendation, serial whole-process pauses and exact sibling/guardian
safeguards; it removes total-host action ceilings through bounded progressive
pages. The existing per-process safety bound remains explicit. Implementer0 owns
the cohesive source/tests/technical-docs package after lead release; architect0
owns the brief. Deployment and integration require their separate authorization.
The release brief also records accepted R1–R3 review corrections: explicit
pre-STOP deferral reasons, high-FD readiness handling and capacity accounting for
both action batches and diagnostic previews. These retain the safety boundaries
above; the internal outcome extension receives affected re-review.

### Fresh staging verification boundary

After the existing VM run on `ec5830c571250a1d303a0e68c24bc253208539f1`
is terminal and its effects/cleanup are reconciled, the lead may release the
feature refresh onto `fa897cdcff9928601b1ecc242c9f0f1b207bc663`. Replay only the
reviewed feature from `a136df22632c164e0bcb225bfe20a900c4c41e3d` through
`80aba336526586b640e8e3126081d92bde32d972`; drop `ec5830c5` because its two
fixture-key deletions are already upstream. Implementer0 retains source, Git,
check and evidence ownership. No rebase or polling is authorized to architect0.

The bounded refresh sequence is:

1. Record old/new base/head ranges, range-diff/patch equivalence, the redundant
   commit's upstream disposition and no-migration conclusion. Manager, task-test,
   manager-test and manpage blobs should remain identical. Preserve both the
   upstream process-document additions and nonoverlapping feature text. Material
   conflict resolution or behavior changes require affected design/review scope.
2. Run normal required hooks and the regenerated selected manager unit
   (`nix-build --no-out-link os/modules/services/livepatches/tests`) on committed
   refreshed inputs. Upstream changes unit assertions; the old successful
   `nim81bafnwai4swg65h8a7ip2qvhydbn-livepatch-stack-manager-unit.drv` is not a
   fresh-head proof. Record the new derivation/input identity and result; do not
   add separate repeats of the same Python suites already covered by this unit.
3. Evaluate the selected private-stack fixture and realize its newly exposed
   `managerConfigGuard`, with the exact packaged manager/generated configuration.
   Preserve actual-config validation for any boot/switch variant not covered by
   that guard, reusing prior results only with exact wrapper/config/input proof.
   Inspect the dependency graph first; unexpected kernel builds remain a stop
   condition. This needs no full CI, payload campaign or new check framework.
4. After those checks, ask the retained reviewer for a focused general,
   architecture and risk refresh: complete refreshed history/equivalence,
   documentation preservation, changed unit/fixture guard contracts and relevant
   baseline interaction. Reuse unaffected original review conclusions. Substantive
   baseline changes make a patch-ID-only waiver insufficient; this is not a new
   review of every already-upstream payload or unrelated feature.
5. Before reusing the completed old VM result, require its **actual** terminal
   runtime receipt, not the earlier helper-generated JSON. Bind source/sourceInfo,
   lock/evaluation inputs, runner, selected case/eight bodies, argv/environment,
   resources, all boot and switch systems, kernel/modules, manager/configurations
   and their derivations/dependencies to the refreshed evaluation. Upstream adds
   a guard dependency and changes network-interface behavior, so neither equal
   examples nor equal feature blobs prove equivalent VM inputs. Reuse only a
   proven unchanged tested input graph; otherwise run the same existing
   `kernel/livepatch-set@production-manager-private-stack` case once on the final
   reviewed head. Prefer that bounded rerun over inventing a lengthy equivalence
   exercise. Any failed old run needs diagnosis regardless of refresh.

The owner supplied the overlap and store receipts in
[implementation-evidence.md](implementation-evidence.md); actual-run provenance
remains to collect at terminal. The lead retains the fresh-target/merge boundary
after targeted verification. The user's direction requires no full CI wait.

### Subsequent staging refresh to `473c7383`

The earlier network/guard-change rationale applies to the `fa897` refresh only.
The next fetched target, `473c7383108d3218a68dc86f0953eee1848359e1`, adds four
qualification-context/helper/validator/workload commits. Owner0 reports no changes
to the lockfile, runner, manager unit definition, private `manager.nix`, manager
implementation or its tests; the only feature-file overlap is 12 nonoverlapping
qualification-provenance lines in `process.md`. A bounded source sample confirms
that `livepatch-set.nix` still dispatches `row.managerFixture` directly to the
unchanged private manager fixture, bypassing the changed generic branch. The
shared qualification config's empty-plan branch is also unchanged; actual run
and refresh evaluation must prove they select that default branch.

For this refresh, use the following narrower boundary:

- Owner0 rebases in the isolated worktree, preserving original `2a334` source and
  receipts until the lead releases them. Record exact old/new ranges, required
  hooks, patch equivalence, preserved upstream prose and no migrations.
- Evaluate the selected unit, fixture guard and actual test JSON on the fresh
  committed source/sourceInfo. Reuse successful unit/guard evidence only when
  exact derivation and recursive-input correspondence is established. Evaluate
  changed assertions; do not realize/rerun an already-proven identical check.
- Compare against the **actual terminal passed `2a334` VM's rooted receipt**,
  not historical helper JSON: source/evaluation/lock/environment, runner/case,
  test script and argv/resources, all boot/switch profiles, kernel/modules and
  packaged manager/configuration inputs. A new revision label alone does not
  establish new behavior. If only sourceInfo metadata or resulting store-path
  references differ, enumerate that bounded old/new correspondence and prove
  that executable content, configuration and tested behavior are unchanged;
  unexplained differences cannot be normalized away. Record final-head evidence
  binding the result to that proof, rather than relabeling the old VM run.
- With proven equivalent feature and unaffected selected runtime, retain original
  specialist review conclusions. Use the existing certified-review-reuse workflow
  only if its independent reconstruction and exact-range receipt requirements
  are met; otherwise a short retained-reviewer general/history and input-applicability
  refresh suffices. Add architecture/risk scope only for a material active-path
  change, conflict resolution or unproved semantic correspondence.
- If a relevant tested input actually changes, or a bounded comparison cannot
  prove reuse, run only the affected existing check; a material private-manager
  runtime/test change requires that same VM case after affected review. No broad
  qualification campaign, optional checks, full CI wait or equivalence subsystem.

This settles the static verification design, not the outcome of the new input
comparison. Owner0 owns reconciliation, checks and receipts; the lead owns release,
evidence acceptance and final integration. Ordinary exact-final-head proof remains
required; patch IDs, filenames or source-tree equality alone do not provide it.

## Recommendation

Keep the existing targeted, guarded `SIGSTOP`/`SIGCONT` assistance as the
default. Do not replace it with automatic whole-VPS freezing. A freezer backend
is technically plausible on **both cgroup v1 and v2**, but merits a bounded
experiment before implementation. Its concrete benefit is avoiding delivered
STOP/CONT signals and job-control effects. It does **not** eliminate syscall
interruption, database downtime, elapsed deadlines or the requirement to prove
livepatch convergence. Whole-VPS freezing increases the affected workload.

If freezer is pursued, prefer an existing, exclusively coordinated cgroup whose
membership matches the intended process/service. Support both cgroup APIs
explicitly and retain the current fallback for unsuitable groups and host
processes. Moving arbitrary tasks between cgroups or creating a thread-level
pause scheme is unnecessary scope for this question and introduces different
resource/ownership risks.

Current assistance pauses **whole processes (thread groups)**. A blocking TID
selects its TGID; the manager opens that process with `pidfd_open(pid, 0)` and
sends STOP/CONT through the pidfd. The kernel also propagates a stop signal
delivered to a single thread into a group stop. Thus one blocked MariaDB thread
can pause its sibling query, I/O and background threads. It does not
automatically stop other processes or the entire VPS. See
[current tooling](current-tooling.md) and [K2].

## Evidence boundary and applicable versions

- vpsAdminOS source inspected: cached canonical `origin/staging`
  `a136df22632c164e0bcb225bfe20a900c4c41e3d` [O1]. Its Linux 6.12.113 catalog
  pins `vpsfreecz/linux@1dfea587406b7dd79973831d1677fb2418e5e9aa` [O2]. All kernel
  line references below are to that exact downstream source, not a current
  upstream branch. The kernel tree has no `AGENTS.md` at that revision.
- The requested `6.12.113.2` is a numbered livepatch on that native kernel,
  following `6.12.113.1`; it is not a distinct upstream kernel version. Release
  2's expected redirects include `io_cqring_wait`, `io_worker_handle_work`,
  `io_uring_cancel_generic`, `io_ring_exit_work`, `io_tctx_exit_cb`, `do_wait` and
  `zap_pid_ns_processes` [O3]. Ordinary `ep_poll` is not in this closure.
- No production kernel config, emitted module manifest, MariaDB version, I/O
  backend or blocking stack was collected. The source pin is applicability
  evidence, not proof of what every production node currently runs.
- Both cgroup modes matter. The source/configuration trace finds v1 and v2 node
  configurations. The standard x86-64 kernel defconfig enables legacy
  `CONFIG_CGROUP_FREEZER=y`; v2 freezer is built into the cgroup core and does
  not depend on that legacy controller option [K10]. Final running configuration
  and mounted interfaces still need inspection before any future experiment.
- Application findings are in [mariadb-effects.md](mariadb-effects.md), independently
  traced by implementer1. Tooling/layout findings are in
  [current-tooling.md](current-tooling.md), owned by implementer0. No timing
  result or production safety guarantee follows from these source inspections.

## Can a frozen task complete its livepatch transition?

**Yes, under the same consistency checks as any other sleeping task.** It does
not have to thaw merely to change its patch state. There are two relevant paths:

1. The transition worker inspects a non-running task's reliable stack. If no
   affected old function remains, it clears `TIF_PATCH_PENDING` and changes the
   task's patch state. Neither stopped nor frozen tasks are excluded. An
   affected frame, unreliable stack or concurrently running task prevents this
   route [K1, lines 260–338].
2. A normal user task unwinding a syscall reaches
   `exit_to_user_mode_loop()`. On this kernel the loop updates the livepatch
   state **before** calling `arch_do_signal_or_restart()`, which enters
   STOP handling or the freezer path [K3, lines 93–114]. Therefore the task can
   already be transitioned when it parks. This ordering also explains why
   a freeze request issued during an existing transition can help.

There is no rule that “FROZEN means patched.” A task frozen before a transition
starts still needs the worker's safe-stack check or a later safe point. A task
parked with an affected frame still on its stack remains a blocker. An
uninterruptible kernel operation need not reach either stop/freeze point
promptly. Ptrace and kernel worker paths require their own stack analysis;
user-mode exit ordering cannot be assumed for them.

The kernel already tries stack checks periodically, scheduled with
`round_jiffies_relative(HZ)`, and sends notification wakeups to remaining user
tasks every 15 retry rounds (documented as every 15 seconds). Those wakeups are
not delivered POSIX signals. They are already present before userspace
assistance and do not guarantee that every kernel wait unwinds [K1, lines
406–507; K9]. Never substitute a freezer result for the patch's `transition=0`
and the manager's ordinary completion checks; never use `force` to make this
experiment appear successful.

## v1 and v2: different mechanisms, same conditional usefulness

| Property | cgroup v1 freezer | cgroup v2 freezer |
| --- | --- | --- |
| Request | `freezer.state=FROZEN` | `cgroup.freeze=1` |
| Completion | Read effective `freezer.state` until `FROZEN`; `FREEZING` is intermediate | Observe `cgroup.events` until `frozen 1`; successful write is only a request |
| Ordinary running/interruptible user task | `freeze_task()` uses `signal_wake_up` without enqueuing a real signal; `try_to_freeze()` enters the refrigerator | Sets `JOBCTL_TRAP_FREEZE`, calls `signal_wake_up`; `get_signal()` enters `do_freezer_trap()` |
| Already freezable sleep | Can directly turn a non-running `TASK_FREEZABLE` task into `TASK_FROZEN`, preserving its stack and saved state | Uses the signal/job-control trap; does not use this v1 direct-freeze shortcut |
| Hierarchy | Self and inherited parent freeze state | Local request plus inherited ancestor freeze state |
| Release | Write `THAWED`; a freezing ancestor can keep it frozen | Write `0`; a freezing ancestor can keep it frozen |

These are source-defined distinctions [K4–K7]. In particular, v1's direct
freezing of an affected `TASK_FREEZABLE` frame can preserve exactly the frame
livepatch needs to drain. Thawing or natural completion is then required before
that frame can leave; waiting longer for `FROZEN` will not fix it. This is a
conditional failure mode, not a reason to reject v1 for every blocker.

For the relevant **candidate** MariaDB `io_cqring_wait` case, native source
checks `task_sigpending(current)` and returns `-EINTR`, and sleeps in
`TASK_INTERRUPTIBLE`, **without** `TASK_FREEZABLE` [K8, lines 2478–2489,
2576–2607]. Both v1's fake signal and v2's trap wakeup can therefore make it
unwind, reach the livepatch update, and freeze. It is not subject to v1's
direct-freeze shortcut in this wait. This gives a concrete reason to expect
both freezers to help this specific wait, without establishing success for all
MariaDB tasks or all release-2 redirects.

The ordinary livepatch wakeup uses `set_notify_signal()`, whereas freezer sets
ordinary signal-pending work. These are different kernel paths; the existing
automatic wakeup does not make freezer assistance redundant by definition.
It also does not establish why a particular production task remained blocked.

An ordinary task sleeping only in `ep_poll` should normally be switchable
already because that function is not in the release-2 closure, subject to the
reliable-stack and full-stack conditions. Do not diagnose the observed
MariaDB blockers as epoll waits from their process names. Capture their actual
TID stacks and compare them with the loaded module's emitted redirects first.
An io_uring worker stuck inside `io_worker_handle_work` must leave that affected
frame; its `io_wq_worker` loop handles signals separately after work [K8b,
lines 553–680]. Freezing cannot bypass that requirement.

## Application-visible effects and pause scope

STOP/CONT has real job-control effects: STOP initiates a group stop; CONT wakes
the group, clears pending stop state, can invoke a handler, and can produce
parent/ptrace notifications [K2]. The v1 documentation explicitly describes
freezer's advantage for shells/debuggers that observe these signals [K6].
Freezing avoids generating those STOP/CONT events, although a paused application
can still observe elapsed time and delayed service.

**Freezer is not EINTR-free.** Both freezer implementations can set signal-pending
work to wake a syscall. For example, native `ep_poll` returns raw `-EINTR` on
`signal_pending(current)` [K11, lines 2212–2213]. The io_uring wait above also
returns raw `-EINTR`. The x86 no-handler path automatically restarts
`-ERESTART*` results, not arbitrary `-EINTR`; a delivered handler additionally
changes restart decisions [K12, lines 254–281, 333–360]. Thus “no delivered
signal” is a narrower benefit than “no syscall/application effect.”

Representative MariaDB 11.4.5 and 10.11.11 source retries `-EINTR` in the
liburing completion wait. Other inspected MariaDB paths retry epoll or socket
interruptions, sometimes with a retry budget. These are evidence of resilience
in specific versions/paths, not proof that the actual servers tolerate every
pause or error. See the application evidence for exact references and limits.

With either method, stopped database threads cannot serve queries, consume
completions or run ordinary background work until resumed. Locks and open
transactions remain; this is neither a database flush nor a transaction
checkpoint. Already submitted kernel I/O and kernel networking need not stop
with the userspace tasks. Clocks, remote clients, failover supervisors and
replication peers continue. Consequences can include client timeouts, replication
lag, failed health checks and Galera membership changes. A client timeout can
leave an uncertain transaction outcome; pause/resume alone is not evidence of
corruption or of transaction rollback. Exact thresholds and consequences are
workload/configuration dependent.

| Selected scope | Practical consequence |
| --- | --- |
| Existing STOP/CONT on a verified MariaDB TGID | Pauses that process's siblings; other VPS services remain runnable |
| Freeze an existing database-only cgroup | Can approximate database service scope while avoiding STOP/CONT events; includes all tasks/descendants actually in that group |
| Freeze the whole VPS payload | Also pauses web servers, local clients, supervisors and unrelated daemons; does not pause remote clocks or peers |
| Freeze a host service cgroup | Technically supported for ordinary userspace tasks; freezer is not container-only |

Neither interface provides a race-free instantaneous stop of every member.
Both need scheduling/progress, and freezer completion covers the whole selected
subtree. It can therefore be delayed by an unrelated task in a whole-container
scope. Local client/server coordination may sometimes benefit from a shared
pause, but it does not establish lower disruption for the VPS overall.

## Host coverage, ownership and recovery constraints

A freezer operates on cgroups, not container identities. Host service tasks in
a suitable non-root cgroup are eligible. Root has no freezer control in either
API. Kernel threads are not covered by v2 freezing (`PF_KTHREAD` is explicitly
skipped [K5, lines 196–204]); v1 kernel freezer eligibility depends on flags and
cooperative freezable states [K4]. Neither is a general remedy for host kernel
blockers. Keep controller/guardian processes outside every affected subtree.

Freezer does not require whole containers in principle. v1's separate freezer
hierarchy can group selected tasks; v2 process migration uses the unified
hierarchy and may change resource controls, and thread-level placement requires
the corresponding threaded topology. Neither is a drop-in replacement for a
pidfd. Moving live tenant tasks solely for this operation is not recommended.

The current osctld helper understands both APIs, but its recursive thaw clears
descendant freeze requests. Reusing it blindly could thaw a group held by a
different operation [current-tooling.md](current-tooling.md). A future backend
must preserve these invariants:

- Bind the exact transition and cgroup identity/membership, coordinate with its
  owner, and refuse conflicting/pre-existing local or ancestor freezes. Do not
  infer ownership from a path string or a snapshot of a writable boolean.
- Use an independent guardian outside the target hierarchy. Start the total
  pause deadline before issuing freeze, not after successful completion:
  `FREEZING` already includes paused tasks. Freeze requests survive controller
  death and have no built-in expiry.
- On cancellation/error/timeout, clear only the request this operation owns,
  even if freeze never completed. Verify the resulting effective state and
  ownership; do not recursively clear other actors' requests or continue an
  originally stopped/traced process as a side effect.
- Recheck actual patch convergence independently. If it does not converge,
  release the owned pause within the policy budget and report the remaining
  blocker; do not hold a whole VPS indefinitely waiting for livepatch.
- Preserve existing stopped/traced-group, PID identity, exact-transition,
  cancellation and confirmed-resume safeguards. Freezer requests have no
  pidfd-style identity guarantee or per-caller reference count, so equivalent
  safety needs explicit cgroup ownership and concurrency rules.

## Latency: what is known and what is not

No benchmark was run or supplied. There is no defensible claim that freezer is
always slower, faster, or less disruptive. A single kernel request walks a group,
but it must wait for eligible tasks to park; a wider subtree increases the set
of possible delays. Targeted signal delivery also needs scheduling. Transition
completion has its own periodic checks. Existing discovery delays, guardian
budget and osctld polling intervals are policy constants, not measured pause
latencies. Neither a two-second observation budget nor a freezer timeout is a
hard real-time wall-clock guarantee under scheduler starvation.

The current guardian resumes as soon as every sibling is observed stopped;
its two-second budget is not a two-second dwell. It processes TGIDs serially.
For wider use, note the separate hard limit of 32 pending-thread discovery
records: truncation refuses assistance, rather than forming batches of 32.
Repeated rounds also have no global assistance deadline or pause-count cap.
These are existing scaling/policy properties from
[current-tooling.md](current-tooling.md), not reasons to assume container
freezing is faster or to change those policies without a separate brief.

Measure separately: request-to-frozen, first-task-pause-to-last-task-resume,
transition completion, total command time and application response/error
distribution. Measuring only the write or the CLI's exit misses the disruption.

## Optional validation and future package boundary

This proposal is sufficient for a future **disposable-node comparison**, not
for release of a production backend. The lead would explicitly allocate that
package to an implementer, with architect0 retaining the semantic brief. No
implementation package is released by this investigation.

Inputs: the exact native 6.12.113 build and qualified release-2 module/manifest,
both v1 and v2 boots, representative MariaDB version/configuration and a
reproducible blocking stack. Do not replace this with an unrelated newer kernel.

1. Quick admission: inspect `uname`, kernel config, mounted hierarchy and
   `/run/osctl/cgroup.version`; collect emitted redirects, relevant TID stacks,
   patch states, MariaDB backend and existing freeze ownership. Stop if the
   proposed case is not represented or identity differs.
2. On each mode compare natural convergence, existing guarded STOP/CONT,
   database-only existing cgroup freeze and whole payload freeze. Keep workload,
   artifact, pause cap and client placement fixed. Exercise the actual
   `io_cqring_wait` case and one retained-frame/freezable case; assert per-task
   transition state and final `transition=0` separately from freezer completion.
3. Use small repeated trials with fixed external query traffic. Record timings
   above, errors/EINTR/retries, transaction outcomes and data integrity; include
   native AIO/io_uring only where the chosen MariaDB build supports them. A
   later longer check may cover the actual replication/Galera topology and
   production-equivalent thresholds. No arbitrary broad benchmark suite needed.
4. Verify controller death, cancellation during partial freeze, deadline expiry,
   ancestor/descendant freeze conflicts and membership changes. Acceptance:
   no orphaned owned freeze, no thaw of another actor's freeze, preserved
   stopped/traced state, no unsafe cgroup migration, and failed convergence
   reported honestly. Include a suitable host userspace group and an ineligible
   root/kernel-task blocker to prove coverage limits.

Evidence deliverables: exact source/build/module identities, selected scopes,
before/after stacks and patch states, bounded timing/error results, recovery
outcomes and gaps. Proposed implementation files would be the existing
livepatch manager/guardian, its focused tests and operator contract; exact
ownership and interfaces must be settled in a later brief before edits.
Compatibility must preserve both cgroup modes and existing STOP/CONT behavior;
no database schema/API migration is needed. Deployment/recovery is out of this
session's scope. A future rollout must retain the old backend and never replace
a guardian while it owns a pause.

## Primary sources

All kernel links below pin the applicable downstream source. Source inspection
and the two peer evidence packages are the checks performed here. No builds,
benchmarks, production mutations, code edits, commits or index operations were
performed by architect0. Disposable read-only source extracts are under
`/tmp/live-patch-freezer-analysis-architect0`; they are not delivery artifacts.

- [O1: vpsAdminOS inspected revision](https://github.com/vpsfreecz/vpsadminos/tree/a136df22632c164e0bcb225bfe20a900c4c41e3d).
- [O2: native kernel pin](https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/packages/linux/catalog/6.12.113.nix).
- [O3: release-2 expected function closure](https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/livepatches/batches/6.12.113/2/default.nix#L31).
- [K1: livepatch transition worker and safe-stack checks](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/kernel/livepatch/transition.c#L260).
- [K2: group-stop handling](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/kernel/signal.c#L2436); CONT handling at lines 915–963; v2 trap at 2594–2635; `get_signal()` at 2706 onward.
- [K3: livepatch-before-signal exit ordering](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/kernel/entry/common.c#L93).
- [K4: legacy/general freezer mechanics](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/kernel/freezer.c#L38).
- [K5: v2 freezer wakeups and task scope](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/kernel/cgroup/freezer.c#L151).
- [K6: v1 API and signal-visible distinction](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/Documentation/admin-guide/cgroup-v1/freezer-subsystem.rst); [legacy controller implementation](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/kernel/cgroup/legacy_freezer.c#L248).
- [K7: v2 request/completion/inheritance/migration contract](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/Documentation/admin-guide/cgroup-v2.rst#L994); process/thread placement at lines 268–405 and 874–917.
- [K8: native io_uring completion wait](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/io_uring/io_uring.c#L2478).
- [K8b: io_uring worker work and signal handling](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/io_uring/io-wq.c#L553).
- [K9: livepatch consistency, signals and force limitations](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/Documentation/livepatch/livepatch.rst#L96).
- [K10: cgroup build selection](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/kernel/cgroup/Makefile); [x86-64 freezer default](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/arch/x86/configs/x86_64_defconfig#L19); [legacy-only Kconfig option](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/init/Kconfig#L1158).
- [K11: epoll signal interruption](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/fs/eventpoll.c#L2212).
- [K12: x86 syscall restart handling](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/arch/x86/kernel/signal.c#L333).
