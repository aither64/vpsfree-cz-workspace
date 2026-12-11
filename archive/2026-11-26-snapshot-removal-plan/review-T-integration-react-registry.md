# Final affected review — T React registry integration

2026-12-11. Reviewer0, retained gpt-6.1-sol/xhigh/read_only, thread 01a219ca-c05f-72e0-8a90-f8aea0695f6d. Bound session/current slug and live same-session review-purpose identity/settings verified; no override/fallback. Mandatory-change-review and all four references applied, reusing unchanged workspace guidance and reading current React AGENTS, handbook and applicable client/packaging guidance. Direct independent review; no subagents, file/index/ref writes, tests, builds, exports, evaluations, browser/CI queries, runtime, integration or lifecycle actions.

## Findings

Blocking: none. Important: none.

Advisory R-I1 — General/documentation fidelity. At reviewed commit 1d93e9d5d399218c850d8110c1e91cd3bbd222e4, docs/design/HAVEAPI_CLIENT.md:381–383 still says the current removal-feature manifest and lock select the development archive. They now select published0.8.0, and the archive was removed. This contradicts the updated selected-SDK section and misleads readers of the backup-cleanup dependency/recovery guidance. Correct only that sentence to identify the current published0.8.0 release retaining the cleanup members; preserve the optional no-save workflow and separate activation/API requirements. No product behavior change or broad recheck is needed. Reported to lead under a8b7d784-63e8-4906-8a5f-369a4b043341; disposition remains lead-owned.

## Exact range, history and scope

Reviewed complete committed range ae58f7f3119c3223d1b9eafde3e243071a67a048..1d93e9d5d399218c850d8110c1e91cd3bbd222e4, tree38f6db3faac0dfbe4a477f5c56a70645809c602b, in vpsadmin-webui. Complete series:

- 7c650734dd103b9f4902237732602ab660e4e5b7 — build: use published snapshot removal TypeScript SDK.
- 1d93e9d5d399218c850d8110c1e91cd3bbd222e4 — storage: add reviewed snapshot and backup removal.

Tree/index were clean. Full final diff is38files/+1713/-29. Compared the user's approved typed snapshot-list scope and later explicit SDK-publication/React-consumption integration request with this full series and completed package/check milestones before detailed review. The SDK input and owning feature remain separately reviewable. The conversion adds no UI, storage or transport subsystem.

Independently confirmed that the only differences from originally reviewed/deployed89004bf07eec32a1fb604801bbc5eef9ddef199f are nine package-input/provenance/documentation paths. All src, e2e, BFF, scripts, flake/lock, Nix support and E2E configuration bytes are unchanged. The frontend expression is byte-equal to the normal ae58 main baseline. Thus the original full T feature review applies to unchanged implementation, including destructive confirmation, authorization/capability gates, captured request/epoch, strict v3 rows/metadata, original receipt retention, pending/duplicate/uncertainty handling and shared ConfirmDialog consumers.

Whole-history conclusion: one genuine final registry SDK input stream followed by its owning feature; temporary archive/override and obsolete fixups are absent from the complete final series. The old890/ref/archive remain retained evidence, not commits replayed into this range. No redundant dependency, generated-artifact or SDK-pin stream; no migrations or persisted-format change.

## Package, provenance and compatibility

Independently read the retained registry archive and checked workflow archive: byte-equal,349946bytes, SHA256 a674189913ec78b3e638be54b2c86269bee6d3de09b3813519b304f220d6e533, integrity sha512-XZ2z5soAwolqnPc7OHVxVe/5svXbjE8FtdKPf3Nf7Auih562mLl1BTC1FfkOQRrZhihZ5NUsOKJrcpv1hrUbhw==. All1396 regular members have unique names, with no special/link members. All1396 installed members match the archive.

Compared the complete archive with original7313 development input: identical member sets; only package/package.json version and package/tools/generator.json's package-lock hash differ. All1388 dist JavaScript/declaration files are byte-equal. Exports remain compiled dist/index.js and dist/index.d.ts, with exact peer haveapi-client0.32.0. No new executable/install behavior is introduced by this version identity change.

