# Linux 6.12.121 native affinity update — design and verification brief

Design owner: architect0. Status: source, CI and package-preparation
release accepted by lead; S1/C1/P1 allocated. No builds, tests or code edits were
performed by the design owner. This file is intentionally Git-ignored and
untracked; never force-add it. Lead owns plan/state, allocation and commit windows.

## D2 / C2 current user correction — authoritative replacement for C1 placement

Approval boundary update: the lead has recorded the user's exact conditional
approval for **vpsadminos -> staging after the test correction and workflows
pass**, with targeted verification if rebased. This supersedes older blanket
no-default-integration wording in this brief only for that named repository,
target and conditions. Lead retains approval interpretation, final review and
verification freshness, repository claims and integration execution. This brief
is not an independent approval record; use the exact user wording retained by
the lead. Linux default/series integration, deployment, production activation,
old-livepatch retirement and session lifecycle actions remain outside scope.

The user's later instruction supersedes the earlier exact-version native test
request: the native affinity fix is stable behavior and must be part of existing
CPU-view testing, not a standalone test. This section overrides all C1 statements
requiring the 6.12.121 private test directory, its standalone selector, or a new
generic standalone short-affinity test. Linux/source behavior, old livepatch
contracts, probe semantics and earlier quick/review ordering remain unchanged.
Do not rewrite Linux merely to expose the patch; implementer0 owns fresh public
branch verification separately.

Status: D2 accepted by lead; C2 released to implementer1 with the exclusive OS
history/commit window. No P1 edit or input/toolchain change is required.

### Existing supported interfaces and selected approach

Current `tests/suite/kernel/cpu-view/cgroups-v1.nix` and `cgroups-v2.nix` reuse
`tests/suite/kernel/vpsadminos/cpu-view.nix` and `common.nix`. They are discovered
through version-owned 6.18.49 wrappers; common.mkMachine selects unstable.
Their existing examples assert 6.18 quota clamping and setaffinity semantics,
including above-host quota yielding eight visible CPUs. The 6.12 CPU-view source
instead constructs fresh fake masks across possible CPUs. Retargeting every
existing example to a wide-possible 6.12 guest is therefore unsupported.

Integrate the new raw-affinity examples into the EXISTING cgroups-v2 CPU-view
test and its existing `cpu-view-cgroups-v2` script. Keep the existing `cgv2`
machine and all its existing examples on the selected unstable role, currently
6.18.49. Add one `stable` machine to that same test for the native raw-affinity
context, using the selected stable role and the already established 8-active /
128-possible topology. This combines the former existing and standalone VM
fixtures without adding a test selector, script selector or independent test.
Do not move 6.18-specific assertions onto the stable machine or weaken them.

Promote the existing `kernel/cpu-view/cgroups-v2` registration into shared
`tests/all-tests.nix` and remove its one entry plus wrapper from the 6.18.49
version-owned registration. The generic CPU-view test now owns stable and
unstable role coverage; it survives retirement of either exact kernel. Its
existing cgv2 machine uses common.mkMachine's selected unstable role, with no
fixed 6.18 literal. This is a deliberate role-following change: actual current
unstable package/release remains the same. Keep cgroups-v1's existing ownership,
selection and assertions unchanged. Preserve all unrelated .6.18 registrations.

The legacy `.113` unversioned `kernel/cpu-view/short-affinity` selector no longer
collides, because C2 adds NO generic short-affinity selector. Keep it and
`kernel/cpu-view/short-affinity@6.12.120` unchanged, preserving exact target pins,
native failure and admitted-livepatch success. No gratuitous legacy renaming.

### Exact C2 file boundary

Owner implementer1; lead supplies the OS Git/index/commit window. Allowed files:

- `tests/all-tests.nix`: register existing cgroups-v2 CPU-view test once.
- `tests/suite/kernel/cpu-view/cgroups-v2.nix`: add selected-stable machine and
  pass bounded native-affinity context inputs into the existing shared script.
- `tests/suite/kernel/vpsadminos/cpu-view.nix`: integrate native/IA32 raw-affinity
  context into existing v2 script; optional input defaults preserve v1 unchanged.
