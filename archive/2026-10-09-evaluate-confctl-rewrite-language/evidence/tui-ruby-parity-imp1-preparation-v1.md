# Build presentation preparation

PREPARATION_READY; application source remains held pending root SOURCE_RELEASE
and architect0's exact API freeze. No tests, compilation or PTYs were run.

Verified current session, absent/absent session env and native/live retained
implementer1 Sol/xhigh/workspace_write. Core is clean at
1882525f19a73fbb7410bcb145a7bd1d4c36115e; configuration is clean at
90b5fce248295526b117519cdc0fc532a9c11d06.

Inspected the six prior build owner files, Engine/Main, shared live renderer,
Ruby do_build_group/result headings and deployBuild call-through. The current
factory puts every host/input into Header, then opens a raw-log view. Modern
groups provide empty common inputs, so their complete per-host input details
must remain in the one-time prelude; legacy common inputs should print once.

API needs for architect0/imp0 (proposals only):

- Separate one-time checked prelude output from the compact persistent
  Command/Build group population/Full log header. Prelude write failure must
  prevent view/body acquisition. Shared renderer must preserve its scrollback.
- Engine currently has no original invocation field. Main must bind the
  architect-selected display value once; copied Engines must retain it for
  build, status-triggered build and deploy-triggered build. Avoid os.Args or
  environment reconstruction in the build adapter.
- Use one trusted style owner for confctl bold/cyan, respecting color policy;
  keep arbitrary host/input/command data and child logs plain/safely rendered.
  Existing Colorize has bright but no cyan and cannot serve the full contract.
- writeBuildSummary currently has no Engine/style binding and is called by
  standalone build and status. deployBuild currently returns targets without
  that summary. Architect should settle the summary seam and imp3 integration
  hunk before source release; deploy.go remains imp3's physical ownership.

Future bounded work: presentation source and tests/held-child PTY; build/status
summary call sites only as released. Keep grouping, parser, callbacks, counts,
effect/error order and body-driven final state exact. Visible row names become
nix build/Building/Fetching with no observed-start/step suffixes.

Extend existing FIFO-held production tests for standalone/status/deploy. Check
the latest painted frame (not transcript substring matches) for compact context,
bordered live log above bars, at least ten log lines at 80x24 and fixed header
height for 2/20/100 hosts. Independently check full prelude appears once before
view and remains in scrollback. Preserve child-alive/release barriers and final
effects/results. No new terminal harness.

Public prose/style pass and shared renderer/API remain their designated owners.
No application files, index, refs, other roots or shared tracking records changed.
