# Final worker contention review

Related committed follow-up of this initiative. Read root/repository AGENTS and
applicable procedure routes, mandatory-change-review and all four lane references.
Review directly read-only; no nested agents or long verification needed.

User asks to find/fix the lock bug; aitherdev deployment and all three master
integrations are already authorized. Root cause: Worker#admit! and merge use
nonblocking flocks and stale-baseline code3 for temporary contention. Retained
attempt900eced0 has no phase and error session admission is busy. Concurrent
same-session workers also reproduced it under supervised original integrations.

Design: work/2026-10-14-artifact-registration-fix/design.md. Scope: wait on existing
transition/session/shared Git locks; revalidate existing owner/claim/approval/
snapshot checks after acquisition; move frontier check after admission outside
locks. No new ledger states/protocols/schema/retry machinery. Preserve original
attempts and receipts. Scheduler releases admission before dispatch and never
waits for workers under admission. Check lock ordering, cancellation/lifecycle
fences, generation change, unknown-effect classification, short lock sections.

admission-final-inventory.json inventories exact full ranges, final patches and
clean worktrees. Each repository has exactly one unmerged commit; original
artifact-fix bases322464e/bdb4db4/525927e are now protected remote master boundaries
through original jobs00ceacfb/db96cb6b/eee7c798. No repeated unmerged pin streams,
superseded approaches or migrations. Preserve those merged histories. Runtime
owns the worker; workspace selects it through unchanged extensionc697acc and
configuration selects matching devWorkspace via confctl generated commit/hooks.
No extension, host module, kernel, UI, native protocol or state-format edits.

Quick regression: predecessor fails all six real physical-flock tests. Fix passes
six/56; focused contention plus stale target, failed push recovery, lifecycle
fence and FIFO checks pass10/76. Syntax/diff checks pass. Consumer deployment
contract reports matching3b5550f. Additional quick deployment-contract tests are
recorded in admission-quick-checks.json. Full package preparation follows review.

Docs: owning runtime docs/coordination.md explains contention/wait/revalidation;
existing operations and aitherdev deployment guides remain applicable. Rollout
is recorded in this session. Old/new packages share unchanged worker and ledger
formats. Predecessor workers can finish across selection; forward-only profile
recovery remains. Local operator trusted under repository AGENTS; remote clients
remain untrusted.

High risk (Git/deployment worker synchronization); lanes general, architecture,
scope and risk. No roster (current-team.json roster:null); reuse independent
catalog-selected /root/artifact_ready_review Astra/xhigh. Return concrete findings,
complete-history/consolidation/no-migrations conclusions and residual test gaps.