- `tests/kernel-specific/6.18.49/default.nix`: remove only the cgroups-v2 entry.
- Remove `tests/kernel-specific/6.18.49/suite/kernel/cpu-view/cgroups-v2.nix`,
  whose exact-version wrapper is superseded by shared role selection.
- Remove the entire newly authored `tests/kernel-specific/6.12.121/` test
  directory: its registration and short-affinity template. It contains only
  this task's standalone test; preserve unrelated files if that assumption changes.
- Existing shared `sched-getaffinity-probes.nix` and
  `sched-getaffinity-to-json.go` remain reused unchanged unless moving the
  existing context reveals a necessary narrow interface adjustment.

Do not change common.mkMachine's defaults globally, old .113/.120 test files,
cgroups-v1, workflows, catalog/pins, product docs, livepatch code or test-runner.
No replacement standalone test, new script selector or new harness/helper
framework. A small optional Nix context argument to existing cpu-view.nix is
sufficient; no generic capability registry.

### Native context invariants

Retain all new native and actual IA32 raw probes, word widths/syscall numbers,
wide controls, short success, too-small virtual EINVAL, alignment/zero negatives,
copy extent/zeroing/sentinels, EFAULT, and ordinary-host controls. Keep quota400
virtual IDs0–3 and guarded quota6500 high-bit rejection in the stable context.
Use dedicated stable-context container/helper names inside the existing script,
so existing cgv2 `machine`/`testct`, quota and cpuset fixtures are not overwritten.
Start/setup/cleanup the stable context through existing test lifecycle hooks;
reuse its existing runscript/probe interface and bounded fixtures. Do not copy
in livepatch admission logic. Keep no patches loaded and native uname checks.

The stable machine selects normal stable mode (`enableUnstable = false`, with
necessary local override of common.mkMachine only), without a literal .121 boot
pin. Expected release/source come from catalog `stableKernelVersion` and its
actual selected kernel package/source metadata, never from observed guest uname.
An unexpected external override must fail identity checks. Update stable-machine
identity assertions to follow future stable selections automatically, retaining
native-success expectations. Derive and verify the existing cgv2 machine's
expected unstable role/package independently rather than confusing the two.
The ordinary CI run currently proves stable6.12.121 with the exact catalog SHA;
source/publication verification remains S1's separate evidence.

### Selection, quick acceptance and history

Ordinary `ci` discovery must list exactly one
`kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2`; its composed script contains
both unchanged existing CPU-view assertions and the native-success stable
context. No `short-affinity@6.12.121`, generic standalone native-short-affinity
replacement, or duplicate version-owned cgroups-v2 remains. Existing cgroups-v1
and old .113/.120 selectors/contracts remain present unchanged. There are two
machines in the existing cgroups-v2 test, with current stable/unstable packages,
and no livepatch producer/capture dependency for the stable context.

Quick evidence, without launching long CI: Nix parse/format; ordinary metadata
selection/uniqueness; actual two-machine kernel derivation and source identities;
rendered combined Ruby syntax; unchanged legacy rendered contracts and cgroups-v1;
old cgv2 assertions preserved; all intended hooks on the final coherent commit.
Reuse unchanged probe evidence. Catalog and full-tree required hooks still apply.
Record exact old/new OS ranges and final diff, no migrations, and the changed
selector/ownership inventory. Fold superseded standalone .121 test history into
its logical test owner where published-history rules permit, keeping truthful
public probe/import provenance and final native-source/catalog pins unchanged.
Lead owns final history disposition and affected-lane independent review.

No long build/VM/CI resumes until corrected complete intended commits and quick
checks pass, followed by affected-lane final review. The subsequent focused lane
uses existing `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2`, with both machines'
actual source identity and all raw-affinity assertions visible in its evidence.
Stop on unexpected producer/kernel builds or identity/ABI failures as before.

## Scope and evidence boundaries

Replace stable Linux 6.12.120 with 6.12.121; carry the complete downstream stack,
add the accepted short-buffer correction as native source, retain older kernels
and livepatch releases, and exercise the native behavior through ordinary CI.
Linux final delivery is version-branch publication, not default/series merging.
No deployment, production activation, default integration or livepatch retirement
is authorized. No new operational/review framework or broad documentation inventory.

