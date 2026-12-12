# P3 shared goal UI

Implementer4 owns this package. P3 is committed and published at
`8e4fb5a9a9e2a86a0e1591fe4cefa207d62f66c8`, exact parent
`902ee21a641454172388ac6555d9573e48ff941c`. SSH remote equality was verified at
publication and again on resume before P5 publication. The DW Git window was
returned with an empty index; lead recognized that return after activation.

The prepared update interrupted only the planned postcommit checks. Resume
verified the exact bound identity, source head, real CW pin, clean index and
P5-only WIP before running the one affected quick Go batch. It passed: 13 goal
Node checks, both real HTTP creation admission/replay modes, asset versions and
the existing shipped browser API contract. No child was restarted and no native,
geometry or serializer batch was repeated. All owned effects are settled.

P5 committed during the quick run. Current branch head is
`775195422aace70534c4ff3761acb22195b135af`, a direct descendant of P3; its seven
changed paths are provider command/docs only. All web, imported backend and
pinned-dependency inputs covered by this P3 batch remain identical to 8e4fb5a9.
Working tree and index are now clean. This evidence does not substitute for P5's
own checks or whole-deliverable review/native integration.

P4's committed real dependency is DW `a6a213fe49018e325cb3d492125578f5baa905cd`
using CW `162f2ace125c5324cc30f70f18971b0415651cd0`. P3 is ready for lead acceptance; both final report deliveries are now
acknowledged (receipts below). Independent review and combined native/package integration remain lead-owned.
No merge, deployment, lifecycle, queued-input or live-goal action was performed.

## Source and compatibility

- DW base and current committed head at initial preparation:
  `c014e003e6b0d91dd812ea8b65bfc9dee91d7205`.
- P3 paths: `portal/internal/web/static/{goal-ui.js,app.js,style.css}`,
  `static/preparation.js`, `templates/{session,index,automatic-archival}.html`,
  `goal_browser_test.{go,cjs}`, existing read-cycle/composer/asset-version
  regression harnesses, preparation serializer and HTTP contract tests, and the
  goal section of `docs/workspace-portal.md` plus its current Stop labels.
- P2 owns backend/page-data/policy files and the shared index until a lead window.
  P1 owns CW native/neutral operations; DW has no P3 dependency pin changes.
- Preserved UI seed `c2c7e679def889ac15d68582cd25a7ae07102e05` to
  `2d1c597d0289860fc3b962d7e3f0c50c6597ccb8` was read through canonical bare Git.
  Its compact CSS/markup pattern informed the UI. No old branch or whole commit
  was imported. Native state/controls replace enabled/progress/change-token/replay
  semantics; no Pi goal engine, store or controller was copied.
- Goal views are capability scoped, independent of automatic maintenance policy.
  Existing conversation sync owns one passive selected-conversation read per
  cycle/reconnect, with no goal timer/member/fleet scan. Failed optional reads
  retain a stale snapshot without hiding required transcript failures.
- User actions reread before a change, preserve drafts on conflicts and uncertain
  outcomes, never replay a write, and fence prewrite observations with a local
  display epoch. The epoch is not native CAS or an idempotency promise.
- Stop keeps the existing interrupt path and grant, consumes stage outcomes
  without relying on a goal snapshot and leaves partial feedback visible.
  Pause/Clear leave current work running. Idle active goals permit Stop.
- Lead/architect accepted browser request-envelope schema 6 for an own boolean
  automaticGoals choice on new Codex requests. Old 2/3 requests retain absent
  consent/off, exact frozen body and ID; Pi remains explicitly 4/5. Mixed or
  invalid records refuse recovery without overwriting storage or creating an ID.
  This is the existing browser request record, not another goal/policy store.
  Schema 6 was first introduced by P3 on this unmerged feature branch; no
  release/deployment or supported-consumer boundary preceded that introduction.
- No P3 goal-state/database migration, model default, pin, integration, deployment
  or lifecycle change. UI additions are additive; absent capability reserves no row.
  Native policy/creation activation proof remains P2's responsibility; final
  packaged/native integration follows whole-deliverable review.

## Checks and gaps

Commands run in the repository's Nix environment. Early preparation checks used
the temporary, ignored `p2-check.mod` to replace CW with this session's worktree.
The final real-pin quick batch below omits it. None is a final packaged/native
integration claim.

- `nix develop --command node --test portal/internal/web/goal_browser_test.cjs
  portal/internal/web/read_cycle_browser_test.cjs`: 50 passed, 0 failed,
  1 optional Playwright case skipped. Covers literal text/native states/zero
  absent row/stale and failed snapshots; Unicode scalar edit limit; unchanged
  versus null budget; fresh semantic conflict, retained drafts and uncertain
  no-replay; pending Pause/Clear; Stop partial outcomes and legacy success; one
  goal read per existing sync and zero unsupported reads; goal-only changes;
  required transcript failure semantics; existing activity/read retirement suite.
- Earlier focused Go `TestGoalViewProjectionAndBrowser` passed template projection
  plus then-current four deterministic Node tests with `p2-check.mod`.
- Initial expanded check caught fake-DOM numeric budget coercion and the existing
  activity harness's missing optional goalView binding. Fixed together; above
  50-pass Node result includes fixes. A standalone existing Playwright script was
  incorrectly included in that initial pure-Node batch; actual browser cases are
  now invoked through their Go fixture with a URL and pinned dependencies.
- Actual browser run 1, fresh monitor utility `/root/p3_browser_check`, failed at
  compile before any browser assertion: P2 `goals_test.go:54,95` initialized a
  wrapper with an incompatible client type. Exit 1, 17.9 seconds. Source repair
  returned directly to P2, which owns the next compile-stable signal.
  Raw ignored log: `p3-browser.log`. Owned command session 11181 exited; no other
  operation remained. No duplicate P3 retry was launched.
- Actual browser run 2 passed: fresh monitor utility `/root/p3_browser_check_2`,
  exit 0 in 54 seconds, all 9 tests passed, including shipped template/CSS/module
  at 1100px and 360px, keyboard Enter/Escape, touch, focus return, literal
  objective, single-row ellipsis, stable textarea height, empty and unsupported
  absence. Raw ignored log: `p3-browser-2.log`. Owned command session 67778 exited
  with no remaining operation effects. UI input hashes are retained in the
  ignored `p3-browser-2-brief.txt`. P2 fixed its compilation blocker before this
  fresh check; no P3 test assertion was weakened. This remains precommit local-CW
  preparation evidence.
- Architect resolved the hung optional-read edge through CW
  `162f2ace125c5324cc30f70f18971b0415651cd0`: client.goal reuses its existing
  request deadline/controller at min(readDeadlineMs, transcriptDeadlineMs/2),
  currently 10 seconds. P3 adds no timer/controller/shared sync API.
- Updated focused Go/shipped-client Node check passed 12 tests, 0 failures,
  1 optional geometry skip against local CW162f2ace/p2-check.mod. It exercises
  the actual client deadline with an abort-ignoring fetch, healthy transcript
  application, parent cancellation, late response fencing and one request per
  cycle; also policy desired/pending, idle gate, explicit same-setting retry,
  no automatic POST replay, stale setting read retirement and separate native
  view/policy capability markup. The existing Go shipped-asset/temp-module
  pattern and Node mock timers are reused.
- Existing composer handoff contract passed from its required web cwd, including
  new pending-Stop re-enable protection. Extracted VM fixtures were extended with
  all new optional goal/policy/invalidation collaborators; no product behavior was
  weakened to satisfy the fixtures. A first invocation from repository root failed
  because that older test reads static/app.js relative to cwd; the owning Go
  runner uses the web cwd, which is now used for the focused command too.
- Repository-Nix `gofmt -w portal/internal/web/goal_browser_test.go` and
  `node --check portal/internal/web/static/app.js` completed successfully.
- Final real-pin quick Go batch passed (2.803 seconds of tests):
  `TestGoalViewProjectionAndBrowser` (12 Node pass, 0 fail, 1 unchanged optional
  geometry skip), `TestSessionPreparationShippedBrowserHTTP` managed=false/true
  (real handler admission/replay/retained optional pointer for absent/true/false),
  `TestBrowserAssetVersionsForRetryAndQuestionUI`, and
  `TestShippedBrowserClientMatchesSessionAPI`. Run via repository Nix:
  `go -C portal test -mod=readonly ./internal/web -run
  ^(TestSessionPreparationShippedBrowserHTTP|TestGoalViewProjectionAndBrowser|TestBrowserAssetVersionsForRetryAndQuestionUI|TestShippedBrowserClientMatchesSessionAPI)$
  -count=1 -v`, with absent provider catalog. No temporary modfile.
