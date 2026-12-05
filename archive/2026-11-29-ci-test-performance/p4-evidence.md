# P4 operation and API coverage

Status: P4 accepted and committed as
`ca1d37e1419451582e1df80afe489d1dcf5789b0`. Focused full/core and normal
hooks passed; exclusive index/commit window released. Real-node C7 execution
remains pending the whole-change final review.

Worktree:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin`

Branch: `2026-11-29-ci-test-performance`.
Assigned base and current HEAD at source preparation:
`8df386afd5c32d8c03589fa4bd60f77509780a90`.

## Owned changes and guarantees

| Contract | Owned existing file | Added coverage |
| --- | --- | --- |
| C4 finance mutation refusal | `api/spec/api/plugins/payments/user_account_spec.rb` | Anonymous, normal-user and support Update requests return 401/403 and leave the complete account row plus user expiration unchanged, despite requested money/date changes. Existing administrator positives retained. |
| C4 incoming-payment mutation refusal | `api/spec/api/plugins/payments/incoming_payment_spec.rb` | The same three roles cannot change incoming payment state; complete payment row, including amount/state, stays unchanged. Existing administrator and validation cases retained. |
| C5 change-request alternatives | `api/spec/api/plugins/requests/change_spec.rb` | Admin deny/ignore persist exact state, admin, reason and mail sequence while full name/email/address stay unchanged; repeating the resolution fails with state error and leaves request/user/chain count unchanged. Anonymous/user/support deny/ignore leave request/user unchanged and create no chain. Existing approve, hard-deleted applicant and missing-user negatives retained. Existing generic resolve-chain mail-policy proof is reused. |
| C6 heterogeneous search | `api/spec/api/resources/cluster_spec.rb` | Exact VPS hostname identity; address searches return exact network/IP/VPS-or-export/owner identities; numeric searches return exact VPS/export/transaction-chain identities. Resource/attribute/value are strings and IDs integers. Existing anonymous/normal/support authorization gates and user/DNS search tests retained. |
| C7 forced power completion | `tests/suite/vps/start-stop-restart-boot.nix` | CLI/API restart and stop with `force: true` must complete their chain, persist `kill: true` in the actual transaction input, reach actual osctl running/stopped state and report the matching API state. Starts after forced stop before the existing rescue-boot/MOTD proof. No replacement with fake completion. |

No production files, API declarations, routes, metadata, schemas or migrations
changed in this package. Its API base-to-working-tree diff is specs only, so
generated-client synchronization is not required. No migration lineage or
published history was rewritten. The lead owns final whole-branch assessment.

## Checks and exact inputs

Known quick checks passed:

- `ruby -c` for all four owned API specs.
- `nix-instantiate --parse tests/suite/vps/start-stop-restart-boot.nix`.
- Extract the parent-local Ruby `testScript` string and pipe to `ruby -c`.
- `git diff --check -- <five owned paths>`.

The checks above establish syntax/whitespace only, not example correctness or
node execution. Targeted RSpec must execute with real Rack/API and isolated DB;
the four files are already covered by existing `plugins` and `platform-config`
API topics, with no new file/topic membership.

Source SHA256 at the syntax checkpoint (update after any owner fix):

| File | SHA256 |
| --- | --- |
| `api/spec/api/plugins/payments/user_account_spec.rb` | `fcc53718dc0ce745a0d9aa474bb60f4cd828c986518af0861a11c86b3194b8cf` |
| `api/spec/api/plugins/payments/incoming_payment_spec.rb` | `cb0f36095f6154847282d28d4c5a80b190dfff892787684afc1388a7be838eca` |
| `api/spec/api/plugins/requests/change_spec.rb` | `51bddbef6f688c39241d406fcbb094f4cef74263aa1dd3fcb5c4f69df5df8b29` |
| `api/spec/api/resources/cluster_spec.rb` | `82c70d32fe186ec4d9128bebde427ddaf94079e5c2b40df5236df62384d660f2` |
| `tests/suite/vps/start-stop-restart-boot.nix` | `c769470bda645791ac1a2937146d18077e4fe12ca2825ffdebe4acb50b6d67e8` |

Initial first-proof selection: focus on the 18 new examples and five nearest existing
positive controls, not all examples in these four files. Full mode predicts 23
executed examples; core predicts five cluster examples executed and 18 plugin
examples pending. These are source counts until actual results arrive. Preserve
the final independent full/core topic matrix; passing this focused set does not
mean the four complete spec files passed. Each RSpec process uses its own automatic
isolated DB and native JSON result under this session; Rubocop still covers all
four changed specs even if an RSpec process fails. Capture each exit status and
fail the aggregate if any command fails. The lead owns environment serialization
and P2 metadata priority; P4 must not duplicate preparation or lock mutations.

After all intended commits/quick checks and mandatory independent review, run
the existing lifecycle parent through the monitored real-node integration path.
Its runtime is not measured here; no numeric clock gate applies. Preserve
completed results and valid input receipts on a genuine interruption.

### First result and bounded fixture correction

Lead-owned operation ending `0004` reported **23 examples, four failures**:
three new search setups called undefined `create_vps!`; one called undefined
`create_export!`. The other 19 examples passed. Rubocop on all four changed API
specs was clean; the effective API lock remained at the lead's `fa4ca` receipt.
Retain that passing finance/request evidence and the existing DNS control.

Cause: `CoreResourceSpecHelpers` is loaded by support discovery but is not
globally included. Existing resource specs explicitly include it where needed.
The search subgroup now includes that existing module; no fixture reimplementation
or production change. Global inclusions providing `with_current_context` and
`build_transaction_chain!` were also verified. A DB-free source-unit check loaded
the module and confirmed both helper methods and required keyword parameters;
Ruby syntax and `git diff --check` passed after the fix.

Corrected full-mode proof ran only the four failed search examples plus one nearest
existing DNS positive control:

```sh
bundle exec rspec spec/api/resources/cluster_spec.rb:388:401:420:440:467 --format progress --format json --out /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-ci-test-performance/p4-api-search-full-results.json
```

Lead-owned operation ending `0006` passed all five examples with zero failures
in 115 seconds; Rubocop on `cluster_spec.rb` was clean. The effective full-mode
lock stayed at the lead's unchanged `fa4ca` receipt. Retain unchanged lint on the
other three files and the 19 initial passing examples; the required changed
full-mode cases plus controls are now proven without a four-file rerun.

Core uses the full accepted line-filter set below, with the corrected five search
lines, after all full-mode readers finish. Expect 23 examples total: five cluster
passes and 18 plugin examples pending. The initial four failed setups remain
recorded, not relabelled as successes.

## Selection and browser dependencies

- P1: lifecycle parent remains in backend/weekly inventory and the bounded
  power/core probe set; stop/restart implementations promote it directly.
  Existing spec-file changes do not justify broad backend fanout. Shared
  transaction changes still require the common engine consumers documented in
  [operation-coverage.md](operation-coverage.md).
- P2: mock browser assertions retain the exact force flags/sidebar requests,
  feedback, render and role behavior. C7 real completion remains in the
  lifecycle parent. C5/C6 real query/resolution and C4 refusal guarantees remain
  in Rack/API specs, independent of fixture responses. P4 has not yet supplied
  a passing runtime receipt for them.
- Existing `vps/migrate-with-descendants` and `vps/migrate-interrupted-rsync`
  are declared but lack old `ci` tags. Both must receive explicit backend and
  weekly membership/disposition through P1. Their existing data/failure/retry
  assertions remain untouched and unexecuted in this package; do not certify
  their current pass status from source inspection.
- `vps/clone-remote-consistent-keep-snapshots` retains its explicit pending
  source-snapshot contract. Pending is not passed coverage. No unrelated product
  repair or new NFS/console/traffic/namespace hardening was introduced.

### Monitored API batch fragments

Lead decision: use the declared Nix API shell separately for each mode, with
serialized effective `Gemfile.lock` writes and hash receipts, reusing cached
gems. The prepared immutable `api-dev-env-no-hook.sh` may be used for concurrent
full-mode readers with separate isolated DBs. No Gemfile copies or duplicate
preparation. Core setup follows all full-mode readers. P2 metadata capture has
priority; the lead combines its separately captured exit status with the P4
statuses below. P4's four specs are frozen for this batch.

Full-mode argv prefix, from the worktree root:
`["env", "VPSADMIN_PLUGINS=all", "nix", "develop", ".#api", "--command", "bash", "-c", <body>]`.
Append this body after P2 capture (without a prior `set -e` exit on capture
failure); retain P2's exit code separately:

```bash
set -u
p4_specs=(spec/api/plugins/payments/user_account_spec.rb spec/api/plugins/payments/incoming_payment_spec.rb spec/api/plugins/requests/change_spec.rb spec/api/resources/cluster_spec.rb)
p4_examples=(spec/api/plugins/payments/user_account_spec.rb:110:134:143 spec/api/plugins/payments/incoming_payment_spec.rb:156:174 spec/api/plugins/requests/change_spec.rb:439:461:496 spec/api/resources/cluster_spec.rb:388:401:420:440:467)
sha256sum Gemfile.lock
p4_full_status=0
bundle exec rspec "${p4_examples[@]}" --format progress --format json --out /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-ci-test-performance/p4-api-focused-full-results.json || p4_full_status=$?
p4_rubocop_status=0
bundle exec rubocop "${p4_specs[@]}" || p4_rubocop_status=$?
printf 'P4_STATUS full=%s rubocop=%s\n' "$p4_full_status" "$p4_rubocop_status"
sha256sum Gemfile.lock
# Lead combines these with p2_capture_status before exiting the full-mode batch.
```

Core-mode argv prefix:
`["env", "VPSADMIN_PLUGINS=none", "nix", "develop", ".#api", "--command", "bash", "-c", <body>]`.
Run after full mode has finished, even when the full-mode batch failed:

```bash
set -u
p4_examples=(spec/api/plugins/payments/user_account_spec.rb:110:134:143 spec/api/plugins/payments/incoming_payment_spec.rb:156:174 spec/api/plugins/requests/change_spec.rb:439:461:496 spec/api/resources/cluster_spec.rb:388:401:420:440:467)
sha256sum Gemfile.lock
p4_core_status=0
bundle exec rspec "${p4_examples[@]}" --format progress --format json --out /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-ci-test-performance/p4-api-focused-core-results.json || p4_core_status=$?
printf 'P4_STATUS core=%s\n' "$p4_core_status"
sha256sum Gemfile.lock
exit "$p4_core_status"
```

The lead's outer monitored driver must capture each mode's exit status without
skipping core after a full-mode failure, and return failure if P2 capture, full
RSpec, Rubocop or core RSpec failed. The JSON result paths were verified
Git-ignored. Passing shell setup is not passing specs; preserve each result.

P4 source edits are held steady for targeted checks. Further browser VPS work
requires a separate explicit package after this package is reported for
acceptance; it is not an implicit queue.

Stable session:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/

## Accepted results and commit receipt

- Full-mode native `0004`: 23 examples, four fixture failures and 19 passing
  examples retained; Ruby example duration 150.927 seconds. All four changed
  API files passed Rubocop. Actual failed setups and their correction are
  recorded above, not masked.
- Full-mode corrected search native `0006`: five examples, zero failures,
  Ruby example duration 72.948 seconds (115 seconds operation elapsed); cluster
  Rubocop clean. This plus the retained 19 covers the required changed full-mode
  cases and controls; it is not a four-file whole-suite claim.
- Core-mode native `0008`: 23 examples, zero failures, 18 pending, five executed;
  Ruby example duration 64.504 seconds (77 seconds operation elapsed). Pending
  reasons are exactly `requires plugins: payments` and `requires plugins: requests`.
- Full-mode effective API lock before/after:
  `fa4ca15930c47bc1e20847984343a09dac26d35bf5eef458294e258ec850926f`.
  Core-mode effective lock before/after:
  `c5a26a5fcb8f588d5cc15de167eee653b49de611a48019605e92df747db889dd`.
  Raw native RSpec JSON is in `p4-api-focused-full-results.json`,
  `p4-api-search-full-results.json`, `p4-api-focused-core-results.json` under this
  session (ignored); lead owns native operation/input receipts.

Commit parent: `201db6d4b664a9a58f0e082abce5018ef7e9a3b4`.
Commit tree: `9699306134bc36b51c22bcbe7b6782f9e26426cb`.
Commit: `ca1d37e1419451582e1df80afe489d1dcf5789b0`, exactly five owned paths,
217 additions and two removals. No production declarations, migrations or
history rewrite; no client synchronization required for these test-only changes.

Normal Overcommit pre-commit hooks Nixfmt, MigrationSpecs, VpsadminWebuiI18n,
RuboCop and VpsadminApiI18n passed. Commit-message hooks passed with two
72-column body warnings, within repository's 80-column requirement. No bypass.
The owned Git process (tool session `54517`) exited zero and is finished.

Following the approved P3 protocol, hooks ran against a clean staged-tree view
at `.gems/p4-commit-view-dditqa28` with the actual shared index and HEAD, not the
main peer-dirty checkout. Ignored root lock was copied from the prepared root;
immutable full API lock was copied from the P3 own-session view and cached API
gems linked. Root no-hook Nix declarations retained packaged GEM_PATH. Full mode
and BUNDLE_FROZEN matched the view's full lock; the main core lock was unchanged.
No install, shellHook eval, stash/reset or source copyback occurred.

Postcommit verified: exact parent/tree/owned path set, five main file hashes
unchanged from accepted inputs, five owned paths clean, shared index empty,
clean view unchanged, full view lock and main core lock unchanged. The ignored
`.gems/p4-commit-view-receipt.json` retains exact preparation and postcommit
identity. Window release and capacity were reported to the lead. No push,
integration or deployment was performed.

## Descendant migration runtime diagnosis: full run 46338613815/1

Bounded diagnosis only, assigned after accepted P4/I2 packages. Exact tested
source and current clean HEAD:
`71b79e2c439031aa96e85546bc9c0f31b627ccb9`. No source, index, history,
reproduction/check, VM, native-runner or CI action was performed. Existing local
artifacts were read; no second download or whole-run audit was made.

**Finding: exposed preexisting fixture-capacity defect, not a new migration
regression.** `vps/migrate-with-descendants` fails at the `vps_migrate` API call,
before chain creation/transfer or any destination data assertion. The API returns
500 with `no suitable pool available on vpsadmin-node2.lab for 30720 MiB` from
`api/models/pool.rb:81`, called by
`api/models/transaction_chains/vps/migrate/base.rb:109`. Its rollback diagnostic
has no remaining locks or mounts; that does not prove migration completion.

The test leaves both descendant `refquota` arguments at the shared helper's
10,240 MiB default. Together with the 10,240 MiB VPS root, the existing
`required_dataset_tree_diskspace` sum requests30,720 MiB. The exact evaluated
machine config gives node1 and node2 a20G tank disk. The retained destination
pool2 reply is online/open/hypervisor with `total_space:19344`, `used_space:0`,
`available_space:19344`, `max_datasets:100`, no maintenance lock. Node2 keeps
reporting pool metrics through05:13; after failure its actual ZFS tree has18.9G
available and no migrated VPS. This is a capacity rejection, not a missing pool,
stale registration, source cleanup failure, or failed data transfer. The existing
selector requires enough available MiB and projected fill below95%; no production
admission rule should be loosened.

The test, shared quota defaults, pool selector, migration setup and pool-space
sum have no diff between the exact original default
`8df386afd5c32d8c03589fa4bd60f77509780a90` and the run head. The descendants
parent was previously declared outside CI and is newly included in exhaustive
qualification. This run exposes that old setup mismatch. It does not establish
that the case ever passed before this branch. Immediate sibling inspection:
`clone-with-descendants-and-mounts` already gives its child an explicit128 MiB
quota; `migrate-interrupted-rsync` uses the separate dataset-migrate explicit-pool
path, not this VPS automatic destination-pool admission. No same-cause sibling
edit is proposed.

Retained evidence (all under worktree `.gems/p5-full-46338613815-1/`):

- `failures/os-test-vps__migrate-with-descendants-1564a7a8/test-runner.log:12–17`
  contains the failed CLI call and admission diagnostic.
- That directory's `services-shell.log:1322–1353` contains destination pool2's
  online capacity reply; `:2790–2793` identifies the API rejection stack.
- Existing `test-logs.zip` (artifact15358760758), member
  `os-test-vps__migrate-with-descendants-1564a7a8/node2-shell.log:560–568`, records
  current pool probes; `:810–825` records destination ZFS availability/no VPS.
- Native artifact15357524427, extracted
  `receipts/results/events/result-20261130-32378-lyw0e7.tmp.json`, records required
  default-script failure in554.754255737s; corresponding parent
  `result-20261130-32378-efc0mq.tmp.json` records651.222191748s, no kernel failure.
- Both receipts bind evaluated input SHA256
  `177977f4bd03161bed56150f0174b4479742e52623dd27165e27168010be3071`.
  Retained input file
  `receipts/results/inputs/1564a7a86ad138228accf35d2a6b2b6b320ba32503218ba3797dfcb1307fcc62-final-177977f4bd03161bed56150f0174b4479742e52623dd27165e27168010be3071.json`
  freshly hashes to that value; archived config also shows the20G disks.

**Smallest correction proposal, not implemented:** change only
`tests/suite/vps/migrate-with-descendants.nix`, setting `refquota:128` explicitly
on the child and grandchild fixture creations. The root remains10,240 MiB; total
admission becomes10,496 MiB, about54.3% of the observed empty destination pool.
This follows the immediate clone fixture precedent and leaves the root/child/
grandchild known-text proofs, guest sentinel/checksum and destination running/
source-container-absence assertions unchanged. No larger shared VM disks, global
helper-default change, production/API change, assertion weakening, or expected
failure classification is needed.

After a source-fix release: Nix/embedded-Ruby syntax and exact diff checks should
be seconds using declared cached tooling; no new broad unit suite is justified
for two explicit fixture kwargs. After the required commit/review handling, the
smallest faithful runtime proof is the whole exact parent
`./test-runner.sh test vps/migrate-with-descendants`. Prior failed parent cost
was651.22s, with3 VMs totaling24 GiB/16 vCPUs (services8 GiB/8 CPU, nodes each
8 GiB/4 CPU). Successful transfer and final assertions add unmeasured work;
expectation is prior preparation/guest cost plus that work, cache dependent,
without a duration pass/fail gate. No reproduction has been launched.

Owner4's existing triage retains121 passing backend scripts, including P4's
force-power lifecycle and P3's four changed storage proofs. This diagnosis does
not relabel or repeat them; the proposed one-file fixture edit affects only this
parent. The full failed run cannot advance the qualification baseline. P2
browser-parent/real-wire failures remain implementer2-owned.

### Released one-file capacity correction: source/quick ready

The lead accepted the diagnosis and released exactly
`tests/suite/vps/migrate-with-descendants.nix`. Both descendant fixture calls now
pass `refquota:128`; root10,240 MiB, production admission, disks/topology, payloads
and every migration/guest/source-cleanup assertion remain unchanged. Diff is
+4/-2 (the comma plus explicit kwarg at each call). This supersedes the earlier
"not implemented" proposal status; successful runtime remains unproven.

Base/current HEAD `71b79e2c439031aa96e85546bc9c0f31b627ccb9`;
file before SHA256
`1c59480d841b3780c7271e8c9c475ef475019524a384bc455417a903fec436a3`,
after SHA256
`fa7d8b872e525c7a696999f1bdcad05e17b052dbbff68430e3a73c1b25d14f0d`.
Source and quick-check argv/exit receipts are retained at ignored
`.gems/p4-descendants-capacity-receipt.json`.

Quick checks passed (each actual exit0): declared cached nixfmt1.5.0 `--check`,
`nix-instantiate --parse`, and scoped `git diff --check`. No new tests mirroring
the kwargs, API/DB environment, VM/native/CI run or history/index operation.
All other source is outside this fix; original121 backend passes remain scoped
to their original input receipts.

Prepared no-guest JSON build/evaluation, using the actual pinned native runner's
`NixCli#build_test_json` arguments (not executed):

