Continuation of the reviewed repeat-upgrade repair in ../catalog/review.md.
Review the complete new committed series and final diffs here with the
same general, risk, architecture and scope lanes. Reuse unchanged coverage.
No migrations. The deployed f2d24f0f6 target is now serving one of two
authorized teams. It must remain in the history. The second stopped
before Stop with a relay proof refusal and no state change. Native
shutdown writes a terminal "endpoint removed" disconnect in legacy form
on some peers. Disallowing every unversioned event blocks the next
upgrade. The new separate passive verifier fix and compiled test apply only
to the viewer and leave the deployed target, existing workers, state and
helper unchanged. Both downstream pins consolidated to the final runtime.
No UI, CLI, persisted formats or API changes. Older detached CLI wrappers
require the original viewer until those workers adopt this build. Viewer
CLI still works. Verify both teams after adoption. Trusted operator,
untrusted remote clients, high risk handling retained history.
Compiled Nix callback test passed in native.log, measurement in measurement.
Read-only candidate check matched all six sending workers and excluded
both non-senders. No production writes or restarts for this correction yet.
Approval covers this same upgrade repair, both idle restarts, Aitherdev
deployment and the three masters. Reuse existing operator docs in the
runtime host guide. Native rationale beside the verifier, field execution
in state. No new operator procedure or product behavior. Preserve all
outstanding sends, inputs, exact endpoint and sender, and previous target
recovery. Reconnect only the viewer. Keep both versions rooted.
dev-workspace 39162ea1770fe095696f6395af2a4ff0746ac9ef..be419162151fb9fb420919da2b8e5dc8cb2b432b
be4191621 snajpagent: recognize a previous Room shutdown during update
f2d24f0f6 snajpagent: refresh team model choices on runtime updates
workspace ec25fe7712d9bf4a673b86905432b0ba8c31f899..81ffd66467952640f4471e0fa04a8946c98c26ef
81ffd6646 workspace: refresh Snajpagent team models on update
vpsfree-cz-configuration 64d6bb23aa2c04ac532f72264a132fc615bf7b81..ce44bc6162c1225e6d80d121111595bd402ebc13
ce44bc61 aitherdev: allow updating teams from the prior Snajpagent target
b2bed6b9 inputs: set devWorkspace to be419162
