# Stable `sysinfo()` load averages: implementation and verification brief

This is the successor design for the [plan](plan.md). The lead accepts each
work window and owns allocations and results in [state](state.md). These are
acceptance criteria, not test results or permission to operate a service.

## Decision and compatibility

Use the existing single Linux change above the 6.12.123 build-1 source. In
`kernel/sys.c`, `do_sysinfo()` requests all three loads from
`get_avenrun_fake(current, info->loads, 0, SI_LOAD_SHIFT - FSHIFT)`. Only a
false return takes the old global `get_avenrun()` path. A tracked domain with
zero or stale samples must not fall through. Follow the existing scheduler's
domain choice (including the outer tracked domain for nested workloads), as
for ordinary `/proc/loadavg`; neither debug display nor PID namespace alone
defines membership. Preserve syscall fixed-point units, not proc text.

Review that exact parent, delta, tree, helper, config and native/compat call
sites for every target. No new counter, reference, shared object, lifetime,
lock or delayed consumer: the helper fills a per-call result. Old and new calls
can therefore coexist during transition and reversal. Until convergence, old
calls can still expose global values. Keep other fields, padding, compat
conversion/truncation, copy errors, host behavior and proc output unchanged.
No new ABI, client protocol, migration, pool feature or coordinated fleet
upgrade. No second Linux implementation, duplicate OS patch, scheduler port,
6.18 or 6.12.48 work. Keep the prior Linux source and OS generation recoverable.

## Admission and sequencing

The saved OS base is an ancestor of the selected staging tip, not the base to
land on. The lead's read-only `ls-remote` against canonical upstream confirmed
that staging matched the cached tip at selection. This is a point-in-time
check, not authorization to write or a substitute for checking again before
delivery. Do not select the distinct local branch. The intervening changes do
not overlap the 19 transfer paths or change the Linux catalog, recipes, lock
or three source-process docs.
They **do** affect the development environment, manager tests, livepatch
fixtures, result validation and transition timing. Recheck ancestry, preimages,
tool and check inputs on the exact selected base; repeat on any base change.
Do not inherit previous test results. Keep exact local comparisons, receipts,
unpublished recovery objects, machine details and logs out of tracked files.

Use only a successfully registered successor worktree on the exact agreed
revision, with a matching branch, clean index/tree, no pending Git operation,
conflicting writer, lock or synchronization. No predecessor writes. Require
the declared Ruby/Overcommit environment and active normal hooks, including
successful child exits. Stop on dispatcher, dependency, trust or hook drift;
no bypass, shared hook replacement or trust edits. Resolve admission first.

The transfer gets the first exclusive OS window. Other owners may inspect or
prepare disjoint work independently; serialize application, staging, hooks,
commits, clean-tree comparisons and any common generated outputs. Use new
private per-attempt outputs. Reconfirm ownership and preimages each time.
Keep one logical change per commit, real authorship and provenance, and fold
caused repairs into the owner before final review. No automatic ref movement,
remote operations, cache writes, publication, upload, integration, rollout,
global selector or service-default changes or repetition of cache-access work.

## C, D, E — settled transfer package (implementer1)

Independent of the archive consumer, wrapper and their documentation. After
admission and explicit import approval, recheck the saved digest, sole
prerequisite, head, complete objects and linear parents. Import objects only,
without installing refs. Replay each delta in order directly on the selected
base (`git cherry-pick --no-commit`, inspect, ordinary `git commit -F` with
original author and message provenance). Do not fast-forward the old branch,
merge, or rely on cherry-pick alone to run commit hooks. Stop for unexpected
edits, conflict, empty change or hook failure; preserve the current state.

| Change | Build 1, exact contiguous transition | Constraint |
| --- | --- | --- |
| C | 6.12.122 native → .1 | `v2`, no predecessor; add page navigation |
| D | 6.12.113 .7 → .8 | `retained-113`; preserve both .1 identities and .2–.7. Canonical qualified depth is only five. |
| E | 6.12.120 .1 → .2 | `retained-113`; .1 itself is unqualified. |

Each owns only `os/livepatches/batches/<version>/<ordinal>/` with `default.nix`,
`series.nix`, `fixes/container-sysinfo-loadavg.nix`,
`patches/sysinfo-use-container-loadavg.patch`, `qualification/default.nix`, and
the corresponding `docs/os/livepatches/<version>.md`; only C owns `mkdocs.yml`.
Compare range-diff, individual deltas and complete result, including blob IDs
and modes (7 + 6 + 6 paths). Do not edit earlier batches, their policy,
compatibility declarations, manager, harness or other navigation.

Require canonical unmodified `git format-patch` bytes of the Linux commit in
all three, identical SHA-256, Git blob and stable patch ID, clean application
with zero fuzz on each pinned tree and matching producer input. Check ordered
ownership, provenance, coverage links and predecessor lineage. One non-CVE fix,
payload revision 1, additive `replace=0`, expected `vmlinux:do_sysinfo`; verify
actual emitted callers and framework changes separately. No new fix oracle
or manifest for empty `oracleIds`; the product comparison below is separate.
Keep release aging, generic profiles and every inherited oracle. Record source
inclusion only, **unqualified**, with no new activation or depth claim.

Quick gate: evaluate the normalizer/producer tests in
`os/packages/livepatch-module/tests/eval.nix`, compare actual configured
`boot.kernelPackage`, lineage, target and producer identities in both ZFS modes
against the base (prior members unchanged), validate pages and run the focused
`checks.x86_64-linux.livepatch-qualification` including manager/fixture checks.
Inspect the dry graph first; unexpected kernel, kpatch or module realization
is a stop. On a clean committed source run `tools/livepatch/discover.sh` with
`--plan`, `--matrix` and repeated `--kernel-version` for the three exact bases.
Reconcile all sets/members/rows; 11 producers and 43 rows is a cross-check,
not an override, a pass or a limit on wider shared-input CI selection.

### Settled follow-up: real retained consumers (implementer1)

Ordinary matching configurations **should** attempt the entire configured
stack at boot, including C/D/E. Keep `enable=true`, `loadOnBoot=true` and
`loadOnSwitch=false`; do not change selection, hooks, manager, discovery,
qualification or test activation policy. Qualification and rollout approval
are separate from what those defaults attempt. The release pages should make
that distinction: keeping loading manual during a hold or isolated test is
an explicit override, not an automatic eligibility gate. Correct only actual
contrary wording there. No activation, deployment or new qualified depth.

After the lead releases the OS writer, change only the existing
`tests/kernel-specific/{6.12.113,6.12.120}/kernel-consumers.nix` and
`ci-kernel-inputs.nix` fixtures as needed. This is disjoint from .123.
Normalize the seven- and one-member prefixes independently under the same
builder and target. Compare them to the beginning of each normalized full
catalog; use the **real** .8 and .2 rather than appending synthetic duplicates.
Require exact ordered releases, unchanged predecessor identity and ancestry,
actual configured batches and manager variants. Keep the .113 changed-builder
rejection, both root identities where applicable, accepted-boot and external
ZFS exclusions; only the new canonical module extends each stack. Match CI
manager order and names to the corresponding exported producers, preserving
prior identity projections; .120 must now have two one-variant batches.

Quick gate: force the affected `tools/test-kernel-consumers.nix` checks in
both ZFS modes and `tools/test-ci-kernel-inputs.nix` identities, not just
attribute names. Check prior producer identities against staging and current
C/D/E derivation and output paths against the admitted module builds. Record
revision, commands, results and any pre-existing failures. No new harness or
runtime campaign; fixture edits do not authorize any operation on a host.

## B — sole 6.12.123 build (implementer0)

**Settled correction, 2026-12-23.** The user explicitly permits replacing
the unused original .123, not retaining two variants. Keep the **entire** v3
definition previously tested as r2, in the required slot 1. This changes what
an ordinary stable or version-only selection builds, not the selector API,
ABI version or default revision. Release for application requires the parity
check below and the lead's exclusive writer window after the fixture work.
If the unused premise is contradicted by a consumer or rollback dependency,
stop. Never apply this to shipped kernels, earlier stacks or published refs.

Preparation needs lead acceptance of the verified Linux archive and selected
lock binding from implementer2. The consumer does not call the wrapper or
depend on C/D/E. Do not wait for live publication to prepare local code, or
substitute a temporary pin. Respect the separate OS application window.

* In `os/packages/linux/catalog/6.12.123.nix` keep only `builds."1"`, recipe
  `v3`, Linux `22b531a15b21fb6631fecb059e1684163570d626`, archive flat hash
  `sha256-p06jOZ1PGSf9/0kCUGW2AKNmwRcN3WFkjYQWH9lBYgo=`. Preserve
  `dateAdded`, configuration, features, empty kernel patch list, ZFS rev/hash
  and `zfs235-free-account.patch`. No selector, alias, lock or Linux changes.
  Do not add a fallback or map stale explicit revision 2 to revision 1.
* Resolve the system nixpkgs pair through `flake.lock` root → inputs.nixpkgs
  → locked, not a literal node name, the original v2 pin or ambient packages. Match
  the archive tool pin. Require the independent unpacked source NAR hash,
  evaluated `nixpkgsSource` path hash and lock `narHash` to agree. Missing
  local proof is a gap, not permission to fetch. On drift stop and recheck
  tools, export, pin, review and affected qualifications.
* In `os/packages/linux/recipes/v3/` supply `environment.nix`, `policy.json`
  and `source.nix`. Preserve v2's isolated native platform and policy semantics
  without importing v2, so it may retire independently. Protect all the same
  shared sources plus the v3 source function. Leave every existing recipe and
  protected blob/mode untouched. In `packages.nix` only for v3, inject the
  selected package set's recipe-local `fetchurl` replacement and a non-network
  logical `url` into `makeKernel`. Do not edit the shared `default.nix`.
* Validate the definition and call agree, including full lowercase 40-hex
  commit, canonical SHA-256 SRI and exact `linux-<rev>-git-archive-v1.tar.gz`
  name. Enforce v3 pins in `available-kernels.nix` and
  `tools/kernel-entry-check.py`; leave old formats valid. Return a substitutable
  single-output, flat SHA-256 fixed-output derivation. If executed locally the
  builder identifies the missing pin and how to restore the verified file,
  then fails. No GitHub retry, alternate download, mutable mirror, bare store
  string, evaluation-time archive import or implicit fallback. Keep a real
  derivation for version metadata. A changed path can change RANDSTRUCT;
  rebuild modules instead of assuming ABI equivalence from the release string.

* Follow the .122 precedent in `tools/kernel-entry-check.py` for **only**
  `.123`, both revision sets exactly `{1}`. Require regular 100644 catalog
  blobs `23921f27bca569ddf809e1428de81b3d33789f76` →
  `951b63e98d92a805baf8fc8f7fa9f7ae911e03a5` and exact evaluated old/new
  recipe, Linux rev/hash and nixpkgs pair, otherwise equal normalized fields.
  Keep the original date, all existing source/blob/mode and new recipe checks,
  **no** removed paths (the GCC patch exception remains .122-only). Reject
  reverse, near-miss, changed source, extra sibling in that transition and
  revision removal. No generic switch, age test or bypass.

