# 2026-11-29-vpsadmin-dns-serial-ordering

## Goal

Suggest a solution in vpsAdmin that prevents DNS zone serials from going backwards when asynchronous transaction chains reach DNS updates out of order.

User request and scope
- The user has already fixed the affected production zone. Treat the incident as recovered; no further production repair is requested.
- The user explicitly requested a new workspace session, Full team with four implementers (delegated_4), using the codex-lb provider. Preserve those settings for the lead and team.
- Investigate the relevant vpsAdmin code and present a concrete recommended solution, alternatives/tradeoffs, compatibility and recovery implications, and an implementation/verification plan. This is proposal/design work only. Do not implement application changes or deploy/merge anything. The user will take over this session after the proposal.
- The preceding incident investigation had no tracking; this new session and its issue description are now explicitly requested. Follow normal session tracking rules here.
- Read workspace AGENTS.md and routed procedures, repository AGENTS.md, and applicable skills. Verify the live same-session roster. Use the architect for design and delegate bounded investigation to the existing implementers where useful; having four implementers does not require inventing four independent tasks. Routine investigation/design/session records do not trigger automatic final change review.

Incident: 12.205.37.in-addr.arpa.
Observed read-only on 2026-11-29 before the user's manual repair: ns1.vpsfree.cz served SOA serial 74, while ns2.vpsfree.cz served 75. Direct authoritative dig queries and Prometheus vpsadmin_dns_server_zone_serial agreed.

Confirmed timeline on 2026-11-22 (CET, UTC+01:00):
1. The older chain 13062304 began deleting VPSes 4214, 12394 and 18667 around 15:08:48-15:09:20, then their backups on backuper2. Its backup transactions continued until 15:14:00.
2. The newer chain 13062313 deleted VPS 28672 and its backups. It reached DNS first.
3. At 15:12:43.956, chain 13062313 / transaction 74874258 executed `rndc reload 12.205.37.in-addr.arpa` on ns1. BIND loaded serial 75 at 15:12:43.981. ns2 transferred serial 75 successfully at 15:12:43.997 (74 transferred records).
4. At 15:14:02.201, older chain 13062304 / transaction 74873703 executed the same reload. BIND explicitly logged at 15:14:02.231: `zone 12.205.37.in-addr.arpa/IN: zone serial (74/75) has gone backwards`, then loaded serial 74.
5. ns2 retained serial 75, reporting the notify as up to date and subsequently logging `serial number (74) received from primary 37.205.9.232#53 < ours (75)`.
6. Both DNS chains completed normally. The mismatch persisted through BIND restarts on November 27. Prometheus DnsZoneSerialMismatch became pending at 15:18 CET and firing at 15:28 CET on November 22, and remained firing at investigation time.
7. A bounded comparison of all 256 PTR names on November 29 found exactly one difference, with no query errors: ns1 had no PTR for 37.205.12.130, while ns2 still returned podpora.imos3d.cz. ns1 had 69 PTRs, ns2 70, and vpsAdmin's exported PTR count was 69. These are pre-repair observations, not claims about current production state.

Evidence locations
On log.int.prg.vpsfree.cz, access as log-reader using the documented read-only SSH route:
- /var/log/remote/cz.vpsfree/containers/ns1/log
- /var/log/remote/cz.vpsfree/containers/ns2/log
- /var/log/remote/cz.vpsfree/nodes/prg/backuper2/log-20261123
- /var/log/remote/cz.vpsfree/nodes/brq/node5/log-20261123
- /var/log/remote/cz.vpsfree/nodes/prg/node24/log-20261123
Current-month files may rotate, so retain the incident dates when locating evidence. No raw log artifacts were saved by the preceding investigation.
Prometheus selector: vpsadmin_dns_server_zone_serial{dns_zone="12.205.37.in-addr.arpa."}; incident range 2026-11-22T14:10:00Z through 14:22:00Z. Read docs/agent-instructions/observability.md and the configuration repository's documented access guides before querying. Never expose credentials.

Code evidence and working diagnosis
The inspected vpsAdmin origin/master revision was e1ec33c7090c4d1cb94c0955f945c41a62604e87; inspect fresh source and history rather than treating that revision as a required base.
- api/models/transaction_chains/dns_zone/unset_reverse_record.rb allocates a serial with dns_zone.increment_serial while constructing the transaction chain, then includes it in DnsServerZone::DeleteRecords followed by DnsServer::Reload.
- api/models/transactions/dns_server_zone/delete_records.rb embeds the supplied serial in command parameters.
- libnodectld/lib/nodectld/utils/dns.rb passes that serial into DnsServerZone.new.
- libnodectld/lib/nodectld/dns_server_zone.rb uses the supplied @serial in preference to the saved JSON serial (`@serial ||= json['serial']`), then writes it into the generated SOA without a monotonicity check.
- docs/transactions.md explains cross-node dependencies and independent chain scheduling. An earlier-created long chain can reach the DNS queue after a later-created shorter chain.
The logs prove out-of-order serial application. The source is consistent with serial allocation at chain construction followed by unconditional use at execution. Assess all affected DNS mutation paths, not only PTR deletion.

