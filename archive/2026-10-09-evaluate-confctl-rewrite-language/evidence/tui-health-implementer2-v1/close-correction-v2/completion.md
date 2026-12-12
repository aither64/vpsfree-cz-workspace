# Health source final close correction

SOURCE_READY v2; supersedes the earlier author checkpoint only for final source
and gofmt/whitespace bindings. Earlier receipts/diff remain unchanged.

The same five health-owned paths remain unstaged. The narrow scrutiny fix
captures prior progress error before Close: prior progress keeps precedence;
otherwise a late teardown failure joins the body error and teardown cause.
A small health-only close helper is exercised by four deterministic cases:
body-only continues to summary, onError during close retains body, close error
without callback retains body, and prior progress keeps precedence over its
resulting cancellation. Close is asserted exactly once. No shared-file edit.

DeclaredGo1.26.5 gofmt/emptyformat-list/scopedwhitespace all0; exact new source
hashes/raw streams/commands in static-checks.json. Core compilation/vet/tests
remain NOT RUN while owners edit; root batches them after all SOURCE_READY.
New PTY tests remain unexecuted. Suggested deterministic selector in the prior
completion already includes this new TestHealthPresentedCloseFailure... case.
All other operational contracts, integration hunks, old health tests and
production-path PTY assertions described by prior completion remain current.

Root may inspect/commit/review and select verification; no staging/ref/lifecycle
operation performed by implementer2. Session remains open.
