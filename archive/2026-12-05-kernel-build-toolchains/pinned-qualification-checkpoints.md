# Recorded qualification and corrective checkpoints

Historical checkpoints through the temporary A/B corrections. The current
status and next action are in [state.md](state.md). Earlier launch/running
statements below are historical and do not override later terminal results.

# Per-kernel pinned nixpkgs implementation

## Current status

**Published head `b064abcf0387d6f23e3a52fa86f0b036871cf6b1` has completed CI
with failures. D1 is parked on a kpatch interface defect and an actual realization
set outside admission. Narrow A/B corrections and two bounded failed-test
investigations are allocated; no further qualification is released. Session open.**

No default-branch integration, production deployment, cache publication or session
lifecycle action is authorized. The prior retained-tool solution stays parked.

## Exact source and history

- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-05-kernel-build-toolchains/vpsadminos-pinned-nixpkgs`.
- Feature: `2026-12-05-kernel-build-toolchains-pinned-nixpkgs`.
- Base/remote staging at publication: `2681f3ff7f03a18070532bc50b5630d7a5b582fc`.
- A core: `899a619dea6986e493b2f1c36fee43b80c23265d`.
- C CI/retention/docs: `0714bd03c0675b93f481c67516df162ae1fc18c5`.
- B consumers/final local and remote head: `b064abcf0387d6f23e3a52fa86f0b036871cf6b1`.
- Tree: `15e5aff4173586fa1ecb66493a47f690f2b35237`, exactly the accepted fixed
  `af401732f5044abeae73031b581feaf15cce2a40` tree. Three logical commits; no
  repair/WIP residue. Original authors, dates and rationale retained; mandatory
  hooks pass. No database or runtime-state migrations.

I4's isolated reconstruction and strict compare-and-swap are accepted; canonical
Git window is reconciled/released. Source/index were preserved, along with three
untracked bytecode artifacts, ignored `site/` and `.gems`, backup refs and the old
branch. See [history/equivalence evidence](pinned-history-reconstruction.md).

## Packages and acceptance

| Package / deliverable | Owner | Status / next dependency | Evidence |
| --- | --- | --- | --- |
| A core catalogue/resolver/kernel/ZFS | implementer0 | Accepted; logical A includes R1-R3 fixes. | Original 10 snapshot checks and native identities; post-review nine-case batch passes. |
| B selected consumers and development guide | implementer1 | Accepted; logical B includes R4-R5 fixes. | Both-mode native bindings, existing ELF18 and consumer metadata; actual proxy module metadata and declared `make doc` pass. |
| C CI/cache/retention/docs | implementer3 | Accepted; exact C patch retained. | 31 retention checks, real qualification tuples, finite roots/dependency contexts. |
| Independent final review | reviewer0 | Complete on `2681f3..945563`; all five required findings fixed and focused verification accepted. | [Review](pinned-review.md), [original packet](pinned-review-packet.md); no claim of a second full independent review of new SHA. |
| History consolidation | implementer4 | Accepted/released; capacity available. | Exact tree and per-owner blob/mode overlays, original history-only equivalence, backups and hooks in linked record. |
| P publication/CI completion | implementer1 | Exact feature published once; kernel-entry passes, docs dependency failure assessed; CI workflow failed at test suite; OS/cache passed. Original failed-job log read registered; qualification capture failed separately. | `/tmp/kernel-feature-publication-receipt.json`, `/tmp/kernel-feature-CI-attempts.json`, final compact receipt. |
| D1 bounded qualification pilot | implementer0 | PARKED/accepted: six builds and measurements pass; first producer fails, actual-set breach. No continuation. | Final failure assessment6bc74d / exact diff539527 linked below. |

| B absolute-command correction | implementer1 | NEW allocated; three owned paths under accepted design939:end, quick actual-script checks; no staging until lead window. | Original P completed/parked; package owns correction through evidence/review fixes. |
| A boot-mode test correction | implementer0 | Accepted temporary fix2188a076 overb064; required hooks and preservation pass, window released. | Tested source59746; no VM claim; later logicalA fold/affected review. |
| ZFS initial snapshot-view cause/brief | architect0 | ACCEPTED precise unresolved-view boundary and one future 10-minute debug prefix; no runtime check allocated yet. | design1042:end; actual stable/revision, dataset/mountinfo/errno/helper evidence needed, no stream-corruption claim. |
| OpenSUSE device-unit context | implementer4 | ACCEPTED bounded precursor/missing-state evidence; capacity available, no runtime check allocated. | post_mount setnsEINVAL before udev-control stub; actual stub/namespace cause unproved, single-case later observation. |

## Review remediation and verification limits

Overall review risk was high because kernel/module compatibility, host behavior,
source provenance and old-boot recovery are affected. Retained reviewer0 performed
all four lanes directly at saved `gpt-6.1-sol`/xhigh/read-only settings. The narrow
fixes complete existing consumers and preserve the accepted boundary; their
focused checks are reused under the review skill, without another full review.

R1 migrates existing parity/registered test consumers to selected definitions and
native bindings. Deliberately stable-default NFS and fixed 6.12.48 fixtures select
revision 1 explicitly. R2 restores truthful security-evidence Linux provenance:
actual and canonical selected source must be genuine derivations with equal drv
and output identity; local/changed source stays null. R3 forwards both guest
selectors in the three ZFS userspace callers. R4 uses the actual kernel stdenv,
native make and exact compiler flags for the proxy module. R5 reconciles the
existing source-development guide with the deliberate prebuilt-stage refusal.

A's nine native metadata cases pass (164 seconds): provenance/default/nondefault
selection, local/changed-source refusal, parity and seven registered configurations
and test scripts. The private distinct-source revision-2 fixture is deliberately
unmatched metadata only, never a buildable/qualified kernel. B's actual module
metadata and final declared `make doc` pass; MkDocs reports 1.46 seconds. Earlier
fixture-only failures and the bad child FSIZE capture failure remain recorded as
failures; bounded pipe capture replaced that mechanism. No passing cases were
repeated merely to obtain new logs.

These are metadata/site checks. Actual kernel/config/ZFS/compiler/module/kpatch
builds, archive/patch application, generated skeleton/ABI, cache durability and
full runtime qualification remain unproven. D1 imported cache paths and completed the declared source phases. The six-build
batch stopped at external ZFS after external kernel/config success; no complete
module/ABI or built-in qualification result is claimed.

## Publication and CI

I1 pushed the exact feature once over canonical SSH with existing hooks; remote
feature is `b064`, staging stayed `2681f3`. Comparison capture passes. No PR,
force/default write or second dispatch occurred. All attempts below are attempt 1
in `vpsfreecz/vpsadminos`, exact full head `b064`:

| Workflow / ID | Run | Current evidence |
| --- | --- | --- |
| CI / 162100852 | 47575046820 | Terminal failure at test suite; OS/cache job success. Original failed-job log read registered once. |
| Livepatch documentation / 418457005 | 47575046997 | Failed before MkDocs: declared dev-shell rich dependency test. |
| Livepatch qualification / 418457006 | 47575046859 | Failed at release-1 producer capture; cause not present in retained tail/empty original cache log. |
| Kernel entry / 429217690 | 47575106538 | Terminal success. Single manual dispatch. |

Docs job `145846334683` failed while building current OS `python3.13-rich-14.3.3`:
`tests/test_console.py::test_brokenpipeerror`, 1 failed/951 passed/25 skipped.
The workflow, flake.lock and dev-shell file are unchanged from base. MkDocs was
not reached, so there is no site-content failure evidence or strict-site CI pass.
Full first-job log is `/tmp/kernel-feature-doc-job-145846334683.log`, SHA256
`c24a02b9d3a3c5ec642045ab3a1660e7a504dbc8eaddaca134c4283ee29d27f1`.
No blind rerun or dependency repair is authorized by this diagnosis.

Runtime CI starts were rejected before submission, with no registered observer.
I4's bounded shape inquiry found no published correction; no runtime repair is
being pursued. I1 completed one ordinary bounded read. A fresh Luna/low fallback
observed only the two remaining exact runs and returned incomplete with local work
joined. No observer is active now; I1 checks completed failed jobs once before
explicitly parking pending remote outcomes. No competing polling loop.

## D1 plan checkpoint and bounds

The committed Git input is `/nix/store/lxyy6n5c2hmry64qdnmsg48snfjdfjy6-source`,
NAR hash `sha256-EtcOMt4Z+b20awnZZ3r/agveK2WwRjqtjQe1yIVEbKE=`. Native
`self.rev` and both configurations' source revisions equal final `b064`. Both
modes and all six contiguous 6.12.113 producer identities come from that input.

Managed operation `446a038f27204de89caa335cd485ea55`, source session 55964, ended
exit 1 after the native identities, union-plan and derivation-show phases passed.
The Python postprocessor expected full-path keys; Nix 2.34.9 emits a schema-4
wrapper with basename keys. I0 corrected assessment offline using retained JSON;
no native phase was repeated.

Actual plan: 34 proposed builds = 33 non-FOD plus one named kpatch source FOD;
29 cache paths (native rounded summary: 8.0 MiB download/24.3 MiB unpacked).
External kernel is already available according to the native plan. No compiler,
libc/bootstrap, dynamic or unresolved inputs, or trust warning was found. The
original 32-build guard correctly stopped before realization. Lead accepted D's
one-time exception for ONLY the saved exact 33+1 identities and 29 cache paths,
bound to assessment SHA256
`23d7f22c710200367ab32a6d2c1624a53a4d477e336a621999e187bb7f9317f3`.
Generic ceiling remains 32; changed head/roots/set returns to the guard. No
omission, reclassification or phase split evades it.

Source/cache/time/trust and forbidden-build limits in the D1 brief remain.
Initial resources were 236.946 GiB free on the shared store/tmp filesystem and
about 58.6 GiB MemAvailable; refresh before heavy work. I0 froze exact bounded acquisition and resource packets. Lead ran acquisition
ONCE under visible parent fallback (CI utility slot was occupied), source session
19290 terminal exit 2 with all local effects joined. Resource gate and exact cache
metadata passed; cache copy passed in about 1.94 seconds, importing 25 paths.
Cache signature/content verification then stopped exit 2 on four untrusted paths
(the three nghttp2 outputs and gmp-with-cxx development output). Expected 29-path
set was unchanged. Retained logs/receipts are in the D1 temporary directory.
That initial attempt left source-fetch phases and heavy work unrun. I0's bounded diagnosis is accepted: the four already-valid local objects are
ultimate/unsigned, with exact NAR hash/size/reference equality to signed cache
metadata. No corruption is asserted. D confirmed that affected-only native
`store verify --sigs-needed 1 --substituter https://cache.nixos.org/` can supply
missing signature evidence under unchanged trusted keys and normal content
checking. Matching metadata alone
is insufficient. Managed resume `e749a5134e9e4930af023f76e6bdf6c8` then passed exit 0
in 2.285 seconds: native four-path content/signature verification and all
previously unrun declared source phases succeeded. The original exit 2 remains
failed. No passing 25-path verification or copy was repeated. Final resume
receipt records `onlyDeclaredSourceBuilt=true`, `heavyStarted=false`; I0 assessed
actual effects: the named source FOD built in 1.759 seconds, total source phase
2.153 seconds, verified source hash matches and NAR size is 1,487,880 bytes.
Cache metadata totals 8,359,499 compressed/25,431,832 NAR bytes. No exact source
network-byte claim is made; all budgets pass. No signature import, key/trust weakening, store repair, content
replacement or blind recopy/reverify is authorized. Successful imports remain
preserved. I0's immediate resource-gated six-command heavy packet is accepted. Lead
registered native managed operation `9d77c8b937484091a83af8b9b26303e2` ONCE for
`python3 /tmp/kernel-D1-b064-1kgyadrl/heavy.py`, driver SHA256
`9326ae0b92f04efd98cec2a9ef0b997f2650fa3db6eda2ae04f08420e60cf9b4`,
inputs `f83bd963ceb52aba98394f34a2ff2b51a735956c6a70297033f73ddbfd0e8d40`,
acquisition result `84d1bae4c80bdc9648f692c4a750cb619cb69b01fe654481e83237bd34e51b9f`.
Ack verifies native utility thread `01a24863-10e9-7963-9bcb-ecc3913ea24c`, actual
turn receipt `01a24863-18bb-7c73-a59f-eddfb6889b68`, afxy37 package/catalog4ae,
Luna/low/full-access/never policy. Utility launch is running; that acknowledgement
is not proof that a particular build has started or passed. Runtime delivered terminal failure: source tool session 19641 joined exit 1,
about 364 seconds. Native client-policy check and resource gates 0-2 pass; external
kernel passes, external config passes (212.717488 seconds), external ZFS fails
exit 1 after 0.099891 seconds. I0's bounded diagnosis is accepted: the external ZFS derivation object
`dwcbn17cmnvsmbisffjj7kxzd5x0szbn-zfs-kernel-2.3-vpsadminos-6.12.113.drv`
was absent, so its builder never started. Three pending builtin config/ZFS/kernel
drv objects were also absent. Exact-file inspection and one failing-path native
validity read establish the prerequisite failure; disappearance's cause remains
UNKNOWN, with no GC or product-compilation claim. External kernel/config drv
objects and successful exact outputs/outlinks remain available. No known owned
builder remains. Initial remaining deadline assessment was about 28,505 seconds
and continues decreasing; `heavy-start.json` is preserved. No retry or native preflight repeat;
built-in phases, capture and VM row are UNRUN.

