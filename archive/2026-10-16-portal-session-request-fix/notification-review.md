1. **Important — completed tracking prevents pending notifications from retrying.** Commit `165c72fb` permits [workspace-integration.rb:716](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/dev-workspace/libexec/workspace-integration.rb:716) to mark tracking complete while outbox events remain pending. However, [Engine#owner:836](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/dev-workspace/libexec/workspace-coordination.rb:836) requires `lifecycle: active`. Both the scheduler and notification worker invoke it before delivery, so subsequent retries fail admission. `finish` also creates a new release notification, making this relevant even when earlier events were delivered.

   This violates continued delivery after completion and can strand notifications behind unchanged lifecycle guards. Allow retained-notification delivery for the same completed incarnation while preserving identity, generation, fence and suspension checks; keep ordinary operation admission restricted. Add coverage following tracking completion through actual scheduler/worker admission. Current tests establish completion with pending events but never attempt their subsequent delivery.

2. **Advisory — operational guidance retains superseded semantics.** The [aitherdev guide:57](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/vpsfree-cz-configuration/docs/operations/workspace-coordination-aitherdev.md:57) still requires “settled jobs/deliveries” for release. [integration.md:86](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/dev-workspace/docs/integration.md:86) and [coordination.go:19](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/dev-workspace/portal/cmd/workspace-portal/coordination.go:19) still imply unchanged native message IDs across retries. Reconcile these with independent completion and distinguish retained logical identity from per-generation native identity.

All four lanes were reviewed. No additional findings.

The complete inspected series matches both the supplied bases and local `origin/master` comparisons:

| Repository | Base → head | Complete own series |
|---|---|---|
| Runtime | `1f3cf7ae` → `165c72fb` | `daaa747f`, `165c72fb` |
| Configuration | `17be0d34` → `c1eb6602` | One runtime-pin commit |
| Workspace | `f8688d59` → `887a612d` | One runtime-pin commit |

All three worktrees are clean and their published tracking refs match. The runtime split has two independent logical purposes. No obsolete approaches, fixups, superseded consumer pins or redundant update streams remain. Previously integrated history is preserved. **No migrations** or persisted-format changes occur in these ranges.

Both consumers resolve to runtime `165c72fb` and unchanged codex-web `5daae414`, with identical recursive runtime dependency graphs. Only configuration’s `devWorkspace` and workspace’s `dev-workspace` lock nodes changed; extension `767dfd58`, siblings and follows remain unchanged.

Ruby appropriately owns the informational retry policy. Logical event identity, text, context, options and digest remain preserved; ordinary command/user-request replay protection is unchanged. Release still checks ownership, settled jobs, exact integration/deployed-source proofs, live identities, human acceptance and lifecycle fences.

Existing archive capabilities `2/1/1` remain intact. Generation and notification-worker locks preserve delivery serialization. Older compatible packages can read the unchanged schema but restore stricter retries/completion behavior; rollback must remain archive-aware. Superseded uncertain native attempts can still require separate lifecycle recovery, consistent with the unchanged guards.

Recorded focused checks and the composed deployment contract passed. I ran no tests or mutations. Full Ruby/package checks, exact final host/application artifacts, live acceptance and CI `39040868877` remain unverified here. Deployment requires matching system first, application profile second; new merge authorization remains separate.

The Important finding requires correction or an explicit recorded decision before proceeding under the review policy.