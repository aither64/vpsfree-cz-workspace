# Decision: proceed with Go

On 2026-10-10 the user chose Go, canceled the remaining benchmark batch and
requested [a staged rewrite plan](../go-rewrite-plan.md). The exact owned
container is stopped; fresh1/fresh2 never ran. The Ruby settings-reuse experiment
is retired before implementation. Existing evidence is retained, including the
first accepted real N1 run; interrupted warm2 records are not accepted samples.
[Cancellation](benchmark-cancellation-2026-10-10.json).

The implementation will reuse the Go prototype and 41 reference cases, then
complete the remaining command families, deployment/state handling, new extension
API and site ports, Go helpers, and Ruby-free package/shell/hooks. Targeted
correctness verification and independent review remain required. Further
performance comparison is not a gate for this language decision.

The historical text below explains the bounded experiment. Its earlier pending
benchmark/comparator directions are superseded; it makes no production-readiness
claim for the full rewrite.

# Historical evaluation and measurement rationale

The implemented experiment supports continuing with Go. In two one-machine
replay runs, warm `ls` medians fell from 1276 to 1313 ms in Ruby to 49.9 to
52.0 ms in Go. Query-only status fell from 1419 to 1431 ms to 110.9 to 112.8 ms.
Every paired median difference interval favored Go. These are installed commands
with fixed-cost tool fixtures, not real fleet measurements.

Help issued no external requests and still took 1194 to 1234 ms in Ruby versus
18.0 to 18.2 ms in Go. This establishes a substantial installed startup/help
cost on this host; it does not identify which Ruby dependency or initialization
step causes it. A targeted Ruby startup optimization remains an unevaluated
alternative if performance is the sole reason to change languages.

Go already supports the bounded core and both reimplemented site handlers.
No Rust prototype was built, so this experiment cannot rank Go and Rust by
measured speed or total development cost. The recommendation rests on the
existing design assessment and an implemented Go path that shows sufficient
local speed to justify further testing. Rust's stronger static ownership rules
would not remove the need to characterize CLI output, persisted files, Nix/SSH
interactions, extension cancellation and failure ordering.

Independent review found state-sentinel, failure-ordering and process-lifecycle
errors in the experiment. The fixes needed reference behavior and focused
regressions. Static ownership checks would not establish those contracts, so
the compatibility catalogue and differential corpus remain necessary in either
language.

The replacement boundary is user-visible behavior, including site workflows.
The Ruby source extension API is deliberately excluded. The experimental binary
has its own name and supports help, `ls` and `status --generation none`; other
operational modes reject before effects. The immutable Ruby reference remains
the oracle for 41 selected cases. The catalogue documents all 29 builtin leaf
commands, but broader runtime coverage remains incomplete. Both extension
handlers run through the proposed executable protocol; native deploy and
rediscover hook placement are not proved by the original hook adapters.

A production rewrite should proceed by command families, with differential
fixtures and independent review before operators switch binaries. Preserve
existing state, Nix and OpenSSH boundaries first. Reimplement the site-owned
extensions, then remove the normal workstation's Ruby requirement and migrate
hooks in a separate verified packaging slice. Existing node-side Ruby helpers
remain outside that cleanup. The experiment changes neither the default package
nor current cluster configurations or Overcommit hooks.

At 100 machines, the two warm query-status replay medians were 6168 to 6288 ms
in Ruby and 1280 to 1317 ms in Go. ls remained about 1307 to 1368 ms in Ruby
and 60.9 to 64.0 ms in Go. All 28 scaling cells at 10/100 machines passed, with
paired median intervals favoring Go. These fixed-cost subprocess results
show scaling gains as well as startup gains, but do not establish real remote
performance. At 1000 machines, repeated warm query-status medians were
62.7 to 63.7 seconds in Ruby and 11.8 seconds in Go; full ls was
1.413 to 1.421 seconds versus 0.156 to 0.159 seconds. All 14 large-fleet cells
passed with 30 accepted pairs each and no recorded mismatch. The reductions
are repeatable within this fixture tier, including its subprocess and observer
costs. Isolated real Nix/OpenSSH timings remain pending. The first launch stopped at
a mount guard. A later run passed OCI isolation and SSH readiness, then stopped
before timing because the synthetic Git/Nix configuration was not usable.
Archive evidence identified working-file symlinks and inconsistent URL/lock
source paths. The bounded fixture corrections preserve the measured clients;
source assertions and independent affected review now pass. Fresh private Git
source/projection checks also pass at all four scales. The initial 1,185-derivation image plan was refused. Exact signed-cache recovery
and prerequisite retention reduced the fresh plan to 26 small fixture, helper
and image derivations. That bounded plan built successfully with unchanged clients and source guards.
The corrected archive passed its file/client/manifest checks and imported into
a new private store. The first N1 calibration failed before timing at the final manifest receipt: an
image-owned symlink reached a generic regular-file hash check. All four source
and runtime projections and the two traced status outputs match, but no passed
receipt or sample was produced. The receipt fix now passes 22 tests, independent review and all three CI
workflows at `f11172130d246f47b88d2cdc013e729a8547a10d`. Its replacement image
built offline and passed the archive audit, preserving the measured clients and
manifest. A fresh private import passed in 255 seconds; the completed first
one-node run is described below. [Fix and review](manifest-receipt-implementation-v20.json),
[archive](image-archive-acceptance-v20.json),
[import](image-import-acceptance-v20.json). The
[previous failure](real-n1-receipt-failure-v19b.json) remains retained evidence.
The first warm N1 run now has an accepted fresh receipt and complete zero-failure
samples. Median help was 1133.17ms in Ruby versus 16.00ms in Go, while real `ls`
was 26,621.51ms versus 25,271.15ms and query-only status was 61,342.81ms versus
60,164.62ms. This is one run with 30 pairs per cell, so repeated/fresh-cache
measurements remain pending. The diagnostic request sequence is identical:
six Nix and three SSH calls, including three settings evaluations. Those counts
show repeated work; they do not assign its elapsed cost. A separate source-grounded
Ruby settings-reuse comparator package and characterization brief is accepted
for implementation after the unchanged batch finishes. It has an explicit
fixed-configuration snapshot policy, and its improvement is unmeasured. The
immutable oracle stays unchanged. The real results qualify the fixture-based recommendation: removing
startup cost alone leaves most latency in these Nix-heavy workflows.
[Runtime acceptance](real-n1-runtime-acceptance-v20.json),
[one-run distributions](real-warm1-summary-v20.json).
Final conclusions must distinguish local startup gains from external waiting and
retain absolute median/p95 values and uncertainty. No whole-deployment speedup,
WAN result or complete drop-in readiness is claimed.

Developer-shell activation has no accepted timing result. Its preparation must
establish the exact cached environment and Bash outputs for both shells,
complete compatible gems, and unchanged activation without downloads or builds.
Those receipt mappings are not yet available. Installed CLI results therefore
do not quantify shell activation or first-bootstrap cost.

See [measurement evidence](measurement-index.md) and
[the complete compatibility catalogue](../../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/docs/compatibility/README.md).
