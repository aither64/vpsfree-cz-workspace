# Configuration review evidence

The configuration package is committed and quick checks passed. The review range starts at `99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9` and ends at `da9f12e1c9d7c5c4782544520437a027de993735` on `2026-12-13-nixos-26-11-upgrade`. A fresh SSH `ls-remote` confirmed that configuration `master` is still the base. The working tree and index are clean. The daily workflow runs on a schedule or manual dispatch. This is a high-risk review because it changes production host versions and root SSH authorization. The accepted [configuration brief](design.md) defines the scope and verification.

## Complete series

| Commit | Scope |
| --- | --- |
| `cfbc504cbadd6623cb0d741822529bb6008d4126` | Update the root confctl input to current master. |
| `edd5a07298337debb96b6f57cfdfdbd047bb49c4` | Update the root vpsAdminOS staging input through the `os-staging` channel. |
| `f455b04b7a44858c0f1753d6c96c68ff827d3a39` | Switch the site URL to `nixos-26.11` and update `nixos-stable/nixpkgs` in the same commit, preserving confctl’s generated message. |
| `61e2164136a7ab33bbca6a1638e1732ed9e50b3b` | Remove the raw `worker_processes` directive from images, ISO and WWW. |
| `da9f12e1c9d7c5c4782544520437a027de993735` | Remove martyet’s root administrator key assignment and definition. |

The final diff covers six files. `flake.nix` and `flake.lock` carry the input changes, `data/ssh-keys.nix` carries the key removal, and the three nginx hosts change their `config.nix`. Each dependency stream has one final update. The original generated nixpkgs commit `13c8c59` was amended before publication to include its corresponding `flake.nix` declaration. That intermediate commit is outside the final range. There are no migrations or externally consumed intermediate changes. All thirteen `system.stateVersion` settings are preserved.

## Input identity

| Logical input | Published ref | Locked revision | Locked NAR hash |
| --- | --- | --- | --- |
| `confctl` | `vpsfreecz/confctl` `master` | `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17` | `sha256-cHMt9s1O/ruGbE80PgS34SWyFed0LJqciL5AuYiGlLU=` |
| `nixpkgs` | `NixOS/nixpkgs` `nixos-26.11` | `ff8c1669a92f2e940794464130164ea73ed8c9a6` | `sha256-8pBgmprtVWV3hA7J31K7NwHl9W8G9B27mjrBEAHa/yM=` |
| `vpsadminos` | `vpsfreecz/vpsadminos` `staging` | `9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2` | `sha256-JvgqigMWt6kMPM+rYrTRWOVg8T6D7qxNI80DIstoM=` |

Fresh `ls-remote` reads confirmed all selected revisions. The semantic comparison starts at `nodes[root].inputs`. It checked 22 baseline and 23 final logical edges, with eight changed. Three are the requested root pins. The other five are confctl’s own `vpsadminos` and that dependency’s `impermanence`, `nixpkgs`, `nixpkgsContainerStable` and `nixpkgsUnstable`. Both vpsAdminOS subgraphs match their exact upstream source locks, accounting for the existing site `vpsadminos/nixpkgs` follows override to root `nixpkgs`. Confctl still follows its own `vpsadminos/nixpkgs`, and that nested OS selects `66c57d8321982360dbdfea29dc7815778ae28b97` for its host and stable-container nixpkgs. The complete graphs are reproducible from `flake.lock` at the two exact configuration revisions.

All thirteen effective build plans select the resolved site input paths `/nix/store/plv709pf2qpqbqbzs22ymisasyxryy4k-source` for nixpkgs and `/nix/store/rbcsmmwq2nygb9a6zx42jp0kb4bavvx6-source` for vpsAdminOS. Nix reports the exact root SHAs and NAR hashes above, and the nixpkgs source reports release `26.11`.

## Existing confctl metadata discrepancy

