# osctl-abused for vpsAdminOS and vpsAdmin

Implementation design · 19 December 2026

**Turn osctl-oomd into osctl-abused. Run one continuous `osctl ct top`
process per daemon and share its measurements between independent memory and
network policies.** Retain the current OOM safeguards. Network protection
should restore service to other VPSes when one interface is receiving or
sending enough traffic to degrade the node.

| Observed condition | Response |
| --- | --- |
| Large transfer, healthy node | Continue measuring. |
| Node-wide loss, unclear attribution or an exempt leader | Alert operators. Keep every interface up. |
| One outbound source, sustained uplink distress | Isolate its affected interface locally. |
| One likely inbound target, proven safe route withdrawal | Withdraw its exclusive routes, isolate the interface and measure relief. |
| One likely inbound target, unknown upstream behavior | Request upstream mitigation. Keep collecting evidence. |
| Intervention brings no relief | Restore promptly when safe, suppress further attempts and escalate. |
| Relief followed by renewed overload | Try up to five restorations. On the next verified recurrence, leave that interface disabled until an authorized operator clears it. |

Show the effective state and reason on the VPS and send the owner a normal
incident report for every actual interruption. Local decisions and recovery
must survive a control-plane outage. Never infer intent from traffic direction.
A disconnected VPS always goes quiet. Assess the intervention by measuring
recovery of **other** workloads.

## 1. What the Prague incident tells us

Mon2 samples from node24.prg on 18 December, in CET. Rates below are differences
of adjacent host counters over the same 30 seconds. The share is the largest
host veth TX rate divided by the combined TX rate of all `veth*` devices, in
packets. This measures delivery towards guests after shaping. It is a proxy for
attribution, with no visibility into the destinations of discarded packets.

| Interval ending | teng1 RX drops/s | Largest recipient | Into VPS, packets/s | Share | Out of that VPS, packets/s |
| --- | ---: | --- | ---: | ---: | ---: |
| 10:59:43 | 566 | 2923 | 25,952 | 41.7% | 4,812 |
| 11:04:43 | 980,805 | 28664 | 123,001 | 96.9% | 286 |
| 12:08:43 | 427,773 | 28664 | 118,520 | 92.8% | 137 |
| 12:11:43 | 444,850 | 28664 | 122,613 | 95.2% | 162 |

Across 2,158 available intervals from midnight to 18:00, 26 had at least
10,000 RX drops/s on teng1. VPS 28664 led guest delivery in all 26. In 25 it
exceeded 50,000 packets/s, with a share of at least 73.4%. In the last partial
interval of the morning burst it received 39,717 packets/s. There were no
other intervals above 50,000 packets/s for this VPS in that sample. The four
groups of elevated drops include a brief lull around 11:06 and another around
12:10. Treat these as measurements of one day on one node.

Mon1 missed 13 of 30 node24 host probes between 11:01 and 11:08:30.
Other Prague hypervisors answered all 30 each. Both mon2 and api1 were on
node24 according to inventory. During the second incident nodectld logged lost
RabbitMQ connectivity, discarded messages and timed-out RPCs. The detector,
its clock and the release mechanism must work locally.

**What we can infer.** The 1 Gbit/s receive shaper explains the plateau near
123,000 packets/s with roughly 1,066 bytes per delivered packet.
At 11:04:43, teng1 received 162,757 packets/s while 28664 received about
1.049 Gbit/s. The next guest received only 917 packets/s. A high-rate
inbound stream to 28664 is the strongest candidate. A 10 Gbit/s wire-rate
estimate depends on the sizes and accounting of packets we did not see.
Linux can combine missed packets with software drops. Do not sum those counters
blindly or divide a guest's delivered traffic by host drops to claim a loss
percentage. The data cannot establish intent, distinguish all drop causes, or
prove that disconnecting 28664 would have stopped the traffic.

## 2. Component boundary and migration

One service can share container identity, supervision, action serialization,
observability and reporting. Separate policies keep a flood from changing
memory scores and prevent a stalled network read from delaying a restart.
A second daemon would duplicate inventory and compete for the same runs.
Use the requested name `osctl-abused` for the service and neutral language
about pressure and protection in reports.

| Component | Responsibility |
| --- | --- |
| `libosctl` and `osctl ct top` | Read counters once, join link and container identities, validate windows, publish one JSON stream. |
| `osctl-abused` | Own that Top child, evaluate both policies, coordinate conflicting actions, check relief and decide whether to escalate. |
| `osctld` and `osctl` | Own guarded disconnection, timers, durable disablement, recovery, recurrence journal, status and operator controls. |
| Site configuration | Select uplinks, routing profiles, exclusions and thresholds. Enable enforcement separately by direction. |
| `nodectld`, vpsAdmin supervisor and API | Validate placement, store event receipts and current state, deliver localized incidents and expose status. |
| PHP and React WebUIs | Show effective VPS and interface status, reason and restoration information to authorized viewers. |

