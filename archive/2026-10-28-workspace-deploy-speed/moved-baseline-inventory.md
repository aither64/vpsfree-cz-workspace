# Moved workspace baseline inventory

Read-only baseline checkpoint after fresh SSH default fetches on 2026-10-29. No rebase, source edit, dependency update, test, native command or profile/home migration ran. All four registered feature worktrees remain clean at their preserved heads. Shared checkout remains on master; its unrelated dirty records/index were not changed.

Session identity: `dev-session current` from tracking cwd returned `2026-10-28-workspace-deploy-speed`; both DEV_SESSION markers absent, trusted thread binding matches. Retained implementer0 Sol/xhigh/workspace_write; live same-session roster checked.

| Repository | Old feature base | Preserved head | Fresh default | Feature/upstream commits |
| --- | --- | --- | --- | --- |
| codex-web | `58300182763a01de7248ddf7c6cb9a4f0c6216cb` | `b7940de051e56a2d98f109bc8149544312bc21ba` | `f6f4a187509b3bebfc81585c535be856eaab0d04` | 3/2 |
| dev-workspace | `d0e4318cb1872feb69f3109f032870c310f14bdf` | `55b878732f1b713173b1d22a67d86ba122f41133` | `cc0d452a0653a112c8a013492c1734d9554bb909` | 7/2 |
| workspace | `668291226733ffdb18fe94588078994af02a8594` | `668291226733ffdb18fe94588078994af02a8594` | `5fc7000f8a5fd1aa1f60c9731cbbb4b8c59a2e13` | 0/19 |
| vpsfree-cz-configuration | `2d6837f0b9582bbd812ecccf6cd59b5685029e0a` | `2d6837f0b9582bbd812ecccf6cd59b5685029e0a` | `584691d9b96ce1555a5787a0a1d999eeb528811f` | 0/5 |

All old bases remain ancestors of the respective exact new defaults; feature/default merge bases are exactly the recorded old bases. No unknown migration ancestry is inferred. Full trees, registered and preservation refs, ordered series, binary feature/upstream patches, pin files and complete lock graphs are in [before.json](moved-baseline-20261029/before.json) and [inventory.json](moved-baseline-20261029/inventory.json). New preservation refs are named `2026-10-28-workspace-deploy-speed-before-moved-baseline-<oldhead8>` in each repository; all earlier review/failure refs remain.

## codex-web

Fresh upstream series:

```text
ba8dfdd27daa7ab3f4350f7a2627984b6b7f84cf codex: support prompted naming and state upgrades with 0.165
f6f4a187509b3bebfc81585c535be856eaab0d04 test: wait for asynchronous upload recovery
```

Feature series:

```text
792c3b09c7f6901a415ca8920b70cd1a46beddb9 codex: add durable steering for an exact active turn
2ee1e8cf3df10b74ab753ed5f99b23585d71667a codex: preserve structured RPC error data
b7940de051e56a2d98f109bc8149544312bc21ba codex: retain ordered observer events across write freeze
```

Exact source path overlap:

- `docs/reference.md`

Upstream changed paths are recorded completely in inventory.json; unchanged source has not been equated across the new baseline.

## dev-workspace

Fresh upstream series:

```text
7d1163585a51da684be0f5cdd500a64822165839 codex: isolate workspace state and select native 0.165
cc0d452a0653a112c8a013492c1734d9554bb909 portal: read timing for verified idle conversations
```

Feature series:

```text
bad9d57bb2e2d54634247947d5834dabc934db45 portal: cancel ordinary requests during shutdown
7ce7fae642873ae26c17c29697efc682d6d0eb98 deps: select the final Codex maintenance client
9f1b22c976b21a5c9bafb994c2b832f2e6d7c504 host: add package switch decision and timing diagnostics
70448b7d419c195a35b0510210141a2eec79c0f3 maintenance: retain active turns through workspace updates
7872df6d9634a4742261a064306f47bcedfe8744 portal: show workspace update progress and cancellation
c97b07909185441f72fa9d79150fd3956e20632d test: cover native maintenance wait and drain
55b878732f1b713173b1d22a67d86ba122f41133 test: add production workspace maintenance VM acceptance
```