Failure evidence: `/tmp/kernel-D1-b064-1kgyadrl/heavy-external-zfs.{stdout,stderr,receipt.json}`;
earlier passing receipts remain. Preserve `heavy-start.json`, all roots and logs.
Lead accepted ordinary offline metadata-only re-instantiation of ONLY the four
missing admitted targets at exact committed b064, followed by standard indirect
metadata roots in the existing D1 output area and exact saved-drv identity checks.
This changes retention, not the selected package/root set. Any identity mismatch
or unavailable existing input stops; no new native plan, acquisition, source
repair, trust/cap change, store/daemon repair, GC or cause hunt. I0's finite recovery plus remaining-four-build packet is accepted. Architect
confirmed standard indirect roots retain metadata without expanding selected
products. Legacy `nix-instantiate --offline` was rejected in a parse-only check.
The supported route applies the exact installed modern offline configuration
delta: connect-timeout=1, download-attempts=0, narinfo-cache-meta-ttl=4294967295,
tarball-ttl=4294967295, substitute=false; existing IFD/build/trust constraints stay.
Parse acceptance establishes options only; actual target/identity/root/validity
results remain pending. This is native offline policy, not OS network isolation.

Lead registered native operation `219a7cc780ec45f09adeaf3d88a06086` ONCE for
`python3 /tmp/kernel-D1-b064-1kgyadrl/resume-heavy.py`, SHA256
`3797fbac59c774a27ddb6ec3ce439cc8c0b9d85f834ae8856dd9ef63b1ee1d61`,
inputs `655826e63a6f084d7c6bebf6ab0f812391b7fef243eca08b57b4cdfc0621b928`,
metadata packet `7f58e721cb0f667ef2a3593f9cf20e89c4e2df3f0acc1961973498559cddc351`.
Original clock SHA `17386a829c4eb390f57f304983a51894e6ad3ee952a8598af419153aaab52815`
is retained, without reset. Native utility thread
`01a24872-c01e-7f50-89eb-bb77667bcb74`, turn receipt
`01a24872-c743-7002-9e7e-671d42644801`, afxy37/catalog4ae/Luna-low/full-access-never
policy are verified. Launch is running; no target or build success is inferred
from registration. Utility alone owns execution and runtime owns outcome delivery.
Resume skips the two successful phases and retains original resource/policy/time
guards. No duplicate command or parallel log poll; capture remains UNRUN.

Runtime then delivered this resume's terminal failure after about 1,650 seconds,
source tool session 27940 joined exit 1. All four exact instantiations and native
validity checks pass, metadata roots retained; resource gates 2-5 pass. External
ZFS, built-in configuration and built-in ZFS commands pass. Built-in kernel
phase stopped after 372.804472 seconds with wrapper reason `native trust/policy
warning`; no retry or follow-on work occurred. Runtime reports source/builds
exited and no other operation-owned active cells/sessions.

I0's retained first-match assessment confirms the wrapper regex matched a
compiler warning, `no previous prototype for xattr_trusted [-Wmissing-prototypes]`,
with `linux>` builder context. This is a guard false positive, not evidence of a
Nix trust/policy failure. I0 completes authoritative builder-quiescence, output
and original-deadline assessment; capture remains held on the separate CI cause.

Progress concern `d1-warning-guard-cost` remains open until the affected kernel
build completes without wrapper-induced interruption. Lead decision: batch the
shared temporary guard correction across heavy/resume/capture diagnostic paths,
verify against saved compiler output and native trust/ignored-policy diagnostics
with a seconds-long offline check, then resume only the built-in kernel under
the original deadline. Preserve actual native trust/policy stops and all five
passing phases/metadata roots; no single-symbol whitelist or guard waiver.
No costly rerun before the retained-evidence/context check and builder effects
are reconciled. Exact evidence is
`/tmp/kernel-D1-b064-1kgyadrl/resume-heavy-builtin-kernel.{stdout,stderr,receipt.json}`.
Preserve the original clock and all passing evidence/roots. Dependent capture/VM
work is stopped; no guard/trust widening, source change or blind build retry.

Heavy driver runs external kernel/config/ZFS then builtin config/ZFS/kernel,
fresh resource gate before each, one job/four cores/offline/no substitution,
one persisted 480-minute deadline including future capture, stop first failure.
Full logs and exact outlinks remain owned. Build output/daemon policy evidence
must be assessed before capture; capture and VM row are still UNRUN.
The CI hold is released: quick checks/review pass, and the diagnosed docs failure
is an unchanged current OS environment gap before MkDocs. Remaining automatic
long CI observations are not an additional D1 prerequisite. Any relevant new
failure still returns to its owner before dependent work proceeds.

A complete authoritative older boot generation/initrd/module tree/owning manager
is still missing. A fresh-boot pilot cannot establish its transition. No
historical/private reconstruction or invented stage binding is authorized.

The immutable nixpkgs source at
`/nix/store/qakjiwj73asprzx1j6zrh44va82qm9nj-source` is held by
`pinned-nixpkgs-source-64ac` here. Its earlier disappearance has unknown cause;
it was restored offline. Preserve this root, the new source/topic and all old
recovery state; old cleanup authorization does not cover them.

## Current phases and next action

- [x] Accepted simpler per-kernel pin design and sufficient implementation briefs
- [x] A/B/C implementation, required docs, quick checks and hooked commits
- [x] Full original committed independent review and R1-R5 focused remediation
- [x] Logical-history consolidation/equivalence and exact feature publication
- [x] Kernel-entry CI and first failed documentation-job diagnosis
- [x] All original CI outcomes and first-failure evidence
- [ ] Narrow A/B corrective commits, affected checks and independent review
- [ ] Bounded ZFS snapshot/OpenSUSE cause disposition
- [ ] Bounded D1 acquisition/build/capture/fresh-boot pilot
- [ ] Older-boot qualification: missing complete authoritative generation
- [ ] Integration/deployment: separate explicit approvals required

Next: receive I0's batched diagnostic-context correction, saved-log check and
exact builder/output/deadline evidence; launch only the affected built-in kernel
if these pass. I1's bounded milestone read reports CI OS/cache job SUCCESS and
test job running; livepatch qualification FAILED at release-1 producer capture.
The full first failed job log has only Nix's last 25 builder lines (orphan-section
warnings and vmlinux finalization), without the cause. Available artifact metadata
contains only the plan, no full failed builder log. No CI/local-warning
equivalence or product root cause is inferred. I1 owns one bounded original
full-log retrieval through existing documented local/configured-cache log
interfaces; no rebuild, guessed endpoint, host query or retry. D1 capture is held
pending that separate cause assessment; kernel completion can proceed independently. I1 completed one bounded exact attempt/jobs
read at this milestone: OS build/cache job and livepatch capture still running,
discovery separately passed, no new completed failed job. P is accepted as parked
again; lead owns the next relevant checkpoint, I1 retains failed-log diagnosis.
No observer or competing polling loop is active. I1 completed one later attempt/jobs read: no new failed job; CI OS/cache
build and qualification capture remain running, discovery passed. P parking is
accepted, with exact IDs and lead ownership for a later relevant checkpoint.
The trust boundary is resolved by native verification under unchanged keys.
Heavy launch requires fresh resource/deadline guards and the same exact selected
identities; capture follows actual output/policy evidence. No passing preflight
or cache-copy phase is repeated for logging.

## Preserved previous approach

The retained-tool implementation is halted. Its branch at
`fb96b56c270f22e7e36ed959cb2a813653e3c8b5` and six dirty R14 files remain
parked and untouched. Historical state and evidence conclusions are preserved in
[retained-tools-state.md](retained-tools-state.md); the prior design and plan are
linked above. Raw artifacts removed by the authorized cleanup are not prerequisites
for the replacement implementation. Four protected failed trees and four dangling
automatic aliases remain documented cleanup limits.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-kernel-build-toolchains/


## Latest diagnostic boundary

The one native public-cache log query for exact failed release-1 producer
`ly9dmg2xbh2ld3s7v1dp3h4aiq6vby5l-lp_612113_1_63e18699eb0e-1.drv`
completed exit 0 in 571 ms, returning an empty 0-byte log. Local daemon had no
original log; GH job output contains only the last 25 builder lines and the run
has only its plan artifact. This supplies no producer root cause. No retry,
alternate cache/host query, rebuild or CI rerun follows automatically. Original
qualification CI remains FAILED and unexplained.

Log operation `08903a641d684a6d963c5ef9087e5ead` froze the newly selected
`/nix/store/l6ppy3ibg36z4hbn3byrdz1mgzf88mg1-dev-workspace-0.2.0` package;
its schema-6 catalog4ae, Luna/low/full-access/never utility dw318 and behavior
match the retained utility policy, verified from its installed catalog/TOML.
Native thread/turn receipts are retained; all source/cells joined. No runtime or
team settings were changed here. The earlier afxy reference in the brief does
not override the actual frozen l6ppy package.

D supplies a bounded clarification for full native log retention in the already
admitted local D1 producer attempt through existing interfaces. A local pass
cannot explain away the original CI failure. The present kernel-only continuation
is independent; producer capture remains held until that diagnostic boundary is
settled. No new product, build count, row, network/source or diagnostic framework
is authorized.


## Kernel-only continuation after guard correction

I0's shared temporary detection correction is accepted: physical native warning
line start after ANSI normalization, builder prefixes preserved, original trust/
ignored-policy/nonzero/resource/deadline stops retained. Saved raw stderr and
original 9326/3797/a190 script bytes are preserved. Offline diagnostic test
passes 51 assertions in 23.589 seconds, including the saved compiler warning,
whole retained stderr, chunk boundaries/ANSI/adjacency, representative native
warning fixtures and actual PIPE runner behavior for compiler/trust/nonzero7.
No native Nix operation ran in that check; it was not repeated for acceptance.
Receipt SHA256: `00860d75b0c24e676ff176f6f295a422f3289063e5f8a0946515cbe6ad9843b9`.

Owner's bounded quiescence assessment combines runtime join, absent exact target
output-lock holders and no D1 daemon worker. Two unrelated build clients are not
claimed idle or modified. Root environment access was denied; no privilege
change or retry. Builtin final out/dev were absent. Five prior phases remain
valid, clock unchanged; about 428.48 minutes remained at packet freeze.