```sh
nix-build /nix/store/33m7zqaxlkby67k1ppvq06q8vm6m3wlr-test-runner/nix/evaluate-tests.nix \
  --arg repoRoot /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin \
  --argstr system x86_64-linux --argstr mode testJson \
  --argstr testPath vps/migrate-with-descendants --argstr testArgsJson '{}' \
  --no-out-link
```

This prepares the serialized native test config and may realize referenced Nix
closures; it never invokes the test evaluator/guests. Coordinate its optional
execution with the lead's P2 preparation batch rather than launching it here.
The whole exact parent runtime remains required after commit/appropriate focused
review: prior651s plus cache/transfer variability is cost evidence, not a
passing deadline. Source is frozen pending the lead's history window.

### Separate validation of operation0015's completed Nix output

Operation0015 remains overall **failed**: its Nix evaluation completed, but the
transmitted post-evaluation Python snippet raised a SyntaxError. The lead
released only a separate pure validation of the already-written JSON; no Nix
reevaluation, guest, source/index action or P2 check was repeated.

The local Python validation exited0 and passed all6 agreed assertions: name
`vps-migrate-with-descendants`, `expectFailure:false`, only `default` script,
exactly2 serialized `refquota:128` arguments, and node1/node2 first disks still
`20G`. Returned machines are node1,node2,services. Validated file:
`<worktree>/.gems/p4-descendants-config.json`, SHA256
`fa5d0f6981e825430b54925cb0c945d1466de692cf3da6b7f602a761b03fb2d5`.

