# Required finding mapping

Authority: the full source assessment at design.md:7865–8013, retained in
finding-authority-excerpt.md, plus the lead's bounded v2 source-correction release.
V1 remains historical, source construction not accepted. The full v1 audit is
reused; only the following correction delta needs focused readback.

| Finding | V1 counterexample | V2 candidate correction and source coverage |
| --- | --- | --- |
| UI01-SOURCE-01 | A 35-column decimal prefix can consume a 32-column tail; row IDs disappear below 40; final omitted rows lack IDs. | model.rs source_label encodes the full u64 in at most 13 base 36 digits plus @, without a registry. Tail /o or /e prefixes occupy at most 17 ASCII bytes including space. live.rs tail_line and task_label reserve up to six message columns, keep full keys or omit them wholly with an ellipsis, and mark clipped content. Counts may be omitted when necessary; a marker and full final summary make the loss explicit. mod.rs summarizes final-selection omissions and shortened rows with key/full decimal ID/description/outcome/counts. Bounded source metadata follows retained tail eviction so unregistered output can receive a source-only missing-description association; it creates no row, task state or host mapping. Focused sources cover two tasks at 32/39/40, full u64 keys, no color, tiny fallback, omitted/shortened rows and unregistered output. |
| UI01-SOURCE-02 | Arbitrary description/tail or a path prefix can satisfy flattened-frame substring coverage and suppress a real final locator. | mod.rs removes the extra reconstructed frame and all substring retention logic. Each retained model log record is formatted once in its existing finalization traversal and passed through required(stdout); no string/path deduplication or missing-only paint state is added. Shared paths remain distinct by native TaskId association. A new unrelated-description/tail exact-label plus false-prefix case and expanded shared/clipped case require each final summary exactly once. No raw log or full header replay. |
| UI01-SOURCE-03 | Lossy/native control paths are erased, overwrite lines or differ between header and final text. | mod.rs display_path borrows native Unix path bytes, emits one quoted single-line escape representation and is the only path formatter at both locator sites. The encoder preserves printable Unicode and escaped invalid bytes without normalization; quotes/backslashes/control sequences remain distinguishable. live.rs renders the complete header locator or Log: …, rather than a partial renderer-owned key/escape sequence. Unit and capture regression sources cover literal backslash versus LF, CR/tab/ESC/NUL/DEL, quotes, wide/combining text, C1/line/bidi controls, nonUTF8 bytes, literal replacement character, shared paths and clipping. The child Sanitizer is unchanged. |

The compact source key is an exact encoding of existing TaskId, not a new
ordinal, producer ID, host mapping or native-child claim. At full u64 range a
bordered 32-column tail has 30 interior columns: its longest 17-column prefix
leaves 13 message columns including any clipping marker. Failed task rows keep
their full key and host text at 32/39/40 in the proposed source case. Physically
smaller layouts can omit fields; final associations remain available subject
to the existing required-output error policy.

For unregistered output, source metadata is attached one-for-one to completed
tail fragments and the existing current source, with the same eviction/row cap.
The final metadata-only association reports existing TaskId/stream and an absent
description. It does not call TaskStarted, contribute task totals, infer
pending/running or replay message content. This closes the tiny-layout source
case without a public registry or an additional source/API boundary.

Body and inverse ledgers are literal text identities. Corrected helper/renderer/
finalization expressions are excluded or explicitly normalized; equality of
surrounding code does not prove correctness of a new layout or path encoder.
All regression sources remain unparsed/unrun. No acceptance or native/PTY claim
is inferred. The source-only packet preserves current outcome, timing, input,
stream, spool/ack/replay/park/checked-finish owners and unchanged interfaces.
