## Compat sysinfo helper final review, 2026-12-04

Retained reviewer0 (thread01a230e0-d2bb-7ea3-bdc9-e6e718143704,
Sol/xhigh/read-only/purpose review; roster54) completed assignment
`e6d56423-828f-4f5a-b193-974fe994d477`: Blocking0, Important0, Advisory0.
Exact new range cd690392..5032301, tree1f15f301cd78dfcdb675c1c3f184dff8e5767ca7;
all four lanes and complete b4f6..503 history assessed. Reviewed unchanged
ancestors are retained. The four-path test-only replacement preserves actual
Linux/386 SYS_SYSINFO116, generated64-byte ABI, all six ordered integer JSON
fields, uint64-before-multiplication semantics, copied executable path and all
native/compat assertions. Native Go errno case is explicitly acceptable.
Actual graph/ELF/same-call syscall evidence supports dependency removal and
static32 behavior. The original partial exit1 for store-mode0755 remains;
0555 suffix-only verification passes without rerunning successful work.
No migrations, obsolete shipping history, repeated pin streams or documentation
placement/preservation issue. The owning Nix rationale is sufficient.

Lead accepts the review. Real container virtualization/copy execution remains
unverified at this head until the single unchanged cgroups-v2 memory-view check.
No unrelated loadavg/cgroup-v1 runtime claim or integration authority follows.

# Independent final review

## CI selection follow-up: one finding, simplification requested (2026-12-04)

Retained reviewer0, thread `01a230e0-d2bb-7ea3-bdc9-e6e718143704`,
gpt-6.1-sol/xhigh/read_only, completed request `6f791c70` under all four lanes
at conservatively high risk for public guest outputs and qualification omission.
Exact range: `e6528c634bbec20bc66bb9e93c6ee9a05eac5bb1` to
`66c881d2d235948ccc7e1b2d4b0851982e3b95c9`, tree
`ac0ea98b2ba2201328ca2eea1854cc1df1dd5a10`, clean. Result:
**0 Blocking, 1 Important, 0 Advisory.**

`CI-GUEST-DECLARATION-1` remains open: discover.sh:236-243 strips a unique
declaration-shaped line without establishing Nix lexical/root context. A valid
indented string containing that line can change shared/generated host data yet
compare as guest-only. The accepted unknown-valid-form-to-shared contract is
violated. Architect confirmed the source reasoning; no target reproducer ran.
The requested fix narrows supported forms and adds the string counterexample
to the existing selector tests. A strictly narrowing correction may use direct
lead verification under the skill's narrow-fix rule.

Other conclusions: moved guest bodies and fixed namespaces, all-node lock
reference checks, full-lock/source provenance, scope and documentation placement
have no additional finding. Complete offered history is b4f6 to e652 to66c881;
the extraction/classifier bundling has a sufficient owning rationale, with no
obsolete or repeated update streams. **NO MIGRATIONS.** Existing container review
below remains valid. The original Nix projections remain unrun.

Before correction, the user asked to simplify the patch, specifically
discover.sh. Lead held66c881 unchanged and returned the design to architect0
under6cc51eb1; owner6 retains simplified execution. The proposed root-preamble
recognizer was not implemented. This request is not approval to merge the
separate CI change. Findings and original evidence remain preserved while the
smaller boundary is selected; revised review needs depend on the actual change.

**Narrow correction accepted at cd690392 (2026-12-04).** Owner6 amended the
unpublished logical commit to `cd690392be4d0ced6d2f1e268ababdd2d6e6cd3a`, tree
`d2668e08001d5265bd183648a29862346e63189f`; original66c881 remains at
`backup/2026-12-04-livepatch-selection-66c881`. Lead inspected the actual diff:
discover.sh removes72 lines with no additions relative to reviewed66c881,
deleting both the helper and its special flake branches. Relative to e652 it
adds only the exact containers.nix path exemption. The three reviewed Nix
extraction/binding files are unchanged. Existing shared-file handling therefore
covers the review counterexample without parsing its contents.

Lead inspected the focused test diff, saved selector PASS and normal hook
results, plus exact final prose. Cases cover the guest path alone, with a specific
target and with each shared flake/lock/binding path. Source is clean; no additional
pin/migration/history issue is introduced. This strictly narrows accepted forms,
so `CI-GUEST-DECLARATION-1` is closed under the skill's direct narrow-fix rule;
unchanged independent conclusions stand. No repeat broad review is required.
Final scope is six paths +173/-115, including the114-line mechanical move.
The original module projections/full six-template evaluation remains separately
required on this final head; it is not inferred from source inspection.

## Container-only source and complete history accepted (2026-12-04)

Retained reviewer0, thread `01a230e0-d2bb-7ea3-bdc9-e6e718143704`,
gpt-6.1-sol/xhigh/read_only, completed final request `7f9e3f64` with
**0 Blocking, 0 Important, 0 Advisory** findings. Lead accepts all four lanes
(general, architecture/repetition, scope/proportionality, risk/compatibility)
at high risk for public guest configuration and generated first-boot locks.

The complete reviewed range is `b4f6f48ab984041e555e9f9fa7fd1d5eb894c246` to
`e6528c634bbec20bc66bb9e93c6ee9a05eac5bb1`, tree
`a311eb6eed2ee73e71c67b1349faff55c419b4f2`: one guest-v7 commit, 24 paths,
680 insertions/238 deletions, no deleted files. Terminal worktree/index are
clean. No obsolete/fixup/WIP/repair stage or redundant input stream remains;
adapted641b provenance and v1-v7 chronology are truthful. **NO MIGRATIONS.**

Independent review confirms the dedicated guest26.11 input, preserved host02c/
26.05 and unstablec555 nodes/edges, existing constructor/shared lock ownership,
additive untagged images, retained aliases/routes and absent-only first-boot
copies. Existing guest stateVersion/configuration/recovery contracts remain.
Documentation stays in the existing guest page with its navigation, rollback
and persistence guidance; all seven placement/preservation questions pass.

The reviewer inspected all saved quick results, including the twelve remaining
groups plus two retained fields. This establishes original assertion coverage
through projections, not a passed rerun of the first600s timed-out command.
No image/tarball realization, VM behavior, deployed-node proof or host derivation
equality follows. Proceed to the planned existing image tests after current
cost/prerequisite assessment. Publish the exact source before guest rebuilds
need its GitHub lock. User's separate container-only staging integration
direction remains conditional on successful image tests.

## Final CONFIG pin and complete history accepted (2026-12-03)

Reviewer0 completed request3f014570 on exact
`cd4a33258877b5fca5e92ee40d35dcc005a6dfed..8760a058a336c21492c68b96749d5b6ceb9dda9f`,
tree `de6d0f8ec52a8f047ef3cb3aa141bbe2d077b51d`, clean at terminal recheck.
Committed/working lock SHA256 both
`feebd9a08af912750c38279eee5972c931110c85277bc3b7fd6cf15c406311da`.
Retained reviewer0/thread01a230e0-d2bb-7ea3-bdc9-e6e718143704, roster54,
gpt-6.1-sol/xhigh/read_only; **0 Blocking, 0 Important, 0 Advisory**.

General/history, actual consumer graph and risk/compatibility were independently
refreshed. Unchanged substantive and documentation conclusions below remain;
no new behavior/design required a repeated full review. The only reviewed4b8
delta is vpsadminServices locked rev/NAR/time selecting exact reviewed/published
eb1, NAR `sha256-UvZQAIVi+F/QdngDYy+1seDERFqSk//eii5r3PQaZvE=`. All original/
input fields, root and other nodes/follows remain. Local provider/tree/origin
tracking ref agree with retained normal SSH publication proof; reviewer made
no new remote poll or NAR realization.

Complete final history is the prior six literal commits plus generated8760.
Exactly three distinct streams update stable, OS and services once each; useful
generated messages and URL/lock ownership are preserved. No obsolete/fixup/
superseded shipping stream remains; recovery refs remain. **NO MIGRATIONS.**
Fixed webui/notification-template source bytes still follow the changed provider
and remain affected consumers. Existing documentation needs no additional pin
prose or dossier.

Lead accepts final source/history assessment. Actual final public evaluations,
source-input preparation/cost, builder/utils/proxy/native Vinyl/VCL checks and
service/rollback qualification remain distinct requirements. Earlier31 passes
retain d6d scope. The26.11/ddb-only and selected991c freshness exceptions remain;
no default-root26.05 compatibility, general upstream integration, deployment,
whole-port readiness or H/K qualification is inferred.

## CONFIG26.11 and Vinyl provider source review complete (2026-12-03)

Reviewer0 completed request54b086d4 in retained thread
`01a230e0-d2bb-7ea3-bdc9-e6e718143704`, gpt-6.1-sol/xhigh/read_only,
roster54. All four HIGH-risk lanes: **0 Blocking, 0 Important, 0 Advisory**.
Independence, exact session binding, heads/trees and clean status were rechecked.
The reviewer inspected source/history/docs and existing evidence only; no target
checks, acquisition, builds, VMs, edits or nested reviewers.

Exact reviewed ranges:

- vpsAdmin `991c455b1d515886642e680939fc2a5db8d39e87..eb1d25a3cdfb6f2a6ddf807c721e5193af566857`,
  tree `924575541de8bd31c4676fd0c3fd678f76b19638`, one commit/five paths +153/-20.
- CONFIG `cd4a33258877b5fca5e92ee40d35dcc005a6dfed..4b8ed403e989c9ae72dac245e1139ef39c864ae7`,
  tree `d831ff0d2f5b3211ecd7d85ab90be07645456f5a`, six commits/six paths +26/-19.

General review confirmed the shared absent-option correction, preserved public
facade/VCL/default-disabled behavior, and the actual ddb UNIX type/assertion
contradiction. The escaped UNIX-only command-line listener retains null-port and
abstract-mode refusals; TCP validation, configuration checking, DynamicUser and
hardening remain upstream-owned. The saved focused JSON hash28b9b4a8 and PASS
output agree; native execution is not inferred.

Architecture review accepted provider-owned interface adaptation and CONFIG-owned
socket directory policy. Both package stateDir and varnish remain in the service
runtime directories at0755, with the0666 socket and nginx/auth/HAProxy paths
preserved. One proxy, five DNS and eleven service consumers import the shared
module; indirect webui/notification-template follows remain final-pin impact.
No dummy option, copied upstream module or parallel service framework was added.

Scope review found the small provider/CONFIG delta justified by actual failures.
RPF stays an overridable NixOS-only default; typed PHP options preserve existing
policy. Independent freshness inspection confirmed owning module/list/lock equal
between selected991c and newer89d6; omitted node-package/source-isolation changes
are not a missing Vinyl prerequisite. This accepts the bounded consumer branch,
not general master replacement. Risk review preserves the CONFIG26.11/ddb-only
context, explicitly unsupported retained26.05 default-root evaluation, disposable
cache, header/security differences, interruption and complete-generation rollback.
No persisted-state conversion or coordinated node update is introduced.

Independent complete-history disposition: provider is one coherent module/tests/
docs commit; CONFIG is exactly8f4946b3,6ba37be4,d0a86865,bc9d7fba,05d70a9c,
4b8ed403. URL/lock separation follows normal confctl ownership. Stable and OS are
distinct single update streams; generated messages remain intact. Superseded
e8/2f pins and combined functional iterations are absent, recovery refs remain,
and neither branch contains obsolete repair/fixup or redundant streams.
**NO MIGRATIONS.** Independent lock comparison found only nixpkgsStable and
vpsadminosOsStaging changed, with all edges/root/follows/other nodes preserved.

All seven documentation placement/preservation questions passed: existing README
link and HTTP logging page remain authoritative and useful without session
context; option comments own the workaround; compatibility, native-test limits,
privacy/TLS, anchors and complete rollback instructions remain. Session records
own execution evidence; no extra CONFIG release dossier is needed.

Lead accepts this source review. It does **not** pre-approve the pending services
pin or claim coherent-final-CONFIG/build/merge/deployment/whole-port readiness.
Next: publish exact reviewed provider, generate its normal role pin, then assess
the final lock/follows/full CONFIG history. Reconcile17 affected consumers and
indirect followers; keep31 d6d passes scoped to d6d. Three explicit IFD inputs,
live cost evidence, native Vinyl/VCL checks and real builder/utils/proxy builds
remain open. Runtime ownership, service health and rollback await applicable
checks and the user's later rollout. General provider root refresh/upstream
integration and broader OS H/K qualification remain outside this branch.

## Legacy PID-entry review complete — 2026-12-03

Reviewer0 completed requeste7b9f1fb-cd64-4b24-a692-c5a205b36768 on exact
8cab9a6003b2d039d35f37d7bfd17f3433802eda..22f0369acc3113abc8a10091c5d45422746763f2,
treec7ca05d4aeceefaf599fbe99408b7897076b9e21: **0 Blocking, 0 Important,
0 Advisory**. No source/history amendment requested. Retained
thread01a230e0-d2bb-7ea3-bdc9-e6e718143704/Sol/xhigh/read_only, roster42,
independence and review turn01a23b8f-1a6d-7063-bb7f-67c123638c32 were verified.
All four affected HIGH-risk lanes and complete history were independently
inspected, without target execution, source/record writes or nested review.
Terminal head/tree and clean worktree/index were rechecked.

The review covers the behavior extension itself: separate create/enter probes,
unchanged four timer exports and non-PID wrappers, call-scoped CLOEXEC pins,
per-attempt channel, both original pre-fork joins/hooks and channel-free ordinary
forks. Child closes the writer/pins and waits syscall-only before core child
hooks; parent restores before MSG_NOSIGNAL release/restart. Saved errno,
selection refusal, retry, failed release and fatal-restore ownership are
coherent. Normal closure precedes fork_result/ruby_stop and rb_ensure handles
terminal errors. Caller IO is retained. The private handoff prevents unreleased
payload execution without killing an existing cgroup; arbitrary later SIGKILL
and libc atfork callbacks retain their documented limits.

Exec/add-remove/attach and top/htop now use the compound existing-PID entry.
Review confirmed five pinned Exec handles, payload-only MNT/NET/UTS/IPC order,
current-run/pinned-identity ordering for top, both waits/status/exception/FD
paths, terminal/process-group behavior and unchanged host top. Capability
refusal precedes setup effects. Narrowing top's opening-race rescue preserves
actual entry errors. Reusing the acknowledged test helper is proportionate;
no new supervisor, callback registry or global timer rewrite is introduced.
The original timer workaround controls only that internal thread, not all
Ruby/native threads. Initially matching active/pending namespaces and disposable
helpers remain the supported entry boundary.

Independent complete-history conclusion: the14-path delta is +896/-164;
complete seven-owner range152paths,+4504/-877. Every old6d/new intermediate
tree differs only by those14 blobs/modes. Six successor relative binary/full-
index patches, complete messages, authors/author dates and host author/date
are exact. Hostv9 contains final behavior/rationale and actualv1-v9 chronology;
generated metadata remains subject-only. No obsolete stages/fixup/WIP or
repeated dependency/generated streams remain. **NO MIGRATIONS.** Original
mount5/switch10, root lock, Spawn, H/K code/docs and selectors/payloads remain
unchanged. Only the owned final branch moved versus4734 snapshot refs; exact6d
and provisional119 backups and all earlier refs/stash remain. No nonancestor
is called literally merged. Full mapping is in [K-evidence.md](K-evidence.md).

Documentation placement and preservation are accepted. Package README beside
the patch, linked from the overlay, explains original Ruby3.3/issue20237 purpose,
measured current mechanism, bounded libc source explanation, both operations,
IO/retry/recovery, dispatch limits and matching-generation rollout/rollback.
It remains understandable without session records; existing public testing,
recovery, older-input and guest entry points are preserved. Execution receipts
remain in tracking. Neither failed libc diagnostics nor the Ruby patch-release
delta are presented as causality proof. Oldglibc ESRCH/new joinstate exposure
is source-supported; the old configured runtime remains unmeasured.

Supplied quick evidence was consumed without rerunning:75 active units,
Ruby/Nix checks, actual Native four macro combinations, Linux/nonLinux literal
transaction syntax, exact3.4.13 patch application0/fuzz0/no offsets, and normal
host/successor hooks. vm_core c32be63a retained; process.c c8082cde is intended.
Final opt-in IO assertions were separately parsed/linted. Corrected setup/
style/ABI/editor failures are accounted; no completed hook bypass. Diff-check2
is limited to required single-space patch context rows127/138.

Lead accepts the source/history review. **Runtime acceptance remains open:**
full patched Ruby compile/link/load and final mkmf binding; all11 owned
create/enter/legacy cases and1 finite-top case; all5 unchanged mount examples
with teardown. Changed shared transaction requires create cases again. Finite
top is not interactive-terminal certification; fork/restore/release failures
remain structural, not injected, coverage. Final Ruby/native/exporter/osctl
inputs, H final consumer, K5capture/publicclosure/signatures/profile/24development/
actual ordinary inventory, A disposition and older-boot/mixed-generation/recovery/
release qualification remain separate. Earlier evidence keeps exact input
scopes;300s development is not1800s release qualification. No publication,
integration, rollout, whole-port readiness or lifecycle approval is implied.

## Namespace-support consolidation review complete — 2026-12-03

Reviewer0 completed413c5c53 on exact
8cab9a6003b2d039d35f37d7bfd17f3433802eda..6d358dd28709299d68462deb93f7f1ea6601334b,
tree27754e10e6d69d21e0508b190a58730852ac4c2a: **0 Blocking, 0 Important,
0 Advisory**. Retained reviewer thread01a230e0-d2bb-7ea3-bdc9-e6e718143704,
Sol/xhigh/read_only, roster42 and independence were verified; actual review turn
01a23b4f-b1b4-7c90-ba51-ed311ce7c52b. All four affected HIGH-risk lanes completed
without source mutation, target execution, new acquisition or nested review.

Independent inspection confirmed the exact six-path consolidation delta and
byte-identical reviewed process.c/vm_core.h, all four legacy exports and one
Linux compound entry. The source-backed glibc explanation, measured current
trace and rejected alternatives are accurately scoped. Existing error/fatal
restoration/private-ABI/whole-package rollback and guest-test limits survive;
the README tail is byte-identical and documentation placement is appropriate.
Only the three required single-space unified-diff context rows explain diff-check2.
Affected checks/hooks are sufficient quick coverage; no earlier runtime result
is relabelled as a final-head execution.

Complete-history inspection confirmed all seven intermediate trees differ only
by the six consolidation paths, all six successor patches/messages/authors/dates
are exact, hostv8 has truthful chronology/credits, prior refs/stash and exact2e10
backup remain. One primary and one generated stream; no obsolete repairs or
repeated dependency stream. **NO MIGRATIONS.** Terminal head/tree and clean
source/index were reconfirmed. No source/history amendment requested.

Lead accepts this scoped source/history review. Changed Nix patch input identity
still needs final producer/consumer binding and actual affected runtime acceptance;
G original five guest, H final consumer, K5capture/24dev/ordinary inventory and A
disposition remain. The tiny libc comparison has not passed: its first attempt
stopped at the compilation environment mismatch before either arm. A new user
question about the original timer-export/setns consumers is assigned separately
to architect6a0119c2; it does not erase this completed review or presume a defect.

Current disposition (2026-12-03): the original-unpatched trace now establishes
failed timer restart (EINVAL), unchanged already-joined handle and a blocked
later join. The bounded libc source comparison identifies glibc2.42 negative-tid
rejection versus glibc2.44 joinstate waiting as the exposure mechanism; old
runtime confirmation remains pending. After accepting this explanation, the
user explicitly authorizes choosing the best fix, including a Ruby patch if
it is the best approach, and requires the cause/purpose in the owning commit
and package documentation. The earlier unconditional hold below is historical.
Architect1e1dc273 selected the compound fork as the smallest complete remedy,
consolidated with the existing timer exports in one namespace-support.patch.
Owner2 e28cf580 completed that source-equivalent consolidation and causal prose
at6d358dd28709299d68462deb93f7f1ea6601334b/tree27754e10e6d69d21e0508b190a58730852ac4c2a,
with quick checks/hooks passed and clean source/index. Reviewer0 request413c5c53
completed0B/0I/0A on the affected change and complete history, retaining saved
Sol/xhigh read-only settings. G7601d058 prepares the corrected tiny-libc continuation;
its first operation failed compilation before either native arm. The completed
review below remains evidence for its exact2e10b0a9
scope; it does not review future edits or establish final runtime acceptance.
See current state.md and design.md for the active disposition.

## Final G/H/K composition review complete; delivery held by user — 2026-12-02

Reviewer0 completed request `6e1d3bb6-f76c-4c97-a2d4-0055d2f821f7`, report
`fd534b4609604daf825808744678f910`, actual turn
`01a23897-4516-7d22-b316-4dbd2b9502f6`: **0 Blocking, 0 Important,
0 Advisory** in the assigned composition/interactions/premise scope. Exact
range is `8cab9a6003b2d039d35f37d7bfd17f3433802eda..2e10b0a9f8bcf03d8c33283e6669000063e271a2`,
tree `c804cee31c7bb4895628f1eb9d8bfd681e84d05b`, registered `vpsadminos-final`
worktree/`2026-12-01-vpsadminos-nixpkgs-2611-final` branch. Source/index clean.
Retained reviewer0/thread `01a230e0-d2bb-7ea3-bdc9-e6e718143704` verified
roster42, review purpose, saved gpt-6.1-sol/xhigh/read_only and independence.
HIGH-risk general, architecture/repetition, scope/proportionality and
risk/compatibility lanes completed without a fallback, nested reviewer, mutation
or target execution; unchanged prior-port conclusions retained their exact scope.

The reviewer independently reconstructed original0e6 plus G12/H2/K9 blobs and
modes: disjoint sets, no mismatch, all other entries unchanged. All seven
intermediate trees equal their K-input counterparts plus GH14; the six successor
relative binary patches, messages, authors and author dates are identical.
Host v7 preserves the actual chronology/credits and combines the two accepted
corrections without competing owners or later fixups. Guest/K/four-successor
boundaries, subject-only generated message, baseline Puma/root lock/selectors/
payloads/oracles and original five mount/ten switch assertions remain intact.
One primary dependency stream and one generated stream; no obsolete repairs or
redundant repeated updates. **NO MIGRATIONS.** Old refs/stash and exact9f1 backup
remain; only the assigned final branch moved. Full mapping is in K-evidence's
first section and the existing review packet.

G errno and owned-process acknowledgement findings are corrected. Ruby owns the
safe intervals after both pre-fork joins/before fork and before parent timer
restart; the optional native capability and early exporter refusal preserve
the existing process contract. H retains keep-marker/signal/order/failure and
older-package routing. K retains strict configured context/inspection and
payload/ordinal/oracle identities. Normal hooks and affected quick receipts
were inspected with their scope limits; the diff-check exception is only ten
required single-space context rows inside the unchanged Ruby patch. No additional
source/history correction was requested.

Documentation placement/preservation was accepted: exact reviewed G Ruby README
and K process/target docs retain discoverability, lifecycle/error/rollback and
qualification constraints; no move/retirement or new public operator step was
introduced. Individual execution and uncertainty remain in session records.

The factual addendum confirms exact pinned upstream selection changes Ruby
3.4.12 (9aa26.05, source SHA256 `5e5d85ad93b0adcccbad47733680f4892bd0078e3342437f7babce01c1872479`)
to3.4.13 (3fdd26.11, `d0d3bf3dd8c224a3c3b7ecd816a0f1b2cbcf4f87b5afcbdbe91d3fef177f351a`).
This supersedes the report's earlier lack of static version/hash evidence. Both
dhh4/iig6 are26.11 realizations, not an old/new runtime comparison. Actual failed
pthread_create/handle/optimized join and the exposure trigger remain unobserved;
neither the version difference nor the passing correction proves causality.

**User disposition:** after this review, the user explicitly refused introducing
another Ruby patch while its need/cause is not understood. Lead retains the
completed review and addendum but holds adoption/publication/final binding of
this candidate and assigns bounded causal investigation. Review approval does
not override that constraint. No source was deleted or reverted. Scoped H
bytes/all10 and G17/35/roots/native/unsupported/four-case evidence remain valid;
final-source input/consumer binding, original G five-example guest, K five strict
captures/24 development rows/ordinary eligibility, A authority and remaining
mixed-generation/release qualification stay open. No whole-port readiness,
integration, rollout or lifecycle approval is claimed.

## H cleanup correction final affected review accepted — 2026-12-02

Lead accepts reviewer0's final report for request
`21c39084-f146-42bc-bfe3-323afad75785`, actual review turn
`01a237d6-c349-7c31-a842-cb0b077c67d1`: **0 Blocking, 0 Important,
0 Advisory**. No supported-behavior defect was found and no remediation or
review rerun is due. This section records the received report's scope,
conclusions and limits; it does not recreate the independent review.

Exact scope is the registered isolated `vpsadminos-h-ssh-cleanup` worktree and
branch `2026-12-01-vpsadminos-nixpkgs-2611-h-ssh-cleanup`, base
`8cab9a6003b2d039d35f37d7bfd17f3433802eda`, prior comparison
`0e6e749b07f6541762d82bae1e77d48bc2beb458`, final
`ef876dd47615fcfbae2c8a84057d29283e3c3058` / tree
`b67462ef1b9d0aa1ab27abe075000926bdf2b902`. This accepts the H lineage,
not an assembled initiative head or unrelated K/G work.

Reviewer identity/settings: live roster42, retained reviewer0/thread
`01a230e0-d2bb-7ea3-bdc9-e6e718143704`, saved `gpt-6.1-sol`, xhigh,
read_only, review purpose. Reviewer independently confirmed session identity,
absent DEV_SESSION markers, eligibility and independence. HIGH risk reflects
host/initrd SSH process lifecycle. General, architecture/repetition,
scope/proportionality and risk/compatibility lanes all ran with the required
skill/references and applicable guidance. There was no fallback, nested agent,
test/evaluation/build/API poll, target-process inspection or mutation.

The reviewer independently established the exact two-file,+4/-4 delta: one
command in `os/modules/system/boot/initrd-ssh.nix:85` becomes
`pkill -x 'sshd(: .*)?'`; three existing count/order/config literal checks in
`tests/host-nixpkgs-2611-eval.nix` follow that command. The rest of the module
and the complete switch-to-configuration test blob, including all ten original
assertions, are unchanged. Whole-name matching, keep marker, one invocation,
default signal, ordering, status/error handling, shell flags and SSH
configuration remain intact. There is no full-command search, retry,
suppression, PID manager or authorization/public-option change.

Architecture and scope conclusions: the correction stays in the existing
owning scripted-initrd fragment and module-list import. Upstream continues to
own SSH options/authorization/secrets, and older package sets retain their
existing upstream fragment. No duplicated lifecycle manager, registry or test
framework was added. One command and its three literal assertions are a
proportionate compatibility correction for the demonstrated selection failure;
the lasting explanation is in the owning H-v4 commit.

Evidence conclusions: the accepted diagnostic receipt records the absent keep
marker, taken cleanup branch, old pkill exit1 and the same PID205/start18318,
comm sshd and sockets518/519 before/after cleanup and into stage2. Only the
first original example failed. The reviewer independently checked matcher2's
actual cmdlines, comm, parent identities and exact PID sets. Assembled a8f79
BusyBox pgrep with the owned-parent filter selects exactly five required
positives under the new pattern, including the full captured listener and
session titles plus the plain/contrast controls, and excludes all eight
nonmatching-comm negatives. The old pattern excludes the captured title.
All queries exit0 with empty stderr; all thirteen benign children exit0 and
join through pipe control without signals. The evidence supports the public
matching correction, not an argv-only/comm-only implementation, signal delivery
or a byte-identical guest cmdline emulation; the Python helpers have extra
arguments and BusyBox source internals were not recovered.

Without rerunning checks, the reviewer verified the actual source/history/diff/
range/matcher receipts and hashes: `ff55ed96`/5702 B, `20107c39`/4602 B,
`cc304229`/2103 B, `9845799d`/4008 B and `9e52242b`/19455 B. Actual committed
module/test hashes match. Final-head host evaluation binds ef876dd4 and passed
7938 ms with offline/nonIFD/nosub/jobs0/emptybuilders/nofallback and
includeSmoke=false, emitting only existing stdenv.isLinux warnings. The earlier
owning-context7415 ms result is separate. Nix parsing, assembled ash syntax,
format103 ms and seven successful precommit/commit-message pairs retain their
narrow scope. The first RuboCop refusal remains recorded; correct declared
project plus Ruby-default GEM_PATH resolved it without bypass. Tool Ruby3.4.12
is distinct from guest Ruby3.4.13.

Complete-history conclusion: the seven logical commits from8cab toef876 remain
coherent. Host owner33af2812/v3 becomes
`3a31f228a7785d8155b9344759198976bba45431`/v4 with the caused correction,
truthful rationale/chronology and preserved author/date. Six successors end at
d8fc85c5, c7d60e5f, 6ae21b93, 959cc5c7, bf9fa726 and ef876dd4; each preserves
its exact relative patch/message and author/date with normal new committer
dates. Every corresponding replay tree differs by the identical two-path
correction, with no hidden blob/mode/input change. Root lockf7e1e28 is unchanged;
dated0e6 backup, old reviewed refs/objects and stashe1e5d9c remain. No obsolete,
WIP/fixup/repair approach or redundant new dependency stream remains. All38
dependency files retain one feature-range update and their previously reviewed
distinct purposes. **No migrations**: osup changes remain version/manual
metadata, without conversion or transitional state.

Documentation conclusion: `docs/os/testing.md` stays accurate and discoverable
for focused host checks and the original switch runtime. No public option,
operator step or recovery behavior changed, so additional product prose is
unnecessary. H-v4 owns lasting rationale; H-runtime owns this execution's
evidence/next steps. README/MkDocs/docs remain unchanged, preserving entry
points, prerequisites, keep-marker and rollback restrictions.

Remaining required checks: consume the actual reviewed tracked module through
the exact original absolute83ig disable/import boundary, omit441b instrumentation,
assemble fresh stage1/initrd and prove selected packed bytes equal originalmiww
except the unique corrected command. Then run one separately admitted unchanged
ten-example case with original image/runner/kernel/resources/targets and normal
teardown. Those checks have not run. Selector evidence does not establish actual
listener cessation, keep-marker guest behavior or full-host equality. Earlier
H/G/K and port results retain only their actual inputs; K's separate lineage and
the final combined-source disposition remain outstanding.

Final reviewer recheck found exact ef876dd4/treeb67462ef, expected branch, clean
worktree/index and no in-progress Git operation; canonicaldf7/tree8c06019 remains
clean and untouched. Lead continuation `54b78698-9c89-4c36-b832-a5226d4707d8`
removes the H review hold and returns candidate preparation/validation to its
existing owner. No build/VM/publication/adoption/default integration/deployment,
lifecycle action or whole-initiative readiness follows from this report.

## 8cab baseline refresh: bounded review complete, no findings

Final disposition: **0 Blocking, 0 Important, 0 Advisory**. Lead accepts the
retained independent report below. Kbd604a15 releases exact0e6e/tree8df15 for
normal publication on the owned feature branch and its existing full CI route.
No publication, artifact or runtime success follows from review acceptance.

Assignment4cefc8f6-50c0-47a8-a9af-61f04c55862c, real review turn
01a234e9-33f2-7073-8b36-3b975680ce19. Retained reviewer0 confirmed trusted
session/current, absent DEV_SESSION markers, live42 identity/settings and
independence: gpt-6.1-sol/xhigh/read_only/thread
01a230e0-d2bb-7ea3-bdc9-e6e718143704. Clean committed head
0e6e749b07f6541762d82bae1e77d48bc2beb458/tree8df15b0c0c81417bb28bbb5fcb7695eaef917a28,
base8cab9a6003b2d039d35f37d7bfd17f3433802eda. General/full-seven-history refresh
disposition covers the mechanical upstream Puma baseline delta, patch/tree
equivalence, single generated stream, migrations, preserved documentation and
exact-input verification reuse. Unchanged substantive lanes from the prior
full review remain retained; this does not repeat the port/K investigation.

Lead accepted K's package for review after checking head/tree/clean status,
complete seven subjects, the actual two-file3+/3- Puma delta and supplied hashes:
history1dea72b11e8e303504325c78ba2e4798b95a66cfa25e7c2a3bae6e9eddb943e8,
diff4a2e666c3c3f167254b9283a579f0328151c4297894f4fb4fb114a1d8ee72d84,
consistencya8e49741af71d42e02edb3a826d7dd06786553cc4ca553226f0fbf59c3cb9e1a,
identity0a7f22214eea41d30a7a43d13e07a9173241b7a96dcd218e9102a25d3325a844.
Evidence lives in the isolated checkout's
`.gems/k-expectation/staging-refresh-8cab/` and latest K-runtime.md section.
The final source root changes, while K reports the same five actual producers
and exact inputs/scripts; changed Puma/exporter consumers require final-source
CI. No artifact/runtime/qualification result transfers automatically. Publication
and CI remain held pending the independent disposition. No result is implied
by this assignment or its start acknowledgement. The final report supersedes
that pending status without changing the historical check scopes.

### Retained final report from reviewer0

FINAL bounded8cab refresh/history review — reviewer0. Findings: 0 Blocking, 0 Important, 0 Advisory. No substantive or unexplained refresh delta found.

Identity/role: dev-session current matches2026-12-01-vpsadminos-nixpkgs-2611 and trusted workspace binding; both DEV_SESSION variables absent. Live roster42 confirms reviewer0/thread01a230e0-d2bb-7ea3-bdc9-e6e718143704, saved gpt-6.1-sol/xhigh/read_only/review purpose. Independence retained. Applied mandatory-change-review/general reference and applicable retained workspace/repository guidance. Direct read-only source/evidence/history inspection; no agents, source/index/history/file writes, tests/evals/builds/API polls or lifecycle actions. This affected review reuses unchanged architecture/scope/risk conclusions from the prior K report and the lead’s accepted direct Step9 closure of K-DOC-1; it does not repeat unchanged port/K correctness investigation.

