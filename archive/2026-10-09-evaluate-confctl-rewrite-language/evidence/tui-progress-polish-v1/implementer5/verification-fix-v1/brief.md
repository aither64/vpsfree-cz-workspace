Two-test verification correction at isolated detached 9a4bf228.

The adapter test assumed OS stdout/stderr read partitions. Preserve the exact raw capture/status/wait and missing-spawn assertions. Observe actual native log writes through existing engineLogOps.Write. Validate exact frame identity/prefix/LF, per-stream payload conservation under only the existing optional terminal-LF transformation, and Running/output/Finished order. Scripted frame cases validate the finite test oracle against joined/split/interior-LF/interleaved output and malformed/lost/duplicated/reordered frames. No production seam or scheduling change.

The kexec helper ignored self-SIGTERM send failure and immediately exited31. Check Kill failure; after successful send, wait in syscall.Pause until actual signal termination, without sleep or an explicit passing exit. Keep parent WaitStatus assertion unchanged.

Only these two test files may change. Initial verification is gofmt and whitespace only; no compile/tests. Original assembly/config and first package/hosted failures stay untouched. Root selects quicks, commits and review. No migrations, user documentation, runtime policy or production behavior change.
