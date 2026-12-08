# Portal performance and regression guardrails

Continue the prior deployed portal CPU improvements, and add durable developer
instructions and repeatable checks so future features preserve performance.
User retains authorization to trace aitherdev over root SSH, implement fixes and
deploy through the workspace/configuration workflow. Prior merge authorization
covered the completed batch only; new feature integration requires direction.

Scope: dev-workspace runtime, tests, developer documentation and instructions;
codex-web only if the measured owning hot path belongs there. Workspace and
vpsfree-cz-configuration select the final runtime for authorized deployment.
Use a new initiative/feature branch because the preceding one is integrated.
The current conversation created this threadless initiative; no retained roster.

First take fresh process CPU/profile evidence, then identify a bounded improvement
in recurring background reads/reconciliation. Preserve current admission,
permissions, cancellation, receipt identity, recovery and package-transition
semantics. Avoid fixed sleeps or stale authority caches as substitutes for work
reduction. Record a focused design before edits. Prefer deterministic operation,
allocation or scaling checks over flaky wall-clock limits in CI. Reuse existing
benchmark fixtures and test entry points; do not build a parallel benchmark
framework or add the long opt-in CPU experiment to ordinary CI.

Documentation readers are runtime/library contributors and reviewers. Place
performance invariants/check-selection guidance in owning repository docs with
short AGENTS/README routing links. Keep exact live measurements and deployment
receipts in session records. No UI/KB writing is planned.

Compatibility: preserve wire and persisted formats, backend-neutral interfaces,
old receipt/journal support, native Codex package and extension selection unless
measured evidence requires an explicit reviewed change. Application-only switch
should preserve live native conversations. Recovery remains forward-only with
retained profile generations. Review complete final histories after quick checks;
run appropriate longer checks, build, acquire a new machine claim, deploy, verify
health/native/naming and compare several CPU windows. Publish feature branches.

Chosen scope is bounded reuse of maintenance operation wire validation, plus
contributor guidance and deterministic allocation/correctness gates. Review
passed. Further scheduler/reconciliation work remains a separate measured
follow-up; do not broaden this batch while awaiting package/CI evidence.
The existing CI package target supplies the full source-suite result; do not
repeat that same long suite locally if the exact CI head passes. The local
composed build establishes the selected site package, with unchanged host/native
contracts. Deployment uses two180s process CPU windows, a20s99Hz perf capture,
and health/native/naming probes. Report variability and avoid attributing the
whole change in CPU to this one optimization.