Exact ranges: oldc02023fb91aca5dcf098b67ebe43861c23d53bde..7861b4a37125f01030ff810a85ab803e4f14ba03/treeab30e404ae87e83b03d79983f83b140ff75b2e6a; new8cab9a6003b2d039d35f37d7bfd17f3433802eda..0e6e749b07f6541762d82bae1e77d48bc2beb458/tree8df15b0c0c81417bb28bbb5fcb7695eaef917a28. New feature range remains seven commits/129paths. The affected old-to-new tree delta is exactly2paths,+3/-3.

Independent baseline/tree proof: actual8cab has sole parentc020 and only updates osctl-exporter/Gemfile.lock Puma8.1.3→8.1.4 plus gemset.nix version/hash. For the base and EACH of seven corresponding replay trees, I independently reconstructed the exact three text replacements in memory and compared actual blobs. Every pair differs only in those same two paths, precisely by upstream Puma version/hash, with modes unchanged. Therefore final tree is corrected reviewed7861 plus exact upstream Puma adjustment; no manual source reconciliation or hidden port change is present. Both final files equal supplied expected files; actual final diff equals final-two-file.diff. Primary flake.lock blobf7e1e28.../SHAa127b098... and all other entries/modes/H/K code/docs are unchanged.

Complete seven-history mapping independently verified:
96d4db18952e23c8923d35248f5abf9d669ca2ad→33af2812dcf65eae6665bd68b4f9942cc1f51c92
b485992c2c32a4e513cf239fff5a85b1b84094f9→a44635d8ea1a0ade861b34ce0867aab9216c8dc8
fe09ea6ff7cd2fc97fcd7d5aed89631e58485e8b→4faf6954b96a2e3e26e1bdcd70a0d265c1252a73
bc249d7282ec78e5d9a5fe2d47d10bbe945d4294→cc28a5abb48789511dc6635e24fcb0460dcc97b5
3bc3c6f77af732d81a957c684ea79f89b710df69→68c5d33551db7d59684f7e1a2096d63e1d665705
127ed2d0ee884fc05e38ae78ff503f037296ba64→ceeb8e1b1cfbb7abab7f6d4e509e2c73e6302e24
7861b4a37125f01030ff810a85ab803e4f14ba03→0e6e749b07f6541762d82bae1e77d48bc2beb458

All seven preserve exact messages, author/committer identities and dates, stable patch IDs and complete content hunks. Six raw patches are byte-identical; Vgenerated differs ONLY in the two index blob metadata lines. Same-file overlap is disjoint from the port’s version/dependency hunks. Retaining H/G/K logical versions and the generated subject-only message is correct for this pure transplant; no invented revision is needed.

History/consolidation/migrations: no obsolete approach, superseded implementation, WIP/fixup or extra generated update remains. Each of38 dependency files is touched once in the feature range: primary pin in H and generated package stream in Vgenerated. Upstream8cab’s Puma maintenance is pre-existing baseline content, distinct from the port’s local26.05→26.11 packaging changes; it is not an additional redundant feature stream to fold. Historical guest/baseline pins and independent prebase JSON bugfix retain their reviewed distinct roles. NO MIGRATIONS; no migration/upgrade implementation path changes, only osup version/manual metadata as before. Dated refs/backup/2026-12-02-k-before-staging-refresh-7861 resolves to exact7861; earlier backup refs/objects remain. Stashe1e5d9c877be155390bdd6c47ab508879323c815 equals before receipt. Canonicaldf7/tree8c06019 and H5306/tree208374a remain clean/unadopted.

Quick evidence: supplied history1dea72b1..., two-file diff4a2e666c..., consistencya8e49741..., final identity0a7f2221... SHA256 values match actual files. Raw replay logs show clean normal seven hook pairs and successful rebase, with existing advisory TextWidth warnings. Recorded syntax/Bundler/identity exits are0. Independently compared supplied Bundler parser output and final immutable gemset data: all26 names/versions/dependency names agree, Puma8.1.4 has the exact upstream hash04mrqi38hvxangxydwlanccd6n4vcbmhidh70g8mq18f7zprv1bi, and libosctl/osctl/osctl-exporter/osctl-exportfs remain26.11.0. No repeated check/generation/install/build was run by this review.

Verification reuse: inspected immutable final-identity.nix binding actual final Git0e6e and actual exported five producer packages/planner, not a synthetic substitute. Compared its raw result and augmented receipt against corrected7861 identity records. All five drv/output paths, full manifests, target identities, ordered native inputs, prepareBody/buildPhase/checkPhase bytes are EXACT. Existing local metadata roots still point to those drvs; actual .drv byte hashes match old/new retained proofs. Source root changes from3cw09x7... to ciskr7z4..., and plan differs only in sourceRevision (39fixes/44payloads/5members/24rows). This supports reuse of those exact producer/input/quick metadata records only. It does not create successful output/inspection/capture/runtime evidence or establish current cache availability. The warm20 runner1 plan remains its historical host/instant snapshot; no new query/copy/root/plan was made here.

Baseline consumer limit: traced osctl-exporter’s bundlerEnv package/overlay to the Prometheus exporter module’s puma command/config. Puma is an actual changed runtime dependency. Five-producer equality cannot validate that exporter or the final system; normal actual final-source CI remains required. No runtime qualification is transferred from7861/df7 or older inputs.

Documentation: docs/PORTING/README/MkDocs entries are byte-preserved from corrected7861. Prior accepted process/target placement and K-DOC-1 factual scoping therefore survive unchanged. Recovery/rollback/older-boot restrictions, historicalcf062 evidence and current expected-vs-observed distinctions are retained. No additional product prose is useful for this unrelated mechanical baseline replay; exact refresh/check/results belong in existing K-runtime/design/state/review. No move/retirement/new operator procedure.

Remaining limits unchanged: final-source full CI and changed exporter consumer; all-five strict artifact/builtin-ZFS results before successful final capture; public closure/NAR/cache signatures/profiles; complete24-row development semantic/count closure and affected ordinary workloads; older-boot/newer-userspace and1800-second release qualification. 300-second development-short is not release qualification. Accepted H two-helper compile/G runtime and previous port reviews retain only their exact supported inputs. This bounded disposition finds no refresh/history blocker; it is not whole-port readiness, artifact success, publication/adoption/merge/deployment or lifecycle approval. The selected normal full-CI route and stop-first-failure/all-five-before-capture constraints remain with lead/owners.

Final recheck: own branch2026-12-01-vpsadminos-nixpkgs-2611-k-expectation HEAD0e6e749b07f6541762d82bae1e77d48bc2beb458/tree8df15b0c0c81417bb28bbb5fcb7695eaef917a28; worktree/status/index empty; no rebase/merge/cherry-pick state. Lead retains this report in existing review.md. Session stays open.
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/

## K expectation correction: affected review complete, doc finding resolved

Assignment c9318b06, retained reviewer0/Sol-xhigh/read_only/thread
01a230e0-d2bb-7ea3-bdc9-e6e718143704/live42, clean df8829b3/tree4984f622,
basec020. Final report: **0 Blocking, 1 Important K-DOC-1, 0 Advisory**.
Lead accepts the report. K-DOC-1 is resolved by the narrow committed correction
below; actual builder/resource/dependency admission remains pending.

Direct Step9 verification: final isolated
`7861b4a37125f01030ff810a85ab803e4f14ba03`, tree
`ab30e404ae87e83b03d79983f83b140ff75b2e6a`, differs from reviewed df8829 ONLY
in docs/os/livepatches/6.12.113.md (+79/-68), exact main-lead wording SHA
`2f61ff523597c4d4bc3bb101d478ffcfa05da504bc283f0ef00f3cfdf3b5e1b3`.
Committed blob/hash/single-path diff/head/tree/clean status directly verified.
Page-wide summary/index/table/later measured observations now historical; all
five current artifact inspection/capture/qualification pending. Links/anchors/
code/table identity fields and runtime/olderboot/operator-recovery/eligibility
sections preserved by the writing pass. No code/process behavior changed.
Normal hooked Kv4 fe09 replaces K1cab, four faithful successors, authors/dates/
H-G objects/otherentries-modes-lock/stash/backups preserved. History receipt
3a372b8f9c99fe0df185153be482a7d2122c4fff6b2ccc42ffb206f286f882aa.
Final identity receipt695e45d35ae9263d8af09e9a4e11b1398ef48321c3902e040c938c2310e3600a
binds changed immutable source root to exactly same five drvs/outputs/manifests/
targets/build-check script bytes as reviewed df8829, metadata protected normally.
No graph/build/quick-test repetition or qualification transfer. Requested factual
scope reduction verified directly; no additional review round under Step9.

**Important K-DOC-1**, general/risk, logical K-v3 1cab2392:
docs/os/livepatches/6.12.113.md summary79–88, table105–108 and later passages
still call prior five-artifact inspection/reuse results current, contradicting
five new unbuilt final identities. The newly scoped release-1 paragraph does
not resolve these page-wide claims. Lead accepts finding. K a5ba5ee3 prepares
same-page factual draft in ignored evidence while product HEAD remains frozen;
main lead performs the wording pass. Preserve historical artifact/cf062 runtime
receipts and recovery; mark current inspection/capture pending, no backfill.
Final clean head/tree/status and canonical df7/stash rechecked unchanged.

No additional correctness finding. General/architecture: the actual final-pkgs
path-bound carrier derives normal compiler from source legacyPackages, so an
overlaid compiler cannot self-authorize. Configured context identity, service/
planner and raw-descriptor consumers converge through once-only expected
resolution before validation/hashing; selected fields, not raw context, enter
the manifest. Original exact9 is preserved; only .1 exact bound source/kernel/
target/GNU16.2.0 candidate adds one import. Full strict inspector remains intact.
Scope/risk: eight paths are necessary existing-consumer glue, no registry or
importer framework, payload/config/kernel/pin/ordinal change or blanket compiler
rule. Matching metadata predicts a candidate; it does not prove all configurations
emit the closure. Optimization/caller attribution remains unproved.

Quick evidence/roots verified without reruns: focused positive/negative provider,
overlay trap/static normalization/malformed function/digest checks, actual immutable
production/planner allfive equality, eighteen inspector units and missing/extra
refusal; receipt0568fac4/history67484227/proposal244db5 hashes match. Five actual
drv byte hashes/strict checkPhase/doCheck=1, 34direct/31shared inputs and no
member-output dependencies established as metadata, not build/cache availability.

Independent full seven-history: H96d4/Gb485 literally unchanged, K-v2ba6→v3
1cab folded coherently, four later patches/messages/identities/dates preserved,
every post-K tree differs only in eight correction files. Final correction.patch,
H delta/other entries/modes/locka127/stash/backups/old objects retained. Independent
prebase JSON baseline fix and historical guest pins keep supported distinct roles.
No obsolete/WIP/fixup/repeated pin/generated stream. **NO MIGRATIONS**; osup
changes are version/manual metadata, no conversion/transitional state.

Docs placement/navigation/preservation otherwise sound: process owns callable
selection/identity/exact inspection/new-realization contract; target owns supported
realization-specific qualification. Both in MkDocs Kernel livepatches navigation.
Execution receipts remain K-runtime/design/state, no recovery/rollback prerequisite
lost or operator activation changed. Factual scope requires K-DOC-1 correction.

Remaining allfive artifact/builtin-ZFS/capture/closure/public NAR-signature/profile,
24development semantic/count rows, ordinary/olderboot and1800s release qualification
not supplied by this review; 300s development is not release. Prior H/G/V/K proofs
retain actual inputs, no df7 runtime transfer. No readiness/adoption/publication/
merge/deployment/lifecycle approval. Reviewer authorizes direct verification of
the requested narrow factual fix under skill step9; no extra review merely to
confirm it. K cc2675aa owns doc-only hooked correction/replay/final identity proof.

## H systemd BPF lookup correction: final affected review accepted

Post-review verification: actual two-helper compile/output receipt
`76ce6a661c9cf5aa55768ec4cf5298a63ffea2b81273009fe2432f88f9aa3c7e` accepted.
Native c5df7fc3/source27743 joined0, execution-wrapper12530ms scope retained.
Both output/deriver/content NAR/public roots and native/BPF ELF bytes established,
four assessed builds/eleven substitutions matched. Nonfatal warnings retained.
No executable/BPF probe, loader/verifier/runtime/H8/26.05 qualification follows.
The remaining-limit statement below records the review-time boundary.

Retained reviewer0, saved gpt-6.1-sol/xhigh/read_only, thread
`01a230e0-d2bb-7ea3-bdc9-e6e718143704`, completed all four affected lanes at
isolated `5306f1b7c2b52883527389544f6d6d203d0ae298`, tree
`208374a920970279b972896511523f4a55f99abd`, basec020. Bound identity, roster42,
settings, independence and final clean head/tree rechecked. Assignment fbf04666;
no overrides, nested reviewers, mutations, checks, builds or CI reads.
**No new Blocking, Important or Advisory findings. Lead accepted the report.**

General: independently reconstructed exact df7 delta, one file +2/-8; both
lookups use actual systemd262.2 src/bpf, obsolete fallback branches removed.
Stock programs/header, missing-file errors, flags, outputs/skeletons/loaders
and assertions byte-preserved. Independently checked three stock file hashes,
consumed identifiers and Meson registrations. Architecture: existing two owning
helpers/package set remain owners; tiny direct paths need no resolver or shared
abstraction. Scope: bounded correction, no fake program, pin/config/kernel or
test-selection change. Risk: security programs/assertions still enforced; source
presence/identifiers do not prove compiler, verifier, loader or runtime behavior.

Compile preparation independently inspected without evaluation: whole-file
SHA4aee4a6d... and exact slice SHA43e91320... select the two actual owning
mkDerivation bindings; immutable finalsource/same primary3fdd/test overlay/cd7
assertions and input identities retained. Extra make-test framework overlay
does not feed these helpers. Normal parse/format/exact-transform and seven hook
pairs checked from raw receipts, no reruns. Initial trust refusal normally
reconciled through private hook install/sign. Receipt607edacc... and proposal
d4fd515b... hashes and bound evidence verified. Two-helper compile is a faithful
smallest boundary; advertised four builds/eleven substitutions exclude kernel
or full compiler source compilation. This review executed no compile.

Independent full seven-series history: first H owner f6bb→96d4 retains author/
date and truthful v3; six successors preserve exact patches/messages/identities/
dates. Corresponding trees differ only in ebpf.nix; all modes/other entries and
locka127 equal. Old objects and exactdf7 dated backup retained; canonical df7
HEAD/status/index unchanged. Prebase f709 introduced old lookup and base equals
df7; primary9aa→3fdd port causes this compatibility fix, coherently folded in H.
Separate prebase JSON-resource bugfix preserved. No obsolete/fixup/WIP/residual
history, repeated pin/generated stream or lost historical guest/baseline role.
Each38 root/package dependency files still touched once. **No migrations.**

Documentation: direct owning code/truthful port message suffice for internal
lookup behavior; acquisition/failure/tool/check receipts belong to H-runtime,
design and state. No new public contract/operator procedure, moved prerequisites,
retired recovery or lost rollback/upgrade guidance. Prior placement conclusions
retain their unchanged scope.

Remaining: actual compile/output/deriver/root/content acceptance, then real
verifier/load/runtime/H8/retained26.05 evidence. Leaf compilation alone supplies
no VM proof; original df7 CI manifest remains prebuild-blocked. Old full failed
leaf inputs absent, so no historical byte equality. K correction is unrelated
and unreviewed here; capture/qualification/ordinary/older-boot/release limits,
300s versus1800s and recovery/rollback gaps remain. Final for this committed H
deliverable, not whole-port readiness or adoption/publication/integration.

## Direct-JSON correction: final affected review accepted

Retained reviewer0, saved gpt-6.1-sol/xhigh/read_only, thread
`01a230e0-d2bb-7ea3-bdc9-e6e718143704`, independently completed all four affected
lanes at exact `df7fcee24e07a29279ff4962a360a7ab192a5ced`, tree
`8c06019bd6a2080c53c08d63f3a5c6810771be2d`, parent249/basec020. Bound identity,
roster42/settings/independence and final clean head/tree rechecked; no overrides,
nested reviewers, mutations, tests, builds or CI reads. **No new Blocking,
Important or Advisory findings. Lead accepted the report.**

General: one optional resources argument matches normal TestList and retains
TestResources nil/default behavior. Actual executable parsing/construction is
covered with real Test/TestResources, bounded Executor interception and scoped
ARGV/TestConfig stubs; all five fields and absent-field compatibility covered.
Architecture: existing schema, Test construction and ResourcePool remain owners;
packaged/offload consumers inspected, no duplicated scheduling/defaults or external
pin adaptation. Scope: two paths/+69, bounded regression and operational short
state paths only, no OsVm refactor/wrapper/schema/JSON/kernel/config/pin expansion.
Risk: same reservation/release path and interpretation, unchanged attempts,
timeouts/destructive semantics; forwarding does not guarantee global capacity.

Independent receipt/source hashes and raw red/green/hooks assessed: final.json
`cd1e52831882ec41db1db78ab31250094065decf7ea2116d8dd36dc0bccf3f8a`,
omitted2examples/1failure, fixed5/0 including existing Executor examples, final2/0,
syntax/RuboCop and normal hooks pass. No checks repeated by reviewer.

Full c020..df7 seven-commit history independently inspected: first six accepted249
objects literally unchanged; seventh is truthful baseline bugfix. Introducing
aa4e080f is ancestorc020 and helperblobc020==249, so no caused-port fixup to fold.
All other tree entries/modes/locka127 equal249; backup resolves249, original clean
and stash preserved. No obsolete/fixup/WIP/residual approach or new repeated pin/
generated stream. **No migrations**, no transitional state or lineage issue.
Prior H/G/K/V and distinct historical guest/immutable-baseline conclusions retained
only within unchanged scope.

Documentation: existing helper/TestList/TestResources plus focused regression
express the already-optional contract. No new operator/API/schema/recovery prose
needed; existing testing/offload docs accurate. Failure/state paths/resources/tool
identities belong to G-runtime/design/state. No moves or retirement, prior
discoverability/upgrade/rollback preservation holds.

Remaining: NEW runner86vyl/z9x is metadata only; realize and bind actual tool after
final-source alignment, never call old s1gx corrected. Next admitted runtime must
show nonzero reservations matching JSON before acceptance. Short sockets63/70
bytes<108 are operational only. No249artifact-to-df7runtime transfer, no preboot
failure treated as guest validation. H8/retained26.05/K producers/capture/publicNAR/
signatures/profile/24developmentrows/ordinary/olderboot and rollout/rollback/backup/
site recovery limits remain.300s development is not1800s release qualification.
Review is complete, not runtime/readiness/adoption/push/merge/deployment approval.

Reviewer: retained `reviewer0`, thread `01a230e0-d2bb-7ea3-bdc9-e6e718143704`,
saved `gpt-6.1-sol` / xhigh / read-only. Reviewer rechecked its bound identity,
roster settings and exact clean head. No nested agents, source/index/history/file
writes, build/test, push, deployment or lifecycle action were performed.

Reviewed range: `c02023fb91aca5dcf098b67ebe43861c23d53bde..0837bec8f545ca8b70210a454abf7fc18293b2af`.
Tree: `6aa75273aa4d406e831c4c8c816dbc703025a84a`. Final source recheck was unchanged.
Risk: High. All four mandatory lanes completed. The full report was delivered
to the lead in this conversation; this record retains its findings, conclusions
and evidence boundaries.

## Decision and advisory dispositions

No Blocking or Important findings. Review clears planned post-review checks;
it does not establish runtime verification, integration readiness, merge or
deployment approval, or release qualification.

- A1, Advisory, general/documentation, G `4a92a9c3`,
  `os/lib/nixos-container/stable/vpsadminos-26.11.nix:4`: standalone update guidance
  points to raw `stable/vpsadminos.nix`, intentionally the 26.05 boundary. Point
  only the new leaf's header URL at `stable/vpsadminos-26.11.nix`. Current bodies
  are identical; no immediate behavior defect was found.
- A2, Advisory, general/documentation, same G commit,
  `docs/containers/nixos.md:140`: add 26.11 to the existing persistent-allocation
  adapter release inventory, preserving the following allocation/mount contract.

Lead disposition: implement both exact narrow fidelity corrections through G,
with main-agent wording pass completed. No reorganization, framework or extra
runtime matrix. Fold into logical G, preserve all other patches and reviewed
backup, then inspect the focused correction and affected final-source receipts.
Under mandatory-review steps 9–10 these prescribed narrow corrections require
focused inspection, not a new whole-branch review. Any substantive deviation
returns to the applicable owner/reviewer.

## General lane

Reviewer inspected the complete final series/diff, generated and identity
commits and tests. Host checks run once before bootloader, pool, service and
activation work; failed/broken checks cannot silently continue; dry activation
skips arbitrary checks. Actual upstream 3fdd4fc initrd-SSH, pre-switch,
nix-daemon and nftables sources and retained 26.05 fragments were read. Local
SSH/console retain options, assertions, secrets, configuration and predecessor
order; firewall remains strict. Focused tests exercise changed real interfaces
and preserve existing upgrade/recovery cases.

## Architecture and repetition lane

Provider is vpsAdminOS. Reviewer inspected public `lib.vpsadminosSystem`, the
real confctl caller supplying channel pkgs, configuration netboot/SSH/dist
consumers, image helpers/Makefile routes and generated flakes. Primary host and
external pkgs remain separate; no downstream configuration pin change is needed
by this source port. Guest lock conversion remains in its existing owner and
namespaces the complete actual graph rather than duplicating a dependency
catalog. Numbered templates reuse `mkNixosTemplate`; standalone release leaves
intentionally duplicate a self-contained public boundary. The producer consumes
the configured kernel's effective standard patch phase once, before dev/config
overlays, preserves native input order and rejects unreproducible custom prep.
No unjustified new abstraction or framework was found.

## Scope and proportionality lane

Reviewer compared the requested release-26.11 port and non-goals against the
116-file +2102/-683 diff and delivered milestones. Large additions are the
standalone leaf, targeted compatibility/tests and generated/version churn.
Producer preparation fixes a demonstrated raw-source failure rather than adding
optional kernel features. H/G/K mechanisms are bounded conventional adaptations.
No fleet/config deployment, kernel catalog/version/configuration change,
stateVersion bump, migration, image publication or release promotion entered
the diff. No extra hardening subsystem is needed before selected checks.

## Risk and compatibility lane

No concrete new authorization, data-safety or public-contract regression was
found inside the selected boundary. Retained guest inputs, copy-if-absent
initialization, raw stable/legacy exports, state formats, production-origin
upgrade baseline, ZFS/catalog and five upstream livepatch members are preserved.
Primary input movement does not move consumer channel pkgs. No coordinated node
update is introduced. Recovery limits are explicit rather than inferred from
evaluation/source equality.

## Independent whole-history and migration conclusion

Reviewer inspected all six logical commits H75d1fb45, G4a92a9c3, K0a623895,
version4ccdd188, metadata68f5b5d4 and PORTING0837bec8, complete messages/final
diff and prior-eight/current-owner mappings. It independently recomputed all
six stable patch IDs and author/date/full-message equality against pre-order
owners: all match. Its independent in-memory reconstruction of the fresh base
plus old port entries exactly matched the final tree, including modes/deletions:
116 port paths, 156 upstream-only paths, zero overlap. All five upstream
payload/qualification/docs members and their lineage are preserved.

Each of the 38 root/package dependency files is touched once in the series.
Only semantic primary lock node `nixpkgs_2` changes and every edge is preserved.
All 36 generated metadata files differ only by local 26.05.0→26.11.0 replacements
and ordering; third-party content is unchanged. Historical guest pins and the
immutable production baseline are distinct supported roles rather than redundant
primary updates. Obsolete prior pin, monolithic flake, partial graph and compiler
cutoff approaches are absent; caused repairs are folded into logical owners.
No obsolete unmerged history or redundant pin/generated stream remains.

**No migrations:** inventory empty; no transitional state conversion or migration
lineage issue.

## Independent documentation conclusion

Existing MkDocs index reaches NixOS guest, Updates and Testing guidance; root
PORTING is an appropriate maintainer how-to. Lasting host/activation/preparation
rationale stays with source/project docs; exact revisions, failures, results
and rollout state stay in session receipts. Source-gem instructions match the
Makefile/generator and distinguish metadata generation from build IDs/uploads.
Guest pins/selectors/tags and external-host-input semantics agree with source
apart from A1/A2. Persisted-allocation recovery limits, prior-lock/generation
recovery, userspace-upgrade lifecycle/retirement restrictions and livepatch
rollback limits are preserved. No move/retirement hides prerequisites, warnings
or recovery steps. Docs are usable without private records. No broader README
or navigation project is needed.

## Evidence boundaries and remaining checks

Reviewer read packet, plan/state/design/owner evidence, mandatory skill/all four
lane references and applicable workspace/repository guidance. It performed only
bounded in-memory Git/JSON comparisons, not builds or tests. It independently
compared all eight final emitted locks against the actual source lock: ten nodes
each, full transformed nodes/edges, exact final self revision and guest roots
25.11 b6018f…,26.05 9aa1957…,26.11 3fdd4fc… or independent unstable e713f….
H raw final metadata/spec receipts bind0837/tree6aa752,21 examples/0 failures
with cached Ruby3.4.12; target Ruby3.4.13 runtime is not thereby proved. K reuse,
plan/status receipts explicitly retain false real-builtin-ZFS/full-producer/VM
claims. No earlier-session runtime/build evidence was transferred by review.

Still required: exact final host/two primary-template artifact builds and actual
persistence-check execution; selected host8 and guest VM batch; real configured
builtin-ZFS preparation; all-five producer capture/closure/inspection and one
complete tip .5 development campaign/count closure plus retained-target ordinary
workload, with workload/AMD/Intel boundaries. A300s development-short campaign
is not1800s release qualification and does not qualify or promote.

Old-installed-host→candidate boot→old rollback, backup restoration, site
HTTP/PXE/kexec recovery and consumer configuration builds/pins remain unproven
or separately scoped. Userspace-transition/fresh-install cases cannot replace
those claims. Session remains open; no integration or deployment approval exists.

## Focused correction verification after review

Lead inspected G's exact two-line diff, final preservation/mapping receipt and
revised message. A1/A2 are fixed exactly as prescribed, preserving every other
tree entry/blob/mode and selected input. Current final head is
`c38b7ec73c6337fb325a480d398cee70412b4422`, tree
`1787bc8cb3934036a8bb5061e2d13cacd77ee90a`, same review basec02023fb.
Revised Gv2 is `8e53c81a018235186ec0fff4226cf058217a204c`; five unaffected
patch IDs/messages/author+committer identities/dates match, H object is unchanged.
Generated metadata remains subject-only; no fixup residue. Normal hooks passed,
reviewed backup/stash preserved, original/topic source/index clean and all effects
joined. Exact proof is project `.gems/g-review-fix/final.json` and
`exact-two-lines.diff`, with complete mapping/series/hook logs.

This is lead narrow-fix verification under mandatory-review steps9–10, not a
claim the independent reviewer inspected c38. The original full review remains
applicable. Only final self/input/derivation freshness is being refreshed; prior
spec/smoke/source/compiler/lightweight/runtime matrix scope is not silently
expanded. Actual builds, VMs and real producer qualification remain unrun.

## Independent affected-change review of K v2

Reviewer0 completed the affected final review with **no Blocking, Important or
Advisory findings**. Saved identity/settings were independently verified:
gpt-6.1-sol/xhigh/read_only, roster42/thread
`01a230e0-d2bb-7ea3-bdc9-e6e718143704`; no overrides or nested reviewers.
Assignment `bb61514f-05d4-43c5-8535-e3f25913218e`, fresh turn
`01a23298-927b-7161-a1e8-97862b404560`. Reviewed clean head
`b3d52862ef22e8f1cc2971fd55ae76cd7d04180a`, tree
`c5ffde12d072b39e521dd411af9831c2cabfbe57`, base
`c02023fb91aca5dcf098b67ebe43861c23d53bde`; final recheck unchanged.
Lead accepts this report. The full delivered report remains in this lead's
conversation; this section retains its conclusions and evidence boundaries.

Scope was exact c38..b3 delta, complete owning K-v2
`d6678a9fdef2d502a58d6d9e186f51f4e01849c6`, adjacent provider/consumer/fixture
interfaces and updated complete six-commit history. Prior full H/G/V conclusions
remain applicable; accepted G two-line corrections were independently confirmed.
High risk, all four affected lanes; no unrelated whole-source review repeated.

- General: direct `map escapeShellArg preparation.patches` retains path values
  until the selected release26.11 helper materializes them. Reviewer inspected
  actual3fdd4fc lib/strings.nix:1252. Standard patchPhase, pre/post commands,
  flags/order/native inputs remain unchanged. The independent true-path fixture
  exposes the old omission; red assertion and green exit0 are evidenced. The
  separate writeText postConfig dependency and builtin/pre/post/order/shebang/
  symvers/module.lds/refusal cases remain. Existing tiny sandbox logs establish
  actual patch application and both commands0; reviewer did not rebuild it.
- Architecture/repetition: ownership stays in the existing producer consuming
  mkConfiguredTarget.targetBuild.sourcePreparation. The existing library owns
  materialization/quoting; no wrapper, second preparation, source-tree dependency,
  registry or new producer output. One10-line fixture is proportionate and not
  admitted indirectly through payload/framework bytes.
- Scope: exact3paths,+16/-19; one production expression and focused fixture
  correction. No input refresh, host/config/workflow/results change, framework
  or expanded runtime matrix. Real producer/campaign gates remain necessary.
- Risk/compatibility: serialized old/new .1 inputs.drvs are identical, no source
  input removed, exactly3 standalone patch inputs added. Reviewer independently
  hashed original/materialized bridge/cast/randstruct patches; bytes match.
  BuildPhase equals after only3path substitutions; only buildPhase/out differ
  in the environment. Native/configured identities/payloads/selection preserved.
  No public/persisted-state/coordinated-upgrade/recovery contract changes.
  Proof applies to selected release26.11 helper, not arbitrary supplied libraries.

Reviewer verified conclusion SHA256
`7986428014aff246d0f3cebe8cfe7e00bf6d6801cc16f1d0e272ca4216ecbacc`, raw
audit/serialized derivations/red-green/fixture/status/frozen/final-metadata/history
receipts, design and retained packet. All5 final producers share the audited
target/native/preparation body; final .1 body appears verbatim in actual
serialized buildPhase. Final plan equals actual c38 expected plan after only
sourceRevision:5members/39fixes/44payloads/24rows,8generic+16targetedAMD and
16coverage tuples. Final producer drv/output identities remain evaluated/unbuilt.

Independent history conclusion: H75d1fb45/G8e53c81a unchanged; K63d40487 folded
into d6678a9f; V successors fc2a683a/2ddace11/b3d52862 have identical diffs,
full messages/authors/author dates to c38 predecessors. K author/date preserved,
truthful v1/v2 history, maximum message width74; backup resolves to exactc38.
Whole tree/modes/deletions differs only in3K paths;0837→c38 only accepted2G doc
paths. Four normal hook runs pass. No fixup/WIP/residual superseded K approach.
Each38dependency file remains touched once; root lock equals original reviewed
lock, no new repeated pin/generated stream. Historical inputs/immutable baseline
retain supported-role rationale. **No migrations**, transitional conversion or
migration-lineage issue. All-five upstream preservation conclusions unchanged.

Documentation conclusion: no product prose needed for internal input-context
correction; existing source comments/PORTING/livepatch rationale remain accurate.
Failure revisions/logs/identities belong in existing session execution evidence.
No move/retirement/navigation framework or public upgrade instruction needed;
prior recovery/upgrade/rollback and placement/discoverability conclusions retained.

Still unproven for b3: all5 real producer capture/configured builtin-ZFS,
module inspection/complete closures/public NAR/cache signatures/profiles,
all24development runtime rows/semantic+count closure and retained-target ordinary
workload. Successful c38 discovery supplies selection/affectedPlan0 only; failed
capture/results do not transfer. H/G artifact/CI receipts retain actual input
scope; unchanged source is not new-head runtime proof.300s development-short is
not1800s release qualification. Host/guest/olderboot/newer-userspace/installed
rollback/backup/site recovery limits remain. Review clears fresh exact-source
CI-first preparation; no merge readiness, integration/deployment/release approval.
Reviewer performed no write/build/test/VM/poll/push/retry/lifecycle action.

## Independent affected-change review of H aggregation adapter

Reviewer0 completed H affected final review with **no Blocking, Important or
Advisory findings**. Bound session/live roster42/purpose/thread and saved
gpt-6.1-sol/xhigh/read_only verified; no overrides or nested reviewers.
Assignment820c011c-4c12-46b9-9df5-c0c4545b70ed, fresh turn
01a2332f-44f7-7ae3-8296-dc422ab7ef7b. Reviewed committed clean isolated head
`249be77bf7bbfae5ff56bc49d0d66aba66158d38`, tree
`f710cb5fbeeef5efffa7d831f9230fca0f2d7e88`, base
`c02023fb91aca5dcf098b67ebe43861c23d53bde`; final recheck unchanged.
Original published b3 remains clean/unadopted. Lead accepts this report; full
delivered report remains in the lead conversation, conclusions retained here.

Scope: exact b3..249 five-path +259/-1 delta, owning H-v2
`f6bb67ab7bb314bd876d0e0dcefdf7d94b319e8b`, adjacent upstream/provider/consumer/
test interfaces and complete updated six-series. Prior G/K/V conclusions retain
scope. High risk, all four affected lanes; no unrelated whole-source repeat.

- General: reviewer inspected selected3fdd upstream kernel module/aggregator,
  retained26.05 versions, custom manual module install, RTNL fixture, stage1
  consumer and buildEnv. Actual CI log19517 confirms writable-join missing
  modules.cer before VM. Local factory retains pathsToLink, single-version/
  no-module/readonly/explicitdepmod behavior. Certificate-bearing cp/sed/xargs
  normalized bytes/order match selected upstream. Legacy skips only absent
  certificate format, no fabricated bundle; existing/dangling base chooses
  merge, missing sidecars fail, orphan sidecars behind links refuse clearly.
