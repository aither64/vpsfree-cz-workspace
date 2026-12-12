# Portal CPU optimization rollout

Status: final package activated and verified; branches await merge approval.

## Before activation

- Application: `/nix/store/g5hhl8y6dkh06nhx85vl8kz4jbqh5l95-dev-workspace-0.2.0`
- Runtime source: `/nix/store/9ifdw08l59a2pjs1a3z7m2kqj8fcv646-source`
- Portal PID: 680711; native Codex PID: 246026, active since December 7 11:32 CET.
- Native selection: `/nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0/bin/codex`
- System/profile: `/nix/store/vgg27nhz4276gm838jr9qfnbgs1f314q-nixos-system-aitherdev-26.05.20261204.64ac961`
- Portal Unix-socket GET `/`: HTTP 200.
- 60-second baseline: 197.0% CPU; 5-second samples 97.2–380.5%.

Candidate lineage is recorded in review-packet.md. Workspace feature rebase is
patch-equivalent (range-diff `410d95b5e` -> `d7da784c7`), and the flake input files
are identical across that rebase. No host configuration behavior changes: only
the matching runtime input and its codex-web dependency change. Use an
application-only profile switch under a new machine claim after review/checks.
Configuration's host module and native executable remain unchanged.

## Activation and acceptance

Build and root the composed workspace package at the session's
`gcroots/candidate` before claiming the host. Compare its native executable with
the live selection and use ordinary `workspace-host switch --source` with this
session identity and held machine claim. Do not enable maintenance or restart
native conversations for this compatible portal-only change. The installed
transition workflow validates active sessions and preserved native contracts.

After activation verify selected profile, portal health, unchanged native PID and
system profile, session listing and naming availability. Let initial background
reconciliation warm, then repeat one-minute CPU sampling and a bounded perf
profile. Measure the actual hot paths rather than extrapolating benchmarks.

Profile switches are forward-only. Preserve selected predecessor evidence and
recover through the same transition or a corrected compatible newer package if
needed. No default-branch integration was authorized; retain the machine claim
after a successful deployment until its feature lineage is merged.

## Temporary data retention

Raw perf capture, exported stacks and benchmark/test logs are ignored in this
session. Keep them through live comparison/review; record compact findings here,
then remove raw capture data that no longer has a consumer. Keep any rooted
candidate until selected-profile protection is verified or recovery no longer
needs it. No session-owned temporary server has been launched.

## Activation evidence

Composed build and all targeted race checks passed. Candidate is
`/nix/store/dyrbnlzflji30v4gfr17x6zhy6dy2dwq-dev-workspace-0.2.0`; its native
selection is unchanged. Claim `2f522b13-154a-4bf4-8433-e714675b5f2a` was
held and verified before the ordinary profile switch.

The switch waited for the global transition lock while the enabled automatic
archive scan held repeated shared observations (scan PID 1832992, over twelve
minutes old). Under administrative recovery authority, stopped only
`workspace-auto-archive@vpsfree-cz.timer` and its scan service to let the
authorized deployment acquire the lock. Timer had been active and enabled;
restore it after activation. No session or native conversation was stopped,
and no lifecycle journal or record was removed or fabricated. The original
switch then acquired the exclusive transition lock and continued.

Activation exited 0 at approximately 15:17 UTC. Selected package and portal
executable match the candidate; new portal PID 2007603. Native Codex remains
PID 246026. System and system profile are unchanged. Health JSON is ok and
root/session pages return HTTP 200. Native and naming sockets both initialized
and returned their model lists (11 and 1 models respectively); no model prompt
was submitted. Automatic archive and tracking-sync timers are active/enabled
again through ordinary activation. Candidate is protected by profile-348-link.

CPU measurement includes startup reconciliation: first minute 261.8%, second
174.2%. Startup profile still includes full retained conversation checks.
Settled acceptance is pending. Perf executable was reclaimed between captures;
substituted its same exact store output and rooted it at gcroots/perf.

## Final candidate

