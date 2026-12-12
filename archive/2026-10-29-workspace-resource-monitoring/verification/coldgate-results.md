# Cold-resume release gate: failed native capability

```text
tested head    36f068346c02ed61a1769e5ea1240d65579e0546
native         codex-cli 0.165.0
native path    /nix/store/2rqwqchjlv6l2nw5l491pkhvrsijn50c-codex-package-0.165.0/libexec/codex/bin/codex
command exit   1
command time   27.654 seconds
native test    18.66 seconds
release gate   FAIL
supported      false
resumed envs   []
command result No usable execution environment is available.
sentinel files host absent; alpha absent; beta absent
cleanup        complete; no associated fixture process or private store remains
```

The selected stock binary lost alpha's environment binding when the private
App Server restarted and the persisted thread was resumed with the same
HOME/database and static environment configuration. A subsequent actual native
command, without post-resume rebinding, could not execute. This is a product
capability failure, not a harness timeout or a passing regression observation.
Default-none prevented host execution but did not preserve required session
functionality. Production container adoption remains blocked.

Before the cold-resume failure, the same run completed the baseline assertions:
alpha/beta command, patch and right-root image dispatch; stdin completion;
shared disposable bare Git/private worktree access; read-only Nix store and
host daemon ping; unknown environment rejection; and lost executor refusal
without host/sibling fallback. These positive assertions do not establish cold
activation, queue/goal ordering, fork or full lifecycle support.

The fixture created `/tmp/container-executor-demo-407241217`, container names
`container-executor-demo-407241217-alpha` and `-beta`, and host App Server PID/
process groups 648160 and 650155. Its failing-test cleanup joined both native
processes, removed exact private containers, verified empty private container
stdout, retired its private pause namespace and removed the root. Subsequent
read-only inspection confirmed root/store/runtime and both PIDs absent, and no
process group/cwd/argv association with the fixture. No Podman command was run
against deleted state, so no new pause process was created. Expected Nix
read-only-store/no-Internet/deprecated-ping and Podman cgroupfs fallback warnings
were accounted for; no unresolved cleanup error remains.

Evidence:

- [Exact command/result](cold-gate-run-1-result.json)
- [Run output](cold-gate-run-1.log)
- [Machine-readable gate failure](container-executor-1540340711/cold-resume-gate.json)
- [Acceptance and cleanup receipt](container-executor-1540340711/acceptance-cleanup.json)
- [Native stderr](container-executor-1540340711/native.log)
- [Matching schema/source findings](cold-resume-source.md)
- [Previously passed baseline](container-executor-results.md)

Queue/goal, fork, member/native-child, dynamic registration and mixed legacy-mode
expansion stops at this failed prerequisite. No native patch, upgrade, custom
router, global default swap or later-turn rebind was attempted. No production
settings, services or session lifecycle state changed. The source is frozen at
the tested head; the lead owns publication and the next user product decision.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-29-workspace-resource-monitoring/