The separate check freshly confirmed HEAD
`71b79e2c439031aa96e85546bc9c0f31b627ccb9` and source SHA256
`fa7d8b872e525c7a696999f1bdcad05e17b052dbbff68430e3a73c1b25d14f0d`.
Current flake.lock SHA256 is
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`;
operation0015's successful flake guard remains its input provenance. This is
serialized config proof only; exact whole-parent runtime is still required.

## Focused runtime0016: launcher socket-path failure before setup

Exact reviewed/published head `016f79fc031ace9332dca1182ca3e4d0c8874778`.
Only completed descendants case evidence was inspected while the original
utility/tool17872 continued wire/browser work; that runner was not polled,
interrupted, relaunched or otherwise mutated. No active sibling logs were read.
No source/index/head/check/VM/history/CI action was taken.

The descendants default script failed after7.630813747s; parent after
260.968798839s, with no kernel failure. The first concrete error at
10:10:55CET is `UNIXServer#initialize: too long unix socket path (171bytes given
but108bytes max)` in pinned osvm `shell.rb:52`, during machine startup before
fixture setup. This is a local launcher-path defect, not a migration/data
regression. No pool/VPS creation or migration API call ran; this attempt did
**not** cross the earlier quota-admission boundary. The completed input does
contain both corrected `refquota:128` arguments.

Evidence root is worktree
`.gems/p5-local-focused-016f79fc031a.jeTWoSbs/`:
`state/os-test-vps__migrate-with-descendants-1564a7a8/test-runner.log` tail;
completed events `result-20261130-975720-okr1en.tmp.json` (script) and
`result-20261130-975720-nw9tj5.tmp.json` (parent). Both bind input SHA256
`994dd8f723f940eb172ad3db130d7eb3ad9e4789fe2cb610a9bff1cd306f6023`;
the retained final input freshly hashes to that value. The completed services
shell log contains only2 lines, consistent with failing before its shell starts.

Pinned runner `Executor#test_sock_dir` constructs
`File.join(state_dir,'socks')`; osvm adds a16hex socket hash and `-shell.sock`.
The current long absolute worktree `.gems/.../state` root yields171bytes.
Pinned CLI supports `--state-dir`; it exposes no separate socket-directory flag.
The same construction applies to the other parents, so a matching startup
failure is possible there; that is a source-based prediction, not a report of
unread active results.

Smallest next correction is launcher-only: after the original utility joins,
use a fresh short absolute state root such as
`/tmp/p5f-016f79.<unique>/state`, while retaining normal session-owned result/log
artifacts and exact reviewed-source guards. Do not move/symlink/change the live
state root. No dataset quota, topology, production admission or payload/guest/
cleanup assertion needs another edit. Re-run only required missing runtime
coverage through the lead's existing native batch/accounting; old121 passing
backend cases keep their original input scope. Source remains frozen. Next
dependency is the lead/launcher owner's short-state decision after active
verification finishes; implementer3 retains descendant follow-up ownership.

## Focused runtime0017: descendant migration PASS retained

The corrected whole exact parent passed at reviewed/published head
`016f79fc031ace9332dca1182ca3e4d0c8874778`, tree
`93ffa511cf6eb9702f13bfd5f8b7d0ae9b388e58`. Retained local-native source receipt
records clean source and flake.lock SHA256
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
This follow-up only read existing completed receipts and four relevant log
lines; no source/check/VM/CI execution or download was performed.

Evidence root: worktree `.gems/p5-local-focused-016f79fc031a.B97tP1ZV/`.
`local-native.json` binds those source inputs. Completed script event
`results/events/result-20261130-1168248-xqa00a.tmp.json` records required
`default` success in982.782223595s; parent event
`result-20261130-1168248-6ao932.tmp.json` records success in1306.841540882s,
with `kernel_failure:false`. Both bind evaluated input SHA256
`a6abbfe3f2145565cfe25ab8697136c9a172156a453594944eb5f48f846d644a`;
its retained attempt0 and final input blobs freshly hash to the same value.
The state log
`/tmp/p5f-016f79.HcdGJrAv/state/os-test-vps__migrate-with-descendants-1564a7a8/test-runner.log:3527–3530`
records the one actual example succeeding in394.53s. These times overlap and
must not be summed; all passed regardless of exceeding the earlier failed-run
cost observation.

This successful unchanged example crossed the previous admission boundary,
completed migration and retained the original assertions: done chain,
destination running/node placement, actual guest sentinel/checksum proof,
original source container absent, and distinct root/child/grandchild dataset
payloads on the destination. This does not extend source-container absence into
an unasserted source-ZFS-subtree deletion claim. The explicit descendant quotas
fit the existing20G topology without changing production admission or weakening
data-preservation checks.

This is the valid descendant pass for the proven exact inputs. Operation0017's
whole21-script proof remains failed because20 P2 scripts failed; the descendant
success is preserved independently and is not an aggregate qualification pass.
Do not rerun descendants merely for unrelated P2 fixes. Existing121 backend
passes retain their original input scope. The earlier failed0016 launcher
attempt remains a failed attempt, superseded for descendant execution by this
successful short-state run, not relabelled as success.

## Package0059: separate support-page rendering diagnosis

Read-only diagnosis at frozen published/reviewed source
`15a293e3d6287483b5ec111acd3aa828c4a7e36f` (tree prefix `ca494b4e`). Prior
packages were complete/accepted and capacity was confirmed. Event0024 is a
completed failed run; no runner, source/index/ref, build/generation, DB, HTTP
listener/server, browser/guest, CI or retry action was performed. Only ignored
scratch was written for permitted sub-second pure owning-function probes.

The first support failure is in retained state
`/tmp/p5f-15a293.d9ToD1rf/state/os-test-webui-fd1a3b33/test-runner.log:8330–8397`:
all21 Node preflights and six profile parsers pass, actual login at support spec
line78 succeeds, then incidents.list navigation line79 fails. The log does not
retain a numeric HTTP status, PHP exception body, or nested fixture-verification
error. Those remain unknown; the generic AggregateError is not the cause.
The unit-test `fixtureResult` for scenario `read` is unrelated to this journey.
No20-script accounting was repeated.

### Concrete owning-page failures reproduced

Actual0024 prepared suite
`/nix/store/dh7vky60bycd7bs47950njh3505a3yzx-webui-prepared-suite` supplies the
unchanged support factory, projected per-role description and authored responses.
A finite directCall-only PHP client returns those explicit GET replies and throws
on undeclared calls; it cannot make HTTP requests. The actual product functions,
XTemplate and pagination render the owning functions with finite post-login
session/GET globals. Login itself was not reimplemented or retested.

| Reached function / exact seam | Reproduced exception and boundary | Smallest consumed-read correction for owner2 |
| --- | --- | --- |
| User `incident_list`, incidents.forms105 → functions.lib727 | Resource filter invokes `ip_address_assignment.index`; support user closure declares only `show`. Actual HaveAPI throws `ObjectNotFound: 'index' is not an action nor a resource` at Resource.php140 after `vps.index`, before `incident_report.index`. | Include the real user `ip_address_assignment.index`; its finite assignment route already exists. The current prepared union contains this actual action for another consumer. |
| `oom_reports_show`, oom_reports.forms156 | After `oom_report.show`, `$r->task->list()` calls on false because nested `oom_report.task` is absent from the support profile. | Declare `oom_report.task/usage/stat#index` for the authenticated roles and explicit finite child GET responses. The same function later calls usage227, stat241 and task271; do not fix only its first missing child. |
| Anonymous `outage_details`, outage.forms702 | After `outage.show`, `language.index` and `outage.entity.index`, `$outage->handler->list()` calls on false. Anonymous closure omits that child. | Include actual anonymous `outage.handler#index`; later unconditional `outage_update.index` at774 is also omitted and must be included. Existing finite routes for these reads already exist. |
| `monitoring_event`, monitoring.forms176 | After `monitored_event.show`, `$e->log->list()` calls on false because `monitored_event.log` is absent. | Include actual authenticated `monitored_event.log#index` and its finite GET response. |

All four probes completed in less than1s combined and reported these exceptions;
they are diagnostic reproductions, not passing UI tests. The incidents probe
also records an existing undefined optional GET-key warning, separately from the
fatal missing action. No assertion, permission, write body or strictness rule was
relaxed. Product API source confirms OOM child owner/admin restrictions, monitored
log owner/access restrictions, and anonymous outage handler/update reads with
nonadmin output blacklists. Use real generated profiles; do not synthesize a
permission or borrow admin metadata. OOM children, monitoring logs and anonymous
handler/update descriptions are absent from the current prepared union, so the
corrected declaration must reach source generation.

An immediately related strict request mismatch is independently established:
`outage_details:560/567` submits exactly `_meta[includes]=vps` and `=export` for
its user affected-object reads. Current support predicates accept longer include
combinations only. The actual in-process Scenario dispatcher rejects both exact
GETs with599 and `unexpected include vps/export`. Add only those consumed variants;
retain the remaining query/body/cardinality and unknown-request checks.

This is high-confidence evidence of concrete scenario consumed-read closure and
request-contract defects after successful login, sufficient to explain these
reached domain failures. It does not prove the unretained numeric HTTP status or
claim every other missing UI assertion is explained. Shared language.index/
loginUser and real-wire replay-code work remains owner2's separate package.

### Exact probe inputs, limits and next boundary

Actual0024 WebUI output `h1vydkb2iv2szz417265ys86is9xzp97` is unavailable locally;
its retained derivation uses product source
`/nix/store/y1avqqyxy471kp5vzwnbgqpidi6bpg7h-webui`. Eleven relevant source
forms/helpers/template/composer files were freshly proven byte-equal to cached
`/nix/store/qi3bzgr2m34q3kya7mcq5mdal4h06i3l-vpsadmin-webui`. Owner2's retained
`.gems/p2-0056-1o_zl8zu/dependency-derivations.json` proves both package
installPhases use the same exact HaveAPI `lzvql…`, League `c1kg…`, Guzzle `bniih…`
and PSR7 `an51…` outputs. The probe uses actual product source directly and that
cached autoload. This is equality of these relevant inputs, not a claim that the
entire cached package or unavailable historical metadata is equal/reusable.
Historical reuse remains false.

Ignored scratch `.gems/p4-support-0059-vvz7oqj3/` contains `equality.json`,
`seam-results.json`, `four-page-seams.php` and four finite input JSONs. PHP is the
actual8.4.28 cached binary; Node24.22.3 matches0024. No socket, service, API/DB or
browser runs. The strict GET probes also use the actual0024 prepared Scenario
implementation/factory.

