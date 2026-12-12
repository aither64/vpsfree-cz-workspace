---
lifecycle: archived
---

# 2026-11-27-portal-unloaded-activity

## Status

Complete: fix independently reviewed, all checks passed, all three exact heads
merged to remote master, and application deployed/verified on aitherdev.
Machine claim released; no remaining work or blockers. Reload an existing portal
tab to load the corrected browser code. See [rollout](rollout.md).

- [x] Diagnose unloaded transcript status rejection.
- [x] Implement and run quick browser checks.
- [x] Commit and independently review.
- [x] Publish/pin and complete package/system verification.
- [x] Merge approved repositories and deploy/verify aitherdev.

Stable portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-27-portal-unloaded-activity/

## Next actions

No further action required. Session remains open; no archival or service stop requested.

## Documentation

## Repositories

- dev-workspace: bbe27c6ffb5f367e7be9a4ce45bffdf34185854f →
  907c14ca67a9f6ad10bf114b084510a3f84ae283 (published feature branch).
- workspace: 35be004e2 (shared master at rebase) →
  58f9796af50b3d0c2b40aa0bc6f16f53a6db54a2.
- vpsfree-cz-configuration: dc1449bd244d5c601dadf99444b56d7d1eb844b9 →
  18a6854b20f91d98feb73be5d953eddd3888ae47.
All feature worktrees are below worktrees/2026-11-27-portal-unloaded-activity/.

## Commands run

dev-session current reported no session; created this initiative with
dev-session start portal-unloaded-activity --no-codex --no-attach --json.
Verified its explicit environment identity. Team list reports no valid lead
thread: this threadless initiative has no retained roster. Lead owns bounded
implementation; mandatory review will use the installed catalog fallback.

## Results

Quick checks: JavaScript syntax and all 36 read-cycle browser tests passed.
TestShippedBrowserClientMatchesSessionAPI passed through the Go harness in the
declared Nix shell (43 seconds including setup); browser-contract.log contains
output. Directly invoking its Node helper first failed because the required
fixture server URL was absent; corrected to the existing Go harness, no product
failure. The checked patch is exactly the committed three-file tree.
Matching workspace/configuration runtime validator passed for 907c14ca.
Configuration Nixfmt and commit hooks passed; generated message retained its
ordinary width warning.

Configuration worktree creation initially failed its inherited hook outside the
declared shell. Installed/signed hooks and completed checkout in nix develop.
Invoking dev-session inside that Bundler environment loaded incompatible Ruby
native gems; ran the normal registration command outside that shell instead.
No hook bypass or source workaround was used.

Review selection: no retained roster in threadless session. Installed default
development catalog 4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922
selects delegated/reviewer, gpt-6.1-sol at xhigh. All four review lanes apply;
overall high risk classification reflects the authorized host/profile rollout,
while the actual code change is a bounded display-only fix. See review-packet.md.

Five sampled unloaded Codex sessions returned HTTP 200, fresh idle timing and a
matching terminal turn, but transcript status notLoaded. The deployed browser
projection rejected these. Executing its exported function on three live response
pairs reproduced the exact label; changing only transcript status to idle made
the projection accept the data. Native status must be retained; the fix must use
the existing recovery proof instead of unconditional status normalization.

## Open questions

## Cleanup

Preserve unrelated shared workspace changes. No service stop or archive requested.

## Final review and rollout composition

Independent reviewer /root/final_review (gpt-6.1-sol/xhigh) found one Important
pending-read display issue: proof revocation did not immediately clear Idle.
Fixed via the existing badge's recovery callback forcing a coherence update;
the regression uses production badge construction. All 36 focused tests pass.
Reviewer inspected the narrow remediation and found no further issue. All four
lanes are complete; one logical commit per repository, no repeated pin streams,
no obsolete history, no migrations, and documentation placement preserved.

The rollout source profile-source preserves the exact installed extension
39470c642bace7a09d25194aea30100575c5efe2 while selecting runtime 907c14ca.
It differs from the committed workspace solely in the extension URL and locked
node; compared with installed composition, only the runtime node changes.
Independent affected risk/scope review found no issues. Preserve this snapshot
through activation/recovery; do not integrate unrelated extension changes.

Workspace pin was rebased over tracking-only shared master 35be004e2; range-diff
proved exact patch equivalence (51d158873 to 58f9796af). User's merge approval
remains applicable to master in all three repositories.

CI: current runtime run 46016097070, attempt 1, workflow 354263807, completed success (essential application contracts
and session-creation smoke). Superseded
run 46014890379 was canceled after final runtime publication.

