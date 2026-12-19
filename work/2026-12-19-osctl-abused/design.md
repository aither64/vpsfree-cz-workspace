# osctl-abused — implementation and verification contract

Session `2026-12-19-osctl-abused`. Requirements: workspace commit
`5792804c06c166154831f925b83771f10ebf60c0:work/2026-12-18-vps-network-pressure/design.md`
(blob `fe1a46aba1b121be242d1120310598f017d8073b`, read through line 602),
plus the user's scope in [plan.md](plan.md). The user's correction (A-BASE-1)
supersedes the pinned brief's site preset and disabled detector default:
one upstream baseline, node24 as regression evidence only. The prior session
stays read-only. This is a contract, not evidence of working deployment paths.
No deployment, live intervention, production traffic tests, default-branch
integration, KB publication or router writes. Only synthetic measurements and
bounded benign traffic inside isolated tests. No payloads or intent attribution.

## Ownership and release

Lead allocates and accepts; package numbers follow the pinned brief. All owners
include their specs, technical docs, checks, follow-up fixes and evidence. Use
only this session's feature worktrees. Independent work uses contract fixtures;
joining the real peers is required before acceptance. No inference from a missing
peer: remain memory-only, observation-only, unknown or pending as appropriate.

| Package / owner | Exclusive files and dependencies |
|---|---|
| P1 / implementer0 | vpsadminos `libosctl/.../netif_stats.rb`, `osctl/.../cli/top/**`, Top stanza in `cli/app.rb`, Top man page section, `osctld/.../commands/net_interface/list.rb`, corresponding specs and network stream reference. Uses P3 snapshot interface below; missing support never eligible. |
| P2 / implementer1 | vpsadminos oomd → abused, aliases, packaging, service modules, upstream baseline, metrics, detector and replay. Consumes P1 stream, P3 controls. No site feature diff. |
| P3 / implementer2 | vpsadminos osctld identity storage and lifecycle (not list.rb), routing and action guards, journal, operator osctl CLI, isolated OS tests. Supplies P1 snapshot and P2/P4 local controls. |
| P4 / implementer3 | vpsadmin libnodectld/nodectld, supervisor, core API/DB, mail and schema export, backend tests. Consumes P3 journal. |
| P5 / implementer4 | vpsadmin `webui/**`, Go/Rust/TypeScript SDK repositories and vpsadmin-webui, KB assessment/candidates, compatibility tests. Regeneration waits for P4 export; integration waits for published TS prerequisite. |

P1 first, then P3 for `osctl/lib/osctl/cli/app.rb` and `osctl/man/man8/osctl.8.md`;
P1 hands off both together. P2 owns common OS gem metadata/locks and shared
module/flake registrations after all Ruby changes. P3 owns `tests/all-tests.nix`
and OS docs navigation (gather P1/P2 links and registrations). P4 owns shared
vpsadmin locks, schema outputs, docs index and CI selection. Coordinate any
additional overlap through lead **before** editing. Disjoint paths can proceed
concurrently. Single writer per git index, commit/hooks, generated tree, DB,
VM or screenshot fixture; lead gives short exclusive windows (P1→P3→P2 on OS,
P4→P5 on vpsadmin by default; reorder when independent). No shared resets.

## P1 — one stream and immutable link evidence (settled)

Verified on canonical `vpsadminos` `origin/staging` `f3f47a6fb74ac453e390240d8c70af6493448ee8`
(only flake.lock changed since cited 20464095). `Top::PartialModel#json_data`
actually removes `node_totals` and per-column windows; `[host]` is residual.
`Measurement` reverses veth byte/packet directions. `NetifStats#verified_stats`
pins sysfs dir dev/ino but lacks optional errors and ifindex. Never use the
zero-on-error legacy reader for decisions. `netif_list` has pool, ctid, name,
index, type, veth, etc., **not** enable or a stable owner/run/link tuple.
`Veth#save` has host_link name/ifindex/IFB/boot/taint, not an incarnation ID.

**Negotiation.** Add only `osctl -j ct top --rate 5 --no-zfs --no-iostat
--no-processes --network-detail eth0,eth1` (example names only). `--network-detail`
is a single flag with comma-separated unique physical Linux names (1–15 ASCII
bytes, letters/digits/underscore/dot/hyphen, not `.` or `..`, no slash, whitespace
or option prefix; bound to 16). Require JSON, netif on, ZFS/iostat/processes off.
No change to ordinary Top, TUI, existing aggregates, default schema 2 or memory-only
`--no-netif`. New profile keeps `top_schema:2`, adds a top-level `network`,
`collectors:{netif:true,zfs:false,iostat:false,network_detail:1}`. Keep the
existing fields, timestamps, CPU projection, `complete`, `inventory_complete`,
`invalid_reason`, run proofs and sequence semantics. New profile's aggregate
`rx`/`tx` come from the same cache, not a second poll. Keep unavailable rates
null with errors, not invented zeros. Do not mix network failures into core
completeness. P2 checks the negotiated header independently of section validity;
never accept arbitrary netif-enabled Top as OOM input.

**Join.** In P1's `netif_list`, opt-in `network_detail: 1` adds `network` per
row from P3's `OsCtld::NetInterface.network_snapshot(ct, netif)` returning a
symbol-keyed hash below or nil if unsupported. Take the snapshot under P3's
lock order, not while holding a conflicting `ct.inclusively`; check membership
and matching row at publication. Keep the original list shape without the option.
An old server silently ignoring options is not capability proof. Translate `ctid`
to string `id` and `veth` to the host name (not guest `name`). Field names for
P3 snapshot and P1 flattened interface element, JSON strings on wire:

```
row:       pool, id, name, type, veth                   # from list
snapshot:  boot_id, init_pid, init_start_time_ticks, interface_id, ownership_epoch,
           link_generation, config_generation, ifindex, enable, effective_state, tainted
```

Boot ID and stable logical `interface_id`, opaque `ownership_epoch`, live
`link_generation` and `config_generation` are UUID strings (rotate, never
recycle; not timestamps, MACs or array indexes). `init_pid`, proc start ticks,
ifindex are positive integers. `enable` is administrative link intent, `tainted`
boolean; `effective_state` = `enabled|disabled|unknown`, observed and verified,
not just desired. Missing identity is ineligible. Require both endpoint joins to
exactly one `containers[]` row with same pool/id, `run_verified:true`, pid, ticks
and unchanged group_path; bind boot, source, generations and current list. Include
all running interfaces, not just eligible ones. Exclude synthetic host from ranks.

**Network v1.** Exact keys below. Arrays of objects, no duplicate keys or
identities. `?` means nullable, not zero. Times are integer CLOCK_MONOTONIC ns;
sequence, epoch mirror this core sample. Counter fields are unsigned integer
**deltas** over adjacent verified readings, not rates, totals or percentages.
Store raw endpoints privately; reject decrease/reset, non-integral, non-finite or
out-of-range values. Consumer divides by actual interval, bytes × 8 for bits.

```
network: version:1, epoch, sequence, inventory_generation, valid, reason?,
         started_monotonic_ns?, completed_monotonic_ns?, coverage,
         uplinks:[], interfaces:[], unassigned:[], forwarding:[]
coverage: inventory, veth, uplinks, forwarding            # booleans
window:   source, valid, reason?, started_monotonic_ns?, completed_monotonic_ns?
source:   [dev, ino, ifindex]                            # sysfs identity
traffic:  rx_bytes, rx_packets, tx_bytes, tx_packets
uplink:   window + traffic + name, ifindex, carrier, rx_dropped?, rx_missed_errors?,
          rx_errors?, tx_dropped?, tx_errors?, speed_bps?, health
health:   observed_monotonic_ns?, queue_backlog_bytes?, path_degraded?,
          peer_healthy?, source?                         # integer, integer, bool, bool, code
interface: window + traffic + row + snapshot + host_tx_dropped?, host_rx_dropped?
unassigned: window + traffic + veth, ifindex              # same guest perspective
forwarding: uplink, ifindex, interface_id?, link_generation?, direction,
            packets, bytes, valid, started_monotonic_ns, completed_monotonic_ns,
            offload_covered, local_excluded, ack_excluded
```

`window +` denotes flat keys. Uplink RX/TX are host directions, interface RX/TX
are **guest** (host veth TX/RX); host_tx_dropped is failed delivery, never uplink
loss. `forwarding.ifindex` is the uplink's, `direction=rx|tx` is toward/from
guest, null target is counted unknown. `inventory_generation` nonnegative local
integer; source/traffic may be null only for invalid links. Missing optional
counters invalidate only rules needing them. Health source names the supported
measurement (e.g. `qdisc`); timestamp evidence within this window, no inferred
health from guest quiet. Read actual qdisc backlog in the bounded worker where
supported. Carrier/error, counter availability and queue/health semantics require
profile qualification. Provide a bounded, typed input for independent path health
and passive per-path forwarding counters where needed. Read inside Top's same
job; no second counter loop. P1 owns reader and proof of coverage, P2 consumes
only supported sources. Require exact path/generation join, complete upstream
and unknown population, offload visibility, local exclusion and, for TX, exclusion
of pure responses/ACKs. No packets, addresses or filtering verdicts. Absent or
unproved source: null health, empty forwarding with `coverage.forwarding:false`;
not a substitute for required evidence. No qualified independent provider was
found on the inspected bases. Supply a typed per-sweep seam and fixtures; no
arbitrary snapshot path, second CLI selector or simulated production source.
Without such a provider only a positively proven exclusive severe ingress case
can qualify; TX, ordinary RX and ambiguous severe RX stay observation-only.

`valid:true` means complete matching inventory, veth and uplink coverage, stable
required sources and adjacent windows; never itself authorization. Compare full
host veth enumeration including unmapped traffic; a missing/duplicate mapping,
unknown population, unverified run, changed carrier, dropped event, stale result,
reset, gap >1.5 intervals, nonpositive interval, skew preventing same-window
comparison or inconsistent source invalidates the affected comparison. Use
actual endpoint times per link; section times bound the union. Only compare
coincident sweeps with bounded acquisition skew (≤min(1 s, interval/4) across
endpoints), credit continuous time conservatively from linked endpoints. Each
result belongs to exactly one core sequence. Rebaseline on break; never repeat
old deltas. Invalid section can be reduced to the same envelope with `valid:false`,
short `reason` (`baseline|pending|stale|inventory|identity|counter|coverage|overflow|unsupported|error`),
false coverage, null times and empty arrays. Reject unsupported versions.

**Responsiveness.** Preserve `PartialModel`'s 250 ms bounded JSON inventory,
including startup and retry, for this profile too. Bypass synchronous netif reads
in catalog setup/refresh, measurement and monitor event handlers. Snapshot under
lock; one outstanding generation-tagged network job with its own client, no
backlog; dispatch ahead of publication, harvest nonblocking, discard late work.
Schedule the next sweep from Top's cadence (including early refresh invalidation)
so an ordinary quick core does not starve successful network sampling. No I/O or
heavy joins/serialization under publication locks. Read each device once via
pinned, per-sweep verified cache, recheck source plus ifindex and dirty events.
Bound inventory, input bytes, job resources, join and parse work; cap optional
JSON at 4 MiB and whole line **including newline** at 16 MiB. On overflow prefer
minimal invalid section, never truncate core or silently skip a frame. Existing
oversized-core behavior remains a common gap. Bound stop and child cleanup.

