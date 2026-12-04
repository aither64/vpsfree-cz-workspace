# P3: NixOS guest template contract

Accepted investigation by implementer3. Compact retention of lead report
`a1896b20-bd8b-4bdb-b6e8-e52825cf2479` and architect report
`a60805d6-c4db-4169-b88f-ebfd4c79d42e`; no additional investigation or application
work. Implementation awaits the architect's design release and lead assignment.

## Evidence and settled boundary

Verified session `2026-12-01-vpsadminos-nixpkgs-2611`. Current source head was
`dbd38e95490e319f0042302c1baac101c5b490b8`, with clean worktree. Prior ordinary
source (sensitivity verified by architect0) was read-only reference:
`e9d55bada43c888ae91139d549d156a0831817de` to
`7d58228a64f4d5af44cb72206e84552442495bb6`. Read applicable guidance,
`PORTING.md`, `docs/containers/nixos.md`, source routes and tests. Inspection and
Git diff/hash comparisons only; no Nix evals, builds, publication or promotion.

Primary ref is `release-26.11`. Generic `template`/`template-stable` and
impermanence aliases track primary 26.11. Numbered images use explicit
`template-{25_11,26_05,26_11}` and corresponding
`template-impermanence-<release>` outputs. Unstable remains independent.
Repository latest/stable tags are separate: both variants remain at 26.05 until
official release evidence plus successful template builds. No publication is
authorized. Raw latest-stable module and legacy `nixosConfigurations` stable
exports stay compatible with 26.05; release-aware selectors gain 26.11.

## Exact lock roles and retained pins

Source lock roles follow edges, not node spelling:

| Role / edge | Revision |
| --- | --- |
| Host/current primary: `root.inputs.nixpkgs -> nixpkgs_2`, original nixos-26.05 | `9aa1957a97793db1ac0df0b9f6a9d1da286a24f9` |
| Independent unstable: `root.inputs.nixpkgsUnstable` | `e713fda5ec9fad59317d86214b1ee646a11896ea` |
| Impermanence dependency: node literally named `nixpkgs`, nixos-unstable | `e4bae1bd10c9c57b2cf517953ab70060a828ee6f` |
| Impermanence | `fa627f4c8b8e92f58f58a73d99ee4e1304e64eb2` |
| Home Manager; nixpkgs follows `[impermanence,nixpkgs]` | `c47b2cc64a629f8e075de52e4742de688f930dc6` |
| Nonflake netlinkrb | `d9de53d843d2586ffa5b7b404887fa801c697ddf` |
| Nonflake ruby-lxc | `004bf35eb90d41ba60b347b5b1e73d868a4f95d9` |

Guest-root nixpkgs is the selected guest; embedded vpsadminos nixpkgs remains
host/source nixpkgs. Preserve 25.11 fixture
`b6018f87da91d19d0ab4cf979885689b469cdd41`, hash
`sha256-twXPFqFsrrY5r28Zh7Homgcp2gUMBgQ6WDS98Q/3xFI=`. Preserve current
26.05 revision above, hash
`sha256-n1a5xx+EsopmJXtW7iCKm/ZdWxndx4FJT8ZFpGbvkXo=`. Prior port's
historical 26.05 was older `94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd`, hash
`sha256-IEuDsf80ubivfpidbRsIm30HVo7PZIdZt1stRsbaY4Y=`; do not replay it
instead of the fresh baseline without a reason.

Current generated lock omits netlinkrb/ruby-lxc. Adapt only existing
`template-flake-lock.nix`: pass actual parsed source lock, copy non-root nodes
to `vpsadminos-<source-label>` preserving every field including `flake=false`,
rewrite string edges to copied labels and follows arrays to
`[vpsadminos] ++ originalPath`, and use rewritten source-root inputs for embedded
vpsadminos. Source-root references map to vpsadminos. Separate guest root exposes
selected nixpkgs, vpsadminos and optional impermanence pointing to the same
copied dependency; preserve exact source Git revision behavior. One edge helper
and node map suffice. No generalized resolver/framework. Assert complete
transformed source graph equality and exact guest root; Home Manager follows
`[vpsadminos,impermanence,nixpkgs]` in both variants.

## File dispositions

