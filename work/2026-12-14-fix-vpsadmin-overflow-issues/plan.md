# Keep the transaction log and incident reports within the PHP WebUI layout

## Goal

Propose fixes for the transaction sidebar table and the incident detail table.
Determine where the long line in the automatic memory-pressure report comes
from. Keep both attached screenshots outside version control.

## Affected repositories

- `vpsadmin` owns both WebUI fixes. Its API locales also own the generated
  memory-pressure report prose if line breaks in that prose are desired.
- The site mail templates and KB contracts are reference sources for this
  proposal. The existing incident mail templates carry the report body through,
  and the affected layout has no matching KB capture.

## Approach

Fit the five sidebar columns inside the existing width using a scoped fixed
table layout and compact cell padding. Give the ID, percentage and status icon
adequate width and let object and action labels wrap.

Scope the incident detail styles to its table. Keep the escaped preformatted
body and make it soft-wrap existing lines and long tokens inside the content
column. Preserve newlines and indentation in forwarded mail and logs.

See the [design and verification brief](design.md) for source evidence, column
sizing and acceptance criteria.

## Decisions

The WebUI proposal remains the basis for implementation. The user requested
an offline screenshot of the transaction sidebar to evaluate the layout.

The user also requested line breaks in the generated Czech and English OOM
restart and stop text so new notifications are easier to read in plain text.
Apply the formatting to that generated prose and verify the resulting reports
and mail using synthetic data.

## Compatibility and deployment

The proposed WebUI changes apply to old and new reports with the same API and
database. Ship the PHP and CSS together through the usual WebUI package.
Rolling back that package restores the earlier layout without a data migration.

## Documentation

This session brief is for WebUI and API maintainers. Current member-facing
instructions and captures need no edits for the proposed layout corrections.

## Testing plan

Use synthetic transactions and reports in the existing browser suites. Compare
table edges with the inner card bounds in both themes and languages, check that
live transaction updates retain links and icons, and verify that long forwarded
text wraps while its characters and whitespace survive. Check the decoded
plain-text and escaped HTML mail if generated prose is reformatted.
