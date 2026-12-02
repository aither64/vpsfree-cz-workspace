# Selective security livepatch backports

## Goal and current scope

The user's latest correction stops further slow KVM adaptation work but keeps
the KVM fixes that are already complete. Do not treat source preparation alone
as completion: include only CVEs whose entire affected/collateral object closure
already has accepted current CDO evidence, with no pending comparison or source
correction. The count-closed reconciliation at design SHA-256
`23073a94c722a68fa9f7401e3537c000ecdbb460d782fdd331339274382ce8a4`
finds exactly one independent completed addition: CVE-2026-64283 through
`kvm:guest_memfd.o:kvm_gmem_bind@0`. Its bounded subset assembly later failed
to complete parent/CDO local-symbol admission after the final permitted
collector precheck hit another parser defect. Enforce the no-further-rerun
boundary and defer 64283 from this release rather than repair the harness again.
Defer the other nine unchanged cases instead of running more object discovery,
adapting another call site, or broadening source. The user subsequently asked
to address CVE-2026-99312 if possible. That fix is
source-complete and its full-set `kvm_vcpu_reset()` replacement passed CDO, but
the accepted atomic `x86.o` output also contains unfinished 99082 functions.
One bounded 99312-only feasibility/design permitted a source-reviewed
`x86.o`/parent/CDO attempt built without 99082 or any other deferred source.
Design SHA-256
`f7be3db2d77744b6177e706ca11bf5e28707e514270b2834d73a1a80cf63ed36`
supports that exact route: native plus 99312 and one reset-local x86 adaptation,
with `kvm_vcpu_reset@0` as the sole permissible emitted function.
After 64283 was deferred, design reconciliation SHA-256
`62aa8d2ba296c7a57ed08eef262162f9bd8b8a6e7edd9abb1969b0587bf63ef3`
removes guest-memfd from the diagnostic parent. The sole permitted attempt uses
native source/objects for all other KVM constituents, rebuilds only reviewed
`x86.o`, relinks only common `kvm.ko`, and runs one CDO. Any extra compilation,
fixture repair, collateral function, nonzero/no-output result or retry defers
99312 permanently for this release.
The final no-execution Kbuild preflight could not produce that one-object
command plan: top-level Kbuild entered syncconfig and the retained
`kpatch-cc gcc` wrapper reported an unknown compiler. The explicit
no-fixture-repair/no-retry rule therefore defers 99312 without compilation or
CDO. All eleven proposed direct-KVM additions are now deferred from this
release; do not reopen their source, fixture, comparison, descriptor or runtime
work.
Preserve every committed source topic, review and raw receipt, including
deferred rows, without rewriting historical evidence.
This supersedes both the earlier blanket proceed instruction and the brief
blanket exclusion, while leaving the established non-KVM scope unchanged.
In particular, retain the independently implemented and reviewed
CVE-2026-99283 conntrack correction: it is part of the existing 36-CVE scope,
is not a KVM addition, and does not depend on continuing KVM work.

Post-KVM release reconciliation at design SHA-256
`a2a53b5261a261396c132e50b4e8f5076a32a4dfd6974b24de67dfab43a88cd4`
establishes the next release-critical work. Existing `.1` is reusable, but the
corrected ordered CVE-2026-99283 payload changes `.2` and therefore invalidates
the predecessor/supplied-stack identity of historical `.3/.4` artifacts and
captures. At clean head `5338a562...`, first reproduce the retained four-row
producer table `cc4bb209...` without realization. Then realize and structurally
inspect fresh `.2`, `.3` and `.4` serially, stopping at the first failure; never
rebuild `.1`. Source/docs, capture/runtime, publication, integration and
deployment remain separate later gates.

The latest user instruction establishes the operating contract: vpsAdminOS does
not control the workloads its users run in containers, including their VMs.
Preventive livepatch activation and supported reversal must preserve running
workloads and system stability. Do not require customer VM reset, recreation,
restart, workload quiescence, admission denial, or proof of no historical bad
VM state as routine gates. The patch prevents future faulty execution; repair
of damage from a known earlier failure is a separate recovery issue. A concrete
old/new transition incompatibility still makes a fix unsuitable for this
operating contract and must be reported, rather than hidden by assuming control
over users' workloads. Record this rule in the canonical livepatch process.
This supersedes the earlier KVM operational reset/recreation prescriptions;
the approved source selection and source facts are unchanged.

The user previously said **"ok, proceed"** after the narrowed eleven direct-KVM
CVEs and existing 99283 correction were explained. Exact source authority is
recorded in [selection-approval-kvm.md](selection-approval-kvm.md), preserving
the old36-CVE receipt unchanged. That historical approval explains the retained
KVM source/evidence packages; the newer decision above narrows active work to
the already-complete emitted subset and removes unfinished KVM rows from the
release backlog. The independently reviewed 99283 conntrack correction remains
active. The broader additions remain outside scope.

The user's latest clarification is: "I only wanted to add possible KVM-related
CVEs". Preserve the existing 36-CVE selection and limit proposed additions to
KVM-related vulnerabilities on AMD/Intel x86_64. The architecture restriction
excludes unused architecture-specific fixes; it does not request a new
selection across every subsystem compiled for x86_64. The lead's broader
implementation proposal is withdrawn. Its completed audit remains reference
evidence, not an execution backlog.

