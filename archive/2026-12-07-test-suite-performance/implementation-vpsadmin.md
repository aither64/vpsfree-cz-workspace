# vpsAdmin scheduling-cost adoption

Owner: implementer0. Current package: intended consumer changes committed and operation 116 compatibility checks passed; final review identified an explicit additional repository verification requirement. **Real source-positive isolation preparation, evaluation/dry graph and post-review realization have passed and their outputs were inspected.** Implementation/fixes remain owned by implementer0. No push, long integration, merge or deployment has been run by this package.

## Source and ownership

- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadmin`.
- Branch: `2026-12-07-test-suite-performance`; upstream target `master`; canonical remote `git@github.com:vpsfreecz/vpsadmin.git`.
- Fresh fetched base: **`c45b205fc75ce7705d78454f7af90209bb8b7cf3`**. Inspection-to-current master delta is empty. Source/workflow files come from this current checkout, not a copied older checkout.
- Old provider: **`e9d55bada43c888ae91139d549d156a0831817de`**. Final provider: **`d1ef52fbace36e9f31b418ed0767f57fed6a5c95`**, reviewed/published OS feature head, confirmed by fresh SSH `ls-remote`.
- Current consumer head: **`72d2eb754abfcde250739dd9fa2a2d03d187edb7`**; worktree clean.
- Exclusive vpsAdmin index/commit ownership: implementer0. Lead owns shared plan/state, review invocation, publication and CI.

`dev-session current` confirmed the trusted bound session. Both identity environment variables are absent; roster confirms implementer0 workspace-write. Read workspace Git/commits/deployment/lifecycle and retained project/session/docs/verification/team guidance; read vpsAdmin AGENTS.md, development/testing procedures, full tests/README.md and docs entry point before edits. Applied development-documentation, handoff and monitoring skills.

## Prepared scope

Fourteen parent scheduling ranks, exactly the firm initial groups from [vpsadmin-costs.md](vpsadmin-costs.md):

| Cost | Parents |
| ---: | --- |
| 5 | `admin/environment-defaults-propagation`, `admin/location-network-primary-switch`, `admin/nodectl-refresh-and-runtime-state`, `cluster/1-node`, `cluster/2-node`, `dns/zone-transfer-config`, `pool/create`, `tx/keep-going-final-state`, `tx/manual-confirmations`, `tx/release-retry-resolve`, `tx/rollback-state-machine` |
| 20 | `cluster/node-evacuate-concurrency`, `storage/complex-destroy-order` |
| 50 | `vps/user-data` |

Other parents retain default 10, including current mock WebUI and thirteen provisional long/boundary candidates. All parent assertions, script sets, fixture topology, resources and existing selection/accounting/recovery files remain unchanged. The two cluster wrappers add their rank to the resulting parent attrset rather than changing the shared helper's interface.

`AGENTS.md` points test authors to the new `tests/README.md#scheduling-costs` section. That section documents parent-only metadata, default 10, static descending exact groups/random ties, fit/backfill and uniform-random opt-out, common 1/5/10/20/50 scale and CI evidence maintenance. New/changed tests require reviewing cost with comparable successful full-parent evidence; short measured cases can explicitly lower it. Queue/preparation and overlapping child times do not become cost measurements. No updater/database/per-test timeout policy is added.

## Worktree/hook recovery

The requested `dev-session worktree add` failed after actual Git worktree creation because the repository's existing post-checkout hook required trusted signatures. Inspected the actual worktree/branch/portal registration and four custom hook implementations rather than recreating the branch or bypassing hooks.

Lead registered native hook-setup operation **`1a50de62071240008000000000000062`**, utility turn `01a25273-bfe6-7183-af5c-86ef1d528562`, exact command:

```sh
nix develop --command bash -c 'overcommit --install && overcommit --sign && overcommit --sign pre-commit'
```

Lead reported **passed**, exit 0, elapsed 47.5 seconds, command session 47805 joined, no outstanding sessions. Hooks/config/plugin signatures installed and verified. Confirmed executable `pre-commit`, `post-checkout`, `commit-msg` in the canonical repository hooks directory. No hook config edits or bypasses. A subsequent normal `dev-session worktree add ... --no-fetch` reconciled the existing registered worktree successfully without changing its base/branch.

## Quick checks so far

| Check / source | Result |
| --- | --- |
| Fresh `git fetch origin master`, base/HEAD comparison | Exact base `c45b205fc75ce7705d78454f7af90209bb8b7cf3`; no later master delta |
| `git diff --check` | Passed |
| Pinned nixfmt 1.5.0 on fourteen changed Nix definitions | Formatted/passed; only intended attrset additions |
| `ruby tests/ci-selection-test.rb` | 49 runs, 608 assertions, 0 failures/errors/skips; 2.88 seconds |
| `ruby tests/ci-qualification-test.rb` | 32 runs, 190 assertions, 0 failures/errors/skips; 0.80 seconds |
| `ruby tools/select_ci_tests.rb --check-inventory` | Exit 0; 145 script IDs / 125 parent paths; existing policy digest `4707f0e2843ecebb721d4c17079469d0b1bddb292b0397a34a4750e8b46ce45c` |
| Managed pre-pin batch `1a50de62071240008000000000000079` | Completed exit 65 after 610 seconds; command session 27867 joined. Format, selection (49/608), qualification (32/190), inventory and full metadata passed; all hooks except API i18n passed. API i18n lacked the local `activerecord ~> 8.1.1` dependency. |

The initial Ruby checks used the installed Ruby (read-only native helper tests). The managed batch reran them in the declared repository Nix environment, with formatter checks, full `testsMeta` evaluation and `overcommit --run`. Exact script `/tmp/2026-12-07-test-suite-performance-vpsadmin-prepin.sh`; no duplicate manual batch while queued. Metadata/inventory outputs were saved to `/tmp/2026-12-07-test-suite-performance-vpsadmin-prepin-{meta,inventory}.json`; raw output remains disposable.

A bounded process snapshot after the lead requested phase diagnosis found no remaining pre-pin script root; the authoritative terminal report then confirmed completion. No watcher log was polled or command duplicated. Parsed its completed metadata: **125 parents /145 scripts**, no `schedulingCost` field exported by the old provider (expected additive-attribute compatibility).

The failed hook is an environment setup gap, not a product/test failure: `VpsadminApiI18n` invokes the API-local bundle, which was not yet installed in this fresh worktree. MigrationSpecs, WebUI i18n, Nixfmt, PhpCsFixer and RuboCop passed. Requested one ordinary dependency-repair operation through lead:

```sh
nix develop .#api --command bash -c 'bundle exec rake vpsadmin:i18n:health'
```

