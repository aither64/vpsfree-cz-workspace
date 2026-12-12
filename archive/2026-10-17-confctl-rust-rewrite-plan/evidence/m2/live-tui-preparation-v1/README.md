# UI-01 live presentation proposal

This is an isolated source proposal for two attribution gaps in the inspected
Rust presentation code. Tail fragments gain task/stream labels and stop merging
partial lines from different sources. Task rows and latest/final log locators
retain the same task ID. The sanitized text returned to required output and raw
child captures keep their existing semantics.

The existing renderer already has known-total bars, honest unknown totals,
periodic elapsed repainting, output-only painting, plain-mode selection and
prompt/child ownership. Missing current operation or live-before-exit evidence
is a qualification gap. This proposal does not replace that implementation.

Five proposed paths change:

- `src/presentation/model.rs`: private tail attribution and one regression;
- `src/presentation/live.rs`: matching task IDs and one regression;
- `src/presentation/mod.rs`: associated latest/final log locators;
- `src/presentation/tests.rs`: shared/clipped log-locator regression;
- `docs/terminal-and-output.md`: attribution behavior.

`before/` binds eleven owned files; `candidate/` holds those eleven with the five
proposed deltas. Six candidates, including all terminal/foreground files, are
unchanged. `inspected-context/` binds eleven additional read-only interface
files. `inspected-source.json` and `source-preservation.json` identify this exact
selected snapshot using SHA256/mode/size. The binding covers these selected files;
it does not audit the complete source724 tree or dependency closure. `proposed.diff` is the entire proposed repository delta.

Read [capability-matrix.md](capability-matrix.md),
[interface-contract.md](interface-contract.md), and
[check-plan.md](check-plan.md). [change-ledger.json](change-ledger.json) records
exact deltas, preserved regions and the three new test names. Historical
receipts are copied under `historical-evidence/` without reinterpretation.
`packet.json` binds the closed `manifest.json`; both identify their self-hash
exclusions. `body-proofs.json` and `unchanged-regions.json` bind preserved text.

UI-DEP-PENDING is an accepted future interface contract, unimplemented and
separately unreleased. It adds genuine admission/pending versus logical execution
provenance later; UI-01 retains current interfaces. Its separately released
UI-PENDING-CONSUMER successor must preserve this frozen attribution work.
UI-01 changes no event, process, app, timing, dependency, root or public interface.
UI-02 operation producers and controlled real-app PTY adapters remain dependencies
before route claims.

Only text/copy/JSON/hash source preparation occurred. No candidate parsing,
formatting, build, test, PTY, import, probe, helper, driver, native operation,
Git, application or lifecycle action occurred. Current source724 remains
uncompiled/untested. Historical/frozen inputs and live source are preserved;
codec UNKNOWN wrapper terminal / monitoring UNMET SAFE HOLD is unchanged.

Lead/architect source assessment is next. Any product application needs a newly
bound baseline and a separate verification release. No tests are added to the
fixed32 Gate3 package. Root owns state and portal registration. The session
remains open.
