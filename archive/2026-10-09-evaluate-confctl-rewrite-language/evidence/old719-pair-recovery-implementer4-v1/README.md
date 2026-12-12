# Exact old719 pair recovery preparation

The original recipe is recoverable from retained committed configuration
`0c557149fd4e6e653cd876b16382559efbb548e4`, tree
`289a519fbc66bb49e4b533735121168c5024991b`, without using the dirty checkout.
The three uncommitted preparation files remain unchanged; final SDK adoption
remains deferred. This packet was prepared by static reads only. No Nix
evaluation/build, Go/application runtime, fetch or configuration mutation was
performed. The supplied Nix expression is unexecuted, including syntax checks;
root owns its evaluation and any correction, realization and acceptance.

## Root watcher commands

From the tracking directory, the bounded identity evaluation is:

```sh
nix eval --extra-experimental-features 'nix-command flakes' --impure --json \
  --file evidence/old719-pair-recovery-implementer4-v1/recovery.nix \
  --apply 'value: value.identities'
```

The expression fetches **only local committed Git source**, imports the original
`extensions/default.nix` with the exact recorded caller Nixpkgs and Ruby overlay,
and asserts every original output/derivation below before exposing the outputs.
It does not evaluate the modified worktree or the full old prototype shell.
If an identity assertion differs, retain that result; do not substitute a
different pair. If the identity evaluation passes, the corresponding build is:

```sh
nix build --extra-experimental-features 'nix-command flakes' --impure --json \
  --file evidence/old719-pair-recovery-implementer4-v1/recovery.nix \
  package registry --no-link
```

These are commands for root's fresh watcher, not runs performed here. Use its
ordinary declared Nix and verification policy. Preserve/root **all three** source,
package and registry paths in the existing owned operation root until the guest
image/closure includes them; rooting only the executable does not retain the
finite source used separately by the site fixture. No new audit/capture tree or
source copy is required for this packet.

The exact original flake route is also retained: the accepted build command was
run at clean configuration `0c557149` and selected `.\#confctl-go-prototype`,
`.\#vpsfree-confctl-ext`, `.\#confctl-extension-registry` and
`.\#devShells.x86_64-linux.confctl-go`. Its original argv included `--offline`,
`--no-write-lock-file`, `--option substitute false`, `--option builders ''`,
`--option allow-import-from-derivation false`, `--no-link --json -v`.
It passed native0/32.32106059975922s. The proposed direct import above selects
only the needed site outputs, with exact identity assertions instead of
rebuilding the unrelated prototype/shell. Those historical restrictive flags
describe the old observation, not a new substitute/network grant.

## Expected identities and dependencies

| Item | Exact original identity |
| --- | --- |
| Filtered source | `/nix/store/4saaigl8h3scvc3lhgm05ng1lipkyy1j-vpsfree-confctl-extension-source` |
| Package | `/nix/store/m734477dmzyd7ci45vgj9wwgjw9v4cyr-vpsfree-confctl-ext-0.1.0` |
| Package derivation | `/nix/store/2wa6fgbz5hpfahk4cs8bs88vhfnrf8fi-vpsfree-confctl-ext-0.1.0.drv` |
| Operational registry | `/nix/store/k9bs4xba66vl7g8cjrzppy2c5ncgksx2-confctl-extension-registry.json` |
| Registry derivation | `/nix/store/m1fql4q90qpm0pwskk3smjqhlg1spkk7-confctl-extension-registry.json.drv` |
| Application vendor output | `/nix/store/5hdqlf5bh3g3ba5dxbndx18v83i89i0w-vpsfree-confctl-ext-0.1.0-go-modules` |
| Application vendorHash | `sha256-MpAABlGxZ0PcTpdiKVAwcrmfi+367zuuu3WH5ipsg/4=` |
| Caller Nixpkgs | `/nix/store/1ffpr0yhnxfkyj467rjjxfzsmc9564qb-source`, x86_64-linux, Ruby3.4 overlay |
| Nixpkgs locked revision/hash | `7c8764b7c7b09b34f632464276218ef9090eaa11`, `sha256-MWhktfFtFE8Jl7bf9Pkp7TR5MSdYCjCswSo0Gkb4ywc=` |
| Declared compiler | Go1.26.8, `/nix/store/h3rc4y3szd0391wryw9hslrijdvni030-go-1.26.8` |

SDK is unchanged public
`github.com/vpsfreecz/confctl v1.0.1-0.20261010191747-719363dbce6d`,
sum `h1:0m9lfz/WupZNrNtzR32JrEmf5y1KGHlyRN3qJDY9drA=`,
go.mod sum `h1:7DPDEtyyh6HeQ/0d+/xnIxjWXKqW5TSsdVl1I6hwGis=`.
There is no local replacement or internal-core import.

