---
lifecycle: archived
---

# 2026-09-10-netcraft-abuse-reports

## Repositories

- `vpsfree-cz-configuration`
  - branch: `2026-09-10-netcraft-abuse-reports`
  - worktree:
    `worktrees/2026-09-10-netcraft-abuse-reports/vpsfree-cz-configuration`
  - temporary integration worktree:
    `worktrees/2026-09-10-netcraft-abuse-reports/merge/vpsfree-cz-configuration`
    (removed after integration)
  - current local head: `e5458562a2a8cb12fe002be20b2d82e6a741f7ee`
  - current remote feature head:
    `e5458562a2a8cb12fe002be20b2d82e6a741f7ee`
  - current remote default-branch head:
    `e5458562a2a8cb12fe002be20b2d82e6a741f7ee`
  - inspected base: `origin/master` at
    `7481618dacab04bfd5b09bc730c373c2d2bf14d7`

## Status

The parser extension and `vpsadmin` channel update are reviewed, validated,
fast-forwarded into remote `master`, and pushed. Nothing has been deployed or
archived.

## Commands run

- `dev-session current` from the workspace root (no pre-existing session)
- Read-only inspection of the current parser, decoder, specifications, and
  repository-local `AGENTS.md` from the canonical bare repository
- MIME and JSON inspection of both supplied Netcraft messages
- Semantic comparison of both JSON attachments
- Read-only inspection of the official legacy XARF version 1 schema
- `git ls-remote` verification that upstream `master` remains at
  `7481618dacab04bfd5b09bc730c373c2d2bf14d7`
- `dev-session start netcraft-abuse-reports --no-attach --no-codex --json`
- Workspace tracking commit `26606cf` on shared `master`
- `dev-session worktree add 2026-09-10-netcraft-abuse-reports
  vpsfree-cz-configuration --as-is --branch
  2026-09-10-netcraft-abuse-reports --base origin/master`
- `nix develop -c bundle check`
- Installed and signed repository Overcommit hooks through `nix develop`
- Baseline focused RSpec: 27 examples, no failures
- Focused RSpec after implementation: 41 examples, no failures
- Focused RuboCop after implementation: 5 files, no offenses
- Full `nix develop -c bundle exec rake spec`: 53 examples, no failures
- Full `nix develop -c bundle exec rubocop`: 34 files, no offenses
- Dry-run parsing of both supplied messages with a synthetic assignment and
  in-memory prior incident
- `nix develop -c git commit -F /tmp/codex-netcraft-abuse-commit.txt`
- Mandatory review packet prepared at `review-packet.md`
- Initial mandatory review completed in the general, architecture, scope, and
  risk lanes with `gpt-5.6-sol` at `xhigh` effort
- Review remediation focused RSpec: 52 examples, no failures
- Review remediation focused RuboCop: 6 files, no offenses
- Review remediation full `nix develop -c bundle exec rake spec`: 64 examples,
  no failures
- Review remediation full `nix develop -c bundle exec rubocop`: 34 files, no
  offenses
- Rechecked both supplied messages after remediation: initial report produced
  one incident and the reminder produced none
- Amended functional commit to
  `792f273cbe9ed8ed910727eb7ef8673d205abd95`; pre-commit hooks passed
- Mandatory review reruns on `792f273c` completed in all four affected lanes
  with `gpt-5.6-sol` at `xhigh` effort
- General and risk reruns found no Blocking or Important issues
- Architecture's Important finding about the local opt-in `processed?` parser
  hook was explicitly accepted to avoid expanding the owning vpsAdmin parser
  contract and every parser implementation; dispatcher tests cover both the
  default and override behavior
- Scope's remaining v1 cross-provider disposition finding was fixed and
  verified with 36 focused examples and four RuboCop files
- Amended functional commit after the narrow scope fix to
  `2212b85b177d36ac5957fde2cc4cf4c19fe77c16`; pre-commit hooks passed
- Final full `nix develop -c bundle exec rake spec`: 65 examples, no failures
- Final full `nix develop -c bundle exec rubocop`: 34 files, no offenses
- Initial non-interactive `confctl build cz.vpsfree/vpsadmin/int.api1` stopped
  at its confirmation prompt before building; documented the supported
  `--yes` invocation in
  `notes/vpsfree-cz-configuration/2026-09-10-confctl-build-noninteractive.md`
- `nix develop -c confctl build --yes cz.vpsfree/vpsadmin/int.api1`: passed,
  generation `2026-09-10--12-56-01`
- `nix develop -c confctl build --yes cz.vpsfree/vpsadmin/int.api2`: passed,
  generation `2026-09-10--12-57-36`
