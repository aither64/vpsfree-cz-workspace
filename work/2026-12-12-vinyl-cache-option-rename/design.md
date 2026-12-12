# vpsAdmin cache option rename

The public option becomes `vpsadmin.vinyl-cache` and the owning module becomes
`nixos/modules/vpsadmin/vinyl-cache.nix`. vpsAdmin master already uses the
NixOS 26.11 Vinyl Cache daemon. This change lets operators adopt the same name
in vpsAdmin and preserves their existing cache settings during the transition.

## A. vpsAdmin producer

**Owner** — implementer0. Base
`14766f2927f775396f4b3d9de629325e5dda8e25` in the session's vpsadmin
worktree. This package has no consumer-pin prerequisite.

- Move the implementation from `nixos/modules/vpsadmin/varnish.nix` to
  `vinyl-cache.nix` and change `nixos/modules/module-list.nix`. The documented
  flake import is `nixosModules.nixos-modules`. The only in-scope import of
  the old file is the module list. Update the frontend option references in
  `nixos/modules/vpsadmin/frontend.nix` and the canonical settings, local
  names and assertion messages in the moved module.
- Alias each declared option with `lib.mkRenamedOptionModule`, from the old
  prefix `vpsadmin.varnish` to `vpsadmin.vinyl-cache`. The five suffixes
  are `enable`, `bind.address`, `bind.port`, `bind.mode` and `api`.
  The first four are scalar options. `api` is one `attrsOf (submodule …)`
  option with operator-defined vhost names. Forwarding it at that boundary
  preserves whole-API overrides and lets Nix merge definitions within vhosts.
- The previous whole-prefix alias moved the priority boundary. At
  `380e66b1` on `ddb397fd`, applying `mkForce` to a partial legacy group
  dropped ordinary sibling settings (including enablement and API routes).
  Forcing a legacy mode or the whole API option could pass the override
  wrapper through as data. The same grouped, scalar and API cases work at
  base `14766f29` and with canonical definitions. These cases are the
  compatibility target for the corrected aliases.
- With the five aliases, NixOS emits one `config.warnings` entry for each
  distinct legacy option that has a definition. Multiple definitions of the
  same old option yield one entry, and defining only canonical options yields
  zero. Old option declarations remain hidden but available for metadata
  checks such as `options ? vpsadmin.varnish.enable`. Reading the old
  `config.vpsadmin.varnish` tree yields the merged canonical values. Such
  reads emit Nix's obsolete-option trace as each aliased value is forced.
  B selects the name its vpsAdmin source declares. C's managed pin provides
  the canonical name directly. Neither consumer emits a cache rename warning.
- On the pinned `ddb397fd` module library, implementer0 compared the base
  with both spellings on the corrected candidate. A forced partial group or
  mode preserved enablement, address and routes. Forcing `api` replaced its
  lower-priority vhost set. Forcing a vhost's domain and backend port kept
  sibling vhosts. Effective values, daemon arguments and rendered VCL matched
  the controls. Reading all five legacy values from a canonical-only config
  returned the expected values with five read traces and zero configuration
  warnings. The focused cache fixture passed all 11 cases.
- Migrate the product fixture in `tests/configs/nixos/vpsadmin-services.nix`,
  cache declarations and filtered assertions in
  `tests/oauth-client-log-protection/{module.nix,module_test.py}`, and the
  module path in `tests/ci-selection{.yml,-test.rb}`. Add a focused old/new
  equivalence and warning assertion to the existing fixture. Keep the existing
  JSON field `runtime.varnishVcl`, `varnish.vtc`, TCP/UNIX arguments and
  the actual socket and test hostnames. Update the option/operator text in
  `docs/http-log-protection.md` and applicable current cache references in
  `docs/api-client-examples.md`. Describe the old option as a migration alias.
- Preserve `services.vinyl-cache`, its default package, the native syntax
  check, and `vinyl-cache.service`. TCP goes through `listen`. Filesystem and
  abstract sockets use the existing escaped `-a` argument because the upstream
  UNIX port type check and assertion disagree. Retain the null-port and
  abstract-mode assertions, dynamic ownership, `vinyld` and socket runtime
  directories. Keep every VCL backend, pass decision and the metrics TTL of
  60 seconds. API/auth logging and external clients retain their behavior.
- The product's documented cache-module minimum is NixOS 26.11. The ordinary
  flake still follows vpsAdminOS staging on 26.05. Its dedicated
  `nixpkgsModuleChecks` is `ddb397fda8b255035d717e1d2b9170f57a8edfc7`.
  Keep both inputs as pinned. This public rename needs no service activation,
  database migration, persisted-data conversion or coordinated node rollout.
