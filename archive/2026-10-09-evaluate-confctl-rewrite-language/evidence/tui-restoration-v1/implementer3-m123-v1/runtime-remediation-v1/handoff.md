# Deployment health PTY fixture remediation

SOURCE_READY, unstaged over committed96957f2b. Only
`internal/core/deploy_health_live_linux_test.go` changed. The companion
`deploy_live_linux_test.go` is unchanged from the reviewed candidate.

The authorized continue diagnostic reproduced status1 after both machines had
completed copy, activation and profile. Its terminal transcript ends with
`error: second.healthChecks: missing evaluated field`; requests are exactly
`fail\npass\n`. The first fixture machine had checks, but the later machine
omitted the evaluated field entirely. The existing schema decoder rejects that
missing field; an explicit empty check list is the intended no-check input.
Abort never reaches that machine's health planning, explaining its prior pass.
This is a fixture gap, not a production HealthContinue or status-mapping defect.

The minimal correction gives the second machine an explicit empty
`builderCommands` list. Expected codes0/0/0/1, exact retry subsets/counts,
summary-before-choice, quiet prompt resize, request gating, partial/later effects
and retained raw-log assertions remain unchanged. Failure-only diagnostics now
retain up to32KiB per transcript/result/trace/effects/requests/log item, including
log-read errors, before fixture cleanup.

The original acceptance-native-v2 failure and new imp3-m123-diagnostic-v1 failure
remain unchanged. The diagnostic completed status1/10.780s (test case0.69s).
After correction, the single authorized full health-choice focused regression
completed status0/13.329s (package duration in paired stdout), using declared
Go1.26.5. Final gofmt and owned whitespace also passed. Complete argv/CWD/status/
duration, environment-file binding and paired streams remain under the unique
imp3-m123-diagnostic* labels; SOURCE_READY.json records exact source/stream hashes.

No production/API/other-owner edit, staging/commit/ref/history/network/lifecycle
action, race, vet, full PTY batch or product execution. Root owns ordinary fold,
direct inspection and monitored acceptance. Session remains OPEN.
