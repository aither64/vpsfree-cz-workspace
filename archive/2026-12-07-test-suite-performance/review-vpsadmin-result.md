# Independent final consumer review

Reviewer0, retained `gpt-6.1-sol` / xhigh / read-only, 2026-12-07. Independent direct review under mandatory-change-review and all four lanes. No nested agents, edits, tests, publication or lifecycle actions. Frozen complete consumer range `c45b205fc75ce7705d78454f7af90209bb8b7cf3` → `72d2eb754abfcde250739dd9fa2a2d03d187edb7`, tree `e93203626092ca2b43e5961eec863bcca96d80ab`; exact provider `e9d55bada43c888ae91139d549d156a0831817de` → `d1ef52fbace36e9f31b418ed0767f57fed6a5c95`, narHash `sha256-VckosaaAJNQmTVxXmmyN2255TbUBvymX1RVkYkbtEp0=`. Findings and conclusions received through report_to_lead, retained here by lead.

## Findings and acceptance

**Blocking: none. Important: none.**

**Advisory — clarify parent timing boundary in author guidance (general/documentation).** In `e144f2537b67eefd95f6ce36b8e4990c1bf87b59`, `tests/README.md:143`, `:157–160` calls bands “whole-parent VM execution” and points to native parent completion. Consumer workflow invokes runner without `--prebuild` (`ci.yml:206`), so parent time also contains admitted Nix evaluation/image build/setup/cleanup. Current coarse ordering/calibration remains consistent. A short prebuild-mode note would prevent comparing cold/no-prebuild timing to isolated guest execution or subtracting nonexistent prebuild. Existing source/runner/cold-build cautions remain. Nonblocking; no new timing framework/benchmark required.

Exact committed range is acceptable to proceed to required post-review verification and authorized full candidate CI. No source correction required. Review is not passing VM adoption, packaging realization, full CI, savings, deployment or integration. Prepared-source verification remains required below.

## Scope, implementation and actual provider

Consumer diff17 files,+105/−9 implements14 measured parent attrs, author guidance and adoption of the shared runner, not a second scheduler or selector redesign. No NFS profile/resource/prebuild policy/timing database. Bounded environment repairs changed no tracked dependencies and bypassed no hooks. Complete pin effects cannot be called scheduler-only performance.

Annotations are eleven rank5, two rank20, one rank50, plus AGENTS/testing docs. Cluster wrappers merge attrs on the returned parent; assertions/scripts/topology/resources/selection/capture/recovery source unchanged. Remaining111 parents default10, including current mock WebUI and thirteen provisional cases. Consumer wrapper delegates to provider, flake uses its test/meta/package interfaces; no duplicate metadata registry.

Reviewer inspected complete provider history/path inventory and actual consumed interfaces, not merely prior OS feature report. Complete old→final provider delta is588 files,+46376/−7291; packet494 was old→feature-base only. Most growth is OS livepatch/kernel/test infrastructure. Material consumed changes include modular flake exports, stable/unstable/container inputs, local Ruby gem/package isolation, libosctl fixes, node runtime dependencies and runner prebuild/resource handling. Existing mkTests/mkTestsMeta, sourcePath/sourceVersionModule, sourceInputs/module/overlay/runner entrypoints remain. No osvm source or native result/callback implementation changes beyond reviewed Executor ordering. Source isolation retains full gem subtrees/shared Ruby/owning metadata; consumer overlay helper compatible. Livepatch admission/readiness remains disabled by ordinary consumer empty testConfig, with no evaluated regression labels/overrides.

Node dependency changes include libosctl fractional CPU-limit handling/ZFS iostat cleanup, compressed send configuration, bridge FDB setup and newer stable VM kernel. Interfaces preserved in source inspection; full native node/storage/data/watchdog coverage still needed. No production rollout or running-node update implied.

