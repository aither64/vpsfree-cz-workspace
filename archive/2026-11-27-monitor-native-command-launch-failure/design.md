# Native monitor launch and recovery brief

## Evidence and scope

The lead owns design/execution (verified roster absent). Session-owned probe
`c00e759a11de4d1aa8d7cd20495bf942` accepted a native utility at
18:26:57 UTC, then polled its own status rather than executing the printf source.
Its report explicitly attributed nonexecution to the bootstrap marker, which
said “This item starts no verification command.” It tried both `id` and
`operationId` on report; strict action decoding rejected both with an unhelpful
“Invalid monitor operation request.” No source command tool call occurred.
A first probe with an explicit “Run ... once” brief succeeded.

Fix the instruction/acknowledgement boundary in dev-workspace. Do not introduce
another process supervisor, command retry path, model policy or state schema.

## Intended behavior and ownership

- Native local-source launch explicitly assigns the initial execution of exact
  argv/cwd to the utility, once. A native turn receipt/running launch state is
  not command-start proof. The bootstrap marker describes bookkeeping only.
- The prompt provides exact status/report examples, distinguishes report from
  start retry, and forbids self-status polling as command observation.
- On observed cancellation before any source attempt, the utility reports
  terminal incomplete with no fabricated exit status, accounts for every tool
  cell/session, and finishes. Already-started or uncertain attempts are never
  repeated or killed by monitor cancellation. Existing observation authority
  remains as documented.
- Action validation supplies a bounded report/status field hint. Strict caller
  binding and rejection of report selectors remain unchanged.
- Native terminal observation records a terminated launch state as well as its
  existing termination receipt. It does not infer command completion.
- External-effects resolution continues to require exact lead, known receipts,
  idle native utility and immutable evidence. No timeout, process-name absence,
  or “did not run” prose clears a fence on its own.

## Compatibility and recovery

Keep operation schema 1, source, frozen envelope/policy and immutable events.
Do not rewrite retained bootstrap markers or launch envelopes. Recovery uses
existing cancel/status/resolve only, and never resubmits an accepted turn.
A newer helper's action hints also help retained utilities that make malformed
reports. Existing frozen prompts need evidence-led recovery, not replacement
utilities. No package switch or session lifecycle action is part of this work.
The added terminated state uses existing unconstrained launch-state storage;
legacy readers still use receipt/termination fields for recovery and capacity.

## Acceptance and checks

Quick checks: focused Go monitoroperation tests and MCP request tests through
the repository Nix shell; tagged native test compilation. Regressions cover
explicit local execution versus retained CI observation; accepted-but-unlaunched
cancellation/reporting; active-native and uncertain-receipt resolution refusal;
quiescent evidence resolution preserving outcome, source and receipt; unchanged
start retries without a second native send. Native fixture after independent
review exercises an accepted unlaunched turn and cancellation without source
side effects, plus normal execution/terminal delivery. Tests must retain no
livepatch references or access and use disposable native state.

Documentation: existing dev-sessions monitor section and monitor skill explain
state meanings, correct report shape, canceled-before-launch behavior and bounded
recovery. Review the full branch and migration inventory (no migration intended),
publish a feature branch, then request named repository/target merge approval.
