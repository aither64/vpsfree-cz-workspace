# 2026-11-29-worker-monitor-visibility

## Goal

The workspace workers can go idle, but leave monitors around that will wake them when the monitored action finishes. This is used e.g. to watch github workflows. While a useful mechanism, it is inscrutable from the outside. Worker status should signify that while he is idle, he is monitoring something and waiting for a result. It'd be also useful if we could see the monitors in the portal... for example even the worker status could link what is it waiting for.

Suggest a solution.

On 2026-11-30 the user requested implementation, then added a fix for frequent
“Activity unavailable” and “Timing update unavailable” messages, including this
session. The brief pause preceded this expanded request. The user later requested that
runtime monitor notifications appear under the chat Activity filter and render
as readable status updates instead of raw JSON in Message-only view.

## Affected repositories

- `dev-workspace`: runtime monitor records, worker status and portal shell.
- `codex-web`: existing shared typed activity classification and display-text
  rendering for monitor chat notifications. Original monitor inventory and
  activity-refresh changes remain in dev-workspace.
- Implementation, regression checks, independent review and feature publication
  are authorized. The user subsequently authorized deployment to aitherdev via
  `vpsfree-cz-configuration` after successful completion. Default-branch
  integration was subsequently authorized by the user and completed for all four
  registered repositories. The additional already-selected extension merge
  was explicitly approved by “merge” on 2026-12-01 and is now integrated; see state.md.

## Approach

Implement the accepted recipient-specific monitoring indicator and Resources →
Monitors list. Architect refreshes the sufficient implementation brief against
current sources. A bounded diagnostic package investigates activity/timing
unavailability, including read-only evidence from this session where possible.
Release disjoint implementation packages once interfaces and file ownership are
settled; sequence shared UI edits and all index/commit windows. Owners supply
regression evidence and documentation, followed by independent final review.

## Decisions

- Preserve the existing execution state and expose monitor context separately.
- Fix the cause of incorrect unavailable status; preserve honest stale/unknown
  behavior when data cannot be obtained. Do not fabricate activity or timing.
- Read-only monitor visibility; no new monitor controls or wake-up mechanism.
- Classify monitor outcome notifications as Activity and format them through
  the existing transcript presentation path. Preserve ordinary messages/JSON
  and useful outcome/source evidence; determine the owning shared interface
  before edits. Include this addition in the verified deployment head.
- Current root, runtime registration and session binding were reverified after
  the user's move notice. Current source heads replace yesterday's baseline.

## Compatibility and deployment

Use additive portal/API exposure and unchanged monitor records. Preserve exact
current recipient identity across provider/lead changes; old root provenance
does not authorize retargeting monitors. Record any additional compatibility
constraints uncovered by the activity diagnosis. Prepare matching configuration
channel and workspace user-profile runtime pins; deploy to aitherdev after
required checks pass. Preserve the extension selection and the existing profile
deployment boundary. Integrate approved final heads with fast-forward merges
after verification and retain feature refs. The four registered integrations
are complete; the selected-extension merge was separately approved and completed.
Complete deployed lineage was verified before aitherdev was released.

## Documentation

Readers: workspace users choosing the solution and developers implementing it.
Current design belongs in this session's `design.md`; implementation updates
the owning runtime documentation alongside code. Diagnosis/evidence remain in
session records.

## Testing plan

Use focused existing Go/Node fixtures for monitor visibility, recipient mapping,
terminal/notification distinction and activity/timing regressions. Add actual
failed-request/state transition evidence before choosing a fix. Run quick checks
and commit all intended changes before independent final review; run applicable
longer checks afterward under the monitor skill. Avoid live CI runs or worker
restarts merely to prove a read-only view.

## Postdeployment user feedback: availability and monitor color

The user supplied two screenshots from another active session showing uneven
Idle/Monitoring separator spacing and intermittent Monitor status unavailable,
and reports Activity unavailable/Timing update unavailable still recurring.
Reopen that behavior: use one correlated passive trace of the actual affected
thread, preserving stale/error truth, before selecting a narrow fix. Previous
A1 source regressions and M3 own-session browser success do not establish this
case. Separate the reversible spacing correction from availability diagnosis.

The user also reports monitor results remain in Messages there, accepts keeping
them there, and asks for a distinct blue background. Inspect those real retained
messages, preserve canonical text/copy/receipts and ordinary message styling,
and select the smallest existing UI extension. No arbitrary-JSON recognition,
provenance framework or forced Activity redesign is required by this follow-up.
Retain current reviews/evidence within their proven scopes; review/check changed
behavior and redeploy under the existing authorization using a new machine claim.
Uploads remain outside Git. No default-branch integration is authorized.


## Final delivery and reservation correction (current user direction)

The user rejected release while workspace changes remain unmerged, requested the
instructions fixed, then explicitly directed: “okay, when the work is done,
deployed and verified, merge your changes and release aitherdev”. Integrate the
four registered feature repositories (codex-web, dev-workspace,
vpsfree-cz-configuration, workspace) into remote master after final verification
and deployed acceptance. Retain the current machine claim throughout. Earlier
no-integration statements are historical. R2 corrects the authoritative machine
retention paragraph and its routed references; it preserves administrative
recovery and original journals, and does not permit missing merge proof to be
replaced by administrative release. A3 corrects demonstrated initial-load stale
response and slow retry paths; final deployed acceptance is still required.