The named read-only reference session is sensitive. Its records, runtime evidence
and identifying linkage stay in chat or verified ignored/untracked local files.
Product code must come from independently public repository content or independent
implementation of the user's requirements. Public source below was separately
resolved over canonical SSH and exposed by unauthenticated GitHub commit access.
Never copy private source-session records into product commits or ordinary tracking.

Repository baseline: vpsAdminOS public origin/staging
`281e8cf0263119590c931325f65b04a5ac1ebe5f`. Local `staging` is stale and is not
selection authority. The own OS worktree is
`worktrees/2026-12-06-vpsadminos-kernel-6-12-121/vpsadminos`.

Public product reuse source: vpsAdminOS
`7e09ce8109683e7b16ce8b6b65672a1699a07427`, independently public via
https://github.com/vpsfreecz/vpsadminos/commit/7e09ce8109683e7b16ce8b6b65672a1699a07427 .
Read/import exact files from the canonical repository object, never from a peer
checkout. Its shared Go probe and version-owned 6.12.113/120 short-affinity tests
are reusable product code. Its public affinity patch supplies behavior/provenance,
not a binary or a native source transplant: exclude all kpatch wrapping, body
renames, GCC livepatch pragmas and artificial source-position balancing.

Source preflight owner implementer0 has established exact upstream identities;
see `s0-source-preflight.md` for the complete independently public inventory:

| Role | Exact identity |
| --- | --- |
| Packaged old Linux head | `51d3bf4c5324ac7d915770e82bba230dcd67959d` |
| v6.12.120 annotated tag | `365082d7753d7bc2c5abe62252acfc50e1aaf8d7` |
| v6.12.120 peeled base | `fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7` |
| v6.12.121 annotated tag | `da50981d0dc596f463670330baee92a59aa2a020` |
| v6.12.121 peeled base | `9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4` |

The old downstream range is 50 linear commits. Upstream adds 557 commits.
Native and compat affinity syscall blobs are identical across upstream releases;
6.12.121 still has the unconditional host-size rejection. Scheduler SMT/hotplug,
sched_ext and cpuset isolated-partition changes must be preserved; none supplies
this virtual-mask fix. Do not mark an old patch upstreamed without its exact
upstream equivalent, ancestry and semantic proof.

## Source contract and S1 package

Owner: implementer0, S1 allocated by lead under this accepted brief.
Own the complete Linux port, logical patch history, quick source checks, candidate
publication and review evidence. Files are the replayed downstream Linux range;
the new affinity behavior specifically owns `kernel/sched/syscalls.c`,
`kernel/compat.c`, and the declaration in `include/linux/sched.h`. Other replay
conflicts stay with their original logical owners. No OS catalog/test edits.

Use native `SYSCALL_DEFINE3` and `COMPAT_SYSCALL_DEFINE3`. Keep
`long sched_getaffinity(pid_t, struct cpumask *)` body, prototype and zero-success
contract unchanged. Add one length-aware userspace helper declared normally in
`include/linux/sched.h`, shared by both syscall wrappers. It may live beside the
existing helper; native code has no livepatch producer's source-position constraint.

The helper preserves the existing unsigned host-size classification
`(len * BITS_PER_BYTE) < nr_cpu_ids`. A host-sized request calls the existing
helper unchanged. A classified-short request can qualify only when nonzero and
strictly below the true host byte width (`DIV_ROUND_UP(nr_cpu_ids, BITS_PER_BYTE)`),
so wrapped-large lengths cannot enter the new exception. Use one PID namespace
lookup under RCU and the existing `security_task_getscheduler` gate. Only after
authorization, snapshot `fake_affinity_cpumask(target, mask)` under target pi lock.
No separate quota, namespace or caller-side applicability probe; no second lookup.
Target selection, including stored fake affinity, is authoritative. Host callers
querying virtual children and container callers querying visible tasks follow the
same existing namespace/LSM authority. Hold task lifetime through snapshot only.

A false fake-affinity result rejects the short request even if its real affinity
would fit. Inspect actual bit positions, not popcount/quota: reject any valid bit
at or above `len * 8` using a bounded bitmap scan. Empty masks do not use a
last-bit sentinel as a CPU index. Do not clamp/truncate a virtual mask. Leave
quota/topology, setaffinity, task layout and scheduler state unchanged.