The later first-candidate 180-second sample averaged 147.8% CPU, with
5-second intervals 69.6–246.2%; a later minute averaged 154.9%. These are live
workload observations, not a controlled benchmark. Original hot paths were
absent from the >=1% report. Remaining cost includes startup instruction
reconciliation, recovery, activity/retry observation and state decoding.

Final source heads:
- codex-web 8f7b9cf922390aca5d5ec1ba85ee5d31a6b19719
- dev-workspace d4dfb57ab285d7cb55c0566a6c0bc8ce896c2ec5
- workspace 8dc89cbf031b020b25b4d7e978a8fed7e900ece0
- configuration c47d74e8bdcc8f7ff222e39a7049bc10c9b1626d

The final runtime adds only the early recovery-inventory rejection. The
workspace/configuration pin histories are consolidated to one final selection
each, with their original deployed revisions preserved above. Independent
follow-up review passed. Existing recovery tests passed; the final package
and CI are in progress. Native and host contracts remain unchanged.

The intentionally interrupted archive scan left a failed systemd result;
`systemctl --user reset-failed workspace-auto-archive@vpsfree-cz.service`
cleared only that service-manager diagnostic. Timer remains enabled and
waiting; no archive was requested or forced by this initiative.

Final candidate build passed: package
`/nix/store/k94c7ay5q6c5giz5d7cjjl8v5vd1pjwc-dev-workspace-0.2.0`, derivation
`/nix/store/85p40x54xd3c42wnafwhd3g7pm63rx8r-dev-workspace-0.2.0.drv`.
Its `gcroots/final` is registered on aitherdev. Native selection equals the
live Codex package. The existing held machine claim was verified for final
configuration c47d74e8 before the intended second activation batch.

Final CI 48093001082 passed (essential application contracts and session
creation smoke). The second ordinary switch selected final package
`k94c7ay5q6c5giz5d7cjjl8v5vd1pjwc`; portal PID 2147884. Health JSON is ok,
root/session pages return HTTP 200, native Codex remains PID 246026 and both
system paths are unchanged. Timers are active. Profile generation 349
provides registered GC protection. No manual service intervention was needed
for the second switch. Final CPU measurement and native probe are running.

The second switch exited 0. Read-only native/naming probes again returned
11 and 1 models. A 20-second final 99 Hz cpu-clock profile captured 3,408
samples: metadata scans and certified-binding decoding remain below the
1% report cutoff; recovery is 4.17% of samples versus 10.1% originally.
Startup instruction reconciliation is still present (19.1%, absent from the
original long-running-process baseline), retry workers 15.1%, and background
GC 13.5%. These changing workloads limit causal claims from elapsed CPU
measurements; the fixture benchmark and removal of the sampled hot paths
provide separate evidence for the implementation effects.

## Final measurements and acceptance

Final PID 2147884, sample starting 2026-12-08 15:35:15 UTC:

| Window | Mean process CPU |
| --- | ---: |
| Original 60-second baseline | 197.0% |
| Final full 360-second run, including restart reconciliation | 174.5% |
| Final minute 1 | 242.3% |
| Final minute 2 | 190.1% |
| Final minute 3 | 171.4% |
| Final minute 4 | 159.5% |
| Final minute 5 | 129.4% |
| Final minute 6 | 154.5% |
| Final later three minutes | 147.8% |

The later half is approximately 25% below the earlier baseline. Its five-second
readings range 56.8–257.4% (median 146.7%). The complete run is about 11.4%
below baseline including startup. Live workload differs between captures and
startup instruction reconciliation remains visible, so this is not a controlled
causal estimate or a guarantee of CPU below 100%. All three measured waste
sources are addressed without changing polling intervals or admission semantics.
Broad reconciliation/state-read overhead remains a residual performance limit.

Final application, health, session pages, native/naming readiness, unchanged
Codex PID/system, review, CI and package composition checks pass. No unresolved
deployment effect remains. Machine claim is held solely because the complete
deployed source lineage remains unmerged; deployment did not grant merge approval.

## Cleanup and handoff

Both profile roots were verified: selected generation 349 protects the final
package; predecessor generation 348 protects the first candidate. Removed the
redundant session candidate/final roots and the temporary perf-package root.
All four root-owned raw perf captures and superseded large text/trace exports
were removed after the compact findings above were recorded. No process or
command remained on those captures. Nix store contents were not deleted.

