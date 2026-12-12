# Mandatory review packet: Netcraft XARF parser

## Requested outcome and acceptance criteria

Recognize Netcraft extortion-mail reports under `tmp/netcraft-emails/` and the
additional extortion and harmful-content reports under
`tmp/netcraft-emails-2/`. Create an incident for the historical owner of each
reported source IP. Accept disclosed XARF v1 `Content` reports with any bounded,
display-safe, nonempty report type and a valid absolute HTTP or HTTPS source
URL, including reports without evidence samples. Treat repeated reports for the
same Netcraft case as processed without creating or sending another incident.
Reject malformed, untrusted, undisclosed, unrelated, or unsupported reports.

## Initiative and repository

- Slug: `2026-09-10-netcraft-abuse-reports`
- Plan: `work/2026-09-10-netcraft-abuse-reports/plan.md`
- State: `work/2026-09-10-netcraft-abuse-reports/state.md`
- Repository: `vpsfree-cz-configuration`
- Worktree:
  `worktrees/2026-09-10-netcraft-abuse-reports/vpsfree-cz-configuration`
- Base: `7481618dacab04bfd5b09bc730c373c2d2bf14d7`
  (`origin/master`)
- Head: `e5458562a2a8cb12fe002be20b2d82e6a741f7ee`
- Commits:
  - `2212b85b177d36ac5957fde2cc4cf4c19fe77c16`
    `vpsadmin-config: parse Netcraft XARF reports`
  - `399c60fce43dfc85e192fd1c147fb1e99aa46690`
    `inputs: update vpsadminServices to c975544f`
  - `e5458562a2a8cb12fe002be20b2d82e6a741f7ee`
    `vpsadmin-config: parse Netcraft content reports`

Each hand-written implementation, its synthetic fixture, and its directly
supporting tests form one functional commit. Splitting tests or decoder changes
from the behavior they specify would make those commits incomplete without
providing an independently useful change. The generated `confctl` input update
is isolated between the functional commits as explicitly requested and retains
its generated message unchanged.

## Implementation

- The generic decoder now has explicit legacy XARF v1 and v3 paths. V1 accepts
  the official plural `Samples` form; the observed nonstandard singular
  `Sample` remains restricted to v3 compatibility. Reporter email, case ID,
  and notes are normalized only for v1, preserving the deployed v3 result.
- Provider selection couples protocol version and classification before the
  sender policy is applied. Default Netcraft acceptance correlates the dynamic
  RT originator with the JSON reporter domain, reporter email, and bounded
  case ID. It accepts disclosed v1 `Activity` / `Spam` /
  `Extortion Mail Server` reports and disclosed v1 `Content` reports with a
  safe report type and source URL. Abusix remains restricted to its existing v3
  and v4 policies. The `CHECK_SENDER=0` override skips identity checks only.
- The v1 decoder normalizes `SourceUrl`; v3 and v4 reports keep that internal
  field nil. Content URLs are limited to 4096 bytes and must parse as absolute
  HTTP or HTTPS URLs with a host and no userinfo or control characters. Content
  types are limited to 64 display-safe characters so they can be included in
  the stable incident subject.
- Netcraft extortion evidence remains mandatory and entirely textual. Content
  evidence is optional, but when present every item must be nonempty and
  textual; mixed binary and textual reports remain manual. The fully rendered
  incident is checked against the deployed `varchar(255)`, `TEXT`, and
  `utf8mb3` constraints before persistence.
- Historical assignment lookup uses the JSON event time. Member-facing text
  contains a stable subject, source IP, UTC timestamp, case ID, report type and
  URL for content incidents, report notes, and any decoded evidence; it
  excludes reporter contact and RT delivery metadata. Netcraft `FirstSeen` is
  intentionally ignored in favor of `Report.Date` for ownership and dedup.
- Sequential reminders are suppressed by querying the same user, VPS, IP
  assignment, stable subject, and detection timestamp before saving. The
  dispatcher marks validated Netcraft messages and confirmed duplicates as
  processed, while invalid or unsupported Netcraft messages remain
  unidentified. Canonical Abusix dispatch behavior is unchanged.

## Boundaries and decisions

