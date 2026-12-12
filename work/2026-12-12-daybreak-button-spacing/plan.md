# Space the Daybreak controls

Correct the spacing on the Team tab and in member settings. Compare the rendered
controls to adjacent portal actions at desktop and narrow widths, including
the equivalent worker settings dialog in the conversation. Use the existing
portal sizing and spacing conventions, preserve button state and keyboard access,
and verify clearance from adjacent controls and the roster.

The generic dev-workspace portal owns the CSS. Publish its revision and select
it through the existing nested workspace input and matching configuration
channel for aitherdev. The operator's rollout direction for these controls is
deploy, verify, merge the Daybreak changes and release. Keep all other inputs.
The change is visual and needs no persisted-state migration or operator copy.
Run a browser geometry check, the Team regression and ordinary release checks.
Recovery uses a compatible forward revision restoring the previous styles.
