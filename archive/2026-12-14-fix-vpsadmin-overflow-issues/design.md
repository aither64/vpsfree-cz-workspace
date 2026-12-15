# PHP WebUI overflow proposal and OOM notification formatting

**Approved scope.** Implement the [separate transaction card](transaction-sidebar-roomier-preview.png)
in the PHP WebUI on top of the OOM formatting commit. The incident detail
change remains a proposal.

I inspected both inputs in place and used synthetic data
for the rendering check. A local Git comparison of vpsAdmin
`4e5027d1a0b7606bfa1e1e943f0e310d60fa3dd2` with
`origin/master` at `a2c7a56fdefe35cee716f757d49258659380b62d` showed
identical WebUI, API, mail command and browser test sources. I also inspected
the local `origin/master` snapshots of
`vpsfree-mail-templates` (upstream `vpsfree-notification-templates`)
`fae2038d6dedfb94ebfe22bbc31fc483eca1d640` and `vpsfree-kb-contracts`
`80dcb9796fe94d11136646cc951420aba860178b`. No fetch or live access was needed.

## What causes the two overflows

- The screen styles load in order in `webui/template/template.html:48–52`.
  `webui/public/template/css/main.css:30–32,142–182,268–278` sets a 1150 px
  shell and a 300 px sidebar. The later `theme.css:92–105` gives the cards
  border-box sizing and visible overflow in both themes. Borders and padding
  leave **278 px** inside the sidebar and **808 px** for content inside the
  838 px main card. Restoring hidden overflow would clip links and icons.
- `#aside table` already has 100% width. Automatic table sizing can exceed it
  when the minimum widths of the ID, longest object and action words, percentage,
  icon and 70 px of horizontal padding add up. The full transaction list is a
  separate table. The sidebar template at `webui/template/template.html:273–298`
  and initial renderer at `webui/lib/xtemplate.lib.php:1205–1253` share the
  same five cell positions with `webui/public/js/transaction-chains.js:105–153`.
  The updater replaces cells four and five and inserts new rows. PHP uses a
  nonbreaking space before the percent sign and JS uses an ordinary space.
- `webui/forms/incidents.forms.php:224–232,280–308` reads IncidentReport Show
  and puts `h($inc->text)` inside `<pre><code>` in a two-column table.
  The browser preserves each line without wrapping, including lines with
  spaces. The generic 750 px cell limit plus label column, padding and borders
  can exceed 808 px. A cell scrollbar cannot make the table fit. The report
  body is plain text. Its existing escaping is in `webui/lib/functions.lib.php:1562–1569`.

## What the email path establishes

1. The example is an ordinary first-party `oomd` restart. The node event
   handler in `api/lib/vpsadmin/supervisor/node/vps_events.rb:21–31` calls
   `oomd_event_message` in `api/lib/vpsadmin/api/incident_reports.rb:48–67`.
   It selects the owner's language
   with English fallback. The restart and stop strings in
   `api/lib/vpsadmin/api/locales/cs.yml:2852–2864` and `en.yml:2849–2863`
   are quoted YAML. Interior source lines fold to spaces. The result is one
   paragraph with a final newline, also asserted in
   `api/spec/supervisor/node/vps_events_spec.rb:120–160`.
2. `api/models/incident_escalation.rb:99–112,370–382` saves the localized
   subject and text before queuing ordinary mail. The PHP page reads that
   saved value via `api/lib/vpsadmin/api/resources/incident_report.rb:10–31,105–130`.
   Incoming mail can supply different text through the configured handler
   (`api/lib/vpsadmin/api/incident_reports.rb:70–96,130–146`). Manual creation
   also accepts text. There is no common line-length guarantee.
3. Ordinary delivery goes through `api/models/transaction_chains/incident_report/`
   `new.rb:10–19` and `send.rb:13–27`. It passes the saved incident into
   `vps_incident_report`, separate from policy warning and shutdown mail.
   The site templates under `templates/vps_incident_report/email/` interpolate
   `@incident.text` directly in both languages (`*.text.erb:23`). The HTML
   variants escape it inside a preformatted block with `pre-wrap` and
   `word-break:break-word` (`*.html.erb:22`). Built-in English under
   `api/notification_templates/templates/vps_incident_report/email/` does
   the same at lines 15 and 18 respectively.
