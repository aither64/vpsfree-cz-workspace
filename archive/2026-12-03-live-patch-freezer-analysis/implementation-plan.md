# Plan: bounded batches for livepatch STOP/CONT assistance

Implementation release brief, 2026-12-03. The user now authorizes implementation
and selects default 64 with a CLI batch-size flag. Architect0 owns this brief;
implementer0 owns the cohesive implementation package after lead allocation.
Scope is arbitrary **total** process coverage, not freezer support or unbounded
individual-process membership. Deployment and integration are not authorized by
this brief; architect0 makes no application edits or execution checks.

## Decision and scope

Replace the global actionable-blocker ceiling with progressive discovery and
bounded candidate pages, defaulting to **64 distinct TGIDs per batch** as requested
by the user. Keep serial whole-TGID STOP/CONT, existing persistence
and guardian safeguards, and explicit consent. Process all inspectable persistent
groups in a finite/stabilizing workload without restarting at low PIDs after
every page. Do not promise convergence under endless churn or permanently unsafe
blockers.

Current source is vpsAdminOS
`a136df22632c164e0bcb225bfe20a900c4c41e3d`. The current ceiling is **32 pending
TID records**, not 32 processes. Other refusal ceilings are 65,536 discovered
processes and 262,144 discovered threads. `collect_tasks()` and
`TaskGroup.siblings()` also materialize directory listings before enforcing
their limits. A constant increase therefore does not solve the problem [S1].

Settled with the lead: retain the exact per-TGID all-sibling algorithm and its
`LOCAL_THREAD_LIMIT` safety bound. That bound applies to one process's observation
work, never the total host population. No membership-fingerprint, external-storage
or generalized scheduling subsystem is needed. A too-large/unstable group may be
declined safely while discovery continues to other processes.

## Implementation boundary

Implementer0 owns source, focused tests, technical documentation, required hooks,
feature commits/publication and review evidence after the lead releases this
package. Architect0 retains brief ownership and routine technical clarification.

| Files | Deliverable |
| --- | --- |
| `os/modules/services/livepatches/live_patches.py` | CLI batch-size parsing, streaming discovery, bounded pages and persistence rechecks, protected execution identities, serial loop integration and bounded local admission |
| `os/modules/services/livepatches/tests/test_tasks.py` | Paging/fairness/resource/identity and never-self regressions, retaining guardian tests |
| `os/modules/services/livepatches/tests/test_manager.py` | CLI default/argument tests and diagnostic/schema/exit-status compatibility assertions |
| `os/modules/services/livepatches/live-patches.8.adoc`, `docs/os/livepatches/process.md` | New coverage, preview, fairness, consent and local-refusal semantics |

Only extend the existing `tests/suite/kernel/livepatch-set/manager.nix` VM owner
if unit/native-pidfd tests cannot establish the real-manager boundary. The CLI
flag below supersedes the earlier no-knob/fixed-minimum decision. No new Nix
configuration field, service, daemon, receipts, kernel patch or freezer backend.

## CLI contract

Add `--batch-size N` to `load [ORDINAL]`, `unload [ORDINAL]` and `cancel ORDINAL`,
alongside existing `--yes`, using the existing `Manager.parse()` argument/error
conventions. It is an invocation-local positive integer, default **64 distinct
TGIDs**, and applies to all assistance batches in that invocation. Explicit
positive sizes below 32 or 64 are valid. Do not silently clamp or lower N.

Reject missing, duplicate, non-integer, zero or negative values, and use on
`blockers`, `list`, `status` or other unsupported commands, through normal usage
errors before mutation. Keep ordinal/flag ordering compatible with the current
parser. Update `--help`, usage, manual and operator documentation with the
default, units and capacity behavior; do not introduce a separate parser library.

## Discovery, pages and persistence

Introduce a small private traversal state and page result inside the existing
module, reusing proc parsers and `TaskGroup` identities:

- `collect_page(walk, batch, target)` returns bounded retained blocker witnesses,
  global/root validity, bounded errors and continuation/end-of-sweep state.
- `recheck_page(page)` observes the **same pinned TGID/TID identities** after
  at least 15 seconds from completion of their first page observation. It is
  not another whole-host census. A replacement numeric PID/TID never qualifies.
- Retain process/task directory descriptors and blocker start times until the
  page is consumed. Open a pidfd only for the group being admitted/actioned;
  release identities promptly on exit, rejection or page completion.

Default capacity is **64 distinct candidate processes**, retaining one pinned
blocking-thread witness per TGID. A database with 100 blocking threads consumes
one process slot and receives at most one action per sweep. Retain its task
iterator for replacement-witness discovery; do not retain all blocking threads.

