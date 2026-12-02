# Independent final review — worker monitor visibility

Reviewer: reviewer0, retained thread `01a2286b-ec26-7a72-8a1e-06b0ed5802e5`, saved `gpt-6.1-sol` / `xhigh`, review purpose / read-only. Bound session/current and live roster verified; both shell identity markers absent, trusted root `/home/aither/workspace/ai/vpsfree.cz` matches. Review performed directly without nested agents. Please save this report unchanged as `work/2026-11-29-worker-monitor-visibility/review.md`; reviewer access remains read-only.

**Decision: two Important findings; no Blocking findings. Fix or explicitly decide and record these before long integration tests.** This is a final review of the complete committed range, not approval to merge, deploy or publish.

## Findings

### R1-01 — Important — preserve current recipient when legacy provider proof is absent

Commit `4f9a511898e8978c864ff17700893375f22bf2af`; `portal/internal/web/monitor_view.go:148-165`, especially 155-156; supporting consumer `portal/internal/web/static/monitors.mjs:9-15` and test `portal/internal/web/monitor_view_test.go:254-256`.

`monitorViewCurrentOwner` returns nil when the legacy provider-state file is absent, before independently validating the current recovery grant. This turns an otherwise exact same live lead into `recipient.current=false` and a held/“previous conversation” row. `monitorSummary` also suppresses terminal Result ready links for that recipient. Lack of passive provider evidence can legitimately prevent a native health probe; it does not establish that the recipient changed.

Catalog-free legacy Codex operation is supported by existing code: `requireProviderAdmission` allows absent catalog plus absent state; `monitorProviderState` in `portal/cmd/workspace-portal/monitor.go:407` returns no configured provider state, and `newMonitorService` resolves the provider from native metadata in that configuration. A monitor registered there can have a proven current recipient even though this read view deliberately cannot establish its provider passively. The new HTTP fixture currently asserts noncurrent after removing provider state, encoding the conflation rather than separating identity from health.

Small correction: retain exact recipient identity under ordinary authority/recovery admission, with unknown provider represented separately. Require positive matching provider evidence before native probing/effective health; keep the no-native-provider-lookup boundary. Add a focused absent-catalog/state case with the same lead and a retained terminal notification, proving current identity/result link while native health stays unknown. Changed recipient/incarnation and actual held-runtime cases must remain excluded. Owner: M1, with M2 consumer coverage as needed.

### R1-02 — Important — send the required Pi generation with monitor reads

Commit `5a59d514418f1cd64aeef93d8dfefcdb824c71de`; `portal/internal/web/static/app.js:4527-4530`, `portal/internal/web/static/monitors.mjs:183-186`; server requirement introduced by `4f9a5118` at `portal/internal/web/monitor_view.go:183`.

The monitor module sends only `X-Session-Observation`. Its Pi request adapter is `createRequest(piPageScope.fetch)`, but `createPiConversationScope.fetch` (`app.js:1673-1690`) adds only `X-Workspace-Conversation-Scope`. The server requires a nonempty matching `X-Workspace-Pi-Generation`. Therefore every monitor read from a real ready Pi page returns unavailable, including a valid empty inventory; retained Pi source/result/notification facts cannot reach the UI.

Bounded reproduction evaluated the exact shipped `createRequest` and `createPiConversationScope` source in memory under `nix develop --no-update-lock-file -c node`. The resulting header keys were `content-type`, `x-session-observation`, and `x-workspace-conversation-scope`; generation was absent. Exit 0; no source/fixture writes. Existing `refreshTeamStats` at `app.js:4822-4823` explicitly supplies the selected member's generation. The Pi HTTP fixture supplies that header manually, and the rendered monitor fixture is Codex-only, so the passing checks do not cover this real composition.

Small correction: provide the selected Pi generation through the existing admitted request composition, keeping shared `monitors.mjs` backend-neutral. Extend a focused shared-consumer/header or rendered Pi case to prove a valid ready read succeeds and old/missing generation remains refused. Do not weaken server admission. Owners: M2 request composition / M1 admitted contract.

## Scope and proportionality

Compared the original idle-monitor explanation and portal links/list request, later implementation authorization, and the added activity/timing repair with plan/state/design, diagnosis, full diff and available timestamps. The final change is 18 files, 2,081 additions / 31 deletions, including 1,148 added test lines. It implements one read projection/HTTP adapter, a small Resources module, and the demonstrated refresh-race correction; no new monitor engine, controls, wake semantics, heartbeat framework or dependency project was introduced. The existing native/Pi/schema-3 identity machinery is a real supported boundary, not speculative hostile-operator hardening.

Available records span the prior-day proposal and Nov 30 diagnosis/implementation (live diagnosis 10:40 UTC, final commit 11:24 UTC), but do not establish total active working minutes; I did not infer a stall from wall time. The failed check attempts are accounted for as specific fixture errors and a demonstrated old-source regression. Scope is proportionate. The smallest next step is the two focused corrections above; optional redesign/hardening is unnecessary.

## Complete history and provenance

Reviewed all three commits and final diff from `857b16b75e7958f7595a661a0c8779120cdf2e7e` to `e806ace3880c2b2dfc8e7673b010365555e0689f`:

1. `4f9a511898e8978c864ff17700893375f22bf2af` — domain/HTTP read projection, tests, owning contract docs.
2. `5a59d514418f1cd64aeef93d8dfefcdb824c71de` — Resources presentation, recipient indicators, rendered fixtures and asset versions.
3. `e806ace3880c2b2dfc8e7673b010365555e0689f` — separately requested activity transition/cache fix with regressions and explanation.

Parent chain matches the packet; HEAD is exact and tree/index are clean. Commit messages/splits are focused and independently reviewable. No obsolete committed approach, fixup-only history, abandoned compatibility path or transitional migration remains in this series. **No migrations** or new persisted formats are present; migration merge/release/deployment/external-use provenance is not applicable. Existing monitor, binding, recovery and activity record readers retain their formats. **No repeated dependency/channel/input/generated-artifact update streams** and no dependency/lockfile changes exist. The asset URL bumps are one UI commit, not a pin-update stream. No retained intermediate boundary needs consolidation.

## Architecture, security and supported behavior

The existing monitor domain owns the deliberate DTO. Browser list and recipient counts derive from the same items; shared presentation has no backend-name branch. Portal composition owns admission, native cold-reader/poll proof and Pi source scope. Actual consumers are the new Resources module and conversation/Team indicators, using unchanged pinned CW `f7b22deccea4dad0bb222dc982e84f905ca3b88a`. No CW interface/pin update is needed. I found no additional maintenance/security issue requiring an abstraction or subsystem expansion.

Inspected strict Store.List/ListObservers, NativeAuthority/SameLeadOwner/LeadTarget, recovery/provider admission, Pi scoped read/generation admission and existing utility capability interfaces. Saved native root provenance is distinct from saved lead recipient; old targets/incarnations are not retargeted. Epoch/provider execution proof is separate in the domain and post-probe recheck, except R1-01's admission conflation. GET exposes allowlisted source/result/delivery fields and generic diagnostics, constructs validated GitHub links, and does not invoke loading, sending, GitHub polling, delivery reconciliation or monitor writes. Text is inserted as text and links are separately validated. Ordinary trusted local operator boundary is preserved.

Native health is conservatively limited to cold metadata plus the exact accepted latest in-progress turn; unloaded, mismatched, terminal or uncertain evidence is not healthy. Four per-request probe workers and a five-second request budget limit work. Direct CI health uses the real Remote observation timestamp, successful/owned poll proof and 60-second display budget; failure retains prior facts without inventing a CI failure. Pi correctly declines passive live utility health because Lookup proves submission, not current activity; the inventory itself should remain supported after R1-02. Pi reads retain the existing ready-runtime/package/generation admission boundary.

A1 preserves activity/timing truth: accepted transcript transitions retain one follow-up behind an older successful read; an active transcript with idle activity uses active cadence; unchanged deltas do not force reads. Idle-event invalidation retains actual totals/time, coalesces behind the existing gate/cycle floor, keeps events received during a read, and preserves failure backoff. Coherence and stale/error checks remain authoritative. This fixes the demonstrated races; it does not prove every reported unavailable message shares that cause.

UI uses existing Resources tabs, table/disclosure patterns and normal conversation/Team status composition. Reviewed actual Chromium/Firefox fixture assertions for exact recipient selection, multiple attempts, terminal versus notification status, focus/disclosure preservation, escaping, failure retention, pause/late response, keyboard navigation and mobile local scrolling. The missing real Pi composition is R1-02, not evidence that the general UI pattern is wrong.

## Documentation placement and preservation

README already links the portal guide and backend contract reference. `docs/workspace-portal.md` is the appropriate current reference for monitor/read/refresh semantics; `portal/internal/agentbackend/README.md#monitor-inventory` records the lasting Pi capability constraint and links that contract. Diagnosis, exact revisions, receipts and temporary execution claims remain in session records. Readers can reach the explanations without private session context; the README remains an entry point. No content/anchor moves, prerequisites, failure/recovery instructions or supported upgrade paths were removed or retired. No new upgrade/runbook is needed for additive reads and unchanged state formats.

Placement and preservation are sound. Fidelity is qualified by R1-01/R1-02: current-recipient and shared Pi inventory claims require the focused corrections. The activity prose agrees with source and bounded regression evidence and makes no deployed-success claim. No KB publication or supported migration retirement is involved.

## Verification and limits

Read the packet, plan/state/design and activity diagnosis, relevant source/tests, complete commit metadata/diff, existing expected-red log, failed shared-batch log and final rendered-browser result. Reused owner quick evidence within its stated unchanged input scope; did not treat the failed whole-web batch as aggregate green. Checked `git diff --check` successfully and final clean HEAD/status independently. Ran only the bounded in-memory header reproduction above. No long checks, runtime mutations, service launches, source edits, commits or publication performed.

Existing evidence supports the diagnosed activity race, monitor projection/HTTP paths and Codex rendered composition. It misses the two supported cases identified above. Full documented package check is still pending after findings disposition. Actual affected user browser timeline, candidate deployment and live usability are unverified; no approval for those operations is implied. Passive health remains approximate, terminal notification acceptance is not proof of worker resumption, and Pi live utility health is intentionally unsupported.

For narrow corrections following this report, owners should run the smallest affected request/identity/consumer checks and the lead should inspect exact remediation. A new design or expanded public boundary would require affected-lane review; a full review rerun solely to confirm these narrow fixes is unnecessary under the skill.

Stable session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-worker-monitor-visibility/
