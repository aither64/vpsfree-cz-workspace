# Codex 0.174 final history/equivalence closure

**PASS — source/history readiness is unconditional for the exact ranges below. No Blocking, Important or Advisory findings remain. Both prior Important findings are closed, and consolidation is complete.**

## Exact final histories and publication

Authoritative packet SHA-256 independently matched `392ef5f47136398f283ca404c84b602e02a832fbbd5220ced6579af403e7e04f`. All local HEADs/branches, trees, complete binary-diff hashes and clean worktrees/indexes matched the packet. Each final head has its supplied base as its direct parent and its complete base-to-head history contains exactly one commit.

| Repository | Complete final base → head | Final tree |
| --- | --- | --- |
| CW | `2cd41c4f32b71179eae80ff1f6c2fc749195cb39` → `7e797e43385f36d7053a12d2d3b6c597f6baf4ec` | `9970b84d9780127faabdebc8d9024b6c2f8fab32` |
| DW | `ced7f41c44f607e51f294db3cdbc355a06ab6e6c` → `984fdfa7aa62294678fa3a33725dc375b89a0a28` | `e94b2e0ec35c7a455e7474bd6f03a2b939f2039b` |
| configuration | `8944bada2c0b2b306ce7f8550580b5592d35c047` → `c55d0d95283420ce588cd15ab5ef88d73ed7ec8f` | `a7acda8d9616900f74c8f97481340c0e02449f04` |
| workspace | `de32a36c590e7acb8711e364a612562f8da200f5` → `27f93d99c53c6bbb8a0715e4b9a8b3c4f4384fb3` | `1b21ed1d6f1794e31d5014c03f5b6d6b323d33a4` |

Fresh read-only `git ls-remote --exit-code origin refs/heads/…` calls over each repository's SSH origin all exited zero and returned these exact heads. CW/DW/configuration use `2026-12-06-codex-0174`; workspace uses `2026-12-02-codex-provider-fallback`. No fetch, ref update or push was performed by the reviewer.

## Independent equivalence proof

- **CW:** unchanged exact head/tree and original reviewed binary-diff hash.
- **DW:** final984f and reviewed superseded a3de640c both resolve to tree `e94b2e0ec35c7a455e7474bd6f03a2b939f2039b`; their complete binary diff has zero bytes. This preserves all production, tests and documentation, including the accepted historical-state assertions and private collaboration-mode reader.
- **Configuration:** complete d13c9a01→c55d0d95 diff changes only `flake.lock`. Exact raw-byte comparison succeeds after replacing only the DW revision and `lastModified` value. No other lock bytes change.
- **Workspace:** complete f06cbc29→27f93d99 diff changes only `flake.lock` and `flake.nix`. Exact raw-byte comparisons succeed after replacing only the nested DW revision/declared URL and `lastModified` value. No other file or lock bytes change.

Both dependent locks select DW984f with `lastModified=1796579727` and retain NAR `sha256-OnvTkPzZUVPMSYkCD9WRRQvMcRnuaopw8gYn6Zi22dc=`. Their preceding reviewed locks used the same NAR. Thus the proven complete runtime graph remains coherent: CW7e797e source and Go pseudo-version `v0.0.0-20261206163840-7e797e43385f`/sum, Numtide08b7/native identities, vendor `sha256-vttur6/oNgjCO+HVRbXCgpoZEdBsD4SDK/Xxy6DLXfA=`, extension39470 and configuration/DeepSeek semantics are preserved. No new native override or unrelated pin change exists.

## Review reuse, history, migrations and documentation

The original all-four review and the two narrow closures apply only through the equivalence established above: [original review](review-codex-0174.md), [first closure](review-codex-0174-closure-99257238.md), [passing second closure](review-codex-0174-closure-a3de640c.md). The packet retains their superseded identities/hashes and describes the final reconstruction. No new source behavior required reassessment.

DW4674/9925/a3de are consolidated into DW984f; configuration4981/f08f/d13c into c55d; workspace05e7/f7fd/f06c into27f9. Those superseded updates are absent from the final base-to-head histories. There is one final update per dependency stream, with no obsolete authored approach, fixup chain, repeated pin stream or transitional downstream migration remaining. **No downstream migrations** were introduced. Existing operator/runtime lineage and supported state/recovery contracts are retained. Upstream native storage compatibility remains an execution gate, not a claim supplied by history equivalence.

The owning reference/update/operations documentation, nearby rationale, prerequisites and recovery limitations are preserved byte-for-byte apart from the necessary source identity changes in the two consumer flakes. The earlier documentation placement/no-new-guide conclusions remain valid. Individual review and rollout provenance remains session-local.

## Separate remaining gates

No source correction or history-consolidation action remains. Still pending are the planned long exact-native/package/state-upgrade/naming/managed-maintenance acceptance, final committed system/app builds, and authorized activation/serving-native/helper/canary acceptance. Default integration separately requires the applicable user authorization, repository claims, fresh target verification, hooks and ff-only integration/SSH remote proof. This report performs or authorizes none of those actions. The accepted live 0.172/profile341 baseline remains unchanged.

Retained independent reviewer0; saved `gpt-6.1-sol/xhigh/read_only`, thread `01a23733-d37f-74d2-9243-b19659110cb5`, unchanged. No source authorship, overrides or nested agents. Only read-only Git/file/hash/normalization inspection, fresh SSH feature-ref reads and this report write were performed; no product tests/build/eval/CI/native/provider/deployment/live actions.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
