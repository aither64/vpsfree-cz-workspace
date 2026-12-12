# TUI operator walkthrough record

The restored view shows operation and machine context, progress, recent output
and the full-log location. Build counts describe observed Nix steps; the build
result determines success. A small terminal reports hidden context and tasks.
Closing a view prints the complete final task summary.

Both original stdout and stderr must be terminals. Redirecting either stream
or setting `CONFCTL_TTY=0` selects text output. `NO_COLOR` affects styling.
The view stops painting while an existing confirmation or retry prompt owns the
terminal. It never reads keys or changes terminal input mode.

The default walkthrough scope is build/status, verified through actual Main
production PTYs before blocked child release. These checks also exercise the
shared deployment build route, multiple groups, resize and terminal restoration.
See production-pty-v1 and final-native-acceptance-summary-v3 for exact revisions
and the source-qualified final result. Health f/r/c/a choices, cancellation,
retained logs and partial effects have separate final Main PTY evidence there.

The installed ordinary normal/prototype real-Nix build cases are prepared in
../tui-installed-acceptance-v1. Their26-case guest run is pending. Successful
local adapter tests do not substitute for that installed result.

The maintained operator explanation is the core repository's
[Live operation views](../../../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-dependencies-assembly/docs/live-operations.md).
Failed or explicitly retained logs remain under `.confctl/logs`; successful
commands normally remove their logs. After cancellation, inspect the retained
log and per-host result before retrying, because completed effects remain.

No fleet command, host activation, live API request or personal operator test was
performed for this walkthrough record. The session remains open.
