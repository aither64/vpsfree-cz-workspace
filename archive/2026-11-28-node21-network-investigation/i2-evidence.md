# I2 watchdog implementation evidence

Phase: fixture-only dual-outage observation correction, frozen clean at
`a2c7a56fdefe35cee716f757d49258659380b62d`, base
`4e5027d1a0b7606bfa1e1e943f0e310d60fa3dd2`. First commit9806221d is unchanged;
the correction is folded into the owning second commit with normal hooks.
Only the fixture differs from published7109; all3377 other tracked mode/blob
entries match. I0's affected quick checks pass. Corrected runtime cases remain
unexecuted; old0a CI remains failed. Lead owns affected review, publication and
CI disposition. No push, new evaluation, VM, merge or deployment by I2.

Repository: `git@github.com:vpsfreecz/vpsadmin.git`; worktree
`worktrees/2026-11-28-node21-network-investigation/vpsadmin`; branch
`2026-11-28-node21-network-investigation`. Implementation/review base:
`07b9fca3a5d6e54d38aae96b5db6a520840c8e80`.
Prior rebased I1 head: `b52fb3798cecf0ad999111f667346ab9487c407a`.
Prior equivalent I1: `d104dc6b2e5e6c6608c51c108c057ee5b67891ad`.
Prior I1 head: `fad5ad574f3e9ce05acc09d80438ddabfbd8ffc4`.
Prior published I2 head: `cd5f2c65c3b548f5f920495ef2c3dc5805c27558`.
Prior equivalent local I2: `010dfb18c2fd549e3ae626536a798c9f82dd088f`.
Prior remote feature: `2eb7974d0d463a906a965ff80986ff7031d29cc1`.
Prior published/failed C7: `c7e731c0fa313d807fece70884710f9c9e2494cf`.
Prior reviewed/published fixture head: `e7f4dd790d63c00d07c18f321c4132791c487a91`.
Prior reviewed/published I2 head: `b503001cb21929ac141d5e24611d8bf04bfc5c6c`.
Project worktree and index are clean.

## Dual-outage fixture correction (2026-12-14)

Lead released I0's frozen one-file fix and I2's sole amendment window.
Fresh session/roster/worktree identity and canonical SSH fetch/symref matched
master/HEAD4e5027d1 and remote feature7109, with no divergence. Published7109 is
preserved at `preserve/node21-i2-7109-before-dual-fixture-fix-20261214`.
Current Git/testing/hook guidance was reread and is unchanged. Comparison capture
first refused because another session command held the session lock; the later
single retry succeeded at exact4e5027d1..a2c7a56fd without a scope change.

