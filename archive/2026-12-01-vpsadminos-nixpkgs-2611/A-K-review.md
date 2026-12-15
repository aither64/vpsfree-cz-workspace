# Package A / K review material

K is committed and clean, ready for lead acceptance. This is the third logical
owner in an unfinished ten-owner replay; it is not the final branch review or
publication packet. Lead owns acceptance and independent review invocation.

## Exact source and history

- Fresh base: `ddd301fc2c87263675d8ca02fb760d25e6618625`.
- H: `d93d4f2524f451690151fc235808f150acf2ad66`.
- G / K parent: `3d381794a6db6cbac3aa49755432796dbc3db6fb`.
- K: `562b628d08d8ad2290ef90c8722fd3846061ed4a`.
- K tree: `0d7d61a18d88e7df35dd7efca7d9d067b5d8a2c0`.
- Old K owner: `29590d3c5675ba963d82fa34a91651917ca2d464`.
- Author/date retained: Jakub Skokan, `2026-12-01T12:39:25+01:00`.
- Subject: `linux: retain GCC 16 kernel and livepatch build identities (v10)`.
- Original development history v1–v9 is retained; v10 explains the reconciled
  recipe/source/catalog behavior. No trailing repair commit was added.

This is an intentional reconciled successor, not a patch-equivalent transplant.
Old patch ID is `35163afe5b9861142d92adb89b70181d51509c33`; new patch ID is
`4ebafa4528c508ea053c054525fb899f4d28a742`. The saved range-diff records this
replacement. Earlier callable compatibility and common producer/kernel edits
are superseded by staging's immutable build architecture and strict static
declarations. The accepted matrix proves effective identities separately.

The detached replay head is K. The existing final feature/remote feature and
pre-d0fc backup still retain39f; pre-ddd backup retains5c1e; origin/staging
remainsddd. No published or default ref changed. Worktree/index are clean and
there are no unmerged entries. The committed tree and all21 source hashes are
exactly those tested before commit; lock SHA256 remains
`e32b2eeaa43a35fa1e0c40e22ef24fdcd3333f1d4975b34fb848a235dc102354`.

**NO MIGRATIONS in K:** this owner changes Nix input/build construction, catalog
binding, fixtures, inspector tests and technical documentation. It adds no
database migration or persisted-state conversion. The whole ten-owner history
and migration inventory must still be completed after the remaining replay.

## Resulting behavior and review boundaries

Linux6.12.113/48 gain immutable retained-39f revision2 with literal3fdd pins.
The full content-addressed historical flake supplies exact34p, its own nested
input graph, configured system and producer recipe. An attr-only extension
attaches the incoming kernelBuild interface without changing drv/output paths.
Public livepatch selection uses revision2; staging build1 remains intact.

Release113.1/.2 resolve target-specific imports/functions at import time. For
retained48 only, the adapter replaces the current unit's batch with the frozen
batch; compatibility, qualification and docs retain their current objects.
Staging's validate-all/filter/strict catalog pipeline stays unchanged. In
particular, the newer qualification topology, readiness, manager and health
checks remain current. The seventh113 release is rederived on retained70ed and
requires fresh inspection/capture/qualification.

The root lock adds only the retained source and its exact frozen nested closure
to the accepted H/G union. All previous nodes/edges remain unchanged. Normal
lock tooling generated the installed lock; no broad manual lock replacement
was used. Build1/shared Linux default, generic/manual, livepatch producer,
normalizer and48 batch bytes equalddd. There is no retained input edge in the
build1 construction covered by the static proof and matrix.

## Complete K path scope

All modes are100644. Seven files are added; the other14 are modified. Total:
21 files,1,312 insertions,128 deletions.

| Path | Status | Added | Removed |
| --- | --- | ---: | ---: |
| docs/os/kernel-updates.md | M | 24 | 0 |
| docs/os/livepatches/6.12.113.md | M | 86 | 15 |
| docs/os/livepatches/process.md | M | 28 | 1 |
| flake.lock | M | 162 | 1 |
| flake.nix | M | 2 | 0 |
| nix/flake/outputs.nix | M | 52 | 14 |
| os/livepatches/6.12.113-current-target.nix | A | 46 | 0 |
| os/livepatches/batches/6.12.113/1/default.nix | M | 53 | 35 |
| os/livepatches/batches/6.12.113/2/default.nix | M | 87 | 3 |
| os/modules/services/livepatches/default.nix | M | 41 | 13 |
| os/packages/linux/catalog/6.12.113.nix | M | 15 | 0 |
| os/packages/linux/catalog/6.12.48.nix | M | 14 | 0 |
| os/packages/linux/packages.nix | M | 32 | 4 |
| os/packages/linux/recipes/retained-39f/catalog.nix | A | 45 | 0 |
| os/packages/linux/recipes/retained-39f/default.nix | A | 31 | 0 |
| os/packages/linux/recipes/retained-39f/environment.nix | A | 32 | 0 |
| os/packages/linux/recipes/retained-39f/policy.json | A | 12 | 0 |
| os/packages/livepatch-module/tests/eval.nix | M | 471 | 42 |
| os/packages/livepatch-module/tests/fixtures/preparation.patch | A | 10 | 0 |
| os/packages/livepatch-module/tests/retained-catalog.nix | A | 48 | 0 |
| os/packages/livepatch-module/tests/test_inspect.py | M | 21 | 0 |

