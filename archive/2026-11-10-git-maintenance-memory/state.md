---
lifecycle: archived
---
# Current status

Phase: incident recovered; independent operational review complete.

Memory pressure is resolved. Linux automatic maintenance is disabled and user-wide
automatic maintenance no longer detaches. The original blame was resumed and
subsequently exited; later Git activity remains bounded with no repack recurrence.
Portal timeouts have a separate reproduced whole-comparison cost; its code is
unchanged. See recovery and portal findings below.

- [x] Identify 291 stopped Git processes belonging to the Linux investigation.
- [x] Attribute 96 concurrent repacks to detached automatic maintenance.
- [x] Recover memory and prevent automatic recurrence.
- [x] Explain locking failure and portal relationship.
- [x] Record verified recovery and next action.
- [x] Independent operational mitigation review.

Initial snapshot: 94 GiB RAM, 92 GiB used, about 1.9 GiB available, no swap;
Git RSS totals about 75.8 GiB. Initiating blame PID 2779233, shell 2779230,
workspace Codex app-server 1309145. Detached maintenance roots are adopted by
systemd PID 1588 but retain the same worktree and workspace-codex cgroup.
Blame started 10:38:18 local time; maintenance roots span 10:38–10:45.
The repository is a blob:none promisor clone using Git 2.54.0.
Maintenance root FDs point to deleted objects/maintenance.lock files.

The user additionally reports the node5 session Repositories tab is slow or fails.
Investigate its command behavior and distinguish shared resource contention from
independent expensive partial-clone reads.

No current session/environment binding existed; created this separate initiative
with dev-session start --no-attach --no-codex. It has no attached lead thread or
team roster; no team members or application work have been assigned.
Shared master was clean in its index, contains unrelated worktree changes, and
is three commits ahead of fetched origin/master. Only owned tracking is staged.
No hook framework is declared in this coordination checkout.

## Recovery and verified diagnosis

At approximately 10:58 local time, recorded exact PIDs/start identities in the
untracked process snapshot. Set the shared Linux repository's local config:

- `maintenance.auto=false`
- `gc.auto=0`
- `gc.autoPackLimit=0`

Selected only Git maintenance/repack/pack-objects processes whose CWD matched the
observed Linux worktree (97 maintenance, 96 repack, 96 pack-objects). Queued
SIGTERM followed by SIGCONT for each verified identity, children first. All 289
exited. No SIGKILL, branch edits, pack removal or worktree edits were performed.
Memory returned from 92 GiB used / 1.9 GiB available to 16 GiB used / 77 GiB
available. Resumed only the verified blame PID 2779233 and its fetch PID 2804126.
The blame continued fetching missing objects, with no further repacks and stable
memory across subsequent observations. It remains owned by its original caller.

Git 2.54.0 source confirms the failure: builtin/gc.c maintenance_run_tasks takes
objects/maintenance.lock, then calls daemonize. setup.c daemonize forks and calls
exit(0) in the original parent. tempfile.c removes temporary files owned by that
PID at exit, including the maintenance lock. Detached children retain FDs to
unlinked lock files and later invocations can start concurrently. Lazy fetch in
promisor-remote.c invokes fetch without --no-auto-maintenance. This explains the
blame -> repeated missing-blob fetch -> detached maintenance -> repack chain.

Reproduced with the exact installed Git binary in a disposable repository with
128 random 128-KiB blobs (16 MiB total). After `maintenance run
--task=loose-objects --detach` returned, the child remained active with an FD to
`maintenance.lock (deleted)` and no lock at the pathname. The fixture's child
finished and /tmp/git-detach-lock-repro-lqa5xxfy was removed. No test services were
launched. Upstream source was downloaded from the v2.54.0 tag for gc.c, setup.c,
tempfile.c, run-command.c and promisor-remote.c into disposable evidence files.

Added `maintenance.autoDetach=false` in /home/aither/.config/git/config, Git's
supported XDG user config, so normal automatic maintenance in other repositories
stays foreground and retains its lock. The initial `git config --global` attempt
failed because ~/.gitconfig is a Home Manager symlink into the immutable Nix
store; it made no change. XDG config did not previously exist, and effective
configuration was verified afterwards. The managed symlink is unchanged.
The Linux local exclusion remains necessary to keep kernel-history lookups from
performing costly foreground housekeeping. Manual maintenance is still possible.
Foreground automatic maintenance can make other Git commands wait for completion;
explicit --detach or per-command/per-repository overrides can bypass this setting.

No repository object format, schema, migration, API or deployed package changed.
No full Linux fsck/repack was launched. The existing single-commit raw and numstat
diffs still succeeded with lazy fetch disabled, providing a bounded readability
check rather than claiming exhaustive object integrity verification.

## Portal findings

