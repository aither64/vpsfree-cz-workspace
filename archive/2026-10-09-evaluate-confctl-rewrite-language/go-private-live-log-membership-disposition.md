# Live logger membership disposition

Lead accepts architect0's stable membership/admission contract for LT-LOG.
This settles the private quiescence boundary, not mutable Ruby array concurrency
parity or existing Engine.logText/Process/public integration.

After successful synchronous raw Write and Flush, snapshot readers in
registration order. Before each callback, admit that token only if active,
record its inflight operation and invoke synchronously outside membership/raw
ownership. Detach marks inactive, removes it and joins callbacks already
admitted; a snapshot token detached before admission is skipped. Attach after
snapshot starts receiving on the next Write and does not extend the current
traversal. Reached raw/flush/reader errors and prior bytes/reader effects remain
visible with exact source order; no replay, repair or worker.

Different Writes may still notify outside raw-write order. Do not add a global
FIFO, dispatcher, second raw lock or library cancellation/worker to impose an
unrequested ordering. Actual raw write+flush serialization belongs to the
existing raw provider and its later error-returning imp3 seam; the new private
owner must not pretend the old void writer propagates errors.

Self-detach/Stop from inside the same admitted reader callback is unsupported
because quiescence would wait for itself. State this finite caller precondition
in owning API/invariant comments and tests; actual LiveView callback is only
FeedLine. Do not infer goroutine identity or build a reentrant lock framework.

Accepted planned split is two separately useful NEW-file units: LT-LOG
live_log.go/test from exact reviewed6fe; then LT-TERM live_terminal.go,
live_terminal_linux.go, their tests and owning NOTICE after exact reviewed
Basic scalar/native helper plus view/bar/measurement dependencies. Existing
source remains frozen; actual logger/Process/Engine/per-family resize-error/
header/color/SSH/public integration is a later explicit imp3 handoff.

Preserve exact second COLUMNS getter after row evaluation and the accepted
separate family environment rule. Complete brief must retain all seven actual
caller observation/cleanup/error points and cooperative resize limits, no
inferred child cancellation. No new private material decision remains from
these dispositions; release sole complete design when finite guards/readback
are satisfied. Planning selects no implementation/check/native/TTY/provider/
signal/clock/host/portal/state/lifecycle or other-owner WIP/held79393 action.
Session open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
