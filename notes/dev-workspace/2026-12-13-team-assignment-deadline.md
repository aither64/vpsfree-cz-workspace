# Retrying an assignment after a history lookup timeout

At dev-workspace `3ef0edf7`, `dev-session team assign` could report
`context deadline exceeded` even with the recipient idle. The final
RPC varied across attempts. The recipient check and delivery each have
a ten-second window in `portal/internal/teamruntime/runtime.go`.
Extending the shell timeout leaves those limits unchanged.

Keep the original message ID, exact text, sender, recipient and options.
Retry through the selected package after a quiet interval. Check for a
turn receipt and avoid a second assignment while delivery is uncertain.
The [snajpagent integration](../../work/2026-12-11-snajpagent-portal-integration/state.md)
received its original turn receipt with process-local
`GOMAXPROCS=8 GOGC=300` on the CLI after several timeouts. The cause
remains unconfirmed. Keep the service configuration unchanged.
