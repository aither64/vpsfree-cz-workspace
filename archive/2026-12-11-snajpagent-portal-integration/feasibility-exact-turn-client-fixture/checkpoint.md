# Exact-turn SV/1 client checkpoint before workspace update

The five owned Go files are complete and unstaged in dev-workspace branch
`2026-12-11-snajpagent-portal-integration` at base assignment
`3daa703d5a5fbdb5a8942957d10efeb4cb31f012`, tested in the shared worktree at
`3c5177d62b303c628eab14570eb86fd677637bd7`. The branch and shared index have
no mutation from this slice. Await the lead's exclusive index window before
staging or committing. Keep unrelated worktree changes in place.

The native source contract is
`9a88bb9babba15f2af9715e324c8f60e9f860a41`. The Go client validates optional
active-turn state and exposes exact, capability-gated steer and cancel intent
with strict receipts, match-only waiting, and passive lookup. It preserves
ordinary submit, queue and cancel. A bare lookup miss and the native retained
exact unknown shape both preserve uncertainty. Cancellation intent and
interruption remain distinct from goal pause.

## Checks and boundaries

`nix develop --offline --command go -C portal test -mod=readonly -count=1 -cover ./internal/snajpruntime/sessionview ./internal/snajpruntime/inputadapter`
passed, with 83.6% and 89.0% coverage respectively. `go vet` for sessionview,
gofmt and whitespace checks passed in the same Nix environment. The fixtures
verify old-owner behavior, stale local and remote controller, mismatched
turn/event, pending and retained unknown, lost reply, cancellation refusal,
active-turn validation and passive lookup. The Go source hashes are:

| File under `portal/internal/snajpruntime/sessionview` | SHA-256 |
| --- | --- |
| `client_linux.go` | `bf8388a696daf0983e6b11a6a99a0d63da63abb03cd5f3df7b185051f5a3f4c1` |
| `state_linux.go` | `ba6726ce6674de57280d73b58518f9e350bf7e13608bffac5a3f88b7b250673f` |
| `submission_linux.go` | `756cf8f46ead95e23012a6838c6535bb5a10e67966eb6134c5459a804aacf313` |
| `turn_linux.go` | `6befd3c900d6ce53c45d2335858a7d62def3d1e554ef024de1d42af0f671d5d2` |
| `turn_linux_test.go` | `f4a0b0ea5f261949f75e0c8ea3ba44e1744605cbd730896d3a3bd5d193801b9c` |

A real Go smoke exchange passed in the registered disposable local fixture
using the existing native binary reported as
`snajpagent 0.0.0-fixture-9a88bb9b-composed`. Its binary SHA-256 is
`69f58e13537c0aab3483b96aee44328dd150e467b99f3a69a98ab9c05ed1ffea`.
On the fake loopback provider, ordinary input, exact steer and cancel
intent, and both passive lookups passed. Steer was sequence 8 and cancel
intent was sequence 12. The enclosing driver exited 1 after the Go pass
because its optional separate `turn_interrupted` journal check was missing
the fixture-only `test_store` executable. The existing matching journal
reader is now in the temporary copy. Its SHA-256 is
`2f566f1a29055e794fc6137d9ac98a083436e8f9f75a90a3a69da748dc5e10ca`.
No rerun was launched before the workspace pause.
[Go result and driver failure](native-first.log) · [Go smoke](native_turn_smoke_linux_test.go) · [Driver](native_smoke.py) · [Service wrapper](service-run.sh)

## Owned fixture at the pause

The only launch was registered with resource ID
`7db99be1-e271-45c2-b56d-67020be83925` in this session. Its exact unit
`workspace-session-7db99be1-e271-45c2-b56d-67020be83925.service` was observed
failed and terminal with MainPID 0, no cgroup and no job. The retirement
command waited on the workspace transition lock and then refused because
another command was changing this session. Its result has no retirement
receipt. The command exited and no process from this verification is
known running. The 41 MiB disposable source and binary copy recorded in
`attempt.path` serves only retirement verification and an optional rerun.
Keep it until authoritative registration is settled. No native peer was
given real credentials or a non-loopback provider endpoint.
[Registration](registration.json) · [Final observed native unit](pre-update-unit.txt)

After activation, first verify the original registration and native
effects. If it is still current, retry the same exact retirement only after
the session is available. If rerunning the optional combined fixture,
use a new registered resource UUID and preserve the original logs.
Remove only this fixture's disposable tree after retirement is certified.
The lead progress message with message ID
`70fb7888-d728-45ea-9fd8-03656ac98beb` had an unconfirmed acknowledgement
during the transition. Retry it with the same ID and exact text if needed.
No index action, release, push or live deployment has been requested here.

## Verified after activation

The session identity matched the thread binding. All five source hashes
matched the checkpoint and the worktree was still at
`3c5177d62b303c628eab14570eb86fd677637bd7` with an empty index. The original
unit had no PID, cgroup or pending job. Retirement of the exact fixture ID
returned `retired` and `stopped` at `2026-12-11T23:29:19.932588Z`. A subsequent
systemd query reported `LoadState=not-found`, `ActiveState=inactive`,
`MainPID=0`, and empty `ControlGroup` and `Job`. The supplemental driver was
not relaunched. The separate `turn_interrupted` journal witness remains
unverified by this experiment.

The lead accepted the slice and allocated the five-path index window.
Commit `426c3a7539cb9254aa4aa1d7c67ee616576edd77` has exactly those files
and the expected parent. Worktree, staged and committed SHA-256 values
matched. Staged and committed whitespace checks passed. Ordinary
`git commit -F` succeeded. The repository has no declared hook framework,
and the resolved hooks directory contains only Git samples. The index was
empty after commit. The peer README and web paths were still in place.
The commit was not pushed.

The post-activation acceptance report was acknowledged as
`9164dc7b-30a8-4572-8eec-aabacf08fe75`, superseding the earlier progress
message. The index-release report uses
`36c10e66-8ec2-4c89-8f1b-e6fc4a23a87d`. Its delivery was unconfirmed as the
workspace transition lock was held for the next update. After activation,
verify the session identity and current package state, then retry with the
same ID and the [identical release text](index-release-message.txt) if the
receipt is still unconfirmed. There is no index work to replay. The exact
fixture is retired, and the optional second read-only registry check was
interrupted while waiting on the transition lock. No owned child remains
active. Retain the fixture logs and source evidence. No new work was started
for the second pause.

## Index release confirmed after the second activation

The saved release report was acknowledged on the same message ID with lead
turn `01a26780-6a40-70f2-a0f4-b23a0552e75c`. The commit, its parent, all five
committed source hashes, whitespace check and empty index were reverified.
The exact fixture unit remained absent with no PID or job. No fixture or
interrupted check was restarted.