- `git fetch origin`; `origin/master` remained at the inspected base and is an
  ancestor of the feature head
- Pushed `2026-09-10-netcraft-abuse-reports` over SSH; local and remote heads
  both resolve to `2212b85b177d36ac5957fde2cc4cf4c19fe77c16`
- Queried GitHub Actions for the exact branch; no runs exist because the only
  repository workflow is scheduled or manually dispatched
- Removed generated `.bin/`, `.bundle/`, `.rubocop_cache/`, `.confctl/`, and
  `.gems/` directories; the feature worktree is clean
- Verified the active initiative again with `dev-session current` before the
  follow-up integration work
- Listed input channels and confirmed that channel `vpsadmin`, role
  `vpsadmin`, maps to `vpsadminServices`
- `nix develop -c confctl inputs channel update --commit vpsadmin` created the
  isolated generated commit `399c60fce43dfc85e192fd1c147fb1e99aa46690`,
  updating `vpsadminServices` from `1acc1955` to `c975544f`
- Inspected vpsAdmin revision `c975544f`: the incident table remains
  `utf8mb3` with a 255-character subject and `TEXT` body, and the handler
  retains the reviewed save/send behavior
- Skipped another mandatory code review for the generated dependency-only
  input commit, according to the skill's explicit skip criterion
- Reran the full suite after the input update: 65 RSpec examples passed and
  RuboCop found no offenses in 34 files
- `nix develop -c confctl build --yes 'cz.vpsfree/vpsadmin/*'` built all 11
  channel consumers successfully as generation `2026-09-10--15-10-01`
- User paused integration before the channel commit was pushed or a temporary
  target worktree was created
- Verified the owned session with `dev-session current` and retrieved its
  stable portal URL with `dev-session url`
- Inspected five additional messages under `tmp/netcraft-emails-2/`
- Dry-ran the existing parser against the additional messages: both extortion
  reports were accepted and their reminder deduplicated, while two phishing
  reports and one malware report remained unidentified because the parser did
  not yet support Netcraft `Content` reports without evidence
- Confirmed the additional content JSON uses XARF version 1, `Disclosure: true`,
  `ReportClass: Content`, a `ReportType`, `SourceIp`, `Date`, `SourceUrl`, case
  metadata, and no `Samples`; the malware example's later `FirstSeen` value
  does not replace the event `Date`
- User selected support for all safe Netcraft `Content` report types and
  confirmed that every recognized content report must create an incident
- Updated the implementation plan before changing project code
- Applied `vpsfree-user-facing-writing` and its English humanizer reference to
  the member-facing content incident text
- Added a synthetic Netcraft content fixture, v1 `SourceUrl` normalization,
  content policy and rendering, optional textual evidence, and dispatcher,
  decoder, validation, assignment, output, and deduplication coverage
- Initial content-focused RSpec: 65 examples, no failures; focused RuboCop:
  five files, no offenses
- Dry-ran the five additional messages chronologically with synthetic
  assignments: the first four produced Phishing, Extortion Mail Server,
  Malware, and Extortion Mail Server incidents; the fifth reminder was
  processed without another incident
- Committed content support separately after the generated channel update as
  `b467be88`, then amended review remediations into the same functional commit
- Ran the mandatory high-risk review on the complete series in the general,
  architecture, scope, and risk lanes with `gpt-5.6-sol` at `xhigh` effort
- The review found no Blocking issues. Scope found no findings. General, risk,
  and architecture found Important malformed-input, disposition, URL, and
  channel-compatibility issues, all of which were fixed or recorded
- Decoder evidence checks now distinguish field presence from truthiness;
  invalid JSON-string encodings become controlled decoder errors; error objects
  carry an identified XARF version so v1 cross-provider failures remain manual
  without changing legacy unclassifiable Abusix disposition
- Content types reject control, format, line, paragraph, edge-separator, and
  visually blank values. Source URLs require a bounded HTTP(S) URI, no
  userinfo, a valid TCP port, and a syntactically valid hostname or IP
- Added dispatcher regressions for malformed Unicode, malformed evidence,
  unsafe URLs, malformed v1 under the Abusix originator, and oversized legacy
  Abusix attachments
- Recorded that vpsAdmin `c975544f` adds a payment creation-time index and
  changes the public payment pagination contract; automatic DB setup is
  disabled, so deployment requires the explicit additive migration and a
  coordinated API-node window for clients using payment pagination
- Reran the architecture lane after version-aware error handling introduced a
  new internal design. Its oversized-Abusix and trailing-dot findings were
  fixed directly; the explicit error-version contract received direct tests
