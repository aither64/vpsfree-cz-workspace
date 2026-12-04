# Bounded livepatch assistance: implementation evidence

Owner: implementer0. Feature and staging now both contain final head
`0b63ba353659632a98efa9b8e1e6722cd8718c81`, integrated by lead from base
`473c7383108d3218a68dc86f0953eee1848359e1`. Source, scoped hooks,
short retained review and selected-input correspondence are accepted. The actual
`2a334` VM passed all eight examples in 1357.08 seconds and its native cleanup is
proved; that execution remains attributed to its actual source. Exact unit/guard
identity and the bounded runtime correspondence support reuse for `0b63`.
Publication, comparison and approved fast-forward integration are complete;
the merge claim is released. No full CI wait, deployment or lifecycle action.
Earlier snapshot readiness statements are historical. The earlier `ec583`
duplicate and its cleanup remain separately documented.

## Scope and source identity

- Repository: `git@github.com:vpsfreecz/vpsadminos.git`, target `staging`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-03-live-patch-freezer-analysis/vpsadminos`.
- Feature branch: `2026-12-03-live-patch-freezer-analysis`.
- Prepared base: `a136df22632c164e0bcb225bfe20a900c4c41e3d`.
- Published reviewed head: `1085b8ec39d86ff4f47008a95860a5a859055e1f`.
- Corrected reviewed feature: `80aba336526586b640e8e3126081d92bde32d972`.
- Published base: `fa897cdcff9928601b1ecc242c9f0f1b207bc663`.
- Current local/published head: `2a334b3bd348224c004ba7feae2dfc7163777930`.
- Isolated candidate: `0b63ba353659632a98efa9b8e1e6722cd8718c81`, base
  `473c7383108d3218a68dc86f0953eee1848359e1`, in `vpsadminos-refresh` only.
- Preserved prior fixture head: `ec5830c571250a1d303a0e68c24bc253208539f1` in
  local `2026-12-03-live-patch-freezer-analysis-pre-refresh-ec583-20261203`.
- Brief: [implementation-plan.md](implementation-plan.md), architect0; lead
  released default 64 distinct TGIDs and invocation-local `--batch-size N`.
- No production operation, deployment, merge or session lifecycle action.

Changed product files:

| File | Ownership and behavior |
| --- | --- |
| `os/modules/services/livepatches/live_patches.py` | Streaming retained root traversal, bounded witness pages/persistence correction, serial action integration, FD preflight, CLI flag, execution identity protection and finite local admission. |
| `os/modules/services/livepatches/tests/test_tasks.py` | Paging/resource/churn/identity/cancellation cases and existing fixture adaptations; retains native guardian safety regressions. |
| `os/modules/services/livepatches/tests/test_manager.py` | CLI defaults/custom sizes, invalid/unsupported argument refusal and help contract. |
| `os/modules/services/livepatches/live-patches.8.adoc` | Operator CLI, preview, timing, coverage and local refusal semantics. |
| `docs/os/livepatches/process.md` | Maintainer/operator batching and recovery behavior. |

No kernel, module payload/catalog, production Nix runtime configuration, freezer backend,
persistent receipt, schema or migration changes. No dependency/pin update stream.
Both published and candidate history have one functional owner, `os: batch
livepatch blocker assistance`, above their respective bases. The separate
`ec5830c5` prerequisite changed only
`tests/suite/kernel/livepatch-set/manager.nix`; upstream independently included
that fix, so it was omitted from the refreshed feature series. Its old ref and
execution evidence are preserved. No WIP/fixup residue, dependency/pin streams,
transitional migrations or supported release-boundary rewrites remain.

## Checks and resource evidence

Hook trust/setup was prepared by lead-owned monitor
`89fc32e3-7ccd-4db4-b6ac-33aa7333d78c`: repository `nix develop`, declared
Overcommit configuration signed, hooks installed, exit 0. See `hook-setup.log`.
The preceding development-shell dry graph had no kernel build.

Generated-manager dry graph
`74d24f6d-f418-4613-b57e-12ecdc254019`: exit 0, 101 synthetic fixture/config/
manager/manpage derivations and 32 tool paths, no kernel/kpatch producer. See
`unit-dry-run.log`. This is preparation, not passing unit evidence.

Focused local fixture command, run in the repository Nix environment:

```sh
nix develop --command python3 os/modules/services/livepatches/tests/test_tasks.py \
  os/modules/services/livepatches/live_patches.py \
  /tmp/livepatch-batching-fixture-config.json TaskTest PagingTest
