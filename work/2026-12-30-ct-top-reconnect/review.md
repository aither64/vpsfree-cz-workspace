# Independent final review

## Reviewed input and reviewer

Repository: vpsadminos, registered worktree `worktrees/2026-12-30-ct-top-reconnect/vpsadminos`.
Full range: `f5686f310b1f58af0f0ca6e2d9377489cd35fd25..49a7b07abd3d7d229e00fda165c5616a8c5bb557`.
Retained reviewer0, independently verified review/read_only/ready, gpt-6.1-sol/xhigh unchanged. Direct review across general, architecture/repetition, scope/proportionality and risk/compatibility lanes; no nested agents, edits or duplicated checks. Overall risk high due host monitoring/runtime identity/mixed-daemon readiness.
Completed 2026-12-30 11:49Z; lead accepted report at 11:51Z. Verdict: changes requested, two Important findings, no Blocking finding. Exact-head quick checks had passed; VM/PTY unrun.

## Findings and accepted remediation

1. **Important — hidden readiness reason.** `osctl/lib/osctl/cli/top/tui/main.rb:517-519` substitutes retry countdown whenever retry_at exists, so NotReady states `readiness unknown` / `pool readiness unknown` from `recovery.rb:145,155` never appear. The docs' manual-relaunch condition is therefore unrecognizable. Fix within existing layout: render normalized reason plus countdown and concise relaunch guidance, keep all three loads, add focused status/renderer cases with retry_at for missing initialized/pool-state fields. No diagnostics framework.
2. **Important — unconfirmed rows not identifiable.** `interactive_model.rb:263` supplies row[:unconfirmed], but TUI ID/row presentation at `tui/main.rb:232-243,718-729` ignores it. Aggregate notice is hidden by pending-pool notice; mixed confirmed and unconfirmed local rows cannot be distinguished. Fix by consuming existing flag as compact understandable marker in existing ID/row presentation, no new column/control; clear on rediscovery, preserve width/paging/selection. Focused rendered mixed-row cases even with pending pools.

Implementer independently confirmed both exact paths; no missed renderer. Lead accepted both, released narrow source/tests fixes to same owner. Do not waive them. Under mandatory-change-review steps 9–10 lead directly inspects exact requested remediation and evidence; no redundant review rerun unless successor adds design/boundary/behavior not assessed.

## Independent conclusions

- Complete range is one logical coupled top-local feature with supporting tests/docs, no obsolete unmerged approach in reachable history. Superseded draft SHAs absent from final range.
- No repeated dependency/input/pin/lock/generated update streams. **No migrations**, schema/protocol/persisted-state/package-pin changes. Client-only rollout/rollback boundary and unchanged JSON path supported by diff.
- Scope proportional despite 19 files (+1551/-48): approximately 57 minutes approval-to-head and delivered model/transport/TUI/spec/docs milestones. No generalized retry framework, persisted cache, dependencies or unrelated subsystem. Keep remediations narrow; optional hardening is follow-up.
- Documentation reachable via README/docs/MkDocs entry points; administration guide and CLI man are correct durable homes, no private execution details or lost moves/anchors/upgrade paths. JSON EOF/exit1/new-epoch instructions preserved. Fidelity exceptions are exactly the two source visibility gaps above; fix source/tests rather than deleting required claims.
- Reviewed owner evidence: exact-head 309/0 specs plus lint/hooks/format/extracted-script syntax/metadata. Not rerun. Real VM/PTY and opt-in finite namespace checks unrun; terminal capture/runit sequencing not proven by syntax. No merge/deploy/production-usability claim.

## Narrow-fix acceptance

Lead accepted exact `49a7b07abd3d7d229e00fda165c5616a8c5bb557..17477308cbf95265725bc7b27f7a21acde57694c` delta on 2026-12-30: five existing files, +107/-14, presentation/specs and approved marker wording only. Direct complete delta inspection confirms both normalized readiness reasons plus countdown/manual guidance, and the existing-ID-column `?` marker/legend with long-ID width and rediscovery clearing. Captured Curses-call tests cover 75/140/75 widths, all loads, pending/confirmed/retained rows, paging/selection/highlight; these are not real PTY screenshots.

