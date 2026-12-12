# Capability 17 ordinary vendor and root proxy composition

SOURCE_READY at HEAD16 `7ff60d8a04ff7f055daf74cc6da0e7af95e016e5`, tree
`d5038a2cb9e5ff44ca5311012aedc6938b7303ea`, REBASE_HEAD
`f561af10078814e8f92e099faac02d2c2a17b0b6`. Owned source is frozen; nothing
was staged. The complete four working files equal immutable573:

| Path | Bytes | Git blob |
| --- | ---: | --- |
| `nix/package.nix` | 1867 | `7d267989e689741ec6e44c0e8a1657bb96b1cfcf` |
| `flake.nix` | 8081 | `f9f796ea086f2eb0d9cfc2f3c73bbd18b837631b` |
| `nix/go-dependency-hashes.nix` | 229 | `de4e74045b5e348ffa4d0d5cd515ef7e79f82bdc` |
| `nix/go-module-proxy.nix` | 259 | `8caa85a4a9fa0b646c0d7ab4a78ac84c2b74abc0` |

The normal package imports the existing ordinary hash and installs dependency
licenses. Reversing only its lookup/copy restores exact original17 stage0 bytes.
The flake root hook descriptor imports the real module proxy; reversing only
that descriptor restores exact original17 stage0 bytes. Removing the single
proxyHash member and reversing its comment restores the ordinary-only common
file. The new untracked producer imports the reached normal Go package and
selects its independent proxyVendor goModules output. No other behavior changed.

The entire 103632-byte physical index is unchanged, SHA256
`66fb2d7b8874aafb61d23f8edcf0c4750d994a348b473512b36b6a848bafbf31`.
All 922 mode/blob/stage rows are unchanged, SHA256
`fc2d41d203deaeeeaafa1b476abec73c14852745cf6f8235c8106027b34052e8`,
including all six original conflict stages. Complete staged diff, all 36
protected working paths and unrelated working diff are unchanged. Root's
README/hook-doc conflicts, workflow additions and docgen prose remain untouched.
No write-tree or index mutation ran.

Declared nixfmt formatting/check pass (0/0.100s and 0/0.107s), all four source
parses and selector parse pass (0/0.081–0.090s), and owned working/staged
whitespace pass (0/0.013s and 0/0.014s). New-file no-index whitespace returned
native1/0.008s for differences with empty diagnostic streams, its documented
expected result. The new-file patch likewise retains native1 honestly.
Distinct `capability017-*` receipts preserve actual argv/environment/status/
duration/raw streams. Exact pre/post/donor/reversal/index facts are in
`capability017-preimage.json` and `capability017-source-ready.json`.
The full-index owned patch uses stage0-to-working deltas plus the new-file
no-index delta; its two native receipts are `capability017-diff-receipt.json`.

Root's prospective dependency-only commands from the tracking directory:

```sh
nix eval --impure --file evidence/dependency-api-packaging-implementer4-v1/capability017-dependency-selector.nix identities --json
nix build --impure --file evidence/dependency-api-packaging-implementer4-v1/capability017-dependency-selector.nix ordinary proxy --no-link --json
```

The selector asserts actual b8 locked caller/Go1.26.5, exact final manifests,
all four producer bytes and the known ordinary bLU/proxy pu1 bindings. It selects
only normal package.goModules and the separate proxy producer, with derivation
identities; no product attrs are exported. Neither command ran here. Historical
content binding is prior evidence, not acceptance of these present outputs.

Session/current/env/native/thread/live roster67 matches saved implementer4
Sol/xhigh/workspace_write. No stage/commit/sign/hooks/ref/rebase/evaluation/build/
runtime/test/network/delegation/cache/snapshot/worktree action ran. Root owns
README, hook docs, deferred docgen paragraph, workflow additions, dependency
revalidation, final checks, ordinary commit and continuation. Earlier failures,
including expected continuation1/0.052s/null stagedTree, remain historical.
Root can link this evidence in its normal state/artifact update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
