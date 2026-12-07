# Independent final OS review

Report received from reviewer0, saved `gpt-6.1-sol` / xhigh / read-only, on 2026-12-07. Frozen range `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` → `6b7afb60b90af6857daffbeb8822d2a9d5e7959e`, tree `7bc50c940a3db9c7b5dac1fa1624a10e6401eca8`. All four mandatory-review lanes. Reviewer performed direct read-only review without nested agents or checks. The findings and conclusions below preserve the report; lead will record successor remediation separately.

## Findings

**Blocking — stale exact-target exclusion breaks livepatch ordinary CI after kernel deduplication (risk/compatibility, general).** Introduced by `70822d3e3bf0bbcdaa61b4c4a6f4cc2f5c613f41`, `tests/suite/kernel/misc.nix:14`. Retagging removes `kernel/misc#misc-attrs` from ordinary inventory built by `.github/workflows/livepatch.yml:647–649`, but `tests/test-configs/livepatch-regression-target-compatibility.json:8` still lists it for `configured-6-12-48-4f21727cba98`. `tools/livepatch/apply-ordinary-target-compatibility.sh:161–167` requires every mapped exclusion to occur exactly once and initially eligible. Supported 6.12.48 qualification therefore fails before admission with “mapped inventory path is missing, duplicated, or not initially eligible”. The synthetic fixture still supplies the removed row, masking this boundary. Remove only the obsolete split-wrapper mapping; retain `kernel/vpsadminos#misc-attrs` and both ZFS exclusions. Update `tools/livepatch/tests/ci-tool-closure.sh:275–352` and `:442–451`, including missing/ineligible mutations, and `docs/os/livepatches/6.12.48.md:116–124`. Keep strict missing-row refusal. Verify the small transformer/fixture path against post-retag inventory; no new mechanism or full VM campaign is needed.

**Important — none.**

**Advisory — direct kernel diagnostic example does not run (general/documentation).** In `078164c443cb7014b76c84b6ac663f86c2a7aef0`, `docs/os/testing.md:587` recommends `./test-runner.sh test kernel/misc`. This is a five-script parent; `TestScriptList#matching` takes its exact-path branch and `#by_path` raises “choose one” (`test_script_list.rb:27–35`, `:41–54`). Use `./test-runner.sh test 'kernel/misc#*'` or a specific script. The workflow diagnostic `kernel/vpsadminos#misc-attrs` is valid. Correct executable session examples if reused.

Frozen head is not ready for long integration tests until the Blocking finding is fixed and focused proof accepted. Lead returned both findings to implementer1. Reviewer found no further related mandatory-path issue in the bounded audit of retagged selectors, registry, closure fixtures, inventory construction and retirement triggers. A literal mapping/fixture/docs correction can be checked directly by lead under narrow-remediation policy; this review does not certify an unseen successor.

## Scope and proportionality

Reviewer compared the investigation, later explicit implementation/measurement scope, exact user-directed host-test retirement, current plan/design and 119-file +408/−410 diff. Wide count is predominantly measured parent attrs plus deletion of one exclusive 349-line transition; scheduling is a small queue extension. Necessary hook/native prerequisites and coherent committed packages are in scope. No affected selector, NFS profile, timing database, seeded scheduler, prebuild/resource redesign, production deployment or merge. Further optional hardening remains follow-up.

## General and architecture

All three commits, final source, CLI/options, ordinary/template metadata, representative leaf/helper attrs, scheduler specs and retained admission/retry/result implementation were inspected. Nix validates positive parent integers and exports JSON/testsMeta; Ruby rejects invalid explicit values and defaults legacy metadata to10. Groups descend and shuffle once; script shuffle and single-parent grouping remain. Focused subsets retain parent rank. First-fit/backfill, condition variables, oversized-alone admission, refresh/release, retry state/logs, preparation roots/batches and native callbacks are untouched. Owning inline attrs and optional helper forwarding are conventional; no duplicate scheduler or runtime registry.

## Coverage and evidence

Annotation commit changes costs/helper forwarding and exactly four CI tags, not assertions/resources. Umbrella and wrappers import identical misc/tmpfs/uptime bodies; two-VM umbrella retains eight scripts. Unique affinity/syslogns/release tests remain. NFS retains four protocols ×25 cycles; guest persistence retains twelve scripts/data assertions. Two host upgrade parents are retired separately by explicit user support-boundary direction, removing only registration/definition, exact triggers and obsolete case-specific docs. This removed transition coverage must be distinguished from duplicate work. No product writer/import/refusal/race/GC/recovery code removed.

