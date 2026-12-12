# Shared owner integration (already sent to root)

Imp0 alone edits cli.go: `e.HealthCheck(inv, os.Stdin, os.Stdout, os.Stderr)`.

Imp3 alone edits deploy_process.go: preserve worker admission/refusal and scope,
then call the same existing plan/process binding as follows:

```go
result, err := attempt.runHealthPresented(HealthPlan{Machines: scope, Checks: checks, Workers: *workers}, health.Deps{}, func(ctx context.Context, _ string, argv []string, data []byte) (Result, error) {
    return ops.Run(ctx, argv, data, nil, true, nil)
}, out, stderr)
return result.Report, err
```

Observed applied by imp3 during source authoring; implementer2 did not edit the
shared files. The health PTY test calls deployOperations with explicit stderr
and therefore checks this actual production RunHealth closure after assembly.
