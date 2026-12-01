# Repin to the staging-26.11 snapshot

The user requested `staging-26.11`. `git ls-remote --exit-code --heads https://github.com/NixOS/nixpkgs.git refs/heads/staging-26.11` returned `fe08e4f8a90a7db0eeaa0916247187cf09ea4c71`. `nix flake update nixpkgs` locked that exact commit with `sha256-Jkhdk/locMfxHG3npg4pXTn7rETf1GWgXY4weTckd90=`. Its evaluated `lib.trivial.release` is `26.11`. `flake.nix` points to the immutable commit, not the moving staging branch; `original.rev` and `locked.rev` match. Comparing root-resolved lock graphs against both the published feature head and the upstream base confirmed that only the primary `nixpkgs` node changed. Independent `nixpkgsUnstable` still locks `2786a2a72088ecf32aea5b3ec52099e6a7cff78f`; historical guest sources are unchanged. See `repin-lock.log`, `repin-source.log`, and `repin-final-lock.log`.

## History

Worktree: `worktrees/2026-11-22-vpsadminos-nixpkgs-2611/vpsadminos`. Upstream staging base: `e9d55bada43c888ae91139d549d156a0831817de`. Published prior head: `d0765feaf50c8e43bddda561bfde14757942b17a` (retained locally at `2026-11-22-vpsadminos-nixpkgs-2611-before-staging-26-11`). New clean local series in order:

1. `14c6441284378525c7ecb10b6983406c7e9a0944` — existing host compatibility owner, amended to carry the new primary pin and branch provenance.
2. `375dab01f891f5b55ffafdebfe85094c5fb252c8` — existing guest owner, amended to expect the new candidate revision.
3. `37459feea82bf5c0467a7cce5820747431bdbb83` — replayed release version commit.
4. `f32af769c45e322d33b31a941600a0da7276ca9a` — replayed generated gem commit.
5. `003431a401ec887e197cd4a6e8e022ab659bb668` — replayed docs commit, new head.

`git range-diff <base>..<prior> <base>..<head>` shows only the pin/provenance in H and exact revision assertion in G changed; release, generated gems, and docs are patch-identical. Prior-to-new tree delta: `flake.nix`, `flake.lock`, `tests/nixos-container-templates-eval.nix` (three files, +7/-7). Base-to-head retains the original 89 files, +895/-363. `git diff --check` passed for both ranges. Active Overcommit 0.76.0 with cached Nix Ruby 3.4.11 and Nixfmt 1.5.0 passed pre-commit and commit-msg hooks on both amendments; no hooks disabled (`repin-history.log`). Earlier primary snapshot is not retained as a separate repin commit. No new migration, state version, gem metadata, documentation, image-tag, or protocol changes. `repin-range.log` has the exact range audit. No force-push or other remote mutation.

## Verification on `003431a401ec887e197cd4a6e8e022ab659bb668`

Ran `nix eval --no-write-lock-file --option eval-cache false --option allow-import-from-derivation false --raw "git+file://<worktree>?rev=<head>#<attribute>.drvPath"` for:

| Attribute | Result |
| --- | --- |
| `checks.x86_64-linux.os-eval` | `/nix/store/541171d78mmnyz1m0dnkn7nkykmn1mb9-vpsadminos-system-vpsadminos-26.11.git.003431a.drv` |
| `packages.x86_64-linux.toplevel` | `/nix/store/df2hyl178a5abnb6nj5c71x05cll4ip7-vpsadminos-system-vpsadminos-26.11.git.003431a.drv` |
| `packages.x86_64-linux.template-stable` | `/nix/store/486hl1vcv76n0lmrq34jcahgb59qdv06-tarball.drv` |
| `packages.x86_64-linux.template-impermanence-stable` | `/nix/store/nf3pv86zkapkprc2ync1zw1r7v2s6xwv-tarball.drv` |

`nix eval --impure --no-write-lock-file --option allow-import-from-derivation false --json --file tests/nixos-container-templates-eval.nix <attr>` passed for `inputLocks` (all eight exact generated URL and nested lock cases), `stable`, and `stableImpermanence` (full candidate guest configuration equivalence and persistence assertions). First dirty-tree input-lock check timed out during initial evaluation; final check passed after retrieving the unchanged unstable source. Exploratory `template-26-11` output names did not exist; these were command typos, not a product failure. See `repin-final-*.log` and `repin-guest-*.log`.

The before/after `devShells.x86_64-linux.{default,test-runner}` `drvPath` and direct `nativeBuildInputs` evaluations passed. Logical input lists are unchanged; all direct drv paths differ. Observed version differences are Ruby 3.4.12 → 3.4.13, Git 2.56.0 → 2.56.1, libffi 3.8.0 → 3.8.1, and test-runner zlib 1.3.2 → 1.4. Bundix revision, Nixfmt, make, LXC, MkDocs, ncurses, and nixfmt-tree versions unchanged. See `repin-shell-*.log`; these evals do not establish substitute availability or native/Ruby runtime compatibility.

No builds, CI reruns/cancellations, push, or deployment. Exact revised series and next review/CI decisions are lead-owned. [Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-22-vpsadminos-nixpkgs-2611/).