Only changed consumer lock nodes: OS, provider stable94c3211b0→3c1b4aef1, unstable2786a2a→c555305, added containerStabledd3cfcafd. Root provider follows/flake and impermanence/netlinkrb/ruby-lxc unchanged; container input does not switch host/test to26.11. Isolated required helper retains exact locked provider. Old provider ignores additive fields; new exports positive cost/default10; new CLI requires new runner. Recovery: revert pin/uniform order.

## Capture, checks and required remaining verification

Unchanged capture/qualification code inspected against both providers: TestScriptResult.from_h, run_test_attempt, mark_test_finished, test_state_dir signatures/bodies compatible. Atomic evaluated-input capture, retry/outcome accounting, actual JSON-byte hashing, lock/producer-attempt identity and same-run artifact reuse remain. Help preload proves load/signatures only; real native events and aggregate qualification require full CI.

116 PASS exit0/370s/command71932 joined at exact72d2. Reviewer inspected script/comparison/dry graphs/package/help/receipt without executing. Evidence asserts125 parents145 scripts, exact14 overrides111 default, identical noncost/scripts/tags/resources and inventory. Built runner `/nix/store/cdn99ifi5gq6j9agj8wiw9rly67dsqai-test-runner` resolves actual paths/help; capture preload accepts signatures. Changed-provider Ruby selection49/608 and qualification32/190 pass. Normal hooks passed after missing API bundle repaired normally; prior failure disclosed, no tracked dependency change. Credible quick scope, not full VM/isolation realization.

**Required post-review check:** `docs/agent-instructions/testing.md:56–99` applies because consumed node/provider gem inputs change.116 default `variantSources={}` eval/dry omits real prepared positive controls. Owner0 must finish existing prepare_variants.rb/evaluate.nix path, retain manifests/exact single-file deltas/prepared graph, then realize that same prepared userspace check after review. It checks actual restart classification, six gem manifests, native extensions, node CLI help and scoped exportfs wrapper. Keep unrun until actual pass. Full145 native CI supplies admin/nodectld-minimal-watchdog once, avoiding redundant focused VM run; verify selected/completed IDs and valid aggregate native receipts. No new subsystem.

## Documentation and complete history

README→docs index→test authoring plus AGENTS anchor makes guidance discoverable. Owning test author home has bands/evidence/default/subset/backfill rules; shared implementation/CLI stays in provider docs/man. Exact calibration/results remain session evidence; no upgrade/recovery/safety guidance moved/lost. Timing-boundary Advisory above is the only prose caveat. No KB/UI/API copy change or claimed rollout.

Actual merge base c45 inspected. Complete two commits e144f2537b67eefd95f6ce36b8e4990c1bf87b59 and72d2eb754abfcde250739dd9fa2a2d03d187edb7, final diff coherent; no obsolete/WIP/fixup/intermediate pin/shim. **No migrations** in consumer and no osup migration lineage change through provider. **One consolidated provider-input stream**, transitive nodes included once, no redundant channel/generated updates. Historical upstream provider pins already published, not branch redundancy. OS review remains attributed to old6b7afb plus lead-accepted literal remediation d1ef52; this report reviews adoption without inventing independent successor OS review.

## Measurement limits and lead decisions

Current consumer keeps prebuild disabled; compare full admitted/preparation interval consistently with unchanged baseline47931546693. Difference includes scheduler and whole package/Nixpkgs adoption, cache and runner variation. Do not claim isolated scheduling causality, pure guest time or guaranteed speedup. Candidate full CI unrun at review. No default merge/deployment approval; session stays open.

Lead accepts no-Blocking/Important result and authorizes prepared-source realization plus full candidate CI as separately observed checks. Timing-boundary Advisory is recorded as a nonblocking follow-up: preserve reviewed72d2 and prepared source receipt identity during measurement; this report explicitly states the correct boundary, and final performance report will do likewise. Do not add a new benchmark or rewrite committed/prepared inputs solely for that wording refinement. Required prepared-source verification and full/native qualification remain open until actual results.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