- Quick checks in the repository Nix environment: parse the changed Nix,
  run `ruby tests/ci-selection-test.rb`, verify the inventory with
  `ruby tools/select_ci_tests.rb --check-inventory`, and force the existing
  module fixture's cache cases for the exact module-check input. Compare
  canonical and old enabled cases, warnings, rendered VCL, address, mode,
  invalid inputs and disabled service. Check the diff and move detection.
  After independent review run
  `nix build --no-link --print-build-logs .#checks.x86_64-linux.oauth-client-log-protection`
  and use the repository's `services-up` qualification for daemon health,
  socket ownership and requests. Reuse an exact-head CI result for the same
  check when available. Report heads, selected checks, results and any gap.

## Consumer compatibility

| Consumer and generation | vpsAdmin | Nixpkgs used by the guest/proxy | Cache at this pin |
| --- | --- | --- | --- |
| Site extension `eabf68d87b6a5b966306577697df735627602094`, packaged check | `5c76e3290481b297dcd0baa76d246133f0353d8f` | `21a67dc470149f337cecafbe965d8d252a390518` (26.05), through OS `15802517e2d92dda4ddc07ebac3d1d7ea087b430` | `vpsadmin.varnish` → `services.varnish`, Varnish 8 |
| Original production control `520534cf45f4997c3fbc6471cbed64c62c502378` | `e2f040390e5b8052ed2519f24ac1b1614e0cd0ac` | `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e` (26.05) | Same option and daemon, static socket-directory owner |
| Configuration master `c13c4d0345efc887df7c59ddab43343b1ca10c33` | `14766f2927f775396f4b3d9de629325e5dda8e25` | `66c57d8321982360dbdfea29dc7815778ae28b97` (26.11) | Old vpsAdmin option → `services.vinyl-cache`, Vinyl 9, dynamic owner |
| C target on that master | `8f923cee5e55c261ec3e2f258ae17200ff9f0af4` through `vpsadminServices` | Same 26.11 | Direct `vpsadmin.vinyl-cache` → same Vinyl service |

The development cluster uses the *declared vpsAdmin option* to select the name
of its cache subtree. Inside `vpsadmin` the attribute name can be
`${if options ? vpsadmin.vinyl-cache.enable then "vinyl-cache" else "varnish"}`.
The packaged cluster and the original production 26.05 pins ship both
upstream NixOS service modules.
Even the 26.11 provider at `14766f29` still declares only the old vpsAdmin
option. The Nixpkgs version, upstream service presence, package availability
and daemon name would therefore select incorrectly in real configurations.
Nix evaluation of both option shapes confirmed that a dynamic *nested*
vpsAdmin attribute can depend on the declared options.

The 26.11 module list contains only the Vinyl service. Its default package is
`vinyl-cache_9`, `varnish80` is a removed package, and the daemon is
`vinyld` running in `vinyl-cache.service` as dynamic user/group
`vinyl-cache`. The two 26.11 Nixpkgs revisions in this brief have identical
upstream cache-module files. vpsAdmin commit `adefb6422` already adopted the
service and `181510a5c` supplied its service fixture. Version 26.05 remains
the release of the product's root Nixpkgs input (`3c1b4aef`), with the
separate 26.11 product check described above.

## B. Development cluster

**Ready for lead release to implementer1.** Own the site extension's
`dev-clusters/vpsadmin/nix/test.nix` and the affected calls/checks in
`test/devcluster_nix_smoke.rb`, based on `eabf68d8`. Source edits and checks
against the installed default pin can proceed immediately. The exact renamed
vpsAdmin head is needed only for final target evidence.

- Set the test and maintenance API vhosts in the single subtree selected above
  in `servicesModule`. Preserve the existing `mkForce` on the test domain,
  maintenance HAProxy backend, nginx socket, topology and all other settings.
  The selected vpsAdmin source supplies the base declarations, listener and
  socket ownership via `tests/configs/nixos/vpsadmin-services.nix`. The site
  provider must keep its overrides working with both that old source and A.
  Keep the three direct services-module fixture calls in the smoke script
  working when passing the new module argument.
