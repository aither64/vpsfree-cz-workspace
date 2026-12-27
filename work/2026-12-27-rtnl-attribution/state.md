---
lifecycle: active
---

# RTNL attribution plan

Implementation authorized in the current conversation. Lead owns delivery
under administrative recovery, using the existing local plan and the registered
vpsadminos worktree at worktrees/2026-12-27-rtnl-attribution/vpsadminos.
Branch 2026-12-27-rtnl-attribution from origin/staging c3a63f74ecb1d1987fefecec44392b6c7aa53555.
See [plan](plan.md) and [implementation brief](design.md). No action policy,
merge or deployment authorized. Next implement bounded measurements.
The registered checkout exists despite Overcommit refusing first checkout.
Shared master was already 103 ahead and 23 behind after fetch. Leave unrelated
history and dirty changes alone, record only a local linear tracking commit
without a workspace push under the administrative recovery procedure.

- [ ] Collector, oomd and offline report
- [ ] Tests, documentation and quick checks
- [ ] Independent review, loaded VM verification and branch publication
- [ ] Integration awaits separate approval

- [x] Check implementation, available tests and previous findings.
- [x] Check ranking sensitivity on three anonymous samples.
- [x] Record the phased approach, risks and verification plan.
- [x] Include shared contention, alternating holders and partial attribution.

## Anonymous baseline

Read only the three intervals around the December 27 captures on node23.prg
from the central log reader's localhost log. Joined the oomd pages and
ordered watchdog events by capture ID and watchdog epoch, using monotonic
intervals. Confirmed continuous probe sequence and coverage locally around
each window, complete page numbers and holder counts, no omissions or
diagnostic drops and decreasing conservative times. No identities retained.

All times below except the capture start are in milliseconds. Use
`min_total_ns` for the leader, runner-up and host. Subtract the largest
hold's contribution from the leader alone for the original comparison.
Host values aggregate multiple workloads. Unmapped rows were absent.
Open holds were kept separate. The final column measures intersection
of the capture with watchdog requests taking more than one second.
It is a measure of probe latency coverage, not lock ownership time.

| Start CET | Result | VPS rows | Leader | Runner-up | Leader after removal | Host | Slow overlap |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 02:37:25 | observed | 224 | 6845 | 4895 | 3865 | 7241.31 | 11940 |
| 02:43:39 | incomplete | 272 | 735 | 455 | 530 | 709.67 | 353 |
| 07:24:34 | observed | 229 | 1950 | 1055 | 1470 | 621.68 | 1227 |

The ranking changed in the first case. Six slow probes began during that
window. In the other two cases only the end of one earlier probe overlapped
the capture. Both retained the same leading VPS within their respective
windows after removal. This says nothing about whether the same VPS led
across captures or caused a stall. Three windows cannot estimate accuracy.
Only 6, 5 and 7 container rows respectively had any positive conservative
time. Check for high-frequency short holds separately.

### Multiple contributors

Repeated the sensitivity check on the same anonymized windows. For this
illustration only, inspect the first two positions. The percentages use
the sum of completed container `min_total_ns` across all VPS rows in
that capture. They exclude host work, open holds and unobserved time.

| Start CET | First two combined / all VPS (ms) | Share | Both remain in first two after removing the longest hold from either one individually |
| --- | ---: | ---: | --- |
| 02:37:25 | 11740 / 15740 | 74.6% | No, either change alters membership |
| 02:43:39 | 1190 / 1290 | 92.2% | Yes |
| 07:24:34 | 3005 / 4190 | 71.7% | Only when changing the first row |

This tests sensitivity of the ordering, without picking a cutoff for
attribution. Whole-window concentration cannot tell whether two VPSes
prolonged the same stall, held RTNL during different stalls, or were
active during recovery. The plan calls for distinct evidence per VPS
and per slowdown and for measuring both missed and false identifications.

## References and tracking

Reviewed vpsAdminOS ad4e9ac1ef8e2ade4e602a57b69ce18003111557, including
`docs/os/{oomd,rtnl-watchdog}.md`, `rtnl-hold/src/hold.bpf.c`,
`osctl-oomd/lib/osctl/oomd/{rtnl_capture,rtnl_diagnostics}.rb`,
`tests/suite/rtnl-hold/` and the test-only watchdog kernel fixture.
Prior investigation in `work/2026-12-27-rtnl-overwrites/state.md` used
as read-only reference. Product documentation stays unchanged for a plan.

No bound session. Starting a new session with --no-codex returned invalid
portal session preparation identity. No valid team lead or session Tasks
tool. Used standalone local records under administrative recovery. No
takeover of a roster, shared Git changes or external mutations. Session Tasks unavailable.
