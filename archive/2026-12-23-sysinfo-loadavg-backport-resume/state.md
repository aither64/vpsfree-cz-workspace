---
lifecycle: archived
---

# Stable container `sysinfo()` load averages: successor

## Current phase: December 27 — OS merged and all post-merge CI green

No remaining verification or merge action for the OS release candidate. No
deployment. Keep the session active: the separately registered workspace
auth-guidance branch has no integration decision, and Linux remains on the
existing preparation ref by user direction, not a new version ref.

- [x] 19:37:13 UTC fast-forwarded `vpsfreecz/vpsadminos` `staging` from
  2580cf4d53fb049d5f4fef1939f67388791e7894 to the exact reviewed
  **ad4e9ac1ef8e2ade4e602a57b69ce18003111557**, normal hooks and SSH push,
  remote ref equality verified twice. Claim f55e0d70-fc7d-4ce7-b316-435f13a4a337
  released, clean temp target removed, all feature refs retained. Receipt
  `/home/aither/.cache/2026-12-26-loadavg-os-integration.DIX46vvw/`.
  No Linux publication/repoint, activation, rollout or deployment. Existing
  signed tar and exact dated preparation ref retained by user direction.
- [x] Post-merge staging native CI started on same SHA. Cancelled redundant
  feature-only native retry 51968354732/2 at 19:38, terminal cancellation
  at 19:39 UTC. Original image issues remain recorded, not waived for any
  unrelated cause. No .113.8 redispatch. Implementer4 :1146 confirmed
  cancelled job 160750712289 lacked completed results; cleanup refused while
  QEMU/virtiofs processes were present, followed by runner termination actions.
  Logs do not prove final state removal or an ongoing leak. No host changes.
