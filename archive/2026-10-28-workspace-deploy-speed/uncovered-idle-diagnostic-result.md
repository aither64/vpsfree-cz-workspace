# Uncovered-idle diagnostic: first proof saw pre-event idle metadata

ONE explicitly released first-case diagnostic, not acceptance. Baseline
f7372e3f3bea6f8172f9369c866df1e49a56b680/tree65d0de4b9fedca59cfd2d5021b7a8c9ba2aceb07
plus temporary fixture-only tracing. The first VerifyIdle call retained its
original order; no provider-entry barrier, extra subscription or production
change. All instrumentation was removed after run/effect reconciliation; exact
clean baseline restored, fixture SHA256
`d2ffeafee77bb56b8ddaa937061dd442a941bb9d7571e522e8dfa8c741a2832c`.

## Actual trace

Offsets below use the diagnostic's monotonic case clock. Throughout the first
proof and separate sample, ctx.Err()==nil and roughly88s remained.

| Offset | Actual observation |
| --- | --- |
| 1.549234s | Uncovered turn/start returns captured turn ID |
| 1.549879s | FIRST VerifyIdle begins; provider entered/released/returned all false |
| 1.559620s | Its real thread/read returns exact thread/cwd, historyMode paginated, status idle |
| 1.561493–1.576328s | Loaded set includes uncovered; parent/descendant history scans return no rows |
| 1.576922s | FIRST VerifyIdle returns nil, about27.04ms after begin; context live, provider not entered |
| 1.583722s | ONE separate passive metadata sample now reports active for the same thread |
| 1.589059s | Same separate sample's latest turn is the exact captured turn, inProgress |
| 1.590731s | Separate loaded sample retains the same three thread IDs |
| 1.590845s | Only the owned provider barrier is intentionally released; provider not yet entered |
| 1.705709s | Genuine uncovered Responses handler enters, after release |
| 1.705927s | Handler returns its normal response, reason owned-barrier |
| 1.765868s | Source turn observed normally completed |
| 1.766670–1.819355s | Existing private native-group SIGTERM and Wait complete, about52.7ms |
| 1.819634–1.820014s | Outer context cancellation and provider Close complete |

The test deliberately reports DIAGNOSTIC ONLY first result nil=true and exits1,
stopping BEFORE direct maintenance, notice, HUP, queue/goal/drain/continuation.
Actual overall command14.961847s/Go2.789s; selected leaf1.85s. No deadline expiry,
90s proof wait, skip, fallback proof or acceptance claim.

This demonstrates a start-ack/pre-event metadata window: successful idle proof
used the first idle metadata before provider entry; immediately later passive
metadata/latest-turn state was active/inProgress. It does NOT demonstrate idle
success after the provider was already known entered/blocked. Production's
missing final-parent reproof concern is not dismissed by this fixture timing.
The earlier373s batch did not capture first-proof/cleanup timestamps. Current
quick cleanup AFTER intentional release is consistent with that earlier90s
being teardown, but does not measure its historical duration. Lead/architect
own disposition and any owner2 production correction; no correction or rerun
was inferred or made here.

## Exact evidence and limits

Run prefix `/tmp/workspace-maintenance-uncovered-idle-diagnostic-14dcae9ba219`:
`.sh/.runner.py/.source/.owner/.log/.status/.elapsed/.reconciliation.json`.
Actual status1 is deliberate diagnostic outcome, not missing/reconstructed
status. Raw native16f481 realpath/version codex-cli0.164.0/SHA256
`d2af1cd0ea4187d413c237e80204e94ffcd5c7d8142840a662156b89750f54ae`
matches. Full five pin hashes/lock graph remain unchanged. NativePID662169,
process-start/socket epoch, exact request thread/turn/cursor/status/loaded tuple
and context/provider flags are in the retained log.

Fixture-local Requester captures actual responses and decodes the SAME raw
response into the original caller result. Logged raw identity/status/history
projections are bounded16KiB and exclude prompts/config/tool inputs. Full
unredacted reply bodies are NOT retained. Empty history rows render null in
the projection; that is not evidence that the original wire data was null.
Exact idle/active status and latest turn fields retain their native values.
Log SHA256 `128c873b7dc0357488f1592212421e1b31ac758bbe9a7785e83b68c5baa20c64`.

Preserved [instrumentation patch](uncovered-idle-diagnostic.patch), SHA256
`9dc6b8dec7727d59bda27262ac119ee7b2d04470650d8dc194d263c267bf87b8`;
instrumented fixture SHA256
`2f8a62bf4678a5eb803a431ffff60cc4aa2a2096f2dea20f78893906092f6595`.
[Source identity](uncovered-idle-diagnostic-source.json) binds baseline+exact
patch+instrumented file+five pins with source fingerprint SHA256
`34feaa2cf38c8e2384743de5b3ae49cd95de7b3dcae8d9a6eb20d71afd46b418`.
These are diagnostic dirty-source identities, not a new committed tree/package
closure or reviewed product deliverable.

Gofmt/tagged COMPILE ONLY/whitespace passed14.479s before the run, at
`/tmp/workspace-maintenance-idle-diagnostic-compile-8b0bd79d.{sh,log,source,status,elapsed}`.
Selector was exactly
`^TestNativeWorkspaceMaintenanceDirectWait$/^code_mode$/^strict=absent$`;
only that one native leaf executed. No full suite/second case/diagnostic retry.

Monitor deviation was disclosed before launch: delegation interface unavailable
in this turn, so the skill's visible PARENT fallback retained Sol/xhigh and
attached handle60067. No model substitution or duplicate monitor. Actual wrapper
PID/PGID/SID659838 and commandPID660039 completed. Parent independently rechecked
all captured PID+start/group/session identities: none remain. Both owned
`/tmp/wmn-3163647340` and `/tmp/wmns-4204283144`, their sockets and matching
/proc/net/unix rows are absent. No parent signal/cancellation; expected fixture
SIGTERM/Wait only, not accepted graceful-drain proof.

After that reconciliation, under runtime-git.lock the exact preserved patch and
file hash were verified, then ONLY that owned patch was reversed. No reset,
clean, stash, commit or rebase. [Restoration receipt](uncovered-idle-diagnostic-restored.json)
confirms exact clean f737/tree65d0/baseline fixture restored. All prior failed
runs remain untouched. Lead report516c9f64-9621-4d7e-832d-aa0eb6ba8af2 and direct
architect report9807c9f5-c2dd-42d9-b6a1-387b2bbfc461 contain actual trace/limits.

No further native/VM/build/publication/deploy/integration/reservation/lifecycle
action. Deployment withdrawn; integration unapproved; session remains open.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
