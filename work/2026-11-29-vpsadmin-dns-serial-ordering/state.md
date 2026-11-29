---
lifecycle: active
---

# DNS serial ordering proposal

Phase: proposal delivered for user review/takeover. All source packages and
architect design accepted for coverage; no implementation authorized.
Incident recovered by the user. No application changes, production repair,
deployment or integration authorized. Session remains open for user takeover.

## Phase checklist

- [x] Identity, scope, live roster and required guidance.
- [x] Fresh source investigation and acceptance.
- [x] Architect proposal and lead acceptance.
- [x] User takeover handoff.
- Implementation, application checks, final change review, deploy/usability:
  outside current scope. Routine proposal records do not trigger final review.

## Packages and evidence

| Deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| [API inventory](api-investigation.md) | implementer0 | Mutation paths, serial consumers, signing, history, multi-primary | Accepted |
| [Node investigation](node-investigation.md) | implementer1 | Ordering, persistence, retries/undo/recovery constraints | Accepted |
| [Verification plan](verification-plan.md) | implementer2 | Exact deterministic regression, recovery matrix, actual test homes | Accepted |
| [Proposal](design.md) | architect0 | Recommendation, alternatives, compatibility/recovery, implementation plan | Accepted |

Assignments and acceptance took place on 2026-11-29; exact timestamps were not
retained. Implementer3 is unassigned; no artificial fourth task was needed.
Architect and implementers retained saved models/efforts/access; delegated_4
and codex-lb settings were not changed. Members own disjoint session Markdown
files. No project worktree, feature branch or Git mutation window was assigned.

Acceptance used reports/files and targeted source samples: stale serial/save
behavior, rollback routing and no-op reload undo; real file-backed spec fixture
and signed transaction construction; API allocator, settings and two-primary
spec. No owner investigation or application checks were repeated by the lead.

## Current findings / decisions

- Serial is allocated at chain construction, but independent dependencies
  determine execution order. Stale serial commands still carry intended deltas.
- Forward DNS work and chain rollback use separate queues; shared pre-load
  exclusion is needed. Rollback must publish restored content with a new serial.
- Settings and topology changes also rewrite generated zone contents.
- API `DnsZone.serial` is distinct from observed BIND `DnsServerZone.serial` and
  metrics. API uint32 allocation currently lacks wrap handling.
- Multiple generated primaries are permitted and tested. Local counters cannot
  alone establish a shared serial/content history. Architect compares a bounded
  single-generated-writer fix with coordinated multi-primary publication. No
  topology restriction has been approved; production topology was not examined.
- Existing VM tests do not prove actual secondary transfer convergence. Future
  verification needs a real BIND secondary fixture and both content/SOA checks.

## Source, tracking and verification

Canonical bare source: `repos/vpsadmin.git`, freshly fetched fixed master
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601`. The sole change from incident source
`e1ec33c7090c4d1cb94c0955f945c41a62604e87` is a WebUI dependency update. No
registered feature branches; manifest repositories list stays empty.

Initial tracking committed as `d78b07002` after normal fetch/index/hook
inspection, staging only this session's plan/state/manifest. No workspace hook
framework was declared. Application tests, builds, CI and production queries
were intentionally not run. Future commands in verification-plan.md are plans,
not executed evidence. No claims, temporary services, guests or raw production
artifacts owned. Project documentation unchanged because this is a proposal.

Identity: `dev-session current` and both environment markers exactly match the
thread binding. Live `dev-session team list <slug> --as-is` verified saved
purposes/access. No other session material retained.

API acceptance notification was not delivered: steer raced turn completion,
then exact-ID retry reported prepared message/thread mismatch. Acceptance is
recorded here; no further package depends on waking that member. No settings or
tooling were changed for this nonblocking delivery failure.

## Recommendation and takeover

Read [design.md](design.md) first. Recommend execution-time RFC 1982 serial
selection, preserving signed incoming serials as candidates and applying stale
record deltas. Batch mutations under one shared forward/rollback DNS-operation
lock; keep canonical JSON/serial through deletion, use fresh serials and reload
on inverse changes, and reconcile committed JSON after process restart.
Literal incident outcome: 73 → requested 75 → requested 74 publishes 75 → 76
with both deletions retained.

This is the smallest end-to-end route conditional on one generated writer with
transfer-based secondaries. Existing multi-primary support is not withdrawn:
retaining independent generated primaries instead needs the documented shared
per-zone publication order. No production topology was inspected or asserted.

Future release gates: user topology choice; lifecycle snapshot ownership and
witness path continuity; exact startup reconciliation entry point; DNSSEC
transfer verification. API allocation needs atomic uint32 wrap. Power-loss/state
loss and legacy daemon downgrade require explicit reconciliation; automatic
power-loss durability is not promised. These are future implementation gates,
not missing proposal work or current incident repair.

Lead accepted complete proposal against A/B/C and requested dimensions. No
independent change review applies to routine investigation/design records.
Future implementation must perform final independent review after commits and
quick checks, before longer VM tests. Read [verification-plan.md](verification-plan.md)
for deterministic signed/file-backed 75-before-74, rollback/retry/restart/wrap,
and true-secondary convergence checks; none were executed here.

The user owns design acceptance and any further implementation direction.
No code, deployment or merge pending under this proposal-only scope. Keep the
session active/open for takeover; no lifecycle action requested.
Read [plan](plan.md) for original incident and scope.

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/)

## Handoff record validation

Session links checked locally and representative source paths inspected; proposal
coverage reconciled with accepted reports, no application behavior certified.
Final tracking checkpoint prepared solely for the explicitly requested takeover.
