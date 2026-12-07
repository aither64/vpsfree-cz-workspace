# Deployment tooling repair plan

Status: planning only, 2026-12-07. One implementer should own the four related
repairs, their focused checks and maintained documentation. Lead owns execution
release, review, deployment and session summaries. No implementation or rollout
is authorized by this plan.

**Outcome:** ordinary workspace updates should find the correct Codex state,
allow a realistic bounded settling period, and restore the recorded terminals
without manual wrappers or unrelated repository repairs. Stop, identity checks
and recovery of uncertain work must remain effective.

## Baseline and evidence

The operator's 10:39 UTC report establishes successful Build14 deployment
(system `fhvr…`, app `blh64…`, Codex 0.174), completed maintenance, restoration of
13 terminals, healthy pages/provider reads, intact history and the successful
DeepSeek canary. Final integration and claim releases are recorded in
[state.md](state.md) and `codex-update-0174/merge-finalization/`. Leave that
deployment, completed journal, original evidence and released claims untouched.

Source inspection used merged dev-workspace
`951e4e996a441dba01a24e1d3823d2e8887bff2e`; CW remains `7e797e43…`.
All implementation paths below belong to dev-workspace; Go command filenames
are under `portal/cmd/workspace-portal/`. No CW/native change is indicated.
The available operator `restore-operation.rb`, `restore-session.rb`
and activation log under `/tmp/portal-operator-recovery-20261207/` corroborate
the restoration workaround. The two wrappers' SHA-256 values are respectively
`561c91f5610580baeb1f4a8e029b38cebd24d5cb677a91c533926517b30ba5b7` and
`58747f677d9037b3a0bf586edcd43bc431c09b37d02e341a0ede63c1bcc70f07`.
Only finite metadata was inspected from the saved operation; no conversation
content or thread IDs are retained here. The operator report remains evidence
if these disposable files disappear.

## 1. Resolve homes from workspace authority

**Observed:** a detached retry lacked workspace Codex homes; an archived-thread
proof failed. Supplying the correct homes to the caller and systemd worker
allowed progress.

**Source-confirmed:** `libexec/workspace-maintenance.rb:121` launches
maintenance-control with ambient process environment. `prepare_profile` in
`libexec/workspace-host:713` saves only coordination identity variables, and
`maintenance_worker_command` merges those into its Ruby environment without
propagating them explicitly to this child. The systemd template
`nix/systemd/workspace-maintenance@.service` supplies no workspace homes.
`portal/internal/workspacecodex/client.go:68` reads
`DEV_WORKSPACE_CODEX_HOME`; `archive_proof.go:88–104` correctly refuses an absent
or noncanonical home. Existing `codex_home`, `codex_storage` and
`codex_environment` in `libexec/workspace-host:4186–4200` already derive homes
from the registered workspace and host state root.

**Repair:** reuse that authority for maintenance CLI, detached invocation and
worker recovery; explicitly pass the resulting child environment instead of
depending on exported shell variables or systemd manager overrides. Resolve the
workspace from the validated request/retained operation and registry, checking
name/root/state/socket agreement. Refuse conflicting workspace identities;
never pick the first registry entry as authority for another workspace.
Ordinary stock `CODEX_HOME` is not workspace authority: normalize the child to
the existing workspace home contract. An explicit workspace-home claim that
conflicts with that contract must refuse before proof or effects. Preserve
workspace settings through the same home; do not copy credentials or settings.

One operation can span several registered workspaces. In
`maintenance_control.go:813` (`inventory`) and
`maintenance_monitor.go:30` (`proveStopUtilities`), bind each cold proof
client's `CodexHome` to its own validated service workspace, using existing
registry decoding/startup service matching. Do not apply one caller home to all
services or mutate process-global environment between clients. Keep
ObserverOnly, no implicit resume, original native/socket proofs and final drift
checks. No persistent home map or new public API is needed.

**Quick regression:** extend `test/workspace_host/maintenance_test.rb` and the
nearest command/environment tests with clean-env CLI, detached and worker
subprocesses; assert all three home variables and saved coordination identity
reach the child. In Go maintenance inventory/monitor tests use two disposable
workspace homes, including archived utility evidence. Wrong root/name/socket,
unknown registry entry, conflicting explicit home and changed registry refuse;
there are no native effects or cross-workspace file reads. Exercise real
subprocess environment construction, not only a stubbed `maintenance_control`.

