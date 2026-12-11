# UI findings for snapshot removal (packages U and U2)

Investigation and planning amendment only, 2026-11-26, implementer1. The lead owns tracking and acceptance;
architect0 owns design. No application changes, fetches, tests, services, commits,
or peer-worktree operations were performed. Only this findings file was written.
Identity was verified with `dev-session current` and both matching environment
variables. The live same-session roster retains implementer1 as Sol/xhigh with
`workspace_write`.

## Source baseline and evidence limits

Read canonical bare Git objects rather than session checkouts:

| Repository / cached source ref | Exact inspected commit |
| --- | --- |
| `vpsadmin`, `refs/remotes/origin/master` | `99207a8dcd92f5907c52dbc99af52b30aa7ecac1` |
| `vpsadmin-webui`, `refs/remotes/origin/main` | `ed4e67a9db36758a7b3549141a0e348a4acf03be` |
| `vpsfree-kb-contracts`, `refs/remotes/origin/master` | `c064b4fe87d66486c5eb8f43cb278a464d8574ab` |

These are cached refs, not a fresh remote or deployed-version assertion. The
vpsAdmin bare `HEAD`/local `master` is older (`b4ef8535a629ee8c9cd753afecdb05e0895d0eea`)
and is not the findings baseline. React is a separate canonical repository,
not a directory in vpsAdmin. Its inspected canonical main already contains
`DatasetBackupCleanup` and published SDK adoption. No other session's records,
worktree content, or unfinished changes were used or retained; source-session
sensitivity therefore did not enter this evidence.

Read workspace AGENTS and routed projects, sessions, documentation, verification,
knowledge-base and team guidance; repository AGENTS and applicable localization,
testing, development, API/client and KB workflow guidance. Applied the
dev-session-documentation skill to this investigation record. No final UI copy
is supplied here; later UI text needs the owning agent's writing/localization pass.

## Current PHP convention

All paths in this section refer to the vpsAdmin commit above.