Rename the executable, package, service, Nix options and documentation
together. Provide old names and an option migration for existing memory-only
deployments, reject conflicting settings and prevent two active units through
a single service definition and process lock. Preserve memory defaults,
commands, configured intervals, RTNL watchdog, qualified time, run guards,
monitor events, dashboards, metrics and incident rules. Old nodes can remain
on OOMd. On incompatible Top or osctld, inhibit network actions, diagnose
and retain memory protection with the supported memory-only profile. Reap
the old child before replacing it. No overlap, including on upgrade.

Serialize mutations per container and recheck identity after any wait.
An OOM restart invalidates pending network samples. A durable disablement
follows the same logical interface across a new run as described in §5.
A blocked network queue, report path or routing operation must leave memory
evaluation and unrelated actions available.

## 3. Decide whether disconnecting can help

**Outbound source.** VPS TX enters the host through the host veth RX path.
Stopping that interface cuts the source before the uplink. It also disconnects
inbound service on that interface, so identify the smallest implicated interface.
Ignore local guest-to-guest transfers when diagnosing a physical uplink.

**Inbound target.** Traffic has already crossed the physical NIC before the VPS
receive shaper. Dropping it at the veth can waste just as much uplink capacity.
On node24 the routed veth owns routes and BIRD learns selected kernel routes
and exports them to BGP peers. Temporarily withdrawing the affected routes
can stop delivery to the node *if* upstream routers stop using that path.

For each routing profile, qualify that behavior with an isolated upstream peer,
including IPv4 and IPv6, delegated prefixes, both uplinks, covering routes,
multipath, stale routes and failover. Observe upstream forwarding as well as
local FIB and BIRD state. Ensure withdrawal cannot redirect the load to another
VPS node, cause a routing loop, expose a less specific tenant route or remove
a shared prefix. Measure withdrawal and restoration times. Treat OSPF and
static routing as separate profiles. A successfully lowered link is insufficient
proof of withdrawal.

Enable automatic inbound holds only for validated, exclusively owned routed
prefixes with healthy routing sessions. Otherwise produce an operator alert
with the candidate and request upstream flow confirmation and filtering.
Where withdrawal cannot help, the appropriate actuator is an upstream
destination filter, provider mitigation or a separately authorized,
time-limited blackhole for a verified destination. No router writes in v1.
Do not infer a target IP from the largest interface alone.

## 4. Continuous observation and attribution

### Extend Top once for all consumers

Top already discovers veth mappings, follows interface events, checks source
identity and computes per-container RX/TX bytes and packets from the guest's
perspective. Its JSON rows combine the interfaces of each container.
`node_totals` aggregates devices and the synthetic `[host]` row is a residual.
Neither identifies pressure on a particular physical uplink.

Use one long-lived `osctl -j ct top --rate 5 --no-zfs --no-iostat --no-processes`
child with a new opt-in network detail option for the configured uplinks.
This is the existing five-second OOM interval. Both detectors consume the
same clocked stream. Keep memory-only mode with `--no-netif`. If faster
sampling is selected, process every linked frame, recompute time-based
windows and verify the OOM gates, 90 s restart and 600 s stop budgets
against the original. Validate configuration against maximum detection
latency. Do not silently change a site's OOM interval or skip sequence IDs.

Today `CtTop` requests `--no-netif`, the controller rejects network-enabled
frames and Top's bounded JSON inventory requires both network and ZFS off.
Change all three together. Extend the verified `OsCtl::Lib::NetifStats`
reader and add a versioned network section in the selected Top profile.
Keep default schema 2 output, aggregate fields and old consumers intact.
Accept only the negotiated collector combination. Keep the existing core
frame validity checks and give network measurements their own validity.

| Scope | New detail | Why |
| --- | --- | --- |
| Configured physical uplinks | Per-link name, ifindex, carrier, RX/TX packets and bytes, RX dropped, RX missed errors, TX dropped and errors | Open the node pressure gate on the affected path. Keep driver counters distinct. |
| Each running container | Per-interface name, host veth and ifindex, link generation, type, effective state, per-direction packets and bytes, optional link drop counters | Rank by existing guest totals and narrow to one verified interface. Keep physical and virtual drop counters separate. |
| Each measurement window | Reuse epoch, sequence, monotonic windows and run identity. Include explicit coverage, source identity and validity per link. | Suppress decisions on gaps, changed links, resets and unsupported readings. |

Read each link once per sweep through the same verified cache. Preserve
existing aggregate values when an optional drop counter is unsupported.
Represent unavailable fields as unknown. Keep driver and qdisc statistics
separate. Reversing host veth byte and packet directions gives the guest
perspective. Label a host veth TX drop as a failed delivery towards the guest
and retain its host origin. The current `netif_list` needs additional
identity fields from osctld. Revalidate them under lock before every action.

### Keep the shared stream responsive

