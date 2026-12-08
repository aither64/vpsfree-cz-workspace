# Final independent review

Request: continue portal CPU optimization and create developer instructions/checks
against performance regression. Review completed committed deliverables; quick
checks pass. No merge authorization for this batch. See plan.md, design.md and
state.md in this directory. Canonical workspace /home/aither/workspace/ai/vpsfree.cz.
All worktrees under worktrees/2026-12-08-portal-performance-guardrails/.

## Exact ranges and history

dev-workspace: afc4183f6528482ec51a87506ac492473e08cdbe..e75878269e58c8f006da393e5cac961cdec98bc9
e7587826 docs: require performance assessment for recurring portal work
f7d8ff46 maintenance: reuse strict wire validation for unchanged operations

workspace: a8c04378e50d23b210cd3fd4062231de4602976d..9627c7bf29386f7d66ecb5f0f034bdaa56c41ce2
9627c7bf2 inputs: select portal performance guardrails
69e31e68c tracking: plan portal performance and regression checks (routine coordination)

vpsfree-cz-configuration: d1f0f6ebca5e0171aa6e758f16e2a772c37462aa..16c687aae154dd5d4559cc99aebf988cfc580f8c
16c687aa inputs: set devWorkspace to e7587826

Runtime has two independently reviewable commits: maintenance parser reuse with
its correctness/performance tests, then contributor instructions/docs.
Workspace and configuration each have one mechanical runtime-pin update. No
superseded approach/fixup or repeated pin stream remains. No migrations, new
schemas, stored formats, public APIs or backend changes. No intermediate version
of this batch has been deployed or consumed by a supported release. Existing
schema1 owner routing and schema2 semantics are unchanged.

## Scope and invariants

One existing WireValidation helper retains at most1MiB of exact operation bytes.
Only the YAML duplicate/alias pass is reused; private reads and typed/semantic
validation remain fresh. Historical owner replies, startup/pointer reads and
nested bindings keep their strict decoders. No admission-result cache, decoded
object cache, custom JSON parser, polling/latency change or lifecycle mutation.
Preserve maintenance fences, IDs, profile checks and old source-owner routing.
Concurrent cold duplicate work is allowed. The local operator is trusted under
the runtime AGENTS; ordinary races/misconfiguration/data integrity remain in scope.

Owner: dev-workspace maintenance package; consumers include web admission,
workspace-host maintenance commands and native execution fences. Existing
userstate.WireValidation is internal and unchanged. Dependency pins select the
runtime through the workspace nested input and configuration devWorkspace role;
no extension/native Codex/codex-web revision change.

## Evidence and risk

High risk due to execution/maintenance fence. Apply general, architecture and
repetition, scope/proportionality and risk/compatibility lanes. No retained review
member in this threadless initiative. Installed package5brs7nmp... catalog default
delegated reviewer is gpt-6.1-sol/xhigh; use fresh standalone reviewer without
nested delegation. Review the complete series and final diffs independently.
Explicitly conclude history, migration, repeated-pin and documentation placement.

Quick maintenance/userstate suites pass; race-enabled suites pass.
New allocation gate:61 vs401 and1677 vs14280 allocations, at1/100 participants.
Negative control with Store.Load restored to the cold decoder fails both budgets
415/14513; source restored before final verification/commit.
Three diagnostic benchmarks: cold16.81–17.64ms/1.420MB/14279 allocations;
warm fresh-file4.53–4.62ms/0.412MB/1676 allocations.
Full logs quick-maintenance.log, negative-gate.log, race-benchmark.log.
Composition contract passes. Configuration Nixfmt/commit hooks pass (generated
changelog width warnings preserved under repository policy). Runtime/workspace
have no declared hook framework. Working trees clean after commits.
CI run48135686240 attempt1 in progress; full package/composed build after review.

## Documentation routing and deployment

Contributor cost/scaling/cache/check guidance -> developers/how-to ->
dev-workspace/docs/how-to/portal-performance.md, linked from AGENTS and README.
Commands and tests verified above; existing docs/cpu-benchmark.md remains the
owning opt-in experiment. Nearby source comment owns wire-certificate invariants.
No content moved, recovery/upgrade guidance preserved. Live evidence -> execution
record -> this initiative state/design/rollout; no private rollout facts added
to product docs. Writing skill applied by context-owning lead.

Application-only deployment planned using compatible profile switch after review,
CI/package build and fresh machine claim. Configuration system deployment is not
needed (host behavior unchanged). Native Codex and naming readiness/continuity
must be checked, then multiple CPU windows. Current baseline144.28% CPU with
wide variation; maintenance7.20% in20s perf. Do not equate microbench gain to total
CPU saving. Retain recovery profile and hold deployed machine until integration.

Return findings and explicit lane conclusions; optionally write review.md here.
Do not edit source or run long checks. Review directly; no nested agents.
