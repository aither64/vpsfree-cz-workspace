# Independent final review — reviewer0

Decision: one Important finding; no Blocking findings. The Important finding is
accepted by the lead and assigned for narrow remediation. This review covers the
original committed range, not subsequent worktree changes.

## Findings

1. **Important — preserve each image and non-image content inside links**
   (general lane). `portal/internal/web/static/app.js:632-646` and `:1858-1862`,
   commit `ba2ea85b461cb4978dd898f7ddca89980862f557`. Decoration adopts the entire
   closest anchor as one expansion trigger. Clicking text in a link containing
   text and an image opens the image instead of navigating. If the link contains
   multiple images, wrapping it for the first image makes the loop skip later
   images, so they lack their own Download/Open controls. The prepared browser
   test covers only an image-only anchor and a separate text link.

   Narrow acceptance: text within a mixed-content anchor keeps ordinary
   navigation; each image gets actions targeting its own original source and can
   expand without nested interactive elements; preserve the modified-click
   destination. Add focused mixed-content/multiple-image regressions. Use a
   localized correction, without a general link framework.

2. **Advisory — keep image identity in expansion accessible names** (general
   lane). `portal/internal/web/static/app.js:639`. Every trigger receives the
   explicit aria-label "Expand image", overriding the name supplied by image alt
   text. Including a non-empty alt preserves useful context for screen-reader
   users choosing among images. The img alt itself is retained and copied into
   the dialog. This is not a delivery gate.

## Identity and exact range

Reviewer verified current session from its bound tracking cwd; absent environment
markers were consistent with the trusted binding. Live roster matched reviewer0,
thread `01a261f8-5fcb-7853-b421-f1cfdbcacb8e`, review-purpose, ready, read_only,
saved `gpt-6.1-sol/xhigh`. Reviewer authored no implementation, used no nested
agents, changed no files and ran no build/browser test. Lead saved this report
because the retained reviewer role is read-only.

Repository: `worktrees/2026-12-10-chat-image-display/dev-workspace`.
Base: `eee5aab473ed08c86a7e6e27d9556b85da5ca816`.
Head: `ba2ea85b461cb4978dd898f7ddca89980862f557`.
Base is the sole parent and range merge base. Reviewer inspected the complete
single-commit series, full eight-file diff, local AGENTS.md, relevant renderer,
event/style/template code, synthetic browser fixture, tests and documentation.

## Lane conclusions

- General: core containment/dialog/actions and deterministic decoration are
  coherent aside from finding 1. Prepared browser coverage targets actual CSS
  geometry, original bytes/query preservation, keyboard/focus, member reset and
  rerender behavior.
- Architecture: one existing renderer, one native dialog and delegated listeners
  fit current controls. No backend-specific UI branch, new service, parallel
  renderer or speculative abstraction. Small repeated icon markup does not
  justify another abstraction.
- Scope: +276/-11 across eight files is proportionate; most growth is focused
  browser coverage and fixture support. Recorded milestones and the
  creation-to-commit interval show no unbounded subsystem expansion. Shared
  app.js cache bumps and corresponding assertions are necessary support.
- Risk/compatibility: no concrete new security-boundary defect found. Server
  Goldmark/Bluemonday rendering remains authoritative; pinned UGC policy validates
  both src and href with the same standard URL policy. DOM attribute assignment
  preserves source queries without creating HTML from untrusted URLs. New-tab
  controls use noopener noreferrer. No privileged fetch, sanitizer/CSP weakening,
  API/protocol/state change or new image endpoint. Selection/page resets and
  shared backend/member use fit the supported boundary. Browser reload/rollback
  requires no state conversion.

## History and documentation conclusions

The single focused commit directly introduces final behavior with inseparable
tests/cache identities. No obsolete unmerged approach, fixup series, transitional
compatibility path or redundant dependency/channel/pin/generated-update stream
remains. No repeated update streams. **No migrations**; no schema or state-format
changes, so no migration provenance or upgrade path is required.

No product-documentation change is needed for self-describing controls. README
links to docs/workspace-portal.md; existing file-preview and sanitized-rendering
contracts remain accurate. No documentation was moved or removed; no prerequisite,
compatibility/recovery instruction, old anchor or public contract was lost. Exact
revisions, temporary execution commands and prepared-versus-run evidence belong
in session review/state/design records. No new maintained upgrade/runbook needed.

## Limits and next step

Quick checks are reported passing in review.md; reviewer inspected their scope
without repeating them. Chromium/Firefox geometry, download, popup, focus and
narrow-viewport assertions are prepared coverage, not passing evidence yet.
After lead verifies narrow remediation/focused evidence under the direct-fix
rule, run the prepared monitored browser scenario. Re-review affected lanes only
for a new design or expanded reviewed boundary. Packaging/CI, publication and
live deployment remain unverified. No merge/deployment approval is supplied.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-chat-image-display/