**P1 acceptance.** In repo Nix shell run focused libosctl, osctl Top and osctld
list RSpec, Ruby syntax/lint and help/man checks. Supply P2 a real emitted fixture
with baseline, two linked deltas and invalid network alongside valid core. Cover
unchanged default/old readers including nodectld, guest sums and inversion,
unsupported optional drops, unassigned links, same-name/ifindex replacement,
reset, skew, late/blocked setup, discovery, event and read, oversized section,
restart and loss. Verify ongoing timely memory frames and usable network frames
at normal cadence. Post-review join the real P2 child and P3 snapshot in isolated
OS tests; failure never permits action or prevents memory-only fallback. Rollback
stops detail consumer first; the old list and Top need no migration.

## P2 — service, memory continuity and upstream baseline

**Migration.** The current OS module runs a single runit `osctl-oomd` service
waiting for osctld. The site `cluster/cz.vpsfree/nodes/common/all.nix` sets
`osctl.oomd.enable`, interval 5, load on, multiplier 2.0, restart/stop 90/600,
unknown expiry 30, RTNL off. Keep that valid. Canonical binary, package and
service `osctl-abused`, settings `osctl.abused.settings`; preserve old package,
command, options and service-control names by alias/migration, not a second
supervised unit. Reject conflicting old/new settings, including legacy hits vs
seconds. Share an exclusive process lock across names. During upgrade stop and
reap any previous service/child before replacement (legacy executable doesn't
know the new lock); prevent orphaned Top on abnormal exit. Keep one executing
Top per daemon including switch, crash and rollback. Preserve CLI, env, logs,
RTNL service coupling, evidence, dashboard/metric compatibility and unchanged
`oomd` monitor and incident semantics. Include module registrations, gemsets,
package references, runit, migration docs and service tests, not just aliases
in source. Keep P3's always-on recovery independent of this service.

One long-lived CtTop at configured interval (5 s default). Negotiate P1's exact
profile for a known bounded path set; otherwise use current `--no-netif` args.
Old Top rejecting flag or wrong header: diagnose, reap, use verified memory-only
profile, inhibit network until compatible. Incompatible osctld never use ordinary
set/restart as fallback. Keep `Controller#valid_header?` epoch/sequence, clocks,
strict/partial sample, load, evidence admission and RTNL checks. Validate exact
negotiated collectors; isolate optional section errors from core. Preserve
finite-memory ≥95%, limited CPU ≥90%, top five load including non-targetable
host, host median gate, separate RTNL restart-only gate, 90 qualified seconds
restart and 600 load-gated stop by default; don't change time accounting or
memory eligibility for network policy. Process every linked frame even at faster
cadence. Separate bounded dispatch/worker capacity for network, memory, evidence
and relay. Loss of common stream invalidates both histories; network overflow,
missing inputs, late completion or parse errors break only that policy, never
postpone memory. Keep live obligations. Serialize same-CT effects at osctld;
prioritize memory, invalidate queued network evidence on OOM stop/restart,
re-check after waiting and reconcile by ID. Never hold a shared queue slot or
controller lock across route I/O, publication, journal flush or asynchronous RPC.

**A-BASE-1 — upstream selection.** P2 owns the typed default in vpsAdminOS
(`os/modules/osctl/{osctl-oomd,network-pressure-options}.nix`, packaged daemon
policy and supervisor). With the service enabled under either name, no network
override and normal 5 s cadence, render **`rx:"qualified", tx:"off",
sink:"managed", uplinks:[], route_profiles:{}, eligible:[], exempt:[],
interval_s:5, max_age_s:5, max_detection_latency_s:17`** plus v1 values below.
Use the same baseline on every applicable VPS host. No enabling a service
that was off, per-node switch, interface/tenant defaults, site module, pin or
deployment. At site base `24d5ab39dad1cfc6e078285010e3bc639f3e7d93` the common
legacy service settings above supply no network override. Site net diff zero.

`qualified` is a distinct, enforcing **severe inbound packets only** selector.
Both validators and Nix apply enforcement cadence/age checks. Only valid on RX
with TX off, managed sink and empty static uplinks, profiles and eligible list.
No numerical tightening: the historical averages do not justify it. Use the
severe thresholds, duration, dominance and guards below; no ordinary fallback.
Explicit static `off|observe|enforce` keep their rules (active needs named
uplinks; empty eligible denies all), explicit null disables. Never interpret
empty lists as wildcards. Unsupported legacy cadence without override remains
memory-only; do not reject the old service or alter its interval. Old direct
configs without a matching applied osctld policy cannot authorize anything.
Preserve memory exclusions and incident semantics. P3 retains policy independent
of daemon liveness. No sample chooses commands, overrides, timers or authority.

**P2 ↔ P3 settings v1 (A-P23-3).** P2 renders the same parsed object under
`osctl.abused.settings.network` and `osctld.settings.network_pressure` using
the existing JSON settings machinery; P3 validates the latter independently.
No second policy file. For `policy_revision` hash the complete object (no
self-field) as SHA-256 lowercase hex over recursively sorted string keys,
Ruby `JSON.generate`, compact UTF-8, no newline. Preserve array order, integer
numeric settings only. Test independently against one golden object. Enforce
only on identical revision and applied configuration. P3 must retain prior
recovery obligations even if service or policy configuration disappears.

```
version:1, rx, tx, uplinks:[names], interval_s, max_age_s, max_detection_latency_s,
trial_seconds:[60,300,900,1800,3600], provisional_seconds:60, extension_seconds:60,
relief_seconds:15, reset_seconds:1800, node_cooldown_seconds:30, sink,
eligible:[{pool,id,name}], exempt:[{pool,id,name}], route_profiles:{uplink:profile},
thresholds:{drops_per_second:10000, packets_per_second:50000, bits_per_second:800000000,
 share_ppm:600000, runner_up_ratio:3, severe_rx_drops_per_second:100000,
 severe_rx_packets_per_second:80000, severe_rx_share_ppm:800000, tx_utilization_ppm:950000,
 baseline_multiplier:4, baseline_packet_floor:1000, baseline_bit_floor:10000000,
 baseline_min_healthy_s:60, baseline_history_s:300, qualifying_seconds:10,
 qualifying_deltas:2, relief_drops_per_second:1000}
```

Exact match only, exempt wins. P3 owns static `route_profiles` entries and checks
exclusive ingress against actual qualification and current live state, not a
configuration assertion. Aggregate `netif_hold_status(version:1)` adds
`uplink_capabilities` keyed by exact physical name, values `{uplink_ifindex,
exclusive_ingress,checked_monotonic_ns,expires_monotonic_ns}`. Require
`ready:true,inhibited:false`, matching revision/name/ifindex and currently
valid interval. P2 requires `exclusive_ingress:true` for RX. P3 rechecks at
mutation. Absent, false, stale, malformed or wrong identity never qualifies.

**A-BASE-1 — qualified runtime join (P3 → P2).** Keep the digest over the
rendered object alone. P3 supplies runtime evidence independently on the same
root management socket. No new Top selector, P4 grant fields or event shape.

1. P3 implements the measured BIRD/routed profile reader and live verifier
   under `osctld/.../net_interface/` (routing requirements below). Use the
   operator-installed measurement record, not another settings file: fixed
   `netif-hold-qualification.json` in `RunState::OSCTLD_CONFIG_DIR` under `/run`.
   Install atomically for this boot only (root:root 0600, regular single-link,
   no symlinks, strict JSON ≤1 MiB); never synthesize or reuse across boots.
   P3 owns and documents this private v1 format and repeatable collection from
   isolated forwarding/withdrawal and restoration measurements and authoritative
   workload inventory. Match boot, validity interval, actual hardware, driver,
   counter semantics, peer/path set, routing/guard revision and prefixes; no arbitrary
   helpers, `enabled` flags, hardcoded attestations or inferred safe routes.
   The same procedure covers all hosts; evidence is specific to what was
   measured, not a bespoke host policy. No such production proof is assumed.
2. Derive positives from **both** the measured, explicitly tenant-only route
   scope with current operator classification/exclusions **and** local durable
   A-BIND-1 grants (`admit` and `admin_enabled`, current revision, no fence).
   Join each to the exact live running routed interface and entire exclusively
   owned prefix set. Require current inventory tied to that entitlement; a
   range match, binding, absence of exemptions or link state alone never
   suffices. Exclude critical, protected, disputed and unknown workloads. No
   second per-host target allowlist, tenant exception or online API dependency.
   A-ACK-1 readiness still required; no grant issuance via this reader.
3. In `qualified` mode add to aggregate `netif_hold_status(version:1)`:
   `rx_qualification:{boot_id,generation,counter_profile:"rx_dropped_v1",eligible:[target]}`
   (UUIDs; `target` as in P3). Nonempty unique exact positives, ≤4096; cap
   full reply at 1 MiB. `uplink_capabilities` covers **all** physical paths
   exactly once (1–16 distinct names and ifindices), including non-authorizing
   competitors. No parent/VLAN, bond/slave or IFB/veth double counts. Reject
   partial, duplicate, malformed or oversized sets, never truncate. Only a true
   capability on the matching path certifies `rx_dropped` semantics and exclusive
   external ingress; not RX missed, TX, unrelated links or target ownership.
   A false competitor cannot win; it must still be measured and ruled out as
   a source. Require a positive path and eligible winner on that path. Missing
   proof or any ambiguity/contradiction vetoes, even severe. With no valid join
   omit `rx_qualification`; never treat overall `ready` as qualification.
4. Require the same boot, policy, sink, positive set, path identities and
   generation continuously from before the first delta through dispatch.
   Live checks expire at the earliest evidence expiry or 10 s after check;
   `[checked,expires)` on host monotonic clock. Refresh before expiry. Rotate
   generation on restart, source replacement, gap, revocation or changed facts,
   including profile, path incarnation, exclusions and grant revisions, not
   uninterrupted identical renewal. P2 checks fresh authority each delta and
   at dispatch. Never renew a sample or backfill a gap; discard pending evidence
   on change. P3 revalidates current sources and generation under mutation locks.
5. P2 uses bounded asynchronous status discovery, never blocking memory startup
   or ticks. Pass the complete sorted names to P1's existing `--network-detail`;
   match ifindices on frames. Without valid authority, stay memory-only and
   diagnose with bounded retry/backoff. On loss, inhibit immediately; on name
   set change reap before replacing the child, rebaseline on every stream cut.
   Avoid restart loops: unchanged names need no respawn for a new generation;
   keep needed observation for outstanding actions, never credit untrusted
   windows. No evidence outage delays independent release, reporting or OOM.