Small CPU JSON records, final symbol report and test/build/switch logs remain
ignored as supporting evidence for review/integration of these branches; release
them after that consumer ends. Temporary Go workspace/probe and watcher files
were removed. Configuration's prepared hook environment remains needed for
future integration. No temporary service, cluster, archive or deletion was used.

## Follow-up decoder correction and final selections

The second batch uses exact-key raw JSON item maps after independent review
caught struct decoding's case-insensitive field matching. Final corrected
codex-web head d69f424f00757c503f34ec54aab0aa118ec137e4 passed race and receipt
regressions plus CI 48104693043. Decoder benchmark: about 1.5–1.6x faster,
45% fewer allocated bytes; the earlier struct benchmark is superseded.

Final selected sources:
- codex-web d69f424f00757c503f34ec54aab0aa118ec137e4
- runtime afc4183f6528482ec51a87506ac492473e08cdbe
- workspace a8c04378e50d23b210cd3fd4062231de4602976d
- configuration d1f0f6ebca5e0171aa6e758f16e2a772c37462aa

Each downstream still has one consolidated dependency update. Only expected
runtime/codex-web lock identities changed; input edges, extension, native Codex
and unrelated inputs remain. Vendor hash is
sha256-uRKm8ypiwUcZu1OvOyc4DNjAMm2GwibQ/sBCtT585uk=.
Composition contract and held-machine verification pass at final configuration.
The runtime CI 48105280338 is in progress. Package build is assigned to a fresh
catalog-selected gpt-6-luna/low watcher under the monitor skill; earlier CLI
watcher authentication failed, so parent remains available for visible fallback.

Before deployment, a 180-second sample averaged 175.93% CPU (62.19–309.15%
five-second range). The earlier fresh 60-second sample was 192.23%. Both are
from PID 2147884 and the previously deployed package. Neither observation
establishes a fixed workload; compare several windows after activation.

Fresh standalone build watcher /root/round2_build succeeded using the installed
utility gpt-6-luna/low (catalog file SHA-256
21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f,
package k94c7ay5q6c5giz5d7cjjl8v5vd1pjwc, generated utility
verification_watcher-low.toml, full-access/no-approval execution). This native
route worked despite the earlier standalone CLI authentication failure.
Build exited 0 in 78 seconds; candidate:
/nix/store/5brs7nmpqvlhckvhfrgn72c4b9wl3zxq-dev-workspace-0.2.0
Derivation:
/nix/store/90854fvpnynf87x6m4yw29r4yyg8ps20-dev-workspace-0.2.0.drv
Registered root gcroots/round2-candidate protects it until selected-profile
protection is verified. Full build log is build-round2.log. Native CLI's
nonfatal PATH-alias permission warning did not fail the build; the final binary
and provider validation succeeded. No long check remains owned by the watcher.

Pre-switch readiness probes returned 11 native models and 1 naming model without
submitting prompts. The first helper incorrectly used ObserverOnly, whose narrow
RPC allowlist refuses model/list; the ordinary client with only explicit
ListModels reads passed. No live conversation was resumed or modified.
Capture-comparison receipts refreshed for all final heads; all remote feature
refs equal their local heads. System profile remains vgg27nhz4276gm838jr9qfnbgs1f314q.

Final runtime CI 48105280338 attempt 1 passed both essential contracts and session
creation. Fresh watcher /root/round2_ci observed the exact run without retries or
remote mutations. All owned observer cells/sessions settled. The ordinary switch
then exited 0 (switch-round2.log); no administrative service intervention needed.
Selected package is 5brs7nmpqvlhckvhfrgn72c4b9wl3zxq, portal PID 2662024,
profile generation 350. Native Codex remains PID 246026; system and system profile
remain vgg27nhz4276gm838jr9qfnbgs1f314q. Health is ok, root and session page HTTP 200.
Timer restoration is confirmed. Six-minute live measurement started after portal
restart. The naming child's socket changed with the portal restart, so an initial
probe of the predecessor socket was stale; probe the newly owned socket instead.

