# Capability 14 docgen dependency binding

SOURCE_READY. Only `nix/docgen-tool.nix` changed in the assembly worktree at
HEAD `3e8cfb99c11f01cf001bcba16631e101ad924bd6`, tree
`759bf02787370138632770ad43a326969dd2afa4`. Owned source is frozen and unstaged.

The producer now imports the existing shared ordinary vendor hash and copies
`licenses/go/.` to `share/doc/confctl-docgen/notices/dependencies`. Its complete
878-byte postimage equals immutable573 exactly: blob
`1b2668239c54f702ca588ec237d8d59ab7ff8505`, SHA256
`882c87df3652ec07f16ad44d46a2da97b878b856b49e4b3f73d259efdef7991f`.
Removing only that lookup/copy restores exact HEAD14. Source selection,
subPackages, checks and metadata are unchanged; no compiler, CGO, filter or
proxy binding was added.

All 808 index rows remain unchanged, SHA256
`c33ee05f3a725ef0f35b073e8f2973ed7de77fc12ec9f5bf1bd5cfab70ecc6f1`.
Manifests, every license/NOTICE, common hash, prototype and lockfile are
unchanged. The pre-existing root-owned `internal/docgen/README.md` edit is
unchanged. Pre/post/target/reversal, unrelated working diff and index guards are
in `capability014-preimage.json` and `capability014-source-ready.json`.
`capability014-owned.diff` is the full-index patch, with its compact receipt.

Declared nixfmt formatting/check pass (0/0.038s and 0/0.041s), as do source and
selector Nix parsing (0/0.080s and 0/0.087s) and owned working/staged whitespace
(0/0.006s and 0/0.010s). Distinct `capability014-*` paired raw streams and receipts
retain actual argv, environment, status and duration. Session/current/env/native
and live roster67 matched saved implementer4 Sol/xhigh/workspace_write. The
initial workspace-root `current` refusal is retained in the identity receipt;
running it from the bound tracking directory resolved it before edits.

Root's prospective dependency-only command, from the tracking directory and
through its normal watcher:

```sh
nix build --impure --file evidence/dependency-api-packaging-implementer4-v1/capability014-dependency-selector.nix ordinary --no-link --json
```

The bounded selector imports only this docgen producer and selects its
`goModules`. It asserts actual b8 locked nixpkgs revision
`8b8c811c7c2541c30382c5de7ed26be055569c60`, declared Go1.26.5 at
`/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5`, exact final manifests
and producer SHA256, and the existing ordinary
`sha256-bLUJQ+zwgRlQMqo9e9yaNA0cPiGhtt+dYvJuQu/9UQo=` binding. Its
`identities` attribute is available for root inspection. There is no product or
proxy selector. The lead's capability6 actual-content binding remains prior
evidence; this new docgen dependency realization has not run.

No staging, commit, hooks/signing, ref/rebase operation, Nix evaluation/build,
Go compilation/test, runtime or network action ran. No new cache, source
snapshot or worktree was created. Product/build acceptance is not claimed.
Root owns its README paragraph, state/artifact linkage, prospective dependency
verification, focused checks, ordinary hooks/commit and continuation. Other
worktrees and preservation refs were untouched.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
