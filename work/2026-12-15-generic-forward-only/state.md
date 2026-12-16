---
lifecycle: active
---

# confctl forward-only Git inputs

## Consumer pin refresh

- [x] Confirm confctl master at `404450cc62dbdf13a6ab99de7e9d7f4ba15332ad`.
- [x] Identify the two fleet locks and five workflow pins.
- [ ] Update and verify each consumer's exact pin.
- [ ] Publish and verify the consumer branches.

The workspace adapter resolves confctl from the fleet configuration input.
The bot's repository list identifies subscriptions and carries no confctl
version. The previous confctl and netboot deliverables are complete.

## Upstream confctl delivery

Generic Git transport support is implemented, reviewed, verified locally and
published at `03c69d9437c9a1774fca9a4ae7fd54a03d82d7f4`. RSpec and RuboCop
passed on GitHub. Confctl's `master` was fast-forwarded to the reviewed
feature head after confirming the netboot failures predate it. The
separate netboot fix was independently reviewed and passed all eight
local examples. Remote `master` and the netboot feature branch are at
`404450cc62dbdf13a6ab99de7e9d7f4ba15332ad`. All default-branch CI checks passed,
including all eight carrier netboot examples.

- [x] Read the feature request and confirm the failing guard in confctl.
- [x] Record the implementation sequence and verification plan.
- [x] Implement the first patch and run focused checks.
- [x] Complete independent review and resolve its findings.
- [x] Complete full-suite and public GitLab verification.
- [x] Publish and verify the feature branch.
- [x] Implement the standard transport extension and pass focused checks.
- [x] Complete review, broader verification and publication of the transport extension.
- [x] GitHub RSpec and RuboCop on the final head.
- [x] Confirm the netboot failure predates the feature and record merge approval.
- [x] Fast-forward confctl `master` and verify the exact remote head.
- [x] Observe the Git transport head's existing integration run.
- [x] Diagnose, fix, review and verify the separate carrier netboot failure.
- [x] Fast-forward confctl `master` to the verified netboot fix and prove the remote head.
- [x] Observe the final merged head's default-branch integration run.

The affected repository is `vpsfreecz/confctl`. Read-only source inspection
used upstream `master` at `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`, verified
with `git ls-remote --symref`. The workspace's bare clone has an older local
`master`; its `origin/master` tracked the inspected upstream head. Nix 2.35.6
fetcher source provided the reference Git, native forge and tarball conventions.
The existing `docs/flake-inputs.md` is the proposed documentation
home for the implemented behavior.

| Package | Owner | Status | Evidence |
| --- | --- | --- | --- |
| First HTTPS Git patch and regression specs | `implementer0` | Accepted | `fdf33467c9239bedf1a1b6ead1f05a4c245d5d55` in `worktrees/2026-12-15-generic-forward-only/confctl` |
| User-facing guide and review coordination | Lead | HTTPS review disposition complete | `docs/flake-inputs.md`, [review packet](review-packet.md) |
| Generic Git transport extension | `implementer0` | Accepted, verified and published | `03c69d9437c9a1774fca9a4ae7fd54a03d82d7f4` |

The transport package covers HTTP, HTTPS, SSH, Git, FTP, FTPS and absolute
file URLs. Nix 2.35.6 can record an explicit local URL as `file:/absolute/path`.
The guard and changelog normalize that form to the same `file:///...` URL
before invoking Git. The original form remains significant in lock identity.

The retained Sol/xhigh reviewer completed all four lanes on the full
`a5f0d8aa..770dbf3` branch history. There were no Blocking or Important
findings or migration, history or pin-stream concerns. The advisory on
documenting the accepted SSH username and URL path subset, SHA-1 IDs and raw
URL identity was accepted. The unpublished second commit was amended with
only that guide clarification. The lead checked the exact diff and all
commit hooks passed. The published HTTPS commit is unchanged.

Verification operation `ba04e0a7-6dca-40cb-91d9-85b05c94d3cf` passed on the
published head. The packaged suite ran 315 examples with zero failures.
Nix 2.35.6 generated a real SSH Git lock and the installed CLI advanced
the public fixture from `d8ab7d4c` to `a5f0d8aa` without modifying its
index or HEAD. Strict forward comparison passed and the reversed pair
returned exit 3. The full suite includes the Nix-generated local file
fixture. The HTTP, Git, FTP and FTPS locator coverage does not include
live network transfers.

The final head was confirmed with the published feature ref. GitHub's
runtime monitors registered the following exact attempts.

