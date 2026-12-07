# Codex 0.174 coordinated source review

## Findings

**Important — general; risk/compatibility: the new state-upgrade selector does not verify the required historical-data preservation.**

Commit `467452652b00f91014bcace1215e5e1de165c534`, `portal/cmd/workspace-portal/team_reporting_native_integration_test.go:285`, `:328`, `:405`, `:461`.

`TestNativeWorkspaceReportingStateUpgrade` materializes two predecessor threads with the same text, then resumes them with explicitly supplied settings after changing native versions. It checks reporting inventory, new reports and duplicate acknowledgements, restart ownership, new/forked threads, and a nonempty old-version turn status on a copied home. It never asserts that predecessor message contents/history survive; it does not seed and compare durable send receipts or held queue order; and it does not read back the predecessor's project/provider/settings before reapplying settings. The roster comparison at lines 433–441 concerns newly created threads after upgrade. A migration that drops historical messages or loses the required persisted settings could therefore pass this selector. This is a coverage gap, not evidence that 0.174 actually loses data.

The accepted contract explicitly requires saved messages, thread identity, project/provider, receipts/held order/settings and resumed/forked histories through the new-version restart (`design.md:8384–8388`). The existing CW native-upgrade selectors cover 0.163→0.164 and 0.164→0.165, so they do not supply the missing exact 0.172→0.174 coverage.

Smallest correction: extend the existing selected fixture with distinct predecessor contents and explicit read-back assertions for the listed invariants, including durable receipt/held-order preservation through restart and fork; alternatively add the exact 0.172→0.174 selector to the existing complete upgrade fixture. Preserve the reporting assertions and the distinction between an old-version snapshot probe and downgrade/write safety. Compile/focused checks can precede the already-planned long execution. Resolve this finding or record an explicit decision before continuing under the mandatory-review procedure.

**No Blocking or Advisory findings identified. Disposition: not an unconditional PASS; one Important finding remains.**

## Identity, scope and evidence

Independent retained `reviewer0`; current-session roster settings checked during this review: `gpt-6.1-sol`, `xhigh`, purpose `review`, access `read_only`, thread `01a23733-d37f-74d2-9243-b19659110cb5`. No model/effort override, source authorship, nested reviewer or agent was used. HIGH risk; all four mandatory lane references were read and applied, together with the applicable workspace/repository/update guidance.

Authoritative packet: `codex-update-0174/review-ready.json`, independently matched SHA-256 `c2ca82aff5e6c6cce09a02105b53de0ff04ce24c4172dceb160d84ea9633cf8c`. The accepted design section beginning at line 8114 matched SHA-256 `d680cb94841389bc533dc7a96375390f542c93e22ea3c06113f95205f8741c6f`.

Complete exact series and binary diffs were inspected, not only the tips. Each range contains one commit with the exact base as parent; the inspected worktrees/indexes were clean. Trees and binary-diff hashes matched the packet.

| Repository | Complete base → head | Head tree |
| --- | --- | --- |
| codex-web | `2cd41c4f32b71179eae80ff1f6c2fc749195cb39` → `7e797e43385f36d7053a12d2d3b6c597f6baf4ec` | `9970b84d9780127faabdebc8d9024b6c2f8fab32` |
| dev-workspace | `ced7f41c44f607e51f294db3cdbc355a06ab6e6c` → `467452652b00f91014bcace1215e5e1de165c534` | `babc16f951be5c505cae54b424dbed048b0aa455` |
| configuration | `8944bada2c0b2b306ce7f8550580b5592d35c047` → `4981705d1cdcaeb03e16d30d61d33bade33129af` | `86f3df719d50a38b9a3b399a0439d6afc03b3d78` |
| workspace | `de32a36c590e7acb8711e364a612562f8da200f5` → `05e7010ef2ece8c2df4486f0cb9bc117483cd679` | `ae314157ea76ff128eb5492b99f2cac47b7ff36b` |

## Lane conclusions

**General/correctness/security.** The substantive package correction is bounded to the demonstrated Numtide removal of `logs_client`. Main Codex and code-mode remain required. A supplied log helper must resolve to an executable regular file; a declared capability accepts only literal `bin/logs_client` and refuses malformed/null/wrong-type/unsafe/missing/dangling/nonexecutable declarations. Assembly materializes accepted links, preserves native bytes and retains the original package closure. Absence omits both paths and manifest field; no borrowed binary or shim is introduced. Existing optional exec-server behavior remains. The fixture covers the relevant present/absent/refusal cases. No settings/authentication, delivery, authority, cancellation or user-state rewrite was introduced. Naming requires the exact ordinary 0.174 host before even running the bundled probe, and separately requires the child version. The Important fixture gap above is the only finding.

**Architecture/repetition.** The shared `mkCodexPackage` remains the owner consumed by both app and system assemblies. CW adds exact-native provenance/selection without an unnecessary client/protocol rewrite. The catalog helper verifies literal equality and reuses `ephemeral_luna_models_0172.json`; it does not introduce a mirrored 0.174 catalog. Dependency ordering is coherent: published CW source, Go pseudo-version/sum and fresh vendor hash feed DW, then configuration and workspace select that complete runtime graph. Semantic lock-graph comparison confirmed that configuration's runtime and workspace's nested runtime match DW inputs. Lock-node renaming does not constitute a separate input update. No credible new duplicated policy or abstraction defect was found.