**Evidence, rules and timing.** Use only the shared stream for sampled data.
Require covered, fresh, coincident windows with stable identities (§P1); use
monotonic endpoints and exact comparisons, no rounded percentages or estimates
of absent fields. Configure a maximum detection latency; validate cadence
against required deltas, duration and acquisition budget (at 5 s, two full
intervals, plus phase and bounded sample/dispatch latency). Reject incompatible
enforcement settings rather than alter OOM sampling. Revalidate expiry under
lock; default age cap min(interval, 5 s) from latest evidence endpoint, using
the oldest contributing end. Hold operations and guard health are independent
of this sample stream. Direction below is from the guest perspective.

1. Gate one physical path: **RX dropped OR RX missed ≥10,000/s**, or **TX
   dropped ≥10,000/s**. TX without drops requires **≥95% utilization AND
   persistent backlog AND measured degradation**. No adding counter classes;
   require known driver semantics; shaping drops never open the gate. Reject
   resets, carrier changes, gaps >1.5 intervals, unknown required evidence,
   physical-error dominated windows and routing faults.
2. Rank VPS totals first then require one implicated interface to supply the
   dominance in the same direction/unit. Require **≥50,000 packets/s OR ≥800
   Mbit/s**, **≥60%** of that complete delivered/sent population in the same
   unit and **≥3×** runner-up. Use decimal bits. Include exempt, administratively
   protected and unassigned traffic in totals, count unknown competition
   conservatively. Never promote runner-up or split attribution; veto conflicting
   winners across qualifying units, directions or paths. No action on healthy
   bulk, missing attribution, simultaneous leaders, same-host or ACK ambiguity.
3. Severe inbound shortcut: **RX drops ≥100,000/s, delivered leader ≥80,000
   packets/s, ≥80% of all guest inbound packets and ≥3× runner-up**. Still
   require complete unambiguous delivery, eligibility, physical and routing
   checks. No optional driver counter, separate probe or historical baseline
   required. Use whole host veth TX population only with proven exclusive
   external ingress and no competing local/path sources. Else corroborate by
   covered generation-bound pre-shaper per-path evidence; for outbound always
   require corresponding reverse evidence excluding local and ACK traffic.
   Do not compare shaped rates against a pre-shaper denominator. Contradictions
   veto even severe. Ask for upstream mitigation on ambiguous inbound; do not
   infer an IP address from the interface.
4. **All other cases** need measured independent path degradation AND a jump
   **≥4× max(median of last five healthy minutes, 1,000 packets/s or 10 Mbit/s)**
   in the same unit, with ≥60 s healthy history. Keep per-target/path/unit
   history; freeze during pressure, isolation and recovery. No disconnected
   zeros, cross-epoch deltas or rebuilt incident baselines from overload.
5. Same path, direction, run, link, rule and unit for **≥10 continuous seconds
   AND ≥2 fresh deltas**. Require exact adjacency and no gaps in qualifying
   evidence. Exclude critical, management, storage, routing, monitoring and
   configured protected workloads; explicit eligible running routed links only.
   Without validated mapping/authority or fresh route checks alert, don't act.
6. Relief requires **≥15 continuous seconds** on affected path **<1,000 drops/s**
   (each relevant counter), no queue pressure and healthy co-tenant/independent
   indicators where available. Contradiction blocks relief. Check neighbors and
   node path, not quiet of target. Report `ineffective` promptly after measured
   convergence (≤20 s) if still advertised or clearly no pressure reduction;
   release safely, suppress retries and page operators. Uncertainty is not
   proven relief; see deadlines below. Preserve baseline until episode reset.

**Acceptance.** P2 exercises P1 fixture and P3 fake client through actual
controller, not just a threshold helper. Regression only: node24's two physical
uplinks (teng0 and teng1); 18 Dec 2026 CET, adjacent 30 s counters (*end*,
teng1 dropped/s, leader, into guest packets/s, share, out packets/s):

| End | drops/s | VPS | in/s | share | out/s | screen |
|---|---:|---:|---:|---:|---:|---|
|10:59:43|566|2923|25,952|41.7%|4,812|no|
|11:04:43|980,805|28664|123,001|96.9%|286|severe RX|
|12:08:43|427,773|28664|118,520|92.8%|137|severe RX|
|12:11:43|444,850|28664|122,613|95.2%|162|severe RX|

These post-shaper host veth TX shares are a proxy. The 30 s observations cannot
establish adjacent qualifying 5 s deltas, lost packet destinations, exclusive
ingress, target eligibility, route safety or relief. No intervention was made.
They screen rates only and **cannot authorize a hold**. Keep IDs in fixtures.
Replay each separately with **simulated** constant five-second deltas, complete
population/runner-up assumptions consistent with rounded shares, path, health,
permission and exclusive route proofs. Exactly one hold after 10 s, none while
held or on missing/conflicting proof. Also test threshold equality and just below,
TX, ordinary RX, false positives, alarm paths, baseline/reset, mode switches,
throttling, saturation and restart. In Nix shell run focused daemon RSpec and
old memory traces (including partial, lost, ties, RTNL and watchdog age), Ruby
lint, Nix parse/eval both option names and invalid mixes. Compare deadlines and
one-child supervision during blocked reads and fallback. Expose bounded per-link
pressure, evidence age, suppression/candidate reasons, holds, recovery latency,
ineffective relief, report backlog and oldest age; no IP/action-ID labels. After
review run packaging/service and selected isolated OS checks. Verify real P1/P3 and
unchanged OOM behavior under load and during rollback.

## P3 — local authority, recovery and wire contract (settled with P2)

**Local authority and identities.** Use osctld management socket (daemon creates
root:root 0600), not user-control, guest or broker commands. Validate privilege
for mutations; audit peer identity, reason, action, actor and result, including
operator rejections. Never accept caller-selected actor as authority. Scope to
`pool`, `id` and `name`, then exact opaque P1 identity; don't parse a VPS number
from a CT name. Persist a random `interface_id` on creation and assign existing
links once under serialized config save. Preserve on rename (rotate config),
never copy to clone/replacement/reused ID. Keep `ownership_epoch` durable for
this entitlement/incarnation. Standalone nodes generate it locally. On managed
nodes an authenticated, pre-synchronized P4 binding supplies the opaque epoch;
no API IDs in OS. Change only on confirmed new entitlement/placement, never
reuse on an away-and-back transfer. Rotate `link_generation` on each host-link
incarnation; `config_generation` on any policy-relevant configuration change
(including routes, addresses, shapers and admin state), never infer sameness
from equal values after a change. Save/load with existing host_link evidence;
prior to durable assignment, on taint or mismatch, return unknown, no admission.
Publish P1's exact snapshot; `enable` remains desired. Require prior reconciliation
of any active episode, hold, block or uncertain state before moving, exporting,
transferring, replacing or deleting the protected resource. V1 **refuses**, not
best-effort transfers. Guard osctld operations and P4 control-plane transitions;
preserve pending facts and historical binding even after authorized retirement.

**RPC v1.** All command names new, not options on `netif_set` or OOM actions.
All take `version:1`; use `OsCtl::Client`-style structured data, no sampled
command lines. `netif_hold_status` with no target returns version, `ready`,
`inhibited`, `policy_revision`, `sink` (`managed|local`), `active_action_id?`,
`pending_count`, `oldest_pending_at?`; missing capability is not ready.

```
target = {pool,id,name,interface_id,ownership_epoch}
expected = {boot_id,init_pid,init_start_time_ticks,veth,ifindex,link_generation,config_generation}
proof = {epoch,sequence,started_monotonic_ns,completed_monotonic_ns,expires_monotonic_ns,
         uplink,uplink_ifindex,direction,rule,unit,packets_per_second,bits_per_second,
         drops_per_second,share_ppm,policy_revision,baseline?}
status = {version,target,expected?,action_id?,direction?,phase,protection,effective_state,
          enable,reason?,successful_trials,applied_at?,next_trial_at?,deadline_monotonic_ns?,
          state_revision,policy_revision,baseline?,suppressed,verified}
```

Fields named `?` nullable. Times `*_at` UTC ISO8601 strings; IDs UUID, bounded
policy revision identifies exact rendered policy, `direction=rx|tx`,
`rule=severe|ordinary`, `unit=packets|bits`. Rates nonnegative integers (round
only when recording evidence), share 0…1,000,000. `baseline` stores frozen
healthy median and unit or null for severe (`{unit,median,healthy_seconds}`);
never substitute zeros for an unknown ordinary baseline. `expected` copied
from sample on request, current on read. `phase` below; `protection` =
`none|temporary|persistent`; `verified` describes observed operation, not RPC
success. Return explicit failure if no matching record. No retry by new ID after
an unknown result: query exact ID, compare immutable facts, or escalate.

- `netif_hold_status` with `target` and/or `action_id` returns status including
  closed action outcome by ID. `netif_hold` takes `target,expected,action_id,proof`.
  **A-BASE-1:** only for `qualified`, require additional top-level UUID
  `qualification_generation` matching the current positive join. Bind it into
  immutable request equality, not the event. New effects require exact target,
  path, severe RX packet proof and qualifying rates/share, not static `allows?`.
  Recognize exact committed replay before fresh checks; no renewed authority.
  Idempotent exact replay returns stored status, never extends time; conflicting
  facts or second ID during hold fail. Check both P2 and P3 share intended
  modes/exemptions/policy revision and age. P2 checks full sampling coverage,
  selection and attribution. P3 checks typed proof and independently verifies
  live identity, routes and authority; never trust a `covered` assertion. P3
  derives level and deadlines from journal. Return status.
- `netif_hold_observe` takes `target,expected,action_id,proof,result` with
  `result=relieved|ineffective|uncertain|healthy|gap`. Proof identifies latest
  actual path observation; healthy/gap after release use original action key
  and current identity. Require contiguous linked observation history for
  timed predicates (P2 evaluates continuous evidence, P3 validates identity,
  sequence, elapsed spans and deadlines, breaks continuity on gaps/stale data).
  Deadlines cannot be slid by repeated observations. New boot/run never reuses
  old sample times. Rebaseline on disruption; preserve verified history.
- `netif_release` (`target,expected,action_id,reason`) ends a temporary hold
  only. `netif_hold_clear` same args, mandatory operator reason and exact
  current persistent action ID. Neither bypasses identity; hold status and
  explicit privileged reconciliation handle a stopped CT with no live expected
  tuple without claiming successful live restoration. `netif_hold_inhibit`
  sets persistent local inhibit with reason and safely drains temporary holds;
  support operator exemptions via guarded policy, explicit resume after checks.
  Supply `osctl` status, release by ID, inhibit and audited clear online or with
  control plane offline. Ordinary enables, changing policy or stopping abused
  cannot clear a block. No remote clear in v1.