- Only `vpsfree-cz-configuration` changes directly. The parser has no database,
  public API, generated-client, or protocol change. The requested generated
  channel commit updates the pinned vpsAdmin revision from `1acc1955` to
  `c975544f`; that upstream range includes an additive
  `user_payments.created_at` index, optional `created_from` and `created_to`
  inputs, and new creation-time cursor semantics for `UserPayment.from_id`.
- Existing Abusix v3/v4 policy and all other abuse parsers must remain
  unchanged.
- Versions 2 and unknown legacy XARF versions, non-extortion `Activity`
  subtypes, content reports without safe types and URLs, reports containing
  binary evidence, and reports with `Disclosure: false` remain manual.
- The original production messages are local evidence only and are not
  committed or exposed through the portal.
- A database external-report-ID field and uniqueness constraint were rejected
  as disproportionate cross-repository scope. Concurrent identical deliveries
  remain a residual race; the supplied initial/reminder sequence is handled.
- Persistence and notification-chain creation are separate in the existing
  vpsAdmin incident-report pipeline. This initiative does not introduce a
  cross-project transaction redesign for a pre-existing architectural gap.
  If a process fails after saving an incident but before queuing its send
  chain, an operator must first confirm that no member-mail transaction exists,
  then re-fire `TransactionChains::IncidentReport::Send` for a result containing
  that incident. This residual risk is explicitly accepted for the bounded
  parser change.
- Deployment must retain the existing trust boundary in which RT supplies the
  originator header from the actual message sender. The configuration cannot
  independently prove Netcraft DKIM or DMARC authentication.
- No merge, deployment, or archival is authorized by this implementation turn.

## Ownership, consumers, and compatibility

The parser is owned by `configs/vpsadmin/api/abuse_notice_parser`. The
`configs/vpsadmin/api` directory is installed as both the vpsAdmin API and
supervisor configuration by `cluster/cz.vpsfree/vpsadmin/common/api.nix`, with
`int.api1` and `int.api2` as the runtime parser consumers. The `vpsadminServices`
flake input is shared by the 11 configurations under
`cluster/cz.vpsfree/vpsadmin/`, all of which are build consumers of the channel
pin and are included in final validation.

API instances can be updated independently. Old configurations leave these
messages for manual handling; new configurations process them. Rollback stops
new automatic Netcraft processing without changing existing incident rows.

The channel update has a separate operational boundary. Automatic database
setup is disabled on the API nodes, so operators must run the additive payment
index migration explicitly. The new API query remains correct before the index
but may be slower; old code tolerates the index, and rolling back the migration
only drops it. HAProxy balances both API nodes, so a mixed-version window can
alternate old ID-threshold and new creation-time cursor semantics, while new
period filters can reach an old backend that does not expose them. Coordinate
the API-node update or keep affected payment-pagination clients off the mixed
pool until both nodes are current. Schema rollback is safe, but clients must
return to the old cursor contract.

## Quick verification

- Existing parser-only head before this extension: full RSpec 65 examples, no
  failures; full RuboCop 34 files, no offenses.
- Current focused RSpec after final review remediation: 75 examples, no
  failures.
- Current focused RuboCop: 5 files, no offenses.
- Current full RSpec: 87 examples, no failures.
- Current full RuboCop: 34 files, no offenses.
- Real-message dry run with synthetic assignments: the five additional
  messages were all processed; the first four produced subjects for Phishing,
  Extortion Mail Server, Malware, and Extortion Mail Server respectively; the
  fifth repeated the fourth case and produced no incident.
- Overcommit pre-commit hooks passed. The commit-message hook warned about its
  preferred 72-column width; every line remains within the repository's
  required 80-column maximum.
- `confctl build --yes 'cz.vpsfree/vpsadmin/*'` built all 11 channel consumers
  successfully as generation `2026-09-10--16-29-24`.

## Current review target

The fresh four-lane review covered the complete series through `b467be88`, with
emphasis on the new `Content` boundary and the intervening channel pin. The
earlier four-lane review described below remains relevant to the shared v1
provider, identity, persistence, disposition, and deduplication behavior. The
content extension materially expands automatic member notifications and
therefore required a fresh high-risk review in all four lanes.