Own focused tests in `tools/test-kernel-entry-check.py`,
`tools/test-kernel-{builds,consumers}.nix`, `tools/test-ci-kernel-inputs.nix`
and `tools/kernel_retention_tests/` as needed, not retention or CI policy.
Cover malformed pins, noncanonical padding, wrong name/hash/rev, missing or
mutated protected inputs, retirement without v2 and preservation of old builds.
Check staged catalog with `python3 tools/kernel-entry-check.py check --as-of
"$(date -u +%F)" --base "$(git rev-parse HEAD)" --index`. Format changed Nix,
run those tests and repeat the checker with `--base <staging SHA> --tree
<final SHA>`. Force `v3Checks` independently of unrelated aggregate failures:
compare plain, stable and explicit r1 selections in both modes, not a former
inequality with plain. Require `.#lib.kernelBuilds` to contain exactly one
6.12.123 pair and missing r2 to fail; no corresponding r2 CI output. Confirm
`ci-toplevel-kernel-6_12_123` aliases `-r1` built-in; inspect `-r1-external-zfs`
separately. Check the actual configured kernel, not just output names. Preserve
unstable, other retained builds and prior producers against staging, and C/D/E
against the admitted module plans. Distinguish a pre-existing failing fixture
from an untested assertion; report both, do not call the whole suite green.

Before applying and on the final head compare v3 slot 1 with the admitted
v3 slot 2 from `d027b8c0` **per ZFS mode**: selected pin/package set, source,
configured kernel (including `out` and `dev`) and paired ZFS derivation and
output paths. A metadata-only slot change should permit reuse, not prove it.
On drift stop and identify the changed input; don't restart or silently reuse.
Do not infer a matching system closure. Prove the selected kernel depends on
the expected source. Match its output to `nix-store --print-fixed-path sha256` for the
exact flat hash and basename, nonrecursive `--add-fixed` result and verified
local artifact. Use an approved isolated store route or exact local preload;
do not infer availability in a different store. Realize **only** the selected
`boot.kernelPackage.src`; check regular non-executable bytes, size, hash, empty
references and singleton closure. Reuse the verified local preload and root
on exact equality. A warm hit proves neither cold availability
nor signature. Test missing-pin failure and exact recovery in isolation only.

## W — settled source client and tests (implementer2)

Recheck and reuse the retained `tools/kernel-source` and
`tools/test-kernel-source.py` only. Compare exact preimages, modes and diff;
report any adjustment. No server, grant, workflow, catalog or automatic hook.
Independent of B through the following file contract:

* `prepare --repo <repo> --rev <full-commit> --output <new-directory>` is
  local only. Use complete Git objects, isolated configuration and attributes,
  no replacements, lazy retrieval, gitlinks, export transformations or dirty
  checkout bytes. Use root-lock Git and GNU gzip, UTC and C locale. Two
  independent `git -c tar.umask=0002 archive --format=tar --prefix=linux-<rev>/
  <rev>` exports compressed with `gzip -n -9` must match each other and the
  committed tree (commit/time, paths, single root, types, modes, link targets
  and contents). Reject partial output. Keep the local file and tools rooted.
* The `git-archive-v1` receipt binds rev/tree, exact name, size, flat SRI and
  hex, logical fixed store path, file NAR hash and size, nixpkgs pair and tool
  identities. Those three hash domains are distinct. Revalidate the retained
  proof and roots, not another full export by default. A private store is not
  the publisher's store. Receipt data is neither executable nor authority.
* `publish --receipt <file> --version 6.12.123 --build 1 --class candidate`
  and separate `--class release` are **interfaces only**. Require approved
  reviewed code and independent exact tuple, receipt-byte digest and class
  approval. Require strict JSON types before value comparison: `build` must
  be integer `1`, not `true`, `1.0`, `"1"` or `2`. Restrict CLI choices to 1,
  update refusal tests and both class profile expectations to r1; no approval
  or profile reuse. Do not change `prepare`, receipt bytes or the source name.
  Validate local file, roots and singleton closure again. Serialize
  cooperating writers, exclude competing writers/collection and check capacity.
  Use one pinned strict noninteractive SSH configuration, identity and host
  for both single-path copy and generation operation; no ambient agent,
  forwarding or reused socket. No caller-supplied target, command or reference.
* Derive class-specific names. Set an absent profile only for verified bytes;
  an exact match is a read, not renewal. Stop on conflict, ambiguous copy/set,
  broken link or expiry. Reconcile actual path, generation, root and expiry
  before retry. Copied is not rooted; rooted is not verified. Require explicit
  expected signature over the path fingerprint, matching NAR identity and
  public bytes. Keep candidate rooted through separately approved promotion.
  Track actual expiry/renewal (candidate 90 days, release staging profile 365)
  independently of catalog retention. Preserve independent exact bytes and
  rollback roots. Restore identically or use a new reviewed build, never repin.

Quick gate: isolated `python3 tools/test-kernel-source.py`, syntax, help and
diff checks, using existing pinned inputs and synthetic peers only. Exercise
commit vs checkout, file/link modes, deterministic export, malformed receipts,
wrong tuple, SSH policy, copy-before-set, exact no-op, interruption/conflict,
expiry and bad signature/NAR. Identify missing coverage; mocks cannot prove
two-leg transport, GC survival or substitution. Do not contact a live peer.

## Process docs — settled boundary (implementer4)

Reconcile only `docs/os/kernel-updates.md`, `docs/os/binary-cache.md` and
`skills/update-kernel/SKILL.md`, plus only the numbered-page boot wording
clarified above if needed. No navigation changes. Preparation
can proceed independently; acceptance requires command/flag and fact comparison
with the actual W and B changes. Show a short command-first route and align
the publisher, approval, profile, explicit selector and both output examples
with .123 r1. Stable, version-only and explicit r1 select the new build; no
old .123 rollback selector. Distinguish the explicitly approved, proven-unused
catalog correction from adding a revision for any retained construction.
Preserve retained URL-based recipes and Linux publication
policy. Explain v3 offline preparation, independent publisher
authority, the two classes, source-only validation, missing-pin diagnosis,
signed cold proof, renewal and exact recovery. Do not imply CI publishes its
own prerequisite. Keep all examples generic and free of private run evidence.
Check links, anchors, skill metadata and `quick_validate.py`, CLI help and
safe examples; lead checks user-facing prose before commit. Serialize strict
MkDocs/`make doc` output with C/D/E and rerun on the combined head.

## Successor history and writer order

Only the unmerged successor OS range may be reconstructed. Lead sequences one
writer at a time; owners supply the changes above, a single designated history
owner assembles them. After the fixture window record the exact clean tip and
preserve a dated local backup ref. Use an isolated topic worktree with normal
hooks. Account for each old commit, prove any history-only regrouping by tree
equality first, then compare the intended deltas and final tree. Fold fixture
and release-page corrections into the respective D/E or C owners, the publisher
tuple and tests into W, the **direct** v2 → v3 r1 change and tests into B, and
the guide into its docs owner. Update changed logical versions, messages and
history with accurate provenance. The staged hook compares against HEAD, so
construct B on its pre-B catalog parent: never land a temporary r2 followed by
a deletion or teach the checker to permit that deletion. Return the exact
reviewable series to the registered successor, preserve all other branches and
roots, verify range-diff, allowed paths, clean state and ordinary hook results.
On unexpected divergence stop with the backup and work intact. No migrations.

## Q — local artifacts and focused smoke (implementer3)

**Settled route, not a launch authorization.** Keep the admitted built-in
kernel build and module-only C, E, D work separate from the VM. Use ordinary
repository targets. Reuse earlier artifacts only for matching derivations,
inputs and outputs, preserving their actual build provenance. A kernel build
is not an entire CI toplevel. Inspect realized image, development outputs and
module identities. Do not start an external-mode compile or wider campaign for
this smoke. Keep both modes in the evaluation checks.

Before runtime: exact clean registered heads, range and migration inventory,
hooks, affected quick results, comparison capture, final independent review and
lead release. Recheck lock, local inputs, recursive dry plans, capacity,
isolation, job limits and monitoring. Keep private unique paths and roots;
stop unexpected kernel, bootstrap or kpatch builds. Do not edit the harness,
shared configuration or persistent VM disks.

Use the existing **direct** `kernel/loadavg` JSON route. The `testsMetaOne`
registry selects a 6.18.49 wrapper, whereas `testJson` resolves the suite file
directly. Its common machine enables unstable, so export `VPSADMINOS_CONFIG`
as the absolute path of a disposable module forcing `boot.kernelVersion =
"6.12.123"`, `boot.kernelBuildRevision = 1`, `boot.zfsBuiltin = true` and,
for this native-only guest, `services.live-patches.enable = false` (each with
`lib.mkForce`). No change to ordinary boot. Use a fresh private `$SMOKE`.
From the reviewed OS root, plan and then root only these targets:

```sh
nix-build ./test-runner/nix/evaluate-tests.nix --arg repoRoot "$PWD" \
  --argstr system x86_64-linux --argstr mode testJson \
  --argstr testPath kernel/loadavg --out-link "$SMOKE/loadavg.json"
nix build .#packages.x86_64-linux.test-runner --out-link "$SMOKE/runner"
```

Check the selected kernel before realization. Inspect the JSON before launch:
only `loadavg`, `machines.cgv2.kernel` exactly the reviewed built-in output's
`bzImage`, and matching test initrd and toplevel. No 6.18 target. Launch only
that JSON after the runtime release:

```sh
TEST_PATH=kernel/loadavg TEST_JOBS=1 "$SMOKE/runner/bin/test-json-runner" \
  "$SMOKE/loadavg.json" "$SMOKE/state"
```

Match actual osvm direct launch `KERNEL:`/`INITRD:` and system evidence to
those inputs and a successful guest boot. Selector, `uname` or a requested path
alone is not identity. If ambiguous or the plan diverges, stop and report.

Run the one stock script intact. Require the loaded container's three loads
to agree with its own stable `/proc/loadavg` through native and compat
`sysinfo`, a low idle sibling while host global load rises, and host syscall
values matching host proc. Equal or all-zero samples alone do not distinguish
the bug. Record the actual assertions and any failures, including unrelated
6.18-specific expectations; never relabel a failed suite as a pass. This is a
local product smoke only, not older-boot, activation or fleet qualification.

### Future qualification only (not part of this smoke)

1. **Native delivery.** Separately qualify both revisioned CI targets
   `ci-toplevel-kernel-6_12_123-r1` and `-r1-external-zfs`, including actual
   closures, ABI, modules, booted generations and ZFS operation. Recheck host,
   native/compat, nested and untracked behavior. For old calls and reversals
   use raw snapshots, not a retry-until-equal probe: bracket with proc reads,
   require low five bits zero, then use `x = (raw >> 5) + 10` and compare
   `x >> 11` and two-digit `((x & 2047) * 100) >> 11` with proc. Retry only
   straddled updates within a bound. Expect the old global behavior on reversal.
