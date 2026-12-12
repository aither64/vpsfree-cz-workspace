# D2 independent committed review and disposition

Reviewer0, retained gpt-6-astra/xhigh/review/read_only, reviewed891afa215bbddf56fe91dd5e355aeb0f008ba0bf/treeafced1a5c44b1e04b8e8495ad2b0a097c1b8ff32 from genuine D1 base0b0e732 through exactM6 parent93ffdbaa. All four lanes/high risk; two Important findings, no Blocking/Advisory findings. Actual final report and full attempted report delivery are retained in [decoded native response](evidence/go-docgen-d2-review-native-delivery-v1.json). Final native fallback was recovered because report_to_lead could not confirm delivery. No source/runtime execution accompanied review.

- D2-F1, General: nix/docs.nix passes spaced `confctl documentation` to shared renderer, which uses it as a derivation name. Bundle instantiation fails. Accepted fix: fixed store-safe `confctl-documentation` caller value; no new title/renderer API.
- D2-F2, General and Risk/compatibility: CSS path loses store import/context through `toString` for default/local src; sandbox/remote builders cannot access it, while unsandboxed builders read undeclared mutable source. Accepted fix: direct Nix path interpolation followed by existing shell escaping.

Architecture and scope lanes found no additional issue. The owning dedicated tool, one Markdown producer, shared renderers and copy-only bundle retain appropriate responsibilities. Complete assigned two-commit17-path series has no obsolete implementation/fixup, repeated dependency/update stream or migrations. Inherited formatter/docgen history still needs final whole-rewrite consolidation/review. No new migration merge/release/deploy/external-use boundary.

Lead selects exactly the two caller corrections in nix/docs.nix, normal owning-commit amendment preserving all other source/test/docs/M6 bytes. [Assignment](evidence/go-docgen-d2-fix-assignment-v1.json), implementer5 turn01a13949-0bc4-74e0-b765-fb7c94d5538d. Focused Nix format/parse/whitespace and normal hooks; no redundant Go suite. Lead step9 inspection/actual instantiation will follow. No reviewer rerun merely to confirm the bounded fixes.

Actual declarations/render/repeat/layout/links/modes/closure/platform and normal-tooling adoption remain later selected gates. I2 and full-product acceptance are unchanged. Session active; no publication/default/merge/deployment/cutover/lifecycle conclusion.