Lead registered `6ec57a9d0159448194d350e4a95c7af8` ONCE for
`python3 /tmp/kernel-D1-b064-1kgyadrl/resume-builtin-kernel.py`, driver SHA256
`d3519d32e9267dfdc3ee3cfb7fe954daaab84e41375154a18e6eeb45bff61e93`,
inputs `c23be0b04a21e99e8ee9f162cfb66fbb027685cf8c0e69247fda392f256387a1`,
shared heavy runner `2eb0b2114ed1b30e34cdcf8a10c0b187e6a52a34f2f540fcec398c368c138a6d`,
detector `32cf9e1837b47d325c55afef984e4ec21f1d2bb6b0c1b0008013ec3f7424d2fc`.
Only exact builtin kernel m29 is realized, after fresh resource gate, with five
passing phases/metadata/client proof reused and the original deadline. Native
thread `01a24895-d610-7e92-b753-d11e199810c8`, turn receipt
`01a24895-df35-7b90-936d-3ce3d4225d49`; fresh installed l6ppy/catalog4ae/schema6/
Luna-low/full-access-never utility verified before start and in acknowledgement.
Launch running is not a build success; runtime owns result delivery, no parallel
log poll or duplicate command. Runtime delivered terminal PASS for this exact continuation: source tool
session 9635 joined exit 0, built-in kernel duration 10,868.466 seconds
(181.14 minutes), `stopped=null`, `nativePolicyWarning=null`; fresh resource gate
passes. Final heavy summary reports all six phases passed, captureStarted=false
and originalFailuresPreserved=true. No extra session, retry or source edit.

Progress response `d1-warning-guard-cost`: resolved by observed successful kernel
completion without wrapper-induced interruption after the shared contextual
guard check; five phases/metadata were reused and clock not reset. I0 now owns
the one retained native-policy/output assessment and required actual ELF/module
measurements before the existing capture packet. Passing builds alone do not
claim those measurements or runtime qualification.

Lead accepted D's existing capture diagnostic route and conditionally released
the separate CI-cause hold after ordinary kernel/native-policy/ELF/module
prerequisites. Use exactly one existing local capture with invocation-local
keep-build-log=true, normal size limits and full raw streams; on first failure
stop/join, read only the named failed admitted drv's full local native log once,
offline/empty substituters/60s within the same clock. Missing/empty/truncated logs
or ignored retention stop. No producer prebuild, logger framework, new source,
CI rerun or extra selected identity. Original unexplained CI failure remains a
readiness gap even if the local attempt passes. See D1 brief around line 867.

Next: I0's required actual output/policy/ELF/module measurements -> finite
existing capture packet within the remaining original deadline. I1 performs one
bounded exact remaining CI attempt/jobs read at this three-hour kernel milestone;
first new failed job evidence returns to its owner, no blind rerun or polling loop. All session lifecycle,
default integration, production deployment and D1 cache-publication limits remain.


## Build evidence acceptance and capture preparation

I0's six-phase retained result/native compiler-policy assessment is accepted.
Actual external ZFS and builtin kernel build/install commands show `-j4` and
selected CC/HOSTCC; serial owned driver, resources and native client proof retain
one job/four cores/offline/no-sub/empty builders/IFDfalse/fallbackfalse/require-sigs.
The corrected guard reports no native policy warning in completed scoped logs.

Required measurement ran ONCE through existing `measure-outputs.py`, source SHA
`4c725bd16cc55428d674d0d69b6d839262a31451a8c527441f85df0cc8efc584`, source
session 31827 joined exit 0 in 5.494 seconds, no stderr. Output evidence SHA256
`a9e606b9f0c7ae00f49cbbec325d045797c3e82a7af2c6c6499895dfdb8800de` binds head
b064 and both actual modes. Lead inspected the supplied evidence: selected config
hashes equal installed .config, generated release is 6.12.113, headers/symvers/
vmlinux/bzImage recorded, ELF64 EXEC x86-64. Notes have no GNU build-ID; none is
claimed. External spl/zfs modules' vermagic matches 6.12.113 SMP preempt mod_unload
modversions; signature fields empty where selected target does not require a
signature. Builtin CONFIG_ZFS=y; both modes enable LIVEPATCH/MODULES/MODVERSIONS.
This is actual build/metadata evidence, not a loaded module/VM result.

About 242 minutes remained at owner assessment (later measurement receipt about
241.42 minutes); original deadline is unchanged. I0 prepares one sufficient
existing committed-head projection/discover/capture/verify packet for the six
admitted producer attrs/identities, full native log retention and first-failed
exact local log read. No measurement/native plan/passing build is repeated.

Latest P milestone read remains: exact CI attempt still running its test-suite
job, OS/cache job passed; no new failed job. P parking accepted. Capture may proceed
within D867 prerequisites and original scope; unexplained qualification CI failure
stays recorded independently, with no green-local waiver. VM row awaits actual
capture and its existing runner/prebuild/resource gates. No production/default/
lifecycle action is authorized.


## Exact six-producer capture registered

I0's sufficient existing-interface capture packet is accepted. Driver
`/tmp/kernel-D1-b064-1kgyadrl/capture.py` SHA256
`d499ee634f03400fcc6786617235c5621b402a742869a38552c97fdd4324b46b`, inputs
`b11bd1c83d2013261239bad763ee13408e8604527eaf91cacedad1f9dc23db21`, prerequisite
assessment `e7f56d1d047a742c0c5f281eef6a4327922d3086f033e90c00cd3c7b666378f4`.
Original deadline unchanged, about 235.83 minutes left at freeze. No producer
prebuild, added target/row or acquisition. The unrun ordinary committed full
projection and source identity check assert saved six drv/out/target/kernel/
config/toolchain identities; discovery selects that exact contiguous set. Fresh
resources precede existing capture, native child retains one job/four cores,
offline/no-sub/empty builders/current trust and keep-build-log=true. Corrected
shared warning guard and full raw streams remain. On first failure dependent
work stops; only naturally completed named admitted drv may have one full local
offline Nix log read (60s within deadline). Capture/mapfile child exit distinctions
remain truthful. Successful exact outputs receive ordinary roots with maxjobs0,
then existing verify runs. No source/CI rerun/custom logging framework.

Lead registered `cf235c06796f466fa58804efb516e425` ONCE for that exact command.
Native utility thread `01a24943-bed1-7e20-9465-ea849de795de`, actual turn receipt
`01a24943-c7bb-7633-a3f1-82d6d7573b12`; l6ppy/catalog4ae/schema6/Luna-low/
full-access-never/dw318 policy matches verified installed policy. Launch running
is not capture success. Runtime owns outcome delivery; no parallel log poll or
duplicate command. I0 owns result/first-error assessment, remaining clock and
one genuine existing VM row's runner/prebuild/resource preparation if capture
passes. Original unexplained qualification CI producer failure stays unwaived;
remaining CI test outcome remains pending at last bounded read. Session open.


## First local producer failure with full diagnostics

Runtime delivered capture operation `cf235c06796f466fa58804efb516e425` terminal
failure, source tool session 72920 joined exit 1, about 3,482 seconds. Full
qualification projection, Git source identity, ordinary discovery and fresh
resource gate each pass. Existing capture stopped exit 1 after 3,478.7196
seconds at the first admitted release-1 producer
`ly9dmg2xbh2ld3s7v1dp3h4aiq6vby5l-lp_612113_1_63e18699eb0e-1.drv`.
The prescribed exact local offline Nix log read passed exit 0. Full evidence is
`/tmp/kernel-D1-b064-1kgyadrl/capture-first-failed-local-log.stdout` and `.stderr`,
plus capture-once raw streams/receipt/failure disposition. Runtime reports no
other active operation cells/sessions, no retry/source edit; later producers,
verification and VM row are UNRUN.

I0 owns one bounded retained-full-log first-true-error/context assessment,
capture/native status distinction, exact builder effects/partial outputs and
remaining original deadline. Do not equate this local failure to CI's cause
merely because its producer matches. No new Nix/eval/plan/log read/build, repair,
source edit or broad investigation is authorized. Any product fix returns to
its logical owner/design and relevant review cycle after lead disposition.
All six earlier builds, measurements, roots, original clock and published b064
remain preserved. I1 performs one bounded remaining exact CI attempt/jobs read
at this milestone, without duplicating I0's local log diagnosis.

Next observable result: precise first producer fault/interface and smallest
bounded affected-owner action or concrete missing evidence. Session remains open;
no default integration, production activation, D1 cache publication or lifecycle
action follows from this failure.


## Remaining CI terminal result and original job log

I1's bounded exact read at 2026-12-06T03:52:14Z validates repo/workflow/run/attempt1/
full b064/feature identities. General CI run 47575046820 is completed FAILURE,
updated 02:50:35Z. OS/cache job 145846335152 passed (4,208 seconds); test-suite
job 145867096705 failed (12,776 seconds), with Run tests failed and Evaluate test
results downstream. No timeout or root cause is inferred from duration. Receipt:
`/tmp/kernel-feature-CI-D1-capture-failure.json`.

Owner prepared one original failed-job log read through ordinary gh API, wrapper
`/tmp/kernel-P-CI-failed-job-log.py` SHA256
`73f9ca3b58f4accdc32a8979ebdabdfc3ab81aed1082d6abbe07bba4078f94a4`,
60 seconds/32MiB stdout+1MiB stderr bounded pipe, no file-size limit or rerun.
Lead registered native operation `a35d7b6e3d584b7aa8ad2dc8d81640ba` ONCE;
thread `01a2497c-a346-7100-94c5-524b6488e360`, native turn receipt
`01a2497c-ab0c-7f51-a314-d6b845bf9a5d`, same validated l6ppy/catalog4ae/schema6/
Luna-low/full-access-never utility. Runtime owns outcome delivery. I1 diagnoses
that original CI log after terminal result; I0 separately owns the local full
producer log. No duplicate investigation, CI poll, rerun or source repair assumed.


## D1 stopped: producer interface defect and admission discrepancy

I0's retained full native log is 86,751,477 bytes/423,349 lines, SHA256
`432d0021779f079dfe16815d7819c413ad29a2c66094262602889216e214beef`.
First real failure around lines 1031–1039 is `ERROR: no changed objects found`:
both original/patched make calls completed but changed_objs was absent. Retained
trace passes selected absolute GCC to kpatch-cc. Its installed compiler matcher
expects anchored basename/hyphen-prefix gcc/clang text, so the absolute `/.../bin/gcc`
does not enter the changed-object tracking branch; final compiler execution still
runs. LD recognition has the same command-text interface. This is a concrete
B-native-plumbing incompatibility, independently established locally; original
CI cause is not certified merely from matching producer identity/tail.

Five earlier phases plus final kernel build and actual measurements remain valid.
All six producer outputs are absent, capture JSON absent/evidence directory empty;
verification and VM row are UNRUN. Native builder exit 1 and capture exit 1/zero
outputs are recorded separately. Wrapper stopped=null/nativePolicyWarning=null.
Runtime join plus exact source/log process absence, target lock evidence and no
D1 daemon worker support owned quiescence. About 172.76 minutes remained at first
failure assessment, original deadline/roots preserved, no reset.

Material operational discrepancy: capture reported 20 native build starts;
12 helper identities are outside the accepted plan.builds34: n4m-bin,
wrap-python-hook, flit-core, installer, pypa-install-hook, pyproject-hooks, wheel,
python-relax-deps-hook, python-build, pypa-build-hook, setuptools, pyelftools.
The wrapper did not stop this before helper realization. Exact selected root/source
assertions do not establish this expanded realization set was admitted. No
reclassification, cap widening or original 33+1 exception covers these effects.
I0 finalizes the exact set diff/partial states from saved evidence only.

Lead stopped ALL D1 continuation on both blockers. No retry, fresh native plan,
repair, new source/build/cache operation or broader disappearance investigation.
Architect owns a short existing-design B repair brief and bounded saved-set
assessment; I1 separately assesses original general-CI failed test log before
capacity/new logical-owner repair allocation. Any source fix follows a separate
bounded B package and affected review/qualification, preserving final-head/input
identity and old failure evidence. No inline D1 application repair or unchanged
old-head rerun. D1 parking is package-only; session remains open.


## General CI failed tests: original artifact evidence next