The documented API shell enters `api/`, installs its isolated `.gems` dependencies and then runs the exact failed rake task. Preserve tracked Gemfile/gemset/lock content, never bypass hooks. After this repair, only the failed hook and normal commit hooks need rerunning; unchanged selection/inventory/metadata results remain valid for these stable source inputs. Repair operation `1a50de62071240008000000000000100` passed, exit 0, elapsed 154 seconds; lead confirmed command session 3672 and all owned work joined. Its API shell installed 122 isolated gems, used the ordinary MariaDB test setup and passed i18n health. Tracked status afterwards contains only the intended sixteen annotation/doc files; no tracked Gemfile, lock, gemset or provider changes occurred.

Provider owner implementer2 confirms the old framework accepts/ignores additive `schedulingCost` attrs. New framework exports typed positive integer parent metadata, old metadata defaults 10; no TestScript/native result callback changes. The annotation commit may therefore precede the isolated provider update. Final support/metadata assertions require the new pin; the old provider does not implement the rank yet.

## Provider delta and remaining compatibility work

The existing consumer pin is older than the OS feature base. Its delta to inspected OS base `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` is **494 files**, not scheduler-only. Relevant consumed changes include:

- OS flake outputs moved into `nix/flake/*`, preserving exported test-framework/package entry points;
- Nixpkgs stable/unstable revisions advanced and a `nixpkgsContainerStable` input was added; the consumer's `nixpkgs` follows the provider, so this is a real transitive environment change;
- prebuild now instantiates/realizes memory-bounded slices through `NixCli`, with fresh preparation samples and unchanged runtime pool ownership;
- Ruby package/source isolation and OS/runtime fixes change package inputs;
- test-framework livepatch admission/readiness metadata added; vpsAdmin's existing test configuration must continue to control its own participation.

The lead subsequently reported explicit user retirement of the exact host upgrade tests `upgrade/impermanence-from-2abbe3cc1c10@v1` and `@v2`; implementer1 owns that OS change. This intentional support-test retirement is separate from duplicate kernel selection removal. Guest `dist-config/nixos-persistence-upgrade` remains retained. No foreign OS edits or retirement investigation belongs to this consumer package.

No existing `osvm` source changes occur in that base range. `tools/ci_capture_results.rb` deliberately fails closed on the native `TestScriptResult.from_h`, `Executor.run_test_attempt`, `mark_test_finished` and `test_state_dir` signatures. Preserve its exact adapter and evaluated input/result retention contracts; test the actual final packaged runner, not only synthetic interface fixtures.

After provider review/publication: use **only `tools/update_vpsadminos_flake.sh <exact-published-flake-url>`**, from a clean tracked tree. It performs/commits the isolated lock update. Verify direct and transitive lock identities and no unrelated input changes. Do not generate gem build IDs or upload gems.

Planned remaining quick acceptance: full new metadata has the exact 14 declared ranks and 111 default-10 parents; all 145 script IDs/tags/resources remain compatible; default/full and selected user-data/WebUI script identities retained. Existing selection/qualification/inventory tests, native capture preload against the packaged runner, CLI `--test-order` options and framework export/JSON metadata must agree. Inspect the runner/check dry build graph before realization and stop on unexpected local kernel/livepatch builds. Apply the repository's source-isolation evaluation/dry-graph checks for changed consumed node-gem inputs. Required VM integration/CI follows completed commits and independent final review under lead coordination, not this checkpoint.

## Provider update result

Lead-owned helper operation **`1a50de62071240008000000000000113`** completed exit 0 after 112 seconds; command session 20884 and all owned work joined. Exact invocation in the clean annotation checkout:

```sh
nix develop --command bash tools/update_vpsadminos_flake.sh github:vpsfreecz/vpsadminos/d1ef52fbace36e9f31b418ed0767f57fed6a5c95
```

All normal helper commit hooks passed. Isolated commit **`72d2eb754abfcde250739dd9fa2a2d03d187edb7`**, subject `flake: vpsadminos e9d55bada -> d1ef52fba`, changes only `flake.lock` (26 additions/9 deletions). Commit subject/body satisfy the 80-column rule; no partial mutation remains, worktree/index are clean, full-range diff check passes.

Semantic lock comparison against annotation head confirms only the provider-owned graph changes:

| Node | Old → final |
| --- | --- |
| `vpsadminos` | `e9d55bada43c888ae91139d549d156a0831817de` → `d1ef52fbace36e9f31b418ed0767f57fed6a5c95`; final narHash `sha256-VckosaaAJNQmTVxXmmyN2255TbUBvymX1RVkYkbtEp0=` |
| provider stable `nixpkgs_2` | `94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd` → `3c1b4aef12b6d7161428c0a4caf721a9ebc69277` |
| provider `nixpkgsUnstable` | `2786a2a72088ecf32aea5b3ec52099e6a7cff78f` → `c555305170f8bdcc9d420912c04cdf3d6d61d08c` |
| provider `nixpkgsContainerStable` | added at `dd3cfcafd3168dacca0c76edcb40f60247041ade` |

Root inputs/follows and `flake.nix` remain unchanged; existing impermanence/netlinkrb/ruby-lxc nodes are untouched. The provider's `original` stays `staging`, with an exact final locked revision. This is the entire adoption delta, including new Nixpkgs/prebuild/package changes, not an isolated scheduler benchmark.

Prepared managed quick batch `/tmp/2026-12-07-test-suite-performance-vpsadmin-postpin.sh` binds this exact clean consumer head. Baseline JSON was explicitly verified complete: 125 parents /145 scripts matching declared inventory, old metadata has no cost field. Comparison asserts the exact fourteen annotations and 111 default-10 parents, with all other metadata equal. Further phases check node source-isolation evaluation/dry graphs, runner dry graph/userspace package, CLI help and unchanged native capture preload against the actual packaged runner, then selector/qualification/inventory using changed-provider Ruby. The graph guard refuses unexpected kernel/livepatch derivations before realization. Batch operation **`1a50de62071240008000000000000116`** registered by lead at 22:22:37, exact clean head `72d2eb754abfcde250739dd9fa2a2d03d187edb7`/provider `d1ef52...`, fresh utility thread `01a2529a-09b1-7081-b57a-0f4b8708cd63`, launch turn `01a2529a-0eb2-7da3-8d5c-923fae8d439d`. **Passed**, exit 0 after 370 seconds; lead confirmed command session 71932 and all owned work joined. No duplicate command/log polling. Implementer3 owns consumer review-packet assembly from these receipts; implementation/fixes remain with implementer0.

## Final quick-check receipt and remaining gate

Inspected after operation 116 terminal receipt, without rerunning its tests:

