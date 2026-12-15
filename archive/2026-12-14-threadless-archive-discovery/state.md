---
lifecycle: archived
---

# Threadless archive discovery

Operator lead deployed and merged the [reviewed change](index-review.md).
Profile 377 is live and aitherdev is released. All registered final heads
are integrated. No remaining work or operator action.
User said “all right, implement it, deploy, verify, merge.” This covers
the runtime, matching configuration and workspace pins on master, aitherdev
application switch, deployment verification and release. Same initiative
and registered branches. No native team. No other session mutation intended.

- [x] Implement and compare the incremental reader with the strict scanner
- [x] Integrate early validation, host services and compatibility checks
- [x] Publish and independently review final runtime and pins
- [x] Run integration and deployment checks
- [x] Verify rollout, merge exact heads and release aitherdev
- [x] Confirm master CI

[Master CI](https://github.com/aither64/dev-workspace/actions/runs/49411900960)
attempt 1 on c16cc4a87269cc74faa48b687d4a1826b68b5f43 passed session
creation and essential contracts. Extended tests ran locally. At 23:54 CET
the portal remained healthy and the reader had zero restarts. Live CSS and
JS matched the original browser-tested fix byte for byte. All three
registered worktrees clean. The [session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-threadless-archive-discovery/)
remains open for follow-up.

The original session stays open. Novmar and the earlier recovery session
are archived and synced. Runtime guidance is in the
[operator guide](https://github.com/aither64/dev-workspace/blob/c16cc4a87269cc74faa48b687d4a1826b68b5f43/docs/session-archive-recovery.md#threadless-conversation-absence)
and [session guide](https://github.com/aither64/dev-workspace/blob/c16cc4a87269cc74faa48b687d4a1826b68b5f43/docs/dev-sessions.md).
See the [proposal](design.md) for alternatives and constraints.

Machine released 23:47:10 CET after checking the held claim and deployed
lineage. All four claims verified released. Final live dev-session
archive-check on this initiative passed 6/6 in 31 seconds. Reader rchar
grew by 336,200 bytes across that interval with no physical read_bytes
increase, 31 MiB resident and no restarts. These are whole-reader counters,
including notifications, distinct from the controlled header-count test.
The elapsed time includes other checks, including loaded native threads.
No live archive or message needed. Both clean integration targets and their
temporary parent removed, Go cache cleared, profile-377-link protection
verified before and after removing this batch's seven temporary links.
Development worktrees and branches retained. Both pin repositories returned
zero workflows on the exact final revisions.

## Integrated lineage

Fast-forward merges and ordinary SSH pushes complete. Claims f5aea589,
6a9bdd2d and 5879644a released after each remote proof. For the config
merge, the shell's Ruby environment interfered with the selected host
command before acquisition. Confirmed no claim or target update, then
isolated the Nix shell to Git and Overcommit, as in the
[existing note](../../notes/dev-workspace/2026-11-25-coordination-cli-nix-gems.md).
Shared checkout integrated
under the tracking lock. No index change or staging of unrelated content.
From 23:46:46 through 23:46:54 CET fresh remote master fetches proved

- aither64/dev-workspace exactly c16cc4a87269cc74faa48b687d4a1826b68b5f43
- vpsfreecz/vpsfree-cz-configuration exactly 71c8a24f1373e1792a78066b6bedff065cbfd07d
- aither64/vpsfree-cz-workspace exactly 0c3a6dcb3e251c14afea1de04374bdd7d4711fe6
- unchanged vpsfreecz/dev-workspace eabf68d87b6a5b966306577697df735627602094
  contained in 17a05f25385a49b62007db87c1a0313e8f2b5613
- unchanged aither64/codex-web exactly aac93d0a3eaaa08b8fde5c9ecb8c051f53d238d2

The profile remains 377 on the tested closure, no pending native change.
The reader stayed up with zero restarts. Portal healthy. No unsettled
deployment effects. Master CI 49411900960 attempt 1.

## Live verification and delivery

Held typed machine 89adfa75-6e3c-4e5c-8530-a7049c7283ab after a short
wait. Verified cz.vpsfree/machines/aitherdev in vpsfree-cz-configuration
at 71c8a24f1373e1792a78066b6bedff065cbfd07d. workspace-host switch from
the workspace feature at 0c3a6dcb3e251c14afea1de04374bdd7d4711fe6
exited zero 23:43:04 CET. The watcher could not decode its brief so the
operator observed the original process directly. Profile generation 377
matches the exact tested output 2306lf7n5xriwg2h3xd21x0v29fzpyc9 below,
predecessor 376 retained. No pending activation. Existing system profile
and running OS still /nix/store/7r46qwg4lvzs0072k8ay030w958pcl0y-nixos-system-aitherdev-26.11.20261211.66c57d8.
No host activation. Same Codex and tmux invocations, PIDs 963065 and 1917.
New portal and saved-scope executables match that profile, socket 0600,
naming checks and timers active. Health OK, three pages HTTP 200, original
authority and tracking agree on the same root, no pending lifecycle journal,
both archive receipts synced. CLI archive-check for this tracking-only
initiative took 33s, 5 of 6 checks passed. Only our machine claim blocked.
Reader read about 310 kB across the check and no additional physical disk
bytes. RSS 38 MB. Verified final hashes and histories again before merges.

## Verification on the final heads

Feature CI [49396121518](https://github.com/aither64/dev-workspace/actions/runs/49396121518)
attempt 1 passed on c16cc4a8. Local package checks passed. The aggregate
Ruby check verified 1,943 tests across 14 shards, all ten suites complete.
The composed profile VM moved a different rollout during tracking_saved.
The browser archive finished on the original journal and receipt, attempt
one, the executor exited zero, the journal retired and revival restored
the original branch. Site VM script 332.88 s, teardown complete. Logs
and commands in index/{suite.request,package.log,ruby.log,site.log}.
Tests ran in serial. All twelve lifecycle VM subtests passed including
reader recovery, the unindexed import, portal restart, interruption,
service cleanup and tracking failure. Script 1973.80 s, VM shut down.
Complete batch exit 0. Target and published heads unchanged. Rechecked
all four commits, binary diff hashes against index/final-heads.log and the
deployment contract. No migrations, obsolete revisions or duplicate pins.

Temporary registered roots in index/gcroots on aitherdev for this batch,
kept through verification and then removed. Nix store outputs and derivations

| Root | Output | Derivation prefix |
| --- | --- | --- |
| package | /nix/store/kxjgvs0c3hj5p6qwva793yggp8v78906-dev-workspace-0.2.0 | nnk0v0mx11x85snb512plmfx4pd1kwlr |
| ruby | /nix/store/wdjngzy1nzr1kqnamgix51qyadqg93xh-dev-workspace-ruby-verification | 6fzvfqpfv68nfh22pp03zlh97z51y3k2 |
| site | /nix/store/0151q50mjmwh66f1k89k19awsjdnagp8-vm-test-run-selected-threadless-archive-race | ga8lwcwg12f24dmz6w4r0622ajl0q8jm |
| vm | /nix/store/4m38rpmnij17630bwi2lcv3lfyigp0ql-vm-test-run-dev-workspace-session-archive-lifecycle | ciggkjmpdyg1fb09na90ylxnxclrd0q0 |

## Composed package and rollout preparation

The profile built at 22:30 CET on aitherdev. The operator keeps
index/gcroots/profile pointing to
/nix/store/2306lf7n5xriwg2h3xd21x0v29fzpyc9-dev-workspace-0.2.0
(derivation 16rhm2ri4macc0bc5kgw1nv1n90fhzxr) through activation.
Verified the same claim, machine, coordination and integration contracts,
team and provider catalogs, Codex 0.177.3 and tmux. Only the extension
tools store paths changed in the coordination and integration catalogs.
The site and configuration agree on c16cc4a8, NAR
sha256-IOWKE125OIVVv0HHxGJoYZN9BzxVt6f8YCcxnHmqh84=.
Existing system and profile 376 active, no pending native transition.
The original session still has its ready root and both archives synced.
See index/pre-live.log. No message submitted, no live archive invoked.

Clean detached integration targets prepared at
/tmp/2026-12-14-threadless-archive-discovery.integrate.VkrjXb/{dev-workspace,vpsfree-cz-configuration}
from the fetched bases. The configuration hooks load the feature checkout's
.gems in nix develop. Remove the detached targets after proving delivery.
No deployment or merge claims acquired during testing. The post-review
verification batch is managed by /root/index_suite (Luna low). Composed
profile complete. Package, Ruby, site race and archive lifecycle VM follow.

## Implementation and focused checks

Prototype compared against strict discovery. Cold fixtures of 0, 100
and 10,000 files added zero header reads on ten warm checks and exactly
two for two changes. Each active observation on one reader connection
records whether the directory acquired a member. Changes coalesce between
samples. A final queue drain covers moves during refresh. No history of
writers between samples, no new ownership or exclusion. The filesystem
event source is local Linux inotify. Browser wait uses the original
request, releases admission and allows cancellation. CLI and executor
repeat the proof. Public native project, loaded and submission checks stay.

Quick Ruby selections passed 40 session tests (1,406 assertions) and
four host tests (50 assertions). First Go launch refused a concurrent
source edit during Nix evaluation. The next passed the web and command
selections but found a test using the previous internal sample signature.
Changed to the disposable probe helper. Session logs in index/ under
this record. index/go-cache on aitherdev belongs to these Go checks and
will be cleaned after verification. Verified shell root gcroots/shell-1-link in index/ for the Nix dev shell
output /nix/store/azmbahhmm8239hdm9yprrsrvbnf302ll-nix-shell-env. Release
when Go checks finish.
Configuration branch fast-forwarded to c3218b8b, channel dev-workspace
role devWorkspace confirmed. Workspace branch fast-forwarded to local
master dc026e9c1 preserving the two unpublished coordination commits.

## Post-review verification

The independent reviewer /root/saved_review (gpt-6.2-sol xhigh) checked
all four lanes. No migrations, history issues or repeated pins. Blocking
finding on stale fallback evidence verified red, then fixed with revision
invalidation and checked on replacement and in-place edits, including a
second client refreshing the path first. Both advisory items resolved.
The possible cluster gap was withdrawn, the existing last check runs after
release, and two new injected conflict tests passed with 48 assertions.
All three focused Go package selections passed after fixes. No change of
contract, direct verification of narrow corrections and pin regeneration.
Final comparison and deployment checks passed. Runtime 18e14596 and
c16cc4a87269cc74faa48b687d4a1826b68b5f43. Configuration 71c8a24f1373e1792a78066b6bedff065cbfd07d.
Workspace 0c3a6dcb3e251c14afea1de04374bdd7d4711fe6 on 4d62db330d23ffcb0c103ff1fa594a83569cb88b
after an unrelated tracking-only advance. All feature refs published.
CI 49394291751 passed on the first revision. New 49396121518 on c16cc4a8.
The new roots under index/gcroots on aitherdev protect profile for
activation, package, ruby, site and vm through evidence verification.
Test checks run sequentially after previous host contention.

## Reader verification and review

Operator published 96ceef5f2d820933877d8e9ddaadd178e84276cd and matching configuration
ed1fb80dc788cc2c3bfbea10e9274b6b92c227fd and workspace 2c24eab1ec80c2568d4dd447e0914766c36cb9f2.
See [review packet](index-review.md). All three comparisons captured.
Config hooks passed with expected confctl width warning. Contract check
passed for the matching runtime and unchanged extension. From our bases
15aa40893cc33ca51b040e93d43c0306aaf36599, c3218b8b58cfc93b2990ef3b48fb9f2b2ec9d994
and dc026e9c13c5fdb6248bd54183b5169fb6b5a60e respectively the SHA256 hashes of the git
diff --binary output were 8641b9b713d1a49fdc24729679cad838a1769c58edc5164e064efdb7695e9f33,
1b2c65cccbf94a5fe52023e57cdcb887c398ad5d7d3d729ff13909f65cac9aac,
9828404bd86fb3f3823709321c846702a17de8519917c668a02b0e2c765e89ef.
No migrations or superseded streams. High-risk review completed with
standalone /root/saved_review (gpt-6.2-sol xhigh, all four lanes). No
retained team. CI workflow 354263807 run 49394291751 attempt 1.

Corrected adapter test call. Quick Go coverage passed across all three
packages. Isolated Nix shell, go -C portal test -mod=readonly. With the
disposable overlay, 8300 x 22k first records cost 9.846 s cold, 1940 KiB
additional live heap after GC. 1000 queries after warming took 14 ms
total and read no headers. 2000 appends to one path led to one reread.
This is saved scope only, excluding socket calls and native checks.
Existing public loaded and project costs still apply. No review or
integration test substitutes for live verification on aitherdev.

## Prior recovery

The [affected archive](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-archive-preparation-recovery/)
completed on its original request. The operator lead merged 15aa4089 with
matching pins, verified profile 376 and released aitherdev. No outstanding
archive journal or reservation. Master CI passed.
See [live verification](#live-profile-and-ownership), [design](design.md),
[review](review.md) and the [archive recovery guide](https://github.com/aither64/dev-workspace/blob/15aa40893cc33ca51b040e93d43c0306aaf36599/docs/session-archive-recovery.md#threadless-conversation-absence).

Operator lead, new tracking-only initiative. Prior initiative's worktrees
already removed and tracking archived. No current native session or roster.
The user's continuing archive reliability request authorizes operator access,
tracking, merge of the fixes on dev-workspace, workspace and
vpsfree-cz-configuration master, deployment and release of aitherdev.
The dated branch is 2026-12-14-threadless-archive-discovery in
worktrees/2026-12-14-threadless-archive-discovery/<project>. Bases in portal.yml.

- [x] Inspect outstanding journal and preserve private evidence
- [x] Verify and finish the interrupted archive
- [x] Diagnose, fix and test discovery at scale
- [x] Review, integrate, deploy, verify and release
- [x] Confirm final master workflow
- [x] Design session-scoped archive admission and recovery

Failure on generation 375 at 17:37:51 CET. All six preparation checks
passed and all three checkout removals were recorded. Operation 04a43c5a…
and receipt 864926cf… attempt 1 stopped at tracking_saved when an absence
proof failed. Backed up both journals and portal records privately under
administrative-recovery. The archive is threadless. The previous Astra
workaround also showed slow repeated readings.

Configuration post-checkout hook requested its local bundle after Git created
the registered checkout at af75ea04.

The generation 375 observer proved idle and empty in 38.794 s, user 16.3 s.
Logs lost the original diagnostic. Of 8,269 saved rollouts sampled after
failure, first records totaled 182,798,158 bytes. From 17:37:43 to 17:37:50,
22 unrelated rollouts in archived_sessions showed changes for one other
directory. Concurrent archive activity during the final proof can invalidate
its full directory listing. The prior proof has a one minute total deadline,
parses the same first lines twice and retains every prefix. On 2026-12-14 the
original archive retry (attempt 2, same receipt and journal) completed at
18:55:10 CET, portal complete, tracking sync 1a1cacd34, all three branch
heads unchanged, both journal files gone. No direct state edits.
Configuration Nix shell bundle check and original post-checkout hook passed.

## Local checks and design

Go observer regression reproduced the failure on afbdcbe4 in before.log.
A move from sessions to archived_sessions invalidated the inventory, only
two native index reads. The updated observer repeated both partitions, saw
same-directory imports, refused a vanished receipt and stopped on persistent
churn. Local reads in an accepted explicit archive no longer consume the
native request deadline. Automatic observation and creation keep their limit.
The split Ruby test file needs sibling fixtures (existing note dated Nov 13).
nix develop -c ruby test/dev_session_test.rb -n /threadless/ passed 10 runs,
292 assertions, including failure after removal with tracking_saved and retry
on the same ID. The error now keeps a validated category. The recovery guide
explains early and late failure as well as retry.

Disposable local measurement, 8,300 generated headers of about 22 KiB each
in the Nix shell. Benchmark log under bench/measurement.log. Original scan
7.715 s and recheck 5.500 s, total 13.215 s with 3,649 MiB allocated.
Candidate scan 10.463 s and recheck 1.326 s, total 11.789 s with 2,232 MiB
allocated. One sample each. No claim about total portal CPU or end-to-end
duration. Recheck retains a 32-byte digest per uncompressed file instead of
the prefix. Test temporary directories removed on exit.

## Committed heads for independent review

Both Go packages passed using nix develop, go test -mod=readonly
./internal/workspacecodex ./cmd/workspace-portal -run
"Test(Saved|Threadless|ExplicitThreadless|ArchiveProof|ArchivedThread)" -count=1
with test provider isolation. Old allocation gate failed at one and 32
files (96 and 2706 recheck allocations). Current passed at 25 and 434.
Ruby and Go fixture checks exercise the committed tree. All diffs clean,
config hooks passed with expected generated-message width warnings.
Published all three feature branches, deployment contract passed.
Runtime GitHub Check 49356739043 attempt 1 under native watcher threadless_ci.

The user's instruction “when you're done, merge fixes and release aitherdev”
applies to the continuing archive reliability fix on dev-workspace,
workspace and vpsfree-cz-configuration master. No extension changes.
The separate operator initiative has no Codex thread or reviewer, checked
with dev-session team list. Catalog 150d39be2 delegated reviewer,
gpt-6.2-sol xhigh, full access. High risk due to archive and deployment.
Review all four lanes. Review packet and exact ranges in review.md.

## Rollout preparation

Preserve the previous generation 375 root pc85sccc and the composed output
in this initiative's gcroots/check* on aitherdev until activation and
verification. Check roots retained for test evidence until completion.
Own detached clean Git targets under
/tmp/2026-12-14-threadless-archive-discovery.integrate.7LjQrx for the
two merges. Remove using Git after proof. Configuration uses its existing
feature bundle path in its Nix shell. Hooks and dependency checks passed.
No system changes. Only the generic runtime changed. Unchanged extension
eabf68d8 is in upstream 17a05f25, codex-web aac93d0a matched master.
No consumer push workflows. Previous code remains selected while testing.

Reviewer /root/threadless_review flagged per-file metadata deadlines as
Important. Compressed or incomplete headers could accumulate one minute
per file in each pass while holding locks. Applied the requested cap per
attempt, covering all such reads in both passes. Focused Go checks passed
again including an exhausted-budget fixture (bounded-go.log). The previous
ce917b8c pin set will be replaced in each owning commit before integration.

Final review complete by /root/threadless_review, gpt-6.2-sol xhigh.
No Blocking or other findings. All lanes passed subject to shared fallback
budget, including recovery guide placement and preservation, no migrations
or superseded history. Reviewer inspected the narrow correction and its test.
I checked the resulting diff and regression. Final runtime 56510a2b then
15aa40893cc33ca51b040e93d43c0306aaf36599, configuration one confctl pin
4790b5177b09d415b55ace4219c725310297fe95, workspace one nested pin
9698204d35697f17b13dd38bfe657dcbb9f8c922. Same reviewed bases.
Runtime NAR sha256-1anplxHmPAZqgiRMLYJmZSlmQjWCghYq0ambBNz+oAU=.
No unrelated input changed, deployment contract passed. Final diff hashes
c860437f0bb4690249364312bd40f87e3969747b2386d4206647e29bda4ac033,
0ff236af3167325645f60ef346d11a09de2a54879cafe3821a63589896a0d9d5,
d26c452ad6352f9c47b0a77901c55e0df1663ef25faf0c6efbcddb4fda0ecaf0.
CI run 49358561856 attempt 1. No system or Codex change.

Final Go checks 15aa4089, both downstream pushes and all comparisons captured.
Heads match remote feature branches. GitHub Check 49358561856 attempt 1 on
15aa4089 passed (session creation and essential package contracts).
Pre-correction 49356739043 also passed on ce917b8c. The CI watcher occupied
the single slot at launch, so the lead owns the local verification batch.
Started at 19:19:53 with package, ruby-verification, session-archive-lifecycle
and workspace default. Nix reports sparse workspace as dirty while native
Git confirms clean index and worktree (omits work/ and archive/).
Composed package rooted at gcroots/profile ->
/nix/store/qbhrqsghip060dmx58z7xqry17nwkpdz-dev-workspace-0.2.0.
Keep through activation. Test the identical rooted output in a second
VM using the project's fixture plus a single unrelated rollout move after
tracking_saved. Record gcroots/site until verified.

The local first batch hit mock WebSocket deadlines (5 s, observed 7.94
and 8.12 s) in TestRetryLoadedTerminalStatusController and a 20 s Ruby
subprocess deadline in TestProviderForkHostComposition at 24.26 s during
concurrent Ruby shards and VM execution. These tests are in unrelated
fixture setup and provider fork code. Check separately on the same inputs.
No edits to budgets or test commands. Exact host cause uncertain.

## Verification

Aggregate Ruby passed. Root gcroots/ruby ->
/nix/store/0p0nvw9cixs4sifybwb3dkn3vsxgylia-dev-workspace-ruby-verification,
derivation ra8k3nbyr4s2k9f9h9qkkvw9xpx5ilq7. All 14 shards accounted for,
including four dev_session shards covering 1,284 tests. The combined build
exited 1 on the two unrelated package fixtures described above, interrupting
the generic VM after two completed scenarios. Separately launched that exact VM
fxn7gn30ja3jpfrsjnzhx43gf7qqa1ay and package 5b8b1i1vdkj0bhaighh3q31vq8jl1q1d
without changing tests, flags or budgets. Retain the successful Ruby result.
Both CI jobs on final feature confirmed success.

The additional disposable site NixOS test used the exact qbhrqsgh application
output (driver pzrnskcgwaif2dq7ygh27jcsmjzlvypl, confirmed reference).
This matters because a path-source re-evaluation can include different
workspace files than the sparse Git deployment. The test watched for a
rollout open at tracking_saved, asserted the checkout was gone, and moved a
different one of 256 unrelated generated rollouts to archived_sessions.
Chromium received completion on attempt one with the same receipt and journal
ID. Original checkout and branch restored cleanly on revival. No journal left.
Script passed in 346.99 s, VM cleanup complete. Root gcroots/site ->
/nix/store/j9jnklzysyd9f3ps8lvz85jrpfxrdjb7-vm-test-run-selected-threadless-archive-race
(derivation bj2hvnf9gbjgzrcn68zysqsmyapk1k72). Keep the test roots until
the corresponding outputs are verified, profile root through selection.
All claim, machine, coordination and integration contracts, native Codex
ysb5ayhlyp60jd4yjdagcsnpdm4fa6i1, team and provider catalogs unchanged.
Cleared temporary Go cache and removed verified Ruby and site VM roots after use.

The separate package check passed unchanged at 19:50:45, including both
previously affected fixtures. Its gcroots/package link was verified at
/nix/store/ln6g42rq33z7y08mcfssz7g1h9vmdcin-dev-workspace-0.2.0
(derivation 5b8b1i1vdkj0bhaighh3q31vq8jl1q1d). Test output no longer needed.

Full archive lifecycle VM passed all 11 subtests in 1,925.83 s with
teardown complete. Verified gcroots/vm ->
/nix/store/fr2s53wn9yg7f6yka0r0fr0xxzdd6qd8-vm-test-run-dev-workspace-session-archive-lifecycle.
Removed both VM and package roots after verification. Final pre-merge
comparisons, histories and diffs match the four final commits and hashes
above, with no migrations, superseded approaches or pin duplication.
Remote bases unchanged. All approved for fast-forward integration under
the user's continuing merge and release instruction.

## Fast-forward integration and deployment

Merged each exact head above, pushed master over SSH, verified remote
equality, released all three repository claims and removed the clean
detached targets. Runtime 7e291da1, configuration 580a14d8, workspace
3e4686b0 with tracking lock. The initial local nix print-dev-env setup
needed nounset disabled inside the shell initialization before acquiring
the configuration claim. Used the normal project hooks. No tracking or
other changes staged in the shared checkout. Runtime master CI 49369045568
attempt 1. Next verify exact profile output before switching aitherdev.

## Live profile and ownership

Verified machine 508f63f0-8042-4fb7-beed-840384b63d0a from configuration
4790b517 at machine:github.com/vpsfreecz/vpsfree-cz-configuration:cz.vpsfree/machines/aitherdev.
Remote master proof at 20:13:53 CET for the three exact merged heads above.
Unchanged vpsFree extension eabf68d87b6a5b966306577697df735627602094
is an ancestor of master 17a05f25385a49b62007db87c1a0313e8f2b5613.
Unchanged codex-web aac93d0a3eaaa08b8fde5c9ecb8c051f53d238d2 matched
master. Source and profile roots in gcroots/ both matched the reviewed
output below. No unmerged feature lineage.

workspace-host switch --source worktrees/2026-12-14-threadless-archive-discovery/workspace
exited zero at 20:16:50 CET with user profile 376 and live portal PID 4088886
on /nix/store/qbhrqsghip060dmx58z7xqry17nwkpdz-dev-workspace-0.2.0.
Predecessor 375 /nix/store/pc85sccc6xlx21bpqfn4nkkbhn99jccv-dev-workspace-0.2.0
retained for diagnosis. No pending activation. Both system profile and live OS
unchanged at /nix/store/7r46qwg4lvzs0072k8ay030w958pcl0y-nixos-system-aitherdev-26.11.20261211.66c57d8.
Native Codex 963065 /nix/store/ysb5ayhlyp60jd4yjdagcsnpdm4fa6i1-codex-package-0.177.3
and tmux 1917 stayed active. Naming version/provider startup passed, native
started. Both tracking and auto-archive timers active. Portal health OK, original
VPSAdminOS page HTTP 200, operation idle, retained thread unchanged in authority
and tracking. Both requested archives synced and no outstanding archive journal.
Private original operation evidence retained under administrative-recovery.

Confirmed the held machine claim again before release. At 20:18:51 CET,
dev-session coordination claim-status showed all four claims released.
Verified independent protection of the active store output by profile-376-link,
then removed both temporary links in gcroots/. No remaining test roots.
Both archived pages and the original active page returned HTTP 200 after
the switch. The three registered worktrees are clean at their final heads.
Retain the feature branches and current tracking for follow-up.

[Master check](https://github.com/aither64/dev-workspace/actions/runs/49369045568)
attempt 1 on 15aa40893cc33ca51b040e93d43c0306aaf36599 completed successfully
at 20:20:30 CET. Both session creation smoke and essential application
contracts passed. Extended archive coverage ran locally as recorded above.

## Follow-up design evidence

The user asked for a better design after discussing the 8,269 saved
conversations. The existing tracking initiative still has no native roster.
Compared archive-check, dev-session, session_observation, observation_receipts,
workspacecodex, teamruntime and codex-web aac93d0a. Inspected the experimental
schema generated by the installed 0.177.3 binary in a disposable home.
ThreadListParams accepts cwd and ancestorThreadId. ThreadLoadedListParams
accepts cursor and limit only. ThreadMetadataListParams requires a thread ID.
Removed the disposable outputs on exit. The October 4 archive reliability
design documents a saved file absent from the native index. The installed
archive recovery guide still requires detection of such imports.

Checked the traffic estimate against the four fresh explicit threadless
observer calls and two header passes per proof. Actual retries and native
reads may add more. Checked formatting, clean project worktrees and the
portal viewer and download against the local design. No prototype, product
documentation change, implementation review or runtime test in this phase.
No outstanding design work. The deployed generation 376 fix remains unchanged
by this follow-up.
