# Vulnerability-selection guide correction: accepted final review

Report `e2c1c2ab-83b7-43e5-88dd-2c7ccb36a41d`, assignment
`11b26ee3-d216-42a8-b971-72e38f459401`, reviewer0 with retained
`gpt-daybreak-blue-latest` / `xhigh`, purpose review, access read_only.
Root accepts PASS with no Blocking, Important or Advisory findings.
No fallback, remediation or repeated checks were needed.

Reviewed head `c15a03f1c0cc0af8970d5c6547f051b80f508d3f`, tree
`a8a46b066a6f8057705c7c39c603ab3ba480c532`, base
`30565844b628eda7af39e1f540dee9f05558146c`; affected predecessor
`d74e4bd56a13cb18df2c0e1a3d2e995f622e6287`. Risk HIGH because the guide
governs vulnerability selection. General, Scope/proportionality and
Risk/compatibility all passed; Architecture was not triggered by this
prose-only correction. No issue was found outside the assigned lanes.

The one-file 45+/4- change keeps vulnerability-only selection, including
source-proven security fixes without a CVE and exact necessary non-security
prerequisites. It requires positive evidence for exclusions, treats supported
container KVM and other optional facilities as applicability questions, and
separates relevance from livepatch suitability. Ordinary bugs are not standalone
candidates. Direct exact-fix routing, exact source-group approval, source
faithfulness, dependencies, active-state safety, native-update residuals and
advisory independence remain intact.

All seven documentation conclusions passed: reachability; audience/owner/home;
durability; source fidelity; prerequisite/failure/recovery preservation;
applicability/retirement; and authority/links/writing. The existing process and
skill routers remain byte-identical to d74. This initiative's AMD/Intel x86_64
scope belongs in plan/state, not hard-coded reusable guidance. The superseded
broad-bug draft was never committed.

Reviewer inspected the complete twelve-commit series and final diff. Only the
first logical guide owner `6dd897c18ec0699c3e09e1acbb8dcd5c6742c3a0` changes;
the other eleven remain range-equivalent. Final artifact-status documentation
still follows producer admission. No obsolete/fixup/WIP implementation,
migration, schema/persisted-format change, lock/native-pin/payload/order change,
or repeated generated/dependency stream remains. The dated backup retains d74;
remote feature remains consumed 0091e151, and c15 is unpublished.

The reused strict MkDocs, hook and focused scope/link receipts establish
documentation integrity only. This review does not close the semantic source
audit, approve CVE-2026-99312 or another source group, or establish payload,
artifact, runtime, publication, integration, advisory or rollout results.
See [review packet](review-packet.md) and
[implementation evidence](package-b-evidence.md).

# Package B final review

Reviewer: `reviewer0` (`gpt-daybreak-blue-latest`, `xhigh`, retained review purpose)

Lane: General

Risk: medium, bounded maintainer documentation for security-fix selection. The
change has no runtime, schema, API, deployment, payload or enforcement effect.

Repository: `vpsfreecz/vpsadminos`, target `staging`