- The packaged smoke test locks the first row above. Real clusters select the
  session's vpsAdmin worktree and an OS worktree or canonical OS
  `origin/staging`; the launcher uses flake input overrides. Its guest Nixpkgs
  follows that OS. At investigation time local OS `origin/staging` resolved to
  `c421d5ec44b6ca3192d3fa436fbfbe075bf485e4` and 26.05
  `d80303f81960ce9fb2a936d5346dc2d84b847b6f`. The current default OS
  selection therefore cannot establish 26.11 support. Pair A with a compatible
  26.11 OS for target verification,
  for example the OS at `606b161262f37582f61c52b2ba318cd79f4a90d4`
  on `66c57d83`. Setting a host source-path environment variable alone does
  not select the module. Keep the existing default input graph and the
  documented compatibility requirements on selected OS/vpsAdmin sources.
- Quick: parse, check the diff, and exercise the real services-module override
  against old-only and canonical option declarations. Require effective
  test and maintenance domains/backends and no old option definition for a
  canonical provider; use the existing smoke fixture. A misspelling must fail
  the real module merge. Do not start a development cluster for this check.
- After review run the normal locked `nix run .#devcluster-check` (no VMs)
  and evaluate the actual services configuration with the exact A input and
  the 26.11 OS input. Prefer a single services evaluation for this second
  combination. Record resolved source revisions, service/listener selection
  and the check result. Keep full repo checks in their existing CI lanes.

Generic `dev-workspace` contains no matching cache declaration. The workspace
flake selects the site extension at `eabf68d8` and independently overrides the
generic runtime to `3ef0edf7`. The released option alias keeps the installed
extension functional. Selecting a later extension package is the ordinary
delivery of B to an installed workspace. This source change needs no generic
runtime change, workspace runtime/profile switch or lock refresh.

## C. Production definitions

**Owner** — implementer2. The configuration base is now `c13c4d03`, the
26.11 master confirmed by the lead. Own the generated channel pin and
`cluster/cz.vpsfree/vpsadmin/common/frontend.nix`. The sole importer is
`cz.vpsfree/containers/prg/proxy`. Its channels are `nixos-stable`,
`os-staging` and `vpsadmin`; the roles here resolve to `nixpkgsStable`,
`vpsadminosOsStaging` and `vpsadminServices`. The separate
`vpsadminProduction` and `vpsadminStaging` inputs are for other machines.

- Pin the published, reviewed producer with
  `confctl inputs channel set --commit vpsadmin vpsadmin 8f923cee5e55c261ec3e2f258ae17200ff9f0af4`.
  Inspect the generated lock diff for the single `vpsadminServices` update.
  Retain its Nixpkgs/OS follows, the module-check input and all sibling pins.
  Switch the shared frontend directly to `vpsadmin.vinyl-cache`. The proxy's
  authoritative pin determines the spelling for every evaluation of that
  frontend. Its exporter metadata, jobs and firewall ports have independent names.
- Evaluate the real proxy from the final lock, without an input override.
  Compare the selected producer and its follows to the reviewed A-on-26.11
  overlay. Check zero rename warnings, the full `ExecStart`, dynamic Vinyl
  user/group, `vinyld` and `varnish` runtime directories at 0755, and
  `/run/varnish/vpsadmin-varnish.sock` at 0666. Compare the rendered VCL,
  60-second metrics TTL, four nginx API/auth socket routes and both HAProxy
  backend routes to the captured projection. Record the new lock and head.
  [Exact A overlay comparison](review-follow-up.md#c-canonical-recheck)
- The first C implementation `d377ba1e` selected the spelling on `520534cf`
  while the 26.11 configuration was unmerged. Its five-case matrix and the
  amended A overlay remain evidence for the original pins and daemon
  transition. [Initial review packet](review-packet.md)
- After review, the scoped build target is
  `confctl build cz.vpsfree/containers/prg/proxy` at the candidate's actual
  pin. Check cost and cache availability first. Use existing selected-input
  build evidence for any additional 26.11 qualification only if its inputs
  really match. No production activation is requested.

## Ordering and recovery

B supports both its packaged and branch-selected providers. Existing consumers
on A's supported NixOS version can still write the old paths through the
warning aliases. In C, advance the `vpsadminServices` pin first, then use
the canonical option. The two commits form one configuration rollout. Roll
back the frontend and lock together to the previous matched 26.11 generation
(`c13c4d03` and `14766f29`), which already uses the same daemon and socket
ownership.

If reverting the separate 26.05-to-26.11 daemon transition, restore the previous
complete lock and system generation, including its socket-directory owner.
The cache is in-memory and starts cold after a service replacement. An
already-running system requires no intervention for a source-only rename.
Default-branch integration and production activation require separate direction.
