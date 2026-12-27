---
lifecycle: active
---

# Live RTNL holder reporting

The [implementation plan](plan.md) covers early observations during an
existing on-demand capture. Scope ends at planning. The proposed first
experiment samples the open acquisition every 250 ms, retains final
per-VPS accounting and gives live messages lower priority when logging
falls behind. No live decisions or simulated actions. No project edits,
node access, configuration changes or deployments.

- [x] Check acquisition and release handling, clock rounding and identity.
- [x] Check the collector protocol, oomd deadlines and evidence reservations.
- [x] Plan overload, compatibility, attribution and performance checks.

The proposed implementation belongs to vpsadminos. The reference revision
is 7687e76af5e4ed59f42677a4320d57284bbb0ac5. Read the
[collector reference](https://github.com/vpsfreecz/vpsadminos/blob/7687e76af5e4ed59f42677a4320d57284bbb0ac5/docs/os/rtnl-watchdog.md#find-which-containers-hold-rtnl)
and [oomd reference](https://github.com/vpsfreecz/vpsadminos/blob/7687e76af5e4ed59f42677a4320d57284bbb0ac5/docs/os/oomd.md#capture-rtnl-holds-automatically).
Checked hold.bpf.c, hold.h, main.rs, inventory.rs, the oomd collector
supervisor, diagnostics, evidence and controller, the OS module, the
offline report reader and the existing VM fixture. Product documentation
should describe the feature once implemented. No branch or worktree
created. No software changes to test or review.

If implementation is requested, start with the concurrency proof and
fixture for the owner record. A coherent sample can still describe a
stale acquisition after a missed unlock. The first owner may be invisible.
Sampling overhead and delivery delay remain unmeasured.

## Tracking

The CLI found no current binding and refused session preparation for
lack of a portal identity. Used standalone records under administrative
recovery. No valid team or Tasks interface was available. The lead owns
this plan. Left the completed attribution session untouched. Shared
master already diverged by 109 local and 27 remote commits at fetch.
Keep this initial tracking commit local and linear and leave shared
history, unrelated work and remote branches alone.
