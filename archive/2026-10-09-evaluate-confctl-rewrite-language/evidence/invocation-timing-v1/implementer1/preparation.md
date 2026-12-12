# Build invocation timing preparation

PREPARATION_READY; application source held until the full architect brief and
root SOURCE_RELEASE. Verified current session, absent session env pair, native
thread and live retained implementer1 Sol/xhigh/workspace_write. Both roots are
clean: core d9d22e5c0c51f814eb0938e90c6670dbba05a01c and configuration
a2ed3abb4cb56a0ba7f341a42fa1f3f0ab319e90. No checks or runtime actions ran.

buildNix.command encloses the complete logical invocation and its existing
compatibility retry loop. Timing Begin belongs outside that loop; deferred End
must cover every return, including Started refusal, capture/context/process,
progress, terminal callback and child-status errors. Command-attempt events
remain unchanged and separate from logical-command duration. Pre-view/nonTTY
command observation is currently a no-op, so timing cannot depend on that
presentation callback or view lifetime. Await the exact shared timing API.

Presentation creates build/fetch at group start, then lazily admits eval and
aggregate. Legacy pre-build eval can register first; the optional aggregate may
register later. Consume architect-selected shared ranks rather than inventing
local sorting or resetting registration. Preserve at most four row IDs, existing
retry resets, immutable counts, terminal outcomes and aggregate admission.

Existing real-model retry tests cover eval-before-aggregate composition. Extend
those owning assertions for exact stable order. Existing Main PTYs already
hold build then outputs eval with PID/current-frame checks. Extend them for
stable complete-frame row order, unchanged invocation start, advancing elapsed
time and one final timing report after normal results. Retain held barriers,
prelude, multiple groups, no-duplicate suffix and later-effect checks; do not
create a second harness or add per-path timing.

Expected source scope: build_nix.go/build_presentation.go and their existing
tests, including build_presentation_linux_test.go. No present need to touch
build.go; announce first if the exact design requires its private record.
Engine.nix, shared clock/report/header/model and Engine/Main fields belong to
imp0. No source API is independently proposed while architect0 writes the brief.
