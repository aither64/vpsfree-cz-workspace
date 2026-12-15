# H-runtime: host acceptance from current CI

## Older-boot rolling fixture preparation, 12 December

The rolling VM now boots deployed staging
`c421d5ec44b6ca3192d3fa436fbfbe075bf485e4`, tree
`af2632eb55e2af8cfb753d566f6be7dbf86fdbdb`, and switches to the reviewed,
published `606b161262f37582f61c52b2ba318cd79f4a90d4`, tree
`5a5e6595beff42e39fa8273cb2d18baff9311613`. Its parent is `b74d22eb`.
The committed trees differ only in the RSpec workflow and dev-shell outputs.
The lock is byte-identical. The planned `b74d22eb` fixture never ran.

The active entry is `binding-606b1612.nix`
(`2c77ca14c2a60ab0c8ec714b7876c199dce1c3cc497cc5d9be011cfdb1cc3124`).
The metadata and cost command is `bash fixture-plan-606b1612-immutable.sh PLAN
PLAN_SHA256 CAPTURE CAPTURE_SHA256`, using absolute paths and
`vpsadminos-final` as cwd. Script SHA256 is
`56494eba98d88018c307dcb81391f8d71abedde0031cf02560dc8028760de24d`.
Both still use `rolling-c421.nix` and the existing assertions. The exact
source delta, Nix parsing and formatting, and shell syntax passed.

