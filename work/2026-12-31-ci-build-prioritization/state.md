---
lifecycle: active
---

# CI build prioritization

## Current phase and authority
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
| Released design with bounded verification | architect0 | Assigned; no broad reinvestigation |
| Both workflows, hooks/quick checks, commits, history/evidence, fixes | implementer0 | Assigned; sole source owner, no push/dispatch |
| Final independent review | reviewer0 | Not assigned until committed quick-checked deliverable |
| Publication/costly session-branch CI cancellation | lead | After acceptance/review; no full suite |

## Phase checklist
- [x] Investigation/proposal accepted
- [ ] Implementation and quick checks
- [ ] Independent final review
- [ ] Publication and bounded remote inspection; cancel costly branch CI promptly
- [ ] Default-branch integration: not authorized
- [ ] Deployment/usability: no node deployment; full integration intentionally excluded

## Coordination recovery
Identity and live roster verified on resume. Shared workspace is on master with an empty index and unrelated dirty/untracked work. Fetch showed pre-existing local/remote divergence (188 local-only / 47 origin/master-only); owned tracking path absent upstream. Under the workspace administrative-recovery rule, preserve both histories and all unrelated work; make only a local owned tracking commit to satisfy initial-record prerequisite, without merge/rebase/reset/push or attempting unrelated history repair. This narrowly departs from ordinary pre-commit upstream reconciliation; not integration evidence.

## Resources / next
No application worktree before implementation setup; implementer will register exact branch/base/head. No local builds, watchers or temporary services launched. Lead will publish only the reviewed feature branch and cancel costly automatically triggered CI promptly. Full integration evidence will remain intentionally unrun, not passing.

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-31-ci-build-prioritization/
