# Linux prompt wait cleanup and fallback disposition

Accept the precise proposed cleanup boundary. One wait scope per echoed Line,
per getch attempt, and a fresh scope only if its SAME-buffer ENOTTY fallback
is reached. No pipe/notifier spans Ask's output Flush. Stop/join each getch
notifier before acquired inner saved-state restoration, then close remaining
owned endpoints. Keep source operation/inner restore errors distinct from Wake
and owned-close errors; pipe/close ENOTTY never triggers HighLine rescue.

If the selected source cause is ENOTTY and owned wait teardown succeeded,
perform one fallback through the same retained input with a fresh wait scope.
If that teardown failed, refuse further input and return the first teardown
cause; source ENOTTY would otherwise have been rescued. This is a named extra
resource-failure difference, preserving consumed bytes and outer Restore while
omitting fallback consumption on failed owned cleanup. A non-ENOTTY operation
or inner restore error remains unchanged over cleanup; source success/EOF plus
cleanup failure returns cleanup. Fallback operation failure beats the earlier
successful cleanup. Acquired outer Restore remains final under private Ask's
accepted precedence. Do not test errors.Is on a joined source/cleanup error
to select rescue. Specify first teardown-cause ordering in the brief and tests.

No source implementation or native operation selected. Existing task/output/
identity/guard constraints, current exclusive LT-TERM and later independent
shared-prerequisite review remain. Session stays open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