- `netif_hold_discover` and `netif_hold_bind` are managed synchronization only
  (exact v1 inputs and proofs in A-BIND-1 below). Compare-and-swap local
  placement under lock; target epoch authoritative from P4. Reject replacement
  when unresolved. Persist `admin_enabled` as a separate managed parent gate;
  AND it with local link intent at use, never write it over that intent. It is
  not an instruction to enable. Serialize admin transitions;
  never trust a late binding to override newer local disablement. Standalone
  nodes instead require explicit local audit mode and local policy.

**A-RESTART-1 — lost replies and startup (P2/P3).** An idle aggregate, a
lookup miss, socket close or proof expiry cannot exclude a late request. Keep
one durable authority: P3 issues the existing `action_id` instead of P2 minting
it. No second P2 store, change to hold/status payloads or P4 dependency. Add
one **mutating** root management RPC (same strict framing, ≤1 MiB, one reply):

```
netif_hold_reconcile {version:1}
  → {version:1,result,admission_seq,request,action_status,next_action_id}
```

- Extend P3's **node-wide** `HoldIntentStore` in `HoldJournal` with a versioned
  slot: `admission_seq` (nonwrapping signed 64-bit count), latest admitted ID
  and one unspent ID (nullable UUIDs). Explicit first provisioning on
  proven virgin storage starts at `(0,null,null)`. Never auto-initialize on
  absence. Keep the latest full immutable hold request and corresponding
  intent/outcome addressable by ID through release, ACK, rotation and restart;
  advance the head only on new admission, preserving earlier obligations.
  Before serving admissions on every P3 start, invalidate outstanding issuance
  durably, check journal continuity and all pools, recover effects and service
  overdue work. Missing expected state, potential rollback, corruption, unknown
  format or unconfirmed durability inhibits holds; alert and require verified
  recovery, not a reset. After rename confirm file and directory durability
  under lock before trusting visible state. Refuse unsafe downgrade.
- Use **one node-wide writer lock** for rotation and admission. In a single
  transaction reconcile revokes any unspent ID, snapshots the head and optionally
  installs a never-reused random UUID as `next_action_id`, atomically; reply
  only after fsync. `result:clean` requires proven count zero and explicit null
  `request,action_status`. `result:recorded` requires positive count, exact full
  `netif_hold` opts and matching verified historical status by ID (original
  target and expected tuple, not current target status). Validate the recorded
  shape including proof and any qualification generation, not its freshness.
  Unresolved `applying`/`releasing`, unverified effects or
  contradictions are errors: no usable ID. Recovery reconciles by ID against
  live state, never repeats a disable. Rotation never erases an admitted record.
- Issue only when startup is complete, ready, uninhibited, no trial reserved,
  and clean or **verified** `released|cleared` (no residual obligation),
  `failed|superseded` only after verified safe resolution, or verified `blocked`
  (durable; slot free, restriction remains). Else `next_action_id:null`, including
  `held|provisional`; continue observation and independent recovery. An ID is
  not permission. For every new hold, after waits and under the mutation guards
  below, recheck all gates and compare the outstanding UUID. Consume it, advance
  count/head and commit exact `applying` intent together **before effects**.
  Rotation first rejects the late hold; admission first exposes that intent to
  recovery. Exact admitted replay remains read-only, mismatches fail. No legacy
  unissued-ID path; incompatible peers cannot arm holds.
- P2 `NetworkLane`/client reconciles asynchronously on enforcing startup and
  after any send attempt. Never mutate in observe/off/dry-run. One worker, one
  outstanding attempt: remember the returned count/head and bind the ID once to
  the complete request before any bytes can leave. On lost reply query exact
  status by ID then reconcile even on miss; never resend the hold. Only a
  **subsequent committed rotation** with unchanged count and immutable head
  proves non-admission of that pending ID. A single increment requires that
  exact request and verified outcome. Any other change or conflicting evidence
  stays inhibited. After P2 death no cursor is needed: the first rotation fences
  all unconsumed IDs and returns the last admission, even if already closed.
  Clean startup needs one exchange, not a timeout or a guessed prior ID.
- Accept only the current call's strict reply. On timeout, unsupported or bad
  response, disarm holds only, retain unresolved facts and retry reconciliation
  with bounded backoff. A lost or late rotation may stale an ID, never restore
  it. After a successful null issuance poll read-only until release/readiness,
  then reconcile again. Only arm on a newly issued ID; discard all candidate
  samples from before receipt of that reply, require a new full
  window and recheck aggregate, trial slot, policy, authority, episode and all
  exclusions at dispatch. Never reset history or delay OOM, expiry or reports.

**Mutation critical section.** Reserve one trial per node, including provisional,
using a serialized admission and a durable marker; scan/reconcile all participating
pools before admission. Do not retain reservation locks while awaiting container
locks. Use `ct.manipulate` directly (never manual `ignore`), OOMdGuard-equivalent
live init lease + proc ticks, then `NetInterface.sync_host_link_registry` and
existing localized object locks in consistent order. After every wait recheck
boot/run, membership, generations, action, expiry, enablement, exclusion, no
maintenance/taint, exact owned veth kind/name/ifindex/IFB, current claim via
`validate_host_link_claim!`, current prefix ownership, healthy profile and route
facts. Use bounded operations targeting verified kernel identity, not shell
interpolation or a name handed back from sampling. Keep the registry lock across
live identity validation and each related kernel mutation/publication. Never
sleep for convergence, RPC replies or alerts with it held; reacquire and recheck.
A lost/stale guard cancels changes; compensate only proven-owned effects.

`netif_set` writes configuration, `Veth#set` can log a failed enable/disable and
continue, and `Routed#up`, `#set`, address/route mutation paths test `enable`.
Do not schedule inverse writes. Preserve route table, IPs, firewall, shapers and
both administrative intents; strict guarded primitives must verify kernel results,
including kernel-removed routes. Effective permission = both administrative gates
(where applicable) AND no protection AND verified live application. Apply this
before **all** paths to bring up links or export routes: pool load, start/restart,
LXC config/template (`routed.erb` currently unconditional `flags = up`), callbacks,
IP/route adds/removes, netif changes, reconfiguration, recovery and rollback.
Avoid even a transient enable before a callback. Refuse start if no safe way to
honor persisted protection. Retire temporary handles on boot/run/link loss;
reconcile current desired state on the new identity, never replay old enables.
Blocks survive restart/reboot on the exact owned interface only. Quarantine
ambiguous continuity, refuse conflicting changes, alert for operator repair.

**Routing.** P3 owns code for an explicit, allowlisted, root-controlled profile
and live checks (A-BASE-1). `configs/node/bird.nix` imports selected
kernel routes, kernel scan 10 s for BGP, exports non-BGP sources and permits
graceful restart. Neither topology nor lowering a link proves withdrawal.
Require eligible routed veth, exact exclusive FIB ownership (including delegated,
via and both families), no shared/ambiguous prefixes, no unsafe covering path,
other-tenant delivery, stale advertisements, ECMP, loop, redistribution or harmful
failover. Reject unknown or unhealthy routing and contradictory evidence for
both directions. TX can cut a proven external source locally; RX additionally
requires an isolated, measured upstream forwarding qualification for the exact
profile, peers, policy and convergence/flap budget, and current healthy BIRD
sessions/export. Never trust a single `validated=true`, infer ownership from a
name, or accept an arbitrary helper. Require a versioned operator-installed proof
bound to the actual profile revision, expected peers/path set, both families,
safe withdrawal/restoration observations, measured bound ≤20 s, validity limit
and separate live FIB/BIRD checks. Unsupported BGP variants, static and OSPF
need separate evidence. Missing/stale proof → alert, request upstream help,
leave connected. Withdraw only exact owned routes and lower only that link;
check local FIB, link, shapers and, for ingress, BIRD withdrawal and subsequent
re-export/reconvergence. Never touch router settings. No live certificate is
asserted by this design or by a synthetic topology.

**Journal, timers and transitions.** Root-only versioned persistent storage
(e.g. 0700 under `Pool#conf_path`, 0600 files, not `run_dir`). Lock writers,
reserve completion/release/outbox capacity before effects; atomically replace
and fsync records plus directory or use equally durable transactions. Commit
intent with exact immutable identity, action ID, evidence, before-state and
bounded failure recovery before mutation; save observed effects, deadlines,
trial count, incident target, frozen baseline, suppression, state revision and
pending event facts together. Unknown format, corruption, missing expected
state, inability to reserve space or stalled inventory closes new admission and
alerts; do not obstruct expiry or discard pending facts. Reconcile intent/apply/
release crashes and lost replies against live state by ID. Reverse only owned
changes. Demonstrable partial interruption is reportable even if state unknown.

1. `idle` → `applying` → `held` (or `provisional` on sixth). Verify effect
   before starting timer. Independent supervised osctld expiry uses same-boot
   monotonic deadlines with boot ID. Check startup overdue work before admitting,
   supervise restart and page on missed deadlines; a wedged osctld can delay
   recovery. No expiry depends on detector, network collector, logging or broker.
2. Initial through fifth wait **60, 300, 900, 1800, 3600 s** respectively from
   verified application (configurable policy defaults). At due, restore if last
   15 s healthy. Live uncertain relief can authorize a bounded extension to
   **at most original due +60 s**, never renew. With detector gone, release
   at nominal deadline unless already extended. On ineffective relief after
   convergence ≤20 s, restore promptly when safe, alert and suppress this
   incident. At hard expiry release and alert even if evidence remains uncertain.
3. `releasing` → `released` after reconciling **current** desired link/routes,
   verifying actual link, shapers and reconvergence. Count only successful
   automatic restores following effective holds. Never count due timer, RPC,
   administrative disable, manual release, failed restore, uncertainty or an
   unverified recovery. `failed|superseded` records, page and inhibit if outcome
   ambiguous; service-impact notification on failed restoration. Don't reconnect
   someone else's link. Record manual release and `cleared` only after verified
   reconciliation; retain any other restrictions.
4. Persist episode by pool/CT, interface UUID, ownership epoch and direction.
   After each successful restore and reconvergence require **new** linked 10 s
   qualification. On recurrence after five verified trials use **one 60 s
   provisional hold, no extension**. Same action becomes `blocked` only after
   verified relief, fresh guard and durable atomic commit before expiry; only
   then cancel timer. Otherwise automatic bounded release, alert and suppress;
   no seventh attempt. A verified permanent block frees trial slot, has no
   automatic expiry, trial, health reset or ordinary enable. Clear only by
   audited current ID/generation operator action.
5. Reset temporary history only after **1,800 continuous healthy connected
   seconds**. Missing data, disconnection, reboot and a 90 s lull cannot earn
   credit. Do not walk tenants: latch one target per incident, ≥30 healthy
   seconds before another VPS, no retries after ineffective relief until incident
   resolved. Alert on recurrence, page by third interruption and on durable
   disablement. Keep alarm until addressed.

