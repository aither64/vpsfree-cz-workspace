# Chat image display

## Goal

Keep conversation images within the chat, expand them on click, and provide
icon controls to download and open the raw image in a new tab. The supplied
screenshot remains outside version control.

## Affected repositories

dev-workspace owns the rich Markdown chat renderer and portal styles. No
codex-web change or downstream dependency pin is expected.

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

## Authorized deployment milestone

Deploy the reviewed image feature to local aitherdev through configuration
channel selection and matching workspace nested runtime/user-profile composition.
Architect0 supplies settled rollout brief; implementer0 owns sequential source,
hooks, checks, review/build preparation and failure diagnosis; lead owns claims
and activation. Preserve extension and unrelated inputs and current live lineage.
Do not integrate defaults without separate approval; deployed machine remains
held until verified and complete deployed lineage is integrated.

Deployment completed2026-12-11 by matching reviewed configuration/workspace pins
and ordinary application profile switch. Host build proved provenance-only
system difference; no NixOS activation necessary. Portal/router and native
continuity plus served assets verified. Full live image interaction remains
unobserved in this chat (no loaded image), with passing exact shipped-asset
Chromium/Firefox evidence retained. Integration still requires separate approval;
keep machine held for unmerged deployed lineage, no session closure authorized.

Integration completed after user "nice, merge it" direction: runtimec360 and
configffbe merged exactly; workspace14f deployed lineage integrated through
independently proven equivalent09129 successor after excluded tracking-only
baseline refresh. All remote proofs, CI, reservation release and bounded artifact
retirement complete. Session remains open.