Exact source path overlap:

- `docs/workspace-portal.md`
- `flake.lock`
- `flake.nix`
- `libexec/dev-session`
- `libexec/workspace-coordination-host.rb`
- `libexec/workspace-host`
- `nix/workspace-portal.nix`
- `portal/go.mod`
- `portal/go.sum`
- `test/workspace_host/archive_recovery_test.rb`

Upstream changed paths are recorded completely in inventory.json; unchanged source has not been equated across the new baseline.

## workspace

Fresh upstream series:

```text
19d702e3111bf46c6754afa193e93cd70b03d913 Plan IncusOS container compatibility assessment
b407da0a9416ed96bee691d002377570ea90afee workspace: define approved cooperation between session leads
c4c6c95a718e1eee2b89fda5583cd601a1042c64 inputs: select approved session communication runtime
5890b00b785b77ec8d13780f1d224971d1032398 workspace: archive 2026-10-28-observer-progress-guidance
9d35428a8c8f82bf5f51aaf3adf23d2b338542f0 Select runtime with native watcher archive shutdown fix
4357d3cc1b60f753d08f15828ea4f344380b3302 workspace: archive 2026-10-28-incusos-compatibility-assessment
4a3a9bd39fd244de49665853535fc87d5e8373e5 workspace: archive 2026-10-28-cross-session-messaging
b2ec9dfd72c5341dfbb0721c463f8b193031adfb workspace: archive 2026-10-28-archive-native-watchers
c2bfb715fd7b0d0c2ba6a75d24625a2910944d2f Select lazy session directory browsing runtime
a68afaabc3183d2a08915181a9abe2bfebd76911 Track portal timing and message submission repair
9b4dd2d3db69432de9db8b4a39f2d39abcf850ee workspace: archive 2026-10-28-files-tab-limit-diagnosis
e52def60358f0a84ecb8a31d490aa09cbf59edac Record private portal Codex migration implementation
5e267d26a3c99e94a616f0c2a0f29e2ef34eeab8 Fix interrupted portal home migration recovery
abe63598915ffa30a75d8976500761ca30ab5495 Preserve source lock metadata during migration retries
cf92beac0481e30aebe26dbc0dd726ffad51679c Wait for stock CLI clients before portal migration
8d15118c974ce1ab9c4522150696e22e5d703b01 Record detached portal migration handoff
867320a0e581206127a8f46cdeab82504d7cdf31 Preserve source home during selected-package migration admission
0560c7569d67d4c1eb507641c43671e69f2630c8 Preserve packaged tools in portal migration recovery
5fc7000f8a5fd1aa1f60c9731cbbb4b8c59a2e13 workspace: select private Codex state and native 0.165
```

Feature series:

```text
(empty)
```

Exact source path overlap:

None.

Upstream changed paths are recorded completely in inventory.json; unchanged source has not been equated across the new baseline.

## vpsfree-cz-configuration

Fresh upstream series:

```text
e2a69b9c89fb0ec99dad88db1ecc0e96ecde039a inputs: set devWorkspace to 2caa9419
7c999104833e8cf2dd8ac779a9e8e51876fb7d85 inputs: set devWorkspace to 76c9ad4f
7a254c88b0b54a32300a319b3e4ed32936d9b004 inputs: set devWorkspace to d0e4318c
5ff05a8888b7f52f13376d2f4fb6184be18c66c4 inputs: set devWorkspace to cc0d452a
584691d9b96ce1555a5787a0a1d999eeb528811f aitherdev: use the portal's private provider credential
```

Feature series:

```text
(empty)
```

Exact source path overlap:

None.

Upstream changed paths are recorded completely in inventory.json; unchanged source has not been equated across the new baseline.

## Dependency observations and proposed sequence

