# Shared TUI repair final review

User reported screenshot regressions in confctl build: blank top/header, bare
ellipsis log, RFC3339 nanoseconds, opaque @task/stream labels, unreadable combined
bar, rapid flicker and raw Nix transcript after Ctrl+C. Also required executed
commands before first output. Accepted shared repair: horizontal separators only,
clean serial output/readable concurrent labels, Building/Fetching/Total current
invocation activity, human local time, usable path. Final retention decision is
CURRENT success deletion/failure+cancel retention, no cleanup subsystem.

Session2026-10-17-confctl-rust-rewrite-plan, plan/state/design in this directory;
design.md18761 accepted execution,18945 plain-copy compatibility correction.
Owning product worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-confctl-rust-rewrite-plan/confctl-product-independent;
branch2026-10-17-confctl-rust-rewrite-plan-product. Screenshot input stays outsideVC
at portal uploads path supplied in user conversation.

Affected exact09e248e791186b2e8b0123bee5fbb007adcc0261→
7ddec97c9c71c342139dd4939494cca89a9c144d/treeed496f5cc51ac24db29f6079b57439aa49a7825d.
One coherent20path/+2238/-768 commit: shared event+consumer+producer boundary and
supporting tests/docs are inseparable; no broken intermediate producer interface.
Normal-hooks commit0/native25686; stagedtree equals actual; all20 hashes/modes
unchanged throughhooks, cleanindex/worktree, everyref exceptownfeature unchanged.
Fullseries basecc40679d267165aecfa569128438bb55fe910268→final64. Reuse prior accepted
complete63 review/inventory and exact narrow correction/reconstruction records
in branch-history-final63-addendum.md / review-sdk-ports.md, preserving their
actual identities; owner3 now appends exact64 inventory. First63 exact09e,protected
first39/genuine448/first61 retained. Explicit later user TUI direction intentionally
supersedes protected4/7 UI presentation, no rewrite of supported consumedprefix.
Published09e and site76f/provider09e were user-tested; remain prior-source evidence
and recovery lineage, not newhead qualification. No new migration/dependency/
generated stream/DB/state/helper/Nix recipe/toolchain/lock change. No production
release/deploy claim; outside historical consumption unknown.

Implementation: ActivityOutput goes only to bounded sanitized live tail, plain
bytes retain stream; required Output/reports/pager/SSH/diagnostics retain delivery.
PlainOutput preserves exact preexisting derived stdout copy lines without live
duplicates. Existing processcaptures/logs/typed failure ownership/join policy stay.
CommandStarting acknowledged before attemptedspawn/childrelay and cancellation
recheck, explicit private new_presented optin only application/focusedfixtures;
new captureonly contract unchanged. Safe caller-supplied display_command or safe
description with omittedargs; audited Nix strings redact expressions/URLs/legacy
values and never dump genericargv/env/stdin. No phantomtask0 lifecycle.
BuildProgress has observedstart building/fetching counters resetperattempt, Total
sum unknownunlessbothtotalsknown, tasksuccess remains native+publication owned.
Normal-screen RelativePainter keeps priorBuffer/changedrows/batchedwriteflush,
identicalframe no writeflush,100ms coalescing/wholesecondelapsed, actualheight,
horizontalLiveview/noverticals, wrappedFull-log/relativepaths/escapecontrols.
Conditional attribution persists overlap/interleaved metadata, no labels merely
from pending/retainedserial IDs or commandannouncements. App live failures concise
sanitizedlocators/context; raw evidence retained, plain formatting unchanged.
No new dependency/inputreader/alternatebuffer/rawmode/framework/processsupervision.

Owning docs terminal-and-output.md updated directly by root under user-facing
writing skill; records currentbehavior, truthful activity, safe commanddisplay,
plain/live paths, incremental painter and verification limits. No rollout receipts
in projectdocs. Scope includes shared build via deploy/status, concurrent copy/
SSH/health/GC/status/runtime probes through existing events. Existing site76f stays
unchanged pending finalqualifiedpublished pin; no host operation in this unit.

