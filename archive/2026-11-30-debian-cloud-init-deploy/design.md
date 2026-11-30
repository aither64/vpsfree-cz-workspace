# Refresh package metadata before cloud-init installation

Implementation brief, 2026-11-30. Design owner: architect0. Lead accepted the
non-APK scope and APK command direction. Revised to the user's decision that
refresh failure is non-fatal and Gentoo stays unchanged. The user subsequently
authorized implementation; the lead assigned the package to implementer0.
Current execution and verification evidence belongs in [state.md](state.md)
and the implementation review packet. Merge and deployment are not authorized.

## Scope and settled behavior

Change only the Debian/Ubuntu, Alpine and Chimera installation branches of
`NodeCtld::VpsUserData::CloudInit`. Attempt a metadata refresh before invoking the
existing package installation, continuing even if refresh fails. Preserve
package arguments, enable commands, seed writing,
transaction reporting and permissions. Do not add system upgrades, retries,
mirror changes, logging or a package-manager abstraction.

Baseline: vpsadmin `8df386afd5c32d8c03589fa4bd60f77509780a90`, matching remote
master during this investigation. Existing command selection is in
`libnodectld/lib/nodectld/vps_user_data/cloud_init.rb:74-89`; the enclosing script
uses `set -e` at lines 13-30. Earlier propagation evidence is in
[investigation.md](investigation.md).

## Command and risk matrix

Commands separated by `<newline>` below must be distinct shell commands inside
the existing `set -e` script.

