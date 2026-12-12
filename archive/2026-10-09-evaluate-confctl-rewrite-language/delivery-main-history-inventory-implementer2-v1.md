# MAIN history inventory for consolidation preparation

Read-only preparation by implementer2; no consolidation decision or independent
acceptance. Message ID: imp2-main-inventory-da1f1d15-e9b7-4a98-ba10-6c484f479d34.

## Exact boundary and complete data

`cc40679d267165aecfa569128438bb55fe910268..9a5bb490f5c6d3afb678896b12c01dec281cddf7`
is a linear single-parent range of **49 commits / 888 per-path delta events**.
The selected final tree is `8bff896297e475315826c34b1719e8e5c364e5f5`.
Local `origin/master` was cc40679; no fetch was performed. Net delta: 601 paths,
598 additions and three modifications (README.md, docs/flake-inputs.md, flake.nix),
109665 insertions. There are 42 paths added and subsequently deleted in the range.

[Complete inventory](delivery-main-history-inventory-implementer2-v1.json) contains
all49 exact commit headers/messages, parent/tree/author/committer fields in their
raw commit strings, every path's old/new modes and full blob IDs, status and
numstat, complete touch histories, transient paths and net per-path deltas.
It also retains the caller-search evidence summarized below. Raw argv, native
statuses and stdout/stderr: `/tmp/2026-10-09-confctl-main-history-inventory-implementer2-v1/commands/`.
Only immutable canonical Git objects and their disposable regular-file export
were studied. Imp3 MAIN WIP and other owners' worktrees were not read as source.
Later deploy/tooling/wiring commits are outside this fixed boundary and need a
final refresh after assembly.