- [webui/forms/dataset.forms.php, lines 472–545](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/webui/forms/dataset.forms.php#L472):
  `dataset_backup_plans_form()` renders plan rows/addition and the explanation
  that ordinary plan removal leaves primary and backup snapshots. Immediately
  after that form, including the no-plans case, it renders the separate cleanup
  form. This is a normal table/form, not an opener or modal.
- `dataset_disable_backups_available()` at line 508 requires both `isAdmin()`
  and discovered `dataset.disable_backups`, `POST`, and the `recursive` and
  `backup_first` input declarations. Older/incomplete backends hide the action;
  entering its route directly repeats the availability check.
- `dataset_disable_backups_form()` at line 526 reads the dataset, renders one
  explanatory paragraph, Include subdatasets, Back up existing snapshots first,
  and a separate required Confirm checkbox. Recursion and confirmation start
  unchecked; backup-first starts checked. A hidden zero supports explicit
  backup-first opt-out. Two-column rows use the existing XTemplate helpers.
- [webui/pages/page_dataset.php, lines 7–53](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/webui/pages/page_dataset.php#L7):
  validates positive dataset ID and strict submitted boolean values. Fresh GET
  ignores recursive URL hints. Only confirmed POST can mutate, after a scoped
  single-use `dataset_disable_backups:<id>` CSRF check. It issues one ordinary
  `$api->dataset($id)->disable_backups(...)` call.
- Accepted submission queues `notify_user()` with an in-progress message and
  redirects to a sanitized local return target, falling back to the dataset
  editor. This does not report task completion. Known `ActionFailed` uses
  `perex_format_errors()` and the normal dataset editor. Other transport/response
  exceptions use the existing exception path; no automatic retry, acceptance
  notification, or success redirect is invented.
- GET confirmation retains the normal Back sidebar. The ordinary destination
  page and transaction sidebar remain available; no dedicated result page,
  transaction-log block, or cleanup polling is used.
- [webui/forms/backup.forms.php, lines 74–80](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/webui/forms/backup.forms.php#L74)
  adds an admin/capability-gated link for each VPS root dataset and carries the
  current request URI as return context. Its recursive hint still does not
  preselect recursion in a fresh confirmation.

Supporting helpers: `webui/lib/security.lib.php` (`csrf_token`, `csrf_check`),
`webui/lib/functions.lib.php:248` (`notify_user`, `show_notification`,
`local_redirect_target`, `redirect`). The ordinary PHP HaveAPI client discovers
and invokes the action dynamically; there is no new generated PHP client method
to release. See [docs/webui-backup-cleanup.md](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/docs/webui-backup-cleanup.md).

## Current React convention

All paths in this section refer to the vpsadmin-webui commit above.

- [src/pages/app/datasets/DatasetPlansPage.tsx:311](https://github.com/vpsfreecz/vpsadmin-webui/blob/ed4e67a9db36758a7b3549141a0e348a4acf03be/src/pages/app/datasets/DatasetPlansPage.tsx#L311)
  renders the plan-removal explanation, assigned-plan list or empty state, then
  `DatasetBackupCleanup` at line 346. It passes ordinary dataset busy state plus
  pending assign/remove mutations. No plans are required.
- [DatasetBackupCleanup.tsx](https://github.com/vpsfreecz/vpsadmin-webui/blob/ed4e67a9db36758a7b3549141a0e348a4acf03be/src/pages/app/datasets/DatasetBackupCleanup.tsx#L34)
  uses the established Card/CardHeader/CardBody, Checkbox, danger Button, Alert,
  `useMutation`, Chrome task controller and local locks. Actual role must be
  `admin`; authenticated description discovery must positively return the whole
  capability; failed/unavailable discovery hides the form (lines 56–61, 110).
- Fresh form and dataset/recursive-URL-context changes reset recursion false,
  backup-first true, and acknowledgement unchecked (lines 43–54). Recursion is
  local form state, not a page filter. Acknowledgement resets on dataset/recursive
  scope changes and acceptance. The handler itself checks acknowledgement,
  pending ref, busy/uncertain state and locks; disabling the button is not the
  sole guard (lines 142–155).
- Before submission it freshly checks active Dataset chains, then acquires the
  durable ordinary local mutation lock (lines 65–76). It requires the normal
  action-state receipt; success goes through `chrome.trackActionState()` with
  object identity, mutation generation and `blockUi: true`, then refreshes dataset
  and chains (lines 77–89). Accepted work continues on unmount; there is no new
  navigation or return page for this inline workflow.
- Known rejection stays beside the form in the normal danger Alert. A failed
  preflight read is retryable without claiming submission uncertainty. Ambiguous
  submission/missing receipt settles the durable lock as uncertain, blocks blind
  resubmission and uses the existing `MutationUncertaintyPanel`. Reconciliation
  reads chains, plans, snapshots and dataset; it does not replay the mutation
  (lines 90–140). The existing task controller supplies pending/completed/failed
  feedback. Reuse it rather than building another controller or polling view.
- [src/lib/api/datasets.ts:320](https://github.com/vpsfreecz/vpsadmin-webui/blob/ed4e67a9db36758a7b3549141a0e348a4acf03be/src/lib/api/datasets.ts#L320)
  checks the described POST and declared object parameters, calls generated
  `dataset.disable_backups` with typed input and dataset path, and validates its
  normal receipt. [VpsStorageRootDatasetCard.tsx:90](https://github.com/vpsfreecz/vpsadmin-webui/blob/ed4e67a9db36758a7b3549141a0e348a4acf03be/src/pages/app/vps/VpsStorageRootDatasetCard.tsx#L90)
  already links to the existing root dataset plans route.

Current normal single-snapshot deletion is a different operation:
`DatasetSnapshotDeletion.tsx`, `DatasetSnapshotActionGates.ts`, and
`DatasetSnapshotsPage.tsx`. REQ-048 limits its manual delete affordance to
positively verified NAS snapshots without backup-pool copies, mounts or exports;
it deliberately hides VPS snapshot deletion. Do not broaden that member-level
action or loop it over visible/paginated rows to implement the new admin action.

## Smallest matching proposal for architect decision

U2 supersedes U's single-confirmation recommendation. The user explicitly
requires "this will need a double-confirmation in the UIs... listing all
snapshots that will be deleted." This authorizes the confirmation-flow extension
below. The preceding PHP/React findings remain descriptions of current source,
not claims that the new double-confirmation flow is already implemented.

Use a separate dataset-level cleanup action beside the existing disable-backups
form/card: PHP below the backup-plan forms in the dataset editor, React below the
plan list/empty state in `DatasetPlansPage`. Keep the existing VPS-to-dataset
entry path. An optional direct link from PHP VPS backups can mirror its existing
cleanup link. Add review and final confirmation within these existing surfaces;
no new route family, result page, or polling UI is needed. Keep ordinary
per-snapshot Delete semantics separate.

The new action's scope is all relevant snapshot history, including the relevant
dataset branches and trees, while preserving the live source dataset. Its form
must describe backup history cleanup truthfully; the current copy promising
preserved backups cannot be reused. Relevant tree/branch selection and source
preservation are backend guarantees, not client-side enumeration or additional
tree selectors. Do not add a force bypass, automatic retry, or backup-first
control inherited from the existing preservation workflow.

Recommended controls, incorporating the user's explicit default choice:

1. Include subdatasets, initially false regardless of URL hints.
2. Optional disabling of the selected datasets' backup-plan memberships,
   initially checked, with the API default also true. The user explicitly chose
   "Disable plans by default (stop scheduled recreation)". Unchecking permits a
   one-time purge while retaining plans, so scheduled snapshots and backups can
   be recreated later. Do not mutate shared plan definitions or unrelated
   memberships.
3. Two separate deliberate confirmations after a complete preview, as described
   below. A single Confirm checkbox plus its submit button does not satisfy
   this requirement. Both confirmations start unset and are bound to one exact
   reviewed manifest digest and options.

All primary/backup copies within the agreed relevant history scope should be
part of the action's meaning, not a checkbox that silently changes what “all”
means. Backend design must settle precise current/closed copies, retained trees,
references and conflicts before final copy or implementation. The disable-plans
default and two confirmations above record user requirements; remaining proposed
UI details await architect/lead acceptance. Preserve one removal POST after
preview/review, an ordinary async receipt, normal locking/error/return behavior,
admin plus complete capability gating, and no automatic retry after uncertain
acceptance.

## U2: full inventory and two confirmation stages

### Architect-owned proposed API boundary

Architect0 supplied this planning contract through same-session clarification;
these APIs are proposed, not present in the inspected source refs:

- `Dataset.PreviewSnapshotRemoval`: administrator-only POST
  `/datasets/:id/preview_snapshot_removal` below the API prefix, with
  `recursive:false` and `disable_plans:true` defaults. It is read-only and
  nonblocking. Output is `manifest_version:1`, custom JSON `manifest`, and a
  versioned `manifest_digest` string of the form `v1:sha256...`.
- The manifest includes every selected dataset and pool copy, all source and
  backup snapshot locations, backup membership/tree/branch context, every
  affected tree and branch including empty ones, plan effects and counts. Do
  not deduplicate entries in a way that hides physical copies or affected
  memberships. The manifest uses canonical ordering and stable identities,
  names, plan and dependency effects; volatile observation time is excluded.
- Preview uses one consistent database snapshot. No preview rows are persisted
  and no resource locks remain held between requests. Ordinary short PHP request
  session handling is not a reservation of storage resources.
- `Dataset.RemoveSnapshots` takes the same booleans and required
  `manifest_digest`. Under its full mutation locks the server recomputes the
  manifest and rejects any mismatch before changing anything. Accepted removal
  returns the ordinary blocking task receipt. There are no extra confirmation
  parameters on the API: the two UI confirmations bind to that exact digest.

Both preview and removal, their inputs, and the preview output contract must be
advertised before exposing this UI. React must use generated methods and input/
output types, then validate the custom JSON manifest's supported version, shape
and count/completeness invariants. No raw endpoint or untyped transport bypass.
PHP uses the same discovered contract through its normal HaveAPI client.

### Smallest interaction

1. **Options and preview, with no destructive confirmation yet.** Keep the
   options at the current plan-adjacent form/card. The explicit preview action
   sends the selected dataset, recursive choice and disable-plans choice to the
   server. Loading or a failed/incomplete/unsupported preview cannot advance.
   Preview generation is not counted as either confirmation.
2. **First confirmation: complete inventory review.** Render the validated
   server manifest grouped by dataset, pool and branch/tree, with all snapshot
   rows reachable. Show stable dataset/pool/snapshot IDs and names, source vs
   backup location, creation time/label where provided, and history/tree/branch
   membership. List tree/branch effects separately, including empty objects;
   show removed vs retained structures and preserved live source identity as
   supplied by the server. Show selected options, exact plan memberships to
   remove or retain, and server totals. An initially unchecked acknowledgement
   plus a deliberate Continue advances only to final confirmation; it never
   calls removal.
3. **Second confirmation: final destructive action.** Present a separate final
   confirmation with dataset/scope, snapshot and structural-effect counts,
   disable-plans effect, and irreversible-loss context for the same manifest.
   It must require a fresh deliberate final confirmation; Continue must not
   trigger it or carry an already checked final acknowledgement. Only this
   stage can submit one removal request with the unchanged reviewed booleans
   and digest. Cancel or Back must remain non-destructive. Cancelling final
   confirmation returns to the unchanged complete review; editing options or
   refreshing the preview resets both confirmations.

The complete list is server-derived, including copies outside normal snapshot
list pagination, retained/non-head history, multiple pools and empty branch/tree
effects. Never reconstruct it by collecting visible rows or by calling the
ordinary per-snapshot Delete endpoint. Prefer a bounded all-or-error payload:
never silently truncate the manifest or omit an invalid row. Grouped tables and
client pagination of an already complete validated manifest are acceptable;
each row remains available and totals refer to the full manifest. Rendering a
page of rows must not make that page the removal scope. No new backend pagination
infrastructure is proposed without demonstrated scale need.

### PHP and React placement

PHP: extend `webui/forms/dataset.forms.php` with the preview/options form and
grouped XTemplate review tables, and `webui/pages/page_dataset.php` with explicit
preview, review-continue and final-submit phases of the dataset action. Use the
existing XTemplate form/title/checkbox/Back helpers. Final confirmation can be
a second standard confirmation form in the same page/action; retain the reviewed
inventory or a clear return to its unchanged review. Keep scoped, single-use
CSRF and server-controlled progression bound to dataset, options and digest;
direct final submission without the review step must not delete. The existing
single-snapshot confirmation in
[`webui/pages/page_backup.php:169–201`](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/webui/pages/page_backup.php#L169)
demonstrates the standard table/checkbox/Delete form components, not the new
two-stage requirement. API errors use the existing perex; accepted removal uses
the existing in-progress notification and sanitized return redirect.

React: add a focused preview/review component beside `DatasetBackupCleanup` in
`DatasetPlansPage.tsx`, use the existing Card, TableCard/mobile card conventions,
Checkbox, Button, Alert and loading/error components. Add typed preview/removal
adapters in `src/lib/api/datasets.ts`. Keep the complete review in the page and
use the existing
[`ConfirmDialog`](https://github.com/vpsfreecz/vpsadmin-webui/blob/ed4e67a9db36758a7b3549141a0e348a4acf03be/src/components/ui/ConfirmDialog.tsx#L8)
for the distinct final danger confirmation, with exact target/options/totals and
Cancel returning to that unchanged inventory. The final dialog is a confirmation,
not a replacement result screen. Its existing loading/cancel/disabled behavior
and handler guard pattern in
[`DatasetSnapshotConfirmDialog.tsx:48–73`](https://github.com/vpsfreecz/vpsadmin-webui/blob/ed4e67a9db36758a7b3549141a0e348a4acf03be/src/pages/app/datasets/DatasetSnapshotConfirmDialog.tsx#L48)
cover the final action. Focus, Escape, keyboard submission and mobile rendering
must preserve two separate deliberate actions. Do not change the generic dialog
or introduce a separate task controller just for this workflow.

In both UIs, ordinary mutation preflight/local locks begin at final submission;
preview/review never acquires a persistent resource lock. Final acceptance uses
the existing task receipt/error/uncertainty mechanisms from current cleanup.
Read-only preview requests have no asynchronous task receipt to track.

### Invalidation and review-to-submit drift

Retain one immutable reviewed response, its version/digest and normalized option
values through both stages. Changing root dataset, recursive scope, disable-plans
choice, authenticated principal/role, or supported capability invalidates the
preview and both confirmations. Defaults remain recursion false and disable-plans
true for a new context; an explicit opt-out is represented in the preview and
final request. Background refresh must not replace the reviewed inventory while
retaining confirmations. A refreshed preview, even if unchanged, starts review
anew. No confirmation survives navigation to another dataset or stale response
arrival from an older request.

Storage may change while a person reviews; no preview lock should prevent it.
If final server recomputation finds new/removed snapshots, changed pool/branch/
tree/history/dependency/plan effects or mismatched options, reject before any
mutation. Display the normal perex/Alert, clear both confirmations and the stale
review, retain the chosen options, and require a fresh full preview and both
confirmations. Never silently accept a replacement digest, auto-delete added
history, omit vanished rows, or retry the removal automatically. A transport or
missing-receipt uncertainty after final submission follows normal reconciliation;
requesting a fresh preview alone does not prove the removal was not accepted.

## Dependencies and later verification

- The backend owner must supply the admin-only preview and removal contract
  above, complete manifest schema/digest rules, exact stale-review error shape,
  normal removal `action_state_id`, reference/conflict/partial-failure semantics,
  and compatible deployment boundary. UI role/capability checks never substitute
  for backend authorization. No code changes were made, so there is no branch or
  migration history to assess for this investigation.
- A new action/parameter changes the declared API contract. Follow vpsAdmin
  `docs/api-schema-export.md#generated-client-synchronization`: source-based
  final contract assessment, export/provenance, affected Go/Rust/TypeScript
  synchronization and checks. That procedure separately controls integration
  and publication; this proposal authorizes neither.
- React currently pins published `vpsadmin-typescript-client@0.7.0`, containing
  `Dataset__DisableBackupsInput` / `dataset.disable_backups`.
  New generated preview/removal actions and input/output declarations require
  an appropriate published SDK release
  before the WebUI change can merge, with final manifest, npm lock and package
  provenance/integrity resolving that registry artifact and no temporary
  overrides. Local/feature SDK inputs are allowed during development. New SDK
  availability and actual server readiness remain separate checks. See React
  AGENTS and `docs/design/HAVEAPI_CLIENT.md`.
- Extend the pattern of PHP
  `webui/tests/Regression/DatasetDisableBackupsTest.php:25–196`: admin/member and
  absent/partial/wrong-method capabilities, planless placement, fresh defaults,
  GET/unconfirmed POST nonmutation, scoped CSRF and duplicate submission,
  explicit boolean/digest serialization, one removal request after the read-only
  preview and two confirmations, accepted notification
  plus sanitized redirect, rejection perex/editor, and no replay/false success
  for transport/response errors.
- Extend the existing PHP
  `tests/playwright/webui/specs/storage-backup-export.spec.cjs:291–410` pattern:
  member/direct-route denial, admin placement/defaults, independent choices,
  Czech/English rendering, regular return content. Keep shared destructive
  browser fixtures intact; actual destructive completion belongs to isolated
  storage integration with live-data preservation assertions.
- React pattern coverage already exists in
  `src/lib/api/datasets.test.ts:306–343`,
  `src/pages/app/datasets/DatasetBackupCleanup.test.tsx`,
  `DatasetPlansPage.test.tsx`, and
  `e2e/specs/app/dataset_backup_cleanup.spec.ts`. New coverage should include
  generated transport/envelope/receipt, all role/capability cases, default/reset
  behavior, one call under double click, known rejection retaining choices,
  preflight failure vs ambiguous submission, missing receipt, existing task
  handoff, uncertain lock/reconciliation and accepted work after navigation.
  Use bilingual desktop/mobile fixture browser checks and ordinary package
  typecheck/unit/build/audits in the pinned Node environment. Regenerate
  `docs:inventory` for new adapters and update REQ-048/workflow/evidence/work log;
  do not add a BFF endpoint or raw parallel transport without a demonstrated need.
- Backend integration must prove snapshots plus relevant branches/trees are
  removed, unrelated datasets/copies remain, live source content and identity
  survive, option/scope combinations are correct, and conflicts/partial failures
  produce truthful ordinary task outcomes. Fixtures alone do not prove these.

### U2 acceptance checks to add to the existing suites

| Concern | Required evidence |
| --- | --- |
| Complete inventory | Multiple datasets and source/backup pools, repeated snapshot IDs at distinct locations/memberships, old/non-head histories, empty trees/branches, plans and more rows than an ordinary list page. Every server location/effect is reachable; full totals match; no physical copy disappears through deduplication or list filtering. |
| Invalid preview | Missing rows/count mismatch, malformed JSON/required identity, unsupported manifest version, failed/oversized response or incomplete capability prevents review advancement/removal. No silent truncation, skipped invalid row, or partially accepted inventory. |
| Two distinct confirmations | Preview and first acknowledgement/Continue each issue zero removal calls. Only a later separate final confirmation issues one removal POST; double click, Enter, queued event, direct final form POST without prior review, Back/Cancel, and reopened dialogs cannot skip or replay a stage. The existing single-checkbox flow is not accepted as proof. |
| Bound options and defaults | Fresh context has recursive false and disable_plans true. Explicit false remains false through preview/final request. Changing either option, dataset, principal/role or capability invalidates inventory and both confirmations; changing only the displayed table page does not change removal scope. |
| Stale review | Add/delete a snapshot or change a relevant copy, branch, tree, dependency or plan between preview and final submit. Backend rejects before any edits; UI shows normal error, retains chosen options, requires refreshed complete inventory and both confirmations, and never substitutes a new digest or retries silently. |
| No preview reservations | Preview is read-only and leaves no rows/resource locks behind. Concurrent legitimate history creation can finish while review stays open; it then causes a stale final digest. Review navigation/cancellation needs no resource cleanup operation. |
| Role, capability and transport | Member and direct route cannot obtain/execute the admin flow. Old API, missing preview/removal/input/output capability or discovery failure fails closed. Generated real-client requests use correct dataset envelope, explicit booleans and exact digest; custom manifest validation runs before either confirmation. |
| Ordinary outcomes | Accepted removal hands off one ordinary receipt and returns through normal task/error/return mechanisms. Known stale rejection, ordinary preflight failure, ambiguous submission and missing receipt remain distinct; uncertain acceptance cannot be replayed by refreshing preview. Browser exit does not cancel accepted work. |
| Rendered interaction | Czech/English, desktop/mobile, keyboard/focus/Escape, large complete inventories and final target/options summaries remain usable. Final confirmation cancellation reveals the same unchanged inventory. Preserve ordinary surrounding plans/content and sanitized PHP return targets. |

These are planned checks, not executed results. Extend the existing focused PHP,
React and browser suites; use backend integration for atomic stale-manifest
rejection and actual complete history deletion/live-data preservation. The new
review/final stages also enter localization, documentation and KB impact review.

## Localization and KB contract impact

PHP uses gettext (`_()`, POT/PO/generated MO); React uses English/Czech TypeScript
catalogs under `src/i18n/locales/{en,cs}/storage.ts`. The React localization
procedure requires resolving and recording the locked vpsAdmin terminology
revision, not borrowing a floating sibling checkout. Apply the user-facing
writing skill directly after facts settle. No final labels/translations were
authored in this package.

The canonical workflow is
`vpsfree-kb-contracts/docs/webui-change-workflow.md` at the KB ref above. The
vpsAdmin-local localization document still names the former
`vpsadmin-kb-captures` repository; workspace project/KB guidance names the current
canonical owner. Do not skip external impact assessment because the new action
is admin-only or internal UI checks pass.

For later implementation: pin the exact pushed feature commit in the contract
inputs/manifests, run its contract, assess every reported semantic control,
Czech/English page and capture, and review layout effects even if fingerprints
stay green. Existing affected concepts include dataset navigation and
`exports/backup-export-list`; pages include the Czech/English dataset guides.
Add a semantic ID if documenting the new intent; do not reuse disable-backups
IDs for deletion with different guarantees. Decide from the actual impact report
whether any member page/capture changes are needed. No production fetch,
staging, capture or wiki write occurred; exact production publication remains
separately approved. Workspace guidance uses schema-5 guarded release manifests;
the cached external workflow still shows older schema examples, so use the
current installed tooling/procedure if publication is later authorized.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/