The source range is unchanged: `v6.12.113` excluded through `v6.12.118`
included, meaning fixes introduced in 6.12.114 through 6.12.118, backported
onto the existing downstream 6.12.113 target. CVE-2026-99283 is already among
the 36; its missing upstream follow-up is a correction to that existing group,
not a proposed new CVE or a reason to broaden the addition scope.

Current scope is **vulnerabilities only**. The user's latest direction,
"ok let's limit live patches to vulnerabilities, backporting also bugs would
make them too large", supersedes the earlier ordinary-bug expansion. A
source-proven security fix does not need a CVE assignment. Ordinary correctness
fixes enter only as necessary exact dependencies of a selected vulnerability
correction; they are not standalone livepatch candidates.

The user also limits this selection to **x86_64 on AMD and Intel CPUs**.
Exclude fixes specific to other architectures or CPU vendors using concrete
source/configuration evidence. Shared code and compatibility or guest paths
that execute on those hosts remain in scope. This CPU scope does not exclude
supported devices merely because they have another vendor. Keep the complete
source inventory for count closure and record architecture exclusions rather
than dropping rows. The reusable guide remains target-parameterized.

The user reopened selection on 2026-11-21 after identifying the invalid
exclusion of CVE-2026-99312 as non-default host virtualization. KVM is usable
from vpsAdminOS containers, so that default-profile rule must not exclude its
vulnerabilities. The earlier "vulnerabilities/bugs as usual" scope was narrowed
by the later direction above. Terminology remains containers in vpsAdminOS,
VPS in vpsAdmin. The lead extended the re-audit to other exclusions based on
default usage, boot-module lists and optional facilities; the user has now
clarified that the desired additions are KVM-related only. Retain that broader
research without promoting it into a proposed implementation. Preserve target applicability and
livepatch feasibility as separate judgments; a relevant fix that cannot safely
be livepatched remains an explicit native-update requirement.

Architect0's corrected criteria and one-file guide brief are accepted. The guide
is committed at c15a03f1 and independently reviewed with no findings; its existing
routers remain unchanged. Implementer1 completed the stable-commit universe and
completed core/memory/security, misc and build/config vulnerability rows;
implementer4 completed the bounded virtualization and hardware packets.
Implementer3 completed all four network follow-ups and one canonical decision
per229 CVEs. Two source defers remain explicit:72341's configured compiler/object
gap and93105's reverted source with no effective interval replacement.
The first row has conditional
mlx5-device exposure; TSO is not a positive source exclusion. Exact family
membership remains frozen at receipt13bb39ab. Architect0 confirmed the
omitted later correction to already selected
CVE-2026-99283 is required. The ordered 4d39 -> ea913 group is now approved,
implemented and source-reviewed at canonical b47511e1, with two target-page
review findings now under narrow remediation. Fresh .2-.4 artifact inspection,
capture and qualification remain required. The
architect also supplied exact-target pre-fix citations for the five proposed
unjoined network security groups. Neither this evidence nor the hardware
packet approves a new source group or payload.
Implementer2 completed the storage/filesystem source packet and its narrow
clarification: all 189 joined rows and 12 routed signals are reconciled.
The ksmbd ACL error path is a candidate vulnerability; the dm-writecache
construction error has an explicit non-security control-boundary rationale.
Original screening and approval
receipts remain historical evidence, not current completeness claims. Owner1
assembled the exact730-CVE domain union, incremental counts against the
approved36, unjoined security groups and ordered source proposal without new
semantic judgments. Aggregate inputs must match the final canonical domain
tables; the first milestone reused stale network decisions and was corrected
without repeating the source audits. The corrected additional694 outcomes are
201 preliminary candidates,194 conditional possibilities,57 native responses,
two unresolved and240 positive exclusions; the separately named unjoined
CVE-2024-21963 adds one native response. These counts are reference evidence
and do not expand implementation scope. The later approval covers only the
eleven direct-KVM sources and the existing 99283 corrective follow-up described
below. No broad additional-source proposal, production deployment, default
integration or advisory mutation is authorized by this correction.

The final master is accepted as source-level proposal evidence at SHA
`c518ba29ca6073277817a6bb72cbe2cac8c9a9c4083b2f7256f23257fa7d2ccb`:
[selection-reaudit-proposal.md](selection-reaudit-proposal.md). It preserves
the exact 36 approved CVEs and four prerequisites. No additional payload is
authorized by accepting the research packet.

The network source-reference correction is accepted at packet8ce6678c: the RDS
pair is92143 ->074bb, with exact result/parent blob continuity. The CALIPSO
fix929dc remains independent. Owner1 incorporates that corrected authority in
the master and reruns the final invariance checks without changing counts or
inferring source approval.

## Approved KVM source selection

**Historical source record with a narrowed active subset:** source selection
alone does not make these eleven rows active. The latest user decision retains
only the rows whose complete emitted-object closure is already accepted and
defers the unfinished remainder. The exact subset reconciliation is recorded
separately; this table remains source authority, not a readiness claim.