Completed quick evidence (read statuses/logs, do not rerun tests during review):
- .cache/tui-quick-1: overall101 FAILED at terminal29/1 labelphaseassertion. Prior12
  gates passed fmt/check/alltargetsfeatures/strictClippy0, process54,nix13,build5,
  appbuild13,rollback5,SSH8,inputmutation23,changes11,presentation50.
- Owner0 fixed fixture120ms paintassumption with explicit outerPTYobservedbothlabels
  acknowledgement before innerphaseend, retained assertions+boundedfailureexcerpt.
  .cache/tui-quick-2 native11002/0: terminal30,diagboundary13,diagnostic8,app6 pass.
- Root sourceacceptance found copyderivedPlainstdout inadvertently removed by
  livefix; architect18945+ownerfix restores exact bytes/order/newline/EOF. No new
  blanket diagnostic policy. .cache/tui-quick-3 native29540/0: fmt/check/strictClippy,
  nixprogress3,exactcopy1,presentation52,rollback5 pass; overlapnotuniquetotal.
- .cache/tui-representative-fixture-1 native56142/0: existingfull_log test1/0/466
  filtered +cachedalltargetfeaturecheck/Clippy0 afterfixture-onlyscenarioaddition.
  Actualframe-80x24.txt/frame-120x24.txt root-read, safe$command/logactivity/known
  2of5+3of8=5of13 bars/longpath/humanheader/serialnoprefix. Originalunknown/reset
  assertions retained. Actualterminaltraces prove mechanics, no everyemulator
  subjectiveclaim. Allcheckhandlesclosed, no activeobserver. No default/package/
  installed/livehost/VM result atnewhead yet.

HIGH risk due terminal ownership/cancellation, secret commanddisplay and failure
evidence despite visualgoal. All4 lanes: general,architecture/repetition,scope/
proportionality,risk/compatibility. Reviewer0 saved Sol/xhigh/read_only/roster34
ready/independent verified, no override/nested reviewers. Review committed final
source+completehistory/inventory, evidence/actualconsumer boundaries, findings
ordered with exactsource/lanes. Reuse unaffected accepted63 rather than ceremonial
reread; explicit finalhistory/consolidation/migration conclusion required.
No tests/eval/build/network/store/host/site/Git mutation by reviewer. Root owns
reconciliation; no readiness/defaultmerge/deploy/lifecycle permission from review.

## Interim findings at immutable7ddec97

Reviewer0 Important R1 (general/risk): RelativePainter fresh/reanchored panel
clears current line after required or foreground output without trailing LF.
Required Output such as SSH printf hello can therefore be visibly erased by the
next timed/final paint. Preserve unfinished required/foreign output at reanchor
without unconditional blank top; add no-LF/handoff regression.

Reviewer0 Important R2 (general/acceptance): later CommandStarting acknowledged
before spawn but only first announcement paints immediately. A later fast output
chunk can push its command out of visible tail before100ms paint; command never
appears. Retain unpresented announcement until shown or bounded equivalent,
without repainting per activity chunk. Current first/quiet test insufficient.
Review continues immutable7ddec; no uncommitted correction approval requested.
Root requires both corrections before long qualification, owner0 assigned.

R1 consumer correction from reviewer: noninteractive SSH aggregates add finalLF
and separator, so printf hello there is NOT a reproduction. Actual unchanged
boundaries include arbitrary pager report chunks (pager.rs135–143), native Git
history stderr (input_mutation/message.rs75–83) and foreground interactive SSH
output ending midline. The painter defect is source-established at those boundaries;
no executed reproduction or escaped-child claim. Preserve original interim and
this correction separately; fix/tests must use actual boundary, not invalid SSH
aggregate example.


## Final independent review and remediation ownership

Reviewer0 completed all four lanes at immutable7ddec97/treeed496, saved
Sol/xhigh/read_only, verified roster34/thread01a14bb2-fba8-7a02-877a-0f6be1ba69b2.
Three Important findings, no Blocking or separate Advisory findings. R1/R2 above
remain, with the explicit consumer correction retained. R3 (general+risk/test
ownership) is the unbounded release-eval fake-Nix wait in app/build_tests.rs:
watchdog kills/waits only the outer app, potentially leaving the independent
native process group waiting after a missing announcement. Correct watchdog
lines510–516 supersede the interim519–525 citation. No reviewer reproduction ran.

