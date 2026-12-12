# Checkpoint 3 workflow source ready

Only `.github/workflows/go.yml` was edited/staged by implementer4. The two
added lines run `go test -race ./...` directly after the native test suite and
include `nix/go-dependency-hashes.nix` plus `nix/go-module-proxy.nix` in the
existing nixfmt check. The existing matrix applies both changes to native
x86_64 and ARM64. Removing exactly those additions restores exact HEAD bytes;
no other workflow behavior or action ref changed.

The assembly source/index is frozen for this release. HEAD remains
`e02b86fabb0d3caa6a845e18bdf6760c17eb2ffd`. All 14 root materialized API paths
retain exact disk/index bytes from `api-materialization.json`; every other
index entry is unchanged. There are 15 staged changed paths, no unstaged or
untracked assembly paths. Module manifests, hashes, locks and licenses remain
unchanged. Original full WIP and shared module cache were untouched.

`workflow-static.json` and its paired streams record native0/0.258s with declared
Ruby 3.4.9 and Bash 5.3p9. The finite checker parsed YAML, checked all six run
blocks plus the quoted nested Bash body using Bash `-n`, and verified the matrix
and exact two-line reversal. `workflow-whitespace.json` records working/staged
whitespace native0. `workflow-source-ready.json` binds the final source/index.
No run block, Go check, build or hook was executed.

Action refs remain the versions confirmed by root's
`evidence/dependency-implementation-root-v1/core-workflow-official-action-releases.json`:
checkout v7.0.1 and install-nix-action v31.11.2. Existing architecture, timeout,
test/package/helper/closure and disposable-hook steps remain exact.

This closes only the owning workflow preparation. The licensed client commit
6c3b341d remains in final review, unpublished under this release brief. No public
version was guessed or pinned; no replace or consumer compilation was attempted.
Final manifests/licenses/hash markers and final selectors await root's actual
public acquisition and explicit next release. Root owns ordinary final commit,
whole-branch review and later native/race/product/installed acceptance. Existing
design and CI source explain this small verification addition; no product prose
change was needed. Root can link this record during its normal state update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