Replace full-host `listdir`/sort with one **live `os.scandir(/proc)`
`ScandirIterator`**, kept across page actions. It owns a directory stream/fd and
buffered iteration position: resumption calls `next()` on that same object.
Reopening `scandir` on an old fd is not equivalent and can lose buffered entries.
The iterator is a dynamic directory walk, not a process snapshot and not an
identity pin. Native TGID iteration advances numerically [S4]; newly created or
reused PIDs behind it belong to the next sweep. Thread iteration is not assumed
numerically ordered.

Keep root traversal separate from each candidate's retained proc directory,
task directory/iterator, witness descriptor and start times; the action pidfd
is opened only when that group is admitted. Explicitly close each owned iterator
and descriptor once on exhaustion, exit, refusal, cancellation or failure, after
any required guardian cleanup. Never replace or reset the root iterator merely
because a page ended.

The 4,096-observation quantum is a cancellation/convergence checkpoint: continue
filling the **same batch** afterward. It must not trigger an undersized action
batch in an ordinary stable workload. Act after collecting the selected N TGIDs or
reaching root EOF; the final batch may be partial. Convergence/cancellation can
stop filling immediately. There is no concurrent discovery or prefetch.

At the second observation, an expired witness does not authorize an action or
discard the group's remaining threads. Continue its retained task iterator to
find a replacement, which needs its own fresh first observation and >=15-second
recheck. Finish other surviving groups without restarting their observations.
Allow one bounded corrective witness round per batch; recurring witness churn
defers that group explicitly and advances the root walk. Per-group traversal
work remains bounded across those attempts. A stabilizing group is revisited in
the next sweep; endless witness churn has no coverage guarantee. After an actual
action or established group-wide safety refusal, close the group's remaining
iterator. Never repeatedly revisit its first witness within a sweep.

Preflight descriptor capacity for all selected N groups; never silently reduce N.
R3's settled reservation is **baseline + max(4*N, 2*BLOCKER_LIMIT) + 32**:
four retained FDs per action group (proc, task directory, task iterator,
witness), versus the consent preview's at most 32 proc plus 32 witness FDs,
with 32 fixed working FDs above the measured live baseline. Preview and action
retention do not overlap. Default N=64 requires baseline + 288; N=1 still
requires baseline + 96 to cover the preview. Account for iterator duplication,
root handles, pidfd, guardian pipes, helper and inherited FDs within these bounds.
Preflight runs in assistance **before the consent preview**. If the soft
`RLIMIT_NOFILE` is insufficient, raise it within the
existing hard limit or refuse before assistance with N, available and required
capacity clearly reported. `--yes` bypasses none of these checks. Check arithmetic
and platform limit representability before allocations, including very large N.
Failure to allocate later still fails closed and releases owned resources.
Read-only `blockers` has no batch-size setting or resource-limit mutation; its
bounded diagnostics retain partial-result/exit-2 behavior on resource/read failure.

Advance past consumed/skipped candidates regardless of continued patch-pending
state. Wrap only after the sweep reaches EOF. New/reused identities behind the
cursor get fresh observations in the next sweep. Bound residence in a single
churning group by the retained local observation policy, then report that group
as deferred and advance. This prevents one group or repeated low-PID pages from
starving a stable higher-PID tail. No growing host-wide visited/repeat map;
retain sweep/page/action counters and page-local identities only.

```text
obtain invocation consent from a bounded preview; close preview identities
while the exact transition remains pending:
    page = collect_page(walk, N)      # fill selected N; quantum only checkpoints
    if page has witnesses:
        wait interruptibly >=15s; recheck the same pinned witnesses
        for each distinct surviving TGID, serially:
            fresh protected-identity, transition and all-sibling admission
            guardian GO -> STOP -> CONT -> terminal -> join
            require confirmed full resume or original exit before proceeding
    handle bounded replacement-witness round with fresh persistence evidence
    close page; resume SAME root iterator; reopen only at end-of-sweep wrap
```

The 15-second gap is preserved per nonempty batch. **150 stable database TGIDs
fit into three default batches: 64 + 64 + 22**, hence three >=15-second intervals,
at least 45 seconds plus scans/actions, unless transition converges earlier.
Replacement witnesses can add intervals. This is a policy-derived throughput
cost, not measured downtime. An explicitly selected N changes this count to
`ceil(150/N)` for stable candidates. Parallel STOP is unnecessary.

## Never stop the execution machinery

Protect host PID 1, the immutable controller TGID/start identity, its retained
ancestor exclusions, **every live manager-owned helper and guardian**, and the
current signaling actor's own TGID. Keep kernel-thread, stopped, traced and
ptraced sibling exclusions. Do not use process names as identity.