4. `api/models/mail_template.rb:86–113,195–206` resolves the translation
   and stores the ERB results (`mail_template_translation.rb:12–23,34–39`).
   `api/models/transactions/mail/send.rb:21–23` and
   `libnodectld/lib/nodectld/commands/mail/send.rb:20–40` pass the bodies to
   the Mail library. There is no application-level paragraph wrapping here.
   MIME transfer line breaks and mail-client display wrapping are separate
   from line breaks in the decoded message.

**Checked in memory.** Ruby 3.4.13, Psych 5.2.2 and ERB with trim mode `-`
loaded the locale and template blobs at the revisions above. With VPS 42
and `demo.example.test`, Czech restart/stop bodies had 139/134 characters
on one line, English 149/147. All nine combinations of the three variants
(site Czech, site English, built-in English) and three bodies (restart, stop,
synthetic forward) preserved the body in plain text and escaped it in HTML.
The forward included quotes, a blank line, indentation, a tab, markup-like
text and a 331-character URL. This checks template output only. Without the
original message, the deployed translation, wire encoding and recipient's
display remain unknown.

## OOM line break release brief

**Ready for lead allocation.** After the sidebar fixture owner hands off
the worktree and exclusive index and commit window, one API implementer
owns the four files below in a new follow-up commit. Keep published
`ddb86ad80eb918b5e46504646a5791b3a5222912` in history. Its three-line
version is superseded by the user's two-line choice. No template,
configuration or WebUI edits.

- In `api/lib/vpsadmin/api/locales/{cs,en}.yml`, change only the two
  `vpsadmin.incident_reports.oomd.{restart,stop}.text` values per language.
  Keep literal YAML (`|`) with exactly one interior LF and one final LF.
  The lead approved `přetěžoval\nsdílené systémové prostředky` in Czech
  and `shared system resources\nand reduced` in English for both actions.
  Restore a single space at each removed break. Preserve all words, punctuation,
  subjects, `%{vps_id}`, `%{hostname}` and every other key exactly.
  New automatic reports store the split text. Existing plain and escaped HTML
  templates carry it through. Leave forwarded, API, manual and nodectl input,
  policy notices, prior reports, retries and MailLog records untouched.
- Update the exact English fallback expectation in
  `api/spec/lib/vpsadmin/api/incident_reports_spec.rb:33–45` and the four
  exact localized expectations in `api/spec/supervisor/node/vps_events_spec.rb:120–170`.
  Assert the interior and final LF exactly in stored text, plain mail and
  escaped HTML. Retain the literal hostname, locale restoration, policy
  outcome, recipient and deduplication assertions.

**Selector compatibility.** `api/models/incident_report.rb:58–60,107–112`
and `api/models/incident_escalation.rb:70–89,170–188,219–223` pass the
frozen text to eligible creation-time selectors and exclude the report
from their saved context. The checked site rule in `vpsfree-cz-configuration`
`5241d35281dabe0314a8dd66c43a4d23f85e3094`,
`configs/vpsadmin/api/incident_escalation.rb:7–10`, tests only the codename,
node event kind, source key, matching node and restart/stop action. The
documented rule in `docs/incident-escalation.md:16–28` and fixtures in
`tests/configs/vpsadmin/api/incident_escalation.rb:1–23` and
`api/spec/support/incident_policy_helpers.rb:6–36` agree. Other examples
match unrelated abuse categories, mailbox presence or fixture evidence.
No shipped or documented selector depends on this OOM whitespace. Custom
selectors matching exact prose across changed whitespace could differ on future
reports. Historical membership and event deduplication are unaffected.

**Verification and recovery.** In `nix develop .#api`, run
`bundle exec rake vpsadmin:i18n:update` then `bundle exec rake vpsadmin:i18n:health`.
The catalog serializes through `YAML.dump` (`api/lib/vpsadmin/api/i18n/catalog.rb:233–256,641–643`).
Check parsed values after normalization. Each must have two nonempty lines
and one final LF. Replacing only the interior LF with a space must recover
the original single paragraph at `a2c7a56f` byte for byte. Compare all
other keys to `ddb86ad8`. Check the diff, run RuboCop on the two
specs and run `bundle exec rspec` on those files and
`spec/models/transaction_chains/incident_report/send_spec.rb` in the API shell.
Check both site languages and built-in English with synthetic data, with and
without policy details, and confirm a forwarded multiline body is unchanged.
`spec/models/mail_templates_spec.rb` supports a local site template directory
via `VPSADMIN_SPEC_MAIL_TEMPLATES`. No live mail or new test infrastructure.
Return base/head, changed files, check results, decoded line boundaries and
the contract and migration conclusion.