Reviewed range:
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf..12ed120956007c627c4e9596c553ea87814e0fde`

## Findings

### Important (General): source-reference corrections can bypass exact selection approval

At commit `12ed120956007c627c4e9596c553ea87814e0fde`,
`docs/os/livepatches/security-backports.md:132` makes exact stable fix commits
part of the approval packet, and lines 147-159 bind approval to the exact
proposal, target and fix groups. Lines 161-163 then exempt any
"source-reference correction" that is judged to preserve scope. Correcting a
wrong commit reference can change the selected source bytes, prerequisites,
target applicability and payload while leaving the named CVE/fix group and
high-level response unchanged. Payload authoring could therefore proceed from
a source object the user did not approve.

Narrow the exception to bibliographic or link corrections that preserve the
same source object and content. Require renewed selection approval when a
corrective commit, source object or selected payload changes, even if the issue
name and intended response stay the same.

### Important (General): the approval packet does not preserve the required livepatch-suitability result

`docs/os/livepatches/security-backports.md:103` requires every candidate to have
one of `candidate`, `conditional`, `native_update`,
`unsafe_or_unsupported` or `unassessed`. The required packet fields at lines
130-138 have no separate suitability field, and their disposition vocabulary
omits `unsafe_or_unsupported` and `unassessed`. The residual-risk table at lines
195-202 then treats `unsafe_or_unsupported` as a disposition. An operator
following the packet table cannot record consistently whether a skipped fix is
known unsafe/unsupported or still unassessed, separate from the selection
action. This weakens the requested visibility of unsafe and uncertain skipped
fixes.

Add a required `Livepatch suitability` field containing the five exact results,
keep the selection disposition as a separate field, and align the residual-risk
table with those two concepts.

No Blocking or Advisory findings.

## Whole-branch conclusion

The complete range contains one focused commit,
`12ed120956007c627c4e9596c553ea87814e0fde` (`docs: add security livepatch
backport selection`), with 221 insertions in three documentation/router files.
The guide and its two discovery pointers form one logical, independently
reviewable documentation change. The commit message describes the final result
and rationale and follows repository conventions.

No obsolete approach, fixup history, transitional implementation or unused
compatibility path remains in the base-to-head series. There are no migrations,
schemas or migration lineage. There are no dependency, pin, channel, generated
artifact or other repeated update streams. No consolidation is required.

## Scope, placement and fidelity

The implementation is proportional to the user request: it adds one reusable
guide and two routing pointers, without adding an engine, schema, registry,
runtime gate, advisory prerequisite or permanent first-run CVE census. The
generic process and template remain intact, and exact manually supplied fixes
retain the direct path.

`docs/os/livepatches/security-backports.md` is the correct owning-project home
for a maintained livepatch-selection procedure. Maintainers can reach it from
the root README's documentation entry point through the MkDocs `Kernel
livepatches` release-process entry, from the new pointer in
`docs/os/livepatches/process.md`, and directly through
`skills/manage-livepatch/SKILL.md`. The external CVE-selection policy remains
authoritative in `security-advisories` and is linked rather than copied. The
guide keeps advisory dossiers, vpsAdmin reads, drafts and publication outside
the standalone livepatch path. Existing provenance, qualification, activation,
rollback and recovery instructions remain owned by the generic process and
target page; the additive change moves or removes none of them.

Subject to the two Important findings, the guide faithfully covers generalized
target/source ranges, pinned provenance and dependencies, preliminary
suitability versus later qualification, exact pre-payload approval, important
skips and residual responses, and handoff into the existing generic process.

## Verification and residual gaps

The review inspected the repository instructions, session plan/state/design,
evidence packet, complete commit series and diff, final files and entry points,
the existing livepatch process/template/target page, and the referenced
security-advisories policy. The final worktree and local remote-tracking feature
ref both resolve to the reviewed head and the worktree is clean.

The packet records passing whitespace, link, strict MkDocs, Nix dry-graph,
Overcommit and commit-hook checks. The reviewer did not rerun builds or tests.
The exact-head documentation CI run was still in progress in the supplied
state; the lead owns its observation. No livepatch build, VM qualification,
deployment or runtime test is appropriate for this documentation-only package.
The first 6.12.113-through-6.12.118 candidate packet and any payload/rollout
evidence remain explicitly future work.

Decision: changes requested. Resolve both Important findings or record an
explicit decision before Package B proceeds.

# Complete-branch committed-source review at d5fb08e77

Reviewer0 independently verified the exact session and retained saved
gpt-daybreak-blue-latest/xhigh, read_only review purpose, with no unrelated
package. HIGH risk; General, Architecture, Scope and Risk lanes. Complete range
52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf..d5fb08e773024abd32cd5d98581c3b2cc47744fb,
tree37cafe158a84cce65da8285657d8c31a58e6479b, all10 commits and final diff.
Assignment4f75f12e-ed49-40d8-832b-374dd57c5f8a; packet80d6d621... .
Reviewer remained read-only and ran no build, capture, fetch/push, VM or lifecycle
action. Report received in this lead conversation.

## Important R1: request-socket oracle path observation

Risk/qualification fidelity. In
os/livepatches/batches/6.12.113/3/qualification/helpers/tcp-reqsk-migration-timer-lifetime.nix:93-148
and474-485, introduced by d5fb08e77, both SO_REUSEPORT listeners listen before
clients connect. Hash selection may send requests directly to the successor.
Closing the primary, sleeping and exchanging valid data does not prove a
pending request migrated or the timer path ran. The routine reads neither
TCPMigrateReqSuccess/Failure delta nor another observable timer-path signal,
but marker fields unconditionally set reuseportMigration/listenerClose/
timerExpiry true. Operation count advances after traffic alone. All three
profiles/validators can accept without positively demonstrating these paths.

Consequence: later AMD/Intel campaigns may false-pass a required safety gate
for99270 and staged .3/.4 request-socket lifetime fixes.

Reviewer minimum correction: measured/deterministic positive migration evidence,
for example a positive TCPMigrateReqSuccess delta with deterministic assignment
if needed; retain measured evidence in marker/validator. Add observable timer
path evidence before retaining timerExpiry=true, or narrow that claim. Check
the affected oracle only; do not start physical campaigns on this helper.

Lead disposition: ACCEPT finding and FIX, no risk waiver. Architect0 bounded
design package423362bb-90f1-4b25-b04a-b5fb8a1f69e8 is executing; intended
implementer3 retains original D4b reqsk ownership, subject to fresh capacity and
sufficient brief. The reviewer's incidental implementer0 edit suggestion is not
an ownership reassignment. D5 artifact remains parked. No source edit released
yet. Direct narrow remediation follows mandatory-review step9; a consequential
new design/contract would require affected-lane review.

Blocking findings: none. Advisory findings: none.

## Other independent conclusions

- No concrete payload/source defect found. Approved36 CVEs/four prerequisite
  sources reconcile to37 new descriptors/41 new ordered payloads/37 new oracles
  for .2-.4 (with historical .1, total38/42/38). All36 selected CVEs appear once
  in the target index. Required f7/lifetime/lookup ordering is preserved.
  PIDNS, pivot, extack and compiler-closure adaptations are source-faithful;
  focused objects are not module/runtime proof.
- Final CI reuses plan/capture and the ordinary suite, with conditional uncovered
  workload and independent dedicated campaign. Public flake/testFramework shape
  and external consumers are preserved. E2 bundle is a coherent atomic coverage
  transition; proportionate to user-approved scope. No second pipeline,
  registry, schema or qualification engine remains.
- Documentation is in the right project homes and reachable through navigation
  and process links. Generic/direct paths, .1 qualified receipts, compatibility,
  rollback/recovery and independent advisory authority survive. .2-.4 remain
  authored, unqualified, unavailable; no activation/deployment claim.
- All10 commits have a substantive coherent final role. Published f44 unchanged;
  no obsolete/fixup/revert/transitional implementation or repeated pin stream.
  No migrations/schema changes/native pin/flake.lock change or post-f44 OS head
  externally consumed. History and migration lineage are sound.

Residual mandatory gates: final .2-.4 producer/module bytes; exact framework,
data/helper/import/CRC/relocation/.klp and structured inspection; capture/prebuild;
AMD, Intel/KVM and older-boot runtime campaigns. NON_ARTIFACT is topology only.
Review disposition: one IMPORTANT finding; no physical qualification on the
current helper before correction. Source review does not establish artifact or
runtime readiness.

## R1 narrow committed-fix acceptance (mandatory-review step9)

Lead inspected the complete requested three-file correction, committed at
b17e2983f129646b99624f176b7fb850c05ce6ce/tree4832567b76dd396089d7f0f520f2be676e66d2c7.
The first9 reviewed commits are unchanged; final reqsk owner is amended, parent
48e95088b unchanged. Exact+207/-16 touches only shared helper/validator and
ROOT-authored target-page wording. No payload, descriptor, module input, catalog,
classifier, normal selection or thin-wrapper change. Root compared committed
file hashes to the inspected candidate and verified clean H/index/worktree.

Only primary listens before8 no-payload deferred connects; successor then
listens and primary closes. Serial IPv4/IPv6 windows require exact8 successful
request-timer migrations and0failures before payload. Atomic complete-iteration
evidence binds counter source/scope/namespace/baseline/final/delta and
request/accept/roundtrip counts to completed progress. The validator rejects
missing/zero/failure/count mismatch. timerExpiry is absent; measured
timerCallbackMigration states the narrower source-proven migration/rearm path.

Final-H-bound three-profile positives and10 independent refusal cases pass;
no refusal emits a receipt. Final d4b evidence
3f2cdc7303853d6a15bcaa69012df3b8c33993257ee8b0931b96fa5cca8d8e87,
topology manifest29ef771639e84fbb1006c62b3e3eef37c0430beebd37d0e20a398dfeb54d73c1
verified by root. All4 producer metadata/input/drv/out tuples and normalized
plan/matrix remain identical, with only application head/tree binding refreshed.
Candidate syntax/render/docs checks retain exact content/input validity. The
normal324-row inventory has no classifier/selection input change and was not
needlessly repeated.

Decision: R1 CLOSED by direct narrow-fix inspection and focused evidence under
step9; no new design/public contract or full reviewer rerun required. Original
independent history, migration, scope, architecture and documentation conclusions
remain applicable with this explicit three-path supplement. No artifact/runtime
readiness is inferred. The source-review gate is satisfied; later substantive
artifact-driven code changes use the same narrow-fix/affected-lane policy.

# D18 committed affected review at 744f7da3

Retained reviewer0 reported PASS with no Blocking, Important or Advisory
findings. Saved settings: `gpt-daybreak-blue-latest`/`xhigh`, review purpose,
read_only. HIGH risk; General, Architecture/repetition, Scope/proportionality
and Risk/compatibility affected lanes. Assignment
`a5c30c58-56b5-4741-9ea0-459d9fa1ca4e`; report received in this lead conversation.
The reviewer ran no build, fetch/push, VM, mutation or lifecycle action.

Reviewed exact base `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`, prior reviewed/R1
head `b17e2983f129646b99624f176b7fb850c05ce6ce`, final head
`744f7da3d4edc073547b6e17bf60c1838d1150d2`, tree
`2a5244c2a43d833be58565a028e9634b05ffe499`. Packet digest was
`6251772b9f1f2ed5756de463d05c5ee5069dd3b0bcd84559afee3d85e7de768c`.

The reviewer independently confirmed all 61 function bindings (20 GLOBAL@0,
41 LOCAL@1), the 23 descriptor owners and all four complete BPF15 co-owners.
The 359 sorted unique imports match the diagnostic module's SHN_LIVEPATCH
symbols and each resolves at its declared target position. All seven relocation
sections are nonempty. No shadow imports exist; the separate 220 ordinary
modversion rows match configured authority. The eleven BPF/XDP warnings are
not KLP imports. Release 3 changes only reqsk_timer_handler to LOCAL@1; no
unbuilt release-3/4 import or relocation inventory was invented.

The producer correction remains fail-closed: filter.o reaches the pinned CDO
instead of an early skip, following the exact unstripped rc3/no-output probe
and changed-GSO rc0/nonempty control. The four remaining skip and forbidden
paths match and any changed skipped object still fails inspection. No inspector
exception, strip substitution or relaxed closure path was introduced. All four
producer identities change, so historical release-1 capture and the rejected
release-2 output are not current artifact acceptance.

The target-page prose correctly distinguishes diagnostic observations, pending
fresh inspection and unqualified/unavailable releases. Existing selection,
compatibility, rollback and recovery contracts are preserved. The 31-path
change is proportionate and adds no subsystem, schema or runtime protocol.

The complete 11-commit series and range-diff are coherent. Caused metadata/page
corrections are folded into their existing owners; the final three-path producer
commit is an independently meaningful baseline fix. Patch v4 preserves truthful
revision history, authorship and sign-off. Published f44 is unchanged. There are
no obsolete WIP/fixup/revert/transitional changes, duplicate corrections, repeated
pin/dependency streams, migrations, schemas, lock/native-pin or payload/order
changes, or post-f44 externally consumed OS heads.

Root accepts this source-review result. It permits the separately released
fixed-input producer/inspection step only. A fresh .2 build must demonstrate
filter.o reaching CDO with status3 and independently reproduce and inspect the
61/359/7 inventory, KLP semantics, helper/data closure, CRCs, framework and module
identity. No new .1-.4 artifact, capture, prebuild or runtime evidence exists.
Later AMD/Intel/KVM, older-boot, ordinary CI and readiness gates remain open.

The recorded upstream staging lock update at
`30565844b628eda7af39e1f540dee9f05558146c` does not block this bounded old-lock
producer phase, but input/rebase compatibility and sourceRevision-sensitive
checks remain mandatory for the chosen publication/integration baseline.
This review grants no publication, integration, qualification, deployment or
activation approval.

# D6 committed affected review at 7739475

Report ID `4c9682e1-f2aa-4aa7-9b1b-613a0fbec655`; assignment
`5e3f42cf-6e45-4340-89b5-4999361ca6a4`. Reviewer0 independently confirmed the
same-session identity and retained Daybreak/xhigh/read_only settings. Applied
HIGH-risk General, Scope/proportionality and Risk/compatibility lanes at fixed
base52eb, prior reviewed744f7da3 and final
`7739475cf1d266175aef4aa71d3cd169db8144e9` /
`4bcc692053aea2a54b01cc99085dc8459b878c13`. No build or mutation was performed.

## Blocking: release-2 artifact status precedes its producer prerequisite

The request-socket commit c4836f9 contains the separate release-2 successful
artifact-result wording, but its descendant7739475 introduces the filter
admission producer behavior that made the accepted release-2 artifact possible.
The affected page locations are the99244/99249/99298 coverage statuses, .2
release-set row, .2 source/applicability/closure conclusions and .2 producer
inspection paragraph. The final tree is truthful, but the earlier c483 tree
cannot reproduce the accepted .2 producer whose inspection it claims. Its
request-socket message also does not disclose the independent .2 status update.

Root accepts the finding. The selected smallest remedy is to remove only those
.2 documentation hunks from the request-socket owner, replay the independent
producer commit unchanged, and add a focused status-documentation commit after
it. The final tree must remain exactly4bcc692. Keep .3 arrays and diagnostic
wording with request-socket ownership; preserve the producer patch ID and first
nine commits. Existing writing/fidelity remains unchanged. Owner4 has the
exclusive history/index continuation `03a1f53e-e1c7-45ad-8b72-61dcfc374d4d`.

The finding stays open until root directly verifies the committed remedy,
per-commit hunk placement, exact final-tree equivalence, hooks/docs/whitespace
and all-four no-realization producer/input equality. Mandatory-review step9
applies to this requested narrow fix; no reviewer rerun merely to confirm the
hunk movement. New design, content or input drift would reopen affected review.
The fresh .3 producer remains held.

## Accepted affected conclusions and residual limits

No Important or Advisory findings. Reviewer independently confirmed exact five
native redirect positions,13 sorted imports with sixLOCAL@1/sevenGLOBAL@0,
payload/framework ownership, two nonempty relocation sections,50/50 native
CRCs, strict inspection refusal, unchanged .4 provisional expectations and
all-four producer/input comparison. The retained corrected inspection remains
diagnostic only. .1/.2 producers are unchanged; .3/.4 changes are generated
expectation/header/manifest and predecessor inputs only.

One report wording arithmetic is reconciled directly against the retained
`evidence/klp-relocations.txt`: there are20 payload text records plus6 framework
text records (26 total), and1 payload static-call record. Thus the payload has
21 records in total, not21 text records plus another static-call record. The
report's section counts, exact expectation arrays and review disposition are
unaffected.

Final-tree documentation is in the correct target authority and preserves
source/inspection/runtime/operator distinctions, first-correction rows,
.1 captured-realization limits, pivot pre-activation limit,99298 state
precondition and ordered .3/.4 transitions. The defect is history placement.
Apart from that placement, the updated complete series has no obsolete
implementation, duplicate correction, migration, repeated dependency stream,
lock/native/payload/order change or post-f44 OS external consumption.

Remaining gates are fresh final-H .3 artifact/inspection; .4 and current .1
artifacts; capture/prebuild; ordinary target CI; AMD/Intel lifecycle, busy,
failure/recovery and aging; older-boot/new-userspace qualification; and later
chosen-baseline staging-lock compatibility. The fixed old-lock phase is not
publication, integration, deployment or activation readiness.

## D6 narrow history-fix acceptance (mandatory-review step9)

Root closes Blocking finding `4c9682e1-f2aa-4aa7-9b1b-613a0fbec655` at clean
head `cc3fcd3538025f027662325311bf579dffcd65bf`, tree
`4bcc692053aea2a54b01cc99085dc8459b878c13`. Direct read-only verification:

- Request-socket owner c7752e60 retains the previous .2 pending-inspection
  wording and the accepted .3 expectations/diagnostic wording.
- Its descendant ca769fd3 introduces the independent filter producer change,
  preserving patch ID `bd4606ad1f86080a789a8e14b4e0a8d6a60618d4`.
- Final cc3fcd35 changes only the target page's .2 result hunks, after that
  producer prerequisite. Its subject/body correctly describe .2 inspection
  and retain pending capture/runtime qualification.
- The first nine objects, published f44 and fixed52eb base are identical;
  final tree equals reviewed7739475 exactly and their diff is empty.
- Root compared all four producer-table entries and all four complete input
  files byte-for-byte with7739475 (39/76/40/39 inputs); each is unchanged.
  Plan JSON differs only sourceRevision. Current plan SHA-256 is
  `753b8e53158ebafa7db8ec7b40079ee02c928aeed0343ab3df3d0a2a39dce79b`.
- Owner's scoped history/protected-page/whitespace/message checks, strict docs
  and declared hooks passed; the main worktree/index are clean. Evidence
  `d6-reqsk-assembly-evidence.md` SHA-256 is
  `6fe3515ddc2d3b4560e46287f847e019bd3aafdc8f1ca369a50aa5e03a3e81d3`.

This implements the reviewer's requested first remedy without changing any
final source/prose behavior or producer identity. No affected lane is reopened;
step9 direct verification suffices. The complete12-commit history now places
the independent .2 artifact-status boundary after its producer prerequisite;
there are no migrations, new update streams or external-consumer changes.
The prior independent source/closure/compatibility conclusions are retained.

The separate fresh .3 producer/inspection is released to owner4 under
`c90cbffe-309a-4934-8b23-4548e0a41039`, subject to exact clean-head preflight
and dry-graph admission. It does not accept old diagnostic output or authorize
.1/.4, capture, VM/CI, qualification or publication. Upstream-lock compatibility
and all residual runtime gates remain open.


## D6 release-4 expectation completion: final affected review PASS

Assignment `7157e546-0146-4d50-9696-f6e40936cac2`; retained reviewer0,
`gpt-daybreak-blue-latest`/xhigh, review/read_only, with independently verified
canonical identity and no unrelated package. No fallback or settings change.
HIGH risk: declared kernel-symbol admission. Lanes: General,
Scope/proportionality, Risk/compatibility. Unchanged architecture reused.

Reviewed delta `cc3fcd3538025f027662325311bf579dffcd65bf` through
`886666660ac269356c2eaa8e131047332e597b66`, tree
`02ca53a353c742cb54f0c8efd2508910ee819985`; complete twelve-commit series
from fixed base `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf` inspected.
Blocking: none. Important: none. Advisory: none. Root accepts disposition PASS.

Independent evidence: the two new imports uts_proc_notify@0 and uts_sem@0
resolve as GLOBAL in exact native vmlinux; both redirect targets remain
GLOBAL@0. The diagnostic module has one text relocation section with six
records, five uts_sem and one uts_proc_notify, all from the common framework.
Both payload CDO KLP import/relocation tables are empty. All22 ordinary CRCs
match configured Module.symvers independently. Strict exact-field, shadow
import and skipped-object refusal remains unchanged. The original failure and
corrected diagnostic consistency stay distinct; neither accepts the old module.

Reviewer verified .1/.2/.3 complete direct-input preservation and exactly three
generated .4 input changes. The target page retains its established navigation,
correct .3 producer-pass versus pending qualification and .4 diagnostic-only
status, prerequisites, no-force/recovery/forward-reverse and .1 capture limits.
First nine objects remain exact; reqsk9ef1 owns only the expectation completion;
producere463 retains patch ID bd4606ad1f86080a789a8e14b4e0a8d6a60618d4;
finaldocs886 follows the producer and owns all artifact-status prose. No
obsolete/fixup/transitional history, repeated update stream, migrations,
schema/lock/native-pin/payload/order changes or post-f44 external consumption.

This passes the bounded source/history gate for one separately released fresh
.4 producer. It establishes no accepted .4 artifact, capture, runtime/ordinary
CI/lifecycle/AMD/Intel/older-boot qualification, publication/integration or
activation. Current .1 artifact and later staging30565844 lock compatibility
remain open. Root release `aa397d1f-5907-41d9-aa41-9d164d271bd8` assigns owner4
one exact fresh producer with preflight/dry graph, one fresh Luna/low watcher,
first-failure stop and full structured inspection; no source mutation.

## Mechanical staging rebase: root equivalence reconciliation

Root accepts owner0 package8d176247 at f37451a98478ede35e6735b9b297078a4e085855
(tree4cf69282720e29728151d8553bff899b9fc4a538) on30565844. Compared with
reviewed H886 on52eb, all12 range-diff pairs equal and the exact raw final-tree
delta equals the upstream lock-only delta. No source, payload, metadata, oracle,
workflow or documentation semantic change occurred. Retain the independent
whole-branch/affected reviews at their original revisions, including the latest
reviewer0 saved Daybreak/xhigh General/Scope/Risk PASS at H886. This is root
equivalence reconciliation under the accepted baseline brief, not another
independent review. Migration and update-stream conclusions are unchanged.

Root also compared all four derivation JSONs, full direct-input ledgers and
producer TSV against H886: exact equality. Owner0's requisite-graph comparisons
are recorded in d5-assembly-evidence.md, SHA c4dc61f65a5f3ec1da0222e41e26ae44eedc800cbfedd3dda4f713f711670947.
All four accepted physical artifacts retain their exact original identities;
no rebuild or repeated artifact audit is required. Current-lock capture and
ordinary/short/release qualification remain open. The next substantive change
is the bounded target-page status completion and receives affected docs review.

## Final artifact-status General review at 72aa80b9

Reviewer0 completed assignment142959a9 as saved
`gpt-daybreak-blue-latest`/xhigh, review/read_only, on clean
`72aa80b9b9b7d865e7ca416d5022d71e88724799`, tree
`9553c3433bdc6832aac893bc0cc4aa12f1c08d8e`. Scope: the one-page
f374..72aa status amendment plus current305..72aa complete-series history and
mechanical-rebase reconciliation. Overall livepatch risk HIGH; affected lane
General only, because no product/producer/compatibility contract changed.
No fallback, nested reviewer or source mutation.

Findings: no Blocking, one Important, no Advisory. The Important is permanent
target-page lines78-81 stating releases remain unavailable until 'final source
review' passes. Source review was already satisfied and reconciled; this is
transient and stale review status. Root ACCEPTS the narrow remedy: remove only
'final source review' from the pending-gates sentence, retaining ordinary CI,
full AMD/Intel qualification and all adjacent capture/runtime/rollout limits.
The finding remains OPEN until direct step9 verification of the committed fix.
No unaffected source/specialist review rerun is required.

Apart from that phrase, reviewer confirmed all .1/.4 artifact counts, imports,
framework relocation ownership and CRCs against accepted D5/D6 evidence; all
four derivation/direct-input identities equal f374 and plan binds72aa. Seven
General documentation questions pass except the temporary-review-state phrase:
existing target reference is reachable via MkDocs/process/manage-livepatch,
source facts and all failure/rollback/older-boot limits remain, individual
receipts stay in session evidence, historical qualification remains scoped and
no runtime/activation claim is inferred from builds.

Complete history: all12 current305..72aa commits reviewed; first11 unchanged,
final docs owner follows producer7d287. Mechanical52eb..H886 ->305..f374 is
12/12 equivalent with only the single upstream lock update. No obsolete
WIP/fixup/transitional history, repeated feature pin/generated stream,
migrations, schemas or persisted-format change. Remote feature remainsf44;
no later OS head is recorded as published, released, deployed or externally
consumed. Prior independent source review remains at its recorded boundary.

Root assigned owner0 isolated one-hunk amend/check preparation under7c68422c.
Main remains frozenH72aa until owner1's active E2 current-lock batch ends.
No main ref transfer, capture, VM campaign or publication is released by this
review. Current-lock exact capture, ordinary CI, short/release qualification,
older-boot checks and separate integration/rollout approval remain open.

### Direct step9 resolution of the stale review-status phrase

Root verified prepared commit `abc86902f487e385f8194654d2632ed4c0a13052`,
tree `a64e709121c0d139b2e60c5ddc0433c4cf5789d1`, against reviewedH72aa.
The sole path is the target page; substituting exactly the requested two lines
in H72aa yields the prepared file byte-for-byte. It only removes 'final source
review' and reflows the same pending ordinary-CI/AMD/Intel sentence. Page SHA
is `f56602377185a67072c3c3a8411c474fd03b3236117dee7f993471885b52f8e8`.
Parent7d287 and first11 commits are unchanged; main and isolated topic are
clean. Root whitespace check passed; owner0 strict MkDocs, scoped normal hooks
and amend hooks passed. D5 evidence SHA
`7c6414625057aac00018dd63c957a897ac85441b6b1dc52a6e5cd75efe7403c5`.

The Important finding is CLOSED for preparedabc under step9, without another
reviewer turn. Main intentionally remainsH72aa for owner1's running checks;
this finding cannot be treated as fixed in main until guarded transfer. The
actual isolated worktree was resolved from Git's registry at
`worktrees/2026-11-18-livepatch-backport-process/.vpsadminos-doc-review-fix.DkDXZs`.
An initial root read assumed the reported basename was under tracking and failed
before comparison; the corrected registry-based read passed with no mutation.
No topology evaluation, build or capture occurred during this inspection.

### Remedy transferred and final source binding accepted

Owner0 completed guarded72aa -> abc transfer underd06f2576 after owner1's
batch became terminal. Root confirmed clean mainabc86902/treea64e7091, exact
accepted pageSHAf5660237 and unchanged parent/first11. The Important finding
is now CLOSED in main. Root compared final four derivation JSONs and complete
direct-input ledgers with72aa: all byte-identical; producer TSV601f1d96 exact.
Plan0bc7fbe9627365662eb751483a730f6baf4b8ffa18fc3db9add7ae040b28f825
changes only sourceRevision. Lock/source/catalog/matrix semantics remain equal.
D5 evidence55fa51bdece1466d407863d9875ce9043345741ca004c743947c7d9639800479
retains the normal transfer and watcher accounting. No new source review is
triggered. Current-lock metadata/reference/dry graph passed at72aa; the remaining
synthetic qualification check is separately released atabc with input rooting.
No capture, real VM campaign or publication is claimed.

### Final quick-check closure before publication

E2 continuation926431ab passed the exact final abc qualification derivation
jc3841z9 in 149 seconds, including all33 manager tests. Root verified terminal
exit0, log hashes and expected rooted outputypaq7kq4. H72 inventory/reference/
graph receipts and unchanged selector/regression results remain explicitly
reused at their original revisions. Evidence SHA6f970972 is independently
confirmed; the owner's earlier d0b75 transcription was corrected. This closes
quick verification, not runtime qualification, and changes no reviewed source.
Publication package35d65bec is released against frozenabc and expected remote
staging305/featuref44; no default-branch integration or rollout is authorized.

## E2 push-range/receipt affected review: 5c2bf6be

Retained reviewer0 completed assignment2b6566e1 with saved Daybreak/xhigh,
read_only, under General, Architecture/repetition, Scope and Risk/compatibility.
Exact affected range abc86902..5c2bf6bee1b81326236e6a201a58002e19ed52a3,
treecb1f9b37c2dea96748ad2585f4782c653291f757, base30565844. PASS: no Blocking,
Important or Advisory findings. Root accepts the disposition and independently
confirmed clean exact final head/tree, only two paths/18 additions/2 deletions,
and the complete12-commit count.

Review confirms exact absent nonzero-before retrieval without alternate base,
commit-type checks and failure before receipt/plan/capture when unavailable.
Known-before, new-branch and manual paths are preserved; all five jq fields now
bind their variables. Real-Git receipt cases and direct mapping refusals pass.
The inline repair and existing test owner are proportionate; no public schema,
consumer interface, helper or parallel pipeline changes. Existing process
reference remains truthful; target availability/recovery documentation is
unchanged. Final exact qualification result is bound to5c2bf6be and accepted.

The check's pre-admission ordering deviation is retained accurately. Exact
post-run graph proves the actual small component closure; another run would
not repair the historical order and is not required. No kernel, real producer
or VM was part of this check.

Complete updated history: first7 exact, caused changes folded into E2 owner
57b7ea4d, later4 patch-equivalent; artifact docs follow producer admission.
No obsolete transitional/fixup implementation, migrations, schema/persisted
formats, feature lock/native pin/payload/order change or repeated update stream.
Publishedabc is correctly recorded as consumed development CI history with
preserved ref/receipts; no captured/released/deployed runtime state depends on
its superseded workflow. Prior code/artifact reviews remain at actual boundaries.

Residual gates: demonstrate GitHub exact-object retrieval, new final-source
capture, final ordinary CI, full AMD/Intel short then release-duration campaigns,
older-boot tests and separate integration/rollout authority. Review alone grants
none of these actions. Root releases bounded development publication9f0bb175
under the already accepted plan, exact abc lease and fresh staging305 check.

## E3 captured-store transport: affected review

Final local head is0091e151a68006100e5db3d129db838a03645b1b,
tree0079fc16f3f39475b19b6f22a52d5b1f8c7df449, base30565844.
The three-path142+/1- delta from published5c repairs the observed cross-runner
store availability failure without changing capture schema or producer identity.
All intended changes are committed, normal hooks and both candidate/final
focused checks passed, and root verified the complete source/history packet.
Detailed evidence and documentation routing are in review-packet.md E3 and
e1-target-ci-evidence.md SHA c9a62f1a7bd52c39c56806227c02992af877e4c1e02a0b742bc5e866d3bab22d.

Retained reviewer0 is independent, review-purpose, ready, read_only and saved
gpt-daybreak-blue-latest/xhigh under live roster revision50. Package6ea47bd9
assigns General, Architecture/repetition, Scope/proportionality and
Risk/compatibility at HIGH risk because exact object integrity and retention
cross runner/cache boundaries. The complete12-commit series, final diff,
consumed published5c capture/CI lineage, no migrations/update stream, owning
cache contract and documentation preservation are included. No fallback or
model/effort override was used. Review turn01a1fd61-82e6-7181-812c-45999106fd30
was delivered for the bounded review; the disposition follows.

### E3 final disposition

Reviewer0 independently confirmed its saved identity/settings and completed
all four affected lanes at exact0091e151/tree0079fc16. PASS: no Blocking,
Important or Advisory findings. Root accepts this report.

General and Risk confirm local verification precedes signed copy, retention
and public proof, then coverage/artifact exposure; any mismatch fails the job
before dependent work. Count, uniqueness and recursive requisite equality are
checked. Public signatures and producer NAR metadata/content remain exact;
consumers retain fallback-false realisation and full capture verification.
The existing cache configuration/profile generations support retention without
overwriting normal CI's profile. Partial operations fail closed and leave only
retained cache generations, with no captured receipt promoted.

Architecture and Scope accept reuse of the existing cache/profile mechanism as
the smallest correction for the observed runner isolation failure. No service,
helper, schema, second identity authority, bundled closure or producer change
was introduced. The disposable proof and static/mock tests are proportionate,
but do not prove production SSH/public-cache transport. All seven General
documentation questions passed: process.md is the enduring maintainer home,
reachable through established links, and preserves exact capture, refusal,
qualification and recovery boundaries without temporary branch status.

Complete12-commit history is coherent: first7 exact, repair folded into E2
c85fc02b, later4 patch-equivalent, artifact-status docs after producer admission.
Consumed5c and its failed capture/CI evidence remain preserved. No supported
released/deployed state requires the superseded workflow. There are no obsolete
fixup/transitional commits, migrations, schema/persisted-format changes, lock or
native pins, generated/repeated update streams, payload/order changes or shims.

Residual gates: the next exact-head capture must exercise actual SSH/public
cache retention and prove all4 real closures before ordinary/dedicated
consumers recover/reverify them and start workloads. Current local evidence
does not establish those results or runtime qualification. Root separately
releases bounded development publication0d8c08a9 under the existing user
continuation; this review supplies no integration/activation/rollout authority.

## Combined BPF framing and owning-kernel eligibility: final affected review

Report `a4d09cd9-1e08-4be0-9edc-05b8854bf95f`, assignment
`24293a7d-3957-4d30-a328-56e6a2e79bea`, retained reviewer0,
`gpt-daybreak-blue-latest`/xhigh, purpose review, access read_only.
Risk HIGH; General, Architecture/repetition, Scope/proportionality and
Risk/compatibility all PASS. Blocking: none. Important: none. Advisory: none.
Root accepts the independent disposition; no remediation is requested.

Exact base `30565844b628eda7af39e1f540dee9f05558146c`, consumed prior head
`0091e151a68006100e5db3d129db838a03645b1b`, reviewed final head
`d74e4bd56a13cb18df2c0e1a3d2e995f622e6287`, tree
`45e6e177bf828070eb221fe1b8054da63813be13`. Final affected delta is two files,
42 insertions/19 deletions. Complete twelve-commit history and final diff were
inspected alongside the affected range.

The reviewer independently confirmed the shared BPF runner's 78-byte Ethernet
frame, return64, exact14 zero reconstructed bytes and64 unchanged payload bytes
against target1dfea test_run/eth_type_trans/eth_skb_pull_mac. The independent
AF_UNIX datagram path and exact success guard retain their64-byte integrity
contract. All four profiles share this correction; operation, forward/reverse,
refusal, capture and validator contracts remain intact.

The selftest derives its build from config.boot.kernelPackage.src and now forces
the existing moving unstableKernelVersion authority. This is test-local source
ownership, not a classifier exception or hardcoded version. Normal selection
remains110 definitions; final affected inventory is324 unique =310 eligible
plus14 excluded, unknown0, exactly one changed row and97 affected definitions.
Plan/catalog/matrix and all four producer tuples/direct inputs remain identical
to0091. The separate runner disk-quota failure is outside this application fix.

History conclusion: BPF remedy belongs to d817ee239 and owning-kernel remedy to
E2 f7b1a065e. Nine other topics are ordinary equals; supplied-stack differences
are context-only with unchanged zero-context patch ID34a9a91614dcdf7512350d604e1625d5d56356b6.
Final artifact-status docs remain after producer admission. No obsolete/fixup/WIP
history, migration, schema/persisted-state change, lock/native-pin/payload/order
change, repeated update stream or compatibility migration remains.

Documentation conclusion: unchanged product references remain appropriate;
test-local ownership stays with the test and kernel authority, while temporary
CI diagnosis stays in session evidence. Existing process/target entry points,
exact-capture distinction, pending qualification, ordering and recovery/refusal
limits remain truthful. No link, reader path or upgrade instruction needs a
replacement. The consumed0091 capture and12 dedicated successes are not promoted
to the new head.

Residual runtime gates remain: a new exact-d74 capture, focused AMD atomic-fetch
plus one AMD skb-length profile, then all AMD/Intel BPF rows and the complete
current-source development-short campaign, affected ordinary workloads and
normal CI including unstable selftests. Older-boot and later release-duration
qualification remain. Review grants no publication, integration, activation,
deployment or lifecycle authority. Execution releases use the user's existing
necessary-development-verification authorization and preserve the separate
integration/rollout approvals.
