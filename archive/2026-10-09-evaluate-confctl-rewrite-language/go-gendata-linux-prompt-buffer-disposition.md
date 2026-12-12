# Linux prompt candidate buffering disposition

Accept the proposed fixed UTF8/no Ruby read-conversion route and reuse the
invocation's existing retained *bufio.Reader without reset, resize or a second
reader. This is a named supported encoding/buffering boundary, not a claim of
Ruby external-encoding, read-conversion or arbitrary native chunking equality.

Lead independently read the exact nominated Ruby3.4.9 archive in memory,
matching22456968B/SHA2567bb4d4f5e807cc27251d14d9d6086d182c5b25875191e44ab15b709cd7a7dd9c,
and ruby-3.4.9/io.c SHA25660eeab9d9ca2649d834065aa8fefbabab98d001e8c88f89627f864474285a92e,
io_getc4728–4832 and rb_io_getc5016–5027. The no-readconv branch inspects the
already-filled buffer: invalid input consumes one byte; NEEDMORE consumes the
initial incomplete buffered prefix, then appends one byte at a time until
valid/invalid or EOF. A later offending byte can belong to the returned invalid
candidate. EOF returns the accumulated truncated candidate, then exhausted EOF.
Do not use Basic's erroring strict decoder or replace malformed bytes.

Select prompt-only candidate classification with the source's UTF8 prefix
conditions and these consumption boundaries at the retained Go reader's actual
fill boundary. Already-buffered Peek is limited to Buffered() and at most the
needed character bytes; no hidden blocking refill through Peek. Shared waiter
owns only readiness/byte access, with no decoding/error translation.
Explicitly specify initial-fill versus existing-buffer ownership so the candidate
owner observes the actual prefix before consumption and preserves unread suffix.
Line/Character/fallback retain this same buffer; per-character mode acquisition
still occurs even when all candidate bytes are buffered.

Record both examples: initial E2,41 returns E2 then41; initial E2 followed by
refill41,42 returns E2,41 then42. Cover valid multibyte split prefixes, invalid
leading/continuation/range bytes, truncated EOF, non-EOF primary errors and the
two ESC-discard callbacks, including EOF at the first discard. Discarded
candidates get the reviewed representation checks without UTF8 admission;
ordinary append retains Ask's exact reached validUTF8/single-codepoint check.

Go/Ruby default buffer sizes and OS read timing can differ; this selection
does not resize an already shared reader to8192 or assert byte parity for
malformed ESC-discard consumption under arbitrary runtime chunking. No encoding
provider census, default-encoding inference, conversion/replacement, oracle or
new private Ask/auth policy. Meaningful finite scripted fill-boundary tests are
required; original pipe/PTY/input/error comparisons remain selected later gates.
Record enc/utf_8.c and any direct owner full member identities already read by
architect. No further extraction/acquisition/native execution is authorized.

Existing sole-file architect output/guards/no-follow creation/readback and
current/native/live saved identity boundaries remain. Preserve the failed
workspace-root current lookup and later exact session-CWD success separately;
no override or reconstructed stream. Session stays open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
