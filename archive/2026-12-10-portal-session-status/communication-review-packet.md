# Communication repair final review

User request: fix approved inter-session messages incorrectly held after recipient
provider switch, with actionable hold diagnostics and safe retry after authorized
resumption. Current target remains idle/unheld; both IDs retain original envelopes,
active grant and no native options/receipt. No live send or provider switch test.

Scope is the same coherent session-status repair you previously reviewed, plus the
communication repair. Use all four mandatory review lanes; high risk because of
native caller authorization, receipt reconciliation and helper cutover. Retain your
verified gpt-6.1-sol/xhigh, full-access/never policy. Roster is threadless; installed
catalog SHA256 21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f
still selects this reviewer. Read applicable procedures and repository AGENTS.
Perform review yourself without subagents. Do not edit application source.

## Exact branches and history

- dev-workspace: `c014e003e6b0d91dd812ea8b65bfc9dee91d7205` → `f0db24ac7c0abd9733232ef5e5f7087092e70049`
  Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-portal-session-status/dev-workspace`

```text
f940930b portal: display completed failed-turn activity
82144e0e portal: distinguish provider transitions from stopped sessions
4f400680 provider: bound full history rechecks to transaction boundaries
e06f9fee provider: reuse immutable proof decoding within writer callbacks
f0db24ac communication: route messages through the current session lead
```

- workspace: `117ffdd37f4556ceb68a7c898e8ed92f873148e6` → `f47554a3eabddb1983a4ce2f81210a01b7efa9ca`
  Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-portal-session-status/workspace`

```text
f47554a3e workspace: select the session status and communication repairs
```

- vpsfree-cz-configuration: `1c645670ee6cde8a3d2d6916192b62195c1cd6fa` → `655db5976bdb446c2acad73961738d66083babc3`
  Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-portal-session-status/vpsfree-cz-configuration`

```text
655db597 inputs: set devWorkspace to f0db24ac
```

Runtime retains four previously reviewed/deployed focused repairs, then one
communication commit. The new commit includes routing, diagnostics, caller proof
and the necessary helper cutover. No superseded intermediate routing designs are
committed. No migrations or persistent format changes. Each consumer has exactly
one consolidated runtime pin commit; earlier deployed consumer heads remain in
rollout.md, rather than redundant update history. Runtime e06f9fee remains an
ancestor. No default branch integration is authorized.

## Contract and acceptance

Grants retain stable root/session identity; native readiness, send and receipt
reconciliation use the current route via teamruntime. Genuine current-thread holds
remain respected. MCP only accepts a current lead and carries actual native caller
proof through selected CLI / Pi forwarding; service lock callbacks recheck it.
Existing operator/browser authorization remains authoritative: the optional header
is an additional scope check, not an independent authentication mechanism.
Managed receipt proof must cover provider lineage, preserve original tuples and
refuse uncertain ancestor dispatch. No SDK or state schema changes.

Live-package policy 4 forces replacement of compiled helper caller resolution;
reporting remains policy 4, native stays 0.174.0. Frozen source policies 2/3 are
covered by existing maintenance transition test. Ordinary selected source can
parse target registration and choose managed maintenance. No manual restart,
launch-marker rewrite, message/grant rewrite or permission transfer. Application
comes from the user profile; no system/native dependency update is planned.

Performance: existing worker cadence and due-message scheduling unchanged. Each
ready check resolves small binding state plus one metadata and one fresh activity
read for the current thread. Real hold causes no native reads. Readiness adds no
history reads. Full lineage scans remain restricted to receipt recovery. Shared
interfaces retain Pi semantics; forwarding carries exact request/approval bytes.

## Quick checks

Nix environment; all relevant passing evidence is in these tracking logs:
- communication-core-final.log: full communication package, 19.678s.
- communication-quick.log: native routing tests; web communication including
  actual managed delivery, 12.952s; workspacecodex binding receipt tests, 0.243s.
  This first batch also reported a later-corrected CLI fixture compile failure.
- communication-cli-quick.log: CLI/MCP and contract checks pass, 4.730s/0.206s.
- communication-web-final.log: final header/proof tests pass, 0.179s.
- communication-ruby-quick.log: frozen maintenance routing and same-policy live
  preservation, 2 tests/58 assertions, pass.
- Deployment lock contract passes for final runtime f0db24ac.
- git diff --check clean; configuration Overcommit hooks passed.

Failed fixture attempts: long Unix socket pathname, missing required text/time in
captured message, Go err variable scope after fixture extraction. Corrected and
rerun; no live effects. An uncommitted reporting-policy-5 approach was replaced by
the established live-package boundary so the selected source can decode target.

## Documentation routing and fidelity

- Stable grant/current lead/receipt/hold behavior → users, reference →
  dev-workspace/docs/session-communication.md → focused routing/receipt tests.
- Helper cutover and recovery → operators, supported upgrade →
  docs/session-communication-upgrade.md → frozen-source maintenance admission test.
- Runtime launch contracts → operators, reference → docs/workspace-portal.md and
  docs/workspace-updates.md → existing compatibility owner; links preserved.
- Exact incident, selected revisions and rollout → this initiative, execution →
  communication-investigation.md / rollout.md / state.md. Follow-up deploy pending.
README already links these pages. Main agent applied writing skill. No KB change.

Review complete base-to-head history and final diff, including repeated pin stream
consolidation, no migrations, documentation placement and preservation. Preserve
previous independent conclusions where unchanged, but independently assess this
follow-up. Write findings and final conclusions to communication-review.md under
the shared tracking lock; identify residual gaps honestly.


Comparison note: workspace local master is117ffdd3, but remote master remains
978b70d691021325e43883ac9415fe489bb93bf0. Their difference contains only shared
tracking records (this initiative and codex-goals-support); it predates the
workspace feature commit. capture-comparison therefore reports978b70d6 as the
remote merge base. Include that tracking-only prefix in full remote-range history
inspection; feature scope and composed runtime inputs are unchanged.