- Retain the bounded JSON container inventory and its 250 ms wait. Inside
  Top, isolate link discovery, event reconciliation, counter reads and any
  slow RPC behind a single outstanding network job with its own client.
  Snapshot inputs, perform I/O outside publication locks and publish completed
  results atomically. Do not wait for a blocked job or build a backlog.
  Bound bytes, join cost and parsing, including the existing 16 MiB reader
  limit. If the optional section cannot fit, emit core data with an explicit
  network failure. Check startup, refresh and event paths for blocking work.
- Tag each result with the Top epoch, sequence, inventory generation, link
  identities and actual monotonic start and end. Use each complete window
  once. A late result, incomplete inventory, changed run, missing required
  field or invalid delta breaks network continuity. Discard stale results,
  rebaseline and diagnose. Never replay a previous value as current or
  turn a missing counter into zero. Publish valid memory data on time.
- In abused, validate and distribute frames to independently bounded consumers.
  Memory keeps its adjacency, freshness and partial-sample rules. Loss of
  the common stream invalidates both histories for decision purposes until
  fresh data arrives. Preserve outstanding recovery obligations. No second
  Top instance, independent polling loop for counters or Prometheus dependency.
  Use osctld for guard checks and mutation outcomes. Existing RTNL watchdog
  and routing health remain independent safety checks.

### Prague policy and attribution

Package the following values as a configurable Prague profile with the
actual node24 uplinks including `teng1`. Observe each physical path once.
Never add bond and slave, VLAN and parent or IFB and veth. Preserve separate
RX dropped, RX missed and TX dropped counters and qualify driver semantics.
Use deltas divided by their actual elapsed time. Discard resets, gaps
over 1.5 intervals, discontinuous baselines, carrier changes, routing faults
and intervals dominated by physical errors. Apply a freshness deadline again
under the action lock.

| Decision | Starting rule |
| --- | --- |
| Node pressure | On one uplink, RX dropped or RX missed ≥10,000/s, or TX dropped ≥10,000/s. For TX without drops require ≥95% utilization, persistent backlog and measured path degradation. Per-VPS shaping drops alone cannot open this gate. |
| Candidate | In the corresponding direction, ≥50,000 packets/s or ≥800 Mbit/s, ≥60% of the total in that same unit and ≥3 times the runner-up. One interface must account for the dominance. |
| Severe inbound case | RX drops ≥100,000/s, leader ≥80,000 delivered packets/s, ≥80% of all guest inbound packets and ≥3 times the runner-up. Require the complete, unambiguous path and routing checks below. No separate probe, optional driver counter or historical baseline is required for this case. |
| Other cases | Require observed path degradation independent of guest volume and a jump to ≥4 times the larger of the last five healthy minutes' median and a floor of 1,000 packets/s or 10 Mbit/s. Require 60 seconds of healthy history. Freeze the baseline during pressure, isolation and recovery. |
| Admission | Same path, direction, run, link, qualifying rule and unit for ≥10 continuous seconds and at least two fresh deltas. At five seconds this takes two adjacent intervals. |
| Clear | For ≥15 continuous seconds the affected path has <1,000 drops/s, no queue pressure and healthy co-tenant or independent path indicators where available. Any contradictory health evidence blocks a claim of relief. |

Carry queue and path health observations used by the detector in the same
Top section with explicit coverage, timestamps and supported counter types.
Keep administrative and routing guard checks in the action path. Use host
veth TX for inbound and RX for outbound. Rank VPSes first and
then verify the interface. Include exempt and unassigned traffic in the
denominator. Suppress conflicting leaders, incomplete coverage, split traffic,
local transfers and ambiguous path mappings. Never promote a runner-up if the
leader is exempt. Compare delivered rates with delivered rates. The physical
drop count is a node distress signal and has no per-guest denominator.

For a validated exclusive ingress path, the severe rule can use the complete
host veth TX population, as in §1. Check that the selected link can receive
that external traffic and exclude competing paths or local traffic. Where
multiple paths or local sources make the relation ambiguous, corroborate with
per-uplink to veth forwarding counters before shaping. Require the reverse
path evidence for outbound sources to exclude same-host traffic and ACKs.
Export such counters through the same Top section, keyed by interface
generations. Count unknown traffic, verify offload coverage and reject stale,
reset or bypassed mappings. Keep any host counter table bounded and free
of filtering verdicts. Do not capture payloads. Treat contradictory evidence
as a veto even in the severe case.

This configuration selects 28664 in all three severe samples and rejects
the earlier 2923 burst. It has no VPS-specific exception. The 30-second
averages cannot prove continuity at five seconds, exclusive path ownership,
or the effect of withdrawal. Make those assumptions explicit in a simulated
replay and verify actual forwarding in an isolated routed test before
enabling disconnections. A healthy busy node, traffic with no clear leader,
or sustained loss without enough attributable delivery gets no automatic
disconnection. Escalate unresolved pressure to operators.

