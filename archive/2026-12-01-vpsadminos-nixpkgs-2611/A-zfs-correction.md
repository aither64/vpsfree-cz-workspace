# A: effective ZFS correction focused handoff

Current result: **parity-1 wrapper FAILED; Nix evaluator EXIT0**. One joined
watcher completed28.852s; evaluator exited0 after28.247s. The65B stdout is a JSON
string naming `/nix/store/bn047i7x5f23kb7h4xw68ax0yray9pd5-zfs-package-parity`,
not the expected object. The ignored observer's top-level `outPath` makes Nix
serialize the record as its path; sibling metadata is absent. Python failed at
capture.py:49 on `v['evaluation']` with TypeError. Comparison was not reached;
dry-plan/trivial-check did not run. This establishes no product parity defect,
and no retained-identity observation can be claimed from that output.

Consumption SHA256
`4b30e804522cd1eccacf01dee279a0731caaacb9303dfe52b6aaef83a5fad0b6`
binds all39 inputs, original frozen core, exact three-file source/index/14refs/
three roots and four run channels. stdout SHA256
`aeab1da11bffc2ad45b38403562cd40699f6476b9458011f8dfb398256178c0c`;
stderr488B SHA256
`ed83f5115104361f7f0122bcd4a21bcbfd1b3835a9efdd395c37e97248184c08`;
status2374B SHA256
`6b09f1b932cc80b374db2bed3f3881da4d9efd4068fec1eab57cbd3fa511831f`.
The failure and original packet remain byte-identical. No harness correction or
retry is applied. A Python-only decoder cannot reconstruct omitted metadata;
lead disposition is needed for the proposed ignored observer `outPath` alias
plus corresponding Python accesses, with an explicit schema assertion. Source/
index/refs/roots remain frozen; no new evaluator/plan/build/query/commit/fold.

The prepared packet description below is historical; it was run once as above.

The mandatory discriminator was consumed PASS exactly once; existing consumption
SHA256 `f7ae2a48b83b755e3f17600abef94702414bdcab50fbe74136915a24b51d2246`
is retained. Its only113 difference is current qnf20 versus frozen34p ordered raw
patch strings, with equal source derivation/revision/SRI;48 is wholly equal with
empty patches. Main CI48711726228/1 remains FAILED and old-head livepatch
48711726305/1 stays untouched.

## Source milestone

Design4c4e7a6178ef7f03b35da8ac1105a86140494e1796c9c6a6e49801e8be379c68
releases exactly three paths over published2e23a4b19d6ce4982d126721a6cdc01a66fea6db,
base tree2bd956d2b24d500cec6a933b997ce1c4e8c22d50. The index is unchanged;
the exact unstaged correction is +36/-15. packages.nix exposes effectiveZfs,
keeps declaration metadata, imports the frozen tuple for retained39f and refuses
revision/SRI disagreement. Builtin and external providers consume this tuple;
historical optional-patch and frozen package-expression behavior stay intact.
Parity reconstructs expected from effectiveZfs, exposes both tuple observations,
and keeps all three strict source/ordered-patch equalities. There is no catalog,
patch blob, compatibility adapter, userland, workflow or fourth product edit.

Parse/format/scoped whitespace checks passed. One focused noIFD pure assertion
passed five production getKernelBuild recipe/family cases via scopedImport's
explicit dependency boundary, including ordered frozen patches. It preserves
all declared tuples, refuses four independent frozen revision/SRI mutations,
and separately invokes the actual environment to refuse both absent retained
inputs. These are unit assertions; the real public configurations are the next
gate. No product realization or source acquisition occurred.

## Frozen single watcher packet

**PREPARED_UNLAUNCHED.** Lead owns one fresh Luna/low execution; implementer did
not launch it. No parity-1.run.* channel exists. Source JSON absolute path:

`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/zfs-correction-1/parity-1.source.json`

Source JSON SHA256 `75c7375c163dc1805501abc12e226547ec1150b5678d5a5662c15b134549a3eb`; frozen manifest SHA256 `f68a72f421ae2d5164457ad04c58864e99009fa99829d70053a1dd9f0f44c00d`.
The canonical cwd is `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final`.

