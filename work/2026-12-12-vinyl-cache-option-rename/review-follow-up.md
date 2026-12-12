# Vinyl Cache option rename — review follow-up

The amended A receipt and canonical-provider recheck supersede the corresponding evidence for the original A head. The [first-review packet](review-packet.md) retains the original A/B/C heads and evidence. [Design](design.md) · [State](state.md) · [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-12-vinyl-cache-option-rename/)

## A revision and finding

Repository `vpsfreecz/vpsadmin`, branch `refs/heads/2026-12-12-vinyl-cache-option-rename`, worktree `worktrees/2026-12-12-vinyl-cache-option-rename/vpsadmin`.

| Revision | Commit | Tree |
| --- | --- | --- |
| Common base and parent of both versions | `14766f2927f775396f4b3d9de629325e5dda8e25` | — |
| First reviewed | `380e66b18ae212d4dcacc13908d1a1875411067d` | `97bcafc67cd1c494f59125c5a0e1f3df60beadf8` |
| Amended | `8f923cee5e55c261ec3e2f258ae17200ff9f0af4` | `e14288855bd6f03886e66608bcf9a6ef84ff3410` |

`git diff 380e66b18ae212d4dcacc13908d1a1875411067d..8f923cee5e55c261ec3e2f258ae17200ff9f0af4` isolates the amendment. `git range-diff 14766f2927f775396f4b3d9de629325e5dda8e25..380e66b18ae212d4dcacc13908d1a1875411067d 14766f2927f775396f4b3d9de629325e5dda8e25..8f923cee5e55c261ec3e2f258ae17200ff9f0af4` compares the two single-commit series. The final base-to-head binary full-index diff SHA-256 is `bfd539bb42260b42b6b037bbfb8adf38464f9621f125ad0bbf17ef01bf3473dd`.

The amended commit, `nixos: rename the vpsAdmin cache option to Vinyl Cache`, adds 174 lines and removes 63 across ten files, with 83% rename similarity for the cache module. The owner reports a clean worktree, no obsolete commits or repeated dependency updates, and no migrations, schema changes or persisted-data conversion. Inputs and runtime test identities stay fixed.

The first review found a **Blocking** regression in legacy option priorities. At the first reviewed head, the whole-prefix alias could drop ordinary sibling settings under a partial legacy `mkForce` and pass a forced leaf or `api` wrapper through as data. The amendment applies standard `lib.mkRenamedOptionModule` at all five declared option boundaries: `enable`, `bind.address`, `bind.port`, `bind.mode` and `api`. The last is one `attrsOf (submodule …)` option, where forwarding preserves both the whole-option override and normal vhost merges. Legacy option metadata remains available and hidden. Reading a legacy value yields the merged value and emits Nix's obsolete-option read trace.

The amendment changes exactly four files.