- Architecture:12-line wrapper forwards actual upstream arguments and changes
  only lexical pkgs.aggregateModules; no global/guest overlay. Upstream retains
  modulesTree type/default/apply/name/callerlist. Supplied pkgs.callPackage/
  stdenvNoCC/kmod/buildEnv remain provider; retained26.05 apply interface is
  compatible. Provenance-linked short factory is justified by producer/consumer
  mismatch; no full module copy, duplicate options or generalized registry.
- Scope: five files; most growth is focused recipe/eight cases. Legacy versus
  invalid mixed certificate formats is required, not optional hardening.
  No kernel/config/signing/key/RTNL/pin/workflow/results/launcher change.
  Small real join is the remaining integration proof, not another112prebuild.
- Risk: no signed module/certificate data is re-signed, dropped, invented or
  altered. Present bundle keeps upstream merge/failures; readonly shortcut
  unchanged. Symlink-removal copy and immutability tests preserve input bytes.
  Sidecars without base explicitly refuse unproved compatibility. No public
  module interface, persisted state, migration, coordinated node update or
  rollback contract change. Real indexing remains unproven.

Reviewer verified history SHAa7777e9977e467806124c8e580be738d48b5b9d545f1f1dc5e8287e052ae25be,
finalsource SHA0d094244d840ff0686128004ee55a0221a6e698940e3df7e54bb17ab42eb6310,
hooks SHAad9098553b3caee694e23c3c7f952881e2474eccbac8cd068679e4f693f2d4cd
and all five current file hashes. Saved synthetic status0/4918ms,3small builds/
0fetches, raw eight passing cases. Actual postBuild runs with controlled depmod,
exact certificate bytes/order/immutableinputs and negative cases; actual selected
upstream option passes wrapper type/default/apply/name/list assertions.
Reviewer did not test/build/evaluate; synthetic evidence is not real indexing.

Independent history: Hf6bb67ab/G8608454e/Kda47dd6f/Vsource0a1d653d/
Vgem953db9f5/Vdocs249be77b. H author/date retained, truthful v1/v2 rationale,
message lines<=75. Five successor patches/full messages/author+committer identities/
dates exactly equal b3 predecessors. Every old/new tree pair differs only same
five H paths including modes/deletions; final intended tree exact. Backup=b3,
original HEAD/status/index hash preserved, lock unchanged, topicclean, six normal
hook pairs pass. No fixup/WIP/residual obsolete host approach. Each38dependency
file touched once, no new repeated pin/generated stream; historical guest and
immutable baseline supported roles preserved. **No migrations**, transitional
conversion or migration-lineage issue. Earlier upstreamfive/Kcontext preserved.

Documentation: no extra product prose needed. Lasting rationale/upstream
provenance/legacy-cert-refusal contracts live with wrapper/factory; controlled
depmod limit beside tests. Existing public kernel/module/recovery contracts
unchanged, no new operator/upgrade/rollback/navigation steps. Failure revisions,
incomplete old input attestation and results stay session evidence. No move or
retirement loses prerequisites/failure/recovery; prior placement conclusions hold.

Remaining: manifest d050cea6... independently hash-matched319scripts/112requests,
H8+retained26.05 pair selected but prebuild-blocked, no runtime. Complete failed
jli3 inputs/config not exported; devpyk2→qg212/k66/config64g4/source51d3bf4 and
RTNLmw716 reconstruction are bounded references, not exact old replay. A owns
missing exact dev/fixture availability; absence is not cache miss. Next only
corrected RTNL join with realdepmod after prerequisites/plan admission, checking
fixture indexing/bytes/no invented certificate. Direct Nix proposal unexecuted;
no kernel/compiler/globalprebuild/JSONVM/newlauncher authorized. Corrected final
source CI/host/guest acceptance still required; b3 artifacts keep actual inputs,
no249runtime transfer. K capture/inspection/closure/public NAR/signatures/profile/
24developmentrows/count/ordinary/olderboot limits unchanged;300s!=1800srelease.
Installed old→newboot→oldrollback/backup/site recovery limits remain.

Review clears bounded real-join preparation only, not readiness/adoption/push/
merge/deploy/release approval. No reviewer write/test/eval/build/CIpoll/history/
push/retry/VM/lifecycle/nested agent action. Session remains open.


## K .2 final affected review accepted — 2026-12-02

Lead accepted retained reviewer0's completed request
`963cd9c0-dcac-4b9f-915f-465ed7a1b5b4` on exact9f1/treea631/base8cab.
Risk: high (host livepatch compatibility); all four review lanes, full seven-commit
history and documentation covered. Saved Sol/xhigh/read-only identity and
independence were verified; no fallback or reviewer rerun was used.
Findings: **0 Blocking, 0 Important, 0 Advisory**. The report below is the exact
received report, retained without recreating the review. No remediation is due.

Acceptance to K: message `b8009274-7c7b-4569-a0af-1cf5baefdd8e`, actual turn
`01a235f9-230b-7d40-9cb9-3d6ef4822470`. K's source window is released and9f1
remains frozen. Publication and full CI are held to batch the known ordinary
runtime fixes, avoiding another unchanged failing campaign. Actual strict
producers/capture/qualification and A/G/H runtime failures remain open; this is
not whole-port readiness, integration, deployment or lifecycle approval.

### Received reviewer report

Team assignment from reviewer0 to lead:

FINAL K .2 target-bound closure/ownership affected review — reviewer0.
Findings: 0 Blocking, 0 Important, 0 Advisory. No supported-behavior defect found in this correction. Material evidence/runtime limits remain below.

Exact reviewed source: base8cab9a6003b2d039d35f37d7bfd17f3433802eda; old published/reviewed0e6e749b07f6541762d82bae1e77d48bc2beb458/tree8df15b0c0c81417bb28bbb5fcb7695eaef917a28; final9f1aa1b4e17850c757eec30640c13f1aa850a9ae/treea63131c08c44681b01c444a26a462384ca581d5b. Own isolated topic branch/worktree as assigned. Independently inspected complete nine-path,+334/-67 affected diff and seven-commit history; complete range133paths,+3204/-823. Unchanged port/H/G/V conclusions reused within their actual scopes, not rerun.

Identity: dev-session current and trusted workspace/session binding match; both DEV_SESSION variables absent. Live roster42 verifies retainedreviewer0/thread01a230e0-d2bb-7ea3-bdc9-e6e718143704/gpt-6.1-sol/xhigh/read_only/review purpose. Independence retained. Read mandatory-change-review and all four lane references/applicable guidance. Direct read-only source/history/evidence review, no nested agents, tests/evals/builds/API polls or source/index/history/record/lifecycle writes.

General: the private6.12.113-current-target.nix is the previous .1 predicate extracted with indentation only; no match condition changed. .1’s selected manifest/drv is unchanged. .2 retains the original expected literal/remainder byte-for-byte, authors exactly the diagnosed seven removed/21 added imports, and appends exactly tca_action_gd@1/tcf_action_add@1. Current selection is63functions/373imports, fallback61/359. TC ownership selects the original2 plus those2 under the same predicate. No observed output is read by product selection, no union/optional import and no blanket GCC match.

fix.functions is resolved once in a let binding with normalized target/expectationContext, then passed to existing normalizeFunctionList. The selected lists feed exact fix/expected coverage, semantic/oracle enrichment, predecessor/independent overlap, lineage and producer/input identity. Validation/type/uniqueness/refusal rules remain. Static lists and absent/unmatched context retain old normalization. Raw catalog discovery and downstream service/planner consumers use the same normalized ownership; no unhandled raw-function consumer found. Full inspector source is literally unchanged; missing/extra/wrong-sympos functions/imports and other closure/module/framework/signature fields remain strict.

Architecture/repetition: extracting one private predicate is justified by three actual consumers (.1 expectation/.2 expectation/TC ownership), preventing mismatched admission. Static-or-pure-selector support stays at the owning normalizer and mirrors existing expected-selection semantics. Exact function tuples are declared both in expected closure and fix ownership as the existing independent authorities; equality checks catch divergence. No variant registry, importer expansion, producer exception or unrelated framework. Production and qualification metadata use identical selected manifests.

Scope/proportionality: all nine paths support the demonstrated .2 mismatch and same-canonical-fix ownership. No payload/series/source-fix/ID/provenance/oracle/framework/config/kernel/pin/ordinal/revision change. Additional TC callers reach canonical969ad6’s unchanged __tcf_action_put correction via tcf_action_put_many/delete and tca_put_bound_many; the latter skips ACT_P_CREATED and performs module_put on final destruction. The canonical patch moves locking before ref/bind updates and leaves cleanup after unlock. This is target-dependent transitive emitted coverage, not another authored source fix. Compiler inline/callsite transformation remains unproved and is not required as an invented attribution exercise. No standalone action GET/DELETE test is added or claimed.

Risk/compatibility and evidence sufficiency: independently read canonical TC patch, retained act_api source/helper paths, ordinary TC oracle, actual installed main/wrapper/lookup code and the successful producer-cwd-root.log (the earlier producer-full.log is an explicitly retained failed empty acquisition). Full-log hashfc5d3e3b... and observed closure74abb666... match. All61 old replacements remain; source accounts retain the removed-helper fix groups, including namespace/pivot-root is_path_reachable. Functions/imports are the only reported comparator differences.

Independently recomputed the21 selected vmlinux bindings (2replacements+19imports) from retained399 matching-name raw rows using the actual address-count local sympos convention, not readelf row rank. They agree with interpretation96850dfa...: unique local TC replacements in act_api.c; duplicate message objects/policy in its FILE block; skb clone at position13 in ip6_offload.c; verifier locals in verifier.c; globals at0 without invented nearest-FILE provenance. Selected data hashes/strings match retained raw bytes; identical fill-message source sites remain indistinguishable as documented.

The two Ceph imports have a weaker, candid resolver-based binding: exact installed wrapper saves the existing module before patched relink, main generates the saved module’s table and invokes create-diff-object with that table, and actual log shows successful mon_client.o/libceph and snap.o/ceph resolution. Exact lookup rejects absent/ambiguous locals and emits the resolved object/position. Main/wrapper hashesc17b2bfe.../e7c867d9... match. Raw Ceph objects/tables/types/addresses were not recovered. cp-f is unconditional; repeat linking could overwrite a saved original and no unique-link/saved-hash proof exists. No actual overwrite/copy failure/wrong target is shown. This normal-chain evidence supports preparing the exact candidate under the supported existing pipeline, not immutable provenance or runtime compatibility. I find no basis to turn that disclosed hypothetical into unrelated first-save hardening. Demonstrated overwrite/wrong-target evidence would reopen the producer issue.

Verification evidence, not rerun: completion28776289..., history0e936aee..., final immutable identityc7b406d0... and every linked completion hash match. Focused eval covers current/fallback, static equality, shared predicate/context/package/compiler/overlay negatives, invalid selector results and missing/extra/wrong-position ownership refusal. Raw19 inspector tests include six strict mutation subcases. Normal K+four-successor hook pairs pass; own JSON native ABI repair preceded hooks, preserving prior native binaries without bypass. Initial immutable identity comparison failure is accurately evidence-only: enriched manifest tuples were compared to raw inspector tuples; corrected expression projects object/symbol/sympos. Product code was unchanged for the correction. Existing TextWidth warnings remain within repository80-column rule.

Final immutable expression binds actual9f1aa1b4 source/v55anm5..., uses the actual configured service/planner, compares all5 fallback manifests against prior normalizer, and compares selected .2 raw tuples/imports to retained diagnosed closure. Independently compared recorded metadata: .1 full manifest/drv unchanged; .2 only TC fix ownership plus selected expected fields/derived identities change; .3-.5 own producer digests/expected/fix fields unchanged while ancestor/input/module identities change. Exact targets, native-input order, preparation body, payload hashes/order and generated-header identity remain equal. Plan differs only by sourceRevision:39fixes44payloads5members24rows. All5 actual .drv byte hashes and local metadata-root targets match completion; strict checkPhase remains present. Outputs are absent locally. These are metadata/input facts, not new producer outputs/capture/cache/signature/profile/row results or guessed .3-.5 closures.

Independent complete-history conclusion: H33af2812/Ga44635d8 are literal unchanged objects; K4faf6954→39eac692 is coherently folded as genuinev5 with truthful chronological rationale and preserved authors/committer dates. Four successors are:
cc28a5ab→56a1da960680ba0705359fd84994af2cecbf0063;
68c5d335→b98d10f56a4aefd4d1d710b8828ce66830a402be;
ceeb8e1b→87578a99b00327ba19887653d5321eb4dfe75e79;
0e6e749b→9f1aa1b4e17850c757eec30640c13f1aa850a9ae.
All four preserve exact relative patches/messages/authors/committer identities/dates; generated message stays subject-only. Each corresponding K-and-later tree differs by the identical nine-path binary diff; finaldiff equals correction.patch/intended correction. Other blobs/modes and root locka127b098... remain exact. Dated backup refs/heads/backup/2026-12-02-k-before-batch2-082634 retains exact0e6e; task recovery refs/old objects and stashe1e5d9c... preserved. No obsolete/superseded/WIP/fixup implementation remains, and no new repeated pin/generated stream. All38 feature dependency files are still touched once; upstream Puma baseline, supported historical guest roles and independent prebase JSON fix keep distinct reviewed purposes. NO MIGRATIONS; osup changes remain version/manual metadata, no conversion/transitional state.

Documentation placement/fidelity/preservation: process.md appropriately owns maintainer selector/ownership/identity and dependency-response semantics. Existing6.12.113 target page appropriately owns63/373 versus original61/359, same-source TC relation, raw-table/repeated-link/standalone-action coverage limits and current qualification status. It preserves historical artifact/cf062 evidence and explicitly requires new strict inspection/capture/qualification; no earlier .2 qualification transfers. Both remain discoverable through existing MkDocs Kernel livepatches navigation. README/index contracts, public activation/reversal/unknown-module refusal/retained-generation recovery and older-boot restrictions are preserved; no upgrade retirement or moved prerequisite. Individual raw receipts/rollout remain correctly in K-runtime/design/state. No product store goldens or historical backfill introduced.

Remaining limits: actual new .2-.5 strict producers, all-five successful final capture/closure/public NAR+cache signatures/profiles, complete24-row development semantic/count closure, affected ordinary workloads, older-boot/newer-userspace and1800-second release qualification remain pending. Existing TC oracle is filter creation/traffic/deletion, not explicit standalone RTM action GET/DELETE. Raw Ceph provenance and compiler attribution limits above remain. Earlier .1 success can be reused only for its identical drv/input scope, not as whole-stack success. The separate main0e6e perf/shared-exportfs/initrdSSH failures remain with A/G/H; accepted G4/H7-of8 results keep their exact inputs and do not establish this final source’s readiness. 300s development is not1800s release qualification.

Final recheck: own HEAD9f1aa1b4e17850c757eec30640c13f1aa850a9ae/treea63131c08c44681b01c444a26a462384ca581d5b, branch2026-12-01-vpsadminos-nixpkgs-2611-k-expectation; status/index empty; no rebase/merge/cherry-pick state. Canonicaldf7/tree8c06019 remains clean/unadopted. This report grants no publication/longCI/default integration/deployment/lifecycle or whole-port readiness approval. Lead retains report in existing review.md; K owns any follow-up. Session remains open.
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/


## G PID-namespace final affected review accepted — 2026-12-02

Lead accepts completed request `e4e4eb44-f0f6-4f37-89d6-9ec922b6fbf3` from
retained reviewer0, thread `01a230e0-d2bb-7ea3-bdc9-e6e718143704`, actual turn
`01a237fe-c085-7e61-ae64-980436c39d12`, saved gpt-6.1-sol/xhigh/read_only.
Live roster42 and independence verified; no fallback or settings override.
HIGH risk, all four lanes. Exact affected original0e6..ccb9025c and complete
base8cab..ccb9025c history reviewed. Findings are accepted without waiver.

One remediation window was delivered to implementer3 as
`97cd661b-b760-4a0d-9f4b-985f58cffabc`, actual turn
`01a2380e-f508-77d3-9e7f-30608c4f7769`: the two prepared source/test fixes,
focused checks and normal hooks, fold into logical owner with next truthful
version, retain exact reviewed head and successor equivalence. G-PREP stays in
ignored preparation and will bind the corrected final head before any execution.
Lead will verify direct requested fixes under mandatory-change-review steps 9–10;
no automatic reviewer rerun or build/runtime admission follows this report.

### Received reviewer report

FINAL affected review — G PID-namespace fork correction

0 Blocking, 2 Important findings, plus 1 Advisory concerning unlaunched preparation. These are the findings already reported; the proposed remediation outside the frozen source is not part of this review.

1. Important G-ERRNO — general and risk/compatibility.
Commit e0078d2fa6322a3159935971e10ada8c2e6b275b; os/packages/ruby/fork-pid-namespace.patch:63–91,141–144.
The fork result saves err/child.error, but fork_ruby returns only the PID. The new helper then snapshots ambient errno after setns, Ruby parent restoration/timer restart and handle_fork_error. The exact retained Ruby handle_fork_error restores errno only in its ep!=NULL branch; this call passes NULL. Consequently the new API does not guarantee that a final failed fork raises its original errno: intervening restoration/error-handling code can replace it. This is a source-contract defect, not an observed runtime reproduction. Preserve/export the saved final fork error for the new namespace path before its helper raises, retaining ordinary fork and existing retry behavior. The separately saved unshare-error path is already appropriate.

2. Important G-TEST-OWNERSHIP — general and risk/compatibility.
Same owning commit; libosctl/spec/libosctl/pid_namespace_fork_spec.rb:15–19,27–30,39–46.
The child writes readiness and immediately executes yield, which can create descendants. Parent ownership becomes ready=true only after the parent reads readiness. A timeout before that assignment can therefore occur after descendants exist; ensure then kills only the positive leader PID and waits only for that leader, leaving descendants outside its cleanup. This is a reachable ownership race, not a claimed observed leak. Add the conventional parent acknowledgement/start handshake: child cannot start the workload until the parent has committed group ownership; thereafter retain group-wide termination and leader reap. No process-inventory or generalized cleanup framework is needed.

3. Advisory G-PREP — existing operational preparation, not committed product.
Canonical ignored .gems/g-runtime/exportfs-prep/g-pidns-1.plan.nix:17 projects exporter.basicEnv.gems.libosctl. The exported package is the outer runCommand wrapper at os/packages/osctl-exportfs/default.nix:48; its inner bundlerApp binding/basicEnv is not exposed on that wrapper. The unlaunched expression cannot obtain the intended native producer this way. Correct that existing PREP expression using the owning bundle constructor/actual binding before separately admitted execution. This does not justify a new product passthru or framework. No evaluation was launched.

Review scope and identity:
Reconfirmed dev-session current = 2026-12-01-vpsadminos-nixpkgs-2611 with both DEV_SESSION variables absent and the trusted workspace binding intact. Live same-session roster revision42 identifies reviewer0/thread01a230e0-d2bb-7ea3-bdc9-e6e718143704, ready/review purpose, saved gpt-6.1-sol/xhigh/read_only. No setting override, authorship, nested agent or unrelated assignment was introduced. Read the mandatory skill and all four references, applicable workspace procedures, repository AGENTS and patch-series policy.

Reviewed affected comparison 0e6e749b07f6541762d82bae1e77d48bc2beb458..ccb9025c243d113f9a3f9190a9a4252c93d22623 (12 paths,+486/-8), owning commit and actual Ruby/provider/consumer interfaces. Refreshed the complete 8cab9a6003b2d039d35f37d7bfd17f3433802eda..ccb9025c243d113f9a3f9190a9a4252c93d22623 seven-commit history/final-diff disposition (141 paths,+3405/-813), reusing unchanged port conclusions only within their previous scope.

Four-lane conclusions:
• General: the two Important defects above remain in the exact reviewed source. Apart from them, the shared fork body preserves the ordinary hook order and Process.fork/block finishing, with both joins before namespace transition. The retained runtime/source receipts support the diagnosed boundary, not candidate runtime success.
• Architecture/repetition: Ruby owns the fork lifecycle; the Linux-specific named entry, thin native binding, optional mkmf link/registration guard and explicit Sys capability refusal are a coherent boundary. Production native build and runtime select the same ruby_vpsadminos. The exporter shell's explicit Ruby/Bundler selection and immutable-output-keyed gem directory address the concrete mixed-binary risk. No parallel fork implementation, global interposition or unnecessary framework was added.
• Scope/proportionality: the delivered mechanisms address the demonstrated second-fork blockage and supported package consumers. A shared-core Ruby adjustment is justified by the required suspension interval; raw fork or moving only the caller's unshare would lose required semantics. The patch/tests/package binding are proportionate to this failure. Findings call for small local corrections, not broader hardening.
• Risk/compatibility: parent namespace restoration precedes Ruby restart; child hooks remain in the new namespace; CLOEXEC descriptor/ensure ownership and saved unshare errno are sound in source. Fatal restoration exits the disposable intermediate without resuming Ruby, retaining existing outer wait/payload-cgroup responsibility. Capability absence is refused before setup effects, and unrelated consumers gain no unconditional new symbol requirement. Ordinary error reporting needs G-ERRNO; regression-process containment needs G-TEST-OWNERSHIP. Compilation, actual cleanup and namespace/runtime behavior remain unproved.

Independent complete-history/consolidation conclusion:
The shipping sequence is e0078d2,fc3cf9ea,bef06541,e61be9d1,74d47dd4,562aac12,ccb9025c. All six successors preserve byte-exact relative patches, patch IDs, full messages, authors and author dates; new committer dates are ordinary replay dates. Each corresponding tree differs by the same 12-path correction. The history-only replay78657e98 equals original0e6, and the checked pre-fold f361e9235 tree equals final. The original0e6 backup ref, other lineage refs and stash are retained; root lock and unrelated entries/modes are unchanged.
Folding this caused Ruby-release compatibility correction into the logical host-port owner is consistent with the repository policy; truthful v5 chronology identifies it without claiming H-v4 content. No obsolete approach, WIP/fixup or later repair residue remains in the seven shipping commits. No new repeated dependency/pin/generated stream was introduced; inherited primary/guest-baseline roles and the single generated dependency update remain distinct and consolidated. NO MIGRATIONS: inherited osup edits are version/manual metadata, with no new migration or persistent-format lineage.

Documentation placement/fidelity/preservation:
os/packages/ruby/README.md is an appropriate maintainer entry beside the owning patches, with lifecycle, disposable-caller/fatal-error constraints, capability and whole-package rollback guidance plus bounded test instructions. Sys/source comments keep local invariants with their owner; individual execution/results remain in G-runtime/design/state. No supported recovery procedure, public format, documentation entry point or older-input/guest boundary was removed. Its process-cleanup guarantee must be fulfilled by G-TEST-OWNERSHIP. It correctly distinguishes compiled regressions from the separate five-example VM acceptance; no additional documentation framework or broad prose expansion is warranted.

Verification and remaining limits:
Owner quick receipts cover exact-source patch application, syntax/format/lint, C syntax-only with the optional macro off/on, stubbed Sys36/Spawn8 specs and normal hooks. I did not repeat them. They do not prove new-Ruby compilation, mkmf link detection/native load, ordinary shared-core runtime behavior, the four owned-process namespace regressions or the unchanged five-example osctl-exportfs/mount VM. None of those candidate checks has run. Actual pthread-create return and which optimized join blocked remain unobserved. Baseline dhh4/ss4x runtime evidence does not transfer to the new producer; PREP is neither launched nor mount identity proof.

Final read-only recheck: branch2026-12-01-vpsadminos-nixpkgs-2611-g-pidns, HEADccb9025c243d113f9a3f9190a9a4252c93d22623, treedef6f6dfbf676aedc90529245e7dc372c869dec3, clean worktree/index. The separate canonicaldf7/Hef876/K9f1 lineages are not combined or accepted by this report. Source remains frozen. Important findings require fixes or an explicit recorded decision under the skill; no build/VM/publication/adoption/integration/readiness or lifecycle approval is implied. Lead retains this report and G owns remediation.

### G narrow-fix acceptance at632f3b29

Lead applied mandatory-change-review steps9–10 to final
632f3b29429540082c593e5191e337f098d8361a/tree39a14641fc240c235c0282bcc6dae1374c288afb.
Actual clean topic, exact reviewed backupccb9025c and checked pre-fold7f798b65e
final-tree equality confirmed. The reviewed-to-final diff is exactly two files,
+18/-3; retained2942 B patch SHA25667fbc28f4d89d03f76d14520226120e03a20e799ddc8992c10e33095fbfd4460 matches.

G-ERRNO is resolved: the Linux namespace-only failed-pid guard exports saved
child.error after the existing retry/error loop; caller snapshots errno before
closing the namespace descriptor. Ordinary fd=-1 and explicit unshare error
paths are unchanged. G-TEST-OWNERSHIP is resolved: the child waits for exact
acknowledgment before yield, and parent sets ready=true before sending it.
Before that point no workload descendants exist; afterward the retained ensure
uses group-wide termination and owned-leader reap, including ack errors/timeouts.
Lead inspected both changed boundaries in context. No new design/public contract
or broader behavior was used to resolve the findings, so no reviewer rerun is due.

Focused exact-source patch application, syntax/RuboCop/structural checks and all
normal hooks pass per the complete G-runtime packet. Owner712f4ab9/v6 folds these
corrections; seven subjects/mapping and unchanged six successor patch IDs/full
messages/authors/author dates retain the completed history review. No migrations,
new update stream or fixup residue. Source/index window is closed; original0e6,
reviewedccb and independent canonical/H/K histories remain preserved.

The operational G-PREP advisory is corrected in ignored source06290b74/b391d2fd,
expression112edc2b: the owning exporter bundlerApp override invokes the original
constructor with unchanged args, identifies native through the actual inner app,
checks selected Ruby and returns that same app. Lead inspected the expression and
actual constructor. Originalb8c remains unchanged/unlaunched. This closes the
preparation defect, not cost assessment or configured mount identity acceptance.

No new-Ruby compilation, actual link/load/capability or namespace regression, VM,
publication/composition/integration or whole-port readiness follows from this
acceptance. The original report remains above; both Important findings are fixed,
not waived. H's independent candidate work retains its own acceptance boundaries.

## Provider services fixture correction — owner packet (2026-12-04)

Ready for retained independent affected-source/history review; no smoke or
publication has run. Provider worktree `vpsadmin`, branch
`2026-12-01-vpsadminos-nixpkgs-2611`, clean head
`250a600aba12777cd2997a7655511df211c6cf8b`, tree
`9d5fcfbda64dc75a9686ae00f17fbc48d097d364`.

Complete selected-base series:

1. `eb1d25a3cdfb6f2a6ddf807c721e5193af566857` — owning Vinyl module,
   existing focused fixtures and HTTP documentation, independently accepted.
2. `250a600aba12777cd2997a7655511df211c6cf8b` — append-only two-file
   integration-fixture correction, +36/-7.

Base remains `991c455b1d515886642e680939fc2a5db8d39e87`; complete diff is seven
paths, +189/-27. Preserve the documented module-only baseline exception.
No superseded updates, repeated pins or transitional compatibility paths;
**NO MIGRATIONS**. eb1 is retained because published CONFIG8760 consumes that
exact provider and has accepted23-consumer/three-system/native evidence.
The append changes only `tests/configs/nixos/vpsadmin-services.nix` and
`tests/suite/services-up.nix`; production module/VCL/docs/locks and CONFIG8760
are unchanged. No downstream repin or rebuild follows this test-only change.
Provider lock SHA256 remains217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858.

The shared test consumer now assigns both package stateDir and varnish to the
existing dynamic service, waits for vinyl-cache.service, checks socket0666 and
parent0755 against the actual service process UID/GID, and prints bounded
status/journal/stat on failure before rethrowing. Positive API, WebUI and
private-file/security readiness checks and timeouts are retained. The corrected
WebUI example label names nginx/HAProxy. This fixes the proven obsolete service
wait and missed directory-policy port; it does not claim that socket ownership
explained every historical CI failure.

Quick checks: Nixfmt, extracted Ruby syntax and diff checks passed; normal commit
hooks passed (Nixfmt, MigrationSpecs, both i18n health, all commit-msg hooks).
Commit session5085 joined0. Its isolated autoDB directory
`/tmp/vpsadmin-test-db-auto-20261204-2736039-o3rvhu` and owning Ruby2736039 are
absent after the hook's native stop/prune. Initial missing-rexml loading was
resolved by reusing the existing declared gem directories, with no install or
hook bypass. Hook logs remain in the existing ignored CI evidence directory.

Public quick evaluation at exact250a passed under retained nixpkgs94c3211b and
OSe9d55bad, matching failed CI context: Vinyl9.0.2, kernel6.12.118,
26.05pre-git. The initial IFDfalse guard stopped only the ordinary null-revision
filtered source copy. A subsequent guard incorrectly checked unused Bash info;
required declared out outputs were valid. Both failures are preserved. Normal
rooted copya7k2736a→xcfikfzk was the sole dry-run/local builder; three empty
newline revision markers were verified. Continuation19050759/session78159 joined0
in26.4s; only named public services-up used offlineIFD/jobs0/no builders or
substitution. No application/system/image/VM realization occurred.

Actual test JSON DRV is
`/nix/store/h6g41d31g8jqrr8v5r7blf683x1a5sdn-os-test-vpsadmin-services-up.json.drv`;
unit DRV is`/nix/store/j285bjmdyn82njs0ka8h9k8ph6yl9vwf-unit-vinyl-cache.service.drv`.
Normal binding/requisites queries and rendered Ruby syntax passed. The unit
uses li3v1gy8 Vinyl9.0.2, DynamicUser/User/Groupvinyl-cache, NoNewPrivileges,
repeated RuntimeDirectory=vinyld and RuntimeDirectory=varnish directives at0755,
and the unchanged UNIX endpoint/mode0666. The read-only helper initially expected
one space-joined directory line; checking both actual directives passed without
source or evaluation changes. Logs/JSON/unit/script are under provider
`.gems/ci-47178450903-attempt1/`, particularly `fixture-250a-*` and
`source-250a-*`. Original attempt1 ZIP/log/artifact evidence remains intact.

Documentation routing: this fixture correction and its CI-context qualification
belong to developers/reviewers in existing design.md:6340 and this execution
record. Existing project HTTP reference and unchanged module comments own the
production port; no extra product documentation or dossier is useful.

After affected independent review, the ordinary single smoke preparation is:

```bash
TEST_RUNNER_REPO_ROOT=/nix/store/y0znvk0740gqda84w698m4xcb3riclwy-source \
  ./test-runner.sh test --jobs 1 --stop-on-failure \
  --state-dir /home/aither/workspace/ai/vpsfree.cz/work/2026-12-01-vpsadminos-nixpkgs-2611/config-ci-services-up-250a \
  services-up
```

Run from the existing provider worktree. The normal supported environment
variable binds the exact clean250a source snapshot, recorded by offline flake
metadata, instead of including ignored evidence files. One services VM/nested
containers needs8192MiB RAM,8192MiB shm and8vCPU; retain runner defaults/reserves
and existing resource admission. Expected minutes to tens of minutes when its
closure is cached; changed fixture image assembly may build. Unexpected cold
kernel/toolchain/source production, unavailable prerequisite or distinct runtime
failure stops and returns direct evidence; no blanket120 suite or timeout
relaxation. Default destructive native cleanup closes owned QEMU/virtiofs and
removes managed disks, retaining logs in the named state directory. The watcher
must account for actual runner/guest termination. No VM has launched. Lead owns
review, smoke admission, publication and acceptance; user owns deployment.

### Independent final fixture review accepted (2026-12-04)

Retained reviewer0, thread01a230e0-d2bb-7ea3-bdc9-e6e718143704, saved
gpt-6.1-sol/xhigh/read_only, completed assignment6d750f07 in native
turn01a23ff2-a86c-71c1-bdc2-6fe55c79bf01. High-risk classification covers service
ownership/security and host contracts. General/history, architecture/repetition,
scope/proportionality and risk/compatibility lanes returned **zero findings**.
Reviewer independently confirmed clean250a/tree9d5fcf and complete991c..250a
history: two commits, seven paths,+189/-27; new delta two files,+36/-7.

The actual Vinyl service retains DynamicUser and hardening while owning both
runtime directories. The existing example checks the socket and parent modes
and actual MainPID identity with bounded retries; 30-second diagnostic execution
preserves the original error. Positive API, WebUI and private-file assertions
remain intact. Fixture/site directory glue is appropriately owned by each
consumer; no generalized harness or extraction is needed.

No obsolete branch history, repeated input streams or transitional compatibility
paths remain. **NO MIGRATIONS.** Retaining eb1 separately preserves the exact
externally consumed CONFIG8760 source; the test-only append is independently
reviewable. The selected991c module-only exception remains bounded and does not
establish general upstream integration readiness. Production docs and their
entry points remain appropriate and unchanged; individual execution evidence
belongs here and in design/state. No documentation placement or preservation
gap was found.

Lead accepts this final source/history review. Native services-up at250a in the
actual94c/Vinyl9.0.2 context remains unrun; socket creation, end-to-end readiness
and teardown require that smoke. The obsolete service wait is demonstrated,
while ownership as the cause of all119 historical failures remains unproved.
CONFIG8760/eb1 verification is unchanged. No publication, integration, deployment
or lifecycle action is implied by this review.

### Focused fixture runtime result (2026-12-04)

Operation44235103-e917-4ac7-a2d9-089c6a9c1efc ran the ordinary single services-up
smoke once at reviewed250a, in actual94c/OSe9d55/Vinyl9.0.2 context. All34 examples
passed, native test-result is expected_success, exit0/592.710s; PTYsession51109
joined. QEMU exited0, native destroy completed and virtiofs logged shutdown.
No interruption or retry was used; post-run HEAD/status remain clean250a.
Native watcher terminated/completed and event8fe2edca delivery was accepted.
Logs are at `/tmp/vpa-250a-svc-4d7c1f2a/os-test-services-up-3cba672b/`, with outer
`/tmp/2026-12-01-vpsadminos-nixpkgs-2611-ci-services-up-250a.{stdout,stderr}`.
Lead accepts this exact runtime scope; owner5 finishes bounded cleanup/evidence
consumption and authorized normal feature publication. Historical119 failures
are not all reclassified, CONFIG8760/eb1 stays unchanged, and no deployment or
general old-channel production support follows from this smoke.

