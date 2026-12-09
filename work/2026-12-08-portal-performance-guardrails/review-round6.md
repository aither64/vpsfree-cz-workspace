# Independent final review, sixth pass

No Blocking, Important or Advisory findings across the four requested lanes.

The metadata reads are confined to disposable scheduling and uncertainty
prefilters. SQLite revision/checkpoint semantics remain sufficient to invalidate
settled hints, while action and reconciliation paths retain full locked proof
loading. Legacy state and marker recovery retain their existing behavior.

The retained independent reviewer `/root/guardrail_review` performed this review
directly. Native thread `01a25704-488f-7f80-a11b-ea2729f4c63a`, current turn
`01a25a67-4154-7462-a8e3-c7a9b41d8a54`, records `gpt-6.1-sol`, `xhigh`,
danger-full-access and approval never. I verified those native settings and the
installed `xc7125sa` catalog's unchanged default delegated review-purpose role
and full execution access. Catalog file SHA256 remains
`21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f`.
Only review records have been authored by this reviewer; independence is intact.
No source edits, nested agents or long integration runs. Risk remains high
because the change concerns persisted execution evidence and admission.

## Complete series and pin consolidation

- Runtime: `afc4183f6528482ec51a87506ac492473e08cdbe` to
  `a4d387814017f57dbb70fbc9742194566604ca56`. Complete series:
  `f7d8ff46` maintenance wire reuse, `e7587826` contributor guide, `1df0bc8a`
  busy-lead preflight, `eb8c9cdd` roster cache, `bd258888` serve parallelism,
  `6013dc34` target-scoped instructions, `a4d38781` passive metadata reads.
- Workspace: `15dbf66a59362f9eb9f9533e99015cf1c8d5be9e` to
  `cb46fefe37b7eeba43ff07627a948030bb5ca5af`, one runtime pin. The remote
  comparison additionally contains the previously reviewed routine tracking
  commits `01b662eb7`/`15dbf66a` above `21e31fb35`; the product base is unchanged.
- Configuration: `d1f0f6ebca5e0171aa6e758f16e2a772c37462aa` to
  `e8bc9905df361fd3216ce433b62f85a710a97970`, one final runtime pin and complete
  generated base-to-final changelog.

Inspected complete commit lists/final diffs and actual new/adjacent code. No
obsolete implementation approaches, fixups, unused compatibility paths or
unrelated bundled behavior remain. Previous optimizations remain applicable.
No migrations or new persistence formats anywhere in the series: the edit in
`migration.go` only preserves its existing eager call through the helper's new
argument, without changing conversion, schema or recovery semantics.

Workspace `89cb8825` is superseded by `cb46fefe`; configuration `feba7994` and
`2d88ff28` are consolidated into `e8bc9905`. There is exactly one final update
per logical consumer runtime stream, without redundant pins. Both locks change
only the runtime node, selecting `a4d38781` with
`sha256-vc22dPMQARnJmy6YTMw73759W+aSypUfZitUo6J0GoM=`. Extension, native,
codex-web, sibling inputs and follows are preserved. The deployed `6013dc34`
remains an ancestor; prior exact rollout sources remain records. No parser
experiment, new dependency or native/backend contract is introduced.

## Lane conclusions

General: the change removes measured repeated evidence work at the actual store
and two worker consumers. Regression gates cover small/64-row store costs and
empty/populated idle and reconciliation prefilters; their negative controls fail
when eager loading is restored. Tests preserve metadata/full equivalence,
legacy full snapshots, invalid pending proof, scope, marker/database privacy,
missing database versus migration sentinel, and unmarked fallback proofs outside
the eager batch. Revision/digest tests cover unloaded evidence changes and
resumption of full admission. All intended changes are committed and source
worktrees are clean.

