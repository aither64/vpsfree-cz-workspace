# Measured hot paths and implementation brief

20-second 99 Hz cpu-clock profile of live PID 680711: 3,125 samples; 20.1%
include codex-web scanPageMetadataAt, 12.0% decodeCertifiedBinding, 15.8%
background GC. Concurrent /proc CPU delta: 151.1% user + 21.7% system.
Root trace showed heavy file reads; trace elapsed syscall time includes sleeping
threads and is not CPU attribution. The installed source already includes the
December 7 activity and retry-backoff improvements.

## Scope and design

1. codex-web exposes ReadRecentThread for background text/status consumers,
   using the existing latest-page request and validation pipeline. It avoids
   display-only rollout timestamp/mode enrichment, citation presentation and
   unused continuation allocation. Native recent entries, status, latest turn,
   settings and source/generation checks remain current. Existing ReadThreadPage
   behavior, including the 60-second metadata freshness contract, stays intact.
2. The portal progress observer uses this optional backend-neutral reader where
   implemented, with the established paged/full-read fallbacks for other clients.
   Its consumers inspect recent text, turn/status and activity, not exact display
   timestamps, collaboration mode or rendered citations.
3. Extend the existing single immutable binding wire pair with an owned catalog
   snapshot. On an exact-byte hit, current workspace/root/socket identity must
   still match; pure contents validation can reuse its result only when the full
   catalog value matches (including providers, never digest alone). Changed
   catalog runs full validation. Return deep clones and continue reading private
   file bytes/permissions and operation-control sidecars on every read. No cached
   execution authority or routing decision.

## Compatibility, deployment and recovery

No persisted formats, Codex version, protocol requests or browser API changes.
The new Go method is additive and optional; old adapters retain their fallback.
Update dev-workspace's codex-web pin, then compose and publish workspace and
host configuration selections. Activate the reviewed user-profile application
under the installed machine claim/transition workflow; host deployment only if
the matching contract requires it. Preserve active conversations; verify health
and continuity. Follow forward recovery if activation needs correction.

## Verification

Quick: targeted Go tests for latest-page/metadata behavior and provider wire
validation, changed bytes/catalog/identity, immutable copies, fresh sidecars;
compare existing provider benchmarks. Regression tests prove background reads
do not enqueue enrichment or create continuations while retaining latest text
and status; normal browser pages still enrich. Portal tests verify optional
reader selection and fallback behavior. Run formatting and diff checks.

Commit completed changes and clean history, independent final review, then
relevant full source checks and composed package build. Keep profile artifacts
ignored. After deployment repeat a bounded CPU profile and /proc sample under
ordinary load, report variability and any remaining hot paths. No arbitrary CPU
target or change to polling intervals is used to claim success.

## Measured recovery-sweep follow-up

The first deployed package removed both targeted sampled hot paths, but live
CPU is still high and startup reconciliation adds load. Recovery remained
8.9% of the settled profile (10.1% in the original). The workspace has 103
active and 401 archived manifests. `recoverRuntimeSession` invokes the
backend guard, including strict creation-record parsing, before its existing
archived/missing-thread/wrong-socket skip. Move that skip before the backend
guard. Rejected summaries still produce no action and no state change;
eligible summaries retain the exact guard and all recovery/admission checks.
No new cache, format, policy, polling delay, or public interface.

This bounded follow-up uses this lead brief. Run existing focused recovery
tests, then independent affected-lane review and rebuild/redeploy. Do not add
a test that merely repeats the guard ordering; existing recovery coverage
checks the behavioral contract. Reuse unchanged codex-web review and CI.

## Follow-up: submission history projection

A fresh 60-second run on the first deployed candidate averaged 192.23% CPU.
The 20-second profile attributes 17.16% inclusive CPU to instruction
reconciliation, 13.63% to submission-attempt verification and 12.16% to its
history walker. Two retained sessions repeatedly hit the aggregate ten-second
observation deadline even after more than twenty minutes. These are recurring
costs, not merely startup work. Inclusive percentages overlap.

Reduce the cost of the existing proof before changing its retry policy. The
submission-attempt verifier consumes only item identity, type, client ID and
user-message content, yet the shared decoder currently allocates full maps for
all tool output and other bodies. Add an internal projected page decoder for
this verifier, retaining every item/turn identity and the exact existing
pagination validation. Full transcript/prompt consumers keep full decoding.
No cache, cursor reuse, skipped pages, early queue success, or changed deadline
is introduced. Identity conflicts, absent attempts, invalid user content,
duplicate IDs, malformed pages/cursors, transport errors and cancellation must
retain their current outcomes.

The scope is codex-web plus its existing runtime and deployment selections.
Public/native requests, persisted state, receipt ownership, execution admission,
backend interfaces and UI remain unchanged. Mixed versions and rollback retain
the prior contracts. Deployment is the existing compatible user-profile switch;
retain the current package as rollback and preserve the native process.

Quick acceptance: existing recovery/submission tests, projected versus full-page
validation equivalence for malformed/duplicate/paginated data, user-message
content preservation, and a synthetic large-tool-output benchmark with allocation
counts. Final review covers full branch history and consolidated dependency
streams. Longer acceptance is published CI, composed build/contract, compatible
activation, health/native/naming checks, and settled live CPU/perf comparison.
The decoder rationale belongs in a source comment; product documentation needs
no change because supported behavior is unchanged. Individual measurements and
rollout details remain here and in the rollout record.

Review correction: encoding/json struct fields accept case-insensitive aliases,
which changes the old exact-key receipt semantics. Preserve an exact-key raw JSON
map, decoding only the four consumed fields; all pagination checks stay shared.
Added alternate-case receipt/ID/duplicate regression cases. Corrected benchmark
is about 1.5–1.6x faster (49.6–52.6 ms to 32.4–32.7 ms) with 45% fewer allocated
bytes (5.19 MB to 2.83 MB), superseding the rejected struct projection's numbers.
No aliasing/custom JSON parser is retained. Recovery uses a corrected forward
package under the existing transition contract; predecessor protection is for
recovery evidence, not permission to select an older profile.