- Consumer base **`c45b205fc75ce7705d78454f7af90209bb8b7cf3`** → annotation **`e144f2537b67eefd95f6ce36b8e4990c1bf87b59`** → final **`72d2eb754abfcde250739dd9fa2a2d03d187edb7`**. Final tree **`e93203626092ca2b43e5961eec863bcca96d80ab`**; Git status/index clean; full-range whitespace check passed.
- Final literal provider **`d1ef52fbace36e9f31b418ed0767f57fed6a5c95`**, expected final narHash and graph as above. Flake input helper and both source commits used mandatory normal hooks.
- Complete new framework discovery **125 parents /145 scripts**. Exact cost distribution: **11×5, 2×20, 1×50, 111×10**. The batch comparison passed all fourteen expected annotations and unchanged non-cost metadata, selected-script IDs, tags, resource requests, attempts and script parallelism relative to the complete old-provider metadata.
- Node gem/source-isolation **evaluation passed** and dry graph inspected: 34 pending userspace/check derivations, no kernel/livepatch derivation. Its full check **was not realized**; no actual node-service switch, restart classifier realization or new node-gem deployment is claimed.
- Actual packaged test runner **`/nix/store/cdn99ifi5gq6j9agj8wiw9rly67dsqai-test-runner`** was built from the final provider. Its dry graph had exactly three wrapper/package derivations and no kernel/livepatch build. Test help exposes `--test-order`; loading the unchanged `tools/ci_capture_results.rb` preload into this actual package accepted every native result callback signature and exited successfully through ordinary help.
- The capture smoke is an actual packaged interface/load check, **not VM result-event production**. Existing qualification tests independently cover per-attempt atomic input/event retention, fail-closed changed signatures, missing/extra/duplicate execution, retained producer recovery and native failure accounting. No capture adapter changes were needed.
- Existing Ruby checks rerun under **the changed provider's Ruby environment**: selection **49 runs/608 assertions**, qualification **32 runs/190 assertions**, all zero failures/errors/skips; inventory **145 script IDs**, policy digest unchanged **`4707f0e2843ecebb721d4c17079469d0b1bddb292b0397a34a4750e8b46ce45c`**. The new Nixpkgs input justified these reruns; no unmodified repeat after passing.

Complete disposable output prefix: `/tmp/2026-12-07-test-suite-performance-vpsadmin-pinned-`:

| Suffix | Evidence |
| --- | --- |
| `meta.json` | Complete final provider parent/script metadata and schedulingCost values |
| `inventory.json` | Existing declared selector inventory and policy digest |
| `source-isolation.json` | Evaluated source isolation/fixture identities; not realized output |
| `source-isolation-dry.log` | Check dry graph, 34 derivations |
| `runner-dry.log` | Three derivation runner graph |
| `runner-path.txt` | Built actual packaged runner store path |
| `runner-help.txt` | Actual test CLI help including order modes |
| `capture-help.txt` | Unchanged capture preload accepted by packaged runner |
| `capture-path.txt` | Disposable interface-check directory `/tmp/2026-12-07-test-suite-performance-capture.kIdGpO` |

Reproducible command source remains `/tmp/2026-12-07-test-suite-performance-vpsadmin-postpin.sh`, with the complete-parent comparison in `/tmp/2026-12-07-test-suite-performance-vpsadmin-meta-check.py`. Lead's operation 116 terminal receipt is authoritative for suite exit statuses and joined command ownership; all saved artifacts and exact identities above were inspected by implementer0.

Operation 116 completes its stated quick-check scope. **Final review identified the additional explicit prepared-positive-control requirement documented below; default `variantSources={}` evaluation is not that proof.** Independent final review, prepared isolation verification/realization and candidate full VM CI remain pending. Baseline full CI run **47931546693**, attempt 1, exact unchanged master `c45b205...`, and OS provider CI **47932611520** are lead-observed; this package creates no duplicate observer and claims no completion. Candidate full integration must establish actual native results and adoption behavior across the broader provider delta; comparison measures total adoption effect, not scheduler-only speedup. No candidate push, long VM run, merge or deployment has been executed by implementer0.

## Required prepared source-positive isolation follow-up

Reviewer/lead identified an **unrun explicit repository requirement**, not a source defect or optional hardening: `docs/agent-instructions/testing.md#node-package-source-isolation` requires preparing real-source positive variants and evaluating/building that prepared check when consumed node-gem inputs change. The provider changes libosctl/package inputs. Operation 116 evaluated the default empty variant set and cannot establish the positive controls.

Read the full testing procedure, existing `prepare_variants.rb`, `evaluate.nix`, check expression and nodectld package-input contract. Used the documented driver with provider-matched Ruby to prepare a fresh **Git-ignored, untracked** `result/` in this own worktree (absent before preparation), using exact provider source `/nix/store/cv28pm5hg8hkhgmx6cxygsmfpqzrqxz6-source`. No source files or hooks were edited. Driver completed successfully in about five seconds; the complete disposable packet occupies **276 MiB**.

Prepared source receipt:

| Item | Exact identity |
| --- | --- |
| Consumer source | `72d2eb754abfcde250739dd9fa2a2d03d187edb7` |
| Consumer lock SHA256 | `c869d13d58e7919955f885916facd409ac26f541c56e05e38942564090a614be` |
| Provider source | `d1ef52fbace36e9f31b418ed0767f57fed6a5c95`, store source above |
| Packet | `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadmin/result` |
| `variants.json` SHA256 | `0f0c0d380682193116c8a6adf18fa3b93da6e2d9f6f6f7833bc1b915a89cf075` |
| `deltas.json` SHA256 | `747b053409e14714e334951abdd55112c8a256fea92df69c82099a96bc31f61d` |
| `sources.json` SHA256 | `fce3c8b0387679a554ec57c6d9ecb9685d1a2b5bca803b29d2e6bb94541b6918` |

The ten real controls are `libnodectld-code`, `nodectl-code`, `nodectld-code`, each local package's metadata, `admin-ruby-version`, `os-ruby-version`, `libosctl-code` and `provider-package`. Each has the driver's exact single-file delta; `sources.json` retains complete baseline/provider manifests, lock hash and base head. Receipt copy: `/tmp/2026-12-07-test-suite-performance-vpsadmin-isolation-prepared-receipt.json`. Tracked worktree/index remain clean. Keep this prepared packet immutable through evaluation/realization; do not silently regenerate it against another input.

Exact check expression, the same for evaluation/dry run and eventual realization:

```nix
import ./tests/ruby-source-gem-isolation/evaluate.nix {
  variantsFile = ./result/variants.json;
}
```

Prepared **not launched** preparation-only script `/tmp/2026-12-07-test-suite-performance-vpsadmin-isolation-prepare.sh` evaluates `.passthru.evaluation`, checks all ten positive plus four existing comparison identities are present, and saves the dry build graph. Expected several minutes (initial 3–10-minute estimate, no arbitrary timeout); no VM, service activation or check realization. Lead registers this once. Outputs `/tmp/2026-12-07-test-suite-performance-vpsadmin-isolation-prepared-{evaluation.json,dry.log}`. Owner inspects actual dry graph for kernel/livepatch producers or unrelated service builds before any realization.

Prepared **review-gated, not launched** realization script `/tmp/2026-12-07-test-suite-performance-vpsadmin-isolation-realize.sh` runs:

