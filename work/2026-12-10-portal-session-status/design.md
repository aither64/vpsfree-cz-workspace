# Display brief

Allow a systemError transcript to present idle activity only for the same nonempty
latest turn, with fresh activity reporting failed and idle and a valid completion
time no later than its observation. Existing thread, turn, freshness and read-
failure checks remain. Keep the native status systemError and its error badge;
activity display does not authorize input, change holds or resume execution.
Unknown/systemError without this proof and mismatched or active data remain
unavailable. The shared projector is backend neutral; it consumes the existing
normalized interface rather than adding a backend-specific branch.

Reuse existing activity/timing components. Add focused projected and mounted-
page regression coverage for failed-thread idle display, preservation of native
status/admission, stale/missing/mismatched completion and subsequent active turns.
Demonstrate the new regression fails without the change. Run the existing browser
contract/read-cycle suite in the repository Nix shell; no wall-time CPU gate.
Commit/publish all intended changes and consolidated pins, then independent final
review before exact CI/composed build. Ordinary compatible profile activation
under a new typed machine claim, followed by deployed asset/display checks and
native/naming continuity. No live prompt, turn, session or backend is restarted
for validation. Forward recovery through ordinary compatible profile selection.
