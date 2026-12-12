# Communication follow-up independent review — 2026-12-10

**Important R1 — Receipt lookup now requires a ready live authority.**
`portal/internal/communication/native.go:216`, introduced in `f0db24ac`, calls
`CurrentLeadThread` before attempting reconciliation. That helper uses
`teamruntime.ResolveReadyConversation` (`native.go:105`), which loads the live
runtime authority and requires its state to be ready through
`session.RuntimeAuthority.ResolveCodexBinding`. This is appropriate for caller
authorization and new delivery, but it prevents passive receipt recovery when a
provider-bound recipient's authority is absent or no longer ready, even if its
committed route and sealed receipt lineage remain valid. A delivery accepted
before a lost reply can therefore remain `submitting` indefinitely after that
runtime is retired/archived, without ever asking the managed client for the
existing receipt. The dispatch path deliberately reconciles captured submissions
before current grant/readiness checks; the new resolver defeats that separation.

Use the existing passive committed-history resolution for `Reconcile`, preserving
the original ID, envelope/options and the managed client's lineage proof. Keep
ready/current authority checks on new submission, current-caller admission and
any possible resubmission. Add a focused bound-recipient regression in which
saved submission reconciliation can confirm its original receipt after live
authority removal, with no new send. This is a source-inspection finding; no live
operation or additional reproduction was run. Fix R1 or record an explicit
accepted decision before proceeding under the mandatory-review policy.

No Blocking finding and no other Important finding. The observations below do
not waive R1.

**Review scope and settings.** Independently reviewed all four lanes: general,
architecture/repetition, scope/proportionality and risk/compatibility. Read the
communication packet, investigation, expanded plan/design, current state,
mandatory-review skill and every lane reference. Reused the applicable unchanged
workspace/repository AGENTS, project/interface, Git/history, lifecycle/package,
verification, deployment, documentation and performance guidance already read in
this review thread. No source was changed, long check run, live message sent,
provider switch triggered, deployment performed or subagent launched.

Same independent reviewer as `review.md`, native thread
`01a25f40-b121-77e1-bee3-b2909a183a95`. The latest native turn context again confirms
`gpt-6.1-sol`, `xhigh`, approval `never`, sandbox `danger-full-access`, matching the
retained requested settings. The installed catalog identity and fallback reason
remain those recorded in the earlier report.

**Complete histories and pins.** Checked complete base-to-head lists and final
diffs for the following ranges; bases are verified merge bases. The first four
runtime commits remain unchanged ancestors of this communication commit, so their
unaffected prior review conclusions are retained.

| Repository | Base | Reviewed head | Complete feature history |
| --- | --- | --- | --- |
| dev-workspace | `c014e003e6b0d91dd812ea8b65bfc9dee91d7205` | `f0db24ac7c0abd9733232ef5e5f7087092e70049` | `f940930b`, `82144e0e`, `4f400680`, `e06f9fee`, `f0db24ac` |
| workspace | `117ffdd37f4556ceb68a7c898e8ed92f873148e6` | `f47554a3eabddb1983a4ce2f81210a01b7efa9ca` | One consolidated runtime selection |
| vpsfree-cz-configuration | `1c645670ee6cde8a3d2d6916192b62195c1cd6fa` | `655db5976bdb446c2acad73961738d66083babc3` | One generated consolidated channel selection |

No obsolete committed approach, superseded fixup or redundant intermediate pin
remains. Each consumer independently changes its runtime selection once, to the
same revision and NAR hash. Earlier deployed consumer pins are correctly retained
as rollout evidence rather than repeated update commits. Extension selection,
sibling dependencies and follows paths are preserved. No migrations or persistent
format changes. The live-package policy changes from 3 to 4; reporting policy
remains 4 and native version remains 0.174.0. All three inspected worktrees are
clean and all final ranges pass `git diff --check`. The two shared-master initial
tracking commits below the workspace functional base retain the disposition in
the original report.

**Architecture, scope and authorization.** Apart from R1, the repair fits the
existing owning components. Stable communication endpoints/grants retain the
original root and directory incarnation, while readiness and new delivery resolve
the current lead through teamruntime. No grant or permission transfer is added.
Current native callers are resolved before invoking the selected CLI, and their
actual thread identity is retained separately from stable scope. Mutation callbacks
recheck it under the existing sorted session locks. The optional HTTP header adds
a caller-scope check to the existing operator/browser authorization; it is not an
authentication mechanism. Former lead/member callers are rejected. Pi forwarding
preserves exact request and approval data and keeps its existing authority checks.
Managed receipt/original-submission proof takes precedence over the embedded SDK
single-thread proof; unresolved ancestor reservations remain lookup-only.

