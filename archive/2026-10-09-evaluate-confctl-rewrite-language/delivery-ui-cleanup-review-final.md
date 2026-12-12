FINAL committed unused-UI cleanup review — Medium risk; General, Architecture/repetition and Scope/proportionality. Direct independent static review completed.

FINDINGS

No Blocking findings.

Important UI-F1 — General (notice retention; also bounds the deletion scope)
Commit 8f997da2c8c165614beb150d3d35016d045cfe14 deletes internal/core/live_terminal_source.NOTICE, including the tty-screen 0.8.2 attribution/full MIT notice at parent f49454b12a52cd8d03966ee1f13f9851c7262861:28–51, and removes its installed copy in experiments/confctl-go/package.nix (old lines 29–30). That notice is still applicable to a surviving consumer: internal/core/compare.go:80 reaches newLinuxBasicPager; internal/core/pager_basic_linux.go:58–86 and :124–162 retain the tty-screen-derived sizing/environment rules, and :92 explicitly identifies the consumed tty-screen operation. The accepted Basic design documents this source relationship and its pinned source identity.

The final tree has no remaining tty-screen attribution or its 2014 Piotr Murach copyright notice. internal/ui/pager_source.NOTICE contains tty-pager/strings/strings-ansi/Unicode notices, but not tty-screen. Thus deleting the generic terminal also drops the only source/distribution notice covering this surviving adaptation, contrary to the cleanup brief's requirement to preserve upstream notices when another consumer survives. The companion b8ff62d normal package installs the remaining pager notice and does not restore the removed tty-screen notice.

Narrow remedy: retain the complete tty-screen attribution/MIT text under the surviving pager owner (for example, append it to internal/ui/pager_source.NOTICE, already installed by both package routes). Keep the unused terminal code deleted. Verify the final source and package notice set after composition. This finding does not claim that io-console's source notice disappears: internal/core/gendata_prompt_linux.NOTICE retains that separate source notice.

No other findings.

DISTINCT LANES

General: UI-F1 above. Otherwise the exact diff matches the selected cleanup. The two rewritten tests now exercise the actual log subscriber seam: shared root/scoped ownership, raw write/flush before notification, borrowed bytes including NUL/invalid UTF-8, metadata bypass, exact scoped.logText callback error propagation without latching, detach and subsequent writes. The tagged temp-log case retains real file/CloseLog assertions. Only the two obsolete view-composition tests are removed from live_log_test.go; the remaining callback/raw/borrow/concurrency tests and production log/process bodies are preserved. No production behavior regression identified from static inspection.

Architecture/repetition: NO ADDITIONAL FINDINGS. Caller inspection supports removing the generic live-view/family-progress/measurement/live-terminal group together. Their production references close within that group; remaining external references were the selected tests/package notice stanza. The separate active pager, prompt, SSH display, input wait, logger and Process owners remain unchanged. Direct subscriber assertions avoid retaining a renderer merely as a logger-test dependency. No replacement abstraction, duplicate production policy or logging refactor was introduced.

Scope/proportionality: NO ADDITIONAL FINDINGS beyond the shared-notice preservation required by UI-F1. The 21 deletions, three narrow test adaptations and prototype notice-install adjustment form one cleanup capability. Public docs need no generic-UI behavior update because no current delivered generic-UI prose was found. The prototype itself remains because it has actual consumers. Separate docgen corrections and tooling changes were not pulled into this source unit.

EXACT BINDING AND HISTORY

Reviewed sole-parent range:
f49454b12a52cd8d03966ee1f13f9851c7262861
-> 8f997da2c8c165614beb150d3d35016d045cfe14
tree 65c05dee25020ec8a20b8ac80cf5038afc4b6dc3.

Read actual raw commit header/message/path deltas and source diff. Exactly 25 paths, +50/-5540: 21 deletions plus four modified files (three tests and package.nix). The complete raw Git delta confirms no other tracked path/blob/mode changes, including the active production owners. Independently regenerated full-index/binary diff SHA256:
0ecc7bc379b6e82f57ba15ee17f9191cdc5f752bcc769b9f073bfeea5ead5c81.
It matches the nominated root-unit.diff, whose recorded file size is independently confirmed as 195624 bytes.

The assigned range is one coherent commit; no extra fixup/obsolete intermediate approach exists inside this one-commit unit. No repeated dependency/channel/input/pin/lock/generated-update stream. NO MIGRATIONS, schema conversion or persisted-state transition. Removing this abandoned implementation does not certify the older introductions/follow-ups in the inherited branch history: final assembled-history consolidation and independent whole-branch review remain required.

EVIDENCE AND LIMITS

Read the full review packet, cleanup design/caller inventory, applicable workspace/repository/routed guidance, mandatory-change-review SKILL and all three selected full lane references. Reviewed source-ready/pre-post manifest, test-body mapping, static records and actual selected command receipts/streams.

Recorded quick results inspected: ui tests native0/package0.102s; focused core native0/6.086s; tagged temp-log detach native0/0.014s; final narrowed log/subscriber checks native0/0.013s; ordinary and tagged vet0; format/Nixfmt/parser/whitespace0. Exact argv, source CWD, selected environment and separate stdout/stderr were read. These are author/root executions, not reviewer replays. Original rg status1 means no matches, not a semantic failure. Root ordinary sign0/0.3734s and commit0/1.9832s are supported by streams; Nixfmt, subject/trailing-period checks pass and TextWidth warnings remain recorded. No hook bypass or new runtime claim inferred.

The stale base docgen tests corrected separately on MAIN dfdf75ab remain outside this disjoint unit. The b8ff62d normal-package notice list was inspected only as the nominated companion consumer; that tooling review is not repeated here. Full-module/race/installed-package/Nix realization/VM and final integrated checks remain outside this review. No test/build/host/TTY/provider/runtime execution or source/index/ref/evidence/tracking/lifecycle write was performed.

IDENTITY REVERIFIED IMMEDIATELY BEFORE DELIVERY

dev-session current = 2026-10-09-evaluate-confctl-rewrite-language; both DEV_SESSION_* variables absent.
Live reviewer0/index0/ready/review = gpt-6-astra/xhigh/read_only.
Thread 01a12199-a802-7142-b4ea-972500f82470.
Native turn 01a13f75-054e-70c0-9cc0-fbd7276eff74 confirms gpt-6-astra/xhigh, read-only sandbox, approval never and bound tracking CWD. No overrides, fallback or delegation.
Worktree confctl-ui-cleanup is clean (including untracked status); branch 2026-10-09-evaluate-confctl-rewrite-language-ui-cleanup, HEAD/tree/sole parent match the exact identities above.

Lead owns finding disposition/recording and narrow remediation. This is a unit review, with no whole-product/branch/default/merge/deploy readiness conclusion. Session remains open.
Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
