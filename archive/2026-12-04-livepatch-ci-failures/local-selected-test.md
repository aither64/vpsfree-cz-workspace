# Selected local AMD diagnostic — package H

Source: `7d55f313f9cfbc84105a6d9a7fccb8aa6f592803`.
Row: `6.12.48.1--set-vendor-busy-transition--amd`.
Owner: implementer1; lead owns monitor registration, utility owns execution.
Brief: design.md, active execution brief H. No product/control/workflow edits.

## Status

Owned worktree and session branch created at
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-04-livepatch-ci-failures/vpsadminos`;
exact head verified and tracked source clean. Registration/base present in
portal.yml. Initial worktree add returned a post-checkout hook signature refusal
after checkout; reviewed .overcommit.yml and signed it with the installed
Overcommit gem. No hook bypass or source change.

Prepared ignored/untracked `h-run/preflight.sh` and `h-run/selected-row.sh`.
Preflight discovers only6.12.48, verifies the one AMD row exists, dry-runs runner
and producer, refuses a bare `linux-VERSION.drv` kernel compile, captures/verifies
current payload, then dry-runs the selected guest JSON/closure. Nix environment
and all potentially costly preparation executed under the lead's monitor.

Preflight ran once under native watcher `/root/h_preflight_watcher`: exit86 after
about112 seconds. Discovery, producer capture and verification succeeded for
fresh data `/tmp/lp-h.tida8z`; verification bound plan
`c3360a26fdab2046d3c4a67d90cdcb4a9f40f7ce386d7740fe8de6f743fd1efa`
and capture
`46a588a7a0b1d94e39392c36619e23981bf457c924b75d4854247f18a92e9392`.
Runner dry-run had three runner derivations, producer was cached, and guest
dry-run listed25 derivations plus11 fetched paths.

The guard falsely classified
`linux-6.12.48-modules-shrunk.drv` as kernel compilation. Exact derivation
inspection proves it runs `modules-closure.sh` against the already-present
`/nix/store/4cy0...-linux-6.12.48-modules`; it does not invoke the kernel
compiler. The actual current kernel derivation is
`/nix/store/chmq79ij8s93flnrvq3id491pcn3b0a4-linux-6.12.48.drv` and is absent
from guest dry-run. The ignored guard now matches only a bare
`linux-VERSION.drv`. No preflight-owned command/VM remains running.

Prepared `h-run/resume-selected-row.sh` reuses that plan/capture/evidence,
verifies them again, refuses if the exact kernel derivation appears in retained
dry-run, and then executes the unchanged selected-row entrypoint. The local
AMD/KVM context is admitted for this row; it does not claim Intel equivalence.
Full selected-row lifecycle, workload cleanup and shutdown kernel-health checks
remain unchanged.

The first resume reached selected-row preparation but did not start a VM. Its
preserved state is `/tmp/lp-h.tida8z/profile`: `runner.status` is `1`, and
`test.log` reports `Test preparation failed: "\\xE2" on US-ASCII` before a
prepared test configuration was produced. This was caused by the local
wrapper's `LC_ALL=C`, not by the selected row. `TestRunner::NixCli#local_max_jobs`
parses `nix config show --json`; the current JSON has67 non-ASCII bytes. The
exact parse reproduces the exception with Ruby's US-ASCII external encoding
under `C`, while `C.UTF-8` parses successfully. No H-owned process remained.

The corrected resume keeps that failed directory intact, uses
`LC_ALL=C.UTF-8`, and requires a fresh `/tmp/lp-h.tida8z/profile-utf8` state
directory. It still reuses the verified plan, capture and evidence and preserves
the exact kernel-compile guard and ordinary shutdown detector.

## Commands and evidence

Watcher cwd was the worktree above. Preflight argv:
`["nix","develop","--command","bash","/home/aither/workspace/ai/vpsfree.cz/work/2026-12-04-livepatch-ci-failures/h-run/preflight.sh"]`.
The resume watcher argv was
`["nix","develop","--command","bash","/home/aither/workspace/ai/vpsfree.cz/work/2026-12-04-livepatch-ci-failures/h-run/resume-selected-row.sh"]`
in the same worktree. Complete preparation logs live under `h-run/` and runtime
state is preserved under `/tmp/lp-h.tida8z`; nothing was removed.

