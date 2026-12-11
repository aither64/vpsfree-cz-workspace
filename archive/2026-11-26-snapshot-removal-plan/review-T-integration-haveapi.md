# Final affected review — T HaveAPI integration successor

2026-12-11. Reviewer0, retained gpt-6.1-sol/xhigh/read_only, thread 01a219ca-c05f-72e0-8a90-f8aea0695f6d. Bound session/current slug and live same-session review-purpose identity/settings verified; no override or fallback. Mandatory-change-review and all four lane references applied, with applicable workspace/HaveAPI guidance read and unchanged original T review reused within the equivalence established below. Direct independent review; no subagents, file/index/ref writes, tests, builds, exports, evaluations, browser/CI queries, runtime, integration or lifecycle actions.

## Findings

Blocking: none. Important: none. Advisory: none.

## Exact range, scope and complete history

Reviewed HaveAPI 56068b556e642a65a6c744b874dd019463f86ef9..b7be2b728b8c357fffd6ba612c3ae5c29b1b55d0, tree e98f0d3d0db83c9ec4d9d004c70124549c04d1fa, in haveapi-default-integration on 2026-11-26-snapshot-removal-plan-haveapi-master. The complete series is one commit, b7be2b728b8c357fffd6ba612c3ae5c29b1b55d0, “clients/go: retain described global output metadata.” Tree/index were clean.

Compared the user's typed-list request and later “merge it all” authorization with the actual two-file +181/-4 diff, accepted integration brief and completed source/check milestones before detailed review. Four template guards and their offline generated-runtime regression are the smallest conventional provider fix for described nonblocking output metadata. The 177-line regression exercises the real emitter and decoded responses, not a new transport framework. No release, client-regeneration or unrelated installation-hint work is bundled.

Independently compared the entire full-index binary patch with original reviewed 1ef9b204ba45bb261d3334be5c555cc1856b713b..3e16fdb3166ebf2b95c4a4acd91fa7752e874c5d: byte-equal, SHA256 9df4a5268829ac737ed7eafddb818e6ad0536208e41b03e5a11e2b97bc39caf3. Both stable patch IDs are 545a1dd823ea1c8e27940c62f856092380deeb2d. Final template blob b234f8c8a2aeec03e7e6dd55059a56d17faac49c and regression blob 944bf426022ddbc9e7eac29f4bc715546c277a2a equal the original reviewed blobs.

The common ancestor is 0e7166a0f8f15827bfac051666a53bf449e999ec; source/default baselines have 18/23 divergent commits. Independently reconstructed all 15 matching prerequisite patch-ID pairs in the top design brief. The three unmatched source commits are c54404c0 and 1ef9b204 release version/dependency/changelog metadata, and 591a1b60's two-line EN/CS installation-hint correction. None supplies missing Go generator behavior. Preserving master's X.Y.0 metadata follows doc/agent-instructions/releases.md; excluding the separate hint correction keeps this package bounded.

Baseline-to-master endpoint changes are exactly 27 files, +393/-65. Go code/templates/specs and shared Ruby schema sources are unchanged; Go/Rust/TS subtree differences are version files and internal gem constraints. The successor preserves master's existing documentation CSS, Ruff/Python tooling and Nixpkgs updates through c555305170f8bdcc9d420912c04cdf3d6d61d08c. It does not transplant the prerelease tree.

Complete-history conclusion: one coherent owning fix with its necessary regression, no obsolete unmerged approach, fixup chain, release-metadata replay, unused compatibility path or redundant dependency/generated/pin stream. Existing default history is preserved. No migrations or persistence/schema changes.

## General, architecture, scope and compatibility conclusions

At clients/go/template/action.go.erb:208,226,238,247, emission now follows metadata.has_global_output? for the declared metadata type and hash/object, list and metadata-only response fields. The existing Metadata predicate checks for actual declared parameters. Operation helpers remain gated by action.blocking? at line485; no-metadata actions retain their prior response shape. Protocol global metadata already exists independently of blocking mode in doc/en/protocol.md:457; this is a Go emitter correction, not a new wire protocol.

