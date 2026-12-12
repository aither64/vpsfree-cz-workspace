# Capability 9 prototype CGO conflict

SOURCE_READY; only `experiments/confctl-go/package.nix` was resolved in the
working tree and is frozen at HEAD `5c427f7df8a639acbed18f4f3409cd3d525e3aa9`,
tree `d35240d1c1d3fc2e1b49f3676115295ff4992733`. The package index remains
unmerged. All 750 index entries, staged rows and original conflict stages are
unchanged, SHA256
`1dc8a21d649ff4bb8c569841233331714ce7cd55394a6f30a4b91a049e2a39bf`.

The result is exact HEAD8 plus original9's single `env.CGO_ENABLED = "1";`
declaration. Removing only that line restores exact HEAD8 bytes. The complete
postimage equals corrected immutable573's accepted package:

```text
blob ad12d691d2603d77cbf48604175a958f41c39de6
bytes 1851
sha256 fe88eeb312f6ee3b6ac2e1cc7db173b023f23a2bf343afe52096f9e72f381312
```

This includes the existing vendor/license/notice/runtimeShell/source/wrapper
composition exactly; no other package edit or proxy prelude was introduced.
Manifests, every license/NOTICE, common ordinary hash and lockfile remain exact.
No other owner's source, original WIP or accepted refs/worktrees were edited.

Declared nixfmt/check (0/0.028s, 0/0.031s), Nix parse (0/0.071s) and owned working
whitespace (0/0.009s) pass. Distinct `capability009-*` raw paired streams and
receipts retain exact argv/environment/native status/duration. Exact pre/post
hashes, target/reversal and index guards are in `capability009-preimage.json`
and `capability009-source-ready.json`; the full-index HEAD8-to-working patch
and receipt are `capability009-owned.diff` and `capability009-diff-receipt.json`.

No stage/index mutation, write-tree, hooks/signing, commit/ref, rebase restart/
abort/continuation, evaluation/build, runtime/test or network action ran.
Root owns native compiler/scripted build-status checks, hooks/staging/commit and
continuation. Later product review/build remains held; exact source equality
does not establish build acceptance. The existing continuation1/0.058s/null
stagedTree receipt remains historical and was not replayed or reclassified.
No product prose change was needed for this mechanical conflict resolution;
root can link this compact record in its normal state/artifact update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
