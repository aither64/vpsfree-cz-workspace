# Portal recovery and display verification

Deployed and live-verified on aitherdev; all three feature heads are integrated.
Deployment reservation release succeeded. The user explicitly directed “no waiting
for CI”; the default-branch workflow is unawaited and its local observer stopped.
No permission, source edit or further action is pending.

| Check | Result | Evidence |
| --- | --- | --- |
| Final independent review | Accepted; no unresolved findings | upstream-review-report.md |
| Source rebase and branch history | Four source commits; one pin per consumer; no migrations | source-upstream-range-diff.txt, pre-merge-final-heads.json |
| Syntax and focused contracts | Passed, 1.030s | state.md |
| Full Go suite | Passed at ff36d615, 70.50s | upstream-verification.json |
| Chromium/Firefox recovery and existing paging | Passed at ff36d615, 39.56s | upstream-verification.json |
| Runtime package | Passed at ff36d615, 317.39s | upstream-verification.json |
| Workspace package | Passed at ea401918, 339.18s | upstream-verification.json |
| Exact aitherdev build | Passed at 060ea034, 138.28s | upstream-verification.json |
| Source feature-head CI | Passed, run 39214031393 | upstream-verification.json |
| Composed deployment contract | Passed; both pins select ff36d615 | upstream-review-report.md, state.md |
| Ordered system/profile activation | Both succeeded under reservation | deployment-status.json |
| Live system/package/assets/services/HTTPS/thread/tmux | Passed | deployed-identities.json |
| Deployed Chromium/Firefox recovery/display | Passed, 22.35s, mocked mutations | deployed-browser-result.json |
| Three exact master merges | Succeeded | integrated-run-status.json, integration/e8db8fdd-22a3-42dd-a1ee-845253c9a4dd/ |
| Final master CI | Intentionally unawaited per user; remote run untouched | ci-not-awaited.json |
| Reservation finish | Released, revision 5; exact integration and live-state proofs passed | finish-reservation2.json, deployment-acceptance.json |

Final feature heads: dev-workspace ff36d615, workspace 114be696, configuration
060ea034. The deployed workspace source ea401918 has a byte-identical pin patch
to final 114be696 over tracking-only baseline advancement. The installed driver
produced a generated-pin certificate; workspace-deployed-equivalence.json binds
it to the original independent review and actual deployed/final ranges.

The live browser fixture used actual deployed templates/assets, intercepted
message/metadata/index/upload-draft responses, and refused all other mutations.
Paused-clock pointer dispatch was stabilized with native DOM button activation.
Original packaged/source browser runs used ordinary pointer actions. All failed
harness attempts and environmental failures remain separately retained and
explained in state.md. No production code changed after the accepted review.

The user-authorized cleanup removed exactly two failed orphan creation receipts.
No sessions existed for those names. Originals remain in private recovery;
safe identities/hashes are in orphan-creation-removal.json. The separate source
bug remains owned by the other initiative.
