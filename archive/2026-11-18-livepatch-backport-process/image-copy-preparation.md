# Native preVM diagnostic: preparation packet

Preparation and required quick proofs are complete; **remote execution is not
ready**. Native dry-runs require additional input builds/fetches, so the released
input gate refused. No image build, cptofs image operation, VM, SSH mutation,
workflow/suite, application edit, commit/publication or pin change occurred.
Root owns independent packet review, missing-input disposition, runner/resource
authority and any separate execution release.

Authority: accepted `design.md:12375–12552`, section SHA256
`05b04df3d085742fd4fce1ae47f92d003c5cbd8c36b1780892677f14ae225065`.
Owner implementer1; prior package accepted complete and capacity/session/roster
verified. Started 2026-11-30T07:06:11Z; retained 2026-11-30T07:31:27.369654+00:00.
The raw packet `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.image-copy-preparation.cb9okhs5` was verified Git-ignored/untracked before writes.
Application worktree/index remain clean at exact head
`36f2e581d38ecff760b6319e88159bbae91ba3fc`, tree
`97c60afce638b1561253347d36aa7714b0f69ff6`.

## Identity and native reconstruction

Lock SHA256 `01e6e5c54303bc79e95ed40e7f957680ec90d3fc816c68c67e1f44140b0ac92d`;
root input resolves to node `nixpkgs_2`, revision
`2ced669bc364aaadc953d5891c0d3edb6f521a00`, NAR hash
`sha256-Gja9/QSid9d+cZFxkfouWo1V75Sm04sSFXQ9ZpwERXs=`.
Nix client 2.34.9. No inherited VPSADMINOS/TEST_RUNNER/OSVM override was present.
Native `testJson`, `x86_64-linux`, normal `tests/test-configs/ci.nix`, and empty
retained test args were used for exactly the three driver selectors.
`allow-import-from-derivation=false` guarded every instantiation. Their JSON
outputs were never realised; `nix-instantiate --add-root --indirect` rooted the
JSON derivations at stable packet-owned paths.

The local source snapshot is `/nix/store/gyx9w99qynpqwp2jfz171r1k5y6ziy9a-source`, rather than the CI's now-
absent `arxa82v75nnpbrvrym9l6qf75ymvi193-source`. This discrepancy is retained;
source was not normalized or edited. The decisive original image union matches
**exactly**, and complete reconstructed bodies/graphs are retained. Source and
pinned Nixpkgs paths are separately rooted. No source-address repair loop ran.

| Selector | Exact regenerated original drv | Final diagnostic drv |
| --- | --- | --- |
| `driver/nixos` | `plwlwza2k1qsjxvgxkxz7lvwrxjcz3by-nixos-test-disk-image.drv` | `jv0ymp0y5qkal5aqn55z31z3zw5vf1yj-nixos-test-disk-image.drv` |
| `driver/disk-preservation` | `plwlwza2k1qsjxvgxkxz7lvwrxjcz3by-nixos-test-disk-image.drv` | `jv0ymp0y5qkal5aqn55z31z3zw5vf1yj-nixos-test-disk-image.drv` |
| `driver/named-shells` | `w2dfa70m6yi63s87pvzjj5ih5f92hv0h-nixos-test-disk-image.drv` | `01ln2ar061qljl7jhhgmqd76sw21pdyl-nixos-test-disk-image.drv` |

Original output image paths are
`/nix/store/x00ckl63hgacy12qmy2995cqv7q7hn1d-nixos-test-disk-image/nixos-test.img`
and `/nix/store/m262xlqcr6xapp7m6s6r3mviri81nwa0-nixos-test-disk-image/nixos-test.img`.
The two original raw `.drv` bodies and all four original/diagnostic bodies are
retained. Their GC coverage is proven by reference edges from the registered
native/final JSON roots in `json-root-image-reachability.json`.

## External shim and quick proofs

Final review entrypoints: `single-test.nix`, `pkgs-shim.nix`, directory-shaped
`pkgs-original/default.nix` and `pkgs-diagnostic/default.nix`,
`diagnostic-prefix.sh`, `diagnostic-stop.sh`, and the final `.drv`/graph receipts.
The directory views symlink the exact pinned Nixpkgs tree; this preserves callers
which also access `pkgs/nixos/modules`. A file-shaped prototype refused that
path lookup before diagnostic evaluation; its receipt remains local.

All three uninstrumented shim JSON drv identities equal the native identities.
The two complete image graphs contain 4,599 records each: 4,597 common records
are byte-for-byte equal; only the two image identities are replaced. For each
image, allowed differences are exactly `structuredAttrs.preVM`, `env.out` and
`outputs.out.path`. Original builder/args, all inputDrv/inputSrc edges and every
other structured/environment value match. Structured attributes remain intact.
The entire original preVM body is preserved byte-for-byte between the prefix
and final unconditional stop; no dependency or tool replacement is added.