## 5. Temporarily disconnect and recover

Keep administrative intent and runtime protection separate. Today
`netif_set` saves configuration, the veth implementation can log and continue
after a failed link operation, and vpsAdmin's `Vps::EnableNetwork` updates
every interface and the VPS setting. A delayed inverse of any of these can
undo an administrator's later decision.

Add privileged local `netif_hold`, `netif_hold_status`, `netif_release`
and an explicit audited clear operation for persistent protection. Identify
the exact logical interface, ownership epoch, current generation and action
on every operation. Effective enablement requires administrative enablement
at the VPS level where applicable and the link level, no protection and verified
application. Expose configured state, protection, observed state, reason,
attempt count and deadline separately. Preserve addresses, routes, firewall
and shaper configuration. Never run a shell command against a sampled name.

### State transitions

1. **Observe and qualify.** Reserve one intervention at a time per node.
   A durable, verified and journaled block no longer occupies the trial slot.
   Include critical infrastructure, routing, management, storage, monitoring
   and explicitly protected VPSes in operator-defined exclusions. Require
   an eligible, running, administratively enabled routed veth. If scope is
   ambiguous, including several active interfaces contributing together,
   alert and leave them alone. Never walk down a list of tenants.
2. **Apply.** Under the container manipulation lock and host-link registry,
   revalidate the evidence deadline, pool, container, init PID and start ticks,
   boot ID, interface identity, veth name and ifindex, link generation, route
   ownership, configuration generation and absence of taint or conflicting
   maintenance. Refuse a stale action after any wait. Record a unique action ID
   and intent before effects. Withdraw only the routes owned by this interface
   and lower its host veth. Verify link and route state, including any routes
   removed automatically by the kernel. Return an explicit verified outcome.
3. **Check the result.** Measure node pressure and check available peer
   health while the interface is down. Check BIRD export state for inbound actions.
   Use the measured convergence allowance for that profile, initially at most
   20 seconds. If the route is still advertised or traffic has clearly failed
   to fall after convergence, mark the action ineffective, alert and restore
   promptly when safe. Suppress automatic retries for this incident. Leave
   the other VPSes connected.
4. **Restore automatically.** Start the timer at verified application. Once
   due, if the last 15 seconds were healthy, remove just this hold and
   reconcile the current desired link and routes. Allow up to 60 additional
   seconds for uncertain relief, then release and alert. Never renew a timer
   indefinitely. Administrative disablement always wins. Verify the link,
   shapers, routes and routing convergence. A failed operation calls for
   repair and an operator alert. Never count an RPC, timer or failed enable
   as a successful trial.
5. **Observe after each successful restore.** After reconvergence, require
   fresh qualifying evidence from the same logical interface and direction.
   Preserve the pre-incident baseline. Quiet time while isolated cannot be
   counted as healthy connected time. Any repeated qualifying overload before
   the healthy reset advances the schedule.
6. **After five successful trials.** On the next qualifying recurrence,
   isolate again, verify relief as in step 3 and atomically convert the
   provisional hold to a persistent disabled state. Bound the provisional
   hold to 60 seconds with no extension. Cancel its expiry only
   after durable commit. If verification or commit fails, keep the bounded
   recovery path and escalate. A committed block has no automatic retry,
   timeout or health-based reset. Notify the owner and page an operator.

| Interruption in one episode | Time before automatic restore | Successful restores so far at entry |
| --- | ---: | ---: |
| First | 60 s | 0 |
| Second | 5 min | 1 |
| Third | 15 min | 2 |
| Fourth | 30 min | 3 |
| Fifth | 60 min | 4 |
| Sixth, following recurrence after trial five | Disabled pending operator clearance | 5 |

The later delays and reset window are proposed configurable defaults.
Count only verified automatic restorations following effective interventions.
If a command outcome is unknown, reconcile it by action ID before advancing
the episode. Persist trial history by stable interface, ownership generation
and direction across daemon restarts. A new boot or run requires fresh live
identity checks. Unverifiable continuity stops new automatic actions and
requires operator reconciliation.

Reset a temporary episode after **30 continuous healthy minutes connected**
with valid observations. Missing data, time disconnected, and a quiet period
of 90 seconds cannot reset the count. Bound collateral disruption by admitting
one candidate per incident, suppressing further actions after ineffective
relief, and requiring at least 30 healthy seconds before selecting a different
VPS. Never cycle through tenants during one unresolved overload. Alert on
recurrence and page by the third interruption. Keep alarms active until the
problem or the durable block has been addressed.

**Illustration using the 18 December timings.** If the first hold succeeded at 12:05:15,
the first trial restoration would be due at 12:06:15. If routing converged,
the same traffic returned and all conditions held for another ten seconds,
the next hold would last five minutes. The real 12:10 lull lasted about
90 seconds. Loss reappeared around 12:11. A short quiet interval should
not erase the episode. No disconnection was performed, so neither the
counterfactual traffic pattern nor the success of the intervention is known.

