---
lifecycle: archived
---

# 2026-12-04-livepatch-ci-failures

## Status

- Integrated into vpsAdminOS `staging` at `86360baac`. Exact-head ordinary CI and the previously failing Intel 6.12.48.1 busy-transition qualification job passed before integration; the final patch-equivalent staging rebase and focused qualification check also passed. Post-merge staging CI and livepatch qualification are queued. The original RSS event's cause is still unknown.

## Phases

- [x] Investigation: CI signatures, chronology and source mechanisms within available evidence.
- [x] Recommendations and evidence acceptance.
- [x] Current-head reproduction/diagnosis and corrective implementation for the demonstrated validator defect.
- [x] Quick checks and independent final change review.
- [x] Final bounded selected-row recurrence verification and handoff preparation.
- [x] Exact-head ordinary CI and previously failing Intel busy-transition qualification row.
- [x] Explicit user approval to merge vpsAdminOS into `staging`.
- [x] Final patch-equivalent staging rebase and focused qualification check.
- [x] Fast-forward integration, SSH push and exact remote-head proof.
- [ ] Post-merge staging CI completion.
- Deployment/default-branch merge: no approval supplied.

## Packages

| Deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| Investigation brief and synthesis, design.md | architect0 | Bounded packages, evidence-backed recommendations and explicit gaps | Accepted; finalized after A/B/C |
| CI run chronology and signatures, ci-evidence.md | implementer0 | Exact SHA/run/job evidence; distinct primary failures and older baseline | Accepted; bounded inventory complete; capacity available |
| Source mechanisms and corrections, source-tracing.md | implementer1 | Workflow/test/manager trace matched to CI signatures; explicit gaps | Accepted; historical corrections already ancestral; capacity available |
| Guest shutdown accounting, shutdown-accounting.md | implementer2 | Warning semantics/timeline, kernel and fixture identities, bounded causal hypotheses | Accepted; corrupting path remains unknown without runtime diagnostics |
| Payload inventory and rationale, payload-contents.md | implementer2 | Full changed-function list, why affinity included, NFS relationship, exact source/history links | Accepted; complete exact inventory and recorded carry-forward rationale; capacity available |
| Current-head failures, recent-head-evidence.md | implementer0 | Fresh exact remote staging SHA/run/job/primary signatures, no old inventory | Accepted; current coverage unknown, recent failure applicability bounded; capacity available |
| Corrective design/check plan, design.md | architect0 | Shortest evidence-backed current-head fix/reproduction packages with bounded checks | Assigned; scope supersedes report-only stopping point |
| Later-stable RSS candidate narrowing, rss-candidates.md | implementer2 | At most three source-matched candidates/probes or bounded negative result; no reproduction | Accepted; bounded negative result, no matched backport; capacity available |
| Concrete reproduction readiness, reproduction-plan.md | implementer1 | One supported row/control boundary, known cache identities, CPU/KVM limits, proposed commands/duration/stop | Accepted; existing local selected-row path used |
| Local selected AMD busy row and recurrence, local-selected-test.md | implementer1 | Current-source selected rows with complete shutdown/result/cleanup evidence | Accepted; three clean AMD full-shutdown executions, campaign stopped |
| Controller-warning validator correction | implementer1 | Admit benign outer warnings while retaining guest/fatal kernel refusal; regression coverage, commit, checks and review | Reviewed at `ff03e8c79`, rebased patch-equivalently as `d9dfdfa88`; focused check passed |

## Next actions

- Observe post-merge staging CI run47408792341 and livepatch qualification run47408792380; do not rerun without diagnosis.
- An Intel selected-row reproduction remains the shortest hardware-matched follow-up if the original RSS warning must be narrowed further; it is not required to complete the bounded local campaign.

## Documentation

- [Plan](plan.md), [investigation brief and synthesis](design.md), [CI evidence](ci-evidence.md), [source tracing and historical corrections](source-tracing.md), [shutdown accounting](shutdown-accounting.md), [exact payload contents and inclusion rationale](payload-contents.md).
- Active corrective-phase CI evidence: [current staging and recent failures](recent-head-evidence.md). Historical November evidence is reference only and excluded from active work.
- [Bounded later-stable RSS candidate search](rss-candidates.md): no matched source fix established; controlled exact-input reproduction is the proposed next discriminator.
- No product documentation edit is useful for the internal validator classification correction. Its durable behavior contract is in the source comment and owning regression test; session records retain execution evidence.

## Repositories

- vpsAdminOS feature worktree: `worktrees/2026-12-04-livepatch-ci-failures/vpsadminos`, branch `2026-12-04-livepatch-ci-failures`, base `ae1f3aa96`, head `86360baac`. Both `origin/2026-12-04-livepatch-ci-failures` and remote `staging` equal the exact final head.

## Approvals

- The user explicitly approved integration of this vpsAdminOS feature into `staging` in the message: “so we can be reasonably sure that we didn't break anything, right? in that case, merge”. This approval does not waive the remaining required qualification jobs or authorize deployment/session lifecycle changes.

## Commands run