The completed old0a run49270319387/attempt1 remains failed:28/29 required scripts
pass; recovery6/6 and watchdog14/16 cases pass. Both dual-outage examples time
out before the snapshot predicates because ordinary `nodectl status` opens SQL
under deliberate SQL rejection. Fresh journals independently show completed
two-reason failed deferrals with original PIDs. Full accounting and bounded
diagnosis are retained in
[I0 evidence](unified-tests-evidence.md#completed-ci-failure-and-fixture-only-remediation).

Only `tests/suite/admin/nodectld-minimal-watchdog.nix` changes,2insertions/1deletion:
remove that SQL-dependent assertion and explain the existing atomic real
WatchdogStatus snapshot plus strictly increasing capture timestamps. Original
wrapper/child identity, both real ages, pending operation, fresh failed-decision
journal, no restart during rejection, SQL restoration, one authorized replacement
and real work assertions remain. No new socket client, RPC, product behavior,
timeout, selection or assertion substitute. Fixture SHA256 is
`997d99d54ad14ab33117c923da7a542272681bb96d21b5f14f9af5c31a7e4dd5`.

I0's exact-byte receipt `raw/unified-tests/fix-7109c476/` passes Nixfmt/parse,
fixture and both rendered Ruby syntax, existing composition harness in both
orders with22distinct cases, and actual rendered predicate positive/negative
exercises. Nine invalid conditions reject; three increasing observations pass
and unchanged timestamps fail. I2 inspected those receipts and retained guards;
no duplicate product/package/listing check ran. Normal precommit and commit-msg
hooks all pass, original source session84617 terminal exit0/alljoined; hook log
`/tmp/node21-i2-dual-fixture-hooks.log`. Final source/index and full-range whitespace
are clean. The root shell refreshed its declared ignored Bundler environment;
no hook failure or bypass occurred.

Exact history remains two logical commits: unchanged
`9806221d19e9145db2bc3be5eb64129f93427eab` and amended
`a2c7a56fdefe35cee716f757d49258659380b62d`. Final tree
`9e52e3cb2fdb6be3fab5c6e3e205d7513fddd6c1`. Full-tree reconstruction replaces only
the fixture blob in7109; every other3377 mode/blob entry equals7109. That includes
all runtime, six prior DB-remediation files, specs, package definitions, dependencies,
pins, instructions, helpers, selectors and inventory. Guide SHA256 remains
`96adb8153ba42c81dbb68ad1ffae449d47cd87a70b57cf69964edd42cece02e8`.
No product documentation update is useful for this fixture observation fix.

Complete range remains32paths, no migrations/schema/generated-client changes or
new dependency stream; the consolidated Bunny/OpenSSL stream remains in I1.
Range-diff has first `=` and second `!` solely for the handed-off lines, without
an obsolete fixup. Proof `/tmp/node21-i2-dual-fixture-history.json`, range-diff
`/tmp/node21-i2-dual-fixture-range-diff.txt`, full diff
`/tmp/node21-i2-dual-fixture-final.diff` SHA256
`9d44b469a9577445f12993a90f7615568c5fb825b1b7f3ab3168b097b6fffc2b`, delta
`/tmp/node21-i2-dual-fixture-delta.diff` SHA256
`5bf340bd4d017fe543d0948c9360ed2b9db4d9c038b6082f326cd9b7fee2fd71`.

Prior component/package proofs retain their exact tested inputs and scope.
Fixture bytes/render have changed, so no complete Nix source/config/VM identity
equality or current runtime PASS is claimed. Corrected dual cases still need
the lead's affected-lane acceptance and later CI. No new evaluation, VM, CI query,
push, configuration edit, merge, deployment or lifecycle action. Git window is
relinquished; source remains frozen for lead disposition.

## Upstream spacing preservation refresh (2026-12-14)

Lead requested exact rebase because configuration master5d106743 already pins
vpsAdmin master4e5027d1; using published0a would remove the user's panel spacing.
Fresh canonical SSH fetch and remote HEAD proof matched exactmaster
`4e5027d1a0b7606bfa1e1e943f0e310d60fa3dd2` and ownedfeature
`0a42344744a5c647eed626e0abb4f69c3f8090c0`; no divergence or extra contribution.
Verified bound session/roster/worktree and clean index. Preserved published0a
at `preserve/node21-i2-0a-before-spacing-refresh-20261214` before rebase.

The only upstream delta from28a is one CSS line in
`webui/public/template/css/theme.css`, panel padding20/24→10/18. Rebase normal
pre-rebase hook was signed/verified in the declared root shell and completed
without conflicts; no source edit, UI rewrite or hook bypass. Repository
AGENTS/routed test/readme/hook guidance is unchanged across this baseline.

Current exact range:

1. `9806221d19e9145db2bc3be5eb64129f93427eab` — Bunny3.6/optional-drop
   stream, successor of085cd6c, stable patchID
   `4cacfe07e9a09a2e8252160fc28bc7e568f84af8`.
2. `7109c476a8605045d65dc07bf67ffe807d3287e5` — unified watchdog/current DB
   settings correction, successor of0a, stable patchID
   `f78307002c5734a76ea9455326fd6a7ed414f51b`.

Base `4e5027d1a0b7606bfa1e1e943f0e310d60fa3dd2`, final tree
`3addd7bac5d6911676d1accbcfe8cdab99c8d6e4`. Range-diff has two `=` entries.
The complete32path feature diff is byte-identical to28a..0a, SHA256
`e8ac1f99ad8e4588c7979713b3674d3dbdcdae7a74f1b8f8858bacf052c61536`.
Every feature blob, all six remediation files and guide are equal. Full-tree
proof substitutes only the exactupstreamCSSblob into old0a's complete mode/blob
map and obtains the complete new tree. No migration, pin, package, dependency
stream, schema or generated-client change; no obsolete fixup or third purpose.

Proof `/tmp/node21-i2-spacing-refresh-history.json`, full diff
`/tmp/node21-i2-spacing-refresh-final.diff`, per-commit range-diff
`/tmp/node21-i2-spacing-refresh-range-diff.txt`. Rebase log
`/tmp/node21-i2-spacing-refresh-rebase.log`. GuideSHA256 remains
`96adb8153ba42c81dbb68ad1ffae449d47cd87a70b57cf69964edd42cece02e8`.
Operator routing/factual/lead-prose and accepted Important remediation receipts
below remain intact. Lead owns review-reuse assessment; equivalence does not
supply publication, pin, merge or deployment permission.

Scoped current-head quick batch: policy/probe/wrapper/config/daemon/status
100examples0failures seed62724,0.83s examples/10.88s load
(`/tmp/node21-i2-spacing-refresh-specs.log`). Root touched lint21files clean, selector61runs/823assertions, inventory,
fixture formatting/parse and whitespace PASS; originalsession18454 exit0,
all I2 command work joined. No costly suite or duplicate native listing. Implementer2
has exact clean newSHA for only the accepted baseline package identity evaluation
against retained0a; no ten-control recreation, graph campaign or realization.
No store/input equality claim is made before that evidence. Existing published0a
CI retains its original source/owner/outcome; I2 did not query/observe/cancel it.

## Review correction: current DB settings (2026-12-14)

[Reviewer0's sole Important finding](final-review-unified-watchdog.md#important-finding)
was startup SQL settings surviving a reload. Lead accepted it and released the
[recorded narrow correction](design.md#unified-watchdog-restart-decision).
`AppConfig#try_db_config` uses its existing mutex's nonblocking try_lock/direct
DB-hash read/ensure unlock. The daemon supplies this provider to the existing
single probe. Every snapshot, including read-only, invalidates private cached
results on replacement or unavailable settings. Workers use detached connection
values/hosts, retain the in-flight slot through their own ensure, discard late
old-setting success and never reuse attempt numbers. No credential-derived key,
status field, log, new worker or general reload behavior is introduced.

Old reviewedba5 is preserved at `preserve/node21-i2-ba5-before-db-refresh-20261214`.
Current base `28a89129db914db7b459a419187938f62bc11f81`, head
`0a42344744a5c647eed626e0abb4f69c3f8090c0`, tree
`eef9c278400ba5c0ac24f621cf20fdd69b368d66`. Two logical commits remain:
unchanged I1`085cd6c1202193ad0a4407afd1113dddd1c00112` and amended owning
I2`0a42344744a5c647eed626e0abb4f69c3f8090c0`. Six correction paths are config,
daemon, probe, config/probe specs and the approved two-line operator sentence.
Full feature range32paths; no migrations or dependency/pin/filter/unit/fixture/
selection changes. No obsolete fixup or extra dependency stream.

Current results: affected6spec-file batch100examples0failures seed19684
(`/tmp/node21-i2-db-refresh-focused-final.log`); final standalone probe file
15examples0failures seed1168 (`/tmp/node21-i2-db-refresh-probe-final-pass.log`).
Five touched Ruby files lint clean, whitespace clean, and exact config/probe paths
select both watchdog cases without a mapping edit
(`/tmp/node21-i2-db-refresh-lint-selection-accepted.log`). Normal precommit and
commit-msg hooks all PASS without warnings/bypass
(`/tmp/node21-i2-db-refresh-hooks.log`). Tests cover skipped reload callbacks,
busy-lock nonblocking deferral, cached/in-flight invalidation, no overlap, worker
value isolation, sanitized output, old completion/expiry/recovery races and
replacement DB failure then success authorizing still-aged reasons. Early probe
fixture/style/require failures remain local quick-check evidence; no guest run.

Full history/path/blob receipt `/tmp/node21-i2-db-refresh-history.json`;
range-diff `/tmp/node21-i2-db-refresh-range-diff.txt`; full feature diff
`/tmp/node21-i2-db-refresh-final.diff`, SHA256
`e8ac1f99ad8e4588c7979713b3674d3dbdcdae7a74f1b8f8858bacf052c61536`.
Correction delta `/tmp/node21-i2-db-refresh-delta.diff`, SHA256
`e03d9df6576653aabd1495f2846621e4da64030079dccfa7901e913725c26fe5`.
Operator document differs from reviewedba5 only by lead's approved sentence;
SHA256 `96adb8153ba42c81dbb68ad1ffae449d47cd87a70b57cf69964edd42cece02e8`.
The factual/routing inventory from the unified delivery remains applicable.

Final frozen SHA sent directly to implementer2 for fresh actual/tracked-source
package verification and to I0 for native-listing reuse assessment. No reused
native test is relabeled as current runtime execution; no old/new compiled-source
equality claim. Lead owns narrow fix inspection under review steps9/10 and all
further verification/publication decisions. I2 retains concrete follow-up capacity.

## Unified policy delivery (2026-12-14)

The new operator-approved [unified design](design.md#unified-watchdog-restart-decision)
supersedes the original transaction-independent/AMQP-only SQL restart policy.
`WatchdogPolicy` owns the whole decision: healthy, defer, restart for all current
functional reasons, stopping, or the independent loss-of-control deadline.
`cli.rb` retains I/O, diagnostics, cadence and one guarded stop. Existing
TransactionWatchdog timers and the single-flight independent SQL probe remain.
No broker probe, backoff, business retry/ack/replay or AMQP recovery-state change.

Mandatory snapshot fields include PID/start, both explicit transaction timestamps,
AMQP metadata, `watchdog_db`, and boolean active-drain `stopping`. Missing or
malformed fields do not establish control liveness. `verify_watchdog` carries
one JSON-stable aggregate key; SQL result `episode` echoes it with an attempt ID.
All overdue reasons are collected with transaction first. Fresh SQL is required
for either/both; failed, pending, unknown, stale and overrun evidence defers while
preserving ages. Every same-child valid reply refreshes the separate control
clock, seeded at fork. Its900s expiry works during startup and prolonged SQL
failure without inheriting functional ages. Explicit active drain cancels pending
functional authorization but keeps ordinary local control checks. Legacy pause
and exit behavior are unchanged.

The key contains PID/start and each due reason's progress or initial-fork identity
and AMQP episode/oldest start. Recovery generation remains part of useful
RPC/idle proof, not SQL authorization: a repeated pass cannot invalidate the
same continuously blocked required operation. A changed reason set, progress,
episode/start/settlement, child, attempt or control failure prevents cached
success from stopping the child. Diagnostics that perform I/O require a fresh
status before functional authorization. One read-only newly scheduled follow-up
preserves ordinary cadence; ordinary ticks win when both are due. Completed
failed SQL evidence is logged before another pending attempt can replace it.

Final base `28a89129db914db7b459a419187938f62bc11f81`, head
`ba5a8cb873656e760b4d773f97111ed43cd62fb6`, tree
`37596524d42559270ca89d7cb9a4d32f130735ff`. Two coherent commits:

1. `085cd6c1202193ad0a4407afd1113dddd1c00112`: unchanged Bunny3.6/optional-drop
   compatibility stream (including OpenSSL4.0.2).
2. `ba5a8cb873656e760b4d773f97111ed43cd62fb6`: unified watchdog behavior,
   component specs, the existing dual-role fixture/current qualification and
   operator guidance. It replaces the prior unmerged second commit; no fixup.

Oldb955 is retained at `preserve/node21-i2-b955-before-unified-20261214`.
The unified delta is12files; complete feature range30paths. No migrations,
new dependency/pin/generated-client stream, production unit or configuration
change. Wrapper and child share the new internal status format and must ship or
roll back together. No deployment or integration is authorized by this delivery.

Compact full history/blobs/path inventory: `/tmp/node21-i2-unified-history.json`.
Per-commit range-diff: `/tmp/node21-i2-unified-range-diff.txt` (I1 unchanged,
I2 deliberately changes policy). Full feature diff `/tmp/node21-i2-unified-final.diff`,
SHA256 `d2956c288f4134d0e5f4ec2eecf65bc171b47e48e2e3abf9861c64dda1c03fd3`;
prior-head delta `/tmp/node21-i2-unified-delta.diff`, SHA256
`beacd894473bbf73a5105e2f056fd4d5bb1fcfeb25b38c32720dcd9748ba4588`.
No patch-equivalence claim for the new user-approved semantics.

Quick validation, in declared checkout shells and the working session-private
component bundle/native paths:

| Check | Result / scope |
| --- | --- |
| Unified policy, wrapper, probe, daemon/status plus unchanged AMQP/adapter/RPC/old timer/debug batch | 105examples0failures, seed2549; `/tmp/node21-i2-unified-focused-accepted.log`. |
| Final active-drain discriminator and affected runtime/status sources | 61examples0failures, seed63482; `/tmp/node21-i2-unified-shutdown-specs.log`. |
| Final request-to-drain race expansion | 1example0failures, seed16116; `/tmp/node21-i2-unified-draining-race.log`. No unrelated passing suite repeated. |
| Touched Ruby lint/whitespace | 9files clean; `/tmp/node21-i2-unified-shutdown-lint.log`; final normal hooks cover committed source including last spec adjustment. |
| Normal amendment hooks | All precommit/commit-msg hooks PASS; `/tmp/node21-i2-unified-hooks.log`. Commit-msg72column advisory warnings; maximum77, within repo80limit. No bypass. |
| I0 source handoff | Selector61/823, qualification33/195, inventory, format/parse, actual rendered Ruby and both-order22distinct6/16 composition checks PASS; [test evidence](unified-tests-evidence.md). |

Early quick failures remain in `/tmp/node21-i2-unified-focused-{a,final}.log`:
fixture unknown/pending attempt identity and artificial wake timing expectations
were corrected. The focused checks then passed. Initial touched lint offenses
were corrected. These local quick iterations caused no guest/CI run or production
failure claim. Checks bind the source subsequently committed; no behavioral edit
was made after the last relevant passing check. They are not long-runtime proof.

I0's fixture removes the fake transaction heartbeat. Its real required-AMQP entry
and SQL rejection occur in one guest call. It observes both actual deadlines,
completed failed two-reason SQL decisions, sustained responsive same-PID deferral,
then one fresh healthy restart and real mail/DNS work. Exact selectors stay
`#recovery`/`#watchdog`; no new runner capability. Native VM execution is unrun
pending final review and lead release; prior22PASS receipts retain old semantics.
Current native metadata and package check receipts belong to I0 and implementer2,
respectively; I2 did not duplicate their checks or resume parked packaging work.

Operator guide factual/routing evidence: maintainers' supported watchdog policy,
deferred-outage diagnosis, supervision/manual recovery and shared wrapper/child
rollback belong in `docs/operations/nodectld.md`, linked to source and transaction
failure semantics. The lead applied the user-facing writing/humanizer pass and
approved the final active-drain paragraph. Final docSHA256
`1e264338e7d8b18ba6581d6ee1442635adacb7c702f9b13d9b97755aa48cdca0`.
The package-input section equals b955 byte-for-byte; manual stop/restart,
transaction uncertainty and effective-unit rollback caveats remain. Detailed
individual results stay here, not in product documentation.

Risk is high: daemon restart/supervision and internal protocol compatibility.
Lead owns independent General, Architecture/repetition, Scope/proportionality
and Risk/compatibility final disposition. Earlier reviews do not cover the
changed unified policy; no review waiver or current CI green claim. Final frozen
SHA was sent directly to I0 and implementer2 immediately after amendment.

Final native-selection follow-up from I0: exactba5a8cb8 eval/listing passed in the
original watcher session53588, exit0/alljoined,4m15s. Exactly recovery/watchdog
backend/node-control IDs resolve;22cases remain. Final rendered bodies equal
quick rendering and both-order syntax/composition checks pass. The three owned
test hashes match checkout and Nix source; policy source is present. Source
`/nix/store/il6frswlg6yry7pg81jy0jim9i69xyqp-source`; full config/deriver/graph
receipt is `raw/unified-tests/final-ba5a8cb8/final-input-receipt.json`, linked from
[unified test evidence](unified-tests-evidence.md). This is evaluation/selection
proof, not a VM execution. I0 made no source/index/peer-root changes. Required
package-isolation prechecks remain assigned to implementer2, separately from I2.

## Merge-preparation refresh (2026-12-14)

Verified registered session, roster, canonical SSH remote, source branch and
clean owned worktree before fetching. Both session environment variables were
absent, consistent with the thread binding. Fresh remote HEAD/master was
`28a89129db914db7b459a419187938f62bc11f81`; remote feature was
`cd5f2c65c3b548f5f920495ef2c3dc5805c27558`, an ancestor of local ef5 with
zero remote-only commits. This is the recorded future publication lease;
publication requires fresh remote proof and lead release.

Preserved old range `e1ec33c7090c4d1cb94c0955f945c41a62604e87..ef5f769a017025898f4be8a28898b9728a7b56c0`
at `preserve/node21-i2-ef5-before-refresh-20261214`. Current range:

1. `085cd6c1202193ad0a4407afd1113dddd1c00112`: Bunny 3.6.0 and optional
   closed-channel disposable-publish compatibility regression.
2. `b9559e06fd6455c7c1c8c25bcdf92f7822163072`: SQL-gated AMQP watchdog,
   original recovery fixture and current exact CI registration.

The first rebase stop affected the three node Gemfile.lock Bunny hunks. Resolution
preserved every new upstream gem version (including bigdecimal4.1.4) and added
only the existing Bunny3.6/OpenSSL4.0.2 stream; generated gemsets merged normally.
The I2 stop affected the fixture and obsolete tag-selection policy. The final
fixture is byte-identical to prior cd5 and retains upstream broker-provisioning
before DNS. Current upstream inventory/qualification policy replaces obsolete
tag selection: exact `admin/nodectld-minimal-watchdog#recovery` and `#watchdog`
are backend/node-control/noncore cases; parent references expand to both.
AMQP/RPC/watchdog adapter paths use the existing node-control/core consumer rule.
Existing selector expectations and one focused mapping regression enforce this.
No framework or selector capability was added.

Lead explicitly dropped the third diagnostic commit ef5 because upstream
`f1c248794` replaced its real-backend run_playwright helper with strict packaged
PHP/mock coverage. Its helper, exporter and README were not resurrected or
ported. All three paths equal current master. Old raw diagnostics and the
cancelled-run limits remain retained; current same-name mock scripts cannot
reproduce the old three-machine run. Architect's assessment of `21603e7f8`
identifies changed list-action redirect behavior, without proving the original
post-click timeout resolved. Delete/admin root causes remain unproven.

The final delta has28 paths, two coherent purposes and no new flake pins,
migrations or generated clients. No migrations changed in the upstream refresh
either. All17 production/focused-spec feature blobs and the watchdog fixture
are identical to ef5. Upstream's node production change is confined to cloud-init
user-data, outside this feature; dependency, service config, packaging and test
framework changes still invalidate any blanket compiled-input equivalence claim.
`docs/operations/nodectld.md` retains both upstream package-input guidance and
our existing watchdog contract. I1's range-diff changes only adjacent upstream
bigdecimal context; I2 includes the explicit qualification adaptation. Whole
range patch equivalence is not claimed.

History and full diff: `/tmp/node21-i2-20261214-history.json`,
`/tmp/node21-i2-20261214-range-diff.txt`,
`/tmp/node21-i2-20261214-final.diff` (SHA256
`648ea8ac3b3c704b87555696f97d6192510a4525cf5c3e6c48a25ce281b587cb`).
Final tree `2be3b250e138d0f212b166494916037a1ecc25a5`.
The portal comparison was recaptured at exact28a89129..b9559e06.

Current quick evidence:

| Check | Result and scope |
| --- | --- |
| Nine focused libnodectld spec files in declared component shell, complete session-private gem bundle | 87 examples,0failures, seed33488; `/tmp/node21-i2-20261214-ruby-private-specs.log`. Current Ruby/native inputs, no production assertion failure. |
| Selector regression/current inventory | 60runs/808assertions,0failures; source inventory check passes. |
| CI qualification | 33runs/195assertions,0failures. |
| Touched Ruby lint | 17files, no offenses; `/tmp/node21-i2-20261214-lint.log`. |
| Fixture Nix formatting/parse/whitespace | PASS. |
| Normal amendment precommit and commit-msg hooks | All PASS, no bypass; `/tmp/node21-i2-20261214-amend-hooks.log`. |
| Actual rendered setup/context discriminator | Both script orders, precise repeated unlock acceptance/unrelated rejection, fresh absent profile, actual final stop/restoration,22distinct6/16 cases PASS; both full rendered Ruby scripts compile. `/tmp/node21-i2-20261214-rendered-check.log`. |
| Exact current native tag listing | PASS: both exact recovery/watchdog IDs; command session63412 exit0, no guest run. |
| Source-isolation package prechecks | I0 owns: baseline eval/dry and10control preparation pass; prepared evaluation fails count-closed libnodectld metadata fanout. Blocking diagnosis remains with I0; no realization/VM. |

Execution-environment failures are retained honestly: initial selector-only
GEM_PATH hid checkout bundle gems, and the optional all-files hook run found
stale API HaveAPI0.33 setup. Natural declared checkout shell/API setup resolved
those. Lead authorized normal SIGINT of the optional all-files hook; hook and
known checker children were absent before amendment. Initial spec attempt ran
zero examples because shared `/tmp/dev-ruby-gems` was incomplete. A bounded
private-bundle check also found its incomplete Bundler path; the final scoped
batch used complete checkout Bundler/session-private gems with current declared
native/input paths and passed. No source/pin/hook policy change was used.

Exact current input receipt `/tmp/node21-i2-20261214-inputs.json` binds source
`/nix/store/8zlxa61jba1yfqmfighf8z7zkg7pr61w-source`, config
`/nix/store/d6ym5hxmbai6sgdjyqxzk54s2wq4w1r9-os-test-admin-nodectld-minimal-watchdog.json`,
deriver `/nix/store/3craqr6n2b7nlgcdg2vrpc0r1jg90im0-os-test-admin-nodectld-minimal-watchdog.json.drv`
and7000-path graph (SHA256
`85b6ea6d1fce1030dcde483fc3c1c27076ef8a7ff03a5133ac037cfda0da97a1`).
Both script fragments exactly equal prior cd5; full framework/config/system inputs
differ. Default schedulingCost10 is retained: new compiled baseline is unmeasured,
prior separate-script timings do not establish its current whole-parent rank.
No rank-only run. Two VMs reserve10CPUs/10240MiB total. This is evaluation-only
input evidence, with no retained VM images/runtime-output consumer or old/new
store-identity claim. I0 separately owns its build/root retention.

Prior cd5 grouped22PASS, earlier2eb local22PASS and completed component reviews
remain useful within their original inputs; neither makes current CI green.
Current upstream qualification epoch2 requires compatible qualifying evidence,
with exact selected/completed IDs and local prerequisites. Lead owns affected
review, publication and sufficient current CI selection; no manual dispatch,
push, VM or merge is inferred from this preparation.

## Authorized test-resource cleanup (2026-11-30)

User-requested cleanup removed six inactive runtime directories: the five
`/tmp/node21-i2-vm-{b503001cb,e7f4dd790-recovery,c7e731c0f-recovery,2eb7974d0-recovery,2eb7974d0-watchdog}`
runs and `/tmp/node21-webui-diagnostic-ef5f769a0`. The three retained WebUI
disk images were removed; total allocated blocks unlinked were 7,550,263,296
bytes (7.03 GiB). Fresh exact-path process checks found no references or host
mounts, and all six native locks were held exclusively during removal. All
process command lines were readable; protected unrelated process fd/maps
inspection limits remain recorded in the local cleanup receipt.

Evidence is now at `/tmp/node21-i2-retained-evidence-20261130/`: 844
hash-verified copied files, 51,028,951 bytes, including the quiescent capture
(766 files plus its inventory), original partial-export inventory, run logs and
results, input graph and stop/effects/analysis receipts. Former runtime log
paths in historical receipts map to the same relative paths under this retained
evidence directory. Raw browser data stays local and untracked; the copied
trace remains INCOMPLETE. Historical FAILED results and the diagnostic budget
interruption retain their original meaning.

The supported non-collecting `nix-store --gc --print-roots` query exited 0 and
pruned six stale indirect registrations. No matching live root or registration
remains. No store objects were collected; no source/Git, guest, or session
lifecycle action occurred. Detailed removal and root receipts are
`cleanup-result.json` and `gcroot-result.json` in the retained evidence directory.
Standalone compact logs/input/history receipts outside the runtime directories
remain retained. Source stays frozen at ef5; original WebUI CI cause stays
unknown. No active or ambiguous cleanup target remains.

## Scope and implementation decisions

Nineteen I2 files implement two narrow metadata/probe classes, required
channel/publish/RPC setup/cleanup hooks, daemon/status/debug/wrapper integration,
operations docs, focused specs, the existing watchdog VM fixture and CI tags.
`transaction_watchdog.rb` is unchanged. See [review packet](i2-review-packet.md)
for complete branch/dependency/no-migration provenance and documentation routing.

The new AMQP reason retains failure/recovery age through SQL outages, requires
a fresh independent bounded table read and reuses existing timing/stop behavior.
Normal successful overlapping work ages only the oldest outstanding operation.
Completed connection readiness and stable-idle eligibility are separate: observed
failure exit is not recovery. Later successful current-generation work/RPC or a
completed pass supplies new proof; distinct retry timeouts invalidate interim
proof, while delayed propagation does not invalidate a newer pass twice.
RPC generation binding affects watchdog proof only: old-generation replies are
still returned normally, with no dropping, replay, ack or retry-policy change.

One early scheduling-disabled local status read per newly scheduled overdue
probe consumes only that attempt, avoiding fast-result expiry without moving
ordinary transaction ticks or relaxing 30s freshness. Pending/failed/overrun/
unknown/mismatched results suppress only the AMQP reason. Native probe work
remains single-flight, uses a finite rotated host pass and 10s eligibility
budget, discards late success, and never blocks control/shutdown or shares SQL.

The first VM execution failed (receipt below); intended coverage is: real RabbitMQ interruption with one
refused alternate host, concurrent RPC cleanup and actual subsequent work;
deterministic required-AMQP stall with real independent SQL eligibility; guest
SQL rejection with fixture-only isolation of the unchanged old watchdog.
No exact multi-broker incident reproduction or inactive-entity guarantee claimed.

## Quick checks

Component prefix: `nix develop .#libnodectld -c bash -c 'unset RUBYOPT; export
BUNDLE_PATH=/tmp/node21-i1-gems; ...'`. Preserve declared shell RUBYLIB/native
libosctl and flake-pinned VPSADMINOS_PATH. Ordinary isolated MariaDB specs used.

| Scope | Result / evidence |
| --- | --- |
| Full focused set: new metadata/probe, old transaction policy, CLI, daemon, DB, NodeBunny, RPC and both remote watchdog specs | 75 examples, 0 failures, seed 9344; `/tmp/node21-i2-specs-final.log`. Reused for unchanged probe/DB/daemon/remote/old-policy inputs. |
| Changed scheduler/adapter: cli_watchdog + node_bunny | 29 examples, 0 failures, seed 39380; `/tmp/node21-i2-scheduler-specs.log`. Fast result/nonzero latency, one disabled-probe follow-up, old ticks, attempt binding and lock-independent snapshot. |
| Changed overlap/pre-stop: amqp_watchdog + cli_watchdog | 33 examples, 0 failures, seed 43845; `/tmp/node21-i2-overlap-final-specs.log`. Oldest outstanding operation, latched age and fresh-probe/current-operation recheck. |
| Final failure/proof/generation: amqp_watchdog + node_bunny + rpc_client | 31 examples, 0 failures, seed 52397; `/tmp/node21-i2-final-contract-specs.log`. Exhaustion without idle reset, success after failure, distinct retry events, delayed propagation and stale-generation proof. |
| Touched Ruby lint in root declared shell | 17 files clean before final related batch (`/tmp/node21-i2-lint-final.log`); final six changed files clean (`/tmp/node21-i2-final-contract-lint.log`). |
| Nix formatting | `nixfmt --check tests/suite/admin/nodectld-minimal-watchdog.nix` passed; normal hook also passed. |
| CI selector | 16 runs, 55 assertions, 0 failures/errors/skips; `/tmp/node21-i2-format-selector.log`. Root declared Ruby, unbundled, existing private `GEM_PATH=/tmp/node21-i1-gems/ruby/3.4.0` supplies minitest. |
| Syntax, embedded VM Ruby/YAML and Git whitespace | Passed. |

First 75-example batch used a fresh Luna/low utility under installed package
`/nix/store/fk7yl24hc06qs5rh82x81nmbdqh4i25c-dev-workspace-0.2.0`, catalog
`4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`, native
utility `dw_318b9dc041ba4a34341a3afb985331828740176eb559fd46`, full-access/
approval-never. I1 baseline plus dirty input SHA256:
`ecb2ab6fab76a0976ff1632133927d12839230a2f931b4f0a1f805cabee5ca3f`.
Specs passed; lint/selector initially could not load tools from the component
bundle. Reused I1 root/API tooling and existing private minitest instead; no
source dependency/framework added. Related style fixes were batched. Later
known quick checks ran inline. No uncertain command was relaunched.

## History, hooks, freshness and next gate

Initial I2 `e374da7ad052dfb52c62b94c49e05d4042735d24` passed all normal precommit
and commit-message hooks. Required overlap/failure-proof corrections are folded
into final `b503001cb21929ac141d5e24611d8bf04bfc5c6c`.
Final `/tmp/node21-i2-amend.log` confirms Nixfmt, MigrationSpecs, WebUI/API I18n,
RuboCop and all commit-message hooks passed without warnings or bypass.
I1 hook configuration/signatures and prepared root/API environments were reused
without reinstall, settings override or bypass. Exclusive mutation ownership
followed accepted I1 handoff; no competing writer remains.

Fresh `git fetch origin` retained origin/master at original 07b9 base. No rebase
or target-input change required. Only an unrelated remote feature ref advanced.
Final clean-tree/head/range/whitespace checks passed after amendment.
A second fresh fetch at 2026-11-28 19:36 UTC again retained the exact 07b9 base. Intended range is
I1's one coherent Bunny dependency stream plus I2 behavior; no migrations,
obsolete retained approach, repeated dependency pin, deployment or external-use
boundary. I2's superseded unpublished e374da7ad commit is absent from the final
base-to-head series. Full final diff: `/tmp/node21-i2-review-final.diff`, SHA256
`dd9f68d6eb8a51fccbc7a10c57512dbaa8c11c13c4225e2a0f1d00ab6bccac54`.

Lead accepted the packet and reviewer0 completed all four final lanes with no
Blocking/Important/Advisory findings; see [final review](final-review.md). The
lead-managed native VM operation is active; I2 retains diagnosis/fix ownership.
Feature publication below is complete; no default integration, production
access/mutation, deployment or session lifecycle action.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/

## VM monitor brief prepared before the lead-owned launch

Exact cwd: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-28-node21-network-investigation/vpsadmin`.
Tested source must remain clean at `b503001cb21929ac141d5e24611d8bf04bfc5c6c`,
or be replaced with the later reviewed head after any required fix.

Prepared argv:

```sh
./test-runner.sh test --state-dir /tmp/node21-i2-vm-b503001cb --status-interval 60 --verbose admin/nodectld-minimal-watchdog
```

This is the accepted existing test with supported log/status flags, one test
selection and runner defaults for resources, command timeouts and managed disk
cleanup. No new shell/component bundle is required. The wrapper execs
`nix run .#test-runner -- ...`; flake.nix:148-178 supplies the pinned vpsAdminOS
runner and this repo's tests/testsMeta. No sibling OS checkout or NIX_PATH.

Pinned vpsAdminOS input:
`e9d55bada43c888ae91139d549d156a0831817de`, narHash
`sha256-mKPHl/SUrgVdGjVvfv2+N06pGYo8F7vRZIPp7bgfFNA=`, source
`/nix/store/dmfpxayn42w7b4kym8sdps3amh8n0239-source`.
Pinned nixpkgs: `e4bae1bd10c9c57b2cf517953ab70060a828ee6f`, narHash
`sha256-Kell/SpJYVkHWMvnhqJz/8DqQg2b6PguxVWOuadbHCc=`.
The reviewed flake.lock is unchanged by I1/I2, SHA256
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`. Runner resolves the local reviewed
repo input and Nix configurations; record emitted derivation/config paths when
execution actually starts. During this preparation I2 ran no VM build/test evaluation; only read-only
flake input-path resolution and pinned runner documentation. The subsequent
lead-owned launch and its result remain authoritative for runtime inputs.

Planning duration: roughly 15–30 minutes with usable cached closures, not a
measured run duration or hard deadline. Four retained TERM-to-KILL cases alone
account for at least four minutes. Cold builds/substitution can extend it;
do not add a total wall-clock timeout or repeat a quiet run for a new handle.

Suggested full outer log: `/tmp/node21-i2-vm-b503001cb.log`, preserving exact exit
status. State path from pinned TestState.directory:
`/tmp/node21-i2-vm-b503001cb/os-test-admin__nodectld-minimal-watchdog-7cec6e1c/`.
It contains `test-runner.log` and `test-result.txt` plus normal machine logs;
use the runner's emitted actual paths/heartbeat as authority. Default heartbeat
is 300s, suite status is explicitly 60s and verbose output includes log paths.
Retain build errors, failed examples, guest logs and final summary for diagnosis.

Escalate failed preparation/assertions, guest kernel failure or unresponsive
runner to I2/lead; watcher does not diagnose/retry/edit or start debug. Unexpected
LOCAL Linux kernel compilation is a stop-and-investigate condition under the
workspace verification rule (this change does not alter kernel sources/config).
Interrupt only this owned command, preserve output and report exact build target;
I2 checks substitution/input provenance. Do not interrupt another run/builder.

Cancellation is limited to this exact local runner invocation and its own
children/state. Use its native interrupt/terminal handle, then wait for actual
runner/evaluator cleanup and reconcile child processes/state locks before
claiming quiescence. The pinned executor rescues exceptions to stop scheduling
and join workers; evaluator ensure kills/cleans its machines. This is source
inspection, not a cancellation experiment or guarantee of immediate exit.
Never use a global QEMU/Nix kill or remove locks/disks blindly. Monitor cancel
only cancels notification/continuation, not the native command. Do not relaunch
until any unfinished command effects are reconciled. Session lifecycle remains
open; no archival/deletion/service cleanup is requested.


## Feature publication and initial CI discovery, 2026-11-28 20:06 UTC

Lead released this bounded delivery driver after final independent review while
local VM input remained frozen. Fresh fetch/default-symref check confirmed
`master` still `07b9fca3a5d6e54d38aae96b5db6a520840c8e80`, with no remote feature
branch. In the declared root `.#vpsadmin` environment, ordinary nonforce SSH push
of the exact reviewed SHA to `refs/heads/2026-11-28-node21-network-investigation`
exited 0. Installed executable Overcommit pre-push hook path was used normally;
no bypass, settings change or hook-specific output. Log:
`/tmp/node21-i2-push.log`.

Post-push `git ls-remote --heads origin ...` proves remote feature head
`b503001cb21929ac141d5e24611d8bf04bfc5c6c` and remote master unchanged at07b9.
Local head remains b503; project/index clean. No rebase/source/index change.
`dev-session worktree capture-comparison` succeeded with base07b9/headb503.

One bounded read-only GitHub query for exact b503 SHA and push event found:

| Workflow | Workflow ID | Run ID / attempt | Initial state |
| --- | --- | --- | --- |
| i18n health | 307073542 | [46184554621](https://github.com/vpsfreecz/vpsadmin/actions/runs/46184554621) / 1 | in_progress |
| API Specs (topic parallel) | 234996228 | [46184554745](https://github.com/vpsfreecz/vpsadmin/actions/runs/46184554745) / 1 | queued |
| CI | 228803702 | [46184554696](https://github.com/vpsfreecz/vpsadmin/actions/runs/46184554696) / 1 | queued |
| RuboCop | 229534945 | [46184554702](https://github.com/vpsfreecz/vpsadmin/actions/runs/46184554702) / 1 | in_progress |
| libnodectld Specs | 247475646 | [46184554632](https://github.com/vpsfreecz/vpsadmin/actions/runs/46184554632) / 1 | in_progress |

All are repository `vpsfreecz/vpsadmin`, head b503, created
`2026-11-28T20:05:38Z`. Lead owns runtime CI registration/observation. I2 did not
await CI, trigger workflows or inspect/poll the managed VM. VM operation
`e1a96c10-67f4-4c1e-a32a-0464f206456e` remains pending; no passing result or final
branch readiness is claimed. Publication does not authorize integration.


## First managed VM failure and controlled stop, 2026-11-28

Managed operation `e1a96c10-67f4-4c1e-a32a-0464f206456e`, native thread
`01a223b3-363a-76d2-89df-be3988045bed`, tested clean b503. Utility terminal:
FAILED, exit 1, source session 76734 terminal, elapsed 1,932,100 ms (lead report).
Requested outer `/tmp/node21-i2-vm-b503001cb.log` was not created; use emitted
state logs, not that proposed capture path:
`/tmp/node21-i2-vm-b503001cb/os-test-admin__nodectld-minimal-watchdog-7cec6e1c/`.

Immutable inputs:

- Config `/nix/store/vnpgdz8ghb32pglp0gzgx97apdcizyqw-os-test-admin-nodectld-minimal-watchdog.json`, SHA256 `2b48b1247812bb377692e1b2748235c9b9fecc5d1a74956c8503d20b049b0593`.
- Derivation `/nix/store/y6cqviymmzfs90pvz8dnm9ps9x47zqcm-os-test-admin-nodectld-minimal-watchdog.json.drv`; embedded script SHA256 `1da74889e2ece4e672e32884ceebca3e0324c935c012e04cb13f2a72187f024a`.
- DNS system `/nix/store/vy6iaf4w1qrka0k515gi1w4zdrh9w4q6-nixos-system-vpsadmin-dns1-26.05pre-git`; services `/nix/store/nq6fvj9dlg4s0irbzpyj7nc00if891bn-nixos-system-vpsadmin-services-26.05pre-git`.
- Fixture `/nix/store/7y6gw7nd4xkajhc1xqpifn9f0axqax8g-nodectld-watchdog-fixture.rb`.

UTC chronology (runner/shell headers are +0100): mailer example 4, real RabbitMQ
interruption and concurrent RPC cleanup, ran 19:59:37–20:00:45 and failed waiting
for its recovery marker. `services-shell.log:4000` onward shows child 1267 waiting
in `NodeBunny#create_channel` (line 97 sleep, line 94 mutex), via
`required_operation:71`, `RpcClient#setup_channel_once:155`, retry setup and
fixture worker line 49. A second worker waits for the same creation mutex.
The TCP REJECT rule was removed 19:59:44, but the accelerated fixture's NEW AMQP
watchdog restarted the child at 19:59:53.087853 after its 10-second deadline and
a successful independent DB read. This establishes interference between fixture
recovery and accelerated policy; it does not establish a Bunny recovery defect.
Artificial local `close_transport` also did not prove a real TCP loss occurred.
Mailer examples 1–3 and 5–10 passed independently.

DNS examples 11 onward repeatedly failed the same initial control-socket
readiness prerequisite (~180 seconds each). Console shows the simple unit was
started; shell reports `/run/nodectl/nodectld.sock` absent. The actual startup
exception/journal was not captured. Global 10-second acceleration before remote
SQL/Rabbit readiness is a proven source hazard, not proof of the actual DNS
cause; see [D1 evidence](dns-startup-evidence.md). No DNS production fix is justified
from these logs. Remaining repeated readiness failures supplied no independent
watchdog behavior evidence.

Lead authorized exact-run interruption after retaining available logs. At
20:20:30.810749 UTC I sent SIGINT only to evaluator PID 2786214, start ticks
249729820, parent/process group 2784260 (parent start ticks 249728144), after
checking exact argv, both fd5 state-lock references, parent FLOCK ownership and
immutable config hash. No process-group/global kill or guest-controller access.
Pinned evaluator `do_run:764–784` performed normal own-machine cleanup. DNS and
services logs record QEMU exit 0/destroy at 20:20:31 and 20:20:33 UTC. All recorded
parent/evaluator/QEMU/virtiofsd PIDs, group members and state/disk/source lock
holders were absent afterward; retained `test-result.txt` is `unexpected_failure`.
After-script journal collection hit `MachineShellClosed` during interruption;
DNS startup journal remains unavailable. No locks/disks were removed manually,
no monitor cancellation/resolution, no session lifecycle action, no relaunch.

Accepted narrow correction: production timing through startup and real TCP
recovery; a construction-time fixture flag enables acceleration only after
readiness, with one controlled fixture service restart before intentional expiry
cases. Remove artificial local close, observe real loss/recovery-start and a
new completed generation, join/report RPC worker errors with full backtraces,
require unchanged PID plus actual RPC/application work, and capture both roles'
journals/status/snapshot on first failure. Existing framework `--test-config`
will select only startup/recovery cases through one test-specific flag. No
production thresholds, backoff, acknowledgment, replay or cleanup semantics change.


## Intermediate correction and targeted-route gap (superseded below)

Intermediate local head `38ccc305628174ba091bc56640184f839478f111`, tree
`cae16b9338b6ea7adf0991fc0e02b1d9579e3d63`, parent I1 `fad5ad574f3e9ce05acc09d80438ddabfbd8ffc4`.
Two logical commits remain over original base 07b9. The old reviewed/published
b503 boundary is preserved above and in final-review.md; it is not claimed to
be the final corrected implementation. No fix push or VM launch yet.

`git diff --name-only b503..38ccc305` contains only
`tests/suite/admin/nodectld-minimal-watchdog.nix`; every other tracked runtime,
production, documentation and dependency blob is identical. No migration or pin
stream changed. Fixture changes: production startup/recovery timing, one
construction-time fast-profile flag/restart after readiness, six targeted
normal-work/recovery/fast-readiness cases versus 22 full cases, actual TCP/RPC
loss and recovery-generation evidence, worker full backtraces, first-failure
both-role journals/status/probe snapshots and shared prerequisite abort.

Native extracted Ruby syntax, Nix parse, Git whitespace, Nixfmt and extracted
profile/deadline/DSL registration checks passed. These are fixture checks;
unchanged product quick-check and old independent-review evidence retains its
prior scope. Final normal pre-commit and commit-message hooks passed, including
Nixfmt, MigrationSpecs, WebuiI18n, RuboCop and ApiI18n; log
`/tmp/node21-i2-vm-fix-consolidate.log`. Guarded consolidation verified tree
identity before/after. An initial ambient pre-rebase hook refused its unsigned
configuration and the following unguarded amend ran on the temporary third
commit; this was reconciled to a clean tree, trusted unchanged configuration
was signed normally in the declared root shell, and guarded rebase/amend then
completed. No hook bypass, broad reset/clean/stash, push or lost source changes.
Old-to-new tree delta and range-diff: `/tmp/node21-i2-vm-fix-delta.diff` and
`/tmp/node21-i2-vm-fix-range-diff.txt`. Fresh origin fetch still reports master
`07b9fca3a5d6e54d38aae96b5db6a520840c8e80`.

Actual required Nix evaluation exposed a targeted-route blocker before any VM:
pinned runner evaluate-tests.nix refuses `--test-config` because vpsAdmin does
not export `flake.lib.testFramework.mkTests/mkTestsMeta`. Source-only inference
that the global flag was usable was incomplete. Lead/architect have the precise
gap and bounded alternatives (expose the existing framework compatibly, or use
native named scripts). No additional project edit has been made for that choice.
The proposed selector remains `i2-recovery-only.nix`, exact content
`{ nodectldWatchdogRecoveryOnly = true; }`, SHA256
`881b1c80f7a8ad94730c6ecfb484f8f13937e5533ef71ececac7c34715dd59f2`;
it cannot yet be claimed as a usable CLI route.


## Final native-script correction and review handoff

Final local head **`e7f4dd790d63c00d07c18f321c4132791c487a91`**, tree
`be55c9a82949424e956bf0988ad5c82d5c2cede3`; parent is unchanged I1
`fad5ad574f3e9ce05acc09d80438ddabfbd8ffc4`, base is still
`07b9fca3a5d6e54d38aae96b5db6a520840c8e80` after fresh origin fetch.
Two logical commits, clean project/index, no source operation left running.
Only the existing watchdog fixture differs from old b503. All other tracked
runtime, production, dependency and documentation blobs are identical; no
migration or dependency-stream change. Old review and failed-VM receipts remain
applicable only to their stated ranges. No corrected-head push or VM run.

The lead/architect selected native named scripts after the unsupported
`--test-config` preflight. The final source has no test-config Boolean or flake
export. One shared Nix script function produces `#recovery` and `#watchdog`.
Each awaits real backend/daemon prerequisites and can run fresh; it also restores
production timing if a previously selected script left the fixture accelerated.
`#recovery` has six cases (normal work, real TCP/RPC recovery, fast-profile
readiness for each role). `#watchdog` has the remaining sixteen intentional
expiry, DB-gate and supervision cases; its fast readiness is a prerequisite,
not a duplicate scenario. Full grouped invocation is `#*`.

Quick checks passed:

- Native Ruby syntax of fixture and both rendered script bodies; Nix parse,
  Nixfmt and whitespace.
- Extracted unchanged profile block: production 900s/30s and fast 10s/1s;
  before/at-deadline semantics retained.
- Actual Nix-rendered script registration: 6 + 16 = 22 distinct cases, both
  fresh-role and fast-profile guards retained. Common helpers are unchanged.
- Native `./test-runner.sh ls 'admin/nodectld-minimal-watchdog#recovery'` and
  `#watchdog`, and the same two exact paths with `--filter 'tag=ci'`, all exit 0
  and return their exact paths. Both scripts inherit CI tags, so grouped/CI
  coverage includes the same complete 22-case union. No CI selector edit needed.
- Unscoped CI-tag listing expanded whole-repository `testsMetaAll`; it was
  stopped after several minutes as unnecessary scope, then replaced by the
  successful exact-path CI queries. Only its verified read-only Nix child
  3272363 (parent 3271499, start ticks 250089572) received SIGINT at
  20:50:52.300453 UTC. Parent batch exited 1 normally; no guest/source mutation.
  The global `#*` listing is not claimed executed. Two exact CI selections plus
  the complete two-key metadata establish this fixture's group membership.
- All normal final pre-commit and commit-message hooks passed, no bypass or
  warnings. `/tmp/node21-i2-native-final-commit.log`.

Preflight input identity, no guest build/boot:

| Input | Exact identity |
| --- | --- |
| Native repository-source archive | `/nix/store/fywa3lclf58v6ijrqjbqlmdj0psf8a3x-test-runner-repository-source`, source link `/nix/store/4jclvmn84n17cwmdhffnq1yllxqpxq0b-source` |
| Worktree flake outPath | Same exact `/nix/store/4jclvmn84n17cwmdhffnq1yllxqpxq0b-source`; binds full Nix preflight to native source snapshot |
| Fixture source SHA256 | `da8db7210a8ef270f03c1a39770600fcf616ffe689f4339138bb0b9fa08fac8d`, matches native archive |
| Flake lock SHA256 | `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`, unchanged and matches archive |
| Config output / derivation | `/nix/store/kjw96bp22dgrl86q53a828nf2aj1s6f2-os-test-admin-nodectld-minimal-watchdog.json`; `/nix/store/a7skclx0bcd4jmivanzr4p6ikkzj2fia-os-test-admin-nodectld-minimal-watchdog.json.drv` |
| Fixture Ruby output / wrapper | `/nix/store/mjg5ra80jii8yj3hvrrhz6h7qhaf2xrg-nodectld-watchdog-fixture.rb`; `/nix/store/kp8iip8lcsspifndk1kr8wjgbccjf5i5-nodectld-watchdog-fixture` |
| Recovery script SHA256 | `b68aeb3b8410ce62e3f00e60e070c4475ceb9bc6bdaeccc3eb00d4bdcc86e62d` |
| Watchdog script SHA256 | `d38085b033af46bd309c49cc82a4bbcffaec314577e71efa38658b7c7aab2650` |
| DNS / services system | `/nix/store/z3fdi85pw65cd69i7d54wh075cycgx8r-nixos-system-vpsadmin-dns1-26.05pre-git`; `/nix/store/wsiq8scawlcizjjzg00s6kjy4687wvqw-nixos-system-vpsadmin-services-26.05pre-git` |

Full config derivation graph: `/tmp/node21-i2-native-derivation-inputs.txt`, 6,988
paths, SHA256 `bb8d8fb0c6b8758b9ae8f1ac82f127ca6f095d4a911ee7cda101f482ab1af321`.
Compact parsed inputs `/tmp/node21-i2-native-inputs.json`; raw evaluated config
`/tmp/node21-i2-native-config.json`. Nix evaluation materialized only the small
source archive/import prerequisites, no VM system/kernel build or boot.

Review artifacts: old b503 -> final tree delta
`/tmp/node21-i2-native-delta.diff` SHA256
`09ed4250c505da80f7490516a37796e2247e590677a0921f5e53e0f75d922c96`;
I2 range-diff `/tmp/node21-i2-native-range-diff.txt` SHA256
`41fa293a6d4add7b8fb4b28dc046025b1070473a998ff82d2dcf406e33cd5160`;
complete 07b9 -> final `/tmp/node21-i2-native-full.diff` SHA256
`fc0c2ca01bc83ee8cc4c8820a86f0efa6dd9e1490c3f508d87272a61ffc17612`.
Source/index now frozen for lead's affected-review disposition. No broad repeat
of unchanged product specs, old API CI, or previously reviewed runtime source.

Next after review/release: six-case recovery script once (estimated 5–10 minutes
cached), then sixteen-case watchdog script once on the same exact head. The
latter retains four real TERM-to-KILL waits; estimate 10–20 minutes cached.
No total timeout added. First readiness failure now captures both roles'
startup journals/status/socket/snapshots and aborts its shared context; recovery
worker errors retain full backtraces. No exact incident-interleaving claim.


## Exact next-run brief (prepared, not launched)

Cwd for both: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-28-node21-network-investigation/vpsadmin`.
Source remains clean at `e7f4dd790d63c00d07c18f321c4132791c487a91`; input graph
and archive above. Both state/log prefixes were absent during preparation.
Each source command is `bash -c` with the following exact argument, preserving
runner exit through `pipefail` and guaranteeing a shared full outer log:

```sh
set -euo pipefail
test ! -e /tmp/node21-i2-vm-e7f4dd790-recovery
test ! -e /tmp/node21-i2-vm-e7f4dd790-recovery.log
./test-runner.sh test --state-dir /tmp/node21-i2-vm-e7f4dd790-recovery --status-interval 60 --verbose 'admin/nodectld-minimal-watchdog#recovery' 2>&1 | tee /tmp/node21-i2-vm-e7f4dd790-recovery.log
```

After recovery passes once, the remaining set on the same head:

```sh
set -euo pipefail
test ! -e /tmp/node21-i2-vm-e7f4dd790-watchdog
test ! -e /tmp/node21-i2-vm-e7f4dd790-watchdog.log
./test-runner.sh test --state-dir /tmp/node21-i2-vm-e7f4dd790-watchdog --status-interval 60 --verbose 'admin/nodectld-minimal-watchdog#watchdog' 2>&1 | tee /tmp/node21-i2-vm-e7f4dd790-watchdog.log
```

Expected state subdirectory for each prefix:
`os-test-admin__nodectld-minimal-watchdog-7cec6e1c`, containing emitted config,
`test-runner.log`, per-machine shell/console/operation logs and final
`test-result.txt`. Emitted actual config/derivation/input paths remain
runtime authority; compare them with preflight identities. Utility must report
failed preparation/assertions immediately, retaining ownership and final exit.
No total wall-clock timeout or duplicate launch. Unexpected LOCAL kernel build
is stop-and-investigate under the existing workspace exception; inputs still
use the substituted original kernel.

Controlled interruption, if required and authorized, follows the proven exact
owned evaluator SIGINT path: verify source argv/state lock/config/start ticks
and parent/child identity, interrupt only that evaluator, retain watcher/source
observation, wait for normal parent/evaluator/guest cleanup, and reconcile
processes/locks and authoritative source exit. Never global-kill QEMU/Nix, steal
the controller connection, remove live locks/disks or use monitor cancellation
as command interruption. This does not grant session lifecycle actions.


## Corrected-head feature publication

After affected final review reported zero findings, lead authorized the exclusive
publication window. Fresh fetch/default proof required remote master and HEAD
at `07b9fca3a5d6e54d38aae96b5db6a520840c8e80` and the owned unmerged feature at
`b503001cb21929ac141d5e24611d8bf04bfc5c6c`. Clean local head/branch, canonical
SSH push URL and executable pre-push-hook guards passed. In declared root
`nix develop .#vpsadmin`, normal Git push with exact explicit lease
`--force-with-lease=refs/heads/2026-11-28-node21-network-investigation:b503001cb21929ac141d5e24611d8bf04bfc5c6c`
published only `e7f4dd790d63c00d07c18f321c4132791c487a91` to that feature ref.
Exit 0, installed normal hooks, no bypass. Log `/tmp/node21-i2-e7f4-push.log`.
Remote-after proof confirmed exact feature equality and unchanged master/HEAD;
project/index remained clean and current comparison was recaptured.
Proof files `/tmp/node21-i2-e7f4-publication-before.txt` and `-after.txt`.

One bounded GitHub inventory for exact new SHA and push event returned the
following attempts, created `2026-11-28T21:05:37Z`:

| Workflow | Workflow ID | Run ID / attempt | Initial state |
| --- | --- | --- | --- |
| libnodectld Specs | 247475646 | 46189779854 / 1 | in_progress |
| RuboCop | 229534945 | 46189779845 / 1 | in_progress |
| CI | 228803702 | 46189779861 / 1 | queued |

No API/i18n run appeared in this exact-head inventory. Raw response
`/tmp/node21-i2-e7f4-push-workflows.json`. No repeated query, CI observation,
manual workflow trigger or old-run cancellation by I2. Lead owns runtime CI
registration, superseded-old-CI cancellation and the new monitored VM launch.
Publication window is complete/relinquished; source/index remain frozen. No VM,
merge, default push, deployment or session lifecycle action was performed.


## e7f4 recovery run: actual failure and bounded correction release

Managed operation `6379c738-cc4d-49f1-ac43-b60a625d7b66`, source session 15664,
terminal FAILED exit 1, elapsed 747.85s; lead reports utility/all cells joined.
Cases 1,3,4,5,6 passed, only mailer real-recovery case 2 failed in 70.24s.
All three DNS cases, including real recovery and fast readiness, passed. This
strengthens DNS evidence without proving the earlier b503 startup cause.

Exact first failure is `Timeout occurred while waiting for mailer actual AMQP
loss` (`test-runner.log:5679`), because its before-attempt marker never arrived
before the process crashed. At 22:15:54 +0100 baseline wrapper 330/child 548 was
ready, generation 0, no operations. REJECT inserted 22:15:55; actual child logs
ECONNRESET at 21:15:55.473953 UTC and announces network recovery. At
21:16:10.473240 a channel-open timeout forces recovery. At 21:16:11.355997
regular status update raises `Bunny::ChannelAlreadyClosed`, channel 3, through
Bunny channel.rb:2713/779, exchange.rb:163, NodeBunny#publish_drop:161,
NodeStatus#update:71, Daemon#run_threads:363/360. Daemon exit 1 is explicit at
21:16:11.453694; wrapper exits and systemd starts replacement wrapper 875/child
890. This is a real optional-publication process failure, not a 900s watchdog
restart or only a marker expectation. Rule removal succeeds 22:16:56 in ensure.
Old child metadata remains generation 0 with two RPC-setup/channel token pairs;
no recovery completion/worker result or error marker was captured before death.

Exact deployed Bunny 3.6 exceptions.rb:6/95/205 defines sibling
ConnectionClosedError and ChannelAlreadyClosed under Bunny::Exception /
StandardError. Both existed in 2.24 (6/92/202); basic_publish already checked
closed state in 2.24:643–644 (3.6:778–779). The significant ordering is 3.6
handle_network_failure:835–843 calling channel.connection_closed! before pool
cleanup and before-attempt notification at 1014. 2.24:732–761 did not mark
channels closed at this early point. Canonical baseline and current wrapper
catch only ConnectionClosedError in publish_drop. A closed channel therefore
escapes the optional path before its recovery gate callback. This is a prior
disposable-publication containment gap exposed by 3.6 ordering, not a new error
API or proof of the original incident race.

Actual emitted config is the exact preflight store output kjw96... and deriver
a7sk... recorded above; raw SHA256
`a137d886637ed9dc11321fec0a0bd7f1c624d7bf9d941e9b2ffe43f847749a96`.
Both script SHA256s and both machine systems exactly match the preflight manifest.
Outer log source preparation also names the same bf9... repository-source drv.
Logs: `/tmp/node21-i2-vm-e7f4dd790-recovery.log` and exact state directory below
that prefix. `test-result.txt` is unexpected_failure. Services QEMU 3508365
(start ticks 250224443) and DNS QEMU 3509257 (250225491) exited normally status 0,
DNS at 22:18:47 and services 22:19:04 +0100; normal destroy records follow.
Both PIDs are absent, no exact-state lock holder or matching runner/guest
process was found. No interruption, guest controller operation or manual disk/
lock cleanup was performed by I2 in this run.

Lead/architect released only: typed ChannelAlreadyClosed containment in
publish_drop (same log/false/no replay/ensure), actual 3.6 pre-callback regression,
and fixture fresh journal-cursor + wrapper/child-bound TCP-loss evidence with
prompt cleanup and fatal child-exit detection. New generation/real RPC and
application work/same PID remain required. Required publication, RPC retries,
acknowledgments, 900s policy and optional-drop watchdog state remain unchanged.


## Final closed-channel compatibility correction and publication

Final base/head: `07b9fca3a5d6e54d38aae96b5db6a520840c8e80` ..
**`c7e731c0fa313d807fece70884710f9c9e2494cf`**, tree
`484e7a90f896aa5925e7b26d3f33b32772256952`. Exactly two coherent commits:

1. `d104dc6b2e5e6c6608c51c108c057ee5b67891ad`: Bunny 3.6 upgrade, exact optional
   closed-channel rescue and real-client compatibility regressions. Nine files;
   the new compatibility spec has no dependency on the later watchdog class.
2. `c7e731c0fa313d807fece70884710f9c9e2494cf`: AMQP/DB watchdog integration,
   journal-cursor loss witness, fatal original-child checks and watchdog-specific
   no-optional-episode assertion. Nineteen files.

No fixup/obsolete third commit, conflict, dependency-stream repetition or migration.
Scoped patch save/reverse and guarded edit/amend preserved all three final source
files byte-for-byte against focused-tested inputs. Delta from reviewed e7f4 is
exactly three existing files, 73 insertions/7 deletions: NodeBunny typed optional
rescue, two focused specs (plus watchdog assertion), existing VM fixture witness/
failfast. Every other runtime, dependency, documentation and configuration blob
is identical. No required publication/RPC/ack/retry or watchdog-policy change.
Maintained operations docs remain accurate; no new operational procedure needed.
Lead explicitly accepted this as narrow correction under review policy 9/10,
reusing the two completed independent reviews; no third review turn was requested.
Old reviewed and FAILED runtime boundaries remain retained above.

Checks:

| Command / scope | Result |
| --- | --- |
| `nix develop .#libnodectld` with unset RUBYOPT, private `BUNDLE_PATH=/tmp/node21-i1-gems`; `bundle exec rspec spec/nodectld/node_bunny_spec.rb` | 10 examples, 0 failures, seed 4272; 0.23018s tests / 12.36s load. `/tmp/node21-i2-closed-channel-specs.log`. Actual Bunny 3.6 closed-channel/pre-callback, one attempt, false/no episode, gate release and unrelated error propagation. |
| Root `.#vpsadmin` RuboCop on NodeBunny/source spec and Nixfmt on fixture | 2 Ruby files, zero offenses; Nixfmt/whitespace passed. `/tmp/node21-i2-closed-channel-lint.log`. |
| Actual helper extraction using retained failed journal MESSAGE body | Passed `/tmp/node21-i2-closed-channel-witness-check.rb`. Stripped systemd outer `nodectld[330]:`; body retains both wrapper #330] and child #548]. Positive actual loss/announcement/callback and negative other wrapper/child/generation/unrelated text; exact captured cursor passed to after-cursor read; pre-cursor row excluded by that request boundary. Fatal identity changes raise RuntimeError through the RSpec wait helper. No live guest/journal invocation. |
| Extracted and actual Nix-rendered Ruby syntax/registration | Both scripts compile; recovery6 + watchdog16 = 22 distinct cases, fresh-role/fast guards retained. |
| Final Nix evaluation and native exact-path `ls --filter tag=ci` | Both script paths pass on clean C7. Fresh Luna/low utility `/root/i2_final_preflight`, tool session 91807, launched exactly once and terminal exit 0/all owned cells joined. Installed package fk7yl...; utility dw_318b...; full_access/danger-full-access/never. Raw catalog SHA256 `21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f`. `/tmp/node21-i2-c7-{config.json,eval.log,ci-recovery.log,ci-watchdog.log}`. Only source-snapshot preparation materialized; no VM/system/kernel build/boot. |
| Both logical commit amendments, normal installed hooks | All pre-commit/commit-message hooks pass, no bypass. I1 original body has nonblocking 72-column warnings; all lines <=80. I2 no warnings. `/tmp/node21-i1-compat-commit.log`, `/tmp/node21-i2-compat-commit.log`. |

Native input manifest `/tmp/node21-i2-c7-inputs.json`; raw derivation graph
`/tmp/node21-i2-c7-derivation-inputs.txt`, 6,988 paths, SHA256
`08e5340b57db6a6528f7ff8a13e6438ae57e4427d57ae825759902af09e2c6d5`.
Native snapshot and worktree flake outPath are the same
`/nix/store/ggagcsb6i0wnr0r9d70m9bp9hm4nngqb-source`; archive
`/nix/store/0p7hp00k1mz8d5vq0cwn02nq1hm6bqxh-test-runner-repository-source`.
All three changed source hashes and unchanged flake lock match that archive.

- Config `/nix/store/g65znscqz64sjxf8jfbzq2k33vcjk99y-os-test-admin-nodectld-minimal-watchdog.json`; derivation `/nix/store/g5751gp655il8jrgg500i0bwqp0vdwsd-os-test-admin-nodectld-minimal-watchdog.json.drv`.
- Fixture Ruby remains `/nix/store/mjg5ra80jii8yj3hvrrhz6h7qhaf2xrg-nodectld-watchdog-fixture.rb`; wrapper `/nix/store/scilny7rrvkkxbyjm5ca9nzbm8i75zvz-nodectld-watchdog-fixture`.
- DNS `/nix/store/0fvfkl47nnvlwrkxq1p2hw4laigiv1xh-nixos-system-vpsadmin-dns1-26.05pre-git`; services `/nix/store/v6wpc7x7fdzgc5qdhsq4ldz779nky4dy-nixos-system-vpsadmin-services-26.05pre-git`.
- Recovery script SHA256 `faa766a3d57b602642b2453d74867ece436671463c15bff18924805c75a21340`; watchdog `925d0e339b579c3e77ff6427b20a6593b61f8b92d292be26395cb95b3328f865`.
- Delta `/tmp/node21-i2-compat-delta.diff` SHA256 `4e77eeb857abbfcd33fe085eaec9db0888966fd3f8f88a7e32c1cf976544827d`; full diff `/tmp/node21-i2-compat-full.diff` `a515124157958a677f5d58b61fdb806147a495b1fd7fd821d2d933086fc58770`; range-diff `/tmp/node21-i2-compat-range-diff.txt` `bb3cc7e0900d1ed15ac9e1908c72363483201c8d6716cac56e27a34c53923502`.

Conditional publication completed with exact fresh remote E7/master07b9 guards.
Declared root environment, SSH push ONLY owned feature with
`--force-with-lease=refs/heads/2026-11-28-node21-network-investigation:e7f4dd790d63c00d07c18f321c4132791c487a91`
exited 0 via normal hooks. Remote-after proof equals exact C7, master/HEAD remain
07b9; project/index clean, comparison captured. Logs/proofs
`/tmp/node21-i2-c7-push.log`, `/tmp/node21-i2-c7-publication-{before,after}.txt`.
No default push/integration, VM launch, CI observation/cancellation or lifecycle action.

One exact-head push GH inventory, all attempt1, created `2026-11-28T21:43:14Z`:

| Workflow | Workflow ID | Run ID | Initial state |
| --- | --- | --- | --- |
| API Specs | 234996228 | 46193014282 | queued |
| CI | 228803702 | 46193014266 | queued |
| libnodectld Specs | 247475646 | 46193014322 | in_progress |
| i18n health | 307073542 | 46193014263 | in_progress |
| RuboCop | 229534945 | 46193014308 | completed/success |

Raw `/tmp/node21-i2-c7-push-workflows.json`. Lead owns superseded-E7 CI
cancellation, new observer registration and fresh monitored VM release.
Publication window relinquished; source/index frozen at C7.

Complete final branch inventory (26 unique paths):

- `docs/operations/nodectld.md`
- `libnodectld/lib/nodectld/amqp_watchdog.rb`
- `libnodectld/lib/nodectld/daemon.rb`
- `libnodectld/lib/nodectld/node_bunny.rb`
- `libnodectld/lib/nodectld/remote_commands/watchdog_debug.rb`
- `libnodectld/lib/nodectld/remote_commands/watchdog_status.rb`
- `libnodectld/lib/nodectld/rpc_client.rb`
- `libnodectld/lib/nodectld/watchdog_db_probe.rb`
- `libnodectld/libnodectld.gemspec`
- `libnodectld/spec/nodectld/amqp_watchdog_spec.rb`
- `libnodectld/spec/nodectld/cli_watchdog_spec.rb`
- `libnodectld/spec/nodectld/daemon_spec.rb`
- `libnodectld/spec/nodectld/node_bunny_spec.rb`
- `libnodectld/spec/nodectld/remote_commands/watchdog_debug_spec.rb`
- `libnodectld/spec/nodectld/remote_commands/watchdog_status_spec.rb`
- `libnodectld/spec/nodectld/rpc_client_spec.rb`
- `libnodectld/spec/nodectld/watchdog_db_probe_spec.rb`
- `nodectld/lib/nodectld/cli.rb`
- `packages/libnodectld/Gemfile.lock`
- `packages/libnodectld/gemset.nix`
- `packages/nodectl/Gemfile.lock`
- `packages/nodectl/gemset.nix`
- `packages/nodectld/Gemfile.lock`
- `packages/nodectld/gemset.nix`
- `tests/ci-selection.yml`
- `tests/suite/admin/nodectld-minimal-watchdog.nix`


## Historical C7 runtime commands (recovery FAILED; watchdog held)

Same cwd as above; clean exact C7/source/input manifest. Fresh state/log paths
must be absent. Source argv is `bash -c` with each exact argument below, preserving
exit status/full outer log; do not start either without lead's VM release.

```sh
set -euo pipefail
test ! -e /tmp/node21-i2-vm-c7e731c0f-recovery
test ! -e /tmp/node21-i2-vm-c7e731c0f-recovery.log
./test-runner.sh test --state-dir /tmp/node21-i2-vm-c7e731c0f-recovery --status-interval 60 --verbose 'admin/nodectld-minimal-watchdog#recovery' 2>&1 | tee /tmp/node21-i2-vm-c7e731c0f-recovery.log
```

After that recovery6 passes, remaining watchdog16 once on the same exact head:

```sh
set -euo pipefail
test ! -e /tmp/node21-i2-vm-c7e731c0f-watchdog
test ! -e /tmp/node21-i2-vm-c7e731c0f-watchdog.log
./test-runner.sh test --state-dir /tmp/node21-i2-vm-c7e731c0f-watchdog --status-interval 60 --verbose 'admin/nodectld-minimal-watchdog#watchdog' 2>&1 | tee /tmp/node21-i2-vm-c7e731c0f-watchdog.log
```

Expected 5–10min cached recovery and 10–20min watchdog with four retained real
60s TERM waits; estimates, no total timeout/backoff. Same state subdirectory
`os-test-admin__nodectld-minimal-watchdog-7cec6e1c`; actual emitted config/input
identities remain runtime authority. First failed example/preparation must be
escalated promptly while original utility retains source observation. Existing
exact-owned interruption/cleanup and unexpected local-kernel escalation brief
above applies; no global kill/controller theft/session cleanup is authorized.
This correction addresses the observed optional-status crash, not proof of the
original multi-broker incident interleaving. The subsequent C7 recovery failure
and fixture provisioning cause are retained below; watchdog remained held.


## C7 DNS bootstrap failure (retained FAILED receipt)

Operation `55993327-4771-4d1b-b3d4-adc6394f1d47`, native source session 15197,
terminal FAILED exit 1, elapsed 806.92s; all utility cells joined per lead.
Recovery script ran 551.86s. Mailer cases 1/2/3 passed (real recovery 47.42s,
fast readiness 2.08s); DNS before-context readiness timed out, with no DNS cases
completed. This proves C7 mailer recovery within that run, not whole-suite success.

DNS principal `vpsadmin-dns1.lab`, requested vhost `vpsadmin_test`: broker's
client-visible 403 message says login refused with PLAIN, classified as initial
SASL authentication rejection, not a channel/topology recovery failure. Recorded
attempts end at 21:53:21.327/30.446/37.663/44.774/52.058 UTC. Sanitized broker
setup result rows in services-shell.log show Adding that user at 21:53:53,
permissions at 21:53:56, setup finished 21:54:07. DNS hits start-limit at guest
monotonic 113.384, approximately 21:53:57 UTC, then cannot try after completed
provisioning. Subsecond wall time for the systemd event is not established.
The raw setup journal echoes credential arguments; retain those logs but use
only sanitized result/timestamp/principal excerpts in evidence.

This is a fixture ordering race: common setup started both VMs before waiting
for account provisioning. Mailer's container has existing After/Requires for
Rabbit/database setup; the independent DNS guest has no cross-VM ordering gate.
Both sides reference the same shared node-credential definition; no value needs
to be inspected or changed. `vpsadmin-rabbitmq-setup.service` is Type=oneshot,
RemainAfterExit=yes, so its existing active-service wait means the provisioning
script completed, not merely that port 5672 accepts TCP. Existing API/setup/
supervisor readiness completed while DNS was already failed, providing direct
no-dependency-cycle evidence. Previous E7 DNS success is compatible with timing
variation; it does not refute this race. No production credential, authentication,
client retry, start-limit, watchdog or policy correction is justified.

Actual C7 config is exact prepared `/nix/store/g65znscqz64sjxf8jfbzq2k33vcjk99y-os-test-admin-nodectld-minimal-watchdog.json`,
deriver `/nix/store/g5751gp655il8jrgg500i0bwqp0vdwsd-os-test-admin-nodectld-minimal-watchdog.json.drv`;
raw SHA256 `89aabf4dfbd28840820e81be8c3572de34b7d338a87d801fcf6556cef9ce7d91`.
Both script hashes and both machine systems match the prepared C7 manifest.
Services QEMU 3885944/start ticks 250470939 exited 0 and destroyed 23:01:11 +0100;
DNS QEMU 3886713/250471589 exited 0 at 23:00:55 and destroyed 23:01:11. Neither
original process remains; no exact-run lock holder exists. `test-result.txt`
remains unexpected_failure. No I2 guest-controller command, signal or manual
cleanup. Exact retained outer/state prefix is `/tmp/node21-i2-vm-c7e731c0f-recovery`.

Lead released only shared before-suite startup ordering: backend services and
existing successful API/Rabbit-account setup/supervisor/SQL prerequisites first,
then DNS/Bind/existing daemon readiness. Six-line fixture delta (4 additions,
2 deletions); all 22 case assertions and production configuration unchanged.
Tiny actual-DSL order check passed for both scripts, including failure preventing
DNS start, plus Ruby syntax/Nixfmt/parse/whitespace. No product specs or selector
checks repeated. I1 d104 remains unchanged; I2-only amended local head is
`2eb7974d0d463a906a965ff80986ff7031d29cc1`, clean, tested fixture bytes preserved,
normal hooks all pass without warnings/bypass. Fresh rendered-Nix preflight completed through a new Luna/low utility; final
publication and runtime brief are recorded below.


## Final 2eb startup-order correction and publication

Final complete range is `07b9fca3a5d6e54d38aae96b5db6a520840c8e80` ..
`2eb7974d0d463a906a965ff80986ff7031d29cc1`, exactly two coherent commits:
unchanged I1 `d104dc6b2e5e6c6608c51c108c057ee5b67891ad` and amended I2
`2eb7974d0d463a906a965ff80986ff7031d29cc1`. Tree is
`75f65bf8e4c8f5497e1f3cb83a2138369b080c45`. Complete inventory remains the
26 paths listed above. No migrations, dependency pin changes or third fixup.
C7-to-final delta is solely the existing watchdog Nix fixture (4 additions,
2 deletions); every other tracked blob equals C7. I1 is unchanged. The common
setup now completes backend provisioning before starting DNS. No product unit,
credential, retry, start-limit, watchdog policy or case assertion changed.
Lead accepted exact narrow-fix review reuse; previous full/affected reviews and
failed VM receipts remain retained. This does not prove the original incident's
thread interleaving.

Final evidence:

- Full diff: `/tmp/node21-i2-2eb-final.diff`, SHA256
  `e6c331b4953915602e32970cf4bfebf30f022c10ab42ce1e00e47159a36f4d7c`.
- C7 tree delta: `/tmp/node21-i2-2eb-tree-delta.diff`, SHA256
  `fae550e57cbce5955c1044de2836f3dcd6a26319084e59edcc35759940a2c66e`.
- Range-diff: `/tmp/node21-i2-2eb-range-diff.txt`, SHA256
  `29f988d9f49a5f4a1fc7e3543dcf5b959beab4f1eef48360a1c8ec70ff3e5458`.
- Actual extracted setup order/failure gate: `/tmp/node21-i2-dns-order-check.rb`;
  final Nix-rendered counterpart `/tmp/node21-i2-2eb-order-check.rb`. Both
  native scripts passed backend/API/Rabbit provisioning/supervisor/SQL before
  DNS and incomplete provisioning prevents DNS start with diagnostics.
- Ruby compilation, Nixfmt/parse and whitespace passed;
  `/tmp/node21-i2-dns-order-format.log`. Recovery6 + watchdog16 remain 22
  distinct cases. Existing selector evidence reused: exact script metadata,
  tags and descriptions equal C7; no product specs or selector runs repeated.
- One fresh Luna/low utility evaluated final config, session87534 exit0,
  approximately71s, all owned work joined; `/tmp/node21-i2-2eb-eval.log` and
  `/tmp/node21-i2-2eb-config.json`. No VM/build/boot launched by I2.
- Normal amendment hooks all passed, no bypass:
  `/tmp/node21-i2-dns-order-commit.log`; final fixture bytes preserved across
  hooks (`/tmp/node21-i2-dns-order-source.sha256`).
- Canonical SSH push with explicit C7 lease completed session44718 exit0,
  normal hooks/no bypass; `/tmp/node21-i2-2eb-push.log`. Remote proof before/
  after: `/tmp/node21-i2-2eb-publication-{before,after}.txt`. Feature equals
  exact2eb; default HEAD/master unchanged exact07b9. Local project/index clean.
  Comparison captured exact07b9..2eb. Git window relinquished; source frozen.

One bounded new-SHA push workflow inventory (attempt1 each), raw
`/tmp/node21-i2-2eb-push-workflows.json`:

| Workflow | Workflow ID | Run ID | Initial observed state |
| --- | --- | --- | --- |
| CI | 228803702 | 46196000137 | queued |
| RuboCop | 229534945 | 46196000044 | completed/success |
| libnodectld Specs | 247475646 | 46196000087 | completed/success |

No I2 CI observation/cancellation or second inventory. Lead owns ongoing CI,
superseded-C7 cancellation and fresh native runtime release.

### Prepared final runtime inputs and commands

Compact manifest `/tmp/node21-i2-2eb-inputs.json`; full graph
`/tmp/node21-i2-2eb-derivation-inputs.txt` (6988 paths), SHA256
`24949122c66b427a897df6f99a3573b502c0b9ccb7e1c3eb39002ae4ccdcb485`.
Config `/nix/store/wlw7dj3ysn67nw4k01dll1qhmp63nsvd-os-test-admin-nodectld-minimal-watchdog.json`;
deriver `/nix/store/5w47kz46kz2q5vxr3iac2vajic1kaqf2-os-test-admin-nodectld-minimal-watchdog.json.drv`;
source `/nix/store/9a7d7a5127c31834v5zpd9gzjpv5z2m4-source`.
DNS system `/nix/store/wi9nkxgbj8n8bdj61sgk5k1r3a6kdg7f-nixos-system-vpsadmin-dns1-26.05pre-git`;
services system `/nix/store/p4zrsi2dgdryf7817bipj5rslk2b0x09-nixos-system-vpsadmin-services-26.05pre-git`.
These are new exact outputs; old C7 runtime proof stays scoped to C7.
Only machine fields `toplevel` and `rootDisk.image` differ from C7; no claim
of identical compiled systems is made.

Final script SHA256: recovery
`842a164416dd994bfd07ff689f5c46ff3f055ee5fb0ccfc6fde414cc828b3681`,
watchdog `dbb48194f693492815d75af3bfc5f7226ef5d31571e279ea5e79ba1d420d1f1e`.
Fixture SHA256 `ff76b904e63164a8b21714b1570c5ce4aa7330e5ec0bdf803aae2c966d375342`;
unchanged flake.lock SHA256
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.

Prepared source argv `bash -c` from the project cwd above, not launched by I2:

```sh
set -euo pipefail
test ! -e /tmp/node21-i2-vm-2eb7974d0-recovery
test ! -e /tmp/node21-i2-vm-2eb7974d0-recovery.log
./test-runner.sh test --state-dir /tmp/node21-i2-vm-2eb7974d0-recovery --status-interval 60 --verbose 'admin/nodectld-minimal-watchdog#recovery' 2>&1 | tee /tmp/node21-i2-vm-2eb7974d0-recovery.log
```

After recovery6 passes, remaining watchdog16 once on the same exact head:

```sh
set -euo pipefail
test ! -e /tmp/node21-i2-vm-2eb7974d0-watchdog
test ! -e /tmp/node21-i2-vm-2eb7974d0-watchdog.log
./test-runner.sh test --state-dir /tmp/node21-i2-vm-2eb7974d0-watchdog --status-interval 60 --verbose 'admin/nodectld-minimal-watchdog#watchdog' 2>&1 | tee /tmp/node21-i2-vm-2eb7974d0-watchdog.log
```

All four state/log paths were absent at preparation. Same emitted state subdir
`os-test-admin__nodectld-minimal-watchdog-7cec6e1c`; emitted runtime inputs remain
authority. Estimates5–10min recovery and10–20min watchdog cached, no total
 timeout/backoff. Escalate first failed prerequisite/example promptly; existing
exact-owned cancellation/kernel/cleanup brief applies. Lead owns launch; no
new VM or watchdog run was started during this delivery. Runtime acceptance
remains pending. No merge/default push/deployment/session lifecycle action.


## Final 2eb recovery6 PASS and remaining-watchdog readiness

Lead terminal receipt: operation `8b231ede-8dc8-4ab2-ac15-5f7d7224b378`,
native execsession88137, exit0, elapsed748.94s, all utility cells joined.
All six recovery examples passed; script511.37s. Both roles therefore passed
normal work, real TCP interruption with same-process/new-generation/RPC/application
assertions, and accelerated-profile readiness. This is recovery-script evidence;
remaining watchdog16 acceptance is still pending.

Bounded read-only receipt `/tmp/node21-i2-2eb-recovery-acceptance.json`:

- Actual state `config.json` is byte-identical to prepared config
  `/nix/store/wlw7dj3ysn67nw4k01dll1qhmp63nsvd-os-test-admin-nodectld-minimal-watchdog.json`;
  SHA256 `7be09f1d96a26b9bbe56cfa6096061e83bb22d5442bd56a1904650422bb75ff9`.
  Actual deriver is exact
  `/nix/store/5w47kz46kz2q5vxr3iac2vajic1kaqf2-os-test-admin-nodectld-minimal-watchdog.json.drv`.
  Both script hashes and both machine toplevels equal the prepared manifest.
- Evaluation source `/nix/store/9a7d7a5127c31834v5zpd9gzjpv5z2m4-source`
  fixture digest equals the prepared manifest. Runtime log's package source
  `/nix/store/zf6z206d85xaan5bxl1hlsiv8zdkrmc3-vpsadmin-source-unknown`
  has actual deriver
  `/nix/store/sc6i2qrrki0ccqbia116i2xq35gbjqw1-vpsadmin-source-unknown.drv`,
  present in the prepared derivation graph. Graph SHA256 remains
  `24949122c66b427a897df6f99a3573b502c0b9ccb7e1c3eb39002ae4ccdcb485`.
  Evaluation source and package output are distinct identities; the derivation
  graph records the package deriver rather than its output source path.
- Exact `test-result.txt` is `expected_success`. DNS QEMU53807/start ticks250728612
  exited0 at23:38:22+0100; services28666/250699743 exited0 at23:38:38.
  Both normal destroy actions are23:38:38, with `SIGNAL: NONE`. Both original
  process identities are absent; no current process references the exact run
  prefix and no holder exists for the exact `.lock` inode in `/proc/locks`.

Raw outer log `/tmp/node21-i2-vm-2eb7974d0-recovery.log`; emitted state
`/tmp/node21-i2-vm-2eb7974d0-recovery/os-test-admin__nodectld-minimal-watchdog-7cec6e1c`.
Original logs and failed earlier receipts are unchanged. No duplicate observation,
new VM/check, guest/controller command, signal or deletion was performed.
READY receipt sent to lead; the already-prepared watchdog16 command is the next
lead-owned runtime dependency. Source/Git stays frozen at2eb.


## Final 2eb watchdog16 PASS; all22 runtime cases complete

Lead terminal receipt: operation `d85d09cb-d43a-45d9-9d12-5c489b53348b`,
source execsession39821, exit0, all utility cells joined. All16 watchdog examples
passed; script949.08s, runner1032.37s, tool elapsed1063.41s. Combined with the
preceding same-head recovery6 PASS, all22 distinct current2eb cases passed.

Bounded read-only receipt `/tmp/node21-i2-2eb-watchdog-acceptance.json`:

- Emitted config is byte-identical to prepared
  `/nix/store/wlw7dj3ysn67nw4k01dll1qhmp63nsvd-os-test-admin-nodectld-minimal-watchdog.json`,
  SHA256 `7be09f1d96a26b9bbe56cfa6096061e83bb22d5442bd56a1904650422bb75ff9`.
  Actual deriver is exact
  `/nix/store/5w47kz46kz2q5vxr3iac2vajic1kaqf2-os-test-admin-nodectld-minimal-watchdog.json.drv`.
  Both scripts and both emitted system/toplevel identities equal the prepared
  manifest `/tmp/node21-i2-2eb-inputs.json`.
- Evaluation source `/nix/store/9a7d7a5127c31834v5zpd9gzjpv5z2m4-source`
  fixture hash equals the manifest. Exact prepared graph remains SHA256
  `24949122c66b427a897df6f99a3573b502c0b9ccb7e1c3eb39002ae4ccdcb485`.
  Package-source output `zf6z206d85xaan5bxl1hlsiv8zdkrmc3-vpsadmin-source-unknown`
  is no longer retained at this read; its output/deriver mapping was proven in
  the recovery receipt. That package-source deriver is in the identical graph;
  watchdog used the same exact config and guest systems. No new source identity
  or current availability of that disposable output is claimed.
- `test-result.txt` is `expected_success`. DNS QEMU152560/start ticks250809222
  exited0 at2026-11-29 00:00:25+0100; services109997/250788167 exited0 at00:00:52.
  Both destroy actions are00:00:52, `SIGNAL: NONE`. Both original process
  identities are absent; no exact-run process cmdline reference and no holder
  of the exact `.lock` inode remain.

Raw outer `/tmp/node21-i2-vm-2eb7974d0-watchdog.log`; state
`/tmp/node21-i2-vm-2eb7974d0-watchdog/os-test-admin__nodectld-minimal-watchdog-7cec6e1c`.
READY receipt sent before this prose. No duplicate watch, product test/preflight,
GH query, source/Git change, guest/controller command, signal or deletion.

Final complete history remains two coherent commits, unchanged I1d104 plus
I2`2eb7974d0d463a906a965ff80986ff7031d29cc1` over07b9; no migrations, new pins,
obsolete fixup or further source change. Completed independent reviews and lead's
narrow-fix dispositions remain the review provenance. Production900s policy and
ack/retry/uncertain-write semantics are unchanged.

Residual limits remain: this is layered focused-contract plus real single-broker
recovery/application and independent SQL-gate evidence, not proof of the original
multi-broker incident interleaving. A completed recovery PASS can omit an inactive
failed topology entity; documented idle observability remains bounded, while
outstanding required work prevents reset. Earlier failed receipts remain FAILED.
Lead owns final CI state/tracking/handoff. No merge, deployment or session lifecycle
authorization follows from runtime PASS. I2 retains same-package follow-up capacity
for concrete CI/runtime defects; no further check is started without evidence.


## Current 2eb CI attempt1 FAILED: grouped-script prerequisite is not idempotent

Exact workflow228803702/run46196000137/attempt1, checkout
`2eb7974d0d463a906a965ff80986ff7031d29cc1`. Only actual job is
`Run selected ci-tagged tests`, job141137215705 on
`gh-runner3.int.vpsadminos.org`: step8 `Run tests` failed, step10 `Evaluate test
results` reports the same single unexpected fixture failure; skipped step5 is
only the selector summary. No separate failed/dependency jobs were found.

Retained fixture runner lines37153/37187/37188 show `#watchdog` ran first,
all16 examples passed, script725.51s, followed by `#recovery` on the same guests.
Lines37737–37748 show recovery aborted in14.98s during common `before(:suite)`,
before any recovery example: `OsVm::CommandFailed`, API response
`Action failed: already unlocked`. Backtrace reaches
`VpsadminServicesMachine#unlock_transaction_signing_key` at helper589, called
from the common fixture startup. The helper uses `vpsadminctl.succeeds`;
`TransactionSigner#unlock` deliberately raises that exact error when its key is
already present. Each script unlocks during its common setup, but the API
process remains from the preceding script. Separate fresh local script runs do
not exercise this repeated-setup composition. Existing before-context profile
restoration is later than this failed prerequisite.

This is an observed fixture composition defect, with no product recovery or
authentication defect indicated by the failed assertion. No speculative source
change was made. Proposed bounded correction: fixture-local use of existing
`vpsadminctl.execute`, accepting ordinary success or only the exact proven
already-unlocked response, while rejecting other failures. Shared helpers/API,
backend lifecycle, credentials, retries, policies and all22assertions stay intact.
Proposed smallest quick discriminator is actual setup twice against one shared
fake API state, plus exact unrelated-error rejection and changed-fixture syntax/
format/registration checks. Checks and source edits await lead release; local
product/runtime evidence is reused within its actual scope.

Evidence, raw local only:

- Jobs `/tmp/node21-i2-2eb-ci-attempt1-jobs.json`.
- Failed-job raw ANSI log `/tmp/node21-i2-2eb-ci-job141137215705.log`.
  The GH CLI initially refused terminal escapes; explicit
  `--allow-escape-sequences` saved raw output locally without an environment or
  product change.
- Sole relevant retained test-log artifact15295714572:
  `/tmp/node21-i2-2eb-ci-artifact15295714572.zip`; only failed fixture entries
  were extracted into `/tmp/node21-i2-2eb-ci-failed-fixture`.
- CI emitted config
  `/nix/store/44k6c6xal91dbch2yzxik3jlf4051wx9-os-test-admin-nodectld-minimal-watchdog.json`,
  deriver `/nix/store/ymj7492q81n0v3hm56bi0hc0m3npd9yx-os-test-admin-nodectld-minimal-watchdog.json.drv`.
  DNS system `/nix/store/bjkjdm9idsxy5ddcvsw7c3jagxv40scp-nixos-system-vpsadmin-dns1-26.05pre-git`;
  services `/nix/store/nri5s50wg9nbdvmfr4240gfpfrkddyz5-nixos-system-vpsadmin-services-26.05pre-git`.
  QEMU `m6gx5r0vygwn0jv6fkaljjhhzaf7pc6i`10.2.4 and kernel
  `hmjinny6jrqzx3n3m9wi130ilcq3ciiy`6.12.118 match the local run.
  The artifact omits config.json and the complete CI source/input graph; those
  are not reconstructed or claimed identical to local. The explicit rejected
  repeated API prerequisite explains the failed script without attributing it
  to compiled-system identity differences.

Only bounded completed-attempt reads/downloads were performed. No polling,
observer duplication, trigger/rerun/cancel, environment/source/Git change,
VM/kernel build or guest action. CI remains FAILED and blocks readiness until
corrected and resolved. Local22PASS and earlierFAILED receipts remain unchanged.


## Grouped-script signing-key correction; publication stopped on fresh default

Current local head `010dfb18c2fd549e3ae626536a798c9f82dd088f`, tree
`fe219cbb29c5250f7f1e21244f4be21a4b997278`, parent/I1 remains
`d104dc6b2e5e6c6608c51c108c057ee5b67891ad`. Exactly two logical commits,
26 unique paths, no migrations/new pins/third fixup. Sole2eb-to-local delta is
`tests/suite/admin/nodectld-minimal-watchdog.nix`, +9/-1: existing
`vpsadminctl.execute` accepts status0 or status1 with the precise first output
line `Action failed: already unlocked`; all other failures remain fatal with
existing diagnostics. All22scenario assertions, metadata, backend-before-DNS
prerequisites and original readiness/profile normalization order are preserved.
Every production/runtime/dependency/maintained-doc blob equals2eb.

The initially attempted extra normalization reordering was dropped after the
lead's fresh-profile-absence acceptance sample. It was never published or VM
run. Actual retained CI stop cases explicitly restore both units and subsequent
CI diagnostics prove active units, so double unlock remains the sole observed
CI cause. Artificial stopped-fast initialization is not claimed supported.
Intermediateca957 preflight session95463 completed exit0/alljoined before edits;
that superseded branch approach is absent from the final history.

Required checks pass: actual extracted then final Nix-rendered hooks in BOTH
script orders, shared already-unlocked state, fresh profile-file absence reaching
the original ready wait without fresh restart, actual final stop/start restoration,
precise unrelated/status/prefix-error rejection, 22 distinct6+16 registrations;
full rendered Ruby compilation, Nixfmt/parse/whitespace. Small discriminator
`/tmp/node21-i2-composition-final-check.rb` with rendered fragments
`/tmp/node21-i2-composition-rendered-{recovery,watchdog}.rb`. Final normal hooks
all passed without warnings/bypass, session48845 exit0;
`/tmp/node21-i2-composition-final-amend.log`. Checked fixture bytes preserved.

Fresh native Luna/low final preflight session74144 exit0/allcellsjoined, only
source derivation build/no kernel. Config, exact source/scripts/systems and full
6988-path graph are in `/tmp/node21-i2-composition-final-inputs.json` and
`/tmp/node21-i2-composition-final-derivation-inputs.txt`; graph SHA256
`ee4829f3ee4614f1c21c19f53caeeedb7e82001c1582618ffcc34448186bf951`.
Config `/nix/store/7c7k26j6m3lpxk8dc7lr4wqp05n17s6k-os-test-admin-nodectld-minimal-watchdog.json`;
deriver `/nix/store/68xbixb94nz76www0qx4khdyngm7pczm-os-test-admin-nodectld-minimal-watchdog.json.drv`;
source `/nix/store/qy87xwk4mrbja5fai7may6ni16pdyq7q-source`.
Metadata except script text equals2eb; existing native CI selector proof reused.
No product specs or local VM rerun.

Final diff `/tmp/node21-i2-composition-final-diff.diff`, SHA256
`a828600bab57f47927c0963d9a94d9735e3715769fdd42b7380fd26266fcb0ce`;
2eb delta `/tmp/node21-i2-composition-final-delta.diff`, SHA256
`8eaf034ad10f7b5061999588b20b0ae5f7daa283887f917c1d26262462a9a0a2`;
range-diff `/tmp/node21-i2-composition-final-range-diff.txt`, SHA256
`468afebf7dc41d9a7e995435267892a9a89d23b2864130869ff20db39234316b`.

Fresh origin/default guard STOPPED before push: remote master/HEAD is now
`e1ec33c7090c4d1cb94c0955f945c41a62604e87`, adding32ad6647b
(node transfer queue readiness) thene1ec33c7 (local API startup readiness).
Remote feature remains exact2eb. Proof
`/tmp/node21-i2-composition-final-publication-blocker.json`. Only fetch updated
remote-tracking refs; no push/rebase/source/index change followed the failed
guard. No new-head CI inventory exists because the head was not published.
Lead freshness disposition is the next dependency. CI readiness remains blocked;
no merge/default push/deploy/lifecycle or new package is implied.


## Upstream refresh complete; awaiting lead review/publication disposition

Retained old exact range07b9fca3a5d6e54d38aae96b5db6a520840c8e80..
010dfb18c2fd549e3ae626536a798c9f82dd088f maps to current
`e1ec33c7090c4d1cb94c0955f945c41a62604e87` ..
`cd5f2c65c3b548f5f920495ef2c3dc5805c27558`. Current two coherent commits:
I1`b52fb3798cecf0ad999111f667346ab9487c407a` and
I2`cd5f2c65c3b548f5f920495ef2c3dc5805c27558`. Final tree
`23aa0cd597227ecaf797a02bec19a1f3aa6f0f6b`; project/index clean.

Bounded upstream assessment:32ad6647 changes only the vpsAdminOS node fixture's
zfs_send/zfs_recv startup defaults, outside this fixture's two NixOS machines.
e1ec33c7 changes only services-VM test configuration, adding API wait-online's
After=local API service. That startup ordering is relevant to the services VM
and changes compiled inputs. The Ruby API readiness helper, all26feature-path
blobs and fixture logic are unchanged. No broad baseline investigation or
production behavioral choice was needed; rebase completed without conflict.

Equivalence proof `/tmp/node21-i2-refresh-history.json`:

- Complete old/new feature diffs are byte-identical, SHA256
  `a828600bab57f47927c0963d9a94d9735e3715769fdd42b7380fd26266fcb0ce`.
  New full diff `/tmp/node21-i2-refresh-diff.diff`.
- Both stable patch IDs match: I1`1393d9acf662a56f0d726d1d213c5a10a811f951`,
  I2`222bc668899f09a13ae60c56beca818414af61c5`. Range-diff has two `=` entries;
  `/tmp/node21-i2-refresh-range-diff.txt`, SHA256
  `e3a827b39e750bf3d80b651655d5d07542b61260d6060361dbafcc4190ae9cb4`.
- Full path/mode/blob reconstruction passes: old010 tree with exactly the two
  upstream config blobs substituted equals the complete final tree.
- Two coherent commits/26unique feature paths; no migrations in either feature
  or upstream refresh. The one consolidated Bunny3.6/OpenSSL4.0.2 dependency
  stream is unchanged, with no new pins/generator changes/obsolete fixup.

Trusted pre-rebase configuration signed normally in the declared root shell;
source30787 exit0. Final formatting/Nixparse/whitespace and normal amendment
hooks all pass without warnings or bypass, source54240 exit0;
`/tmp/node21-i2-refresh-{rebase,final-hooks}.log`.
Fresh Luna/low final preflight source51368 exit0/about52s/allcellsjoined; only
source derivation evaluation, no kernel/VM. Actual refreshed rendered hook
checks pass BOTH script orders, shared already-unlocked API, fresh profile-file
absence without added restart, actual final stop/start restoration, and precise
unrelated/status/prefix-error rejection. Full Ruby compilation and22distinct6+16
registrations pass; `/tmp/node21-i2-refresh-rendered-check.log`. Metadata other
than scripts remains unchanged, so existing native selector proof is reused.
No product specs or local VM confidence run was repeated.

New exact inputs `/tmp/node21-i2-refresh-inputs.json`:
config `/nix/store/bsbgvwggs5ijn1yjrv4nyl9xjqck1rfy-os-test-admin-nodectld-minimal-watchdog.json`;
deriver `/nix/store/65w7c88lh5bi3j821171lg55rwdsbl0i-os-test-admin-nodectld-minimal-watchdog.json.drv`;
source `/nix/store/dyzhl4pbmh0zy6dsjv7q3xx975q5wx5i-source`.
Full6988-path graph `/tmp/node21-i2-refresh-derivation-inputs.txt`, SHA256
`11b40a4f6cbb10315851fcdc2a9b92ea562b15fc9c08c2cc27db0423181f782f`.
DNS system `/nix/store/al5324sbpi37ax6824xdf974ymbnhvr9-nixos-system-vpsadmin-dns1-26.05pre-git`;
services `/nix/store/hr61hma0ksqbzjjkj6wjsl23wv5p96w6-nixos-system-vpsadmin-services-26.05pre-git`.
Script hashes equal010 rendering; new source/systems/graph are distinct and no
old/new compiled-input identity is claimed. Prior2eb runtime evidence retains
its original scope. Next exact-head grouped CI must prove composition.

No push, new GH inventory/observer, reviewer invocation, VM, default mutation,
merge/deploy/lifecycle action. Remote feature's last proof remains2eb; publication
requires lead disposition and fresh remote/default/lease proof. Source/index are
frozen atcd5f2c65; I2 retains same-package follow-up ownership.


## Reviewed refreshed head published; current-head grouped CI pending

Lead accepted completed affected FINAL review with zero findings at exact
e1ec33c7090c4d1cb94c0955f945c41a62604e87..cd5f2c65c3b548f5f920495ef2c3dc5805c27558;
full report [final-review-refresh.md](final-review-refresh.md). Source/history/
quick/input evidence above is unchanged.

Fresh publication guards verified exact local cd5, correct source branch, clean
project/index, canonical SSH remote and executable pre-push hook; remote default
symref HEAD/master exacte1ec and owned feature exact2eb. Normal declared-shell
SSH push with explicit2eb lease completed source91197 exit0, no bypass. Afterward
remote feature equals exactcd5, master/HEAD remain exacte1ec and local project/
index remain clean. Proof `/tmp/node21-i2-cd5-publication-{before,after}.txt`;
log `/tmp/node21-i2-cd5-push.log`. Comparison recaptured exacte1ec..cd5,
`/tmp/node21-i2-cd5-comparison.json`. No default mutation. Git publication window
relinquished; source frozen.

ONE bounded exactcd5/eventpush inventory, attempt1 each:

| Workflow | Workflow ID | Run ID | Initial observed state |
| --- | --- | --- | --- |
| CI | 228803702 | 46230309922 | queued |
| API Specs (topic parallel) | 234996228 | 46230309914 | queued |
| libnodectld Specs | 247475646 | 46230309848 | in_progress |
| RuboCop | 229534945 | 46230309853 | in_progress |
| i18n health | 307073542 | 46230309866 | in_progress |

Raw `/tmp/node21-i2-cd5-push-workflows.json`. These are an initial snapshot,
not ongoing CI evidence. No I2 observation/poll/cancel/rerun/manual trigger or
second inventory. Lead owns current exact-head runtime CI observers and final
acceptance. Current-head GROUPEDCI must still prove both native scripts sharing
guests. Original2eb local22PASS/CIwatchdog16PASS and failed grouped recovery setup
remain correctly scoped; new source/config/full graph are those of the refreshed
manifest above. No new local VM or product-spec confidence rerun. No amendment,
merge/deploy/lifecycle or new package; I2 retains concrete same-package CI fixes.


## Current cd5 grouped watchdog ALL22PASS; CI fails WebUI, cause unresolved

Workflow228803702/run46230309922/attempt1, exact checkout
`cd5f2c65c3b548f5f920495ef2c3dc5805c27558`. One actual job:
`Run selected ci-tagged tests`, job141244418354, `gh-runner1.int.vpsadminos.org`.
Step8 `Run tests` failed and step10 reports that same single unexpected grouped
fixture; skipped step5 is only selector summary. API/i18n/libnodectld/RuboCop
same-head PASS is lead-supplied evidence, not re-queried by I2.

Current grouped watchdog evidence is now accepted: retained runner37145–37196
shows recovery6 PASS304.89s then watchdog16 PASS600.20s on the SAME guests,
overall1097.92s, `expected_success`. Both roles' actual recovery cases passed
47.63s/44.0s, and all remaining assertions passed. Second-script common setup
therefore passed the precise already-unlocked guard and existing profile/readiness
initialization; the prior composition failure is resolved in this attempt.
CI emitted config `/nix/store/dd4zgbzijav6l6xds3smm54ial210ygz-os-test-admin-nodectld-minimal-watchdog.json`,
deriver `/nix/store/ffsbil5d822gz71ldlwl0kgyh3v1mcgd-os-test-admin-nodectld-minimal-watchdog.json.drv`.
The retained artifact omits config.json and the full CI input graph; no equality
to local compiled outputs is asserted.

Only unexpected grouped test is `webui`, total12686.14s:

| Script | Exact failure | Scope and missing evidence |
| --- | --- | --- |
| vps-admin-ops | Outer command timeout after1793.49s; script1990.71s | Progress reached browser test6/6, admin lazy/hard delete, but no completed Playwright error/trace identifies the stuck operation. |
| vps-user-ops | `locator.click`15s timeout after click, waiting scheduled navigation; `deleteStoppedVps` helper532 →spec75 | Element existed, visible/enabled; exact request latency/cause unknown. |
| vps-user-core | Same15s post-click navigation timeout; list restart helper650 →spec110 | Element existed, visible/enabled; exact request latency/cause unknown. |

Earliest script failure is15:34:05+0100 in retained runner26988–27029; later
user failures are16:07:40 and16:22:26. Other scripts and grouped tests succeeded.
WebUI/API/Playwright/runner-helper blobs are unchanged frome1ecbase, but daemon
changes mean this alone cannot prove unrelatedness.

Bounded backend discriminator found concrete competing symptoms, without a
causal request link: first-failure node2 nodectld log441–457 records five startup
`JSON::GeneratorError: NaN not allowed in JSON` exceptions from unchanged
`NodeStatus#update` status.to_json73 →Daemon#init93, before publication. Node2
subsequently ran a new child. NodeStatus/probe source blobs equal base. Node1
lost SQL connections at15:16:00/15:16:55/15:23:27/15:28:03 and server-gone at15:33:51;
node2 SQL loss15:18:29. No Bunny/ECONNRESET/watchdog failure is shown in the
first failure's retained nodectld tails. Main API journal's earlier12:44:14
RecordNotFound does not establish a link to later delete/restart requests;
PHP warnings similarly lack a demonstrated causal fatal/worker-saturation event.
No production/client/timeout fix is justified by these observations alone.

Specific artifact gap: zero browser trace.zip, screenshot or error-context files
were uploaded, although stdout names in-guest locations. No request/response
latency record correlates browser actions to API/DB/daemon work. First admin
command timeout also prevents its normal post-Playwright failure capture. Thus
classification is real WebUI/navigation timing failure, relationship to feature
UNDETERMINED; no blanket pre-existing/unrelated claim or overall-CI waiver.

Smallest proposed next action, not performed: WebUI-owner follow-up preserving
existing per-script trace/error context on outer-command timeout and matching
request timing. If runtime is needed, target only the three failed existing
native WebUI scripts at an exact head/input, with no full120/watchdog repeat.
Do not speculatively patch API/NodeStatus/CPU/Bunny or relax timeouts. Lead owns
remaining scope/owner/readiness decision.

Raw local evidence: `/tmp/node21-i2-cd5-ci-attempt1-jobs.json`, failed-job log
`/tmp/node21-i2-cd5-ci-job141244418354.log`, sole relevant artifact15317202478
`/tmp/node21-i2-cd5-ci-artifact15317202478.zip`; only failed WebUI and direct
watchdog-resolution entries extracted under `/tmp/node21-i2-cd5-ci-webui` and
`/tmp/node21-i2-cd5-ci-watchdog`. Raw credential-bearing logs remain local;
reports use sanitized exception/timestamp/path evidence. WebUI machine systems:
services `/nix/store/v0nwjvhxs4r232lkrf6w4lpknbb3lajy-nixos-system-vpsadmin-services-26.05pre-git`,
node1 `/nix/store/pzkb4g58rmrcn1s5vb06anxmwxa08fbm-vpsadminos-system-vpsadmin-node1-26.05.git.e9d55ba`,
node2 `/nix/store/sv2y6fclidc0wyik0mwikds1mx6vj4cn-vpsadminos-system-vpsadmin-node2-26.05.git.e9d55ba`.
Complete CI source/config/kernel graph remains unavailable; identity differences
are not asserted causal.

No new checks, source/index/environment mutation, duplicate watch, poll,
trigger/rerun/cancel, VM/kernel build or guest/controller action. Source remains
frozen atcd5. EarlierFAILED receipts remain FAILED and scoped; current grouped
watchdog success is preserved without overstating overall CI readiness.


Current execution is parked at the missing capture brief, owned by architect0.
Lead accepted the bounded causal-evidence limit and assigned existing artifact/
timeout capture-route inspection; I2 supplied exact existing paths directly and
retains eventual implementation/check/fix ownership. No additional log expansion,
source/check/rerun or capacity claim. Lead releases any settled next route; source
and Git remain frozen atcd5.


## Separate opt-in WebUI diagnostic capture ready for affected final review

New standalone diagnostic commit `03351110d64eeb4d43bc802ad5cf9ef69e19072f`
directly atop reviewedcd5; base remains exacte1ec. Only
`tests/suite/webui.nix` and `tests/runner/extensions/after_test_script_run.rb`
change (+76/-5). Product/runtime/dependency/other test blobs equalcd5. Current
series has three coherent purposes: Bunnyb52, watchdogcd5, diagnostic capture033.
No migrations, new pins, generated churn or obsolete fixup. Full history/input
proof `/tmp/node21-webui-capture-history.json`; diagnostic delta
`/tmp/node21-webui-capture-delta.diff`, SHA256
`d02c08007ca4f59e71b3cbc563ecf24b20ca8dfb81fc88cb37ae57236e0e5fae`;
full e1ec-to033 diff `/tmp/node21-webui-capture-full.diff`, SHA256
`9207f4c676643d30366daed54505667a67e74fece07e661b7aeca32db89a0a01`.
Tree `64c92c826b9db65399ef6d47fe9b258661f2f72e`; 28unique paths in full range.

The settled design's only switch is `VPSADMIN_WEBUI_DIAGNOSTICS=1`. Without it,
normal invocation/output remains unchanged. With it, each script uses the
existing mounted shared directory for results, live browser output and UTC
manifest, with a harmless mount-sentinel host/guest roundtrip before browser work.
Native `--trace on` and global timeout1740/3540/2640s leave60s below UNCHANGED
outer1800/3600/2700s budgets; actions/retries stay unchanged. No new recorder,
unrestricted DEBUG, product/API/shared-runner or CI-workflow changes. Raw artifacts
remain local/untracked, never copied into tracked evidence or public output.

Existing after-script hook exports this script's hidden/raw files into durable
`<state_dir>/webui-diagnostics/<script>/` BEFORE teardown, including success cases.
Copy is bounded30s; inventory includes file hashes/sizes. Export failure warns
without replacing original result. `copy_complete` is separate from process
outcome/native status and trace state. ZIP presence is explicitly unverified;
raw-only native/global or hard termination is INCOMPLETE, never green/finalized.
The native timeout does not guarantee a ZIP, error context or browser DOM view.

Real browser preflight50608 exit0/about19s used actual extracted helper and actual
hook, once: assertionfailure1, nativeglobaltimeout1, outerTERM124, success0 and
export-error result preservation. Assertionfailure had readable finalizedZIP,
error context and screenshot; successZIP readable. Native/global and TERM had
parseable raw trace/network/resources but no finalized ZIP at copy time. Each
retained one finite UTC/monotonic network record and four linked action ends plus
one unfinished action. Safe categories only GET/status200 were reported. Existing
payload validation checks finite timings and before/after callId linkage, not mere
trace-file existence. `/tmp/node21-webui-capture-synthetic/retention-verification.json`.

Original harness LIMIT retained: detached browser PIDs were not recorded; tool
exit did not establish historical descendant reaping. Native/global and TERM
source dirs later regained only an error-context file after synthetic teardown;
durable copied records were unchanged. A bounded read found no live commandline
reference to the exact synthetic root; this does not prove absence of every
historical descendant. No further scan/signal/cleanup was taken or claimed.

The one missing forced-KILL proof used a fresh explicitly owned tiny group and
EXISTING actual browser raw records, with no new browser run. Leader2869716/start
257014500 and child2869738/start257014505, argv hashes/group recorded before TERM;
identity rechecked, both ignored TERM, KILL after2.00118s. Leader and adopted child
were both joined SIGKILL; both identities and exact group absent. Same ACTUAL
collector copied six hash-verified files through fresh synthetic share teardown:
copy_complete=true, trace INCOMPLETE, original signal9/status137, finite request
and four linked/one unfinished actions. Every new owned child reconciled; old
harness limit not erased. `/tmp/node21-webui-capture-forced-kill/receipt.json`.

Final quick Nixfmt/parse/whitespace and touched Ruby lint pass, session22726 exit0;
`/tmp/node21-webui-capture-final-quick.log`. Normal precommit/commit-message hooks
all pass without warnings/bypass, session77452 exit0;
`/tmp/node21-webui-capture-commit.log`. Checked source bytes preserved across hooks,
project/index clean. Initial Nix string quoting and one style offense were fixed
before the real browser preflight; no unresolved source offense remains.

One fresh Luna/low final Nix/selector preflight73838 exit0/allcellsjoined; exact
three native paths and brace union select ONLY admin-ops/user-ops/user-core, and
all three rendered Ruby scripts compile. Actual opt-in/native budget/sentinel are
present. Logs `/tmp/node21-webui-capture-{rendered-check,ls-admin,ls-user-ops,ls-user-core,ls-union}.log`.
New exact inputs `/tmp/node21-webui-capture-inputs.json`: source
`/nix/store/00w1m52m6mzi9n9bqdyc7p9ni55a21jy-source`, config
`/nix/store/vdal9vy79l1vj9dmkhx6zqyidaxgfd1w-os-test-vpsadmin-webui.json`, deriver
`/nix/store/q90jfl20qh2a45mbhrxqvn4m498lgn1n-os-test-vpsadmin-webui.json.drv`.
Complete7576-path graph `/tmp/node21-webui-capture-derivation-inputs.txt`, SHA256
`aed3e4d6b3aeb3e165268edf8bcafbcef48b95f78f041b4bf492af86bf49d12a`.
Manifest contains all three script hashes, guest systems and unchanged flake hash.
New compiled outputs are not called identical to previous CI/local systems.

Prepared, NOT RUN, canonical project cwd/source argv `bash -c`:

```sh
set -euo pipefail
test ! -e /tmp/node21-webui-diagnostic-03351110d
test ! -e /tmp/node21-webui-diagnostic-03351110d.log
VPSADMIN_WEBUI_DIAGNOSTICS=1 ./test-runner.sh test --state-dir /tmp/node21-webui-diagnostic-03351110d --jobs 1 --no-destructive -f 'webui#{vps-admin-ops,vps-user-ops,vps-user-core}' 2>&1 | tee /tmp/node21-webui-diagnostic-03351110d.log
```

Fresh paths absent at preparation. Three scripts share guest state and shuffle;
this subset does not reproduce preceding full-CI state/order. Budget existing
browser maxima135min+startup; reassess first useful captured failure or35min
without discriminator. Stop missing capture, unexpected local kernel build,
input mismatch or prerequisite failure. Exact runner/native owner must retain
process identity and ordinary interrupt/normal cleanup receipt; no global kill,
manual guest cleanup or lifecycle authority. `--no-destructive` retains shared
backup; after-hook is not guaranteed on external cancellation and ZIP flush is
never promised. Lead owns affected final review and any long-run release.

No push, reviewer invocation, GH query, product-spec rerun, VM/build/boot or
three-script runtime run. Currentcd5 grouped watchdog22PASS is retained and not
repeated; WebUI failure causality remains UNKNOWN. No merge/deploy/lifecycle or
new package; I2 retains same-package follow-up ownership.


## Capture README advisory addressed; final diagnostic input ef5

Retained diagnostic review had no Blocking/Important findings and requested
operator-facing opt-in documentation. Lead supplied prose after applying the
writing workflow. It was inserted VERBATIM after the targeted-script example in
`tests/README.md`, with actual backslash/newlines intact. Option, artifact path,
`copy_complete`,60s reserve, cancellation backup, raw/incomplete trace and local
sensitive-artifact limits match the implementation.

Amended standalone capture head `ef5f769a017025898f4be8a28898b9728a7b56c0`,
parentcd5. Difference from reviewed033 is ONLY18 README insertions. Exact code
blob equality: hook`b224290d79c62d65ebbe4b6656385b542eb778f6`,
webui.nix`6ee980f4cd27a5ba2e0e36a8cf8918390b1e383e`. No source-code,
synthetic/browser/product/selector checks repeated. Normal hooks/commit-message
hooks all pass without warnings or bypass, source66599 exit0;
`/tmp/node21-webui-capture-doc-amend.log`. Project/index clean. Lead applies the
narrow requested-doc-fix review rule; no reviewer repeat was invoked by I2.

Three coherent commits remain: Bunnyb52, watchdogcd5, diagnosticsef5. Capture
commit has three files94+/5-; full branch29paths, no migrations/new pins/product
change. Tree `20184578d423f1f1d563a0015b8192074dbe340b`. Complete history/codeblob/
delta/range-diff hashes `/tmp/node21-webui-capture-doc-history.json`; full diff
SHA256 `31dc086b85a2ebf113adcfdf243baa9e4cf21a3e9555664a7b535e72c74d1d4e`;
README-only delta SHA256
`a7678688c3ad97cc5c1cec3ad7acbeb9f0ac1352b6d832cda931a5b47e462dd0`.

Fresh read-only Nix source/config/full graph binding ran ONCE, source1466 exit0,
all work joined. Fresh utility delegation was not exposed in the current tool
inventory, so I2 visibly reported and used the monitor skill's parent fallback,
with bounded waits and no duplicate. No guest build, VM or browser run.
`/tmp/node21-webui-capture-doc-inputs.json` records final source
`/nix/store/h4z45c3q6q9indfn0q8ds1sfgpykmsrd-source`, config
`/nix/store/ldirm5mi9nskvrhlvh2yak6hhmwv51yf-os-test-vpsadmin-webui.json`, deriver
`/nix/store/fyf3aqspkcqawcdnw9y4r27b7xqkg9q4-os-test-vpsadmin-webui.json.drv`.
Full7576-path graph `/tmp/node21-webui-capture-doc-derivation-inputs.txt`, SHA256
`0d0fcb251705988b23e75f54e20e6ab0395a099c71fce209e64cea9b5a3baa83`.
Manifest contains all new exact guest systems and unchanged script/flake hashes.
Code and selector logic evidence is reused; old compiled-output identity is not
assumed merely because the source edit is documentation.

Prepared NOT RUN canonical project cwd, source argv `bash -c`:

```sh
set -euo pipefail
test ! -e /tmp/node21-webui-diagnostic-ef5f769a0
test ! -e /tmp/node21-webui-diagnostic-ef5f769a0.log
VPSADMIN_WEBUI_DIAGNOSTICS=1 ./test-runner.sh test --state-dir /tmp/node21-webui-diagnostic-ef5f769a0 --jobs 1 --no-destructive -f 'webui#{vps-admin-ops,vps-user-ops,vps-user-core}' 2>&1 | tee /tmp/node21-webui-diagnostic-ef5f769a0.log
```

Both paths absent at preparation. Exact three-selector proof, shuffled shared
state,135min+startup budget, first capture/35min reassessment, raw-only incomplete
trace contract and normal cleanup/cancellation boundaries remain as above.
Lead reports origin/master advanced to426c…; no fetch/rebase/remote query or push
was performed because this is the exact reviewedcd5+capture diagnostic input.
This freshness limit matters before future publication/integration, not as a
reason to change the diagnostic baseline without direction. Long run remains
held pending lead's final receipt acceptance. No merge/deploy/lifecycle or new
package. Prior currentcd5 watchdog22PASS and WebUI causal uncertainty stay scoped.


## Budgeted ef5 diagnostic interruption and limited retained evidence

Managed operation `4fea516f-9592-4970-8cb7-61b8ba6616cc`, source exec62223,
exactef5. Actual source attempt began16:27:24UTC per lead; first shuffled script
was user-ops at16:35:16UTC, browser started16:51:04UTC. Native elapsed2160s reported
at the earlier checkpoint was not a reliable wall clock and is kept separate.
At17:03:31UTC the browser remained test1/2, with live progress but no original
delete/restart target reached. Lead authorized stopping this exact run rather
than extending to the135min maximum. This is a BUDGET INTERRUPTION, not a test
assertion or product failure. Admin-ops/user-core remain UNRUN; user-ops is
incomplete. No subset-green or original full-CI order reproduction is claimed.

Signal ownership/effects proof:

- Fresh argv, start ticks, group/session, state lock, emitted config/deriver and
  three guest systems matched the owned invocation. One SIGINT was sent ONLY to
  evaluator3146807/start257185359 at17:06:39.281199UTC. Parent runner3115259,
  root3115251 and tee were left to wait/report. No group/QEMU/nix/controller signal
  was sent by I2. Identity receipt
  `/tmp/node21-webui-diagnostic-ef5f769a0-stop.json` records all13known processes.
- Pinned evaluator ensure performed native cleanup. Native QEMU TERM then exit0:
  node1 at17:06:43UTC, node2 at17:06:45, services at17:06:48. All13original
  parent/evaluator/tee/QEMU/virtiofsd identities are absent, owned group3115251
  absent, exact `.lock` unheld. Receipt
  `/tmp/node21-webui-diagnostic-ef5f769a0-effects.json`.
- `--no-destructive` preserved disks/shared backup; no manual deletion, guest
  command, lock removal or lifecycle action. Native watcher/lead remains the
  authority for source62223 outer exit and all utility cells, not separately
  polled by I2.

Actual config resolves exactly to preparedldirm…json, actual deriverfyf3…drv;
all three script hashes and emitted systems equal the ef5 manifest. Full graph
SHA256 remains `0d0fcb251705988b23e75f54e20e6ab0395a099c71fce209e64cea9b5a3baa83`.
Real shared sentinel was host-visible and live raw capture worked. The script
manifest ends `MachineShellClosed`, native status absent, trace incomplete;
runner/test-result `unexpected_failure` reflects this authorized interruption,
not an organic browser assertion outcome.

Cancellation interrupted the ordinary durable export: original
`webui-diagnostics/vps-user-ops/inventory.json` records copy_complete=false and
zero files. That partial receipt is preserved. After all known processes and
lock were quiescent, the specifically authorized bounded COPY reused the exact
reviewed collector into a NEW nonoverwriting owned-state subdirectory:

`/tmp/node21-webui-diagnostic-ef5f769a0/os-test-webui-fd1a3b33/quiescent-export/webui-diagnostics/vps-user-ops/`

It contains766files/45,531,709bytes, with every inventory file hash verified;
copy_complete=true, separately trace=`incomplete: raw records or missing trace`.
Inventory SHA256
`2543be364a7c1f0d0741f7014536d93544aa222cb0b433e78b9460f43ee9adc5`.
Original partial export/shared backup remain untouched. No finalized ZIP or
complete trace is claimed.

One final safe analysis completed17:10:05UTC within the5min limit:

| Retained measurement | Result |
| --- | --- |
| Native records | 283before/283after,1451network,0partial JSON lines |
| Completed clicks | 14; median1.734s,p95=6.865s,max8.031s |
| Completed navigation | 37; median3.885s,max22.843s |
| Known response wait timings | 1303; median6.53ms,p95=418.59ms,max21.715s |
| Original delete/list-restart action/request categories | All zero; original targets not reached |
| Request capture UTC range | 16:51:25.767–17:06:42.042 |
| Browser coverage | Still first of2tests; no script completed |

Method/status categories are GET200/304/302 and POST302, plus one unknown GET(-1).
No sensitive URL/query/header/body/token values are in reports. Full safe summary
`/tmp/node21-webui-diagnostic-ef5f769a0-final-analysis.json`; raw resources remain
local. Occasional server-response waits are observable and capture works in a
real run. This does NOT answer the original slow delete/restart question, establish
root cause/unrelatedness, or waive overall CI. No more artifact expansion,
backend logs, reproduction, retry or extended campaign is initiated. Lead owns
next disposition; I2 retains current-package follow-up only.