**Retention boundary:** preserve exact public SDK source/object
`719363dbce6d360db0eccbab6a694e026015d0c4` (#8) and retained references. The lead
states current configuration consumes that SDK revision; this inventory does not
re-pin it. It remains reachable from50 local refs containing it; no ref currently
points exactly at it. This observation does not authorize creating, deleting or
rewriting any ref. A newly consolidated lineage must keep that consumed object
available through retained refs. Earlier review is evidence, not a reason to
retain every intermediate commit in the final implementation series.

## Candidate consolidation streams, for architect/lead decisions

| Existing commits | Factual relationship and candidate boundary |
| --- | --- |
| #3 prototype, #5 registry, #6 module promotion | #6 deletes37 experiment-local paths and adds their root-module successors. These are implementation-layout iterations, not three final parallel source trees. Final package inputs/imports and SDK boundary must survive any consolidation. |
| #7 executable declarations, #8 native configuration, #9 site extraction | #9 deletes five root site/registry paths introduced by #6; site execution is external afterward. Historical bundled-site frames could be collapsed in a new lineage, while the exact consumed #8 object remains retained. |
| #10 input reads, #11 updates, #12 codec, #13 setter, #14 setter dispatch | Private preparation and later availability edits touch the same input/CLI/log consumers. They are candidates for coherent final input units; preserving codec licenses, exact state data and real Git/partial-write effects is independent of retaining intermediate unavailable states. |
| #16 local readers, #17 remote/unified readers, #19 listing, #23 ordered decoder, #40 warnings | #40 modifies warning signatures and their existing consumer sites rather than adding another reader. Place those corrections with their actual reader/core owners (table below); #23's decoder is consumed by later build/comparison code. |
| #20 Git log options, #21 raw metadata, #22 pager, #24 private comparison, #25/#26 native pager, #44 public comparison | These are staged dependencies and final composition, not independent user commands. #25 extracts inherited child ownership from SSH; #26 remains consumed by Basic fallback. Avoid deleting shared process/input providers while consolidating private/public comparison staging. |
| #27 live viewport, #28 family bars, #29 measure binding, #30 native live terminal | #29 adds a width adapter for #28 over #22's pinned text measurement. Current production reachability is absent at this snapshot (below), making the group a concrete unused-capability candidate under the delivery reset; no removal is selected here. |
| #31 shared input readiness | Extraction changes #26 Basic and adds input_wait_linux.go. It is also called by the reached #39 gen-data prompt; it is not part of the unused live-terminal conclusion. |
| #32 G1 projection, #33 formatter correction, #34 consumer tests | #33 changes the existing shared encoder and its SDK contract prose; #34 adds G1/site/Nix tests. Folding corrections/tests into coherent formatter/G1 owners is possible, but the formatter is shared with live SDK/RPC consumers and must not be removed with unused UI. |
| #35 provider, #36 request/clock bindings, #37 private composition, #38/#39 prompt, #43 warning correction, #47 public gen-data | All are now on one reached command path. Private/public staging and warning follow-ups are consolidation candidates; preserve lazy requests, redaction, prompting and fixed-file partial effects. |
| #41 live-log primitive, #42 log/process integration | #42 installs #41 into the ordinary log writer and modifies original captured/process/CLI consumers. Subscriber attachment currently has only test callers, but checked raw logging and process cancellation are active. They are distinct removal/consolidation questions. |
| #45 health, #46 delivery tests, #48 build/status, #49 retention/GC | These already bundle final adapters/dispatch or independent regression coverage. Their content is new capability, not a duplicate dependency pin. Final range may still regroup shared dispatch/docs once the remaining public units arrive. |

No commit has a fixup!/squash! subject. Candidate fixups above follow actual path
and caller relationships, not the spelling of commit subjects or earlier review.
This is not an approved new commit plan.

## Warning/output/process ownership map

Here “owner” means original component/commit, not attribution to an agent from
shared author metadata. Shared CLI/process integration remains imp3-owned by the
lead's assignments; this inventory edits none of it.

| Follow-up | Actual changed owner and original introduction |
| --- | --- |
| #40 `5e0b9a458` | `internal/generation/list.go`: #16 `9f7e5ee42` (Options.Warn, rejected/current warnings); `host.go`: #17 `d2b276da1` (profile warnings/ParseHostList return); `internal/core/generation.go`: #19 `707c56352` (stderr-before-log callback); `compare.go`: #24 `1dd4e02ae` (BuildList warning consumer). Keep the owning tests with each correction. |
| #42 `21bd6dace`, raw log/close errors | `engine.go`, `log.go`, `process.go` originate in #3 `25ddde9bb`, relocated by #6 `44740724f`. Reached per-command chunk capture was added by #15 `bbde13f86`; #42 adds checked owner/cause/close propagation. `live_log.go` itself originates in #41 `e00bcda21`; it is not an old reader file. |
| #42, consumer propagation | `process_ssh.go`/`ssh.go`: #18 `4ce362f69`; `test_connection.go`: #15, with #24 shared confirmation edits; `compare.go`: #24; generation CLI: #19/#40; inputs adapters/log projectors: #10 `26c1a48a2`, #11 `5b4f3e1d4`, #14 `e544c3dfe`; reverse-service `extension.go` and hook-driver: #3/#6/#7/#8. The full per-path history is in the sidecar. |
| #43 `5e3b34ab2` | `internal/gendata/{auth,description,vpsadmin}.go` all originate in #35 `b38782123`; `warning.go`/tests are new. Warning binding constructor wraps #36 `875e1ac54`; current public consumer is #47 `cf4e054b6`. The outer AuthenticationError correction belongs with provider auth; warning propagation must still stop the actual fixed-file command path. |
| #29 `14b180fb3` | Width provider is #22 `916def5d6`'s pager algorithm, adapted for #28 `e763a1e84` family progress. This is one provider with a later consumer binding, not a second serializer/parser or dependency pin. |
| #48 `5bf31e938`, stream environment | `processWithStreamsEnv` extends original process.go after #15/#42; checked processStreams is new build_process.go. Build and #49 GC call it. This belongs with the common process owner and cannot be dropped solely because the generic live viewport is unused. |

Raw targeted owner diffs: commands/owner-warning-delta,
owner-process-delta and owner-provider-warning-delta. They show the actual
signatures/error branches and preserve current semantics for the design owner.

## Prototype, docs and UI consumer facts at the selected tree

| Paths/capability | Actual imports/callers/reference evidence | Consequence for preparation |
| --- | --- | --- |
| experiments/confctl-go/package.nix | flake.nix143 imports it and173 exposes its check. It builds cmd/confctl-go-prototype and cmd/hook-driver; fixture-package.nix8 imports it. | It is still the selected tree's Go package/check entrypoint, not unused merely because its name says prototype. A new normal package must replace/reroute these consumers before removing it. |
| Prototype docs | README.md21/29, docs/flake-inputs.md168, docs/compatibility/commands.md95 link the experiment guide. tests/compat/README.md18/78–84 and real-local/image.nix161 still use prototype package paths/executable. | Documentation/package naming is a repeated stream to reconcile after final assembly. Historical examples are not evidence of new installed acceptance. |
| Former bundled site | #9 deletes cmd/vpsfree-confctl-ext, registry.json and site/*.go. fixtures.md8 still lists site/ as a destination; experiment guide173 names an externally supplied executable for tagged tests. | The old bundled implementation is already absent. External-site test contract and stale destination wording must be distinguished; do not recreate/delete external configuration code. |
| Generic live view/family/native terminal | Exact non-test rg finds only definitions/internal links for ui.OpenLiveView, ui.NewFamilyProgress, newLinuxLiveTerminal; family measurement appears only as a liveTerminal.ProgressOps callback. Tests call these extensively. | No reached production construction was found; potential unused group is internal/ui/live_view*.go, family_progress*.go, family_measure.go and core/live_terminal*.go, with associated tests/notices subject to final consumer refresh. This is static evidence, not deletion approval. |
| Basic/page/prompt | compare.go80 calls newLinuxBasicPager and253 ui.Page; gendata_cli.go45 calls newLinuxGenDataPrompt, whose adapter39 calls ui.NewGenDataPrompt. pager_basic_linux.go206 and gendata_prompt_linux.go use acquireInputWait. | These private-named providers are actual consumers and remain distinct from unused live terminal. |
| SSH live UI | ssh.go161 calls its separate e.sshLive implementation in ssh_live_linux.go. | Generic live UI's lack of consumers does not establish unused SSH UI or permit removing it. |
| Checked log versus subscription | log.go85 calls l.live.Write; Engine.OpenLog calls nativeEngineLog. attachLog has no non-test call site; definitions/internal delegation remain. | Ordinary logging/error propagation is active. Subscriber attachment/viewport wiring may be unused independently. |
| Provider constructors | core/gendata_cli.go19 passes NewVPSAdminWithWarning;46 uses WarningTo. warning constructors delegate to NewVPSAdmin/NewVPSAdminWithBindings. | Earlier constructor/binding paths are still transitively used. Their private visibility alone is not proof they can be deleted. |

Evidence is bounded to the complete exported regular-file tree, using rg with
`--glob '!**/*_test.go'` for production and separate test searches. Exact argv and
normalized file:line matches are in the sidecar. Constructor definitions were
not counted as callers. A package-entrypoint search initially included absent
default.nix (native2); the corrected search uses actual nix/package.nix and
passes. No build/test execution was used to infer reachability.

## Dependency and migration lineage

- No root flake.lock, Gemfile.lock or go.sum delta exists in this range. go.mod
  is introduced at #6 with `go 1.23` and is not subsequently changed. Its earlier
  experiment-local copy was removed in the same module relocation. There is no
  repeated upstream/channel version-pin stream to retain here.
- The experimental package changes at #3/#6/#9/#11/#12/#18/#42/#44/#48 add source
  relocation/site extraction, Git relay/runtime providers, licenses, shell binding
  and CGO. These are repeated package-composition edits, not repeated pin bumps;
  a final package change can aggregate them while preserving actual runtime inputs.
- README/registry availability/compatibility prose are repeated implementation
  staging streams: experiment guide18 touches, core cli15, builtins/registry14
  each. Their successive “unavailable/private/experimental” frames need not be
  retained as independent final feature commits merely because they were reviewed.
- No versioned migration, database schema/seed or SQL path is changed. The only
  path-name matches are tests/compat/harness/schema.go (fixture schema) and a
  preseed gate test. State-marker inspection finds the existing no-schema-
  migration contract in interfaces.md143 and rejected-old-generation warnings,
  not a migration executor. New reader/writer/retention code affects existing
  persisted generations, roots and current links and still needs final compatibility
  assessment; absence of migration files is not an installed rollback result.
- No merged/released/deployed migration version was identified or rewritten.
  Git history alone does not establish deployment or external consumption beyond
  the lead-supplied SDK pin. Final history/migration acceptance remains the
  independent final review's job after architect/lead consolidation decisions.

## Complete selected series

| # | Exact commit | Subject | Path deltas |
| --- | --- | --- | ---: |
| 1 | `a57a9bd37827842e21c3e34693449d6eb57b8557` | docs: catalogue confctl compatibility contracts | 4 |
| 2 | `c2cc543a153fb524c2961a0df9f14acee0c5e2e1` | tests: characterize installed confctl executables | 110 |
| 3 | `25ddde9bbd238f2cbcf355b677dfe7725664a160` | experiments: add a bounded Go confctl prototype | 33 |
| 4 | `f11172130d246f47b88d2cdc013e729a8547a10d` | Add isolated real-tool measurement fixtures | 21 |
| 5 | `a3198567b705e74cf72805440c4163f8768fecd9` | cli: use one registry for experimental parsing and help | 14 |
| 6 | `44740724fa6f0d49f0dd71b623d1a76bd4d7b87c` | go: promote the experimental module to the repository root | 78 |
| 7 | `da3dfea56bbe6e6306ae9d7a71659040ccda8da3` | go: bind and compile executable extension declarations | 18 |
| 8 | `719363dbce6d360db0eccbab6a694e026015d0c4` | go: implement native configuration commands | 58 |
| 9 | `4cc0d9592d49857da17028e2b55462c96b3f4060` | go: separate configuration-owned site handlers | 14 |
| 10 | `26c1a48a2c8cf362820060cef5cdb3993abd0258` | go: list flake inputs and channels | 63 |
| 11 | `5b4f3e1d4a9c850922be2f74a432859d30b453b2` | go: update flake inputs with native commit workflows | 111 |
| 12 | `2b139db72d16a2215126424ef4728de28dbe6bfd` | inputs: preserve Ruby lock JSON values in a private codec | 47 |
| 13 | `893e663234d20259f161844a3eb68a942134afbc` | inputs: add private ordered lock setter | 6 |
| 14 | `e544c3dfef54fe2b58f434912b3181b4201f46a5` | inputs: route experimental setters through the CLI | 14 |
| 15 | `bbde13f86ff6dae3f63c3b4de7ad5446a2907851` | core: implement test-connection with captured command logs | 12 |
| 16 | `9f7e5ee42ed72af1c7781f85d955caf8b778c7a3` | Read local flake generations without changing state | 9 |
| 17 | `d2b276da171382d515d1032332986c44321d4c2c` | generation: add private remote and unified readers | 6 |
| 18 | `4ce362f690bd73eb15f8523e57e141c44cd0f95c` | Implement SSH and cssh command families in the Go CLI | 18 |
| 19 | `707c56352d6ca5207d91bc4e200f5987a5b2a7e9` | generation: enable read-only listing | 10 |
| 20 | `ac2afe17ebc9722e3d6a02540465b5eb367ed6a1` | git: accept ordered mirror log options | 2 |
| 21 | `319315ed0cbaecaaaef7712d842f86c980d2bff8` | inputs: expose raw machine metadata | 2 |
| 22 | `916def5d6b8685212739dbf69123a670699b10a7` | ui: add the private comparison pager | 12 |
| 23 | `53c0845a7365997326ceac6fc6f78295b1e711e2` | generation: expose ordered JSON value decoding | 2 |
| 24 | `1dd4e02ae1fef034af1741bf520b6973a7d811e9` | core: compose private input comparisons | 8 |
| 25 | `19f531f583b093764397c03f0c01a714779f56c7` | core: share inherited pager child ownership | 4 |
| 26 | `0eb4fe5fe05d4af5ccc7d90e40d0e939815efd17` | core: add private Linux Basic pager adapter | 2 |
| 27 | `c3348a554a633d73fcb4fe7d50d1b3b637550213` | ui: add private live-view and console ownership | 7 |
| 28 | `e763a1e846f9aa946fe358b774e60d0f70a3df9b` | ui: add private family progress bars | 7 |
| 29 | `14b180fb3d6fc16cec3fdccc06f4921911383c6e` | ui: reuse pinned width measurement for family progress | 2 |
| 30 | `2f61e833a160725e60e592a0651c907b537fea0d` | core: add private live terminal and resize bindings | 5 |
| 31 | `1d0458dfd64d7ba150f6805c07fa90741b2edda0` | core: share Linux input readiness and owned cancellation | 4 |
| 32 | `1dd8026b1167e45fd449b46889f30e6074135b79` | gen-data: preserve projection and fixed-file workflows | 4 |
| 33 | `0f2ea598e92ea5ad2f919ac370f9dc8d927fafd8` | format: share corrected Nix literal semantics | 5 |
| 34 | `87ac47f4d9099bb7d7050c703f465822962fe0b0` | gen-data: cover shared literal errors and consumer semantics | 3 |
| 35 | `b3878212369baf81a2913b106aafcf50bc1cb2f7` | gen-data: add the private vpsAdmin provider | 7 |
| 36 | `875e1ac546854a0054d73e707fadae537b9bee76` | gen-data: bind invocation-local provider requests and clock | 2 |
| 37 | `c8d20e80ed8d18c7fc1a9ba2d505fa00cbe73579` | gen-data: compose the private provider and fixed-file workflows | 2 |
| 38 | `603e19d70d159da85bb3cfa479cd536c0bee5ff9` | ui: add the private gen-data prompt capability | 3 |
| 39 | `28d7f05ce220ef29ee96b25eabb499dccefbbdb9` | core: bind private Linux gen-data input | 3 |
| 40 | `5e0b9a458c21814611281b7ee3868ae38349e1c4` | generation: propagate warning output failures | 10 |
| 41 | `e00bcda218def1a2db306171fdd5989f6d1cdc65` | core: add private synchronous live log subscriptions | 3 |
| 42 | `21bd6dace53931b24e3e542d68a895a584c13ba2` | core: propagate live log failures through captured commands | 28 |
| 43 | `5e3b34ab2ac52c11cdb3dd4e8d972005cd617ed5` | gen-data: propagate synchronous protocol warning failures | 5 |
| 44 | `e71b9165133d0b3cd4375e5d2d6b0f9c34e16985` | comparison: enable public diff and changelog | 11 |
| 45 | `46ece455d359b4d081d9039467260198e2dcf3d4` | health: enable standalone checks through public dispatch | 20 |
| 46 | `78fe109b4bdc7673bb2d34858bad3f5d7174a759` | core: exercise delivery CLI effects with disposable Git | 2 |
| 47 | `cf4e054b698c4193b9cecb942504fe7954660a41` | gen-data: expose vpsAdmin commands through public dispatch | 10 |
| 48 | `5bf31e93820ccbe71805aa88805e8bc1a04bac28` | build: enable public builds and full status | 43 |
| 49 | `9a5bb490f5c6d3afb678896b12c01dec281cddf7` | generation: enable removal, rotation and garbage collection | 24 |

All49 complete messages and headers are in the linked JSON, not shortened to the
subjects above. No source/index/ref mutation, fetch, rewrite, build, test, commit,
publish, independent acceptance or lifecycle action was performed. Only these
new inventory artifacts and owned /tmp read receipts were authored. Session open.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
