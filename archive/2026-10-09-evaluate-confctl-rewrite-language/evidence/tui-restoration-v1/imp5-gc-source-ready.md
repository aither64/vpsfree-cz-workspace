# GC live view source handoff

SOURCE_READY for root integration checks, 2026-10-16. All six owned paths are unstaged in the shared confctl-dependencies-assembly worktree. No staging, commits, refs or other-owner files changed by imp5.

- generation_gc_adapter.go: real TTY openLiveView semantic feed; original stdout/stderr admission; per-host and aggregate arbitrary-precision observed deletion counts with unknown totals; stable task rows, raw Result/error-selected success/failure/incomplete states; final stats, idempotent close, existing text fallback. No raw-log tail or blanket cancel callback.
- generation_gc.go: one optional typed gcTaskView lifecycle/failure seam; Begin failure prevents execution; exactly one End(Result,error) after successful Begin; each active child has its own cancelled context and joined Failed observer. Existing synchronous feed precedence and pool/join policy remain. Distinct execution/capture primary errors precede asynchronous view failure; view cause replaces cancellation only.
- generation_mutation.go: the single factory call now passes its existing stderr, shared by remove/rotate. No mutation/retention changes. Direct CollectGarbage forwards its original stderr as well.
- generation_gc_adapter_test.go: only required explicit stderr arguments added.
- generation_gc_live_test.go: deterministic huge/unknown/concurrent counts, actual result versus misleading summary text, signals/incomplete/unstarted states, first cleanup error/idempotence, prefailed/Begin refusal, exact End data and primary error ordering, task-owned cancellation and real observer-join barriers.
- generation_gc_live_linux_test.go: production Main/direct/remove/rotate GC with confined SSH effects, blocked FIFO gate, pre-completion visible output/count assertions, resize, nonzero/retained-log effects; each original output independently redirected and CONFCTL_TTY=0 admission checks.

Actual checks: declared gofmt -w/-l, scoped tracked whitespace and explicit six-file static source/whitespace checks all native0. No core compilation/test body/vet/PTY execution while other source owners were editing, per root instruction. These are authored tests, not passing runtime acceptance.

The optional-interface refinement is recorded in the accepted TUI design. No worker-pool or parser edits. The initial git diff --no-index --check /dev/null new-test-file receipt is native1 with both streams empty (the new file differs); it was retained, not rewritten to native0. The later explicit whitespace check is native0.

Root quick suggestions after all owners release source:
- go test ./internal/core -run '^TestGenerationGC(Reached|Normal|Failures|Task|Registry|Registration|Worker|Ordered|Parent|Progress|Live(Rows|Result|Concurrent|Task|Failure))' -count=1
- go test ./internal/core -run '^TestGenerationGCAdapter' -count=1
- go vet ./internal/core

After committed independent review, root watcher selects actual production PTY tier:
- go test ./internal/core -run '^TestGenerationGCLive(ProductionTTY|AdmissionUsesBothOriginalStreams)$' -count=1 -v

Please include the finite new GC adapter labels/summary strings in the main prose pass. Project-facing terminal documentation remains with imp0/root. No public API, dependency, persisted state, process route, parser, removal, worker admission or ordered join-policy change. Session remains open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
