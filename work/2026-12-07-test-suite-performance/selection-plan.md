# Conservative changed-parts CI selection

Planning evidence by implementer3, 2026-12-07. No code, evaluation, builds,
tests, workflow dispatches or commits were performed. Architect0 owns the final
design; implementer2 owns scheduling and shared metadata recommendations.

## Recommendation

Use one small OS-local path-to-test policy and the native runner's discovered
test/script inventory. Select once before the existing prebuild phase. Keep
the resource limits, OOM-safe prebuild batches and normal executor intact.
Run affected tests for ordinary pushes/merges and PRs; run the complete ordinary
`ci` inventory nightly on the default branch and on manual full requests.
Broad/unknown changes still run full automatically. There is no release gate
and no requirement to run full on every merge.

Start with a short explicit allowlist of isolated components and test sources.
Core OS changes will often still run full. That is a useful first step without
pretending file names establish complete runtime dependencies. Expand the map
only when actual consumers are reviewed. Keep dependency selection independent
of execution priority; this proposal requires no long-test group or tier.

## Exact source

Remote heads read using SSH `git ls-remote --symref origin HEAD` and explicit
branch refs; source read from those exact objects in the canonical bare clones:

| Repository | Default/ref | Remote head inspected |
| --- | --- | --- |
| vpsfreecz/vpsadmin | master | `c45b205fc75ce7705d78454f7af90209bb8b7cf3` |
| vpsfreecz/vpsadminos | staging (default) | `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` |

OS master was `4658d40f8ca459194b578aa30b0f9bb344cd7ee2`; it is not the
default-branch source used for this recommendation. Both root AGENTS files and
the relevant workspace procedures were read. No peer worktree was modified.

## What vpsAdmin already does

At the master head above, the authoritative implementation is
`tools/select_ci_tests.rb`, `tests/ci-selection.yml`, `tools/ci_inventory.rb`,
`tests/ci-inventory.json`, `tests/ci-tags.nix`, `tools/ci_qualification.rb`,
`.github/workflows/ci.yml` and the contract in `tests/README.md`.

- A central path policy unions every matching rule. Rules select exact cases,
  operation families, layers and core membership. Test-owned scenario edits
  select their exact discovered cases; private/shared helpers have explicit
  consumer maps. Inventory-derived exact tags avoid ambiguous historical tags.
- Selection emits base/head, policy identity, changed paths, matching rules,
  exact required IDs, deferred IDs and required local checks. Docs-only/no-native
  work can produce an explicit skip, with local obligations still honored.
- Unknown paths and invalid/empty declared selections **fail qualification**;
  vpsAdmin does not automatically fall back to full. Missing compatible baseline
  requires explicit manual full bootstrap.
- Push CI uses the newest compatible successful qualifying ancestor from branch
  and default-branch runs, with receipt/artifact verification, not just the
  previous commit or push event. The workflow diffs both endpoint trees with
  `--no-renames`, retaining deleted and newly named paths. Weekly/manual full
  reconciles the complete backend/mock/wire inventory. The current workflow has
  push, manual and weekly triggers; it does not define a PR trigger.

Reuse central rules, unions, real consumer reasoning, exact identities and
visible selection. For OS, choose full on uncertainty and nightly completeness.
Do not copy vpsAdmin's layers, core/weekly membership scheme or qualification
receipt/retry subsystem into this small change.

## First policy and real dependency examples

All rows union; a full decision dominates. `ci` remains the scope boundary:
full means every currently discovered `ci` script, not opt-in proxy-exec,
kernel-specific qualification, unstable CI or the separate full ZTS campaign.
Existing manual selectors for those purposes stay explicit.