### Fixture smoke and publication complete (2026-12-04)

Accepted review6d750f07 remains zero findings across four lanes/full history,
with NO MIGRATIONS. Sole smoke44235103 ran once at unchanged250a and passed0
in592.710s (PTY51109 joined): all34 examples, native expected_success. Actual
94c/e9 context is NixOS26.05pre-git, kernel6.12.118, Vinyl9.0.2. The new service,
parent/socket ownership and modes passed; API/docs/client examples, WebUI direct
and nginx/HAProxy routes, public assets and private-file protection passed.
This verifies services-up only; it does not relabel all120 historical scripts.

Native cleanup: QEMU3216409 exited0, kill recorded NONE, destroy completed;
virtiofs3216351 logged client disconnect/shutdown. Both PIDs, launcher3150474
and its process group are absent. Managed services-root.img and shared directory
were removed; no launcher3150474-owned native repository-source root/lock remains
in either normal runtime root directory. Logs, the native test lock and stale
virtiofs PID record remain as evidence; no live owned child is identified.
The deliberate preparation GC roots remain retained. No cancellation/retry.

Normal nonforce SSH push to git@github.com:vpsfreecz/vpsadmin.git completed0,
session79451 joined. Fresh post-push proof/session3628 exit0 equals
`250a600aba12777cd2997a7655511df211c6cf8b` on
refs/heads/2026-12-01-vpsadminos-nixpkgs-2611. Local tree remains
9d5fcfbda64dc75a9686ae00f17fbc48d097d364, source/index clean. Fresh master stayed
89d6bd6d95bd5d3e0c5154087af186619512823d; no rebase/default integration occurred.
The selected991c baseline exception and externally consumed eb1/CONFIG8760
boundary remain. No configuration repin, deployment or lifecycle action.

One exact-head post-push CI snapshot found workflow228803702 (CI),
run47295864204/attempt1, queued with no conclusion at capture:
https://github.com/vpsfreecz/vpsadmin/actions/runs/47295864204.
Lead owns subsequent runtime observation; no manual CI start/rerun or new watcher
was launched. Existing ignored evidence directory contains fixture-push.*,
fixture-remote-proof.txt and fixture-ci-snapshot.json. Native logs remain under
/tmp/vpa-250a-svc-4d7c1f2a/os-test-services-up-3cba672b and descriptive outer logs.

## Outgoing-release branch instructions (2026-12-04)

User explicitly requested preserving the original nixpkgs release on a version
branch for later backports. Owner2 committed PORTING.md-only5b9decb3ab1f153419a8e1c36a3e5e9b506127f8,
treeb72b7b14a2ca1a7aef779114e6ccf36497dcb1ce, direct parent published02d.
The guide requires creating/publishing `vpsadminos-<outgoing-release>` before
porting changes, gives26.05→26.11/`vpsadminos-26.05` as the example, and preserves
existing branch history. Main-branch current-stable-only policy remains intact.

Lead applied the writing skill before commit and sampled the whole delta.
Quick wording/order/Markdown/diff checks and normal hooks passed. Retained
reviewer0 (Sol/xhigh/read-only), assignment8d59a82d/turn01a24047-d3e1, completed
low-risk general-lane documentation/full-history review with zero findings.
Existing root PORTING.md is the proper reusable developer procedure; no moved
anchors, duplicated explanation or lost compatibility/recovery guidance.
The seven8cab..02d ancestors are literal unchanged; this independent requested
policy is the sole append. No obsolete history or new repeated update streams;
NO MIGRATIONS. Lead accepts review and authorizes ordinary feature publication.
No runtime code, inputs or CONFIG pins change, and no actual maintenance branch
creation/default integration is claimed. Existing runtime results remain exact02d.

Publication completed: normal canonical fetch35968 recorded staging7d55f313;
nonforce feature push78259 fast-forwarded02d→5b9. Fresh remote proof confirms
exact5b9 on2026-12-01-vpsadminos-nixpkgs-2611-final; localtreeb72b7b14 is clean.
The current upstream was not adopted or merged. One exact-head CI snapshot
returned zero runs. No actual maintenance branch, CONFIG repin or runtime
validation campaign was part of this documentation delivery. Lead accepts the
finished package; session lifecycle remains active.

## Default-branch refresh after user rebase direction (2026-12-04)

Owner5 has completed source rebases, with publication still withheld pending
lead review and coordinated input decisions. This is separate from the exact
prior delivered8760/250a evidence. No previous evaluation/build/smoke result is
relabeled for a new head.

Provider: old selected base991c455b, old head250a600a, fresh master
89d6bd6d95bd5d3e0c5154087af186619512823d (24 incoming commits/174 paths), new head
7e828ea08debf50aee8a7df3c636c80e892bb32c/tree78c4929014796152d59e56e5c5ddcc632c37c1f0.
Feature commits are194e76a26b28faf58aff88a9db7ca06e86e0e953 and
7e828ea08debf50aee8a7df3c636c80e892bb32c. The user superseded the old selected-base
exception. The single conflict in the shared fixture retained incoming API
readiness ordering and the existing Vinyl runtime ownership fix. Both commits'
zero-context patch IDs match their originals. All seven owned final files equal
accepted250a bytes, except the fixture's exact incoming readiness-order addition.
Root input lock and production Vinyl module are unchanged by this conflict.

CONFIG: old basecd4a3325, old head8760a058, fresh master
691320352fe5df2f39433a1ac83fc16958b64cc7, new head
6c656145dd4f50c4fa5a3a5a00808acdbee180ec/treee1d311d232aeca53e5c1841f1d2841ff49941426.
Seven focused commits remain; six range-diff patches are exact, and the OS update
has only its predecessor tuple changed from a136 to incoming7d55. The architect's
explicit disposition keeps os-staging's feature02d75278 tuple and accepts
unrelated staging's incoming7d55f313 tuple. Comparing the complete parsed lock to
old8760 finds ONLY vpsadminosStaging changed; root, follows, other nodes, stableddb,
provider-eb1 and os-staging02d remain. Lock SHA256 is
10974fefc92660ff436910e0fd889372696c779880abaf5746d02ed6bfcb449f.

Dated recovery refs exist before either rebase: provider
backup/2026-12-04-provider-pre-default-refresh-250a and
backup/2026-12-04-config-consumed-provider-eb1; CONFIG
backup/2026-12-04-config-pre-default-refresh-8760. Published original feature refs
remain unchanged. Both sources/indexes are clean. No new or repeated pin stream,
new feature migration or source policy was introduced; **NO MIGRATIONS** in the
owned series. Generated input commit messages and original author dates remain.

Quick source/diff checks passed; CONFIG's normal diff-scoped hooks passed.
Provider Nixfmt/MigrationSpecs/WebUI i18n passed; API i18n stopped before execution
because six declared gems are missing locally. The ordinary ignored API bundle
repair and same normal diff-scoped hook retry have been handed to the sole
monitor, without environment rebuild, tracked dependency changes or hook bypass.
Final hook/cleanup outcome remains pending here.

Relevant later checks depend on the final coordinated input choice. CONFIG's
rebased input change affects the staging role; its builder still selects the
same stableddb/os-staging02d inputs, but CONFIG revision metadata changes output
identity. Provider baseline changes API/Composer dependencies, node source
packaging and readiness order, so old34-example smoke is not current-head proof.
Prepare the existing focused module projection and normal services-up/public
metadata on the final provider, and builder-first public evaluation on the final
coherent CONFIG after any explicitly allocated pin update. Do not start a fleet,
full120 or input-refresh campaign merely because a rebase ran. New OS/provider
heads need separate publication/pin assessment; no silent repin occurred.

Firewall answer was sent before rebases: exact old selected NixOS26.05
02c2b5b4 firewall module declares defaulttrue (strict); exact26.11 ddb declares
loose, and official rl-2611 notes830-831 state this change. Shared mkDefaultstrict
preserves inherited filtering while ordinary hostfalse/loose overrides win
(priority100 over1000; option defaults1500). Both versions' iptables module has a
conditional mkDefaultfalse for kernels without rpfilter, which would conflict at
priority1000 with strict; no actual site failure is established. No policy edit
was made. Existing strict-mode asymmetric-routing limits apply; the factual
change does not prove that every host requires strict policy.

## User-requested OS scope assessment and rebase review (2026-12-04)

Retained reviewer0 completed the advisory scope/rationale assessment against
immutable8cab..5b9. Lead accepts its distinction between image delivery and the
broader host port. Host API/initrd/kernel compatibility, Ruby PID-namespace
fork behavior and the livepatch producer each have concrete existing consumers.
The latter two exceed image generation alone; their exact runtime qualification
remains separate. No payload patch bytes or kernel selectors were changed by
the original port. The JSON runner resource forwarding is an independent bugfix.
The main maintenance costs are the private Ruby patch and exact-target livepatch
expectations. No new Blocking/Important source defect was identified by this
requested assessment, and no removal or new qualification campaign was ordered.

After all OS rebase commits and quick hooks passed, lead assigned final review
1c736575 to the same verified reviewer0 (Sol/xhigh/read-only, roster54). Review
covers immutable staging7d55..b30d87cb and CONFIGmaster69132035..6c656145, all
four applicable lanes as affected by rebase/input composition, complete history,
migration disposition and documentation preservation. The old reports remain
valid only for unchanged reviewed content and their original runtime inputs.
Provider is excluded until its ordinary hooks pass; subsequent watchdog source
work has its own final review. No target execution, publication or integration
is approved by this review assignment.

### Refresh hooks closed; effective graph qualification (2026-12-04)

Provider direct-entry normal diff hooks passed0 under monitor8f2abc26 in68.3s;
command19624 joined. Nixfmt, MigrationSpecs and both i18n hooks passed. Actual
owner PID/PGID380639 is absent, its process group returns ESRCH on signal0, and
no current-UID process holds either exact first output log. The native API
helper spawns MariaDB without a separate process group; its at_exit stop/prune
runs before the successful hook exits. Thus no owned API/DB process remains.
Successful Overcommit hides the child task output, so its exact disposable DB
pathname was not captured; no independent named-directory claim is made.

The first source wrapper lost Python quotes and failed during parsing before
side effects. The corrected wrapper installed/checked the API bundle but its
root bundle-exec hook invocation leaked both RUBYOPT and BUNDLER_SETUP into the
component. The six purported missing gems were versions in the root lock,
whereas the installed API bundle used different versions. Clearing either
startup variable alone still reproduced failure; clearing both and invoking
installed Overcommit directly passed. No further installation or tracked hook
change occurred. Full first logs remain in the agreed /tmp paths, including
the parse failure and distinct nested-Bundler failure. The concise reusable
lesson extends notes/vpsadmin/2026-09-08-overcommit-bundler-child-hook.md.

Final clean heads stay provider7e828ea08/tree78c49290 on89d6bd6d and
CONFIG6c656145/treee1d311d2 on69132035; no push, source/index edit or pin update
followed the rebases. CONFIG normal diff hooks already passed. Recovery refs,
complete two/seven-commit histories, generated messages and NO MIGRATIONS remain
as above. Both source mutation windows are released for lead review/scheduling.

Corrected effective-input boundary: CONFIG's only changed lock node is
vpsadminosStaging7d55, but this is not isolated to direct staging consumers.
vpsadminServices.inputs.vpsadminos follows vpsadminosStaging; vpsadminWebui and
vpsfreeNotificationTemplates in turn follow vpsadminServices. Keeping provider
source eb1 therefore does NOT preserve its complete effective graph. Review
and later checks must cover those indirect consumers as well as direct staging
consumers. Builder's os-staging02d pin is separate, and configuration revision
provenance also changes outputs. Old8760's23 evaluations/three builds/native
checks remain historical; the rebased provider has no transferred34-example
smoke claim. Prepare bounded public metadata/affected-consumer checks only after
the final coherent OS/provider pin decision, with builder first; keep normal
provider services-up and focused module checks scoped to actual changed inputs.
No automatic rebased-head repin, new campaign or full-suite claim follows.

## Watchdog dispatch diagnostics: final source review accepted

Retained reviewer0, saved Sol/xhigh/read-only identity, independently reviewed
all four lanes at immutable34bb16e85e9b20c6498ae53945b204e1596fa4a3,
tree1436a96ee2babcc14f51a8dff2447a75e7efbe69, direct parentb30d.
Findings: zero Blocking, Important or Advisory for the three-file diagnostics
deliverable. Important REBASE-K-COMPAT-1 remains separately outstanding.

The review confirms preserved dispatch actions/assertions and120s deadline,
existing90s recorder, host-side failure dump, original-error preservation and
ordered cleanup stopping at its first error. Driver.stop refusal cannot proceed
to container cleanup. The README is the proper owning developer reference; no
recovery constraint or entry point was lost. The independent append introduces
no repeated input/generated stream or obsolete history: NO MIGRATIONS.

Lead accepts the review and keeps runtime unproved. Owner6 prepares the existing
nine-example stable2GiB/2vCPU run's current graph/cost against the corrected frozen
OS source with owners2/architect. No VM, broad suite, publication, deployment or
new-head CI success follows from this source review.

## Provider rebase: final source review accepted

Retained reviewer0 completed all four affected lanes and whole-history review
at immutable89d6bd6d95bd5d3e0c5154087af186619512823d..
7e828ea08debf50aee8a7df3c636c80e892bb32c, tree78c4929014796152d59e56e5c5ddcc632c37c1f0.
Zero Blocking, Important or Advisory findings. Both feature patch IDs, messages,
authors and dates match the originals; only inherited API wait ordering differs
in the shared fixture. The review confirms independent readiness/Vinyl ownership
composition, preserved security assertions and no lost source entries. Existing
product documentation remains the proper unchanged home. No obsolete history
or repeated pin/generated stream was introduced: NO MIGRATIONS.

Lead accepts the review and the closed normal-hook/cleanup receipt. Old250a's
34-example smoke does not qualify incoming dependencies/source packaging at7e.
CONFIG still consumes oldeb1; its staging follows affect services/webui/template
consumers independently. Owner5 is assigned only guarded publication of reviewed
provider7e and CONFIG6c feature refs, using exact old remote leases and fresh
default checks. No new-head runtime pass, automatic repin, default integration
or deployment follows. OS REBASE-K-COMPAT-1 remains separately outstanding.

### Reviewed rebase publication complete (2026-12-04)

Lead accepted provider affected review41dfdffd (zero findings) and CONFIG6c
review (no source findings), then authorized exact feature publication. Fresh
canonical SSH fetch/remote checks matched the named old heads and defaults.
Provider7e828ea08/tree78c49290 and CONFIG6c656145/treee1d311d2 were published only
to refs/heads/2026-12-01-vpsadminos-nixpkgs-2611, each with explicit
--force-with-lease=<feature>:<exact old SHA> and reviewed SHA:feature destination.
Pushes26827/98879 exited0; fresh equality reads55809/9128 exited0. Local source
and index stayed clean; default heads89d6bd6d and69132035 stayed unchanged.
Dated old250a/eb1/8760 refs remain. No repin, new source edit, integration,
deployment or lifecycle action occurred. Prior runtime evidence retains its
original source/input context.

One bounded post-push branch snapshot per repository found no CONFIG workflow
runs. Provider exact7e attempt1 records were: CI47316146091/workflow228803702
completed failure; API Specs47316146077/workflow234996228 queued; WebUI
PHPUnit47316146027/workflow283542743, libnodectld47316146103/workflow247475646,
Client47316146061/workflow273881010 and i18n47316146286/workflow307073542 active;
API Migration47316146191/workflow303487942 and RuboCop47316146276/workflow229534945
completed successfully. These are capture-time states, not later conclusions.
Lead owns observation/diagnosis; no manual dispatch/rerun/new watcher was started.

Only superseded active provider run47295864204 (old250a) met cancellation rules.
Fresh exact-run and feature-ref API reads confirmed canonical repository, same
feature branch and different SHA before the cancellation POST. Request exited0,
command46430 joined. Actual remote termination remains with existing observer
cf39abe6; no terminal/quiescence claim is inferred from cancellation acceptance.
No current-head, other-branch or completed run was canceled.

Publication logs/equality/snapshots and cancellation proof use the existing
/tmp/2026-12-01-vpsadminos-nixpkgs-2611-{provider,config}-rebase-* prefixes. All
owner5 commands are joined. The refresh/publication package is delivered;
concrete new CI failures require their own bounded diagnosis allocation.

### Exact rebased-provider CI selection diagnosis (2026-12-04)

Old run47295864204/attempt1 is now CANCELLED per lead's sole observercf39abe6
terminal receipt; no follow-up poll was performed. Publication is accepted.

Current run47316146091/attempt1/workflow228803702 at exact provider7e828ea08
failed hosted-runner job144983597418, step4 “Validate inventory and select
cumulative changes”, with selector exit2. Its preserved selection.json says
mode=error because these paths have no explicit qualification rule:

- tests/oauth-client-log-protection/module.nix
- tests/oauth-client-log-protection/module_test.py
- tests/oauth-client-log-protection/varnish.vtc

A compatible baseline was found: master89d6bd6d, run47162634658/attempt1,
policy_version2/digestd829b36bbe54b2478632db748f1451ca95582afc14b7641f6972e5e5dcace182.
This is not a missing-bootstrap failure. Existing known paths already select
24 cases (4 backend,19 mock,1 wire); integration and final qualification jobs
were skipped before native execution. No product/runtime or VM failure is
established by this attempt.

Full owning-job log and artifact15830497766 remain in provider's ignored
.gems/ci-47316146091-attempt1. ZIP SHA256a064057a91ded0ede4fc7f861282b976b21eddeac93e2592665aed2a8de841ee
matches the API digest. The first log request refused terminal escapes before
writing content; the corrected --allow-escape-sequences read retained the full
108845-byte log. All reads/downloads joined; no rerun, dispatch, watcher, source
edit or eval/build/VM operation occurred.

Smallest next step is a narrow owning classification/check-wiring brief.
The selector currently permits only selector/inventory/workflow/mock-component
local checks. These standalone26.11 module/Python/VTC fixtures are not imported
by services-up; mapping them there, skipping them or marking them retired would
not establish their actual coverage. Architect0 received the exact interface
and evidence for a sufficient source-owner brief if allocated. Preserve all
existing rule unions and qualified baseline semantics. No broad suite/bootstrap
or root-input refresh is justified by this diagnosis; runtime cost of any new
focused check awaits the chosen package context. Source and CONFIG pins remain
unchanged, and previous exact runtime qualifications retain their original scope.

## K v7 compatibility selection: final affected review accepted

Reviewer0 completed all four affected lanes and whole-history assessment at
7d55f313..1de2db478b85e6e2e043ebc3f50c0eb759f91e6b,
tree34c52fe029811dcb98767e5b905ff3bd5625a2c9. Zero findings;
REBASE-K-COMPAT-1 is resolved at the source/selection boundary. Historical
compatibility.nix and the complete strict normalizer remain byte-identical.
The selector matches target/digest/module; selected bad manifests still fail.
Existing static declarations retain behavior; callable declarations resolve
once at the owning boundary without entering producer/manifest dependencies.
The six-line documentation paragraph preserves historical identities and
recovery restrictions. No extra product document is needed.

K advances to v7/cbd60e84; host/guest remain literal, six successor patches and
messages including watchdog remain exact, and all nine authors/dates survive.
Backup34bb is retained; no obsolete fixup or repeated input/generated stream,
NO MIGRATIONS. Lead accepts this review and keeps actual consumer evaluation
separate. One normal offline/no-build .113 projection8d868873 failed1 in6.2s;
owner2 established an ignored metadata-helper parsing error on context-bearing
manager JSON. The original failure is retained. Corrected projectiona750621a
passed0 in2.6s; session52039 joined, and owner2 consumed the complete output.
The exact current .113 consumer exposes five GNU16.2.0 batches at
configured-6-12-113-70ed6a3d5674, canonical-only manager variants and matching
schema2 monitor modules with no legacy accepted variants/boots. Original
manager/monitor text and dependency contexts are independently retained in
K-evidence. This closes the dependent source/evaluation correction. Expected
function/import counts remain evaluated expectations, not emitted inspection;
no store availability, output realization, build/load or runtime qualification
is established.

### Provider CI-check package parked by user priority (2026-12-04)

Lead relayed the user's priority change: NixOS26.11 container support first;
hold the broad vpsAdminOS port. Owner5 parks this provider CI-check package
before its unlaunched normal commit/hooks operation. The ten owned staged paths
remain at patch SHA256d6dc7212064b07c81e5c8af9e4e8be3549c5aa085a3e1adef8aa2315549a5766
on published provider7e828ea08. Index/source ownership stays with owner5; no
commit, push, fixture realization, CI operation or further check is authorized
now. Existing CONFIG6c pins and production/default refs remain unchanged.

Preserve the staged test-only input lock, check recipe, selector/workflow/tests,
lead-written documentation, commit message and launcher481d1e18, and all prior
failure/success evidence. Accepted metadata/lint6b48 retains exact check
b303hx63→am16anqg, named direct GC root and finite three-local/two-substitution
plan; it is not fixture execution evidence. Owner5 releases execution capacity
while retaining this source package for later resumption. Architect9027553e owns
the container-only path assessment; owner5 can answer its actual dependency
questions from held source/evidence without re-evaluation or repinning.


### Provider CI-check resumed: nginx composition correction (10 December)

Package B resumes the parked third logical owner on exact provider `7e828ea0`.
The original staged patch `d6dc7212…` is preserved in ignored evidence. The first
named check `b303hx63…` passed all twelve generated module cases, then failed
native nginx syntax: `worker_processes` appeared twice in the actual generated
configuration, before fixture isolation. NixOS 26.11/ddb emits the structured
option; the vpsAdmin module also appended the raw directive. Its official
26.11 release note explicitly describes this collision. Exact 26.05/94c lacks
that option, so deleting the old append everywhere would change its behavior.

The architect and lead accepted one product-module correction within this same
owner: inspect the declared option interface under the unchanged frontend/WebUI
condition, use `workerProcesses = lib.mkDefault "auto"` when present, and retain
the sole raw append otherwise. The existing named check now also reads the
actual production-input nginx configuration and asserts the legacy/default/override
cases. It preserves unrelated appended configuration and all original privacy,
TLS, wire-value and cache assertions. `nginx.py` and the VTC remain unchanged.
The owning module is included in the existing local-check selection rule.

Fast checks pass: the actual 94c and ddb renders each contain one `auto` directive;
an explicit ddb override contains one `2` and preserves unrelated append text.
The ddb runtime-config diff removes only the duplicated directive and trailing
blank line. Actual nginx syntax passes using the unchanged fixture's isolation
statements and its short socket-path convention, without launching a listener.
A diagnostic long-path syntax refusal is retained separately. Local setup
refusals before syntax did not execute the fixture. Selector 50/661,
qualification 33/195, inventory, Nix/Python syntax, Nixfmt and diff checks pass.

Current staged owner: thirteen paths, patch SHA256
`d94daefcde8b84669553016a26771a49e165484e32f60c237827b18cd3118085`.
The production lock nodes and root edges are unchanged; the dedicated ddb test
input remains separate. Current public check is `fvr3nn7p…` → `4jrjphla…`;
its direct derivation GC root is
`/nix/var/nix/gcroots/per-user/aither/vpsfree-cz-2026-12-10-provider-http-check-drv`.
The fresh finite plan contains three fixture derivations and one 96.7 KiB /
524 KiB unpacked Vinyl development-output substitution, with no kernel,
application, service or VM work. The exact launcher SHA256 is
`2a12cdb035861b7ceba70de633f6f3dd6945fff40ea50dc393350dcde6566303`.
Lead owns the single corrected fixture attempt; no owner-side launch occurred.
Commit, affected review and rebase remain pending that result. No publication or
CONFIG input update has occurred.

Evidence is in the provider's ignored
`.gems/ci-47316146091-attempt1/http-check-workers-20261210/`.
First fixture stdout/stderr remain at the original `/tmp/…-fixture-20261210.*`
paths, SHA256 `aa41872f…` / `70eaddcf…`; its kept build is
`/nix/var/nix/builds/nix-3331788-1536137666/build`.
That attempt never launched nginx, the fixture thread ended, and recorded owner
PIDs 3323702/3331788 are absent. Retain the failed build for the current correction
until successful replacement evidence settles it; do not treat it as a pass.


### Package B: committed provider CI-check affected-review packet (10 December)

**Review-ready on the old base; rebase, publication and CI are held.** Sole
provider owner5 completed the previously parked package as the third logical
owner. Lead owns review invocation. Plan/state/design are in this initiative;
the sufficient brief is at the top of `design.md`, Package B, including its
nginx worker-process amendment. Worktree is
`worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadmin`.

- Complete range: `89d6bd6d95bd5d3e0c5154087af186619512823d` to
  `d80eed66319b5dd5a92de6d4bdd5497f66cab679`.
- Affected new-owner range: `7e828ea08debf50aee8a7df3c636c80e892bb32c` to
  `d80eed66319b5dd5a92de6d4bdd5497f66cab679`.
- Final tree: `d7c4b1c3ece542aca98785f37e2c0c01e6b4f708`.
  Source/index clean; new owner +226/-16 over thirteen paths. Its complete patch
  SHA256 is `d06a7f827e200cf8acf717a73d292b781671e2da307790fb96870231a6a283ca`.
- Remote feature remains the previously fetched exact `7e828ea0`; no new network
  observation or publication occurred. The later replay target remains fetched
  master `433654d5a0bebb0a34fad695307415a54c19828d`. No second fetch, backup ref,
  rebase, CONFIG pin, CI or deployment action was performed.

Complete logical history, in order:

1. `194e76a26b28faf58aff88a9db7ca06e86e0e953` — use Vinyl Cache for the
   existing public vpsadmin.varnish interface, preserving VCL/privacy behavior.
2. `7e828ea08debf50aee8a7df3c636c80e892bb32c` — port existing services-up
   fixture runtime-directory ownership and service assertions.
3. `d80eed66319b5dd5a92de6d4bdd5497f66cab679` — honestly qualify the existing
   module/native HTTP/cache fixtures, including the actual nginx composition
   defect exposed by their first execution.

The first two commits, their messages and source are unchanged. The full range
has seventeen paths, +409/-37. There are no fixup/diagnostic commits or repeated
input streams. The dedicated test input is added once with its owning check;
production inputs are unchanged. The third owner bundles the minimal worker
correction and regression because execution of this check exposed a real invalid
render; this is the architect/lead's explicit ownership disposition. It does not
introduce a general compatibility layer. **NO MIGRATIONS**: no database/schema,
persistent format, stateVersion, runtime-state conversion or deployment step
changes. Cache state remains disposable. Existing externally consumed eb1/CONFIG6c
and historical 250a/8760 refs and receipts remain retained and unmodified.

The thirteen new-owner paths are `.github/workflows/ci.yml`,
`docs/http-log-protection.md`, `flake.lock`, `flake.nix`,
`nixos/modules/vpsadmin/nixos.nix`, `tests/README.md`,
`tests/ci-qualification-test.rb`, `tests/ci-selection-test.rb`,
`tests/ci-selection.yml`, `tests/oauth-client-log-protection/check.nix`,
`tests/oauth-client-log-protection/module.nix`,
`tests/oauth-client-log-protection/module_test.py` and `tools/select_ci_tests.rb`.
The full range additionally contains `nixos/modules/vpsadmin/varnish.nix`,
`tests/configs/nixos/vpsadmin-services.nix`,
`tests/oauth-client-log-protection/varnish.vtc` and `tests/suite/services-up.nix`.

Acceptance and contracts: unknown paths still fail; policy epoch2, the existing
24-ID native union, deferred cases and independent component workflows remain.
The finite local obligation executes the real module, nginx and Vinyl contracts;
no fake services-up attribution, skipped fixture, full bootstrap or broad input
refresh is added. Every prior lock node and root input edge is byte-exact. The
only addition is nixpkgsModuleChecks at ddb397fda8b255035d717e1d2b9170f57a8edfc7,
NAR sha256-G8xrdE/SekvMGFcFUBT6yRhWtfuewfq9tCb70HiSy3k=. Production stays
OSe9d55/26.05-94c; the current native check uses the separate ddb context.
The product checks the declared worker option under the unchanged enable
condition: mkDefault auto where supported, sole legacy append otherwise.
Explicit two-worker overrides and unrelated appendConfig are retained.

Verification receipts (no unchanged campaign repeated):

- Selector: 50 tests /661 assertions; qualification: 33/195; inventory PASS.
  Changed Nix parse/Nixfmt, Python/Ruby syntax and complete-range diff check PASS.
  Exact workflow YAML/actionlint evidence from the original unchanged workflow
  remains retained. The final change after the green fixture is only the lead's
  prose correction and two Ruby indentation fixes; the focused HashAlignment,
  Ruby syntax and cached diff checks pass.
- First named check failed before nginx startup: twelve generator cases passed,
  actual generated config had duplicate worker_processes. Logs and original JSON
  remain retained. It is not a pass and no fixture assertion was removed.
- Corrected named check PASS0: public drv
  `/nix/store/fvr3nn7p1amlyrky95wxwd38s9r18951-oauth-client-log-protection.drv`,
  output `/nix/store/4jrjphlad67ngwp89d1xr74sxqzs1imy-oauth-client-log-protection`.
  Thirteen module cases, exact-one legacy/default/explicit override directives,
  all 24 native HTTP assertions, redirect/auth/header/wire preservation, absence
  of synthetic secrets/query leakage, error/maintenance responses and Vinyl
  metrics hit/miss/TTL/OAuth assertions passed. Actual nginx syntax and clean
  shutdown passed. Native nginx.py and VTC were unchanged.
- Corrected fixture stdout 3835B SHA256
  d90004ef633639c048fa2fbdf9d2f2b96bb84ebd9c0ddec25222878ecac7b302;
  stderr 8620B SHA256
  5a9dbba4eaaaf3a8277968a9385a9837856bd2e0d2403026655c822435e04663.
  `/tmp/2026-12-01-vpsadminos-nixpkgs-2611-provider-http-check-fixture-20261210-2.*`.
- First normal commit failed solely on two Layout/HashAlignment lines. Nixfmt,
  migration specs and both i18n hooks passed; no commit occurred. Corrected
  normal commit PASS0 with Nixfmt, MigrationSpecs, WebUII18n, RuboCop and APII18n
  all passing. Commit-msg hooks passed with advisory 72-column warnings; all
  message lines meet the repository's 80-column limit. No hook bypass or install.
  Final stdout 2285B SHA256
  35042262771e3bf587debb5b5f362f2ad850cfe24b94e290fbdc50139475b606;
  stderr 908B SHA256
  8fd8b13ea612da75e259e98a7e677bde252f2095d99b4a5f807eec02a52abfeb,
  at `/tmp/2026-12-01-vpsadminos-nixpkgs-2611-provider-http-check-commit-20261210-2.*`.

Cleanup and retention: nginx_exit0, upstream_thread_alive=false, Vinyl WAIT4
status0, recorded fixture owner3494229 absent. Both hook process groups3546778
and3579227 have zero members; no owned autoDB state directories remain. Only the
known hook temporary files/directories were removed after those checks. All
command/cell/message handles are joined; no owned command remains. The passing
output is registered/rooted at the provider evidence directory's `check-output`;
its direct drv root is the 10 December provider-http-check root above. Retain
these for affected review and later replay comparison. First failed build
`/nix/var/nix/builds/nix-3331788-1536137666/build` and its generated JSON remain
for this review; release them once that diagnosis/review no longer needs them.
No store path is deleted directly.

Documentation fidelity/routing: module compatibility and override behavior →
maintainer reference, owning module comment and focused assertions; frontend
behavior and native-check entry point → existing docs/http-log-protection.md,
linked by docs/README.md; test invocation, local obligation and assertion-layer
limits → existing tests/README.md. Lead's required prose pass makes the named
check authoritative and correctly limits production-input coverage to the legacy
render. Dedicated ddb supplies native execution; installed PHP and application
login remain excluded. Failure/execution/history/retention receipts → this packet
and state, not product guides. No new dossier or operational deployment claim.

Risk is high because this is a shared service-module and security-fixture/CI
boundary. Request retained reviewer0's general, architecture/repetition,
scope/proportionality and risk/compatibility lanes, including whole-history,
input separation, enable-condition/override semantics, unknown-path behavior,
documentation fidelity and test honesty. Roster57 confirms reviewer0 Sol/xhigh,
read_only; lead owns its actual assignment and acceptance. Earlier reviews do
not cover this third owner. No native service-VM/full-suite/current-master pass
is claimed; old CONFIG23/3/native and provider250a34-example receipts remain
scoped to their actual heads. Rebase is held until accepted affected review.


### Package B: final rebased three-owner review packet (10 December)

**Frozen for mandatory independent whole-series review; not published or merge
ready.** Owner5 completed replay and assigned bounded verification after lead
accepted the old-base d80 affected review with zero findings. Lead owns the new
final review. Rebase/push/CI/CONFIG remain held at this checkpoint.

Repository: vpsadmin; registered delivery worktree
`worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadmin`, canonical SSH origin
`git@github.com:vpsfreecz/vpsadmin.git`.
Final base `433654d5a0bebb0a34fad695307415a54c19828d`,
head `0dbe0202b75c081e04838289126d53926d52c1d6`,
tree `ca957049026dc574f471ab824347a37ba69e2ba4`; source/index clean.
Complete final range has three commits, seventeen paths, +409/-37.
Normal capture-comparison completed for this exact base/head. No second fetch.
Fresh pre-replay SSH guard69734 joined0 proved default4336 and remote feature7e.
This is the guard's observation, not a later remote-status claim. Backup
`backup/2026-12-10-provider-before-default-refresh-d80eed66` retains exact d80.
Older eb1/250a/8760 and their consumed/backup refs remain unchanged.