Owner2's safe independent eventual edit boundary is
`lib/mock/scenarios/support-pages.cjs`: explicit action closure, finite nested
GET responses and the two exact include variants. The actual PHP pages/helper
and shared projection engine need no change for the proven omissions. Architect0
received the settled common Resource-selector contract and four immediate
functions; material design deviations remain theirs. No broad support audit or
rewrite is proposed.

Next smallest owning-page check: after owner2 corrects the scenario and obtains
fresh source-generated descriptions, execute these four actual PHP function
seams with finite declared replies plus the two exact GET predicate cases.
This is seconds-scale after preparation; regeneration cost remains the existing
P2 producer's responsibility. Stop on a concrete missing action/route/row or
unexpected request, batch immediate same-cause corrections, and preserve every
original assertion. This does not replace final browser/session/HTTP parity.
Findings delivered directly to owner2 and the lead; diagnosis scope is complete,
source remains frozen, and no next package is queued.

## 0075: incident-escalation wizard diagnosis after operation0027

Read-only diagnosis at published head
`642c3332f33122683f31e76f18059f88d7f46866`, tree
`80b368e3442c15619a1cd51faf69d3396ad82e82`. Completed0027 evidence is
`.gems/p5-local-focused-3-642c3332f331.QRflPOFE`; the incident example failed
after27.82s, script28.168s. The relevant browser log is
`/tmp/p5f-642c33.wfvCyDNf/state/os-test-webui-fd1a3b33/test-runner.log:5083`.
No support0074, wire, accounting or preparation investigation was repeated.

The first failure is `incident-escalation.spec.cjs:59` inside
`createAdminVps`, before any incident-list or policy assertion. Admin login,
the select-user heading/form, filling user2, submitting Next, and the location
heading complete. `chooseRadio` at `lib/pages/vps.cjs:31` then times out waiting
for `form[name="newvps-step2"] input[name="location"][value="12"]`.
The later generic `AggregateError` at `mock-journey.cjs:27` is a teardown error;
its nested verification/reset detail and the runtime numeric HTTP status/body
are not retained. No creation receipt, post-create navigation, policy or later
incident assertion was reached.

The actual renderer establishes a concrete fixture request defect sufficient
to explain the missing radio. `print_newvps_page1(2)` in
`webui/forms/vps.forms.php:49` calls `format_available_resources` at131, whose
real HaveAPI client emits:

```text
GET /v7.0/users/2/cluster_resources
_meta[includes]=cluster_resource
cluster_resource[environment]=11
```

The reused `supportVpsReads` route `vps.member-resources` in
`tests/playwright/webui/lib/mock/scenarios/support-pages.cjs:62` accepts only
`environment,cluster_resource`. Replaying all four actual PHP requests through
the prepared Scenario dispatcher yields user.show200, location.index200,
user.available_ips200, then599 with
`vps.member-resources: unexpected include cluster_resource`. Feeding that exact
finite rejection body through the actual PHP client reproduces `ActionFailed`
at `Client.php:344`, through `vps.forms.php:22` and131, before final output of
the location table. A finite accepted-response control completes the actual
renderer with zero warnings and includes the form and location12 radio at
`wizard-render.html:13/19`. The scratch result's initial `location12:false`
was a brittle contiguous-substring check; the actual HTML contains an intervening
`id="input"` attribute and is authoritative. This is a fixture contract defect;
no production operation regression is established. The reproduction does not
establish the unretained FPM response or exact teardown errors.

Ignored scratch `.gems/p4-0075-gnl7xib8/` retains `equality.json`,
`wizard-input.json`, `wizard-page1.php`, `wizard-result.json`,
`strict-result.json` and `wizard-render.html`. The probes took less than1s;
the finite PHP client replaces transport only and cannot make HTTP requests.
Seven relevant product forms/helpers/template/composer files match the cached
`qi3bzgr2m34q3kya7mcq5mdal4h06i3l-vpsadmin-webui` package present in the
actual runtime closure. Inputs use actual prepared suite
`5z2s1g9mizsnjr5y3h4139q8knx89ynl-webui-prepared-suite` and current projected
metadata. This proves the named relevant inputs, not whole-package or historical
metadata equality. Owner4 established current input validity with
`preflight_reuse:false`; historical0026 metadata bytes remain unavailable.

Smallest correction for owner2/architect0078: add exactly `cluster_resource`
to this route's accepted include values, retaining `environment,cluster_resource`
for the existing parameter/detail reads. Preserve path, environment, body,
cardinality, role, unknown-query checks and every original UI assertion. No
metadata permission, product helper, topology or shared engine change is needed
for this proven mismatch. The same helper serves clone location summaries;
no broader wizard audit or later-step success claim is made.

The accepted0026 actual incident_list user/admin probes remain valid for their
six owning-function seams. They never called `print_newvps_page1` or
`format_available_resources`, so they did not cover this wizard request/render
boundary. The smallest next cheap check is the actual location renderer with
its emitted requests validated against the corrected strict predicate: require
the heading/form/location12 radio and zero warnings, and retain both exact
legitimate include variants. Stop on a concrete new missing route, row or action;
do not relax full-journey obligations. Browser/HTTP/session parity and later
wizard/policy assertions remain pending.

Settled findings were delivered directly to owner2 and architect0 for0078.
Only this existing evidence file was edited; no tracked product/test source,
index, ref, build, generation, DB, service, browser, guest or CI mutation occurred.
All pure probes and message commands are terminal; no child or runtime work
remains owned by0075. Diagnosis is complete, with follow-up correction/check
ownership retained by owner2 under the lead's next release.

## 0104: incident-escalation post-create diagnosis after operation0031

Completed0031, frozen published head
`e39ff2a620f8c1f8364ee50f927c348070ecc606`, tree `2822d238`.
Evidence `.gems/p5-local-focused-2-0099-e39ff2a620f8.6IaP25ib`; incident
example20.75s/script21.02s FAILED. Browser log
`/tmp/p5f-e39ff2.fJEitJjb/state/os-test-webui-fd1a3b33/test-runner.log:4503`
shows the first decisive failure: after final wizard submit, helper
`createAdminVps:232` expects one notification containing `VPS create`, but
`#perex` resolves to two blocks, `VPS create 102...` and `Action failed...`.
Login, location/distribution/resource/final-touch controls and submit completed.
The earlier0075 location-radio failure did not recur. The creationReceipt,
status wait and all subsequent incident/list/policy assertions were not reached.

The immediate redirected detail read has a proven fixture-contract defect.
Actual `webui/pages/page_adminvps.php:1164` invokes `vps.find` with
`_meta[includes]=node__location__environment,user,os_template,user_namespace_map`.
The incident scenario's per-row `incident.vps.102` route accepts three older
include values, omitting this exact value. A seconds-scale pure probe executes
that exact extracted product expression, the actual `vps_incident_read_params`
helper and real PHP HaveAPI client against the actual prepared Scenario
dispatcher. Its sole emitted GET `/v7.0/vpses/102` returns599 with
`incident.vps.102: unexpected include node__location__environment,user,os_template,user_namespace_map`,
then the client throws `ActionFailed` at `Client.php:344`. No page warnings
were captured; the existing PHP library emits its known startup deprecation.
No candidate route/model was changed to obtain this result. This establishes
the first read defect sufficient to explain the error notification, without
claiming that the full detail renderer or later journey now succeeds.

Teardown at log4529 reports one verify-phase failure, ten missing obligations
shown plus18 omitted, and two rejected requests. These missing calls follow
the early abort; they are not28 independent defects. The exact second rejected
request, runtime error body and numeric FPM status remain unknown. Only guest
trace/context paths were printed; owner4 has no known host export receipt, and
the retained case files contain logs/config only. No guest/artifact retrieval
was attempted and no claim is made about files elsewhere.

Ignored `.gems/p4-0104-mft0olvk/` retains `equality.json`,
`actual-detail-read.php.inc`, `detail-input.json`, `detail-result.json` and the
two small probe files. Five relevant product page/helper/composer files equal
the actual cached `qi3bzgr...-vpsadmin-webui` package in the fixture closure;
six immediate scenario/session/dispatcher files equal the current source and
actual `jlci9napp...-webui-prepared-suite`. Current prepared role metadata is
used. Owner4 independently confirms mock input `9227fa89...` byte equality with
0030 and valid current binding, but changed metadata-manifest identity means
`preflight_reuse:false`. No historical metadata equivalence is inferred.

Smallest correction boundary for owner2/design: add only the demonstrated full
include value to the existing per-row read loop in
`lib/mock/scenarios/incident-escalation.cjs`, retaining all existing variants,
query/body/role/cardinality checks and UI assertions. The same product string
is used by immediate info/incident pages for saved101 and created102, so the
loop is the common correction point. No product, locator, permission, metadata
or framework change is justified by this evidence. The next cheap faithful
check should exercise that actual detail read/renderer with corrected strict
dispatch and stop on a concrete next missing call/row/action; browser navigation,
single notification, status and later policies still require their owning
journey proof. Accepted0030's location renderer and six consumer seams remain
valid within scope; none exercised this post-create info read.

Only this existing evidence file was edited. No source/index/ref, build,
generation/evaluation, DB/service/HTTP/browser/guest/native/CI operation occurred.
All pure probe and coordination processes are joined; diagnosis0104 is complete,
with correction awaiting owner2's later lead release. Support/accounting scope
was not duplicated; no next package is queued.

## 0108: incident include correction and complete-info consumer stop

Base remains committed `e39ff2a620f8c1f8364ee50f927c348070ecc606`, tree
`2822d238`; design0106 and the direct lead brief authorize only the existing
incident scenario and the first exclusive shared-test edit. The scenario now
accepts exactly
`node__location__environment,user,os_template,user_namespace_map` in its
per-row101/102 include alternatives. All three prior values and the remaining
route/method/query/body/role/count/order contracts are unchanged. No browser
assertion or product helper was edited. Scenario SHA256:
`860fe7bd4796ad31a61bb717888a5e58d0322b1aee55ef31892512afc82504ad`.

The nearest regression in `lib/mock-session.test.cjs` exercises both101/102,
all four include positives with returned ID/path/count checks, and unknown
include/query/method rejection without counting a successful read. Known quick
command `node --test --test-name-pattern='incident VPS info reads'
tests/playwright/webui/lib/mock-session.test.cjs` passed1 test/0 failures;
test duration442ms, process3.26s. Both touched files passed `node --check` and
scoped `git diff --check`. Shared-test release hash was
`d6c6914fffced986611d95e0d74b789378bdec84790efbf8dc53dfea97fce911`.
Its edit window was explicitly released directly to owner2 and the lead after
freezing, before continuing the independent probe. Owner2 may now add its
disjoint support regression; this hash describes the release, not their later
whole-file contents. No reapply or further shared-test edit was made.

