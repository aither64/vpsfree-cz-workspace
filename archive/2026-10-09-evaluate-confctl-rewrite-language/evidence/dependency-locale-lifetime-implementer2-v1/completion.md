# C-A1 locale-sidecar lifetime correction

SOURCE_READY for root's direct inspection and separate ordinary hooked commit.
Base/HEAD is root's clean Custom capability commit
`b9bccbe47c9df901c3146a153926e14cc8f6ee07`, tree
`9a931b7684eda40d2afb2a45fa9c92b62b576c34`, sole parent
`3883cd825b770722117e7ae9557856b2b215dbb7`. No ref was changed here.

Only `clients/go/template/types.go.erb` is staged: one insertion,
`runtime.KeepAlive(e)` immediately after the existing
`validationErrorLanguages.Load(validationErrorKey(e))`, before inspecting
returned values. Runtime import, sidecar/layout, diagnostics, translations and
all other application bytes are unchanged. No new test mirrors this line.

The preimage was3401B0644 SHA256
`8f14609ff1b7821f72e721c4c8984b32e72aaea760afc5454f970975f1d2ef11`;
postimage3423B0644 SHA256
`97a4edac263621dd15effbad8cf79c8f370b9f2e5c69a104f5b4f5f942a5e323`,
index blob `02722c94cba7a60b98be48e477ea1f4541bea08a`.
[Source manifest](source-manifest.json) records exact requested-line equality.
All501 other tracked disk kinds/modes/bytes and index entries equal their
preimages; all four prior Custom postimages match the held source handoff.
There are no tracked unstaged changes. Full preimage bindings are in
[preimage manifest](preimage-manifest.json). Forward [correction](correction.diff)
442B SHA256
`c197041d7a73cbc87d1dadf6634ecf10c35996c9c6c16ee2aae6bd1d613ffc10`,
inverse, prior two-commit series and final status are included.

Declared original rooted environment static checks all0: ERB/Ruby compilation
0.161s; single-template render held only in memory for syntax0.175s; embedded
Go/gofmt parse0.010s; whitespace0.009s. Staged whitespace also passed0.
[Quick receipt](static-quick-status.json) retains actual argv/CWD/environment/
status and separate raw diagnostics. No generated source snapshot was written;
gofmt stdout was discarded. No generated client runtime, integration, server,
full suite, new test, hook/sign/commit/ref/publication or other application
operation ran. No failure or scope deviation occurred.

This exact inherited lifetime correction is separate from Custom and G-F1.
Root owns direct step9 closure, ordinary hooks/commit, fresh affected Custom
review and complete three-commit generator history; no confirmation-only rerun
is requested. Existing generated localization/runtime verification remains
later owning work. No public documentation change is useful for this internal
lifetime correction. Root maintains shared state/portal.

Session/native/live saved implementer2 Sol/xhigh/workspace_write identity was
verified before edits. Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
