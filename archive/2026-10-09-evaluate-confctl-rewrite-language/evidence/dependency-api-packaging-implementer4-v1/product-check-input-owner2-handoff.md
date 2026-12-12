# Owner2 prototype check inputs

SOURCE_READY at HEAD `5f9516535d51e0c77a1e6f785c9477ff827799a1`, tree
`9f38fcf7d47ce976ab9381c4505bc1efb0c511f3`. Only
`experiments/confctl-go/package.nix` changed; disk source is frozen and unstaged.

Added `nativeCheckInputs` immediately after `nativeBuildInputs`, exactly matching
the preserved normal b0 producer block: `pkgs.git`, `pkgs.bash`, `pkgs.coreutils`,
`pkgs.nix`, in that order. Removing only this block restores exact HEAD2. Null
vendoring, source/version/subPackages/checks/runtime wrappers and every other
owner2 byte remain unchanged. No later-owner hash/license/notice/CGO/ldflags
content was introduced. The separate fixture correction remains reserved for16.

Postimage is 683 bytes, mode100644/0644, blob
`03112238bb6241eb5485b3589832f8ba226b5490`, SHA256
`0f9bfb04cf49aad7299b3c6d78b472c76162e3d793bb26ca0fd138aa2fcfdbd8`.
The 44869-byte physical index is unchanged, SHA256
`e46e2884430a435c23d36e5f3eddce043954a1da9e3f71daadea561833451a42`.
All 401 index rows remain unchanged; staged diff is empty. All 400 other tracked
working paths retain exact bytes/modes; untracked paths are unchanged.

Declared nixfmt formatting/check passed0/0.024s and0/0.031s; producer parse
passed0/0.083s; scoped working/staged whitespace passed0/0.011s each. The checks
imported only `core-checkpoint-tools.py` ENV, with Python bytecode writes
disabled. Its run/helper/main entrypoints were never called. Paired raw streams,
exact argv/environment/native status/duration, pre/post/blob/mode/reversal/index
guards and full-index owned diff are the distinct `product-check-input-owner2-*`
records here. No cache or source snapshot was created.

Session/current/env/thread/native/live roster67 matched retained implementer4
Sol/xhigh/workspace_write. No stage/write-tree/commit/sign/hooks/ref/rebase,
Go acquisition, Nix evaluation/build, runtime/test/network or delegation ran.
The prior product batch remains FAILED1/179.589s with284 missing-executable
diagnostics; this static source preparation is not product acceptance.

Root owns actual checks, normal staging/amend/continuation, accepted-target
binding, committed affected review and later product acceptance. Existing b0
recovery ref still resolves to `b0e8374cad6406adca6f6eb8bb84dd6f60119e79`.
No other worktree or old ref was changed. Root can link these compact receipts
in its normal state/artifact update. Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
