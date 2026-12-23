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
default changes or repetition of cache-access work.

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

## B — settled v3 and opt-in r2 package (proposed: implementer0)

Preparation needs lead acceptance of the verified Linux archive and selected
lock binding from implementer2. The consumer does not call the wrapper or
depend on C/D/E. Do not wait for live publication to prepare local code, or
substitute a temporary pin. Respect the separate OS application window.

* In `os/packages/linux/catalog/6.12.123.nix` add only `builds."2"`, recipe
  `v3`, Linux `22b531a15b21fb6631fecb059e1684163570d626` and the approved
  **flat** SHA-256 SRI of the compressed archive. Preserve `dateAdded`, r1
  (`v2`), configuration and features, empty catalog kernel patch list, ZFS
  rev/hash and `zfs235-free-account.patch`. No selector or lock changes. Only
  explicit `boot.kernelVersion = "6.12.123"; boot.kernelBuildRevision = 2;`
  selects r2 for this test; version alone, role defaults and CI legacy aliases
  still resolve to their existing builds.
* Resolve the system nixpkgs pair through `flake.lock` root → inputs.nixpkgs
  → locked, not a literal node name, build 1's pin or ambient packages. Match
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

Own focused tests in `tools/test-kernel-entry-check.py`,
`tools/test-kernel-{builds,consumers}.nix`, `tools/test-ci-kernel-inputs.nix`
and `tools/kernel_retention_tests/` as needed, not retention or CI policy.
Cover malformed pins, noncanonical padding, wrong name/hash/rev, missing or
mutated protected inputs, retirement without v2 and preservation of old builds.
Check staged catalog with `python3 tools/kernel-entry-check.py check --as-of
"$(date -u +%F)" --base "$(git rev-parse HEAD)" --index`. Format changed Nix,
run those tests, evaluate `.#lib.kernelBuilds` and both effective roles and CI
selectors. Compare source, kernel, ZFS and existing producer derivations and
outputs to the base in both modes. Confirm the only new selection is r2.

For r2 in each mode prove the selected kernel depends on the expected source
derivation. Match its output to `nix-store --print-fixed-path sha256` for the
exact flat hash and basename, nonrecursive `--add-fixed` result and verified
local artifact. Use an approved isolated store route or exact local preload;
do not infer availability in a different store. Realize **only** the selected
`boot.kernelPackage.src`; check regular non-executable bytes, size, hash, empty
references and singleton closure. A warm hit proves neither cold availability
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
* `publish --receipt <file> --version 6.12.123 --build 2 --class candidate`
  and separate `--class release` are **interfaces only**. Require approved
  reviewed code and independent exact tuple, receipt-byte digest and class
  approval. Require strict JSON types before value comparison: `build` must
  be an integer, not `2.0`. Include an offline refusal regression in W.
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
`skills/update-kernel/SKILL.md`. No numbered pages or navigation. Preparation
can proceed independently; acceptance requires command/flag and fact comparison
with the actual W and B changes. Show explicit 6.12.123 r2 in the add-only
module and both revisioned output examples; keep r1, defaults and the version-only
alias as controls. Preserve retained URL-based recipes and Linux publication
policy. Explain v3 offline preparation, independent publisher
authority, the two classes, source-only validation, missing-pin diagnosis,
signed cold proof, renewal and exact recovery. Do not imply CI publishes its
own prerequisite. Keep all examples generic and free of private run evidence.
Check links, anchors, skill metadata and `quick_validate.py`, CLI help and
safe examples; lead checks user-facing prose before commit. Serialize strict
MkDocs/`make doc` output with C/D/E and rerun on the combined head.

## Q — focused qualification (implementer3)

**Settled for planning only.** Own the run selection, resource plan and
evidence, not shared source. Use repository test entry points and disposable
per-run configuration; do not edit the harness, defaults or workflow. Agree
one discovery/capture owner with implementer1 and reuse the exact verified
outputs, not parallel builds. Distinguish the following gates:

1. **Before long work.** Owners return exact bases, heads, paths, complete
   history and diff, migration inventory, hook outcomes, commands, results
   and gaps. Check `git diff --check` across each range. On registered clean
   final heads rerun affected quick checks above, bind lock and configuration,
   capture comparisons, and obtain independent final review of both repositories
   including messages, provenance and documentation. A changed input reopens
   affected checks and review. Execution also needs separate lead release,
   verified local inputs, dry plans, capacity and isolation, unique state and
   output paths, GC protection, job limits and monitoring. Stop unexpected
   realizations, preserve failures and diagnose before another expensive run.
2. **Native build and boot.** Build `ci-toplevel-kernel-6_12_123-r2` and
   `ci-toplevel-kernel-6_12_123-r2-external-zfs` via `make OUTPUT=… toplevel`.
   Check selected source, config, compiler, dev and paired ZFS inputs, actual
   closure, image and modules. Boot each mode in isolation; verify kernel/module
   ABI and ZFS operation. Bind each guest to the launched image and booted
   generation, runtime kernel notes (including build ID when enabled) and module
   tree. Stop if identity is ambiguous. Userspace, requested selector or `uname`
   alone cannot distinguish build 1, which has the same release.
3. **Product observation.** Selection needs proof before realization. On this
   base `test-runner/nix/evaluate-tests.nix` takes `testsMetaOne` for
   `kernel/loadavg` from the registry, whose 6.18.49 wrapper forces that version
   at priority 50. `testJson` and `testBatch` prefer the direct
   `tests/suite/kernel/loadavg.nix`, whose common machine enables unstable.
   Neither metadata nor an unmodified run proves stable coverage. Even `ls`
   through `./test-runner.sh` builds the runner.

   Scope to `kernel/loadavg#loadavg`. Pass an absolute private module through
   `VPSADMINOS_CONFIG` (not `--test-config`), using `lib.mkOverride 40` and
   asserting the effective stable version, revision, ZFS mode, source and exact
   expected kernel derivation. Check both selection paths with import from
   derivation disabled. Before any build require the rendered JSON's
   `machines.cgv2.kernel` to name the expected image, verify scripts, inputs and
   recursive plan, and reject any 6.18 kernel target. Reuse those exact inputs
   and confirm the boot. This route remains unvalidated. If selection cannot
   be proved, stop and propose a private direct harness, not shared changes.

   Use applicable 6.12 cases only. The suite's `stable_sysinfo_load_snapshot`
   retries toward equality; use a separate raw probe for old and reversed states.
   Compare the old behavior to r2 and, separately, each captured livepatch tip
   and reversal. Exercise native and 32-bit compat probes on the host and active
   and idle sibling containers; verify nested outer-domain inheritance and
   untracked global fallback. Create a persistent measurable contrast over
   multiple updates; all-zero or indistinguishable global/domain samples alone
   do not count. Bracket each raw triple with proc reads in the same context.
   For each load require the low five bits zero; set `x = (raw >> 5) + 10` and
   compare `x >> 11` and two-digit `((x & 2047) * 100) >> 11` to proc. Retry
   a straddled update within a bound, not a stable mismatch. Check other ABI
   fields, fallback, progress and kernel logs. This is not a generic profile.
4. **Artifact and stack.** For each exact target/configuration use the same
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
5. **Older boot is separate.** Reconstruct each intended immutable older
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
release gates. None is granted here. If ever selected for deployment, native
r2 needs a reboot; retain r1 and previous generations with their paired modules
and roots for rollback. Never infer live compatibility or rollout authority
from an isolated boot, successful transfer or passing subset.