**P3 checks.** Focused osctld command/netif/registry/config and osctl RSpec,
syntax/lint, fake clock and crash boundaries including dead worker, disk full,
concurrent/late request, stale generations, replacement with same ifindex, taint,
partial action, shaper/route failure, manual disable while held, six interruptions,
unknown status, no seventh, reset, drain, downgrade refusal. Include event/ack
checks below. Post-review use existing `tests/suite` and registration rules,
real supervised restart, boot, OOM race, migration refusal with preserved data,
operator controls and routed isolation matrix below. Exercise old config reader
and disable guard on rolling upgrades without relaxing durable protections.

## P3 ↔ P4 — managed binding, reports and current state (settled)

**Before admitting a managed action.** P4 adds a supervisor-issued binding
inventory; `list_vps_network_interfaces` today returns IDs, names, owner and
accounting readouts, not placement proof. Join configured pool, exact CT ID,
interface name/kind and stable local interface UUID to one active managed VPS
and interface. Confirm that tuple under VPS serialization, assign a random
`ownership_epoch` per entitlement/placement and persistent increasing
`binding_revision` (positive signed 64-bit, scoped to logical interface).
Retain immutable node/VPS/netif ID and owner history in the backend; keep a
root-only persistent relay mapping by epoch **before** osctld admission, even
on rename/retirement. Never attach a current lookup to old facts. Preserve
mapping across relay restart; ambiguity, invalid journal or missing proof
inhibits new admission. No dependence on online refresh while binding remains
valid. A missing first binding forbids protection, not ordinary old-node use.

**A-BIND-1 — first bind and resynchronization.** Use the root-only management
socket and host-root trust boundary below for **both** commands, managed mode
only. Verify peer credentials; no caller identity, override, user-control or
remote passthrough. Strict bounded `{cmd,opts}` and one final reply; reject
duplicates, extra/missing fields, coercions and unsupported versions. Exact
`opts` and success `response` objects, using P3 types and limits:

```
netif_hold_discover {version:1,pool,id,name,kind}
  → {version:1,pool,id,name,kind,interface_id,config_generation,
     previous_epoch,previous_revision,expected}
netif_hold_bind {version:1,target,kind,config_generation,previous_epoch,
                 previous_revision,expected,binding_revision,admin_enabled,admit}
  → status
```

Discovery is read-only. Echo the exact selector after matching one local member
(`kind` is OS `routed|bridge` for DB `veth_routed|veth_bridge` respectively).
Return only already durable `interface_id` and `config_generation` UUIDs and the
current durable grant/fence pair (epoch UUID, positive binding revision). Both
prior fields are explicit null **only** for a proven never-bound managed identity;
lost, partial or corrupt records are errors. No creation, repair, local epoch,
caller-supplied run facts or nullable epoch in `target`, Top or actions. P1 still
returns no usable snapshot before binding. Discovery confers no eligibility.

At discovery and **again** at bind, take `ct.manipulate` directly, then the live
lease or forced stopped probe below, then registry and localized object locks.
Recheck CT, pool, membership, kind, durable identity, configuration, prior pair,
taint and lifecycle after waits and through publication. Serialize with start,
stop, reconfiguration and link callbacks, including `ct.starting` from the LXC
pre-start hook outside normal command locking. Never fork/wait for LXC under the
registry lock. Contention, transition, ambiguity, timeout, taint or drift is an
error, **not** a stopped result or a fallback from failed live verification.

- **Live:** require the same current running init lease, positive PID and proc
  start ticks, liveness, boot, unique host veth claim, generation, peer and IFB
  checks as for a guarded live identity. Return and compare the entire
  `expected = {boot_id,init_pid,init_start_time_ticks,veth,ifindex,link_generation,config_generation}`.
  Its config must equal the outer UUID. This proof has **no epoch**; only binding
  may use it with an unbound identity. All action and route gates still apply.
- **Stopped:** require fresh `ContainerControl::Commands::State.run!(ct, force: true)`
  reporting `:stopped` with no init, consistent stopped lifecycle, no retained,
  starting or retiring run/lease, and `validate_container_host_links_released!`
  under registry lock. Neither a cached state, nil PID, missing cgroup nor absent
  snapshot suffices. Require `expected:null` and `admit:false`; compare the
  outer config even here. Return unknown/unverified runtime status, retain
  restrictions. Opening needs a new live CAS. Bridge is inventory/fence only
  (`admit:false`), never an action candidate.

P4 joins a **fresh complete** authenticated supervisor inventory for the VPS to
the exact local interface set. Enumerate names/kinds locally, discover each,
recheck the set, reject missing, extra, duplicate, unsupported or changed rows.
Under VPS serialization revalidate node, owner, placement, membership, UUIDs,
prior grants and pending transitions. Persist the pending grant and root relay
mapping plus exact request before dispatch. Copy discovery fields unchanged;
`target` uses its pool/id/name/interface UUID and the supervisor's non-null epoch
(same for grant updates, fresh for new entitlement). P4 supplies the newer
revision and boolean parent/admission gates. Confirm against that node, request,
grant and still-current inventory under serialization before making the mapping
authoritative for projection. Lost or conflicting results stay pending for
reconciliation; never infer a grant, discard history or wait on RPC in a DB lock.

Under lock, **before** comparing pre-bind values, recognize an exact repeat of
the durably saved complete last request only if its committed grant is still
current. Return its bind result without effects, rotation, revision advance,
renewal or fresh status credit; never reopen a fence. Otherwise require exact
prior pair, selector, UUID, config and independent matching live/stopped proof,
and a strictly increasing revision. Reject conflicting, superseded or unprovable
retries; rediscover and reconcile current status. Commit request, grant, rotated
config and result recoverably before success. Add `binding_revision,admin_enabled,admit`
to managed status (nullable for unbound/local).

**Fencing.** `admit:false` fences **new** actions, never drops prior
obligations. Persist and verify the fence under the mutation lock **before**
a control-plane operation can invalidate ownership. Serialize with in-flight
operations and require no unresolved protection/episode, verified final state
and acknowledged fence before transfer, deletion, migration or replacement;
otherwise refuse. Allocate a new epoch on every change, including away/back;
never reopen a retired grant. Fence confirmation must come from the right node,
not a stale DB projection. No network waits holding DB locks: store pending
transition, dispatch via node transaction, verify revision again on completion.
Recover abandoned transitions fenced. Legacy nodes without issued grants can
continue existing operations, not silently take over protected placements.

Current `Vps::EnableNetwork` intentionally iterates `NetworkInterface::Update`
then changes the parent via NoOp; node `Enable/Disable` use `ct netif set`.
Keep existing explicit administrative semantics. Coordinate managed gate on
these transaction paths and rollback, not only via periodic snapshots: close
parent before a parent disable, open last on a confirmed parent enable. A
per-link command cannot open a closed parent. Serialize changes with binds and
holds; on partial failure preserve restrictions and reconcile. An unavailable
control plane cannot invalidate a previously authorized local expiry. Neither
protection nor its recovery issues a desired-state write.

**Events and ACKs on the same osctld management socket.** JSON v1 reuses
`target`, original `expected` and `proof` from P3; objects, not encoded JSON
strings. `state_revision` is persistent and strictly increasing per epoch across
actions and reboot. `sequence` is positive per action, distinct from Top's.

```
event = {version:1,event_id,action_id,sequence,phase,occurred_at,target,expected,
         binding_revision,state_revision,direction,proof,applied_at?,duration_s,
         next_trial_at?,successful_trials,protection,effective_state,reason,
         verified,interrupted,restore_failed}
```

IDs UUID strings, UTC ISO8601 with `Z`, signed 64-bit range for nonnegative
measurements/revisions, positive ifindices/PIDs, duration 1…86400 s (original
scheduled delay), successful_trials 0…5, codes ≤64 ASCII bytes, pool and CT
≤128 bytes each, kernel names ≤15 bytes. Reject controls, duplicates, unknown
fields/versions, invalid enums or inconsistent combinations, payload >16 KiB
per event. No addresses, command text, packet content, account, DB IDs, peer
identities or free-form reason. Use phases from P3, machine `reason` from
`pressure|relieved|ineffective|uncertain|expired|manual|administrative|partial|restore_failed|superseded|cleared|unknown`.
`verified` pertains to this transition. `interrupted` means a **demonstrable**
loss of service, including partial interruption; sticky across subsequent
transition records. `restore_failed` denotes a failed restoration, not simple
ineligibility. Preserve original proof, target, binding, verified application
instant and duration in subsequent facts; use nullable application time if
not established. `next_trial_at:null` for persistent and closed states. Log
transition outcomes, not a notification per sample. Commit before wake-up;
`osctl monitor` type `netif_hold` is a hint only.

P3 canonical synthetic fixture `osctld/spec/fixtures/netif_hold/wire_v1.json`
contains pending and ACK examples and durable phases `held`, `provisional`,
`blocked`, `released`, `failed`, `superseded`, `cleared` only. Emit explicit
nulls for absent `?` fields. Positive managed binding revision; held, provisional
and blocked require verified interruption and application time. Only held and
provisional can carry next trial time. Partial interruption may be
`failed,interrupted:true,verified:false`. P4 tests its real parser against this
fixture; compare with real emitted wire separately. Internal states are not
delivery receipts.

- `netif_hold_pending(version:1,limit:1..32,after?:event_id)` returns
  `{version:1,events:[...],more}` in durable insertion order. Use cursor for
  fairness only, reset on missing cursor/reconnect; never erase on read.
  `netif_hold_ack(version:1,event_id,action_id,sequence)` accepts only the
  exact record, returns `{version:1,event_id,acknowledged:true}` idempotently;
  retain tombstones. Only the dedicated trusted relay acknowledges managed
  events, and only on a matching durable disposition. Explicit local audit
  sink commits locally, never implicitly substitutes for managed delivery.
- `netif_hold_status(version:1,target:...)` returns **current**, not historical
  status. Include `confirmed_at` (UTC of live observation), `since` (UTC or
  null), `reason` (runtime codes below), and managed fields above. Reobserve
  before confirming; for each new authoritative publication advance durable
  state revision, including refreshes. Retries reuse identical snapshot and
  revision. Don't fsync a revision per Top row; snapshots are separate. A
  stopped/uncertain run is unknown, with retained restrictions. Local status
  reads by action ID are historical, never a current confirmation by themselves.
- nodectld wakes on monitor hints, startup, reconnection, inventory refresh and
  bounded periodic reconciliation. Poll pending even if hints lost. Independently
  send current snapshots on change and at least every 60 s for **all** bound
  interfaces, including healthy ones. Use bounded batches, backoff with jitter,
  separate worker and watchdog-safe termination. Do not share retry/queue slots
  with detection, expiry or normal node transactions. A malformed record must
  not hide unrelated actions or status. Alert on unsupported RPC, bad receipt,
  stale mapping, backlog or missing capability; never fall back to generic
  report creation. Test one P3 fixture per phase through the actual P4 parser.

