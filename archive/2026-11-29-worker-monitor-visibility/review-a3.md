# A3 initial-load activity recovery — independent final affected review

**No findings.** General, architecture/repetition, scope/proportionality and risk/compatibility lanes completed for exact A3 delta `09435b1301b956aa0965f4145083ce29f7ec554c..2697283aa8ff4989d8463b671d8136106a2c19ea`, with complete-series assessment of `857b16b75e7958f7595a661a0c8779120cdf2e7e..2697283aa8ff4989d8463b671d8136106a2c19ea`. No Blocking, Important or Advisory issue identified in this committed deliverable. This establishes source-review readiness, not proof that A3 caused or resolves the exact screenshot occurrence. Final-head package/CI and postdeployment initial-load acceptance remain pending.

Reviewer0 retained identity verified: bound session/current `2026-11-29-worker-monitor-visibility`, trusted workspace `/home/aither/workspace/ai/vpsfree.cz`, thread `01a2286b-ec26-7a72-8a1e-06b0ed5802e5`, saved gpt-6.1-sol/xhigh, review purpose/read_only, roster revision 37. Both shell identity markers absent. Earlier review is complete and no unrelated package was executing. Read mandatory-change-review skill and all four references, repo AGENTS, current A3 design/packet/inventory/occurrence and diagnosis receipts, affected source/tests/docs and existing check logs. Applicable routed workspace guidance is unchanged and reused. No nested reviewer, edits, checks/builds or runtime mutations.

## Correctness, concurrency and error semantics

`portal/internal/web/activity.go:216-328` replaces the immediate stale fallback for an event-dirtied idle cache inside the existing one-second floor with one cancellable remaining-floor wait. The wait is capped at one second, does not restart indefinitely and releases readMu. Existing acquireRead still queues duplicate readers before taking the authority's global slot; the executing read retains its thread gate/one of four slots, and caller defers release on all exits. Other threads and invalidation can use readMu while it waits. No extra native read or retry loop is introduced and the existing caller deadline is not extended.

The loop checks cancellation and current validation before proceeding, then rechecks failure backoff and cache eligibility. It captures the current invalidation generation after the wait, so hints during the wait join the later observation while an event during the native read still marks its result stale. Existing post-native validation, error/backoff and retained-snapshot fallback remain intact. A genuine failure is consulted before the floor wait and cannot be erased by new hints. readFreshActivity remains a direct fresh observer read for delivery/wake admission and is unchanged. The change does not convert display cache evidence into execution permission or invent missing timing history.

`static/app.js:5267` now allows idle30s only when the reconciled currentActivityDisplay is available, the activity snapshot is idle and the transcript is not active. Both local throttling and post-read scheduling use that same predicate. Raw HTTP200 plus idle no longer selects thirty seconds when stale, turn mismatch, failed transcript or freshness checks make the actual display unavailable. Existing active5s is reused without an immediate retry loop. Coherence, identity/fencing, unavailable warnings, historical totals, partial coverage and independent input readiness remain authoritative. Current native/Pi consumers share this browser correction; native cached observation remains in its existing adapter path. No new backend/public interface or CW change is needed.

This corrects a demonstrated avoidable stale-response/slow-retry path compatible with the user's post-open/reload delay. It does not certify which request/state combination produced image 4. The screenshot acquisition time and contemporaneous activity/transcript/browser pair remain unknown; one attributable canceled transcript request and unscoped healthy activity records do not establish cause or recovery. Header IDLE, monitor count and successful unrelated reads are not substituted for fresh activity proof.

## Scope and verification evidence

A3 is one focused eight-file commit, 318 additions/88 deletions. Product logic is a bounded change to existing cache handling and one scheduling predicate; most test growth exercises the concurrency and actual consumer boundary. It adds no framework, timing callback seam, dependency, timeout increase, source polling, control or generalized recovery mechanism. Standard testing/synctest supplies virtual time inside tests. The scope is proportionate to the actual initial-load outcome; no optional hardening is needed. Available receipts do not establish total active working minutes, and no timing claim is inferred from wall time.

Inspected producer tests for a 250ms-old idle cache waiting exactly 750ms, no early response, duplicate reader sharing, unrelated-thread progress, wait-time versus read-time events, cancellation, changed validation, backoff and gate/slot release. Existing active-five-second/global-four-slot and retired/bound-thread tests remain. Tests use virtual time and bounded synchronization rather than wall-clock ordering sleeps or production test hooks.

