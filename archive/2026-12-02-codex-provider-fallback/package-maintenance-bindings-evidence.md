# Final utility review remediation: PUBLISHED, WRITER WINDOWS RELEASED

Important finding from review-loaded-child-b6d154d8-8403e154.md is corrected at
the actual production boundary. The earlier helper-only test and assertion that
an existing final live proof was wired were insufficient; that historical
receipt and reviewer finding remain below/linked. No live cutover was attempted.

Worker stop-intent now checks pre-cutover phase/Cancel, invokes the existing full
utility proof outside the store lock, and only then permits the ordinary locked
CutoverIntent/stopping-native transition. The final transaction rechecks worker,
Cancel/phase and the operation revision. Existing cutover-intent recovery skips
new source-native proof. The small monitor caller validates each captured
source process/native/socket, enumerates current relevant original-root owners
(including owners without active participants), uses one invocation-local view
per service and unchanged owner30s/complete-utility5s proof limits, then rechecks
the source. It does not rebuild participant state or change pause budgets.

The existing fixture's LifecycleClient is injected through one private in-memory
maintenanceControl field; production leaves it nil and resolves the ordinary
transition client. No public setting, schema, authority cache or framework was
added. Local pause utility classification remains separate from live proof.

Only the changed selector ran, PASS0.664s/count1, session94310 joined:

```sh
nix develop .. --command go test -mod=readonly ./cmd/workspace-portal -run '^TestMaintenancePauseUtilityProjectionKeepsFinalLiveProof$' -count=1
```

The test now calls actual worker pause and stop-intent, with no compensating
manual proof call. It starts with settled proof, then changes utility state:
unknown loaded refuses pause; post-pause unresolved delivery and active native
execution refuse actual stop admission with all cutover/stop/activation flags
unset; safe proof runs before the journal write and advances to source-current;
a Cancel transaction during native proof succeeds outside the journal lock and
retains the ordinary cancelled outcome. Proof counts assert exactly one safe
live proof and no new proof during already-intent recovery. Utility effects and
receipts remain unchanged. Other quick/review conclusions are retained at their
actual scopes; no duplicate final-stream test, full suite, CI/native/browser run.

The three remediation paths differ from the preserved reviewed heads. Both
unconsumed loaded-child commits were amended with ordinary Nix hooks, retaining
literal consumed e277/d20 parents and all earlier history. Old b6/8403 refs were
preserved locally before the rewrite. The full control struct retains its
preexisting idlePreparation field and all candidate routing. Helper, actual
stop-intent body and regression are identical in both streams. One patch apply
check initially found that differing struct context; no partial apply occurred,
and the identical own hunks were applied while preserving that existing field.

No new user prose: source comments state the exact live-proof boundary, and the
README-routed workspace-updates guide remains accurate. No migrations, format,
operation owner, pin, native/helper contract or budget changed. Root owns narrow
review-remediation disposition and B/E builds/activation. Both source/index/
commit/publication windows are RELEASED; worktrees/indexes clean, all mutation
handles joined. Original consumed packages and cancelled journal remain intact.

```json
{
  "publishedAt": "2026-12-04T17:27:10.703776+00:00",
  "repair": {
    "previous": "b6d154d80fd89afea8c4d7cbf6fc8483b92588b7",
    "head": "633fa9cb438774b2ba4d600897ec5d61d345fa0d",
    "parent": "e27703bf486d567bd6b032f0c73aac72111052ae",
    "tree": "2a418fb9cd90bbb60cce6a3f96e9f7ab91a5897f"
  },
  "final": {
    "previous": "8403e154584f09d363ac048798993117aa9199ab",
    "head": "ffecb940983131ea6b8d240b3481f9554f9f21be",
    "parent": "d20f8e619289dc2f627bd2924eebfd5fffee2c82",
    "tree": "344c73f6bac827df3008925428a3847175cee5cd"
  },
  "remote": {
    "refs/heads/2026-12-02-codex-provider-fallback": "ffecb940983131ea6b8d240b3481f9554f9f21be",
    "refs/heads/2026-12-02-codex-provider-fallback-control-repair": "633fa9cb438774b2ba4d600897ec5d61d345fa0d",
    "refs/heads/master": "68a6b94a20a4f35639b66b49f11ae20ebc959a06"
  },
  "preservedLocalRefs": {
    "refs/heads/2026-12-02-codex-provider-fallback-control-repair-b6d154d8": "b6d154d80fd89afea8c4d7cbf6fc8483b92588b7",
    "refs/heads/2026-12-02-codex-provider-fallback-maintenance-fence-8403e154": "8403e154584f09d363ac048798993117aa9199ab"
  },
  "remediationPaths": [
    "portal/cmd/workspace-portal/maintenance_control.go",
    "portal/cmd/workspace-portal/maintenance_monitor.go",
    "portal/cmd/workspace-portal/maintenance_pause_regression_test.go"
  ],
  "finalRemediationBlobs": {
    "portal/cmd/workspace-portal/maintenance_control.go": "4b88632944de8a5145366ce65e5e53ebe57d524d",
    "portal/cmd/workspace-portal/maintenance_monitor.go": "eeb0263b4d7afe7ce03eef8e4093f78778ad57bc",
    "portal/cmd/workspace-portal/maintenance_pause_regression_test.go": "58c7bfd2821cb349bb2c343c39e28d75f5fe313c"
  },
  "quick": {
    "selector": "^TestMaintenancePauseUtilityProjectionKeepsFinalLiveProof$",
    "seconds": 0.664,
    "count": 1,
    "exit": 0,
    "log": "/tmp/cw-final-utility-stop-remediation.log"
  },
  "publication": "atomic SSH expected-old b6/8403 leases, fresh equality, canonical CAS PASS",
  "indexesEmpty": true,
  "worktreesClean": true,
  "writerWindows": "RELEASED",
  "newSchemaMigrationProtocolBudget": false,
  "liveActions": false
}
```

# Fresh-loaded child pause correction: PUBLISHED, WRITER WINDOWS RELEASED

Both additive successors published atomically over SSH with explicit expected-old
leases; fresh remote equality and local canonical CAS succeeded. Both owned
worktrees/indexes are clean. Commit/push/readback commands are joined. No live
operation or journal was changed; the original cancelled operation and consumed
source/target packages remain intact. Root owns affected review, builds and
activation; this is source/quick acceptance evidence, not live success.

The architect clarification at design.md:4489 is implemented: one fresh strict
local Store.Inventory per session/pass protects separate utility IDs using the
original root. No prepared-view/full native utility proof repeats in pause.
Unknown loaded IDs and strict local errors refuse; ordinary final live utility
proof and unresolved/blocker handling are unchanged. Only its changed regression
was run after clarification (PASS0.242s/count1). The earlier affected batch
PASS15.744s is retained for its unchanged scopes; the internal package compiled
but matched no tests. The identical final-stream delta was not tested twice.

