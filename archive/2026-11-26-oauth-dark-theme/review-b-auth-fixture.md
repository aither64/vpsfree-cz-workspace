Final affected auth-fixture review — B successor0bb404d1

Findings: none (no Blocking, Important or Advisory findings) within the assigned three-file test deliverable. The bounded affected-test/history review is complete. Prior whole-source B review and b465 classifier direct acceptance remain the basis for unchanged source; no native, CI, runtime or preview gate is waived.

Identity/capacity/independence:
reviewer0, thread01a2178b-ad92-7421-94c0-062258b3674b. Verified dev-session current2026-11-26-oauth-dark-theme, workspace/home/aither/workspace/ai/vpsfree.cz; both inherited DEV_SESSION markers absent and consistent with trusted binding. Live same-session roster retains purpose review, state ready, gpt-6.1-sol/xhigh/read_only. Capacity and independence confirmed; no substantive authorship, settings override, fallback or nested reviewer. Mandatory-change-review and all four unchanged lane references reused/applied; current vpsadmin AGENTS.md, routed docs/agent-instructions/testing.md and tests/README.md read in full.

Exact reviewed identities:
Repository/worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-oauth-dark-theme/vpsadmin; target master.
Complete current base e2f040390e5b8052ed2519f24ac1b1614e0cd0ac → local/unpublished frozen head0bb404d150c59d1845b7344bd9655fe044c1fc3c, tree0b35705ab7f66491ba8602f534908e8d4814c72b.
Affected comparison: accepted/published b4651e97d25f6650e8fe4b0c2e3c8bf404173ac2 →0bb404d150c59d1845b7344bd9655fe044c1fc3c.
Packet SHA2561d1407030a24ddbf7c8e83780037488f82c2566b89ba466427a329cc6d5548ba and final.delta SHA25628697a82f42b077ad450c462ae36528681b78d548870ca317d6a755bd771cdc2 independently matched.
Actual Git raw/final diff changes exactly:
- tests/playwright/webui/lib/mock/scenarios/auth.cjs
- tests/playwright/webui/lib/mock-auth.test.cjs
- tests/playwright/webui/specs/auth.spec.cjs
+118/-15. All other Git entries are unchanged by this comparison, consistent with the packet's3360/3363 inventory. Application/API/PHP, Nix/package/dependency, provider and CI-selection bytes are unchanged. Git status was clean and HEAD exact0bb. Preserved ref resolves exactlyb465.

General/contract assessment:
auth.cjs:37–42 admits only literal scalar light/dark/auto. GET theme is optional; when present it is validated before removal from the remaining query checks. Existing queryValues/parseBody in mock-api.cjs:13–27 preserve duplicate keys as arrays, so the scalar membership test rejects repeated theme; bracketed theme keys remain unknown fields and fail route validation.
auth.cjs:61–106 preserves finite recovery method/path/query boundaries while requiring the actual hidden theme enum on POST. Request-submit now requires the exact five body keys, fixed client/English locale and the existing unknown-default identifier shape; request/password GETs validate any supplied client/locale/identifier. Expired-password POST retains exact remaining password/sign-out/fixture-CSRF fields and exact client/locale query. Continue POST retains exact query and invalid-token constraint with only its three expected body fields. Missing, extra, repeated and non-scalar values cannot silently disappear through normalization.
CSRF assertions remain the existing fixture guarantee: request/continue require a nonempty string, and expired-password matches its exact fixture CSRF. These finite browser fixtures do not prove backend CSRF or authorization enforcement; no such promotion is claimed.

