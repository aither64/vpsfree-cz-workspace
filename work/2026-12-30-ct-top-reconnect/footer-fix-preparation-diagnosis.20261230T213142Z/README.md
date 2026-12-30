# Original preparation e750ce96: bounded execution diagnosis

2026-12-30 21:25–21:34Z, implementer0. Source/index/launcher remain frozen at
`ee309daa82ec4e3a3a783c562c4ebb1582a0d778`. No preparation, VM, watcher,
root registration, cleanup or infrastructure change was executed by this diagnosis.

## Conclusion

The **preparation argv did not execute under the verified serving contract**.
The original monitor outcome remains **incomplete**, not passed or a command
failure. Whether the service CLI itself was invoked, and its pre-admission
failure cause, are not established. Do not equate Launch intent/registered:true
with execution. The original terminal result prevents delayed command execution.

## Evidence and identity

- Exact original runtime record copied read-only as `original-monitor.json`:
  Launch21:22:50.794827256Z, Started/Observed/LastPoll zero, terminal incomplete
  Finished21:24:52.251415768Z, elapsed0. Original log absent in actual runtime.
- Direct runtime access verified before/after: UID1000, PID1031190,
  start352045635, mnt4026531832. Observer remained mnt4026533737.
  `origin.json` retains source paths, metadata and copy hashes.
- Intact actual session-services registry revision69,13 retained resources;
  none for service88312628-bbfe-5637-8d0d-65521a779d16. Earlier successful
  operations remain represented. Both user/system manager queries report exact
  unit not-found/inactive/MainPID0/no start-exit timestamps. Exact-ID user-journal
  query has no entries; its readability was separately checked. Fresh sameUID
  execution-candidate scan empty; no actual runtime preparation receipt directory.
  These absence observations support quiescence but do not alone prove nonlaunch.
- Actual serving PID3345357 UID1000/start525245417/mnt1832, unit
  workspace-portal@vpsfree-cz.service started2026-12-30T17:07:37Z, before operation.
  Live exe SHA256 bee206e3cd28edcb1fba342b7e20f1fb375966c064cf17d15d3671396e694691
  equals `/nix/store/n814p1wj2mhc8cb0vfnlbqxi9xhw43dh-dev-workspace-0.2.0/bin/workspace-portal`.
  Its drv7bydcqyy8h4issh0zvlivrgmwldrhr1c source ln824dj8w38rk3a1wfh5skfxaa7n4w8x
  has the three retained contract Go files byte-identical to both w02iavcrd0fidn1pg2y158jgr27d9ccb
  and bare dev-workspace commit1543d3b96f22a4c82379da6bed3e7a7c05d7f048.
- Monitor service launch explicitly selects **the live executable sibling**: n814p1/bin/dev-session,
  via filepath.Join(filepath.Dir(os.Executable()), "dev-session"). Its wrapper selects
  its own n814p1 libexec host. The separately configured x897 dev-session is NOT
  the selector used by this monitor path. All three inspected service Ruby bytes
  match, but attribution here is to serving sibling n814p1, never profile alone;
  installed service Ruby SHA256
  4eed2d3e4a4d4df9cb8a0a4edb7f7f6ce3460537385c88af6860eb70697353a9
  matches the reviewed installed contract. Full chain/source receipts retained.
- The current session supervisor2592597 live gz7 binary separately matches
  f39e1b484b1c58c41010e6ef4e5fbec0994f1fbc40613003225a73f186f872b2;
  it is not misattributed as the web serving executable.

## Causal contract

`web/snajpagent_monitor_linux.go` saves Launch as intent before CLI invocation;
2min without observation produces the observed incomplete result.
`monitoroperation/managed_local.go` first atomically saves Started and Observed
under `ManagedStore.Update` lock, propagating persistence failure, **before** log
creation or argv execution. It rejects a record with a terminal Result, so it
cannot execute later. Zero Started/Observed on the intact terminal record thus
excludes preparation argv execution. Service Ruby persists the full retained
resource intent **before** systemd-run. No finer CLI failure is claimed.

## Smallest recovery proposal — not executed

Preserve original incomplete operation/record unchanged. Lead may authorize one
**new operation ID** running the exact existing cached-only preparation script:
`vm-prepare-footer-fix-derivations.proposed.sh`, SHA256
`9c85ee9280b98881eef06b26602cd3532fbbcab4f2e9b3f65608a20ba91e0070`.
Keep all source/hash/namespace/cache guards and original argv/cwd. This is not an
uncertain replay because the original command's nonexecution and terminal fence
are now established. Lead remains sole observer. Require actual exit0 and
namespace/roots/23-build-plan receipt before considering the separately approved
launcher; no parent registration/retry is part of this proposal. No script,
source, pin, machine resource or history changes; no new preparation outputs yet.