I1 assessed the complete original job log once: final result 109 tests pass /
3 unexpected failures, 319 scripts across 112 tests. Failed records are
`systemd/device-units#opensuse-leap-16.1`, `zfs/send-recv` (all eight full/
incremental stream examples), and the builtin example of `zfs/boot-modes`
(external example passes). Durations are not classified as timeouts. Job output
omits the underlying assertions/backtraces/guest errors, so no product or
environment root cause is established from statuses alone.

Run uploaded exact artifact 15965794430, `os-test-logs-47575046820-1-native`,
863 files/3,323,735 bytes, archive SHA256
`403b7cae9d02742443630b6fed0931fed1140e842492cd2e76ad04ca25648f2b`.
Lead continued the same P diagnosis through one bounded standard download and
named-member read for ONLY the three failed tests' logs/scripts/backtraces/
guest console; no broad extraction/analysis, rerun or source fix. I1 returns the
actual first errors and smallest owning fix/check boundaries before parking.

All three test sources are unchanged from base. A loadable-ZFS assumption in
boot-modes appears inconsistent with genuine builtin mode, but remains a
hypothesis until the actual failing assertion is read. Local kpatch producer
failure is independently diagnosed and not equated with these test failures.
D1 remains stopped on producer interface and realization-admission blockers.


## B correction brief accepted; old D1 admission remains stopped

Lead read/accepted the architect's sufficient existing-design brief around
line 939. Proposed I1 after P diagnosis/capacity: only kpatch-build/default.nix,
one small package-local actual-script regression/check phase and affected
existing consumer assertions. Classify command basenames at four gcc/clang/ld/
ld.lld recognition sites; preserve original absolute execution, arguments,
patterns/exclusions and fail-closed preimages. No pin/config/payload change,
ambient fallback, wrapper framework or new interface. Actual prepared-script
recording-stub fixture verifies bookkeeping and exact execution, <=30 seconds;
package preparation/realization has its own finite packet, no implicit compiler
build in the fixture. Required hooks and affected independent code/test+B-history
review follow all intended commits/quick checks before long qualification.
Old b064 evidence/backup retained; caused fix folds into logical B under a
separate lead Git window, no current source package self-dispatched.

Lead explicitly accepts the historical uncertainty in the 12-extra-build breach
as unresolved rather than launch a cause hunt: contemporaneous availability and
exact historical drv-output mapping are missing. This does not waive the breach,
admit those helpers or widen the cap. A later corrected-head release requires
fresh exact entry-command input/build identities, ordinary retention and an
offline planned-set comparison immediately before realization. The native-start
guard must stop/report any extra actual build start and effects already begun;
it is detection, not atomic prevention. No new generic framework, cap, deadline
reset or old-head continuation. I0's two-blocker D1 parking is accepted and
capacity available; architect's bounded brief is complete. P remains the sole
original failed-test artifact diagnosis owner before repair allocations.


## Corrective execution allocation after original-artifact diagnosis

P's complete diagnosis/parking is accepted. Verified archive artifact15965794430
hash/name/run/head and six named log members establish: OpenSUSE device status
inactive/timeout (cause beyond readiness unresolved); initial ZFS snapshot
verifier sees no paths before any send (no stream/data-loss conclusion); builtin
boot-modes fails specifically at `grep ^zfs /proc/modules` after pool/sysfs ready
(stale test assumption confirmed). No full CI rerun or arbitrary timeout increase.

Fresh roster/capacity checked. I1 now owns only narrow B source/test correction
under accepted design939:end (three paths); I0 now owns only the one-file existing
ZFS boot-mode test correction under direct small-edit brief. Both preserve
unrelated artifacts/hooks; no staging/commit/amend until sequenced lead window.
Both corrections commit and pass quick checks before affected independent review,
then long focused validation. Architect investigates only original initial
snapshot-view boundary/minimum source and writes a sufficient brief or precise
missing runtime observation. I4 investigates only original OpenSUSE failing
container/device context/minimum source read-only. No overlapping evidence/source
work, new team member or qualification launch. Old D1 clock/roots/evidence remain
preserved and parked; source repairs do not reset it or authorize a new budget.


## OpenSUSE device-unit precursor accepted

I4's bounded original-context/source inquiry is accepted. Named failure-diagnostics
log SHA256 `20b05e756f81299356e6ac4a8ea208dbe555a3661de5f8e9441d6d66488be319`,
lines 6440–6442, shows testct-0148 post_mount failing at Native.setns with EINVAL
before RUNNING/first device status. Existing WithMountns path enters the client
mount namespace before Base#post_mount creates `/run/udev/control`; Base's comment
explains that initial stub selects udev event monitoring for device units.
OpenSUSE inherits this path. This supports a precise hypothesis, not proof of
stub absence or why namespace entry failed.

Five status calls complete with inactive/dead; the sixth is terminated as the
existing wait_until_succeeds shared 60-second deadline expires. This is not proof
of a hung systemctl. Original diagnostics show eth0 UP/LOWER_UP, systemd and
udevd present; no missing-netif/udev-executable conclusion. dummy0 phase never
ran. Test/image/dist source unchanged; actual downloaded image/version and kernel
causality are not established by that fact or other passing distro rows.

Missing observations: hook client_pid/liveness/mount-namespace identity at setns,
/run/udev/control before PID1, actual systemd/udev versions/effective units+journal,
and eth0 udev DB readiness/tags. Later smallest check is only existing
`systemd/device-units#opensuse-leap-16.1` with those states captured on first
inactive/timeout and ordinary diagnostics. Preserve eth0/dummy assertions; no
pre-observation daemon reload/udev trigger/timeout widening or image change.
No runtime check/source fix allocated now. I4 complete/capacity available;
qualification remains stopped until corrective-source review and finite release.


## Initial snapshot-view brief accepted

Lead read/accepted design1042:end: Path.rglob enumeration returns empty before
file reads; original logs lack direct scandir errno, backing dataset and snapshot
mount/helper state. Recipe embeds an absolute util-linux mount/umount for both
kernel modes and OS provides current-userspace ZFS helpers; source wiring alone
does not prove guest availability or automount success. No supported fix yet.

Future single-owner check, only after corrective commits/quick checks/affected
review and finite prebuild/resource allocation: existing debug zfs/send-recv,
one real with-tank guest, actual selected stable kernel/revision (not D1's
6.12.113 substitute), exact first 9-to-12 setup/live+s0 verifier prefix. Record
backing dataset/snapshot existence/properties/mountinfo before access; retain
unchanged first verifier result. On failure collect one explicit scandir errno,
one known-file read/byte comparison, before/after mountinfo and bounded kernel
context; exact embedded helper paths only when supplied by prepared source.
No explicit mount, snapdir override, warmup/retry, sleep, reduced oracle or send.
Guest phase <=10 minutes/existing60s commands; stop before matrix even on success.
No automatic kernel/compiler/source preparation or historical-cause claim from
fresh success. D complete/capacity available; no probe/source edit or launch.


## A boot-mode correction quick check registered

Only tests/suite/zfs/boot-modes.nix changes: mode/config metadata comes from actual
guest boot settings; builtin checks CONFIG_ZFS=y, no loadable proc entry/artifact,
and a zfs record in modules.builtin. External retains loaded module and exact
modinfo/provider resolution and forbids CONFIG_ZFS=y. Every common pool/data/
lifecycle assertion remains. Existing formatter/parse passes; source SHA256
`59746a4b58e90d781d84d983c0cce097236452a8ae4e188468cc7058cd4656ee`.

Lead inspected the narrow diff/prepared runner and registered native quick batch
`8cd06d13af8045479c0ecf4c368cccf1` ONCE. Runner
`/tmp/kernel-boot-modes-A-smg3kmpk/run.py`, SHA256
`e4fa0e04cee7b266b2c78b10c9c71575725288c85fb08b0e537608d4d1582f5d`,
check `5b41451ae1bc50ee34e8b5d0fcb4673af2b6b78c155e68584c17f2e6856f8bbd`,
inputs `b42724bbde8e16b80a4349395cf56583d125523d96d4231ffe0bdeea01a8486d`.
Snapshot is ordinary b064 archive plus only A patch, excluding moving B edits.
Existing registered evaluator checks both actual guests/config/scripts and
kernel/initrd/toplevel metadata, <=60s/1MiB each, offline/IFDfalse/no-sub/no-builders/
maxjobs0. Rendered Ruby/Bash syntax and distinct kernel selections follow; no VM,
realization or acquisition. Utility thread `01a2498d-6af7-7401-8962-f52976011d01`,
turn receipt `01a2498d-737d-7660-8cd8-e177f71db54f`; same l6ppy/catalog4ae/Luna-low/
full-access-never policy verified. Runtime owns result delivery; no duplicate
check/log poll/staging. I0 retains assessment/fix ownership. B source work is
independent; no index/commit window granted yet.


## A metadata-check bound refusal

Operation8cd06d source tool session43238 ended exit1 at builtin_zfs 60.167s,
zero captured bytes, boundRefusal=60s; external/syntax cases unrun. This is the
check's bounded refusal, not a proven source defect, timeout increase or passing
VM result. No tool session remains. I0 owns one retained expression/forcing and
child-effects assessment; remove unrelated initrd/toplevel forcing if unnecessary
for actual registered config/kernel/provider/rendered-script acceptance, keeping
the evaluator/assertions faithful. No new framework/permissive evaluation,
reproducer or blind rerun. Source59746 remains frozen; formatter/parser proof
reused. First logs retained. B's independent finite native package/check packet
continues preparation; all index/commit windows remain ungranted.


## Corrective quick checks: B pass, A minimal projection running

B native package check operation4a2d380ef947431d966c7efe43af6520 passed exit0 in
40.8 seconds, source95973 joined/all cells complete. Consumer bindings, fresh
pre-materialization two-ID plan, same source materialization/hash/size, fresh
package-only plan and ordinary package/check phase all pass. Native build starts
only da3 source and corrected fvfk package; no compiler/kernel/producer realization,
bound refusal or external-effects flag. I1 performs one retained actual37-case/
patch/input/source/package-output assessment before commit readiness. Old D1/CI
producer failures remain failed; unit/package evidence is not producer/VM proof.

A's bounded refusal assessment found unnecessary full initrd/toplevel forcing;
only those fields/result bookkeeping were removed. Runtime/killpg+wait and exact
argv absence support quiescence; missing original childPID is a retained limit.
No source59746 change, no timeout increase or passing-case repetition. Old failed
bytes/logs stay. Lead verified minimal diff and registered exact batch2
`8b2a1ab51c914b96aa6d524f7cb1d054` ONCE for run-2.py SHA256
`970c534c8dbd7676a45723419afd6d2020cd9f8751020c5fbbb08fa1fd03d778`,
check `b4daea8a317d7bead3b163c67a1df86e9a33b3930fb8993bb9fe40b9d6d0e4d1`,
inputs `4b0c8b12f06810bde26124d35972408ee4c7c2cd3825768c71cb5afb7d9e2e06`.
Same actual registered two guest kernels/rendered script and Ruby/Bash syntax,
60s/1MiB/offline/IFDfalse/no-sub/no-builders/maxjobs0, no VM/acquisition. New
receipts record PID. Native thread01a24992-ce9b-7592-b9c9-6710c5211d3e and turn
receipt01a24992-d5b7-7772-9b97-c27e8fc56702 match validated l6ppy/catalog4ae/
Luna-low/full-access-never utility. Runtime owns outcome delivery; no duplicate
check/log poll/staging. Index/commit/history windows follow quick proof/peerpause;
no current window or long qualification release.


## Corrective commits next: quick proof accepted

A minimal batch2 passed exit0 in 36.3s, source32530 joined/all effects complete:
actual builtin/external registered evaluations, rendered Ruby/Bash syntax and
distinct kernels pass, realized=false/VMrun=false. Source59746 unchanged; prior
60s full-closure refusal remains recorded. I0 performs one owner result check
and prepares the one-file hook commit packet only; no repeated checks.

