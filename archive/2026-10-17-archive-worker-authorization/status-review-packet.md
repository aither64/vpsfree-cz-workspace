# Queued archive worker status review

Request independent review of the newly completed production correction b3b9329,
and complete current runtime history 27ffc685e2c8de02ebb689f6cecc2e7137f28e49..b3b9329.
Worktree: worktrees/2026-10-17-archive-worker-authorization/dev-workspace.
Read AGENTS.md, relevant procedures and mandatory-change-review skill. Use all
four lanes for the newly changed worker-status behavior and general/history for
later browser harness amendments since your previous de58aa1 review. Read-only;
no code changes or nested delegation.

The real VM at 2dc9edd passed dirty archive/revive, then failed restart/Retry:
receipt prematurely failed with code/status 0 while worker continued. Exact
ActiveState/SubState were absent from that error. A live isolated systemd probe
then showed loaded/inactive/dead with Job=324336 and ExecMainCode/Status=0 for
a service queued behind another unit. Probe units were stopped after observation.
New focused regression failed on original code; fixed focused archive-worker and
command tests pass (Go 0.268s), gofmt and diff whitespace pass. No long tests of
this new correction have started.

Fix reads Job property and treats inactive/dead with nonempty nonzero job as
running. Cancelled unstarted unit without job remains failed. Error includes
actual ActiveState/SubState. No timer, new queue, receipt change or bypass.
Validate the treatment independently; observed incident unit state is inferred
from the separate reproduction rather than captured directly. Existing real VM
scenario must pass, and new diagnostics will identify any different state.

Complete runtime history: a54100f receipt authorization dispatch/regressions;
2dc9edd packaged browser CI/regressions (includes hydration and navigation-safe
receipt-observation fixes); b3b9329 queued worker classification/regressions/docs.
The last is a separate existing production defect discovered by the new gate,
not an iteration replacing an earlier unmerged approach. No obsolete designs,
migrations, supported transitional states, or repeated runtime dependency pins.
Nothing in the feature has been merged, released or deployed. Two consumer
branches still each have one mechanical pin commit selecting older 68f880f;
final refresh remains pending and will require mechanical equivalence/history
inspection. Do not claim those old consumer ranges as final acceptance.

Provider is generic runtime; workspace nested override and configuration channel
are consumers. Public interfaces and persisted formats unchanged. Deployment
remains forward repair with exact matching host/app selections. No master merge
authorization. Roster null; retain your verified independent Astra/xhigh identity.
Documentation: runtime recovery guide paragraph and session design.md; individual
rollout facts stay in this tracking directory. Report findings with severity,
file/line, distinct lane conclusions, complete history/migration conclusion and
remaining VM/deployment limits.