2. **Artifact and stack.** For each exact target/configuration use the same
   clean OS head, lock, plan and matrix throughout `tools/livepatch/` discovery,
   `capture.sh`, `verify.sh` and `run-profile.sh`. Capture once per producer;
   reverify bytes and membership before and after each row. Check source/dev,
   `vmlinux`, config, `Module.symvers`, compiler, kpatch, built-ins and ZFS mode,
   deriver, requisites, module hashes, vermagic/signature, manifest and inspection.
   Trace actual native/compat callers, clones/inlining, imported helper and
   relocations, function positions, generated release code, callbacks and
   states. Extra, ambiguous or missing closure or predecessor overlap blocks
   admission; do not relax validation. Distinct targets require distinct proof.
   Require ordinary affected workloads plus lifecycle, busy, release-aged and
   failure/recovery rows on real AMD and Intel/KVM and every inherited targeted
   row for full qualification. Verify progress through forward and newest-first
   reverse, each exposed oracle, refusal, cleanup and absence of fatal noise.
   Require one validated semantic result per planned row, no missing or duplicate
   results. A shortened dwell or subset stays partial even if every test passes.
3. **Older boot is separate.** Reconstruct each intended immutable older
   boot/userspace and exact healthy contiguous prefix in isolation. For .113
   evaluate the canonical and accepted .1 paths separately through .6 and .7;
   for .120 do not skip .1. Names or release strings do not prove the loaded
   bytes, generation or ABI. Missing artifacts or unsupported predecessors
   block that compatibility claim, not unrelated native work. Retain the
   managing generation, switch to final configuration with `loadOnSwitch=false`
   and verify recognition, unchanged stack and booted module-tree links. Load
   only the next tip through the manager. Require `enabled=1`, `transition=0`,
   `replace=0`, correct release, health and product behavior. Unload only that
   tip and verify predecessor health and oracles. On unknown identity, timeout
   or partial state, stop and inspect status/blockers; do not force, skip,
   restart workloads or assume configuration rollback unloaded anything.

### Remaining delivery gates (outside the current window)

Keep preparation, local product checks, livepatch qualification and delivery
distinct. A local preload or signed readback alone is not cold substitution.
Before a future consumer push could trigger builds, require separately approved
transport and root/GC trials, candidate publication, then independent clean-store
copy and realization of the actual selected source with only the intended signed
substituter, no fallback/builders and no preexisting output. Require evidence
of substitution, signature, NAR and flat-file checks and missing-pin recovery.
Recheck remote bases, immutable Linux version-ref and catalog correspondence,
workflow scope, capacity, full applicable CI and approval at their respective
release gates. None is granted here. If ever selected for deployment, the
patched native kernel needs a reboot. Keep the prior OS generations with
their paired modules and roots for rollback, not a second .123 selector.
Never infer live compatibility or rollout authority from an isolated boot,
successful transfer or passing subset.

## R — recurring native loadavg coverage (settled, December 24)

**Correction:** §R2 supersedes the force, native-only requirement and
unchanged livepatch eligibility below. Keep the shared selection and checks.

One OS test package, one implementer assigned by the lead, from clean
`8ecc1f99fac4244b232b46e25ecac79f23668690`. Ready for the next exclusive
OS writer window. This replaces Q's one-off selection for future runs. The
backport makes the whole shared ABI regression applicable to stable: Q's
stock native run passed 166/166 in 2,172 s on the exact built-in image. It
did not prove CI selection. There is no separate 6.18-only loadavg assertion.
Keep unstable coverage via the existing workflow selector, not another VM.

* Move `kernel/loadavg` from `tests/kernel-specific/6.18.49/default.nix`
  to the ordinary shared list in `tests/all-tests.nix`; delete only that
  release's `suite/kernel/loadavg.nix` wrapper. Keep the same ID and `ci` tag.
  `testsMetaAll` uses the registry; `testJson` and `testBatch` prefer the
  direct shared file. Both have to agree even after the 6.18 owner retires.
* In `tests/suite/kernel/vpsadminos/common.nix` make the existing unstable
  opt-in conditional for `mkMachine` (e.g. `preferUnstable ? true` and
  `system.vpsadminos.enableUnstable = lib.mkIf preferUnstable true;`). Keep
  existing callers unchanged. Only `tests/suite/kernel/loadavg.nix` passes
  false: **omit** that setting, don't force stable. The OS defaults then
  resolve the catalog's stable build in normal `ci`, and `os/configs/unstable.nix`
  still selects unstable for `ci-unstable` and `snajpa-6.18`. No kernel literal,
  revision override, environment sniffing, workflow or global policy change.
* In that standalone `cgv2` extra module import `loadavg.machineConfig` and
  set `services.live-patches.enable = lib.mkForce false` to test native code,
  not an applied fix. Do not edit the imported fixture (also used by the
  umbrella), scripts, probes, timeouts, resources or jobs. Keep cost 20: same
  calibrated parent, no new comparable CI timing; Q is one local observation.
  Explain the selection locally; no new general docs, registration or harness.

The force (priority 50) beats the regression overlay's `mkOverride 60 true`.
Disabling **loading** alone would not exclude it. `genericBuildEnable`
requires `cfg.enable` to export `system.build.livePatchModules`; without that
attribute the overlay's `targetCandidate` is false and it cannot install the
sentinel. Thus the registry should retain `excluded/configuration-bypassed`
for captured stacks, including .48. No separate exclusion or compatibility
edit. If evaluation disagrees stop and return the evidence, don't skip a gate.

**Quick acceptance.** Use the locked inputs offline, no builds/IFD or ambient
diagnostic overrides. Capture base before editing; repeat on the clean commit.
Check formatting, normal hooks, diff and history. Compare sorted parent and
effective `ci` script inventories from `test-runner/nix/evaluate-tests.nix`
`testsMetaAll` with default settings, `tests/test-configs/ci.nix` and that
config plus workflow `VPSADMINOS_CONFIG=$PWD/os/configs/unstable.nix`.
Project tags and script names without forcing unrelated closures. At base all
three have 171 parent keys (SHA-256 of `builtins.toJSON (builtins.attrNames
meta)` is `190993b312b09a26c9a524208092183295a6d83c884a1d756667c4108dfebcf6`).
Expect identical inventories, a single `kernel/loadavg#loadavg`, unchanged
umbrella/other shared-machine selections and no entry in ONLY lists. Check
source ownership too: `lib.unique` can hide duplicate registrations.

For all three settings compare registry JSON (`flake.tests` or configured
`lib.testFramework.mkTests`) with direct `testJson` and its single-request
`testBatch` reference. Inspect evaluated JSON text/derivation inputs, not just
metadata. Require one cgv2, intact script bytes and native-only guest. Match
`machines.cgv2.kernel` to the actual catalog-selected built-in package's
`bzImage` (stable r1 source `22b531a1…`, Q output `bhmxbx78…`; separately
match unstable). Record initrd, system and any differences from Q. Compare
base/final `testsMetaOne` labels with the real livepatch regression overlay
and `tests/test-configs/livepatch-regression.nix` for each retained target;
check no sentinel, no change to eligibility or eligible selection. Use bounded
evaluation fixtures if needed, labeled as such, never claim capture/qualification.

**After final review and lead release**, run only the ordinary configured
`-t ci 'kernel/loadavg'` parent with one job, no overrides, stock prebuild,
private state and monitoring (~36 min). Check dry plan, cache, roots, exact
boot inputs and all assertions as in Q. Stop unexpected kernel/kpatch builds.
Reuse Q only for proven identical inputs and its actual scope, not as CI on
the new head. No second unstable run by default. No migration, node update,
publication or deployment; revert the isolated test change to recover prior
selection. `tests/all-tests.nix` is a shared livepatch CI trigger; preserve
the existing separate delivery gates and report any untested scope.

## S — Warm the ordinary Linux source (archive route withdrawn; see §T)

Supersedes W, the v3 parts of B and their acceptance/publication gates.
Keep Linux `22b531a15b21fb6631fecb059e1684163570d626`, C/D/E, sole
patched 6.12.123 slot 1, §R including its native-only fixture, existing
selectors, ordinary boot loading and switch policy. **No new recipe, tool,
workflow, grant or fallback flag.** The unchanged v2 `fetchurl` already
requests a substitutable fixed output. Warm that exact file, not a local
export, unpacked tree, differently named prefetch or whole kernel. A normal
miss runs the existing hash-checked fetch, retries and all. A bad signature,
path or content is not a successful warm or a reason to change trust/pins.

**Ready without bytes — proposed allocation, lead sequences writers.**

* **S1, implementer1, history/assembly.** After R releases the index, verify
  clean `004802f38`, base and absence of conflicting work. Make a dated local
  recovery ref; prepare isolated topic `2026-12-24-sysinfo-loadavg-backport-s`
  at `0651c68e9` (C/D/E already present on `71a6ab2c`). Check its tree
  against the pre-wrapper tree, not a reverse-engineered partial revert.
  Omit `f282df89a` outright and replace `284bbeea6` and `8ecc1f99f` with
  S2 and S3. This removes `tools/{kernel-source,test-kernel-source.py}`,
  `recipes/v3/` and all their glue by construction. Keep `available-kernels.nix`,
  `packages.nix`, `tools/test-kernel-builds.nix` and retention tests at base.
  No other build used v3. Do not deliver or test the scratch original slot
  as patched. Apply S2 first, S3 next, then replay `004802f38` patch unchanged
  **after** the native fix. Use normal hooks, preserve attribution and advance
  revised logical owners' patch history, no intermediate pin or undo commits.
  Check range/tree, no migrations, stale references or unrelated edits; return
  exact final commits to the clean registered branch only when complete.
* **S2, implementer0, replacement + checker.** Work as a private patch off
  `0651c68e9`, not in S1's index. Only `os/packages/linux/catalog/6.12.123.nix`,
  `tools/kernel-entry-check.py` and `tools/test-kernel-entry-check.py`.
  Base `compare` rejects **any** surviving build change except the unrelated
  `.122` GCC move. Keep one exact one-way `.123` v2→v2 transition and focused
  positive/negative tests. Bind old and final regular catalog blobs/modes,
  only keys `{"1"}` either side, old and new normalized values (only Linux
  rev, flat archive hash and selected system nixpkgs pair differ). Preserve
  date, ZFS, patch/config, recipe/blob checks and `.122` behavior; no removed
  paths for `.123`. Reject other versions, second builds, wrong preimage,
  tampering, reverse or later repins. No generic exception. Prepare the diff
  and negative cases now; **final values, positive check and commit wait for
  genuine archive bytes**. Keep candidate lock-derived `1fbe61b5…` pair,
  verify root edge, unpacked hash and selected tree, no lock edit. Check
  exact base→index/tree, entry unit and retention suites and both ZFS modes.
* **S3, implementer4, independent private docs patch** off the same tree:
  `docs/os/{kernel-updates,binary-cache}.md`, `skills/update-kernel/SKILL.md`
  only. Keep the command-first guide: publish/verify a preparation ref if
  needed, prefetch exact GitHub URL flat, pin and evaluate actual `src`,
  realize/root only it, warm/read back where authorized, then ordinary
  dry-run, local toplevel or producer, validation and focused VM. Put cache
  trust, hit/miss, retention and recovery in binary-cache; link from guide,
  short skill pointer. Keep release-ref, immutable builds/unused exception,
  old generations and rollback instructions. No v3/receipt scheme, temporary
  incident or credentials. Verify examples, links, skill validation and strict
  docs; lead writing pass and S1 hook/commit window. No archive dependency.