### Failure semantics and operator control

- Reuse the OOMd expected-run check and host-link ownership protections.
  Scope temporary holds to a boot, run and interface generation. A fresh
  request ID cannot supersede a live hold. A repeated ID with identical facts returns
  status without extending time. Bound the expiry in osctld to the
  selected level plus the recovery allowance, even if the detector stops
  responding. On detector failure osctld releases at the nominal deadline
  unless a previously authorized bounded extension is in effect. Mismatched
  facts fail. After a lost reply, query status by ID. Never issue a second
  disable or blind enable.
- Keep a versioned, root-only local journal on persistent node storage.
  Atomically commit intent, deadlines, observations, outcome and pending
  notification facts. Reserve completion space before acting. Reconcile
  interrupted application or release from live state. On partial failure
  reverse only proved, owned changes. Quarantine ambiguous state for
  operator reconciliation and send an urgent alert.
- Enforce expiry in osctld, independently of the sampler, nodectld, RPC and
  logging. Use boot-relative deadlines and store the boot ID. Supervise the
  expiry worker, check overdue holds on startup and alarm on missed deadlines.
  A crashed or wedged osctld can delay recovery. Test supervised restart and
  document explicit release by hold ID. On reboot retire old runtime
  handles and rebuild from current desired state plus any durable block.
  Never replay an old enable. Preserve all pending report facts.
- Persist a block against the stable owned interface in state that osctld
  consults **before** creating an enabled link or exporting routes, even
  after a VPS restart, node reboot or service rollback. Carry the block and
  episode history atomically on migration or refuse migration until a safe
  transfer is possible. Block conflicting placement changes during a trial.
  Never apply an old block to a reused ID, replacement interface or new
  owner. Reconcile ownership changes explicitly and retain audit history.
- Route all live changes through effective state, including route/IP updates,
  callbacks, administrative disable and restore. Authorize and log operator
  clear with the exact current block ID, reason and expected generation.
  Reconcile the current configuration and verify the outcome before marking
  the incident resolved. An ordinary enable or service restart cannot clear
  protection. An operator can inhibit new actions, exempt an interface or
  release a temporary hold. Disabling detection drains temporary holds safely
  and retains persistent blocks. Ambiguous changes require reconciliation.
- If the observation queue fills or inventory stalls, reject new decisions.
  The expiry and report paths have independent capacity. Never fall back
  to an unrestricted persistent interface change on an older daemon.

## 6. Owner reports through vpsAdmin

**One ordinary incident per verified disconnection.** One incident across all
RPC retries, with a new report only when the owner actually loses service
again. The intervention budget also bounds mail volume. Record recovery,
manual release, failure and supersession in the action history. Observation
mode and rejected candidates produce operator evidence only. A partial
action that demonstrably interrupted service must be reported as such, with
unknown state clearly identified.

The current OOMd path runs from `osctl monitor` through `CtMonitor`,
RabbitMQ `vps_events`, supervisor `Node::VpsEvents` and
`IncidentEscalation.ingest!`. Retain the report, localization and mail
machinery. Extend delivery because a monitor event can be missed, and the
existing OOMd key has integer-second granularity.

1. osctld records a versioned action event with the hold in the local journal.
   Broadcast `netif_hold` as a wake-up. Provide list-pending and
   acknowledge-by-ID operations for a dedicated local consumer. On startup,
   reconnection and periodically, nodectld drains pending records even if
   the wake-up never arrived. Use bounded batches, backoff and jitter in a
   separate worker. When vpsAdmin integration is disabled, use an explicitly
   configured local audit sink. Never wait for the broker to restore a link.
2. Keep the generic event free of account and database identifiers. Include
   event UUID, action UUID, phase, sequence, pool, container and interface,
   run and link generations, direction, UTC occurrence time, duration,
   scheduled trial time, observed rates, pressure reason, policy revision and
   verified outcome. Bound field lengths and numeric ranges. Exclude packet
   contents, peer addresses, other VPS identities and free-form commands.
   Persist immutable facts for retries.
3. nodectld attaches the managed VPS/interface mapping and its ownership or
   placement generation from a pre-synchronized local inventory. Use a
   dedicated allowlisted, node-bound write RPC such as
   `record_network_pressure_event`. Follow the existing
   `create_incident_report` request-token and reply pattern. The generic
   report RPC accepts caller text and actions, so it cannot attest an
   automated hold. No raw database writes from the node. Old supervisors
   must reject unsupported writes. Retain pending records and alert.
4. The supervisor derives the source node from the authenticated channel.
   Under the existing VPS serialization, validate node, pool, VPS, interface,
   placement and ownership at event time and current ownership epoch. Never
   rely on a numeric container ID alone. Reject invented action kinds,
   future timestamps outside allowed skew, malformed fields and conflicting
   replays. A migrated, transferred or ambiguous delayed event goes to
   restricted operator audit with a durable disposition, never to the wrong
   owner. Do not silently drop it on a current-node lookup miss.
