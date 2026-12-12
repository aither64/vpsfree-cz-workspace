# Manual Daybreak settings on idle workers

The dialog reads the settings endpoint before showing its manual action. This
endpoint provides a passive native metadata read for live workers. The server
currently omits that reader on execution hold, although other saved worker
views already read the same native metadata without activating a thread.

Use the same passive reader for retained workers eligible for settings. Keep
the pure Daybreak update on the existing metadata-only client path, after the
recovery wrapper has verified the thread, original request and model selection.
Ordinary model and reasoning changes keep their existing deferred path. Bind
the selection to the model that will run. Preserve provider restrictions,
active-work rejection, identity checks and independent original-input recovery.
Do not start a turn, release a hold or change retry/fallback behavior.

The browser should explain a failed settings read, and display the bulk actions
and feedback after the roster. A roster refresh must preserve the action result.
No new polling, schema or public API is required. A forward profile switch to a reviewed revert restores the old UI;
native settings continue to use existing storage. Check held lead and member
reads and confirmed writes, busy and pending work, and the absence of activation.
Run the Team browser suite and exercise an unloaded native thread in isolation.