```sh
check_expr='import ./tests/ruby-source-gem-isolation/evaluate.nix { variantsFile = ./result/variants.json; }'
nix build --impure --no-link --print-out-paths --expr "$check_expr"
```

Use the same canonical worktree cwd, head, provider and manifest receipt. This existing userspace check materializes representative changed nodectl/nodectld controls, checks the production dry restart classifier, six complete gemspec manifests, native extensions, CLI help and scoped wrapper behavior. It performs no actual daemon switch. Remaining positive-control identities stay in `evaluation-only.json` as the existing contract specifies. Realization cost depends on the inspected graph/substitution; no source-independent speed claim or new benchmark framework. The full 145-script CI must include `admin/nodectld-minimal-watchdog`; do not launch a separate duplicate watchdog if full CI covers it.

### Prepared evaluation/dry run completed

Lead-owned operation **`1a50de62071240008000000000000131`** completed exit 0 after **482 seconds**, command session **49310** and all owned work joined. Owner inspected the actual saved artifacts, exact clean head/lock and all three unchanged manifest hashes above. Final review is accepted at this head; no Blocking/Important findings, with a nonblocking timing-wording Advisory retained in `review-vpsadmin-result.md` for later work rather than changing frozen measurement inputs.

`...-isolation-prepared-evaluation.json` contains exactly **14 comparisons**: ten real positive controls plus the four existing comparisons, and all six source-manifest owners. This is the required prepared-input evaluation, unlike the default empty-variant evaluation in operation 116.

`...-isolation-prepared-dry.log` reports **41 derivations to build**, **122 paths to substitute**, printed **0.0 KiB download /541.7 MiB unpacked**. Its SHA256 is **`a7c8033232efdeb805e5429f3115e695391579d717b961d8be1556e3644a54f4`**. The root derivation is **`/nix/store/60x9pl3br6xxhwmz8x54him8sh8rzhzy-nodectld-ruby-source-isolation.drv`**.

Inspected all pending derivations: node Ruby packages/bundles, exportfs, bin stubs, generated nodectld YAML/run-script fixture paths, check/source/identity manifests, and userspace transitive dependencies (`rexml`, `remarshal`, Python rendering libraries and Xvfb). **No kernel/livepatch producer or unrelated service build** is present. Generated `sv-nodectld-run` paths are fixture artifacts, not running services or a system toplevel. Relative to the default 34-derivation graph, the prepared check adds seven net derivations for changed nodectl/nodectld controls/manifests. Realization can take several minutes or longer if userspace dependencies build; no arbitrary timeout or guaranteed completion estimate applies.

Owner accepts the **unchanged same-expression realization** now that review and dry-graph inspection are complete. Lead will register `/tmp/2026-12-07-test-suite-performance-vpsadmin-isolation-realize.sh` once with the exact source/provider/manifest receipt. No realization has been launched by implementer0; no further preparation, controls or evaluation is required. All result files and packet inputs stay frozen until terminal proof. Candidate full run **47937241020**, attempt 1 at the exact final head, is separately lead-observed; it will cover watchdog once. No duplicate VM check.

### Prepared check realization passed and inspected

After review, lead registered operation **`1a50de62071240008000000000000138`** for the approved same-expression realization. It **passed exit 0 in 255.3 seconds** (authoritative elapsed 255300 ms), command session **53881** and all owned work joined. Following the resumed task, implementer0 reverified bound session identity, clean exact consumer head/tree, provider lock hash and all three unchanged prepared manifest hashes; no source/packet changes or rerun occurred.

Exact check system **`x86_64-linux`**, derivation **`/nix/store/60x9pl3br6xxhwmz8x54him8sh8rzhzy-nodectld-ruby-source-isolation.drv`**, realized output **`/nix/store/jm6p8vkqq25paadx85pbji4gbscdp3v3-nodectld-ruby-source-isolation`**. `/tmp/2026-12-07-test-suite-performance-vpsadmin-isolation-realized-path.txt` matches the output. A read-only derivation dump retains its exact builder, source/store inputs, output and graph at `/tmp/2026-12-07-test-suite-performance-vpsadmin-isolation-realized-derivation.json` (SHA256 **`009caa41474af338b5eddd3a68fbd34dbfb4fc50685fc7e79c212e49263635f6`**). Prepared source/input manifests and the evaluated/dry graph above retain the complete variant/source graph; artifact hash receipt `/tmp/2026-12-07-test-suite-performance-vpsadmin-isolation-realized-receipt.json` links them.

Inspected realized evidence:

| Output | Observed result / scope |
| --- | --- |
| `evaluation-only.json` | All **14** comparison identities equal the prepared evaluation: ten positive controls and four existing comparisons. Their identities/expected decisions are preserved; not all are materialized. |
| `identities.json`, `restarts.log` | Six **materialized** comparisons equal the prepared identities. Production dry classifier reports restart **none** for `nodectl-code` and the three unrelated changes; restart **nodectld** for `nodectld-code` and `nodectld-settings`. Generated service run paths/triggers are retained. |
| `source-manifests.json`, `sources.log` | All six manifests equal prepared manifests; gemspec/source checks complete: libnodectld **483 subtree entries/244 packaged files**, libosctl **152/59**, nodectl **49/33**, nodectld **11/2**, osctl **146/64**, osctl-exportfs **106/38**. |
| `native.log` | Exact result `native extensions loaded`; actual mysql2/libosctl native loads passed under the packaged Ruby environment. |
| `nodectl-help.log`, `nodectld-help.log`, `exportfs-help.log` | Actual packaged CLIs loaded and printed their expected command/options help. |
| `exportfs-wrapper.log` | Scoped wrapper `/nix/store/4k9vr5nh73dlilj298ahpc12da2njqv3-osctl-exportfs-26.05.0/bin/osctl-exportfs` resolves executable `/nix/store/26a82gslv7iq98r3pi87v4a371bbx2xy-osctl-exportfs-26.05.0/bin/osctl-exportfs`, exact required runtime PATH and Ruby `/nix/store/gwf0a88s0h4jnb91h5mviyb1nxvi1431-ruby-3.4.12/bin/ruby`. |

The runtime PATH receipt retains exact store paths for bash, coreutils, iproute2, nfs-utils, Nix, rpcbind, runit and util-linux. No kernel/livepatch producer, VM, real daemon activation or production switch was part of this userspace check. The production classifier ran against materialized fixture paths; it is not evidence that a deployed service restarted.

**The explicit prepared source-isolation requirement is now satisfied for its documented evaluation/materialization scope.** Full candidate CI must still establish VM/backend behavior and the single `admin/nodectld-minimal-watchdog` result. Candidate/baseline/OS/supporting CI runs remain runtime-owned by the lead; no duplicate watcher or native VM check was started here. No merge or deployment approval is inferred.

## Publication and full-measurement driver recommendation

