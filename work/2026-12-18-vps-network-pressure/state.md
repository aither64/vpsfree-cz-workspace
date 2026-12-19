---
lifecycle: active
---

# osctl-abused design and implementation handoff

The lead prepared the revised [design and verification brief](design.md)
on 19 December. Next, launch the separate implementation session through
the workspace portal and confirm the preset and initial request. The
historical rates support detection. Actual path identity, continuity and
upstream relief still require isolated tests before automatic action.

- [x] Compare OOMd and network paths, inspect Top and vpsAdmin and record evidence.
- [x] Specify one Top instance, five trial restores, a persistent sixth
  intervention, durable reporting and effective VPS and interface status.
- [x] Check pinned sources, rate calculations and design consistency.
- [ ] Hand off the committed brief to a new snajpagent full team with five
  implementers on codex-lb. Confirm session and team state.

## Evidence and limits

The source links in the design pin vpsAdminOS staging 204640955,
vpsAdmin master 303000e43, site configuration 24d5ab39 and WebUI main
15851b6ae. Checked 20 paths with git cat-file. Rechecked direction,
thresholds and dominance in the four tabulated intervals, using all
remaining guest traffic as a conservative upper bound on the runner-up
for the severe samples. The severe rule selects 28664 three times and
rejects the earlier 2923 burst. Checked table structure, schedule, superseded
alternatives and whitespace. No implementation or production tests here.

Mon2 node_network_receive_drop_total for node24.prg teng1, adjacent
sample deltas for 18h ending 18:00 CET on 18 December, yielded 2,158
intervals. A 10,000/s screen matched 26 intervals in four groups. Matched
node_network_transmit_packets_total on the host veth for 28664 and
confirmed the reverse rate with receive_packets. Compared with topk(2)
and sum of irate over 60s on veth.* every 30s during 10:57–11:10 and
12:04–12:13. Top interface and raw deltas agreed for all matched intervals.
The earlier investigation in this conversation supplies the log timings,
probe counts and mappings. No claims of a live test, five-second replay,
source attribution, or proven recovery from withdrawal. No hardware counters,
pre-shaper forwarding observations or outbound incident were available to
validate those parts of the proposed policy.

## Coordination

This conversation established separate coordination records after
dev-session current had no binding and ordinary and exclusive CLI starts
rejected an unrelated preparation identity. That administrative recovery
changed only these records, with initial tracking commit 58b9c8ec0.
There is no retained lead or roster for this planning initiative and no
project branch. The handoff checkpoint preserves the revised design for
the incoming team. The local start CLI does not offer snajpagent. The live
workspace portal provides the requested backend, provider and preset.

The brief supersedes the earlier sampler split, three-intervention schedule
and deferred status API. No application edits, schema export, UI copy,
product documentation, independent review, CI or deployment in this
coordination initiative. Implementation must follow each project's workflow.