- dev-session current; environment identity check; same-session team list.
- Read required workspace guidance and documentation/handoff skills.
- Team dispatch uses stable UUID message IDs; an initial non-UUID was rejected without dispatch and corrected.
- Initial tracking committed as `8cef21b2c`; unrelated shared checkout/index contents preserved.

## Results

- H preflight executed once by fresh native Luna/low fallback watcher `/root/h_preflight_watcher`, command session53338, exit86 in~112s. Runtime monitor start234a67dc-ef56-4dab-a039-9ec8a8509080 refused inventory before submission; no duplicate command. Exact7d plan/capture verified at `/tmp/lp-h.tida8z`; guest dry-run guard stopped on `linux-6.12.48-modules-shrunk.drv`. Impl1 diagnosing likely overbroad guard (module preparation vs actual kernel compilation), reusing prepared inputs; no VM or command remains running.
- H selected current7d AMD row executed once by fresh native Luna/low watcher `/root/h_selected_watcher_retry`, command session89549, exit0 in~4m54s; test runner reports234.53s and `1 tests successful`. Full payload lifecycle and shutdown checking passed with no compile escalation. Impl1 validating console/input/cleanup and final evidence. This is bounded AMD current-input coverage, not proof of Intel specificity or a product fix.
- I recurrence trial1 VM test also passed and shut down cleanly, but post-validation stopped before trial2 due a newly established validator false-positive: `validate-generic-result.sh` scans the outer runner log with a broad `WARNING:` pattern, which matched the scheduler's benign insufficient-shm warning. No RSS/fatal console signature occurred. Package J will narrow this validator behavior with regression coverage before the remaining recurrence run; substantive change will be committed, quick-checked and independently reviewed first.
- J committed as `ff03e8c79` (`livepatch: distinguish controller warnings`). It keeps the shared non-WARNING fatal patterns for both roles, keeps bare `WARNING:` fatal in guest semantic evidence, and limits outer controller warning recognition to kernel-shaped `WARNING: CPU:` / `WARNING: at` forms. Regression cases cover scheduler/application acceptance and CPU/at, semantic warning, RSS, panic and mixed fatal refusals.
- Quick verification passed: shell syntax, diff check, patched revalidation of the clean prior I trial (marker `c893824d8448f85ba82f4a5abb039509998383f2ab8ee8aad8b0110d522ac0c1`) and `nix build .#checks.x86_64-linux.livepatch-qualification --no-link` under fresh watcher session2114. No kernel compilation occurred.
- Mandatory final review by retained reviewer0 (`gpt-6.1-sol`, xhigh), lanes General + Architecture/repetition + Scope/proportionality, found no Blocking, Important or Advisory findings in `7d55f313f..ff03e8c79`. Complete history is one logical commit; no obsolete approach, migrations or repeated update streams. Long bounded VM recurrence may proceed.
- Final I trial passed under watcher session60174 in about4m40s (selected row275.78s). The committed validator accepted marker `746b95097684fd8fd687aed25c6c400dce8dd3229b3e4b179ada9888594a7390`; all six dimensions progressed, cleanup completed, kernel health was clean, and console ended `[  235.023418] reboot: Power down` without an RSS/fatal match. H plus both I trials therefore give three clean AMD executions with full shutdown checks. No further VM trial is proposed.
- Remote staging advanced by one unrelated Alpine-image commit to `b4f6f48ab`. The feature commit was cleanly rebased to `d9dfdfa88`; `git range-diff` reports exact patch equivalence (`=`), so the completed independent review remains applicable. Shell syntax, diff check and the focused `livepatch-qualification` Nix check passed again at the rebased head (fresh watcher session90133, 51.9s); no kernel build occurred.
- Published branch `origin/2026-12-04-livepatch-ci-failures` equals `d9dfdfa88`. GitHub queued ordinary CI run47323974775 and livepatch qualification run47323974843 for that exact SHA. Runtime observer registration refused before submission due helper inventory mismatch; bounded direct status reads show both waiting for their first self-hosted job.
- Exact-head ordinary CI run47323974775 completed successfully: both the OS/cache build and test-suite jobs passed. In livepatch qualification run47323974843, the original failing row `6.12.48.1--set-vendor-busy-transition--intel` completed successfully (job145089372804). Current qualification totals are30 success, one skipped, zero failed and five queued; the run is therefore not terminal yet.
- While that qualification matrix drained, remote `staging` advanced through `ae1f3aa96`. The feature was cleanly rebased again to `86360baac`; `git range-diff` reports exact patch equivalence (`=`), the repository hooks ran in the declared Nix environment, and the focused qualification Nix check passed at the final head (fresh watcher session63839, about45s). The feature branch was force-updated with an exact lease. Superseded nonterminal qualification run47323974843 was then canceled as required; new exact-head workflows were triggered. Integration reuses the successful unchanged-patch ordinary CI/Intel VM evidence plus the final-baseline focused check rather than entering another moving-target cycle.
- Repository claim `a32b55f5-4db4-4884-8dfd-77a4758ebf72` was acquired for vpsAdminOS, the disposable target was freshly verified clean at `ae1f3aa96`, and `86360baac` was fast-forwarded with hooks and pushed normally over SSH to `staging`. Fresh `ls-remote` proof showed remote `staging` and the feature branch both equal `86360baac`. The claim was immediately released and its terminal state rechecked as `released`; the clean disposable merge worktree and request file were removed. Post-merge staging CI run47408792341 and livepatch qualification run47408792380 are queued for the integrated head.

