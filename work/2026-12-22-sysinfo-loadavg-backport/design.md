# `sysinfo()` load averages on vpsAdminOS 6.12

Design owner: architect0. The lead accepted source preparation;
[state](state.md) records allocations, heads and results.
This is a source assessment and verification brief, not build or rollout evidence.
Use the registered worktrees for `2026-12-22-sysinfo-loadavg-backport`.

## Decision and exact inputs

On the stable kernel, change **only the selection of `sysinfo.loads[0..2]`** to
use the same load domain as the caller's ordinary `/proc/loadavg`. Backport the
call site, not 6.18's scheduler, namespace lifecycle, time, proc or configuration
changes. Reuse this exact source delta for additive livepatches, built separately
against the old booted releases. No 6.18 edits, production configuration,
activation, default branch integration or issue filing in these packages.

vpsAdminOS `fd0b5d58a9f9a97dc168c6d71bde8816a269a31e`:
`os/packages/linux/available-kernels.nix` and `os/packages/linux/catalog/*.nix`.
Reconcile these pins with the actual candidate if `staging` moves.

* Unstable `6.18.49`, build 1: Linux `a770f5086fc500ca258852aea1cb3e209a342d2b`,
  upstream `1c732c6b94f0faee1526bd375add2fe10cba2e26`. The downstream owner
  `5ec7e8840282ff8a8f910a0fc17b721bd43cea24` (load averages v30; history v21
  identifies the syscall change) includes the reference implementation.
* Stable `6.12.123`, build 1: Linux `3a5b415a9f267ea289cb5b208c2f5ffe9f1ec1df`,
  upstream `013075f5de70b3c9e3d12bd3fd15e18faad91552` (peeled `v6.12.123`).
  The existing proc/uptime load owner is `e8d2648d8d5d642f89b110ab7d027aff3d34efb8`
  (v20). `kernel/sys.c:2842` still reads global loads unconditionally. This is
  different from `fs/proc/loadavg.c:21`, even for ordinary tracked containers.

### 6.18 reassessment

`kernel/cgroup/namespace.c:66–133` and `kernel/sched/core.c:10418–10538,10656–10687`:
with `CONFIG_CGROUP_SCHED`, creating a cgroup namespace owned by a non-init
user namespace directly below the initial user namespace requests tracking.
An already tracked ancestor is reused. Fork and namespace transfer maintain a
referenced task owner: the outermost enabled cgroup namespace, never the init
namespace. A nested namespace under that domain does not create its own loads.
This is not a selection by PID namespace, UID, proc mount, CPU quota or current
cgroup path alone. The worker updates 1/5/15-minute averages from domain
runnable and uninterruptible demand, not from a scaled copy of host loads.

`kernel/sys.c:2898–2918` uses `current`. `kernel/sched/core.c:10435–10447,10712–10734`
takes an owner reference under `task_lock`, drops that lock, copies the three
values under `cgns_avenrun_lock`, drops the reference and returns **1**. Even
all-zero, first-period or unchanged values are handled. **0** means no owner
(or the scheduler-disabled stub, `include/linux/sched.h`); only then is the
normal global `get_avenrun()` used. There is no negative/error return, freshness
check or retry protocol here. Failure starting the worker is a namespace creation
error, unwound before publication, not a reason to return host loads for a tracked
caller. An untracked task, including one isolated only by PID/user namespace,
can see global loads by design, as in proc. This is not a guarantee of blanket
host secrecy. No specific 6.18 syscall defect is established; **no issue
recommended** absent a demonstrated tracked-owner failure or a different policy
requirement. This conclusion is from source, not a 6.18 runtime test.

### Stable and livepatch contract

In `kernel/sys.c:do_sysinfo()`, between uptime and `procs`, use the reference
hunk, in a sleepable syscall context with no new locks held:

```c
if (!get_avenrun_fake(current, info->loads, 0,
                      SI_LOAD_SHIFT - FSHIFT))
        get_avenrun(info->loads, 0, SI_LOAD_SHIFT - FSHIFT);
```

