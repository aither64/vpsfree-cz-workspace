# Display brief

Allow a systemError transcript to present idle activity only for the same nonempty
latest turn, with fresh activity reporting failed and idle and a valid completion
time no later than its observation. Existing thread, turn, freshness and read-
failure checks remain. Keep the native status systemError and its error badge;
activity display does not authorize input, change holds or resume execution.
Unknown/systemError without this proof and mismatched or active data remain
unavailable. The shared projector is backend neutral; it consumes the existing
normalized interface rather than adding a backend-specific branch.

Reuse existing activity/timing components. Add focused projected and mounted-
page regression coverage for failed-thread idle display, preservation of native
status/admission, stale/missing/mismatched completion and subsequent active turns.
Demonstrate the new regression fails without the change. Run the existing browser
contract/read-cycle suite in the repository Nix shell; no wall-time CPU gate.
Commit/publish all intended changes and consolidated pins, then independent final
review before exact CI/composed build. Ordinary compatible profile activation
under a new typed machine claim, followed by deployed asset/display checks and
native/naming continuity. No live prompt, turn, session or backend is restarted
for validation. Forward recovery through ordinary compatible profile selection.


# Provider transaction brief

The shared Go engine currently reloads complete selected histories between every
participant, producing quadratic history traffic for an all-worker switch.
Extract the existing metadata/settings capture from full history capture. Capture history once; use metadata-only preparation checks, then complete
post-pause and final history comparisons. Between
participants, retain fresh metadata/settings/title, identity, idle/queue/retry,
recovery, socket and descendant checks for every target, but read full history
only for the next source immediately before its native intent. The final complete
comparison still refuses collective publication if any source changed.

Ruby callbacks repeatedly parse identical large source proofs, including once
for duplicate-key validation and again for ordinary Hash conversion. Keep the
strict parser; return an immutable parsed tree. Cache only within a synchronous
writer callback and clear on exit/exception. Bound retained serialized input to
64 MiB (oversize proofs remain supported without caching). Always reread private
files and verify exact digest; rerun ownership/catalog/package and shape checks.
Fresh request.lock state, control, journal and evidence remain outside reuse.
Do not change parser algorithms, formats, supported history size or generations.

When runtime presence is unavailable, recovery status must first check existing
provider admission. Its refusal maps to the existing unavailable status/error,
which holds input and hides Resume. Archived or truly stopped sessions retain
their ordinary behavior. No new backend branch or UI interaction is needed.

Acceptance: deterministic full-history request counts at multiple participant
sizes; changed source history/settings and final publication refusal; existing
transaction cancellation/unknown intent/recovery cases; callback parse counts,
changed bytes/permissions/context and immutable returns; recovery state/banner
for affected and unrelated sessions. Synthetic large-history measurement supplies
local cost evidence without copying live history or triggering live switches.


Refinement after tracing the boundaries: capture and the pre-reservation check
need fresh metadata/admission but do not consume history to authorize native
forking. Keep the captured history once, then compare the entire scope after
terminal pause and before first intent, and again before collective commit.
Avoid two earlier redundant full-history passes. Changes during preparation are
still rejected after pause, before any native fork. This reduces one-worker
source passes from five to three including capture; for n participants the
source-history passes fall from n*n+4*n to 4*n-1. Child verification and all
metadata/admission checks remain unchanged. Tests must inject a source-history
change in reservation and prove zero forks, plus a later change and no commit.


## Communication repair brief

Stable grant Identity.Thread remains the original lead/session identity. Native
readiness, reads and sends resolve the current lead through the existing
teamruntime binding resolver under the caller's session runtime locks. Native
receipt lookup and original-submission proof must use the existing workspace
client's binding-lineage reconciliation, retaining saved envelope/options/IDs;
uncertain or ancestor-prepared inputs must never be resubmitted to a new child.
No communication record/schema migration or native version change.

Native tool caller discovery must recognize only a freshly verified current lead,
return its stable origin identity, and retain the actual caller for revalidation
after lock waits. Preserve the existing CLI/operator path and current Pi behavior.
New helper code may require ordinary MCP/native reconciliation for already-running
helpers whose launch package is immutable; inspect that deployment boundary, do
not treat a portal-only update as proof that old helpers changed.

Hold detail should distinguish runtime absence, missing/corrupt permission, socket
generation mismatch, a real current-lead hold, provider transition and user/approval
wait, with the appropriate Resume/respond/wait/operator action. Keep detail within
the existing record budget and use normal UI/status rendering. No custom UI.

Verification: disposable current-binding fixture with preserved origin grant,
queued delivery to active child, genuine child hold followed by permission, receipt
lookup/retry without duplicate send, current native reply and rejection of former
lead/member identities. Count metadata/activity reads and assert held readiness
performs no native reads; no full history calls added to readiness. Existing
communication/native/CLI contracts and relevant wrapper receipt tests must pass.
Run quick checks, commit, independent affected-lane review, then final package CI
and composed build. Deploy through existing held claim; read-only history/receipts
verify the two original messages. Do not synthesize peer messages or mutate grants,
permissions, saved delivery tuples or native receipt state.

Documentation: existing communication reference owns stable identity/current route
and hold recovery; rollout specifics and helper cutover evidence belong in session
records. Apply the user-facing writing skill to new explanations.


Helper cutover: livePackageSwitchPolicy 4 requires current-lead communication
caller resolution; reporting policy stays 4 with unchanged tools/arguments.
The selected policy-3 source already understands the target registration and
uses exact live-policy equality to choose ordinary source-owned maintenance.
This avoids a new reporting policy that the selected source's strict readers
cannot accept. Existing state, operation, reporting and native versions stay
unchanged. Verify launch package/helper replacement, original receipts, health,
naming and restored continuity after activation.
