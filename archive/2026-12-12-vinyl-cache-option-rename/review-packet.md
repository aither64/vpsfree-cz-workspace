# Vinyl Cache option rename — final review packet

**Prepared for lead acceptance.** Includes the owners' final A/B/C commit ranges and quick-check receipts. Remaining runtime and build verification is listed below.

Initiative `2026-12-12-vinyl-cache-option-rename`. [Plan](plan.md) · [State](state.md) · [Design and verification brief](design.md) · [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-12-vinyl-cache-option-rename/)

## Requested outcome and acceptance criteria

Rename the public vpsAdmin NixOS cache option to `vpsadmin.vinyl-cache` and the owning module to `nixos/modules/vpsadmin/vinyl-cache.nix`. Existing `vpsadmin.varnish` definitions on supported NixOS must forward the whole subtree with the standard rename warning. Canonical definitions must evaluate without that warning. Preserve nested option priorities, rendered VCL, TCP and UNIX listener behavior, invalid-setting assertions, the disabled path, and the production and maintenance routes.

- **A · vpsAdmin.** Import the renamed module through the documented `nixosModules.nixos-modules` output. Migrate the internal callers, focused fixtures and CI selection. Demonstrate equivalent old and new definitions on the 26.11 module-check pin. Preserve log protection, native service/package, dynamic ownership, and the public metrics TTL of 60 seconds.
- **B · Development cluster.** Write both API vhost overrides under the one option declared by the selected vpsAdmin module. Preserve the forced test domain, the maintenance HAProxy backend, socket and topology. Cover the legacy packaged and canonical provider shapes with the services-module fixture.
- **C · Production proxy.** Write the existing cache override under the declared option. Establish parity at the current 26.05 pins and on the pending 26.11 configuration with both its existing and renamed vpsAdmin provider. Force service, listener, VCL, ownership and routing values for the applicable combinations.

The requested scope is the vpsAdmin option rename and adaptation of its two consumers at their existing pins. Existing socket, metrics, and exporter names are outside the rename. The separate 26.11 site upgrade owns the daemon switch and socket-directory ownership. The generic dev-workspace runtime, package/profile selection and lock refresh are outside scope. Default-branch integration and production activation require separate direction.

## Review selection

**High risk.** The public Nix option crosses repositories. Old and new providers can coexist, and the site must cross the daemon and socket ownership boundary in order.

Requested lanes for the retained independent reviewer `reviewer0` (`gpt-6.2-sol`, `xhigh`, purpose `review`).

- **General** for the complete series, final diffs, migration inventory, tests and documentation placement.
- **Architecture and repetition** for the subtree alias and option selection at the two consumer boundaries.
- **Scope and proportionality** for the public rename, compatibility and the size of the consumer changes.
- **Risk and compatibility** for mixed versions, exact input pairings, daemon and socket ownership, and rollback.

## Repositories, exact revisions and final diffs

All three worktrees use branch `2026-12-12-vinyl-cache-option-rename` under `worktrees/2026-12-12-vinyl-cache-option-rename/`.

| Package and worktree | Owner | Base from session records | Committed head and receipt status |
| --- | --- | --- | --- |
| A · `vpsadmin` | `implementer0` | `14766f2927f775396f4b3d9de629325e5dda8e25` | `380e66b18ae212d4dcacc13908d1a1875411067d` · Owner receipt received |
| B · `vpsfree-dev-workspace` | `implementer1` | `eabf68d87b6a5b966306577697df735627602094` | `17a05f25385a49b62007db87c1a0313e8f2b5613` · Owner receipt received |
| C · `vpsfree-cz-configuration` | `implementer2` | `520534cf45f4997c3fbc6471cbed64c62c502378` | `d377ba1e22484981487ad58818fe8a85ecb27cc9` · Owner receipt received |

### A · vpsAdmin producer

Owner receipt from `implementer0`. Repository `vpsfreecz/vpsadmin`. The owner reported a clean worktree and final tree `97bcafc67cd1c494f59125c5a0e1f3df60beadf8`, equal to the tree used for staged verification.