**ACK authority (A-ACK-1, implementation released; enablement blocked).**
The brief §6 requires a dedicated local consumer, not a second local principal.
Trust the host root boundary, including the node's journal, osctld and nodectld.
`osctld/lib/osctld/daemon.rb` creates the management socket root:root 0600;
`nixos/modules/vpsadmin/nodectld/vpsadminos.nix` execs nodectld as root, not
as a separate user. UID via peer credentials cannot distinguish one of its
threads from another local root caller. No claim otherwise: process name, PID,
caller-supplied actor or request ID does not authenticate the worker. A distinct
kernel principal would need a separate service and narrowly scoped IPC, not
wider management access. That is not this design. No ordinary CLI, tenant,
generic monitor path, alternate sink or remote ACK method.

Implement the root-only handler and dedicated worker behind explicit **default
off** gates. Keep inactive in all deployment profiles; enable only in isolated
tests for joined proof. Without a verified managed delivery path, refuse new
managed grants/actions, never suspend existing local recovery. Do not equate
a temporary broker outage after successful setup with revoking a local grant.

1. Journal immutable event before publication. Relay durably saves exact
   node-scoped envelope and digest before sending. Supervisor validates identity,
   commits the immutable disposition in DB, then replies. Delivery ACK alone is
   not a receipt. On retry return the committed result for the identical input.
2. Authenticate both publishers as below. Relay compares current connection and
   call correlation, version, original event/request token, action, sequence,
   canonical digest over exact saved kwargs and valid disposition. Persist
   matching receipt in root-only durable storage (atomic update, fsync including
   directory) **before** calling local ACK. Restart with uncertain reply replays
   immutable original request. Never ACK on storage failure or inconsistency.
3. Only this worker in the trusted root domain issues managed ACK. osctld checks
   managed sink, exact pending tuple, commits its tombstone before success;
   a repeat succeeds only for the identical tombstone. It trusts the authorized
   root caller, not an independently verifiable DB signature. Retain the receipt
   through local ACK confirmation; on loss safely retry the same tuple. Never
   remove an unrelated item or issue another interruption. Audit disposition
   must remain accessible to restricted operators.
4. Prove with negative and crash tests: no tombstone on wrong tuple, publisher,
   digest, version, disposition, uncommitted/drop, disabled gate or forged hint.
   Exercise response loss after DB commit and after local commit, process restart,
   malformed records and two independent principals in the isolated broker.

## P4 ↔ P5 — read-only HaveAPI 7.0 contract (settled)

Add flat **output only** fields with existing scalar types and optional/nullable
client handling. Keep old desired `enable_network` and `enable` fields and
permissions. No write inputs, new user filters, clear endpoint or protected data
in common params. Use dedicated `params` blocks composed into these outputs
only. Change VPS **Show** owner output whitelist explicitly. NetworkInterface
**Index and Show** need current-owner checks on returned rows: Show today
permits export owners too, not authorization for this projection. Missing or
inaccessible fields do not imply healthy. Verify discovery, schema and actual
serialized owner/admin responses (including selected parameters).

| On both VPS Show and NetworkInterface Index/Show | HaveAPI output |
|---|---|
| `effective_network_state` | string `enabled`, `disabled`, `unknown`; VPS also `partial` |
| `effective_network_reason` | string primary code below |
| `network_confirmed_at` | nullable datetime, UTC of last confirmation, never receipt or deadline |
| `network_freshness` | string `fresh`, `stale`, `unknown` |

| Additional fields on NetworkInterface Index/Show | HaveAPI output |
|---|---|
| `network_protection` | string `none`, `temporary`, `persistent`, `unknown` |
| `network_direction` | nullable string `rx`, `tx`, relative to guest |
| `network_since` | nullable datetime when this state/restriction began |
| `network_successful_trials` | nullable integer 0…5, verified successful automatic restores only |
| `network_next_trial_at` | nullable datetime, scheduled attempt only, null for persistent/closed |
| `network_incident_report_id` | nullable integer, authorized report ID only |
| `network_recovery_failed` | nullable boolean, positive while unresolved even with other restrictions |

Use stable **strings**, not SDK-breaking exhaustive enums. Primary runtime
reason (also P3 current status `reason`): `recovery_failed`, `protected_rx`,
`protected_tx`, `admin_vps`, `admin_interface`, `stopped`, `unknown`, `mixed`,
`none` in priority order, `mixed` for verified aggregate with no single cause.
Derive additional concurrent restrictions independently from both configured
flags, protection/direction, failed restoration and VPS running state. Never erase
known restrictions on stopped, stale or unknown. Unknown code renders localized
unknown, never raw text. `since` and trial time refer to this interface only.
Display achieved restoration only from a new verified confirmation; scheduled
retry ≠ recovery. An unverified fresh observation can itself say `unknown`.

Project one current tuple per interface and epoch. Emit aggregate enabled or
disabled only on complete uniform verified coverage, partial for fully verified
mixed states. Missing, mismatched, stopped, empty inventory or unknown member
→ unknown, never partial-as-coverage. Aggregate confirmation is the oldest
contributing confirmation; if none or incomplete, null. Mark stale on lost node,
reconciliation gap or confirmation older than **180 s**, comparing original
observation time and local receipt, not a delayed retry time. Keep same-epoch
last known state/time visibly stale, never claim it is current. No prior proof
→ unknown freshness, null timestamps, unknown state. Disallow stale aggregate
synthesis from mismatched inventory. No projections across owner/placement
changes. Recheck authorization for incident ID and destination, including
same-owner return; old links, list/count, direct Show, export, caches and
long-lived sessions must not bypass this guard. No node proofs, action IDs,
owner identifiers or raw evidence in these outputs.

Both UIs detect capabilities from actual authorized schema/returned fields, not
version string, flag values or optimistic local time. No fields on old server →
**configuration only**, never synthesize effective state. Missing individual
values or unknown future codes degrade safely. Keep permissions, confirmation,
error and refresh patterns; clear stale views on change of account, VPS, node
or owner. Label last confirmed times, delays, temporary retry vs operator-only
persistent recovery and offline uncertainty in English and Czech. No owner
self-clear; administrative help refers to P3 guarded CLI. Fixture join required
with real owner/admin and old server responses before acceptance.

## P4 — durable relay, disposition, mail and migration (settled)

Source checked: `vpsadmin` `origin/master` `13a56ac5269139bdf66dce406d48d9e23a5d5b02`,
only PHP dependency lock/package files differ from the brief's 303000e4.
Keep `CtMonitor` OOM event, `Node::VpsEvents` and `oomd_event_message` intact;
its second-resolution key and volatile monitor delivery are unsuitable here.

**Node RPC.** Add separate allowlisted `NodeCtld::RpcClient` wrappers using
`send_write_request` and `VpsAdmin::Supervisor::Node::Rpc::Handler` entries.
The existing direct `node:#{node.domain_name}` exchange and durable quorum
`node:#{node.domain_name}:rpc` queue scope the handler's `@node`. Verify actual
broker ACL separation before enabling; `tools/rabbitmqcfg.rb` intends escaped
per-node names. Require dedicated authenticated identities with scoped write/
read permissions, no broad/shared node credentials or alternate cross-node
publish paths. Check the trusted exchange and route at consumption. Validate
reply correlation and the exact durable response. Neither payload node fields,
AMQP delivery ACK (`Request#reply` currently ACKs before publishing), generic
`create_incident_report` accepting text/actions, nor the monitor attest an event.
No database writes by node. Unsupported peer → diagnostic and retained outbox.

**Publisher identity is a separate requirement.** `NodeBunny` uses configured
RabbitMQ username and `node:#{node_name}`; test nodes set both to the same
domain. Site supervisor config names `supervisor`. Resolve exact principals
from protected configuration; require one distinct credential per node and a
trusted supervisor identity, no impersonation, authenticated transport and a
broker that validates AMQP `user_id`. Scope these additional checks to the new
RPC family, including inventory, bind and status. Set `user_id` to the actual
connection username on publish. Check it at the supervisor against the scoped
node domain plus exact exchange/`rpc` route before dispatch. Restrict replies
to the generated reply queue on that exchange. The existing exclusive queue
`RpcClient#setup_reply_queue` checks only correlation, and the node can publish
to its own exchange. Require the broker-validated supervisor `user_id`, correct
exchange/queue and fresh correlation before accepting a new-family response.
Missing property, unverified ACLs or shared secrets are not sufficient. The
stock disposable test cluster uses separate node names but a common test
password; isolate distinct test principals for the authentication proof. No
live broker verification is claimed. Preserve unrelated legacy RPC behavior.

```
record_network_pressure_event(request_token:event.event_id,vps_id,network_interface_id,event)
response: {version:1,event_id,action_id,sequence,payload_sha256,disposition}
record_network_pressure_status(request_token:uuid,vps_id,network_interface_id,status)
response: {version:1,request_token,state_revision,payload_sha256,disposition}
```

In the existing `status:true,response:...` envelope, disposition `recorded|audit`
for events, `recorded|audit|superseded` for snapshots. `payload_sha256` =
lowercase SHA-256 over exact kwargs after recursively sorting string keys and
compact UTF-8 Ruby `JSON.generate`, preserving array order and explicit nulls,
no trailing newline. Persist the immutable complete envelope for uncertain event
retries (including mapping). Both IDs positive, or **both null** only for an
unmappable event for restricted audit. Never infer ownership from a numeric ID.
Do not ACK on malformed, conflicting or unconfirmed responses. A durable
`audit` dispositions the original event, alerts for operator action and never
claims a normal report. Handle stale state separately, no historical heartbeat
replay as current. Exact snapshots may be safely superseded by later revisions.
Use dedicated authenticated inventory and bind-confirmation operations for the
P3 handshake with the same strict envelope rules and monotone revision.

**Storage.** Add core timestamped `api/db/migrate` migration and core-only
`api/db/schema.rb` dump (`VPSADMIN_PLUGINS=none`). No destructive conversion
of desired flags or OOM data. Keep historical facts independent of cascading
deletes. Use MariaDB-enforced unique keys and transactional tables:

- placement/binding history by opaque epoch: exact source, user, VPS, netif,
  pool/CT/name/UUID, validity span, current/pending fence, revision and grant;
- receipts unique `(node_id,event_id)` and `(node_id,action_id,sequence)`,
  immutable canonical facts, digest, disposition, occurrence and receipt,
  durable action linkage and nullable incident reference;
- actions unique `(node_id,action_id)`, original identity/evidence, high-water
  sequence, sticky interruption and sixth-resolution evidence, outcome,
  incident ID, unique fixed-length source key and separate service-impact
  delivery marker; retain unique keys even if an incident is later pruned;
- latest per managed interface/epoch with revision, digest, source, confirmation
  and receipt clocks, last known state, concurrent restrictions and nullable
  authorized incident linkage. No extrapolation from intent or deadlines.

Start existing rows unknown/unbound. Establish authority from full inventory,
not bulk assumptions. Verify migration from existing fixtures and clean install
in full and core modes, indexes, no duplicate backfill, pre-change readers and
explicit downgrade refusal with data. Rollback keeps additive records; retain
receipts longer than the replay horizon (indefinitely while replay is possible),
historical binding and audit. Bound storage/backpressure and monitor exhaustion.