- Final preparation browser contract script passed 40 cases from the web cwd,
  covering new true/false frozen replay, old/imported absent-off exact bytes+ID,
  invalid/mixed record refusal retaining storage, explicit Pi switch/native
  reset classification, recovery checkbox consent, plan draft false retention,
  and member-source fork false/omission.
- The first real-pin batch stopped before tests on P2's new helper import cycle;
  returned to P2, which removed the cycle through its existing lower-layer sealed
  target reader before the above successful batch. No P3 assertion was weakened.
- `git diff --check` passed before commit. All P3 writing passes, commit,
  publication and affected postcommit checks are complete. Independent review
  and combined native/package integration remain with lead.

## Documentation placement and text

Browser goal usage, native thread accounting, controls and failed-save behavior
belong in `docs/workspace-portal.md` for portal users. Backend/native contracts
remain with their P1/P2 owners. This record owns temporary source/check/history
and root evidence; the product page does not contain test campaigns or rollout
claims. Lead supplied the direct writing-skill pass for native UI/controls/Stop copy;
its exact changes were applied and affected goal checks passed. The idle/pending
automatic-setting text also received the lead's final direct pass.
Creation text and CLI preview exclusion also received the lead's direct pass;
all exact approved copy is applied. Public CLI preview emits no receipt-private
automatic-goals flag. These copy checks preceded the committed checkpoint below.

## Temporary data

Pinned Nix browser inputs were resolved through this repository's flake and
rooted on the local machine/store before use:

| Root beneath this session | Exact output | Consumer / release condition |
| --- | --- | --- |
| `gcroots/p3-browser/playwright` | `/nix/store/fg778x0631ld4xd8fim2kbvxll5715xp-playwright-test-1.59.1` | Focused P3 browser check; remove owned root after completed browser evidence and no retry consumer. |
| `gcroots/p3-browser/browsers` | `/nix/store/f0rap655j6wmqbfvqdw445kwcxkxwf7n-playwright-browsers` | Same P3 check/retry boundary. |

Both destinations were verified Git-ignored and untracked; registered protection
was verified with `nix-store --query --roots`. No root/output is a deployment.
No peer root is owned or eligible for removal by P3. Raw logs and the utility
brief are ignored local artifacts; no large P3 build/VM directory was created.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/>.

P3 browser input roots were released after its completed checks and watcher
command quiescence. Exact owned symlink targets were rechecked, only the two
session-owned root links were removed, and query confirmed no P3-browser roots
remain. No store output or peer root was removed. Raw logs/briefs remain for the
independent review consumer; final integration must use its own rooted inputs.

## Held-idle setting Retry follow-up

Architect/P2 found that Stop leaves execution recovery held while a pending
policy still needs its explicit Retry. The narrow backend setting-only purpose
accepts verified interactive+idle exact lead without releasing RecoveryStore
permission. P3 changed only its goal-policy `canChange` predicate to permit that
state, retaining GoalPolicySupported, idle, interactive, nonarchived and current
binding checks. Native goal Edit/Resume and ordinary admission are unchanged.

The focused check mounts the actual app callbacks with executionHeld=true and a
pending desired policy. Retry is enabled; its exact same-choice POST completes;
executionHeld remains true, native Edit/Resume remain disabled, and archived
settings stay disabled. Direct repository-Nix Node result: 11 passed, 0 failed,
3 unchanged optional shipped-module/browser cases skipped. Earlier real-pin
module/deadline/HTTP and geometry evidence remains scoped above. No new native
or browser run, UI prose, refresh controller or operation was introduced. Source
was unstaged at that precommit checkpoint and is included in P3 commit 8e4fb5a9.


## Committed checkpoint before workspace activation

- Exact P3 parent/head:
  `902ee21a641454172388ac6555d9573e48ff941c` →
  `8e4fb5a9a9e2a86a0e1591fe4cefa207d62f66c8`.
- Repository/branch: `git@github.com:aither64/dev-workspace.git`,
  `refs/heads/2026-12-10-codex-goals-support`. Fresh `git ls-remote` equality was
  checked after ordinary SSH publication. This is published, not merged.
- Commit: `portal: expose native goals and automatic goal preferences`, ordinary
  `git commit -F /tmp/2026-12-10-codex-goals-support-p3-commit.txt`. No declared
  hook framework or configured hook path was found; standard hooks were preserved
  and no bypass flags were used. No rebase/reset/stash.
- Exact staged/committed inventory (16 files, +983/-45):
  `docs/workspace-portal.md`;
  `portal/internal/web/browser_asset_versions_test.go`;
  `portal/internal/web/composer_handoff_contract_test.cjs`;
  `portal/internal/web/goal_browser_test.cjs`;
  `portal/internal/web/goal_browser_test.go`;
  `portal/internal/web/preparation_browser_contract_test.cjs`;
  `portal/internal/web/preparation_browser_http_test.cjs`;
  `portal/internal/web/preparation_browser_http_test.go`;
  `portal/internal/web/read_cycle_browser_test.cjs`;
  `portal/internal/web/static/app.js`;
  `portal/internal/web/static/goal-ui.js`;
  `portal/internal/web/static/preparation.js`;
  `portal/internal/web/static/style.css`;
  `portal/internal/web/templates/automatic-archival.html`;
  `portal/internal/web/templates/index.html`;
  `portal/internal/web/templates/session.html`.
- Complete P3 history is this one logical source/UI commit. No superseded P3
  approach, pin stream or transitional migration commit remains. P3 did not
  import/cherry-pick the old full branches. Schema 6 is the first unmerged,
  unreleased and undeployed Codex browser request envelope with an own explicit
  boolean. Supported old 2/3 exact-body/ID absence and Pi 4/5 remain; no goal-state
  or database migration was introduced. Independent whole-branch history and
  migration conclusions remain the lead/reviewer's responsibility.
- Precommit evidence remains attributed above. Postcommit quick checks were
  deferred for the explicit prepared-update pause. No claim that they passed on
  8e4fb5a9 is made yet.
- Both owned verification utilities `/root/p3_browser_check` and
  `/root/p3_browser_check_2` are completed; their command effects were joined.
  All ordinary command sessions are settled, including the two readonly
  dev-session current calls that waited on the profile transition lock and then
  both printed the exact bound slug. No active child/command/resource claim.
  Browser roots were already released, raw review logs remain.

After activation, verify current identity, head/working tree, P5's effects and the
real CW pin before any retry. The intended affected quick batch is:

```sh
nix develop --command env DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/p3-absent-provider-catalog \
  go -C portal test -mod=readonly ./internal/web \
  -run '^(TestSessionPreparationShippedBrowserHTTP|TestGoalViewProjectionAndBrowser|TestBrowserAssetVersionsForRetryAndQuestionUI|TestShippedBrowserClientMatchesSessionAPI)$' \
  -count=1 -v
```

Run the preparation contract script from `portal/internal/web` through the
repository Nix environment if the committed input/changed-source assessment
requires it; its last precommit run passed 40 cases. Reuse unchanged browser
geometry and native results in their actual proven scopes. Do not start a new
geometry/native campaign for confidence. Final independent review and any
combined native/package integration remain lead-owned and separately sequenced.

Communication uncertainty at pause: report_to_lead message ID
`a334112013504acbb0b22d10083ab194` (Git-window return + published checkpoint)
was attempted twice with identical content; both calls said delivery could not
be confirmed. No new message ID was used. The Git effects are independently
settled (fresh remote equality and empty index). P3 holds no further Git window;
lead should inspect this checkpoint before assigning the next writer. Reconcile
that same report ID after activation if needed; do not infer failed delivery or
send a duplicate under a new ID.


## Post-activation final quick evidence

Resumed from the saved checkpoint without replaying Git. Identity command printed
`2026-12-10-codex-goals-support`, both inherited identity variables were absent,
HEAD was 8e4fb5a9, index empty, and only the seven known P5 paths were dirty.
Fresh SSH feature equality still showed 8e4fb5a9 at that observation. The real
module/flake pin remained CW162f2ace; all web/dependency source inputs matched
HEAD before the check. Lead explicitly recognized the published commit/window
return and requested only the saved affected Go batch.

The exact saved command above completed exit 0. Go reported 2.916 seconds of
tests: `TestGoalViewProjectionAndBrowser` 13 Node passed, 0 failed, 1 unchanged
Playwright geometry case skipped; `TestSessionPreparationShippedBrowserHTTP`
managed=false and managed=true each passed the absent/true/false goal-choice,
provider, exact replay and changed-consent conflict checks;
`TestBrowserAssetVersionsForRetryAndQuestionUI` and
`TestShippedBrowserClientMatchesSessionAPI` passed. No modfile or native run.
Owned command session 45269 exited; no operation/child remains active.

