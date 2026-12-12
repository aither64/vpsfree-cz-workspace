# Fixed32 dependency and evidence gates

The exact stage inventory and argv are in compiler-operation-proposal.json;
the maximum32 counts only its direct invocations, not compiler/build/test
descendants or an outer launcher. Actual stage native outcomes require raw
owner/spawn/PID/starttime/pidfd/wait tuples, decoded status and retained file extents after the direct wait and local
flush/fsync/close. Those extents do not prove producer EOF, descendant or sink
closure; later growth or a mismatch remains an evidence gap.
An evidence predicate is a separate Boolean with reasons, never a native stage.

Stages1–4 are independently attempted once. Exact pinned version stdout and
empty stderr are required; file identities remain separate prerequisites.
Stages5,6 and32 require all four version predicates. Fmt native0 requires empty
streams. Fmt failure does not block check or Clippy; its diagnostics remain.

Stage7 requires stage6 and version gates. It compiles all targets without running
them. Both harness-free standalone fixtures require fresh actual Cargo events,
linked artifacts and cfg(test) without --test/libtest. Failure of compilation or
its artifact predicates skips stage8 and every later list/unit stage. The22 old
unit passes cannot qualify changed source. No standalone fixture is executed.

Stage8 requires stage7's real fixture artifact gate. All five product events and
linked normal rustc/library proofs require no --test or --cfg test. Product events
may be fresh from stage7 if their actual link output/raw command is crossbound;
no previous operation's executable substitutes. No product is executed.

Stage9 requires versions/check/no-run/artifact/build gates. It lists the inherited
one exact ignored selector with --exact --ignored --list. Exactly1 listed test,
zero execution. The ignored native HTTP recording test is never accepted/run.
Its list predicate failure is retained; independent ordinary selectors may still
run after stage8 because the ordinary corpus does not depend on listing success.

Stages10–31 use the unchanged focused-tests.json order, one selector per command,
with --lib --exact --nocapture. Each requires native0, one exact named “ok”,
“running 1 test”,1 passed/0 failed/0 ignored. Zero matches cannot pass. Earlier
ordinary failures do not suppress later independently eligible ordinary selectors.
No unfiltered test invocation or new test/corpus/expectation is proposed.

Stage32 is independent after version gates even if a prior format/compiler/test
predicate fails, only while direct custody/publication is complete within that file-extent limit. It requires
strict actual direct cargo-clippy argv ending -- -D warnings, native0, successful
JSON build-finished and the actual current “Checking confctl v3.0.0 (new source)”
line. Dependency-only/Fresh/Finished is insufficient. Rendered commands stay raw
and attributed. No clean/retry/flag workaround is allowed to manufacture Checking.

Any constructor uncertainty, ECHILD/mismatched tuple, uncached post-reap failure,
lost handle, cancellation, unexpected exception or receipt/read failure enters
permanent HOLD and prevents every later command. Cached raw terminal proof
remains known if subsequent decode/publication fails; it never licenses a second
wait. Normal complete native nonzero remains FAILED with skipped dependents;
it does not alone imply ownership failure. Preserve diagnostics and route source
findings to lead/owner1; do not fix, suppress, format or retry automatically.