Keep previous roots and backups for recovery; no database, protocol, fleet,
deployment or state transition. Retain shipped builds, old boot and livepatch
generations; never roll back by repinning a retained slot. Each owner returns
exact revisions/patch, file inventory, checks/results and gaps to the lead.

**Pin gate — blocked on the actual GitHub gzip, not a Linux push.** On
December 24 the canonical remote advertised the exact Linux commit on
`2026-12-22-sysinfo-loadavg-backport`; `vpsadminos-6.12.123` still pointed
to its `3a5b415a…` parent. Do not move it. At 08:12 and 08:17 UTC ordinary
GETs of `https://github.com/vpsfreecz/linux/archive/<fullsha>.tar.gz`
redirected to codeload and returned 429 without bytes. HEAD success is not
an archive. Stop here. Lead coordinates one fetch owner after service
recovery, or obtains an already preserved, traceable copy of those same
GitHub bytes. No concurrent retries, route changes, local `git archive`,
v3 hash, provisional pin or speculative branch push. Record the URL, SHA,
size, flat SHA-256 SRI and private artifact location; check gzip, tree
prefix and `kernel/sys.c` against the reviewed commit before releasing S2.
Recheck remote refs and follow the existing immutable release-ref procedure
before integration; a different release name requires explicit approval.

**Source and cache contract (S3 and subsequent operator checks).**

1. Use the existing `packages.nix` URL and `default.nix` retry policy. The
   selected nixpkgs `fetchurl` defaults to the URL basename `<fullsha>.tar.gz`
   and flat output; `preferLocalBuild` does not disable substitution. Verify
   the actual evaluated `boot.kernelPackage.src` derivation, name, URL, hash,
   flat mode and substitutability in **both** modes. Require one output path
   equal to `nix-store --print-fixed-path sha256 "$sri" "$name"`. Root only
   that source locally for the preparation step. Check regular non-executable
   bytes, size, `nix hash file`, empty references and singleton `nix-store -qR`.
   `nix hash path` identifies the NAR, not the catalog pin. Keep the local
   root and exact bytes until retention and recovery are verified.
2. Before first use, demonstrate a disposable direct regular-file profile,
   generation, GC root and survival in an isolated store, not production GC.
   With **separate publisher authorization** for the exact path and profile,
   use existing `nix-copy-closure --to push@cache.int.vpsadminos.org "$src"`
   then `ssh push@cache.int.vpsadminos.org sudo -n push-ci-generation
   "$profile" "$src"`. Use approved publisher identity and pinned host checks
   for both transports; never copy CI credentials or its unchecked SSH options.
   Reserve a safe single component `candidate-kernel-source-<version>-r<N>-<sha>`
   separate from workflow names. Check conflicts first; no overwrite. Avoid
   the GC window. Copy is not retention. Check remote hashes, generation,
   resolved `/nix/var/nix/profiles/ci-$profile-profile` and registered root.
   On partial failure reconcile actual state before any retry; keep valid roots.
3. Site configuration `31f08cd`, `cluster/org.vpsadminos/int.cache/config.nix`:
   daily GC ages generations then removes stale single-generation profiles
   by profile symlink mtime, normally 90 days, 365 for `staging-kernel-*`
   (separate staging approval). Recheck deployed policy and renewal dates;
   identical `--set` need not refresh the clock. Arrange continued coverage
   before expiry, including retained builds. No indefinite retention claim.
4. Reuse `.github/workflows/livepatch.yml`'s public comparison pattern on
   **the source only**. Fresh `nix path-info --store https://cache.vpsadminos.org
   --json --json-format 1` versus local: exact path, NAR hash and size, no
   references, expected named signature. Use `nix store verify` on that public
   store with contents, `--sigs-needed 1` and the documented key. A content-
   addressed path can satisfy Nix trust without signature proof; do not infer
   a cryptographically verified signature from exit status alone. Copy from
   public into a new empty local store and recheck path and flat bytes. Prove a
   **hit** independently: realize the evaluated source with no prior output,
   public cache only, no fallback, `--max-jobs 0 --builders ''`, no `--offline`.
   Require public copy logs and no source builder. A preload, dry plan or
   successful CI build alone is not that proof. A normal cold miss may fetch
   GitHub; never change the pin, disable trust or force cache-only behavior.

**Final gates and ownership.** After genuine pin admission and S1 assembly:

* S2 owner rechecks §B's still-applicable catalog, immutable retained inputs,
  selection, CI closure and checker cases on the clean head. Require stable,
  explicit and both mode selections of the sole r1, reject r2. S1 owner checks
  range, R patch equivalence, §R discovery, sentinel/eligibility and evaluated
  guest inputs; **replace Q's old path expectation** with the new built-in
  v2 output. S3 owner checks final docs and skill. Recheck affected focused
  gates and report any unchanged base fixture failure separately. Capture
  both comparisons for independent review of final range, history, no
  migrations and recovery. No qualification inherited just from matching uname.
* Lead sequences one reviewed product window (proposed implementer3). Prefer
  the exact CI-built substitute if available. Otherwise the changed .123
  derivation warrants a deliberate, recorded, monitored built-in build after
  cache, dry plan, inputs, space, roots and capacity checks. Match exact
  kernel, dev, paired ZFS and source paths. Reuse C/D/E only for proven
  identical inputs and outputs, not the old .123 run. Require one ordinary
  §R `-t ci 'kernel/loadavg'` native boot and all stock assertions tied to
  those exact inputs; use equivalent final workflow evidence if it establishes
  them. No forced Q harness, duplicate unstable run, second local ZFS compile
  or livepatch rollout. Stop unexpected work. Distinguish smoke from full CI.
* Prefer a verified independent warm **before** first consumers. The existing
  `kernels.yml` pushes selected closures and mode profiles including `drv.src`
  via `nix/flake/outputs.nix` build-input links only **after** successful
  builds. This retains a successful fetch for later builds, not the concurrent
  first wave. Superseding Q's hard cache-only gate, the lead may use the
  user-authorized OS feature workflow push on a genuine reviewed pin with
  ordinary miss/429 risk clearly identified if no prewarm is authorized.
  Recheck branch, bases, CI scope, pressure and monitor actual runs. No claim
  of prewarming without evidence. Workflow authorization is not authorization
  for manual cache mutation, Linux publication, integration or deployment.

## T — Bootstrap Linux from Git objects (settled December 24, 20:59 UTC)

**Stop §S's archive requests and pin gate.** The user rejects a dependency on
GitHub-generated Linux archives. Use `git-tar`: stock `fetchgit` plus **one
normal tar derivation** for the sole unused 6.12.123 r1 replacement. Leave
both livepatch consumers and retained policies untouched. Preserve §S's Linux
commit, C/D/E, R, immutable retained builds, review and product gates.
No cache-only builder, new publisher, service, workflow or trust setting.