Architecture and repetition: `Load` and `LoadMetadata` share the existing scope,
marker, metadata validation and fallback capability logic through one internal
helper. Full `Load` retains its existing eager working set. The only production
metadata consumers are `retryIdleCandidate` and the initial uncertainty test in
`reconcileTurnRetry`. Proof, status, binding, migration and action consumers retain
eager loading. There is no new cache, parser, backend interface or duplicated
validation policy. The internal boolean is bounded by the two explicit public
read methods and existing eager-only internal owners.

Scope and proportionality: metadata plus the existing revision is enough for the
two passive decisions; retaining pending, binding, managed and fallback validation
avoids turning this into an unchecked header read. A small optional working-set
branch fits the observed cost and is simpler than changing polling, adding an
event framework or retaining decoded authority. Tests exercise owned scheduling,
recovery and cost boundaries without reimplementing SQLite conformance.

Risk and compatibility: metadata and revision are selected together within the
existing SQLite read transaction. `decodeState` still validates the complete
metadata, including any embedded pending snapshot and execution binding. The
unmarked fallback-origin query still checks persisted evidence beyond the first
batch at the same recorded revision. Every supported metadata/snapshot/settings
mutation flows through the existing transaction that increments `retry_state`
revision, including writes to unloaded rows; overflow refuses rather than
wrapping. Loaded working-set contents can vary, so normalizing only `Snapshots`
for the SQLite scheduling digest is correct. Legacy state has revision -1 and
retains full snapshot hashing.

The settlement wrapper captures state after the admitted save/checkpoint; it
cannot certify a later unlocked read. A changed, due or uncertain token returns
to the original full admission path. The reconciliation prefilter confers no
execution permission: `Controller.ReconcileOnly` still calls full Load and then
Lock/full Load before exact receipt processing. Runtime/team/conversation,
identity, policy, boundary and backend checks remain intact. Missing/pending
markers retain the original sentinel and locked recovery path; existing marker
publication, conversion and fallback compatibility are unchanged. Metadata
reads do not migrate or produce a new on-disk format, so predecessor and forward
package recovery remain compatible.

## Documentation and verification

Documentation placement/preservation conclusion: README/AGENTS continue to route
contributors to `docs/how-to/portal-performance.md`. Its new paragraph owns the
durable rule for revision-based passive comparisons and explicitly requires full
proof under action admission; its named test links resolve to the owning checks.
Source comments own API/digest invariants. Product guidance contains no individual
CPU result or rollout status. No content was moved or removed; supported upgrade
and recovery instructions remain accessible. No placement/preservation gap found.

Independently ran on committed `a4d38781` through the repository Nix shell:

```sh
nix develop --command env DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/guardrail-review-no-provider-catalog go -C portal test -mod=readonly ./internal/turnretry ./internal/web -run 'TestRetryMetadata|TestRetryIdleDigest|TestRetryIdleLegacy|TestSettledRetryEvidenceChange|TestSettledRetryMetadataReadCost|TestSchedulerRecoversInterruptedEvidenceMigration|TestSettledRetryFailureDeadlineAndAcceptedCheckpoint|TestSettledRetryUncertainBypassesIdle|TestSettledRetryUnavailableExecutionProof' -count=1
```

Both packages passed (turnretry 4.570 s, web 4.180 s). Inspected the final quick
and store/worker negative-control logs. `git diff --check` passes for all exact
ranges. This report was written under the shared `dev-session-tracking.lock`;
no source or other session record was modified.

Residual limits: a passive read intentionally does not detect corruption in
unloaded snapshot bodies until proof is used, consistent with the existing lazy
rows beyond the eager batch. Supported writers must advance the revision;
out-of-band row edits without that revision are outside the writer contract.
Neither condition permits execution without the normal full proof path. The
preliminary long scale result overlapped a negative-control compilation, so it
is not treated as definitive final-source coverage; exact final CI remains
required. Final-head application/creation CI, composed build, authorized compatible
activation, continuity and comparable CPU/profile/latency windows remain pending.
The 116.60% baseline exceeds the target; sustained CPU below 100% is unproven.
This review grants no merge, lifecycle action or machine-claim release.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-performance-guardrails/