The extended ignored probe `.gems/p4-0108-phun6htx/` executes the actual complete
`pages/page_adminvps.php` with `action=info`, admin context and VPS102, using the
normal product includes, actual HaveAPI client and XTemplate. It replaces only
transport with finite STDIO replies from the actual Scenario dispatcher.
The unchanged authored create request first passed strict dispatch200, returned
102 and incremented its real fixture route count to1; state/counts were not
assigned directly. The corrected info read and13 subsequent GETs were accepted,
including SSH keys, addresses, networking/accounting, DNS, datasets/mounts,
templates/userdata, resources/features and maintenance windows. Rejected0.

**Required stop:** the renderer then calls `$windows->first()` at
`page_adminvps.php:1916`, but shared `supportVpsReads` authors an empty
`vps.102.maintenance` list. Actual `ResourceInstanceList.php:51` warns
`Undefined array key 0`, promoted to `ErrorException` by the warning-as-error
probe. This is the first new demonstrated row gap, after the include correction
crossed its boundary. The owning page subsequently requires the first row's
`opens_at/closes_at` and each row's `is_open/weekday/opens_at/closes_at`.
No row/helper/permission fallback or warning suppression was added. The full
renderer did not return, so final VPS heading/Hostname and no-error render
acceptance are explicitly incomplete; later status/policy/list/browser coverage
also remains pending. The original startup PHP-library deprecation remains
separate from this new rendering warning.

`equality.json` binds42 relevant product page/helper/template/composer files to
the actual cached `qi3bzgr...-vpsadmin-webui` package; candidate incident bytes
are recorded above. `full-info-input.json` retains the current role projection
from compatible `jlci9napp...` raw metadata, not a newly prepared output or a
claim of historical preflight reuse. `full-info-result.json` retains all actual
emitted requests, rejection/count/missing results and exception trace; the
unvisited journey minima were neither lowered nor satisfied with invented calls.
The scratch PHP process exited0 after reporting its caught exception; the
consumer acceptance driver correctly exited1. An initial equality setup read
attempted the absent checkout `vendor/autoload.php`; it stopped before running
PHP, then was scoped to actual product source and the existing packaged vendor.

Lead, architect0 and owner2 received the precise maintenance-window caller and
shape gap. Any explicit finite typed-row correction in the shared helper needs
the next bounded brief and its affected consumer scope. No further probe or
source expansion followed the stop. All pure processes and coordination
commands are joined; source edits remain unstaged, with no index/ref/history,
build/generation/evaluation, DB/service/HTTP/browser/guest/native/CI operation.
This evidence file is the only documentation edit. Concrete fix ownership is
retained; no next package is queued.

## 0119: isolated complete admin102 info renderer PASS

Read-only continuation of0108 under the direct0119 release and design0106/0112;
no source or shared-test edit. The ignored input tree
`.gems/p4-0119-elrldlkp/inputs/lib` pins eight copied modules: immutable0114
support helper `24b1833c076aad89829cad676ce54874aab8a8bb544417767c840090eabeb0d2`,
incident scenario `860fe7bd4796ad31a61bb717888a5e58d0322b1aee55ef31892512afc82504ad`,
frozen0111 engine `ec519128addb3636bafbe80a57c0f36f859be5ed4423bb383df3c4b6051bb534`,
and the five unchanged navigation/accounts/http/session/metadata modules from
the compatible `jlci9napp...` prepared suite. The0114 receipt hash is
`cae635238ed45bca910931889957aab91b0a49d583a7c509f4d4629942ce0144`.
Owner2's moving0118 support/shared-test files and scratch were not read.

The exact retained0108 admin description input is copied, SHA256
`5b45b2e7d798e897449f3941c01e8997c51aea3de48f749163489fd218ec5985`;
no metadata generation/projection rerun or fresh/preflight output claim.
All42 actual packaged product/helper/template/composer input hashes match the
prior equality receipt. The isolated input receipt is
`88ea2d2bdbb354db870c3f827ebc1c1a842141e9f45a7a4b2f02ee94333bae06`.
The product remains cached `qi3bzgr...-vpsadmin-webui`, PHP8.4.28 `cc1v0h3...`,
and the retained Node24.21.0 `frlyjd2...` executes the pure driver. This is
compatible retained consumer evidence, not a claim about the original browser
runtime or current moving scenario union.

Command `node .gems/p4-0119-elrldlkp/full-info.cjs` exited0 in0.912s.
After the unchanged authored create passed strict dispatch200, returned102 and
incremented its route count once, the actual complete `page_adminvps.php`
`action=info` returned successfully. Real client/helpers/XTemplate produced:

- Heading exactly `VPS #102 details [Admin mode]` and Hostname exactly
  `webui-incidents-finite0108`.
- One maintenance form; all seven weekday controls0–6 checked; daily opening
  selects0 and closing selects24, representing minutes0 and1440.
- Unified controls exactly value1, opening0 and closing24.
- Zero new rendering warnings, no `Action failed` render, and zero rejected
  requests or rejectionDetails. The known startup library deprecation is
  recorded separately, with no warning suppression or replacement helper.

The16 actual GETs, in order, were VPS102 (corrected full include), host addresses
for102/assigned with IP-network include, VPS102 SSH keys, user2 public keys,
network interfaces102, network accounting102/year2026/month11, DNS resolvers102,
hypervisor datasets under41, VPS102 mounts, templates, user2 VPS userdata,
user2/environment11 cluster resources with the longer accepted include,
VPS102 features, VPS102 maintenance windows, user2 namespace maps, and map43
entries. Every request returned200 through unchanged strict dispatch. Exact
encoded URLs/queries, native fixture counts and the37 unreached minima remain
in `full-info-result.json`, SHA256
`e25e2dad123d99f9f0a0cceedd9e22407bb11aca1906af8976b029b61dabc0f1`.
No direct count/state initialization or invented minima-satisfying visits occurred.

This closes the isolated complete admin renderer boundary only. The original
0108 failure remains immutable; saved101's earlier read regression, later
status/policy/list assertions, browser notification/navigation, full-journey
verification, the separate member response and fresh prepared/guest acceptance
retain their own scopes. The historical0031 second rejection remains unknown.
Lead and owner2 received the successful scope and exact frozen inputs. All pure
processes and coordination commands are joined; no source/index/ref/history,
root/image/state-runtime, build/generation/evaluation, service/network/DB/HTTP,
browser/guest/native/CI work was performed. Only this existing evidence file
was updated; no automatic next task is queued.

Cleanup0113 preserved the historical logs/receipts in private compact archives;
`.gems/p0113-cleanup/path-map.json`, SHA256
`3f540d15735569de5b1f8474e564a4209fe3970d4e4f2175ae95902d6f691106`,
maps their original paths to archive members and hashes. Whole-log line anchors
are preserved; removed VM states/images are not dependencies of this proof.

## 0129: completed0035 incident locale boundary and retained gaps

Read-only diagnosis at reviewed/published
`6be0a4535e9f03d891383d223c600d744e7fc56d`, tree `2bd…`.
Packet `.gems/p5-local-focused-2-0122-6be0a4535e9f.sn3oK6Hf` contains the
native unexpected-FAIL incident script object, elapsed79.76386574s. Its exact
captured JSON input SHA256 is
`c4be7eb7db8a153427140447a2dbaa6986bff03a1101ba34d593a33bb2acbb38`;
the incident script resolves to actual prepared suite
`yczd97230vjg462i6w544c8s9x9hmcgd-webui-prepared-suite`. The prepared incident
spec/scenario/session/engine bytes equal the inspected frozen source (scenario
`860fe7bd…`, engine `ec519128…`). This binds the inspected case, without inferring
preflight reuse or reconciling operation0035's separately INCOMPLETE monitor.
The overall all-effects fence belongs to lead/owner4.

The first assertion is log2027–2046 in
`/tmp/p5f-6be0a4.Lpl4Kl0A/state/os-test-webui-fd1a3b33/test-runner.log`:
incident spec263 expects the reports menu text `Incidenty`, but the element is
absent after the member navigates to created102 at261 and clicks Czech at262.
Earlier sequential assertions completed: create/status/receipt and English
VPS navigation; admin policy overrides, validation/draft isolation and exempt
permission persistence; saved-VPS warning/list behavior; admin saved-report
diagnostics; member policy write denial, saved/audit-only/unmatched/error/
retired/notice/foreign report presentation and list filtering. This is meaningful
progress beyond0033's complete admin-info consumer proof. The Czech policy page,
Czech policy counts/absence checks, English restoration and final logout were
not reached. No whole journey pass is claimed.

Teardown2048 records two rejections, each `{stage:dispatch, category:route,
method:GET, candidates:[]}`, with no omitted rejection. The engine raises this
category before query/body/header/state/order/max checks: no method/path route
candidate existed. It does not expose the requested paths. The only missing
obligation is `incident.report.retired`, min2/max12/count1. The preflight unit
test's separate `fixtureResult` read/POST rejection at1975 is unrelated to the
domain. Guest trace/context paths alone establish no host artifact; owner2/4
report no known private journal/export. No guest extraction, probe or retry was
performed. Neither GET endpoint or its exact chronology/body is established.

Two bounded source findings are independent of those unknown GET endpoints:

- Actual `Lang.change` at `gettext_lang.lib.php:215` reloads the description,
  then `persistUserLanguage:290` calls `lang_id_by_code` (`functions.lib.php:1453`)
  and own `user.show(...)->update(language)`. The incident member projection
  declares only shared `language.show`, plus user show/available_ips; it omits
  `language.index` and `user.update`. Both real actions exist in the actual
  prepared user EN/CS captures. The existing shared finite languages GET and
  incident member GET already exist; the incident scenario has no own-language
  PUT/row transition. This is a consumed-action/write-contract omission at the
  authored CS/EN path. A missing descriptor can fail before HTTP, so it does not
  identify either recorded route/GET rejection. Source-supported correction is
  member-only real action declarations and exact own-user CS2/EN1 persistence
  with shared typed row references, preserving strict payload/role/count rules.
- `gotoReport(saved.reports.retired)` occurs exactly once, at232. The other
  retired references at247/249 assert links; the tail after263 never revisits
  that report. Therefore its inherited min2 is unsupported by the authored
  journey, rather than a second visit skipped by this abort. The smallest
  correction is an exact one-visit retired obligation; preserve all report/UI
  assertions and other minima.

No correction was implemented. A later bounded source/quick brief should cover
those exact scenario contracts and their meaningful negatives, then use the
actual language-change/persistence/readback path and member102 CS/EN renderer
with strict emitted requests. The prior admin-info or isolated private persistence
probe alone does not establish that full locale sequence. The two unknown GET
paths need a separately released smallest private failed-request receipt before
choosing any corresponding route correction; do not infer them from rejection
counts. Owner2's separate0127 auth read confirms direct logout is POST and
description reload OPTIONS, neither identifying these GETs. No auth/support
audit was duplicated.