Read current `c45b205...` workflow/selector semantics without running more tests. Push always uses `auto`; only schedule or manual `mode=full` requests all inventory IDs. Auto first needs a compatible successful ancestor receipt (newest 100 branch/default successes); missing evidence fails selection before native execution and requires explicit manual full bootstrap. With a baseline, the lock delta selects core + mock/wire and changed fixture IDs, **not reliably all 145 scripts**. Ordinary push and exhaustive manual runs have separate concurrency groups with cancellation disabled, so dispatching full does not supersede push.

After completed commits/quick checks/final independent review, lead should publish once and identify the exact feature push CI run by branch+SHA. If it fails missing-baseline selection, dispatch one manual full; there is no native duplication. If it selects only a subset, cancel that redundant feature CI push before native admission where possible, reconcile terminal cancellation/effects, then dispatch one `mode=full, stop_on_failure=false`. Keep independent component workflows intact; full integration runs its own local prerequisites. If the actual push selection already equals all weekly inventory IDs and its useful run is retained, reuse it and omit the extra dispatch. No workflow edits, skip markers or cancellation of default-branch CI are needed.

The lead owns dispatch/cancellation/observation. Verify fresh remote exact candidate SHA before dispatch and bind the actual returned run head, attempt and final coverage receipt. A manual full baseline on current remote master is sufficient without a baseline branch; require the actual run to match the intended source because a branch ref can advance. Full comparison requires 145 selected/completed IDs and valid aggregate qualification, with queue, preparation, native runtime and runner capacity kept distinct.

## History and documentation inventory

- Annotation/maintenance commit completed: `e144f2537b67eefd95f6ce36b8e4990c1bf87b59` (`tests: prioritize measured parent costs`), normal `nix develop --command git commit -F /tmp/2026-12-07-test-suite-performance-vpsadmin-annotations.commit`; exactly sixteen owned paths, 79 insertions. All pre-commit hooks and commit-msg hooks passed; TextWidth reported nonfatal >72-column warnings for two body lines, within the repository-required 80 columns. No bypass or tracked dependency changes. Worktree clean. Isolated helper-generated provider update followed as `72d2eb754abfcde250739dd9fa2a2d03d187edb7`; no superseded pin stream or transitional commits.
- No database/data migrations, API/schema changes, production state or deployment order changes. Recovery is uniform random parent ordering or reverting the consumer pin, subject to normal CI input compatibility.
- Durable topic → reader/home: scheduling-cost authoring → integration-test maintainers → `tests/README.md#scheduling-costs`; procedure entry pointer → repository agents → `AGENTS.md`. Exact calibration, commands and operation/head evidence stay in this session record and linked cost table.
- No user-visible WebUI/API behavior change; fixture/selection/recovery contracts preserved. No KB or application screenshot work is useful for annotation-only changes; whole provider delta remains subject to compatibility verification.

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/

## Integration preparation, 2026-12-09

User integration authorization is retained by the lead; this owner prepares the
consumer only. No default merge, claim, push, CI dispatch or lifecycle action is
part of this package.

Fresh SSH fetch found target master
`d0d4d39c0a9e101a65b004521e778ada964ed53f`, two dependency-only commits after
original base `c45b205fc75ce7705d78454f7af90209bb8b7cf3` (14 files, 80+/80−).
The drift updates packaged DRb 2.2.3→2.3.0, Prism 2.1.0→2.2.0 and REXML
3.4.5→3.4.6 plus two WebUI development packages (PHPUnit and code coverage).
REXML is consumed by node DNS XML parsing; DRb by remote-pry. Prism is transitive
tooling. These are changed inputs, despite no overlap with feature files or the
provider lock. One bounded exact-target GitHub query found no check-runs or
workflow runs, so there is no target CI success to reuse.

Preserved original published branch/head `72d2eb754abfcde250739dd9fa2a2d03d187edb7`
and created branch `2026-12-09-test-suite-performance-admin-integration` in
additional checkout `worktrees/2026-12-07-test-suite-performance/vpsadmin-integration`.
Created a separate clean detached target checkout at the exact fresh target:
`worktrees/2026-12-07-test-suite-performance/vpsadmin-target`.
Both initial checkouts completed before expected missing Overcommit-signature
failures; reconciled actual heads and trusted the unchanged config/plugins
through the normal Nix environment, without repeating creation or bypassing hooks.

Executed owned preparation once with
`bash /tmp/2026-12-09-test-suite-performance-vpsadmin-rebase.sh`; exit 0,
command session 35186 fully joined. Rebase had no conflicts:

| Item | Exact identity |
| --- | --- |
| New base | `d0d4d39c0a9e101a65b004521e778ada964ed53f` |
| Rebased annotation commit | `513a47bcf8e0a24ce7d7379c22237742f9268279` |
| Rebased provider commit/head | `e2695108ef76208eb40a149d742ef1e07a5840f0` |
| Rebased tree | `e905e2da0081d0f1774f0a4babec971dbafbe195` |
| Annotation stable patch ID, old and new | `9ffbea0b79efb711dd90e6998ded8cb83dee49a2` |
| Provider stable patch ID, old and new | `db39a13cbaf7e9b6db8b296f6f53ba34ba8905ec` |

Both `git range-diff` rows are `=`. Old-to-new head changes are exactly the
14 baseline dependency files. Lock bytes/SHA256 and provider `d1ef52...` above are
unchanged. Complete final history remains two coherent commits, one provider
update stream, no obsolete approach, migrations, API/client synchronization or
additional runtime-source changes. Raw proof:
`/tmp/2026-12-09-test-suite-performance-vpsadmin-range-diff.txt` and
`/tmp/2026-12-09-test-suite-performance-vpsadmin-equivalence.json`.

Earlier successful full run `47937241020`, attempt 1, proves the original
`72d2...` feature with 125 parents/145 scripts and all 250 input hashes/native
qualification; the realized prepared isolation proof above remains attributed
to that source. It does not claim CI success or identical dependency inputs at
`e269...`. Lead/architect own case-by-case reuse and review conclusions.

### Frozen focused-check handoff

Prepared, syntax-checked, **not launched by this owner**:

```sh
# cwd: .../worktrees/2026-12-07-test-suite-performance/vpsadmin-integration
bash /tmp/2026-12-09-test-suite-performance-vpsadmin-quick.sh
```

Exact script SHA256:
`9e90a6fe58bf0ce55aae88ed707c6077d567d67c9d94d712ec674f1ff86b2736`;
companion `/tmp/2026-12-09-test-suite-performance-vpsadmin-context.nix` SHA256
`7bf04ce5a85b3c0c72dcb0767ed5a2f255779ccf1ab345bf93afcf9e2a2d0d7f`.
It guards clean exact `e269...`, compares complete metadata/14 costs to the
qualified prior receipt, checks inventory, runner order help/capture preload,
evaluated WebUI `noDev` and unchanged production Composer packages, then inspects
the refreshed userspace API/node package dry graphs before realization.
Actual runtime loads assert DRb 2.3.0, REXML 3.4.6, Prism 2.2.0, remote-pry and
native dependencies; actual nodectl/nodectld help, existing six-example DNS
status spec with explicit loaded-version guards and normal hooks follow.
No selector/qualification reruns, VM, interactive DRb service or new test harness.
Version mismatch is a gap/failure, never replaced with an old dev-bundle pass.

