SOURCE_READY — IT-F2, one test file

Base core45d7b9089589a5187bf39b20556a4b8ba8d96584/treeec4c3421ffd52627ceace86c0bd66381d2df6dd8. Read complete invocation-timing-design.md and review-report-v1.json, verified current/env/native/saved implementer5 Sol/xhigh/workspace_write. Required guidance read/reused; session remains OPEN.

Only internal/core/retention_delivery_linux_test.go changed. run now uses the exact shared splitTimingFooter parser and retains original body stderr, native rawStderr and validated terminal timingFooter separately. Each existing caller explicitly checks expected timing admission and exact completed/failed exit status while keeping all prior body/output/effect assertions. Help, unknown option and invalid integer are excluded; invalid-filter syntax reaches the admitted handler and requires failed exit64 timing. Selected success, refusal/EOF, partial deletion failure, GC failure and no-work cases all assert the raw body+footer identity. No original if-condition assertion was removed/rewritten. Child/deletion/GC fixture scripts, join traces, log retention, inherited terminal/signal/geometry helpers unchanged.

New helper/result types are private tests only. No production/shared-helper/tests-compat change and no parser copy or generic Timing stripping. Nine old tuple bindings now read the named result body. Retention fixture's other live-test consumer only uses unchanged inherited terminal/command helpers.

Executed declared1.26.5 gofmt, clean format readback and scoped whitespace: native0 with separate argv/env/CWD/status/duration/streams. Scoped staged diff empty. No compile/tests/PTY/race/Nix/build/network/stage/ref/commit/lifecycle action. First independent finding was static; no runtime pass/failure for this remediation is claimed.

Exact before/after bytes and JSON hashes, full-index binary fix.patch and static receipts retained here. Root selects go test ./internal/core -run '^TestRetentionDelivery' -count=1 after both narrow fixes freeze, then owns acceptance/commit/review disposition. Prior reviewed source and failures remain historical evidence. No migrations.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