Only generated message whitespace changes. There are no API declaration,
client generation, schema, policy, protocol, KB or navigation changes.
Ship the catalog with the normal vpsAdmin producer package. Existing and
updated supervisors can coexist and generate the previous or new line layout.
Restoring the prior producer affects future reports only. No data rewrite,
reclassification, template reconciliation or resend is required.

## Transaction sidebar release brief

**Ready for lead allocation to implementer0.** One owner for the following
WebUI source, gettext output and regressions in the registered `vpsadmin`
worktree at `ddb86ad80eb918b5e46504646a5791b3a5222912`. Preserve the OOM
commit. No incident detail, full transaction list, API or configuration edits.

- In `webui/template/template.html:250–304` and `webui/lib/xtemplate.lib.php:456–484,634–657,1205–1285`,
  keep one optional transparent `#aside` column. Preserve block paths, order,
  repeated menus, fragments, Help and its edit link, `#transactions` and
  localized admin HTML (Support in the preview). Give Help, the log and
  configured content their own surfaces. Scope the whole log card to
  `#transactions` so hiding it leaves no shell. Keep the first menu heading
  directly under `#aside` and visually join it to the padded menu and fragment
  body. Keep console status, password and rescue controls together at their
  existing inset (`pages/page_console.php:194–230`), context switch and dynamic
  tips. Preserve raw fragment HTML, forms, doc IDs, visibility and collapse
  behavior. No empty panels for whitespace, hidden tips or empty status mounts.
  Keep image-only content, dynamic mounts and the empty log table. Preserve
  layouts without transactions and omit the aside when all producers are absent.
- Use three `th` in the template and three `td` per row in both PHP and
  `webui/public/js/transaction-chains.js:105–155`.
  Keep the linked numeric chain ID, then `.transaction-concerns` above
  `.transaction-action`, then `.transaction-percent` beside `.transaction-icon`.
  Retain `?page=transactions&chain=…`, all concern links, both transform IDs and
  arrow, unlinked IDs and fallbacks (`lib/functions.lib.php:1204–1287` and
  JS lines 30–103). Escape action text with `h()` and JS `.text()`. Retain
  API translations. Keep row state classes and both `data-transaction-chain-*`
  attributes. Replace positional writes with named percent and icon updates
  on progress or state change. Preserve rounding, an unbroken percent, pending
  theme pair, success and failure icons, last-ten ordering, fades, empty-list
  behavior, authenticated 1 s then 3 s polling and logout timer cancellation.
- Lead-approved headers are literal `#ID`, new `_('Transaction')` / `Transakce`
  and existing `_('Progress')` / `Postup`. Retain the localized last-ten heading.
  Regenerate `webui/lang/locale/vpsAdmin.pot` and `cs_CZ.utf8/LC_MESSAGES/vpsAdmin.{po,mo}`.
- In `webui/public/template/css/{main,theme}.css` retain the 1150/838/300 px
  geometry and 12 px gap. Use stock surfaces, 1 px borders, 8 px radii, 10 px
  gaps and 10 px ordinary insets. Log heading padding is 12px 25px 12px 10px
  with the arrow inset 10 px. The fixed 100% table spans 298 px without a
  gutter, margin or vertical rules. Keep horizontal separators, 12.8 px text,
  3px 7px cell padding, muted readable action, left alignment except right
  progress, widths 8.3ch / remaining / 7.9ch, 5 px icon gap and 16 px icon.
  Wrap long IDs and words anywhere. At card content widths up to 260 px use
  5.25ch, visible % with the localized accessible name and stack number above
  icon. Preserve light, dark, auto, hover, reduced motion and print hiding.
  Keep non-log cells' existing effective styles despite the broad `th, td`
  rule at lines 270–272. Preserve responsive Overview/History sidebar order,
  auto width and outer spacing (`admin-incidents.css:35–37`). No viewport change.