Expected seconds–few minutes plus uncertain userspace/environment dependency
setup; lead registers one native watcher after the current utility slot clears.
Reject kernel/livepatch producers before realizing. Artifact prefix
`/tmp/2026-12-09-test-suite-performance-vpsadmin-`; watcher retains combined
stdout/stderr. Four build out-links protect immediate consumers on the local
store under ignored `work/2026-12-07-test-suite-performance/gcroots/` as
`admin-integration-e269-{nodeRuntime,apiRuntime,nodectl,nodectld}`. Retain through
result inspection; remove only these owned roots after acceptance/quiescence.

Both new checkouts have trusted normal hooks. Ignored `api/.gems` symlinks reuse
the unchanged original API development bundle only for normal hooks, after
verifying unchanged Gemfile/hook config; they are not refreshed package evidence.
Root hooks use `nix develop <original-vpsadmin> --command bash -c 'cd <target>;
...'`, with the exact absolute paths above. Original checkout stays at clean
`72d2...` while the batch uses this environment. After terminal result, detach
the additional integration checkout at `e269...` and normally switch the
registered primary `vpsadmin` checkout to the integration branch, preserving
the old branch/ref. Lead can then capture comparison. Target checkout remains
clean detached `d0d4...` for the lead's fresh-target/FF/hook/SSH-push claim window.

Remaining: actual focused-batch receipt/owner inspection, primary checkout
handoff, lead review/verification reuse and integration. No final-head check
pass, default mutation or new full VM result is inferred here.

### Bounded check-interface correction

Lead-owned parent-fallback command session **15066** ended exit 1 and was joined.
`/tmp/2026-12-09-test-suite-performance-vpsadmin-quick-stdout.log` identifies
only an un-applied package interface in the prepared check: `webui.drvPath`
missing. `packages/webui/default.nix` returns a function of `pkgs`; production
`nixos/modules/vpsadmin/webui.nix:45` applies it as `pkgs.vpsadmin-webui pkgs`.
The source is correct. Fixed only that missing application in a new companion
context, preserving the original failed script/context and log.

The completed metadata evaluation artifact (95,037 bytes) was parsed and
compared without repeating Nix evaluation: exact prior metadata equality,
125 parents/145 scripts, costs 111×10/11×5/2×20/1×50. Metadata SHA256
`3ed3362a5a7125383713e791ed636b7507c0eeff30c79500c2d7470c586ab615`.
No later check stage ran, and no product failure was established.

Prepared **unlaunched** continuation of unfinished stages only, same cwd/frozen
source/provider: `bash /tmp/2026-12-09-test-suite-performance-vpsadmin-continue.sh`.
Script SHA256 `3d310ea51062c511053cf1556e4267d8948bd1d02267bf5b1824fc4e6e598a5f`;
`...-continued-context.nix` SHA256
`fd3b0934bad8a70982f3ad2cc995fb17cd333a1daf610fc7c2ca814793973115`.
`bash -n` passed. It starts at the unfinished WebUI noDev evaluation and keeps
the previously scoped remaining checks/stop conditions. Complete metadata
evaluation/comparison are omitted because their retained proof passed.
No source/dependency edits or primary checkout handoff have occurred.

### Context audit and endpoint preflight

Continuation session **79458** ended exit 1 and was joined before any later
checks: the local path flake lacked `rev`, which the handwritten context had
assumed. This was a second prepared-context error, not a source/test failure.
Stopped serial batch attempts and audited the context against the repository's
actual production interfaces. The corrected context loads immutable
`git+file://.../vpsadmin-integration?rev=e2695108ef76208eb40a149d742ef1e07a5840f0`
and uses the flake's exported `overlays.default`; it does not invent revision
metadata or duplicate the production revision-selection logic. The WebUI
function is applied to `pkgs`, API Ruby is the first production build input's
wrapped Ruby, and node Ruby is the bundlerApp's exported basic environment.
Declared DNS shell and both actual CLI derivations were also forced by preflight.

Actual immutable source receipt: `rev=e2695108...`, NAR hash
`sha256-HNZIQHLO9nQgFYHhbdg0/ICXUlJOxYLd7FLLWroucas=`, source
`/nix/store/95s1xirhb9j3l4xw51rjw76la03cw7da-source`, exact provider `d1ef52...`,
nixpkgs `3c1b4aef12b6d7161428c0a4caf721a9ebc69277`, `x86_64-linux`.

The initial audited evaluation unexpectedly materialized only the production
source-staging derivation
`/nix/store/9x1j7iy94mcg6lbcs2h0392k3jvgr9sl-vpsadmin-source-e2695108ef76208eb40a149d742ef1e07a5840f0.drv`
because production WebUI imports its generated source. This was a source copy
with revision markers, not runtime package realization. An explicit
`allow-import-from-derivation=false` evaluation refused that interface even
after staging. Final endpoint preflight passed with local builds, remote
builders and substitution disabled (`max-jobs=0`, `builders=""`,
`substitute=false`); no further build ran. All inline command sessions
88585/17104/8575 were terminal and joined. Do not describe the initial eval as
strictly build-free.

`/tmp/2026-12-09-test-suite-performance-vpsadmin-preflight.json` contains actual
DRV/output pairs for node/API Ruby, nodectl/nodectld, the runner and DNS shell,
plus real source provenance and evaluated production WebUI noDev proof.
All endpoint assertions passed. Cached metadata proof is retained unchanged;
production Composer package equality and the exactly two changed development
packages were also asserted successfully. Remaining actual runtime loads,
CLI/capture/inventory, DNS spec and hooks are still unrun.

Prepared **unlaunched** remaining-only script, same frozen checkout/provider:

```sh
bash /tmp/2026-12-09-test-suite-performance-vpsadmin-remaining.sh
```

| Artifact | SHA256 |
| --- | --- |
| `...-remaining.sh` | `1392b4542f0d8e215c7b84fc77078b86fb0453c4edc914166cf9d3cf7bb4ea56` |
| `...-audited-context.nix` | `6cb6df3a68741754827e95163cbddd0dec3f722edac1df82161514a023786451` |
| `...-preflight.json` | `76d66e3a6c2c58895f8e8ea7f594f723af28ff4cfb149586c37ec999236267f4` |

`bash -n` passed. No completed metadata/noDev evaluation is repeated. The
remaining batch uses the audited production context and previously scoped
userspace graph guards, version assertions and normal hooks. Original failed
scripts/contexts/logs remain intact. No source change, primary handoff, new
full-suite claim or default mutation occurred.