Final branch pre-merge inventory: runtime 907c14ca (3 files), workspace
58f9796af (2 pin files), config 18a6854b (one generated lock file). Full ranges
and final diffs agree with review; no obsolete implementations or repeated pins.
Comparison snapshots captured for all three exact heads. No migrations.

Verification watcher /root/package_build uses installed qd92rjc86 catalog utility
gpt-6-luna/low, full_access; native policy confirmed disabled sandbox/never
approval. Its operation owns package check, rollout-profile build and aitherdev
build logs. Runtime CI observer is unavailable in the threadless CLI initiative;
parent used bounded read-only attempt queries and terminal success proof.

Typed aitherdev claim 18315baf-f895-449f-b495-fccc4c29dda1 is queued for
activation. Existing settled ownership can be resolved under current workspace
retention policy; private administrative evidence is excluded and untracked.
No machine mutation has occurred. CLI claims use dev-session coordination;
workspace-host coordination exposes global status/guide, so its acquire attempt
was read-only refused and corrected to the supported command.

Runtime 907c14ca was fast-forward merged and SSH-pushed to dev-workspace/master,
with fresh remote equality proof. Merge claim489262aa released immediately.

Full package check passed: original session91439 exited0 after ~9m55s and output
/nix/store/sarfm9r4f8ww912kwj0hrsxwgkjwn0sy-dev-workspace-0.2.0 is valid.
The utility incorrectly reported exit1 based on a harmless Codex /build warning;
parent inspected its authoritative tool receipt and resolved the exact cached
check again (0.9s/exit0; tests not rerun). Profile build first failed because Nix
inferred parent Git and rejected untracked snapshot; relocated byte-identically
to /var/tmp/portal-unloaded-activity-profile-x9703b6y. Confctl build first stopped
at confirmation EOF; corrected to documented --yes. Both corrected builds run
concurrently under visible parent monitoring (watcher control unavailable for
retry); sessions52094 and1994. No code changes or test workaround.

Corrected builds passed: profile session52094 exit0, candidate
/nix/store/2d3wrax9x2jl1b59zxi30nvmn93zdzir-dev-workspace-0.2.0;
aitherdev session1994 exit0. Workspace pin58f9796af fast-forward merged/pushed
to master under repository and tracking locks; remote equality verified and
claimd9943509 released. Unrelated shared index/working files preserved.

Activation narrowed to application-only under the configuration operations
guide: current host runtimebbe27c6 and final907c14ca have identical host modules
and scripts (entire runtime delta is app.js, browser tests and reference text).
Building current configuration also selects newer Nixpkgs0dc498bf versus live
94c3211b, so system activation would introduce an unrelated OS update. Keep the
built system as verification, merge its runtime pin for future normal deployment,
and switch only the workspace profile now. No new compatibility layer: unchanged
host contract, native package, machine identity policy and all contract JSON
files match installed package. Coordination catalog differs solely by generated
confctl-adapter store path for the same preserved extension source/new runtime.

Configuration18a6854b fast-forward merged and SSH-pushed to master; fresh remote
equality proof, hooks passed, claimcabaf998 released. All three registered exact
final heads are now merged. App activation session24705 started through ordinary
workspace-host switch with source /var/tmp/portal-unloaded-activity-profile-x9703b6y
and held claim18315baf, after verify-machine confirmed exact configured binding
and source18a6854b. Transfer used supported release with global shared transition
exclusion maintained through our grant; no direct ledger edits, native interruptions
or cluster changes. Private ignored transfer record retains original claim/effects.

Profile switch24705 completed0, selected2d3wrax. Portal and session reads healthy;
served JS equals final907 source. All three affected live samples project Idle
with execution held/native notLoaded; absent proof is rejected. Native process
and invocation unchanged. See rollout.md for exact package, hashes and evidence.
Temporary integration checkouts removed cleanly; feature branches/worktrees retained.

## Completion

Repeated live probe7378 exited0. All three samples still show available Idle,
with observedAtMs and idleMs advanced by34.271s,35.943s and36.508s respectively.
Native status and execution hold stayed unchanged. Machine claim18315baf was
released at2026-11-27T14:59:10Z after command effects and live verification settled.
No repository claims remain owned.

Both exact-runtime CI attempts passed: feature46016097070/1 and
master46019471144/1, SHA907c14ca. Full local package check,36 focused browser
regressions, syntax, composed profile, matching deployment contracts and
configuration aitherdev build passed. No system activation/dry-activation was
needed for this application-only patch; host modules/scripts remain unchanged.

Exact final remote-master merge proofs were recorded for runtime907c14ca,
workspace58f9796af and configuration18a6854b. Shared checkout remains master.
No new migrations, native version change or unrelated extension integration.
Source snapshots, logs, Nix profile/system roots and private administrative
evidence retained for recovery; no temporary server or test guest was created.
