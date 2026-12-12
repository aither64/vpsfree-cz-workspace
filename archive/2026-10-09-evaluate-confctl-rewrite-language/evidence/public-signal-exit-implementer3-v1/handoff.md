Staged public signal exit compatibility correction

HEAD remains 81f853ffe8afa9e31681617f7f0b101538a47ccc; only cmd/confctl/main.go and
internal/core/log_process_error_test.go are staged. No commit was made.

The wrapper returns 1 when its own signal relay received INT or TERM, after
core.Main returns. The relay, send-before-cancel order and no-receipt default
remain unchanged. The existing log cleanup fixture now checks successful
forwarding of 0, 1, 7, 23, 64, 130 and 143 as well as cleanup-error precedence.
This does not expand extension status admission or classify child status as a
parent signal.

Formatting and working/staged whitespace passed. Focused Go execution/vet is
PENDING: root should launch watcher-quicks.sh through its fresh watcher because
cold compilation duration is uncertain. The script uses declared Go1.26.5,
offline module selection, one owned temporary cache, separate whole streams and
native statuses, and removes only that newly created cache on exit. No suite,
race, Nix, build or VM was launched. No temporary cache was created by imp3.

Root owns compatibility prose, ordinary commit/hooks, reviewer0 and later
installed signal assertions with imp0's fixture. Keep v6 evidence version-bound;
23passed/1skipped did not prove numeric parity. No state or migration change.
Rollback restores the prior executable mapping without state conversion.

Message ID: aa22e909-1edd-44f0-ad3b-e0ef71c050bb. report_to_lead unavailable; final-message fallback.
Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
