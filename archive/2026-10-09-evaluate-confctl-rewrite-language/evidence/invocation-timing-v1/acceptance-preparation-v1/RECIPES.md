# Prepared invocation-timing final-pair acceptance templates

These are new evidence templates, not executed acceptance. Application source
remains frozen at ../implementer4/SOURCE_READY-v1.json. This packet copies the
active evidence/tui-progress-polish-v2/acceptance-preparation-v1.
INVOCATION-COPY-PROVENANCE.json records every source/destination hash and the
constrained verifier/recipe diff. The copied ORIGINS.json, NEW-COPY-PROVENANCE.json,
old diffs and root adaptation records remain historical and byte-exact.
Root owns actual final review/folded commits, publication/pin, output identities,
verification watchers, raw receipts and product/VM execution. All core/config
arguments remain required. There is no d9/a2 or other historical revision default;
installed flake placeholders fail closed until root renders the reviewed pair.

The finite templates derive from accepted products-v8, configuration-v2 and
installed-v4. ORIGINS.json and per-file diffs preserve old source provenance;
old sources/receipts are unchanged. Copied check.py/ruby-hook-probe.py/
shell-probe.sh stay exact. The intentionally offline T3 derivation stays offline
internally; outer realization/development uses normal substitution without
--offline. Retain --no-write-lock-file and persistent source/product/shell/image
roots. No --no-link. Do not import old checkpoint run/main/write-tree helpers.

New template fields and adaptation:

- products-selector.nix requires both final revisions, same configuration core
  pin, normal package equality and enabled real native check tools for normal,
  prototype, prototype fixture and operation package. It exposes actual product
  and ordinary/proxy output/drv identities, retaining exact module/license/caller
  inputs and the site26f/Ruby overlay. No final output paths are guessed.
- configuration-selector.nix requires both revisions, compares actual core and
  configuration normal drvs, and exports the existing finite14 product/tool/
  shell/check/dependency identities. Hardcoded previous normal output/drv/head
  assertions are removed. verify-configuration-installed.py requires the new
  products identity JSON to bind actual normal output/drv instead. It preserves
  installed MIT/GPL, ten-path registry, fixture-template, exact manifest/proxy
  and non-Ruby closure checks against immutable configuration source.
- configuration-driver-template.py is the bounded accepted configuration runner
  with explicit required final pair, review/product receipts, new results,
  product identities and runtime-file binding. It retains root preservation,
  shell probes, the five-input frozen Ruby fixture, local bare push and T3 trust/
  staged-source/manifest rejection checks. It is not a release driver.
- installed-selection-template.nix retains oraclecc406, old719/final/rebuilt
  source/package/registry pairs, ordinary normal/prototype drv assertions,
  effective real check tools, guest closure and source/license/SDK bindings.
  Only actual future core/config placeholders replace the historical pair.
- installed-driver-template.py takes explicit final heads, selection digest,
  owned state/results and new review/products/configuration acceptance/identity
  receipts. Native image/VM/kernel/closure guards remain. Its first successful
  VM path invokes verify-installed-result.py; it does not carry the old bad
  negative regex or require a previous failed postcheck.