**The old operational package does not use the later hook proxy output.** Its
committed default.nix uses ordinary vendoring with the application hash above.
The separately computed current719 hook file proxy was
`/nix/store/9701dawm4wjfzb2vdmq4bs0d6j9cawlp-vpsfree-confctl-ext-0.1.0-go-modules`,
hash `sha256-DlJ/GcftQwG029Es278zjfrS1/fhWkzsNUzQKj5rhxk=`. It is not required
to restore this old pair; adding the current proxy exposure would change a bound
source file and yield the different i5bzzp/0bz696/v4n8 candidate pair. Neither
proxy nor dependency version/hash is updated by this recipe.

Static presence read found caller Nixpkgs still present, but both old derivations,
all three selected old paths, the application vendor output and the later hook
proxy output absent. An old `.drv^out` build alone therefore cannot currently
recover the pair. Evaluation must regenerate the derivations/source first;
realization may need ordinary substitutions or public SDK acquisition under
root's selected watcher policy. The complete dependency graph was deliberately
discarded during cleanup, so this is no claim that all build inputs remain local.

Historical executable SHA256 is
`c4811ab6ae4c5504621f19aaae9f1c024805ce4d6e321268c433e3725b5c5118`
(2471432B). Historical registry SHA256 is
`16ecb98179fb82e810453190b3b2cb3aad95ddddf404e19a532d0f00224f0c2d`
(1989B). Root should compare fresh outputs to those observations; exact store
identity alone is not a new byte/readback acceptance result.

## Immutable source binding recovered from Git

The committed producer filters exactly the ten regular bound files below into
the named `builtins.path` source. All ten committed hashes match the archived
pre-build source receipt. No source NAR hash was recovered from the compact
receipts inspected; none is guessed. The exact expected content-addressed source
store path is asserted by the recipe, with this complete finite file binding:

| Path | SHA256 |
| --- | --- |
| `flake.nix` | `a4ad8be0be8eac43ec40d28a2a61351a91fedf245c4f118e11152f308a004851` |
| `flake.lock` | `4b90cc83e1cbfa6adfe15f76c0bb23abc9df432426fe9e9ccc719a8a815fed9f` |
| `extensions/go.mod` | `7d15cc548673f169e601f928ec6d75e02aed33004568eee28a6c484f2a134d86` |
| `extensions/go.sum` | `5829394661dd3a38b579d15ab46cba087c77316807ec80f2cf24c7776c8ab7c4` |
| `extensions/default.nix` | `6aea6111c633fd4f2d2195a2e4128aec8380e2adce7f0ba2a6db4e405f7bde92` |
| `extensions/registry.nix` | `ae3a6a6fa158d7c3d294503a1db828f34b9a96d219dbfa1677b9daee6887a619` |
| `extensions/cmd/vpsfree-confctl-ext/main.go` | `2bd4f7ab8208e441af52a1b0347f34f4c95905132c4a7f245bdb1cfd86b06ff0` |
| `extensions/internal/site/site.go` | `321c4b1d121c591fccd42455ee84152acb94f87bd85457cafa6763b419c844cc` |
| `extensions/internal/site/site_test.go` | `668a1268b8100ebf148a3483d9b44b0ebd3ed924d40d6a4a0fceb4ac7866b92e` |
| `extensions/internal/site/protocol_test.go` | `fa2e61c911e439f487aa12cf60fa6883f6776242ba8d8d5f9341ee0ad2e8cff4` |

## Original receipts and current failure

- `evidence/stage2-c-configuration-package-acceptance.json`: original actual
  argv/status, exact derivations/outputs, package tests/vet and registry hash.
- `evidence/tmp-cleanup-2026-10-15/retained-temporary-evidence.tar.gz`, members
  `2026-10-09-evaluate-confctl-rewrite-language-stage2-c-config-package-build-v1/outputs.json`,
  `...-stage2-c-config-quick-v2/source-before.json` and
  `...-stage2-c-config-prereq-restore-v1/acceptance.json`: exact outputs, pre-build
  source hashes and vendor/compiler/source prerequisites.
- Same archive, `confctl-current-site-selectors-v1/{selectors.nix,selectors.stdout}`:
  later direct-import caller Nixpkgs/overlay and distinct current-candidate outputs.
- `evidence/tmp-cleanup-2026-10-15/remaining-current-receipts.tar.gz`, member
  `confctl-installed-selection-template-v6.nix`: actual v6 old719 source/package/
  registry strings with explicit Nix store contexts. No hidden site rebuild.
- `evidence/public-signal-installed-v1/{selection-eval.stderr,batch-status.json}`:
  selection-eval native1/26.222303854301572s; application `1ee0ad95`, fixture
  `421b21ce`; VM unreached. Actual diagnostic names missing package m734477.
  All three selected paths are now statically absent; that later observation
  is separate from the first path reported by Nix.

Identity check native0 `a31281` matched the bound tracking slug; both DEV_SESSION
variables absent (`bc8b4c`); native live roster `16a61e` retained imp4
Sol/xhigh/implementation/workspace_write. Config HEAD and published session refs
remain `0c557149`; only the existing three candidate paths were dirty. No index,
ref, branch, pin, manifest, vendorHash or SDK changes were made. Root owns shared
state/portal integration and any fresh execution; session remains open.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
