# RTNL attribution implementation

Scope and owner are in [state](state.md). Implement the [plan](plan.md)
in vpsAdminOS alone. No kernel changes, node access or action decisions.
Keep the existing capture schedule, handshake, writer drain, labels,
cgroup identity at acquisition, count and time totals, legacy readers and
the host-wide mutex filter. Add constant-size data only on matching RTNL.
Measure four optional kernel program skip deltas over the armed period.
Use signed nanosecond offsets from start for first/last pairing failures
and the longest completed interval because container clocks can round
down before start. Six completion buckets per slot carry counts and
minimum times. Include bounds for positive time so that an entire bucket
need not be attributed to an overlapping slow request. All comparisons
are approximate. Charge a hold once and keep open holds separate.

Oomd validates additive JSON independently of action logic. Retain the
2 MiB helper and 3072-byte log limits and test 1024 roots. Missing optional
evidence stays unknown. No persisted state changes. Mixed versions keep
the previous report readable. Return to the previous pin to roll back.
No simultaneous upgrade or configuration change is needed.

An offline Python tool consumes ordered watchdog and paginated oomd logs.
Check completeness and identity before comparing slow episodes. Show
all rows, host and unmapped totals, group shares, individual sensitivity
to the longest hold and uncertainty. Compare multiple holders without a
fixed winner count. Healthy and slow exposure are separate. Use explicit
diagnostic thresholds only. Never infer the pre-attachment holder from
later observers. Replay alternative pending thresholds as an experiment.

Quick verification covers collector tests and CLI packaging, Ruby specs,
offline fixtures including missed pairs, multiple/alternating, waiting,
partial and legacy cases, formatting and hooks. Review the committed range
before running hybrid and unified guests. Use the existing fixture with
independent timestamps for several holders. Compare loaded measurements
and confirm no effect on actions. No release from a synthetic benchmark
alone. Operators use docs/os/{rtnl-watchdog,oomd}.md and maintainers use
the existing fixture README. Keep individual timings in state.
