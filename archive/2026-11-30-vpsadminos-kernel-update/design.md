# Stable kernel 6.12.120 and livepatch selection

## Release boundary and ownership

Package D is settled and sufficient for package I. The request replaces the
stable selection with 6.12.120 while preserving the packaged downstream stack.
There are no open design decisions blocking implementation. Actual replay
conflicts, source acquisition and product failures remain execution gates, not
permission to drop behavior. Lead accepts package release and owns registration,
scope, review invocation and approval-bound integration.

| Package | Owner | Deliverable and files | Dependencies and acceptance |
| --- | --- | --- | --- |
| D: design | architect0 | This file only | Current lineage, invariants, complete implementation/check brief; ready for acceptance |
| I: kernel update | implementer0 | Owned Linux topic worktree and complete replay; vpsAdminOS `os/packages/linux/catalog/6.12.120.nix`, `os/packages/linux/available-kernels.nix` and narrow recovery correction in `docs/os/kernel-updates.md`; [kernel-update.md](kernel-update.md) | Lead release, initial tracking commit (76c87c112, reported complete), owned worktree/hook setup; all gates below |
| Q: livepatch selection | implementer1 | Separate vpsAdminOS checkout; existing discovery/workflow, focused tests and process documentation listed below | Independent brief below; lead confirms capacity/registration and release; no dependency on I's active product results |
| M: unload convergence race | implementer0 | Isolated vpsAdminOS manager/test change; [livepatch-unload.md](livepatch-unload.md) | Accepted original CI diagnosis, sufficient brief below, lead release; independent of pending Q CI |

Implementer0 owns source edits, Git index/commit/rebase windows, quick checks,
product-check preparation, correspondence and package receipt, including fixes.
Architect0 is the routine technical-clarification peer. Consequential behavior
changes, ownership conflicts or added repository scope go through the lead.
Package I uses one implementer; the independent package Q below has its own
owner. Architect0 does not edit implementation receipts. Lead keeps
plan/state/portal tracking current.

The lead additionally approved correcting the guide's ineffective Git 2.54
promisor-flag advice using the demonstrated scratch-repository recovery below.
Implementer0 owns this third OS file in a separate focused documentation commit.
Preserve state reconciliation, read-only alternates, native import and equivalence
requirements; add no tooling, run-specific SHAs or broader rewrite. Catalog/hash
work is independent, and the Linux source head is unchanged by this correction.

Read and follow the repository `skills/update-kernel/SKILL.md`, full
`docs/os/kernel-updates.md`, `docs/os/patch-series-policy.md` and applicable
AGENTS/hook instructions. Workspace team ownership and independent review apply
where the patch policy's single-root wording differs. Use native Git/Nix/test
commands and the one Markdown receipt; no new tracking framework.

## Verified source and target

Inspection is against vpsAdminOS staging
`1eea04b4c674aa10e76b0dbe32cf086a6f10c283`, now available in the session-owned
`worktrees/2026-11-30-vpsadminos-kernel-update/vpsadminos` checkout.

| Identity | Exact value |
| --- | --- |
| Previous stable selector | `6.12.119` |
| Unstable selector, unchanged | `6.18.49` |
| Packaged Linux `old_head` | `36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5` |
| Upstream `v6.12.119` tag object | `7ad34e69ae40f42ec83db9c90c9d7622a8ecd0e4` |
| Upstream `old_base` (peeled tag) | `e2e4b92c2b2a3ae78423cb343951cb5d2241b405` |
| Upstream `v6.12.120` tag object | `365082d7753d7bc2c5abe62252acfc50e1aaf8d7` |
| Upstream `new_base` (peeled tag) | `fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7` |

Read-only remote discovery used `git@github.com:gregkh/linux.git` for upstream
release tags and `git@github.com:vpsfreecz/linux.git` for downstream refs.
The exact v6.12.120 tag was deliberately fetched into `repos/linux.git` with
`--no-tags --filter=blob:none`. Both source/tag identities match remote discovery.
The old base is an ancestor of the packaged head; the complete range has 50
commits and no merges. The packaged Makefile is 6.12.119. The old upstream base
is also an ancestor of the target base. No tracked root Linux AGENTS.md was
found at the packaged head; inspect any local instructions in the owned Linux
checkout before edits.

Fresh discovery found `refs/heads/vpsadminos-6.12.119` at the packaged SHA and no
`vpsadminos-6.12.120` version branch. Therefore a fresh downstream replay is
necessary; copying the old revision into a differently named catalog entry is
incorrect. Local 6.12.118 branches and the floating 6.12 series alias are not
the predecessor. Recheck remote version-ref absence immediately before final
publication; preserve an unexpectedly existing ref and report its meaning.

## Package layers to preserve

The complete predecessor catalog entry is:

```nix
{ lib }:
{
  dateAdded = "2026-11-24";
  rev = "36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5";
  sha256 = "sha256-waoWJ4veFoZdrAD96XqP8Ff15Vgv+JOJAxkUm2lDSZc=";
  zfs = {
    rev = "481845fca6ae3f61ca2262c1a5693a58ae364650";
    sha256 = "sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=";
    patches = [ ../../zfs/zfs235-free-account.patch ];
  };
}
```

- `packages.nix` passes the Linux revision's GitHub archive URL and hash to
  `default.nix`, which uses `fetchurl`: the hash is of archive bytes, not a NAR.
- The predecessor has no explicit `features`, `structuredExtraConfig` or
  `postConfigPatches`. Preserve the effective defaults and shared config.
  `default.nix` applies `pkgs.kernelPatches.bridge_stp_helper`; the private
  kernel-specific patch directory is absent at this OS revision. There is no
  6.12.119-to-6.12.120 threshold in the inspected common config/package code.
- Preserve the current legacy feature handling in `packages.nix`, including
  the pre-6.18.49 built-in package path. Do not change configuration or
  reinterpret an option name as proof that ZFS is linked into vmlinux. Verify
  actual package outputs; `zfs/boot-modes` checks the retained in-tree module
  behavior and the external-module path.
