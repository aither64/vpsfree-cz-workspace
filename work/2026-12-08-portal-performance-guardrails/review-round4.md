# Independent final review, fourth pass

No Blocking, Important or Advisory findings across the four requested lanes.

The retained independent reviewer `/root/guardrail_review` performed this review
directly. Native thread `01a25704-488f-7f80-a11b-ea2729f4c63a`, current turn
`01a257b6-8ba2-7fd0-a926-f0c146fe696c`, records `gpt-6.1-sol`, `xhigh`,
danger-full-access and approval never. I verified the actual native turn settings
and the unchanged installed `vyh1ppgn` catalog default review-purpose role:
`gpt-6.1-sol`/`xhigh`, execution `full_access`, catalog file SHA256
`21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f`.
Only review records have been authored by this reviewer; independence remains
intact. No nested agents, source edits or long checks. The new startup change is
medium risk; the complete admission/cache/deployment series remains high risk.

## Complete history and exact ranges

- Runtime: `afc4183f6528482ec51a87506ac492473e08cdbe` to
  `bd258888f91aeea853192e58c5c389e5ab8edc40`: `f7d8ff46` maintenance wire reuse,
  `e7587826` contributor guide, `1df0bc8a` busy-lead preflight, `eb8c9cdd`
  roster decoding reuse, and `bd258888` serve parallelism default. Each behavior
  includes its related checks; the latest operator paragraph belongs with the
  default it explains. The complete series/final diff contains no obsolete
  approaches, fixups, unused compatibility path or unrelated bundled behavior.
- Workspace: `15dbf66a59362f9eb9f9533e99015cf1c8d5be9e` to
  `ef6f71d56054fd3497a70ec38c1385846cf0a4f9`, one runtime selection commit.
  The preceding `21e31fb3..15dbf66a` baseline diff changes only coordination
  tracking records; product source and guidance are unchanged.
- Configuration: `d1f0f6ebca5e0171aa6e758f16e2a772c37462aa` to
  `f49fd976a863c3d3795b0ece0a8b3e31339512f4`, one generated runtime selection
  with a complete base-to-final changelog.

Workspace `7deea487` is superseded by `ef6f71d5`; configuration `d9955b74` and
`40a951df` are consolidated into `f49fd976`. There is exactly one final update
per consumer's logical runtime stream, with no redundant pin commits. Both lock
diffs change only their runtime node, selecting `bd258888` with
`sha256-8ZI/et4ufnEw4eUM7URtPhiLd+5XG757vmwt8QtuUdc=`. Extension, native,
codex-web, sibling inputs and follows remain unchanged. Prior exact deployed
SHAs remain rollout evidence; the deployed `eb8c9cdd` is an ancestor and its
behavior is preserved. No migrations, schemas, protocols or persisted-format
changes anywhere in the complete series.

## Lane conclusions

General: `serve` calls the new helper before flag parsing or any background/native
work. With `GOMAXPROCS` absent, only a runtime value greater than eight is lowered;
smaller values and every explicitly present environment value remain untouched.
The focused regression exercises actual serve startup without launching services
and restores environment/runtime values serially. Supplied negative-control
evidence fails the large-default case when the startup call is removed.

Architecture and repetition: the executable's serve boundary owns this process
default. Existing Go runtime APIs own scheduler behavior and parsing of the
standard override; no custom scheduler, worker pool, environment propagation or
new configuration abstraction is introduced. Other commands do not call the
helper. Application worker counts, I/O concurrency, subprocess environments,
cancellation and shutdown ownership remain unchanged.

Scope and proportionality: the measured large-host runtime overhead and reversible
trial justify this small bounded default within the continuing optimization
request. It uses one standard process setting rather than changing polling,
queues, admission or host quotas. The helper, focused startup check and short
operator paragraph are proportionate. An eight-way execution limit is not a
100% CPU quota; the implementation does not claim that it meets that target.

Risk and compatibility: inspected the pinned runtime's `go doc runtime.GOMAXPROCS`.
The code preserves the already-selected smaller default and explicit override;
when it applies, a positive setter disables automatic runtime updates. The
maintained guide explicitly discloses that limitation and the operator override.
A later CPU-affinity/quota change therefore may require operator configuration or
restart; this is a documented tradeoff, not a hidden admission/state change.
The prior cache, fresh identity checks and early-refusal paths are unchanged
byte-for-byte in this commit. No new state or native/host contract is produced,
so predecessor compatibility and ordinary forward package recovery remain intact.

## Documentation and verification

Documentation placement/preservation conclusion: README/AGENTS still link the
performance how-to. Its new operator paragraph owns the durable serve default,
standard override, automatic-update limitation and CPU/latency assessment. The
nearby source comment owns startup rationale. No temporary trial, private rollout
status or exact measurements were added to product docs. No content was moved or
removed, and supported maintenance/upgrade/recovery guidance remains accessible.
No placement exception or preservation gap found.

Independently ran on committed `bd258888`:

```sh
nix develop --command go -C portal test -mod=readonly ./cmd/workspace-portal -run '^TestServeParallelism$' -count=1
```

Passed, test execution 0.070 s. Inspected `round4-quick.log` and the expected
failure in `round4-negative.log`. All three source worktrees are clean and
`git diff --check` passes for their complete review ranges. No long checks or
deployment were started by this reviewer.

Residual delivery/performance limits: final-head CI/application/creation results,
composed build, authorized compatible activation and continuity probes remain
required. Trial averages favor eight, but workload and startup reconciliation are
uncontrolled and latency variation is wide. Multiple comparable process CPU,
no-inherit profile and latency windows are still needed after the packaged
rollout. Sustained process CPU below 100% remains unproven. This review supplies
no merge approval, lifecycle action or release of the held machine claim.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-performance-guardrails/