Track owned child identities through the existing subprocess/fork wrappers from
creation until confirmed reap; the live set is bounded because helpers are
synchronous and only one guardian exists. Register the guardian after fork and
before GO; its child-side check explicitly rejects itself and the controller.
Do not begin discovery/action while another helper is live. Future helper
creation must use the same registration boundary, including any owned nested
helper; unsupported asynchronous child lifetimes must refuse assistance.

Check protection during page selection, final parent-side GO admission and
guardian-side **immediately before SIGSTOP**. Refresh applicable ancestry and
live-child state at those boundaries. A stale page cannot authorize self-stop.
Remove reaped identities only after cleanup; numeric reuse must not inherit
either permission or stale ownership. Existing pidfd/start-time checks remain
the signal authority [S2].

## Local safety, cancellation and output

Preserve `TaskGroup.siblings()` exact per-thread stat/status rereads, membership
checks and all-siblings predicates. Enforce its existing local work/storage bound
**while incrementally building** membership sets; never allocate an arbitrarily
large `listdir` result first. Retain only fields required by those predicates.
No hash equality substitutes for exact observations.

Add a finite admission deadline, proposed one second per complete admission
attempt. Current `bind()`/pre-STOP admission has no deadline; do not introduce an
unbounded retry loop. Before STOP, local exhaustion/churn/uninspectability defers
that group with an explicit reason and continues discovery. It never authorizes
a partial sibling check. Global boot/root/variant/direction changes abort or
invalidate the invocation's work rather than silently selecting a new target.

R1 review correction extends the internal terminal outcome enum with `DEFERRED`
to carry a local admission reason through the existing `error` field. Only a
typed local admission deferral **before any STOP attempt** may emit it, with
`stopped`, `acknowledged` and `resumed` all false and a bounded nonempty reason.
The reason is at most 512 characters.
Checking `stopped=false` alone is insufficient: an uncertain signal attempt may
also leave it false. The child exits zero for this exact safe outcome; parent
validation/finish accepts only that shape and reports the reason through existing
audit/progress logging without claiming resume or exit. The child remains silent.
`SKIPPED` validation stays unchanged. Global/authority failures, malformed frames,
nonzero child exit, lost terminal, and attempted-STOP or cleanup uncertainty
remain hard failures with existing cleanup obligations.

Keep the existing maximum two-second stop observation, one-second resume
observation, immediate CONT after acknowledged stop, and
GO/STOP/mandatory-CONT/terminal/join ordering. After an attempted STOP, any
uncertain resume remains a hard failure: no next group or page, no dropping the
original pidfd, no late STOP after fallback. Cancellation during enumeration,
the 15-second gap or between pages starts no action; cancellation after GO
finishes guardian cleanup first. Exits/reuse are handled through held identities.
Existing operation receipts and resumable pending-transition recovery stay intact.

R2 replaces `select` only for potentially high-numbered pidfds and guardian
pipes with conventional Linux `poll` on the single endpoint, registering
`POLLIN`. `POLLIN` or `POLLHUP` means ready; pipe HUP allows the existing read to
observe EOF, while pidfd readiness may establish exit. `POLLNVAL` or `POLLERR`
always refuses, including combined masks, and never proves exit. Round poll
timeouts up to integer milliseconds while retaining the existing monotonic
frame deadline and signal/cancellation propagation. EOF/frame validation and
cleanup rules do not change. The ordinary fd-0 consent `select` path is unchanged.

Separate action-page validity from diagnostic presentation. A full valid page
with continuation is usable; an unsafe identity observation is not. Stack/text
truncation cannot delete action witnesses or become permission. Bounded diagnostic
previews retain schemaVersion 1's exact keys, 64 KiB document ceiling and honest
`complete=false`/`truncated=true`, exit 2 when the full finite scan was not
represented. Reuse the streaming reader for preview collection as well [S3].
Do not label the preview's count as a global total. No public cursor or diagnostic
schema change is needed. Progress and audit messages remain bounded per record/page and
streamed; total emitted action evidence naturally grows with work performed.

Consent remains once per invocation (or `--yes`), covering fresh later pages and
later sweeps of the same approved operation. Close preview descriptors before a
slow prompt, then collect fresh action evidence. Display that further blockers
may exist and the action remains whole-process, not per-thread.

## Compatibility, acceptance and verification

No persistent-state/schema migration; runtime config and status/list formats
remain compatible. R1 adds an internal guardian outcome, so the protocol is not
literally unchanged; wire keys are unchanged and the forked guardian uses the
same executable, with no independent mixed-version consumer. The new optional flag extends the CLI;
older managers reject it and retain their old coverage limit. Replace/rollback
the executable only after its invocation and guardian
finish; preserve pending-operation receipts. Deployment is not part of this plan.