- [x] Staging push checks, each attempt 1 on ad4e9ac1, all **passed**.
  [Native](https://github.com/vpsfreecz/vpsadminos/actions/runs/51998195726)
  2/2 (last observed terminal at 01:12:40 UTC Dec 27),
  [livepatch](https://github.com/vpsfreecz/vpsadminos/actions/runs/51998195759)
  58/58, [kernels](https://github.com/vpsfreecz/vpsadminos/actions/runs/51998195792)
  17/17 including detection, docs 51998195757, RuboCop 51998195736 and RSpec
  51998195787. Exact-attempt API monitor confirmed all 80 jobs successful.
  These are independent post-merge results, not a change to the RC verdicts.
- [x] `vpsfreecz/dev-workspace` master ce82c4d9, including post-merge CI.
  No pin/installation or unrelated workspace master merge. Workspace auth
  guidance remains separate on its original branch, not integrated.

### Final RC and merge decision

19:32:44 UTC 51968354906/1 terminal 57/58, .120.2 ordinary passed, sole
failure .113.8 image fetches below. No remaining non-exempt failures on RC.
Native /2 already started, redundant after operator exception, not gating.
19:34 fresh remote staging and RC exact 2580cf4d..ad4e9ac1, 10 commits,
56 paths, full-index SHA-256 c088987a015923b157e161c779c147acca40eb1ad6b60984b23ab94f22251ea5
matches the reviewed packet; one catalog pin, no migrations or obsolete
commits. Manual all-commit task refs passed, comparison recaptured. Linux
preparation head verified unchanged. Approval at 12:06:53 UTC for vpsadminos
staging applies: no change in delivery scope, only the patch-equivalent
refresh and separately user-directed removal of four RTNL command cutoffs.
No Linux version publication, installation or deployment.

18:49:33–18:50:09 UTC operator (a549d75fd9d3494893d0809a561d23f6,
f84279fe042245f7b9128ba8830d836c): container images **were** updated at 18:59,
“so we can ignore those failures”. Apply narrowly to the eight prior image
retrieval failures at 17:55:15–17:58:55 UTC (18:55–18:59 CET). Do not mark
these as passing workloads or retry .113.8. No other failures exempted.
All 52 dedicated RC receipts successful. .120.2 and already-started native
retry still running; no other verification launched. Reconcile remaining
results before the previously approved OS integration. No Linux ref change.

- [x] 15:29 reviewer0 (gpt-6.2-sol/xhigh, four lanes :1107–12) accepted
  `2580cf4d53fb049d5f4fef1939f67388791e7894..ad4e9ac1ef8e2ade4e602a57b69ce18003111557`
  and unchanged Linux for CI, no Blocking/Important; same textual YAML guard
  advisory. No obsolete history, repeated streams, migrations or docs issues.
  10 commits, first nine equivalent, tenth user-directed RTNL timing cleanup
  preserves behavior/criteria. Portal comparison 23937ba7c2db3fb647205ce0233a4373.
- [x] SSH create-only `2026-12-23-sysinfo-loadavg-backport-resume-rc`, exact
  ad4e9ac1 remote readback. `/home/aither/.cache/2026-12-26-loadavg-rc-push.1SY0NRkm/`.
- [ ] 18:21 RC .113.8 ordinary failure (160680471412), implementer3 owns
  first-interface diagnosis. .122.1 passed, .120.2 and native running;
  documentation passed, no stop of remaining jobs or automatic reruns.
  18:30 :1127, ZIP 17927499806 verified against RC. All seven failures in
  `ct new` before assertions (17:55:15–17:57:57 UTC, default image repo
  unavailable), all four images obtained earlier, two again afterward, no
  evidence of a test timeout or patch failure. Same profiles all passed on
  previous revision. Exact transport failure/cache state unknown. Loadavg
  166/166 passed, ordinary red. Diagnosis `/home/aither/.cache/rc-ordinary-1138-failure.MUmL3MZF/diagnosis.verified.json`.
  :1129–30 architect: failed-only rerun misses attempt-specific plan/capture;
  if ordinary retry needed, use targeted run only after active one terminates.
  18:34 normal repo index + all eight object HEADs now HTTP 200 on workstation,
  not live guest proof. :1140 *RC dedicated closure passed* 52/52 unique
  accepted receipts, ZIP 17928530786 verified. See `/home/aither/.cache/rc-closure-51968354906.KWSqLOLU/qualification.verified.json`.
  All 17 kernel workflow jobs green. Native CI 51968354732/1 108/109 green:
  :1139 sole unexpected failure Void latest glibc `ct new`, same repository
  error 17:58:55 UTC. Hybrid and unified RTNL both passed on default timeout,
  loadavg and both installs passed; intentional driver retry recovered.
  :1141 same native Void ID succeeded 17:38 and 18:02 around the failure,
  after guest readiness; strong unrelated transient evidence. With confirmed
  recovery and no product edits, retried only native suite (51968354732/2,
  160750712289) at 18:41 UTC. No duplicate OS build; keep failed evidence.
  Original qualification still running, no competing dispatch. Final :1143
  `~aither/.cache/ad4e9ac1-native-triage.2UOqfaPV/OUTCOME.md` binds native
  ZIP 17927728217. RTNL 8/8 examples and commands passed in both guests,
  native loadavg 166/166 including 17 ILP32 calls, install 8/8 and 9/9.
- [ ] All attempts 1: native 51968354732, qualification 51968354906, kernels
  51968354780, docs 51968354775, RuboCop 51968354795, RSpec 51968354854.
  Preserve exact attempt evidence; inspect any failure before integration.
- [ ] User approved vpsadminos staging after verification; Linux refs stay
  unchanged per 12:10:26 request. No deployment. No claim until verified.
- [x] Extension `vpsfreecz/dev-workspace` reviewer0 General, low risk :1113–14
  no findings, correct shared home, no repeated pins/obsolete history/migrations;
  SSH feature push at ce82c4d9 confirmed, master unchanged. Not installed.
- [x] Extension Check 51968586775 attempt 1 (flake + devcluster checks),
  job 160678005402 passed at 15:56 UTC. RC RuboCop/RSpec passed.
- [x] 17:43:31–40 UTC user: “yes, you can merge it” / “i mean the dev-worksapce”
  (747730930b2d4285be003b013f235e0d, f743bce90b9b4579b32571d0fb831f33).
  `vpsfreecz/dev-workspace` master fast-forwarded 13cb192d to
  `ce82c4d9bc7c58e469fc337f0777401c180fcbc2`, normal SSH push/readback
  17:46:21 UTC. Exact one-commit diff and approved CI verified, no rebase.
  Claim 009cc7c1-b74d-437c-b010-3d6ea1d11aef released, disposable target
  removed, feature retained. `/home/aither/.cache/2026-12-26-timeout-integration.CaUBtIMI/`.
  No workspace pin or activation. Post-merge Check 51984786253/1 passed
  at 18:12 UTC: flake check and devcluster-check, exact master ce82c4d9.
- [x] Implementer3 :1116 at 16:03 verified RC 51968354906 actual plan/capture
  17920340229 and 17920480945, all 56 paths, 52 dedicated and 3 ordinary jobs,
  12 exact producer/module tuples and 361 closure paths, no result claim.
  `/home/aither/.cache/rc-evidence-51968354906.L4PJvQsX/comparison.verified.json`.

### Earlier work and supporting receipts — superseded by the phase above

15:22 UTC prior campaign 51934399099 attempt 1 finished **58/58 passed**
on 2a03bce7 including .113.8. New OS HEAD ad4e9ac1ef8e2ade4e602a57b69ce18003111557
on 76d089d7 removes only the four RTNL command timeout keywords; stock 900 s
default rather than 45/120/140/180. Both rendered variants and source delta verified, final synthetic qualification
fresh pass, selector exact derivation reuse, normal hooks, 10 commits, no
migration. OS portal review 23937ba7c2db3fb647205ce0233a4373; :1104 independent
final review in progress, high-risk four lanes. Handoff:
`/home/aither/.cache/rtnl-command-default.3kVawWBR/OUTCOME.md`. Separate
vpsfree-dev-workspace request: registered 13cb192d..ce82c4d9bc7c58e469fc337f0777401c180fcbc2
on the dated branch, clean, portal comparison 71a3573a67df195825b4b9616893cd15,
5 runs / 72 assertions passed. `timeout-review.Fm3KgaQB/HANDOFF.md`. General
lane independent review pending. Skill not yet installed.

15:16:19 UTC user requests durable author/review policy against arbitrary
short command timeouts. 15:17–18 user clarified: highest effective workspace
scope, not vpsadminos. No OS guidance edit. Architect0 checks generic runtime,
site workspace author guidance and actual independent review skill owners.
Keep this independent of OS delivery. 15:21:11 user chose vpsfreecz/dev-workspace.
Implementer2 owns the shared `mandatory-change-review` rule and guidance in
`vpsfree-dev-workspace` on the dated feature branch. Do not edit the generic
runtime or install/pin changes. Existing OS approval does not integrate this.

15:07:37 UTC user asked to use default test deadlines. Implementer4 owns the
bounded RTNL follow-up: verify actual inherited command timeout, remove
unnecessary overrides without changing behavioral assertions or inner timing,
separate commit on 76d089d7 and exact affected checks. Hold refreshed final
review until this is included. This addresses premature termination, not a
proven resolution of the later count assertion.

14:36 SSH/fetch: staging moved to 2580cf4d53fb049d5f4fef1939f67388791e7894
(packaged gem update). Architect0 assesses impact and evidence reuse;
implementer2 owns private patch-equivalent refresh; implementer3 verifies
completed dedicated and ordinary evidence from 51934399099. No merge or
repeat CI until diagnosis of exact corrected native failure and review.
14:43 :1061 private refresh 76d089d7ccaec00e426ecf9d9a2443e73bfe3704 accepted
for transfer, nine `=` on 2580cf4d, same aggregate patch, strict docs and hooks
passed. `staging-refresh.8pr6JgCV/HANDOFF.md`. Implementer3 owns refreshed
producer/plan/inventory checks, implementer4 focused check identity and changed
checks after handback. Architect :1062–67: HighLine 3.1.2→3.1.4 in four osctl
packages, output wrapper changes not used on affected paths but guest closures
change. Retain kernel/source evidence only for exact identities. Need fresh
native and resolution of current-head regression/qualification gates.
:1068 dedicated exact 2a03bce7 52/52 consolidated success (17913330885), ordinary
.120 and .122 successful. :1060/:1069 confirmed 166/166 native loadavg, both
installs and previously red Fedora and openSUSE passed. Only rtnl-hold#unified
failed (108/109 profiles). 113.23s SIGTERM matches guest 113s command budget;
cleanup incomplete, later accounting counts mismatch (301 vs 346), not proven
unrelated or causally linked to timeout. See `/tmp/2026-12-26-corrected-native-triage.JOXfV8RG/`.
Fresh full native suite warranted by changed inputs, no assertion relaxation.
14:45 :1071 exact refreshed branch now registered, clean and independently
confirmed by lead, portal pair 2580cf4d..76d089d7 review 0932d717a4c660fcd52eee900d75ed91.
14:54 :1076 verified both producer modes unchanged, same discovery, sources
and inventory (only new plan revision). See `/home/aither/.cache/staging-refresh-eval.Eqyoc5R2/`.
15:06 :1079 aggregate synthetic check rebuilt on refreshed SHA passed, 199
manager tests; exact selector derivation/input/root reuse reverified. Receipts
`/home/aither/.cache/focus-staging-refresh.UMYRi8Km/OUTCOME.md`. Reviewer0
owns final independent review of refreshed nine commits and baseline risk.
Per `docs/os/livepatches/process.md` both dedicated and ordinary runtime need
final source revision. New guest packages and prior native failure preclude
relying solely on old CI. Plan one fresh staging comparison after acceptance.

Direct request (09:05 UTC): proceed with implementation and prepare for merge.
Persistent automation remains paused. `host_session_tasks` unavailable; the
existing state record tracks the packages. The registered candidate supersedes
S and R4. SSH readback 10:25 confirmed `staging` 6c87b23e, previous feature
9133eee3 and `2026-12-23-sysinfo-loadavg-backport-resume-final` at reviewed
**2a03bce78be743a8d2bf062d4290e427600c30be**. All six normal push runs
started, attempt 1, GitHub vpsfreecz/vpsadminos. The user confirmed December
26 12:06:53 UTC (08676e59b4004781926ee16cae688171), “all right then. you can
merge this when verified.” This renews conditional vpsfreecz/vpsadminos →
`staging` approval (also input 16197), not rollout, production activation,
Linux default/series integration or workspace master. At 12:10:26 UTC, in reply
to the version branch publication question, user: “i don't care about that,
you can leave it as it is” (9c3799a43b45476382082c3a8a6c9706). Leave Linux refs
alone. For this single replacement .123 build 1, use the existing dated
preparation ref at exact 22b531a1 plus the signed tar, reverify before OS
integration. Exception to the usual additional version ref, not evidence that
it was created. Original .123 stays at 3a5b415a; retain source and backups.
No merge until verification passes. SSH targets unchanged 12:07. Architect0
:1043–46 confirmed selected runtime `HOME=/home/aither /home/aither/.local/state/dev-workspaces/profile/bin/dev-session coordination`
(schema 1, claim only vpsadminos, no claim yet). Implementer0 :1048 confirmed
at 12:15:38 UTC `refs/heads/2026-12-22-sysinfo-loadavg-backport` matches the
sole build 1 pin, and TLS cache narinfo for zdbmpzdy… is byte-identical to
prior verified signed publication, HTTP 200. No change to a Linux ref.
At 12:08 both
AMD affinity jobs passed, native build including compatibility passed, ordinary
.120 and .122 active, .113 queued, no failures. Docs workflow also passed.

- [x] implementer3 :1041, 10:37. Plan 17907305491 and capture 17906734251
  digests verified; exact 6c87b23e..2a03bce7 and all 55 changed paths, all
  12 producer/module identities and 361 closure paths reconcile, actual 52+3
  job selection matches local projection. Artifact analysis, not runtime.
  `/home/aither/.cache/corrected-push-51934399099.yKIwNbbl/comparison.verified.json`.
- [x] RuboCop 51934399175 and RSpec 51934399106 passed on the reviewed SHA.
- [ ] Livepatch qualification 51934399099 (workflow 418457006): full
  dedicated results and all three ordinary jobs on the same attempt.
- [ ] Native CI 51934399469 (162100852) red at 14:34. Build/compatibility
  green, suite 160576474372 failed. Implementer4 owns exact attempt-1 analysis,
  artifact 17916479914. Qualification 57/58 successful, .113.8 still active.
- [x] Kernel builds 51934399090 (166670010), 17/17 including detection;
  livepatch documentation 51934399092 (418457005). 12:54 UTC qualification
  56 successes including .120.2 and .122.1 ordinary; .113.8 still running.
  Native suite active. No rerun or splicing.
  `monitor_operation` not exposed; parent read-only exact-attempt observation
  with installed gh and HOME=/home/aither. Do not redispatch or mix runs.

- [x] Exact split, uncapped ordinary scheduling and row isolation assembled.
- [x] implementer2 delivered exact S; R4 retained at dated pre-S backup ref.
  Lead confirmed clean branch, nine commits and captured 6c87b23e..2ffd0ee3
  (09:13, portal HTTP 200 review 52f37208543500751d950c81355d941b).
  S is preserved as an intermediate head only.
- [x] implementer0 :981 stable (both aliases) and unstable real flake inputs
  verified and daemon-rooted. Also 24.11, 26.05 and impermanence; stopped at
  25.11 due competing build at 09:20. Preserve five source roots for corrected
  checks/diagnostics (`fixtures-935.vZrIimbL/verified-fixtures.jsonl` and
  `fixtures-886.hPJnYQqK/` in replay's unstable-consumers directory). No local
  wrapper/projection verdict: use corrected native CI, which runs the actual
  compatibility wrapper and persistence build. No more local work on S.
- [x] implementer1 R4 diagnosis :949, architect :951 (09:13). Both apparent
  affinity failures stopped at stale release preconditions, before behavior.
  The AMD .120.2 job expected only .120.1 (actual set not printed); .113.8
  ordinary explicitly expected .113.7 and saw .113.8. Retained test-runner logs
  in `/tmp/2026-12-23-sysinfo-loadavg-R4-auth-triage.O2TDXvNv/artifact.zip`
  and `/tmp/2026-12-25-R4-final-triage.F8RygVQz/ordinary.zip`. This supersedes
  yesterday's external disposition assumption, **not** the failed checks.
- [x] architect0 :965 settled [fixture corrections](design.md#numbered-release-fixture-correction--settled-brief-952-december-26).
- [x] implementer1 :993 delivered corrected `2a03bce78be743a8d2bf062d4290e427600c30be`
  (tree `e046af15c7fbace2331f948384508a115eb4cc95`, base 6c87b23e).
  Two v3 folds cc33c14c and 557197c8; other seven patches/messages identical.
  133 predicate cases passed (10 accept/123 reject), syntax, formatting,
  hooks and history clean. Six-path delta limited to release expectations
  and maintainer docs. Receipt `/tmp/2026-12-26-S-release-fixtures.ELHvH9gg/`.
  Accepted transfer at 09:31. No runtime verdict from predicate tests.
- [x] implementer3 :961–963 preflight for new `-final` dated OS feature ref;
  incremental R4→S push would omit affected ordinary suites. SSH refs/queue
  need fresh check at push; org runner capacity not visible. R4 kernels job
  count 17 includes detection and 16 builds. Linux SSH: 22b531a1 on existing
  dated prep, 3a5b415a on original .123, next `vpsadminos-6.12.123-2` absent.
- [x] implementer2 :1001/:1004 09:31–34 transferred corrected head, S backed
  up locally. `corrected-delivery.a8F29cfr/HANDOFF.md`: 9 commits, 55 paths
  +1758/-275, one pin, no migrations; strict MkDocs, checker, actionlint,
  syntax and all-commit task-ref/whitespace checks passed. Lead verified
  clean exact registered branch and portal pair (3267090e450fcc7fe9d3442a24666beb).
- [x] implementer3 :1005/:1011 plan/discovery exit 0 on 2a03bce7. Full/fresh
  12 members, 52 rows. Three changed bases 11/43, ordinary exactly .113.8,
  .120.2 and .122.1, no .48. Native stable/unstable inventory and .113.8
  render-only selection passed. `/home/aither/.cache/corrected-eval.o2jJnriF/`.
- [x] implementer3 :1020/:1022, 10:11 UTC. Corrected-head render inventory
  also passed .120, .122, .48: matching affinity tests only; loadavg on
  .113/.120/.122, not .48. Both ZFS producer clients exited 0 with adequate
  time (original clients timed out at 112 s after output). Both match retained
  immutable producer projections byte-for-byte; see `producers-*-retry.verified.json`
  and `inventory-*.verified.json` in corrected-eval. Not runtime evidence.
- [ ] implementer4 focused flake checks on corrected SHA. First aggregate
  guard stopped on unrelated GC at zero pressure at 10:02 after 199 manager
  tests passed (`/home/aither/.cache/focus-corrected-prep.sClQ0EHS/attempt.qypFeJkM/`).
  No result claimed. At 10:11 residual synthetic checks released on handback
  with pressure, OOM, storage and workload limits retained; idle GC alone
  is not evidence of unsafe load. No overlapping local work.
- [x] implementer4 :1026 at 10:15: both top-level synthetic checks passed.
  `nix build .#checks.x86_64-linux.livepatch-qualification` (91.6s) and
  `livepatch-discover-selector` (38.5s), one residual derivation each, no
  substitutions. See `resume/{focus,selector}.verified.json` under the
  attempt above for exact drv, outputs, markers and daemon-confirmed roots.
  Retain until final CI and any review remediation finish. No VM or kernel.
- [x] reviewer0 (retained gpt-6.2-sol/xhigh, confirmed :1025) final review
  of 6c87b23e..2a03bce7 and Linux 3a5b415a..22b531a1. High risk: host behavior,
  mixed release stacks, exact source and rollback, all four lanes. See packet
  `corrected-delivery.a8F29cfr/HANDOFF.md` and above final quick results.
  Accepted for CI :1030–1039: no Blocking or Important findings, one advisory
  about future quoted keys bypassing a textual check; parsed actual strategy
  confirmed uncapped. Defer parser improvement. No obsolete history, repeated
  updates or migrations, viable exact selections, docs placement accepted.
  No new external diagnosis or sign-off for stale preconditions; real results
  are still required.
- [x] Single create-only SSH push after fetch and idle repo queue, with normal
  hooks, to compare against staging rather than R4 and cover all affected rows.
  Receipts `/home/aither/.cache/2026-12-26-loadavg-final-push.x1yyKAGr/`.
- [ ] CI and applicable runtime acceptance,
  exact source publication decision and readiness. No deployment.

### December 25 — ordinary compatibility checks and scheduling revision

20:59 new active persistent goal: prepare kernel live-patches and kernel
update for merging. Fresh ordinary-only compatibility admission released
(:857–859), no security-specific execution, publish or merge. Architect
recorded-only checklist (:860–861) confirms 17/17 kernel build jobs, signed
source/cold substitution and scoped loadavg passing, not aggregate native or
rolling qualification. Separate exact Linux ref publication is still required
before OS integration and not authorized. Final selected head and independent
maintainer disposition still required; no reusing R4 receipts as new-head CI.
21:01 (:862) fresh admission passed; stock offline wrapper ran but failed
before assertions due to missing exact unchanged 26.05 fixture archive;
not a compatibility assertion failure. Guard passed, quiescent. Released
separate serial bounded ordinary fixture resolution (:864/:866/:867) for
exact 26.05 and previously recorded locked impermanence pins, no lock
changes/overrides or builds; then offline wrapper/persistence if admitted.
21:03 (:870) fresh guard refused before fetch: new unrelated GC confirmed
active; no command or source changes, quiescent. Receipt
`unstable-consumers.BNBErqdm/fixtures-867.7nRTDanG/` under replay package.
Next ready ordinary step requires quiet host for exact pin resolution; no
alternate authorized host/evidence. Goal waits for admitted window; separate
maintainer disposition remains required irrespective of host availability.
21:20 goal reactivated after quiet 21:15 snapshot, but 21:21 admission
refused (:874) due another host GC. Architect read-only timing analysis
(:877) identifies 11-minute GC jobs and 4–7-minute quiet gaps; private raw
archive staging would not prove verified NAR/cache lookup and still needs
registration. Released one no-roundtrip admission window through 21:32
(:878), launch directly on two clean samples under existing guard, same
ordinary exact pins and offline wrapper/persistence; no repeat/overlap.
21:30 partial success (:884): exact 26.05 source resolved in 24 s, independent
NAR hash matched, root registration failed on legacy tool rejecting --offline.
Stopped quiescent; impermanence/wrapper/persistence not run. Receipt
`unstable-consumers.BNBErqdm/fixtures-878.HbXF3Q1Q/`. Immediate narrow release
(:886) to verify resident exact input and root with legacy-compatible options,
then remaining exact pin/checks if admitted; no repeat fetch of verified input.
21:32 (:890) both fixture source NAR hashes independently matched and both
private roots verified in daemon readback. 26.05 reused without new fetch;
impermanence resolved once. Stock offline wrapper underway under live guard;
no slot handoff yet.
21:34 (:891) slot returned quiescent: both exact source roots retained,
stock offline wrapper failed before assertions on another uncached declared
nixpkgs fixture 50ab793786d9de88ee30ec4e4c24fb4236fc2674. Projection gated.
Receipt `unstable-consumers.BNBErqdm/fixtures-886.hPJnYQqK/`; candidate
unchanged. Architect asked (:892) for complete ordinary declared fixture
inventory and bounded serial plan before any further release.
21:37 architect :895/:897/:899 enumerated seven direct sources, excluding
four lazy lock-only pins. One admission window released through 21:51 UTC
(:900): existing rooted 26.05/impermanence, offline stable/unstable and three
historical fixture preflights; at most one declared exact resolution each of
missing 24.11, 25.11, oldMetadata, verify hash and daemon root immediately.
Only after all seven ready, stock offline wrapper and gated persistence
projection. No builds, VMs, overrides, unrelated fetch or remote changes.
21:45–46 direct user direction: split original 9133eee31c980215d75ea66e51bf74e8d6942ac2
into generic test-runner whenKernel support and loadavg-test adoption, in that
order. User also permits merge when verification is done; conditional approval,
not waiver of outstanding independent maintainer disposition or final readiness
checks. Implementer2 assigned private split, exact final tree preserved, no
shared/published ref changes or overlapping host work. Original reviewed series
retained; new history requires review before any integration.
21:48 :912 ordinary package stopped before first Nix action, after two clean
admission samples; fresh phase gate detected 49.242 ms full-memory PSI growth
in 3 s (>30 ms limit). No source/eval work, roots retained, slot quiescent.
Receipt `unstable-consumers.BNBErqdm/fixtures-900.KSsqS4ot/`. No automatic
retry. Split work continues independently (metadata/history only).
21:51 accepted private requested split (:915): `fca86bd6d9929b9925d93eea8165133a1a0c8b4f`
generic runner followed by `8bf7d5a6723a9b76bdbba24ba4e142099a44762f` loadavg
adoption on original `b1d96889`; original final tree 185f8f6e and aggregate
full diff identical, normal hooks passed. Handoff `R-split.62vqiAbf/HANDOFF.md`.
Assigned separate private assembly (:916) on replayed parent 1a8b5172 with
previously reviewed scheduling tail, 9 linear commits, exact final tree and
aggregate patch unchanged; preserve all previous receipts/refs.
21:55 accepted private assembly (:918): `2ffd0ee3fcf0b6b2487c2f012315cef19cbe7422`
on base 6c87b23e, 9 exact linear commits, first six unchanged. Replayed
runner `9ae97ce960a71d865c429b57c1a88404159d00fb`, loadavg
`abaaf267ce8fa27d168960531d2b76b797d43b98`, scheduling tail 2ffd0ee3.
Intermediate tree ed2a663f and final tree c30a9e18 exact; aggregate full diff
SHA256 3eeecbada56a3f14fbdd5e6516c0e08663fb7d451b2314cae84b212bbe87c789
unchanged, clean normal hooks, no migrations. Handoff
`R-split-replay.WX4ZB4kc/HANDOFF.md`. Read-only split/history acceptance
requested from reviewer0; not final qualification or runtime review.
21:56 local host snapshot quiet (PSI avg10 zero, 214 GiB disk, 64 GiB
RAM, no build/GC detected). One final bounded seven-source ordinary package
released to implementer0 through 22:09 on separate exact 2ffd0ee3 checkout,
with all :900/:905 constraints and prior roots, no retries after phase failure.
No overlap with openSUSE pair or reviewer checkout.
21:57 reviewer0 :925 accepted the narrow history split and exact nine-commit
assembly, no blocking/important findings or new advisories. Exact range,
first six objects, A/B boundaries and checkpoint trees, final schedule patch,
aggregate diff, clean states, normal hook logs and migration/history checked.
Retain exact objects, not a fresh mbox replay SHA. This is history acceptance,
not final runtime review. :924 pre-admission found pressure GC activating
(start 21:53:42); :921 guard waiting through 22:09; no Nix launched yet.
22:07 :926 slot returned quiescent. Exact S independently detached; both
prior source hashes and daemon roots reverified. After admission, offline
stable nixpkgs a70507a5bf7d2cf17e49402ec3da4471a4d2867d missed (archive DNS
failure in offline namespace). Stopped at 22:06:48, no subsequent probes,
fetch, wrapper/projection, builds/VM or changes. Receipt
`unstable-consumers.BNBErqdm/fixtures-921.aRHHvLIE/`. No automatic retry;
stable source readiness plus remaining fixture/check gaps now explicit.
Conditional merge approval remains recorded; no merge until verification
and independent maintainer disposition are satisfied.
22:08 clarification :930/:931: :921 missed synthetic locked fetchTree Git
cache lookup, not actual flake input. Architect stat found expected stable
source directory present; not yet independently hash/daemon-verified.
Previously used unstable and three historical source directories absent at
observed stat; not proof of offline misses. Corrected proposed future
ordinary preflight: exact flake input projections for stable aliases and
unstable, verify locked rev/hash/path and daemon roots; declared fetchTree
for historical inputs. No new release or action; both workers parked.

20:04:45 user explicitly requests merge-ready preparation (not merge) and
removal of `max-parallel` entirely, retaining `fail-fast: false`. Implementer1
released to consolidate revised ordinary scheduling + retention on 327f986f,
with prior 3554cdf31 receipt preserved and fresh independent review required.
Architect0 updated settled design (:803). Implementer1 completed private
`c915295e782d981ef5f829236e628abdd7e38deb` (:804), single commit atop 327f986f,
no cap, false fail-fast and byte-identical retention scripts. Static checks
and normal hooks passed. Receipt `/tmp/2026-12-25-ordinary-ci-uncapped.DIBPIXBA/`;
fresh reviewer0 assignment (:805), ACCEPT at 20:09 (:808), no Blocking or
Important findings. Tree `c30a9e189e506722d77231f572526d341b8849f4`, full patch
SHA256 `4e3874b8b380fbd167532a9020638c52653beb15f338204d5ab68640bafae1f4`.
Advisory: future noncanonical YAML key spelling can evade the static grep;
committed workflow contains no cap, accepted without further churn. Prior
3554cdf31 evidence preserved, new commit private. Implementer4 released next serial slot for
already staged ordinary openSUSE pair, after fresh admission and input match.
20:16 (:813) both exact dry plans accepted (27/38 guest assembly derivations,
R4 3 signed substitutions); no kernel/ZFS/livepatch compilation. Correcting
private root visibility to daemon. Base assembly started, interrupted at
20:17 on sustained memory PSI (:814/:817), no OOM or guest. `mksquashfs`
used 64 processors despite cores=4; architect reassesses safer ordinary
packaging route (:816). Prior owner quiescent, private receipt
`/tmp/r4-opensuse-control.c_vrhdhy/run.GYK6IZ`. At 20:19 explicit conditional
transfer to implementer0 for paused ordinary compatibility evaluation;
wait for unrelated host GC to finish, fresh admission, no builds/VM.
At 20:21 slot returned unused (:826), host GC and unrelated viewer build
still active, memory/disk headroom stable. Conditional admission watch only
(:828); no evaluator launched. Architect settled reduced-resource symmetric
openSUSE comparator addendum design.md:1231 (:821/:827), metadata only until
another explicit slot transfer. No scope or product edits in comparator.
20:27 GC ended but unrelated workload still active (:834); read-only checks
showed light phase then pressure transition (:836–838). At 20:30 new fresh
admission assessment (:839) permits one offline-only ordinary evaluator,
with caps/continuous guard; explicit conditional release (:840). No online
fetch, build, substitution, or VM. Pair waits for handoff.
20:32 :844 unused slot return, new unrelated GC and config build prevented
launch. Architect :848 found no exact replacement receipt or authorized
alternate compute; pending ordinary work needs admitted host. At 20:34
one final 5-minute conditional offline-only admission window released to
implementer0 (two clean samples, direct launch with live guard, no repeats).
Reviewer0 assigned combined-history metadata acceptance (:849); accepted at
20:36 (:854) exact private 6c87b23e..c915295e, 8 linear commits, first 7
byte-equal reviewed R4 patches, eighth reviewed scheduling; disjoint paths,
no fixups/migrations, clean whitespace/internal refs. Full-index SHA256
`3eeecbada56a3f14fbdd5e6516c0e08663fb7d451b2314cae84b212bbe87c789`.
Local recorded staging unchanged, not fresh remote readback. Metadata only;
no security code review or diagnosis. At 20:39 final conditional admission
window returned unused (:856): config build ended but unrelated host GC
remained active at deadline, no launch/no further polling. Receipt
`unstable-consumers.BNBErqdm/offline-851.ou7Ojoyq/` under replay package.
No alternate exact evidence/authorized host (:848). Ordinary eval and reduced
resource comparator remain pending admitted host; all workers quiescent.
No new qualification campaign,
security-specific tests, publication or merge. Independent maintainer hold
remains separate from these ordinary checks.

18:26 user requires merge-ready work rather than interim stops. Do not merge.
18:28 resource release: architect confirms no full kernel compile in the
functional build plan (recipe check pending); implementer3 owns sequential
normal isolated .120.2/.122.1 loadavg builds and runs on aitherdev, conditional
on verified recipe and storage/retention headroom; one build/VM at a time,
max-jobs 1/cores 4, minimum 20GiB free, no other sessions' GC. This supersedes
the cache-only preflight as a stopping point, not the existing failed-run
closure. Implementer4 owns independent openSUSE comparator feasibility,
no competing local VM. At 18:27 remote R4 is unchanged and staging remains
`6c87b23e626f628fcd80152fd2efc2657c633879` (previously assessed unstable pin).
No actual merge or Linux ref publication is authorized.
At 18:29 architect0 confirmed exact module assembly recipes and no full
Linux/kpatch compilation targets (:689), existing kernel images, minimum
45GiB at admission/20GiB hard floor. At 18:32:09 implementer3 launched
actual .120.2 guest closure build, PID 4048783, 85 builds/41 fetches as
expected, predecessor signature verified, capture and plan rehashed;
private rooted receipt `gcroots/R4-old-loadavg.ystSWvRW/`. Single slot.
Implementer4 is preparing a forward matched openSUSE image control without
starting a competing guest. Historical image identity is still unknown.
Implementer1 historical metadata comparison completed (:702): no
affirmative pre-existing failure for any of the three unresolved cases.
Prior comparable .120.1 AMD row and .113.7 ordinary jobs passed, but they
are not exact matched baselines. Do not waive these failures. Further
affinity disposition requires the authorized maintainer; ZFS requires
matched runtime evidence. See private metadata receipt
`/tmp/2026-12-25-R4-historical-metadata.mYFqBCFv/`.
Implementer0 prepares the private exact seven-commit replay on current
staging without touching the registered R4 or any remote. No blind retries.
Architect's updated execution brief is in [design.md](design.md) §18:26;
stock focused loadavg runs close only affected functional evidence.
18:38 .120.2 exact closure/runner realized successfully, 1119-path closure;
first invocation failed before QEMU due to host socket path length, corrected
only private state directory. At 18:40 actual QEMU receipt matched exact
boot tuple; stage-2 captured-stack gate and guest readiness passed; at
18:50 38/166 examples passed, no failures yet. At 19:14 (:741) .120.2
**PASS**, 166/166 evaluated/passed, matching Q name/index pairs, zero
skip/pending/fail, runner exit 0, actual boot and pre-runit captured-stack
identity verified, clean runner/guest shutdown. Checksummed evidence
`gcroots/R4-old-loadavg.ystSWvRW/6.12.120.2-results/`. Post-quiescence
216GiB disk, 64.6GiB RAM and zero memory pressure; lead released .122.1
under same single-slot guards. This is scoped R4 functional evidence,
not a GitHub Actions job or an aggregate suite pass. .122.1 exact R4 guest
built successfully 19:18 (41 builds/29 fetches, no new targets versus plan,
1041 rooted closure paths and captured module verified); single QEMU launch
at 19:19:21 matched all four boot inputs (:744/:747/:750). At 19:54:06
(:793) terminal **PASS**, 166/166 evaluated/passed, matching Q name/index
pairs, zero failed/pending/skipped, runner exit 0, runner/QEMU gone.
Manifest verified at `gcroots/R4-old-loadavg.ystSWvRW/6.12.122.1-results/`;
SHA256 `1f7b56913738754a5517ffb00e4d53d620f2f80fd1c676fb05414183ff23377a`.
Minimum disk 214.1GiB, no watchdog stop. Both previously cancelled ordinary
rows now have positive scoped local functional evidence; not full ordinary
CI passes. No further execution released.
Cancellation attribution (:748): exact affected-regression matrix in
livepatch.yml uses fail-fast true and max-parallel 1; .113.8 ordinary failure
and both unstarted ordinary cancellations at 13:11:22 UTC. Strong evidence
of fail-fast, not explicit cancellation actor/reason metadata.
19:25:57 user explicitly requested Git-history rationale and improvement of
unjustified scheduler settings. History (:753/:754) confirms the serial /
fail-fast pair was inherited into ordinary regression in 6e5e98a97 with no
stated resource necessity. Architect verified three general runners, three
reserved hosts, host-local /ci state and observed concurrent native CI;
accepted bounded ordinary-only fail-fast false / max-parallel 2, no changes
to qualification criteria or dedicated scheduling. Settled design §CI
(:761), implementer1 released at 19:31 for separate private commit atop
327f986f with ordinary static checks/docs only, exact scoped review needed.
No external dispatch, feature ref mutation or duplicate runtime execution.
19:42 independent reviewer of first private commit `c6cd72b0e1c3bc71a9116eb2d21dea32be3afcdb`
found no Blocking findings, one accepted Important: later ordinary rows on
one host could overwrite failed-upload diagnostics in the existing shared
run/attempt state directory. First commit and handoff preserved at
`/tmp/2026-12-25-ordinary-ci-scheduling.nF1q2XZl/`. Architect owns narrow
ordinary-row state identity addendum; implementer1 parked until settled
brief/release, then quick checks and full independent review. At 19:43 settled
addendum design.md:1176 (:780), released implementer1 (:783). At 19:47
consolidated exact one-commit head `3554cdf31ca6dffd1ee2bc20684994e8f465d8ef`
(:784) on 327f986f with retained row state and legacy compatibility.
Private clean worktree `/tmp/2026-12-25-ordinary-ci-state.eRVonNQi/vpsadminos`,
receipt `../handoff.md`; normal hooks, static checks and disposable filesystem
fixtures pass. Original c6cd72b0 remains separate. Assigned fresh independent
review of full exact range. At 19:50 reviewer0 ACCEPT (:788), no Blocking,
Important or Advisory findings; prior Important resolved. Exact reviewed
tree `2ab85b6d72c74695c432f5314f989c27bcab2812`; patch SHA256
`118a6805d6839b45e10acf217a741cdc04b7537410040271ccece5941d0b185c`.
Reviewer confirms one coherent commit, seven paths, no migrations or runner
changes. Scoped scheduling package accepted locally; still private, not
published or exercised in Actions. Preserve all qualification conditions
and legacy callers; no external dispatch.
Private staging replay `327f986f44779e00b7a7fcbbb808fb753f59768f` on `6c87b23e`
(:721, `~/.cache/2026-12-25-sysinfo-merge-readiness.wNdiXhRg/HANDOFF.md`):
all seven patches byte-equal, history/guards and 13 checker tests pass;
modular/built-in ZFS producer projections match, guest closure parity not
proven. Standalone unstable eval passed, other candidate compatibility
checks parked (:736) due to memory pressure. At 18:51 PSI recovered; only
current VM proceeds. Sequential order: .120.2, .122.1 after fresh admission,
matched openSUSE pair, then compatibility evaluation and persistence check.
Maintain independent qualification hold (design.md §18:52): R4 attempt 1
AMD and .113.8 affinity cases require maintainer disposition, aggregate
accepted 51/52, .113 pool startup separately unresolved. No security
reproduction, new workflow dispatch or integration.

At 16:49 UTC December 25, authenticated attempt-1 readback on exact head
`9133eee3`: [stable test suite](https://github.com/vpsfreecz/vpsadminos/actions/runs/51762877699/job/160056463271)
failed at test execution and result evaluation; the stable OS build and
all 17 kernel-build jobs passed. Older qualification concluded with 53
success, three failure, two cancelled. Failures: the .120.2 AMD row, ordinary
CI on .113.8, and result-count closure. Ordinary .120.2/.122.1 jobs were
cancelled. The exact focused passes and open failures are separated below.
Neither failed workflow is a pass and nothing was merged or deployed.
At 17:10 the exact descriptors/plan and full job/artifact metadata confirmed
there are no dedicated per-fix loadavg rows (:665); the .120.2/.122.1
ordinary cancellations leave both affected-runtime checks missing. Final
17:18 no-go (:675; `/tmp/r4-old-loadavg-preflight.ib0CxKB7/`): exact,
digest-verified capture selected both stacks, but no-build dry-run proved
both focused closures need actual guest/module/initrd/system/squashfs
builds, not just test JSON. No VM, build, or override was run. Obtain
verified exact guest closures from the CI owner before focused execution,
or run in the normal authorized CI build environment after maintainer
disposition. Focused success would not satisfy aggregate closure.

At 16:54 implementer3 reported authenticated exact stable attempt evidence
(:635; `/tmp/r4-stable-ci-evidence.0MmgRi89/`): job log binds the R4 SHA,
tree and stable CI config; ZIP `17850637802` matched listed SHA-256
`3c1009f66ffdb231cfc8ef86d8ec932b3bc6b06e598edee30e9eecf6cd6eb93d`.
Native `kernel/loadavg#loadavg` passed 166/166 distinct asserted tests, no
pending/skips/failures, with the VM launch/boot recorded. Its actual kernel
and initrd match the accepted projection. Architect0 reconciled the exact
CI parent test JSON derivation and full recorded launch tuple by no-build
R4 evaluation (:661); the clean offline projection has different guest
version metadata. This closes the scoped native proof without another VM.
Full CI: 107/109, two terminal failures
`dist-config/systemd-rundir#opensuse-latest` and `incus/fedora#latest`;
`driver/rspec#script-attempts` recovered. User directed continuation at
16:51, not merge/deploy. Architect0 owns shortest exact identity and
qualification repair/rerun design; implementer4 owns native failed-profile
diagnosis; implementer1 owns older run evidence and failure classification.
No blind rerun or weakened gate.
At 16:59 implementer1 returned exact older evidence (:641;
`/tmp/2026-12-25-R4-final-triage.F8RygVQz/handoff.md`). .113.8 capture
verification and loadavg passed 166/166; ordinary suite passed 80/83 tests
with Fedora repo metadata, local ZFS pool-import timeout, and affinity
failures. Scope of the last is for a maintainer. The AMD raw log is now
available and confirms guest-test failure, not root cause. Receipt closure
had 52 planned, 52 envelopes, 51 accepted; AMD had no result receipt, so
aggregate correctly failed. No ordinary .120.2/.122.1 pass. Assigned a
narrow independent ZFS triage (:643); no affinity investigation/reproduction.
Architect checkpoint (:639): all livepatch campaign inputs/results are keyed
by run and attempt, so a failed-jobs-only rerun would lack current-attempt
plan/capture and passing receipts. Ordinary matrix is separate from closure.
Native checkpoint (:640/:642): OpenSUSE missing runtime directory follows a
real post-mount hook failure; the explicit same-release sibling passed.
Fedora test failed in package repository metadata before Incus assertions.
Neither observation establishes an exact base comparison yet. Exact base
query found no stable CI run (:645); native diagnosis uses the verified ZIP
already referenced. Narrow openSUSE no-build A/B feasibility is assigned
(:653); same-release sibling alone is not a matched image/runtime control.
Fedora failed upstream metadata refresh before Incus install in both
suites; with user's 17:09 direction, not a feature defect to chase here,
but the job remains red. Retest only if required after equivalent package
access is restored, with normal verification. OpenSUSE A/B preflight
(:662) found no attested matching image digest/base boot tuple and R4
initrd/system/squashfs roots absent locally and in the approved cache:
no locally executable matched, no-build comparison. Need exact inputs
from CI owner; do not infer transience or replace them. For .113.8 ZFS/local
transfer (:648), successful polls remained in osctld `importing` for
about 18 minutes, prior to copy/move; this is not proof of a stuck kernel
import. Unchanged fixture passed exact R4 native but not under an equivalent
livepatch overlay baseline. Recover guest/runner disk and startup logs or
capture them in one isolated failure-first fixture run; no timeout bump.

- Exact OS feature head: `9133eee31c980215d75ea66e51bf74e8d6942ac2`.
  The candidate source is in the signed cache and passed cold substitution.
- The [stable OS build/cache job](https://github.com/vpsfreecz/vpsadminos/actions/runs/51762877699/job/160021961381)
  and all 17 jobs in the [kernel build matrix](https://github.com/vpsfreecz/vpsadminos/actions/runs/51762877565)
  passed. The stable aggregate failed; the native loadavg check passed.
- [Older-kernel qualification](https://github.com/vpsfreecz/vpsadminos/actions/runs/51762877521)
  produced its plan and capture, then failed at runtime and receipt closure.
  The [AMD job log](https://github.com/vpsfreecz/vpsadminos/actions/runs/51762877521/job/160053687748)
  and [diagnostic artifact](https://github.com/vpsfreecz/vpsadminos/actions/runs/51762877521/artifacts/17844435567)
  indicate a guest assertion failure, not a build or boot failure. Root
  cause is unresolved. See [R4 recovery](design.md#r4-recovery--project-evidence-versus-ci-status-december-25-1709-utc)
  for one-attempt retry conditions and why failed-jobs-only cannot close it.

### December 25 execution history

At 08:48 UTC December 25 the user replied to the exact cache approval
request, “why did you stop! complete the project”. Proceed with that exact
candidate tar-only signed normal cache publication and the previously approved
OS feature push/CI. No broader cache write, Linux ref change, merge or deploy.
Implementer0 owns deployed publisher/retention/conflict preflight, safe
idempotent publication, signed readback and fresh empty-store substitution.
Implementer1 independently prepares exact OS branch/CI trigger and runtime
evidence plan read-only. Lead releases the push after verified prewarm.

At 08:49 UTC user rejected the exact .48 exception and asked for a .113
minimum, since .113 has the livepatch. Use inclusive `lib.versionAtLeast`
so .113 itself remains covered; keep reusable renderer and normal livepatch
policy. Architect0 settling narrow R3, OS push held until corrected/checked.
Read-only remote preflight (:552): dated OS/Linux refs absent, published
Linux .123 ref still exact parent, remote OS staging moved to `187f7ac9`
(two commits: flake.lock and osctl-exporter). Do not push old R2 or rebase
without checking affected inputs and exact source identity. Cache preflight
continues read-only; remote writes held while intended release inputs are
confirmed. Ordinary-store absence is expected for isolated T1 packs.

At 08:51 §R3 settled (`design.md:833`, hash `0863babbc0ddd0ef62376d51d78d38f19fac40c5`):
two paths, inclusive .113 minimum and test-author note; .112 synthetic
false, .113 true, no current catalog-selection change versus R2. .119 and
.121 meet the predicate but have no registered sysinfo livepatch or new
qualification claim. Implementer1 released sole writer from `f28e08b7`;
normal hooks and bounded checks, no rebase/push. Architect0 checks baseline
replay in parallel and exact source pin; staging changes root/container
nixpkgs `1fbe61b5` → `a70507a5`, so don't reuse guest runtime closure proof.
Implementer0's verified two rooted packs and authenticated deployed cache
preflight passed (:556, :558), exact output/profile absent, 90-day candidate
retention, GC idle until 23:00 UTC. No remote writes: on hold for final source
identity. Remote CI is automatic on feature push with stable test runtime;
current native monitor CLI status refused exact caller binding, so don't
assume it can register this turn's run. Use documented fallback if needed.

At 08:56 architect0's isolated compare (:573) found clean feature replay,
feature patch identical, no migrations. Old base fails new staging ancestry
check. Exact per-build pin stays `1fbe61b5` and both ZFS modes retain Git tree,
tar drv/output, kernel/config and built-in ZFS identities even with new root
lock. Receipt `/tmp/2026-12-23-sysinfo-loadavg-backport-resume.baseline.VySc1xJB/compare.json`
SHA256 `c0a9ba140516602db1f177ec772837da0ecc29ef992ba56d2468e2d9c04cce63`.
Lead accepted one private replay after R3 and released the exact tar-only
publisher to proceed in parallel at 08:57 (:574). Require final-head parity,
targeted review and cold substitution before the single branch push. R3
checkpoint registered `984537867ec15a5f099a555e28d71d47b5f0d14c` tree
`095f46b8f4dae2b5f8cb9ee7ba1e30806a5a5868`; hooks, strict docs and boundary
pass, metadata and JSON parity still running (:572).

At 08:58 UTC approved publisher copied only the exact normal tar and rooted
it at generation 1 of `ci-candidate-kernel-source-6.12.123-r1-22b531a15b21fb6631fecb059e1684163570d626-profile`.
Earliest 90-day expiry threshold 2027-03-25 08:58:13 UTC. No tree, drv or other
outputs uploaded. At 09:00 signed public narinfo readback and independent
fresh empty-store substitution passed (:579–580) with only normal cache,
workflow trusted key, no local daemon/tar, builders, Git or fallback.
Exact flat/NAR/refs verified; both local source roots retained. Receipts
`~/.cache/2026-12-25-t-source-cache-preflight.i0islMSh/`, cold verify SHA256
`6903459f3d7f3f84f996617b5721b7348d31ce6ac396fb8aabaf944824d21e19`.
§R4 replay brief settled (`design.md:856`, hash `22cf63e9ca8367a3b045c2c15ed5015740129c5b`):
all seven commits and full series byte-equivalent in isolated prototype,
expected tree `185f8f6e507408ae7a9b0e01c19506376f6bcaa8`. R3 acceptance,
one private replay/review, current prepush base/ref checks then exact CI.

At 09:06 R3 accepted at the safe boundary (:587); exact two-path +6/-1,
normal hooks/strict docs/predicate pass, public stock registry/direct/batch
and ordinary older outputs byte-identical to R2. Existing read-only old-base
invocation finishing captured .122/.48 selection; do not start more, use
final R4 for the authoritative check. R3 receipt
`/tmp/2026-12-23-sysinfo-loadavg-backport-resume-os-hook.zNBsASVM/R3-release.4d6AaxPw/handoff.md`.
R4 released to sole writer implementer1 after capacity confirmation; final
exact range, guard, source/product and CI projections pending. No push yet.
Read-only CI evidence prep (:564–566, :577, :583): public REST gives exact
workflow/run/attempt/job/step statuses, but anonymous logs 403, healthy
ordinary push skips full upload. Aggregate is not focused 166-case plus
boot closure evidence. Prefer authentic exact CI logs/artifacts if authorized;
otherwise one exact stable focused run with full output, reusing verified
substitutes, not a second broad build. Both vendor qualification and
affected-regression are independent older-target gates, not native smoke.

At 09:19 R4 accepted (:591), clean registered OS
`187f7ac9159edce624ce6d04f33550e7036f2ace..9133eee31c980215d75ea66e51bf74e8d6942ac2`,
tree `185f8f6e507408ae7a9b0e01c19506376f6bcaa8`; seven byte-identical
patches, full diff SHA256 `770c673eaaee537abc428f0a40bbb77d5673eb921db925fd91510f45c9559738`,
44 paths +1621/-231, no migrations, hooks and exact-head guard pass.
Unchanged source tar and retained 8 kernel/12 livepatch producers per mode.
Stable/unstable and older ordinary/captured projections passed, only system
and squashfs changed among boot inputs. Old read-only invocation collected
before movement. Receipt `/tmp/2026-12-23-sysinfo-loadavg-backport-resume-os-hook.zNBsASVM/R4-release.WBcPpP9o/handoff.md`.
Fresh independent targeted reviewer0 assigned at :592, packet
`~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.final-review.9133eee3.md`.
Feature push gated on review and fresh remote ref/base; no merge/deploy.

At 09:23 final R3/R4 reviewer0 passed (:594–596), retained
`codex-lb/gpt-6.2-sol` xhigh; no blocking, important, or new advisory.
Whole history/compatibility/input-risk lanes agree with owner evidence;
existing two R2 follow-ups not gates. The 09:21 remote preflight agreed,
but immediately before push staging advanced to
`6c87b23e626f628fcd80152fd2efc2657c633879` and the guard stopped before
any push invocation. Dated feature ref still absent. Architect0 triaging
only that upstream range; avoid repeated replays without a necessary
input/required-check reason. Signed cache and exact R4 review stand.

At 09:25 exact upstream triage (:598) proved only `nixpkgsUnstable` changed
(`23bf3288d` → `cdaea047f`), no stable/product/pinned-source or workflow
impact; first-push livepatch merge-base remains `187f7ac9`. Accept this
specific drift for ordinary **feature CI only**. Do not claim latest-staging
ancestry or integration readiness. One push attempt stopped in local
pre-push with missing Ruby; readback confirmed absent feature, retry used
existing signed-hook fixture with Overcommit 0.76.0, no bypass. At 09:26
create-only SSH push and exact remote readback passed for `9133eee3`, with
staging `6c87b23e` unchanged. Receipt
`~/.cache/2026-12-25-sysinfo-loadavg-feature-push.lnhXsQxt/`. No other ref,
PR, manual CI dispatch or deploy. For exact SHA, all normal push runs
attempt 1: native CI `51762877699` workflow `162100852`; kernel builds
`51762877565` workflow `166670010`; livepatch `51762877521` workflow
`418457006`. Managed monitor unavailable in this turn; exact public
read-only REST status fallback, preserve separate focused runtime proof.
At 09:30 the stable build/test job `160021961381` was still waiting for a
runner (the enclosing run had started). Kernel detector `160021959943`
passed; 16 jobs queued, including .123 external ZFS `160022163760` and
built-in ZFS `160022163796`. Qualification discovery `160021959955` was
queued. At 09:34 the stable job reached its NixOS compatibility checks and
qualification discovery had passed; both .123 kernel jobs remained queued.
Implementer3's read-only fallback is prepared (:601–602; accepted R4
receipt above): authenticate exact CI logs if available; otherwise require
a no-build closure preflight for one stock `kernel/loadavg#loadavg` run
on `tests/test-configs/ci.nix`. Match realized JSON and the actual kernel,
initrd, system and squashfs launch operands; require exit 0 and 166 distinct
passed examples with no skipped/pending/failed cases. Do not duplicate the
currently running CI or equate aggregate status with focused logs.
At 09:47, the built-in .123 job was building its closure; the external
variant still queued. Stable CI had reached NixOS disk-image reuse;
qualification job `160023002902` was capturing the dynamic identity set.
No observed failures; final conclusions and assertion evidence pending.
From 09:50 to 10:05 the stable job was building its top-level closure, the
built-in .123 job was still building, and external .123 remained queued.
At 10:08 anonymous GitHub API observation hit its core limit (reset 10:25:05
UTC); no underlying job failure inferred. Implementer3 confirmed the exact
public web attempt/job pages expose status and step metadata (:605), but
require sign-in for raw logs and do not establish an unsigned raw artifact
path. No credential discovery or duplicate CI undertaken.
At 10:25 exact API reads resumed; the stable top-level build, built-in .123
build and dynamic livepatch capture were still in progress; external .123
queued. At 10:27 implementer3's guarded dry-run (:608) was no-go: exact
candidate built-in kernel, test system, initrd and squashfs not substitutable
on this host, plus runner outputs unavailable and direct JSON drv unknown.
This was a plan only with no realization or VM; private raw plans and exit
records `/tmp/r4-stable-preflight.E27ynHpi/`. Do not launch a duplicate
build. Reassess upon published closure or exact CI log evidence; normal OS
cache population alone does not establish publication of the test closure.
At 10:37 implementer1 checked exact committed workflow boundaries (:610):
480-minute build jobs; stable tests depend on the CI build/cache/register
job, not on the separate kernel or qualification workflows. Kernel ZFS
jobs are independent; qualification captures producers serially and buffers
build stderr, and capture gates qualification and affected regression.
Do not restart from elapsed silence. Change course on a terminal result or
independently confirmed runner/build fault and preserve attempt evidence.
At 10:49 exact attempt 1 checks confirmed .123 built-in ZFS job
`160022163796` succeeded at 10:45:31 (including cache copy and profile
registration), and qualification capture `160023002902` succeeded at
10:46:08 (including publish/prove, exact tuple coverage and artifact upload).
Qualification expanded to 57 jobs with ordinary .113.8/.120.2/.122.1 and
older vendor rows; these have not yet passed. At 10:49 stable OS still
building top-level, external .123 queued. No observed failed conclusion.
At 10:55 the exact stable OS build/cache job `160021961381` passed and
released test suite `160056463271` (queued); external .123 `160022163760`
started building. Qualification: 6 succeeded, 5 running, 46 queued;
ordinary .113.8 `160053686046` running, .120.2 `160053686054` and
.122.1 `160053685994` queued. Focused log and older result gates still open.
Public metadata binds capture artifact `17843720830` (`livepatch-capture-51762877521-1`)
to this run/SHA, digest `sha256:27df1367e9b0f644827e8329a1fad1b83c9ae866837cef4ea1b4061b51dd9f72`.
Metadata only: artifact contents not independently downloaded or checked.
At 11:02 both .123 ZFS build jobs had passed; stable test suite
`160056463271` was running `Run tests`. Older qualification row
`160053687748` (.120.2 AMD container-affinity operation safety) failed
`Verify and run the selected stable row`; cause not established, do not
infer a loadavg regression or accept as unrelated without evidence.
Implementer1 owns exact failed-attempt evidence and narrow provenance
triage; no rerun, cancellation or fix yet. Other jobs continue.
At 11:05 failure triage returned (:613–614). Step 8 exit 1, plan/capture
fetch and step 9 artifact upload passed. Unexpired failed row ZIP
`17844435567` (858631 bytes), listed SHA-256
`67f5eba3043698e72444f1aee5c8ba602c60fd220f8589a576cac5666ae69501`;
anonymous archive HEAD 401. Receipt `/tmp/2026-12-23-sysinfo-loadavg-R4-ci-failure.ulH2YmDp/handoff.md`.
Unchanged previous .120/1 row and verifier scripts do not exclude an effect
from the additive .120/2 selected tip. Requested signed-in operator export
of exact job log and artifact, not credentials. Classify on first failing
phase and actual boot/activation/semantic result; do not retry blindly.
At 11:19 the exact kernel workflow attempt was terminal success, with all
17 jobs passing. At 11:24 stable CI `160056463271` was still running.
The older workflow had one failure, 19 successes, five running and 32
queued; ordinary .113.8 was active, and .120.2 and .122.1 were queued.
The bounded read-only observation finished; GitHub jobs were left running.
Resume diagnosis with the exact attempt-1 export, and check remaining CI
conclusions and focused evidence independently.
At 12:00 the user corrected the assumption of unavailable authenticated
access. Actual `HOME` is session-local; setting `HOME=/home/aither` for
installed `gh` restores existing ordinary authenticated configuration.
Exact job metadata confirmed. At 12:01, stable suite still running; older
workflow one failure, 35 successes, five running, 16 queued. Implementer1
assigned exact attempt-1 log/artifact retrieval and safe scoped diagnosis.
No need for user export; do not inspect or disclose credential material.
At 12:06 implementer1 returned (:617–618): exact artifact download SHA-256
matches metadata, single selected AMD row and configured guest boot inputs
corroborated, guest reached the safety assertion; runner exit 1 and
`unexpected_failure`. This excludes generic prebuild/setup/VM-launch failure,
but does not distinguish an oracle prerequisite/behavior issue from a
product defect. The ZIP lacks plan/capture and uniform result/verification
records; authenticated CLI raw job log remains unavailable during the run.
Private receipt `/tmp/2026-12-23-sysinfo-loadavg-R4-auth-triage.O2TDXvNv/handoff.md`.
Next: once the original run finishes, retrieve exact attempt-1 log and
reconcile diagnostic, prerequisites, and actual module identities with
that attempt's plan/capture. Keep qualification blocked; no blind rerun.

### Workspace CI-auth guidance (user request, December 25 12:28 UTC)

User requested reusable workspace instructions so this auth issue isn't
missed again. Implementer1 returned the registered `workspace` feature
worktree at `worktrees/2026-12-23-sysinfo-loadavg-backport-resume/workspace`,
branch `2026-12-23-sysinfo-loadavg-backport-resume` in
`aither64/vpsfree-cz-workspace`. Exact base `21563bd321a0cbaa637e35864a3ece9f646399f7`,
head `c6e9b2c9551ae0c6d198bafab55f60a71da3ab46`, tree
`e3d11d07f9f56c3c8a188fbd583defa8e4f70681`. One commit, +13 lines in
`docs/agent-instructions/verification.md`: check and use existing authenticated
CLI configuration despite session-local HOME, no token exposure/new login,
verify exact repository and distinguish incomplete logs from auth failures.
Normal commit and focused read-only checks passed; no migrations or obsolete
history. Comparison capture persisted (:624); receipt
`/tmp/2026-12-25-workspace-gh-auth.15rYBJA8/handoff.md`. Reviewer0 general
lane (:622–628), retained Sol/xhigh, found no blockers; Important: CLI auth
status and CI reads may refresh expiring credentials; advisory: config/env
precedence and exact active host/account. Both addressed by implementer1
(:626–630) in the sole amended commit `7e78b112eaca8cac2dba8c8517491b6a93f43baf`,
tree `c0bd9281175736b90232efd4f2308f7494194268` (+20/-0; same base). Final
receipt `/tmp/2026-12-25-workspace-gh-auth-review.Y4emWW9K/handoff.md`.
Confirmed with credential-free isolated CLI help, sole scoped paragraph,
clean diff/line checks and exact updated portal comparison receipt. Lead
accepted directly on inspection under narrow-fix rule: no new behavior,
permissions or execution introduced, reviewer concerns explicitly resolved.
Exact base remains current shared master, no obsolete/fixup commits or
migrations. Ready, awaiting workspace `master` merge approval; no push or
integration yet.

- [x] Exact source verified, published, independently substituted, and rooted.
- [x] Exact R4 committed, quick-checked, independently reviewed, and pushed.
- [ ] Verify push CI and exact focused stable regression (166 cases; four actual boot input paths).
- [ ] Verify actual older vendor qualification and affected regression separately.
- [ ] Integration and Linux ref publication remain unauthorized; no deploy.

At 22:32 UTC R2 returned clean registered OS head
`f28e08b735e7b5270c8b7bbd78e2b4878c0f313b`, tree
`c1b9ad86d417fc7d9e90e40d3b52125062f45b27`. Lead accepted exact head,
scoped six-path change (+78/-14) and comparison; final seven commits,
44 paths +1616/-231 from `71a6ab2c`, no migrations, only R amended.
Recovery `refs/backup/2026-12-23-sysinfo-loadavg-backport-resume/2026-12-24-pre-r2-5f25f4e2`
retains previous head. Handoff and full series/diffs/checks in
`/tmp/2026-12-23-sysinfo-loadavg-backport-resume-os-hook.zNBsASVM/R2-release.pXrlpadT/`.
Normal hooks, nine RSpec examples (0 failures), strict docs, bounded Nix
predicate/laziness/selection checks passed. Stable/unstable match removal-only
comparator; ordinary .113/.120/.122 eligible with normal stack readiness;
.48 parent retained empty with same normal .48.1 boot/readiness, no loadavg
script/labels. Captured offline overlay fixtures match expected selection;
.48 digest-only artifact fixture is synthetic. No runtime qualification.
Same retained reviewer0 assigned new independent review of affected four
lanes at high overall risk, packet
`~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.final-review.f28e08b7.md`.
Saved Sol/xhigh, no override; confirm actual settings with returned report.
Only changed selection/supported CI contract and final history require new
review; prior accepted source/guard checks stand absent contradiction.

At 22:39 UTC reviewer0 returned all four lanes (:540–544), actual retained
`codex-lb/gpt-6.2-sol` xhigh, no override/fallback. No Blocking or Important
findings. Confirmed exact full clean ranges, both diff hashes, seven OS/one
Linux commits, no migrations, repeated streams or obsolete v3/W/S/native-only
history. Three numbered payloads match Linux byte-for-byte; one .123 repin
with folded guard. Architecture and risk confirm one lazy renderer selection
after overrides, no extra machine evaluation or forced excluded bodies, all
metadata/runner/inventory routes share scripts, exact empty lookup fails
clearly before VM, glob discovery has no row, normal readiness preserved.
Existing downstream pins do not use the opt-in. Accepted two Advisories:
maintained no-build predicate regression would be useful later; current
temporary fixture covers the boundary, no new harness in this release.
Document singleton `default` naming after filtering in a future docs pass;
existing parent naming means `parent#*` omits it while exact `#default`
works. No impact on named loadavg or generated CI selectors; preserve
path schema, no further edits/review. Exact final runtime and real older
capture activation/qualification still pending. Await explicit authorization
of exact candidate tar-only signed normal cache publication (asked again
after R2 return); push permission standing, no merge/deployment approval.

- [x] Deterministic Git source; clean consolidated series and guard fix.
- [x] R2 predicate implementation and bounded checks; .48 exact exclusion.
- [x] Fresh independent R2 review accepted; two nonblocking follow-ups recorded.
- [x] Exact candidate source tarball publication authorization.
- [x] Deployed cache preflight, signed ordinary publication, retained profile
  and cold substitution.
- [x] Inclusive 6.12.113 minimum; replay/check exact current staging range.
- [x] Independent final targeted R3/R4 review.
- [x] Push approved exact OS feature branch; verify remote head.
- [ ] Fresh exact CI/runtime, including older-target qualification evidence.
- [ ] Final readiness; no integration/deployment approval.

Workspace: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-23-sysinfo-loadavg-backport-resume/.

### R2 decision history (superseded intermediate steps below)

At 22:00–02 UTC the user objected that CI may run older kernels which
require the new sysinfo livepatch. The blanket `services.live-patches.enable`
force in the ordinary standalone loadavg test is wrong; it also excludes
captured livepatch regression routes. At 22:02 UTC the user explicitly said
"remove it and proceed". Remove only this force and related native-only
comment/wrapper; keep ordinary stable selection, explicit unstable and old
kernel selection, shared assertions and normal livepatch policy. Architect0
owns short §R2 correction brief and focused acceptance, including honest
unsupported old-kernel case if applicable; no added bypass or duplicate test.
Implementer1 finishes the separate narrow guard consolidation (unchanged R)
and then releases its writer. No release/CI until R2 review and signed cache
substitution; the separate cache publication approval is not inferred.

At 22:05 UTC architect0 settled §R2 (`design.md:753`) and implementer1
received the released writer from clean `5f25f4e2d`. Restore direct
`extraConfig = loadavg.machineConfig;` with the stable-selection opt-out
unchanged; fold into R. Inspect ordinary CI autoload readiness and captured
overlay eligibility under explicit old base versions for .113.8/.120.2/.122.1
and .48.1. .48 lacks the loadavg fix (old kernel reads global get_avenrun,
its stack contains affinity/nfsd only); expect an honest failure if selected,
not an exclusion or new fix. Default .123 and named .49 native with no
matching sysinfo livepatch. Actual final checks and runtime pending.

At 22:08 UTC user clarified 6.12.48 is used only on backuper2.prg, which
does not run containers. Do not backport the fix there; test need not fail
on that kernel. Supersede §R2's report-only .48 failure expectation. Architect0
owns the smallest existing exact-version exclusion (including standalone and
shared/umbrella cases if needed, ordinary and capture routes); implementer1
continues other checks and pauses final return until the revised brief. No
broad skip, host-name branch, new framework or kernel fix.

At 22:09 UTC the user delegated the final choice between a narrowly scoped
exclusion and a .48 backport if genuinely simpler. Architect compares existing
test conventions with the additional livepatch/qualification burden; prefer
the smallest maintainable solution. Removal-only private R2 comparison
`cd6a5aa2e65e2cb946ef317cc7656fd28c2f1af1` (tree
`ce1d5b9e0a220789e95540a09de3abe8fbbdf066`) has normal hooks passed;
registered head still `5f25f4e2d`, final return held for settled decision.

At 22:11–14 UTC user preferred a reusable clean kernel-version condition,
specifically nixpkgs lower/greater version comparison patterns. Settled
§R2 (design hash `3b41794fd9ec57b1bd8cd629cb5a5d04abdc0042`): optional
per-script `whenKernel` predicate on a lazy direct-guest base-version map,
renderer filters once before metadata/JSON, no predicate means unchanged.
Use the normal Nix version comparator, exclude only 6.12.48 (no broader
cutoff or .48.2). Empty parent publishes no scripts/eligibility; explicit
lookup gives clear unavailable error. Bounded renderer and runner specs,
docs, ordinary and captured selections. Removal-only comparator proved
171 parents/302 stable CI scripts, ordinary older stack readiness, stable/
unstable no matching stack, all four captured overlay eligibility restored;
source/ZFS and numbered CI projections byte-equal to T4 (`:521`, `:526`,
`R2.MMOGQQCP/comparison.txt`). Not runtime evidence. At 22:14 sole OS writer
implementer1 released amended brief after capacity confirmation. Preserve
comparison and recovery, normal hooks, return registered exact clean head
for fresh targeted independent review. No push/cache/build/VM in this step.

At 21:34 UTC on December 24 T4 returned the clean registered OS feature
branch at `e2cece5ff25b3bd982b27226ae8ed681c035648b`, tree
`15b90e765abc11b58076caec65a4eb85f5e90d89`; Linux remains
`22b531a15b21fb6631fecb059e1684163570d626`. T1–4 accepted. No merge,
push, cache publication, final product build or final VM run. The reviewer
received a new exact two-repository packet
`~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.final-review.e2cece5f.md`
for four lanes at high risk (host behavior, immutable build identities and
operator recovery). Same retained reviewer0; saved codex-lb/gpt-6.2-sol xhigh,
no override/fallback. Final review is pending. Separate exact tar publication
approval requested at 21:19 UTC; no operator response yet.

- [x] Deterministic local source and independent byte comparison.
- [x] Clean history without v3; exact compatibility/CI-routing and quick checks.
- [ ] Independent final review and resolution of findings (one Important guard hardening in progress).
- [ ] Authorized candidate cache publication, signed readback and empty-store substitution.
- [ ] Push exact approved OS feature branch to check workflows, then fresh stable native coverage.

**Final review returned 21:46–47 UTC:** reviewer0 confirmed actual saved
`codex-lb/gpt-6.2-sol` xhigh, no override. No Blocking findings. Important
(:488–489): `tools/kernel-entry-check.py:331–402` exact one-time .123 catalog
exception allowed modified new recipe blobs/modes on first adoption, guarding
them only after adoption. Accepted fix: bind the three exact reviewed
`git-tar/{source.nix,environment.nix,policy.json}` blob/mode identities in the
exception and add negative base→adoption fixtures; owner implementer0, only
checker and tests, private patch. Consolidate into T2 and replay T3/R unchanged,
retain prior review head and verify product identity. Advisory: lazy
`gitTarSourceChecks` has no tracked caller. Retain the directly forced focused
evaluation check; no new wiring or unrelated testing framework in this fix.
Recurring stable VM selection is a separate verified CI discovery requirement.
General/scope confirmed full merge-base ranges, seven OS/one Linux commit,
no repeated pins, migrations or old v3 history; C/D/E payloads match Linux.
Architecture/risk confirmed shared .123 archive, retained drv/output parity,
native/compat semantics and stable/unstable selection. Pending signed cache
prewarm/cold substitution, remote Git miss/backup completeness, final exact
products and runtime. No external actions in review. Integration held until
the Important fix is accepted; approval is separately pending.

At 21:55 UTC accepted implementer0's checked two-path fix `f327582869f2a9261fe57a700e79a4822055c943`
on reviewed e2cece5f, expected final tree `e8c640e37d93cb9fc44b455cbf28d789da98f334`.
Receipt `~/.cache/2026-12-24-sysinfo-loadavg-backport.T2-review-fix.W2oqMz2U/`
(`T2-review-fix.patch` SHA-256 `0c3e0f8f767a6218ee5f4c30455b8b6bc8ae85e280ed107ac0c69490a52a48fa`).
Exact reviewed recipe modes and blobs checked; 13 entry/35 retention, normal
hooks, actual adoption/range and 27 negative cases pass. Disposable index
proof of folded T2 tree `89f39ce644449245b8bd3b1190ccd9abd499fecd` and unchanged
T3/R replay yields expected final tree. Released implementer1 to consolidate
under normal hooks, preserve review recovery ref, verify exact delta/product
identity and return clean registered branch. No source/catalog/CI change.

Guard consolidation accepted at 22:02 UTC: registered OS
`5f25f4e2d16efd3c5fb6da6bca0d3e1ef07acab1`, tree
`e8c640e37d93cb9fc44b455cbf28d789da98f334`; T2 `238eb6773655f236a0e6e36be6cd15d55d7e90e8`,
T3 `e4ab8bc1d8cfd795a6e13ca998f8125ca5869d57`, R unchanged. Normal hooks,
13 entry/35 retention, seven real ranges, exact two-path reviewed fix and
27 negative receipts, fresh both-mode and numbered CI/source identities plus
stable registry/direct/batch identical to T4. Recovery ref
`refs/backup/2026-12-23-sysinfo-loadavg-backport-resume/2026-12-24-pre-t2-review-e2cece5f`.
Receipt `/tmp/2026-12-23-sysinfo-loadavg-backport-resume-os-hook.zNBsASVM/T2-consolidated.hr2miF7H/`.
No migrations, no stale approaches, writer released. R2 is separate and
will need targeted independent review before integration gates.

### Git-based source bootstrap decision and evidence

At 20:50 UTC on December 24 the user rejected reliance on the availability of
GitHub's archive endpoint for the initial source preparation. The optional
retry was cancelled with no retained bytes (architect0 confirmed termination).
S1/S2 remain parked, S3 and R preserved. Architect0 compares existing recipes,
stock `fetchgit` from known local Git objects, and immutable archive hosting
using existing infrastructure. Implementer2 owns a bounded offline evidence
probe of the stock fetchgit fixed-output identity, not implementation. Await
design and evidence before selecting a replacement. No publication or new
infrastructure approved.

Offline proof returned at 20:57 UTC: locked nixpkgs `1fbe61b5…` stock
`fetchgit`, using the full reviewed Linux revision and local Git objects,
name `source`, submodules/LFS/leaveDotGit disabled, produced the recursive SRI
`sha256-UzAMrVkPgGahunRXXo0C4oI0+9OSNbEgD5rETRC37/0=`. Both local and
canonical Git URL derivations evaluate to
`/nix/store/51n09vx97c2jsd9904fycda2r66hm7by-source`. Private-store import
and path validity passed (NAR 1,508,145,552 bytes, empty references, all
86,749 tracked paths/modes). Evidence:
`/tmp/2026-12-23-sysinfo-loadavg-backport-resume.fetchgit.qxEPw3XN/`.
This establishes local bootstrap, not remote cold fetch or cache readback.
At 20:59 UTC the user delegated the choice of the cleanest and most reliable
solution, including whether to modify livepatches. Lead chose §T's new
`git-tar` recipe rather than changing the protected livepatch consumers:
use this verified tree with a small deterministic,
ordinary tar-producing derivation, preserving existing consumers and all
retained slots; root and retain the tree and Git objects for recovery. No
supported independent Git mirror or immutable archive host was found. A
prewarmed, verified binary-cache hit before CI should be a release gate under
the new reliability requirement; authorize the exact cache write separately.
The normal double-miss fallback uses public Git transport, not the GitHub
archive service. A retained complete Git clone permits offline recovery;
independent backup/mirror retention is still to be arranged. No external
availability guarantee.

| Package | Owner | Current status |
| --- | --- | --- |
| T1: stock fetchgit and deterministic tar adapter | implementer2 | Accepted private `2aeff307bf75d693fc193c0349083dc82cc5e855`, parent `0651c68e9`, tree `9bac3e47734a01fd453e58dfdff064d8e8757a76`. Exact five-path transfer `t1-git-tar.oOvqEQii/T1.mbox` (SHA-256 `a2fb25a4892dc1a89761b661b1294c79a27642e6318fe24bb415d0963aa41130`); normal hooks and `gitTarSourceChecks=true`. Two independent canonical sandboxed offline packs byte-identical (89.745 s and 238.992 s including checkout/object proof); all 1 commit, 5759 trees, 86189 blobs rehashed offline, no lazy fetch despite promisor config. gzip, sole safe root, `kernel/sys.c`, 86687 files/62 symlinks, extracted NAR exact. Tar 247437948 bytes `sha256-fdlaKlN2MuyJ2+C7d4sbaPiSqN4jEGUEYmT+0zHZcSE=`; NAR 247438064 `sha256-rSIWOqsi/TmwpZ6VaMhfYzK+n1hGC/YPA5kQUptuUUc=` refs empty. Both outputs rooted separately in `t1-git-tar.oOvqEQii/{pack-preflight,pack-second}/roots/{tree,tar}`. `pack-comparison.json` SHA-256 `506d5b4a28b5b59571915efa2bdf54e8a01e5cb4b4fc5528c111705dc78c0529`; exact snapshot proof, not historical completeness or independent backup. |
| T2: exact transition and guard | implementer0 | Accepted private `6da438ef600fdbdfd0002e560bfe295e17f68b41` on T1, tree `2de320429a39db5807026433d2b82c39256c1fa8`, `~/.cache/2026-12-24-sysinfo-loadavg-backport.T2.mGwWxkQN/T2.mbox` (SHA-256 `e475abb1060c652a74aaee5d2de777800d181e693da6dd6d95c95e37e056472a`). Exact catalog blob `23921f27…` → `2bbe16f4…`, one-way guard, 13 entry/35 retention, combined committed checks against base/T1/staging, normal hooks, simulated recipe retirement, stable/r1/version-only and both ZFS modes equal; r2 rejected. Both modes select `abr0d9dag…tar.gz.drv` → `zdbmpzdy77drvqbhcw740sqj930dwsba-…tar.gz`. Real evaluated identities in `configured-check/identities.json`; no realization from T2. |
| T3: update instructions | implementer4 | Accepted private `19f407005aae65defe5398db161791b38d39d4b7` on pre-v3 base, tree `c50e1283cc8420b2168cf5793506823653d5f4a0`; `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.T3.uN8mof/T3-final.mbox` (SHA-256 `30775b245096a08551cbb409b5e3bf48051847283ce780f0bed4e629fe6dd65e`). Three documentation paths, normal hooks, make doc, strict MkDocs, skill, 27 links/22 fragments, 19 shell/2 Nix parses, 9 rendered examples. T1 and T2 identities verified; mandatory signed readback and cold substitution before first CI, normal misses afterwards, separate cache-write approval. Replay T3 not S3. |
| T4: assembly and recurring stable CI | implementer1 | Accepted at 21:34 UTC: clean registered `e2cece5ff25b3bd982b27226ae8ed681c035648b`, tree `15b90e765abc11b58076caec65a4eb85f5e90d89`; base `71a6ab2c`, unchanged C/D/E, exact T1/T2/T3 and R unchanged patch. Recovery ref `refs/backup/2026-12-23-sysinfo-loadavg-backport-resume/2026-12-24-pre-s-004802f38`. `HANDOFF.md` under `/tmp/2026-12-23-sysinfo-loadavg-backport-resume-os-hook.zNBsASVM/T4.8ainZaLl/`; full diff SHA-256 `d493978e43c3322cc1891e75954f914ee5d7a76522f96f9a671f94ee3d26b92b`, seven commits/39 paths/+1520/-226, no migrations. Normal hooks, 13 entry/35 retention, strict docs/skill/range pass. Seven retained builds and 12 pre-W producers match drv/out in both ZFS modes; nine original producers match base. .123 all consumers and both numbered direct CI src links use exact tar. §R registry/direct/batch, 171 parents/302 effective scripts, stable `.123` and explicit unstable `.49`, four overlay projections match; evaluation only. No push, cache or long tests. |
| Cache retention preflight (local only) | implementer0 | Passed 21:17 UTC, Nix 2.35.6, `~/.cache/2026-12-24-t-source-profile-probe.ESRMJ2Vp/probe.log` SHA-256 `467ca67e494f369ff1246e941dd23dca9e4805045c9731ea6050545309c8c3c0`. Direct synthetic regular-file generation listed as GC root and survives real isolated GC (unrooted control deleted); ordinary store read-only, state/socket hidden. Exact planned tar `/nix/store/zdbmpzdy77drvqbhcw740sqj930dwsba-linux-22b531a15b21fb6631fecb059e1684163570d626.tar.gz`, profile label `candidate-kernel-source-6.12.123-r1-22b531a15b21fb6631fecb059e1684163570d626`, `/nix/var/nix/profiles/ci-<label>-profile`. Cached config b67bf83d/c064bea0 daily candidate 90d expiry; deployed policy, GC window, conflict check and publisher identity unverified. No remote contact/write. |

The user clarified that a warmed binary cache should avoid GitHub downloads;
a normal cache miss may still download from GitHub. They asked to rework the
cache-only `v3` source recipe on December 24. Retain the Linux fix and the sole
patched 6.12.123 slot. Prepare the exact ordinary `fetchurl` output for the
existing cache path. At 08:12 UTC on December 24 the user explicitly authorized
pushing the reworked vpsAdminOS feature branch to check its workflows. Nothing
authorizes a default-branch merge, Linux release ref or deployment. The exact
Linux SHA is already served by GitHub from an existing candidate ref; a new
Linux push is unnecessary. `architect0` owns the minimal rework brief. Do not
invent the GitHub archive hash or substitute a separately exported tarball.

On December 24 the user required recurring stable-kernel coverage now that the
fix is backported. The unchanged, existing ABI test passed on the exact native
6.12.123 image in a one-off local VM (166 examples); ordinary discovery still
routes that case through a 6.18.49 wrapper. The follow-up must make the standard
CI path exercise the stable kernel without a temporary override, a duplicated
suite, or weakened assertions. `architect0` owns the selection and verification
brief (settled in [design §R](design.md#r--recurring-native-loadavg-coverage-settled-december-24)).
Starting OS head: `8ecc1f99fac4244b232b46e25ecac79f23668690`. The native fixture
will follow the configured kernel, and disable livepatches only in that guest
so an installed patch cannot mask a native regression. Existing unstable and
livepatch selectors must keep their coverage. No change to the prior
publication, integration or production boundaries.

Prior local milestone: register only the patched 6.12.123 build, build it and the three livepatch artifacts through ordinary repository targets, and leave ordinary livepatch boot loading enabled. Complete a focused native smoke, not a bespoke harness or full compatibility matrix. This milestone did not publish or deploy anything; its native runtime evidence is for the prior v3 inputs.

The saved plan, design, state and manifest were read in their working-tree form. No predecessor state was changed. The previously completed cache access rollout and org configuration integration are excluded. The successor's Linux worktree is registered and clean at `22b531a15b21fb6631fecb059e1684163570d626`; no new Linux changes were needed. The OS worktree was admitted at `71a6ab2cb0149677c1e9c9afb7284602f5ff7d01`; it is now clean at `004802f389dea8452b809ccff175f8634f4b2592` (stable test selection on the historical v3 head `8ecc1f99fac4244b232b46e25ecac79f23668690`). The ordinary `fetchurl` topic remains isolated and incomplete.

- [x] Read saved handoff and identify the fresh same-session team.
- [x] Check Git writers and pending tracking operations; no matching active writer or pending tracking sync found at initial inspection. Recheck before each mutation window.
- [x] Verify the saved linear livepatch chain and compare it with the local staging preimage. Its 19 paths do not collide. Changed upstream livepatch validation and fixtures require fresh checks after transfer.
- [x] Reconcile the retained source-tool and docs changes; accept the saved archive, its fixed-output identity, and the selected lock binding for preparation.
- [x] Verify normal OS worktree admission.
- [x] Replay the candidate commits and verify all 19 paths, commit provenance, and ordinary hook exits. Quick checks on this head are separate.
- [x] Commit the first wrapper, v3 catalog and docs series. Historical head `d027b8c0a5c9b2a6a6c2e965c3b5dd7edf77b7b5` is retained as provenance for the prior focused check and original artifact launch, not as the delivery head.
- [x] Exact focused check passed at `d027b8c0` (199 manager tests, two plan assertions, and all three gate logs). Offline discovery evaluation exited 0; reporting hit a stale absolute `jq` path (127). Replaying raw JSON through installed `jq` and the repository's discovery command emitted all expected rows and declarations. The original wrapper invocation was not a clean end-to-end pass.
- [x] Independent review of `d027b8c0` and the Linux commit; review follow-up needed on the corrected scope and final committed head.
- [x] Prove that the patched kernel in the sole 6.12.123 build slot 1 evaluates to the same source, kernel `out`/`dev` and paired ZFS derivations and outputs as the admitted build in both ZFS modes. Scope: immutable private catalog-only comparison, not a toplevel or boot comparison.
- [x] Update retained `.113` and `.120` fixtures: exact local commit `20a4e62adbee80c7f53753c291d83fc3ec583d6d`; five offline evaluations passed, C/D/E producer identities match planned artifacts, and ordinary hooks passed.
- [x] Replace the unused original 6.12.123 registration and streamline the kernel-update procedure. Final six commits on the unchanged staging base; no temporary r2 registration, no migrations, no lock change. The existing stable default follows the replaced slot; ordinary livepatch boot loading remains enabled for compatible configured nodes.
- [x] Exact final focused check passed on the ordinary daemon at `0af418297`, with 199 manager tests, two synthetic plans, capture verifier, CI tools closure, generic handoff and safety matrices green. The committed source envelope and two verifier wrappers changed from `d027b8c0`; no prior aggregate pass carried forward.
- [x] Capture exact final portal comparisons; live Repositories API confirmed both revision pairs. Linux's separate frozen review preserves the existing broader comparison.
- [x] Independent full-range review completed at 22:39 UTC after quick checks and comparison capture; no code or scope blocker. Two direct prose follow-ups before the runtime release.
- [x] Both directly reviewed docs fixes verified; exact OS comparison captured and live, Linux unchanged. Full tree difference from reviewed `0af418297` is only two Markdown blobs (+5/−1). No suite or independent review rerun for prose-only remediation.
- [x] Build and verify the exact final 6.12.123 builtin kernel artifacts and all three retained-kernel livepatch producers.
- [x] Run the reviewed, isolated runtime smoke with the exact native 6.12.123 image: 166/166 examples passed, one stock VM test, exit 0.

| Package | Owner | Current status |
| --- | --- | --- |
| Successor design and release boundaries | architect0 | Settled in [design](design.md); the runtime route remains a preflight requirement |
| Staging, livepatch chain, retained fixtures and assembly | implementer1 | Returned the final six-commit series to the registered successor at 22:24 UTC; clean post-checkout, only the registered ref/worktree moved. Local backup `refs/backup/2026-12-23-sysinfo-loadavg-backport-resume/2026-12-23-pre-assembly-20a4e62a`. Receipt `/tmp/2026-12-23-sysinfo-loadavg-backport-resume-os-hook.zNBsASVM/final-assembly.aniIxokN/`. Canonical patch bytes, zero-fuzz application, hooks, normalizer and strict docs passed. Both ZFS modes confirm retained CI projections, four mode-specific roots and exact C/E/D producers. |
| v3 recipe and explicit build-2 catalog consumer | implementer0 | Exact ten-path patch committed at `d07f6cb6f` on `c46402c15`; 14 entry tests, 36 retention tests and four ordinary Git hook steps passed. Both ZFS modes select the same verified source and unchanged r1/default controls. Configured old targets and 16 prior producer identities match staging; only the intended three successors are added in each mode. Writer released. The private source-only probes proved isolation and matched all six prerequisite NAR hashes. The final probe reached prerequisite copy, then rejected the retained `xgcc-16.2.0-libgcc` output because it lacked a trusted signature. No trust bypass, archive import, source realization or recovery. The private mounts detached, and the owner is parked. Full CI/QEMU toplevel identity and runtime remain open. |
| Verified archive, retained wrapper and focused check | implementer2 | Receipt accepted. The strict replacement publisher patch passed 12 isolated tests; prepare and receipt unchanged. Prior exact check at `d027b8c0`: `focus-attempt.Zy4jwQzW/`. Final exact check passed by 22:33 UTC in `focus-final.aD8aS2zz/`: `yx4jm7zc693bb6kzlkghqz845h3mzvxd-livepatch-qualification-check.drv` → `/nix/store/if56fky34x2jy7icryz8xznm8gjrbp3d-livepatch-qualification-check` (GC root verified). 108 admitted fixture/tool builds, 29 substitutions, no kernel/module builds. |
| Focused 6.12.123 and C/D/E artifacts | implementer3 | Builtin kernel built and rooted via the historical target. The realized exact final boot kernel is `xvjfybw4999b4p786r60vwr5a82gxdw2-linux-6.12.123.drv`; artifact receipt below. C 6.12.122.1 passed in 2,952 s and is rooted; prior `0af418297` and final `8ecc1f99f` exact C drv/out match (`b95khg0mlaf9pgngkr4hdblfja8cpj3j` / `yacya1xpd5fpigrf6gsi8px34xd1bnja`). Additive module, manifest, 6.12.122 vermagic and 116-path runtime closure recorded at `gcroots/artifact-C.uE5GgagI/captured.54mFPoix/receipt.json`. E 6.12.120.2 passed (final `8ecc1f99f`), with registered root, exact drv/out, 6.12.120 vermagic, additive module/manifest and 116-path runtime closure: `gcroots/artifact-E.mhSiqCl2/captured.a4JLxsWW/receipt.json`. D 6.12.113.8 passed on final `8ecc1f99f` at 23:53 UTC (2,241 s, exact producer and three small derivations, no substitutions). Registered root, exact drv/out, 6.12.113 vermagic, additive module/manifest and 116-path runtime closure: `gcroots/artifact-D.BHCztw0x/captured.k7guLjNt/receipt.json`. Bounded at builtin + two modules, each `-j1 --cores 12`, 35 GiB floor; no overlap between **this initiative's** Q and its producer builds. Separately owned background VM left untouched, no actual capacity conflict. |
| Consumer docs and repeatable runbook | implementer4 | Finished two narrow review fixes on the final docs commit. Ordinary hooks, `make doc`, MkDocs strict, 24 links/22 fragments pass. Exact OS comparison `71a6ab2c…8ecc1f99f` confirmed via live portal API (frozen `2d5ea3a6194c1cd4984b6f065d3afcd1`); Linux comparison unchanged. Receipts `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.docs-review.nH5xml/`. Writer released. |
| R: recurring native `kernel/loadavg` CI | implementer1 | Accepted at clean `004802f389dea8452b809ccff175f8634f4b2592`. Hooks passed; same 171 parents/302 CI scripts in all three selections. Stable JSON registry/direct/batch resolves Q's boot and script bytes; explicit unstable selects 6.18.49. Actual overlay evaluation with bounded capture fixtures for .113/.120/.122/.48 preserved projected eligibility; not qualification. Carry R unchanged into S. |
| S1: clean topic assembly and checks | implementer1 | Released isolated on `0651c68e9`, parked pending S2 and S3. Keep registered R until full final assembly; no superseded v3 VM rerun. |
| S2: existing-recipe pin + exact entry guard | implementer0 | Parked with an uncommitted two-file fail-closed draft on `0651c68e9`, at `~/.cache/2026-12-24-sysinfo-loadavg-backport.S2.7UVdvuvT/` (`PREP.md`, checks). Original catalog/index unchanged; 13 entry and 35 retention tests pass before the pin. The exact kernel nixpkgs input at `1fbe61b5…` was checked. The positive replacement test and both-mode evaluation require the genuine GitHub archive. |
| S3: command-first ordinary cache/update docs | implementer4 | Accepted private `990a5e1f0825e704d7008e65ebb648088758dec9` on `0651c68e9`, tree `7ca81e235ba234192ce21b319633e6b5d82ecca4`, three files. Transfer `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.S3.nALiuw/S3-final.mbox` (SHA-256 `1c3276c407a010546549899f1fd406e7f5365e3da1c995be79e0e17642028d6b`); final checks in `check.ldNHdQ/`: normal hooks, strict MkDocs, `make doc`, skill, 24 links/19 fragments and 18 command parses. Commands not executed against the cache. Writer released; S1 holds replay until S2. |

## Next

- [x] Prove stock `fetchgit` source identity can be prepared from the local clone without GitHub; choose the deterministic tar adapter to preserve livepatch compatibility (design §T).
- [ ] T1–T3 private implementation and reproducibility checks, T4 exact assembly plus stable CI selection; then independent review of the final clean series.
- [ ] Authorize exact cache publication separately, prewarm and verify the resulting tar from a fresh store, then push the authorized OS feature branch and monitor stable-native workflow evidence. Keep recovery objects and roots independently retained.

Historical §S checklist (archive route withdrawn; do not resume its unfinished items):

- [x] Implement recurring stable-native test selection locally (`004802f38`); preserve the assertions and the separate named unstable profile. Verify selection/projection without claiming a completed final VM run.
- [x] Confirm the existing published Linux candidate ref contains the exact SHA; no Linux push is needed. Ordinary GETs at 08:12 and 08:17 UTC returned HTTP 429. After a longer pause, the final bounded attempt at 08:27:30–08:27:52 UTC also returned 429, 0 bytes and no `Retry-After` (`gcroots/s-archive.JawPplp9/transport.log`). No fetch is running or scheduled. No preserved eligible copy was found in the session/predecessor stores and caches checked; the old `git-archive-v1` export cannot be used for `fetchurl`.
- [ ] After rate limiting clears, fetch and verify the exact GitHub gzip, then finish the one-way S2 replacement and evaluate the source path in both ZFS modes. Do not retry concurrently, guess a hash, or push an incomplete topic. A traceable preserved copy of the exact GitHub gzip is also valid.
- [ ] Assemble S2/S3 plus unchanged R on the isolated pre-v3 base; finish quick checks, exact series/diff comparisons and independent review. Only then push the authorized OS feature branch, watch the exact workflows, and verify the resulting stable-native coverage. No final workflow has run; prior local smoke is historical. No default-branch merge, separate cache write or deployment is approved.

Earlier qualification and handoff (v3 inputs):

Use the ordinary development daemon for artifact builds, with its configured signed read caches, no remote builders and unique rooted outputs. The exact focused check recorded 108 check/tool build starts and 29 substitutions, no kernel/kpatch/bootstrap. Source-only private proof reached its exact sole-source dry plan with both installed trust keys, but Nix sandbox setup stopped before the negative builder; that probe is parked. The receipt-verified build-2 source was imported into the development daemon and rooted at `gcroots/source-admit.9rVUqSSn/linux-6.12.123-r2-src`; flat and NAR hashes, 242,404,912 bytes, empty references and singleton closure matched. This is a local preload, not publication or a cold substitution proof.

The checked staging preimage is twelve commits ahead of the saved OS base and matches a read-only check of the upstream staging ref. Preserve exact committed heads and do not treat parsed discovery output or dry plans as completed checks. The unchanged base's kernel-build fixture also fails with missing `kernelBuild`; historical subchecks passed and matched base/final. No long qualification until required quick checks, independent review and input/isolation preflight pass. No publication, upload, integration or production change is released.

Final focused check passed. OS exact comparison is captured; Linux's exact separate frozen review (`ca1a6102dd807abcf2218f5118138edc`) retains the older broad comparison byte-for-byte. Live portal evidence is in `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.linux-portal-review.dMZAsr/live-repositories-view.json` (live view data, not a browser-render claim). Reviewer0 has the read-only packet `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.final-review.0af418297.md` for general, architecture/repetition, scope/proportionality and risk/compatibility lanes (host behavior, old/new kernel compatibility and operator tooling), including full history, migration and supported-path conclusions. Do not broaden to unrelated kernels or all compatibility profiles.

## Independent review decision

High risk for host `sysinfo()` behavior, retained kernel/source identities, and update recovery. `reviewer0` (`codex-lb/gpt-6.2-sol`, saved xhigh, no fallback) reviewed OS `71a6ab2c…0af418297` and Linux `3a5b415a…22b531a1` in the four lanes above. Correctness/retained compatibility and architecture clear within source/evaluation scope; boot is still unproven. Six logical OS commits and one Linux commit, no transient r2, obsolete history or migrations. Scope note: wrapper and documentation are separable from the artifact dependency, but the simpler update procedure is explicitly requested; no publisher expansion, cold probe, unrelated profiles or custom VM harness.

- **Important, runbook:** distinguish unavailable source or optional probe setup failure (verified preload can proceed) from observed signature, path or content mismatch (stop that operation and preserve evidence). Accepted; implementer4 owns direct prose fix. No need to interrupt admitted builds using the independently verified local source.
- **Advisory, recovery:** retain the trusted publisher revision and matching `flake.lock` with the receipt for interrupted or later publication. Accepted as nearby prose only; fail-closed wrapper remains unchanged.
- Verified local amend to `8ecc1f99f`, only the two Markdown paths, both findings addressed directly. Affected strict docs and live portal comparison passed; old reviewed tip retained at `refs/backup/2026-12-23-sysinfo-loadavg-backport-resume/2026-12-23-pre-doc-review-0af418297`. Narrow remediation adds no behavior or contract; no repeat review or focused gate solely for changed prose/source envelope.

The builtin-ZFS build passed at 00:26 UTC on December 24 (9,103 s). Registered root, exact 6.12.123 boot image and dev outputs, builtin ZFS, module tree, 50 build-input links and a 737-path closure are verified in `gcroots/artifact-r2-builtin.SmdZN9le/captured.dPT8I5XN/receipt.json`. The build started on `d027b8c0`; the same kernel and matching ZFS artifacts are selected on final slot 1, but the realized CI toplevel is historical, not the final OS generation. Slot 1 parity: `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.slot1-parity.bFU9fbYt/`. The user confirmed that compatible configured livepatches should load at boot by default and authorized replacing the unused original 6.12.123 build on December 23, 2026. No integration or publication.

Direct `testJson` on final `8ecc1f99f` matched the reviewed head byte-for-byte: same JSON drv/out, only `loadavg`, machine `cgv2`, exact builtin image `/nix/store/bhmxbx78wpg94pawya1sb2k83a5gx2rv-linux-6.12.123/bzImage`, initrd `/nix/store/asgn559j1yl6phx921zj32cd7zvlm49f-initrd/initrd`, and native test system `/nix/store/jb5xa5qjr1bnq5d43fidp1jhq9ngw9kn-vpsadminos-system-vpsadminos-26.11pre-git`. After release at 22:45 UTC and producer settlement, capacity/isolation and both repeat dry plans passed with no further kernel/kpatch/bootstrap builds. Registered JSON/runner roots have 992/37-path closures. The single stock run started at 00:37:35 UTC on December 24. Exact live QEMU argv, osvm inputs, successful guest boot and initial loaded/idle/host native+compat assertions are verified in `gcroots/artifact-Q.cZWQBDzQ/` (`actual-qemu.json`, `first-loaded-{assertions,samples}.txt`). The loaded container's native 15.25/6.99/2.70 and later compat 15.39/7.16/2.77 samples each match their own stable proc bracket; the idle sibling is 0.14/0.07/0.02 and host proc/native/compat match at 16.16/9.02/4.08. The stock test finished at 01:13:47 UTC: exit 0, one script and 166/166 examples passed, including decay and restart; QEMU settled. Sealed evidence: `gcroots/artifact-Q.cZWQBDzQ/run-evidence.JBhhMZxS/` (`SHA256SUMS`, `boot.status`, `actual-qemu.json`, `core-assertions.txt`, `test-result.txt`, raw logs). This is native smoke coverage, not runtime qualification on the three older kernels or a release. No more local checks are pending in the agreed scope.

Cache access and archive publication are separate: the predecessor completed and merged the access configuration. The v3 path avoids GitHub archive rate limits, but the verified source is still local. Upload to `cache.int.vpsadminos.org` and signed substitution from `cache.vpsadminos.org` into a clean store have not been done and remain outside the released work.