Both wrappers retain ABI alignment (native unsigned long versus compat_ulong_t),
explicit zero rejection, fully zeroed cpumask allocation, capped byte count
`min(len, cpumask_size())`, existing native copy_to_user or compat_put_bitmap,
and freeing on every exit. Native x86_64 uses 8-byte alignment; IA32 uses 4.
Actual IA32 execution must reach compat syscall 242, not merely a native wrapper
whose emitted name contains ia32. No new exported module ABI is required.

| Request | Required observable behavior |
| --- | --- |
| Zero or ABI-misaligned len | EINVAL before lookup/copy |
| Host-sized valid request | Existing helper result, original copy conversion and raw byte return |
| Host-sized missing target / LSM denial | Existing ESRCH / LSM error unchanged |
| Host-sized allocation failure | ENOMEM |
| Host-short allocation, missing target, authorization or nonvirtual failure | EINVAL, no user copy |
| Host-short virtual mask exceeds capacity | EINVAL, no user copy |
| Host-short virtual mask fits | Copy exact capped length; raw syscall returns copied bytes |
| Accepted request with invalid output address | EFAULT through the original ABI copy primitive |

Full zero allocation prevents host-only bits/uninitialized bytes within the
returned extent; bytes beyond the returned extent remain untouched. Faulting
copies may have partial effects as before; no-copy applies to earlier rejection.
LSM may now run for aligned host-short requests that previously failed before
lookup; its denial remains EINVAL and cannot disclose fake state. This is an
intentional internal hook-order change, not identical audit-hook invocation.
Allocation-failure and difficult LSM denial paths may be source-proven with an
explicit runtime gap; do not build invasive fault-injection infrastructure.

Replay from packaged old_head onto exact new_base with GIT_NO_LAZY_FETCH=1,
saved backup refs, rerere reuse disabled, explicit empty/conflict handling and
one old-to-new/equivalent row for every old commit. Read current public
kernel-updates.md: Git 2.54 promisor=false overrides are ineffective; diagnose
classification stalls and recover via an owned scratch repository/read-only
alternates as prescribed, preserving uncertain replay state before repair.
Fold this native correction into its coherent CPU-view logical owner, advancing
that owner's real patch version/history and retaining truthful authorship and
public source provenance. The native correction advances this logical owner
from the highest maintained version to **v37**. S1 established public 6.18.49
CPU-view owner `7a4ebd109a8bbf97893b824101b59d73ab666470`, subject
`[vpsAdminOS] proc: limit visible CPUs in containers v36`, whose message
explicitly connects the 6.12-to-6.18 lineage and records v19–v36 history.
The 6.12.121 source retains the 6.12 v20 implementation plus this native
fitting-buffer correction; it does not import the parallel line's unrelated
quota, accounting, authorization or sysfs changes. Preserve existing 6.12
v16–v20 history, identify the later parallel-line versions explicitly as
provenance rather than claimed 6.12 behavior, and describe v37's native change
and exact public source basis. Historical descriptions must follow the actual
public messages; do not invent or imply the 6.18 changes are present here.
The separate reference helper payload's version does not reset this owner.
Do not carry a later repair/fixup commit as final history.
If ownership cannot be folded without losing an independently meaningful boundary,
return that precise history decision to architect/lead before finalizing history.

S1 quick evidence: Makefile/ancestry, full correspondence/range-diff, whitespace
and conflict-marker checks, original helper equality, native/compat control-flow
and copy review, no kpatch remnants. No compile until review/long-check release.
Publish candidate dated branch over SSH only after final source commits/quick
checks so archive bytes can be fetched for catalog evaluation. Final version
publication waits for final review and exact-head product validation.

## Ordinary CI contract and C1 package — sufficient and independently releasable

Owner: implementer1, C1 allocated by lead after accepted C0. Own these product paths:

- `tests/kernel-specific/6.12.121/default.nix` and
  `tests/kernel-specific/6.12.121/suite/kernel/cpu-view/short-affinity.nix`.
- Public shared `tests/suite/kernel/vpsadminos/sched-getaffinity-to-json.go`.
- Minimal import of the public `tests/kernel-specific/6.12.113/` and
  `tests/kernel-specific/6.12.120/` short-affinity registration/test files,
  preserving their native-failure/livepatch-pass behavior and exact-force pins.