Lead and owner2 received the concrete facts and limits. Only this existing
evidence file was edited; all issued read/documentation/coordination commands
are terminal, with no child, test/probe, source/index/ref/raw/recipe, build,
generation, service/HTTP/browser/guest/native/CI or retry action. Diagnosis0129
is complete; further work requires the next supported bounded release, with
operation accounting/fence ownership unchanged.

## 0131: frozen incident locale source/quick and member-render stop

Base `6be0a4535e9f03d891383d223c600d744e7fc56d`; direct0131/design0130
authorized exactly the incident scenario and its exclusive shared-test window.
Only member declarations add real `language.index` and `user.update`. Two
explicit own-user PUTs require numeric CS2 then EN1, exact body/no query,
member header, min1/max1 and EN-after-CS. They update the existing typed
`userRows[2].language` reference for show/current readback. The blanket admin
write binding preserves these two explicit member headers; other writes remain
admin-bound. Only retired report min/max becomes1/1; other report counts and
all browser assertions remain unchanged. Source SHA256:
`ff86c2f4611c4f2fcc1ace5274448654f7111203aa7ad30b511f8b157bb3bfb6`.

Two focused existing Node regressions passed2/0 in322ms: numeric writes/typed
show-current readback and member-only role declarations; string/code/other ID,
extra field, other user, wrong method/query/identity, EN-before-CS and repeated
write rejection; and the retired single-visit obligation with repeated-visit
rejection/unchanged neighboring minima. Both source files passed syntax and
scoped whitespace checks. The first direct-check attempt stopped on absent
checkout generated `metadata/user.en.json`; it did not establish the locale
assertions. The passing check uses the exact copied candidate source with
retained actual `yczd972...` captures, not a bypass or new generation.

Shared test froze at
`127589e9a624b483677e3e312c7d98511473b2546865257dcb23e7a809463313`;
its window was explicitly released to owner2/lead immediately after quick proof.
No later shared-file edit/reapply was made. Frozen copied source/raw inputs and
hash receipt reside in `.gems/p4-0131-qh7tz2ci/`; future shared edits do not
change this receipt. Source stays unstaged, with no index/ref/history action.

The faithful consumer starts with actual complete member102 EN info, following
the seven unchanged authored setup mutations through strict dispatch: create,
exempt permission, then the five valid settings transitions. All returned200
and real fixture callbacks applied their effects; no state/count assignment
was used. The actual PHP page emits one info GET with the corrected include,
accepted200 as `incident.vps.102`. It then stops at the first new row defect:
`page_adminvps.php:1316` reads `in_rescue_mode`, authored in the canonical incident
response but absent from the actual member Show output. The real typed client
warns `Undefined property: stdClass::$in_rescue_mode` at
`ResourceInstance.php:101`, promoted to `ErrorException`. The copied real admin
descriptor includes the field; member excludes it. This is the incident member
wire-row counterpart of the earlier support-only0115 disposition, not a
missing backend permission or a demonstrated product regression.

No response-row/descriptor/product change, borrowed role or warning suppression
followed. Full EN return/heading acceptance is incomplete, and therefore actual
`Lang.change` CSRF/session/reload/list/show/numeric PUT/redirect-exit, member102
CS rendering and CS policies→EN return were not run or proved. Numeric fixture
Node positives alone do not satisfy the required actual-client numeric body
proof. The underlying caught-exception PHP process exited0; consumer driver
correctly exited1. Rejected0;33 unvisited whole-journey minima remain unchanged.
The known startup PHP library deprecation remains separate.

`full-info-member-en-result.json` SHA256:
`0fecec2e7f284c0362c1210e33ee49961ce9d02e9b1685bb8b4cc2d2d714919d`.
`authored-setup-receipt.json` separates modeled setup from actual PHP-emitted
calls. `source-input-receipt.json`, `consumer-input-receipt.json` and the private
member projection bind frozen source/current compatible role inputs and42
unchanged actual product/helper/template/composer hashes. This is retained
compatible-input proof, not a fresh prepared/browser result. The original0033,
0035 and0119 evidence is untouched; the two historical unmatched GETs remain
unidentified and no route correction is inferred.

Lead and architect0 received the precise stop and narrow incident101/102 member
row disposition dependency. All issued pure processes/coordination commands
are terminal, with no children or additional probe after the stop. Only the two
authorized unstaged source paths and this existing evidence file changed;
no network/service/DB/guest/native/browser/build/generation/evaluation/cleanup
operation occurred. The source/quick milestone is ready; full faithful locale
acceptance is parked at that concrete first gap for the next bounded release.

## 0134: incident member wire fix and faithful locale consumer PASS

Base remains `6be0a4535e9f03d891383d223c600d744e7fc56d`; design0133 and
the direct0134 release cover exactly two unstaged source paths. Existing
incident101/102 GET responses now return a fresh response-time shallow member
copy omitting exactly the seven named fields. Canonical/admin/create/permission
and policy state, real warning/threshold counts, enforcement and path identity
remain intact. Known Bearer/x-haveapi identities work; unknown/missing identity
returns599 through the existing strict dispatcher. No generic metadata filter,
support helper, descriptor, product or browser-assertion change was made.

Scenario freeze SHA256:
`7946700d28730cfa9448193d43c2298a6d1d35f48d79063f8bb2ca08095bc654`.
Shared test release SHA256:
`31c7c7de312ce4da7335f67c9b9905807d54c4ac3b7e68e0126b76fa45d30430`.
Four focused tests passed4/0 in416ms, retaining0131 locale/retired and earlier
include/strictness coverage and adding actual Show/Index exclusion binding,
both IDs/roles/header conventions, unchanged canonical/admin rows, unknown
identity rejection and live created-hostname/enforcement effects. Both files
passed syntax and scoped whitespace checks. The shared window was explicitly
released to lead/owner2 before consumer work; no later edit/reapply occurred.

Ignored `.gems/p4-0134-9kmmryke/` pins the0131 helper `81a737f1…`, engine
`ec519128…`, role/raw inputs and refreshed scenario only. No moving owner4 engine
or controller was read. The original0131 failed result remains untouched.
The seven genuine authored setup callbacks apply through strict dispatch,
without direct state/count edits. Initial complete member102 EN now passes16
GETs, heading/Hostname, seven daily/unified windows and absence of a new-incident
link. Product/dependency binding reuses unchanged42 actual packaged inputs.

The first owned-session locale sequence passed real CSRF and `Lang.change`'s
description reload, language list, own-user show, numeric CS2 PUT and real
redirect/exit. CS readback was correct and the page returned without warnings,
but visible text remained English. This failed result is preserved at
`locale-sequence-result.json`, SHA256
`c2f005a852f600d8a7b1e22650bf8de5e26b95a5593764133fa3408270bdc7ad`.
No product or fixture correction was inferred from that environment symptom.

The lead explicitly authorized bounded host-precondition repair and one
affected consumer rerun. Actual retained PHP/product `Lang.activate` establishes
the omitted host input: inherited `LOCALE_ARCHIVE_2_27` points to host `ws0j8fv…`
and native locale stays `C`, emulation1, gettext English. Changing generic
`LOCALE_ARCHIVE` alone also fails that precondition, without a consumer rerun.
Setting both archive variables to the already-retained fixture archive
`/nix/store/p0dm8xas4k38ds39pqng8gzp5nx5zr2m-glibc-locales-2.42-103/lib/locale/locale-archive`
selects native `cs_CZ.utf8`, emulation0 and actual catalog translations
`Incidenty` / `Pravidla incidentů`. No locale/catalog was generated, downloaded,
borrowed or fabricated. The actual PHP interpreter uses retained glibc2.42.
Before/after inputs and native/gettext results are recorded in
`locale-env-repair/environment-repair-receipt.json`, SHA256
`04445d67f7fad76890a7361c84b8ab89aae4b33ae2c760dbdf45122ccb9a55f7`.

The one repaired consumer run uses byte-identical PHP/driver assertions in a
fresh owned session directory and passes all six stages:

1. Complete EN member102 info, positive heading/Hostname/navigation and own
   show/current language1/en readback.
2. The real generated CSRF language link invokes logged-in `Lang.change`:
   OPTIONS reload, list/show, actual numeric `{"user":{"language":2}}`, then
   product redirect/exit to info102.
3. Complete CS info returns `VPS #102 podrobnosti [Uživatelský režim]`, the exact
   created Hostname, `Incidenty` / `Pravidla incidentů`, and language2/cs readback.
4. Actual CS policy page has two localized policies and the required member
   visibility/absence checks.
5. Its real EN language link executes numeric language1 persistence and product
   redirect/exit back to the policies page, preserving the authored return path.
6. Actual EN policy return/readback restores both policy labels and navigation.

All52 PHP-emitted calls returned200:48 GETs, two OPTIONS and two PUTs, with
zero rendering warnings/rejections/rejectionDetails. Both numeric bodies and
typed show/current readbacks are asserted. Actual `redirect` executes its exit;
the CLI shutdown receipt captures non-return, session state and the real
`get_prev_url` target. This does not claim HTTP status/header or browser redirect
transport proof. Known startup PHP-library deprecation remains separate.

The already-captured CS/EN HTML also passes exact policy headers, all eight
period/count/limit/action rows (zero counts, limits5/10 and3/6), two labels,
member form/permission/details/repeated-heading absences and explanation-text
absence. This final DOM inspection did not rerun the producer. Corrected sequence
result SHA256:
`c11214f28f6443f1eed2e41f4cee8469281561fc3b3376cd51e80b1476c71873`;
captured policy check `bce907b99fad1d319a354bc6289aca52c27bcb4be5423418ccdc58fb1c1f076d`.
`final-receipt.json` links the source/input/result hashes and exact method totals.

All28 unvisited whole-journey minima remain explicit; no counter reset or
invented route visits manufactured completion. This proves the compatible
retained actual PHP/session/client/locale consumer, not fresh prepared output,
browser/native/backend behavior or the historical eight/two unmatched GETs.
Original0033/0035/0119 evidence is immutable. New prepared-input proof, normal
commit/review and any next browser campaign remain lead-owned dependencies.
All issued pure/coordination processes are joined. Only the two authorized
unstaged source paths and this evidence file changed; no index/ref/history,
network/service/DB/guest/native/browser/build/generation/evaluation/cleanup or
retention-root action occurred. No automatic next task is queued.

## 0187: three independent scenario contracts and complete-consumer boundaries

Active bounded package under design0182/0184; base
`a6a7a4005e2cd02daf7b04935810ddc4c94ba62c`, tree
`6c063fb555636d842403c725d1e81d37dbc04787`. Fresh same-session roster confirms
retained implementer3 Sol/xhigh/implementation/workspace_write. Only three
disjoint scenarios are edited so far, all mode0644 and unstaged:

| Source under `tests/playwright/webui/lib/mock/scenarios/` | Exact change | SHA256 |
| --- | --- | --- |
| `navigation-readonly.cjs` | Private history row603 uses `cgroup_v2`; shared overview node remains numeric2. | `6dfab1d5dfff89be563336052467cc2446e6f799621c9375147828c1c5cd3f5b` |
| `security-advisories.cjs` | Adds only the actual full-info include alternative to `advisory.vps`, retaining its old include and min1/max180. | `ce112210eea22f4d1cb994a919bb5a35e44af0ff2823e984586b868f15590bd0` |
| `storage.cjs` | Existing primary101–109 snapshot-list max3, preserving min1, query/member header/state and all other routes/effects. | `540ca647344a899ad70f8efddcc9698829101573f3caaaf64fb8b9d74529edc1` |

The three NAS renderings are source-derived: the spec's initial visit, the
restore helper's selection visit and the successful restore's original NAS
return. No observed-count padding or other limit change was made. Three source
syntax checks and scoped whitespace pass. Three isolated focused controls pass
in342ms: actual dispatched history enum/unchanged shared node and strict read;
old/new advisory includes with wrong include/query/method/body negatives; and
third acceptance/fourth rejection for all nine real snapshot routes, preserving
query/member/body/method negatives and zero mutation. The shared test is not
yet owned or edited; its preauthorized window follows owner2 then owner0's
follow-up final explicit release. Isolated controls are ready to move there.

Owned private `.gems/p4-0187-bqykahiq/` pins a copy of frozen0051 suite
`5qm42ii5xidr9pj4nspwm0k1cdvfkrwk-webui-prepared-suite` with only these three
overlays. Forty-two actual product/helper/template/composer inputs match the
bound `qi3bzgr...` product and checkout. Existing0178 complete-page PHP/client
transport helper bytes were verified before copying/adapting. Actual retained
`cc1v...` PHP and both fixture locale archive variables are bound, with UTC
consumer time. No moving owner0 VPS frame/shared-test or owner4 engine was read
as proof; no preparation, Nix/build, guest/service/root campaign occurred.
An initial scratch copy retained read-only store file modes and refused the
overlay write; only that owned scratch overlay's modes were repaired before
any check. Source and frozen original inputs were untouched by that repair.

The actual complete `node_system_history_table` passes with two accepted GETs,
zero new warnings/rejections, five headers, current/v2 cell assertions and
absence of `cgroup v2`. The real formatter additionally maps cgroup_v1→v1,
cgroup_v2→v2 and unknown→unknown. Unrelated scenario obligations remain explicit.

Two independent consumers reached required stops, preserved without repair:

- Complete member101 advisory info accepts the corrected full-info GET, then
  actual `page_adminvps.php:1316` / `ResourceInstance.php:101` warns because the
  canonical fixture response authors `in_rescue_mode` absent from the real
  member output descriptor. No request is rejected. This is a demonstrated
  role-row mismatch; no row copy, metadata promotion, product edit or warning
  suppression is authorized by the include-only brief. Full return/Hostname/
  security-aside proof is incomplete. Lead received the narrow row dependency.
- Actual NAS page completes twice, each with ten accepted GETs and zero
  warnings/rejections. The selected restore form emits two accepted reads, then
  confirmation stops on PHP's `strftime` deprecation at `page_backup.php:125`,
  promoted to ErrorException by the strict consumer. This is a product/runtime
  deprecation, not a fixture query/cardinality defect. Restore mutation count
  remains0; confirmation completion, invalid-CSRF and successful return have
  not run. No special warning handling or fixture broadening was applied.

Private `history-results.json`, `advisory-results.json` and `storage-results.json`
retain actual emitted-call/HTML/form/session evidence. They are not copied into
tracked prose; `input-receipt.json` and `milestone-receipt.json` bind source,
helper, runtime and result hashes. Safe lead reports identify only bounded
caller/class/count facts. No CSRF, bodies, tokens, private request paths or
fingerprints are published here. All pure effects joined after the first-stop
batch; independent known passes retain their scope. No fresh prepared/browser,
backend storage or data-preservation claim is made. Remaining dependencies are
the shared-test handoff and explicit dispositions for these two consumer stops;
concrete ownership stays with implementer3, without an automatic next package.

### 0187 shared-test handoff completed

Owner0's explicit final release supplied shared test
`6c951aa90c2cd5548330433aa844ce2bd36e6ad21e5bcb79e837afdc188b39d0`.
All76742 incoming bytes remain the exact prefix. Only the three prepared0187
groups were appended. New shared SHA256:
`4b0f37a5af67402b621cbc9dbe703e446003f225cb433a594627d08b1f3d571d`,
physical0644/inherited100644, unstaged. The focused shared-file invocation
passes3/0 in313ms; shared syntax and scoped four-path whitespace pass. This uses
the copied current shared file and pinned three-scenario0051 overlay, not moving
peer source or a broad suite replay. `shared-test-receipt.json` preserves the
incoming/prefix/append hashes. The shared path was explicitly frozen/released
to lead sequencing immediately afterward; no later source/test edits are planned
under this milestone. The complete history pass and two strict consumer stops
above remain unchanged, with all issued effects joined.

### 0187 necessary follow-up: final technical release and complete observations

The lead released the fixture-only advisory member response and two separately
bounded normal-E_ALL storage continuations. Original strict advisory/restore
failures, first normal attempt and post-rollback warning stop remain immutable.
Only existing `advisory.vps` now returns a fresh explicit member copy omitting
the seven agreed fields; canonical/admin/shared helpers and enforcement remain
unchanged. Known admin1/member2 use existing header conventions; absent/unknown
identity never selects admin. Both prior include alternatives, min1/max180 and
row/envelope identities remain exact. Final advisory SHA256:
`beeda3b0d36091a17292863af2d27af1fb2e249288f187ebbba4cd206a605fe3`.
Navigation and storage retain their tabled hashes above, all modes0644.

The actual complete member101 info renderer now passes16 accepted GETs with
positive VPS heading, exact Hostname and security-advisory aside, zero new
warnings/rejections. A focused role group binds all seven omissions to actual
member output, checks fresh shallow copies/unchanged canonical-admin values,
both identity headers, enforcement retention, unchanged state and strict
unknown-identity/query/include/method/body negatives. Its isolated pass and
later shared-file pass retain their own receipts. No product or metadata change
was needed, and no new typed-row issue was bypassed.

The first normal storage observation allows native E_DEPRECATED only for
`page_backup.php:125`'s strftime call. Confirmation completes; invalid CSRF
produces zero calls/effects. Valid submission records one rollback receipt,
then stops at the newly reached strftime deprecation at100 before constructing
the notification. That failed observation proves neither notification nor
redirect and is preserved separately.

The lead then allowed exactly callsites125 and100 under native normal PHP E_ALL;
every other warning/error still stops. In a fresh logical fixture, the exact
accepted20-read ledger reconstructs the earlier two NAS visits through strict
dispatch. No PHP NAS rerenders, direct state/count reset or second rollback into
the failed instance occurs. The continuation completes:

- Confirmation, retaining the native125 deprecation, with restore count0 at
  the unsubmitted/cancel point.
- Invalid CSRF with zero emitted calls and restore count0.
- One valid rollback receipt, native100 deprecation, actual Restoration
  scheduled notification and product redirect/exit to the original NAS return.
- The actual third NAS renderer, with ten accepted reads, positive dataset,
  snapshot and export content, no new warning, and all nine primary list counts3.

The observation is deliberately **not warning-clean**. Native emitted warnings
remain in private result/stderr evidence; neither product code nor warning
handling elsewhere was changed. The actual flow completes, but its driver exits1
afterward because a newly added postcondition looked for the notification inside
`content-in`; the existing perex is outside that region. The exit1 is preserved.
Saved-output-only DOM/ledger validation passes the real perex notification,
normal return content, exact counts and zero positive rejections, without a
consumer rerun. Existing third-acceptance/fourth-rejection controls for all nine
routes remain valid under the unchanged storage bytes. No fourth-read allowance
or backend/storage effect is claimed. CLI product exit/return and markup do not
establish real HTTP redirect-header or browser behavior.

Owner1's final direct/lead-relayed handoff was verified against its immutable
receipt and exact98002-byte incoming SHA
`038bbe65de0b8329056ee990e9ab904da13ea56aace7cfde870133198634aa17`.
All incoming bytes remain the exact prefix. Only the necessary advisory-role
group was appended; final shared test is101628 bytes, mode0644/inherited100644:
`95cfb1d1915ec37911b788de6ab5d75c86dc97ed6a39273d684a55d8dfbe3224`.
The focused shared group passes1/0 in309ms; shared syntax and scoped four-path
whitespace pass. No broad67-group replay occurred. Technical terminal/all-effects-
joined and explicit final source/shared release were delivered to lead and
owner0 before this prose update. No further tracked source/test edit is planned;
owner0 remains gated by lead acceptance.

Private `.gems/p4-0187-bqykahiq/followup/` holds the candidate overlay, exact
input/result bindings, both normal stops, completed normal observation and
saved-output validation. `final-receipt.json` SHA256
`9f1738ac5ef235551ce4e7c0d491180b2799d72a737dfcbc2070cc64e6d923e6`
links all evidence and source modes; the owned three-scenario diff hash is
`76407f8d87e2dd68e2e14906b11923263bf8a8ee62e35c04109bd6d3f5d5e36d`.
Frozen0051 product/client/locale inputs remain compatible-overlay evidence,
not fresh prepared/browser/effect proof. All raw forms/session/CSRF/request
values stay private. All commands are joined; no source index/ref/history,
hooks/push, Nix/build/root/service/guest/runtime/preparation/cleanup operation
occurred. No migrations or product deployment compatibility change.

## 0203 — bounded readonly/storage/advisory diagnosis after0056

Technical terminal/all owned effects joined; no source, shared-test, index,
ref, preparation, browser, service or backend mutation. Exact baseline remains
`955c6342c982a47513bda6ba1fd340e957835bf0` /
`5ff181f7138de516246eea2db4aa4bb0830cc084`. Accepted0054 config
`bda8be95215cc05a8a61f96d5eefe3e38d2b7d063b173f06e4f6f6738e98ca4d`
and output `af07a5d32cb3cd5b416d2bc38e119b2014246271b743ae7a1c4c3017ea1717d6`
bind the copied, unchanged actual scenario/metadata input. Six owning
scenario/spec bytes match current source and the actual0054 suite;45 relevant
product files match packaged qi3b/current source. Actual PHPcc1v, real HaveAPI,
XTemplate, owning helpers, session/CSRF, UTC and both fixture-bound locale archive
variables are retained. This is compatible actual-input diagnosis, not fresh
preparation or browser proof. Owner4's0198 receipt remains authoritative for
0056 accounting/input/private/effects disposition; no reinventory was repeated.