Commands:

```sh
nix develop .. --command go test -mod=readonly ./cmd/workspace-portal -run '^TestMaintenancePauseUtilityProjectionKeepsFinalLiveProof$' -count=1
nix develop --command git commit -F /tmp/cw-fresh-loaded-pause-commit.txt
```

The two commits have the same stable patch ID. The inventory fixture has a
preexisting extra final-stream tail, so its original/index blob header differs;
logical patch equivalence was checked with stable patch IDs, preserving the tail.
An initial comparison incorrectly required whole diff bytes (including those
headers) to match and stopped before staging; the following ordinary commit
reported nothing staged and changed no head. That failed invocation is retained
truthfully; both later ordinary Nix commits succeeded without hook bypass.

History is additive: each new head's literal parent is its consumed e277/d20
base. No old ref, deployed ancestor, default, pin or existing logical split was
rewritten. No migrations, journal/schema/public protocol or budget changes.
No user-facing prose changed. Existing workspace-updates guide remains accurate;
source comments explain loaded activity versus retained ancestry and local
utility classification versus final live proof. No extra operator document or
writing gate was added.

Exact receipt:

```json
{
  "publishedAt": "2026-12-04T17:06:21.278493+00:00",
  "repair": {
    "base": "e27703bf486d567bd6b032f0c73aac72111052ae",
    "head": "b6d154d80fd89afea8c4d7cbf6fc8483b92588b7",
    "tree": "0ad1ca16720144d0f5208014efd1652b5dfd0b7e",
    "ref": "refs/heads/2026-12-02-codex-provider-fallback-control-repair"
  },
  "final": {
    "base": "d20f8e619289dc2f627bd2924eebfd5fffee2c82",
    "head": "8403e154584f09d363ac048798993117aa9199ab",
    "tree": "7861d5084f7a71e26649fda86d9f9b04cfacfad5",
    "ref": "refs/heads/2026-12-02-codex-provider-fallback"
  },
  "remote": {
    "refs/heads/2026-12-02-codex-provider-fallback": "8403e154584f09d363ac048798993117aa9199ab",
    "refs/heads/2026-12-02-codex-provider-fallback-control-repair": "b6d154d80fd89afea8c4d7cbf6fc8483b92588b7",
    "refs/heads/master": "68a6b94a20a4f35639b66b49f11ae20ebc959a06"
  },
  "paths": [
    "portal/cmd/workspace-portal/maintenance_inventory_test.go",
    "portal/cmd/workspace-portal/maintenance_pause.go",
    "portal/cmd/workspace-portal/maintenance_pause_regression_test.go",
    "portal/cmd/workspace-portal/maintenance_pause_test.go"
  ],
  "finalBlobs": {
    "portal/cmd/workspace-portal/maintenance_inventory_test.go": "7801e7c70b961affb913c9743ea229c82c317153",
    "portal/cmd/workspace-portal/maintenance_pause.go": "6fe8eb10223ea2ba4b034285326cc30c9d1ea50a",
    "portal/cmd/workspace-portal/maintenance_pause_regression_test.go": "3fb35dfd4f31badeee6fa4b9a6dc9ef150fa67d5",
    "portal/cmd/workspace-portal/maintenance_pause_test.go": "5f6261f153377c33d07b067e1e5ff6d53a6cfd7d"
  },
  "indexEmpty": true,
  "worktreesClean": true,
  "canonicalCAS": "d20f8e61 -> 8403e154",
  "stablePatchID": "fd9025afefd71e6bd17540c711a4790fea063fdf",
  "repairPatchSHA256": "f0e4e8d9ed3baeb0c1a463566b27b9f412911d4a7d6ba6599f4babfc1a4cd332",
  "finalPatchSHA256": "adc81d17cb297f9fb31f25fa52cfb5e5aa6eeff9017fa93592e940cde886070e",
  "quick": [
    {
      "scope": "original affected batch before utility-local clarification",
      "seconds": 15.744,
      "log": "/tmp/cw-fresh-loaded-repair-quick-1.log",
      "exit": 0
    },
    {
      "scope": "final changed utility selector only",
      "seconds": 0.242,
      "log": "/tmp/cw-fresh-loaded-utility-quick.log",
      "exit": 0
    }
  ],
  "sourceIndexCommitPublicationWindows": "RELEASED",
  "newMigrationSchemaProtocol": false,
  "liveActions": false
}
```

## Fresh-loaded pause correction: current source/check milestone

Saved context reconciled: consumed phase1 e27703bf and final d20f8e61 remain
unchanged. No interrupted Git commit/publication occurred. Only the four owned
phase1 pause/test paths are dirty; final worktree is clean. No live reads/actions.

First affected batch exited0, session27076 joined:

```sh
cd worktrees/2026-12-02-codex-provider-fallback/dev-workspace-control-repair/portal
nix develop .. --command go test -mod=readonly ./internal/maintenance ./cmd/workspace-portal -run '^TestMaintenance(Cooperative|Deadline|Resume|StopAnd|Independent|Pause|Grace|Persisted|Unknown|Expired|Shared|NativePause|Caller|Large|LoadedChild|FreshLoaded|Bound|Frozen|Cancellation|Recovery|Terminal|Utility|InventoryRefuses)' -count=1
```

Main package PASS15.744s/count1. Internal package compiled but this selector
matched no internal tests; no new internal test pass is claimed. Log
`/tmp/cw-fresh-loaded-repair-quick-1.log` retains ignored Nix SQLite cache
contention before the passing Go result. Formatting session73230 also exited0.

Direct new coverage:1222 unloaded historical child IDs fail the fixture on any
request and remain in the journal; loaded participant/child reads are asserted;
a late active owned loaded child prevents settlement until interruption; late
unknown loaded refuses; incomplete, failed and partially paginated loaded
listing, child-query error, caller cancellation and expired allowance fail;
binding revision drift after child enumeration/read prevents child interrupt.
Existing selected pause/deadline/Stop/restoration/stable and uncertain-resume
regressions passed in that same selector. No timeout or persisted format changed.

One consequential existing-path clarification was sent to architect/root but all
CLI deliveries were definitively refused busy; MCP reported inactive caller.
Pause originally protected independent lead/member IDs only. Adding immediate
unknown-loaded refusal requires an independent utility ownership distinction.
The provisional pause.go patch reuses existing prepareMaintenanceMonitorView and
maintenanceMonitorInventoryWithView under the existing pauseNative allowance,
protecting freshly proved utility IDs before ancestry. This requires no helper
file/API/schema change and passed the batch, but repeats the complete utility
proof per pause pass under the native five-second bound. The architect should
settle this cost/precedence point before final freeze/publication, rather than
silently broadening authority caching or weakening unknown-loaded rejection.
Current provisional source/test changes have not been committed or published.

