- **Important — A previously dispatched worker can bypass foreground supervision.** In `d6c8fae2`, [workspace-integration-background.rb:179](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/dev-workspace/libexec/workspace-integration-background.rb:179) checks `handoff.state == supervised` only in the scheduler. [Worker admission at line 117](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/dev-workspace/libexec/workspace-integration-background.rb:117) does not repeat that check under the actual run lock.

  A worker dispatched before foreground takeover can reach that lock after the supervisor exits abruptly. Supervision has persisted `supervised` with continuation `runnable`; the delayed worker therefore resumes operations without explicit handoff. Existing approval and operation protections remain, but the promised attached-supervision boundary fails. Recheck the marker under the worker’s run lock. Add a regression invoking worker admission against retained `supervised`/`runnable` state; existing tests cover ordinary exception cleanup and scheduler suppression, not this window.

- **Advisory — Document supervision loss on rollback explicitly.** [integration.md:267](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/dev-workspace/docs/integration.md:267) describes losing recipient verification and acknowledgement. The deployed predecessor `e9de129` also ignores `supervised`, so rollback can restart a retained runnable continuation unattended. Document pausing or settling such runs before rollback when attached supervision must be preserved.

The remaining architecture and scope are proportionate to the demonstrated incident. Ruby owns handoff policy; the unchanged Go/library request protection remains intact. Preflight and preparation-only cancellation reuse existing certification, locking and receipts. Cancellation refuses persisted submission steps, jobs and deployment completion, preserves reservations, and does not claim successful integration. Acknowledgement and reminder interruption windows affect informational pickup timing or duplicate delivery, without replaying operations. Prior completed-owner admission and stale-documentation findings remain resolved.

I inspected the complete histories and final diffs:

| Repository | Reviewed range | Complete own series |
|---|---|---|
| Runtime | `9b50f357..d6c8fae2` | `5c4d201`, `e9de129`, `90e1611`, `5d36bda`, `d6c8fae2` |
| Configuration | `fbe190dc..246b266b` | `66076b9e`, `083f84b4`, `246b266b` |
| Workspace | `a4aa81eb..66b42ee0` | `886e11d9`, `71fa714d`, `66b42ee0` |

The five runtime commits have distinct purposes. Each consumer contains two documentation commits and **one final runtime update**. No obsolete approaches, fixup commits, superseded pins or redundant dependency-update streams remain. The deployed runtime history is preserved as ancestry; consumer superseded refs remain retained.

Both consumers select runtime `d6c8fae2` with identical content hashes and matching recursive dependencies. Library `5daae414`, extension `767dfd58`, sibling inputs and follows edges remain unchanged. The direct nested workspace override and configuration’s separate host-module selection are preserved.

**No migrations** occur in these ranges. Optional handoff metadata extends existing schema-2 journals; operation, ledger and native request schemas remain unchanged. Canceled runs remain terminal for predecessors, although older displays can label them completed. Compatibility still requires schema-2 and the retained archive/tracking capabilities; pre-background packages are unsuitable rollback targets. Matching system deployment must precede application selection.

The observed workspace `origin/master` has advanced to `7c6a0378`, adding only another initiative’s tracking files. It is not an ancestor of `66b42ee0`. Integration therefore still requires reconciliation and certified patch equivalence against that target, with verification reuse assessed separately.

Recorded focused checks cover real disposable-Git preparation/resumption, cancellation, pickup leases, browser presentation and packaged loading. They do not establish the supervision race above or full live systemd/native handoff acceptance. Exact full Ruby/package/host checks and CI `39049257305` remain unaccepted in the supplied evidence; earlier deployment successes cover earlier artifacts.

I performed no tests or mutations. The Important finding requires correction or an explicit recorded disposition before proceeding. This report grants no integration authorization.