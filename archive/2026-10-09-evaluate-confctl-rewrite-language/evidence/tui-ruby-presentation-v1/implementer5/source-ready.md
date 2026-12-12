SOURCE_READY — GC Ruby presentation correction, 2026-10-17

Owned changes, all unstaged:
- internal/core/generation_gc_adapter.go: e.liveHeader binds actual command/log metadata; a single host is the typed Target, multiple hosts are compact Detail. Host rows set Target=true for the shared yellow label. Final deletion and host-state stats keep their content without the Observed prefix.
- internal/core/generation_gc_live_test.go: existing state/count checks additionally preserve Target through lifecycle; a bounded real-model GC presentation check observes plain versus color, unknown counts, shared state palette, sanitized child output and bordered log slots above progress at80x24.
- internal/core/generation_gc_live_linux_test.go: preserve all original Main/direct/remove/rotate/nonzero/stream/FIFO/retained-raw-log/effect barriers. Add an always+NO_COLOR case, child ANSI normalization observations, compact command/operation/target/log context and pre-release raw/plain capture logs. Original no-color cases remain.

Actual checks: declared gofmt parse/format, format listing, scoped whitespace, and static protected-source/contract checks native0. Exact argv, selected environment, CWD, duration, status and separate streams are adjacent; source-ready.json binds the three source hashes. Compact patch: owned-patch-final.stdout. All files remain unstaged.

No Go compilation, core test body, vet, PTY, build, network, Nix, dependency/cache, staging/ref/history or lifecycle action was executed. Static verification preserves generation_gc.go, generation_gc_workers.go, generation_gc_progress.go, generation_mutation.go and generation_gc_adapter_test.go; the existing lifecycle/failure/observer tests are unchanged. No task/interface/pool/parser policy change; NO MIGRATIONS.

Suggested deterministic checks after root all-owner freeze:
  go test ./internal/core -run '^TestGenerationGCLive(TypedPresentation|RowsCount|ResultSignals|ConcurrentCounts|Task|Failure)' -count=1
  go test ./internal/core -run '^TestGenerationGCAdapter' -count=1

Root-monitored production PTY selection after committed review:
  go test ./internal/core -run '^TestGenerationGCLive(ProductionTTY|AdmissionUsesBothOriginalStreams)$' -count=1 -v

Public prose and complete UI/layout/color/scrollback acceptance remain imp0/root-owned. This packet contains authored observations, not a runtime acceptance claim. Session OPEN.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
