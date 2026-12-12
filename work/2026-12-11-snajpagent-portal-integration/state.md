---
lifecycle: active
---

# 2026-12-11-snajpagent-portal-integration

## Phase

- [x] Scope the implementation-plan request.
- [x] Establish pinned upstream and portal evidence.
- [x] Complete the [implementation and verification brief](design.md).
- [x] Add per-session cgroup and mount namespace, scratch accounting, and the
  exclusion of Pi-specific implementation work.
- [x] Scope subscription enrollment to one CLI sign-in per workspace and shared
  worker credentials. Defer browser sign-in UI.
- [x] Include CLI attachment to the same managed session in full delivery,
  including exclusive control handoff and a shared transcript.
- [x] Finalize the feasibility checkpoints, implementation packages and full
  acceptance scenarios.
- [x] Prove isolated host resources and the managed owner with dual access.
- [x] Prove provider transport and fallback with fixtures, plus live codex-lb.
- [x] Verify managed subscription enrollment, catalog and live acceptance of
  Daybreak during an ordinary availability fallback.
- [x] Prove tracked New, cold history during classic CLI attachment and exact
  drain in the pinned disposable installed candidate.
- [x] Prove installed managed CLI input, control handoff, cold Web history
  and reacquisition by the original owner in the disposable guest.
- [x] Build the dual-qualified app and prove the first two protected rows
  under Nix sandboxing.
- [x] Inventory the existing native patches and establish the consumer
  checks for startup and primary selection.
- [x] Verify conditional input and receipt recovery with the native
  startup revision and the Go client. Publish the exact fixture source.
- [x] Verify the disabled New form, first real activation, restored
  services and authenticated HTTPS in the disposable guest.
- [ ] Justify every snajpagent patch for upstream, remove portal-specific
  requirements from the native code and verify the resulting consumer.
- [ ] Serve the protected session page with actions off, then connect
  the existing New form and verify a single issued input in a guest.
- [ ] Implement native capabilities and portal workflows.
- [ ] Complete independent review, candidate verification, and rollout
  acceptance.

## Current checkpoint

### Current work

