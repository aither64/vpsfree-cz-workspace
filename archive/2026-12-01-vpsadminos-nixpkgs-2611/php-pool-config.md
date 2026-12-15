# CONFIG PHP-FPM warning

The three legacy PHP WebUI configurations at CONFIG master `b49a80df` all
reproduce the pool-specific string `phpOptions` warning in 43 seconds of
ordinary, targeted confctl system evaluation. They use the `vpsadmin` channel,
which maps to `vpsadminServices` at
`8f923cee5e55c261ec3e2f258ae17200ff9f0af4`. The raw string comes from that
provider's `nixos/modules/vpsadmin/webui.nix`. The only CONFIG assignment to
`phpOptions` is already structured. It is the session cleanup helper used by
other PHP services, outside these three pools.

The WebUI PHP-FPM units all select PHP 8.5.13 and `Europe/Amsterdam`. The two
production peers use the same error-reporting mask, while `int.webui-dev`
explicitly selects `E_ALL`. The old generated INI appends session and Redis
extension directives. All three top-level evaluations force the actual pool
configuration. Their shared provider generates the existing `require` for
`/private/vpsadmin-webui.php`, which provides the operator's runtime session
overrides. This work checks that inclusion without reading the private file.
[Baseline stderr](php-pool-config-evidence/baseline.stderr)

The clean, registered `configuration-php-pool` worktree is on branch
`2026-12-13-vpsadmin-webui-php-options`. Its declared shell has the locked
Overcommit bundle and ordinary hook trust. The exact published provider
revision is the remaining prerequisite for the pin and final checks.
[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)

For adoption, use `nix develop --no-write-lock-file -c confctl inputs channel
set --commit vpsadmin vpsadmin <published-provider-sha>` from that worktree.
The prepared checks compare all lock roots and force the actual target systems,
PHP-FPM unit, INI input, pool settings and private session include for
`int.webui1`, `int.webui2` and `int.webui-dev`. Scoped evaluation may realize
only the provider source as a normal evaluation dependency, as observed on
the baseline. A bare worktree-add hook stopped for a missing bundle after the
checkout and registration had completed. The declared shell supplied the
locked bundle and the trust check succeeded without recreating the worktree.

The provider owner established that putting only Redis in the main pool INI
would load it before the package's scanned session module and fail at startup.
The first candidate `bcf3500e` assembled a new PHP wrapper. Independent review
found custom PHP environment and pool-override cases that need preservation.
The unpublished successor keeps the existing wrapper and puts the extension
adjustment in the WebUI FPM unit's scan-directory environment. The final
checks will read that environment from the generated unit, confirm the same
PHP package and ABI, verify the exact session and Redis paths in load order,
and inspect the native startup diagnostics and effective values. The CONFIG
worktree remains clean while the corrected provider revision is pending.

During preparation, the reviewed local correction was
`60d21ba6cc0dcef77b8d0a07876e411a4698c378`. The canonical SSH read at that point
showed provider `master` at `676df07d` and no feature ref. CONFIG adoption
started after the provider published the follow-up revision below.

## Final pin and verification

The published reviewed provider is `528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38`.
The ordinary confctl channel setter committed only `flake.lock` at CONFIG
`8795177f1288d035db393cbfab558ddbfa6f0abd` on `b49a80df`. The lock SHA256 is
`43aa2124d78c75373291bf01804d96d0194c7647b67e818ac1147503a5816056`.
All eighteen other lock root graphs are unchanged. The existing
`vpsadminWebui` and `vpsfreeNotificationTemplates` follow edges still resolve
through the updated provider. The required normal hooks passed. The generated
commit message produced a nonblocking width warning. There are no migrations.
[Lock scope](php-pool-config-evidence/lock-scope.txt)

All three actual pinned host evaluations succeeded. The full stderr contains
only the provider-source archive build message, with zero pool deprecation
warnings. The exact generated unit for each host still uses the original
PHP 8.5.13 package and the same FPM pool settings derivation. All three units
selected the same package and addon scan directories. Two generated INI
files were realized for the native checks. The provider's already valid scan
fragment was reused. No system closure was built.

| Host | Effective timezone | Error mask | Native modules |
| --- | --- | ---: | --- |
| `int.webui1` | `Europe/Amsterdam` | 22519 | session and Redis |
| `int.webui2` | `Europe/Amsterdam` | 22519 | session and Redis |
| `int.webui-dev` | `Europe/Amsterdam` | 30719 | session and Redis |

`php-fpm -i` used each generated unit's exact binary, main INI and
`PHP_INI_SCAN_DIR`. All three returned success without PHP startup stderr.
The parsed INIs load the exact baseline session library before the exact
Redis library, once each. The PHP package references the exact baseline
PHP ABI output. The generated WebUI PHP config still includes the existing
private runtime session settings file on every host. The private file,
live Redis session behavior and other consumers of the channel fall outside
this check. [Pinned hosts](php-pool-config-evidence/final.json) ·
[Evaluation stderr](php-pool-config-evidence/final.stderr)

CONFIG feature `2026-12-13-vpsadmin-webui-php-options` was published and
verified over canonical SSH at `8795177f1288d035db393cbfab558ddbfa6f0abd`.
The same read verified master at `b49a80dfc1230463f1166364e9b1b17da003e9d5`.
The exact base-to-head comparison is captured in the portal. The lead owns
integration. [Publication refs](php-pool-config-evidence/published.refs)
