# Archive worker authorization and acceptance brief

Lead owns design/implementation. Keep the production fix bounded: in run_archive,
validate the supplied operation ID, then authorize with resolved slug and ID.
Remove archive-specific authorization arguments from run_delete. Direct portal
children continue using portal service identity; workers require the exact saved
archive receipt and cgroup unit. Revive/delete cannot use archive receipts.

Add a CLI test exercising actual dispatch with worker cgroups, plus receipt
matcher coverage for wrong operation/session/workspace/attempt and terminal
receipts. No new authorization token, queue, schemas or compatibility reader.

Add one dedicated NixOS VM flake check using real user services, packaged CLI,
portal HTTP/browser entrypoint, native App Server and isolated local Git origins.
No paid/model turns or production credentials. Real archive execution cannot be
stubbed. Test explicit archive and revival with dirty index/files, portal restart
after admission, interrupted worker retry, and tracking Git failure independent
of local completion. Deterministic synchronization should use existing locks and
observable journal/progress phases rather than timing guesses. Archive/create
fixtures are scoped to the VM; cleanup retains compact failure evidence.

Export the check and add a required CI job on every push/PR/manual dispatch.
Preserve fast-check partitioning so the VM is not accidentally built twice.
Document test boundaries and release acceptance. Existing lower-level recovery
tests remain useful but cannot substitute for this check.

No public API, CLI or persistent-format changes; backward/forward journal and
snapshot readers unchanged. Old packages still contain the dispatch defect, so
deployment recovery is forward-only. Runtime pin changes stay mechanical, one
final update per stream. Build outside machine claims, activate through the
coordinator with matching runtime/host selection, retain reservation during
review. No host-fleet coordination or database migrations.

Acceptance: failing positive regression on old dispatch; focused Ruby/Go and
syntax checks; independent final review of committed complete series before long
VM/package checks; exact deployed package disposable archive/revive; normal
Retry of the reported receipt. Local archive success and pending Git status
remain distinct. Default-branch integration needs separate explicit direction.

## Queued worker status correction

The packaged restart/Retry scenario exposed a second defect: systemd may load
the new transient service before its start job executes. A live isolated
systemd reproduction reports LoadState=loaded, ActiveState=inactive,
SubState=dead, Job=<nonzero ID>, ExecMainCode=0, ExecMainStatus=0. The portal
currently misclassifies this as failed and can invalidate worker authorization.
Read the systemd Job property and retain running for this queued state. Once
the job disappears, inactive/dead remains a real failure, including cancellation
before ExecStart. Keep activation, execution and completion semantics unchanged.
Include actual ActiveState/SubState in terminal diagnostics. No grace timer,
new receipt field, schema change or retry bypass is needed.

Quick verification covers queued -> activating -> running -> exited, and
cancelled/pre-exec failure, through receipt reconciliation. The existing real VM
restart scenario remains the integration gate. Review the new status behavior
independently before repeating long verification.

## Completed recovered receipts and display observations

VM6 completed local archival but the test consumed complete status before its
cached currentTarget refreshed. The documented operation GET is cache-only;
fast passes explicitly preserve the sampled target. Keep the terminal result
check strict, then independently wait at most 60 seconds for archived target
publication, retaining file/index integrity assertions and printing full receipt
on failure. Do not change production caching for this fixture assumption.

CI 39063367875 passed restart/Retry with queued-start correction. It then
returned 409 when reviving a successfully retried recovery archive. Source shows
new confirmations reject JournalExpected even on a complete old receipt, after
the old journal has been removed. Add a focused dispatch regression for a new
revive after completed recovered archive. Historical expected-journal flags may
not block a new confirmation when the old receipt is complete and fresh journal
inspection finds none. Failed/paused receipts and real pending journals remain
fenced. Fresh target validation is unchanged. No receipt rewriting or schema
change; older readers retain their refusal until upgraded. Preserve earlier
completed receipts as readable history. Regression must fail on original code;
review new production boundary independently before another VM run.

## Native continuation: changed deployed baseline (2026-10-18)

The coordinator granted our existing reservation, then rejected the original
machine preparation before activation: baseline_changed, prepared catalog changed.
Selected package is vzmvzl9wjb3rsnzyx79m4hhxvw7yqlv4; runtime master is
679273d5369a20b68888397c27c813cece48d59f, configuration master is
5b83070fcda64f12bcf18c6f40cc5a0ccc6da774 and workspace master is
e7e072c137c11ba78dec6a6987c1a9e5f7cb77dc. Preserve all integrated startup
reporting, lead policy, repeated-member and stale-catalog recovery behavior.

Lead owns this bounded continuation (roster null). Rebase the four existing
archive commits onto runtime master; preserve the old exact reviewed refs and
immutable receipts. No reimplementation or new feature. Rebase/consolidate the
one workspace nested-runtime pin and one configuration channel pin onto their
current defaults, selecting the new exact published runtime. Keep extension,
Codex protocol, sibling inputs and follows relationships unchanged. No migrations.
Any substantive conflict or unproved compatibility change returns to affected
independent review; do not silently change the accepted behavior.

Record range-diff/patch identity and full final branch inventory. Run focused
CLI/worker/completed-receipt checks and composition/syntax checks. Independent
review covers interaction with the changed startup/lifecycle baseline and final
consumer/history ranges before longer packaged/VM/composed verification. Reuse
only checks with exact derivation and input proofs; changed runtime builds need
fresh applicable evidence. A fresh Luna/low watcher owns each long check batch.

Prepare fresh snapshots with checksummed new evidence, quote existing actual
user deployment direction, and refresh the two existing jobs under the same
owner/reservation and dependency. No activation replay or new reservation.
After successful ordered system/profile activation, verify live identities and
disposable packaged browser archive/revive, then ordinary Retry of the exact
original Ubuntu archive receipt. No merge approval, reboot, session closure,
receipt editing or reservation release is authorized.