The [published portal](https://github.com/aither64/dev-workspace/commit/56f75aa88ecddd70d99df4d8d319581e2fcf4e72)
includes the reviewed New workflow and bounded host startup check. The [disposable HTTPS test](#combined-new-form)
with native `16605a93` passed the first real switch and reopened HTTPS.
The latest guest confirmed one accepted submission. Creation paused
at `host-issued` before the portal recorded a supervisor or initial
input. Owner 1 reproduced that pause on a delayed host start.
The guest lacks proof of the exact cause. Independent review cleared
one passive check on an exact Starting reply and the catalog fixture
correction. Owner 4 is preparing one fresh guest with the updated
app and observer together.
The combined [native build](#upstream-source-and-adoption)
passed both profiles, including the original failed legacy query. The
test fixes cleared review and the scoped static link check passed.
The full native suite on `1bad7b3d` stopped after 1,802 s at the
resumed pane's second save. A trace confirmed the save succeeded.
The test now waits for attachment before saving again. Owner 0
resumed on `c5197ef7`. The terminal and channel recipes passed.
Two portability errors in the unchanged upload fixture stopped
this run. Independent review cleared the Linux fixture fix. Owner 0
resumed verification at the upload test on `9cdc67da`.
Upload and download passed. Three Mosh cases tried to resolve the
fixture hostname through real OpenSSH. Resolution failed.
All five corrected cases passed with the local recorder and numeric
loopback. Review cleared the correction for one continuation starting
at the remote terminal test.

The [shared retry](#live-send-and-passive-retry) and the shared goal
directory passed CI on their development branch. A private adapter
read 68 goals in two pages from one native owner and cleared review.
The shared Goals GET and explicit provider selection passed CI on
`93424543`. The private adapter pair exposed a missing permission
check at HTTP publication. The unmounted Web correction passed focused
checks. Review held it for unread requests and incomplete response
framing. History and Send share these limits. Keep these paths off
outside fixtures until the HTTP checks pass.
Owner 3 verified both Stop recovery cases across two processes on the
same native owner. Review found a cleanup issue in paired New admission.
The correction passed both normal and race tests.
Protected paging passed review. I accepted the [Resources correction](#on-demand-resource-observation)
and the [combined storage and declaration checks](#paired-delivery-provisioning).
Private Send passed the browser, handler and native checks separately.
Review cleared the fixes for two refusals and a stalled browser wait.
The private Goals dialog passed review and browser checks after
owner 5 fixed field withdrawal while the list remains available.
The private streaming producer now rejects conflicting provider context.
The correction for new input after cancellation passed focused checks
and review.
The live viewer passed interactive refresh, write failure, exit and
observer tests. Its revised locking is under independent review.
The passive host check for archive cleared review with one advisory.
The offline provisioner and package verifier cleared review separately. Cold startup passed focused checks after two review fixes.
Keep creation, Send and previews off outside fixtures.
The [provider brief](design.md#exact-idle-selection-of-the-primary-provider-model-and-effort)
keeps explicit CLI and portal changes on one owner. A change of profile
currently ends coverage for later protected history. The first implementation
must preserve that coverage across two fixed profiles, including two
switches back to the original profile before the next input. Subscription
refresh and availability fallback need separate evidence on the same option.
Keep app, proof and guest outputs under
`gcroots/first-protected-new-95b5a17a-16605a93.TYsi5J6B` on aitherdev
through verification and diagnosis. Earlier pilot roots remain separate.

The [native feature](https://github.com/vpsfreecz/snajpagent/commit/16605a93171590b6073acfd497790bc92e3c49be)
advanced six commits from `2e8be2b1` to `16605a93` on December 12.
The [private Go pair](#installed-cli-and-the-protected-session-page)
at `174990e1` recovered the original receipt without resending and
preserved the journal and draft after a competing CLI turn.
The [combined New form](#combined-new-form) now passes the mounted
and shipped HTTP checks, including Retry. Review cleared the partial
Ready write and address suppression on `94f2f9b4`, then confirmation
during a competing model lookup on `23c35556`. The HTTPS guest
now requires the address to remain private until Ready. Creation stays
off outside the fixture. The native pager and Go reader passed their
[first pairing](#continuing-protected-history). The [live Stop fixture](#stop-inventory-and-installed-dispatch)
recovered the original cancellation after a lost reply. Independent review
cleared the private scratch reader, New coexistence check, shared HTTP
retry and ordinary native goal operations. No deployment, upstream
submission or default-branch integration.

The first publication stopped before changing any branch. Upstream
master and staging advanced to `8d3d671d`. The two new upstream commits
concern IRC and nested working directories. For the text-only guest
I kept the reviewed source on the original fork master `a7c2d628`.
Reconcile the upstream changes before final delivery. After separate
fresh checks of the fork and upstream, the local feature, tracking ref
and remote feature matched and both defaults stayed unchanged. No CI
run listed. Native Nix development push jobs target master and staging.
See `/tmp/snajpagent-first-protected-publish.Dpje4YuN/publication.log`
and `/tmp/snajpagent-first-protected-publish-resume.DWAGWHzJ/`.

The [earlier dev-workspace feature](https://github.com/aither64/dev-workspace/commit/1b22c698188a43e2e72036bd009c97599d996b17)
and clean registered checkout reached `1b22c698` on December 12. SSH
confirmed unchanged master `3ef0edf7`. The four commits after `acbcfd6f`
are the hosted fixture repair `362bde07`, pre-journal Delete hold
`e83dad3e`, enrollment and passive retry `4cca02e8` and the private
original-lead claim `1b22c698`. The single overlapping fixture matched
both application orders. The 15 prior failures passed locally alongside
the actual Ruby helper, enrollment, claim and action-off controls.
The first mounted run lacked Playwright. Restoring the pinned Node and
browser paths got all three cases through Chromium in 12.765 s. Run the
standalone Node contract from `portal/internal/web` to resolve
`static/app.js`. All 43 cases passed there.
See `/tmp/snajp-consumer-writer-batch.sSS2dNSE/` for the composition,
final checks and publication logs. Runtime CI observer
`b86ecc03-7359-4b28-90be-73beb175beda` confirmed
[Check 48997205643/1](https://github.com/aither64/dev-workspace/actions/runs/48997205643/attempts/1)
**passed** on `1b22c698`.

The next milestone is a real New session through the registered HTTPS
portal and a protected answer after creation permission is withdrawn.
The isolated form at `3687b2f4` uses an injected runtime. Its shipped
client exercised ordinary and sensitive creation, two tabs, recovery
and shutdown. Web passed in 7.056 s and the earlier Go race selection
in 15.372 s. Only the draft reset script changed after race testing.
See `/tmp/s5-web-new-resume.3hRH2gRW/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh, all four high-risk lanes) held this change for
three Important findings. The HTTP wrapper reopened unrelated Codex
provider state for retained progress and issued lookup. A withdrawn
gateway left editable drafts locked without a way to copy them.
Shared controls should read the selected option's capabilities instead
of repeating backend-name checks. I checked the call chain, draft lock,
model failure and progress handlers. Implementer5 owns the corrections,
including the advisory to suspend stale Retry on a denied or unreadable
response. Cover the actual mounted form. The installed producer and
the actual guest are still pending. Keep creation off.

The direct correction `ef6d8bb4` and single Web commit `ccf07c27`
on `e785312f` share tree `dddc4bb8`. I checked the profile identity
call, option attributes, recovery wording and stale Retry handling.
The old HTTP wrapper stalled in both modes. All four mounted browser
regressions also failed on the old form. With the correction all six
passed in 28.606 s. The 43 Node contracts, adjacent Go checks (31.638 s)
and selected race tests (10.710 s) passed. See
`/tmp/s5-web-new-review.gwchSQWR/evidence.md`. Reviewer0 held
the new shared behavior before installed composition.
In the four affected high-risk lanes the reviewer cleared the authority
split and original draft cases but found a Blocking pair of stale asset
assertions and three Important races. I checked the actual template
versions and the draft, model and progress handlers. Keep the saved
model and effort through a failed read and text edit. Match late catalog
replies to the exact pending request even for the same provider. A stale
poll cannot expose Retry after the server acknowledges it. I also found
that Options still labeled a required name as optional. Implementer5
owns these corrections, both missed render tests and the mounted cases.

I accepted the direct browser and fixture fixes `de6efa94` as fold
`e8a896e6`, tree `c2b3c36f`, after inspecting the saved pair, pending
catalog identity, poll generation and test results. Both render tests
passed. The eight managed browser cases passed in 38.040 s, ordinary
creation in 26.970 s and the final progress case in 6.656 s. Both
sets of Node checks passed (43 and 72 cases). The larger 72.447 s Go
selection exited 1 only on
`TestSessionPreparationPublishedRetryKeepsAttemptAndLaunch`. Its
headerless 503 also reproduced at `ccf07c27`. The published fixture fix
`362bde07` supplies the exact receipt and keeps the negative control.
I verified that change and the pass in the `1b22c698` batch. See
`/tmp/s5-web-new-name-label.vqtILwbR/evidence.md`. The earlier race
run covers the unchanged Go logic only.

#### Combined New form

Implementer5 replayed the Web fold on `174990e1` as `d7efa027`,
tree `5c8d3bde`. The 23 paths match the independent replay. The two
render assertions retain the published header and headerless Retry
controls. I checked the parent, tree and passing results in
`/tmp/s5-installed-new.zpTF9b4N/http-replay-check.log`. Pinned Web
passed in 73.435 s with both render tests, published Retry, name
replay, ordinary settings, all eight managed browser cases and both
HTTP suites. This resolves the old-base failure.

The installed producer `d1702879`, tree `a2d5a40a`, passed the pinned
Web, command, sessionlaunch and inputadapter cases (8.985, 0.096,
1.536 and 0.106 s) and the first three under race (9.868, 1.271 and
1.439 s), with no skips. I checked the initial observation, commitment,
original worker preflight, retained admission and recovery wording.
Withdrawing creation can produce the same 503 as an unconfirmed save
before any preparation exists. The guide tells callers to retain the
original ID and contents. See `/tmp/s5-installed-new.zpTF9b4N/evidence.md`
and `producer-final-check.log`. Sent to reviewer0 (GPT-6.2 Sol/xhigh)
at 17:42 UTC for all four high-risk lanes. The installed constructor
and framed input ran separately. The actual HTTPS guest is still pending.

At 17:47 UTC reviewer0 held the producer on two Important findings.
After the durable input proof and r3 binding but before Ready tracking,
Retry cannot reach the existing tracking-only completion. Prove cold
recovery under schema 1 with the exact original input and owner. Also
move the installed gateway model read outside the shared upload and
operation locks. Recheck the request ID under lock even when discovery
fails, so an exact concurrent winner can replay. Only a fresh request
can use that result under current authority. I accepted the advisory to
withhold both the slug and canonical URL until Ready. The browser only
needs them then. Implementer5 has the Web correction and regression
checks. Recheck affected behavior independently before publication.

I checked `a9dd66e2` and the single producer fold `94f2f9b4` on
`d7efa027`, same tested tree `fea13208`. The two failures reproduced.
Discovery runs between the locked decisions. The initial shell fixture
allowed unrelated status and transition EX, including withdrawal.
An exact winner replayed after its worker exited.
Cold Retry finished the matching r3 tracking with no new lookup or
send. Missing or foreign evidence and finished tracking refused.
Pinned Go normal passed in Web, command, sessionlaunch and inputadapter
(79.868, 0.098, 1.786 and 0.112 s). Affected Web race passed in
13.394 s. Both HTTP privacy modes, browser settings, render cases,
published Retry, both marker checks and 43 Node cases passed. The
constructor and cold worker fixtures are separate. See
`/tmp/s5-installed-new.zpTF9b4N/review-correction-evidence.md` and
`review-final.log`. Reviewer0 received the affected four-lane review
at 18:11 UTC. At 18:15 UTC reviewer0 cleared the r3 recovery and
destination omission and reported two Important discovery issues.

1. The failed-query control lets the other worker exit before the second
   decision. An active winner or busy destination can still return 503
   before the UUID read. Owner 5 is testing passive confirmation of the
   exact durable handoff with the original worker still running. Preserve
   body conflicts, uncertainty holds and zero extra effects.
   The parent reproduced 503. I accepted local confirmation only while
   the original worker demonstrably holds both locks across the read.
   Archive, delete and revive can also own both locks. Foreign contention
   must keep the original request unconfirmed until a later locked replay.
2. The script proved that Web released its own transition descriptor.
   The installed helper takes its own shared generation lock in
   `libexec/workspace-provider-sessions.rb` during the provider session.
   I accept that child lock to protect package consistency. It can delay
   exclusive transitions. The model call has a 20 s context. Require
   cancellation and cleanup evidence for that bound and ensure unrelated
   status and shutdown remain responsive. Keep the generic helper intact.

I also accepted the advisory to document the Ready-only address and
distinguish receipt lookup from tracking-only completion in
`docs/session-preparations.md`. The host procedure is unchanged.

On December 12 I checked the scoped worker lifetime, publication
confirmation, guide and evidence for `6331571d`, folded on `d7efa027`
as `23c35556` with common tree `21e70ad0`. The failed lookup now
confirms the active local winner. A different body returned 409.
Uncertain sync and independent Ruby lock contention returned 503.
Replaying after release returned the original receipt. No new
provisioning or dispatch. The child fixture held a real shared lock
and ran a descendant in the same process group. Unrelated requests
progressed. After shutdown and request join both locks were free.
The 20 s query context and 2 s pipe cleanup allowance are separate.
This exercised cancellation with a local substitute for the real helper.
The affected Go Web checks passed in 11.935 s and race in 15.827 s.
The command package compiled. The child fixture ran via its parent.
The optional settings browser check skipped. The earlier mounted
run covers the unchanged assets. See
`/tmp/s5-installed-new.zpTF9b4N/active-discovery-evidence.md` and
`active-discovery-final.log`. Reviewer0 (GPT-6.2 Sol/xhigh) cleared
the new active worker path in all four high-risk lanes. The witness
applies only when rechecking the UUID after discovery. A new HTTP
request can still receive 503 under contention. I accepted the advisory
to clarify the timing of confirmation and repeat the original request
after a hold. I checked the two wording changes and publication receipt.
The only difference from the reviewed producer is in the client guide.
The SSH feature, clean worktree and tracking ref matched `95b5a17a`
(tree `9ce8579a`), after `d4806088`, `174990e1` and `d7efa027`
on `1b22c698`. The default stayed at `3ef0edf7`. See
`/tmp/s5-installed-new.zpTF9b4N/producer-publication-evidence/`.
Runtime CI observer `ad26de3e-81fd-463e-81e9-ba54e00a8d6d` confirmed
[Check 49011333580/1](https://github.com/aither64/dev-workspace/actions/runs/49011333580/attempts/1)
**passed** on `95b5a17a`.

The [first packaged pair](gcroots/first-protected-new-95b5a17a-16605a93.TYsi5J6B/evidence.md)
planned 88 builds and 31 substitutions without local kernel or compiler
bootstrap. The sandboxed build passed in 152 s, including the six attach
checks, New and protected-read qualification. Owner 4 verified both
markers, the supervisor manifest and the direct native link. The local
`app-proof` root protects
`/nix/store/kwa83x0v3q8vrz5vrwb8xhw4p8fy7ygk-dev-workspace-0.2.0`
and its native input
`/nix/store/axy39lqcmhz58a7vy510s08zihaw03bc-snajpagent-0.99.9-16605a93`.
`app-proof-1` protects the independent observer
`/nix/store/8g5swcvdx3m71pvf0ps9bmb8fzj6zpk6-snajpagent-cutover-proof-0.2.0`.
The guest command exited 1 in 33 s during driver checking. No VM, POST,
transition or guest root. I checked the optional lock descriptor and the
callback under the retained witness at lines 302 and 447 of
`nix/tests/snajpagent-registered-https.py`. Keep the assertions, annotate
the list and narrow the callback, then run pinned ty and Ruff against the
rendered driver before retry. Use the same app and observer derivations.
I accepted the annotation and assertion at `cc0e2422` on `b44fc281`.
Pinned ty and Ruff passed on the actual rendered script. The second
plan changes only four test derivations. See
`gcroots/first-protected-new-driver-types.7Qfhk14m` on aitherdev.
The actual launcher added `--offline`, disabling substitutions. The
watcher stopped a compiler bootstrap before the driver or VM ran
(exit 1, 112 s). On the same VM derivation a cache-enabled diagnostic
planned 17 local builds and two substitutions. Offline planned 641.
Use identical options during preflight and launch. No local kernel build.

The [cache-enabled guest](gcroots/first-protected-new-cache-enabled.rpTDC2rQ/evidence.md)
used matching Nix options and the exact previous outputs. The VM booted,
installed its profile and registered the disposable workspace. Schema 1,
CA, auth, canonical and alias routing, disabled New in Chromium, queued
work, retained slots and lock replacement passed. At the first cutover
the process guard stopped on PID 1152, before lock acquisition or changing
the declaration (exit 1, 267 s, cleanup complete, no guest root).
The process role was not logged. The tmux keeper wrapper and the live
native supervisor at withdrawal both share command names with writers.
Require explicit unit, process and command evidence for each allowed
role. Keep other writers excluded. Owner 4 has the fixture correction
before further verification. No site change.

At `bd669426` on `cc0e2422` the guest verifies the keeper and router
against exact user unit and process facts. At withdrawal the original
proved native supervisor can also remain. I checked the identity checks
and unknown-writer refusal. Thirteen proc substitute cases, a Ruby
wrapper control, rendered driver compile, ty and Ruff passed. See
`/tmp/snajpagent-https-writer-controls.FYUtW3Cw/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared both fixture corrections in all four
high-risk lanes. I accepted the General and Risk advisory to reuse the
same process check after HTTPS reopens, covering the final restart
interval. Fold these corrections at `1d96277d` before assembly. The
substituted cases cannot identify the original PID or prove the actual
roles under systemd.

I checked the single added assertion after HTTPS at `8c685136` on
`bd669426`. The rendered change matched and Python, ty and Ruff passed.
Owner 4 verified the six original hashes and KVM, then started the
cache-enabled guest `bkc9nwfm1vnjk485zw3mz7rvqvwln31s`. Its dry run
listed 76 harness and configuration derivations and 20 substitutions,
46.9 MiB. Keep `gcroots/first-protected-new-reopen-check.w6074hxu`
on aitherdev for the outcome and any diagnosis.
The [actual run](gcroots/first-protected-new-reopen-check.w6074hxu/evidence.md)
matched the plan. Authentication, schema 1, the original user units
and empty state under both exclusive locks passed. During the first
switch, the guest user manager restarted stopped triggers and launched
reconcile, tracking, the coordinator and collection under EX. The switch
waits for its user jobs. Tracking needs transition SH. I checked the
launch sequence in the log. The exact final waiting job is unknown.
The watcher interrupted the failed run at 688 s, exit 1. No guest or
process remains. There was no readback, managed POST or guest root.
Owner 4 delivered `c3105183` on `8c685136` (tree `ddfda4fc`). The
guest keeps the portal masked and applies temporary start conditions
to the four trigger and worker pairs, coordinator, collection and nginx.
This lets the switch request a start without running those jobs under
the locks. The test checks drain and restoration around both switches.
I checked the condition and restoration paths. Pinned systemd-analyze
passed 12 condition and restoration cases. The 18 shell controls,
Nix evaluation and rendered Python, ty and Ruff checks passed.
See `/tmp/snajpagent-activation-exclusion.umUK1M6p/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) accepted the
condition mechanism but found one Important General and Risk gap.
A newly loaded systemd unit can have `ConditionResult=no` without
evaluating anything. A stale result also passes. Require fresh evidence
that each explicit probe skipped its start. I checked the separate
start and show calls and accepted the General and Scope advisory.
Require all nine persistent units, verify the original active set of
triggers and coordinator and allow collection for the transient GC
only. Owner 4 has the corrections before a new run. This is a fixture
change only. Site launch exclusion is separate.

I accepted `00c58032` (tree `3ae02d45`) as a direct remedy. The
test now compares one exact fresh journal entry per unit after a
captured cursor, with manager, job, unit and unmet condition bound.
It checks all nine installed names and compares restored states
again after HTTPS opens. Twelve new event and restoration controls
and 20 guard controls passed. The driver matched the exact Nix
render and passed Python compilation, ty and Ruff. See
`/tmp/snajpagent-activation-fresh-skip.IDxjbzev/evidence.md`.
Owner 4 verified the six original hashes, boot inputs and KVM
before the one new run in `gcroots/first-protected-new-fresh-skip.AUfL5f2o`.
The [actual run](gcroots/first-protected-new-fresh-skip.AUfL5f2o/evidence.md)
of `bash ./run-guest.sh` matched the dry run for
`61q6mnwpxx17kjvcv8b6n17wbiwnl0cg`, 76 guest derivations and 20
substitutions. No kernel or app rebuild. The schema 1 browser control,
nine user skips and nginx skip, both original locks, switch to schema 2,
readback, restored active set and authenticated HTTPS passed. The
loopback gateway started. The helper exited 1 after an unlabeled
20-second response timeout. The watcher recorded exit 1 at 495 s.
QEMU and the gateway stopped. No guest link remains.

The same timeout covers the catalog, New POST and progress document.
Ready uses 40 seconds. The nearby 503s concern a different route.
Neither submission nor acceptance is known. Owner 4 has the focused
browser reproduction and safe stage diagnostics. Preserve the deadlines
and single submission. Require a reviewed correction before a new guest.
Original custody, effective effort, protected answer, withdrawal to
schema 1, denial and cold read remain open.

The smaller browser fixture against the shipped `95b5a17a` form
reproduced a selection reverting to Codex with zero submissions while
upload initialization was still pending. Waiting for the existing
Create control allowed one selection. On the success path the progress
page consumed Ready and navigated before Playwright could read its body.
Both observations concern the mounted fixture. The original guest
has no evidence to distinguish its failing step. Preserve actual
navigation and observe the response once, in memory, before unload.

Owner 4 committed `523ab479` on `00c58032` (tree `8cfb9658`).
I checked the Create wait, headers, in-memory response observation,
navigation and fixed diagnostics. The 15.55 s mounted run passed
one submission through masked reload. Each of four injected 503s
reported the right stage with no repeat. The mounted responses
substitute for the installed provider and native session. Separate
HTTP controls passed. Node, Python, ty, Ruff, rendered driver and
rooted hashes matched. See
`/tmp/snajpagent-guest-browser-readiness.SnbUELBq/evidence.md`.
I checked the ordinary button and model failure paths at `95b5a17a`.
The fixed model and effort are required only after selection. The
mounted test used the real local upload handler. The guest has the
matching Node 24.19.0 and browser APIs. The earlier guest supplied
no status for its own upload. Installed acceptance still needs a run.

Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) raised one
Important General and Risk issue in `523ab479`. I checked the
nonblocking operation and destination locks and the shipped poll.
The browser can receive a temporary 503 and still reach Ready.
I accepted the two-line fix in `7fb9e671` (tree `7a678d01`).
Only the passive status 503 stays pending. The shipped poll recovered
through running to Ready, then navigation, protected read and reload
passed. A persistent failure ended at 40,002 ms with 39 polls. Both
cases made one POST. Other 503 controls and status 404 still failed
immediately. See `/tmp/snajpagent-guest-status-recovery.A60IosHl/evidence.md`
for the 83 s mounted check, rendered script, six unchanged hashes and
driver `481415gj`. The new run of `bash ./run-guest.sh` uses VM
`rd0wqpd2` in `gcroots/first-protected-new-status-recovery.t8edbqG0`.
The preflight listed 76 guest-only derivations and 22 substitutions,
68.5 MiB. The two additional substitutions supply ty and Ruff. KVM,
the existing kernel and the exact installed inputs were available.
Retain this attempt on aitherdev for the outcome and diagnosis.
Fold the fixture iterations into their owning change before branch review.

The [guest run](gcroots/first-protected-new-status-recovery.t8edbqG0/evidence.md)
exited 1 in 543 s. I checked the plan, terminal result and status
classification. Both locks, activation to schema 2, restored services,
authenticated ingress, upload and both catalogs passed. The browser
received 202 for New and 200 for the progress document and status.
One native supervisor started. A 200 response with unreadable JSON or
a state other than running or ready failed the test. The evidence
cannot distinguish these cases. No deadline or 503 at that step.
Submission count, model and effort, provider request, Ready, owner
and CLI, masked rows, withdrawal and cold read remain open. QEMU and
the gateway stopped. No new guest output link. Owner 4 is checking
the exact status producer and safe failure diagnostics.

At `eacb5e39` (tree `5c2a58c5`) the two guest files check the
submitted payload and 202 response before waiting for Ready. I checked
the fixed response categories and failure-only counts and phase read.
The mounted case distinguished paused, gone, unreadable and unexpected
replies. The focused run took 21.58 s after a wider wrapper timed out.
The earlier 40 s persistent 503 proof remains separate. Node, Python,
ty, Ruff, rendered driver `77kspxvi` and the six original hashes
passed. See `/tmp/snajpagent-guest-status-evidence.1lwoNZmo/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) found that a
stall after the progress headers could hide the Ready deadline.
I accepted that Important finding and the advisory to use the exact
fixture and gateway paths. I inspected the correction `bb807945`
folded into `954a9a1e` on `7fb9e671` (tree `44135155`). After
the exact 202, the document and Ready checks share one deadline.
The mounted stalled-body case failed once as expected in 40.019 s
with one POST. Adjacent recovery, negative, snapshot and static
checks passed. The six hashes match. Driver `z52shh9k` and guest
derivation `d64q862j` need only guest inputs and 20 substitutions.
See `/tmp/snajpagent-guest-status-review.i6A9lnV2/evidence.md`.
I accepted both direct fixes. Owner 4 launched `bash ./run-guest.sh`
once under `gcroots/first-protected-new-phase-evidence.JDjUqsYv/`.
The frozen preflight lists 76 guest derivations and 46.9 MiB of
substitutions. The original package and observer roots remain in use.
The guest exited 1 in 541 s. I checked the sanitized log at 5326 and
5331. It confirmed one authenticated POST and full 202 acceptance.
The status was HTTP 200 `paused`. One request, receipt, continuation
and creating binding remained at `host-issued`, with no recorded
supervisor, worker, owner, input or issuance. The gateway counted
seven refusals and zero successful model or response requests.
The counts alone identify neither the caller nor the reason.
The systemd unit started. The gateway and VM stopped. See the same
directory's `evidence.md` and `guest.log` (`5ffe620e…`).
The host helper samples immediately after a nonblocking start. The
controller requires Running before a fresh admission check and the
next checkpoint. Owner 1 is testing those cases in isolation. The
selected Codex catalog reader also expects a versioned models query
and a different envelope from the fixture. Owner 4 is checking the
exact model-only helper against a disposable gateway.
The exact helper and Codex 0.175.0 made two authenticated model
queries per fresh process in isolation. Both the old gateway and
the corrected route with the old envelope selected bundled metadata.
The correct `models` response supplied a unique remote marker and
preserved the selected model and low effort. Keep this proof separate
from the guest. The log does not record the host helper reply or
the next admission result.

The private gateway fix `ad514a8c` on `954a9a1e` (tree `08cc3896`)
keeps the public route, accepts the pinned loopback query separately
and requires positive catalog traffic in addition to the one response.
I checked the two Python changes. The exact model-only helper proved
remote metadata. Eighteen negative cases, both envelopes, duplicate
refusal, snapshot controls, no-job Nix render and compile passed.
The prior ty and Ruff executables were unavailable. See
`/tmp/snajpagent-gateway-catalog.vAMQubp5/evidence.md`. This does
not attribute the earlier refusals. Reviewer0 (GPT-6.2 Sol/xhigh)
cleared all four high-risk lanes. I accepted the evidence advisory.
Only the exact helper's display marker proves remote decoding. The
guest counter will show matching traffic. Fold the private corrections
into the owning HTTPS scenario before final branch review.

I confirmed the launch boundary in `sessionlaunch.continueHost`.
The original request is durable before Start. `Starting` and
`Unknown` both leave it issued. The status reader cannot advance it.
On `95b5a17a` an isolated later call inspected the same request and
reached Running without another Start. Loss before inspection held.
Missing supervisor readiness left a durable HostRunning record.
The disposable probe and adjacent Go tests passed in 0.669 s and
1.497 s with race. The host controller and Web checks passed in
0.061 and 4.139 s. The Ruby helper passed 3 cases and 27 assertions.
See `/tmp/first-new-host-{go,race,hostcontroller,web,ruby}.log`.
The browser timeout does not bound the worker. Keep one passive
observation of a clean Starting reply within the original helper
time budget. Leave uncertainty and loss held. I accepted the
[controller brief](design.md#managed-startup-and-first-input).
Owner 1 has the correction. The next guest can compare existing
helper verb counts with the phase before worker startup.

The private controller change `56f75aa8` on `95b5a17a` (tree
`72d0f16d`) shares the 25 s helper limit across Start and the
conditional Inspect. I checked the saved request, identity, deadline,
renewed admission and README. The two positive variants each called
Start, Inspect and readiness once. The new cases passed in 0.483 s.
Pinned Go sessionlaunch and hostcontroller passed in 3.423 and
0.522 s normally, 6.965 and 1.740 s with race. See
`/tmp/snajpagent-first-new-host.66dd16/repo`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared all four high-risk lanes. The failed
checkpoint control refuses a directory before publication. It cannot
establish an uncertain sync after rename. Retain the explicit context
checks around admission. The bounded read may still arrive too early.
The sessionlaunch README owns this behavior. No helper verb,
persisted format, migration or dependency changed.

Owner 1 fast-forwarded the dated dev-workspace branch to
`56f75aa88ecddd70d99df4d8d319581e2fcf4e72`. The SSH head, retained
review ref, tracking and clean checkout matched. Default `3ef0edf7`
and all pins stayed unchanged. Runtime CI observer
`afadfb92-f484-4540-9e9c-47525d0f9289` registered
[Check 49037804723/1](https://github.com/aither64/dev-workspace/actions/runs/49037804723/attempts/1).
Owner 4 has the fresh guest with `ad514a8c`, native `16605a93`,
shared `662375a6` and the existing observer source.

#### Native delivery

The user confirmed on December 12 that the native fork is temporary.
The [native patch inventory](design.md#native-changes-for-upstream)
covers upstream `a7c2d628` through the separate `d5caf26b` and
`67358742` tips. It gives the native use case and tests for each change.
The native startup and conditional input changes cleared review
separately and together in `16605a93`. Keep the
post-exec cwd and HOME comparison and require exact config bytes.
An ordinary gateway model name does not request Daybreak. At `58332c10`
the exact loaded tuple selected with no program in the request or saved
result. Wrong source, stale revision and unsupported effort caused no
issuance. Primary selection and providerconfig passed in 1.607 and
0.699 s. See `/tmp/snajpagent-primary-literal.lYqHrEun/`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared the fixture in all four medium-risk lanes.
Keep the existing
New renderer and receipt vocabulary. Require explicit consent and
current provider evidence for fallback. No new catalog field or filter.
At `816fb81b` the native selector accepted the provider-local alias in
both directions. The original build refused both. The receipt kept
the requested name and the provider received the resolved name. The
ordinary gateway and subscription requests omitted the access program.
The C model-cache test, five SV/1 cases, three history and four fallback
cases passed. See `/tmp/snajpagent-native-model-alias.ZhsZ1KWU/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) cleared the
change without findings. Fold it into the original `254b298c` selector
for upstream review. Older native selectors can still refuse the name.
Installed selection requires the original owner's authorized mapping.
No upstream submission or default integration is authorized.

The [previous portal batch](https://github.com/aither64/dev-workspace/commit/517373fc604393615331a34da84280548334e58c)
contains inventory `676c9e2f`, the shared writer `a32d2038` and the
Ruby removal fix `517373fc`. SSH confirmed the clean feature and
unchanged master `3ef0edf7`. See
`/tmp/snajpagent-prefix-publish.sAB7CtUq/registered-publication.log`.
Runtime observer `73abf69d-4fc0-429e-85fe-4bde44e4ce0d` confirmed
[Check 48992795583/1](https://github.com/aither64/dev-workspace/actions/runs/48992795583/attempts/1)
**failed**. The [essential job](https://github.com/aither64/dev-workspace/actions/runs/48992795583/job/150690981074#step:7:30556)
failed one command and 14 Web tests. They reproduced at `acbcfd6f` and
passed at `3a2370e3`. Implementer3 reconciled shared fixture setup
with durable receipts, original authority and cold opening. The shipped
`creation.js` sends the exact receipt. The unconfirmed bare GET may
return a typed 503 as documented in `docs/session-preparations.md`.
Preserve that hold, exact receipt recovery and the idle read bound.
At `e5fc89e0` the 15 cases and neighbors passed (25 Web in 38.339 s,
five command in 4.511 s and 43 Node cases). The old count included
a redundant receipt check. Both measured populations now require
exactly two reads. Reviewer0 (GPT-6.2 Sol/xhigh, four medium-risk
lanes) cleared the shared fixture changes. Fold the test correction
into `a32d2038` before final review. Add the advisory assertion of no
dispatch immediately after progress GET when next editing that retry
fixture. The production route only reads and the current fixture
retains the original before/after launch checks.
No CI rerun. See `/tmp/snajpagent-check-517373fc.4W3ONJT2/diagnosis.md`.
The local branch advanced to
`acbcfd6f` via `757fc498` with the exact Team and direct patches.
Team, sessionview, inputadapter and the selected hostcontroller and
supervisor tests passed on this combination in 37.742 s.
See `/tmp/snajpagent-private-consumers.EDcV3ggZ/{equivalence,combined-checks,registered-adoption}.log`.
Installed actions remain off.

The enrollment fold `bb2c807b` preserved `d735eeab` on `a32d2038`.
The original issued retry sampled enrollment once and never reached
the owner. The separate `ba217c5e` classifies issuance first and skips
managed enrollment and selection on passive recovery. The common profile
check still reaches the Codex catalog. Subscription input after a possible Start
remains held until live directory identity is joined. Pinned Web normal
and race passed in 27.732 and 14.967 s, command in 0.525 and 1.546 s
after correcting the fixture directory. See
`/tmp/s5-enrollment-compose.ANWOmlMh/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) cleared the
two fold resolutions and held the split on four Important findings.
I checked the direct corrections in `cb03626f` and their red and green
controls. Issued and status reads now use profile identity and exact
package checks independent of Codex provider state. Action policy
is rechecked around model lookup and after enrollment. Cancellation
during the metadata wait leaves both slots absent. Status rechecks
retained authority through Ready. Affected Web controls passed in
5.905 s and race in 11.590 s. The command compiled. See
`/tmp/s5-enrollment-review.OBhWgkbE/evidence.md`. The identical fold
`e785312f` on `a32d2038` is accepted for the isolated Web work.
Implementer5 resumed the existing New form with injected controls.

### Installed CLI and the protected session page

After the 14:32 UTC workspace restart checkpoint, the selected
user profile resolves to
`/nix/store/20099m0a47krb26fjv5ads45h3svyyp3-dev-workspace-0.2.0`.
Implementer5 matched the selected derivation `069znh46` and input
`4lbkpkr1` to workspace `49f97084` and dev-workspace `3ef0edf7`.
The installed host, coordination and maintenance code match `jlvp9jm5`.
The portal and effective confctl adapter changed. A fresh disposable
profile and registry with the selected host and strict source `3a2370e3`
confirmed refusal before submission or selection. The same Codex binary
with new reporting paths still requires a restart. The exact A control
did not. See `/tmp/s5-predecessor-A.SnfrrAEU/actual-predecessor-probe.log`.
This used synthetic claims and services. Both packaged upgrade steps
remain open. Earlier tests against `jlvp9jm5` cover that predecessor only.
Retain master commits `c1ea108c`, `37a10f0c` and `3ef0edf7` at rebase.
The original session, goal and revision 49 roster remain in place.
The earlier guest checks finished before resumption. Neither restarted.

The [earlier portal batch](https://github.com/aither64/dev-workspace/commit/3a2370e3dd60e8a5955730708339f6f97f16f8e7)
advanced from `f08cec8f` through the reader and host option at
`c02bd424`, the renderer fixture `5fa4ba3f` and private reader
`3a2370e3`. SSH confirmed the clean feature and unchanged master
`3ef0edf7`. History and 13 Web tests passed in 3.891 and 5.430 s,
including both earlier hosted failures. See
`/tmp/snajpagent-readers-publish.o1xZoxyf/{reviewed-reader-checks.log,registered-publication.log}`.
Runtime observer `9085f8fa-4aac-47ba-ac89-cdf8d2bbd12e` confirmed
[Check 48989239109/1](https://github.com/aither64/dev-workspace/actions/runs/48989239109/attempts/1)
**passed** on `3a2370e3`. Native and codex-web remain published at
`2e8be2b1` and `d4a8faae`. Keep the gateway action off.
The inventory reader and writer passed combined checks before publication.

The [preceding portal batch](https://github.com/aither64/dev-workspace/commit/f08cec8fd082d61efdcfd033bf55912762881eb2)
advanced only the feature from `2216101b`. SSH confirmed master
`37a10f0c` unchanged. The directory decoder `30f4bd31`,
supervisor `6cf2a557` and passive worker inspection `f9d50578` match
their isolated originals. The combined sessionlaunch, hostcontroller,
supervisor, session and Web checks passed. See
`/tmp/snajpagent-private-compose.jmbEu7Fi/composed-checks.log`.
The original race evidence covers the unchanged components.

The [earlier portal batch](https://github.com/aither64/dev-workspace/commit/2216101b03595927eff810e8bbcce9d6a7a98db9)
combines retained inventory `8b923a9f`, dispatch `dc6365e3`, catalog
`b9ba25a3` and landing `2216101b`. [SSH](gcroots/batch-publish-2216101b/remote-after.txt)
confirmed the feature and unchanged master `37a10f0c`. Runtime observer
`d2c49a73-2034-4c31-b8d9-92944a48e3b9` confirmed
[Check 48982420841/1](https://github.com/aither64/dev-workspace/actions/runs/48982420841/attempts/1)
**failed**. The [failed job diagnosis](gcroots/batch-publish-2216101b/check-48982420841-attempt1-diagnosis.txt)
identified 12 failures and three errors among 427 Ruby host tests.
Old fixtures lack selected profile, lock transfer, pending plan or
inventory inputs now required by `8b923a9f`. Session creation smoke
passed. The full essential build remains unproved.

The test-only correction `5ad61199` passed pinned Ruby syntax and
all 15 cases plus 19 adjacent controls (685 assertions in 22.56 s).
See `/tmp/s5-host-fixtures.wvdzkL/focused-2.log`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared the fixtures in all four high-risk lanes.
I compared the moved helper with its reviewed original. Both direct
live-switch cases and 34 assertions passed. At `f08cec8f` the exact
`ruby-workspace_host-0` shard passed all 15 previously failing cases.
Of 427 tests, five existing conditional cases skipped. There were
7,258 assertions and no failures or errors in 150.71 s. See
`/tmp/s5-host-shard.20hgs7gg/{shard-build.log,shard-coverage.txt,shard-derivation.json,shard-output.json}`.
Fold the test correction into `8b923a9f` for final branch review.
The production guards stand.

The [earlier hosted Check](https://github.com/aither64/dev-workspace/actions/runs/48985740006/attempts/1)
**failed** on `f08cec8f`. The interrupted observer request had no
registration on either side of the restart. Retrying the identical
request `3fbf9b65-48bc-43ac-adbd-2af55f2af266` registered the
runtime reader. Status confirmed the exact attempt and the runtime
returned its terminal result. No CI rerun. The hosted Ruby shard
passed, as did session creation smoke. The [failed job diagnosis](gcroots/check-f08cec8f/diagnosis.txt)
identified two Node fixtures missing the shipped `wrapPlainMessageText`
helper used by `appendMessage` since `2216101b`. Both Communication
and Monitor must run with that helper. Go Web failed before the
remaining package checks. See [job evidence](gcroots/check-f08cec8f/evidence.txt).
The isolated test-only patch `174d152f` loads the shipped function
into each fixture. Both failing cases plus five adjacent controls
passed in 2.694 s with the same Node version as CI. See
`/tmp/snajpagent-ci-render-fixtures.7Fo8PVur/render-fixture-checks.log`.
Reviewer0 cleared the two fixtures under all four medium-risk lanes.
Consolidate with the landing at final history review.

The independent merge tree plus the direct Retry patch reproduced the
issuer tree. All six combined Go packages passed including Web (10.433 s)
and command (27.255 s). See `/tmp/s5-read-composition.V4O25g/combined-landing.log`.
The shared page still requires a trusted command to supply the installed
reader. Implementer5 delivered isolated schema-1 reader `dd5246f6`
with actions off. Web, supervisor and command passed normal and race
checks. The command fixture used the actual package markers and an
injected base declaration check. The mounted reader used synthetic
native endpoints. See `/tmp/s5-read-composition.V4O25g/composition-evidence.md`.
Reviewer0 found one Important publication gap in the four high-risk
lanes. After checking the declaration, the reader still waits for
the host and journal pin. I confirmed the order at
`snajpagent_history_linux.go:1087–1104`. Recheck after those waits
and retire the grant on withdrawal. Also exclude old readers and writers
through declaration replacement for both schemas. A final sample cannot
order replacement against a flush in progress. I accepted the direct
fix `f5f47a8a` after inspecting the post-wait sample and red/green
results. The original page returned both rows. Withdrawal at the last
pin check now returns neither row and retires the grant. The mounted
control adds one bounded pair check per page and no further helper
open. The unmarked immutable app with a valid audience also passed.
Web, supervisor and command passed normal and race checks. See
`/tmp/s5-reader-final.OxRiRgXd/post-wait-{before,normal,race}.log`.
The folded `ed7521d1` has the same tree.

The isolated host option at `1723d0e5` passed the offline module
evaluation in 32.47 s. Omitted or false preserves all 453 bytes of
schema 1. Only true emits schema 2 with `gateway_text_v1=true`.
See `/tmp/snajpagent-host-gateway-declaration.0qUzh3EO/evidence.md`.
Keep the option off pending the command reader, installed admission
and controlled [guest cutover](design.md#managed-startup-and-first-input).
Implementer3's consumer `4b344c4d` on `dd5246f6` passed command, Web
and supervisor tests in 0.270, 6.511 and 0.018 s. Both declaration
shapes passed through attach and inventory. Changes during admission
prevented handoff. The installed declaration loader was a substitute.
See `/tmp/snajpagent-closed-declaration.zrmToZfp/declaration-checks.log`.
Reviewer0 cleared `4b344c4d` for this contract. I accepted the direct
correction of the Important documentation finding in `1fddf2bf` after
checking the option description and `docs/snajpagent-runtime-host.md`.
The guide specifies compatible serve, attach and inventory readers
first, exclusion in both directions and restoration of schema 1 before
selecting the old reader on rollback. Evaluation in 32.671 s matched
the earlier declarations byte for byte. See
`/tmp/snajpagent-host-gateway-declaration.0qUzh3EO/replacement-evidence.md`.
The local replays `de203fc9`, `745d3e48` and `c02bd424` matched
independently composed trees. Both marked and unmarked controls passed.
Command, Web and supervisor passed in 0.298, 8.595 and 0.317 s.
Command and Web race controls passed in 1.240 and 4.428 s. The module
and evaluation inputs match `1fddf2bf`. See
`/tmp/snajpagent-installed-reader-compose.uEXMXYMT/`.

Implementer3's passive guest overlay `022cd394` on `4b344c4d`
compiled and passed the missing, foreign and wrong-receipt controls.
The latter proved immediate reacquisition of both locks. See
`/tmp/snajpagent-cutover-proof.4XCwHs8P/{cutover-proof-checks.log,release-check.log}`.
The installed positive case awaits the combined guest and original worker.
Implementer4 completed the guest foundation at `9528a107` on
`1723d0e5`. Offline Nix evaluation and Python and Node syntax passed
using the earlier app only as a placeholder. Both variants select
Linux 6.18.49. The local store lacks nssTools 3.112.5. Check its
substitution and the final closure before a guest build. See
`/tmp/snajpagent-registered-https.2GC74H5c/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) cleared
`022cd394` and held `9528a107` on three Important findings. Join
the reconciliation timer's target and scheduled jobs, and account
for the wrapped CLI. Check empty tracking, preparation and receipt
slots under both exclusive locks on first introduction. Compare the
same lock identities before drain, during replacement and after
restart. Implementer4 delivered `86424110`. I checked the added drain,
empty-state and identity guards. Nix projection and Python and Node
syntax passed. The fixture now also restores the original active triggers
and persistent coordinator. The new negative controls have only compiled.
Reviewer0 held `86424110` in the affected General and Risk lanes. Pin
the active unit observation before replacement and join the coordinator's
transient GC service. Implementer4 owns both Important fixes and the
advisory to verify previously active units on restoration. I checked
the corrected `02f8ece9` snapshot, GC and active-unit guards and
accepted the identical fold `a1bae0e3`. Both previously tolerated unit
changes now fail in stub controls. See
`/tmp/snajpagent-registered-https.2GC74H5c/cutover-affected-check.LrYKrbWm/controls.log`.
These checks used no actual guest or service.

On `1b22c698` the guest fixture `3c64cc16` follows the two exact
replays `1d96277d` and `9b56fee9`. Pinned Nix evaluation and formatting,
rendered Python compilation, Node syntax, gateway stubs and Go observer
compilation passed. The app and proof inputs were placeholders during
evaluation. See `/tmp/snajpagent-installed-new-guest.HVyxynvw/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) held the guest
on two Blocking findings. I confirmed the extra byte in terminal STATUS
and the Options locator scoped twice to the form. Implementer4 owns
the corrections and the missing Important refusal check for a fresh
authenticated POST after withdrawal. Also check the effort on the actual
provider request. No failure of the installed app is inferred.

I checked `5ad6b3cc` against those findings. The request is eight bytes
and the reply nine. The relative locator opens exactly one Options
section. A fresh request after withdrawal has a different UUID and
destination. It must return 503 without creating a receipt, session,
unit or additional provider work. The old framing and control lookup
failed as expected. Pinned Chromium and the explicit wire, gateway
effort and refusal controls passed against the injected Web reference.
See `/tmp/snajpagent-installed-new-guest.HVyxynvw/review/evidence.md`.
I accepted the identical single fold `b102d1a4` on `9b56fee9` for the
disposable guest. Its sibling `pair-preparation/README.md` records
the app, observer and VM inputs. The pinned NSS tools have signed cache
metadata for a 14,513,590-byte download. Confirm the full plan with
the final portal revision before building. No guest has run on this pair.

The guest now follows the same destination rule as the browser.
I checked `b102d1a4..3afc57f3` and the response controls. The 202
must omit both fields. The Ready slug must equal the submitted date
and short name, with the original request and receipt, canonical URL
and matching navigation. The old assertion failed. Pinned Node passed
syntax and the corrected positive and seven refusal cases, using a stub
for navigation. Accepted fold `b44fc281` on `9b56fee9`, tree `f99ea232`.
See `/tmp/snajpagent-installed-new-guest.HVyxynvw/slug-advisory/`.

Use the existing dev-workspace `nix/tests/session-creation.nix`
one-workspace guest with `test/creation_acceptance_browser.cjs` for the
next installed proof. It already supplies Chromium, Playwright and
the registered HTTPS portal. Use a separate guest case with
`teamConfig = null`. The current Solo fixture requires a Team.
Reuse the CA and authentication controls
from `nix/tests/host-module-idempotency.nix` with the actual router.
Check the alias redirect in that guest. The earlier CLI proof used a
local Go HTTP test server. It never went through nginx or the router.

The [sandbox build](gcroots/managed-new-pair-c827e341-82f21946.Mg83SUNp/evidence.md)
passed once in 153.9 s with `doCheck=false`. The two package options
qualify terminal attach and managed New against the same executable.
Six attach cases, an independent launch with no provider call, one
synthetic Submit and two stable reads of the masked first pair passed.
I matched the [derivations](gcroots/managed-new-pair-c827e341-82f21946.Mg83SUNp/derivations.json)
and [verification log](gcroots/managed-new-pair-c827e341-82f21946.Mg83SUNp/verification.log)
to the resolved `candidate` link on aitherdev. The actual app output is
`/nix/store/ih5qzp52ni3hkhczyzv9hz9nz09vx49i-dev-workspace-0.2.0`.
Use that link for read pairing until the replacement guest is verified.
The test binary is absent from the app. It still takes a registered
guest to prove the actual unit, writer, journal and browser access.

The [managed CLI guest](snajpagent-managed-attach-pilot-continuation-d9615ea5/run-approved-continuation1/vm.log)
**passed** on portal `d9615ea5`, native `28346001`, Codex 0.175.0
and codex-web `662375a6`. The real terminal displayed the original
session and supplied a second input. A competitor exited 3. Both
workspace locks were free. Stale and mixed targets were refused.
The cold Web reader returned four matching rows with HTTP 200 while
attached and after detach. Control returned to the same original owner.
The synthetic gateway received exactly two response and two token-count
requests, no catalog calls and no refusals. Exact drain and refusal
after owner loss passed. The guest script took 152.98 s and QEMU
cleanup finished. This is the literal synthetic conversation proof.
Protected later rows, actual browser New and the newer marked package
are separate.

The [sandbox source](https://github.com/aither64/dev-workspace/commit/c827e341f23aa16d856e4cd11f6ea612f8443db0)
is `c827e341`. Only the ownerlaunch README reference changed since
`e786eb0e`. I inspected the final sentence. The [exact generic check](gcroots/generic-source-doc-e786eb0e/generic-source.log)
passed. SSH verified the feature and unchanged master. Fold this
correction into the launcher for final review. Runtime observer
`c230de10-7a8a-4fb1-8dc0-b897f99dc51d` confirmed a pass for
[Check 48980106498/1](https://github.com/aither64/dev-workspace/actions/runs/48980106498/attempts/1).
Implementer4 used this exact feature and native `82f21946` in the
sandbox. Later source changes require their own package proof.

The [previous portal batch](https://github.com/aither64/dev-workspace/commit/e786eb0ea266b7cfade5d323ae51796602986593)
includes the input adapter, optional managed package and launcher.
SSH verified the ordinary push from `d9615ea5` and unchanged master
`37a10f0c`. The [combined checks](gcroots/managed-launcher-compose-0345e90d/combined-checks.log)
passed four launcher packages, Web (8.863 s), race (14.028 s) and the
published native `82f21946` detached owner and digest check (0.801 s).
The only differences from the combined reviewed tree are the two
private worker comments about legacy retries and diagnostic reads.
Runtime CI observer `95e62b49-1411-4d93-a1c2-ce5b0669cbe3` confirmed
[Check 48979123982/1](https://github.com/aither64/dev-workspace/actions/runs/48979123982/attempts/1)
**failed**. The [failed job](gcroots/managed-launcher-compose-0345e90d/check-48979123982-diagnostics.txt)
flagged the site-specific link in the ownerlaunch README. The generic
source check found no other match. Session creation smoke passed and
three extended jobs were skipped. The correction at `c827e341`
references `design/session-view.md` in the selected native source.
No rerun of the failed attempt.

The [continuation fixture](snajpagent-managed-attach-pilot-continuation-d9615ea5/README.md)
retains the earlier portal and native pair. I verified the one matcher
change, strict gateway controls, all eight manifest entries from `src/`
and unchanged application and Web derivations. The [preflight](snajpagent-managed-attach-pilot-continuation-d9615ea5/preflight-exact-continuation1/derivations.txt)
keeps the existing cached kernel. The seal is
`cbcf156126f03159fd89dfffe8df1375e9e672bafc3f6ffbdb93518afd23de54`.
Registration `891f24d5-d034-47ac-a6e2-e01f81618fad` had no record.
An identical retry confirmed utility capacity refusal before launch.
Only the lock file existed and no new attempt paths existed. The fresh
active-parent Luna/low watcher `01a26a6e-0068-7bb1-a7d4-a79c153ee9f1`
had the selected full-access policy. Its one
`bash run.sh run approved-continuation1` exited 0 with no active work.
On aitherdev the `gcroots/managed-attach-d9615ea5-28346001-approved-continuation1-`
candidate and web links retain the
[two application outputs](snajpagent-managed-attach-pilot-continuation-d9615ea5/run-approved-continuation1/derivations.txt)
for comparison until the protected guest replaces them. After checking
registrations and consumers, implementer3 released the duplicate
nixalias1 pair and the continuation VM link. See the fixture README
and `/tmp/snajp-cli-continuation-retention.uRQ7zz2v/release.log`.
Implementer4 released the [seven older New/history roots](snajpagent-new-history-pilot/root-retention-2026-12-12.txt)
for the three completed `9a88bb9b` guests after confirming teardown
and no remaining users. The two newer comparisons remain rooted.

The [CLI guest log](snajpagent-managed-attach-pilot-d9615ea5/run-approved-nixalias1/vm.log)
records a failed run of `bash run.sh run approved-nixalias1` on
`d9615ea5` and `28346001`. The watcher exited with status 1 and
reported no active child. The guest passed authority admission, initial
history, stale and mixed refusal, terminal display, both lock releases
and competing-terminal refusal. The synthetic gateway accepted the
first request. It matched the CLI input and preceding exchange but
rejected the appended context six times (`host_suffix`). The guest
timed out waiting for the answer. On the exact packaged native executable
the second turn supplies only the developer continuation when the host
snapshot is unchanged. The fixture required a second full snapshot.
Implementer3 reproduced that refusal and then observed two responses,
the second answer and clean detach with the corrected in-memory check.
See `/tmp/snajp-cli-nixalias-trace.0pjYtOPQ/result.log`. The successful
fixture kept the first full snapshot, exact prior exchange and current
input, and admitted only that continuation on the second turn.

The local portal feature added the adapter at
`a474033b647efcf84b8ed44902d5e311775ab184`. The reviewed adapter
and its correction now form one commit. Its three final blobs match.
The [combined checks](gcroots/inputadapter-compose-d9615ea5/evidence.md)
passed for the adapter and the Web initial-input test. Earlier race and
repetition results remain attributed to the component checks.

Retained reviewer0 (GPT-6.2 Sol/xhigh) covered General, Architecture
and repetition, Scope and proportionality, and Risk and compatibility
for the high-risk package, persistence and host changes. Reviewer0
cleared the [opt-in build proof](gcroots/managed-new-marker-905f0f44/package-proof.md)
at `f31ec372`. The [five exact files](gcroots/managed-new-package-compose-a474033b/evidence.md)
landed locally at `0345e90dbe49410f91c25822778e3e483bcee616`.
The package separation evaluation and tagged Go compile passed.
Document the null default, marker limits and separate grants in the README factory section
when the first supported consumer lands. The installed supervisor,
guest and authenticated Web flow still need proof.
No new schema or migration in these corrections.

The [native feature](https://github.com/vpsfreecz/snajpagent/commit/2e8be2b190bd164dad57586c6f65ff49721d8bc6)
now includes the IRC streams `1cd94893` and directory observation
`2e8be2b1`. The eleven paths match the two reviewed components.
The combined Linux build, style, four IRC controls and four managed
cases (8.215 s) passed. See
`/tmp/snajpagent-native-composition.cfCaar/evidence/`. SSH confirmed
the feature and unchanged defaults. No Actions run was listed. Neither
the IRC bootstrap nor subscription access is enabled by this change.

The [previous native batch](https://github.com/vpsfreecz/snajpagent/commit/82f219463dd4d0542698502b03cb99b96aaf9c9f)
fast-forwarded from `d9428ff7` through `53d6feb3` to `82f21946`.
The trees match reviewed `851f73aa` and `279b3dcf`, respectively.
The clean Linux build and all five managed startup, input and manual
goal checks passed on the published source (13.459 s of tests). The
exact revision had no Actions runs. SSH confirmed unchanged defaults
at `a7c2d628`. See `/tmp/snajpagent-native-startup-publish.UHPMZeOH/`.
Keep its `retained-82f21946/snajpagent` (SHA-256
`e21aaa9211deab9dee2b89be5c582cd902bc5b31778647242d3accc7c5321289`)
for the combined launcher check. The earlier binary proved the scratch
hook only. Separate worktrees on this source cover the native directory
identity and reviewed IRC stream transport.

Reviewer0 cleared the private native `70fdd3ce` and Go `bf667ad1`
directory observation in all four high-risk lanes. The paired fixture
kept observing the original directory after replacing its name. See
`/tmp/snajpagent-managed-auth-directory.vrY4jolr/` and
`/tmp/snajpagent-go-auth-directory.qnhpzLsW/go-auth-directory-native-pair.log`.
Apply the advisory at the installed caller. Require both the observed
directory and positive managed-off state on the same attested client.
Cover missing off even with a valid directory. Neither check proves
account identity or model access. The earlier enrollment hold remains.
Implementer3 adopted the three unchanged decoder blobs as `30f4bd31`
on `2216101b`. Five focused Go packages passed. The earlier race and
native observation results apply to the unchanged pair. See
`/tmp/snajpagent-auth-decoder-adopt.DnZwCHpw/decoder-adoption-checks.log`.

The [second protected turn](design.md#second-protected-direct-turn-on-the-original-lead)
is isolated at `267c07a6` on `82f21946`. The native fixture returned
four masked rows after the actual attached terminal and SV/1 inputs
in separate runs. Each used two synthetic responses with counting off.
The 27 history cases, predecessor replay, six attach cases, eleven
login storage cases and style passed. See
`/tmp/snajpagent-second-protected.k9sjs0m5/evidence.md`. Reviewer0
cleared the native producer and verifier in all four high-risk lanes.
Preserve the advisory for the next projection change. The metadata
and continuation prefixes in `app.c` should stay in sync with their
generator in `context.c`. A mismatch currently withholds the page.
The isolated composition `064eea0b` on `2e8be2b1` passed the
combined build, IRC, direct input, auth-directory and predecessor
controls. The first `make -j8 WITH_VM=1 check` exited 2 before
running tests. The batch poll stub still takes the request body
argument removed by `01a53e2e`. Implementer0 owns the test correction.
The failed check is terminal and the registered native feature has
not advanced. See the evidence beside the combined binary in
`/tmp/snajpagent-second-protected-publish.zMsUfGm8/retained/`.
The isolated fixture correction `deae1493` passed the real batch
poll target, executable and style checks. The change removes only
the unused argument and its cast. See
`/tmp/snajpagent-batch-poll-fixture.bYIp5blU/evidence.md`.
Reviewer0 cleared this medium-risk correction in all four lanes.
The next full suite at `deae1493` built all prerequisites and stopped
after 219 s with exit 2. The voice evaluator passed 28 of 29 tests.
The C fixture expects a pending native send suppressed since upstream
`f74f0a2c`. Keep that behavior. Implementer0 owns the test correction
for local queue time, native silence and final result. See
`/tmp/snajpagent-batch-poll-fixture.bYIp5blU/full-check-deae1493/evidence.md`.
The focused evaluator correction `d5caf26b` passed all 29 Python cases,
the linked C fixture, native handoff and ordinary direct voice controls
in a 38 s batch. See `voice-eval-fixture/evidence.md` alongside it.
Reviewer0 (GPT-6.2 Sol/xhigh) cleared `d5caf26b` under all four
medium-risk lanes. Keep the upstream test correction separate at final
review. The existing `tools/voice-evaluation.md` description of the
native wait is stale. The evaluator waits three seconds after local
queue recording. The manual and interface guide are correct. Leave the
unrelated evaluator guide for its owner. The offline full run at
`d5caf26b` passed both fixes and reached the VM channel tests in
2,058 s. It failed the legacy cancellation case during a second
private query while the terminal was waiting to attach. The other
21 channel cases passed. The focused legacy, native and standalone
cases passed in 11.227 s on the same binary. A retained input notice
appeared before a successful query in both workspace cases. The original
timeout remains unexplained. No fixture change or claim of a full pass.
Preserve the partial run and defer another full run until the revised
native series is ready. No adoption or publication. See
`/tmp/snajpagent-batch-poll-fixture.bYIp5blU/{full-check-d5caf26b,channel-cancellation-d5caf26b}/evidence.md`.
At `20b5c098` the native writer matches the actual serving record in
the frozen configuration. The alias `local-proxy` failed before and
passed afterwards in the native app fixture with real local snapshots.
A mismatched record named `codex-lb` still failed. Eight managed and
history cases passed in 39.572 s. Startup retains the exact gateway
guard. A supplementary Office export case failed on both this head
and `d5caf26b`. The Make invocation and enabled features matched.
The old full run stopped before executing the context recipe.
See `/tmp/snajpagent-direct-source.sp1tPomx/{evidence,context-invocation-evidence}.md`.
On the unmodified baseline, LibreOffice generated the PDF and a
fontconfig cache symlink in its work tree. The media scanner rejected
the link. See `/tmp/snajpagent-context-trace.ggsZhmCy/evidence.md`.
Do not weaken the no-follow check. The same files are present in
upstream `a7c2d628`, which was not executed in this comparison.
The context suite is incomplete. Both documented Linux shells supply
this converter and the app enables Office commands. Implementer2 owns
an isolated [compatibility fix](design.md#replacing-the-temporary-source)
for that full-suite dependency. Keep the existing export assertions,
scratch limits, cleanup and rejection of linked outputs. Keep that
change separate from the disposable text-only guest. Limit the fix to
POSIX command conversion. Windows reports other reparse points as links
and retains its strict validation. The text-only guest can
exercise the reviewed startup, attach and history pair without Office.
Final native qualification still requires the complete suite.

The [Office fix](design.md#replacing-the-temporary-source) `21bdc881`
on `d5caf26b` cleared all four high-risk lanes with reviewer0
(GPT-6.2 Sol/xhigh). The existing command runner drains the pipes,
signals the group and reaps and verifies the leader. It does not join
each descendant. I accepted the advisory to state this limit.
The early 90-second wrapper ended before the new regression. The
focused baseline then failed on the cache link. The unchanged full
Linux context test passed in 56 s and store in 179 s with the fix.
See `/tmp/snajpagent-office-cache.y1N2yZ55/{before-focused,after}.log`.
Keep this standalone fix separate in native history. No migration.

Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) cleared
`20b5c098` for the protected writer fold. Apply the advisory in
`design/history-helper.md` at startup generalization. The original
first pair alone does not establish second-pair eligibility.
Implementer3 proved the controller rejects a changed staged digest
before WorkerIssued and the supervisor rejects a renamed profile
under the original digest before snapshot or launch. Restoring the
exact rendered bytes gave one snapshot and launch callback. See
`/tmp/snajpagent-startup-config-proof.E9zIOpHc/focused-controls.log`.
Reviewer0 (GPT-6.2 Sol/xhigh, four medium-risk lanes) cleared these
two Go controls at `0901c555`. On native `b6d454ae` the explicitly
selected alternate provider reached READY, exact first Submit and
four masked rows. Missing or ineligible selection, wrong digest and
wrong cwd failed before READY. The 11 selected cases passed in 59.668 s.
Reviewer0 cleared all four high-risk lanes. The private history guide
now distinguishes first-only evidence from eligibility to extend it.
See `/tmp/snajpagent-startup-alias.eh1FQh1f/evidence.md`.

Implementer4 paired the isolated Go reader `fd3f151b` with `267c07a6`.
The ordinary history package and focused race passed in 3.752 and
5.956 s. Both terminal and SV/1 cases passed in 17.149 s with matching
masked rows, stable IDs and no extra journal writes. The predecessor
refused the wider request. The first run misclassified the fixture's
own terminal cleanup. The corrected fixture reaped both children.
See `/tmp/snajpagent-go-protected-direct.J78TYq2J/evidence.md`.
Reviewer0 cleared the reader in all four high-risk lanes.
The current public constructor still uses
the first pair. A historical page never authorizes a send.

The native [conditional Send](design.md#idle-direct-send-on-the-original-lead)
at `1350e582` passed managed and unmanaged checks in 11.100 s. A due
checkpoint advanced the idle frontier alone and the submitted request
was refused. Only a fresh request admitted the new input. The older
`064eea0b` owner refused the capability. The extra case `7e3c6e6c`
proved the input at the next sequence when a checkpoint followed it.
Both original and passive receipt reads returned the input sequence.
The same fixture passed in 11.348 s. Folded native `67358742` changes
only `design/session-view.md` beyond those tested inputs. The guide
now specifies the exact successor sequence. See
`/tmp/snajpagent-native-submit-direct.fxIfyiD7/final-native-focused.log`.
The retained binary SHA-256 is
`262129e462a512a32879b8591dfae61fa08f5ad68fbf3f7217ad74b9019dd7bd`.
The Go sessionview and inputadapter packages at `664b5b0e` passed
in 0.430 and 0.228 s. Focused race passed in 1.256 and 1.406 s. See
`/tmp/snajpagent-go-direct-send.6YEgVlGD/direct-send-checks.log`.
Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) found an
Important gap. A positive sequence other than the exact successor
of the frozen watermark could pass. Require the exact successor in
both fresh and retained evidence. I checked the direct correction
`c35d4682` and its failing and passing controls. It bounds the original
sequence before adding one. Folded `7d3c9ec1` is identical. Both
packages passed in 0.484 and 0.294 s, race in 1.258 and 1.487 s.
See `direct-sequence-{baseline-final,final}.log` beside the first run.
Reviewer0 cleared native `67358742` under all four high-risk lanes.
Apply the reference advisory at composition. Pending precedes engine
settlement, while the UI can return an immediate scoped rejection.
The upstream revision `076258a3` (folded as `90f2a30a`) carries engine
support independently of the managed goal setting. A standalone native
transport fixture submitted at its first idle frontier with no managed
fields. Ordinary production owners still default off and the supervised
owner still protects its original first request. Three C cases and eight
Python tests passed in 33.284 s, followed by a mechanical initializer
wrap and style checks. See
`/tmp/snajpagent-native-upstream-direct.02HXg9M6/verify-focused.log`.
Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) cleared the
explicit support change. Keep the folded revision. At composition
clarify in `design/session-view.md` that a pre-admission protocol error
need not create a receipt. A refused callback can return a scoped
rejection immediately. Pair the revised binary with the real Go client.

The private native combination `16605a93` on `b6d454ae` preserves
the ordered runtime changes from `90f2a30a`. I checked the two
overlapping history fixture sections and the advisory wording in the
protocol reference. The helper accepts both cwd and write fault inputs.
Both sets of tests ran. Three C executables and 13 Python cases passed
(69.240 s for Python). See
`/tmp/snajpagent-first-protected-native.d6MURzjU/composition-evidence.md`
and the adjacent verification and equivalence logs. The retained
test binary SHA-256 is
`e32a3a56d7a7345eeb480f1882eb7f38089b4cf904d8912331d3813ead055737`.
Its development version includes the temporary build configuration.
The checkout is clean. This combination excludes the separate primary
model and IRC patches. Reviewer0 (GPT-6.2 Sol/xhigh) cleared the
combined startup and conditional input paths in the affected high-risk
General, Risk and Scope lanes.

The private Go combination `174990e1` on `1b22c698` replays the
startup and primary selection tests as `d4806088` and `174990e1`.
The 19 selected cases passed without skips. The unchanged Go overlay
using this source and the retained native `16605a93` recovered input
23 after loss at frontier 22 and refused a stale send after the CLI
advanced 30 to 38. Four actual inputs produced four requests. Only
the terminal's own edit changed the draft. Contention alone preserved
the draft and journal. Both modes passed in 7.373 and 2.986 s. See
`/tmp/snajpagent-private-go-native-pair.CWrRFZfc/evidence.md`.
The compiled Go batch took 71.288 s wall time. Use a watcher for
similar future batches that include compilation.

#### Continuing protected history

The private writer `96bc395b` on `b6d454ae` produced four adjacent
receipts for New, SV/1, PTY and SV/1. Before the fix only two appeared.
A gap still held the suffix and the old readers kept their limits.
The four-turn and predecessor case passed in 7.564 s and nine adjacent
cases passed in 54.679 s. See
`/tmp/snajpagent-repeat-projection.k5VK3iRj/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh, all four high-risk lanes) cleared just the writer.
The existing optional v3 record is unchanged. The private combination
`bfe01539` on `16605a93` produced five receipts, including a conditional
input after a stale refusal, followed by terminal and ordinary inputs.
Uncertainty held further sends. Two C controls, the five-turn fixture
and predecessor, eight neighbors and two standalone controls passed.
See `/tmp/snajpagent-repeat-composed.fBdjU0A8/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh) cleared the overlap in the affected
high-risk General, Risk and Scope lanes. Architect0 specified the
[bounded paging protocol](design.md#protected-paging-across-repeated-direct-turns).
Implementers 0 and 4 own the native helper and private Go reader.
I approved sharing the existing checked binary header extent and, if
needed, extending the native test writer and fixture dispatch to place
cuts precisely at the two byte limits. Retain the real mixed-origin
case. No new journal format or production test switch.

At `4d5b5ee0` on `1b22c698` the private Go transport checks both
the current bound and the older page's frozen ancestor. The typed
fixture counted one child, nine exchanges and 18 pin rechecks.
Progress issued no public cursor or rows. Focused and race passed
in 2.029 and 7.207 s, with the old optional executable omitted.
See `/tmp/snajpagent-go-protected-paging.fbiRcv4k/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh) received this and the separate private
Send caller below at 17:24 UTC and cleared both in all four high-risk
lanes. No history findings. Implementer4 compiled the Go overlay and
listed its single test. See `/tmp/snajpagent-go-live-pager.64ckscVB/README.md`.
Use a fresh live pin at each of the five real idle bounds. The longer
copied-journal case exercises the Reader cursor across append without
claiming a live owner. Native
cuts, byte limits and indexed work have separate checks.

On `bfe01539` the native pager `07c0a0d4`, tree `75771400`, passed the
pinned debug VM build, store, 14 adjacent cases and predecessor.
The mixed five-turn and 72 MiB indexed fixture passed in 30.273 s
after increasing its attempt count and truncating the required frozen
index extent. Both fixture corrections used the same native binary.
See `/tmp/snajpagent-native-pager.emFZJFbk/evidence.md` and `built.sha256`.
The retained executable has the build-time dirty version string and
matches the committed C inputs. Reviewer0 (GPT-6.2 Sol/xhigh, all four
high-risk lanes) cleared it for the Go pair. I accepted the advisory
to clarify the 4 MiB accepted-record budget. Lookahead, dependency
reads and page assembly also cost work. Implementer0 will clarify
the native reference while assembling the independent upstream series
on `8d3d671d`.

The watched `TestRealProtectedPagingPair` passed once in 11.00 s.
I checked the log and exact inputs in
`/tmp/snajpagent-go-live-pager.64ckscVB/pair-result.md`. Native
`07c0a0d4` and Go `4d5b5ee0` held stable masked IDs across five
live stages at sequences 13, 22, 31, 40 and 49 with two fresh pins
per stage, one helper slot and only five fixture provider requests.
The older helper refused paging. On the fixed copy, the real Reader
cursor at 154 returned the same older page after append to 286.
At `e02546b4` the internal Go pool exposes that constructor to Web.
I checked the single forwarding method. The external caller smoke
and two existing controls passed in 0.222 s. See
`/tmp/snajpagent-go-pager-constructor.qJnTUKbb/evidence.md`. Include
the constructor with the paging reader at composition. Reviewer0
(GPT-6.2 Sol/xhigh) cleared the affected seam in all four high-risk
lanes. Assess the caller at Web review. No change to default or grants.

Owner 5 paired the reader and constructor as `1de4aaae` on `95b5a17a`
then added Web paging at `9e3851a2`. Newest carries one selection only
after a separate Send check. Only the private fixture supplies that
check. The installed reader still shows two rows and issues no selection.
Mounted private and ordinary Chromium passed in 3.100 and 24.830 s.
Web/history race passed in 10.694 and 4.635 s. The initial normal run
found a nil assumption in an installed fixture. The corrected assertion
also checks that no selection is issued. Normal Web passed in 6.526 s.
See `/tmp/s5-private-protected-paging.FjPj3uWc/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared the reader replay in all four high-risk
lanes. Two Important Web findings remain. General and Risk require
clearing earlier protected rows and the selected frontier on current
Earlier or repair authority loss, with recovery feedback even after an
overlap contradiction. General and Architecture require the ordinary
visible row anchor on prepend. I checked the current-page and clear
handlers. Owner 5 retains the corrections. In the later Web join
retain a single idle predicate and the real pinned state check from
`a531340e`.

All six Older and repair cases reproduced on the original Web code.
Prepending the tall page moved the visible row 2,831.25 pixels. I
checked the response fence and shared visible row selection in
`b4204400`, folded into `11acfcb4` on `1de4aaae` (tree `a0521f9c`).
Eight focused checks passed with no skips including mounted private
and ordinary Chromium in 4.11 and 25.07 s. See adjacent
`paging-review-correction-evidence.md`. Reviewer0 (GPT-6.2 Sol/xhigh)
cleared both findings in all four affected high-risk lanes. I accept
the General advisory that the current test calls refresh after Retry.
Verify click-driven recovery directly when composing the browser.

The [live history brief](design.md#live-assistant-text-from-committed-response-fragments)
distinguishes the last proved closed page from one pending, active or
interrupted direct turn. A final annotation can invalidate a closed pair.
The native reducer fixes the identity, bytes and offsets of committed
public deltas. A separate live proof may authorize a bounded masked
prefix independently at publication. Later annotations stop advancement.
Only a verified close can attest a durable reply. The existing display
and snapshot-only output confer no authority.

Owner 2 delivered `3e0781f0` on `5416977d` (tree `fa90ea87`). A
native viewer needs a masked preview without opening credentials.
The producer checks the complete frame and acknowledged bytes from
the same item in either order. The decoder now withholds preview when
an SSE name would otherwise conceal a malformed event type. I checked
the join and the verification record. Five held loopback cases passed
in 0.749 s, including a failed append. Six prior closed-history and
receipt tests passed in 49.677 s. The VM-on build and focused decoder
checks passed. VM-off affected objects and decoder passed. The full
VM-off link failed in both the candidate and `5416977d` because
`ui.c` references `snag_view_conversation_read` without its provider.
See `/tmp/snajp-native-preview.Qm8X8z6j/evidence.md`. Keep that
79 MiB private checkout and records for review and composition.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) found one Important
General and Risk issue. I checked the direct request and response
gates. The request excludes prior response and conversation context.
The preview still accepts a creation event declaring either one.
Require absent or null references for preview, preserving ordinary
decoding. Keep the passive read and publication closed. No new journal
record or exposed field.

I accepted `a85a679b` folded into `a289029d` (tree `a11686ac`).
The decoder now checks both nested references independently before
crediting any bytes. Four non-null cases failed on the parent. Both
decoder profiles, five held responses and adjacent recovery, batch,
VM public and style checks passed in 183 s. See
`/tmp/snajp-native-preview.Qm8X8z6j/created-context-correction/evidence.md`.
Owner 2 retains the agreed order of post-cancel input before the live
snapshot because the two changes share native app state.

The held standalone SV/1 test on `a289029d` saw the same original
owner finish a user cancellation, return to idle at sequence 10 and
reject a fresh request as busy. At `7db88ec3` (tree `26906238`) the
live engine distinguishes that completed cancellation. I checked the
interrupt states, admission condition and reference wording. Six
Session View cases passed in 10.854 s including one fresh input at 11.
The existing managed case passed in 11.128 s. The VM-off app object and
style passed. The second watcher could not read its assignment and
launched nothing. The parent monitored one green batch directly.
See `/tmp/snajp-direct-reentry.Yxnatcop/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh, four high-risk lanes) cleared the behavior.
I accepted two advisories. My original wording overstated the pause.
Retry, timers and goal continuation are deferred. The armed user queue
and incoming IRC can still run. Restore the standalone transport guard
for direct application-only test runs while requiring the built
transport in dedicated checks. I checked the correction folded as
`76691d49` (tree `ddf64dc0`). Without the fixture the old case raised
FileNotFoundError and required termination. The corrected one skips
as expected. With the supporting transport it passed in 2.968 s
without skips. See `advisory/evidence.md` alongside the original.
Owner 2 is implementing the passive live viewer in
`/tmp/snajp-direct-tail.aWFEICLL/native` on that fold. I supplied
the release note and manual text for the Native semantic endpoint.
Protected history across cancellation still needs separate coverage.

Native `cb1df24f` on `76691d49` (tree `f86ac0ae`) lets a passive
viewer reconnect at an exact published watermark. I checked the
reply shape, terminal conditions and test evidence. Five managed
loopback cases passed in 43.005 s and two ordinary and legacy controls
in 3.019 s. The VM-on build, VM public and batch fixtures, two VM-off
objects, style and manual render passed. The parent watched once after
the final utility failed to launch. The VM-off configuration cleared
the tested executable. See `/tmp/snajp-direct-tail.aWFEICLL/evidence.md`.
A portal reader needs fresh proof even
at an unchanged watermark. Loss of native authority may produce no
new event for an already answered peer.

Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) found two
Important publication races in `cb1df24f`. I checked the snapshot
and presentation loop. An input flush can advance the watermark
before the provider frame has been classified. The old preview then
persists at the new watermark. A queued revocation can also arrive
after the presentation loop has written another slice of an earlier
reply. I accepted the [ordering fix](design.md#live-assistant-text-from-committed-response-fragments).
Owner 2 will publish the new watermark after the whole frame settles
and close access before the next write or shutdown. The presentation
thread remains the sole writer.

Owner 2's `8269a45f` folded into `2d5fd7ae` on `76691d49` (tree
`c8d4a3a6`). The original reentrant test failed before the fix. On
the correction the VM-on build took 158.923 s. Batch, session and UI
fixtures, reconnect (4.651 s), passive observer (1.513 s), style,
manual and affected VM-off common objects passed. A forced VM-off
build of the excluded `session_view.o` failed on header stubs.
See `/tmp/snajp-direct-tail.aWFEICLL/timing/evidence.md`.

Reviewer0 (GPT-6.2 Sol/xhigh, four affected high-risk lanes) found
three Important issues. I checked the active input, append lease and
hello paths. The interactive `/skills` command can publish an unsettled
watermark. A storage failure can release the append lock before
closing the stream. Active `/exit` can repaint before closure. Even
ordinary hello now takes the storage lock. Owner 2 has the correction
for all three, including deterministic checks of both loss cases and
ordinary progress. A preceding read-only clarification timed out on
its original ID. The review correction has a separate confirmed turn.
Keep pairing on hold until these findings are resolved.

On `2d5fd7ae` the real commands, append fault and ordinary hello
controls all failed. I checked the shared engine refresh, one-way
closure during the append lease, early exit and ungranted hello in
`1e02f2a5`, folded as `e1edebdc` on `76691d49` (tree `8c9bfab9`).
A separate short mutex protects each eligible fragment. The 171 s
batch passed the VM-on build, four C fixtures, actual reconnect and
passive viewer (4.578 and 1.513 s), changed common objects VM-off,
hooks and style. See adjacent `timing/review-fixes-evidence.md`.
Reviewer0 has the affected lanes for the new locking.

Owner 5 delivered the private Go reader `65887aa9` on `fa37e567`
(tree `0734e49e`). I checked the one-request path and comparisons of
owner, watermark and current turn. Scripted Unix peers exercised
the frozen `cb1df24f` wire. The sessionview tests passed 52 cases
and 272 subtests per mode in 0.928 s normally and 3.473 s with race.
See `/tmp/s5-private-direct-tail.0rq2uZEh/direct-tail-evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) found an Important
difference from the durable reader. The decoder accepts controls the
native producer converts. I compared both readers with `vm_public.c`.
Reject C0 apart from tab and line breaks, DEL and C1 in both fields.
I accepted the advisory to reference the wire guide and use a realistic
clipped example. Owner 5 will correct this after the Goals view.
I checked and accepted the direct correction `a4f9f4d1` folded into
`4a221fc6` (tree `b3f3edcc`). Both fields now use the durable reader's
control predicate. The method points to the native wire guide.
The old reader accepted ten invalid samples. The corrected sessionview
passed 53 cases and 284 subtests in both modes, 1.033 and 3.628 s.
See adjacent `direct-tail-controls-evidence.md`.
Actual native pairing awaits the publication fixes.

#### Upstream source and adoption

SSH confirmed upstream master and staging at `8d3d671d`. The initial
composition in `/tmp/snajpagent-native-assembly.XXTJOfip/native`
kept the upstream IRC behavior and both Unreleased entries. The only
overlaps were in the changelog. The 20-commit assembly `bf9893b9`,
tree `b058785f`, matches the independent aggregate with the approved
budget wording. See `commits.tsv`, `correspondence.log` and `evidence.md`
beside that checkout. The combined pinned build, C IRC including loopback
stress (382 s), upstream nested working directory, Office context (58 s),
batch, direct and primary controls passed. The ordinary subscription
fixture initially ran the production binary, which refused through the
closed loopback proxy. It passed on the matching test transport. The
remaining five managed history checks, default store (181 s), changed
style and whitespace passed. The build remains in `retained/` there for
pairing. Keep the original guest and pager executables for their consumers.
The combined series review and full suite remain open.

The two goal commits replayed as `7c48bbc0` and `19ff8d6e`.
While checking the lean build, owner 0 found a missing declaration
when VM support is off. Upstream `8d3d671d` compiled the UI object.
`bf9893b9` and `19ff8d6e` failed at the same result callback.
The original pause commit introduced the call and primary selection
renamed it. I returned this regression to owner 0 to correct the
owning commits and verify both configurations before series review.
See `goal-*.log` beside the private assembly. The installed fixture
uses the VM-enabled build.

The pre-pause parent `530c699e` compiled and `5aad7ec7` reproduced
the failure. I checked the eight-line inactive-VM counterpart to
the control result callback. Owner 0 folded it into `fe613ce1` and
the rename into `718295ef`. VM-off UI and app objects built at
both and at the final `b80452fa`, tree `c12ae450`. VM-on
`make -j8 WITH_VM=1 all` passed in 28 s. The pause, selection and
edit controls passed in 10.764 s. The earlier merged goals at
`19ff8d6e` passed the two VM-on modality configurations, ordinary and
managed cases and manual render. Its only difference from the final
tree is the inactive header. See `goal-assembly-evidence.md` and
`vm-off-commits.tsv` beside the assembly. Retain the exact executable
in `retained-goals-fixed/` for the consumer pairing. I assigned
reviewer0 (GPT-6.2 Sol/xhigh) all four high-risk lanes on the full
22-commit candidate from `8d3d671d` (81 files, +13,281 and 470 removed)
before the longer suite. This private source has no deployment or
upstream submission authority.

Reviewer0 found no further combined runtime defect or native dependency
on portal policy. The General and Scope lanes blocked the series because
the Daybreak commit `efc9bea6` changes the request builder signature
before its batch cancellation fixture catches up at `48dd7c6c`. I checked
the exact fixture delta and returned it to owner 0 to fold at introduction
and test there. I also accepted the General and Risk advisory on
`design/session-view.md`. A reload attempt, even if rejected, disqualifies
all later protected pairs on that owner. Earlier proofs keep their bounds.
Preserve the other units and prove the only final delta is this sentence.
No migrations or repeated update streams. Hold full verification until
this correction passes.

I accepted both narrow corrections in `5416977d1cda6bb88510d5bc5e458955775df193`
(tree `44e4b5a2`). The Daybreak introduction `1d84f16d` has the full
`48dd7c6c` tree. The old introduction failed with the ten-argument stub,
and `tests/test_batch_poll` now builds and passes there. I checked the
correspondence for the 21 commits and the only final delta from
`b80452fa`, the approved reference sentence in `34cb7da1`. The final
VM-on build passed in 28 s, as did style and whitespace. No new behavior
or review boundary. See `/tmp/snajpagent-native-assembly.XXTJOfip/review-correction/`.
Owner 0 started the full native fixture target at 19:08 UTC on the private
corrected branch. See the adjacent `full-check-5416977d/` for the pinned
environment, actual run, inputs and recovery evidence.
The pinned `make -j8 WITH_VM=1 check` exited 2 after 2,010 s at
19:41:46 UTC. Earlier recipes passed with five skips. VM channels
passed 21 of 22. The legacy cancelled draft case again timed out at
the second private query, line 122. The native journal case passed.
The notice proves retention of the input, without confirming whether
the editor received it. Later Office, compact, transport, storage,
history, CLI and static recipes did not run. Owner 0 confirmed teardown
including a leftover disposable owner from another case. Retain the
743 MiB build, 62 MiB shell residue and `full-check-5416977d/dev-shell-1-link`
through diagnosis. Owner 0 has a focused frame and editor trace with
the original deadline. No unchanged full rerun.

The isolated pair reproduced the legacy failure on the instrumented
`5416977d` in 55 s including build. Both frontends acknowledged frame 1
and saw the matching PTY marker. In the legacy case all 22 bytes remained
queued at the five-second deadline and after ten seconds. The selected
pane was still anchored in history. The native control confirmed paint
and flushed input at 219 ms, then painted the private route at 331 ms.
I checked the trace and the two Insert paths. Owner 0 is testing a
return to the live viewport on successful explicit Insert from history.
Leave ordinary attachment and the paint checks intact. Keep the 94 MiB
diagnostic and failed synthetic state in
`/tmp/snajpagent-channel-frame.TPuSaZmc/` through that regression.
No remaining diagnostic process.

The native Insert fix at `a4335cac`
on `5416977d` (tree `7a5fbb5f`) restores live follow only when the
editor accepts the transition. The regression fills 48 side-room
rows, pins the viewport and keeps the original query deadline. I
checked the attach result paths, changed test and offset comparison.
The parent remained 126 rows above the live prompt in all 48 samples.
The candidate reached offset zero, confirmed paint and flushed the
22 bytes at 247 ms. The private prompt appeared at 404 ms. The
uninstrumented build passed the presented-audio control, four channel,
six terminal and three control cases without skips. The watcher took
197 s with trace overlays. See
`/tmp/snajpagent-editor-follow.mVlm8fNI/evidence.md`. Retain its
248 MiB of build and trace data and exact binary for independent review
and stack assembly. The documented behavior already matches the fix.
Reviewer0 (GPT-6.2 Sol/xhigh) cleared all four high-risk lanes.
The attach error paths received source review. No protocol change.

The separate VM-off link failure also occurs on upstream `8d3d671d`
with the same lock and configure inputs. The pinned
`./configure --debug --without-vm --require-av --require-pdf --require-audio-device`
and `make -j5 snajpagent` reached the failed link in 29.518 s.
I checked the diagnostic and the typed and routed UI branches.
The VM-off object still calls the omitted Session View decoder.
Owner 2 is correcting only that routed path and adding a permanent
lean build regression. See `/tmp/snajp-upstream-vm-off.kIHJOeuU/evidence.md`.
The diagnostic worktree and its 35 MiB of build data are gone.
I checked `63f00d74` on `5416977d` (tree `05a6b595`). The enabled
route and draft check remain together. The lean test now inspects
the compiled UI object for the omitted decoder. The original failed
that regression. Linux passed the full VM-off executable link in
29.913 s, the feature boundary, typed IRC, 19 lean compiles and
symbol check, plus the enabled build and two routed controls.
Reviewer0 (GPT-6.2 Sol/xhigh) cleared General and Architecture for
this low-risk build correction. Other platforms remain untested.
See `/tmp/snajp-vm-off-guard.DwxsyTxj/evidence.md`. Build data cleaned.

Owner 0 combined the reviewed fixes at `77e6a582` (tree `0562addd`)
in `/tmp/snajpagent-native-assembly.XXTJOfip/native-suite-combined.2FdZ8Inn/`.
See `quick.log`, `lean-inherited*.log` and `fixture-red-prereqs/`.
The 205 s batch passed VM-off link and IRC, 19 lean compiles with
resident voice off, VM-on build and all four channel cases. I checked
the nested Make failure. The default shell enables resident voice while
the lean and portability fixtures explicitly disable its audio device.
All 19 nested probes and the recursive configuration test failed.
Keep the override local to those audio-off fixtures. Separately, the
Linux static ELF fixture could not link libc. Check the matching pinned
static output before changing any source. No full run started. Retain
the combined binaries for the suite and package qualification.

The two one-line fixture corrections in `1bad7b3d` (tree `a69f0e00`)
passed the same nested Make and Python controls with resident voice
enabled in the parent. See the adjacent `evidence.md` and `audio-off/`.
The locked static archive fixed all three unchanged Linux closure
tests in 1.630 s. Retain the aitherdev root
`static-prereq/glibc-static-static` in the same directory for the suite,
output `/nix/store/pfvj5ldwnw4mpiai1pg1ays9sjpqh3bv-glibc-2.44-57-static`.
Use it only for the dependency closure recipe. The 77e6a582 probe
binary remains separate from the new versioned build.
Reviewer0 (GPT-6.2 Sol/xhigh) cleared General and Architecture for the
low-risk test change and checked the two reviewed fixes together.
All 21 prior commits and Insert remain exact. The VM-off replay
matches the reviewed patch. No migration or pin change. Owner 0 has
one full fixture run after checking the actual closure recipe with
the scoped library path. Keep all normal build flags and assertions.
At `1bad7b3d` the real recursive `depclosurecheck` passed in 43 s
including normal build invalidation. An external Make include sets
the private library path for that recipe alone. The parent and
dependency kept their usual paths. Three Linux tests passed, three
Darwin cases skipped. All 117 dependencies resolved. See the adjacent
`full-check-1bad7b3d/` for the separate versioned binary
(`d440fc32…`), its build inputs and the full `make -j8 WITH_VM=1 check`
attempt. The prior 2,010 s run stopped before all later recipes.

The `1bad7b3d` run from 20:48:26 to 21:18:28 UTC exited 2 at
Makefile line 560, before the previous failure at line 564.
`tests/test_vm_terminal.py` ran 60 cases in 258.642 s with one
failure and one skip. I checked the second save at line 1810.
The resumed pane showed the expected offline draft and retained input.
The test never saw “Workspace saved”. The durable result is unknown.
Owner 0 has a focused diagnosis before any new full run. See
`full-check-1bad7b3d/check.log` (SHA-256 `ad55f73f…`).

The retained and traced binaries reproduced the same failure in
38.064 and 38.062 s. I checked `pending-save-diagnosis.mjm3JcFb/traced/vm.trace`
beside the assembly. The explicit save and sync succeeded, the notice
was drawn and attachment replaced it 8 ms later. The pane test samples
every 20 ms. One pending input remained saved. Owner 0 has a narrow
fixture correction to separate the two notices and verify the saved
entry without changing the product, timeout or recovery assertions.

At `c5197ef7` on `1bad7b3d` (tree `56994c89`) the test waits
for the existing attachment notice before the second save. I checked
the original timeout and visible confirmation and the new equality
check for the single pending entry. The five uninstrumented cases
passed in 21.074 s with zero skips on the unchanged binary. See
`pending-save-diagnosis.mjm3JcFb/fixture-fix/evidence.md`. Reviewer0 (GPT-6.2 Sol/xhigh, low-risk General
and Architecture) cleared the correction. I accepted the evidence
advisory to link the earlier capture proposal to the actual solution.
The earlier diagnosis now links the correction. At 21:44:50 UTC owner 0
started `make -f <external copy> -j8 WITH_VM=1 check` at `c5197ef7`.
The verified copy (`34a39b18…`) omits 58 passing recipe commands through
`test_vm_control.py`. It keeps prerequisites, version invalidation,
VM conditionals, the entire terminal recipe and remaining commands
through sizecheck. See `continuation-c5197ef7/` beside the assembly.
The passing prefix belongs to `1bad7b3d`. The final combined candidate
still needs the full suite.

At 22:14:46 UTC the continuation exited 2 after 1,796 s.
The 60 terminal cases passed with one skip in 222.927 s and all
22 channel cases passed in 61.768 s. The continuation passed through
clipboard transfer with 11 skips. In `test_upload_client.py`, eight
passed, four skipped and two errored. The original upstream fixture
does not handle ENOENT on a nonleader task and assumes `/bin/sleep`
exists. I checked the two paths. Owner 0 retired the leftover fixture
owner, verified cleanup and is fixing the tests. Recipes 595 through
671 remain unrun. See `continuation-c5197ef7/evidence.md` and
`check.log` (`aac5e45d…`). Retain the 743 MiB build and 56 MiB of
copies, including binary `43c8e9a6`, for the integration checks.

In `9cdc67da` on `c5197ef7` (tree `352e87a9`) the fixture refuses
unavailable process descriptors and resolves sleep on PATH. It
registers cleanup before creating the unrelated sibling. I checked
the original assertions and the Linux and Darwin teardown paths.
With the exact retained binaries, including the initially missing
reader, ten cases passed and four skipped in 19.288 s. A separate
injected failure cleaned up the owner, PTY and root. Darwin remains
untested. See `upload-fixture.hOVmjjlw/evidence.md`. While reviewer0
reviewed the unrelated New worker, the mandatory review fallback
selected installed delegated reviewer GPT-6.2 Sol/xhigh in standalone
thread `01a26c68-ca2d-74e1-9fa3-4b813be5686b`. All four high-risk
lanes covered teardown identity and cleared the fixture without
findings. I released one continuation from the entire upload recipe
through sizecheck on the reviewed commit. It began at 22:44:22 UTC
on December 12. See `continuation-9cdc67da/`. The external Makefile
omits 58 commands passed on `1bad7b3d` and 30 on `c5197ef7`.
The original prerequisites, directives and remaining commands apply.
Preserve earlier results under their own revisions.

The continuation stopped at 22:53:09 UTC after 527 s. Upload passed
14 cases with four skips in 19.250 s and download 22 with five skips
in 40.206 s. The remote terminal recipe ran 49 cases in 260.360 s
and failed three options for `test_mosh_remote_command_options`.
I checked `check.log` (`7addbcbb…`), the fixture and the wrapper.
The stock launcher uses an absolute OpenSSH binary, bypassing the
recorder on PATH when SSH is implicit. Resolution of `snajpadev`
failed in each case. The logs show no established peer. The two
explicit variants passed. Owner 0 confirmed cleanup and retained
binary `83f74ecd…`. Supply the recorder explicitly to every variant,
use numeric loopback and preserve argument assertions. Do not retry
the original. Recipes 597 through 671 remain unrun.

I checked the corrected five variants in `1bc7d98a` (tree `ad258517`),
on `9cdc67da`. They preserve both SSH spellings and the command
assertions. All five passed in 7.065 s with the same Mosh wrapper
and fixture binaries. See `mosh-option-fixture.mncyDRHs/evidence.md`.
While reviewer0 reviews HTTP publication, the installed delegated
reviewer role supplied GPT-6.2 Sol/xhigh in fresh standalone thread
`01a26c7d-65ab-7670-a3a4-491ca9a4db60` for the four high-risk lanes
covering isolation of the remote terminal test. Review cleared the
change. The adjacent fake launcher still checks implicit arguments.
I released owner 0 to continue the whole remote terminal recipe
through sizecheck on the reviewed commit. It began at 23:06:57 UTC
on December 12. The external Makefile omits only 90 earlier successful
commands, preserving lines 596 through 671. Retain earlier results at
their original revisions. See `continuation-1bc7d98a/`.

The separate native goal reader `7ba8f9f8` and idle edit `f9566bf6`
on `16605a93` passed store, controller, draft, six focused SV/1 cases,
six adjacent cases, three timers and three managed controls. I checked
the rendered-source wording including the unlocked replacement. The
operator edit uses the existing reducer and resets the new ID's count.
Managed edits must carry accounting forward. See
`/tmp/snajpagent-native-goal-edit.RNilVpwz/{check-write-*.sh,write-*.log}`.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) cleared the ordinary
native read and edit. The private read does not broadcast text. A new
owner cannot attest an earlier request from goal lineage alone. Owner 0
is combining both commits with `bf9893b9` before series review. Owner 2
completed the private Go read client `5f334673` on `1b22c698`.
The sessionview package passed in 0.812 s and focused race in 3.574 s.
After draining PTY output and waiting for the updated revision in the
disposable fixture, the real ordinary pair passed in 9.529 s. It read
64 then four rows and the maximum escaped fields. A CLI lock advanced
the revision from 139 to 140 and invalidated old page and field reads.
See `/tmp/snajp-go-goal-read.pcuZMkQu/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared the Go client in all four high-risk lanes.
The caller owns traversal and fresh authorization. No new goal
authority in the portal.

Owner 1 added the independent optional Go directory contract at
`cbe1016b` on codex-web `438dea11`. I checked the separate page and
field operations, nullable and bounded values against the native reader,
and `docs/reference.md`. The singleton stays independent. Expired
observations require restarting the traversal. Normal backend and
conversation checks passed in 0.015 and 0.198 s, focused race in
1.076 and 1.337 s. See `/tmp/codex-web-goal-consumer.P4Gumk/`.
Reviewer0 (GPT-6.2 Sol/xhigh) cleared all four high-risk lanes.
I accepted the General and Risk coverage advisory. The representative
reader rejects every continuation and asks for a listed parent ID in
the missing-ID case. Use a genuinely absent ID before publishing.
Test full traversal, wrong identity, stale continuation and current
missing ID at the actual adapter join. External unkeyed Operations
literals would need updating. No HTTP handler or managed grant yet.
I checked the only publication delta, which makes the listed parent
readable and tests a distinct missing ID. The clean dated branch and
SSH head reached `c13ff0a5` on `438dea11`. Master stayed at `662375a6`.
Normal backend and conversation passed in 0.024 and 0.213 s, race in
1.077 and 1.700 s. See `/tmp/codex-web-goal-publish-{normal,race}.log`.
Runtime CI observer `642f9495-6f99-4523-ad2a-d01ae2ae9cec` confirmed
[Check 49017587277/1](https://github.com/aither64/codex-web/actions/runs/49017587277/attempts/1)
passed. The portal pin is unchanged.
I accepted [the independent shared and adapter read units](design.md#typed-native-goal-reads-and-an-exact-operator-edit).
The directory requests metadata only. A selected field needs its own
permission and presenter. Preserve signed 64-bit counts in the browser
and recheck the original observation. The plain singleton stays intact.

Owner 3 replayed `5f334673` as `b57f9321` on `fd34ae71` and added
the private projection `64946a36` (tree `44b90feb`). I checked the
page and field checks and the actual two-page result. The disposable
module override used `c13ff0a5`. The tracked pin remains `438dea11`.
Fourteen focused cases passed in each of normal and race modes.
The native `f9566bf6` run passed in 10.035 s. It read 64 then four
distinct entries, maximum fields, an explicit null and a genuinely
absent ID. A CLI lock invalidated both old tokens before another typed
request. Twelve passive connections issued ten typed requests. The
controller, journal and inventory stayed unchanged. The check script
exited zero before the login shell's logout diagnostic returned 127.
See `/tmp/snajp-goals-projection.jNFpf3RG/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared all four high-risk lanes. A compatible
shared pin and installed caller remain necessary. No managed grant.

The shared GET at `586c6e7d` on `c13ff0a5` passed Go normal and
focused race, Node syntax and 30 browser checks. I found that a
presenter could change a missing optional field to text or erase
one. All four cases for blocker and wait returned 200. Owner 1
corrected this in the single fold `5652fca5` (tree `422f0c77`).
I checked the new presence comparison and `docs/reference.md`.
Focused Go normal and race passed in 0.022 and 1.103 s. Browser
inputs are identical. See `/tmp/codex-web-goal-get.Lkzjxa/` for the
logs and recovery ref. Reviewer0 (GPT-6.2 Sol/xhigh) covered all four
high-risk lanes. I checked and accepted both Important General and
Risk findings. Browser validation can coerce a null or array into a
valid-looking scope or ID. Reject those values before comparing them.
Check cancellation before classifying a reply or handing text to the
presenter, including late missing and stale results. An advisory concerns
HTTP/2 requests declaring zero length with a still-open stream. Keep
the current read-only handler and check framing at actual ingress before
exposure. Existing HTTP/1 checks cover positive lengths and chunking.

I checked `94671ad3` folded into `7c5646e7` on `c13ff0a5` (tree
`1fc28894`). The browser now checks string types before comparisons.
The handler checks cancellation on return from both reads, before
passing text to the presenter or classifying missing and stale results.
The focused regressions failed on the parent. Go normal and race
passed in 0.025 and 1.085 s and all 30 browser cases passed. See
`/tmp/codex-web-goal-get.Lkzjxa/evidence/`. Both direct fixes accepted.
I accepted [the private read brief](design.md#typed-native-goal-reads-and-an-exact-operator-edit).
Pair the shared client and handler with the existing ordinary owner
on `64946a36` using a temporary dependency override. Open Goals to read
one page, then request the next page or one permitted field explicitly.
Keep the current editor and draft intact. Installed use needs separate
managed read support, field protection and a framing check at actual
HTTPS ingress. The private pair follows the paired New and Send work.

At `638e99f6` on `64946a36` (tree `52666b30`) the private view
uses the existing Goals dialog and explicit page and field actions.
I checked the capability split and view clearing. I supplied the UI
wording. The pinned Chromium and Go test with the temporary
`7c5646e7` override passed 26 checks in 16.445 s. The fixture
uses the real shared client and controlled directory responses.
The private base needs the override to compile. The tracked
`438dea11` lacks the directory types. See
`/tmp/s5-private-goals-directory.4hwizeBC/goals-directory-evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) identified
an Important gap. If only field permission ends, the displayed
text and late reads survive a directory refresh. I checked the
shared predicate and returned this to owner 5. Clear the field and
its controls while preserving the admitted page. I also accepted
the advisory on keyboard focus and keeping Close within reach on
a narrow screen with 64 rows.

The original failed both controls. In `464cf944` folded into
`b45a926c` (tree `fc52cbb4`) I checked the synchronous field grant,
abort and refusal paths. A current 403 retires the field for this
page. All 27 checks passed in 22.992 s including the narrow touch
layout and keyboard focus. The parent watched once after the utility
failed to read its assignment. See adjacent
`goals-field-correction-evidence.md`. Reviewer0 cleared General,
Architecture and Risk on the final fold. I accept the remaining
advisory. Mount the directory once on a fresh dialog. Renewing field
access requires a newly rendered page. Document this at the private
API when composing the caller.

At `44a03557` on `7c5646e7` (tree `a340deb7`) the shared
WorkerProvider handler accepts an empty default only with a complete
explicit selection. A completed result must match the requested
provider and each supplied setting. I checked both predicates and
provided the adapter reference wording in `docs/reference.md`.
Pinned conversation tests passed in 0.030 s normally and 1.148 s
under race. The backend package compiled with no matching tests.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) cleared behavior
and history. I accepted the General advisory to limit the corresponding
Go comment to completed results. Failed operations may still carry a
committed destination. See `/tmp/codex-web-goal-get.Lkzjxa/repo`.
I verified the comment-only correction `dd728514` and fold
`93424543` (tree `b770e0b4`). The focused conversation tests passed in
0.018 s normally and 1.109 s with race. The dated SSH branch advanced
from `c13ff0a5` via `7c5646e7` to `93424543`, leaving master at
`662375a6`. Runtime observer `c867e509-b135-4df0-9204-17c973ae333a`
confirmed [Check 49030608301/1](https://github.com/aither64/codex-web/actions/runs/49030608301/attempts/1)
passed. Owner 1 has the [private handler pairing](design.md#private-managed-provider-operation-for-the-original-ready-lead)
while owner 3 finishes Stop. Popup and installed policy remain separate.

In `39ad40c7` on `fa37e567` owner 1 exercised the four shared
provider operations and attested Unix fixture peer, with a temporary
`93424543` override. The selection suite passed in 2.321 s and the
focused race case in 2.162 s. The tracked dependency skipped this
case. I checked access loss and the skip. Before review remove the
environment switch and test withdrawal after admission, through
publication. Keep the fixture private until the compatible dependency
is selected. See `/tmp/snajpagent-provider-handler.kTiO9X/repo`.
The controlled `TestManagedPrimarySharedProviderPublicationGap`
reproduced a 200 with provider details after authority ended between
the client's return and HTTP serialization (0.102 s). I verified the
order in `conversation/handler.go` and `worker_provider.go`. The shared
handler verifies before dispatch. The managed Web caller must retain
the original authority and withhold the response on loss through flush.
Keep the reproducer for that pairing and installed access disabled.
See `/tmp/provider-handler-publication-gap.evidence.md`. I checked
the removal of the skip in `489a4c77` folded into `9d7347fe`
(tree `1207f9e0`). On the same shared override the private suite
passed in 2.444 s and targeted race in 2.131 s. The adapter,
ownerlaunch and sessionview cases passed on the fold in
2.364, 0.034 and 0.080 s. The HTTP publisher remains separate.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) found an Important
coverage gap. The fixture removed the live owner as well as the write
grant, so a failed observation could also explain the 503. I checked
both paths. Retain the lost-owner history proof and test denial with
the live peer available. I accepted the direct correction `00f47ab5`
folded into `df1a70fb` (tree `57881cc5`). The original read succeeds
after owner loss. With the peer restored, the denied POST gets typed
`provider_unavailable` with no admitted change, new store row or
extra frame. The corrected subtest passed in 0.138 s and the full
four-method test in 0.400 s and 2.066 s with race. The dependency
remains a temporary override.
I accepted the [publication design](design.md#private-managed-provider-operation-for-the-original-ready-lead).
Owner 5 delivered `64ed3292` (tree `e334a4c9`) on `fa37e567` with
the same temporary shared module. One private JSON response is
limited to 512 KiB. After producer cleanup the publisher checks the
original grant under fresh locks through a bounded HTTP/1 flush.
Normal and race runs each passed ten cases and 60 subtests in 9.518
and 23.159 s. The owner monitored the single run after the watcher
assignment failed. See
`/tmp/s5-private-provider-publish.3DX0sY9L/provider-publication-evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) found two
Important HTTP/1 issues. I checked the early exits, staging, write
and finish paths. A rejected request can leave an unread body beyond
the deadline, or 100 Continue can block before the write deadline.
Without a fixed response length, Go can write the final chunk after
the protected flush and release. Owner 5 confirmed the same limits
in history and Send. Existing tests stop at the first wire write or
inspect a complete reply without checking when the last write occurred.
Hold for bounded request cleanup and complete response framing on a
real connection. Owner 1 has the independent prompt Pending correction.
The Web pairing with an attested peer follows both corrections.

The private IRC change `1292f859` on `b6d454ae` in
`/tmp/snajpagent-irc-opaque.guohD6/native` passed the managed stream,
join refusal, room and rejection cases. The new name failed on the
original code. Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes)
held the broader input grammar. A closing bracket ends the existing
history header. The reader also searches for `event=` in that header,
so a field inside the endpoint can shadow the actual event. Constrain
the new names and run the opaque positive from the default test path.
Keep legacy identity bytes, the TCP grammar and the history format.
I checked the direct correction `f097c06c` and fold `15cd80de`
(tree `4048d241`). Both constrain the namespace to ASCII letters,
digits, dot, underscore and hyphen, then one slash and 32 lowercase
hex digits. The leading character and case of the namespace need no
extra restriction for the existing header. The new positive is now
on the default Linux path. The old validator failed the rejection
case. Full and focused IRC, join refusal, room and style checks passed.
This closes the finding and advisory. The upstream `8d3d671d` check
establishes patch applicability after the connected-stream prerequisite
only. Recheck the combined build before delivery. No new namespace may
be written until older readers are excluded. See
`/tmp/snajpagent-irc-opaque-fix.SAahDs/evidence.md`.

The earlier [private Send contract](design.md#idle-direct-send-on-the-original-lead)
passed real native and Go pairing. Implementer4 observed 13 to 14,
then 22 to 23 across a lost reply. Passive lookup preserved the original
receipt after reacquisition. Terminal work moved 30 to 38 and the stale
request added no event. Four inputs produced four fixture responses.
The predecessor `064eea0b` refused the new request. Drafts survived.
See `/tmp/sv-direct-pair.2X2XE87A/{evidence.md,paired.log,draft-controls.log}`.
The watcher failed before launch and the parent ran the one batch.
No installed admission or continuing browser history proof yet.

#### Prior Web landing and retained readers

Reviewer0 held the read-only Web landing on `d9615ea5` in the same
four lanes.
Strict discovery `fbab54d1` and issuer `03518ea4` passed mounted HTTP,
browser module, cold retained receipt and race checks. Sixteen repeated
dashboard reads opened no helper or live owner and issued no grant.
Implementer5 reproduced three Important findings and corrected them at
`b55671e3` and `bf54ab2f`. Reviewer0 cleared the incomplete archive
check, independent Work links, bounded maintenance reads without
historical subprocesses, counts and empty state. A final Important
case was a busy notice followed by grant retirement on the same tab.
Identical connection errors left Retry pointing to the old scope.
I accepted the direct correction after checking the exact diff and
the failing and passing single-tab regression. The client now handles
retirement once and reopens the session only on explicit Retry. Browser
and asset checks passed in 1.488 s. See
`/tmp/s5-read-composition.V4O25g/retry-direct.patch` and adjacent logs.
Focused Web, session and maintenance passed (10.932, 0.154 and 0.271 s),
as did Chromium and Firefox dashboard controls (17.899 s) and the
focused race checks. See
`/tmp/s5-original-lead.QFnX5AgD/landing-review-checkpoint.md`.

The confirmed session DELETE reproduction at `8076e90c` removed a
selected attachment while its UUID remained active, blocking a sole
cold opener. Implementer2's `18a3fd88` guards the final catalog update,
allows deletion after durable compaction and defers only a proved
predecessor tombstone on cold open. The peer HTTP and paused recovery
controls, scoped cleanup, Web and uploads tests and uploads vet passed.
The exact final batch took 2.627 and 0.472 s. See
`/tmp/snajp-creation-writers.0g6vENPr/writer-fifth-review-evidence.md`.
Reviewer0 confirmed the file DELETE correction but held `18a3fd88` in
the same high-risk lanes. Whole-session deletion can remove the claim
while the active UUID still depends on it. Three Important cases concern
global reclamation of a different session's held bytes, deletion retry
after a failed catalog directory sync and a saved handoff before its
final state update. All four failed on the parent with the new controls
in `/tmp/snajp-creation-writers.0g6vENPr/sixth-review-before.log`.
Implementer2 owns the [removal and recovery correction](design.md#authenticated-new-through-the-existing-preparation-workflow).
Require the exact completed deletion and original retained proof before
settling a displaced creation. A live file tombstone only permits a hold.
The isolated correction `a9c3a80e` passed the real disposable Ruby
Delete and Go helper cases at both interruptions and terminal retry.
Web, uploads, session and command passed (5.959, 0.818, 0.141 and
2.417 s), with uploads and session vet. See
`/tmp/snajp-creation-writers.0g6vENPr/writer-sixth-review-evidence.md`.
Reviewer0 confirmed the four earlier corrections and held `a9c3a80e`.
One Blocking finding covers startup during Delete's exclusive runtime
lock and the move between preliminary inspection and catalog read.
Two Important cases cover the earlier `tracking_preserved` interruption
and a valid longer slug matching the shorter slug's recovery scan.
Implementer2 owns the affected cases. Contention may defer only the
affected record. Recovery still belongs to the original Delete.
The isolated `8a98a250` reproduced those failures on its parent.
The disposable Ruby Delete and actual Go helper, phase, slug and
contention cases passed in Web and session (7.552 and 0.122 s).
Focused race passed in 5.900 s. See
`/tmp/snajp-creation-writers.0g6vENPr/writer-seventh-review-evidence.md`.
Reviewer0 cleared the concurrent startup blocker. Two Important gaps
remained before rename and after settlement. At `6b67f875` I checked
the live original journal hold and the shared terminal neighbor proof
through Go receipt retirement and new admission. The retained UUID
passed all seven journaled live phases and a marker one phase ahead.
Web and session passed in 13.376 and 0.169 s, targeted race in 11.836 s.
See `/tmp/snajp-creation-writers.0g6vENPr/writer-eighth-review-evidence.md`.
Reviewer0 cleared the intact early phases under General and Risk.
One Important case combined a confirmed legacy single-file tombstone
with a journaled Delete. The earlier guard rejected the pending journal
before it checked the original owner. I checked the direct correction
`e2fbae81`. It reuses the passive proof only for the verified original
claim with matching thread. Removal of the entire scope with live
tracking still fails. Web and session passed in 14.800 and 0.146 s,
focused race in 14.394 s. See
`/tmp/snajp-creation-writers.0g6vENPr/writer-ninth-review-evidence.md`.
The single writer commit `40857711` on `0f8d95ed` matches the entire
fixed tree `48bf684b`. This closes the journaled case.

The local replay `a32d2038` on `676c9e2f` matched the independent
merge tree. Only `web/server.go` and the recovery guide overlapped.
Both retained the reviewed edits and intervening work. Existing Pi
creation and fork callers participate in common disk occupancy,
capacity, replay, publication and retirement. Pi capabilities and
delivery are unchanged. Web, uploads, command and session passed in
18.963, 0.779, 4.288 and 1.345 s, plus tagged command controls in
3.034 s. Only the disposable command helper omitted VCS stamping
because Go searched outside its linked checkout. See
`/tmp/snajp-creation-writers.0g6vENPr/writer-composition-evidence.md`.
The operator guidance in `docs/session-archive-recovery.md`
preserves the original Delete retry and a later sole cold opener.
Marker alone before the journal and a later Ruby Delete with a longer
neighbor remain separate lifecycle cases. Implementer2 is checking
the former. Implementer5 reproduced the Ruby refusal with the longer
Delete completed first. At `cbbccf33`, eight lifecycle cases passed
with 146 assertions. See `/tmp/s5-ruby-prefix.QU85USue/prefix-verified.log`.
Reviewer0 cleared `cbbccf33` in all four high-risk lanes. Retain the
tested timestamp validation in this batch. The advisory to reuse
`valid_rfc3339_timestamp?` can be addressed at the next relevant
validation change. The exact UTC basename check remains separate.
The replay `66aeb04b` on `a32d2038` passed the real combined writer
controls (Web 12.084, command 4.047, session 1.257 s). The pinned
Minitest 5.25.4 treated the Symbol message as a rescue class. The
negative matrix errored after 97 assertions. At `517373fc` I checked
that the sole change to the replay was `fault.to_s` in `assert_raises`.
The same eight cases passed all 146 assertions in the project shell.
The product blob was unchanged. See
`/tmp/snajpagent-prefix-publish.sAB7CtUq/{writer-checks,ruby-verified,ruby-corrected}.log`.

The original Ruby Delete interrupted before its first journal blocked
cold Web startup on `a32d2038` with a bound predecessor file tombstone.
The isolated passive hold `76b9e1a4` passed intact and tombstone retry
(Web/session 16.067 and 0.149 s, race 18.336 and 1.326 s). See
`/tmp/snajp-creation-writers.0g6vENPr/first-journal-evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) held it for
two Important findings. Require literal initial keys as Ruby does
and hold the Team operation lock for a present roster capture.
I verified the literal required keys, exact optional target handling
and existing Team SH through validation in `51a83a8d`. Wrong casing
and concurrent operation controls failed before the fix. Cold retry
and captured-roster controls passed after it (Web/session 15.537 and
0.182 s, race 18.492 and 1.411 s). Accepted the identical fold
`6a19afc0` on `a32d2038`. See
`/tmp/snajp-creation-writers.0g6vENPr/first-journal-review-evidence.md`.

Reviewer0 cleared the Team supervisor `35e51afb` in the four high-risk
lanes. A terminal receipt needs the original server's evidence of
successful sync. The wire and race checks are in
`/tmp/snajpagent-v2-outcome.s0IcYLiB/v2-witness-final.log`. The new
Team consumer `f275ec06` supersedes `0d66f647` and resolves the original
five findings. Focused Go, race and ordinary Team envelope checks passed.
Two Important cases remain. A passive miss must preserve a stronger
receipt and a historical result requires current read permission after
the last wait. The isolated `8f7f3867` added the read checks and passed
the focused and race controls. I checked the report wait and found
that it kept Pending in memory until the wait had finished. A timeout
could still prevent a saved receipt. I inspected the direct fix
`88f50ac8`. The existing store now saves Pending before waiting and
the caller rechecks authority after the save. Failure and cancellation
controls covered passive reopen. Folded `210b2ae9` has the same tree.
Normal and race passed in `/tmp/snajpagent-team-final.EKl9S9/`.
The isolated replay `41fb6c22` on `f08cec8f` matches the independent
merge tree. The paired worker and Team checks passed under normal and
race builds. One Start, one Inspect, one Submit and one Steer recovered
the original input and report at sequences 12 and 19 despite lost
replies. See `/tmp/snajpagent-team-pairing.aW17i5/proof/README.md`.
The fixture injected launch and storage. Real Add, worker identity and
shared native ID ownership remain open.

Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) cleared the
independent inventory at `490ccbda` on `c02bd424`. The old reader missed
orphaned `delivery.sqlite`, WAL, SHM and rollback journal files. Any
presence now holds the transition even without creation or binding. Web
and command passed in 1.913 and 0.072 s. Adding 128 unrelated entries
left the traversal and seal size unchanged. See
`/tmp/s5-delivery-inventory.RLewhVXv/inventory-{before,after}.log`.
The replay at `676c9e2f` preserved the full patch and matched the
independent tree. Web and command passed in 1.901 and 0.076 s. See
`/tmp/s5-delivery-adopt.kenL4Civ/combined-inventory.log`. Exclude earlier
readers and writers before introducing the store. A version 1 response
alone cannot establish reader compatibility.

The private store `f07d3400` on `f08cec8f` passed collision tests
in separate processes and simulated loss of commit acknowledgement.
I checked `TestManagedLostCommitAcknowledgementAroundEachIssuance`.
It reads through the original connection. The test-only delta in folded
`29c4cd29` adds actual exit before and after each issue commit. Cold
reopen preserved Pending and the original claim. An existing Pi file
kept its inode and bytes. The full inputdelivery package passed in
4.614 s and the managed race subset in 6.443 s. The store remains isolated in
`/tmp/snajpagent-managed-delivery.8VlyZw/repo`.
Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) held `29c4cd29`
for three Important findings. I inspected `51d19abf` and the controls.
A shared 512 KiB limit covers encoding before admission and decoding.
Both indexed reads now compare the exact nullable native tuple. Separate
assignment and report limits allow each envelope with 20,000 message
bytes. Direct stays at 20,000 bytes. Cold recovery of escaped input and
maximum details, rejection of mismatched indexes without admission and
envelope bounds failed before correction and passed afterwards. The full
package took 5.507 s and managed race 10.854 s. The identical fold
`ac5eec99` is accepted for private Team pairing by implementer1.

The separate original lead claim helper `a4251319` on `676c9e2f`
passed focused Web and Stop checks (3.569 and 0.334 s) and race
(7.097 and 1.632 s). A second process exercised the exclusion. One or
40 retained provider entries triggered no record opens in those slots.
Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) held the helper
on one Important finding. Like issued recovery it calls into the unrelated
Codex catalog through the shared profile check. Reuse implementer5's
provider-independent profile check at `e785312f`. The original checks
are in `/tmp/snajp-creation-writers.0g6vENPr/delivery-claim-evidence.md`.
I checked `3dd0d17e` and the controls for zero unrelated catalog or
state opens with a missing, malformed or available catalog. The exact
package, maintenance and registration checks remain. Web and Stop
passed in 3.740 and 0.304 s, race 10.516 and 1.610 s. Accepted fold
`e83fe53b`. See `/tmp/snajp-delivery-claim-review.4qhklvh6/claim-provider-evidence.md`.

The private Team store adapter `55901586` on `4b91757f` in
`/tmp/snajpagent-team-store.6lmDdm/repo` passed inputdelivery,
teamruntime and focused race in 5.539, 23.601 and 6.130 s. Reviewer0
(GPT-6.2 Sol/xhigh, all four high-risk lanes) held it on three Important
findings. Preserve an unexpected committed assignment without accepting
it, distinguish a missing observation from a stronger worker receipt
on recovery, and persist Pending before awaiting the assignment outcome.
The test peer should also require the same total on every fragment.
Architect0 recorded the [correction](design.md#one-durable-managed-delivery-record).
Leave receipt-less attempts issued. A confirmed unexpected input is
terminal evidence for an assignment. The old private reader cannot
read it and must stay excluded after the first such write.
Keep the adapter out of production. Its parent replays the reviewed
store without changes and can be paired independently with the claim.

The direct correction `3eb36cc8` and private combined `0963f90d`
share tree `5e4774f9`. The real store preserved an unexpected effect
and saved Pending before waiting. A bare observation leaves the issue
record unchanged. The old cases failed on dropped evidence and early
wait. Pinned inputdelivery, inputadapter and teamruntime passed in
5.826, 0.288 and 25.191 s, with focused race cases in 1.546, 1.081
and 3.231 s. See `/tmp/snajpagent-team-store.6lmDdm/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, four affected high-risk lanes) cleared
the Pending checkpoint and held the Team mapper on one Important
finding. It can reconstruct the outer ID while retaining a different
ID inside the worker or input receipt. Require both to match on write
and cold load. Keep the advisory's no-evidence rule for reports too.
An exact replay of the unexpected committed receipt should still return
the admission error without another write. Implementer1 owns those
corrections after the IRC change.

I checked `05e1840f` and the identical fold `f8067cb5` on `4b91757f`.
The Team converters reject mismatched inner worker, assignment and
report IDs on update and cold read. The report guard reuses the turn
receipt comparison. Replaying a proved unexpected assignment returns the
same error without another write. The new controls failed before the
fix. Team passed in 25.364 s and focused race in 5.456 s. See
`/tmp/snajpagent-team-store.6lmDdm/evidence/teamruntime-{normal,race}.log`.
I accepted this narrow correction against the remaining finding and
advisories. Implementer1 combined the reviewed callers above `01f96f6d`
as `97952902`, `bbb040d2` and `135a9def`. All three touched-path
sets match the original patches and there is one common store.
The owner advanced the released isolated branch in place. I checked
the clean checkout, retained lineage and combined normal results.
Six packages passed in 58.7 s including compilation. Race evidence
remains with the individual changes. See
`/tmp/snajp-reciprocal-writers.tvDI92QN/evidence/composition-go.log`.
No installed writer.

Implementer2 paired the published claim with that store in `7de9ac60`
on `787ad2cd`. The two-connection race had one winner. A cold open
after suppressing a successful issuance acknowledgement retained the
original attempt. Normal and race checks passed in 0.954 and 4.241 s.
See `/tmp/snajp-original-lead-pair.Vu69TtZV/pair-{quick,race}.log`.
Reviewer0 (GPT-6.2 Sol/xhigh, four medium-risk lanes) cleared the test.
Include only one store replay in the final series. This test has no
native send. Implementer2 owns the reverse checks at original Stop and
provider publication. The provider directory spans the workspace.
A single slug lock cannot exclude a second slug's writer. Use the
exclusive transition only in the private provider fixture. Installed
coexistence and the Stop inventory's original root comparison remain
separate from this test and the empty New guest.

On `7de9ac60`, implementer2 added the two Stop claims and shared
predicate in `73a57610`, then the provider claim in `01f96f6d`.
The caller holds the admitted store through first save. Only an
indexed miss clears a claim, and the query ends before the file write.
The Web and Stop controls passed in 3.483 and 0.638 s. The provider
fixture initially lacked a private authority directory. With mode 0700,
the affected cases passed in 0.489 s. Race passed in 10.913, 2.004
and 2.810 s. The parent observed the batch when the watcher could
not read its brief. See `/tmp/snajp-reciprocal-writers.tvDI92QN/`
and its `final-normal.log`, `provider-normal-final.log` and
`final-race.log`. Web and the provider peer ran separately. Reviewer0
(GPT-6.2 Sol/xhigh) cleared both components in all four high-risk lanes.
The exclusive provider transition can block unrelated work and stays
in the fixture. The installed caller still needs to join the provider
peer to the same admitted workspace store and locks. Keep the two
first-save changes above one common store and exclude `38ddf823`.

Implementer3 delivered `34f8c391` on `7de9ac60` for private direct
delivery. I checked the original receipt binding and admissions before
reservation, issue and effect. The caller must attest the exact client,
controller and frontier. The fixture uses the real store and typed peers.
The final Web cases passed ordinary and race in 2.741 and 7.402 s
(142.063 s with compilation). The parent ran the earlier race batch
once after its watcher could not read the brief. See
`/tmp/snajpagent-private-direct-delivery.RIg3zXjG/evidence.md`.
I accepted reviewer0's evidence advisory. The injected callback
returns a single earlier observation after checking identity. The
installed caller must prove a fresh observation on the same connection
before reservation, issue and send, with authority held through each.
The installed caller and browser remain off. The
[Send brief](design.md#idle-direct-send-on-the-original-lead) reuses the
exclusive controller through three fresh pinned observations and three
candidate lookups. A passive miss alone proves no authority. Repeated
NextState calls may stall because identical pushes coalesce. Implementer3
owns live admission on `34f8c391`. Implementer1 owns the shared message
handler's passive retry on codex-web `662375a6` while 4 pairs history.
I accepted architect0's [paired New and Send design](design.md#one-durable-managed-delivery-record).
Keep the first 1→2→1 guest. A later paired read/write declaration
must support New A, Send A, New B and Send A again without changing
the selected package or declaration. Drained withdrawal must preserve
the paired reader and original receipt recovery. Database absence
cannot establish first use. Require positive clean history at offline
provisioning, a durable workspace record outside the database directory
and open-only service access. Missing evidence holds. Sustained exclusion
of earlier writers and independent rollback still needs proof.
Implementer4's revision 2 New predicate `327df7a0` on `135a9def` passed
the reciprocal and original lead checks in 5.930 s and race in 15.684 s.
Reviewer0 (GPT-6.2 Sol/xhigh) cleared all four high-risk lanes. The
original creating lead with a committed startup needs two shallow directory
checks and one indexed miss on the exact native tuple. The same probe
count held for 0, 1 and 80 unrelated rows. See
`/tmp/snajpagent-new-coexistence.w53oCQ0s/evidence.md`. Only the fresh
issuance path can use this check. Existing issuance stays passive.
The verification utility failed before launching the batch. The owner
monitored the single execution directly.

#### Paired delivery provisioning

I accepted implementer1's additive `ProvisionManaged` and
`OpenProvisionedManaged` boundary over the raw database primitives.
The raw existing-store opener cannot validate the registered name.
Owner 1's first delivery `14f52deb` and `5140b243` passed inputdelivery,
inventory and affected race checks. See
`/tmp/snajpagent-provisioning.4bJgRy/{inputdelivery-normal,inventory-focused,affected-race}.log`.
I returned the unused schema field for removal. Keep only the exact
workspace name, canonical root and required store version in the
unactivated record. Owner 4 confirmed exact registered identity and
an in-memory scope and lifetime check under the original exclusions.
Prove all five paths absent and positive first use before provisioning.
The direct correction `c9d4fa0c` and two commits `b17e976f`, `4db9ba91`
on `135a9def` share final tree `6ac21c27`. I checked the three fields
and open-only path in `/tmp/snajpagent-provisioning.4bJgRy/folded`.
Focused inputdelivery and Web passed in 0.646 and 0.178 s, storage race
in 2.827 s. See adjacent `final-three-field-*.log`. Reviewer0
(GPT-6.2 Sol/xhigh, all four high-risk lanes) cleared inventory with
one extra marker check and a final absence recheck. Two Important
findings hold the opener. General and Risk identified a same-workspace
ordinary v1 database that passes the managed metadata check. Verify the
managed table and native claim index before recovery. General, Scope
and Risk identified deterministic destination rejections after database
creation. Prove the exact record size and private parent before creating
SQLite. I checked the shared metadata and ordering. Owner 1 retains both
corrections after the directory contract. A failed sync still requires
durability proof under exclusion, even with readable files. No recreation.
The direct fix `0a4f2154` and two commits `ba633603`, `f292ed37`
share tree `1d66d79a`. The real ordinary v1 and invalid index cases
and deterministic destination errors reproduced before the change.
After it, the focused cases passed in 0.281 s, full inputdelivery in
6.501 s, affected race in 3.489 s and inventory in 1.980 s. See
`review-*.log` beside the fold. The inventory diff is unchanged.
I returned the new SQLite `immutable=1` precheck to 1. A fixed schema
does not make the main file immutable while another handle checkpoints.
Require lock-aware evidence and valid hot WAL and concurrent-open tests.
I approved a narrow change in `inputdelivery/store.go` so existing
managed databases can use the private opener without setting journal
mode. Query the mode and require WAL on the retained connection. Check
the actual schema and workspace under SQLite locking. A DELETE-mode
database must remain unchanged, including one with matching tables.
SQLite can manage its ordinary transient WAL companions. Preserve
ordinary Store behavior and creation. Review the revised opener again.
Owner 1 reproduced both wrong outcomes in the previous fold. The opener
missed a valid schema in the WAL and changed a matching DELETE database.
I checked `7231e239` and the folded `b1502e3d`, `e3be60bb` on
`135a9def` (tree `ae8cd511`). The existing connection now observes
journal mode under BEGIN IMMEDIATE and validates the live schema.
Full inputdelivery passed in 7.555 s, targeted race in 5.326 s and
the folded check in 1.515 s. See adjacent `review-wal-*.log` and
`review-delete-red.log`. Reviewer0 (GPT-6.2 Sol/xhigh, all four
high-risk lanes) confirmed the prior corrections and held this change
for two Important issues. I checked the raw probe and first insert.
In General, Architecture and Risk, closing the raw database descriptor
can drop the process's locks held by other SQLite connections. Existing
opens must use only the private path checks and SQLite itself. Prove
the lock from a separate process. In General and Risk, an unexpected
trigger on managed_attempts can suppress the first durable receipt.
Refuse those triggers in the same schema check. Both corrections belong
with owner 1. The inventory disposition stands.
I accepted the direct correction `540260a4` folded into `12f31251`
and `aceed9df` on `135a9def`, tree `97088260`. I checked the existing-only
open, unchanged creation branch and trigger query under the same lock.
On the previous code another process acquired the shared byte range
after a second connection closed. Both trigger cases opened. The exact
controls now pass in 0.590 s. Full inputdelivery passed in 8.847 s
and affected race in 7.401 s. See `review-lock-*.log` beside the fold.
The fixes implement the two requested refusals with no new behavior
outside the reviewed boundary. Owner 1 is combining them with the
accepted host declaration and private composition at `fd34ae71`.
Replace every raw service opener,
including on cold recovery, before exposing either paired action.
I accepted [the launch limits](design.md#one-durable-managed-delivery-record).
The known guest can test a cold restart through one selected profile.
The host operator must keep stale launchers and independent profile,
registry or declaration rollback excluded after the locks release.
All supported transitions retain inventory holds. Prove the actual
service, queued work, automation and boot paths before site activation.
I accepted [the offline handoff](design.md#one-durable-managed-delivery-record)
for the separate paired guest. Its driver owns the fresh registration
and controlled history. The parent holds transition and creation EX
across schema 1 creation, the switch to schema 3 read and open-only
verification. An uncertain attempt stays held. A site needs equivalent
positive history and a durable record outside the rollback domain.
Ordinary legacy Codex sessions remain in acceptance. Package qualification,
the caller, cold admission and a real paired guest remain open.
For inventory I accepted a hold on unreadable or malformed declarations
including legacy inputs. Actual absence or a valid unrelated declaration
keeps the passive inventory check. Ordinary portal startup remains separate
from snajpagent service admission in this first command change.

Owner 3 delivered `5ec121d4` on `95b5a17a`. I checked the matching
schema 3 hold and the absent and unrelated cases. The offline locked
Nix evaluation passed in 66.090 s, and 20 command and Web cases passed
without skips in 37.734 s with compilation. The fallback observer was
the parent after the watcher failed to read its assignment. See
`/tmp/snajp-gateway-turns-host.nnFxCkct/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh, all four high-risk lanes) cleared the renderer,
decoder and service and attach refusals. One Important General and Risk
issue remains. A scan that starts with no declaration or an unrelated
one skips the final declaration check and can miss a newly selected
schema 3. Owner 3 retains the correction. Recheck before reporting
absence and hold if the scan scope changed or became uncertain.
I accepted the narrow correction `2aa1ff14` folded into `cb8536dd`
on `95b5a17a`. The unpinned absence result alone requires one extra
bounded declaration read, still under transition admission. I checked
the reread and unchanged pinned comparison. The four incorrect absence
results failed on the parent. Sixteen cases including all sixteen matrix
subtests passed with zero skips in 41.181 s. Nix inputs are unchanged.
See `reopen-evidence.md` beside the first host checks.

Owner 1 combined the declaration, provisioner and presence inventory
on `fd34ae71` as `f377c061`, `5e384af7` and `fa37e567` (tree
`419f27db`). I accepted the unchanged patches and independent tree
comparisons. The focused command, inputdelivery and Web checks passed
in 0.127, 0.957 and 4.304 s. See
`/tmp/snajp-composer-dependencies.UNE9eOlL/focused-combined.log`.
That private checkout now points to the combined head. Use exact
revisions for subsequent work. Schema 3 still blocks service and attach.
Owner 0 delivered the offline Go caller `0bbbfed6` on `fa37e567`
(tree `2643c3b3`). I checked the separate schema 1 creation and
schema 3 open-only branches, checked close and supplied package
evidence. The pinned command tests passed with inherited locks across
exec and a real store in 3.007 s normally and 11.885 s under race.
See `/tmp/snajpagent-provision-caller.J6kqNtdY/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared all four high-risk lanes. The parent still
owns first-use evidence, finite input, exclusion across activation and
durable acknowledgment. The private command is unregistered.
I checked the verifier at `8018b1b8` on `fa37e567` (tree `e95076dc`).
It requires the original New proof, native link and the distinct
same-app marker. Pinned focused tests including the schema 3 refusal
passed in 0.088 s normally and 1.235 s with race. See
`/tmp/snajpagent-gateway-turns.4nmpqY/evidence/`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared all four high-risk lanes. I accepted the
General advisory to set the exact mode in the positive fixture after
creation under a restrictive umask. I checked the three added test
lines in `25cd8382`, folded as `1a59684a` (tree `1b2e5790`). With
`umask 077` the original failed on the valid pair. The corrected
fixture passed in 0.098 s normally and 1.282 s under race. The
verifier source stayed identical. Owner 1 now has cold admission.
Owner 4 retains the package probe and the independent guest.
I checked the existing worker model lookup under exclusive locks.
The paired New path must release them for discovery and compare
the original receipt and current authority again after reacquisition.
An issuance during that gap permits only passive recovery.
I accepted [the installed joins](design.md#idle-direct-send-on-the-original-lead).
The five fixed paths guard legacy startup before recovery. Both
paired modes must open the provisioned store, including on an empty
workspace. The service and CLI checks have different audiences.
Keep schema 3 unavailable until both Web paths and the commands agree.

Owner 1 committed `1cbe9645` on `1a59684a` (tree `1c80db79`).
I checked the preliminary decision, startup order, CLI registration
and provisioned open followed by refusal. The ten paths include a
non-Linux no-op signature. A Darwin compile-only check stopped earlier
at the existing Pi transport's Linux peer credentials. The Linux Nix
command and Web tests passed in 0.533 and 0.128 s normally and 1.690
and 1.391 s under race. Reviewer0 (GPT-6.2 Sol/xhigh) covered all
four high-risk lanes.
See `/tmp/snajpagent-gateway-turns.4nmpqY/repo`. This introduces
no schema, migration or installed permission.

I accepted two Important findings. General and Risk identified a
failed authority check that can leave SQLite handles open. I checked
the ownership transfer and Close. Keep cleanup under the borrowed
transition even if the request ends or access changes. Scope and
Risk identified an extra Web audience check during ordinary startup
with optional legacy history. Require that audience for paired service
and preserve the existing checks for each protected operation. I also
accepted the Architecture and Scope advisory to remove the redundant
attach loader. Owner 1 retains the corrections after the separate
shared provider change.

I checked `a37ac54f` folded into `ddd31681` (tree `c539572b`).
The synchronous callback uses the borrowed transition and lets the
owner finish cleanup. Full checks surround open and close. Receipt of
a cancellation or audience change left zero open database descriptors.
The test also proved the connection closed. Four package checks replace
the repeated checks inside callbacks. Ordinary registration now suffices
for legacy startup, and attach has one required loader. I accepted
the direct corrections. Pinned Go command and Web tests passed in
0.413 and 0.103 s normally and 3.290 and 1.416 s with race. A separate
overbroad command run was stopped and supplies no result. See the
adjacent `evidence/cold-correction-{normal,race}.log`. The installed
schema 3 refusals remain in place.

I accepted the private assembly `f96dc280` (tree `65f911fc`).
It preserves `1a59684a` and `ddd31681`, then replays paging and Send
as `e7595778` and `f96dc280`. The only overlap in `server.go` adds
two page fields away from the constructor. Independent index and
merge results agree. The focused offline checks passed 36 parent cases
and 177 subtests in 96.656 s. A separate retained constructor check
covered the optional skip on the exact final head in 25.314 s.
See `/tmp/s5-private-paired-service.yUR3sjo6/paired-service-evidence.md`.
The assets stay at private v119/v37. Owner 4 has the separate
same-output package proof using the retained `c5197ef7` binary.
The first standalone Go probe passed in 6.48 s. The same owner recorded
inputs at 5, 13 and 21 and idle boundaries at 12, 20 and 28. It
returned the exact receipts and the masked pages remained consistent
through both appends. The old two-row control passed in 1.13 s.
Package and installed qualification remain separate.

In `0e2b3c29` (tree `cbe8d5b2`) I checked the opt-in, exact composer
revision and probe before installing the same-output marker. The
final legacy and gateway tests passed in 1.14 and 6.49 s, with two
rechecks per page. Thirteen adjacent tests passed. Six controls
exercised the rendered marker logic. Nix separation used the final
Nix files before the last Go callback assertion. It evaluated in 136 s
with no builds and the existing SDK input. Keep the final Go and
Nix evidence distinct until the selected app is built. See
`/tmp/snajp-gateway-turns-producer.ZzxTp6R8/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh) cleared all four high-risk lanes.
I accepted the advisory to check for EOF after decoding the request
on the bounded reader. I checked `c862f256` folded into `2bf6cd76`
(tree `073d487f`). A second JSON object or one byte past 64 KiB now
returns 400 with zero responses. Both shapes passed before the fix.
Exactly 64 KiB still passes. The corrected probe with `c5197ef7`
passed in 6.49 s. See adjacent `eof-review.WO6RnKOZ/evidence.md`.
No Nix change. I accepted the correction for package qualification.

Owner 3 delivered private New preflight `bd5d024f` on `fa37e567`
(tree `d9ca8554`). I checked the worker's borrowed transition,
compound miss, indexed claim and provider selection. The Go batch
passed 37 cases plus 16 with race in 104.464 and 151.512 s.
One optional package read skipped. See
`/tmp/snajp-private-new-join.jOxd2ajV/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) found an Important
cleanup problem. I confirmed the fixture can deny the callback after
Close marks the handle closed. Owner 3 reproduced three retained
descriptors after late loss of registration. Keep the gate synchronous
under the borrowed transition and check registration separately,
as in `ddd31681`. Prove a late failure leaves no open delivery
descriptors and no issuance.

I accepted the direct correction `c3fad289`, folded into `47820ee5`
on `fa37e567` (tree `dc02bbcf`). The worker now supplies an
unconditional synchronous callback. Registration surrounds the open
and cleanup runs under the same transition even after cancellation.
I checked the callback and the three fault cases. Late withdrawal,
cancellation and failure of the last provision-record check all left
zero delivery descriptors, no owner resolution and no issuance.
The 13 selected Web tests passed normally and with race in 67.962
and 109.755 s. See adjacent `registration-review-evidence.md`.
Owner 3 is moving the model query outside the parent locks and
rechecking the original issuance first on return. Owner 5 replayed
`47820ee5` on the paired service as `994abb13` (tree `11dbca90`)
to connect the Web read and write policies. No installed change.

#### Live Send and passive retry

The Web caller `20d0697c` on `34f8c391` passed 16 selected normal
and race tests per mode. A late logical-key winner stops the call
before acquisition. On `16605a93` the real managed loopback owner
stayed unchanged through three fresh observations and candidate
lookups. One controller received Pending then committed 13→14,
with only two total provider requests including New. Host and action
checks were injected. See `/tmp/snajpagent-live-direct.kex6yoUr/evidence.md`
and `real.log`. Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes)
held the caller on one Important issue. The post-submit action check
can discard an exact receipt when the right to send is withdrawn but
read authority survives. Preserve the witness under current read and
peer proof. Also distinguish a failed second lookup from a proved
collision. Owner 3 reproduced the lost Pending, immediate accept and
refusal plus the incorrect conflict for an unreadable row. I accepted
the requested narrow correction `8b4ffd79`, folded as `a531340e` with
the same tested tree `319a92a9`. I checked the action error, scoped
receipt, separate read, peer and Ready rechecks and existing retention
path. The caller still receives Unknown and the error. No Await or
resend. A second load error remains distinct from an actual winner.
Fifteen Web and adapter cases passed per mode including the cold miss,
owner change and read withdrawal. Normal 6.859 and 0.128 s, race 20.396
and 1.255 s. See `review-correction.md` and `review-race.log` beside
the live evidence. The earlier real transport proof covers successful
dispatch. The new withdrawal checks use typed peers. The private Web
and installed callers still need independent review.

The shared codex-web handler at `16425dd5` kept the passive retry
separate but a fresh direct Pending still returned 503. I also requested
proof that a foreign attempt receipt could not be accepted. Both failures
reproduced. I checked `a766281f`, folded as `98cd5f4b` on `662375a6`.
Opted-in fresh and passive direct Pending return the same 409 and
attempt ID. Without the hook existing callers retain their behavior.
Conversation passed in 0.178 s and focused race in 1.143 s. The exact
patch applied to `d4a8faae` and the combined controls passed in 0.050 s.
See `/tmp/codex-web-shared-send.Dl5o1U/evidence/*-followup.log`.
Reviewer0 (GPT-6.2 Sol/xhigh) cleared all four high-risk lanes.
I accepted the documentation advisory about mode-bearing retries.
Owner 4 published [the combined handler](https://github.com/aither64/codex-web/commit/438dea11498232b3c3cfa49917914c769b9cd624)
on `d4a8faae`. The only difference from the tested preview replay is
the clarification in `docs/reference.md`. The initial offline shell
lacked GCC. Owner 4 stopped a bootstrap and used pinned Go 1.26.7 with
CGO disabled and no build jobs. Conversation passed in 0.189 s. I checked
the wording and SSH receipt. The clean feature, remote and tracking ref
match and master stayed at `662375a6`. See
`/tmp/codex-web-retry-publication.pTP4cvrm/{focused-verified,publication}.log`.
Runtime CI observer `f132fd87-a225-44fd-a290-c549c29a05d5` confirmed
[Check 49010197271/1](https://github.com/aither64/codex-web/actions/runs/49010197271/attempts/1)
**passed**.

Owner 2's mechanical pin `45d8e407` on `1b22c698` changes only the
Go and Nix inputs and vendor hash. SSH, Go, Nix and vendored assets
agree. Six downstream groups passed in 3.223 s and mounted Goal in
11.478 s. The mounted retry fixture missed `thread/goal/get` on both
pins and needs the actual scoped catalog request. Preserve its four
cases and unknown-request checks. See
`/tmp/snajp-codex-web-pin.ox63miMu/evidence.md`. Its local `vendor-root`
protects `/nix/store/cisas60l2i8z03dhkiip1z9dczli2m6z-dev-workspace-0.2.0-go-modules`
through composer verification. This mechanical pin needs consolidation
at final review. It grants no operation. Change the shared script URL
before relying on new behavior because v36 caches for 300 seconds.
The first installed New fixture retains its original pin.

The test-only correction `a64b3b27` on `95b5a17a` supplies explicit
nil for the lead's exact singleton goal read and recognizes the expected
503 only for known catalog requests at the two fixture origins. I checked
the wire and URL comparisons. All four root/member and desktop/mobile
subtests of `TestRetryBackendBrowser` passed (32 cases per input), in
57.353 s and 56.646 s with the same patch on `45d8e407`. See
`/tmp/snajp-mounted-retry-fixture.NIbQ8pOV/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared the low-risk General and Architecture review.
Both manifests show the exact scoped GET on both origins. The fixture
proves expected unavailability only. Keep this commit separate from the pin.

Owner 3 assembled nine reviewed units on `95b5a17a` through
`745c113f`, tree `371d799d`. I checked the independent replay and
the sole changed parent in the primary selection fixture. The original
gateway case survives. Pinned Go normal checks passed 45 cases without
skips across seven packages in 100.471 s including compilation. This
covers New, Send withdrawal, Team and reciprocal Stop and provider checks.
Earlier race and live results stay attributed to their original inputs.
See `/tmp/snajp-managed-composition.ngqDqyJb/evidence.md`. Use this base
for service integration. No provisioning, activation or browser Send yet.

The private follow-up `fd34ae71` on `745c113f` adds the retry fixture,
reader with constructor and mechanical pin, in that order. I checked
the replay order and result. All 11 paths retained their original edits.
Pinned Go passed 30 focused command, Web, paging and shared handler tests
without skips in 96.422 s including compilation. The parent watched once
after a utility failed to receive instructions. See
`/tmp/snajp-composer-dependencies.UNE9eOlL/evidence.md`. This is the base
for qualifying the paired package and composing Web Send. No provisioner
or new declaration in that base.

Owner 5 replayed paging `11acfcb4` on `fa37e567` as `b1220c30`
in `/tmp/s5-private-protected-send.y4ks3Qs5/repo`. One idle check
is duplicated in the intermediate tree. Consolidate it when connecting
the form. The shared handler copies Send capability during resolution.
After buffering the bounded request, use one request-local lock owner
from resolution through mutation and bounded publication. Recheck
current authority after waits. Preserve passive receipt lookup when
permission to send is withdrawn.

On the staged tree `98f4df51` the mounted browser sent messages
from two tabs and accepted results in reverse order. It checked the
original attempt, preserved newer edits and sent nothing without
storage. The 9.20 s browser case supplied the POST replies. A separate
HTTP test used the typed Unix peer for submission and cold recovery.
Owner 5 is checking the later staged tree with the final permission
check before issuing a Send selection. The startup and page-data
changes in `server.go` are disjoint.

At `780b7938` on `b1220c30` (tree `2987303c`), I checked the single
request owner, retained attempt and existing form. The 15 normal
tests, two ordinary mounted cases and nine race tests passed without
skips. The mounted private composer took 8.82 s. The separate real
`16605a93` loopback ran in 7.335 s and proved inputs at 14 and 23,
lost reply recovery, CLI contention and stale selection. See
`/tmp/s5-private-protected-send.y4ks3Qs5/direct-send-evidence.md`.
No installed browser-to-native Send yet.

Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) found an Important
General and Risk issue in `780b7938`. A CLI turn before the first idle
check or a command such as `/retry` can leave a durable attempt with
no future receipt. Owner 5 is checking refusals before any effect,
plain text validation and draft retention. Retry misses and any
uncertainty after issue must stay held. The same owner will address the
Advisory on a stalled browser wait preventing Check delivery.

I checked the correction `8b76c4de` folded into `bf848ce9` on
`b1220c30` (tree `4df3c7e7`). Reviewer0 cleared all four affected
high-risk lanes. Even a generic passive pin failure establishes
non-delivery for a fresh locked miss before control or issuance.
It does not establish that the CLI is active. The browser preserves
the draft on refusal and the same attempt across a 35 s timeout.
Single leading slash commands stay local. Escaped text still works.
The original HTTP and mounted controls failed. The corrected Nix
batch passed normal, mounted and race checks in 312.184 s overall.
See `/tmp/s5-private-protected-send.y4ks3Qs5/direct-send-correction-evidence.md`.
The actual HTTP refusal used an injected pin. The native pairing was
not rerun. Settle the two private app version bumps before branch review.

#### On-demand resource observation

The [private resource reader](design.md#per-session-process-and-storage-boundary)
`d43acd86` on `1b22c698` passed 14 cases each in normal and race
mode. See `/tmp/snajpagent-private-resources.CANc7mxV/evidence.md`.
It checks the original running worker with a passive hello and a recheck
across the bounded sample. A stopped invocation can return only its
previous sample under a current grant. Reviewer0 (GPT-6.2 Sol/xhigh,
all four high-risk lanes) held it for one Important scratch mismatch.
A stable replacement directory before Refresh can pass both name checks
while the worker still has the old directory mounted. Require evidence
of the live bind or withhold the value, including historical reuse.
Owner 3 reproduced a false complete zero on the original reader.
I inspected `a8fa43ec`, folded as `f6f33298`, tree `696ce4d9`.
The original native writer's two proc-root mount leaves now match the
held backing directory identities before and after the walk. The
comparator uses no-follow Lstat and the sampler opens the live paths
with O_PATH. Reviewer0 cleared the affected four high-risk lanes.
I accepted the advisory to distinguish the two operations in the design.
The five focused cases passed normal and race in 3.316 and 8.365 s.
See `/tmp/snajpagent-private-resources.CANc7mxV/scratch-evidence.md`.
The prior installed pilot proved the binds as root. The portal user's
ability to read them needs a separate guest check. No usage exposed.
I checked owner 3's separate process count at `42d3746e` on
`f6f33298`. At most two extra bounded reads verify no descendants
and count unique process IDs. Seven tasks counted as two processes.
Missing or unproved counts leave other values intact. Eleven selected
sampler and Web tests passed per mode, normal 0.102 and 3.189 s and
race 1.198 and 8.938 s. See `process-evidence.md` beside the scratch
evidence. Reviewer0 (GPT-6.2 Sol/xhigh) cleared all four high-risk
lanes. This is a sampling-time estimate in a non-delegated leaf.
The installed multithreaded check remains open.

Owner 5 replayed the two reader commits as `751dd9a4` and `bc58bf77`
on `95b5a17a`. The private panel `e0e8bddd` (tree `76e96120`) uses
the session rail and Refresh. I checked the scoped details route, copy
and sample rendering. One sample per grant can serve concurrent tabs
and the next two seconds of reads after fresh identity checks. Stopped
replay requires the original observation and exact stopped invocation.
No background polling. Final focused normal and race checks passed
11 and nine cases with no skips in 7.072 and 6.695 s. Mounted Resources,
shipped browser and ordinary Node and Go resource checks passed.
An extra cluster browser test expected a reservation count of 2 and
showed `?` on both the candidate and unchanged published source.
Keep that limitation separate from the protected measurements.
See `/tmp/s5-private-protected-resources.iC62naGW/resources-evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) returned one
Important General and Risk finding. Cancellation of the last waiter
can hide a source mismatch, preserving the old sample for later stopped
reads. I checked the ordering at the shared read. Owner 5 must discard
the sample and its expiry even after cancellation. Real portal UID
access remains unverified.

I accepted the narrow fix `da79dbe9`, folded into `8ea10674` on
`bc58bf77` (tree `4593d583`). A detected source change now clears
the sample and expiry under the mutex before cancellation is handled.
The former stopped read returned 200 with stale data. It now returns
503 without values. Fifteen cases passed in each of normal and race
modes, with zero skips, in 5.149 and 14.447 s. I checked that late
successful results still cannot fill the cache. See
`/tmp/s5-private-protected-resources.iC62naGW/resources-review-correction-evidence.md`.
Browser behavior is unchanged. The installed read remains disabled.

#### Stop inventory and installed dispatch

I accepted the [archive sequence](design.md#retained-identity-feasibility-slice).
Prior drain receipts can survive replacement. Owner 2 added passive
`inspect-current` at `8fdc0767` on `fa37e567` (tree `ce632ea1`).
I checked the current request, original invocation and fresh terminal
checks. There is no new drain or caller. The older parser refuses it.
Ruby passed 12 tests and 240 assertions. With a short TMPDIR for the
Unix socket, Go hostcontroller passed in 0.493 s. Sessionlaunch and
sessionlifecycle passed in 3.518 and 1.099 s. All three passed under
race in 1.836, 6.185 and 2.283 s. See
`/tmp/snajp-host-inspect-current.T4QXZPDO/evidence.md`.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) cleared the
protocol and the runtime host guide. I accepted the advisory to
return an empty observation on a positive tuple mismatch before
adding a caller. The caller must separately hold exclusion, prove
original custody and retain the exact stop acknowledgment.

The [live Stop proof](design.md#native-pause-of-goal-continuation-for-stop)
on Go `135a9def` with native `16605a93` passed in 37.168 s including
the build. The watcher could not launch. Owner 2 monitored one run.
The existing 15 s operation admitted three active chain checks at
sequence 17. One cancel returned sequence 18. The fixture dropped the
acknowledgment and withdrew the read grant before publication. A fresh
store handle in the same process proved the original interrupted outcome
at 20 with one passive lookup. No new control or Send. The predecessor
`28346001` failed the helper gate. The disposable overlay supplies
the active pin, grant and exclusion. The installed caller still needs
original live custody while active and a final idle pin. See
`/tmp/snajp-stop-live.620IfNDN/evidence.md` and `real.log`.

The new Go opener `ab2ae103` on `a531340e` transfers two read-only files
and a frozen active or idle state and rechecks the exact observation.
The old pin stays idle-only. I checked the transfer and live result.
Ownerlaunch, Stop, sessionview and ten Web cases passed normal and race,
including non-root group checks. On `135a9def` with that opener and
native `16605a93` the real fixture passed in 7.630 s. One cancellation
at 18 returned no publishable result on withdrawal. A fresh store in
the same process recovered the interruption at 20 without repeating it.
See `/tmp/snajp-stop-journal.88JbWxnv/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared all four high-risk lanes. Actual Web custody,
grants, suppression and process restart remain separate.

Owner 3 replayed the opener unchanged as `7b9c3010` on `fd34ae71`
and added the private Web caller `dd2bfb89` (tree `187c50ec`).
I checked destination exclusion and the admission path. The scripted
helper and typed peers passed 16 tests each in normal and race modes
without skips, including non-root cgroup cases. Wall times were 80.225
and 145.030 s including compilation. The interrupted path used 32 host
checks, 20 short connections and six helper children under a 15 s parent
deadline. Actual installed latency needs verification. See
`/tmp/snajp-stop-web-join.8f6FxCX3/evidence.md`. The store, hold and
grants are supplied in the private fixture.

Reviewer0 (GPT-6.2 Sol/xhigh, all four high-risk lanes) returned two
Important findings. I checked the runtime lock lifetime and the order
of the final callbacks. General, Architecture and Risk require comparing
the held runtime lock with its current name during admission. General
and Risk require a final idle check after any waiting callbacks, since
the CLI can start work during that wait. I accepted the Architecture
and Scope advisory to remove one duplicate recovery check after lookup
while preserving the post-exchange permission check on both paths.
I accepted `d1913e17`, folded as `aea009b4` (tree `4aea77c1`).
I checked the descriptor lifetime, final recheck and both recovery
paths. A duplicate of the original shared lock supplies the identity
check without reacquisition. Pin observation now follows the waiting
callbacks. The original tests exposed one frame on a displaced lock
and a stale success. Recovery checks fell from 74 to 73. All 17 tests
passed in both normal and race modes with no skips. See the adjacent
`review-{red,normal,race}.log`. The real installed timing remains open.

Owner 3 now has the
[restart proof](design.md#portal-stop-for-one-admitted-native-conversation)
using the durable intent itself to hold further work. The private
caller must separately prove the paired mode because the existing
Ready evidence cannot establish which dispatch paths are enabled.
A completed Stop supplies no new Send permission. Explicit continuation
also needs protection for an interrupted turn and proof that a new
conditional input can pass after cancellation.

At `a005ebba` (tree `02731cb0`) 42 cases passed in both Go modes
including Web, Stop, owner launch and Session View. See
`/tmp/snajp-stop-web-join.8f6FxCX3/suppression-{check.sh,normal.log,race.log}`.
Reviewer0 (GPT-6.2 Sol/xhigh, four high-risk lanes) raised one Important
General and Risk finding. I checked the frame and grant ordering.
Waiting for mode confirmation can outlast permission to act or to
retain a reply. Owner 3 has both cases before the two-process check.
I accepted the Architecture and Scope advisory to combine redundant
checks within one observation when safe. The fixture reported 79
mode calls for interruption and 58 for natural completion. Real cost
under the 15 s deadline remains unknown.

On the original product the new controls observed a Pause frame
after permission loss and a saved Cancel after read withdrawal.
I checked `d72047d8` folded into `8251dc4a` (tree `34864fee`).
The caller now retains the paired mode through decisive checks and use.
Helper qualification moved into evidence admission. Check that change
across acquisition, frame, passive lookup and publication before the
two-process test. Fourteen Web cases passed in each mode in 23.816
and 49.577 s. After confirming no watcher command started, the parent
monitored the checks directly. The preceding four-package selection
passed 43 per mode at `8c2394f0`. Interrupted and natural completion
now use 50 and 38 mode checks. Recovery checks rose from 73 to 82.
See the adjacent `suppression-review-*` logs and updated `evidence.md`.

Reviewer0 (GPT-6.2 Sol/xhigh, four affected high-risk lanes) cleared
dispatch, receipt handling and the cost advisory in `8251dc4a`. One
Important General and Risk finding remains. I checked the final idle
read. While it waits, read, action or recovery permission may lapse.
The final intent check alone cannot establish permission to report
success. Owner 3 is correcting this last step and retaining the
original durable evidence.

I accepted `40b3fce8` folded into `d1de03c0` (tree `7ca2b85c`).
The original read and action or recovery grants must each have a
lifetime that ends synchronously on withdrawal. I checked the direct
lifetime reads before observation and at return after the final intent
check and pin cleanup. All three original failures with unchanged idle
state now withhold success and keep the original evidence. Fifteen Web
cases passed per mode in 32.207 and 60.092 s. See the adjacent
`publication-review-*` logs. No new native exchange. The actual HTTP
caller must hold publication authority through flush. Owner 3 can now
run the two-process test with the retained `16605a93` executable.

The first `bash ../suppression-real.sh` on `d1de03c0` exited 1
in 75.289 s including compilation. Both scratch scenarios incorrectly
expected the turn start itself at 17 and saw 15. Neither Go process
started. I checked that the next assertion separately samples the held
journal boundary. Owner 3 is correcting this distinction and retaining
the exact 17, 18 and 20 checks for held state, cancel and interruption.
Keep Go fixture `53795d0e` and native `e32a3a56` through the proof.

The changed `suppression-recheck.sh` run took 35.812 s and exited 1.
The first case held at 17 across two Go processes. Fresh Send stayed
held and Stop left the existing issued input unchanged. The original
lookup resolved it without another effect. The second case returned
`receipt_invalid` for Pause before Cancel. The disposable setup linked
the native directory by symlink, which the evidence reader refuses.
I checked the setup. The log does not identify a failing syscall.
Owner 3 is running both cases with a real directory at the retained
Ready path. See `/tmp/snajp-stop-web-join.8f6FxCX3/evidence.md`.

The follow-up `bash ../suppression-layout.sh` passed both cases in
52.052 s with scratch binary `ae470b69` on the same product inputs.
I checked `suppression-layout.log` and the final counts. Before the
Pause frame, a passive miss left the original operation held at 17.
After a lost Cancel reply, the second process found the original
intent at 18, same-turn interruption at 20 and idle at 20. The cold
paths took 0.21 and 1.06 s. Neither dispatched anything. There was
one Cancel in the second case. Both preserved the draft and previous
issued row until its own lookup. The live native owner survived both
Go processes. Supervisor and policy evidence came from the fixture.
Installed HTTP publication and native restart are separate. Owner 3
now has the first paired New check on `fa37e567`.

I accepted the [explicit continuation sequence](design.md#portal-stop-for-one-admitted-native-conversation).
The native editor may submit again only on a fresh matching idle
observation after the same live cancellation actually ended the turn.
Retries, timers and goal continuation remain deferred. An armed user
queue or IRC can still compete. The live preview and Stop receipt
cannot attest the next protected page. The writer and helper need
separate proof for an interrupted response and for the partial item
and interruption notice in the next request. Keep browser continuation
off until the full chain and the new selection are verified.

The retained Stop check on `1b22c698` compared the original native
session ID with the worker's absolute path. The exact record returned
unknown. At `899bb3df` it returned `stop-retained`. A different native
root, changed owner and unready binding still returned unknown. The
host refuses both retained and unknown inventory. The 16 inventory and
Stop cases passed in 62.288 s including compilation. See
`/tmp/snajpagent-stop-inventory.QLe3P7a9/evidence.md`. Reviewer0
(GPT-6.2 Sol/xhigh) cleared the single comparison and regression in all
four high-risk lanes. It changes only the hold reason. No new lifecycle
action or migration.

The [dispatch rules](design.md#managed-startup-and-first-input) require
fresh authority after the durable checkpoint and at each actual send.
The installed declaration lives under `environment.etc`. Replacing it
outside the transition lock requires prior quiescence and draining all
admitting portals through the change. A late refusal leaves the issued
ID available only for passive lookup. The read-only flush proves only
local publication. Reviewer0 cleared isolated `ee820090` in all four
high-risk lanes. Normal and race checks plus the focused Web cases
passed in `/tmp/snajpagent-dispatch-order.182COE0r/dispatch-final.log`.
The installed Web caller must require the concrete shared controller,
hold exclusion through initial input and document the opt-in in the
sessionlaunch README. No public activation.

The [local dispatch replay](gcroots/controller-dispatch-compose-8b923a9f/evidence.md)
at `dc6365e3db01602ae6dc0a356ce1291c6b34e7b5` follows `8b923a9f`.
All six blobs and the independent merge tree match. The four runtime
packages passed, along with Web (7.179 s) and command (27.452 s).
This preserves the earlier dispatch race proof. Implementer3 has
separately prepared `efd7e24f` for inspecting an existing worker before
an unissued operation. The local Go, race and Web fixtures passed in
`/tmp/snajpagent-prior-worker.i2eiFl0U/prior-worker-final.log`.
Reviewer0 found one Important gap. If the binding directory link is
dangling, a missing path can look like a fresh workspace. I verified
the direct correction in `347a29a8`. The binding reader now returns
a conflict for that case and preserves clean absence. Both new tests
failed before the fix. Session, sessionlaunch, focused race and Web
passed afterward. See `binding-absence-{baseline,final}.log` beside
the preflight log.

The earlier [first upgrade](design.md#authenticated-new-through-the-existing-preparation-workflow)
fixture used `jlvp9jm5` as the exact predecessor. Workspace `625033b2`
selected `37a10f0c`. The host scripts match the earlier predecessor
apart from the shebang. The effective confctl command path changed.
Automatic goals still require a restart and the old worker cannot
transfer the transition lock. Implementer5 consolidated the strict
component at `9e3572b29002f899f2ffe44164da84880adf12b7`, preserving
the reviewed tree. The actual predecessor scripts and the strict
candidate both refused before selection in the disposable fixture.
Ruby passed three controls with 15 assertions. See
`/tmp/s5-retained-inventory.ZNJdGyRf/strict-source-predecessor-evidence.md`.
The registered local replay `8b923a9f` on `c827e341` preserved all
25 blobs. Pinned Ruby passed 7 cases with 64 assertions. Web,
sessionlaunch and command passed in 4.541, 1.334 and 26.794 s. See
`/tmp/s5-strict-adoption.0DRSeD/adoption-evidence.md`. Both packaged
hops and incompatible writer exclusion remain open. No real upgrade,
claim, deployment or default integration is approved.

### Resume after the 12:42 UTC checkpoint

Workspace maintenance `155cf6e6-5c0a-44ac-8e81-519a0b80590c` completed
at revision 56 with outcome updated and continuations settled. At 12:51 UTC
the selected package was `jlvp9jm5d0qygsa8kzy951l7akg0cs0w`. The same
lead and roster revision 49 matched. All three primary checkouts were
clean at portal `d9615ea5`, native `d9428ff7` and codex-web `d4a8faae`.
No interrupted child needed a restart. No deployment or default merge
is approved.

The [CLI guest](snajpagent-managed-attach-pilot-d9615ea5/README.md)
retains native `28346001`. The eight-input seal
`cb53f8adec11c0bb957610c23775d8645c2d313e49b1a5b281b178d158741e3a`
differs only by the portal source pin and corresponding lock metadata.
The reviewed runner, assertion and guest bytes match the diagnostic run.
The focused overlay passed. The [preflight](snajpagent-managed-attach-pilot-d9615ea5/checks/checkpoint.md)
finished before restart. The result directory and three new roots were absent.
The earlier pair of diagnostic roots remains for comparison.

The unchanged monitor request `fa4d7b48-a397-488f-803e-331df1c20c87`
received no confirmation. Exact CLI status found no operation. The same
request returned a utility capacity refusal before registration, leaving
only the lock file. The fresh fallback watcher
`01a26a54-961d-7421-9cf4-871353e96ed3` has the selected Luna/low
and full access policy. It owns one `bash run.sh run approved-nixalias1`.
The [actual derivations](snajpagent-managed-attach-pilot-d9615ea5/run-approved-nixalias1/derivations.txt)
match the projection. On aitherdev the
`gcroots/managed-attach-d9615ea5-28346001-approved-nixalias1-` candidate
and web links resolve to the listed outputs. Both appeared in
`nix-store --query --roots`. Keep both for the CLI correction. The
failed VM produced no link. After verifying the replacements, QEMU
cleanup and consumers, implementer3 released only the two older
`975bb868` diagnostic links. See
`/tmp/snajp-cli-nixalias-trace.0pjYtOPQ/root-release.log`.

### Integration after the 2026-12-12 workspace update

The [managed CLI pilot](snajpagent-managed-attach-pilot/README.md) built
on portal `975bb868` and native `28346001`. In `approved-reattach2` the guest
reached the first history read, then the PTY closed before the expected
answer appeared. A [diagnostic run](snajpagent-managed-attach-pilot-diagnostic-975bb868/README.md)
on the same built inputs reached the Go dispatcher and failed installed
authority admission. The system declaration selects a wrapped Nix
package. Its `bin/nix-store` points to `nix` in the same directory,
which points to the executable in a second store output. The verifier
rejected that chain. Reviewer0 cleared implementer3's two-file correction
`190ed527` in all four high-risk lanes. It retains the selected
`nix-store` invocation and all root checks. Publication stopped before
any registered change when SSH showed master at `37a10f0c`. Its two
changes since `74aeec73` affect Daybreak controls and idle settings.
Implementer3 found no change to CLI, host, dependencies or CI. The
aggregate merge-tree was clean. Keep the pilot pinned to the feature
and recheck the shared Web paths and Daybreak controls at rebase.
Same-owner reacquisition remains unproved.

The [published portal branch](https://github.com/aither64/dev-workspace/commit/d9615ea5f654b0bab94ded233918467489a79c19)
is at `d9615ea5`, tree `9493fd7f76ae5f354d71f91addbeaec54b5d6dec`.
It adds the reviewed protected page and Nix verification to `905f0f44`.
SSH verified the feature fast-forward and unchanged master `37a10f0c`.
The Nix patch and both blobs match `190ed527`. After an interrupted
Nixpkgs unpack, the locked cached shell ran the focused command and Web
root tests successfully in 0.234 s and 0.084 s. See
`/tmp/snajpagent-nix-authority-compose.9onhkyYI/focused-successor-cached-shell.log`.
Runtime CI observer `2f9c4d69-bb88-4de8-a042-3de63306aad2` reported success for
[Check 48974492007/1](https://github.com/aither64/dev-workspace/actions/runs/48974492007/attempts/1).
The first positive protected Go/native read passed with `16753d59` and
`d9428ff7`. The native feature is published at that head. Implementer4
fixed Web publication in `6935b878`. The private page now flushes while
the original authorization and writer checks are still in force.
Implementer1 adopted the reviewed change in
`b531e5093d7a459a56d97d633b5e610f31bc57b5`. It matches the three final
blobs on `6935b878`. The combined Web selection passed in 4.671 s.
The registered index and worktree are clean and the window is free.

The [authenticated New brief](design.md#authenticated-new-through-the-existing-preparation-workflow)
puts the read-only landing before the form. Implementer5 owns the
authorized landing for an existing lead, including a cold reader with
creation disabled. Scope comes from the authenticated workspace and the
current original lead. The page header only identifies that scope. The
shared operator login supplies no per-user logout signal. Writer review
still blocks the form. Implementer2 and architect0 own the outstanding
prepared-text upload and cold-start corrections.
The installed path also needs evidence that automatic goals are disabled
when requested and that the same authenticated client handles initial input.
The [startup and first input brief](design.md#managed-startup-and-first-input)
has a reviewed native launcher. The published portal
supervisor uses the public PTY launcher. Native `run_session` supplies
`report_fd=-1` on this path and cannot issue a managed v2 projection.
The private owner proof therefore needs a separate installed startup
contract before the portal can serve those rows. A fresh managed entry
must preserve terminal attachment, report the actual session to the
launcher and commit only the bound first input under its original
controller. Automatic goals must be off at dispatch. Keep the synthetic
CLI test separate. No deployment or default merge is approved.

The old host selects the new profile before invoking its private activation
command and passes no transition descriptor. A blanket refusal there could
interrupt the switch. The [upgrade brief](design.md#authenticated-new-through-the-existing-preparation-workflow)
now rejects incompatible callers **before selection** using the target's
existing Codex check. Require the inherited lock at activation. A direct
candidate upgrade needs a known synchronous owner and unchanged registration
without a restart. The current goals-enabled package requires a restart even
at the same registration. It still needs a compatible intermediate release.
No inspection of an unverified predecessor process can replace the lock.
Isolated `c0e46a16eb0af40460e9ce5da598e692a392da1a` on `975bb868`
implements the private inventory and transfer. Seven focused Go packages,
22 Ruby cases with 219 assertions and the predecessor source preselection
control passed. See `/tmp/s5-retained-inventory.ZNJdGyRf/evidence.md`.
Reviewer0 held the component in the four high-risk lanes. A blocking
ordering error can erase the pending forward target before the last
inventory check. The timer can also clear it without that check. Three
Important findings concern incomplete work and worktree directories,
an ordinary leftover `.goal-*.txt`, and refusal after a registry write.
Isolated correction `e3da453605c1848755970845844d3f04081897af` keeps
the exact pending file locked during the service wait. It checks the
prospective registry before rename, fences recovery and narrows ordinary
file recognition. Pinned Ruby checks passed 97 cases with 1,565 assertions
and a separate collector case with 14 assertions. Go Inventory and
Retained checks passed. See
`/tmp/s5-retained-inventory.ZNJdGyRf/inventory-review-evidence.md`.
Reviewer0 confirmed all four original corrections. The cross-language
maintenance startup fixture still lacked the pending token and inventory
response (Blocking). A recovering worker could stop the old service after
cutover intent without checking inventory again (Important). I accepted
the direct fix at `433ec534890de5e912835002b4088c2a90cc43d8` after
inspecting the pre-stop check, real reader and pending custody in the
fixture, and the retained and unknown recovery controls. Both findings
reproduced before correction. Pinned Ruby 16 cases with 551 assertions
and Go `^TestStartupOnly` (26.980 s) passed afterward. See
`/tmp/s5-retained-inventory.ZNJdGyRf/inventory-review2-evidence.md`.
Consolidation, packaged mixed-version proof and the first upgrade remain open.

At 11:55 UTC the live roster was revision 49. Implementer1 had
`gpt-daybreak-blue-latest` at xhigh for the input adapter. The lead made
no roster changes. Architect0 confirmed that the earlier `a2n5s4f2` host
script matches `74aeec73` apart from the shebang. The maintenance and
coordination scripts also match. Recheck the new `jlvp9jm5` predecessor
before selecting an intermediate upgrade.
The [first upgrade](design.md#authenticated-new-through-the-existing-preparation-workflow)
requires an intermediate release limited to a verified never-managed
installation. The original host cannot hand a lock to the strict package.
During the socket wait, another switch cannot safely replace the only
pending record before the late inventory check. Preserve actual subsequent
selection after release and separate stale-completion refusal.

### Restart reconciliation

The 10:42 UTC checkpoint had no active lead commands. The workspace
reported maintenance `4e9ec72c-0e6a-4af0-850f-79081498f2a8` complete at
revision 56 with accepted continuations for the lead, architect, all
six implementers and reviewer. At 10:50 UTC the same lead and roster
revision 48 matched this initiative. All three primary checkouts and
indexes were clean at their saved heads. The local portal was one commit
ahead at `3068ad50` over `0f8d95ed`, native at `62baac2f`, and codex-web
at `d4a8faae`. The workspace update did not install this candidate.

No member or verification process was relaunched by the lead. Isolated
native history, Go history, gateway, enrollment and signal drafts remain
with their owners. Both [held messages](restart-1042-messages.json) were
accepted with their original IDs. Architect0 and implementer5 agreed on
the separate two-integer enrollment marker in the selected app. Its
[packaging brief](design.md#offline-enrollment-proof-for-installed-new)
requires a real offline FD 3 test on the final link.

Implementation continues. The next installed test is the [managed CLI
pilot](snajpagent-managed-attach-pilot/README.md). Qualify the combined source
and review the updated fixture before the candidate build. No production
activation, live provider action, default integration or lifecycle operation
is part of this checkpoint. The earlier unexplained goal status has cleared.
The [installed New pilot](snajpagent-new-history-review.md#installed-result-after-this-review-snapshot)
proved one input and cold reads during classic CLI attachment. It did not use
the managed command or production history protection.

### Daybreak and CLI candidate

The published dev-workspace feature is
`975bb86861de40b9965add0655319f3fce901f07`, tree
`3e7f4c2e7cf8c657c75236b654408e4b61d5c5a1`. The fast-forward adds private
provider selection and the CLI signal fix. The combined dispatcher,
leadattach and ownerlaunch checks passed on the same tree. SSH and the
registered tracking refs match. Runtime observer
`e8827688-582c-40a1-bdb0-730080417664` reported failure for
[Check 48966171613/1](https://github.com/aither64/dev-workspace/actions/runs/48966171613/attempts/1).
The creation smoke passed. Essential application contracts failed in
`TestProviderForkUnverifiedChildSettings/wrong-parent` on the first
journal read, before the simulated wrong parent. The expected file was
absent after a 4.54 s run with a four-second context. The initial call
accepted any error. See job 150606357368 and
`/tmp/snajpagent-ci-48966171613.1eYxoasI/job.log` lines 21638–21640.
The CLI, PTY and Web checks passed. No CI retry requested.

Four local traces reached the intended child-read error and saved the
journal. A forced pre-reservation deadline reproduced the missing file
at 4.003 s. The hosted trigger remains unknown because the original test
discarded its first error. Implementer1's test-only
`59719bf05a5b58d4016b83a1fbf8c1c8a2d586cc` on `7953d0b3` asserts the
intended failure first and checks actual kernel lock contention without
the 30 ms waits. It keeps the four-second deadline. All 28 ProviderFork
cases and five race targets passed. See
`/tmp/snajpagent-provider-fork-ci.0ZOwqE/evidence.md`. Reviewer0
(Sol/xhigh, read-only) cleared this medium-risk change under General,
Architecture and Scope. No migration or product behavior changed.
Implementer4 published the equivalent test as `905f0f44` on `a79a6271`
after a passing focused wrong-parent test (0.230 s). SSH confirmed the
six-commit fast-forward and unchanged master `74aeec73`. The registered
window is free. Runtime CI observer `589759eb-89b9-4296-b832-0cdd8ec0d35a`
reported success for Check 48970932394 attempt 1 on this exact head.
The [sealed preflight](snajpagent-managed-attach-pilot/preflight-final-975bb868/derivations.txt)
identified three distinct derivations for the application, Web overlay
and VM. The first fixture used `outPath` and Nix serialized the toolchain
record as a path. Explicit `derivation` and `output` fields fixed that
projection. The final manifest SHA-256 is
`9d3c12c89f9d70a925b53c70dc69003395bda4756fffa7284a83aba86d7ebca0`.
The focused Go overlay, 23 gateway cases, PTY and rendezvous stubs
passed. The dry run projects 74 local builds and 27 substitutes with the
cached 6.18.49 kernel. No package or VM has been built for this attempt.
Reviewer0 cleared the product delta and package inputs. The Important
test gap concerns pending control reservations. A detached status can
precede the ability to reserve the terminal again. Require a second
installed attach, same owner and binding, both locks available and a
second detach with no input, journal advance or additional provider POST.
I checked the [guest change](snajpagent-managed-attach-pilot/checks/reattach-probe.diff)
and [five focused cases](snajpagent-managed-attach-pilot/checks/reattach.log).
The command now starts a second real frontend, waits for the retained
answer and checks both lock releases, the binding digest, owner birth,
frontier, request slots and gateway counts. Reservation-only status fails.
Only `probe.py` changed in the sealed sources. The intermediate
[projection](snajpagent-managed-attach-pilot/preflight-reacquire-975bb868/derivations.txt)
keeps the original candidate and Web derivations. The last three added
lines snapshot and compare token and model request counts around
reattachment. This directly resolves the omitted control in the fixture.
The installed result remains open.
This pilot covers normal detach. The PTY signal regressions remain separate.

The [final reattach projection](snajpagent-managed-attach-pilot/preflight-reacquire-final-975bb868/derivations.txt)
uses manifest `25ddf0d11810b2670e74195912dfbdfd3427be67412f58fce8a3526806d30ab8`
and VM derivation `2204x5n1p6sybxx37m75xzl66fbl50am`. The packaged app
and Web test inputs are unchanged. Cache-aware preflight passed with
77 local builds, 28 substitutions and no local kernel build.

- Operation `ee40d531-3ba1-4a68-b5f8-ce4ce1d8cef2` returned incomplete
  for `bash run.sh run approved-reattach1`. The utility mistook the
  cached kernel path printed by `nix path-info` for a build and interrupted
  evaluation. The utility transcript confirmed all seven cells finished
  and command session 50479 returned 130. Only the graph and an empty
  toolchain file exist. No build, guest, roots or outstanding processes.
  Resolution `ffae042c-2df0-4746-9755-c3255a4284d9` recorded the evidence.
- Operation `549af1d7-d312-4473-b39e-5fbcb0d19fe0` owns the separate
  `bash run.sh run approved-reattach2` attempt, with explicit guidance
  on cached paths. Native Luna/low launch receipt
  `01a26a05-ba8b-70c2-9ec3-b566b6f8a73e` matches the selected utility
  policy. On aitherdev the local links under
  `gcroots/managed-attach-975bb868-28346001-approved-reattach2-` are
  `candidate` for `/nix/store/7qm7a3ankfw9gxr45hwbcwjjj709f271-dev-workspace-0.2.0`
  and `web` for `/nix/store/iajkpsl2ly5ww4cg3n81ga2r3n0sc54g-dev-workspace-0.2.0`.
  Implementer3 released both duplicate links after verifying the diagnostic
  pair below and checking that the attempts had finished.
  Session 74707 returned 1 after about 450 s. The guest reached
  `PILOT_HISTORY phase=new` and `PILOT_GATEWAY phase=managed-display`.
  The probe reported `PTY closed before expected marker ANSWER`. Guest
  cleanup finished. There is no VM output link. The app's native link
  and root-owned 0444 attach marker matched the selected inputs.
  [Guest log](snajpagent-managed-attach-pilot/run-approved-reattach2/vm.log)
  records HTTP 200 with two idle rows, one Responses and one token-count
  request, zero catalog requests and zero refusals. The helper dropped the
  terminal bytes and child status, so the Python exit does not identify
  which step failed. The exact native binary sent RESERVE with either
  tested locale on a disposable socketpair. It also attached twice to
  the same local scratch owner on inherited FD 3 and detached cleanly.
  Both logged host inspections precede the managed command. They do
  not establish that the dispatcher reached Inspect. Collect a bounded
  stage and exit result without retaining private terminal text.
- I inspected the diagnostic delta. The PTY fixture classifies known
  messages, records the child result and samples process milestones.
  The independent STATUS runs only after a failure. The original
  assertions and pinned application and Web outputs are unchanged.
  Five early-exit cases and the existing PTY and reattach controls
  passed. The [manifest](snajpagent-managed-attach-pilot-diagnostic-975bb868/source.sha256)
  has SHA-256 `b2c1f47f0ef6db25a4568b1a4e5a60078a1a2275cb9c4128cd1a98e6e8574dd6`.
  The [preflight](snajpagent-managed-attach-pilot-diagnostic-975bb868/preflight-exact-diag1/derivations.txt)
  projects VM `npcs1ay6xkshaxjpk4i0nwk8b6rpwvbi` without a kernel build.
  Only the installed guest exercises the whole command, including Ruby
  and Go admission. Which stage failed remains unknown.
  Estimate four to six minutes with the cached inputs.
- Registration `e1190f09-dcb0-467e-b854-2aa0123c16ca` remained
  unsubmitted on unchanged retries. The thread held only initialization
  and settings, with no launch receipt or command. Cancellation at
  12:01 UTC was confirmed as `canceled-unsent`. The fresh fallback
  watcher `01a26a22-2470-7740-9781-0a8b3bae4a29` has the selected
  Luna/low and full-access policy and owns one
  `bash run.sh run approved-attachdiag1` from the diagnostic directory.
  Use the new `gcroots/managed-attach-975bb868-28346001-approved-attachdiag1-`
  prefix on aitherdev for this proof through acceptance or diagnosis.
  The [diagnostic guest](snajpagent-managed-attach-pilot-diagnostic-975bb868/run-approved-attachdiag1/vm.log)
  failed in about four minutes. Command session 28926 ended with status
  1. `PILOT_ATTACH` observed the wrapper, Ruby and portal. It classified
  the screen as `installed-authority`, the child exited 1 and the original
  peer was detached. No positive native frontend sample. The gateway saw
  one Responses request, one token count and no model query or refusal.
  Only the candidate and Web links exist, pointing to the same outputs
  as `approved-reattach2`. Keep that diagnostic pair until the corrected
  successor is realized and comparison is complete. Nix pruned three
  already dangling auto-root references during enumeration. No named
  output was removed. No operation remains active.

The actual generated declaration `bjrwqibk…` selected Nix 2.34.8
`i4bv0lvk…/bin/nix-store`, then `nix`, then `b8y93ncn…/bin/nix`.
On `905f0f44` the guest chain failed while the same-output control
passed. On `190ed527f613b7582728fc19bc67e7aca2a598c4` both passed.
Changing the declaration or selected profile still failed. The focused
Go 1.26.6 command and root tests passed in 0.140 s and 0.072 s.
See `/tmp/snajpagent-nix-authority.GFlFByE5/` and its
`pilot-root-release.log`. The real-declaration overlay used a synthetic
registry and profile. Installed daemon and CLI proof still need the guest.

The preceding Daybreak checkpoint was
`0f8d95ed1060ba054274e28e322c63071d84a2b8` on `74aeec73`. Implementer5 replayed
the 54 ordered patches through `db5eb288` as `b520b616` with the predicted tree
`708bae11`. The two context changes surround the new Codex 0.175.0 and
codex-web `662375a6` pins. The separate `6ee96a34` correction refuses an
unsupported managed Daybreak request before effects and on cold read.
Ordinary Daybreak replay, focused Go and Ruby checks, pin checks and package
evaluation passed. Recovery refs under
`refs/recovery/snajpagent-daybreak-20261212/` preserve the old local and
published heads, default and successor steps. The feature push used the
exact `c461e526` lease. Runtime observer `7576a64c-c37d-4c1d-9a7f-dbd3d9bce2ef`
reported success for [Check 48963321599/1](https://github.com/aither64/dev-workspace/actions/runs/48963321599/attempts/1).

The [explicit attach](design.md#managed-cli-attach-to-the-original-ready-lead)
uses the original ready receipt, current host, supervisor and peer, inherited
lock on FD 4 and one attested terminal stream on FD 3. Dispatcher `861c5233`
and Ruby `b520b616` retain the focused evidence from `7fd62593` and
`db5eb288`. The Go race run passed after an earlier compile timeout.
Ruby passed 18 cases and 212 assertions. The [marker producer](design.md#issue-the-terminal-attach-marker-in-the-selected-package)
preserves the four-field supervisor marker. Opt-in, mismatch and effective
package override checks passed. The six-case PTY check against the built
link and the actual managed guest are pending. The parked source uses native
`283460013203ca4aa71ea4eaa07c40c139332ae3` and shared `662375a6`. The 23
in-memory gateway cases, PTY stub and pre-rebase overlay checks passed.
The lock for `0f8d95ed` was resolved before parking, without a guest run.

Independent high-risk component reviews here use retained read-only
`reviewer0` (GPT-6.2 Sol/xhigh), General, Architecture and repetition,
Scope and proportionality, and Risk and compatibility. At `0f8d95ed`
the reviewer found a post-start kill that could leave a raw terminal and
a process-directed signal the wrapper could swallow. Implementer3 fixed
both in isolated `2d146aea`. The admission deadline ends at handoff.
An actual interrupt survives startup and goes to the same frontend, which
the launcher reaps after releasing both locks. I accepted this direct
remediation after inspecting the change, focused Go and race results
and three real PTY cases. Queued TERM, targeted INT and foreground TERM
restored termios with cached `cd6bb64b` and matching frontend sources.
The installed `28346001` pair remains untested. See
`/tmp/snajpagent-attach-signals.x937Stnq/verify-repo.log`. The
advisory on user guidance belongs in dev-workspace `docs/dev-sessions.md`
and the private protocol reference in native `design/session-view.md`.
Refresh the consumer pin after correction. The marker alone cannot prove
safe terminal behavior.

Codex-web preview `260078c7` on `31c0fd9a` passed
[Check 48960393185/1](https://github.com/aither64/codex-web/actions/runs/48960393185/attempts/1).
The equivalent single commit `d4a8faaee0c56c41ce4f08423eb275e70f1e521a`
on Daybreak `662375a6` passed 60 browser and 23 focused Go checks.
Reviewer0 cleared preview fencing, authorization, paging and ordinary
Daybreak behavior. The reference omits the inherited saved Daybreak field.
Address that advisory with the shared provider work. Implementer5 published
the reviewed head with an exact lease and retained
`refs/recovery/snajpagent-preview-daybreak-20261212/`.
[Check 48963993539/1](https://github.com/aither64/codex-web/actions/runs/48963993539/attempts/1)
passed under `277168a9-f613-4f63-bde8-5054b52f0b19`. Downstream pin and
renderer work remain separate.

### New, provider, history and Stop

The local portal `a79a6271c9d939a666069ad5f5305e4e38a92729`, tree
`111670c9653d55f3f141e82d4f048f97484f9665`, adds the exact journal fix
`16753d59` and the four-file enrollment factory from `cf8e09af`. The two
separation evaluations passed with the default input and with `b29f4387`.
The rendered probe matched the tested hook. The focused command test
passed. See `/tmp/snajpagent-journal-enrollment.MM5XVN4w/combined.log`.
This preserves the Go sources from the positive private pairing. It
leaves the enrollment caller out and keeps the generic lock unchanged.

The preceding portal `7953d0b3b893f360f963e9bb0acc6b922438f4df`, tree
`59f07ba46c6193e05f72e637aae7f6a4db659666`, adds Stop evidence
`a501d99f`, protected history `3e24be9f` and gateway opt-in `7953d0b3`.
All eleven blobs and the three patches match the reviewed components.
The codex-web pin check, five affected Go packages and focused Web
tests passed in the offline shell. See
`/tmp/snajpagent-private-composition.hLV0iEKl/combined.log`.
The original race and helper tests apply to their earlier exact inputs.
No new route, default, schema or pin. The registered window is free.

The fresh native entry at isolated `698ed4e1d653fe3f612647b3f2363f1d99f1f478`
uses the original PTY parent, a single startup report and a commitment to
the first operation and text. It attests that automatic goals are off.
The native history suite passed 22 cases, including three managed cases.
Config, UI input, storage, six terminal FD cases, eight existing controls,
style and manual checks passed. The precommit test binary built from
these sources is `eea0d184ab2b59933751ed7584240c04f8868ba7643335ed547d3c1a5478232a`.
See `/tmp/snajpagent-managed-new.QLKqnPcd/checked-managed-final.log`.
Isolated Go `806a9eafef8fbed21834d7613a369e35e612dc19` on `a79a6271`
passed six packages, four focused Web cases, four race packages and eight
owner repetitions. See `/tmp/snajpagent-go-managed-startup.GQT2C9Vu/`.
Its paired check with this binary retained the detached
owner, observed the off state and sent zero provider requests. Wrong
digest held with no session. The fixture needed a private 0700 auth
directory. A separate input adapter at `020ae419` reuses one attested
connection for each dispatch or lookup. The caller still owns the
admission checks, durable issuance and client close. Reviewer0 held
the adapter in the four high-risk lanes. A failed preflight or a wrapped
identity error on a valid connection could report an uncertain write
before Submit. Implementer1 owns the Important correction. The issuance
stays held after possible submission.
I accepted the narrow fix `99ee24cec29f0a6fe84711d0d24f7482aa208a14`
after checking the changed dispatch logic, both new Unix fixtures and
the SV/1 submission boundary. Both cases failed before the fix. The
adapter suite, race and ownerlaunch connection check passed afterward.
A foreign peer or a possible write remains uncertain. No retry grant,
wire format or caller ownership changed.

Reviewer0 held `806a9eaf` in the four high-risk lanes. Omitting the
managed field from a continuation can skip the stage comparison. A
visible Ready record can also survive a failed directory sync and
give a later Inspect a positive result. Both findings are Important.
Require an exact stage digest for both modes and prove the owner made
Ready durable before granting it. Update the private ownerlaunch and
supervisor READMEs to distinguish traditional launch and reconciliation
from the marked Inspect-only path. The current CLI guest uses the earlier
launcher and cannot verify this component.
Reviewer0 cleared `fc578d86162997d5853a7ad94f94cd9bba1bf567` in
the four affected lanes. The retained reader now requires the original
stage even when the mode is omitted. Both Web reads compare the accepted
input. Only the original supervisor can attest a successful directory
sync on a managed Ready record. A lost reply can recover by Inspect.
The pinned launcher and Web suites and race checks passed, as did
the private paired launch with `851f73aa` and zero provider requests.
See `/tmp/snajpagent-go-managed-startup.GQT2C9Vu/review-final.log` and
`review-native-851f73aa.log`. The private READMEs distinguish the two
launch modes. Include the advisory about diagnostic raw Inspect and
legacy retry in the API comments during consolidation.

Reviewer0 held `698ed4e1` in the four high-risk lanes. A transient
provider failure can trigger another request after the operator who
started a manual goal detaches. Compaction can also reach the provider
before the ordinary response check. Implementer0 owns the blocking
correction. Keep the original manual goal turn and attachment generation
through each request. Losing that attachment must stop any new goal
request, even after reattachment. Preserve the accepted direct turn
and ordinary retries. The new fixtures reproduced both an extra request
after a 503 and a summary request on the replacement attachment.
Correction `851f73aa8b22ec4d776776a07b8cd862577c25ce` retains the
initial attachment through provider attempts and compaction. Both
regressions passed on the final local build, including explicit resume.
Three managed startup controls and three ordinary retry checks passed.
Reviewer0 cleared the native correction under General, Architecture
and Risk. The separate test-only fix
`279b3dcfb2b05d20b20d376a32d6366fed4bf578` waits for the committed
completion of the exact interrupted turn. Reviewer0 cleared that medium
risk change under General, Architecture and Scope. The pinned control
passed three goal cases, the non-goal case, rejection and timeout.
Both reviews used retained read-only Sol/xhigh. Implementer0 owns the
two-commit composition and exact feature publication checks.
The older usage-limit fixture stopped before journal completion on both
the parent and candidate. A temporary wait for completion passed on both.
See `/tmp/snajpagent-managed-new.QLKqnPcd/lease-final-*`. Preserve the
original binary and `retained-851f73aa/snajpagent` with SHA-256
`55f4f7fc5f6d7b566050385555c0cf46807b6eff360263f17da2e15557e172bf`
for affected review and pairing. The positive launcher and marker checks
on `698ed4e1` are preliminary only. The marker fixture confirmed refusal
by the `d9428ff7` predecessor, no session and no marker. See
[package controls](gcroots/managed-new-marker-905f0f44/evidence.md).
The unpublished marker now requires both the zero-request launch check
and a separate one-response protected readback on the same executable.
The [package brief](design.md#managed-startup-and-first-input) keeps
the installed cgroup, journal pin and cold Web proof in the guest.
At `f31ec3723458db77225b46302d1761c6575d2800` on `905f0f44`
the [rendered hook](gcroots/managed-new-marker-905f0f44/package-proof.md)
passed both checks with `851f73aa`. The first fixture incorrectly
required the user message to be last. Native appends context. Matching
the exact user message once allowed one response and two stable masked
reads without a journal change. A worknote outside supported coverage
and the old native executable each withheld the marker. Verify the
actual Nix builder and closure after independent review.

- Implementer2 adopted nonblocking occupancy at `c461e526` after the FIFO
  regression. Isolated writer `739a3eb1` passed four mixed-process winning
  orders and preserved exact attached replay using the original passive
  upload claim. The focused Web, uploads, vet and Ruby 20/154 checks passed.
  The Daybreak replay `68e72f2f` on `0f8d95ed` was already committed at
  restart. Exact ordinary requests retained Daybreak and performed no model
  queries or new writes. Changed policy, stale progress and conditional
  retirement preserved the winner. Web, uploads, vet, Ruby 20/154 and
  switch 2/9 passed. The focused batch covered collection, profile switch
  and naming failure. See the combined evidence at
  `/tmp/snajp-creation-writers.0g6vENPr/writer-combined-checkpoint.md`.
  **Hold writer adoption and the HTTP consumer.** Reviewer0 found a
  blocking capacity race. Two distinct first publications can exceed the
  shared bound and prevent cold startup. Three important gaps affect
  confirmation of visible writes after failed directory sync, cold startup
  pausing a live naming call, and passive observation during an ordinary
  start or fork. The advisory concerns retaining the entire upload catalog
  under destination locks. Implementer2 owns the fixes and focused
  two-process regressions. Architect0 settled cold recovery on the
  existing verified authority directory. A sole opener may recover before
  dispatch. Concurrent servers must observe existing work passively and
  retain shared ownership until local writers finish. The metadata lock
  stays distinct. Without the directory, observation alone is allowed.
  Draft deletion and collection can race a different process's publication
  before catalog retention. Serialize that interval on the existing
  private uploads directory, derive retention from disk and skip destructive
  cleanup while ownership is uncertain. Keep retention outside destination
  locks and include a competing delete or collection in the regression.
  A predecessor writer with no attributable disk state still needs exclusion.
  The corrections are committed in isolated `bbe01e1b` on `68e72f2f`.
  Mixed writer, capacity, recovery and replay cases passed. The separate
  transition, naming and bound fork checks, uploads and production vet
  passed. See `/tmp/snajp-creation-writers.0g6vENPr/writer-remediation-evidence.md`.
  Package-wide vet still reports the existing Go 1.25 testing API usage
  in tests for a Go 1.24 module. Reviewer0 held `bbe01e1b` in the
  affected four-lane review. Shared last-slot serialization and live
  naming exclusion now work. A blocking gap remains if publishing a
  direct receipt loses directory sync or retaining the upload fails.
  Another slug can claim the same unbound draft, and retry can reach
  CLI initialization before proving ownership. Require one durable
  owner, real payload preservation and no duplicate dispatch across a
  competing POST, replay, DELETE and collection. Four Important findings
  require a clean refusal without an orphaned UUID at full capacity,
  retirement by the on-disk deficit, recovery of the saved browser POST
  when a second portal confirms an undispatched attempt, and bounded
  catalog reads during cleanup. The start fixture models a journal and
  a lock. Only the interrupted fork exercised the actual Ruby path.
  A temporary provider hold at cold recovery can require a new cold open.
  Implementer2 reproduced both lost-retention cases with nonempty files
  and confirmed the orphaned UUID and missed retirement in a 0.942 s
  baseline run. The [writer corrections](design.md#authenticated-new-through-the-existing-preparation-workflow)
  keep the saved request if its owner cannot confirm dispatch. A poll
  from an already opened progress page may identify the receipt using
  `X-Workspace-Preparation-Receipt`. That header conveys no authority.
  The first corrected batch passed in 8.554 s for Web and 0.086 s for
  uploads. It preserved the original payload through the conflicting
  POST, DELETE and collection and verified both capacity corrections.
  See `second-review-{negative,first-controls-2}.log` in the same directory.
  The second correction `a972af2782f5156b43d6b4eeaeb3f35eee6d55cc`
  passed the mounted Chromium recovery, direct retry, interrupted
  first-link and changed-claim tests. Draft DELETE and collection each
  opened the catalog four times at both one and 24 claims. The store
  confirmed the batch with one directory sync at each size. See
  `/tmp/snajp-creation-writers.0g6vENPr/writer-second-review-evidence.md`.
  Reviewer0's affected four-lane review closed the tested direct-form,
  capacity, retirement, progress and batch-read findings. It held adoption.
  An ordinary preparation can still dispatch a copied upload footer as
  plain text without owning the draft (Blocking). A missing or changed
  retained payload can prevent the sole cold portal from starting
  (Important). Preserve the original retry and hold the affected operation
  and unsafe cleanup while keeping unrelated reads and status available.
  Both failures reproduced on `a972af27` in 0.756 s. See
  `/tmp/snajp-creation-writers.0g6vENPr/third-review-before.log`.
  The store discards ready-file checksums. File attributes alone cannot
  detect a same-size replacement with all checked attributes unchanged.
  Isolated `e98233e58f413fd16c7aca1dda7874c82acfa272` now holds the
  copied wire and keeps cold reads available on a missing or resized file.
  Web and uploads tests passed in 2.829 s and 1.732 s plus uploads vet.
  See `/tmp/snajp-creation-writers.0g6vENPr/writer-third-review-evidence.md`.
  Reviewer0 closed the tested direct cases and returned two Important
  prepared cases. A lost file can prevent cold reopen between ready
  publication and UUID compaction. Saved claims can admit replay, retry
  or naming before checking the files. Implementer2 owns both fixes
  on the isolated head. Architect0 clarified that only positively
  attributed payload loss can defer the affected cold mutation. Active
  acceptance requires a fresh check and status remains passive.
  At `8076e90c8440a7be281f3a28ca5a17d92d42549b` the correction
  separates passive confirmation from file checks and returns cold
  payload failures per request. Both failures reproduced on the parent.
  The 14 focused Web and uploads cases passed in 5.240 s and 1.422 s,
  plus uploads vet. DELETE and collection still use four catalog opens
  at one or 24 claims. See
  `/tmp/snajp-creation-writers.0g6vENPr/writer-fourth-review-evidence.md`.
  Reviewer0 confirmed both fixes in the four affected lanes. One
  Blocking finding affects confirmed session-file deletion between
  publishing ready and compacting the UUID. An authorized deletion
  leaves a tombstone that can block the whole cold opener. The earlier
  unconfirmed draft deletion test cannot establish this behavior.
  Implementer2 owns the cross-process correction.
- The [private provider operation](design.md#private-managed-provider-operation-for-the-original-ready-lead)
  was published via `3068ad50c0d193af19b30efc70144002a6f2ee9e`.
  Reviewer0 identified a missing grant check after terminal sync at
  `11f77b61` and unproved access-program metadata on the newer DTO.
  Accepted the focused `f2af5e31` corrections after inspecting the check
  and allowlist. Negative controls failed before the fix. Authorized retry
  returned the durable proof without another frame. Old schema-1 replay
  and four affected packages passed on the adopted inputs. Preserve golden
  replay for DTO evolution. Shared file mechanics are deferred. Installed
  catalog proof and explicit-only shared settings remain prerequisites.
- [Native enrollment](design.md#offline-enrollment-proof-for-installed-new)
  is published at `b29f4387089c9aafefa7e4b240b2a53f1bd9ddf1` on
  `62baac2f`. The pinned build, style and 11
  synthetic storage cases passed. The watcher failed session binding before
  launch, so the parent monitored one build. The sample trace showed no
  network calls. See `/tmp/snajpagent-enrollment.tVRkvMxt/evidence.md`.
  Reviewer0 cleared that exact native component with no required changes.
  Restore the reference section boundary in `design/authentication.md` at
  documentation consolidation. The fast-forward was verified over SSH,
  with master unchanged at `a7c2d628`. There is no feature-push CI run.
  Implementer5's isolated Go caller `df42e495` passed focused Go and race
  checks plus synthetic storage through the actual precommit helper.
  See `/tmp/s5-installed-enrollment.OqJeme/evidence.md`. Implementer4's
  [factory](gcroots/enrollment-package-3068ad50/evidence.txt) at `cf8e09af`
  passed default and override evaluation and synthetic FD 3 checks.
  The predecessor and a false closed-FD result withheld the marker.
  Reviewer0 cleared the factory and found an Important gap in the consumer.
  A restarted portal can sample a valid directory B while the retained
  worker still holds a descriptor on A. Hold subscription-dependent effects
  until the original worker and the sampled directory are joined. Require
  a stable replacement before admission with zero new issuance or input.
  Preserve passive issued lookup and gateway-only behavior. Implementer5
  delivered `d735eeab2bc5f3d6421f2095b19eb6cebe36b852` on `df42e495`.
  The isolated correction holds further subscription work after a
  possible start, including the first input after a fresh launch. It
  checks retained reservations before advancing them to handed off.
  Earlier failure controls and passing focused Go and race checks are in
  `/tmp/s5-installed-enrollment.OqJeme/retained-worker-evidence.md`.
  Reviewer0 cleared the conservative hold under General, Architecture
  and Risk. Reconcile the writer overlap before adoption. Subscription
  input still needs the actual worker directory and the final link proof.
  Local readiness cannot establish issuer, account or model entitlement.
- Native `28346001` carries the reviewed `a8689e9a` first-completion proof,
  including same-request retry. The [first protected page](design.md#first-protected-new-page-for-the-original-lead)
  needs both original input and completed output, exact writer and journal
  identity and grant revalidation through publication. Implementer0 owns
  native changes. The isolated writer and helper `b6580517` on `62baac2f`
  passed 19 history cases, store and VM reader tests, style and manual
  rendering. The predecessor skipped optional v2 and appended without
  changing the existing prefix. A cold read of the synthetic journal
  opened no credentials and made no network calls. See
  `/tmp/snajpagent-initial-page.piVG0BRF/evidence.md`. This proof covers
  one direct completed text turn. Reviewer0 cleared the private native
  contract in all four lanes. I verified the advisory deadline fix in
  `d9428ff70fb012ab53577405eef08579b1a09378` over `b29f4387`.
  The eleven-path replay matched exactly. The final user preview scan
  now checks the deadline before accepting the projection. The regression
  failed before the change and passed afterwards, along with 11 storage
  and 19 history cases. See `/tmp/snajpagent-native-go-page.GWBcu2v8/evidence.md`.
  Require the named paired
  test to mask both rows. The earlier named case tested structure alone.
  Implementer4's [Go reader](gcroots/go-protected-history-0f8d95ed/evidence.txt)
  at `1c4c0375` passed ownerlaunch, history and sessionview plus the first
  two under the race detector. The prior native helper refused the new
  request. The isolated
  gateway opt-in `37195094` passed providerconfig and four focused Web
  tests plus two digest and replay overlays. Clean `cd6bb64b` supplied
  parser evidence for the unchanged parser at `28346001`. Reviewer0
  cleared `1c4c0375` and `37195094` in all four lanes. Keep the two
  strict object decoders for this release. Both reject duplicate fields
  and trailing data, with different field limits. Revisit sharing the
  decoder on the next framing change. With native `d9428ff7` the real
  private owner held three descriptors for the same directory and two
  writable descriptors for the same journal. The Go predicate required
  exactly one each and stopped before the helper read. See
  `/tmp/snajpagent-native-go-page.GWBcu2v8/go-native-diagnostic.log`.
  Native listener and renderer duplicates account for the 3/2 observation.
  Require at least one match for each pinned identity within the same
  authenticated writer. Finish the full bounded scan and still require
  a writable regular journal. Implementer4's [two-file correction](gcroots/go-journal-alias-7953d0b3/evidence.txt)
  at `16753d59` passed ownerlaunch, history and focused race tests.
  Reviewer0 cleared that admission change under General and Risk.
  With the same native binary and fixture, `TestRealNamedProtectedOwner`
  passed in 1.66 seconds. Both reads returned the same two IDs and
  masked both synthetic canaries in each row. The original controller
  stayed attached, the journal hash was unchanged and one committed
  Submit produced one loopback POST. Neither read used a token-count
  or catalog request. Older held. The fixture reaped the owner.
  Implementer0 published `d9428ff7` by SSH fast-forward. Both native
  defaults remained at `a7c2d628`. Nonclean, partial and multi-turn
  history remain open.
  Implementer4's [private Web handler](gcroots/go-protected-web-16753d59/evidence.txt)
  on `16753d59` is isolated at `b63a156ff904676e834bb5fd4bbaf54c2ff52a66`.
  The focused Web tests passed normally and with the race detector,
  including both orders of publication and revocation. They used
  synthetic host and source proofs. No installed audience or route.
  Reviewer0 found a blocking release-order problem in the four high-risk
  lanes. A recorder accepts an encoded page before the real HTTP server
  flushes its buffers. The writer pin, operation locks and deadline must
  cover the server's transport write. Verify a real blocked flush and
  timeout with no later body delivery. Keep client consumption outside
  this guarantee.
  The [real HTTP regression](gcroots/go-protected-web-transport-b63a156f/evidence.txt)
  failed at the connection write on `b63a156f`. The two-file correction
  `6935b878de695524ffd0400233daa9128e058e2e` passed the affected Web
  cases in 4.991 s and under race in 8.954 s. Reviewer0 closed the
  blocker under General, Architecture and Risk. The local boundary
  covers a bodyless HTTP/1.x read through the transparent diagnostics
  writer. Revalidate it with the installed issuer. A buffering wrapper
  or interceptor could invalidate this result.
- Published native `62baac2f118de1cb0393b7569c0cb58c23588e28` adds the
  reviewed Stop helper. Eight binary/legacy cases passed. The isolated Go
  consumer `fff23577` on `a6ba0a7c` passed Stop, sessionview and race checks
  including real synthetic legacy input. See [adapter evidence](gcroots/go-stop-evidence-a6ba0a7c/evidence.txt).
  Follow the review advisories on structural chain and selected transition
  scope, signed identities and unsupported encodings. Caller proof of live
  writer descriptors or independent stopped custody remains necessary.
  Reviewer0 cleared the Go adapter for private composition. The remaining
  advisory calls for a real binary live-owner check under the full Stop
  deadline. The helper supplies no Stop attribution or public authority.

The [single-host Team IRC design](design.md#single-host-irc-for-an-opted-in-team)
uses native IRC over connected Unix streams passed by the supervisor.
It preserves the workers' provider networking and limits room access to the
explicitly admitted cohort. Implementer1 delivered isolated native
`c2b7056e` on `b29f4387`. The C suite and 28 Python cases passed before
the final shutdown correction. A duplicate FD could keep the peer open.
The final managed stream test covered EOF with that duplicate held, and
style passed. See `/tmp/snajpagent-team-irc.DWh6WF/evidence.md`. The old
runtime cannot restore this endpoint. Reviewer0 identified two Important
client issues. A refused channel join can leave one or both streams live.
An unsolicited join could also open a channel outside the admitted room.
The two regressions failed on the original code. I accepted the focused
correction `afbe4188b830a948b9dc1f1a6cc91ef57b16aa68` after inspecting
the managed-only room checks, paired close and test logs in
`/tmp/snajpagent-team-irc.DWh6WF/review-c2b7056e`. Managed refusal,
room scope, stream, ordinary rejection and style checks passed. All 28
Python cases passed on the correction. Keep failed runtime
cleanup, transferred descriptor disposal and both grant acknowledgments
in the supervisor handoff. Operator consent and two-worker proof follow.
The [IRC component](design.md#single-host-irc-for-an-opted-in-team)
was consolidated at `1cd94893bd5c2bef79767e640633def17da6d953` over
`82f21946`. All six blobs match `afbe4188`. The native build with the
audio-device configuration, three focused stream, refusal and room
tests and style checks passed. Keep the clean isolated source at
`/tmp/snajpagent-irc-integration.eBIBYr/native` until composition.

Reviewer0 held the [formal delivery](design.md#one-managed-member-and-its-first-formal-assignment)
component `0d66f647` on `b531e509` in the four high-risk lanes.
The original private fixture passed normal, race and related adapter
tests but assumed it could know the member's native ID before Start
(Blocking). Four Important findings concern the actual connected peer,
the v2 terminal result after failed sync, passive report lookup after
the active turn changes and unique IDs in the receiver's namespace.
Implementer1 owns the consumer changes on `e786eb0e`. The v2 supervisor
also needs proof of durable publication by the original invocation.
No installed Team or IRC grants exist.

### Earlier portal publications

The portal feature branch was rebased and published at
`9c4d14eefc2dc109c975f116bf4247c90bd67c0c` over `978489a1`, which
includes shared goals and codex-web `31c0fd9a`. The first 35 commits replay
the accepted series with ordered patch and path equivalence. Their tree
`6428e0df9ca1fa641f8298f32b400e16068ef781` matches the independent
merge-tree calculation. The last commit is the five-path Go goal-pause
transport, patch-equivalent to `def3eb407`. The pin validator, Ruby syntax,
focused creation, tracking, history and Stop admission checks passed.
Post-replay Go checks passed for sessionview, inputadapter, exact owner
observation and the focused New, tracking and history cases. The earlier
runtime and sessionview race checks apply to the accepted transport bytes.
Both former heads are retained at
`refs/private/2026-12-11-snajpagent-portal-integration/before-goals-978489a1/{local,remote}`.
Published through an exact lease on the old feature head `0cc4e528`.
[Hosted Check attempt 48908670784/1](https://github.com/aither64/dev-workspace/actions/runs/48908670784/attempts/1)
passed under runtime observer `05a04dad-620b-4b79-b7fe-d273c894e9a1`.
Published portal `6f1ec16c` adds the terminal connector, fixture forward
transport, private Stop coordinator and typed settings transport. The
exact [Check attempt 48911265187/1](https://github.com/aither64/dev-workspace/actions/runs/48911265187/attempts/1)
passed under runtime observer `82cb2702-3f04-4ac4-ba6e-1cd849ee02f4`.
Published portal `d6a82d25` adds the original upload claim reader and
the installed New member request layout correction. Its
[Check attempt 48912859707/1](https://github.com/aither64/dev-workspace/actions/runs/48912859707/attempts/1)
passed under runtime observer `faea13df-7f54-492a-bd85-97bd5739948c`.
Published portal `5154d5e9` adds `22ea29a5` installed authority, provider
projection and root proof, the explicit package factory and compatibility
reference, and the fixture preview producer.
[Check attempt 48914453406/1](https://github.com/aither64/dev-workspace/actions/runs/48914453406/attempts/1)
passed under runtime observer `4a18fa25-f567-45e8-90ab-8cfe817464a1`.
Published portal `7c9ebf18` adds the private New handoff, exact passive
receipt reader and admitted terminal FD handoff.
[Check attempt 48916846160/1](https://github.com/aither64/dev-workspace/actions/runs/48916846160/attempts/1)
passed under runtime observer `4a2ca218-12e0-4090-904f-0c5bf833de09`.
Published portal `c461e526` adds ready-lead custody, private member
start/inspect and the passive creation occupancy reader. Its
[hosted Check](https://github.com/aither64/dev-workspace/actions/runs/48960914264/attempts/1)
passed under runtime observer `22cfd220-84cf-4530-ade8-33a63981d68a`.

The [refreshed installed New and history pilot](snajpagent-new-history-pilot/rebased-9c4d14ee/README.md)
pins published portal `9c4d14ee` and native `9a88bb9b`. It covers one
tracked creation, cold ready replay, history during a classic exact-ID CLI
attachment and exact installed drain, with synthetic provider and
redaction inputs. Source, lock, input graph, cached kernel and KVM checks
passed. The [review packet](snajpagent-new-history-review.md) is complete.
Retained `reviewer0` (Sol/xhigh) completed the high-risk General,
Architecture and repetition, Scope and proportionality, and Risk and
compatibility review on portal `9c4d14ee` and native `9a88bb9b`. Both
blocking fixture defects are corrected and verified by focused checks.
The stopped reply can omit `main_pid`, and the test still proves systemd
MainPID zero and an empty cgroup. The fixture starts the unit once, polls
the exact issued invocation until its owner-private socket is published at
mode 0600, and authenticates it before proceeding. Seventeen focused
startup cases passed. The refreshed source manifest is
`a9a5ae9d4016b18a6031fb497eb564b807e333e80bdfac2e56d2de450892d659`.
The original fixture and host-only source remain preserved.

The review's Important generic candidate pin and retained-state transition
findings stay open for delivery. The installed VM uses the verified
compatible native override, and its durable records and operations stay
inside the disposable guest. Those findings do not hold this run. Keep
actual candidate publication/usability and registered activation behind
their respective fixes. The advisory pre-tracking privacy interruption
remains an explicit hold. Host runtime and continuation documentation
corrections belong with the delivery fixes. The exact derivation paths and
no-kernel-build dry run remain prerequisites within the reviewed runner.
Registered native verification operation
`20f5303a-91fa-49a7-af6b-fc6e8d95f3a5` owns the one `attempt1` command.
The utility confirmed source checks and reported a dry-run plan for 70
derivations and 27 fetched paths. The dry run
contains no local kernel build, and the runner saved the exact candidate,
Web test and VM [derivations](snajpagent-new-history-pilot/rebased-9c4d14ee/attempt-attempt1/derivations.txt).
The installed VM booted, then `TestSnajpagentNewInstalled` failed at
the tracked-New call with `members/lead/requests` absent in the admitted
instance directory. The operation exited 1 in 404 seconds and QEMU cleanup
completed. The New provisioner omits the private member request directory
required by real `StageWorker`. The failure occurs after exact host readiness
and before any worker stage, issue or input. The correction at `d6a82d25`
uses the existing private-directory provisioning. A test reproduced the
failure on the original code through real `StageWorker` and passed on
the corrected bytes. Verify-only still refuses a missing retained path.
Implementer3 is preparing a new fixture with the fixed portal and the
same native pin. The affected-lane follow-up is with `reviewer0`.
The attempt retains separate candidate and Web test roots. The failed
VM derivation has no result root. Preserve these inputs and the log
before accepting a new attempt.
[Guest failure](snajpagent-new-history-pilot/rebased-9c4d14ee/attempt-attempt1/vm.log)

The bounded managed CLI path needs a connection the launcher has already
attested. The Go connector is published via `92560c3`. Focused
and race checks passed, including refusal of a same-UID replacement before
sending terminal bytes. The native one-shot frontend is committed in
the separate attach worktree at `d04908a8`. It consumes inherited FD 3 and
cannot look up, launch, replace or resume an owner. Six PTY fixture cases,
the native base tests and the scoped classic attach checks passed.
Managed admission and dispatch follow these two parts. Published native
`cd6bb64b` combines settings `254b298c`, attach `6e67dc0e` and the
forward helper. Combined focused checks passed for private FD attach,
forward and V1 history, VM public projection and nine SV/1 cases.
The original dedicated forward helper remains at `a0d1ae82`.
Its fixture-only Go transport is published via portal `c9f669c3`.
Implementer4 owns the first native completed-response protection proof.
No paused child or VM was restarted during reconciliation.

Architect0's live goal read and unlocked idle replacement brief is accepted
after the settings source window. Accounting and policy enforcement remain
separate. Architect0's portal Stop sequence is accepted, and implementer0
has committed the private coordinator with injected authority and terminal
evidence at portal `e0fb19c0`. Focused and race checks passed.
Production Stop still needs exact terminal metadata and admission across
dispatch paths. The New source trace identified the missing installed opt-in
and store-registered root proof, the existing immutable upload text wire, and
the shared preparation/operation handoff. The first dependency brief is
accepted. Installed opt-in and root proof are checked in isolated
`7b0e748f`, including a disposable Nix store proof of the exact root
relation. The composed layout/authority regression passed on exact
`d6a82d25` plus the isolated authority change. The same bytes were
adopted at local portal `22ea29a5`. The first installed scope holds subscription-dependent execution
until positive native enrollment evidence is available. Implementer5 owns the
read-only original upload claim, adopted at local portal `6c084fef` after
focused and race checks. The managed attach admission and lock-handoff
brief is accepted. Its shared receipt reader must be sequenced with New.

The retained-state source trace confirmed the package transition and
unregister reader gaps. Receipt-only and partially attributed records
must remain held. Coherent native records need passive typed inventory
before the Pi or legacy interpreters, including original issuance and
prepared drain. Allowing a package transition, lifecycle recovery or
unregister still requires its own compatible action boundary.

The [successor pilot](snajpagent-new-history-pilot/rebased-d6a82d25/README.md)
pins published `d6a82d25` with the original native dependency and the
same reviewed guest stimulus. The manifest
`49d3f31351d1080f9aa6a75d117d32f9877d8c0eb8edbb638e658a6a0be53a82`
passed verification. A fresh VM uses independent private state and roots.
The fixed synthetic request strings in the fixture remain the same.
`reviewer0` accepted the exact narrow layout correction and fixture
for this retry. Native verification operation
`a3860bfa-a586-4b13-9475-ec81a04c1f23` owns the one `attempt2`
command. It recorded exact
[derivations](snajpagent-new-history-pilot/rebased-d6a82d25/attempt-attempt2/derivations.txt)
and a plan of 14 local derivations with no local kernel build. It exited
1 and QEMU cleanup completed. Candidate and Web-test roots are retained.
Tracked New returned ready revision 3 with committed original
`input_received`, ready tracking and an exact running host. The fixture
then polled the history route but never met the idle/two-row assertion
before its outer context expired. The last request ended canceled.
Gateway response count, cold replay, attachment and drain were unproved.
The history diagnostic counter shows 388 successful reads before the final
canceled request. Implementer3 reproduced the fixture gateway's rejection
of an otherwise valid native request carrying its pinned host-context
suffix after the expected user item. The original guest retained no
gateway count, so this is a confirmed fixture defect and a likely cause
rather than a measured POST outcome from attempt 2. A successor fixture
will check the exact user item and pinned suffix, retain bounded failure
counters and preserve the original workflow assertions.
[Attempt 2 log](snajpagent-new-history-pilot/rebased-d6a82d25/attempt-attempt2/vm.log)

The [gateway correction fixture](snajpagent-new-history-pilot/rebased-d6a82d25-gateway/README.md)
uses the same portal and native pins for attempt 3. Its sealed execution
manifest is `d8278f9a65a7a9006788a994762c43376e4894e021a17f6fc38bf55dd97e0eb4`.
Fifteen focused handler cases passed. A disposable local native owner
produced the exact `input_received`, one accepted Responses POST, no
refusals and two idle rows through the native helper. The local registration
was retired. `reviewer0` cleared the fixture delta for the installed run.
Registered native operation `32b2c26c-d657-4888-9d89-fee1e6a90135` owns
one `attempt3` command, with the exact derivations and no-local-kernel dry
run recorded by its runner. Attempt 3 passed and QEMU cleanup completed.
The installed workflow committed the original input at sequence 5 and
made one synthetic Responses POST, with zero refused requests. Both Web
processes read the same two idle history rows. The cold process read
while the exact classic CLI held the terminal. The stale host stop
refused, the exact original invocation drained, and journal and scratch
evidence survived. All three expected output roots were verified.
The fixture uses synthetic provider and redaction admission and does not
exercise the newer managed FD command or prepared New handoff.
[Attempt 3 result](snajpagent-new-history-pilot/rebased-d6a82d25-gateway/README.md#attempt3-passed)

The shared preview consumer has a registered codex-web worktree on
`31c0fd9a`. Implementer1 committed the newest-only browser overlay at
local `022dc1cc`; the locked Go conversation suite and 127 browser
contracts passed. Independent review found a retraction race when a
delayed Older request loses access after an identical newest snapshot,
and a missing custom-embedding contract. Local follow-up `e892c1d7`
addresses both and preserves occurrence keys for older unscoped durable
rows. Focused Go and 134 browser tests passed. Affected review accepted
the denial and key fixes. Local `97f00b49` closed the reset after identical
newest. Its affected review identified one remaining path after reconnect
clears and then re-admits the same generation. The accepted correction and
custom-client reference are in published `260078c7`. The shared producer
`5154d5e9` passed focused race checks.
One and sixteen listeners each used one observer, three forward passes
and two reverse reads. Production exposure still requires exact source and
publication protection.

The native completed-response protection slice is committed locally at
`426a2b1c`. Its focused synthetic checks passed, including rotation
of credentials before body, literal-free reread and successful predecessor
append. Coverage remains confined to the first clean managed lineage.
The independent review found a blocking gap. A local work note can enter
the provider projection outside the lineage flags. Passive skill discovery
and hosted-tool activity are also uncovered paths. An echoed literal from
any of them could receive a positive receipt. The final literal scan can
exceed the intended proof budget. Implementer4 reproduced the disclosure
in four auxiliary-input fixtures on the reviewed binary and owns the
isolated correction. The Stop evidence helper is parked at its accepted
sizing, with no draft changes.
The isolated correction `b0002678` passed twelve native history cases, including all
four failing lineages, positive credential rotation and predecessor
replay. Scoped response and VM-public units also passed. Affected review
accepted those corrections and found that terminal-only assistant snapshots
can still drop citation or unknown-part provenance before the eligibility
check. Isolated `38008f10` applies the check at raw message snapshots and
keeps it through a later clean snapshot. Seventeen helper cases and the
focused decoder test passed. Affected review precedes primary adoption.
The Stop metadata helper has resumed in its own isolated checkout.
Installed New authority is published through portal `22ea29a5`.
The isolated private preparation handoff `98027926` passed focused Go
and Ruby checks, including schema-4 coexistence in existing readers and
the real worker request layout regression. Exact 11-path convergence on
`5154d5e9` and Web compilation passed. The 11 paths were adopted as
`333b42c3`, with the shared receipt reader next.
The first fixture uses explicit
naming and text-only input. Worker-visible upload
custody, the rest of the shared naming workflow and public selection remain
required before full delivery. Endpoint enablement also requires an exact
pre-receipt occupancy check across ordinary and managed portal writers
or a proved installed single-writer constraint.
Architect0 owns the targeted mixed-writer admission brief. The Team
member stage/inspect brief is accepted for a private additive wire version
and a separate later formal delivery package.

The exact-slug receipt reader was adopted as `fa80dc92`. Focused Go and
predecessor fixtures passed, plus a combined check with the private handoff
and original ready replay. Implementer5 owns sizing the original ready-lead
join. The two-file lead attach launcher was adopted as `7c9ebf18` after
focused Go and race checks with injected custody, real Linux socket
attestation and a disposable FD handoff child. Exact current owner,
installed dispatch and CLI authorization remain separate.

The explicit factory consumer on isolated portal `cea62af0` and native
`cd6bb64b` built successfully in 108 seconds. The realized app has the
expected four-field marker, fixed native symlink and direct native
closure reference. Its verified GC root is
`gcroots/snajpagent-factory-cea62af0-cd6bb64b`. The post-fixup checks
reached the expected missing-launch rejection and empty auth status.
A PATH-alias permission warning did not fail the build.

## Workspace restart checkpoint

Preserved for the prepared workspace update on 2026-12-12. The goal and
queued prompts remain in place. Lead-owned command sessions have exited.
The worker-enabled package watcher completed and its exact output remains
rooted. The installed-host VM has not been started.

- Dev-workspace local and published feature head is `3c5177d62b303c628eab14570eb86fd677637bd7`.
  Its index was empty. Implementer3 has uncommitted `sessionview` exact-turn
  changes and tests. Implementer5 has uncommitted internal New/initial-input
  changes and tests plus the adjacent agentbackend README. Preserve both
  owners' tracked and untracked paths and reconcile their checks before
  granting an index window.
- Native local and published feature head is `9a88bb9babba15f2af9715e324c8f60e9f860a41`.
  The dedicated history worktree remains at `844457e4d1611d01215b9457d1b4764307d39b6c`.
  Both were clean. No default-branch integration or profile activation occurred.
- Hosted Check run `48897388107`, attempt 1, was in progress for `3c5177d6`
  before this checkpoint. Exact observer registration
  `6097c627-1a13-44bc-91d0-afc5518bb070` was unconfirmed after a same-ID retry.
  Inspect the exact run and original registration after activation before any
  retry. No new run or second watcher was started.
- Implementer2 was mapping lifecycle writer dependencies and implementer4
  provider switching. Implementer1 completed stopped certification. A later
  capacity inquiry `765e5bf3-d13a-4a2d-a34b-64cf23d83b28` was refused with
  workspace maintenance pending. No new presentation assignment followed.
  The native goal and Stop brief still has no confirmed architect turn receipt.

The user resumed work. The maintenance operation records `cancelled` with
accepted continuations for the lead and implementers 2–5. The local and
published heads, empty index and both owners' draft changes match the
checkpoint. No child was restarted during reconciliation. GitHub reports the
exact prior run still in progress. The original monitor status remains
unconfirmed, and the same run is observed through GitHub directly.

A second prepared workspace update asked the lead to pause again. No
lead-owned command remains running. The dev-workspace index is empty and
local head is now `426c3a7539cb9254aa4aa1d7c67ee616576edd77` on published
`3c5177d62b303c628eab14570eb86fd677637bd7`. The local commit is the accepted
exact-turn client. Confirm implementer3's explicit index-window release
before granting another window. Implementer2 received the passive custody
opener assignment and has draft `sessionlaunch` changes. Implementer5's
initial-input changes remain uncommitted. Preserve both sets of drafts.
The same capacity inquiry to implementer1 was again refused with maintenance
pending. No new presentation assignment was issued. The installed-host VM
remains unlaunched, and the original CI attempt was last seen in progress.
The user resumed again. The maintenance service recorded the lead and
implementers 2, 3 and 5 continuations accepted. The dirty paths and empty
index reconciled with the checkpoint. Implementer3 confirmed the exact-turn
commit and explicit index release. The maintenance service later recorded
`cancelled` with no pending participants for this session. No interrupted
child was restarted. The earlier capacity inquiry was retried with the same
message ID and queued. Await native delivery before allocating live
presentation work.

The latest prepared update requested another pause. All lead-owned command
sessions exited. The managed CLI attach capacity inquiry
`4b6dad71-2e63-48c7-a1ba-ce47193d0843` failed with maintenance pending.
No CLI attach package was assigned. Slots, queued prompts and the active
goal remain intact. Check exact partial effects and accepted owner reports
before any retry after activation.

- Dev-workspace local head `7e1434f6268926777cdfdcf6b3867b4c8c52eb83`
  remains one commit ahead of published `0cc4e528`. Implementer5's
  unstaged Ruby and Go schema-8 tracking changes and new tests remain.
- Primary native head `9a88bb9babba15f2af9715e324c8f60e9f860a41` has
  unstaged `pause_active_goals` source, docs and tests from implementer0.
  The dedicated history head `844457e4d1611d01215b9457d1b4764307d39b6c`
  has implementer1's unstaged forward helper, public projection and native
  fixture changes. All three indexes are empty.
- Original CI run `48904551294` attempt 1 for `0cc4e528` was in progress.
  Runtime registration `6ef97ff1-553b-4d81-96d2-de777c21dfce` was confirmed.
  The same attempt completed after the update. Creation smoke passed.
  Essential contracts failed in the ownerlaunch canceled-read fixture.
  Maintenance reported complete with our continuations accepted. No child
  was relaunched. The installed-host VM has yet to run.

## Next actions

At 19:34 UTC I checked the registered branches and updated codex-web
after publication of `93424543`. Counts use their merge bases
with the indicated defaults. Counts exclude isolated drafts. Test and
fixture counts are estimates by path.

| Branch | Default | Files | Added | In test or fixture paths |
| --- | --- | ---: | ---: | ---: |
| dev-workspace `95b5a17a` | `3ef0edf7` | 255 | 63,217 | 33,516 |
| snajpagent `16605a93` | `a7c2d628` | 75 | 10,746 | 4,889 |
| codex-web `93424543` | `662375a6` | 18 | 2,397 | 1,496 |

Prioritize the installed path through the existing form, composer and
conversation handler. Reuse the current pilots. Add test infrastructure
only where a missing observation blocks that proof.

The next installed milestone is authenticated New with a protected first
answer and a cold read after withdrawing creation permission. Keep the
[classic CLI pilot](snajpagent-new-history-review.md#installed-result-after-this-review-snapshot)
and managed terminal proof separate from protected history.

1. Verify the [host startup change](#combined-new-form) and catalog
   fixture in a fresh guest. Prove one HTTPS submission,
   first answer, both declaration transitions and drain on the selected pair.
2. Verify the [native assembly](#upstream-source-and-adoption) in the full
   fixture suite, including Office and VM channel cancellation.
3. Finish the full acceptance scenarios for streaming, composer/Stop, lifecycle,
   Team and opt-in IRC, provider switching and shared goals. Bring the
   live Stop proof under actual installed admission and verify recovery
   across a portal restart. Recheck companion Daybreak feature heads
   before composing the remaining provider changes.
4. Review the complete committed changes independently before long integration
   tests. Obtain separate explicit approval for deployment and default-branch
   integration.

| Package | Owner | Status |
| --- | --- | --- |
| Implementation plan and verification brief | lead | Complete after architect0 delivery timed out before the design turn started |
| Provider, fallback, and authentication evidence | implementer0 | Accepted |
| Portal and goals integration evidence | implementer1 | Accepted |
| Worker and IRC evidence | implementer2 | Accepted |
| Session process and storage boundary, Pi scope revision | lead | Complete after architect0 dispatch exited without a receipt |
| Full scope and release acceptance revision | lead | Complete after architect0 dispatch exited without a receipt |
| Managed owner, CLI control and host feasibility | implementer2 | Exact master proof accepted for the supervised PTY and two native clients |
| Provider routing and fallback feasibility | implementer0, lead live probe | Accepted fixture and both live provider paths |
| Native Daybreak fallback capability | implementer0 | Committed and published at `01a53e2e`, native fixtures and standard-model live probe passed |
| Shared native auth directory | implementer0 | Committed and published at `c9cf0188`, two-owner rotation fixture passed |
| Native composer and queue correctness | implementer0 | Published at `945fa398`; all three baseline reproductions corrected |
| Exact active native turn controls | implementer0 | Committed at `6a9bb867`; exact-turn and clean owner restart passed. Full portal Stop and interruption recovery remain open |
| Portal and goals base selection | implementer1 | Accepted source feasibility. Final goals composition pending upstream acceptance |
| Fork and plan handoff | architect0 | The [initial design](design.md#fork-and-approved-implementation) separates an exact export and a new native child from operator approval of a proposal. No automatic transfer or launch |
| Native goal and Stop brief | architect0 | Accepted [native pause brief](design.md#native-pause-of-goal-continuation-for-stop). Exact owner, turn and goal-set revision precede separate cancel intent |
| Native goal read and edit | architect0, implementer2, implementer1, implementer3, reviewer0 | [Operator read and idle edit](design.md#typed-native-goal-reads-and-an-exact-operator-edit), Go reader and adapter `64946a36` cleared. Shared GET `7c5646e7` published via `93424543`, Check passed. Private view `b45a926c` cleared for one mount on a newly rendered dialog. Pairing, policy and accounting pending |
| Native goal pause for Stop | implementer0 | Published `2c3ce267`; exact fixture passed two pauses, separate cancel and matching interruption, clean restart and partial/unknown verified prefixes |
| Go native goal-pause transport | implementer0 | Committed `def3eb407`; accepted exact passive state and typed receipts for `2c3ce267`. Runtime, focused Web and race checks passed |
| Portal Stop orchestration | architect0, implementer0 | Local `e0fb19c0`; exact pause/cancel, durable intent and injected terminal proof. Focused and race passed. Native terminal read and production suppression remain separate |
| Shared goals baseline replay | implementer5 | Published `9c4d14ee` over `978489a1`. Replayed prefix matches `6428e0df`, transport remains equivalent. Focused post-replay checks passed |
| Isolated host control and accounting feasibility | implementer3 | Accepted for the two disposable user units |
| Read-only host resource sampler | implementer3, implementer5, architect0, reviewer0 | [Private reader](#on-demand-resource-observation) and process count cleared. Panel correction `8ea10674` accepted. Installed permission proof pending |
| SV/1 session view client | implementer1 | Accepted at `bdf4d4b8`, focused and repeated race tests passed |
| Optional master-derived package | implementer4 | Committed at `197393ea`, sandbox build passed |
| Supervised native owner launcher | implementer2 | Accepted and committed as `5aa6a2af`; native fixture retired |
| Retained identity and predecessor writer proof | implementer5 | Accepted exact predecessor evidence; passive codec committed at `8d169917` |
| Installed host unit and launcher | implementer3 | Host fixture accepted, module and launcher committed at `974a3ff6`; VM composition pending |
| Passive supervisor | implementer2 | Committed at `c0dcca28`, exact command and socket verified |
| Go history projection | implementer1 | Committed at `a8420d86`; focused shared handler and race tests passed |
| Passive native history helper | implementer1 | Committed at `844457e4`; final native, Go projection and browser overlap checks passed |
| Combined native feature head | implementer0 | Published at `9a88bb9b`; focused exact-turn, history and live-to-stopped proof passed |
| Go private history transport | implementer1 | Committed at `3daa703d`; fake-child and real native helper paging, expiry and recovery checks passed |
| First certified stopped history bound | implementer1 | Committed at `3c5177d6`; complete, header-only and torn stopped helper fixtures passed |
| Native receipt after owner restart | implementer0 | Accepted clean native restart proof. Replacement owner stayed unknown and original durable events remained readable |
| Go exact-turn SV/1 operations | implementer3 | Local commit `426c3a75`. Focused tests and real native intent exchange passed. Separate interruption journal step lacked its fixture reader |
| Hosted hostcontroller cancellation fixture | implementer3 | Reproduced reset on 127/200 baseline runs. Test-only fix accepts genuine peer close and requires canceled/zero observation. Fixed 200/200 and race passed. Local `07728351` |
| Portal-side host control | implementer3 | Controller `b9bd9658` and passive observer `a0b23625` committed |
| Lead-only session launch composition | implementer3 | Committed at `36a1ec1a`; focused continuation, hostcontroller and supervisor checks passed with fake peers |
| Native provider configuration in portal | implementer4 | Accepted at `0c3005d4`; exact stock and patched parser checks passed |
| Generation-bound conversation input adapter | implementer4 | Committed at `21f27ce7`; native idle queue/edit fixes passed. Route exposure still needs admitted dispatch and exact receipt custody |
| Passive tracking manifest | implementer4 | Committed at `94a5fe5e`; focused schema 8 and predecessor checks passed |
| Opt-in portal runtime package | implementer4 | Published at `e8bbf7f9`; isolated passive smoke build, marker, fixed executable and registered root verified |
| Installed host pilot check preparation | implementer4 | Locked [disposable VM fixture](snajpagent-host-pilot/README.md) prepared for portal `e8bbf7f9` and native `9a88bb9b`. Dry run and KVM check passed. Run the VM after the applicable independent review |
| Registered-workspace retained state fence | implementer5 | Committed at `c9ba99ad`, predecessor regression and candidate checks passed |
| Internal creation reservation | implementer5 | Binding reservation `c0d61f00` and fresh registry reader `a3036dee` committed |
| Managed New receipt | implementer5 | Passive schema 6 codec committed at `033bf5b6` |
| Internal New acceptance and continuation glue | implementer5 | Committed at `e909f0f4`. Candidate-only cold reload and exact ready proof passed with fake peers |
| Actual initial input admission | implementer5 | Local `5171a11c`. Focused Nix checks on the committed exact-turn transport passed, including one real adapter Submit to a synthetic peer, cold lookup and same-owner hold |
| Internal New runtime composition | implementer5 | Published `f3ea4004`. Exact fixture verified one Submit, passive retry, receipt-gated ready, and no provisioning on stale or changed inputs. Installed root/renderer/owner and HTTP/manifest wiring remain |
| End-to-end New pilot verification seam | implementer4 | Accepted plan to reuse the installed-host VM with two separate guest Web test processes, actual loopback Responses fixture, and existing CLI/drain checks. Browser HTTP proof also needs the authorized read route |
| Admitted worker launcher and wire | implementer2 | Launcher `675e14ff`, wire `70e6c396`; final exact native fixture passed after removing an inspect/launch lock race. Owner rechecked all four registrations retired/stopped |
| Exact whole-session drain proof | implementer2 | Committed at `5c53729d`; focused fake-host/race/vet passed. Drain remains bound to caller-proved current ownership |
| Lifecycle writer dependencies | implementer2, architect0, reviewer0 | The [passive host check](design.md#retained-identity-feasibility-slice) `8fdc0767` cleared with one return-value advisory. An older drain alone cannot establish current ownership |
| Passive original-lead custody opener | implementer2 | Committed at `81462c4a`. Focused and race evidence passed for original continuation/custody only. Currentness and lifecycle effects still need caller proof |
| Explicit archive drain checkpoint | implementer2 | Published `5d4f4164`; race/vet, fake loss/recovery, prior reader refusal and pending lifecycle fence passed. No ordinary archive or cleanup |
| Candidate ready-lead history endpoint | implementer3 | Local `7e1434f6`. Focused handler tests passed with four tabs sharing one helper and an admitted redaction lease held through publication. Trusted startup and real tracking/redaction still needed |
| Installed New and history pilot | implementer3, reviewer0 | [Attempt 3 passed](snajpagent-new-history-pilot/rebased-d6a82d25-gateway/README.md#attempt3-passed) on portal `d6a82d25` and native `9a88bb9b`. One committed input and provider POST, cold attached history and exact drain. Earlier failed attempts retained |
| Live transcript presentation | implementer1, implementer5 | Dedicated native `a0d1ae82` and local portal `c9f669c3` accepted. Native helper and Go forward/reverse fixture evidence passed, including race. Combined native build, portal observer, shared presentation and production protection follow |
| History redaction and ready tracking source | implementer1 | Source trace accepted. Ready tracking has an existing owner. Production redaction needs a native scope-bound, rotation-safe protection source; fixture-empty proof is separate |
| Production history protection | architect0, implementer4 | [First proof assigned](design.md#production-protection-for-public-history-ranges) on published native `cd6bb64b`. Covers a newly completed response with complete known source protection. Uncovered historical, partial and other visible rows still hold |
| Admitted schema-8 prepare and ready writer | implementer5 | Local `c855d799`. Focused real Ruby/Go lock and tracking fixtures passed. Unattributable marker-only or partial tracking still holds. Ready uses retained input and binding proof without a native resend |
| Trusted New startup and rendering | implementer0, architect0, implementer2, implementer5 | Implementer2 owns installed opt-in, provider projection and Nix root proof. Original upload claim read adopted at `6c084fef`. Shared New handoff still needs both dependencies and exact worker namespace custody |
| Exact live owner observation for history | implementer4 | Published `0cc4e528`. Hosted canceled-child test saw Linux socket reset instead of EOF. Test-only fix `638b840a` passed 100/100 targeted and ownerlaunch race |
| Managed CLI terminal connector | implementer2 | Local portal `92560c3` adopts exact `ef7f0bd7` bytes. Socket substitution fixture verified zero terminal bytes and EOF. Focused ownerlaunch and sessionview passed on the rebased base |
| Native terminal FD frontend | implementer1 | Local attach branch `d04908a8`. Isolated inherited FD 3 using existing SA/5, six PTY cases and scoped classic coverage passed. Exact managed admission and CLI dispatch follow |
| Managed CLI admission and dispatch | implementer3, implementer5, implementer0 | Published `975bb868`. The alias correction `d9615ea5` and continuation fixture resolved the installed failures |
| Daybreak preview | implementer4, implementer5, reviewer0 | Reviewed and published `d4a8faae`. Hosted checks passed. Consumer pin pending |
| Native upstream scope | architect0, lead, implementer0, implementer4 | [Inventory and verification brief](design.md#native-changes-for-upstream) written. History source and idle input corrections in progress |
| New concurrent writers | implementer2, architect0, reviewer0, implementer3 | Published fixture correction `362bde07` via `1b22c698` after the failed Check |
| Delete recovery | implementer5, implementer2, architect0, reviewer0 | Ruby fix published at `517373fc`, passive marker correction at `e83dad3e` |
| Provider operation | implementer1, reviewer0 | Review findings addressed and adopted as `3068ad50`. No public grant |
| Offline enrollment | implementer0, reviewer0, implementer5, implementer4 | Native `b29f4387` published. `e785312f` accepted for the Web form. Live directory check remains open |
| Native Stop consumer | implementer4, implementer2, reviewer0 | Reviewed `fff23577` adopted as `a501d99f`. [Live binary check](#stop-inventory-and-installed-dispatch) on `135a9def` passed. Installed caller admission remains open |
| Two protected rows | implementer0, implementer4, implementer1, reviewer0 | Live `d9428ff7` and `16753d59` paired read passed. Actual installed startup pending |
| Portal composition | implementer3 | Accepted local `a79a6271` over `975bb868`, including journal aliases and the opt-in enrollment factory |
| Protected Web publication | implementer4, reviewer0, implementer1 | Cleared `6935b878` published as `b531e509` over `905f0f44` |
| Retained native inventory | implementer5, architect0, reviewer0 | Accepted `433ec534`, consolidated as `9e3572b2` and adopted as `8b923a9f` |
| Attachments | architect0 | Define the first admitted use on New and Send. Current installed inputs stay text only |
| Team IRC | architect0, implementer1, reviewer0 | Published `1cd94893` with `2e8be2b1`. Private namespace correction `15cd80de` accepted. Prove supervisor custody first with two disposable recipients and no traffic. Native handoff and worker bootstrap remain separate |
| Formal Team delivery | implementer1, implementer3, reviewer0, architect0 | Accepted `41fb6c22` pairing of `210b2ae9` and `6cf2a557` with injected authorities |
| Ordinary provider fork CI | implementer1, reviewer0, implementer4 | Published `905f0f44`. Exact Check passed |
| Input on one attested connection | implementer1, implementer4, reviewer0 | Adopted `99ee24ce` and `020ae419` in local `a474033b`. Installed caller pending |
| Managed New marker | implementer4, reviewer0 | Cleared `f31ec372`, adopted `0345e90d`. Sandbox passed at `c827e341` with `82f21946` |
| Original worker enrollment | architect0, implementer0, reviewer0 | Native `70fdd3ce` passed synthetic A/B, 25 history and four legacy tests. Go `bf667ad1` passed focused, race and paired real peer (0.865 s). Reviewed. Caller join pending |
| Second protected turn | architect0, implementer0, implementer4 | Native `267c07a6` and private Go `fd3f151b` both cleared. Pairing passed, Web opt-in pending |
| Installed Nix command | implementer3, reviewer0 | Actual alias passed on `d9615ea5`. Installed managed CLI continuation guest passed |
| Authenticated New consumer | architect0, implementer5, implementer3, reviewer0 | Reader, decoder and default-off module adopted locally through `c02bd424` |
| Managed PTY startup | implementer0, implementer3, implementer4, architect0, reviewer0 | Native `82f21946`, portal `c827e341`. CI passed. Dispatcher `ee820090` adopted in `dc6365e3`. Passive inspection `347a29a8` cleared |
| Installed action grant | architect0, implementer0, implementer3 | Reader `4b344c4d` cleared. Accepted the module guidance correction at `1fddf2bf`. Keep the option off |
| Registered HTTPS guest | implementer4, implementer3, implementer1, architect0, reviewer0 | [Guest](#combined-new-form) `00c58032` passed the first activation. `7fb9e671` reached POST 202 and failed on status 200. `954a9a1e` confirmed one accepted POST, paused at `host-issued`. Published `56f75aa8`. Owner 4 preparing the guest with accepted catalog correction `ad514a8c` |
| New form and installed admission | implementer5, architect0, reviewer0 | [Form replay](#combined-new-form) `d7efa027` passed. Producer `23c35556` cleared, published as `95b5a17a` with guide clarification |
| Upstream native changes | implementer0, implementer1, implementer3, reviewer0 | Startup and conditional input published at `16605a93`. [Private assembly](#upstream-source-and-adoption) corrected and accepted at `5416977d` |
| Host activation fixtures | implementer5, reviewer0 | Published `f08cec8f`, affected shard passed locally and in CI |
| Hosted Web fixtures | implementer3 | `174d152f` published as `5fa4ba3f` through `3a2370e3`. Hosted Check passed |
| Managed delivery storage | architect0, implementer1, implementer2, implementer5, reviewer0 | [Private store](design.md#one-durable-managed-delivery-record) and claim pairing cleared. Team fix `f8067cb5` accepted. Combined normal check passed on `135a9def` |
| Stop and provider publication | architect0, implementer2, implementer3, reviewer0 | Private reciprocal checks through `01f96f6d` and retained Stop correction `899bb3df` cleared. No installed writer |
| Concurrent New and Send | architect0, implementer4, implementer1, implementer3, implementer5, reviewer0 | [Same workspace](design.md#one-durable-managed-delivery-record) composition `fa37e567` accepted. Cleanup correction `47820ee5` accepted. Owner 3 splitting the model query from the locked worker. Qualification and installed admission pending |
| Offline paired provisioning | implementer0, implementer1, architect0, implementer4, reviewer0 | Private Go caller `0bbbfed6` and verifier `1a59684a` accepted. Cold admission `ddd31681` accepted with schema 3 service held. Producer `2bf6cd76` accepted after the EOF correction. Host command and external first-use record pending |
| Web Stop | implementer3, implementer2, reviewer0 | [Live opener](#stop-inventory-and-installed-dispatch) `ab2ae103` cleared. Corrections through `d1de03c0` accepted. Both [two-process cases](#stop-inventory-and-installed-dispatch) passed with the original live owner |
| Direct composer | architect0, implementer4, implementer3, implementer1, implementer5, reviewer0 | [Live Send](#live-send-and-passive-retry) `a531340e` accepted after correction. Shared retry published at `438dea11`. Review cleared `bf848ce9`. Cold startup with paging and Send accepted at `f96dc280`. Owner 5 joining `47820ee5` and wiring the Web permissions privately. Installed Send off |
| Continuing history | architect0, implementer0, implementer4, implementer5, reviewer0 | [Repeated direct turns](design.md#protected-paging-across-repeated-direct-turns) writer `bfe01539`, helper `07c0a0d4` and Go `4d5b5ee0` cleared. Exact pair passed. Web `11acfcb4` cleared |
| [Safe live prefixes](design.md#live-assistant-text-from-committed-response-fragments) | architect0, implementer2, implementer5, reviewer0 | Producer `a289029d` and post-cancel input `76691d49` accepted. Timing correction `e1edebdc` in affected review. Go reader `4a221fc6` accepted after plain text correction |
| Native suite | implementer0, implementer2, reviewer0 | Viewport `a4335cac`, VM-off link `63f00d74` and Office `21bdc881` cleared. Combined build `77e6a582` passed. Full check at `1bad7b3d` stopped at the second save in the terminal fixture. Terminal and channel passed on `c5197ef7`. Upload and download passed on `9cdc67da`. Mosh correction `1bc7d98a` accepted, continuation released |
| Package upgrade with required restart | architect0, implementer5 | Exact `3ef0edf7` refusal passed against strict source. Never-managed exclusion and two mixed pairs pending |
| Provider switching dependencies | implementer1, implementer4, implementer5, architect0 | [Explicit-only shared validation](design.md#private-managed-provider-operation-for-the-original-ready-lead) `93424543` published, Check passed. Private pair `df1a70fb` accepted with isolated write denial. Private Web publication `64ed3292` held for two HTTP/1 findings. Owner 1 implementing prompt Pending. Native fixed-profile change follows the overlapping live viewer work. Gateway-only release remains unchanged |
| Exact native settings selection | implementer4, implementer1 | Native `254b298c` published via `cd6bb64b`. Fourteen focused SV/1 cases, loopback Daybreak, style and manual passed. Typed Go transport published as `11d6f8a6`. Portal action and serving evidence pending |
| Combined native attach and forward helper | implementer4 | Published `cd6bb64b`. Combined focused FD, history/V1, VM public, SV/1, style and manual checks passed. Separate refs and exact installed pilot pin retained |
| Generic optional candidate packaging | implementer0, architect0 | Factory and contract docs published via `29a82d57` and `caac2f53`. Independent review and exact disposable build smoke passed under `edaf70ef-eeef-45fe-bceb-406e68941bab` on isolated `cea62af0` with native `cd6bb64b`. Exact installed interfaces still depend on the selected consumer |

## Documentation

- [Implementation plan and verification brief](design.md), including exact
  reference revisions, operation coverage, compatibility, and pilot sequence.

## Repositories

- `dev-workspace`: registered worktree
  `worktrees/2026-12-11-snajpagent-portal-integration/dev-workspace`, branch
  `2026-12-11-snajpagent-portal-integration`, base
  `c360567db432eb33fc7633094ec1f0e0489f7039`. Resource sampler commit
  `77b3446fa24b7f41e741884c7ad33391c0fadc82` passed focused Go tests
  and vet in the project Nix shell.
  Published candidate packaging checkpoint
  `e8bbf7f99a9bae4eed3d0bbd29bf1963698b4904` includes `36a1ec1a` creation
  continuation, `70e6c396` worker wire and `033bf5b6` private New receipt.
  [Check run 48894736444 attempt 1](https://github.com/aither64/dev-workspace/actions/runs/48894736444/attempts/1)
  passed under runtime CI observer `e3cd0ed5-dd30-4ea6-9aa4-6856958d7be5`.
  The essential contracts and creation smoke ran. Extended checks require
  separate verification.
  Previous feature checkpoint `c9ba99addf449bd1813f13385bb95c1d25a1920d`
  passed [run 48889219622 attempt 1](https://github.com/aither64/dev-workspace/actions/runs/48889219622/attempts/1).
  Published follow-up `3c5177d62b303c628eab14570eb86fd677637bd7` includes
  `3daa703d` warm native helper transport, `e909f0f4` private New
  continuation, `5c53729d` caller-fenced drain, and initial stopped watermark
  certification. The real helper fixture used native `844457e4` with a
  disposable journal. The route still needs exact stopped lifecycle
  admission. [Check run 48897388107 attempt 1](https://github.com/aither64/dev-workspace/actions/runs/48897388107/attempts/1)
  completed at that exact follow-up head. Session creation smoke passed.
  The essential contracts job failed in
  `TestObserveReadyCancelsWhileWaitingForReplyEOF`, where the test saw
  `connection reset by peer` while expecting EOF after cancellation. The
  original run is retained. The owner reproduced the exact fault on Linux
  and verified the test-only correction through repeated Nix runs and the
  hostcontroller race suite before any hosted rerun. The accepted local successor commits are exact-turn client
  `426c3a7539cb9254aa4aa1d7c67ee616576edd77` and initial-input custody
  `5171a11ceeb63ee581b6ce39340e4100a8799485`. The test-only fix is
  `07728351829396cd7300d621f26df273079a9c85`. The next published head
  `81462c4a1fc575477618e723c0523009ad787413` includes these changes and
  the passive original-lead custody reader.
  [Check run 48901532172 attempt 1](https://github.com/aither64/dev-workspace/actions/runs/48901532172/attempts/1)
  passed under runtime CI observer `6cee5fde-80a8-43df-aeec-7aa55e7bebc3`.
  The newly published New composition `f3ea4004f96b63356c35b2ab2b96a8cdb1dd6588`
  has [Check run 48903064644 attempt 1](https://github.com/aither64/dev-workspace/actions/runs/48903064644/attempts/1),
  which passed under `ab5313b9-7ddc-4c12-8d26-66487400d020`.
  Published `0cc4e528f5e7c40ac83039e972e123ee2c370c99` adds the prepared
  archive drain and passive same-connection observation. The runtime observed
  [Check run 48904551294 attempt 1](https://github.com/aither64/dev-workspace/actions/runs/48904551294/attempts/1)
  under `6ef97ff1-553b-4d81-96d2-de777c21dfce`. Creation smoke passed.
  Essential contracts failed at `TestObserveStateExactOwner/canceled_state`
  where the child expected EOF and instead received `connection reset by peer`
  on `view.sock`. The test-only closure fix was verified at
  `638b840a002fa6c7b49f48281f1b8657d90f5a5a`. Ready-lead history
  `7e1434f6` and schema-8 writer
  `c855d7991d85dfed8f99bf5c6fffb7812a2a8831` retain their focused passing
  evidence. Their equivalents and the cancellation fix are in published
  `9c4d14ee` on the shared goals base. Daybreak later landed on both
  defaults, as recorded in the current checkpoint.
- `snajpagent`: registered worktree
  `worktrees/2026-12-11-snajpagent-portal-integration/snajpagent`, branch
  `2026-12-11-snajpagent-portal-integration`, base
  `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c`, published Daybreak checkpoint
  `01a53e2e1b7745c40bfe73c2e08c40f0c52a81ff`. [The maintained fork](https://github.com/vpsfreecz/snajpagent)
  supplies `origin`, and the original repository remains `upstream`.
  The current published checkpoint for the first protected HTTPS guest
  is `16605a93171590b6073acfd497790bc92e3c49be`.
  Published checkpoint `945fa39883b0caf940ce5e5e7dd14ac6d6d24ed0` includes
  shared auth and composer/queue fixes. Local exact-turn checkpoint
  `6a9bb8675a6fc0deb188a2a191f3d6b9d039fff0` passed the focused fixture.
  The combined history and exact-turn head
  `9a88bb9babba15f2af9715e324c8f60e9f860a41` is published on the maintained
  fork feature branch. Its focused runtime tests, full native store and VM
  reader suites, and style checks passed. This is the named native override
  for the earlier installed New pilot. The managed CLI test uses `28346001`.
- `snajpagent-attach` is the separately registered native attach worktree.
  Its local feature head `d04908a83b4aeaa431c39d09c6a1063bf4278744` starts
  from `2c3ce267`. Primary feature commit `6e67dc0e` carries the
  byte-equivalent change. Preserve both refs for eventual exact-head
  integration and provenance.
- `snajpagent-history` is the separate native worktree and feature branch
  for independent history-reader implementation, based on `c9cf0188`, with
  accepted local commit `844457e4d1611d01215b9457d1b4764307d39b6c`. The
  primary feature branch carries the composed helper for the candidate. Review
  the registered history head and its cherry-pick provenance during final
  branch preparation so the exact-head merge proof can be met.
- `codex-web`: registered feature worktree and branch
  `2026-12-11-snajpagent-portal-integration` at published
  `93424543975630bacdf8fae5053970340be80961`, explicit providers on
  negotiated Goals GET `7c5646e70804261acc7c3aa11a8b49b2cd01bbe7`,
  optional directory `c13ff0a547e8611cf237fb04bd46391192d1418f` on
  `438dea11498232b3c3cfa49917914c769b9cd624`, passive Send lookup on
  preview `d4a8faaee0c56c41ce4f08423eb275e70f1e521a` on Daybreak
  `662375a61c6dd1618a90571ee9f4a79db5c3aa93`. The portal still uses that
  Daybreak base.

## Results

- Inspected public snajpagent, the portal package source and the shared goals
  initiative contracts. Checked pinned reference paths against Git objects.
- The architect's same-ID dispatch timed out on `thread/settings/update` and
  then `thread/read`. Read-only diagnostics showed the retained architect
  thread timing out while the lead thread responded. The original retry
  snapshot has no proved turn. The lead consolidated the three investigators'
  reports from same-session records under workspace recovery authority.
- Product verification is planned. No provider, authentication, IRC, build,
  or deployment test was run.
- The runtime revision uses Pi's systemd and resource-accounting code as
  read-only reference. It proposes a distinct snajpagent launch contract and
  additive shared portal capabilities, with no Pi work in the delivery path.
- The final plan requires the same managed conversation in CLI and portal.
  The feasibility checkpoints can stop implementation on demonstrated
  infeasibility. A successful pilot proceeds to acceptance of the full scope.
- The installed host catalog contains a configured codex-lb profile with a
  versioned Responses base and private credential reference. An authenticated
  read-only catalog request returned HTTP 200 with a Responses-style list of
  13 models. An isolated one-shot probe using the source build at
  `a7c2d628`, ordinary API-key transport, and an eligible model returned the
  expected single-word reply with exit 0. No gateway transport patch is
  indicated. Endpoint and credential values were omitted from the evidence.
  The fixture needed a UTF-8 locale. A managed live profile switch still
  needs an end-to-end check.
- The native-owner probe confirmed unprivileged mount namespaces, private
  disk-backed scratch mounts and isolated loopback in a disposable process.
  The separate [host feasibility fixture](feasibility-host.md) passed for
  two registered units, including descendant drain, counters and attributed
  scratch. The real system-service launcher and native owner composition still
  need verification. The host fixtures were retired and cleaned up.
- The default portal and codex-web revisions still match the plan. The native
  upstream has advanced four commits to `a7c2d628`, touching quota recovery
  and gateway fixtures. The user confirmed that upstream `master` is the
  integration base. Keep the earlier master proof attributed to its revision,
  and use the exact verified master-derived pin for the delivered package.
- The goals API reference `0c261a3` remains published. The portal goals work
  has newer local commits and an open live verification step. Use exact goals
  source only as a feasibility reference until the accepted composition is
  available.
- The goals feature refs later advanced to dev-workspace `265bc6c3` and
  codex-web `31c0fd9a`. The latter leaves the shared conversation package
  byte-identical to the inspected API revision. Both defaults remain at the
  earlier baseline. The Daybreak companion's runtime feature ref advanced to
  `390806c6`. Reassess the exact accepted dependency graph before composition.
- Fresh refs at the candidate packaging checkpoint show dev-workspace goals
  `bf576851`, Daybreak `eec37eef`, and codex-web goals `31c0fd9a`. A later
  remote read found dev-workspace goals `aa67b534`, dev-workspace Daybreak
  `eec37eef`, codex-web goals `31c0fd9a` and codex-web Daybreak `662375a6`.
  The observed defaults were still dev-workspace `c360567d` and codex-web
  `d69f424`. Treat these feature heads as references pending accepted inputs.
  Their default branches still match the plan. These are comparison refs
  until the owner initiatives complete their delivery.
- [Portal feasibility evidence](feasibility-portal.md) establishes the
  independent default branch scope, additive adapter seams, and where retained
  lifecycle formats must refuse in predecessor writers.
- [Provider fixture evidence](feasibility-provider.md) passed on both master
  revisions and on the selected head with a disposable Daybreak prototype.
  The fixture proved shared enrollment and concurrent refresh, ordinary
  availability fallback and return to primary, restart, and token isolation.
  The account holder still needs to enroll the actual managed profile for
  the live direct-subscription check.
- [Managed owner evidence](feasibility-owner.md) passed on `a7c2d628` with
  real CLI attachment and a separate SV/1 client across a private scratch
  mount boundary. Old receipts were unknown across owner instances; receipt
  reconciliation, native owner policy and an actual browser restart remain
  implementation work.
- The retained architect has received no activation receipt after the
  original attempt and exact retry. The lead used workspace recovery
  authority to release the independent resource sampler from the documented
  host proof. The provider and native integration stay with their owners.
- The private enrollment directory is prepared and CLI enrollment has been
  completed by the account holder. Native offline status confirms the login.
  An authenticated catalog read returned HTTP 200 and advertises Daybreak
  for `gpt-daybreak-blue-latest` at low through xhigh effort.
- Live Daybreak availability fallback passed in registered disposable fixture
  `4006c2fd-85fa-4f2c-9f8c-dd2565426995`, since verified retired. The primary
  returned one synthetic HTTP 503. The patched exact-master transport binary
  (SHA-256 `f7f230416a534fef29b18c54c312835818971cd69c622e2285cbeb689fda4750`)
  returned the expected harmless response with exit 0. No subscription
  credential reached the primary. This records request acceptance at the
  selected model and low effort. The service supplied no treatment attestation.
  Repeat the managed end-to-end check on the final composed package.
- The companion [Daybreak creation initiative](../2026-12-11-daybreak-new-session/plan.md)
  uses ordinary model selections with the flag. After the user's deprecation
  update, the same native live fallback passed again on ordinary `gpt-6-luna`
  at low effort. The standard-model fixture
  `6f93e7cb-c76a-4a36-9f7d-9279cb361fa4` recorded one availability failure,
  exit 0 and the expected harmless response, with no credential mismatch.
  It is retired. The portal integration does not require the deprecated aliases.
- The [master-derived package](package-source.md) was built and rooted as
  `gcroots/snajpagent-package-a7c2d628-3` on aitherdev for the launch and
  transport fixtures.
  The pinned enrollment bootstrap also stays available
  through the aitherdev GC root `gcroots/snajpagent-bootstrap-a7c2d628` for
  `/nix/store/pbz5x1hmyfv4swhh4h984f0kqrwkac3i-snajpagent-development-env`.
  Retain it until bootstrap and live verification are complete and their
  consumer has a rooted package.
- Host launch research found static systemd bind paths require additional
  privileged work for hot member additions. The design now scopes a native
  shared auth-directory option so every per-worker dotdir can use the existing
  enrollment and its locks, with static scratch binds in the host unit.
- [Host launch feasibility](feasibility-host-launch.md) passed for scratch
  and auth directory semantics and offline unit verification.
- [Retained identity feasibility](feasibility-identity.md) proved existing
  Go and Ruby guards refuse a new kind in the shared binding store. An
  unregistered workspace can evade ordinary inventory by absence, so the
  planned unregister fence must preserve recovery coverage.
- [Native history feasibility](feasibility-history.md) verified passive
  exact live-style bounds and stopped reads through existing native readers,
  with zero warm same-bound payload reads. A bounded reusable reader and
  actual portal paging checks still need implementation.
- Published the sampler checkpoint at `77b3446` on the dev-workspace feature
  branch. The [Check run](https://github.com/aither64/dev-workspace/actions/runs/48884140712)
  passed under runtime observation `30168f3e-01ba-4f66-87ee-d1e405229efe`.
- The [second dev-workspace run](https://github.com/aither64/dev-workspace/actions/runs/48886736116)
  passed at checkpoint `5aa6a2af` under runtime operation
  `a906ea5e-d345-48ee-9535-54cf2bfa8892`.
- The [third dev-workspace run](https://github.com/aither64/dev-workspace/actions/runs/48889219622)
  passed at published checkpoint `c9ba99ad` under runtime operation
  `4a819c83-7aad-4141-9ae5-c86d647c8d49`.
- Local dev-workspace checkpoint `675e14ff522279290e0806b69e5091acfe00df46` also
  includes the bounded Go history adapter `a8420d86`, host-controller
  `b9bd9658`, composer dispatch `21f27ce7`, and internal reservation
  `c0d61f00`. The admitted worker fixture passed against the native shared
  auth build. No portal creation route is enabled yet.
- The explicit shared-auth selector passed a two-owner synthetic enrollment,
  concurrent rotation, reload and cold resume. Published as `c9cf0188`.
- The composer investigation found pinned SV/1 cannot prove exact-turn
  steering and can inherit terminal queue-editor state. Those controls need
  native correction before portal exposure.
- The supervisor wire derives the auth path from the workspace's private
  state root and canonical workspace identity. It reuses the enrolled store
  under administrative state, with no credential copies or checkout secrets.
- The staged worker operation passed a registered fixture from the Ruby
  verifier through the Go supervisor to a real native worker. It exercised
  digest refusal, disconnect, exact passive lookup, retry and stopped resume.
  Final fixture `37e9579e-a78f-4f2e-bfa8-09511b4b9352` passed after removing
  contention between inspection and launch. The worker reconciled a dropped
  reply by exact passive lookup and resumed the same native ID after stop.
  The fixture was retired. Focused race, vet, CLI command and Ruby verifier
  checks passed. The broader Go command suite was interrupted.
- Candidate packaging monitor `74591efb-c1ce-405b-94e1-13799f7e5ead`
  reported exit 0 for base `94a5fe5e`, packaging diff SHA-256
  `a5291c7b2763e69382d61418f4a8606f9f1e2ee4bd76fec882edbf9a82c25998`,
  and native `945fa398`. It built
  `/nix/store/4wpli0rs7lji44y3h15fwdhi2hv24pnz-dev-workspace-0.2.0`
  on aitherdev with verified registered root
  `gcroots/snajpagent-candidate-94a5fe5e-945fa398`.
  Retain for verifying packaging and the marker until the composed pilot
  candidate replaces this output. The build used the passive supervisor and
  exercised credential-free CLI startup and the host marker. Installed systemd
  and the full portal flow still need the disposable candidate proof.
- At the combined native head, the VM-enabled fixture passed four passive
  history cases and seven SV/1 cases. Fixture
  `dc6af6ab-a6ab-4c60-9e97-91e80fb9e305` certified a live exact watermark
  after steering, verified whole redacted assistant and steering rows, and
  returned matching rows for the stopped source with unchanged journal bytes.
- Clean owner-restart fixture `f1cd445e-e4b1-454e-ac74-74ae3be48c33` at
  native `9a88bb9b` preserved a verified original input and steering journal
  prefix. The replacement owner's passive lookup returned Unknown for both
  original operations despite an equal numeric lease generation. Same-owner
  lookup proves ID, disposition, event and sequence. Accepted journal text can
  be normalized, so exact rendered payload requires trusted retained dispatch
  evidence. The two fixture owners and their service exited. The registration
  remains retained. Crash or mid-interruption behavior was outside this proof.
- The isolated installed-host fixture and locked graph passed preflight.
  Compile/package watcher `2fc1067f-744c-40ea-85a9-c12fb36abf16` exited 0
  after building the exact worker-enabled candidate from portal `e8bbf7f9`
  and native `9a88bb9b`. On aitherdev the registered root
  `gcroots/snajpagent-worker-candidate-e8bbf7f9-9a88bb9b` resolves to
  `/nix/store/0yf8sxgdrbq1vg2880hr05m1ajifnxj3-dev-workspace-0.2.0`.
  Verified its native executable link and direct closure reference to
  `/nix/store/n7wac8bskfqnbny62p4zgqhn8c6mf9hq-snajpagent-0.99.9-9a88bb9b`,
  and all four integer marker fields. Retain the root until the installed
  proof consumes the closure and a verified successor replaces it. The
  longer VM integration uses its own roots and follows the applicable
  review. The build performed no VM boot or profile activation.
  [Installed host pilot](snajpagent-host-pilot/README.md)

## Open questions

- Show the installed systemd and `LoadCredential` path with the composed
  worker wire, then recheck cross-invocation recovery on a disposable host.
- Integrate authorized history redaction, helper lifetime and live response
  presentation. The native helper keeps one cached prefix and can expire
  earlier live bounds after append.
- Daybreak acceptance was proved with the catalog model `gpt-6-luna` at low
  effort after a synthetic 503. The probe could confirm service acceptance.
  Serving-treatment attestation was unavailable.