B final source/quick acceptance follows targeted assessment SHA256
`86ef6315081461002799c15c4929a30ed2792a82968c47d6aba1fbe8933d4c2d`:
ordinary actual prepared-script checkPhase37 cases, four predicate-only basename
changes/body equality apart from normal shebang fixup, exact selected compiler/
host/binutils bindings and all six patch bytes/order unchanged. Actual build
starts only declared source+new kpatch package; normal source/package roots
retained. No producer/ELF/VM success inferred. Temporary message max76<=80.

B immediate SAFE-PAUSE ACK is direct to I0 and lead: three0644 source paths,
checks/index/outputs frozen, no active/uncertain effect. Lead order: temporary
A one-file caused-fix commit FIRST, then temporary B three-file fix over its
actual reconciled head, then I4 separate isolated logical-owner folding. B must
not amend A's fix tip. Date-stamped b064 backup before rewriting, C exact patch
retained, original authors/rationale and old/new evidence preserved; no final
repair residue. Only later exclusive windows grant staging/commit/CAS. No long
qualification release; affected independent review follows all intended final
commits and quick checks.


## A corrective commit accepted; B short window granted

A temporary fix commit `2188a076d678ea04c9f82d5b2ed3016f1bcaa6f2` over b064 is
accepted: only boot-modes.nix, tested source59746,17 additions/4 removals. Source
session63916 exit0/all hook/cell effects joined. Nixfmt/KernelEntryCorrectness/
commit-message hooks pass, index empty/owned clean. Six peer files+B3/pyc modes,
12 parent modes, ignored site/.gems fingerprints, source/D1 outlinks and original
clock preserved. Recovery `/tmp/kernel-boot-modes-A-peer-recovery-zckxer29`;
commit log SHA25f954b3040048c1cd4105b1b0dfa465966b16f0800d037491bb0c48381e12ae,
reconciliationfde7ace2292fa5052a8d5f34fc806aed6900b76db2b31ff97bb83ed2c5eb6951.
A explicit reconciled release received; source/check/index paused for B.

Lead granted ONLY B's next short index/hooks/commit window over exact2188,
separate temporary3path commit (never amend A). Driver3e8a518b152ac9acc14c3961fd9e0adf8ab0f27cdef0388ba1aebfe9121166df,
parentfile9c7432e50295b8863c014e7df7c79b8760aa8f5104328a94af2244710c8eac26,
scoped message6c9016b460f43112bd44cbcacf25ac89391a88779bd7e24a0a16460878609b90.
Both use retained actual declared mapping44240761fa9cc7845419a75911778931e9b4028e7a272cb18cee60769465389f
with current relevant-input byte equality and exact tool resolution, existing active
hooks; original query argv not retained, so not labelled fresh native projection.
No shellHook/bootstrap/install/sign/bypass/build. B captures preservation/recovery
before mutation and must reconcile all effects/index/parent/scope before release.
I4 final folding/branch-history package follows B terminal acceptance under a
separate allocation/window; no current history rewrite/publication/qualification.


## Final-head A/ZFS preflight dispatch history through the scope refusal

The following former state dispatch history is retained verbatim. It supplies historical identities, not current execution authority. Current acceptance and blockers are in state.md and the owner-final-assessment artifacts.

2. I0 freezes one finite immutable-source/external-metadata capture and gated
   preflight packet. Use idle own-session reconstruction metadata only after
   resolving its actual gitdir and helper effects; its object database is shared.
   Forbid ref/config/HEAD/non-private-index mutations and immutable-source writes.
   Require fresh NAR+path equality and actual capture state before roots/plan.
   Frozen packet `/tmp/kernel-zfs-context-f824-7_zfk92g/packet.md` is registered
   ONCE as c13a08e63dbd4a0d937b26997c762840. Driver df15017d..., inputs1c76d20a...,
   effect-boundary eb0dbd0a... and every manifest component matched. Exact native
   l6ppy/catalog4ae/Luna-low/dw318/full-access-never policy and thread
   01a249ed-8e81-72f0-83ca-f7591330b483/turn receipt
   01a249ed-9640-73d0-80f2-08d5a06319f5 verified. Runtime owns sole observation;
   Terminal failure: source chunk a322bf exited1 before Nix at product-hash
   preguard, missing smqy-source/flake.nix; all source tool work joined. I0 owns
   one bounded local committed-source restoration/retention ordering assessment.
   No removal cause, source equality, capture or plan is inferred. Frozen failed
   bytes stay unchanged; any replacement must retain all original gates.
   Replacement `/tmp/kernel-zfs-retained-f824-q_e35iqf/preflight.py`84931b03...,
   inputsbc2ffd9b..., effects8f91cf4f..., committed-source3a8c2f81... imports only
   the same local committed f824 input offline, validates its exact expected
   path/NAR and retains the native-valid source before dependent file reads.
   Every manifest hash matched; native operation69d24de94a084d0ea8452c4f981b7a56
   registered once with l6ppy/catalog4ae/Luna-low/dw318/full-access-never and
   thread01a249f7-0a47-7fa2-8a38-b710c16c01e4/
   turn01a249f7-1194-7eb1-8ef4-f776b1a1e1b1 verified. Source37886 exited1/~23s,
   clients joined/groups absent, at the explicit missing-prerequisite stop.
   Exact smqy/NARzY7u source restored locally and rooted at packet-owned
   committed-source.root, observed NAR11530432B; fresh raw NAR/path gates passed.
   Capture/selected-test roots remain unrun. Native prerequisite-only plan has
   four ordinary builds/no FOD/no fetch; no package realized/guest started.
   Git metadata/ref reconciliation equal. I0's assessment837becf4... names exactly
   source-marker62sk, wrapperspzvq/vx86 and script-installerj8ii; no compile or
   dependency rebuild is admitted. Frozen70162/a613 prerequisite packet passes
   effect-boundary inspection: retain13 exact valid inputs/reference closure,
   root original metadata, immediate offline remaining-subset equality, one
   guarded build(max1job/4cores/persisted30min), retain4 outputs, then actual
   capture and test plan only. Before registration I0 must correct final receipt
   flags distinguishing actual prerequisite builds from the unbuilt test union
   and link the accepted comparison artifact instead of a nonexistent new path.
   No operation registered for70162. Receipt-only correction a2d8f4bd...,
   inputse83ea40b..., manifest947d5364... preserves that execution prefix; all
   hashes/diff checked. Exact fresh command under
   `/tmp/kernel-zfs-prerequisites-receipt-f824-5gunzrhl` registered ONCE as
   8d380cdce7054a0f902e736cfbcdd36b; l6ppy/catalog4ae/Luna-low/dw318/
   full-access-never policy and native thread01a24a0c-7ad2-7341-b37f-92537009f029,
   turn01a24a0c-8a18-73e3-92f0-b73574ea0115 verified. Sole runtime observation;
   terminal chunk478f1c exited1/0.387s at admitted-inputs-validity: exactw1f3
   nixpkgs wrapper source unavailable. Native sourcePID3850126 joined/group
   absent; no builds/native effects. I0 assesses all13 named inputs' declared
   materialization/retention ordering together, preserving the persisted actual
   preparation clock and both distinct qak/w1f identities. No removal cause,
   path/NAR equivalence or product defect inferred; no one-path retry chain.
   I0 assessment8b795fe1... established package.nix interpolates pkgs.path into
   the two wrapper bodies; exactw1f source is their declared native input.srcs,
   materialized by ordinary original instantiation. Other12 named inputs present
   at bounded filesystem assessment (not native validity). Corrected d12b1114.../
   inputsed4db4ed.../manifest013b4625... retains7base, roots same2 recipes, then
   retains6generated inputs before unchanged exact4build/capture/plan guards.
   Original actual clock is hash-bound/read-only, no new deadline. Registered
   ONCE as24951216571b43c4b26bad0df51c50cd, native l6ppy/catalog4ae/Luna-low/dw318/
   full-access-never, thread01a24a14-6cb2-7332-9f63-62e10f07057e and
   turn01a24a14-746d-7ba2-91bc-2ad2f6b09dc0 verified. Terminal source24173 exit1/
   ~62s at native existing dependency-output identities comparison. Base/source
   inputs retained, both metadata roots matched, generated6 and reference/input
   validity passed. All known clients joined/groups absent; no build phase.
   I0 owns exact saved expected/actual output-selection diagnosis, batching related
   native interface checks from retained evidence; no relaxed identity fallback,
   new probe/unchanged proof replay or deadline reset. Roots/failure preserved.
   Existing failed snapshots/removal uncertainty remain.


## Earlier A/ZFS runtime-preparation summary before current CI failure acceptance

This former state summary is retained verbatim as historical evidence, not current authority.

**Affected independent review of corrected f824 PASSED with no findings.
Latest CI status, observed2026-12-06T10:58:30Z: main CI47610748258/attempt1
FAILED(test-suite111pass/1failure:zfs/send-recv; OS/cache job SUCCESS).
Qualification47610748329/attempt1 IN_PROGRESS. I1 owns bounded exact-artifact
failure diagnosis; no rerun or local runtime admission follows these outcomes.
Phase: published reviewed source and focused ZFS runtime input preparation.
The canonical source comparison refused mismatched runtime bytes. The immutable-
source packet then stopped before Nix because its previously observed source path
was unavailable. Corrected local-source import/retention and byte identity passed;
the packet stopped at missing capture prerequisites with a four-build/no-fetch
plan. The prerequisite batch stopped before any build because the runner's
declared w1f3 nixpkgs source input was unavailable. Its owning path interpolation
is established; corrected materialization/retention passed. The batch stopped
before builds at the dependency-output identity comparison. I0 proved all five
selected outputs were present among eleven native definitions; a minimal per-drv
named-output continuation reached owning source capture, then stopped at a
temporary identity projection's conflicting test-base/QEMU channel settings.
Exact four allowed prerequisite starts/build exit0 and actual public capture
f824/smqy/dirty=false are now owner-assessed and ACCEPTED. The registered-root
continuation stopped because native JSON was a string rather than the expected
object; supported roots/union plan remain unproven. Original preparation deadline
expired; bounded STOP accepted, packet parked without reset. Both outer/nested
outPath transport coercions are diagnosed. I0 confirmed capacity; a separate
five-minute metadata-only package returned both structured registered roots and
a union plan, then refused the planned build set as outside admitted scope.
Structured root/plan evidence is ACCEPTED; runtime is PARKED on54>32 non-FOD
builds and an unadmitted external ZFS module compile. No realization/guest release.
Verification-contract-churn concern is RESOLVED by supported metadata evidence.
D1 remains parked; no producer qualification, integration or
deployment is released. Session remains open.**



## 1d11 capture phase checkpoints; upload not yet available (2026-12-09)

I1 prepared the ordinary exact artifact route from immutable reviewed1d11 and
D6468/5913, without CI reads during preparation. D6715/root clarification keeps
measured capture/plan SHA256 equal to valid uploaded verification.json as the
hash contract; hidden GITHUB_OUTPUT remains unobserved, distinct from archive
digests. This conditional route has not run because capture upload is pending.

Two separately allocated complete attempt-jobs snapshots bind repository
vpsfreecz/vpsadminos/workflow418457006/run48190584861/attempt1/fullhead1d11.
Discovery147917029304 on runner3 succeeded23:52:22..23:53:01, including plan
upload. Capture147918095903 started23:57:23; its actual producer/capture step
started23:57:34, after11seconds prerequisites. At00:13:06.917616 it was active
15m33s, with29m27s remaining in the45minute allocation. Root then allocated one
later snapshot, no earlier than00:19. At00:19:12.354671 it remained active21m38s,
with23m22s remaining. The stage boundary is00:42:34UTC, excluding queue/discovery.

No failed job was reported. Failure diagnostics, public-cache proof, coverage
planning and successful capture upload were pending at both observations.
Neither snapshot establishes inner compilation progress or resource pressure.
Successful upload has not been proved, so no job logs, artifact inventory,
archive retrieval, NAR/module download, validation or oldboot handoff occurred.
No capture/qualification/readiness or eventual outcome claim follows. Queries
stopped; existing runtime observer owns terminal delivery and root owns any later
bounded allocation. No automatic follow-up or cancellation is queued.

