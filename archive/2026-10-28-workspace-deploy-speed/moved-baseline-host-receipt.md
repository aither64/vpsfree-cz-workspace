# Moved-baseline host adaptation

Author: implementer2, retained Sol/xhigh/workspace_write. Session/current from
the tracking directory matches the trusted binding; both DEV_SESSION identity
markers are absent. Procedures, repository AGENTS, private-home/package guidance
and the accepted design.md:2329–2495 were read before work. No live migration,
native run, safety acceptance, deployment or integration is claimed here.

## Source and ownership

Owner0 owned the exact cc0 rebase and all Git operations during its conflict.
Only after an explicit working-file handoff did owner2 resolve the single
libexec/workspace-host conflict; owner0 verified SHA-256
`78dee5a8d7ed28e13776d8f78bf8b2a917361f993a26085addffc0eaa6c10540`, staged it and
continued. The semantic resolution is in rebased core
`0314e78b00875ba36834f5d73a379c49a5da39e5`. Its original conflict snapshots and
old/new history remain in moved-baseline-20261029/ under owner0's receipt.

After the clean rebase handoff at d8cfe7a9, owner2 edited only the assigned host
diagnostic/source/tests and guides. The final ordinary commit is
`708b53381d16c78f42bff912dd88e7fb1de6a92f`, tree
`8e09834ce5812d62d8947f48ddf37ebba5857d31`, atop owner0's committed native fixture
`25355ff8feea3bf62bf6c144024fec45fe9daa9f`. Owner1's VM home-path commit and
owner0's five generated pins are preserved. Eight owned paths changed +156/-8:

- libexec/workspace-host, workspace-maintenance.rb and workspace-switch-diagnostics.rb;
- test/workspace_host/agent_team_registration_test.rb, live_switch_test.rb and switch_diagnostics_test.rb;
- docs/workspace-portal.md and docs/workspace-updates.md.

The lead applied both final prose hunks directly; their exact accepted bytes
were committed. Commit used a temporary message file, ordinary Git hooks and
runtime-git.lock only during Git operations. No declared hook framework was
present and no hook was bypassed. Final worktree/index are clean, mutex released,
and no author check remains active. Owner0 received the explicit path release.

## Combined launch/storage behavior

The rebase preserves upstream private-home preparation, explicit environment,
SQLite/log arguments and launch.storage. Maintenance native admission remains
first. The exact maintenance-target registration plan, provider reservation,
private home, provider arguments, storage arguments, environment, complete exec
arguments and registration marker are all resolved before the one-use startup
request. Exec receives the prepared explicit environment and arguments. Failure
after consumption retains the existing startup-reconciliation contract; there
is no new grant field or schema.

Authoritative codex_restart_required? → registration_restart_required? →
marker_has_semantics? storage comparison remains intact. A missing storage field
is decodable but requires restart; wrong storage remains malformed. Diagnostics
read the same bounded private marker bytes and keep strict decoding for their
other evidence. A separate exact schema/workspace/storage comparison supplies
only the finite `storage` mismatch reason. Wrong storage may also report the
existing missing-contract reason because its authoritative decoder refuses it.
No private home, SQLite/log path, argv or credential is exported in the record.
Absent or unrelated malformed markers do not invent a storage mismatch.

Registration marker reading was factored without changing its private-file,
size-bound, symlink or strict decoder behavior. Diagnostics remain observations;
they do not authorize keeping or restarting a daemon.

Read-only comparison of automatically merged dev-session/archive recovery
changes retained upstream explicit-home propagation and the feature's
maintenance-reader, terminal-restoration and exact original recovery-field gates.
No semantic edit to those paths was needed. Missing retained database/rollout,
symlink, forward-only recovery, provider reservation and exact startup tuple
rules remain. No native/version investigation or live state migration occurred.

## Checks and their limits

All final checks used the repository Nix environment with child DEV_SESSION_*
variables scrubbed and TMPDIR=/tmp. Relevant eight-file fingerprints were frozen
before checking and reverified before commit. Their manifest is
`/tmp/workspace-moved-host-quick.source`, SHA-256
`d9ef5b5b70efd6972bb9299c8971fa60fff920954b01d5f77448dca7f4595ddc`.
Owner0's five pin hashes also matched the frozen inputs after its commit.

