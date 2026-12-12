# Generic workspace integration results

`nix flake check --print-build-logs` passed on committed dev-workspace revision
`5fac4405413069cb71c60056cadb689d92684d1a`. The worktree was clean when evaluation
started. The command ran from 2026-09-11 13:45:43 UTC to 13:48:25 UTC, returned
exit status 0, and took 162 seconds. Nix reported `running 47 flake checks` and
finished with `all checks passed!`.

The focused `host-module-idempotency` VM test completed in 118.52 seconds.
Guest boot output confirmed `Hypervisor detected: KVM`; `/dev/kvm` was available
with mode 0666. The existing Linux 6.18.49 kernel was reused without compilation.

| VM scenario | Result | Seconds |
| --- | --- | ---: |
| Activation, TLS/authentication, stable second reconciliation | Pass | 4.20 |
| Preserve malformed persistent state for repair | Pass | 5.75 |
| Recover interrupted leaf publication and retain legacy state | Pass | 2.41 |
| Renew an expiring leaf through the system service | Pass | 8.63 |
| Replace a mismatched leaf key, preserving CA and password | Pass | 5.03 |
| Serialize concurrent activation and renewal | Pass | 7.62 |
| Configuration switch and rollback, preserving credentials and old pairs | Pass | 37.75 |

The two package variants each passed the Ruby session suite (285 tests,
2737 assertions) and host suite (73 tests, 438 assertions), with no failures or
errors. The package deliberately sets `DEV_SESSION_SKIP_REAL_TMUX_TESTS=1`,
accounting for 12 session and 3 host skips per variant. All portal Go packages,
the provider protocol coverage check, JavaScript syntax, and remaining flake
checks also passed.

This is local build/test timing with dependencies already substantially cached;
it does not establish cold-cache GitHub Actions timing. No failures required
edits, and the test worker made no project-code or live-state changes.

The coordinator subsequently advanced the clean worktree to
`ab4f3dd90aaca4330d656111cf848a95f76cf05d`, a workflow-only binary-cache fix.
The runtime and VM sources tested here are unchanged by that commit. Final
provider pins, package build, CI checks, organization migration, and deployment
are coordinated separately.

Transient complete log:
`/tmp/portal-trusted-host-generic-flake-check-5fac440.log`.
Machine-readable timing and exit result:
`/tmp/portal-trusted-host-generic-flake-check-5fac440.result`.
The logs contain no production credentials.
