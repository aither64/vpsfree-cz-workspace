# Native fixture local setup contract — repaired and exercised without native

Lead-assigned source package after the
[failed42f run](native-five-case-result-42f1711f.md). No native binary, version,
probe or acceptance run occurred in this package. Production initialization,
admission, identity and lock behavior remain unchanged.

## Cause and exact boundary

web/server.go:acquireTransitionContext opens the supplied TransitionLock with
O_RDWR|O_CLOEXEC and NO O_CREATE, then acquires the ordinary shared/exclusive
flock. NewContext's preparation reconciliation reaches that admission path.
The native fixture supplied root/transition.lock but never created it. Existing
web fixtures explicitly write a0600 transition lock before use. The fix creates
that exact private file in maintenanceNativePortal before NewContext and passes
the same path; no bypass/production change or alternate bootstrap.

Added TestMaintenanceNativePortalSetup in the SAME tagged fixture, calling the
EXACT maintenanceNativePortal used by all four non-strict native cases. It reuses
existing threadCommandAppServer/handshake/read/write test helpers. Its fake
transport provides only idle thread metadata/resume/read/list/unsubscribe
responses; unexpected methods fail. It emits NO turn/tool notifications and
asserts Covered=false and WaitReady=false throughout watch establishment. It
cannot establish live-turn/native acceptance and does not fabricate reducer
events, digests or readiness. No new interface/framework.

The smoke constructs actual NewContext with ObserveActivity+RecoverSessions,
actual startMaintenanceOwner, servePortalHTTP and finishPortalOwner. It checks
ordinary same-process identity, established ordinary watch with generation>0 and
turn-start-unobserved, an HTTP static asset read over the real private portal
listener, then cancellation/joined ordinary shutdown. It never retains a
maintenance operation or requests readiness.

Local prerequisites exercised before another native run:

| Prerequisite | Actual fixture/setup contract |
| --- | --- |
| Workspace/cwd | Existing resolved absolute private root, work/actor, plan/state and ready schema1 manifest |
| State/uploads | Separate private absolute state root; actual NewContext uploads initialization stays outside workspace |
| Host profile/package | Real private symlink to existing resolved package/bin; actual host-profile identity check |
| Package metadata | Private0600 share/dev-workspace/package.json, current metadata schema, unmanaged fixture package |
| Authority/recovery | Private authority/actor.json ready schema1, matching workspace/thread/socket/version/tmux inventory; actual RecoveryStore intent |
| Transition admission | Existing private0600 transition.lock, opened/locked by unchanged production admission |
| Helper commands | Absolute executable private tmux inventory and refusing no-lifecycle helper; no live command selection |
| Native endpoint | Existing declared Unix transport path; real native later, existing fake App Server for smoke only |
| Registration path | Canonical registration.json beside native socket; unmanaged NewContext validates path, does not require a managed registration receipt; no receipt fabricated |
| Portal/owner endpoints | Existing private parent; actual portalListener0660 and startMaintenanceOwner0600 sockets, verified by smoke |
| Owner identity | Actual process PID/start identity, fixture invocation; normal current-profile validation, no systemd ownership claim |
| Observation/stop | Actual service observer establishes its ordinary watch with no coverage; real HTTP read and full ordinary joins |

This exercises the entire local helper through normal reader and stop, rather
than repeatedly discovering a missing file with native execution. Native
wire/event/history behavior, maintenance retain/drain and VM/systemd remain
separate unpassed gates.

## Checks and retained failure

First NON-native smoke attempt failed a new test expectation: it assumed portal
socket0600. Actual portalListener explicitly uses0660; only maintenance owner
socket is0600. Corrected that test assertion to the existing contract. Original
attempt retained unchanged:
`/tmp/workspace-maintenance-portal-setup-quick-1-7a03664c.{sh,log,status,elapsed,source}`,
exit1,11.589s. This was not a native/product failure or production mode change.

Final repo Nix batch passed exit0 in24.041s:
`nix develop --command bash /tmp/workspace-maintenance-portal-setup-quick-2-5ad42eb7.sh`.
Its upfront `.sh/.log/.status/.elapsed/.source` remain at that prefix. Child-only
DEV_SESSION_* scrub, TMPDIR=/tmp, absent provider and LIVE_SWITCH_CODEX unset.

```sh
gofmt -w portal/cmd/workspace-portal/maintenance_native_integration_test.go
go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run '^TestMaintenanceNativePortalSetup$' -count=1 -timeout=30s -v
go -C portal test -mod=readonly -race -tags=live_switch_integration ./cmd/workspace-portal -run '^TestMaintenanceNativePortalSetup$' -count=1 -timeout=30s -v
go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run '^$'
git diff --check
```

Actual smoke1test PASS/package0.140s; actual smoke race1test PASS/package1.368s;
tagged compile-only0.050s, formatting/whitespace pass. Native five-case root
selector/cases/assertions are unchanged; the separate smoke is not a sixth
native case. No additional checks repeated for the pure fold.

## Committed identity/history

Failed42f preserved as `2026-10-28-workspace-deploy-speed-native-failed-42f1711f`.
Exact-path commit632c4f7d54630fd07176344978c3a0bc5f948c38 preserved as
`2026-10-28-workspace-deploy-speed-native-setup-before-fold`.
Ordinary hooks/interactive fixup --no-autostash/--no-update-refs under
runtime-git.lock folded ONLY that fixture change into native group
`e3c232e9b763f704db8517bf0afa77dfd4612ef1`. No conflict/source intervention or
test under lock; no fetch/baseline change. Final HEAD
`f7372e3f3bea6f8172f9369c866df1e49a56b680`, tree
`65d0de4b9fedca59cfd2d5021b7a8c9ba2aceb07`, clean index/worktree.
Fixture SHA256 `d2ffeafee77bb56b8ddaa937061dd442a941bb9d7571e522e8dfa8c741a2832c`.

Final whole tree equals prefold632c exactly, ordinary diff empty. Delta versus
failed42f is ONE existing tagged file+113/-1. First five groups/base/core/pins/
client/VM bytes unchanged; VM/headf737 has a new parent, seven groups remain.
Schema/migration/external-state provenance unchanged. Exact
[delta](native-portal-setup-fix.diff), [before](native-portal-setup-before-fold.json),
[final/full series](native-portal-setup-final.json),
[range-diff](native-portal-setup-fold.range-diff). Prior failure logs/actual status,
native/source hashes and all process/root reconciliation remain untouched.

Ready for lead source inspection; no automatic native retry. Native/VM held,
deployment withdrawn, integration unapproved. No product build/publication/
reservation or session lifecycle action. No product documentation change is
needed for this fixture-only setup correction.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