| Changed paths | First-pass native obligation |
| --- | --- |
| A registered leaf `tests/suite/<test>.nix` | All `ci` scripts/instances owned by that source, not a guessed basename; changes to a multi-script parent select every child |
| `tests/suite/osctl/nfs-cancellation-common.nix`, `tests/suite/osctl/nfs-cancellation/**` | `osctl/nfs-cancellation` plus any other discovered consumer; if consumer ownership cannot be established, full |
| `ctstartmenu/**`, `os/packages/ctstartmenu/**` | `ctstartmenu/setup` |
| `osctl-exporter/**`, `os/packages/osctl-exporter/**` | `prometheus/exporters` |
| `osctl-exportfs/**`, `os/packages/osctl-exportfs/**` | `osctl-exportfs/mount`, `osctl/nfs-cancellation`, conservatively `prometheus/exporters` (its package bundle consumes exportfs) |
| `tests/fixtures/nixos*-persistence*.nix`; `tests/nixos-container-persistence*` | All `dist-config/nixos-persistence-upgrade` scripts; retain existing standalone module/persistence checks |
| `os/lib/nixos-container/**` | Full initially, explicitly including persistence and resolver tests plus standalone checks; narrow to a reviewed consumer set only after accounting for the exported guest module and its generated configurations |
| Explicit docs-only files under `docs/**` and root documentation | Explicit `none` only when every path is proven documentation; no blanket `*.md` ignore for files used by generators or fixtures |
| `osctld/**`, `osctl/**`, `libosctl/**`, `osup/**` and their package directories | Full initially |
| Other `os/**`, kernel catalog/selectors/patches, ZFS/LXC packages, channel files, `flake.nix`, `flake.lock`, `nix/flake/**`, shared Ruby/dependency metadata | Full |
| `osvm/**`, `test-runner/**`, `test-runner.sh`, shared `tests/make-test.nix`, `tests/all-tests.nix`, `tests/test-configs/**`, `tests/configs/**`, `tests/machines/**`, shared `tests/lib/**`, selector/workflow/action changes | Full |
| Any unmatched path, invalid rule, nonexistent target, missing inventory/diff/base or lookup failure | Full, with an explicit reason; inability to execute full remains a failed check |

The broad `os/**` rule excludes only the specifically reviewed narrow package
islands above; otherwise it would swallow them. A narrow rule must
never override an independently matching shared-input obligation. Image-script
changes retain their existing separate workflow; if encountered by this native
selector before an explicit consumer rule exists, use full rather than silently
classifying them as harmless.

These are source dependency examples, not just directory similarities:

- `tests/suite/osctl/nfs-cancellation.nix` imports the stable kernel catalog and
  the common script, enables the NFS server and `osctl.exportfs`, and uses the
  shared tank machine. Thus kernel/NFS/exportfs/host teardown changes can affect
  it even when its own test file is untouched. Its C helpers are compiled from
  `tests/suite/osctl/nfs-cancellation/` by the common fixture.
- `tests/suite/dist-config/nixos-persistence-upgrade.nix` imports
  `tests/fixtures/nixos-persistence-guests.nix` and generates `testScripts` from
  the guest variants. Its host calls `osctl ct exec`; mount, ID mapping, daemon
  lifecycle and shared VM changes can affect real upgrade/rollback behavior.
  Selection preserves all supported variants when relevant; it does not retire
  the old guest-module transition or substitute the separate host-daemon case.
- `tests/make-test.nix` composes shared VM modules, overlays, QEMU, guest kernel,
  initrd and toplevel. `libosctl` occurs in the packaged dependencies of osctld,
  osctl, exporter, exportfs, image/repo tools and osvm. Such changes have real
  cross-family consumers; a direct-path-only selector would miss them.

The NFS/persistence owners retain their assertion/profile proposals. This
selector neither removes stress cycles nor introduces a new NFS tag. Nightly
and manual full use the full supported profile (including all persistence
variants and the retained NFS stress count); affected-run NFS profile choice is
an independent design decision owned by architect0/implementer0.

## Diff bases without a new receipt framework

Prefer the smaller conservative rule **use event.before only when it is already
green; otherwise run full**, rather than searching many runs for an older
qualifying ancestor. This can run more full jobs during rapid pushes, but needs
only a bounded read of exact-SHA CI status and cannot forget a failed predecessor.
No mapping correctness is inferred from a green unit/lint or focused manual job.

| Event | Exact comparison and fallback |
| --- | --- |
| Ordinary push, including a fast-forward merge | Head is the checked-out event `after`/`github.sha`; base is event `before`. Require nonzero distinct SHAs, both available, before ancestor of head, no forced update, and a successful eligible ordinary CI at exactly before. Diff `git diff --no-renames --name-only -z "$before" "$head"`. This covers the complete multi-commit push, including merged commits, not just `HEAD^` |
| Failed/cancelled/in-flight predecessor; new branch; force push; shallow/missing base; API uncertainty | Full at head. Do not select only the newest commit, guess the default branch or treat missing paths as empty |
| PR with normal merge checkout | Pin event base tip B and PR head H; test the actual synthetic merge M at `github.sha`, verify its parents correspond to B/H, and diff B..M with the same no-renames/NUL mode. This is the complete PR effect on the tested base, including merge resolution. Require B to have eligible green CI; otherwise full |
| PR explicitly checking out H instead of M | Compute merge-base(B,H) and diff that ancestor..H for the cumulative PR delta; record that it tests branch head, not merged behavior. Prefer M above; missing/ambiguous merge-base means full |
| Nightly schedule | No diff: full ordinary ci on current default branch staging; ensure workflow/schedule is present there |
| Manual full | No diff: full ordinary ci at the selected ref, full supported profiles |
| Manual focused diagnostic | Existing explicit pattern/tag/suite; clearly report focused scope; never eligible as the next push's green base |

