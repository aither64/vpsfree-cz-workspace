---
lifecycle: active
---

# CI build prioritization

## Current phase and authority
Ready, awaiting merge approval for `vpsfreecz/vpsadminos` → `staging`, with intentionally bounded verification gaps. Reviewed head `39e5773f23621a8f59be9dd217106105fac1cbda` is published; both automatic costly runs are terminal canceled. No source fixes, local commands or CI work remain. Lead retains approval handoff; implementer0 retains any later fixes.

Implementation authorized on December 31, 2026: “ok, implement it. while verifying,do not let the full CI run long, it would just waste runner capacity”. No default-branch integration approval. Use one implementer for both workflow files. Quick checks, committed final independent review, then bounded publication/status inspection; no full integration suite.

## Decision and evidence
Retain `ci.yml` as OS build → cache copy → branch profile → integration tests. Move seven preliminary checks into standalone `nix-checks.yml` with three independent jobs on separate hosted capacity. Preserve existing critical behavior and all check commands/flags. Auxiliary failures no longer gate publication/test start; all results remain relevant to merge acceptance.

- [Run evidence](run-evidence.md): exact run 53008248989 attempt 1 / SHA `0347ee37f5427be4771cea0807afae2117cc100a`; preliminary checks 29m30s, OS build 1m33s, copy 2s. Historical test queue snapshot is not a current status.
- [Design](design.md): architect refreshes accepted proposal as released implementation brief, incorporating bounded verification.
- No guaranteed timing saving: store warm-up, cold hosted runner fit and fleet contention can change timings.

## Packages
| Deliverable | Owner | Status / next |
| --- | --- | --- |
| Original proposal and linked-run evidence | architect0 / implementer0 | Accepted |
| Released design with bounded verification | architect0 | Accepted; remote staging unchanged at fe901826eb3dbaefdbe354491afea97a68790d4d (19:46 UTC) |
| Both workflows, hooks/quick checks, commits, history/evidence, fixes | implementer0 | Accepted at `39e5773f23621a8f59be9dd217106105fac1cbda`; [implementation evidence](implementation-evidence.md); source unchanged through final review/publication |
| Final independent review | reviewer0 | Accepted 20:08 UTC, no findings; [final review](final-review.md), exact full range, all four lanes, saved gpt-6.1-sol/xhigh; independent history/no migrations/docs conclusions complete |
| Publication/costly session-branch CI cancellation | lead | Published exact reviewed head; CI 53031102568/1 and Nix checks 53031102608/1 terminal cancelled; [publication evidence](publication-evidence.md); no full suite |

## Phase checklist
- [x] Investigation/proposal accepted
- [x] Implementation and quick checks
- [x] Independent final review: no findings, accepted exact committed full range; no long builds
- [x] Publication and bounded remote inspection; costly branch CI promptly cancelled, both terminal conclusions verified
- [ ] Default-branch integration: not authorized
- [ ] Deployment/usability: no node deployment; full integration intentionally excluded

## Coordination recovery
Identity and live roster verified on resume. Shared workspace is on master with an empty index and unrelated dirty/untracked work. Fetch showed pre-existing local/remote divergence (188 local-only / 47 origin/master-only); owned tracking path absent upstream. Under the workspace administrative-recovery rule, preserve both histories and all unrelated work; make only a local owned tracking commit to satisfy initial-record prerequisite, without merge/rebase/reset/push or attempting unrelated history repair. This narrowly departs from ordinary pre-commit upstream reconciliation; not integration evidence.

## Resources / next
Registered vpsAdminOS branch `2026-12-31-ci-build-prioritization` at `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-31-ci-build-prioritization/vpsadminos`. Exact base `fe901826eb3dbaefdbe354491afea97a68790d4d`, head `39e5773f23621a8f59be9dd217106105fac1cbda`; one logical commit, two workflow files only, exact comparison captured. Application worktree clean; final remote feature head equals reviewed head, staging unchanged. No expensive local builds, temporary services or native watcher was launched. Runtime observer starts were rejected and status/cancel replies unknown; no registration/owner acknowledged, no repair attempted. One bounded fixed-attempt API read proved both sources terminal cancelled; see publication evidence for exact attempted observer IDs. Full integration evidence intentionally unrun, not passing.

## Final acceptance and remaining limits
Independent final review by retained reviewer0 (`gpt-6.1-sol`, xhigh), general/architecture/scope/risk lanes, high risk because publication and credential boundaries change: ACCEPT with no findings, no fixes/reruns. Exact full one-commit series has no obsolete unmerged approaches, repeated dependency streams or migrations. Reviewer independently assessed documentation placement: workflow source and commit rationale suffice; no broader product-doc update needed. No runtime/node deployment or usability test applies to this workflow-only change. Actual speedup, cold hosted resource fit/substitution, live failure independence and end-to-end build/cache/profile/test results remain unverified; required-status policy is an operator integration concern. Before any later approved merge, refresh target and assess changed inputs/rebase/check needs; no automatic expensive suite, merge, PR or deployment is approved here. Keep lifecycle active and feature ref retained.

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-31-ci-build-prioritization/