Evidence `cleanup-old-solution/qualification-1d11-48190584861-checkpoint/`
retains the first phase715abf55/final8fcf8945 unchanged, later phase939b2812 and
separate combined assessment SHA256 `d45859695a21d13b8fc89c5adaabd93ac5e44e07a158b8725f9c99d6b9b7c78c`. Raw~181KB files0600/directories0700,
ignored/untracked, retained for phase handoff/recovery. All own calls and bounded
wait cells joined; no source/index/ref/root/cache/host/VM/build/acquisition/cleanup
or new observer action. Original roots/captures/I4 parked source/snapshot,
c888 normal retention and excluded46087 unchanged/unqueried. I1 parked with
capacity and no next queue.


## 1d11 genuine capture packet accepted for source composition (2026-12-09)

The separately allocated30-minute snapshot at00:27:44 proved the successful
capture boundary. Discovery147917029304 and capture147918095903 ran on runner3.
Actual producer/capture finished23:57:34..00:21:36 (24m02s); cache proof succeeded
through00:22:07, coverage planning through00:22:08 and capture upload through
00:22:33. The capture job completed success00:22:38. Producer elapsed stopped at
its actual end. No45-minute snapshot was taken; later rows/campaign were not
queried or accepted.

One exact original discovery log and capture log, complete2-artifact inventory
and one download per named archive bind run48190584861/attempt1/fullsource1d11.
Plan ID16231424155 ZIP14747B/SHA836e91ff595aa92c3a9064de0ae8cdf9d3339a50a41fe299a83397ad6605a58d
contains9regularfiles. Capture ID16234665782 ZIP49,213,032B/SHA
083fe03abbd68eedb4b539d1c21388ad3155470682659b3bb853bc9d217eb51c
contains163regularfiles/728,075,630decodedbytes. Numeric IDs, names, run/head/branch,
upload digests and measured archive hashes/bytes match. The full selected packet
includes retained113 and120 evidence; it was not reduced to48-only.

Initial extraction stopped before any capture file copy at I1's private128MiB
cap, not an artifact defect. The watcher then accidentally invoked its launcher
again while trying to retain output. The exclusive existing stdout file refused
before subprocess.run, so no second API request or download occurred. The later
failure-receipt exclusive write also refused; the batch summary was overwritten
with the second summary. Original individual API receipts/outputs, first failure,
archives and safely extracted plan remain. Incident receipt16187a5a records the
exact source-order/effect proof without reproduction.

Root released one distinct local-only<=180s/1GiB continuation. Its frozen
single-argv wrapper redirected output at first launch and had an exclusive launch
marker. One fresh watcher ran it once, exit0 in8.463s. Streaming extraction checked
all163actual files/728,075,630bytes, canonical containment, types, encryption,
exclusive writes, CRC and hashes. Original empty capture destination and failures
remain unchanged. No network, redownload, source evaluation or realization occurred.

Full validation passed for9members/3sets/44planned rows and243requisites. Exact
measured plan `c4a610517aa3de10c70e45bfe2b0be933a8fcc2c886efedfc0eb633439721688`
and capture `4a41c1ac69a6b8656636329859cf2bbe1a46c4dd179c809617747b1ab5aefdbf`
match valid uploaded verification.json. Source1d11/lock, full normalized manifests,
inspection/strict closure/raw hashes, recorded/local/public requisites, producer
NAR TSV and native signed public-cache proof are bound. All243public metadata
records carry the configured cache signature label. Literal GITHUB_OUTPUT remains
unobserved; measured file hashes and the existing verification receipt plus
successful source-controlled ordering supply D6715's contract.

Exact48 module `lp_61248_1_762526e0b48b`, drv p7r1vki294gdq00d63d6i1njjm6k3l7h,
output7s0ff2zsnmb4c0869mp09a8hi464j1iy match accepted actual metadata. Module SHA256
is d1798959eea6925c7a6db5465679bb9842d12c2bfbb23372c82a12f72c56e552; expected imports27.
The real AMD NFS row is
`6.12.48.1--fix-nfsd-sequence-reply-preflight-nfsd-sequence-operation-safety--amd`.
The .ko stays in its signed producer closure; no local NAR/module retrieval,
realization or admission was performed. Cache signatures do not establish kernel
module signature trust, and capture success does not establish row/campaign,
oldboot load/NFS/reverse or rollout readiness.

Root accepted verified-packet-local-continuation SHA f876e742 for I4's source-
composition package52f19847. Immutable files are `plan-artifact/plan.json` and
`capture-artifact-local-continuation/capture.json` below the existing checkpoint
evidence directory; real-input-handoff.json SHA db9f2517 binds the full paths and
current48 member. Their capture source remains1d11; no relabeling is permitted.

Final remaining-stage-final.json SHA256 `55cb59dcbe688cd9e0811c570171431e6c3f005b76034f96b7201e96f794abfe` links all raw receipts and
incident/protection/effect evidence. About778MB remains0700/0600 ignored/untracked
for the active I4 consumer/recovery purpose; no cleanup is allocated. Earlier
00:13/00:19 assessments remain unchanged. All own calls/cells/children/watchers
joined; I1 parked/capacity available/no queue. Original roots/captures/I4 parked
source/snapshot/c888 normal retention/excluded46087 remained untouched. Root owns
runtime CI selection, oldboot allocation and acceptance; no new API/cancellation.


## 1d11 prepublication checkpoint and exact main cancellation (2026-12-09)

One exact attempt/source validation and complete jobs snapshot each at01:17:12Z
bound qualification48190584861, main48190584847 and kernels48190585085 to
published1d11/attempt1. Qualification has44 planned row jobs:31 nonqueued job
phases,29 completed (26 success-status/3 failure),2 active and13 queued. Queued
API started_at values do not prove execution. Discovery/capture succeeded; the
accepted capture was not downloaded again. Successful job metadata does not
supply inspected row receipts or full campaign count closure.

| Actual failed job | First visible interface | Artifact ID from original upload log |
| --- | --- | --- |
| 120 Intel busy147933919253 | One generic TestRunner test failed124.73s; example1/1 failed59.75s; run-profile refused non-expected_success before semantic validation | 16233373492 |
| 113 Intel aged147933919275 | One selected test failed700.74s; inner assertion absent | 16237061155 |
| 48 Intel busy147933919458 | One selected test failed176.44s; inner assertion absent | 16235444288 |
| Ordinary48 147933918740 | Inventory evaluation of kernel/netns-preinit-fault labels failed configured-target validation: missing vermagic/signature component | No upload locator in job log |

All four original logs were retrieved once with30s/32MiB bounds; three added
logs took1.231s. Exact bytes/hashes, upload names/digests/sizes and per-test
failure-detail path contracts are in the linked four-failure table. No artifact
API/download was performed. D received the retained three generic locators;
ordinary48 is a separate root-owned source question. No CRC/registry/R/host
cause is inferred for generic failures. Ordinary count closure/runtime was
never reached, so no ordinary pass or measured inventory count is claimed.

Main build/cache succeeded18m37; its Run tests step was active27m37 with no
individual results visible. Root selected one cancellation of that superseded
suite because it contains the stale R assertion and cannot verify corrected
final source. One exact POST returned HTTP202/exit0: request accepted only,
not terminal cancellation. Existing observer80108158 owns terminal delivery;
there was no status repeat, retry or observer action. Root preserved current
qualification for diagnostic/independent-row value and kernels:7/16 tuple jobs
succeeded,9 remained queued, and cancellation would lose their verification.
Neither df23 nor1d11 is a green suite baseline.

Immutable1d11->7fe seven-path and7fe->ff84 three-path proofs preserve producer,
kernel/toolchain/manager/workflow/TestRunner objects. Final48 release1800,
oldboot, current registry selection and R's corrected assertion remain changed
verification scope; no whole-system drv equality or current-head waiver. I4's
reported detached20dd R amendment is pending canonical preservation disposition;
this assessment keeps acceptedff84 as its immutable comparison boundary.

[Combined checkpoint/cancellation receipt](cleanup-old-solution/prepublication-1d11-coverage-20261209/checkpoint-final.json) SHA256 `609034bba2d89ac2078be6772e4948dc96313f15745f209481ac6d153bf9217d` links
all raw API receipts and the corrected phase counts/source boundary/failure table.
Private evidence is0700/0600, ignored/untracked. Only sanitized summaries enter
tracking. All calls/children joined; no source/index/ref/publication/build/host/
cache/root/cleanup action. I4's window, original protections/c888/excluded46087
remain untouched. I1 parked/capacity free; root owns next diagnosis/review/CI
selection. No optional investigation or next package is queued.


Later retained I4 handoff, received after checkpoint-final.json was frozen:
I4 reports root-accepted canonical/signed R-v2 head
`20dd14df525b0a29509d67c44a094c8f407320a1`, tree
`f7e6644cb11256921e28714e7c0e4971562b9b35`. Sole literal manager fixture blob
is `fb3c03c6df04bdc134d0f3705dfc97859db8cbc6`; A/C16/B15/F remain exact.
I4 delivery receipt SHA256 `474e9391720a184270f8f29939b532eb3361931c7b2e0765481a54e118a8fe47`
is `cleanup-old-solution/r-assertion-ff84/delivery.json`. Its source window is
released. This later peer fact supersedes the pending-handoff facet in the
frozen checkpoint; I1 performed no new source read or check. The snapshot and
its independent through-ff84 object proof retain their original scope. Actual
corrected ordinary execution and the four qualification failure dispositions
remain pending. No new action is queued.


## Ordinary48 pre-runtime target forcing diagnosis (2026-12-09)

Source-only analysis of retained job147933918740/run48190584861/attempt1/full1d11
settles the first cause. testsMetaAll strictly serializes labels/resources for
every registered test before ci-tag filtering. netns-preinit-fault is registered
with only the kernel tag and deliberately forces a custom same-version kernel.
Its nonempty fault-injection structuredExtraConfig makes generic.nix deliberately
omit all nine supported livepatch ABI/signature metadata keys. The strict
configured-target refusal is correct.

make-test's sentinel reads environment.etc; the regression configuration and
service then force livePatchModules/target construction before the machine can
be classified as configuration-bypassed. The existing contract promises that a
deliberate override retains its purpose and receives a false sentinel. Neither
registry nor R fixture changes address this path. All18 affected source/check
files are exactly unchanged1d11..accepted20dd (binding6a3607a6); no mutable checkout
or actual native identity evaluation was used.

D received the smallest source direction: reject a distinct native package
before querying the sentinel's environment/module metadata, then preserve every
strict captured-target/release/source/producer/member and boot-gate assertion.
The existing OS exports actual config.boot.kernelPackage and canonical
options.boot.kernelPackage.default; their exact output paths are a proposed
applicability precondition, not an accepted patch or a fresh Nix proof. Version
alone is insufficient. A ci-only metadata filter cannot settle the override
contract; disabling alone also leaves deployments-first service evaluation.

The existing livepatch-regression fixture is the narrow owning check, but its
synthetic switch bypasses production target-ID checks. A later bounded actual
metadata check must prove same-version/custom-path short-circuiting, unchanged
strict canonical/negative behavior, complete ci inventory and exact path/count
selection. No source check was executed in this package; recursion/actual-path/
complete-serialization behavior of the proposed correction remains unproved.
The original failure reached no complete inventory, registry application,
count closure, selection or ordinary runtime.

[Causal/check-boundary handoff](cleanup-old-solution/ordinary48-eval-source-1d11-20261209/causal-handoff.json) SHA256 `cbe90b145d0d43a4943f0496bf3d122cab9caaed210f0cedc0659a3149acddf3` links the original log
identity receipt and source bindings. D messages1348d4a0/946fb730 delivered;
D owns the final sufficient brief and root owns allocation. Root's received
terminal states main CANCELLED/kernels SUCCESS/qualification FAILURE were not
queried again. No API/log/artifact reread, Nix/build, source/index/ref/history,
SSH/cache/host/root/runtime or cleanup action. All calls joined; private evidence
0700/0600 ignored/untracked. I1 complete/parked/capacity free, no next queue;
original roots/captures/I4/c888/excluded46087 protections preserved.


