# Report ongoing RTNL holds during a capture

**Proposal for vpsAdminOS.** Let osctl-oomd log which task the tracer
last saw acquire RTNL and how long the acquisition has remained open.
The first useful record should arrive while a long hold is still in
progress. Keep collecting for the full 30 seconds.

This phase collects evidence only. Leave existing load and RTNL policy,
scoring, workers and notifications alone. Do not select targets, simulate
decisions, freeze or restart VPSes. No continuous tracing or kernel changes.

## What operators should see

Keep the existing trigger of one acknowledged probe pending for at least
5 seconds or three successive responses over 1 second. Keep one capture
at a time and the 300-second cooldown. The proposed **250 ms** sampling
interval starts when the collector arms. Trigger delay, setup and
scheduling still add to the time before the first observation.

For example, if the collector sees task A acquire RTNL 100 ms after arming,
the 250 ms sample can report A with an approximate age of 150 ms. At
500 ms the same acquisition is about 400 ms old. If B takes over by
750 ms, report B with its own start and acquisition ID. The two samples
of A describe a single hold. Never sum their ages. Only a matched release
adds time and one acquisition to the completed totals.

Use the existing start and final records. Add a separate
`rtnl_capture_sample` record with the following information.

| Field group | Meaning |
| --- | --- |
| Identity | Capture ID, boot ID, oomd process epoch, triggering watchdog epoch and probe, sample sequence |
| Time | Scheduled tick, actual monotonic sample time, oomd receive time, capture start and clock rounding |
| Observation | Open acquisition, no observed acquisition, or unavailable reading |
| Open acquisition | Capture-local acquisition ID, start time, observed age, host PID and TID, owner kind |
| Container | Pool, VPS ID and base cgroup ID from the acquisition. Keep host and unmapped work distinct. |
| Context | Latest valid watchdog state with its own observation time and probe, or unknown. Record sampling gaps and drops. |

Preserve every sampled owner in order, even when several VPSes take turns.
A sample with no observed acquisition cannot establish that RTNL was free.
A holder already inside the lock and callers already waiting at attachment
can be invisible. A missed release can leave a stale owner. Even repeated
samples of that owner are provisional. Correlate with the watchdog stream
and the final pairing errors, overwrites and probe skips. A later watchdog
success during an apparently uninterrupted hold warrants investigation.

Keep the final all-holder ranking, counts, timing slices and cutoff
`active` field. Short holds can fall entirely between ticks. Use the
final report for those and for comparing multiple contributors. Defer
streaming every VPS's changing totals until we measure what sampling
the open acquisition misses.

## Implementation order

1. **Make the active record safe to read.** In `rtnl-hold/src/hold.h`
   and `hold.bpf.c`, publish a fixed-size record only on matching RTNL
   acquisitions and releases. Prototype an aligned 64-bit sequence
   counter around the owner update. Writers are serialized by RTNL.
   Each completed acquisition gets a fresh ID even when PID, slot and
   rounded time repeat. Read the fields and monotonic time between two
   equal, even sequence values. Specify and verify atomic accesses and
   memory ordering on both the BPF and Rust sides. Checking the existing
   writer count twice cannot detect an intervening complete update.
   Bound retries, then return unavailable. Keep final disarm and writer
   drain intact. Never pause tracing to read a snapshot.

2. **Sample from Rust.** In `main.rs`, wake on absolute monotonic ticks
   before the original deadline. Skip missed ticks and expose the gap.
   Never replay missed observations or extend the capture. Resolve one
   slot through the existing fixed inventory. No process scan, new cgroup
   walk or per-tick export of all 1,024 rows. A recreated root stays
   unmapped until the next inventory. A surviving root can span restarts.
   Keep the acquisition identity even if the task migrates. Validate
   timestamps with the existing rounding allowance.

3. **Send progress independently.** Have the diagnostic worker pass an
   optional inherited Unix datagram socket to the helper through an
   environment variable. Use one bounded, versioned message per tick,
   nonblocking sends and a distinct loss counter. Leave the CLI,
   readiness line and single final JSON line on stdout compatible.
   A missing socket, old peer, slow reader or broken channel must leave
   final collection working. No shared or pinned BPF maps.

4. **Log without delaying oomd.** In `rtnl_capture.rb` and
   `rtnl_diagnostics.rb`, validate sequence, time, identity, message size
   and rate. Prioritize readiness, final output and existing deadlines.
   Discard late or malformed samples and count them. In `evidence.rb`,
   reserve bounded space for progress separately from controller records,
   capture start, final pages and cleanup warnings. Drop progress first.
   Keep lines within 3,072 bytes and the final helper output within its
   existing 2 MiB limit. Include sample delivery and loss counts in the
   summary when known. Distinguish unsupported reporting from zero samples.
   Verify that progress cannot interleave the numbered result pages.

## Verification and release

- Start with collector concurrency tests. Force preemption, rapid handoffs,
  reacquisition by the same thread within one clock tick, missing unlocks,
  overwrites and disarm races. Reject any sample mixing two owners.
- Exercise Ruby supervision with a delayed or silent helper, a saturated
  socket and logger, invalid data, delayed cleanup and a collector paused
  past cutoff. Test both mixed-version directions. Replay interleaved logs
  through `tools/rtnl_attribution.py`. With identical policy inputs, require
  identical oomd actions with sampling on, off and failing.
- After quick checks and independent review, extend the hybrid and unified
  `rtnl-hold#*` VM fixtures. Verify the first sample arrives before a
  known long post-attachment hold releases. Include a pre-existing owner,
  multiple alternating holders, waiters, migration and cgroup recreation.
  Compare against fixture timestamps. Verify complete final accounting
  for controlled matched holds, even if progress is lost.
- Compare tracing off, current final-only tracing and live reporting at
  250 and 500 ms. Use busy and burst traffic at roughly 350 roots, smaller
  nodes, the 1,024-root limit and unrelated mutex traffic. Model scheduling
  pressure separately from the 35,000 resident tasks on a large host.
  Measure first-sample delay, scheduling gaps, missed long holds, stale
  observations, caller CPU and p99 latency, unrelated mutex cost, collector
  and oomd CPU, log volume, drops and controller responsiveness. At 250 ms
  budget at most 120 samples per 30-second capture. Publish measured costs
  before choosing the default.

Propose a nullable `rtnl_diagnostics.live_interval_ms` in the OS module
and Ruby settings, initially off. Test 250 ms on staging first after
separate rollout approval. Disable the option to restore final-only capture.
No persistent state, synchronized node upgrade or migration is needed.
Document supported behavior in `docs/os/rtnl-watchdog.md` and
`docs/os/oomd.md` with the implementation. Keep trial results in session
records. No pin changes or deployment are part of this plan request.