**Receiver transaction and recovery.** Strict schema and range checks including
version, phase, immutable facts, transition legality, UTC and future skew (reject
>30 s; defer small positive skew until occurrence to avoid creation before
`detected_at`). Validate node out of band. Check durable receipt before current
placement lookup, then recheck under `IncidentEscalation.serialized(vps_id)`
(settings then locked VPS, then binding/action/receipt). Serialize missing-VPS
and duplicate insert races with unique keys and retry after rollback. Reject
conflicting ID reuse even when a source key exists. Validate event-time binding
and **current** uninterrupted ownership/placement/UUID including pending moves.
Unknown, migrated, replaced or transferred (even away/back) → durable restricted
operator audit; no wrong-owner mail/projection. No silent discard on lookup miss.

Append out-of-order historical facts without regressing current state. Never
replace a later revision with an older one. Equal revision requires identical
facts; no refresh on replay. Event changes invalidate outdated confirmations and
trigger authoritative snapshots; delayed history cannot resurrect a hold. Missing
predecessors remain explicit; store needed recovery work durably. Apply event
phase ordering per action, not solely timestamps. Promote one ordinary incident
when service loss is established, including demonstrated partial interruption;
not for observation, rejected decisions or unproved failure. First five need
not await recovery. For the sixth wait for explicit block or resolved non-block
outcome, never send a provisional claim. Keep the resolved outcome even after
clear, so missing predecessors or reordering cannot change the report. One
source key = SHA-256 lowercase hex of compact JSON array
`["network_pressure:v1",authenticated_node_id,vps_id,action_id]`.

Extend the serialized creation step in `IncidentEscalation.ingest!`, which
currently returns an existing key without validating facts and runs `process!`
after the inner transaction. Commit receipt, action and any eligible incident
**together**. Do not lose receipt on existing-key return, run notification work
inside an outer uncommitted transaction, or ACK before commit. Recovery scans
resolve stored pending transitions and retry notification processing separately;
commit-before-reply crash yields the same disposition, not another report.

**Delivery.** Use `source_kind=node_vps_event`, authenticated `source_node_id`,
`codename=network_pressure`, `source_action=hold_rx|hold_tx`, `vps_action=none`,
no CPU limit or further action. `IncidentReport::New` sends then processes
incident actions; `disable_network` invokes `Vps::EnableNetwork` and is strictly
forbidden here. Exclude this **attested source** from evaluation/counts, stop,
warning and abuse penalties even under catch-all policy (check `around_create`,
all selectors and later reevaluation, not codename alone). Guard normal incident
list/detail, `visible_in_owner_epoch`, `queue_incident_reports!` and mail chain
again by exact epoch. Current owner-id/time checks alone miss away/back and
non-evaluated reports. Reuse normal preferences, disabled-notification marker,
`notification_chain_id`, recovery, localization and English fallback; at most
one ordinary delivery chain. Failed restoration also needs a distinct durable,
deduplicated service-impact notice plus operator page, not another incident.

Server builder beside `oomd_event_message`: affected interface, UTC time,
direction **towards/from** VPS, approximate delivered/sent rate, burden on
others, delay, attempted vs confirmed recovery and support. Historical phrasing
for delayed mail; permanent block identifies operator-only recovery and no
next attempt. Unknown means unknown. No user blame, peers, IPs or raw logs.
Update `api/lib/vpsadmin/api/locales/{en,cs}.yml` via normal
`rake vpsadmin:i18n:update` procedure. The Prague configuration actually pins
**vpsfree-notification-templates** `fae2038d6dedfb94ebfe22bbc31fc483eca1d640`.
`vps_incident_report` interpolates subject/text and auto-links the codename to
`manuals/vps/incidents#network_pressure`. Don't send a false link: suppress only
the unverified template-facing codename, preserving DB facts, or coordinate an
explicit scoped template change with lead. Verify renderer compatibility, not
just builder strings. Preserve standard automated-mail notice; inspect synthetic
English/Czech plain and HTML, escaping and missing optional data. No live mail.

**P4 quick gates.** Focused nodectld/libnodectld RSpec plus real API resources,
models, supervisor and transaction specs in full/core, isolated `tools/test_db.rb`,
record MariaDB version/isolation, locking and pending/failures. Cover simultaneous
replay, lost reply, same second different actions, altered facts, reordered
sixth, failed restore, wrong source, missing/retired mapping, transfer away and
back, epochs at projection and mail time, preferences, cancellation, stale
snapshots and incident disclosure. Check plugin migrations, schema drift,
locales, lint, both CI topic memberships and selectors. Verify actual supervisor
and broker outage with restart post-review, including `admin/nodectld-minimal-watchdog`.

**Export handoff.** The added declarations require export, not an exemption.
After committed API work acquire the clean vpsadmin window. Review base/head
including plugins, concerns and dynamic declarations. From root in the pinned
vpsadmin shell (`nix develop .#vpsadmin`), use `tools/export-api-schema --prepare`
then `tools/export-api-schema --api-version 7.0 --output NEW_DIRECTORY` outside
bundle exec with no database/plugin overrides. This is the saved English fixture,
six plugins, HaveAPI 0.33.0 tooling bundle and fresh disposable DB, not a local
or live service description. Run safety and snapshot specs per
`docs/api-schema-export.md` with `--options /dev/null`, repeat independent fresh
export, compare deterministic outputs and review semantic diff. Pass P5 exact
commit and immutable `schema.json`, `provenance.json`, `tooling.Gemfile.lock`,
hashes, counts, sanitized owner/admin discovery and actual wire fixtures. Recheck
subsequent commits; repeat if source changes. Never edit generated artifacts to
hide drift. P5 PHP writes must not dirty this export window.

## P5 — clients, PHP, React and owner documentation (settled)

**Inputs.** All three saved source-provenance records currently name vpsAdmin
`dcdc325d1b6b11aa2f3b90eee6fbc2866bf147b9`, raw schema SHA-256
`b393e7da94ded6de77ae5e7fa17a5229c322950de4f36098cf14a04e5f478309`.
Subsequent VPS resource edits on the inspected API base concern pool selection
and errors, not these new fields. Assess the whole real diff at P4 handoff.
Do not assume the exporter and generators have the same version. The three
client pins currently identify HaveAPI `3e16fdb3166ebf2b95c4a4acd91fa7752e874c5d`
(present locally). Use separate clean worktrees approved by lead for tooling,
no changes to canonical checkouts. Preserve generator locks and recorded source,
runtime, toolchain, formatters and invocation. Stop on incompatible schema;
fix maintained upstream only under separate ownership, never patch generated
output. Update source snapshots, provenance, coverage inventory, generated
manifests and generator-input hashes through each project's procedure. Compare
full fresh trees twice including deletions, unrelated churn, input constraints,
auth and packaging. Keep handwritten changes distinct.

- Go `master` `30ecb10f342b3504d74a9624608ac6cc67b4e363`: retain raw
  `schema/source-api-7.0.json`, derive `schema/api-7.0.json` with
  `tools/prepare-schema` (only documented OAuth revocation projection), check
  both digests. Use README's pinned Go generator bundle into a fresh output,
  compare `client/resource_vps_action_show.go` and network interface Index/Show
  plus all other files, preserve `go.mod` and handwritten tests. `nix-shell`,
  Python helper tests, gofmt and `go test ./...` with stub transport. Missing
  or null scalar fields can become zero/false/empty: require known status and
  freshness; use a presence-preserving reader when zero vs missing matters.
- Rust `main` `301d3ab1f5c1663aee64e95cec75c5360fd1ace2` includes generated
  snapshot removal operations since 1ea32cca; preserve them. Follow
  `docs/development.md` with `schema/source-provenance.json`, inventory and
  `generator.toml`, frozen bundle and rustfmt 1.9.0. Test provenance, helper
  scripts and `tools/regenerate --check` after regeneration. Verify `Option`
  behavior on the three outputs under `src/generated/resources`, including
  dates and false vs absent. Run locked default and blocking all-target tests,
  docs/package checks in the appropriate tier; real server only disposable.
- TypeScript `main` `957b5992a077823f3ae3f6b4315e25f26a9d49e9`: retain raw
  `schema/schema.json`, provenance, lock and `tools/generator.json` bindings.
  Pinned shell, `npm ci --ignore-scripts --no-audit --no-fund`, run
  `tools/regenerate --haveapi-source PATH` then `--check`. Test optional and
  nullable fields in `src/generated/resources/{vps,network_interface}/actions`,
  `npm run build`, typecheck, typecheck:consumer, `npm test` and test:package.
  Check actual package contents, peer compatibility and fresh consumer.

Development against isolated local artifacts is allowed; **no publication**.
Current React manifest and SDK base use `vpsadmin-typescript-client` 0.8.0.
Do not claim this includes new fields. Before any eventual WebUI merge require
published registry package with all three outputs, version, resolved integrity,
manifest and lock, no local/Git overrides. No release, dependency promotion or
merge here. Record candidate SDK and compatible-backend requirement separately.

**Surfaces and checks.** PHP `webui/pages/page_adminvps.php` uses desired
flags in summary, network controls and `network_interface->list`. Extend those
presentations, not the toggle request contract. Use escaped markup, PHP `_()`
and `vpsAdmin` gettext source catalog/PO scripts under `webui/lang`; follow
`docs/i18n-cs.md`. PHP lint, catalog checks, existing PHPUnit helpers. P5 owns
corresponding strict `tests` PHP browser scenarios and fixtures, agreeing exact
paths with P4 before edits; P4 owns shared CI inventory and registration. Never
commit secrets, generated fixture DB or ad hoc metadata snapshots.

React `vpsadmin-webui` main `e234fe1f3fb0b1c821fdd25c07101fe42129521d` has
no affected component change since 15851b6a. `VpsControlCenterCards` and
`VpsNetworkPage` default desired enablement to true; do not reuse that as
runtime state. Cover overview and `VpsNetworkOverviewCard`, desktop rows and
mobile `VpsNetworkInterfacesCard`, transport/adapter, normal API error and
permission patterns. Follow design handbook, requirements and dated work log.
Resolve and read locked terminology using repository Nix instructions (flake
records `528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38`); report unavailable guide,
never substitute sibling HEAD. Preserve bilingual literal catalogs, accessible
labels and placeholders. Pinned Node shell, `npm ci`, focused tests,
`npm run ci:quick`, `npm test`, `npm run build`, inventory regeneration on
adapter changes, applicable audits and browser coverage. Record screenshots of
implemented desktop and mobile in both languages during work and at handoff,
using synthetic fixtures with origin clearly labeled, not mockups.

Both surfaces need disabled, enabled, partial, manual + protected, temporary,
permanent, restore failure, offline, delayed, stopped, stale, old/new mixed,
unauthorized and reassigned cases. Check operator vs owner text, no automated
clear and no control regression. After review run packaged strict PHP browser
cases (finite calls, real sessions, CSRF, localized output), `webui-protocol`,
React browser and real isolated API/SDK joins. UI fixtures alone do not prove
permissions. Test expiry while a page remains open and invalidation on logout,
impersonation, transfer and failed refresh. No stale green success badge.