| Path | Change |
| --- | --- |
| `nixos/modules/vpsadmin/vinyl-cache.nix` | Five aliases at declared option boundaries |
| `tests/oauth-client-log-protection/module.nix`, `tests/oauth-client-log-protection/module_test.py` | Three additional cache cases and assertions for working legacy overrides and warning behavior |
| [`docs/http-log-protection.md`](../../worktrees/2026-12-12-vinyl-cache-option-rename/vpsadmin/docs/http-log-protection.md#cache-service-on-nixos-2611) | vpsAdmin NixOS operator reference for the 26.11 support boundary and rename warnings. Addresses the original Advisory about the 26.05 evaluation claim. |

## Amended A check binding

`implementer0` reported the following results at amended source tree `e14288855bd6f03886e66608bcf9a6ef84ff3410`, which matches the tested staged tree. The grouped evaluation used exact `nixpkgsModuleChecks` pin `ddb397fda8b255035d717e1d2b9170f57a8edfc7` (26.11).

- The actual base, amended legacy definitions and amended canonical definitions matched on enablement, bind values, API vhosts, command line and exact VCL for grouped partial `mkForce`, leaf `mkForce`, whole `api` replacement and nested API overrides. The first reviewed head reproduced the grouped, leaf and whole-option failures.
- Each distinct defined legacy option produced one `config.warnings` entry, including cases with two definitions of the same option. Canonical-only definitions produced zero. Intentional legacy reads returned the expected values and emitted obsolete-name read traces. All 11 exact-pin cache fixture cases and their assertions passed.
- Nix parse and format, `ruby tests/ci-selection-test.rb` (54 tests, 721 assertions), `ruby tests/ci-qualification-test.rb` (33 tests, 195 assertions), selector inventory and final diff check passed. The exact committed CI diff still selects `http-log-protection` and `services-up` once each, with four backend, nineteen mock and one wire case.
- The ordinary amend exited 0 with pinned tools. MigrationSpecs, Nixfmt, both i18n hooks, RuboCop and all commit message hooks, including TextWidth, passed.

## Consumer evidence applicability

| Package | First-reviewed range | Applicability after A amendment |
| --- | --- | --- |
| B · Development cluster | `eabf68d87b6a5b966306577697df735627602094..17a05f25385a49b62007db87c1a0313e8f2b5613` | The B head, installed-pin inputs and standalone old/canonical projection inputs are the ones in the first-review packet. Actual selected-source 26.11 evaluation still needs to bind amended A. |
| C · Production proxy | `520534cf45f4997c3fbc6471cbed64c62c502378..d377ba1e22484981487ad58818fe8a85ecb27cc9` | The C head and four cases using the original 26.05 and 26.11 providers retain their exact inputs and first-review evidence. The canonical 26.11 case was rechecked with amended A. |

### C canonical recheck

`implementer2` reconciled canonical-only proxy operation `0138cde4-4032-46ac-9baa-cf6befa63bb9` (exit 0, 6.2 seconds). The only changed input was `vpsadminServices`, from first-reviewed A to amended A and its exact tree above. The isolated 26.11 configuration was `c13c4d0345efc887df7c59ddab43343b1ca10c33` with C's frontend patch, store source `/nix/store/br2qdldwk3ds1zgv18p55ckbv5sgqi25-source` and NAR SHA-256 `a569be2f0a0ff41d80d90ca2fd6e133e63ec18ed4f27fc8f343b985b715c66a0`. The Nixpkgs follow was `66c57d8321982360dbdfea29dc7815778ae28b97`, the proxy OS `606b161262f37582f61c52b2ba318cd79f4a90d4`, and the vpsAdmin OS follow `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`. C's actual configuration lock remains the one in the first-review packet.

The original and refreshed canonical JSON matched after excluding `.input.provider`. The owner also confirmed runtime and routing equality against the pinned 26.11 upgrade-candidate control. The proxy selected `vpsadmin.vinyl-cache` with zero rename warnings, Vinyl 9.1.0, dynamic `vinyl-cache` ownership, runtime directories `vinyld` and `varnish` at 0755, and UNIX socket mode 0666. All four nginx API/auth routes, HAProxy routing and VCL matched. The remaining four C cases use the unchanged inputs from operation `03d24dd1-4ad0-4654-88f4-dbd147efb4b1`.

The refreshed output at `/tmp/vinyl-cache-package-c.PcnzgbNP/results.Zu6frLJA/canonical.json` has SHA-256 `f22943b5737f836c1b8dea596d56de30ee86970cdd9b9daac8dbd01010c1d2a99`. The original canonical output has SHA-256 `811044093eb6386b4f9b1d1615eca4e7264865997f69d16cde79b17c3edac832`.

The lead owns review disposition and any affected-lane rerun with retained `reviewer0` (`gpt-6.2-sol`, `xhigh`). Native A composition and `services-up`, B locked `devcluster-check` and selected-source evaluation, and C scoped proxy build remain the post-review verification in the [first-review packet](review-packet.md#verification-after-review).

## Final C delta on merged Nixpkgs 26.11

At publication, configuration `master` advanced to `c13c4d0345efc887df7c59ddab43343b1ca10c33`, the exact 26.11 control used in the original proxy matrix. The final clean range is `c13c4d0345efc887df7c59ddab43343b1ca10c33..ad5a19b4133441e49711fea457c27fcd2c3ec6ff`, tree `001e12717658e3a33d747f73b8f1dcd46e434dec`, in `worktrees/2026-12-12-vinyl-cache-option-rename/vpsfree-cz-configuration`. Published A `8f923cee5e55c261ec3e2f258ae17200ff9f0af4` and B `17a05f25385a49b62007db87c1a0313e8f2b5613` retain their reviewed heads. [State](state.md) · [Final C design](design.md#c-production-definitions)

The final C series contains two commits, in order.

1. `1a1a4af2fdca605d2aea3d6441ed3eb76a87718d` `inputs: set vpsadminServices to 8f923cee`. Generated by `confctl inputs channel set --commit vpsadmin vpsadmin 8f923cee5e55c261ec3e2f258ae17200ff9f0af4`. The `flake.lock` blob changes from `4833f6158bb75f2d7ad19ba1d746dd7ef60c6c5d` to `beeeea9366823498f74fb337f5abf770d5896515`. Only `vpsadminServices` changes, from `14766f2927f775396f4b3d9de629325e5dda8e25` to published A. Its Nixpkgs and OS follows and all sibling inputs are retained.
2. `ad5a19b4133441e49711fea457c27fcd2c3ec6ff` `vpsadmin-config: use the Vinyl Cache option on the proxy`. `cluster/cz.vpsfree/vpsadmin/common/frontend.nix` writes `vpsadmin.vinyl-cache` directly. The sole importer, `cz.vpsfree/containers/prg/proxy`, receives the producer through `vpsadminServices`.

The final diff (`git diff c13c4d0345efc887df7c59ddab43343b1ca10c33..ad5a19b4133441e49711fea457c27fcd2c3ec6ff`) adds four lines and removes four across two files. The generated pin and handwritten frontend change are separate commits for one rollout. The pin comes first so the legacy settings still work through A's alias during the commit sequence. The original, unpublished selector commit `d377ba1e22484981487ad58818fe8a85ecb27cc9` applied to the prior 26.05 base. Its captured comparison and `refs/dev-session/2026-12-12-vinyl-cache-option-rename/config-reviewed-selector` preserve that evidence outside the final range. There are no migrations, repeated pin updates or retained intermediate versions. The failed hook attempt generated the same lock bytes as the successful retry after repairing the pinned Ruby/Overcommit environment. The owner reports both commits passed ordinary hooks, with the expected generated-message TextWidth warning. Nix parse, pinned formatter and full-range `git diff --check` passed. [State](state.md)

| Evidence | Applicability to final C |
| --- | --- |
| Original five-case proxy matrix `03d24dd1-4ad0-4654-88f4-dbd147efb4b1` | Historical evidence for the selector and both daemon generations. Its pinned 26.11 control is the final C base. |
| Amended A canonical overlay `0138cde4-4032-46ac-9baa-cf6befa63bb9` | Exact published A on the same 26.11 base established expected runtime and routing parity under a volatile provider override. It supplies the comparison projection. |
| Final committed-lock proxy evaluation `c764d615-9361-49f6-bc13-327a099a8d05` | Passed (exit 0, 6.2 seconds) on the real proxy at final C, using its committed lock. Full JSON matched the exact A overlay after excluding only the configuration source path. Complete runtime and routing matched the pinned 26.11 release control. |

The final evaluation used source `/nix/store/g1hdn923zdyngh8gyxn84rhdrmx345sz-source` from `ad5a19b4133441e49711fea457c27fcd2c3ec6ff`, lock blob `beeeea9366823498f74fb337f5abf770d5896515`, and confctl `d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49`. It resolved published A and the same Nixpkgs, proxy OS and provider follows recorded for the amended A overlay, with no production-input override. The owner verified both archived lock blobs against their Git objects. Raw output `/tmp/vinyl-cache-package-c.PcnzgbNP/final-pin.lFGTnCMY/final.json` has SHA-256 `f04921d07c626edb173bee14076665265c899c6a68098b14bebd049d23c24951`.

The final proxy selected `vpsadmin.vinyl-cache` with zero rename warnings, Vinyl 9.1.0, matching full `ExecStart`, `/run/varnish/vpsadmin-varnish.sock` at 0666, dynamic `vinyl-cache` ownership and `vinyld` and `varnish` directories at 0755. VCL, the 60-second metrics TTL, four nginx API/auth routes and both HAProxy API backends matched the controls.

For configuration operators, roll back the frontend settings and lock together to the matched 26.11 configuration `c13c4d0345efc887df7c59ddab43343b1ca10c33` and provider `14766f2927f775396f4b3d9de629325e5dda8e25`, using the corresponding previous system generation if a deployment has already happened. That combination uses the legacy option with the same Vinyl daemon and socket ownership. [Design and rollback](design.md#ordering-and-recovery)

Final C remains high risk because it changes the binding between a published provider, a public Nix option, and the production proxy. The lead owns selection and disposition for the retained reviewer `reviewer0` (`gpt-6.2-sol`, `xhigh`), with General, Architecture and repetition, Scope and proportionality, and Risk and compatibility lanes on this delta. The scoped proxy build remains after review. [Final C design](design.md#c-production-definitions)
