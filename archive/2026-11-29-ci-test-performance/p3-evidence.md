# P3 storage/API coverage evidence

Status: source complete; full-mode API RSpec passed, style-only lint correction
applied; focused Rubocop passed; committed and exclusive index window released. Owner: implementer0. Branch `2026-11-29-ci-test-performance`,
worktree `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin`.
Assigned base and HEAD at source preparation:
`8df386afd5c32d8c03589fa4bd60f77509780a90`.
Committed only the seven owned paths in the lead-assigned exclusive index window;
no hooks installation or push performed by this package. The shared index is
empty after commit and the window is explicitly released.

## Changes and scope

- G1: seven negative request cases: dataset update/delete/inherit, snapshot
  create/delete/rollback, snapshot export creation. Another tenant receives a
  refusal; storage rows/properties/snapshots/copies/references and chain counts
  remain unchanged.
- G3: archive members extracted to stdout and compared by exact sentinel and
  payload SHA256; transferred incremental download received after its full
  base, with live and snapshot version readback. Existing GUID, transaction,
  pool and file assertions retained.
- G4: post-reinstall remote restore checks selected-snapshot text and payload
  SHA256; exported cross-node dataset migration checks destination text and
  payload SHA256, retaining export stop/move/recreate assertions.
- No shared integration helper or production implementation changes, pending
  product repair, or G2 NFS client-enforcement expansion.

## Quick verification

- PASS: `ruby -c` for three modified API resource specs (Ruby 3.4.12).
- PASS: `nix-instantiate --parse` for four modified storage parents.
- PASS: extracted each `testScript = common +` body and ran `ruby -c`; all four
  embedded Ruby scripts parse.
- PASS: `git diff --check` after owned edits.
- PASS: full-mode focused API RSpec, **114 examples, 0 failures**, seed **58726**,
  finished in **15m26s**; lead-reported terminal native operation `...0002`.
- Initial batch exit1 was solely seven `Lint/AmbiguousBlockAssociation` offenses
  in the new negative cases. Added explicit parentheses in those seven cases.
- PASS: syntax and normalized RubyVM AST equality between pre/post parentheses
  for all three API specs, establishing the lint edit changed no parsed behavior.
  Retain the 114-example pass; no wholesale RSpec rerun for this style-only fix.
- PASS: focused Rubocop, three API specs inspected, no offenses. Used the
  lead-provided no-hook API environment with frozen bundle, no install/lock writes.
  An intermediate check identified multiline-block delimiter style in the export
  matcher; `change do ... end` preserves the normalized AST of the passing input.

Prepared command, not independently launched by implementer0:

```sh
VPSADMIN_PLUGINS=all nix develop .#api --command bash -c \
  'bundle exec rspec spec/api/resources/dataset_write_spec.rb spec/api/resources/dataset_snapshot_spec.rb spec/api/resources/export_spec.rb && bundle exec rubocop spec/api/resources/dataset_write_spec.rb spec/api/resources/dataset_snapshot_spec.rb spec/api/resources/export_spec.rb'
```

The initial launch estimate allowed for cold `.gems` preparation, but the
lead-requested checkpoint established that the command was already inside
RSpec/DB execution for about 9m35s; preparation is not the observed current
bottleneck. These component checks are not node integration. Runtime is evidence,
not a pass/fail clock gate. No duplicate environment setup while the lead's batch
holds that window. API shell dependencies and effective lock are verification
inputs. Await its completed outcome; diagnose only a completed failure or explicit
escalation. Follow-up fixes should use changed/failing example IDs or locations
where appropriate, preserving compatible completed passes instead of repeating
all three whole spec files. No further process/log polling is assigned.

## Prepared real-node verification

Only after intended commits, quick checks and mandatory final review, run the
four exact parents using the existing runner and preserve native results/logs:

```sh
./test-runner.sh test --jobs auto \
  storage/snapshot-download-full-archive \
  storage/snapshot-download-incremental-transfer \
  storage/restore-after-reinstall-remote \
  storage/dataset-migrate-with-exports
```

These are known multi-minute real-node tests; retained historical timings are
context, not new-input proof. Use the monitor skill; retain source/input and
derivation receipts plus completed case results through genuine interruptions.
Stop/investigate an unexpected local kernel build under workspace policy.

## Selection and residuals

