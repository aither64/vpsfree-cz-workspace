# Compressed send ashift regression plan

Planning only, implementer0, 2026-11-26. Scope: osctl/vpsAdmin safety evidence;
no znapzend, converter or standalone image feature changes. No code, tests,
builds, evaluation, fetches, worktrees or commits were performed.

## Evidence and regression trigger

Read [OpenZFS #12762](https://github.com/openzfs/zfs/issues/12762), all returned
comments and the exact fix
[376027331d7edaf0bb7bd146f2f087108b7eeac5](https://github.com/openzfs/zfs/commit/376027331d7edaf0bb7bd146f2f087108b7eeac5).
The reported sequence is **two full sends**:

```text
pool A (ashift 9), source@s0
  -- zfs send -c -L --> pool B (ashift 12), first@s0
  -- zfs send -c -L --> pool B (ashift 12), second@s0
```

The first receiver appears correct; the second can return compressed bytes as
file contents. On the first receiver a compressed block can have physical size
equal to logical size after sector padding. The old sender inferred compression
from unequal sizes and lost the compression metadata on the second send. Fix
376027331 checks block-pointer compression and actual compressed-I/O state.
The issue explicitly reports clean scrub despite wrong contents; the relevant
comments confirm this, so neither successful commands nor scrub are integrity
oracles. Removing `-c` avoided the reported failure.

## Exact repository seam

Inspected vpsAdminOS default `origin/staging` at
**ff3450aad138e00d3be0e8a6b875b396d54d9e66**, read-only canonical bare clone.

- Add proposed **`tests/suite/zfs/send-recv.nix`**, using
  `import ../../make-test.nix ({ pkgs }: { ... })`, `testScript`, and normal
  RSpec `describe` / `it` / `expect` examples. Pattern:
  `tests/suite/zfs/boot-modes.nix:45`; RSpec harness example:
  `tests/suite/driver/rspec.nix:53`.
- Register **`"zfs/send-recv"`** beside existing ZFS tests in
  `tests/all-tests.nix:270`; proposed tags `ci`, `regression`. Reuse one guest
  through `tests/machines/vpsadminos/with-tank.nix`; standard kernel/ZFS selector,
  no historical kernel override. `tank` supplies only disposable backing storage.
- Keep this a focused storage regression using explicit `zfs send` commands.
  Existing `osctl/ct-send-recv` and `osctl/ct-local-transfer`, plus focused command
  specs, establish that application settings select the intended flags; they do
  not replace this two-hop, controlled-ashift regression.

## Controlled pools and isolation

Use two dedicated single-file-vdev pools `ashift-src` and `ashift-dst`, with
separate 512 MiB sparse backing files below a guest-only scratch directory on
`tank`. Recreate only these pools per ashift pair. Use an explicit mount root,
`cachefile=none`, and `zpool create -o ashift=9|12`; capture `zpool status -P` and
**assert leaf ashift with `zdb -C`**, rather than trusting the requested option.
Pool files are unique to this test and never shared with other cases.

This deliberately avoids the actual-sector-size pitfall: a block device with
4096-byte logical/physical sectors can force ashift 12 despite requesting 9.
The selected ZFS pin **481845fca6ae3f61ca2262c1a5693a58ae364650** explicitly
defines file-vdev logical/physical ashifts as `SPA_MINBLOCKSHIFT` (9) by default
in `module/zfs/vdev_file.c:45`, `:52`, `:185`. Assert the corresponding loaded
`vdev_file_*_ashift` module settings are 9 when exposed, and always assert actual
pool leaf values. A raw/loop-device alternative must also assert `blockdev
--getss` / `--getpbsz` are 512 before creating an ashift-9 pool. Unexpected values
fail fixture setup; do not silently skip or relabel the case.

Use unencrypted datasets with `compression=lz4`, `recordsize=4K`, `dedup=off`
and `copies=1`. Disable embedded-data on these dedicated pools if needed to
exclude embedded blocks from the reproducer; sends omit `-e` and `-w`. No
production pools, networking or container-image downloads are required.

## Bounded matrix and two-hop sequence

| Pool A ashift | Pool B ashift | Mode on **both** hops |
| --- | --- | --- |
| 9 | 9 | `-c -L`, and separately `-L` |
| 12 | 12 | `-c -L`, and separately `-L` |
| 9 | 12 | `-c -L`, and separately `-L` |
| 12 | 9 | `-c -L`, and separately `-L` |

For each of these eight examples:

1. Generate deterministic source contents and an independent baseline oracle
   outside both test pools; sync and snapshot `A/source@s0`.
2. Full send `A/source@s0` into **`B/first`**; verify its entire file set,
   contents and hashes against the baseline oracle. Preserve its received `s0`.
3. Full send **`B/first@s0` into `B/second`**; verify against the original
   baseline oracle, never by comparing second only with first. Check both
   received snapshots as well as mounted datasets.
4. Export/import B before further checks so subsequent reads traverse newly
   opened destination pool state; reread both received datasets against the
   same baseline oracle. Re-send after reopening for the critical 9→12
   compressed example if doing step 3 before reopening; simplest ordering is
   reopen B between steps 2 and 3, then reopen again after step 3.
5. Modify deterministic byte ranges in candidate files, add one file and delete
   another; construct a separate immutable expected `s1` manifest outside the
   test pools. Snapshot `A/source@s1`.
6. Incremental send with `-i @s0 A/source@s1` into `B/first`, preserving the
   example's compression mode; verify exact `s1` contents and immutable `s0`.
7. Incremental send **`-i @s0 B/first@s1` into `B/second`**; verify both versions
   from their independent oracles. Reopen B between these hops and after the
   second receive, then repeat content/hash assertions.
8. Scrub B with bounded completion wait; assert no read/write/checksum/permanent
   errors and repeat the content checks. Clean scrub alone never passes a case.
   Tear down the example's datasets; final cleanup destroys only the two named
   test pools and their owned backing files.

Holding `-L` constant isolates the `-c` change. Full and incremental coverage are
additional phases of each example, **not substitutes for receive-then-resend**.
There are eight examples and 32 data-send invocations before any diagnostic retry.

## Payload and proof that the fixture reaches the bug

- Three candidate files, each 1 MiB of exact 4096-byte records. For each record,
  generate a deterministic pseudorandom prefix from SHA-256 of a fixed seed,
  file name, record index and counter; fill the remainder with a repeated ASCII
  pattern. Prefix sizes 2048, 2560 and 3072 bytes provide a bounded range around
  the needed compression/sector-padding transition. Use a checked-in generator
  or inline fixture, not unseeded randomness or downloaded container contents.
- Include one 1 MiB deterministic high-entropy control, small exact text files
  and an empty file. Total baseline is about 4 MiB. Do not use all-zero files as
  the regression payload: they can become holes/embedded data and miss the bug.
- The generator computes expected bytes, size and SHA-256 **from its constructed
  buffers before writes**, saves reference files/manifests outside A/B, and
  returns manifest text to the runner. Check the source snapshot against these
  expectations before transfer. At each destination compare the exact sorted
  relative-path set, sizes, SHA-256 and byte-for-byte `cmp` with independent
  reference files, including after incremental additions/deletions. Report
  expected and actual hashes on mismatch.
- For the compressed **9→12→12** example, after sync use
  `stat -c %i` to identify candidate-file ZFS objects and capture detailed
  `zdb -dddddd <dataset> <object>` block-pointer output. Require at least one
  ordinary level-0 source data block with `compression=lz4`,
  `psize < lsize=4096`, and a corresponding first-receiver block still marked
  compressed with **`psize=lsize=4096`**. Inspect the same logical offset after
  second receive. Dataset `compression=lz4` or compressratio alone does not
  establish the trigger.
- The exact pinned `zdb` text representation/parser and whether these three
  candidate ratios hit the condition must be validated during implementation.
  These are explicit fixture acceptance gaps, not assumed evidence. If no block
  hits, fail clearly with block details and adjust the small deterministic
  fixture; never record a passing regression or skip. No historical broken build
  is requested merely to demonstrate failure; pin ancestry plus the block-shape
  precondition and two-hop content checks define the bounded evidence.

## Cold reads, cost and remaining checks

`sync` plus pool export/import (explicit `zpool import -d <scratch> ashift-dst`
for the uncached file-vdev pool) is mandatory before the concluding reads and
before resending the first receiver. It flushes writes, closes the pool and
avoids relying solely on source/receiver hot data. Linux `drop_caches` alone does
not flush ZFS ARC and is not a cold-read oracle. A guest reboot with explicit
reimport of the owned pools is a stronger fallback if implementation cannot
establish that the export/import path evicts relevant ZFS state; it is not a
reason to omit the checks. Reference data remains outside A/B and unchanged.

Expected cost assumption: one substituted standard guest, two sparse 512 MiB
pool files, roughly 4 MiB payload per case, 32 sends, bounded pool reopen/scrub
waits; target a few minutes of VM execution after build/substitution. This is
an estimate, not a measured duration. Allow a concrete per-operation timeout
(e.g. 60 seconds for these small sends, 120 seconds for scrub) and report the
first failure with logs instead of retrying the entire matrix blindly. No local
kernel build is expected or authorized by this plan.

When implementation is authorized: discover the registered test with
`./test-runner.sh ls 'zfs/send-recv'`, run focused quick checks and
independent final review, then execute the VM case under the monitoring skill.
Architect0 owns final fixture acceptance, scope and verification brief; lead
owns allocation. This plan does not prove compressed sends safe on every
deployed version, raw/encrypted streams, other compression algorithms or resume
tokens. No such coverage is implied.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-compressed-zfs-send/