### Final bridge boundary and consumed-dependency readiness

Native operation **`6cc80b197c664d59b603a1dc1d41e072`** ended exit 127 immediately
and all command work joined: the previously recorded shared runner output
`cdn99...` had been collected. The derivation remained valid; no runtime check
ran. Architect/lead accepted reuse of prior shared-runner CLI/capture/inventory
proof at its original 72d2/input scope: provider/lock bytes, feature patches and
14-cost metadata are unchanged. Restoring an unused runner would add no
changed-input proof. The final bridge therefore omits shared-runner/capture,
inventory, metadata and noDev repetitions.

Bounded path audit found missing node/API wrapped-Ruby outputs and DNS shell
output, existing actual nodectl/nodectld outputs, all required spec/Gemfile/hook
files, original root Overcommit/Bundler executables and valid API bundle links.
All three source checkouts remain clean at their frozen heads. Missing outputs
are explicitly realized/rooted by the next monitored command before use.
Known-quick DNS and root-hook shell endpoint evaluation passed with builds,
builders and substitution disabled; session 74180 terminal/joined, receipt
`/tmp/2026-12-09-test-suite-performance-vpsadmin-shell-preflight.json`.

Prepared **unlaunched** exact command, same integration cwd:

```sh
bash /tmp/2026-12-09-test-suite-performance-vpsadmin-runtime-only.sh
```

Script SHA256 `f1a0e37c5ece836611417b46c81e5b762fda9d69133902ef12de64f6acdbf021`;
`...-runtime-context.nix` SHA256
`8998d8862a67f2c00b3432c19178e1959003e1d594f03ac74ddb597dd083fd76`.
`bash -n` passed. This is the existing bounded bridge: dry-inspect all consumed
userspace package/shell graphs; realize and root the four actual node/API Ruby
and application CLI outputs; assert real executables and registered root paths;
then run version/native/pry/Prism loads, actual application CLI help, the existing
six-example version-bound DNS spec and normal hooks. DNS/hook shell environments
use unique `--profile` roots. Hook setup starts in the original checkout before
entering its shell and CDs to the final checkout for hooks, so cached original
development gems are used only for hooks. No full-application/VM campaign.

Roots remain under `gcroots/admin-integration-e269-*`; enumerate the four output
links and DNS/hook profile generations at inspection. Retain only through this
verification/acceptance while consumers are active. All earlier failed commands,
scripts and logs remain preserved. The next batch is lead-monitored; primary
handoff still waits for actual PASS.

### Packaged-runtime bridge passed; exact DNS binding prepared

Native operation **`6cc80b197c664d59b603a1dc1d41e073`** ended exit 1, command
session **67804** and all owned work joined. Owner inspected completed artifacts:
packaged node DRb **2.3.0**, REXML **3.4.6**, remote-pry **0.1.8** and native loads
passed; packaged API DRb **2.3.0**, Prism **2.2.0**, ActiveSupport **8.1.4.1**
and parser/load passed. Actual nodectl/nodectld help passed. No passing stage is
repeated. Saved `...-node-load.json`, `...-api-load.json`, both CLI help files,
four `...-*-path.txt` and root receipts retain evidence.

Four actual outputs remain protected by this session's roots:

| Root suffix under `gcroots/admin-integration-e269-` | Actual output |
| --- | --- |
| `nodeRuntime` | `/nix/store/zfdqhbw1f4j6cqx7ffbb1mayzjk261qq-wrapped-ruby-nodectld` |
| `apiRuntime` | `/nix/store/y9351rbg6190h5ssqm8rxp74j3gqk7xf-wrapped-ruby-vpsadmin-api-env-e2695108ef76208eb40a149d742ef1e07a5840f0` |
| `nodectl` | `/nix/store/3qqy90aijq4w7fb8lgj5jrvxsvf5hp9s-nodectl-4.2.1` |
| `nodectld` | `/nix/store/jzlv4ayicabki7vi9j4dqqshxda4mz8p-nodectld-4.2.1` |

The DNS environment profile and its `-1-link` protect
`/nix/store/3ihg702i48snlqmr8v5ii4y5dwba4jyc-libnodectld-env`. Keep these roots
through the remaining check/inspection and acceptance; foreign root references
are neither owned nor changed.

The version guard correctly refused the ordinary component development bundle,
which independently resolved REXML **3.4.7** through `~>3.4`. This was a test
environment mismatch; the six DNS examples and normal hooks did not run.
Bound the existing owning spec using standard Bundler facilities: an external
Gemfile evaluates the unchanged original component Gemfile and adds exact
REXML 3.4.6/DRb 2.3.0 constraints. A local-only lock resolution (0.7 seconds,
no downloads) combines the real protected packaged gem directory with existing
local RSpec/database test dependencies. Version/load preflight (0.6 seconds)
passed and proves **both** gems come from the actual packaged
`/nix/store/jwnp340rg06irz9b0ap7m9fyhw6hd4s2-nodectld-4.2.1` bundle;
existing RSpec **3.13.7** is available. No test/source copy, package rebuild,
version loosening or new test framework.

Prepared **unlaunched** remainder, same exact e269 cwd/source/provider:

```sh
bash /tmp/2026-12-09-test-suite-performance-vpsadmin-dns-hooks.sh
```

| Input/artifact | SHA256 |
| --- | --- |
| `...-dns-hooks.sh` | `f5553a7a773ee04f9d775a56cd04bf7912c14376779b77d1b7e818f7f82440b9` |
| `...-dns-pinned.Gemfile` | `1d2c8d73a520a3a99838f30fdec39145d47e94407d581ae94eb2b6050d1ca1f6` |
| Its `.lock` | `369929028379297a40a45ef6efb99b3f974bd750a3fce642c5090c0692f8c7bf` |
| `...-dns-version-preflight.json` | `fdafb7258d7f2f2a84317965067b83dba31775ff54ad9c5ae1cc67023a0d6b51` |

`bash -n` passed. The remainder asserts the exact lock, then in the declared
rooted DNS environment runs the existing six-example RSpec executable with
same-process version/source guards. Normal hooks, final diff/clean follow.
Only the unrun hook environment still has uncertain setup (retained dry graph:
three userspace derivations/17 substitutions); consequently the one remainder
is sent for monitoring rather than claiming sub-minute complete setup.
All local preparation/preflight work joined, sources stayed clean/frozen, and
primary handoff remains gated on actual PASS.

### Existing DNS spec passed at actual packaged versions

Native **078** stopped before examples on an external-lock policy mismatch:
Bundler **4.1.1** writes empty CHECKSUMS entries for Nix-installed gems without
downloaded `.gem` archives, and frozen mode refuses those entries. Its installed
`definition.rb` explicitly states local resolution cannot populate them.
Preserved the failed external lock as `.lock.failed-078`; regenerated only that
temporary lock locally with `BUNDLE_LOCKFILE_CHECKSUMS=false`, then retained
`BUNDLE_FROZEN=true`. Repository locks/dependencies were untouched; exact
version and actual Nix-store source guards remained enforced. No downloads.

