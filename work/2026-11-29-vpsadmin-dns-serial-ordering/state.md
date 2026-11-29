---
lifecycle: active
---

# DNS serial ordering proposal

Phase: revised D3 proposal delivered for user review/takeover.
No implementation authorized.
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

## Current recommendation and takeover

Read [design.md](design.md) D3 first. Required support is both many outstanding
same-zone chains and multiple generated primaries with common serial/content
revisions. The previous conditional single-writer/local-counter recommendation
is superseded. The user has not accepted any primary-count restriction.

Recommend construction-ordered per-zone DNS publication groups, reserved using
short DB preparation updates and a separate scheduler AND gate. Preserve normal
chain dependencies and admission; never hold the usual resource lock through
parent backups. Allocate effective serial once per group at execution, persist
identity/receipt and reuse the same serial/content on all target primaries and
retries. Release the next group only after every required mutation/reload is
acknowledged; partial/unknown fan-out blocks for explicit recovery. Parent undo
is a new ordered group and advancing common serial, not local inverse bumps.

Construction ordering has head-of-line DNS latency behind older slow parent
prerequisites; readiness-time claiming is the explicit alternative with more
runtime arbitration. Both preserve queued admission. At converged boundaries,
serial/content agree; transient fan-out lag is unavoidable without stronger
availability mechanisms and is not claimed atomic.

B2 establishes that existing depends_on must not be cross-linked across chains;
reverse traversal can follow foreign edges. It also identifies skipped result,
forward-only hook, cancellation-before-inverse, signed grouping and legacy
migration constraints. These bounded findings support the proposal, not an
implemented or tested protocol. D3 gives future proof gates and 2-primary plus
secondary verification. Old node-local expectations in verification-plan.md are
explicitly superseded by D3; retain that file for fixture/command evidence.

Lead accepted D3 complete coverage against user requirements and B2. No
independent review applies to routine proposal records. Future implementation
requires the normal quick checks, committed final review and longer verification.
User next chooses construction-order latency versus readiness-time arbitration,
then can authorize the bounded follow-through design/implementation. No code,
production mutation, deployment, merge or lifecycle action authorized.
Session remains active/open for takeover. Read [plan](plan.md) for incident scope.

## Handoff record validation

Session links checked locally and representative source paths inspected; proposal
coverage reconciled with accepted reports, no application behavior certified.
Final tracking checkpoint prepared solely for the explicitly requested takeover.

## User follow-up: queued-chain concurrency and history

User requires several queued chains to change the same shared DNS zone,
especially reverse zones; chain-lifetime resource locking is too disruptive.
This is a retained requirement, distinct from multiple generated primaries.
The local proposal uses only short node-operation exclusion, allowing many
chains outstanding and publishing late deltas with a fresh advancing serial.
Keeping the current serial unchanged for a stale candidate is insufficient.

| Follow-up deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| Prior-fix addendum in API inventory | implementer0 | Exact earlier commit and allocation-vs-application distinction | Accepted |
| Queue-concurrency clarification in design | architect0 | Many chains outstanding, no parent-chain admission lock, candidate/successor example | Accepted |

Live same-session roster rechecked; capacity confirmed by implementer0.
No application work, checks, deployment or production inspection requested.

## User clarification: retain synchronized generated primaries

User explicitly requires multiple generated primaries with synchronized serials,
as well as multiple queued chains. This resolves the previous topology choice;
the conditional single-writer local-counter route is not the selected solution.
A common serial/content publication order across primaries is required. Transient
fan-out lag must be distinguished from converged publication sync. No independent
node bumps may silently substitute for the common revision.

| Current deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| [B2 feasibility](multi-primary-feasibility.md) | implementer1 | Existing DNS-phase dependency/scheduler and authenticated common serial feasibility; minimum additions | Accepted |
| D3 design.md | architect0 | Decision-ready shared-order/common-serial recommendation; queued admission preserved; retry/undo/fan-out/signed legacy treatment | Accepted |

D2 and A2 accepted from reported diffs and earlier targeted history/source samples.
No further history investigation needed. B2 is narrow scheduler/authorization
feasibility for architect synthesis. Retain proposal-only scope; no production
read or test execution needed. Prior design is being revised, not implemented.

### D3 synthesis checkpoint

Architect recommends construction-ordered DNS publication groups with a
separate per-zone AND eligibility gate, preserving parent dependencies and
queued admission. At execution allocate one common effective serial and reuse
it across targets/retries. Do not cross-link existing depends_on across chains:
it is signed/single-edge and existing rollback traversal can cross ownership.
Construction order can delay later DNS behind an older slow parent prerequisite;
readiness-time claim is the costlier alternative if this latency is rejected.
Both need durable group identity, completion state and explicit failure/undo
handling; local independent counters are insufficient. B2 evidence and final
D3 doc are pending acceptance, not implementation authorization.

B2 accepted from file/report plus targeted reverse-eligibility and result-hook
source samples. No broad source reread/check execution. Architect has all needed
evidence; only final synthesis remains.

D3 complete proposal readback accepted by lead. B2 accepted; no further
investigation needed for proposal delivery. A2 history and D2 queued-chain
clarification remain accepted. Local-link and whitespace checks passed; all
application checks remain future work.
