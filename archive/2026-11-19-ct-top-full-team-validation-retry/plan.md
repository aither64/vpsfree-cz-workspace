# 2026-11-19-ct-top-full-team-validation-retry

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

## Affected repositories

## Approach

## Decisions

## Compatibility and deployment

## Documentation

## Testing plan