The complete series contains one commit.

1. `380e66b18ae212d4dcacc13908d1a1875411067d` `nixos: rename the vpsAdmin cache option to Vinyl Cache`

Final diff in this worktree is `git diff --binary --full-index 14766f2927f775396f4b3d9de629325e5dda8e25 380e66b18ae212d4dcacc13908d1a1875411067d`. The owner-reported SHA-256 is `c56168f899f502e8dffa67dea0eb86f4021bdce6447f996dab834df3f889a0f9`.

The diff adds 113 lines and deletes 63 across ten files.

- Module declaration and wiring: `nixos/modules/vpsadmin/varnish.nix` → `nixos/modules/vpsadmin/vinyl-cache.nix` (92% rename), `nixos/modules/module-list.nix`, `nixos/modules/vpsadmin/frontend.nix`
- Product and module fixtures: `tests/configs/nixos/vpsadmin-services.nix`, `tests/oauth-client-log-protection/module.nix`, `tests/oauth-client-log-protection/module_test.py`
- CI selection: `tests/ci-selection.yml`, `tests/ci-selection-test.rb`
- Operator reference and API client how-to: `docs/http-log-protection.md`, `docs/api-client-examples.md`

### B · Development cluster

Owner receipt from `implementer1`. Repository `vpsfreecz/dev-workspace`. The base is the merge base with the local `origin/master` ref at receipt time. The owner reported a clean worktree and a local feature head awaiting coordinated publication.

The complete series contains one commit.

1. `17a05f25385a49b62007db87c1a0313e8f2b5613` `devcluster: select the cache option declared by vpsAdmin`

Final diff in this worktree is `git diff eabf68d87b6a5b966306577697df735627602094..17a05f25385a49b62007db87c1a0313e8f2b5613`.

| Changed path | Added | Deleted |
| --- | ---: | ---: |
| `dev-clusters/vpsadmin/nix/test.nix` | 3 | 1 |
| `test/devcluster_nix_smoke.rb` | 45 | 6 |

The selector tests for `vpsadmin.vinyl-cache.enable` and writes the canonical subtree when declared. It uses `vpsadmin.varnish` with the legacy declaration. The fixture evaluates the real `servicesModule` and NixOS module merge for both shapes. An undeclared spelling fails the merge. The owner reports effective forced test domain, retained lower-priority test backend and added maintenance domain/backend. Existing nginx cache upstream socket, inherited listener, topology and deployment contracts remain applicable.

### C · Production proxy

Owner receipt from `implementer2`. Repository `vpsfreecz/vpsfree-cz-configuration`. The owner reported a clean worktree and one ordinary commit with hooks passing.

The complete series contains one commit.

1. `d377ba1e22484981487ad58818fe8a85ecb27cc9` `vpsadmin-config: select the declared frontend cache option`

Final diff in this worktree is `git diff 520534cf45f4997c3fbc6471cbed64c62c502378..d377ba1e22484981487ad58818fe8a85ecb27cc9`. It adds two lines and removes one from `cluster/cz.vpsfree/vpsadmin/common/frontend.nix`. The frontend selects the cache option declared by the provider. The owner reports no changes to production socket and ownership definitions or pins.

## Commit split, consolidation and migrations

Each repository has one commit for its part of the change. A keeps the module move, import and internal calls together so the documented flake export and its callers resolve the same option after the rename. Its CI selection, regression coverage and docs describe that same public contract. B pairs the selector with the smoke fixture that exercises both spellings through the real services module. C changes only its production frontend.

All three owner inventories are in. Across the three ranges there are no migrations, no obsolete or superseded commits, and no repeated lock, channel, dependency, input or generated artifact update streams. The separate production ownership rollout is represented here only in the compatibility inputs.