# Two-phase active managed upgrade: source/check milestone

## Actual retained-launch input completion (after publication)

E supplied the complete saved actual marker separately from the HN plan:
`final-consumers-6a144c79/rollout/actual-c6hw-completion/receipt.json`,
SHA-256 `4538193851af981521ba568f9d77da6b1b0891dee8dcf69b0a8d8501519577b8`,
and sibling complete-launch-marker.json SHA-256
`fe48351f38a282b5e830ebc416c01cf4d2c6ae32c7299e8109c8c6b8ca9a1587`.
Both were verified ignored/untracked0600 before consumption. The earlier missing
actual argv/storage input is now closed; the saved HN plan and eventual repair
plan remain separate inputs.

Read-only repository-Nix Ruby consumer session34126 exited0 and joined. It loaded
phase1 committed e27703bf's real `decode_registration_marker`,
`valid_reporting_registration_argv?`, `registration_argv_equivalent?` and
`marker_has_semantics?`, using only those saved files. Actual strict marker decode,
complete14-element actual/HN argv validation and old-source equivalence, and
storage/native/policy/capacity semantics all passed. It executed no switch,
helper, process read, RPC or effect. This is the actual-input predicate check;
the already-passed disposable public switch/_activate fixture remains source-path
evidence. Neither substitutes for binding the eventual generated repair plan
and package after build or proving live selection/helper refresh. No source,
index or commit changed; all writer windows remain released. E/root own the
next exact plan/package comparison and operational acceptance.

CURRENT TWO-PHASE SOURCE OUTCOME: COMMITTED, PUBLISHED, ALL WRITER WINDOWS RELEASED.
Fresh SSH readback23559 confirmed repaire27703bf and canonicald20f8e61; remote
master remains68a6. Canonical local CAS6a→d20 succeeded. Both owned worktrees and
indexes are clean, all handles joined, no uncertain mutation effects. No live
selection or final independent review is claimed. Root/E now own the two exact
source inputs, independent review, compositions/builds and ordinary activation.

Phase1: exact base `c94fc0d88154f8b7c2077f679e5e49ed63f97650`, final `e27703bf486d567bd6b032f0c73aac72111052ae`,
tree `7cb9a3549f61e6d3a17d9e450dba3ffd3a35ceb3`, published feature `refs/heads/2026-12-02-codex-provider-fallback-control-repair`.
Staged and committed patch SHA-256 `9a74a7ce71c7715f48790c80fe24f2cf8adde12ce860bb28a8e480d9a5902f87`.

```text
e27703bf486d567bd6b032f0c73aac72111052ae maintenance: repair bound cutover readers without restarting native
100644 blob 1f77c3f241684afac564597cee85a17642223ac2	docs/workspace-updates.md
100644 blob ef52f7e4c2653ef6365673e0176bf48d9efba93e	libexec/workspace-codex-providers.rb
100755 blob 551b64d1d8ea05adb12cce2f91e7fc5ed166968f	libexec/workspace-host
100644 blob fbe2909e3e3a3c7efb71a8bae8cc8cdb7e563c54	libexec/workspace-provider-sessions.rb
100644 blob 6d779c0409df309771374187640ae31476e0faf4	portal/cmd/workspace-portal/maintenance_control.go
100644 blob 9b1d320e0ce69a37ce7f2889cbe9d20f98cab0b0	portal/cmd/workspace-portal/maintenance_inventory_test.go
100644 blob 01e30708eec25a9137f297e12937b36deee691f2	portal/cmd/workspace-portal/maintenance_pause.go
100644 blob d90a35cf95134e7b58f0addf95dd8d9e796a5e45	portal/internal/maintenance/admission.go
100644 blob cdadf913633b610a1092734fa892f2641f101a29	portal/internal/maintenance/controller.go
100644 blob 5270ccf90a6213f438b0816b3aaa1fc929170a07	portal/internal/maintenance/controller_test.go
100644 blob 7775e3e00a07c7afbc5b2f0f0bf425661552750d	portal/internal/maintenance/store.go
100644 blob 780f30765a6191f2e73d24729b9f94e65a796372	portal/internal/maintenance/types.go
100644 blob 9faa713cafe5908e80d0a9e6bbba3917f25378a4	test/workspace_host/live_switch_test.rb
100644 blob d0ce44fcfe3ebd6b30828e4d8d0808d175d1ecc1	test/workspace_host/profile_transition_test.rb
100644 blob c4f725aaea28fc188dbbb76356181f8ec448644b	test/workspace_host/provider_sessions_test.rb
```

Phase2: exact base `6a144c79055dc9f3d328f1a4e21cfe85360f231e`, final `d20f8e619289dc2f627bd2924eebfd5fffee2c82`,
tree `0a81cc676480cf37ad440ccc91397baa1f56fb26`, published feature `refs/heads/2026-12-02-codex-provider-fallback`.
Staged and committed patch SHA-256 `f3eaf79b5ff934c821eabd2d339937c7e3dc133a4606edc5c66438c180643efd`.

```text
d20f8e619289dc2f627bd2924eebfd5fffee2c82 provider: hold route mutations during managed maintenance
100644 blob 1f77c3f241684afac564597cee85a17642223ac2	docs/workspace-updates.md
100644 blob ef52f7e4c2653ef6365673e0176bf48d9efba93e	libexec/workspace-codex-providers.rb
100644 blob fbe2909e3e3a3c7efb71a8bae8cc8cdb7e563c54	libexec/workspace-provider-sessions.rb
100644 blob 65661a2574dae93041cb0b2fdcebd17dfc7a2e51	test/workspace_host/maintenance_test.rb
100644 blob c4f725aaea28fc188dbbb76356181f8ec448644b	test/workspace_host/provider_sessions_test.rb
```

One logical commit per stream; no fixup, superseded repair iteration, pin stream
or default/history rewrite introduced. Phase1 is a deliberate selected-lineage
prerequisite, not a backward move of canonical feature. The final stream keeps
literal6a/17a/af74/eae/da3738/c94 history and prior recovery refs. No new migration,
private schema or public protocol. Accepted optional schema2 participant proof is
backported intact; old proof-free/schema1 owner loading stays supported. Runtime,
Codex/CW/catalog/reporting/registration contracts remain unchanged in phase1.