- A small shared probe packaging/helper file only if it removes real duplication;
  own any necessary probe extension used by the new test. No framework redesign.

No edits to `.github/workflows/*`, livepatch payload/manager/qualification code,
6.18 tests, general product docs, catalog or shared CPU-view topology defaults.
If a concrete missing registration requires a shared loader change, report the
need first; existing version-owned discovery already supports this layout.

Current origin/staging lacks the old tests, so import only public product files
from the exact source above. Preserve the legacy 6.12.113 selector
`kernel/cpu-view/short-affinity` and existing 6.12.120 selector
`kernel/cpu-view/short-affinity@6.12.120`; add exactly one new
`kernel/cpu-view/short-affinity@6.12.121` template instance. Keep tests tagged `ci`
and `expectFailure = false`. Version-specific registration explains that it
binds the native fix to this exact kernel as stable moves. Ordinary CI's existing
`tests/all-tests.nix` discovery and `-t ci` path must select it without flags,
qualification overlays, a bespoke workflow or admission file.

The new 6.12.121 test always expects native short success, never branches on
presence of a livepatch admission file. Explicit kernel selection and
`enableUnstable = false` must override the imported CPU-view machine's unstable
6.18 default. Disable livepatch loading for this native contract and assert no
loaded patch, exact unsuffixed uname release and booted security-evidence Linux
revision equals the 6.12.121 catalog pin. Keep 6.12.113/120 behavior unchanged.

Reuse public static Go amd64 + 386 raw syscall probe packaging; no cross libc or
guest compiler. Keep raw return/errno/word-width/CPU-bit fields. If extending the
probe, preserve its original one-argument behavior/JSON fields so old tests are
unchanged. Add only bounded options needed for negative/copy checks; avoid a new
harness. Prove real IA32 execution, not a skipped binary. Setup/ABI failures fail
the test rather than counting as the expected EINVAL result.

Use the existing practical topology: 8 active CPUs, host possible IDs 0–127,
container quota 400 (virtual IDs 0–3). Assert host possible/present/online,
container virtual possible/online, exact wide result 16 bytes, exact native and
IA32 8-byte success and CPU bits [0,1,2,3]. Also exercise IA32 4-byte alignment
where useful. Assert ordinary-host short EINVAL and wide success on both ABIs.
Add inexpensive zero/misalignment and too-small-virtual-mask checks, sentinel
extent/zeroing and successful-path EFAULT controls within the same focused VM
where faithful existing interfaces allow. An existing quota value yielding more
than 64 visible virtual bits on the 128-possible topology can exercise an 8-byte
rejection; assert the actual visible mask first. Public 6.12
`online_cpus_in_cpu_cgroup` computes the minimum positive ancestor quota/period
rounded up, and `fake_online_cpumask` walks possible CPUs, not active CPUs. Thus
`osctl ct set cpu-limit <id> 6500` can supply mask 0–64 on this topology. Assert
that exact 16-byte wide mask before the 8-byte rejection, use a fresh runscript
process without taskset/setaffinity, and restore quota 400 afterward. A stored
fake mask is inherited through fork and intersects active CPUs; an ancestor
quota can also reduce the result. Those are fixture failures to diagnose, not
permission to weaken the wide-mask assertion. Do not fake a sparse mask by
editing kernel memory; sparse/high-bit correctness also requires direct source
review. Invalid PID/LSM ordering and allocation failure need explicit source
coverage where a faithful bounded runtime fixture is unavailable.

Quota/topology suite coverage is separate: the 6.18 shared common helper cannot
silently stand in as 6.12.121 evidence. The new exact-target test owns the required
wide-host/virtual-view/quota and host controls; use the existing 6.12-compatible
kernel selftests/ordinary stable lanes for broader topology behavior. Do not
retarget 6.18-only contracts or import their assumed 6.18 interfaces.

C1 dependencies: public source fixed and native behavior settled, so edits,
probe syntax and rendered-Ruby checks can begin now. Complete Nix registration
and selected-kernel evaluation require P1's 6.12.121 catalog entry; keep that
blocked rather than make a fake pin or temporary committed catalog. Shared OS
Git/index/commit operations use lead windows. C1 quick acceptance: exact three
unique selectors; new one selected once under ordinary `ci`; each old contract
unchanged; no capture required; exact guest package selection; Nix formatting,
Go syntax/build as bounded quick check only after lead releases checks, rendered
Ruby syntax, required hooks. Submit exact changed-file/source import inventory,
checks, final revisions and whole-history/migration evidence. No VM before review.