Root accepts all three findings for correction before long qualification.
Implementer0 owns R1/R2 renderer/model/presentation/PTY fixes; implementer1 owns R3
inside the existing app build fixture. Both must freeze before one affected
quick batch. Narrow remedies use mandatory-review step9 focused inspection and
checks; a changed design/public boundary invokes step10 affected lanes. Do not
claim the reviewer inspected later dirty fixes or reuse old-head qualification.

Independent complete64 conclusion: all64 ordered commits and parents matched;
first63 exact09e, first61 exact60fb, protected39 and genuine fifth448 retained.
Full diff773 entries (+108067/-12789), 777 touched/unpaired paths. Existing
inventory33941B/SHA256c78eaf29f03095516c1ad9f463ab2a42c064d859a7eb25f82cc5d9708df52560
matched, including original25081B prefix. No obsolete unapplied renderer/fixup
history or redundant dependency/generated update stream remains. Owner64 is the
later user-requested presentation change after supported09e consumption; fixes
belong in64. No database migrations or new persisted/helper/pin/toolchain
migration. Existing Ruby-to-Rust adoption/paired rollback and one-writer contracts
remain; production deployment unreported and outside consumption unknown.

Architecture and proportionality lanes had no additional findings. Reviewer
confirmed the intended producer/consumer ownership, plain-copy byte restoration,
raw capture/log separation and safe display boundary. Existing quick1 failure
remains failed, later focused passes remain separately attributed. No new-head
default/package/installed/CI/visible-demo/VM/host result is claimed.


Remediation source inspection: R1 tracks the last successfully replayed byte and
conditionally emits LF at a fresh anchor; foreign ownership conservatively marks
a possible partial line. R2 uses existing pre-spawn acknowledgement as bounded
paint admission, rechecks parking after the 100ms slot, and uses the existing
required spool for parked/tiny announcements. R3 bounds the fake wait and adds a
fixture-local cleanup guard with expiry and unwind checks. Root inspected all
six correction paths; these are direct step9 remedies, with no public expansion.
Quick4 passed fmt but failed compilation101 on a missing Write import in the
new PTY regression. Owner0 repaired only that import/ownfilefmt; remaining gates
were unrun. Owner1 owns the fresh affected continuation, preserving quick4.


Root step9 disposition: all three Important findings are resolved. Root read the
full six-path correction and verified quick5 raw status/result summaries: fmt,
locked all-target/all-feature check and strictClippy0; quiet-startup3,
presentation58, terminal30, diagnostic-boundary13, diagnostic8 and app6 passed.
The expiry and caught-unwind fixture paths verify native/app absence. The actual
PTY path covers required and foreign no-LF anchors plus a later command followed
by a 128-line burst. Plain/output-fault/input ownership checks pass unchanged.
Quick4 remains compile101; the missing Write import was repaired before quick5.
No new design/public boundary was introduced, so step10 rerun is not required.
Root released normal-hook amendment of owner64 only, retaining reviewed7ddec
separately and first63 intact. Exact final amended identity is pending.


Final corrected owner64:097d10dbb396bf6d9459b56f4aac96f8ceba4c55,
tree1600f436f1a78e98b96c8d4ee9fe6bb97494b6e7, parent exact09e. Normal-hook
amend0, clean; all20 source bytes/types/modes unchanged through hooks. Original
reviewed7ddec remains at preserve/2026-10-17-confctl-rust-rewrite-plan-7ddec-before-tui-review-fixes.
Correction is exactly six paths +625/-58; final owner64 twenty paths +2812/-775.
Receipt .cache/tui-amend-1/receipt.json SHA256
6ea7f5ad83d134bdb22349f4047b7bb298a59389b66d923f3f349aaee74d6abd.
Root independently read finalhead/tree/parent/status/diffcheck and receipt.
The independent report remains7ddec; root accepted direct step9 corrections at
097d without claiming reviewer inspected them. Long qualification2 is now
released for exact097d, no publication/default/deploy/lifecycle permission added.
