# Reporting and stale-catalog review reconciliation

The reporting recovery guard admits only the same reconciling profile attempt
when its blocked reservation history contains the exact unknown profile artifact,
with matching owner/candidate. Focused actual-guard test passed 1/12. The archive
fixture now supplies truthful MCP argv when advertising reporting support; its
focused recovery regression passed 1/5. Both folded into reporting commit 1ee4a8c.

Important stale-catalog R1: digest is now compared with the installed catalog
before resolving any requested team, solely for unaccepted requests. The regression
uses an actually removed team and proves exact rejection with no receipt/upload
mutation, then explicit supported replacement and same-receipt accepted replay.
Restored unavailable team/model/effort choices remain visible but block submission
until explicitly replaced; acknowledgement alone cannot freeze invalid bytes.
Concrete browser coverage includes supported saved choices and a removed team/model,
acknowledgement remaining disabled, then supported replacement. Focused preparation
Go suite and 27 Node contracts pass (catalog-review-fix-quick.log). This is the
reviewer's requested narrow fix within the already-reviewed rejection boundary.
No new acceptance identity, persistence format migration, sandbox or ownership
contract was added. Long browser execution remains pending final review disposition.

Important R2: removed the rejected model/effort gate. The installed team catalog
is authoritative only for team availability. Exact saved lead overrides remain
usable when live model discovery is absent. Unavailable team still blocks; model
and effort remain preserved. Added concrete browser case with non-default saved
model, /api/models failure, explicit policy acknowledgement and exact override
resubmission. This is the reviewer's direct narrowing fix, without a new design.

Post-review fixture-only corrections: preserve saved sensitivity when constructing the existing legacy browser recovery body; use explicit empty environment maps for pinned native start/resume instead of nil. The first failed long logs are retained; provider transition passed47.86s. Corrected targeted native reporting passed6.24s and concrete Playwright browser passed9.48s, including removed-team and no-discovery exact-override cases. No product/codex-web behavior changed. Fixtures are folded into owning reporting/browser commits; final exact pins and affected general/history review precede the exact full rerun.

Provider correction accepted across affected general/architecture/risk lanes at 679273d5/79de8c6b/5b83070f by same verified Astra/xhigh/read-only reviewer. Advisory stale packet series IDs replaced from actual regenerated series files. No unresolved Blocking/Important findings. New exact native/package/CI checks required; preceding b777 full batch retained separately.
