# Follow-up focused checks

Tested checkout: dev-workspace baseline `2b96a3f` plus the current follow-up edits.
Environment: sourced `followup-env.sh` for each command.

| Check | Result | Exit | Elapsed (approx.) | Log |
| --- | --- | ---: | ---: | --- |
| Go focused provider/cold workspace tests | Failed | 1 | 11.1 s | `followup-quick-go.log` |
| Ruby provider sessions | Passed | 0 | 1.26 s | `followup-quick-ruby.log` |
| Browser provider and contract tests | Failed | 1 | 0.33 s | `followup-quick-browser.log` |

The Go output includes:

```text
--- FAIL: TestProviderPreviewUsesIndependentLimitsAndHidesPrivateCatalog (0.01s)
    server_test.go:4389: invalid workspace provider state identity
--- FAIL: TestProviderReservationSurvivesCatalogRemoval (0.01s)
    server_test.go:4389: invalid workspace provider state identity
--- FAIL: TestScopedProviderPauseDoesNotLeaveAutomaticRecoveryFailed (0.01s)
    server_test.go:4389: invalid workspace provider state identity
--- FAIL: TestCreationProviderSurvivesPreparationAndReceiptRestart (0.01s)
    server_test.go:4389: invalid workspace provider state identity
FAIL
go test command exit status: 1
```

The browser output includes:

```text
ℹ tests 14
ℹ pass 12
ℹ fail 2
...
✖ restoring a plan provider reloads its catalog and discards the outstanding default
  TypeError: Cannot set properties of undefined (setting 'providerIntent')
      at Object.restoreManagedCreationDraft (evalmachine.<anonymous>:56:53)
      at TestContext.<anonymous> (portal/internal/web/codex_providers_browser_test.cjs:237:7)
```

Ruby output summary:

```text
11 runs, 64 assertions, 0 failures, 0 errors, 0 skips
```

The check commands completed and their output logs contain the test-runner summaries. The first status-capture wrapper had a shell quoting error after each test command; the `.exit` files above record the corresponding command outcomes shown by those summaries (Go 1, Ruby 0, browser 1). No check was retried.
