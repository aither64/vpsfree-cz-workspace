# Deployment invocation timing source handoff

SOURCE_READY, unstaged over d9d22e5. Only internal/core/deploy.go,
deploy_process.go and NEW deploy_timing_test.go changed. Presentation, original
deployment/control/PTTY fixtures and other-owner paths are untouched.

Seven callback-local beginTiming/defer pairs observe actual QueryTarget
(Status checks), Copy, Activate, ActivateWithRollback, SetProfile,
SetCarriedProfile and RebootAndWait. No enclosing deploy, view or WithActivation
phase; no per-path timer. Reboot retains its actual polling/no-wait body.
The existing commandInput reader is wrapped once with e.timedPromptLine before
initial confirmations and passing it to Operations. Existing choice code still
calls the same line; rendering, view suspension and forwarded child input are
not measured or changed. Engine clones retain the invocation ledger. Shared
health round timing belongs imp2, so no duplicate deployment health timer.

New TestDeployTiming* deterministic cases use existing deploy dependency seams
and an invocation-local fake clock: actual copy/activation/profile callback
start/end, nil ledger, ordinary nonzero/error/cancel identity, status query
success/error and partial result, rollback admission-error closure, reboot
nowait/poll/sleep/cancel lifetime, initial and operation choice reads sharing
the same buffer, invalid/queued answers, EOF/refusal/read-error/cancel with no
later effects. Existing rollback join, prompt and operational tests remain.
No new harness, execution/retry/transport/argv/parser/log/effect policy.

Declared Go1.26.5 gofmt0/.022s and tracked whitespace0/.011s. Git no-index
new-file whitespace check returned native1 with no stdout/stderr diagnostics;
that result is preserved, not relabeled as0. A direct new-file trailing-byte/
final-LF check separately passed0/.072s. Exact argv/CWD/environment/status/
duration/source hashes and complete streams are retained by each receipt.

NO compile/core tests/PTY/race/vet/product/Nix/build/network execution. New tests
are authored, uncompiled and unrun. Root batches compile and focused quicks once
all owners freeze, then owns committed review/monitored acceptance. Suggested
quick: ^TestDeployTiming. Retain existing delivery/presentation policy selections.

Shared footer coordination: lead assigned imp1 the single
buildStatusDeliveryFixture.run exact splitTimingFooter/raw-retention adaptation.
Deployment f.run delegation stays unchanged; no duplicate stripping, compat
oracle edit, opt-out or unrelated helper change. Product prose/state/portal is
lead owned. No public API/SDK/dependency/protocol/state change or migrations.
No staging/commit/ref/history/configuration/cache/roster/delegation/lifecycle action.

Session OPEN:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