## C17 native-package applicability stopped at bounded metadata (2026-12-09)

Root accepted the source-only cause and allocated D7112's three-file predicate.
Prepared patch `2eb3c30483cb184a87313ff33f784823c99b6497467aa418813679e88f25bb8d` / tree `f7b171ef868f23aefc24434642d238744a223708` changes only make-test,
its tiny private sentinel and the existing regression fixture. Lazy enabled ->
exact actual/default native package -> etc sentinel is retained; no fallback or
identity relaxation. Nix format/parse/diff passed. Existing generated shell and
old synthetic definitions remain literal; no fresh shell/runtime pass is claimed.

One fresh installed Luna/low utility launched the frozen wrapper once. The
missing-option refusal was an expected negative, exit1/0.117s. Full actual
metadata evaluation then timed out with0 stdout/stderr: allowed remainder
179.880s, observed180.701s including kill/join; wrapper181.039s. This elapsed
join overhead is retained honestly. No metadata positive, fixture derivation,
canonical/fault/selection/count closure or remaining production-negative pass
is claimed. No timeout cause/resource/recursion inference or automatic retry.
The entrypoint deep-forced full testsMetaAll before those focused output fields;
D received exact frozen source/argv/input locators and forcing order for root's
source-only clarification. The next sufficient plan must separate the still
unrun lightweight and targeted cases from complete inventory without waiving it.

[Gap/preservation receipt](cleanup-old-solution/ordinary48-applicability-bc2-20261209/gap-handoff.json) SHA256 `8db8e91b621d429204ba5ac1da0f7afe9876a195d0433d3790345d997ef7ccad` binds the original failure,
kill/join logs, prepared source and before-byte proofs. Canonical and its raw
index remain clean exactbc2. The signed checkout remains detachedbc2 with only
the three prepared staged files; root explicitly holds/preserves that owned
window. No C17 commit/fold/CAS occurred and no clean-window release is claimed.
Config/hooks before bytes+modes,3pyc/site/gems/FETCH_HEAD, genuine plan/capture,
all prior owners and protections remain. Dated backup `refs/heads/backup/2026-12-09-ordinary48-native-before-Cv17-020005Z` retainsbc2;
unrelated ref movements are preserved as recorded exceptions. All calls and
native session86043 joined. I1 parked at accepted gap; no API/SSH/CI/build/
realization/cache/host/root/VM/cleanup or new queue. Root owns disposition.


## C17 staged-check continuation and owned-stage release (2026-12-09)

D7478's distinct single continuation preserved original gap8db8e91b and the
three-file patch2eb3c304/treef7b171ef. Existing fixture drvPath assertions
passed1.982s; targeted production passed61.655s (receipt7b9c3ac3): actual fault
metadata is configuration-bypassed/non-CI, canonical48 has equal actual/default
native paths and exact captured6847/p7r1/7s0/module762526 identity, and all three
production negatives gave their expected bounded refusals. No synthetic-ID
acceptance, fixture shell realization or runtime execution is claimed.

One separate unfiltered full testsMetaAll reached its600s cap, native exit-9,
604.099s including kill/join reserve; whole wrapper667.992s, all calls/session
78479 joined. It announced176 sorted registered names, traced107 begins and106
ends as exact name prefixes. Last complete entry was kernel/module-autoload;
kernel/namespaces began without an end before timeout. Stdout is0B, stderr
17333B; no overflow. This names the last observed boundary and establishes no
per-entry timing or timeout cause. Complete metadata/trace closure and following
jq/registry/actual Ruby selection/count checks remain unproved and were not
repeated. Metadata selection closure would remain separate from runtime results.

Root authorized the bounded owned-stage release. Exact all3 source bytes/modes,
full logical staged inventory and binary patch reproduced the prospective tree
in a private index before restoration (proofd2fe4c9f). Only those three checkout/
index entries were restored; the owned new helper was removed only after its
verified private copy. Restoration proofbfe372b4 establishes clean detached
signedbc2/treef5d654c2 and unchanged canonical/raw index, unrelated entries/flags,
private config/hooks before bytes+modes,3pyc/site/gems/FETCH_HEAD, dated backup
and genuine artifacts. Window released before these records; no C17 commit,
fold/CAS/publication or claim about later peer changes. Original failed attempts
and passed prefix remain intact. Private source copies retain original modes
inside0700 directories; raw logs/receipts are0600 ignored/untracked.

[Compact continuation/handoff receipt](cleanup-old-solution/ordinary48-applicability-bc2-20261209/continuation-D7478/continuation-final.json) SHA256 `c93c3a7cec97a9408bb0a24ea07b18a7f37731cfec2b2a13da05266fca4de226` links all original
new-stage receipts and reproduction/restoration proofs. I1 parked/capacity free,
retaining correction/findings ownership. Root/D own the remaining named-boundary
source disposition; no automatic extension/retry or next queue. Intel stalls,
NFS collision, real ordinary results/final-head qualification and oldboot/runtime
readiness remain independent. Original roots/captures/I4/c888/excluded46087
protections were preserved; no API/SSH/CI/build/cache/root/VM/cleanup action.


## C17 D7615 complete inventory and released fold (2026-12-09)

One exact176-name registry and11 serial fixed16-key whole-value slices from the
same full configured testsMetaAll passed; no field/registration was removed and
no second inventory evaluation or repartition was used. Exact whole-record union
and the existing workflow/registry/Ruby checks produced321 script paths:
290 eligible and31 excluded (no-vpsadminos2, firmware-boot4, configuration-bypassed22,
production-manager fixture1, activation-policy fixture1, current target mmap-helper
prerequisite1). Both misc-attrs tests and block-cloning remain eligible. The actual
source-owned Ruby selector chose exactly290 scripts. Registry11.025s, slices
77.185–109.832s each, work1016.068s; all exits0, outputs/traces retained and joined.

The1.982s fixture/61.655s targeted production prefix and expected missing-option
refusal were reused with exact dependency/producer proof. Native inventory used
056 plus the staged candidate; committed tree0c5929c5 is identical. Genuine
plan/capture remain attributed to1d11, with unchanged6847/p7r1/7s0/module762526
identity. Metadata selection closure does not establish runtime result closure.
No actual ordinary/Intel/NFS runtime, final-head capture/qualification or oldboot
readiness claim follows. Earlier timeouts and partial traces remain unchanged.

[C17 final receipt](cleanup-old-solution/ordinary48-applicability-bc2-20261209/complete-inventory-D7615/activation-05622318/final-receipt.json) SHA256 `c010c1e2ba4afcdaaed46d02483943d9b816027232b7cc18724eeb5eb606487a`. Root accepted the C17 fold/head e47294b5 and released window;
I1 parked/capacity free, no further check or query.


## Exact six-owner86cbb publication completed; window released (2026-12-09)

Single ordinary feature publication/readback and preservation passed. One filtered
complete snapshot proved the six expected push identities on full86cbb, attempt1,
all created04:04:23Z. Snapshot facts only:

| Workflow ID/name | Run | State at04:05:39Z |
| --- | --- | --- |
|418457006 qualification|48225654983|queued|
|162100852 CI (ci)|48225655023|in_progress|
|166670010 kernels|48225655000|queued|
|418457005 docs|48225655022|in_progress|
|256961877 RSpec|48225654955|in_progress|
|163773839 RuboCop|48225654913|success|

Shared changes require the full44 qualification plan, plus actual selected
ordinary regression and all final-head contexts;176/321/290/31 is metadata
selection evidence only. Genuine1d11 nine-member capture remains attributed to
1d11; no final capture/SHA relabeling or path-only realized/NAR/cache equality
inference. Root owns runtime registrations/stage budgets. No CI status/log/artifact
poll, old-run query, dispatch/rerun/cancel or second inventory occurred. Original
validator refusal on source-declared CI (ci) was corrected locally from saved
bytes; exact identities/total checks all passed. [Publication receipt](cleanup-old-solution/publication-C17-20261209/activation-86cbb/final-receipt.json) SHA256 `63a15d2950e0761ff20ed0691c31c71e6a368a6e60c7ee4448c7be8adf6f8c1b`.


## Final-head86cbb strict capture inputs accepted (2026-12-09)

Root accepted verified packet9d702bf4 and independently measured new plan/capture/
verification bytes on exact86cbb/tree0c5929c5/run48225654983/attempt1. Sole initial
source+47-job snapshot occurred04:15:12–04:15:14Z. Discover148036599690 and
capture148037100432 succeeded on runner1. Actual producer stage04:09:49–04:12:34
was165s, prerequisites9s separate; signed closure proof04:12:34–04:13:19, ordinary
coverage PLANNING04:13:19–04:13:20 and durable upload04:13:20–04:13:50 succeeded.
No inference about inner compilation, elapsedMillisecond0 or runtime rows.

| Actual artifact | Numeric ID | Archive SHA256 | Regular/decoded bytes |
| --- | --- | --- | --- |
| livepatch-plan-48225654983-1 |16246588734|03dc32e16f888e80aa1f755c5d28ef7c4bc34fbc12ded50ba71da69363721b6c|9/194703|
| livepatch-capture-48225654983-1 |16247558274|1cd2e22073b9aa5734b60b6df117901dc515d1fd974ff4d3ba814e17220a3310|163/728075775|

One complete4-artifact inventory bound exact upload logs/IDs/digests and only the
two archives were retrieved once. Fresh installed Luna/low utility launched the
frozen source once; network10.358s/local7.532s/wrapper18.057s passed. Frozen names/
types/counts/declared sizes and actual728270478 decodedB pass1GiB bound, path/type/
encryption/duplicate/containment/exclusive-write/CRC/hash checks. All native
cells/sessions/children and parent CLI joined; no retry or phase reread.

Actual immutable inputs under
`cleanup-old-solution/qualification-86cbb-48225654983-checkpoint/`:

- `plan-artifact/plan.json`: `3adb9da02345ce17a6925f5af7eea489a144a6dd9e99abbd54517a4aa4864927`.
- `capture-artifact/capture.json`: `8875dc06a225278938a8be80539bc00b01352817fcee25abc815ade0d301dfd9`.
- `capture-artifact/verification.json`: `5e3fc398a44afdd2a64e4932e894a286b0306690ec325f76743e175a94b1f107`.
- `capture-artifact/evidence/`: all9 full member manifests/expected inspections/
  inspections/strict closures/raw hashes/requisites; signed243-path local/public
  closure and producer NAR metadata/TSV proof retained. Actual KO remains in the
  signed producer closure; no module/NAR download or local realization.

Measured plan/capture hashes equal schema1/verifiedtrue verification fields.
GITHUB_OUTPUT is unobserved, distinct from archive hashes; D6715 source ordering
and authenticated uploaded bytes apply. All9 actual producer/deriver/module SHA/
manifest/inputDigest/requisite and producer-NAR evidence match genuine1d11.48
remains6847/p7r1/7s0/module762526 with successful module SHA
`d1798959eea6925c7a6db5465679bb9842d12c2bfbb23372c82a12f72c56e552`.
New plan retains3sets/44rows/9members and the actual AMD48 NFS row. Both48 aged
vendor roles are release1800/checkpoint60; all nonaging rows equal1d11 data.
Source continuitydb9f790b keeps its original1d11/e472 scope; H1 tree preservation
and actual86cbb publication bindings extend source proof, while new packet
evidence supplies the actual realization/cache comparison. No capture relabeling.

[Final receipt](cleanup-old-solution/qualification-86cbb-48225654983-checkpoint/final-receipt.json)
SHA256 `5d17a7fe819a28baa117f16a1a344347d023609db820a502b715c0adfbd99e76`
links all raw/source/upload/archive/validator/utility receipts and exact locators.
Root accepted genuine final-head strict capture/cache/input scope;44-row campaign,
main/ordinary runtime closure, Intel stall resolution, kernel admission, original
boot trust and backuper readiness remain separate. Root owns runtime observers;
I4 owns separately allocated final-context no-build/local preparation only.
Original inputs/failures/roots/captures/snapshot/runner roots/c888/excluded46087
remain untouched; no source/index/ref/history/publication/CIcontrol/host/cache/
VM/build/root/cleanup action. Evidence0700/0600. I1 PARKED/capacity free with
findings ownership; no next runtime task or tracking commit.