Final affected provider check reconciliation: session72223 standalone file had
34passing cases/670assertions and2loader errors. Session73216 with suspension helper
passed workflow case but retained-fork case still lacked the receipt helper.
Canonical aggregate loader, exact remaining selector, session74243 PASS1test137assertions
0.699540s/0fail/error/skip. No source/helper/assertion changes to hide those errors;
only the invocation was corrected. All other passing scopes above are reused.

Both commit handles58663/55841 and push handles45923/53752 were joined before
release. No hooks were bypassed; repository declares no hook framework. Root
writing-pass blob1f77c3f2 is identical in both committed trees. No live inventory,
provider/model/native request, service/profile activation, build/CI/VM/browser
check, lifecycle action, cleanup, default write or machine release was done.

Current package implements two source streams under the accepted design tail
“Automated active upgrade: compatible control-plane repair, then managed cutover.”
No live operator, service, native, model/provider operation, build, CI query or
inventory was performed by A0. Root/E retain both ordinary selections and live
acceptance. Source/check progress only; no head is claimed before commits below.

Phase 1 worktree `worktrees/2026-12-02-codex-provider-fallback/dev-workspace-control-repair`,
branch `2026-12-02-codex-provider-fallback-control-repair`, exact base
`c94fc0d88154f8b7c2077f679e5e49ed63f97650`. Backports eight accepted maintenance
core/ancestry/Stop files, excludes the idle bridge, adds the provider mutation
fence and exact existing provider-worker try-restart. `workspace-host` product
diff is exactly the three try-restart lines. Native/CW/catalog/runtime contract,
registration, storage/capacity inputs, helper comparator, flake and module pins
remain byte-identical to c94. No cutover/restoration dependency expansion needed.

Phase 2 worktree `worktrees/2026-12-02-codex-provider-fallback/dev-workspace`,
branch `2026-12-02-codex-provider-fallback-maintenance-fence`, exact base
`6a144c79055dc9f3d328f1a4e21cfe85360f231e`. Provider fence is identical to phase1;
new final-candidate public-switch fixture proves current strict comparator
selects ordinary managed preparation and preserves actual selected source/token.
No code change to candidate routing, owner identity or private journal is needed.

New docs/operator procedure was passed by root directly in both streams, final
blob `1f77c3f241684afac564597cee85a17642223ac2`, including typed-claim and outside-native
prerequisites. Core bound/private-reader explanation copied unchanged from the
previously accepted correction. No further prose edits are planned.

## Provider entry-to-guard inventory

| Entry | Generation admission and maintenance guard | Preserved contract |
| --- | --- | --- |
| New public provider request | SH|NB then guard before catalog/request.lock/intent | EX writer refusal stays fail-fast; UUID/request unchanged on hold |
| Recovery, scoped Cancel/dismiss | SH then guard before request.lock or worker start | No route/native recovery during maintenance |
| Legacy request/recover | Existing SH then guard | Legacy cancel is bookkeeping only; status remains available |
| fork-reserve/first-intent/commit callback | Public SH then guard, local current-generation+guard before proof/request.lock | Parent worker guards before Go runtime/team ownership; callbacks retain same parent generation span |
| Fork worker, canceled-terminal restore | SH then guard before fork-worker/creation locks or native helper | A hold before admission bypasses compensation, preserves request/recovery bytes |
| Empty/selection-only commit | Existing parent generation plus local current-generation+guard before request.lock | No effective route/default mutation during maintenance |
| Creation/root/member binding | Existing SH/current-token then guard before creation/provider state writes | Original binding/creation identity and CAS retained |
| Legacy/scoped workers | Existing generation SH/EX then guard before worker/effect lock/state/native intent | Exact maintenance refusal uses existing worker cadence without success/state rewrite; corruption/other errors propagate |
| Internal origin/authority/recovery/terminal projectors | Reuse proven synchronous parent generation+guard across Go ownership/callback | No new lock order or detached effect path |
| Models/status/native-args | Read-only existing routes unchanged | Model discovery is not new provider selection |

## Focused checks and truthful failed attempts

Phase1 Go from `portal/`:

```sh
nix develop .. --command sh -c 'gofmt -w cmd/workspace-portal/maintenance_control.go cmd/workspace-portal/maintenance_inventory_test.go cmd/workspace-portal/maintenance_pause.go internal/maintenance/admission.go internal/maintenance/controller.go internal/maintenance/controller_test.go internal/maintenance/store.go internal/maintenance/types.go; go test -mod=readonly ./internal/maintenance ./cmd/workspace-portal -run "^(TestBoundParticipant|TestLegacy|TestCancel|TestContinuation|TestMaintenance(Bound|Frozen|InventoryRefusesUnknown|Cooperative|DeadlineSurvives|Cancellation|Recovery|Terminal|StopAnd))" -count=1'
```

Session55562 PASS internal0.765s and command9.051s. Covers bound/legacy current
pause/resume, original identity, Stop/Cancel, drift, uncertain/no-duplicate,
independent descendants, unknown refusal and strict private-reader compatibility.
No additional Go supporting source was required. Syntax session83401 PASS.

Ruby final-stream batch session18176, new provider maintenance and final-candidate
public-switch selectors, 4tests122assertions0.355804s: three selected cases passed;
race assertion alone failed because a waiting request without native intent is
not a reserved/applying operation under existing policy. Corrected that assertion,
not product policy. Actual generation join and old waiter then passed in session86525
(2tests10assertions0.300019s had only the separate tuple-fixture error below).

Phase1 actual public-switch/_activate + existing provider-service cases session25240,
4tests28assertions0.408028s: three existing registered-state/activation-error/
generation-join cases passed; new tuple case failed because its hand-written
provider state omitted required root/socket. Corrected those fixture fields,
then session86525 exposed optional operation:null being invalid to strict fork-state
reader (one error, race case passed). Omitted absent operation, preserving strict
reader behavior. Final exact affected cases session9852 PASS3tests122assertions
0.335121s via:

```sh
nix develop --command ruby -W0 -Itest -e 'require_relative "test/workspace_host/live_switch_test"; require_relative "test/workspace_host/provider_sessions_test"' -- -n '/(control_repair_public|provider_maintenance_fences|provider_maintenance_hold)/'
```

That tuple fixture executes real public switch, real target `_activate`, exact
marker decode/argv normalization and real service reconciliation with only external
system/profile effects disposable. It models retained helper3/3 with source/repair
4/4 while preserving the original c94 comparator, native path and byte-identical
complete launch marker; verifies portal and exact provider-worker refresh and
unchanged provider bytes. This is source behavior evidence, not proof of the actual
live c6hw invocation. E owns the missing actual tuple capture/binding.

Direct affected existing provider-session file command session72223 took8.867811s,
36tests670assertions0failures2errors: 34 cases passed; two existing tests require
TransitionHost defined by the aggregate loader and errored when file was run
standalone. No source/helper change is needed. Only those two cases are rerun
with the existing suspension fixture loaded; their actual outcome follows below.
No unchanged passing scopes are repeated; no all-green aggregate is invented.