The first inline invocation then exposed a partial `/tmp` ActiveRecord
installation (146 entries, `lib/active_record/base.rb` missing) despite its
installed gemspec. Reused the complete same-version **8.1.4.1** test dependency
from the persistent original API development bundle, behind actual packaged
gems in GEM_PATH. An unnecessary eager ActiveRecord probe used the wrong load
order; removed it so the unchanged owning spec helper initializes normally.
Retained failed logs `...-dns-spec-stdout.log` and `...-dns-spec-final.log`.

The six-example owning spec next ran: five passed and one failed before its
assertion because `runtime_helpers.rb` refers to `NodeCtld::Queues::QUEUES` and
the isolated DNS spec does not require that production module. Neighboring
`dns_transfer_log_spec.rb` explicitly requires `nodectld/queues`; full-suite
execution loads it incidentally. Used the normal RSpec
`--require nodectld/queues` prerequisite, without editing/copying tests or
changing assertions. That failed invocation remains at `...-dns-owning-spec.log`.

**Final exact DNS result: PASS, six examples / zero failures**, seed **833**,
**0.09893 seconds** examples and **10.59 seconds** load. Inline command session
**28340** ended exit 0 and joined; prior inline sessions 33100/55280/38276 also
ended and joined. Authoritative full log:
`/tmp/2026-12-09-test-suite-performance-vpsadmin-dns-required-spec.log`.
It records Bundler **4.1.1**, frozen **true**, REXML **3.4.6** and DRb **2.3.0**
loaded from the actual protected packaged bundle `jwnp340...`, plus the intact
same-version ActiveRecord dependency source. MariaDB **11.4.13**,
REPEATABLE-READ, snapshot isolation **0** match the ordinary isolated spec setup.
Final external lock SHA256:
`3110a3c55e249b7fd65e7af82d10d250153f1206c34b6be02013338552f2e81a`.
This verifies the unchanged owning DNS assertions against the actual changed
package versions; it does not claim a new full VM suite.

Only normal hooks remain. Prepared **unlaunched** exact command:
`bash /tmp/2026-12-09-test-suite-performance-vpsadmin-hooks-only.sh`, same
integration cwd. Script SHA256
`507b11545d9b1f4fa5790fb02293a1d2f81289347d9bfd7bc37a4b9440a1e44d`;
`bash -n` passed. It enters the declared original root environment from the
original checkout, runs normal Overcommit against final e269, then diff/clean.
No accepted stage repeats. Its small unrun userspace environment setup remains
monitored. Source checkouts are still clean/frozen; primary handoff follows
actual hooks PASS under the existing package authorization.

### Final integration preparation complete

Lead-authoritative native operation
**`6cc80b197c664d59b603a1dc1d41e079`** passed exit 0; command session **43304**
and all owned work joined. All normal pre-commit hooks passed, as did final
diff/clean. Together with the split receipts above, the required final-head
quick scope is complete: exact metadata/costs/noDev, actual changed packaged
node/API runtime loads/application CLIs, six DNS examples against actual
packaged versions, and normal hooks. Prior shared-runner/capture/inventory and
full-suite evidence remains attributed to its original tested source/inputs.
No new full VM result at e269 is claimed.

Executed the normal primary checkout handoff once, directly under the released
package: `bash /tmp/2026-12-09-test-suite-performance-vpsadmin-primary-handoff.sh`.
Command session **23761**, exit **0**, joined. The declared environment performed
its normal development-gem setup (including installing Bundler 4.1.2); no
tracked files changed. Both ordinary branch switches passed with hooks enabled.
Actual inspected final worktrees:

| Worktree under `worktrees/2026-12-07-test-suite-performance/` | Branch / head / tree | State |
| --- | --- | --- |
| Registered primary `vpsadmin` | `2026-12-09-test-suite-performance-admin-integration`; `e2695108ef76208eb40a149d742ef1e07a5840f0`; `e905e2da0081d0f1774f0a4babec971dbafbe195` | Clean |
| Additional `vpsadmin-integration` | Detached; same e269 head/e905 tree | Clean |
| Prepared target `vpsadmin-target` | Detached `d0d4d39c0a9e101a65b004521e778ada964ed53f`; tree `bf6c6e6967bac845dbd5732f2012bb6eb99d6b49` | Clean |

All three active post-checkout hooks are executable. Original branch
`refs/heads/2026-12-07-test-suite-performance` remains at exact
`72d2eb754abfcde250739dd9fa2a2d03d187edb7`. No ref deletion, reset, default
advance, claim, push, source/pin update or lifecycle action occurred here.
The registered primary now matches the integration branch for lead-owned
comparison capture.

Complete final feature history is exactly annotation/maintenance commit
`513a47bcf8e0a24ce7d7379c22237742f9268279` plus provider commit `e2695108...`.
The two `=` range-diff rows and identical ordered patch IDs above remain
applicable; no patch changed after those receipts. One coherent provider stream,
same tested d1 input/lock bytes, no obsolete approach, data/database migrations,
API/client synchronization or new runtime source changes. The intervening
baseline dependencies remain changed inputs, covered by the focused bridge
rather than a claim of identical full-suite inputs.

Final raw receipts:
`/tmp/2026-12-09-test-suite-performance-vpsadmin-primary-handoff.log` and
`...-final-preparation.json`. Protected merge environment:

```text
/home/aither/workspace/ai/vpsfree.cz/work/2026-12-07-test-suite-performance/gcroots/admin-integration-e269-hookEnv
  -> /nix/store/55djvd66gwz982sm9mqdn2bwgdvhx3b9-vpsadmin-env
```

Lead should initialize this normal environment **outside the repository claim**,
starting in the registered primary checkout so its declared hook uses the
existing root/API development bundles:

```sh
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadmin
nix develop /home/aither/workspace/ai/vpsfree.cz/work/2026-12-07-test-suite-performance/gcroots/admin-integration-e269-hookEnv --command bash <lead-owned-driver>
```

The lead's driver starts after normal environment setup. It owns the claim,
fresh remote/target check, ordinary `git merge --ff-only e2695108...` in the
absolute prepared target, SSH push/remote proof and release. A changed target
returns to the normal proportionality assessment. This receipt authorizes no
merge by implementer0 and does not assert that the prepared target is still
the latest remote after its recorded fetch.

Retain the four runtime roots plus DNS/hook profile generations through the
lead's review/integration consumer; no root/checkout cleanup is performed here.
All implementer-owned commands are terminal/joined. Integration preparation is
complete; lead-owned comparison, affected-review acceptance and short integration
remain. Capacity is available while retaining ownership of concrete consumer
review/integration findings.