## P1 catalog and compatibility preparation — independently bounded package

Owner: implementer2, P1 allocated by lead with capacity confirmed. Own only
`os/packages/linux/catalog/6.12.121.nix`, the stable selector in
`os/packages/linux/available-kernels.nix`, and own ignored/local check evidence.
Keep unstable 6.18.49 and all old entries unchanged. Source/inventory preparation
can begin with fixed predecessor; final pin/commit waits on S1 candidate SHA and
GitHub archive-byte hash. No speculative temporary pin. No lockfile/config repo
updates or toolchain upgrade. No tests/CI product edits.

Carry predecessor effective configuration/features and package-layer decisions:
old catalog Linux archive hash `sha256-TsKx9JuHExFiZ40YfscNXNoU1I4XPx6KPv6NKm/Nsxc=`;
ZFS revision `481845fca6ae3f61ca2262c1a5693a58ae364650`, hash
`sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=`, builtin patch
`os/packages/zfs/zfs235-free-account.patch`. Linux default adds bridge_stp_helper;
manual-config adds applicable randstruct seed patch; version-owned package patches
must be inventoried separately, not assumed carried by Git replay. The actual
catalog-to-builder data flow is authority: ZFS user and builtin source/config
paths and external mode must be inspected; retain any existing parity controls.
Do not silently expand catalog field propagation or enable livepatch features.

Pin full final Linux SHA and SHA256 of downloaded archive bytes using fetchurl's
URL `https://github.com/vpsfreecz/linux/archive/<sha>.tar.gz`; no unpack/NAR hash.
Use `nix store prefetch-file --json`, then realize only the selected `.src` to
prove the actual source input without compiling. Set dateAdded to UTC first
catalog-add date, not upstream release date; preserve older retention dates.

Record the actual root Nixpkgs input: `root.inputs.nixpkgs` resolves to
`nixpkgs_2`, revision `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`, NAR hash
`sha256-ZFSdGT2a6iMRkmZY7tVc6Tuxuh2+udijk/COzwU+9Uo=`. The separately locked
`e4bae1bd10c9c57b2cf517953ab70060a828ee6f` belongs to impermanence/home-manager,
not the kernel root package set. P1 owns the evaluated full relevant flake graph,
resolved stdenv/build compiler/binutils paths/versions, config derivation/path,
Linux src and kernel drv/out/dev paths, builtins-config dev path, and ZFS
builtin/user/external drvs and source hashes. The 6.12 common config sets
NR_CPUS=384; verify final generated IA32_EMULATION/COMPAT, CPU virtualization,
and relevant GCC plugin options rather than infer them from old artifacts.
Same compiler/config hash matters for cache reuse. Do not accept a mismatched
cache artifact merely because uname says 6.12.121.

P1 quick checks after code/check release: formatting, catalog checker with current
UTC/base/index under its intended mode, stable/unstable/full retained catalog
identity evaluation with IFD disabled where possible, exact source realization,
ZFS mode/package parity evaluation, CI target derivation evaluation. Record any
IFD/build prerequisite as a dependency and stop unexplained realization. Product
checks use ordinary `ci-toplevel-kernel-6_12_121` (includes kernel dev and builtin
config dev) plus existing stable CI. The kernels workflow does not trigger on
an ordinary feature push; ordinary CI does. No extra workflow is needed.

## Verification order, acceptance and limits

1. S1/C1/P1 complete their quick checks, commits, import provenance, complete
   old/new ranges, final diff and no-migration conclusion. Consolidate one final
   Linux/catalog pin. Source review covers helper authorization/copy/error edges
   not faithfully available as runtime tests. Lead invokes mandatory independent
   review after all intended substantive commits and quick checks, before long
   integration tests. Earlier reference reviews do not certify new exact heads.
2. Evaluate/dry-plan exact final source graph and selected CI closure. Lead uses
   installed monitor skill/utility for uncertain or >1 minute runs. Source-only
   fixed-output retrieval is distinct from compilation; describe each honestly.
