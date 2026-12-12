# Capability 7 prototype conflict

SOURCE_READY; only `experiments/confctl-go/package.nix` was resolved in the
working tree and is frozen at HEAD `6d0f4c747eb339d2df8cb95c1b113f7a538e0f9a`,
tree `0507c6c1de7873ba52e487b14367ae5522d5de5f`. Its index remains unmerged;
no staging or rebase continuation ran. All 707 complete index entries, staged
rows and conflict stages are unchanged, with SHA256
`e94f6245b92824ee47969046c97c955abf2b9ed88e11dc8a877ec2ca4c0395fc`.

The result is exact HEAD6 package bytes plus the original7 two-line install of
`internal/core/process_log_source.NOTICE` into the existing flat prototype doc
root. Removing only that addition restores exact HEAD6. Input/pager/two prompt
notices, license copy/hash binding, entrypoints, source and wrappers remain
unchanged. No future runtimeShell ldflags or CGO change enters here. Manifests,
all licenses/NOTICE, common actual ordinary hash and lockfile remain byte-exact
to the preimage. The new checked-process notice source already exists.

Declared nixfmt/check (0/0.033s, 0/0.031s), Nix parse (0/0.082s) and owned working
whitespace (0/0.010s) pass. `capability007-*` raw paired streams and JSON receipts
retain exact argv/environment/status/duration. Pre/post working and HEAD6
hashes/index stages are in `capability007-preimage.json` and
`capability007-source-ready.json`; the full-index HEAD6-to-working patch and its
receipt are `capability007-owned.diff` and `capability007-diff-receipt.json`.
The resolved source is 1711 bytes, SHA256
`e5726a2e1eb9aa5854edf85be8fe35013b8294f6d6196b37956bb46deb798f50`,
blob `c1898713f2cbb0e7db586bddff9f61904047e599`.

No other owner's file was edited. No write-tree, hooks/signing, commit/ref,
rebase restart/abort/continuation, build/evaluation, runtime/test or network
action ran. Original WIP and frozen refs/worktrees were untouched. Root owns
staging, quicks/ordinary commit and continuation; the recorded native rebase
status1/null stagedTree remains historical, not replayed or relabelled. No new
product prose was needed for this mechanical notice resolution; root can link
this compact record in its normal state/artifact update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