Old runtime selects client `b7940de051e56a2d98f109bc8149544312bc21ba`, Go pseudo-version `v0.0.0-20261028232558-b7940de051e5`, and llm-agents `ea188d2f072e0ec8d5b71245e228803672801a22` (historical native 0.164). Fresh runtime default selects client `f6f4a187509b3bebfc81585c535be856eaab0d04` and llm-agents `91ff550fe42d4dd51dcf8b6bad87a0134fe7f314` (upstream native 0.165 selection). Replaying the old final-pin commit verbatim would conflict with that selection; do not resolve it by restoring old inputs.

Fresh workspace graph retains extension `767dfd587e346168e1443e65ccdb67ce748f3fe3`, selects nested runtime `cc0d452a0653a112c8a013492c1734d9554bb909`, client f6f4 and llm-agents91ff. Configuration selects the same runtime/client; both runtime-packaged and direct system llm-agents use91ff (their distinct lock nodes remain distinct). The workspace/config feature branches have no own commits and need only ordinary no-feature rebases to exact defaults after assessment approval.

Proposed dependent sequence for lead/architect disposition: rebase the three provider commits onto exact f6f4; preserve new prompted naming/state-upgrade support; run affected quick checks and obtain explicit feature-publication disposition. Then rebase seven runtime groups onto exact cc0 while routing host/docs overlap and final-pin conflict through owners. Regenerate one final client pin stream using standard go get/tidy + scoped flake update + fresh vendor modules-only probe/final realization against the published rebased provider. Preserve every non-client node from cc0, especially native0.165/private-home behavior; do not carry the old0.164 graph. No local provider path or invented pseudo-version/hash. No provider push or generated pin mutation is authorized at this checkpoint.

Architect assessment is pending. The historical0.164 unseen-successor/admission safety block remains evidence about that version. No native0.165 safety or acceptance conclusion follows from version text or this rebase. Deployment approval remains withdrawn and integration unapproved. Native/HUP/VM/build/profile migration/reservation/lifecycle actions remain held.

Stable session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/

## Completed provider and no-feature adaptation

Client `b193883a5ea6694231cece42f78e05d29e2c31b0` / tree `8674c76db0026d0d0b35307efb7dd481ce786ec6` is published to the existing feature branch over SSH with the exact old b794 lease. Fresh remote master stayed f6f4. Three range-diff entries are equal; aggregate feature/upstream-delta patch IDs match old/new, including combined documentation. All feature source blobs outside the overlapping reference are unchanged. [Mapping](moved-baseline-20261029/client-rebase.json), [range-diff](moved-baseline-20261029/client-rebase.range-diff), [remote proof](moved-baseline-20261029/provider-remote.json).

Focused provider batch passed exit0 in54.807s through a fresh catalog Luna/low full_access/never utility: all-package compile;61 top-level tests (384 PASS records including subtests), normal7.767s and race20.472s; upstream upload browser46PASS; whitespace. Exact commands/counts [summary](moved-baseline-20261029/provider-quick-summary.json), full `/tmp/workspace-provider-rebase-b193883a-0a6145f8.*`. First launcher lacked gcc and failed compile before tests; [cause and retained failure](moved-baseline-20261029/provider-check-launcher-failure.md). No test coverage is claimed for that failed launcher.

