# vpsadminos.org configuration porting guide

Independent final review of the complete published range returned zero findings. Following operator approval, canonical master was fast-forwarded and verified at `90712909d84aa386fc6411225c67202be9320922`.

## Review range

The registered worktree is `vpsadminos-org-configuration-porting`, on
`2026-12-13-org-configuration-porting` in `vpsadminos-org-configuration`.
Canonical master at checkout was `6a00190129599fcaa1099a7ea54e89cbef15ac1a`.
The sole feature commit is `90712909d84aa386fc6411225c67202be9320922`, tree
`02fe38420901f9f8fd17ad09d2e076534f8d7b6d`. It adds `PORTING.md` and the
minimal `README.md` entry point. The repository had no root README or
AGENTS.md. There are no superseded commits, dependency update streams,
migrations, configuration changes or changes to release behavior.
[Complete history](configuration-porting-org-evidence-1/final-series.txt) ·
[Full diff](configuration-porting-org-evidence-1/final-diff.patch)

Canonical SSH verified the feature ref at the exact head above and master
at the recorded base after publication. The raw immutable GitHub preview
matches the committed guide byte for byte. The lead captured the exact base-to-head comparison in the session portal.
[Published refs](configuration-porting-org-evidence-1/published.refs) ·
[Push transcript](configuration-porting-org-evidence-1/push.log) ·
[Preview check](configuration-porting-org-evidence-1/preview-check.log)

## Guide and checks

`PORTING.md` is the release-port procedure for ORG operators. It records
the repository's two Confctl channel mappings, the root Nixpkgs follow,
the different commands for refreshing a branch and switching releases,
and how to port, evaluate, build and smoke-test affected services. The
guide separates build verification from activation and rollback. It links
the vpsAdminOS procedure for upstream changes to the OS, profile or ISO.
The vpsAdmin provider guide was checked for applicability. ORG has neither
that provider input nor a vpsAdmin Confctl role. The runner notes remain the
source for runner behavior and tests. The README supplies navigation from
the repository root.

- Both official 26.11 manual release sections were consulted. NixOS lists
  the Nginx worker directive and Nix default changes. Nixpkgs documents
  package and builder changes. The guide links the stable manuals and asks
  readers to select the target version.
- Pinned Confctl confirmed `nixos-stable` → `nixpkgs` → `nixpkgs` and
  `os-staging` → `vpsadminos` → `vpsadminos`. The root `nixpkgs` input's
  generated node is `nixpkgs_3`. The actual OS staging input follows that
  root. CLI help and source confirm the update and build command syntax.
- Confctl resolved the proxy, cache, builder and runner examples. The exact
  documented proxy evaluation returned its current Confctl top-level
  derivation, and a separate cache evaluation returned its own. Both stderr
  logs were empty. These read-only evaluations used the existing lock.
- Markdown references and shell snippet syntax passed, as did normal
  Overcommit hooks and the final Git diff checks. No system builds, edits to
  input pins, production probes, migrations or deployments were performed.

[Channel and command output](configuration-porting-org-evidence-1/commands.log) ·
[Root command and other selectors](configuration-porting-org-evidence-1/commands-additional.log) ·
[Proxy evaluation](configuration-porting-org-evidence-1/proxy-eval.stdout) ·
[Cache evaluation](configuration-porting-org-evidence-1/cache-eval.stdout) ·
[Markdown checks](configuration-porting-org-evidence-1/markdown-check.log) ·
[Hooks](configuration-porting-org-evidence-1/commit.log)

The complete change is documentation only, with the general review lane
covering command correctness, input scope, applicability, and the guide's
placement. The lead owns the independent review and any subsequent
integration decision.
[Immutable preview](https://github.com/vpsfreecz/vpsadminos-org-configuration/blob/90712909d84aa386fc6411225c67202be9320922/PORTING.md) ·
[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