**A owner inventory.** One commit delivers the public rename and the import, callers, fixture, CI selection and docs that use it. The old selector path is deliberately retained alongside the canonical path for cumulative no-rename CI diffs. The owner reports no superseded or fixup history, dependency update streams, migrations, schema changes or persisted-data conversion. Merge, release, deployment and external-use provenance for migration versions is inapplicable.

**B owner inventory.** One cohesive commit pairs the consumer change with its smoke fixture. There are no superseded or fixup commits and no repeated pin, dependency or generated streams. `flake.lock` SHA-256 is `b2282ff7b51986f792cdfe5207c928699a085684c2183e539c434e55341a07bb`. No migrations or state format changes, so merge, release, deployment and external-use provenance for migration versions is inapplicable. The owner used ordinary Git commit invocation and reports that the repository has no declared hook framework and only sample hooks.

**C owner inventory.** One commit changes only the production frontend selector. There are no obsolete, intermediate or fixup commits, and the lock blob is identical at base and head (`9cf00f885ef89a87d347583529c21f21d1ce7306`). No migrations, so merge, release, deployment and external-use provenance for migration versions is inapplicable.

## Public contract, consumers and pins

vpsAdmin owns the option declaration and migration alias. Its module list is reached through the [documented flake import](../../worktrees/2026-12-12-vinyl-cache-option-rename/vpsadmin/README.md#flake-support). The product service fixture supplies the definitions consumed by the development cluster. The production proxy imports the shared frontend through roles `nixos-stable`, `os-staging` and `vpsadmin`, which resolve to `nixpkgsStable`, `vpsadminosOsStaging` and `vpsadminServices`. Other vpsAdmin input roles serve other machines. [Consumer discovery and inputs](design.md#consumer-compatibility)

| Combination from the design | vpsAdmin provider | Nixpkgs and other pin context | Expected cache path |
| --- | --- | --- | --- |
| A module check | `380e66b18ae212d4dcacc13908d1a1875411067d`, tree `97bcafc67cd1c494f59125c5a0e1f3df60beadf8` | `nixpkgsModuleChecks` `ddb397fda8b255035d717e1d2b9170f57a8edfc7` (26.11). A's root input remains on 26.05. | New option or warning alias → `services.vinyl-cache` |
| B packaged | `5c76e3290481b297dcd0baa76d246133f0353d8f` | `21a67dc470149f337cecafbe965d8d252a390518` (26.05), through OS `15802517e2d92dda4ddc07ebac3d1d7ea087b430` | Old option → `services.varnish` |
| B selected source | `380e66b18ae212d4dcacc13908d1a1875411067d` | Pair with a 26.11 OS input, for example OS `606b161262f37582f61c52b2ba318cd79f4a90d4` on `66c57d8321982360dbdfea29dc7815778ae28b97`. The design's default OS staging selection was still on 26.05. | Canonical option → `services.vinyl-cache` |
| C current site selection | `e2f040390e5b8052ed2519f24ac1b1614e0cd0ac` | `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e` (26.05), proxy and provider-internal OS `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` | Old option → `services.varnish`, static socket-directory owner |
| C on pending 26.11 configuration `c13c4d0345efc887df7c59ddab43343b1ca10c33` | `14766f2927f775396f4b3d9de629325e5dda8e25`, then `380e66b18ae212d4dcacc13908d1a1875411067d` in a volatile `vpsadminServices` override | `66c57d8321982360dbdfea29dc7815778ae28b97` (26.11), proxy OS `606b161262f37582f61c52b2ba318cd79f4a90d4`, provider-internal OS `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` | Old, then canonical option → same `services.vinyl-cache`, dynamic owner |

The design selects the vpsAdmin option from the module declarations. Both upstream services exist in the relevant 26.05 Nixpkgs revisions, and the current 26.11 vpsAdmin provider still uses the old public option. Detecting the upstream daemon, package or Nixpkgs version would therefore select incorrectly. Each consumer needs one attribute-name choice for the subtree it already owns. [Compatibility rationale](design.md#consumer-compatibility)

B and C can precede A since they use the option the provider declares. Older consumers can still use A's warning alias on supported NixOS. The site can advance `vpsadmin vpsadmin` after its complete 26.11 configuration, including daemon and ownership, is in place. Source or pin rollback works within a matched generation. Rolling back the separate daemon transition requires the complete previous lock and system generation, including the previous socket-directory owner. A replaced cache starts cold. [Ordering and recovery](design.md#ordering-and-recovery)

## Documentation and intended readers

| Topic | Intended reader and class | Authoritative path | Evidence or open applicability |
| --- | --- | --- | --- |
| Canonical option, legacy warning alias, NixOS requirement and listener/ownership rules | vpsAdmin NixOS operators · reference and upgrade guidance | [`vpsadmin/docs/http-log-protection.md`](../../worktrees/2026-12-12-vinyl-cache-option-rename/vpsadmin/docs/http-log-protection.md#cache-service-on-nixos-2611), via [vpsAdmin docs index](../../worktrees/2026-12-12-vinyl-cache-option-rename/vpsadmin/docs/README.md) | A records this as the owning explanation for operators editing their NixOS configs. The alias/warning, listener and ownership details correspond to the fixture and the unchanged service boundary. |
| Cache terminology in the example deployment and existing OAuth protection | API documentation maintainers and operators running the examples · how-to | [`vpsadmin/docs/api-client-examples.md`](../../worktrees/2026-12-12-vinyl-cache-option-rename/vpsadmin/docs/api-client-examples.md) | A updates current cache references. The example uses the current cache name and points readers to the product HTTP logging contract. Product option adoption belongs in the operator reference above. |
| Supported selected sources and workflows for development clusters | Developers and cluster maintainers · how-to and reusable operations | [Provider README, Runtime Updates](../../worktrees/2026-12-12-vinyl-cache-option-rename/vpsfree-dev-workspace/dev-clusters/vpsadmin/README.md#runtime-updates) and [repository README smoke procedure](../../worktrees/2026-12-12-vinyl-cache-option-rename/vpsfree-dev-workspace/README.md) | B owner confirms the adapter selects the option internally and the existing run and smoke procedures apply. The selector rationale belongs beside the implementation. The branch-specific A/26.11 pairing belongs in the evidence below. |
| Production proxy path and log protections at the deployed generation | Site operators · reusable operations | [Site OAuth log protection](../../worktrees/2026-12-12-vinyl-cache-option-rename/vpsfree-cz-configuration/docs/operations/oauth-client-log-protection.md) and [documentation OAuth](../../worktrees/2026-12-12-vinyl-cache-option-rename/vpsfree-cz-configuration/docs/operations/vpsadmin-documentation-oauth.md) | The current 26.05 site pin still runs Varnish, and C keeps the same topology, settings and operator actions. Documentation for the later daemon and ownership switch belongs to the separate 26.11 rollout. |
| Exact A/B/C input comparisons and rollout order | Session lead, reviewer and rollout owner · individual execution evidence | [Design](design.md), [state](state.md), and this packet | The brief describes intended ordering and rollback. Any execution evidence belongs with the rollout that performed it. |

## Quick verification evidence

| Package | Quick checks from the brief | Received results and gaps |
| --- | --- | --- |
| A | Nix parse and format, CI selection/qualification/inventory, focused 26.11 module fixture, and diff checks | Owner reported passes against the final source tree and exact module-check pin. Command details, CI checks and uncovered runs below. |
| B | Nix parse and diff checks, Ruby syntax, and the real services-module smoke fixture with old-only and canonical declarations | Owner reported all four passed at `17a05f25385a49b62007db87c1a0313e8f2b5613`. Commands, input identities and residual gaps below. |
| C | Nix parse and diff checks, current-pins base/candidate proxy comparison, and isolated 26.11 comparisons with its old provider and with A | Owner reported parse, whitespace, pinned formatting, hooks and five exact-pin proxy evaluations passed at `d377ba1e22484981487ad58818fe8a85ecb27cc9` with exact A. Commands and matrix evidence below. |

### A quick-check receipt

| Command or operation | Owner-reported result |
| --- | --- |
| Nix parsing and formatting of all five changed Nix files | Passed with repository-pinned tools |
| `git diff --check` | Passed |
| `ruby tests/ci-selection-test.rb` | Passed, 54 tests and 721 assertions |
| `ruby tests/ci-qualification-test.rb` | Passed, 33 tests and 195 assertions |
| CI inventory (`ruby tools/select_ci_tests.rb --check-inventory` in the brief) | Passed |
| Cache fixture in `tests/oauth-client-log-protection/module.nix` and Python assertion block, split into three evaluation groups | Eight cases passed on `nixpkgsModuleChecks` `ddb397fda8b255035d717e1d2b9170f57a8edfc7`. Canonical and old-prefix UNIX definitions and the mixed `mkForce` case produced equivalent effective VCL, listeners and unit config. Each case using the old prefix produced one standard warning. The canonical case produced none. TCP, abstract UNIX, disabled service and both invalid cases passed. |
| Ordinary commit hook sequence with repository-pinned Nix tools, the pinned API bundle and disposable MariaDB | Exit 0. Nixfmt, MigrationSpecs, VpsadminWebuiI18n, VpsadminApiI18n, RuboCop and commit message hooks passed. One line exceeded the hook's recommended 72 columns within the workspace's 80-column limit. [State](state.md) records bundle preparation operation `e3a8df26-9101-4651-9cab-b08d0365ddfa` against the same source tree. |
| Exact committed no-rename diff selection | Passed. Selected the `http-log-protection` prerequisite and `services-up` once, with selector, inventory and workflow checks and a native matrix of four backend, nineteen mock and one wire case. |

The full fixture export exceeded its 55-second bound. The `services-up` runner listing exceeded 52 seconds. Exact Nix metadata confirmed the `ci-case-services-up` identity. The native composition and VM checks remain outstanding. The owner report identifies the grouped evaluation and assertions by source and exact input. Verbatim evaluation, parsing, formatting and no-rename selector argv are unavailable in that receipt.

After review, use an exact-head CI result with its selection and check identities and `services-up` completion when available. Coverage through ordinary cumulative push CI depends on a compatible policy-2 ancestor. Focused local alternatives are `nix build --no-link --print-build-logs .#checks.x86_64-linux.oauth-client-log-protection` for the module, nginx and native Vinyl artifacts, and `./test-runner.sh test services-up` for daemon health, socket ownership/mode and API requests. The latter is estimated at 5–15 minutes once outputs are prepared, plus cache/build time.

### B quick-check receipt

| Command | Owner-reported result |
| --- | --- |
| `nix-instantiate --parse dev-clusters/vpsadmin/nix/test.nix` | Passed |
| `nix shell --offline --inputs-from . nixpkgs#ruby -c ruby -c test/devcluster_nix_smoke.rb` | Passed |
| `git diff --check eabf68d87b6a5b966306577697df735627602094..HEAD` | Passed |
| `nix shell --offline --inputs-from . nixpkgs#ruby -c ruby test/devcluster_nix_smoke.rb --projection-only` | Passed. `cacheOverrides` included `varnish` and `vinyl-cache`. `configExportAndGuestMount`, `lazyServices`, `retainedBoot`, `selectedTargets` and `absentImagePreserved` were true. `refusedLayoutChanges` was 12. |

The projection used locked guest Nixpkgs `21a67dc470149f337cecafbe965d8d252a390518`, provider `5c76e3290481b297dcd0baa76d246133f0353d8f`, and OS `15802517e2d92dda4ddc07ebac3d1d7ea087b430`. Its canonical option is supplied by the focused fixture. Before the selector, the legacy fixture passed and the canonical fixture failed on an undeclared `vpsadmin.varnish` definition.

The optional standalone auth-logo check reached its 50-second process bound (exit 124). The packaged post-review `nix run .#devcluster-check` includes that coverage. Actual selected-source services evaluation with A and 26.11 is deferred to the post-review check.

### C quick-check receipt

| Command or operation | Owner-reported result |
| --- | --- |
| Nix parse, pinned `nixfmt`, `git diff --check`, and ordinary Overcommit pre-commit and commit message hooks | Passed on the committed frontend change |
| Exact-pin Nix proxy evaluation and JSON comparisons, monitor operation `03d24dd1-4ad0-4654-88f4-dbd147efb4b1` | Exit 0 in 60 seconds. The owner reconciled all five raw results in `/tmp/vinyl-cache-package-c.PcnzgbNP/results.sF60i052`. The lead sampled candidate identities, option selection and ownership. The monitor operation identifies the invocation. The owner receipt omits verbatim probe argv. |

All five cases evaluated `cz.vpsfree/containers/prg/proxy` using confctl `d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49`, with the exact pins in the compatibility table.

| Case | Configuration and selected option | Owner-reported comparison |
| --- | --- | --- |
| 26.05 control | Config `520534cf45f4997c3fbc6471cbed64c62c502378`, `vpsadmin.varnish` | Baseline |
| 26.05 candidate | C `d377ba1e22484981487ad58818fe8a85ecb27cc9`, `vpsadmin.varnish` | Full runtime and routing equal to the 26.05 control |
| 26.11 control | Config `c13c4d0345efc887df7c59ddab43343b1ca10c33`, `vpsadmin.varnish` | Baseline |
| 26.11 with C | Isolated 26.11 control plus C's frontend patch, `vpsadmin.varnish` | Full runtime and routing equal to the 26.11 control |
| 26.11 with C and A | Same isolated patch, `vpsadminServices` overridden to exact A `380e66b18ae212d4dcacc13908d1a1875411067d` (tree `97bcafc67cd1c494f59125c5a0e1f3df60beadf8`), `vpsadmin.vinyl-cache` | Full runtime and routing equal to the isolated patch with the legacy provider |

Both 26.05 cases used lock blob `9cf00f885ef89a87d347583529c21f21d1ce7306`. The 26.11 control and isolated C patch used `4833f6158bb75f2d7ad19ba1d746dd7ef60c6c5d`. The canonical case used a volatile override solely for `vpsadminServices`. The owner verified both provider follows.

All comparisons covered the full `ExecStart`, rendered VCL and routes. All five configurations retained the UNIX socket mode 0666, four nginx API/auth routes to `/run/varnish/vpsadmin-varnish.sock`, the production and maintenance API vhosts, backend `/run/haproxy/vpsadmin-api.sock`, non-metrics pass and the 60-second metrics TTL. No case emitted a cache rename warning. The 26.05 cases used Varnish 8.0.2 with static `varnish` user/group and the existing tmpfiles rule. The 26.11 cases used Vinyl 9.1.0 with dynamic `vinyl-cache` ownership and `RuntimeDirectory` entries `vinyld` and `varnish` at mode 0755.

The two earlier attempts stopped on the unchanged 26.05 control before any candidate or 26.11 result. The first (`efaa2f25-047f-46a0-8231-4ad755f99f9f`) expected `/bin/varnishd`, while the pinned service uses `/sbin/varnishd`. The second (`6cdf6b10-4fdb-477e-86b4-0415fa790a64`) exposed the 26.05 service's generated UNIX argument, which adds `,HTTP` before `,mode=0666`. The passing operation checks the effective endpoint and mode and compares complete commands within each generation. [State checkpoint](state.md)

## Verification after review

- **A:** Native OAuth log-protection composition and `services-up` qualification. Prefer exact-head CI evidence or the focused local commands above where needed.
- **B:** Locked `nix run .#devcluster-check`, including auth-logo coverage, and the actual selected-source services evaluation at exact A and a 26.11 OS input.
- **C:** `confctl build cz.vpsfree/containers/prg/proxy` at the candidate's actual pins, subject to the design's cost/cache check. The five evaluations establish configuration parity. The build remains outstanding.