* In `6.12.123`, `kernel/sched/core.c:9572–9639` follows the calling task's
  `nsproxy->cgroup_ns` to the direct child of init (init's parent is itself in
  `kernel/cgroup/cgroup.c`). Missing proxy/namespace or disabled domain returns
  0. Otherwise the mutex-protected triple returns 1. This is safe for the
  current task's own syscall; do not generalize to reading a remote task.
  `kernel/cgroup/namespace.c:102–105` has the same user-namespace eligibility
  test, but tracking walks up and enables the top child, unlike 6.18's owner
  selection. Nonstandard nested trees beneath a previously untracked outer
  namespace can share that outer domain. Also 6.12 does not propagate worker
  startup failure from tracking: a handled sample could be stale or zero.
  Preserve existing proc semantics; neither condition justifies overriding a
  handled sample with host data. Do not silently expand this to accounting or
  namespace-lifetime fixes. Use packaged configs with the existing helper;
  verify presence per target (6.12's `sched.h` has no 6.18 config-off stub).
* Both native and compat wrappers call the same `do_sysinfo()` (`kernel/sys.c`
  lines 2940/2971 on 6.12.123; 3011/3042 on 6.18.49). No layout, syscall
  number, success or `copy_to_user`/`-EFAULT` change. `include/uapi/linux/sysinfo.h`
  uses three unsigned kernel words. Load units are `1 << SI_LOAD_SHIFT` =
  65536; shift scheduler values left by 16 − 11 = 5, with **zero offset**.
  Compat assigns each to a 32-bit unsigned field (existing low-32 conversion,
  not rescaling). Do not use proc rounding here. Preserve `procs = nr_threads`,
  uptime, memory/swap virtualization, compat memory scaling, padding, global
  accounting and permissions. `/proc/vpsadminos/loadavg` is not the data source.

## A — Linux source (implementer2)

Independent of fleet details. Own Linux `kernel/sys.c` and Linux history only.
Start from the exact published stable build-1 tree above. Preserve that ref and
all shipped changes. Follow `docs/os/{kernel-updates,patch-series-policy}.md`:
this is an independently testable syscall ABI behavior addition after publication,
not a replay of the 6.18 owner. Keep a single marked `[vpsAdminOS]` change with
truthful source attribution to the exact 6.18 owner and an explicit 6.12 scope.
If series ownership requires folding into the maintained load owner, preserve a
backup, recover highest real version/history, map old commits and prove that the
*tree delta* is exactly the same one hunk. Resolve any history-policy conflict
with lead before rewriting. Never rewrite a published branch. Retain the
standalone one-hunk format-patch provenance for the livepatch owners.

Quick: verify remote baseline and peeled tag, helper declaration/definition,
config and native+compat call sites. Run `git diff --check`, inspect complete
history, changed paths/modes and `git diff <build-1> <candidate>` (only that
hunk); check exact patch applicability and record the stable patch ID. Return
base/head/tree, provenance, check results, no-migration conclusion and canonical
patch source to peers. No Nix package patch. After lead's publication coordination,
make the exact SHA available over the dated preparation branch and verify by
`git ls-remote` so B can hash it. This is **not** version-branch publication.

## B — OS build 2 (implementer1)

Own `os/packages/linux/catalog/6.12.123.nix` only. Requires A's immutable
candidate archive for final pin. Add build `2`, recipe v2, no duplicate patch;
retain all build-1 fields/files, `dateAdded = 2026-12-20`, ZFS source
`481845fca6ae3f61ca2262c1a5693a58ae364650`, its existing hash and
`zfs235-free-account.patch`, and unchanged selectors. Use the candidate's root
`flake.lock` nixpkgs pair (at the assessed base `1fbe61b5b2777efca71359c92e61e1a638760997`,
`sha256-vJFigjmXHH8iHNqF5rExgZeRZktXNgyxaGLo+jFnY28=`), not r1's `278fc098…`.
Verify that unpacked NAR separately. Linux `fetchurl` needs the **flat archive
byte hash** from `nix store prefetch-file --json https://github.com/vpsfreecz/linux/archive/<sha>.tar.gz`
with the actual full SHA, not `--unpack`. Verify actual derivation inputs.

Quick: scoped formatting/diff, `python3 tools/kernel-entry-check.py check --as-of
"$(date -u +%F)" --base "$(git rev-parse HEAD)" --index` during the exclusive
index window, `nix eval --json .#lib.kernelBuilds` and actual selected configs/
derivations in both ZFS modes. Explicit `boot.kernelBuildRevision = 2` with
`6.12.123` selects the new build; default remains build 1. `uname -r` is still
`6.12.123` for both. Return exact OS commit, catalog diff, pin and derivation
receipts, immutable sibling/default proof and check results.

## Verification and release order

The lead serializes shared OS index/commit windows and shared build outputs;
parallel edits must be disjoint. Each owner supplies exact head, complete
base-to-head history/file inventory, migration assessment (none expected),
commands/results and outstanding gaps. Quick checks on committed deliverables,
then independent final review of the exact series, **then** long builds and
isolated integration checks. Use repository environments, approved capacity,
retained outputs and ordinary monitoring; stop unexpected kernel rebuilds.
A changed head/hash requires rechecking affected evidence and review scope.

Build both `ci-toplevel-kernel-6_12_123-r2` and its `-external-zfs` variant via
the documented `make OUTPUT=… toplevel` path. Record realized paths, image and
module/config identity, build IDs, source, OS revision and cache status; prove
which build actually booted, not by release string. Run the existing
`tests/suite/kernel/vpsadminos/loadavg.nix` native and 32-bit compat checks on
an explicitly selected r2 guest, not a default r1 or unstable run. Exercise
host, active and idle sibling containers, nested inheritance and host fallback.
Use distinct loads and bounded polling across scheduler periods; reject vacuous
all-zero/equal-host evidence. Bracket syscall samples with proc reads; format
`(raw >> 5) + FIXED_1/200` with proc `LOAD_INT/LOAD_FRAC` (integer offset 10),
compare all three values allowing for sample transitions. Include pre-fix
contrast, ABI/other-field sanity and kernel log checks. Keep proc unchanged.

Only after exact-head qualification and under the lead's source publication
authority, recheck `git@github.com:vpsfreecz/linux.git` and publish A's tested
SHA to the next vacant `refs/heads/vpsadminos-6.12.123-2` (stop on unexpected
occupancy); verify full remote SHA before any separately approved OS integration.
No alias, series merge, downstream tag or replacement of r1. No cross-node
coordination, persistent data, client, API or service protocol changes. A later
rollout would select r2 and reboot per node; boot the previous generation to
roll back. Unfixed or rolled-back nodes expose global syscall loads again.

## Older livepatch packages — settled for source preparation

The production inventory owner matched three older x86_64 hosting cohorts to
booted sources on 2026-12-22 12:12:21 UTC. Exclude all `6.12.48` (including
storage `6.12.48.1`), 6.18 and the separate 6.12.123 rebuild. The suffix in
these reported releases is a livepatch level, not a build revision.

| Reported × nodes | Booted release / exact Linux source | Next candidate |
| --- | --- | --- |
| 6.12.113.7 × 10 | 6.12.113 `1dfea587406b7dd79973831d1677fb2418e5e9aa` | 6.12.113.8 |
| 6.12.120.1 × 1 | 6.12.120 `51d3bf4c5324ac7d915770e82bba230dcd67959d` | 6.12.120.2 |
| 6.12.122 × 1 | 6.12.122 `94fd94e70368d92109f5191be0ca9c37cbf208fd` | 6.12.122.1 |

Do not infer qualification from a reported level. The assessed target pages
mark .113.7 and .120.1 unqualified: reconcile exact receipts or qualify those
prefixes before accepting a successor. No skipping, rewriting or coalescing
predecessors. No activation on production.

### C — 6.12.122.1 native first (implementer3)

Own `os/livepatches/batches/6.12.122/1/`, the new target page
`docs/os/livepatches/6.12.122.md` from `template.md`, and only the corresponding
navigation line in `mkdocs.yml`. Native → .1, `lineage.predecessorBatch = null`.
No older cohort dependency. Select `boot.kernelVersion = "6.12.122"`,
`boot.kernelBuildRevision = 1`, unchanged `os/packages/linux/catalog/6.12.122.nix`:
Linux `94fd94e70368d92109f5191be0ca9c37cbf208fd`, recipe v2, nixpkgs
`58ac2f0e900fb9d4929b18f4e4c5864aeabeb978`, ZFS `481845fca6ae3f61ca2262c1a5693a58ae364650`
with existing free-account patch. Verify selected ZFS mode/config against
fleet evidence before claiming compatibility. No dependency on build 2.

### D and E — existing stacks (source preparation settled, compatibility pending)

* D (owner pending capacity): `os/livepatches/batches/6.12.113/8/`
  and `docs/os/livepatches/6.12.113.md`. Predecessor `6.12.113.7`, payload
  revision 1. Preserve every ordinal .1–.7 and the existing accepted .1 variant
  declaration; that variant needs separate older-boot transition evidence.
  The assessed page only qualifies canonical depth five, not .6/.7 or .8.
* E (owner pending capacity): `os/livepatches/batches/6.12.120/2/`
  and `docs/os/livepatches/6.12.120.md`. Predecessor `6.12.120.1`, payload
  revision 1. The assessed page records no qualified depth.
* Both use the respective unchanged catalog build 1 and exact Linux SHA in
  the table, recipe `retained-113`, nixpkgs `3c1b4aef12b6d7161428c0a4caf721a9ebc69277`.
  Do not substitute current root nixpkgs. Keep integrated and external ZFS
  constructions distinct. Authoring does not depend on prior receipts; release
  suitability on deployed stacks does. Inventory owner reconciles these inputs.

### C/D/E common authoring and acceptance

Begin target/config/closure inspection, descriptors and documentation now on
lead assignment; the canonical payload and final source provenance **wait for
A's exact standalone Linux commit and bytes**. Each owner applies the same
contract below to their directory and page; no cross-version imports, edits to
previous releases, central registry, shared harness, workflow, manager, kernel
catalog or eligibility exceptions. C alone owns navigation. Serialize OS Git
index, hooks, commits, comparison and clean-head checks under lead windows.
Keep per-target output directories disjoint. One combined clean-head discovery
and campaign owner (proposed C) coordinates evidence; no duplicate builds.

* Author normal `default.nix`, `fixes/container-sysinfo-loadavg.nix`,
  `series.nix`, `patches/sysinfo-use-container-loadavg.patch`,
  `qualification/default.nix`. One downstream-only fix, one payload, no CVE,
  no extra fix prerequisite. Payload revision 1, additive `replace=0`,
  `vmlinux` only. Exact provenance, owner IDs and ordered series must agree
  both ways. Document operator constraints, first correcting release, eligibility
  **unqualified**, mixed data, qualification gaps, activation, rollback and
  recovery per template; do not promote predecessor status or store derived
  identities as source goldens. No public fleet identifiers or internal links.
* I compared the complete `do_sysinfo()` body and the `get_avenrun_fake_ns()` /
  `get_avenrun_fake()` region on all four 6.12 pins: byte-identical (SHA-256
  prefixes `08a65c08` and `6b78d5e5` respectively). The same helper declaration,
  native/compat call path and `fs/proc/loadavg.c` are present. .113's syscall
  lines are three earlier. Verify A's canonical `git format-patch` byte for byte,
  SHA-256, Git blob and stable patch ID, `git apply --check` and zero-fuzz
  application to each exact tree, then producer materialization equality.
* Mixed-version safety: the only changed output is a syscall-local snapshot.
  No shared layout, writers, locks, lifetime or surviving object contracts
  change. Old and new task executions can coexist in either direction; old
  tasks can still return host values until convergence. No backfill of earlier
  disclosures. No callback/state migration. No source overlap was found with
  earlier batches; `lineage.functions` and `states` empty only if emitted
  replacement sets confirm this. Stop and return overlaps for explicit
  predecessor/semantic union and inherited oracle review, never guess lineage.
* Derive a strict expected closure from exact configured target evidence;
  inspect `vmlinux`, symbols, disassembly, native and compat callers and any
  inlining/clones. Start with `do_sysinfo` in `kernel/sys.o` as a source
  hypothesis, not proof of the emitted symbol(s). Include existing release-level
  machinery. Account for the new helper call (non-exported symbols via kpatch
  relocation, not an export change). Resolve exact functions, sympos, imports,
  relocations, callbacks, states and object set in the built module; fail closed
  on extra, missing or ambiguous entries. No relaxed validators or placeholders
  reported as admitted. Any adjustment goes through affected checks and review.
* Use the established four generic profiles, both platforms, and tip aging
  class `release` (300 s development, 1800 s release). Preserve all predecessor
  oracles. For this fix use `oracleIds = [ ]` with no fix manifest: host-only
  success cannot establish the tracked branch, and a distinguishing changing
  load differential requires container/workload fixtures and comparing old vs
  corrected behavior, not a deterministic transition-safety oracle. No targeted
  affected-path claim from generic qualification. **Separately** run the actual
  ABI/load product checks below on the captured tip and isolated reversal.

### C/D/E verification gates

1. Quick: check scoped diff/format, patch and page mappings, docs links,
   normalizer/target/lineage evaluation (`os/packages/livepatch-module/tests/eval.nix`),
   actual configured `boot.kernelPackage` producer dry graph and target membership.
   Inspect `os/livepatches/lib.nix`, `os/packages/livepatch-module/default.nix`
   and `os/modules/services/livepatches/default.nix`; no shared-interface edits.
   On the clean committed OS head run `tools/livepatch/discover.sh --plan livepatch-plan.json --matrix livepatch-matrix.json --kernel-version 6.12.113 --kernel-version 6.12.120 --kernel-version 6.12.122`
   (or just the ready base for independent checks); verify exact revision-1 sets,
   contiguous membership, oracles and no .48. Return commands, provenance,
   planned producer and outstanding evidence. No unplanned realizations.
2. After independent review use the dedicated qualification workflow for the
   exact bases/head/lock. Its `tools/livepatch/capture.sh --plan livepatch-plan.json --output livepatch-capture.json --evidence-dir livepatch-evidence`
   and `tools/livepatch/verify.sh --plan livepatch-plan.json --capture livepatch-capture.json`
   must bind one realization per producer, not rebuild per row. Verify release,
   config, source/dev, compiler, kpatch, built-ins, `vmlinux`, `Module.symvers`,
   target IDs, module/vermagic/signature, manifest and structured inspection,
   deriver/requisites and signed cache closure; consumers use the verified
   capture with fallback disabled. No build inputs copied off nodes. Record
   real artifact paths/identities and admission results, distinct from rollout.
3. Run ordinary affected-target CI plus lifecycle, busy, release-aged and
   failure/recovery rows on real `amd-livepatch` and `intel-kvm`, and every
   inherited targeted row. Require whole-set forward and newest-first reverse,
   predecessor protection and exposed oracles, workload progress, refusal,
   cleanup, no fatal noise, and count-closed semantic receipts. No safe held
   frame is assumed or fabricated. Preserve failure evidence, stop on a bad
   identity or closure and diagnose before another expensive attempt.
4. Separately test the *actual* deployed immutable boot/userspace and healthy
   prefix, including variants where present, then switch to the new generation
   with `loadOnSwitch=false`; verify unchanged stack, boot module-tree links and
   recognition. In isolation use `live-patches load N` only for the next tip;
   require `enabled=1`, `transition=0`, `replace=0`, correct release and health.
   Exercise the product path. `live-patches unload N` must reverse just that
   tip and restore the healthy predecessor/native release and its oracles.
   Never force, skip or restart user workloads. Timeout/unknown module/partial
   change: stop, retain state, inspect status/blockers, follow documented
   recovery with a generation knowing the whole stack. Switching configurations
   alone does not unload modules. Refresh inventory before any future rollout.

For **both** stable and livepatch product evidence, `tests/suite/kernel/loadavg.nix`
uses `vpsadminos/common.nix` which selects unstable by default. Override the
kernel version and revision in per-run test modules, verify the actual guest
and captured module state, and select the applicable native/compat, host,
container, sibling and nested-service cases; do not assume all unrelated 6.18
contracts apply to 6.12. Keep these checks separate from generic livepatch
qualification. No production operation, release eligibility or approval is
implied by successful candidate builds or tests.
