# IT-F1 SOURCE_READY

The seven owned Go paths are frozen, unstaged. Exact file SHA256/blob/mode and base/index bindings are in post.json; pre.json records immutable preimages at45d7b9089589a5187bf39b20556a4b8ba8d96584. source.patch and inverse.patch include both new command tests. No raw source snapshot or cache was added.

Main delegates to MainWithExitPolicy with nil policy. Its one outer finalizer is registered before parsing, resolves the executable status once after existing cleanup, and only then freezes/writes an admitted timing report to original stderr. Both actual command entrypoints use their private signalExitStatus helper at this exact boundary and no longer remap after reporting. Existing signal channels/receiver/cancellation and normal1/prototype130/143 policies are retained. No timing ledger or SDK change.

Authored TestInvocationTimingSignalExitStatus in both command packages covers empty/nil channel, SIGINT/SIGTERM, prior0/7/130/143 and one-consumption behavior. TestInvocationTimingMainExitPolicy covers sole resolver/sole footer ordering, resolved1/130/143, ordinary130/143 without false canceled classification, contextual cancellation, nil policy, early/excluded paths, and successful init log cleanup visible before resolution. It replaces stderr inside the resolver to prove the final report still uses original stderr. Existing report-write failure test adds130/143. Existing direct-Main tests/helper remain unchanged. These are exact shared-policy tests, not real OS signal-delivery evidence.

Only declared static checks executed: Go1.26.5 gofmt native0/0.016s; scoped tracked git diff --check native0/0.011s; all-seven-file UTF-8/LF/trailing-whitespace check native0/0.001s. New-file git diff --no-index --check returns native1 because --no-index implies --exit-code for the new-file delta; both diagnostic streams are empty. Those receipts are retained, not relabeled native0. Earlier formatting/check receipts are preserved too. Exact argv, environment, durations and raw streams are adjacent.

No compile, Go tests, PTY, race, build, network, index/stage/commit/ref or lifecycle action. HEAD/index and imp5 retention_delivery_linux_test.go hash are unchanged. No material deviation. Root owns combined focused checks, ordinary correction/folding, review disposition and later both-binary/both-signal acceptance. Suggested root-selected quick: go test ./internal/core ./cmd/confctl ./cmd/confctl-go-prototype -run '^(TestInvocationTiming|TestRetentionDelivery)'. No run claimed. Session OPEN.

Patch SHA256: 75f1f9037e34e8d1f8a7a994790f0a7cba0e7d9199b5b89bb456fad3ed1a5460

Inverse SHA256: 91a429e7e46d371faf5a433dd0147854a6c12592fa3143502b00fb3523559282

Owned paths:

- internal/core/cli.go
- internal/core/invocation_timing_cli_test.go
- internal/core/invocation_timing_test.go
- cmd/confctl/main.go
- cmd/confctl/main_test.go
- cmd/confctl-go-prototype/main.go
- cmd/confctl-go-prototype/main_test.go

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
