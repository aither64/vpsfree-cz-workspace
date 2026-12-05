# 2026-12-05-vps-list-action-redirects

## Goal

There's a regression in vpsadmin php webui. When I'm on a VPS list page and execute action, like VPS start/stop/restart, I'm not redirected back with the same filters. So I'm essentially thrown back to a different VPS list. Makes it impossible to start several VPS from the list, for example, because the view is lost. If the operation fails, no VPS are shown at all. This used to work properly. The user should always be returned to the page he was on. Check also other actions from the VPS list table. Find root cause and fix it.

## Affected repositories

- `vpsadmin`: PHP WebUI VPS list navigation and row actions.

## Approach

- Architect traces the regression and inventories all VPS table actions.
- One implementer restores the established return-page behavior and adds focused regression coverage.
- Independent final review follows committed changes and quick checks; publish the feature branch.
- Default-branch integration requires separate explicit approval.

## Decisions

## Compatibility and deployment

Preserve API contracts, authorization, confirmation and existing perex feedback.
Expected scope is PHP navigation only; confirm no schema or cross-component changes.
No deployment or merge is currently authorized.

## Documentation

Keep investigation, design and verification evidence here for maintainers. Add only useful lasting rationale beside the owning code or existing project docs.

## Testing plan

Verify source-list filters and pagination survive successful and failed actions, including other VPS table actions identified by the architect. Use repository checks and independent review; select bounded checks from the accepted brief.
