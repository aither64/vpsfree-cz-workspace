# Session-creation availability review

Same reviewer /root/claims_final_review, gpt-6-astra/xhigh, installed standalone
fallback because the verified roster remains null. Retain your saved settings.
Read mandatory-change-review/SKILL.md and all four lane references. Perform
general, architecture/repetition, scope/proportionality and risk/compatibility
review directly, without delegation, edits, deployment or long tests.

Original claims implementation was reviewed in all four lanes; R1–R4 were
remediated and directly verified. You accepted the queue follow-up at 2ae541c
in claims-queue-review-result.md. Preserve those reports. Review the new
availability correction against 2ae541c, plus full final histories and pins.
New user requests require session creation to remain usable during development
and reject unnecessary session compatibility layers. They chose a custom name
to resume work; do not touch that session.

Observed selected-runtime failures before any candidate activation: routine
collection owned exclusive transition.lock for 11–13 seconds; creation's shared
admission has a 200 ms budget and mislabeled this as a runtime change. A separate
naming request failed with server category after 1.437 seconds; the backend root
cause remains unproven. Portal/naming-only restart restored a benign ephemeral
inference. Main conversation service stayed running. A temporary runtime-only
mask now pauses automatic collection; it must be removed after fixed selection.

Changes in runtime commits e0b4abb and 63f08f4:
- Collector takes shared generation admission and exclusive payload-preparation
  guard. Host coordinator preparation and direct profile-artifact preparation
  take its shared side. Package switches retain exclusive generation admission.
- New claim admission shares the payload guard for grants. During collection it
  returns waiting immediately; queued grant ticks skip a busy guard without
  blocking scheduling. This excludes new grants across collector resource checks
  and deletion. Existing held claims and retention protections remain.
- Creation responses distinguish actual update contention from unavailable locks.
- Production naming falls back to development-session on private utility errors,
  invalid output, unavailable helper or timeout. Existing utility_error/timeout
  outcome strings remain diagnostic; no new schema/outcome is introduced. Original
  input/files/provider/settings and atomic collision handling remain. Parent
  cancellation still cancels. A custom slug can be supplied before creation.
  Generic unconfigured/injected adapters keep their explicit failure contract.
- Workspace verification guidance requires disposable fixtures and concurrent
  collection/creation plus naming failure acceptance before package selection.

Quick verification: claims 21 tests/99 assertions; collector selected cases 9/54;
actual host collection admission 1/4; focused Go session naming, preparation and
creation tests pass in 10.56 s; naming-runtime launcher tests pass in 0.537 s.
Matching configuration/application deployment contract passes at final runtime.
Configuration generated pin hooks passed. No new dependency or hook bypass.

Overall risk high: shared lock ordering, collection safety and persisted creation
recovery. Inspect all preparation/grant paths and package-switch exclusion, not
only the success path. Consumer pins remain the existing direct nested workspace
override and confctl dev-workspace/devWorkspace channel; extension and siblings
are unchanged. Generic runtime owns behavior, workspace owns site verification
instructions, configuration owns operations guidance. No Codex/codex-web update.

Final exact heads, complete base-to-head series and final diffs are in
claims-final-inventory.json and *-claims-final-series.txt / *-claims-final.diff.
Runtime split: one claims feature, one collection availability fix, one naming
availability fix. Each new fix addresses an independent reported incident. All
follow-up fixes are folded into their owning commits. Each consumer has one final
runtime pin generated directly from baseline; no intermediate pin is retained.
No migrations; none merged, released, deployed or externally consumed. No claims
package has been selected. Current state formats remain additive claims schema 1
plus unchanged legacy ledger/preparation formats.

Review history and migration lineage explicitly. The new compatibility code is
bounded coexistence with original records, not session migrations/adapters; the
legacy executor is preexisting recovery code. Live inventory contained no running
jobs or held reservations and one unsubmitted integration in preparation. No other
session's records may be settled or edited to simplify this change. Original
recovery remains supported in this deliverable; assess proportionality within
this boundary and report any concrete scope concern.

Docs changed: runtime docs/coordination-operations.md and
session-preparations.md, plus workspace docs/agent-instructions/verification.md.
Other claims/legacy guides and configuration operations guide remain as previously
reviewed. Exact incident/rollout evidence lives in this initiative. Design/state
include this correction and temporary mask cleanup. No default-branch integration
is authorized. Build/test under utility monitoring after review; parent supervises
predecessor-owned deployment. Write claims-availability-review-result.md and
report concrete findings with severity, file/line and residual gaps.
