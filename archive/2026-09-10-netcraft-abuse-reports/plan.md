# 2026-09-10-netcraft-abuse-reports

## Goal

Recognize Netcraft extortion-mail and harmful-content abuse reports received
through the abuse RT queue and create one incident report for the member who
held the source IP at the reported event time. Repeated Netcraft reminders for
the same case must be processed without creating another incident or member
notification. Update the configuration's `vpsadmin` channel before integration.

## Affected repositories

- `vpsfree-cz-configuration`: extend the deployed JSON XARF decoder, provider
  policy, incident renderer, and parser specifications.

## Approach

1. Extend the existing generic JSON XARF decoder with an explicit adapter for
   the official legacy XARF version 1 shape used by Netcraft. Keep versions 1,
   3, and 4 as explicit adapters so unsupported versions continue to fail
   closed.
2. Normalize the version 1 reporter email, reporter case ID, reporter notes,
   disclosure flag, source IP, event timestamp, classification, source URL,
   and plural evidence samples. Normalize `SourceUrl` only for version 1 and
   preserve the existing strict IP, timestamp, Base64, JSON size, and
   decoded-evidence size validation.
3. Keep wire-format decoding separate from automatic-forwarding policy. Add a
   Netcraft provider policy alongside the existing Abusix policy. By default,
   require an RT originator of the form
   `takedown-response+<case-id>@netcraft.com`, matching reporter email and
   domain in the JSON, a matching reporter case ID, and `Disclosure: true`.
   Accept the observed `Activity` / `Spam` / `Extortion Mail Server`
   classification, plus `Content` reports with a bounded, display-safe,
   nonempty report type and an absolute HTTP or HTTPS source URL.
4. Preserve the existing `CHECK_SENDER=0` operational override for sender
   identity checks without bypassing format, classification, evidence, IP, or
   timestamp validation.
5. Resolve the historical IP assignment using `Report.Date`, including when a
   content report also contains a later `FirstSeen` timestamp. Render a stable
   subject and concise English incident text containing the source, UTC event
   time, Netcraft case ID, report type, reported URL where applicable, reporter
   notes, and decoded textual evidence. Do not fetch the reported URL or
   forward delivery headers or reporter contact metadata.
6. Require every Netcraft evidence item that is present to use a supported
   textual content type and contain nonempty rendered text. Keep evidence
   mandatory for extortion-mail reports, but allow content reports without
   samples because Netcraft's content reports identify the material by URL.
   Validate the complete incident against the deployed subject, text, and
   database-character constraints so rejected reports remain available for
   manual handling instead of failing at persistence time.
7. Suppress repeated reminders by looking up an existing incident with the
   same user, VPS, IP assignment, stable subject, and detection timestamp.
   Return no incident for a duplicate while allowing the dispatcher to mark
   the incoming message as processed.
8. Let the XARF JSON parser override the dispatcher's processed disposition.
   Valid reports and confirmed reminders are processed; invalid and unsupported
   Netcraft reports remain unidentified. Keep the hook local because the pinned
   vpsAdmin base parser has no such result contract.
9. Base committed tests on synthetic, redacted MIME fixtures. Use the supplied
   messages under `tmp/netcraft-emails/` and `tmp/netcraft-emails-2/` only for
   local dry-run verification.
10. Update `vpsadminServices` through
    `confctl inputs channel update --commit vpsadmin`, keep the generated input
    commit separate from the parser implementation, and build every
    `cz.vpsfree/vpsadmin/*` consumer before integration.

Rejected alternatives:

- A Netcraft-specific prose parser would ignore the structured XARF attachment
  and duplicate the existing generic decoder.
- Accepting every XARF version would expand automatic member notification
  beyond the observed and reviewed wire formats. Netcraft `Content` report
  types are intentionally accepted as a class because their bounded type and
  URL are descriptive fields, while provider identity and disclosure remain
  strictly correlated.
- Adding an external-report-ID database column would require a cross-repository
  migration for a duplicate pattern that can be identified from existing
  incident fields.

## Compatibility and deployment

- The parser itself requires no database, persisted-state, public API,
  generated-client, or protocol changes. The separately requested
  `vpsadminServices` pin does include an additive `user_payments.created_at`
  index, new optional `created_from` and `created_to` API inputs, and a change
  in `UserPayment.from_id` from an ID threshold to a creation-time cursor.
- Existing Abusix XARF v3/v4 behavior and all other abuse parsers remain
  unchanged under the normal sender policy. With `CHECK_SENDER=0`, a malformed
  message from a noncanonical originator now fails manual instead of being
  marked processed; valid override reports remain supported.
- API instances can be updated independently. Old configurations leave
  Netcraft reports for manual handling; updated configurations create
  incidents and suppress later identical reminders.
- Rollback is safe. Existing incident rows remain readable and later Netcraft
  messages return to manual handling.
- The existing pipeline saves incidents before it creates their notification
  chain. Redesigning that transaction across vpsAdmin and all parsers is outside
  this initiative. If the process fails in that interval, verify that no member
  mail was queued and manually re-fire the send chain for the saved incident.
- The `vpsadminServices` update is a generated dependency-only commit. Confirm
  that the new revision retains the incident persistence and handler contracts
  used by the parser before building the complete consumer set.
- Automatic database setup is disabled on the API nodes, so the additive
  payment index requires an explicit migration. New API code is functionally
  usable before the index exists, though the affected global-history query may
  be slower; old API code tolerates the retained index, and the reversible
  migration removes only that index without converting data.
- Production balances requests across both API nodes. While their versions are
  mixed, payment pagination can cross old ID-threshold and new creation-time
  cursor semantics, and the new period filters are unavailable on an old node.
  Update the API nodes in a coordinated window, or keep affected pagination
  clients off the mixed pool until both nodes run the new revision. Rollback is
  schema-safe, but clients must return to the old pagination contract.
- The implementation, review, push, integration, deployment, and archival are
  separate gates. Do not merge, deploy, or archive without explicit user
  direction.

## Testing plan

- Add decoder coverage for a valid version 1 report, plural evidence, normalized
  reporter metadata, and rejected malformed or unsupported fields.
- Add parser coverage for valid Netcraft identity correlation, extortion and
  content classifications, arbitrary safe content types, historical assignment
  lookup, stable member-facing output, disclosure handling, invalid or unsafe
  URLs and report types, optional textual content evidence, unsupported binary
  evidence, and missing assignments.
- Add a duplicate-reminder test which seeds the first incident and verifies
  that a `Re:` message carrying the same JSON is processed without creating a
  second incident.
- Add dispatcher coverage proving that the recognized Netcraft message is
  routed by MIME content and that sender mismatches remain unidentified under
  the default sender policy.
- Run focused RSpec and RuboCop, then full RSpec and RuboCop. Dry-run all
  supplied messages chronologically with synthetic assignments and confirm
  that the five additional messages create four incidents, with the repeated
  extortion report suppressed as a duplicate.
- Commit all intended changes and run the mandatory high-risk change review
  with general, architecture, scope, and risk lanes at `xhigh` before the long
  configuration builds.
- Build all `cz.vpsfree/vpsadmin/*` channel consumers, then push the reviewed
  feature branch over SSH and inspect any GitHub Actions feedback for its exact
  head.
- After updating the `vpsadmin` channel, rerun RSpec and RuboCop and build
  `cz.vpsfree/vpsadmin/*` before the fast-forward integration.