**Delivery and recovery.** Ship or restore PHP, JS, CSS and catalogs together.
No persisted state, migration, client, protocol or deployment ordering change.
`public/config.js.php:4,62–70` starts a session and includes the updater.
`nixos/modules/vpsadmin/webui.nix:38–53,264–280,303–330` uses FastCGI without
a cache or session limiter override. Rely on PHP's default nocache and the
coherent package. No cache key or global policy change. At poll time skip
a legacy five-column table in the new updater. An old script served during
a switch can still miss updates or insert old rows. Reload after the switch.

**Checks and evidence.** In `nix develop .#webui` use the prepared dependencies,
`lang/scripts/locales-update`, finish the Czech entry and regenerate, then
`lang/scripts/locales-update --check`, `php -l` on touched PHP and `composer test`.
Update `webui/tests/Regression/TemplateLayoutTest.php:67–150` for all producers,
empty and combined cases, three cells, escaping and state icons. Run
`node --check` on changed JS/CJS, `git diff --check` and feed changed paths
to `ruby tools/select_ci_tests.rb` (shared inputs select all mocks).

Extend `tests/playwright/webui/specs/{transactions,theme}.spec.cjs`. As needed,
adjust `vps-user-ops`, `users-self-service` or `misc-pages` assertions for
card geometry and `tests/playwright/webui/lib/mock/scenarios/transactions.cjs`
for synthetic log rows only. Move padding assertions
to the actual cards. Preserve strict requests and script IDs. After independent
review use `./test-runner.sh test 'webui#transactions'` and the same command
for `webui#theme`, `webui#vps-user-ops`, `webui#misc-pages` and
`webui#users-self-service` or their selected CI results. Check initial,
inserted and updated rows including unchanged-progress failure, transformation,
literal markup-like labels, eight-digit and extreme IDs, long tokens, 100 %,
both languages, themes, no JS and print. Compare the preview at 300 and 240 px
(table edges within 1 px, no cell scroll, clipping or overlap) and ordinary
narrow viewport against the fixed shell. Check responsive admin spacing.
Return exact base/head, files, history and migration conclusion, commands,
results, measured geometry and gaps.

**KB and console.** At the KB revision above, the ten-chain, progress and ID
claims in `contract/kb-navigation-inventory.yml:974–982` still apply. No new
route, landmark or transaction capture. Navigation masks the aside
(`lib/capture-session.cjs:190–196`). The bilingual `rescue-mode/vps-console-boot`
capture hides tips and the log and uses `#aside > h3` and the table containing
`#aside #boot-button` (`scenarios/console.cjs:28–41`). Check that arrangement
in the console regression. Compare visible controls and crop independently
of implementation release. Flag any actual capture impact to the lead for
the KB workflow. No pin, page or media change planned.

## Incident detail proposal only

- In `webui/forms/incidents.forms.php`, give only the first detail table an
  ID through `table_out('incident-report-detail')`, following
  `webui/forms/node.forms.php:411–414` and `webui/lib/xtemplate.lib.php:833–845`.
  Keep the existing escaped pre/code markup. In `main.css`, constrain this
  table to `max-width: 100%` with automatic layout, apply
  `overflow-wrap: anywhere` to its value cells and `white-space: pre-wrap`
  to its `pre`. This preserves quotes, literal line breaks and indentation,
  while reducing the minimum width of long tokens. Keep the label column
  readable. For forwarded subjects with long tokens, scope the same wrapping
  to a span around the escaped subject in the detail heading. Preserve
  existing links and literal URL text. No linkification, inserted breaks,
  ellipses, clipping, global `pre`/table rules or viewport changes.

If released separately, run PHP lint, Composer tests and the packaged
`webui#support-pages` and `webui#incident-escalation` tests. Extend
`support-pages.spec.cjs:77–142` and its scenario for admin and member views,
ordinary text, long Czech prose, URL, token, subject, quoted logs, tabs,
blank lines and literal markup. Compare `code.textContent` exactly after HTML
newline normalization. Check no new markup or links, preserved adjacent links
and policy tables, visible wrapping and no clipping or added overflow in
either language or theme at desktop and narrow widths. Use the geometry
pattern in `admin-cluster.spec.cjs:63–82` with 1 px tolerance. Existing
incident navigation (`contract/navigation.yml:628–638`) stays unchanged.
Ship or restore PHP and CSS together. No data rewrite or mail change.
