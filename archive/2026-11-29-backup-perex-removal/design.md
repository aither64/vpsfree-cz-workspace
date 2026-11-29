# VPS backup perex removal

## Settled scope and release boundary

Remove the complete new per-VPS perex containing “Disable backups and remove
local snapshots” from the PHP VPS backups list. Preserve backup settings,
confirmation, action feedback and backend behavior. This brief is sufficient for
the lead to release implementation to implementer0 now; KB assessment can follow
the source edit and cannot require redesigning the removal.

Architect0 owns this document only. Implementer0 owns the implementation package
below after lead acceptance. Lead owns plan/state/portal, allocation and final
acceptance. No integration, deployment or production KB write is authorized.

## Evidence and UI conventions

Inspected canonical refs, also confirmed with `git ls-remote` on 2026-11-29:

- `vpsadmin` master: `e1ec33c7090c4d1cb94c0955f945c41a62604e87`.
- `vpsadmin-webui` main: `ae58f7f3119c3223d1b9eafde3e243071a67a048`.
- KB contract inspected at `c064b4fe87d66486c5eb8f43cb278a464d8574ab`.

In `webui/forms/backup.forms.php:75–81`, `backup_vps_form()` adds an
administrator/capability-gated perex for each VPS before calling
`dataset_snapshot_list()`. Delete that entire conditional, including its heading
and link. The snapshot renderer already supplies the VPS identity through
`table_title()` (`webui/forms/dataset.forms.php:560–564`), followed by the normal
snapshot controls. NAS backups also use this renderer without the extra perex.

Cleanup remains available in the dataset editor: `dataset_backup_plans_form()`
renders `dataset_disable_backups_form()` immediately below Backup plans
(`dataset.forms.php:503–505`). Its direct confirmation route and capability,
administrator, POST, confirmation, recursion-default and CSRF checks remain.

React has no equivalent introductory cleanup block in its snapshot list.
`DatasetBackupCleanup` is mounted only by `DatasetPlansPage.tsx:346`.
`BackupCenterDatasetWorkspaceView.tsx:110–114` selects `DatasetSnapshotsPage`
for snapshots and `DatasetPlansPage` for plans. Thus cleanup can appear in the
Backup Center's selected-dataset **Plans** view as well as dedicated dataset
settings; preserve both. The Plans scope explanation is unrelated. No React
change, branch, new test or PR is needed for this request.

## Implementation package P1

Owner: **implementer0**. Peers: architect0 for routine technical clarification;
lead for scope, consequential design changes and ownership. One package; no
parallel editor or shared-index writer is needed.

Owned vpsadmin files:

1. `webui/forms/backup.forms.php`: delete only the conditional/perex described
   above. Keep the loop, dataset query, filter behavior and snapshot renderer.
2. `docs/webui-backup-cleanup.md`: remove the now-false sentence stating that VPS
   backups links to the confirmation. Preserve all settings, action and recovery
   documentation. Lead applies required user-facing writing guidance before commit.
3. `tests/playwright/webui/specs/storage-backup-export.spec.cjs`: update the
   existing administrator confirmation scenario at lines 409–413, which currently
   requires and clicks the removed link. Assert absence on the VPS backups page.
   Preserve coverage that a direct confirmation URL with `recursive=1` still opens
   with recursion unchecked by navigating explicitly to the same supported route.
   Keep all existing bilingual settings, authorization and confirmation assertions.
4. `webui/lang/locale/vpsAdmin.pot`: regenerate the deterministic source references
   and ordering required by the WebUI i18n hook. Lead accepted this generated-only
   file after the hook exposed stale metadata from the removed `_()` occurrences.
   Preserve the msgid/msgstr contents; no PO/MO or translation changes are needed.

Do not add a new deletion-only test or change backend, API/SDK, dataset forms,
routes, selectors or unrelated UI. The action's gettext string remains used by
dataset settings. Removing its source occurrence still requires the generated
POT metadata refresh above; the original assumption that regeneration was
unnecessary is superseded by the hook evidence. Return unexpected additional
affected files to the lead.

Acceptance:

- VPS backups has neither the extra perex nor its cleanup shortcut for any role;
  the original VPS headings, filters, snapshot lists and actions remain.
- Dedicated PHP dataset settings and React Plans/settings retain cleanup access.
- Ordinary success/error perex feedback is unchanged.
- Existing browser coverage no longer depends on a removed link and retains
  direct-route confirmation safety coverage.
- Product documentation matches the remaining entry point; no API, storage,
  migration, generated client or deployed-state change is included.

