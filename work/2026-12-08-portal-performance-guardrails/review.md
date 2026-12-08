# Independent final review

No Blocking, Important or Advisory findings.

Reviewed by `/root/guardrail_review`, the fresh standalone reviewer assigned
`gpt-6.1-sol` / `xhigh` / full access from the installed catalog fallback.
The initiative has no retained roster. Review performed directly, without
nested agents or source edits. Overall risk: high because maintenance reads
guard execution and package transitions. All four requested lanes were covered.

## Exact scope and history

- dev-workspace: `afc4183f6528482ec51a87506ac492473e08cdbe` to
  `e75878269e58c8f006da393e5cac961cdec98bc9`; inspected both complete commits,
  `f7d8ff46` (parser reuse and its tests) and `e7587826` (contributor guidance),
  plus the final diff and adjacent callers.
- Workspace: `69e31e68c238af874b3aafdff566c525669584d2` to
  `9627c7bf29386f7d66ecb5f0f034bdaa56c41ce2`; inspected the runtime selection.
  The local remote-tracking merge base is `a8c04378e50d23b210cd3fd4062231de4602976d`;
  also inspected `69e31e68`, which adds only this initiative's initial tracking.
- Configuration: `d1f0f6ebca5e0171aa6e758f16e2a772c37462aa` to
  `16c687aae154dd5d4559cc99aebf988cfc580f8c`; inspected the generated input update.

No obsolete branch approaches, follow-up fixups or unused compatibility paths
remain in these series. Commit boundaries match independently reviewable work.
Each consumer has exactly one runtime-pin update in its logical stream; there
are no redundant repeated updates to consolidate. Both pins select `e7587826`
with the same content hash. Extension, Codex, codex-web, sibling inputs and
follows paths are unchanged. No migrations, schema changes or new stored formats.

## Lane conclusions

General: the change matches the bounded CPU optimization and durable contributor
check request. Tests use the real `Store.Load` path at two participant counts,
validate fresh context after warming and cover result mutation, concurrent slot
replacement and oversized accepted records. The supplied negative-control log
shows that reverting the optimization fails both allocation budgets. The ordinary
application check runs `go test ./...`, and normal CI includes that check.

Architecture and repetition: maintenance owns its wire validator and reuses the
existing `userstate.WireValidation` helper. There is one bounded slot and no new
framework or duplicate policy. Consumers include the web admission wrapper,
native execution admission in workspacecodex and CLI/control paths. The helper
interface and downstream contracts do not change; the two consumer pin changes
select the owning provider without copying its implementation.

Scope and proportionality: reuse is limited to the duplicate/alias syntax pass
on exactly equal bytes. The implementation retains the upstream YAML and JSON
parsers, allows duplicate concurrent cold work and leaves deeper binding decoders
strict. The tests and short contributor guide fit the requested scope. The long
CPU experiment stays opt-in; no scheduling or latency change is introduced.

Risk and compatibility: every operation read still checks the current private
file, decodes a fresh JSON result and checks current operation/profile semantics.
Identity-envelope success cannot make unknown fields acceptable to `Load`.
Matching bytes are owned and compared under the existing helper's mutex; no
decoded authority or admission result is retained. Startup/pointer decoders and
historical-owner replies retain their strict paths, routing and pointer rechecks.
The trusted local-operator boundary is unchanged. No new state is produced, so
this batch adds no mixed-version or rollback format constraint. Application-only
deployment is consistent with unchanged host-module behavior and native selection.

## Documentation placement and preservation

The README remains an entry point and links to the developer task guide at
`docs/how-to/portal-performance.md`; AGENTS routes relevant contributors there.
That guide owns lasting cost/scaling, cache and regression-check guidance. The
nearby source comment owns the exact wire-reuse invariant. Commands agree with
the source/Nix check entry points, examples name existing tests and the allocation
comparison is clearly distinguished from a CPU target. The unchanged
`docs/cpu-benchmark.md` remains authoritative for the opt-in controlled experiment.

No content was moved or removed. Existing maintenance owner-routing, upgrade and
recovery instructions in `docs/maintenance-mcp.md` and `docs/workspace-updates.md`
remain accessible and applicable. Individual measurements, exact pins and planned
rollout/rollback evidence stay in the initiative records. No private branch or
deployment status was added to maintained product guidance. No documentation
placement or preservation exception remains.

## Verification and residual limits

Independently ran on the committed runtime head:

```sh
nix develop --command go -C portal test -mod=readonly ./internal/maintenance ./internal/userstate
```

Both packages passed (maintenance 1.856 s, userstate 0.010 s). All three reviewed
worktrees were clean; `git diff --check` passed for each packet range. Inspected
the supplied focused, race, negative-control and benchmark logs. No long checks
or deployment were started by this reviewer.

Remaining delivery checks are CI/application/composed-package results and the
authorized application deployment with native/naming/health continuity checks.
The microbenchmark establishes lower parsing/allocation cost, not a measured
whole-service CPU improvement. Multiple comparable live CPU/profile windows are
still needed. The single slot can thrash between distinct operations, and
records above 1 MiB remain on the full decoder; these are accepted performance
limits and do not weaken correctness. Review supplies no merge authorization.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-performance-guardrails/