## Final result

Fresh native watcher `/root/h_selected_watcher_retry` ran the corrected resume
once (session89549), exited0 after about4m54s, and reported no owned watcher
sessions/cells. Test-runner completed the one selected row in234.53s:

- runner status `0`; one test successful;
- result `accepted: true` under `builtin/generic-livepatch-safety-v1`, marker
  SHA-256 `458478f7a7b5d5bd7bd03443f89563f668a9880e30c21efbbaab5640f69ad83b`;
- admitted platform `AuthenticAMD`/KVM, all six busy-workload dimensions made
  progress across apply and reverse, and `cleanupComplete: true`;
- semantic `kernelHealth.clean: true` and `fatalNoiseCount: 0`;
- normal finalization completed after the successful example; console ends
  `[  204.678099] reboot: Power down` and contains no `Bad rss-counter state`,
  `BUG:`, panic, Oops, general-protection, KASAN or UBSAN detector signature.

The verified inputs are source
`7d55f313f9cfbc84105a6d9a7fccb8aa6f592803`, plan SHA-256
`c3360a26fdab2046d3c4a67d90cdcb4a9f40f7ce386d7740fe8de6f743fd1efa`,
capture SHA-256
`46a588a7a0b1d94e39392c36619e23981bf457c924b75d4854247f18a92e9392`,
flake-lock SHA-256
`5b89eee2a3790a7b91590966f4db3c66a0ec77b81d29a43876a6753eb4b60627`,
kernel `/nix/store/9lysmjq5gnzbfbmfxck139js44jskbqz-linux-6.12.48/bzImage`,
and livepatch producer
`/nix/store/bk01k14p6nhk4s26nrh9bl2cnvciivwv-lp_61248_1_087083a347eb-2`.
The module SHA-256 is
`cd6d64c774e8f0b122d0ed157ab949d716122cd301e921be35c5cf7c3db4f27f`.
No actual kernel compile derivation was launched.

After completion, an executable-specific process check found no H-owned QEMU,
virtiofsd, test-runner, tee or run-profile process. The project worktree remains
clean at the exact source head. No product, control or workflow file changed and
no commit was created.

This establishes a current-head AMD/KVM pass including full shutdown detection.
It neither reproduces nor rules out the retained Intel shutdown RSS warning and
does not prove or disprove Intel specificity or intermittency.

## Package I recurrence probe

After H acceptance, the lead released two more fresh serial executions using
the exact same verified current-head plan, capture, kernel, payload and AMD row.
Prepared ignored `h-run/repeat-amd.sh` with state directories
`/tmp/lp-h.tida8z/profile-repeat1` and `profile-repeat2`. It preserves
`C.UTF-8`, the retained exact kernel-build guard and all production row/shutdown
checks. It validates unchanged inputs and complete process reap between trials
and stops before the later trial on any first failure or uncertainty. Outcome is
pending one fresh watcher invocation; no recurrence command has been run inline.

The first watcher invocation stopped before verification or either trial because
the preparation guard incorrectly required the kernel `bzImage` to be executable.
The exact derivation and output were present; `bzImage` is intentionally a regular
read-only file with mode `0444`, and the exact substitution-only dry-run required
no action. The corrected guard requires a regular file. Before the trials, the
same script now creates an exact `drv^out` GC root beneath the retained data
directory using `max-jobs=0` and an empty builder set. It may reuse or substitute
that exact output but cannot compile it. The failed watcher created no repeat
state, trial log/status or verification file and left no command running.

The corrected recurrence watcher then ran trial1 and stopped before trial2.
Trial1 itself passed: runner status `0`, `expected_success`, admitted AMD/KVM
semantic marker, all workload cleanup complete, `kernelHealth.clean: true`, and
console shutdown at `[  306.284409] reboot: Power down` with no OsVm fatal
signature. The controller log also records `1 tests successful`.