P5 concurrently committed 775195422aace70534c4ff3761acb22195b135af. Its entire
diff from 8e4fb5a9 is exactly docs/codex-providers.md,
docs/worker-provider-settings.md and five portal/cmd/workspace-portal provider
source/test files. Web and all imported backend/pin inputs used by the P3 batch
were verified unchanged across those heads. The passing batch is therefore
attributed to P3's exact committed inputs and covers that unchanged web scope at
the descendant head, not a claim that every P5 path was tested. Final tree/index
are clean. Reuse earlier 40-case serializer, composer/read-cycle and 9-case real
geometry evidence within their proven scopes; no additional campaign was run.

The uncertain pause-time report a334112013504acbb0b22d10083ab194 was retried with
its exact ID/content after resume and again lacked an acknowledgement. Lead then
explicitly recognized the committed head and window return, so no further retry
or duplicate Git action is required for that event.


## Second prepared-update checkpoint

The next prepared workspace-update pause arrived after the successful postcommit
batch and packet save. No new development/check/Git operation was started after
that pause. All owned utility children remain completed; functions cell
g237:185 and CLI message command 96660 have now settled. There is no active
owned command, child or resource claim. Queued prompts and native goal state
were not changed.

Final report delivery is not certified: report_to_lead ID
`a334112013504acbb0b22d10083ab195` returned unconfirmed; Q confirmation ID
`bb61523f-3fce-4e51-8dec-ddfc3b45a57a` exited 1 with the explicit maintenance-held
message. Exact retry payloads/options are preserved in the ignored local
`p3-pending-reports.json`. Reconcile these same identities after activation only
if still needed; do not generate replacement IDs or replay Git/checks. The
checkpoint itself contains the full final packet and all passing evidence.
The earlier Git-window-return event is already recognized by lead.

Next action after activation: verify identity/current head and delivery state,
then reconcile the final packet reports if needed. No remaining P3 test run is
requested. P3 awaits lead acceptance and remains owner for any review fixes.


## Final delivery reconciliation

After the second activation, current identity again printed the exact bound
slug with both inherited identity variables absent. DW head remained
775195422aace70534c4ff3761acb22195b135af, with clean tree/index. No Git action,
check or child was replayed/restarted.

Both pending messages were retried from their saved exact payloads and IDs and
are now acknowledged:

- Q confirmation `bb61523f-3fce-4e51-8dec-ddfc3b45a57a`: CLI exit 0, native turn
  `01a25fb6-b3ea-7a11-a11a-32fa8113a418`, same client message ID, steered=true.
- Final lead packet `a334112013504acbb0b22d10083ab195`: report_to_lead confirmed
  native turn `01a25fb6-aa63-77a1-89db-77254184b131`, same client message ID,
  steered=true.

The local report file retains the payloads and receipt metadata. All commands
and functions cell g6:5 are complete, no active child/effect/resource remains,
and no further retry is needed. P3 remains ready for lead acceptance, with the
existing committed source/check packet and ownership of any review fixes.

## Stopped replay: deployed failed-turn timing composition

P4 dispatched the bounded P3 source resolution under lead-accepted design
`P4 preservation of the selected deployed source` (design.md:974+). At the stopped
replay, HEAD was `af1e395794876f836c8aa02dffd8107769999ee5`, containing installed
DW `57aebea9033e3dd683e9563e57801ff4593c814a`, refreshed pin and consolidated P2
fixture. Patch base was original P2
`902ee21a641454172388ac6555d9573e48ff941c`; applying original P3
`8e4fb5a9a9e2a86a0e1591fe4cefa207d62f66c8` left only index/session templates
unmerged. This is a material composition with installed behavior, not a claim
that the replay is patch-equivalent to the original P3.

Resolution changed four working-tree files only. Index retains preparation.js
v8; session retains the full P3 goal dialog. Session/index/automatic-archival now
all select app.js v104, newer than both input v103 assets. The existing
browser-asset regression's predecessor threshold is 103. No whole-side checkout
was used. Auto-merged app.js/read_cycle_browser_test.cjs needed no edits: comparison
with original P3 showed exactly the installed completedTurn/failedIdle timing
projection and two installed failed-turn regression cases in addition to the P3
goal read/cancellation/UI. All selected-conversation goal composition was kept.

Resolved working-source Git blob identities (read-only `git hash-object`, no -w):

| Assigned path under portal/internal/web | Blob |
| --- | --- |
| templates/index.html | `1928c8c7086abd908aa849b6d653f3496604cb0a` |
| templates/session.html | `54fd409cdc7bcb29626a93fa825e1e7ed6426579` |
| templates/automatic-archival.html | `6cfe6a1140ff918cb39ffc8bfecc980988a8f0f4` |
| browser_asset_versions_test.go | `205aea27f412c4e3c32860dfd6700e103fa61102` |
| static/app.js (auto-merge preserved) | `73d3ce61c794d88a25d225b1289d1da0c9f4e068` |
| read_cycle_browser_test.cjs (auto-merge preserved) | `98aa7e7ad69e1c7eebec7c3f55ab83333f3ccd68` |

Existing affected checks passed against these working sources in the repository
Nix shell:

```sh
nix develop --command bash -e -c 'node --test portal/internal/web/read_cycle_browser_test.cjs
env DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/p3-absent-provider-catalog go -C portal test -mod=readonly ./internal/web -run "^(TestGoalViewProjectionAndBrowser|TestBrowserAssetVersionsForRetryAndQuestionUI)$" -count=1 -v'
```

Read-cycle: 44 passed, 0 failed, including failed native thread matching idle
timing while preserving the system error and hold. Goal/shipped optional-read:
13 passed, 0 failed, 1 unchanged optional geometry skip; asset-version check
passed. Go package reported 0.656 seconds. Diff whitespace check passed and no
conflict markers remain in the three templates. No native/geometry campaign,
additional framework, prose rewrite or source outside the assigned boundary.

All original unmerged index stages were verified unchanged after source edits:
index stage 1/2/3 are 9b8688b9 / 9dabe230 / aa017565; session stage 1/2/3 are
d6fd5b1a / fc32213c / 882bd8a5. P3 did not stage, commit, rebase or push anything.
Owned command session 2197 exited 0 with no active child/effects. P4 received
resolution delivery ID `e448e892-a66c-43b7-bd27-cdf5d05bdd2e` and may now stage and
continue its stopped replay. Lead completion report
`a334112013504acbb0b22d10083ab197` was acknowledged. Final replayed head, four-range
history/input graph and independent review remain P4/lead-owned; preserve the
original P3 and deployed baseline provenance above.

P4 accepted the supplied resolution, sampled and staged the four changed paths,
and replayed P3 as `e5cec38bb0b724f3fa1afbb1aea374290a296608`, exact parent
`af1e395794876f836c8aa02dffd8107769999ee5`. Read-only Git inspection verified this
commit/parent and its same 16-path P3 inventory. P4 reports no additional UI
edits, retains Node 44 / focused Go 0.656-second evidence, and owns subsequent
provider conflict resolution and final composition. No P3 check or Git mutation
was repeated. P3 waits for a concrete new UI gap or review finding; no new
package was accepted. This replayed P3 head does not replace the original or
installed-baseline provenance; final G and four-range evidence still follow
from P4/lead.

## Returned G2 CI: two P3 fixture failures, diagnosed before edits

Owner0 handed back exact G2 `086bf738e41749e26daeda1ee6db10810ec27df2`, GitHub
run `48554793372` attempt 1 / Essential job `149180996797`, step 7. Existing raw
log `p2-ci-48554793372-149180996797.log` lines 30410–30423 and 34349–34352 records:

- `TestPiForkDialogInheritsSettingsAndSelectedRedirect`: extracted fork handler
  VM in `pi_fork_contract_test.cjs` lacks the real exported
  `automaticGoalsCreationFields`. The production helper exists in app.js and
  correctly omits unsupported/missing destination controls. Proposed fix is to
  import/bind that actual helper in the existing sandbox, preserving exact Pi
  request-body omission and selected-member redirect assertions.
- `TestSessionPreparationIndexMakesOnlyNewSessionNameOptional`: index assertion
  in `preparation_test.go` pins `/static/preparation.js?v=7`; actual index retains
  durable recovery controls and correctly selects v8 for the new serializer.
  Proposed fix changes only this index expectation to v8. The distinct creation
  progress page still selects v7 and its separate assertion remains appropriate.

Read-only diagnosis verified clean/index-empty G2 and existing source/log inputs.
P4 confirmed these two test paths are disjoint, but retained the lead's current
CI source hold. No source edit or local/CI/native test was started. Lead reports
`a334112013504acbb0b22d10083ab199` (diagnosis/proposal) and `...ab200`
(P4-confirmed hold/window dependency) were acknowledged. Wait for explicit lead
source-only release; P4 owns stage/fold/index. Once released, use exactly the two
failing ordinary Go tests as the bounded check, return source blobs/effects, and
leave P2's separate main_test.go protocol-fixture failure to owner0. This record
makes no product defect or test pass claim for the still-unfixed harness inputs.