## Verification and KB follow-on

Quick checks, in the vpsadmin worktree's declared environment:

- `git diff --check` and focused diff review against the four-file boundary,
  including confirmation that POT changes contain source references/order only.
- `nix develop .#webui --command php -l forms/backup.forms.php` (the component
  shell enters `webui/`).
- Existing PHPUnit coverage: from that component shell, `composer install`
  if dependencies are absent, then `composer test -- --filter DatasetDisableBackupsTest`.
  The push workflow `.github/workflows/webui-phpunit.yml` runs the full
  `composer test`; preserve its result rather than duplicating unchanged runs.
- Review all perex removal and existing-test changes before committing; required
  repository hooks remain applicable. No new regression framework is warranted.

After all intended commits and quick checks, lead invokes independent final
review. The relevant longer browser check is
`./test-runner.sh test 'webui#storage-backup-export'`; enumerate the exact script
with `./test-runner.sh ls 'webui#*'` if metadata has changed. Use the monitor skill
for preparation/checks exceeding one minute and record any execution gap. No
backup backend integration campaign is justified by this presentation deletion.

P1 also owns the bounded KB impact assessment as follow-on evidence, with scope
changes allocated by lead. Follow `vpsfree-kb-contracts/docs/webui-change-workflow.md`
(canonical name; vpsadmin localization instructions retain the older repository
name). Its required feature-pin/contract check is **not** established by this
source inspection: after the vpsadmin commit is pushed, pin the exact revision
in the contract feature branch's `flake.nix`, `flake.lock`, `captures.json` and
`contract/navigation.yml`/`contract/pages.yml`, then run its declared
`nix develop -c bin/check`. Lead allocates that repository/file window before edits.
Do not blindly accept unrelated contract drift or expand this into KB maintenance.

The removed block has no semantic documentation ID. Preserve `backups.vps` and
`backups.vps.open`. Review their reported Czech/English page bindings. The storage
scenario captures the same route as `exports/backup-export-list`,
`restore-backups/backup-list` and `backups/vps-backups`; green fingerprints alone
do not establish unchanged images.

Capture role assessment is settled by source at the recorded KB revision:
`runner/capture.cjs:79` calls `login()` before fixture preparation/scenarios;
`lib/browser.cjs:129` uses `cluster.account()`; `lib/connection.cjs:188` defaults
that account to `test-user1`; `cluster/default-config.json:195` gives it level 1.
The storage scenario (`scenarios/storage.cjs:22–29`) and its fixture preparation
do not switch the browser identity. All three captures therefore use the member
view, where `dataset_disable_backups_available()` is false independently of API
capability. This exact deletion cannot change those images: **no capture
regeneration or cluster is required for this delta**. Source/fixture evidence
suffices for that impact conclusion; it does not replace the required feature-pin
contract check, attest a new runtime, or certify unrelated existing capture drift.
If a custom fixture changes the account role, reassess that separate input.

No production content publication is authorized. Report any real page/media
change and the required candidate/staging work to lead before broadening scope.

## Compatibility, recovery and delivery evidence

Presentation-only removal: no persisted state, schema, API/protocol, generated
client, Nix option or scheduler change. Existing mixed frontend/backend versions
remain compatible. Deployment would update only the PHP UI; it is not part of
this assignment. Reverting the eventual application commit restores the shortcut
without data conversion or rollback ordering.

Implementer reports exact base/head, changed files, commands/results, remaining
KB/browser gaps and complete branch history/migration inventory (no migrations
expected). This design is ready for allocation, not a claim that implementation,
checks, independent review, merge or deployment are complete.

## Exact baseline refresh assessment, 2026-11-29

