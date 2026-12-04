# vpsAdminOS release-26.11 port

Architect-owned implementation and verification brief, 1 December 2026.
Lead accepts releases and allocates execution; this file does not grant merge,
deployment, publication or session lifecycle authority.

**Current priority, 4 December:** the additive container-only package at the end
of this document supersedes further broad host-port work. Preserve the completed
host-port branch and its evidence; it is not the container delivery branch.

## Current package: retain compat sysinfo without a musl toolchain, 4 December

**Owner6 completion receipt, awaiting independent review:** clean
`5032301eb4e801a0bf0e49bfc121c4b52325ace1` on cd690392; four owning paths and
all original callers/assertions unchanged. Owner reports the actual1002-record
helper graph excludes specialized i686-musl GCC/binutils/musl, with existing
native Go1.26.10 and only the helper needing realization. Built ELF32/static,
Go386 integer/ABI tests and actual syscall116/error checks passed. Original
command39614 remains exit1: its verifier expected writable0755 on an immutable
Nix-store executable. Correcting only that expectation to0555 and consuming the
remaining saved-evidence suffix passed without rebuilding or reexecuting the
probe/trace. Keep the original failure and both scripts. This is owner-reported
evidence, not architect independent review; native cgv2 integration remains
unrun and subject to review/cost/admission. No new design gap follows from the
normal store-permission correction.

**Final scope and sufficient implementation brief:** retain every native and
32-bit compatibility assertion; replace only the tiny C probe and its build
with standard-library Go targeting Linux/386 with cgo disabled. The user's latest
"let's keep the 32 bit test ... find a better way" supersedes the briefly proposed
deletion; no deletion was implemented. The cache-publication recommendation
below is deferred. This package grants no CI control, publication or integration.

Implementer6 owns the lead-released isolated `vpsadminos-compat-sysinfo` worktree,
branch `2026-12-04-vpsadminos-compat-sysinfo`, starting at exact
`cd690392be4d0ced6d2f1e268ababdd2d6e6cd3a`. Container e652 and selector cd690392
remain unchanged ancestors. Make one normal logical commit with declared hooks.
Only four paths are needed under `tests/suite/kernel/vpsadminos/`: change
`common.nix`, replace `sysinfo-compat-to-json.c` with
`sysinfo-compat-to-json.go`, and add a small `sysinfo-compat-to-json_test.go` for
the integer/ABI boundary. Do not edit memory-view/loadavg assertions, callers,
selection, kernel choices, native Python sysinfo, runner or workflows.

Use the native `pkgs.go` through `pkgs.stdenvNoCC.mkDerivation`, retaining
`compatSysinfo`, pname/version and `$out/bin/sysinfo-compat-to-json`, installed
as0755 and normally normalized to0555 in the immutable Nix store. Keep the
existing0755 chmod at the copied `/scripts` execution path unchanged.
Keep a directly referenced source file, `dontUnpack` and `strictDeps`. Set
`CGO_ENABLED=0 GOOS=linux GOARCH=386 GO111MODULE=off GOTOOLCHAIN=local`, writable
temporary GOCACHE, and no module/network resolution. Compile the explicit Go
file with `go build -trimpath -ldflags=-linkmode=internal`; no external linker,
`pkgsi686Linux`, `pkgsStatic`, new input, module manifest or vendor hash. Respect
the admitted build core limit. A nearby Nix comment should explain that the
native Go compiler emits the real static i386 probe without a musl cross compiler.
Existing Go applications use buildGoModule for their module dependencies; this
single standard-library file needs only the already supplied native compiler.

Call `syscall.Sysinfo` on `syscall.Sysinfo_t` directly. Installed Go1.26.10's
generated Linux/386 wrapper calls `RawSyscall(SYS_SYSINFO, ...)`, syscall116;
its struct has int32 uptime, uint32 memory/load fields and Unit, size64, Unit
offset52. This is the kernel compat path, not a native64 proxy or hand-built ABI.
Emit exactly the existing six JSON keys in their existing order and types, plus
newline: `word_bits` from the actual Go word width, three unsigned `loads_raw`,
`bufferram`, `totalswap`, `freeswap`, `mem_unit`. Widen both multiplicands to
uint64 before multiplying each memory counter by Unit. A small output function
accepting the struct and writer permits meaningful boundary tests; do not add a
syscall abstraction or helper framework. On syscall failure write the actual
error to stderr with `sysinfo: ` prefix and newline, exit1 and emit no JSON.
Use Go's native errno text: no caller parses its English capitalization.
No EFAULT capitalization shim, libc or errno translation is needed.

**Cheap binding and checks:** primary02c's already present source
`/nix/store/x57v49jzlx8bq09f3jcm5xcp1494kn4s-source` sets `go = go_1_26`, version
1.26.10. Saved e652 metadata binds ordinary Go drv
`rdbpsbkv8hzclm8xv9h6iwasmilj58yv-go-1.26.10.drv` to present output
`/nix/store/gh3yzw1pqfg8g8q6fmsqasrdb1gn5hvz-go-1.26.10` and existing ctstartmenu.
This is source/store evidence, not yet the new helper's evaluated dependency
receipt. Lead permits this one quick metadata query after checking the base's
primary pin still matches; stop at60s or a missing input, without acquisition:

```sh
timeout --signal=INT --kill-after=10s 60s nix eval --json --offline --impure \
  --no-write-lock-file --max-jobs 0 --cores 1 \
  --option allow-import-from-derivation false --option substitute false \
  --option builders '' --option fallback false --option eval-cache false \
  --expr 'let p = import /nix/store/x57v49jzlx8bq09f3jcm5xcp1494kn4s-source { system = "x86_64-linux"; config = {}; }; in { packageVersion = p.go.version; compilerDrv = p.go.drvPath; compilerOutput = p.go.outPath; }'
```

Owner6's initial pure form refused the absolute store-source import; its original
error is retained. The corrected offline impure query established the expected
locally valid Go output, but an `outPath`-named result coerced the whole object
to a string. The spelling above corrects both issues for reference only. Do not
repeat that query: the prepared actual-helper projection uses neutral field
names and supplies the remaining compiler version/DRV binding once.

Before helper realization, owner prepares one bounded offline helper metadata
projection from the actual common.nix and ordinary primary package set, then
native derivation metadata/dry-run. Require the exact Go output locally valid
or a declared available substitute; reject any missing compiler/bootstrap or
i686-musl compiler/binutils build. Recursive metadata may contain ordinary
native toolchain recipes behind the already built Go package; this is not a
request to realize them. Acceptance proves the specialized chain absent from
the helper's build graph, not merely absent from a warm missing-work list.

Quick source checks are gofmt, Nix parse/format, diff and normal hooks. The
small committed Go test exercises actual emitted JSON with zero, ordinary and
max-uint32 counters/units, exact uint64 products above2^32 and2^53, raw loads and
all six keys; decode as integers, never float64. Run it as GOARCH386 and check
the struct size/essential offsets and actual word width. Do not build the old
C helper for comparison. Prepare one monitored helper build/test/ELF receipt:
one Nix job/two cores, about seconds to a few minutes,300s ceiling plus10s grace,
2GiB RAM and2GiB temporary space. Bind output to its drv and inspect ELF32,
EM_386, absence of PT_INTERP and DT_NEEDED with available native readelf.
Execute that output, validate JSON and trace syscall116 with existing strace;
inject EFAULT once to check exit1, empty stdout and `sysinfo: bad address`.
No architecture fallback; no compiler/source acquisition on an unexpected miss.
Staticness and cost remain checks to pass, not assumptions from CGO_ENABLED.

After all intended changes and quick checks pass, commit and obtain independent
review of ABI/arithmetic, exact caller/assertion preservation and dependency
removal. **Revised affected runtime:** run only the existing unmodified
`kernel/memory-view/cgroups-v2#memory-view-cgroups-v2` script. The runner's
path/tag/label filters select TestScript objects; ExampleConfiguration only
supports order, and ExampleGroup evaluates all unskipped examples. There is no
ordinary per-example filter. Do not invent one, mutate example groups through
debug internals or copy the test body into a shorter harness.

This one existing test exercises the installed helper on the host and through
the unchanged `/scripts`/`osctl ct runscript` path inside Alpine containers,
including actual word_bits32, unconfined buffers, virtualized buffer zero and
native/compat swap equality for zero, finite and unlimited limits, both without
and with host swap. It covers the changed binary's integration boundary. The
direct strace/JSON check must additionally compare the helper's emitted raw
loads and scaled buffer/swap fields to the actual captured syscall result; use
strace's decoded integers, not a timing-sensitive second syscall. The committed
boundary tests cover nonzero/max loads and arithmetic beyond32/53bits. Together
these preserve the probe's raw-load contract without repeating unchanged kernel
load rise/decay, nested-cgroup, restart and isolation scenarios. No kernel code,
controller selection, native probe or native/compat assertion changes here.
The cgroups-v1 controller matrix is likewise unchanged; a second VM would
repeat this binary boundary with another unchanged kernel controller. These
checks do not claim new passes for the omitted matrices; their source remains
byte-identical and they continue to run in ordinary CI.

Prepare the ordinary command, not executed or runtime-admitted by this brief:

```sh
./test-runner.sh test --fresh --jobs 1 --stop-on-failure \
  --test-config tests/test-configs/ci.nix \
  --state-dir <fresh-owner-state-directory> \
  'kernel/memory-view/cgroups-v2#memory-view-cgroups-v2'
```

First cost only its actual JSON closure, public runner and source snapshot
without realization. Disclose missing artifacts, normal container image/package
downloads and capacity before lead's ordinary monitored admission; no surprise
kernel/compiler production. Saved successful0b63 ran this test in608.41s,
including cleanup, on a different revision/runner. With cached prerequisites,
plan about10minutes runtime, a20minute runtime ceiling plus native cleanup,
8vCPUs and8GiB RAM/shm for its one VM. Preparation gets its own finite budget
from actual missing work; do not hide it in the runtime estimate. Stop and retain
evidence on preparation/assertion failure or unexpected production. The earlier
three-test50minute/90minute proposal is superseded, never admitted. No full112
campaign, runtime framework or active-CI action is required.

No schema, persistence, API, kernel runtime or deployment change; no migrations
or fleet coordination. Reverting the single test-helper commit restores the old
probe, with its old build cost. Existing native/compat assertions are the runtime
contract. The test-local Nix comment plus this design/evidence is sufficient
documentation; no new product guide is needed. All work so far is source/store
inspection and this brief, with no evaluator, build, VM or CI action by architect.

## Current diagnosis: slow main-CI preparation, 4 December

**Conclusion:** exact e652 run47338434318/attempt1 has a confirmed gap in test
dependency cache coverage. It builds an i686-musl compiler chain and test-specific
ZFS variants before the normal all-selected-tests prebuild barrier permits VMs.
This establishes substantial avoidable repeated cold-build cost, not a complete
attribution of every elapsed minute or proof that the guest patch caused it.
No additional evaluator is needed to choose the cache correction below.

The existing batch `qsc8wkdml9qmzqs5dsd08ivj542wxmsn-os-test-prebuild.json.drv`
contains15,804 derivation records. Eleven selected kernel JSONs depend on
`vfsa3mlhnsvwix2r1yd8rdkwicdq9xni-sysinfo-compat-to-json-static-i686-unknown-linux-musl-1.drv`.
Its source is common.nix:70 and a separately copied C file, not the whole Git
checkout. Its i686 static stdenv depends on binutils `2zm8...`, bootstrap GCC
`zndq...`, musl, then full GCC `m5g5...`. Existing local producer logs give build
phase durations8m40,27m38 and7m56 respectively. The stored dependency graph
orders these phases serially:44m14 of compilation on this chain alone. This is
not a sum of overlapping independent builds. Bootstrap configure/install and
binutils unpack/install add time; do not combine this with the Nix client's
38m43 CPU as though it were a measured non-overlapping evaluation phase.

Three actual additional ZFS builds are bound to their consumers: external
module `pld70...` to zfs/boot-modes and production-manager-stack; userspace
`n3r...` to system/install-zfs; userspace `vhbd...` to zfs/mmap-write-truncate.
The latter two retain/patch bundled test helpers through distinct postInstall
overrides, producing separate full package builds. Their build phases were
about one minute each plus autoreconf/install/fixup; the external module's
configure/build phases were1m50/1m30. They can overlap other work and are not
added to the compiler-chain total.

Substitution works: the exact prebuild log records432 copies from
cache.vpsadminos.org and1023 from cache.nixos.org. The configured caches match;
the client supplied max-jobs11, and the recipes do not disable substitution.
During diagnosis, HEAD requests for the bootstrap GCC, binutils and static
helper main outputs returned404 from both caches (zero artifact bytes). The
three ZFS outputs also returned404 from the vpsAdminOS cache. These are current
availability observations, not reconstructed historical HTTP responses.
ci.yml publishes only the ordinary ci-toplevel runtime closure; the native test
job does not publish its prepared closure. Test-only outputs are consequently
left in whichever runner built them. The realized prebuild manifest
`/nix/store/qzkwgrgfjpsy6f99xqd0c1bs6whv9c04-os-test-prebuild.json` has all four
helper/ZFS outputs in its actual runtime requisites, verified without rebuilding.

Owner2's historical comparison bounds attribution. Successful staging0b63 run
47224508810 prepared the same112 tests with max-jobs11 in35m39.41 on runner1.
The subsequent automated7d55 host-input update8c5->02c precedes the container
patch; relevant test/runner/workflow source is unchanged. Exact baseb4f6 run
47319055388 on runner3 failed after38m16.38 during prebuild on a GitHub Linux
archive HTTP429, before any VM. Its retained log already contains the exact
current external-ZFS `pld70...` plan and `n3r...` userspace build. It does not
establish the old compiler/helper identity or cache state: absence from a
missing-work plan is not evidence that a producer was unselected or different.
There is no successful post-pin baseline in the bounded retrieved history.

No new test coverage, disabled global substitution, changed max-jobs policy,
current lock stall or resource exhaustion is demonstrated. The same test code
and count, pre-feature pin update and exact prior ZFS matches prevent assigning
this cost to the guest change. Old compiler identity, prior runner-local store
retention, precise evaluation time and the cause of every extra minute remain
unknown. Do not open an old-input evaluation or GC/resource campaign merely to
fill those limits. The existing CI observer remains the sole activity owner.

**Smallest corrective recommendation, not an implementation release:** let the
normal runner retain/export its already-built prebuild manifest via an explicit
caller-owned output link, and have ordinary native CI publish that exact closure
through the existing cache-copy mechanism before its normal state cleanup.
Reuse the current selection, producer and source/lock context; add no second
package list, factory, selector or dependency registry. Keep default root cleanup
unchanged when export is not requested; keep the exported root valid through
copy and remove it through the attempt's existing cleanup. A failed preparation
must not advertise a complete result. Publishing valid prepared outputs can be
independent of later VM assertion outcomes. No credentials enter runner APIs.

This covers the actual static helper and ZFS variants without rebuilding them
on another runner solely because they were never published. It does not remove
the first build after a genuinely new compiler/helper input, nor prove that
evaluation is cheap. Cache transfer/storage for the selected image closure is
unmeasured: the owner must prepare a metadata-only missing-output/size estimate
before copy; do not hide that cost or launch publication from this diagnosis.

Faithful low-cost validation is the existing prebuild/CLI/GC-root tests extended
for opt-in export, failure and cleanup ownership; verify that exported selection
and producer are unchanged. Use the realized manifest's requisites as the cache
coverage contract. After separately authorized publication, verify metadata for
the four outputs and consume the next ordinary CI preparation timing/build list;
do not rerun or alter the active attempt to manufacture a performance result.
No parallelism retuning, timeout increase, source pin adoption or test weakening
is recommended by this evidence.

Evidence remains in containers `.gems/final-composition/`: slim existing-store
graph `main-prebuild-e652.drv-graph.json` (SHA2561fa90a32d92ddd8d0a9c9e2d28a387634064feb6ccf8af44c757a1d58cb679fe),
successful raw job log `main-prebuild-47224508810-a1.raw.log` (SHA2567aec6fcfc7fe8076e19dde2c339dffcf23a0787a7143f05355052ba79e55e27f),
and owner2's `main-baseline-47319055388-a1.*` failed-base artifact receipts.
All diagnostic commands are joined; no target evaluation, realization, VM,
cache publication, source mutation, restart or CI control was performed.

## Scope, baseline and source disposition

Finish the vpsAdminOS nixpkgs port in our own worktree, preserving supported
host and container behavior. Only `vpsadminos` application changes are in scope.
Do not change fleet configuration, kernel versions, livepatch releases, dependency
projects or verification infrastructure without an evidenced blocker and lead
scope decision.

Our branch `2026-12-01-vpsadminos-nixpkgs-2611` starts at staging
`dbd38e95490e319f0042302c1baac101c5b490b8`. Worktree:
`worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos`. Initial tracking was
committed at workspace `fc53ebc89`. Source session sensitivity was checked using
the installed private-marker contract and is ordinary. It remains read-only.

The initial base remains provenance. The completed source-equivalent refresh onto later staging
`c02023fb91aca5dcf098b67ebe43861c23d53bde` is specified in
[Staging refresh](#staging-refresh-preserving-the-five-member-retained-stack)
below; it does not change the selected nixpkgs snapshot or reopen H/G/V.

[P0-provenance.md](P0-provenance.md) accounts for all eight prior commits from
`e9d55bada43c888ae91139d549d156a0831817de` to
`7d58228a64f4d5af44cb72206e84552442495bb6`; the prior project worktree is clean.
Its recovery stash and partly uncommitted tracking remain untouched. Reconstruct
justified logical changes against our base; do not cherry-pick the obsolete
monolithic flake or replace current gem/kernel metadata wholesale. Fold caused
repairs into their logical owner. Preserve attribution and map retained/reworked/
omitted prior commits in the final review packet. No migrations are planned.

The requested primary URL is `github:NixOS/nixpkgs/release-26.11`, locked to
verified snapshot `3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495`. Obtain its actual
NAR hash and timestamp through Nix; do not reuse the prerelease hash. Preserve
the updateable original ref and all unrelated source input identities, including
independent unstable `e713fda5ec9fad59317d86214b1ee646a11896ea`. Compare the
resolved graph to our new staging base, not the old feature. A later intentional
snapshot change requires one updated logical pin and affected checks.

**H0 released and accepted by lead:** implementer1 owns only this root
`flake.nix`/`flake.lock` mutation first, without a commit or host-module edits.
Report the exact complete input receipt to V/G and lead; it becomes the final
H logical pin rather than a separate transitional update stream. H0 is now
accepted: actual NAR `sha256-xcFPCx9jwVrzyrPS6SuFmnaHUbNlw9C5qQWEfx/ksBg=`,
lastModified `1796113894`, original ref `release-26.11`; only the semantic primary
node changed. The lead accepted and dispatched V, G and full H. Their current
execution status and index windows remain in the lead's package table.

## Cross-cutting compatibility and recovery

- Preserve runit, public module/helper interfaces, `system.stateVersion`, selected
  kernel catalog/profile defaults, ZFS feature defaults, pool/container state,
  API/protocols and guest allocations. No synchronized node upgrade is intended.
- Keep `lib.vpsadminosSystem` callers with externally supplied `pkgs` working;
  a root-input change alone does not upgrade a configuration channel. Preserve
  `system.build.dist` outputs and initrd/network recovery interfaces.
- Keep historical guest modules and independently locked guest inputs. Existing
  guest files are not rewritten on host upgrade; fresh-image initialization
  remains copy-if-absent. Never bump an existing guest's stateVersion.
- Do not retire or repin the production-origin impermanence transition
  `2abbe3cc1c102a4b39022d3f73ef4a432ad4d616`. It protects real old-writer state
  on both cgroup modes. Missing cache/flakiness is not retirement evidence.
- Any future rollout retains an exact bootable previous closure and pool/data
  recovery path; avoid pool feature upgrades. Old software does not undo data
  writes or new on-disk features. This port makes no deployment or actual
  old-installed-host rollback/backup-restoration guarantee from eval alone.
- Before host checks, unset `VPSADMINOS_CONFIG`: a null public helper argument
  currently allows that environment fallback. Do not broaden this port to fix
  the independent helper semantics without a concrete acceptance dependency.

## Released sufficient packages

These are complete technical boundaries ready for lead allocation. Their owners
are proposed retained members; the lead's package table records actual dispatch,
acceptance and index windows. Disjoint edits can proceed together; commits,
rebases and shared generated output mutations have one lead-designated owner.

### V — release identity and source gem metadata

Proposed owner **implementer0**; sufficient now. Compatibility surfaces are
identified; no Ruby version/native dependency change is selected. V is independent
of guest/host Nix edits, except generated tools run after the primary lock settles.

Files: `.version`; version constants/man headers and `tools/osctl-env-exec` gemspec
actually selected by `make version`; version examples in `image-scripts/README.md`
and the command's existing README/setup/workflow paths only where relevant;
`os/packages/*/{Gemfile,Gemfile.lock,gemset.nix}`; `PORTING.md` correction to the
current source-gem procedure. No Ruby behavior, third-party dependency update,
`.build_id`, upload or shared helper refactor.

Run the existing `make version VERSION=26.11`, inspect its diff, and preserve
historical release references/state versions. Set local packaged Gemfile exact
requirements to 26.11.0: the generator restores these original requirements and
the version target does not update them. Use the current source-gem generator
(`make -B gems` if directory-named targets would skip), including osctl-env-exec;
do not transplant the old generated set over current dependency metadata. Keep
version identity and generated metadata as separate logical commits, with the
required subject-only generated message. Reconcile PORTING.md's obsolete
build-id/upload instructions with the actual Makefile and source gem builder.

Acceptance: every source version, local Gemfile dependency, normalized lock and
gemset agrees on 26.11.0; third-party pins/hashes remain unchanged unless a
specific necessity is reported; no historical source/state defaults rewritten.
Run required format/hooks plus compact source/lock/gemset consistency check and
`os-eval` drvPath after H's final lock. Report exact base/head(s), generated path
inventory, dependency delta, commands/results and docs checked. Lead applies
the user-facing writing skill to relevant prose before commit.

### G — release-correct guest templates and image routes

Proposed owner **implementer3**; sufficient now. Root host `flake.nix`/`flake.lock`
belong to H; G consumes the settled exact primary lock for final eval. No dependency
on host boot/firewall implementation.

Files: `nix/flake/{outputs,packages}.nix` guest wiring; guest persistence wiring
in `nix/flake/checks/default.nix`; `os/lib/nixos-container/**` limited to templates,
the new historical input record and new 26.11 leaf; `image-scripts/include/nixos.sh`;
new `image-scripts/images/nixos-26.11{,-impermanence}/{build,config}.sh`;
numbered entries in `os/configs/image-repository.nix`; existing
`tests/nixos-container-*` and relevant fixtures; `docs/containers/nixos.md`.
No `os/Makefile` change: its suffix selection already suffices. No generic image
repository service rewrite. H must not edit G's flake wiring concurrently.

Contracts:

1. Generic `template`, `template-stable` and corresponding impermanence outputs
   track primary 26.11. Add explicit 25_11/26_05/26_11 plain and impermanence
   outputs; numbered image scripts select the matching output. Explicit unstable
   retains its own input. Reject unknown channels before build/source copy.
2. Keep raw `stable/vpsadminos.nix` and legacy `nixosConfigurations` exports at
   their existing 26.05 compatibility boundary. Register a self-contained
   26.11 leaf with grouped/underscore/selector parity. The initial leaf can equal
   current 26.05 only if real 26.11 eval validates it. Select the matching leaf
   while building historical tarballs, not only in their first-boot flake.
3. Keep 25.11 input `b6018f87da91d19d0ab4cf979885689b469cdd41` and hash from
   the existing fixture. Capture current base's 26.05 input
   `9aa1957a97793db1ac0df0b9f6a9d1da286a24f9`,
   `sha256-n1a5xx+EsopmJXtW7iCKm/ZdWxndx4FJT8ZFpGbvkXo=`. Do not revive the
   old feature's stale 26.05 snapshot. Historical originals retain their release
   update channels; 26.11 original is `release-26.11`.
4. Generated guest root nixpkgs is independent of embedded vpsadminos host
   nixpkgs. Copy the complete actual source lock graph, including nonflake
   netlinkrb/ruby-lxc and all transitive inputs. Keep conversion local to existing
   `template-flake-lock.nix`: prefix copied node labels, map source root to
   `vpsadminos`, rewrite string edges and prefix root-relative follows paths with
   `vpsadminos`. Preserve every other node field. Optional guest impermanence
   points to the exact copied source impermanence node. No graph framework.
5. Add numbered 26.11 repository entries with no tags. Existing 26.05
   latest/stable tags stay put; changing them requires official release evidence
   plus successful corresponding template builds and lead release decision.
   Publishing images is not authorized.
6. Preserve historical persistence source `1150e37b1cc997b1728f2fda806a3433ef55b798`
   and its existing real guest comparisons. Separate 26.05 from the moving host
   pin. Do not add 26.11 to an old-source loop whose source has no such module.

Acceptance: real matched guest evaluation for 25.11, 26.05, 26.11 and unstable;
ordinary/impermanence first-boot flake, lock, selected module and persisted layout
agree. One focused full transformed-source-graph equality assertion covers
every copied node/edge and separate guest root; retained negative selector/channel
checks fail clearly. Extend existing tests, preserving allocation/data/failure
assertions, without adding a testing framework. Run
`bash tests/nixos-container-eval.sh`, focused persistence drvPath, numbered/generic
template drvPath identity checks and required hooks. Use constituent evals to
diagnose a failure before rerunning the whole batch. Provide exact graph receipts,
changed paths, commands/results and gaps; template builds/VMs follow final review.

### H — host input, activation and runit compatibility

Proposed owner **implementer1**, after delivering H0 for acceptance; sufficient
now. [P1-upstream.md](P1-upstream.md) identifies source changes. H owns the complete
host adaptation including initrd/runtime behavior, keeping activation invariants
with one owner. D/filelock and K/compiler diagnosis remain independently delegated.

Files: H0 root flake/lock; `os/modules/nixos-compat.nix`,
`os/modules/{nixos-modules,module-list}.nix`; local
`os/modules/services/misc/nix-daemon.nix`; activation
`top-level.nix`, `switch-to-configuration.rb`, its existing spec and VM case;
existing networking nftables/iptables-firewall modules; local scripted-initrd
SSH/console compatibility modules in `os/modules/system/boot/` or the existing
owning console directory, plus only necessary stage-1/network integration;
`os/packages/linux/{generic,manual-config}.nix` package metadata;
`os/modules/services/hardware/eudev.nix`; conflicting
`tests/nixos-disk-image-reuse-check.nix` stateVersion override; focused eval/spec
files for these interfaces and relevant existing OS documentation. Do not edit
G's flake outputs/packages/checks wiring, K's Linux default/patch or livepatch
producer files, guest leaves, package gem metadata or catalog pins. Coordinate
any discovered shared interface before edits.

Lead-approved evidenced extension: H also owns `os/overlays/minify.nix` solely
to adapt the removed GnuPG `pinentry` override argument exposed by actual
toplevel evaluation. Preserve existing no-GUI/LDAP intent; no unrelated package
or minimization changes. This is a demonstrated port compatibility fix.

Further lead-approved H fixture extension: update the stale
`customHostConfigStdenv` Linux platform mock in
`os/modules/services/livepatches/tests/default.nix` as part of H's platform
metadata adaptation. Preserve its custom-host configuration purpose and the
real current platform API; do not mask missing fields with an empty attribute
set. This fixture remains H-owned and disjoint from K's producer tests.

Decisions and acceptance:

1. Reuse upstream daemon option declaration and preserve our **effective** prior
   daemon enable behavior and explicit true/false overrides; do not silently
   adopt an upstream default change. Supply disabled fprintd PAM compatibility.
   Expose truthful `buildDTBs` metadata in custom kernel packages (false for the
   supported x86 configurations); do not change enabled kernel features.
   Inactive systemd-initrd UID/GID/configuration objects may be omitted only
   where their validation incorrectly forces paths we do not run.
2. **Correction to P1 terminology:** current `no-nix-channel` is an informational
   advisory, not a refusal. Its actual script explicitly ends in `true` and says
   it must never block a switch. Preserve its warnings without converting stale
   channel state into a new failure. Upstream generic pre-switch checks can fail.
   Prefer importing existing upstream `system/activation/pre-switch-check.nix`
   and invoking its generated script, rather than recreating the option/script
   framework. Pass candidate path and actual action verb as upstream documents.
   For supported mutating `boot`, `test`, `switch` actions, run checks once before
   bootloader installation, pool export/rollback, services or activation. Keep
   dry-activate diagnostic behavior mutation-free and define its check handling
   explicitly. A failing check must stop all following mutations; no bypass flag
   is requested. Empty checks remain a no-op. Test once-only ordering, action
   arguments, failing-check nonmutation, passing advisory and normal success.
3. Preserve scripted-initrd SSH public options, authorization/key handling,
   networking order, secret treatment and post-mount daemon cleanup. Upstream
   26.11's systemd-only module cannot supply that behavior. Use the smallest local
   compatible implementation based on the exact previously supported module,
   with provenance, rather than enabling systemd or dropping recovery support.
   Preserve console early keymap/font setup likewise. Retain the upstream public
   option surface where it can be reused safely; do not duplicate unaffected
   module sections or discard security checks. Enabled/disabled and configured
   host-key/authorized-key/script construction evals are required, beyond QEMU
   defaults. A focused initrd extraction/smoke must check the actual generated
   scripts/tools; production networking is not needed for this proof.
4. Preserve prior reverse-path policy: explicit compatible strict default where
   rpfilter is supported, existing disabled fallback where unavailable; explicit
   user loose/false selections continue to work. No incidental relaxation from
   upstream's new loose default. nftables runit startup creates its new
   `/run/nftables` directory before executing upstream commands, with correct
   permissions and retention through reload/stop/start. Use the existing runit
   adapter rather than a general systemd-directory translation layer. Check
   startup/reload/stop commands and retained iptables behavior.
5. Reassess retained hwdb repair against current source: generator inputs must be
   accessible inside eudev's alternate root, and the produced database nonempty.
   Preserve all inputs and stage1/etc consumers. Retain the prior dereferenced
   staging repair only if the same path defect remains. Disk-image fixture should
   inherit its intended shared stateVersion rather than conflict with it; this
   does not authorize bumping supported guest/host state versions.

Quick checks: required hooks/syntax; actual default and explicit option evals
with primary release input, `os-eval`, toplevel/ISO drvPaths, truthful kernel
metadata, existing ZFS parity, existing disk-reuse evals; focused activation RSpec
and real module/script checks above. Use bounded dependency-cache preparation,
not an accidental local kernel build. New targeted tests use existing RSpec/VM
structure and must exercise the actual failure boundary. Long checks after final
review add the existing host batch plus targeted nftables/initrd smoke where
the normal boot/install cases do not enable these features. Exact changed
source/input/derivation identities and remaining boot/recovery limitations belong
in H evidence. A broader module rewrite or changed authorization/default contract
returns to lead/design before proceeding.

### K-I and D — bounded investigations and decisions

**K-I**, owner **implementer2**, completed and accepted by lead: trace current and
retained selected Linux sources through ordinary kernel preparation versus actual
livepatch producer capture, GCC wrapper/plugin headers and patch application.
Bind failed retained producer log to exact paths; inspect 6.12.113, current
6.12.120 and only the necessary 6.18 contrast. Deliver `K-compiler.md` with causal
source-path explanation, smallest owning-file adaptation and focused faithful
reproduction/cost/stop plan. No source edits, kernel builds, catalog/selector
changes or livepatch release. An isolated plugin compile alone cannot accept
the producer contract. H owns generic/manual package metadata; K's eventual
source patch/producer files remain disjoint unless explicitly coordinated.

**D**, owner **implementer4**, completed and accepted by lead: inspect exact selected
Python 3.14/filelock 4.2.4 source and retained assertion logs, current exclusions,
derivation/cache graph and runner assumptions. Deliver `D-filelock.md` with cause
or the shortest faithful focused reproduction, expected cost and stopping
condition. No cold build, source edit or blanket test skips. These investigations
do not block disjoint H/G/V source work, but their required fixes/verification
remain prerequisites for a passing final closure/producer claim.

**D design decision:** [D-filelock.md](D-filelock.md) establishes unchanged source
and two distinct historical failure boundaries (native process-token precondition,
async child-exit deadline), but not a proven runtime library defect or exact old
runner cause. Current plain and OS-overlay filelock both resolve to
`/nix/store/qcad4lvy0gxidv69yqpgrz2r6y9cnsz9-python3.14-filelock-4.2.4.drv`, output
`/nix/store/6vwzlrm6vnwdnr42jjvpxdg98f8kkncj-python3.14-filelock-4.2.4`; cache
availability and a substitution-only dry run exist. **No source workaround or
test exclusion is selected.** H must confirm this identity in the final effective
host package graph and reuse the exact output in the required closure build.
Cache availability is not a new local build/test pass. Only if the graph differs,
substitution fails or a new build reproduces the failure should D's focused
two-boundary diagnostic be released, with real-builder context and its bounded
stop plan. Never start a cold dependency campaign for reassurance or suppress
either assertion without diagnosis.

### K — ordinary and livepatch compiler source preparation

Owner **implementer2** after accepted K-I; sufficient for lead allocation now.
[K-compiler.md](K-compiler.md) establishes the defect: ordinary kernel patches
and source transformations never reach the livepatch producer's root tree.
The dev tree is pruned and cannot replace full source. Current 6.12.120 and
retained 6.12.113 have identical affected plugin inputs and both need the GCC16
repair; the previous cutoff through 6.12.118 is obsolete.

Files: `os/packages/linux/default.nix` and attributable
`gcc-16-plugin-const-casts.patch`; `os/livepatches/lib.nix`;
`os/packages/livepatch-module/default.nix` and its existing `tests/eval.nix`;
only the smallest focused source-preparation fixture/check beside those tests
if existing fixtures cannot exercise the real producer body. H retains
`linux/{generic,manual-config}.nix`. No catalog/source ref/config/hardening change,
payload version change, producer-only header substitution or new source framework.

1. Carry the prior attributable cast repair once, with truthful upstream/adapted
   provenance. Select only GNU GCC >=16 and inspected affected 6.12 sources,
   extending coverage through current 6.12.120. Preserve GNU GCC15 and 6.18 paths;
   prove applicability/fail-closed behavior against current selected sources.
2. `mkConfiguredTarget` transports the **effective configured kernel** patch list,
   prePatch, postPatch and patchFlags. Include post-config patches in their
   original order. Keep source/config/compiler/ZFS identity and native inputs.
   Current selected kernels use standard patchPhase with no custom flags/hook
   arrays; do not silently claim support for future custom phases/hook arrays.
   Detect unsupported preparation overrides and fail clearly, or demonstrate
   exact supported forwarding before accepting them. Synthetic targets may use
   explicit empty preparation; real targets must retain actual preparation.
3. After writable raw unpack, execute standard stdenv patchPhase once in a
   subshell at `$KERNEL_SRCDIR`, with `sourceRoot` set to that root and exact
   effective phase values. Keep stdenv runHook, patchShebangs/substituteInPlace
   and ordinary preparation tools/native-input order. Account for all referenced
   shell variables and interpreter selection. Do this **before** dev/config/
   symvers/linker-header overlays and kpatch's own payload/framework handling.
   Remove the duplicate late builtin-ZFS copy: ordinary prePatch already puts it
   in the correct pre-patch position. Preserve existing producer validations.

Acceptance/checks: existing non-IFD livepatch eval fixtures prove effective
configured preparation (including post-config patches), identity/selection,
empty synthetic defaults and truthful rejection of unsupported custom boundaries.
Source-only verification must execute the actual producer preparation body for
.113 and .120 raw archives, stop before configure/make prepare/kernel/kpatch,
and compare ordinary-vs-producer prepared root header, representative full C
patch effects, Makefile/build-id/randstruct-seed/dependency transforms, interpreter
paths and builtin-ZFS ordering. Checking only the nested dev header is invalid.
Expected tens of seconds to a few minutes; use the existing monitor procedure
if uncertain/over one minute. No cold dependency/kernel build is authorized.

Accepted bounded check exposure: bind unpack/preparation once as a local string,
reuse it verbatim in production buildPhase, and expose it as
`passthru.prepareKernelSource` for the focused check. No new store output,
product stop flag or framework. Keep production Nix context intact. A fixture
may remove only the exact configfile dependency context proven used solely as
literal randstruct seed identity; preserve the text and all other source/patch/
tool contexts, record that identity and compare the expected seed/prepared script
with ordinary preparation. Builtin-ZFS ordering may use the existing synthetic
fixture if its real configured output is unavailable; label this coverage
synthetic, retaining the later actual producer gate. The shared body must carry
the required cwd/sourceRoot/function contract in both callers.

The exact compiler boundary is wrapper
`/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0`, compiler
`/nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0`, GMP development
`/nix/store/haw1m5w02mq8kfk0x0fxwl9jmr511ws0-gmp-with-cxx-6.3.0-dev` from K-I.
Check cache/dry-run and acquire **substitutions only** (disable local/remote
builders for that acquisition); never substitute other compiler/GMP headers.
If unavailable, report the exact missing output as a verification dependency.
Once present, use matching GCC/G++ and target plugin headers with the real Linux
plugin flags: raw STACKLEAK must fail for the known cast error; prepared plugin
must compile and load on a trivial kernel-style C input. Preserve each version's
PLUGIN_VERSION. Expected under one minute after input acquisition; a new failure
stops for diagnosis. This is a focused compiler check, not full producer proof.

Deliver exact changed paths/head, hook/eval/preparation/compiler evidence, source
and toolchain receipts, original-to-new logical patch provenance and remaining
limits. Retained real producer output and qualification on the final head remain
long verification after complete commits, quick checks and independent review.
No livepatch publication/deployment is authorized. H's final configured metadata
releases configured-target eval; disjoint K edits/source fixture work can begin.

## Verification gates and bounded stopping conditions

Quick gate before final review: exact root/guest input graph, formatting/hooks,
targeted source/unit checks, OS eval/toplevel/ISO drvPaths with IFD disabled where
supported, both template variants, existing guest and disk-fixture evaluations,
ZFS catalog parity, and focused host-option/pre-switch assertions from H. A
drvPath is evaluation evidence, not a built or booted system. Report unavailable
dependencies distinctly; no silent assertion weakening.

All intended changes must be committed and quick checks pass before mandatory
independent final review. Packet includes complete cleaned base-to-head history,
prior-to-new logical owner mapping, single final dependency streams, no-migration
conclusion and documentation placement. Preserve newer staging split/CI contracts.

After review, use existing monitor ownership for uncertain-duration checks.
First dry-run templates/toplevel/test closures and inspect substitutions. Stop
unexpected local Linux compilation; a changed toolchain cache miss must have
an explicit cache/CI plan, not become an accidental local kernel campaign.

Required port build evidence: both primary templates and host toplevel. Then use
one bounded host VM batch (about eight selected instances, one job, actual cost
reported by owner), unsetting VPSADMINOS_CONFIG:

```sh
./test-runner.sh test --fresh --prebuild --jobs 1 \
  'upgrade/impermanence-from-2abbe3cc1c10@*' 'system/boot/*' \
  system/switch-to-configuration system/install system/install-zfs zfs/boot-modes
```

Add candidate plain/impermanence image smoke and retained representative 26.05
guest persistence checks for G. Existing CI can supply the same exact-input
evidence; do not duplicate unchanged passing checks. Stop at first new shared
build cause, diagnose/batch related fixes, then repeat only affected checks.
Installer guest-side builds are outside runner prebuild's preparation guarantee.

G's completed aggregate may be retained within its demonstrated source/input
scope. After unrelated commits change the checkout's self revision, refresh the
existing self/embedded-graph receipt fields and affected checks; do not rerun
the unchanged costly guest matrix solely because the Git revision changed.
Record exact tested and final identities and the reason evidence remains valid.

Protected upgrade tests establish 26.05-to-candidate userspace continuity on the
old kernel; candidate boot/install tests establish fresh candidate boot/rebuild.
Neither establishes old installed generation -> candidate boot -> old rollback,
backup restoration, or site HTTP/PXE/kexec recovery. These remain explicit rollout
limits; no new generic recovery test subsystem is requested. Consumer configuration
builds/deployment require separate scoped preparation with both effective OS and
nixpkgs inputs; they are not authorized by this brief.

## Staging refresh preserving the five-member retained stack

**History execution completed by R:** source-preserving replay and logical
ordering onto staging `c02023fb91aca5dcf098b67ebe43861c23d53bde` produced final
head `0837bec8f545ca8b70210a454abf7fc18293b2af`, tree
`6aa75273aa4d406e831c4c8c816dbc703025a84a`. R's receipt in
[review-packet.md](review-packet.md) establishes matching stable patch IDs and
`=` range-diff rows for all six commits, unchanged author/date/full messages,
and the complete final tree equal to the fresh base overlaid with the original
116 port paths. All 156 disjoint upstream paths and all five members remain
unchanged. Normal hooks passed; original and isolated topic checkouts are clean,
with no Git midstate and preserved recovery stash/backup. R released its window
to lead. Final H/G/K quick evidence, independent review and long checks remain;
history equivalence alone does not establish verification or release readiness.
The accepted execution and recovery contract below remains provenance.

### R history boundary and recovery

Owner **implementer4 (R)**; lead controls the mutation window and acceptance.
Dependencies were satisfied: retained R history receipts establish zero overlap
between the six upstream commits and port-owned paths; K confirms unchanged
common source/target/producer implementation and inputs. Use the lead-approved isolated sibling worktree in this
session, preserving the original feature checkout until equivalence is proven.
No builds, tests, push or payload edits belong to this history package.

Exact pre-refresh range and recovery reference:

- Initial base: `dbd38e95490e319f0042302c1baac101c5b490b8`.
- Feature head: `f3ab006aed4256a0626c56d82c81530b4be1324e`; tree
  `7d7b11a1e6dde5c7d094d6025133d2d2e3ca6830`.
- Preserved backup:
  `refs/heads/2026-12-01-vpsadminos-nixpkgs-2611-before-order-20261201T114612Z`.
- New base: `c02023fb91aca5dcf098b67ebe43861c23d53bde`, freshly fetched and
  SSH-verified by R. Retained receipts are `.gems/r-history/{before,fresh-target}.json`
  and [review-packet.md](review-packet.md).

The six upstream commits (`fc43a774`, `f2b5ca69`, `b7047dd9`, `6a7679f8`,
`05ed0d0e`, `c02023fb`) finalize retained 6.12.113.1 qualification, add members
.2 through .5, and document the resulting chain. Preserve every upstream source,
payload, qualification and documentation byte. Preserve every port source change,
the single primary pin and generated-metadata streams, attribution and no-migration
provenance. Order the port's logical commits H/G/K compatibility, V source, V
generated metadata, V documentation as already required by PORTING. Do not retain
transitional pin updates or add history-only source fixes.

Acceptance is an exact old/new base/head/series receipt, range-diff or patch-ID
equivalence for each logical port commit, unchanged feature-owned final blobs,
unchanged upstream-only blobs relative to the new base, clean intended index/tree,
and preserved backup/recovery state. The whole tree necessarily gains upstream
files; equality with the old feature tree is not the criterion. Retain normal
hooks and the existing short shared-resource windows. No merge claim is needed
for this feature history work.

Stop on conflict, missing/changed source bytes, unexplained patch/lock/generated
delta, uncertain hook/index effects, or another target advance discovered before
the operation. Preserve the original feature and backup; report the precise gap
to lead/design rather than dropping upstream or port content. Do not turn a
failed equivalence proof into manual application changes. R supplies the completed
range and recovery receipt before the lead releases final checks and review.

### K impact and final quick evidence

Owner **implementer2 (K)** after the final committed head is available. The upstream
advance changes retained payloads, lineage and qualification coverage. It does not
change `os/packages/linux`, `os/modules/config/kernel.nix`, `os/livepatches/lib.nix`,
`os/packages/livepatch-module`, `os/packages/kpatch-build`, root flake inputs,
`nix/flake/outputs.nix`, or the production manager implementation. Existing
production configured-target preparation and GCC selection have no member-count
or ordinal special case.

Retain K's successful .113/.120 full-source equality and exact GCC16
raw-failure/prepared-compile-and-load evidence when final identities match. Its
source-only fixture used the first descriptor to expose the shared preparation
body; that setup is not production selection and never proved emitted modules or
the five-member stack. Likewise, a synthetic singleton unit case need not become
a five-member case merely because the real catalog grew.

The minimum final K refresh is one bounded non-IFD evaluation batch, with
`VPSADMINOS_CONFIG` unset:

1. Bind the final configured target to the retained kernel source/config,
   compiler/plugin inputs, effective patches/prePatch/postPatch/patchFlags,
   preparation body and native-input order. Record exact identities and explain
   any change before deciding which source/compiler evidence remains reusable.
2. Record all five actual producer drvPaths
   `livepatch-release-6_12_113_1` through `_5` and their common target identity.
   A producer drvPath is not a successful producer build.
3. Inspect the actual selected full plan: one retained target/set, ordered
   native -> .1 -> .2 -> .3 -> .4 -> .5 lineage, each payloadRevision 1, all
   declared fixes/payloads, and full semantic/profile coverage. Current upstream
   describes 39 fixes/44 payloads; its tip .5 plan asserts 24 rows (the .4 prefix
   asserts 23). Confirm these against generated plan fields, including four
   generic profiles on AMD and Intel and the declared targeted AMD rows. Stop on
   missing, duplicate or unaccounted rows; do not hardcode a replacement plan.
4. Evaluate the five existing per-release prefix checks and shared qualification
   check. Run the existing lightweight maximal .5/shared check coverage where
   it exercises inherited NFS, request-socket, hybrid-validator and new oracle
   contracts; avoid five redundant full prefix campaigns. Inspect dependencies
   first. Unexpected kernel/kpatch/producer builds stop this quick batch for
   diagnosis; they are not authorized by an evaluation request.

Use existing check outputs and Markdown receipts, without a new verification
framework. A new failure returns to its owner. H's already-required final metadata
aggregate and activation specs, and G's final self/input/embedded-lock receipt,
remain with their owners; this baseline adds no broad H/G/V rerun. R incorporates
the final heads, unchanged-input reuse rationale and unrun gates into the review
packet. Independent final review still precedes long integration work.

### Post-review five-member acceptance and rollout limits

K owns the affected long-check preparation and evidence; lead allocates execution
and monitor/resource windows. Follow the retained project livepatch process:
discover the actual final plan, capture all five producers once, verify their
complete outputs/closures/inspection receipts, then consume that same capture
in one full tip .5 campaign and the required retained-target ordinary regression.
Do not substitute .1-only evidence or run five repeated full campaigns. Preserve
preloading of all non-vmlinux module targets before the automatic loader. All
planned profile rows and the final semantic/count closure must be accounted for;
prefix metadata checks cannot replace runtime acceptance.

Preserve ordered application and recovery: .3 request-socket preparation must
converge before .4; load the contiguous root-to-tip chain, roll back newest first,
and rerun exposed predecessor oracles. Configuration rollback does not unload
livepatch modules. Preserve loaded-module/target identities and existing refusal
of unknown modules across generations. No production activation is authorized.

Current upstream records only .1 qualification for its old realization; .2-.5
remain unqualified for rollout. Neither that evidence nor this port's source-only
checks transfers qualification to the new toolchain realization. The tip's
declared `development-short` aging profile (300 seconds) is not the 1800-second
release profile. Preserve that selection and report a development campaign as
such; do not claim release qualification or promote eligibility/status/tags from
it. A later release/rollout claim requires its applicable full profile and exact
realization evidence. The older-boot/newer-userspace path also remains a deployment
prerequisite where that combination is intended. These qualification limits do
not invalidate a proven source-equivalent replay or authorize new release work.

### K-runtime ordinary coverage clarification

At corrected final head `c38b7ec73c6337fb325a480d398cee70412b4422`, shared-input
changes can select the complete dedicated campaign while the workflow's
affected-target plan selects no extra ordinary row. K must bind that conclusion
to the actual uploaded event range, affected plan and ordinary-coverage receipt.
An empty ordinary decision set does not establish retained 6.12.113 coverage
from normal stable 6.12.120 CI.

If the actual CI evidence leaves that gap, the existing affected-target procedure
in `.github/workflows/livepatch.yml` supplies the sufficient remaining boundary:
one serial retained-target ordinary batch using the same final plan, five-member
capture and evidence, verified after transfer, with exact captured closures and
fallback disabled. Reuse its `testsMetaAll` inventory: every ordinary `ci` script
must have one unique eligible/excluded entry with its established reason; reconcile
eligible execution/results with that inventory. Run fresh, prebuilt eligible
scripts through `tests/test-configs/livepatch-regression.nix`, retaining the
explicit `VPSADMINOS_CONFIG=tests/configs/vpsadminos/livepatch-regression.nix`
and matching plan/capture/set variables. This explicit overlay is an intentional
exception to unsetting diagnostic host configuration for other checks.

The existing overlay derives non-vmlinux preloads from the captured set's expected
function objects, loads them before the automatic loader, and verifies exact
target/module bytes/full inventory, active converged stack and tip before each
test-shell readiness, including after reboots. Keep all refusal behavior. Firmware
and intentional-fixture exclusions remain visible; this batch does not replace
their separate host or dedicated evidence. The 24-row development campaign and
its semantic/count closure remain independent requirements.

Owner remains K; lead controls execution admission and monitoring. Actual CI
coverage is inspected first. No additional workload/framework, workflow edit or
duplicate dedicated campaign is selected. Existing runtime-ci operation
`bb8cfe9b-f9d9-4cca-ace7-d2441f524366` owns run `46649553802` attempt 1;
this clarification starts no watcher, local build or native batch. Older-boot
and release-aging rollout limits remain unchanged.

### K correction: admit effective patch paths into the producer sandbox

**Sufficient correction brief for lead allocation; owner implementer2.** Actual
CI run `46649553802`, attempt 1, at `c38b7ec7` passed discovery with the exact
five-member/24-row plan, but its first producer failed in standard patchPhase:
`bridge-stp-helper.patch` under the selected nixpkgs source was absent from the
sandbox. No capture, inspected artifact or runtime row exists from this attempt;
the downstream missing-results failure is consequential. K retains the failed
logs and actual range/plan receipts in `.gems/k-runtime/failure-attempt1/`.

The effective patch list is currently serialized through eager `toString`, which
turns a Nix path into text without admitting its file to the build. Existing
source-only checks could see host-store files, and the synthetic preparation
fixture used `writeText` derivations whose string context survives this coercion.
Neither proved admission of a plain path-valued patch into the producer sandbox.

Files: `os/packages/livepatch-module/default.nix`, its existing `tests/eval.nix`,
and one small `tests/fixtures/preparation.patch` containing the existing synthetic
preparation patch bytes. Remove eager `toString` from effective-patch quoting:
use `map escapeShellArg preparation.patches`. The selected nixpkgs helper already
materializes path arguments and retains string/derivation context. Do not add a
helper, new producer output, source-tree copy, dependency on the entire repository,
or change preparation order, payloads, headers, target selection or patch flags.

Extend the existing preparation fixture to use the true path-valued patch, with
its independent `writeText` post-config patch retained. The path fixture must not
also enter through the batch payload/framework and accidentally mask the defect.
Keep its existing prePatch/builtin-ZFS/order/shebang/post-config assertions and
negative cases. Extend existing context assertions to prove the materialized
patch is admitted to actual buildPhase and derivation inputSrcs, while derivation
patch output dependencies remain present. Record the original form failing that
focused assertion and the corrected form passing. Inspect the final real effective
patch list's context against producer inputs without realizing a kernel/producer.

Quick acceptance is the existing non-IFD eval/context check plus the small actual
sandboxed preparation fixture, which executes the producer buildPhase against its
synthetic source/dev/kpatch inputs and proves the path patch was applied. Inspect
its dependency plan first; stop unexpected kernel, kpatch or full producer builds.
Do not rerun the unchanged .113/.120 compiler/source campaign solely for this
dependency fix. Those receipts retain their byte/toolchain scope; the new fixture
supplies the missing sandbox proof. No blanket test exclusions are authorized.

K reports exact source/context/input differences and refreshed five-producer
identities; payload and configured-kernel identities must remain unchanged, while
producer derivations and capture identities are re-derived honestly. Fold the
correction into K's logical history under a lead-exclusive normal-hook window.
Lead applies the mandatory-review affected-change rule before another long run.
Only then prepare fresh final-source discovery/capture/qualification through the
existing CI-first workflow. Reuse unchanged eligible build dependencies by their
actual store identities; never reuse an old failed capture or suppress admission
checks. This brief authorizes no retry, local full producer build, workflow change
or duplicate observer. H/G/V remain unaffected except required final-source receipts.

### A image-builder metadata boundary

For final `b3d52862ef22e8f1cc2971fd55ae76cd7d04180a` image admission, A may
prepare the existing dynamic builder graph in its own ignored evidence directory
within the lead's metadata-only package. Copy the exact immutable runner source,
apply only `builders/nixos/setup.sh`'s copy/mode/revision-marker transformations,
and render its literal flake/configuration into a separate private directory.
Keep the `path:` input, independent unstable follows, containerUnstable module and
configuration unchanged. Do not execute setup.sh's host-file writes or switch.
Resolve the private path flake with IFD disabled and no realization, preserving
the copied source lock; retain source/marker/generator and resolved graph receipts.

`include/nixos.sh` makes the same source-copy/marker transformation before building
numbered templates. Image-helper metadata therefore uses those copied-path outputs;
direct immutable-Git template outputs remain separately identified. Shared runner
and test-host roots retain their actual immutable Git snapshot binding. Do not
call a Git-input surrogate the actual dynamic builder graph.

Local path reconstruction establishes its own metadata, not observed runtime
derivation equality. Keep differing temporary paths/source metadata visible and
bind the later consumer receipt, or prove the relevant graph/evaluation equivalence,
before claiming exact equality. If this remains unresolved within the one bounded
metadata export, retain that specific gap without another framework or repeated
evaluation campaign. Stop an unexpected realization or unrelated input update.
The gap does not invalidate independently proven host-only substitution; lead
retains acquisition, resource and execution admission.

### A exact QEMU preparation for the two candidate images

**Recommended route, sufficient for lead admission:** prepare the existing exact
QEMU derivation once locally, then admit the two image cases separately. This
resolves a known cold dependency without changing source, CPU semantics, workflow
or cache infrastructure. A owns its dependency/cache preparation and receipt; G
owns the subsequent image cases, and H owns actual main-CI job evidence. Lead
retains fresh resource/monitor admission. This design inquiry launches nothing.

The immutable-b3 `tests/make-test.nix` selects
`qemu_kvm.override { hostCpuOnly = true; nixosTestRunner = true; }` independently
of the CI test configuration. A's protected six-root graph binds both candidate
JSONs to:

- Derivation: `/nix/store/yhhb2kjskpk4qvqbhy91dv7195hlyzpv-qemu-host-cpu-only-for-vm-tests-11.1.2.drv`.
- Required output: `/nix/store/cfnhdh3nvhixnx68vqww1ww26l184sii-qemu-host-cpu-only-for-vm-tests-11.1.2`.
- Source: `/nix/store/dd3knmf4wr9lw61d0ymrk76wjjys83hp-qemu-11.1.2.tar.xz`,
  `https://download.qemu.org/qemu-11.1.2.tar.xz`, hash
  `sha256-cxtWgeS7GL4xMjFXm479ApbFsBX6NtxTOHS2ObqDgBY=`.
- Existing stdenv `/nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux`
  and GCC16.2.0 wrapper `/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0`;
  complete native/library/patch inputs remain in A's exported graph.

The derivation builds x86_64/i386 softmmu with the existing VM-test patch and
configured features. Keep all recipe flags, patches, outputs and existing check
policy; do not substitute generic QEMU or remove documentation/features to avoid
compilation. The two selected test JSONs retain 24GiB RAM, 4 CPUs and 10GiB disk.

Static b3 CI evidence establishes a useful limit: `ci.yml` enables runner prebuild
and can realize this variant in its test job, but publishes only the OS build
job's `ci-toplevel` closure. Neither its test job nor `prebuild.rb` publishes test
dependencies. A completed main job therefore does not promise public availability
of this QEMU. The retained cache-owner configuration provides signed nix-serve
storage and CI-profile retention, not an established on-demand builder API.
Current local daemon configuration has no remote builders and advertises
`big-parallel`, which this derivation requires. No remote build/dispatch, cache
change or waiting loop is justified by an assumed publication path. H may supply
already-available exact realization/publication proof; verified availability can
replace compilation with substitution, without changing the target.

A's whole two-test dry plan (366 builds/324 fetches) is not a QEMU-only cost
estimate. Before execution, inspect the existing QEMU drv's dependency-only plan
and exact output cache availability once, reuse existing protected inputs and
classify any remaining cold dependencies. Avoid reevaluating all six roots. If
the output is available, consume that exact signed closure. Otherwise the normal
existing-drv build is the supported route; QEMU compilation is a known required
test dependency, not an unexpected kernel build. An illustrative preparation
command, to be frozen by A under the admitted monitor operation, is:

```sh
nix build --no-link --max-jobs 1 --cores 4 --option builders '' \
  /nix/store/yhhb2kjskpk4qvqbhy91dv7195hlyzpv-qemu-host-cpu-only-for-vm-tests-11.1.2.drv^out
```

Use the existing substitutes, exact source hash and locked toolchain. The empty
per-command builders value bounds execution locally; it does not edit saved Nix
settings. Preparation runs before either VM, with one Nix job and four compile
cores. Provisional admission budget is 16GiB memory headroom and 30GiB temporary/
store headroom beyond already admitted input transfers, with no overlapping
24GiB image VM. These are conservative planning allowances, not measured peaks
or enforced memory caps; A/lead reconcile them with fresh local capacity and the
QEMU-only graph. Initial duration estimate is 20–60 minutes after substitutions,
unmeasured on this host. At 60 minutes reassess observed phase/progress/resources;
elapsed time or quiet compiler output alone is not failure or permission to kill.

Stop before building if the exact drv/output/source graph changed, protected raw
inputs are missing, usable capacity is insufficient, or the QEMU-only plan adds
an unassessed large cold chain such as a kernel/full compiler/runtime. During
execution stop on an actual error or resource breach, preserve joined process/
log evidence, and return diagnosis to A rather than retrying or changing the
package. Expected source fetch and assessed dependencies are permitted parts of
the admitted preparation; no blanket substitution-only rule applies to QEMU.

Acceptance: successful terminal build/substitution, exact cfnh output with yhhb
deriver, valid complete runtime closure/NAR receipt and an own protected root,
unchanged candidate JSON QEMU references and a bounded executable version smoke.
No cache publication is needed for local test readiness. This proves only QEMU
preparation; remaining test-host/runner/templates/builder roots retain A's own
admission boundary. Runner prebuild does not prebuild guest-side osctl-image work.
G runs the original two cases serially only after that preparation is accepted,
with original source/CPU/test settings and copied-path/runtime identity limits.

A's subsequently released QEMU-only preflight supports this route: one dry-run
passed in 226ms, with exactly two planned builds (the selected QEMU and the
`remove-references-to` script), 134 fetches and 768.4MiB unpacked as reported by
Nix. It contains no cold kernel/compiler/Nix-functional/runtime chain and offers
no signed substitute for the QEMU output. Exact source/toolchain/native-library
fields are sealed in `.gems/a-evidence/image-b3-qemu-receipt.json` (SHA256
`191f92143d4cec8559529c2c57b74fbcfe07573c31f85d275a1a3b3e28c0b086`);
the plan and resource snapshot are in `.gems/a-evidence/qemu-b3-preflight/`.
Reported available memory is 59,748,344KiB and store/tmp free space is
142,581,272,576 bytes; two existing 8GiB VMs and no 24GiB VM were observed.
This fits the provisional allowance at observation time, without reserving it
or permitting interference with existing VMs. A's frozen one-job/four-core
driver preserves IFD-disabled evaluation, normal substitutes, fallback disabled
and no remote builders. No compile duration has been measured. No additional
design investigation is needed before lead admission of this exact preparation;
maintain capacity and the no-overlapping-image-VM boundary throughout execution.

### H correction: custom-kernel module aggregation

**Sufficient brief for lead allocation; owner implementer1 (H).** The b3 main-CI
global prebuild failed at `jli3kiqxp6a3n6dpsc0kk487b9if9blz-linux-6.12.120-modules.drv`
when upstream aggregation tried to copy missing `modules.cer` from a writable
joined module directory. RTNL's additional module exposes that branch. No VM
started; downstream missing results are consequential. [H-runtime.md](H-runtime.md)
owns the exact failed range/log/selection and the incomplete CI input attestation.

The selected nixpkgs kernel producer uses `kmodigest` and concatenated certificate
bundles. Our custom producer retains its prior `modules_install` and signature
contract without that new bundle format. Adapt the **host aggregation consumer**,
not the kernel configuration/build or RTNL fixture. A's readonly default module
directory avoids the failing branch and is not the same demonstrated failure.
Do not treat its cached join or kernel as the missing full CI input proof.

Source boundary: the single upstream kernel-module entry in
`os/modules/nixos-modules.nix`; a small local wrapper in
`os/modules/system/boot/kernel.nix`; a local aggregation expression at
`os/packages/kmod/aggregator.nix`; focused tests beside that expression. Reuse the
upstream kernel module and change only its lexical `pkgs.aggregateModules`
consumer to the local factory, retaining all other package attributes and module
arguments. Preserve `system.modulesTree` type/default/apply, its kernel-derived
name and caller-supplied module list. Do not copy the full upstream kernel module
or override global `aggregateModules` in shared package/guest overlays. Externally
supplied host pkgs must still pass through this same consumer adaptation.

The local short aggregator retains the exact selected upstream buildEnv paths,
version checks, readonly shortcut, explicit-version depmod and certificate merge
order, with attributable upstream provenance. Only the writable join's certificate
phase gains the following compatibility boundary:

- If `modules.cer` exists, including a symlink entry, run the existing merge
  behavior. Preserve base and external certificate bytes, input immutability and
  external-module ordering. Missing/unreadable required external sidecars or a
  dangling/broken base entry still fail; do not hide them behind a false `-f` test.
- If the base bundle and all module-certificate sidecars are absent, this is the
  supported legacy assembly. Keep depmod output and module bytes; omit only the
  inapplicable certificate phase. Create no empty or fabricated certificate.
- If sidecars are present but the base bundle is absent, fail with a clear mixed
  certificate-input diagnostic. This unproved combination must not silently lose
  certificate data or be labeled the legacy case. Inspect the joined tree only;
  no broad producer inventory or new certificate-validation framework is needed.

Retain module signing/configuration/keys, load policy, real module packages and
the entire RTNL fixture. No kernel rebuild, kmodigest migration, boot image change,
fixture exclusion or test weakening is selected. Host aggregation derivations
may change; kernel/config/source/ABI and module producer identities must not.

Quick acceptance has two bounded parts. First, use focused aggregation fixtures
to cover a writable certificate-free join, a complete certificate-bearing join,
missing required sidecar, dangling base bundle and sidecars-without-base refusal.
Verify exact expected bytes/order and unchanged inputs, retaining no-module,
version and readonly behavior. A controlled depmod fixture can isolate file-merge
semantics; label it as such. Second, reconstruct the affected RTNL aggregation
from exact retained kernel/module inputs, inspect its dependency plan, and build
only that join with real depmod. Prove the fixture module remains indexed and no
certificate is invented. This second check supplies the actual module-format
boundary that synthetic fixtures cannot prove.

H must bind the reconstructed source/config/input list explicitly: complete
failed `jli3...` inputs were not exported, so any unavailable identity remains a
stated comparison limit. Prefer emitted/substitutable kernel and RTNL outputs;
stop on a kernel/compiler build, changed configuration or other unassessed cold
chain. Expected join/depmod cost is minutes once inputs exist, with monitor
admission if uncertain; it does not justify another global 112-request prebuild
to diagnose this defect. Evaluate the affected JSON only if needed after that
boundary passes. Do not repeat unrelated H/G/K source/compiler checks.

Report changed files, exact aggregate/input/output identities and failure/pass
receipts. Fold the correction into H under the lead's normal-hook history window;
apply required affected review before long verification. Subsequent final-head
CI and the retained H8/G cases remain required runtime acceptance. Lead controls
execution/resource windows; this brief launches no source edit, check or retry.

#### H249 real-join dependencies

The host adapter is now independently reviewed at isolated
`249be77bf7bbfae5ff56bc49d0d66aba66158d38`, tree
`f710cb5fbeeef5efffa7d831f9230fca0f2d7e88`; its synthetic cases passed. The
remaining proof is real module indexing. A's first public-cache query failed on
CI-emitted fixture `mw716lvn7qnxnasspam82zhp75s26kqp` before reporting kernel-dev
`pyk2l23qkdw68w4zymyg9ryfk8a63kij`; that dev cache status remains undetermined.
Retained ZFS `m6ra1k5g7aq18cz8x1is5bsc9859m712` is absent locally, with no cache
claim from that observation. Existing roots remain untouched. A owns independent
dev/ZFS metadata and later admitted acquisition; H must not duplicate it.

Use the existing normal RTNL producer and corrected aggregation factory. H binds
original C/recipe bytes, retained kernel/config/dev, compiler, make/install flags,
signing behavior and module identity before proposing a direct Nix command.
Compare the reconstructed fixture to emitted `s83lv...` -> `mw716...` explicitly;
source equivalence does not prove an unexported derivation or old module bytes.
A changed source-path derivation must be explained as a faithful reconstruction,
not relabeled the original realization. No alternate fixture, kernel, compiler,
new wrapper or source-factory edit is selected.

If exact dev/ZFS prerequisites are available, acquire/protect them under lead
admission, then allow only an assessed small existing fixture build when its
output is unavailable, followed by the corrected join and real depmod. A locally
built ordinary fixture does not need a preexisting signed cache output. Its exact
input/output/deriver receipt does remain required. Inspect the direct dependency
plan first; kernel/compiler or an unassessed cold chain stops this route.
If the exact dev is unavailable, return that output to the existing CI/cache
preparation owner rather than compile a local kernel or launch global prebuild.
Do not silently replace missing ZFS by an empty package or omit it from the join.
Acceptance remains real indexing of the unchanged RTNL module with no invented
certificate and unchanged retained input bytes; H8 runtime is still separate.

H's retained source/log facts narrow reconstruction further: reuse the existing
`tests/suite/rtnl-watchdog.nix:19–47` derivation with its original
`kernel.stdenv`, `kernel.moduleBuildDependencies ++ [ pkgs.gnumake ]`, disabled
PIC hardening, no stripping, `make -C kernel.dev/.../build M=$PWD modules`, and
read-only installation of `rtnl_fixture.ko`. The observed CI source was
`/nix/store/wg4xni0p9y1vk66hl80f6cy9ik9czw9g-rtnl-watchdog`. Reconstruct the
kernel attrset through existing linux/packages helpers and existing host
builtin-ZFS/post-config selection; assert retained qg212/devpyk2/config64g4
identities and the original inner host-config `pkgs.gnumake` binding. Compare source path and
fixture drv/output before building. This is the bounded existing direct Nix
proposal, with no global test evaluation or invented kernel attrset; complete
old fixture/aggregate metadata remains unavailable until independently proved.

H's package-field diagnostic corrects the earlier ambiguous "test-scope"
wording: the fixture declaration's inner config-function `pkgs` shadows the
outer test function argument. Its exact make is
`/nix/store/vxpfzvla381m3wfyvr6qak8s98qc9q23-gnumake-4.4.1.drv` ->
`/nix/store/k9pmppn7xcyvnbd4i5n54sgdljc88da9-gnumake-4.4.1`. The private
reconstruction had asserted a different make path inferred from kernel-dev
helper references; that unsupported assertion caused its first metadata failure.
The diagnostic found no current inner-versus-outer output mismatch. Preserve
the corrected exact drv/output assertions and all kernel/dev/config/source/ZFS
checks; this changes only private reconstruction, not reviewed product249.
H retains the failed attempt and corrected expression/plan; no new product
review, broad evaluation or assertion weakening follows from this correction.

**Dependency route settled from independent receipts:** A's
`h249-independent-cache-receipt.json` (SHA256
`ec231963ad78557278500c8f30b52eca7292d6f5af205efb0037a1b6ca170f40`) establishes
exact dev `pyk2...` available from the signed OS cache, with qg212 producer,
NAR hash `sha256-FFAJBy31aibnxfKtJFe9QoKGDHe0FneOEU6vLu1/uJQ=` and a closed
69-path graph. Seven paths/317,114,320 NAR bytes are missing locally. Select A's
prepared dev-only substitution/root command under lead monitor admission, with
builds/remote builders/fallback disabled; no repeated cache query or kernel build.

ZFS `m6ra...` was independently unavailable from that cache, but H's existing
graph proves exact producer `5i3hvcrrdib4g19cgnwp4kb92766kkzq-zfs.drv` is the
normal selected builtin-ZFS placeholder: `buildCommand = "mkdir -p $out\n"`,
no native/library build inputs, retained b3yx stdenv. Reconstruct and build that
same tiny derivation, comparing its exact drv/output first. This preserves the
selected package; it is not an invented replacement or ZFS source compilation.
After dev acquisition, the sufficient H dependency plan therefore permits only
the unchanged normal RTNL fixture, that exact placeholder and the corrected
join/real depmod, plus already assessed prerequisites. Keep all earlier identity,
input-preservation, no-invented-certificate and cold-chain stopping conditions.
The failed CI source locator is build.log line 14090; its wg4 source path is
unchanged. No oldjli complete-input or final module-byte equality is inferred.

### G direct-JSON resource forwarding and short runtime path

**Correction brief accepted by lead; owner implementer3.**
The first candidate run failed before boot because the owned state directory
made a Unix socket pathname 110 bytes, beyond the supported limit. G reconciled
the exact QEMU/helper PIDs as absent and retained the failed logs/PID files.
Use a fresh short owned root such as `/tmp/g2611-249/{plain,impermanence}` for
the next admitted run, checking its actual longest socket path (G's corrected
calculation is 63 bytes for plain and 70 bytes for impermanence, both below 108).
This changes runtime storage placement only; preserve JSON/source/CPU/
memory/disks and normal state isolation. No cleanup or retry is implied.

Separately, actual direct-JSON consumption exposed a resource-accounting defect:
`test-runner/bin/test-json-runner` omits `resources` when constructing
`TestRunner::Test`, so the executor reserved zero despite QEMU launching with
the JSON's 24GiB/4CPU settings. Correct only this forwarding boundary with
`resources: data['resources']`, matching the normal TestList consumer. Preserve
historical JSONs without that optional field and existing TestResources
interpretation; do not make the field mandatory, invent defaults, rewrite JSON
or change resource-pool/scheduler behavior.

Files: the existing executable and one focused spec within
`test-runner/spec/test_runner/` (new `test_json_runner_spec.rb` if no existing
entry-point spec fits). Exercise the actual executable's parsing/construction
with the real Test/TestResources objects and a bounded executor handoff; avoid
VM startup. Assert the selected script reaches the executor with every resource
field from a representative emitted JSON, including memory, shared memory,
CPU count, machine count and maximum-machine memory. Retain the old optional-field
behavior in a second case. This entry-point regression should fail on the omitted
forwarding and pass with it; existing executor resource-reservation specs provide
the scheduler boundary and need no new duplicate scheduling framework.

Quick checks are the focused entry-point spec and applicable existing executor
reservation examples, plus normal syntax/style/hooks. Keep source/failed-run
provenance and fold/record the logical correction through the lead's history
window, with required affected review before a runtime retry. No broad test-runner
refactor, new wrapper, schema or generated metadata rewrite is selected.

The corrected helper is a changed verification tool: do not label it the old
`s1gx` packaged runner. Bind the new runner source/output/toolchain receipt
separately from accepted249 test JSON, immutable guest source and prepared
artifacts. Lead selects the final history/source alignment; affected freshness
follows actual changed inputs rather than rebuilding unrelated roots for
reassurance. At the next admitted run, verify the real reservation is nonzero
and agrees with the JSON's existing resource fields before accepting VM evidence.
Plain and impermanent remain serial, with original timeout/attempt semantics.
Success still requires their original runtime assertions; the preboot failure
proves none of them. Lead owns source, monitor/resource and retry release.

### H systemd BPF fixture source layout

**Sufficient correction brief for lead allocation; owner implementer1 (H).**
The accepted exact-source receipt binds df7's test-package systemd source to
`/nix/store/cd7m9q6a5xg08vs9ppq2fxfniyplrw4j-source` (systemd 262.2). H's layout
proof `d54fd1228b172f930c58c69dc1f3a6085b378b0e9cc2adde6a7fba5f30befd6c`
finds both real stock programs and the socket-bind API header in `src/bpf`;
the four old hyphen/underscore subdirectories are absent. Directly consumed
interface identifiers remain present. This establishes the source lookup
correction, not compiler, verifier or runtime equivalence.

Change only `tests/suite/systemd/ebpf.nix`: set both helper source directories
to the selected source's `src/bpf`. Remove the obsolete alternate-directory
fallbacks in those two lookups; this fixture follows the selected package source,
and neither old path exists there. Preserve the existing failure on missing
required files. Do not add a directory search, version resolver or new fallback.
Keep the actual restrict-fs/socket-bind programs, socket header, compile flags,
generated outputs and skeletons, loaders and every assertion unchanged. No
systemd pin, channel, kernel, configuration or test selection change belongs here.

Quick source checks cover both exact program/header paths and the unchanged
consumed identifiers, plus the narrow diff and normal formatting/hooks. Existing
source receipts suffice; do not repeat acquisition or layout inventory. These
checks cannot establish successful compilation. Prepare the two actual affected
helper leaf derivations and their dependency plan, then, under lead admission
and normal monitoring if duration is uncertain, compile both unchanged stock
helpers with the corrected lookup. Record exact input/output identities and
terminal results. Stop on a new interface/compiler error or an unassessed cold
kernel/compiler/dependency chain; do not expand to global prebuild to find it.
Only after these bounded checks and required affected review may lead release
the affected final-head integration work. H8 and retained 26.05 cases still need
their real runtime results; the earlier global-prebuild failure ran none of them.

H owns an isolated edit and check preparation; lead grants source/index/history
windows and retains adoption/publication. Preserve all seven reviewed df7 objects,
failed-run receipts and recovery backups. H records the source/history evidence
for logical ownership before any rewrite; a port-caused correction follows the
existing owner/version policy. No early adoption, retry or VM launch is authorized
by this brief. This settled H boundary is independent of K's closure mismatch.

### K exact-import mismatch: bounded proof before correction

**Diagnosis and correction remain with implementer2 (K).** The sufficient
implementation brief below supersedes the earlier carrier/predicate blocker;
lead still owns allocation and execution windows.
The full df7 producer log (SHA256
`8ddaca24e85a7f54460c2380eae90da168c9109dc7fbe187a37d6581c1197c21`)
establishes one closure difference: all nine expected imports remain, including
`delayed_free`, and the actual module additionally imports
`.klp.sym.vmlinux.nfs_destroy_server,1`. All other compared closure fields match.
Kpatch completed; structured inspection rejected the candidate. This is neither
a successful capture nor evidence for any qualification row.

The smallest remaining source/symbol proof binds that import to the intended
unchanged function in the exact configured target: actual ELF symbol/type and
position under the existing kpatch convention, source body/prototype, and the
relevant payload comparison. Reuse K's existing source and full-log evidence.
If the failed module/object is retained, inspect its relocation/caller for
direct attribution; do not rebuild merely to identify a compiler optimization.
If it is unavailable, state that limit. Source plus exact target-symbol proof
can support a corrected candidate expectation without claiming the optimization
has been proved. A missing target-symbol input returns as that concrete gap;
no wider inventory, kernel build or producer rerun is selected for diagnosis.

The existing release process distinguishes immutable fixes, payload bytes/order,
framework and lineage from a changed configured-target/toolchain realization.
Preserve the former and prior realization evidence. Any proposed adaptation must
choose one exact authored expectation for its supported target/build before
normalization, so producer/input digests, module name and descendant lineage
reflect it. Retain the prior nine-import expectation for its supported earlier
realization; scope a ten-import expectation to proved changed inputs, without
generalizing one observation to all future compilers. Do not select from actual
observed imports, allow either set at inspection, add an optional import, or
patch only the producer's validator input. Do not encode current store paths,
module names or derived digests as catalog goldens.

K's proposal must identify the smallest necessary existing-boundary adaptation
and any required interface change before implementation is released. Record the
five-member producer/lineage digest impact; preserve payload revision, release
semantics, complete exact comparison and unknown-module refusal. No old artifact
qualification transfers to this new realization. A released correction will
need focused prior/current selection and mismatch-refusal checks, affected review,
then the existing exact capture and required final-head runtime acceptance.
Lead retains source, remote-read, build, history and publication admission.

**Target-symbol proof supplied:** K's admitted read of the exact configured
`fqih...-dev/vmlinux`, using the frozen producer binutils readelf, succeeded in
0.833 seconds. The filtered symbol-table receipt (SHA256
`10b8cd133865c9a2f4d02df1b7791f57aab9e7be30dad9b1ffeb675888cf6c2b`)
contains one `nfs_destroy_server`, a 32-byte `LOCAL FUNC` in section 1. Together
with the supplied unchanged prototype/body, assignment, indirect use and payload
comparison, this closes the minimal source/target-symbol identity gap. It does
not identify the compiler optimization or actual emitted caller. Do not fetch
more objects or rebuild merely to make that attribution.

The smallest proposed selection interface is to retain static `build.expected`
attribute sets and additionally resolve a pure function once inside
`normalizeBatch`, before existing validation and digests. Both production service
and qualification planner must receive the same context from `mkConfiguredTarget`;
static callers keep their existing normalized values. This avoids separate
variant registries and producer/inspector exceptions. It is not yet a sufficient
implementation release: the exact recipe/configuration predicate must be supplied
from retained input facts, not guessed from GCC 16.2.0 alone. K is returning the
available fields or their precise absence; no broad fingerprint mechanism or
new source/metadata acquisition is selected. An unmatched context may retain the
original nine-import expectation, with exact comparison still failing on a
different actual closure; that fallback would not qualify unknown builds.

K's retained-input response makes the remaining boundary explicit. The observed
kernel source is commit `1dfea587406b7dd79973831d1677fb2418e5e9aa`, fetch hash
`sha256-IvyBosmZkpWxAK4Bz0sQ+RBwUQZwN+GtBxwjBY1lAdQ=`. Its actual GNU compiler
is 16.2.0 from package-source revision
`3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495`, NAR hash
`sha256-xcFPCx9jwVrzyrPS6SuFmnaHUbNlw9C5qQWEfx/ksBg=`. The target is x86_64
with vermagic `6.12.113 SMP preempt mod_unload modversions` and the existing
normalizer's configuration/signature admission. The compiler's expanded source,
patch and configuration recipe, and the old qualified realization's recipe,
are not retained. Older GCC 15.3 observations do not establish that old recipe.
Do not inventory those merely to construct a selector.

The proposed predicate is restricted to that source/package-provenance and
current GNU compiler/configuration contract. Compare the actual compiler with
the corresponding package set's normal compiler value; do not write either
compiler's store path as a golden. Keep nine imports for absent/unmatched context.
A matching predicate selects a candidate expectation only: exact comparison
and fresh qualification still govern the actual realization. This is not a
claim that the source version, package label or flags alone explain codegen.

One API fact remains necessary before release: how the existing production and
planner callers can supply provenance bound to the actual package import/kernel
source rather than an unrelated root-input label. Current `mkConfiguredTarget`
does not export such a provenance carrier, and `kernel.src.rev` has not been
established as an available attribute. The requested next step is only a bounded
inspection of those existing caller/source-constructor boundaries for an existing
carrier or smallest optional argument. No expanded recipe fingerprint, config
inventory, evaluation, source acquisition or build is requested. If faithful
binding needs broader wiring, report that concrete limitation before proceeding.

The digest impact is precise: changing `.1`'s selected expectation changes its
producer digest, input digest and module name. Descendants `.2`–`.5` receive
changed ancestor references, input digests and module names; their own producer
digests stay unchanged if their own expected fields, target and builder do.
Re-derive all five final producers and manifests. Generated headers remain bound
to their actual inputs, but ancestor digest change alone does not prove header
bytes changed. Retained declarations show separate NFS-client/sysfs ownership
in `.1`, diverse fixes including NFSD in `.2`, TCP lifetime in `.3`, lookup in
`.4`, and NFSD sequence in `.5`; none establishes the extra import in later
members. Their constructors take no earlier producer output, but serialized
graph independence remains to be confirmed in the admitted dependency plan.

#### Shared five-producer scope and one combined check

The changed source preparation and target toolchain are shared by all five
retained additive producers. The observed import discrepancy belongs only to
`.1`; it does not establish any emitted import or mismatch in `.2` through `.5`.
Before choosing a correction, K relates the supplied expected declarations and
payload/function ownership to the shared source change, recording any existing
overlap without repeating source inventory. Neither the new import nor a
compiler-version rule is copied to other members without their own evidence.
The source/symbol proof above remains the smallest faithful attribution check;
a five-producer build is not needed merely to explain the extra symbol.

After the expectation boundary is settled, source is committed and affected
quick checks/review pass, prefer one normal Nix build invocation with
`--keep-going --no-link` over serial fail-at-first capture retries. Name all five
exact final producer derivations, using the existing CI/cache builder route
and lead-admitted resources. K prepares this from the existing producer graph;
if an actual member-output dependency prevents independent continuation, report
that limit rather than changing the graph. Use one job initially, preserving
the established per-build core limit. Inspect the ordinary dependency plan first;
no new kernel/compiler chain or unassessed dependency build is admitted by this
check design.

Every producer keeps its full strict inspection. A closure mismatch may leave
other independent producers running so the single attempt can collect their
results. A failed producer remains failed and supplies no installed output,
capture or publication. Successful outputs are ordinary Nix store results only;
do not create a capture, branch profile, cache publication or qualification claim
from this diagnostic boundary. Retain each terminal result and exact mismatch
from the existing logs, then address related corrections together. Do not retry
an unchanged failed member or launch qualification rows from a partial set.

Measured `.1` cost is about 18m38s, including its 18m25s build phase. Five similar
uncached attempts would total about 93 minutes serially; use 90–120 minutes as
an initial planning estimate, not a measured bound for the larger members.
Existing successful substitutions and exact input reuse may shorten it. Stop
after one attempt per member, and reassess at 30 minutes for an unfinished
producer or 120 minutes for the batch, using progress and remaining work before
extending admission. Quiet compiler output alone does not justify termination.
Unexpected source/target drift, a shared preparation/toolchain failure, an
unassessed cold build or resource failure returns the batch to lead/owner for
diagnosis instead of continuing equivalent failing work. Existing monitor
ownership handles intervention; no timeout wrapper or new workflow is needed.

This combined artifact check is the smallest existing check that can expose the
other members' actual compiler-dependent closures while preserving strict
admission; metadata and `.1` source proof cannot predict them. It is conditional
on the preceding evidence and correction, not a new execution release. A later
expectation change may alter descendant digests; reuse successful results only
where final producer/input identities match. The existing all-five successful
capture, publication verification, complete campaign and ordinary regression
remain required separately on the accepted final source.

#### K current-source expectation selection: sufficient implementation brief

**Ready for lead allocation; owner implementer2.** K's bounded carrier inspection
resolves the remaining prerequisite. Reuse the existing `nixpkgsRevisionFor`
pattern in `nix/flake/outputs.nix`: actual package-source equality gates metadata
from the flake input object. Apply it to the final service `pkgs` and the planner's
`livepatchSystem.pkgs`, since module evaluation may replace the initially imported
package set. No expanded GCC recipe, old-compiler reconstruction, optimization
investigation or further prerequisite inventory is required.

Owned files/interfaces are `nix/flake/outputs.nix` (source resolver, existing
`vpsadminosSystem` specialArgs and qualification-planner call site),
`os/modules/services/livepatches/default.nix`, `os/livepatches/lib.nix`,
`os/livepatches/batches/6.12.113/1/default.nix`, and the existing focused
`os/packages/livepatch-module/tests/eval.nix`. If the already identified planner
caller resides in a separate flake helper, K reports that exact path and changes
only its same context handoff. Brief documentation belongs in
`docs/os/livepatches/process.md` and the existing 6.12.113 target page. No
`os/default.nix` contract change, importer framework, producer/inspector exception,
workflow change or new registry belongs to this correction.

Add one internal `livepatchPackageSourceFor effectivePkgs` helper. Return null
when the actual package path is missing or differs from `nixpkgs.outPath`, or a
needed source/normal-compiler value is unavailable. Otherwise return `revision`,
`narHash` and `sourcePath` from that flake input, the checked `actualPath`, and
`normalCompiler` from that source's
`legacyPackages.${effectivePkgs.stdenv.hostPlatform.system}.stdenv.cc`. These are
source-owned values, not root lock labels copied onto arbitrary packages. The
normal compiler must come from the source package set, not the overlaid effective
package set that may also replace the compiler. Preserve caller argument
semantics when forwarding this resolver through existing specialArgs. The service
uses it optionally on final `pkgs`; direct `os/default.nix` callers without it
get null. The planner uses the same helper on its final system packages.

`mkConfiguredTarget` accepts optional `packageSource ? null` and returns one
`expectationContext` containing that record plus its actual `kernel`, `toolchain`
and `zfsBuiltinPkg`. Revalidate supplied actual/source path agreement; incomplete
or mismatched provenance cannot enable the new clause. Thread optional
`expectationContext ? null` through `normalizeCatalog`, `normalizeBatches` and
`normalizeBatch`. Static `build.expected` attribute sets retain their current
normalization. A function-valued `build.expected` receives exactly
`{ target = normalizedTarget; context = expectationContext; }`; resolve it once
and apply all existing expected-field/type/closure checks to the resulting
attribute set before computing any producer or lineage digest. Other input types
and non-attribute-set results fail normally. Do not serialize raw context or add
it to the public manifest: existing exact target identity and the selected
expected fields already enter producer identity.

Only release `.1` uses the callable. Keep its original expected set as the
default. Select that set plus the single additional import
`.klp.sym.vmlinux.nfs_destroy_server,1` only when all of these conditions hold:

- The context is complete, source/actual paths agree, and package-source revision
  is `3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495` with NAR hash
  `sha256-xcFPCx9jwVrzyrPS6SuFmnaHUbNlw9C5qQWEfx/ksBg=`.
- The target is 6.12.113 on x86_64-linux, with the reviewed vermagic
  `6.12.113 SMP preempt mod_unload modversions` and all existing configuration and
  signature admission intact. Context kernel/source/compiler identities must
  correspond to that normalized target, not a different target's record.
- The actual `kernel.src` carries the canonical archive URL for
  `https://github.com/vpsfreecz/linux/archive/1dfea587406b7dd79973831d1677fb2418e5e9aa.tar.gz`,
  hash `sha256-IvyBosmZkpWxAK4Bz0sQ+RBwUQZwN+GtBxwjBY1lAdQ=` and flat output-hash
  mode from the owning fetchurl constructor. Use actual `urls`/`hash` metadata,
  not an invented `src.rev` or catalog labels detached from an overridden source.
- The actual toolchain is GNU 16.2.0, and both it and `kernel.stdenv.cc` equal the
  carrier's source-derived normal compiler value. Compare derived values without
  authoring compiler store-path or module/digest goldens.

Missing fields, a changed source/compiler/package provenance, unsupported target
or absent external context retain exactly the original nine-import expectation.
They do not accept either closure: the normal inspector still rejects any actual
mismatch. Do not infer support or qualification for unmatched builds. Likewise,
matching the current clause selects one candidate expectation, not a claim that
all configurations under that metadata produce identical code. Actual target,
compiler/configuration identities, strict artifact comparison and new-realization
qualification remain necessary. No fixes, payload bytes/order, framework,
function ownership, lineage semantics, payload revision or release ordinal change.

Quick acceptance uses existing focused evaluation/inspection fixtures: unchanged
static callers and absent context preserve the old normalized result; the bound
current case selects exactly ten imports while all other expected fields stay
unchanged. Exercise wrong/missing package path, revision/NAR, source URL/hash,
compiler identity/version/type, target/context identity and direct external
callers. In particular an overlaid compiler must not pass by changing both
effective `pkgs.stdenv.cc` and the supplied toolchain. Preserve actual exact
inspection refusal for a missing required import or an unexpected extra import;
do not replace those checks with a permissive selector test.

One bounded non-IFD current-target/plan evaluation verifies the actual constructor
metadata representation, final package binding, production/planner equality and
all five producer/manifest identities. Unexpected absent/rewritten source fields
return to the owning constructor for a precise correction; do not guess an
alternative URL or broaden matching to force selection. Check the digest effects
already recorded above and unchanged payload/qualification declarations. Keep
the existing focused checks and normal hooks; no kernel/producer build belongs
to this quick gate. Document target-dependent expected closure and the unchanged
historical qualification scope, without rewriting the old successful receipt.

Lead may allocate isolated work from reviewed H head `5306...`, preserving the
seven reviewed df7 objects and backups and keeping canonical df7 frozen. K records
logical K ownership/version and source-preserving successor history; lead owns
all index/history/adoption/publication windows. After committed quick checks and
affected review, the already accepted five-producer keep-going plan remains the
next artifact gate, subject to final identities and actual builder/resource
admission. No build, capture, publication, VM or rollout is authorized by saving
this sufficient brief. H helper recovery proceeds independently.

#### K runner admission: accepted ordinary CI route

Lead accepts ordinary CI assigned-job scheduling for the exact reviewed final
feature head. The existing shared runner serializes its assigned jobs; this
protection does not cover a separate SSH-launched build. No manual side-build,
listener stop/mask/reconfiguration or new drain mechanism is selected. The GC
marker/lock is not an admission gate. An unproved host ccache path is removed
from the diagnostic prerequisites; its absence did not establish cache contents.

For this route, lead explicitly selects the existing stop-at-first-failure
behavior as a narrower gate than the earlier keep-going proposal. It does not
collect all independent failures. Success still requires all five exact final
producers and their complete strict inspections, with no partial capture or
acceptance. The first failure returns its concrete member finding to K for
diagnosis; it does not authorize an unchanged retry or weaken admission.

K's bounded package `eba2b0da` proves from the existing workflow/CLI that the
command covers all five members, preserves strict checks and stops at the
intended failure boundary. A missing member or unsafe extra action returns as
the exact command-placement gap. No framework or new workflow is requested.
Keep the accepted exact dependency set, assessed build limits, one attempt per
member and final source/input identity requirements. The previous five-attempt
time estimate is not a guaranteed duration or admission for this CI job.
Lead retains coordinated history/publication, resource and operation admission;
this route choice launches no push, query, dispatch, build or source change.

**Full existing pipeline admitted by lead:** K's workflow proof confirms all
five production attributes and full strict inspection before final capture.
There is no build-only switch: the normal workflow continues through complete
capture, signed closure/cache/profile publication, 24 dedicated rows and its
affected-target ordinary coverage selection. Lead deliberately admits that full
pipeline within the port verification scope; do not add a workflow, shim,
manual SSH build, drain action or extra dispatch to limit it to preparation.
The recorded 20-build warm plan applies only to its measured host-1 snapshot;
actual runner, cache, source and result evidence must be recorded for this run.
Normal realization by the responsible CI runner is intentional. This does not
authorize an unexpected local developer kernel build.

K's `3db8bcc5` window permits publication of exact reviewed `7861...` on a new
owned feature branch with its automatic CI. Canonical df7/H sources and history
remain unchanged; default-branch integration is not authorized. Lead owns the
post-push runtime-CI registration from bounded discovery. Pipeline admission
does not imply successful capture, runtime results, 1800-second release
qualification, promotion or whole-port readiness. This tracking addition grants
no action beyond the lead's explicit publication window.

#### Pre-publication staging refresh retaining upstream Puma 8.1.4

**Sufficient amendment for lead allocation; owner implementer2 (K).** Supplied
fetch evidence advances staging from `c02023fb91aca5dcf098b67ebe43861c23d53bde`
to `8cab9a6003b2d039d35f37d7bfd17f3433802eda`: one bot commit changes only
`os/packages/osctl-exporter/Gemfile.lock` and `gemset.nix`, Puma 8.1.3 to 8.1.4
and its corresponding hash (3 additions/3 deletions). It overlaps the owning V
generated commit `3bc3...`, with no kernel, root lock, K or payload change.
Lead requires this minimal refresh before first publication; the prior `7861...`
publication window therefore waits for the refreshed committed head and review
disposition. The normal full CI route otherwise stays unchanged.

Use the established isolated replay procedure and normal hooks, preserving the
exact reviewed old base/head/range, dated backups, refs, authors and author dates.
Replay onto exact `8cab9a6...`. Preserve every nonaffected port patch and source
byte. For the two known overlapping generated files, retain upstream Puma 8.1.4
and its exact upstream checksum while retaining legitimate port packaging changes.
If reconciliation changes the relative port patch, keep that change in the
owning V generated stream and apply its logical patch-version rules, preserving
the subject-only generated-message exception. If the disjoint upstream Puma hunk
allows an unchanged replay, retain the exact existing subject/message and
unversioned v1: a pure transplant does not advance the logical patch version.
Record upstream Puma as a baseline change, not an invented port revision.
Preserve other messages and provenance. No extra fixup, dependency-update stream, generator refactor or
migration is introduced. This expressly permits the known two-file mechanical
reconciliation; any other conflict or unexplained source/generated delta stops
for owner/lead disposition. Canonical df7/H remains untouched until lead adoption.

K supplies the old/new complete series and range comparison. An unchanged replay
must show equivalence for every port patch; any necessary V owner change must
be explained by the known Puma reconciliation. Do not assume that same-file
overlap changed the relative patch when its hunks are disjoint.
Prove the final tree equals the reviewed port tree with exactly that retained
upstream packaging adjustment, and compare the two files against both old port
and new base so neither side's legitimate changes disappear. Record clean final
state, hooks, preserved recovery refs and the unchanged no-migration conclusion.
Check only affected generated syntax/lock-to-gemset version/hash consistency.
One bounded final-source/input/five-producer identity refresh binds the new head
and plan; reuse exact existing derivation/input records where equal. No repeated
warm dry plan, compiler test or full quick suite is justified by this mechanical
baseline change alone. Changed consumers remain subject to actual affected-input
verification; prior runtime evidence keeps its original source/realization scope.

Under mandatory-change-review, mechanical generated dependency content does not
require a standalone substantive code review, but overlapping reconciliation and
complete-history duties remain. Lead obtains the retained reviewer's bounded
refresh/history disposition on the committed range, two-file reconciliation,
single generated stream, equivalence and migration evidence. Reuse unchanged
substantive review lanes and exact receipts; do not repeat the whole port review
or invent a new certification framework. Any substantive conflict resolution or
unproved scope returns for its affected checks and review. Publication remains
held until this disposition and quick identity/equivalence evidence are complete.
This amendment authorizes no architect query, evaluation, build, source/history
mutation, push, default integration, deployment or lifecycle action.

#### K `.2` closure: source and symbol prerequisite before implementation

**Owner K; source correction and interface extension remain held.** Exact source
`0e6e749b07f6541762d82bae1e77d48bc2beb458`, Livepatch run 46807470735 attempt 1,
passed `.1`'s strict member processing and failed `.2` after kpatch in checkPhase.
The supplied full log is SHA256
`fc5d3e3b5791136e621c0035e4c3636b12704293eee0840f685d442397fc63fd`;
its observed closure is `74abb666aa01fe91f8b517eaea3d701c3c1090e026968ca777b9557c4acd7114`
and mismatch summary is `f209f0de12ecfa05e7cf8eb7137ee4f90c501e915b113d4012c7b39cb6d0de04`.
Only functions and imports differ: 61 to 63 replacements, with no missing
function and added `vmlinux:tca_action_gd@1` and `tcf_action_add@1`; 359 to 373
imports, seven absent and 21 additional. All other compared fields match.
Members `.3`–`.5` and runtime rows did not execute; complete capture/publication
did not occur. These facts do not authorize the observed closure automatically.

The normalizer requires exact equality between expected functions and explicit
fix ownership. The canonical `tc-action-release-ordering` patch
`969ad6f2b266f383b44194d50d15631969b26222` changes only `__tcf_action_put`;
the existing fix owns that function and `tcf_idrinfo_destroy`. Architect's scoped
read of retained source `1dfea587...` establishes `tca_action_gd`'s put-many and
delete paths reach `__tcf_action_put`, and `tcf_action_add` reaches
`tca_put_bound_many`. K completes that helper edge and the exact target bindings.
The patch moves action IDR mutex acquisition ahead of binding/reference updates,
leaves cleanup after unlocking, and changes no public prototype or data layout.
This establishes a source relationship, not exact inlining/codegen attribution
or sufficient livepatch safety by itself.

The bounded remaining proof covers only the two new functions and 28 import
deltas. K binds each replacement to the actual configured object and kpatch
symbol position, relates its full source path and lock/refcount/lifetime behavior
to the same canonical fix, and checks its existing oracle/transition contract.
An independent semantic change or new state/lifetime assumption stops this
adaptation. Preserve the published fix, payload, framework and lineage semantics;
new function ownership is admissible only as proved target-dependent transitive
emitted coverage of that same fix.

For the 21 additional imports, identify actual target object, symbol/type/position
and intended source role. The eight `__msg.*` entries and
`__skb_pull.part.0@13` need the exact duplicate occurrence's source/object
association, not just a matching name or count. The ceph/libceph entries belong
to their exact module objects; data references such as `tcf_action_policy` retain
their real types and storage semantics. Account for the seven absent imports in
the affected source/function groups without dropping a fix or an expected
replacement. Exact optimization attribution is unnecessary when source and
target binding suffice. Use existing source/log/ELF evidence; if unavailable,
return the precise missing object, table or origin association and smallest
read-only proof to lead before any remote operation. No 373-symbol inventory,
old-compiler reconstruction, object rebuild or attribution campaign is selected.

Conditional smallest correction: reuse the existing bound expectation context
for `.2`'s one exact expected set, and allow `fix.functions` to be either the
unchanged list or a pure selector with the same `{ target; context; }` arguments.
Resolve once before `normalizeFunctionList`, ownership checks and all identity
computation. Only the TC fix selects its original two plus these two proved
functions; static/unmatched contexts keep the original ownership and 61/359
expectation. Share the selection predicate between expected closure and fix
ownership without a registry, observed-output choice, optional union or inspector
exception. Exact ownership, overlap, lineage and full closure admission remain
unchanged. This is a proposal, not implementation authorization: the source safety
and exact-target evidence above must be sufficient first. Lead owns source,
history, review and execution windows; the normal full CI route is unchanged.

**K source proof delivered; exact target records remain the blocker.** The
retained `source-proof/conclusion.md` closes `tcf_action_add`'s path through
`tca_put_bound_many` (skipping `ACT_P_CREATED`, then `tcf_action_put`, with
`module_put` on the final put) to the same canonical helper. Both new source
functions therefore reach the unchanged TC fix. This still does not identify
emitted inlining or prove every source path was exercised. The existing oracle
covers filter/qdisc creation, traffic and deletion; it has no explicit standalone
RTM action GET/DELETE coverage. Preserve that limit without inventing a passed
test or expanding the current source-proof package into new runtime work.

All seven absent imports are source-accounted: four verifier helpers remain in
the existing verifier fix group; `mon_dispatch.cold` remains in monitor dispatch;
`ceph_monc_blocklist_add` remains in the SNAP corruption/fencing path; and
`is_path_reachable` belongs to namespace/pivot-root, not BPF. All 61 original
replacement functions remain in the observed closure. The 21 added imports have
source-role grouping, but nine duplicate-local origin bindings remain unproved.
Source accounting does not substitute for those target bindings.

The smallest remaining evidence bundle is the exact configured
`fqih...-linux-6.12.113-dev/vmlinux` records for two added functions and 19 added
imports, including type/binding and occurrence under the existing kpatch lookup
convention. Retain the FILE/section/source association needed for the eight
`__msg.*` symbols, `__skb_pull.part.0@13` and policy data; a name/count alone or
an assumed ELF-table ordering is insufficient. The other two imports need the
actual ceph/libceph objects used by this producer. Its log identifies
`/build/tmp/cache/tmp/module/fs/ceph/ceph.ko` and
`/build/tmp/cache/tmp/module/net/ceph/libceph.ko`, with `.symtab` companions.
Their surviving contents have not been established, and vmlinux is absent
locally. Do not substitute an installed module or reuse the earlier NFS-only
symbol proof as evidence for these symbols.

Recommend one lead-admitted, bounded read-only collection by K using the exact
retained target/tools and those already identified producer object/table paths:
read selected records and relevant origin metadata if present, report exact
absence otherwise. Do not scan unrelated build directories or retrieve a new
source/compiler inventory. Use kpatch's actual occurrence convention; report
missing origin metadata rather than guessing it from duplicate names. If these
objects were removed, return that precise evidence limit before any alternative
object acquisition or rebuilding proposal. No symbol/inspection check is waived,
and the callable ownership/63-function/373-import correction remains held.
This recommendation grants no remote read, acquisition, build or source window.

Before K's admitted target read, the exact occurrence-convention source proved
absent locally: the actual `.2` kpatch-build derivation uses
`/nix/store/xdvj0vn3dal8rc68gs1a756nqyppr1c7-source`. The earlier unique NFS
symbol receipt supplies no duplicate-ordering convention. Architect has no
retained exact citation that closes this gap. Proposed smallest amendment to the
same unlaunched read is to include only the already-named lookup/header/diff-object
source files at that exact source, if present on runner3, accounting for the
existing package patches that affect lookup. No directory search or binary
reconstruction is selected. Raw target ELF/FILE/section rows can be preserved
without assigning occurrence numbers and interpreted after the convention is
established. If source or origin metadata is absent, report the exact absence
before considering source substitution; do not repeat the target inventory.
Lead must admit this narrow source-read extension. Implementation remains held.

**Vmlinux boundary now sufficient; only module-table provenance remains.** K's
one admitted runner3 read succeeded in 5.870 seconds. Interpretation
`96850dfaaaf37bc053b0dbd5e4f287e104533ee185963db067dee54b4c4053cd` binds the
exact vmlinux (SHA256
`7b88b804eb50e6202e852729be33d9a90c7ce75840de4113cef1c8839b56ee1e`) to both
new replacements and all 19 added vmlinux imports. Both replacements are unique
LOCAL FUNC entries at position 1 in the act_api.c FILE block. All eight selected
message objects map to TC strings in that block; identical fill-message source
sites remain indistinguishable, without implying different data semantics.
The selected skb clone maps to ip6_offload.c, and policy data to act_api.c.
The exact lookup source establishes address-based local occurrence numbering
and FILE-local-list matching rather than assumed readelf row order. These
bindings, together with the same-fix source safety account, suffice for candidate
design. No further vmlinux/source/optimizer investigation is selected.

Both temporary module objects and both `.symtab` companions are absent. Do not
infer their contents or replace them with a different installed module. The
retained resolver provides a possible independent evidence route: local lookup
requires matched FILE-local lists, rejects missing/ambiguous matches, and
calculates the resolved position; emitting a KLP relocation requires successful
lookup and carries that result's object/position. The retained per-object log
shows the named libceph/ceph tables supplied to successful mon_client.o/snap.o
diff operations. This is resolver evidence, not recovered raw module rows.

K now supplies only the remaining local retained script/log/input provenance:
whether each temporary module was copied from an exact store input or built
by kpatch's original build, and the actual copy, symtab and diff sequence.
Relevant package patches must preserve this chain. If those facts establish
the original target-table provenance, assess the two imports using the audited
resolver and source roles with the raw-row limitation explicit. If not, report
the specific missing known object/script evidence before an alternative read
or recovery proposal. No new remote collection, installed-module substitution,
acquisition, sandbox reconstruction or build is selected. The `.2` callable
ownership and exact 63/373 correction remain conditional on this final chain.

K's retained provenance now establishes original and patched grouped make
invocations with both module targets, followed by readelf and successful diff
operations on the named temporary objects. The actual producer first copies
`/nix/store/yrk1bx3k4shz9n6bzfcm6gdh47qcz5wg-kpatch-build` into its build tree.
The missing edge is the module-save/link behavior in that exact installed
`kpatch-build/kpatch-build` and `kpatch-build/kpatch-cc`; both files are absent
locally and were outside the previous three-file read. The full trace does not
expose their module-preservation command. Do not infer this edge from make
invocations alone. The smallest next evidence is one lead-admitted read of only
these two known files at that exact store output on runner3, with their hashes
and no script execution. It must establish when the original module is saved,
how the pathname maps to `TEMPDIR/module`, and whether the patched build can
overwrite or substitute it. Missing files or delegation to unavailable code
returns the precise limit. No repeated ELF collection, directory inventory,
installed-module substitution, acquisition or build belongs to this request.

#### K `.2` final sufficiency decision and implementation amendment

**Sufficient for lead allocation; owner implementer2.** This supersedes the
preceding `.2` implementation hold. The accepted installed main script
`c17b2bfe74b615db0b1f988da41ffd919dccb795c66efac17ff9ce505f97ec71` and wrapper
`e7c867d9df2c2fb348298524826c7f971aee86569c7b779e592ecf8cdba17954`, together
with the actual producer log, establish the supported normal chain: original
grouped make with saving disabled, patched grouped make saving the existing
build-tree module before relinking, exact saved-module symbol tables, successful
resolver operations and the two observed imports. This is a defensible
resolver-based binding for preparing the current candidate; no installed module
has been substituted and no raw table rows have been reconstructed.

The wrapper's unconditional `cp -f` has no first-save or explicit failure guard.
A repeated link could overwrite a saved original with an earlier patched output;
the log proves neither a unique linker invocation nor saved-module hashes. This
is a residual evidence limit, not evidence that an overwrite occurred in this
run. It does not defeat candidate metadata binding under the supported existing
pipeline. Do not claim immutable first-save preservation, independently recovered
module types/addresses or runtime compatibility. A demonstrated copy failure,
repeat-link overwrite or wrong target would reopen the producer issue; none is
established by these records. No first-save hardening, new provenance mechanism,
further collection or diagnostic rebuild is required for this amendment.

Implement only target-bound emitted closure and fix-function ownership:

- Reuse the exact current-target predicate/context already reviewed for `.1`.
  Factor that pure predicate into one small private helper under
  `os/livepatches/` if needed so `.1`, `.2` expected closure and the TC ownership
  selector cannot diverge. Preserve `.1`'s selected values and predicate behavior;
  add no variant registry, broader compiler match or new context fields.
- In `os/livepatches/lib.nix`, allow `fix.functions` to remain a static list or
  be a pure function of the existing `{ target; context; }`. Resolve once before
  the existing function-list normalization, ownership, overlap and identity
  checks; require a valid list. Static and unmatched behavior remains unchanged.
- In `.2/default.nix`, select the original expected fields plus the two proved
  TC replacements and exactly the seven removals/21 additions recorded in
  mismatch summary `f209f0de12ecfa05e7cf8eb7137ee4f90c501e915b113d4012c7b39cb6d0de04`
  only for that bound current target. Author these exact deltas in source;
  never load observed output to choose or relax an expectation. The result is
  exactly 63 functions/373 imports, with every other expected field unchanged.
- In `.2/fixes/tc-action-release-ordering.nix`, the same predicate selects its
  original two functions plus `tca_action_gd@1` and `tcf_action_add@1`, both in
  vmlinux. The original static/unmatched contract remains two owned functions
  and the batch's original 61/359 expected closure. All other fixes stay intact.

Exact fix-function equality, predecessor overlap, semantic/oracle ownership,
symbol positions and the full producer inspector remain mandatory. This records
the same canonical payload's target-dependent transitive emitted coverage, not
new source fixes or changed published payload semantics. Preserve every payload
byte/order, fix/provenance/oracle ID, framework, ordinal and payload revision.
No new standalone RTM action runtime coverage is claimed or added here.

Use the existing focused eval/inspection tests for current 63/373 versus original
61/359 selection; unchanged static results; invalid selector return types;
context mismatch; and rejection of missing, extra or wrong-position ownership
and imports. Reuse unchanged predicate negatives, adding only coverage needed
for the ownership consumer. Prove the production/planner use the same selected
ownership and expected set. One bounded non-IFD final identity check must show
unchanged `.1` values, `.2`'s changed producer/input digest and module name, and
the resulting `.3`–`.5` ancestor/input/module identity changes without guessing
their emitted closures. Descendant producer digests stay unchanged where their
own target/builder/expected/fix fields do. No full compiler/kernel or producer
build belongs to the quick checks; retain normal hooks.

Update the existing process and 6.12.113 target documentation narrowly: distinguish
immutable source-fix semantics from target-selected emitted coverage, preserve
old qualification records, and state these evidence/runtime limits. Fold this
port-caused correction into logical K with its required version/history and
source-preserving successors, retaining reviewed `0e6e...`, backups and failed
receipts. Lead owns isolated source/index/history windows and canonical adoption.
After committed quick checks and affected independent review, use the admitted
normal full CI route: all five strict producers before complete capture, then
the required dedicated/ordinary verification. No old `.2` qualification transfers;
unknown-module refusal and retained-generation removal/recovery stay unchanged.
The missing raw tables and possible repeated-link behavior must remain visible
in review and final evidence. Saving this brief launches no source edit, build,
CI rerun, publication, deployment or lifecycle action.

### Main CI `0e6e` runtime disposition and bounded diagnosis

Reuse H's single actual manifest
`437376074746d0224cad94ff2cfcf0dae7ed586c8c2641c320b4db2216a0de34`
and main receipt
`636b9cbcf02e5318aa185e39c271a6c1888a3f445922f9f398dde00e3c0fb003`
for run 46807470801 attempt 1. All 112 configurations prebuilt; the runtime
reported 108 expected successes and four unexpected failures. H8 has seven
passes and one failed switch case (nine of its ten examples pass). Both retained
26.05 persistence scripts actually completed successfully. These results remain
bound to `0e6e...` and their recorded inputs; they do not establish full H8 or
whole-port acceptance, nor transfer to changed consumers without final identity
evidence. The previous BPF/module-aggregation prebuild failures did not recur.

The four failures form three bounded diagnosis packages. H retains the exact
initrd SSH follow-up; lead allocates the other two owners and all source/check
windows. No correction or new execution is released by this record.

- **Perf:** positive callgraph has no successful event: software events return
  129 and hardware alternatives segfault with 139 using the recorded perf 7.3.7
  tool. Resolve exact failing argv/diagnostics and the tool's owning package/test
  interface from retained evidence before selecting a tool or test correction.
  A newer perf version alone does not establish a kernel-compatibility cause.
  Earlier negative commands also segfaulted; those outcomes cannot substantiate
  intended permission denial. Preserve both the working-positive and genuine
  denied-negative contracts, with no skip or generic nonzero-exit substitution.
- **NFS startup:** treat cancellation and exportfs mount as one shared startup
  boundary. Parent start returned zero but server PID never appeared; the last
  reported work was networking and the fork child waited in a futex. Establish
  the owning spawn/wait path and the exact missing child Ruby/native stack; do
  not label this GC, mutex, transport or cancellation failure from futex alone.
  Use the retained logs/source first. If the stack was not captured, the owner
  proposes one faithful existing failing startup case with the specific evidence
  needed at its failure boundary, estimated cost and stop condition. Do not
  rerun both cases or the whole suite merely to rediscover the timeout.
- **Initrd SSH cleanup:** bind the exact rendered cleanup command, keep-marker
  state and execution order to inherited `/bin/sshd -e` PID 206/PPID 1 and the
  surviving port 2222 listener. The declaration of `pkill` alone does not prove
  that the intended cleanup ran. Preserve the separate normal SSH service and
  the existing listener assertion; do not broaden killing, add a delay or weaken
  the assertion before the rendered-script/process evidence identifies the cause.

Each owner returns the first established cause or one precise missing artifact
or runtime fact, plus the smallest correction/check proposal in the owning
boundary. Reuse the retained ZIP, shared manifest and logs; no duplicate download,
run observer, full-case graph inventory or unmodified CI retry is selected.
Already successful activation/module/nftables examples remain evidence for their
actual inputs. The separate CI-host cache/profile success is not per-test host
or VM equivalence. K livepatch correction and H's three runtime boundaries retain
their existing separate ownership; lead sequences any overlapping source work.

G's retained-source diagnosis narrows the shared startup boundary: start only
creates the runit link and returns without readiness. The fork child performs
syscmd calls before setns, umount/unlink, unshare and the second fork/PID write.
`syscmd` logs before `IO.popen`/read/close/status, so the final iproute message
does not prove command return or entry into setns. Existing collection omits
these sleeping exportfs children and has no Ruby/native stack or loaded-native
identity. Do not select a GC, namespace-wrapper or Fiddle correction from that
message or a futex wait alone.

The proposed next diagnostic remains one fresh serial existing
`osctl-exportfs/mount` case, with narrowly enabled capture in the existing
`after_test_script_run` collector before teardown. Capture exact parent/child
PID and start ticks, passive task/syscall/wchan/namespace/maps evidence, then
bounded symbolic native/Ruby frames using available matching tools. No inferior
function calls, Ruby injection, unsafe signals or namespace-helper reentry;
detach before ordinary teardown. An optional short syscall trace needs a named
remaining question rather than automatic stacking of instruments. A diagnostic
tool addition must be recorded as a changed diagnostic host closure while
preserving actual kernel/Ruby/exportfs/native inputs; do not call it the identical
CI test host. Exact debugger/symbol/helper availability and guest access are
unproved; absence returns a precise gap before VM admission, not a cold rebuild.

G proposes `--timeout 120` and estimates 5–10 minutes warm, versus the previous
roughly 17 minutes, but its actual timeout scope must first be established. It
must reach the same PID-wait boundary after the reported roughly 125-second setup
and still invoke the collector before teardown; a 120-second whole-case deadline
would not establish that. A shortened diagnostic wait does not qualify production
timing. Keep all assertions/data and stop after one captured failure or one
nonreproducing pass, without automatic retry. Source/hook modification and runtime
remain unallocated until lead accepts sufficient preparation and opens the needed
window. This adds no check or debugger framework.

A's retained perf source fact preserves the intentionally filtered PMU contract:
the test requires exactly kprobe/uprobe and hides cpu/software/tracepoint/
breakpoint. Do not expose hidden PMUs merely to make a positive command work.
The later named software-event rejection and hardware crash remain separate
facts to diagnose under A; perf's selection from `linux_latest` alone establishes
no incompatibility cause. Both useful positive tracing and genuine permission
denial remain acceptance requirements.

**G timeout settled; concrete diagnostic tooling selected.** G's immutable
source proof establishes that CLI `--timeout 120` supplies each machine command's
default deadline, and the PID wait starts its own timer. The preceding roughly
125-second setup does not consume that wait; the explicit 20-minute online wait
is unchanged. The retained longest pre-start command was 8.07 seconds, which is
not a guarantee for a future run. A different early timeout must be reported
without retry. The failure hook runs before stop/destroy; its existing explicit
300-second allowance is independent of the CLI default. Keep the diagnostic
capture itself bounded to at most 60 seconds within that hook.

Select the normal GNU GDB package from the diagnostic test's existing package
scope, with passive proc/syscall/wchan/namespace/maps capture first. Use batch
attachment to the identified parent/child, all-thread native backtraces with PCs,
normal detach and recorded status. Ignore user initialization and automatic
target-script loading; disable debugger function calls and automatic debuginfod
downloads. Do not execute Ruby/native functions inside the target or introduce
another tracer/runtime. Matching existing symbol/debug outputs may improve
symbolization; do not rebuild Ruby, exportfs or its native extension to create
them. Keep executable/map/build identities with the captured addresses.

Useful native stack evidence identifying the blocked syscmd or native-wrapper
boundary is the required diagnostic result. Ruby-level frame decoding is optional
only when an existing matching helper can read it without inferior calls; do not
build a decoder or block on a new Ruby tracing package. Unavailable Ruby frames
remain explicit, and addresses/futex alone must not be presented as a proven
cause. Omit the optional syscall tracer initially; add it only if the resulting
evidence leaves a concrete question and lead admits that next step.

G prepares the exact debugger/symbol/guest-access and diagnostic-host delta through
the existing package route for lead admission. Missing or cold prerequisites
return as a precise gap before VM execution. The altered diagnostic host must
retain the original kernel/Ruby/exportfs/native inputs and be described as such,
not as an identical CI host. This tooling choice adds no cache query, acquisition,
source edit, VM or retry release; the one-case/one-attempt and original assertions
remain the sufficient diagnostic scope once prerequisites and the window are
accepted by lead.

A's complete retained perf traces now distinguish two userspace boundaries.
The named software event enumerates only kprobe/uprobe and fails lookup with no
`perf_event_open` syscall. The hardware `cycles:u` attempt successfully opens
task-bound events on both CPUs, maps them, obtains IDs and writes data/header
before its first SIGSEGV after the final header/close operation. This is not a
positive event-open permission refusal, nor proof that recording, finalization
or the output file is correct. The exact faulting instruction/stack is absent;
strace's reported data address cannot supply it. Negative attempts show permission
diagnostics followed by SIGSEGV and remain unsuitable as clean-denial evidence.

A owns a proposal for one unchanged positive hardware-event/workload fault-stack
capture with the exact perf executable, actual kernel and matching symbols.
Preserve the test's container/user namespace, capability, PMU-visibility and
paranoia context; do not move the command into a more privileged host context
and treat it as equivalent. Record any diagnostic-tool-only delta separately.
Stop at one captured first fault or a nonreproducing result, without looping
through alternatives. Tool/source/symbol availability, cost, ordinary process
completion and stop conditions belong in A's existing proposal before admission.
Do not select a parser, libpfm, kernel or version-pinning correction merely from
these trace stages. No extra trace extraction, runtime or source change is
released here.

G's ignored-file diagnostic preparation may use the existing `machine_class_for`
hook for the required pre-workload ptrace preflight. For this one mount case and
machine, return a minimal diagnostic subclass of the otherwise selected machine
class. Override `wait_until_online` only to call `super` with its arguments,
perform the preflight once after successful initial readiness, and return the
original result. Preserve online timeouts, existing class behavior and errors;
do not apply it to unrelated machines or globally replace the test script.
Verify this existing call returns before the unchanged script starts its mount/
exportfs workload. A failed preflight raises immediately and prevents that
workload; report it as a diagnostic prerequisite failure, not the NFS failure.

Preflight checks the actual guest root identity, selected debugger/tool access,
Yama setting when present and effective capabilities, then performs one normal
GDB attach/detach to its own disposable sleep process. Bound this to at most
15 seconds, preserve ordinary attach restrictions, and collect the exact status.
On success or failure, terminate/reap only that owned probe and leave no attached
debugger before continuing or returning. Do not write ptrace sysctls, add target
capabilities or call functions in the inferior. Passing this probe establishes
that the observation route works under the initial guest context; actual blocked
exportfs mappings/identity and any later attach refusal remain part of the
failure capture. It does not prove that the real failure will reproduce.

Keep both this preflight and the narrowly enabled failure collector in the same
existing ignored Ruby extension preparation, loaded once alongside immutable
0e6e failure-extension behavior. No generic before-suite event, new driver,
assertion rewrite or product-code change is needed. The after-failure capture
retains its separate 60-second bound and original collector behavior. Lead must
see the prepared source, input delta and resource/tool receipt before admitting
the single diagnostic run. This resolves the hook choice only; no metadata
operation, guest preflight, VM or workload is launched by this clarification.

### Original diagnostic inputs and A's single-workload runner route

G's completed metadata establishes a source-route mismatch: the clean
`git+file?rev=0e6e...` reconstruction gives exporter `0w05...` and host/squashfs
`gybj...`/`iw4...`, while CI used `rg6...` and `ci9p...`/`fj3x...`. Normal
`RepositorySource` resolves the absolute checkout snapshot, which can include
ignored/untracked bytes consumed by the whole-repository gem source. Equal Git
revision, Ruby, kernel and initrd do not establish equal native exporter inputs.
The changed bytes are unknown. G's corrected evaluation succeeded; it does not
release availability checks, a guessed reconstruction or a diagnostic VM.

The smallest original-input recovery proposal is one bounded read on the
responsible MAIN job runner, owned by G and admitted by lead. Use the exact
`phb4cb0rgmmpxqwcx5h4j1vrsgys2y9f...drv` pathname already recorded at log lines
320–322. G's retained producer inspection establishes that the result directory
contains only a `source` symlink; read its declared result path and that exact
link. Retain the link target, known derivation/result evidence and available
identity metadata. `RepositorySource#snapshot_identity` constructs sourcePath,
revision, shortRev and dirty in Ruby memory; no persisted source-info member is
known. Do not request or guess such a filename, scan directories, realize the
resolver or substitute another checkout. The read can identify the actual
immutable whole-source input even if forwarded in-memory fields remain missing.
Report those fields separately, using the already-read constructor and retained
CI evidence to distinguish established values from unknowns. A missing
derivation/link/target or consequential unsupported source-info value returns
that specific gap; it does not authorize reconstruction from version labels or
an installed gem.

This read needs no whole-closure audit. Once the source result is known, G uses
the existing factory/RepositorySource interface and exact forwarded information
to prepare the original fixture. Exact exporter/native inputs and the baseline
host/squashfs must reconcile before describing GDB as the only diagnostic host
delta. If the required immutable source is not local, report that exact object
for separately admitted normal acquisition; do not realize or copy it as part of
the resolver read. G owns the frozen read proposal and subsequent preparation;
H and A reuse its result. No second source search or independent reconstruction
is needed.

A's perf/debug package metadata can proceed independently as a preparation
design. A's retained static proof binds `linuxPackages.perf` directly to
`pkgs.perf`; the OS kernel-package extension changes ZFS rather than that alias.
Use the exact primary package set with the unchanged OS overlays/source-input
bindings to report perf derivation/output/debug/source and wrapper fields. No
tracing fixture, host, exporter or whole-checkout reconstruction is needed for
this read. Preserve the old full-fixture command unlaunched and prepare a narrow
replacement; do not force a second full host/squashfs comparison. Require equality
with the failing `b1bb...` perf identity before treating symbols as applicable.
Use neutral JSON field names rather than an `outPath` attribute
set that Nix serializes as a string. Missing debug output is an explicit result,
not permission to rebuild perf. G retains the shared GDB identity preparation;
its reported output alone proves neither derivation/debug identity nor availability.
Package metadata, local availability and guest access remain separate results.
Lead owns launch of this narrowed operation; the previous unlaunched receipt is
retained and any changed expression must have its own frozen identity.

For A's later diagnostic, select the existing packaged `test-json-runner` with
factory-derived tracing-tools machines and the original before-suite setup.
Use an ignored diagnostic JSON/script containing only the unchanged positive
`cycles:u` perf-record argv and three-second tracework workload. Preserve the
original container-script helpers and command-local setup, including the marker,
fresh perf output, and save/set-to-minus-one/ensure-restore handling of the host
perf paranoia setting. Before-suite alone does not provide that per-example
setting. Do not execute the negative attempts, alternative-event loop or strace
retries in this capture. The reduced script is a diagnostic specimen; its result
cannot qualify the original example or suite and changes no product assertions.

Launch GDB as the same container root through the normal `osctl ct runscript`
route, with the original perf wrapper and its PATH exports. A shell exec carrier
is sufficient; follow its exec to the exact perf ELF and stay with the perf
parent while the ordinary workload child runs. Keep randomization enabled and
the established no-init/no-auto-load/no-debuginfod/no-inferior-call restrictions.
A host-closure addition of the exact GDB/symbol outputs is acceptable only if
the existing shared-store view makes them executable/readable inside the same
container without changing capabilities, namespaces, PMU visibility or target
packages. Report the exact diagnostic closure delta and prove that access route;
host availability or G's host-root preflight does not prove container access.
An unresolved original-fixture mismatch remains a runtime prerequisite, even
when A's package-only binding succeeds.

Capture the first SIGSEGV PC, native frames and mapped identities before the
handler. Preserve delivery of that pending signal, then allow subsequent
SIGSEGV handling/rethrow without repeated diagnostic stops. A must prepare the
concrete debugger completion commands so detachment cannot silently suppress
the signal or leave perf paused. Account for perf, tracework and debugger
termination through the existing runner before ordinary teardown; a debugger
access/startup failure is a prerequisite failure, not a perf reproduction.
Stop after one fault capture or one nonreproducing workload. The existing warm
5–10-minute estimate excludes unknown input transfers. No extra debugger driver,
source fix, acquisition, remote read, evaluation, VM or workload is released by
this design decision. Lead admits the prepared operation after identities,
availability, same-context access and resource/monitor ownership are settled.

### H initrd SSH diagnostic preparation

H's rendered-initrd receipt
`a4a45cb47cab69ad08f7b5600f44322c7dfb628b3b74754dca4fc48dfe8c73c6`
binds the actual `hi67...` bytes to sshd startup, the PID-file guard, interface
shutdown, `if ! [ -e /.keep_sshd ]; then pkill -x sshd; fi`, then switch_root.
The archive uses BusyBox pkill. No static omission, path/order error or comm
mismatch is established. An absent archive marker does not establish runtime
marker absence. Runtime branch/process/status evidence is the remaining gap.

**PREP design settled; lead has accepted ignored-file drafting and interface
checks.** H owns a diagnostic-only configuration for the existing
`system/switch-to-configuration` case, retaining its original test script, all
ten assertions, resources, normal/recovery SSH and timeouts. Reuse G's original
RepositorySource recovery; do not make a second snapshot reconstruction or query.
H may prepare the instrumentation before that input arrives, but must label the
unresolved input and cannot claim an exact replay of `hi67...`.

The concrete configuration route is settled from H's retained constructor
inspection. Pass a one-case ignored module through the existing make-test
`modules` argument for the primary machine. Add only an `apply` transformation
to the existing `boot.initrd.postMountCommands` option. Its argument is the fully
merged command text: match the exact cleanup block once, replace only that block
with the logging copy, and refuse a missing or ambiguous match. Preserve all
other merged commands and Nix string dependency context. Do not reference the
option's final `config` value from its own transformation, redeclare its default
or type, or replace its contributors with a forced value.

Stage1 already passes that final option value directly to
`replaceVarsWith.replacements.postMountCommands`, and makeInitrd packs the
resulting bootStage1. No bootStage1 derivation override, template replacement,
global overlay or copied module is needed. The factory-owned test script and
all ten examples remain unchanged. Keep instrumentation/configuration in
H-owned ignored files. Save the actual `hi67...` stage1 before/after diff as a
static exemplar, not as evidence of a newly generated initrd. Later admitted
metadata must bind G's original source and name the diagnostic initrd/system
delta; the actual generated script must confirm the same narrow transformation.

Use the existing console/log channel and utilities already present in the
initrd. Immediately before the conditional, record a bounded diagnostic prefix,
PID-file content and the associated process's PID/start ticks, comm/cmdline and
state. Include available proc signal masks/pending bits and socket/FD association
for the listener where existing proc access permits it. Missing process/proc
data is explicit; do not add a debugger or a new guest-tool closure. Limit this
to the PID-file process and relevant listener evidence, not a system inventory.

Keep the original marker test, cleanup command, signal, arguments and switch_root
order. Record branch-taken versus branch-skipped from the actual conditional
execution, not from a separate marker test assumed to represent it. In the taken
branch execute the same `pkill -x sshd` exactly once and save its status before
any logging command overwrites it. Preserve the script's original shell flags
and error behavior; do not wrap pkill in a new conditional, retry, trap, delay or
different failure guard. Observation failures must not abort an otherwise
continuing boot. Record immediate post-command PID/start ticks/state and available
listener evidence, then proceed directly to the original switch_root. Keep the
skipped branch equally visible without running cleanup there.

H's retained stage2 rows lack raw start ticks. Complete the linkage preparation
with one small passive read at the beginning of the existing
`after_test_script_run` failure collector, scoped to this case and primary
machine, before the unchanged collector body and ordinary teardown. Use an
ignored extension of that existing interface, loaded once; no stage2 service,
guest helper write or test-script/assertion change is needed. Bound the added
read to ten seconds without changing test deadlines or collector behavior.
Capture the current port-2222 listener's raw socket/process evidence and each
reported owning PID's raw proc stat/start ticks, comm and cmdline using existing
stage2 tools. Do not hardcode the old PID 206 or inspect unrelated SSH processes.
Missing listeners, exited/reused PIDs, unreadable proc data and collector errors
remain explicit and do not replace the original test result.

This is an after-script snapshot, later than the first failing assertion. If
the listener survives, its PID/start ticks can associate it with the stage1
process; absence later cannot prove absence at the assertion or explain its
earlier ownership. Report that residual gap rather than adding an automatic
retry or an earlier runtime hook. Quick preparation adds only the existing hook
interface/syntax and exact case/machine scope checks; no guest read is launched.

Associate stage1 and new stage2 process/socket records by PID plus start
ticks, not PID alone. A pkill success status does not independently prove a
specific process received or acted on a signal; pending bits and disappearance
have their own limits. Report the observed branch, status and process transition
without inventing a matching or signal-delivery cause. No blanket killing,
extra wait, keep-marker mutation or weakened listener assertion is selected.

Quick preparation checks cover script syntax, unique insertion, preserved
non-diagnostic script/commands and unchanged test assertions through the existing
interfaces; no VM or Nix evaluation is part of this drafting release. After
lead's exact-input/dependency/resource/monitor admission, the proposed longer
check is one fresh serial existing switch case, estimated 2–5 minutes warm.
Stop after one complete diagnostic result or prerequisite failure, with no
automatic retry or unassessed kernel/compiler build. Logging changes the initrd
and boot timing; a nonreproducing pass is diagnostic evidence, not a fix or
qualification of the uninstrumented case. H returns the collected boundary or
one concrete remaining fact. No product correction, build, acquisition, guest
operation, publication or lifecycle action follows from this brief.

### G recovered-source package metadata boundary

G's source-copy consumption receipt
`c5174df17c09b9f5208519d373e124aabf2327ca2993767b150571f52bc3dfac`
records actual copied/content-verified/rooted `83ig...-source`. All five Nix
phases returned zero; the wrapper's failed path-only root-line comparison remains
in the original failed monitor result. The retained root arrow row and owned
symlink supply the root evidence without repeating a query. Reuse that receipt
and root. Equality of fourteen owning files to `0e6e` is not whole-source or
fixture equality; actual forwarded revision/shortRev/dirty remain unobserved.

**Historical package-only attempt; constructor corrected below.** This proposed
direct package scope was independent of the forwarded OS fields, but the actual
attempt did not match the CI exporter. G owns the bounded metadata expression using the
recovered source as the whole-repository gem input and its original locked
package scope. Use the existing `nix/flake/packages.nix` construction:
`inputs.nixpkgs.legacyPackages.${system}`, extended by the composed `83ig`
OS overlays with the original locked netlinkrb/ruby-lxc inputs. This scope
requires no host output. Report exporter, underlying app/libosctl native producer, Ruby
and shared GDB derivation/output/available debug identities with neutral JSON
field names. Do not import or force a whole test host/squashfs to collect them.
Require the original exporter output to equal retained `rg6...` and the selected
Ruby to equal the retained `dhh4...` before using this as original package
binding. Metadata identifies advertised producers/debug outputs; it does not
identify a loaded native object or prove symbol contents/availability/access.

The existing exporter `override` of its `bundlerApp` argument is a sufficient
observation point when app passthru is absent; G's retained owning-source proof
confirms the existing app `basicEnv` and its `gems` passthru. Its wrapper calls the original
bundlerApp with the unchanged arguments, traces only the app and relevant
`basicEnv.gems.libosctl` scalar identities, and returns that same app. Preserve
string dependency context. In the same expression require original versus
observed exporter derivation and output equality; do not use a changed package
to obtain the metadata. No new passthru, package graph, source edit, native rebuild
or broad gem inventory is needed. A missing required field, identity difference
or evaluation failure ends this attempt with that concrete gap; do not try
alternate source fields or fixtures. Expected cost is seconds to about a minute,
subject to actual progress; lead admits the frozen expression and sole monitor.
No evaluation is launched by this design decision.

The original-fixture route remains separate: use recovered `83ig` through the
existing factory with its actual effective source-version inputs. The supplied
facts establish that forwarded fields affect OS revision/revisionDirty/versionSuffix,
but do not establish their original values. Do not fill missing values from Git
labels, select defaults as if observed, or evaluate variants to find a matching
host. G's next source-info disposition should name only the still-required
effective consumer values and their available retained evidence, or the exact
missing datum if none supplies them; no new query is authorized. An actual source
proof that a field does not affect a selected consumer can remove that consumer's
dependency, but package equality alone cannot waive `ci9p...`/`fj3x...` fixture
reconciliation. Hold full fixture/GDB-delta evaluation, availability planning
and guest execution at that boundary. H keeps its accepted static preparation;
A retains its independent exact-perf/debug consumption. Both reuse G's shared
source/debugger result without a second acquisition or identity query.

### Original OS tuple: bounded existing-artifact route

The recovered source provides two existing artifact members for the missing
effective `ci9p` tuple. The exact original system, retained in G's accepted
launch comparison, is:

`/nix/store/ci9p07m3fcf3bqkginc180vak499wwi7-vpsadminos-system-vpsadminos-26.11.git.0e6e749`

The smallest proposed collection is one data-only read of these two members on
the responsible original MAIN runner:

- `etc/vpsadminos/security-evidence.json`
- `sw/bin/vpsadminos-version`

`os/modules/system/activation/top-level.nix` links this system's `etc` and `sw`
to its exact generated configuration/package outputs. In recovered `83ig`,
`os/modules/misc/version.nix` writes the security JSON with schemaVersion 1,
`version`, normalized `revision` and the direct `cfg.revisionDirty` boolean.
`os/modules/tools/tools.nix` generates vpsadminos-version using the direct
`cfg.version` and `cfg.revision`; its script's literal `--json` payload contains
`vpsadminosVersion` and `vpsadminosRevision`. It is installed in system packages.
Read this script as bytes and parse the literal payload; never execute or source
it. Do not use the runner's current system, live `/etc` or another system output.

Both members are needed because security JSON's `sourceRevision` deliberately
expands a weak legacy Git fallback into the full commit, while the tool records
the actual configured revision. The recovered source has a `.git` directory,
so that distinction is applicable and must not be assumed away. For the effective
tuple use the tool's revision, the security JSON's dirty boolean, and the suffix
from the tool's full version under the owning version relation. The source's
read-only release is exactly `26.11`, and its normal module definition is
`version = release + versionSuffix`. The selected retained mount/base/CI inputs
contain no explicit version override; the optional `os/configs/tests.nix` is
absent. Require both artifacts' full versions to agree and start with that exact
release before taking the remaining suffix. If the owner identifies another
actual version override, these members do not by themselves prove versionSuffix;
return that precise remaining field instead of using the visible SYSTEM label.
The label has independent environment overrides and is not tuple authority.

G owns the frozen proposal and consumption. Follow only the two exact members'
symlink chains within the store, recording original system/member path, resolved
store target, file size/hash, raw bytes and read status. Expected payload is two
small text files and expected cost seconds; do not inventory the system closure
or fetch its NAR. A missing root/member/target returns its exact path before any
alternative acquisition or derivation recovery. No preliminary cache query,
directory scan, build, sourceInfo/environment collector or fixture evaluation is
needed. Lead must admit the actual read; none is launched by this brief.

On success this recovers effective module values, not the historical serialized
TEST_RUNNER_SOURCE_INFO or private-index operation. Keep any difference between
the tool's raw revision and the security JSON's normalized revision visible.
Preserve the owning `sourceRevision` priority behavior when later binding the
fixture; do not turn a short legacy fallback into an authoritative revision by
blindly forcing a stronger module value. G returns the observed tuple and this
branch disposition before a new fixture expression. A/H may reuse values only
where their retained source-version/provider and case overrides establish the
same consumer; no cross-case host equivalence is inferred. Original fixture
identity, diagnostic deltas and guest access remain separate gates.

G's separate package attempt `0060f5a1` failed its first exporter guard:
`26km...` instead of `rg6...`; it produced no accepted app/native/Ruby/GDB result.
This supersedes the earlier flake-package-scope choice above. G's retained source
diagnosis establishes that the actual test installs the module-selected `pkgs`
exported by `os/default.nix`, whereas the attempted legacyPackages extension is
the packaged-runner scope. The existing identity-preserving bundlerApp observation
remains an appropriate leaf interface, but its package construction must use the
actual factory/module configuration, overlays and platform. G retains that
bounded diagnosis and preparation; no particular option is blamed and no retry
or alternate package expression is released here. The tuple read is independent
of that mismatch and must not duplicate it.

### Configured-pkgs observation through the original mount factory

G consumed the sole two-member read in receipt
`16eb31f2e486c21be97159873ae5bd00f948d8ce87f3f51e4d430241919016ca`.
The original `ci9p` effective revision is full
`0e6e749b07f6541762d82bae1e77d48bc2beb458`, revisionDirty is `true`, and
versionSuffix is `.git.0e6e749`; both artifacts contain full version
`26.11.git.0e6e749`. Raw and normalized revisions agree. This settles those
effective values, not the historical serialized sourceInfo, private-index
calculation or original option priority. No further read of those bytes is needed.

**Sufficient configured-pkgs PREP brief; no remaining context blocker.** The
next scalar observer must use the **original mount factory**, not reproduce
its module list or the flake's packaged-runner package scope. The factory's
`vpsadminosSystem` instantiates `os/default.nix`; the observer module's `pkgs`
argument is its final module-selected package set, the same owning value that
`os/default.nix` exports as `.pkgs`. This retains the real configuration,
overlay and platform selection instead of choosing another constructor.

Use recovered `83ig` and its locked primary `3fdd`/lock `a127`. Import
`tests/suite/osctl-exportfs/mount.nix` with `system = "x86_64-linux"`, the original
empty test arguments, and the original CI testConfig from
`tests/test-configs/ci.nix`. The original evaluate-tests route selects the locked
primary outPath because `83ig/nixpkgs` is absent. Pass its testFramework metadata,
including matching nixpkgsPath/revision and locked netlinkrb/ruby-lxc sourceInputs,
directly to the factory. Set `configuration = null`: G's retained MAIN manifest
and actual job environment/output establish empty VPSADMINOS_CONFIG, which the
owning evaluator maps to null without another CLI override. The empty testArgs
follow the original bare-string registration and makeSingleTest defaults; this
is source/registration authority, not a claimed retained raw argument blob.
Keep the baseline's empty extra modules/extraArgs, with only the observer module
added in the observed instance. Preserve all factory-added machine/base,
source-version, nixpkgs-revision, CI readiness and test-shell modules and original
resource/configuration values; do not copy or prune that internal module list.

Bind the observed effective tuple through the existing testFramework
`sourceVersionModule` field, using the owning module's `mkDefault` priority 1000
for all three values. Keep automatic Git 1100 and option defaults 1500 unchanged;
do not use mkForce or invent a historical sourceInfo JSON. Here the observed raw
revision is already full and equals the normalized one, so this does not promote
a short fallback revision. It is an effective-input replay, not proof of the
original highestPrio. Pass the framework value directly into the mount factory;
changing a field on the exported framework does not rewrite its closed-over
helper methods. Observe the actual resolved tuple in the scalar receipt.

The existing factory exposes rendered config/json, not the raw OS evaluation.
Use one ignored observer module contributing only an identity `apply` to the
existing `boot.kernelParams` option. Its imported primary declaration has no
apply. Put all pkgs/config observation inside that lazy function; module keys
and option collection must not force pkgs. The function checks/records the
existing exporter/Ruby/GDB and app/libosctl scalars, then returns its original
parameter list unchanged, with string contexts preserved. Do not assign new
parameters, add packages or change the option type/default/contributors.

Request only `test.config.machines.machine.kernelParams`. In the owning factory
this projects the OS's kernelParams plus its unchanged quiet/panic and per-machine
arguments. Its topology validation also forces CPU topology scalars; the sibling
toplevel, squashfs, kernel and initrd fields remain lazy. This gives a normal
module-selected package observation without constructing a duplicate factory,
adding a product API or forcing a full host JSON/derivation. Compare the returned
parameter list with the same factory and tuple without the observer.

Retain exact `rg6...` exporter and `dhh4...` Ruby guards. The existing bundlerApp
override must call the original constructor with unchanged arguments, trace only
its normal app/basicEnv.gems.libosctl scalar fields, and return the same app.
Require original versus observed exporter derivation and output equality before
accepting any metadata. Use neutral derivation/output/debug field names. Record
the source/provider/configuration, resolved tuple, parameter equality and actual
selected package identities in this one result. A mismatch, recursive forcing,
missing field or failed guard ends the attempt; no variant or user-config search.
Expected cost is seconds to about a minute, subject to actual progress. G owns
ignored preparation and the frozen handoff; lead admits its sole evaluation.
No expression, evaluation, availability plan, build or guest is launched here.

A/H can reuse these tuple values only for their original boot host where retained
provider/source-version wiring and selected-case overrides establish the same
consumer. Keep alternate or pinned providers, NixOS container identities and
intentional switch-target overrides under their own contracts. No tuple transfer
establishes host/closure/initrd equality, package identity, loaded-native mapping
or guest access. Existing successful A perf/debug consumption and H static SSH
instrumentation remain valid in their scopes. Historical sourceInfo serialization
is not an additional collection requirement.

A's retained static consumer proof in A-artifacts.md now satisfies this reuse
condition for the original tracing **boot host**: recovered `83ig` routes the
same provider sourceVersionModule through make-test, and the selected
tracing/with-tank/base/CI/null-configuration path has no tuple override. Both
the generic case and the 6.18.49 registration wrapper have that same version
consumer; the wrapper's kernel selection is a separate input. A may represent
the observed tuple through the direct factory field at mkDefault 1000, retaining
Git 1100/default 1500. This does not equate the generic and wrapped kernel
configurations or apply to separate NixOS containers/pinned providers. The
original 6.18.49 kernel and remaining fixture/tool/context/completion identities
still require their own binding before runtime. No new evaluation is released.

Lead also accepted H's static tuple-consumer proof for the original switch
boot host, within the same provider/default-priority boundary. H's subsequent
switch targets are separate direct imports and do not inherit that module.
Neither this proof nor A's proof establishes cross-case host equivalence or
releases fixture evaluation or guests.

### Original installed exporter wrapper: one-member producer proof

Configured-factory operation `7908f15a` failed once at the exporter comparison,
returning `26kmnxlr3s5m5j85ph6rlsyzkbxrnhjh` rather than the expected `rg6...`.
The immutable failure and earlier `0060` failure remain preserved. Reaching
this guard establishes the preceding source/context/tuple guards only; it is
not a completed parameter-equality, app/native/Ruby/GDB result. Constructor
selection alone has not explained the discrepancy.

G's retained producer/log diagnosis identifies an unproved premise in the
comparison. The original process row shows Ruby interpreting
`/nix/store/rg6mk6l6fk90lidcys86j4b5ipyhzh0z-osctl-exportfs-26.11.0/bin/osctl-exportfs`.
The owning package returns an outer runCommand wrapper, generated by makeWrapper
around each `${app}/bin` executable. An interpreted entry-point pathname is
not sufficient to identify that outer output. Actual `26km...` to `rg6...`
binding is still unproved; neither expected roles nor expressions change yet.

**Sufficient one-member PREP brief.** Under lead's existing preparation grant,
G may freeze one data-only read on the responsible original MAIN runner of:

`/nix/store/ci9p07m3fcf3bqkginc180vak499wwi7-vpsadminos-system-vpsadminos-26.11.git.0e6e749/sw/bin/osctl-exportfs`

Use the same known original system/provider as the accepted tuple collection.
Follow only components of this exact member's symlink chain, requiring resolved
targets to remain in `/nix/store`. Record literal member, links/targets, resolved
outer store root and regular file, size/hash/raw bytes and read status. Require
a nonempty readable regular wrapper no larger than 1 MiB. Expected payload is
one small text file and expected elapsed time seconds. Do not execute or source
the wrapper, follow its exec target, read another system's/current profile member,
query derivations/cache/closures, scan directories or acquire any output.

Consume the returned bytes locally using the owning makeWrapper format. Identify
the literal absolute store executable in its exec command; ordinary wrapper
PATH/argument expansions remain data, not a reason to run the script. Preserve
the full exec form and prefix settings. Acceptance of the intended binding
requires that target to be the exact logged `rg6.../bin/osctl-exportfs` and the
resolved wrapper root to identify the original installed outer producer. Only
if that root is the exact observed `26km...` output does this establish the
candidate outer-to-original-inner edge. A missing/non-store/unreadable/oversize
member, ambiguous or dynamic exec target, different inner target or different
outer producer returns its exact fact/gap; no alternate collection or expression
follows automatically. Collection success and relationship proof are distinct.

This replaces the broader proposed deriver/derivation read; it adds no collector
or producer framework. G owns the frozen handoff and same-byte consumption, lead
admits the actual read through a fresh monitor. Definite lock-refused architect
message `bb421346` was never delivered and is superseded by this one-member brief;
its broader candidate is not pending work. No read is launched by this decision.

If the exact relationship is proved and accepted, the next scalar proposal can
compare each identity at its actual producer layer: module-selected outer output
against the installed wrapper root, app output against the literal original
exec target, and Ruby against unchanged `dhh4...`. Retain original/observed
exporter drv/output equality and full exact comparisons; no alternative/union
acceptance or weakened guard. That is a correction to the evidenced role of an
identity, not permission to accept a different target. Do not rewrite or rerun
the expression until this binding is consumed and the revised proposal admitted.
Existing source/root/tuple, A/H static scopes and symbol evidence remain valid;
availability, fixture/host identity, loaded-native mapping and guest gates remain.

### Accepted exporter layers and sufficient scalar PREP

Lead accepted G's same-byte consumption receipt
`51ad77fd7cd858f4deabf2cc1e10a208cbb3d4b4930b0ccd09f1f4f946693f8d`.
The original `ci9p` member resolves through two store links to the installed
outer `26km...` wrapper, 698 bytes with SHA256
`10215b1a3803a8b7995de95276fec622457cbb8fa542902eba6674b7b10639d4`.
Its single literal exec targets the logged `rg6.../bin/osctl-exportfs`, passing
quoted `$@`; the complete shebang/PATH prefix remains in that receipt. The
script was read as data, not executed or followed. This establishes the two
producer roles. Their inequality is not evidence of input drift. Both previous
evaluations remain failed and supply no uncompleted downstream result.

**Sufficient one-scalar PREP brief; lead has released G's preparation under the
current package.** Retain the original `83ig` mount factory, locked primary and
source inputs, CI configuration, null OS configuration, empty test arguments,
observed tuple at mkDefault 1000, and the same lazy identity apply projection.
Retain unchanged-versus-observer kernel parameter and string-context equality.
Do not vary any source/context, copy private modules or force host/squashfs.
Change only the role-specific comparison and corresponding metadata labels:

| Observed producer | Exact accepted output |
| --- | --- |
| Original module-selected outer `pkgs.osctl-exportfs` | `/nix/store/26kmnxlr3s5m5j85ph6rlsyzkbxrnhjh-osctl-exportfs-26.11.0` |
| App returned by the unchanged bundlerApp call | `/nix/store/rg6mk6l6fk90lidcys86j4b5ipyhzh0z-osctl-exportfs-26.11.0` |
| Selected Ruby | `/nix/store/dhh4p3ap7lwn406rs062sklh78xpf18h-ruby-3.4.13` |

The bundlerApp observer still receives the original arguments, returns the same
app, and exposes only existing app/basicEnv.gems.libosctl scalar fields. Check
the app's exact output against the literal exec root before accepting its trace.
Keep original-versus-observed outer derivation **and** output equality, the
resolved tuple/source/provider guards, Ruby guard and parameter/context checks.
Each guard compares one exact value at its evidenced layer; accept neither a
union nor an alternative output. Name outer and app separately in the receipt.

Retain neutral derivation/output/outputs/debugOutput fields for outer, app/native,
Ruby and GDB. A complete successful operation, all required guards and expected
scalar records are required for acceptance; partial stderr traces from a failed
operation are not a package-identity pass. Metadata does not establish available
outputs, matching symbols, loaded native mappings, GDB access or fixture/runtime
success. Do not query or realize these dependencies as part of this observation.

G may prepare the narrow ignored-expression change and static syntax/guard/field
checks now without another permission step. Preserve both failed expressions,
captures and receipts, and freeze a new source identity; reuse the existing
capture mechanism and unchanged successful preparation evidence. Lead inspects
the frozen handoff and admits the sole evaluation through a fresh monitor.
Expected cost remains seconds to about a minute. A missing field, wrong-role
identity, failed equality, recursion or other error stops this attempt with its
concrete finding; no variant/retry follows automatically. No evaluation, new
query, acquisition, build, guest or product change is released by this brief.

### Reconciled package identities: fixture and dependency PREP

Lead accepted G's `role-aware-83ig-1.consumption.json`, SHA256
`caa15b4059ea953dfb465ce66cfe6256e648e8fe1953d6e3e61dda1de3434825`.
The sole `ba30f02a` operation passed all source/provider/tuple, exact outer
`26km`/app `rg6`/Ruby `dhh4`, original-observed outer drv/output, and parameter
text/string-context guards. Native 1200 ms and capture 4159 ms are separate
measurements; the child and utility ended. The earlier `0060` and `7908`
evaluations remain failed. This decision reuses G's consumption and lead's
acceptance, without another parse, source recovery or identity query.

The accepted configured scope advertises these shared dependencies:

| Role | Derivation | Output |
| --- | --- | --- |
| libosctl native producer | `/nix/store/kzy69inhw3a63id21xf45a86yg4qmi9z-ruby3.4-libosctl-26.11.0.drv` | `/nix/store/ss4x5fbp9zaaz19p17305qpd60xd5n1a-ruby3.4-libosctl-26.11.0` |
| GDB | `/nix/store/m9jln4wkbcq1l1b4h5z3wnx6hpmnk2vv-gdb-17.2.drv` | `/nix/store/xy2jdcxiidn2sym1mbzwdr1n1jvhwg59-gdb-17.2` |

The selected Ruby remains exact `dhh4...-ruby-3.4.13`. Null advertised debug
fields do not establish symbol absence. These identities establish neither
local availability nor the actual loaded native.so, useful matching frames,
debugger execution or guest access. No further historical sourceInfo recovery
is required for the settled effective-tuple replay.

**Sufficient preparation boundaries for lead allocation.** G retains shared
dependency/producer ownership and the mount fixture; A and H retain their own
cases. Their ignored preparation files and owner records are disjoint. A/H
metadata preparation need not wait for mount-host equality, tool availability
or native symbols. This amendment releases no evaluation, query, acquisition,
build or guest operation; lead allocates the concrete packages and admits their
frozen operations. It introduces no additional permission step within an
allocated ignored-file preparation package.

**G: original mount fixture and diagnostic delta.** Prepare one metadata handoff
using the same recovered `83ig` factory, primary/locked source inputs, original
CI testConfig, null configuration, empty testArgs and effective tuple at
mkDefault 1000. Keep the successful exact package and observation-equality
guards. Use the existing `test.config.machines.machine` projections from
`tests/make-test.nix`, not a copied OS module list or another evaluator scope.
The new purpose necessarily forces the named host artifacts' metadata; it does
not realize their outputs or traverse a complete dependency graph.

Require the uninstrumented factory's toplevel and squashfs to equal original
`ci9p07m3fcf3bqkginc180vak499wwi7` and `fj3xjvnsbpn3xxw8cd2ygqv235ylplji`.
Bind its kernel `k66.../bzImage`, initrd `pxvv.../initrd`, QEMU `cfnh...`,
resources and launch configuration to G's already retained exact launch records.
Use the full paths from those records, never prefix-only comparisons. Record
the normal factory testScripts, kernelParams and their string dependencies;
do not force its separate JSON-file derivation merely to obtain these fields.
Retain all original machine/base/CI readiness and test-shell modules.

The diagnostic instance adds only the accepted configured `pkgs.gdb` through
the existing extra `modules` argument and `environment.systemPackages`, with
exact GDB drv/output guards. Preserve original testScripts, exporter/app/native/
Ruby identities, kernel, initrd, QEMU, resources, networks, disks, shell settings,
parameters and their contexts. Record the changed system/squashfs outputs and
the exact ignored module. This establishes the requested configuration delta;
GDB's transitive runtime dependencies are accounted for by the later normal
dependency plan, not asserted absent. Unexpected differences stop with the
specific field and owning input, without changing a guard or trying variants.
The settled timeout/capture/preflight extension is a separate runner input,
not an OS-source or test-assertion change.

**G: shared dependency handoff.** The accepted identities are already sufficient
to prepare one ordinary exact-output substitution dry-plan for GDB `xy2j`,
libosctl `ss4x` and Ruby `dhh4` out. Reuse any existing applicable local/root
receipts; omit Ruby devdoc and invented debug outputs. This plan can be prepared
independently of full fixture reconciliation. It asks only which named outputs
and required references are missing, substitutable, and their reported transfer
cost. Keep normal approved stores/trust/signature rules, no local/remote builders,
fallback or trust override. A missing output, build requirement or unassessed
closure stops at the returned gap; a dry-plan does not acquire or run anything.
G supplies this one result to A, avoiding a second GDB availability query.

After separately admitted acquisition, G owns bounded inspection of the exact
Ruby/native files needed for this capture and their actual ELF/build identities,
symbol tables and unwind information. Follow the owning gem/library layout in
those exact outputs; no broad symbol search, source rebuild or manufactured
debug output. Null metadata is not a reason to require separate DWARF before
seeing the actual files. PC/native frames with available symbols remain useful;
report any specific missing symbols needed to distinguish the blocked boundary.
The eventual process maps must bind the loaded object to this producer before
using its symbols. Existing read-only Ruby helper support is optional, not a
new decoder project. G's settled attach/detach preflight and all-thread capture
remain later guest prerequisites, not consequences of this metadata pass.

**A: independent tracing fixture preparation.** A can now prepare its own one
baseline/diagnostic metadata handoff from original `83ig` and its actual selected
tracing factory/configuration. Replay the accepted tuple only on the original
vpsAdminOS boot host, preserving mkDefault 1000/Git 1100/default 1500. Use the
retained original selection route and require its actual 6.18.49 `m6cb` kernel,
`0csjc` initrd, `8iy7` system, `wz0d` squashfs and recorded resources/launch fields
by full identity. Shared version-consumer wiring does not justify substituting
the generic case for a kernel wrapper or adding an override to make paths match.

Use G's exact shared GDB identity as the diagnostic tool input; if selected via
the case's configured pkgs, check that reference against the shared drv/output
in the same fixture observation. Do not query alternate GDB/debug packages.
Retain A's acquired exact perf/debug/build-ID proof and original container
configuration, perf wrapper/PATH, PMU hiding and privilege/paranoia contracts.
Keep the factory's normal setup and the previously settled ignored one-workload
script as separately identified inputs. Record the host tool delta and unchanged
kernel/container/workload identities. Reduced diagnostic execution is not a
suite pass. Mount-host equality and G's access probe do not transfer to A's
container; actual shared-store GDB visibility, attach/exec access and faithful
first-signal/completion handling remain A's runtime prerequisites.

**H: independent switch fixture preparation.** H can prepare one original versus
instrumented metadata handoff using the accepted original boot-host tuple scope
and its already checked apply-only SSH module/collector. Require the baseline's
system, exact `hi67.../initrd`, kernel, squashfs, QEMU and resource/launch fields
to match H's retained original records. Compare original and diagnostic script
text plus dependency contexts, retaining all ten assertions and normal/recovery
SSH. Preserve the separately imported switch-target producers as they are;
neither replay the boot-host tuple into them nor assume their identities equal
the boot host. Report a concrete target mismatch if one appears.

Name the diagnostic stage1/initrd/system/squashfs metadata and the narrow merged
postMountCommands transformation; preserve all other commands, kernel and
resources. H's later actual generated-script consumption remains necessary;
the actual-hi67 static exemplar is not generated-candidate proof. The passive
stage2 collector is a separate ignored runner input. This preparation and its
eventual runtime have no GDB/native-symbol dependency and add no guest tools.

All three owners keep preparation in their existing ignored directories and
records. Quick checks are parser/interface checks, exact comparisons, unchanged
script/context checks and frozen input/argv identities using the existing
capture mechanism. Proposed metadata operations remain offline, non-IFD,
no-build and no-substitute; no availability query is hidden inside them.
Expected cost is seconds to about one minute per case, not a deadline or measured
claim. Shared availability cost is unknown until its one ordinary dry-plan,
normally seconds to about a minute. Return first missing input, unexpected
forcing/IFD, failed identity, recursion or other error with retained channels;
no variant search, automatic retry or cold kernel/compiler chain.

The next observable results are each case's baseline identity and explicit
diagnostic delta, plus G's shared dependency plan. They do not select a product
fix or release the longer one-case checks. Existing runtime limits, stopping
conditions and owner-specific access/signal/process accounting remain in force.
No project source, index/history, publication, deployment or lifecycle changes
belong to these preparations; retain all existing failures, artifacts and roots.

H's released metadata PREP has a sufficient launch-evidence boundary. Guard the
full retained `0yxb` system, `hi67` initrd, `k66` kernel, `c7d16` squashfs,
`cfnh` QEMU, 8192 MiB/four-CPU topology/direct boot fields and all seven original
switch-target paths from H's existing records. "Full" means complete identities
for those recorded fields, not recovery of omitted `OTHER_ARGUMENTS`. The
historical raw kernelParams/extra argv remain unavailable. Preserve the owning
source's disks/network/shell settings and baseline-versus-diagnostic launch
text/string-context equality, labeling these as source-derived reconstruction
and relative equality rather than observed historical argv. This limit does
not block metadata PREP or require a new collection; exact raw-command replay
must not be claimed later.

H's proposed two-record lazy observer is sufficient within this package. The
factory exposes launch projections but not raw stage1/postMount options. Reuse
the settled identity apply on `boot.kernelParams`: inside its function observe
only the resolved tuple, `system.build.bootStage1` and `initialRamdisk` drv/output
scalars, and merged postMountCommands text/context. Return the original parameter
list with unchanged contexts; do not read its final value from inside apply.
Keep the accepted SSH transformation module unchanged. The existing stage1
constructor consumes postMountCommands through replaceVarsWith and makeInitrd;
no new product projection, copied module or tool is needed. Keep toplevel and
squashfs forcing outside apply, through the normal factory projections.

Require exactly one complete prefixed original trace and one diagnostic trace,
with final operation success and all guards, before consuming either as a pass.
Compare diagnostic merged commands to exactly the single-block replacement of
the original, preserving every other byte and dependency context. Record the
actual advertised stage1/initrd identities; this is metadata, not generated-byte
verification. Recursion, missing/duplicate records or unexpected contexts stop
the attempt with the original channels. No evaluation, build or guest operation
is released by this interface clarification; lead retains frozen-source admission.

A's allocated metadata PREP preserves both factories' original testScripts,
checking text and dependency-context equality. The planned reduced workload is
a separate non-executable input record based on the retained exact cycles:u argv
and setup/paranoia/signal/completion contract. No reduced executable script file
is currently retained; do not imply otherwise or insert unfinished capture into
a generated JSON. Runnable diagnostic assembly follows the later context/access/
completion preparation, before guest admission.

A's explicit diagnostic closure inputs are shared exact GDB and already-acquired
`phi9...-perf-linux-7.3.7-debug`, with unchanged GDB/perf/debug identity guards.
Use the existing normal closure dependency option after A confirms its owning
declaration/consumer; no new option, copied debug package or perf/wrapper change.
Name both additions rather than claiming GDB alone. The original factory's
generic direct-selection route remains unchanged, with the full original
kernel/fixture guards and no catalog kernel override. Missing G libosctl output
availability is unrelated to this preparation. No executable capture, evaluation,
query, acquisition, build or guest is released by this clarification.

The sole shared dry-plan `fbbe9079` returned exit zero but did not establish all
requested dependencies. Lead's supplied result lists five GDB-related fetches
and reports `ss4x...-ruby3.4-libosctl-26.11.0` under "don't know how to build
these paths". Preserve that unresolved path despite the process status. The
reported 0.0 KiB download/70.5 MiB unpacked is the command's estimate, not a
zero-transfer guarantee or acquired-content proof. G owns the same-plan scope
and consumption; no second parse/query is required.

This missing output does not invalidate configured producer identity or the
original/diagnostic fixture PREP. GDB provisioning can be considered for its
separately supported subset after G's scope reconciliation and lead admission;
it must not include the unresolved native output or claim complete shared
availability. A's perf/debug inputs and H's tool-free SSH diagnostic remain
independent. G retains the exact native producer and will distinguish its
runtime-reference versus intermediate-build role from already-held constructor
facts before selecting the smallest native evidence route. No changed identity,
cache fallback, deriver recovery, runner query, build or acquisition is selected
by the dry-plan exit status.

G's same-plan consumption `shared-dependencies-1.consumption.json`, SHA256
`091ddab7ff9947a3b6321311426c13b5de0193e231a02de823fc4960cb89352a`,
confirms exactly five would-fetch paths (GDB, boost, libipt, mpfr and
source-highlight), with only exact `ss4x` unresolved. Ruby `dhh4` is in neither
list: no missing action was reported, but this is not independent Ruby content,
ELF, root or availability evidence. No current runner copy or substitute for
`ss4x` is established, so no native copy/build command can yet be frozen.

The supported independent tool boundary is an ordinary acquisition proposal
targeting exact GDB `xy2j` only, reusing this five-path plan and normal trust/
signature rules with no builders/fallback. G owns preparation and same-output
consumption; A reuses the result and H has no dependency on it. No repeated
combined plan or GDB identity query is necessary absent changed inputs. Plan
cost remains the recorded rounded estimate; actual transfer size/time is unknown.
Stop on an unavailable path, build requirement, trust error or unexplained plan
change. Lead retains acquisition admission. This does not resolve `ss4x` or
release a guest.

### Shared GDB acquisition PREP and actual native evidence

Lead accepted G's `091ddab7` dry-plan consumption and subsequent constructor
clarification. The selected exporter omits copyGemFiles; bundled-common defaults
it to false, includes gems in the buildEnv `/lib` symlink tree, and uses that
basicEnv as GEM_HOME. The copy branch is not selected. This supports `ss4x` as
a runtime environment reference, not a proved disposable intermediate. It does
not identify realized links/ELF bytes, the loaded object or current availability.
Separate local acquisition of `ss4x` is not established necessary before useful
guest frames. Interpret the receipt's required-object/prerequisite wording
within this narrower scope; do not turn it into a new independent recovery gate.

**Native evidence boundary settled.** Continue original mount fixture metadata
under its existing grant. Once that fixture's identity and ordinary dependency
provisioning are admitted, use the already-planned passive failure capture on
the actual Ruby parent/child: PID/start ticks, proc maps and matching file paths,
followed by read-only GDB object/section identities and available native frames.
Bind the actually mapped libosctl object to the existing runtime gem layout and
exact producer where the evidence supports it. Record actual ELF/build identity
using available matching files/tools, without guessing a native.so pathname or
adding another guest-tool package. Inaccessible/deleted files, missing symbols
or an unexplained mapping remain explicit capture limits. No inferior call,
autoload/debuginfod, symbol rebuild or namespace reentry is added.

This uses the one planned case/capture and its existing bounds, not a preliminary
guest or separate native inventory. Native frames/PCs may still identify the
blocked boundary without complete DWARF; return the precise residual symbol need
if they do not. Useful frames do not establish an unobserved producer mapping.
An unavailable runtime dependency in the ordinary fixture provisioning still
blocks guest launch and returns its exact path; it does not authorize an alternate
provider, runner probe, cache fallback or cold build. No standalone native
provider recovery is selected now. A's perf symbols and H's SSH work remain
independent, as does the shared GDB acquisition preparation below.

**Sufficient G-owned acquisition PREP; lead retains release/admission.** Reuse
the existing normal Nix acquisition/capture/rooting mechanism and the accepted
plan, without another query/dry-plan. Target only exact
`/nix/store/xy2jdcxiidn2sym1mbzwdr1n1jvhwg59-gdb-17.2` as an output, not its
derivation. The five advertised missing outputs are:

| Output | Full store basename |
| --- | --- |
| GDB | `xy2jdcxiidn2sym1mbzwdr1n1jvhwg59-gdb-17.2` |
| Boost | `bd7xv1v53nh6zcx63zx1213691rfarjy-boost-1.91.0` |
| libipt | `avpfivhfvirqzn3v5aj339220yghqnjd-libipt-2.2` |
| MPFR | `n6h9k471zk6vg5vspm9m1lvn7vpxkx63-mpfr-4.2.2` |
| source-highlight | `4233cfal9r0gx1i9b5xdbw7bv0lz7vxs-source-highlight-3.1.9` |

Use the same immutable Nix executable, normal approved substituters and trust/
signature requirements as the plan, with max-jobs zero, empty builders and no
fallback. Exclude native `ss4x`, Ruby/devdoc/debug targets, derivation recovery
and unrelated host closures. The target's ordinary runtime references are
handled by Nix; the list is the advertised missing subset, not the whole closure.
Do not infer that Ruby contents were checked or that GDB is operational.

Prepare one fresh G-owned indirect output root in the existing
`.gems/g-runtime/output-roots/` directory, with no overwrite/repointing of any
existing root. Record its absolute path in the frozen handoff. After acquisition,
confirm the exact returned GDB output and ordinary local identity metadata for
the acquired planned objects, preserving normal Nix content/signature-validation
scope without claiming an independent all-NAR rehash. Confirm the owned root's
symlink and registered `<absolute root> -> <exact output>` row; the accepted
format is not a path-only line. A root-confirmation error after successful copy
is partial success, not grounds to repeat the transfer or repair/delete roots.

Preserve separate child/phase/capture/native statuses, raw channels and actual
effects through the existing mechanism. Reconcile what was newly transferred
versus already present; fewer transfers do not require a new plan. An unavailable
path, attempted build, trust failure, unexpected additional dependency or failed
rooting step stops with its exact status/effects for G consumption and lead
disposition. No retry, provider change or background cleanup follows.

Resource scope is one ordinary local Nix substitution, no VM or compiler. The
plan reports 70.5 MiB additional unpacked data and rounded 0.0 KiB download;
allow normal transfer/decompression temporary space and do not promise zero
wire bytes. Expected warm elapsed time is seconds to a few minutes, excluding
unknown service delays; report an overrun with the original handle rather than
starting another command. The frozen handoff names the exact target/root,
executable/options, expected five-path subset and phase/result checks. Lead
admits the actual operation with its monitor. G consumes it once and shares the
result with A; later debugger/access checks retain their own case scope.

A reports its allocated tracing metadata PREP frozen and unlaunched in
`tracing-fixture-proposal.json`, SHA256
`89cda22c776be62f399200f6317ed65fcdbfaee50b153b4066eb5500cdeca4fa`.
Its confirmed existing `system.extraDependencies` package-list option and
toplevel consumer carry both exact GDB and `phi9` debug as closure-only inputs.
This is sufficient for A's diagnostic metadata and preserves the original
PATH/profile/container settings; A need not add GDB to systemPackages. G's
separate mount configuration route is unchanged. Actual container visibility
and debugger access remain later runtime checks.

Both A factories retain the original script text and contexts. The planned
workload/setup/signal/completion records remain non-executable. Normal Nix guards
and operation exit zero are necessary but not sufficient for accepting the
fixture metadata: A's same-result consumption must also compare the complete
original/diagnostic container systems, workload/perf identities, user maps and
contexts, preserving baseline extraDependencies with only the two named added
inputs. Missing records or a difference outside that explicit delta stops
acceptance before any build or guest. This is the existing invariant check,
not a second evaluation or new design gate. No target execution or availability
proof follows from the reported parser/interface preparation checks.

### G fixture provisioning and H generated-byte PREP

Lead accepted G mount receipt
`0bfa329f5c39df258d02aecc929eb7058d72cd02453573becf27ff5b0a13ff8c`
and H fixture receipt
`b03b9f9abd2d0a5e19aa5127afff5d454e3e24ab57859a3a1a6f15b130109630`.
Their complete original baselines, relevant targets, scripts/contexts and
diagnostic deltas pass in metadata scope. Reuse those owner consumptions without
another evaluation, parsing pass or source investigation. Historical omitted
raw argv, availability/content and runtime limits remain explicit.

**G: sufficient ordinary fixture-plan PREP for lead allocation.** Freeze one
normal Nix dry-plan using the already emitted diagnostic producer/output pairs:

| Artifact | Exact producer | Exact output |
| --- | --- | --- |
| Diagnostic system | `/nix/store/vs5d4sp2zxlyypzn3rsbcljxxgqnmgsm-vpsadminos-system-vpsadminos-26.11.git.0e6e749.drv` | `/nix/store/cwa32lxrc1cs0a70qw26dhj2yvn6jd64-vpsadminos-system-vpsadminos-26.11.git.0e6e749` |
| Diagnostic squashfs | `/nix/store/4vyj5k91j3l07akfl47fwzdairw816dy-squashfs.img.drv` | `/nix/store/r801m09gr1132nvwa9rv5d6hnpw6wjs9-squashfs.img` |

Include unchanged runtime roots `k66` kernel, `pxvv` initrd, `cfnh` QEMU and
`/nix/store/2xanwh5xdsjvhzq951s6ahwcf8zkhidm-virtiofsd-1.14.0` by their full
recorded identities. Reuse existing applicable output/root evidence; do not
add the uninstrumented `ci9p`/`fj3x` as acquisition targets. Native `ss4x` is
considered only as a dependency of this ordinary fixture, not a new independent
provider-recovery target. Shared GDB evidence is reused, not reacquired.

Use the named diagnostic derivations in the same dry-run so Nix can assess their
declared inputs and generated outputs. An output-only request that merely says
"don't know how to build" is not a sufficient plan for these new generated
artifacts. This is use of the already emitted producers, not a fresh derivation
lookup, alternate evaluation or native deriver recovery. Missing local producer
metadata returns that exact gap; it does not authorize reconstruction. Keep the
normal approved stores/trust/signatures, `--dry-run`, max-jobs zero, empty builders
and no fallback. No output realization, root replacement or build is part of
this operation. Retain the existing producer evidence, inputs and roots.

Consume the single plan's actual statuses and complete target/dependency output.
Report which required roots are already available, would substitute, would build
or remain unresolved, only to the extent the command establishes each status.
A zero exit does not override an unresolved target. Record reported download/
unpacked estimates as estimates and preserve all warnings. Do not separately
probe caches, enumerate an unrelated closure or rerun the plan for confidence.

Before any later build admission, G must classify the proposed builds. Normal
assembly can include declared text/template generation, wrapper/symlink and
environment composition, system closure assembly and squashfs packing of already
available/substitutable package leaves. A name alone does not establish that
classification: use the owning emitted producer/interface facts, and inspect
only an ambiguous named local builder/input if needed to classify its action.
New Linux/native/Ruby/compiler/toolchain compilation or an unavailable runtime
leaf is a separate unresolved dependency, not ordinary assembly. No build of
that chain, provider/source change or guard relaxation is released. Return the
first material blocker and preserve the whole plan; do not launch a cold chain.
If the plan contains only assessed normal assembly and substitutions, return
that bounded cost/dependency set for lead's distinct provisioning admission.

**H: sufficient independent stage1/initrd-plan PREP for lead allocation.** Use
the exact candidate producer/output pairs in H's accepted receipt, including
the full recorded `m4j3k0...` stage1 and `mwa34x...` initrd derivation paths:

| Required generated output | Exact output |
| --- | --- |
| Stage1 script | `/nix/store/rnqjv5rwi348l1p5qy8xqpz8xfzv12x3-stage-1-init.sh` |
| Initrd | `/nix/store/cvq02270592lz940hsp93n660g3pw79n-initrd` |

Freeze one ordinary producer-aware dry-plan for both outputs, sharing their
normal dependency graph in that one invocation. Apply the same trust/no-build/
no-fallback and complete-result classification rules as G. Candidate stage1
substitution/template generation and initrd assembly/compression are the intended
ordinary work; missing original kernel/native/compiler inputs remain blockers
for separate disposition. Do not add diagnostic system/squashfs, seven switch
targets, GDB, native-symbol recovery or a guest to this first boundary.

After the plan is consumed and lead separately admits exact realization, H may
prepare ordinary realization/rooting of only these two generated outputs using
the established mechanism. New roots must be fresh H-owned paths; preserve
partial success and existing roots without automatic retry or cleanup. Actual
byte consumption then reads the realized stage1 as data and only the relevant
initrd init-link/packed-script/config members. Require the candidate init link
and packed script to bind to the named stage1, and verify the actual generated
script contains exactly the accepted cleanup-block instrumentation with all
other template commands/order unchanged. Reconcile it with the original `miww`
script and accepted merged-option transformation; preserve same marker branch,
one pkill, immediate status capture and normal/recovery SSH behavior. Never
execute/source the generated script during inspection. Metadata equality and
the static `hi67` exemplar alone do not satisfy this byte check.

H returns actual generated identities/hashes and that bounded byte comparison,
or the first concrete mismatch. Provisioning the whole diagnostic system/
squashfs and running the one all-ten-assertion switch case remain later scoped
admissions. H's stage1/initrd work has no GDB, native-symbol or mount-fixture
dependency. A's current omitted-bootMode interface correction stays with A;
neither this package nor G's result supplies cross-case fixture proof.

Both preparation packages use their owners' existing ignored directories,
capture mechanisms and immutable inputs. Quick checks cover exact producer/
output argument binding, dry-run/no-build options and frozen channels; do not
execute the target operation as a preparation test. Resource scope is one Nix
planning process per admitted operation, no VM/compile workers. Planning is
normally seconds to a few minutes; network/cache delays and reported transfer/
build costs are unknown until the plan. Report an overrun with the original
handle, never an automatic replacement command. Freeze capacity/temporary-space
requirements for any later acquisition or assembly from the returned plan,
not from the diagnostic guest's RAM size. Lead retains operation ordering,
monitoring and actual provisioning admission; this brief launches nothing.

G separately supplied `gdb-acquire-1.consumption.json`, SHA256
`96fb1622e54e8f658a11e062502ba4411956a02035c67b3d95547d8bea7f91ba`:
five planned outputs copied and the exact `xy2j` owned root confirmed. Reuse
that owner result for the shared host-tool dependency subject to lead acceptance;
preserve recorded incidental root-query effects. It contains no GDB execution,
unwind, native-map or guest/container-access proof, and does not change the
fixture provisioning boundaries above.

H's released stage1/initrd-plan preparation stopped before Nix execution at the
explicit producer-presence prerequisite. Its paired literal lstat checks returned
ENOENT for both exact `m4j3k0...-stage-1-init.sh.drv` and
`mwa34x...-initrd.drv`; gap receipt SHA256
`6d2d85b376708bb5dfde99ff5ee79d306024f8dc560d668ee6ce25fa1bf910f6`.
Advertised derivation identities do not establish persisted local producer
records. The accepted metadata result and diagnostic transformation remain valid;
no GC, root loss or source-change cause follows. Do not issue the producer-aware
plan with missing records or switch to an output-only availability claim.
Recovery is outside that PREP grant. The remaining bounded design datum is the
accepted evaluator's persistence mode from H's already-held frozen argv; no
new Nix/help/query, output inventory or evaluation is required to answer it.
G's own producer prerequisites remain distinct; H's absence establishes nothing
about G's local records. All independent work and existing roots remain intact.

### Missing producer records: explicit store-write instantiation PREP

The evaluator flag chosen in this section is historical and unsupported on the
selected modern CLI. The supported-interface correction below supersedes that
choice; the prior failed attempt and all producer/output guards remain evidence.

G's separately authorized paired preflight now also reports ENOENT for its exact
`vs5d4...` and `4vyj...` diagnostic producers, receipt SHA256
`2b0340aeb3a4931385eef92621548ae23ad4abc188d911de0b3457caba3f51f8`.
H and G supplied their already-held actual evaluator modes: immutable Nix 2.34.9
`nix eval --offline --impure --json --file <their frozen fixture expression>`,
without `--read-write-mode`, with non-IFD/no-substitution/no-build/no-lock-write
controls. Neither operation requested producer persistence. These command and
absence facts do not prove a historical GC/persistence cause. The successful
metadata receipts remain successful; no held dry-plan has run.

**Sufficient common design, separately owned preparations.** The conventional
missing step is explicit store-write instantiation from each owner's already
accepted frozen expression. Prepare that same evaluator command and unchanged
source/module/context/tuple/expected-output guards with `--read-write-mode`.
Retain offline operation, no lock updates/writes, non-IFD, substitute false,
max-jobs zero, empty builders and fallback false. This newly requested effect
is registration of the forced derivation/input metadata in the local store;
it is not a build, output acquisition, native-provider recovery or another run
for confidence in the existing result. Do not select a narrower new factory,
reconstruct `.drv` text, change a source path or use a package variant.

G owns its unchanged accepted mount expression and expected `vs5d4`/`4vyj`
records; H owns its unchanged accepted switch expression and `m4j3k0`/`mwa34x`
records. Keep separate frozen handoffs and original successful captures. The
same expression can register transitive metadata it forces; report this scope
without inventing a count or claiming only two files are written. No runtime
output is to be realized. Complete operation success and unchanged guarded
identities are required; traces from a failed instantiation are not recovery.

Immediately after that stage, check the exact two producer files and use the
normal local, no-substitution derivation-output reader to confirm their declared
outputs equal the accepted pairs. Preserve actual stage/child statuses and
partial metadata writes. A wrong/missing record, failed identity, unexpected
IFD/substitution/build or other error stops without a retry or deletion. Mere
filename presence is not a substituted-content or runtime-availability claim.

The already-prepared producer-aware dry-plan can follow this successful check
as the next explicit phase of one frozen operation if lead admits both phases.
This avoids another permission round solely between materialization and the
already-specified plan; the plan's prior guards and dependency classification
remain unchanged. Do not launch the old plan independently while records are
missing. Producer registration does not itself establish a permanent GC root.
Retain existing roots/evidence and record the actual local producer status;
do not realize `.drv` outputs merely to root metadata. If records disappear
before a subsequent phase, stop at that exact prerequisite rather than silently
reinstantiating. No GC/root-loss explanation is inferred.

Quick PREP checks compare the sole intended evaluator-mode change, frozen argv/
file bindings, exact producer/output checks and phase stop behavior through the
existing file-based capture/Bash launcher. Do not introduce a wrapper or execute
the instantiation as a preparation check. Prior elapsed times give the relevant
order of cost: G's fixture capture was about 21 seconds; H's was about 98 seconds,
with different native clocks retained separately. Allow seconds to a few minutes
for instantiation plus the normal plan, not a fixed deadline. Store-write metadata
cost is not a compiler/VM allocation; keep the existing capacity checks and report
actual effects. Lead must extend PREP and admit the explicit store-write operation;
neither the old metadata success nor the dry-plan grant supplied that authority.

A's concrete declaration correction fits the settled observer interface:
`options.boot.kernelParams = lib.mkOption { apply = ...; };`, with the original
identity/guard function and the `lib` module argument. The marker supplied by
mkOption declares an addition to the existing option; a bare nested `apply`
attribute is not this interface. Do not redeclare type/default/contributors or
change source/kernel/tuple/selection. A owns the reconciled failed actual result,
minimal correction and refrozen file-based handoff; lead owns the inaccurate
monitor-record disposition. No relaunch or duplicate parsing follows here.

### Installed Nix interface correction for producer persistence

The architect's `nix eval --read-write-mode` choice was wrong. G's sole
`515a7381` attempt failed at argument parsing, with literal unrecognised-flag
stderr; owner receipt SHA256
`5a2f70e1292944ccea24f0d895da5d80113b44230843dbd5e100604793cdc374`
preserves the actual child/capture/native statuses. No producer/declaration/plan
phase was attempted. Retain the conservative partial-metadata-effects flag;
do not infer zero writes or current producer state. H's same-flag handoff remains
unlaunched and must not run as frozen.

Only the selected installed Nix 2.34.9 CLI/help was inspected for this correction,
under lead's bounded grant. Both plain help commands returned zero. The exact
`nix-instantiate --help` describes `--eval --read-write-mode` as performing
read/write evaluation and instantiating each evaluated derivation, but a
help-only compatibility check rejects that legacy command's `--offline` flag.
It is not a drop-in replacement for the admitted modern command/restrictions.
No legacy target evaluation was run.

The exact modern `nix eval --help` instead documents:

- `--read-only`: "Do not instantiate each evaluated derivation."
- `--repair`: "During evaluation, rewrite missing or corrupted files in the
  Nix store. During building, rebuild missing or corrupted store paths."
- `--offline`, both no-lock-write/update flags, JSON/file evaluation and the
  existing configuration-option controls remain supported on this CLI.

The absence of a legacy `--read-write-mode` flag from the original modern argv
was not evidence that modern eval suppressed persistence. Withdraw that
interpretation; the historical absence cause remains unknown. The documented
evaluation-repair interface is the supported way selected here to rewrite the
missing forced store records without changing the expression or weakening the
modern CLI restrictions. This is not a corruption diagnosis or a store-wide
repair/provider-recovery operation.

**Sufficient amended G/H PREP.** Keep the same immutable executable and modern
`eval` command. Replace the rejected flag with its documented `--repair`
evaluation mode; retain the exact accepted frozen fixture expression, source/
module inputs, environment handling and all identity/output/trace guards. The
relevant command shape is:

```text
/nix/store/si1hl3j5nr6kp2b9ng8w8ilaz9g7a6xp-nix-2.34.9/bin/nix eval
  --repair --offline --impure --json
  --no-update-lock-file --no-write-lock-file
  --option allow-import-from-derivation false
  --option substitute false --max-jobs 0
  --option builders "" --option fallback false
  --file <the same accepted owner fixture expression>
```

The placeholder denotes the existing absolute frozen file, not a new wrapper or
expression. Do not add `--read-only`, switch evaluation stores, reconstruct a
derivation, drop a control or vary a source to make the result match. The exact
installed command with all displayed controls and `--help`, but no target file
or expression, was checked and returned zero. That is an option-interface check,
not evidence that producers now exist. No target, toy expression, Nix store
query/write, acquisition or help acquisition was executed during the inspection.

The allowed effect is evaluation-time rewriting/registration of the derivation
and referenced input metadata forced by the unchanged expression. As before,
this can include transitive entries and is not limited to two files. No output
build or provider acquisition is admitted: non-IFD, no substitution, zero local
jobs, empty builders and no fallback remain hard constraints. Preserve normal
trust settings. Unexpected acquisition/build, changed guarded identity or any
error stops with actual effects and no fallback. Nothing in the option check
proves historical cause, output availability, permanent rooting or zero writes
from an earlier failed operation.

After complete success and exact semantic equality with the accepted output/
trace records, retain the already-settled two local producer checks, ordinary
no-substitution per-producer output-declaration reads and disappearance guard.
Only then may the unchanged ordinary dry-plan phase run under an admission that
includes it. Missing records still stop; do not improvise another mode or replay
the operation. The existing per-phase file-based capture/Bash launcher and owner
consumption remain; stderr diagnostics need not be byte-identical across modes,
but complete expected structured records and their exact identities must match.

G and H freeze new handoffs, preserving the rejected one and H's unlaunched old
one. The necessary static interface check is comparison of the frozen argv with
this checked option set and exact installed help semantics, together with the
unchanged source/guard/phase bindings. No further help repetition, target trial,
new harness or inventory is needed. Lead retains fresh operation admission.
Expected evaluation cost remains the previously recorded G/H order of tens of
seconds/about two minutes plus the plan, with actual store effects/times retained
separately. This correction releases no target operation, build or guest.

A's separate resolved-container correction is also consistent: observe the full
post-apply `ct.autostart` value and require exact original/diagnostic equality,
including null or the normalized priority/delay attrset. Do not dereference a
removed enable field, reconstruct a boolean or supply defaults. A retains its
adjacent-field audit, minimal refreeze and failed-result ownership; its working
mkOption/bootMode/main guards and file-based transport remain unchanged.

A's newly allocated fixture-plan PREP uses the same corrected installed-interface
brief. Its own paired literal check found both accepted diagnostic producers
absent; this establishes A's prerequisite, not a cause inferred from G/H.
Retain the same accepted A expression/guards and the semantic result from receipt
`9c2796e9e29f9e9e74b53c6a80eb685edc8d4f8aa12192b4fa7c60e018580a09`:
complete stdout, two uniquely labeled fixture records and one diagnostic-only
tool-delta record. No extra per-container context proof is inferred from that
receipt; preserve its actual value/script/stable-machine context scope.

For A, the exact producer/output pairs are
`dx2gqm30y9wwhc799330q6ya6njs7irj...drv` to
`glh4yp8ia265iz23ic00biwrdn2ckbdm...system` and
`6qfnx9nf6vncxmd6lgmqzdkpbnn8n25z-squashfs.img.drv` to
`6mnkk206n3b5ijny5mv353jhknhyb5gg-squashfs.img`; use the full recorded paths
from A's receipt, never prefix comparisons. The authorized conditional PREP
may use the documented modern eval `--repair` interface above, unchanged
controls, full semantic equality, two local producer checks, per-pair local
no-substitution output reads and disappearance guard before its one ordinary
producer-aware dry-plan. Keep A's own unchanged `m6cb` 6.18.49 kernel, `0csjc`
initrd, `cfnh` QEMU and recorded virtiofsd roots. Do not substitute G's kernel,
acquire baseline `8iy7`/`wz0d`, or repeat shared GDB/perf-debug queries.

Normal assembly versus missing runtime leaf/cold compiler-chain classification,
partial-effect retention, exact phase stops and lead operation admission remain
as already specified. A retains source/fixture/context/access/first-signal/
completion ownership. This applicability clarification adds no design gate,
expression variant, producer reconstruction or target-operation release.

### H assessed assembly: two-output realization and generated bytes

H supplied same-result receipt
`9b83568363ea3703c28814c36863ae98e91539c001b765372df041865e6cc9e1`
for the sole corrected `f2b315d2` operation. Evaluation, both exact local
output-declaration reads and the two-target plan passed; accepted stdout and
both trace envelopes stayed exactly equal. Producer presence/disappearance
gates passed. Evaluation took 334693 ms, the declaration reads 97 ms each and
planning 798 ms; retain separate native/capture clocks. The SQLite warning does
not establish why evaluation exceeded the earlier estimate. No repeat evaluator
or plan is needed for the next boundary.

The owner classified the returned eleven builders using their actual local
derivations and owning inputs: text/template/keymap/rule generation, closure
composition, copying existing modules/firmware and depmod, copying/stripping/
patching existing binaries/libraries, and cpio/zstd initrd assembly. The reported
extra-utils checks use existing ash/mount/sshd binaries; nuke-refs is a shell/Perl
template. No returned Linux/compiler/native-extension/Ruby build leaf was found.
The plan reports one klibc `xkaf...` substitution, 255.2 KiB download and 2.3 MiB
unpacked. Reuse the full exact builder/fetch identities in H's receipt; this
summary is not an allowance for arbitrary similarly named builders. Lead retains
acceptance of that owner classification.

**Sufficient next H PREP, subject to lead allocation.** Freeze one ordinary
realization of the exact `m4j3k0...` stage1 and `mwa34x...` initrd producers,
requiring the two full expected `rnqj...-stage-1-init.sh` and `cvq0...-initrd`
outputs already recorded above. Use the existing normal realization/capture
mechanism, one local job and one core, empty remote builders, no fallback and
normal approved substituters/signature requirements. This deliberately admits
the assessed assembly work, unlike the preceding no-build dry-plan. Do not rerun
eval repair, change sources, acquire another provider or add an output target.

Bind the frozen handoff to the actual eleven-builder set and sole planned fetch.
Reused/already-present planned work is acceptable; record what actually happened.
An unavailable producer, changed identity, unassessed additional builder/fetch,
compiler/kernel/native chain, trust/resource error or failed phase stops for
owner/lead disposition with the real effects. The monitor must report/stop an
unexpected build rather than treating it as covered assembly. No automatic
retry, fallback, replan, cleanup or silently broadened build allowance follows.

Prepare two fresh H-owned indirect output roots with explicit absolute paths,
refusing existing destinations. After exact output success, register only these
outputs through the ordinary no-substitution rooting path and verify each owned
symlink plus registered root-to-output row. Keep per-output identity independent
of batch output order. Retain normal Nix validation scope and all actual statuses;
do not claim a full independent NAR rehash. A successful realization followed by
a rooting/inspection failure remains partial success, not permission to repeat
the realization or discard outputs. No permanent root is claimed before proof.

Actual byte consumption is data-only. Read the realized stage1 and use H's
existing selective archive mechanism for the initrd's init link, packed stage1
and relevant SSH config. Require the exact `rnqj` init target and identical
script bytes between realized output and archive. Compare actual generated
script to the original `miww` bytes with exactly the accepted instrumentation
block substituted; preserve every other command/order and the settled marker,
pkill/status, shell-error and normal/recovery SSH invariants. Record script/
archive hashes and explicit comparison results. Do not source/run the script
or use the inspection to probe processes, listeners or signal behavior.

This operation needs serial assembly resources, not the eight-GiB diagnostic VM.
Use the existing launch-time capacity mechanism for store/temp/evidence space
and available memory, with assembly/compression overhead included. The small
reported fetch is not the whole temporary-space requirement. H's 1–5 minute
estimate is provisional for this assembly, not measured and not inferred from
the prior evaluation's duration. Report an overrun with the original handle;
lead owns the fresh monitor and concrete capacity/admission decision.

H returns the realization/rooting and generated-byte proof or first concrete
gap. Whole system/squashfs/seven targets/GDB and the one all-ten-assertion switch
guest remain outside this package. Generated-script success cannot establish
the runtime marker/branch/PID/startticks/pkill/signal boundary. G native/tool
work and A fixture work remain independent. This brief launches no operation
and preserves all previous failures, source, instrumentation and roots.

### G exact native leaf, producer retention, and A original runtime gap

Lead accepted G receipt
`648d85024a659e9ccca831bb8aaf66fd4e1bb02dda8cf93a0e091f9914c3c11a`
within its complete plan and first-blocker scope. Of 55 would-build entries,
`kzy69...` is confirmed native compilation, two app/wrapper actions are assessed
ordinary construction, and 52 are not cleared. Four would-fetch entries and
rounded 0.0 KiB/13.3 KiB estimates do not clear those builders. The actual
`kzy69...-ruby3.4-libosctl-26.11.0.drv` declares `ss4x...`, Ruby `dhh4`, the
original `46v...-83ig...-source/libosctl`, gem installation and an extconf using
mkmf/create_makefile for libosctl/native. This is an explicit native build, not
ordinary wrapper assembly. Reuse G's actual-source proof without reinspection.

**Native disposition: a bounded exact leaf is a reasonable provisioning unit,
but it requires explicit compilation admission.** G may prepare only exact
`kzy69inhw3a63id21xf45a86yg4qmi9z-ruby3.4-libosctl-26.11.0.drv` to
`ss4x5fbp9zaaz19p17305qpd60xd5n1a-ruby3.4-libosctl-26.11.0` as the native
target. Preserve original `83ig` source, selected Ruby and the derivation's
declared stdenv/toolchain; no source patch, package override, extra debug output
or alternative compiler/provider is selected. This does not admit the whole
diagnostic system/squashfs or the remaining 52 builders.

The remaining owner assessment is narrow: bind the effective compiler/header
provider through the already-declared stdenv and determine which returned
would-build prerequisites, if any, the exact leaf actually needs. Classify only
that necessary subset from retained/local owning producer facts. This is not a
request for a whole fixture graph, independent toolchain ELF audit, native-symbol
search or cache inventory. A would-build Linux, Ruby, compiler/toolchain or other
native extension remains outside the proposed unit. Name an unavailable record
or unclassified prerequisite rather than approving it from its basename. The
full 55-build fixture stays held regardless of single-leaf success.

After that assessment, the frozen ordinary provisioning operation may admit
one local job/core for the exact libosctl build plus its explicitly assessed
noncompiling prerequisites and named normal substitutions. Keep empty remote
builders, normal trust/signatures, no fallback and the exact expected output.
No additional native/kernel/compiler compilation is automatic. Capture actual
build versus substitution/reuse, statuses and logs, then root and inspect only
the resulting exact output through the established mechanism. Same derivation
and output identity establishes the declared-input build, not independent byte/
NAR equality with the original CI native binary. Later guest maps/ELF evidence
bind the object actually tested. A build alone supplies no startup diagnosis.

**Retention is now a real prerequisite, not another confidence check.** The
later `vs5d4...` ENOENT is true at that read while the earlier positive producer
checks remain true. No GC/root-loss cause is assigned, and no absence of other
paths is inferred. Recreating metadata and ending the operation without retaining
it is insufficient for the planned delayed provisioning handoff.

Use ordinary metadata GC roots pointing to the exact producer records themselves.
For a metadata-only root, prepare a fresh session/owner-named direct symlink in
the active normal store's public, already-existing per-user GC-root directory,
with that directory and write ownership established in PREP. Do not write the
daemon's `auto` registry, overwrite an existing root, use a private lifecycle
helper or change GC policy. A symlink under `.gems` alone is not registration.
Freeze each absolute root and target; verify the exact symlink and the normal
per-path roots result before relying on retention. If no supported writable
public root location is established, return that precise interface/permission
gap rather than an invented rooting command or privilege workaround.

The selected installed `nix-store --help --realise` explicitly says a derivation
argument realises its outputs; `--add-root` roots that realisation result.
Therefore do not use `--realise <producer.drv> --add-root` as a metadata-only
rooting step. Only documentation/help was inspected for this distinction; no
root query, GC or store mutation was run. Output roots after an admitted build
remain separate from the metadata roots and use the established normal command.

G's minimal metadata-root set is the exact native producer and the two already
accepted diagnostic system/squashfs producers. This retains their referenced
metadata through Nix's normal graph semantics; it does not claim that every
runtime output exists or is rooted. If a necessary producer is missing at the
admitted operation's start, the same accepted guarded expression and supported
eval-repair prefix may recreate it once, followed immediately by exact identity/
output checks and metadata-root registration. Existing records need no repair
for confidence. A missing/mismatched path after these phases stops without an
automatic replay or a historical-cause guess.

A single explicitly admitted operation may sequence this needed retention,
the assessed exact-leaf provisioning, output rooting and bounded consumption.
There is no new approval between those predeclared successful phases. Preserve
partial metadata writes, registered roots and build effects on failure; do not
delete/repair roots or repeat a completed phase. Unassessed builders/fetches,
changed identities, missing inputs, trust/resource errors or failed phases stop
and return the actual effect boundary. Monitor interruption targets only the
owned Nix client under the existing contract, never a daemon or unrelated job.

The remaining assessment and compilation cost are not measured yet. Resource
scope is one serial native-extension build with an existing toolchain, not a
kernel/toolchain build or VM. G supplies the provisional elapsed/store/temp/RAM
allowance after identifying the required leaf prerequisites, using the existing
capacity mechanism. Needed metadata recreation has the actual prior repair cost,
not an assumed cheap check. Root registration is a small local step. Lead retains
package/operation admission; no build or root creation is launched by this brief.

**A has a separate original-runtime dependency.** Lead accepted A receipt
`d7c0d95f3302f8ba05c522380f364358289495bbdfb77e1857929b3f655a22d8`:
metadata/declarations passed, but the complete 181-build/87-fetch plan explicitly
cannot resolve these exact original objects:

- `/nix/store/0csjc0b6zijqhy5yn1jazssz1hkgsnwc-initrd`
- `/nix/store/m6cb5cy5k2xipz3m3vrdqx3a0gyaf002-linux-6.18.49`

The reported 321.3 KiB download/248.5 MiB unpacked is the plan's estimate, not
the missing objects' transfer cost. Reuse G's native classification only; do not
clear A's other builders or infer current producer absence from G. A remains
parked on the exact runtime gap; no kernel substitution or local cold-kernel
build is selected.

The smallest faithful next source boundary, for a separate lead allocation, is
one read-only normal local-store metadata answer for exactly these two paths on
the responsible original MAIN runner already used for the accepted original
source/ci9p/hi67 reads. The actual launch records establish which objects were
used there, not that they still exist. Reuse that known endpoint and original
artifact authority; do not search other runners/caches or reacquire baseline
`8iy7`/`wz0d`. Return current validity, reported NAR sizes, direct references and
available signature/trust metadata for the two named roots only. No recursive
inventory, realization, alternate derivation lookup or build belongs to this read.
Expected read cost is seconds and small metadata; actual copy size is unknown.

If the exact objects are present and normal trust permits, A can prepare the
ordinary exact-two-root Nix transfer, including only references required by that
transfer, with fresh own output roots and reported capacity/cost. This changes
the acquisition source from the unsuccessful normal substitution plan to the
known original runner and therefore needs explicit operation admission. No
signature bypass or provider substitution follows from the historical launch.
Missing objects, insufficient trust or unassessed required transfer cost return
that precise gap; no automatic recovery/cold build. No such remote read or copy
is launched or prepared by the architect here. H's accepted assembly remains
independent, as do the accepted shared GDB and A perf-debug objects.

H now has its own concrete retention failure: admitted `60f3142b` stopped in
the allowed-builder preflight at ENOENT for exact
`/nix/store/mp0fmhfbgdhfkvpw6115cyipsk1ypq1d-extra-utils.drv`, before Nix
realization, output roots or byte consumption. H owns the same-result receipt.
Its accepted `9b835` plan and builder classification remain historical facts;
this later absence does not assign a common cause with G or invalidate A's
earlier positive producer snapshots.

Apply the normal metadata-retention boundary above to H's exact two stage1/
initrd producer roots as well. If needed, a newly admitted single operation may
recreate metadata from the same accepted guarded H expression, immediately
register/verify fresh metadata roots for those two producers and their normal
referenced metadata, then run the unchanged eleven-builder hash preflight and
the already-assessed exact two-output realization/root/byte-consumption phases.
The named extra-utils producer is a required referenced record; it must exist
with the accepted hash before realization. Do not separately root or inventory
arbitrary store paths, alter GC policy, reclassify the same eleven builders,
rerun the plan for confidence or admit an additional builder by name.

This is one coherent retention-and-provisioning admission, not an automatic
retry of `60f3142b` or a new approval between its predeclared successful phases.
It requires the public writable metadata-root location and recognition check
in the frozen PREP, plus the same exact source/result guards. Root registration
is new authority-sensitive store retention and must be included explicitly in
lead's operation admission. A disappearance/mismatch after rooting stops with
actual effects and no replay; successful roots/outputs are not removed. Only
the already-assessed H assembly is covered, independent of G's native leaf and
A's unresolved original kernel/initrd. No target command is launched here.

H's amended retention PREP interpretation is sufficient. H supplied the bounded
public-root fact: `/nix/var/nix/gcroots/per-user/aither` is an ordinary 0755
directory owned by uid 1000, matching effective uid 1000, with effective write/
execute access and the normal daemon namespace/no path overrides. G receives
that same fact; the architect did not repeat the inspection. This establishes
the preparation interface/location, not a registered producer root. Actual
per-root symlink and normal daemon recognition still must pass before reliance.

Within the future admitted operation, inspect only the exact accepted eleven
producer records to decide need. Any missing required record, including
`mp0...-extra-utils.drv`, permits at most one same-expression fully guarded repair
phase. An existing type/content/identity mismatch stops rather than being repaired
away. If all eleven match, skip repair and record it as not needed without a
fabricated child status. This finite prerequisite check is not a store inventory.

Then require the two normal output declarations, fresh direct metadata roots
and per-producer root recognition, the unchanged eleven-record hash preflight,
and the already-assessed exact two-output realization/root/byte phases. No
separate transitive roots, replan, confidence evaluation or repair fallback after
a later failed declaration/root/guard is added. Preserve partial effects and
the one-repair limit. Conditional timing uses the observed roughly 335-second
repair plus H's provisional 1–5 minute assembly estimate: approximately 6–11
minutes if repair is needed, with original-handle checkpoints. These are
sequential phase estimates, not a sum of overlapping native/capture clocks.
Lead retains final frozen operation/capacity/monitor admission; no target action
is released by this clarification.

### G retention prerequisite before native assessment

G's single exact prerequisite read now returned ENOENT for `kzy69...drv`,
recorded in receipt
`fa1c94a446856a745559ce89ae7dc823525e782dead40f210baeb9c6b46c77b7`.
It stopped before inputDrvs parsing or stdenv/compiler/header reads. The earlier
native-compilation proof remains valid at its original read; no compiler
unavailability, GC or root-loss cause follows. G cannot finish the narrow native
prerequisite assessment from a currently unavailable producer.

**Sufficient current-scope PREP extension: retention only.** A separate admitted
operation is necessary here before assessment can finish. It changes state by
retaining exact missing inputs; it is not a confidence-only evaluator/plan cycle.
It must stop before native or fixture provisioning, since neither the leaf's
complete prerequisites nor the other 52 builders are cleared. H's already-assessed
assembly can still use its combined operation independently.

Reuse H's supplied public-directory/normal-daemon fact without another directory,
configuration or socket read. G's three proposed direct metadata roots, beneath
`/nix/var/nix/gcroots/per-user/aither`, are:

- `2026-12-01-vpsadminos-nixpkgs-2611-G-native-kzy-1`
- `2026-12-01-vpsadminos-nixpkgs-2611-G-mount-system-vs5d4-1`
- `2026-12-01-vpsadminos-nixpkgs-2611-G-mount-squashfs-4vyj-1`

They remain proposed names, not fresh or registered roots until the admitted
operation proves that. Freeze the exact target paths/output pairs already held
in G's accepted receipts; no new producer lookup or prefix-only comparison.
At operation entry, require fresh root destinations and inspect only these
three producer prerequisites. An existing type/content/identity mismatch stops.
If any required record is missing, permit one same accepted mount expression/
environment/guarded modern eval-repair phase under the settled no-build,
no-substitution, non-IFD, offline and no-lock-write controls. If all records
already match, skip repair with an explicit not-needed status. No repair is
reopened after any later failed phase.

Require complete accepted semantic output/trace equality if repair ran, then
the exact three local producer records and independent normal no-substitution
output declarations: `kzy69 -> ss4x`, `vs5d4 -> cwa32`, `4vyj -> r801`. Create
only the three fresh direct metadata symlinks, with no overwrite. Verify each
literal symlink and the normal daemon's per-producer root recognition, then
confirm the required records remain usable. Stop with retained partial effects
on a missing/mismatched path, declaration/root failure or other error. Do not
remove a successful root, substitute an output-realisation rooting command,
invent a private helper or change GC policy.

Acceptance is exact producer/declaration/registered-root proof in the normal
store, not runtime-output availability or a claim that only three metadata files
were written. Normal root references retain the needed producer graph; no
separate transitive roots or graph inventory is requested. Preserve old positive
snapshots, later absences, all failed attempts and existing source/output roots.
No dry-plan, native build, host assembly, acquisition or guest belongs to this
retention operation. No automatic provider/deriver recovery or replay follows.

Once those records are retained, G resumes only the already-named compiler/header
and exact-leaf prerequisite assessment. That result determines the explicit
single-native-leaf build allowance and cost; it does not clear the full fixture.
This sequencing explains why G currently needs a retention-only admission while
H can combine retention with already-assessed assembly. There is no additional
approval between successful phases inside the admitted retention operation.

Use the existing FILE/Bash/phase capture and static exact-argv/root/pair/stop
checks, with one Nix child at a time and no target command during PREP. The cost
is root/declaration checks plus, conditionally, the previously observed G metadata
repair cost; G must use its recorded phase time rather than borrow H's 335-second
measurement or invent a compilation budget. There are no compiler or VM workers.
Lead extends PREP and admits its frozen operation; the architect launches none.

### A original runtime objects: destination signature-policy disposition

Lead accepts A's exact two-object source metadata receipt
`8663efbc8bf96f49f25d8ace8416d1d2708c7d4356181eff0ac55abad51ece76`
(9015 B), from sole operation `2a4e52bc`. The original objects are:

- `/nix/store/0csjc0b6zijqhy5yn1jazssz1hkgsnwc-initrd`, advertised NAR
  10,314,728 B;
- `/nix/store/m6cb5cy5k2xipz3m3vrdqx3a0gyaf002-linux-6.18.49`, advertised NAR
  112,487,600 B.

Both report references `[]`, signatures `[]`, `ca: null` and `ultimate: true`.
The total 122,802,328 B (about 117.1 MiB) is advertised NAR size, not measured
wire transfer or independently checked content. Source validity at that read
does not establish destination presence or successful import. Reuse A's full
hashes and raw receipt; no source query or availability check was repeated.

**Installed-interface/current-policy check, read-only:** the exact installed
`/nix/store/si1hl3j5nr6kp2b9ng8w8ilaz9g7a6xp-nix-2.34.9/bin/nix`
returned exit 0 for `copy --help`, `help-stores`, `store sign --help`,
`store info --help`, and `config show --json`. Only relevant configuration
fields were exposed. Its `require-sigs` description requires a trusted signature
for non-content-addressed paths added or copied to the store. Its `copy`
interface describes `--no-check-sigs` as opting out of that requirement; the SSH
store's separate `trusted` setting defaults to false and describes unsigned
substitution permission, not an implication of SSH authentication.

The effective client configuration has `require-sigs = true`,
`trusted-users = root aither`, and `store = auto`, with no NIX_CONFIG,
NIX_USER_CONF_FILES, NIX_CONF_DIR, NIX_REMOTE or NIX_STATE_DIR environment
override. The relevant system configuration lines agree: `/etc/nix/nix.conf`
resolves to `/nix/store/8i6mzga0041id38697d7spdyb8n5mkn9-nix.conf`, whose
lines 12 and 19 set those signature/trusted-user values. One destination-only
`store info --store daemon --json` returned exit 0 and
`{"trusted":true,"url":"daemon","version":"2.34.9"}`. This checks the
connection's client privilege, without querying either runtime object.

**Disposition:** the unchanged signature-enforcing copy has no eligible trust
proof for a fresh import of these two currently unsigned, non-CA objects.
The daemon trusts this client to request privileged operations; that ability
does not automatically disable the copy command's signature check. Remote root
SSH access and remote `ultimate` metadata are not destination signatures.
Neither the earlier content-addressed 83ig copy nor signed-cache perf/debug/GDB
copies establish an exception. This is an interface/policy conclusion, not an
observed copy rejection, destination-absence claim or general prohibition on
SSH transfers. A remains parked at this precise prerequisite.

The smallest supported alternative preserving the destination policy is an
authorized existing signer, whose public key the destination already trusts,
signing exactly these two original store objects. The installed public
`nix store sign` interface supports exact path operands and a local signing-key
file. Such a later operation would add signatures to the source store metadata;
it must preserve the exact paths, accepted NAR hashes/sizes and empty reference
sets. It does not rebuild or replace the kernel/initrd or make an unsigned
exception. Normal copy could then enforce the existing signature policy and
check transferred NAR content, with fresh A-owned retention after success.

No applicable signer/authority has been established. That is the remaining
essential input for lead's scope/admission decision, not a request to enumerate
keys, caches or runners. No signing command, key path, transfer handoff or trust
override is prepared here. No new key, `trusted=true`, `--no-check-sigs`,
`require-sigs=false`, policy change or privileged alternative importer is released.
If the existing signer is unavailable, stop and return that gap rather than
substituting a kernel or initiating a cold build. Signing is a metadata mutation
with unmeasured cost; a later exact transfer has the advertised 117.1 MiB NAR
bound plus protocol overhead, unknown compression/duration and fresh capacity
requirements. It remains separate from the 181-builder plan and G's native leaf.
All prior failures, roots, producer-retention requirements and A's container,
signal/completion/runtime holds remain. G/H independent packages are unchanged.

### H retained realization: finish only roots and generated bytes

H reports that operation `47f5fa9c` passed all seven attempted Nix children:
conditional repair/full semantic equality, both direct metadata-root proofs,
the eleven accepted producer hashes, eleven actual assembly builds plus the
sole assessed klibc fetch, and exact `rnqj`/`cvq0` realization. The stage1
output-root command also exited 0 and printed the root path. Its capture then
failed because it expected the store output instead. Preserve that failed
outer result; lead accepts H's complete same-result evidence separately.
The retained snapshot has the stage1 root pointing to `rnqj` and no initrd
output root. Stage1 output-root query/proof and generated-byte checks were not
attempted. Preserve reported query warnings/stale-auto-link effects, without
treating them as H-directed cleanup or replaying them. Native approximately
301000 ms and capture 342909 ms remain distinct supplied labels.

H's lead-authorized completion PREP is design-consistent: use the already-proved
root-path stdout contract from the same Nix 2.34.9/c517 interface for both the
retained stage1 result and the new initrd result. Verify the existing stage1
literal link and normal root row without re-registering it. Register only the
still-unattempted initrd output root if absent; an exact existing owned root
can be reused without overwrite. Require its link/root proof, then perform the
unchanged selective generated-byte checks. Missing/mismatched retained stage1
root or either output stops; do not recreate them. Keep the two metadata roots.
No repair, evaluation, plan, assembly or acquisition replay is part of this
continuation. Generated bytes/all-ten-case runtime assertions remain unproved
until their own checks; no guest follows automatically. This adds no new design
gate to the current PREP grant; lead retains fresh frozen-source/monitor admission.

### A existing MAIN publishing route: declared cache signer identified

Lead's bounded local-source applicability check resolves the earlier unknown
signer identity at the configuration level. The original vpsAdminOS revision
`0e6e749b07f6541762d82bae1e77d48bc2beb458`, `.github/workflows/ci.yml`, has a
build job that constructs `BUILD_OUT` from the top-level closure, transfers it
with the public `nix-copy-closure --to` operation to
`push@cache.int.vpsadminos.org`, then invokes the public `push-ci-generation`
helper with branch and output operands. The workflow supplies its established
`VPSADMINOS_CACHE_SSH_KEY` secret to that transport. Only the public declaration
was read, not the credential. The test job builds/runs its fixtures and uploads
logs; this workflow does not declare publication of every test kernel/initrd.
Its historical relaxed host-key flags are not adopted by this design.

The already-local `vpsadminos-org-configuration` canonical repository at
`c1d70e170ec10a5e53f46163f1dec2cbeaaecd5d` supplies the exact declared route:

- `cluster/org.vpsadminos/int.gh-runner1/config.nix` imports
  `configs/gh-runner.nix`, which declares the normal cache and its public key
  `cache.vpsadminos.org:wpIJlNZQIhS+0gFf1U3MC9sLZdLW3sh5qakOWGDoDrE=`.
  The inspected runner configuration/imports do not declare a local signer.
  Its `nix-serve` service metadata alone is not a signing-key declaration.
- `cluster/org.vpsadminos/int.cache/config.nix` enables `services.nix-serve`
  with `secretKeyFile = "/private/nix-serve/cache-priv-key.pem"`, and declares
  the `push` account, its public runner SSH authorization, and trusted local
  Nix import privilege. The path is public configuration; its bytes were not
  read. `push-ci-generation` sets a branch-specific CI profile through
  `nix-env`; its declared sudo rule permits that helper.
- `cluster/org.vpsadminos/proxy/config.nix` maps
  `https://cache.vpsadminos.org` to that exact cache's `nix-serve` service.
  Thus the normal signing interface is the cache's served NAR metadata after
  publication, not an inferred signing command or key on gh-runner1.

A single exact-key membership comparison against the previously identified
`/etc/nix/nix.conf` found that declared cache public key in `trusted-public-keys`
at line 17. No other keys/caches were enumerated. The previously established
`require-sigs=true` and daemon/client privilege evidence is unchanged. This
identifies an already-trusted signer in the declared normal route; it does not
verify the current deployed private-key correspondence, sign either object,
prove cache possession, or change the source receipt's empty signatures.

**Disposition:** there is no need to ask the user to invent or supply a new
signer. The smallest supported policy-preserving route is now concrete at the
design level: publish exactly the unchanged `0csjc` and `m6cb` objects through
the existing authorized runner-to-cache import route, retain them there, then
use normal destination signature/NAR verification against that configured cache.
Both accepted reference sets are empty; no unrelated closure or baseline host
publication is implied. Source-local signatures need not be added merely to
use the cache's declared signing service. Actual signed metadata must bind the
accepted paths/NAR hashes/sizes/reference sets before this route can establish
trust for these objects; no success or deployed-key claim is made from config.

The remaining gap is **authority and an admitted exact publication/retention
scope**, including authorized use of the established publishing transport or
the existing cache operator. The original workflow's top-level publication
does not authorize an ad hoc two-test-object publication or changing an existing
CI branch profile. No key access, workflow run/change, target command, signing,
cache write/profile/root mutation or transfer PREP has been prepared here.
Do not invoke `push-ci-generation` speculatively for these objects. Lead can
allocate a bounded publication/retention preparation under that explicit scope;
otherwise A stays parked at this authority gap, not an unknown signer.

Potential effects are new shared-cache objects/retention and public signed
cache responses, followed by destination import/owned roots. If both legs need
the full objects, each carries the advertised 122,802,328 B NAR payload before
compression/protocol effects; duration and capacity remain unmeasured. No
kernel build, policy exception or new signing subsystem is required by this
declared route. All current A/native/181-build/runtime holds remain, and G/H
continue independently. The architect performed only local source/configuration
reads and this design amendment; no remote or runtime-object query was repeated.

### A two-object publication and retention: sufficient preparation brief

**Owner and release:** A owns the existing `.gems/a-evidence/perf-prep/`
proposal/source/receipt package and its current artifact notes. This brief is
sufficient for lead to allocate concrete, unexecuted PREP. It does not admit
shared-cache publication, credential use, remote retention or local acquisition.
No product/workflow/configuration change is needed. G/H remain independent.

Freeze receipt `8663efbc...` as the object authority, using these complete pairs:

| Original output on gh-runner1 | Accepted NAR hash | NAR bytes |
| --- | --- | ---: |
| `/nix/store/0csjc0b6zijqhy5yn1jazssz1hkgsnwc-initrd` | `sha256-8dyqYrpSPXL48d3lxDOEOdyZTzKX+sQK31UfXVXouUw=` | 10314728 |
| `/nix/store/m6cb5cy5k2xipz3m3vrdqx3a0gyaf002-linux-6.18.49` | `sha256-wfINjSPuAPLrACsi/KXpxIE59j/p2KSYiffAV75DsRw=` | 112487600 |

Both reference sets remain exactly empty. The only route is responsible
gh-runner1 -> existing `push@cache.int.vpsadminos.org` -> the current local
destination through `https://cache.vpsadminos.org`. Preserve the source/output
identities and existing destination signature policy; no alternate provider,
derivation, kernel, source or local build belongs to this package.

**Existing public interfaces:** the original workflow and pinned cache config
above identify `nix-copy-closure --to` for publishing and the existing sudo
`push-ci-generation` helper for retention. Its `basename` branch operand can be
a fresh session label: the helper sets
`/nix/var/nix/profiles/ci-<label>-profile` to the supplied store output through
ordinary `nix-env --set`. Use two distinct labels, each exclusively owned by A:

- `diagnostic-2026-12-01-vpsadminos-nixpkgs-2611-A-initrd-0csjc-1`
- `diagnostic-2026-12-01-vpsadminos-nixpkgs-2611-A-linux-m6cb-1`

These are proposed fresh profile namespaces, not claims that they exist or
are available. They are not existing branch names. Within a later admitted
operation, require both exact profile namespaces, including generation links,
to be unused before any publication/retention mutation. Any collision stops;
do not update a preexisting CI profile, choose another name automatically, or
reuse a prior partial attempt. A owns the names exclusively for the operation.
The helper's normal profile/generation chain and daemon root recognition must
bind each new profile to its exact output. Do not expect a store-output stdout
line from this helper; consume its actual exit/output and prove the links/root
row separately. No ad hoc root directory, generic privileged shell, alternate
sudo rule or new signing helper is required by this interface.

The installed Nix 2.34.9 public help checks for `nix-copy-closure`,
`nix-env --set` and `nix-store --import` returned 0. They document closure copy,
skipping already-present objects, profile setting and ordinary import. Copy's
own missing-path negotiation may open two SSH connections; that is one normal
copy operation, not a second availability campaign. Do not enable
`--include-outputs` or substitute fallback. An initial attempt to read the
`nix-copy-closure` symlink as text stopped at UTF-8 decoding because it resolves
to the native Nix binary; no command or target operation ran in that attempt.
Installed help does not establish a deployed remote binary/version.

**Reviewable later sequence, not current execution:** authenticate through the
established publishing principal; guard fresh profile namespaces and resource
capacity; perform the one exact-two-object normal publication; set each fresh
session profile with the existing helper and verify its actual registration;
then perform the ordinary signed-cache import to the local destination and
register two fresh A-owned local output roots with the already-settled normal
rooting mechanism. Reuse A's current output-root parent, with distinct
`tracing-original-initrd-0csjc-1` and `tracing-original-linux-m6cb-1` leaf names.
Normal copy/retention postconditions must match both accepted paths, hashes,
sizes and empty references; signed-cache acceptance must use the existing
trusted cache key. The daemon's trust in the publishing principal is distinct
from destination verification of cache signatures. Record actual copied and
already-present outcomes separately; neither a zero exit nor configuration
alone proves every intended import, signature check or root was completed.
These postconditions belong only to a later admitted operation, not PREP:
no repeated source metadata/availability query is requested now.

Preserve partial publication, successfully created profiles/roots and actual
native results if any later phase fails. A cache object may already become
publicly served before its retention or local import succeeds. Authentication,
host-key, signature/hash/reference mismatch, missing object, unexpected copied
path, profile collision/registration error, resource failure or unknown child
status stops without retries, cleanup, broader copy, build, alternate credentials
or policy flags. No `trusted=true`, `--no-check-sigs`, key installation or relaxed
SSH host checking is part of the brief. Source records/roots remain untouched.
The new cache profiles inherit the existing cache CI-GC policy (the ordinary
non-staging 90-day branch); no new cleanup schedule or policy change is proposed.

**Essential authority still unavailable:** public sources identify the workflow
secret name and `push` principal, not an available authorized session credential
or operator binding. A can prepare the exact payload, dedicated profile names,
effects, checks and stopping rules without secret bytes. Its proposal must mark
the established publishing credential/operator binding as unresolved, rather
than invent a key path, extract the CI secret, run a new workflow or treat current
root access to gh-runner1 as authority to impersonate `push`. Freeze an executable
launch binding only when that existing authorized mechanism is identified.
This is the precise remaining input for the scope/admission decision; no key or
runner inventory is needed. Do not add a different root/operator mechanism if
the declared transport/helper is unavailable: return that exact interface gap.

**Costs and acceptance:** each complete leg has 122802328 B of advertised NAR
payload before compression/protocol overhead (245604656 B across two complete
legs); actual copies may skip existing objects. Each destination may gain that
amount of store content plus normal metadata/profile/root records. A's existing
capacity/monitor mechanism must reserve store/temp/evidence headroom and retain
actual transfer/status counts; no duration or free capacity has been measured.
There are no compiler, builder or VM workers. Quick PREP checks cover exact
object/profile/URL bindings, public helper arguments, quoted transport, existing
capture parsing and stop ordering; they must not launch authentication or target
commands. Lead reviews the concrete proposal and authority gap before any user
scope decision, then owns separate frozen-source/monitor admission if approved.
Successful publication/acquisition would close only these two runtime-object
dependencies, not the native leaf, other 181 builders or A's guest/access/signal
and completion requirements.

### H generated-byte boundary: owner reports completion

H supplies the sole inline byte-tail receipt
`b9ac93c255beb224b65b045da8f149a7ffc5c17187d54468a57b7a002dbb5a00`
(3663 B), pending lead acceptance. The previously unattempted frozen payload
ran once: zstd/cpio both exited 0, joined in 202 ms, with empty stderr. The
packed 12380-byte stage1 script matches the retained realized `rnqj` bytes
(SHA256 `3d97a5e04f3ef51e40fd442f92c1c283938d2daa7cdc5b4f485dcaddaf11053f`).
The actual 8022-byte original `miww` transforms to the candidate through only
the accepted `441b` block, and the inverse comparison passes. Reused completed
listing proves init -> rnqj and the BusyBox pkill member; the unique SSH config
is unchanged. Exact `cvq0` is 13778142 B with SHA256
`6a14b2f3feba8c57e0c8e8101596f3c4f61ec920b08dae74c53329aa77ddc2d3`.
No script was executed by these data-only checks.

Keep `1b339` failed: output-root proofs and the selected listing had passed,
then the wrapper raised `KeyError pkillMember`. H's complete related-field
audit also corrected `stage1Member` before the inline payload. Failure receipt
`d6495289d7f7d796eb52340a6da2246a9121cb850d6b44dd005cee9c921f7283`
(16304 B) and its actual clocks/effects remain separate from this successful
tail. No list, root, repair or assembly phase was replayed. The architect reuses
H's result without parsing or rerunning it; lead owns receipt acceptance.

On that acceptance, the existing assessed stage1/initrd retention, assembly and
generated-byte package is complete within its scope. It establishes actual
candidate bytes for the retained source transformation, not runtime cleanup,
signal behavior or the ten-case result. Full diagnostic system/squashfs
provisioning and later guest admission remain separate; no new preparation or
target operation follows automatically. Preserve all roots, failures and unused
drafts. H reports terminal work/capacity; G/A dependencies do not reopen this
completed byte boundary.

### H next capture: original image with the rooted diagnostic initrd

Lead accepts `d6495289` root proofs/failed outer result and `b9ac93c2` byte PASS.
The two-output retention/assembly/byte package is complete. Preserve both failed
outer attempts independently. The earlier **H initrd SSH diagnostic preparation**
brief still owns the instrumentation, passive collector, ten assertions and
diagnostic interpretation; no new capture framework or byte/build recheck is
needed. This amendment narrows provisioning to the original consumer's needs.

**Sufficient next package for lead allocation:** H owns one package from bounded
provisioning/runtime PREP through one admitted serial capture and diagnosis,
under its existing ignored `ssh-diagnostic-prep/` files and owner notes. No
project/source/index/history edits, other owners' roots or new workflow are
included. Lead owns concrete operation/resource/monitor admission; the architect
launches none. Dependencies can be prepared together; no new design approval is
needed between settled successful phases, but unknown transfer/build scope may
not be silently admitted.

**Original consumer proof, read only from exact 0e6e source:**
`osvm/lib/osvm/machine_config.rb` accepts independent direct-boot kernel, initrd,
toplevel and squashfs strings; it does not require the toplevel to be a local
host directory. `Machine#base_kernel_params` uses toplevel for the guest
`init=<toplevel>/init`, and `qemu_boot_options` passes the separate initrd to
QEMU. `VpsadminosMachine#qemu_boot_media_options` attaches squashfs as read-only
virtio media. Stage1 reads `init=` from the command line, mounts the squashfs
store, and invokes that stage2 init after postMountCommands. Thus the proven
`miww` -> `rnqj` cleanup-only transformation can boot the original stage2/image;
it does not require candidate `8s0j`/`r4lh` system/image assembly.

The original switch case puts all seven separately imported targets in
`system.extraDependencies`. `top-level.nix` writes those references into the
toplevel and sets squashfs `storeContents = [ toplevel ]`; `make-squashfs.nix`
packs that closure and its registration with original `/nix/store` names.
The accepted original test already exercised the seven-target case. The exact
original image therefore supplies original `0yxb` stage2 and the seven targets
inside the guest. They are not seven host-side provisioning targets. Do not
remove them from the script, inject the boot tuple into them, rebuild them,
or mount a different host store to compensate for a missing image.

Prepare the existing direct-JSON consumer from accepted baseline machine fields,
scripts/resources and original83ig top-level test metadata/defaults. Change
**only machine.initrd** from `hi67.../initrd` to the rooted
`/nix/store/cvq02270592lz940hsp93n660g3pw79n-initrd/initrd`. Keep the logical
baseline toplevel and squashfs below. Use the existing test-json-runner interface,
which copies the supplied JSON instead of evaluating/building the fixture.
Do not modify/re-evaluate the accepted original/diagnostic factory expression or
weaken its guards. H verifies the assembled JSON against all accepted fields
with the owning parser, without a VM or Nix evaluation. Any top-level field
missing from retained JSON is bound from the same original factory defaults,
not guessed from another case. Preserve this as a diagnostic initrd change,
not a claim that the full candidate system/image was provisioned.

| Boundary | Exact identity and why the consumer needs it |
| --- | --- |
| Diagnostic initrd | Rooted `cvq02270592lz940hsp93n660g3pw79n-initrd/initrd`; QEMU reads it and executes packed `rnqj` in the guest. Accepted byte/root proof is reused. Keep stage1 and metadata roots as evidence/retention, without another realization. |
| Original image | `/nix/store/c7d16apfp6lc7r76rk6d19wvrzy18hqq-squashfs.img`; the original read-only root/store media carries stage2 and all seven target closures. Its current local availability/content/rooting is **not proved**. |
| Original stage2 | `/nix/store/0yxbwrwl7pxbqr0hnnnzqdc8zbh2dz0z-vpsadminos-system-vpsadminos-26.11.git.0e6e749/init`; retained as a guest init argument, not independently required as a local host closure. |
| Original kernel | `/nix/store/k66dmiln5cr22lxfcdpbq0fdgbqv4jzw-linux-6.12.120/bzImage`; QEMU reads it. H's earlier presence observation is not fresh availability/retention proof. No alternate kernel or kernel build is allowed. |
| Original QEMU | `/nix/store/cfnhdh3nvhixnx68vqww1ww26l184sii-qemu-host-cpu-only-for-vm-tests-11.1.2/bin/qemu-kvm`; preserve the exact host executable/normal runtime closure. |
| Original virtiofsd | `/nix/store/2xanwh5xdsjvhzq951s6ahwcf8zkhidm-virtiofsd-1.14.0/bin/virtiofsd`; Machine creates its ordinary SharedDir even when additional `sharedFileSystems` is empty, so this is a real host dependency. |
| Runner environment | Exact original MAIN test-runner executable, Ruby and bundle/library binding; **no accepted H pair is currently held**. Must be established from retained original MAIN launch/wrapper records, not inferred from source equality or another case. |

H explicitly confirms no held local acquisition/root/content proof for `c7d16`
and no held accepted original H runner/Ruby pair. This is not a new current
absence assertion. Old df7/z9x, older c38 environments and exportfs/RSpec Ruby
observations cannot fill either gap. H's next bounded preparation resolves the
runner binding from the existing original MAIN record or names the exact missing
wrapper/runtime datum; do not launch a new runner evaluation campaign. The
original test-runner and osvm gemspecs depend on libosctl, but they do not prove
that this executable consumes G's exact `kzy -> ss4x`. G is a dependency only
if the retained actual wrapper/bundle binds that exact shared producer. No new
native leaf, symbol search or native build may be inferred from the gem name.

For host inputs above, freeze a single finite availability/provisioning proposal,
reusing any valid retained own/shared output evidence and the normal store/trust
mechanisms. It concerns needed inputs, not confidence in settled metadata.
Bind each necessary runtime closure to its owning output, without enumerating
unrelated paths or admitting compilation. Missing exact original image/kernel,
runner binding or unassessed required leaf stops before a VM; no full-system,
squashfs rebuild, seven-target realization or automatic source/provider recovery.

If the exact original image has no usable local/signed acquisition route, the
known original MAIN runner is the only already-evidenced artifact source for
the next proposal. Prepare a bounded read/transfer request for that **one exact
image** using the established original-artifact transport and size/hash limits;
do not repeat hi67/source reads or search other runners/caches. Its advertised
identity supplies neither current bytes nor transfer cost. Lead must admit the
concrete image collection before it runs. A raw retained image, if that ordinary
artifact route is admitted, remains an authenticated/hash-bound file artifact,
not an unsigned Nix-store import or registered store object. A local file alias
must be explicit in actual QEMU launch evidence and bind exact acquired bytes to
the logical `c7d16` source; it cannot conceal a rebuilt/replaced image. No target
read or acquisition is launched by this brief. An unavailable route returns the
precise image/trust/cost gap rather than starting an alternative fixture build.

**Capture and resources:** preserve 8192 MiB RAM, 4 CPUs with 4/1/1 topology,
direct boot fallback for omitted bootMode, one original 10G managed disk,
the original user network, test shell transport/count, kernel parameters and
extra QEMU options, CI/null configuration and boot-only tuple. Keep one serial
script/attempt and all ten examples in their original order with their original
timeouts. Historical complete raw QEMU argv remains unavailable; retained
source-backed launch fields and fresh actual launch evidence carry that limit.
Use a fresh short owned state/socket directory under the existing runner
convention; leave prior state/disks/evidence untouched. Reserve the existing
8 GiB shared-memory demand as declared, RAM/CPU and sparse-disk growth plus
image/tool-transfer scratch/evidence headroom before launch. New input bytes,
transfer duration and capacity remain unmeasured; warm one-case runtime retains
the provisional 2–5 minute estimate, not a silence kill or changed test deadline.

Load the existing `441b` passive collector once through the original extension
interface, retaining its ten-second added read and unchanged collector body.
Capture stage1 marker branch, PID/start ticks, comm/cmdline, pkill status and
post-command observations plus the later stage2 listener snapshot and original
ten-example result. Preserve first assertion failure and all unrelated failures.
Associate PID plus start ticks, not old PID206. A later listener absence or
pkill exit0 alone does not establish receipt/effect of a signal. A nonreproducing
pass is a diagnostic result, not a fix. Stop after the one complete result or
first prerequisite/runtime failure, with no automatic retry, extra wait, marker
mutation, alternate signal or weakened assertion.

H owns actual child/VM/collector completion through the existing runner's normal
teardown and reports raw channels, exact media/executable identities, partial
effects, joined/unknown handles and the observed cleanup boundary. No daemon or
unrelated workload is interrupted. Diagnose this one result and return the
smallest evidenced cause/correction or precise remaining datum; product changes
or another capture need lead disposition. The preparatory deliverable is one
reviewable packet with the exact two currently unresolved input bindings named,
not another metadata-only plan loop. Accepted H bytes remain complete and A's
publication preparation remains separate.

### A raw boot-media applicability: consumer compatible, fixture route unproved

Lead requested the same bounded consumer check for A before deciding on shared
cache publication. The already-held original MachineConfig/OsVm direct-boot
interface accepts ordinary file paths for `kernel` and `initrd`, passes them to
QEMU, and has no Nix-registration requirement for those two host media files.
The accepted A factory has unchanged original/diagnostic kernel/initrd and
stable-machine contexts. Its retained setup/capture uses the running kernel,
guest kernel-module/header paths and original container/tool environment; it
does not independently open the host's two original media paths.

At that **consumer-only boundary**, authenticated exact raw
`m6cb.../bzImage` and `0csjc.../initrd` artifacts could use explicit host-file
aliases while retaining their logical original identities, exact byte hashes,
kernel arguments, tuple, original perf/container context and tool guards.
This would be file-artifact transport, not an unsigned Nix import, replacement
kernel, changed producer result or reason to alter destination trust. Preserve
the accepted logical original path checks before the explicit transport mapping;
record actual QEMU file operands rather than falsely reporting original store
paths. Source/file hashes and the accepted whole-object NAR hashes are different
evidence: copying two members does not independently verify the complete NARs.
No raw member sizes/hashes or transfer outcomes have been collected for A.

This does **not** establish compatibility with provisioning the currently
selected diagnostic `dx2gqm -> glh4` / `6qfnx -> 6mnkk` fixture. Raw files cannot
satisfy a registered Nix build input or store reference, and the saved 181-build
combined plan cannot prove the two original roots are only independent operands.
A confirms it includes both explicit unresolved `m6cb`/`0csjc` output operands
and named `p2x4...linux-6.18.49.drv` / `wcr3...initrd.drv` builders, without
decoded per-candidate edges. Neither that list nor unchanged machine metadata
proves or excludes the required registered edges. No other builder is cleared.

Lead's narrowly authorized direct-edge read `4df8f6cd` then stopped at
`FileNotFoundError/errno2` opening exact
`/nix/store/dx2gqm30y9wwhc799330q6ya6njs7irj-vpsadminos-system-vpsadminos-26.11.git.0e6e749.drv`.
The `6qfnx` record was not checked; no absence or edge is inferred for it.
Earlier positive snapshots/declarations remain historical, without a GC or
root-loss cause claim. The architect does not repeat the read. The exact
missing producer/decoded dependency evidence is the remaining applicability
limit; held owning definitions do not resolve that configured producer graph.

**Disposition:** the whole A raw-media alternative remains unproved and is not
admitted. Consumer compatibility alone cannot retire the pending publication
proposal or clear diagnostic image/tool/context prerequisites. Publication is
also inert and unapproved; elapsed time supplies no user decision. Lead has
explicitly withheld a producer repair/retention/evaluation campaign here, so
no such work, source inventory, isolated plan, alias PREP, copy, signing or
policy/root mutation follows. Retain the current proposal and this narrower
result for lead's scope decision. G/H independent work continues.

### H original runner binding supplied; image remains the concrete gap

H's next-package local assessment independently binds `z9x...test-runner` to
original MAIN job `143219522457`, its named `vikk...`/`86vyl...` producers and
actual owning wrappers. This supplies the original-record proof previously
missing; it is not reuse of old df7 evidence merely because the path matches.
The wrappers bind Ruby `dhh4`, bundle `ihsf`, source `2wr`, osvm `8h8`, libosctl
`57b` and native-local `s5fc` from `4h61...`, distinct from G's `kzy -> ss4x`.
H reports exact named host/runtime operands locally readable/present and the
native file present, without claiming complete closure/NAR/root or loader proof.
Owner records are `runtime-inputs-1.local.json` (`4d036a9f`),
`runner-wrappers.json` (`4ac9fa85`) and `runner-runtime.json` (`0fbf9bc8`).
Lead owns acceptance; architect has not repeated the wrapper/producer reads.

The single finite local check found exact original `c7d16...squashfs.img`
ENOENT. The existing H brief therefore narrows to the exact original image's
metadata/artifact transfer proposal, with original-runner size/hash and route
still unproved. No full-system/seven-target realization, G-native wait, runner
substitution or second availability campaign follows. The already-rooted
diagnostic initrd byte proof remains untouched. H continues the same owner
package under lead's concrete collection/provisioning admission.

### G complete fixture assessment: one combined provisioning PREP

Lead accepts G's complete owning-action assessment
`c1c8b2f1844dc41a32b60ac5b2364d6bf859a33c77998309bf088a5e2974b932`
(49346 B), bound to the 52 unique returned producer records
`82e8b2dd159dafaa85100f4baa4acdd047f09ba9b76dbf3ee1fe1afda8eac720`.
Those 52 comprise 51 ordinary/data actions and one additional native build.
Together with the two previously assessed wrapper actions, the remaining
fixture allowance is **one exact osctld native build plus 53 assessed ordinary/
data actions**. The previously built/rooted `kzy -> ss4x` is reused, not another
build allowance. This replaces the earlier unclassified-52 hold only for this
exact accepted action set; no recipe analysis is repeated by the architect.

The additional explicit native unit is
`/nix/store/xnacw45x2yb8lrc012ka8m3jvkgdv57x-ruby3.4-osctld-26.11.0.drv`
-> `/nix/store/q5n209iy8zqqqxksp09ggbi76d7cirj2-ruby3.4-osctld-26.11.0`,
producer SHA256
`8b2a587abb7f363902acfd1f0e3484ee3c0ff2b0f41146cd2420687ba35cf2be`.
Use the unchanged original `46v` source, emitted gem build/install and existing
freeze/unfreeze postPatch, Ruby `dhh4`, stdenv `b3yx` and accepted GCC/header
providers. G binds the declared AppArmor `77wm -> xic9` input by its full
identity in the packet. Its extconf/mkmf action compiles the existing single
Ruby/prlimit C unit; the required returned osup/repo actions are assessed pure
Ruby, and libosctl is already built. No source override, new debug build,
different provider, additional extension, kernel, Ruby or compiler/toolchain
build is included. Normal syntax/sshd/integrity checks and schema-data translation
in the accepted recipes remain part of those recipes, not permission for new
build targets.

**Sufficient current-package PREP extension:** G freezes one combined ordinary
operation for exact `vs5d4 -> cwa32` system and `4vyj -> r801` squashfs,
using the full identities in the existing fixture brief. Do not prepare or
admit each native leaf separately. Keep the same original83ig/factory/CI/tuple,
package/toolchain/output guards, source and direct producer metadata roots,
accepted GDB/native output roots, and original runtime consumer inputs/scripts.
The packet binds the exact 54 allowed producer actions/hashes from the accepted
assessment; numeric counts alone are not authorization. It also binds the four
already-returned substitute outputs by full paths: `x171` make-wrapper hook,
`lply` die hook, `qfdq` os-version and `817l` version tool. No fresh plan,
evaluation, confidence repair, graph walk or provider/cache search is needed.

One admitted operation may sequence the following without further approvals
between successful, predeclared phases:

1. Use the existing entry/capacity mechanism to guard the retained exact source,
   producer records/hashes, protected roots, expected reusable outputs and fresh
   G-owned final output-root names. Existing mismatch or missing required
   metadata stops; this operation has no repair/reinstantiation fallback.
2. Use normal jobs-zero/empty-builders/no-fallback substitution for only the
   four named outputs. Count actual copied versus already present separately.
   G's later x171 ENOENT is preserved alongside its earlier successful copy;
   no cause is inferred and lply was not rechecked at that read. Conditional
   reacquisition in this finite allowance needs no separate confidence query.
3. Require the exact named provider/runtime prerequisites and previously
   completed libosctl/GDB to remain usable. Build only the two final diagnostic
   producers and their exact assessed action set, with one Nix job,
   `--cores 1`, empty remote builders, substitution disabled for this build
   phase and no fallback. A disappeared completed native output is not
   automatically rebuilt. Unexpected producer/fetch/input/trust failure stops
   under the existing owned-client cancellation/join contract, preserving all
   actual partial effects; never signal the daemon or unrelated workers.
4. Require the exact `cwa32` and `r801` outputs, record actual reuse/build
   statuses and normal output metadata, and register fresh G-owned indirect
   output roots with literal and normal daemon mapping proof. Reuse the proven
   root-path stdout convention. Record osctld's actual output identity as
   part of consumption without claiming original-CI NAR/byte equivalence,
   symbols, loaded mapping or runtime cause. Keep all existing roots; do not
   delete/repoint successful roots or replay a completed phase.

Use the established FILE/Bash/phase capture and native monitor; no new execution
framework. Entry checks are finite operation prerequisites, not an inventory.
The old 55-plan lists and rounded transfer estimates remain historical; normal
actual copy/build reports determine this operation's effects. Unknown child
status, missing exact path or allowance mismatch is a stop, not an automatic
retry or permission to expand the action set.

**Resource disposition:** actual `4vyj` runs tar -> sqfstar, zstd level 10,
1 MiB blocks, `-mem 2048M`, with **no processors argument**. Nix `--cores 1`
does not cap this compressor's threads. Preserve the recipe/derivation; do not
patch in `-processors`, set global daemon policy or introduce a throttling
framework. The frozen resource declaration must allow sqfstar to use the local
build worker's visible processors. Treat its CPU allowance as that full visible
capacity, not one CPU or the later VM's four CPUs. Lead's existing serial
capacity/monitor admission must accept that allowance; if it cannot, stop at
the concrete resource gap rather than mislabeling the operation. A client-only
affinity setting is not a demonstrated limit on daemon-spawned builders.

Use the existing launch capacity checks with conservative provisional floors:
8 GiB MemAvailable, 8 GiB store growth headroom, 8 GiB build-temp headroom,
1 GiB evidence headroom, and a 3 GiB reserve per distinct backing filesystem.
Group the budgets when paths share a filesystem (20 GiB on one shared FS).
These are admission margins, not measured peak usage or a claim that sqfstar's
2 GiB queue setting bounds total memory. G may use a larger declared budget if
the existing held resource facts require it. Freeze the actual CPU allowance
and path grouping in PREP, with fresh capacity checks only at admitted launch.
Run no diagnostic VM concurrently in this package's provisioning phase.

Warm elapsed planning allowance is provisionally 5–20 minutes for this combined
native/assembly/compression operation, unmeasured for these final outputs;
earlier libosctl timing is not a squashfs estimate. Use five-minute checkpoints
on the original handle, not silence termination or a replacement run. Current
hook/version copies, compression and generated output sizes need actual result
accounting. No full-host CPU claim or resource-policy mutation is performed by
PREP; lead retains final resource/source/monitor admission.

After accepted fixture provisioning, G retains the existing next one-case
original mount readiness/PID/maps/read-only GDB/native-frame capture and its
serial VM resource/access/completion holds. No guest launch is automatic from
a build PASS. The same owner continues through diagnosis under that existing
brief; no new design review of settled source/native/ordinary actions is needed.
H's independently bound runner uses a different native-local output, so this
fixture is not an H prerequisite. A remains at its separate unresolved route.

H's concurrently allocated exact-c7 collection PREP remains design-consistent:
one admitted operation may inspect only that source file's type/size/hash and,
if conservative predeclared byte/capacity bounds pass, stream and verify it through
the known authenticated artifact route. Oversize/unknown identity stops before
payload transfer. No metadata-only acknowledgment cycle, exploratory cache
search, publication or guest launch is added. No such remote action is admitted
or performed by this design clarification.

### H original image retained; single capture handoff prepared

H reports sole image operation `12f32d92` PASS in receipt
`b89d58276d9be6f84d1eb5e9b032a1e7ea5eea60573598eb1cb1593a6c3fc099`
(7284 B): exact original c7 file regular/stable, COMPLETE/EOF, 420548608 B,
matching source/local SHA256
`a688d2102f7289819126402442d1d8cd524706458e57cc1dba485d6200aa25d0`,
no overflow and client joined. Lead owns acceptance; architect does not repeat
hashing or collection. On acceptance this resolves the H image-input gap, within
the explicit logical-c7/outside-store-file binding, without a NAR/import/root
claim or any implication for A's separate diagnostic build-input question.

H's frozen, unlaunched `original-capture-1.proposal.json`
(`44d2545e582512ca0424a9dbbbf53390d8b26bc73f744303f8f072c06db0d38f`,
31534 B) fits the existing capture brief: original MAIN-bound runner/runtime,
baseline stage2/image/kernel/tools and seven target strings, only the diagnostic
initrd, all ten examples and the collector loaded once. The direct-JSON default
7200 is explicitly set to original CLI timeout 900; this preserves the original
command-timeout contract, not a new whole-test deadline. Four existing host
output roots protect the actual host consumers before the single fresh serial
attempt; the raw image remains a file artifact and prior initrd roots are reused.
Owner parser/collector/compile checks do not prove guest execution or cleanup.

The packet declares grouped regular-filesystem capacity 15.5 GiB if shared,
/dev/shm 10 GiB, MemAvailable 12 GiB, four CPUs and KVM, with a provisional
2–5 minute warm estimate and normal owned teardown. Lead retains fresh source,
resource and monitor admission. No new design gate, image/hash/byte/root replay,
fixture build or G dependency is needed. Actual launch/result/completion evidence
and cleanup diagnosis remain the next milestone; all earlier failures persist.

### H cleanup correction: whole-name pattern covering OpenSSH titles

Lead accepts the actual capture `7a83f0dc...` (52768 B) and retained-binary
matching result `538e0f62...` (9424 B). The original branch executed,
`pkill -x sshd` returned 1 and the same PID/start ticks/listener sockets survived
before/after cleanup and into stage2. The actual comm was `sshd`; argv0 was the
rewritten OpenSSH listener title. The assembled BusyBox pgrep counterpart,
scoped to owned benign children, excludes that title with `-x sshd` while
matching the plain and both comm/argv contrast controls. This establishes a
sufficient selection-compatibility failure boundary for a focused correction.
It does not establish a solely-argv or solely-comm rule, internal matcher control
flow, or an exact signal-delivery explanation. No source recovery is needed to
choose and behaviorally check the corrected public regex interface.

**Sufficient implementation release:** H owns the one-line product correction
in `os/modules/system/boot/initrd-ssh.nix`:

```sh
pkill -x 'sshd(: .*)?'
```

Keep `-x` and shell quoting. The pattern accepts plain `sshd` and `sshd: `
followed by an OpenSSH title; it does not use a general `sshd.*`, full-command
`-f`, a colon-only exact pattern or a PID-management replacement. Preserve the
existing `/.keep_sshd` conditional, one pkill invocation, default signal,
postMount/switch_root order, shell flags and original status/error/suppression
semantics. Add no retry, delay, trap, `|| true`, different status handling or
cleanup service. No normal/recovery SSH options, keys, authorization or startup
behavior change. A selected process still receives the original signal; the
fix changes selection compatibility only.

The existing `tests/host-nixpkgs-2611-eval.nix` has three old command literals:
the exactly-once count, interface-flush-before-cleanup ordering, and SSH cleanup
configuration check. Update all three literals to the quoted new command,
preserving their existing count/order/configuration assertions and every other
check. Keep all ten original switch-case assertions
unchanged. No separate test framework or source-fix PREP packet is required.
H proceeds in the lead's normal source/commit window, then ordinary mandatory
review sequencing; the architect does not edit the product or own the index.

**One finite quick behavior batch:** extend the already-working owned-child,
pipe-exit/normal-join check, using the exact assembled BusyBox pgrep and owned
parent filter. Record actual observed comm/argv0 and compare exact selected PID
sets for the old and new pattern. Extra Python `-c` arguments remain an explicit
probe limit; do not describe the probe cmdline as identical to the single-title
guest cmdline. No signals, pkill invocation, live SSH scan or VM is needed.

Required positives for the new pattern are the existing plain `sshd`, exact
captured listener title, existing different-comm/argv0=`sshd` control and existing
comm=`sshd`/different-argv0 control. Add a full title such as
`sshd: root@pts/0`; the observed complete title must be selected rather than a
truncated prefix. Preserve the old pattern's known captured-title exclusion as
the regression contrast. In negative cases use nonmatching comm as well as
the candidate argv0, so a legitimate comm fallback is not mislabeled a failure:
`sshd-helper`, `sshd-auth`, `sshd-session`, `mysshd`, `sshdx`, `sshd:`,
`sshd:evil` (no separating space), and an unrelated command whose later
arguments merely mention `sshd`/the captured title must remain unselected.
Record exact query status/stdout/stderr, and pipe-exit/join every owned child.
One batch covers the related matching cases; a contrary result is a concrete
selection gap to resolve before commit, not permission for pattern guessing or
repeated guest attempts.

Other quick checks are Nix parse/format for the two changed files, shell syntax
of the resulting cleanup fragment, exact one-product-line/three-literal diff and an
unchanged keep-marker branch/order/ten-example check. Reuse the repository's
normal hooks and existing host evaluation/check entry point; do not run the
broader smoke/build merely to repeat accepted tool contents. The meaningful
behavior regression is the compiled matching batch, not a new suite of tests
that only compares strings. Preserve its compact owner receipt with the source
revision and limitations.

**Smallest faithful candidate build/runtime boundary, after quick checks,
commit/review and lead resource admission:** reuse original83ig factory/locked
inputs/CI/null configuration/boot-only tuple, retained image c7 raw artifact,
original bound runner and host tools. Evaluate the actual changed product module
through the existing `modules` argument, disabling exactly the original absolute
`83ig.../os/modules/system/boot/initrd-ssh.nix` module and importing the reviewed
tracked replacement. The owning module list imports that file as a module path;
`os/default.nix` uses normal `lib.evalModules` and accepts additional modules.
Use the absolute disable identity, since modulesPath is the primary NixOS module
directory. This is the normal one-module candidate boundary, not a copied private
module, whole-source replacement, forced option, or predicted string patch in
place of testing the actual product file. Bind that file's reviewed revision/hash
as the only product delta and retain the original factory/source guards.

The fixed validation initrd must omit the earlier `441b` diagnostic replacement.
Build only the newly emitted stage1/initrd through the already-assessed ordinary
generation/packing route, retaining required producers through provisioning and
using fresh candidate output roots. Existing source/tool/assembly evidence is
reused; unexpected input/compiler/kernel/native action stops, without a new full
fixture plan or reconstruction campaign. Require actual generated stage1 bytes
to equal retained original `miww` bytes with just the unique old cleanup command
replaced by the quoted new command. Reuse the established selective packed-script/
init-link/config verification; no unrelated archive inspection. Name the new
actual outputs; do not reuse diagnostic `rnqj`/`cvq0` identities as the fixed
product or rebuild the original image/system/seven switch targets.

Then run one fresh serial unchanged ten-example switch case with the retained
original image/runner/kernel/resources and only the fixed candidate initrd.
Keep original command timeouts, collector/completion contract, fresh disk/state
and actual logical-to-host media bindings. This acceptance run uses the actual
fixed product cleanup, without boot logging instrumentation changing its body;
the existing passive failure collector may remain scoped for evidence. Require
all ten outcomes and normal process teardown, especially the original port-2222
absence assertion. A failure remains a failure and returns to H for diagnosis;
no automatic retry, broadened pattern or weakened assertion. A passing run
validates this bounded fixture/candidate, not every recovery scenario or host
deployment. Existing keep-marker behavior is preserved by the exact guard and
source/fragment comparison; do not claim a new keep-marker guest test.

Stage1/initrd regeneration remains ordinary assessed assembly with a provisional
1–5 minute warm allowance; the original single-case estimate is 2–5 minutes,
not a changed timeout or silence kill. Use existing build and 8-GiB/four-CPU VM
capacity guards and fresh serial monitor admission. G currently owns the VM
slot: **no H build or VM is launched now**. This scheduling hold does not block
the one-line source fix, finite quick regression batch, commit or review. Lead
owns operation sequencing; no extra architect acknowledgment gate is added.

H will implement in a fresh isolated cleanup topic/worktree from the retained
exact original `0e6e` Git object, preserving the canonical df7 checkout, other
source histories and ignored runtime artifacts. This is consistent with the
lead's preallocated exclusive index/commit window after quick checks. Normal
host-port logical-history ownership, review and later integration authority
remain unchanged; no default integration or build/VM action is authorized here.

### G second-fork failure: settled consumer boundary and missing Ruby contract

Lead accepts the sole `575d0f78` runtime receipt
`a0a294b23aec617e97762f0669b37c3a48dea6883c203ef0fdf09b887d6a8253`
(56919 B). The original PID-file wait fails before the five examples. Parent
4492 waits in `wait4`/`rb_waitpid`/`proc_wait2`; child 4528 has one visible task
and waits in `__pthread_clockjoin_ex`/`rb_fork_ruby`/Ruby fork frames. Actual
Ruby `dhh4`, exporter `rg6` and native `ss4x` mappings, successful debugger
detach and normal runner/QEMU/virtiofs teardown are accepted owner evidence.
No second capture or independent receipt reconstruction is needed.

The exact retained `83ig` source supplies this bounded control-flow contract:

- `osctl-exportfs/lib/osctl/exportfs/operations/server/spawn.rb` first forks
  the namespace-setup process, completes the initial network commands, enters
  the network namespace, removes its named mount, and unshares mount/UTS/IPC/PID
  namespaces. `run_server` then calls the second `Process.fork`; only after it
  returns does the waiting parent of that second fork write the server PID.
- `libosctl/lib/libosctl/sys.rb` delegates `setns_path` and `unshare_ns` to
  `Native`; it does not supply a separate fork or timer lifecycle. The namespace
  descriptor still closes through the existing `ensure`.
- `libosctl/ext/libosctl/native.c` stops Ruby's timer thread, delays/retries the
  namespace syscall, restarts the timer thread, then returns or raises on the
  syscall result. Both wrappers use that sequence. Thus a timer-start call occurs
  after successful PID-namespace unshare and before the blocked Ruby fork.
- `os/overlays/ruby.nix` applies `os/packages/ruby/export-timer-functions.patch`.
  The patch exports existing start/stop/reset/wakeup declarations; it contains
  no implementation or supported sequencing contract for them.

The established failure is therefore the second Ruby fork not returning before
PID publication, with the original outer process waiting for its child. It is
not a currently executing iproute, setns, unshare or Fiddle call. The differing
network/mount/UTS/IPC namespaces support the completed setup. The unchanged
current PID namespace and empty `pid_for_children` readlink without errno do
not establish what happened to the new child PID namespace. One visible task
does not identify the pthread handle being joined or prove failed creation,
stale bookkeeping, a dead namespace, or a particular Ruby/kernel defect.

**Single decisive missing static contract:** the exact loaded Ruby 3.4.13
`dhh4` timer-thread stop/start/reset and fork handshake: which state/handle its
fork path joins, and the required creation, failure, reset and restart ordering
when called around namespace changes. The relevant implementation would be the
owning `rb_fork_ruby` and timer-thread definitions, with their immediately called
state transitions and effective build conditionals. A version label, exported
header, unrelated Ruby version or guessed upstream line cannot supply this
contract. G confirms it holds neither that exact implementation nor a known
local source-member binding; this is a knowledge gap, not evidence that the
source is absent locally. No new source/provider lookup is released here.

This static gap was subsequently closed by `b5fff47c...`; the sufficient source
correction boundary below supersedes this section's implementation hold. Its
runtime attribution limits and preserved consumer invariants still apply.

**Disposition:** the current evidence sufficiently identifies the failing
consumer boundary, but does not release a product lifecycle correction. In
particular, omitting/deferring timer restart, inserting reset, or replacing
`Process.fork` with a raw fork would choose unproved Ruby state semantics.
Return the one contract gap to lead instead of guessing a patch or launching
another VM, source-provider/ELF search, helper probe or metadata campaign.
G remains the implementation owner; H's source/index window is unaffected.

Once that contract is supplied, resolve the correction in the existing native
namespace/fork interface and its actual exporter caller, without a new process
management framework. Preserve Ruby's fork hooks in parent and child, intended
namespace ownership and server PID meaning, syscall/fork failure propagation,
TERM/INT forwarding, wait status, cgroup cleanup and normal teardown. No timeout
increase, retry or early/fabricated PID-file publication is an acceptable fix.
The resulting quick checks must cover the selected native state transitions
and failure restoration against that exact contract, not just mock the desired
call order. Any necessary compilation is the changed original-source native
unit with the accepted Ruby/toolchain; it does not admit a Ruby/kernel rebuild.
After the actual source correction, quick checks, commit/review and fresh lead
resource admission, reuse the established original mount consumer and all five
unchanged examples for runtime acceptance. Reuse existing fixture/input proof
within its scope; assess only dependencies changed by the eventual patch.
No build, guest, product edit or new operation is launched by this disposition.

### G sufficient correction boundary: keep PID-namespace creation inside Ruby's fork interval

**Historical source design, adoption held:** the user's subsequent instruction
rejects another Ruby patch without understanding why it is needed. The causal
brief at the end of this document supersedes release on ordering rationale alone;
preserve the implementation/evidence without adopting or publishing it.

The accepted exact-source receipt is
`b5fff47c805ffa27f2325c87416429b1925b08707cbc56b0e6563aa3c1a38b68`
(23918 B). The 22523151-byte Ruby archive has the declared flat SHA256
`d0d3bf3dd8c224a3c3b7ecd816a0f1b2cbcf4f87b5afcbdbe91d3fef177f351a`;
its owning declaration binds it to the actual `dhh4` Ruby 3.4.13. The nine
bounded members and two effective patches establish the implementation and
conditionals. Reuse that proof; no additional capture, disassembly or source
acquisition is necessary to choose the source boundary.

The source establishes two separate joins before the actual fork: timer stop,
then the exiting-thread join under the fork lock. Preserve both. Timer creation
records the current generation before unchecked `pthread_create`; the created
predicate tests that generation, stop decrements `system_working` and joins the
saved handle, and native reset is empty. Therefore reset insertion cannot fix
this state, and omission of restart leaves the next stop eligible to join again.
Also, merely getting past that next stop would leave the parent trying to
restart its timer while its child PID namespace is still changed. The Linux
PID-namespace transition affects subsequent children, while pthread creation
requires a thread in its creator's current PID namespace. The correction must
avoid that incompatible intermediate state, rather than tolerate a failed
timer creation or guess which optimized join the capture reached. Actual failed
`pthread_create`, its return value and the captured join handle remain unobserved.

**Chosen source boundary for lead's consequential scope acceptance:** add one
Linux PID-namespace fork primitive to the already patched Ruby fork machinery,
expose it through the existing libosctl native extension, and use it for the
exporter's second fork. This deliberately requires a changed Ruby package; it
cannot be represented as a native-extension-only call reorder using the current
exported timer functions. No Ruby upgrade, timer implementation rewrite, kernel
patch, global fork interposition, pthread-atfork registry, raw-fork replacement,
external launcher or new process-management framework is selected.

G owns these source interfaces after lead accepts that scope:

- The existing Ruby patch/overlay owner (`os/packages/ruby/` and
  `os/overlays/ruby.nix`): a narrowly named exported PID-namespace fork entry
  using the same internal implementation as `rb_fork_ruby`. Keep the ordinary
  entry and ordinary `Process.fork` behavior unchanged. Refactor the existing
  fork body once; do not copy a second GC/thread/signal/fork-lock implementation.
- `libosctl/ext/libosctl/native.c` and the existing Sys facade as needed:
  a specifically named `fork_pid_namespace` entry. Preserve normal Ruby
  parent-PID/child-nil and block completion/exception behavior, including the
  core fork path's GC, thread/ractor, random-state and signal handling. Reuse
  core block finishing semantics instead of hand-written child exit handling.
- `osctl-exportfs/lib/osctl/exportfs/operations/server/spawn.rb`: keep the first
  `Process.fork`, network setup and mount/UTS/IPC unshare unchanged, remove only
  `CLONE_NEWPID` from that earlier unshare, and use the new primitive exactly at
  `run_server`'s existing second-fork boundary. Keep the body, subsequent PID
  write, signals, waits and outer cleanup in their existing roles.

**Primitive contract:** save an owned close-on-exec descriptor for the caller's
existing PID namespace for children before entering the fork preparation. Run
the existing `prefork`, GC/before-fork, timer-stop, fork-lock/exiting-thread join
and child-handler preparation in their original order. Only then perform
`unshare(CLONE_NEWPID)` and the existing Ruby/libc fork. No timer start, Ruby
callback, allocation-driven Ruby execution or separate fork occurs between
successful unshare and this fork. Preserve libc atfork handling; a direct clone
or raw syscall is not equivalent.

In the child, keep the new PID namespace and run the original child fork-lock,
signal, GC/thread/ractor/generation reset and timer-start path. In the parent,
including a failed fork, restore its saved PID namespace for children with the
native syscall before the existing parent handlers and timer restart. The
parent remains in its original current PID namespace, receives the same
host-visible child PID, writes that PID at the original location, forwards CONT
to that child for TERM/INT, and waits for it. The child is PID 1 in the new PID
namespace and retains the original payload, mount setup and runit exec. Close
the saved descriptor on every completed branch. Ordinary Ruby forks remain
unchanged; this new named primitive does not redefine Process._fork dispatch.

Open failure happens before runtime suspension. Unshare failure creates no
child and unwinds the normal fork preparation before propagating the saved
syscall errno. Fork failure restores the parent's namespace and Ruby state
before applying the existing fork-error/retry behavior; do not repeat unshare
against an unrestored state. Capture errno before cleanup can overwrite it.
Parent namespace-restoration failure is a distinct fatal setup error: do not
resume Ruby with an incompatible pending namespace or publish a PID as success.
The primitive is used in the existing disposable intermediate exportfs process;
report the syscall failure and terminate that process unsuccessfully so the
already-existing outer wait/status and cgroup payload cleanup own any child.
Do not introduce a second cleanup manager or silently leave an orphan as a
successful launch. This exceptional new failure boundary must be explicit in
the implementation and tests; it is not an ordinary Ruby exception return from
a partially restored runtime.

**Checks and acceptance:** G owns the source, concise rationale beside the new
interface, affected tests, quick checks, commits and review follow-ups. Preserve
the original five mount examples. First check patch application to the exact
declared Ruby source, the shared ordinary/new fork control flow and all error
unwind paths, changed Ruby/C syntax and normal repository hooks. No new test
framework or production diagnostic hook is required. After a candidate build
is separately admitted, one bounded regression batch in owned disposable
processes must verify parent current/child-namespace continuity, child PID 1
and distinct namespace, returned host PID/wait status, block success/exception
semantics, normal thread creation and ordinary fork after the new operation,
and unshare failure without a child or stranded Ruby state. Cover fork and
restoration failures through an existing suitable test seam if available;
otherwise report their structural coverage honestly rather than inventing
runtime injection proof. No agent/runner namespace is changed by a test.

Then use one freshly admitted original mount case with all five unchanged
assertions and normal teardown. Retain the original kernel/initrd/QEMU,
resources, inputs, fixture configuration and consumer contract; bind actual
new Ruby/native/exporter outputs as intentional consequences of the reviewed
fix. The old `dhh4`/`ss4x` runtime receipt remains failing baseline evidence,
not evidence that the new build ran or that the old optimized join was a
particular timer handle. Passing acceptance must reach PID publication and
complete the five examples, not just stop hanging.

This source boundary changes the prior provisioning cost and identity scope:
Ruby itself and affected dependent packages may need compilation. That cost is
unmeasured; the old native-only or ordinary-assembly estimates do not apply.
Lead must accept the Ruby-source/package scope before G implements it, and
later admit the exact resulting build/resource set and monitor. A normal plan
of those changed targets can establish that necessary cost at that stage;
there is no current confidence-only plan or full graph campaign. No compiler
toolchain or kernel build, provider substitution, build or guest is admitted
by this brief. H's completed source/index window and independent review remain
unaffected. This is one complete correction package, not a series of per-leaf
preparations or a request for another unchanged failure capture.

### G Ruby capability and supported package-consumer compatibility

Lead accepted the consequential Ruby/native/exporter source scope under
`ebc828d8`; G owns the isolated original0e6 worktree and normal quick-check,
commit and review package. Build/VM and their cost remain separate admissions.
The following is necessary compatibility clarification within that package,
not a new diagnostic or implementation gate.

Original `os/overlays/osctl.nix` passes `self.ruby_vpsadminos` into the packaged
exporter and other packaged applications. `os/packages/osctl-exportfs/default.nix`
passes that same Ruby to its bundle. The default/root and test-runner development
shells also select `ruby_vpsadminos`. However, the named `osctl-exportfs` and
`libosctl` development shells in `nix/flake/dev-shells.nix` currently select plain
Ruby. Their common helper bootstraps Bundler with explicit `pkgs.ruby` and reuses
`/tmp/dev-ruby-gems`. Original libosctl extconf has no feature probes, and the
gem's Ruby-version constraint does not identify downstream exported capabilities.

Do not add an unconditional reference to the new exported entry in every
libosctl build. Use mkmf's normal link/feature detection for that exact entry and
conditionally compile/register the new optional native operation. A source build
against a Ruby without the new entry must not gain an undefined-symbol load
failure just because unrelated consumers require libosctl. Keep the existing
timer requirements and behavior unchanged; this is not a retroactive claim that
every existing namespace operation worked on arbitrary upstream Ruby. Do not
guess support from a version string, silently use raw fork, or fall back to the
known-incompatible stop/unshare/start path.

The Sys/exporter boundary must report unavailable PID-namespace-fork capability
clearly before the exporter's cgroup/network/namespace setup side effects. Keep
the check specific to this operation; unrelated libosctl functions remain usable
within their existing requirements. Registering the optional native method only
when its link probe succeeds lets an ordinary method-capability check express
the boundary without a new loader, dlsym registry or feature-management framework.
The error should identify the required vpsAdminOS Ruby capability and the normal
supported package/development environment. Exact user-facing wording remains
part of the implementation's normal prose review.

The production/exporter package must keep the updated `ruby_vpsadminos` bound to
both the native build and runtime; a generic Ruby dependency or minimum version
alone is insufficient. New extension binaries are built for their selected
Ruby. Do not claim that a binary built against the new private entry can be
loaded into an older Ruby solely because the upstream ABI version is the same.
Immutable Nix package/runtime bindings are the normal compatibility mechanism;
roll back the complete package/generation together. No shared on-disk state,
protocol, kernel or simultaneous fleet upgrade is introduced.

G additionally owns the minimal necessary companion edit in
`nix/flake/dev-shells.nix`: the named exporter shell must select the patched Ruby,
and the existing helper must bootstrap/invoke Bundler with that selected Ruby.
Keep other shells' defaults unchanged. A small optional Ruby argument to the
existing helper is sufficient; do not make a parallel shell/workflow. The
exporter must not reuse extensions or a Bundler shebang from the old shared
plain-Ruby gem directory. Use a separate ordinary gem directory keyed by its
selected immutable Ruby output, through a small helper parameter if needed;
do not remove or rewrite the existing shared directory. Explicitly invoking the
selected Ruby for Bundler avoids reliance on an old script shebang. This is a
bounded caller-specific environment fix, not a general gem-cache migration.
The generic libosctl shell may retain its current Ruby: absence of the optional
new capability must be represented honestly there. Full new-operation checks
use the patched package or the existing patched root development environment.

Required compatibility checks are source/parse checks of the explicit production
and named-shell Ruby bindings and feature-probe guards, then actual extension
load/capability behavior with and without the new entry when those compiled
checks are admitted. The unavailable-capability path must fail before exporter
setup side effects; the available path must select the new primitive. An absent
capability is neither a passing PID-namespace test nor permission to skip the
eventual patched-runtime acceptance. Keep syntax/static/old-runtime evidence
distinct from execution with the not-yet-built candidate Ruby. This clarification
does not launch a shell, gem installation, Nix evaluation, compilation or guest.

### H fixed candidate composition: preserve ordering before provisioning

The sole `33b805ed` candidate evaluation failed its exact merged-text delta
assertion. The owner reports all other named checks true, including unique old/
new commands, context, tuple, absence of instrumentation and changed candidate
stage1/initrd identities. It emitted no producer pairs or root proofs. The
actual merged commands were not emitted before the assertion, so the precise
text difference and suspected flush/SSH reorder remain unobserved. Preserve
this failed result and its 142332-ms eval/142334-ms reported aggregate labels.
It does not invalidate the reviewed one-line product fix or authorize weakening
its validation. No product amendment or whole fixture rebuild is selected.

The original factory's `os/default.nix` has a private `baseModules` and appends
the public extra `modules`. `module-list.nix` places the SSH module between the
NixOS and OS module lists. Exact pinned `dyja.../lib/modules.nix` filters disabled
keys, deduplicates with genericClosure and reverses the collected modules for
merge. Disabling the original and importing the reviewed file later therefore
does not preserve its original position. Importing another entire base list or
changing `_file`/`key` is not an established same-slot replacement and is not
selected. A factory override or duplicate evaluator is unnecessary.

**One decisive diagnostic readout, for lead admission within H's current
package:** retain the current failed candidate composition and obtain a finite
lazy projection of these five option leaves in the original and candidate:
`boot.initrd.postMountCommands`, `boot.initrd.extraUtilsCommands`,
`boot.initrd.extraUtilsCommandsTest`, `boot.initrd.network.postCommands` and
`boot.initrd.network.ssh.extraConfig`. Include exact merged strings and contexts
and each option's normal `definitionsWithLocations` in returned order (file,
text and context; report priority/order only if actually supplied). Bind the
original and reviewed module identities and their once-only contributions.
Reuse the held original postMount record; force only missing original values,
not the complete original fixture stdout or launch/output projections.

Emit these data before any equality assertion so a mismatch remains diagnosable
in the same result. Do not select stage1/initrd derivations or outputs, toplevel,
squashfs or seven target closures. Use the existing bounded evaluator/capture
interface in its ordinary read-only mode: no repair, roots, acquisition, build,
guest, changed product or new diagnostic framework. Original and candidate
comparison is one finite batch covering all affected contributions, not five
serial checks. The previous roughly142-second evaluation is an observed cost,
not a duration guarantee for this smaller projection; use normal lead monitor
admission if its duration is uncertain. This brief itself launches nothing.

Once that readout establishes actual definition ordering, the acceptable
correction is a small normal module-composition/order adapter around the actual
reviewed module if required. Preserve its condition, existing mkBefore semantics
and all five real contributions. Choose ordering from the observed original
position; do not assume one blanket mkAfter/priority fits every leaf. Require
all five complete merged texts and contexts to equal the original, with only
the unique cleanup command replacement permitted in postMountCommands. Do not
replace/patch merged strings, force expected option bodies, weaken guards or
test a privately copied module. The exact adapter is settled from this readout
before another provisioning evaluation; the present data cannot justify its
literal priorities. The existing actual fixed-byte and unchanged ten-example
acceptance boundaries then continue. H retains ownership and lead retains
serial resource/admission authority; G's source work is independent.

### H settled two-leaf ordering adapter and early acceptance gate

The sole `c5f37ca3` data-only readout now supplies the missing ordering, retained
in `fixed-composition-1.observations.json`. H reports exactly two reordered
leaves, equal contexts and once-only owning contributions. extraUtilsCommands
was network then SSH and became SSH then network. postMountCommands was PID
assertion at 500, network flush at default order, then SSH cleanup at default
order; the candidate moved SSH ahead of the network flush. Its SSH text differs
only by the reviewed command. extraUtilsCommandsTest and network.postCommands
each contain one unchanged SSH contribution. ssh.extraConfig remains SSH at
500 followed by the case PidFile at default order. No other default-definition
priority metadata was supplied. The pinned module library defines default order
1000, sorts increasing priorities, and provides normal `mkOrder`.

**Sufficient current-package PREP release:** wrap only the actual reviewed
module's extraUtilsCommands and postMountCommands contributions with
`lib.mkOrder 1001`. Leave the other three contributions untouched. This puts
network 1000 before SSH 1001 in both affected leaves and retains the PID 500
assertion first. Preserve the existing SSH extraConfig mkBefore 500 object.
Do not use blanket mkAfter, change product source, repeat the readout, or rebuild
the original baseline to choose this already-established order.

The adapter applies the reviewed module once, using an explicit normal module
function signature `{ config, lib, pkgs, ... }@args` so the module system resolves
all of that module's required arguments, including pkgs. Import and apply the
actual tracked file as `m = import productModule args`. Preserve the returned
module attributes and transform its config with the pinned existing helper at
its actual exported path, `lib.modules.mapDefinitionValue`. This preserves the
outer mkIf condition and other definition properties without a custom property
walker; the reviewed module has the already-guarded outer mkIf shape.

**Correction after `68e3222f`:** the prior brief incorrectly called
`lib.mapDefinitionValue` available through the effective library. The sole
evaluation failed at that missing attribute in 699 ms, before the five-leaf
gate or output identities; no roots/build/VM followed. The source helper exists
in the modules namespace, but the pinned `lib/default.nix` does not re-export it
at the flat `lib` path used by the adapter. That distinction was missed in the
earlier source inspection. The same export list does include `mkIf`, `mkOrder`
and `setDefaultModuleLocation`, and exposes `modules = callLibs ./modules.nix`.
Thus `lib.modules.mapDefinitionValue` is the smallest supported correction.
Actual mkIf constructs exactly `_type = "if"`, `condition` and `content`; the
existing helper copies its condition and maps only its content. Preserve the
adapter's existing envelope/content checks; the later fixed-point correction
below changes when they are forced, not what they require. No custom property
walker or helper implementation is needed.

The content transformation remains limited to:

```nix
adjust = c:
  let
    # shapeChecks is the existing complete envelope/content/property predicate,
    # reading unmodified m and c; it is not forced while constructing attributes.
    checked = value:
      assert lib.assertMsg (shapeChecks m c) "H reviewed SSH module shape changed";
      value;
  in c // {
    boot = c.boot // {
      initrd = c.boot.initrd // {
        extraUtilsCommands = lib.mkOrder 1001 (checked c.boot.initrd.extraUtilsCommands);
        postMountCommands = lib.mkOrder 1001 (checked c.boot.initrd.postMountCommands);
      };
    };
  };
# Return the actual module, preserving its condition and other attributes:
m // { config = lib.modules.mapDefinitionValue adjust m.config; }
```

This changes definition ordering, not any command body or merged option value.
The actual reviewed file hash and its observed two plain-string contributions
remain prerequisites. An unexpected module shape stops instead of generalizing
the adapter. Do not separately import productModule in addition to the adapter.
Keep disabledModules bound to the exact original absolute module path.

Use the supported
`lib.setDefaultModuleLocation (toString productModule) adapter` for attribution
when placing this adapter in the normal extra-module wrapper. It records the
source of the supplied contributions; it is not same-slot/key replacement proof
and does not claim the product file itself contains the adapter's mkOrder calls.
Bind the adapter source/hash separately in the existing operation packet. No key
alias, duplicate base list, module-factory override or private product copy is
needed.

**Early full-five gate:** compare all candidate merged strings and contexts to
the retained diagnostic original records. Four leaves must be completely equal;
postMountCommands must equal the unique old-command-to-reviewed-command
replacement, with equal context. Also preserve once-only contributions, the
observed network-before-SSH/PID ordering, unique command counts, tuple, original
launch/resources/scripts and all seven target invariants. Definition priority
metadata intentionally changes only on the two adapted leaves; do not require
its byte equality to the original default-order records or fabricate missing
original priority fields.

Emit a bounded five-leaf mismatch/readout before its assertion. That gate must
be a strict dependency of any candidate stage1/initrd identity or outer check
that forces those identities, not merely a sibling lazy attribute. In the
existing observer mechanism, force the actual machine kernelParams observation
far enough to complete this gate before any initrdChanged/pair projection; the
apply still returns the original params unchanged. Only a passing gate permits
the existing stage1/initrd envelope and metadata-retention phases. No string
patching or option apply is used to produce candidate command bodies.

H may freeze the corrected metadata/retention source using the established
mechanism, then continue its assessed assembly, selective actual fixed-byte
checks and original ten-example acceptance after lead admission. Reuse the
retained original and diagnostic readouts rather than evaluating the baseline
again. The previous failed candidate remains failed; this adapter and its
eventual actual output identities are new candidate evidence. No target
evaluation, root, build or guest is launched by this clarification, and no new
architect acknowledgment gate is added.

For this helper correction, H first runs one focused pure read-only adapter/lib
check within the current package, before freezing another target invocation.
Use the exact pinned library and the actual adapter/reviewed module with
minimal non-derivation arguments, not a copied module body or whole machine
evaluation. Check the three flat helper exports and the actual nested
`lib.modules.mapDefinitionValue` export together, the exact
mkIf envelope, preserved condition (including an enabled/disabled pair), both
1001 wrappers with unchanged content, and the other three untouched definitions
including extraConfig's 500 wrapper. Distinguish this pure interface check from
the later actual merged text/context and generated-output acceptance. Existing
source/hash/shape guards and early full-five strict dependency stay unchanged.
No additional baseline readout, property framework, target evaluation, repair,
root, build or guest is part of this quick correction check.

For that pure check, the pinned flat library does export
`applyModuleArgsIfFunction`; its actual signature is `key: f: args@{config,...}`.
It resolves each declared function argument from the explicit args first and
then `config._module.args`. H may use it with complete sentinel config/pkgs to
exercise the actual adapter signature, including the pkgs fallback, without a
machine evalModules call or derivation construction. Keep failed fixed-order-1/
fixed-initrd-2 artifacts immutable and bind the corrected helper namespace in
fresh fixed-order-2/fixed-initrd-3 source/channel/root names. Static parser success
alone does not establish that the actual helper export resolves; the focused
pure check covers the failure that the earlier static check missed.

### H module fixed-point correction after ce209cab

The focused pure function check passed the helper/argument and enabled/disabled
shape contract, but did not exercise module collection against a recursive
config. The sole `ce209cab` target attempt then failed before any five-leaf gate,
output identity or root: `_module.freeformType`, module argument `config`, and
infinite recursion under the early machine.kernelParams force. Preserve that
failure independently from `68e3222f`; no build/VM followed. The pure check was
useful within its scope, not proof of actual evalModules fixed-point behavior.

The pinned module source gives a concrete forcing path: mergeModules pushes
down mkIf properties and must inspect the content's attribute shape to collect
definitions. Current adapter2 starts `adjust` with an assertion that includes
`isString` on package/config-derived extraUtilsCommands/Test and
network.postCommands. Evaluating a string requires its interpolations, including
pkgs and sshdConfig obtained through config. The ordinary module arguments are
resolved through the same config being assembled, whose freeformType selection
depends on collected definitions. Thus these eager checks introduce a recursive
dependency. The truncated target trace does not identify which individual
predicate was first; do not claim that detail without the focused reproduction.

**Complete related correction:** module construction, imports, keys, attribution
and `adjust` must perform only lazy structural updates. Move all existing eager
envelope/content/property assertion predicates together into a shared checked
value thunk, placed **inside the content of each of the two mkOrder1001 objects**,
as illustrated above. Do not put an assertion around the module, config, adjust
return value or the order object itself. Do not inspect merged candidate values
from this predicate; it reads only the captured unmodified module/contributions.
Keep the actual reviewed module import once, unchanged mkIf condition and
unchanged other-three/mkBefore500 objects. Source/hash checks independent of
config may remain outside this construction. No new module option, imports
condition, specialArgs bypass or property framework is needed.

This retains every shape/content requirement but delays forcing until a selected
string value is merged after collection. The strict early five-leaf observer
demands both checked payloads before any stage1/initrd identity, and still emits
comparison data before its assertion. Do not weaken or remove this gate, nor
move it into option-definition collection. An enabled malformed contribution
must fail before output identity acceptance. A disabled mkIf must not force its
inactive package/string payload merely to enumerate the module.

H owns one focused pure read-only **actual pinned evalModules** batch using the
actual frozen adapter/product and normal location/import wrapper, minimal normal
option declarations, and sentinel non-derivation package/config values. Reproduce
adapter2's failure and verify the corrected adapter in the same fixture. Provide
config/enable values as module definitions and pkgs via `_module.args`; do not
supply a preassembled complete config or specialArgs.pkgs/config that bypasses
the failing recursive boundary. Cover enabled and disabled configurations, both
1001 payloads, unchanged other-three and500 content, and the five-leaf ordering/
contexts with an early kernelParams-style gate. Reuse earlier helper-export
evidence; do not rerun an unrelated twenty-helper inventory.

If the frozen adapter does not reproduce in this small fixture, report that
specific limit and refine the same fixed-point test before attributing the target
failure. A focused pure trace is within this interface diagnosis; another target
attempt is not the discovery method. This batch uses no whole host/factory,
derivations, target outputs, source body copy or new test framework. After a
passing module-level check, H freezes the fresh corrected candidate using the
existing capture/retention mechanism and reports evidence for lead admission.
The architect runs no target operation, and no new acknowledgment gate is added.

### G changed-package retention inside the combined compile/check operation

Lead's latest clarification supersedes the undelivered metadata-only c20a4a74
route. G freezes this prerequisite **inside its existing combined operation**;
there is no separate retention campaign or approval between successful phases.
The accepted action scope is 17 builders (one Ruby, three native gems, eight
noncompiling gems, five helper/wrapper actions), 35 named substitutions and
42 selected immediate external input records. Reuse that assessment unchanged.

The literal later ENOENT for Ruby
`/nix/store/3il2wlny9bq2db109aj5n65py1k2psyl-ruby-3.4.13.drv`
does not invalidate its earlier accepted 7977 bytes/SHA256
`743742d490d34f94a8a0e0473ca84ce152fb005130656b8e0f1e76d379596eaa`.
No disappearance cause or other absence is inferred. Before costly work,
check only the frozen 17 producer/42 selected-input records. Any existing
identity/type/hash mismatch stops. Any missing required record permits one
normal metadata repair; all-match skips it explicitly. No PREP presence campaign.

Use SAME `g-pidns-2.plan.nix`, SHA256
`112edc2bc19197d4fb7dd0392939694e7fc11be8866b3235cb56bdda6cd4e43d`,
source `632f3b29429540082c593e5191e337f098d8361a`, original cwd/input/environment
hash guards and unchanged constructor. The installed modern command is
`/nix/store/si1hl3j5nr6kp2b9ng8w8ilaz9g7a6xp-nix-2.34.9/bin/nix` with:

```text
eval --json --repair --impure --offline
--no-update-lock-file --no-write-lock-file --max-jobs 0 --cores 1
--option builders "" --option fallback false --option substitute false
--option allow-import-from-derivation false --option eval-cache false
--file <unchanged absolute g-pidns-2.plan.nix>
--apply 'builtins.map (d: { drvPath = d.drvPath; outputs = { out = d.outPath; }; })'
```

This projects the original expression's TWO top-level results, Ruby3il2->iig6
and outer exporter3pgx->3vna; it is not another dry-plan or a changed factory.
Require stdout semantic equality to accepted `finalJSON` and exactly one complete
`G_PIDNS_COST_PACKAGES` trace equal to the accepted Ruby/native8f38->dm957/inner
appwqli->km5 record. Do not compare/recreate old dry-plan build/fetch text. No
manual .drv reconstruction, alternate source/provider or `--read-write-mode`.
Then require all frozen17/42 metadata hashes and normal local no-substitution
output declarations for the two top-level pairs plus the native pair.

Create two fresh ordinary direct metadata roots under the established public
`/nix/var/nix/gcroots/per-user/aither` directory, using the exact producers from
accepted finalJSON:

- `2026-12-01-vpsadminos-nixpkgs-2611-G-pidns-ruby-3il2-1` -> Ruby3il2 producer.
- `2026-12-01-vpsadminos-nixpkgs-2611-G-pidns-exportfs-3pgx-1` -> outer3pgx producer.

Reuse the supplied directory/normal-daemon fact. Names are proposed, not a
freshness claim. Require no collision/overwrite, literal arrows and normal
per-path root recognition. Bind native/inner dependency retention through the
existing recorded producer reference chain and normal root results; inspect only
these named paths, not a new graph inventory. No separate transitive roots,
`.gems`-only registration, auto-registry write, output-realisation substitute
for metadata rooting or GC-policy change. Required metadata must remain usable
at the final pre-build gate. Source/output/old-fixture roots stay intact.

Keep the existing cheap owned namespace-access prerequisite and resource guards
in the same frozen combined operation. Successful metadata identity/retention
phases continue directly to its 35 named substitutions, 17 assessed builds,
output roots, available/unavailable native checks and four owned-process cases;
no new approval between those predeclared successful phases. The later original
five-example VM case remains separate. Lead has accepted the proposed 8-GiB RAM,
28-GiB shared-filesystem allowance, full worker-visible CPU caveat and provisional
30–120-minute compilation basis for finalization; these are not measured peaks
or a hard CPU cap from jobs1/cores1. Added metadata work uses the same ordinary
monitor/capture mechanism, not another watcher or evidence framework.

Missing/mismatched data after the one repair, failed declaration/root proof,
unavailable frozen inputs, unexpected builder/copy, trust/resource failure or
any failed phase stops before later costly work. Preserve partial writes, roots,
normal-query warnings and incidental stale-auto-link effects; no retry/cleanup
or cause inference. Metadata persistence may write referenced producers; two
roots do not imply two store writes or realized-output availability. G owns the
complete final source/argv/hash/root/stop binding for lead's one actual operation
admission. Source/index stay closed at632f. This brief launches nothing; H's
focused fixed-point checks remain independent.

**G phase-order correction after a3f:** the failed launch stopped in the initial
frozen-input guard, before capacity, any Nix child, repair or roots. Subsequent
single literal lstat establishes ENOENT for
`/nix/store/k3rhcahdwgh6ss5r9j1rggg9bvlza88x-lspi8ivkgq3pc6597bz6qcgv1qbh7g51-source`.
It is the accepted native/exporter inputSource derived from local immutable632f;
the Ruby producer also names
`/nix/store/mcjq8imj3s69c0h1ckj1f7g675b7ggam-fork-pid-namespace.patch`.
The owning helper sets `src = repoPath`, supplied as `../../.` by the overlay;
normal Nix path coercion materializes that local source. No explicit
builtins.path/filter/cleanSource implementation is claimed.

G may make this existing single-repair prerequisite phase-aware. First require
the exact local Git revision, expression, original pinned evaluation inputs,
local source-member hashes and all executable/capture guards independently of
these two derived paths. Keep unavailable unrelated inputs as stops. Then inspect
only the named derived source root/four already-bound members and patch alongside
the existing metadata records. An existing wrong type, symlink or hash mismatch
stops before repair. If the source root is present, a missing required member
is an existing incomplete-source mismatch, not permission to repair arbitrary
contents. A missing whole k3r root or missing mcjq file may trigger the SAME one
conditional eval even if all .drv records happen to be present. No new source
factory, manual copy, provider lookup, network acquisition or .drv reconstruction.

Normal evaluation may materialize these exact local path inputs as well as forced
metadata; that bounded store effect is now explicit. After its single attempt,
require exact restored directory/member types and all four member hashes, the
exact mcjq patch hash, complete accepted stdout/trace identities and all17/42
metadata hashes before root/provisioning continuation. Same source does not
guarantee restoration: failure to recover the exact paths stops without replay
or fallback. The existing two recognized producer roots retain their recorded
inputSources through normal references; verify the frozen chain and post-root
usability rather than adding a source-root framework. Strict entry checks remain
strict for true evaluation prerequisites; derived-path checks become conditional
before repair and unconditional afterward, including later reuse checks.

Freeze fresh revision2 operation channels and preserve failed revision1. Check
the narrow phase logic as one local batch: missing either derived root triggers
one repair, all-present matches skip, present mismatches stop, and any missing/
mismatched post-repair input prevents roots/costly work. No live target probes
are needed for that logic check. All17/35 build/fetch/resource/compiled-check
limits and one combined-operation admission remain unchanged; no new
acknowledgment gate or separate retention campaign is introduced.

**K verification-route clarification:** the owner's current workflow inspection
establishes that five-producer capture and the 24-row development qualification
can execute without MAIN-job success or adopting H/G changes. That is execution
independence, not complete K/final-port acceptance. The existing K brief still
requires the retained-target ordinary overlay batch with its complete eligible/
excluded inventory and the same final plan/capture evidence. CI tags alone do
not establish affected-row eligibility: the make-test sentinel/configuration
guards still apply. In particular, osctl/nfs-cancellation forces the stable
kernel and disables livepatch loading; it is not claimed to be an affected
ordinary row without the emitted inventory. Exportfs/mount uses ordinary
with-tank without a fixture override and shares G's path; tracing-tools and
switch-to-configuration are CI-tagged direct tests. These source facts do not
replace the actual inventory or prove current outcomes. Earlier MAIN failures
are not waived by dedicated qualification, and ordinary/MAIN success is not
transferred to 9f1 or predicted. A 9f1 campaign may
be accepted within its exact source/realization scope, but sourceRevision-bearing
capture/plan/row receipts cannot simply be relabeled after H/G/A composition.
Reuse only where the existing identity/input/equivalence contract actually
supports it; do not infer either automatic transfer or a necessary full rebuild.
No existing brief supplies a separate-lineage exemption for the whole acceptance.
Batching the final composition is therefore a scheduling/cost choice, not a
producer-design dependency. Lead chooses that timing and the exact-lease update
versus fresh named ref after the reported non-fast-forward publication boundary;
this clarification starts no push, workflow or verification campaign.

### Final G/H/K composition: sufficient planning brief, execution held

Lead will name one implementing owner, isolated worktree/ref and exclusive
source/index/history window after the actual prerequisites. This section
authorizes planning only. Preserve canonical df7, original0e6, all G/H/K refs,
dated backups, source worktrees and ignored runtime evidence. No current ref,
index, source, publication or running G operation changes follow from this brief.
Use the existing owner records/review packet; no new dossier or verifier system.

**Frozen candidate inputs:** common base
`8cab9a6003b2d039d35f37d7bfd17f3433802eda`, original series head
`0e6e749b07f6541762d82bae1e77d48bc2beb458`; G head
`632f3b29429540082c593e5191e337f098d8361a`/tree
`39a14641fc240c235c0282bcc6dae1374c288afb`; H head
`ef876dd47615fcfbae2c8a84057d29283e3c3058`/tree
`b67462ef1b9d0aa1ab27abe075000926bdf2b902`; K head
`9f1aa1b4e17850c757eec30640c13f1aa850a9ae`/tree
`a63131c08c44681b01c444a26a462384ca581d5b`. Reuse their accepted source/history
and affected-review receipts. H additionally has accepted packed fixed bytes,
all ten original examples and normal teardown; those are bounded-fixture proof,
not a combined-source claim. G32b50c21 is running with no verdict at this brief;
its owner must reconcile the result and confirm source stability before its
delta is frozen for composition. Failed verification requiring a source change
returns to G before replay. A remains unresolved: no A fix/delta is invented,
and publication authority does not follow from elapsed time or this composition.

**Overlap and logical history:** the exact original0e6-to-head path deltas are
G12/H2/K9, pairwise disjoint (one bounded Git name comparison, no broad re-review).
The overlap is logical ownership: G and H both revise the first host-port owner.
Compose one host owner from G's `712f4ab9` v6 plus H's exact two-path cleanup
delta. Advance that owner to **v7**, retaining v1–v3, adding H's actual v4 entry,
then G's actual v5/v6 entries and a truthful v7 composition entry. Rewrite the
current message to describe both changes; its old statement that G excludes H
must not survive as a claim about the final patch. Preserve authorship/credits,
technical invariants and validation limits. Do not retain both competing host
owners or append a cleanup/fixup commit.

The original guest-port owner `a44635d8` remains independent and unchanged.
Use K's reviewed `39eac692` Linux/preparation v5 owner as the third logical patch;
it is a pure transplant, so retain v5, complete message and provenance. The
development-version, subject-only generated gem update, source-gem documentation
and independent direct-JSON baseline correction remain their four original
successors with unchanged relative patches/messages/authors/author dates. New
transplant commit IDs/dates are recorded honestly. Keep one primary dependency
update and one generated update stream, upstream Puma baseline content, and no
migrations. Do not target a new commit count; these seven existing owners already
describe the required behavior without repair stages.

**Shortest execution sequence once released:** start from an isolated exact
K9f1 series, prove its initial head/tree and retained original mapping, then fold
the disjoint G/H deltas into the first logical owner and replay the remaining
owners in their existing dependency order. A history-only rehearsal, if needed,
must equal its chosen input tree before intentional source union; do not rebuild
unrelated histories. Back up the exact rewritten range first, keep normal hooks,
and never touch canonical/shared indexes. Any unexpected content conflict,
overlapping new delta, changed base or missing source identity stops for the
owning implementer/architect and lead; do not resolve with whole-file ours/theirs,
dependency regeneration or a guessed A change. The present expected source merge
has no conflicting paths.

Acceptance from the implementing owner is exact final-tree union relative to
original0e6: every G path/blob/mode equals G632f, both H paths equal Hef876, every
K path equals K9f1, and every other blob/mode equals original0e6. Preserve root
lock, kernel selectors, payload/ordinal data, original five mount and ten switch
assertions and all unrelated inputs. Compare each rewritten owner/range using
normal Git diff/range-diff and stable patch evidence: host differs only by the
accepted H+G union/message chronology; K and all other owners preserve their
accepted relative content. Record old/new base/head/owner mapping, final tree,
clean index/worktree, hook results and no-migration/single-update-stream
conclusions in the existing records. No synthetic merged-ancestry claim for
old nonancestor heads; retain their exact provenance and equivalence evidence.

**Checks/review/publication:** after the final committed source, run normal
hooks and the affected quick entry points together: host assertions, G facade/
caller and patch syntax/application checks, and K selector/normalization/
inspection checks, reusing unchanged exact results where their declared source
and input contract permits. Do not compile Ruby/kernel or launch a VM merely
to validate a history transplant. The independent reviewer receives the complete
base-to-final series, union diff and existing owner reviews, with the combined
host message/history and interactions as the affected review boundary. Require
an explicit complete-history, no-obsolete-stages and no-migration conclusion;
do not repeat unrelated completed lanes. Review and quick checks precede new
long integration work.

After G source stability and lead's final A/publication disposition, use one
bounded final committed-source producer/input binding to identify what changed:
G Ruby/native/inner/outer package inputs, H actual stage1/initrd/module and runtime
consumer bindings, and K's five producers/target/preparation/plan identities.
Source paths in derivations and sourceRevision in plans may change even when
file deltas are disjoint. Reuse earlier compile/byte/runtime evidence only for
its proven exact inputs and consumer scope; do not relabel old outcomes as final
head tests or infer equality from a Git tree/patch alone. Changed identities get
the existing affected checks, not an automatic entire repeat campaign. H's
bounded all10 result and G's eventual owned-process result stay valuable without
pretending they establish the final combined guest. G's original five-example
runtime obligation remains real; final MAIN may satisfy it only through the
same assertions and actual final-source consumer evidence, not by promise.

Lead selects the final feature ref and exact-lease update versus new named ref;
the currently published topic0e6 is not a fast-forward target for folded history.
Fresh publication/base checks and any material upstream movement retain the
normal procedure; no push is authorized here. One normal final-source MAIN plus
K CI wave is preferred once prerequisites are stable. K uses the existing
stop-first five-producer capture, verified closure and full24 development-row
campaign, plus actual affected eligible/excluded ordinary inventory and execution.
MAIN and K success, final sourceRevision bindings and any remaining A results
must be observed; no eligibility guess or automatic transfer from earlier
lineages. Development aging remains distinct from release/rollout qualification.
If A is safely parked, lead may release source composition independently, but
must retain its open readiness/possible later-source boundary and reassess the
affected final head if A later changes source. No whole-port readiness, default
integration, deployment or lifecycle permission is implied.

### G same-version clarification: mechanism corrected, exposure trigger unknown

The bounded comparison is base `8cab9a6003b2d039d35f37d7bfd17f3433802eda`
against original tested `0e6e749b07f6541762d82bae1e77d48bc2beb458`.
Their primary nixpkgs pins differ: 26.05 `9aa1957a97793db1ac0df0b9f6a9d1da286a24f9`
versus 26.11 `3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495`.
The local Ruby overlay, timer-export patch, native namespace wrapper, exporter
Spawn implementation, osctl overlay and exporter package definition are byte
equal across those revisions. Both select `ruby_3_4` through `ruby_vpsadminos`
and bind that Ruby to the exporter and its bundle. This establishes unchanged
local selection and lifecycle code, not identical configured package inputs.

The retained 26.11 declaration and runtime bind `dhh4` to Ruby 3.4.13, upstream
archive SHA256 `d0d3bf3dd8c224a3c3b7ecd816a0f1b2cbcf4f87b5afcbdbe91d3fef177f351a`,
the libdir packaging patch and existing timer-symbol visibility patch. Its
effective backend is pthread on x86_64 Linux, with working fork/eventfd/epoll;
shared/pthread/JIT/YJIT/docs are enabled, baseruby/dtrace/jemalloc disabled,
and CFLAGS is `-O3` (binding `e288dcfd`, source contract `b5fff47c`). Candidate
`iig6` is also 3.4.13. Both are current 26.11 realizations: the negative-capability
check's “old Ruby” means unpatched `dhh4`, never the 26.05 baseline. No exact
26.05 configured exporter/Ruby realization or owning package-source path is
retained in G's supplied evidence. The bounded public-source read below now
settles its selected upstream version/hash; the old configured runtime,
effective build flags/backend and libc/toolchain comparison remain unestablished.
The lock alone cannot supply those realized facts. No version-bump or
compiler/libc/timing cause follows from the static version difference.

**Exact public-source follow-through:** four successful read-only HTTPS reads
of the two pinned `pkgs/development/interpreters/ruby/default.nix` files and
their `ruby-version.nix` helpers establish different patch releases:

| Pinned owning definition | `ruby_3_4` version | Declared source SHA256 (hex decoded from SRI) |
| --- | --- | --- |
| [26.05, 9aa1957a97793db1ac0df0b9f6a9d1da286a24f9](https://raw.githubusercontent.com/NixOS/nixpkgs/9aa1957a97793db1ac0df0b9f6a9d1da286a24f9/pkgs/development/interpreters/ruby/default.nix) | 3.4.12 | `5e5d85ad93b0adcccbad47733680f4892bd0078e3342437f7babce01c1872479` |
| [26.11, 3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495](https://raw.githubusercontent.com/NixOS/nixpkgs/3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495/pkgs/development/interpreters/ruby/default.nix) | 3.4.13 | `d0d3bf3dd8c224a3c3b7ecd816a0f1b2cbcf4f87b5afcbdbe91d3fef177f351a` |

The literals are respectively `rubyVersion "3" "4" "12" ""` with
`sha256-Xl2FrZOwrczLrUdzNoD0iSvQB44zQkN/e6vOAcGHJHk=`, and
`rubyVersion "3" "4" "13" ""` with
`sha256-0NO/PdjCJKPDt+zYFqDxssvPT4e1r8vb6R0/7xd/NRo=`.
Both [`9aa` helper](https://raw.githubusercontent.com/NixOS/nixpkgs/9aa1957a97793db1ac0df0b9f6a9d1da286a24f9/pkgs/development/interpreters/ruby/ruby-version.nix)
and [`3fdd` helper](https://raw.githubusercontent.com/NixOS/nixpkgs/3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495/pkgs/development/interpreters/ruby/ruby-version.nix)
render empty-tail versions as major.minor.tiny. The package's source URL is
`https://cache.ruby-lang.org/pub/ruby/3.4/ruby-<version>.tar.gz` with the declared
hash. Thus the unchanged exporter selector picks the same Ruby 3.4 series,
but not the same patch release or upstream archive at these exact pins. These
are package-definition facts; no old archive, runtime, Nix evaluation or build
was acquired or executed, and the 3.4.12-to-3.4.13 change is not a proved cause.

Observed failure remains the second Ruby fork not returning before PID-file
publication, with the parent in wait4 and the child in pthread_join under
rb_fork_ruby (`a0a294b2`). The actual pthread_create return, saved handle and
which of the two pre-fork joins was active were not captured. The exact source
supports the failed-create/stale-handle hypothesis but does not prove that
dynamic attribution. Classify this as a namespace/fork mechanism correction
whose exposure trigger is unknown, not a proved 26.11 regression caused by a
specific changed input. The older shared lifecycle contains the same risk;
an observed 26.05 failure has not been established.

The Ruby patch remains justified by the required in-process semantics: only
Ruby owns the interval after both pre-fork joins and before the actual fork,
and the parent interval before timer restart. The compound entry puts PID
unshare and parent restoration inside those intervals while retaining normal
Ruby hooks. Exported timer stop/start functions do not expose that interval;
reset is empty, omitted restart leaves another eligible stop/join, and raw fork
bypasses required Ruby state handling. A separate exec/launcher design is
possible in principle, but would change the existing block, PID, signal and
wait contract rather than provide a smaller supported reorder of this wrapper.
The static patch-release difference does not identify the failure's trigger
or change this ordering requirement. No product amendment or new investigation
follows solely from that fact. Lead reports the four owned-process and unsupported-capability
checks passed; the original five-example guest and final-source binding remain
open. Candidate success does not identify the old joined handle.

### G causal reassessment after the user's Ruby-patch constraint

**Current disposition:** adoption/publication/final binding of the compound-fork
patch in combined `2e10b0a9` stays held. Passing review and candidate regressions
do not establish the old cause or override the user. Preserve all sources,
refs and evidence. No alternative implementation is released. H's accepted
result and A's unresolved authority remain separate.

**Bounded source result:** public release refs resolve to Ruby 3.4.12
[`366f5fdc00cbd2e7997e03b6654d10163ff19bad`](https://api.github.com/repos/ruby/ruby/git/ref/tags/v3_4_12)
and 3.4.13
[`48857d6f2eaab8fb6dc64d15fc6ff44bf2bd995a`](https://api.github.com/repos/ruby/ruby/git/ref/tags/v3_4_13).
Compared only `process.c`, `thread.c`, `thread_pthread.c`,
`thread_pthread_mn.c`, `thread_pthread.h`, `vm_core.h`, `internal/thread.h`,
`configure.ac` and `coroutine/amd64/Context.h` through their raw GitHub release
paths. All nine 3.4.13 files byte-match the retained declared-source members
in `b5fff47c`; the 3.4.12 comparison is upstream release source, not a newly
verified tarball or old realized package.

The timer create/stop/reset/generation code, Ruby fork preparation and separate
exiting-thread join are unchanged. `thread_pthread.c` adds only
`COROUTINE_TARGET_MAY_BE_FREED` before including the coroutine header; the
configured amd64 header is identical and does not use this macro. The MN
implementation, three inspected thread/VM headers and configure.ac are identical.
The three `thread.c` changes concern fd-close wakeup mutex trap handling, avoiding
naming killed threads, and a thread-specific-key bound. `process.c` changes
execarg temporary-buffer allocation/restoration; the changed saved-options
paths do not run in the established working-fork spawn/exec route. None of these
inspected changes establishes an explanation for the observed second-fork join.
This is a finite comparison, not a claim that every upstream file is unchanged.

The two pinned nixpkgs `ruby/default.nix` files linked above differ only in
3.4.12-to-3.4.13 version/hash and removal of the unrelated ruby_3_3 attribute.
The constructor, declared configure logic and cargoHash are unchanged. Their
applicable `ruby/dont-refer-to-build-dir.patch` is byte equal (SHA256
`171dcfb25e35bca0ee1f659f9422136f8b0a4e0ff9e18df68d0910cf691bdca6`).
Pre-existing local overlay/visibility patch/native/Spawn equality remains the
earlier evidence. This does not establish old realized compiler, libc, kernel,
environment or scheduling equality. No dependency inventory is warranted yet.

**Pre-trace hypotheses (resolved in part by the result below):** (1) restart after successful NEWPID unshare fails
to create the timer and the later stop joins a stale/invalid handle; (2) another
join, including the exiting-thread join, accounts for the hang; (3) upstream
release behavior elsewhere or differing realized dependencies/runtime state
exposes the shared lifecycle problem. No observed create return, handle or
old configured run discriminates these. Hook Ruby `gwf0` 3.4.12 has no held
producer/export/native binding and is not an admissible substitute baseline.

**Smallest next execution package, ready for lead assignment to G:** prepare
one short diagnostic using existing original `dhh4` Ruby, original `ss4x`
native extension, existing GDB and util-linux. No compound entry, new API,
source patch, interposer, target evaluation, acquisition or build. Reuse the
existing parent-acknowledged owned-process/group cleanup and ordinary isolated
user/PID/mount namespace launcher. The agent/runner namespace remains unchanged.
Load the actual original native binary directly; no new gem bundle is needed.
Freeze and report the same diagnostic environment in both arms, including the
actual MN-thread setting, without claiming it was the unknown guest setting.

Run the reduced original first-fork -> Native.unshare -> second-Process.fork
sequence without debugger instrumentation in two owned descendants. The control retains NEWNS/NEWUTS/NEWIPC;
the other adds the original NEWPID bit. Keep all other code/inputs equal.
Record before/after-unshare, before/after-fork, returned PID/status and actual
namespace/thread observations. This deliberately omits server/network setup;
it must reproduce the relevant join before serving as a reduced failure model.
Only if the control passes and the NEWPID arm reaches the same blocked-fork
boundary, run one instrumented copy of that target arm for attribution. Use the
existing GDB with initialization/autoload/debuginfod/inferior calls disabled.
Observe only that owned process: timer stop/start, actual unshare
result, pthread_create return and its output handle before/after, and subsequent
pthread_join argument/caller. Normal breakpoints/register/memory reads and
backtraces suffice; do not infer a create return from a clone errno or infer the
joined handle from a futex. Optimized-symbol/return-observation limits must be
reported, not replaced by assumed values. Preserve the unmodified Ruby/native
bodies and separate observer effects from unobserved timing behavior.

For G's concrete sibling-attach implementation, the parent releases its child
only after GDB has attached to that exact child and installed the observation
breakpoints. A before-second-fork timeout is trace eligibility, not itself proof
of a join. Keep debugger scheduler locking off so runtime threads can progress.
Tie every return/register observation to the same entry thread/frame and an
actual return stop; an intervening breakpoint must not be read as a return.
Record the initial timer-stop join's return as well as the post-unshare create
result/output slot and subsequent join argument. Never wait unboundedly for
the suspect final join to return. Native error results and pthread return codes
remain distinct. Parent-owned debugger detach/termination and all owned
process/group waits stay inside the existing operation deadline; denied access
or incomplete observation yields a stated gap without fallback or retry.

Expected execution is seconds to two minutes, provisional rather than measured.
Use the existing 15-second timeout for each uninstrumented owned case and a
separate at-most-60-second instrumented case within a 120-second operation
bound, including cleanup; small existing-tool resource use,
no Ruby-build allowance. First missing input, denied access, failed control or
incomplete child/teardown evidence stops the operation. An expected target-arm
timeout is diagnostic data, followed by bounded owned cleanup and joined-child
proof, never a successful fork. If the reduced failure does not reproduce or
observation perturbs it away, stop and report that limit; do not retry, expand
the matrix or launch the full guest automatically.

**Completed reduced check / current trace boundary:** lead's staged operation
`368bc70c704f448bb542734fcb981e61` ran only the two uninstrumented arms. The
control completed its second fork/child/wait successfully; NEWPID reached
after-unshare and before-second-fork, then its ten-second active timeout.
Linux tasks changed from two to one in NEWPID versus two to two in the control;
Ruby Thread.list contained only the main thread. Selected MN/stack settings
were unset in both diagnostic arms, not evidence about the original guest.
Both acknowledged groups/leaders and outer processes completed the owned
cleanup contract. This establishes a reduced NEWPID-dependent timeout, not a
particular pthread return or join. Do not rerun these arms. G now prepares the
single separately admitted traced copy, bounded to 60 seconds including cleanup.
Use actual frame/thread return callbacks only for int-returning unshare,
pthread_create and pthread_join; timer stop/start are void entry observations.
After the observed unshare/create sequence and later join entry, the parent may
end the bounded observation after two seconds, retaining the actual final
stack/arguments and detach/TracerPid/owned-wait evidence. The timeout remains
diagnostic data, and the user's compound-patch hold remains in force.

**Completed trace / causal conclusion:** G's same-result consumption of sole
`d5f383aba1ac40f4aca27f88f10a1eca` establishes the current unpatched reduced
mechanism. The initial timer-stop join of handle `0x7af187dcf6c0` returned 0;
unshare with original flags `0x2c020000` returned 0; timer restart's
pthread_create returned **22 (EINVAL)** and left its output handle unchanged.
Those actual return stops were bound to entry thread/frame and return PC
(event sequence 3/4, 5/6 and 8/9). Native.unshare returned to Ruby, which logged
after-unshare/before-second-fork. The next timer-stop entered pthread_join
with the same already-joined handle, from rb_fork_ruby caller
`0x7af1a1c57bad`. After the bounded two-second observation the sole worker
thread was still in pthread_clockjoin/futex beneath that exact caller. No
return of this later join was observed. This is direct create-return/handle/
join evidence in the reduced unpatched runtime, no longer merely the
failed-create/stale-handle hypothesis. It does not by itself identify the
kernel's precise EINVAL validation branch or the original guest's optimized
join handle.

Keep the immutable operation **FAILED1**: the pending join's FinishBreakpoint
reported out_of_scope at the planned SIGINT before detach. G's sequence and
final stack show that the later join remained pending, not that it returned;
the earlier three int returns remain observed. The internal GDB frame
invalidation reason is unknown. Debugger detach/wait/TracerPid0 and owned
group/leader/adopted-child/outer completion were reconciled normally. Reuse
this result; no replacement trace or observer repair is needed to establish
the stated mechanism.

The current failure now has a concrete explanation: successful PID unshare,
failed timer restart, unchecked failure with retained handle, then a later
join of that handle before the second fork can publish a PID. Why the old
configured 26.05 runtime did not expose this sequence remains unestablished;
the inspected 3.4.12/3.4.13 implementation is unchanged and no old configured
runtime is bound. Before the libc finding below, the proposed release discriminator was
whether 3.4.12 under the same current inputs follows the same sequence, as
scoped below. That would separate a Ruby-release requirement from other
exposure differences; it would not itself reconstruct old-runtime behavior.
It is a question, not authorization for a build or acquisition. The user's
compound-patch hold remains; neither this mechanism result nor the successful
candidate selects a remedy or releases adoption/publication/final binding.

**Earlier Ruby-release discriminator (deprioritized by libc finding below):** compare
unpatched 3.4.12 and 3.4.13 under that identical harness/environment/kernel and
the same 26.11 packaging, dependencies, configure choices and original native
source. Retain the pre-existing timer-export patch in both; omit the new
compound patch in both. Reuse `dhh4`/`ss4x` for 3.4.13. No sufficiently bound
3.4.12 runtime is currently held, so this may require one ordinary 3.4.12 Ruby
build and its original native extension, not a fixture or exporter rebuild.
Use the owning generic Ruby constructor with the declared 3.4.12 version/hash
and unchanged cargoHash; do not override version after the constructor has
closed over it and leave 3.4.13 flags/soname accidentally in place. Bind the
actual emitted inputs and native build/runtime before comparing outcomes.
This isolates the upstream release effect; it is not an old configured 26.05
machine comparison. Both failing would show 3.4.13 is unnecessary for this
reduced failure, without proving why the old deployment worked. Only 3.4.13
failing would narrow a release-dependent difference under common conditions,
without identifying the responsible change. Both passing leaves the reduction
insufficient. These outcomes do not release the patch automatically.

That build/pair is conditional future scope, not the next admitted operation.
Its exact producer/actions and cost require G's ordinary bounded preparation
after the cheap result and lead assignment. The previous 1194.801-second
assembly covered 17 builds, not a standalone Ruby timing; a provisional
30–60-minute budget for an uncached Ruby/native pair is an allowance only,
with actual input/resource assessment before admission. Do not recover an old
full graph or repeat successful candidate builds. Lead owns execution/resource
admission; architect launches no target operation. Keep the final five-example
guest and final binding open, and choose no product change until the causal
result is assessed under the user's constraint.

### G libc exposure difference: concrete source explanation, confirmation held

The exact pinned [old recipe](https://raw.githubusercontent.com/NixOS/nixpkgs/9aa1957a97793db1ac0df0b9f6a9d1da286a24f9/pkgs/development/libraries/glibc/common.nix)
selects **glibc 2.42-103**, base archive SRI
`sha256-0XdeMuRijmTvkw9DW2e7Y691may2viszW58Z8WUJ8X8=` plus
`2.42-master.patch` through `e39d4ded3f28903fd2a504da8dfd136bcd285477`.
The [current recipe](https://raw.githubusercontent.com/NixOS/nixpkgs/3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495/pkgs/development/libraries/glibc/common.nix)
selects **2.44-57**, base SRI
`sha256-N/YA8r7zxegwAUcFlWiyouQKetbMxlzpQlVtSUKcxmc=` plus
`2.44-master.patch` through `34106fee698c83eb0af71d4d0381e66b399be746`.
Pinned patch contents supply those complete tips and no create/join changes;
the old allocatestack hunk changes guard protection, not cached tid handling.
G's retained d5f frames bind the actual observed functions to
`/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libc.so.6`.
No old libc output/runtime is held. Bounded Sourceware reads completed after
transient rate limiting; no source or target was acquired into the Nix store.

Old [pthread_join_common.c](https://raw.githubusercontent.com/bminor/glibc/glibc-2.42/nptl/pthread_join_common.c)
sets `tid = -1` after successful join (line 124) and rejects negative tid with
ESRCH (42–45; exact old-tip [pthreadP.h](https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=sysdeps/nptl/pthreadP.h;hb=e39d4ded3f28903fd2a504da8dfd136bcd285477),
236). [Cached-stack reuse](https://raw.githubusercontent.com/bminor/glibc/glibc-2.42/nptl/allocatestack.c)
does not reset tid. Old create hands the descriptor to the caller before clone;
failed clone supplies no new tid. With reuse of the joined descriptor, the
later invalid join therefore returns ESRCH, which Ruby's timer stop ignores.

Current [pthread_create.c](https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=nptl/pthread_create.c;hb=34106fee698c83eb0af71d4d0381e66b399be746)
instead initializes `joinstate = THREAD_STATE_JOINABLE` before clone (725–727),
directs child-cleartid to joinstate (293), and deallocates on failed creation
(865–899). [Deallocation](https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=nptl/nptl-stack.c;hb=34106fee698c83eb0af71d4d0381e66b399be746)
queues the descriptor without resetting joinstate. Current
[pthread_join_common.c](https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=nptl/pthread_join_common.c;hb=34106fee698c83eb0af71d4d0381e66b399be746)
waits on joinstate until EXITED (46–68), without the old negative-tid rejection.
No thread was created to clear that state after the failed restart. This is a
specific explanation for an ignored error becoming a wait despite unchanged
Ruby lifecycle code. Stop the source comparison here.

The source explanation matches current EINVAL/same-handle/blocked-join evidence;
old runtime reuse/ESRCH and current joinstate memory have not been observed.
Joining after failed creation or an already-completed join is invalid pthread
usage; no glibc regression for valid callers is claimed. The exact kernel
EINVAL branch and original guest optimized handle attribution remain outside
this proof. A Ruby-release rebuild is now a less direct discriminator.

**Smallest proposed confirmation, not released:** one disposable native
diagnostic creates/joins a trivial thread, unshares NEWPID, attempts create into
the same pthread_t slot, reports its return and before/after handle, then
attempts that same join under an external deadline. Run the same executable
with each exact pinned libc and its matching loader, on the same host kernel
and identical owned user/PID/mount namespaces, flags, stack choices and
environment. Reuse acknowledged process/group/leader cleanup. The diagnostic
intentionally repeats the invalid application sequence; it is no product fix.
Require initial create/join and unshare success, failed create EINVAL and equal
before/after handle in each arm. Otherwise stop as inconclusive without retries.
Old ESRCH versus current bounded wait would confirm that this libc change can
expose the error independently of Ruby; different outcomes require reassessment.

Compile once with existing declared tools/ordinary flags, verify its required
ABI is supported by both libraries, and use matching loaders with explicit
library search/RPATH handling. A mixed loader/libc or missing symbol version
stops, without Ruby binary edits or library injection. An absent old libc may
only use normal pinned signed substitution after separate lead admission;
missing substitution or a compiler/libc source build requirement stops. No
producer preparation, acquisition or execution is assigned by this brief.
Provisional execution cost: tiny compile plus two at-most-15-second cases,
under a minute once inputs exist; a 1–5-minute warm-path allowance is unmeasured
and excludes unknown substitution cost. Retain small-check capacity margins and
assess actual acquisition before launch. Record direct results and complete
owned cleanup; no framework, Ruby build, interposer, guest or new API.

Current native-confirmation clarification: G's sole 0906 compile succeeded;
its wrapper stopped before either arm because the normal binary needs exactly
`libpthread.so.0` and `libc.so.6`, rather than the preparation's libc-only
allowlist. This is not a libc behavioral result. The smallest continuation may
reuse the exact 17,120-byte binary (SHA256
`7b0884db520a8f1a925b88102114dfde6a37ee6d3968d6d9e4a3240e63dae3bd`)
and existing root, without recompilation. Accept only those two NEEDED names;
bind each arm's compatibility libpthread to the same exact output as its libc
and matching loader. Require actual loaded paths for all three and the retained
ABI/eager-binding/no-RPATH checks; a foreign or additional library stops.
Keep the model/control/deadline/ownership assertions unchanged. Lead still owns
admission of the frozen continuation; this corrects an overly narrow preparation
guard, not the experimental comparison or product design.

G's consumed continuation `edafea467727492c8b5c156f57b8ddca` remained FAILED1:
the old arm stopped at the pre-acknowledgment mapping comparison, before any
native workload event; the current arm never launched. The rejected snapshot
was not saved. Later empty maps belong to the already-zombie child after pipe
closure and cannot prove a foreign/missing library. Ready was observed, but
exit 74 cannot distinguish an earlier acknowledgment-read failure from EOF
caused by cleanup. G reconciled the exact leader wait, no adopted/remaining
children and outer completion. No old ESRCH/current wait comparison or target
library binding was established. The prior d5f Ruby trace and static libc
explanation retain their stated scope. If lead elects further diagnosis, the
single missing observation is the rejected maps/task-state snapshot before pipe
closure; keep the strict gate. No retry or preparation is released here, and
this optional confirmation is not a dependency of the supported namespace fix.

A faithful original26.05 Ruby/native userland tests the old environment better
than Ruby3.4.12 rebuilt on current inputs, but changes more variables and costs
more than this specific libc comparison. Reconsider it only if the focused
result leaves the historical exposure question unresolved; no old baseline or
whole-guest preparation is authorized. User patch hold and original-five-guest/
final-binding limits remain. Lead owns assignment/admission and remedy choice;
neither this finding nor a future comparison automatically releases the patch.

### G remedy decision after causal investigation: one namespace-support patch

**Current user direction supersedes the unconditional patch hold:** a Ruby
patch is acceptable if it is the best justified fix; its cause must be explained
in the owning commit and its purpose beside the Nix Ruby package. Recommend
the existing narrowly scoped compound PID-namespace fork, consolidated into
one successor to the pre-existing Ruby patch. This is a source-design decision,
not acceptance/publication of `2e10b0a9` or authorization to mutate it. The
independent tiny libc confirmation remains G's current package and need not
block this recommendation; its eventual result must retain its actual limits.

**Why this remains the smallest complete remedy after identifying the cause:**
the observed EINVAL means the timer cannot be restarted in the intermediate
pending-PID-namespace state. Preventing the invalid join alone is insufficient:
the intermediate parent would still run without its timer, and ordinary Ruby
thread creation there would remain incompatible until its pending namespace is
restored. The parent must continue signal handling/waiting reliably, not merely
reach PID publication. Move the namespace transition into the existing fork
interval after both pre-fork joins, and restore the parent's pending namespace
before its ordinary restart. The child enters its new PID namespace and runs
the normal generation/thread/ractor/GC/signal hooks. This avoids the known
failed-create transition rather than making its failure look successful.

| Alternative | Disposition and concrete reason |
| --- | --- |
| Fix timer-create failure bookkeeping only | A success/valid-handle flag could prevent this invalid join and is a reasonable upstream robustness issue, but does not permit the required timer or other threads to run while NEWPID is pending. Raising the real error aborts exporter setup; ignoring it silently leaves Ruby without the timer. `created_fork_gen` also owns communication-fd/mutex initialization, so resetting that field is not a complete handle fix. Completing this route requires new suspended-runtime/error/recovery semantics and parent namespace restoration, broader than the selected entry. Do not patch global timer state for this port. |
| Compound fork inside Ruby | Selected. Shares the existing fork body and preserves both the timer join and the separately checked exiting-thread join, libc/Ruby hooks, fork retries and parent/child restoration. Exactly one namespace-specific entry; no general callbacks or timer redesign. |
| Native-only reorder using current exports | Insufficient. Reset is empty; stop/unshare/fork repeats the stop of an already joined handle, while stop/unshare/start reproduces EINVAL. Existing exports do not bracket both joins or restore the parent before its internal restart. Raw clone/fork bypasses required hooks. A permanent pthread-atfork registry with activation/error routing would add global behavior and is not a smaller supported reorder. |
| Exec/helper process | Can provide a fresh runtime after namespace entry, but loses the in-memory Ruby block and requires a new entrypoint/state transfer plus explicit namespace-init PID publication, signal forwarding and exit-status ownership. It changes the exporter process contract and adds more code/verification than this bounded internal entry. Do not add a launcher. |

**Patch ownership and exact scope:** G is the implementation owner when lead
assigns its next source window after current-package acceptance. Use the existing
reviewed compound implementation and its v6 fixes; no behavioral rewrite is
requested. Replace the two downstream patches with one
`os/packages/ruby/namespace-support.patch`, a rename/extension of the original
`export-timer-functions.patch`; remove the separate `fork-pid-namespace.patch`.
Its header describes both legacy namespace timer exports and the atomic
PID-namespace/fork operation. Retain the original four exported timer symbols
for compatibility and exactly the one Linux `rb_fork_pid_namespace` entry
needed by libosctl. Do not add a Ruby Process method, general fork callbacks,
public timer-state API or alternate entry. Keep ordinary Process._fork dispatch
unchanged and document the named entry's deliberate bypass of override dispatch.

Update `os/overlays/ruby.nix` to append this single patch and explain immediately
there that libosctl needs namespace transitions compatible with Ruby's internal
threads; PID unshare belongs inside the fork interval, with parent restoration
before restart. Link `os/packages/ruby/README.md`, which must explain the observed
EINVAL/invalid-join chain, the glibc exposure difference and why merely checking
create failure does not complete exporter setup. Preserve its error/rollback
and compiled/guest verification instructions. The existing native optional
mkmf probe, Native/Sys facade, pre-side-effect exporter capability refusal,
selected-Ruby development shell and original second-fork call site remain as
reviewed. Consolidation should produce identical patched `vm_core.h` and
`process.c` bytes; an unintended difference is a source conflict, not a routine
cleanup. No source/index/history work is performed by architect.

**Preserved implementation contract:** open the caller's pid_for_children
descriptor before suspension; unshare only after normal timer/exiting-thread
joins, fork lock and handler preparation; perform the ordinary fork; restore
the parent's namespace before parent hooks on success or fork failure. Run
unchanged child hooks in the new namespace. Preserve host-visible parent return
PID, child PID 1, Ruby block/exception completion, FD closure, actual errno,
normal retry behavior, TERM/INT/CONT forwarding, wait status and payload cleanup.
Open/unshare errors must not strand Ruby state. Failed parent restoration remains
explicitly fatal in the disposable setup process, with outer wait/cgroup cleanup
owning any child. Retain the reviewed errno and acknowledged-process-test fixes.
No fallback to the old sequence, fabricated PID file, timeout increase or error
suppression is allowed. All five original mount assertions stay unchanged.

**Compatibility/recovery:** production must build/load the native extension with
the same capability-bearing Ruby; version 3.4.13 alone proves no such capability.
The link probe keeps unrelated libosctl consumers loadable without the new entry;
exporter refuses its absence before setup. Keep legacy exports, state formats
and external service interfaces unchanged. Roll back the complete package/OS
generation together, not a native library or Ruby alone. No data migration or
fleet-wide simultaneous upgrade is required by this local process change.

**Owning commit explanation and history:** fold the selected final form into
the logical host-port owner, with its truthful next version/chronology entry and
unchanged successor patches. Preserve old candidate refs and provenance; do not
ship obsolete two-patch stages plus a consolidation/fixup commit. Suggested
substance for the current commit body:

> Exportfs unshared CLONE_NEWPID between Ruby forks. Restarting Ruby's timer
> there returned EINVAL; Ruby ignored that failure and its next fork joined
> the retained, already-joined handle. The reduced unpatched trace observed
> this sequence. glibc 2.44-57 now waits on joinstate initialized before the
> failed creation, whereas 2.42-103 source can reject the reused negative tid
> with ESRCH. This explains changed exposure of invalid pthread use; it is not
> a valid-caller glibc regression or a measured old-runtime result.
>
> Extend the existing namespace-support patch so PID unshare occurs after
> Ruby's pre-fork joins and the parent restores its namespace before restarting
> threads. Preserve normal fork hooks and exporter PID/signal/wait behavior.

Keep the Nix comment concise and the persistent detailed rationale in the README;
runtime paths, observer artifacts and session history do not belong in product
documentation. The commit must describe this selected final behavior, not rely
on previous approval or claim an unmeasured old baseline.

**Sufficient checks/evidence:** apply the consolidated patch with normal GNU
patch, zero fuzz against exact declared 3.4.13 source and its effective packaging
patches. Regenerate accurate hunks and require no unexplained offsets. Compare
the resulting two files to the already reviewed two-patch result; require byte
equality. Verify the overlay references exactly one downstream namespace patch
and no obsolete filename survives in active package/docs. Use normal Nix/Ruby/C
quick checks/hooks for changed scope; reuse unchanged unit/capability evidence
within its actual inputs, without new mock tests or a new observer. Supply the
final commit/tree, relevant diff and complete-history mapping to ordinary
independent affected review, including the new cause/rationale text. No extra
review gate is invented by this decision.

Patch-file consolidation changes Nix input identity even if patched C is equal.
Bind the final Ruby/native/exporter producers through the existing bounded route;
do not infer realized-output identity or a required full rebuild from Git alone.
Assess any changed build actions/resources before separately admitted execution.
Use the existing four owned-process regressions and capability checks when their
actual final inputs require it; retain ordinary-fork/thread creation, parent/child
namespace/PID/error coverage and honest structural-only fault-path limits.
Complete the still-open original five-example mount case with the final selected
consumer and normal teardown. No new guest capture framework or repeated failing
baseline is needed. Lead owns source acceptance, sequencing, later resources and
publication; causal confirmation and final runtime limits remain visible.

### G legacy namespace contract: existing PID-entry consumers and sufficient extension

This bounded source/history inquiry is against final
`6d358dd28709299d68462deb93f7f1ea6601334b` (tree
`27754e10e6d69d21e0508b190a58730852ac4c2a`) and preceding baseline
`8cab9a6003b2d039d35f37d7bfd17f3433802eda`. The accepted 6d review remains
evidence for that source, not verification of the newly identified paths.
Lead has accepted this concrete compatibility correction and will allocate its
source/index window to owner2; architect changes only this brief. No tests,
target evaluation, acquisition, build or guest operation accompanied this inquiry.

**Original purpose and actual scope.** Commit
`2235a00278b3d4e8ce934a6fc66b1a096e14aba3` (2025-01-16), “os, libosctl:
workaround ruby's extra OS thread for unshare/setns,” explicitly identifies the
extra internal OS thread in Ruby >=3.3 and links [Ruby issue 20237](https://bugs.ruby-lang.org/issues/20237).
Its patch adds visibility to start/stop/reset/wakeup timer declarations in
`vm_core.h`; it changes no timer implementation. Native's wrappers stop the
timer, wait 1 ms, attempt the syscall up to twice, restart, and report syscall
failure. `Sys#setns_path`, `setns_io` and `unshare_ns` delegate to those wrappers.
The baseline-to-6d diff preserves those wrapper/facade bodies, while adding the
new compound operation. The consolidated patch retains all four exports.

The retained exact Ruby source receipt `b5fff47c` and its nine finite members
remain the implementation authority: `thread_pthread.c:3009,3102,3135` controls
the single `timer_th` pthread for signal/timeout/polling and wakeup work;
`thread.c:4696–4713` exposes stop/reset/start. Stop joins that timer; start creates
it. Reset is empty on this backend, and wakeup is notification, not suspension.
These APIs do not terminate every Ruby thread, ractor, native scheduler worker
or extension-created thread, nor perform the separate checked
`last_exiting_thread` join at `thread_pthread.c:3345–3377`. Normal Ruby fork has
both joins and the generation/scheduler/thread/ractor child reset; the compound
entry must continue sharing that complete boundary. A forked disposable helper
is relevant because it does not retain the daemon/UI's other threads.

Linux restrictions are specific, not “every setns requires one thread.” Bounded
reads of the already-local Linux source at
`fc37ccc43227ab8eef70b50660a081f2615d0ead` show `userns_install` rejecting a
nonempty thread group or shared `fs_struct` (`kernel/user_namespace.c:1401`),
and `mntns_install` rejecting shared filesystem state (`fs/namespace.c:5844`).
`unshare(CLONE_NEWUSER)` implies THREAD/FS unsharing; NEWNS alone copies FS
state, without that general single-thread test (`kernel/fork.c:3234,3312`).
NET/UTS/IPC do not acquire a universal single-thread restriction from these
wrappers. PID setns changes `pid_ns_for_children`, not the caller's active PID
namespace (`kernel/pid_namespace.c:372`); thread creation with those namespaces
different is rejected with EINVAL (`kernel/fork.c:2208–2214`). This local source
reference explains the Linux contract; it is not a new running-kernel binding.

**Actual caller map.** Paths below are suffixes within the owning gem's `lib/`
namespace at 6d. The search includes Native calls, facade methods, namespace flags and
the callers of the discovered operations, not just filenames.

| Consumer / indirect operation | Namespace operations and process context | Result of this inquiry |
| --- | --- | --- |
| exportfs `operations/server/spawn.rb` | First fork; NET setns; NEWNS/UTS/IPC unshare; compound create-new-PID fork | Selected correction addresses this original measured reduced mechanism; final five-example guest remains open. |
| exportfs `operations/server/exec.rb` | First fork/cgroup entry; open all namespace FDs; MNT/NET/UTS/IPC/PID setns; second ordinary fork/wait | Additional unsafe PID restart. Used by running-server export add/remove and server attach, whose block execs an interactive shell. |
| osctl `cli/top/tui/main.rb:994` | Pin PID FD and recheck `current_run?`; first fork; PID setns; NEWNS unshare; second fork; mount proc; exec top/htop; both waits | Additional unsafe PID restart; the next NEWNS wrapper can join the stale handle even before the second fork. Host top/htop branch does ordinary fork/exec. |
| osctld `container_control/commands/{get_hostname,mount,with_mountns}.rb` | `fork_runner` uses `SwitchUser.fork`/ordinary Ruby fork; UTS or MNT setns in runner | Legacy timer workaround retained. Mount also forks a mkdir helper afterward. WithMountns serves container cat, systemd post-mount setup, and NixOS impermanence setup/bin-path resolution. |
| osctld `container_control/transient_network.rb:156` | Disposable `SwitchUser.fork`; authenticated pidfd setns USER\|NET; configure network | Actual user-namespace single-thread/FS restriction; no PID bit. Preserve descriptor/identity/capability ordering. LXC attachment is a separate native path, not this timer API. |
| osctld `container/nfs_cancellation.rb:201,277` | Bounded forked worker; NEWNS unshare and repeated NET setns | No pending PID transition; retain worker deadlines, namespace identity and teardown. |
| osctl-exporter `exporter/collectors/container.rb:510` | Forked metrics reader; NET setns; read conntrack counters; exit/wait | No pending PID transition; source-preserved. |
| libosctl syslog facade | `create_syslogns` uses klogctl plus direct `Int.unshare(0)`, called by SwitchUser; `attach_syslogns` delegates type-0 setns but has no production call site in this source | Do not confuse the custom syslog operation with PID unshare. |

All these actual production wrapper users select `ruby_vpsadminos` in
`os/overlays/osctl.nix`; their libosctl gem is built from this repository.
Other declared gem dependents (converter, image, oomd, repo, osup, osvm, svctl,
test-runner) are library consumers but the bounded repository search found no
additional namespace-wrapper call sites in them. A manifest dependency alone
is not namespace use. No claim is made about arbitrary external gem consumers.

The two PID-entry sequences are unchanged from 8cab to 6d. The Linux contract
and observed current-unpatched EINVAL/retained-handle mechanism identify their
unsafe boundary; neither path was newly run here. In particular, the five
existing mount examples include running-server add/remove and therefore need
Exec, not only Spawn. Preserved exports and unchanged C bodies do not prove
these paths work on the new libc. Non-PID source preservation likewise is not
new runtime coverage, and the original configured 26.05 runtime remains unbound.

**Selected minimal extension.** Keep one `namespace-support.patch`, retain the
four legacy exports and the existing no-argument `rb_fork_pid_namespace(void)`
ABI. Add the narrowly named Linux `rb_fork_in_pid_namespace(int fd)` for an
already-open PID namespace, with an independent mkmf link probe and conditional
Native method. Both use the same internal fork transaction; there are no
general callbacks, raw forks or global timer-state changes. A distinct symbol
avoids falsely accepting a create-only Ruby through the old symbol probe.
Expose `Sys#fork_in_pid_namespace(io, &block)` and its capability predicate;
no-argument creation remains unchanged. Missing capability fails before the
caller's first fork/namespace/cgroup effects, without a fallback. Preserve
ordinary Process._fork dispatch; both named entries intentionally bypass its
overrides while retaining core hooks and block completion.
Both entries are for the disposable helper before any raw pending-PID change,
with active and pending PID namespaces initially equal. They do not repair a
Ruby process already damaged by an earlier legacy PID setns/unshare sequence.

Duplicate the target FD with CLOEXEC before suspension; own/close that duplicate,
not the caller's IO. Open the saved `pid_for_children` FD and prepare the small
handoff channel while the original proc mount is accessible. After both Ruby
pre-fork joins/lock/handler preparation, select exactly unshare(NEWPID) or
setns(target, NEWPID), then ordinary fork. The entering child's active/pending
namespace is the existing target and its PID is normally greater than 1; creation
still yields PID 1. Parent return PID stays visible in the parent's namespace.
On syscall refusal, restore Ruby before raising its saved errno. On fork failure,
restore the pending namespace before normal hooks/error handling/retry; repeat
the namespace selection for a retry. Invalid FD, wrong namespace, permission
refusal and a target with dead init remain errors, never fallback cases.

**Necessary restoration/child-release ownership.** Unlike Spawn, Exec/top must
not kill an existing server/container cgroup on restoration failure. Use a single
private CLOEXEC Unix socketpair per PID-namespace fork attempt as a one-byte
parent-success handoff, shared by create/enter. Allocate it before suspension;
ordinary Ruby forks allocate nothing. After fork each side closes the opposite
endpoint. Child waits in a syscall-only read for the success byte before the
core child hooks/block; EOF, wrong byte or non-EINTR failure exits it immediately
with nonzero status, without Ruby payload/exit hooks. Parent sends that byte only
after successful restoration, with `MSG_NOSIGNAL` so a dead child cannot kill the
restoring parent through SIGPIPE. Retry EINTR; a short/failed send releases no
payload, closes the endpoint and produces an explicit diagnostic; the returned
child PID remains owned by normal wait/status handling. Parent restoration failure
retains the fatal diagnostic/_exit contract; closing its endpoint makes the
unreleased child exit instead of becoming a live orphan waiting indefinitely.
The new handoff makes no Ruby API call. Existing libc atfork callbacks remain
ordinary fork behavior, not a new “all callbacks suspended” guarantee.

The saved namespace and duplicated target are call-scoped pins: retain these
exact descriptors across a restored, retryable fork failure. Do not reopen paths
or duplicate the caller's IO again during retry/error handling. Close each
attempt's channel on failed fork before retry, then allocate a fresh channel for
the next attempt. Close all owned pins/channels in both successful branches
before Ruby payload invocation, and on terminal errors/exceptions or refused
selection. An ensure around the call must cover exceptional cleanup; normal
pre-block closure must also precede `fork_result`/`ruby_stop` (or occur before
block dispatch outside that ensure). Never hold the peer's writer endpoint in
the waiting child. Failures before suspension raise
normally with no namespace/child effects. This is a private fork handoff, not a
new supervising service or cleanup framework. It prevents unreleased payload
execution; after a successful release the existing caller waits and ordinary
process ownership apply. Do not promise recovery from arbitrary later external
SIGKILL or that an adopted child is reaped by its former grandparent.

**Call-site changes and preserved behavior.** Exec retains its first fork,
payload-cgroup membership, pinned namespace handles, second-child wait and
outer status propagation. Open all five handles as before, call the compound
existing-PID entry while still in the original mount namespace, then perform
MNT/NET/UTS/IPC setns in their existing relative order inside the payload child.
Close each owned handle and the caller's target handle in both applicable
branches/ensures. The final block sees the same five namespaces; the intermediate
waiter remains outside them. This ordering also avoids trying to open the outside
waiter's `/proc/thread-self` through the server's PID-specific proc mount. Keep
block closures, interactive exec, cgroup placement and unsuccessful status/exception
propagation; do not copy the block into an exec-helper protocol.

Top retains opening the target PID FD before `current_run?` and the successful
recheck before its first fork. In that helper, compound-fork into the pinned PID
namespace; only the payload child unshares NEWNS, mounts proc, closes curses and
execs the selected program. Keep both waits/exit status, terminal/process-group
behavior and parent screen reinitialization. No new setsid/setpgrp, container
cgroup cleanup, PID reread or weakened identity check. The host-program branch
does not use the new entry. Legacy non-PID setns/unshare stays unchanged; document
that pending PID transitions require the compound APIs, rather than silently
changing generic setns semantics or claiming arbitrary external callers safe.

**Implementation package and checks.** Owner2, once assigned by lead, owns the
single source/index/history window from 6d: Ruby patch/README/Nix purpose comment;
libosctl native/extconf/Sys and existing Sys/owned-process specs; exportfs Exec
and its specs/support doubles; osctl top main and its existing specs. Update the
logical host-port owner's cause/compatibility explanation and replay unchanged
successors under the existing complete-history rules; preserve old refs. No data
migration, external protocol change or fleet-wide simultaneous update is needed.
Production build/runtime for both osctl and exportfs must match the new Ruby/native
capabilities. Keep optional probing so nonusing consumers still load on the old
export-only Ruby; distinguish absent create and absent enter support. Roll back
the complete package/generation together.

Quick checks: normal zero-fuzz patch application to the exact declared Ruby and
packaging patches; targeted C syntax and macro-availability combinations; normal
Ruby/Nix checks/hooks; affected existing Sys, Exec and top specs. Check both new
capability refusal boundaries, pinned-IO/recheck preservation, non-PID operation
order, both waits/status/exception behavior, and all channel/FD/error branches.
No mock result is evidence of kernel namespace or pthread behavior. Review the
shared fork path, parent/child EOF ownership and ordinary-fork branch explicitly;
namespace-restoration/fork-failure paths remain structural coverage unless a
normal bounded check can exercise them, without a fault-injection project.

After ordinary affected review and separately assessed build admission, extend
the existing opt-in owned-process spec, using its current ack/group/reap helper:
enter a live pinned child namespace, assert child namespace and PID>1, parent
active/pending restoration, caller IO remains usable, no descriptor leak, Ruby
threads and later ordinary forks in both branches, block/exception/wait status;
invalid-FD/wrong-namespace/refusal must leave no child and a usable parent. Keep
the target init alive for the case and own/reap both it and the entered child.
Also exercise legacy MNT and USER|NET transitions in disposable descendants with
normal privileges, followed by thread/fork work, to cover the original purpose.
Use the existing test structure for the actual top helper with a finite program
instead of an interactive session: pinned target, private proc view, completion
and unchanged runner namespaces. Preserve real terminal behavior by code review;
that finite command is not an interactive-terminal certification.

Prior four-case/create-capability results remain historical proof of their exact
old producers. Changes to the shared transaction require the create cases again
alongside the new enter cases, and actual final Ruby/native load/probe matching;
do not infer output equality from patch consolidation. Reuse unchanged non-PID
source/unit results only within their bound inputs. Complete all five existing
`osctl-exportfs/mount` examples unchanged, including running-server add/remove,
broken-current-system behavior, data contents and normal teardown. No extra
baseline capture or full guest rebuild campaign is implied. Lead owns source
allocation/acceptance, final producer/cost assessment and runtime/publication
admission; G's independent tiny libc confirmation is not a dependency here.

### H final fixture: preserve the first cold gap and reuse exact shared assessment

H's saved 3b plan (127 derivations/57 cache paths) includes native work outside
its earlier two-output assembly allowance: LXC7 producer `mn3yiyr4v2dizm16d0dhvqplkxgah3w8`
(SHA256 `4bf5fd14a411fc608f6bd16d4bc5d8043acb26034401f2ba7eca0deb7d27f16f`),
io-console/json/curses/ruby-lxc gem actions and the curses source fetch. Preserve
that cost/source stop; no H realization or guest is released by the plan.

The newer lead-accepted owner2 b330 assessment already holds 60 exact recipes
in `mount5-assessment-1.b330d8fd.derivations.json` (6315b702, 377703 bytes), with
consumption 6bc4e175 (571702 bytes), recorded in [K-evidence.md](K-evidence.md)
and [K-runtime.md](K-runtime.md). It covers LXC7 Meson/Ninja/docs/normal checks,
22 potentially native gem actions, private Native, the pinned curses FOD and
compression/assembly. Its current c185 operation owns that shared provisioning;
the earlier shared-14 preparation is not its complete scope. Reuse classification
only for matching producer/hash/output/input rows, and successful provisioning
only after owner2 supplies actual completion. Architect requested existing exact
row references directly; it has not established mn3y equality by name/version.

The smallest remaining assessment is the H-required cold/native/source difference
after that exact overlap, from H's already-returned recipes and necessary direct
source/patch declarations only. For each residual action bind normal source/hash
and transforms, toolchain/build/check phases, immediate required providers and
resource basis; preserve normal checks, trust and first-error stop. Lead decides
whether to allocate that bounded work. Do not query alternate providers, rebuild
shared nodes, infer a time allowance from assembly, or claim all 127 actions
assessed. Both LXC6 and LXC7 in ruby-lxc buildInputs establish neither linked ABI
nor a defect: reuse held source/link flags where exact, otherwise retain that
specific binding limit for the consumer's normal build/load check. A contradictory
binding returns a concrete compatibility question before a guest. Reuse exact
rgmz/p3nm bytes without rebuild/redecode; changed boot/targets/runner still require
final-consumer acceptance. No extra review gate or execution follows from this brief.

**Current disposition: the cold gap is closed by exact retained overlap.** H
reports 40 byte-identical rows from accepted G60 (16 gem, 22 non-CC, LXC and FOD)
and 87 H-only actions: 86 non-CC configuration/helper/template/module-copy/initrd/
target assembly, plus tar/sqfstar (zstd10, mem2048M, no processors flag). The
suspected nuke-refs action is the exact earlier H Perl substitution. All six
cold rows match; there is no residual native/compiler/kernel/source builder.
Of H's 57 cache paths, 53 match G and four are ordinary H-only substitutions.
Owner2's completed c185 receipt b6d9ba32 (72,984 bytes) supplies the completed
60-build/59-copy set, public load/private11 and normal G teardown. Reuse matching
40/shared14 inputs and completed checks without transferring G's fixture result
to H or observing G again. Normal availability guards still stop if those exact
inputs disappear; reuse is not permission to rebuild an unexpected cold input.

The proposed final batch may include one built osctld basicEnv consumer check:
Ruby69n requires lxc, verifies the loaded extension's real path is in exact zmv
Ruby-LXC output, and calls/reports `LXC.version` without guessing 6 versus 7 from
dual buildInputs. This proves consumer load/version behavior, not an exact
liblxc DSO path or all ABI operations; load/symbol errors stop before the guest.
No recompilation or repeated private11 is needed for this check. Then realize
only the normal H JSON root with assessed residual actions, retain/check actual
configuration identities, and run unchanged all10 using public527r and the
normal 8-GiB/4-CPU/10-GiB/900-second case with destructive teardown. Require fresh
resource/monitor admission; compression can use the full worker CPU allowance,
and the 900-second case timeout is not a measured total assembly/runtime cost.
The earlier two-output 1–5-minute allowance does not cover this residual batch.

### Released nixos-26.11 input reconciliation: retained facts, host refresh parked

The user's immediate priority is now shipping NixOS 26.11 container templates
through the configuration builder branch. Further vpsAdminOS host input/K work
is parked, not a prerequisite of that branch without an actual dependency.
Retain exact host22f/treec7ca and every accepted G/H/K artifact; do not relabel
them as new-input verification. No source/lock or K-selector amendment is made
by this investigation.

Lead's single official SSH read established `nixos-26.11` at
`ddb397fda8b255035d717e1d2b9170f57a8edfc7`, `release-26.11` at
`be522f3701481b6534947df32139c4b64e623ac4`, and tag26.11 peeled to
`dd3cfcafd3168dacca0c76edcb40f60247041ade`. These are distinct. Select the released
channel for a future ordinary stable refresh; do not classify locked3fdd as
pre-release or defective merely from its ref name. Official immutable
[comparison metadata](https://api.github.com/repos/NixOS/nixpkgs/compare/3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495...ddb397fda8b255035d717e1d2b9170f57a8edfc7)
reports 3fdd as ancestor, 99 commits and 51 changed files, below its 300-file
limit. No checkout, store acquisition, evaluation or realization was done.

Bounded raw reads at both exact revisions prove byte equality of the Ruby
default/version helpers, glibc common recipe, Linux stdenv, LXC7 recipe,
gem-config, bundler-env and top-level all-packages. Complete finite changed-file
metadata contains no Ruby/glibc/GCC/binutils/kernel recipe changes. The selected
Ruby3.4.13/glibc2.44-57 lifecycle explanation therefore remains applicable as
source evidence, without asserting equal produced outputs. Actual changes include
`lib/generators.nix`'s `toGitINI` recursive merge, node-exporter1.12.1→1.13.1 and
OpenSSL4.1.0→4.1.1. The unchanged alias selects OpenSSL3.5.9 for ordinary `openssl`
and Ruby; nginx explicitly selects4.1, so that variant update is not a Ruby-version
change. Go's generic recipe adds CPE metadata. No refreshed NAR/derivation/closure
identity is held. Kernel catalog source pins and repository gem locks were not
changed by this read.

On eventual host resumption, amend only primary `flake.nix`/its owning lock node
(root.nixpkgs→nixpkgs_2), relevant channel prose in `docs/containers/nixos.md`,
generated guest root/embedded lock expectations and the exact affected K contract.
Keep unstable, netlinkrb, ruby-lxc, impermanence/transitives and historical25.11/
26.05 pins unchanged except unavoidable, explained lock serialization effects.
Do not run a gem update merely for a channel-label change. Existing template
generation inherits the primary node, so it requires equality/selector checks,
not a second hand-maintained lock. Image latest/stable promotion still has its
separate build/release boundary.

K owner2's completed cc9e receipt c17a320f (21,972 bytes) proves22f's five producers
equal9f1, with only plan sourceRevision changed. Its `.113-current-target.nix`
predicate explicitly requires3fdd+xcF NAR; ddb fails that clause regardless of
unchanged package files, selecting original unmatched ownership/import counts.
A future deliberate exact-new-input clause needs normal new kernel/toolchain/
ZFS/native/patch/producer binding and selector tests, not a broad26.11 match.
Do not amend/evaluate it now. On resumption use normal changed-input metadata to
reuse exact outputs/bytes/checks and assess only changed work; H still needs its
final all10, K its actual final-source capture/24 qualification/eligible ordinary
checks. Neither old results nor file equality automatically transfers acceptance.
The user now prioritizes the independent configuration work described next;
parked A authority and publication/integration/deployment/lifecycle gates persist.

### Immediate delivery: configuration nixos-stable26.11, builder first

**Sufficient source brief; lead allocated source to owner5 and validation to owner6.**
The user wants `vpsfree-cz-configuration` on released NixOS26.11 so they can first
deploy `build.vpsfree.cz`, then build the new container images. We prepare a
reviewed, published feature branch and a built builder configuration; the user
owns deployment and image execution. No default integration, activation,
remote mutation, image publication or session lifecycle action is included.
Parked vpsAdminOS H/K/A work is not a gate unless this configuration exposes an
actual dependency. The registered configuration worktree is
`worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsfree-cz-configuration`, based on
fresh origin/master `cd4a33258877b5fca5e92ee40d35dcc005a6dfed` (clean at registration).
The earlier `86e19685313270d88e4db30038c056ce4b807abd` source read is superseded
for input identities. Targeted comparison finds builder config/module, common
machine/environment/carrier imports, channel mappings/follows, AGENTS and hooks
unchanged. Preserve intervening unrelated service changes and new flake checks;
do not repeat their review or run every check for this builder port. Use the actual
base's Gemfile.lock and normal Nix shell/hooks; the post-checkout ambient-shell
missing-gems failure is environment setup for owner5, not a bypass authorization.

**Channel ownership and intended diff.** `flake.nix` maps channel `nixos-stable`,
role `nixpkgs`, to `nixpkgsStable`; root `nixpkgs` follows it. Current source URL
is `github:NixOS/nixpkgs/nixos-26.05`, locked at
`02c2b5b48355961ddce5bb2b7d5dd1a56449ed65`, NAR
`sha256-3bA0YD6HvigPzB3zsjIM2Q7KxflxFDV/+CqQG3n7F08=`. Change that URL to
`github:NixOS/nixpkgs/nixos-26.11`, then use the pinned normal confctl channel
updater with `--commit --no-changelog`, restricted to `nixos-stable nixpkgs`.
The expected released head from lead's read is ddb397fd; bind the actual normal
update's full revision/NAR/time, report ordinary channel advancement rather than
substituting a tag or stale guessed hash. No hand editing of lock records.

Preserve `nixpkgsStaging`, `nixpkgsProduction`, unstable, all vpsAdminOS/vpsAdmin
source revisions, confctl and unrelated service inputs. Followers will consume
new stable packages by design; check semantic edges and explain only necessary
generated lock effects. Keep input update commits separate from functional
configuration fixes. Actual pinned confctl
`d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49` commits only `flake.lock` through its updater;
the URL/source edit needs its own normal hooked commit, while generated update
messages/history remain as generated. Do not rewrite them merely for width.
Verify hooks through the repository's Nix environment before committing.

Owner6's bounded read of that exact confctl source confirms it evaluates channels
with no-write/no-update-lock flags before
updating. A URL change may therefore expose a stale-lock bootstrap refusal;
owner must preserve/report the exact refusal rather than manually patching the
lock or launching a tooling upgrade. The already-established single channel→
input mapping bounds any necessary use of the existing documented updater to
that same input; lead resolves this procedural exception if encountered. This
is not permission for unrelated updates or a new confctl implementation project.

**Exact first host and invariants.** `cluster/cz.vpsfree/machines/build/module.nix`
defines confctl alias **`cz.vpsfree/machines/build`**, FQDN **`build.vpsfree.cz`**,
target172.16.106.5, channels `[ nixos-stable os-staging ]`. Its config and imports
must preserve ZFS root `rpool-build/root/nixos`, tmp dataset, mirrored EFI mounts,
hostId, addresses/gateway, authorized access, kernel6.12 series, and
`system.stateVersion = "22.05"`. Do not bump stateVersion with the OS release.
Preserve nginx/atftpd netboot carrier and its machine generations, SSH/node
exporters, sandbox/cache/trust settings and image-service paths/credentials.
Keep the image VM's24GiB/16CPU/60G topology, scheduled timer, repository/cache/log
directories and post-run rsync semantics; building the system must not execute
the image job or rsync. Reuse existing options and conventions; change only
removed/renamed/incompatible26.11 settings demonstrated by source/evaluation.

There is a concrete embedded consumer: builder imports os-staging's
`build-vpsadminos-container-image-repository/nixos.nix` at pinned
`a136df22632c164e0bcb225bfe20a900c4c41e3d` (both existing vpsAdminOS staging inputs
retain this source revision). It installs its osctl/ruby overlays,
and `shared.nix` constructs the image VM with `importedPkgs = pkgs` from the host.
The builder's normal toplevel therefore covers this VM configuration and closure;
include it in the targeted check rather than substituting a simplified host.
Do not silently advance os-staging or copy the uncompleted full port into this
branch. A real failure returns the owning option/overlay and smallest compatible
fix to architect/lead. The pinned image source and later image26.11 publication
remain distinct from making the host deployable.

Bounded f4bac→a136 source comparison proves the image-builder module directory
and Ruby overlay unchanged. The osctl overlay now gives local package recipes
filtered source roots and includes shared `.ruby-version` in source-gem inputs;
it still passes `ruby_vpsadminos`. This changes source/package identity from the
earlier reference, without establishing a26.11 incompatibility. Bind actual a136
consumers during normal builder evaluation; do not transfer f4bac output identities
or expand this into an unrelated package audit.

The channel is shared by other NixOS hosts/containers, so source compatibility
is not builder-only. Use existing machine metadata to identify actual stable
consumers and direct follows users. Fix shared26.11 option failures in their
owning modules; do not investigate or refactor every service. Home-manager's
separate release26.05 input follows nixpkgsStable and is selected by aitherdev,
not builder. Assess its affected configuration; if a matching release update is
needed, change only its channel through normal confctl semantics with an explicit
reason. No workspace deployment, runtime upgrade or broad application bump is
implied. Database/service major-version defaults must not silently migrate data:
retain existing explicit package/state settings where supported and report a
concrete incompatible service before widening scope.
Owner6's static current-base count is48 CZ stable references plus3 unmanaged org
references; normal metadata must bind the actual managed/carrier projection before
the finite evaluation batch. These counts do not establish evaluated host coverage.

**Disjoint execution packages.** Allocated owner5 owns configuration source,
flake/normal generated lock, necessary compatibility edits, hooks/commits and
fixes through review. Source release is sufficient now; known check dependencies
do not require waiting for parked H/K. Allocated owner6 owns read-only validation
and compact evidence against owner5's named stable snapshots, not simultaneous
edits/index/lock changes. It may inspect current baseline and prepare the normal
checks independently; candidate evaluation starts only after owner5 supplies a
coherent source+lock snapshot. Findings return to owner5; architect resolves
technical scope and lead owns shared windows/resources/publication. No new test
framework or separate dossier. The registered worktree and assignments are settled.

**Shortest verification/readiness path.** First verify the intended channel map,
semantic lock diff, formatting/hooks and builder's normal NixOS toplevel
evaluation/assertions. Actual pinned confctl exposes `confctl.machineKeys`, `machines`,
`buildPlan`, `inputsInfo` and `toplevel`; derive the key from the exact machine name, never
guess a key or use an unrelated generic NixOS fixture. Evaluate stable-consumer
toplevel derivation paths in a finite batch after builder passes, without
realizing every host. Force failed assertions and identify actual removed-option
errors; keep unrelated inherited failures explicitly separate. Recheck only
changed/failing configurations after fixes. Inspect builder's generated service,
boot/filesystem and embedded image-VM contract alongside warnings.

Commit all intended source and pass quick checks, then independent affected
review of the complete configuration series, channel diff, compatibility edits,
state/default preservation and no-migration conclusion. Use ordinary
`confctl build cz.vpsfree/machines/build` for the required exact-final-head build
after review, with existing monitoring and resource assessment. Prefer normal
substitution; unexpected local kernel/toolchain/source costs stop for assessment,
not a blanket fleet build. Do not execute `confctl deploy`, including dry-activate,
because it is still a remote deployment action and the user owns this stage.
Owner6 confirms this confctl build realizes both `confctl.build.<key>.toplevel`
and `autoRollback`, then records a local generation; it does not call remote
actions. Include both normal outputs in cost/identity evidence. Explicit `-y`,
`--max-jobs` and `--cores` are supported for the admitted build.
Any other host whose module was substantively changed needs its relevant
repository-required build, sequenced by actual impact rather than all-channel
realization. If an unrelated service needs a larger migration, report its exact
scope and keep builder delivery separate without claiming the whole fleet ready.

Hand off the final feature ref/head, old/new stable revision/NAR, exact builder
system closure and completed checks, remaining other-host limits, and the normal
deployment command for the user. Keep previous system generations available;
rollback is selecting the prior complete generation/branch input, not mixing
individual packages or upgrading ZFS pools. No rollback of persisted service
data is promised without its actual contract. Publish the feature branch only
through normal fresh-base/history/review checks; default integration remains
separately unapproved. No routine port report belongs in tracked configuration
docs; keep evidence here. No concrete26.11 configuration failure is established
yet. The next observable milestone is the channel-owned generated lock and
builder evaluation result, not a new whole-port campaign.

### Release-note assessment and configuration source release (2026-12-03)

Read both complete official note files at released channel commit
`ddb397fda8b255035d717e1d2b9170f57a8edfc7`:
[NixOS 26.11](https://github.com/NixOS/nixpkgs/blob/ddb397fda8b255035d717e1d2b9170f57a8edfc7/nixos/doc/manual/release-notes/rl-2611.section.md)
and [nixpkgs 26.11](https://github.com/NixOS/nixpkgs/blob/ddb397fda8b255035d717e1d2b9170f57a8edfc7/doc/release-notes/rl-2611.section.md).
Assessment source is vpsAdminOS `22f0369acc3113abc8a10091c5d45422746763f2`
and configuration `6ba37be4c43121170bc624da1505839348507f33` from cd4a3325.
Configuration's normal channel update succeeded; only nixpkgsStable changed,
to ddb with NAR `sha256-G8xrdE/SekvMGFcFUBT6yRhWtfuewfq9tCb70HiSy3k=`.
The earlier possible stale-lock bootstrap refusal did not occur.

**Sufficient CONFIG-SOURCE continuation, owner5; validation owner6.** The source
freeze from the first evaluation is released. Make these two bounded changes:

1. Add `modules/system/firewall.nix` to the NixOS-only list in
   `modules/module-list.nix`. Set `networking.firewall.checkReversePath =
   lib.mkDefault "strict";`, with a short reason: preserve the existing site's
   filtering when upstream changes its default to loose. Explicit false/loose
   settings still win; do not change firewall enablement, backend or rules.
   Use one shared module so standalone aitherdev and ordinary builder/container
   configs receive the same policy. The vpsAdminOS module list is unchanged.
2. In `modules/system/phpfpm-session-cleanup.nix`, replace the appended string
   with attribute-set `phpOptions`: `"session.save_path" = sessionDir pool;`,
   `"session.gc_probability" = 0;`, and
   `"session.gc_maxlifetime" = cfg.gcMaxLifetime;`. Remove unused `mkAfter`.
   Preserve directories, ownership, age, pool selection and all three rendered
   values. Actual callers are vpsfree-web, int.utils and int.kb; their machine
   channels all select nixpkgsStable. There is no old-channel caller requiring
   a new compatibility branch. Aitherdev's separate KB staging does not use this
   helper. Upstream explicitly still supports strings in 26.11, so describe this
   as the requested format migration, not an observed evaluation failure.

Quick acceptance uses formatting/hooks and the existing owner6 evaluation batch:
actual builder/shared defaults are strict, explicit false/loose overrides remain
effective, PHP pools retain the three values and tmpfiles owners/modes, and no
old-format warning comes from this helper. Establish the simple setting/override
semantics from actual source and ordinary public outputs; lead stopped optional
private module-stack reconstruction and synthetic mkDefault probes. Use the normal
public builder plus remaining50 candidate derivation evaluations after the owning
source pin, then relevant real output checks within the scoped builds. Inspect
generated PHP configuration and ordinary service validation, including PHP 8.5
quoting/hardening; do not disable upstream hardening. No query adapter or new test
framework is needed. After committed
source and independent affected review, normal builder `confctl build` remains
required. Build one representative direct PHP consumer, int.utils, with its normal
configuration; evaluate int.web/int.kb generated PHP/session contracts in the
finite shared-consumer batch. These checks cover the changed shared definitions;
they do not claim fleet runtime validation or authorize 51 full realizations.
Any differing service-specific failure returns to its owner before expanding work.

**Actual builder dependency.** Owner6's terminal first evaluation established
51 managed plus 3 unmanaged records; builder failed and the remaining 50 were
not evaluated. a136's image-builder `shared.nix` imports host ddb packages into
its embedded vpsAdminOS. Its imported `config/nix-channel.nix` uses
`system.preSwitchChecks`, but a136 omits the declaring pre-switch module and the
corresponding activation contract. Existing host owner4ae9350f4 already supplies
both. Lead accepts pinning only the configuration `os-staging`/`vpsadminos` role
to the reviewed, published stable-only successor of22f through normal
`confctl inputs channel set --commit os-staging vpsadminos <exact-revision>`.
Do not copy a module into configuration, invent an option or disable checks.
Keep staging, production and every other source role unchanged. The actual role
has42 managed consumers: builder plus29 containers and12 vpsAdmin services;
the other41 import the container module under full NixOS, so the embedded-OS
failure is demonstrated only at builder. Bind these normal consumers after the
one source pin; metadata also retains3 unmanaged org references. This real
dependency does not release parked H/K qualification or deployment.

**Applicable notes and disposition.** Complete note reading is followed by
bounded owning-source checks, not a claim that every service was runtime-tested.

| Note / actual consumer | Disposition |
| --- | --- |
| Scripted stage 1 removed; new daemon option; nftables runtime directory; RPF default | Host owner4ae9350f4 already restores SSH/console fragments, uses the daemon option and adapts runit nftables state while preserving strict filtering. Existing host and switch checks cover these contracts; final H runtime remains parked. CONFIG receives the explicit strict site default above. |
| GCC16 and kernel builder platform-field removal | Existing host/kernel owners already adapt builder metadata and GCC16 sources. The linked [GCC16 porting guide](https://gcc.gnu.org/gcc-16/porting_to.html) was read, including C/C++ warnings, C++20 and plugin diagnostics changes. Stable-only cleanup below removes old platform branches; it does not change retained kernels, C patches or compiler flags. |
| `bundlerApp`, `writeTextFile`, `replaceVarsWith` structured attributes; fetchurl strictDeps | Local bundlerApp consumers do not supply affected custom postBuild; os-bundler-app completion is a separate runCommand. Configuration IRC bot uses bundlerEnv, not bundlerApp. Relevant replaceVarsWith callers pass replacements, without forbidden strictDeps/structured overrides. The host passAsFile cases belong to ordinary derivations, not writeTextFile. No speculative override or blanket package rebuild is selected. Actual producer checks remain authoritative. |
| PHP8.5, quoting, harder PHP-FPM sandbox, attribute phpOptions | CONFIG helper migration above; no local pre-escaped PHP settings or PHP-FPM preStart override found. Preserve upstream hardening and verify real pool output. Pinned vpsAdminServices991c455b has its own supported string phpOptions in `nixos/modules/vpsadmin/webui.nix`; this is an external deprecation, not grounds for an unrelated vpsAdmin update. |
| PostgreSQL18 new-install default; PostgreSQL14/PHP8.2 removed; MySQL root auth_socket | Existing stateVersion values remain. Discourse explicitly selects PostgreSQL15. No removed package selection found. Actual pinned vpsAdmin database module selects MariaDB, so the MySQL/Percona-specific root-auth change does not apply to that database. No state migration is introduced. |
| nginx worker default, dav/rtmp removal; Grafana declarative datasource split | No local worker_processes/dav/rtmp directive or declarativePlugins setting found. Retain normal upstream defaults; do not install unneeded modules/plugins. Normal affected generated configurations still require validation. |
| Podman6 storage/network migration | Aitherdev's codex-lb uses ordinary OCI Podman with a named data volume and no custom graphroot/runroot/network override. Preserve its volume and port binding. Its eventual operator rollout must consider Podman's reboot/migration requirements; no migration/deployment is executed and builder has no Podman dependency. |
| ACME lego5 | `profiles/ct.nix` uses normal ACME integration with server=null; no raw lego flags or removed propagation option found. Preserve existing account/certificate state; no custom CLI rewrite selected. |
| OpenSSH hybrid host key; security wrappers require ELF; newuidmap capabilities | Host sshd renders configured host-key types generically. Declared custom wrappers target compiled qemu/LXC/cron/mail executables, not shell scripts. No local host-uid0 subuid mapping override is introduced. Generated-system/build checks retain actual key/wrapper validation; source inspection is not a new runtime receipt. |
| FUSE module opt-in; dhcpcd unprivileged query restriction; OpenSSL CA location | No declared affected host fusermount consumer or unprivileged dhcpcd query found in these owning sources. Containers' FUSE-device support is a different boundary. Retain normal NixOS CA configuration/explicit overrides; no broken custom CA path established. |
| eval-config extraArgs/check removal; vmTools argument changes; Python2/old builder APIs; removed/new services | Actual NixOS factory calls use specialArgs; vpsAdminOS's own extraArgs API is not the removed upstream argument. No affected vmTools override or removed API/package caller found in the bounded local definitions. New modules are not instructions to enable services. A source hit in a test workload or monitoring label is not a deployed service. |
| Nix2.35; nixexprs.tar.xz retirement; tmux3.8 | Retain normal daemon behavior. These input URLs are GitHub flakes, not the deprecated channel tarball. Aitherdev already sets mouse on and does not use removed display-panes -b; no arbitrary theme change. No extra tool-update campaign. |

### Sole-current-stable vpsAdminOS source package (sufficient, owner2)

The user's explicit support policy supersedes earlier older-nixpkgs compatibility
requirements in this design: the supported stable release is26.11. This does not
authorize stateVersion bumps, data conversion, removal of recovery evidence or
retirement of retained kernel/livepatch versions. Owner2 has exclusive final
worktree source/index/history ownership after lead allocation; CONFIG owner5
continues independently and later consumes the reviewed published successor.

**Host source boundary, logical host owner4ae9350f4.** Remove the port's support
for an externally supplied26.05 package set:

- `os/modules/services/misc/nix-daemon.nix`: remove the extra upstream module
  import/options probe and fallback option declaration. The26.11 module already
  declares it. Keep effective daemon default, explicit disable and activation.
- `os/modules/system/boot/{console,initrd-ssh}.nix`: remove only the release-number
  guards. Keep actual enable conditions, module ordering, all five checked SSH
  leaves, upstream authorization/secrets, cleanup and disabled-case laziness.
- `os/overlays/minify.nix`: use current GnuPG override arguments directly, with no
  old `pinentry` fallback. The exact ddb owning package
  `pkgs/by-name/gn/gnupg/package.nix` has no `pinentry` argument.
- `os/packages/linux/{generic,manual-config}.nix`: remove hostPlatform.linux-kernel
  reads, including extraConfig/preferBuiltin and metadata guards, using the
  current effective builder defaults (x86 bzImage, explicit target override,
  autoModules=true, preferBuiltin=false, defconfig default, empty extra platform
  config/flags and no DTBs). Keep direct extraConfig and structured overrides,
  target passthru and current build/install semantics. Remove the obsolete
  platform attrset arm passed to drvAttrs rather than preserving a dead fallback.
  Preserve retained kernel-version conditions, exact source/patch order and all
  .113 identity/refusal rules; these are not old-distro compatibility.
- `os/modules/services/livepatches/tests/default.nix`: exercise builder extraConfig
  directly; remove the old hostPlatform alternative. Keep rejection of a real
  unsupported config override. Do not weaken the K selector or qualify K here.
- `tests/host-nixpkgs-2611-eval.nix`: remove legacyNixpkgsPath, its old-runtime arm
  and result field. Preserve current enabled/disabled/once/order checks and the
  stateVersion26.05 fixture seed, which models persisted defaults on current NixOS.
  Remove obsolete claims/commands from `docs/os/{updates,testing}.md`.

Keep the initrd NSS-DSO presence loop, RPFilter missing-kernel-feature behavior,
certificate-free kernel-module aggregation and Ruby native ABI capability/refusal
checks: these preserve supported current package/kernel/runtime behavior, not
26.05 evaluation. Existing measured Ruby failure rationale and compound fork
source are unchanged. No new native API or blanket dependency update.

**Guest production boundary, logical guest owner780c20b.** Lead accepts removal
of port-added old-release build support: delete
`os/lib/nixos-container/stable/historical-nixpkgs.nix`, remove numbered25.11/26.05
template producers from `nix/flake/packages.nix`, and remove their dispatch cases
from `image-scripts/include/nixos.sh`. Keep current26.11 aliases and independent
unstable inputs, ordinary/impermanence pairing and complete generated input graphs.
Retire25.11/26.05 and their impermanence entries from the active list in
`os/configs/image-repository.nix`; do not leave routine jobs targeting removed
outputs or silently map an old channel to26.11. Retain inherited versioned
container-module exports/source files and persisted-state upgrade fixtures;
availability of a historical file is not a current support promise. Historical
test input pins, if still needed by those retained fixtures, belong to existing
test fixtures, not a production historical-input provider. Remove only port-added
old-producer expectations from affected template/image tests, without dropping
persisted-state assertions or turning old artifacts into26.11 evidence.

The resulting active NixOS image list is26.11 plus unstable, both variants.
Keep26.11 tags empty until the ordinary successful-template-build/tag-promotion
condition is met; keep unstable's own tag. Retiring active producers does not
delete published images or rewrite repository metadata. User owns image build
and publication. Tests must distinguish this active-list change from promotion,
reject old production channel dispatch and prove26.11 selects its intended input.

**Guide, chronology and recovery.** `PORTING.md` at repository root is the existing
authoritative guide. State current-stable-only support explicitly, require BOTH
official release-note sets and applicable linked migrations, and remove advice
to preserve older-package compatibility or use prerelease branches as supported
port targets. Explain that persisted defaults, historical evidence and actual
kernel/ABI contracts are distinct. Align `docs/containers/nixos.md` examples to
26.11 and remove new historical-build support claims while describing retained
historical files honestly. Lead applies the required prose pass to owner2's
complete guide diff. No second guide/dossier is created.

Fold host and guest corrections into their existing logical owners, advancing
their version chronology; update the existing guide owner18d87d08e. Preserve the
original22f/treec7ca and canonical/lineage backups. Replay unchanged version/gem/
runner and retained kernel successors with equivalence evidence; Nix-only cleanup
does not justify regenerating gems. Keep the primary3fdd input/K contract parked
unless separately allocated; configuration evaluates the successor with its
actual host ddb packages. No merge/deployment is implied by feature publication.

**Sufficient checks and evidence.** Owner2 supplies changed-file/history mapping,
quick formatting/hooks, current focused host evaluation and existing affected
guest/template pure checks. Verify enabled/disabled semantics and emitted scripts
stay equal on the current supported inputs, plus target/config/module metadata
equality after removing the old kernel-platform arm. Use retained producer facts
to reuse exact compiled/packed results; source equality alone is insufficient.
Do not rebuild kernels or rerun H/K merely because the files changed. Any actual
producer mismatch is reported with its smallest cause before costly work.
Check active image list, current producer aliases, ordinary/impermanence selectors,
old-channel refusal and generated lock integrity without acquiring/building old
releases. Complete independent affected source/history review after commits and
quick checks; prior22f review remains exact-scope historical evidence. Then publish
the exact feature successor for owner5's normal os-staging pin and resume the real
builder evaluation. Long build/resource admission stays with lead and owners;
the architect launches no target operation.

### Builder-first upstream freshness exception (2026-12-03, sufficient)

Lead selects retaining feature base
`8cab9a6003b2d039d35f37d7bfd17f3433802eda` for the reviewed source publication
needed by CONFIG. The freshly fetched staging head is
`a136df22632c164e0bcb225bfe20a900c4c41e3d`, ten commits and fifty changed paths
later. This assessment compares that exact range with frozen
`22f0369acc3113abc8a10091c5d45422746763f2`/tree
`c7ca05d4aeceefaf599fbe99408b7897076b9e21` and the selected configuration consumer;
owner2's stable-only successor remains subject to its ordinary final checks.
It supports the narrow builder dependency, not upstream merge readiness or a
general replacement of a136 on vpsAdminOS hosts. No omitted upstream commit is
discarded, declared integrated or silently adopted.

**Conclusion: no builder-required upstream change was found.** Across base→a136,
the image-builder module directory, `os/lib/nixos-container/`, image-repository
configuration, package exports, source-version helper and activation directory
are unchanged. `osvm`, `osctl-image`, `osctl-repo`, `osctld`, `osup` and `libosctl`
also have no source delta. The flake-output change passes inputs to checks; it
does not change the selected builder/container output interface. The actual
26.11 blocker remains the already-owned pre-switch module/activation correction,
not an omitted upstream fix.

| Omitted upstream change | Selected-consumer consequence and limit |
| --- | --- |
| Livepatch recognition, Python manager, assisted transitions, recovery and exporter reporting | CONFIG's `cluster/cz.vpsfree/machines/build/config.nix` adds only the root SSH key to the normal builder OS modules. Those modules select the default stable kernel6.12.120 (`os/modules/config/kernel.nix`, `os/packages/linux/{packages,available-kernels}.nix`; unstable defaults false). Numbered batches target6.12.113; the legacy range ends at6.12.89. Livepatch enable/load-on-boot defaults are true, but no batch matches and the utility takes its no-patches path. osctl-exporter defaults disabled and these modules do not enable it. Thus the newer manager/reporting behavior is not used by this embedded VM. The other41 managed os-staging consumers use `profiles/ct.nix`→`nixosConfigurations.container`, not the host livepatch manager. This finding does not cover deploying the feature to retained .113 hosts or their persisted transition/recovery records. |
| Ruby local-source isolation (`4bf1788a37ec2bddc4653fd5fe3bac6736e64938`) | a136 filters gem subtrees/shared files and local package recipes to avoid unrelated source changes rebuilding gems and restarting services. The feature retains the coherent whole-tree helper/overlay pair, containing the required files; upstream changes no gem implementation or dependency manifests in this range. Its own commit explicitly allows restarts on the first transition or rollback. Omission therefore retains broader build invalidation, with possible package-path changes/rebuilds/restarts; it is not evidence of missing builder functionality. Do not claim a136 derivation equality or restart-free rollback. |
| Primary/unstable lock update in a136 | CONFIG's `vpsadminosOsStaging` explicitly follows its own `nixpkgsStable` and `nixpkgsUnstable`; pinning that role must preserve these follows and all other channels. This does not prove every nested input is overridden: the builder uses `builtins.getFlake` on the source tree and mounts that source for image production. Bind the actual final builder/template input graph in the existing checks. No extra lock promotion is selected merely to reproduce the omitted updater commit. |

**Generation and recovery boundary.** Builder service/timer definitions, machine
JSON interface, VM start/stop/ensure cleanup, persistent disk/cache/log/repository
paths and repository publication command are unchanged in the omitted range.
No omitted osup or container/image state-format migration was found. Keep the
complete prior CONFIG revision/lock and available system generation as rollback
references, including its a136 source; do not reconstruct rollback by replacing
one source pin in the new26.11 graph. Preserve the builder's existing data and
image repository. Reverting a generation does not undo images already built or
published. The configured timer/postRun rsync remains existing operator-visible
behavior; evaluation/build here must not start it. Deployment and image
publication stay with the user.

**Completion path and review scope.** Owner2 includes the exact a136 range and
this exception in final source/history review, alongside stable-only cleanup.
No cherry-pick or rebase is required by this bounded assessment. After review
and exact feature publication, owner5 pins only os-staging normally; owner6
resumes the public builder plus remaining50 evaluations and the already scoped
real builds. Those results must bind the actual final source/input graph and
generated builder/guest outputs; earlier a136 or22f results retain their exact
scope. A newly demonstrated missing builder interface or state incompatibility
returns as that concrete source gap. Parked H/K qualification, host livepatch
rollout and upstream integration remain separate. This addendum is source
inspection only: no eval, build, VM, deployment or new target observation ran.

### CONFIG three IFD prerequisites (sufficient, 2026-12-03)

This completes the earlier bot-only disposition using owner6's saved d6d errors,
`config-eval-d6d51547-remaining/ifd-derivations.json` and the owning recipes.
Owner6 owns normal live public-installable/producer retention, cost assessment
and execution under lead admission. Historical paths below identify the recipes;
their former presence does not establish current validity. Bind the actual live
recipes/outputs against final coherent source/pins before costing or realization;
an unknown-path dry-run is not a usable plan or evidence of cold work/GC.

| Failed public consumer / owner | Exact allowed input scope |
| --- | --- |
| `cz.vpsfree/containers/int.vpsfbot`; `packages/vpsfree-irc-bot/default.nix` imports fetched gemdir | Only GitHub source fetch/unpack, revision `94ac4eb5a7caf0456fff7df86a44cae198463276`, recursive hash `sha256-v7m4mhpYs/P23cjiPm6XESAG5jIkoMBq5P1nTs0Lr6g=`. Historical producer `/nix/store/izqcj60q52yqvsr8m29syjlyxx4ihy21-source.drv^out` → `/nix/store/1aaq1p9pw33nzr814brab12dxnq7p0ld-source`. No gem or bot build. |
| `cz.vpsfree/containers/prg/int.log`; `packages/syslog-exporter/default.nix` reads Cargo.toml | Equivalent source-only allowance: revision `891db6b82ccd37e985507c654050143e165041a7`, recursive hash `sha256-eWPE7ZtE8d4+D8Jr0Dm40ykjoW6PBtLGqMI2GJLhDNI=`. Historical producer `/nix/store/nlyp0jics5cm2khyhwccbmwjx7jlm55x-source.drv^out` → `/nix/store/qb5az2g53qhzmkh6sn9fw2s93lyg1ppx-source`. The distinct cargoHash/vendor fetch, Rust compilation and package checks are not part of this prerequisite. |
| `cz.vpsfree/containers/int.web`; `modules/services/vpsfree-web.nix` imports configured source | Separately allow the ordinary no-compiler source-copy producer `/nix/store/yi084hr6j9dj95nxzglwynx8b7pv7ibl-vpsfree-web.drv^out` → `/nix/store/6pwpd1as2lrsaypn8n6nzdhim43x2lzz-vpsfree-web`, and its exact writeText prerequisite `/nix/store/w5fg0n6dfbmp10396fp59yql94ampj4k-vpsfree-config.php.drv^out` → `/nix/store/8bbjdvrqbg7zrwpis7mj4s2wm2n4lwk6-vpsfree-config.php`. These are ordinary derivations, not fixed-output fetches or the finished website. |

The web recipe only creates `$out`, copies locked web source
`7fec3e3ccc5a1aa41bad7f06f83d01fa6cd15fe9` (NAR
`sha256-AOCULuvrfGoWGTmOm2qbpop3vS6GGpOGwkpVnf3DZhE=`, historical
`/nix/store/k7bcc64j3syb14qkf9psrnhk908m0661-source`), then copies config.php.
The text producer writes only the existing PHP defines API_URL=`https://api.vpsfree.cz`
and ENVIRONMENT_ID=1. Preserve that source, content and copy order; there is no
configured-output fixed hash to invent. Its other direct dependencies are the
recorded no-compiler stdenv and Bash5.3p20; syslog additionally uses curl.
Ordinary substitution of these known tool dependencies may be assessed together;
unexpected local dependency builders stop. No Composer, PHP, Rust, gem, web
application or system realization is included. Additional web/photo/other inputs
encountered later are not implicitly covered by this copy allowance.

Use normal explicit realization of only these two FOD outputs and the web copy
with its text prerequisite. Nix verifies FOD hashes and the locked web source;
bind normal output identities and generated text/copy recipe. With tools present
or substitutable, expect seconds to a few minutes for fetch/unpack/copy, subject
to network and source size. Stop at the first changed source/hash/recipe, fetch
failure, unknown producer, unexpected dependency or resource boundary. Preserve
the failure; do not repair by changing pins, manually populating outputs or
relaxing the global evaluation policy. No target execution ran for this brief.

After final Vinyl/source pins are coherent, retry only these three failed hosts
through their ordinary public confctl outputs. Keep global/default IFDfalse and
the existing guarded evaluation first. If it still refuses the same already
realized input, the prior bot exception extends separately to that exact syslog
or configured-web import: one named-host evaluation may enable IFD with local
jobs0, remote builders empty and substitution/download access disabled. Any new
unrealized dependency stops; this permits reading the admitted result, not a
second realization campaign. Record each exception and preserve lock/source
immutability. Retain the31 earlier passes with their actual identity; reconcile
changed final identities and the separate17-host Vinyl correction without a
51-host replay. This changes neither product code nor the existing scoped
builder/utils/proxy build and review requirements.

### CONFIG Vinyl Cache owning-module port (sufficient, 2026-12-03)

Corrected owner6 result is31 successful evaluations,17 Varnish failures and3
IFD guards across all51 managed outputs. All17 Varnish failures import
`vpsadminServices` at `991c455b1d515886642e680939fc2a5db8d39e87` through
`cluster/cz.vpsfree/vpsadmin/common/all.nix`. Its
`nixos/modules/vpsadmin/varnish.nix` defines `services.varnish` under `mkIf` and
selects `pkgs.varnish80`. ddb declares neither usable interface: the module is
`services.vinyl-cache`, and the old package alias throws an EOL error. A false
`mkIf` does not make an undeclared option valid. Only prg/proxy enables the cache;
the other16 are five DNS containers and eleven vpsAdmin services. Removing or
disabling the cache would break the proxy's API/auth UNIX-socket backends.

**Ownership, baseline and inputs.** Lead authorizes owner5 to carry CONFIG-SOURCE
through this narrow vpsAdmin dependency in an isolated registered worktree.
Choose a module-only branch from exact selected991c. Owner5's fresh completed
fetch found master `89d6bd6d95bd5d3e0c5154087af186619512823d`,24 commits/174 paths
ahead; varnish module, module list and lock are byte-identical. Its other changes
include nodectld modules, overlay/flake and substantial application/test code.
There is no required Varnish fix to obtain by pulling that unrelated delta into
the deployed consumer. Preserve those upstream commits and identify this as a
limited consumer branch, not upstream merge readiness.

CONFIG channel `vpsadmin`, role `vpsadmin`, owns `vpsadminServices`. After the
module fix is reviewed/published, owner5 uses normal
`confctl inputs channel set --commit vpsadmin vpsadmin <exact-revision>`.
Keep its `nixpkgsStable` and `vpsadminosStaging` follows, every other role pin,
application/gem sources and both repositories' unrelated inputs unchanged.
The vpsadminWebui and notification-template inputs follow this source indirectly;
include those actual edges in lock review and consumer evaluation. The new
vpsadmin-webui1 previously passed and is not one of the17 failures.

The requested supported production context is CONFIG26.11/ddb. The retained
provider root follows vpsadminos to nixpkgs
`94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd`/26.05. Later exact CI evidence below
shows that this input already declares Vinyl Cache and selects9.0.2; its release
label is not proof of API incompatibility. The retained CI fixture can be checked
in its actual input context without adding old-release product branches or
changing the support policy. General root-input refresh/integration remains
separate; actual checks, not the label, determine this fixture's coverage.

**Owning module fix.** Keep the public `vpsadmin.varnish` facade and generated
VCL intact; its established name need not become an old-release compatibility
branch. Target `services.vinyl-cache`, use its normal current package default
(`vinyl-cache_9`,9.1.0 at ddb), and update option cross-references/explanations in
the edited module. Preserve enable/default-false, backend selection, pass for
non-metrics API requests, metrics60-second TTL, and normal authorization/cookie
cache exclusions. Keep upstream config checking, DynamicUser and hardening.

ddb's `checkedAddressModule` wrongly requires non-null port for UNIX listeners
while its assertion requires null. Use the existing supported command-line
interface for UNIX listeners only: detect absolute or abstract UNIX address,
set `listen = []`, and append one shell-escaped `-a <address>[,mode=<mode>]` via
`extraCommandLine`. Preserve assertions that UNIX port is null and abstract
sockets have no filesystem mode. Use the ordinary `listen` attrset for TCP so
its validation remains intact. Do not supply a fake port, remove assertions,
replace the upstream service module, or add a generic compatibility layer.
Document this exact current-release defect beside the narrow workaround.

**CONFIG runtime ownership.** Preserve `/run/varnish/vpsadmin-varnish.sock`, its
0666 mode, all nginx references and HAProxy backend sockets. Replace the obsolete
tmpfiles rule requiring user/group `varnish` with service-owned runtime-directory
creation on `systemd.services.vinyl-cache`: its RuntimeDirectory must contain
both the upstream package's `/run/`-relative `stateDir` (`vinyld`) and `varnish`,
mode0755. When overriding the upstream scalar with a list, retain that original
directory explicitly. The current service's `vinyl-cache` dynamic user/group
then owns both directories. Remove the unused old varnish-group membership for
the already-disabled exporter; keep that exporter disabled and leave monitoring
metadata/ports alone. Its separate upstream implementation still references
removed Varnish options, so enabling it is not part of this package.

**Storage, security and rollback.** There is no configured persistent cache or
external VMOD here. Both official8.0 and9.1 manuals specify default100m in-memory
storage plus default transient storage; preserve the absent custom `-s` flags.
The new package's work/VSM directory is `/run/vinyld`, distinct from the retained
socket directory. Cache contents are disposable and cold after restart/rollback;
no database, application data, stateVersion, disk or stored-image change follows.
Keep complete prior CONFIG/source lock and system generation for operator rollback;
the old generation reinstates the former service/runtime-directory configuration.
An eventual proxy switch replaces the service and can interrupt requests; do not
claim live socket takeover or execute deployment here. Upstream9.0 renames Server,
Via and X-Varnish branding and fixes absolute-form URI handling; preserve the
security fix, without promising header-byte equivalence. The actual generated VCL
uses none of the removed/deprecated storage_hint, req.ttl or synthetic constructs.

**Checks, docs and release.** Modify only the owning module, relevant existing
`tests/oauth-client-log-protection` module/native fixtures and their instructions,
plus CONFIG frontend ownership and the generated role pin. Reuse its module
evaluation/Python assertions and cache test, moving service projections to
`services.vinyl-cache`, binary to `vinyltest` and VTC command names to current
`vtest`/`vinyl`. Preserve all existing metrics hit/miss/TTL, OAuth wire-value and
authorization/cookie non-caching assertions. Add focused valid UNIX/default-TCP,
disabled-module and invalid UNIX-port/abstract-mode assertions in that existing
fixture; no test framework or application suite expansion. Inspect the actual
generated service command/runtime directories, and keep the upstream real VCL
syntax check. Normal package fixup moves sbin to bin; no binary-path wrapper or
package rebuild workaround is justified.

Owner5 runs formatting/hooks and the focused current-input checks; owner6 then
evaluates the17 failed public consumers plus the indirect followers affected by
the pin, keeping existing31 successes for their actual scope and reconciling
final identities. After committed-source independent affected review, include
the real prg/proxy build/VCL check and existing native cache assertions in the
impact-scoped plan, alongside already-required builder/int.utils. This adds no
fleet realization or H/K prerequisite. Assess actual producer availability/cost
before execution; stop on the first new owning interface or cold-build gap and
batch related corrections. Runtime systemd switching remains untested until
the user's later rollout. Existing IFD/cost diagnosis stays with owner6.

Evidence: selected upstream source is
`/nix/store/20f0xzpzcavf2jd768lkr8w958c1bykc-source`, particularly
`nixos/modules/services/web-servers/vinyl-cache/default.nix`,
`pkgs/servers/vinyl-cache/default.nix` and `pkgs/top-level/aliases.nix`.
Read the linked official [9.0 migration](https://vinyl-cache.org/docs/9.0/whats-new/upgrading-9.0.html),
[9.1 migration](https://vinyl-cache.org/docs/9.1/whats-new/upgrading-9.1.html),
[8.0 daemon manual](https://vinyl-cache.org/docs/8.0/reference/varnishd.html),
[9.1 daemon manual](https://vinyl-cache.org/docs/9.1/reference/vinyld.html) and
[native test manual](https://vinyl-cache.org/docs/9.1/reference/vinyltest.html).
Exactddb `pkgs/stdenv/generic/default.nix` registers `move-sbin.sh`. This corrects
the earlier release-note assessment's missed Varnish consumer; no architect
evaluation, realization, build, source amendment or target action was performed.

### Final two WebUI source imports (sufficient, 2026-12-03)

Final CONFIG `8760a058a336c21492c68b96749d5b6ceb9dda9f` with provider
`eb1d25a3cdfb6f2a6ddf807c721e5193af566857` has21 passing selected consumers,
int.webui1 stopped at an additional IFD guard, and int.webui2 unrun. Both import
`${vpsadmin-source}/webui` through provider `packages/webui/default.nix`.
The saved `config-final-consumers-8760a058/webui-source-derivation.json` identifies
the additional ordinary source stage:
`/nix/store/97j24d6a8ba5w7m03pdmrzzg81ijfl30-vpsadmin-source-eb1d25a3cdfb6f2a6ddf807c721e5193af566857.drv^out`
→ `/nix/store/khg6kyvf321jvq7zkk7s8ngajvvhkwsq-vpsadmin-source-eb1d25a3cdfb6f2a6ddf807c721e5193af566857`.
This is an additional explicit scope decision, not an implied extension of the
three earlier prerequisite allowances.

Its actual `packages/source/default.nix` filters only `.gems`, `.git`, `result`
and `tests` directories, retains normal unpack/fixup, has a no-op buildPhase,
copies the source tree, and writes the exact eb1 revision plus newline to
`api/.git-revision`, `console_router/.git-revision` and `webui/.git-revision`.
Input source is the recorded filtered
`/nix/store/lcpqw6s0qab3dwmj2kc7vv8kcmxfik7w-wwy3m0mvg1wpjkyf0160xjhm8qrvan82-source`.
There is no fixed-output hash to invent. Preserve these recipe and revision
semantics; do not omit normal fixup or patch the consumer to bypass staging.

Lead's completed bc865743 ordinary six-output cost/retention already includes
this exact97j producer as a required builder/utils/proxy system dependency.
Reuse that live identity and plan; do not repeat source instantiation/costing.
Owner6's pending assessment of654 local recipes and369 substitutions is not
build admission. Once admitted, realize this stage through that already-required
system work, or an exact dependency-only slice of the same assessed plan if the
two evaluations need it first. Either route realizes it once and reuses the
result. The source copy/fixup itself should take seconds to a few minutes with
tools available; dependency transfer/cold cost comes from the existing plan.

The direct stdenv-linux5h52/Bash5.3p20 inputs are part of the recorded recipe.
Unlike the earlier web copy, this stdenv carries compiler tools; that permits
neither an unassessed compiler build nor an application build. Normal substitutions
of its exact assessed tools may accompany the stage; unexpected local toolchain
or other dependency production, changed source/recipe/output, or resource limits
stop before expanding work. Copying API/console source is not API execution or
an application upgrade. No Composer, PHP, gems or additional source inputs are
included in this prerequisite decision.

After the stage exists, retry only ordinary public outputs for
`cz.vpsfree/vpsadmin/int.webui1` and `cz.vpsfree/vpsadmin/int.webui2` on frozen8760.
Keep global IFDfalse. A named-host offline evaluation may enable IFD solely to
import this admitted source, with local jobs0, remote builders empty, substitutions
disabled and input downloads disallowed. int.webui1's existing exact guard is
already recorded; int.webui2 can use the same explicitly named exception because
the source/package path is identical. Any later unrealized Composer/source or
other IFD dependency stops and is reported; do not retry an expanding chain.
Retain the21 passes and the separate native VCL/cache/OAuth result within their
scope; neither proves system build or deployment. Owner6 owns execution under
lead admission. No architect target action, new cost campaign, product edit,
H/K qualification, deployment or integration is performed by this clarification.

### Provider CI services fixture correction (sufficient, 2026-12-04)

Owner5's exact run47178450903/attempt1 at publishedeb1 diagnosed an omitted test
consumer port. The selected120 scripts yielded119 failures/1pass;117 failures
waited on shared API readiness. In `services-up`, waiting900s for absent
`varnish.service` is directly proved. Its shared fixture still creates
`/run/varnish` for old user/group `varnish`, while the selected Vinyl service uses
its own dynamic identity. API proxy502 and WebUI500 were observed, but missing
Vinyl journal/socket-permission data prevents proving that ownership explains
every failure. Preserve that limit; the successful service-start message alone
does not establish socket acceptance or API readiness. Owner5 reports historical
teardown reconciled, without a remaining resource action.

**Actual context and source scope.** eb1's test outputs pass root nixpkgs.outPath
to the existing vpsAdminOS framework. Locked provider OS is
`e9d55bada43c888ae91139d549d156a0831817de`, nixpkgs is
`94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd`. The actual CI VM is26.05pre-git,
kernel6.12.118, with
`/nix/store/li3v1gy86llgnwyxgcq2k93aqqkks1bz-vinyl-cache-9.0.2`, and its console
records Vinyl Cache starting. No unknown-module error occurred. This corrects
the earlier blanket default-root limitation; it neither expands production
support nor justifies an input refresh. CONFIG's exactddb9.1 native/module and
system-build evidence remains valid for unchanged production bytes.

Lead releases owner5's smallest correction, confined to
`tests/configs/nixos/vpsadmin-services.nix` and `tests/suite/services-up.nix`:

- Replace the old varnish-user tmpfiles rule with the accepted site semantics:
  `systemd.services.vinyl-cache.serviceConfig.RuntimeDirectory = lib.mkForce [
  (lib.removePrefix "/run/" config.services.vinyl-cache.package.stateDir)
  "varnish" ];`, mode0755. Preserve upstream state directory, dynamic user/group
  and hardening; keep existing socket path0666, HAProxy backend and frontend
  references. Do not introduce a static old user, fake unit or compatibility arm.
- Change the existing service readiness assertion to `vinyl-cache.service`.
  In that same example verify the UNIX socket exists with mode0666 and that
  its parent is0755 and owned by the active service's resolved user/group;
  derive the identity from the actual service rather than hardcoding a UID.
  On failure, capture bounded unit status/journal and directory/socket stat in
  the existing test output before raising. This closes the missing direct
  observation without a general hook/logger or new harness.
- Preserve existing API describe/documentation, proxy/direct HTTP, WebUI private
  file rejection and all other readiness assertions. Correct the misleading
  WebUI example label to nginx/HAProxy if touched; that route does not traverse
  the cache. Product VCL and the separately passed metrics/OAuth/authcookie
  fixture are unchanged. Do not relax readiness/timeouts or mask502/500 failures.

**Sufficient checks.** Quick formatting/hooks and normal existing services-up
fixture evaluation must bind the actual94c-selected service name, package,
runtime directories, socket endpoint and unchanged security configuration.
Use the normal test derivation/rendered script; no private factory adapter.
After the focused commit and independent affected source/history review, run
only existing `./test-runner.sh test services-up` in that same retained root
context under normal resource/monitor admission, with the established failure
stop option where supported. Expect one services VM/nested service containers,
minutes to tens of minutes when its closure is available; a timeout or distinct
remaining readiness error stops this batch and returns its direct diagnostics.
Reuse available runner/package/image components; assess only changed fixture
assembly where needed. Unexpected kernel/toolchain/source production stops;
no standalone cost campaign or full120-script rerun is selected. If actual94c
context cannot be exercised, report that gap rather than substitute ddb and
claim CI repair proved. An unchanged production module/VCL does not require
repeating the ddb native/site/system builds solely for this test-only change.

**History and recovery.** Append one focused fixture commit after publishedeb1;
preserve that ref and CONFIG8760's exact pin. No production module, application,
root lock, configuration source/pin or product documentation change is needed
for this correction. Lead owns publication/CI selection and final acceptance;
the existing broad CI selector is not narrowed as a workaround. Whole-history
review must explicitly see the fixture-only diff and retained consumer pin.
No downstream repin/rebuild follows unless actual consumed product bytes change.
No deployment, merge or lifecycle action is released.

Retained evidence is owner5's ignored
`vpsadmin/.gems/ci-47178450903-attempt1/`: `jobs.json`, exact selection log, and
`test-logs/os-test-services-up-3cba672b/{test-runner,services-shell,services-log,services-console}.log`.
Artifact ZIP SHA256 is
`bb8b10d0d51b99d46a846d80c2ec1a37b4e0978695876bd002548f8d6c5338d1`.
This brief used saved evidence and bounded source reads; architect ran no
evaluation, build, source implementation or target operation.

### vpsAdminOS main-CI repair (active investigation, 2026-12-04)

The user's instruction to investigate and fix vpsAdminOS CI reopens the two
main-CI failures and the preparation/deadline question recorded in
[K-evidence.md](K-evidence.md#mainci47173537573-attempt1-accepted-bounded-diagnosis-no-new-execution).
Prior CONFIG/provider/PORTING packages are accepted. This work does not reopen
unrelated H/K qualification or change CONFIG8760's consumed source.

Use the existing visible `vpsadminos-final` worktree, clean published
`5b9decb3ab1f153419a8e1c36a3e5e9b506127f8`, code parent
`02d752780f25ebb62f471d8380b9d7e6626dd6d3`. Preserve these revisions and the
externally consumed 02d boundary. Lead decides any necessary history disposition;
the later user-authorized rebase disposition below supersedes the earlier
baseline hold. No automatic downstream repin, deployment, default integration
or lifecycle operation is part of this package.
Retained team ownership and mandatory independent review supersede the older
single-agent wording in `docs/os/patch-series-policy.md`.

**Evidence and ownership.** Run47173537573/attempt1 at02d passed build/cache;
its350-minute test step contains107 successful tests, two actual failures and
three incomplete tests. Tracing's positive perf callgraph record segfaulted;
watchdog dispatch exhausted its120s shell deadline without internal phase
evidence. Persistence-upgrade, NFS cancellation and resilience are incomplete,
not proved failed. Historical runner residue was reconciled absent; no cleanup
action follows from those old PIDs. Reuse the exact saved logs/artifact rather
than fetching or observing that terminal run again.

- Owner2 owns perf source/symbol diagnosis and the smallest exact-binary
  discriminator. Its installed7.3.7 binary and source archive are locally present;
  missing inline DWARF alone does not justify rebuilding. The saved strace proves
  a signal after output-header writes/close, not its C fault site. Do not select
  a different perf/kernel merely from version numbers. Preserve positive record,
  callgraph/symbol, tracing-kernel and isolation/security assertions.
- Owner6 owns watchdog phase diagnosis and preparation/deadline analysis. Reuse
  the existing phase recorder/host-side failure collection for a missing dispatch
  witness; preserve action guards, unknown-result reservations, lifetime lock,
  independent holder release and existing deadlines. A dead client does not
  prove daemon completion. Preparation20:17:40 to first test23:54:33 is elapsed
  critical-path time; do not sum overlapping builds or infer an avoidable cause
  without the actual workflow/runner evidence.
- Architect owns this brief and releases independently settled source/check
  boundaries. Owners2/6 prepare and implement their assigned fixes in lead-owned
  source/index windows. Lead owns monitoring, resource admission, final review,
  publication and acceptance. No architect target operation is needed.

**Verification and acceptance.** Start with saved evidence and bounded owning
source. When evidence cannot identify a fix, add the smallest diagnostic to the
existing failing test; one focused run must answer a named uncertainty. No
blind retry, blanket timeout increase, expected-failure conversion or weakened
positive assertion is selected. Use ordinary local syntax/unit/fixture checks
appropriate to each patch, then committed independent review before long tests.
Runtime checks use existing focused tests and exact warm outputs where available;
source/native/kernel acquisition or production needs an explicit dependency,
retention, resource/cost and stopping plan. Stop unexpected local kernel or
toolchain builds; a saved store path is not a present availability guarantee.

Fix-related checks may proceed independently. Before a whole-suite retry, batch
the related fixes and establish whether preparation is necessary work or an
avoidable scheduling/cache/runner problem. Preserve107 passes in their exact
scope; selected reruns do not establish full CI or replace the three incomplete
requirements. Acceptance requires a supported perf record path, a bounded
watchdog result with trustworthy phase/cleanup evidence, and a reasoned CI budget
or preparation correction supported by measured phases. If a focused diagnostic
exposes a different product fault, return that concrete boundary for the smallest
owning fix; do not broaden into kernel/livepatch qualification.

#### Watchdog dispatch diagnostics (sufficient source brief)

Owner6's bounded investigation and the actual `runtime.py`/`test.rb` confirm
that the dispatch scenario has no phase witness, although the preceding
`lean_guard` uses an existing `Diagnostics` recorder. Release this independent
diagnostic correction to owner6 within lead's source/index window. Files are
`tests/suite/rtnl-watchdog/runtime.py`, `test.rb` and the existing `README.md`
paragraph about timeout diagnostics. No product/controller, test selector,
kernel configuration, workflow or input change is needed for this correction.

Enable the existing recorder for dispatch through the same diagnostic-path
environment variable and a fresh per-example filename on the shared mount.
Keep its bounded JSONL/current/snapshot files, existing90s snapshot, process
identity observations and success JSON stdout. Reuse `phase`/`traced_phase`
and the host-side failure read; do not add a guest recovery command or a new
logging abstraction. Trace these existing boundaries closely enough that an
unreturned operation is identifiable:

- Container setup and actual run identities; watchdog/driver startup and
  warmup; holder/writer startup and distress.
- Daemon acceptance, manipulation-lock overlap and fresh-grant assertions;
  independent holder release, each holder/writer wait, changed real runs and
  serialized old-run guard rejection.
- Continued unknown reservation after remote completion, reconciled isolated
  driver disposal, sentinel checks, and final cleanup operations individually.

Track the known driver, holder and writer PID/start identities with the existing
facility, alongside watchdog and command observations where available. Missing
identity/snapshot data is reported as unknown, never proof that a process ended
or remote effects completed. Phase timestamps locate elapsed time but do not
prove a causal bottleneck by themselves.

Preserve the exact action order, positive assertions and waits. In particular,
`Driver.stop` still refuses unknown remote effects. Its
`finish_reconciled_unknown` group disposal remains reachable only after the
actual new container runs and serialized old-run rejections prove completion;
retain the product's unknown reservation until disposal. Never infer that
closing transport or killing a client cancels daemon work. Do not copy the
lean-guard cleanup policy into dispatch, skip reconciliation, free a product
slot, replace the lifetime lock, or introduce a mutating retry.

On an original scenario error, diagnostic publication or cleanup failure must
remain secondary evidence and the original error must propagate. Keep cleanup's
existing ownership/refusal order: preserving the primary error does not permit
continuing container cleanup past an unresolved driver refusal. With no original
error, a cleanup/publication error still fails the check. Diagnostics are not a
reason to hide a failure or manufacture successful cleanup. Host-side evidence
read failures remain secondary and must not issue another guest command.
Preserve the preceding incomplete-lean-guard refusal before dispatch.

Quick checks are Python/Ruby syntax, formatting/hooks and inspection of the
normal rendered fixture/script when needed; no private factory adapter or new
harness. Review the committed small diff before runtime. The focused next
check is existing `./test-runner.sh test rtnl-watchdog`: one stable-kernel VM,
2048MiB/2vCPU, existing sparse tank disk and static BusyBox fixture, all nine
examples and current assertions. Expect minutes on a warm closure; keep the
120s dispatch shell limit (including the runner's reserved synchronization time),
other per-command limits and ordinary outer runner timeout. Build only the
existing test fixture module against the exact cached stable development output;
stop unexpected full kernel/toolchain/source production. Lead admits the normal
preparation/resource plan and monitored run. A pass establishes focused behavior,
not the former whole-CI scheduling context. A failure must identify the last
phase and available process/daemon evidence, with original error and cleanup
limits; use that result to choose the smallest actual fix.

#### Preparation/deadline checkpoint (cause mapping still open)

Owner6 measured preparation20:17:40.0071307Z to23:54:33.1010290Z as
3h36m53.094s, leaving2h09m35.250s of runtime before the step timeout. The saved
prebuild log has747 distinct build announcements, including two full6.18.49
kernel producers and two i686 GCC16.2 stages. No same derivation was announced
twice; the interleaved log lacks per-producer timestamps. Thus cold closure work
is established, while duplicate preparation and individual elapsed costs are
not. The default-OS cache job does not cover every selected test configuration.
Owner6 is resolving those concrete producer/cache origins before proposing a
workflow/runner correction. No deadline bump, prepare-only framework, new build
or whole-suite retry is released by this checkpoint.

#### User-authorized final-branch refresh (superseding baseline hold)

The user's instruction, "if you have fallen behind the default branches,
rebase," supersedes the earlier retained-baseline decision. Lead assigns owner2
the exclusive OS Git/rebase window before owner6 edits: refresh
`vpsadminos-final` onto fresh `origin/staging`. Owner5 owns the disjoint final
provider and CONFIG refreshes onto their fresh `origin/master`. Historical
intermediate worktrees stay untouched; use the visible final worktrees. Preserve
old exact heads/consumed refs and their evidence, including02d/eb1/8760/5b9.
Rebase does not automatically alter downstream input pins or authorize default
integration, deployment or a blind branch replacement. Lead schedules publication
after reviewed equivalence/delta evidence and truthful patch provenance.

Owner2 returns actual affected file/input and conflict differences before fixes
are selected. The watchdog brief remains sufficient in principle but its source
window waits for that comparison; owner6 continues read-only preparation/cache
mapping. Old02d runtime failures and exact perf symbols retain their historical
scope. Do not relabel them as new-head results or require rebuilding obsolete
closures merely because their paths appear in the old receipt. Any material
change in the owning test, runtime, native package or kernel must be reconciled
in the relevant brief before the focused probe. Unchanged paths can reuse their
source analysis and retain the same next diagnostic without repeating inventory.

#### Perf first-fault diagnostic (sufficient conditional check brief)

Owner2's exact binary/symbol inspection establishes that usable local debugging
inputs already exist. ELF `/nix/store/b1bbja8bddhq5if9jlg82kisy0x53smp-perf-linux-7.3.7/bin/.perf-wrapped`
is12119032B, SHA256
`94a7ec95489536a0d00e4192881613d7d9437b5405b26cec7709b46d64fed075`;
its debug object is16514384B, SHA256
`b8498a5f3f5882716cd2635fcb516e08161612416ff3a9f1051db3554b54b0d8`.
Both GNU build IDs are `6edcf264433220e45d9ef92cf3823c63f99d45e6`.
Explicit GDB `symbol-file` resolves source; automatic debug-directory lookup
alone did not. The local7.3.7 source archive and existing GDB17.2/binutils2.46
avoid a symbol rebuild/acquisition. Source inspection narrows the post-header
path to record/session teardown but does not choose a crashing C instruction.

After the rebase comparison, owner2 prepares one normal single-test metadata
and no-build cost/retention assessment, preserving the selected cache/provider
and global IFDfalse. Use the existing `evaluate-tests.nix` testJson route with
CI test configuration for `kernel/tracing-tools`; no alternative factory or
whole-suite evaluation is required. The old qpb JSON derivation is only a saved
identity. Original kernelm6cb/initrd0csj/system6w56/squashfsiysc/traceworkaxk6
are missing locally, and old JSON output/remote availability is not established.
Bind the actual current producer and every required closure rather than treating
those recorded paths as available. Reuse unchanged exact components. If rebase
changes the causal package/test path, state that difference and select the
current supported reproduction; a separate old-closure campaign is not automatic.
Stop unexpected local kernel/toolchain production or unassessed dependencies.

The missing witness is the first native SIGSEGV before perf's own handler.
Use the existing tracing6.18.49 VM/container setup if retained by the rebased
source, with the exact selected perf binary and tracework in its original cgroup
and tracing namespace. A debugger as the tracer's parent inside that same
container is narrower than changing global core-pattern policy. One attempt
uses the original positive record flags and `cycles:u`, the first hardware
event that actually crashed; leave the production test's five-event acceptance
loop unchanged:

```text
.perf-wrapped record -q -B -N --no-bpf-event --no-buildid-mmap --all-user
  --user-callchains --synth mmap -e cycles:u -F99 -g --call-graph fp
  -o /tmp/perf.causal.data -- tracework 3
```

Run GDB in batch with startup/auto-load and debuginfod disabled, explicit matching
symbols, ASLR unchanged, and `handle SIGSEGV stop print nopass`. Capture all-thread
backtraces, registers, process mappings and instructions around PC at that first
stop. Preserve the wrapper's tool PATH and existing perf-paranoid save/restore
contract. Account for the debugger/inferior and workload through ordinary owned
guest teardown; stopping at the fault is not evidence that every child exited.
Do not grant extra tracing rights, run on the host as equivalent evidence, or
replace a positive usability/security assertion with debugger success.

The actual plan must include debugger/debug closure availability and transfer,
fixture assembly and the existing VM disks. Owner2 estimates8GiB guest memory,
4GiB shared memory/2vCPU plus debugger overhead, existing10GiB sparse tank and
up to16GiB filesystem pending the actual graph/resource check; these are a
proposal, not measured current headroom. Prior complete tracing run was514.19s,
its five-event positive attempt153.37s. A single3s workload plus boot/setup/debug
should take minutes on warm inputs. Retain normal finite runner/command limits
and lead's admitted resource ceiling. Stop after the first useful stack or a
concrete ptrace/input/output limit, not a series of unmodified retries. A denied
probe or non-reproduction leaves the old fault unresolved and is not a pass.

Owner2 owns check preparation and subsequent smallest source fix. Lead admits
metadata/cost and later monitored execution; no architect eval/build/VM launch
is performed. Functional patch choice remains open until the native witness
or a demonstrably applicable upstream correction identifies the defect.

#### Rebase lock conflicts: preserve input roles (sufficient, 2026-12-04)

Lead confirms that ordinary role-preserving resolution needs no new user choice.
Owner2's OS rebase onto fresh staging
`7d55f313f9cfbc84105a6d9a7fccb8aa6f592803` stopped at the first host patch's
`flake.lock`. Structured stage comparison proves that the feature changed only
the primary node, while upstream changed primary and independent unstable nodes;
all other nodes and root edges are equal. Resolve as incoming stage2 plus only
the feature stage3's complete `nixpkgs_2` node:

- Root `nixpkgs` keeps feature `release-26.11`, revision
  `3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495`, lastModified1796113894,
  NAR `sha256-xcFPCx9jwVrzyrPS6SuFmnaHUbNlw9C5qQWEfx/ksBg=`.
- Root `nixpkgsUnstable` takes upstream `nixos-unstable`, revision
  `c555305170f8bdcc9d420912c04cdf3d6d61d08c`, lastModified1796087880,
  NAR `sha256-P2MPChVGraSc3Lt8RCUpTwu07reSinLxqmVV/rzq2io=`.

Keep the feature's matching `flake.nix` URL. Do not select upstream's26.05
primary, replace the whole lock with either side, or regenerate unrelated nodes.
Verify exact complete-node/root/follows/version equality outside that primary
replacement. This preserves the settled port target while accepting independent
upstream work; it does not resume the parked ddb host-input/K-selector refresh.
The ref name alone still does not establish a prerelease or defective snapshot.
Old5b9 and failed02d backup refs are retained by owner2.

Owner5's CONFIG rebase onto master69132035 likewise preserves the feature's
`os-staging` role at exact02d and accepts upstream's independent `staging` role
at exact7d55. Keep the feature's stableddb and provider-eb1 nodes. Resolve actual
role-to-node edges with their complete original/locked tuples and verify only
the intended semantic differences; no confctl channel refresh is needed for
conflict resolution. Pins to newly rebased OS/provider heads require a separate
later assessment. For the provider's three-line fixture overlap, retain the
corrected Vinyl service/ownership/security assertions and independent incoming
readiness order; return a genuinely incompatible behavior rather than choosing
a whole file. No root-input refresh or application redesign follows.

Owner5 also confirms the firewall rationale against actual old02c and newddb:
the old default `true` means strict; the new default is loose. The shared
`mkDefault "strict"` preserves site behavior and ordinary explicit overrides.
The existing no-RPFILTER `mkDefault false` branch can conflict at equal priority,
but no affected site failure is established. This observation does not authorize
an unrelated policy change during rebase.

**Preparation follow-through.** Owner6's saved-source mapping identifies15
intentional6.18.49 release-specific tests, including the tracing config. The
two kernel producers are proven distinct identities but their recipe difference
is not yet bound. i686 GCC work has a real consumer: the static compat helper
used by memory-view/loadavg syscall assertions. Do not drop those positive tests
or declare their compilers redundant. The runner already selects/prepares once,
roots the resulting JSON/closure and uses that exact prepared state at runtime.
Further saved-log scanning cannot establish per-producer timings. After rebase,
bind the selected expensive kernel/helper recipes to build/cache output coverage
with one bounded metadata assessment. Prefer adding missing existing output
coverage to the normal cache job if it explains the gap; otherwise state the
necessary cold preparation and phase budget. No timer increase, duplicate-build
fix, new prepare-only subsystem or build launch is selected yet.

#### Retained livepatch qualification prose conflict (sufficient)

Owner2's rebase stopped at K v5 with eleven evidence/status conflicts solely in
`docs/os/livepatches/6.12.113.md`; K code merged mechanically. Incoming staging
contains newer, genuine canonical qualification evidence absent from the old
port base. Preserve it together with the port's different input scope; neither
side's blanket status wording is a faithful merge.

Retain the incoming b56e13/c020 exact-source records, all five canonical artifact
inspections, ordinary target-kernel CI and fresh-capture24-row success, source
links and unchanged evidence identities. Keep development-short qualification
distinct from release-duration aging, separately required older-boot pairing,
and the assisted-manager/already-loaded legacy-release-1 path. These successes
remain valid for the recorded artifacts; the26.11/GNU16 producers do not inherit
them. Current rebased producer identities are unevaluated, and their matching
artifact inspection/capture/runtime qualification remains pending. They are
unavailable for rollout without that evidence and separate operator approval.

Use a concise opening qualification-scope subsection and explicit
recorded-canonical labels for historical status tables. The release-set operator
column and each release's qualification subsection must also make the current
26.11 pending status clear when read locally. Scope the port's assertion that
no complete five-member qualification exists to the26.11 realization; do not
erase incoming24-row success or leave an unqualified claim of current PASS.

Preserve the port's exact-predicate GNU16 expected closure/import differences
as expectations: release1 ten imports versus the historical nine, release2
63 functions/373 imports/four TC replacements versus historical61/359/two TC.
Keep observed historical counts attached to their actual inputs. Retain the
incoming legacy-release-1 compatibility section, anchors, payload provenance,
refusal conditions and recovery semantics. Identify its94a configured target
as the recorded canonical pair's target, not the current unevaluated GNU16
producer. No prose edit may widen that exact compatibility contract.

Owner2 implements the bounded semantic document merge in its existing rebase
window and supplies the consequential prose diff to lead for the required
writing pass. Quick checks cover conflict-marker removal, links/anchors, scoped
status consistency and the existing hooks. Whole-history review sees the
preserved upstream evidence plus distinct26.11 expectations. No K code change,
selector expansion, artifact acquisition, capture, qualification run or new
review gate is released by this conflict disposition.

Lead accepted K v6's scope reconciliation after the writing pass. Owner6 has
the conditional watchdog source/index window immediately after owner2 releases
the clean rebase and confirms the affected interfaces; no further design
acknowledgment is required. Architect's read-only checkpoint found clean
`b30d87cbf04ea8cbf4a8eb6ecfa5753d2e633551`, tree
`1aab9de8fe19440aaf585860c0eb35c9c19f4aa7`; owner2's completion/input packet
remains authoritative for the causal comparison. Owners2/6 coordinate shared
kernel/helper producer identities once for the current perf and cache-coverage
plans. The accepted full-history advisory does not retire namespace/livepatch
contracts or add qualification work. Provider/CONFIG rebases do not trigger
automatic downstream repins. No architect target execution follows.

Owner2 subsequently confirmed the completed clean b30d rebase and explicitly
released source/index ownership. Eight feature commits remain over assessed
staging7d55, with all twenty upstream commits adopted. Its source comparison
finds tracing/watchdog fixtures, runner runtime/osvm, kernel catalog/builders,
tracing QEMU configuration and CI deadlines unchanged. This satisfies the
watchdog brief's interface condition; owner6 may use the already-authorized
source window without another acknowledgment. The primary3fdd tuple is unchanged,
but unstable advances e713 to c555 and upstream changes Ruby source-gem packaging
in `ruby-source-gem-config.nix`, `os/overlays/osctl.nix` and
`nix/flake/checks/default.nix`. Current native/runner/VM derivation equality is
therefore unproved. Bind the normal refreshed tracing producer before reusing
any exact binary/debug/kernel output. Owners2/6 agree a frozen source snapshot
for that assessment so concurrent diagnostics edits cannot change its graph.
Owner2 retains read-only perf preparation; owner6 owns watchdog source/index.
No migrations or additional input-update stream arose from the rebase.

#### REBASE-K-COMPAT-1: select the recorded compatibility context (sufficient)

Reviewer and owner2 identify a real source-level rebase defect at b30d. Release1
unconditionally imports its historical compatibility declaration. The normal
catalog passes it to `normalizeCompatibility`, whose exact canonical-batch
guard rejects the distinct26.11/GNU16 release1 identity. The default6.12.120
empty catalog is unaffected; that is not coverage of configured6.12.113. No
target evaluation was needed to identify the unconditional path, and no new
artifact/runtime failure is claimed.

Owner2 owns this dependent correction; perf preparation pauses until the source
boundary is settled. Files are `os/livepatches/batches/6.12.113/1/default.nix`,
the declaration resolution in `os/livepatches/lib.nix:normalizeCatalog`, focused
assertions in `os/packages/livepatch-module/tests/eval.nix`, and a short scope
clarification beside the existing release1 compatibility documentation. Owner6
retains its watchdog source/index window. Disjoint source preparation can coexist;
lead sequences staging, commits and any history adjustment after owner6 releases
the index. Do not rewrite history underneath watchdog edits.

Allow a catalog unit's existing `compatibility` field to remain an attribute set
or be a function receiving `{ batch; }`, where `batch` is already normalized.
Resolve this once in `normalizeCatalog`, then pass the resulting declaration to
the unchanged strict normalizer. `validateBatchUnit` already carries the field;
no new registry, callback framework or product-facing option is needed. The
normal batch/manifest must not depend on compatibility, preserving producer
identity and avoiding recursion. Existing static declarations keep their current
validation behavior.

Release1 uses this small selection boundary to import its unchanged published
record and compare the normalized batch's **target ID, input digest and module
name** with that record's canonical identity. Only all three exact matches select
the record; other contexts return the existing schema1 declaration with an empty
variants list. Do not use the inverse of `6.12.113-current-target.nix`: excluding
one known26.11 context would still attach the canonical record to other unsupported
contexts. Do not match by kernel version, compiler version, release ordinal or
a broad old/new distribution distinction.

Keep the canonical manifest hash check in `normalizeCompatibility`, along with
every existing schema, artifact, boot, identity, hash and equivalence guard.
Do not prefilter validation failures or catch them into an empty declaration.
In particular, a selected canonical target/digest/module with an altered manifest
must still be rejected. This refines the initial four-field selection proposal:
three fields choose the supported context; the fourth checks its integrity.
`compatibility.nix`, its old hashes/paths and accepted boot pair remain byte
unchanged. No old hash is replaced with an unevaluated current identity.
Noncanonical contexts carry no legacy alias/retained artifact through this
record; this grants no support for an already-loaded legacy module there.
All ordinary canonical/unknown identity refusal rules remain in force.

Quick coverage uses the existing pure evaluation suite, without kernel or
livepatch realization. Assert the real release1 selector returns the exact
unchanged declaration for matching canonical identity fields and empty variants
when each field differs. Exercise the callable path through `normalizeCatalog`
using the existing synthetic normalized fixtures, alongside unchanged static
declarations. A selected declaration with wrong manifest and a directly supplied
wrong canonical identity must still fail strict normalization. Force the
existing current26.11 configured catalog and assert release1 compatibility is
empty while the five batches and their intended expectation/import selections
remain present. Malformed callable results still fail existing validation.
These are selection/validation proofs, not a reconstruction or qualification
claim for historical artifacts.

Owner2 prepares one normal metadata-only configured6.12.113 projection with the
current primary/normal compiler after the combined source is frozen, if the
existing pure fixtures do not establish that actual public-consumer boundary.
Project only normalized catalog identities/compatibility and expected closures;
no producer build, artifact fetch, runtime capture or whole K campaign is needed.
Reuse the current metadata/cost work where its actual inputs cover this check.
Lead admits execution and reviews the complete affected source/history; no new
acknowledgment gate. Acceptance is a usable current catalog with no unproved
legacy compatibility, retained exact canonical selection, and unchanged strict
rejection of inconsistent selected records.

#### Post-K shared graph and cost assessment (sufficient preparation brief)

Owner2 reports clean post-correction head
`1de2db478b85e6e2e043ebc3f50c0eb759f91e6b`, tree
`34c52fe029811dcb98767e5b905ff3bd5625a2c9`, on staging7d55. K v7 preserves the
canonical compatibility record and strict normalizer; its existing pure
evaluation suite, parse/format checks and normal hooks passed. The accepted
watchdog diagnostic patch remains in the nine-commit series with its relative
patch intact. Source/index is released. The actual configured6.12.113
public-consumer projection subsequently passed as recorded below, closing the
dependent source/evaluation correction. Neither its synthetic nor public
evaluation checks claim artifact qualification.

Use one frozen-source graph assessment for the next watchdog/perf checks and
the preparation/cache question. Owner6 prepares the combined batch; owner2
supplies perf-specific identity requirements and consumes the shared result.
Lead owns final allocation, admission and review ordering. Do not run competing
evaluators against a changing worktree. Bind immutable1de2, or a later explicitly
reviewed head if source changes, and its actual lock. Preserve primary3fdd,
unstablec555 and upstream Ruby source isolation in that identity; old02d
derivations are comparisons only.

The initial roots are the ordinary runner evaluator's `mode=testJson` for
`rtnl-watchdog` and `kernel/tracing-tools`, with system x86_64-linux,
`testArgsJson = "{}"` and the same `tests/test-configs/ci.nix` used by CI. Bind
the normal selected test/configuration and rendered kernel expectations; do
not substitute a different release-specific registration. Clear unrelated
`VPSADMINOS_CONFIG`/ambient overrides rather than letting them choose a graph.
The evaluator returns each normal JSON derivation, whose writeText recipe
contains the rendered configuration and preserves referenced string contexts.
Read this existing recipe/derivation metadata without realizing the JSON output.

Installed Nix2.34.9 rejects `nix-instantiate --offline`; do not repeat that
unsupported command. Use `nix eval --offline --impure --raw --expr` to explicitly
import and call the original `test-runner/nix/evaluate-tests.nix` with its normal
argument set, then select the returned derivation's `.drvPath`. Do not use the
earlier `--file`/`--apply 'drv: drv.drvPath'` form: the observed CLI applies the
projection to the uncalled function. Keep IFDfalse, local jobs0, no remote
builders and no lock writes/updates. Resolve the file, repoRoot and test-config from the same
frozen source. Missing locked source, attempted IFD or an identity discrepancy
stops; no acquisition or alternative provider is implicit. This is evaluation
and derivation-store metadata creation, not output realization.

Preserve the runner's source-version interface when using that immutable store
path. Resolve the local Git flake once offline, verify exact revision/tree/lock,
retain its source path, then set the ordinary `TEST_RUNNER_SOURCE_INFO` with
that `sourcePath`, exact revision, seven-character short revision and
`dirty = false`. Clear inherited source-info and unrelated configuration before
setting this verified context. `os/lib/source-version.nix` accepts it only when
the OS provider's actual `source.outPath` equals the captured path; preserve and
check that equality rather than applying the caller's revision to another pinned
provider. The original evaluator and CI config come from the same source.
Passing a bare path without this context can lose Git revision labeling and
change the graph; adding this normal context is not a new evaluator adapter.

Retain each live derivation immediately through normal named direct per-user
GC roots pointing to those exact existing metadata paths, and verify recognition
and referenced metadata coverage before relying on them. Do not invoke a bare
DRV realization to establish retention. Use one normal no-build dry-run of the
retained JSON outputs for the combined dependency/cost view. That operation may
query substituter availability but downloads/builds no outputs. Record exact
valid output targets and reject unknown-path diagnostics even if the command
exits zero. Preserve roots through the admitted dependent check or an explicit
later handoff; old path strings alone provide no availability guarantee.

Extract actual kernel out/dev/config/source/compiler, fixture-helper, perf/debug,
tracework, native runner/Ruby and relevant image identities from this same
graph. Compare exact current perf/debug identity with owner2's held symbols
before claiming reuse. The debugger closure required by the first-fault probe
is additional to the normal tracing fixture and must have explicit availability
and cost; it cannot be assumed present because perf is present. Distinguish
shared recipes once rather than costing the same kernel twice.

`compatSysinfo` is exported by the existing
`tests/suite/kernel/vpsadminos/common.nix` and consumed by loadavg/memory-view;
its presence in the two initial graphs is not established by those source
references. If absent, include one ordinary selected `kernel/loadavg` JSON
metadata root in this same batch, solely to bind its exact helper/kernel inputs.
No additional guest run, image realization or full selected-suite evaluation
follows. Add the normal `ci-toplevel` metadata only if needed to resolve actual
build/cache coverage. A derivation's input graph is not the runtime output
closure copied by CI: use held actual output-reference evidence when available,
or state the remaining coverage uncertainty. Do not claim a cached dev/helper
output merely because the default host derivation depends on it.

Acceptance for this assessment is a finite current root/recipe map, actual
planned local versus substitution work and sizes, exact shared/missing expensive
outputs, and explicit runtime resource requirements for each focused test.
Any local kernel/toolchain production in the plan is an escalation to its
ordinary cache/producer owner, not authorization to build it. No deadline bump,
new preparation subsystem, cache sweep or provider search is selected. Determine
the smallest missing normal cache output coverage before changing CI. If evidence
instead shows necessary cold preparation, propose explicit phase budgeting with
its observed limits rather than attributing interleaved old logs to a producer.

The later watchdog command uses the same CI test config, ordinary prebuild,
one job, fresh uniquely owned state and existing900s default/120s dispatch
limits; no runtime launch is part of this metadata batch. The perf first-fault
probe retains its prior exact-command, same-container and resource boundaries.
Owner2's prepared actual configured6.12.113 selector projection is a distinct
cheap consumer check and must not grow into kernel/livepatch production or a
duplicate tracing cost campaign. Missing inputs or changed source stop the
affected assessment; lead decides the next concrete dependency action.

#### Provider CI: execute the private HTTP/cache fixture (sufficient)

Lead releases owner5's correction for run47316146091/attempt1 at7e828ea0. Selection
failed on three unmapped private fixture files before native integration started;
the compatible policy2 baseline was found. The existing module/Python/VTC checks
are not consumed by `services-up`. This package adds truthful local qualification,
not an application change or a new integration case. Preserve the existing24-ID
backend/mock/wire union, deferred inventory and cumulative baseline semantics.

Use the existing root flake `checks` interface and select-job local-check step:

- Add one dedicated **test-only** `nixpkgsModuleChecks` input pinned to
  `github:NixOS/nixpkgs/ddb397fda8b255035d717e1d2b9170f57a8edfc7`, NAR
  `sha256-G8xrdE/SekvMGFcFUBT6yRhWtfuewfq9tCb70HiSy3k=`. Generate its lock
  normally and verify every existing node/root edge remains exact. Production
  `nixpkgs` still follows the retained OS input; do not refresh that root or
  CONFIG/OS/provider production pins. Exactddb is the already selected documented
  26.11 context, not a floating channel or an assertion about root94c.
- Export `checks.x86_64-linux.oauth-client-log-protection`, implemented by a
  small ordinary derivation beside the existing fixture. Import `module.nix`
  with that test flake, preserve JSON string contexts with `builtins.toJSON`,
  run existing `module_test.py`, then existing `nginx.py`, then `varnish.vtc`
  against the generated `runtime.varnishVcl` and matching `runtime.vinylTest`.
  Use the selected nginx/Vinyl paths, Python/OpenSSL and matching packaged C
  compiler. Do not copy module logic, discard build-input contexts or build the
  application to obtain these fixtures.
- Add local obligation `http-log-protection` to the existing finite selector
  enum and an explicit rule for the four fixture files plus its new check recipe.
  Extend existing check-path obligations to the actual owning frontend,
  nginx-privacy, webui, haproxy, varnish, module-list/nixos-modules, and flake
  wiring. Preserve their existing native selection rules and all matching-rule
  unions. Unknown paths remain errors. No skip-pattern, retirement or fake
  `services-up` coverage is added. A fixture-only change can omit native VMs
  through the existing named-local-check semantics only because this check runs.
- Invoke the normal named Nix check conditionally from the existing
  `Run local qualification checks` step. Its failure fails selection and prevents
  qualification. The existing shared enum already feeds receipt validation;
  keep policy epoch2, with ordinary mapping/lock digest changes. Full/weekly
  selection includes the new local obligation without changing native inventory.

Run the native fixtures serially in the ordinary isolated build environment.
The existing nginx helper owns loopback listeners, temporary Unix/cert/ACME
paths, shutdown/thread joins and final listener-rebind checks. The VTC uses its
existing loopback backend18081 and generated VCL port, with matching binary PATH;
no new port/network adapter, service VM or external endpoint is needed. VCL's
native C compilation is an expected fixture operation, not authority to build a
new toolchain. Preserve all module cases, six cache cases, hit/miss/TTL counts,
OAuth/auth/cookie/body/redirect wire values and nginx log/privacy assertions.
No installed PHP login or default-provider-root qualification is claimed.

Keep exact check derivation/output and selected nixpkgs identity plus compact
module/native results in the existing selection artifact directory. Capture
ordinary Nix build logs there, including on failure through the current always
upload; retain failed native diagnostics through normal Nix logs. A substituted
successful check is normal exact-input reuse, not evidence of fresh execution.
Do not add another receipt framework or copy unrelated build logs/artifacts.

Owner5 files: root flake/lock, one fixture check recipe, selector enum/rules,
existing selector/accounting tests, CI's local-check invocation, and brief
updates to `tests/README.md` and `docs/http-log-protection.md`. Explain the
dedicated26.11 context and local reproduction command; replace the obsolete
statement that CI does not validate it once wiring exists. Lead applies the
required prose pass. No production module/fixture assertion change is intended.

Quick checks cover syntax/format/hooks, existing selector/qualification suites
and inventory validation. Add focused regressions for each new private path,
owning-module obligation, mixed-change union, unchanged24-ID/deferred accounting,
full/weekly local inclusion and required-check failure. Retain unknown-path and
rename/deletion behavior. Validate workflow/shell syntax and the exact named
command; no new action/job or standalone workflow is needed.

Before realization, inspect one normal check evaluation/dry-run and its exact
dependency plan. Prior native Vinyl ran in2.229s; current module evaluation,
nginx/OpenSSL/VCL work should be seconds to minutes with warm inputs, while
substitution/cold dependency cost must come from this actual plan. Normal source
fetch for the new exact check input is in scope. Unexpected kernel, whole-system,
API/WebUI application, gem/Composer or cold toolchain production stops for
disposition; no general cache search or full bootstrap is implied. After commit
and required independent affected review, run this focused check under lead's
normal admission, then verify ordinary feature CI selects and executes it.
Existing native integration obligations are preserved; their scheduling remains
lead-owned. Owner5's conditional source release follows this sufficient brief
without another acknowledgment. Architect performs no target execution.

**OS projection diagnostic clarification.** Owner2's admitted public6.12.113
projection exited1 in about6.2s because its ignored inspection helper passed
context-bearing manager JSON text directly to `builtins.fromJSON`. This is a
helper parsing error, not a catalog validator failure or evidence of a missing
input. The saved error includes five rendered batches but later assertions were
not reached. For inspection only, parse a context-discarded copy while retaining
the original text and `builtins.getContext` independently for manager and monitor.
Parsed strings must not replace real dependency/retention evidence. Preserve the
failed output and original source/input assertions; the corrected helper remains
subject to lead's normal admission. No product/history change or K production
is needed. The run did local immutable Git fetch-cache/source-snapshot work;
no claim of zero filesystem effects or completed public projection is made.

**K correction closed in source/evaluation scope.** Owner2 consumed the later
successful a750621a result once: PASS0 at exact1de2/tree34c52fe, immutable source
`/nix/store/hm8jiamvwbniq7ic04s81bjdzzcm509g-source`, with accepted review6cc29a25.
The public projection binds all five batches to
`configured-6-12-113-70ed6a3d5674`, GNU16.2.0, primary3fdd/unstablec555. Manager
has one canonical variant per release; schema2 monitor has the same five
modules/ordinals and no acceptedVariants/acceptedBoots. Evaluated function/import
expectations are3/10,63/373,5/13,2/2,1/13 for releases1–5. Original manager and
monitor texts plus14/2 dependency context maps remain independently retained.
Output SHA256 is
`04b4caf03e4b40c1504718241d9f39ff37513045ea3ba7f578c3efb83420c416`;
full identities and raw result are in [K-evidence.md](K-evidence.md).
Declared paths/contexts establish neither current store availability nor roots,
realized modules, emitted inspection or runtime qualification. Historical
canonical records, strict validator bytes and the first helper failure remain
preserved. No producer/capture/VM/cache/publication or downstream pin action
follows. Perf interpretation resumes from owner6's one frozen shared assessment;
the native first-fault witness remains outstanding after current input binding.

**Shared graph first-attempt limit.** Owner6 consumed804d3fb8 once. Its first
identity helper failed because `getFlake (toString root)` received a
context-bearing store-path string. The provider/path/full-input guards did not
complete; no graph, runner/GDB/perf/helper, dry-run or realization stage ran,
and the created root directory contains no links. This establishes no missing
input, dirty source or product defect. Preserve that attempt and its empty
stdout/error evidence. The prepared `ci-graph-1de2-2` continuation discards string
context only for the `getFlake` lookup argument, while retaining original
source/provider values and contexts and every path/revision/NAR guard. This is
an inspection-interface correction, not a dependency or assertion bypass.
Fresh output/root names preserve the failure. Lead may admit the same bounded
batch; all graph/cost stages remain unrun, and source-cache metadata effects
from the first attempt are not fully quantified. No new design gate is needed.

**Shared graph second-attempt boundary.** Owner6 consumed2e88c326 once. Identity
binding passed at1de2 and five direct roots were recognized for source/provider,
primary, unstable, public runner DRV and GDB DRV. The watchdog call then failed
before the evaluator body because the CLI projected `.drvPath` from its uncalled
function. The original brief endorsed that inaccurate call form; the explicit
import-and-call correction above replaces it. Identity JSON SHA256 is
`d69e80e2c0e134a7f70c1ecdbc204a5a73cd9716ffae5d27c8590f4a11f00480`.
Runner/GDB metadata identities are known, but their output availability, native
inputs and every test graph/cost remain unproved. Normal root queries emitted
seven stale indirect-root removal notices; no store-object GC or process cleanup
command ran. Preserve those effects and the first two attempts.

The prepared third continuation verifies/reuses the completed identity and five
roots without reevaluating them, then calls the unchanged frozen evaluator with
the exact ordinary source/config/system/test arguments. Only new graph metadata
receives new roots. Architect inspected that caller and its bounded continuation;
no product API/body is copied and no input/assertion/resource limit is bypassed.
Lead owns continuation admission. Successful root retention is not a successful
graph/cost result; all remaining stages still require their actual output.

### Container-only NixOS 26.11 delivery (sufficient, 2026-12-04)

The user prioritizes buildable NixOS26.11 containers while holding the host port.
Lead explicitly selects an **additive numbered26.11 pair**: preserve existing
generic/stable template aliases, older wrappers/producers and repository tags.
The earlier full-port retirement policy does not apply to this extraction.
No CONFIG/provider adoption, host upgrade, deployment, image publication or
default-branch merge is included. Broad host/perf/watchdog/cache/K work is parked.

**Owner and baseline.** Owner2 owns source, ordinary lock generation, quick
checks, commit and review evidence in the newly registered final worktree
`worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-containers`, branch
`2026-12-01-vpsadminos-nixpkgs-2611-containers`, from freshly fetched staging
`b4f6f48ab984041e555e9f9fa7fd1d5eb894c246`. Keep its Alpine3.25 addition.
Preserve all other worktrees, host head1de2 and consumed02d/eb1/8760 references.
Use guest owner `641b1cfc7cc3d6866218a2981d8caaf716ab21a6` as source provenance,
not an unchanged cherry-pick: it assumes its host parent's primary26.11 input
and contains retirements outside this package. One focused guest commit with
its lock/docs/checks is sufficient; no other host-port commit is required.

**Input and producer contract.** Add only `inputs.nixpkgsContainerStable` with
original URL `github:NixOS/nixpkgs/nixos-26.11`. Generate the new lock normally,
preserving every existing semantic node/edge. The already verified channel
snapshot is `ddb397fda8b255035d717e1d2b9170f57a8edfc7`, NAR
`sha256-G8xrdE/SekvMGFcFUBT6yRhWtfuewfq9tCb70HiSy3k=`. Bind the actual resolved
revision/NAR/time; an ordinary advance of that same released channel is reported
and checked on its actual inputs, not silently described as ddb. Do not select
the parked host3fdd or update unrelated nodes. Host primary remains
`02c2b5b48355961ddce5bb2b7d5dd1a56449ed65`/nixos-26.05 and unstable remains
`c555305170f8bdcc9d420912c04cdf3d6d61d08c` at this base.

Reuse `mkNixosTemplate`'s existing `nixpkgsInput` and `nixpkgsNode` arguments.
Add two separate systems from the new input and its actual lock node, exporting
`template-26_11` and `template-impermanence-26_11`. Existing stable systems and
generic/stable aliases continue using primary26.05; unstable keeps its independent
input. Host package sets, testFramework, overlays, kernel/native/runner code and
version/gem metadata remain on staging. No host compatibility fallback is added.

Add the self-contained26.11 module, release-map leaf and derived underscore
alias. Its code already equals staging's latest-stable module except for its
versioned download URL. Select the matching versioned module in the stable
template base as in641b; staging's raw stable and versioned26.05 module bytes
are identical. Keep generic guest module selection based on the guest evaluator's
release, independently of the host input and existing stateVersion.

Reuse641b's complete-graph `template-flake-lock.nix` and its four ordinary/
impermanence stable/unstable callers. The generated guest root selects the actual
template input:26.05 for retained stable,26.11 for the new numbered pair, or
unstable. Its embedded vpsAdminOS graph retains host26.05, the new guest node,
nonflake dependencies and root-relative follows. Preserve absent-only first-boot
configuration/lock copying and the actual source revision. Do not hand-author
a second dependency graph or discard dependency contexts to make a build work.

Add the four files under `image-scripts/images/nixos-26.11{,-impermanence}/` and
the explicit `nixos-26.11 -> TEMPLATE_CHANNEL=26_11` route in the existing include.
Retain every old wrapper and its existing mapping; do not redirect them to26.11
or introduce retirement/unknown-channel changes from641b. Keep ordinary and
impermanence metadata paired, including the latter's `/nix` dataset. Add only
two untagged26.11 entries to `os/configs/image-repository.nix`; existing tags,
older producers and other distributions remain unchanged. Generic `stable`
has deliberately not advanced in this limited delivery.

**Minimum source surface.** Root `flake.nix`/`flake.lock`; existing
`nix/flake/{outputs,packages}.nix`; the new versioned module, stable base,
four template callers and shared lock generator; four new image files, NixOS
include and the two image-list entries; `docs/containers/nixos.md`; existing
release fixture and module/template/standalone/image-repository/eval-shell checks.
Do not copy641b's changes to `tests/fixtures/nixos-container-persistence.nix`,
`tests/nixos-container-persistence-check.nix` or `nix/flake/checks/default.nix`:
their current26.05 fixture argument remains correct on this host baseline.
Retain historical module/fixture pins and all persisted-state assertions.
Docs must explain the explicit26.11 outputs/input and unchanged stable aliases;
lead owns the required prose pass. No general port guide rewrite is needed.

**Quick acceptance.** Normal formatting, shell/Nix syntax, diff checks and
repository hooks; extend the existing `bash tests/nixos-container-eval.sh`
batch rather than adding a harness. It must cover the26.11 export/standalone
module and real input, all six template variants, existing aliases, explicit
26.11 dispatch, unchanged old/unstable routing, and the image-list/tag delta.
Compare actual rendered first-boot flakes/configs/locks, copied complete source
graphs and public tarball derivations. Assert26.11 release for the new pair,
26.05 for retained generic stable, source/input/lock agreement, and preserved
existing stateVersion/copy-if-absent behavior. Preserve the current string result
of `tests/nixos-container-image-repository-eval.nix`, consumed with `--raw` by CI,
while adding its inventory assertions. Existing historical tests keep their
real pinned inputs; no acquisition is hidden as an offline check. Missing inputs
receive one concrete dependency plan, not an IFD enable or broad realization.

Commit all intended source and pass quick checks before retained independent
review of this complete guest-only series. Reuse earlier guest evidence only
as historical evidence: different source/input/template selection needs current
checks. Source-byte preservation alone does not establish host derivation equality.

**Long verification and cost boundary.** After review, use the existing normal
image tests, serially, with one unique state directory and current captured source:
`./test-runner.sh test --fresh --prebuild --jobs 1 --state-dir <owned-dir>
'image-scripts/test@{nixos-26.11,nixos-26.11-impermanence}'`.
The ordinary fixture boots a staging26.05 host VM, mounts the candidate source,
builds the real osctl images and runs existing boot/network/DNS/SSH/systemd/
rebuild tests. Impermanence additionally checks machine-id, allocated UID/GID,
payload and ownership across rebuild/restart. Keep those positive assertions,
deadlines and native runner/VM cleanup. This establishes that host baseline,
not every deployed node or an old-to-new guest release upgrade. Do not rerun
unmodified historical userspace-transition or broad host/K suites for this split.

Before launch, owner2 supplies one normal no-build plan for the two tarballs,
the two test configurations and actual builder/setup dependencies, with retained
roots, substitution bytes, local recipes and available resources. Reuse outputs
across that plan; no duplicate old-host graph campaign. The current fixture
declares24GiB RAM and a10G sparse tank disk per VM, with a3h inner image-test
limit; these are source limits, not measured duration or proof of enough space.
Guest closures/build storage and host headroom require the actual plan. Existing
builder setup uses a NixOS-unstable builder image and the source's retained
unstable input; ordinary downloads/substitutions need explicit bounded costing.
Stop unexpected local kernel/toolchain production or unrelated host/application
work. The source branch must be available to the generated GitHub source lock
before a networked guest rebuild; feature publication after review suffices,
without a default merge. Lead owns monitored execution/publication admission.
Existing changed-image CI can also select retained NixOS images because shared
template files changed; disclose that existing selection before scheduling,
without changing the detector or claiming those tests ran.

**Builder feasibility and eventual use.** No CONFIG change is intrinsically
required to build the pair on an existing vpsAdminOS host. From the reviewed
source checkout, `nix build .#template-26_11 .#template-impermanence-26_11`
produces guest rootfs tarballs, not complete published osctl images. The normal
complete-image command on an existing vpsAdminOS builder is:

```sh
osctl-image --build-scripts <source>/image-scripts --vpsadminos-dir <source> \
  build --build-dataset <dedicated-dataset> --output-dir <private-output> nixos-26.11
```

Repeat for `nixos-26.11-impermanence`; use the corresponding `test` command for
the existing image tests. Both source and scripts must come from the new branch.
The builder creates its build container from an existing image; it does not
require a26.11 host or a newly published26.11 bootstrap image.

Owner5 confirms CONFIG master69132035 selects build's `nixos-stable`26.05/02c
and `os-staging`7d55. The owning NixOS builder imports `shared.nix`, whose embedded
OS uses `importedPkgs = pkgs` from that26.05 host. Its existing `buildScripts`
and `vpsadminosSource` options are separate from that machine. Therefore the
earlier26.11 builder failure and broad CONFIG6c/8760 proofs do not apply here.
No global stable bump, provider/Vinyl/PHP/firewall port is a prerequisite.

Eventual managed adoption is separate: either update the existing os-staging
role to the published guest-only successor (assessing all shared consumers), or
select a dedicated source only for this builder. The latter must set BOTH
source/script options and add the26.11 pair to its existing VM repository image
inventory: old `build.rb` positional names only filter configured entries.
Neither route is implemented or selected by this source package. Use a coherent
26.05 CONFIG lineage, never deploy parked broad6c as a container-only change.

**Release and recovery.** Merging the source, building/testing images, and
publishing them to users are distinct actions. The production
`build-vpsadminos-repository-vpsadminos` command invokes image `deploy`, repository
defaults/GC/post-build actions, and CONFIG's post-run rsync to the image server
even after a failed VM build. It is not a build-only validation command. Use
private output/staging for checks; operator publication/tag promotion follows
successful checks under separate explicit scope. Preserve existing published
images, tags and prior source/config pins. No existing guest is rebuilt, no
stateVersion is bumped, and no data/storage format is converted by this source
addition. Guest release upgrades retain their normal NixOS rollback constraints.

**Release status.** This is a sufficient source brief for owner2; CONFIG facts
and parked host CI do not block it. Remaining proof is the new lock and focused
source checks/review, then costed image build/boot validation. No target evaluation,
build, acquisition, network query, push, merge or source implementation was run
by architect for this decision. Lead owns final acceptance and later operations.

**Routine check argument forwarding.** Owner2 may add `"$@"` immediately after
`nix eval` at all five invocation sites in `tests/nixos-container-eval.sh`,
including the unsupported-release loop. This is within the existing check
package: zero arguments preserve the ordinary command, cases, assertions and
exit behavior. It permits the same batch to receive explicit `--offline`,
`--no-write-lock-file`, `--max-jobs 0`, `--option builders ''` and
`--option allow-import-from-derivation false` limits. Preserve array-safe quoting,
the fixed fixture expressions/output formats and exact negative-test diagnostic
checks; an input/option failure must not count as an expected release rejection.
Apply only after the current frozen input operation releases its source window,
then run syntax/hooks and the normally admitted batch on its changed bytes.
A missing cached historical source stops for one exact dependency plan; no
automatic online fallback, IFD enable or new wrapper is introduced.

**Committed input binding and pending evaluation.** Owner2 reports clean
`e6528c634bbec20bc66bb9e93c6ee9a05eac5bb1`, tree
`a311eb6eed2ee73e71c67b1349faff55c419b4f2`, one guest commit on b4f6f48.
Normal lock generation selected the same released channel at
`dd3cfcafd3168dacca0c76edcb40f60247041ade`, NAR
`sha256-T8KUB70oTLD9fjeCP0yS2gNVD4FiVTParnFUtZy42oI=`, timestamp1796288735;
this is within the allowed guest-input scope, not the earlier ddb snapshot.
The saved binding preserves every previous node/edge, including host02c and
unstablec555. Normal hooks passed. PREP's final report printer failed after
successful lock/tool evaluation; reuse the saved tool paths and retain that
failure, without repeating successful work or treating it as a product defect.
Architect inspected the prepared launcher: it guards that head/tree and the
original batch SHA, then directly executes the same batch with the agreed
offline/no-IFD/no-realization options and fresh output files. Lead may admit
the proposed600s INT plus10s shutdown bound with the stated resource floor.
`--cores 1` is a Nix build setting, not proof of an enforced evaluator CPU cap.
Focused evaluation remains unrun in this receipt; its complete success is needed
before final affected review. No image, VM or host-port operation follows from
this preparation acceptance.

**First evaluation timeout: bounded discriminator.** The600s attempt at e652
ended124 with joined ownership, empty stdout and only an interruption message.
It reached the first modules-eval call after the five dispatch mappings; no
positive Nix check group, missing-input cause or product failure is established.
Later template/standalone/image-list/negative-loop checks remain unrun. Preserve
the original logs; source/cache/derivation-metadata effects are not quantified.

Owner2 may prepare one conditional diagnostic batch using the ORIGINAL
`tests/nixos-container-modules-eval.nix`, frozen e652 and the same offline,
no-write, no-IFD, no-substitution, jobs0/builders-empty settings. First select
`--apply 'result: result.exports'`, with a60s ceiling. This forces the actual
flake/module export boundary without any real NixOS configuration or historical
fixture. Only on success, select
`--apply 'result: result.realReleases."26.11"'`, with a180s ceiling, to exercise
the existing explicit/automatic/generic/underscore comparison on the actual
new guest input. Keep separate fresh stdout/stderr and shell elapsed/user/system
time for both stages. Stop on the first failure/timeout; these are finite
diagnostic budgets, not a larger allowance for the full failed batch.

This package uses ordinary result projections, not copied expressions or another
harness. Lead owns monitored admission/termination under the existing resource
floor. A successful export proves only that field; a successful current-release
projection proves only that existing comparison. Neither substitutes for the
remaining required checks. Export delay directs investigation to the shared
source/input entry; a fast export and slow current comparison localize cost to
the latter boundary without proving repeated package evaluation is the cause.
Keep the proposed shared-`legacyPackages` optimization unselected until evidence
supports it. Do not change product source, assertions, historical pins or global
IFD policy, acquire inputs, or repeat the600s batch from this diagnostic brief.

**Remaining evaluation coverage (sufficient continuation).** Operationee41988a
passed both projections at unchanged e652. Owner2's saved shell timings are
0.659s for `exports` and39.788s for `realReleases."26.11"`; each returned `true`
with empty stderr. The separately reported outer35.4s is not a phase sum.
Reuse these exact field receipts and the completed dispatch mappings. The first
600s timeout remains unexplained; neither shared package re-evaluation nor a
missing source is established as its cause. No source optimization is selected.

Prepare one serial continuation of the outstanding original expressions, with
separate fresh stdout/stderr and shell timings, the same source/input guards and
offline/no-IFD/no-realization settings. Module projections run in this order:
`selectorMatrix`, `unsupported`, `guestLibrary` (60s each), `groupedSyntax`
(120s), `realReleases."24.11"`, `realReleases."25.11"`,
`realReleases."26.05"` (180s each), then `legacy` (180s).
Then evaluate the full original templates expression (300s), full standalone
expression (180s), and image-repository expression with its original `--raw`
format (60s). Finish with the original unsupported-release diagnostic loop (60s).
Use a900s overall execution ceiling plus the existing10s termination grace;
the individual limits do not authorize their summed maximum. These limits are
bounded opportunities for useful results, not linear timing predictions from
the measured four-configuration case. Stop at the first failure/timeout and
retain completed group results for continuation without repetition.

Execute the negative loop from the unique `error_log=$(mktemp)` marker through
EOF of the checksum-bound original `tests/nixos-container-eval.sh`, under Bash
errexit/nounset/pipefail in the frozen repository with the same forwarded args.
Require the marker to occur exactly once; retain its existing trap and message
checks verbatim. This narrowly resumes the original script suffix; do not add a
product selection API, duplicate its assertions or introduce a new test harness.

Completion requires the two prior module receipts plus all eight remaining
module projections, full six-variant template output (including aliases,
inputLocks, images and locks), full standalone output, image-list result and
all six negative diagnostics. Keep the compact coverage accounting in existing
evidence. Call this completion of the original assertions through projections,
not a successful rerun of the original interrupted command. A timeout, missing
cached source or product assertion remains a concrete unresolved group; stop
without online fallback, source changes or a blind extension. Final affected
review follows complete coverage. Lead owns normal monitored admission; no
additional architecture acknowledgment is required.

**Use ordinary image CI for runtime acceptance (sufficient disposition).**
Final review7f9e3f64 passed with no findings at e652; lead accepted it and records
the user's container-only staging-merge direction, conditional on review and
image tests. Prefer the ordinary image workflow triggered by publication of the
reviewed head for the required runtime proof. Its actual successful new ordinary and
impermanence cases replace the planned duplicate local pair. This changes where
the same acceptance runs, not its assertions. No workflow trigger, test selector,
timeout, source or input is changed. The tentative local bootstrap/setup-prefix
preparation was not released or run and is unnecessary for this CI route.

The source comparison establishes the following scope:

- `.github/workflows/image-scripts.yml` invokes `./test-runner.sh test -f
  --jobs auto` with an attempt-owned state directory and the detector's image
  set. It supplies no `--test-config`; the feature branch has no unstable-host
  environment override. Both planned local cases use this same default context.
- Both routes instantiate `tests/suite/image-scripts/test.nix` with
  `image-script=nixos-26.11` or `nixos-26.11-impermanence`. The24GiB host VM,
  10G sparse tank disk, datasets, network configuration and source virtiofs mount
  are identical. CI's `-f` and new attempt directory provide fresh disks/output,
  so the normal image build cannot silently reuse a prior attempt's image files.
- `test-runner.sh` captures the checkout revision, and normal RepositorySource
  captures/roots its source. The fixture passes that revision and source to
  `osctl-image ... test`. This uses the existing builder/create/setup path and
  default image scripts from the same host source. No test-name filter is passed
  to osctl-image, so all existing image tests run.
- The tests cover boot/stop, network/DNS, SSH and systemd plus
  `image-scripts/tests/nixos_rebuild.sh`. The impermanence branch retains its
  machine-id, allocated UID/GID, payload and ownership checks across rebuild and
  restart. `process_test_results` makes any failed image test fail the command,
  which fails the outer `machine.succeeds`; the runner and workflow also reject
  unexpected outcomes. No missing product assertion was identified.
- Local `--jobs 1 --prebuild` versus CI's `--jobs auto` without prebuild changes
  concurrency and preparation timing. It does not change the default test
  configuration, named factory, guest source or image assertions. The CI runner's
  hardware, cache and actual bootstrap/download state are its own environment;
  do not infer equality with local outputs or the parked host-port runs.

Acceptance requires the exact repository/workflow/run/attempt and reviewed
`headSha`, actual detector selection, invocation/default context and successful
results for BOTH named26.11 cases, with normal final status/cleanup. Selection,
queued work, a cache build, aggregate counts or a generic green job alone do not
prove that pair ran. Retain the successful named-test log lines and ordinary
job summary, and failure artifacts if anything fails. Review the normal command
and source bindings rather than adding a second fixture. The workflow uploads
full native logs only on failure/cancellation, skips successful cases in its
log-tail summary and cleans successful state. Consequently a successful run may
not retain detailed bootstrap bytes or generated setup derivation identities;
do not claim those exact costs/closures were measured. That limitation does not
remove the actual build/rebuild/runtime assertions established by the pair.

Publication scheduling must account for the existing eight-image selection,
main CI/RSpec and retained canonical qualification triggered by these flake
paths; staging additionally schedules its catalog-kernel work. This is not a
two-test cost claim. Source declares24GiB per image VM,10G sparse tank per case
and a3h inner image-test limit. `--jobs auto` uses the ordinary resource scheduler;
the scheduler can run an oversized test alone, so labels/automatic mode do not
prove sufficient RAM, disk or `/dev/shm`. Lead must use actual runner capacity
and progress when admitting/observing the scheduled work. The workflow's build
and detect limits are180 and15 minutes; its image-job limit of86400 minutes is
not a useful operational estimate. Keep the existing per-case deadlines, record
queue/preparation/runtime separately, and inspect unexplained preparation or
missing progress at the normal bounded monitoring checkpoints. Do not retry or
extend a failing case without its evidence. Stop unexpected local kernel or
toolchain production; ordinary already-declared CI producer jobs remain separately
accounted for, not a new local host-port campaign.

The concrete next step is lead-owned publication of the reviewed feature head,
needed by generated guest GitHub locks, followed by observation of its ordinary
CI and consumption of the actual pair's results. No duplicated local VM/setup
campaign is a prerequisite. Other scheduled CI outcomes retain their real scope;
an unexpected failure gets bounded diagnosis rather than a workflow bypass or
an automatic expansion into the parked host port. Default-branch integration
remains lead-owned under the recorded conditional container-only approval.
Image repository publication and deployment are still excluded.

For a later local fallback only, bootstrap metadata is independently obtainable
before runtime: the default daemon repository is
`https://images.vpsadminos.org`, schema1 `v1/INDEX.json`. The explicit builder
tuple is `vpsadminos/minimal/x86_64/nixos/unstable`; index lookup selects the first
matching version/tag row and the daemon tries ZFS then tar. One bounded HTTPS
GET of that index, followed by HEAD of the selected versioned
`image-stream.tar` (or `image-archive.tar` only if ZFS is absent), can establish
availability and advertised transfer size. Preserve selected row/version, index
bytes/hash, URL, status and length/validator headers. A missing length is unknown,
and neither headers nor transfer size prove content integrity or unpacked size.
No image body is needed for that metadata request; it was not launched here.
Actual setup writes a local-path flake then immediately switches; no public
pause/named setup producer exists and failed Create deletes the container.
Do not demand that nonexistent output, equate three package costs with the full
setup, or deliberately fail Create expecting its files to survive.

Known-root operation6df2's separate saved-result diagnosis belongs to owner2:
metadata succeeded but a root-query parser rejected ordinary `ROOT -> TARGET`
output before cost ran. Any finite retention/dry-run continuation reuses those
successful records; it is not runtime qualification or a prerequisite invented
for this CI substitution. No target/network/VM operation was launched by architect.

## Independent CI correction: guest-only livepatch discovery

Current implementation scope is the **Simplified static boundary** below.
It supersedes both special flake comparisons and the unimplemented preamble
repair; those descriptions remain only as design/review history.

**Sufficient design, 2026-12-04; source window remains lead-owned.** Owner6's
bounded source investigation establishes that the e652 container patch changes
guest consumers and adds one dedicated guest input, while preserving the old
host inputs and kernel/livepatch/runtime sources. Existing push filters and
`discover.sh` classify the shared flake paths conservatively, selecting every
canonical set. The separate `--affected-only` result does not suppress that
qualification matrix. No host producer equality was evaluated or is required
to explain this path-based selection.

The current qualification run47338434441, attempt1 at e652, is not required for
the container-only acceptance defined above. Lead may cancel that exact run if
still active based on the reviewed change scope. Retain its actual partial
outcomes; cancellation is not a pass. Exact-head image-pair acceptance and other
applicable checks remain separate. This decision does not change the active
checkout, retrospectively alter discovery, or transfer an old qualification
receipt. The full host port remains parked.

Implement the narrow follow-up in an isolated worktree/source window allocated
by lead, preserving the published/reviewed e652 branch and its ongoing CI. Owner6
owns implementation, tests, technical documentation and normal-hook commit;
lead owns publication, independent review and any subsequent integration scope.
No additional architecture acknowledgment is needed once that window is given.

- Move the existing guest release-module map, selector and template construction
  into one `nix/flake/containers.nix`. Keep the existing function bodies and
  input choices. `outputs.nix` imports it once and consumes fixed guest fields;
  construct numbered aliases there with the fixed `container_` prefix.
  `packages.nix` exposes returned templates only under the fixed `template-`
  prefix, plus the two existing generic template aliases. Never merge an
  arbitrary returned attrset into host packages, modules or the whole flake.
  Keep host systems, testFramework, overlays and mkLivepatchContext outside the
  new file; do not pass it host-construction callbacks. Preserve all six guest
  variants, existing public aliases, modules, generated locks and input routes.
  Moving shared bindings is intentionally classified as shared once; do not add
  an exemption for this refactor's changes to outputs.nix or packages.nix.
- In existing `discover.sh`, exempt exactly the new guest implementation path.
  Preserve broad workflow triggers and every other shared path. Compare the
  actual before/head flake.nix blobs using the existing conservative comparison
  pattern: only the unique complete literal assignment to
  `inputs.nixpkgsContainerStable.url` may differ or be added/removed. Accept the
  current simple GitHub NixOS/nixpkgs URL spelling with no interpolation or
  escapes. Preserve every other byte. Duplicate, alternate/dynamic definitions,
  other uses of that key in flake.nix, or an unsupported spelling remain shared.
  Do not grow a general Nix parser or whitelist shared implementation fragments.
- Compare flake.lock structurally, supporting only the current dedicated leaf.
  On each side where the root guest edge exists, require a direct string edge
  to a distinct github NixOS/nixpkgs flake node with no dependencies. No other
  node's direct input edge may name that node; no follows path may mention the
  guest root key or node name. Check all nodes' input values, not just root
  edges. Remove only that exclusive leaf and root edge from the comparison;
  every remaining field, node and edge must be equal. An absent guest edge is
  an ordinary add/remove comparison side, not permission to discard orphan or
  shared nodes. Dependencies, alias/shared references or uncertain shapes
  remain shared. No generic graph registry or reachability engine is needed.
- Preserve the existing distinction between a supported non-exempt change and
  an invalid comparison: unknown valid forms select the shared campaign;
  malformed JSON, unavailable Git blobs/refs/ranges and helper failures fail
  discovery. Canonical-plan validation still runs before filtering, including
  for an empty selection. Preserve exact-target union, retirement proofs,
  NUL/newline/move handling, manual/full selection and current error behavior.

This changes campaign selection only. `ordinary-coverage.nix` deliberately
binds the whole lock hash and exact sourceRevision. Do not normalize stored
hashes, weaken tuple checks, edit capture/verification code, or claim old capture,
qualification or coverage receipts apply. A selected/manual campaign captures
and verifies the complete current source and lock. All six guest locks already
include the source graph; preserving their behavior does not assert their bytes
equal the older staging locks or a previous source revision.

Expected source scope is the new file, mechanical outputs.nix/packages.nix
wiring, discover.sh, its existing discover-selector.sh tests, and the existing
classification paragraph in docs/os/livepatches/process.md. Update the existing
ci-tool-closure.sh contract only if necessary; workflow YAML and its trigger
inventory remain unchanged. No pins, CONFIG, runtime fixtures, host selectors,
timeouts, capture format, new harness or new registry are part of this package.

Use the existing disposable-Git selector suite for positive guest leaf
add/update/remove and guest implementation changes; mixed host/input/shared-node/
follows/kernel changes must retain all-set or exact-target selection. Include
nonliteral/duplicate declaration, guest dependency, alias and indirect reference
negatives, plus malformed/missing-source failures. Retain existing manual/full,
selector, removal and path-format cases. Run syntax/format and normal hooks;
reuse the existing CI-tool contract check where affected. These checks use
local files/Git and synthetic plans, not Nix evaluation or VM/build work.

For the moved Nix boundary, prepare the existing modules expression's exports,
selectorMatrix, unsupported and guestLibrary projections plus the complete
templates expression covering six outputs and aliases. Use ordinary offline,
no-write, no-IFD/no-realization evaluation with assessed finite limits under lead
admission; no copied fixture or whole historical26-configuration replay is
needed for a pure move. Any changed module behavior reopens that assessment.
Compare public structure and existing assertions, not revision-sensitive old
store paths. Commit the completed patch after quick checks, then independent
review of omission risk, fixed guest namespace boundaries and provenance before
publication. This follow-up does not invalidate the accepted e652 review or
require another image campaign for that unchanged head. Reverting the classifier
restores conservative scheduling; there is no persisted-state migration or
machine deployment requirement.

**Review correction at66c881d: prove the declaration's lexical context.**
Reviewer0 found that the unique line matcher also accepts the same text inside
an indented string. No existing guard establishes root context; this is a valid
omission finding, not an accepted alternate input syntax. Narrow the recognizer
to the current literal root preamble: from the absolute start of the file,
whitespace, opening attrset brace, the literal `description = "vpsAdminOS flake";`
assignment, and the primary `inputs.nixpkgs.url` assignment with a simple literal
`github:NixOS/nixpkgs/nixos-YY.MM` URL, followed by the guest assignment. Allow
only whitespace between those tokens and no escapes/interpolation in their
literal strings. This establishes that no comment, string or nested set is open
before the guest line. All preamble bytes remain in the comparison; a changed
description or host URL is never normalized away. Do not use a multiline
line-start anchor in place of the absolute file-start guard.

Only remove the unique supported guest assignment after this prefix proof.
The absent-key side of an add/remove still retains the complete original bytes;
unsupported nonempty occurrences return shared. Different preambles, comments
or computed forms remain shared rather than extending the recognizer. This is
an intentional format restriction, not a general Nix lexer/parser. Keep the
current product flake layout; update the disposable fixture's prefix/order to
match it. Add before/head cases changing only the declaration-shaped text
inside an indented string, multiline quoted string, block comment and nested
attrset; each must select shared. Preserve genuine root add/update/remove
positives and mixed-host negatives. This correction affects the existing
comparator/tests and an explanatory comment or owning paragraph only; no input,
lock, guest-output or runtime change is needed. Owner6 applies it after the
frozen review handoff, reruns affected quick checks and commits through normal
hooks for affected review. Prepared Nix projections remain pending on the final
corrected head; do not evaluate the rejected matcher revision merely to keep
verification moving. Current e652 container acceptance remains independent.

### Simplified static boundary

**Sufficient superseding brief; lead accepted and releases owner6's isolated
source/index window on recording this section.** The user requested a materially
simpler patch. Delete both flake.nix and flake.lock special comparisons entirely;
do not implement the proposed preamble repair. Owner6 and reviewer0 hold no
concrete safety/contract gap in the smaller boundary. Their statements are held
source assessments, not a new verification result or closure of the finding.

Retain the mechanical guest extraction and fixed interfaces already described:
one owning `nix/flake/containers.nix`, four fixed guest fields, generated
`container_*` aliases and `template-*` packages plus the two fixed generic
template aliases. Host construction and all other shared bindings stay outside
that file. In discover.sh, keep only the exact owning-file exemption ahead of
the existing broad shared-path case. Restore the original conservative handling
of flake.nix and flake.lock; no content parsing, lock projection, registry or
new exemption for any other path is needed. Canonical validation, manual/full
selection, exact-target union, removal proofs, path handling and failure behavior
remain unchanged. Full source/lock capture and coverage identity checks remain
unchanged; no producer equality or receipt transfer follows from classification.

Source-only changes to guest module selection, export maps and template bodies
can skip qualification when confined to this file and existing guest-only paths.
Normal guest checks and image selection still apply. Every flake declaration,
lock or shared-binding change remains shared, including guest-only pin updates
and lock metadata changes. Thus the original e652 release addition and this
extraction's shared wiring still select qualification once. This deliberately
does not solve guest-only lock-bump over-triggering. It preserves a useful source
boundary without the machinery needed to prove input isolation from Git blobs.

Expected scope remains six paths, dominated by the existing114-line guest-body
move. Owner6 estimates discover.sh's added75 lines shrink to about3, and roughly
100–110 obsolete fixture lines disappear; these are planning estimates, not the
final diff. Remove the fine-grained declaration/leaf/graph fixtures and helper
setup used only by them. Keep small existing-suite cases for the owning-file
positive, owning-file plus exact target, and owning-file plus shared flake/lock/
binding changes. Retain the pre-existing complete selector suite. Replace the
process paragraph's parsing claims with the static boundary and explicit pin
tradeoff; send candidate prose to lead for its direct writing pass.

Owner6 preserves original66c881 and its review finding, implements only this
deletion/narrowing, runs existing selector/syntax/parse/format checks and normal
hooks, then amends the one owning unpublished logical commit. No new pin or
product module behavior is introduced.

**Completion and authority update.** Final cd690392 retains the guest extraction
and removes the72-line comparison machinery. Lead accepted the direct deletion
under the narrow-fix rule and closed CI-GUEST-DECLARATION-1, retaining the other
review conclusions. Operation73753ce0 passed the original module projections,
all nine selector leaves and complete six-template/alias/input-lock assertions
on this head. Public container template attribute names remain unchanged.

The user explicitly said, "better, this can be merged if it works," in the
pending separate vpsAdminOS staging-merge context. This supplies conditional
staging authority for the simplified fix; do not ask again for that same scope.
Lead owns the remaining ordinary readiness checks and publication scheduling.
Container e652 integration remains first: its actual named image-pair successes
are accepted, while main CI was still in progress at the saved15:51 snapshot.
No merge is established by this record. The separate fix follows under its
recorded authority and actual verification; no extra architecture gate applies.
Host/provider/CONFIG, deployment and image publication remain parked.

### Workspace restart checkpoint: runner3 diagnosis

Read-only diagnosis of main run47338434318/attempt1/e652 completed. One GitHub
job read bound job145103259048 to runner3/10916, Run tests step since14:49:26 UTC.
Exact task process chain is ruby3512315 -> nix-build3512666; the client's Unix
socket2152015773 peers with nix-daemon3512683/socket2152055036. The service has
a private mount view: read the attempt through `/proc/3512315/root/ci/`, not the
host's bare `/ci`. The exact log suffix is
`os-test-runner-109335108-47338434318-1/prebuild-20261204-3512315-tvl37a/build.log`.

At16:11:23 and16:11:55 UTC, that log grew7,817,499 to7,920,142 bytes, with fresh
mtime. Current producers included crontabs, stage-2-init and multiple etc
outputs. At16:13:40, the bound daemon had many running cc1/cc1plus/as processes
and sqfstar; compiler/make cwd reads included `/build/build/gcc`. The log records
actual i686-musl binutils2.46 and nolibc-gcc15.2.0 builds:
`2zm8byqlh4vfxwl6mxbywd5m4l57razw-i686-unknown-linux-musl-binutils-2.46.drv`
and `zndqjkb71p3rd7kzyw2q82q8yg7q91hl-i686-unknown-linux-musl-nolibc-gcc-15.2.0.drv`.
Ordinary kernel common.nix:70 uses the i686 static stdenv for compatSysinfo,
consistent with this toolchain, but exact parent edges/cache-miss cause were
not queried. Inspected kernel records were module/config/initrd assembly, not
proof of full kernel compilation. No production was stopped.

No VM tests had started: the attempt had only test.log and its prebuild
directory; the runner waits for the full batch before runtime. At16:11:55,
runner elapsed82m29, Nix child77m39, client CPU38m43 unchanged between samples,
and RSS about72GiB. MemAvailable was about24GiB, swap free about8GiB and task
filesystem free about326GB. These observations show active compilation/image
preparation, not a current stall. They neither establish that80+minutes is
normal nor explain all earlier time; no phase-timing or cache RCA was launched.

All host/read commands are joined. No new eval/build/VM/acquisition, observer,
restart/rerun/cancel/cleanup or product edit was launched. Existing runtime
observer633cd8f7 remains sole continuing owner. Early result was delivered to
lead as debf98ec-320d-4c63-b8d1-bf748052bb0f. Full result uses stable message ID
bd459386-fdb0-4bdb-b7ec-7568899edfce; report_to_lead refused caller identity, so
the established `dev-session team assign --from architect0 --to lead` fallback
was started in tool session90761. It then ended1 and joined: workspace maintenance
is awaiting completion and new work is held. Delivery remains unconfirmed; after
activation inspect receipt state and, if needed, retry the same message ID/text.
All owned command handles were joined and no child agents were owned at pause.
After the explicit resume command, checkpoint/current state and roster were
read. State contained the early receipt only. The identical final message ID
and text were retried through the existing fallback and delivered successfully
(session67893 exit0, returned matching clientUserMessageId and `steered:true`).
That handle is joined. No host checks, CI observations, tests or children were
restarted; the16:11–16:13 findings remain a historical snapshot, not fresh status.