- verify-installed-result.py requires native0, exactly26 ordered terminal
  succeeded records, expected_success and both real wrapper cases. Example
  names containing failed/skipped are not misclassified. It parses each entire
  guest JSON without fallbacks, strict-decodes Base64 and verifies the latest
  complete31-row frame ending ESC[32;1H ESC[2K, compact context, plain token/logs
  above bars, actual Building1/1 with padding-aware fields, unobserved Fetching
  without a fabricated count/bar, normal-only styling and once-only scrolled
  prelude. It also checks the final complete panel, aligned Building/Fetching
  detail columns with blank absent fields, and no header/selected-task replay
  after the final native suffix. An absent/clipped full log locator may be
  recovered once; normal Built generations must follow. Held-eval timing and
  actual positive-total cross-family track equality remain Main PTY gates.
  It now requires the extra timing header immediately after Command, four
  context rows with Full log last, and the same local RFC3339 Started value in
  held/final panels and the terminal report. Live durations truncate to whole
  seconds: 0s / 1m 1s / 1h 0m 1s; no artificial sleep/threshold is added.
  Final elapsed cannot go backwards and the final three-decimal total covers it.
  One complete uncolored Timing footer must follow the final native marker and
  ordinary Built generations, with this fixture's actual Evaluation/Build,
  zero Prompt wait, Other and Total rows. It must be the terminal suffix, never
  a blanket Timing-line filter. Raw held/final bytes and all prior complete
  frame/suffix capture artifacts are saved exactly as before. The payload's
  narrow timing facts must equal values parsed from those actual raw captures.
  These PTYs merge stdout/original stderr: they prove order/uniqueness, not
  stderr-only policy or unchanged stdout. Root's separated-stream Main tests
  own those assertions. In-flight elapsed increases and held-eval timing remain
  production PTY gates; prompt/work overlap belongs deterministic fake-clock
  ledger tests, with no invented simultaneous host-work seam.
  No historical failed qualification is expected or relabeled.

Root command skeletons below are prepared only. Supply actual reviewed/folded
CORE_REVISION/CONFIG_REVISION, fresh owned output directories and explicit new
receipt paths. Root first validates final source inputs and runs selected static
Nix/Python/Bash checks; this preparation performs Python AST validation only.
No template was executed, evaluated, built or runtime-tested here.

```sh
PREP=/home/aither/workspace/ai/vpsfree.cz/work/2026-10-09-evaluate-confctl-rewrite-language/evidence/invocation-timing-v1/acceptance-preparation-v1
nix eval --impure --no-write-lock-file --json --file "$PREP/products-selector.nix" \
  --argstr coreRevision "$CORE_REVISION" --argstr configurationRevision "$CONFIG_REVISION" identities
nix build --impure --no-write-lock-file --json --print-build-logs \
  --file "$PREP/products-selector.nix" --argstr coreRevision "$CORE_REVISION" \
  --argstr configurationRevision "$CONFIG_REVISION" \
  normal prototype docgen docs fixture operationCLI tools \
  --out-link "$PRODUCT_RUN/roots/products"
python3 -B "$PREP/configuration-driver-template.py" \
  --core-revision "$CORE_REVISION" --configuration-revision "$CONFIG_REVISION" \
  --results-dir "$CONFIG_RUN" --core-review "$CORE_REVIEW" \
  --configuration-review "$CONFIG_REVIEW" --core-products "$CORE_PRODUCTS" \
  --products-identities "$PRODUCT_IDENTITIES" --runtime-binding "$CONFIG_RUNTIME_BINDING"
```

Root records product identities stdout under PRODUCT_IDENTITIES, checks new
ordinary normal/prototype/docgen/docs/fixture/operation products, replay references,
GPL/dependency notices/help and closure, and creates the exact core-product
acceptance receipt before selecting the configuration runner. The previous
verify-products-v8 uses historical receipt names; root adapts a new copy and
checks new source/input equality, rather than importing an old driver or
declaring old installed-output success for new revisions. Configuration review
may be pending while core products run through a separate root-selected source;
the final-pair selector above intentionally requires the actual matching pin.

Render installed selection using only the two exact40-hex revisions, never the
operator's working source. Root retains its resulting file digest and creates
only operation-owned directories/roots under the current evidence operation:

```sh
python3 - "$PREP/installed-selection-template.nix" "$VM_ROOT/selection/flake.nix" \
  "$CORE_REVISION" "$CONFIG_REVISION" <<'PY'
import pathlib, re, sys
source, target, core, configuration = sys.argv[1:]
assert re.fullmatch('[0-9a-f]{40}', core)
assert re.fullmatch('[0-9a-f]{40}', configuration)
text = pathlib.Path(source).read_text()
for marker, value in (('@FINAL_CORE_REVISION@', core), ('@FINAL_CONFIGURATION_REVISION@', configuration)):
    assert text.count(marker) == 1
    text = text.replace(marker, value)
pathlib.Path(target).write_text(text)
PY
python3 -B "$PREP/installed-driver-template.py" \
  --core-revision "$CORE_REVISION" --configuration-revision "$CONFIG_REVISION" \
  --results-dir "$VM_RUN" --vm-root "$VM_ROOT" --selection-sha256 "$SELECTION_SHA256" \
  --core-review "$CORE_REVIEW" --configuration-review "$CONFIG_REVIEW" \
  --core-products "$CORE_PRODUCTS" --configuration-acceptance "$CONFIG_ACCEPTANCE" \
  --configuration-identities "$CONFIG_IDENTITIES"
```

Review inputs use exact head plus acceptedForLongChecks; product/configuration
acceptance receipts use status0 and exact head/core keys as in the retained
root receipts. Paths are explicit and never auto-selected from historical
filenames. Root checks effective fixture sharedFileSystems={}, disks=[], isolated
user network, kernel/initrd/image/toplevel and required source/product closure
paths before VM. The driver retains its existing native kernel guard and the
previously classified exact source-archive fetch exception; root requalifies
that classification if encountered. No host/fleet operation or human visual
approval is inferred from a fixture pass. Do not copy a stale registry.

Meaningful post-review root selectors already present on disk include
TestBuildPresentationProductionPTY, TestBuildPresentationFrameExtraction,
TestLiveViewReservationPreservesPreludeAndCompletePaintBoundary,
TestLiveViewResizeDefersReservationUntilPromptReturns,
TestHealthLiveProductionStandaloneAndDeploymentBeforeChildExit,
TestDeployLivePTYCopyBeforeCompletion,
TestDeployLivePTYActivationAndPromptBeforeCompletion,
TestDeployLivePTYRebootBeforeCompletion, TestGenerationGCLiveProductionTTY and
TestSSHLiveTTYStreamsCompletionProgressAndResize. Reconfirm final names/ranges
after owner integration. Root selects these plus shared UI width/color/model,
full native/race/platform gates under the normal watcher policy; imp4 ran none.
The whole installed gate remains delivery_installed, exactly26 cases.

SDK9a, site go.mod/go.sum/vendor/proxy/licenses and normal/prototype real check
inputs remain protected. Full-root product/docs and configuration pin-bound
registry/tools rebuild/rebind; stdlib helper filters/compat producers do not
change by inference. Preserve historical v8/v2/v4 acceptance, failed receipts and
operator worktrees. Session OPEN; NO MIGRATIONS.