- Final focused RSpec after remediation: 75 examples, no failures; focused
  RuboCop: five files, no offenses
- Final functional commit:
  `e5458562a2a8cb12fe002be20b2d82e6a741f7ee`; Overcommit hooks passed
- `git fetch origin`; `origin/master` remained
  `7481618dacab04bfd5b09bc730c373c2d2bf14d7` and is an ancestor of the final
  feature head
- Final full `nix develop -c bundle exec rake spec`: 87 examples, no failures
- Final full `nix develop -c bundle exec rubocop`: 34 files, no offenses
- Final real-message dry run reproduced four incidents and one suppressed
  reminder across `tmp/netcraft-emails-2/`
- `nix develop -c confctl build --yes 'cz.vpsfree/vpsadmin/*'` built all 11
  consumers successfully as generation `2026-09-10--16-29-24`
- Pushed the feature branch over SSH from `2212b85b` to `e5458562`; local and
  remote feature refs agree
- Queried GitHub Actions for the branch; no runs exist because repository
  workflows are not triggered by feature-branch pushes
- Removed generated `.bin/`, `.bundle/`, `.rubocop_cache/`, `.confctl/`, and
  `.gems/` caches after verifying their exact paths and ignore status
- The environment rejected recursive forced cache removal; documented the
  exact-path `find -depth -delete` workaround in
  `notes/vpsfree-cz-configuration/2026-09-10-cache-cleanup-rm-safeguard.md`
- User explicitly resumed integration
- Verified the owned session with `dev-session current`, fetched `origin`, and
  confirmed that unchanged `origin/master` at `7481618d` is an ancestor of the
  local and remote feature head `e5458562`
- Created a fresh detached target worktree from `origin/master` at
  `worktrees/2026-09-10-netcraft-abuse-reports/merge/vpsfree-cz-configuration`;
  its checkout hook printed the documented ambient Bundler warning
- Fast-forwarded the detached target worktree from `7481618d` to the exact
  reviewed feature head `e5458562` with
  `git merge --ff-only 2026-09-10-netcraft-abuse-reports`
- Integration-worktree `nix develop -c bundle exec rake spec`: 87 examples, no
  failures
- Integration-worktree `nix develop -c bundle exec rubocop`: 34 files, no
  offenses
- Fetched `origin` again immediately before integration push; `origin/master`
  remained `7481618d` and was an ancestor of `e5458562`
- Pushed detached `HEAD` to `refs/heads/master` over SSH; remote `master`
  fast-forwarded from `7481618d` to `e5458562`
- Verified that remote feature and default refs both resolve to
  `e5458562a2a8cb12fe002be20b2d82e6a741f7ee`
- Queried GitHub Actions for the integrated commit; no runs exist because the
  repository workflows are not push-triggered
- Removed the integration worktree's generated Ruby caches, confirmed a clean
  Git status, removed the worktree without force, and removed its empty parent
  directory

## Results

- Both messages contain one XARF feedback part and one `xarf.json` attachment.
- Netcraft emits legacy XARF version 1 with `Activity` / `Spam` /
  `Extortion Mail Server`, a source IP, UTC event time, reporter case ID,
  reporter notes, disclosure enabled, and one Base64-encoded
  `message/rfc822` sample.
- The RT originator is dynamic and contains the same case ID as the JSON.
- The second message is a reminder: its decoded JSON object and evidence are
  identical to the initial report despite JSON key reordering and a `Re:`
  subject prefix.
- The existing parser rejects the messages because only the exact Abusix
  originator is trusted and the decoder accepts only XARF versions 3 and 4.
- The affected repository's upstream and local `origin/master` agree at the
  inspected base. Its canonical SSH origin is configured correctly.
- Worktree creation printed the known ambient Bundler checkout-hook warning but
  created and registered the worktree successfully. Hook setup and all Ruby
  commands succeeded through `nix develop`, as documented in
  `notes/vpsfree-cz-configuration/2026-06-13-overcommit-hooks-need-nix-develop.md`.
- The decoder now handles the official version 1 plural `Samples` shape and
  normalizes the reporter email, case ID, notes, disclosure flag, source,
  timestamp, classification, and evidence without broadening versions 2 or
  unknown legacy formats.
- The default Netcraft policy correlates the RT originator, reporter domain and
  email, and case ID. It accepts only disclosed `Activity` / `Spam` /
  `Extortion Mail Server` reports with textual evidence.
- The member-facing incident uses a stable subject and concise neutral English.
  It includes the case details and evidence but omits reporter contact and RT
  delivery metadata.
