# Post-review verification

Run only after independent findings are reconciled. A fresh verification utility
owns this batch; the lead diagnoses any failure and selects further work.

Runtime e1c71ff1fa46f027afee203d3379f246fc0bcd2e, composed workspace
e4bea64fae33daa9d1c954833579af9f33d388e3, configuration
91fa57a425582d4bc95e74a87cced6b16b19dff5. All feature branches are published.
Paths below are absolute to prevent accidental use of the shared checkout.

1. Composed package, including full Ruby shard coverage and package checks:

   ```sh
   nix build --print-build-logs --out-link /home/aither/workspace/ai/vpsfree.cz/work/2026-10-19-coordination-storage-cleanup/workspace-package /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-19-coordination-storage-cleanup/workspace#default
   ```

2. Native Nix generation deletion, using a disposable profile only:

   ```sh
   nix develop /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-19-coordination-storage-cleanup/dev-workspace --no-write-lock-file --command ruby /home/aither/workspace/ai/vpsfree.cz/work/2026-10-19-coordination-storage-cleanup/native-profile-check.rb
   ```

   It removes its own `/run/user/1000/native-profile-retention-*` fixture when done.

3. Exact configuration build, with no activation:

   ```sh
   nix develop --no-write-lock-file --command confctl build --yes cz.vpsfree/machines/aitherdev
   ```

   Run in the initiative's vpsfree-cz-configuration worktree. Stop and escalate
   unexpected local kernel compilation. No generic timeout is imposed on quiet
   progress. Cancellation is limited to the utility's own unexpected kernel build.

Observe CI run 39222150023 in aither64/dev-workspace for the exact runtime SHA.
Retain separate full logs and compact command/exit/elapsed-time results here.
On failure, collect bounded evidence and report; do not retry or change commands.
Do not edit source, accept results, activate, integrate or spawn another agent.