**Readonly:** native1080/spec129 fails after the member list/filter assertions
and chain701 click; the detail content is absent. The actual complete member
page consumer reproduces an ErrorException at ResourceInstance.php101,
`Undefined property: stdClass::$user`, called by page_transactions.php207,
after one accepted GET and zero rejections. Canonical chain701 supplies a user
association absent from the actual member Show output. The immediate transaction702
also authors member-absent user/type/priority/urgent/input/output and embeds that
canonical chain. Those later rows remain unreached. Smallest candidate is local
explicit role wire copies for these existing responses, keeping canonical/admin,
queries/order/counts unchanged, followed by the complete chain detail renderer
and strict role controls. The earlier0187 history-table proof did not cover it.
No candidate was applied and no rendered detail success is claimed.

**Storage:** native2601/spec454 exposes only the finally-language click; the
original third-test body error remains unknown. No host original-body/trace
receipt was established. The first two native authored tests passed and were
not replayed. An initial scratch request used hypervisor role without the
authored return parameter and stopped at dataset.forms.php426; that harness
mismatch is preserved separately and supplies no native-cause evidence. A new
named check uses the exact authored primary/return URL: dataset106 edit renders
its Edit dataset content and three forms, four accepted GETs, zero render
warnings/rejections. The first actual EN Lang.change, using real session/CSRF,
accepts setup OPTIONS then stops at ObjectNotFound Resource.php140 via
functions.lib.php1458 and gettext_lang.lib.php301/224: language.index is absent
from the storage projection. Immediate source also lacks user.update and finite
own-admin show/PUT contracts. This establishes a necessary locale consumer gap,
not the masked original native exception. The minimal proposed scope is the
storage admin locale contract with typed own-user persistence and strict EN/CS/EN
obligations, plus preserving the body error independently of finally failure.
The next faithful consumer should complete only this third authored action and
returned pages; no passed first-two replay or destructive-write relaxation.

**Advisory:** native4903/spec302 remains on the node-status form. Its heading
contains the advisory ID and its select options contain “not affected” even
before a save; editable notes are input values rather than container text.
A complete actual PHP continuation performs the authored new-form/create/CVEs/
node defaults, publication edit, nodes GET, exact not-affected POST, real product
redirect/exit and actual show-page return. All48 emitted calls pass the unchanged
strict dispatcher:40 GETs/eight writes, zero rejections/new render warnings.
The real node13 state, null dates and both authored notes persist, and returned
show DOM contains the EN note. No direct state/count initialization or synthetic
mutation response is used. Seventy-two unrelated whole-journey minima remain
unreached. Therefore no note-fixture change or input-value-only replacement
assertion is justified. The native POST, HTML5 validity, redirect or caught
failure remains unknown; the smallest next boundary is this one browser submit's
validity/actual POST/outcome/URL/perex and returned show DOM. PHP CLI executes the
real exit but does not prove HTTP redirect-header/browser handling. Earlier0187
member-info/security-aside rendering did not cover this admin action.

Every invocation retains the native startup nullable-parameter deprecation at
pagination.lib.php151 before the strict render handler. New render warnings
stop; none were suppressed or newly tolerated. Prior0187 native strftime125/100
normal-E_ALL observations, original producerexit1 and saved-DOM-only validation
remain immutable and separate. All private forms/session/CSRF/serialized calls
and outputs stay in the ignored0700 packet `.gems/p4-0203-36v6q08t/`; raw values
were not copied into this record. Its `final-receipt.json` SHA256 is
`5deafb8661c02880713444a77d6ec35e75601b2c2228d4301b7bd8e272472fd2`.
It binds the unchanged sources, actual input/equality scope, helper/result hashes,
original harness stop, exact partial outcomes and remaining limits. Lead and
architect received concrete facts; fixes, review and any further browser/runtime
release remain lead-owned. Capacity released, no follow-up execution queued.

## 0206 — readonly/storage source and complete consumer correction

Final technical freeze, joined source/check/PHP effects and direct successor
release were sent to lead and owner0/0207 before this prose. Receipt
`.gems/p4-0206-thnu8wbk/final-receipt.json` SHA256
`ec7301a52d21585b2ca9df7f387d3ec167a03c9fe5916842a3cdadc9f24179a1`
binds the four owned unstaged files, all mode0644:

| Owned path under tests/playwright/webui | Final SHA256 |
| --- | --- |
| lib/mock/scenarios/navigation-readonly.cjs | ba97dee789d9f2d1f11c5b728a50853b1b98712e27de0c107ce76388ce2084f0 |
| lib/mock/scenarios/storage.cjs | 78a14f35f4559ba0d1639fdda7bfd1d51f0bcb4f8b5928850100d63efedcae6d |
| specs/storage-backup-export.spec.cjs | 51f37e0e8e57a4fef8059aaf1cd7750b942b7d3357f4e09a34e98836416cbd87 |
| lib/mock-session.test.cjs | ae644b9dad8b7cad6cc4aa2f59297516746ff7c986f41f16d7b19bf38dfea29c |

Base remains955c6342/tree5ff181f7. The exact four-path diff SHA256 is
`cfe47491dc2ef2ddf9bf9c9a9b7b628ff3b14825e3a23355f376939eaac99e58`.
Owner1's accepted receipt e64fba06 and incoming shared a767a30b were verified
before editing; all125662 incoming bytes remain the exact prefix. Only two0206
groups were appended; the final shared file is135262 bytes. Frozen full copies
and the exact diff are beside the receipt. No further tracked source/shared
read, edit, check or reapply is planned after the direct handoff.

Readonly now returns fresh explicit member chain/transaction copies, omitting
only chain.user and transaction user/type/priority/urgent/input/output plus its
nested chain.user. Canonical/admin rows, all queries/envelopes/order/counts stay
unchanged. The three owning reads validate known admin1/member2 before counting
using the existing0193 Bearer-first rule. Limit25 stays disjoint from the
unchanged sidebar10 route. Focused controls bind the omissions to actual member
Show/Index descriptors, preserve canonical/admin values, fresh copies, both
header conventions/precedence, unknown identities, strict query/include/body/
method negatives and original maxima. Actual real loginUser/session followed
by complete member701 and unchanged admin701 detail each consumes three accepted
GETs with zero new render warnings/rejections. Saved actual DOM passes the
original detail chain/transaction/filter/label assertions. These completed
renderers were reused unchanged after the storage bootstrap extension.

Storage adds only admin language.index/user.update projection and exact own
preference contracts outside storage.mutate.*. Actual loginUser demonstrated
one extra language read: ResourceInstance has no __isset, so user_language_code
falls through to lang_code_by_id/list despite its resolved language. The
finalized0199/lead extension preserves all bootstraps locally: admin min=max4
(one login plus three changes), separate member2 min=max2 (the two authored
member logins), exact Bearer identities/empty query/null body/typed EN+CS rows.
Member private actions stay show-only. Admin shows remain3; numeric writes
1/2/1 are individually min=max1 and ordered. The same typed admin row backs
preference response/current-user readback; existing storage effects and cleanup
max0 remain unchanged.

The complete admin third-action consumer executes real loginUser and sessions,
actual Lang.change/CSRF/setup, EN and CS confirmation renderers, authored admin
backup/cleanup GETs, final EN restoration and actual returned page. All14 steps /
40 emitted calls pass the unchanged strict dispatcher: exact numeric writes,
admin4/index and3/show counts, typed EN/CS/EN current-user readbacks, expected
paragraph/help/labels/defaults/required+CSRF attributes/layout/absence positives,
final English return, zero storage mutation counts/rejections/new render
warnings. Member bootstrap2 is covered by the focused full-factory controls;
the first two native passing actions were not replayed or used to prime state.
Browser checkbox interactivity/HTML5 validity and full-script integration remain
native coverage. The original0056 masked primary stays unknown.

The third spec preserves all assertions and restoration attempts. It catches
and rethrows the original body error; if language restoration/logout also fails,
it throws AggregateError with the original first and as cause, retaining the
restoration error too. The actual third callback passes three isolated error
controls: body-only, body+language failure, and body+logout failure. The first
two tests are unchanged; no failure is accepted or relabelled.

Both appended groups pass2/0 in496.775ms using the exact whole shared candidate
copied into the0054-bound library with only the owned two-scenario overlays.
The direct worktree attempt failed because generated metadata is absent there;
that remains a setup failure, and no generated source was added. Four owned
Node syntax checks, copied PHP syntax and introduced-line whitespace pass.
Original scratch harness stops are preserved/labelled: expected3 bootstrap
calls versus actual4; initially failing to follow login's regenerated real
session ID; and an unnecessary total-form-count1 assertion versus actual2.
The latter successful member DOM was validated from saved output, without
repeating its renderer. None supplies a product-warning allowance.

Actual0054 product/role/locale/dependency inputs remain bound through the
unchanged0203 equality receipt and owned candidate delta, not new prepared
output equivalence. Native pagination.lib.php151 startup deprecation is retained
before the strict render handler. Prior0187 strict/normal NAS125/100 warnings,
producerexit1/saved-DOM-only proof,0203 stops and0056 native results remain
immutable/separate. CLI executes real product redirects/exits and the returned
renderers; HTTP redirect-header/browser/backend effects are not proven. No
advisory source/spec/note/locator change or48-call replay; no shared engine,
product/metadata/framework, Git/index/ref/history/hooks/push, Nix/preparation,
service/browser/guest/cleanup operation. Private markup/session/CSRF/request
values remain only in the ignored0700 packet. Capacity released; concrete fix
ownership retained for lead disposition, with no automatic next execution.

### 0206 acceptance return — language Show descriptor

No source/regression/proof replay or source delta was needed. The original
storage admin projection already inherited language.show through its actions
spread;0206 adds only index. Show is consumed by the actual client as association
metadata: ResourceInstance.php125–128 constructs a resolved language association
using language.show, and its constructor27 immediately calls getResource() on
that action. Resource.php158–178 returns false if the action is absent. Thus
removing Show breaks the required typed-association path even though it sends
no language Show request and needs no such route/allowance.

The actual admin current output declares language as Resource[language]. The
already retained consumer56 reads current-user language.id/code; its three
successful readback receipts each emit only the current-user GET and return
typed EN/CS/EN, zero render warnings. This establishes concrete existing-client
necessity without a new consumer execution or descriptor fabrication.

Supplement `.gems/p4-0206-return-6iel9lw1/necessity.json` SHA256
`171b4c4ab29ef49c1941499a8d78ec154fa034283eeda39c9a2990d52a805f19`
binds the exact client source hashes and retained result anchors. All four
owned file hashes, diffcfe47491 and immutable receiptec7301a5 remain unchanged.
All diagnostic commands are joined. The exclusive shared window stays with
owner3 for lead's acceptance disposition; owner0 has no lead release from this
supplement. No warning policy, runtime or preparation scope changed.