- F first pass: later6.12 stable RSS fixes found require file-backed huge PMD or device-DAX/PUD remap triggers absent from current fixture evidence; neither justifies a backport for the +11 shutdown residual. Source search stops at bounded negative result.
- G first pass: local host is AMD EPYC7551 with KVM, cannot faithfully match Intel admission. Exact0b kernel/payload/QEMU cached paths present, guest system absent; canonical original plan/capture archives not downloaded. Existing single-row entrypoint needs guest/runner preparation; separate no-payload profile does not exist. Proposed next step is Intel exact unchanged row then explicit control, after input/cache preflight; none launched.

- E recent ordinary-suite applicability: predecessor `473c7383` run47213128571/job144721173545 failed preparing the112-test batch before VM examples; retained artifact lacks a concrete failed-derivation diagnostic. Same112-test ci suite/tag passed at later `0b63ba3`, run47224508810/job144739576611. No present product correction is justified for the superseded preparation failure.

- Payload follow-up accepted: inclusion commit `41a4da88a7ca837a1e2d1bcc0692585331990c5c` explicitly carries the container-visible CPU affinity correction from a retired payload into numbered release 6.12.48.1 alongside the NFS fix. The exact payload replaces `sched_setaffinity` and `nfsd4_sequence`; lifecycle framework is additional bookkeeping, not a general kernel update. Lead verified the inclusion commit message. Existing exact capture inspection identity confirms two replacements and three framework callbacks/one state; no binary rebuild/inspection rerun.

- Package A first milestone: [qualification run 47224508561](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508561), job 144760149850, Intel 6.12.48.1 `set/vendor-busy-transition`. Example assertions passed and pre-shutdown health was clean; shutdown then emitted `BUG: Bad rss-counter state` / `MM_FILEPAGES val:11`, making the harness raise `OsVm::KernelFailure`. This is an observed kernel failure, not yet attributed to a specific cause.
- Ordinary CI 47224508810 and docs 47224508547 passed. Latest reported staging qualification green: 46961918745 / `7019f933390d65284f5a1b0fc4ce51a35de6f55f` (Dec 2). Older signature inventory continues; queued runs will not be awaited.
- Package B checkpoint: failed generic row directly loads/unloads patches and does not invoke manager batching. Anchor versus parent changes only manager Python, focused tests and docs. A direct causal link to the anchor's manager changes is not established.
- Package C checkpoint: exact Linux source `5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44` reports a nonzero RSS accounting sum when the last mm reference drops. `MM_FILEPAGES val:11` is an accounting imbalance, not proof of 11 leaked physical pages or payload attribution. The Dec 2 green used 6.12.113.5 and is not a matching 6.12.48.1 kernel/payload regression boundary.
- Package A accepted: bounded 28 retained staging runs and six recent green samples distinguish historical harness/workload/state failures from current shutdown accounting. Earliest retained silent failure lacks inner VM evidence; no matching 6.12.48.1 Intel busy green found. No further inventory requested.
- Package B accepted: nine exact correction heads are ancestors of anchor and corrected behavior remains in source. JSON/Ruby rendering, profile isolation, socket budget, topology, target-schema join, workload parent creation/exit status, reverse convergence and capture state are historical source-corrected causes. No fresh runtime validation was run.
- Nov 22 prior-run QEMU/virtiofs conflict and collector Git pack-sidecar disappearance are separate operational failures. The guard correctly refuses conflicts; the actor removing the sidecar is unknown. Results checkout lacks the maintenance.auto=false environment already used by other checkout steps; adding it is a plausible unverified mitigation.

## Open questions

- Latest user steering: "that's too long ago, I'm mostly interested in fixing the recent failures on staging head". This authorizes corrective work/checks for recent staging failures, not merge/deployment. Historical November Git snapshots/fixture problems are excluded unless current evidence reproduces them.

- Current RSS imbalance: affected mm/task and corrupting update are absent from retained logs. No proven base-kernel versus payload attribution, introducing commit or matched Intel green boundary.
- Earliest retained silent exit, prior-run process cleanup failure and Git pack-sidecar writer remain unresolved within retained evidence.

- Architect's report_to_lead tool refused active membership; verified actual-address same-session CLI reports succeed and are the reporting fallback. No runtime repair is needed for this investigation.

## Cleanup

- No deployment, machine claim or session lifecycle action. The repository claim is released, the disposable integration checkout is removed and all local commands/watchers are terminal. Post-merge remote CI remains queued; session remains open.
- Raw supporting downloads remain ignored/untracked under ci-raw; compact Markdown contains the durable evidence.