| Logical owner | Reviewed original | Final |
| --- | --- | --- |
| Vinyl Cache product/module port | 194e76a26b28faf58aff88a9db7ca06e86e0e953 | 4e96409da87714b90701cbf9b04eacdad0bf710a |
| Existing services fixture port | 7e828ea08debf50aee8a7df3c636c80e892bb32c | 5cc7a7b37cfce7f6986a8fb611f45bb169b31449 |
| Honest HTTP/cache CI check and worker-interface correction | d80eed66319b5dd5a92de6d4bdd5497f66cab679 | 0dbe0202b75c081e04838289126d53926d52c1d6 |

Messages, author identities and author timestamps are exact for all three owners;
committer timestamps changed through ordinary rebase. Stable patch IDs for the
first two owners remain `fbff4c438473ca28e2c1aa207956b9669c1823a0` and
`8619a67ba1ca307d17e5c1e5098874e2d74cdbb1`. Owner3 patch ID changes from
`7a98e1566ad1a08b9ebc493777f8c97be636f4f5` to
`adaa22540f3809ea8252370657394d05806b58ac`; range-diff shows only incoming
nixpkgsUnstable lastModified context. No implementation delta was introduced.

The sole actual conflict was the expected flake.lock insertion. Nix's normal
named-input update used the exact incoming lock as its reference, retaining all
incoming nodes/edges and adding the reviewed test node/root edge once. No manual
lock JSON edit or whole-side resolution was used. All old incoming production
roles remain: OS d1ef52fbace36e9f31b418ed0767f57fed6a5c95, host 26.05
nixpkgs3c1b4aef12b6d7161428c0a4caf721a9ebc69277, unstablec5553051 and dedicated
container-stabledd3cfcaf. The test-only ddb397f/NARG8xrdE input stays independent;
root nixpkgs still follows vpsadminos/nixpkgs. No final host-port or CONFIG role
adoption is implied.

The other three known overlap files auto-merged additively. Independent
`git merge-file` reconstruction from the real incoming/old-base/reviewed blobs
matches README, ci-selection-test.rb and ci-selection.yml byte-for-byte, keeping
incoming generated-PHP selection and scheduling documentation plus all reviewed
HTTP-check behavior. Every other reviewed feature blob is exact. A separate
synthetic index constructed incoming master plus those independently reconstructed
files, the exact structural lock union, and reviewed nonoverlap blobs; its tree
is exactly ca957049. Thus unrelated incoming WebUI/gem/runner behavior and all
nonoverlap bytes are preserved. Evidence is in ignored provider
`.gems/provider-rebase-20261210/`: guards.json, owner-map.json, range-diff.txt,
synthetic-tree.txt, incoming/reference/conflict lock captures and additive blobs.

Full changed paths: .github/workflows/ci.yml, docs/http-log-protection.md,
flake.lock, flake.nix, nixos/modules/vpsadmin/nixos.nix,
nixos/modules/vpsadmin/varnish.nix, tests/README.md,
tests/ci-qualification-test.rb, tests/ci-selection-test.rb,
tests/ci-selection.yml, tests/configs/nixos/vpsadmin-services.nix,
tests/oauth-client-log-protection/check.nix,
tests/oauth-client-log-protection/module.nix,
tests/oauth-client-log-protection/module_test.py,
tests/oauth-client-log-protection/varnish.vtc, tests/suite/services-up.nix and
tools/select_ci_tests.rb. The third owner remains thirteen paths +226/-16.
No fixup/diagnostic residue or repeated pin stream remains. Test-only ddb is
added once with its owning check. **NO MIGRATIONS**: no schema, persisted format,
stateVersion or data conversion; cache state remains disposable. The earlier
packet records the justified same-owner worker fix and external consumer refs.

Current-base verification:

- Inline batch41514: selector52 tests/678 assertions, qualification33/195,
  inventory, all seven changed Nix parse/Nixfmt checks, Python syntax and complete
  range diff check PASS. The extra selector cases are incoming generated-PHP
  coverage. Policy2, strict unknown paths and existing native/deferred union stay.
- Lead's single hooks/projection/dry-plan fallback session87983 PASS0/116.29s,
  joined. Normal Overcommit --diff4336 passed MigrationSpecs, Nixfmt, WebUII18n,
  RuboCop and APII18n. The direct entry clears both Bundler autoload controls;
  no hook bypass or installation. Public named-check projection ran once,
  offline/no lock write/update/IFDfalse/jobs0; actual drv retained immediately.
- Exact current check:
  `/nix/store/8arafqfnkgyzzy8fsz326ijbf6f7s01d-oauth-client-log-protection.drv`
  → `/nix/store/6zdhfkp96mmvgfx60kf8fx78i0js3g5y-oauth-client-log-protection`;
  test revision ddb397fda8b255035d717e1d2b9170f57a8edfc7. Recipe comparison proves
  same reviewed builder, arguments, native tools and command, except the generated
  module JSON reference for the expected incoming production3c legacy context.
  Saved plan has only two fixture derivations and the same96.7KiB/524KiB Vinyl-dev
  substitution; no kernel/compiler/application/service/VM production.
- One exact-rooted-DRV realization by lead fallback cellg15:288 PASS0/6.56s,
  joined, with no second evaluation or cost query. Thirteen generated module
  cases passed, including one automatic directive in actual legacy/default
  contexts, explicit2 override and unrelated append preservation. All24 native
  HTTP checks passed: TLS redirects, auth rejection, ACME, callback/header/wire
  preservation, maintenance/errors and private PHP-path behavior. Synthetic
  secrets and query values are absent from logs. Vinyl hit/miss/TTL and uncached
  OAuth wire-value assertions pass. Native nginx.py/VTC remain unchanged.
- Current fixture stdout3901B SHA256
  2ae6d5b900c35e8bb2b7cfeea3f870a7b438f12b96dbc4d0b2f018189f1330a1;
  stderr8244B SHA256
  7dd997c9a18110b1f4107e06f7e75826e3a6c225ca814f797c05b51dc14fa25e,
  at `/tmp/2026-12-01-vpsadminos-nixpkgs-2611-provider-rebase-fixture-20261210.*`.
  Hook/projection outer logs use `provider-rebase-hooks-plan-20261210.*`:
  stdout987B dbda16f8de7e527b1675f5eead59caa5b5124625d71fb359152f8b42f12fc77f;
  stderr642B 0bffe52795e4581a32d4af91cc89ecf74eebc08f8325ad45d943dc938313a35e.

Cleanup is terminal: nginx_exit0, upstream_thread_alive=false, Vinyl WAIT4
status0. Current fixture owner3852297 is absent and its group has0members;
hook group3812918 likewise has0members, no autoDB state remains, and only its
known finished temporary file/directory was removed. Passing output is registered
at `.gems/provider-rebase-20261210/check-output`; direct drv root is
`/nix/var/nix/gcroots/per-user/aither/vpsfree-cz-2026-12-10-provider-rebase-check-drv`.
Retain current/old check outputs and original failed JSON for final review and
later evidence comparison; reassess old helper retention after review/adoption.
No store data or peer resource was removed. No owned command/cell/session remains.
Unregistered native operations b7c…/c8d… launched nothing per lead; the visible
fallbacks are the sole actual hook/projection and current fixture invocations.

Documentation and limits: every nonoverlap reviewed doc blob is exact; README
is the independently proved additive merge. The main-agent prose pass makes the
named check authoritative, states the bounded production legacy render, and
keeps native execution in dedicated ddb. Product compatibility belongs in the
module comment/assertions; check/how-to/qualification guidance remains in the
existing README and linked HTTP page; execution/history belongs in this packet
and state. No new dossier or deployment guidance was invented. No installed
PHP/application login, services VM/full suite, default integration or current-head
GitHub status is claimed. Historical CONFIG876023/3/native and provider250a34
examples remain at their original sources; new current-base named-check success
is distinct evidence, not a transfer of those results.

Request all four mandatory lanes from retained reviewer0: general,
architecture/repetition, scope/proportionality and risk/compatibility, including
the complete three-owner history, additive reconciliation, exact input separation,
worker option/override/enable semantics, strict selector obligations, test honesty
and documentation/migration conclusions. Risk high because this is shared service
configuration and a security/CI boundary. Earlier d80 affected review is accepted
but does not replace this final whole-series review. Lead owns invocation and
acceptance. Owner5 has capacity and retains source ownership; no publication,
CI, CONFIG or further source/check action is authorized by this receipt.


### Package B refreshed onto e2f04039: final pre-review packet, 11 December

Owner5 replayed the same three logical owners onto current master without changing
any incoming API, WebUI, inventory, discovery, storage or browser source. Exact
base is e2f040390e5b8052ed2519f24ac1b1614e0cd0ac; candidate head is
1e79bb1d205e6e45f52ae1bc0275ecac40bc1bf8, tree
2457a0884fc57c1fbdb00c3a856fcbf4b9c1040b, source/index clean. The accepted brief
was design.md SHA2565607a1237e2e6fd6b74de19d56f0eb3588c8b77e14821c2668140e0a5b823743.
Publication is held. All required pre-review gates are now complete; the real
listing terminal receipt follows below. Owner5 has not invoked review.

Complete old→new owner map, preserving every message, author and author date:

1. 4e96409da87714b90701cbf9b04eacdad0bf710a →
   598e9189f6486e6a9aae7c6deee41f4c00348cd7, Vinyl Cache port, five paths.
2. 5cc7a7b37cfce7f6986a8fb611f45bb169b31449 →
   2b924c94fae224a6779bc97da6dfe782f5ff223a, services fixture, two paths.
3. 0dbe0202b75c081e04838289126d53926d52c1d6 →
   1e79bb1d205e6e45f52ae1bc0275ecac40bc1bf8, honest HTTP/cache CI check and
   worker-option correction, thirteen paths.

There are exactly three commits and seventeen feature paths (+409/-37), computed
from the complete e2..1e range. Owners1/2 retain stable patch IDs fbff4c43 and
8619a67b. Owner3 changes adaa2254→ecd35872 only through expected selector hunk
context. Incoming five commits and forty paths are preserved as the base, and
all nonoverlap incoming blobs remain exact. The only overlap files are
`tests/ci-selection-test.rb` and `tests/ci-selection.yml`: the complete incoming
snapshot test method is inserted alongside all reviewed HTTP test methods, while
the policy is an independently reproduced three-way union. The reviewed literal
backend4/mock19/wire1 assertion remains unchanged. Snapshot physical coverage is
not a new core inventory member; it is retained through its own and transitive
remote-common mappings. No count edit or coverage drop was made.

An independent synthetic index starts at incoming e2, installs reviewed feature
blobs/modes and the two independently reconstructed unions, and produces exactly
tree2457a088. Owner3 nonoverlap blobs, including complete flake.lock, are byte-exact
reviewed0dbe. The lock is also proved equal to incoming production graph plus the
single independent ddb test node/edge; no other role is refreshed. Old and new
bases have unchanged lock bytes. Evidence is in ignored provider
`.gems/provider-refresh-20261211/`: owner-map.json, range-diff.txt, name-status.txt,
synthetic-tree.txt and saved incoming/old-base/reviewed/conflict blobs.
There is no obsolete, fixup or repeated input-update owner. **NO MIGRATIONS** in
incoming or feature ranges: no schema/migration path, persistent format,
stateVersion or data conversion is introduced. Incoming snapshot-removal API is
base behavior, not a feature migration or contract change.

Source-based API/KB assessment: relative e2..1e, all API declarations, actions,
parameters, locales, WebUI/member-facing code and translations are byte-identical
to the new base. Package B adds no API contract or visible WebUI delta, so client
export/regeneration and KB contracts/captures stop without a new branch or pin.
This preserves incoming work and does not certify unrelated global client/KB
freshness. Existing HTTP/cache maintainer and test docs retain their reviewed
content and correct scope; no new prose/document owner was added.

Normal hook admission and replay: the first attempt was refused before mutation
because Overcommit had no local configuration signature. Original refusal is
retained. A single authorized direct `overcommit --sign` in the retained root
environment passed, configuration digest214c71471284359ecd494310c9c2277feb21ea63749f18bb2c7babb3a9d53dd1
unchanged. Both Bundler autoload controls/stale selectors were cleared. The same
guarded replay then ran ordinary `overcommit --diff HEAD^` after each owner;
all three checks passed with no bypass, setup/install or hook-source edit.
Every owned autoDB state list is empty; known replay groups806628/864269 have
zero members. Their temporary directories are retained under the explicit
no-cleanup boundary. Fresh SSH guards matched mastere2/feature7e; backup
backup/2026-12-11-provider-before-master-refresh-0dbe0202 preserves exact0dbe.
No extra backup or fetch was made. Capture-comparison refused twice due a shared
session writer; lead explicitly accepts the exact independent synthetic-tree
proof in place of further duplicate capture attempts at this checkpoint.

Quick gates on final clean1e:

- Selector53 tests/698 assertions; qualification33/195; inventory PASS once.
- Seven changed Nix parse/Nixfmt checks, three Ruby syntax checks, Python syntax
  and complete-range diff check PASS.
- Nine snapshot source/helper/private-WebUI projections are exact incoming
  selector results on current inventory; fifteen HTTP fixture/module projections
  are exact reviewed-selector results on that inventory. Mixed selection is the
  exact134-ID union, full selection is exact146 IDs, local-check and deferred-ID
  sets close exactly, policy remains2, and unknown paths are refused.
- One local projection observer stopped before assertions due an incorrect
  relative import; its logs remain. Correcting only the ignored import completed
  the unrun stages; no passing selector/qualification/inventory suite was repeated.
  A separate overstrict metadata assertion expected owner3 patch-ID equality;
  it was corrected to the brief's known overlap exception before independently
  proving the actual tree. Neither observer refusal established a product defect.
- Public named-check identity and the one dry plan passed in the interrupted
  monitored batch: actual drv8arafqfnkgyzzy8fsz326ijbf6f7s01d, output
  6zdhfkp96mmvgfx60kf8fx78i0js3g5y, dedicated revisionddb397f. This equality is
  freshly observed, not inferred from old source. The dry plan stdout/stderr are
  empty, so no missing builds/copies were planned at that observation. Current
  source-root registration is retained. No check realization or services-up was
  run for this new head; both remain after independent review.

The first real filtered ls violated the intended no-build boundary: outer Nix
flags did not propagate into the runner's child nix-build. The announced
3iwmj9h7ylsx90bawnp07ngdcqq79iih-test-runner-repository-source derivation only
creates an output directory and symlinks a captured source; its existing source
contains all3350 exact tracked blobs/modes but also ignored ancestry content.
Lead stopped/joined that attempt at143. Saved ls stdout is0B: it proves no IDs,
not an empty selection. Stderr678B SHA4990c4c76e2908ac3ad5937714c4b8fde37655e14b461119a6ca08b6ae23da81
records the announcement, Open3 stream interruption and user interruption.
No partial effects were cleaned by owner. Public identity/drystages remain
accepted and are not repeated.

The sole released ls continuation uses a3350-file exact tracked-tree export,
verified blob/mode/no-extra equality, archiveSHAe99f3d436b1237d6e6b36ba4efcbd9e0d80e114a1426979ab8e335777a08f6ae.
Logs sit outside the export. Explicit `path:.#test-runner` avoids ancestor Git
lookup, and inherited NIX_CONFIG reaches child commands: no IFD/substitutions/
remote builders/fallback, one local job/core for only the required mkdir/symlink
source holder. Any other build is a stop. Pinned TestScript defines singleton
path as test.path and script path as path#name; these are canonical inventory IDs,
so the final result requires direct unique/sorted equality to all134 expected IDs.
Fresh member-owned Luna/low utility provider_ls_20261211 owns that one command;
owner does not launch or poll it independently. Final terminal receipt follows.

Review request is the complete three-owner e2..1e series, all four lanes
(general, architecture/repetition, scope/proportionality, risk/compatibility),
high risk for the shared service and security/CI boundary. Retained reviewer0's
saved Sol/xhigh/read_only identity applies; lead owns invocation/acceptance.
Earlier0dbe zero-finding review only covers old source/input scope and unchanged
reasoning. Named-check realization and complete services-up, publication,
automatic CI, CONFIG/C, default merge, deploy, images and branch deletion remain
held. Historical runtime results are not relabeled as this head's passes.


**Real listing terminal and final review release receipt.** The single corrected
member-owned fresh Luna/low watcher `/root/provider_ls_20261211` reports PASS0
in approximately105s; PTY56217 joined and no owned operation remains active.
Installed package x23ya0rq… / catalog54c79c45… / utilitydw_0b421f… / full_access
policy were verified before launch. The exact launcher SHA256 is
7666fbfb4e38ed75edbbba49f930768c5658b19c4bac04c66d33eb9c71f08204.
Only pvhnihgd1486nr2fvq0rnzqry1r0jai1-test-runner-repository-source.drv built,
the released mkdir/symlink holder for the isolated tracked export. No product,
VM, application or other service derivation built; no tests executed. Direct
canonical output has exactly134 unique IDs and is byte-comparable as a sorted
set to the frozen expected IDs, including physical snapshot and HTTP selections.
The exported source and original source/index remain unchanged.

Complete first logs:

- outer stdout270B SHA256a9301824f81475654623e7349f1c0341b68da2453b004d8faed6ef7083a7b8ae,
  outer stderr0B, at `/tmp/2026-12-01-vpsadminos-nixpkgs-2611-provider-refresh-ls-continue-20261211-2.*`;
- actual ls stdout4077B SHA2567964a340b82a22d6121191c5f67f3c8a0d26eeeb175548698c719b5d2f9012f2,
  stderr203B SHA25611a5927ba06df0ef5e4bba60a4294bf24adb03334bc5c69ddb2d70dad6bbcac5,
  at provider `.gems/provider-refresh-ls-20261211/evidence/ls.*`;
- source receipt422B SHA256c0aa6c9ccb8a67b09e4a28d03aeee07b035ec010f433563c1dec835b2a74753b.

No duplicate original listing, metadata projection or dry plan was run. The
first interrupted143 attempt and missing-signature admission refusal remain
truthfully failed evidence; their accepted passed stages are preserved separately.
No partial artifacts were cleaned. Retain the exact source export, proof files,
roots and known temporary data for this review and the authorized later checks;
release only under a later allowed cleanup boundary. All owner and watcher tool
sessions/cells are joined. Capacity is available while owner5 retains provider
source ownership for review findings. Final clean head1e79/tree2457 is frozen.

The full pre-review package is now complete. Lead can invoke the retained
reviewer0's four mandatory lanes on exact e2..1e, including whole-history,
additive selectors, incoming preservation, input separation, API/KB no-change,
worker compatibility and NO MIGRATIONS. All earlier evidence limitations above
still apply. Realization, complete services-up, publication, CI and Package C
remain post-review/held; no default integration, deployment or image action.


## Package B named check and services context finding, 11 December

The final review at exact `1e79bb1d205e6e45f52ae1bc0275ecac40bc1bf8` /
`2457a0884fc57c1fbdb00c3a856fcbf4b9c1040b` reported Important
`B-SERVICES-CONTEXT-1`, with no other findings. Lead accepted that validation-route
finding and parked the prepared 26.05 `services-up` cost projection before launch.
No services VM metadata evaluation, dry plan or realization was run by this
preparation. The package remains frozen; no new source or pin change is implied.

Source trace: provider `flake.nix` passes `nixpkgs.outPath` to tests/testsMeta;
root nixpkgs follows OS `d1ef52f` -> exact `3c1b4aef` / 26.05. The ordinary
`services-up` factory uses `spin = "nixos"` and imports the services config.
Pinned OS `tests/make-test.nix` imports that package set's `eval-config.nix` and
`make-disk-image.nix`; its NixOS test base selects `linuxPackages_6_12`. Cache runs
in this direct services VM. Nested webui/mailer containers inherit its package
set, with no route through the OS container-template `dd3cfcaf` input. Provider
exports no `lib.testFramework`; the pinned runner rejects `--test-config` for
such consumers. No existing declared provider 26.11 test-config or fixture-local
pkgs override was found. Normal feature integration CI invokes this same runner
without a context override; the selection job runs the independent ddb check.
These source facts were sent to architect0 and reviewer0.

The exact 3c1 source does contain `services.vinyl-cache` and Vinyl Cache 9.0.2;
its relevant listener/runtime APIs match ddb (its module has an additional pname
assertion). Therefore source inspection has not established a missing-option
failure. The documented supported cache context and requested runtime
qualification are 26.11, which the ordinary services VM does not establish.
Architect owns the smallest supported-context brief; production pins stay fixed.

Lead independently released the normal public named check once. Fresh Luna/low
`provider_named_1e79_20261211` ran it at clean 1e79 with `--offline`, no lock
writes/updates, no IFD, ordinary `--keep-failed --print-build-logs` and a fresh
`--out-link` at `.gems/provider-refresh-20261211/post-review-check-output`.
Command session 69585 is terminal exit0 (~55s), joined; no owned command remains.
Stdout returned `/nix/store/6zdhfkp96mmvgfx60kf8fx78i0js3g5y-oauth-client-log-protection`;
stderr was empty and no build/substitution was announced. This reused the
retained successful check, rather than executing fresh native assertions.
Parent consumed first logs and result files, verified deriver
`/nix/store/8arafqfnkgyzzy8fsz326ijbf6f7s01d-oauth-client-log-protection.drv`
and registered output protection. Current prior metadata binds ddb397fd.
Retained results: PASS 13 module cases; PASS 24 native nginx HTTP/TLS/privacy
cases, syntax and owned-effects reconciliation; PASS native Vinyl metrics
hit/miss/TTL and uncached OAuth wire values. Installed PHP/application login and
a 26.11 services VM remain outside this check's coverage.

First logs:
`/tmp/2026-12-01-vpsadminos-nixpkgs-2611-provider-named-check-1e79.{stdout,stderr}`.
Stdout 72B SHA256 `9849a1249d713cf0d10da19bef79655be631c6538b1b9f82db4b5410de45b3f4`;
stderr 0B SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.
Parent verified installed package `x23ya0rq8ybi55v3ccfqnxl02hdg4szs`, catalog
`54c79c454ebaece417c854fba158866eb41fa593259c0b9e6c1c7d9c910305f1`, utility
`dw_0b421f696302f22a40d4903ffc492411a937c96d4f44cffc`, Luna/low/full_access/never.
Utility reported its initial `dev-session current` from provider cwd found no
current session, then proceeded with the explicit frozen command guards; parent
had already verified its own bound session identity. There was no second launch.
Retain output root/logs for affected-check reuse and supported-context follow-up.
No cleanup, push, CI, CONFIG or lifecycle action was performed.


## Package B supported-services correction: final 95169be packet, 11 December

Frozen clean head `95169be1929a4158e1e1af8a67b6822e5b2dd7f6`, tree
`4a2ede85753c51565257aec21613dba5e975af7d`, base
`e2f040390e5b8052ed2519f24ac1b1614e0cd0ac`. The sufficient TOP brief digest was
646bf5d15175fbf64b1de8e88591c26eb76c64c9f812ae930959153180b0ce23; its later
source-copy addendum was separately released. Recovery ref
`backup/2026-12-11-provider-before-services-context-1e79bb1d` retains exact1e79.
Other dated/consumed backups remain. No fetch, push, CI, CONFIG or VM was run.

Complete three-owner range (17 paths, +441/-53):

1. `598e9189f6486e6a9aae7c6deee41f4c00348cd7` — Vinyl Cache port, literal unchanged.
2. `2b924c94fae224a6779bc97da6dfe782f5ff223a` — services fixture, literal unchanged.
3. `95169be1929a4158e1e1af8a67b6822e5b2dd7f6` — reviewed CI-check owner1e79,
   amended with supported-services routing and its selector regression. Author
   and author date preserved; rationale appended to the existing message.

The correction changes only `flake.nix` and `tests/ci-selection-test.rb`, both
already in owner3. A private local helper invokes the existing mkTests/mkTestsMeta
constructors, retains each complete root set, requires services-up in both sets,
and replaces exactly that member with the same factory at the ddb test input.
No exported framework, optional fallback, workflow branch or fixture rewrite was
added. Regression assertions require exactly one nondeferred services-up for
flake/Vinyl/config/suite paths and retain mixed HTTP/storage selection. Policy2,
backend4/mock19/wire1, inventory, timeouts and all incoming snapshot behavior stay
exact. Full lock bytes are unchanged from1e79 and equal incoming production nodes
plus the single reviewed ddb test node/edge. Production3c1 and guestdd3 roles stay
separate. All non-correction blobs/modes are exact1e79, preserving the previously
proved incoming e2 union. Independent synthetic index starting at1e79 plus the
frozen two-path patch produces exactly tree4a2ede85. No obsolete/fixup owner or
repeated pin stream was added. **NO MIGRATIONS** in the complete feature range;
no schema/stateVersion/persisted-format/API/WebUI/localization change.

Evidence is in ignored provider `.gems/provider-services-context-20261211/`:
`history-proof.json`, `history.txt`, `range-diff.txt`, `name-status.txt`,
`final-diff.patch`, `synthetic-tree.txt`, `correction.patch` and
`named-reuse-proof.json`. Final diff SHA256
b2d6b8bbd2adce4687c744cc2a3706740378b94823300119ad7acebff94c380a;
correction patch SHA256
44d34e84c8d843b4d0308f43c2e0b3ea8ab4480c221283d835e54a83a933925b.
Existing source/API/KB/docs assessments remain scoped: product docs and fixtures
are byte-identical to1e79; public commands are unchanged, and the corrected route
now targets the documented supported cache context. No new prose owner or product
document change was needed.

Quick gates on the exact amended bytes: selector54 tests/718 assertions,
qualification33/195, inventory, Ruby syntax, Nix parse/Nixfmt and complete-range
diff PASS. All normal amend hooks PASS: Nixfmt, MigrationSpecs, WebUIi18n,
RuboCop, APIi18n; commit-msg checks pass with retained72-column width warnings
(all message lines remain within80). Both Bundler autoload controls and stale
selectors were cleared in the retained root environment; no install/sign/bypass
or hook edit. First hook logs
`/tmp/2026-12-01-vpsadminos-nixpkgs-2611-provider-services-context-hooks.{stdout,stderr}`
are470B/1000B, SHA c41b2254... / a68ca3d4.... Parent consumed actual logs; stderr
contains normal hook output, not an empty file. Owned autoDB state is empty;
known hook group3586341 is absent. Fresh Luna utility completed once and joined.

The first bounded complete route attempt stopped with no-IFD on source-copy drv
`/nix/store/harf0kz8srw3pxlhdc6w7yg23azkgxrf-vpsadmin-source-unknown.drv`.
Lead released its one ordinary local realization. Its dry plan listed only that
drv; bash5.3p20, stdenv and filtered immutable951source were already valid.
No other builder/download/substitution occurred. Output
`/nix/store/vbmx6yyfvsv7hcz31x0al0ip70nvxgip-vpsadmin-source-unknown` is registered
at `.gems/provider-services-context-20261211/source-copy-output`. Verification
covers3038 files, symlinks/executable modes, three revision files containing only
a newline, and the intended exclusions. Standard stdenv fixup changed exactly10
logged script shebangs to the already-local bash; all remaining bytes match.
`source-copy-verification.json` SHA
97748526bdbeaabafa4e676edd80a8f5d724b8fb2604f1c000c2cb2dab1b5d65 records this.
Source and drv are additionally rooted under normal per-user GC roots ending
`provider-context-source` and `provider-context-source-drv` for the pending
validation consumer. Retain them until this supported-context follow-up finishes;
no manual cleanup was performed.

One unchanged complete route continuation after that source output existed still
refused the same import because allow-import-from-derivation=false. It emitted
no services JSON/derivation and ran no services dry plan. Actual stderr2610B,
SHA fee0c5b21e8b3c30b2bcc623645555162ee4e8ca9197ba995dba7d35f631b52b,
is in `route-3.stderr`; it is byte-identical to the first actual no-IFD refusal.
No further source build or policy relaxation was attempted. Full public JSON vs
direct ddb/root derivation equality and closure cost remain **unverified** under
this local boundary. This is a verification-policy obstruction, not evidence
that the product configuration failed or passed.

Lead explicitly allowed the non-forcing metadata alternative. It PASS0 with no
IFD, builds, lock changes or acquisition (`metadata.stdout`, SHA
fe98cd9f40128ccf75f6c3530f944d50b18a64ca5970810f45be7e2fdebfad02;
stderr empty). It proves public services-up metadata equals the direct ddb
constructor, ordinary console-router metadata remains equal to root, all126
public parent names are unchanged, and production/test revisions are exact.
The ddb services metadata requests one8192MiB VM,8192MiB shared memory and8vCPUs,
script jobs1, schedulingCost10, attempts1. The chosen package set is26.11,
Vinyl9.1.0 at `/nix/store/zx8jlzgh2kn7mvjin7ynmwvylkp41xjd-vinyl-cache-9.1.0`,
and its selected6.12 kernel version is6.12.120. This does not claim an evaluated
full machine closure/image/kernel drv or current build/copy/byte estimate.
The previous real134-ID listing remains ID-membership evidence at1e79; no new
listing or runtime execution was launched. Current selector guarantees and the
unchanged names/scripts preserve that membership, with services-up's context now
explicitly changed and awaiting actual VM validation.

The same final metadata freshly returns the exact retained named-check drv
`8arafqfnkgyzzy8fsz326ijbf6f7s01d` and output `6zdhfkp96mmvgfx60kf8fx78i0js3g5y`,
with exactddb. Complete check recipe/call-site tail, fixtures/modules and lock
inputs are unchanged. The earlier rooted PASS13module/24nginx/nativeVinyl receipt
is therefore reusable; no redundant named-check run was made. It still excludes
installed PHP/application login and a full supported services VM.

Preserved observer/setup failures: the first Nix eval launcher returned the file's
function rather than applying arguments and stopped before evaluating the flake;
only that ignored invocation was corrected. The first source-copy verifier did
not account for standard shebang fixup and stopped after the successful/rooted
build; read-only comparison then proved exactly the logged transforms, without
rebuilding. A named-code slice observer initially matched an earlier nested
checks block; anchoring the actual root block corrected only that evidence check.
These are distinct from the two actual no-IFD refusals and are not product passes.
All actual command handles are joined; known groups3586341/3616393/3619601/3661129
are absent, no VM/child was launched, and source/index remain clean95169be.

Review handoff: mandatory fresh complete-series review remains lead-owned. Lanes
are (1) exact member replacement/fail-closed factory behavior and production vs
test input isolation; (2) selector unions, current incoming storage coverage and
native fixture/assertion fidelity; (3) complete three-owner/incoming/blob/tree/
NO-MIGRATIONS history; (4) verification/documentation scope, exact cached named
receipt and no-IFD limitations. Recommend the actual supported public services-up
through normal feature CI after accepted review: existing flake/module/fixture
selection requires it exactly once; the ordinary integration runner now resolves
the ddb public member without workflow flags or production pin changes. Its
normal Nix environment must establish the actual closure and34-example/runtime
cleanup result. No local warm-cost claim or historical250a/26.05 receipt can fill
that gap. Strict baseline/unknown-path policy remains; no manual full bootstrap,
dispatch, rerun or current CI result is asserted or authorized by this packet.
Lead owns the changed publication/runtime scheduling decision; Package C stays held.


## Package B publication and automatic selection, 11 December

Lead accepted zero-findings final review at exact 95169be/tree4a2 and closed
B-SERVICES-CONTEXT-1's source correction. Design digest
5da4b95976db99e42c66ac502c30010093920c20f37d52a6010ee33f670fe49e authorizes
normal feature CI as the actual supported VM route. On one fresh canonical SSH
fetch, master remained `e2f040390e5b8052ed2519f24ac1b1614e0cd0ac` and feature
remained `7e828ea08debf50aee8a7df3c636c80e892bb32c`. Immediate remote guards
matched those exact refs. One normal push used the explicit feature-only lease
and literal reviewed SHA. It exited0 at 18:52:24 UTC; authoritative post-push
remote feature equals `95169be1929a4158e1e1af8a67b6822e5b2dd7f6`, master stays
e2, local tree4a2 is clean, and all retained backups remain. No default rewrite,
hook bypass, source/history edit or CONFIG action occurred. Declared hook
environment cleared both Bundler autoload controls/stale selectors; no passing
hooks were repeated. Push session45753 joined, known group3860536 absent,
owned autoDB empty. Exact first fetch/push/remote receipts are retained in ignored
provider `.gems/provider-publish-95169-20261211/`; publication.json SHA256
`ae806ad8a57206e3dffb523b07aae91b0b454261b779770bab71252390b612ed` and
remote-after.stdout SHA256
`6fdbde25adbcc6fbd9ae19724f3153709945208b210a65865128bd86304dc3ac`.

One exact-head automatic snapshot recorded eight workflows, all attempt1 at
full95169be1929a4158e1e1af8a67b6822e5b2dd7f6 and the exact feature branch:

| Workflow | Workflow ID | Run ID | Initial snapshot |
| --- | --- | --- | --- |
| CI | 228803702 | 48852057663 | in progress |
| API Specs | 234996228 | 48852057553 | queued |
| i18n health | 307073542 | 48852057595 | in progress |
| RuboCop | 229534945 | 48852057943 | in progress |
| Webui PHPUnit | 283542743 | 48852057639 | in progress |
| libnodectld Specs | 247475646 | 48852057747 | in progress |
| Client Specs | 273881010 | 48852058239 | queued |
| API Migration Specs | 303487942 | 48852057831 | SUCCESS |

Exact workflow/run/attempt/head identities were delivered to lead for sole
runtime registration. Implementer5 started no observer, polling loop, rerun,
dispatch or duplicate run. These are historical snapshot statuses, not a current
aggregate CI conclusion.

