# Naming startup refinement: final affected-lane review

Retain /root/optional_questions_review at its saved gpt-6-astra/xhigh. Read the
mandatory-change-review skill and all four affected lane references (general,
architecture/repetition, scope/proportionality, risk/compatibility). Review this
committed refinement directly, no nested agents/source edits/long tests/live
mutations. Write naming-startup-review.md. Preserve naming-review.md unchanged.

Same root and initiative. Initial naming review and packet remain context.
Updated complete exact ranges/series/status: naming-final2-inventory.json.
Full diffs: naming-final2-<project>.diff. New runtime delta from previously reviewed
4df1052: naming-startup-refinement.diff. All worktrees clean and commits published.
Repeated pin streams still consolidated: one runtime helper pin, one workspace
runtime pin and one generated configuration runtime pin. No migrations. Previously
deployed refs/rollout evidence retained as recorded in the original packet.
Helperf3633de unchanged, review/native/full package/CI evidence retained.

Initial runtime CI39410404297 failed only its creation VM; fast/archive passed.
Logs were downloaded before any retry (naming-runtime-ci-{detail.json,failed.log}).
Inherited primary naming succeeded, but explicit alternate failed at thread/start
in52/61ms on initial attempt/retry. Native global fixture defines only primary;
alternate exists only in the host catalog. Ordinary native processes import all
catalog definitions through workspace-host provider native-args. The isolated
naming child previously omitted that projection. Do not classify the failure as
flaky or change the fixture's global config to hide it.

Final implementation reuses that exact authoritative host export at child startup
with the trusted package-root/workspace identity, using bounded captured stdout,
a five-second process budget, static failure diagnostics and no credential copy.
It imports every provider, then appends the immutable model-catalog override and
fixed native app-server arguments. Per-call explicit/default provider selection
and echo validation remain unchanged. Generic launchers without a workspace
identity retain native configuration. Registered exports fail closed. Existing
restart requirement for provider connection/catalog changes remains documented.
Check actual host CLI admission/package-generation semantics and startup ordering.
The exporter is read-only and already used under transition admission by ordinary
native launches; no new auth/URL/token-file policy is rendered in Go.

Startup tests pass for forwarded primary+alternate args, nonzero/invalid/oversized
export, version/lifetime and generic cases. Focused cmd/workspace-portal and
internal/web naming checks passed0 (0.557s/1.018s). Matching deployment contract
passed at runtimec47e7b5. Nix fixture formatted; git diff --check passed. New longer
checks await this review. Prior native0.163.0 regression and helper checks remain
exactly applicable; prior runtime package passed but is to be rebuilt for final
source. The real creation VM now proves Luna requests reach primary for inherited
naming and alternate for both failed-output and successful retry attempts. Its
global configuration deliberately still omits alternate.

High risk remains provider/protocol/startup and ordered deployment. No schema or
saved request digest/identity change, no global config/credentials/live session
provider or worktree edits. User authorizes fixing this regression and normal
no-reboot system/profile rollout under existing reservation90fb300f. No merges,
reboot, release, archive or session creation/replay as a test. Synthetic direct
live naming smoke already passed with provideropenai, no session created.
Assess final whole-branch history and matching pins, including no obsolete
iterations/redundant updates and explicit no-migration conclusion. Prior GUI and
archive design is unchanged; focus substantive inspection on this refinement.
