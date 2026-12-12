# Final TUI installed selection: preparation only

`tui-installed-selection-template.nix` is a new flake template derived from the
accepted9a/config394 installed selection. Root supplies both exact final reviewed
revisions after the normal configuration pin. Its placeholders intentionally fail
the revision assertions until rendered. No evaluation, build or guest run occurred.

The template preserves oraclecc406, the three retained old719 store inputs, the
final SDK pair and old719-to-final rebuilt pair, site26f with the Ruby3.4 overlay,
the ordinary normal CLI and guest-bound operation CLI. It adds the matching
ordinary-prototype derivation assertion. Both ordinary products enter the existing
guest closure through the committed suite. Real nativeCheckInputs remain enabled;
operation/replay bindings are unchanged. Expected complete batch: **26 cases**,
including the two real-wrapper build PTYs and all original24 cases. Each new case
observes the CLI and real Nix builder alive, release file absent and live frame
containing its token/context before releasing the builder, then checks exit/effect
and cleanup. Other live families retain their separate production-adapter tests.

Inspected core64095a/tree4636c2: all five `extension/` files, actual protocol owners
`internal/core/extension.go` and `extension_registry.go`, manifests, dependency
producers, GPL/dependency licenses and five source notices equal accepted9a.
There is no `internal/extension` subtree. The36 changed Go files use only existing
external package paths: x/ansi, x/sys/unix and x/term, already imported in9a.
SDK9a, site manifests/default.nix and their ordinary/proxy hashes stay exact.
The template asserts those byte bindings, actual core/config caller tools,
configuration's core pin equality, and normal/prototype ordinary derivation
equality. See `tui-installed-selection-inspection.json` for exact hashes.

| Producer/filter | Changed selected inputs and disposition |
| --- | --- |
| Normal, ordinary prototype, docgen, prototype fixture, operation CLI | Full-root source includes the TUI changes; select new derivations and run enabled checks after review. Producer/filter definitions, wrappers, real check tools and license installs are unchanged. |
| Docs and installed suite | Rebuild/rebind docgen/revision-dependent docs and the changed driver/packages/suite, image and guest closure. |
| auto-rollback, build-netboot-server, kexec-netboot, carrier-env, hook-checker | No changed files pass any of their five existing filters. Retain stdlib/module-mode contracts; root compares actual final identities before output reuse. |
| Compat tools | Entire tests/compat subtree and producer unchanged; no changed selected source bytes. Confirm final identity rather than assume a rebuild or an acceptance result. |
| Core/site hook tools, configuration site source/package/registry/shell | New immutable core source and pin-derived bound flake.lock can change these identities. Rebind/rebuild as selected; site SDK/manifests/vendor/proxy content remains fixed. |

No filter definition changed. Core bLU ordinary / pu1 proxy and site oVS ordinary /
N6g proxy inputs remain content-compatible by the exact graph/import/producer
bindings above. Full-root source changes may alter fixed-output derivation
identities; this preparation does not prove store-output identity or realization.

Root's intended command skeleton follows. It is **unexecuted**. Root fills the
four variables with actual reviewed revisions and owned evidence/state locations,
then uses its safe receipts and fresh verification watcher. Do not use the old
run/main/write-tree logger or manually tested configuration checkout as a source.

```sh
TUI_SELECTION_TEMPLATE=/home/aither/workspace/ai/vpsfree.cz/work/2026-10-09-evaluate-confctl-rewrite-language/evidence/tui-restoration-v1/tui-installed-selection-template.nix
python3 - "$TUI_SELECTION_TEMPLATE" "$TUI_INSTALLED_SELECTION/flake.nix" \
  "$TUI_CORE_REVISION" "$TUI_CONFIGURATION_REVISION" <<'PY'
import pathlib, re, sys
source, output, core, configuration = sys.argv[1:]
assert re.fullmatch(r'[0-9a-f]{40}', core)
assert re.fullmatch(r'[0-9a-f]{40}', configuration)
text = pathlib.Path(source).read_text()
for marker, revision in (
    ('@FINAL_CORE_REVISION@', core),
    ('@FINAL_CONFIGURATION_REVISION@', configuration),
):
    assert text.count(marker) == 1
    text = text.replace(marker, revision)
pathlib.Path(output).write_text(text)
PY
nix eval --offline --no-write-lock-file --json \
  "path:$TUI_INSTALLED_SELECTION#selection"
nix build --offline --no-write-lock-file --print-build-logs \
  "path:$TUI_INSTALLED_SELECTION#tests.x86_64-linux.delivery_installed" \
  --out-link "$TUI_VM_STATE/config.json"
nix run --offline --no-write-lock-file \
  "path:$TUI_INSTALLED_SELECTION#test-runner" -- test --system x86_64-linux \
  --jobs 1 --status-interval 30 --verbose --no-destructive \
  --state-dir "$TUI_VM_STATE/s" delivery_installed
```

Before the VM command, root checks actual rendered bindings, matching ordinary
normal/prototype derivations, real operation check inputs, replay references and
required closure paths. Require actual guest JSON sharedFileSystems={} and
disks=[] (no added host disks/shares), plus the existing isolated user network.
The template adds no machine overrides/shares/disks. Its boundaryExpectation is
expected data, not a substitute for that effective-configuration check. Preserve
the root kernel/image guard. The old generated JSON/oracle source store paths
from the historical receipt are no longer present; root must materialize/check
the new immutable selection. All three literal old719 inputs still exist.

Separate normal/prototype/docgen/fixture product builds use the existing
`tui-products-selector.nix` with BOTH `--argstr coreRevision "$TUI_CORE_REVISION"`
and `--argstr configurationRevision "$TUI_CONFIGURATION_REVISION"`, then its
`normal prototype docgen fixture operationCLI tools` outputs. Root owns GPL/
notices, closure, help, replay and production PTY verification. The old24 pass
does not establish restored TUI acceptance. Current final committed review,
configuration pin/review, evaluation, products and VM acceptance remain root gates.

Only evidence files were written. Core/config physical indexes and observed
status remained unchanged. Session stays OPEN; NO MIGRATIONS.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
