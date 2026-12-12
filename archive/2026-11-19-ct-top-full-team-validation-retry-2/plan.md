# 2026-11-19-ct-top-full-team-validation-retry-2

## Goal

User request: Launch a new session with the Pi backend and codex-lb provider, with a Full team, to independently validate or improve the proposed solution to unstable osctl ct top content. Scope now is investigation, reproductions and a validated/improved fix proposal; do not infer approval to merge, deploy, or implement a production fix.

Issue: in one continuous osctl ct top run during osctld restart, and also during normal operation, the container list disappears and returns. Some refreshes show rows but no CPU usage, only -/socket. The user explicitly confirms the affected implementation is already in the default branches and deployed in production. Verify fresh upstream/default sources; the prior investigator incorrectly treated stale local bare HEAD 49636f902 as upstream default and later corrected this. Do not repeat that claim.

Evidence: four screenshots, inputs outside version control (read these exact paths):
1. /home/aither/.local/state/dev-workspaces/portal/vpsfree.cz-8a2a555cb2f65b33/uploads/files/90e75fd4-d7e7-4ae2-a33a-99e9b4c7f203/file.png : 11:31:03, total 67, only placeholder host, CPU/memory/ARC calculating, 0 running.
2. /home/aither/.local/state/dev-workspaces/portal/vpsfree.cz-8a2a555cb2f65b33/uploads/files/450f7afc-aae3-4465-adb3-56924cbe652d/file.png : 11:31:27, total 189, running 154, memory/load values present but CPU/network/ZFS rates are dashes; CPU cells -/0 or -/1.
3. /home/aither/.local/state/dev-workspaces/portal/vpsfree.cz-8a2a555cb2f65b33/uploads/files/9965395b-eeec-408a-9e85-868e56c6b84f/file.png : 11:31:40, total 225, running 186, full normal metrics.
4. /home/aither/.local/state/dev-workspaces/portal/vpsfree.cz-8a2a555cb2f65b33/uploads/files/ccc699d5-025f-4f9d-a9b6-d8024d3744eb/file.png : 11:31:57, total 249, only placeholder host, CPU/memory/ARC calculating, 0 running.
Keep screenshot files out of version control. Source conversation reference only: work/2026-11-17-ct-top-display-bug; it has no application edits from this investigator. Do not adopt or mutate its state/team/resources. No standing cross-session communication permission is implied by this initial handoff.

Hypothesis to validate, not settled design: the coherent snapshots implementation (located locally at ea46474c5, osctl: add optional Top collectors and coherent snapshots, on ref 2026-11-12-node-loadavg-investigation-watchdog-top) applies strict whole-sample invalidation to interactive display and global baseline resets, producing both symptoms.
Relevant osctl/lib/osctl/cli/top/model.rb paths at that revision:
- measure captures global generation and rejects publication if changed during acquisition. monitor.rb calls changed! for state/PID/CPU-scheduling/netif events.
- checks two running inventories, process run identities, all required cgroup values, and requires a valid loadavg entry for every running container.
- rescue StandardError resets host and every container's measurements, clears baseline, and publishes invalid_snapshot: CPU/memory/load/ZFS nil and containers=[placeholder host].
- reason = measured_host.core_delta_error || running.filter_map(&:core_delta_error).first. Any new/restarted container needing initial_baseline causes rates suppressed for ALL rows, and all histories reset to one retained measurement.
- result_for retains gauges but nils rate/counter fields for a reason; TUI renders nil CPU as '-' then appends /socket. UI running count = published rows minus host, misleadingly zero on invalid frames.

Prior focused reproduction executed actual model.rb sampling/projection code with simulated inventory, host/container measurements, load reader and one changed! event. Output: stable valid rows/CPU -> one event during collection: inventory_changed and only host -> next successful refresh: initial_baseline and all rows with nil CPU -> following refresh: normal values. Adding one new container suppressed CPU for all rows. Removing one container load entry yielded missing_container_load and only host. This was a focused simulation, NOT a production/interactive integration reproduction. Exact reason per screenshot was not captured.

Proposed direction to challenge/improve: isolate validity and baseline history per container run/collector, preserve unaffected rows and host gauges/rates, avoid allowing scheduling/netif metadata changes to globally invalidate unrelated core metrics. Count lifecycle states from inventory, label unavailable/warmup/stale samples with reasons. Preserve strict coherent complete/valid semantics for watchdog/JSON/oomd automated decisions; partial display data must never become actionable inadvertently. If retaining an old frame, keep original timestamps and explicit stale status. Assess JSON compatibility and automated consumer contracts before choosing an interface or implementation. Also evaluate counter reset/window checks and event churn amplification as possible triggers. No need to implement a new subsystem if a small separation suffices.