mock-auth.test.cjs:95–170 derives actions and hidden fields from the existing real generated recovery views, asserts exactly one auto theme hidden field, sends URL-encoded bodies, and checks all three enum positives plus missing/invalid/non-scalar/duplicate/bracketed/unknown cases. It also checks field removal/corruption/duplication, exact POST-query rejection, and rejection/count accounting. Current source/template inspection agrees with the native form field placement; the unchanged eight-source/nineteen-view freshness guard remains active. Existing journey calls were updated to actual fields rather than replacing generated pages or bypassing the strict dispatcher.
auth.spec.cjs:271–274 now checks the exact same-origin absolute auth URL and theme=auto. Existing appearance.js:11–23 resolves links through URL and adds theme only at the same origin, which explains this href. The separate webui-origin Back to sign in expectations and other browser assertions remain unchanged. Actual route/header/min/max/order declarations, serial browser coverage, timers and existing auth/state/PKCE/token assertions were not relaxed.

Architecture/repetition:
The fix stays in the owning auth scenario, its existing component tests and one browser expectation. Two tiny scenario-local validators share the same finite enum/query rule; the existing renderer and parser remain authoritative. No general simulator, registry, fallback, alternate auth mechanism or new testing framework was added. Representative provider-form/consumer-fixture inspection is sufficient here; unchanged product/runtime contracts did not need another full B review.

Scope/proportionality:
This corrects the demonstrated strict-fixture mismatch caused by the reviewed recovery appearance output. It does not broaden product behavior or suppress failing scenarios. Negative data loops give focused coverage at the cheapest faithful component layer; the browser change is one exact expectation, with no added browser cases, waits, topology or resource change requiring scheduling-cost recalibration.

Complete current history/consolidation:
Independently inspected all seven current commit messages/list and Git range-diff:
1 ee3cfc645b25ac068c0d33cabfb792e563a5a601 api: add OAuth appearance and local branding
2 05bf95115595ea4e7476cc0dc28c519b935589fd ci: keep API spec databases in the standard temp directory
3 f499367be06ab27823b67da4f6dfb203f2eda41e webui: add browser-local theme controls
4 61a3b78b8abf62af4e6d7ded2607c2833842069c webui: theme existing surfaces and controls
5 ea43de4d810355e125c5b6d5000846c4efc62eb7 webui: theme inline PHP state and heading colors
6 67c385c707390d100cbe404f540adb0f723a230a tests: cover PHP WebUI themes in packaged browser suite
7 0bb404d150c59d1845b7344bd9655fe044c1fc3c webui: preserve theme through OAuth login.
Only the owning first API appearance commit differs; the other six replays are '='. Folding these recovery fixture corrections into the API appearance feature is coherent, since that feature changed their rendered provider forms. The separate CI and four attributed peer PHP imports/continuity split remain intact. No obsolete fixup/approach or repeated dependency/pin/generated-update stream was introduced or retained by this successor. No migrations in the feature or affected delta; prior no-migration lineage conclusion remains applicable. b465 is preserved evidence, not literal ancestry of the replayed successor.

Documentation placement/preservation:
No product prose or supported operation changed, so no reusable doc/KB update is needed. The authoritative test-layer/strict-fixture guidance remains in tests/README.md and linked testing procedure, both unchanged. Current source/check/history facts correctly reside in review-b-packet.md and b-auth-fixture-fix artifacts; older source/native receipts retain their stated scopes. No prerequisite, runtime limitation, recovery instruction or cross-origin contract was removed. Packet prepared/tested/publication/native distinctions are adequate.

Verification limits and next boundary:
Read existing owner evidence only: node-final.log148/148 PASS, zero failures/skips,5.041s; quick-input binds retained prepared suite and copied tests; packet records current eight-source/nineteen-view integrity and tested-overlay/final equality. final-selection records full cumulative78paths, unknown=[], same27required IDs. No tests/evals/builds/CI/probes were rerun.
These component results do not prove the corrected whole webui#auth native script. That ONE complete script remains the requested later check after lead acceptance/publication. Earlier theme9/9 and receipt recovery retain exact original scope; aggregate b465 remains26/27/unqualified. Existing API storage CI failure is separate and unresolved; no waiver, blanket matrix success or preview-activation readiness is implied. The ignored preparation driver was not reviewed in this assignment.

Review performed read-only, with no source/doc changes, publication, resources or lifecycle operations. Lead may persist the full report. Session remains open.
Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-oauth-dark-theme/