The 18-file communication delta is mostly supporting tests and four existing
documentation pages. Its routing, diagnostics, caller proof and helper contract
form one deployable repair: leaving the compiled helper unchanged would retain
the caller defect. No speculative framework, alternate UI or new polling worker
was introduced. Ready checks add binding-state resolution while retaining one
metadata and one activity request; actual permission holds perform neither.
Receipt lineage scans remain outside readiness.

**Helper cutover and compatibility.** `livePackageSwitchPolicy: 4` uses the
existing exact-policy boundary to force replacement of the compiled helper.
The inspected frozen policy-2/policy-3 source test verifies selection of the
source-owned maintenance path, unchanged reporting-4 registration readability,
launch-marker preservation before activation, and refusal to count an old launch
as current. The same-policy live-preservation check passes. This establishes
admission/routing, not completed production cutover. Ordinary managed maintenance,
its retained operation/recovery, actual native launch-package identity and serving
helper verification remain necessary deployment acceptance. There is no reason to
rewrite markers, permissions, grants or messages.

**Documentation placement and preservation.** README reaches the communication
reference, which links the supported upgrade/recovery guide; README also links
workspace updates and the portal reference. Stable grants/current routing and
hold behavior belong in `docs/session-communication.md`; policy-3-to-4 helper
replacement and forward recovery belong in `docs/session-communication-upgrade.md`
and the existing runtime update owner. The portal/update pages provide matching
contract pointers. No pages, anchors or supported predecessor recovery were
removed. Existing original-tuple, uncertain-send, Pi and authorization restrictions
remain present. Current product guidance is independent of rollout state; exact
incident and rollout evidence stays in this initiative. R1 is an implementation
gap against the retained passive receipt contract, not a reason to weaken it.
At inspection, `state.md` still ended with an obsolete reporting-policy-5 draft
and implementation-in-progress statement; reconcile that tracking summary at the
next checkpoint with the final design/source/packet's live policy 4.

**Evidence and remaining acceptance.** Inspected passing logs for the complete
communication package (19.678 s), current-route and managed web/receipt checks,
CLI/MCP and contract checks (4.730/0.206 s), final header/proof tests (0.179 s), and
two frozen-source/same-policy Ruby tests (58 assertions). The earlier CLI fixture
compile error is followed by a passing corrected run; it is not counted as a pass.
The new tests cover current-child queued delivery, genuine hold followed by
permission, same-ID retry, original tuple retention, caller/member rejection,
forwarded proof and managed-lineage selection. They do not cover R1's loss of live
authority before receipt recovery. No redundant suite was rerun for review.
After R1 disposition, final packaged checks/build/CI and actual managed helper
cutover, health/naming/conversation continuity and read-only verification of the
two original messages remain delivery acceptance. Review supplies no merge or
lifecycle approval.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-portal-session-status/


## Lead remediation of R1

Reconcile now uses the existing ResolveHistoryConversation for the stable lead
origin. CurrentLeadThread remains on readiness, send and positive resubmission.
The focused fixture contains real sealed provider lineage and checks stopped and
archived recipients with absent live authority: receipt lookup reaches the current
lineage, confirms the original native receipt and performs no send; readiness
remains held. Native tests pass0.380s (communication-review-fix.log).
The first archived fixture lacked required finalized tracking and was corrected.
This implements the requested narrow fix without a new contract or design; the
lead verified it under mandatory-review step9. No review rerun is required.
Final runtime575fb391 replaces only the unmerged communication commit; first four
runtime commits remain unchanged. Consumer pins are regenerated and consolidated
again. The obsolete reporting-policy-5 tracking draft has been corrected.

Final verification correction: runtime57aebea9033e3dd683e9563e57801ff4593c814a
adds the requested activity thread identity to the preexisting CLI integration
fixture. CI exposed this missing fixture field; focused roundtrip passes0.562s.
This changes no production code or accepted contract. Final consumers are
workspace2dddf8739b043d944dd139b90d60b33cf68d02bd and
configuration61b29b4bc237ffc694d9de4de9197be077accbd6; each remains one mechanical
pin commit, with final locks checked. Original review remains attributed above.
