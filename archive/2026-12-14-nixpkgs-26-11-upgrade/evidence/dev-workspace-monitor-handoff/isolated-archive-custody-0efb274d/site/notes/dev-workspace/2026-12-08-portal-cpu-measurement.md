# Portal CPU measurement and profile-switch observation

Use process CPU-time deltas over a fixed interval; 100% is one CPU core.
Record multiple intervals because startup recovery/instruction reconciliation
can materially exceed the later background workload. `perf record -F 99 -e
cpu-clock -g -p PID -- sleep 20` attributes sampled work without changing the
service. Symbol/call-stack exports contain no transcript text. Root the perf
output package through the measurement period: host GC reclaimed the first
unrooted tool before the after-capture; `nix-store --realise --add-root`
restored its exact cached output. Remove the temporary root after profiling.

A compatible application switch can wait for shared transition-lock readers.
Inspect `lslocks` and service ownership before treating silence as failure.
In this rollout, the automatic archive scanner had run for over twelve
minutes. Stopping only its timer and scan service under administrative
recovery let the existing switch continue. Preserve journals and let ordinary
activation validate them; never clear records to bypass admission. Activation
restored the previously enabled timer. Native Codex retained its PID.

The first host `ss` read did not list the naming socket. A later filesystem
check and read-only initialization against the exact portal-owned naming
socket succeeded; the reason for the earlier missing listing was not established. Native/model
listing proves service readiness without creating a session or submitting
a model prompt. Use `go run -mod=readonly` inside the repository Nix shell;
its inherited vendor mode is unsuitable for the source checkout.

Evidence: [portal CPU rollout](../../work/2026-12-08-portal-cpu-optimization/rollout.md).

Run installed `dev-session` and `workspace-host` commands outside a project's
Nix shell when that shell sets Ruby gem paths. The configuration shell used
Ruby 3.4.12 gems while the selected runtime required Ruby 3.4.9; leaving that
shell restored ordinary runtime command behavior. Repository hooks still run
inside their owning repository's Nix environment.