Lead released the exact two-file source-only correction after the diagnosis.
Before edits, the existing helper export, extracted app fork section, missing
capability control/field omission, index recovery controls/asset, and distinct
creation-progress page/version were inspected together. The minimal edits are:

- `pi_fork_contract_test.cjs`: import the real app export
  `automaticGoalsCreationFields` and bind it into the existing sandbox. Exact Pi
  request-body omission, inherited provider behavior and selected-member redirect
  assertions are unchanged; no stub helper was introduced.
- `preparation_test.go`: update only the new-session index recovery assertion
  from preparation.js v7 to v8. The distinct creation progress-page v7 assertion
  and all recovery/text/name/ordering safeguards remain.

Tested input is G2 `086bf738e41749e26daeda1ee6db10810ec27df2` plus exactly those
unstaged test edits. Production UI/export/runtime/schema sources are unchanged.
Read-only source blob identities:
`pi_fork_contract_test.cjs` = `2d88ab91baf229a91e5c87207db85df959d75481`;
`preparation_test.go` = `d605cbabdbfc15431ce29ad0624b54348247f8b9`.

Exact failing-test rerun passed, exit 0 / Go package 0.258 seconds:

```sh
nix develop --command env DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/p3-absent-provider-catalog \
  go -C portal test -mod=readonly ./internal/web \
  -run '^(TestPiForkDialogInheritsSettingsAndSelectedRedirect|TestSessionPreparationIndexMakesOnlyNewSessionNameOptional)$' \
  -count=1 -v
```

Both tests passed (Pi fork 0.19s, index 0.01s). `git diff --check` passed; index
remained empty. Owned command 29414 exited 0 with no active child/effects.
No other suite, browser geometry, native fixture or CI retry was run. There is
no product/contract deviation, new wording, store or framework. P4 owns eventual
staging/folding after complete owner0/owner4 handoffs. P3 delivered stable message
`e948557f-f2ea-4c73-b9dc-b4ff9de226fe` to P4 and completion report
`a334112013504acbb0b22d10083ab201` to lead; both acknowledged.

## G3 review remediation: B1, I2 and provider browser fixture

Source-only base/head remains DW
`f991bc29705201792b7f6c79cf2844b5de26ec38`. Lead released exactly seven
paths after initial final review. P4 retains all index/folding/publication
ownership; no P3 Git mutation accompanies these corrections. Owner0's four
creation/activation files are concurrent, separate inputs and are not included
in this packet. No new package, schema, migration or dependency update is added.

- B1: the Pi page adapter now projects `CodexAutomaticGoalsSupported=false`.
  The package marker remains available for new Codex, Codex fork and plan
  destinations. Shared UI/serializer and strict Pi API are unchanged.
- The existing Pi hydration check now follows the actual Handler session route,
  shipped app and strict fork endpoint with goals1/reporting4 package markers,
  selected-member scope and redirect. The source's historical native/tracking
  fixture was already ready; its receipt now also says ready so the actual
  route serves the session page. The request keeps the real page's creation
  date. The browser opens the existing action menu before selecting Fork.
- The existing provider VM helper extraction inventories its five explicit,
  ordered unique declarations and binds the real
  `updateAutomaticGoalsCreation`. Neighboring model/provider initialization,
  the Pi VM serializer binding and preparation reset/frozen contracts were
  checked together. No substitute helper or weaker declaration guard is used.
- I2: authenticated transcript replacement still retires the old route/epoch,
  aborts pending goal work, clears the snapshot/editor and suspends the setting.
  The existing strip becomes a one-shot page reload action. The strict
  observation-identity mismatch path keeps its original invalidation. There is
  no automatic write, rebind, timer or native resume. Lead's final copy is
  inserted verbatim: “Conversation changed. Reload this page.” and “Reload this
  page to view automatic goal settings.”

Verification is attributed to the dirty G3 source plus concurrent owner0 inputs,
with real pinned dependencies and the absent disposable provider catalog:

- The six declared Node files from `nix/workspace-portal.nix:740`–754 ran in
  `nix develop`: **235 passed, zero failed/skipped**, 8.067 seconds body time.
  This includes all six previously failing G3 provider cases. Nine existing
  source assets and both affected goal/Pi test scripts passed syntax checks.
- Focused `TestGoalViewProjectionAndBrowser`: **14 Node passed, zero failed,
  one unchanged optional geometry skip**, Go test 0.54 seconds. New test mounts
  the shipped replacement seam and goal/policy views, proves pending-read abort,
  late-response retirement, cleared draft/no write, one reload, then fresh
  replacement active-goal observation and idle Stop enablement.
- Existing Pi VM fork/selected redirect passed, 0.16 seconds. Existing shipped
  preparation→real HTTP admission/replay passed for managed false/true,
  absent/true/false choices, 0.86 seconds.
- Final affected page/strict-API batch passed, Go package **0.967 seconds**:
  `TestForkAutomaticGoalsDestinationCapability` and
  `TestPiForkHTTPRejectsOverridesAndPreservesSelectedScope`. Real routes prove
  Pi lead/member omission and positive new Codex/fork/plan controls; strict Pi
  still rejects explicit true and false goal fields.

Preparation failures are retained without turning them into product claims.
`p3-review-quick.log` stopped before tests because package-generated
`review-editor.js` is absent from the source checkout. Its unchanged generated
build is outside these source checks. `p3-review-quick-2.log` records the passing
Node/goal/serializer checks and the initial page fixture reaching its running
creation receipt. `p3-review-page.log` then exposed an overbroad assertion that
the historical team fixture also offered new Pi creation; that capability is
separate. The final assertion checks the owning new Codex capability, and strict
Pi omission/refusal remains checked. `p3-review-page-2.log` records the pass.

Actual Pi hydration is assigned to fresh watcher
`/root/p3_review_pi_hydration`, selected from installed package
`127sqkky…`, catalog `4ae58b06…`, verification_watcher gpt-6-luna/low,
full_access/danger-full-access/never. It owns one focused Chromium/Firefox check;
its result and final source blobs/quiescence are recorded below when complete.
No broad Go, browser geometry, native product check or CI retry is authorized or
claimed. Earlier G3 all-25-Go/Ruby403/6606/session-smoke results retain their
original scope and SHA. Product documentation needs no additional change: these
corrections restore the accepted capability/recovery behavior, and the strip
itself provides the newly needed page-reload instruction.

Stable session URL:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/

### Completed source handoff

The focused actual-route browser check **passed**, exit 0, Chromium and Firefox,
Go package 10.000 seconds / total command 28.6 seconds. Raw output is retained in
`p3-review-pi-browser.log`. It ran once:

```sh
nix develop --command env \
  NODE_PATH=/nix/store/fg778x0631ld4xd8fim2kbvxll5715xp-playwright-test-1.59.1/lib/node_modules \
  PLAYWRIGHT_BROWSERS_PATH=/nix/store/f0rap655j6wmqbfvqdw445kwcxkxwf7n-playwright-browsers \
  PORTAL_BROWSER_TEST=1 DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/p3-absent-provider-catalog \
  go -C portal test -mod=readonly ./internal/web \
  -run '^TestPiForkHydratedSelectedMember$' -count=1 -v
```

Declared Node group (all six files, normal repository Nix environment):

```sh
nix develop --command node --test test/creation_acceptance_browser_test.cjs \
  portal/internal/web/read_cycle_browser_test.cjs \
  portal/internal/web/attention_browser_test.cjs \
  portal/internal/web/coordination_browser_test.cjs \
  portal/internal/web/resources_browser_test.cjs \
  portal/internal/web/codex_providers_browser_test.cjs
```

The final strict-API/page selector was
`^(TestForkAutomaticGoalsDestinationCapability|TestPiForkHTTPRejectsOverridesAndPreservesSelectedScope)$`
with `go -C portal test -mod=readonly ./internal/web -count=1 -v`, under
`nix develop --command env DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/p3-absent-provider-catalog`.
The prior passing goal/HTTP/VM checks retain identical relevant source inputs;
the subsequent changes affect only the B1 fixture/hydration paths. The declared
Node group was not repeated after unrelated fixture corrections.

Final owned files, relative to `portal/internal/web/`, and checked source Git
blob identities (no `hash-object -w`, staging or commit):

| File | Final source blob |
| --- | --- |
| `pi_workflows.go` | `47b2b16a62ee3e10a305461cd5bd43c343d5e83d` |
| `pi_fork_test.go` | `a1641f413ffc903d131b47ba7650b93f00e81384` |
| `pi_fork_hydrated_test.cjs` | `9c024edb66e82a7003e55736a61c34f19f311d3d` |
| `codex_providers_browser_test.cjs` | `71487a1343c82af6856fbc88986014953a18c2ce` |
| `static/app.js` | `f194792f101f8e088cd6db713b413c47a3ccfb26` |
| `static/goal-ui.js` | `9d3fd7cea16608e7a51a41a01100e4e3b89ba504` |
| `goal_browser_test.cjs` | `7d61260f5373c654bbfa5fa92d0bfa95db1d4aa9` |