An eligible base is a successful completed run of this CI workflow's ordinary
push path, or its explicitly full nightly/manual path, for that exact SHA and
compatible selector semantics. A focused dispatch, unstable/ZTS/proxy run or
unrecognized older selective workflow is not eligible. During introduction or
policy-semantic changes, missing compatibility evidence simply runs full.
Failed/cancelled/incomplete/currently running work cannot establish a base.
This has no artifact-reuse or resumable receipt contract; a small selection
summary identifies the run mode and policy version for the exact-SHA check.

Use `--no-renames` so a move contributes old and new names, and deletions remain
visible. Added registered tests select themselves automatically. A deleted or
renamed source/registration that no longer resolves in the current inventory
uses full; source/removal mistakes must fail normal inventory checks rather
than become an empty green selection. Mixed docs/runtime changes keep runtime
obligations. Unsupported/special filenames that the path parser cannot safely
represent also use full.

## Native interface, CI behavior and meaningful future checks

At this OS head, `TestScriptList` provides exact native script IDs; singleton
default scripts use the test path, multi-script cases use `test#script`, and
templates have `@instance`. `test-runner/nix/lib.nix` exposes template metadata
and per-script tags/labels. There is no need to duplicate a committed inventory.
Resolve the policy against current native metadata. Helpers without registered
identities require explicit consumer rules or full.

The CLI currently consumes only `args[0]` as a positional glob; `--filter`
supports tags/labels, not a path predicate. Do not pass several patterns and
assume all execute, or launch a separate runner for each test. The smallest
generic runner extension is an exact script list option such as
`--tests-from FILE`, validated and deduplicated once in `select_test_scripts`.
It feeds the same one-run prebuild/executor flow. Tags remain useful for scope,
but generating a second set of exact-case tags solely for transport adds work.
Coordinate that small CLI edit with the scheduler owner before implementation.

Emit a compact JSON/log/job summary: event, tested head/base, full/selected/none,
reason and matched rules, changed paths, selected script IDs/count, inventory
count and full/profile scope. Pass only validated exact IDs to the runner;
selection completes before `Prebuild.new` (already downstream of selection in
`test-runner/lib/test-runner/cli/command.rb`). Keep selected and completed IDs
visible and fail an unexpected zero/nonexistent selection. If selection itself
breaks, the workflow must deliberately invoke full, not continue with empty data.

Remove workflow-wide changed-path filters in favor of running the selector on
every relevant push/PR; the current list even omits `flake.lock`. Docs-only
`none` must execute the stable required check and explain success, without
starting/prebuilding VMs. Keep configured required contexts observable; a whole
workflow skipped by path filtering can leave them pending. Keep existing
build/cache and standalone checks for runtime changes; native-test selection
alone must not silently narrow their coverage. A failed selector fallback or
failed prerequisite cannot produce a green summary.

Future verification, not executed in this planning package:

1. Pure selector fixtures for the concrete rows above, unions, mixed docs/code,
   unknown paths, empty inventory, invalid target, added tests, removed sources,
   renames and template/multi-script source ownership.
2. Event fixtures for multi-commit push, fast-forward merge, forced/new branch,
   failed/in-flight predecessor, missing history/API, PR merge checkout and
   manual/nightly modes. Demonstrate that failed prior changes cannot disappear.
3. Native `ls`/metadata comparison against every selected ID; tests-from parser
   tests for exact identity, duplicates and invalid/empty input; verify the
   selected set reaches one unchanged prebuild/executor call.
4. Workflow/shell checks for full fallback, no-tests required-check success,
   failure propagation and default-branch nightly full scope. After committed
   implementation and independent review, a focused native selection and a full
   nightly-equivalent run establish behavior and timing; no speedup is claimed
   before measuring queue/build/prebuild/execution separately.

Future file boundary: OS selector owner takes new policy/selector/unit fixtures,
`.github/workflows/ci.yml` and its maintained testing explanation in
`docs/os/testing.md`; shared CLI exact-list changes require a sequenced window
with implementer2. No executor, resource-pool or prebuild batching changes are
needed for selection. No vpsAdmin source edit is required by this proposal.

Nightly full is the safety net for omitted consumer mappings and interacting
changes, not proof that ordinary selection was exhaustive. Keep its failure
visible and repair the mapping when it finds a miss. No exact speedup or complete
dependency-coverage claim is supported by this read-only investigation.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
