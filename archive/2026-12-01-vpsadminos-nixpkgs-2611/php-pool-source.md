# vpsAdmin WebUI PHP-FPM pool settings

Provider worktree `vpsadmin-webui-phpfpm`, branch
`2026-12-13-webui-phpfpm-settings`, remote `git@github.com:vpsfreecz/vpsadmin.git`.
The base is canonical master `676df07da0607588a5b3251b277daeb7b136d714`.
The complete range is one commit
`528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38`, tree
`5287d66181b3286bbcb4872ec50e5fe2e6761308`. It modifies
`nixos/modules/vpsadmin/webui.nix` (`79350cb92a8d9d32245d9e8adb190d56b268b1d6`) and
`tests/suite/webui-protocol.nix` (`d9521d1c96b13d5c5a9f027a8f30ad4a5ae32d7a`).
The reviewed provider code at `60d21ba6` matches the focused projection.
The only later change is the operator paragraph in the
`vpsadmin.webui.extraConfig` option description. The fixture blob is identical,
and the final option-description evaluation and normal hooks passed.
No migrations, dependency updates, test-selection
changes, workflow edits or superseded approach in the candidate history.
The unpublished first reviewed head `bcf3500e` is retained under
`backup/2026-12-13-webui-phpfpm-first-review`.

## Review follow-up

1. **Keep the configured PHP package.** Nixpkgs `withExtensions` on a
   customized `buildEnv` can discard its `extraConfig`. The modern WebUI pool
   now keeps the package and its scan directory. It only appends a WebUI
   directory to that FPM unit's default `PHP_INI_SCAN_DIR`.
2. **Load both extensions even with an explicit same-ABI package.**
   The small generated fragment uses the selected native `php-fpm -m`
   against the package INI to emit only missing modules. It adds session
   before Redis and uses the selected package's extension outputs where
   provided. For a same-ABI package without that metadata, the old package
   set remains the source of the extensions. A package that already loads
   both receives an empty fragment. A prior local draft that put Redis
   directly in the pool INI failed with undefined `php_session_register_module`.
   The scan order now keeps the package's INI and avoids duplicate loads.
3. **Migrate raw pool fragments on 26.11.** An upstream pool accepts either
   lines or attributes. Additional string definitions using `mkBefore` or
   `mkAfter` must migrate to attributes when this pool uses attributes.
   The source comment records that boundary. The protocol fixture now
   branches on the child module's actual option interface and keeps its
   same session directory. The old lines-only pool and fixture stay exact.

A consumer explicitly overriding the FPM unit's `PHP_INI_SCAN_DIR` still owns
the override and its extension loading. The ordinary Nixpkgs wrapper exposes
its scan file via `phpIni` and uses a default scan path. The three actual
CONFIG WebUI pools have no package or scan-directory override. Owner1 owns
their separate exact consumer projection. The shipped code does not change
FPM unit sandbox settings, nginx, the PHP CLI environment or active services.
No visible WebUI, application, locale or KB contract changed. The local
compatibility explanation belongs beside the affected Nix options.

## Verification

The exact NixOS `66c57d8321982360dbdfea29dc7815778ae28b97` generator produced
the before/after unit and INI data. The matching PHP-FPM 8.5.13 executable
read those actual INIs and the projected unit environment. All cases preserved
the selected package, pool settings, `phpEnv`, FPM pool config, extension
objects and effective reported values. Every candidate loaded both modules
with empty PHP stderr and no target NixOS warning.

| Case | Outcome |
| --- | --- |
| Stock PHP | Default mask 22519, Europe/Prague, 128M. Appends Redis only. |
| Customized global `buildEnv` | Keeps 192M from `extraConfig`, UTC, mask 30719. Appends Redis only. |
| Explicit pool package with neither module | Keeps 224M from `extraConfig`, default mask/timezone, and the actual protocol fixture's `/var/lib/webui-protocol-sessions` override. Adds session before Redis. |
| Explicit pool package with both modules | Keeps 240M from `extraConfig`, default mask/timezone. Adds no modules. |
| Current provider 26.05 pin `3c1b4aef` | Exact previous/candidate equality for the protocol row, including the package, pool options, generated service/INI identities and fixture script. |

The focused plan realized only three fixture wrappers plus their INI inputs,
seven generated pool INIs and four session/Redis scan fragments. No VM ran.
The prior selector suite 54 runs/721 assertions, qualification suite 33
runs/195 assertions and inventory apply to the same two paths and unchanged
policy. The ordinary selection is 24 cases including `webui-protocol`, plus
the named HTTP check. The HTTP module, native nginx and Vinyl checks passed
on the dedicated `ddb397fd` 26.11 input. The successor selects the same
derivation `addc2m7hyxz49p618wrfri7hmsa6xif6-oauth-client-log-protection.drv`.
Nix parse, nixfmt, diff checks and ordinary Overcommit 0.76.0 pre-commit and
commit-message hooks passed under the repository's Nix environment.

The first normal commit attempt exposed a missing API bundle in the fresh
worktree. Preparing the declared API shell and entering normal Git without
the root Bundler preload restored all hooks. No hook or lock changed. Only
the lead owns the independent affected re-review and default integration.
The lead accepted the affected review and the operator-migration wording.
The feature ref was published and verified over canonical SSH at
`2026-12-13T16:17:46Z`. The same read showed `master` still at `676df07d`.
The portal captured exact base `676df07d` and published head `528dba35`.

Raw receipts under ignored `php-pool-source-1/`:

| Receipt | SHA256 |
| --- | --- |
| `second-projection.json` | `f3b04cb46ce117300e3deb96fc0063ee90990571f8cb11e40712da354a85e360` |
| `second-native-comparison.log` | `f5a21e3038648241388b73baff27216dffd1a153fd3dc032d5fd1196a2fdce3c` |
| `second-build-plan.log` | `4c5fddf405e2b21a234eb613ccc575dfbeab8f5a6ab096597d763440bbf4bff0` |
| `accepted-doc-only.diff` | `330159d28a82bd5bdb901536e20ec62699e43f4430ceac65d59a04abede9d02d` |
| `final-commit.log` | `dd0b6bb237924e780b26104c81f0869635f471c65b81eda71804dec73cb76837` |
| `feature-remote-after.tsv` | `99657c1a4643e3f0bcbaca70b49ce34f90aede293b651c58a4d400974a2418f4` |

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