Owned diff is seven files, +115/-26. `git diff --check` passed; HEAD remains
frozen G3, index empty. The only other dirty DW paths are owner0's four
explicitly separate creation/activation files. P3 did not edit or stage them.
No version/pin, stored body/schema or migration changes are introduced by this
remediation; earlier first-unreleased schema6 and old2/3/Pi4/5 provenance above
is unchanged. No obsolete remediation history exists: all changes remain
source-only for P4's later logical fold.

All P3 command sessions have exited, the fresh watcher has finished and reports
no surviving effects. The two session-owned temporary browser GC roots under
`gcroots/p3-review-playwright/` were verified before use and removed after the
browser check. Raw logs remain disposable; this Markdown preserves results and
preparation diagnoses. No native effects, live goals, queued prompts, lifecycle
operations, Git mutation or CI retry occurred. Remaining ownership is lead
acceptance, P4 fold/publication, then required final committed review/checks and
the separately held package/native work. P3 has no further package queued.

Lead completion report `ac7c21ea-103b-4ee2-b39c-9cc970a2b305` was acknowledged.
P4 complete-packet delivery `ac7c21ea-103b-4ee2-b39c-9cc970a2b306` was
acknowledged, receipt turn `01a2605c-01ee-7311-8d35-dfac3f3a24f5`; delivery
command 99633 exited 0. No uncertain report or command effect remains.

### I2 accessibility acceptance correction — current complete packet

Lead accepted B1, its actual-route/browser evidence and the provider helper
correction, then identified the strip's inherited dialog ARIA metadata in reload
mode. Only `static/goal-ui.js` and `goal_browser_test.cjs` changed in this follow-up.
Rendering now removes `aria-haspopup` and `aria-controls` for the reload action;
ordinary goal mode sets `dialog` / `goal-dialog`. No template, label, route,
generation, write or reload behavior changed. The existing replacement case now
checks ordinary dialog semantics, removal on replacement and after late reads,
and restoration with the fresh binding.

In the repository Nix environment, both changed files passed `node --check`.
The focused replacement selector first passed (one test, 0.250 seconds). The
final affected `goal_browser_test.cjs` file then passed **12 tests, zero failures,
three skips**, 0.451 seconds. Two client-module cases require the shipped-module
fixture and one requires browser geometry; their earlier attributed passing/
optional evidence is preserved, and no Go/browser rerun was performed. Final
command/output: `p3-review-aria-final.log`.

```sh
nix develop --command bash -e -c 'node --check portal/internal/web/static/goal-ui.js
node --check portal/internal/web/goal_browser_test.cjs
node --test portal/internal/web/goal_browser_test.cjs'
```

The following table **supersedes the prior source table for P4 folding**; the five
accepted B1/CI/app blobs remain identical. Base/HEAD remains
`f991bc29705201792b7f6c79cf2844b5de26ec38`; total owned seven-file diff is now
**+132/-27**. `git diff --check` passed and index remained empty.

| File under `portal/internal/web/` | Current checked source blob |
| --- | --- |
| `pi_workflows.go` | `47b2b16a62ee3e10a305461cd5bd43c343d5e83d` |
| `pi_fork_test.go` | `a1641f413ffc903d131b47ba7650b93f00e81384` |
| `pi_fork_hydrated_test.cjs` | `9c024edb66e82a7003e55736a61c34f19f311d3d` |
| `codex_providers_browser_test.cjs` | `71487a1343c82af6856fbc88986014953a18c2ce` |
| `static/app.js` | `f194792f101f8e088cd6db713b413c47a3ccfb26` |
| `static/goal-ui.js` | `20ec84a49b43426adffe41d87d95f3fc82eea7b2` |
| `goal_browser_test.cjs` | `597f5690de1623152cbb9c038015dff9e544b134` |

The accepted 235-Node/Pi Chromium+Firefox/positive Codex/strict API results and
original preparation failures above are preserved without reruns. Commands
5940 and 58791 exited 0; no child or command remains active. No roots, native
effects, Git/index changes, new schema/migration/prose or additional package
were introduced. Lead acceptance and P4's released fold remain the next step.

Updated lead report `ac7c21ea-103b-4ee2-b39c-9cc970a2b307` and P4 delivery
`ac7c21ea-103b-4ee2-b39c-9cc970a2b308` were acknowledged. Delivery command
26116 exited 0 (receipt turn `01a2605f-8d6e-7533-bc58-c778e824cbe7`); no
uncertain message or active command effect remains.

## Postdeployment manual goal UI — package 279a / UI7955

New complete package accepted after prior P3 work was accepted and terminal.
Verified session `2026-12-10-codex-goals-support`, DW base
`6077035f0748ddaaf4db91b0666460e640310091`, live retained member4
gpt-6.1-sol/xhigh/workspace_write. Architect's complete brief in design.md
“Postdeployment goal access and manual creation — package 279a” and current
state own scope. Lead reassigned DW UI to P3; owner0 owns CW create and returned
the frozen three-file ordinary-lead routing correction. No Git/index/pin,
build/eval/deployment or live goal/settings/input action is in this source window.

Nine owned paths are source-ready and frozen awaiting P4's exact dependency
return: goal-ui/app modules; session template plus index/archival app key only;
existing goal browser Go/CJS and asset-version tests; Session goals paragraph.
No CSS change is justified by source inspection: existing responsive composer
rules wrap its action group. The held browser check will assess actual geometry.

The view uses explicit create/edit modes. A validated null/current idle snapshot
reveals Set goal immediately after Queue next; unknown/failed reads cannot enable
it. Opening creates no effect. Save rereads the same captured thread/null and
sends one `{action:create, expectedGoal:null, expectedThreadId, objective}` with
budget omitted for blank creation input. Existing edit unchanged/null budget
semantics remain. Remote appearance/conflict/unavailability/unknown write retains
the draft, with no automatic POST replay or conversion to Edit. Replacement still
retires drafts and offers page reload. Zero null row, single unavailable summary,
existing focus/Stop/refresh owner and held/read-only gates are preserved.

General usage/budget copy was removed from the main dialog. The optional budget
field retains its configured-default explanation and aria-describedby and uses
the lead's exact final accounting sentence. Main writing pass approved Set goal,
generic Cancel and the exact new Session goals paragraph; other user-facing
notices/facts are unchanged. Cache identities are goal module2 at both imports
and common app106 at all three templates. CSS remains39 on the session page.

Required focused test source is prepared: null/create/positive or omitted budget,
Unicode validity, busy/held/nonidle refusal, remote/complete goal, failed/wrong
thread read, retained unknown draft/no replay, cancellation/replacement/focus,
plus the existing shipped-client fixture through actual ordinary-lead HTTP.
The latter reuses plan/goal fixtures inside the existing goal-browser test;
only its null-capable fake Set initialization is added. Normal mode passes a
required shipped module and HTTP origin, then checks exactly one native user/
active/default-budget write; a silent integration skip cannot pass that check.
It also tests existing-goal and wrong-thread conflict. Lead accepted this scope
as the create consumer, so no duplicate DW fixture is needed from owner0.

Go formatting and diff checks passed. No Go/browser/build/Nix eval has run in
this package while P4's dependency inputs are mutable. Ambient Node is absent;
syntax and the one normal-mode check batch will run in the repository Nix
environment after exact pin release. Planned selector (five-minute outer bound):

```sh
nix develop --command env PORTAL_BROWSER_TEST=0 \
  DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/p3-absent-provider-catalog \
  go -C portal test -mod=readonly ./internal/web \
  -run '^(TestScopedGoal|TestGoal|TestShippedBrowserClientMatchesSessionAPI|TestBrowserAssetVersionsForRetryAndQuestionUI)' \
  -count=1 -v
```

The selector includes returned route test
`TestScopedGoalOrdinaryLeadClientUsesSessionAPI`. Syntax checks cover changed
goal-ui/app/CJS. Real browser remains held until all intended source is committed,
quick checks pass and affected review is accepted. Its existing fixture is
extended for composer parent/order, zero row height, keyboard/touch/focus, field
help and no overflow; no new runner, layout framework or backend branch exists.