| Workflow | Attempt | Result | Operation |
| --- | --- | --- | --- |
| [RSpec](https://github.com/vpsfreecz/confctl/actions/runs/49639302077/attempts/1) | 1 | Passed | `6052ec7a-0125-4db4-bf12-5156ed3f0ac4` |
| [RuboCop](https://github.com/vpsfreecz/confctl/actions/runs/49639302091/attempts/1) | 1 | Passed | `77257f66-37b4-4db6-8cad-e6d5764eaf36` |
| [Tests on feature branch](https://github.com/vpsfreecz/confctl/actions/runs/49639302055/attempts/1) | 1 | Canceled while queued as a duplicate | `9449e840-b382-4390-9db6-b461c9509268` |
| [Tests on master](https://github.com/vpsfreecz/confctl/actions/runs/49660294247/attempts/1) | 1 | Failed in the same three pre-fix `carrier/netboot` examples | `6cc95e54-4746-4169-bdde-0a0cde94d788` |

Final-head Nix outputs were
`/nix/store/bscbh94wray8laimqk2j2v6a5fdg3x56-confctl-rspec-03c69d9`
from `/nix/store/3y01ki762kq4hxv9g73zyxarmbky794a-confctl-rspec-03c69d9.drv`
and `/nix/store/ips77f8q54kapspgn56n4l1n3g10xr7k-confctl`
from `/nix/store/gs5q64zzggm7djsz36s7cjn98qs78gcy-confctl.drv`.
The verification utility joined the command. Its disposable checkout, mirror
cache and two build roots were removed.

The retained architect's assignment timed out during planning and when
dispatching the transport extension. The lead completed the plan and used a
bounded direct brief for the locator validation change. Both implementation
packages went to the retained implementer without changing the team.
Worktree registration succeeded before the post-checkout hook requested a fresh
Overcommit signature. The project already documents that recovery in
[the worktree signature note](../../notes/confctl/2026-08-04-overcommit-worktree-signature.md).

The first patch preserves GitHub resolution and its mirror cache key and
adds generic HTTPS Git lock entries through the same ancestry checker. The
plan keeps broader transport, native forge and verified archive coverage in
independently deliverable follow-ups. Actual Nix output and cache reuse remain
acceptance checks for the implementation.

The locked generic Git URL also takes precedence over conflicting original
GitHub attributes when resolving changelog URLs. The change keeps guarded
changelog history on the same repository used for ancestry evidence.

The focused Nix-shell RSpec batch passed 194 examples and the final follow-up
batch passed 88. RuboCop passed for 110 files. Nixfmt, RuboCop and commit message
hooks passed during the feature commit. The offline Git fixture exercised
ancestry and changelog mirror reuse, behind-only skip and fatal missing-commit
checkout preservation. The retained reviewer has started the independent
review of the complete branch. Real Nix lock generation for the public GitLab
case and the full suite remain pending.

Independent review of `d1be59033020efbe823531d6bac5b7a7fba1bbee` completed
with no Blocking findings. The reviewer was `reviewer0`, GPT-6.2 Sol at xhigh,
covering general, architecture, scope, and risk/compatibility. High risk
reflects the lock-supplied network URL and publication gate. History had one
commit, no superseded approach, no migrations, and no repeated update streams.

- Important, fixed in `fdf33467c9239bedf1a1b6ead1f05a4c245d5d55`. Guarded
  Nix generation now refuses both reviewed stale-ref warnings. A status-0
  warning refuses an unchanged candidate and also prevents prior accepted
  temporary work from being installed. The lead checked the exact remediation
  diff and accepted it under the narrow-fix rule. The owner reported 67 focused
  examples passing, clean RuboCop for 110 files, and passing commit hooks.
- Advisory. Locked Git URL precedence also corrects the displayed URL and
  changelog location for conflicting original GitHub and locked Git fields
  outside the guard. Accept this result so all history consumers use the
  concrete locked repository. Lock selection and the CLI output schema are
  unchanged. The spec covers the original-only GitHub fallback.

Verification operation `674c20fc-6f7a-4b46-9e03-54e1797786fb` owns the full
packaged RSpec check and a public GitLab smoke test at
`fdf33467c9239bedf1a1b6ead1f05a4c245d5d55`. It completed successfully.
`nix build .#checks.x86_64-linux.rspec` passed 291 examples. The installed
CLI from `nix build .#confctl` used Nix 2.35.6 and accepted the public GitLab's Nix-generated
lock advancing `b264a0d7` to `e4ab306d`. Forward `check-update` passed and the
reversed comparison returned exit 3. The guarded update without `--commit`
also preserved the fixture's HEAD and index.

The published feature ref `refs/heads/2026-12-15-generic-forward-only` matches
`fdf33467c9239bedf1a1b6ead1f05a4c245d5d55` on GitHub. Its base and remote
`master` are both `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`. The workspace
runtime has registered these exact CI attempts with `executionOwner: runtime-ci`.

| Workflow | Attempt | Result | Operation |
| --- | --- | --- | --- |
| [RSpec](https://github.com/vpsfreecz/confctl/actions/runs/49615494168/attempts/1) | 1 | Passed | `89f57c55-23d0-41d5-a66b-5005148cb070` |
| [RuboCop](https://github.com/vpsfreecz/confctl/actions/runs/49615493248/attempts/1) | 1 | Passed | `c2128d8a-5b13-4eec-a2d5-1328397aa537` |
| [Tests](https://github.com/vpsfreecz/confctl/actions/runs/49615493256/attempts/1) | 1 | Failed in `carrier/netboot` | `69634a2c-f479-49d5-bd48-f7152b2c47fc` |

The HTTPS head's integration run passed three suites and failed
`carrier/netboot` on its vpsAdminOS PXE boot and both kexec examples.
The test-runner artifact reports timeouts waiting for a shell, running
`kexec-netboot --exec`, and reading the rebooted guest's boot ID.
[Upstream master at the exact feature base](https://github.com/vpsfreecz/confctl/actions/runs/49125521717)
failed the same three examples. The feature branch has no netboot fixture,
configuration, pin or workflow changes relative to that base. This is
pre-existing failure evidence for the superseded HTTPS head. The existing
final-head monitor covers its separate attempt. No additional attempt started.

The user authorized the merge in this session with “those failures are
likely unrelated to our change, yes? if so, you can merge it.” The target is
`vpsfreecz/confctl` `master` and the approved feature head is `03c69d9`.
The condition is met by the identical failures on the exact feature base,
the unchanged netboot paths and fixture, and the feature-specific passing
checks. The user subsequently asked this session to find and fix the netboot
cause directly, with local debug available and repeated VM boots avoided.

The approved merge fast-forwarded remote `master` over SSH from
`a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17` to
`03c69d9437c9a1774fca9a4ae7fd54a03d82d7f4`. Fresh `git ls-remote` output
showed both `master` and the retained feature branch at the exact reviewed
head. The temporary target used normal git merge and push hooks. Repository
claim `81581ebe-2972-42fe-b397-b7041b82c67e` was released after proof.

The retained architect's netboot dispatch timed out on recipient inspection.
The retained implementer is comparing the CI logs and source. Both archived
runs show vpsAdminOS booting over PXE to a serial login but waiting for its
virtio test shell device. Its later kexec test never reaches the reboot.
NixOS reaches a second login after kexec, yet the host waits on the old
shell command. The owner is tracing both control-channel failures in the
fixture and pinned runner before choosing the fix. No VM run was launched.

The vpsAdminOS case uses the test framework's firmware VM defaults. The
host exposes `virtconsole` while the carried image expects the named
`virtserialport`. The specific fixture needs to request the same transport
as its guest. The NixOS failure occurs independently while waiting for an
old shell response across a successful kexec reboot.

The separate fix branch is `2026-12-15-confctl-carrier-netboot` in
`worktrees/2026-12-15-generic-forward-only/confctl-netboot`, based on merged
`03c69d9`. Its worktree is registered under `confctl-netboot`. The
[design brief](design.md) records the verified failure phases, changes,
and criteria for one targeted run. The retained implementer committed
`487c5558075a153a19d248c9119e82e9b92b6d7e`. Only the netboot fixture changed.
Nix parsing and formatting, generated Ruby syntax, rendered transport
assertions, mock checks of the reboot helper, and commit hooks passed. The
closure dry run called for no full kernel build. The independent reviewer
received the [netboot review packet](netboot-review.md).

Review found two races in the initial patch. The serial getty can announce
its login before the replacement shell is ready, and an asynchronous kexec
can outpace an old shell reply even with a fixed delay. The implementation
owner is switching to explicit acknowledgement ordering and a fresh shell
readiness signal. The single VM attempt has not started.

The owner amended the unpublished netboot commit to
`e7656c7f95975e6aee4c513a5bad23e954a0a949`. The updated fixture waits for the
old load reply, sends exec without a reply, and verifies both the new shell
frame and serial login before reading one boot ID. Eight protocol checks
using socket pairs passed, as did normal formatting, syntax, fixture
evaluation and hooks. The same reviewer is checking the changed design.

The rerun accepted both handshake fixes and found one additional Important
issue, the need to preserve the pinned runner's virtconsole input padding.
The owner amended the sole fix commit to
`117c335ead56d6dbfea93d27cdf7b8ac30d79664`. The lead inspected the small
diff and accepted the narrow fix. The rendered command passed the test
with every prefix length from zero to ten bytes removed.

One local test runner invocation is owned by native monitor
`2a3cb8bc-4063-4736-89fa-a51c6dc2d9e3`. It runs only `carrier/netboot` at
`117c335` with state and logs under
`/tmp/confctl-2026-12-15-carrier-netboot.QTd9y9`. KVM API 12, 48 GiB shared
memory and ample disk were available before the run. The ordinary merge
target is prepared from `03c69d9` with its Overcommit signature.
The first six examples passed in that attempt, including both PXE clients.
The NixOS kernel replaced successfully and the console reached its second
login, but the readiness wait timed out before the next boot-ID command.
The same attempt passed both vpsAdminOS kexec transitions on
`virtserialport`, including new boot IDs and markers B and A. It finished
seven of eight examples with one failure and joined all work. The exact
NixOS readiness bytes were unavailable in the artifact. QEMU permits silent
write loss on the original virtconsole path. The correction will pair the
NixOS VM and carried guest on the same flow-controlled transport already
proven by vpsAdminOS. Merge approval remains conditional on verification.

The paired NixOS settings are committed at
`404450cc62dbdf13a6ab99de7e9d7f4ba15332ad`. The two-line change sets
virtserialport on both the firmware VM and the carried guest. The rendered
A and B guest modules, fixture and Ruby checks, hooks, and dry run all
passed. The retained reviewer checked the exact head, rendered paired
configuration, and whole branch. There were no findings. The first run's
roots remain available for reuse. Native monitor
`8d97adce-5c66-4b54-a3a6-24834a23c8c0` could not open the launcher from
its temporary directory and exited before the runner or any VM started.
Native monitor `c944c0fc-364a-4e72-a8e8-dedc5febab7b` owns the recovered
final debug-mode suite execution on the same head. Scripts, logs and
diagnostic input are under this session's ignored `tmp-netboot-debug/`
directory. A short local alias keeps the runner's socket paths short.
The final candidate passed all eight examples, including both PXE boots
and both latest and selected-generation kexec boots for each guest.
The runner exited normally from debug mode and the monitor joined all
work. This verifies the user's merge condition for `404450c`.

The approved netboot merge fast-forwarded remote `master` from
`03c69d9437c9a1774fca9a4ae7fd54a03d82d7f4` to
`404450cc62dbdf13a6ab99de7e9d7f4ba15332ad`. Fresh remote checks verified
`master` and `refs/heads/2026-12-15-confctl-carrier-netboot` at that head.
The earlier Git transport head is its direct parent. Normal hooks ran,
and claim `bddef5b3-c65e-44af-9b01-748162ebdf8c` was released after proof.
The default-branch RSpec and RuboCop attempts passed. The
[default-branch integration run](https://github.com/vpsfreecz/confctl/actions/runs/49678881516/attempts/1)
passed all four suites on `404450c`, including all eight examples in
`carrier/netboot`. Runtime operation `07514a36-adbd-421a-b859-61e4da772400`
confirmed the exact run attempt.
The duplicate feature-branch integration run was canceled while queued.

The final local runner's exact JSON output was
`/nix/store/lcj5h6l8y935asyqszvpm445q7alw6pj-os-test-carrier-netboot.json`
from `/nix/store/cb33070mbcimjs6gzbfclggcrnmkh8ac-os-test-carrier-netboot.json.drv`.
Verified the local commands had joined and removed the disposable merge
checkout, debug logs, VM disks and test roots. The feature branches and
their registered worktrees were retained.

The user authorized integration of the separate netboot fix with “when done
and verified, merge it.” In context, this applies to
`vpsfreecz/confctl` `master` after the fix is independently reviewed and the
targeted integration run verifies it. Both conditions were met on `404450c`.

Local Nix verification used suite output
`/nix/store/1raanl6cndbv2230svv993lka6wk33ak-confctl-rspec-fdf3346`
from `/nix/store/1dxkhyxpah64wb2qg2in9sjvp2xpxzw7-confctl-rspec-fdf3346.drv`
and package output `/nix/store/1yja54gjrjcwilnifh26x3v4ipb6b47v-confctl`
from `/nix/store/wfpxfgf7c2nqqhy9yxm7p17v1ixf6ina-confctl.drv`.
The temporary fixture's lock nodes had the reported ref and revision counts
1106 and 1116. Removed the disposable checkout, mirror cache and the two
session-owned build roots after the verification operation completed.
