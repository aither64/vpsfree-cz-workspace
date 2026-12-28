# Attachment status on tab return

The shared upload component reads the file collection on visible
return, including activation of the managed lead panel. A temporary
missing scope can yield 404. Short lock contention can yield 423,
already quiet. A failed list read displays the server error beside
Retry file status until the two-second automatic retry succeeds.

Use the existing shared warning interval for transport, timeout,
temporary collection, rate limit and service errors. Count failures
of the current visible selection only. An unsuccessful read after
the interval offers the same retry action. Success clears the interval.
Keep 423 pending and permanent denial, invalid input, storage, transfer
and removal errors visible as before. Preserve single-flight, late
result rejection, draft state, authorization and backoff. No new
timers, GETs, writes, status handlers or per-worker work. One scalar
per mounted picker. No API, schema, native, role or worker change.
Bump the matching asset imports, Go dependency and Nix inputs. Reuse
the installed Update helper, verifier, target and native cohorts.
Roll back the serving app and Tasks override together if needed.

Use deterministic visibility, cancellation and repeated time tests.
Check the deployed browser on tab return with a simulated short
collection failure and real recovery. No upload or send. Check Nix
and Go pins, review all four complete branches, run package checks,
switch the user portal under a machine claim, verify processes and
assets and merge via isolated clean targets. Keep rollback packages.