## Actual tuple limit and next dependency

E's retained phase1-fixture-inputs.json (SHA7af38e61...) distinguishes HN's14-element
plan from actual c6hw helper launch, but its launch projection omits argv/storage.
The disposable test cannot manufacture those missing actual fields. c94
`decode_registration_marker` checks strict required launch/workspace fields;
`marker_has_semantics?` requires exact native/policy/capacity/storage and
`registration_argv_equivalent?` compares complete validated normalized argv.
Actual `launch.argv` and `launch.storage`, bound to existing markerSHA/nativePID/start
proof, must come from E's retained raw marker or its bounded passive capture.
No A0 live read was made. Do not equate HN plan with actual helper launch.

No new private format/migration is introduced beyond the accepted optional
participant proof backported intact. New bound records start only after phase1
reader/provider-worker generation acceptance; actual selected repair remains
SourcePackage and cancellation/recovery owner. No schema1 relabel, sidecar,
semantic owner, completion observer, idle wait or unchanged bridge retry.
Both original consumed source boundaries and every prior feature/recovery ref
are retained. Root owns independent final review and composed build/activation.

---

# Maintenance ancestry followthrough

CURRENT OUTCOME: COMMITTED, PUBLISHED, WRITER WINDOW RELEASED.

Final head `17a01ffcc8ae58b94f964e594bfe5236f91d4d1b`, tree
`9bc61efbb368fb298599886231d1076957170a92`; one logical successor to literal
D parent `af74c91c6bd752dbf1eda1ab79d6d3f14859f1e1`, preserving eae/da3738/c94.
Own branch `2026-12-02-codex-provider-fallback-ancestry`; D's branch and every
preexisting ref were retained unchanged except the explicitly CAS-updated
canonical feature. Exactly `maintenance_pause.go` and
`maintenance_inventory_test.go` committed; final blobs remain
`01e30708eec25a9137f297e12937b36deee691f2` and
`afce850d1623d3e9f1ea105ab8b76a72b02327e3`.
Staged and committed patch SHA-256 both
`48a2acb501011457d77d134c1ea73f7fb00db91dfa3e185614406014e4d04ba9`.

Ordinary Nix `git commit -F /tmp/maintenance-ancestry-commit-k1_o6c04` exited0
(handle87954). No declared hook framework or hook bypass. SSH feature push with
explicit expected-old af74 lease exited0 (handle60895), ordinary fast-forward
`af74c91c..17a01ffc`. Fresh remote readback (handle53828) confirmed exact final
feature head and unchanged remote master68a6. Local canonical CAS af74→17a01ffc
succeeded. HEAD, index and worktree clean; all commit/push/readback handles joined,
no unknown or pending mutation effects. A0 releases all source/index/commit/SSH
windows immediately. No source, tests, live queries or activation followed.

Root accepted and reused focused PASS4.870s and ancestry PASS0.338s below;
no rerun. No migrations, new private fields, schema changes, pins or prose changes.
Existing owning guide remains accurate; nearby comment states discovery-only
anchors and current-owner semantics. Root/E own composed final review, exact
pins/build and operator activation. Capacity available for actual review findings.

---

Status: source and focused quick checks complete; awaiting root's next exclusive
index/commit/publication window after D. No index change, live inventory or
operator retry was performed during this implementation continuation.

Source input base: `eae3927f5afef6938f43a6c2eeb8c8688a244d58`; two owned files:

- `portal/cmd/workspace-portal/maintenance_pause.go` → `01e30708eec25a9137f297e12937b36deee691f2`.
- `portal/cmd/workspace-portal/maintenance_inventory_test.go` → `afce850d1623d3e9f1ea105ab8b76a72b02327e3`.

Exact tested patch SHA-256: `48a2acb501011457d77d134c1ea73f7fb00db91dfa3e185614406014e4d04ba9`.
Design: “A0 maintenance ancestry correction: retain original and current anchors”
in the architect-owned design.md. The shared helper derives current/original
anchors only from already validated participant proof, canonicalizes their child
owner to the current actor, queries each anchor once, and deduplicates results
for that actor. Cross-actor anchor or child claims refuse. Independent original/
current workers and proven utilities retain precedence. Participant effect
threads, original identities, private journal fields and schema are unchanged.
No arbitrary historical provider child is an anchor. Inventory and pause use
the same helper and existing budgets. Idle-only preparation still refuses active
original descendants before Create. The retained old worker reads the normal
empty-participant operation and child representation.

One affected batch ran from `portal/`:

```sh
nix develop .. --command sh -c 'gofmt -w cmd/workspace-portal/maintenance_pause.go cmd/workspace-portal/maintenance_inventory_test.go; MAINTENANCE_LEGACY_PACKAGE=/nix/store/hn4893s14dkrhwx3jnp6582ldbxsf8na-dev-workspace-0.2.0 go test -mod=readonly ./cmd/workspace-portal -run "^TestMaintenance(Bound|Frozen|IdlePreparationBridge|InventoryRefusesUnknown|Cooperative|DeadlineSurvives|Independent)" -count=1'
```

Session21535 PASS4.870s, exit0, joined. Includes existing bound/frozen effects,
legacy unknown/child handling and new idle/active original-child bridge cases;
actual hn489 strict status/active/worker/source-current/pause/writer/intent/cancel
path accepts the idle original-child record with no participant effects. A local
Python insertion immediately before this batch used the repository-relative
path while CWD was portal and failed before changing that fixture. Consequently
the two more detailed ancestry tests were not in that first run. They were then
inserted in the correct directory and verified only with their exact selector:

```sh
nix develop --command sh -c 'gofmt -w portal/cmd/workspace-portal/maintenance_inventory_test.go; cd portal; go test -mod=readonly ./cmd/workspace-portal -run "^TestMaintenanceBoundAncestry" -count=1'
```

Session27543 PASS0.338s, exit0, joined. Proves original/current idle children,
same-owner duplicate discovery, independent sibling and established utility
protection, cross-actor ambiguity, and a late original-anchor child discovered
and interrupted through the existing pause path while participant effects stay
on current targets. No product test failure occurred. Nix evaluation/compilation
waiting is separate from those Go durations. Unchanged passing scopes were not
repeated. `git diff --check` passes; all check/report handles joined.

D's three dirty web/composer paths and first index window are preserved. No
source overlap. Existing guide already states that native descendants remain
owned; no user-facing prose change is needed. The helper comment records the
discovery-only/current-owner rationale. This is a source correction without
migrations, new private fields, RPCs, pins, timers, retries or durable ownership.
The earlier failed operator attempt remains terminal evidence and is not retried.
Private live identities remain solely in the verified ignored/untracked private
observations. Root owns composed final review, inputs, build and next operator
attempt after source acceptance.

