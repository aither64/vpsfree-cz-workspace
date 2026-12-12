# Owner8 prototype conflict resolution

SOURCE_READY at HEAD `75d419fb5a68554f80955bf769290c9253697e7c`, tree
`aafd9af9e94b9a002e5c9af4f159e63beb9176e1`, REBASE_HEAD
`5c427f7df8a639acbed18f4f3409cd3d525e3aa9`. Only
`experiments/confctl-go/package.nix` was resolved on disk; source is frozen.
The index remains unmerged and was never changed.

Actual stage1/2/3 blob/SHA/byte facts and conflict markers were captured before
editing in `product-check-input-owner8-preimage.json`. Stage2 differs from
stage1 only by the owner2 nativeCheckInputs block; stage3 differs from stage1
only by the original8 runtimeShell ldflags block. The resolution combines these
two actual additions. Removing the flags restores exact HEAD/stage2; removing
the check inputs restores exact stage3. No future whole file was copied.

The 1914-byte result, mode100644/0644, has blob
`496ca4d70f4dd4493812edef6a772f69584401b7`, SHA256
`e3923e2c4d82fa9d66a9a4efcfb5bef6fad16992ef76177543f582997f6bb55d`.
It equals the preserved b0 prototype plus owner2's check inputs, minus only
`env.CGO_ENABLED = "1";`, which belongs9. All five reached notices remain
installed once; vendor/license/source/version/subPackages/checks/wrappers are
unchanged. The go.sum runner fixture fix remains reserved16.

The entire 82172-byte physical index is unchanged, SHA256
`6b7412606977a4d5efe93b5bf6b9499e527f558c86f936a535f7e792b1b19b3c`.
All 723 index rows, including the three original conflict stages, are unchanged;
row SHA256 is `9c5188fe298faf5d1c2e8864472a022a19176f31d442b1d3467f0951ef7188f4`.
The complete staged diff, all 720 other tracked working paths/modes and
untracked paths are unchanged. Every other original8 staged path is preserved.

Declared nixfmt formatting/check passed0/0.034s and0/0.039s; producer parse
passed0/0.048s; scoped working whitespace passed0/0.010s. Checks imported core
ENV only, with bytecode writes disabled and no helper/main invocation. Distinct
`product-check-input-owner8-*` paired raw streams and receipts retain exact
argv/environment/native status/duration. The full-index owned diff compares
actual HEAD/stage2 with the resolution and contains only the ldflags addition.
Postimage, stage-boundary/b0 proofs and index guards are in the source-ready JSON.

Session/current/env/thread/native/live roster67 matched retained implementer4
Sol/xhigh/workspace_write. No stage/write-tree/commit/hooks/ref/rebase/Go/module/
Nix evaluation/build/runtime/test/network/delegation/cache/worktree action ran.
No other application/prose path, original WIP or recovery ref was changed. The
earlier expected continuation1/3.545s/null stagedTree and product failures remain
historical; static source preparation is not product acceptance.

Root owns explicit staging of this sole resolution, ordinary hooks/continuation
and final affected review before long acceptance. Root can link these receipts
in its normal state/artifact update. Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