Protected inputs were verified byte-identical after source prep:
`server.go`, `server_test.go`, `goals_test.go`, `style.css`, `preparation.js`
(SHA256 inventory `p3-279a-protected.sha256`). App is byte-identical apart from
the two goal child imports, protecting its image/composer/reset/native behavior;
baseline SHA256 `3a09835f2edfd796a790f94198eecab53e9c3243eb7d5d03cca2259d94cc7ac7`.
The complete image dialog block is unchanged, SHA256
`c8defcff68b81d3795df512b4c6c4fd0659f64ad02b339bd406cdf947b0f84fe`.
No native API, goal state/policy/schema, marker, package contract or dependency
file is changed by P3. User-reported alias404 has its independently owned routing
receipt and is not misrepresented as native unavailability.

Source-ready report `ac7c21ea-103b-4ee2-b39c-9cc970a2b313` acknowledged; lead
accepted for pin sequencing and kept quick checks held. Owner0 contract
clarification confirmed no deviation. Peer delivery
`ac7c21ea-103b-4ee2-b39c-9cc970a2b314` acknowledged, command69769 exited0.
P3 currently owns no running command/child/effect. Next dependency is P4/lead's
exact-pin return; no new package is implicitly queued.

### UI7955 final normal-mode quick and source return

Lead released the final normal-mode quick after P4 returned both publication/pin
windows. Tested DW source base/HEAD remains
`6077035f0748ddaaf4db91b0666460e640310091` with frozen routing3, UI9 and
dependency5 changes. Exact real CW is
`0c261a3ff87ebaa6c76f08dc4d4651723c71774c`, Go module
`v0.0.0-20261211143957-0c261a3ff87e`, NAR
`sha256-qN0nKQBVvJNv/CPiynpZKZwuSeliapURVJUYti+//LI=`, vendor hash
`sha256-bTePgxdpktQOSF2WH0aYHkl0JpuEtgfBiYkqF/ZlMW0=`. Dependency bytes were
inventoried before execution and verified unchanged afterward; there was no
replace/modfile or mutable CW source input. P4's owning pin/topology/CI results
remain independently attributed, not rerun by P3.

One full declared selector ran under a five-minute outer timeout, after changed
app/goal module/CJS syntax checks, in normal `nix develop` with
`env -u PORTAL_BROWSER_TEST`, absent disposable provider catalog and
`-mod=readonly`. No actual Playwright run occurred. All 12 selected Go tests
executed:

- `TestBrowserAssetVersionsForRetryAndQuestionUI`
- `TestGoalViewProjectionAndBrowser`
- `TestGoalPolicyUnmarkedPanelUsesDeclaredCapability`
- `TestGoalPolicyPendingCheckpointRequiresExplicitSameChoiceAndPositiveACK`
- `TestGoalPolicyChangedDesiredStateNeverClearsPending`
- `TestGoalPolicyPendingRetryPreservesExistingStopExecutionHold`
- `TestScopedGoalPendingPreferenceAllowsReadsAndSafetyOnly`
- `TestScopedGoalHTTPUsesSelectedLeadAndTrustedOrigin`
- `TestScopedGoalOrdinaryLeadClientUsesSessionAPI`
- `TestGoalCallbackRuntimeEXAvailableAfterRealSendAcceptance`
- `TestGoalCallbackEXSerializesWithActualClearAndStopHTTP`
- `TestShippedBrowserClientMatchesSessionAPI`

Initial Go batch was **11 passed / one failed**, package 4.093 seconds; raw log
`p3-279a-quick.log`. The single failure was the new CJS wrong-thread HTTP predicate
expecting adapter-internal `goal_conflict`. The public CW handler intentionally
rejects an independently mismatched expected thread before the writer with
HTTP400 `invalid goal change`; its existing create test explicitly owns that
contract. The ordinary-lead null→Set→create and existing-goal conflict had already
passed. This was a test expectation error, not product/native failure. The first
Node fixture reported 19 passed / one failed / one intended geometry skip.

Corrected only that owned CJS predicate to `error.status === 400`; no production,
route, decoder, adapter or native change was needed. Lead sampled and accepted
the diagnosis. Syntax checks plus the **affected existing goal Go fixture only**
then passed: Go package **1.009 seconds**, Node **20 passed / zero failed / one
intended optional Playwright skip**, 0.757 seconds. Raw result is
`p3-279a-quick-fix.log`. The other 11 passing tests retain their original 4.093s
batch attribution. No full-group confidence rerun was performed.

Both runs used this invocation structure (second run's selector is
`^TestGoalViewProjectionAndBrowser$`):

```sh
timeout 5m nix develop --command bash -e -c 'node --check portal/internal/web/static/app.js
node --check portal/internal/web/static/goal-ui.js
node --check portal/internal/web/goal_browser_test.cjs
env -u PORTAL_BROWSER_TEST DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/p3-absent-provider-catalog \
  go -C portal test -mod=readonly ./internal/web \
  -run "^(TestScopedGoal|TestGoal|TestShippedBrowserClientMatchesSessionAPI|TestBrowserAssetVersionsForRetryAndQuestionUI)" \
  -count=1 -v'
```

The mandatory shipped-module/ordinary-lead HTTP integration executed, with no
silent skip: real GET null, view's explicit Set/Save, one scoped user-origin
active write with omitted budget, then existing-goal conflict and wrong-thread
refusal. The Go fixture confirms exactly one native Set and the saved objective/
status/default budget. The returned legacy/noncanonical route test and full
shipped-client API contract also executed and passed. Pure UI cases cover null
row/control gating, empty create form, Unicode/budget validation, held/nonidle/
busy, existing/complete goal, read failure/changed thread, draft retention/no
replay, cancellation and reload. Existing edit/Stop/deadline/cancellation cases
remain passing. These are isolated typed fixtures, not native product effects.

Final nine owned source blobs (relative to DW; unchanged after the affected pass):

| File | Final blob |
| --- | --- |
| `docs/workspace-portal.md` | `3ce7534b902274620df0ab784038baf755651fd5` |
| `portal/internal/web/browser_asset_versions_test.go` | `a7c8aee985dc89310d10b015fa6cc25ca149cd73` |
| `portal/internal/web/goal_browser_test.cjs` | `b6c0c9dc7e203a4a8f3a8f5ede0b7b338d389e22` |
| `portal/internal/web/goal_browser_test.go` | `5559b8ba811a2afb27922bad79911466cbb57f63` |
| `portal/internal/web/static/app.js` | `ea0fcd708e157c0e0b219810f972850015eff96d` |
| `portal/internal/web/static/goal-ui.js` | `c299585b1f28e7ff892f0deef0ad2252c394331b` |
| `portal/internal/web/templates/automatic-archival.html` | `eb00c81caa3ba83041c4a8e5027c29c4bad3d4d8` |
| `portal/internal/web/templates/index.html` | `9170895e9e808979c28e8ecca2b1fb74c87150b2` |
| `portal/internal/web/templates/session.html` | `4a428e4e5a2495e80ea566014775fc70ff4b27e3` |

Owned diff is +242/-38 in nine files. Index is empty, HEAD unchanged, whitespace
check passed; P3 performed no Git mutation. The source window and capacity are
returned for P4's final logical fold/consolidated pins and affected review.

Frozen fingerprints all match. Route3/style/preparation inventories are in
`p3-279a-protected.sha256`; dependency5 inventory is in
`p3-279a-dependencies.sha256`. P4's `dirtyProtectedBefore` inventory also matches
every entry except the intentionally corrected CJS predicate. In particular,
three native files remain exact:

| Protected native source | SHA256 |
| --- | --- |
| `portal/cmd/workspace-portal/goal_product_native_test.go` | `3406a04cbf68e2217a92e663462bd07f7b3069ee71348d727565762cb5f506e3` |
| `portal/internal/workspacecodex/goal_budget_native_test.go` | `153e97fbc1db5962f2076598e1b452efb805f3dd034cfa2915ae6b61ce77d766` |
| `portal/internal/workspacecodex/goal_policy_native_test.go` | `04e79da8e9bd1dee12fcee7935ab15d29427478eb4ff7d1eb6549ec502197651` |

App's only changes remain the two child URLs; image dialog, creation/reset,
CSS/preparation and native3 are protected. Product copy scope is exactly the
lead-approved Set goal/Cancel, field-local budget text and four-line Session goals
addition; other wording remains. No framework/backend-name branch/polling/store,
schema/migration, policy, native version or dependency edits were added by P3.
Browser geometry is still unverified for the new button and held until committed
quick-pass source and affected review; prior image/geometry/native results retain
their earlier input attribution and are not relabeled as this manual-create pass.

Command sessions12461 and23954 exited1/0 respectively; all output was joined.
No P3 child, command, root, server, live goal/settings/input action or uncertain
effect remains. No additional package is queued. Stable session URL remains
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/

Final completion/window-return report `ac7c21ea-103b-4ee2-b39c-9cc970a2b317`
and P4 complete-packet delivery `ac7c21ea-103b-4ee2-b39c-9cc970a2b318` were
acknowledged. Delivery command2228 exited0, receipt turn
`01a26595-3f11-76b0-9ebf-8be80db722f1`. No report or command is uncertain.