The manifest, lock and new registry provenance consistently select exact SDK0.8.0 and its registry URL/integrity. Only root and SDK lock records changed; unrelated dependency records and the BFF graph remain intact. The local archive and packageSourceOverrides are removed. Standard importNpmLock/npmConfigHook now consume the locked registry artifact without a sibling checkout, temporary override or custom fetch mechanism. This is the smallest conventional integration solution and satisfies the repository's published-SDK merge prerequisite.

Registry metadata records HTTP200 and omits gitHead. Source957b5992a077823f3ae3f6b4315e25f26a9d49e9/tagv0.8.0 is bound through the exact checked tag-workflow artifact/receipt from48750638853/attempt1, not inferred from the version string. C's retained complete content comparison distinguishes the earlier local candidate archive from the immutable workflow/registry bytes: member contents agree, with the generated manifest mode/header accounting for their different archive hashes. No signature-verification claim is added.

API dcdc, schema b393e7da94ded6de77ae5e7fa17a5229c322950de4f36098cf14a04e5f478309, export provenance e9d86823719505eb2a4d4d1bdb502ce656932280b68b3be4362a0dde89da875d and HaveAPI generator3e16fdb/0.32.2 remain literal generation provenance. Neither the accepted equivalent backend successor nor HaveAPI master successor warrants relabeling these inputs.

Published code equivalence introduces no new wire, saved-review or mixed-version behavior. Compatible activated API support and authenticated capabilities remain required; SDK publication grants no permission or backend availability. Preserve intentional old-review rejection, compatible RemoveSnapshots STI-history readers, irreversible recovery limits and matching frontend/BFF rollback inputs/session credentials. The new React commit is not the literal currently deployed890; source/dist equivalence does not establish a newly applied graph.

## Evidence and remaining limits

Owner evidence inspected: affected four files/138tests pass,19.254s command duration; app typecheck0/64.113s; supplied E2E-core291/86 and documentation434documents/76requirements/inventory270/80, scoped lint/format passing. final-source.json binds the checked pre-consolidation tree to the clean final tree. Installed-artifact proof follows correction of the recorded stale local installation; the earlier refusal is not hidden or counted as a pass.154 retained cachefiles remain unchanged.

The ordinary final-head npm production build is complete: owner native37012, exit0/27.943s at exact1d93/tree38f6. Existing build.json/build.log/build-proof.json record clean commit metadata; build-info SHA256 is2d413f09f6b89fdde851551e9953462de29c05ca2145e80d8fb8330013f7eb69. This proves an ordinary frontend build with the installed registry input, not a Nix/provider/pair-content build or deployment.

Original890 finite12/12 and actual OAuth/BFF/v3 UI evidence support unchanged behavior through the independently proved source and SDK runtime/declaration equivalence. They remain old-source/input results, not current-head CI or runtime qualification. Required final-head CI, fresh own-feature publication/target/fast-forward/remote proof, and any selected exact package/activation checks remain separate owner gates. No duplicate browser/physical campaign is justified solely by the artifact version change. Inherited React Router7.18.2 audit findings retain the recorded DEVELOPMENT/NONRELEASE-only limits; this review supplies no new audit waiver or production-readiness conclusion.

## Documentation placement and preservation

Except R-I1, the three changed owning documents are appropriate and faithful. The seven questions resolve as follows: (1) README/handbook links still reach HAVEAPI_CLIENT, PACKAGING and the dated work log; (2) dependency/public-package contracts remain in their owning reference, packaging/update/rollback instructions in PACKAGING, chronology in docs/work-log and execution receipts in session records; (3) current registry guidance is useful independently of branch status; (4) URL/integrity/source and prepared/tested/deployed distinctions match inspected evidence, except the stale sentence identified above; (5) no prerequisite, failure/partial-success, authorization, irreversible warning or recovery instruction was lost; (6) optional local development, exact producer refs, paired rollback/session preservation and separate backend activation remain, with no unsupported retirement; (7) authoritative links/anchors and historical version references are preserved without a new manual/KB or competing contract.

The prior complete feature documentation/safety assessment remains applicable to unchanged prose and source. Correct R-I1 narrowly; preserve all original reviews, closures, deployed receipts and old artifact attribution.

Affected review is complete. Lead owns acceptance, direct narrow closure and publication/integration/release drivers; D/root may preserve this exact body separately as review-T-integration-react-registry.md. Reviewer remains read-only, capacity available, no next package assumed.
