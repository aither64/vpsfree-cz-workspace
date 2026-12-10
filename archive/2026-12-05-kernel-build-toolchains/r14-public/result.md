# R14 bounded source-check plan blocker

R14 stopped at its single native offline plan. Source head remains
`fb96b56c270f22e7e36ed959cb2a813653e3c8b5`, parent
`799263537ffcab87e4c121e288d823d82c7de198`. Only the six allocated source,
test and README paths are dirty; the index is empty. Their frozen bytes,
Git blobs and 100644 modes are in `inputs.json` and copied under `files/`.

Nine affected metadata tests and Nix formatting pass. The implementation
appends only the specified seventh GCC termio patch, preserves the old
fourteen patch selections/bytes and three local ports, guards the original
6409-byte compiler-setup body before its single optional-file transformation,
and audits the resulting context-free 6475-byte hook separately. The actual
GCC-derived source/setup check retains real stdenv/dependencies/source hooks
and has only unpack, patch and source-copy phases, with one out output and
outputLib=out. The unchanged binutils check and helper/source identities match
accepted retained receipts. These are metadata results, not application proof.

The native dry-run exited 0 in 0.8141484260559082 seconds,
but proposed 803 derivations instead of the sole selected GCC source/setup
check. The expected-set guard then stopped the owner command with exit 1.
The list begins with stage0-posix and contains bootstrap work and extra
builders. Full native argv and output are retained in `source-plan.json` and
`source-plan.stderr` (53173 bytes, SHA256
0a340694e0b33c42baccdb0677df0cfbbcb52f2398440d93677b9c0c45cf7827).
No actual rebuild/cache-absence cause was established; no query campaign,
plan retry, acquisition or guard widening followed.

Source/setup realization, fresh resource reads, both focused translation-unit
compilations and the success-only final tool plan are all unrun. No new output
or gcc-source-check link exists. All owner command sessions terminated; no
nixbld process or uncertain effect remains. All R10-R13 trees/outputs/links,
imports/backups and receipts are preserved. No Git/index/history mutation,
cleanup, capture, full compiler attempt or lifecycle action ran.

The first two quick metadata runs exposed absent-prePatch and structured-list
handling in the audit/test code; their failures are retained and were corrected
before the passing run. The native 803-plan result is the package's first
verification gate blocker. A bounded design decision is needed before any
further correction or check. No such operation is released here.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-kernel-build-toolchains/)