The review found no Blocking issues. Important findings were remediated in the
amended content commit `96710339`: evidence presence is distinguished from
truthiness, every decoded JSON string must have valid encoding, decoder errors
retain an identified XARF version for explicit disposition, malformed v1 under
the Abusix originator remains manual while legacy unclassifiable Abusix mail
retains its prior disposition, content types reject Unicode-only or
separator-edged values, and URLs require a valid hostname or IP plus a port in
the TCP range. Dispatcher regressions cover invalid Unicode, malformed content
evidence, unsafe URLs, and malformed cross-provider v1 input. The plan and this
packet now record the channel pin's payment migration, API pagination contract,
mixed-node behavior, explicit migration step, and rollback properties.

Because version-aware decoder errors introduced a new internal disposition
design, the architecture lane reran on `96710339`. It found that pre-decoder
oversized Abusix mail had lost its legacy disposition and that hostname
splitting hid extra terminal dots. Final amended commit `e5458562` initializes
the explicit legacy disposition before pre-decoder exits, overrides it for
identified v1 reports and errors, preserves empty hostname labels during
validation, and adds direct error-version plus oversized-Abusix regressions.
These last changes are narrow corrections requested by the rerun and do not
introduce another design, so the workflow does not require a further rerun.
The report-kind recomputation advisory is accepted for the current two kinds;
an explicit kind object should be introduced if a third Netcraft classification
is supported.

## Initial review and remediation

The initial four-lane review covered commit `7ef0bcd4` with
`gpt-5.6-sol` at `xhigh` effort.

- General and architecture found that provider trust was independent of the
  version policy. Provider selection is now performed once and cross-provider
  v1, v3, and v4 combinations are covered.
- General, architecture, and risk found unbounded persistence values. Netcraft
  case IDs are limited to 32 digits, and final subject/text size and database
  character compatibility are validated in non-dry-run regression tests.
- General and risk found a v3 compatibility regression. New v1 reporter fields
  are now version-specific, with a regression test for formerly ignored v3
  metadata and absent reporter email.
- Scope found that rejected Netcraft reports and duplicate reminders shared the
  same dispatcher result. The parser now exposes its processed disposition;
  dispatcher tests cover valid, duplicate, malformed, and identity-mismatched
  Netcraft messages plus legacy malformed Abusix handling.
- Risk and scope found incomplete Netcraft evidence handling. Netcraft now
  requires every evidence item to be supported and nonempty.
- Advisory findings about the stable subject key and the pre-existing
  `CHECK_SENDER` policy duplication are documented. The stable key is protected
  by a literal compatibility test; changing the broader dispatcher interface
  is outside this initiative.

The four affected lanes reviewed amended commit `792f273c` again. General and
risk reported no Blocking or Important findings. Architecture's Important
finding about the opt-in `processed?` hook is accepted as a deliberate local
compatibility extension: changing the parser result contract in the pinned
vpsAdmin owner would add a second repository and affect every parser. Existing
parsers keep the default processed disposition, while the XARF JSON parser is
covered at the dispatcher boundary. A provider-policy object is deferred until
a third provider makes the current two explicit branches insufficient.

Scope found one remaining v1 cross-provider disposition edge. Commit
`2212b85b` resets the legacy Abusix default as soon as a v1 report is decoded,
so a Netcraft payload under the Abusix originator remains unidentified. This
narrow remediation has focused dispatcher coverage and did not introduce a new
design, so the review lane was not rerun again. Malformed XARF received under
`CHECK_SENDER=0` from a noncanonical originator now fails manual; this is an
intentional safer consequence of making the override skip identity checks only.

The storage tests exercise parser guards against a test double rather than a
real MySQL boundary. All current vpsAdmin pins were inspected and agree on
`varchar(255)`, `TEXT`, and `utf8mb3`; schema drift remains an advisory test
gap.

## Review classification

Risk: high. The change validates untrusted mail and controls whether vpsAdmin
automatically creates and sends a member incident notification. Review all four
required lanes at reasoning effort `xhigh`: general, architecture and
repetition, scope and proportionality, and risk and compatibility.
