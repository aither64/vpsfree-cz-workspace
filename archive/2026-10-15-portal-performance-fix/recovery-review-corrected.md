**Important — retrying the loader can submit jobs before the required comparison capture.**

Reviewed checkpoint: `9b6a69a05881d7d0f00d780e9fd6cef7d47043a1`. Finding applies to general and risk/compatibility lanes.

In [recover-unsubmitted-preparation.rb:12](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-15-portal-performance-fix/recover-unsubmitted-preparation.rb:12), interception requires `expectedHead == original_head`. After refresh saves the new head, another invocation reaches `super` at line 37.

The concrete failure sequence is:

1. Refresh publishes the certified candidate and saves its new `expectedHead`.
2. The process returns 75—or is interrupted immediately after saving.
3. Retrying the same documented recovery command falls through to native `advance`.
4. Native `advance` can prepare and approve the workspace snapshot, recursively enter `submit`, and submit the batch. `--no-wait` does not prevent submission.

Native authorization checks still run, but the required inspection pause is lost.

**Narrow remedy:** for this bound recovery invocation, refuse or return 75 whenever the original recovery preconditions no longer hold, including an already-refreshed head or changed phase. Do not fall through to native `advance`. Preserve native interrupted-publication recovery while the old `expectedHead` remains, and require the separate loader-free resume after comparison capture.

The bounded delegation to installed refresh/publication is otherwise proportionate. The inspected hook-preparation and recipe child arguments do not satisfy the loader’s activation condition. Native run locking, owner admission and generation checks remain in the inspected path.

The recovery is one committed checkpoint, with **no migrations or repeated pin updates**. The accepted application review remains unchanged.

**Conclusion: stop before execution until this Important finding is corrected and verified.** I stopped further review at this finding. No recovery, edits, agents or long tests were executed.