Inspected actual activityPage renderer/clock/read-lane fixture and initial transcript/connected callback composition for native/Pi: pending initial reads show Loading; a retained successful display shows Refreshing; successful coherent data yields Idle. Stale/wrong-turn HTTP200 and true failures remain visible, retry at five seconds, and recover only on coherent fresh data. Idle30s scheduling and local throttle agree. Existing hide/resume, deadlines, replacement/late-response, totals, partial timing and readiness checks remain. The slot-only fixture adds the missing display collaborator explicitly; the old expiry assertion now uses the real idle freshness budget rather than a shortened constant. These are fixture corrections, not weakened product assertions.

Read the retained final logs: Node41/41, fail0, ~784.9ms; Go web4.836s, 19 pass events including cancellation/admission/backoff subcases and asset contract, no skips/failures. Sole final process68354 terminated, frozen source hashes/format/syntax/whitespace checks passed and committed bytes are recorded identical. The initial66787 run stopped before Go on five fixture assumptions; all were disclosed and corrected together, with original evidence preserved. No new run was launched by this reviewer. Existing reported evidence is not final full-package verification.

App references move90→91 together across session/index/automatic-archival. Style32/shared CW33 and the selected CW3360e1bc dependency remain unchanged. Reload is still needed for new assets. Existing accepted094 verification and CI evidence retains only its exact prior source scope; runner shutdown during cold creation build is not an A3 test success. A3's final package/CI and deployed initial-load behavior remain unverified here.

## Complete history, compatibility and update streams

Independently inspected the complete final chain, final inventory and clean HEAD/index/worktree. Seven logical commits remain:

1. `ca795a6b2c5c294cf37ccac1637b9f4db361ff08` M1 inventory with accepted R1-01 folded.
2. `3612c75e8dc953c61229daf315dc448ddaef10c2` M2 UI with accepted R1-02 folded.
3. `8fe8db89ad4d4ee98258b57b6efe5cb1238040a6` A1 transition refresh and accepted fixture support.
4. `6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c` M3 presentation and one final CW selection.
5. `aec6b770c93644e5684e616f34135a014a99fd9d` M4/S1 styling.
6. `09435b1301b956aa0965f4145083ce29f7ec554c` A2 post-snapshot monitor clock.
7. `2697283aa8ff4989d8463b671d8136106a2c19ea` A3 initial-load activity recovery.

Complete final diff is31 files,3136 additions/67 deletions. Reused earlier independent R1/M3/CW/follow-up conclusions for unchanged portions and their accepted exact correction/equivalence evidence. A3 follows an actual deployed094 behavior boundary and addresses newly demonstrated initial-load behavior; it is not an abandoned unconsumed design iteration. Its commit/message groups the inseparable producer/consumer correction with supporting tests, reference and asset delivery.

**No obsolete unmerged approach, fixup-only history or transitional compatibility path remains. No migrations** exist in the full range. A3 changes no stored snapshot/manifest/receipt schema, DTO/API, native protocol, delivery/wake contract or persisted totals. Old retained state remains readable, existing forward package recovery applies, and no migration merge/release/deployment/external-use lineage is required. Earlier exact deployed refs stay recovery/rollout provenance and are not relabeled literally merged.

**No redundant dependency/channel/input/generated update stream requires consolidation.** The one existing CW stream selects reviewed/published3360e1bc once in M3; no A3 pin/hash/lock update exists. App91 reflects a new consumer correction after deployed094 rather than a repeated dependency attempt. All prior accepted consolidation dispositions remain intact. Overall HIGH review risk remains appropriate for the retained admission/shared display/concurrency boundary, though no new public/persistent interface is added.

## Documentation placement and preservation

Placement and fidelity are sound. The existing README-linked portal reference explains the new pending-floor/cancellation behavior and available-idle30s versus unusable5s cadence, while preserving actual error backoff, totals and stale/read-time invalidation semantics. The nearby source comment owns lock/generation rationale. Individual image/log attribution, exact revisions, check attempts and rollout acceptance remain in session records. No file/anchor moved, prerequisite/failure/recovery instruction was removed, or supported upgrade retired. The wording describes current supported behavior rather than asserting screenshot attribution or deployed success.

No edits, tests/checks/builds, runtime input/control, service, publication, integration, deployment or lifecycle actions were performed by reviewer0. Owner implementer0 retains fixes if new evidence changes this conclusion. Next action belongs to the lead: record this report, complete exact-final-head verification, then perform the authorized deployed initial-load acceptance without claiming the screenshot's precise cause was proven.

Please save unchanged as `work/2026-11-29-worker-monitor-visibility/review-a3.md`; reviewer remains read-only.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-worker-monitor-visibility/