## Verification and receipts

All raw receipts below are under the final worktree's ignored
`.gems/a-refresh-20261210/`. `owner-03.accepted.json` is the implementer's
postcommit inspection receipt; its explicit state is ready for lead acceptance.

| Evidence | Bytes | SHA256 |
| --- | ---: | --- |
| ddd-matrix-3.run.status.json | 4937 | 035b395c8c494f9e32b420ad0855e515b0caed9e56b2ac01d0a7ce8756a081ce |
| ddd-matrix-3.run.candidate-comparison.json | 89697 | 4b19daf8ad0314b235d483001b81ec44e1dbc10360a7ce3b557eb35beb4cc432 |
| ddd-matrix-3.run.guest-comparison.json | 670 | daa61c77284515db9176e353e0673d78d64e897ed93c0948c108b25e8ae9550e |
| ddd-matrix-3.run.candidate.stdout | 247156 | 36b85bde9a8bae5140e15a728d7a14b275570304cbc012d036392f815a339888 |
| ddd-matrix-3.run.guests.stdout | 45322 | 25e070345332a6a5d80adeaab134b57123e2277857569b21db0e6425267a5eb3 |
| ddd-matrix-3.consumption.json | 7913 | 769da2f2601dfc589470d383e3c71754470e9890cadf9143e06008520844861c |
| owner-03.commit-1.status.json | 715 | 6c383568d41da2a1b61e06bc8ff03efaf62470c13a5a8a73fc25587197228b91 |
| owner-03.accepted.json | 13574 | 2e9f3903957cd06b2a448adaa5ae84a12f6405260f06a00b1c663e655917b4e6 |
| owner-03.range-diff.txt | 197 | 8b43527f054ae65337dcec97347c6c33100fa04c24c6313b4a849efb8d35f0c0 |

Packet3's frozen source JSON records the exact argv/options. It ran once:
candidate child3008711 passed0/57,893ms, then guests child3022765
passed0/245,879ms. Wrapper passed0/304,851ms; both children are joined and
stillRunning is null. Lead's separately reported watcher duration286s remains
attributed to that clock. The immutable fresh ddd JSON and d0fc→ddd comparison
were reused without another evaluation/comparison.

Candidate comparison passes all seven old rows and eight build1 graphs, source
context/NAR/nested pins and explicit declaration-sidecar rules. Retained48 has
20 imports, digest656651ab1bcb and module lp_61248_1_656651ab1bcb, producer
lazk→gppx, and manifest5b8e4adf. Captured hashes/requisites stay bound as oracles;
these checks did not recompute product bytes. New113.7 is separately rederived.

Guest projection passes stable, stable-impermanence,26.11,
26.11-impermanence,unstable and unstable-impermanence, including aliases,
modules/images/generated locks and complete source graphs. Stable/26.11 use
exact4d32; unstable remainsf13cc. No selected guest host3fdd/c888 leakage is
accepted. Guest stderr contains the exact4d32 declared-source Git-cache unpack
label; offline flags do not independently prove zero intrinsic source transfer.

The focused pure adapter fixture passed0/790ms and proves retained20/build1-27,
only-batch replacement, current qualification/docs object identity, all other
units/order unchanged and wrong-source refusal. Relevant format/parse/static
checks passed. Earlier unchanged inspector19/19 and discover-selector PASS
are retained at their recorded scope. Normal staged hooks passed0/4,211ms.
The actual commit passed0/5,646ms with Nixfmt, KernelEntryCorrectness and all
commit-message hooks. TextWidth warnings are advisory; all lines satisfy the
repository80-character ceiling. No hook bypass or ambient installation occurred.

## Remaining limits and next dependency

- Matrix1's source-transport failure and matrix2's genuine48 identity drift
  remain failed receipts. Their outputs were preserved.
- Old j26 missing availability and the three historical48 dependency NAR
  mismatches remain disclosed. Full129 historical NAR equality was not required
  by the accepted public module identity invariant.
- Canonical56d6 construction→b5nw, historical59jk registration provenance and
  current localnull remain separate values. No additional old-store query ran.
- Matrix/guest assertions tested the frozen staged K tree on G; exact source,
  lock and tree continuity is recorded through commit. This does not transfer
  final-head realization, runtime or qualification status.
- The usage-only ci-tool-closure exit2 stays deferred to the first admitted
  post-review normal check that realizes the exact candidate bundle. Bind final
  head, bundle drv/output and both arguments, and require PASS before workflow
  acceptance/publication.
- Final candidate realization/substitution must reproduce the required
  producer/module/content identities, then freshly strict-inspect, capture and
  qualify against its actual selected kernel. No old qualification transfers.
- Remaining logical owners, complete-history/migration review and independent
  final review are pending. No build, VM, CI, push or publication ran here.

The technical docs stay with their owning kernel/release/process subjects.
Temporary commands, hashes, failures and review state stay in these session
records. The main lead retains user-facing prose reconciliation and final
review invocation.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