5. Store a durable event receipt with a unique node/event key and immutable
   payload digest, linked to the action and optional incident ID. Identical
   retries return that disposition. A different payload under the same ID
   is an error. Serialize out-of-order transitions by action ID and sequence
   so a delayed hold cannot resurrect a closed action. Extend the
   serialized creation step used by `ingest!` so the receipt and incident commit together.
   A source-key match alone does not verify that the facts match.
   Use a unique 64-character SHA-256 source key over a canonical tuple of namespace, authenticated
   node, VPS and action UUID. Commit before acknowledging the node. Retry
   post-commit notification processing separately. A receiver crash between
   commit and reply must yield the existing report on retry.
6. Reuse `IncidentEscalation.ingest!` and the normal source mail recovery
   with `source_kind=node_vps_event`, `codename=network_pressure`,
   `source_action=hold_rx` or `hold_tx`, and **`vps_action=none`**.
   Add a bounded server-side message builder alongside `oomd_event_message`.
   Use the owner's language, English fallback, normal preferences and
   existing incident list and mail chain. Never invoke the existing
   `disable_network` action here. It would start another, permanent,
   whole-VPS transaction. Keep these reports out of memory and abuse
   penalties. The current site OOMd selector excludes them. Check for
   permissive catch-all policies before activation and exclude this source
   from automatic stops.

Owners should learn which interface was affected, when and for how long,
the observed traffic direction and approximate rate, why other workloads
needed protection, when restoration will be tried and how to get help.
Describe incoming traffic as traffic **towards** the VPS. Outbound volume
also does not establish intent. A delayed notice must describe a historical
action and distinguish scheduled from verified recovery. Keep per-action
outcomes in the audit history. If an attempted restore fails, issue a separate
deduplicated service-impact notification and page an operator.

Notify on each verified disconnection, including the sixth. Resolve the
sixth outcome before composing its report so that a permanent intervention
has explicit operator-recovery instructions and no retry time. The provisional
hold and committed block share an action UUID and produce one incident.
Keep event receipts longer than the replay horizon, retain unique incident
keys after pruning and preserve pending events across restarts. If storage
is exhausted, stop admitting actions and alert without obstructing recovery.

### Current state on the VPS

A historical incident cannot answer whether networking works now. Maintain
a separate, durable latest-state projection per managed interface. Send
verified changes immediately, reconcile on node startup, reconnection and
inventory refresh, and include periodic authoritative snapshots even for
enabled interfaces. Use the same authenticated and ownership-bound relay.
Include a monotonic state revision within a placement generation across
actions. An old action or delayed snapshot must never overwrite a later
release. Handle epoch changes with a full reconciliation. On stale reports
or an unreachable node, show last confirmed state and time with a stale
warning. A deadline alone can never imply a successful restore.

| Surface | Additive, read-only contract |
| --- | --- |
| HaveAPI VPS detail | Effective network status `enabled`, `disabled`, `partial` or `unknown`, primary reason and last confirmation time. Mixed verified states are partial. Unknown coverage must remain explicit. |
| HaveAPI network interface list and detail | Effective state, reason code, temporary or persistent protection, direction, since, successful trial count, nullable next trial time, last confirmed time and freshness. Include an authorized incident reference when available. |
| Owner view | Show status and localized reason in the VPS summary and network view, with per-interface details, next attempt or need for operator help. Keep management-only evidence private. |
| Administrative view | Show desired and effective state together, who can release a block and whether recovery was verified. Require a privileged, audited action for clearance. |

Keep `VPS.enable_network` and `NetworkInterface.enable` as desired settings.
Distinguish administrative disablement, inbound flood protection, outbound
flood protection, failed recovery and unknown runtime state. A stopped VPS
does not have a verified live link. Retain any configured restriction and
durable block visibly. When several reasons apply, show all relevant
restrictions so clearing one never promises connectivity. Bound and localize
reason codes server-side or in the client. Never show another tenant's
identity, accusations or raw logs. Limit data to the authorized current
owner and administrators. Prevent leaks through exports, list filters,
incident links, reassignment, old sessions and caches.

Extend the existing PHP VPS detail and network rows, and the React VPS
overview, network summary, desktop rows and mobile cards. Reuse normal
status, confirmation, permission and error patterns in both languages.
Keep the configured toggle tied to administrative intent. Old servers
without these fields must be detected and labeled as configuration only.
Use a guarded operator CLI for recovery even when the API is offline.
Any remote clearance must use the existing privileged transaction workflow,
guard the exact block and reject stale retries. No owner self-clear.

Add compatible migrations for receipts and status, export the HaveAPI schema,
review the diff and synchronize affected Go, Rust and TypeScript clients.
Coordinate the published TypeScript SDK prerequisite before WebUI integration.
Check both plugin modes, capability fallback and mixed node versions. Update
operational guidance, Czech and English localizations, relevant WebUI and
KB material and screenshots following each repository's procedures. Production
publication needs its own approval.