## 2. Give settling a realistic, fixed allowance

**Observed:** the settled scan took about 4m17s; 90 seconds was insufficient and
`--pause-timeout 300` succeeded. This does not prove which read dominated or that
Codex hung.

**Source-confirmed:** `prepare_profile:672` defaults to 90. In
`portal/cmd/workspace-portal/maintenance_pause.go:251–340`, preparation becomes
one saved absolute pause deadline. `pausePass` also performs a serial
workspace/session/member/child safety scan, even without active participants.
Native operations have five-second limits; interruption/reconciliation shares
a further 30-second allowance. Local scan work can consume the aggregate budget.

**Repair:** default **new** preparations to 300 seconds, retaining the positive
explicit override and all saved deadlines. This is measured operational
headroom, not a performance fix or a promise that every future scan fits.
Keep the existing loop and interruption behavior. Bound local scan progress by
the same allowance and place existing cancellation/deadline checkpoints between
session/member/child units where absent; do not reset a deadline per item.
Cancellation/Stop and individual native-call limits must remain responsive.
No additional poller, automatic retry, unbounded wait or history pruning.

A legitimately progressing scan may complete within the allowance; a stalled
native call still times out, and aggregate exhaustion refuses safely before
shutdown. Preserve current finite reason reporting. Cooperative checkpoints
cannot promise preemption of an individual filesystem call or JSON decode.
No additional live latency campaign is required for this repair.

**Quick regression:** preparation default/override tests plus
`maintenance_pause_test.go` and `maintenance_pause_regression_test.go` cover a
finite synthetic scan exceeding the old budget but fitting the new one,
exhaustion, hung native call, Cancel/Stop mid-scan and retained-deadline recovery.
Use the existing fakes and controlled/scaled time; no multi-minute sleeps.
Old preparations with 90 or another explicit value must keep that value.

## 3. Admit restoration by manifest root, resume the bound current thread

**Observed and source-confirmed:** four provider-switched terminals failed.
`libexec/dev-session:11410` sends `session.codex_thread_id`, the current bound
thread, to `terminal-sync`. `maintenance_control.go:1011` matches
`TerminalIntent.Root`, the original manifest root. Its existing
`terminalParticipant` then validates the frozen binding and permits the current
thread. The operator changed only the request's root selection for this defect.

**Repair:** use the validated manifest's original `codex.thread_id` in that
request. Keep the current bound thread for recovery permission, provenance,
pane validation and the actual resume command. Never rewrite the manifest,
authority, binding or journal to make IDs coincide; never follow a later child.

**Quick regression:** a Ruby caller-to-request fixture with original root A and
current child B must request A and resume B. Cover an ordinary unbound root,
Stop suppression, missing/wrong root, changed binding revision/provider/socket,
foreign incarnation and wrong operation/invocation. Reuse/extend the existing
Go bound-terminal tests in `maintenance_inventory_test.go` and
`maintenance_control_test.go`; the current Go test already supplies the correct
root, so it alone cannot catch the Ruby defect.

## 4. Restore recorded clients independently of repository/window sync

**Observed and source-confirmed:** the deploying session's stale worktree branch
blocked restoration. `restore_quiesced_sessions` (`workspace-host:3750`) invokes
`dev-session sync`. `sync:2063` calls `sync_slug:10476`, which runs
`sync_portal_repositories:10536` and manages worktree windows before reconciling
the native client. Its branch mismatch refusal is valid for repository sync,
but unrelated to restoring an already recorded terminal.

**Repair:** retain the same entry point, with a narrow maintenance-restoration
branch. Validate ordinary manifest readiness, slug/lifecycle locks, trusted
tmux authority and current native binding, then perform owned terminal
reconciliation without repository enumeration, registration or window changes.
The environment marker selects the path; it does not grant authority.
`terminal-sync` must still prove the active operation, worker invocation,
restoration package, recorded root/incarnation and Stop state before terminal
effects. Host enumeration remains restricted to `TerminalIntents`; no session
creation or restoration of previously inactive/unrecorded clients. Ordinary
`dev-session sync` retains all its current worktree refusals.

