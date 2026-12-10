# Chat image display

## Goal

Keep conversation images within the chat, expand them on click, and provide
icon controls to download and open the raw image in a new tab. The supplied
screenshot remains outside version control.

## Affected repositories

The architect is identifying the owning renderer and portal integration in
codex-web and/or dev-workspace. Register only repositories needing changes.

## Approach and decisions

Reuse existing rendering, dialogs, icons and image endpoints. Preserve aspect
ratio and bound previews in both dimensions. Include keyboard-accessible
expansion and labeled controls. One implementer owns the focused package.
The architect records the settled brief in design.md before implementation.

## Compatibility and deployment

Preserve image URL handling, authorization and existing message formats. No
schema or persistent-state change is intended. Confirm mixed-version behavior
and rollback in the design. Merge and deployment require separate direction;
this request authorizes implementation, checks, review and feature publication.

## Documentation

Readers are portal users and renderer maintainers. Update an existing narrow
feature description only if needed; keep exact execution evidence here.

## Testing plan

Run repository quick checks and focused regression coverage, then mandatory
independent final review of committed changes. Use an existing browser check
for large images, narrow chats, expansion/close, download and raw-image links.
Bound any longer check under the monitoring skill after final review.