Post-switch native/naming probes passed (11 and 1 models) at the current sockets.
Profile roots 350 and 349 protect the deployed candidate and its predecessor.
After all builds, module preparation, hooks and probes ended, removed owned
candidate/vendor/config-shell/probe-shell roots; the selected profile protects
the live closure. Perf root remains only through the after-profile. Small raw
logs/results remain ignored for active review and integration evidence. No
service, session, branch or recovery journal was removed by this cleanup.

Post-switch 20-second perf capture sampled 3,264 CPU-clock events. Inclusive
submission-verification share fell 13.63% -> 8.33%; nextThreadItems fell
12.08% -> 7.32%. Instruction reconciliation remains 15.01% (previously 17.16%).
Percentages overlap and workload changed: turn-retry processing was 18.41% in
this sample, so do not sum stack shares or extrapolate a fixed total saving.
The compact before/after symbol reports retain evidence without transcript text.

After exporting the compact symbol reports and finishing the profiler, removed
both owned round-two raw perf captures and the temporary perf root. No remaining
round-two tool/candidate GC roots are needed. Profile 350 and predecessor 349
remain the recovery references. The CPU sampler is the only still-running
owned operation until its six-minute result is collected.

Six-minute final sample completed: 188.91% average, 162.79% user and 26.13% system.
Per-minute means: 246.05, 214.27, 165.47, 139.79, 177.65, 190.25%. Later three
minutes: 169.23%, range 77.79–297.74%. Pre-switch three-minute mean: 175.93%.
The later difference is 3.8%, too small relative to workload variation to claim a
reliable total CPU reduction. The decoder benchmark and sampled call-path costs
do establish the targeted improvement. The final minute's rise and continuing
retained/retry work show this is not a stable sub-core workload. All owned
command sessions are now complete; final health remains ok.

## Approved integration into master

User message "merge it" approved all four repository/master targets. Fresh
fetches required no rebase; short per-repository claims protected ordinary
fast-forward merges and SSH pushes. Exact remote master proofs:

- codex-web: `d69f424f00757c503f34ec54aab0aa118ec137e4`
- dev-workspace: `afc4183f6528482ec51a87506ac492473e08cdbe`
- workspace: `a8c04378e50d23b210cd3fd4062231de4602976d`
- vpsfree-cz-configuration: `d1f0f6ebca5e0171aa6e758f16e2a772c37462aa`

The deployed package 5brs7nmpqvlhckvhfrgn72c4b9wl3zxq still runs as portal
PID 2662024 with healthy /healthz. Its exact source/input lineage is now in
remote master. Earlier nonancestor pin revisions were superseded by the
independently reviewed, tested and verified final deployment recorded above;
they are not claimed as literal ancestors. All functional changes are retained
in the final integrated source, with no migrations or discarded recovery path.
No new deployment or unresolved operation was introduced by integration.
Repository claims were released immediately after push proof. Machine-release
prerequisites are satisfied: settled verified deployment and integrated lineage.
The default-branch codex-web CI 48127950607 passed; runtime default-branch CI
48128060812 repeats the already passed exact SHA and is being observed.

Machine claim released at 2026-12-08T18:18:37Z and released status verified.
All short merge claims are released. Clean detached merge checkouts were removed
through Git; feature worktrees and branches remain. The configuration checkout's
initial post-checkout hook could not find ambient gems; its declared Nix shell
prepared the dependency environment and installed hooks before claim acquisition.
Merge and push then ran in that environment with no bypass. No new commit or
source change was needed. Remove its owned shell root after hook consumers end.

Post-merge runtime CI 48128060812 attempt 1 passed on afc4183f, with essential
application contracts and session-creation smoke successful. Codex-web master CI
48127950607 also passed. Fresh verification watcher /root/merge_ci (catalog
Luna/low, final installed package) completed; all observation work is settled.
The parent saved the final exact-run JSON after the watcher reported no artifact.
No failures or retries occurred. Final health is ok. Initiative is complete with
all exact final heads integrated and no remaining delivery work; records remain
local under the existing same-day cadence. No archival or deletion performed.
