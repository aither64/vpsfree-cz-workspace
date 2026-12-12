# Capability 8 prototype conflict

SOURCE_READY; only `experiments/confctl-go/package.nix` was resolved in the
working tree and is frozen at HEAD `9bb5c65c819a71b3fbe24f5f60efe3273d26f894`,
tree `3968919c4190da5afc856c268ee9ada4756c282c`. The index still has the
prototype's original three conflict stages. All 723 index entries and staged
rows remain exact, SHA256
`288d2e9349a71dea10a2176a3b3031e796c88adfb8d2a422c80e60917380531e`.

The result is exact HEAD7 plus original8's comparisonRuntimeShell ldflags array.
Removing only that array restores exact HEAD7 bytes. Original8 also added the
pager notice, which already belongs to owner5; the resolved source installs it
exactly once. Input/process/pager/two prompt notices, dependency license copy,
current shared ordinary hash, source, wrappers and entrypoints remain intact.
No CGO setting or proxy enters here. Exact source comparison also proves the
whole resolved package equals immutable target573 with only its single
`  env.CGO_ENABLED = "1";` line removed. This is a source binding, not build proof.

Declared nixfmt/check (0/0.034s, 0/0.030s), Nix parse (0/0.083s) and owned working
whitespace (0/0.008s) pass. Distinct `capability008-*` raw paired streams and JSON
receipts retain argv/environment/status/duration. Pre/post hashes and complete
index/stage guards are in `capability008-preimage.json` and
`capability008-source-ready.json`. The full-index HEAD7-to-working patch and
receipt are `capability008-owned.diff` and `capability008-diff-receipt.json`.
The resolved source is 1826 bytes, SHA256
`30a941e99cecd33801bb86cc16c134eb02b1c60d79645571ea45dba1ba233e76`,
blob `bc4324d3a7324c03522e9b6df8d6169b2d2253ed`.

Manifests, all licenses/NOTICE, common hash and lockfile remain unchanged.
No other owner's file, original WIP or accepted refs/worktrees were edited.
No staging, write-tree, hooks/signing, commit/ref, rebase restart/abort/
continuation, evaluation/build, runtime/test or network action ran. Root owns
quicks/hooks/staging/commit and continuation. The existing continuation1/0.052s/
null stagedTree receipt is preserved, not replayed or reclassified. No product
prose change was needed for this mechanical conflict resolution; root can link
this compact record in its normal state/artifact update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
