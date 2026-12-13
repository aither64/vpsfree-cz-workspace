# One-time `nixos-stable` pin

Update only `vpsfree-cz-configuration/flake.lock`. In `flake.nix`, the confctl channel `nixos-stable` maps role `nixpkgs` to root input `nixpkgsStable`; root `nixpkgs` follows that input. Keep its declaration `github:NixOS/nixpkgs/nixos-26.05` and all other mappings intact. A normal `channel update` follows `nixos-26.05`; use `channel set` to take a single revision from `release-26.05` without switching branches permanently. Do not change `vpsadminos-org-configuration`.

## Target and dependency

At 10:13 UTC on 2026-11-20, `NixOS/nixpkgs:release-26.05` was `5c44d5a72263d6f4395024f049a6ccee48244e26`. It was [63 commits ahead of the PHP #590478 merge](https://github.com/NixOS/nixpkgs/compare/69467f449339164b3f036b1dfa27b1b0c5e38925...5c44d5a72263d6f4395024f049a6ccee48244e26), with PHP 8.2.36, 8.3.37, 8.4.28 and 8.5.13 in the target source. [Ruby #590275](https://github.com/NixOS/nixpkgs/pull/590275) merged into `staging-26.05`, not this inspected revision. Do not backport it or gate the update on it.

Implementation is blocked on supported worktree registration: the installed `dev-session worktree add` rejects schema-4 Pi creation evidence. Do not bypass the refusal. Once resolved, the lead assigns one implementer the clean feature worktree based on fresh `origin/master`, including exclusive generation and commit. At inspection the configuration base was `37c35dc9c648338b27acc3668d5976b3e5bac9e7`, with `nixpkgsStable` locked to `4077fb98f09d5bd847f848ae4f214a4c5b9f0a9d`.

## Generation and acceptance

In the repository's `nix develop` shell with its required hooks, resolve the upstream head **once immediately before generation**. Keep that SHA through review. Require the PHP merge to be an ancestor of the selected head; stop if the check fails. Use the generated commit unchanged:

```bash
set -euo pipefail
BASE=$(git rev-parse HEAD)
api=https://api.github.com/repos/NixOS/nixpkgs
REV=$(curl -fsSL "$api/git/ref/heads/release-26.05" | jq -er '.object.sha | select(test("^[0-9a-f]{40}$"))')
php_merge=69467f449339164b3f036b1dfa27b1b0c5e38925
curl -fsSL "$api/compare/$php_merge...$REV?per_page=1" |
  jq -e --arg m "$php_merge" '.merge_base_commit.sha == $m and .behind_by == 0'
confctl inputs channel set --commit --no-changelog nixos-stable nixpkgs "$REV"
```

Accept exactly one commit. Only `rev`, `narHash` and `lastModified` of the locked `nixpkgsStable` node may change; compare the remainder of the entire lock graph, including original refs, aliases and follows. Run in the same shell:

```bash
test "$(git rev-list --count "$BASE"..HEAD)" = 1
test "$(git diff --name-only "$BASE" HEAD)" = flake.lock
git diff --check "$BASE" HEAD
test -z "$(git status --porcelain)"
jq -e --arg r "$REV" '.nodes.nixpkgsStable | .locked.rev == $r and .original.ref == "nixos-26.05" and (.locked.narHash | startswith("sha256-"))' flake.lock
f='del(.nodes.nixpkgsStable.locked | .rev,.narHash,.lastModified)'
diff -u <(git show "$BASE":flake.lock | jq -S "$f") <(jq -S "$f" flake.lock)
confctl inputs ls --json nixpkgsStable | jq -e --arg r "$REV" 'length == 1 and .[0].rev == $r'
```

Report the configuration base/head, old/new Nixpkgs revisions, changed file and check results for independent final review. There is no migration or runtime activation in this change. A revert of the pin commit restores the previous selection. No fleet build, deployment or default-branch integration is part of this package.

## PHP rollout inventory — current master, not the feature pin

At configuration `master` `85e4667d998192fc2565a3f3324f2be062861de9`, the normal `nixos-26.05` lock already includes PHP #590478. The feature `ff60ed75c770e896e072b6cded9ffb414a1fa69a` differs only in `nixpkgsStable` lock metadata; it is not needed to get patched PHP. An offline evaluation of **master's** `confctl.buildPlan` resolved the following seven machines to `nixpkgsStable` `ab5c18fdedfc8f9bbc9d773f10a540790e2787a7`. Its default `php` is 8.4.28 and `php85` is 8.5.13.

| Target below `cz.vpsfree/` | Declared PHP use |
| --- | --- |
| `containers/int.kb` | Czech and English DokuWiki sites; NixOS generates PHP 8.4 FPM pools. |
| `containers/int.utils` | Adminer PHP-FPM pool, also references `pkgs.php`. |
| `containers/int.web` | Public and dev sites use the `vpsfree` FPM pool; `configs/webs` installs Composer. Its `foto.vpsfree.cz` PhotoShow import also runs FPM: `vpsfree-foto` `4f604c58` uses **host** `pkgs.php85.buildEnv`. |
| `vpsadmin/int.webui1`, `vpsadmin/int.webui2`, `vpsadmin/int.webui-dev` | Import `vpsadmin/common/webui.nix`: the enabled legacy vpsAdmin WebUI module creates the FPM pool from host `pkgs`. The dev WebUI uses mutable application sources and adds Composer, not a different PHP interpreter. |
| `machines/aitherdev` | `home-manager.users.aither` installs host `pkgs.php`; `kb-staging.nix` defines a nested DokuWiki NixOS container (`autoStart = false`). Target the host, not a fictional separate `kb-staging` confctl machine. |

From a clean `vpsfree-cz-configuration` checkout at the master revision above (inside `nix develop`):

```bash
php_targets='cz.vpsfree/{containers/int.kb,containers/int.utils,containers/int.web,machines/aitherdev,vpsadmin/int.webui-dev,vpsadmin/int.webui1,vpsadmin/int.webui2}'
confctl ls -H -o name "$php_targets"          # read-only: expect exactly the seven above
confctl deploy --one-by-one "$php_targets"   # operator command only; not run here
```

The quoted value is **one confctl pattern**. Checked using its pinned `File.fnmatch?(pattern, name, File::FNM_EXTGLOB)` against the evaluated inventory: exactly seven managed, non-carried matches. Other independent input sets are not a reason to add machines: `nixpkgsStaging` and `nixpkgsProduction` also lock `ab5c18fd` on this master; the 13 ordinary machines selecting them are OS nodes, not the PHP guests. Their carried netboot copies are not additional PHP runtimes.

`int.blog` serves static files (the WordPress user retains old data); `int.vpsadmin-webui1` is the new frontend/BFF and refers to an external `qr.php`; the edge proxy and monitoring hosts route/observe PHP but don't run those backends. Piwik/`prasiatko` is a separately proxied backend, not a confctl target here. Seven `org.vpsadminos/*` records are explicitly unmanaged references. This is an inventory of declared workloads and packages, not a scan of live hosts, member VPSes, ad-hoc shells, or arbitrary package closures. No hosts were contacted, built or deployed.