```

The JSON is the exact synthetic generated-manager fixture text from
`/nix/store/wyqmjfkc08lkw432a331cznar1m4vz05-livepatch-manager.json.drv`, output
`/nix/store/llfginx7fy0qj54xwa91hak5j61vhwm7-livepatch-manager.json`; it is not a
public runtime override. Result: **76 tests passed in 5.475 seconds**. Full local
output: `/tmp/livepatch-task-fixtures.log`. A later small `execution_ready` guard
still needs the final generated-manager check.

- 150 multithread TGIDs produce 64/64/22 batches in both directions, including a
  work quantum smaller than a batch; three synthetic 15-second intervals.
- Custom 1/32/64/128 sizes count processes, not blocking threads.
- Diagnostic caps and output truncation do not cap action discovery.
- Persistent early groups do not restart traversal before the stable tail.
- Expired witness replacement receives a fresh 15-second persistence interval.
- An unsafe local group is deferred while a later safe group can act.
- A retained 64-process page measures exactly baseline + `4*64 + 2` FDs;
  pidfds are unopened until action admission. Closing page/walk returns to the
  baseline. The reserved `baseline + 4*N + 32` leaves fixed working headroom.
- Soft-limit adjustment, insufficient hard limit and enormous selected sizes
  are covered without silently reducing the requested batch.
- Cancellation during persistence releases all held page/root/witness FDs.

Earlier local fixture attempts found and corrected the empty-sweep busy retry,
missing process/start recheck, and accumulated action pidfds/iterators. Old
whole-census and refusal expectations were adapted to the released page/local
deferral contract. One stuck fixture-only run was interrupted by SIGINT to exact
owned PID 308891; its tool session 49192 completed with exit 130. No native STOP
was involved. No unchanged expensive realization has been repeated.

## Remaining acceptance and limits

Final generated-manager realization **passed**, exit 0, 276 seconds, monitor
`86cd8724-c2aa-4cae-8eec-a6c193e00ab2`; command session 75014 and all owned
work joined. Receipt/log: `completed-unit-check.log`. It covers CLI/config/
manager fixtures, native pidfd/guardian safety including controller never-STOP,
and the rendered manpage. Exact check derivation:
`/nix/store/1lzp4cmg5h1h9h5s39jy6qk5abxayn4k-livepatch-stack-manager-unit.drv`.
After commit, a read-only `nix eval` of the same expression returned that exact
derivation again; all five committed file hashes below match the tested inputs.
No second realization was launched for the commit metadata change.

Final commit ran through the repository Nix environment and active Overcommit
hooks. Required `KernelEntryCorrectness` and all commit-message hooks passed;
no bypass. `git diff --check` passes and the worktree is clean. Fresh SSH fetch
left `origin/staging` at the prepared base, so no rebase or test-reuse claim
across a changed baseline was needed. Published the feature branch over SSH;
fresh `git ls-remote --heads` verified the exact final feature head and unchanged
staging base. No PR was requested or created. No default branch was modified.

Lead owns independent review invocation. Review the complete range
`a136df22632c164e0bcb225bfe20a900c4c41e3d..1085b8ec39d86ff4f47008a95860a5a859055e1f`:
one commit, five modified files, 889 insertions and 297 deletions. The changed-doc
inventory is the manpage and canonical livepatch process page listed above;
existing layout and recovery ownership are retained. There are no migrations,
dependency/channel/pin streams, deployed successors or history rewrite across
a supported release boundary. Independent review must confirm that history and
migration conclusion. Required VM follows accepted final review; this branch is
not declared ready for merge and has no integration approval.

Prepared existing VM case: `kernel/livepatch-set@production-manager-private-stack`,
four machines using the stable kernel owner and the private three-batch stack.
Use the existing test-runner with this session's `production-manager-vm-state`
directory. `VPSADMINOS_CONFIG` is absent in both the lead and implementer shell;
preserve that assumption for dry graph and execution. TestRunner has no public
build-only/dry flag. Its existing `test-runner/nix/evaluate-tests.nix` entrypoint,
`mode=testJson`, supports standard `nix-build --dry-run --no-out-link` with
`repoRoot` set to this worktree, system `x86_64-linux`, the exact case as
`testPath`, and `testArgsJson={}`. This has been prepared, not executed here.
Inspect required kernel builds versus substitutions before actual VM execution;
an unexpected local kernel build remains a stop/escalation condition.

Intermediate aggregate results, neither claimed for the final source:

- `09967908-4c36-450d-8602-9b274ba4fd4e`: passed, exit 0, 250 seconds;
  all owned command sessions joined. First generated-manager snapshot.
- `b6375b02-20d7-4e51-95be-9349a4f0e2b9`: passed, exit 0, 176 seconds;
  37 derivations including
  `/nix/store/3k84zcd6cqrfqyxkl5hx34dcrkjxa19b-livepatch-stack-manager-unit.drv`;
  all owned command sessions joined. Adds exact historical ancestor identities
  and immutable controller start time.

After the second snapshot, one bounded helper/guardian error-path pass restored
owned-subprocess kill/reap on registration failure or interruption and moved
the final execution-process guard before the STOP-attempt marker. These are
cleanup corrections within the accepted contract, not a task SIGKILL fallback.
Focused 17 affected paging/native tests passed in 3.289 seconds, including a
blocked-output helper, exact reap/empty ownership registry, zero signals to a
refused controller, normal guardian STOP/CONT, controller-death recovery and
Ctrl-C/STOP-failure join. Log: `/tmp/livepatch-cleanup-fixtures.log`.

Final frozen source hashes before the requested aggregate check:

| File | SHA256 |
| --- | --- |
| `live_patches.py` | `382e1f62d833571e44b4f762ba17b25b1d926aed4661df0cb35814945e79d08e` |
| `tests/test_tasks.py` | `a3a9aac97c6b4492556dca61d4e1c527f92f3e42f8a418a4b89d90266ba38393` |
| `tests/test_manager.py` | `d9e1a6ab13791eed9f6f36211f3fe75c52f0716b9d961f710e7921fb7b89e952` |
| `live-patches.8.adoc` | `7ecfd165469f288b7560fe2a64c3b6fc08108c46ddc1f6adea3b383ae506ab2e` |
| `docs/os/livepatches/process.md` | `0bc0b562f02aa7a178aafc90bb733862e9f572efa34d876a2e10fdb7ab852361` |

Lead applied the user-facing writing skill to both changed documentation files
and CLI/help/diagnostics and accepted them unchanged, including the two later
identity-refusal strings. No prose edit changed the tested source inputs.

## R1/R2/R3 review correction batch

Reviewer0 found three Important issues on `1085b8ec`, no Blocking issue.
Lead authorized the complete narrow correction batch; architect0 reconciled
the implementation brief. No unrelated source or workflow changes.

- **R1:** translate the guardian's initial local admission failures before any
  STOP attempt into a strict `DEFERRED` terminal. This is an internal outcome
  enum extension, using the existing keys and `error` reason field, not a
  literally unchanged guardian protocol. It requires all three booleans false,
  a nonempty reason of at most 512 characters, and successful child exit. Only
  typed `AdmissionDeferred` while `attempted=false` can produce it. Existing
  `SKIPPED` validation stays unchanged. Global/protocol/nonzero-child and any
  attempted STOP/cleanup uncertainty remain hard failures. The same-executable
  fork has no independent mixed-version consumer; do not replace the executable
  while an invocation/guardian remains active. Public JSON and persisted receipts
  are unchanged. Existing parent audit/progress and syslog detail retain the
  local reason without child-side logging or a false resume/exit claim.
- **R2:** single-endpoint Linux `poll` replaces readiness through `select` for
  pidfds and guardian pipes. `POLLIN`/`POLLHUP` are read-ready; `POLLERR` or
  `POLLNVAL` takes precedence and refuses, never proving exit. Existing EOF,
  monotonic deadline and cancellation handling remain, with timeouts rounded
  upward to milliseconds. Standard CLI stdin fd 0 consent handling is unchanged.
- **R3:** preflight before consent preview reserves
  `baseline + max(4*N, 2*BLOCKER_LIMIT) + 32`, with 32 pending preview records
  requiring at most 64 retained descriptors. N=1 now reserves baseline+96;
  default N=64 remains baseline+288. No chosen batch shrink. Read-only blockers
  still changes no limits and reports partial collection/exit 2 on resource
  failure. Capacity prose and the readiness/deferred diagnostics passed the
  lead's writing inspection unchanged.

Focused affected batch: **22 tests passed in 3.479 seconds** in the repository
Nix environment; `/tmp/livepatch-review-fixes-focused.log`. Evidence includes
real forked child-only PermissionError/deadline deferral with a safe second TGID
receiving STOP/CONT, exact reason/no signals to the deferred first target,
malformed `DEFERRED` rejection, uncertain STOP remaining hard, actual pidfd and
both guardian pipes duplicated to fd >=2048, invalid-fd/EOF behavior, and an
owned low-soft-limit controller with N=1 collecting a complete 32-TGID preview
without EMFILE, batch shrink or descriptor leak. Existing paging and affected
ESRCH/CONT-failure/self-protection/fragmented-IPC cases are included.

Frozen correction hashes for the requested aggregate:

| File | SHA256 |
| --- | --- |
| `live_patches.py` | `fa59d8d66db7c9f1e088859a61e3ebdb9808df97a39d0e43e91c938088b982d4` |
| `tests/test_tasks.py` | `f4d104ffdae554cf591fdee67cbb4033111df88c9812230319e870e98410e673` |
| `live-patches.8.adoc` | `fd9dc017a78de0b2ecb716785fd8698f39bf5f5f4fdba338ef72224186807c89` |
| `docs/os/livepatches/process.md` | `95c36a467704c39f269036d1d67c9c053f2b180582a4422cf67809ac76713482` |

`test_manager.py` retains the earlier exact hash. The corrected range must
receive the agreed affected general/architecture/risk follow-up review after
commit and quick checks. Prior snapshot passes do not certify these corrections.

Corrected aggregate `7406999d-4c38-4e42-98b7-b245264c1120` **passed**, exit 0,
336.4 seconds, 37 derivations; command session 93747 and all owned work joined.
Exact check derivation:
`/nix/store/nim81bafnwai4swg65h8a7ip2qvhydbn-livepatch-stack-manager-unit.drv`.
The realized [unit builder log](review-fixes-unit-builder.log) was retrieved
read-only with `nix log` for that exact derivation, from the Nix daemon; retrieval
exited 0 and performed no realization or test rerun. This is the retained
builder log, not the parent Nix CLI transcript. The authoritative parent-runtime
receipt remains the exact operation, exit status, duration and joined command
session above. `review-fixes-unit-check.log` is absent and is not claimed as an
available artifact. The retrieved raw log is Git-ignored and untracked in this
session.
A read-only evaluation from the clean amended commit returned that exact
derivation, proving no check-input change from commit metadata. No extra
realization was launched. Required Overcommit pre-commit and commit-message hooks
passed without warnings/bypass. Fresh SSH fetch left `origin/staging` unchanged
at `a136df22632c164e0bcb225bfe20a900c4c41e3d`; no rebase/test reuse across a changed
baseline was needed.

Final complete history is one cohesive commit:
`a136df22632c164e0bcb225bfe20a900c4c41e3d..80aba336526586b640e8e3126081d92bde32d972`,
five modified files, 1,094 insertions and 307 deletions. The affected follow-up
content comparison is
`1085b8ec39d86ff4f47008a95860a5a859055e1f..80aba336526586b640e8e3126081d92bde32d972`,
four modified files, 214 insertions and 19 deletions. The old and amended heads
are successors of the same base; these are substantive review corrections,
not a patch-equivalent history-only refresh. All three corrections and caused
tests/docs are folded into the functional owner. No migration or pin/update
stream was added; no obsolete intermediate commits remain in the final series.
Lead received the committed exact head for the agreed affected
general/architecture/risk follow-up before publication evidence completion.
Reviewer0's follow-up on exact `80aba336` resolved all R1/R2/R3, with no Blocking,
Important or new Advisory finding; history, migrations, update streams,
documentation and compatibility were confirmed.

Published `80aba336526586b640e8e3126081d92bde32d972` over SSH with explicit
`--force-with-lease=refs/heads/2026-12-03-live-patch-freezer-analysis:1085b8ec39d86ff4f47008a95860a5a859055e1f`.
Fresh `git ls-remote --heads` verified the corrected feature head and unchanged
remote `staging` at the prepared base. No default branch was modified.

Read-only discovery after corrected publication found these attempt-1 push runs
on the exact corrected head; lead owns runtime observation:

| Workflow | Workflow ID | Run ID | Observed status |
| --- | --- | --- | --- |
| Livepatch docs | `418457005` | `47188044126` | `in_progress` |
| Livepatch qualification | `418457006` | `47188044376` | `pending` |
| CI | `162100852` | `47188044142` | `queued` |

The only obsolete `1085b8ec` run still queued was CI `47181078868`, attempt 1.
The authorized cancel request succeeded and a fresh exact-run API read confirmed
`status=completed`, `conclusion=cancelled`, old head/branch unchanged. Old docs
`47181078730` was already completed/success and qualification `47181078873` was
already completed/cancelled, so neither was touched. No corrected-head run was
cancelled, and no workflow was manually started or rerun.

## VM graph and CI execution scope

Dry graph `cb6cff41-056b-4ad9-9308-56005c4b789f` passed in 60.8 seconds on
`1085b8ec`, 54 derivations and 11 fetches. Its two
`linux-6.12.120-modules-shrunk` derivations
`iwmr9ivmfq9vs7wbiydjmvkphvvh0d4x` and `96kjnjy6dqng16b7q7yysj6dpjgf6s83`
invoke the existing module-closure copy/filter/depmod script, not a compiler.
The Linux output `/nix/store/sjqz3q45yx3nmr14nmpm7rxrpa2c2djh-linux-6.12.120`,
development output `/nix/store/lnv22g6ag2pvj5nmfrw45sic6kp6dfnm-linux-6.12.120-dev`
and aggregate `/nix/store/by9wcgnh3ziic35vbb9x37ppgr5f2kha-linux-6.12.120-modules`
were verified valid locally. No Linux compilation was planned. This is old-head
preparation only; bind final VM/cache evidence to the corrected reviewed source.
Corrected-head dry graph `bdadcb62-ece3-4714-a8c0-63f65735af81` subsequently passed
in 57 seconds, with 54 derivations, 11 small fetches and the exact same two
module-closure derivations. Lead accepted kernel/cache admission for `80aba336`;
no actual Linux compilation or VM execution is claimed by this dry result.

Implementer1 established that ordinary push CI `jobs.test` with `-t ci` includes
the exact `kernel/livepatch-set@production-manager-private-stack` case and all
four machines. Qualification/affected-regression coverage excludes it. Lead may
accept an actual named-case expected-success result from corrected-head ordinary
CI with exact source/input receipts, preserving logs/summary before cleanup,
instead of duplicating that VM locally. Aggregate green alone and old-head CI
do not establish this evidence. No workflow changes or VM execution by this
package occurred.

The supported coverage claim concerns finite or stabilizing populations. A
single huge/unsafe/churning TGID can fail its bounded local admission; permanently
unsafe groups and endless churn provide no convergence guarantee. The two-second
STOP observation remains a budget rather than a hard real-time pause guarantee.

## VM setup failure and short-path retry preparation

Monitor `1903d64f-bc4c-48af-a935-3cf8f66a1e99` failed with exit 1 after
138.94 seconds, before manager assertions. Original output remains in
[production-manager-vm.log](production-manager-vm.log); the failed state and
`test-runner.log` remain under
`production-manager-vm-state/os-test-kernel__livepatch-set__production-manager-private-stack-ca0167c9/`.
Its result is `unexpected_failure`, not product verification.

The first shell's `UNIXServer.new` rejected the 142-byte pathname
`production-manager-vm-state/socks/e4f4fae7b9b975e6-shell.sock` beneath the full
session path (143 bytes including NUL; Linux permits 108 including NUL).
The existing [workspace lesson](../../notes/vpsadmin/2026-11-03-native-runner-unix-socket-path-length.md)
describes this environment constraint. Frozen source and actual packaged files
match for `machine.rb`, `shell.rb`, `executor.rb` and `test_evaluator.rb`.
At `80aba336`, `osvm/lib/osvm/machine.rb:260` prepares shell sockets before
shared-directory setup, virtiofsd and QEMU spawn. Startup rollback and the
evaluator's `do_run` ensure path perform native cleanup. All four machine logs
record `kill NONE` and `destroy`; only `machine` reached `start` (0.0 seconds).
Shell logs contain only `SHELL: 0`; no console or virtiofs logs were created.

Read-only cleanup inspection at 2026-12-03 20:14:25 UTC found empty failed-run
`socks`, no matching kernel Unix sockets or test-lock holder, and no process
cwd/FD references to the failed state. No QEMU/test-runner process candidate
was present. Sixteen other virtiofsd candidates had no failed-state argv/cwd/FD
reference; they were untouched. The only failed-root cmdline match was the
inspection shell itself. No native guest cleanup was needed for this attempt;
no signal, deletion or lifecycle operation was performed.

Created fresh, empty, real `/tmp/lp80-t0zztjve` at 20:15:47 UTC for this task:
uid 1000, gid 100, mode 0700, no symlink. Existing supported `--state-dir` is
the sole retry adjustment. No environment changes: `VPSADMINOS_CONFIG` and
`TMPDIR` absent, `XDG_RUNTIME_DIR=/run/user/1000` unchanged.

| Machine | Socket hash | Shell bytes incl. NUL | Longest bytes incl. NUL |
| --- | --- | --- | --- |
| `machine` | `e4f4fae7b9b975e6` | 53 | 62 |
| `boot_on` | `9896ea9c6bdcc3b5` | 53 | 62 |
| `switch_on` | `3a2fd8a802616a79` | 53 | 62 |
| `switch_off` | `bcc6bb2865373e21` | 53 | 62 |

Each machine has one shell and no configured extra shared filesystems. The
longest actual socket is `/tmp/lp80-t0zztjve/socks/<hash>-fs-vmSharedDir.sock`:
61 pathname bytes, 62 including NUL, leaving 46 bytes within 108.
Hashes use the runner's length-prefixed SHA256 of test path and machine name.

Prepared argv (not launched by implementer0):

```sh
./test-runner.sh test --state-dir /tmp/lp80-t0zztjve kernel/livepatch-set@production-manager-private-stack
```

Cwd is the session's `vpsadminos` worktree. Clean source remains
`80aba336526586b640e8e3126081d92bde32d972`; `flake.lock` SHA256 is
`2bc3aa47496b8438b864e2efe3b3c8f3903a6722a7522782eb1c1d62a24ff0a6`.
The failed run realized exact configuration
`/nix/store/k3s19wjcyfagpgx2hq01pxwfwi6qfbm5-os-test-kernel-livepatch-production-manager-stack.json`,
SHA256 `d27f6382de96f52e223fd2ee0e8ece2181933ee200c85f8884291f5865df18b6`.
Dependency realization is now cached; actual VM assertion duration remains
unobserved. Retain the prior 15-minute reassessment and unexpected Linux-build
escalation. The first run's warning (32 GiB requested shared memory versus
25.5 GiB scheduler limit) remains visible; no resource knobs changed. Lead owns
the fresh monitored launch and utility owns run observation. Source, accepted
review and successful unit evidence are unchanged.

## Actual VM failure: private fixture schema correction

Retry `aa4e0b75-9dae-4ae3-8fc0-df4a818fdbf7` failed with exit 1 after
1270.4 seconds (native case 1215.31 seconds); all eight examples failed.
[production-manager-vm-retry.log](production-manager-vm-retry.log) and
`/tmp/lp80-t0zztjve/os-test-kernel__livepatch-set__production-manager-private-stack-ca0167c9/`
retain the result and logs. The first concrete refusal was `live-patches status
--json`: `invalid runtime configuration`. Later boot/switch release assertions
also failed; no VM acceptance is claimed.

The immutable wrapper
`/nix/store/l628106whd5rhlbj32ibrsjrx14xgknl-live-patches/bin/live-patches`
uses manager `/nix/store/d2jwk2ixsb9cnqm7kzqqkc9pp7kkhh6n-live_patches.py`
(SHA256 `fa59d8d66db7c9f1e088859a61e3ebdb9808df97a39d0e43e91c938088b982d4`)
and `/nix/store/jblq5rp1w06la6mkmfwq3qlc0ak3bpra-livepatch-manager.json`
(SHA256 `5d0b56db2df28c8b00dbce0c870dbbeb278d1002237f4ecba41f374aefb67d04`).
`load_config` requires exactly eleven runtime keys; this actual configuration
has those keys plus obsolete `bootedKernel` and `runningNotes`. The private VM
fixture supplied both; the Nix producer passes non-command runtime attributes
through. Production defaults and the synthetic unit fixture lack these extras.

Pure `load_config` calls, with no `Manager.run` or system command, reproduced
the exact refusal on canonical `a136df22`, `1085b8ec` and `80aba336` in 0.88s.
All three have identical loader AST SHA256
`56ce5a61bca496f3c3cb48387a2902dc236e7f78d0b36ac1e742ebe0dcf5533d`,
VM fixture blob `b309276536df62e7d6a6d214e8d7cdd790124af6`, and Nix producer
blob `c41cb59e123cfbec927300bd765e0e68a039c2d9`. Removing either extra alone
still refuses; removing both in memory accepts the complete configuration on
all three. This establishes pre-existing fixture mismatch; in-memory acceptance
is diagnosis, not a claim about a new generated output.

Postterminal cleanup at 20:42:11 UTC verified all four native logs record stop,
`qemu_exit STATUS: 0`, `kill NONE`, and destroy. Exact QEMU PIDs/start ticks were
`1456070/293121643`, `1493684/293154630`, `1531335/293185494`, and
`1558774/293208734`; all PIDs were absent. Four retained virtiofs PID files name
absent PIDs `1455778`, `1493582`, `1531216`, `1558701`. No run-root Unix socket,
test-lock holder, noninspection process argv, or FD/cwd reference remained.
No native cleanup command, signal, deletion or lifecycle action was needed.

Lead and architect accepted only the two-field deletion, preserving top-level
kernel image/notes diagnostics, the strict validator and all eight persistent VM
assertions. Separate commit `ec5830c571250a1d303a0e68c24bc253208539f1` changes
one file by two deletions; fixture SHA256 is
`d1dd43b951d01cd538d2dbb202a558acb1e22cde3ab4604f32f3cf735c76f048`.
Nix parsing, nixfmt, diff checks and declared Nixfmt/KernelEntryCorrectness and
commit-message hooks pass. All five accepted feature-file hashes are unchanged.
Clean committed-source evaluation returns the exact successful unit derivation
`/nix/store/nim81bafnwai4swg65h8a7ip2qvhydbn-livepatch-stack-manager-unit.drv`;
no unit rerun is needed. Actual generated JSON acceptance and narrow fixture
review remain prerequisites to final-head VM execution. No new validator test
subsystem or weakened admission was introduced.

JSON-only realization `48ce101f-c059-42cf-8cfe-462d31cf477b` passed exit 0 in
106 seconds on frozen `ec5830c5`, default configuration and no
`VPSADMINOS_CONFIG`. Log: [fixture-config-realization.log](fixture-config-realization.log).
Exact derivation:
`/nix/store/j6r998mzrfy0pshnfmm3hjfzmws98zdx-os-test-kernel-livepatch-production-manager-stack.json.drv`.
Actual output:
`/nix/store/hlzld8fag5zv16gq5fjv9j2bs5z4x67b-os-test-kernel-livepatch-production-manager-stack.json`,
SHA256 `fa18601ec508b0b40425759aafd9b5993e014f48656372a3ed58f8de678302bc`.
No VM was launched by this realization.

Pure validation of this actual output passed in 0.085 seconds. It followed all
four machine toplevels and every embedded switch target, resolved each actual
`sw/bin/live-patches` wrapper, then called that packaged script's `load_config`
on the wrapper's immutable JSON. No hand-edited copy, `Manager.run`, manager
command, guest action or host mutation was used. Six unique systems resolve to
two wrappers/configurations; both use unchanged manager
`/nix/store/d2jwk2ixsb9cnqm7kzqqkc9pp7kkhh6n-live_patches.py`, SHA256
`fa59d8d66db7c9f1e088859a61e3ebdb9808df97a39d0e43e91c938088b982d4`, with
`/nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/bin/python3`.

| Actual wrapper/configuration | SHA256 | Result |
| --- | --- | --- |
| `/nix/store/67fr24c7dpn597aa1rfim6a9q6ig4d6d-live-patches/bin/live-patches` | `a11e22d82fd9ec51cbe04a7c7714a9d2daa36495d2804546876f3c3e72f314d5` | Three-batch wrapper |
| `/nix/store/pbwwp72vyclljj67x101bmfg3yml7w7n-livepatch-manager.json` | `1e0da7241f0b3a81e31fd3c1a051829a858e9406e62f5a33f068573407d3311b` | Pure validation passes |
| `/nix/store/lxwx30b5y640byqn3wr8zrb9pf153s56-live-patches/bin/live-patches` | `6db4082d8d8eec2038a932e8a71ef6fcd41fc88644eefea5c80086c89d762a12` | Root-only rollback wrapper |
| `/nix/store/b592nf0gxwgmiwc105v4w39mhz8q19c3-livepatch-manager.json` | `ca67e519e8e40f9a898fa5c5dcce918406a29b84463724079a510c6d0868a020` | Pure validation passes |

Both runtime keysets are exactly `appliedDir`, `bootedModulesTree`,
`livepatchRoot`, `lockFile`, `modulesRoot`, `pollAttempts`, `pollInterval`,
`procRoot`, `receiptUid`, `storeRoot`, `sysModuleRoot`, with no extras or missing
keys. Reachable systems in this actual helper-produced JSON:

| System | Use | Configuration |
| --- | --- | --- |
| `/nix/store/cbzbbdpm7ylrjsq8p96xwx7nw16g32jb-vpsadminos-system-vpsadminos-26.05pre-git` | `machine`, `switch_off`, `switch_on` | Three batches |
| `/nix/store/fws6j21dhmdb5cjkijzan6f5sipmwlz8-vpsadminos-system-vpsadminos-26.05pre-git` | `boot_on` | Three batches |
| `/nix/store/9hz8j3k9ag907xaqljqs74ldk2sycp75-vpsadminos-system-vpsadminos-26.05pre-git` | Root-only rollback switch | One batch |
| `/nix/store/837xhvcn8bspjcrbsp2qbxkr6wn8anr5-vpsadminos-system-vpsadminos-26.05pre-git` | Return to full stack | Three batches |
| `/nix/store/jpm0qjp2a6nwz9v13020vssrgbnda554-vpsadminos-system-vpsadminos-26.05pre-git` | Diagnostic-only switch | Three batches |
| `/nix/store/vhrqgnz56jfwvgpzbj3p4x86j8mpf897-vpsadminos-system-vpsadminos-26.05pre-git` | Opted-in live switch | Three batches |

This establishes the generated schema correction only. Narrow review range is
`80aba336526586b640e8e3126081d92bde32d972..ec5830c571250a1d303a0e68c24bc253208539f1`;
the complete series above `a136df22632c164e0bcb225bfe20a900c4c41e3d` contains
the unchanged functional feature and this separate prerequisite fixture fix.
No migrations, dependency/pin streams, obsolete fixups or assertion changes.
No product prose changed. Final-head VM behavior remains unverified; narrow
review and the required VM are still pending. Publication has not occurred.

Final VM preparation (not launched): fresh real empty `/tmp/lp583-a_qp_dzw`,
created at 20:57:57 UTC, uid 1000/gid 100/mode 0700, owned by this task.
All four actual machine shell paths are 54 bytes including NUL; longest
`fs-vmSharedDir` paths are 63 including NUL, leaving 45 bytes within 108.
Prepared argv is `./test-runner.sh test --state-dir /tmp/lp583-a_qp_dzw kernel/livepatch-set@production-manager-private-stack`
from this session's frozen `ec5830c5` worktree, default configuration with no
`VPSADMINOS_CONFIG` or environment adjustment. Previous failed states remain
untouched. Lead will launch only after accepted narrow fixture review.

## Fresh integration baseline checkpoint

Narrow review accepted exact `ec5830c5`, with no findings. Publication
preparation then fetched SSH origin and found staging advanced from `a136df22`
to `fa897cdcff9928601b1ecc242c9f0f1b207bc663`. Four upstream commits include
the same two-field fixture fix plus an actual generated-config guard, changes
to synthetic unit assertions, and other livepatch/networking changes. Our
separate fixture commit is now redundant upstream. Source remains frozen and
no rebase or publication has occurred pending lead's baseline reconciliation
decision; remote feature still names `80aba336`. Earlier unit/review/VM evidence
retains its stated old-base scope and does not certify a refreshed head.

Prepared own detached integration target, without a claim or merge, at
`worktrees/2026-12-03-live-patch-freezer-analysis/vpsadminos-integration`,
fresh base/HEAD `fa897cdcff9928601b1ecc242c9f0f1b207bc663`, clean. Shared
declared Git hooks are installed; `.overcommit.yml` hash matches the trusted
feature configuration. Target `nix develop --command overcommit --sign` passed
exit 0 after initial local gem setup; final target remains clean and detached.
Lead alone owns any later claim, final freshness check,
fast-forward merge, staging push, remote proof and claim release. No foreign
worktree or local staging branch was changed or pruned.

## Isolated patch-equivalent refresh preparation

Lead released independent preparation in a new worktree while the `ec5830c5`
VM retains its original checkout. Own path is
`worktrees/2026-12-03-live-patch-freezer-analysis/vpsadminos-refresh`, branch
`2026-12-03-live-patch-freezer-analysis-refresh`. Its separate index is in
`repos/vpsadminos.git/worktrees/vpsadminos-refresh/`; original index remains in
`worktrees/vpsadminos6/` with SHA256
`7ccb1bb35dba5c0af1b79109c81f711cd99d1063a0361f2b835bdb8bee21ac77`.
Original branch/HEAD still names `ec5830c571250a1d303a0e68c24bc253208539f1`.
No operation used that checkout as cwd or changed its files, index or ref.

Replayed only `a136df22..80aba336` onto
`fa897cdcff9928601b1ecc242c9f0f1b207bc663`, with `rebase.updateRefs=false`
and `--no-autostash`; no conflict. New committed head is
`2a334b3bd348224c004ba7feae2dfc7163777930`, one functional commit.
`git range-diff` reports `80aba336 = 2a334b3b`. The four code/test/man blobs
remain byte-identical; process documentation retains both the original feature
change and the nonoverlapping upstream registry contract. The redundant
fixture commit was never included in the replay; upstream supplies its fix.
No migrations, dependency/pin streams, obsolete fixups or new product prose.

The new worktree's post-checkout initially refused its unrecorded hook trust;
effects were inspected and `nix develop --command overcommit --sign` resolved
it against the unchanged declared configuration. No bypass. Replayed source
is clean and `git diff --check` passes. A manual `overcommit --run` expanded
to all tracked files, broader than needed for a mechanical refresh, but
completed exit 0 with KernelEntryCorrectness, Nixfmt and RuboCop passing.
No effective cancellation or failed hook is claimed, and no rerun is needed.

Committed immutable source snapshot:
`/nix/store/smq05m71d44k3yl358bg5vw87yyy39dv-source`.
New evaluations explicitly match `TEST_RUNNER_SOURCE_INFO.sourcePath` to that
snapshot, revision `2a334b3bd348224c004ba7feae2dfc7163777930`, short revision
`2a334b3`, dirty false. Existing `os/lib/source-version.nix` consumes this
identity. These receipts are separate from the old helper and running VM.
Read-only combined unit/guard/testJson identity evaluation is pending; no
realization, publication, original branch update or integration claim occurred.

One lead-requested VM phase snapshot at 21:19:24 UTC showed examples 1–6
succeeded and example 7 booting, last positive example progress at 21:16:18.
No terminal result or concrete failure was present. Actual old-base VM JSON
was `/nix/store/8yg652v6sjlc7ckz3qalllj7f3515w5w-os-test-kernel-livepatch-production-manager-stack.json`,
derivation `17ic0n555plc9vd9yzhfc74kicnaxx7q`; it is not the earlier helper
JSON and does not prove a refreshed graph. Utility observation remains owned
by the original operation; no second watcher or repeated VM polling.

## Final frozen target-check and publication packet

Retained reviewer0 accepted `fa897cdc..2a334b3b` general, architecture and risk
refresh with no findings. The complete feature series has one commit;
`a136df22..80aba336` and `fa897cdc..2a334b3b` have equal range-diff patches.
Four code/test/man blobs are identical; the process page also preserves the
nonoverlapping upstream registry prose. No new product prose or writing pass
was needed. No migrations, dependency/pin streams or production interface
changes were added by the refresh. User approved vpsAdminOS/staging integration
after targeted verification and waived the full CI wait; lead owns that driver.

Fresh immutable-source/sourceInfo Nix evaluation passed and emitted the same
successful unit derivation `nim81bafnwai4swg65h8a7ip2qvhydbn-livepatch-stack-manager-unit.drv`.
The changed upstream Nix assertions were freshly evaluated; runtime test inputs
were not presumed equal. Full recursive JSON derivation/input identity is
retained in [refresh-unit-derivations.log](refresh-unit-derivations.log): schema
4, 2,470 derivations, 36 direct derivation inputs and six direct source inputs,
9,693,279 bytes, SHA256
`9b3fe5b528b00239f7de801295d39790e3896e4ee5747d887f887fe41a80c52a`.
Existing exact-unit success/builder receipts above are reused; no aggregate
unit rerun occurred.

Target-only [dry graph](refresh-target-dry-run.log) passed: 32 generated
configuration/system/squashfs derivations and three small fetches (280.7 KiB),
no Linux compilation. Only these immutable targets were then realized once:

- Guard: `/nix/store/ciz0g8aq7plabjn4p21jjibn3i4961v7-livepatch-stack-manager-config.drv`,
  output `/nix/store/6fkcq9y9iv4jxmz18yfaki2hk47hwl25-livepatch-stack-manager-config`.
- JSON: `/nix/store/haxcf6lvg6mgzyhi3393qb9jqx6vg7kl-os-test-kernel-livepatch-production-manager-stack.json.drv`,
  output `/nix/store/2xm7nghp4qjlsfk98jlhv4bl7zqyhw3f-os-test-kernel-livepatch-production-manager-stack.json`,
  SHA256 `91009bc6fcb1a52a52f61c89b3c1ed5f2bde79b9698e08f10e39950d836c0514`.

Exact command: `bash -c 'time -p nix-store --realise /nix/store/ciz0g8aq7plabjn4p21jjibn3i4961v7-livepatch-stack-manager-config.drv /nix/store/haxcf6lvg6mgzyhi3393qb9jqx6vg7kl-os-test-kernel-livepatch-production-manager-stack.json.drv'`,
cwd the refresh worktree, complete stdout/stderr/time in
[refresh-guard-json-realization.log](refresh-guard-json-realization.log).
Exit 0, real 54.99 seconds, tool 75979 joined. Guard: three tests passed in
0.017 seconds. Existing single watcher capacity was occupied; authorized
active-parent bounded observation was used, without a second watcher.

Actual generated configuration validation passed for four machines and all
embedded switch targets: six distinct systems, two immutable wrappers/configs,
unchanged packaged script, exact eleven-key runtime schema and all eight VM
examples. The wrapper/script/config paths and hashes are identical to the
earlier actual-wrapper table; this was verified by actual reads and pure
`load_config` calls, not inferred. New system paths were:

| System | Use |
| --- | --- |
| `/nix/store/yflzn8j7fg20lgz68ddk3xkgq96lrjas-vpsadminos-system-vpsadminos-26.05.git.2a334b3` | `machine`, `switch_off`, `switch_on` |
| `/nix/store/f7dvby1hj1c7gak4wr8nrs2ww6yg8nq8-vpsadminos-system-vpsadminos-26.05.git.2a334b3` | `boot_on` |
| `/nix/store/bjn2pqcr4bwbin2zkgbq483mp1pqzfhi-vpsadminos-system-vpsadminos-26.05pre-git` | Root-only rollback |
| `/nix/store/g5pi63hz5z29k8g4v4d4cpb9n21b1kzm-vpsadminos-system-vpsadminos-26.05pre-git` | Return to full stack |
| `/nix/store/zbcbpkvvbs3gi0p0y8221fyhaq5kfkmy-vpsadminos-system-vpsadminos-26.05pre-git` | Diagnostic-only switch |
| `/nix/store/88rr1yy2xvr2ifsygbpzsg0k0whv175a-vpsadminos-system-vpsadminos-26.05pre-git` | Opted-in live switch |

Retention limit: the unrooted prepared JSON, guard output and source snapshot
were no longer locally present at final freshness inspection. Their successful
realization/actual validation receipts remain; they are not claimed currently
available. Existing TestRunner will regenerate and root the case through its
ordinary build. Exact Linux 6.12.120 out/dev/modules paths listed above remain
present, as does old actual JSON `8yg652v6...`; no kernel input changed. No test
was rerun to repair a missing log or artifact.

Original successful `ec5830c5` VM stdout was recovered verbatim from native
transcript event 214, exit response 215, session 60097:
[original-ec583-vm-stdout.log](original-ec583-vm-stdout.log), 3,809 bytes,
SHA256 `9ba203c491a923731a493023da88c533fa6c0c8c14062b688b584709ece37b84`.
[Exact receipt](original-ec583-vm-receipt.log) retains event/call provenance:
exit 0, start 21:02:48.428 UTC, end 21:26:43.526 UTC, 1435.097068757 seconds
overall, named case 1419.82 seconds, all eight examples and one test successful.
This verifies the old base, not the refreshed guest/network closure.

The utility incorrectly launched the same argv again to capture a log (session
49659), overwriting native state. That duplicate is not an authorized check or
a feature failure. Its exact native timestamps are 21:26:48.409–21:45:41.715
UTC, exit 1, duration 1133.304653666 seconds; a contradictory utility duration
is not used. Explicit lead authority allowed one pidfd SIGINT to verified root
`2089681/293520448` at 21:43:22.654, then separately one to exact evaluator
`2091239/293521875` at 21:45:30.574 after revalidating its parent/root identity.
Receipts: [root](duplicate-sigint-receipt.log),
[evaluator and native terminal](duplicate-evaluator-sigint-receipt.log).
No group signal, manual guest command/signal, SIGKILL or rerun was performed.

Independent cleanup at 21:48:24 UTC proved root, evaluator and command shell
absent; all four exact QEMU identities absent (`2100015/293529163`,
`2156811/293563571`, `2205993/293598821`, `2250583/293624155`). Each native
machine log records TERM, QEMU exit 0 and destroy, without KILL escalation.
Virtiofs PIDs `2099921`, `2156701`, `2205872`, `2250434` were absent. No run-root
process argv/FD/cwd references, Unix socket or kernel test-lock holder remained.
No cleanup or session lifecycle action beyond the two explicit SIGINTs was used.
The runtime operation is incomplete because of the duplicate; original pass
and refreshed check results remain distinct.

After quiescence, fresh SSH fetch/remote checks still matched staging `fa897cdc`
and feature `80aba336`. Preserved dated local `ec5830c5` backup and refresh ref;
updated only the clean own original checkout/ref via detach and compare-and-swap,
then switched back. Hooks stayed enabled. Published exact `2a334b3b` with an
explicit lease expecting remote `80aba336`; fresh SSH equality proves feature
`2a334b3b` and unchanged staging `fa897cdc`. Registered comparison capture passed
for that exact range. Only superseded queued CI run `47188044142` (head `80aba336`)
was canceled and confirmed completed/cancelled; completed old runs and current
head CI were untouched. No CI wait, default push, repository claim or merge.

Lead-owned final VM is prepared, not launched by implementer0:

```sh
./test-runner.sh test --state-dir /tmp/lp2a-rhcv0w7f kernel/livepatch-set@production-manager-private-stack
```

Cwd is the registered original `vpsadminos` worktree, now clean on `2a334b3b`.
Fresh `/tmp/lp2a-rhcv0w7f` is real, empty, uid 1000/gid 100/mode 0700. All four
shell paths are 53 bytes including NUL, longest virtiofs paths 62 including NUL
(46-byte margin). Default configuration; `VPSADMINOS_CONFIG`/`TMPDIR` absent,
`XDG_RUNTIME_DIR=/run/user/1000` unchanged. Preserve complete output on the first
and only invocation; recover missing capture from its transcript, never by rerun.
Final-head same-case VM and lead-owned integration remain; source is frozen.

## Reconciliation onto staging 473c7383

User explicitly requested another rebase/reconciliation after staging moved.
SSH fetch found `473c7383108d3218a68dc86f0953eee1848359e1`, four commits after
`fa897cdc`; neither `2a334` ancestry nor an equivalent feature patch was already
upstream. The 50 changed paths concern qualification contexts/helpers/validators,
workload handling and twelve process-documentation lines. Lock, runner, private
`manager.nix`, manager-unit sources and four feature code/test/man files are
unchanged. The private managerFixture dispatch remains before the changed else
branch. Its imports bypass changed generic livepatch configuration/workload;
the new provenance prose is separate from the assistance contract.

Created dated local backup
`2026-12-03-live-patch-freezer-analysis-refresh-pre-rebase-2a334-20261203`.
Only the separate refresh worktree/ref replayed the feature, with
`rebase.updateRefs=false` and `--no-autostash`; no conflict or manual edit.
New head `0b63ba353659632a98efa9b8e1e6722cd8718c81` has one functional commit;
`git range-diff fa897..2a334 473c..0b63` reports equality. Scoped normal hooks
`nix develop --command overcommit --diff 473c7383108d3218a68dc86f0953eee1848359e1`
passed, including required KernelEntryCorrectness. Retained reviewer0's short
general/history/docs/input-applicability review found no issues. No migrations,
pin streams, extra fixes, prose changes or new test framework were introduced.
During isolated replay the registered original checkout/main ref stayed at
`2a334`; final binding and publication are recorded below.

Actual passed `2a334` case is rooted JSON
`/nix/store/wakvv9wdqvi8np6wv4h5y61drj76jk8a-os-test-kernel-livepatch-production-manager-stack.json`,
derivation `n16n01rir015v0dlmq100k6yvp632mb6` (not helper `2xm7`/`haxcf`).
Verbatim JSON: [passed-2a-actual-vm-json.log](passed-2a-actual-vm-json.log),
16,585 bytes, SHA256 `8d9e4b70da1821699cc88c77e96122c5e993a13914d9b8366998e1a0e05203c2`.
Complete recursive graph: [passed-2a-actual-vm-graph.log](passed-2a-actual-vm-graph.log),
3,352 nodes, 11,989,444 bytes, SHA256
`6c64f6cf692b1a2c49c5620d39c4444d71406c9d82f52a1e6e2262e9e2d1391f`.
Six actual boot/switch roles, wrapper/config/script/kernel identities are in
[passed-2a-actual-roles.log](passed-2a-actual-roles.log). Actual test script SHA256
is `ff73b1f0f3a0922e49ef9beadd9e13800d6282c097c417872e507a053c7ef73c`.
Primary security metadata records full `2a334` revision and `revisionDirty=true`,
nixpkgs `8c5f4a7eea85fbc561588082cbc4da65305f3cda`; nested switches retain their
distinct pre-git/null metadata. No reason for the old dirty marker is inferred.

One postterminal [native cleanup snapshot](passed-2a-native-cleanup.log) at
22:32:31 UTC confirms `expected_success`, four normal stop/exit-0/kill-NONE/destroy
sequences, absent exact QEMU identities and absent virtiofs PIDs, and no process
argv/FD/cwd references, Unix socket or kernel lock holder. No signal or rerun.
Original command 96272 and its first/only complete output remain lead-owned in
[final-refreshed-production-manager-vm.log](final-refreshed-production-manager-vm.log).

Current source identity was measured through the existing RepositorySource
factory: immutable `/nix/store/vp6w3p6klr6f5mw71c2pd7wpmgp3cr5v-source`, revision
`0b63ba353659632a98efa9b8e1e6722cd8718c81`, short `0b63ba3`, dirty true.
The marker is preserved rather than replaced with a clean guess. Actual/new host
runner package derivation is identically
`0a36kqr3k48km8lzfpl6gf34dmpbh7wj-test-runner.drv`, actual output
`2vjrbssi38zl2i4bxd082l17llg0y49q-test-runner`; packaged CLI/RepositorySource
bytes also match. No historical qualification environment is reconstructed.

The frozen read-only [two-context evaluation command](473c-selected-input-eval-command.log)
is 2,207 bytes, SHA256 `5ae9528a9b7487594cccaf8b431282bad4ca530e44c17f6962597d63cf67dbc4`.
It evaluates new source with old `2a334` sourceInfo as diagnostic only, then
true current `0b63` sourceInfo, preserving dirty=true and asserting the immutable
source path. It selects only existing unit/guard/case derivations; no realization
or runtime test. Lead ran the batch once as session `35568`, 22:51:19–22:53:50 UTC,
exit 0; both objects and warnings are retained in
[473c-selected-input-eval-output.log](473c-selected-input-eval-output.log).
The diagnostic old-sourceInfo projection exactly reproduces actual root `n16`.
True current-sourceInfo evaluation emits unit `nim81bafnwai4swg65h8a7ip2qvhydbn`
and guard `ciz0g8aq7plabjn4p21jjibn3i4961v7`, identically matching their actual
passing derivations. True current JSON derivation is
`wb53f4yly4fgwi9bvqmszv8jiyah641a`, output
`wi6vfwzka3yzffjws8cmja6ky7hnf1mk` (same case-name suffix).

[473c-selected-correspondence.log](473c-selected-correspondence.log) exhausts the
19 changed derivation pairs, retaining only 38 direct nodes instead of duplicating
the recursive graph. Every node equals its counterpart after the enumerated exact
drv/output-reference mappings and two literal revision/version substitutions.
Literal changes are the system label/os-version, os-release BUILD_ID,
security-evidence revision/version, version-command diagnostic output and boot
version banner. Both dirty markers stay true; all other security metadata is
unchanged. Version-command source and its hex-validity predicate are unchanged,
and both revisions satisfy it. References propagate through the version alias,
system path, cron PATH, etc links, activation/stage2, closure info and squashfs.
No manager/config/action predicate changes. All eight assertion bodies and every
other outer JSON field are exact; four nested pre-git systems and their distinct
metadata are exact. No test consumes the changed version/security diagnostics;
the banner does not match the unchanged kernel-fault expression. There is no
unexplained selected-input difference. Lead accepted this proof after reading
the receipt, with architect confirmation; no new realization, VM or review.

Own detached integration target was prepared outside any claim at `473c7383`;
it was clean, config hash remained `94ef6446...`, Ruby 3.4.12 was available and
stored configuration/custom Nixfmt trust verified. No signing or broad lint.
Lead alone retains final integration authority.

Final publication: fresh SSH fetch still showed staging `473c7383` and feature
`2a334b3b`. Preserved old feature at
`2026-12-03-live-patch-freezer-analysis-pre-473c-2a334-20261203T230345Z`.
Detached only the clean own original checkout, compare-and-swapped its branch
from exact `2a334` to `0b63`, then switched back; normal installed hooks remained
enabled in the repository Nix environment. No reset, clean, stash or foreign
worktree change. Exact lease expecting public `2a334` published `0b63`; fresh
SSH proof confirmed feature `0b63ba353659632a98efa9b8e1e6722cd8718c81` and staging
`473c7383108d3218a68dc86f0953eee1848359e1`. Registered comparison captured that
exact range. Refresh ref stays at `0b63`. Only obsolete queued old-head CI run
`47211372784` received cancellation and was confirmed completed/cancelled at
exact old head `2a334`; completed old runs and current-head CI were untouched.
No full CI wait, claim, default push or merge by implementer0.

Lead completed integration under repository claim
`2e57494b-909a-48f8-bf3d-8edd10deb98f`, acquired at 23:06:54 UTC. After fresh
SSH checks of target `473c` and feature `0b63` and the clean detached target,
normal `nix develop` / `git merge --ff-only` completed in session `84633`, exit 0,
without hook errors. Non-force SSH push `HEAD:refs/heads/staging` completed in
session `50606`, exit 0. Fresh remote proof in session `14512`, exit 0, confirmed
both feature and staging at `0b63ba353659632a98efa9b8e1e6722cd8718c81`; target
HEAD is the same and clean. Claim release completed at 23:09:26 UTC, revision 2,
and authoritative status confirmed released at 23:09:39 UTC. All lead commands
are terminal/joined. The eight-example VM execution remains actual `2a334`;
final `0b63` reuses it through the accepted 19-pair selected-input proof above.
Branches, worktrees and evidence are retained; the session remains open.

Capture logs from the first launch. Never rerun a command to obtain logging;
recover an existing transcript when capture is missing.