Earlier findings against stale older code (transient measurement sets ct.state=:error; event stream lacks reconnect; raw cursor query uses swapped coordinates) are not established as the cause of these screenshots. Treat independently and do not let them distract or expand scope.

Deliver: independently established root cause, reproduction evidence, smallest safe fix design and regression/compatibility plan. Use Full-team ownership: architect substantive diagnosis/design, bounded independent implementer reproduction/consumer-contract investigations where useful, lead synthesis. This user explicitly requests validation; an advisory reviewer critique of the proposed design is authorized, but final change review rules still apply if later implementation is requested. Do not start production mutations. Suggested acceptance: existing rows/rates survive another container's add/restart, mid-sweep metadata event, one missing loadavg/cgroup metric, with safe run-identity boundaries and strict consumers rejecting incomplete data.

## Implementation plan (authorized)

This is the consolidated proposal published as `59d8ad12-a8cf-4342-bd3d-7dbba97fbb0f`, including the `~` amendment. The user authorized implementation, not integration, deployment, or enabling oomd actions. The original investigation brief above is retained as provenance. The architect owns the detailed implementation and verification brief in `design.md`.

## Current product revision (2026-11-22)

The user removed the legacy Top format requirement and requested updating vpsAdmin's `vpsadminos` input. Use one typed Top JSON format across the producer, oomd and nodectld. Remove the legacy envelope, dialect fallbacks and redundant sampler/executor paths instead of supporting old/new sampler combinations. Keep the safety review fixes, `~` totals, current-run ownership and freshness, guarded restarts, complete-only stops and honest dry-run. The human CLI command, existing enablement, daemon action guard, and downstream Supervisor/AMQP/API/DB contracts remain unchanged. The architect's new release brief in [design.md](design.md) supersedes revision 2's wire and compatibility choices.

This is an intentional machine-interface break. Inventory usages, update consumers with the producer, and pin the exact verified, remotely fetchable vpsAdminOS revision via `tools/update_vpsadminos_flake.sh`; use a temporary local override only for preflight, never a committed local path. A lockfile change alone does not update running nodes. Document how to pair the versions, what readers do with unsupported frames during skew, and how to roll the pair back without losing track of in-flight actions. No default-branch integration, deployment or node activation is requested.

## Previous product revision (2026-11-21, superseded for wire and compatibility)

