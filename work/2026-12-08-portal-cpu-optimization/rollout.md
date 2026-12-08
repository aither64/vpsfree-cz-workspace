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