## After-review manual-goal browser preparation only

Prepared ignored/untracked `p3-279a-browser-after-review.sh`, reusing the existing
`p2-dec11-browser-check.sh` environment and goal test harness. **Not executed.**
Only `bash -n` ran and passed; no browser, Go, Nix evaluation/install/download,
build, source/dependency/index mutation or live/native operation occurred.
DW remains clean at exact final HEAD
`c2cf1cb61ce94a8d7606c153e4dc32efc1f921c1`, tree
`963d95d49d3427adefcad4b34f1493a292f35a23`, matching CW0c261a3/module
`v0.0.0-20261211143957-0c261a3ff87e`. Reviewer0's final review6e0383 remains a
lead-owned execution prerequisite; preparation does not release the command.

Later launcher argv is exactly:

```text
["/run/current-system/sw/bin/bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-12-10-codex-goals-support/p3-279a-browser-after-review.sh"]
```

Canonical cwd is
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-codex-goals-support/dev-workspace`;
the script changes to that literal path. Its one check argv is:

```sh
timeout --signal=TERM --kill-after=10s 180s /run/current-system/sw/bin/nix develop \
  --no-update-lock-file --no-write-lock-file --option allow-import-from-derivation false \
  --command env \
  NODE_PATH=/nix/store/fg778x0631ld4xd8fim2kbvxll5715xp-playwright-test-1.59.1/lib/node_modules \
  PLAYWRIGHT_BROWSERS_PATH=/nix/store/f0rap655j6wmqbfvqdw445kwcxkxwf7n-playwright-browsers \
  PORTAL_BROWSER_TEST=1 DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/p3-absent-provider-catalog \
  go -C portal test -mod=readonly ./internal/web -count=1 -timeout=3m -failfast -v \
  -run '^TestGoalViewProjectionAndBrowser$'
