# P-F1 owner2 fixture check inputs

SOURCE_READY at HEAD `d1e8d85b4d09b4798f214183279878fd9ca5d149`, tree
`ace7aa32be5cbd52c26ad74df13e0cfe5e189ed6`. Only
`experiments/confctl-go/fixture-package.nix` changed; source is frozen and
unstaged. The existing `native.overrideAttrs` now sets nativeCheckInputs to
Git, Bash, coreutils and Nix from the adapter's original real `pkgs`.

The six-line block matches the existing ordinary producer block. Removing only
that insertion restores exact actual HEAD2. Every other owned-file byte is
unchanged: the imported producer still receives its original substituted pkgs,
and postInstall/registry/check/replay-wrapper expressions remain exact. No API,
framework, PATH shim, check bypass, dispatcher or production change was added.

Postimage is 562 bytes, mode100644/0644, blob
`3f04754c606c48cb9628dca0ffcb16da767f2747`, SHA256
`f0c16b9f2487188a9840713ce1d257d9769c0d8973028c0a8bd4f954b40d90a1`.
The entire 44869-byte physical index is unchanged, SHA256
`656611d643a7cce27db5b04ef424f941fae2480e427b2f9c5883466451fae7b0`.
All 401 rows remain exact; staged diff is empty. All 400 other tracked working
paths/modes and untracked paths are unchanged. The d3 recovery ref remains
`d3dee3d2990dc22ab7b88c3f7b5a7dddf458ab7a`.

Declared nixfmt formatting/check passed0/0.025s and0/0.036s; producer parse
passed0/0.083s; working/staged whitespace passed0/0.008s and0/0.011s. Core ENV
was imported only, with bytecode writes disabled; no helper/main was called.
Distinct `product-pf1-owner2-*` records preserve exact pre/post/blob/mode/size/
SHA, substitution/postInstall/reversal/index guards, full-index forward/inverse
patches, and paired raw quick streams with argv/environment/status/duration.

An initial read-only evidence guard failed1/0.212s before any edits because it
incorrectly assumed current HEAD2's adapter equalled final d3. D3 additionally
contains the later glibc.bin replay substitution. The corrected proof binds
actual HEAD2 and leaves that future hunk untouched. Original native failure
output and qualification are retained in the preimage-attempt1-failure receipt;
it is not a product failure or a source repair.

Session/current/env/thread/native/live roster67 matched retained implementer4
Sol/xhigh/workspace_write. No stage/write-tree/commit/sign/hooks/ref/rebase/
module acquisition/Nix evaluation/build/runtime/test/network/delegation/cache/
snapshot/worktree action ran. Prior product/setup/race/review evidence remains
historical; no product acceptance is claimed.

Root owns composition evaluation of real effective inputs and enabled checks
for both ordinary and actual fixture producers, installed replay-reference
binding, normal stage/amend/hooks/continuation, final history/source binding and
direct mandatory-review step9 disposition. Root can link this packet in its
normal state/artifact update. Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