The regression covers typed preview rows and empty lists, all four ordinary output layouts, metadata-only responses, request method/path and single dispatch, unchanged blocking metadata/helper behavior, and no response field for an undescribed plain action. This is relevant provider-level coverage of the changed boundary. The original full T review remains applicable to the byte-identical source; no new abstraction, duplicated parser/policy or consumer-specific declaration was introduced.

Actual consumers remain literal: Go schema/generator.json, Rust schema/provenance.json and TypeScript tools/generator.json retain generator 3e16fdb/0.32.2. The generated Go preview has typed ManifestDigest and PlansToDisable under response metadata. The existing vpsAdmin docs/api-schema-export.md synchronization contract permits committed feature inputs; TS docs/releasing.md and its unchanged release workflow fetch the exact tools/generator.json revision, not an inferred default ancestor. Preserve the publicly fetchable original source ref and original source/lock/output/archive provenance.

b7be is an equivalent feature successor, not literal ancestry of 3e16 and not whole-package identity. Master0.32.0, retained source producer0.32.2, deployed server0.32.2 and published JavaScript runtime0.32.0 have distinct documented roles. No repin, export, regeneration or coordinated HaveAPI release is required solely for this integration. A future pin change must regenerate/validate under its actual source and refresh matching provenance; do not relabel old receipts.

No server authorization, removal semantics, private inventory/digest authority, persisted reviews or recovery contract changes here. Original T incompatibility/fresh-review and compatible RemoveSnapshots STI-history-reader restrictions remain in force. Reverting generator source affects future generation; it does not rewrite existing generated clients or make older generators capable of retaining the new metadata.

## Evidence, reuse and limits

Inspected owner logs /tmp/snapshot-removal-haveapi-master-{setup,unit,lint,commit}.log. Current-input evidence reports Ruby3.4.13/Go1.27.4, 99 examples/0 failures in39.76s including the emitted Go runtime fixture, 42 linted files/no offenses, and ordinary Overcommit0.76 precommit and commit-message hooks passing. The committed source matches the reviewed final patch; no hook bypass is indicated.

Independently compared actual component locks: new SHA256 7219cfc7161b422ec7b1595fd1fec268a062895424357b7e63398a2b5157e87b versus original f75dfbefc8ced373a643517b9a416ac8886695b9ac74e2cf8bd2eabd0be1afc5. Differences are only local PATH package versions, the matching internal requirement and their checksum-section records, 0.32.2 to0.32.0. External dependency records are identical. Nix/toolchain inputs changed, so the fresh affected suite is meaningful; old tests alone would not establish current-input compatibility.

Acceptable reuse is the original T source/consumer review and literal original generated-client checks, combined with this exact-patch/default-lineage assessment and owner current-input Go checks. Old3e16 CI remains evidence at3e16; it is not b7be CI or package qualification. New-head required CI, fresh target/ordinary-hook/remote integration proof and any separately selected release acceptance remain lead/owner gates. No broad server, physical, API, package or regeneration campaign is justified by this transplant alone. This report does not assess unready React or new TS release content and does not claim publication, deployment or changed runtime readiness.

## Documentation placement and preservation

No product documentation changed in this successor; that is appropriate for a bounded correction restoring the established metadata contract. The seven placement/preservation questions remain satisfied within this affected scope: (1) README links reach the Go guide and protocol; (2) protocol/reference and Go generation guidance stay with their owners, while lineage/check receipts stay in session evidence; (3) those references remain useful without branch status; (4) metadata behavior and release-line guidance agree with final source, with old/new checks attributed separately; (5) no prerequisite, failure, data-loss or recovery instruction was moved or lost; (6) no supported upgrade or rollback path is retired, and exact producer refs remain retained; (7) existing authoritative contract links remain, without a duplicate manual/KB or copied rollout narrative. The excluded installation hint is an inherited, separate documentation issue, not a prerequisite of this Go fix. Prior feature safety/recovery documentation and original reviews/closures remain unchanged.

Final affected review is complete with no findings. Lead owns acceptance and integration/release drivers; C/root may preserve this exact body separately as review-T-integration-haveapi.md without changing original reports. Reviewer remains read-only, capacity available, no next package assumed.