- ZFS userspace uses the catalog source and no `extraPatches`; the built-in
  preparation and external kernel-module paths receive `zfs.patches`. Preserve
  this existing distinction. Carry `zfs235-free-account.patch` unchanged to
  both kernel-facing paths. Do not add it to userspace as an incidental fix.
- Keep the Linux common config, ZFS source/hash, package patches, flake inputs,
  livepatch metadata and old catalog entries unchanged unless a demonstrated
  target compatibility problem requires a lead-approved expansion.

## Implementation sequence and invariants

1. Resolve owned-worktree hook/setup recovery, without bypassing hooks. Keep
   `GIT_NO_LAZY_FETCH=1` in every Linux inspection/replay/continuation shell.
   Deliberately acquire missing objects. Verify both upstream Makefile versions
   and all three commit identities. The target Makefile blob is
   `263c09db233dfd2b32a37ce847379cb015ca4cdc`; a filtered fetch omits its content.
2. Save the full generated `old_base..old_head` inventory in `kernel-update.md`
   before replay, preserving all 50 logical commits, including every
   generic fix without the product prefix. Create an exact dated local
   backup ref. Use only the isolated session-owned Linux topic worktree.
3. Replay the verified linear range with the documented command:
   `git -c rerere.enabled=false rebase --no-update-refs --reapply-cherry-picks --empty=stop --onto "$new_base" "$old_base"`.
   This is preparation history, not a Linux default/series merge.
4. Inspect every old and new patch, even clean applications. For each conflict,
   preserve upstream fixes and downstream semantics; record callers, locking
   and lifetime rationale. Account for every old commit as unchanged, adapted
   or upstreamed. An omission needs an exact upstream equivalent, ancestry and
   source/effect proof. Fold caused repairs into their logical owner and advance
   its version/history only when substantively changed. Keep pristine generic
   backports' truthful identity and provenance.
5. Capture final ranges, complete correspondence, range-diff, conflict/source
   decisions, diff checks and retained history. No fixup/WIP residue or silent
   behavior removal. Significant conflicts or new prerequisites go to architect0
   for clarification and lead for consequential scope decisions.
6. Publish the candidate on an owned dated Linux preparation branch using the
   authorized feature workflow. This makes the immutable source archive
   available before final product validation. Do not yet promote the version
   branch. Prefetch `https://github.com/vpsfreecz/linux/archive/<new_head>.tar.gz`
   with `nix store prefetch-file --json`, without `--unpack`.
7. Add the regular `{ lib }:` catalog file `6.12.120.nix` with that full SHA,
   archive-byte hash and predecessor ZFS block. Set `dateAdded` to the UTC date
   of actual catalog introduction (2026-11-30 if completed today). Check history
   first if the version was previously retired. Change only the stable selector
   to `6.12.120`. No retention hold is needed for this nondeployment request;
   retain every existing entry and its original dates.
8. Finish quick checks and intended commits, publish the OS feature branch,
   and supply the complete review packet. Lead invokes mandatory independent
   final review before longer product checks. Product failures return to
   implementer0; revised source/pins require the applicable checks/review.
9. After required review and exact-head product validation pass, publish that
   exact Linux SHA to `refs/heads/vpsadminos-6.12.120` and freshly verify remote
   equality. If already equal, record that fact. Never force-repoint a different
   existing version ref. Do not update the floating series alias or create a
   downstream tag. Keep the OS immutable full SHA/hash pin.

## Quick verification and review packet

Use `nix develop` and repository hooks. These checks resolve source/selection
errors before expensive compilation; source download duration may still require
the monitor workflow. Stage the new catalog file before flake evaluation so
Git-based source filtering includes it.

- Linux: Makefiles, ancestry/no-merge inventory, full correspondence and
  `git range-diff "$old_base..$old_head" "$new_base..$new_head"`; diff whitespace
  and conflict-marker checks; semantic review of altered or omitted commits.
- OS: `nix eval --json .#lib.kernelVersions`; staged catalog validation with
  `python3 tools/kernel-entry-check.py check --as-of "$(date -u +%F)" --base
  "$(git rev-parse HEAD)" --index`; required formatting/Overcommit hooks and
  focused catalog/selector diff. Keep date/base arguments consistent with the actual
  staged check point.
- Guide correction: inspect the focused prose diff, links, examples and recovery
  invariants; run the guide's applicable process checks, including update-kernel
  skill validation with `quick_validate.py` and `make doc` in the repository
  environment. Finish these checks and the separate documentation commit before
  final review; monitor any uncertain-duration command under the usual skill.
- Use the exact system expression in the kernel-update guide to compare stable
  and unstable selected versions, kernel source URL/hash and derivation, plus
  ZFS userspace/built-in sources. Evaluate external ZFS too. Stable must be
  6.12.120, unstable 6.18.49; retained entries and relevant inputs stay unchanged.
- Realize only `c.boot.kernelPackage.src` with the guide's
  `nix build --no-link --impure --expr` expression before compilation. Record its
  fixed-output source path/derivation and actual URL/hash, not just successful
  prefetch. Evaluate `.#ci-toplevel-kernel-6_12_120.drvPath`.
- Receipt includes OS base/final head and changed files, Linux old/new
  base/head and patch dispositions, final source hash, full flake input identity,
  check commands/results/log locations, known gaps, and complete-history
  disposition. No database migrations or persisted-state conversions are added.
  The kernel-update guide owns the lasting Git 2.54 recovery correction;
  individual execution evidence and exact revisions belong in the receipt.

## Minimal longer verification

After final review, use the monitor skill for long/uncertain checks. Run one
bounded batch and diagnose failures before retries; reuse valid results when
inputs are unchanged. Expected cost is a kernel build plus three focused VM
tests, potentially hours when no cache entry exists. Stop this baseline batch
after the named checks pass; broaden only for an adapted patch or concrete
failure. No full OS/distribution/ZFS suite or unrelated unstable-kernel campaign
is required for an unchanged replay.

1. Build the exact published-source closure with
   `make OUTPUT=ci-toplevel-kernel-6_12_120 toplevel`. The existing generated
   output retains kernel `dev` and builtins-config `dev` outputs. A local kernel
   compilation is expected for this deliberate source update if the exact
   derivation is not cached; record that reason. Do not build old/unstable kernels
   merely because the catalog contains them.