```

The command has a three-minute outer check bound and Go timeout, with at most
ten seconds for forced timeout cleanup. Prior harness geometry was about five
seconds; setup/compilation is separate and bounded. No timing success is claimed.
Guards require exact HEAD/tree and clean source/index before and after the
attempt, exact module declaration, present pinned Playwright files/Chromium,
and fresh ordinary root queries proving an existing registered, live filesystem
root for each shared output (transient `/proc`/`sys`/`dev` references alone do not
qualify). Missing/unprotected outputs refuse without substitutes or new roots.

Preparation inspected only the two existing outputs and ordinary root queries:
modules `fg778x…` retain registered shared roots including the Oct15 performance
session's `playwright-tools`; browsers `f0rap…` retain the Oct16 request-fix
session's `menu-baseline-browser-tools` root. Their owners/links were preserved.
Other existing root references were left intact. No new resource was rooted or
shared data removed.

One fresh log `p3-279a-browser-after-review.log` is reserved without clobbering;
any pre-existing log/result/temp result refuses a second attempt. Final numeric
status is written completely to `.exit.tmp`, then published by non-clobbering
atomic rename to `p3-279a-browser-after-review.exit`. Both outputs and temp are
currently absent. Nonzero command status stops success assessment; no retry or
subsequent suite occurs. A successful command additionally requires selected Go
PASS, both mandatory Node success IDs below, exactly21 tests/pass21/fail0/skip0,
and no selected skip marker. Missing required evidence becomes exit67; output or
atomic-result conflicts retain evidence and refuse. Exit64 is prior output,
65 source/identity refusal, 66 missing protection/dependency, 68 result conflict;
the underlying timeout/test status is otherwise preserved.

Expected one selected Go test and **21 Node cases**, with zero selected skips.
The required named integration IDs are:

- `shipped manual goal creation uses the ordinary lead HTTP route and refuses conflict or wrong thread`
- `shipped goal markup keeps one row on desktop/touch and supports keyboard focus`

The other19 cases are the existing goal literal/native view, empty create/save,
unknown/held/nonidle refusal, fresh existing/unavailable/thread checks, uncertain
create/no replay, retired create, idle edit, conflict draft, Pause/Clear, Stop,
idle automatic policy, stale policy, held Retry, stale goal, thread reload,
one read/cycle, goal deadline, parent cancellation and required-thread failure
cases. They all execute through the same file with its shipped-module and HTTP
environment supplied by Go; the script rejects a skipped integration seam.
The real browser case uses only existing **Chromium channel chromium** at1100
and360 widths, keyboard/touch/focus, row/textarea/composer/help/overflow checks.
It blanks the app for component geometry, so actual ordinary-lead routing is
proved separately by the required shipped-client HTTP case. No Firefox/image/
composer/native matrix, live goal, model, service, deploy/profile/claim/journal
action is added. No project source or test was changed for preparation.

The shell script and future outputs are ignored by workspace `/work/*/**` and
untracked. Capacity returns after the exact script SHA and completion report
below; execution remains held for lead review acceptance and its chosen watcher
or related-batch launcher. Existing evidence and failed quick attribution remain
unchanged.

Final prepared script SHA256:
`8483b51351cc52ccfa40d60cafb710c1777ab7e394c0ed6e7a1aa077a0ff300d`.
Final `bash -n` passed; script was never invoked and output/result/temp remain
absent. Same-session current/retained member4 roster was reconfirmed. No active
check or child/effect exists; preparation capacity is returned.

### Browser496d environment failure and attempt2 preparation only

Lead reported browser496d terminal exit1, 23 seconds, original session54650
joined. The actual first log confirms failure before any Go/Node/browser tests:
the launcher forced `allow-import-from-derivation=false`, while `nix develop`
evaluates the declared Pi context-source prerequisite. Root/protection guards
passed. Ordinary Nix root queries automatically removed three stale registration
links; shared live root links/owners were not changed by P3. This is launcher
environment failure, not a product/native/browser assertion failure.

Read-only source/derivation diagnosis is sufficient: DW `flake.nix:35`–44 defines
`mkPiSdkSource` as `applyPatches` over pinned Pi with the single
`pi-sdk-context-no-listeners.patch`. Existing derivation
`/nix/store/j74qnl5sjv4gln74gpm85zdp2j1ddrfb-pi-sdk-context-source.drv` specifies
`phases="unpackPhase patchPhase installPhase"`,
`installPhase="cp -R ./ $out"`, empty buildInputs/nativeBuildInputs and only
Bash/stdenv derivation inputs. Its output is
`/nix/store/xs767f5if7a48a5sclmsrasi2bz3x4qz-pi-sdk-context-source`.
It has no compilation or test phase; it is SDK source unpack/patch/copy, not
native Codex/Pi compilation. The repository shell inherits checkedPackage inputs
normally, and the successful normal quick used the ordinary IFD behavior.
No input gap beyond the restrictive launcher option was established; no Nix
evaluation/realization/helper/build/browser run was performed to diagnose it.

Prepared a **new ignored/untracked attempt2 script only**:
`p3-279a-browser-after-review-attempt2.sh`, SHA256
`4877a84c861bc628b0a0fdcfbce6791676a1d1ac0c04b4ebb1619dea75d9931a`.
`bash -n` passed. Diff against attempt1 is exactly two output-prefix lines plus
removal of `--option allow-import-from-derivation false`; all source/module/root/
selector/time/21pass-zeroSkip/no-retry/atomic-result guards remain byte-identical.
No new override is imposed: the declared shell gets its ordinary required IFD
behavior. `--no-update-lock-file --no-write-lock-file` remain.

New launcher argv is:

```text
["/run/current-system/sw/bin/bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-12-10-codex-goals-support/p3-279a-browser-after-review-attempt2.sh"]
```

Cwd remains the exact DW worktree. Future outputs are one
`p3-279a-browser-after-review-attempt2.log` and atomic
`p3-279a-browser-after-review-attempt2.exit` (temporary `.exit.tmp`), all absent
now. The selected command remains only `^TestGoalViewProjectionAndBrowser$`,
PORTAL_BROWSER_TEST1, explicit pinned module/browser paths, readonly Go,
three-minute bound, Chromium1100/360, required ordinary-lead shipped-client create
and actual geometry IDs,21pass/zero selected skips. Attempt2 was **not run**.
Main owns its new operation after acceptance and the old watcher's termination;
no new approval gate or automatic restart is introduced.

Original attempt artifacts remain exact and untouched:

| Artifact | SHA256 |
| --- | --- |
| original `.sh` | `8483b51351cc52ccfa40d60cafb710c1777ab7e394c0ed6e7a1aa077a0ff300d` |
| original `.log` | `892d1837274f8db153667cab7b2704ec77bce272bf3a88fe3bc1467ddf74dda3` |
| original `.exit` (1) | `4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865` |

Reviewed DWc2cf/tree963d, CW0c and the other lead-reported reviewed heads remain
unchanged. No project source/tests/pins/index/live goal/settings/native/model,
service/deploy/profile/journal/claim action occurred. P3 has no active command or
child/effect and returns preparation capacity; no additional package is queued.

## Dialog clarity / management discovery — 2811e00f source return

Completed source/normal quick package from clean deployed/published DW
`c2cf1cb61ce94a8d7606c153e4dc32efc1f921c1` (tree963d95d4), retained member4
Sol6.1/xhigh/workspace_write verified. No Git/index/pin action. Exactly nine
owned files changed, **+207/-63**. No CSS source or stylesheet URL change.

- One existing footer outside the form; Save uses `form="goal-edit-form"`.
  Create/edit expose only Cancel/Save; Cancel and Escape close/discard and return
  focus. Applicable details controls remain. Pending disable/cancel refusal,
  notices, read/thread/idle gates and uncertain-draft/no-replay behavior remain.
- Default (recommended) hides/disables the number input. Custom requires a
  positive safe integer and keeps its draft across switching/refresh. Create
  Default omits budget; unchanged effective edit omits; finite→Default sends
  null; changed Custom sends its integer. Existing budget initializes from its
  effective value without inferring configuration provenance.
- Four existing controls read **Manage goals automatically**; IDs/field names,
  defaults, legacy off, Pi omission, idle/pending Retry semantics are unchanged.
  The manual dialog pointer is gated by existing GoalPolicySupported. No extra
  policy read/toggle, framework, backend-name branch or serialization change.
- Final supplied copy is exact: Default/Custom labels, Tokens, default/custom
  help and static Settings→Automation pointer. Docs use main's final approved
  three-sentence budget explanation and renamed control reference; manual Save,
  passive-open, uncertainty, Stop and other facts are retained. Goal module3 is
  selected by both imports; common app107 by session/index/archival.

One declared normal Nix quick ran with the five-minute outer bound, readonly
Go/count1, normal IFD and no lock writes. Changed app/goal/CJS syntax passed.
`TestBrowserAssetVersionsForRetryAndQuestionUI` and
`TestAutomaticGoalCreationPredecessorBodyAndChoiceIdentity` passed; the goal
fixture initially failed before Node because expanded interactive/index pageData
omitted the existing nonnil AgentTeams projection (plan rendering truncated the
synthetic page). All three related fixture pageData values now use
`server.agentTeamsPage()`; no product fix. Initial log `p3-clarity-quick.log`,
Go0.126s, exit1. Both earlier selector passes retain this original attribution.

Only affected `TestGoalViewProjectionAndBrowser` plus syntax reran, **PASS1.032s**;
Node **23 passed / zero failed / one intended Playwright skip**,0.772s.
`p3-clarity-quick-fix.log` retains full output. Mandatory shipped module and real
ordinary-lead HTTP null→create/conflict/wrong-thread seam executed and passed,
with exactly one scoped user/active/default-budget write; no integration skip.
No repeated full group, actual browser, native or creation-regression inquiry.

```sh
timeout 5m nix develop --no-update-lock-file --no-write-lock-file --command bash -e -c 'node --check portal/internal/web/static/app.js
node --check portal/internal/web/static/goal-ui.js
node --check portal/internal/web/goal_browser_test.cjs
env -u PORTAL_BROWSER_TEST DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/p3-absent-provider-catalog \
  go -C portal test -mod=readonly ./internal/web -count=1 -v \
  -run "^(TestGoalViewProjectionAndBrowser|TestBrowserAssetVersionsForRetryAndQuestionUI|TestAutomaticGoalCreationPredecessorBodyAndChoiceIdentity)$"'
```

Affected retry changes only the selector to `^TestGoalViewProjectionAndBrowser$`.
The normal shell initially substituted its pinned source inputs and prepared the
shell environment; it must retain ordinary IFD (previous launcher failure remains
attributed above). No new setup prerequisite or dependency was added.

Final source blobs:

| File | Blob |
| --- | --- |
| `docs/workspace-portal.md` | `687601af12afca243b846465cad35627245d4eb0` |
| `portal/internal/web/browser_asset_versions_test.go` | `6bcfc5e722d3933a1ec1f2be4f3bb5399eb50774` |
| `portal/internal/web/goal_browser_test.cjs` | `75541333898cb650401fcc40f9add3771c19afdf` |
| `portal/internal/web/goal_browser_test.go` | `fcc273e33e91d7e96f51d0aff16a8f91b1fd10f1` |
| `portal/internal/web/static/app.js` | `6c0a81b4da40f3aa8e5b592c59c9ec62e5a616ca` |
| `portal/internal/web/static/goal-ui.js` | `ec1d57b1298651c98b82bbbd3c410ddc513e479e` |
| `portal/internal/web/templates/automatic-archival.html` | `d62a4ab342ec0c984d7a576abf4e75ce42ae7e98` |
| `portal/internal/web/templates/index.html` | `325855d253adb641122a1b69b5d741ffdba37508` |
| `portal/internal/web/templates/session.html` | `c1b374a42c2d04a2575d3d2a8d63ec4073a71d8c` |

Future after-review harness must expect **24 total Node cases**, not old21.
Three new exact IDs:

1. `budget choice validates Custom only and retains its draft across Default and refresh`
2. `edit budget chooser projects effective values and sends only omitted, null or changed integer`
3. `one editor action pair closes and discards create or edit drafts with focus return`

Mandatory IDs remain `shipped manual goal creation uses the ordinary lead HTTP
route and refuses conflict or wrong thread` and `shipped goal markup keeps one
row on desktop/touch and supports keyboard focus`. Real browser is still held
until committed quick-pass source and affected review. Its existing Chromium
1100/360 case is extended for both editor modes, external one-row footer,
Default/Custom/input validity, keyboard/touch, Escape/Cancel/focus, pending/lost
notices and creation placement outside Options. It must later require24pass/
zero selected skips. No new launcher/prep package or expanded matrix was made.
Actual footer geometry remains unverified; unchanged CSS is not a geometry pass.

Protected route3/dependency5/native3/style/preparation fingerprints all match
`p3-clarity-protected.sha256`; app bytes differ only at the two goal child imports,
and the complete image dialog retains SHA256
`c8defcff68b81d3795df512b4c6c4fd0659f64ad02b339bd406cdf947b0f84fe`.
Index changes are its one label/cache key; archival changes only app key. Source
HEAD/index unchanged/empty and `git diff --check` passes. No CW/backend/API/native/
policy/store/schema/migration change. No live goal/settings/model/service/build/
deploy/profile/claim/journal effect. New reported session-creation failure is
owned separately by owner0/architect and was not investigated by P3.

Commands61375/81074 are terminal1/0; no running child/check/root/effect or unknown
report remains. Complete source window and capacity are returned. Main owns
acceptance; owner2 later owns exclusive Git/history/pins. No additional package
is queued. Stable session URL:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/

Source/capacity return report `ac7c21ea-103b-4ee2-b39c-9cc970a2b325` and complete
P4 packet `ac7c21ea-103b-4ee2-b39c-9cc970a2b326` were acknowledged. Delivery
command31885 exited0 (receipt turn `01a2664b-1ab2-7b30-a796-5362896cef1b`);
no message or command effect is uncertain.

Browser clarity preparation only: prepared ignored/untracked
`p3-clarity-browser-after-review.sh`, SHA256
`72a7c12d550061d0e5881527234ec92db32aa075a6a1ca71afd0e2ca47c19702`;
`bash -n` passed, **not executed**, log/exit/temp all absent. Launcher argv is
`[/run/current-system/sw/bin/bash, /home/aither/workspace/ai/vpsfree.cz/work/2026-12-10-codex-goals-support/p3-clarity-browser-after-review.sh]`,
cwd the exact DW worktree. Relative to the corrected ordinary-IFD attempt2, only
unique output prefix, exact head/tree (`5b17a7edba2e745f0f23ef078722dbe63392038c` /
`b190b23c1f23017c09b8ebe272ed206ac982513d`), required three new test IDs above and
24pass/zero-fail/zero-skip counts change. Same-session current/retained roster47
and clean final source/index were verified. Required selected Go PASS, actual
HTTP-create/actual-markup IDs and no selected skip remain. All existing fixed CW
module, pre/post clean identity, fresh registered-root queries, pinned fg778/f0rap,
normal Nix shell/IFD/no-lockwrites, readonly Go, absent provider catalog, single
goal selector,180s/Go3m bounds, Chromium1100/360, no-retry/noclobber/atomic result
guards are preserved. No source, dependency, Git/index, Nix eval, browser/test/
build, root mutation, live/native/creation operation or new result directory was
created. Capacity returned; actual launch remains main-held for final affected
review. Current production x23/zlb is unchanged.