The prefix defines `cptofs`, emits capped context and exact expanded argv,
calls `command cptofs "$@"` once through explicit if/else status capture, logs
and returns its real status. Original failure handling stays in place. Copy
success reaches marker `IMAGE_COPY_DIAGNOSTIC_STOP status=75` and exits 75.
Pinned vmTools evaluates preVM at line 282 before its virtiofs launch at
306–307; the stop cannot continue into that launcher. Verbatim upstream copy
argv is retained in `original-copy-block.sh`; future runtime expansion is
captured by the prefix, not fabricated during preparation.

Syntax checks use the exact original builder shell. Final fake-tool fixtures
pass: success -> 75 / one call; tool status23 -> logged23 / upstream exit1 /
one call; early failure ->42 / zero calls. All refuse the downstream VM
sentinel. No real cptofs program or image was used by these fixtures. Raw
scripts and bounded outputs are in `fake-final-*`; assertions are recorded in
`actual-builder-shell-fixtures.json` and `final-fake-fixture-results.json`.

## Exact tools and local retention

| Tool | Resolved binary | SHA256 |
| --- | --- | --- |
| cptofs | `/nix/store/fah0pak0bc5a7r84yv72gci3hmb3gpzk-lkl-2025-11-13/bin/cptofs` | `7f5922497920e6165e777c1381e268ccfae0c20b2a200088de5b976dad97b005` |
| mkfs.ext4 | `/nix/store/21sjp5wnr4y57gsca24yw7mibxrfgsfj-e2fsprogs-1.47.4-bin/bin/mke2fs` | `c091e4e45f541877b70a0b21a13904c748df3c692a253479d065d68179821f58` |

Both binaries use interpreter
`/nix/store/pagq7gjgxqbi09g0091x2cxwq2kwxyx8-glibc-2.42-103/lib/ld-linux-x86-64.so.2`.
`exact-tool-binaries.json` preserves the actual ELF interpreter, loader `--list`
argv/output and hashes of every resolved shared library, including libc.
This inspected linkage without running either tool's main program.

- LKL package drv: `v6q0qr666jvqp68j7k5j66jjp8v7dfcx-lkl-2025-11-13.drv`;
  source `lkl/linux` revision `9c51103caa1481493ebbbaf858f016e7f25ab921`, hash
  `sha256-7S1lA6qfpGLj5lCqdOEEfcChxNw+35SC/NEjFWcwvko=`.
- e2fsprogs package drv: `y8l3l601jbq2pr5q1kbspp4j31hmhqvx-e2fsprogs-1.47.4.drv`;
  version 1.47.4 tarball hash
  `sha256-/VvziMvb4Aaj07MY2YOylIOCRArMhah/Hn0QhlPo2ws=`.

Package definition copies/source hashes are retained. Only exact LKL out+lib
were substituted from existing trusted cache.nixos.org, with max-jobs0,
remote builders empty and fallback false; no package or kernel build ran.
Every realised direct output is rooted. The realised partial input closure
manifest has 125 paths / 607,889,040 NAR bytes, with hash/size/references/deriver;
null/missing entries are kept distinct. Complete original/diagnostic derivation
graphs, source roots, valid input roots and immutable file hashes remain retained.
No roots or disposable state were removed because future execution depends on them.

## First execution-admission refusal

The local dry-runs propose **80 builds for the first driver/nixos diagnostic**
and **84 for the second unique diagnostic**, including each diagnostic itself,
plus **28 fetches each**. Thus they do not satisfy the rule that only the chosen
diagnostic may remain to build. No such build/fetch plan was executed. Exact
lists and argv are in `dry-run-summary.json` and `dry-run-*.json`.

Ten direct outputs remain missing:

- `/nix/store/54sgk66hshpwzasiga1m8jxl5m1iws3b-closure-info`
- `/nix/store/8hl5gsvmcxkwjmx2mnybgp8kp83ijk6x-nixos-system-nixos-26.05pre-git`
- `/nix/store/nar9yf56v9178ryw7mwiclgl2zb5bpdf-parted-3.7`
- `/nix/store/prikdfmxfqcni948zwkfwlkarzma4sdv-util-linux-2.42.4-dev`
- `/nix/store/ah39f354021dkdvicwf862jwlp3kxk48-vm-run`
- `/nix/store/fnclb98w51v8vavz5gil1k294rvg1md4-gptfdisk-1.0.10`
- `/nix/store/9pv8933wrs8d7mk1fsf3hmkk6vjzldcy-e2fsprogs-1.47.4-dev`
- `/nix/store/y2x4lg1q7cxywr1ikxiwxshckgh4q7z4-stdenv-linux`
- `/nix/store/96ngmx1gmbmpmf1v773gyrqkg8fbqgj1-closure-info`
- `/nix/store/rv0pkyf8pk6r42pdx5dm6b83dwslm4kk-nixos-system-nixos-26.05pre-git`

