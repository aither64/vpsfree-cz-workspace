1. **Important — the new scheduler gate can strand interrupted background finalization.** In commit `603a5198`, [workspace-coordination-host.rb:476](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/dev-workspace/libexec/workspace-coordination-host.rb:476) considers a background run unfinished only when `phase != complete`.

   However, `resume_locked` persists `phase: complete` before [run_background_locked:107](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/dev-workspace/libexec/workspace-integration-background.rb:107) separately persists `continuation.state: complete`. An interruption between those writes leaves a valid retained journal with completed operations and unfinished continuation. With no pending jobs, the new gate stops dispatching its recovery worker permanently. [session_blockers:454](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/dev-workspace/libexec/workspace-coordination.rb:454) still treats that continuation as unfinished, even after notification delivery succeeds.

   Preserve dispatch for unfinished continuation state, using the background component’s completion semantics. Add a regression for this interruption boundary that verifies continuation settles without replaying operations. Existing tests cover preparation and normal completion, but not this persisted intermediate state.

The **original Important finding is resolved**: retained notification admission accepts the exact active/completed incarnation without creating an owner or admitting ordinary operations. Scheduler and worker both use it under existing admission locks. Identity, native thread/socket, generation, suspension and fence checks remain. The new finding concerns preservation of upstream background recovery.

The **original Advisory is resolved**: runtime guides, Go commentary, configuration operations guidance and workspace guidance now distinguish logical events from native attempt IDs and remove notification delivery from release requirements.

I inspected all four lanes and the complete final series:

| Repository | Base → head | Own commits |
|---|---|---|
| Runtime | `9b50f357` → `603a5198` | `5c4d2012`, `603a5198` |
| Configuration | `fbe190dc` → `bbf52352` | `66076b9e`, `bbf52352` |
| Workspace | `a4aa81eb` → `d96af9f9` | `886e11d9`, `d96af9f9` |

Worktrees are clean; published tracking refs match. Local target-relative histories equal these ranges. Runtime retains two logical changes; each consumer has a separate documentation correction and one final runtime pin. No obsolete approaches, fixups, intermediate pins or redundant update streams remain. Previously merged history is preserved. **No migrations or new persisted formats occur in these ranges.**

Both consumers select runtime `603a5198` with identical recursive dependency graphs and unchanged library `5daae414`. Extension `767dfd58`, siblings and follows remain unchanged. Only the runtime lock node and workspace nested URL change.

The deployed `9b50f357` baseline is inherited. Schema-2 journal support, package compatibility enforcement, background pause/generation/approval behavior and archive capabilities remain present; the scheduler recovery issue above prevents an unconditional compatibility conclusion. Rollback must support retained schema-2 journals and current archive state—pre-background packages are unsuitable.

Ordinary request replay protection remains unchanged. Machine release retains ownership, job settlement, source/integration, live-state, human-acceptance and fence proofs. Manual completion can mark tracking complete; background completion retains active tracking for lead review.

Recorded focused checks and deployment-contract checks passed. Both superseded CI failures match the corrected idle-owner fixture assertion. I ran no tests or mutations. Final CI `39042282036`, full Ruby/package checks, exact host/application artifacts and live acceptance remain pending evidence. System deployment must precede application selection; new merge authorization remains separate.

The new Important finding requires correction or an explicit recorded decision before proceeding under the review policy.