```json
[
  "/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash",
  "--noprofile",
  "--norc",
  "/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/zfs-correction-1/parity-1.capture.sh"
]
```

The launcher bootstraps the normal declared environment once, verifies its
checksums, and guards39 input hashes,14 local refs, the original logical index,
the exact three-file dirty status, source/lock/design/discriminator receipts,
all three retained roots, ambient-input absence and4GiB RAM/free floors.
The source's dirty revision must be exactly2e23…-dirty; this packet intentionally
tests the traceable pre-commit correction and does not claim clean-head results.

The ordered stages are complete public parity metadata evaluation (default and
all ten catalog builds), comparison with all33 strict equalities plus exact
retained pdkg/5p3 and48 identities/effective tuples, an exact derivation dry plan,
and one build of only the check's trivial runCommand. No kernel/ZFS/compiler/
system/image/VM realization or acquisition is permitted. Metadata uses offline,
noIFD, empty builders/substituters, jobs0/fallbackfalse, no lock update/write;
only after the plan permits its sole exact check derivation does jobs1/cores2
apply. No output root or result symlink is created. Expected elapsed under2m;
ceilings300s eval+60s plan+120s trivial check. Stop at first failure, no retry.

Channels beneath the ignored packet directory use `parity-1.run.` and suffixes
`launch.json`, `eval.stdout`, `eval.stderr`, `comparison.json`,
`dry-plan.stdout`, `dry-plan.stderr`, `plan.json`, `trivial-check.stdout`,
`trivial-check.stderr`, `status.json`. Status records first stage, exact argv,
exit/channels/hash, resources and unfinished effects. Later stages do not run
on any earlier semantic/interface/source/ref/root/hash/resource/plan failure.

| Frozen file | Bytes | SHA256 |
| --- | ---: | --- |
| `parity-1.capture.py` | 7518 | `92c38ef54efe5b5dee7b22096645e7cdb16403418da7c592eeead8b112f907ed` |
| `parity-1.capture.sh` | 1545 | `52403f86424cb9a3f424b00eea2fbec8be73aa6a12421b75b78ba0e61df3e327` |
| `parity-1.source.json` | 777 | `75c7375c163dc1805501abc12e226547ec1150b5678d5a5662c15b134549a3eb` |
| `parity-1.spec.json` | 15252 | `061a6ad25d92baf9bd4aba9860c41832180cc020054fd5ca6401c3a62fe1654d` |
| `parity-1.static.json` | 1190 | `b1a147576cc6d24ac476ac4cff4fd5291ee18a77e943ecf84d5cd170065548d8` |
| `parity-observe.nix` | 1716 | `e66da422831f77d872c170d55def846aca7e36448d4c77e69be0e1c98cebd6e4` |
| `parse.stderr` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `parse.stdout` | 1337 | `c406359ac45753fec982454372af0710185b1900300277b686ccb0ed4acd25f7` |
| `recipe-focused.nix` | 3444 | `baa4a66b4de537004f3dc04e7e8bb2d18949c8c0d4f16dada0fa641e3fe1f8db` |
| `recipe-focused.status.json` | 1287 | `4f6213d87ce90890648b1ac8fa8f4554530e1649d566441592fb8797021b4689` |
| `recipe-focused.stderr` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `recipe-focused.stdout` | 1876 | `131a762b705ddd617196617acfaa9e0437e21a7574c664eea8fb9d134fcfe2ce` |

## Next dependency and limits

Only terminal complete parity PASS permits normal hooks/traceable commit and
K v13 fold/eight-owner replay. No history rewrite has started. Final11-owner/
165-path/NO MIGRATIONS evidence, fresh identities/effective tuples and six guest
projection/transition, and affected complete-series independent review remain.
Lead owns uncertain long watchers/review/publication; no push, CI, VM, default
integration or lifecycle operation is released here. New113.7 qualification,
olderBoot actual instantiation and historical NAR/FOD/source-availability limits
remain unchanged. Existing failed receipts and roots are preserved.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/
