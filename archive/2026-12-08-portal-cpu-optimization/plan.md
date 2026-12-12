# Portal CPU optimization

Investigate the workspace portal's frequent use of more than one CPU core on
aitherdev, identify measured hot paths, implement bounded optimizations and
deploy the reviewed result under the user's authorization.

Likely scope: dev-workspace portal; codex-web only if profiling identifies its
code. The workspace composition and vpsfree-cz-configuration may need matching
runtime selections for deployment. No default-branch integration is authorized.

1. Capture live process CPU, deployed revision and bounded profiles without
   interrupting active conversations. Distinguish portal and child processes.
2. Record a focused design and baseline; preserve response freshness, backend
   neutrality, session ownership, cancellation and authorization.
3. Implement measured hot-path improvements, focused regression coverage and
   benchmarks; commit and run quick checks, then independent final review.
4. Run relevant longer checks, publish feature branches, prepare and activate
   the application profile with matching host configuration when required.
5. Compare live CPU and portal health after deployment and record limitations.

Compatibility: prefer internal changes with no persisted format, API or backend
protocol changes. Verify mixed state and retained operations remain readable.
Workspace switches are forward-only; retain prior source/outputs for forward
recovery. Deployment ordering follows the installed coordination procedure.

Documentation: maintain investigation, measurements and rollout evidence here.
Use source comments for non-obvious performance invariants; update maintained
operations docs only if a repeatable profiling/deployment procedure changes.

Identity: no inherited DEV_SESSION identity or thread binding was present and
dev-session current reported none. Created this separate initiative through
dev-session start --no-attach --no-codex. No retained team is available; lead
investigates and implements, with mandatory standalone final review.

## Delivery decision

After the verified deployment and follow-up optimization, the user directed
"merge it". This authorizes master integration for codex-web, dev-workspace,
workspace and vpsfree-cz-configuration. All four exact final heads have been
fast-forwarded and pushed; the deployed-machine reservation was released after
fresh remote proofs and healthy live-state verification. Branches and feature
worktrees remain. This direction does not request archival or deletion.