`storage/dataset-migrate-with-exports` is a declared three-VM scenario with no
pending/skip marker and existing source/destination export-path assertions. It
lacked `ci` at the base. This package adds destination payload proof but leaves
membership to implementer1's central backend/exact/weekly metadata. No local tag
edit; live pass evidence is still pending.

Communicated to implementer1: API-spec-only changes use the existing storage API
topic; test-only changes select their exact parent. Archive generator/output
selects archive; incremental source/send/recv/transfer selects incremental-transfer;
reinstall/rollback/history selects restore-after-reinstall; exported dataset
migration/export relocation selects dataset-migrate-with-exports. All four remain
weekly and affected variants promote immediately.

G2 real NFS client permissions/content enforcement remains a disclosed
preexisting residual, not an automatic retirement gate. Browser form/request/
render parity stays with implementer2. Pending history contracts stay unchanged.
No numeric duration promise.

## History, contract and documentation

Test-only edits change no production API declarations, schema, wire protocol or
persisted format; generated-client synchronization is not applicable. No
migrations. No deployment or integration is authorized here. Intended history is
one focused coverage commit after the lead assigns an exclusive index window;
append its exact head then.

Project authoring/selection documentation belongs to implementer4/implementer1;
this package supplies test guarantees and command/selection evidence. No new
production behavior documentation is required. Review should assess denial
side effects, stream base/target readback, cleanup and preservation of prior
assertions. API component and real-node results remain explicit verification
gaps until recorded completion.

## Frozen input hashes

| Owned path | SHA256 |
| --- | --- |
| `api/spec/api/resources/dataset_write_spec.rb` | `321a82b7d651b4801754b5957e09162520dbd56f8bc009f60b9a9fe9ae329a3b` |
| `api/spec/api/resources/dataset_snapshot_spec.rb` | `67117c40b80cbe3d39cbca9f336b47f4fc77a6f79fd238eb1373ee8fbba7035c` |
| `api/spec/api/resources/export_spec.rb` | `20f34c20b8f85eb23e13fa948d5860f57f07c830d1cdcd7d62c71b0576ee294b` |
| `tests/suite/storage/snapshot-download-full-archive.nix` | `6d7f7192b0975a05b38848f80f9334a2ddff64850db61ec61bd48cf29ed6f22c` |
| `tests/suite/storage/snapshot-download-incremental-transfer.nix` | `97992bae51a6f68aa3ece52f92130574b073ac21b081518d7669ccb057e481b4` |
| `tests/suite/storage/restore-after-reinstall-remote.nix` | `59a77159903ae095b59ba943c2020733448f0a8d615f61f2f52a5743d152c0ff` |
| `tests/suite/storage/dataset-migrate-with-exports.nix` | `e0392f7c0a8ad6b0c29eebca85ebdcc60c2299d0eb58935fb6319d811e814775` |

Read-only hook verification: repository declares `.overcommit.yml`; executable
canonical `hooks/pre-commit` and `hooks/commit-msg` are Overcommit entrypoints.
No installation/mutation was performed by implementer0. Hook execution remains
mandatory in the lead-assigned commit window.

## Lead-requested overrun checkpoint

One bounded read-only inspection during native API operation `...0002` found no
`p3-api-check.log` under session tracking. Exact owned command tree at the sample:
shell PID 1214765 (639s), RSpec via bundle PID 1235219 (574.9s, state R), MariaDB
PID 1235692 (571.1s, state S). No active Nix-builder or bundle-install descendant.
This identifies RSpec/DB execution as the current phase, rather than continuing
cold preparation. A process-state sample does not establish forward example
progress or a hang. No log/terminal result was available in that bounded read;
root cause remains unknown. Existing utility retained observation; no polling,
command duplication, kill/rerun or source edit occurred.

## Terminal API result and retained dependency identity

The lead reported operation `...0002` terminal: RSpec 114/0, seed 58726, 15m26s;
Rubocop alone caused exit 1 with seven autocorrectable ambiguous-block warnings.
P2 metadata setup had a separate pre-RSpec `PS1`/shell-hook failure and did not
change logical dependency inputs. Lead-verified effective API Gemfile.lock SHA256:
`fa4ca15930c47bc1e20847984343a09dac26d35bf5eef458294e258ec850926f`.
No P3 source cases were duplicated for that setup retry.

The first frozen-input table above is the executed RSpec input. After only the
seven parentheses changes, the API spec hashes are:

| Path | SHA256 after style correction |
| --- | --- |
| `api/spec/api/resources/dataset_write_spec.rb` | `26b9b65b30e719b0ac589dc4c9556d51fabed299c11f743c56452318507fbf88` |
| `api/spec/api/resources/dataset_snapshot_spec.rb` | `645287504d4070f0040542bdc2413bf2cdd61fca1ab733192963ae6f764c4913` |
| `api/spec/api/resources/export_spec.rb` | `3027bd202f5b635d56043a6977ed307970021725f480b6dc2f60eb68c8c9982a` |

The four node scenario inputs are unchanged and still await post-review execution.

## Final lint correction and quick-check completion

Sourced lead-provided `api-dev-env-no-hook.sh` only (SHA256
`8f8b858d15cbea851236b43c88478c01942c5e0ed82af80dd630bc49535e29b2`),
then set the existing worktree API Gem variables, `BUNDLE_FROZEN=true`,
`VPSADMIN_PLUGINS=all`, `RUBYOPT=-rbundler/setup`, pinned OS source
`/nix/store/dmfpxayn42w7b4kym8sdps3amh8n0239-source` and version `26.05.0`.
No shellHook eval, install or dependency mutation. Focused Rubocop returned
**three files inspected, no offenses**, exit0. Effective API lock SHA256 before
and after both lint invocations stayed
`fa4ca15930c47bc1e20847984343a09dac26d35bf5eef458294e258ec850926f`.

The export matcher now uses parenthesized `change do ... end`; normalized AST
equality against the114/0 executed input and Ruby syntax pass. Other six
parentheses-only matcher corrections retain their earlier AST proof. No API
RSpec repeat is necessary for these style-only changes; its passing result and
original input identities are retained. Final corrected API hashes:

| Path | SHA256 |
| --- | --- |
| `api/spec/api/resources/dataset_write_spec.rb` | `26b9b65b30e719b0ac589dc4c9556d51fabed299c11f743c56452318507fbf88` |
| `api/spec/api/resources/dataset_snapshot_spec.rb` | `645287504d4070f0040542bdc2413bf2cdd61fca1ab733192963ae6f764c4913` |
| `api/spec/api/resources/export_spec.rb` | `992565c8cd981cac1213144331c477c10a59e4bff49492dd7718c771d88fd0df` |

## Commit and hook receipt

P3 commit: `201db6d4b664a9a58f0e082abce5018ef7e9a3b4`
Parent/base: `8df386afd5c32d8c03589fa4bd60f77509780a90`
Committed tree: `19209c2df9825de3b03ab7b1a4a64f8ffe554117`
Subject: `tests: verify storage ownership and payload preservation`
Exactly the seven paths above, +206/-1. No migrations or production API changes.

Normal hooks: Nixfmt, MigrationSpecs, VpsadminApiI18n, VpsadminWebuiI18n and
RuboCop all passed. Commit-message hooks passed with two TextWidth warnings for
74-column body lines, within repository 80-column requirement. No hook bypass.

Overcommit 0.76 normally stashes/resets unstaged files; lead approved running the
normal hooks and commit against a clean materialization of the staged tree in
an ignored/untracked own-session `.gems/p3-commit-view-*` directory with the
verified own Git directory/shared index/HEAD. That view had no unstaged diff,
so unrelated concurrent peer source was never stashed/reset or copied over.
Captured root Nix environment retained its packaged GEM_PATH. A first HEAD
guard rejected an assumed Git-directory suffix before any commit command; the
actual directory from the existing receipt was then used. An initial hook
activation failure was resolved by retaining Nix's packaged gem paths. An API
i18n hook failure identified missing ignored dependency inputs in the clean
view; copying the immutable full API lock and linking its prepared gem directory
into the view resolved it. No main API dependency installation/mode mutation
occurred. These were view-preparation fixes, not source changes or RSpec reruns.

Postcommit checks: parent and committed tree equal the recorded preparation;
commit contains exactly seven owned paths; main owned file hashes match their
accepted inputs; all seven main owned paths are clean; shared index empty;
clean view unchanged by hooks. Commit process exited 0. Exclusive Git index/commit
window released explicitly in lead report. No push, merge or deployment. Four
real node scenarios remain pending the whole-change final review/verification
phase. No next package was accepted or started by this receipt.