New integrated tests compare actual restart admission and diagnostic decisions
for exact/missing/wrong/absent/malformed storage with otherwise identical native
and registration inputs, and assert no private paths in serialized diagnostics.
The production Ruby run_codex path is tested through its real startup helper
with a fake control recorder: preparation failures (retained DB/rollout, symlink,
provider reservation, registration, provider arguments, storage arguments,
environment, marker and admission) never reach startup-launch or exec. The
positive records exactly one request with exact process/invocation/grant tuple
and explicit environment/storage arguments. Existing Go tests separately verify
durable one-use consumption, terminated replacement, recovery and restoration;
the Ruby fake recorder is not represented as native startup acceptance.

Final passing checks:

```sh
ruby -c libexec/workspace-host
ruby -c libexec/workspace-maintenance.rb
ruby -c libexec/workspace-switch-diagnostics.rb
ruby test/workspace_host_test.rb \
  -n '/registration|run_codex|private_codex|storage_restart|archive_recovery|maintenance|restoration|source_recovered/'
ruby test/workspace_host/switch_diagnostics_test.rb
ruby test/workspace_host_test.rb -n '/archive|recovery/'
go -C portal test -mod=readonly ./internal/maintenance ./cmd/workspace-portal \
  -run 'Test.*Startup|Test.*Restoration|Test.*Finalize|TestMaintenanceRecovery' -count=1
go -C portal test -mod=readonly -race ./internal/maintenance ./cmd/workspace-portal \
  -run 'Test.*Startup|Test.*Restoration|Test.*Finalize|TestMaintenanceRecovery' -count=1
git diff --check
```

- Host selected: 28 runs/330 assertions, 3.834431s.
- Diagnostics: 15 runs/640 assertions, 0.073935s.
- Archive/recovery: 33 runs/441 assertions, 8.119175s.
- Go normal: maintenance 0.455s, command 0.686s.
- Go race: maintenance 1.969s, command 3.397s.
- Syntax and whitespace passed. No total elapsed-time claim.

Exact final log/status pairs, all exit 0:

- `/tmp/workspace-moved-host-ruby-final.{log,status}`, log SHA-256
  `6a8f58ae4cf6fe26301ac95697fa2af64c362db0b4cd518de3c273bcfe6d4d4b`;
- `/tmp/workspace-moved-host-archive-final.{log,status}`, log SHA-256
  `6f2e6cdf3bdd104c37cc6b7142aec684ad650183fdd4927d22253673149a1798`;
- `/tmp/workspace-moved-host-go-final.{log,status}`, log SHA-256
  `031a3c3484d446c2ccb8c2f0ee021539ed046e4e47aa212ec672a3368bb1e3c4`.

Earlier failures/stops are disclosed rather than relabeled:

- The initial new grant fixture lacked its selected profile symlink; actual
  production startup correctly refused before a request. The synthetic fixture
  was corrected; the first failed output is `/tmp/workspace-moved-host-focused.log`.
  That wrapper lacked fail-fast behavior, so its aggregate status is not a
  pass receipt. The corrected focused wrapper was fail-fast and passed 5/131
  plus 15/640; final checks above supersede its source scope.
- Fresh Luna/low watcher policy was resolved from installed catalog digest
  495ef662, full_access, native utility dw_af6ea530112c2a5e816254d08d217be90f4f5c713a51db96.
  The first stopped before tests on an overstrict old-head prerequisite after
  owner1's independent VM-only commit. Parent verified unchanged tested bytes.
  The second stopped before tests because it applied relative fingerprints from
  the tracking directory. Neither launched the check or supplies a test receipt.
  Owner0 then completed compile/race caches and committed its frozen pins. The
  remaining checks were known quick and ran inline with bounded output; this
  adjustment was reported to the lead. No long-check or successful watcher claim.

## Next gate

The lead owns combined affected review of the host launch/storage/recovery and
diagnostic interaction plus full moved-baseline history/pin/fixture provenance.
No source ownership remains with an unfinished check. The author receipt should
be linked from lead-owned state rather than used as an independent approval.

Native 0.164 safety evidence stays historical at its original revisions. Native
0.165 admission remains OPEN; the rebase and these source checks prove neither
its capability nor any HUP safety. No native/HUP/VM/probe/product build, runtime
publication, history rewrite beyond owner0's authorized rebase, deployment,
integration, machine reservation or session lifecycle action was performed by
owner2. Deployment remains withdrawn and integration unapproved. Session open.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