---

# Maintenance current-binding correction and idle upgrade bridge

Current completion: both logical commits are committed, affected quick checks
pass for their exact scopes, and canonical feature publication is verified.
The exclusive source/index/commit/publication window is released. Independent
review and actual operator cutover remain root-owned; no live action was performed.

- Base: `da3738b4a9d5a19a2f8be74aed78d0ccd2c08cb6`.
- Core: `c9f5416fe95b85cd91193848554cccba24cea850`.
- Final head: `eae3927f5afef6938f43a6c2eeb8c8688a244d58`; tree `6677417f6577e53b6f40621a5737acb8677d8470`.
- Own branch: `2026-12-02-codex-provider-fallback-maintenance-bindings`.
- Canonical feature: `2026-12-02-codex-provider-fallback`.
- Core staged/committed patch SHA-256:
  `05b70b38f412073fa14f480bd803eca305a0239bea248fe78081a80000dfc085`.
- Bridge staged/committed patch SHA-256:
  `835ad2b7519cd1f4ab8cf1d60bbc23240d5af2382c3fc04a732b97b388ab384d`.

No staged patch changed during either ordinary Nix `git commit -F`; exact committed
patch hashes match the staged receipts. No hook framework is declared by this
repository; ordinary Git hooks were retained without bypass. The final docs blob
`c3d1a928f1bc08fe239fe5cace40adbb9825e1d7` includes the root's required writing
pass; the two core paragraphs were byte-identical to accepted blob `74b8fa92` in
the first commit.

Publication: SSH `git push --force-with-lease=refs/heads/2026-12-02-codex-provider-fallback:da3738b4a9d5a19a2f8be74aed78d0ccd2c08cb6 origin HEAD:refs/heads/2026-12-02-codex-provider-fallback`
returned ordinary fast-forward da3738→eae3927f. Fresh `git ls-remote` readback
confirmed feature `eae3927f5afef6938f43a6c2eeb8c8688a244d58` and unchanged
remote master `68a6b94a20a4f35639b66b49f11ae20ebc959a06`. Local canonical
feature CAS from da3738 to that exact successor succeeded. Own worktree and index
are clean. Push84146, readback97088 and both commit handles59561/17076 joined.
No default branch, foreign worktree or prior/recovery ref was changed.

Comparison capture with exact base68a6/head eae3927f was refused by the ordinary
session-command busy guard (handle15776 exit1); no metadata change is inferred.
Root was given those exact inputs for its coordination followthrough. Completion
report c015b289 was likewise definitively refused busy; the compact successor
report is 03a44e28-78a1-4651-9b43-af72caef8f43. The legacy MCP reporting helper
still refuses this retained caller; approved ordinary CLI sender fallback is used.

Stable session URL:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/

## Final changed-input checks and retained failures

The single affected batch used the repository Nix shell and disposable state.
All check processes below exited and were joined. Reported language-test times
exclude Nix evaluation and compilation waits. No full suite, native integration,
browser, build, CI query or live operation was run.

1. Go session39203, command from `portal/`:

   ```sh
   MAINTENANCE_LEGACY_PACKAGE=/nix/store/hn4893s14dkrhwx3jnp6582ldbxsf8na-dev-workspace-0.2.0 nix develop .. --command go test -mod=readonly ./internal/maintenance ./cmd/workspace-portal -run '^(TestBoundParticipant|TestLegacy|TestCancel|TestPrivate|TestMaintenance(Bound|Frozen|IdlePreparation|Inventory|Prepare|Cooperative|Deadline|Resume|StopAnd|Independent|Terminal|Recovery|Cancellation|ScopedControlRetainsHistoricalSourceOwner))' -count=1
   ```

   Internal maintenance PASS0.763s, including original/current Stop, same-alias
   deduplication and ambiguity with unchanged bytes. Command package FAIL14.627s
   solely at new idle bridge's retained-owner pause: the test preparation omitted
   the existing `pauseTimeout`. All other selected cases passed. Corrected that
   fixture; exact bridge rerun session80831 PASS1.119s using the same legacy package
   environment and selector `^TestMaintenanceIdlePreparationBridge$`. This also
   executes actual candidate command routing and Create, not a scripted response.

2. The same fixture's final old-worker case added passive `active`/`source-current`
   and cancellation coverage. An initial selector run session28252 omitted the
   optional legacy environment and PASS0.232s proves only the normal fixture path.
   Corrected exact invocation session92546, same legacy environment and selector
   `^TestMaintenanceIdlePreparationBridge/idle$`, PASS0.809s. Actual retained
   hn489 binary strictly reads the encoded empty operation and executes status,
   active, worker-claim, source-current, pause, writers-drained, stop-intent and
   cancel (too late after intent) using only disposable native transport/state.
   Zero participant native effects were emitted. Effectful Ruby cutover is not
   run by this test. No old-worker format incompatibility was observed.

3. Ruby session68248 used:

   ```sh
   nix develop --command ruby -Itest -e 'require_relative "test/workspace_host/maintenance_test"; require_relative "test/machine_identity_test"; require_relative "test/coordination_claims_test"' -- -n '/(idle_preparation_bridge|profile_claim_survives_exact_maintenance_shutdown_without_native|maintenance_rejects_stale_source_token_and_claim_before_operation_effects|maintenance_control_transport_preserves_success_and_validation|maintenance_same_package_enable_needs_no_mcp_restart|maintenance_first_candidate_stage_keeps_reporting_three_and_busy_refusal)/'
   ```

   6 tests103assertions, 1failure, 0errors/skips,3.391518s. Sole failure was copied
   candidate fixture missing the existing coordination descriptor; five unchanged
   cases passed. Targeted new cases session75503 then exposed two further fixture
   omissions: no selected profile in transport-only fixture and no `enabled`
   key in the fake startup projection (2tests1assertion,1failure1error,1.568144s).
   Corrected these fixture facts, without weakening product checks. Final exact
   new-case rerun session20075:

   ```sh
   nix develop --command ruby -W0 -Itest -e 'require_relative "test/workspace_host/maintenance_test"; require_relative "test/machine_identity_test"' -- -n '/idle_preparation_bridge/'
   ```

   PASS2tests48assertions,0failure/error/skip,4.681043s. Real schema2 typed-machine
   resolver/claim, EX, source/candidate plan digests, missing/foreign/nonheld claims,
   changed physical mapping, stale token/registry/plans and context clearing are
   checked. The existing actual retained-claim-after-native-shutdown case passed
   in the original batch and was not repeated. The selected inventory/creation,
   unknown/active child, participant, binding, partial directory, startup conflict,
   source/executor/token/claim/preparation and post-Create reuse refusals are covered
   by the Go batch. No all-green aggregate is invented.