2. Discover then run the existing `zfs/boot-modes`, `kernel/module-autoload`,
   and `osctl/nfs-cancellation` test IDs with `./test-runner.sh ls` / `test`.
   Confirm effective guest kernel selection before running. Record actual booted
   6.12.120 and source identity, not just the test exit code. The NFS suite already
   asserts the stable release/source; the ZFS suite checks module provider and
   release plus snapshot/clone/rollback/send-receive payload integrity. The
   module-autoload suite exercises host/container module policy.
3. Add a narrowly relevant check for any adapted behavior not exercised above.
   Source-level equivalence and these tests do not imply exhaustive hardware or
   production qualification; record remaining limits honestly.

`kernel/vpsadminos`, `kernel/misc`, `kernel/syslogns` and
`kernel/vpsadminos-selftests` select unstable in this tree. Do not count their
success as 6.12.120 evidence or silently retarget their newer interfaces.
NFS cancellation is particularly relevant because the carried stack ends with
NFS/NLM lifetime and namespace-tree cancellation changes, and upstream .120 also
touches NFS. Its stable selector automatically follows this catalog change.

The kernel workflow builds all catalog keys but triggers on staging pushes,
matching PRs, schedule, or successful flake updates; an ordinary feature-branch
push does not trigger it. No PR/workflow changes are needed. Use the existing
explicit closure build and do not wait for a nonexistent feature-push kernel run.

## Compatibility, deployment and recovery

This remains the 6.12 stable line, with the same downstream interfaces, userspace,
ZFS source and package configuration. Preserve all carried container isolation,
virtualization, OOM and NFS semantics. Rebuild external modules for 6.12.120;
never reuse the 6.12.119 module directory or livepatch identity. Existing
livepatches remain exact-target artifacts and are not qualified for the new
kernel by this task. No schema, protocol, ZFS pool-feature or format changes are
intended. Mixed old/new nodes require no coordinated userspace update provided
these compatibility checks hold.

No production deployment, configuration repin or default-branch integration is
authorized. A future rollout separately builds the exact closure, reserves the
machine, reboots to activate the kernel, verifies source/release/modules and
container/storage behavior, and retains a known-good OS generation. It must not
enable new ZFS pool features; rollback compatibility depends on retained state
and features. Keep 6.12.119 selectable and its source refs intact.

Interrupted replay recovery is confined to the owned worktree. Preserve uncertain
edits and reconcile HEAD/index/rebase todo before continuing or using
`git rebase --abort`; the dated backup ref restores the exact starting point.
Missing partial-clone content is acquired deliberately. Diagnose source/hash,
build and runtime failures rather than dropping patches or weakening checks.