## 7. Rollout and acceptance

1. **Measure.** Add a disabled-by-default network detector with separate observe
   and enforce options for each direction. Start with passive counters and
   bounded local decision logs. Export per-uplink pressure, evidence age,
   candidate and suppression counts by reason, current holds, recovery
   times, unsuccessful relief, pending reports and oldest pending age.
   Keep IPs and unbounded action IDs out of metric labels. Compare with
   unaffected nodes, high-volume backups, migrations, legitimate bulk
   transfers and link faults. Record collection cost and missed samples.
2. **Prove the actuator.** In an isolated routed topology with two guests
   and an upstream router, verify unaffected guest health before, during
   and after each hold. Exercise source and destination separately, with
   a 1 Gbit/s equivalent shaper at scaled test rates. Confirm actual peer
   forwarding changes, IPv4/IPv6 withdrawal and restoration, no spillover
   to another node, and unchanged tenant data and desired configuration.
   Reject inbound enforcement for any profile that fails. Measure convergence
   before choosing timers and route-flap budgets.
3. **Prove recovery and reporting.** Prepare additive schema, supervisor,
   API and compatible readers first, then nodectld, osctld, Top and the
   renamed service in observation mode. Verify the capability handshake,
   migrated settings, status reconciliation, reporting and policy exclusions
   before enforcement. Nodes may roll independently. Keep memory protection
   running throughout.
4. **Canary.** Start on a staging node, then a single eligible node with
   conservative exemptions and an operator watching the first interventions.
   Enable outbound and inbound independently. Require measured relief for
   neighbors and verified restoration, correct owner reports and no false
   disconnections in reviewed healthy periods. Disable the affected policy
   on a wrong target, unexplained displacement, ineffective action, stalled
   release or missing report.
5. **Rollback.** Inhibit new holds locally. Drain temporary holds and verify
   routing. Keep a compatible enforcement component until all persistent
   blocks are explicitly cleared or migrated. Refuse an unsafe downgrade. Preserve the journal
   and drain reports with a compatible relay and supervisor. Keep additive
   database records and old incident readers compatible. Remove optional
   counters only after enforcement is off. Verify continuous memory protection.

### Verification brief for implementation

| Check | Required result |
| --- | --- |
| Top and reader compatibility | Assert one Top child including restart and rollback. Test old schema 2, OOMd and nodectld, multi-link sums, direction, gaps and replacement. Stall discovery, event handling and reads, overflow optional frames and compare memory deadlines, RTNL, evidence and actions to the original. |
| Historical screen and simulated replay | Assert the three positive intervals in §1 choose 28664 inbound and 10:59:43 stays clear. Replay five-second deltas preserving those averages with explicit simulated continuity, mapping, eligibility and route evidence. Assert one action after 10 s, no repeated action while held and none on a missing or contradictory path. Do not assign lost packets to a VPS. |
| Deterministic sampler and policy specs | Test boundary values, healthy high traffic, asymmetric and same-node traffic, RX and TX separately, ambiguity, protected leaders, blind spots, resets, stale locks and gaps. No action when evidence is incomplete. |
| Timing and fault injection | Use a fake monotonic clock. Verify five successful trials on schedule, a sixth verified disconnection without expiry, no seventh attempt, reset after 30 healthy connected minutes, 90-second relapse, ineffective relief, failed restores, administrative override, disk full, timeout and lost replies. |
| osctld lifecycle and routing VM | Test manual disable during a hold, changing routes, taint, old daemon, simultaneous OOMd restart, replacement or reused ifindex, migration, partial link failure and competing writers. Verify no foreign link or route changes. |
| vpsAdmin database and RPC specs | Exercise both plugin modes, concurrent redelivery, conflicting payload, wrong node, transfer away and back, stale placement, missing mapping, preferences, localized mail, catch-all escalation and out-of-order recovery. One intended report and at most one ordinary delivery chain per action. |
| Owner experience and compatibility | Check schema and generated clients, PHP and React desktop/mobile in Czech and English. Exercise enabled, disabled, partial, manual, temporary, permanent, stale, offline, stopped, delayed and mixed-version responses. Confirm a normal toggle cannot clear protection and no private data crosses ownership. |
| Durable block and operator recovery | Restart abused, osctld, VPS and node while blocked. Verify no transient link or route enablement. Exercise migration, replacement, stale clear, authorized clear and separate manual disable. |
| End-to-end outage | Interrupt the broker and supervisor while a hold is active, restart both node processes, and recover the broker after expiry. Verify timely independent release and eventual report with no replayed action. |

### Work packages for the implementation session

The architect should verify current upstream contracts, agree the Top schema,
guarded action, event, status and migration boundaries first, then record
the implementation and verification brief in the new session. Suggested
ownership for five implementers follows. Coordinate shared files and tests
before parallel edits.

