# Aitherdev Nix root cleanup

On 12 December 2026, the operator-authorized cleanup removed **599 obsolete
registered symlinks** belonging to this initiative on `aitherdev`. Their 567
distinct targets cover completed or superseded builds, hooks, comparisons, VM
fixtures and image checks. All 599 links were verified absent after unlinking.
All 69 retained links were rechecked against their exact targets and all 40
distinct retained targets were present.

## What stayed rooted

- **52 CONFIG registrations** protect four normal generations each for
  `int.utils`, `prg.proxy` and `build`, including their selectors' targets,
  inputs and rollback programs. The final toplevels are `92jbddnp…`,
  `m1xrxjs6…` and `61v6azwa…` with `vc6g828i…` for rollback. The previous
  toplevels `1zjck2ya…`, `g1zs3hrw…` and `62y1gmyb…` and the older
  `xx7hfhfc…` rollback program remain protected. The older generations await
  the authoritative rollback inventory. Owner5 recorded the exact registration
  set in CONFIG's ignored
  `.gems/default-refresh-20261212/disposable-cleanup-1/config-roots.txt`.
- **17 OS recovery registrations** protect historical staging source, the
  archived 39f source, the d2ed source archive, seven recovered historical
  livepatch outputs, three rare 6.12.48 kernel/dev/ZFS outputs, and the four
  producer/runner/output links for the exact c421-to-606b rolling fixture.
  The original H boot-image file also remains in owner1's held data. The old
  sources and artifacts are retained for recovery of those exact historical
  bytes. [Source provenance](A-artifacts.md) · [Rolling fixture](H-runtime.md#older-boot-rolling-fixture-preparation-12-december)

## Squashfs images and storage

| Disposition | Store path prefixes | NAR bytes |
| --- | --- | ---: |
| Seven obsolete images lost their session protection | `bvfsrn16`, `mav6pill`, `r801m09g`, `n9r38jw4`, `zl198qz5`, `84lqh15i`, `vlbmyh19` | 3,619,226,384 |
| Four builder generation images remain rooted for CONFIG recovery | `2c9kdrca`, `swlm18ry`, `1d7pm7x2`, `gamfavfj` | 1,673,224,640 |
| The exact c421 boot image remains rooted for OS recovery | `g5iz1m5v` | 1,524,813,936 |

The selected closure contains 12 distinct squashfs outputs: seven obsolete VM
images, four protected builder images and the additional c421 recovery image.

The retired targets' deduplicated reference closure contained 29,947 paths
and 20,119,736,832 NAR bytes. After subtracting paths reachable from all
other registrations in the baseline, the read-only local graph estimates
**2,644 paths / 12,277,573,328 NAR bytes (11.43 GiB)** newly eligible for
collection. This includes the seven obsolete images. The comparison uses a
single post-unlink SQLite read transaction and models `keep-derivations = true`
and `keep-outputs = false`. It counts elapsed baseline temporary roots as
protected and cannot see registrations created after the baseline. This is a
scoped eligibility estimate. All 567 retired targets were still present in
the store graph after unlinking. No store collection was requested.

The separate root-free directory cleanup measured **16,601,686,016 allocated
bytes (15.46 GiB)** removed. The NAR estimate describes potential future
collection and is reported separately from this measured allocation reduction.
[Independent directory cleanup receipt](storage-cleanup-implementer1.jsonl)

## Evidence

The baseline yielded 30,043 rows. The selected inventory contains 612
registrations under exact session worktree, tracking or full per-user slug
paths and 56 aliases corroborated by the session's build/fixture receipts.
Each selected path was checked against its exact registered target, ownership
and symlink identity. Worktree and tracking links passed Git's ignore and
untracked checks. Exact link and target use was screened through local process,
temporary root and mount evidence. Five shared target protections were
validated independently against surviving registrations before the session's
obsolete aliases were removed. The read had ordinary process permission
limits, and the files below retain the exact coverage and joins.

The baseline daemon read pruned already-dangling auto-registration links as
part of its normal root enumeration. This cleanup only unlinked its explicitly
inventoried user links. The initial dead-list attempt timed out with zero rows.
No full-store dead-list retry was needed for the estimate.

Raw locally held receipts are Git-ignored under `storage-root-cleanup-1/`.

| File | SHA256 |
| --- | --- |
| `roots.before.raw` | `6222724a9f78f547a1453dd6e8a7a9938f93a1fd3d36eeb50574d533797e45b3` |
| `inventory.jsonl` | `8d159b0ffd7b44b53a1cde9978e199d1a3cf239b6149415c2a67fd2253086a99` |
| `unlink.jsonl` | `4e7fb5f683f84dd7b773cd5c1a0593267fd89211cae85f9d03e35cf7e046c854` |
| `unlink-shared.jsonl` | `33d40f92cab1c634b89bd6d46526ba2bba6b160d37d12f233b7555adf8ac9125` |
| `account.json` | `46932602f4c9e9d67b2157b104ac32469d1d250e93372e998611bbc555473045` |
| `candidate-eligibility.jsonl` | `a2cae9513e92e816d8693f8d806b91e79e2bbc9f754d43833bf0cecbcbad9485` |