Formatting/syntax session82985 passed. Final `git diff --check` and staged
whitespace checks passed. No source was changed after the affected passing checks.
Only index-only core versions were constructed to make the two logical commits;
control/inventory/docs core blobs exactly match the earlier verified core hashes.

## Contract, compatibility and documentation

Stop matches exactly the captured current ID or frozen original binding ID,
counts one participant once, and refuses ambiguous matches before any write.
It neither follows a new provider binding nor alters web/roster identity.

The public direct switch adds `--repair-idle-preparation` only with source,
from-candidate and an actual held typed claim. Invocation-local Ruby context is
present only during initial prepare. Under existing transition EX it repeats
candidate preparation, source native/plan, registry, token and actual claim/machine
checks. Go bypasses normal owner forwarding only for the exact initial worker
prepare/candidate/source pair, absent operation directory, no active maintenance
or pending startup. Normal strict inventory and utility proof remain. Active
participants or owned descendants refuse before Create. The successful record
has no participants and no new private proof: original old SourcePackage and
preparation remain, and the old worker owns ordinary later phases/recovery.
No observer/driver, persisted prepared flag, token, reservation or alternate owner
was introduced. Later activity can still refuse ordinary cutover.

Core optional `Participant.binding` stays private under schema2/transport1.
Old strict readers reject a bound-proof operation; corrected immutable owner and
compatible status/admission/Stop readers are required. The bridge deliberately
creates no proof-bearing participants, preserving the old strict format.
Legacy proof-free/schema1 owner routing remains. No migrations, converted state,
provider/CW/native protocol changes, pin changes or registry changes are included.
No existing journal, session, utility, profile, claim, service or native process
was changed. Actual operator launch/cutover and post-cutover continuity remain
root/E-owned and unverified by these disposable checks.

Documentation inventory: current-binding identity/failure/private-reader contract
and first-upgrade operator procedure → operators/maintainers, reusable operations
and supported upgrade guidance → `docs/workspace-updates.md` (already linked from
README) → resolver/Stop/strict decoder and typed-claim/retained-worker checks above.
Exact public switch usage is in `libexec/workspace-host`; implementation comments
explain immutable old-owner routing. Individual rollout evidence remains separate.

## Complete feature history and provenance

The original feature base is `68a6b94a20a4f35639b66b49f11ae20ebc959a06`.
Both new commits follow literal deployed boundary da3738; c94 remains a literal
ancestor. No earlier commits/refs were rewritten, no dependency streams or
superseded pins were added, and all prior recovery refs remain. Root owns the
whole-series independent review, including the retained deployed boundaries.
No migrations in this correction. The two commits separate the future corrected
private participant contract from the proof-free first-upgrade entry.

```text
dd9cccfae18912a17f94fdbf390409c2e8953651 codex: add worker provider selection and guarded fallback
c6447ec21a0f30e642e67db4d0b91ca2e724c18c test: cover automatic worker fallback in the managed native fixture
8c8112cd3625ed09159250b15a65629d60030027 provider: retain capture readiness while waiting to switch
10714100a4ac9bc9bf8c79ca7b0b31f33e4a4143 test: observe provider worker completion before continuing
00f64bce72e0ab751f1676ced4da9d5f391187a2 test: retain automatic fallback wait observations
1bb5e21aa9f9cd121858d7fd2acf732ca998b987 tests: support native V2 compaction in the provider fixture
5b2a97970ca01b28e72034b2e4f355973df947d7 test: batch provider fixture unit teardown
ed817bcb5d933c32821f573d0de5dfcc445f1b48 team: wait for shared observers before adding a member
c94fc0d88154f8b7c2077f679e5e49ed63f97650 portal: load provider-bound sessions in backend selection
31aa36867f629327fc0abf6d17cb87f9d78a8973 web: preflight lead reconciliation before runtime lock
d06b134236a6a3b3b505587a01a9c862062ed03b web: separate worker settings and show configured providers
d118f952a2efdd55447136448f62208678269cca host: compare reporting helper reader contracts
66cc7d4163837c3236df2ba0ee37c49fc2f4a1a2 host: restart retained provider workers on activation
da3738b4a9d5a19a2f8be74aed78d0ccd2c08cb6 communication: enumerate pending IDs for the worker
c9f5416fe95b85cd91193848554cccba24cea850 maintenance: freeze current provider-bound participants
eae3927f5afef6938f43a6c2eeb8c8688a244d58 maintenance: admit idle first-upgrade preparation from candidate
```

Committed affected-file inventory and exact final blobs:

```text
100644 blob c3d1a928f1bc08fe239fe5cace40adbb9825e1d7	docs/workspace-updates.md
100755 blob d70e35658d7ff629ecc95c87e9a19e1a5631022b	libexec/workspace-host
100644 blob 1b07f2599d95753532a2ab87ce44a697ad732d52	libexec/workspace-maintenance.rb
100644 blob f949b61320c3e076f0902a801adaf6a7877cd8e6	portal/cmd/workspace-portal/maintenance_control.go
100644 blob 0d1b2f65c87db352e3d3b2d0b0abe59c091a37d9	portal/cmd/workspace-portal/maintenance_inventory_test.go
100644 blob d67088bb943a2df63791c74df888b991fb98ce4f	portal/cmd/workspace-portal/maintenance_pause.go
100644 blob d90a35cf95134e7b58f0addf95dd8d9e796a5e45	portal/internal/maintenance/admission.go
100644 blob cdadf913633b610a1092734fa892f2641f101a29	portal/internal/maintenance/controller.go
100644 blob 5270ccf90a6213f438b0816b3aaa1fc929170a07	portal/internal/maintenance/controller_test.go
100644 blob 7775e3e00a07c7afbc5b2f0f0bf425661552750d	portal/internal/maintenance/store.go
100644 blob 780f30765a6191f2e73d24729b9f94e65a796372	portal/internal/maintenance/types.go
100644 blob aeac8eea0327823092ea9ab6a2681684c8372288	test/machine_identity_test.rb
100644 blob 2bbd17a553ec34ed0694dd3e29bd81d8dd0a65ca	test/workspace_host/maintenance_test.rb
```

---

# Earlier core checkpoint (superseded by completion above)

Status: allocated core implementation and affected checks complete; not committed.
Required original-ID Stop scope extension and root context writing pass remain.
No live action, staging, publication or history change beyond branch creation.

