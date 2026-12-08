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
