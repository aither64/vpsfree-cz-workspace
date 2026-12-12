# Released helper Phase B first compiler batch

The exact live root4 application is separately retained in application-receipt.json.
The frozen source714/modes equal the accepted Phase A e424f367 manifest and
audited scratch. Base448cca5 and all heldhelper25 remain exact. No application
source correction or format write is allowed in this operation.

operation.py enters nix develop path:<source> --no-write-lock-file, from the real
confctl worktree, and runs run.py. Source/modes/live index/HEAD, support and all
flake/Gem/toolchain inputs are checked before and after. run.py rejects inherited
Rust injections, uses an explicit compiler environment allowlist, TZ=UTC,
CARGO_INCREMENTAL=0, CARGO_BUILD_JOBS=2, and a uniquely absent target-fresh.
Rust/Cargo must be the pinned1.95.0; this is not the unrun1.88MSRV gate.

Commands: locked all-target check with verbose/JSON; on success locked all-target
testcompile verbose/JSON; on success prove native harnessfalse fixture cfgtest
without --test/libtest main, then locked all-bin build verbose/JSON. Prove all
five product artifacts and actual linked product rustc invocations without test
cfg, reusing earlier invocation receipts inside this same fresh-target batch if
Cargo marks the build stage Fresh. Never run these executables.

List ONLY the exact ignored record-only test with --exact --ignored --list,
never execute it. Run the22ordinary exact lib tests individually, require each
native0 and one exact test pass. The names come unchanged from focused-tests.json.
Compilation/fixture gates withhold dependent build/runtime rather than use any
cfgtest workaround. Native build/test failures remain failures. fmt --check and
actual current-crate all-target Clippy -Dwarnings collect diagnostics even when
the earlier gate fails; no source edits or retries. Raw streams and every native
stage are retained. Parent reads all outcomes and routes helper findings owner1.

No JSON7/codec21/watchdog6/TLS/original/native/channel/service/Nix suites,
actual1.88 build, advisories, package/notice-closure acceptance or distribution
qualification. No Git/source expansion or automatic next batch. Ruby default
and incomplete rewrite remain. Earlier startup/audit failures stay immutable.
