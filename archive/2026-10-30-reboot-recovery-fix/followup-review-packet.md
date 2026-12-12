# All-session terminal restoration review

User follow-up: “2026-10-30-oomd-abuse-policy is still broken. you need to fix
all broken sessions. I don't understand the question about 12 helpers, no idea
what helpers.” This continues the authorized reboot fix, deployment and verified
merge. No helper archival is now proposed.

Read plan.md/design.md follow-up sections. Live read-only census of 113 active
tracking manifests: 15 failed, 44 idle, two active and 52 stopped. Twelve fail
semantic whole-directory discovery because of extra exec/native-subagent
conversations or saved-list-absent fresh members; three fail unresolved send
receipt checks. They all pass the candidate identity-only restoration command.
Restoration retains execution holds; only three explicitly named leads may
continue. HaveAPI and Linux CVE are already working from the prior rollout.

## Exact ranges

All worktrees under /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-30-reboot-recovery-fix.

| Repository | Base | Head | Complete unmerged series |
| --- | --- | --- | --- |
| dev-workspace | f05f50eed6dbfa2794502653176f0bbbbf20f1fa | 6f54d0c7fdb974705c120b3c1ef5372f5897d544 | 6f54d0c7 |
| workspace | 9e0118189039fbdbbc637c3ce734c9fae6940018 | 4737ef1449278f2b8d9b8398178008cfe401fb3c | 4737ef144 |
| vpsfree-cz-configuration | f9a6996153daec9e20a3feb58e05981b5907ef7b | e34f08314b6db1ac38facc2386b79111daee864f | e34f0831 |

The preceding provider-filter ranges were already merged to all four remote
masters and deployed in the prior turn; they are immutable baseline, not obsolete
unmerged iteration. No codex-web changes now. One behavior commit with its tests
and owning documentation; one final runtime pin in each deployment consumer.
No repeated update streams, superseded branch commits or migrations. No schema,
receipt, native protocol/version or storage format changes. All intended changes
are committed and published; review complete ranges and final diffs.

## Implementation and boundary

New private `session require-recovery-ready` reuses observation's host coordinates,
creation/lifecycle receipt, authority and post-read identity checks, but uses the
existing retained root/member identity proof instead of semantic inactivity.
It requires the root to be materialized and active. It performs no discovery,
resume, input delivery, archive or receipt mutation. Ruby resume uses it and
still restores terminals with launch_codex:false and sets recovery restore/hold.
Creation-less resume retains its outer tracking/journal/runtime rechecks. Exact
interrupted start journal can be validated with completed creation evidence;
ordinary semantic observation cannot select that new internal context.

Archive, auto-archive, other creation-less start/fork/mutation contracts and
existing delivery/Continue checks remain intact. No weakening of destructive
operations, no helper retirement, no receipt-clearing workaround. Trusted local
operator boundary applies; remote requests remain untrusted. Main safety risk is
accidentally publishing execution permission or dropping retained identity checks.

Runtime owns the internal Go/Ruby interface; workspace user-profile package and
configuration host module select it. Only runtime lock node changes in consumers;
extension, codex-web, native Codex and other dependencies preserved. System then
application deployment, preserving live Codex/tmux. Forward-only recovery policy.

## Quick evidence

- Ruby aggregate selector /cold_resume|creationless_start|creationless_revive/:
  8 tests, 165 assertions, pass.
- Go cmd/workspace-portal TestTerminalRecovery and TestExplicitThreadlessArchive:
  pass. Real protocol fixture forbids any request except exact thread/read,
  preserves unresolved send preparation, rejects wrong root CWD/source,
  missing rollout, lifecycle/authority conflict, unfinished creation and changed
  interrupted start; accepts the exact interrupted created-session start.
- Go teamruntime TestArchiveIdentities and TestObserveRetained: pass; unchanged
  strict observation/retirement and identity negatives.
- Go web observation receipt/context tests: pass.
- Source candidate command passed all 15 failed sessions read-only, no mutation.
- git diff --check and generated configuration hooks: pass.
- bin/check-dev-workspace-deployment: pass for final heads.

Initial direct Ruby feature-file run lacked NullTmux, per test/README.md. Correct
aggregate command passed. Test fixture authority mode and archive journal filename
were corrected; no product failures were hidden or long checks retried.

Owning docs: dev-workspace/docs/workspace-portal.md. Temporary audit/rollout evidence
stays in this initiative. High risk; general, architecture/repetition,
scope/proportionality and risk/compatibility lanes required. Reuse prior independent
reviewer /root/final_review at its retained standalone gpt-6.1-sol/xhigh settings.
No long post-review tests started yet. Please write followup-review.md with findings
and explicit whole-branch/history/migration/consolidation conclusions. No edits,
new agents or deployment. Assess the actual boundary independently.


Exact quick commands, run from the dev-workspace feature worktree:

```sh
nix develop --command ruby test/dev_session_test.rb --name '/cold_resume|creationless_start|creationless_revive/'
```

Result: 8 tests, 165 assertions, no failures/errors. The following commands ran
from `portal/` inside the same runtime Nix development environment, all passing:

```sh
go test -mod=readonly ./cmd/workspace-portal -run 'TestTerminalRecovery|TestExplicitThreadlessArchive' -count=1
go test -mod=readonly ./internal/teamruntime -run 'TestArchiveIdentities|TestObserveRetained' -count=1
go test -mod=readonly ./internal/web -run 'Observation.*(Context|Receipts)|RetainedObservation' -count=1
```

Final lock check, from the shared workspace (passed):

```sh
bin/check-dev-workspace-deployment --workspace-root /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-30-reboot-recovery-fix/workspace --configuration-root /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-30-reboot-recovery-fix/vpsfree-cz-configuration
```

`git diff --check` passed for the three feature worktrees. Configuration commit
hooks passed without bypass. `candidate-recovery-readiness.json` records all
15 original failures passing the read-only candidate command.