| Distribution / current command | Metadata behavior and residual risk | Proposed command | Evidence |
| --- | --- | --- | --- |
| Debian, Ubuntu: `apt-get install -y cloud-init` | Uses local indexes without refreshing; stale indexes can reference removed packages, missing indexes can prevent resolution. | `apt-get update \|\| true` `<newline>` `apt-get install -y cloud-init` | [APT manual: update/install](https://manpages.debian.org/trixie/apt/apt-get.8.en.html#DESCRIPTION) |
| Alpine: `apk add cloud-init` | APK 2/3 normally refresh expired/missing indexes, with a default four-hour cache age. A recent cached index can still refer to removed packages; refresh failures may leave usable stale indexes. | `apk update --update-cache \|\| true` `<newline>` `apk add cloud-init` | [APK 2 options](https://gitlab.alpinelinux.org/alpine/apk-tools/-/blob/v2.14.13/doc/apk.8.scd#L95), [APK 3 options](https://gitlab.alpinelinux.org/alpine/apk-tools/-/blob/v3.0.11/doc/apk.8.scd#L135), update failure evidence below |
| Chimera: `apk add --no-interactive cloud-init` | Same APK cache risks; current Chimera uses APK 3. Preserve its explicit noninteractive add option. | `apk update --update-cache \|\| true` `<newline>` `apk add --no-interactive cloud-init` | Same APK evidence; [Chimera package](https://github.com/chimera-linux/cports/blob/de039989d640deba3fb81a25ec429d03dff5ee97/main/apk-tools/template.py#L1) |
| AlmaLinux, CentOS, Fedora, Rocky: `dnf install -y cloud-init` | DNF 4/5 loads missing metadata and refreshes expired metadata. DNF's default expiry is 48 hours, overridable per repository, including never. Mirror inconsistency or a bad expiry policy can still cause failures. | Unchanged. `dnf --refresh install -y cloud-init` can force a metadata check, but bypassing the existing expiry policy on every deployment is not justified by this incident. | [DNF synchronization](https://dnf.readthedocs.io/en/latest/command_ref.html#metadata-synchronization), [expiry/configuration](https://dnf.readthedocs.io/en/latest/conf_ref.html#metadata-expire-label), [DNF 5](https://dnf5.readthedocs.io/en/stable/dnf5.8.html) |
| Arch: `pacman -Sy --noconfirm cloud-init` | Existing `-y` already refreshes databases. `-yy` forces a download even when current; it adds no necessary missing step. | Unchanged. Do not add `-u`: it upgrades the guest. Existing `-Sy` partial-upgrade risk remains a separate issue. | [pacman refresh options](https://man.archlinux.org/man/pacman.8#SYNC_OPTIONS_(APPLY_TO_-S)), [Arch partial-upgrade warning](https://wiki.archlinux.org/title/System_maintenance#Partial_upgrades_are_unsupported) |
| openSUSE: `zypper install -y cloud-init` | Refreshes missing/outdated metadata for autorefresh repositories, with configurable refresh delay. Our image bootstrap sets `addrepo --refresh`; user-disabled autorefresh or inconsistent mirrors can still fail. | Unchanged. Explicit `zypper refresh`, or `refresh --force` to force download/rebuild, is available but not needed for the normal image policy. | [zypper refresh semantics](https://manpages.opensuse.org/Tumbleweed/zypper/zypper.8.en.html#Refresh); vpsAdminOS image evidence below |
| Gentoo: `emerge -q app-emulation/cloud-init` | Uses the existing ebuild tree; installing does not synchronize it. Missing/stale trees can fail resolution or fetching. `emerge --sync` is separate and can overwrite local modifications in rsync-managed repositories. | Unchanged. Keep repository synchronization operator-managed; adding a full repository sync to this narrow installer would change guest repository ownership expectations. | [emerge sync/manual](https://dev.gentoo.org/~zmedico/portage/doc/man/emerge.1.html) |

APK retains a separate explicit refresh attempt before its existing `add`.
`add` can proceed against a cached index after a failed refresh, which is
permitted by the user's decision. Standalone `update` reports failure for
stale/unavailable repositories in both
[APK 2.14.13](https://gitlab.alpinelinux.org/alpine/apk-tools/-/blob/v2.14.13/src/app_update.c#L24)
and [APK 3.0.11](https://gitlab.alpinelinux.org/alpine/apk-tools/-/blob/v3.0.11/src/app_update.c#L35).
Explicit `--update-cache` provides a compatible forced-refresh choice across
both majors, without relying on APK 2's ambiguous plain-update cache handling.
The refresh command's `|| true` deliberately permits installation after failure;
it does not suppress the refresh command's output.
Implementer0 supplied the bounded upstream/source evidence; architect and lead
sampled the option handling and update exit-status paths.

## Compatibility, invariants and limits

- Image definitions inspected in vpsAdminOS
  `e9d55bada43c888ae91139d549d156a0831817de` include Debian 11–13,
  testing/unstable and Ubuntu 18.04 onward. Plain `apt-get update` avoids
  requiring newer APT flags. APT may report some source failures as warnings and
  still return zero; a nonzero refresh status is now also intentionally tolerated.
  Do not claim every configured repository is fresh; do not
  add output parsing or version detection. Modern `--error-on=any` is deferred.
- APK evidence also used vpsAdminOS staging
  `36f2e581d38ecff760b6319e88159bbae91ba3fc`: Alpine 3.20–3.24 and rolling
  Chimera definitions. Official aports currently assigns APK 2.14.13 to
  [3.20](https://raw.githubusercontent.com/alpinelinux/aports/3.20-stable/main/apk-tools/APKBUILD)
  through 3.22 and APK 3.0.9 to
  [3.23](https://raw.githubusercontent.com/alpinelinux/aports/3.23-stable/main/apk-tools/APKBUILD)
  and 3.24; cited Chimera cports uses APK 3.0.11. Preserve APK 2/3 support.
  These are source definitions, not proof of versions installed in existing VPSes.
- Existing DNF 4/5, openSUSE Leap/Tumbleweed, Arch rolling and Gentoo
  OpenRC/systemd/musl branches receive no command changes. At the pinned
  vpsAdminOS revision, `image-scripts/include/opensuse.sh:24-26` enables
  autorefresh; `image-scripts/include/gentoo.sh:48-55` prepares the tree during
  image creation. Neither proves a live user's current configuration.
- Keep `refresh || true` on its own line, followed by the existing unguarded
  install command on a separate line under `set -e`. Guard only refresh, never
  the combined refresh/install sequence. Every completed refresh attempt,
  successful or failed, is followed by installation.
- Nonzero install aborts before enabling and before writing the new seed.
  Successful installation proceeds to enablement and seed-writing even after
  refresh failure. Leave refresh stdout/stderr unredirected and unfiltered;
  retain the existing capture behavior without promising new log persistence.
  Preserve `osctl ct runscript --run-container --network`, existing captured
  stdout/stderr and transaction `keep_going` behavior. No API/schema changes,
  migrations, generated clients or coordination protocol changes.
- Refresh is not an atomic repository snapshot. Mirrors may change after it;
  offline/broken sources and end-of-life repositories remain possible failures.
  Package installation may update required dependencies as before; no new
  explicit upgrade of unrelated installed packages is introduced.

## One implementation package

Owner: **implementer0**, allocated by the lead after capacity confirmation.
Design is sufficient; no technical blocker remains. This is one
small package, with no parallel source edits or new framework.

Owned files:

- `libnodectld/lib/nodectld/vps_user_data/cloud_init.rb`: change the three
  existing branches to return the command sequences above; retain the current
  generation structure. A short comment may explain the non-fatal refresh policy.
- `libnodectld/spec/nodectld/vps_user_data/cloud_init_spec.rb` (new): focused
  specs using the existing RSpec setup. Existing command-dispatch specs remain
  useful but do not cover generated cloud-init scripts.

Acceptance: the refresh attempt precedes install for Debian, Ubuntu, Alpine and
Chimera; APK arguments and other distro branches stay compatible. A simulated
nonzero refresh retains diagnostics and still runs install; if install succeeds,
enablement and existing seed-writing proceed. A nonzero install stops before
enablement and seed-writing regardless of refresh outcome. Gentoo is unchanged.
No unrelated behavior changes. Owner supplies exact
base/head, diff, check results, limitations and no-migration evidence for review.

## Verification plan

Quick batch: enter `nix develop .#libnodectld` (component shell), run
`bundle exec rubocop` and `bundle exec rspec
spec/nodectld/vps_user_data/cloud_init_spec.rb
spec/nodectld/commands/vps/deploy_user_data_spec.rb` (the RSpec arguments form
one command). Use existing temporary-db setup and hooks; expected order of
minutes with dependencies cached, investigate setup trouble before expanding.

The focused spec should intercept the temporary script handed to `osctl` and
execute that complete script with `/bin/sh` and isolated PATH command doubles
inside an RSpec temporary directory. Cover successful refresh/install, failed
refresh followed by successful install, and failed install after either refresh
outcome. Assert refresh diagnostics survive and only installation failure stops
enablement/seed-writing. Use harmless marker files; stub enable/seed actions
so no real package manager, service or guest filesystem is modified. This checks
shell control flow, including the refresh-only `|| true` guard, rather than only
matching strings. Keep it local to the spec, not a reusable test subsystem.

Longer integration: after committed changes, quick checks and mandatory final
review, use existing `./test-runner.sh ls` to confirm the registered
`vps/deploy-public-key-and-user-data` case, then run that single case with
`./test-runner.sh test vps/deploy-public-key-and-user-data` if integration
verification is selected; preserve ordinary selected CI. It checks deployment
plumbing with script-format user data, **not real APT/APK refresh behavior**.
Do not add a distro-wide VM matrix for this patch. Real package-manager checks,
if required for rollout confidence, should use disposable Debian/Ubuntu and
APK 2/3 guests with the existing cluster tooling, not production VPSes. Record
any untested real-manager behavior explicitly; monitor long work under the
normal monitor skill. The lead coordinates verification execution. Commit and
prepare the review packet after quick checks, then complete mandatory final
review before feature publication triggers automatic long CI.

## Deployment and recovery

Future delivery updates libnodectld/nodectld through the usual configuration
deployment. No database migration or coordinated API/WebUI upgrade is needed;
mixed old/new nodes differ only in newly started cloud-init installs. Existing
VPSes are not proactively changed. Deploy only under separate authorization,
record exact source/package/node revisions and follow machine coordination.

Rollback restores the previous nodectld package. It does not undo refreshed
guest indexes or already-installed packages. Refresh may partially update indexes
and fail; installation still runs using the package manager's available metadata.
If installation succeeds, enablement and seed-writing proceed. If installation
fails, the new seed remains unwritten; repair sources and retry deployment rather
than claiming transactional guest rollback. No
deployment, merge or session lifecycle action is part of this brief.

## Configuration channel update package

Sufficient execution brief, 2026-11-30; owner **implementer1**, subject to lead
allocation. The user has since authorized vpsadmin integration and updating its
staging/production configuration channels. The lead reports vpsadmin master
fast-forwarded and freshly verified remotely at
`31586a347d3d99ef75c0fc980b5a8633058f80c1`; this satisfies the source prerequisite.
Configuration master integration and deployment remain outside this package.

Configuration baseline inspected: `vpsfree-cz-configuration`
`7093211ef3e708ab4e24c4e4055c376a92d2f342` (local and published master agreed).
Its [flake.nix:57-78](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/7093211ef3e708ab4e24c4e4055c376a92d2f342/flake.nix#L57)
defines separate node and services inputs; [lines 94-107](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/7093211ef3e708ab4e24c4e4055c376a92d2f342/flake.nix#L94)
map them as follows:

| Channel | Role | Input | Required result |
| --- | --- | --- | --- |
| `staging` | `vpsadmin` | `vpsadminStaging` | Advance `07b9fca3a5d6e54d38aae96b5db6a520840c8e80` to published `31586a347d3d99ef75c0fc980b5a8633058f80c1`. |
| `production` | `vpsadmin` | `vpsadminProduction` | Same advance. |
| `vpsadmin` | `vpsadmin` | `vpsadminServices` | Preserve `991c455b1d515886642e680939fc2a5db8d39e87`. |

**File boundary:** generated `flake.lock` only, in this session's configuration
feature worktree. Preserve every unrelated locked input, root mapping and follows
edge, including nixpkgs/vpsadminos and the separate services channel. No changes
to `flake.nix`, machine modules, application source or reusable documentation.
Lead retains state/plan; execution evidence belongs in session records.

**Procedure and quick checks:** fetch current defaults, establish a clean owned
feature worktree and capture its exact base and original lock outside the checkout.
Confirm vpsadmin's published default still selects the intended revision; if it
advanced, report the new range before accepting additional content. Enter the
repository's `nix develop` shell, which supplies pinned confctl
`d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49` and local Ruby dependencies.
Install/verify hooks with `bundle exec overcommit --install`; inspect and sign
the trusted configuration using `bundle exec overcommit --sign` if required.
The repository enables Nixfmt/RuboCop; preserve ordinary hooks even though this
lock-only change has no Nix/Ruby source to lint.

```sh
confctl inputs channel ls '{staging,production}'
confctl inputs channel update --commit '{staging,production}' vpsadmin
confctl inputs channel ls '{staging,production}'
confctl inputs ls --json 'vpsadmin*'
git diff --check HEAD^
```

Quote the selector, leave the useful changelog enabled and keep confctl's generated
commit message unchanged. Do not edit the lock by hand or update all inputs.
Parse the committed lock as JSON and compare its complete graph against the
saved baseline: only the selected inputs' locked revision/hash/timestamp may
change, both revisions must match the published target, and the commit must
contain only `flake.lock`. Channel listing supplies a focused configuration
evaluation. Expected cost is minutes with cached shell/source inputs; cold fetches
may take longer. No machine build, deployment, new test framework or full CI wait
is needed for this mechanical update. Stop and diagnose unexpected graph changes
or hook failures rather than broadening the update; reconcile any candidate lock
left behind by a failed commit before retrying.

**Compatibility and acceptance:** the complete old-pin-to-target range is five
commits (`31586a347`, `8df386afd`, `426c87cab`, `e1ec33c70`, `32ad6647b`).
Read-only comparison found no migrations or flake dependency changes. Besides
the cloud-init fix, it contains WebUI/dependency and integration-test changes;
the services pin remains unchanged. No API/schema coordination or new persistent
format is introduced. Supply exact config base/head, old/new input identities,
published source proof, hook/check results and whole-branch history/no-migration
conclusion. Keep one final logical channel-update commit and publish the feature
branch under normal policy; lead owns acceptance and any later integration.

**Deployment/recovery:** changing these pins does not activate software on nodes
or modify guests. A later authorized deployment uses the existing node procedure;
the cloud-init behavior and rollback limits above still apply. If a later pin
rollback is requested, use the normal channel `set --commit` workflow for the
previous exact revision, retaining generated history. This alone does not roll
back deployed systems or guest package effects.

Procedure sources: configuration `AGENTS.md`, `README.md` and `.overcommit.yml`
at the baseline above; pinned confctl
[flake-inputs.md](https://github.com/vpsfreecz/confctl/blob/d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49/docs/flake-inputs.md)
and `lib/confctl/{cli/inputs/channels,inputs/updater,inputs/git_commit}.rb`.
This is planning evidence; architect0 ran no update, hooks, tests, build or deploy.