The proposal label `VIRT-14-99283-r1` is withdrawn. It was an internal research label,
not a kernel version, release name or approved scope. The table is retained as
source-reference history. It combined eleven KVM CVEs with three related
IOMMUFD/vhost CVEs (74520, 74713 and 97988) and the existing99283 correction.
Do not automatically select those supporting-subsystem fixes merely because
they are under the virtualization audit. Establish their relevance to the
requested KVM use before proposing them. The hundreds of other domain results
are outside the current additions request and are not queued for implementation.

The approved list contains eleven CVEs in KVM itself: four preliminary
candidates and seven conditional cases. These are source-selected additions to
the existing36, not yet implemented or qualified fixes. The three IOMMUFD/vhost rows
above are not part of this direct-KVM list.

Exact target: Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa`, configured
6.12.113 on AMD/Intel x86_64. The source identities below are taken unchanged
from the accepted master at `c518ba29...`; its upstream mappings and the
[virtualization packet](candidates-virtualization-reaudit.md) retain the full
source and transition analysis. The user's approval selects these sources for
technical work; it does not establish that all eleven can safely ship as
livepatches. The stable source range remains6.12.113 excluded through6.12.118
included. No other-architecture fix is included.

| CVE | Exact stable source | Current result |
| --- | --- | --- |
| CVE-2026-31592 | `25c85d5831201391fb920d51067c6d93cce55348` | **DEFER**; `svm/sev.o` has no CDO result |
| CVE-2026-46032 | `af79992ecdb6817970d757fb5d853b8d9b55a0d6` | **DEFER**; accepted SVM output co-emits incomplete 46071/98863 |
| CVE-2026-46059 | `f9197a9dd1408e203147326139122f9c5312ce9c` | **DEFER**; accepted SVM output co-emits incomplete 46071/98863 |
| CVE-2026-46071 | `11d347b7edf5093d69aca72317300798a32bfd6b` | **DEFER**; required `svm/svm.o:svm_copy_lbrs` has no CDO result |
| CVE-2026-64283 | `e4683654881f3303ab286e45df6f91c0675d867c` | **DEFER**; source/CDO/parent exist, but bounded local-symbol admission exhausted its no-rerun collector limit |
| CVE-2026-64513 | `a7277b66511983b57e345c0fba21f1810fd07c0f` | **DEFER**; `lapic.o:apic_update_ppr` has no CDO result |
| CVE-2026-68081 | `f42669f931a6f45e5918cf5e99989b9a6c65e655` | **DEFER**; atomic VMX output co-emits the Intel half of deferred 98863 |
| CVE-2026-98863 | `1e231eedb0c5aafdc8d96a816ec75554aa69004d` | **DEFER**; AMD half is entangled with incomplete 46071 |
| CVE-2026-99082 | `7fd4e64f4bbc8c35ae8f0d2a1fb5b77a76d5b4fd` | **DEFER**; MMU corrected output and 28 of 33 carrier comparisons are absent |
| CVE-2026-99176 | `f0c077c36fda9d498db39199e3997860e985efc8` | **DEFER**; same atomic VMX/98863 co-emission as 68081 |
| CVE-2026-99312 | `f55a3e4e08dc004b4bab7c1e9323d7e7e96e266a` | **DEFER**; pure-parent dry Kbuild entered syncconfig and retained wrapper reported unknown compiler; no fixture repair/retry allowed |

Three other target-applicable KVM CVEs require native updates under the
accepted assessment:46014 changes an initialization-consumed MSR catalog;
98715 changes persistent per-CPU SVM layout/state, and98714 requires that
ordered correction. They are not proposed as livepatch additions.

Preserve each group's named active-state, mixed-generation and reversal
conditions. A target adaptation may preserve the approved canonical semantics;
it must not import unrelated refactors or introduce a replacement fix algorithm.
An additional prerequisite or materially different response returns for an
explicit scope decision.
No production activation, integration or native-upgrade operation is authorized
by this source selection.

The accepted [KVM implementation brief](design.md#kvm-implementation-brief-approved-direct-kvm-fixes)
at current design SHA-256 `5bae695f1bbb0a5ca033309e2f1a50cc2dd88ada8b3a3a5fd7dec9cda650f6d4`
places these sources in additive 6.12.113.5 above the final corrected .4.
Separate AMD, common and Intel source packages precede shared catalog/oracle
assembly and exact producer inspection. The first AMD and Intel units prepare
faithful canonical payloads independently; they do not freeze descriptor ELF
closure, shared helper interfaces or the provisional predecessor identity.
The corrected interface reuses the existing lifecycle and validator for ten
KVM oracle identities and thirteen AMD/Intel rows. All make only the literal
claim `persistent KVM_RUN VM continuity`: the same owned VM progresses across
native, forward and reverse boundaries. A bounded opt-in loop extends the
existing smoke tool while preserving its no-argument consumer. No nested,
SEV/LBR/SMM, guest-memfd or APIC path execution is claimed; those specialized
claims remain source/transition/emitted-object gates, and generic progress
cannot override a demonstrated transition hazard. No capability-only success
or new virtualization harness is introduced. One combined affected-object pass
still waits for the complete KVM source union so common header changes cannot
leave vendor carriers out. The KLP-first/late-module check remains one
final-capture check.

The latest workload-ownership instruction supersedes the prior reset/recreation
and admission-held reversal prescriptions in that brief. Forward convergence
provides prospective protection. Existing bad state and historical 68081
page-pin leaks are not preventive-activation gates. Qualification uses our own
disposable workloads to prove continued operation, clean forward and supported
reverse convergence, and system stability; it must not assume authority to
restart customer VMs. Architect0 reconciled the
[state-contract note](candidates-kvm-state-contract.md) and permanent process
brief under a2596405. Owner3 implements the root-written rule in process.md
alongside the independent conntrack correction, in separate logical commits.
Exact artifact and runtime proof remain required.

## Separate correction to existing CVE-2026-99283

This CVE is already one of the approved36 and is not a KVM addition. Its
authored payload includes stable `4d39a039d0b7737f8475c2431f18572b3b186a3b`
but omitted the follow-up `ea9137859d913a21aab5a3fe06414890159793a7`. Both
are in6.12.117 and affect the same conntrack function. With ESTABLISHED tuned
below UNACK, the first fix can extend a non-closing-RST connection timeout;
the follow-up prevents that regression. This is an incomplete source group,
not a newly added CVE or evidence that the first patch was copied incorrectly.

The user's latest proceed instruction also approves the explained order
4d39 ->ea913, recorded separately from the eleven added CVEs in the new
approval receipt. The correction is independently implementable from KVM.
The original first-only payload was incomplete. The accepted ordered pair is
now implemented and independently source-reviewed at b47511e1. It changes
.2-.4 producer identities and requires fresh production, inspection and
qualification. Review found stale target-page artifact claims and operational
conditions that contradict the user-workload rule. The one-page correction is
committed at 5338a562 and verified directly against both review findings,
with strict documentation checks and normal hooks. Known failures retain their
recovery path; routine historical-state proof and user socket recreation are
not activation gates. Old module evidence must not become acceptance of the
new candidate by a documentation edit.

All eleven KVM source payloads are prepared in accepted isolated K1-K3 topics.
K4a's persistent generic KVM_RUN helper is committed and independently reviewed
without findings. All ten thin oracle interfaces are also committed and
independently reviewed without findings; source and descriptor ownership remain
unchanged. K4b may
discover the complete combined affected-object closure from the pinned native
target, sharing one native preparation and retaining exact header dependency
expansion. This produces provisional object evidence only, with no linked
module, capture or runtime claim. Final descriptors and shared .5 assembly
still depend on that evidence; full producer work waits for a coherent reviewed
head. The target-page findings are resolved; this does not establish current
artifact inspection or runtime qualification.

The corrected KVM object brief restores original ZFS/Kconfig integration and
ARCH=x86_64, then requires exact native/patched configuration and generated-file
equality. One supported vmx/vmenter.o build must naturally produce the offsets
header and preserve that authority before the remaining 48 constituents run.
Reuse the first object; do not change selected fixes or accept a reduced config.
Before another staged run, exercise all receipt-only commands under the imported
producer environment without compilation. Resolve host diagnostic tools outside
that environment or by validated absolute paths; preserve its build PATH.
Receipt/setup repairs stay within K4b ownership, while substantive input,
configuration, Kbuild and CDO failures retain the stop boundary.
The accepted host-context/plugin amendment `e1dec5e2...` binds Nix build/temp
roles to one exact owned attempt root with purity enabled. Reuse attempt8's
proven full preparation and pass the external pinned stackleak through the
existing GCC_PLUGINS_CFLAGS interface. Incremental prepare must regenerate
affected target commands before the fresh representative. Pinned objtool is
selected explicitly with command/dependency proof. Preserve failed outputs;
freshly emitted byte-identical objects/headers are allowed when new command
receipts prove their inputs. Host helpers are distinct from forbidden
kernel/module link and modpost execution.
Every constituent must retain its owning Kbuild module context, including the
shared virt/kvm sources listed in arch/x86/kvm's kvm-y. A compiled physical-path
goal without MODULE/name/objtool membership is not equivalent merely because
it emitted an object. The accepted owning-Makefile amendment `498d2ad6...`
uses lexical `arch/x86/kvm/../../../virt/kvm/<name>.o` goals through normal
top-level Kbuild. Audit and reuse the 39 architecture objects; preserve the ten
rejected shared outputs, prove corrected kvm_main.o first, then rebuild the
other nine. Require module identity, pinned plugin/objtool and one-to-one
physical-path receipts before carrier/CDO work. Do not rescue the mismatch
with manual flags or an absence-based objtool exemption.
Native ownership and the 37-carrier selection now pass. Patched replay must
also receive the complete prepared generated-header inputs; matching config
alone does not establish that boundary. Accepted brief `9d2d28a5...` derives
exactly 24 headers from the 37 native dependency records and establishes that
the approved changes do not affect their generators. Transfer only that set
with hash/mode/config equality before patched kvm_main, then the other 36/CDO.
Preserve and reuse the accepted native inventory; no patched prepare is needed.
That transfer and the first patched compiler/objtool pass are complete. CDO
must now use source-proven parent and symbol-table roles for the configured
KVM modules; the hardcoded vmlinux parent cannot resolve their local symbols.
The cached modules lack STT_FILE authority. Accepted brief `3a52d1ed...` and
release `19104d22...` permit grouped native and patched diagnostic links of only
kvm.ko, kvm-amd.ko and kvm-intel.ko. Native49 must remain unrecompiled and
unchanged. Normal patched Kbuild creates required metadata; the earlier direct
kvm_main proof is preserved but does not substitute for its missing .cmd.
Natural module prerequisites are allowed with frozen input/tool checks. No
kernel, unrelated-module or livepatch-module link is included.
Without vmlinux.o, both passes use diagnostic modpost warning mode; their .ko
outputs are non-loadable parent-symbol evidence only. Generated KVM-only
modules-only.symvers tables must be identical and exact configured rows, and
every strong external import must resolve uniquely in the immutable full
configured table. That full table remains the global CRC and CDO input, never
a claimed generated result. Any other diagnostic or unresolved conflict stops
before CDO. Preserve all49 unchanged constituents and existing composites.

The existing implemented scope is 36 CVEs plus four non-CVE prerequisites. The user
approved adding the existing 99249/4b and signal-guard/4a52 patches before the
already selected 99244/30b. See [selection-approval.md](selection-approval.md)
for exact sources and approval wording. Existing upstream fix logic is required;
target-specific adaptations need a visible diff and faithful semantics. No new
replacement fix algorithm is authorized.

The retained ordered release plan is BASE fixes in `6.12.113.2`, approved 99270 plus
lifetime preparation in `.3`, then complete 99288 in `.4`, above existing `.1`.
The added 99249 source belongs with the 99244 group in `.2`. Lifetime convergence
precedes lookup activation; reverse `.4` and converge before `.3`. Artifact and
operation qualification remain binding. No merge, native upgrade, deployment,
advisory work or lifecycle action is authorized. Earlier planning passages below
are historical.

User additionally supports consecutive batches to enforce transition order.
B4 documents existing additive convergence/reversal mechanics, truthful partial
versus complete correction and per-stage qualification. D5 `.2` production and
D4b isolated reqsk source preparation can proceed independently. Final D6 joins
`.1` through `.4`, upgrades supplied-stack oracle adapters as needed, and uses
tip `.4` development-short followed by a tracked release-selector revision,
with independent final review before each long campaign. The public older-boot
manual qualification uses that final captured set in a disposable guest; it
requires no private fleet evidence.
Investigate the existing security-advisory selection policy and vpsAdminOS
livepatch workflow, then suggest a reusable process joining them. The process
must present CVEs and source fixes for user approval before backporting and must
surface important skipped fixes and residual exposure. Do not import all stable
patches. The first later execution targets 6.12.113 using fixes through 6.12.118.
The user approved the revised layered proposal with "ok, proceed". Implement
the optional guide and research the first approval packet. Payload authoring
requires the subsequent exact fix selection; no deployed batch or vpsAdmin
writes are authorized.

## Current artifact-to-qualification sequence

This sequence is parked during the user-directed selection reevaluation.
The focused d74 capture verified all four retained producers. Exact ZFS and
the module aggregate were realized under the bounded dependency exception,
without rebuilding Linux, kpatch or livepatch producers. The subsequent dry
graph stopped on an overly broad admission predicate that matched generated
runtime-manifest derivations. Neither focused AMD VM row ran. Preserve the
capture, result roots and terminal receipt; do not retry the rows while the
selection scope is being revised. Their eventual resumption must distinguish
generated metadata from the exact producer derivations.

All four modules passed producer and structured inspection at reviewed H886666660
on fixed52eb/old lock. The complete installed stack also passed exact identity,
lineage and71-function disjointness comparison. These receipts remain immutable
and establish no runtime qualification.

Architect brief324b29fd is accepted and its rebase preparation is complete.
All12 feature commits replayed equivalently onto staging30565844 as f37451a;
the single upstream lock update is the only final-tree difference. Exact H886
and publishedf44 remain preserved historical boundaries. All four producer
derivations, outputs, complete direct-input ledgers and recursive requisite
graphs are unchanged, so no rebuild or repeated artifact inspection is needed.
Reuse those immutable artifacts and their original inspection evidence. The
new source/lock still requires its own capture and ordinary/runtime checks.

Source/input/artifact reconciliation and the one-page status update are complete
atabc86902 after the verified narrow review remedy. Documentation/history
review and current-lock E2 quick checks are complete. Publish the chosen clean
development-short head and
capture the complete stack at that exact head. Publication of abc86902 is done;
the first workflow stopped on absent rebased push-base history. The exact-SHA
retrieval and receipt correction passed focused checks and affected review at
5c2bf6be, now published with exact remote proof. Its automatic push campaign
selects84 dedicated rows but no ordinary target because only workflow/test
files changed. The user approved the necessary continuation after the exact
replacement request. Push qualification44873114136 was cancelled and its
cleanup completed before one manual exact6.12.113 dispatch44877606633 at the
same reviewed head. This selects both required workloads. That attempt passed
capture but failed consumer admission on missing exact producer store paths
across runners. Accepted E3 design123187e1 uses the existing signed cache and
a separate branch-scoped livepatch profile's retained generations; owner1
implements only workflow, existing test and process documentation changes.
Disposable cross-store transfer/retention and missing/corrupt refusal have
passed. Final focused check and all four affected independent review lanes
passed at0091e151. The reviewed repair is published with exact remote proof.
Automatic qualification was stopped early and cleaned up before one exact-kernel
combined manual campaign44889580909. Its uploaded plan confirms the four-member
stack,84 dedicated rows and one ordinary target set. The capture job and its
real public-cache proof passed; exact receipts are reconciled, ordinary consumer
verification passed. The campaign is now terminal:12 dedicated jobs succeeded,
the AMD BPF atomic-fetch oracle failed after its VM started, and71 dedicated
rows were cancelled. Architect0 proved an incorrect test-run Ethernet-header
comparison before the BPF livepatch loaded; the accepted one-helper brief is
released to owner0 in an isolated checkout while owner1's evidence recovery
keeps main frozen. Strict payload/header/socket checks remain. The campaign's ordinary row
failed preparation of98 tests after successful capture verification, with no
completed test results. Separately, ordinary0091 CI failed during test
preparation after the build/cache job passed; no VM or test case ran. Accepted
read-only diagnosis and focused source builds have resolved the causes without
a compiler or TestRunner change. The exact bootstrap/compiler/helper built
successfully. The manual artifact identifies the missing vpsadminos kernel-
selftests directory in the selected6.12.113 source. The original run built that
selftest successfully at6.18.49, so its cause is separate. Accepted brief80be1e73
preserves that owning unstable kernel in the test itself; owner4 implements it
independently, with one final combined-head inventory. Accepted runner3 evidence
proves Nix log-finalization crashes with Disk quota exceeded shortly before the
normal failure. Establish adequate runner store headroom under existing
infrastructure procedures before the next publication/broad CI run; no new
logging subsystem or source workaround is needed. Capture and dedicated
qualification are independent of these preparation failures.
Both one-file candidates passed focused checks and are combined at clean
d74e4bd56a13cb18df2c0e1a3d2e995f622e6287, preserving twelve logical commits.
The final component check and closed inventory passed at this head; the exact
one-row classification change is proven. Affected review passed all four lanes
without findings; retain unchanged helper/producer evidence. Run the two focused
AMD semantic rows from one new exact-source capture before publication, using
the existing local TestRunner path and serial first-failure stopping. This does
not replace the full exact-head campaign.
The accepted default-runner snapshot has materially improved free space but
does not establish a build-growth budget. The existing trusted runner4 address
route also passed, with idle headroom observed. Recheck admission immediately
before publication.
The bounded read-only work does not add an infrastructure feature or authorize
cleanup, host-key changes or deployment.
Complete current-lock ordinary CI
and the full short campaign, then the existing tracked selector-only release phase
with its affected review and exact-head capture. Later input changes require
affected verification; old-lock qualification is not a substitute. Integration
into staging and rollout still need their separate explicit authorization.

## Affected repositories

Implementation: vpsadminos workflow and numbered batch descriptors, canonical
payloads, operation oracles and target-page coverage. Linux is an authoritative
source and may receive necessary approved-source adaptations on isolated dated
feature refs from exact1dfea587. security-advisories remains read-only policy
reference. Native kernel catalog pins/version refs remain unchanged.

## Approach and decisions

Architect owns bounded investigation and design.md. Lead coordinates scope,
acceptance and user communication. Existing team is retained; user explicitly
requested daybreak-blue for the team. Apply it through supported configuration,
preserving role purposes, access and effort. No merge/deployment authorization.

## Workflow independence

User clarification: livepatch creation and advisory reporting cover the same
issues/patches but must remain independently executable. Share selection policy
and optionally reusable CVE-to-fix evidence. Neither requires the other's
artifacts, API access, drafts, publication or completed batch. Standalone
livepatch candidate approval must remain possible.

## Compatibility and deployment

Design must bind each batch to exact kernel source/configuration and existing
cumulative livepatch state, assess patch dependencies and runtime safety, retain
unsupported/uncertain cases, and describe rollback limitations. Later deployment
uses existing approval and verification procedures.

## Documentation

User explicitly wants reusable livepatch-batch instructions directly in
vpsadminos. Keep reporting instructions in security-advisories; the livepatch
procedure must work without that checkout or reporting steps.

Readers: kernel/livepatch maintainers and advisory operators. Current proposal
and evidence live in design.md. Reusable runbooks should remain with their owning
projects and link the existing selection and livepatch procedures.

## Verification

Inspect current documented commands and contracts. No kernel builds or runtime
changes for this proposal. Candidate selection and technical safety are separate
conclusions; builds alone must not prove CVE remediation.

## Layering correction

User prefers building on top of the existing vpsadminos livepatch process for
flexibility. Revise the proposal toward a separate security-backport preparation
guide which outputs approved fixes/provenance/dependencies into the generic
process. Keep generic batch creation and qualification independently usable for
arbitrary selected fixes. Do not insert universal security/advisory gates into
that generic process or template. Permanent new instructions remain in
vpsadminos; minimal navigation pointers can connect the guides.

## Execution authorization

User: "ok, proceed" following the layered-guide proposal. Execute B (optional
vpsadminos guide) and C (standalone candidate packet) independently from the
accepted design. This authorizes feature work and research, not integration into
vpsadminos staging, deployment, advisory actions or as-yet-unselected payloads.

## User addition: durable addressed-issue coverage

User requires writing vpsadminos documentation of addressed issues/CVEs as part
of backporting, so later security-advisory work can find it quickly. Extend the
layered process using existing per-kernel target pages/template with a readable
issue/CVE-to-first-fixing-livepatch/source-fix lookup. Keep content correctness,
qualification and actual deployed activation distinct. Non-CVE issues and later
CVE assignments must preserve original fixing provenance. This authorizes a
small coverage-focused template/process enhancement, superseding the earlier
unchanged-template boundary for this addition only. It does not select any
candidate fix or authorize batch authoring, integration, deployment or advisories.
Architect owns bounded A3 design update; implementer0 will own B2 docs/checks/
commit/evidence. Independent final review is required for the new deliverable.

## Selection approval and CVE-2026-99288 correction

User: "okay, selection approved, proceed". Lead interpreted the recommended
BASE-33 and stated optional SCTP remains excluded; no ALL-PROPOSED-36 grant
was inferred. User then challenged omission of CVE-2026-99288 and explicitly
said "I'd like that one to be fixed", asking whether livepatching it is unsafe.
Requested scope is BASE-33 plus99288, with safety assessment still mandatory.
No payload work started before this challenge. Lead acknowledged that breadth
and hot-path/function count alone did not support native-only classification.

Focused source/design reassessment is owned by implementer4/architect0;
implementer1 preserves r1 and prepares corrected r2; implementer0 clarifies
reusable assessment guidance without touching payloads. First finding:99270
is a semantic timer-stop prerequisite for99288, correcting the original
closure-only note. That source is outside approved BASE-33 and was not
explicitly named by user; lead will handle the concrete additional scope only
after complete pair safety/readiness evidence is prepared. No silent prerequisite
or native-version change. Other approved work remains available once a sufficient
implementation brief is settled. Integration/deployment/advisories remain outside
authorization. No unsafe technique is authorized by selection approval.


## Exact prerequisite approval received

The user approved CVE-2026-99270 stable f7fba81b00699360f96ed7d9a47b8c801e74c6f9
as the required prerequisite for requested 99288. This supersedes earlier
pending-source passages, preserves the optional SCTP exclusion and ordinary
safety gates, and releases the staged source preparation. Architect owns the
existing-schema partial-stage/whole-stack brief; implementer3 owns isolated
D4b source/payload/oracle work, implementer0 retains D5 assembly, implementer1
owns the bounded r3 research-record reconciliation. Main retains approvals,
acceptance, user-facing writing and final review invocation.


## Approved 99244 prerequisites

D10 source assessment established ordered prerequisite99249/4b47107f1a80c809c80093e872bcaccdbae13db4
then non-CVE4a52a339587ed193e1d956c9d609283ae3f7a377 before selected30b. The user
approved these exact prerequisites on 2026-11-19, then required existing kernel
patch logic rather than an invented replacement fix. Scope is 36 CVEs and four
non-CVE prerequisites. Implementer2 owns canonical-chain reproduction, bounded
source-faithfulness/async-consumer proof, explicit adaptation differences and
focused two-function admission before D5 integrates the accepted handoff.
Global inline caller expansion is unsupported; a failed faithfulness or closure
proof stops implementation. The earlier diagnostic32 producer is terminal and
is not final source, artifact or qualification authority.

The D10 oracle also needs a meaningful ordinary reaper path. The existing case
reaped its only child before namespace init exited. Owner2 may extend the one
retained D9 shared helper with live-descendant init teardown, bounded progress,
cleanup and transition health, then select that operation through distinct
99249/99244 wrappers. This proves ordinary teardown progress; source review
establishes the freezable-wait semantics, and no actual suspend/freezer cycle is
claimed. Other operation cases and framework/lifecycle policy remain unchanged.


## User addition: normal regression CI on the livepatch target

On 2026-11-19 the user required normal CI for a newly added livepatch to use its
target kernel and active patch, in addition to the routine latest-stable run.
Scope is affected targets and their required predecessor stacks, not all old
kernels. Architect0's E1 brief at design digest12525de9 is accepted and released
to implementer1 after accepted C4 and fresh capacity confirmation. Extend existing
discovery/capture/CI/test configuration; reuse ordinary ci selection and record
reason-labelled exclusions. Test identity, exact captured module activation and
every real reboot must be verified rather than assumed. Dedicated livepatch
qualification and the review-before-long-campaign boundary remain separate.


## Completion boundary after source assembly

The complete `.1`–`.4` source handoff is accepted at pre-consolidation head
`63db98eaa34a8cbe6b65e618e382e63c8f73844d`. Implementer0 owns D15's
content-preserving consolidation of unpublished cause/fix history; preserve
published f44 and every supported path. No migrations or later externally
consumed batch revisions were found. Independent final history review remains
mandatory after the final corrected source and quick checks.

D16 found that the canonical 99298 extack string can outlive its livepatch
module during an unpatched sleeping ACK. D17, owned by implementer3, must adapt
the existing approved hunk with the target's caller-owned extack buffer while
preserving predicate, error, message and NULL-extack trace behavior. All emitted
message-pointer lifetimes require object/relocation proof, including copied
unchanged literals. No new fix algorithm, source prerequisite or CVE selection
is authorized by this adaptation. Source ambiguity or broader closure stops it.
D15 is accepted at tree-equivalent5ee218417 and its main window is released.
D17 may prepare its assigned OS edits there after focused proof; writing and
short commit-window acceptance remain before staging.

Final H must include the consolidated source and accepted D17 correction.
E1's metadata-only partition and planned topology checks run at that clean H;
physical capture is not their dependency. Producer/inspection release, final
independent review, publication, capture and long campaigns retain their
separate boundaries. Neither the source handoff nor history work authorizes
integration, deployment or session lifecycle actions.


D17's faithful existing-fix adaptation is accepted at OS81b4a749 and published
Linuxf62db2f. The source/object proof resolves the escaped-message lifetime
issue; final module/runtime proof is still required. Owner0's D15 follow-up
folds this caused repair and refreshes the full ordered source replay, page
proof and final-H planned producer/input identities. This is the last source
preparation dependency for E1's metadata-only checks, not artifact capture.


Final source H is accepted at `20dbed78efd62fc0cb2e7c355d228821d776d7e3`
after the caused D17 fold and one refreshed complete replay. E1's remaining
metadata-only inventory and current focused/aggregate quick checks are released
first as one bounded batch. Expensive artifact realization remains separately
held until that batch is terminal, avoiding a build on an unresolved CI fixture
or configuration contract. This sequencing changes no selected source or final
review/qualification boundary.


## User steering: CI and flake complexity

The user questioned the large ci.yml and flake.nix changes and asked their
purpose. Root measured +460 workflow lines and +784/-66 flake lines, split
between actual-catalog/stack qualification fixtures and E1 selector/boot-gate
checks. The functional requirement remains affected-target ordinary CI with
one exact captured stack, plus unchanged latest-stable CI and dedicated
qualification. Architect0 owns bounded E2 assessment: reuse existing capture/
workflow interfaces, remove duplicated orchestration and redundant fixtures,
and keep flake as small wiring where practical. Code relocation alone is not
complexity reduction. E1 implementation/verification is parked during this
assessment; source scope and all capture/runtime/review safety gates remain.


The user made the structural requirement explicit: split the existing large
flake.nix across focused files, preserving output interfaces and derivation
identity. They also asked about duplicated ordinary suites when affected target
matches stable. The current draft has no dedup; E2 must assess a simpler
single verified ordinary execution for identical configured target/module state,
retaining full ordinary test coverage and separate transition/oracle tests.
Different kernel versions/configurations still require distinct affected-target
coverage. Normal boot autoload defaults must not be mislabeled as a deliberately
unpatched baseline.


The user's follow-up proposes standalone livepatch CI and asks for the simplest
recommendation. Root recommends extending/reusing the existing standalone
livepatch pipeline for one shared capture, ordinary target regression and
dedicated qualification; ordinary ci.yml stays effectively unchanged. Same-target
cross-workflow dedup and default-CI ordering coordination are deliberately
excluded initially. Coincident kernels can cause repeated ordinary workload,
but the standalone run proves the exact capture active. This supersedes the
earlier exploratory dedup goal and avoids a new orchestration mechanism.


The user challenged the same-kernel duplicate-run recommendation. Root corrected
it: normal CI with the same configured kernel/livepatches supplies ordinary
regression coverage; require a narrow successful-autoload/readiness assertion
because default boot does not abort on loading failure. The standalone workflow
adds ordinary workloads for a different target and retains dedicated mechanics
qualification. This supersedes the previous always-two-runs simplicity tradeoff;
E2 must keep reuse simple and reconcile module/evidence identity without another
pipeline or cross-workflow scheduler.


## E2 implementation released

The user explicitly said "ok, proceed" and "proceed". Root accepted the complete
E2 brief at design SHA d2f44b367304dd27e065a0ed164e444651b21197ce85a4c6893aad9802dd2e17
and assigned owner1 one complete consolidation package on H2. First split the
whole flake and prove preserved outputs/producer identity; then simplify to one
standalone capture pipeline, policy-aware normal-CI readiness and conditional
older-target ordinary coverage. Remove redundant fixtures/orchestration, retain
all supported ordinary/dedicated coverage, and carry source/tests/docs/checks/
commits/evidence through final review preparation. Artifact realization remains
separately held. No integration or lifecycle authority is implied.


## User addition: nodectl/nodectld packaging isolation

The user requested an implementation plan so that unrelated vpsAdminOS updates
do not rebuild and restart vpsAdmin's `nodectld`. Architect0's complete brief is
in `design.md` lines 17867--18075 (design SHA-256
`f8330d04b75ea09ab89edb0a18066c875bc51e8d37054959af58052241374d27`).

The source leak is owned by vpsAdmin: its Ruby source-gem helper currently
passes the complete vpsAdmin or vpsAdminOS repository as each local gem's
source. The implementation therefore changes vpsAdmin only. It will filter the
six actual gem source trees and their exact shared files, preserve every real
package/dependency/configuration input, and add the generated nodectld
configuration as an explicit restart trigger for both systemd and runit.

One implementer will own source, focused identity/refusal tests, service
semantics, documentation, quick checks, commits, review fixes and the final
evidence packet. After mandatory review and the focused realized check, a
separate staging verification will activate one unrelated vpsAdminOS change and
require the nodectld PID, command/run path and nodectl target to remain stable.
Adoption and rollback may each restart nodectld once. No implementation,
publication, deployment or integration is authorized by this planning step.