3. First long lane: build the exact standard kernel CI closure through
   `make OUTPUT=ci-toplevel-kernel-6_12_121 toplevel` or ordinary CI's equivalent,
   with its reviewed Linux/OS/input/config/toolchain/ZFS identities. One explicit
   build is expected for intentional new kernel source, recorded as such. Inspect
   cache availability and required outputs first; do not accidentally build old
   kernels, livepatch producers or alternate configurations.
4. First runtime lane: native `kernel/cpu-view/short-affinity@6.12.121`, then the
   existing relevant stable kernel/module and ZFS boot-mode lanes. Use
   `./test-runner.sh ls` for exact current names and evaluated guest identities.
   Required evidence: both ABI probes and all new affinity controls, quota and
   virtual/host topology, no patches loaded, exact running source/release, kernel
   module resolution/loading, paired built-in and external ZFS boot/data integrity.
5. Ordinary CI at exact final OS head must include the new version-owned test.
   Reuse unchanged focused results within their proven derivation/input scope;
   no duplicate full run solely for confidence. Full ZTS is not automatic: justify
   only if changed ZFS/kernel interfaces or failures demand it. Existing unaffected
   release qualification is not rerun or represented as newly certified.

Plan bounds: quick source/syntax/selection batch targets minutes, no kernel or
producer realization. Kernel build may take hours and uses existing workflow
480-minute ceiling; monitor progress and resource/cache identity. Focused affinity
VM target is one VM/minutes after cached image preparation; stop first unexpected
result rather than unmodified retry. Existing CI uses its workflow timeouts. Any
failure returns to its package owner for bounded diagnosis of root cause and
related paths before another costly run; change only affected inputs/checks.
Unexpected kernel/config/producer builds, wrong guest/source, missing IA32 ABI,
new fatal kernel noise, cache mismatch or unverifiable source identity stop the
batch immediately. Preserve exact drv/input/log/command identities and reconcile
unfinished effects before restart. Do not weaken assertions for a green result.

## Publication, compatibility and recovery

After review and exact-head product validation, inspect canonical Linux remote
`git@github.com:vpsfreecz/linux.git` `refs/heads/vpsadminos-6.12.121`. If absent,
publish the verified head there and reread equality; if already equal, retain it;
if different, stop without force/repoint and resolve the prescribed version-suffix
convention. Retain dated source feature/backup refs. Do not create downstream tags
or update default/series aliases. Record full remote/ref/SHA and consuming OS
commit/hash. OS stays published on its dated branch pending separate integration
approval; this is not session completion.

No persisted formats, user API, message protocol, database schema or container
state migration is intended. Mixed node kernels remain supportable; the corrected
query behavior arrives only after an eventual authorized reboot into the new
kernel. Older kernels/livepatches remain available and independently exact-target
bound. Rebuild modules against the new kernel; never reuse old module directories
or livepatch binaries. Do not enable new ZFS pool features. Existing generations
and retained catalog entries provide rollback only with compatible persisted
state and available exact closures. Later deployment requires separate machine
ownership, staged rollout/reboot and effect verification; none is released here.

An interrupted replay retains backup refs and reconciled rebase/index state;
abort only the owned replay if needed. Build/test failure preserves logs/paths,
returns to the owning package and cannot change source pins silently. A source
head change invalidates its archive hash and affected build/runtime evidence;
refresh one final pin and perform required affected review. Leave all sessions
open and all reference sessions untouched.

## Remaining gates, not design blockers

- S1/C1/P1 are allocated; lead supplies exclusive short commit windows.
- S1 must supply final Linux head/archive; P1 must establish actual config,
  toolchain and ZFS package identities, not merely plausible compatibility.
- C1 full metadata checks wait for the real new catalog entry.
- Exact old/new logical owner mapping and final patch versions belong to S1.
- Independent review, exact-head build/VM/ordinary CI, archive source realization
  and final Linux version publication remain unperformed.
- No deployment, integration or old-livepatch qualification claim follows from
  this brief. General product documentation needs no test-inventory addition;
  comments/registrations own test rationale; exact execution records stay here.

Stable session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-06-vpsadminos-kernel-6-12-121/
