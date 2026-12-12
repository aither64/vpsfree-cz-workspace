# Exact-native five-case result: FAILED at transition-lock setup

One newly released whole-suite run after lead directly verified the narrow
[sibling-state repair](native-private-state-repair.md). Clean tested/final runtime
`42f1711f9720b6f223155c9b6b02ee905ec31663`, tree
`c7991e19163d8cc9555002cf6ed5f9d296792734`; fixture SHA256
`2454254ed64ad681b51fa471445c70b9125051dd674ab76ac3fe1e2fb47d52c6`.

Actual command exited1 naturally after16.989364592s (Go package7.620s).
All five leaf outcomes were present:

| Case | Actual outcome |
| --- | --- |
| code_mode/strict=absent, sleep positive | FAIL |
| code_mode_only/strict=absent | FAIL |
| code_mode_only/strict=false, reader loss | FAIL |
| code_mode_only/strict=true | PASS, strict policy refusal |
| other-effect/code_mode/strict=absent | FAIL |

Every failure reports `open /tmp/wmn-.../transition.lock: no such file or directory`.
These are fixture setup failures; no pending-readiness, completed sleep/history
digest matching, other-effect refusal or native drain/exit acceptance is proved.
Strict policy refusal alone passed. No diagnosis/source change/native probe or
retry was attempted after this result; lead disposition is required.

## Exact execution and evidence

Fresh `/root/native_five_42f_acceptance`, retained gpt-6-luna/low/full_access/never
verification utility, owned attached invocation/handle and completed. No
undeclared fixture-copy check or unstarted launcher correction this time.
The command uses the refreshed preflight's repository Nix and ordinary whole
`go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run '^TestNativeWorkspaceMaintenanceDirectWait$' -count=1 -v`.

Upfront unique prefix, now CONSUMED; never overwrite or reuse for another run:
`/tmp/workspace-maintenance-native-five-42f1711f-938698d4d0f4`.
Retained files `.sh/.runner.py/.log/.source/.owner/.status/.elapsed`, plus separate
parent `.reconciliation.json`. Source record contains exact guarded head/tree,
repository fixture hash, all five pin hashes, full lock graph, native identity,
command and unsanitized session identity verified before child-only scrub.
TMPDIR=/tmp and absent provider selection retained private HOME/CODEX_HOME,
socket/profile/state/mock provider boundaries. No live host mutation driver ran.

Actual log native identity: raw
`/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/bin/codex`, realpath
`/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/libexec/codex/bin/codex`,
version codex-cli0.164.0, SHA256
`d2af1cd0ea4187d413c237e80204e94ffcd5c7d8142840a662156b89750f54ae`.
Assembled j4 package/composed launcher remain distinct. Log SHA256
`40ff3050573a1958566ca879c38aff733c456c41d4acee85f3486e43ecb529de`.
The only Nix warning was the renamed system attribute; no kernel/product build.

## Reconciliation and remaining boundary

Parent independently checked exact recorded PID/start identities, all owned
PGIDs and wrapper SID403112; no survivors. CommandPID403252 exited1. All FIVE
captured /tmp/wmn-* workspace roots and FIVE /tmp/wmns-* state roots are absent,
including known app/portal/maintenance sockets; matching /proc/net/unix rows empty.
All observed native/helper processes gone. No parent/watcher signal/cancellation;
normal fixture cleanup is not graceful-drain proof. No live socket/profile/
systemd/session effect or active owned run remains. Runtime source/index still
clean at the exact tested head/tree.

Previous b82/native/prelaunch failure evidence remains untouched. This result is
not acceptance and consumes only its one released batch. No second run, source
edit/rebase/pin/publication/VM/build/deploy/integration/reservation or lifecycle
action. Deployment withdrawn; integration unapproved. Lead received exact result
and reconciliation as22fb4ff2-3e39-45ed-8005-8b059c3010f4. Next work requires lead
interpretation and scoped release.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