This bounded follow-on covers only target
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601`; it authorizes no merge/deployment
and does not chase subsequent master changes. Architect0 acquired this missing
object in the lead's explicit metadata window using canonical SSH origin and
`fetch --no-tags --no-write-fetch-head --no-auto-maintenance origin <exact-SHA>`
with `gc.auto=0`. Retrieval succeeded; that window is closed. No ref, index,
application source, rebase, push or test mutation was performed.

Ancestry comes first: `merge-base --is-ancestor` returns 1 for reviewed feature
`0e6c892e8543fcd8ede0769ad8bb9761f90d1e84` into this target, and 1 in reverse.
Their merge base is the original base
`e1ec33c7090c4d1cb94c0955f945c41a62604e87`, which is an ancestor of the target.
Thus the target does **not** already contain the exact reviewed feature head.

The entire old-base-to-target range is one commit, `webui: update dependencies`:

| Path | Exact baseline change / implication |
| --- | --- |
| `webui/composer.lock` | `nikic/php-parser` 5.9.0 → 5.10.0, source/dist revision `9e33da9553fe7786f0962b35f4e4ecf01be89def` → `95d3450d7b8421795182fb4e310aa3c949423fa7`, corresponding URL/time metadata. It is in `packages-dev`; production packages are unchanged. |
| `webui/php-packages.nix` | Matching development-package URL/revision and fixed-output hash update. |

No owning guidance, application code, tests, gettext catalogs, product docs,
flake inputs or migrations change in this baseline delta. Both changed paths
are disjoint from P1's four files. `packages/webui/default.nix` sets `noDev = true`;
the parser is excluded from the production dependency set. The changed lock and
packaging source can still change derivation/input identities; source inspection
does not certify the old browser receipt for a new final head.

### Refresh package and acceptance

Owner after lead allocation: implementer0, retaining its original file/evidence
ownership and exclusive source/index window. A clean patch-equivalent rebase
onto this exact target is plausible; it has **not** been performed or proven.
Replay the one application commit without modifying its four-file patch. Stop
and return conflicts, unexplained generated changes or material behavior changes
to the lead. Preserve the two baseline dependency files exactly as the target.

Before rewriting, retain these original reviewed ranges in the existing review
and evidence records (do not relabel old results as tests of new heads):

- vpsadmin: `e1ec33c7090c4d1cb94c0955f945c41a62604e87..0e6c892e8543fcd8ede0769ad8bb9761f90d1e84`.
- KB: `c064b4fe87d66486c5eb8f43cb278a464d8574ab..eb203c271a3154d77e62cbeccd7c7dfed10cbe08`.

Record new exact base/head pairs, complete series, final diff, `git range-diff`
and stable patch-ID comparison. Expected vpsadmin result: one equivalent feature
commit above `426c87c`, unchanged four-file feature diff, no migration or obsolete
history. Comparison of old/new feature heads must expose only the two expected
baseline dependency files. The original focused browser PASS remains evidence
at `0e6c892e`, not a claim that this nonancestor commit was merged.

After the refreshed source is committed/published, amend/consolidate the KB's
single logical pin commit to select that **final** source head in its same five
files. Preserve every other input and all page/semantic/capture content. Do not
retain a second superseded pin commit merely to preserve the old receipt; record
old/new identities in evidence instead. No KB baseline refresh is inferred.

### Checks and independent refreshed-history assessment

Changed verification input: development parser dependency. Install from the new
Composer lock in the declared WebUI shell and run the existing full `composer
test` once (the native PHPUnit workflow command is
`nix develop .#webui --command bash -lc 'composer install && composer test'`).
Run required commit hooks, whitespace/PHP/JS syntax and POT consistency checks
for the final source. Record the resolved parser version and new lock identity;
old-vendor results do not cover the update. No API/backend test campaign or new
test is warranted by this dependency-only baseline change.

For the final KB pin, run its required `nix develop -c bin/check` once and retain
the exact source/input identities. That covers pin/contract coherence; preserve
the previous evidence for unchanged pages, captures and scenarios. No screenshot
regeneration or separate managed-page runtime campaign follows solely from this
development dependency update. Report unrelated drift rather than refreshing it
blindly.

After intended commits and quick checks, lead requests retained reviewer0's
bounded independent assessment of the original versus refreshed complete ranges,
patch equivalence, unchanged behavioral boundary, no migrations and one KB pin
stream. Preserve the original report and append the refreshed conclusion; this
is not a new broad application audit. An installed certified-equivalence route
is an alternative only if its independent reconstruction/pin proof and schema-1
receipt requirements are actually met; a clean Git rebase alone is insufficient.

Browser reuse is a separate decision: compare the original runner's exact
derivation and full relevant input graph with the final candidate. Reuse is valid
only with the required identity/equivalence evidence, not merely unchanged PHP
files or the `noDev` observation. If that proof is unavailable or identities
change without an accepted reuse route, obtain final-head
`webui#storage-backup-export` evidence after the refreshed review, through the
existing hosted run or the same focused native check. Do not repeat broader
storage/backend tests or the React investigation. Monitor long checks normally.

All contracts above are settled; no design blocker remains. Lead allocates
execution after implementer capacity/ownership acceptance. Integration still
requires explicit repository/target approval and fresh target evidence at the
eventual merge; neither this assessment nor refreshed verification grants it.
