# Retained observer revision: source-author receipt

Implementer2 delivered the lead-accepted material revision. Runtime final source
head is `497ec7e8cd3670f31896592f244e94fd4d6ca22d`, tree
`e270443fa54376c2aa43db21651df43688c869f7`. Application source/docs and index are
clean; the remaining uncommitted paths at the last handoff observation are
implementer1's `nix/tests/workspace-maintenance.nix` and a subsequent owner0
change to `portal/cmd/workspace-portal/maintenance_native_integration_test.go`.
Both were left untouched and unstaged. No broad staging/reset/clean/stash or
published history rewrite occurred. Commits used exact owned paths, temporary
message files and ordinary hooks under `runtime-git.lock`.

## Delivered behavior and interfaces

- `5bf48256fc22424bab3c976374aa1bfef42cb5e2`: finite volatile current-turn reducer,
  private same-UID owner control, initial schema owner/generation references and
  focused tests. Continuous coverage and exact pending wait proof are separate.
- `5bb1d6492c79d164caf220f0102669688eff3e73`: NativeAdapter requires retained live observation plus independent
  passive cleanup, direct policy, identity and final generation/item reproof.
  Completed history never supplies pending-call/parallel-effect absence proof.
  An original successful invocation keeps a bounded local admitted tuple; a
  replacement handler cannot reuse it after observation loss.
- `497ec7e8cd3670f31896592f244e94fd4d6ca22d`: existing service-owned activity client
  is quiesced/frozen in the same process; public HTTP and all established
  application writers/resources join before the drain reply. Only that original
  read loop and private control remain until native exit. Ordinary stop and
  unexpected HTTP failure close the tail promptly. Cooperative host cutover
  skips systemd-stop for retained portals and releases/observes their exit before
  activation. Uncovered turns wait naturally without notices or obligations.

Actual private DTO lives in `portal/internal/maintenance/owner.go`; lifecycle
composition is `portal/cmd/workspace-portal/maintenance_owner.go` and `main.go`.
Actions remain `retain`, `snapshot`, `drain-writers`, `release-tail`, returning
`retained`, `snapshot`, `writers-drained`, `released`. Owner binds exact
workspace/profile/package/token/unit/PID/start/InvocationID/native tuple.
Snapshots contain generation/sequence, Covered/Reason and separately
WaitReady/WaitReason/ToolItemID. No effects map, durable event log or
`WaitCompleted` field was added. Missing watch is `thread-unobserved`; an existing
connected empty watch is `turn-start-unobserved`, without granting coverage.

The typed normal-close exception follows the accepted final-flush ordering:
same live owner/generation, no prior poison or positively active source after
close, global drain and exact successful source exit may reach ordinary target
activation with Finished/ResumeObligation withheld. Passive destination
VerifyFinished must prove the exact captured item/result/completed turn before
obligation or dispatch; missing/negative proof stays recovery-required. All
abnormal loss and suppression survive recovery. SourceRecovered chooses a target
only after ordinary exit/effect checks, never recreates a lease or call.

Existing Stop, Unknown, notice retirement, source/target activation, startup
attempt, terminalResults and finalization contracts remain in force. No extra
native client, service, FD transfer, cold activation, native DB parser, scheduler,
queue/goal/settings rewrite or forced signal was introduced.

## Verification

Focused checks passed as each logical unit settled, including finite event gaps,
late watches/future turns, parallel effects, exact owner identity and worker
replacement, real HTTP cancellation/all-writer joins, same-process tail reading,
ordinary stop, original versus replacement admitted calls, Stop/deadline/drain
negatives, typed-close/prior-poison and passive destination proof.

One related final batch was delegated to fresh `/root/observer_revision_quick`
with retained utility policy `gpt-6-luna`/`low`, native identity
`dw_af6ea530112c2a5e816254d08d217be90f4f5c713a51db96`, catalog
`495ef6620926420612ee4988e69d03a4e975e41734a1a5e3208db65fcd731db7` and full access.
The watcher exclusively owned execution and monitoring. Command:

```text
nix develop --command bash /tmp/workspace-observer-material-quick.sh
```

Script SHA256:
`b4f53ba03a305f0b7ecf8e0f98b939758482e8dc80bce78cc1151f5856da6fb6`.
It uses child-only DEV_SESSION environment scrubbing, `TMPDIR=/tmp` and an absent
fixture provider catalog. The session/watcher ownership environment was retained
outside that child. The batch passed exit 0:

1. All tests in maintenance, command and web Go packages, `-mod=readonly`.
2. Relevant observer/native/maintenance/HTTP/Close/archive preparation races in
   those same packages, `-race`, `-mod=readonly`.
3. Full `ruby test/workspace_host_test.rb`: 258 runs, 3,496 assertions, no
   failures/errors/skips.
4. Held/quiesce/package-transition subset: six runs, 28 assertions, no
   failures/errors/skips.
5. Diff whitespace check.

The batch printed start HEAD `1e43350f2677e4eaa13c75feb496ecad8a657c24` and tested
source SHA256
`d77fc1357fcdd1e789c7230877325ce8a2142e3cfc5fde4fc5665338df1a2203`.
Peer fixture-only commit `db94a64f6559452e31b74e1dbfcb7e43a34c83e5` advanced HEAD
during the batch. The tagged native fixture is explicitly excluded from the
normal source fingerprint. Parent recomputed the exact same fingerprint before
the final source commit; no tested application bytes changed during verification.

Evidence limitation: the watcher did not create requested standalone
log/status/elapsed artifacts, which were not in the shell script. Its raw tool
output and final report retain the passing result. Elapsed estimates in its
reports vary (approximately five to seven minutes); no exact duration is claimed.
No duplicate batch was run solely to reconstruct those artifacts. The watcher
reported completion with no remaining process.

One earlier new owner-test failure was the Nix temporary Unix-socket pathname
length; the affected run was repeated with the prescribed short TMPDIR. A second
failure was a fixture missing required NoticeText/NoticeAction. Only the fixture
was corrected; runtime validation was retained. The final full batch includes the
corrected case. Earlier failed native/diagnostic receipts remain preserved.

## Review and remaining ownership

Main-agent prose pass was applied to current `docs/workspace-updates.md` and
`docs/maintenance-mcp.md` and included unchanged in the final source commit.
UI labels are implementer3 commit `1e43350f`; source-only native fixture is
implementer0 commit `db94a64f`; VM fixture remains implementer1-owned. Client API
and pin streams remain owner0/lead-owned; original native/other inputs are
unchanged.

The lead must arrange committed affected review for the new proof, lifetime and
accepted final-flush ordering before any native/VM acceptance. Genuine overlapping
native-other-effect acceptance is not claimed; production predicates and unit
exclusion tests are present, and the native fixture's narrower gap is explicit.
History consolidation remains lead-owned. No native/VM run, deployment, live
bootstrap, machine reservation, integration or push was performed in this
source-author package. Deployment approval remains withdrawn; integration is
unapproved. The session remains open.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