For the demonstrated Git 2.54.0 checkout stall, the lead approved a bounded
nonpromisor scratch repository/checkout owned by implementer0. Command-local
`remote.<name>.promisor=false` does not reliably disable existing promisor
configuration: the matching Git [configuration callback](https://github.com/git/git/blob/v2.54.0/promisor-remote.c)
ignores false values without removing previously registered remotes, and
`partialclonefilter` also registers them. Do not repeat those flags as proof of
disabled classification or change the shared repository's stored configuration.

Before moving execution, stop and join the owned command, preserve the exact
HEAD/index/rebase done and todo state, and reconcile consumed entries against
the inventory. Use the canonical object store only as read-only alternates in
the scratch repository, with no inherited promisor configuration. Missing
objects must still fail visibly and be acquired deliberately. Resume from the
verified completed head; account for the same complete 50-commit predecessor
range without omissions or duplicate replay. Verify correspondence, patch
equivalence and final tree before native Git import into the canonical topic,
then verify imported-head equality and ordinary checkout/rebase state. Retain
the original recovery evidence and backup refs. This changes only the execution
location; file ownership, hooks, review and product-validation gates remain.
Implementer0 owns execution and its record in `kernel-update.md`; architect0
does not run or duplicate the replay.

Final delivery evidence: canonical Linux SSH remote, exact version branch/full
remote SHA equal to the reviewed/tested Linux head, consuming OS catalog head
and archive-byte hash. Linux is **published**, not merged. vpsAdminOS staging
integration still requires explicit approval and its normal final-head gates.
Keep the session open; publication, handoff and later integration authorize no
session lifecycle action.

## Package Q: select only relevant livepatch qualification targets

### Scope, release and isolation

The user accepted the selection proposal and authorized implementation, explicitly
requiring the same behavior for stable and unstable kernel updates. This is a
separate package from I. The following contract is settled and sufficient for
release after implementer1 confirms capacity and the lead assigns the isolated
checkout. It does not depend on I's running kernel/product verification.

- Owner: implementer1, verified same-session `workspace_write`; routine design
  peer architect0. Lead owns allocation, scope, cancellation and acceptance.
- Base: exact reviewed kernel-feature head
  `64e137c27c4a0840c3e2f84ae4f61c195e11391a`.
- Use a separate lead-registered vpsAdminOS worktree/branch, for example
  `worktrees/2026-11-30-vpsadminos-kernel-update/vpsadminos-selection` and
  `2026-11-30-vpsadminos-livepatch-selection`. Registration/path choice belongs
  to the lead; no reuse or modification of the active `vpsadminos` checkout.
- Implementer1 exclusively owns Q's source/index/commit/rebase windows, isolated
  generated outputs and tests, quick checks, commits, evidence and follow-up
  fixes. Keep its compact evidence in `livepatch-selection.md` if needed.
  `kernel-update.md`, Linux source, package I's worktree and its active inputs
  remain implementer0-owned and frozen for current verification.
- Do not change shared clone configuration, refs owned by another package,
  flake inputs, kernel catalog entries, payloads, runner settings or the broad
  qualification trigger. No new framework, pipeline or tracking subsystem.
  Use the existing hooks and Nix environment in Q's checkout.
- Existing conditional staging integration approval covers I's kernel change;
  it does not authorize integrating Q or deploying anything. Lead handles the
  separately requested cancellation of the current qualification run.

### Selection contract

Keep the coarse `livepatch-qualification.yml` push/manual trigger. Discovery
returns a valid empty plan when nothing relevant changed, the union of complete
sets for specifically affected kernel versions, or the full canonical plan for
shared dependencies. Remove the unconditional empty-to-full fallback. A no-op
must explain its reason in existing discovery output and skip capture, ordinary
workloads, qualification rows and result aggregation through the existing guards.

| Input change or request | Qualification selection | Specifically affected ordinary-workload targets |
| --- | --- | --- |
| New `.120` catalog entry plus stable selector change, with no `.120` batch | None | None |
| New kernel catalog entry plus unstable selector change, with no batch for that version | None | None |
| Only stable and/or unstable literal selector values change | None | None |
| `os/packages/linux/catalog/<version>.nix` changes, including Linux/ZFS pin, patches, features or config | Complete current set for that exact version if present | Same matching set |
| `os/livepatches/batches/<version>/<ordinal>/**` changes | Complete current set for that version, including every contiguous predecessor | Same set |
| Shared Linux/ZFS builder/config/patches, flake/lock, livepatch producer/framework, discovery/workflow or other currently watched shared runtime/test inputs | All retained sets | No extra ordinary row from the shared classification alone |
| Shared changes combined with specific target changes | All retained sets; shared takes precedence | Union of specifically affected sets |
| Docs outside watched implementation paths, or unrelated paths | None; normally no workflow trigger | None |
| Manual dispatch with empty `kernel_versions` | Full canonical campaign | Preserve no extra affected ordinary row |
| Manual dispatch with exact kernel versions | Requested complete sets | Requested sets; preserve existing manual ordinary-row behavior |

Use the existing batch catalog/canonical plan as target authority. A catalog
entry with no livepatch batch is an intentional empty intersection, not an
unknown explicit request. Multiple matching files/versions form a deduplicated
union. Any changed path under the existing watched shared inputs that lacks a
proven narrower rule remains global; do not silently discard unknown watched
paths. Validate malformed paths and inconsistent catalogs even when another
path already selects the full campaign. A valid genuinely empty batch catalog
may produce an empty plan; evaluation failure may not.

`available-kernels.nix` contains both selector data and catalog-loading code.
Its exemption must prove that the base/head content differs only in the quoted
numeric `X.Y.Z` values of the ordinary literal assignments to
`stableKernelVersion` and/or `unstableKernelVersion`. Require exactly one such
assignment for each key in each source, normalize only those literals and
require the remaining content to match. Do not ignore the whole file, evaluate
arbitrary changes as if they were selector data, or infer innocence from its
path. Any valid content change outside this narrow form is shared/global;
unavailable source or a failed comparison is an error. Conservative full
selection for other formatting/code changes is acceptable.

### Source ranges, errors and removals

Keep normal pushes on event `before..head`; for a new branch's zero `before`,
use the merge-base with the fetched default branch. Force pushes compare the
actual before/head trees without assuming ancestry or substituting `HEAD^`.
Require the checked-out source and plan revision to agree with the exact event
head. Pass the already resolved base/head to the existing discovery path for
selector proof and deletion evidence; small native arguments are sufficient.

Missing/unreadable refs, fetch/diff errors, malformed inputs, invalid plans and
Nix evaluation failures must stop discovery visibly, never become a valid
empty selection or an invented full-plan success. Preserve explicit manual
unknown/duplicate/malformed target errors. Collect both old and new paths for
renames/moves/deletions, for example a native no-renames diff with safe filename
handling; moving shared code out of a watched directory must still select all.

A numbered target missing from the current plan is not silently ignored.
Recognize removal only when base/head Git trees prove that its previously
existing batch target was fully removed; report the removal and qualify any
remaining selected sets. An unexpected absent or malformed batch target fails.
Deleting a catalog entry while its retained batch still needs it must fail
canonical validation. Do not construct a historical target merely to qualify
deleted code. Branch deletion, if delivered, has no candidate source and must
be handled explicitly rather than treated as a successful comparison.

The dedicated workflow currently supports push and manual events, not PRs.
Preserve that event boundary and unsupported-event refusal; do not add duplicate
PR campaigns. Any later PR support needs separate scope and explicit PR
base/head/trust tests.

Keep the qualification plan distinct from `affectedPlan`: shared changes can
select all qualification sets while ordinary workload rows stay limited to
specifically changed batch/catalog targets. Preserve the existing
`ordinary-coverage.nix` exact source/lock/target/ordered-module-tuple comparison.
This selection decision still does not claim that normal CI passed. Preserve
manual full versus manual exact-target behavior and all zero/nonzero guards.

### Files, checks and acceptance

Primary owned files are `.github/workflows/livepatch.yml`,
`tools/livepatch/discover.sh`, `tools/livepatch/tests/discover-selector.sh`,
`tools/livepatch/tests/ci-tool-closure.sh` and `docs/os/livepatches/process.md`.
Keep the broad caller trigger unchanged. Existing
`os/livepatches/tests/default.nix` may receive narrowly needed ordinary-subset
fixtures; `nix/flake/checks/livepatch.nix` may add only dependencies needed by
the existing check (for example Git for disposable range fixtures). Reuse
current plan/matrix formats and job interfaces. Route any additional product
file or substantive contract change through the lead.

Before final review, implementer1 completes and commits the intended change,
documentation and quick checks in Q's own worktree:

1. Shell syntax, applicable formatting/Overcommit hooks and diff checks.
2. Extend the existing selector tests for both stable and unstable additions,
   both selector-only cases and a simultaneous change, `.113` Linux/ZFS entry
   targeting, unrelated catalog entries, complete batch sets, target unions,
   global changes, mixed global/target changes and conservative unknown watched
   paths. Include near-miss selector syntax/code changes and all preserved
   malformed/absent/manual failures. Check full-plan/matrix/count consistency.
3. Use disposable Git range fixtures in existing tests for normal/new/force
   pushes, inaccessible base, source/head mismatch, renames in/out, complete
   target deletion versus inconsistent removal, and unsupported events. Ensure
   workflow wiring preserves a true zero selection and shared precedence; a
   script-only passing result must not hide a remaining YAML fallback.
4. Cover zero-selection guards and mixed full-qualification/specific-ordinary
   subsets, preserving existing exact-tuple normal-CI reuse and manual semantics.
5. Run the existing declared
   `checks.x86_64-linux.livepatch-discover-selector` and
   `checks.x86_64-linux.livepatch-qualification` checks in Q's repository
   environment. These are selection/framework checks, not authorization for a
   new full kernel/livepatch runtime campaign. Start with the focused existing
   fixture command for diagnosis; use the monitor skill if a check's build or
   execution is long/uncertain. Inspect unexpected kernel compilation before
   continuing; Q does not intentionally change kernel inputs.
6. Update the process guide's selection/mixed-change explanation, verify its
   links/examples and run `make doc`. No version-payload docs need rewriting.

Supply exact Q base/head, owned-file inventory, check commands/results and logs,
selection examples and complete-history/no-migration conclusion in Q's evidence.
The inherited kernel range remains covered by I's review; identify Q's delta
from the exact reviewed parent rather than claiming new kernel qualification.
Lead invokes final independent review when all intended Q commits and quick
checks are complete. No extra long runtime campaign is needed merely to prove
selection logic; any required longer validation is separately coordinated by
the lead against the concrete changed interface. Preserve standard publication
and review requirements without touching I's active verification inputs.

Acceptance is the behavior table, exact target/manual/error semantics, validated
workflow wiring and unchanged ordinary workload coverage contract, with no
unrelated source/input/trigger changes. There are no persisted-format or kernel
ABI changes and no migration. Recovery is confined to Q's feature history and
checkout; a future approved integration can revert its focused selection change
to restore prior scheduling. Qualification selection does not activate or
deploy livepatches, and reverting it does not change installed payloads.

## Package M: disappearing sysfs state during reverse transition

### Evidence, scope and release

The accepted diagnosis is in [kernel-update.md](kernel-update.md), section
“Original main CI failure: preserved evidence and accepted diagnosis”. Original
CI attempt 1 at OS `64e137c27c4a0840c3e2f84ae4f61c195e11391a` passed build/cache
and 111 of 112 tests. The only failed test was
`kernel/livepatch-set@production-manager-private-stack`: its fourth example
failed reading ordinal 2's `replace` while kernel reverse completion removed
the livepatch sysfs directory; the fifth example encountered the cleanup residue.
The captured release was already the expected predecessor `6.12.120.1`.
Implementer0 owns the preserved logs and diagnosis; no repeated artifact analysis
is required. The passing kernel/product evidence is not invalidated by this
userspace manager defect.

This brief is settled and sufficient for lead release. Implementer0 confirmed
that I diagnosis is delivered/accepted, I execution is parked, and capacity for
M is available. Own the complete repair, deterministic fixture, quick checks,
commits, focused runtime preparation/evidence and follow-up fixes. Architect0 is
the routine technical peer; lead retains scope, acceptance and review invocation.

Use a separate lead-registered worktree/branch based exactly on Q head
`d63539ec7305aafa5aba0c19422197caabd46747`. Q leaves the affected manager, unit
fixture and runtime fixture unchanged from I. Do not edit/rebase either I/Q
checkout, change their inputs or duplicate their active verification. M owns its
own index, hooks/commit windows, generated outputs and `livepatch-unload.md`.
Preserve `kernel-update.md` as the original diagnosis record; put new M results
in M's receipt. No Linux, catalog, flake, payload, qualification selection or
workflow changes belong to M. Prior kernel/Q merge approvals do not authorize
this substantive manager change; lead will handle its concrete integration scope.

### Narrow behavior and invariants

The affected code is `os/modules/services/livepatches/default.nix`:
`unload_batch` checks directory existence at current line 1063, then
`read_runtime_state` at 1068 separately reads enabled/transition/replace via
`read_boolean`. The kernel may finish reversal between those reads. Existing
handling already treats absence at the top of the loop as convergence after
`check_release "$rollback_release" "unload convergence"`.

Extend **only the state-collection failure branch inside that reverse-wait
loop** to recheck the same patch directory. If it has genuinely disappeared,
require that existing rollback-release verifier and then leave the wait through
the existing `finish_unload_cleanup` path. Do not use partial/stale state values
after a failed collection. Directory absence without the expected predecessor
release is failure, not convergence. An unreadable or unexpected path must not
be presented as verified disappearance.

If the directory remains, preserve the current hard failure and diagnostics for
missing/unreadable/invalid fields. Successful reads with `replace=1`, unexpected
enabled/transition values, or a release mismatch retain their existing refusal.
Do not broaden this exception to load, preflight, inventory, the initial
`read_runtime_state` at line 1033, or arbitrary collection errors elsewhere.

Preserve module identity, stack-prefix/top-only removal, serialized operation,
coverage and release preflight, disable authorization, timeout and resumed
transition behavior. Do not add polling retries to hide errors, force removal,
swallow nonzero statuses or introduce a general race-handling framework.
`finish_unload_cleanup` must still check rollback release and applied-marker
ownership, verify the release symlink, run authorized `rmmod` and verify module
absence, then remove only the owned link/marker. Its failures remain visible and
resumable by the existing exact-generation recovery. Final stack scanning still
must establish the expected predecessor prefix.

### File boundary and deterministic coverage

Owned product/fixture files:

- `os/modules/services/livepatches/default.nix`: the bounded failure handler and
  a short comment explaining kernel-driven disappearance during reverse wait.
- `os/modules/services/livepatches/tests/default.nix` and
  `os/modules/services/livepatches/tests/test_manager.py`: extend the existing
  generated-manager fixture and its assertions.

The existing fixture has synthetic disable/insmod/rmmod/scenario controls but no
dedicated state-reader hook; production uses a fixed coreutils `cat` path.
Create deterministic removal **between state reads** using fixture-only command
dependencies/interception or native synchronization. Exercise the generated
production manager's real failure branch, not a copied implementation. Do not
add a public runtime option, generic product hook or sleep-based race test merely
to inject this interleaving. Bound any fixture worker and join it on success or
failure. If the existing harness cannot express the case narrowly, return that
specific gap to architect0/lead rather than expanding production interfaces.

Required regression outcomes:

1. Establish an authorized active tip; complete disable; during the reverse-loop
   collection remove its sysfs directory after an earlier state read and before
   a later read completes. Set the expected rollback release. Prove the fixture
   reached this interleaving, unload succeeds, `rmmod` runs in the existing order,
   the owned link/marker are removed and the predecessor prefix is intact.
2. The same removal with wrong or unreadable release fails before cleanup,
   preserving module/link/marker evidence for recovery.
3. Keep the directory present while a later state field is missing, unreadable
   or invalid: unload must fail, with no `rmmod` or link/marker deletion. Preserve
   the existing replace/state/deadline/ownership refusal tests.
4. Existing preflight failure, reverse timeout, removal failure/resume and
   unrelated module ownership behavior remains passing. Demonstrate the new
   positive regression fails on the unmodified manager at the collection
   boundary and passes with M; no repeated probabilistic full-suite attempts.

No lasting behavior contract is being expanded: convergence and strict cleanup
were already intended. The local explanatory comment and regression tests are
sufficient documentation; exact failure/recovery evidence stays in M's receipt.
Route any additional product file or behavior change through the lead.

### Checks, runtime and acceptance

Before final review, run formatting/required hooks, shell syntax for the
generated manager and Python syntax, plus the generated-manager unit in the
repository Nix environment. Use the existing direct owner entry point, e.g.
`nix build --no-link --impure --expr 'import ./os/modules/services/livepatches/tests { }'`.
Inspect its dry dependency graph first: this synthetic unit must not require a
fresh kernel, kpatch or real livepatch producer build. Run the existing private
VM render/evaluation if needed to establish that the exact runtime fixture
consumes M's generated manager; no fixture retargeting is authorized. Reuse
unchanged Q selection checks within their proven scope.

Commit all intended M edits and passing quick checks, then supply the lead with
exact base/head, focused diff/history, fixture failure-before/pass-after evidence,
commands/results and no-migration conclusion for independent final review.
Review must assess the strict error/ownership boundary as well as successful
convergence. Do not claim a green rerun alone repairs the original race.

After review, run only the existing exact runtime test
`./test-runner.sh test 'kernel/livepatch-set@production-manager-private-stack'`
from M's final checkout, under the usual monitor workflow with isolated output
state. Execute its complete eight-example scenario so rollback/reload, prefix,
boot and switch cleanup are verified together; examples 4/5 alone depend on
earlier state. Do not repeat the full numbered livepatch campaign, full OS CI or
the already-passing kernel/84-example product batch to verify this narrow repair.

The original runtime boots stable 6.12.120 and private modules
`lp_612120_1_e9f9de222e44`, `lp_612120_2_2d407721984d`, and
`lp_612120_3_bcb3cf6ad393`; these are private fixture modules, not the retained
6.12.113.1 release campaign. Record M's actual manager/system derivations and
final source revision, guest kernel release/source, module artifact paths and
identities and fixture results. Preserve the existing module/target admission
checks; these identities are relevant even though the repair is userspace.
Reuse identical cached kernel/module outputs when derivation/input evidence
supports reuse. No source/config override or new kernel build is intended;
diagnose a cache/input mismatch before continuing.

Acceptance requires the deterministic positive and negative boundaries, passing
existing generated-manager tests, independent review and the exact complete
private-stack runtime at M's final head, with its native guest effects reconciled.
No database/state schema, module ABI, livepatch payload or selection contract
changes are allowed. The fix is compatible with mixed manager generations;
rollback of the userspace source restores the old race without changing on-disk
formats. A failed operation retains ordinary module/link/marker recovery; never
delete these as a workaround. Keep original failed-attempt evidence and I/Q
checkouts intact. Integration, deployment and session lifecycle actions remain
separate from M implementation and verification.


## B: one cgv2 early-boot diagnostic (settled; execution parked)

This brief is sufficient for lead acceptance. It is an investigation package,
not a source repair or replacement CI validation. Prior I/Q/M design is parked.
Implementer0 owns the one diagnostic operation, bounded interpretation and
append-only evidence in [livepatch-unload.md](livepatch-unload.md); architect0
owns this brief only. Lead owns continuation/scope acceptance, runner coordination
and monitor launch. No product, fixture, workflow, source/input, host-service or
session-lifecycle changes are included. No second startup, seven-script run,
cgv1 startup, full CI, kernel/payload compilation or broad unstable research.

The accepted starting evidence is that receipt's **Postmerge main CI failure:
bounded diagnosis**: staging run 46600752561, attempt 1, job 142489431817,
source `dbd38e95490e319f0042302c1baac101c5b490b8`, tree
`456bedf15782ccc105d85b5eb45950ca4bb6aa9a`. The sole failed test shares one
pre-stage1 cgv2 stall on unchanged unstable 6.18.49; 111/112 tests and M's eight
private-stack examples passed. The archive cannot identify the early guest PC
or underlying firmware/kernel/KVM/host cause. Do not reacquire/reanalyze it.

### Execution prerequisites and ownership

Implementer0 established supported root SSH to `gh-runner1.int.vpsadminos.org`
by site configuration and one read-only probe. The site source was
`vpsadminos-org-configuration` `c1d70e170ec10a5e53f46163f1dec2cbeaaecd5d`, selector
`org.vpsadminos/int.gh-runner1`. The runner account is `github-runner`, not an
inferred SSH login. Its `github-runner-runner.service` uses
`/run/github-runner/runner`, cleans that workdir and reaps its cgroup on restart;
`/ci` is a service-specific bind. Neither is an approved persistent manual
checkout/state location.

**Actual execution is parked:** the probe found both `job-active` and a live
`Runner.Worker`. Lead must first settle a supported idle/exclusive scheduling
window and permitted checkout/state location/account, informed by implementer0's
existing access evidence. An idle snapshot or machine claim alone cannot exclude
new GitHub jobs; the GC bookkeeping lock is not a test lease. Do not stop,
cancel, drain or restart the existing service/job, invent a lease, or register
new infrastructure under this brief. This is an ownership/location evidence gap,
not an automatic request for user permission. Lead also retains the pending
continue-versus-separate-follow-up scope choice. Do not substitute aitherdev or
another runner as equivalent. If the route cannot be settled, hand off this brief
and the exact gap; no local substitute is required.

Before launch, the executor records the supported runner identity/account,
source checkout, effective host kernel/CPU/KVM and cgroup limits, and available
RAM, `/dev/shm` and disk capacity. One guest needs 8192 MiB RAM, 8 vCPUs, topology
2 sockets × 4 cores × 1 thread, shared-memory backing and one sparse 10G managed
disk, plus QEMU/virtiofs overhead. Debug bypasses ordinary batch admission;
capacity must be established explicitly without host tuning. No repository merge
claim is needed. Any applicable runner reservation belongs to lead coordination.

### Exact preparation and instrumentation

Use the unchanged M checkout/clean equivalent at the exact source/tree above,
locked flake inputs, packaged runner and `tests/test-configs/ci.nix`. The local
reference checkout is
`worktrees/2026-11-30-vpsadminos-kernel-update/vpsadminos-livepatch-unload`;
this is not a claim that the same path exists remotely. Check source cleanliness,
source snapshot identity and absence of local test overrides before launch.
The staging CI leaves `VPSADMINOS_CONFIG` empty; the fixture itself selects
unstable. Do not override that selector or inherit a local diagnostic config.

After lead releases execution and supplies `DIAG_CHECKOUT` and `DIAG_PARENT`,
the existing command is (on the resolved runner, in the chosen account):

```sh
cd "$DIAG_CHECKOUT"
git show --no-patch --format='Source: %H%nTree: %T' HEAD
umask 077
export DIAG_STATE="$(mktemp -d "$DIAG_PARENT/cgv2-dbd38e9.XXXXXX")"
export VPSADMINOS_CONFIG=
# Preserve configured caches; forbid local and remote compilation for this run.
export NIX_CONFIG="${NIX_CONFIG-}
max-jobs = 0
builders =
"
./test-runner.sh debug --test-config tests/test-configs/ci.nix \
  --state-dir "$DIAG_STATE" kernel/vpsadminos#uptime
```

Record the actual absolute arguments and capture the PTY transcript outside the
source tree. The wrapper and debug command may prepare/substitute their packaged
runner and test JSON. Cache-only preparation is intentional: if a required output
(including metadata) is unavailable, stop with its exact derivation/cache gap;
do not relax the build restriction, change inputs or silently compile a kernel.
All prepared guest boot artifacts must equal the receipt's exact cgv2 tuple:
Linux `r68kanh47x70p8fq8nd4msiv55p3zja6-linux-6.18.49`, initrd
`m2pkwpqxvhvvvwsypai3vafbv5j4yh6l-initrd`, QEMU
`m6gx5r0vygwn0jv6fkaljjhhzaf7pc6i-qemu-host-cpu-only-for-vm-tests-10.2.4`,
system `k1an2hif3hpyjla0vl2jbk701z5kbnga-vpsadminos-system-vpsadminos-26.05.git.dbd38e9`
and squashfs `ggyl618hbaddjdcap3l3q1nvazfd8b83-squashfs.img`, under `/nix/store`
with their original file suffixes. Preserve and compare the generated JSON,
complete QEMU argv, kernel command line, store paths and input/source identity.
A mismatch stops before guest startup; matching `uname` alone is insufficient.

The existing Pry evaluator creates machines but executes no selected examples.
`Machine#config` is protected, and its `extra_qemu_options` array is mutable.
Use explicit introspection for this disposable diagnostic only; no new API,
Nix override/render or source change is needed. At Pry, after the identity check:

```ruby
require 'json'
cfg = cgv2.send(:config)
base_argv = cgv2.send(:qemu_command)
qmp_path = File.join(ENV.fetch('DIAG_STATE'), 'qmp.sock')
raise 'socket path too long' unless qmp_path.bytesize < 100
raise 'socket already exists' if File.exist?(qmp_path) || File.symlink?(qmp_path)
raise 'pre-existing monitor override' if cfg.extra_qemu_options.any? { |v| %w[-qmp -monitor -mon -gdb -s -S].include?(v) }
delta = ['-qmp', "unix:#{qmp_path},server=on,wait=off"]
File.write(File.join(ENV.fetch('DIAG_STATE'), 'baseline-argv.json'), JSON.pretty_generate(base_argv))
cfg.extra_qemu_options.concat(delta)
raise 'unexpected launch delta' unless cgv2.send(:qemu_command) == base_argv + delta
File.write(File.join(ENV.fetch('DIAG_STATE'), 'diagnostic-argv.json'), JSON.pretty_generate(cgv2.send(:qemu_command)))
cgv2.start
puts "cgv2 pid=#{cgv2.send(:qemu_pid)} qmp=#{qmp_path}"
cgv2.wait_for_boot(timeout: 1200)
```

Do not invoke `start_all`, `test_script`, cgv1 or the uptime examples. No `-S`,
gdb stub, earlycon/loglevel override, CPU/topology, RAM or device change is
included. A private Unix QMP endpoint is the only launch delta, enabled without
waiting for a client. Normal QEMU stdin is closed, so its implicit stdio monitor
is not an attachment route. Preserve the native PID/start-time launch record;
QMP connects only to this owned endpoint. These commands are source-derived,
**not runtime-validated**. Do not reopen source implementation to make them work.

### Deadline, evidence before teardown, and native termination

Allow one normal startup, at most the existing 1200-second boot wait. Pry retains
the live guest after a wait exception; **do not exit Pry before capture**. A quiet
console alone before the deadline does not authorize an early pause. If boot
succeeds, record elapsed time and bounded guest identity (`uname -a`,
`cat /proc/cmdline`, `readlink /run/current-system`) through `cgv2.execute`, then
stop. This establishes shell startup only, not pool/online/example success.

If the wait fails while the guest remains live, first retain the existing
`cgv2-console.log`, `cgv2-log.log` boot-wait host snapshot and shell logs. Using
the recorded PID/start-time identity, capture one bounded read-only host snapshot
before pausing: `ps -L -p PID -o pid,tid,psr,stat,pcpu,time,wchan:32,comm`,
`/proc/PID/{stat,status,limits,cgroup}`, per-thread `stat`, `wchan` and readable
`stack`, plus relevant already-readable host kernel/KVM messages for this run's
time window. Record host kernel/CPU/microcode/KVM-module identity and QEMU argv.
Host `/proc/.../stack` is a host stack, not a guest backtrace. Denied/unavailable
reads remain explicit gaps; no ptrace/perf install, sysctl, tracing enablement,
module change or privilege/configuration repair is part of this package.

Use a normal Unix-socket JSON QMP client (existing tool, or a few one-off Ruby
`UNIXSocket` reads in Pry), with a five-second timeout per request and raw
request/response/event transcript. No reusable helper/framework is needed.
Read the greeting, send `qmp_capabilities`, then issue these exact QMP primitives:

```json
{"execute":"query-status","id":"before"}
{"execute":"query-kvm","id":"kvm"}
{"execute":"query-cpus-fast","id":"cpus-before"}
{"execute":"stop","id":"pause"}
{"execute":"query-status","id":"paused"}
{"execute":"query-cpus-fast","id":"cpus-paused"}
{"execute":"human-monitor-command","arguments":{"command-line":"info registers","cpu-index":0},"id":"registers-0"}
```

Match responses by ID; asynchronous events are not replies. Verify paused state
before interpreting a coherent sample. Repeat `info registers` for each returned
CPU index (at most eight), retaining guest PC/SP, mode/segment bases and control
registers. Record the QMP thread IDs against the host-task snapshot. On paused
64-bit CPUs, HMP `x /16i $rip` and `x /32gx $rsp`, passed through the same
`human-monitor-command` with that CPU index, give bounded instruction/stack-memory
samples. For 32-bit protected mode use `$eip`/`$esp` and word-sized stack reads;
for real-mode firmware use the reported CS/SS bases and offsets to read bounded
linear/physical addresses with `x`/`xp`. Do not assume a 64-bit kernel or zero
segment bases before seeing registers. Report inaccessible memory/unsupported
commands honestly. Raw stack words are not a symbolized/unwound backtrace;
no symbols/kernel rebuild or new gdb transport is required in this operation.

QMP/HMP capture primitives are unvalidated on this runner. A transport/capture
failure is a diagnostic gap, not evidence that the kernel caused the stall.
Limit all additional capture to three minutes after boot-wait failure; no polling
campaign, guest NMI/SysRq, reboot, second startup or automatic retry. A paused
guest need not be resumed just to terminate it. After capture, use the existing
owned `cgv2.kill` (TERM, native 60-second escalation to KILL and reaper join),
then `exit` Pry so evaluator finalize/cleanup and the test-state lock unwind.
After a successful boot, the same native termination is sufficient; do not run
extra examples. Preserve any kernel-failure indication even if QEMU exits zero.

Native kill/join may itself fail to complete; never claim a hard wall-time cap
proves termination. At 60 seconds beyond the normal native TERM grace, escalate
an incomplete operation with exact remaining PID/start-time/tool-session state;
do not blindly kill PID names, release ownership or launch another run. Confirm
QEMU, its owned virtiofs children, PTY/client and socket are quiescent and the
native operation is joined. Debug is non-destructive: retain its disk/state/logs
for implementer0's evidence accounting; no broad deletion or session cleanup.

### Observation contract, cost and acceptance

Implementer0 is the single native PTY/guest/control owner. Lead arranges one fresh
native watcher under `dev-session-monitor`, using the installed utility policy,
for independently accessible transcript/status and deadlines **only**; it must
not launch a second debug command, control the guest, diagnose or retry. This is
not a GitHub runtime-ci observation. Before startup, record the command/cwd/source,
PTY/session handle, state/log location, capture deadline and authorized native
termination. If observation cannot be transferred, use the skill's visible
active-parent monitoring fallback, keeping the owning turn active. Cancellation
of an observation does not stop or settle the guest operation.

Quick gates are source/config/argv identity, cached artifact availability,
private short socket path and established runner scheduling/capacity ownership.
No code tests or builds are required for this design-only delivery. The sole
long check is one guest startup: normally minutes, budget 20 minutes plus at most
three minutes of capture and native termination grace (about 25 minutes after
launch, excluding bounded preparation). Stop preparation after five minutes
without ready cached inputs and report the gap; do not extend into a cache/build
project. A one-VM run deliberately omits original full-suite concurrency, so a
successful startup cannot exclude an interaction under CI load.

Deliver exact command/source/input/runner identity, timestamps and startup result,
original-versus-diagnostic argv delta, console and host evidence, per-vCPU guest
register/PC and available stack-memory samples or precise capture failures, and
native termination/effects proof in the existing receipt. Lead accepts either
useful bounded evidence or a concrete preparation/access/ownership gap. A passing
diagnostic does not repair the original failed CI or prove transience; a reproduced
stall narrows the next question but does not authorize a fix or second run.
Compatibility and recovery are confined to disposable VM state: all source,
production state, ABI, persisted formats and boot inputs remain unchanged.

Source anchors at the exact M head: `test-runner/lib/test-runner/cli/command.rb:80`
(debug selection/lock), `test_evaluator.rb:135` and `:764` (Pry and teardown),
`osvm/lib/osvm/machine.rb:223`, `:377`, `:467`, `:755`, `:892`, `:1037`
(start/kill/wait/protected config/host snapshot/options),
`osvm/lib/osvm/vpsadminos_machine.rb:162` (argv),
`osvm/lib/osvm/machine_config.rb:323` (mutable config),
`tests/suite/kernel/vpsadminos/common.nix` (unstable/topology),
`.github/workflows/ci.yml:4` and `:220` (CI environment/config), and
`docs/os/testing.md` (debug retention and kernel-failure behavior).
