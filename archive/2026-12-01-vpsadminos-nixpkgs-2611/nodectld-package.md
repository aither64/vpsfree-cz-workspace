# vpsAdmin nodectld bundle repair

The provider worktree is `worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadmin-nodectld-package`, branch `2026-12-13-nodectld-os-gem-bundle`, on canonical vpsAdmin `master` `528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38`. The earlier RabbitMQ assignment is complete. This package owns the provider and its regression checks. CONFIG adoption and deployment checks are separate.

## Reproduced failure and input composition

Running the exact deployed `/nix/store/l38zy8smlxpfpcbkghi5za8bl53ijgi2-nodectld-4.2.1/bin/nodectld --help` with an isolated home reproduced the reported `Bundler::GemNotFound` before daemon startup. The generated binstub uses the packaged `Gemfile.lock` and calls `Bundler.setup` with the bundle frozen. The packaged lock resolves `libosctl`, `osctl` and `osctl-exportfs` at 26.05.0. The installed gem closure supplies all three at 26.11.0. Source gem overrides already select the actual OS `.version` and source, while the independent Bundler runtime lock stays at the provider's 26.05 pin. The CLI and standalone `libnodectld` packages follow the same package path. Updating a repository-wide OS pin would leave independently composed callers exposed.

CONFIG `master` `6dd6cb5c477783809474d8877115584434e64c78` selects nixpkgsStable `66c57d8321982360dbdfea29dc7815778ae28b97`, provider `528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38` and independent OS input `9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2` for `ns0`. vpsAdmin's own flake pins `d1ef52fbace36e9f31b418ed0767f57fed6a5c95` (26.05). The CONFIG-selected OS is 26.11. Its own scoped `osctl-exportfs` wrapper's lock is already 26.11.0. No production commands were run.
[Deployed executable failure](nodectld-package-evidence-1/deployed-daemon.stderr) · [CONFIG pins](nodectld-package-evidence-1/config-inputs.json)

At that CONFIG revision the evaluated ns0 system derivation is
`/nix/store/m7rry6vc340c2kwvb6zig0pnq81msxjp-nixos-system-ns0-26.11.20261211.66c57d8.drv`.
It selects the exact reported daemon and CLI
`/nix/store/rz1xgwgcl3b4rmfqz7k2f85fnxkkby65-nodectl-4.2.1`.
The latter reproduced the same error with `nodectl status`. No socket was
contacted because Bundler failed before loading the command.
[Ns0 derivation and roles](nodectld-package-evidence-1/ns0-baseline.json) · [CLI failure](nodectld-package-evidence-1/deployed-cli.stderr)

## Correction and exact package checks

The shared provider overlay supplies a version-adjusted lockfile via the
normal `bundlerApp` argument, using the same selected OS source version as
its existing source gem configuration. It derives the template version from
the package gemset and validates the three resolved entries before adapting
those entries and their exact constraints. Frozen Bundler, wrapper binaries,
node gem source filtering, the service configuration and the scoped OS
exportfs wrapper stay in use. The original bundle path is preserved when the
OS version matches. The null-source path keeps the original fallback. A
forced package evaluation in that mode still lacks source hashes for the OS
gems on the existing package metadata. The enabled NixOS service already
requires an OS source. The added assertion belongs to the existing node
package source-isolation check and reads all three Bundler lock outputs.

The package-only projection passed for CONFIG's 26.11 OS on nixpkgs `66c57d83`
and for the provider's pinned 26.05 composition. All three 26.05 application,
bundle, lock, Ruby and OS gem derivation identities matched the baseline. The
actual 26.11 confFiles derivations consume locks with exactly 8 changed lines
(libnodectld), 9 (nodectl) and 8 (nodectld). These are the three named resolved
entries and exact requirements. Every other lock byte is unchanged. The
composed gem derivations select 26.11.0 for all three gems. The dry package
plan contains ten small local Ruby wrapper/lock derivations and no new cache
copies, base Ruby compile or kernel work.
[Package projection](nodectld-package-evidence-1/projection.json) · [Exact lock deltas](nodectld-package-evidence-1/lock-delta.txt) · [Package dry plan](nodectld-package-evidence-1/package-build.plan)

The committed range is `528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38..1fe3b39d769ab563a59ec6506fea367b2ab37faa`,
tree `ca4885712795b13337de9d6153d8e430d92cf433`. One commit changes the
provider overlay and the existing isolation check. There are no migrations,
generated pin changes or obsolete commits. All normal hooks passed. The first
attempt refused on the fresh worktree's missing API hook dependencies. The
ordinary API shell restored the bundle and the next commit passed Nixfmt,
migration specs, both i18n hooks and commit-message hooks. The existing
isolation evaluation passed with unchanged inputs and ordinary service
projections. The porting documentation follows separately on the fix base.
[Normal hooks](nodectld-package-evidence-1/commit-final.log) · [Isolation evaluation](nodectld-package-evidence-1/source-isolation-eval.json)

## Publication and native package checks

Canonical SSH confirmed feature
`refs/heads/2026-12-13-nodectld-os-gem-bundle` at
`1fe3b39d769ab563a59ec6506fea367b2ab37faa` and master at `528dba35`.
The portal holds the exact range. Implementer1 received the immutable pin
in the existing CONFIG ownership path. The provider branch contains only
the packaging fix and regression. After the operator's release, the lead
fast-forwarded and verified `vpsadmin/master` at `1fe3b39d` and CONFIG
`master` at `3b3847d5`. Production deployment remains separate.
[Provider integration](nodectld-package-evidence-1/merge.log) · [CONFIG integration](nodectld-config-evidence-1/merge.log)