The owning selection job150219836758 completed SUCCESS. Its immutable artifact
16558687204, `ci-selection-48852057663-1`, was downloaded once; zip digest
`78c64db63470cbbdfa7e1b038787a62dd6efaefbc9fe7ed7ca125fb2b595d3e8` matches the API.
Actual automatic selection is **24 required / 122 deferred**, with services-up
**exactly once and never deferred**. The pre-review mixed134 listing is distinct.
Local obligations are http-log-protection, inventory, selector and workflow.
A compatible epoch2 baseline exists: e2f040390, run48751972597/attempt1. No
incompatible/missing-baseline failure occurred, so full-bootstrap contingency is
not eligible. CI's named HTTP prerequisite returns exact8araf/6zdh/ddb with PASS
13 module cases,24 native nginx checks and Vinyl metrics/OAuth result; the whole
build log/result evidence is retained without claiming a particular cache vs
fresh execution mode from output identity alone.

Artifact source clean/head/tree/lock, push/run/attempt/workflow SHA, policy2,
selection digest and complete normalized current inventory are validated. The
first local verifier incorrectly used raw pretty-JSON file hashes and raw
checked-in inventory. This evidence-only assumption failed; no CI action was
repeated. Reading the owning CiQualification.json_digest/current_inventory
contract showed JSON.generate and the selector's normalized inventory are used.
The corrected read-only comparison passes; the premature hash-validation wording
in the first lead report was explicitly corrected. Exact receipt is
selection-consumption.json, with first artifact/snapshot and all evidence kept.

Integration job150220580758 was in progress in the sole owning job snapshot.
The supported services-up's real 34-example completion, native cleanup, uploaded
native evidence and final qualification remain **PENDING**. Publication and the
passed selector are not a VM pass. Lead owns continuing runtime observation and
returns terminal evidence for this package's bounded consumption. Package C
remains held until required current-head B results are accepted. No merge,
deployment, image publication, branch deletion or session lifecycle action.


## Package B terminal CI consumption and API triage, 11 December

Exact published/reviewed head remains
`95169be1929a4158e1e1af8a67b6822e5b2dd7f6`, tree
`4a2ede85753c51565257aec21613dba5e975af7d`. Main CI48852057663/attempt1 passed.
Owner5 consumed, without rerun, final qualification artifact16562605482
(SHA256 dc5b9685df94d99a01ffbe7e176025a0947fd8dc64d34609746b494d2416b81e),
native artifact16560936468
(f02fdc17b53a6e5cc1e9ec5b99367c442854e2035f10ae82a576df71ca84dede)
and full native logs16561131251
(1cd409fc2e3edcfcc161444d20ff62303d9c7e0a44d005eac2cb2405ac2c0853).
Archive digests match authoritative API records. Selection/native producer
contexts bind the exact run/attempt, clean head/tree, lock and policy; final
receipt has qualified=true, native_complete=true, errors=[], successful local
prerequisites and exactly24 unique completed required scripts, no missing/extra.
This covers the selected set;122 weekly scripts remain deferred.

Services-up ran exactly once, script attempt0 and one final parent. Authenticated
input SHA256 is
5d1b67bf7cd634a81b649690eb42ea64ef517d9568bdd5608f3991024be864c2.
The saved input binds one8GiB/8vCPU machine, kernel
`/nix/store/hclbd7ps1lqi6wz21zf1l12id69mswi6-linux-6.12.120/bzImage`, system
`/nix/store/d2qa16cybw4frqzbnxsyyyx3hk3gbkzr-nixos-system-vpsadmin-services-26.11pre-git`
and disk image
`/nix/store/f7bxknrx27bxwl4x1hddnrvam03y4n6h-nixos-test-disk-image/nixos-test.img`.
All34 examples succeeded, including active Vinyl PID UID/GID ownership and755
runtime-directory/666 socket permissions, API/docs, WebUI/private-file behavior,
MariaDB/Redis/RabbitMQ/HAProxy/mailer readiness. Script144.342s and parent778.904s
are distinct measurements; do not sum overlapping time or relabel historical
26.05 evidence. Native test-result is expected_success. QEMU PID2429584 exited0,
kill signal NONE, destroy completed and virtiofs client disconnected/shut down.
Evidence upload, native accounting and ordinary Cleanup test state steps pass.
The workflow deliberately supplies test-outcome unpublished for evidence
retention; these artifacts do not explicitly prove disk/sourceholder unlink or
a fresh live remote process inventory. No surviving owned child is identified
by the bounded native receipt. No host cleanup/audit was initiated. This closes
the actual supported26.11 services runtime gap within this exact CI context.

API Specs48852057553/attempt1 failed separately. Actual owning failure is
full-storage job150219837825, Run RSpec(topic), after all installation/Ruby/cache/
environment steps succeeded. It ran339 examples in800.131s with seed29599:
3 failures,0 pending and0 errors outside examples. All three are
RSpec::Expectations::ExpectationNotMetError in unchanged
`api/spec/api/resources/environment_dataset_plan_spec.rb`:

| Example ID suffix | Assertion | Expected | Actual |
| --- | --- | --- | --- |
| [1:2:3], support, line160 | addable IDs | [5] | [3,5] |
| [1:2:7], line196 | admin total_count | 2 | 3 |
| [1:2:2], user, line142 | addable IDs | [17] | [3,17] |

Execution positions are276/279/280. Export Index examples precede this group;
the environment DatasetPlan API-description example immediately precedes the
support failure. Unauthenticated Index and from_id examples occur between
support and total_count; the user failure immediately follows total_count.
The local fixture creates addable/nonaddable links in Spec Env and an addable
link in Spec Env2. spec_helper20-28 wraps these examples in an ActiveRecord
transaction followed by Rollback, and failing stacks confirm that wrapper. The
actual creation/deletion or SQL/transaction history of unexpected row ID3 is
absent from saved evidence. Earlier ResourceLocked diagnostic lines are not the
three failed expectations and have not been attributed as their cause.

Coverage aggregate job150239842834 maps13 manifests/438 eligible specs in both
full/core; it fails explicitly because full matrix result is failure. It is not
a separate topic-placement defect. Current result artifact16557804875
(SHA59ee82360eb12eb6f7983773e1d8216fe6a479a86b76216b5d1258be45acedc8),
raw/sanitized storage and aggregate logs, job steps and context are retained.
The initial gh raw-log reads refused terminal escape sequences; corrected
capture flag saved the same exact job logs without repeating a test or job.

Existing exact-e2 API run48751972624/attempt1 passed. Full-storage job149869720899
ran the identical339 example-ID set with0 failures at seed2224 in1083.996s;
all three current failed IDs passed there (positions84/85/86). Baseline result
artifact16505810890 has SHA
2e947e5a91664cc298f068524f0900aaffbbf901f2e1b5074b37d53e69d8a9e4.
Recorded environments match exactly: Ruby3.4.13, Bundler2.6.9, RSpec3.13.7,
full/storage and effective Gemfile.lock SHA
adc5ff43b88410e84fe82c5e78d53bced4de98a4d538227ed5f49eca657c3045.
This does not assert equality of every unrecorded host/database property.
All API runtime/spec/helper/seed/workflow/dependency inputs are unchanged in
e2..951; the hosted API workflow does not use the changed Nix VM route.

Disposition: there is no B API source/input regression or setup/runner refusal
established. Evidence points to an inherited order-sensitive API/spec-state
problem; it does not prove a prior e2 failure at seed29599 or the precise origin
of row3. Architect0 received exact artifacts, order, transactions, observed IDs,
baseline/environment comparison and retains source/seed design ownership.
Smallest next dependency is that source-owner brief, then one deterministic
seed29599 discriminator (the whole full-storage topic costs the observed13–18
minutes, or a smaller known predecessor+failing-file fixture after ownership is
identified). A passing isolated file at another order or a blind CI rerun would
not settle this cause. No edit, rerun, dispatch, VM or new test was performed.
Configuration stays held pending lead disposition. Six auxiliary workflows
passed per lead; this owner made no duplicate observations of them.

All raw evidence and compact main-outcome-receipt.json/api-comparison.json are
in ignored provider `.gems/provider-publish-95169-20261211/outcome/`. All download
and command handles are joined; no local verification remains active. Existing
three-owner/17-path/history/NO-MIGRATIONS and feature publication proofs remain
unchanged. This triage does not authorize integration/deployment or lifecycle.


## Package B fourth owner: API fixture isolation, final 599ed2c7 review packet

Final clean head `599ed2c70f338403cb46c01fb6ad0d10b4a87fb0`, tree
`0dee5f67f73284747742178f1cc001bad24dc0c3`, base
`e2f040390e5b8052ed2519f24ac1b1614e0cd0ac`. Parent is exact published951.
The architect's sufficient API-isolation brief was SHA256
5ff7dcdac0c47ab1645f3e9c6e78ffb70bce8c770c8be59d5abd296c1908328e.
Lead explicitly places the long seed29599 run AFTER favorable committed review.
No long run, push, CI dispatch/rerun, CONFIG or VM campaign has started.

Complete feature history is four logical owners over18 paths (+455/-55):

1. `598e9189f6486e6a9aae7c6deee41f4c00348cd7` — unchanged Vinyl owner.
2. `2b924c94fae224a6779bc97da6dfe782f5ff223a` — unchanged services fixture.
3. `95169be1929a4158e1e1af8a67b6822e5b2dd7f6` — unchanged reviewed CI/check owner.
4. `599ed2c70f338403cb46c01fb6ad0d10b4a87fb0` — one-spec inherited isolation fix.

The first three commit identities/authorship/dates remain literal. Fourth owner
retains its initial author/date/message after the one-line restoration amendment;
failed initial1a4bb854 is superseded, with its receipt retained. There is no fifth
fixup owner or repeated input-update stream. **NO MIGRATIONS** in the complete
range. Source tree/history/range/name and exact diff proofs are in ignored provider
`.gems/provider-api-isolation-20261211/`, names ending `-599` and
history-proof-599.json. Complete diff SHA256
12b185b882dc5fe34db24fba816fe6343afefaf2a70f8d2826e82406a1eb4116;
fourth-owner correction SHA256
e09491129246d8e5c5c64c2101e5cfba1167a7dbd667570226ab7f5ce6f6c6cf.

Only `api/spec/api/resources/dataset_remove_snapshots_spec.rb` changes after951:
14 insertions/2 deletions. The existing no-transaction example and all public API
expectations remain. It captures any existing same-environment daily-backup row
and original flags, retains the returned assignment, and uses guaranteed ensure
cleanup while source fixtures exist: normal source.del_plan unregister first,
then deletion of its own row or reload/restoration of the reused row's flags.
Reload matters because the helper updates a different ActiveRecord instance;
plain update! on the captured clean false/false instance emits no restoring SQL.
No product query/filter/count, API declaration, harness/helper, policy, workflow,
input or other no_transaction example was changed. Thus the API contract and
member-visible behavior are unchanged; client/schema generation and KB work stop
at that source-based assessment. The commit rationale owns the test-isolation
explanation; no product-document edit was needed.

Checks and retained failures:

- The required ordinary RSpec run selected predecessor[1:12] first followed by
  the complete environment_dataset_plan consumer file, order defined, full plugin
  mode. All16 exact IDs passed,0 failures/0 pending/0 outside errors;130.140s native
  suite and144.336s command. A narrowly scoped untracked RSpec observer snapshots
  all environment-plan identities/flags and assignments before/after predecessor;
  both snapshots are empty, proving created-row/assignment removal before the
  unchanged consumer assertions. This result was on the initial fourth-owner
  implementation; final reload changes only the previously unexecuted existing-row
  branch. Architect and lead explicitly retain the proven nil-existing path,
  without repeating those16 examples.
- A distinct single-example check seeds one existing false/false row to verify
  preservation/restoration. Initial1a4bb854 failed; this exposed the stale-object
  restoration defect and remains in reused-row.*. No alternate seed or assertion
  weakening was used. The existing single-line reload fix was checkpointed across
  the user-requested workspace restart, inspected on resume and tested once.
- Final reused-row-2 PASS: one exact predecessor, same row ID1 remains, original
  user_add=false/user_remove=false restored, assignments unchanged/empty. Command
  51.042s, native example suite37.388s;0 failures/0 outside errors. Proof SHA256
  aee46dc685d6e402273c95275fa5c9dd2d64f6f3f73b1fa92841c65f728f4d93;
  JSON result SHA256
  fdc46bb47336162ce9b570d1d2c7e1a2c8f9516e12409382b853732aa4c51535.
- Final Ruby syntax and complete-range diff check pass. Narrow API RuboCop passed
  on the initial implementation; normal amendment RuboCop passes on final bytes.
  Normal Nixfmt/MigrationSpecs/WebUIi18n/RuboCop/APIi18n and commit-message hooks
  all pass, with existing72-column advisory warnings and no line beyond80.
  Both Bundler autoload controls/stale selectors were cleared in the retained
  declared root environment; no install/sign/bypass/hook-source edit occurred.
- Fresh Luna/low utility provider_api_reload_20261211 ran the frozen resume batch
  once. Installed package x23ya0rq8ybi55v3ccfqnxl02hdg4szs, catalog54c79c45,
  utility dw_0b421f696302f22a40d4903ffc492411a937c96d4f44cffc,
  full_access/never; command87946 joined. First outer logs are
  `/tmp/2026-12-01-vpsadminos-nixpkgs-2611-provider-api-reload-resume.{stdout,stderr}`.
  Amendment took67.936s. Parent consumed those logs and exact reused-row/hook
  results before success reporting. Native autoDB lists are empty for both
  stages and known owned group276577 is absent. Earlier focus/commit/failed
  reuse handles were already joined before restart; none was restarted.
- Acknowledgement-uncertain lead message a7579b61 and refused architect message
  e9995146 were reconciled on resume by identical ID/body retries. Both delivered;
  saved pending-message records mark that resolution. No session lifecycle,
  queued prompt or goal-state changes were made.

951's independently authenticated main24/24 and ddb services-up34/34 receipts
remain attributed to951. The entire tree outside this one API spec is byte-exact
951, including application/runtime code, public declarations, Nix locks/roles,
service modules, native fixtures, selector and workflows. This supports the
explicit accepted reuse; it does not claim CI ran at599 or literal new Nix output
identity. No redundant VM/named-check/selector campaign was run.

Prepared post-review long check is normal full API storage RSpec, full plugins,
exact14 files selected from the actual workflow and339 expected IDs retained
from failed951. Full argv/input recipe is full-storage-plan-599.json, SHA256
a0606ec83bdb224a53a5f0f5fc3b2441c5a864a3fbd130cd80f3201709cdce1c,
state PREPARED_UNLAUNCHED_UNTIL_FAVORABLE_COMMITTED_REVIEW. CLI is
`bundle exec rspec <full-storage-files.txt's 14 files> --seed 29599 --fail-fast
--format documentation --format json --out <owned full-storage-29599.json>`
from the registered provider api directory. Expected IDs SHA256
eb29a5769cd626f72610c7a54197d096a7561ffd6841cb9b8d42ab6519599811.
The output is absent; the stale initial1a4 plan is retained and must not run.
One Ruby process plus native temporary MariaDB is required; no Nix/VM build.
Historical whole-topic duration is13--18 minutes, not a local timing guarantee.
An actual failure stops for diagnosis without seed changes/retry; full339/0 and
zero outside errors are required for success.

Local declared retained inputs are Ruby3.4.12, Bundler4.1.1, RSpec3.13.7,
ActiveRecord8.1.4.1, MariaDB11.4.13 with REPEATABLE-READ/snapshot-isolation0,
effective api/Gemfile.lock SHA256
d484dc0c929c4bfad7e010a8b2411a3651bf91721ed909508f5d1906786346be.
The CI failure used Ruby3.4.13/Bundler2.6.9/lock adc5ff43; no identity equality
is claimed. No lock refresh was made. Recipe guards exact final head/tree, all14
file hashes, retained env hash and expected-ID hash, absent external DATABASE_URL/
database.yml and fresh short TMPDIR with native cleanup. Hosted API on the later
published correction remains required separately.

Fresh final complete-series affected review remains lead-owned. Review lanes:
cleanup ownership/ensure ordering and reused-object restoration; exact API
assertions and focused proof/full-seed plan fidelity; four-owner/18-path incoming
preservation and NO-MIGRATIONS history; truthful environment/evidence reuse and
publication limits. Future feature publication must guard master e2 and use the
exact feature lease from remote951 to the accepted final successor. No network
refresh or publication was performed in this correction. CONFIG/C remain held.

### Final seed-29599 result and feature publication, 11 December

The lead recovered reviewer0's completed exact e2..599 four-lane review:
ZERO FINDINGS and explicit release of the single full storage check. The saved
plan SHA256 `a0606ec83bdb224a53a5f0f5fc3b2441c5a864a3fbd130cd80f3201709cdce1c`
ran once on clean head `599ed2c70f338403cb46c01fb6ad0d10b4a87fb0` / tree
`0dee5f67f73284747742178f1cc001bad24dc0c3`, with the original 14 workflow-selected
files, full plugin mode, seed 29599, fail-fast and both native formatters.

Result: exit 0, exactly 339/339 expected unique IDs, every status passed,
0 failures, 0 pending and 0 outside errors. Start 20:29:18 UTC, terminal
21:08:57 UTC; total 2378.546s, native RSpec 2363.162s plus loading. Local
execution exceeded the historical hosted estimate but progressed throughout;
no alternate seed, retry, timeout or assertion change occurred. The previously
leaking predecessor and all three original failed consumers passed in the full
run. The explicitly recorded local Ruby/Bundler/lock/MariaDB inputs above remain
the tested inputs; this does not assert hosted environment equality.

First evidence in provider `.gems/provider-api-isolation-20261211/`:

- `full-storage-29599.json` SHA256
  `9eae0b3bf9a6ff9aa29e61df480b94ce06b42f87bc64509d700249e95c34be23`.
- `full-storage-29599.stdout` SHA256
  `7008ae067456cfa5a9eff7fb957791636cdbf13c928e303f04df1b07f90baec7`.
- `full-storage-29599.stderr` SHA256
  `5a6f4f4962217d52174bf3b427c02f06a146d018e4ce8146b085d41dc02b62ec`;
  it contains the normal MariaDB version/isolation announcement only.
- `full-storage-29599-receipt.json` SHA256
  `6704099fd8ce4fad03ce6c5ce66b752e4df359f96736dceb11371e2e3d3d7d41`.
  Native autoDB state is empty, Ruby PID 522516 joined. PTY 20198 exited 0;
  Python PID 522425 and entire known PGID 522424 are absent. No owned command
  remains. The native watcher refused before launch, so the existing visible
  active-parent fallback retained ownership of this one run.

Under the lead's conditional publication authorization, the prepared driver
SHA256 `b681dc7727011f9f264e09a1ca97809bc365d6acfaa1d8da43340771be50120e`
then ran once. Canonical origin is `git@github.com:vpsfreecz/vpsadmin.git`.
One fresh fetch and immediate authoritative remote checks proved master
`e2f040390e5b8052ed2519f24ac1b1614e0cd0ac`, feature
`95169be1929a4158e1e1af8a67b6822e5b2dd7f6`, and clean local 599/tree0dee.
Normal declared environment/hook handling was retained, both Bundler autoload
controls and stale selectors cleared, with no bypass or setup changes.

The only pushed destination was
`refs/heads/2026-12-01-vpsadminos-nixpkgs-2611`, explicit source
`599ed2c70f338403cb46c01fb6ad0d10b4a87fb0`, and exact force-with-lease old value
`95169be1929a4158e1e1af8a67b6822e5b2dd7f6`. Push exit 0 at 21:09:30 UTC;
authoritative after-state is feature599/mastere2. Local clean head/tree and
empty autoDB state were verified. Command session 14443 joined; PGID 870068 is
absent. No default ref, CONFIG input, source/history or backup was changed.

Complete logs live in provider `.gems/provider-publish-599-20261211/`;
`publication.json` SHA256
`bc4251519f026f923218439677d956a9c78713d9996cd8540b51ab5c325ed2fd`.
The one bounded 21:10:13 UTC automatic-run snapshot is
`ci-first-snapshot.json`, SHA256
`1d41a93f7cfe3ef2f0f0289552c3bfb5e154e3f53c00358870e9df82a0696359`.
All observed runs are push-triggered, attempt 1, exact full head599:

| Workflow | Workflow ID | Run ID | Initial state |
| --- | ---: | ---: | --- |
| CI | 228803702 | 48876264979 | queued |
| API Specs (topic parallel) | 234996228 | 48876265057 | queued |
| RuboCop | 229534945 | 48876265018 | in_progress |
| i18n health | 307073542 | 48876265001 | in_progress |

The lead received these identities for sole runtime observation. Current hosted
API, selection and final qualification evidence remain pending, without a member
watcher/poll loop or dispatch. The complete four-owner/18-path +455/-55 history
and NO MIGRATIONS conclusion is unchanged. Earlier first failures remain
preserved. Prior 951 main 24/24 and ddb services-up 34/34 receipts stay scoped to
their unchanged inputs. No product documentation addition is needed for these
execution receipts. CONFIG/C and default integration/deployment remain held.

### Main 599 incremental qualification consumed

Lead reported terminal success for main CI 48876264979/1, RuboCop and i18n.
One bounded read confirmed main workflow 228803702 completed successfully on
exact head599. Owner5 downloaded only its existing selection artifact
16570485638 and final qualification artifact 16569986516, both attempt 1 and
exact head `599ed2c70f338403cb46c01fb6ad0d10b4a87fb0`. No check was executed.

Selection uses the compatible successful epoch-2 baseline
`95169be1929a4158e1e1af8a67b6822e5b2dd7f6`, run 48852057663/attempt 1, same
policy digest `abd767ceb6efbfd4b07cab09b5d7239bcc31eadfaa915c2f131b3fcb93ded433`.
Only `api/spec/api/resources/dataset_remove_snapshots_spec.rb` changed. Auto
selected mode `skip`, reason `no integration-affecting changes`, no unknown
paths, zero required IDs and zero local checks. The recorded 146 weekly IDs
are all deferred. Final qualification is true, native_complete true, errors
empty, runner success/exit 0, with zero script and parent results. Its embedded
selection equals the downloaded selection. Producer context binds clean
head599/tree0dee and flake-lock SHA256
`27d2d45b7309575e20cea550ca28224a7be6b45f9b968c61d4133385997f4054`.
Thus this is successful incremental qualification with no new native/VM check;
the 951 integration/services receipts retain their original attribution.

Evidence under provider `.gems/provider-publish-599-20261211/`:

- `main-selection.zip` SHA256
  `436b4090ba0963b9f7895b89cbec00210d62c299e72fadabdd07c5bb9b1b5fc8`;
  extracted `main-selection/selection.json` SHA256
  `8cd8a26e68c47adf2bd313b37660e781c19ffa708a8db82d62a707fdeaff77d1`.
- `main-qualification.zip` SHA256
  `ed3e4ab5266324b20a990afc23954915b29e3b48a927c1d0a783f678cafd2553`;
  extracted `main-qualification/qualification.json` SHA256
  `0a5eafd1edbd7c5c6268b5c38faf161f10c3fa693ff218e7a6fc63161185f1a4`.

Hosted API Specs run 48876265057/attempt 1 remains under the lead's durable
observer. Final B/API acceptance and CONFIG/C remain pending that actual
outcome; no own API polling, execution, dispatch or rerun was started.

### Hosted API599 final outcome consumed, 11 December

API Specs run `48876265057`/attempt 1/workflow `234996228` completed SUCCESS
on published `599ed2c70f338403cb46c01fb6ad0d10b4a87fb0`. Full storage job
`150305693906` and result artifact `16572206105` prove exactly 339 original
unique IDs, all passed, 0 failures/pending/outside errors; manifest artifact
`16571006691` equals the original 14 files. The predecessor and all environment
plan consumers passed. Native duration 839.494s, hosted seed **25423**; this
complements the retained local seed **29599** pass, without implying equal inputs.

Hosted full-mode environment is Ruby 3.4.13, Bundler 2.6.9, RSpec 3.13.7,
generated lock SHA256
`cfadf6ba6f1c9aa7de55baf4dfdeb7ceae84941e72d1636a0f1d5774b199cb51`,
MariaDB 11.8.6, REPEATABLE-READ/snapshot-isolation 0. All 26 topic jobs passed.
Aggregate coverage job `150322372418` reports 13 manifests, 438 mapped paths
and 438 eligible specs in EACH full/core mode, exactly once with equal topic
membership. All 27 jobs and 52 expected nonexpired artifacts bind exact run599;
both inspected job checkouts explicitly resolve the full SHA. Storage RSpec,
upload, post-checkout and completion steps succeed. File coverage does not
invent unconsumed per-topic example counts or pending parity.

Evidence is in provider `.gems/provider-publish-599-20261211/`: exact run/jobs/
artifact metadata in `api-{attempt-1,jobs-1,artifacts}.json`; full-storage result
JSON SHA256 `89945576ade3d1f1421246003936077553f4e60eb2c14703caec31512fb2d9b1`
and environment SHA256
`fd71e7ae9c7c4e07bd15861443f693294c5b06a064cc4cc2471eb2b05537bb73`.
Results ZIP SHA256
`7466adf40b9f6e25dc3736fc192bfca59f2dec4a7ee21a349a1a92b339448e57`;
manifest ZIP SHA256
`a70005b7e933ebfcc2ed20eb55cf72aafef5989f8600c226834fec570e7a6deb`.
Storage `api-full-storage-job-2.log` SHA256
`b7613ac0810bfaf67c736e71bcab554f4bdbda9be56593aeb7dcd96ec2591225`;
coverage `api-topic-coverage-job-2.log` SHA256
`0ad1c152ee3402929b06be4e2d3aa2e0e869e5d9004da1d3c25149b93cd21649`.
Initial log reads hit gh's terminal-escape output guard; empty outputs/errors
remain preserved. One corrected download per log saved raw ignored evidence
and exposed only selected safe lines. No test, job, dispatch or rerun occurred.

Assigned B outcome collection is complete for lead acceptance. Clean599/tree0dee,
four-owner/18-path +455/-55 history, NO MIGRATIONS and prior951 native integration
scope remain unchanged. No owned command/watcher remains; owner5 confirms
capacity. CONFIG/C release and integration/deployment remain lead decisions.

## Package C final configuration replay: 00589b82 review packet, 11 December

Frozen base `904b1953087aaa8ac501277338d94da7e35a5ede`, clean head
`00589b82df588a61e8ecc2ad72bd62d39c2eaefc`, tree
`bed497654bfe2b36833a7d3991408b94f01b0dc8`. Seven logical owners, six paths,
+234/-48, **NO MIGRATIONS**. No C publication or target-system build has run.
Lead owns the mandatory independent complete-series review and admission of
the proposed builds/publication. No default integration or deployment is included.

Canonical origin is `git@github.com:vpsfreecz/vpsfree-cz-configuration.git`.
The one released fetch retained local/remote feature6c and found master904.
61b→904 adds only three lock commits: devWorkspace twice to final c360567d,
and Services f2192db2→e2f04039. Complete 6913→904 incoming range contains
23 commits/10 paths, with only flake.lock overlapping C. Fresh final read-only
remote guard still equals master904 and feature
`6c656145dd4f50c4fa5a3a5a00808acdbee180ec`; that exact feature value remains
the publication lease. Backup `backup/2026-12-11-config-pre-904-replay` retains
6c. All older dated/consumed backups remain. No second fetch or tracking change.

Owner mapping, old→new:

| Owner | Old | Final |
| --- | --- | --- |
| Stable URL | b3b8cc25e647c7225227c7c8a87fe0ea7b9dc4f2 | 4ad1f8a06a95cd60420a147d6decdde90ea2d942 |
| Stable lock | 016ef5e581e361642a917951f2fb2250bd45e244 | 7d0e909b9ffb6a8458a71e07740dd8e05be261e1 |
| Strict reverse path | 9b91652c08dd345ddf8e5b1b3332c1a3d0cb39fd | 105bb58aa24164aa917b0d0ac4d19b17e4b8b3a6 |
| PHP cleanup options | 649308824c4233f30cb5be98a20b4ce622585bb0 | d1db1010e4e98204f93933e0defd092616523d4c |
| Final OS input | 0fb86cb7f2daa45910000f4cbf9586816e2ef943 | f49c212f8986531a4c6111f86fdddf3434aceb86 |
| Cache socket ownership | 395abdd709678861126bbdeafc4c06528d7ddc1b | 1c0be8f1a5e99684d38c42e09ee865d1984cea86 |
| Final provider input | 6c656145dd4f50c4fa5a3a5a00808acdbee180ec | 00589b82df588a61e8ecc2ad72bd62d39c2eaefc |

All authors and author dates are preserved. Four source owners are literal
patch/message equivalents. Stable lock retains the original author/date/message
as instructed; its historical body names old02c, whereas the actual new-base
lock transition is64ac→ddb. The released root updater then exact root setter
performed that transition without an intermediate commit. The resulting
complete ddb node is exact reviewed016ef5; every other node was exact904 at
that owner. Final OS and Services owners were generated by the normal
`confctl inputs channel set --commit --no-editor` commands, with original
author dates and unmodified generated changelogs. Obsolete02d/eb1 pins do not
survive as intermediate/fixup commits. Range-diff, patch IDs and source blobs
are retained. All nine non-lock incoming paths are exact904. All five non-lock
feature paths are exact6c; a synthetic tree of904 plus those five reviewed
blobs and the independently graph-verified final lock equals final treebed497.
`dev-session worktree capture-comparison` saved exact904..00589 successfully.

Changed paths are `flake.nix`, `flake.lock`, `modules/module-list.nix`,
`modules/system/firewall.nix`, `modules/system/phpfpm-session-cleanup.nix`, and
`cluster/cz.vpsfree/vpsadmin/common/frontend.nix`. No schema/migration, state
version, storage format, host network, access, persistent-data or rollback
generation path changed. Cache state is disposable. This is **NO MIGRATIONS**;
source selection does not authorize activation of any package update.

Final role graph and consumer proof:

- Stable/root remains NixOS26.11/ddb397fd; production/staging package roles
  remain incoming26.05/64ac961a and their OS roles remain f2b3b982.
- Only os-staging consumes accepted A
  `21f109682cca2df8faadd1742669fae8be914bf8`; Services consumes accepted B
  `599ed2c70f338403cb46c01fb6ad0d10b4a87fb0`. Services still follows
  vpsadminosStaging, independently of os-staging; WebUI/templates still follow
  Services. Incoming devWorkspacec360 and all unrelated rooted graphs remain.
- Root mapping and literal follows are exact. Lossless recursive comparison
  permits only generated node-label renumbering. Both complete accepted A/B
  grafts match their source locks under only existing caller overrides; A keeps
  guest4d32 and complete retained39f closure, B adds only its independent ddb
  test input. All79 nodes are reachable, with no extra/missing subtree. Final
  lock SHA256 `f433d3c0e2a0c0869c047bab4b5a5b5a5d28fcfe2c63d9e725fda823a6d3d53a`.
- Actual public confctl metadata identifies112 total entries and51 managed
  stable consumers, including carried live variants. All51 unique consumer
  toplevel projections pass on final00589. Builder/proxy/utils also project
  exact rollback outputs. No passing consumer was repeated across stopped
  continuations. Production/staging roles were compared, not refreshed.
- The three known bot/syslog/web IFD reads used exact already-valid rooted
  source outputs, separately per named host, offline/jobs0/no builders/no
  substitution/fallback or lock writes. Other consumers used noIFD. WebUI1/2
  required the separately admitted599 source copy below, then passed their
  exact public outputs with the same bounded named-read policy.
- Focused actual-module assertions pass for strict firewall defaults and
  explicit false/loose overrides; PHP pools on utils/web/kb retain their
  session paths, gc0/86400 and tmpfiles0750/1d; actual proxy has Vinyl9.1,
  both package/runtime directories0755 and existing varnish socket0666.
- All five changed Nix files parse/format, complete-range diff-check passes,
  normal per-owner and final whole-range hooks pass. Generated message width
  warnings remain advisory; no hook bypass or tracked hook change occurred.

Retained source prerequisite: exactly one `p1b31p4d…drv^out` built in5.543s,
no download/copy/additional builder. Output is
`/nix/store/lpal3i1z5as6a9lp96ywf97cg7yh308l-vpsadmin-source-599ed2c70f338403cb46c01fb6ad0d10b4a87fb0`,
NAR `sha256-QRhT/Pc51Ux2eDjs9cIXFYcT4E5yrubNuP7NUS5kpE4=`,13,909,712 bytes.
3035 filtered files plus three exact599 revision files are verified; all other
paths/types/modes/symlinks/bytes match except exactly ten ordinary shebang
rewrites, whose native order/interpreters/remainders equal the earlier B951
receipt. Full fixup log and ordered manifest remain. Root is CONFIG
`.gems/package-c-refresh-20261211/source-599-root`, registered and verified.
This establishes source transport, not WebUI system/runtime qualification.

Exact post-review output proposal, not executed:

| Consumer | Toplevel derivation | Toplevel output |
| --- | --- | --- |
| build | /nix/store/3w5vxm9hyhkcm46ihwqp6nz64f2caq8z-nixos-system-build-26.11.20261202.ddb397f.drv | /nix/store/j4x1z1yqfhcadg2b280dj17v8dbmavy3-nixos-system-build-26.11.20261202.ddb397f |
| int.utils | /nix/store/1mjc8dh4cwvkagfj7gnyw318bxvs8lqa-nixos-system-utils-26.11.20261202.ddb397f.drv | /nix/store/w65q32qgdya3cx8xvjxrg3snbim7ihkx-nixos-system-utils-26.11.20261202.ddb397f |
| prg/proxy | /nix/store/khabzzh6i3lr1cvj88nqwjv3sgncv4d0-nixos-system-proxy-26.11.20261202.ddb397f.drv | /nix/store/ik89r95pw3k117rmb43rq94zvnw0r1gd-nixos-system-proxy-26.11.20261202.ddb397f |

All three share rollback drv
`/nix/store/f8bjzkaaqgm5gdfyzsib7kbk7vg3pb1j-auto-rollback.rb.drv`, output
`/nix/store/xx7hfhfcl2160914xynnw2ghdwx2wjka-auto-rollback.rb`.
Six exact metadata roots under CONFIG evidence `plan-drv-roots-normal/`
retain these inputs for review and post-review decision; system outputs remain
unrealized. Rooted source remains needed for final WebUI evaluation/review and
any admitted builds; retain until those consumers and recovery no longer need it.