Implement and check as one package, then independent final review after intended
commits/quick checks; only afterward any required VM check. Required evidence:

1. **150 stable TGIDs**, each with multiple pending threads, produce candidate
   default batches 64/64/22 in both directions. Many-thread groups consume one slot;
   crossing the work quantum does not prematurely dispatch a smaller batch.
   Persistent early groups and expired witnesses exercise continued traversal
   and bounded replacement evidence, without repeat actions or false convergence.
2. Cross old host traversal ceilings using scaled/instrumented fixtures, including
   many nonblockers; verify bounded FD/memory/page/output and no leaks. Preflight
   supports all selected N groups or explicitly refuses; a low RLIMIT never shrinks the
   batch silently. Local-group refusal does not block later groups.
3. Reuse/exits/births at page boundaries, persistence recheck, wrap, GO and STOP;
   genuine read failures, diagnostic overflow and mid-page convergence. Retain
   buffered root entries across actions; never reopen on the old fd to resume.
   Verify iterator close-once behavior on EOF, churn, cancellation and errors.
4. Actual controller/ancestor/helper/guardian identities appear as blockers:
   assert **zero STOP** to them at each boundary, including child-side checks.
   An unrelated eligible child remains actionable. Most existing fixtures stub
   `excluded_pids()`, so those fixtures alone cannot prove this invariant.
5. Existing mixed-sibling, native-pidfd, Ctrl-C/EOF/guardian-failure and
   confirmed-cleanup regressions pass across pages; cancellation never loses
   custody of a paused process.
6. CLI omission selects 64; positive selections such as 1, 32, 64 and 128 affect
   distinct-TGID capacity consistently on load/unload/cancel with ordinal/`--yes`
   permutations. Missing/duplicate/non-integer/nonpositive and unsupported-command
   arguments fail before mutation. Capacity tests cover selected-N accounting,
   permitted soft-limit adjustment, insufficient hard limit and enormous values;
   help/manual agree and no path silently lowers the chosen size.

For R1–R3 corrections, include focused regression evidence and the fresh aggregate
unit result on the corrected committed head. The accepted internal outcome
change requires affected general/architecture/risk re-review; unaffected original
review conclusions remain valid. R1 must prove reason retention and later-group
progress, reject invalid `DEFERRED` shapes, and preserve hard failure after any
uncertain STOP attempt.
R2's native fixture duplicates a real pidfd and both guardian pipes to FDs >=2048,
then verifies STOP/CONT, original exit proof and closed-FD refusal. R3's owned-child
low-soft-limit fixture uses N=1 with a complete 32-TGID consent preview followed
by assistance, proving preview capacity is reserved without changing N.

Use the existing generated-manager unit derivation
`os/modules/services/livepatches/tests/default.nix` for `test_tasks.py`,
`test_manager.py` and config regressions, in the repository Nix environment.
Inspect dependencies before realization; do not accidentally build a kernel.
If needed after review, select only the existing
`production-manager-private-stack` case through `test-runner.sh ls`, then run
that returned case. No benchmark or production experiment is needed to accept
the batching implementation. Report exact head, check results, peak resource
evidence, deferred-group behavior and remaining operational limits.

The sufficient release boundary is settled: interfaces, safety contracts,
ownership and checks above have no outstanding product decision. The lead owns
the worktree/fresh baseline and accepts release to implementer0. Before edits,
the implementer compares the prepared baseline with these source anchors;
material interface differences go to architect0/lead for reconciliation without
expanding scope. Existing successful checks are not claimed for the new change.
Architect0's work here is brief authoring only; implementation checks, commits,
publication and evidence remain with implementer0 under the normal procedures.

## Source anchors

- [S1: discovery/constants/TaskSample and TaskGroup](https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/live_patches.py#L281): constants 26–29, TaskGroup 406–534, collector 563–695.
- [S2: guardian](https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/live_patches.py#L698), synchronous commands 1626–1644, exclusions/consent/assistance 2029–2277.
- [S3: existing task regressions](https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/tests/test_tasks.py), [manager schema tests](https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/os/modules/services/livepatches/tests/test_manager.py#L292), [operator contract](https://github.com/vpsfreecz/vpsadminos/blob/a136df22632c164e0bcb225bfe20a900c4c41e3d/docs/os/livepatches/process.md#L812).
- [S4: native proc iteration](https://github.com/vpsfreecz/linux/blob/1dfea587406b7dd79973831d1677fb2418e5e9aa/fs/proc/base.c): `proc_pid_readdir`/`next_tgid` versus `proc_task_readdir`/`next_tid`.

Background: [current tooling](current-tooling.md), [freezer comparison](design.md).