**Scope/proportionality/history.** This is a conventional version update with the one necessary package-capability correction, nearest fixtures and owning documentation. No native/source/Cargo/V8/nixpkgs overrides, replacement implementation, scheduler work, CPU campaign or unrelated provider/UI changes were added. Each repository has one logical update; the bundled package tests/docs support that same release capability. No obsolete authored approach, fixup chain, transitional downstream migration, repeated dependency/channel/input/generated-artifact stream or redundant intermediate pin remains in these complete ranges. Previous merged operator/composer/sealed-parent/timing/provider-overview behavior is inherited; this update does not transplant parked alternate work.

**Risk/compatibility/recovery.** Runtime and configuration consume the same native package owner. The root system nixpkgs and configuration sibling llm-agents semantics remain unchanged; changed Numtide inputs belong to its own selected subtree. DeepSeek keeps the existing provider/model/high reasoning, disabled search, responses endpoint, environment-key authentication and managed catalog; its supplied exact-schema validation passed. Workspace extension `39470c642bace7a09d25194aea30100575c5efe2` remains selected. No native/CW settings or downstream persisted wire/API/schema migration was added. The optional layout-1 manifest capability is additive and absent for this selected input; the upstream manifest reader does not require the log helper.

Native 0.172→0.174 storage compatibility is a separate obligation: the upstream comparison includes history/resume/fork/SQLite-related changes, and bounded source/schema inspection cannot certify migration or downgrade safety. The planned snapshot probe must not be presented as approval to run an old writer against upgraded serving state. Existing source-owned maintenance, frozen authority, Stop/cancel/deadline/recovery and forward-selection rules remain. Actual native/helper refresh requires the managed cutover and new serving-process/launch-marker/MCP provenance; selection, CLI version or the hot-reloaded alias alone is insufficient.

## Frozen inputs and verification limits

OpenAI `rust-v0.174.0` resolves through tag object `1aa9d8b4d3737552402b954ea6cd8a83e8307605` to source `2d42293d1d32079068f1e4ed8aa70fdbf146ec01`. Its unsigned-tag status remains distinct from cache signatures. Numtide is frozen at `08b7e31f36a9e1edbbe03075e53bf384193cb41d`, NAR `sha256-GdbvJgIiMohnFfsPAjgdZemY50qJgypTSupd6pDVfns=`. The raw output is `/nix/store/npvs0j3dq8vcnpvd25wg624vqqagx527-codex-0.174.0`, native SHA-256 `76b6b93cf41c2733651133b109914e6cccb80a5e782564ee26e7c39e7590a186`.

The retained empty-store substitution/recursive-signature proof matched `cache-proof.json` SHA-256 `dde4bb02ad0778e904a0fac19901deeeb149bfcdf7d421f35569b37928f42703`. Read-only comparison confirmed 18 paths/633,620,416 NAR bytes with matching remote/local hashes, sizes and closed references. No proof/download/native build was repeated. Full and derived catalog bytes independently matched their recorded hashes; the derived 62,432-byte resource is literally the retained 0.172 catalog. Experimental schema evidence contains 487 files; the two aggregate schema hashes matched the packet. CW is pinned as `v0.0.0-20261206163840-7e797e43385f`, with vendor hash `sha256-vttur6/oNgjCO+HVRbXCgpoZEdBsD4SDK/Xxy6DLXfA=`.

Supplied verification is accepted at its actual scope: protocol/config/request/restriction/catalog checks; package fixtures and actual assembly/version/ELF/resources; fresh Go dependency/vendor checks; naming/team-MCP and monitor acknowledgement batches; naming mismatch and integration compilation; configuration/DeepSeek schema and semantic composition checks. Compilation is not native execution. Ordinary checked outputs were garbage-collected afterward; retained immutable identities/proof permit rebuilding, not a claim that final artifacts currently exist.

This reviewer ran only read-only Git/file inspection, hashes and JSON/graph comparisons. No product tests, native command, CI query, build/evaluation, provider request, profile/service/native action, merge or deployment was performed. Still UNRUN: exact-native prompted/package-copy/startup/closure acceptance, corrected 0.172→0.174 state-upgrade execution, packaged naming/managed-maintenance execution, final system/app builds and all actual activation/canary/serving-helper acceptance. The accepted live baseline remains 0.172/profile341; no fresh live-state claim is made. CPU and parked full managed/helper work are not closed by this review.

## Documentation placement and preservation

Existing README routes reach CW's reference/update skill and DW's package/update documentation. CW's reference and skill own prompted 0.174 applicability, retained strict-version contracts, literal catalog provenance and the limitation that prompted utility operation does not promise strict tool isolation. DW's `docs/codex-package.md` owns optional-helper behavior and package provenance; `docs/session-preparations.md` owns the exact naming prerequisite; the update skill preserves the reusable verification instructions. Configuration's existing operations guide remains the owner of the unchanged DeepSeek setup. Existing workspace update/recovery guidance remains in place.

These are appropriate lasting reference/maintainer homes, independent of this rollout's status. Individual frozen identities, cache execution, design, review and unrun rollout evidence remain in this session. No consequential prerequisite, old supported-version path, data/recovery warning or operator repair was removed. No KB or new user operation needs documentation. The pending native state-compatibility evidence is explicitly limited above rather than represented as a documented successful upgrade.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