Requested proposal
Recommend the smallest sound fix, grounded in current code. Explain how every applied content change gets a valid advancing SOA serial even when chains arrive out of order, retry, roll back, or survive daemon restart. Do not equate simply discarding stale-serial transactions with preserving their intended record changes. Consider DNS serial arithmetic/wraparound, API/database versus node serial ownership, pending signed transactions and mixed-version deployment where relevant. Compare plausible approaches without assuming a particular one must win. Include deterministic regression coverage for this exact two-chain ordering and for the supported recovery behavior. Write the design/proposal in this session's normal records and present the recommendation for the user to review, then stop before implementation.

## Affected repositories

vpsAdmin API and libnodectld. Configuration considered only for future rollout.

## Approach

Architect owns `design.md`. Implementer0 maps API mutation paths; implementer1
maps node state/recovery; implementer2 prepares compatibility/verification
evidence. Implementer3 retained unassigned. Lead accepts and hands over.

## Decisions

Proposal only; no application changes, builds/tests, production queries or
deployment/integration. Preserve delegated_4 and codex-lb settings.
Routine investigation/design records do not trigger final change review.

## Compatibility and deployment

Assess signed pending transactions without modifying signed bytes; old/new API
and daemon combinations; node JSON persistence/restore and software downgrade;
uint32 wrap in the database; API allocation versus observed BIND serial; DNSSEC;
and the multiple-generated-primary topology currently permitted by source.
No topology restriction or deployment is approved. The proposal must offer the
smallest single-writer path and a concrete path retaining independent primaries.

## Documentation

For user takeover and future implementers: session design.md and source
inventories, linked from state.md. Project docs deferred to implementation.

## Testing plan

Plan deterministic regression matrix using existing test homes; do not run
application checks. Validate proposal coverage, links and source revision.

## Proposal result and clarified requirements

The user requires many queued chains for shared zones and multiple generated
primaries with synchronized serial/content. Chain-lifetime resource admission
locking and independent local serial bumps are rejected. The user also asked
for exact implementation specifics, not only conceptual publication groups.

[Design](design.md) D4 is the authoritative concrete blueprint: three new shared
tables plus transaction group/member/typed ACK fields; one signed Publish command
per primary using the existing signer; contiguous API group helper; separate
pre-LIMIT head gate and short common-serial claim; batch disk receipt and served
confirmation; atomic ACK/head advancement; up-front inverse reservation, canceled
head rules and durable group-aware resume. No separate manifest/runtime signer.
Construction order is the selected first implementation proposal; head-of-line
DNS latency is explicit, and no usual lock spans parent backups. Both parent
chains can remain queued while their DNS tails serialize across all primaries.

[API/history](api-investigation.md), [node](node-investigation.md),
[B2](multi-primary-feasibility.md), [B3](implementation-feasibility.md) and
[fixture/check evidence](verification-plan.md) support D4. Earlier node-local
expectations in the check plan are superseded by D4's 2-primary + real-secondary
acceptance. The 2025 fix corrected allocation race, not application order.

Lead accepted concrete proposal coverage, not implementation or the scheduling
tradeoff on the user's behalf. D4 assigns exact application files, migrations,
recovery, capability/drain transition and verification packages. Ordinary code
and tests are future owner work after implementation authorization. No app edits,
tests/builds/production work occurred; session remains open for user takeover.

## Supervisor alternative under evaluation

User proposes serial-free transactions and RabbitMQ requests from nodectld to
supervisor for atomic allocation shared by all primaries. Architect D5 owns a
separate concrete feasibility/comparison assessment, supported by implementer0
A3's bounded RPC/DB source inspection. Preserve D4 unchanged for comparison;
no application implementation or test execution authorized.

## Supervisor alternative result

[Supervisor readiness grant assessment](supervisor-alternative.md) D5 delivered
and accepted for proposal coverage, with [RPC feasibility](supervisor-feasibility.md)
A3. Feasible and recommended when avoiding construction-order backup delay matters:
signed change identity/roster without serial, short atomic DB grant of L+1 once,
one active zone/parent publication until all member DB ACKs, receipt-bound replay,
new inverse grant and fail-stop/resume. Existing RPC transport is reusable;
nonblocking predispatch coordinator/repoll is necessary. Construction tails and
global reservation counter disappear; durable grants/ACKs/receipts remain.
D4 design.md stays unchanged as comparison. User has not selected implementation.
No application, test/build, production, deployment or lifecycle actions performed.

## Selected approach and planning request

User selected the supervisor readiness-time grant approach and requested an
implementation plan. [implementation-plan.md](implementation-plan.md) was prepared by architect0 and
accepted by lead, supported by a bounded fresh-source drift report.
Signed changes contain shared identity/roster/intent and no serial; supervisor
atomically persists one common grant, with all-target completion, receipts,
nonblocking preflight and failure/inverse recovery. D4 construction machinery is
superseded for selected work. Plan-only authority; implementation requires further
user direction. Session remains active/open.

## Implementation plan delivered

[Selected design](design.md) and [implementation plan](implementation-plan.md)
are complete and accepted for requested coverage at baseline8df386afd. Former
D4 is retained as [construction-order comparison](design-construction-order.md).
Execution packages: A implementer0 schema/API/supervisor and shared fixture;
B implementer1 node coordinator/Publish/recovery; C implementer2 real 2-primary
+ secondary acceptance; D implementer1 durable docs after B. Dependencies, files,
acceptance, conflict windows, quick→review→long-check order and prepared rollout/
recovery are in the plan. No implementation package is released. User requested
planning only; next user direction determines whether application work starts.
