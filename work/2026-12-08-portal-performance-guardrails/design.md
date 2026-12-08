# Maintenance parsing and portal performance checks

Lead-owned bounded design. Fresh live evidence: 180-second process sample
144.28% CPU, five-second range 62.19–218.95%; 20-second perf capture attributes
7.20% to maintenance admission and 6.93% to its strict decoder. Reconciliation
and receipt verification remain other costs. No whole-service saving is assumed.

Reuse only successful duplicate/alias wire validation of the exact latest
maintenance operation bytes, using the existing userstate.WireValidation helper.
Keep one process-wide slot capped at 1 MiB; larger accepted operations still use
the full decoder. Identity and Load share this pure wire certificate. Every call
still opens and checks the private file, reads current bytes, strictly decodes
the requested JSON type and validates current profile, ID and semantic meaning.
Do not cache decoded state, permission, admission, historical-owner results or
missing-active-pointer scans. Different inputs replace the slot safely; concurrent
cold validation may repeat. Existing nested binding decoders remain strict.

No persisted format, protocol, schema, package policy or backend interface changes.
Old records keep owner routing and active-pointer rechecks. Rollback uses the
ordinary compatible package selection; this change produces no new state.
Reject a parser rewrite, decoded-object cache and retry cadence changes for this
bounded pass: they expand semantic risk without being needed for the measured cost.

Tests: use the real Store.Load path at small and larger participant counts. Gate
warm allocation counts relative to the unchanged cold strict decoder, with broad
headroom and no wall-clock threshold. A reverted optimization must fail the gate.
Test changed bytes, malformed/duplicate/unknown fields, changed profile, file
permissions, result mutation and concurrent reads; retain historical-owner and
missing-pointer coverage. Add a diagnostic warm/cold benchmark. Existing idle
retry work-count tests remain routine CI gates; no new benchmark framework.

Contributor guide belongs in docs/how-to/portal-performance.md, linked from
AGENTS.md and README. Require cost/scaling assessment for polling, native reads,
status handlers and retained-state decoding; deterministic work/allocation checks,
fresh authority and cache invalidation; opt-in timings and representative live
evidence for material changes. Link the existing controlled CPU experiment.

Quick checks: maintenance/userstate tests, targeted new allocation and invalidation
checks, benchmark comparison. Commit complete implementation and docs, publish,
then independent review (all four lanes: maintenance is an execution fence).
Longer: package checks/CI and composed package build after review. Deployment via
new workspace/config pins and fresh machine claim; ordinary application switch,
health/native/naming probes, multiple CPU windows and a compact perf comparison.
No new merge approval. Stop scope expansion once this measured optimization and
durable guardrails pass review and deployment checks.
