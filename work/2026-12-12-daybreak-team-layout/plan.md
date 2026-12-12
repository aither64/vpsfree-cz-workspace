# Place session-wide Daybreak controls below the roster

The operator requested moving the two existing actions below the member list.
Move the actions and their result together in the dev-workspace Team template.
Keep them outside the member-status fragment so a roster refresh preserves
feedback during a bulk operation. Keep the existing availability checks, button
labels, focus order and event handlers. No worker settings or persisted data
need to change. Check the rendered order and the existing Team browser test.

The previous Daybreak rollout selected dev-workspace via the workspace and
vpsfree-cz-configuration inputs. Check the applicable release baseline before
updating either pin. Package rollback restores the old order. The existing
provider guide describes the Team tab without promising a position.
