# Keep the transaction log and incident reports within the PHP WebUI layout

## Goal

Implement the approved transaction sidebar card and the line breaks in
automatic memory-pressure reports. Keep the incident-detail overflow fix at
proposal scope and both attached screenshots outside version control.

## Affected repositories

- `vpsadmin` owns both WebUI fixes. Its API locales also own the generated
  memory-pressure report prose if line breaks in that prose are desired.
- The site mail templates and KB contracts are reference sources for this
  proposal. The existing incident mail templates carry the report body through,
  and the affected layout has no matching KB capture.
- `vpsfree-cz-configuration` owns the requested downstream channel update.

## Approach

Give the transaction sidebar its own full-width card. The three-column
layout keeps the transaction ID linked, stacks the action beneath the object,
and shows percentage and status together. Use the same row structure in PHP
and in the live updater.

Scope the incident detail styles to its table. Keep the escaped preformatted
body and make it soft-wrap existing lines and long tokens inside the content
column. Preserve newlines and indentation in forwarded mail and logs.

See the [design and verification brief](design.md) for source evidence, column
sizing and acceptance criteria.

## Decisions

The WebUI proposal remains the basis for implementation. The user requested
an offline screenshot of the transaction sidebar to evaluate the layout.
The [before/after preview](transaction-sidebar-preview.png) uses synthetic
rows and the stock dark-theme assets. The user found that layout cramped
and asked to see the transaction log as its own full-width sidebar card.
The [separate-card preview](transaction-sidebar-roomier-preview.png) removes
the side gutters around transaction rows, keeps normal spacing in Help and
Support, and groups each row into ID, transaction details and progress.
The user approved this layout for implementation. The incident-detail layout
remains at proposal scope.
Capture the full PHP Transaction chains page with the implemented sidebar
and synthetic data. Keep the screenshot outside version control.

The user explicitly approved merging the reviewed and verified `vpsadmin`
branch into `master`. Update the downstream `vpsadmin` channel through
confctl after confirming the exact integrated revision. The user also
clarified that the published channel update should be integrated into
`vpsfree-cz-configuration/master`.

The user also requested line breaks in the generated Czech and English OOM
restart and stop text so new notifications are easier to read in plain text.
The user found the three-line result too short. Keep one interior break so
each message uses two lines, and verify generated and forwarded mail using
synthetic data.

## Compatibility and deployment

Ship the sidebar PHP, JavaScript, CSS and catalogs together through the usual
WebUI package. Rolling back that package restores the earlier layout without
a data migration. The separate incident-detail proposal uses the existing API
and database for both old and new reports.

## Documentation

This session brief is for WebUI and API maintainers. Current member-facing
instructions and captures need no edits for the proposed layout corrections.

## Testing plan

Use synthetic transactions and reports in the existing browser suites. Compare
table edges with the inner card bounds in both themes and languages, check that
live transaction updates retain links and icons, and verify that long forwarded
text wraps while its characters and whitespace survive. Check the decoded
plain-text and escaped HTML mail if generated prose is reformatted.