No extra prerequisite build was attempted. The completed shim/guard proofs do
not waive this refusal. Remote availability is not claimed by this local result.
Historical runner filesystem/sandbox facts remain unknown; future execution
would record its new exact context rather than retroactively naming the old one.

## Rendered remote commands and prerequisites

`remote-command-rendering.json` and `remote-commands.NOT-EXECUTED.txt` contain
exact strict-host SSH argv for first diagnostic `jv0ymp0…`, then only after a
successful first copy the second `01ln2ar…`. The native Nix command uses
`--keep-failed --max-jobs 1 --timeout 900`, no remote builders, explicit build-log
retention and no sandbox/build-location override. Expected successful-copy
builder status75 is separate from the normally failed Nix client status100.
Neither remote command was executed or released by this preparation.

Before any remote execution, root must separately establish:

- verification reservation plus exclusive idle runner window excluding new
  GitHub assignment, without stopping active jobs or changing runner services;
- trusted exact source/derivation/input preparation and roots on the runner,
  with the same original/diagnostic identities and complete graph equality;
- all exact inputs valid/rooted, no unsigned import/trust changes, local/remote
  builds disabled for substitution, and a dry-run leaving only that diagnostic;
- strict root/FQDN proof and selected daemon/client sandbox/build-directory
  settings/backing filesystem evidence, preserving their normal values;
- fresh available memory>=16GiB, disk>=max(32GiB,3*complete image-input closure),
  free inodes>=100000 on the relevant filesystems;
- separate execution release, watcher ownership, direct stdout/stderr/status
  retention, immediate per-derivation log capture and bounded builder teardown.

`execution-prerequisites.json` is the exact resource/input/readiness manifest.
No original-runner state, job, service, file, log, store or GC root was modified.
No application source, history, migration or compatibility contract changed;
all new code/config is external ignored diagnostic material, with no commit per
brief. Root should independently review the final hashed shim/guard packet
before any long execution. Root owns tracking and any changed prerequisite scope.

All owned evaluation sessions15980/55375/73331/40525 and subprocesses are terminal;
no watcher/VM/build or remote operation remains running. The initial file-shim
refusal and CLI JSON-format correction are retained as preparation evidence.
`artifact-hashes.json` inventories packet files; `retained-symlinks.json` records
root and pinned-directory edges without copying the Nixpkgs tree.

| Final evidence | SHA256 |
| --- | --- |
| `single-test.nix` | `64f67226296f2fbaf75531cde1cb1d5e2b33a193e7980cffe072a58da575f754` |
| `pkgs-shim.nix` | `b44214fa46f6095ed7ed20339b6c2b14d9a547eed03e58994ba19e1ededbdb3a` |
| `diagnostic-prefix.sh` | `6d5998a412b7a7de2d97304abf99138bb05de368712537b3dba3b1f776234444` |
| `diagnostic-stop.sh` | `82fc702d7f673a52066a6254cedf8fbcba1e536172e951f62dfd96a0972ded22` |
| `original-recursive-derivations.json` | `fe8c103861ff6d5874e801d0231b4693a67cceb308fc8a7b42bcb69037f2d820` |
| `diagnostic-recursive-derivations.json` | `ce3426b9b0f6f69a14b952ee2c124ca263dec4c9d85a552ff9ae3d9457990330` |
| `allowed-diagnostic-diff.json` | `4efb0f81a7d98c568b8fd2e9481b71eba96ba8eb77fd729f30af0e1f813886ec` |
| `whole-graph-equivalence.json` | `b6be1402ce606b7ed709c31225a18be772370cd1e94a018b86cec40ba4f4e048` |
| `exact-tool-binaries.json` | `3c0d33813e40cc0d1b3f51f6574009188e6cfce95f11145302e723d5a5c7eb6f` |
| `execution-prerequisites.json` | `f1f52d204f23aff0873857f179c7766a88a6582a07ef63991c1a95d367a4d2dd` |
| `remote-command-rendering.json` | `7a3c6732d4bc6f0b82bc0664a145f73172035dae2c6b73dcdd5927a4d601c2ac` |

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