The profile wrapper nevertheless exited `1` and did not publish `result.json`.
`validate-generic-result.sh` applies its broad kernel-noise expression to the
outer controller log, where line11 is test-runner's scheduler warning that the
8 GiB test exceeds the currently available shared-memory limit and will run
alone. The warning contains no guest/kernel evidence. Its bare `WARNING:` token
matched the validator at lines152–154, causing a false rejection after the clean
VM result. The bounded script consequently did not create `profile-repeat2`.
No recurrence process remains. This is one additional clean AMD shutdown, not
an RSS/fatal recurrence; trial2 remains unexecuted pending correction of the
validator false positive.

Package J corrected that controller-warning false positive at committed head
`ff03e8c79419df91d3573d2bba9e5e941ec5231e`. The packaged qualification check
passed, and independent final review reported no findings. The lead accepted J
and released exactly one remaining AMD recurrence trial. Prepared ignored
`h-run/final-amd.sh` to revalidate the preserved first I trial with the committed
validator before it can create only fresh `profile-repeat2`. Outcome is pending
one fresh watcher; no final VM trial has been launched inline.

That first final-trial watcher stopped before VM startup after successfully
creating the commit-bound prior-trial revalidation. Its next `verify.sh` call
correctly refused because canonical plan/capture source revision `7d55f313…`
does not equal the validator branch head `ff03e8c…`; its redirected verification
file is empty. `profile-repeat2` and final trial logs/status remained absent, and
no process survived. Prepared `h-run/final-amd-resume.sh` with a separate clean,
session-owned detached `7d55f313…` input worktree. It runs unchanged verification
and `run-profile.sh` under the exact captured source, then applies the committed
`ff03e8c…` validator to the resulting preserved VM evidence. It admits a legacy
wrapper status `1` only when the runner itself succeeded and the sole error is
the already-proven controller-warning false positive; all other failures stop.

The fresh resume watcher `/root/i_final_resume_watcher` ran that command once
(native session60174), at validator head
`ff03e8c79419df91d3573d2bba9e5e941ec5231e` with exact captured input source
`7d55f313f9cfbc84105a6d9a7fccb8aa6f592803`. It exited `0` after about4m40s;
the selected test itself completed in275.78s. This trial did not exercise the
legacy-warning compatibility branch: `run-profile.sh` and `runner.status` both
returned `0`, `test-result.txt` is `expected_success`, and the ordinary and
commit-bound result files are byte-identical (SHA-256
`39a3eb4ebce3886df8bd354cb192a8dd8b6c811517766139fd3cbd280d1a8e31`).

The committed validator accepted marker SHA-256
`746b95097684fd8fd687aed25c6c400dce8dd3229b3e4b179ada9888594a7390`.
The admitted `AuthenticAMD`/KVM receipt records progress in all six dimensions
(`cpu`, `scheduler`, `forkExec`, `cgroupMigration`, `loopbackNetwork`, and
`filesystemIntegrity`), `cleanupComplete: true`, `kernelHealth.clean: true`, and
`fatalNoiseCount: 0`. The console ends
`[  235.023418] reboot: Power down`; an exact OsVm fatal scan, including
`Bad rss-counter state`, found no match. Plan and capture verification remained
true at SHA-256
`c3360a26fdab2046d3c4a67d90cdcb4a9f40f7ce386d7740fe8de6f743fd1efa`
and `46a588a7a0b1d94e39392c36619e23981bf457c924b75d4854247f18a92e9392`.
The exact GC-rooted kernel output and captured payload producer remain the same
paths recorded for H; no kernel build or recapture occurred.

No command matching the final state, row, or resume wrapper remains. The sole
profile PID file is stale, and both the validator branch at `ff03e8c…` and the
detached input worktree at `7d55f313…` are clean. The bounded campaign therefore
contains three clean AMD VM executions with complete shutdown checks: H, the
preserved first I trial, and this final I trial. This is recurrence evidence for
the exact AMD row and inputs only; it does not cover Intel, establish CPU-vendor
specificity, or resolve the original real Intel shutdown RSS warning.