**Quick regression:** extend `test/dev_session/codex_runtime_test.rb` or
`tracking_test.rb`, plus host restoration tests. A recorded bound terminal
restores despite an unrelated stale repository; zero Git/window mutations
occur. Normal sync still rejects that repository. Missing intent, foreign or
replaced tmux/pane, conflicting lifecycle, wrong generation, Stop and uncertain
recovery refuse/suppress as before. Repeating an admitted restoration does not
duplicate a running terminal. A partial failure retains the same incomplete
operation for explicit recovery.

## Compatibility, delivery order and acceptance

No migration is expected: preserve schema-1 source-owner forwarding, schema-2
operations, existing requests, stable submission IDs, root/current binding roles,
Stop revisions, absolute deadlines, recovery records and restoration intents.
Do not edit old journals or claim a new default repairs a retained deadline.
If implementation needs a persisted field, changes request interpretation for
old readers or cannot prove the same terminal ownership, return that precise
contract change for design before implementing it. That would require explicit
mixed-version/rollback coverage; a general maintenance framework is out of scope.

1. One implementer completes homes, the two restoration fixes, the bounded
   timeout adjustment and their tests in one source window. Use normal hooks
   and focused Ruby files above; Go checks target the owning maintenance tests
   in `./cmd/workspace-portal` with `-mod=readonly`. No broad browser, CPU or
   unrelated native conformance campaign. Record exact selectors/results during
   implementation rather than freezing future revisions here.
2. Update the maintained `dev-workspace/docs/workspace-updates.md`: authoritative
   homes without shell/systemd overrides; new default versus saved deadlines;
   recorded-terminal restoration versus ordinary repository sync; retained-owner
   recovery and bootstrap ordering. Keep incident IDs and evidence in session
   records. No member KB change. Commit all intended code/docs/tests and pass
   quick checks before mandatory final review, covering all four applicable
   lanes and complete history/no-migration disposition. Planning needs no review.
3. Run **one combined disposable maintenance acceptance** using the existing
   `nix/tests/session-creation.nix` packaged maintenance fixture. Include a clean
   detached caller/systemd worker, multiple workspace homes, archived evidence,
   provider-switched terminals, an unrelated stale worktree, and a finite slow
   scan. Verify recorded-only restoration, same-journal recovery after one
   injected interruption, Stop suppression, unchanged history/settings/queues
   and no duplicate resumes. Negative cases belong primarily in quick fakes.
   Stop on the first unexplained failure; retain evidence, join processes and
   return it to the implementer without automatic reruns or a new harness.
4. **Predecessor-owned upgrade:** today's selected package owns the next
   maintenance operation and worker restart. A candidate does not replace that
   owner. First prove and use an ordinary native-preserving selection of the
   repaired control plane, keeping Codex 0.174, CW, launch/helper contracts and
   settings unchanged; the fresh maintenance operation can then be owned by the
   repair. Cover this two-stage distinction in the disposable acceptance. If
   ordinary native-preserving admission cannot support the bootstrap, stop and
   name that specific source-owner gap; do not monkey-patch the old package,
   bypass its proof, or borrow the completed production operation.
5. After future explicit deployment authorization, compose the app and matching
   configuration runtime pin through their ordinary generators and checks.
   Leave exact heads, derivations, claim acquisition and rollout commands to
   that execution package. Deploy and verify usability **before merging**:
   health, selected native/helper continuity where promised, terminal recovery,
   provider routes and saved history. A production restart solely to demonstrate
   maintenance needs explicit authorization; disposable acceptance is not that
   authorization. Preserve normal package rollback/forward recovery and source
   ownership for any new interrupted operation. Merge requires its own applicable
   user direction; do not reacquire released claims during planning.

**Done:** ordinary commands pass the four regressions and combined disposable
acceptance without overrides; reviewed documentation explains their boundaries;
the authorized deployment remains usable and receives acceptance before merge.
The only unresolved technical facts are the exact contribution of individual
reads to the historical scan time and future bootstrap/build admission on the
final repair. Neither requires another diagnosis campaign to implement this
bounded plan.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.