Existing generic GitHub [Check40922588539](https://github.com/aither64/codex-web/actions/runs/40922588539) succeeded at exactb193. Old branch runs were already completed/success; no superseded active run needed cancellation. Current/completed/other-branch runs were not canceled. [CI proof](moved-baseline-20261029/provider-ci.json).

Workspace feature advanced by ordinary fast-forward to exact5fc7000f8a5fd1aa1f60c9731cbbb4b8c59a2e13/tree3aa2b2458bfd379804d9e0bc1fbd9b751e76819a; configuration to exact584691d9b96ce1555a5787a0a1d999eeb528811f/tree340821d1d5580c431c7bcfe1fa6239fda9ff398d. Both clean, no feature commits or default diff. [Proof](moved-baseline-20261029/no-feature-final.json). This did not mutate shared master or perform an archive/lifecycle action; upstream tracking content moved only as ordinary Git source changes in the dedicated workspace worktree.

Runtime chronological rebase completed atd8cfe7a906cb0804032a3873fea06865b28a3023/treee3e94b3fe783b7a2715f549a4f51e1ce22fdedc8 oncc0. The old7ce7 pin was explicitly dropped as superseded, preservingcc0 inputs. Only core host run_codex conflict was owner2-resolved per design; before/after/stage snapshots retained. All other retained range entries are equal. [Source mapping](moved-baseline-20261029/runtime-rebase.json), [range-diff](moved-baseline-20261029/runtime-rebase.range-diff), [author resolution](moved-baseline-20261029/runtime-owner2-host-resolution.patch). Whole flake.nix differs fromcc0 only by its existing VM-check export at that checkpoint; its dependency declarations, full flake.lock/go.mod/go.sum and vendorHash remainedcc0 before regeneration. No whole-tree equivalence across the substantive new baseline is claimed. Owner2 owns separate bounded diagnostics/regressions/docs; later pins/fixture/VM changes need final combined mapping/check/review.

## Generated final pin and fixture prerequisite

Published provider b193 was consumed by standard `nix flake update codex-web`, `nix develop --command go -C portal get github.com/aither64/codex-web@b193883a5ea6694231cece42f78e05d29e2c31b0`, and `go -C portal mod tidy`. Actual generated pseudo-version is `v0.0.0-20261029172537-b193883a5ea6`, narHash `sha256-KGY9ROmZeAcusQEdV3CyRmFVlgxxcsCpF1AhRQPLYus=`. Exactly the codex-web lock node changed; every other cc0 lock node, especially llm-agents91ff/native0.165, remains identical.

A fresh Luna/low watcher ran the modules-only fakehash probe: actual exit1 in17.980s, expected outputHash mismatch returning `sha256-HCCMl6ojoM4NwKTigDbW0bxK8WQJNdr/FVcx3NAnmP8=`. Separate new watcher realized the declared final goModules output with actual exit0 in2.766s. Artifacts `/tmp/workspace-moved-pin-probe-b193883a-f2aa09f6.*` and `/tmp/workspace-moved-pin-final-b193883a-58482c9a.*` preserve separate status/source identities. This is a fresh dependency derivation proof, not product/native build evidence. Generated pin commit `ab62a63115b71ca19a3e6dec15cef1dd00fb3f67` touches only the five reserved paths; nix/workspace-portal.nix changes only vendorHash. [Pin diff](moved-baseline-20261029/final-pin.patch), [before identity](moved-baseline-20261029/final-pin-before.json).

Fixture-only commit `25355ff8feea3bf62bf6c144024fec45fe9daa9f` binds executable exact-version guard, actor manifest, RuntimeAuthority, tmux listing and portal Config to one constant0.165.0. Five native cases and every behavioral assertion remain. Historical0.164 source comments and failed-run evidence are not relabeled as0.165 proof. [Exact diff](moved-baseline-20261029/native-0165-prerequisite.patch).

The existing non-native actual portal/owner setup smoke passed0.152s, race1.358s; all-package tagged compile-only and whitespace passed. Actual wrapper exit0 in67.322s, `/tmp/workspace-moved-fixture-quick-cc0-a691a2fa.{log,status,elapsed,source}`; no native executable, including --version, was run. This known quick check was launched inline; when compilation exceeded a minute the existing parent tool handle was retained with bounded monitoring rather than relaunching or transferring an unavailable handle. Pin checker and its existing rejection fixtures passed.

Owner2's dirty source/test/docs remained unstaged and unchanged by owner0 commits; owner1's separate VM followup d4cc81fd preceded the pin. Pin/followup consolidation remains pending all source-owner clean releases. Evaluation snapshots are labeled for their actual dirty source and do not certify the final future head. [Owner0 commit identities](moved-baseline-20261029/owner0-committed.json). No runtime feature publication, native/HUP/VM execution, product build, live profile/home migration, deployment, integration, reservation or lifecycle action occurred.

## Final clean head, consolidated history and completed checks

Final runtime `358c64ce22c8f3f3a65714604257a32cdf709c27`, tree `8e09834ce5812d62d8947f48ddf37ebba5857d31`, exactbasecc0. Ordinary no-autostash/no-update-refs interactive fold completed with normal hooks, no conflict/source surgery: finalpinb6d4 once, host708 in corec8ee, fixture25355 in native07dc, VMd4 in final358. Prefold708 preserved, exact whole tree equal/empty ordinarydiff. Seven groups/fullmapping/complete87file+15821/-86 feature diff and31file+430/-129 oldreviewed55 delta saved under moved-baseline-20261029. All four worktrees clean; providerb193 published/CIgreen, workspace/config exact5fc/584 with noowncontent, runtimeunpublished.

Final exact358 checks complete. First wrapper /tmp/workspace-moved-final-358c64ce-1a7c95bf actualexit1/61.624s retains passed all17package compile surfaces (16testpackages+userstate nofiles) for both ordinary and live_switch_integration tags, and selected race3root tests/21PASS records including subtests: cmd1.227s/web7.177s. It then stopped on owner0 standaloneNode launcher error before browserexecution; error and actualexit remain intact. Corrected remaining-only /tmp/workspace-moved-remaining-358c64ce-d79bd6a3 actualexit0/121.830s ran established Go TestRetainedOpenInputBrowser with PORTAL_BROWSER_TEST=1+actual locked NixPlaywright. Four real browser leaves PASS: Chromiumaccepted21.71s/unknown19.70s, Firefoxaccepted28.15s/unknown26.00s; package95.608s. Expected accepted202/unknown409 receipts and idle-timing reads exercised through disposableTLS/fakeRPCfixture. Pincontracts, exactfinal declared goModules realization and whitespace thenexit0. Freshwatcherperbatch, no passing checkrepeated, exacthead/tree/trackedinventory+fivepinsidentical. [Machine-readable command/count/results](moved-baseline-20261029/final-check-summary.json), [runner cause](moved-baseline-20261029/browser-runner-failure.md), [final realized module path/NAR/deriver](moved-baseline-20261029/final-modules-path-info.json). Full logs/status/elapsed/source/owner artifacts at those two prefixes. No test/check/watch process remains owned or active; no nativebinaryexecuted.

[Final review packet](moved-baseline-review.md) contains fullseries, generatedpin disposition, semantic routing, author-source reuse proof, projectdocs/skills/actualconsumers and migrationprovenance. [Clean evaluatedsource/fullgraph/actualmodulebinding](moved-baseline-20261029/final-evaluation.json). No product/nativebuild claim: raw0.165 file read-only hash647b0157e6472a793e0a0bd45bc44ef8ade673b6d8f3db4118260acda4976652; assemblyevaluated/absent. Catalogunchanged049042aa/62680bytes. Source-recipe0.165 admission gap remains SOURCE-PERMITTED/NOTREADY perdesign2499+, no executable/HUPreproduction claimed. Original0.164 failures/diagnostic unchanged. Lead owns affected review assignment; no runtimepush/native/HUP/VM/deploy/integration/reservation/lifecycle. Session remainsopen.

## Metadata-only successor after independent review

Lead accepted the sole Advisory and released a native owning-commit message
correction. Reviewed358 is retained by reviewed-moved-358c64ce ref. Final clean
head `fc7c6a05be304dccc86dd976a5d573e6ba72368c` / exact same tree
`8e09834ce5812d62d8947f48ddf37ebba5857d31`; ordinarydiffempty, all seven matching
commit trees equal. First five hashes unchanged; native07dc→ab33 and descendant
VM358c→fc7c only. Message now describes selected exact0.165 recipe and explicitly
makes no native acceptance claim. All source, historical0.164 comments/records,
pins, graphs and migration provenance unchanged. Original358 review/check/run/
evaluation receipts preserved; existing source checks remain applicable to
identical bytes, no new-head Nix evaluation/build claim. No source edits/checks/
publication/native/VM/lifecycle action. [Exact final successor/body/mapping and
limits](moved-baseline-metadata-successor.md). Lead direct inspection next;
no reviewer rerun. Admission blocker/deployment/integration holds unchanged.
