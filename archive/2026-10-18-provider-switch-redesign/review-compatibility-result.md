1. **Blocking — package admission misses retained preparations.**  
   [The new admission check](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace/libexec/workspace-codex-providers.rb:198) inspects provider state and `creations/`, but [preparation snapshots also persist `provider`](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace/portal/internal/web/preparation_store.go:51). A preparation interrupted before handoff can exist without either inspected artifact. An older candidate therefore passes admission, then its strict preparation decoder rejects `provider`, preventing portal startup. Include unfinished preparations in capability admission and cover this pre-receipt window. **Lanes: general, risk/compatibility; commit `ad14862`.**

2. **Important — completed CLI creation journals still fail host inspection.**  
   [The CLI writes `provider`](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace/libexec/dev-session:3282) and preserves it when marking the journal ready. However, [the host’s journal reader](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace/libexec/workspace-host:2240) omits it from allowed fields. Host lifecycle checks validate journals *before* skipping ready entries, so successful provider-selected creation blocks subsequent package transitions and other host operations. Align this reader too, with valid/invalid provider cases and completed-journal admission coverage. The new portal-receipt tests do not exercise this separate format. **Lanes: general, architecture, risk/compatibility; commit `ad14862`.**

I reviewed all four lanes directly. The shared directory helper and reuse of existing capabilities are proportionate; the defects concern incomplete coverage of persisted-state consumers.

Whole-branch history is consolidated:

- **codex-web:** `5daae41..9e53d02`, one additive interface commit.
- **dev-workspace:** `c8f9a2b..cb29853`, commits `b3e0d23`, `ad14862`, `9e155ca`, `cb29853`. The independent archive-fixture correction is appropriately separate.
- No obsolete unmerged approaches or redundant dependency updates found. One consolidated codex-web stream selects `9e53d02` consistently.
- **No migrations.** Provider schema 2 is introduced directly while retaining deployed schema-1 handling. Records report no intermediate schema-2 release, deployment, or external consumer.

This was static, read-only review; no tests or builds were run. Earlier native evidence covers independent roots, not retained direct-team rosters or native v2 children, and does not validate the final compatibility delta. **Full native v2 support remains unresolved and is not user-accepted.**

Review is complete; remediation remains before advancing the compatibility candidate.

[Session record](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-18-provider-switch-redesign/)