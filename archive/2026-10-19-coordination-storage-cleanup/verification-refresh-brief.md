# Final verification after patch-equivalent rebase

Fresh utility operation; do not reuse the earlier watcher's lifetime. Use
dev-session-monitor. Full access / approval never; installed utility policy
gpt-6-luna / low. No source edits, diagnosis, retries, activation, integration,
acceptance decisions or nested agents. Parent verifies native launch metadata.

Verified initiative: 2026-10-19-coordination-storage-cleanup,
workspace /home/aither/workspace/ai/vpsfree.cz. Use both literal DEV_SESSION
coordinates if any session command is needed. Commands below need no session mutation.

All worktrees are beneath
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-19-coordination-storage-cleanup/.
Exact published heads:

- dev-workspace: 5d59adbcdba420e5f127333097348ba1860c970d
- workspace: 541d7f9ab937579b903e1f4d886ce6bc487f2bf4
- vpsfree-cz-configuration: 265ed92ddf52570fa5414c7a4642b22229b3884a

Review, quick checks and deployment contract pass. Runtime ordered patch IDs and
all owned source/test/docs hashes exactly match the reviewed/fixed/tested range;
upstream changed only already-integrated portal behavior. Both pins were regenerated
as one final update from their new remote defaults. No review lane rerun is needed.

Run this related batch, stopping on failure and reporting bounded raw evidence:

1. In the workspace feature worktree:
   `nix build --print-build-logs --out-link /home/aither/workspace/ai/vpsfree.cz/work/2026-10-19-coordination-storage-cleanup/workspace-package-final .#default`
2. In the configuration feature worktree:
   `nix develop --no-write-lock-file --command confctl build --yes cz.vpsfree/machines/aitherdev`
3. Observe exact runtime CI:
   `gh run watch --exit-status 39223853984 --repo aither64/dev-workspace`

Keep full output in package-build-final.log, system-build-final.log and
ci-watch-final.log under this initiative's tracking directory. Preserve exact
exit status, elapsed time, tested heads and resulting output/derivation identities
in verification-final-result.json. For failed CI collect bounded failed-job
evidence without rerunning. No generic timeout for quiet builds. Stop and escalate
an unexpected local kernel compilation; cancellation is authorized only for the
owned unexpected kernel build. Keep ownership of any still-running command.

The earlier native profile exercise passed with two real generations removed,
current/predecessor retained and idempotence, using only its disposable directory.
It need not repeat: its tested collector file is byte-identical. The complete
composed Ruby aggregate is also exactly the previously successful derivation;
see ruby-verification-reuse.json. Nix may reuse those exact cached checks. Build
the new whole package and exact configuration because their source identities changed.