Exact-head `review-fixes-final-quick-check.log` confirms 314 examples/0 failures (seed4247), 37-file lint clean. Focused owner check:38/0 (seed62925). One consolidated clean published successor; no transport/model/identity/JSON/runner/design boundary change. Both Important findings resolved; per narrow-fix rule no redundant independent rerun. Full-history/no-migrations conclusions remain applicable. Integration source syntax/config receipts stay attributed to predecessor because those inputs are unchanged.

## Historical next step (11:51Z)

Lead registers isolated whole-parent VM check after evaluated resource preflight. Implementer0 retains diagnosis/fixes and source/index stays parked. Real VM/PTY and opt-in finite namespace checks remain unrun. Session stays active; no default-branch integration/deployment approval.

## Final affected-lane review (2026-12-30 21:13Z)

Exact complete range: `18f5906b53e9fd0db0b08e2e8daf6140ff592972..ee309daa82ec4e3a3a783c562c4ebb1582a0d778`.
Retained reviewer0, gpt-6.1-sol/xhigh, directly performed all four lanes for new
footer/fixture/base/history behavior, reusing accepted unaffected core review.
Read-only, no nested agents, edits or duplicated checks. **No new findings:**
zero Blocking, Important or Advisory. Lead accepted at 21:13Z.

- General: conventional curses `clrtoeol` before footer rendering removes the raw
  stdin/DSR cursor query. Actual 140×24 regression covers page alignment,
  selection, search cursor, clear-before-write and refresh, forbidding raw/getc/read.
  Fixture uses serial input sequence acknowledgements and strictly newer,
  clear-delimited post-request frames; observes wide footer and compact return
  before abrupt restart. Pause longer than the sample interval, unpaused retained
  rows, all loads, inactive-pool/readiness/reimport, process continuity and bounded
  quit remain enforced. Cleanup preserves primary errors; cleanup-only errors fail.
- Architecture/scope: bounded demonstrated footer and fixture corrections, no
  generalized terminal/retry subsystem, DSR emulation, weakened geometry,
  assertions, resources or timeouts. Final 19 files +1795/-74 are proportional to
  the demonstrated failures. Approximately 10h23 approval-to-head wall time
  includes documented diagnosis/evidence-access waits, not measured active work.
- Risk/compatibility: no new daemon/protocol/schema/persisted-state/pin boundary;
  unchanged JSON fail-closed behavior and earlier accepted visibility fixes remain.
- Independent whole-history conclusion: two logical commits, reconnect
  `1f6b41a6e66dff07a1723ac282d569858aaee6b0` with consolidated fixture corrections,
  and independent pre-existing footer fix `ee309daa`. No obsolete/superseded
  unapplied approach or repeated dependency/pin/generated update stream remains.
  Upstream base advancement changes packaged RSpec gems only; original reconnect
  rebase equivalence verified before corrections. **No migrations at all** or
  transitional/abandoned migration lineage; no feature dependency/pin changes.
- Documentation: administration guide and CLI man remain appropriate authoritative
  homes, unchanged from accepted narrow-fixed `1007a7df`, not literally identical
  to the initial pre-remediation review. Current source matches readiness/relaunch
  and unconfirmed-marker guidance; footer repair needs no new durable section.
- Evidence inspected, not rerun: exact-head 315 specs/0 failures, seed26745;
  37-file lint, syntax/Nix/hooks and synthetic fixture checks. Current-head real
  VM/PTY remains unrun; prior failed attempts remain failures. Synthetic tests do
  not prove the real curses/runit boundary. Finite namespace opt-in disposition
  must remain explicit and is not substitute terminal proof.

Review gate is clear for the exact-input isolated whole-parent restart check
after runtime preparation acceptance. No readiness, merge or deployment claim.