Base: `da3738b4a9d5a19a2f8be74aed78d0ccd2c08cb6`. Own clean successor branch was
created as `2026-12-02-codex-provider-fallback-maintenance-bindings`. All previous
refs remain untouched. The index is empty; only seven allocated files are dirty.

The implementation reuses `teamruntime.Store.ResolveConversation`. Participants
retain the original root, member and tracking incarnation, with the current
native thread as effect target. Marked bindings freeze the complete resolver
tuple and required-binding disposition in an optional typed private proof.
Identity/recovery comparisons refuse drift rather than updating the snapshot.
Original IDs remain recognizable separately: idle originals are known; active
superseded originals still refuse. Pause protects independent current workers
even when idle at capture. Terminal synchronization matches the logical lead,
keeps the original recovery root, and grants current-thread permission only
after the same proof and Stop checks. The read-only terminal-restoration
projection keeps its prior original-root/incarnation checks; actual terminal
permission publication performs the binding checks.

Schema 2 and transport 1 remain unchanged. The optional private field requires
the exact corrected immutable owner and compatible admission/status/Stop readers.
Old strict readers reject it; this is an explicit mixed-generation limit, not a
claim of forward compatibility. Proof-free and schema-1 owner routing stay
supported. No persisted migration, provider schema, native/CW protocol, timer,
UI, registry or general resolver change is part of this package.

## Required boundary before commit

The browser's existing `portal/internal/web/maintenance_stop.go:17` records Stop
using the original manifest/roster thread before generation-lock admission.
`maintenance.SuppressActive` in `portal/internal/maintenance/admission.go` and
`Controller.SuppressResume` in `controller.go` compare only `Participant.Thread`.
That is now the current provider child, so leaving those comparisons unchanged
would miss browser Stop for bound workers.

The accepted design explicitly requires returning a directly related Stop
boundary before widening files. Requested minimal extension: those two owning
maintenance files and nearest tests may match the exact frozen original key or
current thread, refuse ambiguity, and suppress the same captured current actor.
No web/UI, roster or public resolver change is needed. Neither production file
has been edited pending release. Earlier same-schema admission also decodes
locally; the operator bridge must respect the documented corrected-reader
constraint. No broad owner-routing refactor is proposed.

Root scope requests `c3261fed-fb08-4e64-b205-e1a5d81a681d`,
`c1c37140-24cf-4e27-b184-4f4d759e45bd`, and
`c38082a2-b71c-4535-be87-4a0f72702c8b` were definitively refused busy before
delivery. Architect clarifications `f9202b2e-f726-41af-a586-d5d58950cce7` and
`c97728c8-a0e3-48ce-82ee-632ee0cbb279` likewise were refused busy. No release is
inferred from those failures. The two added technical operations paragraphs in
`docs/workspace-updates.md` are settled and await the root's required writing pass.

## Focused check results

From DW `portal/`, repository Nix environment, disposable fake native transport:

```sh
nix develop .. --command go test -mod=readonly ./internal/maintenance ./cmd/workspace-portal \
  -run '^(TestBoundParticipant|TestLegacy|TestCancel|TestPrivate|TestMaintenance(Bound|Frozen|Inventory|Prepare|Cooperative|Deadline|Resume|StopAnd|Independent|Terminal|Recovery|Cancellation))' \
  -count=1
```

Session 67518 completed: internal maintenance passed (0.528 seconds); command
package failed (13.102 seconds). Findings were new fixture issues and an
unnecessary added check on the existing read-only terminal-restoration projection.
The projection's original checks were restored; terminal sync still validates
the binding. Fixtures now use the correct worker invocation, valid retirement
project identity, exclude a parent from its own descendants, and isolate the
failed member when asserting no effect on that participant. Effects on an
unaffected lead are not incorrectly prohibited.

The affected main-package retry was:

```sh
nix develop .. --command go test -mod=readonly ./cmd/workspace-portal \
  -run '^TestMaintenance(TerminalRestorationRejectsRecreatedSession|FrozenBinding|Bound)' -count=1
```

Session 11316 completed in 1.871 seconds, with all selected cases passing except
the socket-drift test attempting to persist its deliberately malformed proof.
That case now asserts the intended pre-effect identity refusal without attempting
to save invalid private state. Only that remaining case was rerun:

```sh
nix develop .. --command go test -mod=readonly ./cmd/workspace-portal \
  -run '^TestMaintenanceFrozenBindingRefusesDriftBeforeEffects/socket$' -count=1
```

Session 2063 passed, exit 0, 0.117 seconds. No all-green aggregate is claimed;
unchanged passing scopes are reused for their actual coverage. Nix waiting and
shell setup are not included in Go durations. Formatting sessions 74749, 54262,
26204 and 48551 completed; all owned tool/check handles are joined.

Coverage includes mixed-provider bound lead/member inventory, idle originals,
active current capture, unknown/duplicate/unfinished refusal, original-member
removal/retirement, tracking/binding incarnation and provider/revision/thread/
socket drift, repeated current-thread pause and cancellation continuation,
stable uncertain receipt recovery, original-root/current-thread recovery state,
independent idle member protection, bound/idle/stopped/drifted terminal sync,
destination epoch with unchanged frozen binding, private proof completeness and
zero-revision presence, old strict-reader rejection, and existing legacy checks.
Original-ID Stop needs its additional meaningful regression after scope release.

`git diff --check` passes. Current blobs, in file order:

| File | Blob |
| --- | --- |
| `docs/workspace-updates.md` | `74b8fa92645cc030871eba95d449bff959729d63` |
| `portal/cmd/workspace-portal/maintenance_control.go` | `6d779c0409df309771374187640ae31476e0faf4` |
| `portal/cmd/workspace-portal/maintenance_inventory_test.go` | `97684dfeb840427dd75be73868c6b9f6d9bc9226` |
| `portal/cmd/workspace-portal/maintenance_pause.go` | `d67088bb943a2df63791c74df888b991fb98ce4f` |
| `portal/internal/maintenance/controller_test.go` | `ee64d8e0ab0542de0167bfcf07b0c722a69db056` |
| `portal/internal/maintenance/store.go` | `7775e3e00a07c7afbc5b2f0f0bf425661552750d` |
| `portal/internal/maintenance/types.go` | `53336f5c27289c10f7fbcdb7ba6220d571ef7264` |

The large majority of the delta is disposable coverage through the actual
execution resolver, authority, roster, native-client and private-journal seams.
No additional live inventory, model/provider operation, probe, build, CI query,
browser/native integration, lifecycle or cleanup action was performed.

Next: root releases the two-file Stop extension and writing pass; owner completes
its focused Stop checks, then uses the already assigned commit/publication window.
One substantive commit must follow literal da3738; deployed history is not rewritten.
Independent review and the separate operator entry/cutover remain root-owned.