At both confctl revisions, `mkRoleInfo` indexes the lock node by its input name. The final site’s `root.inputs.nixpkgs` points to `nixpkgs_3`, while the node literally called `nixpkgs` belongs to a transitive `nixos-unstable` input. Both baseline and candidate therefore report `e4bae1bd10c9c57b2cf517953ab70060a828ee6f` in the per-machine nixpkgs info. The baseline also reported its nested OS revision `67fcc17372d175b036706a1459a8b471bfc225e0` while actually using site OS `c421d5ec44b6ca3192d3fa436fbfbe075bf485e4`. The candidate’s nested and site OS revisions happen to agree. The baseline’s actual nixpkgs source is release `26.05` at `d80303f81960ce9fb2a936d5346dc2d84b847b6f`. [confctl input handling](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/nix/flake/mk-confctl-outputs.nix#L256)

The misleading rev reaches `/etc/confctl/inputs-info.json`, build-generation input labels, the input comparison used by `confctl status`, and input changelog/diff reporting. Status compares the toplevel when it has a target generation. `confctl status --generation none` relies on the per-input metadata and can report misleading input equality. System evaluation uses the role’s input name to select the flake input object. Generation reuse compares the resulting toplevel and real input paths. The selected `deploy --reboot <machine> boot` path compares toplevel/profile paths when deciding whether to skip and activates the selected generation’s toplevel. Correcting this metadata belongs in confctl. Changing follows or adding a site input override would change the established dependency graph. Renaming a generated lock node would depend on its incidental spelling and would be fragile on regeneration. [generation creation](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/lib/confctl/nix.rb#L101) · [deploy and status paths](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/lib/confctl/cli/cluster.rb#L46)

After each boot, compare the remote `readlink -f /run/current-system`, `readlink -f /run/booted-system` and `readlink -f /nix/var/nix/profiles/system` against the exact built and recorded toplevel. Require `nixos-version --json` to report `nixosVersion` beginning with `26.11.` and `nixpkgsRevision` equal to the full site root SHA. Require `/etc/confctl/configuration-info.json` to record the exact clean deployed configuration revision. The evaluated graph and rooted output together establish the confctl and vpsAdminOS sources. Live service and access checks remain part of the rollout. [NixOS version implementation](https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/nixos/modules/installer/tools/tools.nix#L53) · [confctl configuration metadata](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/nix/modules/confctl/configuration-info.nix)

## Quick checks

- Ran the repository’s bundled Overcommit for every commit and `bundle exec overcommit --run` on the final head. Nixfmt and `git diff --check` passed. The generated confctl and vpsAdminOS commit history produced nonfatal message-width warnings. The original generated messages were retained.
- Ran `confctl inputs channel ls`, `confctl inputs ls` and `nix eval --json .#confctl.machineKeys` in the final repository shell. This confirmed the expected channels, roots and thirteen machine keys.
- Ran `nix eval --max-jobs 0 --option allow-import-from-derivation false --no-update-lock-file --no-write-lock-file --raw .#confctl.toplevel.<flakeKey>.drvPath` for each machine, first five representative roles and then the remaining eight. All succeeded. Every derivation embeds the `26.11.20261212.ff8c166` version. Queried the declared outputs with `nix-store --query --outputs`.
- Evaluated the base and candidate key data and compared both by key material. The only removed key fingerprint was `SHA256:cDYEb6SXPGdMwTdBYYjmkAUtUfq3YL3hUtv/QUO4Yqw`. The committed tree contains neither its former blob nor its name. Each of the thirteen toplevel derivation graphs contains the same rendered root authorization file with the three expected keys. The cache closure also contains its separate push authorization file. The base authorization profile and cache account definition are preserved.
- Inspected the actual derived nginx configuration text. Images, ISO, WWW and proxy each have exactly one `worker_processes auto;` before `events` and `http`, in the main context. The three touched source files differ from the base only by removing the duplicate directive.
- Evaluated the shared runner service against the locked nixpkgs and verified package 2.338.2, persistent `run --startuptype service --once`, runner group, control-group cleanup, GC timer and both job hooks. The upstream listener still implements `RunOnce` separately from ephemeral registration. The repository’s `bash configs/gh-runner/test.bash` passed. Per-runner scope and label definitions are preserved. [runner source](https://github.com/actions/runner/blob/v2.338.2/src/Runner.Listener/Runner.cs#L276) · [runner operations note](https://github.com/vpsfreecz/vpsadminos-org-configuration/blob/99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9/configs/gh-runner/README.md)

Individual rollout execution belongs in the session rollout record. The maintained runner documentation already covers the applicable hook and job-handoff contract. The configuration change preserves its documented operator workflow. This package’s quick result is evaluation. Independent review, builder realization, inspection of the realized nginx/SSH files, serial boot and service verification remain.

## Evaluated toplevels

These are declared output paths for the evaluated candidate. A rollout receipt must verify the corresponding realizations and roots on the builder before relying on them.

| confctl machine | Derivation | Declared toplevel |
| --- | --- | --- |

| `org.vpsadminos/int.builder` | `/nix/store/sdb1ahxk23kbvic3m0fwmvgw1dkp2rq4-nixos-system-builder-26.11.20261212.ff8c166.drv` | `/nix/store/fa63kvajq9xz4c9dm4vqi5hp09jz5i2d-nixos-system-builder-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.cache` | `/nix/store/1y97skq8cjz5d2qqrxqrg2psjm76c8vw-nixos-system-cache-26.11.20261212.ff8c166.drv` | `/nix/store/44zqmxdplr41y0c321cwssv3rdrmhc9c-nixos-system-cache-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.docker-registry` | `/nix/store/mq91f47r2nc2vml8hrbrqgxlaajqiy7v-nixos-system-docker-registry-26.11.20261212.ff8c166.drv` | `/nix/store/ada7r7msqlqr6nzl7fh3p8z7sjxarzv0-nixos-system-docker-registry-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner1` | `/nix/store/yzmfi1qglk0m2j8gw922zfray90fy2hl-nixos-system-gh-runner1-26.11.20261212.ff8c166.drv` | `/nix/store/l4i2gmkpi74m5wxncajidgjc69wybhqc-nixos-system-gh-runner1-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner2` | `/nix/store/myw92d9r6yhxafmknzhd9wl86kj2fvsv-nixos-system-gh-runner2-26.11.20261212.ff8c166.drv` | `/nix/store/b0p9kzdxjsjksmzd1rmsr8811hch42rx-nixos-system-gh-runner2-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner3` | `/nix/store/1ap37fav88fcy0qxm41vhprimb7d57r0-nixos-system-gh-runner3-26.11.20261212.ff8c166.drv` | `/nix/store/90yirgv4n69m4rh0ilr347hv0lixj9ar-nixos-system-gh-runner3-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner4` | `/nix/store/10gmg3sky5vdbq15snh4irbdixl899fz-nixos-system-gh-runner4-26.11.20261212.ff8c166.drv` | `/nix/store/8jrjhhhn67sxnwb2dsj34yzlf85sby23-nixos-system-gh-runner4-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner5` | `/nix/store/986h7c4j1yh8p3sf8fv79h5hxkx1v6rm-nixos-system-gh-runner5-26.11.20261212.ff8c166.drv` | `/nix/store/frj4bxpmczp081lmys5dc9hzg7a7347i-nixos-system-gh-runner5-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner6` | `/nix/store/rndai7mwmbn6xgv2pk30jfxh89cqnw3w-nixos-system-gh-runner6-26.11.20261212.ff8c166.drv` | `/nix/store/95cdv7l705vrwxc3nnxngl1qwb19yfsy-nixos-system-gh-runner6-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.images` | `/nix/store/5xzp4m25my7ylg5i3p2a6nq57xqwpjh1-nixos-system-images-26.11.20261212.ff8c166.drv` | `/nix/store/f9fdsbl7j059f0390prn5c4flg0g24v3-nixos-system-images-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.iso` | `/nix/store/m5vks2vlmb8q2pfj0yiy1sp0aiwwg26i-nixos-system-iso-26.11.20261212.ff8c166.drv` | `/nix/store/phzww7piwwvd8ihnqdw82cybhfzynzbv-nixos-system-iso-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.www` | `/nix/store/z8hn45p4x47w151frs2rn32dnk4mjp68-nixos-system-www-26.11.20261212.ff8c166.drv` | `/nix/store/2a7hyjzf0fs4a60x83pgf2h2n6p1ivcz-nixos-system-www-26.11.20261212.ff8c166` |
| `org.vpsadminos/proxy` | `/nix/store/5i2krz3axcskr78k1nqi5f376l8xnsip-nixos-system-proxy-26.11.20261212.ff8c166.drv` | `/nix/store/3pccdci9z9x1n7cyw1a96plli33r7k1b-nixos-system-proxy-26.11.20261212.ff8c166` |

Local evaluation records include [machine keys and toplevels](configuration-eval.bKPr43/toplevels.tsv), [baseline input paths](configuration-eval.bKPr43/99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9-input-provenance.json), [candidate input paths](configuration-eval.bKPr43/da9f12e1c9d7c5c4782544520437a027de993735-input-provenance.json), and [generated nginx and SSH derivations](configuration-eval.bKPr43/rendered-configs.tsv).

## Cache-only successor

The successor is `a754571a238879eeb4346bcc61b95e05e595c88d`, a direct child
of the initial rollout commit `da9f12e1c9d7c5c4782544520437a027de993735`.
A fresh remote check confirmed that configuration `master` still points to
the original base `99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9`. The initial
build and activation evidence stays attached to its original revision.
See the [accepted cache design](design.md#cache-worker-failure-and-successor-rollout)
and [rollout receipts](rollout.md).

The complete review range contains the five commits in the initial series
above followed by `a754571a238879eeb4346bcc61b95e05e595c88d` (`cache: use
Nix 2.34 Perl bindings for nix-serve`). The whole range changes seven files.
The successor delta adds two lines to
`cluster/org.vpsadminos/int.cache/config.nix` and leaves the lock blob
`24f1304d2315ae22402cd41fd8e96132e574aa24` and other machine sources intact.
The three existing input streams still each have one update. There are no
migrations or superseded commits in the review range.

The NixOS package override gives Starman the Perl modules and matching libraries
needed by nix-serve. The realized worker and daemon read still need testing.
The durable reason for the override is beside the option in the cache module.

On the committed successor, `bundle exec overcommit --run`, Nixfmt and
`git diff --check` passed. The commit hooks passed with one nonfatal
commit-message width warning. The lightweight `nix eval --json
.#confctl.machineKeys` returned the same thirteen selectors. Evaluating
`nix eval --max-jobs 0 --option allow-import-from-derivation false
--no-update-lock-file --no-write-lock-file --raw
.#confctl.toplevel.m_org_vpsadminos_int_cache_fec33d75.drvPath` succeeded.
Its exact derivation is
`/nix/store/k824bf5nykxjra0h03bvbpr2jj4iz8np-nixos-system-cache-26.11.20261212.ff8c166.drv`,
declaring output
`/nix/store/ncvcjhji6k3an2sldif62l9fdgcwwc8l-nixos-system-cache-26.11.20261212.ff8c166`.

The generated cache unit keeps `NIX_REMOTE=daemon` and its start script
binds `0.0.0.0:5000`. It selects the successor nix-serve wrapper
`/nix/store/q7365s1lzvvwc7l2m1wjzn5rbpk238si-nix-serve-0.2-a7e046d`, built
from the original nix-serve 0.2-a7e046d source. Its wrapper selects Nix 2.34.9
and puts `nix-perl-2.34.9`
(`/nix/store/qv5kqj02kr0sf0q90lb3q3q9ahxcgmq2-nix-perl-2.34.9.drv`)
in Starman's Perl environment. The bindings source provides `Nix::Config`
and `Nix::Store`. The prior wrapper selected Nix 2.35.6 and its Perl
environment had no `nix-perl`. Both closures select the same Nix daemon
unit derivation
`/nix/store/4cqi4wj4kbllx6zbgc03skac43vxb61f-unit-nix-daemon.service.drv`
and Nix 2.35.6 daemon package. These identities were checked with
`nix-store --query --requisites` and `nix derivation show`.
[Nix Perl module packaging](https://github.com/NixOS/nix/blob/2.34.9/src/perl/lib/Nix/meson.build#L11)

The successor is local and clean. Independent review precedes realization,
the wrapper's loopback cache and daemon checks, publication, and rollout
verification. The review should cover the service dependency and the
compatibility of the older private client with the existing daemon protocol.
