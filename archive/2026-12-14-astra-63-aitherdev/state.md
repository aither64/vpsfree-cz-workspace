---
lifecycle: archived
---

# Astra 6.3 and aitherdev upgrade

Complete. All four exact heads are deployed and merged into master.
Final push CI passed. The system is healthy on NixOS 26.11 with Codex 0.177.3.
All six new Astra defaults use 6.3 at xhigh. The lead verified continuity,
cleanup and release of every claim. No further rollout action is pending.
The kernel remains 6.18.57 until a future reboot. See the [rollout](rollout.md),
[review](review-packet.md) and [publication correction](#publication-and-source-check).

- [x] Created an isolated initiative with dev-session start --no-codex.
- [x] Design and upstream availability
- [x] Implementation and quick checks
- [x] Independent review and longer verification
- [x] Host activation and recovery
- [x] Portal activation and live acceptance
- [x] Integration and claim release
- [x] Final CI and cleanup

No inherited binding or retained team. The local session has no lead thread.
The outside lead owns implementation and uses the installed temporary review
policy. The user directed “deploy it and merge after verification” for the
workspace and aitherdev configuration and any required runtime dependencies.
Only integrate the branches required by the verified update into master.

The host initially reported NixOS 26.05.20261204.64ac961 and codex-cli 0.175.0.
Session roots listed below. Preserve unrelated tracking changes and
the existing shared master history. See [plan](plan.md).

## Selection and evidence

All four feature worktrees live under worktrees/2026-12-14-astra-63-aitherdev
on the matching branch. See [registered bases](portal.yml) and [design](design.md).
Workspace feature base advanced to shared tracking commit 6bd41e266.
Configuration checkout hook initially lacked its gems. The checkout and
registration succeeded. Its pinned shell now passes bundle check and lists
Overcommit 0.76.0. No hooks bypassed. The installed utility policy is Luna/low
in profile 7f6zjcdgxmqzbjv3vl95nlc3sqgjz4wz-dev-workspace-0.2.0, catalog
1f6134774ae01d3d6b3fd66c93a68729e0adbd79832ef5c16203d5c5d39539e8.

Numtide 92ed3c3ffc6ce4331415c5167b7f84068b9a4d46 selects 0.177.3
(OpenAI latest 0.177.4). The no-build empty-store substitution and signature
verification passed for all 18 paths. Native SHA-256
a7a026cc54e2270db709f2e2f4420eb62c3e2fc3000c077b3044127e49abcfd8.
The native source matches upstream 58a34cdec07973026e933ce8ee6d436df11d22b9.
Local aitherdev roots gcroots/raw-codex and gcroots/source protect
/nix/store/0riicvdnsyiz9rv24ghncql5h37m2x7p-codex-0.177.3 and
/nix/store/p4vg397j1g089msbncpdg5azjy19pfc6-source through native verification.
Empty-store proof data can be removed after recording its receipt. Initial
protocol checks found both validators assume a definition named Turn. The new
list entry has the same fields under ThreadTurnsListTurn. All 55 fixed settings
pass. The upstream state/migrations directory matches 0.175.0.

## Implementation

Posted codex-web 16f5a606, dev-workspace 54a79f14, configuration fc3fe607
and workspace 79c2f1f13. Sources, commits and documentation in the review packet.
Both experimental validators now pass, checking the referenced transcript row.
Validated the full DeepSeek TOML, catalog generator, Go and browser checks,
native startup guards and Pi old/new projections. The first broad tagged selector
also selected fixtures without native paths. The corrected preparation selector
only ran catalog checks. Native behavior remains for the post-review batch.
codex-web branch CI 49278264522/1 passed. Runtime CI 49279388228/1 started.
Fresh vendor output 13x0kilaikics61qs9pn5zmq63avbpn7 is registered under
gcroots/vendor and matches sha256-8OdcQL11/LAuyn86NE3lBwYfFMeufq8FE6i42ekTD5s=.
Aitherdev already selected stable 26.11, but Home Manager still selected 26.05.
Aligning its release removes the evaluation warning. Overcommit passed with
the generated changelog width advisory. Deployment contract passed. The system
evaluates to /nix/store/vi6y2gy05whaniyfmv390q6nfhaidq52-nixos-system-aitherdev-26.11.20261211.66c57d8.

## Review and preparation

Independent reviewer /root/final_review (gpt-6.2-sol xhigh, installed catalog
fallback, no retained reviewer) covers all four lanes. Reviewer caught an
incomplete upstream migration inventory. Full SQL comparison confirms one new
nullable client_turn_id column in thread history, migration 0010. Both sources
retain newer-migration tolerance. Updated [packet](review-packet.md). Preserve
the prior system and application generations, roll forward, require disposable
snapshot readability. Check the Pi provider before activation.

Nix 2.34.9 marked the sparse workspace 79c2f1f13 dirty. Actual NAR
sha256-YGP8LYqils+mS+ZL5hgA0aNUnckFXCn8FQ3k/ITqLz8= matches all 666 functional
files, modes and Git blob IDs. Only work and archive are omitted. The public
feature includes shared-master tracking ancestry (eight ordinary tracking
commits beyond origin/master including this plan). No unrelated source edits.
Build plans include no kernel or native Codex compilation. Detached merge
targets under merge/ are clean. The Nix configuration shell provides matching
gems and SSH, including post-checkout. Remove these targets after release.

Final review complete over all seven feature commits in the packet, high risk
for cross-version protocol and live system changes. Reviewer found no Blocking
issues, obsolete commits, repeated streams or local migrations. General,
architecture, scope and risk review confirmed ownership and documentation fit.
Both Important acceptance items are required before rollout. Observe migration
0010 on closed disposable state before copying to the old reader, and verify
the actual configured Pi account through the pinned SDK at xhigh with a synthetic
tool schema. No behavior changes requested. Existing Pi workers need their
ordinary runtime upgrade to use 6.3. CI 49279388228/1 passed both push jobs.

## Publication and source check

The workspace feature initially published at 79c2f1f13 included eight shared
tracking commits, not all belonging to this work. Disclosed the public exposure.
Corrected that exact feature ref with a lease to 78be1cfc5b26a8de50358cbebf8cc7ab1b63b2a7
on ad4c467d3. No work/ or archive/ diff remains on it. The two reviewed patches
are identical by git range-diff and functional trees match byte for byte.
Instructions (10/238), composition and Git checks passed again. Captured all
four comparisons. No new migration or feature edits. This cannot retract any
copies of the old history. Shared master has advanced by another tracking commit.
Keep that work intact and separate from the remote integration.


## Native diagnostics and final revisions

The first protocol run passed namespace ownership, retained goal policy and
queue ordering. The ordinary control lacked the expected synthetic skill
because 0.177.3 defers questions and omits descriptions by default. Opting
in for that control alone restored the positive test. Naming passed unchanged.
The private reporting fixture lacked its selected workspace-portal executable.
Using the compiled helper restored host receipts. The 88-second upgrade passed
resume, fork and old-reader checks. SQLite on the closed state before copying
reported client_turn_id|TEXT|0 and version 10 success 1 (goal-fix/check.log).
Codex defers goal tools. The initial single-result search found maintain_goal
instead of create_goal. Matching the native goal search and validating its
correlated output and namespace passed actual creation and the 42-token budget
test (repin/goal.log). The upstream search returns defer_loading=true.

The final feature heads are aac93d0a, 200bc3dd, 0225d5ec and 34ac80c1a.
History and exact lock selections are in the packet. The fresh vendor build
under gcroots/vendor-final matches sha256-+nWyB3tEPXGBAG/ocgBOm102kiFGN00NWhIu5D90KWw=.
Final system evaluates to /nix/store/rxfv0hv62nz54b5g06wq92i4a218hs07-nixos-system-aitherdev-26.11.20261211.66c57d8.
Client CI 49283754875/1 passed. Runtime 49284630249/1 started.

Final review rerun by the same independent Sol/xhigh reviewer over all seven
commits. All four lanes passed with no new Important or Blocking findings.
History, update streams, migration lineage and documentation placement confirmed.
Clarified the packet per the advisory. Goal tests use the real native executable
and a synthetic loopback provider. Require real Pi xhigh tool acceptance before
rollout. All final comparisons captured. Starting post-review verification.


## Independent verification

The final verification utility did not receive a readable assignment and
did not start a command. Used visible active-parent fallback with direct logs.
Both push workflows succeeded, client 49283754875/1 and runtime 49284630249/1,
including creation smoke and essential contracts. The final tagged native batch
passed all seven tests with the selected 0.177.3 binary. Namespace ownership,
prompted naming, goal product, retained policy, budget, queue ordering and
native snapshot upgrade all passed without an overlay. Commands and results
are in native-final.sh and repin/summary-native.log.

The original 0.175.0 daemon and provider-specific model probe report 6.2
on the registered OpenAI subscription. The load balancer and operator CLI
catalog include 6.3. Recheck both providers on the new version without changing
bindings. The site package and host are rooted in this session's local
gcroots/acceptance and acceptance-1 through activation. The built Pi SDK used the
configured account and returned one correct synthetic 6.3 xhigh tool request.
No tool executed. A hosted goal or live user thread was not used for testing.
The CLI probe read three retained threads without turns and saved only their
hashes, plus a digest and hashes of 132 provider bindings. The tmux socket and
portal health checks passed. The current program includes all six 6.3 roles.
Nix source snm18094d3p6scswcz2rp78k8if2d18d matched all 666 functional blobs
and modes. The system configuration receipt reports 0225d5ec and clean.

Shared master has nine local-only tracking commits. A normal public push of
that ancestry would publish unrelated records. For this integration use the
administrative recovery procedure to preserve local tracking under a backup
ref and replay it over the reviewed public head. The Git preview shows nine
equivalent patches, identical work/archive trees and identical source to the
reviewed head. Take the repository claim and nonblocking tracking lock before
reconciling the exact old tip. Keep the shared checkout on master, preserve
index entries and all unrelated files. Push only the reviewed feature SHA.

Released the superseded vendor root and removed this session's completed
empty-numtide-store (630 MiB), vendor-new (236 MiB) and repin/{vendor,portal}
(253 MiB) after confirming no live files or mounts. Retained compact receipts
and the final vendor root for package checks.

## Host preparation

The local Nix runtime package, native materialization, package fixture,
site composition, deployment, instructions and policy checks passed. The first
confctl build request ended before starting because its confirmation read EOF.
Use confctl build --yes. No machine effects. The separate Nix build proved the
candidate existed and was rooted. The configuration remote then advanced to
8937bfbb with four Meet monitoring and DNS changes, including only new test
registrations in flake.nix. No aitherdev module or lock changes. Rebased the
two reviewed commits from 5d106743..0225d5ec to 8937bfbb..efd4ba37.
Range-diff maps d385334c to 280de90f and 0225d5ec to efd4ba37 with equality.
Identical lock, unchanged runtime, no migration changes. Scoped SSH lease,
comparison capture, whitespace and deployment contract passed. The reviewed
production patch is unchanged and previous package/native results apply to the
same dependency inputs. Rebuild the system generation with the revised metadata.
See [rollout](rollout.md).

## Pre-merge history check

The lead compared all seven commit subjects, parents and final binary diffs
with the reviewed series. The only post-review change was the patch-equivalent
configuration rebase above. The published heads match the comparison captures
and reviewed source selections in [rollout](rollout.md). Client aac93d0a,
runtime 200bc3dd, configuration efd4ba37 and workspace 34ac80c1a target
their respective master branches under the user's original instruction.
Each input update appears once. No temporary fixes, obsolete paths, superseded
pins or locally authored migrations remain. The upstream 0010 migration ships
unchanged and is now part of the deployed native release. Maintain the forward
recovery policy. The three project targets are clean. The public workspace range
has no tracking changes. The local preview maps nine tracking patches equally.

## Final deployment and integration

Deployment and recovery details are in [rollout](rollout.md), including
the final Nix inputs, both installed paths and their predecessors, the
Home Manager timeout, service checks and release proof. All six new Astra
roles use 6.3 at xhigh. The live subscription and load balancer now list
the model. Existing teams and all provider bindings were preserved. Existing
Pi workers need their ordinary runtime upgrade to opt into new model choices.
No reboot. See the [site team guide](https://github.com/aither64/vpsfree-cz-workspace/blob/34ac80c1a0d515b1cdd233ba084b94042f0085a2/docs/agent-teams.md)
and the [runtime package guide](https://github.com/aither64/dev-workspace/blob/200bc3ddca3bc5706d9cbd59d07787a10898f9e6/docs/codex-package.md).

All four exact final heads in the rollout table were merged fast-forward
to master and verified over SSH. The pre-release checks found no differences
between each remote HEAD, remote master and feature SHA. The nine unpublished
local tracking commits are preserved separately. The initial unintended public
feature ancestry included eight local tracking commits with work and archive
records spanning eight initiatives. Correcting the feature ref cannot guarantee
removal of previously published copies. No tracking changes entered remote
master as part of this rollout.

Cleaned the three detached targets, superseded local data and all 15 temporary
GC roots, preserving installed profile 374 and system 377, their predecessors
373 and 376, and operation history. Kept all four clean registered checkouts
and their feature branches. No lifecycle action requested.

Post-merge checks passed on attempt 1 of
[client CI 49294889361](https://github.com/aither64/codex-web/actions/runs/49294889361)
and [runtime CI 49295011557](https://github.com/aither64/dev-workspace/actions/runs/49295011557).
The flake, session creation smoke and essential application contracts passed.
The three extended runtime jobs are workflow-dispatch only. Configuration
and workspace have no applicable push workflows. Rechecked portal health and
zero failed system services after the last job.
