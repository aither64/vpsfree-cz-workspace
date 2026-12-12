# Build Ruby presentation handoff

SOURCE_READY. Five assigned files are frozen at the hashes in
[source-ready.json](source-ready.json); the compact owned patch is
[owned-patch-v1.stdout](owned-patch-v1.stdout).

The checked group prelude prints Building machines in bold, hosts in yellow,
and complete modern per-host inputs or the legacy common input set once. It
precedes acquisition, so error/short write prevents the view and build body.
Only e.liveHeader("Build group", "i/n (N machines)") persists. Text fallback
uses the same UI header renderer and shared e.liveColor policy. The visible rows
are Building, Fetching and nix build; counts, event admission, group sequencing
and body-driven outcomes are unchanged. The existing build/status summary is
an Engine method, with bold heading, yellow hosts and cyan generations in the
same order/content. No deployment summary or deploy.go edit was introduced.

Tests cover 2/20/100 input-rich modern/legacy preludes, fixed three-line header,
no detail replay, checked error/short writes, finite styles, borrowed counts and
existing lifecycle/errors. The existing held-child production PTY test now
checks the latest complete 23-row frame using the painter suffix, not old
scrollback: command identity, compact context, plain filled log above bars,
width/slot budget, color-on/no-color, full prelude once before LF reservation,
result styling, group barriers/child liveness and unchanged later effects.
A deterministic extraction test rejects partial trailing paints.

Actual checks: gofmt-v2, format-v1 and whitespace-v1 all native0. Initial
gofmt-v1 native2 found a missing closing brace in the PTY test; it was corrected
and the original stderr/status/hash receipt remains. Raw command argv, CWD,
selected nonsecret environment, durations, source hashes and separate stream
hashes are retained in this directory. Core compile, tests, vet and PTYs were
not run during concurrent owner edits. Suggested selectors are in source-ready.
No stage/commit/ref/network/Nix/product/lifecycle action was performed.

All visible wording follows the accepted exact labels; no separate operator
document change is needed in this build unit. Shared public explanation remains
imp0/lead's owner. There is no external API, SDK, dependency, persistent state,
log, process or input policy change. NO MIGRATIONS.