**First CI gate (supersedes §S's optional warm).** Prepare this Linux source
from verified local Git objects. Before the first workflow push, prove a cold
client can substitute the exact tar from the warm cache as described below.
Neither step may depend on external Git or archive availability. **Stop before
manual cache publication; it is not authorized.** Ordinary double misses may
still use public Git. Keep the reviewed objects under a durable ref in a
complete approved clone with independent backup. Retained builds, nixpkgs and
ZFS stay as-is. No Linux ref change, merge or deployment is authorized.

**Why this boundary** (OS `0651c68e9`, locked nixpkgs `1fbe61b5…`):

* v1/v2 share the protected `os/packages/linux/default.nix` flat `fetchurl`
  and `packages.nix:136` GitHub archive URL. v2 supplies newer platform
  compatibility, not a second source route. Neither a checkout NAR nor our
  own gzip is that file. An immutable, independently retained internal HTTPS
  file could use plain `fetchurl` with a different URL and a flat digest, but
  needs an authorized publisher and recovery contract. The local org config
  `b67bf83d` (proxy, ISO, images, www, nix-serve) shows no such Linux service
  or general Git mirror. A binary cache is not a distfiles host.
* A direct tree saves one pack and CI would retain it. But the scalar builder
  in `os/modules/services/livepatches/default.nix:240` and numbered builder
  in `os/packages/livepatch-module/default.nix:171,194` require tar. A tree
  branch needs writable copies at both sites and a directory check instead of
  `require_file`; even a conditional edit of the latter violates `retained-113`
  policy for .113/.120. A fork or divergent `targetBuild.source` is worse.
* Keep one file for kernel, config, metadata, CI and both livepatch paths.
  `releaseTools.sourceTarball` expects Autoconf/`make dist` and Hydra output;
  `pkgs/top-level/make-tarball.nix` adds nixpkgs metadata and
  `nixos/lib/make-system-tarball.nix` adds closure registration. Reuse their
  deterministic tar conventions, not their layout or release machinery.

**Offline evidence, not a remote test.** Implementer2 :432 ran the locked
fetcher checkout via `file://` from the local bare clone, Git 2.56.1, full
`22b531a15b21fb6631fecb059e1684163570d626`, tree
`ab6d8f8d2e91d25771922145bced25d0677dd03b`. All 86,749 paths and modes
matched; no gitlinks or `.gitmodules`; checkout strips `.git`, no archive
export. `name = "source"`, no submodules, LFS, leaveDotGit, ref or transforms.
Recursive SHA-256 `sha256-UzAMrVkPgGahunRXXo0C4oI0+9OSNbEgD5rETRC37/0=`;
private recursive import, fixed-path calculation and evaluations of local
and `https://github.com/vpsfreecz/linux.git` derivations agreed on
`/nix/store/51n09vx97c2jsd9904fycda2r66hm7by-source` (different drvs;
1,508,145,552 NAR bytes, no references). Not a second checkout, tar build,
remote availability or cache proof. Do not use the old v3 gzip or its hash.

**Bounded packages** (private work from `0651c68e9`; lead released T1–3 only):

1. **T1, implementer2**: `os/packages/linux/{packages.nix,recipes/git-tar/}`
   and `tools/test-kernel-builds.nix`. Own v2-compatible environment bytes
   independently (retirement deletes a recipe directory with its last user),
   v2 policy plus protected source adapter. Only this recipe supplies the
   shared builder's source via its existing `fetchurl` argument; no global
   override. Use the selected pinned pkgs, canonical Git URL, full SHA and
   `sha256` as **recursive tree SRI** above. Use ordinary `runCommand`, not
   `runCommandLocal` or a second fixed output. Pack the canonical tree to a
   regular `.tar.gz` with one `linux-<rev>/` root, dotfiles, executable bits
   and symlink targets intact; GNU format, C name order, fixed time, numeric
   uid/gid 0, `--hard-dereference` for store deduplication, not symlink
   dereference, `gzip -n`, fail on pipeline errors. No store prefix in names.
2. **T2, implementer0**: §S2 files and negative tests; only change the exact
   authorized transition to v2 → git-tar with this tree pin and verified
   lock pair. No schema expansion. Positive comparison depends on T1. Check
   old/new blobs, recipe protection and retirement; retain all other guards.
3. **T3, implementer4**: revise the §S3 private files for this bootstrap,
   distinct hashes, normal recovery and publication evidence. **T4,
   implementer1**: §S1 history/assembly after accepted T1–3, then unchanged R.
   Require retained source/kernel/config/ZFS/livepatch drv and output parity
   against base, both modes, exact .123 source parity across consumers, CI
   links, checker/retention suites, docs and §R discovery. Lead gates fresh
   review and §S product window (implementer3), not a recycled v3 result.

**Source acceptance and recovery (T1).** Repeat from independently verified
objects using pinned checkout options, no host filters or partial clone fetch.
Check `nix hash path`, `kernel/sys.c`, links and modes; recursively import the
directory named `source` (`nix-store --add-fixed --recursive sha256`) and
root it. Compare against canonical evaluated tree output; **build the canonical
tar derivation** from that seed, not a local-URL variant. In isolated builds
with the tools present and no network or substitutes, force two actual packs,
compare bytes, verify gzip and single safe root and rehash the extracted tree.
Record tar drv/output, size, flat `nix hash file` for Linux delivery evidence,
NAR and references. The tar path is input-addressed, not the tree FOD.

Root both locally. `nix/flake/outputs.nix:184–230` links direct `drv.src`,
so successful kernel CI retains the **tar**, not its build-only tree, nor the
first wave. Keep the Git backup; repeat the seed and pack if both paths vanish.
If authorized, apply §S's profile, GC, trust and public readback checks to the
tar. Require the existing trusted signature on this ordinary output. In a
fresh empty store realize that exact source from the public cache alone,
fallback off, no builders or local jobs; require copy logs, matching NAR and
flat bytes, no Git or pack. Separately test a true miss via ordinary Git when
authorized. A tar miss with a tree hit only repacks; a double miss needs Git
or local recovery. Stop on mismatch; keep previous roots, never relax trust.

## R2 — let selected kernels load their patches (settled, December 24)

§R3 replaces the exact .48 exception below with an inclusive minimum.

User decisions from 22:02 UTC. One OS test writer (implementer1 on lead
release), from `5f25f4e2d`: in `tests/suite/kernel/loadavg.nix` restore
`extraConfig = loadavg.machineConfig;` directly. Remove the native-only
comment and wrapper, not `preferUnstable = false`. Correct the R commit
description if folding. Keep the script body byte-identical, including proc,
native and compat syscall assertions. No duplicate test or masking. Retain
the pre-edit tip for recovery; no deployment.

**Expected selection from source inspection, not runtime evidence:**

* Default/stable 6.12.123 (`22b531a1`) and named unstable 6.18.49 (`a770f508`)
  use `get_avenrun_fake` in `kernel/sys.c` natively. Neither has a matching
  batch. Leave the service enabled; no stack or readiness gate is needed.
* Ordinary `ci.nix` with `VPSADMINOS_CONFIG` selecting `boot.kernelVersion`
  6.12.113, .120 or .122 gets the default enabled, load-on-boot stack through
  .113.8, .120.2 or .122.1 respectively. Each tip includes the fix. CI's
  `livepatch-autoload-readiness.nix` checks tip uname and full active inventory
  after autoload. A kernel selector alone is not proof of loading.
* `livepatch-regression.nix` uses its own gate instead. For each matching
  complete plan/capture and configured target, expect the sentinel and
  `eligible/eligible`, **not** `excluded/configuration-bypassed`. Preserve
  producer, module, target and boot validation. Do not force mismatches in.
* **6.12.48 only** serves a non-container role. Its .1 stack fixes affinity
  and nfsd, not the global read in `5bbd15d9:kernel/sys.c:2826`. Make this
  script unavailable on that base, including captured .48.1. No .48.2:
  a historical-9e13 module would need toolchain, compatibility, transition
  and full-stack qualification, including revisiting the single-member
  `tests/kernel-specific/6.12.48/suite/upgrade/livepatch-6.12.48-from-9e13be53e3da.nix:197`.
  Even .1 activation is pending (`docs/os/livepatches/6.12.48.md:178`).

**Availability amendment (same owner).** No existing per-script kernel
condition. The exact-target compatibility registry acts only after capture;
neither change it nor treat an unsupported script as a failed boot gate.

* In `tests/make-test.nix:250,374–379` retain the effective guest
  `vpsadminos.config.boot.kernelVersion` privately alongside the direct VM's
  regression metadata; strip both from rendered machines. At :434–457 apply
  an optional `testScripts.<name>.whenKernel` function to a lazy map of direct
  vpsAdminOS machine names to base version strings, using the existing VM
  evaluation after overlays. No second evaluation, toplevel passthru, host
  queries, runtime `uname`, build or IFD. Missing predicate includes as before;
  no version lookup unless requested. Unknown or non-direct machine references,
  invalid predicates and non-boolean results are errors. Remove the function
  before serialization. False removes only this script; never fall back to
  `default`. Keep the parent with `{}` scripts if empty; omit generated
  regression labels then. Discovery and both JSON paths share this result.
* In `tests/suite/kernel/vpsadminos/loadavg.nix:105` set
  `whenKernel = { cgv2, ... }: builtins.compareVersions cgv2 "6.12.48" != 0;`.
  No minimum-version policy. This is the comparator behind pinned `lib.versionOlder`
  and `lib.versionAtLeast` (`lib/strings.nix:2018,2052`); use those directly
  for real ranges as in `nixos/tests/lvm2/thinpool.nix:33–34`. Document one
  range example and empty behavior near `docs/os/testing.md:685`.
  `tests/suite/kernel/vpsadminos.nix:7–10,27` reuses machine setup only;
  no umbrella loadavg script, no edit.
* `test-runner/lib/test-runner/test_script_list.rb:44–54` otherwise asks
  users to choose from zero scripts. Guard only empty `by_path` results
  before suffix handling: clear unavailable error for explicit parent or
  script, no VM. Add `test-runner/spec/test_runner/test_script_list_spec.rb`
  cases for both and zero expanded rows. Keep missing, single and ambiguous
  behavior for nonempty parents. No runner-side version selection.

**Checks.** Repeat §R's locked offline inventory and registry/direct/batch
checks (171 parents, 302 CI scripts, one `kernel/loadavg#loadavg`, exact
selected built-in image, unchanged assertions). Record changed system/boot
inputs. Check ordinary explicit versions' releases and readiness, then
`testsMetaOne` labels and effective eligible selection with the regression
config and overlay for all four targets. On .48 only, require the same parents
but exactly `kernel/loadavg#loadavg` absent before compatibility processing,
no eligible row, and empty registry/direct/batch script maps. Check mixed
scripts, false with lazy throwing body, unknown machine, invalid result and
numeric comparison (.48 vs .113) in bounded evaluation; compare unconditioned
output and run the focused Ruby spec and affected docs checks. Label fixtures;
metadata is not capture or VM evidence. After fresh review and lead release, run the stock
stable `-t ci 'kernel/loadavg'` once on the final §T image per §R (166 cases,
~36 min); retain separate affected-target captured CI gates and report gaps.

## R3 — loadavg starts at 6.12.113 inclusive (settled, December 25)

User decision, superseding only §R2's exact exception. On lead release,
implementer1 folds into registered OS tip `f28e08b73` (retain it for recovery;
correct the old commit subject and rationale). Two OS paths only:

* `tests/suite/kernel/vpsadminos/loadavg.nix:106`: use
  `whenKernel = { cgv2, ... }: pkgs.lib.versionAtLeast cgv2 "6.12.113";`.
  Compare the selected guest **base**, not the livepatch ordinal.
* `docs/os/testing.md:717–733`: the generic range example remains valid.
  Add the concrete loadavg minimum and explain that .113 requires its
  sysinfo livepatch. Eligibility alone does not establish a working fix.

Quick offline checks: evaluate the real predicate (.112 synthetic false,
.113 true) and compare §R2 metadata, direct and batch results. No current
catalog selection changes: 6.12.48 alone is below the floor (empty parent,
no eligible script in ordinary CI or captured .48.1). Keep .113/.120/.122
with stacks through .113.8/.120.2/.122.1 and native .123/6.18.49 selected.
Catalog .119 and .121 also compare true; neither has a registered sysinfo
stack, so do not claim qualification. Record boundary results, two-path
diff, hooks and focused docs checks. No framework, script body, runtime,
cache or deployment changes; existing review and longer CI gates stand.

## R4 — replay R3 before the first OS push (settled, December 25)

On lead release, implementer1 alone preserves clean R3
`984537867ec15a5f099a555e28d71d47b5f0d14c` under a recovery ref and privately
replays its seven commits from `71a6ab2c` onto staging
`187f7ac9159edce624ce6d04f33550e7036f2ace`. No new edits, merge commit or
published ref rewrite. Keep normal hooks. Require `range-diff`, identical
binary full-index patches per commit and overall, 44 feature paths, no
migrations or conflict markers. Isolated `merge-tree` predicts clean tree
`185f8f6e507408ae7a9b0e01c19506376f6bcaa8` (seven patch comparisons passed).
Stop on drift; preserve both tips. Dispatch requires current staging ancestry;
an old-base push would not prove this. Check the replay before return:

```sh
python3 tools/kernel-entry-check.py check --as-of "$(date -u +%F)" \
  --base 187f7ac9159edce624ce6d04f33550e7036f2ace --tree "$(git rev-parse HEAD)"
```

Upstream changed only the root and stable-container locks (`1fbe61b5` →
`a70507a5`) and osctl-exporter gems. Offline package evaluation with both
locks kept .123 build 1 pinned to `1fbe61b5`, both kernel modes, configs,
built-in ZFS and §T tar `abr0d9da…` → `zdbmpzdy…` unchanged. Receipts:
`/tmp/2026-12-23-sysinfo-loadavg-backport-resume.baseline.VySc1xJB/{compare.json,trees.txt}`.
Recheck actual final kernel and livepatch producer drv/output pairs; reuse
only exact matches. OS evaluation, guest and container userspace and runner
remain lock-sensitive. Recheck §R2/R3 CI projections on the final head:
stable .123, unstable 6.18.49, ordinary and captured .113/.120/.122 with
their tips, and .48 absence. Record boot/system differences, not closure or
runtime equivalence. No builds in replay.

Lead gates one feature push on targeted independent review of the final
range, R3 and changed inputs, unchanged staging and absent feature ref,
exact tar identity and §T signed readback/cold substitution. Ordinary misses
still repack from the pinned tree or recover via Git; mismatches stop.
Keep the final-head runtime and captured CI gates. No Linux ref or rollout.

### R4 recovery — project evidence versus CI status (December 25, 17:09 UTC)

**Accept the native focused check only.** At published R4
`9133eee31c980215d75ea66e51bf74e8d6942ac2`, stable run `51762877699` attempt 1,
job `160056463271`, verified artifact `17850637802` (digest in [state](state.md)):
`prebuild-20261225-3001188-fgmxx3/build.log` names exactly
`/nix/store/n26p240q73v02rzh7125ggm2l69vj9cb-os-test-kernel-loadavg.json.drv`.
Its only script, `kernel/loadavg#loadavg`, passed 166/166 without skips. The
`cgv2-log.log` launch matches the evaluated kernel, initrd, system
`i6kdyayk…26.11.git.9133eee`, squashfs `4c2kkwki…`, QEMU, 8 vCPUs and 8192 MiB.

To reproduce without builds, use a private copy of the exact Git-filtered
tree with the ignored `result/test-runner` link that `test-runner.sh` creates
before snapshotting. The runner's own `RepositorySource` comparison with
the commit returned `dirty: true`. Use that snapshot root, revision and
`TEST_RUNNER_SOURCE_INFO`, locked `a70507a5` nixpkgs, x86_64-linux,
`tests/test-configs/ci.nix`, no overrides and empty test arguments in
`test-runner/nix/evaluate-tests.nix` mode `testJson` (offline, IFD disabled).
This gives the exact prebuild drv above. The clean revision projection
differs only in system and squashfs; the earlier `26.11pre-git` projection
lacked runner metadata. The repository-source helper drv still differs:
this proves test inputs, not the contents or dirtiness of the remote checkout.
Evidence: `/tmp/2026-12-23-sysinfo-loadavg-backport-resume.R4-ident.dzLcRk7y/`
(`wrapped.nix`, `wrapped-identity.json`, `wrapped.json`, `git-direct.json`).
Retain the review, build and smoke results at their proven scope; no repeat
VM or kernel build for this discrepancy.

**Classify failures, not whole runs.** Under the user's 17:09 direction,
set aside only demonstrated unrelated transients for project assessment.
Keep the exact failing stage and logs, with evidence of an independent
external dependency or a matched control reproducing the same failure.
An unchanged test, another profile passing or a green retry alone is not
that evidence. Neither failed suite becomes a pass.

* Fedora: external metadata retrieval failed before Incus install in both
  stable (107/109) and ordinary .113.8 (80/83; artifact `17850009809`).
  Keep both results. No Fedora fix, chase or rerun for this initiative.
* The openSUSE post-mount failure remains unresolved. The passing sibling
  lacks matching image and boot evidence. A forward control is possible
  without pretending to recover the historical `latest` digest (below).
* Older fixture owner: for .113.8 ZFS, compare disk and guest startup logs
  under the same captured stack, fixture and runner conditions. `importing`
  before transfer does not locate a kernel fault. Native success is not a
  control. Without discriminating evidence leave it unresolved; no timeout
  increase. Affinity and the failed .120.2 AMD row need maintainer disposition;
  neither is classified as transient or covered by another test.

**Keep the two older gates independent.** Run `51762877521` attempt 1,
plan `17838744765` (verified SHA-256
`5c87942b64871299fd82693e46da1ed9c05aa2558f19a53e881fa115193833a1`):

1. `matrix.json` equals `full-matrix.json`: 52 dedicated rows, including
   9 for .48.1, 26 for .113.8, 9 for .120.2 and 8 for .122.1. Only 51 of
   52 envelopes yielded accepted results; the AMD receipt is missing. Require
   one validated result per planned row and successful closure in one attempt.
2. `affected-matrix.json` selects three ordinary suites, not .48.1. Require
   verified capture, actual boot and intact loadavg assertions on each.
   .113.8 passed loadavg 166/166 but failed its suite; .120.2 and .122.1
   were cancelled. Dedicated results cannot fill these gaps. Receipt closure
   does not depend on the separate fail-fast ordinary matrix.

### R4 functional completion — released December 25, 18:29 UTC

**Build the two missing guests, not the kernels.** This supersedes the
cache-only stopping point. Implementer3 owns the one aitherdev Nix daemon/KVM
slot for `6.12.120.2` then `6.12.122.1` (lead :684). Keep native and .113.8
focused passes; no other script in this package. Native `ci.yml` cannot set
the older overlay and even a filtered dispatch publishes a cache/profile
generation. The qualification workflow is not a focused functional runner.
Use the project's packaged `test-json-runner` as in Q, not either workflow.

* The 85/84 build plans are guest assembly, not Linux or kpatch compilation.
  Pinned nixpkgs `nixos/modules/system/boot/kernel.nix:281` aggregates an
  existing module tree; `os/modules/system/boot/stage-1.nix:14` selects and
  copies dependencies with `makeModulesClosure`; kernel notes use `objcopy`.
  Both `bzImage`s exist. The .120.1 predecessor is a signed substitution,
  not a new local producer. Stop on plan drift or unexpected compilation.
* Admission: 64 CPUs, about 62 GiB available RAM and 78 GiB free on the
  **same** filesystem for store, scratch and state; no competing VM observed.
  Require accessible KVM, no pressure or new OOM, ≥32 GiB available RAM and
  ≥45 GiB free before each phase: budget 15 GiB assembly/scratch (Q's JSON
  closure was 2.2 GiB), one 10G disk and a hard 20 GiB reserve. This is a
  budget, not a measured peak. One job, four Nix cores; watch compression
  separately as `--cores` is not a CPU quota. No concurrent build and VM.
  Owner monitors progress and space and stops owned work on pressure, disk
  floor, drift or loss of isolation. Never clean other jobs or run shared GC.
* Use the exact clean R4 Git-filtered source `ak0f11zf…`, its own revision
  metadata and runner `xm6l18m5…`, verified plan above and capture artifact
  `17843720830` (ZIP SHA-256
  `27df1367e9b0f644827e8329a1fad1b83c9ae866837cef4ea1b4061b51dd9f72`).
  Recheck source, lock, set membership and capture bytes before use. Protect
  source, runner and each JSON closure under private registered roots. GC
  already removed the first unrooted evaluations. Never infer identity from
  a path alone. The stock `testJson` expression asserts the parent drv and
  output against the retained `*.eval3.json` in
  `/tmp/r4-old-loadavg-preflight.ib0CxKB7/` (hash prefixes below).

| Set | JSON drv → output | kernel / initrd / system / squashfs |
|---|---|---|
| 6.12.120.2 | `addxh908` → `c0gcvljl` | `kgqjdx7l` / `dnqkym37` / `1vxrfa0n` / `51q2wzfa` |
| 6.12.122.1 | `qlb965zk` → `adfb255y` | `a4crxgcp` / `p45h3gci` / `4xjrli72` / `58zwx5c4` |

Per set, retain `VPSADMINOS_CONFIG=$source/tests/configs/vpsadminos/livepatch-regression.nix`,
`VPSADMINOS_LIVEPATCH_{PLAN,CAPTURE,SET_ID}` and `TEST_RUNNER_SOURCE_INFO`.
Use `tests/test-configs/livepatch-regression.nix`, `kernel/loadavg`, `{}`
arguments. Owner command/guard receipts: `gcroots/R4-old-loadavg.ystSWvRW/`
(`$set.expr`, `$set.build-command.json`; .120.2 started 18:32:09 UTC :697).
Equivalent phases, **not** a second launch:

```sh
nix --store daemon build --no-write-lock-file --no-update-lock-file --impure \
  --max-jobs 1 --cores 4 --option allow-import-from-derivation false \
  --option fallback false --option require-sigs true \
  --out-link "$root/$set-test-json" --expr "$(cat "$root/$set.expr")"
# Only after verifying this set's output, closure, admission and JSON:
state=$(mktemp -d /tmp/r4la.XXXXXXXX) || exit 1
printf '%s\n' "$state" >> "$root/$set.short.state-path" || exit 1
TEST_PATH=kernel/loadavg TEST_JOBS=1 "$runner/bin/test-json-runner" \
  "$root/$set-test-json" "$state"
```

Use fresh short host state paths for both sets and the filtered controls.
The first .120.2 attempt under the evidence root exceeded the Unix socket
path limit before QEMU started (167 bytes, :710). Preserve that attempt as a
host setup failure, not a guest result. Keep the rooted inputs unchanged.

Require only `cgv2`, `ci`, eligible, one `loadavg`, `expectFailure=false`,
and the exact ordered captured producer paths, module hashes and admission
record. Match actual direct boot, including QEMU `1ks8j5jw…`, 8 vCPU and
8192 MiB. The normal regression gate checks the running tip and complete
active inventory before runit/test-shell readiness. Refusal, reboot, missing
evidence or a different stack invalidates the run. Require exit 0 and all
166 distinct examples including Q's host/loaded/idle and compat checks with
no pending/skips. Preserve compact results and logs, release unneeded owned
disks/roots after quiescence and record remaining consumers in [state](state.md).

**Functional controls, separate release after handoff.** Implementer4 owns
`dist-config/systemd-rundir#opensuse-latest` only. Compare the exact feature
base `187f7ac9` and R4 on the same host, image bytes, test settings, hook and
runner conditions. Build ordinary guest closures using their own verified
stable kernels, unchanged test, no local kernel compile. The parent contains
many scripts: select the exact script with the normal filtered runner, **not**
the all-scripts direct JSON entry point. If needed, use the same isolated
guest repository snapshot for both, verify the bytes actually consumed and
record any configuration difference. Current candidate Leap 16.1 ZFS SHA-256
`6cf8ddf736e7fbca00de32df54e5f6b60be0156ca96dd58410e92e5372823cf6`
(:699) is not evidence of the original CI image. Preserve post-mount, `/run`
and `/run/udev/control` evidence. Same failure on base supports a pre-existing
failure for that control; R4-only failure needs diagnosis. Two passes only
show non-reproduction. The .113.8 `osctl/ct-local-transfer` startup timeout
remains unresolved and is **not** in the queue below. It occurred before
transfer; do not infer transfer correctness or a kernel fault.

**Fresh ancestry and acceptance.** Lead's 18:27 readback: `staging` at
`6c87b23e626f628fcd80152fd2efc2657c633879` and feature at R4. Merge base
`187f7ac9159edce624ce6d04f33550e7036f2ace`; `git rev-list --left-right
--count stagingSHA...featureSHA` = `1 7`. R4 is **not** fast-forwardable.
Implementer0 owns detached replay only. Compare the seven commits with
`git range-diff`, cumulative binary diff, hooks, history and migrations.
Only `flake.lock`'s `nixpkgsUnstable` changed upstream; check affected
container inputs, exact producers, scripts, runner and boot dependencies
separately from expected version metadata. No rewriting R4 captures to the
candidate's SHA/lock. Reuse scoped results only after demonstrating unchanged
inputs and behavior; rerun affected or uncertain checks on the final head.

Before final review and again before any approved integration, read both exact
remote refs together (`git ls-remote --refs origin refs/heads/staging
refs/heads/2026-12-23-sysinfo-loadavg-backport-resume`). Require the intended
pair, local objects, exact clean registered HEAD, `git merge-base --is-ancestor
"$staging" "$head"` success and fresh comparison. Stop on drift; reassess
review, current-head requirements and CI selection. No branch changes here.

Focused passes do not clear cancelled or failed suites, prove rolling upgrades
or repair the 51/52 aggregate. Maintainers must resolve the existing affinity
failures before qualification can be accepted. Preserve the failed attempts:
inputs and results are attempt-specific, the delta controls selection, and
the original first-push discovery consults the live default branch. Require
complete applicable coverage, not spliced receipts. No autonomous qualification
run, security-specific tests, gate waiver, publication, merge or deployment.

### Serial execution and maintainer handoff — December 25, 18:50 UTC

**One local owner, including evaluations and fetches** (:732). This order
supersedes the earlier concurrent evaluation allowance. Only the current
.120.2 VM is released. During overlap, host memory pressure rose despite
available RAM; the compatibility job stopped, its children exited, and the
pressure subsided (:731, :736–737). This was not an assertion failure.
Before each next release the lead needs the prior owner's result or blocker,
evidence location, confirmation of shutdown and a fresh resource check.
Verify pressure has subsided (check recent memory PSI and total stall trend),
no new OOM and the admission limits above. Stop on sustained pressure or a
hard limit; preserve partial evidence, never score an interrupted check.

1. **Implementer3, R4 loadavg.** Finish .120.2 under guard; after quiescence
   and lead go, .122.1 only. Record actual boot, readiness, exit and each
   166-example result separately. No repeat of native or .113.8. Return the
   slot after guest and runner exit. A failure goes to the lead for triage,
   not an automatic retry.
2. **Implementer4, openSUSE pair.** Next, on explicit handoff, follow
   `/tmp/r4-opensuse-control.c_vrhdhy/PLAN.md`: prebuild sequentially, then
   base `187f7ac9` followed by R4, no builds during guests. Require both
   fixture index and stream digest receipts **and** successful guest import
   from the pinned repository per side. Missing proof or a setup race makes
   the comparison inconclusive. Confirm guests and registered fixture server
   stopped before handing back the slot.
3. **Implementer0, paused replay checks.** Only after that handoff and lead
   release, resume :736 on detached `327f986f` if still applicable. Only the
   unstable standalone leaf passed. Finish `tests/nixos-container-eval.sh`
   and the persistence projection sequentially with the existing immutable
   fixtures and no builds. The exact `nixos-container-persistence` shell
   check needs separate build release; evaluation is not execution. See
   `unstable-consumers.BNBErqdm/HANDOFF.md` under the private replay package
   `/home/aither/.cache/2026-12-25-sysinfo-merge-readiness.wNdiXhRg/`. The matching
   seven patches and producers do not prove guest equivalence or current-head
   status. No additional checks are queued by this plan.

**Lead → authorized qualification maintainer, independent of the slot.**
Use the existing records only: R4 `9133eee3`, run `51762877521` attempt 1,
plan `17838744765`, capture `17843720830`. Ask for an evidence-backed
disposition of **both** unresolved affinity failures, whether a correction
is required and who owns it, and the resulting qualification decision for
the intended head. No reproduction or workflow dispatch is requested.

| Record | What still blocks acceptance |
|---|---|
| .120.2 AMD job `160053687748`, artifact `17844435567` | Guest assertion failed; no accepted result. Closure `160103509870` failed because only 51 of 52 results were accepted. |
| .113.8 ordinary job `160053686046`, artifact `17850009809` | 80/83; affinity unresolved independently of pool startup and Fedora. The 166/166 loadavg pass covers only that script. |
| .120.2 / .122.1 ordinary jobs `160053686054` / `160053685994` | Cancelled. Local functional results cannot change those statuses. |

Keep qualification **blocked** pending that decision and complete applicable
evidence. Record owner, reasoning, affected revision and evidence in
[state](state.md). A disposition is not a replacement receipt. Do not splice
attempts, project the R4 count onto another plan or relabel R4 as the replay.
The lead still owns final-head checks, refreshed review and branch decisions.

## CI — Ordinary regression scheduling (settled, December 25, :752–759, :800)

**Implementer1, :800.** The user's 20:04:45 UTC directive supersedes the
two-row cap only. Start from accepted private `3554cdf31`, preserving its
receipt and the retention addendum below. Consolidate as one private detached
vpsadminos commit on `327f986f44779e00b7a7fcbbb808fb753f59768f`. Do not move
any branch or touch R4, the paused replay, their receipts or the Nix/VM slot.

1. In `.github/workflows/livepatch.yml` remove `max-parallel` entirely from
   `jobs.affected-regression.strategy`. Keep `fail-fast: false` and the
   existing matrix expression. A failed row must still fail the workflow
   without cancelling its peers. Keep independent
   cancellation of superseded runs, selection/zero-row skip, all prerequisites,
   labels, timeouts, `--jobs auto`, logs per release, evaluation, cleanup,
   dedicated jobs and result closure unchanged. No `continue-on-error`.
2. In `tools/livepatch/tests/ci-tool-closure.sh:240–243` keep the ordinary
   `fail-fast: false` check and reject **any** `max-parallel` key in that
   job, not just the previous value. Leave qualification assertions intact.
3. In `docs/os/livepatches/process.md` describe default scheduling according
   to available runner capacity, without a fixed matrix cap. Keep the failure
   and retention semantics. Keep incident history and host details here.

**Scheduling evidence.** `b4d761e2e` used true/1 for the predecessor; `6e5e98a97`
introduced and tested that pair for ordinary rows and documented serial
execution, but neither establishes a resource requirement. `b87e591bf`
removed only the dedicated cap. R4 lost both waiting rows when the first
failed. The retained org config `b67bf83d` (`configs/gh-runner.nix` and
`cluster/org.vpsadminos/int.gh-runner*/config.nix`) has three general
agents, not six: 4–6 omit default labels. One listener per host and local
`/ci` matter: ordinary state names use repository/run/attempt, not set.
At 10:59:40 UTC R4 runs `51762877699` and `51762877521` used all six:
native on 1, ordinary on 3, other rows on 2 and 4–6. Jobs `160056463271`
and `160053686046` overlapped for over two hours, each reporting 100 GiB
assigned. This overlap does not establish a safe or necessary fixed cap.
One matrix may now occupy all eligible runners. Other jobs and the binary
cache still contend; no capacity is reserved and no overlap is guaranteed.

**Acceptance.** Follow workflow/action-version and normal hook rules; no
action ref changes in this package. Targeted static checks only: diff check,
workflow lint, Bash syntax and scoped ordinary assertions. Against `3554cdf31`
only the cap line, its assertion/diagnostic and scheduling prose may change.
Check the full range against `327f986f` including the retention addendum.
Return parent/head, paths, commands/results and gaps to lead. No Nix checks,
workflow execution, publication or dispatch.
The workflow and tools paths select the full shared campaign on push but
alone select no ordinary targets. Static checks do not prove concurrent
execution; any later runtime assessment needs separate authority and actual
selected rows. No runtime format or deployment change. Drop the isolated
commit to back out before integration; preserve all failed-run evidence.
Existing qualification and replay blockers are independent and unchanged.

### CI addendum — Protect unpublished ordinary logs (:768–778, settled)

**Implementer1 after lead release.** Supersedes only the three-file and
two-value diff boundary above. Preserve reviewed `c6cd72b0` and its receipt;
prepare the correction privately from that exact tree. No branch movement,
Nix, VM, workflow execution or publication. No dependency on the local slot.

**Why.** `578d1f9ec` preserves failed tests with failed uploads, but the next
prepare replaces the same attempt directory. Even sequential rows can reuse
one host. Runner config `b67bf83d:configs/gh-runner/README.md:27–33` confirms
`/ci` persists across jobs and restarts. A new root per row would hide old
processes from the guard (`2fede3942`); a child of the old directory could
be erased by a legacy prepare. Use siblings instead.

- Only `affected-regression` in `.github/workflows/livepatch.yml` sets job
  `env` entry `TEST_STATE_ORDINARY_ROW: o${{ strategy.job-index }}`. The
  index is unique within this matrix, not a release ID or start order.
  Keep `matrix.setId` artifact keys, upload retention (30 days), existing
  prepare output consumers and cleanup outcomes. No other caller changes.
- In `.github/actions/` use one small Bash basename helper shared by
  `prepare-test-state/prepare-test-state.bash`,
  `cleanup-test-state/cleanup-test-state.bash` and `test-state-processes.bash`.
  Keep the canonical root and validated numeric repo/run/attempt. Absent
  marker means exactly the legacy basename. Present means append `-oN`,
  where N is canonical decimal 0–255. Reject empty, bare `o`, leading zeros,
  path characters and out-of-range values before mutation. No free-form
  paths or synthetic GitHub IDs. Cleanup recomputes the exact sibling and
  refuses a mismatched input; keep unsuccessful-prepare no-op and current
  retain/remove rules. No scanning or deleting siblings to reclaim space.
- The process guard must still scan the **same root** and match both
  anchored basename forms, keeping repo/run/attempt captures 1–3 intact.
  Key by full directory. Preserve all ownership, ambiguity and active-process
  refusals, including prior rows on prepare and the exact row on cleanup.
  No new process actions. No changes to dedicated paths, state budget or jobs.
- Add one scoped wiring assertion beside the ordinary policy assertions in
  `tools/livepatch/tests/ci-tool-closure.sh` and one short retention sentence
  in `docs/os/livepatches/process.md` near the new matrix policy. Host paths
  and recovery stay in runner docs. No new framework or action inputs.

**Quick evidence only.** Repeat scoped lint, Bash syntax and diff checks;
verify other jobs unchanged. In a disposable, private fake root exercise
actual action scripts with synthetic IDs and output files: preserve an `o0`
sentinel on failed test + failed upload, prepare/clean `o1`, and prepare a
legacy job without losing that sentinel. Verify exported paths, wrong-row
cleanup refusal, malformed marker refusal, both guard grammars and unchanged
legacy naming. Do not start guests or interact with running jobs. An isolated
Bash grammar check here accepted legacy and all 256 suffixes, preserving the
three captures; R4 IDs with `-o255` and default 43-byte socket tail use
90 bytes under `/ci`, 91 under `/tmp` (107 limit). This is not an action
test. Report checks, gaps and final range for fresh review. Roll back the
whole scheduling change together, never the protection alone; retained
siblings remain for operator recovery. No migration or runner change.

## R4 addendum — Reduced-resource openSUSE pair (settled, December 25, :814–822)

**Order supersedes steps 2–3 of the 18:50 handoff.** Implementer4 stopped
before either guest and returned the slot (:817). Implementer0's independent
evaluation-only package can precede the pair. The :819 slot was returned
unused (:826); GC and a competing build prevented admission. Either owner
needs a fresh lead release and fresh admission after those finish. Until then
implementer4 owns **metadata only**. No overlap, including evaluations and
fetches. No product, runner or host changes.

**Why not repeat the original build?** See `/tmp/r4-opensuse-control.c_vrhdhy/`
(`PLAN.md`, `run.GYK6IZ/OUTCOME.md`, `host.prebuild` and `base.test.build.log`
in that run). At 20:17 UTC the third consecutive full memory PSI sample ≥1%
stopped base assembly. The log shows 64 processors despite Nix `cores = 4`.
This does not isolate the cause of host pressure. Both dry plans required
local squashfs builds. Neither output had a valid local store record; the
partial `h7dk6q…` is not reusable. No signed substitute was shown. Preserve
that attempt; its checkouts and private root links have been removed.

**Only change to the forward control.** In a new private run, keep the same
fixture URL and add these identical settings to a copy of `image-control.nix`
used via `VPSADMINOS_CONFIG` for both dry plans and both runner invocations:

```nix
system.squashfsMemoryMiB = 512;
system.squashfsCompression = [ "zstd" "-Xcompression-level" "10" "-processors" "2" ];
```

Both revisions pass these arguments through `os/modules/system/activation/top-level.nix`
and `os/lib/make-squashfs.nix:31–37,81–84` to `sqfstar` 4.7.5. Its `-mem`
limits cache, **not** RSS. This constrains assembly workers, not guest CPUs.

1. Recreate exact detached base `187f7ac9` and R4 `9133eee3` and repeat both
   dry plans before building. Compare **each side to itself** in `run.GYK6IZ`:
   same source identity, runner and selected script; `*.test.json` must match
   after removing only `.machines.machine.squashfs`. This preserves kernel,
   initrd, system, VM settings and oracle. Require identical closure-info and
   builder inputs. In each squashfs drv only its output path and the change
   from `-mem 2048M` to `-processors 2 -mem 512M` may differ. Reverse the
   flag change and both output-path occurrences in memory; compare with
   `/tmp/r4-pair-recipes.szj6KaNu/{base,r4}.squashfs.drv` (raw SHA-256):
   base `39f06e7536dd69d2e0c614fc1911667c032cb249f2902a4883b8b849fa43c812`,
   R4 `32ca2f9292a128506306c0c724e7616c8f611b14cdc7022ef7eabcb9eef2e02a`.
2. Keep `PLAN.md` gates: approved signed substitutions only, no kernel/ZFS/
   livepatch compilation, serial assembly, daemon-visible private roots, both
   closures ready before guests. Verify two processors in local assembly logs.
   Recheck idle host, ≥45 GiB free, ≥32 GiB available RAM, no new OOM and
   settled PSI before admission. Keep the 20 GiB hard floor and the existing
   three consecutive four-second samples of full avg10 ≥1% stop rule. On drift
   or pressure stop, save evidence and return to lead. Never interfere with GC.
3. Run only `dist-config/systemd-rundir#opensuse-latest` via the stock filtered
   runner, fresh base then fresh R4, no builds. Require per-side index and
   stream byte/digest receipts, guest proof of import from the same pinned
   repository, post-mount evidence and result. Setup races or missing proof
   are inconclusive. Confirm guests, workers and registered fixture server
   stopped; release only owned temporary resources. No automatic retry.

A shared failure is not R4-specific under this control; R4-only failure needs
investigation. Two passes show only non-reproduction on the forward snapshot.
Report asymmetric or different failures separately. This is not a historical
CI reproduction, a suite pass, a publication decision or a merge authorization.

## Ordinary compatibility preflight — proposed, on hold (:921–932, December 25)

For implementer0 **only on fresh lead release**, use detached S
`2ffd0ee3fcf0b6b2487c2f012315cef19cbe7422`, not the earlier replay.
`unstable-consumers.BNBErqdm/fixtures-921.aRHHvLIE/probe-stable.stderr`
shows an offline archive miss for a synthetic `fetchTree`, not a failed
flake input or assertion. The expected stable directory existed at inspection;
its presence alone proves neither NAR identity nor daemon registration.

1. Retain the single-owner guard, fresh phase gates and isolated offline
   probes. Check S, its unchanged lock and both fixture declarations against
   `pins.json`. Reverify the :886 private roots (26.05 and impermanence);
   do not refetch them.
2. Read `builtins.getFlake` on the exact local Git revision, projecting only
   `inputs.nixpkgs`, `inputs.nixpkgsContainerStable` and `inputs.nixpkgsUnstable`.
   Follow each root input edge to its locked node. Require both stable aliases
   (`nixpkgs_2` and `nixpkgsContainerStable`) to agree on revision, NAR hash
   and path. Count them once. Use the actual declared `fetchTree` pins for
   historical 24.11, 25.11 and persistence `oldMetadata`, not its old flake.
3. Check one source at a time; classify all offline misses before any network
   step. Any online resolution needs express per-pin scope, once per genuine
   miss. Check revision and locked hash, independently hash each source and
   confirm each private root via daemon readback. On drift, other failure or
   guard stop, preserve evidence and roots; return the slot without retry.
4. Only with all seven verified and time authorized, run the stock wrapper
   offline once, then the exact persistence projection only on success. No
   overrides, lock writes, builds, VMs or qualification work. The shell check
   remains a separate release. Record evidence and quiescence for the lead.

## Numbered-release fixture correction — settled brief (:952, December 26)

**Hold S; correct before another campaign.** R4 run `51762877521`, attempt
1, plan artifact `17838744765` (`plan.json`) selects .113.1–8, .120.1–2,
.122.1 and .48.1. Ordinary job `160053686046` expected .113.7 and saw
.113.8. In job `160053687748` the inherited .120.1 helper demanded one
member in the .120.2 row; the plan has two. Both stop at fixture checks,
not evidence for or against the behavior under test. This supersedes the
earlier request for external diagnosis **of those mismatches**, not any
qualification requirement. Missing results and cancelled suites stay open.

**Owner: implementer1 on lead release.** Start from preserved, clean S
`2ffd0ee3fcf0b6b2487c2f012315cef19cbe7422` in the lead-assigned isolated
OS replay. No shared worktree/ref edits or concurrent writers. Deliver a
reviewable nine-commit replacement over `6c87b23e`, folding each correction
and its stack-specific documentation into its introducing commit: .113.8
`28583fbcf`, .120.2 `9ba97637c`. Advance both v2 messages to v3 with a
chronological change entry, preserving earlier history, authors and credit.
Keep the other seven patches equivalent, Linux untouched. Return old/new
IDs, range-diff, tree delta and check receipts; lead owns transfer/rollback.

### Release identity is an input, not a result

| Selected set (full names prefixed `6.12.`) | Sole ordered releases for this selection | Applies to |
|---|---|---|
| `113.7` | `113.1` through `113.7` | existing predecessor fixture |
| `113.8` | `113.1` through `113.8` | new ordinary target |
| `120.1` | `120.1` | existing ordinary and dedicated predecessor |
| `120.2` | `120.1`, `120.2` | new ordinary and inherited dedicated target |

* Ordinary: `tests/kernel-specific/{6.12.113,6.12.120}/suite/kernel/cpu-view/short-affinity.nix`.
  In the captured branch bind the exact expectation to the **requested**
  set (`VPSADMINOS_LIVEPATCH_SET_ID` from the existing matrix/config),
  scoped to this kernel. Use an explicit per-file table as above; derive
  the tip once from the expected ordered list. No fallback to observed
  admission, capture, length or `uname`; no unknown, future or wrong-base
  set, no predecessor substitution for a new selection. Keep exact checks
  on admission setId, tipRelease, plan and captured IDs, both member lists,
  verified gate marker and actual `uname -r`. Keep native base/empty
  inventory, build 1, registration, runner names and foreign-capture
  exclusion intact: do not reject unrelated selections at discovery time.
* Dedicated: only `os/livepatches/batches/6.12.120/1/qualification/`
  `helpers/container-affinity-short-mask.nix` and
  `validators/container-affinity-short-mask.sh`. Keep ownership at .1.
  Replace the guest singleton assertion and **both** host singleton checks
  (plan and final result). Bind the exact .120 list above to the selected
  row's setId in both languages; require matching row identity, plan ID,
  tip, captured ID and ordered releases. Check the final result's set,
  tip and entire ordered array against that same expectation. Retain all
  target, ordinal, predecessor, identity, oracle, proof, operation and
  transition checks, including `1 + 2*n` checkpoints (3 or 5). A length
  range or two mutually consistent but wrong inputs are not sufficient.
* No analogous change identified for .122.1 (first release), .48, or the
  .113 dedicated helper. Preserve the explicit .113.7 qualification check
  (seven members, 15 checkpoints); do not mechanically bump historical
  fixtures. Preserve **all behavioral test bodies and guards**. No edits to
  workloads, payloads, eligibility, qualification declarations, gate,
  manager, workflow, selector logic, producers, trust or activation policy.
* `docs/os/livepatches/6.12.120.md`: scope the three-checkpoint example
  to .1; distinguish .2's two-member/five-checkpoint and ordinary coverage.
  Adjust `6.12.113.md` only where needed to distinguish .7 from .8.
  Preserve historical facts and pending status; do not claim new passes.

### Evidence and release sequence

1. Implementer1: normal hooks, diff/syntax/format checks and bounded
   metadata-only fixtures for the actual changed predicates. Show each
   prior/current selection succeeds only with its exact list. Reject
   predecessor-only under new ID, extra, missing/reordered, foreign/future,
   mismatched selection/plan/capture/tip and wrong output members. Report
   unexercised assertions explicitly. No new framework, builds or VM runs.
2. On the corrected SHA, independent whole-range review and separately
   admitted serial quick checks before long work. Include strict docs,
   selector inventory (both named short-affinity rows, native intact,
   matching captured eligible, foreign excluded; captured loadavg only
   .113/.120/.122, not .48; stable .123 and unstable native preserved).
   Implementer4's `livepatch-qualification` and `livepatch-discover-selector`
   checks require the lead's single Nix slot and a clean dry plan; synthetic
   checks do not prove these guest preconditions. Verify predecessor producer
   equality in both modes and selected three-base plan (expect 11 members,
   43 rows; full with .48: 12/52; reconcile actual plan and affected matrix).
3. Lead alone may admit a fresh dated absent-ref push after readiness and
   resource checks. Require the exact corrected SHA, verified discovery
   range, complete dedicated results and all three affected ordinary suites
   in one qualification attempt, plus native and other required lanes. No
   splicing, inferred passes or unrelated-failure waivers. Stop on mismatch;
   preserve S for recovery, not shipment. Linux publication, integration
   and activation remain separately gated. This brief authorizes none.

### December 26 — proposed checks after the packaged-gem refresh

`6c87b23e..2a03bce7` → `2580cf4d..76d089d7` preserves all nine patches
(`staging-refresh.8pr6JgCV/HANDOFF.md`). The eight inherited files update
HighLine 3.1.2 → 3.1.4. Both RubyGems archives matched their gemset hashes.
Across 27 library files each, only the version and `Wrapper.wrap` replacement
logic changed beyond comments. `osctl` imports HighLine, but calls it only
for interactive `ct passwd` (`osctl/lib/osctl/cli/container.rb:1035–44`).
Noninteractive tests do not use that prompt. Guest packaging still changes.

After final quick checks and review, require a fresh native build and full
`ci` on the refreshed head. Retain the `51934399469/1` unified RTNL timeout
and count mismatch as failures; that run did not include the gem update. A repeat
failure needs diagnosis, not a threshold change or a partial rerun.

Under workspace verification §Keep verification proportional, retain
`51934399099/1` only as evidence **on 2a03bce7**, if verified complete
(52 unique dedicated and three ordinary successes), no current-head rule
requires more, and final checks confirm unchanged plan semantics, selectors,
lock, kernel/ZFS and producer realizations and matching new guest package
inputs across native and affected targets. Reuse Nix checks only with exact
input/derivation receipts. Otherwise require full staging-range coverage;
a gem-only incremental push does not select it. Any new campaign needs its
own complete source-bound plan, capture and results. Never transfer receipts
or count prior success as new-head CI. No rollout or release authority.
