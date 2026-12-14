# PHP WebUI overflow proposal

**Recommendation.** Keep both fixes in `vpsadmin/webui`. Fit the five-column
transaction table to the existing sidebar and soft-wrap the escaped incident
body within the detail table. This also fixes existing records and forwards.
Leave stored text and outbound templates unchanged in this package.

Investigation only. I inspected both inputs in place and used synthetic data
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

The long plain-text line is real. It originates in first-party localized
prose, upstream of email. A separate readability improvement could add
intentional line breaks at phrase boundaries in **only** the four generated
restart/stop messages, using literal YAML with one final newline and checking
the normalized result. That changes future stored/API text, selector input
and both mail formats. Defer it unless that change is wanted. Never reflow all
reports, infer origin from a codename, split URLs or edit old reports or mail logs.

## Proposed implementation package

**Settled for lead consideration.** One future WebUI implementer (suggested
`implementer0`, subject to lead allocation) owns both changes, the shared
stylesheet, the two browser scripts and their existing fixtures. No other
package or original email is needed for the UI. Implementation awaits user
direction and lead release against a refreshed feature base.

- In `webui/public/template/css/main.css`, keep the existing 100% width and
  use `table-layout: fixed` on `#transactions table`. Reduce horizontal cell
  padding to about 3 px and use `overflow-wrap: anywhere` on the text cells
  and headers. Scope **both** sides of the selector as `#transactions th,
  #transactions td`. The current `#transactions th, td` also matches every
  other table's cells. Leave unrelated border, color and state rules alone.
  Use the first-row headers to budget space for eight-digit chain IDs,
  `100 %` on one line and the 16 px status image. Start with content widths
  of 9ch, 6ch and 16px respectively, test actual fonts, and let Object and
  Action share the rest. Allow exceptional longer IDs to wrap. Keep links,
  all five columns, ten rows, state icons, polling and the main list intact.
  Compare the sidebar rescue form and DNS tables at `main.css:183–186,307–322`.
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

## Acceptance and verification for implementation

- **Quick.** In the WebUI Nix shell run `php -l forms/incidents.forms.php`
  and `composer install && composer test`. Check the diff and changed CJS syntax.
  Keep the existing script IDs and strict request budgets. Use the existing
  CI selector for affected paths, including shared `webui/public/**`.
- **Browser after independent review.** Extend the packaged PHP Playwright
  tests in `tests/playwright/webui/specs/{transactions,support-pages}.spec.cjs`
  and data in `lib/mock/scenarios/{transactions,support-pages}.cjs` there.
  Run `./test-runner.sh test 'webui#transactions'` and the same command with
  `webui#support-pages`, `webui#incident-escalation` and `webui#theme` as
  applicable. Retain the selector's broader mock coverage in CI.
  - Check initial and refreshed rows in the updater case
    (`transactions.spec.cjs:166–225`), ordinary and long localized labels,
    linked and transformed objects, eight-digit and longer IDs, 100% and
    pending, failed and complete icons in light and dark.
  - Exercise member and admin detail (`support-pages.spec.cjs:77–142`),
    ordinary short text, a long Czech sentence, a long URL and unbroken
    token, a long subject, quoted logs, tabs, blank lines and literal `<tag> &`. Compare
    `code.textContent` exactly after HTML newline normalization, check that
    no markup or links appeared within it, and verify adjacent links and
    policy tables still work.
  - Use the geometry pattern in `admin-cluster.spec.cjs:63–82`. Check both
    table edges against the **inner** padded parent bounds and check table,
    cells and preformatted block for no horizontal scroll or clipping
    (1 px tolerance). Verify the long line occupies several visual lines.
    Compare English and Czech at desktop, 1150 px and a narrow viewport.
    On ordinary routes the 1150 px layout still applies
    (`webui/public/index.php:88`). Compare with a short fixture for no added
    document overflow. Also check the responsive sidebar at 360 px on admin
    Overview or History (`webui/forms/admin_incidents.forms.php:16–24`).
- **If source formatting is pursued separately**, check decoded CS/EN text
  and escaped HTML with ordinary and imported bodies, short and long hosts,
  and absent/present policies. Use the API shell and targeted RSpec files
  `spec/supervisor/node/vps_events_spec.rb`,
  `spec/models/transaction_chains/incident_report/send_spec.rb` and
  `spec/models/mail_templates_spec.rb`. The latter accepts
  `VPSADMIN_SPEC_MAIL_TEMPLATES` pointing to the site `templates/` directory.
  Validate the built-in fallback separately. No production mail is needed.
- **Evidence.** Supply exact base/head, files, history and migration conclusion,
  check commands/results, before/after geometry and synthetic examples with
  remaining limits. Browser and application suites have not run in this proposal.

## Compatibility, documentation and recovery

The UI package changes no API, generated clients, data, schema, translations,
mail, protocol, configuration or node behavior. Ship PHP and screen CSS
together through the normal WebUI package. Mixed or cached assets may retain
the old layout until refreshed. Restoring the previous package restores the
old presentation without data repair or resending mail.

KB review found unchanged incident navigation (`contract/navigation.yml:628–638`)
and transaction count, progress and ID links
(`contract/kb-navigation-inventory.yml:974–982`). No matching detail capture
was found in `captures.json`. The console sidebar capture hides transactions
(`scenarios/console.cjs:28–41`). No documented action, page claim, runtime
fixture or capture needs a change for these scoped styles. Leave KB pins and
product documentation unchanged.
