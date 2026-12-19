# 2026-12-19-osctl-abused

## Goal

Deliver `osctl-abused` as a compatible replacement for `osctl-oomd`: retain
continuous memory protection and use the same Top stream for independent,
local network pressure protection. Report verified interruptions and show
effective network state without modifying administrative intent.

Requirements and verification baseline: the read-only design at
`5792804c06c166154831f925b83771f10ebf60c0:work/2026-12-18-vps-network-pressure/design.md`.
The architect owns this session's `design.md`, including the verified source
contracts and package release boundaries.

## Affected repositories

- `vpsadminos`: libosctl/Top, daemon and compatibility aliases, osctld and CLI,
  tests, metrics and recovery documentation.
- `vpsfree-cz-configuration`: Prague profile, policy exclusions, evidence
  gates and operations documentation. No production configuration activation.
- `vpsadmin`: node relay, supervisor, incident and status storage, HaveAPI,
  schema export and PHP views. Confirm any external localization dependency.
- `vpsadmin-go-client`, `vpsadmin-rust-client`,
  `vpsadmin-typescript-client`, `vpsadmin-webui`: compatible consumers and
  React views. Assess KB contract and capture impact; no KB publication.

## Approach

Use the separate snajpagent `codex-lb` full team. The architect verifies the
current contracts and records the design/verification brief before package
implementation. Five lanes own, respectively, Top/libosctl; the daemon and
site profile; osctld/routing; backend/relay; clients/WebUIs. Sequence shared
source, fixture and Git index changes; assess package evidence at exact heads.

## Decisions

- Preserve existing memory behavior and RTNL safeguards, supervise one Top
  child, and keep network collection bounded and asynchronous inside Top.
- Implement the pinned Prague gates without tenant exceptions. Historical
  averages validate screening, not five-second continuity or mitigation.
- Intervene only on one verified interface and path. Inbound auto-enforcement
  requires exclusive owned routes, upstream proof, relief for neighbors and
  no harmful failover. Uncertainty, ineffective action or conflicting health
  evidence inhibits actions and calls for operator escalation.
- Guard and journal per-interface effects separate from desired settings.
  Trials follow 60 seconds, 5, 15, 30 and 60 minutes. The sixth verified
  recurrence can become persistent only after five verified automatic
  restorations. Reset temporary episodes after 30 healthy connected minutes.
- Durable reporting produces one ordinary incident per verified interruption
  (no additional network action or penalty). Effective state is read-only
  to owners and explicitly unknown or stale when not verifiable.

## Compatibility and deployment

Use additive schema/status and mixed-version fallback. Sequence compatible
readers and the supervisor before the relay, then OS components in observation
mode. Keep enforcement separately gated per direction and disabled by default;
document independent relief/route prerequisites and rollback. Rollback drains
temporary holds and pending reports and preserves durable blocks and memory
protection; refuse unsafe downgrade. Do not merge any default branch, deploy,
intervene in live traffic, or publish KB changes.

## Documentation

Keep supported contracts with component docs, operational procedures with OS
and site docs, and bilingual owner status/help with the existing UI and KB
workflow. Keep exact revisions, check outcomes and rollout evidence here.

## Testing plan

Require committed changes and passing quick checks before independent final
review, then run isolated integration. Cover sampler continuity, gaps and
stalls; historical screening and explicit replay; false positives/ambiguity;
guarded actuation and fault recovery; IPv4/IPv6 forwarding, neighbor relief,
failover and no spillover; outage/replay/deduplication; authorization, desired
versus effective state, older versions, generated clients and bilingual views.
Use synthetic counters or bounded benign traffic only in isolated verification.
