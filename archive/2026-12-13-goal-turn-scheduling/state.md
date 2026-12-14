---
lifecycle: archived
---

# Lead workload, team reports and queued requests

## Current decision

Deployed and verified workspace profile 373 on aitherdev. The lead
fast-forwarded all three remote master branches and released the machine
at 09:17:22 UTC on 14 December. No open claims or deployment effects.
Post-merge CI passed and cleanup is complete. No outstanding work.

The optional queue reminder stays off. Existing leads retain their goal
instructions until an explicit idle refresh. No real-model cost or latency
improvement was measured. See [deployment and integration](#deployment-and-integration),
[review and checks](#final-reconciliation-on-14-december) and
[design and measurement limits](design.md).

- [dev-workspace cef40bf9](https://github.com/aither64/dev-workspace/commit/cef40bf9c67fbccee83dd984bea182ccff0035d8)
- [workspace ad4c467d](https://github.com/aither64/vpsfree-cz-workspace/commit/ad4c467d30f054466fefe7e447b3441b05d069f9)
- [vpsfree-cz-configuration 053c2d23](https://github.com/vpsfreecz/vpsfree-cz-configuration/commit/053c2d233608f9bf2e438cf789723f9d483e5b8f)

## Status

- [x] Establish a separate tracking record at the user's request.
- [x] Verify that the observed queue delay occurred inside one active turn.
- [x] Reassess cost attribution, native capabilities and alternative designs.
- [x] Record the revised proposal and practical validation plan.
- [x] Implement the approved design, run focused checks and commit both branches.
- [x] Complete independent review and address findings.
- [x] Run broader verification and publish development branches.

## Release approval and checklist

The user directed “okay, aitherdev can be deployed using vpsfree-cz-configuration.
merge when verified and release aitherdev.” This covers this initiative's
dev-workspace, workspace and vpsfree-cz-configuration branches into master,
aitherdev and the matching workspace application. The follow-up explicitly
requires waiting for the current owner, then reconciling and proceeding.
The previous owner integrated its changes separately. The user then said
“it should be merged, so continue”.

- [x] Confirm release of claim cf0b6efe-6a98-4080-a45c-f854834540f0 and
  check fresh SSH default refs and deployed profile.
- [x] Reconcile the runtime and verify focused checks on the live baseline.
- [x] Verify final pins, consolidated history and independent review.
- [x] Verify the combined package, native integration, host build and CI.
- [x] Confirm the ten deployed provider commits landed separately.
- [x] Refresh targets, compare the effective sources and recheck live
  registration and machine identity. Keep public site refs based on the
  remote default and exclude unrelated tracking commits.
- [x] Deploy the application, check continuity, integrate the three
  approved heads, verify remote lineage and release the machine.
- [x] Verify post-merge CI and remove transient verification files.

## Deployment and integration

[Runtime master Check 49251793150, attempt 1](https://github.com/aither64/dev-workspace/actions/runs/49251793150/attempts/1)
passed on cef40bf9 at 09:23 UTC. Essential application contracts and
session creation smoke succeeded. Three manual extended jobs were skipped.
The site has no workflows. Configuration has only scheduled and manual
updates. Removed temporary logs, claim inputs, hook traces and the launch
comparison script after verifying terminal results and no remaining users.
The coordinator retains the claim records. The session remains open.

The ordinary workspace-host switch --source from the clean ad4c467d
site worktree returned 0. Observation reached its 120-second threshold
before completion. The original process then exited with matching status
file and log. No retry. Selected profile-373-link roots
/nix/store/7f6zjcdgxmqzbjv3vl95nlc3sqgjz4wz-dev-workspace-0.2.0.
The portal and router run from that package. Health returned ok, the
session page served app.js v116 and the naming child and socket are live.
The provider worker, tmux, coordinator and timers are active. Provider
selection is unchanged. Read-only compact roster returned nine entries
in 1,983 bytes. No reminder threads configured. No bulk refresh. Codex
PID 612508, invocation 4f2c4fd350a246d1b9d6de686b913c81, registration
hash and socket inode below are unchanged. Maintenance still reports
the previous completed operation. Live and boot OS remain 26.05.

The lead checked each final range against independent review. Normal
fast-forward merges and SSH remote equality passed for runtime cef40bf9
and workspace ad4c467d. Both repository claims were released. The shared
master stayed checked out. No unrelated files were staged. The first
configuration shell inherited project gems in the coordinator CLI before
admission. Applied the [documented environment isolation](../../notes/dev-workspace/2026-11-25-coordination-cli-nix-gems.md)
to dev-session only, keeping all project hooks in their Nix environment.
The first fresh target check found be6f933d and released the claim before
any merge. That change touches only porting docs, their index and mkdocs.
Rebased 0cf411c9 cleanly to 053c2d23. Range-diff reports the single pin
unchanged. No migration or additional update. Both lock bytes and the
deployment contract match. The 0cf411c9 build still verifies the same host
inputs and code. Its generation metadata refers to the tested revision.
No host activation or application input changed. Published by scoped
lease, verified both remote refs and captured the updated comparison.

The clean be6f933d target fast-forwarded to 053c2d23. Git trace
confirmed successful post-merge hook execution. The ordinary SSH push,
remote equality and repository release succeeded. At 09:17 UTC on
14 December a fresh SSH check confirmed each default HEAD, master and
retained feature ref equals the exact final commit linked above. Runtime
9165a8b4 is an ancestor. The extension eabf68d8 is in upstream 17a05f25
and codex-web 662375a6 equals its upstream master. The complete input
graphs are the committed site and configuration flake.lock files with
SHA-256 9c079ac8cab5f764f96350abcc55dbbd7bc6f870212f6013d7a68667caee1ca4
and 2be1e62ed10e823bfd21c54d62ca6498e05b5de16335ce95a6c020ced542e718.
No unfinished deployment, recovery or Git effects remain.
The held claim was verified immediately before release. The subsequent
claim inventory showed all five requests released. Removed the clean
detached merge targets and the session-only candidate GC root after
checking process and mount references. Nix confirmed profile-373-link
still protects the selected closure. The confctl-managed generations stay
under normal retention. All feature refs and registered worktrees remain.

The final build and switch observation used the original installation's
Luna/low utility and catalog recorded below. The switch exited after the
observer stopped. Original exit and live verification settled that outcome.
The post-merge check uses the installed profile 373 Luna/low utility
dw_dd4ccd3d5244558280f19b42b9426820749200a0f264e29b from catalog
eab6a31dbdb8c842fbac814eb8ff98b335133eb610dccb85d0debca2ab80aa2a
with full access. No registered monitor tool was available in this chat.

## Final reconciliation on 14 December

The final independent history and compatibility recheck by
/root/final_review, gpt-6.2-sol xhigh, found no issues after the other
initiative merged. SSH confirmed five unchanged runtime commits from
9165a8b4 to cef40bf9, two site commits from ddd463c2 to ad4c467d, and
one generated configuration pin from ff3d977f to 0cf411c9. No migrations,
superseded approaches or repeated pin updates. Range-diff matched site
8de245da5 to cd621ec66. Compared with 5a6703f3, all site sources outside
the excluded work and archive trees are identical. Configuration matches
the full 03af8ccd tree. The extension, follows and unrelated inputs stayed
fixed. Both runtime locks now advance 9165a8b4 to cef40bf9 with the
reviewed NAR hash. No behavior, fixtures or CI configuration changed.
The focused native and package results below apply to the same runtime.
Rechecked the instruction suite, deployment contract, full branch history
and whitespace on the final heads. Published both refreshed feature refs
with exact leases and verified all three via SSH. Captured both new
comparisons. The runtime head already has an immutable comparison from
3ef0edf7, reconfirmed with that explicit base. Its current delta starts
at 9165a8b4. The provider merge independently brought 2bd3cb22 and the 90
earlier coordination commits into remote master. Our site range adds none.

Prepared clean detached targets for dev-workspace and configuration
under the session's local temporary directory. The configuration shell
passed bundle check, Overcommit 0.76.0 and executable hook checks.

The final batch on ad4c467d and 0cf411c9 passed with exit 0. Luna/low
final_build checked the composed default, agent-instructions,
agent-team-policy and provider-fallback-composition, then ran confctl build
--yes cz.vpsfree/machines/aitherdev. The sparse site checkout had no Git
changes despite a Nix dirty warning. The profile matched the protected,
previously tested store path exactly. The confctl generation at
.confctl/generations/cz.vpsfree:machines:aitherdev/2026-12-14--10-06-53/toplevel
roots /nix/store/45i1n0hhlqlvh9d6l7cy9zmxfjbh5rrq-nixos-system-aitherdev-26.11.20261211.66c57d8.
Checked generation metadata, input NAR hash and Nix root. No system
activation. Keep confctl generations under normal retention.

Machine claim d59f02ef-45cd-42c9-a384-4357721c7049 became held and
verify-machine confirmed cz.vpsfree/machines/aitherdev at 0cf411c9.
The switch uses the site feature as source, with existing policy 5,
registration and Codex version. Preserve the prior generation and use
the runtime's forward recovery procedure if activation is incomplete.

## Earlier release preparation

Predecessor generation 372 used site d744c198 and runtime 9165a8b4,
live policy 5. Both were then published outside master. The prior configuration
75de65c3 was built only. Both live and boot system point to
/nix/store/7xyjhgdca6cf9hpls0d71cxfp6mm8rpw-nixos-system-aitherdev-26.05.20261204.64ac961.
The latest configuration default uses 26.11. The application-only decision
and supporting input comparisons follow.

Rebased the five commits onto the ten deployed provider commits without
changing that history. Range-diff from 3ef0edf7..676767f3 to
9165a8b4..67798d90 shows only the cache version change in the queue
display commit. All three templates select app v116 and the existing
version regression requires newer than v115. Published and verified
67798d9026c6a8310680b70b20b0fcab31df3b10. Runtime focused Ruby tests
(28 assertions), browser and Pi syntax checks and Go policy, browser,
queue and team checks passed in 72 s. Native watcher rollquick used
the same utility policy as below, from selected package
/nix/store/br1rk6yi4pqw3hmvvzf28v67lrd2zyky-dev-workspace-0.2.0.
The site feature 0522ee7e rebased without change to a3962bb7 on
2bd3cb22 (tracking-only changes from cfd36b10). No migrations.
Removed the session-owned disposable scripts and logs under
/tmp/goal-rollout.7tfjUzEz after all checks exited and references cleared.

The first combined pin pass used the following intermediate heads.
The workspace before the ancestry correction used the nested
input and configuration 52bf7ba6e711f1b8d9e5c588ddb876f3164de14f uses
confctl inputs channel set --commit dev-workspace devWorkspace.
The only locked object change is the runtime at narHash
sha256-izfRRPxDvJN+/orqHb/RNiQ0yxw3L+Onq2DWTjUDerw=. Extension eabf68d8
and follows paths are unchanged. Generated message width warnings only.
The instructions suite passed (10 tests, 234 assertions) alongside
bin/check-dev-workspace-deployment and all diff whitespace checks.
Captured comparisons against 3ef0edf7, cfd36b10 and 4ec75825 respectively.
The same independent reviewer received all four lanes on the combined
series with the two consumer pins, each selected once. No original provider
pin commits are on these consumer branches.

The configuration's operations guide calls for an application-only
switch when no host update is needed. Aitherdev uses the generic host
module and native Codex package. The host tree from 934e382f and all Nix
sources and inputs from 4985cf45 are unchanged. A system switch would
introduce an independent 26.11 upgrade. Build the matched configuration,
leave the running OS intact and use only the workspace profile.
Protect the candidate on the local store under gcroots/cef40bf9/profile
until selection and root verification, and the host build under its
confctl generation until the build and compatibility checks finish.

## Release review and revised pins

The same independent reviewer inspected all four lanes on 3ef0edf7..67798d90,
cfd36b10..7e8bc63e and 4ec75825..52bf7ba6. No migrations or redundant
updates. The risk finding identified that changing the resolved lead text
invalidated exact retry bindings, including in-flight recovery. Restored
the default lead and enabled thread policy exactly to the deployed version.
Only the existing retained goal item at creation or explicit activation
clarifies follow-ups. No change to proof, retry or fallback logic. The
automatic goals guide also addresses the advisory on tool descriptions.
Policy 5 redirects calls, while discovery remains with the launch helper.
An idle refresh can pause an active goal. Do not refresh retained threads
in bulk or restart the daemon. The site catalog covers new role choices.

The site feature was briefly published including local master
2bd3cb22 and 90 unrelated coordination commits. Corrected the branch
with a scoped lease to 7e8bc63e from cfd36b10. Range-diff verified the
same two patches. Trees matched outside work and archive. No default
branch mutation. The reviewer confirmed this cleared the history finding.
The removed range introduced 1,823 distinct Markdown or YAML blobs relative
to the remote default. The registry had no sensitive matches among 82
affected slugs. The GitHub API returned 200 for the old commit metadata by SHA without
authentication even after correction. Reported to the user.
Keep local tracking separate from public feature and default refs.

All three revised heads were verified by SSH and captured for comparison.
Runtime cef40bf9c67fbccee83dd984bea182ccff0035d8 keeps the same ten
deployed commits and folds the corrections into b0804948 and 05f6f6c5.
The other three patches are unchanged. The two consumer pins each replace
their earlier selection in one commit, preserving extension and follows.
Site 5a6703f3cc1a353e470050edfc0e91b0021badea and configuration
f5a22098fe51179ff3e1a7827e8cfe6cc2105fad both select
sha256-SYvchlj/78z6G05hzCaU8eWMIb1I2B5cUvW9VzSXCZM=.
Passed the same focused checks plus provider fallback and proof tests
(85 s, Luna/low retry_checks), instruction suite (234 assertions), lock
contract and whitespace checks. Compared lead_policy.go and all goals.go
source outside GoalPolicyInstructions with 9165a8b4 byte for byte. The same
independent reviewer checked the delivery and compatibility change on
all three exact ranges, found no Blocking or Important issues, and
confirmed the retry, documentation and history findings resolved.
The intermediate Check run 49179341578 attempt 1 passed on 67798d90.
The final run 49180203608 attempt 1 targets cef40bf9. Native utility
rollbuild owns the combined build and isolated native tests. Live profile
372, policy 5 and the native launch marker passed the baseline check.

## Release build and preflight

[Check 49180203608, attempt 1](https://github.com/aither64/dev-workspace/actions/runs/49180203608)
passed on cef40bf9. Both essential contracts and session creation smoke
passed. The three extended jobs are manual. The workspace has no workflow
and the configuration has a scheduled update.

On aitherdev, confctl build --yes cz.vpsfree/machines/aitherdev produced
.confctl/generations/cz.vpsfree:machines:aitherdev/2026-12-14--00-47-43/toplevel
in the configuration worktree. Nix reports that root for
/nix/store/6vcma2831l6n4vkq6g67qxvircvd7zqk-nixos-system-aitherdev-26.11.20261211.66c57d8.
The generation records cef40bf9. Its devWorkspace input NAR hash matches
both locks. Build only. Keep the generation under confctl retention.
The local profile root gcroots/cef40bf9/profile protects
/nix/store/7f6zjcdgxmqzbjv3vl95nlc3sqgjz4wz-dev-workspace-0.2.0
until confirmed profile selection or supersession. Verified both registered
roots with nix-store --query --roots. The candidate registration helper and
live marker agree on invocation except for the expected reporting helper
path. Both use the same policy 5 contract, Codex package 3shrjqbc and
current child capacity. The runtime, machine identity, claim and fallback
contracts match. The coordination adapter executable path changes. The
current daemon has PID 612508, socket inode 18744488 and registration hash
83a48389ac76516a8e2f81215b9d86471fd3bbcdce6fbcd29afbae58820f3834.
Recheck at activation.

Configuration master moved to 3a1fa946aed01db65d20ac7d649b626cfc111949
while the runtime suite ran. The generated commit rebased cleanly from
f5a22098 to 03af8ccdc7f0580b0057500caae488416ff7f289. Range-diff shows
identical patches. The changed inputs are vpsadminServices and vpsadminWebui.
Neither belongs to the four inputs recorded in the aitherdev generation.
Other changes were confined to vpsAdmin API assets and docs. No module,
channel, flake definition, hook or aitherdev input changed. The single
devWorkspace selection remains identical. Reran the lock comparison,
deployment contract and git diff --check, verified SSH publication and
captured the new comparison. Runtime and site tests remain applicable.

The combined run exited zero after about 14 minutes. The native tests
TestNativeGoalPolicyRetainedOverlay (2.61 s) and TestNativeQueueNoticeFIFO
(3.04 s) passed on isolated Codex 0.175.0. The fallback PATH warning had
no effect. The retained enable and revoke items reached the scripted model
without extra turns and survived the restart check. FIFO still preserved
both client IDs. The runtime package suite, composed default profile,
agent-instructions, agent-team-policy, provider-fallback-composition and
aitherdev build passed. No local kernel build. The host build evidence
is for f5a22098 and applies to the unchanged aitherdev inputs on 03af8ccd.
No measured real-model savings or hard queue latency bound.

Fresh SSH verification at 00:03 UTC on 14 December confirmed all three
final feature heads above and defaults 3ef0edf7, cfd36b10, 3a1fa946.
The 15 runtime commits, two site commits and one configuration pin match
the reviewed changes. No obsolete history, repeated pins or migrations.
The disposable target checkouts passed cleanliness and hook preparation
and were removed while awaiting the provider merge. New targets and final
root disposition are recorded above.

## Repositories

Registered with dev-session worktree add under
`worktrees/2026-12-13-goal-turn-scheduling/{dev-workspace,workspace,vpsfree-cz-configuration}`.
The configuration branch was created at 4ec75825 on master before the
wait. The post-checkout hook could not find its bundled gems outside the
repository shell. The repository shell passed bundle check, Overcommit 0.76.0 and the
post-checkout hook. The dev-workspace channel maps to devWorkspace.
The shared checkout remained on master throughout the rollout.

## Evidence

The user authorized tracking after the initial in-chat investigation.
`dev-session current` found no bound workspace session. Created a separate
initiative with `dev-session start 2026-12-13-goal-turn-scheduling --as-is
--no-codex --no-attach --json`. Its receipt has a null thread ID and the
team query confirms that there is no retained lead or roster. This chat
owns the reassessment.

The original example had a queued message waiting over 16 hours during
one goal turn. A small scheduling simulation exercised ordering and
deduplication. It established neither runtime support nor token savings.

## Reassessment evidence

- The fixed window, method, results and proposed paired trials are in
  [design.md](design.md). Read-only native history and queue data supplied
  counts and times. The independent sample selected existing tracked,
  ordinary session manifests under work and the December archive and
  counted completed lead turns since 1 December UTC. Individual contents
  and raw logs stay with their original owners.
- The installed Codex 0.175.0 experimental JSON schema exposed steering,
  interruption and queue operations. The [client's conditional steer](https://github.com/aither64/codex-web/blob/662375a61c6dd1618a90571ee9f4a79db5c3aa93/codex/conditional_steer.go#L12-L20)
  only targets a particular active turn. The [package contract](https://github.com/aither64/dev-workspace/blob/3ef0edf7ffd0244c6123289f5d0aab1367e0978c/docs/codex-package.md#native-cache-policy)
  consumes published native binaries. The separate local Codex source
  snapshot is useful for understanding internals but does not prove a
  method is exposed by the installed version.
- Read-only replay at a fixed cutoff produced 101 extra boundaries using
  the previously suggested timer and response count. Savings and delivery
  guarantees remain unverified. No change to a running session was needed.

## Implementation evidence

Native schema inspection shows queue IDs but no creation timestamp.
Use observed duration and label it as such. The advisory must preserve
the managed retry contributor proof without canceling the current operation.
Removed the initiative's disposable schema, projection fixture and check
logs under /tmp/goal-turn.pGsE9L on aitherdev after all processes exited
and no references or mounts remained. No retained build outputs or roots.


## Independent review and verification

Runtime 87c9de15 and site f2b67a2a include the goal and reporting rules,
compact live roster, observed wait display and disabled notice experiment.
No migrations, dependency updates or existing receipt format changes.
Reviewer selection uses the installed delegated review role (Sol 6.2,
xhigh) because the initiative has no retained roster. All four lanes
apply at high risk given native input delivery and persistent receipts.

The focused Ruby list checks passed (28 assertions), as did JavaScript
syntax, Go policy, delivery, retry, admission and shipped browser checks,
and the site's instruction suite (10 tests, 234 assertions) and catalog
evaluation. The instruction byte limit required moving details to the
routed procedure. The browser test needs its Go handler fixture and the
test clock in the VM. Native integration compiled at this stage and ran later as recorded above.

The standalone reviewer `/root/final_review` (gpt-6.2-sol, xhigh) reviewed
all four lanes for 3ef0edf7..87c9de15 and a205f488..f2b67a2a. No blocking
findings, superseded commits, migrations or repeated update streams.
Documentation placement and preservation passed with a rollback gap.
Three Important findings and one Advisory led to changes.

- The shared raw event tap copied notifications for unselected leads.
  Reuse portal queue mutations and existing activity summaries instead.
  Check only the selected thread on a new turn or changed blocking state.
  No timer remains after an empty queue. A queue read gets one entry and,
  only for a nonempty queue, the last turn without items. Independent
  retries are bounded. Each lead has one pending signal and one worker.
- An uncertain steer can require a paginated history lookup under locks.
  Bound the whole mutation to a 500 ms context deadline, including SDK
  recovery. A cancellation after ten full history pages freed admission,
  let another request queue and recovered the original receipt exactly once.
  Local I/O and cleanup can exceed a context deadline.
- Store reminders separately under submissions so host package checks
  cover them. Preserve this store when disabling the trial or rolling back.
  Document that disabled trials stop reconciliation as well as dispatch.
- Keep the first observation across temporary disconnects when the same
  pair reappears. New workers and page reloads restart their own clocks.
  The deadline test covers both outcomes.

The Go checks for the adapter, queue, and 120-conversation idle fixture
passed. For a CLI size comparison, a disposable workspace returned eight
installed presets and no roster (112,793 bytes full and 48 compact).
Adding a modeled five-member roster from the installed delegated preset
gave 126,997 and 1,133 bytes respectively. This measures tool output only.
A rebase over tracking-only changes from a205f488 to 51a222a9 preserved
the site patch (range-diff f2b67a2a = d5e070db).

The same reviewer assessed the revised design at a9999e6c and d5e070db.
The four findings were resolved. An additional Important finding identified
the browser's POST to queue/reconcile on each refresh. Restricted signals
to explicit enqueue, delete, start and reply operations. The regression
includes the real POST/GET refresh pair and deletion of a queue entry named
reconcile. Focused web tests passed. Folded this narrow fix into 676767f3.
The review and range-diff confirm no change to migration or pin inventories.

## Native queue and publication

The opted-in TestNativeQueueNoticeFIFO passed in 2.72 s with the pinned
Codex 0.175.0 binary, temporary home, socket and scripted local provider.
The warning about temporary PATH aliases did not affect the test. The
adapter attempted the same reminder twice, left both original queued
messages in place and observed one reminder and both original client IDs
in order in actual native turn history after a cooperative response.
This bypasses the scheduler delay. The timer, release triggers and
admission path have their own focused tests. No paid model trial ran.

The dev-workspace SSH remote verified 676767f319b78239d9746c39a4423b0d52ff036a
on 2026-12-13-goal-turn-scheduling. Captured the comparison from 3ef0edf7.
[Check, attempt 1](https://github.com/aither64/dev-workspace/actions/runs/49128612557)
passed on that head, including essential application contracts and session
creation smoke. Both worktrees remain registered in portal.yml.

The runtime package check and both workspace checks passed in one
841-second Nix build with --no-link --print-build-logs on 676767f3 and
d5e070db. The targets were checks.x86_64-linux.package in dev-workspace,
agent-instructions and agent-team-policy in the workspace. Native and Nix
verification used fresh Luna/low watchers native_fifo and packages.
Installed package 20099m0a47krb26fjv5ads45h3svyyp3-dev-workspace-0.2.0,
catalog 54c79c454ebaece417c854fba158866eb41fa593259c0b9e6c1c7d9c910305f1,
utility dw_0b421f696302f22a40d4903ffc492411a937c96d4f44cffc, full access.

The shared master at 51a222a9 included 88 unpublished commits confined
to work/ and archive/. To avoid publishing those unrelated records, the
site feature was rebased onto remote master cfd36b109 for publication.
Range-diff from the original reviewed f2b67a2a and d5e070db shows an
identical patch. All files outside those two tracking directories were
byte-identical. The flake excludes both from workspaceSource. The earlier
Nix results remain applicable. Reran the instructions suite on 0522ee7e
(10 tests, 234 assertions) and checked both final diffs for whitespace.
The workspace remote verified 0522ee7e7df7dd7c111efaf28d3f4bf50c06522e.
No site GitHub workflows. Captured both final comparisons. No new
dependencies, migrations or obsolete history at that checkpoint.

## References

The runtime guides cover [automatic goals](https://github.com/aither64/dev-workspace/blob/cef40bf9c67fbccee83dd984bea182ccff0035d8/docs/automatic-goals.md),
[team reporting](https://github.com/aither64/dev-workspace/blob/cef40bf9c67fbccee83dd984bea182ccff0035d8/docs/dev-sessions.md),
and [trial settings and rollback](https://github.com/aither64/dev-workspace/blob/cef40bf9c67fbccee83dd984bea182ccff0035d8/docs/workspace-portal.md#optional-queue-reminders).
The [site package workflow](https://github.com/aither64/vpsfree-cz-workspace/blob/ad4c467d30f054466fefe7e447b3441b05d069f9/docs/agent-teams.md#package-workflow)
owns role expectations. Existing retained settings remain intact.

The [configuration deployment guide](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/053c2d233608f9bf2e438cf789723f9d483e5b8f/docs/operations/codex-providers-aitherdev.md)
covers application-only selection. The [runtime update guide](https://github.com/aither64/dev-workspace/blob/cef40bf9c67fbccee83dd984bea182ccff0035d8/docs/workspace-updates.md)
covers continuity and forward recovery. The [workspace publication note](../../notes/dev-workspace/2026-12-14-workspace-publication.md)
records the ancestry check for future releases.