Reviewer inspected final metadata checker/summary, scheduler logs/evidence and committed diffs rather than rerunning. Credible quick evidence: 110 RSpec examples, lint/hooks, and final metadata at frozen head showing 176→174 all parents,114→108 CI parents,321→311 scripts,92 nondefault costs, identical retained noncost/script/resource metadata, four retags and two approved removals. Failed intermediate placement check is disclosed and errors absent from commits. Ordinary metadata config does not establish exact-target livepatch compatibility; finding1 is that uncovered boundary.

## Risk and actual consumer

Inspected vpsAdmin `c45b205fc75ce7705d78454f7af90209bb8b7cf3`, actual OS pin `e9d55bada43c888ae91139d549d156a0831817de`, flake test/meta/package exports, parent-preserving wrapper, native capture adapter and prepared consumer work. Provider owns shared behavior. Old parsing ignores additive field; new runner defaults absent metadata10; old provider drops annotations until adoption. New CLI needs new runner. Existing callback/input/result semantics unchanged in OS range. Provider publication before consumer adoption appropriate; no node rollout/state conversion. Broader e9d55→current delta (494 files before feature) and final packaged consumer behavior need separate consumer review; this review does not certify it or uncommitted consumer branch.

## Documentation placement and preservation

README Testing/MkDocs navigation reaches owning guide; AGENTS links maintenance anchor. Semantics/bands belong in durable maintainer reference, CLI in man, exact calibration/results in session records. Ordinal/random/subset/backfill descriptions accurate except Advisory example. General upgrade lifecycle anchor retains support/rollback/restoration retirement conditions and writer/import/refusal/race/GC obligations; exact transition claims removed at user's direction. No rollback instruction, safeguard or shared recovery contract moved/lost. Exact-target docs require finding1 reconciliation. No KB/UI, rollout checklist or unmeasured savings in product reference.

## Complete history

Complete merge-base series `078164c443cb7014b76c84b6ac663f86c2a7aef0`, `70822d3e3bf0bbcdaa61b4c4a6f4cc2f5c613f41`, `6b7afb60b90af6857daffbeb8822d2a9d5e7959e` and final diff inspected. Three logical deliveries: scheduler, annotations/dedup, explicit retirement. No obsolete jitter/lottery, WIP/fixup chain, abandoned shim or superseded source. **No migrations**, no transitional lineage/provenance required. **No repeated dependency/channel/input/generated streams or pin updates.** Fold corrections into owning commits rather than avoidable follow-up history.

## Remaining verification

No long VM/full CI/performance run yet, correctly sequenced after review. Full tool-closure package test not built before review; inspection is not execution proof. After correction, complete authorized CI and preserve inventory/results/recovery evidence. Do not infer savings from removed counts or attribute retired coverage solely to scheduling. Consumer adoption and separate final review remain. Review supplies no merge/deployment approval.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/

## Lead remediation acceptance

Accepted 2026-12-07 after targeted inspection of all four successor files and `git range-diff`. New final head `d1ef52fbace36e9f31b418ed0767f57fed6a5c95`, tree `6b5d9d97262c4dc3ffd2d6b23d0cf774553b14ff`, same base `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`. Scheduler `078164c443cb7014b76c84b6ac663f86c2a7aef0` unchanged; cost/dedup owner is now `b6e54a564aab2817d5d796e6947dd6cd56764cce`; retirement replay is patch-equivalent. No new logical/WIP commits or migrations/pin streams.

Blocking fix removes only the obsolete split mapping, preserves canonical umbrella and both ZFS exclusions, and updates exact fixture/target docs. Existing compatibility segment passes through strict refusal cases and 287-entry selector round-trip; cached actual CI inventory has each retained mapped row once and no unselected split row. Advisory example now quotes `kernel/misc#*`; real matcher selects its five scripts and the canonical single CI umbrella script. Final syntax/diff/hooks pass. Evidence and exact commands: [implementation-os-tests.md](implementation-os-tests.md), remediation section. Scheduler/test definitions/resources are byte-identical to the fully metadata-checked previous head; passing prior evidence remains attributed to its original revision and is reused only for that unchanged scope.

Both findings resolved through the literal requested narrow correction. No new design or expanded contract; mandatory-review narrow-remediation rule permits lead acceptance without another full review. Independent report remains attributed to its frozen old range. Successor is accepted for authorized publication and long CI, without merge/deployment approval or a claimed CI result.
