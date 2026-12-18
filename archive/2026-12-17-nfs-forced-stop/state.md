---
lifecycle: archived
---

# NFS forced stop

Merged all four commits through [9c566b1bb](https://github.com/vpsfreecz/vpsadminos/commit/9c566b1bbfa349f46ccd6978fc42bc2d81dfedcb) into vpsadminos staging. Independent review, local VM checks, [branch CI](#final-ci-and-branch-checks) and [staging CI](#integration) passed. The standalone lead verified remote ancestry and completed cleanup. No blockers or further action. See [design](design.md). No deployment requested or performed.

- [x] Anonymized scope and failure analysis
- [x] Design, vpsadminos implementation and operator documentation
- [x] Quick checks and hooks
- [x] Independent review and two narrow fixes
- [x] Feature publication
- [x] VM verification and CI
- [x] Legacy VM regression, review and verification
- [x] Stable timeout case and comparison against pre-fix daemon
- [x] Follow-up branch publication
- [x] Follow-up CI
- [x] Approval to integrate into vpsadminos staging
- [x] Fast-forward and verify the remote target
- [x] Check staging workflows

A forced stop cancelled NFS before the freezer timed out. A fresh container run restored access. Preserve cancellation before LXC stop and remove the freezer wait where kernel subtree coverage is proven. Report a failed forced stop through DistConfig with an NFS warning. No retry loop or new persistent state.

## Branch and checks

The worktree and portal registration succeeded. Repository at worktrees/2026-12-17-nfs-forced-stop/vpsadminos on branch 2026-12-17-nfs-forced-stop. Base origin/staging 5f9f762ba7d8a9f2b1de779335c03183481b6320. First commit bc74e190460fe505b8310b42ccddc963fd278de6 optimizes tree cancellation and adds worker specs. Second commit f27f9f5547e7fb2ea888f0955aaaaba01eaf9892 uses the result for forced stops, reports failures and updates operator references. No superseded commits, migrations or dependency streams.

Reviewed and signed Overcommit configuration and re-ran the post-checkout hook after its initial signature refusal. Both commits passed pre-commit hooks and message checks with advisory 72-column warnings. All lines fit the repository limit of 80. Nix RSpec environment, focused osctld specs passed 112 examples during development. Pre-review osctld bundle exec rspec passed all 1643 examples with seed 38099. Seven changed Ruby files passed RuboCop after spec cleanup. git diff --check passed.

The independent reviewer covers general, architecture, scope and risk. High risk due to host shutdown, tenant isolation and irreversible NFS cancellation. No eligible retained roster, so use the installed delegated review role in a fresh standalone thread.

Standalone reviewer /root/review, gpt-6.2-sol xhigh, installed catalog 150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a. The initial reviewer launch hit a network policy error. The same reviewer resumed locally with the original packet. Review of 5f9f762ba..4d2952981 found no obsolete approaches, migrations or repeated update streams. Two Important findings concerned loss of the forced-stop failure classification on thaw errors and missing NFS warnings in the daemon log for automated actions.

Addressed both in the second commit. The classifier covers the complete forced teardown including thaw. DistConfig logs the warning and returns it to the caller. Verified the narrow diff and new combined failure and logging specs directly, with no change to the design or public contract. No further review lanes needed. After both fixes the full osctld suite passed all 1644 examples with seed 29337, plus RuboCop, diff and hooks. Captured the final comparison against staging. The operators' [container reference](../../worktrees/2026-12-17-nfs-forced-stop/vpsadminos/docs/containers/administration.md#nfs-during-container-shutdown) and [oomd reference](../../worktrees/2026-12-17-nfs-forced-stop/vpsadminos/docs/os/oomd.md) explain recovery and latency. Checked the existing osctl.8 stop warning.

Use the ordinary branch CI for the stable-kernel osctl/nfs-cancellation VM suite, which is selected in tests/all-tests.nix and tagged ci. It covers NFSv3 and NFSv4, outages, shared clients, processless namespaces and restart cycles. No duplicate VM run. The Ruby tests cover matching on both cgroup versions. The stable VM is one default configuration.

Verified remote head f27f9f5547e7fb2ea888f0955aaaaba01eaf9892. GitHub Actions attempt 1 for [CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/50011030662), [RSpec](https://github.com/vpsfreecz/vpsadminos/actions/runs/50011030592), [RuboCop](https://github.com/vpsfreecz/vpsadminos/actions/runs/50011030577). No monitor_operation tool. Native watcher /root/ci on gpt-6-luna low from /nix/store/7q3m509d9zygmzfa3yy1xmp27j38nysq-dev-workspace-0.2.0, same catalog digest as review, full_access utility dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43.

All three checks passed on attempt 1 on the published head. The [test job](https://github.com/vpsfreecz/vpsadminos/actions/runs/50011030662/job/154172183270) explicitly reports osctl/nfs-cancellation successful in 3935.28 seconds. The Actions API gives the whole CI run as 08:32 to 10:38 UTC, superseding an inaccurate elapsed time in the watcher report. Rechecked the complete two-commit branch against freshly fetched staging. Target unchanged, final comparison and remote SHA match, diff check passed, project clean.

The fast path depends on successful shutdown_tree for the exact run owner. Older controls still require the full freeze. Failures after cancellation can still leave NFS disabled until a fresh start. The implementation reports this condition without retrying. No deployment took place. Next action after explicit approval is to integrate the branch into staging.

## Temporary resources

Session-local ignored setup and RSpec logs under the work directory. Removed the local .gems, .native, generated bundle locks and extension products in this session’s project after checking ownership, mounts and consumers. No local VM or persistent build roots.

## Follow-up test phase

Both follow-up tests committed. 5d0432c708c36ccb26453111c90ffd98d9db1755 adds a separate kernel-specific test of per-filesystem cancellation on retained 6.12.113 with cgroup v1. The source at 1dfea5874 fs/nfs/sysfs.c exposes the filesystem shutdown flag with no namespace controls. New parent uses the default cost 10 without timing data. 6c33245c4481ec0625775ad81f3632162333fe81 adds a killable freezer blocker to the stable NFSv3 test and extends the existing selector and evaluator checks. Stable test stays cost 50 based on the previous full parent on f27f9f554, CI 50011030662 attempt 1, 3935 seconds. The extra focused case adds no new protocol loops or VM resources. No daemon changes. New tests are described in [testing](../../worktrees/2026-12-17-nfs-forced-stop/vpsadminos/docs/os/testing.md#stable-kernel-nfs-cancellation-ci).

Nix evaluation and Ruby syntax for the retained test, shell parse, C warnings-as-errors syntax check, diff, nixfmt, RuboCop and hooks passed. All 59 NFS runner examples passed with seed 58622. Verify with the same independent reviewer, then run both new cases and a negative control against the previous daemon in an isolated worktree. Keep local test inputs until the checks finish.

### Independent review packet for follow-up

The same standalone reviewer /root/review (gpt-6.2-sol xhigh) is assigned a read-only final review of the entire high-risk branch, including both new VM tests. Please follow ~/.codex/skills/mandatory-change-review/SKILL.md and its four references (general, architecture, scope, risk). No nested agents, tests, edits or external actions. Use the same repository and procedures as the previous assignment. User asked for integration coverage for older kernels without shutdown_tree and specifically the freezer timeout missed by the prior suite. Acceptance and exclusions in design.md. The new commits deliberately keep legacy and stable regressions separate, each with corresponding test documentation and registration. The legacy fixture uses the existing 6.12.113 catalogue as the actual per-filesystem-only target. New cases leave the production code, existing workload, other supported controls and pins intact.

Review git log and git diff 5f9f762ba7d8a9f2b1de779335c03183481b6320..6c33245c4481ec0625775ad81f3632162333fe81 in worktrees/2026-12-17-nfs-forced-stop/vpsadminos. The complete series in order is bc74e190460fe505b8310b42ccddc963fd278de6 (worker), f27f9f5547e7fb2ea888f0955aaaaba01eaf9892 (forced stop including both earlier fixes), 5d0432c708c36ccb26453111c90ffd98d9db1755 (legacy VM), 6c33245c4481ec0625775ad81f3632162333fe81 (incomplete freeze regression). No remaining superseded or fixup commits, migrations or repeated pin/generated updates. Confirm these independently. Original operator docs and public contract as reviewed above. New test reference, verification, cost evidence and actual remaining VM checks above. Report findings with severity and file/line, history conclusions and any coverage limits.

### Follow-up review and VM checks

The reviewer completed all requested lanes for the four-commit range above. One Important finding concerned cleanup of the stable fixture if the payload was still blocked after a failed forced stop. The original 180-second failsafe could outlast another cleanup stop. The narrow fix explicitly kills the blocker in the original container before the cleanup retry, keeping the failsafe. The harness records the original namespace flag even on failure. The existing restoration helper preserves the first error. Inspected directly and repeated all quick checks, including 59 passing runner examples (seed 15119). No public or design changes. The reviewer confirmed four distinct commits, no obsolete history, repeated updates or migrations.

Temporary local VM checks use /tmp/os-test-nfs-qA42Rd6a on the workspace host. Each checkout owns its result/test-runner root in the local Nix store. An isolated detached worktree vpsadminos-control uses the base with only the new stable test script and C helper staged. Its post-checkout hook initially required Overcommit signing. Checked configuration against the project, signed and ran the hook under nix develop successfully. Keep these paths through diagnostic comparison, then release the roots and remove temporary data after checking consumers.

VM batch one uses /root/vm on gpt-6-luna low, full_access/never, installed /nix/store/a717xmmfrq30m2ppxghwl93m875z0aci-dev-workspace-0.2.0 with the same catalog digest and utility as above. Candidate 138b504cb7b76ef664c200fa227bcce281bb7dec. The result/test-runner root was registered for /nix/store/y9psdxbiz3nw8bjf5nfs1cjlgknhjjr6-test-runner. The selected stable example failed during setup after the host tried creating the helper through an idmapped /proc/<init>/root, returning EOVERFLOW. The control was skipped. The suite already uses the unshifted osctl ct show rootfs path for the dirty-init helper. Use the same path for the executable and retain proc for the original run identity and task reads.

The 6.12.113 parent passed in 364.53s on 138b504cb (vm-legacy.log). Guest shell verified v1, no namespace shutdown controls, 0 to 1 on the same filesystem across a stopped state and a fresh server-side read after restart. Its inputs did not change in 720bf351ec1a7fbfd33f63bae53c1c8680c39774. Only the stable helper copy path changed. All 59 runner examples, seed 45858, and hooks passed. Next focused batch uses /root/vm2 under the same utility and package. Control base as above plus the exact two stable test files, staged tree f1ef3a1b2a2b5bafbdf95da23741c990b1e1a8d6. No daemon diff in the control.

Both stable configurations ran the identical generated test (SHA-256 of the extracted test string 078fbbd43fab9139e56583541c9e17da4ba0a0643339d63e325cf2518399ee96). Fixed example passed in 24.86s, including osctl ct stop --kill in 2.38s, stopped state, tree flag 1 and server-side I/O after restart. Control failed in 69.71s, with DistConfig.stop logging the 30s freezer timeout, still-running container, shutdown_tree 1 and mount system call failure. This reproduces the failure independently of the precise workload in the report. The host command timed out while the old daemon was still in its 60s exit-promise wait. Releasing the blocker worked, but the cleanup stop and start were refused while the old daemon still held the manipulation lock. To isolate this regression from other examples, give this new example's shell time to receive the old daemon’s failure before the cleanup stop. No production timeout or existing test deadline changes. Repeat both stable variants to verify that recovery. No local kernel builds. Control result/test-runner registered to /nix/store/3h2cadwd4r7sgdgyb84m2cqmq459r885-test-runner. The tests own their os-test-*/config.json GC roots in each state directory until cleanup.

For the final comparison, the stable shell deadline covers both daemon waits (120s, only in the new test). Final head 9c566b1bbfa349f46ccd6978fc42bc2d81dfedcb, old daemon staged tree b269e1cff6eddf1c7b692f48a26e446cdc067457. All 59 runner examples, seed 56376, and commit hooks passed. Reviewed the exact post-review changes in the stable case, just the requested cleanup, host rootfs installation and deadline for observing the failure. No implementation, acceptance or interface change. Batch /root/vm3 under the same utility and package. Confirmed all four previous VM state roots locally, listed in vm-roots.log.

Final focused stable comparison on 9c566b1bb vs 5f9f762ba ran identical extracted test strings with SHA-256 e5884ab5ed600b3f2d86e61961622def40d0e73b4a59be21669c7ca825b2090c. Both guests showed a task in D and an incomplete requested freeze. The old daemon logged the 30s cgroup timeout and then the 60s exit timeout. The command failed after 91.73s with Container stop cleanup has not finished, the original namespace flag was 1 and the container was still running. Releasing the blocker let cleanup stop it in 2.39s and restore the mount with no further errors. The test correctly failed on the original command. The new daemon stopped the client in 2.21s, confirmed stopped state, old flag 1, remount and successful server-side read. The new example passed in 22.32s. Full logs in vm-stable3.log and vm-control3.log summarize the runner outcomes. No production timeout changes.

Published both test commits together by fast-forward from f27f9f554 to 9c566b1bb, verified by ls-remote. No active redundant previous checks. Fresh CI needed for the expanded stable parent and legacy CI registration. All four checks on this head are attempt 1. Native watcher /root/ci2, same installed package, utility, access and catalog digest as VM batch. [CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/50064393958), [RuboCop](https://github.com/vpsfreecz/vpsadminos/actions/runs/50064393159), [RSpec](https://github.com/vpsfreecz/vpsadminos/actions/runs/50064393184), [Livepatch qualification](https://github.com/vpsfreecz/vpsadminos/actions/runs/50064393176).

All local checks and VM processes finished. Rechecked temporary consumers, mounts, ownership and tracked status. Recorded final root pairs under vm-roots.log and removed the VM data, runner and configuration roots, temporary control worktree, generated locks, gems and native products. No temporary guest or build data remains in the project.

## Final CI and branch checks

The four linked workflows passed on attempt 1 at 9c566b1bbfa349f46ccd6978fc42bc2d81dfedcb. The Luna watcher finished with no outstanding checks. Verified the head and results through the GitHub API. Both jobs in CI run 50064393958 passed. The [test suite log](https://github.com/vpsfreecz/vpsadminos/actions/runs/50064393958/job/154362262067) confirms both NFS tests ran.

- The full stable parent passed in 5136.33 seconds. The incomplete-freeze case was example 20 of 67 and passed in 19.98 seconds. Both full CI timings place the parent in the highest cost band.
- The legacy parent passed in 130.42 seconds. Its per-filesystem cancellation and restart example passed in 27.2 seconds. This is the first CI measurement. The local run took 364.53 seconds. Keep the default scheduling cost pending more comparable CI timings. Namespace-only control without tree shutdown still has Ruby coverage only.

Fetched staging again at 5f9f762ba7d8a9f2b1de779335c03183481b6320. The clean worktree and remote feature ref match the tested head. The four commits remain in the reviewed order with only the recorded narrow test adjustments, no obsolete commits, repeated updates or migrations. The full diff check passed. The test-runner changes update two existing suite checks for example selection and inventory. All NFS-specific runtime logic stays outside the runner.

## Integration

The reviewed base is still 5f9f762ba7d8a9f2b1de779335c03183481b6320. Rechecked the entire four-commit series against the final review and the limited test adjustments described above. No superseded changes, migrations or pin streams. The saved comparison ends at the tested head 9c566b1bbfa349f46ccd6978fc42bc2d81dfedcb. No rebase or change to the patch.

The user replied “ok, merge it” to the chat handoff naming vpsadminos staging. Used the installed guide’s dev-session coordination CLI after workspace-host declined the acquire subcommand. Claim afe2eb24-e6a5-4240-bd8a-0d46f459bfb2 was held for the final ref checks, fast-forward in a clean detached worktree, hooks, SSH push and proof. Verified both remote staging and the retained feature branch at 9c566b1bbfa349f46ccd6978fc42bc2d81dfedcb by git ls-remote. Released and verified release before CI and cleanup. Removed the temporary checkout and hook-generated dependencies. The feature worktree remains clean.

Staging push on the same head triggered [CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/50099993403), [RSpec](https://github.com/vpsfreecz/vpsadminos/actions/runs/50099993507), [RuboCop](https://github.com/vpsfreecz/vpsadminos/actions/runs/50099993265) and [Livepatch qualification](https://github.com/vpsfreecz/vpsadminos/actions/runs/50099993536), all attempt 1. Fresh native watcher /root/staging_ci on gpt-6-luna low with the same package, utility, access and catalog digest as /root/ci2. The runtime monitor tool was unavailable.

All four staging workflows passed on attempt 1 for 9c566b1bbfa349f46ccd6978fc42bc2d81dfedcb. The [staging test job](https://github.com/vpsfreecz/vpsadminos/actions/runs/50099993403/job/154483925337) records the incomplete freeze example passing in 17.14 seconds and the legacy fallback in 26.01 seconds. The full stable and legacy suites took 4315.1 and 134.81 seconds respectively. All observation work ended. Staging advanced during CI. A fresh fetch and git merge-base --is-ancestor confirmed the exact merged commit remains in origin/staging at 1557dc6f02113031a7e7605bba91b6683a92a78a.