The user requested resolving the nodectld verification issue and removing the opt-in requirement for best-effort Top sampling and guarded partial restarts. [Design revision 2](design.md) supersedes the original option-gated plan. A failure unrelated to the candidate must not suppress an otherwise provable restart. Preserve current-run/freshness guards and strict admission for stops; no actions from a stalled sampler without evidence. The [independent review findings](state.md#independent-review--final-first-pass) and [correction design](design.md#review-corrections--ownership-publication-and-stream-cuts-against-9ac2bf162-2026-11-21) govern the next implementation pass. No rollout or deployment approval implied.

## Affected repositories

- `vpsadminos` (`staging`): `osctl` interactive and JSON Top, and `osctl-oomd`.
- `vpsadmin` (`master`): `libnodectld`, compatibility checks against the existing Supervisor consumer, and the exact OS input pin.
- Coordination workspace (`master`): one reader-and-ownership check in `docs/agent-instructions/documentation.md`, requested 2026-11-22.
- `vpsfree-cz-configuration` (`master`): follow-up `staging` and `os-staging` channel pins for the matched vpsAdminOS/vpsAdmin pair, with exact channel and role mapping to verify first.

## Requested base refresh (2026-11-22)

Apply the approved documentation rule on a separate workspace feature branch from the canonical default. Rebase the product feature branches onto their fresh canonical defaults; preserve old published or pinned source identities. Verify equivalent patches and only the changes required by the newer inputs. Generate a single downstream pin to the reachable rebased OS revision, without redoing unchanged consumer work. This request does not authorize merges into the defaults, deployment, or automatically running the held disposable VM checks.

The user rejected the retained OS repair and documentation commits. Fold them into the single Top/oomd feature commit without changing its tree. Preserve any published SHA used by prior pins on a separate ref, not in the series to merge. Verify the complete cleaned history independently, then replace the vpsAdmin pin once. Do not create interim configuration pins: check `staging` and `os-staging` channel roles and generate the needed updates with `confctl inputs` only for the final matched revisions. Pinning an input is not approval to activate it.

## Previous revision 2 approach and decisions

Historical record. The current revision above replaces the dual-format and mixed-version provisions below; the non-compatibility requirements still apply.

1. **Top:** Use one acquisition and the existing readers. Default `osctl -j ct top` emits a schema-1 envelope with an additive typed `observation`. Complete outer fields preserve strict semantics; incomplete outer frames retain only the host placeholder. The TUI and current consumers use best-effort rows, time/window/identity and coverage evidence from the same acquisition. Prove init and load ownership; never bridge gaps, reset unaffected neighbors, retry publication until events stop, or hold the publication lock across I/O. A lost subscription invalidates coverage and requires relaunch, not reconnect. Unknown inventory/interfaces are not empty sets.
2. **TUI:** Keep independently valid gauges and rows. Take lifecycle counts from inventory. Prefix comparable measured partial totals with `~` per affected metric and explain it in the legend: missing contributors are excluded, not estimated. Leave complete and independently measured node totals unmarked. Show a dash if there is no usable number, and zero only for actual zero or a known-empty contributor set. Do not sum incompatible windows or attribute missing observations to the synthetic `[host]` residual. No stale row cache, unsafe PID target or reconnect redesign.
3. **nodectld:** Latch the protocol for each sampler process without downgrading unsupported input. Join by pool/ID and current PID/start ticks. Use independent authoritative lifecycle, rescue and autostart evidence; missing telemetry does not mean stopped. Preserve cadence/USR1 and reject wrong-run, stale or contradictory stats. Publish healthy VPSes normally. For a running VPS without the required stats bundle, use existing `status:false, running:true`. No fake zeros, stale carry-forward, AMQP/API/DB change, or sparse downstream redesign.
4. **oomd:** Use the guarded controller by default; no new policy switch or unguarded fallback. Require a verified closed roster for typed restart evidence, sufficient fresh same-run candidate stats, and provable rank even with unknown peer/host load. Unknown is not a hit or miss. Only complete samples update persisted load history or qualify a stop; partial cold history is temporary. Watchdog acceleration requires distinct qualifying post-entry observations. Do not use a damaged or stalled stream as evidence. Dry-run must not execute or publish real action events.

## Previous revision 2 compatibility and deployment

Old strict readers can ignore the additive observation. New nodectld retains supported legacy reporting through the same Supervisor messages. New oomd retains guarded complete-only support for plain schema 1 at its weaker historical trust boundary: an old producer cannot prove peer cgroup/namespace ownership or continuous event coverage. Require the corrected Top and oomd together for that stronger assurance; use dry-run or keep actions suspended during incompatible version skew if it is required. Keep service/watchdog enablement independent. Rollback or sampler replacement does not cancel in-flight or unknown actions. No database migration, fleet lockstep, or production fault injection.

## Documentation

Keep default machine framing in the `osctl` man page, the `~` display and relaunch guidance in the container administration guide, and behavior/compatibility and recovery limits in `docs/os/oomd.md`. Keep the nodectld lifecycle/reporting boundary near its consumer, without duplicating the wire contract or changing Supervisor user docs. Keep temporary receipts and reproduction inputs out of project commits.

## Testing plan

- Replay B’s missing memory with A healthy: A retains rates/cumulative origin, only affected totals get `~`, nodectld publishes A normally and B as running but unavailable, and qualified A can earn a guarded mock restart.
- Cover start/stop/restart including PID reuse, scheduling/netif events, missing load/cgroup, invalid time intervals and resets, stale/duplicate/unknown inventory and blocked sampling, complete recovery, compatible totals and no `~0` for entirely unavailable inputs. Verify default JSON golden output, USR1 and collector-off behavior.
- Exercise the one supported producer/consumer pairing and existing Supervisor; old format must fail closed. Test both oomd gates, no partial stops, no actions with stale/unproved evidence, and no score from ticks without a sample.
- After remediation, committed quick checks and applicable independent review, run disposable daemon restart/relaunch and PTY, cgroup v1/v2, overload/RTNL and node-to-Supervisor integration. Check that real subscription loss fences the running process rather than claiming reconnect. Record exact source, resources and results. No approval to merge or deploy is inferred.