**KB relevance.** Visible status, incident guidance, controls and screenshots
are relevant even if a page is not managed. `vpsfree-kb-contracts` master
`3d2366e8f52552e8a3bde02b265a2b2cd7095af6` has incident navigation references,
no established `network_pressure` target found. Identify affected claims,
landmarks, page owners, commands, captures and runtime tests in both languages.
Follow `docs/webui-change-workflow.md` and required writing skill for any
candidate; if unavailable report blocker. Only on lead-authorized dedicated
worktree and fetchable exact committed source, align flake + lock, captures,
navigation and pages revisions; review intervening changes, `bin/check`,
bilingual deterministic `bin/capture` and `bin/validate`, page tests and
candidate review. Use dedicated isolated fixtures, `example.test`, documentation
IPs, masked synthetic data. Never relabel old media, invent a published target,
hand-edit captures, publish or stage remotely. Report unmet pins, permissions or
captures explicitly as pending, not passed or no impact.

## Joined verification, rollout and recovery

These are **required checks, not results**. The design is sufficient for each
assigned package subject to lead release. It does not certify any feature head,
production path, deployment, release or generated-client synchronization.

### 1. Quick and fixture evidence before review

In addition to package checks above, record exact base/head, source and fixture
hashes, pinned environment, command, expected and actual result, durations,
failures, skipped/pending assertions, reruns and residual limits. Run known
quick checks inline; reserve uncertain-duration builds, suites and integration
for after final review. Follow hooks, repository checks and selection/migration
rules at the final sources. Do not waive a failed check or count setup failure
as coverage. Review runtime cost, new route privileges, storage, data lifetime,
rollback risk, documentation and tests in proportion to supported behavior.

- P1→P2: hand off emitted NDJSON (baseline, adjacent deltas, invalid and
  replacement). Through the actual controllers compare old memory traces,
  fallback after child failure, stalls, partial input, overflow, watchdog age,
  sequence, RTNL and timings; one child across every transition. Preserve
  real historical averages separately from **synthetic** continuity and path
  claims. Test each gate and combined veto at the end-to-end policy boundary.
- P2↔P3: cross-parse canonical settings, compare the policy digest, aggregate
  capabilities, action/error/status payloads and idempotent retries. Use fake
  clocks for every boundary in the episode and for suspend/time discontinuity.
  Record actual mutation count, not just detector output. Refuse an expired
  dispatch under lock; ensure unaffected memory actions continue independently.
  **A-BASE-1:** cross-parse the actual upstream default under both service
  names, with no site or policy override. Replay the screen above with simulated
  continuity, then unrelated names/IDs. Join the real P3 evidence reader, grants,
  status and guarded hold to P2: one hold per positive isolated replay at 10 s,
  none on the control, missing or stale authority, drift/reuse, protected leader,
  unmeasured competitor, local traffic, failed routing/relief prerequisites or
  malformed/old replies. Check renewal, loss between deltas and under lock,
  replay after expiry, explicit opt-out, static modes and legacy cadence.
  **A-RESTART-1:** join P2 client/lane and P3 command/journal with a temporary
  socket, fake clock and crash barriers. Check clean first start, prior closed
  head, active and blocked outcomes, missing/corrupt state, unsynced rename,
  lost/reordered reconciliation, and delayed hold on **both** sides of rotation.
  Restart either daemon before intent, after fsync, after effect and after close
  before reply. Assert zero effects for fenced IDs, at most one for an admitted
  ID, exact recovery or continued inhibit, no replay timer/trial/report changes,
  no stale-window reuse, no mutations in observe/dry-run and timely memory work.
- P3↔P4: test exact JSON fixture with both producer and strict consumer,
  including invalid phase combinations, lost ACK, replay and conflicting IDs.
  Join A-BIND-1 first live/stopped binds and rebinds; reject wrong peer, partial
  inventory, unknown stop, residual claim, racing start, reconfigure/replace,
  stale prior pair or config and fenced replay. Lose the reply across restart
  after rotation: one commit, no fresh credit. Prove no unbound Top/action path.
  P4→P5: compare actual API discovery/role responses, DB authorization and
  generated-client outputs with expected contracts. Handwritten mocks can
  test presentation; they cannot establish RPC, routing, auth or delivery.
- At the **complete committed feature heads** with quick gates green, lead
  requests independent final review of scope, every branch history, complete
  diff and baseline, migration/rollback, CI selection, generated provenance,
  dependencies and evidence. Resolve findings, recheck changed and uncertain
  behavior, renew review for material changes before long verification. Do
  not start native VM tests, cluster setup or long builds to get ahead of it.

### 2. Isolated proof after review

Lead schedules **one owner per mutable harness**. Use repository selectors on
reviewed revisions, disposable VMs, no shared DB, operator credentials, public
peering, production data or live delivery. Keep traffic benign, bounded and
inside an isolated nonforwarding test environment (routing between lab nodes
only). Use synthetic counters and scaled fixture thresholds for pressure.
Record overrides, not a claim that the lab reproduced physical NIC loss.
Do not add production bypasses for test seams. For each required result mark
**measured**, **synthetic only**, **failed**, or **not exercised** per property.

1. **OS/package (P3 with P1/P2).** Discover exact OS cases via
   `./test-runner.sh ls`, exercise native Top, osctld, rtnl watchdog, abused
   service and alias upgrade/rollback. Observe child PIDs and sample deadlines
   under slow discovery and sampling, watchdog stalls, RTNL contention, link
   churn, real restart and concurrent OOM action. Compare CPU, elapsed time,
   memory, missed ticks and dropped detail against the memory-only control.
   Verify one counter read, no partial authority and no overlapping services.
   Exercise mixed daemon/CLI versions, inhibit and capability loss. Build
   touched OS packages; a build is neither a VM pass nor target qualification.
2. **Forwarding (P3 with P2).** Two independently measured guests plus an
   upstream router, both uplinks and a second potential VPS-node next hop.
   Scaled equivalent of the 1 Gbit/s receive shaper, routed IPv4 and IPv6
   including delegated prefixes. Exercise destination and source separately.
   Collect synchronized before/during/after desired-state snapshots, data
   checksums, veth/IFB/shaper, host FIB, per-peer BIRD import/export and session
   state, upstream RIB/FIB **and actual forwarding**, target/neighbor progress,
   loss/latency and other-node counters. Prove withdrawal changes delivery,
   isolate exactly one target, demonstrate recovery for neighbors, no spillover,
   loop, shared-route loss, foreign change or enable window, and restoration
   with the right routes and shaping. Reject overlapping/covering prefixes,
   ECMP/alternate routes, stale/graceful-restart routes, failover, local-only
   traffic, route churn, racing writers and unqualified protocols. Measure
   withdrawal and restoration separately, including convergence, hysteresis
   and flap limits. Link-down, target silence or local FIB alone proves none
   of this. For A-BASE-1 use the **unchanged shipped baseline**, no site or
   policy override. Supply separately measured boot/profile and inventory proof
   through the real reader, plus real binding/relay gates. Exercise the isolated
   recurrence through P1→P2→P3, including the competing path. Distinguish any
   synthetic counter deltas from measured forwarding, neighbor relief, actual
   hold count (one), reporting and restoration. Repeat without proof (zero).
   A fixture-only oracle, disabled path or test-only profile cannot pass.
3. **Recovery (P3).** Kill/restart around journal, side effects, result,
   response, provisional commit, expiry and clear; include disk errors, reboot,
   stopped/restarted CT, competing writer, replacement/reused ifindex, changed
   desired settings, pool import, attempted migration and OOM guard. Measure
   real deadline error independently of injected clock tests. Retain the block
   across restarts of abused, osctld, VPS and node with **continuous** external
   observation for transient openings. Test stale and exact operator clear,
   manual disable still winning, recovery failure, delivery backlog and unsafe
   downgrade refusal. Check guest data unchanged and no foreign mutation.
4. **Joined outage (P4 coordinates P3/P2).** Real management socket, signed-off
   broker permissions, disposable MariaDB, actual supervisor, nodectld and
   captured test mail. Compare emitted events with fixture. Interrupt broker
   and supervisor **during** hold, restart both node services and relay, restore
   broker only **after** expiry. Prove local recovery on time, no repeated
   action, durable pending age and exact ACK after commit, one eventual report
   and at most one ordinary delivery chain. Repeat lost reply, wrong source,
   supersession, delayed sixth, transfer, disabled notification and restore
   failure. Check stale status on outage then anti-regression on resync,
   catch-all policy nonparticipation and no desired-flag writes. Repeat actual
   old/new component combinations and migration path, not just protocol mocks.
5. **Readers (P4/P5).** Run selected backend, mock and wire test IDs from
   `tests/ci-inventory.json` and `tests/ci-selection.yml` with their required
   local prerequisites, both plugin modes, packaged PHP, SDK consumers, React
   and reviewed bilingual screens. Compare the same action and owner epoch at
   the journal, API, incident, test mail, PHP, React and each supported SDK.
   Confirm old-peer fallback, owner isolation, admin-only details, no actions
   via status or links, and cache invalidation including reassignment. Record
   what used the local SDK archive versus an actual published dependency.

Preserve per-case logs and sanitized artifacts in the session evidence linked
by lead; clean up owned resources. Missing native support, unreachable source,
insufficient topology, unavailable peer/health provider, release dependency or
untested assertion is a named gap, not substituted with a mocked pass.

### 3. Operational prerequisites and rollback (guidance only)

The 18 December samples are observational, not qualification. No current site
proof of exclusive ingress, pre-shaping forwarding attribution, independent
health or measured withdrawal is established here. Do not install evidence or
enable managed delivery in production. The upstream default grants no authority.
Independent future approvals are needed for integration, release and operations.
Compatible migration/readers and supervisor precede relay; osctld precedes Top
and the renamed service. Preserve OOM behavior throughout. Verify bindings,
status, report replay, operator alarms and rollback before any enforcement.
Compare observation-only cost and false positives on unaffected nodes, backups,
migrations, bulk transfers and link faults. Qualify each direction, actual path,
family, routing policy, independent source and guard revision separately;
withdraw eligibility on changes. Lab results do not authorize a site certificate.
Require demonstrated neighbor relief, verified restoration,
correct owner reporting and no reviewed healthy-period misfires.

Wrong target, displacement, ineffective action, stale guard, missed report or
late recovery → locally inhibit new holds for that policy, alert and investigate.
Drain temporary holds through their authority, verify routing and reconciliation;
never enable everything as rollback. Preserve compatible block enforcement,
journal and receipts until all durable restrictions have been explicitly cleared
or safely migrated. Drain pending reports with compatible relay/supervisor, keep
additive DB state and old incident readers, verify memory coverage, then drop
optional sampling only once safe. Refuse downgrade that would lose a restriction,
release obligation or report. No individual canary or activation is authorized.
