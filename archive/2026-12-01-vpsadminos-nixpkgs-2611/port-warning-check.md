# Warning checks for Nixpkgs ports

## Why the warning reached the staging build

The CZ guide already required port-related warnings to be fixed, but its
ordinary evaluation and Confctl build examples treated Nix's exit status as
the automated result. Both the exact staging-node preflight and the final
`217342a6` build reported the `libz` warning and returned success. The
build receipt recorded it and acceptance allowed it through. The OS guide's
focused evaluations likewise used the default warning behavior.
[Previous CZ instructions](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/217342a677b49794d914f5a778028bf51292d790/docs/operations/porting.md) ·
[Staging acceptance and warning](staging-daemon-check.md#both-os-roles-at-config-217342a6) ·
[Final build stderr](staging-daemon-check-evidence-1/both-roles-217342a6.combined.realize.stderr)

The exact node trace goes through `runit.services.prometheus-ebpf-exporter.run`
and the exporter package's `buildInputs`. The overlay calls the recipe in
`os/packages/prometheus-ebpf-exporter/default.nix`, which requested `libz`.
Site Nixpkgs `66c57d83` evaluates that alias to `zlib` and emits the warning.
Implementer0 owns the direct package correction and the grouped downstream
pin. The final site check uses the two actual machines and both top-level
and rollback derivations with the prior isolated initrd key fixture.
[Owning recipe before the fix](https://github.com/vpsfreecz/vpsadminos/blob/e1ef62c3c9bdf27148125f480481d7f3654c042f/os/packages/prometheus-ebpf-exporter/default.nix) ·
[Pinned alias](https://github.com/NixOS/nixpkgs/blob/66c57d8321982360dbdfea29dc7815778ae28b97/pkgs/top-level/aliases.nix#L1613)

## Original guide commits

| Target | Base | Published docs head and tree | Complete change |
| --- | --- | --- | --- |
| `vpsadminos/staging` | `e1ef62c3c9bdf27148125f480481d7f3654c042f` | `be848ed78d3d547aabd5fbe8d60c8733aa770399` / `e47c9cdbc1da397cc865a562028faaf1eb6c7508` | [`PORTING.md`](https://github.com/vpsfreecz/vpsadminos/compare/e1ef62c3c9bdf27148125f480481d7f3654c042f...be848ed78d3d547aabd5fbe8d60c8733aa770399) |
| `vpsfree-cz-configuration/master` | `217342a677b49794d914f5a778028bf51292d790` | `c9c4fbcf7eaf2c670080b1e753d10d1c11f46c71` / `b4d0148650e189d08d186f7cb13b7536f6453012` | [`docs/operations/porting.md`](https://github.com/vpsfreecz/vpsfree-cz-configuration/compare/217342a677b49794d914f5a778028bf51292d790...c9c4fbcf7eaf2c670080b1e753d10d1c11f46c71) |

Each range contains one documentation commit, with normal hooks, shell syntax
checks and `git diff --check` passing. Both `2026-12-14-port-warning-docs`
feature refs were verified over canonical SSH and both comparisons were
captured in the portal. There are no migrations or repeated update streams
in these ranges. The documented invocation is for the release porter.
No CI, global Nix settings, build tooling, or site input changed in these
commits. Implementer0 assembles the final OS code change on the OS docs
head and the exact generated CZ pin on the CZ docs head. The lead owns
review and integration.

Both guides require `--option abort-on-warn true --option eval-cache false
--show-trace` for the affected evaluation. A failure identifies the owning
option or package caller to fix. Repeat the check on the final pins and
affected downstream compositions, then use the ordinary build command.
The flags apply to warnings emitted by evaluation of the selected outputs.
Build-time diagnostics still need inspection, including on successful builds.

## Quick proof

- Nix 2.35.6 with those options evaluated the actual site Nixpkgs `libz`
  alias to a fatal warning (exit 1). The matching `zlib.drvPath` completed
  cleanly (exit 0, `4hdxddf5…-zlib-1.4.drv`).
- A separate immutable flake control returned 0 and printed a warning
  without `abort-on-warn`. After that run, the same warning returned 1 both
  with the eval cache enabled and with the documented `eval-cache = false`.
  Its clean output returned 0 with strict settings. The documented command
  explicitly requests a fresh evaluation regardless of any prior cache use.
- The documented CZ Prague proxy example forced both its actual system
  and automatic rollback derivations. The OS's standalone `toplevel`,
  `template-stable`, and `template-impermanence-stable` derivations also
  completed cleanly under the warning check.
- The strict OS example stops at `checks.x86_64-linux.os-eval` with exit 1.
  The three other standalone outputs were checked individually.

[OS documented invocation log](port-warning-check-evidence-1/os-strict.stderr) ·
[CZ documented invocation output](port-warning-check-evidence-1/cz-strict.stdout) ·
[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)

## Standalone firewall warning

`checks.x86_64-linux.os-eval` evaluates the bare OS with only a
`system.stateVersion` override. It exercises normal host defaults. The OS
enables OpenSSH in `os/modules/config/defaults.nix:14` and its iptables
firewall defaults to disabled conntrack. The imported NixOS OpenSSH module
defaults `openFirewall` to true and contributes the sole nonempty legacy
port allowance, TCP 22. The stateless firewall intentionally ignores that
allowance and emits the local warning. Evaluation of the same bare profile
at pre-host-port OS `c421d5ec44b6ca3192d3fa436fbfbe075bf485e4` with Nixpkgs
26.05 `e4bae1bd` confirms the same effective combination and warning.
[Bare host check](https://github.com/vpsfreecz/vpsadminos/blob/e1ef62c3c9bdf27148125f480481d7f3654c042f/nix/flake/checks/default.nix#L15-L24) ·
[Firewall diagnostic](https://github.com/vpsfreecz/vpsadminos/blob/e1ef62c3c9bdf27148125f480481d7f3654c042f/os/modules/services/networking/firewall-iptables.nix#L494-L498) ·
[Current definitions](port-warning-check-evidence-1/os-eval-firewall-ssh-current.json) ·
[Pre-port definitions](port-warning-check-evidence-1/os-eval-firewall-ssh-before.json)

A local projection with only `services.openssh.openFirewall = false` passed
strictly, kept SSH enabled and removed the unused port allowance. Making that
change in the bare check would alter the default composition that it covers.
For a clean routine guide example, the existing buildable OS `toplevel`
and the two stable templates are relevant and pass. That `toplevel` uses
the QEMU profile, which intentionally enables conntrack. All three passed
together with empty stderr at the combined OS head `44ab583e`. Keep the bare
profile in affected coverage when the port touches its defaults. The guide
and package work left the firewall and its diagnostic intact.
[Local override result](port-warning-check-evidence-1/os-eval-firewall-fixture-override.json) ·
[Combined OS results](port-warning-check-evidence-1/os-combined-clean.stdout) ·
[QEMU profile](https://github.com/vpsfreecz/vpsadminos/blob/e1ef62c3c9bdf27148125f480481d7f3654c042f/os/configs/qemu.nix#L27)

## OS guide review correction

The amended docs owner is `e1ef62c3c9bdf27148125f480481d7f3654c042f` →
`2f293263d3a9d7b20e54f7e5755016e87f644229`, tree
`d93212cd1197c388767e537bd938d782b79bf83e`. It changes only `PORTING.md`.
The old docs head `be848ed78d3d547aabd5fbe8d60c8733aa770399` is retained
locally as `2026-12-14-port-warning-docs-v1-backup`. The amended commit
passed normal hooks, `git diff --check`, and syntax checks for both commands.
The exact old-head lease updated `2026-12-14-port-warning-docs`, canonical
SSH verified the new head, and the portal comparison was recaptured.
[Amended guide](https://github.com/vpsfreecz/vpsadminos/blob/2f293263d3a9d7b20e54f7e5755016e87f644229/PORTING.md#evaluate-before-broad-edits)

The routine loop evaluates the buildable host and both stable templates.
Ports of host defaults or modules must also run the separate fatal bare
evaluation. The guide explains how to identify the inherited TCP 22
diagnostic against the outgoing release, record the bare failure, and
investigate and fix each new warning. CZ retains its original guide owner.
Firewall declarations, evaluation warning behavior and build commands
are unchanged. Implementer0 received the amended owner SHA to assemble
the final OS code and downstream pin.

Both documented blocks ran at `2f293263`. The routine block exited 0 with
three derivation paths and no evaluation warnings. The bare check exited
1 on the inherited firewall warning. The actual alias control again
exited 1 for `libz` and 0 for `zlib`. Both evaluation paths and the cache
control logs are retained.
[Routine outputs](port-warning-check-evidence-1/os-v2-routine.stdout) ·
[Bare trace](port-warning-check-evidence-1/os-v2-bare.stderr) ·
[Deprecated alias control](port-warning-check-evidence-1/alias-control-libz.stderr) ·
[Replacement output](port-warning-check-evidence-1/alias-control-zlib.stdout) ·
[Fresh cache control](port-warning-check-evidence-1/eval-cache-control-fresh.stderr)