The local package-only build realized both compositions. Its plan consumed
14 small lock/wrapper derivations after including the original 26.05
`libnodectld` output. The three packaged frozen lock files on each side match
their installed OS gems. Each CLI and daemon binstub points to its own exact
bundle, enforces `BUNDLE_FROZEN`, and returned help with no stderr in a clean
environment. The affected 26.11 outputs are
`/nix/store/id5c7y0ixqd8w4cwdafqqf0sfyf0yqa2-nodectl-4.2.1` and
`/nix/store/d616756077hmvrg90vnlzdx3c10zvgbm-nodectld-4.2.1`.
Six local outputs are protected by `gcroots/nodectld-package-1/native*` for
the follow-up runtime verification and handoff.
[Publication](nodectld-package-evidence-1/published.refs) · [Native package checks](nodectld-package-evidence-1/native-check.stdout) · [Package build](nodectld-package-evidence-1/native-build.json)

A local, evaluation-only override of the same CONFIG ns0 entry with the
published provider source produced
`/nix/store/c0qz3cl1bd5q98dbs1pfi01wyj9zx9px-nixos-system-ns0-26.11.20261211.66c57d8.drv`.
The evaluated system closure selects the tested `nodectl` derivation and the
`vpsadmin-nodectld.service` unit closure selects the tested daemon derivation.
The temporary source override did not update stored CONFIG metadata. The
CONFIG owner will verify the generated channel pin and live-check metadata.
[Ns0 local projection](nodectld-package-evidence-1/ns0-candidate.json)

The existing materialized `ruby-source-gem-isolation` check passed. It
verified the original vpsAdminOS wrapper and source manifest, the three
runtime lock outputs on the pinned OS, the baseline native extension loads,
and the positive and negative restart cases. Under each of the two frozen
bundles, a separate Ruby check loaded `mysql2` and `libosctl/native` and
confirmed Bundler activated `libosctl`, `osctl` and `osctl-exportfs` at exactly
26.11.0 or 26.05.0 as appropriate. The native source-isolation check is
protected by `gcroots/nodectld-package-1/source-isolation`.
[Materialized check](nodectld-package-evidence-1/source-isolation-build.json) · [Native extensions and loaded gem versions](nodectld-package-evidence-1/native-bundle-versions.log)

## Post-review runtime coverage

The lead accepted the complete provider range after independent reviewer0
reported no Blocking or Important findings. The standing advisory is that
matching-release regression coverage alone misses this failure. The exact
26.11 composition above covers the mismatch. The porting guide belongs to a
separate follow-up.

The local preflight for `admin/nodectld-minimal-watchdog` evaluated the exact
published provider on its 26.05 pin after preparing the fixture's single
WebUI source import. Its dry graph requests 123 local derivations and 46
cache copies, including the two fixture systems and test disk image. The
existing exact-head automatic CI already selected this case. Its verified
selection artifact `16696574315` binds run `49165179036/1`, clean `1fe3b39d`,
its tree and unchanged lock, and lists `admin/nodectld-minimal-watchdog`
among the 25 required scripts. The run completed successfully without a local
duplicate. Native job `151243090972` recorded the exact watchdog's success in
735.71 seconds, with its script passing in 559.91 seconds and no kernel
failure. Qualification artifact `16698044254` records 25 scripts across seven
parents and zero expected failures. The cleanup step removed the attempt's
test-runner state directory.
[CI run](https://github.com/vpsfreecz/vpsadmin/actions/runs/49165179036/attempts/1) · [Bound selection](nodectld-package-evidence-1/ci-selection/selection.json) · [Native log excerpt](nodectld-package-evidence-1/ci-watchdog-native.log) · [Qualification](nodectld-package-evidence-1/ci-qualification/qualification.json)

The lead assigned the distinct 26.11 live ping and status check to
implementer1 before it was launched. The owner received the exact rooted
package paths and the daemon's private socket, broker, and database
requirements. No duplicate test was started.

The ten prepared source variants all passed evaluation on the committed
head. The receipt contains 14 comparisons across package and service inputs,
including metadata-only changes, the two Ruby version files, OS source code,
exportfs wrapper and unrelated inputs. The prepared source manifest binds the
unchanged provider lock. The four-derivation scope completed successfully and
the materialized check passed its six restart-classifier cases, all three
frozen bundles, native loading, wrapper syntax and executable help checks.
The registered root `gcroots/nodectld-package-1/source-isolation-variants`
retains `/nix/store/0wiar2sc7v9xbng6nj1d50rr5ic5jzp7-nodectld-ruby-source-isolation`
through the incident handoff.
[Variant preparation](nodectld-package-evidence-1/prepare-variants.stdout) · [Variant evaluation](nodectld-package-evidence-1/variants-eval.json) · [Variant build](nodectld-package-evidence-1/variants-build.json)

CONFIG's isolated live check used the realized ns0 CLI, the actual packaged
Ruby bundle and the production control server and `ping` handler. It returned
`pong` through the private Unix socket. Once the service stopped, both
`ping` and `status` failed as expected. This verifies socket-level startup and
failure reporting. A successful DB-backed `status` and the full daemon loop
passed separately in the watchdog fixture on the standalone 26.05 pin. The
26.11 socket check did not start a DB-backed daemon.
[CONFIG socket receipt](nodectld-config-evidence-1/ns0-control-socket.log)
