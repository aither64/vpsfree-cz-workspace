# Build progress preparation

PREPARATION_READY; source held for architect0's full brief and root release.
Current/env/native/live identity matches implementer1 Sol/xhigh/workspace_write.
Core is clean at cf257a53491d73b12a85be8668438f7e85636ddf. No application,
index, ref, runtime or check action was performed.

The finite command-attempt seam is buildNix.command: argv and fresh progress
parser are created inside its retry loop. buildStatus already resolves joined
child/capture/context errors before status/retry classification. Successful
parser.Finish and its checked callback precede command return; eval/build JSON
decoding belongs to callers after that return. This supports exact command
start/succeeded/failed events without changing internal/build orchestration.

Existing presentation Close derives every row's state from the entire group;
new attempt completion must instead remain authoritative for completed build
rows if subsequent eval/decode/save fails. Reset only the actual retry's build
rows/counts/path at its next start. Preserve copied arbitrary-precision counts,
aggregate admission and unobserved-family skipped state.

GroupStart acquires the view after the checked prelude. Earlier settings/plan
evals occur before it. The lazy single nix eval row must ignore pre-view events
and non-TTY events; on a reached eval attempt use its actual installable detail,
without counters. No deploy.go or internal/build algorithm change is needed.

Await architect's exact event shape, callback error precedence and finite row
transition rules. No independent event API is proposed. Existing compatibility,
fresh-progress and callback-error tests are the owning regression anchors.
Extend the same FIFO-held production PTYs for build/status/deploy: hold build,
inspect live counts, release build, then hold the authoritative outputs eval;
inspect completed build rows plus running eval before releasing it. Retain PID,
frame suffix, prelude, log/color, group ordering and later-effects checks.

Future source ownership is build.go/build_nix.go/build_presentation.go and their
existing tests, including the held-child PTY. Shared layout/finish is imp0;
installed assertions are imp4. No new framework, helper harness or operation
policy is needed. Root retains review, commits and actual acceptance.