## 86cbb bounded runtime checkpoint05:10; ordinary metadata failure (2026-12-09)

One complete47-job exact48225654983/attempt1/full86cbb snapshot05:10:40.069750–
05:10:41.940337Z binds all44 actual planned qualification job identities:
38 completed/success,2 active,4 queued, no completed qualification-row failure.
Discover/capture add2 successes. Affected ordinary48 job148040715993 failed on
runner2,04:15:41–04:24:49, in Verify capture and count-close ordinary CI
(04:16:03–04:24:44). Count-closure job was not listed; metadata does not prove
accepted row receipt/runtime count closure or overall campaign conclusion.

The sole first-failure original log is48024B/SHA
`f97e8952d1b4ade1872f3dd24fc8e0ca628f0afa2cb0b0be65e38f794017538b`.
First concrete error04:24:37.8287711Z: kernel/netns-preinit-fault.labels ->
livepatch-regression status at tests/make-test.nix:445 (outer lib.nix:119), then
invalid path
`09pma0849dhlm1p55ly9704ak708bll5-s03cqhannsqi0ng16ialbc4klrzlwnc8-d2ed99647a4b195f0bcc440f76edfa10aeb3b743.tar.gz`.
Native trace is truncated; underlying cause/source provenance is unresolved.
Ordinary runtime/evidence upload/evaluation/summarization were skipped. Log-named
artifacts are the existing input plan16246588734/capture16247558274 only, with
known IDs/sizes/digests; no emitted failure artifact/detail binding. The declared
workspace tests-meta.json path is recorded in the receipt without certifying
its existence/completeness. No artifact metadata/inventory/download was requested.

Active identities:113 IPv6-fragment148040716661 runner4, selected-row step05:09:28
(~73.94s at snapshot);48 AMD aged148040716741 runner6, selected-row step04:48:07
(~1354.94s). These are step metadata elapsed facts, not guest dwell/progress.
Queued:113 affinity148040716670,113 lifecycleAMD148040716754,48 NFS148040717024,
113 conntrackTCP148040717662. Their04:13:54 timestamp is not execution proof.

[Final checkpoint receipt](cleanup-old-solution/qualification-86cbb-runtime-20261209-0509/final-receipt.json)
SHA256 `0f1676a538b38d7325e46f04dc7ec2dc5395c82d7c9580991219a49115c8a1a2`
links snapshot7712a816 and raw request/log receipts, complete role partition and
exact missing detail. Two quick bounded API requests completed3.084s total; all
calls/session56560/children joined, no retry/follow-up/timer/newobserver/other
workflow/source/host/cache/probe action. Original capture and all protections
unchanged. Overall terminal observer9d627ad7 remains sole owner. I1 parked/
capacity free with findings ownership; root allocates any later diagnosis.


## 86cbb terminal canonical44 and native count check (2026-12-09)

Sole complete48-job terminal snapshot05:25:36.152646–05:25:38.206934Z binds all44
genuine final86cbb planned row identities:44success/0failed/0active/0queued. Prior
38success and the prior2active+4queued retain exact IDs, now all successful.
Discover/capture/closure also succeed; known affected ordinary148040715993 is
the only failed job, matching the authoritative overall runtime FAILURE. Its
log was not reread or fetched; D owns the independent source diagnosis.

Unique closure148069734441 on runner1 succeeded05:23:01–05:23:25. The owning
Require one accepted receipt for every planned row step succeeded05:23:16–05:23:17
using verify.sh --plan/--results-dir/--output consolidated.json after44 result
artifacts were downloaded. Numeric accepted count is unprinted. Local consolidated
content was not inspected in this stage. Both48 release1800/checkpoint60 role
identities succeeded; no dwell is inferred from job elapsed.

Log-bound output livepatch-results-48225654983-1/artifact16252027234 reports646files,
2504662B, uploadSHA19b974d581eec9035584ea38ff1d3e6850fc9117877315f9a83a4b2e1b2d4710;
owning path /run/github-runner/runner/_temp/livepatch-results-48225654983-1.r2ybaL/results/consolidated.json.
No artifact request occurred in this stage. Sole original closure log68756B/
SHAc9f201a970e31028b096cb13a3709969d5dcf03ede0a5637743f8a3c2d80a328 retained.
[Terminal snapshot/log stage receipt](cleanup-old-solution/qualification-86cbb-terminal-20261209-0524/final-receipt.json)
SHA256 `f5342aadfe57c4a4f5d0a12a95ac95096ab719f5433832c026f3839674065ca7`
links full job/runner/step identities/transitions and raw receipts. Two requests/
3.426s, all calls/session92675/children joined, no new failed-row log needed.

Root accepted this terminal partition and extended the SAME package with one
exact metadata+archive retrieval/content-validation branch; no new status/log
refresh. Local content/aged evidence inspection is now allocated separately
within that continuation. Ordinary runtime/originalboot/admission remain distinct.
I1 retains this package while completing that branch; no extra queue.


## 86cbb local canonical44 receipt content verified (2026-12-09)

Within the terminal package, exact artifact16252027234
(livepatch-results-48225654983-1) metadata and archive were retrieved once each.
Nonexpired exact run/head/branch/repository identity, saved2504662B upload size
and ZIP digest19b974d581eec9035584ea38ff1d3e6850fc9117877315f9a83a4b2e1b2d4710
match. No inventory/status/log refresh or additional API request. Frozen646
regular members/17082323 declared decodedB match streamed actual bytes/CRC/hashes
under128MiB. Only133 selected files were retained: consolidated,44 result receipts,
44 verification receipts and44 runner statuses. Other members were streamed for
CRC/hash only; no raw guest-log interpretation or retention. Archive preserved.

Complete consolidated.json SHA
`4a1f91cf99e2c17c433b5258170aca0da2b99d1017fe2767eac1e6845cf558f3`
has schema1/acceptedtrue/plannedRows44 and exact sorted44 standalone receipts.
All44 IDs equal the genuine final plan; acceptedtrue/runnerStatus0/validator
accepted, per-row verification binds exact plan3adb9da0/capture8875dc06. Existing
immutable result-file/campaign jq and canonical plan/capture predicates pass
purely; verify.sh/Nix/realization not invoked. No invented receipt source/run/
attempt/producer fields: actual schema uses authenticated artifact/path identity
and verification/capture-set bindings. Detailed44 bindings and all9 final48
records, including AMD NFS progress/integrity, remain in validated-results.json.

Both actual48 aged semantic records report evidenceClass release,
requiredSeconds1800, observedSeconds1800, checkpointSeconds60 and30 explicit
checkpoints elapsed60..1800. These are authenticated receipt values, not an
inference from job elapsed. Overall workflow still fails only ordinary48;
ordinary runtime/originalboot/kernel admission/backuper readiness remain distinct.

One private assertion initially assumed every fix members array was release IDs;
TCP-reuse actually supplies the exact seven captured module names. Original
refusal preserved. Owning verify.sh fix predicate does not impose that uniform
representation; one literal private shape correction compared TCP names exactly
to captured module identities, without rewriting/normalizing artifact records.
No network/extraction repeat; the existing pure jq check was previously unrun.
Download2.758s/cumulative local inflate+both validation scopes0.387s; all calls
and sessions joined, no timer extension. Native semantic/marker validation remains
attributed to actual CI; no independent guest reexecution or log reparse.

[Complete continuation receipt](cleanup-old-solution/qualification-86cbb-terminal-20261209-0524/result-artifact-local/final-receipt.json)
SHA256 `d98c5805b9fedbd74a9ef148132d766f4d1ea74cc84b8e95beaee80eff2047f5`
links assessment9acfd980, immutable consolidated/standalone evidence, exact API/
ZIP/CRC/source-predicate receipts and original refusal. All effects joined;
I1 parked/capacity free with findings ownership. D source diagnosis/I4 planning
and original roots/captures/c888/excluded46087 unchanged; no next queue.


## D8201 legacy focused diagnostic: prerequisite stop before evaluation (2026-12-09)

Full D8201 read, retained I1 identity/settings/capacity reconfirmed. Existing signed
worktree is clean tracked/index at exact86cbb/tree0c5929c5;26 relevant frozen
source hashes and final plan3adb9da0/capture8875dc06/verification5e3fc398 match.
Ordinary direct TEST_RUNNER_SOURCE_INFO is absent; no I4 wrapper/env was copied.
Native version/help only establishes nix-instantiate Nix2.34.9, resolving to
/nix/store/si1hl3j5nr6kp2b9ng8w8ilaz9g7a6xp-nix-2.34.9/bin/nix. Legacy help
documents default read-only evaluation but no --offline flag. This is not an
executed unsupported-flag result. Actual CI ambient/tool/store state stays UNKNOWN.

The requested faithful no-source/network-acquisition route remains a prerequisite:
noIFD/noSub/emptybuilders/maxjobs0 do not themselves establish denial of
fetchTarball/getFlake network acquisition. No target evaluation, dummy flag test,
modern/read-write substitute, restrictive import-policy change, namespace/proxy
wrapper, path-validity sweep, priming/repair or optional path/context probe was
launched. D8201 explicitly requires returning this gap rather than acquiring
inputs or changing the tested boundary. Routine question66a7e04e was delivered
to D/root; existing native/source-policy locator is the finite missing fact.

[Diagnostic prerequisite receipt](cleanup-old-solution/ordinary48-legacy-D8201-86cbb-20261209/final-gap.json)
SHA256 `5c24a36aab68b1e8589602e49140f70cf7d0c74fbb3cd576d166305505b6ad16`
links first-launch source/version/help and input-binding receipts. Native target
calls0/watchers0; all preparation calls joined. No new diagnostic result or
09p mechanism/cause claim. Original raw error/prior successes/captures/protected
roots/c888/excluded46087 and I4 work unchanged. Private evidence0700/0600. I1
parked/capacity free with findings ownership, no automatic retry or next queue.


## D8201 closed historical import diagnostic accepted (2026-12-09)

Root accepted the changed-purpose closed expression3b4d0b69 through ordinary
legacy nix-instantiate/Nix2.34.9. One native evaluation exited1 in4.090881s,
stdout0B, complete stderr1583B/SHA9846c084. Wrapper0 proves capture/join only;
no timeout/cap. Fresh installed Luna/low utility and all source/session17084
children joined; evaluator window released before these records, I4 informed.

The observed trace records pathType=path and original s03c historical root.
String interpolation produces exact
`/nix/store/09pma0849dhlm1p55ly9704ak708bll5-s03cqhannsqi0ng16ialbc4klrzlwnc8-d2ed99647a4b195f0bcc440f76edfa10aeb3b743.tar.gz`
context with path=true and kernel_config.nix suffix. Frozen deepSeq directArgs
precedes the observed trace, so direct import functionArgs was forced; its value
was unprinted because overall JSON failed. copiedArgs then failed at functionArgs
-> import -> realising that context, with the exact09p invalid-path error.
This binds the candidate origin and local direct/interpolated difference.

[Closed diagnostic receipt](cleanup-old-solution/ordinary48-closed-import-D8201-20261209/final-receipt.json)
SHA256 `2cd1640fd2015ab6a447f8b31e41f2f38363dc1aa8a09954d16b848034df4cdd`
links expression, exact argv/native receipt7df60917, full stderr and fresh utility
receipts. Output-stream counters obey1MiB/8MiB caps; RLIMIT_FSIZE never used.
No fetcher/package/OS/module-body/flake or full testsMetaOne was evaluated, no
transport isolation claimed. Original full-target gap5c24a36a remains UNRUN;
failed CI environment/version/cold state, GC/network explanation, product fix
and current ordinary CI pass remain unproved. No second evaluation/probe,
priming/repair/acquisition/source/Git/CI/host/cache/VM/root/cleanup action.
Original inputs/captures/c888/excluded46087 unchanged; evidence0700/0600.
I1 parked/capacity free with findings ownership. D/root own causal/source
disposition; no next queue.