| Files | Retain / rework / drop recommendation |
| --- | --- |
| `nix/flake/outputs.nix` | Add 26.11 registry/derived alias and forward source lock/guest records. Root flake files remain P1-owned. |
| `nix/flake/packages.nix` | Reuse selected-input `mkNixosTemplate`; numbered historical/26.11 outputs and primary generic aliases. |
| `stable/historical-nixpkgs.nix` | Small immutable 25.11/26.05 records may follow prior approach with current baseline pins; no broad root-input expansion. |
| `stable/base.nix` | Select `vpsadminos-${lib.trivial.release}.nix`; unconditional latest-stable import mismatches older images/generated selectors. |
| `stable/vpsadminos-26.11.nix` | Add self-contained leaf. Prior 26.11 is byte-identical to current 26.05 leaf; fresh upstream eval still needed. |
| Lock renderer; stable/unstable `minimal.nix` and `impermanence.nix` | Pass complete source lock and selected guest node; retain generated content and copy-if-absent behavior. |
| `template-flake.nix` | Existing ref rendering handles release-26.11; prior original.rev support only if intentionally retained. |
| `image-scripts/include/nixos.sh` | Current numbered channels all collapse to stable. Explicit mapper to 25_11/26_05/26_11/unstable; unknown fails before copying/building. |
| New `images/nixos-26.11{,-impermanence}/{config,build}.sh` | Reuse existing metadata, persistent/nix dataset binds and 10G refquota. |
| `os/configs/image-repository.nix` | Add numbered 26.11 entries without tags; preserve 26.05 latest/stable and unstable tags. |
| `os/Makefile`; generic osctl image-repository modules/consumers | Retain unchanged: arbitrary suffix already works; consumers do not choose guest releases. |
| Guest checks/fixtures; `docs/containers/nixos.md` | Extend existing coverage and explain release/output/lock distinctions; no new infrastructure. |

Retain historical leaves22.11..26.05, raw latest-stable/unstable modules/exports,
root guard, old impermanence24.05/25.05 files and existing image storage layouts.
Current25.11 differs from26.05 only in resolved fallbackDNS option spelling;
raw stable equals26.05. No retirement evidence supports deletion. Drop prior
monolithic flake wiring (now split), stale exact fe08e4 staging primary,
26.11-to-generic-stable image routing, partial synthetic graph and hardcoded
expected primary SHA tests.

## Focused acceptance checks

- Modules eval: retain synthetic22.11..26.05 selector/alias matrix, unsupported
  21.11/99.99/26_05/unstable/empty, real24.11/25.11/26.05 option trees and
  stateVersion22.11. Add real26.11 and grouped/underscore/selector parity;
  preserve explicit unstable and legacy behavior.
- Template eval: extend actual rendered first-boot files from current four cases
  to25.11/26.05/26.11/unstable times plain/impermanence. Assert actual release,
  stateVersion, ref/revision/hash, matching versioned image module, generated
  selector, complete transformed source graph, numbered/generic tarball drvPath
  equality and persistence contents. Current manually injected guestInputs plus
  selected lock fields do not prove generated lock closure.
- Existing aggregate shell: actual mapper assertions including26.11->26_11 and
  unknown-channel failure; updated known-release diagnostic; optional malformed
  26_11 negative; include existing image-repository eval.
- Standalone eval: copied25.11/26.05/26.11 plus raw stable/unstable files against
  true matching guest inputs. Repository eval: both suffixes25.11/26.11 untagged,
  26.05 latest/stable, unstable unstable; retain host osvm drvPath eval.
- Release fixtures: retain immutable24.11/25.11, decouple26.05 from host, add
  primary26.11. Persistence fixture/check and `checks/default.nix` must stop
  injecting host nixpkgs as guest26.05; use retained real26.05.

Preserve old persistence source `1150e37b1cc997b1728f2fda806a3433ef55b798`,
hash `sha256-PdZ1g1KtuxL/3T1E01jKhj3Npmkd4G8EJIzS0OSiaMA=` and every
25.11/26.05/unstable comparison/VM variant. It has no26.11 leaf: do not add26.11
to its old-to-new loop; use fresh/standalone/template assertions or a separately
justified new-only persistence case. Retain pre-allocation ordering, baseline
ordinary/sysusers/userborn equivalence, dry activation, topology/override
assertions, shell fault cases and real-allocator VM checks for IDs/maps,
payload hashes/ownership/machine-id, switch/restart and fail-before-allocation.

Proposed quick checks after implementation assignment (not run in P3):

```sh
bash tests/nixos-container-eval.sh
nix eval --raw .#checks.x86_64-linux.nixos-container-persistence.drvPath
```

Also evaluate selected numbered/generic template drvPaths. Builds, image smoke
and retained VM persistence tests belong to the architect's reviewed longer
check plan; evaluation alone cannot establish boot/rebuild or publication.

Proposed guest boundary: template modules/records/leaf, guest outputs/packages,
helper/new image dirs, guest checks/fixtures/docs. P1 retains root inputs/host
port; P4 host upgrade/recovery. Sequence shared outputs.nix and
checks/default.nix wiring explicitly. Capacity available; awaiting assignment.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