1. Top, libosctl and link identity export, bounded acquisition and compatibility.
2. Service migration, memory regression coverage, flood policy, Prague configuration, metrics and replay.
3. osctld actions and journal, route qualification, operator CLI and isolated recovery tests.
4. nodectld, supervisor, incident delivery, durable projection, HaveAPI migrations and schema export.
5. Client synchronization, PHP and React status, localization and owner workflow checks.

Each package owns its documentation and quick tests. The lead coordinates
cross-project checks, independent review of committed changes after quick
checks, then longer isolated integration runs. The Prague profile must be
usable for enforcement once verified. Preparing the profile does not
authorize production changes, publication of KB content or integration
into a default branch.

### Implementation references

- [OOMd policy](https://github.com/vpsfreecz/vpsadminos/blob/20464095572ca2ddc980b272c818ac0be4c7d9d4/docs/os/oomd.md) and [run guard](https://github.com/vpsfreecz/vpsadminos/blob/20464095572ca2ddc980b272c818ac0be4c7d9d4/osctld/lib/osctld/commands/container/oomd_guard.rb)
- [Host veth lifecycle and CAKE](https://github.com/vpsfreecz/vpsadminos/blob/20464095572ca2ddc980b272c818ac0be4c7d9d4/osctld/lib/osctld/net_interface/veth.rb) and [routed interface](https://github.com/vpsfreecz/vpsadminos/blob/20464095572ca2ddc980b272c818ac0be4c7d9d4/osctld/lib/osctld/net_interface/routed.rb)
- [BIRD distribution policy](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/24d5ab39dad1cfc6e078285010e3bc639f3e7d93/configs/node/bird.nix) and [node24 peers](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/24d5ab39dad1cfc6e078285010e3bc639f3e7d93/cluster/cz.vpsfree/nodes/prg/node24/module.nix)
- [Node monitor](https://github.com/vpsfreecz/vpsadmin/blob/303000e43152c6ee84d83f2e82ac6fa5b6f64641/libnodectld/lib/nodectld/ct_monitor.rb), [supervisor events](https://github.com/vpsfreecz/vpsadmin/blob/303000e43152c6ee84d83f2e82ac6fa5b6f64641/api/lib/vpsadmin/supervisor/node/vps_events.rb) and [node RPC](https://github.com/vpsfreecz/vpsadmin/blob/303000e43152c6ee84d83f2e82ac6fa5b6f64641/api/lib/vpsadmin/supervisor/node/rpc.rb)
- [Incident ownership and escalation](https://github.com/vpsfreecz/vpsadmin/blob/303000e43152c6ee84d83f2e82ac6fa5b6f64641/docs/incident-escalation.md) and [existing persistent actions](https://github.com/vpsfreecz/vpsadmin/blob/303000e43152c6ee84d83f2e82ac6fa5b6f64641/api/models/transaction_chains/incident_report/utils.rb)
- [Verified network counters](https://github.com/vpsfreecz/vpsadminos/blob/20464095572ca2ddc980b272c818ac0be4c7d9d4/libosctl/lib/libosctl/netif_stats.rb), [Top aggregation](https://github.com/vpsfreecz/vpsadminos/blob/20464095572ca2ddc980b272c818ac0be4c7d9d4/osctl/lib/osctl/cli/top/measurement.rb), [inventory and rate validation](https://github.com/vpsfreecz/vpsadminos/blob/20464095572ca2ddc980b272c818ac0be4c7d9d4/osctl/lib/osctl/cli/top/partial_model.rb) and [OOMd collector checks](https://github.com/vpsfreecz/vpsadminos/blob/20464095572ca2ddc980b272c818ac0be4c7d9d4/osctl-oomd/lib/osctl/oomd/controller.rb)
- [VPS settings](https://github.com/vpsfreecz/vpsadmin/blob/303000e43152c6ee84d83f2e82ac6fa5b6f64641/api/lib/vpsadmin/api/resources/vps.rb), [interface fields](https://github.com/vpsfreecz/vpsadmin/blob/303000e43152c6ee84d83f2e82ac6fa5b6f64641/api/lib/vpsadmin/api/resources/network_interface.rb) and [PHP VPS page](https://github.com/vpsfreecz/vpsadmin/blob/303000e43152c6ee84d83f2e82ac6fa5b6f64641/webui/pages/page_adminvps.php)
- [React network overview](https://github.com/vpsfreecz/vpsadmin-webui/blob/15851b6aec1d47b5e9998b1d212f31550db1c2b6/src/pages/app/vps/VpsNetworkOverviewCard.tsx) and [interface cards](https://github.com/vpsfreecz/vpsadmin-webui/blob/15851b6aec1d47b5e9998b1d212f31550db1c2b6/src/pages/app/vps/VpsNetworkInterfacesCard.tsx)
