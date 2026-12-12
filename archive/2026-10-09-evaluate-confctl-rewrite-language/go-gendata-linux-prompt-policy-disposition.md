# Linux prompt design policy disposition

Continue the existing architect0 sole-file design assignment. This records
lead decisions for the reported source findings; it authorizes no application
edit, test, native/provider operation, acquisition, extraction, or public use.

1. Select the explicit io-console0.9.4 alternative termios raw mask, followed
   by intr:true BRKINT/ISIG/OPOST and VMIN1/VTIME0. Lead inspected actual
   nominated console.c set_rawmode. Preserve every field outside the exact
   source mask. This is an intentional supported Linux flag policy; the
   installed HAVE_CFMAKERAW branch remains unproved and can differ. Basic's
   mask and no-fallback behavior do not transfer. Record the exact added flags,
   source path/hash, notice obligations and native comparison limit.
2. Select one snapshot/apply/read/restore attempt per Character on the stable
   original fd0 object. Lead inspected actual ttymode: failed first read-fd
   mode application resets that slot to -1 and can cause another snapshot/apply
   through the same object's write-fd selection. We intentionally omit that
   duplicate application after failure. A transient first failure can therefore
   produce a different result, ioctl count, timing and restoration sequence.
   Retain the already accepted acquired-snapshot restoration after attempted
   application. Whole selected-result ENOTTY falls back once through SAME-input
   getc, including consumed-first-character/restore-ENOTTY/second-character
   consumption. Other restore errors retain ensure precedence. No inferred
   retry, upfront isTTY shortcut, second reader or alternate input descriptor.
3. Authorize narrowly source-only in-memory reading of the already nominated
   ordinary fixed Ruby3.4.9 archive
   /nix/store/h459yblgc82az0vy3brjh5wc1452f8fw-ruby-3.4.9.tar.gz,
   exactly22456968B/SHA2567bb4d4f5e807cc27251d14d9d6086d182c5b25875191e44ab15b709cd7a7dd9c.
   Verify its current ordinary descriptor/full bytes before reading. Select
   io.c/getc and only direct UTF8 encoding/helper owners needed to establish
   candidate grouping and unread suffix. No extraction writes, loading,
   execution, acquisition or broad provider census. Record actual archive
   member names/full member hashes and source reasoning in the sole design.
   If unavailable/mismatched, stop that access and name the unresolved source
   gate; do not substitute Basic's strict decoder or create an oracle.
4. Select the proposed narrow shared input-wait prerequisite design: NEW
   internal/core/input_wait_linux.go/test and minimal existing Basic owner/test
   edits, followed by a separate native prompt capability/test/NOTICE. Paths
   are relative to the confctl module root. The shared owner owns only acquired
   pipe/notifier and context-aware byte readiness/stop/join/owned closes; each
   consumer keeps decoding, termios, fallback and final error presentation.
   Do not turn it into a generic terminal/backend/syscall framework. Exact API,
   partial acquisition and close-once behavior must be settled in the brief.
5. Accept the named Basic cancellation correction: after its one cancellation
   Wake attempt, the notifier closes only its OWNED write endpoint even when
   Wake failed, so ordinary pipe HUP supplies readiness. Record Wake and close
   errors separately; join before restoration and remaining read-end close;
   write-end closes exactly once. Normal non-cancellation cleanup still closes
   owned endpoints after join/restoration. Preserve Basic acquisition before
   raw/start after raw, strict decoder and joined error presentation except
   this explicitly changed cancellation resource timing/error placement.
   Tests must demonstrate failed-Wake/HUP progress, close errors, races between
   stop/cancel, partial acquisition and both real consumers. Stable owned pipe
   lifetime is a precondition; mocked failure of a close that leaves an endpoint
   open cannot establish a universal unblock guarantee. Borrowed fd0 is never
   closed, duplicated or mutated for cancellation. No successful native
   restoration or finite termination of arbitrary borrowed callbacks is claimed.

The shared prerequisite changes an accepted source boundary and requires its
own committed focused checks and independent affected-lane review before the
native prompt consumer. Current LT-TERM work is exclusive and remains untouched;
future exact dependency/base selection is a separate lead implementation
assignment after its reviewed handoff. No concurrent Basic edit is authorized.
Prompt preserves first operational cause including reached context, inner
restore precedence and outer acquired-restore precedence. Sole wake/owned-close
failure refuses success. Neither shared helper nor prompt recovers an Ask cause
discarded by unchanged auth.answer redaction/context policy. Actual public
SIGINT/status classification remains a separate imp3 composition decision.

Record these explicit differences and native/original/PTY/configuration/package
gates. G2C-H1 remains open; full29 is not ready. The sole NEW source-design
document remains architect0's only writable output. Session stays open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