Discovery passed in the
[final qualification run](https://github.com/vpsfreecz/vpsadminos/actions/runs/49011235102/attempts/1).
The original plan is artifact `16632504975` from job `150751432162`.
It is saved in the OS worktree as
`.gems/a-refresh-20261210/606-publication-1/hosted-plan.json` with SHA256
`da84e7f78b490c6f24bb5cc4e1804570be29edeef8ded37c00b2f5f6a5fccd71`.
The 79,709-byte file matches the b74 plan apart from the actual source
revision. It selects the seven 6.12.113 build-1 releases and the intended
AMD affinity row. Capture job `150754107284` passed strict verification and
the public cache step. The original archive is artifact `16634805979`.
Its verification record binds the hosted plan digest and the capture digest
`40863255757227a1216f8e5535ed826e4109a83f67799d3267a503c2c980b553`.
The 98,586-byte capture member is preserved byte for byte as
`hosted-capture-16634805979.json` in the fixture directory.

All seven 6.12.113 producer, module, target, manifest, inspection and closure
identities match the retained records. Their captured prerequisite lists
contain 122 distinct paths. Owner0 found two byte disagreements in the
separate 6.12.48.1 kernel and dev prerequisites and reports that the 6.12.113
local and public prerequisite metadata match. Owner0 supplied the original
`hosted-capture.json` next to `hosted-plan.json`. Its bytes match the fixture
copy. A local Nix store query returned the exact captured union of 122
requisite paths for all seven producers. The subsequent validity query
reported zero invalid paths.

The lead released the scoped 6.12.113 handoff. Preflight found neither an
attempt directory nor a running fixture. The metadata and cost command
completed with exit 0 in session `69678`. It registered fresh derivation
roots under `metadata-606b1612-1` for JSON producer `6s1wl6y0…` and runner
producer `f9mjhbk9…`. The two-output dry run reports 99 derivations and 121
signed substitutions, 62.3 MiB download and 319.4 MiB unpacked. The graph
contains no 6.12.48 paths. Its planned work includes one streamed squashfs
image, system and initrd assembly, the existing Go affinity probes, the
runner's small C extension, and the declared legacy 113 artifact restore.
The restore uses the locally valid packaged Nix output. There is no planned
kernel, compiler, or livepatch producer rebuild. Before realization the
host has about 15 GiB free on the shared store and temporary filesystem,
33 GiB free shared memory and AMD KVM access.

Realization completed with exit 0 in session `79964`. It started 97 of the
planned builders and copied all 121 planned substitutions. The registered
output roots protect fixture JSON `p6ff3xj6…` and runner `qix1qhwv…`.
Their realized closure contains all 122 captured paths and excludes
6.12.48. The staging squashfs is 1,524,813,824 bytes and the remaining free
disk at launch was 13,096,456,192 bytes.

The existing JSON runner started the single guest in session `41073` at
22:14:52 CET. Its state is `/tmp/h113roll12-606b-1`. The logged QEMU launch
uses the `pski98ds…` kernel, `lcnp7ckl…` initrd, `px0zcvcd…` staging
system and `g5iz1m5v…` squashfs with 8 vCPU and 8192 MiB RAM. The exact
runner was
`/nix/store/qix1qhwvbkzqza968pzb9y23lrcj5qgr-test-runner/bin/test-json-runner`
and the fixture JSON was
`/nix/store/p6ff3xj6j2m84qn9396b82zggfgr8yi1-os-test-upgrade-livepatch-6.12.113-from-c421d5ec44b6.json`
(SHA256 `2c5b651973086575962ba5b52bd262a4177e5e1677ce280c186716aad80a6be9`).
The command used one job, a fresh state directory and the ordinary direct
runner timeout.

The rolling VM **passed**, with runner exit 0 and `expected_success`.
The single example took 330.34 seconds and the full runner took 342.59
seconds. It booted
`/nix/store/px0zcvcd9d3lg1cz6fbfz2gw9c7hnxq5-vpsadminos-system-vpsadminos-26.05.git.c421d5e`
and switched with automatic patch loading disabled to
`/nix/store/pqyz7m1kslpxl4q9bplz4qcc9v6615yv-vpsadminos-system-vpsadminos-26.11.git.606b161`.
Boot ID `11ec6cdc-6f1b-4dc8-a88d-0501a72847cc`, the build-1 kernel and
booted module tree stayed the same. The old manager loaded canonical
releases 1–6. Their enabled states, module objects, applied marker bytes and
metadata, and module-tree links survived the switch, load and reversal.
The new manager showed `6.12.113.6 → 6.12.113.7 → 6.12.113.6` without
errors. The fixture verified removal of release 7 after reversal.

All six generic workload counters advanced at each of the ten checkpoints.
The native and 386 affinity workload advanced from 1 to 551 operations,
and both workloads cleaned up. The kernel fault checks passed. The log
contains udev notices for unknown `net_driver`, `tpm2_id identify` and
`factory_reset status` builtins during the switch.

QEMU exited 0 after normal poweroff. The runner recorded `kill NONE` and
destroyed the VM state. Virtiofs reported client disconnect and shutdown.
The recorded QEMU and virtiofs processes and socket files were absent.
One regular virtiofs PID file remains with the saved state. Free disk
after teardown was 11,388,977,152 bytes. The two output roots remain
protected with the original metadata roots for acceptance and recovery.

The original raw evidence is under `/tmp/h113roll12-606b-1`. The fixture
directory's `metadata-606b1612-1/runtime-evidence/` preserves the primary
logs and result. The semantic result marker SHA256 is
`ffe3912be9537d7fe6feba5b31e36d45c1ded7ecc263fb6e84f475d1f65313f0`.
This closes the 6.12.113 rolling fixture. The separate historical 6.12.48
original boot remains unobserved.

### Historical `b74d22eb` preparation and retained c421 product evidence

The earlier switch target was prepared at
`b74d22eb9c504630946f4e78e23c84c2b2635643`. That clean 12-commit successor
has the exact `90287f25` tree `04801e2bdc8bbf7cdf9b6bf673f5d0093f6d167f`.
Independent review passed with zero findings, and the feature was published.
The lead kept this exact rolling pair while the separate RSpec shell
correction proceeds. Any reuse for a successor requires accepted runtime
equivalence. A read of the immutable Git
objects confirms that the only change from `77862890` is `flake.lock`, with
the 26.05 host at `d80303f81960ce9fb2a936d5346dc2d84b847b6f` and the stable
guest at `66c57d8321982360dbdfea29dc7815778ae28b97`. The c421 lock SHA256 is
`83dba6eea2a54f86b1d6d842baa31f39cb3dd2f9a9b42b3750ae16334cbac35a`.

The inert fixture source `rolling-c421.nix` in the same fixture directory
has SHA256 `a80a66c0118af741087c1ada7a3b781d3174b2bf75541a3aac91802c93de25d5`.
It changes the baseline and test name and checks the exact staging lock.
Nix parsing and formatting passed. The existing Ruby assertions and exact
kernel and seven-module guards carry forward. The earlier bindings below
remain historical.

The successor entry is `binding-b74d22eb.nix`
(`916e9b4af8c63ef3075b0043e04142e991c57c97c5054be7ccf13cdef0037826`).
The earlier metadata and cost command was `bash fixture-plan-b74d22eb-immutable.sh PLAN
PLAN_SHA256 CAPTURE CAPTURE_SHA256`, using absolute paths and
`vpsadminos-final` as cwd. Script SHA256 is
`a700a9fd704c0e42c04cecce70ffe73acbd305d8d277550d3f020977cef6b2bd`.
It verifies the reviewed revision, tree and lock from the same immutable
Git repository used by the binder. This lets owner0 use the worktree for
the CI correction. Shell syntax and the immutable object checks passed.
The metadata directory `metadata-b74d22eb-1` is absent. Owner0's actual
c421 product comparison passed all eight kernel/ZFS graphs and nine public
release rows. The saved source and lock match the intended boot. All seven
6.12.113 rows match the retained producer paths, module names and paths,
configured target, manifest hash and input digest. See
`.gems/a-refresh-20261210/c421-replay-1/` in the OS worktree.
`projection-1.staging.stdout` has SHA256
`2c00db6c7252a44d1cfe25862bf1f1e60dfa0f5b314c19fe551725744dd3d30b`.
`remaining-2.product-comparison.json` binds it to the effective candidate
products and equivalent successor tree. Its SHA256 is
`3b80b2d292cf9dae8c69207022df220c5d1eabc4b68521964f4e8398ac908a2d`.

The same directory holds the actual successor plan
`remaining-2.plan.json`, SHA256
`e42c0ef2bddf6937d398e7b5a3664c878db49395297eea7149898755914882dc`.
The 79,709-byte plan has 44 rows across three sets, including the seven
build-1 releases and the intended AMD affinity row. Its saved bytes match
the reviewed predecessor plan apart from the source revision. The shared
[qualification run](https://github.com/vpsfreecz/vpsadminos/actions/runs/49008687785/attempts/1)
is the source of the verified capture. Owner0 will supply the original
paired plan and capture as soon as they are available. Verify the retained
artifacts' current validity and closures before the resource check.

### Historical `77862890` and `90287f25` preparation

The user selected `66c57d8321982360dbdfea29dc7815778ae28b97` from
`nixos-26.11` for the final host and stable guest inputs. The rolling test
will boot the original deployed staging `77862890` and switch to the new
candidate from owner0. The `0fef04ba` binding and cost command were prepared
but never run. No fixture metadata roots, build, or guest effects need
reconciliation. The hosted `0fef04ba` qualification may finish at its own
revision. Its receipt belongs to that revision.

The refreshed candidate is `90287f25cd8e2a27b991d9c15b81e9e3e321b61e`,
tree `04801e2bdc8bbf7cdf9b6bf673f5d0093f6d167f`. A read of the committed
lock verified that the independent host and stable guest inputs both resolve
to `nixos-26.11` at the requested revision and NAR hash. The lock SHA256 is
`ef7b6c6ad00719f7a6e296bb7147f6e90202f6e7d28ad9b081e90c5859bd3e51`.
The shared Nix and Ruby fixture sources retain their previous static checks.

The new fixture entry is `binding-90287f25.nix`
(`88fd3a225e442927d92761c39e146310e6a0d4bd19106bbf2f2436e2ed9e9de2`).
The metadata and cost command is `bash fixture-plan-90287f25.sh PLAN
PLAN_SHA256 CAPTURE CAPTURE_SHA256`, with the script's absolute path and
`vpsadminos-final` as cwd. Script SHA256 is
`e439a0bfe33dfec6e085c0aad21f204e9f0204895edf35471ca2f32cbe4ee4db`.
Nix parsing and formatting, shell syntax and the exact source deltas passed.
The script checks the new head, tree and lock and retains two derivation
roots before the dry run in `metadata-90287f25-1`. That directory is absent.

Owner0's refreshed product comparison passed all eight kernel graphs and
nine public release rows against staging `77862890`, including all seven
6.12.113 build-1 identities. The comparison and canonical plan are in
`.gems/a-refresh-20261210/nixos2611-66c-1/`. The comparison
`metadata-90287.product-comparison.json` has SHA256
`4828c714479d560757008fc1843a47bbb2556bc9b6669c4aab115ec4c974f83e`.
The 79,709-byte `metadata-90287.plan.json` has SHA256
`8d041de63a45a27d6321b36ac1556b67fcc44e6e49926cec1d597669434fc43a`.
It selects the seven contiguous releases and the supported AMD release-7
affinity row for this fixture.

The `90287f25` quick checks and independent review passed. Owner0 stopped
before publication when the authoritative staging ref moved from `77862890`
to `c421d5ec44b6ca3192d3fa436fbfbe075bf485e4` in a lockfile update. The
published feature remains `0fef04ba`. The current fixture binding preserves
the exact `77862890` boot and `90287f25` candidate pending the lead's
decision on the ref change.

The local plan remains preparation evidence. A real `90287f25` capture
requires publication and the automatic qualification run. The synthetic
admission capture checks schema. The `0fef04ba` capture belongs to its
earlier head. Fixture evaluation and the VM remain held.
The staged boot and `.6` to `.7` manager transition follow the
[refreshed inputs brief](design.md#refresh-the-declared-nixos-2611-inputs-12-december).

Owner0 reconstructed the history to correct the Perf and kernel interface
ownership and commit messages. The successor is
`0fef04baa6a2c52bfcb07f8e4860fb808f3c188d`, tree
`0b41baa5b6698c416ffff192bc13ec93e517e6e8`, on the same staging baseline.
The final tree diff from `55b42f6c` contains only `README.md` and
`docs/os/livepatches/process.md`. The `55b42f6c` binding, plan and product
comparison below remain historical evidence.

The inert successor entry in the same fixture directory is `binding-0fef.nix`
(`0fe13237e5fcfc841b6428e5a29729fa94c7daaa10ea5d78b78d3912eddda370`).
It changes only the candidate revision token. Parsing and formatting passed.
Use that entry with the successor's actual paired plan and capture as
`planPath` and `capturePath`, and the ordinary metadata and runner commands
described below. Owner0's final metadata checks passed. The lead accepted
the independent source review with zero findings and had released the fixture
assessment and one-VM run at that revision. Owner0 owns its hosted capture.

Current staging `77862890714042bca134cc626385ac3b278d8d29` is the deployed
compatibility authority. Owner0 supplied the clean candidate
`55b42f6c07d4e6a706e3f84b05b4a2cdcbcf9773`, tree
`8d694257b867db2027b4fc97fae6b8ee7398bd7a`. Owner0's comparison passed
for all eight kernel graphs and nine public release rows. Seven 6.12.113 rows
join to the retained local records by exact producer, module, configured target,
manifest and input digest. The owner0 receipt is
`.gems/a-refresh-20261210/remove-retained-39f-1/saved-product-comparison.json`
(`4f11ed38f0ef8928123dc409f56c0ad6de7a7f3efade2423c30b82ef99c81896`).
Owner0's remaining source checks passed at `55b42f6c`. Its 12-owner, 150-path
review packet records no migrations. Owner1's
checks read saved records and fixture source.

The ignored session fixture is in the final worktree under
`.gems/h-runtime-evidence/older-boot-20261212/`. `binding.nix`
(`6340ba5e9cb85c17bb4270d9130a52b943c1d18bcf0825994a4be339ca67b755`)
selects the exact two normal source factories and the unique release-7 affinity
row from the supplied canonical plan. `rolling.nix`
(`0599484dadef34e5a2809e77026176d2834ff9e02e66586550c7ce11e6b13ac6`)
uses normal make-test, binds the captured lock hash and binds the final flake
source runner. `rolling.rb`
(`ce11dd3bf80a55d183b83d9c5f4e8cdfab56b69bab2ed234ebcf71bdbbe10f9f`)
contains one fail-fast example: boot staging's explicit 113/build-1 profile,
manager-load canonical releases 1--6, switch userspace with automatic loading
disabled, manager-load 7, then manager-unload only 7. Boot/module-tree identity,
the six module objects, exact applied markers, manager state and workload
progress must survive every boundary. The guest command and expected manager
package entry are both resolved through the production wrapper symlink. The
fixture installs the existing generic workload and affinity modules in both
profiles. It requires equal helper derivations and outputs, then invokes their
bound executable paths in every phase. The normal runner owns VM teardown.

Nix parsing and formatting, Ruby syntax, embedded Python syntax and the static mutation
boundary passed (`rolling.quick.json`, SHA256
`70cdbd4d006230083420f41283fc99ada1301d24c25e70198255f29845c6c449`).
These establish no module evaluation or runtime behavior. The proposed guest is
one VM, 8 vCPU, 8192 MiB RAM with matching shared memory, one runner job. The
normal 7200-second runner timeout is a failure ceiling, not a duration estimate.
Boot/candidate packing, helpers and actual runner costs remain to be planned.

The retained older-boot release-1 proof leaves the loaded-prefix transition
unverified. The normal `55b42f6c` plan at
`.gems/a-refresh-20261210/remove-retained-39f-1/admission-1.plan.json`
(`7f6740a1228278e2bbebccde5f4f6bb35a10663b40a1382ae2563e886b728df4`)
contains the seven contiguous build-1 releases and the unique AMD release-7
affinity row. The neighboring synthetic admission capture has zero artifact
hashes. It is a schema fixture.

After favorable review of the successor, consume the ordinary combined
qualification capture and its paired plan if they bind the successor source,
lock and exact seven build-1 modules. If a separate capture is needed, the
existing `recipe.json` records the command shape for selecting 113 from the
branch-matched plan with `discover.sh --input` and using ordinary capture and
verification. Local reuse of
the equal outputs requires fresh store validity, requisites and registered
roots. Fixture cost and execution require separate normal admission. An
unexpected kernel/compiler/producer build or an identity mismatch stops the
operation. Historical 48 remains
separately unobserved without its exact five-field original-boot snapshot and
does not block 113. Earlier H results and sources remain unchanged below.

`binding.nix` takes the absolute paths of the paired canonical plan and
verified capture as `planPath` and `capturePath`. It selects the AMD row
`6.12.113.7--fix-container-affinity-short-mask-container-affinity-operation-safety--amd`.
The existing recipe records ordinary `nix-instantiate` invocations for the
`json` and `runner` attributes and the command to run the realized fixture
with the rooted runner's `bin/test-json-runner`. The inputs for execution are
the rooted fixture JSON, the rooted runner and a fresh owned state directory.

For `0fef04ba`, the local canonical planner reference is
`.gems/a-refresh-20261210/remove-retained-39f-1/review-followup-1/final-source-1.plan.json`
(`871a5d49ea46756e72cf7a96a79db6b38e17b056427dcee48b7cce24ec05781a`).
The final product comparison passed all eight graphs and nine public rows
(`fddd3283d1a76f823123ac5f5877a64bc862bf9a92e8726311fb3a899af678f3`).
Owner0 identified the [shared qualification run](https://github.com/vpsfreecz/vpsadminos/actions/runs/49000079326/attempts/1),
workflow 418457006, queued at the initial exact-head snapshot. Owner0 will
supply `livepatch-plan-49000079326-1` and `livepatch-capture-49000079326-1`
as a pair when their artifact inspection passes. The original plan was to
use the verified capture without waiting for hosted VM results.

`fixture-plan-0fef.sh` in the same fixture directory passed shell syntax
(`9ed0510415fac0769553026a94f130e95baeb1860fe1073911cbec5cfa36b891`).
Pass the absolute plan path, its SHA256, the absolute capture path and its
SHA256. The script roots the exact JSON and runner derivations under the
fresh `metadata-0fef-1` directory and emits a two-output dry run for cost
assessment. The ordinary commands preserve their stdout and stderr. This
preparation has not instantiated the fixture. The VM preflight found AMD KVM
access, 64 available CPUs, about 63 GiB available memory and 33 GiB free shared
memory. The store and temporary directory share about 44 GiB of free space.
Refresh capacity before realization and guest launch.

## 22f H residual assessment settled; costly work held for released inputs

Sole3b481d90 PASSED0, original command completed0/chunk72d5a3; supplied
native6065/turn6699 is terminated, terminal2f2c2e4355eef5de82589542ec055be9 accepted.
Report922ms, aggregate capture913ms and plan child1687836 capture910ms retain
separate labels. One child exited0/joined, active child and exception null;
no new observer/query/replay. Plan stdout216B/SHA331f9d1c binds hbd1->ppjh;
stderr12596B/SHA272fcdec reports127planned derivations and57cache paths,
rounded1.3MiB download/132.0MiB unpacked. These are availability/cost snapshot
reports, not actual build/copy counts, wire size or measured resource use.

Finite exact comparison against accepted G60 receipt6bc4e175/recipes6315b702
establishes40matching producer records:16gem actions,22non-CC actions,LXC7 and
curses FOD. Every actual H-required serialized metadata hash matches the saved
G row, preserving encoded outputs/inputs/recipe. Their apparent first-cold gap
is closed by existing exact assessment, with no repeated shared classification.
The newer supplied completed c185 receipt72984B/SHA256
`b6d9ba3221bb874d14e0cc7fa343a8be8cce040ffe69e16b165c8aad20b61d66`
confirms all60builders/59copies completed, including all40matches, and actual
public527r/Native9pq load/create+enter plus private11/0failed/0pending. It supplies
normal teardown completion; no active G tool/output was observed by H. These
are exact shared producer results, with no mount fixture/original5/H all10 transfer
or future availability guarantee.

The87H residual records are86non-compiling configuration/template/helper/symlink/
module-copy/initrd/toplevel actions and one tar/sqfstar image compression. No H
residual native/kernel/compiler/source action remains. Reselected nuke-refs m6j
exactly matches old H154d1dd3 and is Perl substitution/check, not C compilation.
The target-side initrd uses the ordinary make-initrd recipe/zstd -10; actual
boot rgmz/p3nm8525c439 byte proof is reused without rebuilding/decoding it.
53of57cache paths overlap G's snapshot; the four H-only paths are libarchive out,
LKL lib,ShellCheck and libredirect out. They are normal signed substitutions only;
missing/trust drift cannot authorize their source or toolchain builds.

Consumption `final-switch-plan-1.consumption.json`,47578B/SHA256
`98160ac4531ef4f95c71152aa0f7e52d945886120d263c8382f9d658a9281370`,
binds source/raw/status, exact40reuse, completed shared scope and87residual result.
`final-switch-plan-1.residual-recipes.json`,881111B/SHA256
`6c40e66d69cac7c49559574c353721e255174d59a0734a3699c6055dc159029c`,
holds only the87H record views/hashes and nine necessary direct source hashes;
724literal prerequisite roots are a future validity guard, not a current validity
claim or recursive query. Exact serialized record hashes preserve all normal
checks/transforms; shared rows reference owner2's existing assessment.

The useful static follow-through contract is settled for22f: one HJSON-only
provision/output root/config identity, excluding the40shared builds; one actual
osctld-basicEnv require-lxc check whose real loaded lxc/lxc.so belongs to the
declared Ruby-LXC output, reporting LXC.version; then actual public527r runs the
normal final ppjh JSON once at a fresh short state path with all10unchanged,
8192MiBRAM/shm/4CPU4-1-1/one10Gdisk/900s case timeout and normal destructive
worker/QEMU/virtiofs teardown. require/version success is a consumer check,
not exact loaded DSO identity/full ABI proof or a guessed6/7 requirement.
Normal G private11 is reused, not repeated. sqfstar zstd10/mem2048M has no processor
flag, so proposed fresh H admission requires full visible worker CPU despite
jobs1/cores1. Proposed16GiB memory/shm and48GiB shared-FS floors, residual assembly/
compression1–15min plus case timeout/combined5–30min allowance are conservative,
unmeasured22f proposals, not G authority/current fit/old two-output timing reuse.

Lead now HOLDS costly H work while final inputs are reconciled to the verified
released nixos-26.11/ddb397fda8b255035d717e1d2b9170f57a8edfc7. No H operation is
active/interrupted; no provisioning/final guest source is declared launchable.
Current reviewed22f still pins release-26.11/3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495.
All exact22f/G/H evidence, roots and failed/unlaunched records stay intact.
No concrete H module/library selector change from the repin is held; producer/
output equality is unknown even where upstream source helpers are byte-equal.
The next dependency is explicit final source/input identity and affected reuse
disposition before freezing/admitting executable provisioning/all10. No silent
repin/relabel, product/index/history change or new review gate was introduced.

## Final metadata retention PASS; H-only dry-run ready

Solef88e2a59 PASSED0/source session81301 completed0; supplied nativefdab/turn04f9
is authoritatively terminated, terminal0a32d3cbfb5eb9f53597855becd1aceb accepted.
Reported approximately341000ms is the outer estimate; actual aggregate capture
is295856ms and eval child1513069 exited0/joined292244ms. All nine recorded phase
children exited0, active child null/exceptional join null, no skipped phase.
These are separate clocks; no new observation or join was performed.

19 present metadata records verified0 in117ms;10 missing records were recreated
in ONE repair. Complete stdout31037B/SHA5c9620c7 and stderr18042B/SHAc2dcc0c2
are byte-identical to saved3f, including all six ordered H observations. All19
present bytes stayed unchanged and all29 records were regular after the attempt
and retention. Exact two producer outputs and seven full-script context outputs
passed. Both fresh metadata roots ending fixture-3/runner-3 have exact links and
normal per-path recognition; actual reference unions cover all29. Normal root
query stderr records three stale coordination-notification auto-link removals;
no H-directed cleanup or disappearance-cause claim is added. No output build,
decoder or guest acceptance follows.

Consumption `final-switch-retention-2.consumption.json`,36155B/SHA256
`3e73f55013a25379f8f809385bacdf56907f695e063a779619f462181e77b4a5`,
binds exact source/argv/all raw/status and phase clocks. Bounded reads of the ten
returned H-specific metadata headers separately bind all seven named targets to
their real producers/outputs. The retained original role ledger plus complete
exact token inverse establishes names; actual single-out headers establish the
producer correspondence. This is separate from the collective seven-context
output-set proof. Empty split string contexts remain empty; no singleton string
context or correspondence from query row order is invented.

The smallest remaining assessment is UNLAUNCHED
`final-switch-plan-1.source.json`,14059B/SHA256
`8ff16191fc978759a18ff115c7f545d1f4f0c0d036dbaae4a6cdbecc137c6acb`,
invocation3b481d90-34d6-449e-abbd-8b162a769898: ONE ordinary no-build dry-run of
the retained hbd1 fixture JSON producer's out output. Its normal references cover
required final boot image/system/seven targets and launch operands. Existing
source/text/context/producer proof is reused; no factory/old-baseline evaluation,
independent host/ISO/runner root or duplicate shared classification is added.
Normal configured signed-cache availability/narinfo queries are the prospective
effects, with dry-run/no-link/jobs0/emptybuilders/nonIFD/nofallback/signatures.
Metadata hashes and literal retained fixture link guard freshness; no repeated
root recognition query, repair/root mutation/acquisition/build/decoder/guest.

Python/Bash syntax, exact single-root/argv/contract/no-mutation guards pass;
eight operation channels are absent. Quick receipt1866B/SHA256
`a5c8bfab563212f12488175f40ef745aaafc5788403be7c8f75825ad1824574d`.
Expected seconds to several minutes, actual planning extent unmeasured;4GiB
memory/free per distinct grouped filesystem are conservative launch floors only.
Lead fresh resource/monitor admission is next. Actual work/copy/build cost remains
unknown until that result; first unassessed cold/compiler/native/kernel/fetch
discrepancy is returned rather than added work. Exact rgmz/p3nm8525c439 byte proof
is reused. Peer2 confirms shared14provision/two-probe/public-load/private11 receipts
are still NONE HELD;8a11 classification remains pending provisioning under that
owner. Final H all10/teardown remains unclaimed. Product/index/history unchanged.

## Known missing metadata: one-repair/retention PREP ready, unlaunched

Lead's finite admission lstat stopped at first sorted missing declaration
`/nix/store/476mzhgqih16xmzkgdgyx2iqy5bzw14g-vpsadminos-system-vpsadminos-26.11pre-git.drv`.
That command exited1 with no surviving work, Nix query/root change or source/
monitor25899589 launch. No later29 availability or disappearance cause is known;
retention1 files08540f6a/c0325e22/14a22536 remain unchanged and unlaunched.

Fresh `final-switch-retention-2.source.json`,18850B/SHA256
`5ff120761f29f2b076ec54ce31a4ef18f3d0f65ab9ee594c09c88bba5b9f3cb6`,
invocationf88e2a59-4fe4-4cb4-bc9c-e6ad049aa3c8, extends the same FILE sequence.
It checks only29named records: present wrong types or normal named registered
content-verification failure stop before repair; present bytes are hash-bound
across the attempt. Missing records permit ONE offline eval --repair of the SAME
bb5e6429 expression/arguments. Complete stdout JSON bytes and all six ordered H
trace records must equal saved3f, preserving normal JSON/text/context/producers,
the corrected exact whole-target-token/all10 proof and empty substring/full-seven
script-context distinction. If every record is present/verified, repair is
explicitly not-needed/skipped, without a child result. Any post-attempt missing,
content/identity/order mismatch or later failure stops without another repair.

The uninterrupted sequence then performs the existing exact2producer+7context
output checks, fresh direct roots ending fixture-3/runner-3, normal recognition
and actual reference coverage. No intermediate unrooted handoff, extra roots,
provider/tuple change, output realization/build/decode/guest or new framework.
Old3f remains FAILED1/eval0; exact rgmz/p3nm packed-byte reuse remains unchanged.
Python/Bash syntax, exact-argv-only-repair delta, complete key/conditional/no-clobber
guards and actual retained-data equality positive/negative cases pass. Quick
receipt3156B/SHA256 `d98dd04bcd0bc656473ffff5e4d6b86431d3c3729a9d438ec2e44b785bd49328`;
44 new operation channels are absent. Provisional1–5min, unchanged conservative
4GiB memory/distinct-filesystem floors; fresh lead resource/monitor admission is
next. No target action was run during PREP; source/index/history stay frozen.

Implementer2's shared runner binding d9537546 and shared-only assessment
`mount5-shared-runner-1.assessment.json`,90914B/SHA256
`8a11cc226e00458e9181dbf0f2906092ed22e05f2dd0dd6c4b9bae50dbb9b8c8`,
are hash-verified reference evidence. The exact14shared selected producers
(including ghz8/527r, wrappers,8igl/7yjvy,hj96/9pq1) are classified; b330
realized none. Exact Ruby69n/rqiiv has accepted b92 reuse. Shared provisioning,
private-native/two-probe/public-load/11-case checks remain peer2-owned and pending;
H will reuse actual equal receipts without repeating classification/provisioning.
No mount fixture or H all10 proof transfers, and no active G output/tool was read.

## Final binding consumed: comparison defect; retention-only continuation ready

Sole3f29668c retains immutable outer FAILED1/source session16996 completed1 and
the supplied native27eb/turn2eea terminated authority (terminal2551b24a1562741d35224c557409903e).
Monitor-reported102489ms and outer-capture102489ms are separate labels;
eval child1154416 exited0/joined102449ms. All four recorded phase children
(three source guards and eval) exited0, active child null, no exceptional join.
No declaration/root/reference phase ran; both planned metadata roots were absent
in the failure snapshot. Normal evaluation metadata registrations are uncounted;
current availability is unknown, with no GC/corruption cause inferred.

The complete residual script diff after the original narrow inverse is exactly
two plain uses of already-known target paths: blockedSystem in the expected
pre-switch argument and nextSystem in the service-run file lookup. The guard
only handled paths followed by /bin/switch-to-configuration. Mapping all exact
whole-path occurrences of the same seven targets (ten occurrences total) makes
the script byte-identical to retained H. All ten names/order/assertion bodies
are unchanged. Normal independent targets render26.11pre-git; boot retains its
normal clean22f tuple. No old tuple/adapter or semantic normalization is needed.
All nine actual final-vs-normal text/context/fixture/runner producer/output gates
are true. The remaining saved parser/shape/Ruby/Bundler/native/wrapper/entry/
resource/text-hash guards were checked together:18 checks pass.

Crucially, actual final stage1 hhfj->rgmz and initrd0ax0->p3nm exactly match the
accepted corrected H outputs. Their packed-byte proof8525c439 remains reusable;
no assembly/decoder/root-proof repetition is due. Kernel/QEMU/virtiofsd and
launch/resources also match. Final seven targets, boot system iwwz/squashfs x5vg,
source-runner527r, Ruby rqiiv/bundle7yjv/native-local9pq1 differ from the tested
consumer and still need the ordinary final input/cost/provision/runtime boundary.

`final-switch-binding-1.consumption.json`,19270B/SHA256
`73ebbde80be409be9efe50dcc52870779107bfa7b887b2143bb76ab25e56e62e`,
binds exact frozen source/argv/raw/status channels, complete finite delta,
normal guards, component reuse and29 needed emitted declarations. Regex-extracted
target substrings have empty contexts; the full actual scriptContext retains
exactly seven out-producing declarations. No singleton context is inferred.

Fresh `final-switch-retention-1.source.json`,11782B/SHA256
`08540f6a0ac721a202d0d61aab6b83d11df104b2d6c968cb376c31c21a1bce84`,
invocation25899589-6dbf-48be-a1b2-f03a13e2ce9b, is UNLAUNCHED. It reuses saved
evaluation: named29 metadata freshness/type preflight; two producer declarations
plus one seven-context-producer output-set query; two fresh direct roots ending
fixture-2/runner-2; normal recognition and two reference-coverage queries. First
missing/nonregular/mismatched record stops, with no evaluation/repair or extra
roots. Regeneration is not established as necessary and is not included; an
actual missing producer would require a separately admitted same-normal-expression
metadata recreation with full saved semantic equality. Old failed files remain.

Python/Bash syntax and focused saved-contract/query-only/no-clobber/input checks
pass;35 operation channels are absent. Quick receipt1859B/SHA256
`335bf32ce277a6524a5452da1b5c8f9e33ee8e3de5669c7fade3b6e1754745b5`.
Expected seconds–1min, unmeasured reference traversal; existing4GiB memory/free
distinct-filesystem launch floors remain conservative guards. Lead admission is
next. No target evaluation/store/cache query/roots/acquisition/build/decoder/
guest/G observation or product/index/history change occurred during consumption.

## Final switch binding PREP ready; not launched

Under accepted assessment3388d9db, `final-switch-binding-1.source.json` in the
existing ignored `vpsadminos/.gems/h-runtime-evidence/ssh-diagnostic-prep/`
is frozen for invocation3f29668c-487c-499d-9cd9-aaf6a5eedaef. Source10872B/SHA256
`cfc29fd0abcfc8360065c723339b679d3ce843cb660be70841e5bd18851b0a74`.
It uses immutable final22f normal switch/CI/nullconfig/testArgs{} factories and
the actual flake source-wrapper runner from test-runner/nix/package.nix, distinct
from G's packaged-gem runner scalar. Observed helpers return their same results;
the lazy kernelParams observer returns params unchanged. Complete fixture
text/context and outer fixture JSON/runner producer/output equality against the
normal final counterparts are required. No old83ig adapter/tuple is imported.
All seven target texts/contexts, ten unchanged assertion bodies, five boot leaves,
stage1/initrd/system/squashfs, launch/resources and actual wrapper/Ruby/Bundler/
native bindings are emitted. No candidate identity is predicted.

The future sequence is one offline no-build/no-repair evaluation, exact two
declarations, then fresh direct metadata roots named
`2026-12-01-vpsadminos-nixpkgs-2611-h-final-switch-fixture-1` and
`2026-12-01-vpsadminos-nixpkgs-2611-h-final-switch-runner-1` in the established
public per-user tree. Exact links and normal per-path recognition are followed
by actual two-root reference-chain coverage of every needed emitted declaration;
an uncovered/missing declaration stops rather than adding roots or rebuilding.
Existing FILE phase/capacity/root helpers and complete raw channels are reused.
Partial metadata/roots stay on failure; no retry/repoint/delete. Root creation,
recognition and current capacity remain unperformed until admission.

Nix parse/format, Python/Bash syntax and focused static input/return/no-clobber/
assertion/argv checks pass. Quick receipt3529B/SHA256
`5e8e6299f82da676fc6c40c939ac28a760d77ed7dd93b3ee53d65e2fe9366636`;
47 operation channels are absent. Provisional1–6min, with same-handle observation
at5min; launch floors4GiB MemAvailable and4GiB free per distinct store/tmp/evidence
filesystem, grouped once. These are conservative allowances, not measured peaks
or current capacity. Lead serial monitor/resource admission is next. No target
evaluation/query/acquisition/build/root/guest, G observation or product/index/
history mutation occurred. Owner retains sole result consumption and dependent
assessment/preparation; this PREP supplies no final runtime acceptance.

## Final 22f consumer assessment: fixture and runner binding pending

Final source `22f0369acc3113abc8a10091c5d45422746763f2`, tree
`c7ca05d4aeceefaf599fbe99408b7897076b9e21`, retains the reviewed H correction
byte-exact. The accepted ef876dd4 packed-byte and all10 result below remains
proof for its actual original83ig fixture, p3nm initrd, original c7 image/raw
alias, seven targets and bound runner. Source replay alone does not bind final
runtime inputs.

The saved final-composition `legacy-pid-entry/verification-prep-2.9c262711.consumption.json`
has SHA256 `2f8dba4ef58a6951da788e1be2bf2f9f30f51a1498da3515ca9355b975ab200a`;
its raw stderr SHA256 is
`1e13403086103e5e31051785a3bb856ca647277c8b2fd518e98d31ca5ed21295`.
Its two inner, one configured and one original-mount traces bind final immutable
source `/nix/store/m1gqrrr6kqzvdjr39gbgkzlf9ypq0pvv-source` and the
`osctl-exportfs-mount` metadata. They do not bind the switch-to-configuration
fixture or realized/packed final initrd. Its configured runner/Ruby scalars do
not establish an H executable/interpreter/bundle/native execution binding.
Shared primary inputs, kernel/QEMU/virtiofsd and resource scalars can be reused
within those exact scopes. The three G cost roots add no H consumer proof.

No held record supplies the normal final switch fixture's seven rendered target
paths/contexts and stage1/initrd/system/squashfs identities, or its complete H
runner binding. Implementer2 independently confirmed neither binding is held.
Historical H-host tables and the successful original-fixture capture do not
fill this gap; final H runtime equivalence is therefore unproved.

The smallest later admitted path is one normal final-source switch fixture and
execution-runner binding batch, using the final CI/null-configuration/testArgs
and normal providers/version semantics. Bind all seven target paths/contexts,
unchanged ten assertions, boot media and launch/resource inputs, plus the actual
runner executable/Ruby/bundle/native inputs. Do not transplant the old83ig
disable/order adapter, original version tuple or diagnostic body. Compare this
batch with the accepted H ledger: exact matching components reuse their proof;
changed required inputs need only the ordinary combined cost/provision/packed-byte
checks and, where execution inputs differ, one unchanged all10 capture with
normal teardown. No full-host/ISO campaign or repeated old test is implied.

This package assessed retained evidence and bounded source/metadata only. No
evaluation, store/cache query, acquisition/build, guest, root/source/index/history
mutation or G b92b3842 observation occurred. All earlier failures/results remain
intact. Assessment returned to lead for acceptance; the next dependency is the
missing final H fixture/runner binding, under a later explicit execution admission.

## Current H: unchanged all10 runtime PASS; owned guest effects reconciled

Sole4a6827a1 PASSED0, source session11732 completed/finalchunke1760c. Reported
and aggregate capture302890ms retain separate labels; wrapper3569704 exited0/
joined after302881ms, no captureException, allSpawnedChildrenJoined true.
Native01a23851-ec46/turnf286 terminated2026-12-02T19:59:18.029626005Z.
Actual runtime directory is /tmp/hsshfix-d3ead9/os-test-system__switch-to-configuration-396ada14.
All ten exact original example names/indexes [1/10]..[10/10] succeeded,
including startup-before-postMount/port2222-absent-before-stage2. Result is
expected_success; actual shell commands contain all seven exact original target
paths. Actual config equals frozen JSON byte-for-byte, SHA
375065473f3d0de29c448975576cdeb37f9034a21034a51128b6f264c0f87903:
unchanged scripts/resources/image alias/0yxb guest init/k66/cfnh/virtiofsd, with
only the accepted p3nm initrd substitution. Actual reservation is8GiB RAM/8GiB
shm/4CPU; launch records8192MiB,4-1-1 topology and the expected p3nm/k66/cfnh/0yxb.

Normal teardown is recorded: QEMU3569936 exit0, kill SIGNAL:NONE, destroy
completed at20:58:54+0100; virtiofsd reports client disconnected/shutting down at
19:58:51Z. Together with the accepted original Executor-worker/QEMU-reaper/
virtiofs wait contract and terminal wrapper/native result, this accounts for
owned guest effects. No independent worker/virtiofs per-PID exit receipt is
invented, and no process probe was run. Nonfatal virtiofs fd-limit/root uid-gid/
file-handle warnings remain in the ordinary log. Launch header SQUASHFS remains
unavailable and OTHER_ARGUMENTS omitted; exact config/normal consumer/raw-alias
identity establish that binding, without a new full raw-argv proof.

Final status5767B/SHA358e2374126566920f39fc4e0f898181d1bd0a7efe58fb905c3b8e3c94092f80;
stdout2754B/SHAec34306f0ef740776eb9d87c119f8e3af093b1ead075525137f441e1ee6c2896;
runner log2833B/SHAfb4efa6c2da6bc64b387c2c345df8c83f1711508044447e0ed344525c61fb4cf;
machine log1119B/SHA82a0a9fcff734489b19148ce8a44078807e44b78ba43abd579aa997943ffdd2b;
virtiofs log834B/SHAbe128c32e3f36ec860899ed7912c828a60f65b64e87b74b2d2a9f776794162e1.

The reviewed ef876dd4 cleanup correction now has actual fixed-byte and original
ten-example runtime acceptance in this bounded fixture. No new keep-marker
guest case, matcher internals, fleet deployment or whole-port acceptance is
claimed. Product/index/history remain unchanged; all old failures/roots/reports
are preserved. H serial priority is released to G; no further preparation is
retained. Package returned to lead for acceptance, capacity available.

### Preserved fixed-byte/runtime preparation (subsequently PASSED once)

Sole47b96793 actual assembly/root/byte result is accepted: source session11161
completed0, reported/capture8138ms separately labeled, native2f82/turn352b
terminated2026-12-02T19:42:41.368771383Z. All five Nix phases and both selective
pipeline pairs exited0; activeChildren[], no exception/snapshot error. Four
assessed build starts, no copies/unexpected work. Both metadata/output roots
remain exact. Byte-checks1968B/SHA8525c4392a2113a84b01f79de935d4827d3daee9446c0f1629a707d1adf21cd2
prove the sole command transform/inverse, actual packed/realized equality,
init/pkill links and unchanged SSH config. Actual stage1 is8031B/SHA
f8402b1d3d07da04a3350f955a100fb751afecfa25a38e917344dc9e3c8304a7;
initrd13776961B/SHA8e299659f8a0c30f2b05262b74cff5af72654459d030fb442a5c30a18b9cfce8.
The immutable watcher's incomplete report remains preserved; lead resolution
cb04450e accepted2026-12-02T19:43:46.981906365Z reconciles actual completed effects.
No assembly/root/decode was repeated and no runtime proof is inferred.

`fixed-capture-1.source.json`,903B/SHA256
`f84c1a3e4eda5f791210e45d662659df2c2ac7d5e3e29e38891cb022818f4737`,
invocation4a6827a1-c93d-42bf-a294-4720f534d75e, is frozen **UNLAUNCHED**.
The original JSON changes only initrd cvq0 -> actual byte-accepted p3nm; scripts,
all10/one attempt/900s timeout, original c7 raw alias/0yxb init/kernel/runner/Ruby/
bundle/virtiofsd/resources/seven targets and passive collector remain identical.
Fresh short state is /tmp/hsshfix-d3ead9. Existing host-root proofs are reused,
with literal-link launch guards only; no root registration/query or Nix action.
The real accepted assembly status/byte proof is hash-bound and required before
guest work. Raw-image stat guard reuses prior hash proof without image rehash.
Original wait/capacity functions and normal worker/QEMU/virtiofs teardown contract
are unchanged. Actual logs/results/teardown still require owner consumption.

Capture10594B/SHA551128b1f2bb927fa0041291aae1ab691f744fb1f45b732d5ead8b819a8ff28d;
inputs16997B/SHAfbfa96a9719ae8e9669ecc84712c1a68c5c7da9d1da2363757484124a917bf32;
JSON12195B/SHA375065473f3d0de29c448975576cdeb37f9034a21034a51128b6f264c0f87903;
Bash1164B/SHAffc2a1e7e5de258c393f0249581c51f00168470ab9d97f14d3645e1373b28c55.
Static input/JSON-only-delta/all10/argv/wait/Bash/Python checks pass; nine fresh
channels/state absent. No guest/resource/root/build/decoder operation ran in
PREP, and no schema/framework/dossier was added. Fresh lead serial VM resource/
monitor admission remains required. Product/index/history unchanged.

### Preserved assembly preparation (subsequently PASSED once)

Solec540ce5e PASSED all five phases and complete original/five-leaf/stage guards.
Reported and aggregate capture156153ms remain separately labeled; eval153169ms.
Source session26248 completed/chunk0e2b66; native01a23837-f13b/turnf7c4 terminated
2026-12-02T19:28:28.051670492Z, active child and captureException null.
Actual producers are hhfjdv212pxrbw5bf48j8hwvm4b7hx4m-stage-1-init.sh.drv ->
rgmzn0gsaw2yxqjihy88ini8fs5y9862-stage-1-init.sh and
0ax06l03bdbg0asa041im9ry3gcilgdz-initrd.drv -> p3nmmn80hp33nw50hwpsx3r7r2cvby02-initrd
(all /nix/store/). Both fresh direct metadata roots have exact links and normal
per-path recognition; no output build/guest acceptance follows. Normal root
queries reported invalid-root skips and three stale auto-link removals; raw
warnings remain retained, without H-directed cleanup or historical-cause claims.

Needed local producer reads match the accepted ordinary recipes: stage1 has
the same builder/template/all inputs with exactly diagnostic postMount text
replaced by the actual fixed merged text; initrd changes only stage1/closure
bindings, retaining objects/links/compressor; new yazq1c7mxfmd8iqhba8pm797zmnb624f
closure-info has the same jq closure command/inputs with the stage1 binding
changed. No unassessed/cold/compiler/native/kernel/fetch discrepancy was found.
Eight other accepted builder hashes and sole xkaf fetch are reused unchanged.

The **UNLAUNCHED** combined handoff is `fixed-assembly-1.source.json`,922B/SHA256
`cf2e1a61ce4d81f82f49121cd150af10f41c133b940871d55af5e1d18ea3177c`,
invocation47b96793-ce0e-43bb-bfff-c313ca58b112. One exact two-output realization
(job1/core1), fresh output roots ending h0e6-ssh-fixed-stage1-4/initrd-4, individual
root-path stdout/link/normal arrow proofs, then actual generated/packed script,
init link/pkill/config and exact original-miww command transform/inverse checks.
Existing phase/archive/byte mechanism is reused; both member keys are explicit,
and only diagnostic-era report wording changes. Python/Bash/input/interface/
43-channel/no-clobber checks pass. No target, decoder, root or resource probe ran
during PREP. Inputs11373B/SHA25ac8912a58c281a4ec09da4fc03b868df852d21f8b240e5d4f20d873520c580;
capture11278B/SHAfb382e04c3b0e1043943717d6ba15233cfc3d0292ade1223d496a365e985a692;
Bash938B/SHAc7d19b8250d694e5e41b7f1d4efb8ba7c37903f0b97dade73ccbec312819ef7e.
Same16GiB shared-filesystem/4GiB memory floors and provisional1–5min assembly;
first missing/changed/unassessed work/error stops with partial effects, no replay.
Fixed bytes/runtime remain unproved. Original unchanged all10 and normal teardown
are the following acceptance; no VM is bundled into this assembly source.

### Preserved handoff4 preparation (subsequently PASSED once)

Solece209cab recursion is retained in `fixed-initrd-3.consumption.json`,9800B/
SHA1099bf0c72666ed3e8c2719649ac7aff85b4059a08f47b11caa3687cfddcb676.
Reported702ms/capture682ms/child3135716 exit1/680ms remain separate labels;
native01a23826-71c3/turn789c terminated2026-12-02T19:06:48.116546052Z.
Only eval ran; no gate, pairs/proofs/new roots/build/VM. Old files remain intact.

The authorized minimal pinned evalModules batch reproduced frozen adapter2:
child3227264 exit1/joined148ms, raw module-repro stderr18456B/
SHA82b0e97f8c21ab9e7c1e2f384d0ab06276e55446945b5781c3654efc7a8af064.
Its pure trace shows eager isString extraUtilsCommands forcing
config.programs.ssh.package during collection. This establishes that bounded
dependency path; the truncated target trace's exact first predicate is unclaimed.
Corrected adapter3 passes enabled/disabled real module fixed points: child3227318
exit0/joined131ms, module-check stdout1516B/SHA21e1a495c190533cafe9c3d2491cfd550afe037e8dcd37af6b04a6a4cfba938f.
Both five-leaf ordered text/context gates pass with normal definitions and pkgs
through _module.args; disabled poison package/pkgs remain unforced. No host,
baseline, derivation, target or output projection, repair/root/build/VM occurred.

`fixed-order-3.nix` retains every old envelope/content/property predicate inside
the two checked order1001 payloads, with no leading module/adjust assertion.
The actual reviewed import, mkIf/mkBefore/other three and early full-five gate
remain unchanged. Handoff `fixed-initrd-4.source.json`,1094B/SHA256
`78b2fbfb21767dbae8a6f3bdcf4682dcb1f40d66d693e951e9718ff94ff1a5d5`,
invocationc540ce5e-e19c-4499-9f0d-d83dbc6c2deb, is **UNLAUNCHED**.
Only adapter identity and fresh4 bindings change in the existing operation;
capture functions are byte-identical and103-reader evidence is reused.
Parse/format/Python/Bash, exact predicate-preservation and binding checks pass.
All28 new channels are absent; new roots were not probed. Existing resource,
phase, no-clobber, first-error and same-handle monitor contracts remain unchanged.
No additional dossier or schema/capture expansion was added. Next is lead
serial admission, then actual generation/byte/all10 acceptance under its scope.

### Preserved handoff3 preparation (subsequently FAILED once on recursion)

Sole68e3222f failed on the adapter's library lookup, not a product/runtime
assertion. `fixed-initrd-2.consumption.json`,10129B/SHA256
`0f80ac56cc0fb44e216e80dfab756b144b1bc212d35d2798788f8cba7bafcacf`
retains the original source/argv/raw/status/capacity/effects. Supplied command
tool3ad0b8 completed; native01a23817-d072/turnd78f terminated completed at
2026-12-02T18:50:53.80721607Z. Reported704ms, aggregate capture702ms and child
2996854 exit1/699ms remain separate labels, without summing. No active child,
gate/stage envelope, pairs or root proofs remained; only eval was attempted,
and both fresh metadata roots were absent in the final retained snapshot.
stdout0 and stderr1641B/SHA256
`3f36a047f08b718db049a07bb473c1c5387c3a5a9eb4e55495d5ee8f3d77602e`
report missing `lib.mapDefinitionValue` at fixed-order-1.nix:48. Forced metadata
effects are not inventoried or deleted. No build/VM occurred; old failed files
and reviewed product/index/history remain unchanged.

The exact pinned library exposes the helper as
`lib.modules.mapDefinitionValue`; its flat export list omits the name. The
earlier static check confirmed a definition/call but missed this actual export
boundary. Architect corrected the saved brief. `fixed-order-2.nix` changes
exactly that namespace, preserving the actual module once, mkIf, both1001
wrappers, existing500/other three, source attribution and every early guard.
No custom walker, copied body, guard relaxation or baseline repeat is used.

One authorized focused pure read-only interface check PASSED: child3056819
exited0/joined127ms. `fixed-order-2.interface.nix`,6339B/SHA256
`5216d06ff2c4292ec76c4a6b2052fc3450330fad6f98e0e2586abf5aac2d102f`,
uses the actual pinned library and actual reviewed module/new adapter with
complete sentinel config/pkgs. It verifies all20 named helpers, adapter argument
declarations, normal pkgs fallback, enabled/disabled mkIf and discharge, both1001
contents, other three/context equality and existing500. Independent direct
function controls are part of those two pure fixtures; the production adapter
still imports once per application. No evalModules machine, package/derivation,
provider/output/target projection, repair/root/acquisition/build/guest or script
execution occurred. This is interface evidence, not actual candidate acceptance.

Pure stdout2251B/SHA256
`892c4c4c9802811b98714cdc2a35b26066f130c6f0d04a688c5dea34acfcf7f3`
contains every check true. stderr696B/SHA256
`f26229c34344d76608b9e2246131cb4435db5d7d195a6522f7509abfa2ea7298`
retains two deprecation warnings for check-only applyModuleArgsIfFunction and
dischargeProperties, without suppression or production change. Status1990B/SHA
`6dafd153fbdb326b95c99803eea129ede10b873ff88d5c1f2e3e0fd9b26817b6`
binds its exact read-only argv/cwd, child, join, measured127ms and channels.
No native utility clock is claimed for this inline quick check.

The corrected target handoff is **UNLAUNCHED**:
`fixed-initrd-3.source.json`,1043B/SHA256
`d81889c9605b92ee80b13135e3e77412d0caa230ef5a6b7a3f925296610cd9b3`,
invocationce209cab-6d8c-4604-91cb-e7162059ef19. Exact four argv are existing9g53
Bash, --noprofile, --norc and absolute evidence-directory
`fixed-initrd-3.capture.sh`, in the unchanged canonical original worktree cwd.
New input identities are:

- adapter1557B/SHA `b464a3434624c175c7d0db3862c0a7169dc285ede354cab96f43aac59a73fed0`;
- Nix14612B/SHA `fd95b3a3405e208c0a9a4ecec1f9999dfdf4f1e77749eaa5b15e2ec1bf03d354`;
- capture16046B/SHA `15e63d5fb9f9670e78fd0a35b6858f394b96fa73aeb4b6cb0a4b9d1b1638df90`;
- Bash924B/SHA `2bb0b2381da81d0382babe819d879c4f9245f74ddb7d5eb81e4f4a7681129990`.

Only adapter file/hash binding changes in Nix3. Capture3 changes only fresh
prefix/adapter identity/root/channel globals; every capture function body is
byte-identical. The strict full-five gate and complete original semantic guards,
then exact-pair declarations and normal metadata-root flow described below
remain unchanged. Fresh metadata roots end in h-fixed-stage1-3/h-fixed-initrd-3;
future output roots end in h0e6-ssh-fixed-stage1-3/h0e6-ssh-fixed-initrd-3.
All28 new channels were absent; no root/resource probe ran during PREP. Launch
refuses any existing new root/channel. Original old roots/evidence remain intact.

`fixed-initrd-3.quick-checks.json`,25086B/SHA256
`a02c553e9bff90cc565029f859322f5f35d69d4a2e0ad77d0ecbbf98030aba08`
binds source/argv/cwd/absolute hash/root/channel maps, pure check and actual
warnings, and terminal parse/format/Python/Bash/source-diff/binding checks. It
reuses the103-case reader evidence only for the byte-identical functions; one
in-memory complete fixture and two rejected old adapter bindings cover new
globals. No broad reader/evidence campaign or actual candidate-pair claim.
Accepted capacity floors, provisional metadata cost, five-minute same-handle
continuation and first-error/no-retry/partial-effect contract remain unchanged.
Fresh lead serial admission is required for target eval/repair/metadata roots;
no target metadata retry, realization or VM has launched. H retains same-package
capacity and subsequent emitted-pair/assembly/fixed-byte/all10 ownership.

### Preserved handoff2 preparation (subsequently FAILED once on helper export)

The sole c5f37ca3 diagnostic PASSED and is consumed in
`fixed-composition-1.consumption.json`,15149B/SHA256
`e1c3ce1f504787980a60d0be816835085bd9c89dc7c81fa39646318d8c192337`.
Projection child2810516 exited0 after2490ms. Reported2497ms and aggregate
capture2497ms retain separate labels, without summing. Source tool6825 completed;
the supplied native01a23805-f2a4/turnf921 authority terminated completed at
2026-12-02T18:31:18.815409117Z. CaptureException and activeChildPid are null.
Raw stdout2007B/SHA11445a9d220e4b9d8363a7fba958c5262f870cae3c95c7d476ac0f807aee95e4
and stderr21481B/SHAf895089835790023b1c56019b905ff9e0f59b8fb69e88c09aa1996f15dff80f6
bind the two complete readouts. This proves diagnostic availability/composition
facts, without candidate output, generated-byte or runtime acceptance.

The actual readout establishes two reorderings. extraUtilsCommands changes from
network-ipconfig/SSH to SSH/network-ipconfig. postMountCommands changes from
PID assertion at500/network flush/SSH to PID500/SSH/network flush, plus the unique
reviewed cleanup command replacement. All five contexts match. The other three
merged values match completely; each owning contribution occurs once.
Corresponding definitions match in text/context/supplied order metadata, apart
from that command. Exact candidate permutations [1,0] and [0,2,1] reproduce the
original merged values with only the permitted command delta. The existing SSH
extraConfig priority500 remains followed by the case PidFile. Other original
definition priorities were not supplied in the data. The pinned library's normal
default1000 is a source fact, not fabricated readout metadata.

Architect's settled two-leaf adapter/early acceptance brief and lead's current
acceptance now select `fixed-order-1.nix`,1549B/SHA256
`6bbfb8ab55671e2a9a83f9e68818a4a868a57df534e277acbdccf3289c6204db`.
It imports/applies the actual reviewed tracked module once through an explicit
config/lib/pkgs signature. Public lib.mapDefinitionValue preserves its mkIf;
shallow boot/initrd updates wrap only the actual extraUtilsCommands and
postMountCommands strings with mkOrder1001. The other three contributions and
existing mkBefore500 object remain untouched. Unexpected module shape stops.
Normal setDefaultModuleLocation attributes the contributions to the reviewed
file; this is not same-slot/key replacement proof. The adapter identity is
separate from unchanged reviewed module0b4457fe/ef876dd4. No copied body,
merged-string transformation, guessed blanket priority or product/index change
is used.

The corrected **UNLAUNCHED** handoff is `fixed-initrd-2.source.json`,1053B/SHA256
`665973caabda76ea30fd9626bd4c05051d0ac2d9ebd5191b05083b8e14b2233f`,
invocation68e3222f-fc2d-409a-b34e-bbdcf86eec9b. Exact four argv remain existing9g53
Bash, --noprofile, --norc and the absolute evidence-directory
`fixed-initrd-2.capture.sh`, in the unchanged canonical original worktree cwd.
`fixed-initrd-2.nix`,14612B/SHA256
`b0b0582ed07bc96939c41e7e94c4b82d00f7b570fc0412d17ce1bce81b0e1630`,
keeps the original factory/tuple/nullconfig/CI and absolute original-module
disable, importing the actual reviewed module only through this adapter. No
baseline or diagnostic readout is re-evaluated. Original launch, scripts and
contexts, resources, seven targets and ten examples retain their exact guards.
Original0yxb/c7 media remain; no candidate system/squashfs is projected.

The observer emits the complete five-leaf data before its assertion. Four merged
texts must equal the retained original; postMount must equal only the unique
command replacement. All contexts, once-only contributions and exact observed
definition ordering are checked. Only the two adapter-owned definitions may
gain priority1001; existing500 and all other supplied metadata remain equal.
`builtins.seq completedGate` strictly precedes stage1/initrd identity reads;
the outer machine.kernelParams deepSeq completes this observation before outer
initrdChanged or pair forcing. The apply returns params unchanged. A passing
gate permits the existing stage1/initrd envelope and complete original-identity
checks. A failure retains diagnosable leaf data rather than another hash-only
assertion result.

`fixed-initrd-2.capture.py`,16046B/SHA256
`e8e87306b166678c7403cdc86e29d2d83ab23c820d540eb114fba636b9516c26`,
and Bash file924B/SHA256
`438c16cfd2747db058350a7be2e5d88dfa2c47189bde53fae0ee24137bc922ab`
reuse the existing FILE phase/capacity/public-root/link mechanism. Sole modern
eval --repair retains offline/nonIFD/nosub/jobs0/emptybuilders/nofallback/signatures/
no-lock-write controls. It may register forced derivation/input metadata,
including transitive records; it does not realize outputs or permanently root
metadata. Whole success, gate-before-stage-envelope order and complete schemas
then permit exactly two local declarations, fresh direct metadata links and
per-producer normal root-row recognition, followed by disappearance guard.

Fresh metadata roots are the public per-user tree's
`2026-12-01-vpsadminos-nixpkgs-2611-h-fixed-stage1-2` and `h-fixed-initrd-2`
siblings; future output roots remain separate as
`h0e6-ssh-fixed-stage1-2` and `h0e6-ssh-fixed-initrd-2`. No root was created or
probed during this PREP; the source refuses any existing new root/channel and
never overwrites/repoints old effects. Five phases/28 channels and all statuses,
partial metadata/roots and unknown effects remain explicit. First mismatch or
phase/IFD/fetch/build error stops, without replay/delete/retry.

`fixed-initrd-2.quick-checks.json`,21696B/SHA256
`2d117769ec68d59300fc3f5a9b13eb886a9add75764ef88bcbfffa6195c85240`
contains the exact source/argv/cwd/new and retained absolute hash maps, root/
channel/phase maps and capacity policy. Parse/format/Python/Bash checks and
focused adapter/strict-gate/source-hash checks pass. One complete in-memory
reader fixture with explicitly synthetic pair paths passes;103 missing/mismatch
cases reject, including wrong order/priority/context/attribution, existing500
change, duplicate/missing gate, lost marker and malformed pair. No actual new
candidate identity or target action is claimed. All quick handles are terminal.
The accepted conservative capacity floor remains store4GiB/temp8GiB/evidence1GiB
plus3GiB reserve per distinct filesystem (16GiB if shared), MemAvailable4GiB.
No new resource measurement ran. Metadata cost remains provisionally seconds to
a few minutes; earlier335s and142332ms results are distinct observations, without
a cause or duration guarantee. At5min continue the original handle, without
premature terminal-incomplete or silence kill.

Fresh lead serial resource/monitor admission is the next dependency. After that
sole result, H owns actual emitted-pair/needed local recipe consumption, then
the bounded ordinary two-output assembly/fixed-byte and original ten-example
acceptance sequence. No build/VM/adoption/publication follows automatically.
The reviewed product/history and all old packets/roots remain unchanged. Lead's
later supplement supplies previous33b805ed native termination at
2026-12-02T18:05:05.557322145Z; the accepted8cace3f1 receipt remains immutable and
its earlier missing-timestamp scope is preserved separately.

### Preserved data-only diagnostic preparation (subsequently PASSED once)

The next diagnostic is frozen **UNLAUNCHED** as
`fixed-composition-1.source.json`,915B/SHA256
`798444fc6fd4ac70fd1024e085ad02681adee5b776f7ef681a3af86f16ff05a6`,
invocationc5f37ca3-5341-409c-b9f7-5b6e0ad57f05. Architect's saved “H fixed
candidate composition: preserve ordering before provisioning” and lead's
current-package acceptance select one finite original/candidate readout, keeping
the failed candidate disable/import wrapper unchanged. Exact four source argv
are the existing9g53 Bash, --noprofile, --norc and the absolute
`fixed-composition-1.capture.sh`, in the unchanged canonical original worktree.

`fixed-composition-1.nix`,6540B/SHA256
`b25b9cd5cd830b6adf313b6f79205df2ab19e9714c05d780fa5fad8f82ac8ebb`,
uses only normal lazy kernelParams projections to trigger two identity applies.
They return params unchanged, reading no final kernelParams or build outputs.
Exactly one original then one candidate envelope contains the five affected
leaves' merged text/context and normal ordered definitionsWithLocations,
including file/text/context and priority only when supplied by the library.
Each owning module contribution is counted. The original postMount merged
record is reused; only its missing definition metadata and the other original
leaves are obtained from lazy original composition. No original full stdout,
launch, stage1/initrd drv/out, system/squashfs or seven-target projection occurs.
All data are emitted before owner text/order comparisons; a cross-role mismatch
remains diagnostic data rather than another assertion-only failure.

The sole evaluator argv uses modern `eval --read-only --offline --impure --json`
with nonIFD/jobs0/emptybuilders/nosub/nofallback/signatures/no-lock-write controls.
There is no repair/root/acquisition/build/decoder/guest phase. The existing FILE
phase/capacity functions are reused, with one projection child and eight fresh
channels. All were absent during PREP; the launch rechecks no-overwrite and frozen
inputs. The accepted conservative capacity floors remain16GiB on one shared
filesystem and4GiB MemAvailable; these are neither new measurements nor quotas.
Cost is provisionally seconds to a few minutes; the smaller projection is
untimed, and the prior142332ms eval is not its guarantee. At5min continue the
original handle, without terminal-incomplete or silence kill. First input,
identity/context/schema/once-only/phase/IFD/fetch/build error stops, preserving
raw channels and unknown effects without retry/variant.

`fixed-composition-1.capture.py`,9719B/SHA256
`2e6b00cae07caaebe99d880186271f11911202b015231e5183b927bb8a1f8716`,
and Bash file939B/SHA256
`470f50166931a0b78919be39da77cdb377ad5141bd5613bd5e10f3aef53ee2fc`
bind the exact readout and existing helper. The complete absolute input-hash,
argv/cwd/channel/capacity map and terminal quick results are retained in
`fixed-composition-1.quick-checks.json`,12243B/SHA256
`5879e65fd254a0c6ef96aaaf8d470a7358233250b22d88a93be422b74958ea57`.
Parse/format/Python/Bash/schema checks pass. One in-memory parser batch accepts
complete synthetic records, rejects52 missing/mismatch cases and preserves an
intentional cross-role text difference. Two preliminary inert source assertions
were too broad/indentation-sensitive and were corrected; no target action or
candidate source change resulted. No passing product/root/byte/image check was
repeated. Actual ordering and adapter priorities remain unobserved, awaiting
lead's serial monitor admission of this source. H retains same-package ownership.

Sole operation33b805ed-fea1-4731-aec3-8ec8e4e88bac failed before emitting
candidate pairs or creating metadata roots. The original source tool99962
completed; lead's exact native94fd/turn9bfd monitor status confirms termination.
Reported elapsed142334ms and capture elapsed142334ms remain separately labeled;
eval child2535292 exited1 after142332ms. No precise native termination timestamp
was supplied. Capture activeChildPid is null. Both intended metadata-root paths
were absent in the final retained snapshot; later declaration/root phases were
unattempted. Forced derivation/input metadata may remain, without an inventory,
deletion or historical-cause claim. No build, guest or product runtime failed.

Eval stdout is empty; stderr2971B/SHA256
`d4ad97c5e1d0046ae942af9cec6e14e13322047afb7c86310fddea724aeee248`
reports `exactMergedDelta=false`. The other eight printed inner checks are true:
one original/fixed command, merged context, tuple, no instrumentation,
not-diagnostic, changed stage1 and changed initrd. The observer asserts before
emitting merged text, so this result does **not** contain the actual differing
commands or complete outer invariant acceptance. The reviewed product and exact
byte/order guard remain unchanged. The retained failure consumption binds source,
argv, channels, statuses, capacity and partial effects in
`fixed-initrd-1.consumption.json`,13144B/SHA256
`8cace3f10b6918d3ffe09437f590df79c0c733d90b11dfce25591a292dbeceb1`.

Source inspection identifies the composition risk: the original factory appends
extra modules after its base list, while the replacement SSH module is imported
from an appended wrapper. Equal-order definitions can therefore move relative
to the original base-list position. The accepted original merged order is PID
startup assertion, interface flush/down, then keep-marker SSH cleanup. This is
a source-backed explanation, not an observed exact byte delta. Architect0 is
settling the smallest normal composition correction, considering all five SSH
contributions together. No repeated evaluation, guard relaxation, product/index
edit, root/build/VM or unrelated accepted-evidence check has run. The failed
packet/channels remain preserved; another operation requires lead admission.

### Preserved fixed-initrd-1 preparation (subsequently launched and failed)

Lead accepts reviewer0 review21c39084 of exact ef876dd4/treeb67462ef: no Blocking,
Important or Advisory findings in all four lanes and the complete seven-member
history. No source remediation or passing-check repeat is due. Source/index
window stays closed; no publication/adoption/integration is inferred.

The next inert handoff is `fixed-initrd-1.source.json`,905B/SHA256
`8ab847162abc70c542d9456b53f53e4b8978fa081dbe91a08aa4b24fe3703c89`,
invocation33b805ed-fea1-4731-aec3-8ec8e4e88bac. Its exact four argv are the
existing9g53 Bash, --noprofile, --norc, and the absolute evidence-directory
`fixed-initrd-1.capture.sh`, in the unchanged canonical original worktree cwd.
It is **UNLAUNCHED**, awaiting concrete serial lead resource/monitor admission.
No target evaluation, root, realization, byte acquisition, build or guest ran
during this preparation.

`fixed-initrd-1.nix`,7896B/SHA256
`923582140b35e9e62d506dc0f6683a5f7e40934517f7ec7c2cce50dce13b86fc`,
imports the actual reviewed tracked module at the isolated ef876dd4 worktree,
guarded by module SHA0b4457fe. A normal modules wrapper disables exactly
`/nix/store/83ig9l503x5bq6rq8lidnha2figyp55z-source/os/modules/system/boot/initrd-ssh.nix`
and imports that tracked replacement. No441b body or predicted option patch is
used. The comparison's replaceStrings is only an assertion expectation; the
candidate option text comes from the actual product import.

This evaluates only the corrected switch boot host's stage1/initrd metadata,
using the settled lazy kernelParams identity-apply observer. It returns params
unchanged and reads no final kernelParams recursively. Exactly one complete
H_FIXED_STAGE1 envelope must provide both actual producer/output pairs, tuple,
merged cleanup text/context and all guards. Retained original metadata/envelope
is reused rather than re-evaluating the original factory. Script text/contexts,
all seven target strings, ten examples, launch/kernel/resources/metadata and
provider/CI/nullconfig/rootlock/boot-only mkDefault1000 tuple are guarded against
the accepted original records. No candidate toplevel/squashfs is projected;
original0yxb/c7 remain runtime media identities. No new historical sourceInfo or
host/closure equivalence is inferred.

The existing FILE phase mechanism is reused through its frozen retained-assembly
helper's phase/capacity/public-root/link functions; its main/repair selector/
builder/decoder are never called. `fixed-initrd-1.capture.py`,9687B/SHA256
`f0e8bec64829d30cf0015b42bf38100aad8c75a3739fed2bb4b83dd20160b8aa`,
and Bash file924B/SHA256
`f5b68887966e7396b8e45bd11fe91622a4f17c03f2957b5868954de66e0e9091`
guard all new source and retained input bindings before the sole modern eval
--repair. Offline/nonIFD/nosub/jobs0/emptybuilders/nofallback/no-lock-write/normal
signatures remain. This permits forced derivation/input metadata registration
including transitive entries, not output realization or store-wide repair.

Only whole-success/one-envelope/semantic guards permit two normal local
no-substitution output-declaration reads, then fresh direct producer roots and
individual normal root-arrow proofs, followed by a producer-disappearance guard.
The exact new pair paths come from actual output, never guessed basenames.
Fresh public roots are
`/nix/var/nix/gcroots/per-user/aither/2026-12-01-vpsadminos-nixpkgs-2611-h-fixed-stage1-1`
and its `h-fixed-initrd-1` sibling. Fresh later output roots are the existing
output-roots directory's `h0e6-ssh-fixed-stage1-1` and `h0e6-ssh-fixed-initrd-1`.
Only the metadata roots are created by this first operation; no old root is
overwritten/repointed. Partial metadata/root/status effects are retained; first
missing/mismatch/error stops without replay/delete/recovery.

The accepted grouped capacity guard is reused:4GiB store+8GiB temp+1GiB evidence
and3GiB reserve per distinct filesystem,16GiB if shared; MemAvailable4GiB.
These are conservative launch floors, not quotas, measured peaks or reservation.
No fresh resource/root-directory probe ran during PREP. Metadata runtime is
provisionally seconds to a few minutes; the earlier full metadata335s overrun
remains relevant, without an attributed cause. At5min the monitor must escalate
and continue observing the same original handle, never emit a premature terminal
incomplete or silently kill. Each phase's actual child/status/channel and partial
root effects remain explicit. No generated bytes or runtime proof follows from
metadata success.

Inert parse/format/Python/Bash/schema checks pass. The whole reused helper input
contract and five-phase/28-channel/fresh-root map are checked. The metadata reader
was exercised only in memory with explicitly synthetic pair fixtures, successful
schema and16 missing/mismatch cases; no real candidate identities are claimed.
`fixed-initrd-1.quick-checks-final.json`,7224B/SHA256
`76e4f1f2baca481b8b4f710ed95e647715e82c2d69aeef43297efb8fbef70ad7`
retains the checks. The first changed-context fixture mistakenly used the same
empty context as the original; that initial failed check is preserved and only
the distinct negative fixture was corrected. No target command was used for
discovery and no passing source/runtime evidence was repeated. All quick handles
are terminal.

After this result, consume the emitted pair and needed local producer metadata
once, compare changed stage1/initrd/packing closure-info with the already-assessed
ordinary recipes, and freeze one combined two-output assembly/retention/byte
operation with actual names. A mechanically changed closure-info is not guessed
as an unchanged old path. Unassessed/cold/kernel/compiler/native/fetch/trust gaps
stop; no whole fixture/provider/graph campaign or per-leaf release loop. Reuse
the old ordinary assembly resource/cost boundary, then selective generated-script,
init-link/packed-script/SSH config checks. Actual fixed script must equal original
miww except the unique new command, without441b instrumentation. Original c7 raw
alias, runner/kernel/resources/targets/all10/collector/normal teardown remain for
one later admitted serial VM capture. Neither assembly nor VM starts automatically.

## H committed source fix and quick-check review handoff

The focused compatibility correction is committed in the isolated registered
`vpsadminos-h-ssh-cleanup` worktree, branch
`2026-12-01-vpsadminos-nixpkgs-2611-h-ssh-cleanup`:
HEAD `ef876dd47615fcfbae2c8a84057d29283e3c3058`, tree
`b67462ef1b9d0aa1ab27abe075000926bdf2b902`, feature base
`8cab9a6003b2d039d35f37d7bfd17f3433802eda`. The only source delta against
original `0e6e749b07f6541762d82bae1e77d48bc2beb458` is the cleanup command
`pkill -x 'sshd(: .*)?'` and three existing count/order/configuration assertion
needles in `tests/host-nixpkgs-2611-eval.nix`. The `-x`, quote, keep marker,
one invocation/default signal, shell flags, ordering and status/error handling
remain; the original ten switch-case assertions are unchanged.

This corrects the observed selection-compatibility failure: the exact assembled
BusyBox counterpart rejects the captured OpenSSH title under the old whole-name
pattern. It does not claim an argv-only/comm-only implementation or signal
delivery. One extended owned-parent batch passed in1325ms:
`pkill-match-2.json`,19455B/SHA256
`9e52242b95e8f4563340153bddd1f2a624655d39e64b0d67880ea06f33789a10`.
The new pattern selects exactly five required positives, including the full
captured listener title and `sshd: root@pts/0`; all eight specified nonmatching
names/later-argument controls are excluded. The old pattern still rejects the
captured title. All13 benign children pipe-exited0/joined; no pkill, signal,
live SSH scan or guest. Extra Python -c arguments remain an explicit probe limit.

The cause belongs to the host port, so its v3 owner33af2812 is replaced by
v4 owner3a31f228. No repair commit is appended. The final seven-member series is:

| Original | Successor | Disposition |
| --- | --- | --- |
| 33af2812 | 3a31f228 | Host port v4; only two-path correction, rationale/history; original author retained |
| a44635d8 | d8fc85c5 | Guest port; exact patch/message/author |
| 4faf6954 | c7d60e5f | Linux preparation; exact patch/message/author |
| cc28a5ab | 6ae21b93 | Development version; exact patch/message/author |
| 68c5d335 | 959cc5c7 | Generated gem update; exact patch/message/author |
| ceeb8e1b | bf9fa726 | Source-gem documentation; exact patch/message/author |
| 0e6e749b | ef876dd4 | Direct-JSON resources; exact patch/message/author |

Successors use normal new transplant committer dates. The exact old series is
retained at backup
`2026-12-01-vpsadminos-nixpkgs-2611-h-ssh-cleanup-0e6-backup-20261202`.
Initial isolated HEAD/tree equaled old0e6 before intentional edits. Range-diff
shows only the host correction and message; six patches/messages/authors are
byte-equal. There are no migrations, obsolete fixups/repair commits or new
repeated dependency/pin streams. Prior0e6 CI/artifact/runtime identities and refs
remain historical inputs; no default integration or deployment occurred.

Quick checks pass: both Nix parses, actual assembled ash syntax-only check,
exact one-command/three-literal diff, unchanged ten-example source, formatter,
and the existing focused host assertion entry point. The logical-owner context
passed7415ms; after the six source-context transplants the final HEAD passed7938ms
with `includeSmoke=false`, offline/nonIFD/nosub/jobs0/emptybuilders/nofallback.
Only existing stdenv.isLinux deprecation warnings were emitted. No smoke, kernel,
initrd, full fixture or VM build ran. All7 successful commits passed normal
pre-commit and commit-message hooks; consolidation39455ms. A first amendment
was refused on an obsolete-config warning under inherited gem selection;
explicit complete project+Ruby-default GEM_PATH resolved it without a hook,
lint-config or source bypass. Tool-only Ruby3.4.12/Overcommit0.76/RuboCop1.75.8
remain distinct from original guest/runner Ruby3.4.13.

Sole formatter acquisition7cbdf3ad passed0/reported264ms using ordinary signed
https://cache.numtide.com and exact declared1y0g9 output. Its fresh normal
indirect root's literal target matches. Supplied tool identifierd513d0d5 remains
labeled as supplied; no yielded-handle join is invented. Rounded0.0KiBdownload/
3.8MiBunpacked is not measured wire. No copy/query/build was repeated. Existing
tool setup refusals and the local resolved-root readlink EINVAL correction are
retained; neither changed the product or repeated the successful acquisition.

Final source receipt `cleanup-fix-1.final-source.json`,5702B/SHA256
`ff55ed96bb529f2c8ed77810af25350f3a09cb04c245c5b7a3c026420418810b`,
history receipt `cleanup-fix-1.history-result.json`,4602B/SHA256
`20107c39a7870a5c19857391a725b9c1f32406252bdebc70a6e0f126ab958ca7`,
and `cleanup-fix-1.final.diff`, `cleanup-fix-1.range-diff.txt`,
`cleanup-fix-1.final-series.txt`, `cleanup-fix-1.quick-checks.json`, host-eval
channels and normal `cleanup-fix-1.git.log` are in the existing
ignored SSH diagnostic evidence directory. Module SHA256 is
`0b4457fe49a53f78c3ecb712280041c1a31a014846bdea96132609d3675f4de2`;
host-check SHA256 is
`e95174e99325d06369c03e1920f888f1f7f7abdf04531b8ba3425ad4cca8c51b`.
The topic is tracked/index clean, and canonicaldf7 HEAD/tracked/index remain
unchanged and clean. Index/commit window CLOSED in report0b7ad302; all owned
commands are joined. No push or canonical adoption was performed.
The normal portal comparison capture was refused by the busy session-metadata
mutex before mutation; direct final diff/series/range-diff above remain available
for review. It can be captured after the metadata window opens; no private
tracking repair or source mutation is needed.

This is the review handoff, not runtime acceptance. Risk is HIGH because initrd
SSH process cleanup affects host boot/recovery. Lead invokes the retained
independent reviewer with general, architecture/repetition, scope/proportionality
and risk/compatibility lanes, using this two-path delta plus the complete series
and six-successor equivalence. The existing `docs/os/testing.md` remains the
maintainer how-to for focused module checks; public options, recovery procedures
and original ten-example coverage are unchanged, so no additional product prose
or README move is needed. Lasting rationale is in the owning v4 commit; this
individual execution/result/next-step record belongs here.

After review, use the actual reviewed tracked initrd-ssh module through normal
factory modules, disabling only the exact original absolute83ig module path.
Omit441b instrumentation; newly generated stage1 must equal originalmiww except
the unique corrected command. New exact stage1/initrd outputs/roots and selective
generated bytes precede one fresh unchanged all10 capture with original image,
runner/kernel/resources/targets and normal teardown. No H candidate build/VM has
launched and no fixed-runtime pass or new keep-marker guest test is claimed.

## Current H diagnosis: result consumed, compiled name-matching contrast reproduced

Lead accepts same-result `original-capture-1.consumption.json`,52768B/SHA256
`7a83f0dcdc2cf3a3ff7022ca87cd16184bf4f9004c113867464c5e2d8b2776b4`.
It binds exact phase/raw/status/config/launch/result/markers and actual effects.
The original source tool64627 completion is recovered from the original native
durable item_completed row88 at16:46:21.216Z: CommandExecution
exec-2b5f74cb-478f-4915-b546-909d9f2f00cc, failed1,390s259563291ns. This is
not a later write_stdin join. Earlier reported301000ms incomplete, actual
capture390233ms and test378927ms remain distinct. The accepted unchanged
runner/worker/QEMU/virtiofsd wait contract together with actual teardown logs
and returned runner accounts for descendants; no extra per-PID receipt is needed.
Lead resolutionb28f3225 completed at2026-12-02T16:58:55.935307438Z. G owns the
serial VM slot; no H VM/build follows from this diagnosis.

The actual BusyBox binding is a8f79's packed pkill->busybox, built by mp0 from
rjv1 BusyBox1.37.0 / producer8h5. Its declared w0nav source archive is absent at
the single owning local read, so no exact source-branch explanation is claimed.
No source recovery or tool/provider campaign was launched.

Lead admitted a tiny inline read-only check of the actual assembled counterpart.
Literal a8f79/bin/pgrep->busybox and its ordinary -P/-x interface are present.
`pkill-match-1.json`,9424B/SHA256
`538e0f62ea4607b917ec491fd86cf5a61b1be6f1782f576fc7a7900728123f97`
records four independently observed benign owned child processes and four
queries scoped to their exact parent2057652. All children pipe-exited0/joined;
check719ms, no signals/pkill/live SSH selection/guest action. The original
`-x sshd` selects plain commsshd/argvsshd positive control, commhssh-other/argvsshd,
and commsshd/argvhssh-control, but **rejects** commsshd with the exact captured
argv0 `sshd: /bin/sshd -e [listener] 0 of 10-100 startups`.
Exact patternsshd: selects none; hssh-control/hssh-other select corresponding
controls. Extra Python -c arguments are explicit in this finite check.

This reproduces rejection of the captured name/title shape while the plain
control passes. Selection is neither solely argv0 nor solely comm. A
substring-then-exactness-before-fallback implementation explanation is consistent
with the observations but remains inferred, not a recovered source fact.
Architect293115ec is settling the smallest owning cleanup pattern and meaningful
positive/negative controls before product mutation. Preserve original ten
assertions, keep marker, branch/order/error behavior and both original failures;
no speculative pattern or PID correction is applied. Lead has allocated the
scoped source/index/commit sequence once the sufficient saved brief is ready.

## Current H runtime checkpoint: reproduced cleanup failure, inner capture finished

For sole67204d2e, the retained channels read at2026-12-02T16:48:10Z contain
final `original-capture-1.status.json`: operation1/runner1, actual capture390233ms,
test child1879646 exit1/joined=true/378927ms. All eight preceding host-output
root/proof children exited0/joined; all four normal arrow proofs pass. The raw
alias final stat identity is unchanged. These are inner capture facts, not a
receipt joining original source tool64627. Lead owns that still-unreconciled
tool observation. Supplied watcher301000ms TERMINAL incomplete/utility termination
at16:45:53.102672736Z remains a separate observation clock, not the test result
or guest completion evidence.

The named state `test-result.txt` says unexpected_failure. All ten original
examples ran: first SSH-cleanup example failed17:44:30+0100 on the unchanged
port2222 absence assertion, status1; the remaining nine succeeded through
17:46:04+0100. Console instrumentation records absent marker, branch=taken and
**pkill_status=1**. Before and after cleanup the target is PID205,
start_ticks18318, commsshd/PPid1/stateS, with socket518/fd6 and socket519/fd7,
and both port2222 LISTEN rows remain. The successful later passive collector
records the same PID/startticks/socket inodes and stable proc reads, with listener
cmdline `sshd: /bin/sshd -e [listener] 0 of 10-100 startups`. This supplies the
missing branch/status/process linkage. The actual pkill match-selection/syscall
reason remains unproved; no signal-delivery claim follows. The late snapshot
alone still does not identify ownership at the earlier assertion.

Actual normal teardown is recorded: ACTIONstop17:46:13+0100; QEMU exit0 at
17:46:21+0100; ACTIONkill SIGNALNONE; ACTIONdestroy. Virtiofsd's named log says
client disconnected/shutting down16:46:17Z. Original runner returns1 after this
teardown. There is no separate per-worker/virtiofsd PID wait-status receipt in
these logs; their waits remain the owning unchanged runner contract. QEMU launch
records cvq/k66/cfnh/original0yxb and8192MiB/4CPU4-1-1/direct, but its SQUASHFS
field is unavailable and OTHER_ARGUMENTS omitted; retain that launch logging
limit alongside the explicit media-alias JSON rather than inventing raw argv.

Report20bd9480 supplied this checkpoint to lead. Only existing status/phase and
named runtime log/result files were read; no process probe, command replay,
guest command, signal, deadline change, root/source query, new proposal, capture
edit or cleanup. Preserve source64627's unknown outer join for lead recovery;
do not use watcher termination alone as proof. No next operation is launched.

## H image acceptance and frozen PREP handoff before capture

Same sole `12f32d92-8922-4964-879d-4505fb93f6c9` original-image-2 result
passes exact raw-alias acceptance. Receipt
`.gems/h-runtime-evidence/ssh-diagnostic-prep/original-image-2.consumption.json`
is 7284 B, SHA256
`b89d58276d9be6f84d1eb5e9b032a1e7ea5eea60573598eb1cb1593a6c3fc099`.
The original MAIN source resolves the literal c7 image as a regular file;
before/after source stat agrees and COMPLETE=1. Received/written bytes are
420548608, EOF true, overflow false, with source/local SHA256
`a688d2102f7289819126402442d1d8cd524706458e57cc1dba485d6200aa25d0`.
The owned SSH client PID1647313 joined exit0. Keep native reported4010ms,
actual SSH7056ms and capture7498ms separately labeled. Source tool56628 joined0;
supplied utility01a23788-6ede-7b12-81be-1b75c6389ddc /
turn01a23788-7500-70e1-9267-1c1c31dee293 terminated completed
2026-12-02T16:14:16.555402381Z. There was no process probe or repeated SSH,
image hash, source query, root proof or decoder. Collection's free102529007616B
and MemAvailable67278151680B are historical collection capacity, not VM admission.

The actual file is the same ignored directory's
`original-image-2.squashfs.img`, an authenticated/hash-bound outside-store alias
for logical `/nix/store/c7d16apfp6lc7r76rk6d19wvrzy18hqq-squashfs.img`.
It is not a Nix store import, NAR/signature or registered-root proof.

One runtime handoff is frozen as `original-capture-1.proposal.json`, 31534 B,
SHA256 `44d2545e582512ca0424a9dbbbf53390d8b26bc73f744303f8f072c06db0d38f`;
source record `original-capture-1.source.json` SHA256
`aa28c6991b7668e8c0835fcca4da82c507d3b156a00275caf7591042d16e7692`,
invocation67204d2e-27cd-4331-8c2e-582b1b6d586a. Absolute source/input hashes,
argv/cwd, fresh channels, phase boundaries and stop conditions are in that packet.
At that PREP handoff it remained **UNLAUNCHED**, awaiting fresh serial lead
input/resource/monitor admission; the actual capture checkpoint is recorded above.

The direct JSON reconstructs accepted original factory fields/CI and all ten
exact example bytes (script SHA256
`f273803da368c47fa1b8283ccd4f744b68fbc39d21e9a5b5e2933a5093777c31`).
Only logical initrd becomes rooted/byte-proved cvq; the physical squashfs field
explicitly uses the raw alias. Original0yxb guest init, k66 kernel, cfnh QEMU,
2xan virtiofsd, seven target strings, boot-only tuple provenance and normal
target producers remain. No candidate8s0j/r4lh/full-target host realization or G
native dependency is introduced. Original MAIN independently binds z9x runner,
dhh4 Ruby, ihsf bundle, 2wr/8h8/57b libraries and 4h61-to-s5fc native-local,
as accepted in dbd0f9e; matching an older pathname is not the binding argument.

Quick owning-parser/metadata/compile/loader checks pass under that Ruby: no
Machine/Executor or guest was instantiated. Canonical MachineConfig validation
uses allocate_resources:false, all ten examples compile, and original subscriber
and collector each load once. The whole reader/input/phase/channel schema and
Bash/Python syntax/hash checks pass; all quick handles joined. A local static
checker list/map typo was corrected before the final check record; no target
operation ran and passing parser evidence was reused.

The future operation checks exact operands/stat-only alias continuity and fresh
capacity, normally retains only four required host outputs (runner/kernel/QEMU/
virtiofsd) with fresh no-overwrite indirect roots and individual arrow proofs,
then creates fresh short `/tmp/hssh0e6-31e7c9` state and invokes one original
ten-example script/attempt. Normal root stdout is the root path. Existing cvq,
stage1 and metadata root/byte proofs are reused. The direct entry's default7200
is overridden to original MAIN's actual CLI default900; original -f behavior,
per-call deadlines and normal destructive teardown of only this new managed
disk/SharedDir are preserved. No session cleanup is authorized.

Admission floors cover full10GiB sparse-disk growth plus2GiB state/logs,
1GiB evidence,512MiB store bookkeeping and2GiB per-filesystem headroom:
15.5GiB if regular paths share a filesystem, separate /dev/shm10GiB,
MemAvailable12GiB and4 affinity CPUs with KVM R/W. These are floors, not quotas
or reservations; RAM and shared backing are not summed. Warm2–5min remains
provisional; checkpoint the same handle on overrun, without a silence kill or
changed deadline. First missing/mismatch/resource/root/phase error stops with
partial effects; no acquisition/eval/repair/replan/build/retry.

After eventual admission H still owns result/launch/console/collector and normal
worker/QEMU/virtiofsd teardown consumption and diagnosis. Generated bytes already
pass, but runtime cleanup cause remains open. The passive snapshot is after the
script and may be later than first failure; missing listener then cannot prove
earlier absence. PID+startticks association is required where captured, and
pkill exit0 alone proves no signal effect. No guest has launched in this PREP.

## Active ordinary CI followup: published final 0e6e

H confirmed capacity after accepted/parked helper package `76ce6a66...` and
accepted this bounded ordinary-CI evidence/failure-followup package. Session and
live roster revision 42 verify implementer1 workspace-write with retained settings.
Lead reports final reviewed feature source published at
`0e6e749b07f6541762d82bae1e77d48bc2beb458`, tree
`8df15b0c0c81417bb28bbb5fcb7695eaef917a28`, base `8cab...`, with affected
refresh review `4cefc8f6` passing without findings. The seven reviewed patches
are retained with upstream Puma 8.1.4 baseline in two generated exporter files.
This changes exporter/system artifact scope; current CI must supply actual proof.
Canonical df7 and H's isolated source/history remain frozen and unadopted.

Existing lead runtime-ci/direct-ci observers own all following exact-head,
attempt-1 runs. H creates no observer, status loop or duplicate API inventory.

| Workflow | Run / workflow ID | Existing observation operation | Supplied milestone |
| --- | --- | --- | --- |
| Main CI | [46807470801](https://github.com/vpsfreecz/vpsadminos/actions/runs/46807470801) / 162100852 | `4a0f35f5-23bd-4b2c-aeab-7d82cac8018b` | Terminal failure; completed evidence consumed below |
| Images | [46807470847](https://github.com/vpsfreecz/vpsadminos/actions/runs/46807470847) / 163131325 | `3f3c8c4a-9c2c-4c64-bcf3-83ae39490692` | Terminal success; completed evidence consumed below |
| RSpec | [46807470745](https://github.com/vpsfreecz/vpsadminos/actions/runs/46807470745) / 256961877 | `3012c6e8-292e-4e8f-a12b-f0f65c572b76` | Terminal success reported by runtime |
| RuboCop | [46807470768](https://github.com/vpsfreecz/vpsadminos/actions/runs/46807470768) / 163773839 | `d0419c64-131b-4886-a1df-973846053c68` | Terminal success reported by runtime |
| Livepatch documentation | [46807470782](https://github.com/vpsfreecz/vpsadminos/actions/runs/46807470782) / 418457005 | `588950f2-ddd6-4efb-859e-16f3ce96ce18` | Terminal success reported by runtime |

K/implementer2 separately owns livepatch run 46807470735, capture and 24 rows.
G/implementer3 receives H's single actual manifest when emitted; no new local
G campaign is authorized. Architect0 handles consequential design clarification.

**Completed MAIN evidence at exact 0e6e:** H captured one attempt-jobs record,
one artifact inventory, two completed job logs and the sole log artifact once.
Build/cache job 143209002839 passed on `gh-runner1` / id 10650. Test job
143219522457 on the same runner failed step 5 **during runtime**, after successful
preparation of 112 configurations. The runner reports 319 selected scripts of
112 tests, **108 successful / 4 unexpectedly failed**, with runtime 5173.19 seconds
(excluding the preceding prebuild; no observer-zero or summed-clock claim).
Step 7's aggregate failure is consequential. `driver/rspec#script-attempts`
emits a deliberate failed-attempt message, but its final parent result is
`expected_success`; it is not a fifth unexpected failure.

One shared actual manifest
`.gems/h-runtime-evidence/46807470801-actual-manifest.json`, SHA256
`437376074746d0224cad94ff2cfcf0dae7ed586c8c2641c320b4db2216a0de34`,
retains all 319 script names, 112 preparation requests/results, per-case starts
and terminals, actual machine launch paths and exact configuration. All required
cases were selected, started and completed; none was skipped or prebuild-blocked:

| Required case | Actual result |
| --- | --- |
| `upgrade/impermanence-from-2abbe3cc1c10@v1` | pass |
| `upgrade/impermanence-from-2abbe3cc1c10@v2` | pass |
| `system/boot/runit` | pass |
| `system/boot/stage-2` | pass |
| `system/switch-to-configuration` | fail; 9/10 examples pass |
| `system/install` | pass |
| `system/install-zfs` | pass |
| `zfs/boot-modes` | pass |
| `dist-config/nixos-persistence-upgrade#upgrade-26.05` | pass |
| `dist-config/nixos-persistence-upgrade#fresh-26.05` | pass |

H8 is therefore **7 pass / 1 fail**, and the retained main-CI persistence pair is
**2 pass / 0 fail**, distinct from Images' 26.05 cases. Both G script terminals
and their parent uploaded result are successful. CI uses `tests/test-configs/ci.nix`,
including conditional livepatch-autoload readiness and mirror settings, with
empty `VPSADMINOS_CONFIG`, fresh disks and automatic jobs. No no-test-config
native equivalence is inferred. Upgrade launch records correctly identify old
26.05pre systems; firmware installer launch records literally report system
unavailable. The manifest preserves these actual identities without inventing
complete per-case graphs, NARs or protected output roots.

Four actual failures span three boundaries, in terminal order:

1. **`kernel/tracing-tools`, 06:58:34 UTC.** Eight of nine examples pass.
   Stock `perf-linux-7.3.7` at `b1bbja8...` fails the positive callgraph example:
   software `cpu-clock:u`/`task-clock:u` selectors produce status 129 / bad event
   name, while hardware alternatives including `cycles:u` segfault, leaving
   `perf_ok=0`. Earlier negative perf cases also segfault and count as denied;
   those labels do not establish clean negative-tool behavior. The exact
   userspace parser/crash cause needs owning tracing/perf diagnosis, using the
   retained straces before another narrow test or any change to assertions.
2. **`osctl/nfs-cancellation`, 07:11:35 UTC**, and
   **`osctl-exportfs/mount`, 07:51:49 UTC.** Both time out before server PID
   publication: `test -s /run/osctl/exportfs/servers/server1/pid`. Start returns
   zero, logs reach network namespace/veth/route setup, parent Ruby waits for
   its forked child and child is shown at `futex_wait_queue`. The exact lock/
   native stack is absent, so neither a specific mutex defect nor NFS transport/
   cancellation cause is claimed. These share one exportfs spawn boundary and
   need one owner; a child stack/syscall/namespace diagnostic around the
   post-route setns/unmount/unshare/run_server path is the smallest missing proof.
   G's subsequent owning clarification narrows this further: `syscmd` logs before
   IO.popen/read/close/status. The present route proves a command effect, not that
   the Ruby call returned or `Native.setns` was reached. The sleeping exporter
   child was outside the collector's D-state/module-loader/osctld stack targets;
   no exporter Ruby/native frame or loaded native.so identity was captured.
3. **`system/switch-to-configuration`, 07:36:42 UTC.** The initrd SSH cleanup
   example fails because port 2222 still listens in stage 2. Diagnostics show
   inherited PID 206/PPID 1, `sshd: /bin/sshd -e [listener]`, separate from normal
   stage-2 sshd. Source declares `pkill -x sshd` unless `/.keep_sshd`, but the
   rendered initrd cleanup/status/marker evidence is absent. H/architect need
   that exact generated cleanup/PID/order evidence before selecting a fix.
   The failed-pre-switch nonmutation, restart/module operations and nftables
   lifecycle examples all pass. Preserve all ten assertions; no listener check
   weakening, blanket-kill remedy or source fix is authorized here.

The earliest failed test is tracing-tools; NFS and SSH failures remain independent
evidence, without a common cause assumption. No prebuild `modules.cer` or stock
BPF lookup recurrence occurred: this run also has actual `systemd/ebpf` and
`rtnl-watchdog` expected-success parent results. Earlier input/byte limits remain.

Separate successful MAIN build/cache evidence is actual
`make OUTPUT=ci-toplevel toplevel`, drv
`/nix/store/cqa1bk38acsvhw2n4v9ivsn99vdh5nvk-vpsadminos-system-vpsadminos-26.11.git.0e6e749.drv`
→ `/nix/store/h9x1w7ifxbvzk854alar20ir6plk2cqv-vpsadminos-system-vpsadminos-26.11.git.0e6e749`.
The exact output was the one newly copied path to
`ssh://push@cache.int.vpsadminos.org`; copy/profile steps passed for the published
feature branch, without an emitted generation number. This ci-toplevel remains
distinct from ordinary Images `did250...` → `fa8pa...` and per-test systems;
no local NAR/signature/protection/acquisition or public-cache query was made.

Sealed owner receipt `46807470801-main-receipt.json` SHA256
`636b9cbcf02e5318aa185e39c271a6c1888a3f445922f9f398dde00e3c0fb003`
binds first failure, all four diagnostics/gaps, successful build/cache and the
shared manifest. Artifact 15584261733 is 5890704 bytes, SHA256
`da5ec852fa1cd41c11a1d78818527785e518b0c88408d1e549cac31d3fe79864`,
matching its API digest, with 864 members/112 actual result files. H extracted
only 90 relevant members from the retained ZIP; raw logs and remaining members
are preserved there. No full input/JSON/NAR graph was uploaded. All downloads
93975/60286/87948 and owner commands are joined. Next work requires lead-owned
diagnosis/fix allocation and any source/execution window; no rerun, local
build/evaluation/VM, runner repair or source/index/history change was performed.

**Completed Images evidence at exact final 0e6e:** H made one attempt-jobs read,
one artifact inventory and captured the three completed job logs once. All three
jobs bind exact head/attempt 1 and success. No run-status observation was repeated.
Shared receipt in the original worktree's ignored
`.gems/h-runtime-evidence/46807470847-images-receipt.json` has SHA256
`06e142d4b4c068c1eb40447d6e6bd311ed921c8a8055e04b4363d5e6ff294d58`.

Ordinary host job 143209002130 on `gh-runner3` ran actual `make toplevel`, with
empty `VPSADMINOS_CONFIG`, and built
`/nix/store/did2504f5cyfkhhfv0d58qxghyy8jiw1-vpsadminos-system-vpsadminos-26.11.git.0e6e749.drv`
→ `/nix/store/fa8pa1a6gm0s9663axrh4zz88vjx1kry-vpsadminos-system-vpsadminos-26.11.git.0e6e749`.
The exact output was among 38 paths copied to
`ssh://push@cache.int.vpsadminos.org`; copy and branch-profile steps succeeded
for `2026-12-01-vpsadminos-nixpkgs-2611-k-expectation`. No generation number,
local NAR/signature/protection/consumption or signed public-cache availability
was established. This ordinary host is distinct from main CI's ci-toplevel
and each test host.

Detector 143209707135 used actual merge-base/diff `8cab9a6003b2d039d35f37d7bfd17f3433802eda..0e6e`;
its list was nonempty. Test job 143209858399 on `gh-runner2` selected, started,
completed and passed **all eight** default scripts:

| Image case suffix after `image-scripts/test@` | Actual selected / started / completed / result | Runner-reported seconds |
| --- | --- | --- |
| `nixos-25.11` | yes / yes / yes / pass | 1659.89 |
| `nixos-25.11-impermanence` | yes / yes / yes / pass | 1667.54 |
| `nixos-26.05` | yes / yes / yes / pass | 1607.29 |
| `nixos-26.05-impermanence` | yes / yes / yes / pass | 2078.45 |
| `nixos-26.11` | yes / yes / yes / pass | 1958.07 |
| `nixos-26.11-impermanence` | yes / yes / yes / pass | 1482.77 |
| `nixos-unstable` | yes / yes / yes / pass | 1990.06 |
| `nixos-unstable-impermanence` | yes / yes / yes / pass | 1495.75 |

The actual runner reports 8 scripts of 8 tests, **8 successful**, 5257.28 seconds.
These are emitted runner durations; overlapping case times are not summed and
the observer's elapsedMillis 0 is not a build duration. Each case actually
reserved 1 machine/24GiB memory/24GiB shared memory/4 CPUs; up to three were
running concurrently. The exact command uses fresh disks, `--jobs auto`, the
eight-image glob and no `--test-config` argument. Source registration waits for
the host pool/online state, mounts the selected source and requires the actual
`osctl-image ... test` invocation to succeed. Static exact-head lock/source
binding retains root lock a127, primary 3fdd4fc and independent unstable e713.

Both final-head 26.11 candidate scripts therefore have actual passing execution.
Detailed per-example/VM logs, archive/temporary guest outputs and complete
per-case input graphs were not emitted in the successful job log. Full-log
upload was skipped and artifact inventory is empty. The receipt preserves this
limit and the actual emitted runner/source-derivation names without assigning
old local artifact identities to current execution. Images' 26.05 scripts are
different from the retained main-CI persistence `#upgrade-26.05`/`#fresh-26.05`
cases. **H8 and that retained pair still await main CI evidence.** No rollback,
recovery or deployment qualification follows.

All three log-download handles 73503/77046/90503 are completed/joined; no further
Images query or local build/probe is needed. RSpec, RuboCop and livepatch-docs
remain accepted workflow conclusions only, without invented counts or durations.

**Next observable milestone:** lead accepts the sealed completed MAIN diagnosis
and allocates the three remaining failure boundaries. No new query or retry is
needed for unchanged evidence. RSpec, RuboCop and livepatch-docs counts/timing
remain uninspected workflow conclusions. Earlier helper compile and df7 runtime
evidence keep their exact original scope; full H8 qualification remains blocked
by the actual SSH cleanup failure.

**Retained SSH diagnosis dependency:** under the accepted bounded brief, H read
the already-extracted actual launch record and checked the exact emitted local
objects. `/nix/store/hi67lpxkbk5rgxrzfvriz4q7f640nzr5-initrd/initrd` is absent,
as is the case system `0yxbwrwl...` (the retained kernel exists). Therefore H
cannot inspect rendered post-mount cleanup or infer that source `pkill -x sshd`
ran. The precise gap remains the exact initrd text plus runtime keep-marker/
cleanup status; no correction is selected from source declarations alone.

`46807470801-initrd-ssh-gap.json` SHA256
`9b25ae0eb9bbb6a71b9e3e185986a816e06f7c14322193fb4063b2295a615b66`
records actual path/absence and a **prepared-only** A/lead route: one normal
existing-output cache metadata answer for exact `hi67...-initrd`, then source-
build-disabled signed substitution/rooting only if available. If absent from
that route, obtain only the retained exact initrd bytes from runner1's existing
store through an authorized ordinary read/artifact route, with identity proof.
No cache query, acquisition, remote read or new realization ran. Expected seconds
for metadata/minutes for existing-object transfer, subject to assessed size;
missing object/identity/signature/hash/transport stops. No replacement initrd,
blanket kill, delay, listener-check weakening or new VM is proposed. H remains
the SSH diagnosis owner, waiting on this object handoff; K's source window is
untouched. G received the already-extracted shared exportfs paths and precise
missing native-stack limit without duplicate extraction or investigation.

Lead subsequently released the sole exact-output metadata read and conditional
substitution-only route, retaining H ownership (A owns perf). Actual
`nix path-info --store https://cache.vpsadminos.org --json /nix/store/hi67lpxkbk5rgxrzfvriz4q7f640nzr5-initrd`
completed with exit 0 / 456ms, but returned **`{exact-output: null}`** and
“don't know how to build these paths.” This is unavailable metadata, not success
or usable signature/NAR/size proof. H stopped before transfer: no monitor,
acquisition, own root or extraction artifact was created. No unchanged retry,
alternate cache/initrd or remote-runner fallback was attempted. The authority
for this step expressly excludes runner fallback; the earlier proposal does not
authorize it. Receipt `46807470801-initrd-cache-stop.json` SHA256
`b95d9a382f2d65df326c5c87db34349a4788f891f42134b342d967b851bdf94e`
retains actual JSON/stderr/status and the semantic result. Exact rendered cleanup,
marker/execution/status remain unresolved; no new source conclusion follows.

Lead then released one exact-file read from the responsible MAIN runner
`gh-runner1.int.vpsadminos.org` / id 10650 through established strict root SSH.
H prepared, but has **not launched**, the single operation in
`46807470801-initrd-runner-proposal.json`. It reads only literal
`hi67...-initrd/initrd`, recording its resolution, size and SHA-256 before
streaming bytes into ignored local evidence. It refuses a changed resolution,
missing/unreadable file, transfer/hash mismatch, file over 1 GiB or local free
space under 3 GiB; no remote write, inventory, Nix or fallback is included.
Raw data/stdout/stderr, capture errors and actual status have separate fresh
paths. Local Bash syntax and Python AST checks passed without executing SSH.
The installed c6hw package resolves catalog `4ae58b06...`, the operation-lived
Luna/low watcher and explicit full-access/never policy. Native registration is
lead-only, so the complete frozen argv/cwd/input/policy handoff goes to lead;
no competing watcher or transfer is started. Exact bytes can establish rendered
content, while cleanup branch, keep-marker and signal effect remain runtime facts.

Initial monitor registration for `1b7ed43a...` was rejected **before submission**;
no utility or SSH operation launched, and the exact validator reason is unknown.
The original proposal `5248f798...` remains intact. Its Python capture code was
extracted unchanged into ignored `46807470801-initrd-runner-v2.capture.py`
(SHA256 `881af028...`), with a short Bash file argv and code-hash/no-clobber
guards. Revised proposal `46807470801-initrd-runner-v2-proposal.json`, SHA256
`2341002ecd8fcd46ef242c385cc9d881fb7d72cf6f17f26ae19bf2fd41543c1d`,
uses fresh operation `b9352db4-bf76-4cd7-895c-2682b74c5c03`. The actual launcher
passes Bash syntax checking; capture/SSH/remote-script/output paths and limits
match the preserved proposal. Executing only the prepared file's status-write
AST block into a clearly synthetic local framing file produced round-trippable
JSON ending in actual LF (`0a`), including a literal-backslash sentinel inside
the JSON value. This is serialization proof only; the full capture program,
remote read and transfer remain unlaunched pending lead monitor registration.

**Exact-object collection and rendered inspection completed.** Lead delivered
operation `b9352db4...` PASS0, one source launch/all work joined. H consumed the
actual status/stdout/stderr/empty capture-errors and verified the local file:
13,776,962 bytes, SHA256
`584c7a53baf00426aa3e3755f991b9dd05ccf2a5c9a0b61567650a8ccfe72fc0`,
equal to the exact responsible-runner file's recorded size/hash. The status has
both exit codes 0 and contentVerified=true; 610 ms measures the single SSH
subprocess/stream, while native command-tool duration is reported as 0.616 s.
This is one-file identity proof, without NAR/closure/root/cache-publication proof.
The cache-null and rejected-registration evidence remain unchanged.

Existing local zstd/cpio decoded only relevant archive members. `init` points to
`miww550z...-stage-1-init.sh`; the extracted 8,022-byte script has SHA256
`58321fae137fe69fd2a553fb3086e02146a3fae0107a0f1ed9b67408364eabef`.
Its rendered sshd configuration uses port 2222 and
`PidFile /run/initrd-ssh-test.pid`. It starts `/bin/sshd -e` at line 178,
checks the PID file and kill-0 at 258, conditionally runs `pkill -x sshd`
unless `/.keep_sshd` at 269–271, then execs switch_root at 274. The exported
PATH resolves pkill to the archive's extra-utils BusyBox applet. The marker is
absent from the relevant archive listing; this says nothing about runtime state.

Rendered cleanup is therefore present and ordered before stage 2. Retained
runtime diagnostics show PID 206/PPID 1 with comm sshd and `/bin/sshd -e`
listener argv, distinct from normal PID 876/PPID 865. They do not record the
pre-cleanup PID-file value/start ticks, marker test, cleanup branch/status or
signal effect; console silence supplies none of those facts. No source cause
or correction is selected. The smallest proposed next proof is one serial
existing switch case with narrow temporary logging immediately around the same
conditional: marker/PID identity, branch/status and PID/socket state before
switch_root, followed by existing stage-2 checks. Preserve all ten assertions,
normal/recovery SSH and the cleanup command; no blanket kill, delay or weakened
check. Estimated 2–5 minutes warm after exact input/dependency admission (the
retained case spans roughly 71 seconds); stop unassessed cold chains or new
interface errors, with no automatic retry. Diagnostic source/initrd identities
would change and must be recorded. Nothing further was executed.

The sealed owner record is
`.gems/h-runtime-evidence/46807470801-initrd-rendered-receipt.json`, with raw
channel hashes, derived member/config/script artifacts and runtime limits.
All local decoder/inspection work is joined; source/index/history remains frozen.

**Diagnostic preparation drafted; no evaluation or execution released.** Under
the architect's sufficient H logging brief, ignored
`.gems/h-runtime-evidence/ssh-diagnostic-prep/` now contains an apply-only module
for the existing `boot.initrd.postMountCommands` input. It requires exactly one
literal cleanup block and preserves string dependency context with a guard.
Only that block is replaced; the actual-hi67 static exemplar reverses exactly
to the original script. The marker conditional and one `pkill -x sshd` call
remain; status is saved immediately and restored after nonfatal observations.
Logging records the PID-file process/start ticks, comm/cmdline, signal bits,
bounded port-2222/socket-FD evidence, actual branch and immediate post-command
state. No shell flags, signal, delay, marker or original commands change.

One ignored extension prepends a passive read to the existing failure collector
for this case's primary machine only, before its unchanged 300-second body.
The added read is bounded by an 8-second own timeout/1-second grace and a
10-second machine-command budget. It uses current filtered socket owners rather
than PID 206, with raw proc identity/ticks and explicit missing/reused/error
states. Its after-script timing is later than the failed assertion; a later
absence cannot explain earlier ownership. All ten factory-owned test examples,
resources and deadlines remain unchanged.

Bash/Ruby syntax, Nix parse-only, unique insertion/inverse transformation and
the non-VM Hook/collector scope/order/result/framing check pass. Two interface
preflights stopped before Ruby when assumed clean-source files were unavailable;
the final check uses retained exact Git Hook/collector code and a fake machine,
without rebuilding or claiming the original source. No local BusyBox parser is
installed, so actual guest-ash/runtime validation remains unrun.

G's single resolver receipt `480ae51e...` binds the original source to
`/nix/store/83ig9l503x5bq6rq8lidnha2figyp55z-source` (14,357,208-byte metadata
NAR, empty refs). It remains locally absent per G; forwarded revision/shortRev/
dirty were not persisted. H reuses this receipt without another source query,
reconstruction or acquisition. G/lead owns that exact-object preparation;
later admitted metadata must bind the original source/forwarded-field disposition
and actual diagnostic initrd/system delta. The full preparation is sealed in
`ssh-diagnostic-prep/preparation-v2.json`; no metadata/build/VM command is launched.
All H preparation handles are joined; product/index/history and prior evidence
remain intact. Logging changes timing/initrd, so a nonreproducing pass is no fix.

**Original source handoff owner-consumed; forwarded fields remain pending.**
G's same `source-copy-1.consumption.json`, SHA256
`c5174df17c09b9f5208519d373e124aabf2327ca2993767b150571f52bc3dfac`,
records actual 83ig content-NAR equality and its registered public indirect root.
H verified only this receipt and reused G's proof, without another copy, source
hash, root query or source reconstruction. Native/wrapper FAILED1 remains:
copy/identity/hash/root/root-query all exited 0, while the final wrapper parser
expected a path-only line instead of the actual root-to-source row. The original
invalid-root warning and two incidental stale-auto-link removals remain recorded
by G; H performed no repair or cleanup.

Fourteen relevant source files match exact 0e6e per G; this does not establish
whole-snapshot or fixture equivalence. Actual forwarded revision/shortRev/dirty
remain unobserved and affect source-version construction. H's direct technical
clarification to architect0 (`9c013556...`) is unconfirmed: exact-ID retries
refused before delivery because another dev-session command is changing this
session. Lead has the source-info gap and transport limit; H does not alter the
coordination lock or team. The smallest switch-case metadata handoff awaits
that technical disposition. No guessed fields, baseline variants, repeated
source query, Nix evaluation/build or guest command are selected. Accepted
diagnostic preparation `441b11a9...` remains intact and parked on this last
source-info disposition; lead retains metadata operation admission.

**Narrow static consumer proof: tuple reuse is supported for the original
switch-case boot host only.** Reuse G's accepted `c517...` source and
`16eb31f2...` effective tuple without another source/tuple readback, hash, root
query or recovery. The retained 83ig source shows this dataflow:

- `nix/flake/outputs.nix:79` binds `sourceVersionModule` to this provider's
  source; its exported testFramework carries the same module/sourcePath and
  locked source inputs. `os/lib/source-version.nix` matches captured fields
  against that provider path and emits the version values using `mkDefault`.
- `cli/command.rb:161` supplies one repository source-info environment for the
  evaluator. `evaluate-tests.nix` forwards that provider's framework, and
  `tests/all-tests.nix:252` registers the switch case as a bare string. The normal
  single-test defaults therefore supply empty testArgs; the retained MAIN CI
  inputs establish CI testConfig and empty VPSADMINOS_CONFIG/null configuration.
- `tests/make-test.nix:123` injects the framework's source-version module into
  the initial machine's `vpsadminosSystem`, which imports this same provider's
  `os/default.nix`. The original switch boot machine uses `with-tank.nix` with
  `pool-tank.nix`, the common base, its runit test service and the case's kernel/
  initrd SSH settings. Those selected definitions and CI readiness module have
  no revision/revisionDirty/versionSuffix override. The common base's optional
  `os/configs/tests.nix` is absent under G's already-held original-source proof;
  no new presence query is needed. The factory's nixpkgsRevision assignment is
  a different field and does not replace this tuple.

The supported later input representation is the original provider's framework
passed **directly to the original switch factory**, with only its
`sourceVersionModule` field binding the observed full revision
`0e6e749b07f6541762d82bae1e77d48bc2beb458`, revisionDirty `true`, and suffix
`.git.0e6e749` at `mkDefault` priority 1000. Retain automatic Git 1100 and option
defaults 1500; no mkForce, stronger revision or fabricated sourceInfo JSON.
Retain the original system, locked package/source inputs, CI configuration and
empty arguments/extras. As the architect brief explains, pass the framework
value directly rather than expecting changed exported fields to rewrite its
closed-over helper methods. Both later baseline and diagnostic boot hosts use
that same declared effective input; the diagnostic adds only accepted 441b
instrumentation. This paragraph records the representation, not a new expression.

**Switch targets remain distinct.** The case's `switchedSystem` and
`nextFirewallSystem` import `os` directly with their original base/tank/service
and target modules. `vpsadminosTestFrameworkInputs` forwards only netlinkrb and
ruby-lxc; it does not forward the boot host's source-version module. Do not
inject the observed boot tuple into those targets, prune their settings, or
transfer it to pinned/alternate providers or retained recovery/upgrade systems.
No target version is inferred here.

This settles only the static provider/consumer and selected-override dependency.
The original historical sourceInfo, private-index result and highestPrio remain
unrecovered. No switch-host/initrd/closure equality or generated context, package,
guest or runtime result follows. No new expression, Nix command, evaluation,
remote/cache query, build, target execution, source/index/history change or
receipt inventory was made. Existing H441b preparation remains frozen; lead
owns the next release and operation admission.

**Retained preparation for the sole admitted fixture metadata operation.**
The accepted reconciled-fixture brief is implemented in ignored
`ssh-diagnostic-prep/fixture-83ig-1.{nix,inputs.json,capture.py,capture.sh,source.json,proposal.json}`.
It uses the original 83ig switch factory, original CI/null configuration and
locked inputs, passing the effective boot-host tuple directly at mkDefault1000.
The 441b SSH module/blocks and separate passive collector remain byte-unchanged.

Baseline guards use full recorded system `0yxb...`, initrd `hi67.../initrd`,
kernel `k66.../bzImage`, squashfs `c7d16...`, QEMU `cfnh...`, original `miww...`
stage1 and 8192MiB/four-CPU 4/1/1/direct identities. Seven direct-import switch
targets are separately guarded by full paths and unchanged example order from
the retained machine-shell log. No boot tuple is injected into those targets.
Original/diagnostic script text, dependency contexts, all ten examples,
resources and unchanged launch projections must match. Disks/network/shells
are source-backed reconstruction; OTHER_ARGUMENTS/raw historical kernelParams
and extra argv were omitted and remain unavailable. Architect confirmed this
limit suffices without another collection.

Two lazy identity observers emit only tuple, stage1/initialRamdisk drv/output
and merged postMount text/context. They return original kernelParams; system
and squashfs projections stay outside the apply to avoid self-dependency.
Exactly one original and one diagnostic envelope, successful child/source and
all guards are required. The capture then checks the exact single-block merged
replacement and context preservation. Candidate paths remain metadata; later
actual generated-script consumption is still required.

New expression/launcher parsers and capture AST compile pass. Executing only
the actual capture writer's serialization AST produced valid JSON ending in LF;
no capture main, evaluator, target, guest or existing 441b functional check ran.
At preparation time all future launch/raw/status/observation channels were
absent and exclusive.
The four-element source argv, exact offline/nonIFD/no-build/no-substitution Nix
argv, absolute input hashes, current installed watcher policy and cost/stops
are in the proposal. Expected evaluation cost is seconds to about one minute,
with fresh monitor/capacity admission owned by lead; preparation itself launched
no operation. The later sole result is recorded in the owner-consumption note.
All preparation handles are joined, and existing roots/evidence and
product/index/history remain intact.

**Fixture metadata owner-consumption PASS.** Sole admitted operation
`9e8900bd-31e7-48aa-9b41-8de09c7b7fda` ran the frozen source once. Actual
launch/status match expression `d5c0d489...`; Nix child 96688 exited 0 with null
wrapperException. Native reported 68,200 ms and capture status reports 98,091 ms
on its separate monotonic interval; they are neither summed nor reconciled into
one duration. Lead confirms source tool 98710 and utility
`01a236be-f1f6-7281-8074-594f999884a5` terminal/joined. H performed no status poll
or another evaluation.

Raw stdout is 28,808 bytes, SHA256
`ef044545a11cf65234b0901a10967e2c534914fbc458fe77c4f359cc1996bd6c`;
raw stderr is 9,673 bytes, SHA256
`959ee1628a4ca1cc17daf27fb0c1e507198094a83b3ca74c9524e28d5b5e1085`.
H parsed exactly one complete original and diagnostic trace from the raw stderr,
reconciled both with the derived observation file, and checked all source/tuple,
original artifact, seven full target, resource/launch, script/context and
diagnostic-invariant groups. Every comparison passes. Nonfatal system/platform
deprecation warnings remain in raw stderr; no correction or confidence rerun.

The original producer metadata matches retained 0yxb/hi67/k66/c7d16/cfnh and
miww stage1 exactly. All seven direct-import switch target outputs remain their
original full paths, without boot-tuple injection. Original/diagnostic full
testScripts are identical with seven dependency contexts and all ten examples;
the script text hash is `f273803d...`. Resource/launch projections and contexts
match, including 8192MiB/four CPUs, unchanged kernel/QEMU, source-backed network,
10G disk and shell settings. Historical omitted raw argv remains unavailable.

| Producer | Original output | Diagnostic output |
| --- | --- | --- |
| Stage1 script | `miww550z...-stage-1-init.sh` | `rnqjv5rwi348l1p5qy8xqpz8xfzv12x3-stage-1-init.sh` |
| Initrd | `hi67lpxk...-initrd` | `cvq02270592lz940hsp93n660g3pw79n-initrd` |
| System | `0yxbwrwl...` | `8s0jd1sx5j8kr1qqn6c6s95b8c7ia2bg-vpsadminos-system-vpsadminos-26.11.git.0e6e749` |
| Squashfs | `c7d16apf...-squashfs.img` | `r4lhfnsi44c4yxvp1xql3b2lln52v0zs-squashfs.img` |

The receipt retains each full derivation/output. Merged postMount text is
352 bytes originally and 4,710 bytes diagnostically, with empty contexts equal.
The latter is exactly the accepted single-block replacement; inverse replacement
recovers every original byte. This verifies option metadata, not generated
stage1/initrd bytes or cleanup execution/signal effect. No candidate output,
availability, NAR or new candidate root was inspected or claimed.

One owner record seals this consumption:
`ssh-diagnostic-prep/fixture-83ig-1.consumption.json`, SHA256
`b03b9f9abd2d0a5e19aa5127afff5d454e3e24ab57859a3a1a6f15b130109630`.
The smallest proposed next
dependency is ordinary retention/availability planning for the exact diagnostic
stage1/initrd producers, followed only if separately admitted by generated-byte
realization/consumption. Full fixture/system/squashfs and one serial all-ten case
remain later admissions, with no kernel/full compiler or unassessed cold chain.
No new command/handoff/operation is created by this proposal. H has no active
client, retains findings/follow-up, and has capacity after this delivery.

**Next two-output dry-plan PREP stopped at the exact prerequisite.** Under the
released producer-aware stage1/initrd brief, H checked only the two literal
emitted producer files. Both failed is_file; paired lstat confirmed ENOENT:

- `/nix/store/m4j3k0nbh9fgvyba2ln45w0j557is0kr-stage-1-init.sh.drv`
  for `/nix/store/rnqjv5rwi348l1p5qy8xqpz8xfzv12x3-stage-1-init.sh`;
- `/nix/store/mwa34xxy10lh6hs468bxffa319k8qlgh-initrd.drv`
  for `/nix/store/cvq02270592lz940hsp93n660g3pw79n-initrd`.

The accepted metadata PASS remains unchanged; producer identities alone did not
prove their local retention. Cause is unknown, with no GC/root/source-change
claim. No output availability or cache status is inferred. No Nix dry-plan,
query, evaluation, derivation lookup/recovery, root mutation, acquisition,
build or guest ran. Current authority explicitly stops here without recovery
or variants. The exact gap is recorded in
`ssh-diagnostic-prep/stage1-initrd-plan-1.preparation-gap.json`.
Lead/architect must dispose of these missing records before a runnable
producer-aware plan; all H quick work is joined and capacity is available.

**Current package PREP extension: explicit producer persistence plus plan.**
Lead extended 719b13fa under the then-saved common design. The old accepted
fixture used modern nix eval without the legacy read-write-mode flag. The later
installed-interface correction withdraws the inference that modern evaluation
therefore suppressed persistence; the missing-record cause remains unknown.
New ignored `persist-plan-1.*` files freeze the same accepted expression and
evaluator argv with only `--read-write-mode` added. All 441b/source/context/tuple,
baseline/seven-target/script/context/transform/output guards remain; the new
capture also compares complete metadata and traces to the accepted result.

One future operation contains straight-line phases: store-write evaluation and
complete guard success; exact two local producer checks; two ordinary local
no-substitution output-declaration reads, one per producer; presence check for
disappearance; then one normal producer-aware dry-plan for both emitted .drv
roots. Individual declaration reads avoid assuming unkeyed batch output order.
At most one Nix child is active; all four child calls have actual separate raw
and status channels. A failed gate/child stops without retry, deletion,
re-instantiation or a separately launched plan. A zero plan exit still requires
owning dependency classification.

The requested write effect is registration of forced derivation/input metadata,
including forced transitives, not only two files. No output realization/new root
or permanent metadata retention is claimed. The declaration readers use the
normal local daemon with substitution disabled; the final dry-plan uses normal
stores/trust/signatures, max-jobs0/emptybuilders/fallbackfalse. No whole system,
squashfs, seven-target or GDB realization enters that plan.

Static checks passed for the sole mode difference, unchanged accepted expression
and verifier, exact pairs/argv, failure-stop phase order, input hashes, capture
AST and Bash syntax. The JSON writer is byte-identical to the accepted chr10
mechanism, reusing its framing proof without another harness. No target phase,
producer-presence recheck or Nix command ran during this extension PREP. Fresh
exclusive channels, absolute hash map/source/argv/current policy and costs are
sealed in `persist-plan-1.proposal.json`; lead owns fresh inspection/monitor
admission. Prior 98,091ms capture and 68,200ms native clocks remain distinct;
registration plus planning is estimated seconds to a few minutes, no fixed
deadline or compiler/VM allocation. All quick handles are terminal. Later output
realization/rooting/generated-byte consumption and the full guest stay separate.

**Held unlaunched after shared installed-interface evidence.** Lead reports G's
same immutable Nix 2.34.9 rejected `nix eval --read-write-mode` with
`unrecognised flag '--read-write-mode'` (G515a7381, child 414152, exit 1,
79ms; no later phase attempted). H reuses that supplied fact without parsing
G channels or repeating a command. H proposal SHA256
`519c893e8e494b8b6a265b4fc8a49bcf27ada459a928b5f1b4b26986b9db3c4d`,
operation `6ab05d9e-789a-4943-b24a-887651b68f91`, remains HELD UNLAUNCHED,
not admitted; the frozen packet and previously absent channels are preserved.
No H run/failure, metadata writes or plan result follows from G's failure.
Architect237c9ca2 owns the exact installed-interface diagnosis and supported
persistence amendment. H retains this same package/capacity and awaits that
sufficient brief before bounded refreeze; no help/query/eval/presence probe,
variant, retry or new operation was performed in response.

**Amended supported-interface PREP refrozen; still unlaunched.** Architect's
saved "Installed Nix interface correction for producer persistence" supersedes
the invalid flag choice. H reused the architect's exact installed Nix 2.34.9
full-controlset help-only PASS/f370ca; no help or target trial was repeated.
Modern eval documents `--repair` for evaluation-time rewriting of missing or
corrupt store files and `--read-only` as disabling evaluated-derivation
instantiation. The legacy flag's absence was never proof of suppression; neither
corruption nor a historical absence cause is established.

New ignored `persist-plan-2.*` preserves the old packet and changes only the
evaluator flag from `--read-write-mode` to `--repair`, plus fresh capture names,
input hashes and operation identity. Same fixture d5c0d489, 441b inputs, original
83ig/boot-only tuple, full baseline/seven targets/scripts/context/transform/output
and complete accepted-record semantic guards remain unchanged. The local
per-producer declaration commands, exact pairs, disappearance guard and combined
dry-plan are byte-for-byte unchanged. No legacy switch, control removal,
source/provider variant, .drv reconstruction or new framework was introduced.

The amended capture is byte-identical after normalizing only mode/namespace/
its inputs-file hash. AST/compile, Bash syntax, sole command change, frozen
inputs and phase bindings passed. Existing exclusive chr10 framing and all
failure stops are retained; all seventeen new runtime channels were absent at
PREP completion. No producer-state probe, Nix command, store write or operation
registration ran. All quick handles are terminal.

Frozen handoff `ssh-diagnostic-prep/persist-plan-2.proposal.json`, 23,021 bytes,
SHA256 `c668faa2df4d190b547df17cbfd2a2f97a98afd2707f22e01b26dfe02e1a90ab`,
operation `f2b315d2-be6f-44f7-8d2f-11287a473ca6`, contains absolute input-hash map,
exact argv/cwd/revision, per-phase raw/status contract, current installed policy,
cost/stops and old-packet provenance. Quick receipt SHA256
`0f8d791eab87cb2eaba119e8c6071e81fc7bbe280a06461323ef48957274f095`.
Fresh lead monitor admission is still required. Allowed future effects remain
expression-forced derivation/referenced-input metadata, possibly transitive,
then gated declaration reads and dry-plan; no output realization/acquisition,
provider/store-wide repair, roots or compiler/guest work. Estimate remains
seconds to a few minutes, with unknown metadata footprint/count and distinct
prior capture/native clocks. Actual partial effects, missing/mismatch/error or
unexpected IFD/fetch/build stop without retry. Later generated-byte realization
and guest checks remain separate. H retains the same package and capacity.

**Same corrected operation consumed PASS; no output build performed.** Sole
`f2b315d2-be6f-44f7-8d2f-11287a473ca6` ran the frozen four-argument source once.
Tool34370 joined exit0. Eval child506933 exited0/334,693ms; local stage1
child535621 and initrd child535643 each exited0/97ms; plan child535665
exited0/798ms. Aggregate capture335,693ms and supplied native335,693ms are
separate labeled clocks despite numerical equality. All gates are true,
activeChild/captureException null. Lead's final same-ID status supplement binds
utility01a23701-4856-7850-933e-043294087178/turn01a23701-4e54-7e20-8e3b-f4735ba93a0f
terminated completed at 2026-12-02T13:52:53.785977894Z; two earlier status calls
were unconfirmed, with no source repetition. All known work is joined.

Actual stdout28,808B is byte-identical to accepted ef044545; exactly two complete
trace envelopes equal the accepted observations. Full original baseline/seven
targets, boot-only tuple, scripts/all10 assertions/string contexts/resources/
launch and exact single cleanup replacement remain unchanged. Both exact local
producers were regular files after eval and before plan; per-pair declarations
returned exactly rnqj/cvq0 with empty stderr. Forced derivation/input metadata
rewriting can include transitives; no write count/inventory or individual-write
attribution was captured, and no permanent root/retention or absence cause is
proved. SQLite busy appeared once, alongside the retained deprecation warnings;
eval is the measured overrun phase, with no established timing cause.

The full short plan reports eleven builds and one existing klibc output to
fetch: `/nix/store/xkafgmggw2djy4rybrws87svqazlycsh-klibc-2.0.14`, 255.2KiB
download/2.3MiB unpacked. Data-only reads of those exact returned producers and
three relevant local builder inputs classify text/template/keymap/rule/closure/
module-copy/binary-library/archive assembly. In particular nuke-refs substitutes
a shell/Perl script, modules-shrunk copies existing h1302 modules/firmware and
runs depmod, and extra-utils copies/strips/patches existing binaries/libraries
with its normal local executable checks. The initrd recipe links rnqj as /init
and packs its closure with cpio/zstd -10. No returned native compiler/kernel/
Ruby build leaf or material ambiguous builder remains within this narrow plan.
Normal trust/stores/signatures remain; planned klibc availability is not actual
substitution/signature/content proof. No Nix query/plan/re-eval, acquisition,
realization, root mutation or guest ran during consumption.

One receipt `ssh-diagnostic-prep/persist-plan-2.consumption.json`, 28,666B,
SHA256 `9b83568363ea3703c28814c36863ae98e91539c001b765372df041865e6cc9e1`,
binds all17 channels, phase statuses/effects/warnings, exact semantic equality,
producer declarations, full plan and recipe classification. Its linked
builder-read records contain only actual local producer data. Prior metadata,
441b, unsupported packet/failures and existing roots remain unchanged.
Smallest next boundary, if allocated: PREP for exact two-output realization,
fresh H roots and data-only candidate stage1/init-link/packed-script/config
consumption against original miww. Estimate1–5min for these eleven assembly
steps plus one small fetch, provisional/unmeasured, one job/core proposed;
fresh resource/monitor admission required. First missing/changed record,
unassessed build/fetch/cold chain, trust/resource error or byte-transform
mismatch stops without retry. Full host/squashfs/seven targets/GDB/guest remain
outside that boundary. No next operation auto-started; H retains capacity.

**Allocated next package: exact assembly/root/generated-byte PREP complete.**
Lead accepted 9b835683 and allocated the sufficient saved "H assessed assembly:
two-output realization and generated bytes" brief. New ignored
`ssh-diagnostic-prep/assembly-bytes-1.*` freezes ONE ordinary m4j3k0+mwa34x
realization, requiring exact rnqj/cvq0 outputs, one local job/core, empty remote
builders, no fallback, non-IFD and normal stores/substitution/trust/signatures.
The full accepted eleven-producer hashes and sole xkaf fetch are bound from the
same accepted receipt; no evaluated/assessed builder was re-inspected or replanned.
Launch-time guards stop on missing/changed producer, frozen input, existing root
or evidence namespace. Native monitor must stop the original owned realization
client on first unassessed build/fetch or unexpected kernel/compiler/native chain,
with exact handle/join/effects, no daemon/other-job interruption or retry.

Fresh ordinary indirect root destinations are
`.gems/h-runtime-evidence/output-roots/h0e6-sshdiag-stage1-1` and
`h0e6-sshdiag-initrd-1` under that same absolute parent. PREP confirmed only these
new destinations absent; parent is currently absent and may be created only
after exact output success. Each expected output gets its own no-substitution,
jobs0 registration, symlink check and one registered root-to-output arrow read;
no batch-order assumption, overwrite or repoint. Separate phase raw/status/running
records and final exact owned-output/root snapshots preserve partial success.
No root directory or GC root was created by preparation.

Data-only consumption will compare realized rnqj against retained actual miww
bytes with exactly the accepted cleanup-block replacement and inverse equality.
Established zstd/cpio selects only init, named packed stage1 and the unchanged
BusyBox pkill link, then extracts only the named script to stdout. Packed bytes
must equal realized rnqj; its SSH config literal must equal the retained original.
Actual file hashes and exact checks are recorded, with no keys/full unpack,
script sourcing/execution, independent full-NAR rehash or runtime PID/signal probe.
Original all10 assertions and shell/normal+recovery SSH invariants retain the
accepted metadata/441b scope; future byte success cannot prove runtime cause.

Concrete launch-time budgets are4GiBstore+8GiBtemp+1GiBevidence and3GiBreserve
once per filesystem, grouped by st_dev (16GiB if shared), plus4GiB MemAvailable.
These are capacity floors covering copying/packing/compression, not measured
usage or quotas. Normal daemon configuration stays; /tmp is the declared
ordinary temporary-space boundary. No live resource probe ran during PREP.
Provisional1–5min assembly estimate remains unmeasured; at5min report original
handle/phase, no silence kill/timeout or reference to eval time as assembly cost.

Frozen proposal `assembly-bytes-1.proposal.json`, 29,053B, SHA256
`e55f776467f42000f2e3bbe1dd02442145203802e21b034fcf598a44192944b4`,
operation `60f3142b-33f3-46a1-87b4-a87228f18fe3`, contains exact source/argv/cwd/
revision, absolute13-file hash map, commands,43fresh runtime channels, costs,
stops and installed c6hw3p6/catalog4ae58 Luna/low/full-access policy. Static
AST/compile/Bash syntax, exact target/set/options/root/member/phase/hash and
literal parser-interface checks passed; exclusive chr10 writer is unchanged.
Quick receipt SHA256 `016c5e1bff2a2475d5646d211161aa4d54939a5002229b22a7225d3abb7a6d4d`.
All quick handles terminal; no Nix/eval/query/plan/build/acquisition/decoder,
source/index/history/guest/lifecycle action. The prepared operation remains
UNLAUNCHED for fresh lead serial monitor/admission. All prior evidence/roots
remain intact; H retains sole-package consumption ownership afterward.

**Sole assembly attempt stopped in read-only producer preflight.** Lead supplied
60f3142b terminalFAILED1/native300ms: exact four Bash argv ran once in the frozen
cwd and original command tool joined. Outer stderr is FileNotFoundError errno2
for `/nix/store/mp0fmhfbgdhfkvpw6115cyipsk1ypq1d-extra-utils.drv` at capture.py217.
Frozen ordering places that lstat before launch-marker write219, capture-clock
start220, capacity225 and realization229. No Nix child, root registration or
byte decoder was reached; no phase PID/status/capture elapsed is invented.
The source Bash/Python attempt itself occurred once. Utility
01a23722-c1c3-7931-aca1-0b215392d7c6/turn01a23722-c7bf-7800-8ad2-194ff2e4ad32
terminated completed at 2026-12-02T14:23:26.866564005Z; all known work joined.

One minimal supplied-result/frozen-order receipt:
`assembly-bytes-1.consumption.json`,4953B,SHA256
`5888b67d9aeee2f78a523cb94bc52cab55dabe8fd9a449affb8bbbdc6e19f345`.
Raw outer bytes/full traceback were not independently collected or reconstructed.
No target/presence/resource recheck, Nix query, retry/repair/replan, root or byte
operation followed. Missing assessed metadata at this later preflight does not
establish GC, corruption or another historical cause. Earlier9b835 facts retain
their actual earlier snapshot scope; frozen e55 packet/all old evidence remain.

Current package is PARKED on through-provisioning retention. Architect's new
clarification settles conventional public producer-metadata roots, followed by
the same guarded/assessed phases only under a newly frozen lead-admitted package;
actual public directory/ownership/root-recognition must be established during
separately allocated PREP. H has not inspected that route or prepared/launched
an amended operation. Lead retains amended PREP/provisioning admission; no new
work starts automatically. Source/index/history/guest/lifecycle/roots unchanged.

**Amended retention+assembly PREP is now allocated and frozen, unlaunched.**
Lead accepted5888b67d and the full common retention brief. H made only the
released minimal shared public-root-location assessment: existing literal
`/nix/var/nix/gcroots/per-user/aither`, uid/euid1000(aither),gid0,mode0755,
effective W+X true. Normal daemon socket/state namespace exists and selected
configuration/path overrides are absent. No directory contents were enumerated,
write/dummyroot/mkdir/auto-registry/privilege/GC change or Nix query performed.
Single fact `public-root-location-1.json`,2832B,SHA256
`c25f6d14b96e9e9a15807771cc8eb5ce4816cd71d4ba8f6a3ad7b6cf6b3565dd`,
was shared directly with G via bd6e9788, delivered turn01a2372a-86dc-7bc0-9417-09b3140f336e.
It establishes PREP ownership/access only; actual normal root recognition is
still unproved and requires the future admitted per-path queries.

New ignored `retained-assembly-1.*` binds exactly two future direct metadata
roots in that existing public directory:
`2026-12-01-vpsadminos-nixpkgs-2611-h-stage1-m4j3k0-1` -> exact m4j3k0.drv,
and `2026-12-01-vpsadminos-nixpkgs-2611-h-initrd-mwa34x-1` -> exact mwa34x.drv.
No separately rooted transitive or .drv realization is used for retention.
The future operation checks only accepted11required records to decide need:
any missing record permits ONE same guarded modern eval--repair; any existing
content/type/identity mismatch stops. All11match skips repair with explicit
not-needed and no fabricated child status. Architect confirmed this rule and
sequence directly in6a655b55 clarification.

After any necessary complete same-expression/accepted-output+trace equality,
require exact2no-sub output declarations, create each direct producer symlink
without overwrite, and prove it through normal per-producer roots query plus
literal symlink/arrow row. Then run unchanged11hash preflight includingmp0,
already-assessed exact2output realization, separate fresh .gems output roots
suffix2 and unchanged data-only generated-byte checks. Later failure never
reopens repair or retries a phase. Existing assembly/capacity/root/byte capture
helpers and accepted semantic verifier are unchanged apart from namespace;
partial metadata/root/output states and actual skipped/attempted status remain.

Proposal `retained-assembly-1.proposal.json`,43172B,SHA256
`d3d535cf402e11c748f7b5ed058a8fd956fdea9a76e3b097e78f2668e9b3e37b`,
operation `47f5fa9c-d289-46c6-a4ed-fb8234b93376`, contains exact source/argv/cwd/
revision,18absolute input hashes,4freshroot paths,71fresh runtime channels,
normal trust/policy and all phase/stop contracts. Quick static receipt7403B
SHA256 `0413554508935905f4a7ba8ab2eda930be99454f8d1f2d32336c12f22bfd857d`.
AST/compile/Bash syntax, exact accepted repair/verifier/assembly bindings,
conditional and no-replay phase order, direct metadata-root/no-clobber semantics,
normal no-sub queries and new path freshness passed. No target producer stat/
hash/resource probe or Nix/decoder operation was run in PREP.

Capacity stays4GiBstore+8GiBtemp+1GiBevidence+3GiBreserve per filesystem,
16GiB if shared, plus4GiB MemAvailable at launch. Provisional cost is1–5min
if all metadata exists, or roughly6–11min if needed using observed335s repair
order followed by estimated1–5minassembly; no overlapping clocks summed or
SQLite cause assigned. Checkpoint original handle/phase at5min; no silencekill.
All quick handles terminal; old e55/60f and5888/9b835/441b/failures/source/roots
remain preserved. Fresh serial lead monitor/admission is next; no target launch
or new package, whole-host/seven-target/GDB/guest/source/index/history/lifecycle
work follows automatically. H retains sole consumption ownership.

**47f5 consumed: metadata retention and assessed realization succeeded; capture
then failed on root stdout convention.** All seven attempted Nix children
exited0. Conditional same-source repair ran once after7required records were
observed missing: child886978/310281ms, exact accepted stdout ef044545 and two
complete trace envelopes unchanged. Both output declarations passed; both direct
metadata symlinks and normal registered-root arrow proofs passed. All11accepted
producer hashes then matched. Actual realization child915910 exited0/29547ms,
with all11assessed build starts and sole xkaf copy from cache.nixos.org; exact
rnqj/cvq0 outputs changed from absent-before to present-after. Normal trust/
signatures remain configured; no independent NAR/signature rehash claimed.

Stage1 output-root child925612 exited0/100ms with empty stderr and stdout equal
to the requested root path. My capture incorrectly expected the store output
path, raising ValueError at377. Same-Nix accepted Gc517 existing successful root
protocol confirms root-path stdout, with target identity separately proved by
symlink and normal root row. The final snapshot has the stage1 root pointing to
rnqj and the initrd output root absent. Stage1 normal roots query, initrd output
rooting/proof and generated bytes were not attempted. The outer operation stays
FAILED1/tool95940joined; no successful child is rerun to repair that status.

Actual capture342909ms and supplied approximate native301000ms remain separate
labels; no reconciliation/sum. Utility01a23735-a26d-7102-9c70-807753671e15 /
turn01a23735-a802-76a1-bd05-b42f9745e637 terminated completed at
2026-12-02T14:49:22.04960852Z; all known work joined. Metadata query warnings
include one invalid-root skip each and two actual stale-auto-link removals by
normal Nix, preserved as incidental effects without an H cleanup command.
Assembly warnings remain raw: static ldd/patchelf diagnostic, missing isci
firmware, optional edid absent, deprecated --replace/110unmatched udev patterns,
and no-add-root warning. They are nonfatal for the actual successful Nix batch;
no runtime meaning or additional fix is inferred.

Scoped consumption `retained-assembly-1.consumption.json`,28684B,SHA256
`654dcbd9f5ea0913acdfe5393f0bea21be89f03af0cc30628e3d2722945f6c7c`,
binds44present/27unattempted expected channels, actual statuses/roots/events/
warnings and precise capture cause. Complete original input/441b/all10assertion
scope remains; old47f5/d3d/e55/60f/5888/9b835 records and actual roots preserved.
No target/root/resource query, producer recheck, decoder or mutation was done
while consuming those retained channels.

**Minimal completion PREP frozen, UNLAUNCHED.** Sufficient finish-only design
was read after architect confirmed no consequential conflict. `root-bytes-1.*`
fixes the stdout convention once for both retained stage1 and new initrd results.
It checks the existing stage1 exact link and normal output root row without
re-registering it; creates only the still-unattempted initrd output root if
absent or verifies exact existing owned root without overwrite. Both metadata
roots stay. A missing/mismatched retained stage1 root or either realized output
stops without recreation/repair/rebuild. Then the unchanged selective generated
script/init-link/packed-byte/SSH-config comparison runs as data only.

Proposal `root-bytes-1.proposal.json`,25406B,SHA256
`12a878c23d32b05cf6a80d276a6576f572b2aaf3568e7326513c7bd1a40f1ae1`,
operation `1b339a4c-f1fb-4fae-98fa-e52dc5ad697f`, contains exact source/argv/cwd/
revision,16absolute input hashes,36fresh channels and at most3serial no-sub/jobs0
normal root commands (2ifinitrd root reused), then the established pipelines.
No eval/repair/plan/assembly/acquisition command exists in this continuation.
Byte/root/capture helpers are namespace-only unchanged, with the corrected
root-path stdout helper and no root mutation helper. Static AST/compile/Bash
syntax, command/phase/protocol/hash/no-clobber checks passed; quick receipt6296B
SHA256 `13181ad5247c8685f77cf6316b8f0c438125586a016b31b1d63fee69514a5125`.

Provisional10–60s cost, launch guards512MiBstore+512MiBtemp+256MiBevidence+
1GiBperfilesystem reserve (2.25GiBifshared),1GiB MemAvailable, streaming decode
only. At60s checkpoint original handle/phase, no silencekill. Fresh lead serial
monitor/admission remains next; no target/root query or byte decoder was run in
PREP. Initrd output is not yet output-rooted; if it is unavailable in that later
operation, stop rather than repeat realization. All quick handles terminal;
source/index/history/guest/lifecycle untouched, runtime holds unchanged.

**1b339 consumed and whole-reader schema defect audited.** The three normal
root commands passed: stage1 query1024353/1418ms, initrd registration1024523/
104ms and initrd query1024597/1447ms, all exit0. Both output symlinks and normal
registered-root arrow rows are now proved; metadata links remain. One successful
selective listing pipeline (zstd1025051/cpio1025052, both0/166ms) recorded exact
init -> rnqj, named12380B script and BusyBox pkill link. Then the unchanged reader
hit KeyError pkillMember at164 before extracting packed script. Its continuation
schema also omitted stage1Member. Copying helper source had not established
schema completeness; both missing bindings and every related direct/alias/nested/
pair/limits/argv/branch lookup were audited together without target reruns.

Failure receipt `root-bytes-1.consumption.json`,16304B,SHA256
`d6495289d7f7d796eb52340a6da2246a9121cb850d6b44dd005cee9c921f7283`,
preserves FAILED1/tool82653joined, actual capture3146ms distinct from supplied
native1001ms. Exact utility01a23748-a470-7133-ae5f-61dbaa60f16e /
turn01a23748-aa20-7f53-a49f-27bcfb96b227 terminated completed at
2026-12-02T15:05:01.218119847Z; all operation work terminal. The normal root
queries recorded2invalid-root skips and1stale-auto-link removal, preserved as
Nix effects without an H cleanup command. No passed root action was repeated.

Complete static reader audit2932B SHA256
`528c022d3cb837ad96aadd82283c117e4d7602da634d5ff5862d947306c09c75`
found exactly pkillMember/stage1Member absent. Corrected contract1473B SHA256
`585b2ec42ab1d4c85b9aa23eecbf33b3c6c5c554815d042d662ad228e87ade3d`
checks all top-level/nested archive/tool/limit/member-argv/pair/retained/capacity
keys together and rejects the original two omissions in one error as well as a
nested pipeline omission. Pure AST/data-only checks executed no capture/target
function. Retained actual script analysis2033B SHA256
`0dcc1c9c9777f9f3787dcb705bdea0c2ae86779270d5ce7493c7926d7d585ea4`
already proved exact actual miww -> realized12380B sole-block/inverse transform,
SSH config and the complete selected listing. Packed payload alone remained.

**Generated-byte proof completed by the admitted known-quick inline tail.**
Lead superseded further PREP/monitor with one exact previously unattempted frozen
root-bytes-1 zstd -> cpio payload extraction. H ran only that pipeline; both
actual children1157027/1157029 exited0 and joined,202ms, empty stderr. Payload
12380B SHA256 `3d97a5e04f3ef51e40fd442f92c1c283938d2daa7cdc5b4f485dcaddaf11053f`
equals the retained actual rnqj script byte for byte. Original8022B miww ->
candidate is exactly the accepted instrumentation-block replacement, and inverse
comparison restores every original byte. Completed init/pkill/script listing
was reused, with no second listing decode. SSH config is unique/unchanged,
SHA256 `732ce0d4d620e6aaff29c04801ed8a2423caeb1c7454f7f38c6dbe8ce6984838`.
Exact cvq0/initrd file13778142B SHA256
`6a14b2f3feba8c57e0c8e8101596f3c4f61ec920b08dae74c53329aa77ddc2d3`
has stable literal regular-file identity across this data-only read.

Compact actual proof `byte-tail-1.byte-checks.json`,3663B,SHA256
`b9ac93c255beb224b65b045da8f149a7ffc5c17187d54468a57b7a002dbb5a00`
links exact argv/status/payload and all reused evidence. No new proposal/monitor
operation was created. Unlaunched byte-only-1 ignored draft inputs/captures remain
unused/preserved after the simplification; no cleanup. No rootquery/registration,
metadata/eval/repair/plan/realization/acquisition, script execution or guest was
repeated. All original failures remain failures separately; both output and
metadata roots/source441b/all10assertions remain intact. Byte proof preserves
command/order/shell flags/SSH and settled marker/pkill/status transform, but
runtime branch/PID/startticks/signal/listener cause remains unresolved. Current
execution is complete with all owned work joined and capacity available for
lead disposition; no full fixture/squashfs/guest or next action follows.

**Next allocated H capture PREP: original runner binding resolved; exact image
is the first material input gap.** Lead accepted the full original-image/rooted-
initrd brief. H read only the retained original MAIN launch/case records and
actual owning wrappers/config, then made one finite named-host/runtime local
assessment. Accepted cvq/root/byte facts were not rechecked; no Nix query,
remote/cache request, acquisition, build or runner/guest execution occurred.

MAIN job143219522457 lines280–319 names/builds vikk0q06 and86vyl test-runner
producers and4h61 native-local. Local exact .drv data binds vikk -> wymq inner
wrapper and86vyl -> `/nix/store/z9xsd1q0p3yzrg9qifws2yni9g7na8xa-test-runner`,
installing test-runner and test-json-runner. This independently binds the original
MAIN outer output despite the name also appearing in older evidence; no olddf7/
c38/source-equality inference was used. Actual installed test-runner text equals
the vikk text attribute; its JSON companion changes only the entry filename.
Original H traceback independently uses2wr runner and8h8 osvm source paths.

Both wrappers force Ruby dhh4p3ap7lwn406rs062sklh78xpf18h-3.4.13, GEM_HOME/PATH
`ihsfjpmqswjqsc8wx4jr6h4w28cfy9zg-test-runner-deps/lib/ruby/gems/3.4.0` and
RUBYLIB2wr runner,8h8 osvm,57bl libosctl ands5fc native-local/lib. The actual
4h61 producer declares s5fc and installs lib/libosctl/native.so; that exact file
is present. It is not Gkzy/ss4x; no G native provisioning dependency is inferred.
These are wrapper/declared-runtime identities, not a historical execve or loaded-
object observation. Runner companion2wr/bin/test-json-runner1888B is the existing
direct JSON interface: mandatory name/description/attempts/expectFailure/tags/
labels/testScripts, optional scriptjobs/resources; TestConfig.build copies JSON.
No wrapper/parser was executed during PREP.

The finite check found exact k66/bzImage readable, cfnh/bin/qemu-kvm executable
(resolving to its own qemu-system-x86_64),2xan/bin/virtiofsd executable, and all
named Ruby/bundle/source/native operands present/readable. These are filesystem
facts, not full runtime closure/trust/retention proof. Original exact
`/nix/store/c7d16apfp6lc7r76rk6d19wvrzy18hqq-squashfs.img` returned ENOENT.
Its cause, current signed-cache/original-runner availability, size/hash/trust
and transfer cost remain unknown. No guest can start from that missing image;
normal original guest0yxb/init and seven targets remain supplied by that exact
image, not host-side full8s0j/r4lh/seven-target realization.

One scoped binding/gap record `runtime-inputs-1.binding-gap.json`,11187B,SHA256
`dbd0f9e26cc56501669071cda000e7c282c20004ee3f47b1cdf8c7c2ece7208c`,
links original records, exact producer/output/wrapper/Ruby/bundle/native and
consumer contract to the actual local assessment. Local facts4258B SHA256
`4d036a9fa111bc84de27fa9c7b3aa774646299fdf4d599a5ff36a0581870cc63`;
wrapper reads3537B SHA256 `4ac9fa85992ff3a829ce5130e1ded53927adfeb468f26c4e86374afa5a181c29`;
runtime reads2927B SHA256 `0fbf9bc81151dc66ee1f4e648ba7b49ced3eee6d8e59ba36f33d1e0519b0b828`.
Same material facts sent directly architect530fd429; no duplicate acquisition
or G campaign requested.

The next necessary boundary is exact original c7 metadata/acquisition through
normal signed route if available, otherwise only known MAIN exact-image artifact
route with authenticated size/hash/cost/resource limits. A raw file must stay
outside Nix store with explicit logicalc7/actual identical-file QEMU alias; no
signature/store-import claim or alternate image/kernel/build. Current packet
returns this precise missing input, not an executable capture admission. All10
assertions/timeouts/441b/CI+boot-onlytuple/8192MiBRAM+shm/4CPU4-1-1/one10Gdisk
remain, with fresh short state/socket/provisioning/resource details still needed
before the one serial capture. All quick work joined; current H owner retains
package through the image disposition and later admitted capture/diagnosis.

**Exact original-image collection PREP frozen under lead amendment.** Lead
accepted dbd0f9e and released one combined same-file metadata/guard/hash/stream
proposal, without a separate metadata-only permission cycle. Existing strict
originalMAIN SSH/FILE transport is reused: only root@gh-runner1/id10650 requested
endpoint, remote cwd/, exact literal c7d16 image, normal /run/current-system/sw
Bash/readlink/stat/sha256sum/cat. No other remote object/provider/cache campaign.

New ignored `original-image-1.*` proposes a4GiB source ceiling (policy bound,
not measured image size),8GiB free-space floor (artifact ceiling+4GiBheadroom)
and1GiB MemAvailable floor. Actual local guards run before SSH. Remote script
prints exact source resolution/type/size; absent/unreadable/nonregular/changed
literal identity/zero/oversize stops before hash/transfer. For admitted size,
hash then stable stat precede the sole cat; poststream stat+COMPLETE marker bind
that same file. Local bytecount/SHA256/metadata/SSH0 must all match before the
fresh no-overwrite raw artifact becomes an eligible QEMU media alias. Failure
retains empty/partial/unverified bytes/status, never retries or silently accepts.

Logical original `/nix/store/c7d16apfp6lc7r76rk6d19wvrzy18hqq-squashfs.img`
remains distinct from future actual
`.gems/h-runtime-evidence/ssh-diagnostic-prep/original-image-1.squashfs.img`.
Raw authenticated/hash-bound bytes stay outside Nix store, with no store import,
NAR/signature/root/publication proof. Future launch must explicitly record the
logical source vs actual identical-file alias. No image content/size/hash exists
from this PREP. Old13,776,962B hi67/610ms success proves transport only; it is not
c7 bandwidth/size evidence and is not extrapolated. Provisional planning order
1–10min for<=4GiB remotehash+stream+localhash is unmeasured; at5min report original
handle/phase/known bytes, reassess at10 if active, no quietkill/fixed deadline.

Frozen `original-image-1.proposal.json`,14260B,SHA256
`6a15866d6b15146d3ef428b4b71aa7f011a27f2612d63946c4959bb8c47e77e9`,
operation `5efd0cec-adaf-441d-8084-dd1a1ae42f60`, contains short4argv FILE/Bash
source, exact SSH argv/remote script,6absolute input hashes,7fresh capture paths,
complete guard/partial-effect/clock/alias contracts and installed c6hw3p6/
catalog4ae58 Luna/low/full-access policy. Static AST/Bash syntax, full inputkey
coverage, single SSH client, quoting roundtrip, stream-order guards, no-clobber
and actual prepared printf-byte framing all pass (14remote formats and launcher
hash format); accepted exclusive chr10 JSON writer unchanged. Quickchecks6037B
SHA256 `b969fbb7650da1c6d77541b255bfbbf8a2f9336f3ac5f4cac1119398148f0cdb`.

All quick subprocesses terminal. No remote/cache/Nix query, local imagehash/
decoding/extraction, transfer, root/import/build/guest or source/index/history/
lifecycle action ran. Fresh serial lead monitor/admission is next; H retains
same package through input consumption and later original10capture/diagnosis.
All prior proofs/failures/roots and actual runner binding remain unchanged.

**Reception-bound correction frozen, no launch.** Lead found original-image-1
could write an unbounded cat before EOF checks. Its6a15866d packet/5efd0cec
operation remain unchanged and UNLAUNCHED. New `original-image-2.*` changes only
local reception/error/join handling and fresh namespace/operation: unbuffered
SSH stdout pipe -> bounded64KiB reader -> unbuffered no-clobber file, <=4GiB
persisted, at most1overflow-detection byte consumed and never written. EOF is
required for verification. Overflow/read/write/close/startup failure closes pipe,
SIGTERMs only still-active owned SSH, then waits actual client; no draining,
SIGKILL/retry/quietkill or signal to exited client. Partial bytes/metadata/hash/
errors and unknown joins are explicit. Raw negative SSH signal status is kept
separate from positive wrapper exit (local failure74/external signal128+n/
unknownjoin70). Remote script/SSH argv/strict trust/4GiB source ceiling and
8GiBfree/1GiBmemory/alias contracts remain exact accepted bytes.

Actual prepared receiver/join functions passed8tiny data-only cases: under,
equal,over,interrupted input,short writes,interrupted output,already-exited
client andclose failure; five actual AST status-mapping cases passed. Client
lifecycle is modeled locally, not an SSH launch receipt. AST/Bash checks and
unchanged helper/remote/frame proof bindings pass; no target/image/resource/
remote/Nix operation. Frozen proposal `original-image-2.proposal.json`,15716B,
SHA256 `482725c8346b42c5867698629f152bdbdbf20ce8ebdc8277125bdbadb808ad2d`,
operation `12f32d92-8922-4964-879d-4505fb93f6c9`; capture9853B SHA256
`adce7b8263b14b921f8c04f3f2bb8516b20f520bf800c3e6bf20b8e4c622a1f1`;
quick8130B SHA256 `67c3004ccc516e5bb47cfc1db99498a9995fe5c12e23d24d7b5e2c9e143ba1fe`.
Fresh6inputhashmap/7channels and short4argv source are ready for lead serial
monitor admission, still UNLAUNCHED; all quick work terminal.

No CI/API reads, local evaluation/build/VM, dispatch/rerun/cancel, source changes,
adoption/publication, default integration, deployment or lifecycle action were
performed at package start. H awaits the observer milestone with all owned quick
identity/roster/record commands joined. A concrete failure returns its smallest
source/owner/evidence gap to the lead; no self-granted fix window or runner repair.

## Retained canonical and H source scope

Owner: implementer1. Current source is the published, frozen
`df7fcee24e07a29279ff4962a360a7ab192a5ced`, tree
`8c06019bd6a2080c53c08d63f3a5c6810771be2d`, base
`c02023fb91aca5dcf098b67ebe43861c23d53bde`.
The lead owns run observation; H owns job-specific evidence and host failures.
A/implementer0 owns artifact
admission and consumption; G owns guest runtime and shares H's eventual main
CI selected-test manifest.

## Both actual stock BPF helpers compiled and owner-consumed

Fresh native operation `c5df7fc3-bf31-4ca3-80c2-394290254b22` ran the frozen
two-helper argv once and passed. Source tool 27743 is joined; its execution
wrapper records actual child PID 281817, child/tool exit 0 and **12530ms** measured
around capture opening/Popen/wait. This is not total utility/turn wall time.
All four assessed builds and eleven substitutions occurred exactly; all eleven
tool/header substitutions came from `https://cache.numtide.com`. No kernel or
full compiler source build occurred. Reviewed isolated 5306/tree208374, original
metadata/root expressions and actual drv file hashes remain unchanged and clean.

Owner acceptance is `.gems/h-bpf-evidence/two-helpers-compile-acceptance.json`,
SHA256 `76ce6a661c9cf5aa55768ec4cf5298a63ffea2b81273009fe2432f88f9aa3c7e`.
Actual output NAR hashes match local registered metadata, with exact rgy7/sywv
derivers and normal indirect public output roots:

| Actual output | Actual content NAR hash | NAR bytes | Own output root |
| --- | --- | --- | --- |
| `kcn0aibk40kkani0kwz3l4kgjcjjnm3a-systemd-ebpf-restrict-fs-probe-1` | `sha256-YCS2Ua3pEv9hOgxTa1S8yk73aakSgQ5K1HGw7SKA8NM=` | 30016 | `output-roots/stock-bpf-helpers` |
| `d98h7vjzsgr3hfac0h72s0z22s9qrg4k-systemd-ebpf-socket-bind-libbpf-1` | `sha256-8u4e5qp1sc4M87sw5jDYGNjXyqU3ZKPAizZSYCmN/+g=` | 38832 | `output-roots/stock-bpf-helpers-2` |

Static installed-file inspection found both mode-0555 x86-64 ELF executables.
Restrict-fs is 29512 bytes, SHA256
`3ee66b72c5e333294655ba7f9c1db6ebc1ea3c4217a8f34352fe9f52fd9dc569`,
and embeds an EM_BPF/ET_REL ELF at offset 13128 with stock map/program names.
Its recipe does not install a standalone object. Socket-bind is 21880 bytes,
SHA256 `d731e0fd6043d36f23458591d7e5143845ddb02fe5ba2d2b651ab5d97479da62`,
and points to its actual installed `libexec/socket-bind.bpf.o`: mode 0444,
16080 bytes, EM_BPF/ET_REL, SHA256
`9092e4c9c4024388dd849430955e32d93a6f82fdd6bdab41b64b04943d6a9ed5`,
with expected stock programs/maps. No executable, loader, verifier or BPF program
was run. Compiler warnings about the wrapped BPF target/unused flags and existing
C snprintf truncation, plus nonfatal patchelf wrong-type messages for the
relocatable BPF object, are retained without source or assertion changes.

Actual stdout is 320 bytes (SHA256
`79a1025f4ca3c6eed65b1f12f21d83cc18d70839bc7376f32c88fd7264ae3ae1`);
stderr is 6936 bytes (SHA256
`b6598d611c157dc34e1b0761a32dab378c876273a44b14568aa224f3245e9679`).
**Separate `two-helpers-build.status.json` is absent**, and no replacement raw
status was invented. Original native trace
`rollout-2026-12-02T03-11-00-01a23484-fa6e-7f60-90af-2ed168c5084c.jsonl`
line 34 proves direct Popen child stdout/stderr redirection; line 43 contains
actual printed argv/cwd/child status/timing/PID and tool exit. Clearly labeled
`two-helpers-native-terminal-derived.json` mechanically extracts that authority;
the source tool itself is the wrapper, not direct nix-store. Trace lines 36/43
bind its retained tool handle and completion, and line 53 records native report.

Old 6ef source-unlaunched failure/resolution b83d and protected preparation a9a517
remain unchanged. H is parked after the terminal package report, retaining
findings/followup ownership. No further build/probe/evaluation/cache/review repeat,
VM, source/index/history write, adoption/publication, CI or lifecycle action ran.
Canonical df7 stays unadopted; K's independent work was not inspected or changed.
Compilation does not prove loading/verifier/runtime/H8/retained 26.05 passes,
boot/recovery, deployment or cache publication. Prior scope limits remain.

## Isolated BPF correction and preparation history

Under the lead's isolated source/index/history window, registered worktree
`vpsadminos-h-systemd-bpf` is clean and frozen at
`5306f1b7c2b52883527389544f6d6d203d0ae298`, tree
`208374a920970279b972896511523f4a55f99abd`, base c020. Canonical published
checkout/feature ref remains exact df7/tree 8c060, with identical index, lock and
stash snapshots. No adoption, publication, workflow or VM action occurred.

Only `tests/suite/systemd/ebpf.nix` differs from df7: 2 insertions/8 deletions,
both source directories now `src/bpf`, with their obsolete alternate-directory
branches removed. Exact transformation proof preserves the rest of the file,
including missing-file failures, both stock programs/header/flags, generated
outputs/skeletons, loaders and every assertion. Nix parsing, Nixfmt and whitespace
checks passed. All seven normal pre-commit and commit-message runs passed in the
retained declared shell, including Nixfmt/RuboCop/kernel-entry checks where
applicable; inherited advisory message warnings remain.

Logical ownership is the host port: the failing declarations were introduced
by pre-base `f70932fa91`, while host-port `f6bb67ab` selects the changed primary
nixpkgs 26.11 input. Its highest real version was v2, so the folded compatibility
repair advances v3 with truthful development history. The independent pre-port
JSON-resource bugfix remains a separate coherent seventh commit.

| Reviewed old commit | Isolated successor | Disposition |
| --- | --- | --- |
| `f6bb67ab7bb314bd876d0e0dcefdf7d94b319e8b` | `96d4db18952e23c8923d35248f5abf9d669ca2ad` | Host port v3, only intended path delta and message/history |
| `8608454e874a67ae40aad18b9a101c9c5c105ed0` | `b485992c2c32a4e513cf239fff5a85b1b84094f9` | Exact patch/message/author/committer/dates |
| `da47dd6fcb3d6bb88f7b68f0b74abe141876c75c` | `ba6fe4ba680d7945bec1ee60ba6d7032bdde0d45` | Exact successor |
| `0a1d653d33509a260425a520275d0df5dab5c003` | `5a0440ca05af9cdf4104c5f6a2db802c39e39281` | Exact successor |
| `953db9f511dc3bfd5173a0f910231d9f57909e81` | `7390ad765ab27fbeea5f4eee23f17b9c3c3e85db` | Exact successor |
| `249be77bf7bbfae5ff56bc49d0d66aba66158d38` | `55d48d155279605a6ced043b6ed683e7a55ad685` | Exact successor |
| `df7fcee24e07a29279ff4962a360a7ab192a5ced` | `5306f1b7c2b52883527389544f6d6d203d0ae298` | Independent resource fix, exact successor |

Before edits, the isolated checkout reproduced exact reviewed df7 objects/tree.
Every resulting replay tree differs from its old tree only in the same fixture
file; every other tree entry/mode and the final lock are identical. All old
objects/refs and common stash are preserved, with additional dated exact backup
`2026-12-01-vpsadminos-nixpkgs-2611-h-systemd-bpf-df7-backup-20261202`.
No migrations, fixup residue, obsolete iteration or repeated pin stream was
introduced. History reconstruction/hooks took 45572ms. The initial worktree
post-checkout hook rejected a missing trust signature; actual checkout/registration
effects were reconciled and normal private Overcommit install/sign completed.
The original checkout was never switched or reset.

Final-source receipt in the **isolated** `.gems/h-bpf-evidence/final-source.json`
has SHA256 `607edaccce3e134f7fc85eb4cb348b3a8006ce5b5aa91856592402aac9f6b38e`.
Its sibling `final.diff`, `range-diff.txt`, `final-series.txt` and
`history-hooks.log` retain source/history/hook evidence.

One bounded, IFD-disabled metadata evaluation (0 / 7138ms) exposes only the two
verbatim owning helper bindings from the immutable committed file, checking its
whole-file hash and exact slice hash. This does not evaluate a test machine or
replace a producer. Primary nixpkgs remains `3fdd4fc...`, stock source cd7:

| Actual helper | drv | output |
| --- | --- | --- |
| Restrict-fs | `/nix/store/rgy7jj6x4qhw8ff14cha0yiwrricmcr9-systemd-ebpf-restrict-fs-probe-1.drv` | `/nix/store/kcn0aibk40kkani0kwz3l4kgjcjjnm3a-systemd-ebpf-restrict-fs-probe-1` |
| Socket-bind | `/nix/store/sywvbmi0jyk0p10cw8zci9ppjr1gdq45-systemd-ebpf-socket-bind-libbpf-1.drv` | `/nix/store/d98h7vjzsgr3hfac0h72s0z22s9qrg4k-systemd-ebpf-socket-bind-libbpf-1` |

One narrow dry plan (0 / 638ms) assesses exactly those two compiles plus unchanged
`hbrrcji2...`/`n449cn6...` writeText C derivations, which match CI's emitted C
producer identities. It advertises 11 compiler/tool/header substitutions,
reported 0.0KiB download/1.4GiB unpacked; this is not independently metered wire
traffic. No kernel/full compiler source build is planned. Two nonrecursive actual
leaf derivation records retain input/build-phase metadata.

The prepared compile argv uses only those two drvs with ordinary indirect output
roots, one job/one core, empty builders, fallback false, IFD false and required
signatures. Expected 2–10 minutes including tool substitutions; stop any build
outside the exact four or fetch outside the exact eleven, new compiler/interface
failure, missing prerequisite or unassessed cold chain. Actual capacity is a
launch-time observation. Affected review `fbf04666` completed all four lanes,
full seven-commit history, documentation and extraction fidelity with no findings
or migrations; lead accepted it. At this preparation checkpoint both helper
builds were unexecuted; their later admitted results are recorded above. No
verifier/load/runtime, H8 or retained 26.05 pass is inferred.

Complete review/compile proposal
`correction-and-compile-proposal.json` SHA256
`d4fd515b19dbbcd36374d471d0798ef8e83d60dce5a92c63813df72399212c24`
binds exact argv/cwd/logs/roots/source/input/cost/stops and evidence hashes.
All owned history/metadata/plan commands are joined; H retains findings and
two-helper followup ownership. No additional product documentation is useful for
this path-only correction beyond the truthful port message and existing code.

The first native compile operation `6ef2d746-b4b2-45d7-ac69-a3868702db2c`
terminated **incomplete / source unlaunched / elapsed 0**: its first derivation
guard found rgy7 absent. No compile exit, log or PID is asserted. H's bounded
recovery found both exact drv files absent and no metadata roots; cause remains
unknown, without a GC claim. Existing source/extraction/input receipts were intact.

Lead-authorized normal `nix-instantiate` reconstruction passed 0 / 2920ms,
source tool 43732 joined. Only the original expression's metadata result was
replaced by the two actual derivation values, with exact drv/output assertions;
its immutable source, verbatim recipes, primary overlay and other guards stayed
identical. Original expression hash `4df3f0ba...` is unchanged; exposed-root
expression hash is
`36083e57fab4d5f745683288887c9af20193e392da3c3482deeccc4736b2945f`.
Both recreated nonrecursive derivation records exactly equal the accepted input
records. Normal public indirect metadata roots now protect:

- `output-roots/stock-bpf-derivations` → exact rgy7 drv, actual 3754-byte file,
  SHA256 `29856bcf061ea35cd5baa8ae55228b1bdae9f5912d6527b5e08543a5691aac7a`.
- `output-roots/stock-bpf-derivations-2` → exact sywv drv, actual 3529-byte file,
  SHA256 `e6d71fdb2aacd2ee035f23cc878ed87d39a0e9a98869ee4600f30fbba71884e3`.

The root query and normal public auto registrations both resolve those own
symlinks. During that recovery no helper output was realized or rooted. Exact proposed build/log/output
namespace is still absent/clear and writable; original d4fd build argv is
unchanged. Fresh 02:07:06 UTC observation found 61252710400 bytes available memory
and 121815035904 bytes available store/tmp/worktree filesystem, passing the
2GiB/4GiB guard. This is an observation, with a fresh watcher check still required
at launch. No dry plan, acquisition, NAR or broader graph check was repeated.

`two-helpers-prelaunch-recovery.json` SHA256
`a9a517f24d3b71f0e7f0718133589654de15f6310e4f281c9e94a14e47771a44`
retains the unchanged failed-operation authority, before state, exposed-result
delta, actual raw instantiation/root captures, identical restored records,
source/namespace/capacity observations and same exact build proposal. Source
5306/tree208374 remains clean/frozen; accepted review remains its original scope.
No build, new watcher, source/index/history write or runtime claim follows.

## df7 main CI: stock BPF fixture prebuild failure

Exact [run 46765567798, attempt 1](https://github.com/vpsfreecz/vpsadminos/actions/runs/46765567798/attempts/1),
workflow 162100852, is terminal FAILURE per lead observer
`9f2387b9-7ab8-41dd-9b91-e8cb9a2c6e7c`. One completed attempt-jobs read,
one artifact inventory, two job logs and the sole 638660-byte artifact were
captured. No repeated inventory, workflow retry or local candidate log read ran.
Build/cache job 143065228343 succeeded. Test job 143099366179 first failed at
step 5, **Run tests**, during global preparation, before runtime scheduling.

Both failures belong to unchanged `tests/suite/systemd/ebpf.nix` helpers:

| Helper drv / output prefix | Required stock source files | Actual result |
| --- | --- | --- |
| `36kb4yvnhq5rii2fzf5p4s3a32fxjb2h` / `bhdvcm047gv6bz0071251vgrif2mjhpv` restrict-fs probe | `src/core/bpf/{restrict-fs,restrict_fs}/restrict-fs.bpf.c` | Presence check failed, exit 1, before compiler invocation |
| `4x1ys95zdpa91bhd9hl797a7y8h93jgq` / `c6q8288c08gris21rm3jq7zgyj0bhcqj` socket-bind helper | `src/core/bpf/{socket-bind,socket_bind}/socket-bind.bpf.c`, then `socket-bind-api.bpf.h` | Source presence check failed, exit 1; header/compile not reached |

Both diagnostics name `/nix/store/cd7m9q6a5xg08vs9ppq2fxfniyplrw4j-source`.
The artifact build log records successful substitution of that source from
`cache.nixos.org` at line 294; first missing-file diagnostics are lines
54863/54869, terminal leaf failures 55225/55238. Dependent
`80xhv...-os-test-systemd-ebpf.json` and `1v1v...-os-test-prebuild.json` failures,
then step 7's “No completed test results”, are consequences. No production
runtime/assertion defect, source-cache transport failure or recurrence of the
earlier `modules.cer` failure is established.

The one shared derived manifest
`.gems/h-runtime-evidence/46765567798-actual-manifest.json`, SHA256
`065f8c93dbde2ee0923791368b8492bd16c60addfd23ff253114d1729dbfd205`,
contains all **319 unique selected scripts / 112 preparation requests**, exact
arguments/configuration and individual status flags. It is extracted from the
actual logs, not a successfully built preparation/result manifest. Every case
below is selected and preparation-requested, with **0 started, 0 completed,
0 passed, 0 failed**; each is blocked before runtime:

| Required case | Actual status |
| --- | --- |
| `upgrade/impermanence-from-2abbe3cc1c10@v1` | Selected; prebuild blocked |
| `upgrade/impermanence-from-2abbe3cc1c10@v2` | Selected; prebuild blocked |
| `system/boot/runit` | Selected; prebuild blocked |
| `system/boot/stage-2` | Selected; prebuild blocked |
| `system/switch-to-configuration` | Selected; prebuild blocked |
| `system/install` | Selected; prebuild blocked |
| `system/install-zfs` | Selected; prebuild blocked |
| `zfs/boot-modes` | Selected; prebuild blocked |
| `dist-config/nixos-persistence-upgrade#upgrade-26.05` | Selected; prebuild blocked |
| `dist-config/nixos-persistence-upgrade#fresh-26.05` | Selected; prebuild blocked |

The runner's source places `Executor.run` inside successful `Prebuild.open`;
the uploaded test log contains only selection. Neither a runtime-start marker
nor per-case VM logs/results exists in the uploaded artifact. CI used the exact
df7 source `/nix/store/5jpvxspqsr7mw3v280p4vkg1mpgg2c4j-source`, runner
`2wrpgx8zcn24l2dps2g323kpskyxijys`, stable primary nixpkgs `3fdd4fc...`,
empty `VPSADMINOS_CONFIG`, and **`tests/test-configs/ci.nix`**. Its conditional
autoload-readiness/mirror settings remain part of the proof; this is not a
no-test-config native run. Preparation selected max-jobs 11. No per-H8 host
drv/output/protection identity can be assigned from the failed batch.

Lead permitted one non-realizing source-scalar check after retained source and
both failed leaf derivations were found absent locally. It passed 0 / 6430ms,
source tool 37524 joined, with immutable df7, original test package overlay,
IFD disabled, max-jobs 0, empty builders and fallback false. It independently
ties `pkgs.systemd.src` to **exact observed cd7**, source producer
`/nix/store/dlzdfsfh03in6b528wzmghb1d9cbszy4-source.drv`, systemd **262.2**,
URL `https://github.com/systemd/systemd/archive/refs/tags/v262.2.tar.gz`, recursive
hash `sha256-BNL7ah1mtw4G94Sbuj9RL7/XDliI3lZFi0XBeQcMtqg=`. Direct raw
JSON/stderr/status are retained as `46765567798-stock-source-metadata.*`.
This closes source-output binding through the unchanged owning declarations;
it does not export/replay all failed leaf inputs or supply the source contents.

**Exact source-layout gap is now resolved.** A's source-only acquisition and
consumption passed, receipt SHA256
`9fb1d6ba1c84e650f808260150d4e89aff36cc8f7537c07d230dd288e1828289`.
The actual 105797800-byte source NAR matches recursive BNL hash above and is
retained at A's normal public indirect root. H checked that receipt hash and
reused its acquisition/NAR/signature/protection evidence without repetition.

H then read only both real programs, the socket-bind header and upstream build
definition. All four obsolete hyphen/underscore directories under
`src/core/bpf` are absent. Actual required files are:

| Actual path in cd7 | Bytes | SHA256 |
| --- | --- | --- |
| `src/bpf/restrict-fs.bpf.c` | 2740 | `0674d7a0e740bd4f347aaa96a942c416872735965d9b426e23dcb9b00b2bfe4c` |
| `src/bpf/socket-bind.bpf.c` | 3598 | `689f5adaff6f8586ddc8492062b0660a65aa2eb439f9e20ff09f30373e473aef` |
| `src/bpf/socket-bind-api.bpf.h` | 2232 | `f6af61e501630dd706ef9baf55647e75c3aae1998af772edf29783ecb6e29298` |

`src/bpf/meson.build` lines 347/355 register these same programs under
`BPF_FRAMEWORK`, without the vmlinux-header dependencies of adjacent BTF-specific
programs. Lines 390/395 generate ordinary BPF objects/skeletons. Restrict-fs
still exports `restrict_filesystems` at `lsm/file_open` and map `cgroup_hash`;
socket-bind exports `sd_bind4`/`sd_bind6`, maps `sd_bind_allow`/`sd_bind_deny`,
and the consumed rule fields/max-rules 128. These match the fixture's directly
consumed identifiers. No removal or mismatch in those identifiers was found.
This establishes an obsolete lookup-path cause; it does not prove complete API,
compiler/loader/verifier compatibility or runtime success. General upstream
Meson uses gnu17/config.h while the standalone fixture uses gnu11/minimal
includes; no compilation or new compiler failure was observed.

Derived `46765567798-stock-source-layout.json`, SHA256
`d54fd1228b172f930c58c69dc1f3a6085b378b0e9cc2adde6a7fba5f30befd6c`,
binds actual paths/bytes/hashes/build definitions and consumed interfaces to
A's retained source receipt. The smallest proposed correction is local to
`tests/suite/systemd/ebpf.nix`: resolve both source directories to verified
`${pkgs.systemd.src}/src/bpf` for the current pin, retaining the same stock
program/header, local skeleton/output names, loaders and every runtime assertion.
Architect settles the obsolete fallback disposition and any consequential
change; no new resolver/framework or substitute program is needed. After an
authorized correction/review and bounded leaf-graph assessment, the next proof
is only both actual helper builds, not the global 112-case prebuild or VMs.
No edit/evaluation/build/retry ran here. Source window remains closed; H retains
correction/findings ownership pending the architect/lead release. The accepted
CI manifest/counts remain unchanged at zero runtime executions.

Separately, actual `make OUTPUT=ci-toplevel toplevel` succeeded:
`np7sbwigvs2474npviaygmbrmff56fkd` drv →
`/nix/store/kl78kbif991l2aswhx3vh5c3435in4zj-vpsadminos-system-vpsadminos-26.11.git.df7fcee`.
The exact output was among 38 paths copied to
`ssh://push@cache.int.vpsadminos.org`; cache and branch-profile steps succeeded,
with no generation number emitted. This differs in scope from the ordinary
host/local test host; no local NAR/signature/root or VM/boot proof is inferred.

Owner receipt `.gems/h-runtime-evidence/46765567798-failure-receipt.json`, SHA256
`6a71e2eb233f4f803167228b720cf0e939447da7e707377ff5d9292ffb734d11`,
binds both full leaf paths, exact expected files, source metadata, consequences,
separate successful cache host, shared manifest and raw hashes. Original ZIP
SHA256 `dd7dd8fb188fb0810296c1e1fcda7e93c8443eec7b57282ea7ac893042154591`
matches its API digest. All download/source-metadata commands are joined;
no build/eval matrix/source/index/history change or VM ran. Accepted RTNL,
earlier unit/smoke and artifact receipts retain their original scope and limits.

## Historical 249 source publication; exclusive source window released

Under the lead's exclusive source window, the clean original feature checkout
adopted exact reviewed 249 using detach, expected-old `update-ref`, then ordinary
branch switch. Normal private hooks ran in the retained immutable declared tool
shell, without bypass. Adoption exited 0 (5135ms); the one SSH push exited 0
(6989ms), using `--porcelain`, exact
`--force-with-lease=refs/heads/2026-12-01-vpsadminos-nixpkgs-2611:b3d52862ef22e8f1cc2971fd55ae76cd7d04180a`
and `origin HEAD:refs/heads/2026-12-01-vpsadminos-nixpkgs-2611`.
Fresh SSH remote equality proves exact 249; `HEAD`/`staging` still equal c020.
No source edit, history rework, default-branch integration or check repeat occurred.

Final original HEAD/tree match the reviewed topic; tracked and staged status are
clean. Final index SHA256 is
`6946374fe3d0e090a369bffc59e6f5e0c6c33e6b297f2df9443e6cc067766ea5`;
lock SHA256 remains `a127b098...`. All 359726 original ignored entries were
preserved: modes/sizes/symlinks/stat identities compared, with matching content
hashes for the 349 regular files whose metadata changed. Existing stash,
exact b3 backup and isolated 249 topic refs remain unchanged; evidence, roots
and tooling remain in place. All owned commands are joined. The exclusive
original source/index window is **RELEASED**; A's changed-head dependency proof
is the next separately owned step.

One bounded branch inventory found these push runs, all attempt 1/exact 249:

| Workflow | Workflow ID | Run | Snapshot |
| --- | --- | --- | --- |
| Main CI | 162100852 | [46745303558](https://github.com/vpsfreecz/vpsadminos/actions/runs/46745303558) | queued |
| RSpec | 256961877 | [46745302559](https://github.com/vpsfreecz/vpsadminos/actions/runs/46745302559) | in progress |
| Images | 163131325 | [46745303141](https://github.com/vpsfreecz/vpsadminos/actions/runs/46745303141) | queued |
| Livepatch qualification | 418457006 | [46745302492](https://github.com/vpsfreecz/vpsadminos/actions/runs/46745302492) | pending |
| RuboCop | 163773839 | [46745302717](https://github.com/vpsfreecz/vpsadminos/actions/runs/46745302717) | completed/success |

Only unfinished superseded same-feature b3 livepatch run 46701850985 was
cancelled: one API request returned HTTP 202. This proves accepted cancellation,
not an observed remote terminal. Completed b3 receipts and all current-head runs
were retained. Lead registers CI observation; H has started no watcher or loop.

Authoritative original-checkout `.gems/h-publication-evidence/publication.json`
SHA256 `27110689c7c353b6c8b88713ea4b39e6ed3902b61463d2f919f58db0bc03422e`
binds exact argv/status/raw captures, remote refs, local/index/preservation and
single CI inventory/cancellation evidence. Earlier b3/c38 artifacts and tests
keep their actual source/input scope. H8 remains zero runtime passes; no 249
VM/boot/cache/artifact equivalence or release qualification is inferred.

## Reviewed isolated correction; real RTNL verification passed

Lead released the sufficient correction brief. Isolated topic
`2026-12-01-vpsadminos-nixpkgs-2611-h-aggregation`, worktree
`worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-h-aggregation`, is clean
at **`249be77bf7bbfae5ff56bc49d0d66aba66158d38`**, tree
`f710cb5fbeeef5efffa7d831f9230fca0f2d7e88`, base `c02023fb...`. The identical
source is now adopted and published as recorded above; no VM result is claimed.
Exact b3 is retained at local ref
`2026-12-01-vpsadminos-nixpkgs-2611-h-aggregation-b3-backup`.

Lead accepted reviewer0's completed four-lane affected review of exact 249/tree
f710, assignment `820c011c-4c12-46b9-9df5-c0c4545b70ed`, with no Blocking,
Important or Advisory findings. Conclusions remain in [review.md](review.md).
Both source trees, indexes and history stay frozen; previous quick proofs are
retained without repetition.

The final b3-to-topic source delta has five mode-100644 files in the four owning
groups: `os/modules/nixos-modules.nix`, small `system/boot/kernel.nix` wrapper,
`os/packages/kmod/aggregator.nix`, and adjacent `tests/{default.nix,test.py}`.
The wrapper reuses the actual upstream module with only its lexical aggregator
substituted; the local expression records exact upstream provenance. No global
package/guest override, kernel/config/signing/fixture/pin/workflow change exists.
Lasting rationale and certificate failure semantics are beside the implementation;
execution state and dependency limitations stay here rather than in product docs.

Quick proof passed once: actual upstream option type/default/apply/name/list
assertions through the wrapper, plus eight controlled-depmod cases covering
legacy/complete/missing-sidecar/dangling-base/orphan-sidecar/readonly/no-modules/
inconsistent-version behavior, exact certificate byte/order and immutable inputs.
Dry plan contained three script/check derivations and no fetches. Actual check
exit 0 / 4918ms produced
`/nix/store/28zz67bw747k1sr9v9bngrikh7x55086-kernel-module-aggregation-tests`,
drv `81bmsn1g2d666dd3vj9w105g286cad08`. This is synthetic depmod proof, not real
module indexing. Final source hashes equal the tested bytes; no repeat was run.

Normal hooked reconstruction took 37836ms. H is now
`f6bb67ab7bb314bd876d0e0dcefdf7d94b319e8b` (v2), preserving its author/date
and adding truthful aggregation rationale/history. All five successor patches
are byte-identical to their old patches, with exact messages, authors,
committers and dates preserved. Every replay tree differs from its old tree
only by the same five correction paths; final tree equals the frozen intended
b3-plus-correction tree. All six pre-commit and commit-message runs passed
normally with private Overcommit hooks and immutable-base declared tooling.
Advisory message-width warnings are retained; no hook bypass occurred.
No fixup residue or migrations remain. At that isolated-history handoff,
original b3 HEAD/tree/clean status,
index SHA256 `6544405b...` and lock SHA256 `a127b098...` are unchanged; common
stash is unchanged and no owned command remains active.

Detailed evidence in the **isolated topic's** ignored
`.gems/h-aggregation-evidence/`: `synthetic-tests-status.json`,
`history-before.json`, `history-result.json`, `history-hooks.log` and
`final-source.json`. These retain complete six-member mapping, source hashes,
raw modes/blobs, expected tree and before/after original-state proof.

The real RTNL join was separately admitted after prerequisite availability;
its completed result is recorded below. Retained graph `085f1086...` maps the
CI-logged kernel dev `pyk2...`
to producer `qg212...` and kernel output `k66...`, source archive `cmm7...`
for Linux commit `51d3bf4...`. Its recipe uses config `64g4...`, actual config
SHA256 `459bc4ae6eee433f113637fb2fee53f18e6520ae518ab6ba11b2d10cb9e3f41f`,
with MODULE_SIG/ALL/SHA512 and original signing-key selection retained.
This binds the logged fixture build's dev output, not every unexported old
`jli3...` input. At the initial local read, kernel output was present while dev
`pyk2...` and CI-emitted fixture `mw716...` were absent. Subsequent independent
cache and dev acquisition results below supersede that dev observation.
H supplied A the full CI-emitted `s83lv...`/`mw716...` names and exact uploaded
artifact/log bindings directly (confirmed message
`302847eb-eae0-4bdb-b8f7-ac4a89b88067`). There is no existing H receipt showing
publication of that fixture to a cache; the separate CI-toplevel copy does not
establish it.

The first cache batch failed on fixture `mw716...`; dev status was initially
undetermined because the batch aborted. A then made independent bounded reads:
dev was available, ZFS `m6ra...` unavailable in the checked OS cache. Receipts
`a8466dc5...` / `ec231963...` retain that exact scope; no global cache or GC-cause
claim follows. A's accepted dev-only operation `61d96498-...` passed 0 / 5300ms,
source tool 19146 joined. Its consumption receipt SHA256
`9e8ff45b1fbbbb47a27f7c1efab9dea01e50f0167e6abebe7f1d407941195eac`
binds actual dev NAR `sha256-FFAJBy31aibnxfKtJFe9QoKGDHe0FneOEU6vLu1/uJQ=`,
284184960 bytes, registered `output-roots/h249-kernel-dev`, closed 69-path graph
942709984 NAR bytes and matching advertised references/signatures. H reuses it;
no acquisition, cache query or content-hash check was repeated.

Retained graph `085f1086...` proves ZFS producer `5i3hv...` is exactly the owning
`config/kernel.nix` builtin branch: `buildCommand = "mkdir -p $out\n"`, no
source/native/library inputs, original b3yx stdenv. Canonical node SHA256 is
`6338a2ebb900e09bc42746bb5f4ad8f5dfc92e9082a3ad5bb3b3a10c7138eb37`.
Rebuilding this same asserted producer is a tiny normal assembly, not replacing
real ZFS modules with a stub or omitting the selected package.

The direct `rtnl-join.nix` proposal reconstructs the original fixture using
existing linux/packages helpers and original builtin/post-config selection,
then the exact original ZFS package and reviewed factory249 join. Metadata
compares emitted s83/mw716 before execution. Native metadata/dryplan/build argv,
log prefixes, output-root prefix, cost/stop and acceptance remain in isolated
`.gems/h-aggregation-evidence/rtnl-normal-plan.json`. No driver/helper framework
was added. The original unexecuted path-only proposal remains
`rtnl-cached-output-proposal.nix` for historical scope.

First native metadata operation `a72c8120-5fa8-4aa3-94f5-2200056c9342` failed
1 / 5800ms, source tool 40544 joined, at `Original test-scope gnumake changed`.
No dryplan, fixture, join or VM followed. The requested metadata JSON/log/status
files were absent when H inspected them. Original tool-trace details delivered
by lead are retained explicitly as reported trace in
`rtnl-first-failure-reported-trace.json`; these are not claimed as saved native
captures. Registered old expression `3051892a...` and plan `b7b569f3...` bytes are
preserved under `rtnl-first-metadata-{expression.nix,plan.json}`.

The wrong expected make path `mplc...` had been inferred from kernel-dev helper
references, which do not establish the fixture's explicit native input. The
owning RTNL config function's `pkgs` parameter shadows outer testFn `pkgs`
(`tests/suite/rtnl-watchdog.nix:15–28`). A single bounded package-field diagnostic
passed 0 / 3234ms: actual inner host, former outer test, implicit host and host
buildPackages all resolve to drv
`vxpfzvla381m3wfyvr6qak8s98qc9q23-gnumake-4.4.1.drv`, output
`k9pmppn7xcyvnbd4i5n54sgdljc88da9-gnumake-4.4.1`. Thus the causal error was
the unsupported expectation; no current inner-versus-outer output mismatch was
established. The same field-only diagnostic confirmed original ZFS5i3/m6ra and
b3yx stdenv. It evaluated no fixture/kernel/global test and built nothing.
Actual captures are `rtnl-make-scope-diagnostic.{json,log,status.json}`.

The private expression now uses the original nested host-module `pkgs.gnumake`
and asserts both proven vxpf drv and k9pm output; the unused outer-test import
is removed. All kernel/dev/config/Linux/source wg4/ZFS checks remain, with no
assertion relaxation. New expression SHA256 is
`bc506b39599bd32e2ac3f6fe0cb030eb9b380153951a75d2e38fbdd72c400244`;
new plan SHA256 is
`c069a1c7507818bea6265b468d54afdc7000d53e27142b4df22b1017017fc964`.
Exact private delta is `rtnl-make-scope-correction.diff`; corrected syntax parses.
Reviewed product source, indexes, history and A's accepted prerequisite are
unchanged. No old command or unchanged synthetic check was repeated.

Corrected metadata operation `4b8cb472-2f46-436d-b15d-9e380015fc3c` passed 0,
source tool 98240 joined. Reconstructed fixture drv `s83lv...` and output
`mw716...` both exactly match CI emission; all retained kernel/dev/config/source/
make/ZFS identities pass. Its 1200ms native elapsed is reported, not an
independently instrumented wall duration. The saved JSON/log/status were manually
transcribed by the watcher, rather than raw direct captures. The JSON contained
one malformed 31-character stdenv hash. Original tool trace line 36 establishes
canonical `b3yx80389pp7i2f7qpl0yiqgxhj8saj3`; every other JSON field is equal.
Those transcribed files remain unmodified. Clearly labeled derived extraction/
reconciliation is `rtnl-metadata-trace-reconciliation.json`, with exact source
trace/line/provenance; no Nix operation was repeated to reconcile this.

Dryplan `229e6871-b265-454c-aea1-364300c7b003` passed 0 / reported 1200ms,
source tool 36193 joined: only original `5i3hv...` placeholder, `s83lv...` fixture
and corrected `x75g6vhyxa3al3zrzs564ir9fdvmgphi-linux-6.12.120-modules.drv`
→ `/nix/store/f76p77irsqdbpbv5d1v40jv8hsc3raqz-linux-6.12.120-modules`.
The sole fetch is `7khbsa289gk8s400vnhad04xwgpza2c5-libelf-0.8.13`, 240.1KiB
unpacked, the original small module-build dependency. No kernel/compiler
derivation is planned. All three requested dryplan files are absent; authority
is the delivered native terminal/tool trace, not reconstructed saved channels.

Required pre-build observations are complete inline. Seven exact retained input
roots have local registered-NAR baselines; accepted A dev-content proof is reused
without rehashing its dependency closure. Small config/C/Makefile hashes, original
and isolated clean source/index/lock snapshots and untouched expression/plan
hashes are retained in `rtnl-prebuild.json` (SHA256 `e6e6b6e4...`). Observed memory
available was 61,448,409,088 bytes and store/tmp free 139,486,728,192 bytes, with
64 affinity CPUs: ample for the conservative 2GiB memory/disk allowance. These
are observations, not reservations or enforced caps. The own output-root prefix
is prepared and unused.

`rtnl-build-ready.json` SHA256
`282c1bb872d1379384e93d90074793f970a02638ab378c1e45407ea88bf3d908`
retains the unchanged direct build argv from plan c069, exact expected outputs,
baseline/reconciliation references, raw-log requirement and stopping conditions.

Actual build operation `a67da2b8-3ebd-4c62-9bcd-e343d724f201` passed exit 0,
source tool 44880 launched once and joined. Actual stdout/stderr files exist
and contain exactly the three assessed builders plus the sole libelf fetch,
from `https://cache.numtide.com`; no kernel/full compiler was built. Raw stdout
SHA256 `f2f312c947255e19f69e537559308b41dd537b40733bd4d4053b12742fc61227`,
stderr `4ba0b13b325b5b2d8fe3d2c6177b270fa0c59df41a36b9833a5555cc38693f78`.
The original raw status is preserved (SHA256 `49dd5e14...`): it has a trailing
literal newline escape after its JSON body and reports 21208ms despite its
three listed tool intervals summing to 16.20749901 seconds. Owner consumption
parses the body explicitly and retains both timings separately; neither is
presented as independently measured full wall duration. This capture limitation
does not replace the authoritative native terminal exit 0.

Owner acceptance passed inline, with no build/eval/dryplan/synthetic/acquisition
repeat. All three exact outputs/derivers are normally registered and protected
by the own indirect public roots `output-roots/rtnl-real{,-1,-2}`. Actual root
content hashes match registered NAR metadata:

| Output | Actual content NAR hash | NAR bytes |
| --- | --- | --- |
| `mw716...` RTNL fixture | `sha256-DC7V1RDAY8OyRlu0IEOg55nDgzeFfWcLcUfRwYPz3xQ=` | 392696 |
| `m6ra...` original builtin-ZFS placeholder | `sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=` | 96 |
| `f76p77irsqdbpbv5d1v40jv8hsc3raqz-linux-6.12.120-modules` corrected join | `sha256-qkXLi4rL+LMaFky91fRct/RpLWTfTqnXCt+FENculOY=` | 5187624 |

The join used actual native
`/nix/store/jm3d441gnpa4s4zs5yk331sr3ca7dm3h-kmod-31/bin/depmod` and contains
both `modules.dep` entry `extra/rtnl_fixture.ko:` and its binary index. The
391736-byte fixture module is the same inode and byte content in fixture and
join, SHA256 `c7bee88389e676bb31fd8460810a3637e95a865d5306a3d634dfb4bf04d980f6`.
All 4901 kernel modules and one fixture module resolve to their retained
producer trees. No `modules.cer` entry, dangling bundle or module sidecar was
invented. Actual content NARs of all seven retained input roots match the
pre-build registered baselines; original config/C/Makefile bytes also match.
Original b3 and isolated 249 HEAD/tree/status/index/lock snapshots and private
expression bc506/plan c069 are unchanged. No owned command remains active.

Authoritative isolated `rtnl-acceptance.json` SHA256
`7e75833b8a0b84ae8cef1da3be68f6bf971a8b967f4a24f634d717c68f0bb475`
retains full output metadata/roots/index/bytes/input/source proof, with
`rtnl-hash-results.json`, output path-info and actual join derivation metadata.
Local acceptance initially looked for `postBuild` under env; Nix schema 3
stores it under `structuredAttrs`. That lookup was corrected before the NAR
phase, with no source or build repetition. Raw-channel/status provenance and
timing limits remain in `rtnl-build-owner-consumption.json`.

The bounded correction/real-index deliverable is accepted by the lead;
H retains followup ownership. Host8 awaits actual final-source CI results and
required test-closure admission. Matching fixture drv/output does not establish
historical module bytes or every old-jli input. No VM, boot, cache publication,
deployment or lifecycle claim follows from the real join proof.
No full test JSON, global prebuild, boot/VM or H8 acceptance follows from quick
fixtures or history equivalence. H retains correction/review followup ownership.

## Historical b3 source and CI binding

Lead accepted K's affected review without findings and published the clean b3
successor. Relative to c38, only the K-owned livepatch producer, its eval and
preparation-patch fixture changed. Root lock remains SHA256 `a127b098...`;
existing H proofs retain their actual source/input scope. The local read-only
identity receipt is `.gems/h-runtime-evidence/b3-source-binding.json`. No heavy
metadata aggregate, native runtime check or source mutation was performed.

Historical b3 main CI is
[46701851305](https://github.com/vpsfreecz/vpsadminos/actions/runs/46701851305),
workflow 162100852, attempt 1; sole observer operation
`6932706b-a630-4cd7-915c-56618962940d`, delivered terminal FAILURE. The permitted
completed-job inventory supersedes the earlier queued snapshot: build/cache job
[142837250555](https://github.com/vpsfreecz/vpsadminos/actions/runs/46701851305/job/142837250555)
passed; test job 142870633032 failed during global prebuild, before VM execution.
H retrieved completed logs and the one artifact once, without another observer
or status loop. New RSpec run 46701851053 is
observed separately by root operation `c26c6813-1dc4-4757-8cdf-77c2c78a8229`;
no b3 RSpec outcome is inferred from the historical c38 pass below.

Lead's observer terminally confirmed superseded c38 main CI cancelled under
post-push policy. H did not query its old active status. Current host8 remains
**0 passed, 0 runtime failures, 8 selected but blocked before execution**. H's
single actual manifest and current CI-host/cache receipt below are shared with
G/A/R through the lead. Earlier
c38 host `fprx...` / `mj27...` paths are historical and are not final b3 artifacts.

## Completed main-CI failure and next correction

The first failed job is **Run test suite**, 142870633032, step **Run tests**
(18:33:10–19:22:26 UTC). Its actual command is `./test-runner.sh test
--test-config tests/test-configs/ci.nix --state-dir
/ci/os-test-runner-109335108-46701851305-1 -f --jobs auto -t ci --prebuild`,
with empty `VPSADMINOS_CONFIG`, no pattern and stop-on-failure false. Native
preparation used runner `6sg8car06y69ck7f6np0fnq2r2sv6bls`, source snapshot
`/nix/store/iq5vg1abcrg7dawy53n0kahiwsn1yc73-source`, the same snapshot's
`ci.nix`, mode `testBatch`, and preparation max-jobs 11.

Actual first failing derivation is
`/nix/store/jli3kiqxp6a3n6dpsc0kk487b9if9blz-linux-6.12.120-modules.drv`,
output `/nix/store/i10zjpg8igii0a91mi44s0378ndx98x9-linux-6.12.120-modules`:
`cp: cannot stat .../lib/modules/6.12.120/modules.cer: No such file or directory`,
builder exit 1. Its downstream failures are modules-shrunk `hpdvi...`, host
`k3ax...` → `cxsx...`, `rtnl-watchdog` JSON `pp8w...` and aggregate prebuild
`mnd6...`. The later **Evaluate test results** failure reports no completed
results and is consequential. Interleaved autoconf broken-pipe messages are
not the reported failing builder cause.

This is a demonstrated package-interface incompatibility, rather than a cache
miss or a failed VM assertion. Exact nixpkgs 3fdd's
`pkgs/os-specific/linux/kmod/aggregator.nix:43–49` unconditionally copies and
merges `modules.cer` when the joined module directory is writable. Upstream
kernel `common-flags.nix`/`build.nix` produce kmodigest certificates. Our custom
`manual-config.nix` retains its existing `modules_install` interface without
that new certificate producer. The RTNL test adds an external fixture, creating
the merge boundary; the existing fixture only installs `rtnl_fixture.ko`.
Actual logs bind fixture `s83lv...` → `mw716...` and its build against kernel
dev `/nix/store/pyk2l23qkdw68w4zymyg9ryfk8a63kij-linux-6.12.120-dev`.
Complete evaluated inputs/config of failed `jli3...` were not exported; source
composition is not presented as a complete derivation-input attestation.

A's retained graph comparison establishes a different default-candidate
boundary: no `jli3...` node or RTNL fixture. Its existing `ljrs...` → `wprq...`
join uses kernel `qg212...` → `k66...` and ZFS `5i3hv...` → `m6ra...`.
`wprq.../lib/modules/6.12.120` is a read-only 0555 symlink to the kernel tree;
both lack `modules.cer`, so that existing join skips the writable merge branch.
A's remaining `48gh...` shrink copies existing `wprq...` through `si4096...`,
which has no certificate operation; it does not rebuild either join. Recovery
retains/substitutes that cut boundary with max-jobs 0. This distinguishes the
known failure structurally; exact CI kernel/config equality remains unproved.
A's separate missing-output availability issue is not assigned this cause.

Architect's sufficient brief is saved in [design.md](design.md), section
“H correction: custom-kernel module aggregation”; H read it in full. Lead
subsequently released the isolated implementation reported above. The selected host-only wrapper imports actual
upstream `kernel.nix` with arguments preserved and changes only its lexical
`pkgs.aggregateModules` to a local factory. Source boundary is the upstream entry
in `nixos-modules.nix`, local `system/boot/kernel.nix`, local
`os/packages/kmod/aggregator.nix` and focused tests beside that expression. No
global overlay or duplicate-option apply override is selected.

Retain upstream join/name/list/type, readonly/version/no-modules and depmod
semantics. A base certificate entry (`-e` or `-L`) keeps the existing merge order
and required-sidecar failures, including dangling base entries. No base and no
module sidecars means legacy depmod-only, without creating a certificate;
sidecars without a base must fail clearly. Inspect only the joined tree and
preserve present/broken certificate data, module bytes and immutable inputs.
Kernel/config/signing/key/ABI/producer changes and RTNL exclusions are outside
this correction.

The brief requires focused controlled-depmod fixtures for legacy/complete/
missing-sidecar/dangling-base/orphan-sidecar behavior with byte/order and input
immutability assertions, retaining readonly/no-modules/version behavior. Then
reconstruct only the real RTNL join from explicitly retained inputs, freeze its
configuration/availability and inspect its plan before real depmod proof. Full
old `jli3...` inputs remain unexported, so disclose that comparison limit. Join
cost should be minutes after prerequisites; stop on kernel/compiler or unknown
cold builds and configuration drift. No global 112-request prebuild repeat or
new launcher layer is selected. Source/check/history/affected-review windows
remain lead-owned; no such execution is granted by the brief. Required host8
runtime acceptance remains outstanding.

Evidence in ignored `.gems/h-runtime-evidence/`:

- `46701851305-actual-manifest.json`, SHA256
  `d050cea6e70fbe661772d8156da11665fee99d18da14530ca6f11df490e28522`:
  319 unique selected scripts, 112 preparation requests, exact arguments,
  selected host8 and retained 26.05 pair, and zero runtime-started/completed cases.
- Artifact 15530535086, `os-test-logs-46701851305-1-native`, ZIP SHA256
  `086217592f4f690383a1634d29e553294ae4d22c107e5968f225e827cc2e50e6`:
  only `test.log` and `prebuild-20261201-3630410-wunqou/build.log`; no result files.
  First certificate error is build.log line 19517, final failed chain 19888–19916.
- Completed raw test/build logs SHA256 respectively
  `d57448800be117798183542f74959e0e0007e759ca3bd5c14dbfe162e9a87876` and
  `1e196516dd58e04ebc8be7a04c8076bcbf78e1e69a63ab1c162c5ca9f931e481`.
  Initial exports returned empty output because gh required its escape-output
  flag; those request receipts remain historical, successful raw exports retained.

`Prebuild.open` yields to `Executor.run` only after successful batch preparation;
that point was never reached. Both retained guest cases
`dist-config/nixos-persistence-upgrade#upgrade-26.05` and `#fresh-26.05` were
selected but unrun, as were all eight host cases. The build job's preceding
guest compatibility/persistence, both disk-reuse and ZFS-parity checks passed;
those are preserved within their actual b3 input scope, not promoted to VM proof.

Successful **CI-toplevel** build emitted
`/nix/store/wypavwfhwlih4zh2ckl649scqg5csy73-vpsadminos-system-vpsadminos-26.11.git.b3d5286.drv`
→ `/nix/store/d1cf0gr6khjgjp2zrz8fcs6cdps8wfw4-vpsadminos-system-vpsadminos-26.11.git.b3d5286`.
Cache copy logged this exact output to `ssh://push@cache.int.vpsadminos.org`;
branch-profile step passed for this session branch, without a generation number.
This is distinct from ordinary `6qdc...` and default test host `pjrd...`; H makes
no new local availability, NAR/signature or test-root-retention claim. Uploaded
test state was removed by the workflow after successful artifact upload.

## Retained ordinary host and candidate dependency receipts

G's completed Images receipt now supersedes its initial progress snapshot:
`.gems/g-runtime/46701850952-guest-coverage-receipt.json`, SHA256
`6e9247b61ea746cc5c8a18ed85a563da97171c98a7c3c97d1010fa9d3c44c5d2`.
H consumed this existing receipt without another API/cache query or log assembly.
Exact b3 ordinary host job 142837247577 passed, 17:22:16–17:24:54 UTC:

- Actual ordinary `make toplevel` derivation:
  `/nix/store/5ijld7lllls9shgkmpc0kh0j7vshsykn-vpsadminos-system-vpsadminos-26.11.git.b3d5286.drv`.
- Actual output:
  `/nix/store/6qdcvi8nxri12iwnz4i5d1k9p2wp1050-vpsadminos-system-vpsadminos-26.11.git.b3d5286`.
- `VPSADMINOS_CONFIG` was empty: stable ordinary host, not `ci-toplevel`.
- Cache-copy step passed, logging this output to
  `ssh://push@cache.int.vpsadminos.org` among 38 copied new paths. Branch profile
  step passed for `2026-12-01-vpsadminos-nixpkgs-2611` and this same output;
  no generation number was emitted.

This establishes remote ordinary-host build and those workflow copy/profile
commands. Source binding is the completed job's exact head and checkout logs,
plus the frozen commit's locally read complete lock graph; it is not a separate
remote input-NAR attestation. G's receipt alone claims no local
NAR/signature/requisites/substitution probe, direct filelock consumption or boot.
A's completed acquisition/consumption evidence below now closes the ordinary
host's local availability boundary; H has not admitted another realization.
No b3 H aggregate or host8 closure-identity query has run: current
ordinary host paths come from CI, while the accepted c38 effective filelock
binding remains historical evidence under unchanged package-source/input scope.

A's existing `.gems/a-evidence/host-b3-consumption.json`, verified by H at SHA256
`97f0647d857155579167fa80f5ec95197891bbb77d4573baf20bf886f00b1b2c`, establishes
successful acquisition and bounded consumption of that exact b3 ordinary host.
One registered host-only `nix copy` used signatures, no fallback, `max-jobs=0`,
empty builders and IFD disabled. Actual child/wrapper exited 0 and joined;
authoritative elapsed 90045ms differs from the native observer's approximate
81000ms, retained separately. No product build occurred.

All 642 runtime paths are locally present. Their metadata matches the cached
NAR sizes/hashes, derivers and reference edges; actual root NAR content hash
matches `sha256-Ywp7oNtdKO7SOZuff87EzMRgbvSAfAesjZ57ncMaCYI=`. This includes
actual root-content hashing, not a full recursive content rehash. A's registered
public `.gems/a-evidence/output-roots/host-b3` preserves the closure. Actual
os-version/security content binds clean b3, primary nixpkgs `3fdd4fc...`, Linux
6.12.120, kernel source `51d3bf4c5324ac7d915770e82bba230dcd67959d` and config
`/nix/store/64g4r4ifh9i5jc4fh50b344iqwfnrrhd-linux-config-6.12.120`.

Python filelock 4.2.4 is absent from this runtime graph; Ruby filelock 1.1.1 is
present. This is not new Python build-input or package-test consumption proof.
No boot, host8 runtime or qualification follows from the copied closure. H read
the existing receipt only, without an API/cache/store probe or repeated A check.
The two-case runner/test-host/template/dynamic-builder metadata export is now
complete in A's sealed receipt below. Product realization and VM execution do
not follow from that export; it is not host8 runtime evidence.

For architect's exact QEMU preparation inquiry, no existing H main-CI/prebuild
receipt yet proves realization or public-cache publication of
`/nix/store/yhhb2kjskpk4qvqbhy91dv7195hlyzpv-qemu-host-cpu-only-for-vm-tests-11.1.2.drv`,
output `/nix/store/cfnhdh3nvhixnx68vqww1ww26l184sii-qemu-host-cpu-only-for-vm-tests-11.1.2`.
The saved b3 initial job inventory has no test/prebuild step. Ordinary-host
copy/consumption evidence does not establish this exact test variant. This is
absent evidence, not a confirmed cache miss or assertion that CI never built it.
No current-status, cache, build or acquisition query was added for that inquiry.

A's sealed `.gems/a-evidence/image-b3-metadata-proof.json` (SHA256
`41d2c7a9701d8651696aa8eac89fa5a54f66c302246ffa1a2535b653a329321c`)
binds all six candidate dependency roots and the complete graph: 6,251
derivations, 40,029 edges, 736 raw inputs, none missing; graph SHA256
`085f1086f27799aad35693415f0775a2c6d44f3a7da7b35d5dd6efe249d875b1`.
The graph-only read passed in 4111ms without source-instantiation replay.
Six A-owned public roots protect the metadata/source. H reuses this supplied
receipt and its previously verified hash, without another query or check.

This is the default x86_64 candidate graph with no test config and absent
`VPSADMINOS_CONFIG`, rather than the main CI's `ci.nix` graph. Both candidate
JSONs share the existing 24GiB RAM / 4 CPU / 10GiB disk test machine:

- Host drv `/nix/store/qymzhbh4ymak18qh2935cw206svrdvxq-vpsadminos-system-vpsadminos-26.11.git.b3d5286.drv`,
  output `/nix/store/pjrd7gm8db1q12glb80ghcg9pq1hjp84-vpsadminos-system-vpsadminos-26.11.git.b3d5286`.
- Squashfs `/nix/store/68zr7rp30c19zgak4ymjq6msj7sg6k99-squashfs.img`,
  initrd `/nix/store/wh4i75n7sclckkl25w8bcfm751d6xw2l-initrd/initrd`,
  kernel `/nix/store/k66dmiln5cr22lxfcdpbq0fdgbqv4jzw-linux-6.12.120/bzImage`.
- Exact QEMU `yhhb...` drv / `cfnh...` output above, and
  `/nix/store/2xanwh5xdsjvhzq951s6ahwcf8zkhidm-virtiofsd-1.14.0`.

This test host differs from the accepted ordinary `6qdc...` host. The immutable
source snapshot `/nix/store/aka51n7y8517q409wpl58nz35fglvia6-source` and forwarded
b3 marker bind the copied-source graphs. Entire copied template locks equal G's
accepted graph with self revision b3. The copy follows the existing helper's
copy/mode/marker transformation; faithful local path reconstruction establishes
its own metadata, not observed eventual runtime derivation equality. Complete
runner, copied-template, dynamic-builder and raw-input identities remain in A's
receipt and [A-artifacts.md](A-artifacts.md).

The six-root dry plan passed (1716ms): 366 builds / 324 fetches, reported
9.1MiB download / 1.1GiB unpacked. Its only assessed heavy source compilation
is QEMU, with no cold Linux/compiler/Nix-functional/Ruby-runtime chain. A's
QEMU-only preflight `.gems/a-evidence/qemu-b3-preflight.json` (SHA256
`72f45f5d9e9cbd418b8315f7a5aa0991adb6bdc871a5c6646a8e2f6db9774e9f`)
narrows that to two builds (QEMU and a tiny script), 134 fetches, reported
4.8KiB / 768.4MiB unpacked; neither dry plan realizes a product.

Lead accepted A's completed QEMU preparation receipt,
`.gems/a-evidence/qemu-b3-consumption.json`, supplied SHA256
`2d3da6c5fe3083e5ebef10917ba09677e5de4c86b963b0f67b72bff5a2a8f630`.
Operation `88250889-2609-416b-9568-5ae4689c3d79` exited 0 at child and wrapper,
973663ms, source tool 94698 joined and all owned work accounted. The one-job,
four-core operation built only the two assessed derivations; source b3, tree
c5ffde12 and lock a127b098 remained unchanged. This closes the previously pending
local QEMU result without another H build, cache query or version check.

Actual `yhhb...` drv produced exact `cfnh...` output, protected by A's registered
public `.gems/a-evidence/output-roots/qemu-b3`. Actual root-content NAR hash is
`sha256-JlryYvDI3mCkUTX5zOuVarWDOhSe7JFRkGQH4cnbJWw=`, 413430048 bytes.
The closed, present runtime graph has 113 paths and 897921112 NAR bytes. A's
absolute `cfnh.../bin/qemu-system-x86_64 --version` passed, exit 0 / 110ms,
reporting 11.1.2; both accepted selected JSONs still reference exact `cfnh...`.
H read this one existing receipt only. This proves local QEMU preparation,
not main-CI realization or cache publication, VM/boot/image acceptance, Python
filelock consumption or admission of the remaining test dependencies.

Lead subsequently accepted A's four-root artifact consumption, supplied receipt
`.gems/a-evidence/image-b3-four-root-consumption.json`, SHA256
`3d6569072a85966a655d6c5bec30c0554eefe5bc64b4a5790075937ab01ae76b`.
This supersedes the earlier unexecuted four-root proposal. Operation
`720a9226-a692-4858-8cec-c2b274d21521` exited 0 at child and wrapper, script
411544ms (native approximate interval 390000ms retained separately), source
tool 44530 joined. All 252 actual builds were classified. Exact b3/tree/lock
and graph `085f1086...` remain bound to the accepted six-root metadata.

Actual outputs and derivers match the four selected roots: runner
`r6bld...` → `s1gx...`, copied plain template `cg6cq...` → `1d034...`, copied
impermanent template `4dvvj...` → `wmr6...`, and local builder `5av8a...` →
`wflwp...`. All four actual content NARs match metadata, four public roots are
registered, and the 627-path / 2235747728-NAR-byte runtime graph is closed and
present. Complete immutable identities remain in A's receipt rather than being
reconstructed by H.

Actual plain/impermanent archive SHA256s are respectively
`4bcda3a0ebd0711257c565b6fd00453a8e8a8e8780cc6bfa7dd5a236cc7fa9aa` and
`f1801c0bd8416c24601ac1bb35c34290f67dd417b751205eb78214af70b9724d`.
Their complete ten-node locks equal accepted b3 metadata with self b3;
registration matches all 565/575 closed archived store paths. A checked
layout, init, post-boot commands, absent-only configuration and persistence;
bounded runner bytes match immutable `aka51...`, and the builder is actual
x86_64/NixOS 27.05.e713 with its init checked. No runner/VM/setup/switch/boot/test
or cache publication follows from these content checks. Faithful local
copied-path products still do not establish eventual guest temporary-path or
derivation equality. H consumed this one receipt without repeating A's checks.

The two JSON roots `88jx...` → `siw90...` / `4x1...` → `g78l...` and shared
test host `qymz...` → `pjrd...`, squashfs `6yhq...` → `68zr...`, initrd
`ks6...` → `wh4...` remain unrealized in this receipt. Existing graph/prior
cache answers/local-presence evidence identifies 32 assessed assemblies and
seven previously advertised outputs missing locally; this is not a new dry
plan or cache result. A's frozen two-phase proposal (substitution-only seven
outputs, then two protected JSON assemblies) is reported but unexecuted and
requires fresh lead monitor admission. Ordinary `6qdc...` is not this test
host. G's serial two-case VM release/resources and actual consumer binding
remain separate. Host8 remains blocked after actual CI selection on package
compatibility correction and runtime results
and test-closure admission; A retains artifact preparation and diagnosis.

Detector job 142840843046 passed with an actually empty `Detected images:` list.
The event's c38 predecessor was not an ancestor, so its effective merge-base was
`8e53c81a018235186ec0fff4226cf058217a204c`. Image test job 142841010032 was
skipped and artifacts were empty: candidate images remain 0/2 runtime covered.
G owns those gaps. H's eight main-CI VM cases remain 0/8 runtime passed after
actual selection and prebuild failure, independently of this host artifact build.

## Current proof and dependency

**Accepted c38 H21 native CI unit proof passes under Ruby 3.4.13.** That proof
is scoped to the unchanged actor/spec and actual c38 environment below. Current
b3 main CI selected all eight host cases, then failed global package preparation
before runtime. The single emitted manifest is retained above.

The host package remains executing/blocked on main CI test selection/results
and any required CI-configured test-closure admission. The ordinary b3 host
closure is now acquired and consumed in A's bounded scope above; this does not
admit all test hosts or establish a runtime pass. There is no host8 selection gap;
all eight were actually selected. Diagnosis/fix admission precedes any affected
retry; no native fallback or duplicate matrix is released by an overall red run.

| Source-registered host case | Required behavior | Actual runtime evidence |
| --- | --- | --- |
| `upgrade/impermanence-from-2abbe3cc1c10@v1` | Immutable old writer, live run/root/payload continuity, repair/reload/new-writer state and cleanup on cgroup v1 | Selected; blocked before runtime |
| `upgrade/impermanence-from-2abbe3cc1c10@v2` | Same transition on cgroup v2 | Selected; blocked before runtime |
| `system/boot/runit` | Service run/finish/check/control PATH and environment | Selected; blocked before runtime |
| `system/boot/stage-2` | Boot records, uptime semantics, wtmp and no console modprobe errors | Selected; blocked before runtime |
| `system/switch-to-configuration` | Actual scripted-initrd SSH startup/cleanup, rejected pre-switch nonmutation and arguments, existing service/module behavior, nftables directory/rules/deletion-state reload and stop/start | Selected; blocked before runtime |
| `system/install` | Fresh ext4 install/boot, selected kernel, pool initialization, container payload, rebuild and selected-generation reboot/autostart | Selected; blocked before runtime |
| `system/install-zfs` | Existing installer with real ZFS root, retained rootpool bodies and the same persistent payload/rebuild/reboot assertions | Selected; blocked before runtime |
| `zfs/boot-modes` | Selected default kernel, builtin/external module-provider resolution and ZFS clone/rollback/send-receive payload integrity and cleanup | Selected; blocked before runtime |

All eight are registered in `tests/all-tests.nix` and tagged `ci`. The upgrade
instances are explicitly `v1`/`v2`; exact emitted script names are in the shared
actual manifest. The upgrade source is immutable
`2abbe3cc1c102a4b39022d3f73ef4a432ad4d616`. It preserves the running kernel
and host boot ID across userspace switching; it does not prove a candidate
kernel boot followed by an old installed-generation rollback.

## Historical c38 selection and current evidence route

Historical exact c38 main run: [46649553698](https://github.com/vpsfreecz/vpsadminos/actions/runs/46649553698),
workflow 162100852, attempt 1. Sole run-level observer operation:
`078dbe38-5d4a-4f90-b2d0-77c7f5a1d788`, owned by lead/runtime-ci; superseded
and cancelled as recorded above. The evidence route remains applicable to the
current b3 job, without transferring old execution results.
One bounded initial job/artifact inventory is retained under the worktree's
ignored `.gems/h-runtime-evidence/`:

- `main-jobs-initial.json`: build job
  [142649744640](https://github.com/vpsfreecz/vpsadminos/actions/runs/46649553698/job/142649744640),
  matching c38 head, queued, no steps or completed logs.
- `main-artifacts-initial.json`: zero artifacts in that snapshot.

After the lead's runtime observer reported a state change at 14:12:37 UTC, H
made the one permitted job inventory, `main-jobs-progress1.json`. It still has
only build job 142649744640, matching exact c38, now in progress. Completed
successful steps are checkout, container image repository module, real guest
compatibility/generated flakes, squashfs wiring, NixOS persistent activation
and NixOS disk reuse (the last completed at 14:13:08 UTC). Host disk reuse is
in progress; ZFS parity, branch selection, `ci-toplevel` closure build, cache
copy and profile generation are pending. The job is not complete, so H did
not request its log, another artifact inventory or another status snapshot.
These step statuses do not establish host8 execution, emitted artifact paths
or cache consumption. G receives this same saved progress inventory.

The frozen workflow source predicts automatic push defaults: whole suite `ci`,
tag `ci`, no pattern or example filter, `--jobs auto`, `--prebuild`, fresh disks,
and `--test-config tests/test-configs/ci.nix`. The stable feature branch sets
`VPSADMINOS_CONFIG` to empty; `tests/make-test.nix` treats empty as null. These
are source-derived defaults, not an emitted execution manifest.

CI config enables `livepatchAutoloadReadiness`, plus Docker/Podman mirror
settings. `tests/make-test.nix` injects the readiness module into ordinary host
fixtures. Its gate applies only when livepatching, load-on-boot and a nonempty
configured stack are present; it appends boot-readiness assertions without
selecting another kernel or removing H assertions. CI runtime evidence must
retain this configuration identity. It is not silently described as the native
no-test-config, one-job command.

The runner prints `The following test scripts will be run:` before preparation;
prebuild writes `selection.json` and a JSON selection line in `build.log`.
Completed run logs contain per-script/test success/failure and final counts.
Workflow headers print source/tree, suite/pattern/config and kernel catalog.
Full test logs upload on failure/cancellation or focused/special suite runs;
ordinary successful push CI instead publishes per-test tails to its summary.
H extracted the single actual b3 main manifest above for G/A/R reuse. Completed
failed-job evidence was read promptly without waiting
for unrelated jobs, without duplicating overall run monitoring.

Machine/preparation artifact paths and runner source snapshots must come from
actual CI evidence. The runner captures a source path and revision/dirty identity;
these and CI-configured test artifacts are not assumed equal to clean-flake
standalone H metadata paths. Selected names or drvPath evaluation alone do not
prove runtime execution.

## Completed RSpec proof

Lead accepted the bounded inspection of completed
[run 46649553640](https://github.com/vpsfreecz/vpsadminos/actions/runs/46649553640),
workflow 256961877, attempt 1,
[job 142649744489](https://github.com/vpsfreecz/vpsadminos/actions/runs/46649553640/job/142649744489).
The job API and checkout log bind it to c38 and success. No test was rerun.

The actual source script invokes current activation and restrict-dirs specs
alongside `test-runner/spec` through `nix develop .#test-runner`. Log lines
3565–3566 explicitly report `Configuration`, **21 examples**, 0.04713 seconds,
at `os/modules/system/activation/switch_to_configuration_spec.rb:8`. The combined
batch reports **409 examples, 0 failures**, 18.66 seconds, seed 7178, and the
test-runner suite summary passes in 34 seconds.

Ruby evidence is concrete: the job builds
`/nix/store/3645kmjrz4ra2lfvcvm1z3bjis698gwy-ruby-3.4.13.drv`; line 1549 logs
`/nix/store/dhh4p3ap7lwn406rs062sklh78xpf18h-ruby-3.4.13/bin/ruby` executing
the native extension setup. Both declared shells use the same
`pkgs.ruby_vpsadminos`; the nested test-runner environment
`/nix/store/9x67i0iglgn04hdngh3mz6vss9x947j3-test-runner-env.drv` is logged.
No per-H-test `ruby --version` line is printed. The source command, actual
environment and explicit H21 profile together establish current Ruby 3.4.13
native CI unit coverage, not merely a workflow title.

Raw evidence: `rspec-jobs.json`, `rspec-completed-job.log` (SHA256
`d2fc2c9e71b95e95598c00158c6c15e307a1afa7a282cba0f08ec391c9671c5a`),
`rspec-H-coverage.json`, `rspec-H-excerpts.txt` in the same ignored directory.
The raw completed log was captured with gh's required escape-sequence option;
displayed excerpts were sanitized. There is no booted OS/host8 or cache
publication claim from this native unit job. Earlier cached Ruby 3.4.12 quick
evidence remains historical within its own scope.

## Artifact dependency and limits

Accepted c38 A evidence closes the three **nonhost** artifact build/consumption
requirements at c38: both primary archives and the persistence artifact passed,
Nix/wrapper exit 0, authoritative elapsed 241818ms. H read the existing receipt
and verified SHA256
`f524bbc66943af696193a820070053e89fcf9a1cf1ea31f4b3d8fe13c5fa14cb`
for `.gems/a-evidence/artifact-consumption.json`; no build, query or consumption
check was repeated. [A-artifacts.md](A-artifacts.md) retains complete identities,
graph, actual archived bytes, comparison results, output roots and effects.

- Plain `/nix/store/7j027q5bz2z1j1hkv3msajc6cb6lz6cq-tarball`, archive SHA256
  `3ed8018120b4972dac4f30912d6b3c3e27087358a672e0649fab16f4a1c4fdf0`.
- Impermanent `/nix/store/fp4rlpv0qxllkc2wlbbxchdvyppbq39j-tarball`, SHA256
  `6011caca202258cc317bdc2d15f202549dd09128c1f3b5e6afb62ad5769ea6c1`.
- Persistence `/nix/store/6akg6fmlb19x9zq5gnyi66xhbjrn4zxh-nixos-container-persistence`:
  actual local build, 543 PASS lines, 30 shell fault-double invocations across
  ten layouts each for 25.11/26.05/unstable, and 73 true evaluation assertions.

Both entire embedded ten-node locks equal G's accepted c38 graphs. Archive
store roots match all registration paths (565 plain, 575 impermanent), with
actual init/layout and absent-only generated-configuration behavior inspected.
This does not prove a running guest, allocator behavior, host8, ordinary host
closure realization, filelock consumption or qualification. A's optional live
guest requisites query failed without retry; no separate extracted-guest
live-store availability claim is made. Outputs have A-owned public roots.

**Current ordinary b3 host built remotely and its workflow cache/profile steps
passed**, with exact emitted identities above. A's host-only substitution and
bounded local consumption have now passed for all 642 runtime paths; H consumed
only that receipt and has run no probe or host realization. The
expected c38 drv/output below retain only their historical scope. The nonhost
success does not change H's zero-of-eight runtime evidence count. The
earlier four-root admission details remain useful host-dependency history:

A's accepted c38 four-root dry plan passes but admits no local realization:
596 planned builds, 836 fetches, 36.9 MiB download / 4.2 GiB unpacked. The ordinary
host closure has 326 missing derivations, including real Linux 6.12.120,
Ruby 3.4.13 and Nix functional tests. Its exact ordinary root is
`/nix/store/fprxdcdsisc3cccaqsidv9c1bxcnim3a-vpsadminos-system-vpsadminos-26.11.git.c38b7ec.drv`,
output `/nix/store/mj27xf3819bz0c1sxw4hdhiml1a872qj-vpsadminos-system-vpsadminos-26.11.git.c38b7ec`.
Owner A retains `.gems/a-evidence/admission.json`, `roots.json` and the complete
4,712-drv graph, SHA256
`20abf8496895f32545ffc2a1eedb26cc54eabc1197e9332a691cbd8c83a36ca5`.

Main CI builds `ci-toplevel` with additional cache dependencies. Historical
changed-image run 46649553713 targeted ordinary `toplevel`; the later b3
ordinary-host build and acquisition receipts above are the current proof.
A successful CI-toplevel title does not establish that distinct ordinary
artifact. RSpec's remote Ruby build alone also supplies no cache or host proof.

G's first observer-triggered image-job progress inventory is retained at
`.gems/g-runtime/46649553713-attempt1-jobs-progress1.json`: exact c38 ordinary
host build job 142649743632 completed setup/checkout/branch selection and was
building the toplevel. Cache copy/profile were pending. No completed job log,
emitted output store path, cache publication, image detection or image-test
selection was available in that snapshot. H consumed this existing peer receipt
without another API poll; an in-progress build does not admit the artifact.

No uncovered native command is selected before actual main CI selection/results
and artifact admission. Unexpected local Linux compilation or an unrelated cold
chain must stop for owner diagnosis, not become a local port campaign. New
runtime failures are diagnosed before retrying only affected cases. No new
matrix/framework is introduced.

Even eventual successful host8 evidence will not prove an old installed host →
candidate boot → old rollback, backup restoration or site HTTP/PXE/kexec recovery.
ZFS boot-mode provenance checks configured resolver/provider output; it does not
independently identify bytes of an already-loaded module. Installer guest builds
are outside runner prebuild's preparation guarantee. No deployment, integration,
production image publication or lifecycle operation is authorized here.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