- Duplicate lookup uses the user, VPS, assignment, stable subject, and event
  timestamp. The real initial message produced one dry-run incident; the real
  reminder was processed and produced none.
- Commit `7ef0bcd438cec2dab07bd81ac3a216a8df2aafd0` contains the complete
  initial implementation and synthetic test coverage. The amended commit
  `792f273cbe9ed8ed910727eb7ef8673d205abd95` additionally addresses the
  mandatory review findings.
- Provider identity and supported protocol policy are now selected together,
  preventing cross-provider v1/v3/v4 combinations.
- Abusix v3 continues to ignore reporter email, case ID, and notes as it did
  before this initiative. Malformed Abusix reports retain their prior processed
  disposition.
- Netcraft case IDs are bounded, evidence must be entirely supported and
  nonempty, and rendered incidents must fit the deployed subject/text and
  `utf8mb3` constraints.
- The dispatcher distinguishes rejected Netcraft payloads from confirmed
  reminders. Invalid Netcraft messages remain unidentified; valid duplicates
  remain processed without an incident.
- The exact Netcraft subject is intentionally a persisted duplicate key and is
  protected by a compatibility test using the literal deployed form.
- The review identified a pre-existing gap between incident persistence and
  notification-chain creation. A cross-project transaction redesign is outside
  this bounded parser initiative. Recovery is to verify that no member-mail
  transaction was queued, then re-fire the incident-report send chain for the
  saved incident. This residual risk and the concurrent duplicate race are
  explicitly accepted.
- The parser relies on RT's originator header trust boundary; deployment must
  preserve sender authentication and header replacement at ingress.
- The local `processed?` hook is intentionally optional because its owning
  vpsAdmin base class has no disposition contract. Existing parsers retain the
  dispatcher's processed default; only XARF JSON overrides it, with explicit
  dispatcher coverage. Revisit the abstraction if more parsers need this state.
- A malformed XARF payload from a noncanonical originator under
  `CHECK_SENDER=0` now remains unidentified. This narrow change is accepted as
  the safer fail-manual interpretation of an override that skips identity
  checks but not format validation.
- Persistence-boundary tests use the in-memory incident model. Inspection of
  all current vpsAdmin pins confirmed the expected `varchar(255)`, `TEXT`, and
  `utf8mb3` schema; a live-database regression remains an advisory gap.
- All 11 `cz.vpsfree/vpsadmin/*` configurations build successfully from the
  final feature head. No configuration was deployed.
- The remote feature branch and local branch agree at `e5458562`. The
  repository has no push-triggered workflow, so there is no GitHub Actions
  result for that head.
- Commit `399c60fc` updates the channel to vpsAdmin `c975544f` and remains an
  isolated generated commit within the pushed feature branch.
- The additional batch contains two phishing content reports, one malware
  content report, one new extortion report, and one reminder of that extortion
  report. Supporting the full batch requires normalizing and validating the
  version 1 `SourceUrl` field and allowing content reports to omit evidence.
- All five additional messages now validate under the intended provider policy.
  The content incidents use `Report.Date` for historical assignment and
  deduplication even when `FirstSeen` is later.
- The channel bump is operationally separable from the parser but carries an
  additive payment index and public payment-list pagination change. The index
  has no data conversion and is tolerated by old code; new code works without
  it but can be slower. Mixed API nodes expose inconsistent cursor/filter
  behavior, so deployment must coordinate the two API instances or isolate
  affected clients until both are updated.
- Mandatory review residuals remain the accepted RT-originator trust boundary,
  `CHECK_SENDER=0` bypass, concurrent duplicate race, save/send transaction gap,
  and test-double-only database-boundary coverage. Report-kind recomputation is
  acceptable for two Netcraft kinds but should become explicit before adding a
  third.
- Remote `master` now contains the original Netcraft parser, the isolated
  `vpsadminServices` update to `c975544f`, and the Netcraft content extension at
  exact head `e5458562`.

## Open questions

- None. The user accepted the strict provider policy and duplicate-suppression
  design in the implementation plan.

## Next action

- Await explicit deployment or archival direction. Deployment must include the
  payment index migration and avoid mixed API-node cursor semantics as recorded
  in the plan. Do not deploy or archive without separate authorization.

## Cleanup

- Keep the supplied messages only under ignored `tmp/netcraft-emails/`; never
  add them to a commit or portal artifact.
- Generated worktree caches and build logs were removed; they are reproducible.
- Generated development and build caches have been removed and can be
  reproduced through `nix develop` and `confctl build`.
- The temporary integration worktree and its generated caches were removed
  without force. The feature worktree and branch are retained.
- The initiative remains active. Do not archive or delete it without an
  explicit user request.
