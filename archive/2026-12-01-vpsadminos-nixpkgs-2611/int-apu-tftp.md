# Brno and Prague APU TFTP boot ordering

## Final result

Both actual configurations built as generation `2026-12-13--23-17-05` in 340 seconds, and the candidate was verified on CONFIG master at `4ec75825f6b726158a7ed9c9db53bd27dd4ddfc6` after the isolated boot passed.

## Cause and scope

The operator reported the same boot-time TFTP failure on both APUs. In the
Brno journal, `atftpd` failed to bind `172.19.254.253:69` at monotonic time
23.516756. The interface setup logged addition of that address at 23.557098
and completed at 23.762370. The service had only `After=network.target`.
`network-online.target` arrived at 31.566253 and the manual service restart
succeeded at 87.899909. The order and successful restart strongly support an
address race. The bind error did not include errno or establish UDP/69 ownership.
[Design and operator evidence](design.md#brno-and-prague-apu-tftp-boot-ordering-13-december)

CONFIG commit `4ec75825f6b726158a7ed9c9db53bd27dd4ddfc6`, tree
`fdc2dfa00896082e8bc4c879b14c450a58f608a5`, is the sole commit on base
`78d856c66250ceab5056957cf3bb2ca3c05f0c28`. Worktree
`configuration-int-apu-tftp`, branch `2026-12-13-int-apu-tftp-order`.
It adds `Requires=` and `After=` for `network-addresses-enp1s0.service` in
`cluster/cz.vpsfree/machines/common/apu.nix`. Only the two APUs import this
module. The earlier Brno-only drafts were superseded before publication. The
final series has one source commit, no pin streams, and no migrations.
[Complete history](int-apu-tftp-evidence-1/final-series.txt) ·
[Full diff](int-apu-tftp-evidence-1/final-diff.patch) ·
[Portal comparison](int-apu-tftp-evidence-1/comparison-final.log)

The required address unit is a retained oneshot. Its script synchronously
assigns the primary and secondary addresses and exits nonzero on address
failure. TFTP now waits for successful setup. Explicitly stopping the address
unit also stops TFTP. Both hosts retain their specific bind address, existing
carrier command, `multi-user.target` start, default restart policy and health
check. This change assumes the current scripted networking backend on both
hosts. The build carrier has a separate configuration and remains outside scope.

## Final quick checks

Normal Overcommit hooks, Nix parse, Git diff checks and a clean worktree
passed. The lock is unchanged. The exact Confctl projections use NixOS
`66c57d8321982360dbdfea29dc7815778ae28b97` and the existing Confctl carrier.
In both generated system unit derivation sets, only the TFTP unit changes.
Each TFTP unit changes solely its requirement and ordering directives. Both
provider unit and script derivations match the corresponding baseline, and
the existing `ActiveState=active` TFTP health check remains selected.

| Host | TFTP bind | Generated TFTP unit drv | Address provider drv |
| --- | --- | --- | --- |
| `cz.vpsfree/machines/brq/apu` | `172.19.254.253:69` | `cnyqrfn2si8fccc4h3pfwwwwwnni9dii` | `h4rmldyn787caiyvzr2d3vhfn0h3iv97` |
| `cz.vpsfree/machines/prg/apu` | `172.16.254.253:69` | `r76vycs68z8fl6nmcg4w5bi4v0h0l5w7` | `y0zqv7rqh5gn4c2h0j1bz4r356qrxa37` |

Brno's final unit and draft have the same ordering dependencies. The common
module renders the `After=` tokens in the opposite order, which changes the
derivation identity but preserves systemd's semantics. The first comparison
assertion omitted Confctl's default health retry fields. The corrected check
requires the actual 60-second timeout and three-second cooldown, and passed
against the same saved projection.
[Hooks](int-apu-tftp-evidence-1/commit-both-final.log) ·
[Projection](int-apu-tftp-evidence-1/both-final.json) ·
[Unit and script checks](int-apu-tftp-evidence-1/both-final-quick.log)

## Build preparation and remaining verification

`confctl ls 'cz.vpsfree/machines/{brq,prg}/apu'` selected exactly the two
physical APUs. The proposed normal build is `confctl build --yes --max-jobs 2
--cores 4 'cz.vpsfree/machines/{brq,prg}/apu'`. The exact dry plan includes
both host systems and their shared auto-rollback. It selects 178 derivations
and 23 substitutes, with 857.7 MiB to fetch and 926.3 MiB unpacked. The
baseline has the same counts and transfer. Existing host prerequisites include
firmware, the 6.12.121 initrds and module shrinking, Prague's `vpsf-status` Go
modules and binary, and Sachet. No base kernel compilation is planned. A
separate dry plan to materialize just the two TFTP units and two address
units and scripts selects six small derivations and zero substitutions.
[Selection](int-apu-tftp-evidence-1/confctl-selection.log) ·
[Full dry plan](int-apu-tftp-evidence-1/both-build-plan.stderr) ·
[Baseline dry plan](int-apu-tftp-evidence-1/both-baseline-build-plan.stderr) ·
[Unit-only dry plan](int-apu-tftp-evidence-1/units-only-plan.stderr)

Independent reviewer0 returned zero findings and the lead accepted the source
and rendered evidence. The branch was published through the declared CONFIG
development environment. Canonical SSH verified the feature ref at exact
`4ec75825f6b726158a7ed9c9db53bd27dd4ddfc6` and master at `78d856c6` after
publication. The lead sequences the released host builds, implementer5's
isolated boot fixture and the eventual merge. No production boot, activation
or deployment was performed in this package.
[Push transcript](int-apu-tftp-evidence-1/push.log) ·
[Canonical remote refs](int-apu-tftp-evidence-1/published.refs) ·
[Representative boot fixture](int-apu-tftp-native.md) ·
[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