The one ordinary cache-aware dry plan succeeds:92 local derivations and51
cache paths,578.0KiB download/51.0MiB unpacked as reported by Nix. No cold
kernel/base compiler is scheduled. `linux-6.12.121-modules` is a no-compiler
Perl buildEnv join/depmod of already-valid kernelbyqc6 and ZFSqa4 outputs.
The builder plan DOES include its ordinary embedded vpsAdminOS system/squashfs
closure and osctl/osvm wrappers; this is distinct from running the image job,
but is explicitly flagged for admission. Remaining work includes Ruby packages
(including prism native extension), source/config/service assembly and native
nginx/Vinyl syntax checks. No target build time or peak disk/RAM is measured.
Current free disk92GiB/RAM63GiB available; suggested ordinary admission is
retained declared shell, `confctl build --yes --max-jobs 2 --cores 8
'cz.vpsfree/{machines/build,containers/int.utils,containers/prg/proxy}'`, with
normal toplevel/rollback rooting. Do not execute before favorable review and
lead disposition of actual fanout. No container image job, rsync, deploy,
default merge, workflow dispatch or publication has run.

First failure/evidence limits retained: missing incoming rexml3.4.5 fixed by
normal locked bundle install, source/locks unchanged; Git native staged-change
recovery preserved the exact URL owner and removed its rescheduled duplicate
with edit-todo. My unsupported Overcommit option refused before hooks; the
documented command passed. The literal-node guard stopped on generated
renumbering and was resolved by architect's complete role-graph rule without
rerunning OS setter. All noIFD refusals and interrupted batch boundaries remain.
I mistakenly requested realization of a system drv while trying to root its
metadata; explicit jobs0/empty builders/no substitutes/fallback refused before
any build/copy and created no root/output. Its473 hypothetical no-substitute
builds are not the ordinary cost assessment. Correct established
nix-instantiate metadata rooting then succeeded. Finally, a newline-spanning
log regex stopped source-copy verification after its successful build; fixed
parser consumed saved output without another build. All command handles joined.

Earlier CONFIG8760/6c/23-consumer/three-system/native checks remain attributed
to old sources/inputs. A21f and B599 qualification is not relabeled as C runtime
evidence. C's new evidence is source/graph/51consumer/options/plan only. Routine
channel replay needs no new product documentation; five source blobs are exact
reviewed6c, and local instructions keep release evidence here.

Raw evidence is CONFIG `.gems/package-c-refresh-20261211/`. Key SHA256 values:

| Record | SHA256 |
| --- | --- |
| history-proof.json | d12361bd2c669f69e529c5f67a7203ca5d98cfd607c582e768eb1ca64890b632 |
| final-lock-proof.json | fa0909d7bd4449c8e1d2daf61c1e72073072146a3707ef25e7f0b8cd6a6a0cdd |
| synthetic-tree-proof.json | b515f7993d21cc6b6fd752a126120088b94d50fefc238e854f9c3954be040779 |
| quick-results.json | 97b595c9c7db9829ca290cc44db922898d0c91ac4863317d5797b9e85acf6201 |
| consumer-continuation-results.json | cbf4b6d99f1b2c41ad3e7827da480de18a11cc0907a7d1556f4be5030bfdd28c |
| final-two-webui-results.json | 050e4632fce16f49bbd8fd529aa11735a925cfc668607c81cd28a294b99d4ee4 |
| option-results.json | 1988b0a088a674c74ea65be776ebcd00a378b180457260fb37e43be2dc3d3e2f |
| current-output-dry-plan.stderr | 0fb04c3c4885b4789f270b3078f1d374e7bc4acc39dce94bb0bddade7b53084d |
| current-output-plan-identities.json | 6385da50d190de87bb9bd7be410575bf519c87483ac9c3fe315fcd8dc06ddb99 |
| webui-source-599-fidelity.json | 05e00849a1a7ff0a01b6be4aeffd57111b3468306489b71ce6de8b82f4abee3d |
| final-review-summary.json | 7acc38739e9473d1af8055781e7dbf667caf2e766c2f5043a7fbc17648b9ec32 |

Requested independent lanes: whole-series general/source fidelity and hooks;
complete effective input roles/accepted A/B grafts and actual stable consumers;
compatibility/risk/operational boundaries and plan/retention evidence; complete
seven-owner history, generated-stream consolidation, documentation placement
and **NO MIGRATIONS**. Publication and long builds remain pending review.

### Package C accepted build and feature publication, 12 December local time

Lead accepted independent final review with zero findings for exact904..00589 /
treebed497, all51 consumer evaluations and focused options, then explicitly
released the one ordinary three-host build and conditional feature publication.
The recorded92 local derivations/51 cache paths, embedded OS squashfs assembly,
module join/depmod, wrappers, Ruby/native and configuration syntax work were
admitted. No additional product edit, check campaign or dry plan was performed.

The retained declared environment `/tmp/config-2611-devshell` entered normally,
with both Bundler autoload controls/stale selectors cleared. Fresh normal
`confctl ls -H -o name` expanded exactly builder,int.utils,prg/proxy. Live
resources were92GiB free disk and62GiB available memory. Member-owned native
watcher launch was unavailable through the current interface; the explicitly
authorized visible parent fallback owned one command/session87955. It ran
`confctl build --yes --max-jobs 2 --cores 8
'cz.vpsfree/{machines/build,containers/int.utils,containers/prg/proxy}'` once.

Result: **PASS0**,289.131s build command, completed2026-12-11 23:07:08UTC.
All92 unique local derivation progress IDs equal the admitted set, no extra;
51 cache paths were copied. The three toplevel outputs and shared rollback
output in the preceding table are now locally valid, exact and retained through
normal confctl generation/GC roots. All three generation names are
`2026-12-12--00-03-08`, stored under `.confctl/generations/` in directories
`cz.vpsfree:machines:build`, `cz.vpsfree:containers:int.utils` and
`cz.vpsfree:containers:prg:proxy`. Their generation.json input records bind
stableddb and A21f; proxy additionally binds B599. The normal root registry
contains each generation's toplevel and rollback links. NAR metadata for all
four unique outputs is saved in `accepted-output-nar-info.json`.

Native local log reads retained the target, Vinyl syntax and prism logs without
rerunning anything. Several derivations correctly have silent logs. Normal
confctl policy removes its detailed successful command log at completion; that
full transient log was not copied before removal. Complete first operation
progress stdout, empty stderr, native result, generation/output/root evidence
and selected local Nix logs remain. No kernel/compiler scope drift, unsafe
resource use, failed check, VM boot, image repository job, rsync or activation
occurred. Session87955 and confctlPID2657009 joined; PGID2652580 is absent.

Publication followed only after actual output/root verification. Fresh canonical
SSH `ls-remote` required master
`904b1953087aaa8ac501277338d94da7e35a5ede` and feature
`6c656145dd4f50c4fa5a3a5a00808acdbee180ec`; both matched. No second fetch.
Normal push used explicit
`--force-with-lease=refs/heads/2026-12-01-vpsadminos-nixpkgs-2611:6c656145dd4f50c4fa5a3a5a00808acdbee180ec`
and source/destination
`00589b82df588a61e8ecc2ad72bd62d39c2eaefc:refs/heads/2026-12-01-vpsadminos-nixpkgs-2611`.
Push **PASS0** at23:07:43UTC; authoritative canonical remote feature is00589,
master remains904, local head/tree exact and clean. Session51439 joined.

One bounded exact-head GitHub snapshot at23:08:56UTC found zero runs. The only
repository workflow, `.github/workflows/daily-update.yml`, triggers on schedule
and workflow_dispatch and explicitly checks out master; it has no push/PR
trigger. Therefore no automatic feature CI IDs or new observer are applicable.
No manual dispatch, rerun or second snapshot was used.

Evidence remains in CONFIG `.gems/package-c-refresh-20261211/`:

| Record | SHA256 |
| --- | --- |
| accepted-build-result.json | dd66895734c91a0a6ad6a9f65c5a21c8d47fe77f00494f49d4e41f6470fe38cb |
| accepted-build.stdout | c0fccf37999811a148a7460c809fadbd5d692c736e4625cc032f87845a52ef38 |
| accepted-build.stderr (empty) | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| accepted-publication.json | ce255d6e65cbb3e0b31cee4a6485be8599e5a7f200633bdf8616efeec9c3bd0e |
| accepted-ci-snapshot.json | a2790a384d7d281e7395679000c35d27768d89dbd7052f725b8f4688beb59915 |

The seven-owner/six-path +234/-48 history, final input proof, comparison capture
and **NO MIGRATIONS** are unchanged. Keep configuration, source and evidence
roots for the lead's remaining delivery/rollback decisions. C's released build
and publication follow-through is complete; owner5 confirms capacity and has
no active command or watcher. This is published and built, with no default
integration, deployment, standalone image build/publication or lifecycle action.


## Package C final OS454 successor: d422615c affected review, 12 December

**Frozen for lead acceptance and retained independent affected review.** Sole
CONFIG owner: implementer5. Repository/worktree:
`worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsfree-cz-configuration`.
Exact base `7883deb39574db7a33a8189cb788ce3e7e81f724`, head `d422615ccdeda822e74e9f1a18d529b37d73e704`,
tree `d2cfbcd3fdb11e80368dabc1e652ee1e69f3c254`; clean attached feature
`2026-12-01-vpsadminos-nixpkgs-2611`. Seven owners, six paths, +234/-48.
The original reviewed/published00589 and dated backup remain retained. Canonical
pre-mutation SSH matched CONFIG master7883/feature00589 and OS454/staging7786.
No fetch, default chase, system realization or publication was performed.

The lead-released fixed7883 brief, the subsequent OS hold and implementer0's
accepted publication handoff release only the final OS replacement. Design
snapshot at continuation: SHA256
`13c6aafeac5c4799470b10e4b51319ca955b4df61640409aa848621405b1d136`.
Incoming7883's complete devWorkspace978/codex-web31c graph is retained. The final
OS pin is accepted/public `454e37c4ba0f233dd7cf3f637eafbb7d9a259d28`;
provisionalddc is not a pin owner in this final history.

### Complete history and input provenance

| Owner | Reviewed00589 owner | Final owner | Purpose |
| --- | --- | --- | --- |
| 1 | `4ad1f8a06a95cd60420a147d6decdde90ea2d942` | `ee478816d3deeaac6c1e450047fcc0659eb5d2e8` | inputs: select NixOS 26.11 for the stable channel |
| 2 | `7d0e909b9ffb6a8458a71e07740dd8e05be261e1` | `a1eb5ef2b5228a4a2251f1a4ec807e3e58855b47` | inputs: update nixpkgsStable to ddb397fd |
| 3 | `105bb58aa24164aa917b0d0ac4d19b17e4b8b3a6` | `19ef4780022f6c14a50760590d45e87dfa969f89` | system: preserve strict reverse-path filtering |
| 4 | `d1db1010e4e98204f93933e0defd092616523d4c` | `aa29f2ff9bc648a81072eea9126f3986b0cfd84d` | system: use attribute options for PHP session cleanup |
| 5 | `f49c212f8986531a4c6111f86fdddf3434aceb86` | `e1455dd4bc4a0969364d91ccd156c7d3a7dd5103` | inputs: set vpsadminosOsStaging to 454e37c4 |
| 6 | `1c0be8f1a5e99684d38c42e09ee865d1984cea86` | `b47ae57c105d404c741910d62bb56c2f1b9321e7` | vpsadmin-config: preserve cache socket ownership |
| 7 | `00589b82df588a61e8ecc2ad72bd62d39c2eaefc` | `d422615ccdeda822e74e9f1a18d529b37d73e704` | inputs: set vpsadminServices to 599ed2c7 |

All seven original author identities/dates remain. Messages remain exact except
owner5, whose normal `confctl inputs channel set --commit --no-editor os-staging
vpsadminos 454e37c4ba0f233dd7cf3f637eafbb7d9a259d28` generates the authoritative
final message/changelog. Source-owner patches and all five non-lock final blobs
match00589. `range-diff.txt` and `history-proof.json` provide every patch-ID and
message comparison. The first four already-replayed owners were not rerun.

The stable URL declaration and generated stable-lock update remain their two
reviewed owners, selecting exact ddb. OS staging is one final454 stream and
Services is one final599 stream. No eighth/fixup owner, intermediate21f/ddc pin,
obsolete02d/eb1 stream, merge commit or migration remains. **NO MIGRATIONS**;
there are no migration versions with release/deployment/external-use provenance.
Published prior revisions and build receipts remain recovery evidence outside
the final feature series; they do not justify retaining obsolete pin commits.

Final affected paths:

- `cluster/cz.vpsfree/vpsadmin/common/frontend.nix`
- `flake.lock`
- `flake.nix`
- `modules/module-list.nix`
- `modules/system/firewall.nix`
- `modules/system/phpfpm-session-cleanup.nix`

The entire tree outside `flake.lock` equals reviewed00589. A conflict-free
independent7883+00589 tree union is `e8d09bc710d7778854fe4c102b880b08836df1ff`.
Replacing only its independently verified generated final lock blob reconstructs
exact final tree `d2cfbcd3fdb11e80368dabc1e652ee1e69f3c254`. Current comparison capture binds7883..d422.

`final-lock-proof.json` proves lossless recursive root-role equality, literal
follows and scalar records:17 roles unchanged from00589; devWorkspace exact7883;
OS inputs exact prior00589 and exact published454 graft with only intended
caller follows `nixpkgsStable`/`nixpkgsUnstable`. Only OS rev/NAR/lastModified
change at that top record. Stableddb, unstablec555, Services599, retained39f,
production/staging roles and all other descendants remain exact. All79 nodes
are reachable; no standalone a349 or old dev graph leaks/orphans.

### Current-head quick evidence and truthful limits

All checks below completed on exact d422/tree d2cfbcd3. Raw artifacts and exact
argv/status are under CONFIG `.gems/package-c-successor-20261212/`.

- Five changed Nix files: `nixfmt --check`, `nix-instantiate --parse` and complete
  `git diff --check 7883..d422` PASS.
- Normal owner hooks plus `overcommit --run --diff 7883deb39574db7a33a8189cb788ce3e7e81f724`
  PASS in the retained declared environment. The generated owner5 commit-message
  hook passed with only permitted width warnings.
- Public confctl metadata:112 entries; exact same51 unique managed stable
  consumers as reviewed00589. All51 public toplevel drv/output projections PASS.
  Builder/proxy/utils include rollback outputs. The exact expected key set,
  final exits and input bindings are recorded, not inferred from a count.
- Five current-head option projections PASS: strict reverse-path default and
  explicit false/loose overrides; actual PHP session paths/settings/tmpfiles;
  proxy Vinyl runtime directories/mode and Unix socket ownership/mode.
- Five named no-IFD refusals were the expected existing bot, syslog, configured
  web and two WebUI contexts. Each resumed only with its exact already-valid,
  rooted historical source prerequisite, offline/jobs0/empty builders/no
  substitution/fallback/lock writes. All passed. No source was built/acquired;
  p1b599 transport/fixup evidence is reused within its unchanged recipe/content.
  The exact refused drv and allowed output pairs remain in `quick-results.json`.

The first ddc replay guard failure and its correct read-only reconciliation are
preserved. The first final continuation refused an existing log basename before
calling confctl; its parent checkout had completed. Fresh logs resumed from that
confirmed parent. The final454 setter ran once and replay passed in46.235s.
All command sessions/cells are joined; none remains active. Prior00589 systems,
A's product/main evidence and B599 runtime evidence retain their tested scope;
none is relabeled as d422 system/runtime acceptance. Current OS CI remains
lead-owned and was not duplicated.

### Three-host plan and next acceptance boundary

The single ordinary cache-aware no-build plan PASS covers exact public builder,
int.utils and Prague proxy plus shared rollback:54 local derivations and22
cache paths (Nix reports0.0KiB download/19.8MiB unpacked). Selected recipes include
Ruby packaging, embedded OS assembly/squashfs, wrappers and config/system work.
No cold kernel/compiler occurs in the local build set; the normal admitted
embedded filesystem is required by the builder system. This plan launches no
image repository wrapper/service, VM, rsync, standalone image or activation.
Resource snapshot:89.8GiB free disk/63.8GiB available memory. Build duration and
peak usage are unmeasured on this head; prior00589's289s is historical only.

| Target | Current derivation | Current output (unrealized) |
| --- | --- | --- |
| builderToplevel | `/nix/store/rh1krz7p1dvfq0j6y9skilxabnp1vk05-nixos-system-build-26.11.20261202.ddb397f.drv` | `/nix/store/62y1gmyb6vk43p6y49a6jgib382n31k2-nixos-system-build-26.11.20261202.ddb397f` |
| utilsToplevel | `/nix/store/69l7wjn8ddvghpjanhs4m0gs6gjz1i9q-nixos-system-utils-26.11.20261202.ddb397f.drv` | `/nix/store/1zjck2yab1ins4pl6c490a02wmhjwwh0-nixos-system-utils-26.11.20261202.ddb397f` |
| proxyToplevel | `/nix/store/2hpj2kf4vllql80j7cn5fc33w9s0mgdj-nixos-system-proxy-26.11.20261202.ddb397f.drv` | `/nix/store/g1zs3hrw5v5pakbr0xvjfvcx39kpc76k-nixos-system-proxy-26.11.20261202.ddb397f` |

Shared rollback remains
`/nix/store/f8bjzkaaqgm5gdfyzsib7kbk7vg3pb1j-auto-rollback.rb.drv` ->
`/nix/store/xx7hfhfcl2160914xynnw2ghdwx2wjka-auto-rollback.rb`.
`three-host-input-bindings.json` binds all three to stableddb/OS454 and proxy to
Services599. Existing source roots, prior00589 outputs/generations and the
original backup remain retained for review/build/recovery. New system outputs
are not built or claimed rooted; normal confctl build must retain new outputs.

Next after lead acceptance/retained reviewer0 affected complete-series review:
normal declared-environment command, fresh clean/source/host/resource guards and
current fanout-stop policy:
`confctl build --yes --max-jobs 2 --cores 8 'cz.vpsfree/{machines/build,containers/int.utils,containers/prg/proxy}'`.
Do not repeat the passed plan solely for review. No current system build or
publication was started. Publication remains lead-owned, feature-only, with
lease00589 and fixed7883 guard/disposition. No merge/deploy/default/ref deletion.

### Review scope, documentation and evidence

Overall compatibility risk remains High because this complete configuration
series selects cross-repository host/consumer inputs. Request the same retained
reviewer0's applicable general, architecture/repetition, scope/proportionality
and risk/compatibility lanes, focused on final role union, owner5's generated
pin/changelog, whole-series consolidation/history and unchanged-source evidence.
The prior substantive00589 source review remains scoped to its exact blobs;
final affected review is pending and is owned/invoked by lead.

Documentation inventory: temporary pin/replay/verification and recovery facts
are individual-execution material for reviewers/operators, owned by this section
and state.md with linked raw evidence. Local AGENTS and channel mapping were
checked; routine generated input updates add no durable reader contract, so no
product documentation or extra owner is warranted.

| Receipt | SHA256 |
| --- | --- |
| `final-lock-proof.json` | `ed37829f2322eefb1b5eca413a4e20e7db21f2670c9ccf27e33b303e0fc2ee73` |
| `history-proof.json` | `87370b18b83004f3372d2db783d27650ef688971d40ef89a77c48aebd3de0388` |
| `synthetic-tree-proof.json` | `1a8741a62739ae1ac2d80f03822ba0512b9cc15db01696288b52282d00219b12` |
| `quick-results.json` | `16bba12a5b5da5378860491bb7a02f06daeff3e3df71138faa82e9aa89eff34e` |
| `final-quick-terminal.json` | `41fea12a29f5478a78202d2a55ad6575b1143edf7e4a64415d78e49c21890393` |
| `current-output-dry-plan.stderr` | `0b05418975c8dd397d4f0b9c634242bbab8a1ff7f81dcfe13edd04d9fcc8cfe5` |

The complete receipt hash map is `final-evidence-sha256.json`; full native check
argv, results, errors and retained input paths remain in their corresponding
artifacts. Stable portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/


## Package C d422 accepted builds and feature publication, 12 December

Lead consumed reviewer0's completed exact7883..d422 result and addendum at
02:08:41UTC, zero findings, and released the normal three-host build followed by
exact-lease feature-only publication. No source/history changed after that
review. Exact head `d422615ccdeda822e74e9f1a18d529b37d73e704`, tree
`d2cfbcd3fdb11e80368dabc1e652ee1e69f3c254`; seven owners/sixpaths/NO MIGRATIONS.

The declared-environment command
`confctl build --yes --max-jobs 2 --cores 8 'cz.vpsfree/{machines/build,containers/int.utils,containers/prg/proxy}'`
ran once and passed in219.496s at02:15:17.981UTC. Fresh host expansion was exactly
those three. Live disk/RAM remained safe. Actual local builds54/cachecopies22
match the previously accepted plan exactly; no extra derivation, cold kernel or
compiler occurred. Embedded OS/squashfs assembly and wrappers stayed within the
released ordinary system-build scope. No repository-image job, VM, service
activation, deployment or dry-activation command ran.

All three toplevels from the frozen packet plus shared rollback are valid and
retained in normal `.confctl/generations/<host>/2026-12-12--03-12-04/` generations:

- Builder: `/nix/store/62y1gmyb6vk43p6y49a6jgib382n31k2-nixos-system-build-26.11.20261202.ddb397f`.
- int.utils: `/nix/store/1zjck2yab1ins4pl6c490a02wmhjwwh0-nixos-system-utils-26.11.20261202.ddb397f`.
- Prague proxy: `/nix/store/g1zs3hrw5v5pakbr0xvjfvcx39kpc76k-nixos-system-proxy-26.11.20261202.ddb397f`.
- Shared rollback: `/nix/store/xx7hfhfcl2160914xynnw2ghdwx2wjka-auto-rollback.rb`.

Normal roots were verified for every system/rollback generation. Actual built
`etc/confctl/configuration-info.json` records exactd422/clean; built
`inputs-info.json` and generation records exactly match stableddb/OS454 and
proxy Services599. Full generation JSON, source store paths, drvs/outputs and
bindings are saved in `accepted-build-result.json` and
`accepted-built-source-bindings.json`. Prior generation/source roots remain
retained for reviewed lineage and recovery. The normal confctl success policy
removed its detailed native command log; `accepted-native-progress.log` retains
the complete54/22 announcement scope and first progress. Terminal0 plus valid
outputs establish successful build completion; no missing terminal log is
represented as retained.

Fresh canonical SSH guards matched master
`7883deb39574db7a33a8189cb788ce3e7e81f724` and feature00589. The released push:
`git push --force-with-lease=refs/heads/2026-12-01-vpsadminos-nixpkgs-2611:00589b82df588a61e8ecc2ad72bd62d39c2eaefc origin d422615ccdeda822e74e9f1a18d529b37d73e704:refs/heads/2026-12-01-vpsadminos-nixpkgs-2611`
passed at02:15:56.355UTC through normal declared-environment handling. After-read
confirms exact feature equality and unchanged7883 default. No rebase, default
integration or ref deletion was needed/performed.

The one exact-head hosted-run snapshot at02:17:05UTC found zero runs. Actual
feature and verified-default trees contain only `.github/workflows/daily-update.yml`:
schedule/manual triggers and explicit `master` checkout, no push workflow. API
workflow registry also lists active Event i18n health317709888, whose path is
absent from both exact trees; do not infer push coverage from that metadata.
Daily update is workflow166934900. No dispatch or CI rerun occurred.

All command sessions40977/7813 and owned confctlPID/PGID793287 joined; the process
group is absent. Execution capacity is free; CONFIG ownership remains with
implementer5. The branch is ready, awaiting explicit integration approval.
Session remains active; remaining OS CI/readiness is lead-owned.

Evidence is under CONFIG `.gems/package-c-successor-20261212/`:

| Receipt | SHA256 |
| --- | --- |
| `accepted-build-result.json` | `7d262cb4fbf2545f5d2ce7f3a6bf4b7924d78db5488e69de4d008e06b9d2c8ef` |
| `accepted-build-observed-scope.json` | `fe551d1e3f8023dd9210ed6adddf914256bb0af63eb0e777e5c5509c6ecafe02` |
| `accepted-built-source-bindings.json` | `2a428ef95d190f9808b0e41880c9d186b9660399b0dc23346025294e98989023` |
| `accepted-publication.json` | `f2f9d0e6d6fe216c9316ce8a0dda9d20ea9234913cb9522a4aad72bfc9bf93e0` |
| `published-ci-coverage.json` | `c996a64c12d023a897c1e04db0742fe640f759104f34bb02150eac1fa1ee44ea` |
| `completion-receipt.json` | `9f593a0903b1ad268743ab3da8ae5789fc55ec6d65ea4f2d25c12e63cdcf5c41` |

`completion-sha256.json` binds all other compact/raw receipts. Keep current/prior
normal generations, named source roots and original backup through their review,
merge-readiness and recovery obligations. No lifecycle or cleanup action follows.


## Final published-head handoff: current-default inventory, 12 December

Read-only inventory by implementer5 of the exact default SHAs supplied by lead's
final canonical remote receipt. All objects were already local; no fetch/API
compare was needed. No rebase, replay, eval, push, source/index/ref change or
new qualification was performed.

Neither feature is already integrated, and neither reported default is an
ancestor of its feature. Both are diverged, so neither published feature can be
fast-forwarded onto its reported current default as-is. The exact passing
published revisions remain the tested evidence; this inventory does not make a
current-default combination reviewed or qualified and chooses no integration
strategy.

| Repository | Reviewed base | Passing published feature | Reported current default | Feature-only/default-only commits |
| --- | --- | --- | --- | --- |
| B vpsadmin | `e2f040390e5b8052ed2519f24ac1b1614e0cd0ac` | `599ed2c70f338403cb46c01fb6ad0d10b4a87fb0` | `b674907bd507459a6cca4f549226237a95cb3609` |4/2|
| C CONFIG | `7883deb39574db7a33a8189cb788ce3e7e81f724` | `d422615ccdeda822e74e9f1a18d529b37d73e704` | `b6f0f6d1316b21b84a568b8e0c1224caaeac4576` |7/2|

**B actual parentage:** e2 → `85e447324a3efa5d49430c32b4246141036cb014`
(`packages: update gem dependencies`) → b674 (`webui: update dependencies`).
Merge-base with599 is exacte2;599's parent is95169be1, not either incoming commit.
The incoming range changes14 dependency/generated paths: lock/gemset pairs for
`packages/{api,client,download-mounter,libnodectld,nodectl,nodectld}` and
`webui/{composer.lock,php-packages.nix}`. There is zero path overlap with the18
feature paths, no workflow/flake/input/product source/migration change in this
incoming range. Runtime dependency content is nevertheless material: date3.6→3.7,
io-console0.9.5→0.9.6, json3.2→3.3 where selected, net-http0.10→0.11,
prism2.2→2.3 across platform variants and uri1.1.2→1.1.3. WebUI
whichbrowser/parser2.1.8→2.2.0 raises its PHP floor5.4→7.2; the unchanged root
constraint `>=2.1 <3.0` permits it. Preserve incoming generated pairs together.
The passing599 runtime/API evidence does not establish a hypothetical branch
using these new package sets. No behavior regression or conflict was established
by this bounded inventory.

**C actual parentage:**7883 → `5814e6b382f5e34845ce7add04d7118b9a26c493`
(`inputs: set devWorkspace to 58687493`) → b6f0
(`inputs: set devWorkspace to 74aeec73`). Merge-base withd422 is exact7883;
d422's parent isb47ae57c, not either incoming update. Both incoming commits
change only `flake.lock`, the sole overlap with C's6 feature paths; net+14/-14.
All root mappings and literal follows remain unchanged. The only recursively
changed root role is devWorkspace; its complete incoming graph changes four raw
nodes: devWorkspace978489a1→74aeec7311fc6829e64ac2f2bfe549753e8a3e82,
codex-web31c0fd9a→662375a61c6dd1618a90571ee9f4a79db5c3aa93,
its private llm-agents08b7e31f→3c86edb22294daf3848ca9a86b0577276c52abb1,
and that private package set0239e853→81aaf405385a4a2b475fa9983647adf5e057f87b.
All locked/original tuples belong together. The separate root llm-agents role
is `llm-agents_2` and is unchanged. The other18 root graphs, including production,
staging, stable/unstable, OS/provider roles, remain exact reviewed7883. There is
no incoming OS/provider retarget or source contract change demonstrated here.
A future authorized reconciliation must preserve the complete new dev graph,
not select an old whole lock; no such reconciliation is started. d422's51
projections/three builds remain bound to its old dev graph and exact input set.

No incoming migrations were found. Existing complete-series NO MIGRATIONS and
published test results retain their original scope. Fixed-target stop remains
in force for both repos pending lead/architect disposition; no further project
or test campaign is inferred.

Raw exact commit parents, subjects, per-commit paths, ancestry exits, dependency
versions and rooted graph records are saved in CONFIG
`.gems/default-handoff-20261212/inventory.json`. All read-only commands joined;
execution capacity is free. No peer source or lifecycle state was changed.


## Ruby/libc and namespace consumers: bounded evidence handoff, 12 December

Bound to exact published454e source in `vpsadminos-final`. The original
`export-timer-functions.patch` exported start/stop/reset/wakeup timer symbols;
final `namespace-support.patch` retains them and adds create/enter PID-namespace
fork entries (`os/overlays/ruby.nix:3-8`). Exact pinned package facts are
Ruby3.4.12→3.4.13 and glibc2.42-103→2.44-57 (design.md:12943,13176);
libosctl/exportfs versions26.05.0→26.11.0. Ruby README:21-43 explains the
EINVAL/retained-handle/invalid-join chain and libc's changed exposure. It does
not claim a valid-caller glibc regression or measured old configured runtime.
The patch puts PID selection after Ruby pre-fork joins and restores the parent
before restart/release (patch:137-194). Missing capabilities fail closed; matching
Ruby/native generations remain required (README:91-100).

Changed PID callers are exportfs Spawn:33-105, Exec:24-68 and container top
TUI:996-1027. Exec pins five namespace handles; TUI retains the pinned PID and
current-run identity recheck. Legacy direct callers remain osctld hostname:30,
mount:117,with_mountns:55/57,transient_network:166,NFS cancellation:279/285;
osctl-exporter metrics:519 and SwitchUser:286/custom syslog. Sys#attach_syslogns
has no active caller found. Other gem dependencies do not establish namespace
use or external-consumer coverage; timer controls do not stop arbitrary threads.

Actual hosted RSpec48910806599/1 job150425379136 on product-identicalddc passed
libosctl241/0,osctl266/0,exportfs92/0; both new C symbols were detected. Captured
hosted log lines1453-1454,1585,1820,2019,3647-3659 bind these facts. ddc→454
changes only two lint configuration files. Spawn/Exec specs mock fork/syscalls;
the11 privileged libosctl examples and finite TUI helper are conditionally
excluded unless `LIBOSCTL_PID_NAMESPACE_TESTS=1`, which the hosted workflow
does not enable (`pid_namespace_fork_spec.rb:9`,TUI spec:217). They are not
reported pending and must not be called privileged hosted passes.

Final native48950988174/1 directly passes all five exportfs mount examples:
allowed-host read, stale current-system serving, running-server add/remove,
and disallowed-host denial. Raw native log2430/2432/2435/2437/2441 and terminal2450
bind the5/5 result. The fixture directly invokes Spawn and Exec
(`tests/suite/osctl-exportfs/mount.nix:63-75,114-150`). NFS66examples also passed
(log3535); transient v1/v2,ct-cat and mount/race workloads passed at1568/1575,
2591,2609/2718. Top JSON relaunch2204 does not certify interactive TUI entry.

No explicit encrypted-dataset fixture was identified in the selected tests.
ZFS send/receive tests compression/ashift/integrity, not encryption; an NFS
`sec=sys:krb5` option is not encrypted transport/key-lifecycle proof. Namespace,
identity and export-host authorization evidence does not establish every
cryptographic/tenant-security property. Every metrics/syslog branch, external
consumer, interactive TUI and restoration/fork/channel fault path is not
individually proven. Native2skip/4pending entries are driver self-tests;
expected Incus failure/retry and successful-run upload skip are disclosed in
A-main-ci-454e-final.md:9-14,32-34. No exportfs mount example was skipped.

Source citations are relative to exact454 `vpsadminos-final`; README is
`os/packages/ruby/README.md`. Native raw log is its
`.gems/a-refresh-20261210/main-454e-48950988174-1/native-job-log.stdout`.
Hosted raw log is CONFIG `.gems/consumer-evidence-20261212/hosted-rspec-ddc-raw.log`.
No tests/evals/builds/source changes were made. All commands are joined.
Report317f356b-3198-4ed1-b266-3853e41a82b0 was acknowledgement-uncertain;
its exact body is saved as `lead-report.json` beside the hosted capture.

## Provider current-default refresh 14766f29, 12 December

Complete four-owner source packet; quick checks and route/cost results are added
below when terminal. Lead schedules the independent review. This refresh follows
TOP design “B. Provider current-default replay”; no push, default integration or
deployment is released by this packet.

- Repository/worktree: canonical SSH `git@github.com:vpsfreecz/vpsadmin.git`,
  `worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadmin`.
- Old reviewed range: `e2f040390e5b8052ed2519f24ac1b1614e0cd0ac`..
  `599ed2c70f338403cb46c01fb6ad0d10b4a87fb0`.
- New range: `b674907bd507459a6cca4f549226237a95cb3609`..
  `14766f2927f775396f4b3d9de629325e5dda8e25`; exact final tree
  `4028b9ea96467b90af0697b56998de269ae71881`, clean and attached.
- Recovery: `backup/2026-12-12-provider-599-before-master-b674` retains599.
  Canonical fetch and pre-replay remote guard matched masterb674/feature599.
  The comparison was captured againstb674 after replay.