Live portal PID 2575880 runs package
/nix/store/pyjk7mlk77yxqagi8yyd9c0w6jjp9712-dev-workspace-0.2.0.
Its derivation identifies source
/nix/store/pfnyfqh3z37g4dpqq3pw04qhdgg98d55-source.
Inspected that exact source after initially locating the relevant files in the
canonical dev-workspace repository; did not inspect another session's transcript,
roster or tracking records.

portal/internal/repository/review.go runGit already sets GIT_NO_LAZY_FETCH=1,
limits output and runs commands with a four-second deadline. Its Files method
combines --raw --numstat and --find-renames=50% -l0 (unlimited rename candidates).
The web review path also computes those files/stats while loading history totals.
Portal logs show Linux totals timeouts at 08:16, 08:19 and 09:54 UTC; the first
two precede the maintenance storm (which started 09:38 UTC).

The current 6.12.116 feature head was 94b072af9c091c2638716e313c7d2aa8dc9be74d.
Its merge-base with locally available origin/vpsadminos-6.12 was
39a867754a8a743765a458e87d3a46ce26990f83. A no-renames metadata comparison listed
4163 files in 0.155 s. The portal-equivalent diff exceeded 5 s; even --numstat
--no-renames exceeded 4 s. Both probes were killed by their bounded timeout and
used GIT_NO_LAZY_FETCH=1. A comparison of the feature head with its own parent
completed in 0.026–0.038 s. This demonstrates an independent whole-comparison
cost problem; it does not prove every portal timeout has the same cause.
The partial clone can also make historical content unavailable locally, but no
missing-object failure was observed in these specific timed-out probes.

Recommended software work: enumerate raw changed paths without reading every
blob, return history/file metadata before totals, compute bounded per-file diffs
on demand, explicitly represent unavailable line counts/content, retain no-lazy-
fetch behavior and timeouts, and bound rename work with an explicit degraded
result. Kernel release branches may need a supported comparison-base selector;
do not silently replace the real base or rewrite another session's registration.
No portal code was changed or deployed during incident recovery.

## Remaining and rollback

Incident containment and attribution are complete. Follow-up software work is the
portal scaling improvement and a Git version/patch with corrected detached lock
ownership. Current settings are an operational workaround, not an upstream fix.
Move the user-level no-detach setting into managed Home Manager Git settings when
next updating host configuration; the supported XDG setting is effective now.
Linux maintenance must be explicitly scheduled while idle, serialized with an
external lock and bounded memory/threads; do not run a heavy repack during this
investigation or blindly resume all previously stopped Git processes.

Rollback only after the Git defect is fixed or equivalent protection exists:
unset the three newly added local Linux settings with `git --git-dir=repos/linux.git
config --local --unset KEY`. Remove the XDG setting explicitly with
`git config --file /home/aither/.config/git/config --unset maintenance.autoDetach`.
Do not use --global to edit the immutable Home Manager config. All four keys were
previously unset. Do not remove unrelated config or
replace the managed ~/.gitconfig. No state migration or package rollback is needed.
A scheduled/manual --detach command can still bypass the user-level setting.

Foreground mitigation verification: a second disposable 16-MiB fixture using
--no-detach held maintenance.lock while running. A second invocation returned zero
without a warning; the first may have finished before it attempted the lock, so
this run does not prove exclusion between concurrent invocations. The first
command exited successfully, removed its lock, and the fixture was removed. The exact Linux feature commit and
fs/nfs/client.c blob were readable with GIT_NO_LAZY_FETCH=1.

At the latest process check there were no Git processes (the original blame/shell
had exited). Host memory was 24 GiB used / 69 GiB available, including 8 GiB shared
memory from other activity. No repack recurrence was observed.

An empty disposable repository's normal `git fetch --all` exited zero and
GIT_TRACE showed `git maintenance run --auto --no-quiet --no-detach`, verifying
that automatic callers honor the effective user setting. The fixture was removed.
Inspection of canonical repos/*.git/config found no maintenance.autoDetach
repository overrides. This verifies the normal automatic path; explicit command
flags or config-isolated environments can still bypass user configuration.

Later activity: a separate `git blame -L 860,940 mm/memcontrol.c` PID 2950162
and its short-lived fetches appeared, using roughly 400 MiB plus the fetch.
This is ongoing caller activity after recovery, not a repack recurrence. It was
left alone. No stopped Git processes or maintenance/repack/pack-objects were
present at the final lead check.

## Independent review

Applied mandatory-change-review to completed operational configuration mitigation.
Standalone reviewer /root/operational_review used installed default development
team delegated/reviewer settings gpt-6.1-sol/xhigh, because this new incident
initiative has no attached lead thread or retained reviewer. Lanes: general,
scope/proportionality and risk/compatibility; risk high for process/data safety.
Reviewer reported no Blocking or Important findings. Advisory clarifications:
align current summary with the original blame's exit and target the XDG config
explicitly for rollback (the managed --global path is immutable). Both were
corrected directly without a redesign. Runtime settings are unversioned local
operational changes; no application feature branch or deployment was created.
No migrations, repeated dependency streams or obsolete implementation history.