| Logical owner | Reviewed SHA | Replayed SHA |
| --- | --- | --- |
| 1 | `598e9189f6486e6a9aae7c6deee41f4c00348cd7` | `adefb6422ab954c972a4fdf82bbf6f9a1c846b24` |
| 2 | `2b924c94fae224a6779bc97da6dfe782f5ff223a` | `181510a5cf09330c614a23ddbfbc7975ec1b89c5` |
| 3 | `95169be1929a4158e1e1af8a67b6822e5b2dd7f6` | `da65a66ef04fae6bb73819c9a87764da0adb200e` |
| 4 | `599ed2c70f338403cb46c01fb6ad0d10b4a87fb0` | `14766f2927f775396f4b3d9de629325e5dda8e25` |

All four stable patch IDs, authors, author dates and complete messages match.
No conflicts or source correction occurred. All normal owner hooks passed with
normal automatic database cleanup. The first owner1 attempt failed because the
nested temporary-directory path exceeded MariaDB's107-byte Unix socket limit;
the retained short `/tmp` retry passed. The first quick selector attempt stopped
on missing Minitest before executing tests; the corrected environment adds only
the existing API bundle's Minitest search path. Both failures remain retained.

Incoming commits `85e447324a3efa5d49430c32b4246141036cb014` and
`b674907bd507459a6cca4f549226237a95cb3609` remain unchanged ancestry. Their14
Gemfile.lock/gemset/Composer paths are disjoint from all18 feature paths and
byte-identical to current master. Every feature blob is byte-identical to599.
The complete recursively enumerated final tree equals current master plus only
the old feature delta; independent `git merge-tree --write-tree b674 599` gives
exact tree4028b9ea. `range-diff.txt` has four equal owner mappings.

Final feature scope:18 paths,+455/-55.

- `.github/workflows/ci.yml`
- `api/spec/api/resources/dataset_remove_snapshots_spec.rb`
- `docs/http-log-protection.md`
- `flake.lock`
- `flake.nix`
- `nixos/modules/vpsadmin/nixos.nix`
- `nixos/modules/vpsadmin/varnish.nix`
- `tests/README.md`
- `tests/ci-qualification-test.rb`
- `tests/ci-selection-test.rb`
- `tests/ci-selection.yml`
- `tests/configs/nixos/vpsadmin-services.nix`
- `tests/oauth-client-log-protection/check.nix`
- `tests/oauth-client-log-protection/module.nix`
- `tests/oauth-client-log-protection/module_test.py`
- `tests/oauth-client-log-protection/varnish.vtc`
- `tests/suite/services-up.nix`
- `tools/select_ci_tests.rb`

History conclusion: exactly four logical owners, no superseded/fixup owner or
repeated pin stream, no new input role, and **NO MIGRATIONS**. There is no
migration merge/release/deployment/external-use provenance to transfer.

Compatibility/source binding: Vinyl and legacy/default/override nginx behavior,
dedicated ddb-only services-up override, epoch2 selector rules and the final API
fixture cleanup/reload restoration are unchanged. Production/root flake roles
remain literal599. The only API source change against the new default is the
reviewed spec cleanup; no public resources/actions/parameter declarations change,
so generated-client synchronization is not triggered.

Evidence reuse is deliberately bounded. Hosted API run48876265057/1 remains a
599 result: workflow, API/plugin source and dependency declarations are exact,
but its generated runtime lock SHA cfadf6ba is not asserted as a newly observed
hosted lock. The retained local API lock stays d484dc0c. Changed packaged gem and
Composer locks invalidate transferring the old services34/34 result as current
package qualification. Affected package closures and public ddb services-up
remain required after fresh review. New dependency versions and the Composer
parser's PHP floor must be assessed against the actual supported package set.

Documentation fidelity: HTTP/privacy behavior for module users remains in
`docs/http-log-protection.md`; test qualification for contributors remains in
`tests/README.md`. Both are exact599 blobs, with no prose or placement change
needed for generated upstream dependency updates. Individual execution and
remaining qualification belong in this record, not product documentation.
Review request: general, architecture/repetition, scope/proportionality and
risk/compatibility, including complete-history/migration assessment and the
changed packaged dependency boundary. This packet does not invoke reviewer0.

Raw evidence is in provider `.gems/default-refresh-20261212/`: exact fetch and
backup receipts, `equivalence.json`, `owner-map.jsonl`, `history.txt`,
`range-diff.txt`, `feature.diff`, normal hook logs and failure diagnosis,
`dependency-evidence-scope.json`, quick/route receipts and post-review plan.
Equivalence SHA256 `8f7dad96e4a99e361bf9082fe573321301609d3921cb93236b543bd8c0b1ebda`;
range-diff SHA256 `88ba147f5d769f1a227d0a08067bc6f356af4777f16a86e361a4f036e4dd65de`.

CONFIG remains clean publishedd422/tree d2cfbcd3; fetched master520534cf changes
only the recursive devWorkspace role (all18 unrelated roles preserved). Its
backup is retained. Final seven-owner replay/pins wait for accepted exact A/B
successors. No CONFIG source/index mutation has begun.

### 14766f29 quick evidence, terminal PASS

Fresh Luna/low utility `provider_refresh_quick2_20261212` ran the frozen batch
once and joined all handles. The authoritative `quick-results-2.json` contains
19 successful stages (the utility's prose stage counts were inconsistent).
Selector54 runs/718 assertions and qualification33 runs/195 assertions have no
failures/errors/skips. Inventory is146 unique IDs:126 backend,19 mock,1 wire,
policy epoch2. Complete-range diff check, all seven changed Nix parses and four
Ruby syntax checks pass; all owner normal format/style hooks already passed.
Python fixture source parses without writing bytecode.

Focused predecessor followed by the complete consumer file passes exact16/16
IDs with zero pending/error/failure; committed cleanup leaves before/after
rows/flags/assignments identical. Reused-row branch passes1/1, preserves row ID1,
restores false/false flags and leaves no assignments. Both fresh short temporary
DB roots are empty after native cleanup. These checks use the unchanged local
API lockd484dc0c; they do not claim new packaged-runtime validation.

Public named ddb check still resolves to literal drv
`/nix/store/8arafqfnkgyzzy8fsz326ijbf6f7s01d-oauth-client-log-protection.drv`
and output `/nix/store/6zdhfkp96mmvgfx60kf8fx78i0js3g5y-oauth-client-log-protection`,
exactly the accepted earlier identity. Its no-build dry plan is empty. The normal
public `nix build` returned0 with jobs0/offline/no substitution and retained
`named-result`; this is exact cached evidence reuse, not a new test execution.
Its output contains PASS13 generated module/legacy/default/override cases,
native-nginx privacy/redirect/error results and Vinyl hit/miss/TTL/OAuth results.
Installed PHP/application login remains outside that named fixture's scope.

Actual current feature-only, incoming-only and combined selector projections
each require24 IDs/defer122, select services-up exactly once, and refuse no
unknown input. Feature/combined local obligations are HTTP,inventory,selector,
workflow. The incoming dependency projection has no extra local obligation.
These are selection predictions, not native completion receipts.

Hashes: quick receipt87883788bb403505c9a295b3b339bae7a31798c49d57a00f7c3ba7be2ff145cf;
focused result97e51ae4f8ad6a330518a1ec20f74c70f11eca209474707970e1882e80a7bcd7;
reused result6af8f469cfb6bf5435d7d6b74b134c08d3024c35163217536266ad558e859c92;
named receipt8afaf5a9c281d58c3919db0d7ccb0e10b4faab34dd86d509bac7495d5c2bfe45.
The current no-build package identity/services route operation is still owned by
implementer5; no VM or publication has started. Resource snapshot shows56.8GB
filesystem space available (95% used),64.3GB available RAM, no swap. Cost admission
will use actual dry graph rather than free-space alone.

### 14766f29 source/quick review boundary and cost gap

The sole projection and dry-plan handles are terminal/joined. Public supported
services evaluation stopped with no-IFD refusal at
`/nix/store/6v1mp947bldbazvg64lbwr83rdglbliw-vpsadmin-source-unknown.drv`
(expected output `/nix/store/1l4ghb1p1gnzwd2j9qgwxc2061bmmnyk-vpsadmin-source-unknown`).
The refused expression imports WebUI from that normal package source; no
unsupported26.05 services drv was evaluated. This is a prerequisite gap, not
a failed runtime or a complete VM-cost result. No build/copy/download ran.

The source derivation has normal colon build phase, source copy, three empty
revision files for the fixture's existing null-revision context and ordinary
stdenv fixup. Its filtered source exactly equals current147 flake content. All
source inputs and the selected stdenv/Bash out outputs are valid; no unselected
Bash auxiliary output is required. Selected Bash is the retained1cyiaq5.3p20.
No prerequisite output was realized and no IFD relaxation was made. The smallest
remaining normal route is source-copy transport, then bounded IFD read of that
retained exact output to finish actual public machine identity/cost, followed by
the supported public services-up test after review. Another product/VM build or
acquisition during the bounded read must stop.

Separate ddb/public-overlay package metadata covers API,supervisor,client,
download-mounter,libnodectld,nodectl,nodectld and versioned source. The projection
record originally used outPath and Nix JSON coerced each record to a string;
`packages-fields.stdout` retrieves both derivation/output fields without changing
inputs. All nine package/prerequisite drvs are valid and retained under
`/nix/var/nix/gcroots/per-user/aither/vpsfree-cz-2026-12-12-provider-b674-drvs`.
One ordinary dry plan passed:164 local derivations and100 cache paths (6.1MiB
download,35.6MiB unpacked), no kernel/compiler/system drv. This is the explicit
package closure scope and is **not** an actual full services VM cost. It includes
expected Ruby/native libraries, fetchers and wrappers. No realization started.

Final source guard confirms attached, clean14766f29/tree4028b9ea over fetchedb674,
four owners/18 paths and NO MIGRATIONS. Complete source and quick evidence is
ready for lead-scheduled four-lane review with the transport/VM-cost gap stated.
Actual package/services runtime qualification, publication and current-head CI
remain outstanding; the branch is not declared merge-ready. CONFIG remains clean
d422/tree d2cfbcd3 on the old feature, with fetched5205 and its backup preserved,
awaiting accepted final OS/provider pins. No mutation or new owner was added.

Lead reporting acknowledgement was uncertain; the identical compact report is
saved at provider `.gems/default-refresh-20261212/lead-review-handoff.txt`; original
message IDbe66c352-0fb1-4629-a8ca-f310d2a4b181 is retained for exact retry.
Current receipts: `projection-results.json`, `source-prerequisite-derivation.json`,
`source-prerequisite-input-proof.json`, `package-dry-plan-summary.json`,
`package-dry-plan-receipt.json`, `review-ready-receipt.json`.

### Provider publication and affected package build

Reviewed provider `14766f2927f775396f4b3d9de629325e5dda8e25` is published on
the registered feature ref. The 16:23:27 UTC SSH receipt verifies the exact
prior lease `599ed2c7`, new head `14766f29` and master `b674907b`. Source stays
clean at tree `4028b9ea`. Main CI `48997222103/1` and API `48997222016/1` were
still running after the build. RuboCop, i18n health, Webui PHPUnit, Client Specs
and libnodectld Specs had passed on the same head. Download Mounter Specs and
API Migration Specs do not match this push's paths. The local package build
covers the changed download-mounter Nix package.

One normal-cache build on the ddb package set passed in 405.2 seconds. It used
exactly the admitted 164 derivations and 100 cache paths for the seven affected
packages and two source prerequisites. The watcher joined the sole Nix child.
The host had 48.9 GB disk and 67.3 GB available RAM at exit. All nine outputs
match the prior derivations and expected paths. Their NAR identities and
registered roots are in `build-output-final.json`. The separate rooted inner
`libnodectld` bundle owns its changed gem versions. Its outer app has no bin
entries by design. Both versioned and fixture source outputs contain the
expected three revision files. Roots are retained in the provider worktree
until package qualification and the CONFIG consumer disposition. Scope includes
package construction and the changed lock versions. Actual PHP/WebUI and guest
behavior are covered by the hosted services run still in progress.

Main CI selection artifact `16626621056` binds exact head, tree, lock, attempt,
workflow, archive digest and canonical producer digests. Compatible epoch 2
baseline `e2f04039`, run `48751972597/1`, selects 24 IDs and defers 122. The exact
required set matches the prior projection. `services-up` is required once. The
named ddb check passed all 13 module cases, native nginx and Vinyl. Native
completion, cleanup, and final qualification are still pending. Raw receipts
are in provider `.gems/default-refresh-20261212/delivery/`.

### Provider final CI qualification on 14766f29

All seven automatic workflows for the published head passed. Main workflow
`48997222103/1` qualified all 24 selected scripts exactly once. Native job
`150705658448` and final artifact `16628025978` agree with the source, epoch 2
selection `16626621056` and native producer `16628200192`. The single ddb
`services-up` guest used 8 vCPUs and 8192 MiB. Its NixOS 26.11 toplevel is
`/nix/store/0zzsl5rsrrzpdnzw4r5r0ii4gsvy2gc0-nixos-system-vpsadmin-services-26.11pre-git`.
The captured evaluated-input SHA256 is
`b45157b03017720ec5a37afd08e48868d6c4a0a788b7d659db0af386d08e6549`.
The native logs prove all 34 unique examples passed, QEMU exited 0 with no kill
signal, the guest was destroyed and VirtioFS shut down. The ordinary CI state
cleanup job step succeeded. The result is scoped to the uploaded evidence and
successful cleanup step. The parent took 568.3 seconds including setup and the
test script took 181.0 seconds.

API Specs `48997222016/1` passed 13 full and 13 core jobs. Coverage job
`150715666582` proved exactly 438 mapped eligible files in each mode. Full
storage job `150705192991` passed the 339 expected IDs over 14 files, seed
`44451`, with no pending examples, failures or errors. Its effective hosted
Bundler lock SHA256 `43af5db83d0063a82f456f8dd5b5a0d41ef46d817bd26372ff4f0eaf947e042b`
differs from the prior run, so the fresh result is the applicable evidence.
The current-head main and API receipts are `main-final-proof.json` and
`api-final-proof.json` under provider `.gems/default-refresh-20261212/delivery/`.
Both realized source outputs carry all 14 incoming dependency files byte-for-byte.

Provider fixed-target evidence closes on `b674907b` / `14766f29`. The previous
source review and history conclusion, four owners and no migrations, still
apply. CONFIG consumes `14766f29` after its own review and build. Current
merge eligibility still requires the ordinary target freshness and approval.

## CONFIG replay and quick evidence on 4eef9c74

Canonical CONFIG master is `520534cf45f4997c3fbc6471cbed64c62c502378`.
The seven-owner replay replaced the stable pin in its original owner and used
normal generated confctl commits for the published OS and provider pins.
Its clean head is `4eef9c74653e211da36be5b75a27199d68eb3ecb` with tree
`6ad41c824460520ed941943f451fccd2d56f7a95`. The registered remote feature was
`d422615c` at the replay guard. The original and provisional recovery refs
remain intact. This packet binds OS `b74d22eb`. The pending reviewed OS CI-only
successor needs the final graft and a scoped comparison before final review.

| Owner | SHA | Scope |
| --- | --- | --- |
| 1 | `805366e5` | Stable channel URL |
| 2 | `a8bab630` | Generated `nixpkgsStable` tuple at `66c57d83` |
| 3 | `bdf9fa2b` | Firewall reverse-path compatibility |
| 4 | `0dfb289f` | PHP session cleanup options |
| 5 | `4a86fa5a` | Generated OS staging pin `b74d22eb` |
| 6 | `0b6c13ce` | Proxy cache socket ownership |
| 7 | `4eef9c74` | Generated provider Services pin `14766f29` |

The `520534cf..4eef9c74` comparison is captured. Six paths differ, with
49 insertions and 25 deletions. The five non-lock files are identical to the
reviewed `d422615c` feature. There is one final lock update per pin role and
no obsolete pin or fixup commit. **NO MIGRATIONS.** Full-range diff, parse,
format and hooks passed. Existing option behavior and operator documentation
retain their scope. No documentation move or new rollout instruction is needed
for this replay.

Only three root roles differ from the current CONFIG master. The 16 other
root graphs, root edges and follows are preserved, including all incoming
`devWorkspace` dependencies. All direct lock labels remain reachable. OS
host follows stable at the exact `66c57d83` tuple. The directly pinned and
independent OS stable guest matches that tuple. CONFIG no longer imports the
OS retained source. Provider's nested ddb check and caller follows are exact.

Current exact 51 managed input-role mappings passed. Toplevel projections,
including the three named build targets and their rollback outputs, use the
normal confctl flake. The five focused firewall, Vinyl socket and PHP session
checks passed. The first bot IFD refusal was resolved with the same locally
valid, rooted fixed-output archive and NAR, using disabled jobs and cache.
`int.web` needs new `vpsfree-web` and generated config outputs with a small
2-derivation/25-cache-path plan. Remaining consumers are tracked separately.

The three-system dry plan has 1,060 local derivations and 1,152 cache paths.
Its host builder includes the deployed Nix package gated by hosted failure
`4q2612x4…`, customized QEMU, module joins/initrd and embedded squashfs. The
utilities and proxy exclude the Nix/QEMU/embedded edge. Configured caches miss
the exact gate, packaged Nix, QEMU and squashfs outputs. The shared systemd
narinfo is advertised by cache.nixos.org. No local remote builder is configured.
The isolated gate plans exact util-linux and functional tests plus 204 cache
paths. Lead released this two-derivation route separately. The three systems
still need final review and a build disposition. No CONFIG system was realized.

Raw current and historical scopes are recorded under CONFIG
`.gems/default-refresh-20261212/stable-66c/`. See `final-history.json`,
`system-plan.json`, `system-cost-edges.json`, `cost-cache-availability.json`,
`option-results.json` and `quick-results.json`. The final four-lane review
covers the clean resulting series, history, lock grafts, the production
builder and the input-specific verification limits.

## CONFIG final OS pin fold on 66c0b220

The accepted OS CI correction is the direct child `606b1612` of `b74d22eb`.
The two OS paths changed are `.github/workflows/rspec.yml` and
`nix/flake/dev-shells.nix`. The OS lock is byte-identical. CONFIG consumed
canonical `606b161262f37582f61c52b2ba318cd79f4a90d4` via its normal confctl OS
owner. Canonical guards matched OS staging `c421d5ec`, provider master
`b674907b` and feature `14766f29`, and CONFIG master `520534cf` and feature
`d422615c`. CONFIG remains clean at `66c0b220ac0bed00f818624c0de175612db7a774`
with tree `ed6eebcccd119f870d0ef7542b5816a2b8f5cee4`. The comparison is captured.
`backup/2026-12-12-config-4eef-before-os-606` retains the previous proof scope.

Owners 1–4 remain `805366e5`, `a8bab630`, `bdf9fa2b`, `0dfb289f`. The normal
generated OS owner is `9ef1a30d`, frontend owner `c95bc9e2` and unchanged
Services owner `66c0b220`. Normal hooks passed. The six paths and all five
non-lock file contents are unchanged from the prior review packet. The only
role delta from `4eef9c74` is the OS staging source identity. Its recursive
input graph, original ref and caller follows remain exact. The new OS NAR is
`sha256-AQa1RjufuFN9Y1F3uwNJ6SgJ+AqmhmVkTNrkTAIgDy4=`. The independent stable
guest and host both select `66c57d83`. Provider Services still selects
`14766f29` and its dedicated module check stays on ddb. The full series has
**NO MIGRATIONS**, no superseded pin owners and no extra cleanup commit.

All 51 exact-head managed role mappings passed. Forty-two select the new OS
revision, and nine keep the same prior inputs. The five focused firewall,
Vinyl and PHP options passed on this head. The earlier 48 successful system
projections remain source-bound to `4eef9c74`. Three were blocked by named
IFD inputs. The final affected output paths and plan are being recorded.

The locally admitted functional-test isolation passed 207 tests with eight
skips and zero failures. The same `main …:build` subtest which failed on the
hosted environment passed locally in 5.42 s. The exact test output
`7bczyls67637sh1h7ixaydz9n3daivaj-nix-functional-tests-2.35.6` is valid and
rooted with NAR `sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=`. This
covers the ordinary local daemon's test gate. The restored gate is an input
to the new three-system cost analysis. The hosted failure cause remains open.
The complete test log and authenticated build scope are retained with the
`4eef9c74` diagnostic evidence. The system build still needs final review
and cost release. No system output has been realized on either fresh CONFIG
head.

The source, role, owner and exact-head verification receipts are in CONFIG
`.gems/default-refresh-20261212/final-606/`.

On final `66c0b220`, the builder, `int.utils` and proxy toplevel and rollback
path projections passed. `int.web` and both WebUIs reached the same specific
missing IFD predecessors as on `4eef9c74`. The separate dry plan for those
outputs has three local derivations: the site web tree, its generated
config PHP, and the common provider source copy at `14766f29`. It has four
cache paths (536.5 KiB download, 2.4 MiB unpacked). The exact paths and
source recipes are in `final-606/ifd-dry-plan.json`. No prerequisite build
has run. These are the remaining consumer evaluation gaps.

The final three-system plan has 1,059 local derivations and 999 cache paths
(1.4 GiB download, 5.4 GiB unpacked). The rooted Nix functional output removes
its test drv from the local list. The builder still includes the packaged Nix
producer, customized QEMU and embedded filesystem assembly. Free space was
32.8 GB. The user-facing scope is the same three ordinary system builds and
rollback outputs. The current build cost and cache path limit need resolution
before realization.

#### Completed consumer checks and build sequence

All 51 final role mappings and the scoped evaluation evidence passed. Six
systems have fresh toplevel identities at `66c0b220`, including all three
build targets and the three previously blocked consumers. Forty-five other
successful toplevel projections remain attached to `4eef9c74`. The CONFIG
machine source files, stable/provider lock and all recursive role inputs match.
The OS source change is limited to the two CI-shell files. Final role mapping
and focused option checks cover the new pin. Earlier toplevel store paths
remain historical and are not claimed for `66c0b220`.

The three named IFD prerequisites built in 7.64 s. The actual build realized
only the released derivations and used 20 ordinary signed cache paths (78 MiB
compressed, 330.8 MiB unpacked) after permitted cache churn. Outputs were
validated and rooted in the CONFIG evidence directory. Website bytes match
its locked source plus the exact generated PHP config. Provider source bytes,
types, modes and symlinks match the filtered revision with only three revision
files and the expected ten first-line shebang rewrites. The three final exact
consumer calls returned zero with IFD on, jobs zero and substitution and remote
builders disabled. A wrapper bookkeeping exception occurred after the last
successful validation. The saved per-call outputs and exit receipts were
reconciled read-only. No consumer command was repeated.

Propose the ordinary two-container confctl batch first after favorable review
and release. Its saved closure union has 572 local derivations plus the common
rollback, with neither custom QEMU nor the hosted-failure Nix edge. Use at most
two local jobs and eight cores, validate both deployable paths and the rollback,
and keep the normal generation roots. The builder alone has 633 planned local
derivations. The preceding systems share 147, leaving 486 incremental local
paths if those outputs remain available. This is a closure estimate, not a
fresh post-build schedule guarantee. The builder still includes packaged Nix,
custom QEMU and embedded squashfs. The exact already passing Nix test output
remains rooted. Substituted prerequisites may be refreshed through the normal
trusted caches. The builder has no configured alternative remote executor.
Recheck live space and the bounded scheduled producers before the builder
batch. Retain at least 16 GiB disk and 12 GiB available RAM, preserve rollback
roots and stop for unexpected local kernel, compiler or other product work.
No global cleanup, standalone image build, activation or deployment is part
of this plan.

Final raw receipts are `final-consumer-evidence.json`, `ifd-source-proof.json`,
`system-split-cost.json` and `system-plan.json` in `final-606/`. This is the
committed source and quick-check handoff for independent general,
architecture/repetition, scope/proportionality and risk/compatibility review.
System realization and feature publication remain pending.


### CONFIG Vinyl Cache routing wording follow-up

The standalone catalog reviewer `/root/provider_final_review` (Sol 6.2,
xhigh, read-only) found one Advisory and zero Important or Blocking
findings on `520534cf..66c0b220`. The same reviewer closed the Advisory
with zero findings on `520534cf..c13c4d03`. Lead accepted both outcomes. The Advisory concerned
the current API/auth routing prose in two existing operational guides.
The candidate for the focused follow-up is `520534cf45f4997c3fbc6471cbed64c62c502378..c13c4d0345efc887df7c59ddab43343b1ca10c33`,
tree `9fd2a75f0ab6ffc018109e40d72c07cd04a2c9ec`. The workspace
comparison has been captured for that range. The first review and its
source scope remain recorded above; the old head is also kept in
`backup/2026-12-12-config-66c0-before-vinyl-doc-advisory`.

- The [PHP WebUI OAuth logging guide](../../worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsfree-cz-configuration/docs/operations/oauth-client-log-protection.md)
  and the [API documentation OAuth guide](../../worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsfree-cz-configuration/docs/operations/vpsadmin-documentation-oauth.md)
  now call the live nginx → Vinyl Cache → HAProxy hop by its current
  name. Both guides are reusable operations references. Provider
  `14766f29:nixos/modules/vpsadmin/varnish.nix:106` sets the 60-second
  metrics TTL. CONFIG's `frontend.nix:184–246` and the saved proxy
  option result confirm the cache socket and backend routes. The two
  edits preserve the collector and privacy boundary, historical
  wording, rollback instructions, and the `/run/varnish` interface.
- The seven owners in order are `805366e5`, `a8bab630`, `bdf9fa2b`,
  `0dfb289f`, `9ef1a30d`, `312981c9` and `c13c4d03`. The first five
  are unchanged. The frontend/socket owner contains the docs correction.
  Its prior patch outside the guides, message, author and author date
  match. The replayed Services owner has the original patch, message,
  author and author date. The complete series now has eight paths
  and no superseded or duplicate pin owners. **NO MIGRATIONS.**
- Normal Overcommit commit and message hooks ran at amendment, and
  `overcommit --run --diff HEAD^` passed for both revised owners.
  The committed range passes `git diff --check`. The entire final
  tree delta from `66c0b220` consists of the two guide texts.
  `flake.lock` SHA256 is
  `78074a5b24d2de3cdd289d642149d6d0a9639e69f51098d8d17440e589844b9c`.
  Complete machine configuration and lock bytes match, including
  stable `66c57d83`, OS `606b1612` and Services `14766f29`.
  This carries forward the 51 consumer and option results in their
  original scope. Toplevel paths from the earlier head remain attributed
  to that head because CONFIG revision metadata can affect new outputs.
  Final-head container output paths will be verified through the normal build.
- The affected documentation and series scope follow-up compared
  `66c0b220..c13c4d03` and the existing owner inside `520534cf..c13c4d03`.
  The initial series risk classification and unaffected lanes retain
  their scope.

Lead released the two-container build after the follow-up, and the builder
next if fresh cost and resources permit. The builder release admits host-only
QEMU, packaged Nix, the embedded OS/squashfs and cached binary toolchain paths.
Use the retained declared CONFIG Ruby/Bundler environment and confirm
the clean head/tree/lock, normal builder/cache settings and exact two-host
expansion with `confctl ls -H -o name 'cz.vpsfree/containers/{int.utils,prg/proxy}'`.
The ordinary build command is

```sh
confctl build --yes --max-jobs 2 --cores 8 'cz.vpsfree/containers/{int.utils,prg/proxy}'
```

Preparation observed 29.4 GiB free under `/nix/store` and 62.5 GiB
available RAM. Recheck at launch and preserve 16 GiB disk and 12 GiB RAM
throughout. The earlier exact container closure measured 572 local
derivations plus the common rollback budget, with neither custom QEMU
nor the builder's exact Nix functional gate. Treat this as a planning
estimate. Keep normal generation and rollback roots, verify both output
paths, their committed source and recursive input bindings, and capture
the build result. Stop for unexpected kernel/toolchain or other system
work, unsafe resource pressure or a real failure. Builder realization has a separate live cost guard.

Raw comparison, seven-owner history, normal hook logs and the advisory
diff are in CONFIG `.gems/default-refresh-20261212/vinyl-doc-advisory/`.
`receipt.json` SHA256 is
`955d0cf0ec75cdfad4adc23ccbc974b3c0d45fd9d738d97bf51eb8482b2b9668`.

The two-container confctl command exited 0 in 556.3 seconds on `c13c4d03`.
It announced 568 local builds and 542 cache fetches. Both system outputs and
the shared rollback are valid and rooted in their normal confctl generations.
Generation source NARs match the exact lock. The minimum free store space was
26.3 GiB and minimum available RAM 58.5 GiB. See
`vinyl-doc-advisory/containers/verified.json` and `nar-bindings.json`.

### CONFIG verified builds and feature publication

The clean source `c13c4d0345efc887df7c59ddab43343b1ca10c33`, tree
`9fd2a75f0ab6ffc018109e40d72c07cd04a2c9ec`, passed the two ordinary confctl
builds with two jobs and eight cores. The builder took 2,067.1 seconds and
announced 488 local derivations and 574 cache fetches. Its planned QEMU,
packaged Nix and embedded OS/squashfs outputs succeeded. The build had no
out-of-scope local derivation. Minimum disk and RAM were 16.63 GiB and
54.99 GiB for the builder. Both batches exited 0 and joined.

| Generation | Verified store output |
| --- | --- |
| `cz.vpsfree/containers/int.utils` | `/nix/store/92jbddnpvmmdr4j63ns5gdkcl7i21yv4-nixos-system-utils-26.11.20261211.66c57d8` |
| `cz.vpsfree/containers/prg/proxy` | `/nix/store/m1xrxjs67indi8linvfqfc7jyk19293r-nixos-system-proxy-26.11.20261211.66c57d8` |
| `cz.vpsfree/machines/build` | `/nix/store/61v6azwa6hlfgh5w846naz3a7m9mwrc4-nixos-system-build-26.11.20261211.66c57d8` |
| Shared rollback | `/nix/store/vc6g828iqqpw6v3w5hxrvcfnr3zj29fv-auto-rollback.rb` |

All four outputs are valid and held by the normal confctl generations.
Generation input revisions and source NARs match the pinned stable, OS and
provider roles. `final-generations.json` records the generation bindings
and build receipt hashes. Its SHA256 is
`41fc1d48d640f48e0979c4c76bb2363a52dfed7834793271a56a47537a959eaa`.

Canonical SSH confirmed master `520534cf45f4997c3fbc6471cbed64c62c502378`
and feature lease `d422615ccdeda822e74e9f1a18d529b37d73e704` before the
feature-only push. Push exited 0 and canonical SSH verified exact feature
`c13c4d0345efc887df7c59ddab43343b1ca10c33` and the same master at
19:50:48 UTC. The published commit has one scheduled/manual workflow,
Daily update. The exact branch and commit run query returned an empty list.
The reviewed seven-owner, eight-path series has **NO MIGRATIONS**.
The configuration is built and published on the feature branch.

Publication receipt SHA256
`7fb45187cb39b1a931d0462c05464d179e8608ba7d75495c6da567be11ac02ef`.
Build, plan, source and publication receipts are under CONFIG
`.gems/default-refresh-20261212/vinyl-doc-advisory/`.


### vpsAdmin master fast-forward to 14766f29

The user's “All three repositories” approval authorized this verified
vpsAdmin integration. The captured range has four owners, 18 changed paths
and **NO MIGRATIONS**. All seven hosted workflows passed on the exact feature
revision before integration.

Canonical SSH confirmed `master` at
`b674907bd507459a6cca4f549226237a95cb3609` and the registered feature at
`14766f2927f775396f4b3d9de629325e5dda8e25`. The clean temporary worktree
fast-forwarded with `git merge --ff-only`; its actual post-merge hook
exited zero. Ordinary SSH push to master and the pre-push hook both exited
zero. Canonical SSH verified master and the preserved feature at
`14766f2927f775396f4b3d9de629325e5dda8e25`, tree
`4028b9ea96467b90af0697b56998de269ae71881`. Claim
`60597c00-3e5a-4637-afad-0dede47e761d` was verified released at 21:09:02 UTC.
The temporary worktree was removed after release.

The first attempt stopped before claim creation when the provider Ruby
environment leaked into the coordination client. Coordination then used its
original environment, while merge and push ran with the verified provider
hook environment. The exact receipt is in provider
`.gems/default-refresh-20261212/integration-14766/integration.json`, SHA256
`28a9af743d35485bc0aa9cf746060032b632406d4371d6bca1e68a51876c3472`.
CONFIG integration awaits the OS staging proof.


### CONFIG master fast-forward to c13c4d03

Under the user's “All three repositories” approval, canonical SSH first
confirmed the exact integrated pins OS staging `606b1612` and provider
master `14766f29`. All three built system outputs and the shared rollback
remained valid. The captured CONFIG comparison contains seven owners, eight
paths and **NO MIGRATIONS**.

The CONFIG-only claim `17bf4edf-88e8-441e-b985-07a35795d029` covered the fresh
canonical master and feature guards, then the ordinary `git merge --ff-only`
and non-force SSH push to master. The actual post-merge and pre-push hooks
both exited zero. Canonical SSH verified master and the preserved feature
at `c13c4d0345efc887df7c59ddab43343b1ca10c33`, tree
`9fd2a75f0ab6ffc018109e40d72c07cd04a2c9ec`, at 22:03:43.606 UTC on
12 December 2026. Previous master was
`520534cf45f4997c3fbc6471cbed64c62c502378`. Claim status verified released
by 22:03:46.575 UTC. The clean temporary worktree was removed after release.

The initial checkout hook had failed Ruby dependency loading. It passed in
the declared CONFIG environment before the claim. The first dependency
guard ended before claim creation while OS staging still pointed to
`c421d5ec`. The successful attempt used the same prepared target and
unchanged source after the verified OS integration.

Receipt `.gems/default-refresh-20261212/integration-c13/integration.json`
in the CONFIG feature worktree, SHA256
`0256dc376c414bff1255dddcdfd7120be88ff0c5a1fbe7ae9b8e11d4396da8b2`.
