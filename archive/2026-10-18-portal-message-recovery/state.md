---
lifecycle: archived
---

# 2026-10-18-portal-message-recovery

## Current status

Phase: complete. All three fixes are deployed and live-verified on aitherdev,
all exact final feature heads are merged into their remote master branches, and
the deployment reservation is released. No implementation, review, deployment,
approval or cleanup remains. The session and feature refs stay available.

- Unknown sends offer Retry original and Dismiss while preserving revised drafts.
- Index warnings use the shared 30-second grace; cold loading uses 750 ms.
- Exact timestamps survive refresh; temporary estimates wait for the shared grace.
- Independent review, full Go/browser checks, package/system builds, feature-head
  CI and deployed Chromium/Firefox acceptance passed. No migrations.
- The user's latest instruction was “no waiting for CI”. Local observer processes
  40787/40788 were stopped after exact identity checks. Default-branch Actions run
  39220797969 was left untouched and its outcome is intentionally unawaited.
  See ci-not-awaited.json; no later CI query, retry or cancellation was made.
- Normal coordinator finish released reservation
  870576a1-3f84-40f6-8cb3-4ce40f9cfd16 at revision 5. Evidence:
  finish-reservation2.json and deployment-acceptance.json. It verified exact
  remote integration, certified workspace replacement and unchanged live state.

The native owner remains thread 01a152fe-49e3-7760-bf4c-3a7b894a031f; this external
conversation supervised the work. No roster exists; the same independent fallback
reviewer performed the final and refreshed reviews.

## Phase checklist

- [x] Investigate, implement, document and complete original independent review.
- [x] Original Go/browser/package/system/CI verification.
- [x] Authorized shell stop and normal native coordination startup.
- [x] Clean source rebase, consolidated current pins and quick checks.
- [x] Refreshed compatibility/history review.
- [x] Refreshed Go/browser/runtime/workspace/system/CI verification.
- [x] Deploy and verify aitherdev.
- [x] Integrate exact final heads.
- [x] Respect no-CI-wait instruction, finish reservation and save handoff.

## Next action

None required. Session remains open for follow-up; no archive, stop or worktree
removal is authorized. CI was explicitly excluded from further waiting.

Final integrated heads: source ff36d615, workspace 114be696, configuration
060ea034. The installed driver certified the final workspace generated pin over
tracking-only master advancement to 92a9a8d3. Its patch is byte-identical to the
reviewed/deployed ea401918 pin. workspace-deployed-equivalence.json and
workspace-deployed-replacement.json retain the proof; coordinator finish accepted
it and independently checked fresh target containment.

## Exact branches and worktrees

All branches use 2026-10-18-portal-message-recovery, with worktrees below
worktrees/2026-10-18-portal-message-recovery/.

| Repository | Final published head | Comparison base |
| --- | --- | --- |
| dev-workspace | ff36d6153a6908751a18adfdf624c3619c1f397e | 8385699aabcc2cfc74b585ca653a4658ff3eef75 |
| workspace | 114be696f30ba396fa33ebb6c06a01d93ed18746 | 92a9a8d3c88e91b81d7a752fc29d1b807ed9d02f |
| vpsfree-cz-configuration | 060ea03448af6f9083506d770315ad439279e76e | 95a8b88d383c177fc65bf67d51c901a69c0b2847 |

The initial workspace registration base predates its final pre-review rebase.
upstream-refreshed-inventory.json and *-upstream-refreshed.diff contain the current
series and final diffs. Four focused source commits and one final pin per
consumer remain; no obsolete approaches, repeated pin streams or migrations.
The immediate pre-merge history/baseline check and comparison capture passed.
All project worktrees are clean. Preserve unrelated shared checkout/index edits.

## Review and verification

- Independent final reviewer /root/portal_final_review, native thread
  01a150d1-1971-72c0-b395-bb55e7da063b, gpt-6-astra/xhigh. All four lanes;
  installed default fallback because this shell-only initiative has no roster.
  Native settings are verified in reviewer-native-policy.json. Risk includes
  persisted browser metadata, mixed-version display and ordered deployment.
- review-report.md records no Blocking findings. Important timestamp DOM
  invalidation was fixed directly and regression-tested; Advisory configuration
  predecessor wording was corrected in the final generated pin commit.
  review-remediation.md records the direct narrow fix under review skill step 9.
  No accepted contract or scope expansion requires another review turn.
- Quick syntax and focused Go/browser contracts passed. Full Go suite passed
  in 73.87 seconds at 421142e3, whose production code matches final d3de362.
  Only browser-fixture synchronization/storage changed afterward.
- Existing paging browser regression passed in 18.58 seconds, including retained
  anchor identity. New complete recovery/display regression passed in Chromium
  and Firefox at final d3de362 (19.24-second Go test, 27.08-second operation).
  Evidence: source-shorttmp-verification.json and source-browser-firefox-verification.json.
- Both final consumers select d3de362; final composed deployment contract passed.
  build-source-heads.json binds current build inputs. build-verification.json
  records per-command results; build-watcher-final.txt will record completion.
- Completed build watcher: native 01a150e6-90e6-7370-a06f-c6871d934954,
  gpt-6-luna/low, full access/never verified. Parent exec session 83982 completed.
  Runtime package passed (330.36s), workspace passed (325.99s). The aitherdev
  command exited 1 before building: Continue? [y/N] received EOF. Inspected
  build-aitherdev.log and confctl build --help; the documented --yes option
  corrects unattended invocation. No code change or build-test failure occurred.
  Fresh watcher 01a150f2-9187-7b80-b9b4-237e8195726a (parent exec 92889 completed),
  gpt-6-luna/low, full access/never verified in
  aitherdev-build-watcher-native-policy.json, completed run-aitherdev-build.py.
  Exact configuration e9dddabf passed in 113.58s, exit 0, without local kernel
  compilation. Evidence: build-aitherdev-noninteractive-verification.json and
  aitherdev-build-watcher-final.txt. No verification operation remains running.
- Final source CI run 39167591341 passed at d3de362. Native watcher
  01a150f1-90f6-7560-88cf-eae3b57f9862, gpt-6-luna/low, full access/never verified
  in ci-watcher-native-policy.json. ci-current-status.json records job results;
  ci-current-result.json records matching head and success. No current CI
  operation remains. Catalog permits one verification watcher at a time.
- Superseded CI cancellation returned HTTP 403; token cannot cancel Actions.
  Do not repeat or cancel current-head/foreign runs. Earlier-head successes do
  not substitute for final-head CI.

Host isolation failures and browser-fixture failure evidence remain retained.
Set DEV_WORKSPACES_CODEX_PROVIDERS to an absent owned path; unsetting it still
loads the host catalog. Set TMPDIR=/tmp inside the Nix shell to keep existing
recovery-test Unix sockets below the pathname limit. Reusable note:
notes/dev-workspace/2026-10-18-source-test-host-isolation.md.

## Authorization, deployment and compatibility

The user's initial direction authorizes aitherdev deployment using configuration
and merging after verification. The earlier explicit scope selection covers
master in dev-workspace, workspace and vpsfree-cz-configuration after successful
deployment verification. Deployment and those conditional merges need no renewed
approval. The separate shell-stop permission was granted by the user’s “yes” on 2026-10-19.

No server submission-ledger, journal/schema, queue, Codex-version or protocol
change. Dismissal adds optional sessionStorage metadata; timestamp retention is
page memory and the cold-loading API field is additive. No database migrations.
System activation precedes the user-profile application; retain machine ownership
through verification and integration. Profile recovery is forward-only through
the original admitted candidate or reviewed successor. Preserve uncertain attempts.

Selected deployed package last verified:
/nix/store/1xc5smb0v6fxyyk8ywsx9fgl1lzc3z0w-dev-workspace-0.2.0.
Catalog digest ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376.
An older waiting command correctly refused as superseded after another authorized
package switch; subsequent commands use the stable selected entry point.

## Documentation and handoff

Feature semantics: dev-workspace/docs/workspace-portal.md. Repeatable deployment
and recovery: configuration/docs/operations/workspace-coordination-aitherdev.md.
Exact rollout and prepared/executed distinction: rollout.md. Historical development
and failed-attempt narrative: progress-history.md. Original review artifacts and
logs remain available. The portal manifest includes the verified final inventory and verification summary.

Stable portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-18-portal-message-recovery/

The earlier accidental shell-only 2026-10-18-portal-recovery-displays initiative
and its runtime/records remain intact; no cleanup is authorized.

## Shell stop evidence

Normal interactive stop was confirmed with the exact slug. close_session! killed
the identity-checked tmux runtime and removed its authority; afterward
recovery_state! received the empty shell-only thread ID and refused. dev-session
list confirmed TMUX none. No bypass or second stop was used. Normal native startup
then succeeded from committed tracking.

## Refreshed verification and preparation

upstream-verification.json records six successful operations: Go 70.50s,
browsers 39.56s, runtime package 317.39s, workspace 339.18s, aitherdev 138.28s,
CI 1.08s. Watcher 01a15303-8d43-75c3-a266-d737d46b4c5c exited; no verification
remains. Existing CI run 39214031393 succeeded at ff36d615.

First machine preparation returned 75 after git worktree add's post-checkout
hook could not load the Gemfile gems in the ambient shell. No snapshot was
returned, no profile preparation ran and no activation/submission happened.
Original deployment-prepare-system.log and deployment-preparation-* receipts
are retained. The configuration feature worktree has the required gems and its
Nix-shell hooks already passed. Separate attempt deployment2-* uses that Nix
shell and explicit BUNDLE_PATH/BUNDLE_BIN pointing to its owned .gems/.bin.
The same environment will be used for integration preparation if required.

## Profile preparation lifecycle blocker

Corrected preparation attempt 2 used the configuration Nix shell and its absolute
owned gem paths, with hooks enabled. Machine snapshot preparation succeeded in
86.40s at 060ea034, covering ff36d615. Snapshot/immutable artifact:
deployment2-prepare-system.json /
sha256:ecc367e008f6e33aed325c6e72a12e19e63bf3344651d92f21041cba238f09dd.
Expected live system remains lg6pjp0k. No activation was attempted.

Profile preparation then refused (exit 2, 10.81s): “workspace package transition
is blocked by unfinished session operations: vpsfree-cz/2026-10-18-haveapi-async-client
(portal direct creation), vpsfree-cz/2026-10-19-haveapi-async-support (portal direct
creation); retry the matching dev-session command first”. No profile snapshot
was returned. No session-owned records for those other initiatives were modified.
The preparation2 observer completed and retained all raw failure evidence; it
performed no retry or mutation. No preparation or watcher remains running.

On 2026-10-19, the external user was asked for exact cleanup scope. Their subsequent
authorization and completed cleanup are recorded below.

## User-authorized orphan creation destruction

The user explicitly asked to get rid of the two failed creations and clarified:
“the sessions don't exist, you can destroy them”. Both had schema-3 failed
receipts, no tracking/archive/worktree directory, no authority or tmux session.
Native dev-session delete was attempted for the first and refused missing
tracking; it left no pending journal. The source bug is being fixed elsewhere.

For the exact approved cleanup, stopped only workspace-portal@vpsfree-cz, acquired
the transition and both exact creation/session locks, revalidated receipt hashes
and absence of session effects, then atomically moved the two unchanged receipts
to private state recovery/orphan-creations-2026-10-19-portal-message-recovery.
Fsynced both directories and restarted the portal. No other receipt or session
was changed. orphan-creation-inventory.json and orphan-creation-removal.json
record safe identifiers/hashes and authorization; receipt payloads remain private.

The package-transition blocker was removed. Profile-only attempt 3 reused the
successful sealed system snapshot from attempt 2 and subsequently succeeded.

Watcher capacity failure: preparation3-watcher.log records “Selected model is
at capacity” and turn.failed. No preparation result was returned by the watcher;
parent monitors the original tool handle. No observer Python process remains.
The actual preparation child is nix build --no-link --print-out-paths against
the retained exact ea401918 checkout. Quiet work is not treated as a timeout.

## Prepared and submitted deployment

Profile-only attempt 3 succeeded at ea401918. Its raw Nix-shell stdout caption
is retained in deployment3-prepare-profile.stdout; the exact returned JSON is
normalized in deployment3-prepare-profile.json. Candidate package:
/nix/store/1xc5smb0v6fxyyk8ywsx9fgl1lzc3z0w-dev-workspace-0.2.0.
Coverage explicitly matches reviewed source ff36d615, workspace ea401918 and
configuration 060ea034. System/profile snapshots and actual user directions
were recorded through approve, reserve and ordered submit. See deployment-submitted.json.

## Deployed verification evidence

System/profile jobs succeeded. Current system and system profile both resolve
to flg2q0zin3930k9br3wcw2j2xvg7lnsk; user package is 1xc5smb0. App.js SHA-256
510cbb5bd974abf90e5c88f3332bf5e8ee82cf202d956285cce1c49953792a02 matches
the exact reviewed source. Native thread 01a152fe-49e3-7760-bf4c-3a7b894a031f
and tmux $166 survived; both user services are active. Real index snapshot is
healthy with no warning/loading. HTTPS rejects unauthenticated access with 401
and accepts credentials with 200. Credentials were read in memory from the
existing group-readable file; the first unnecessary sudo attempt refused before
reading any credential. No credential was logged.

Initial deployed test adaptations failed because paused-clock live-page pointer
clicks did not dispatch form submission; diagnostic proved a valid form and
correct button association. Native DOM button activation exercised the same
deployed handlers deterministically. Thread fixture was aligned to the real
initial thread. The index creation form also initializes an upload draft; the
no-live-writes guard refused that POST, then a mock draft endpoint was added.
All failed logs/results remain separate. Final adapted browser regression
passed Chromium and Firefox, covering retry IDs/attachments, revised drafts,
dismissal/storage failure/reload, exact/estimated timestamps and retained DOM,
index loading/warning grace and immediate access errors. Packaged/source browser
tests had already passed with ordinary pointer actions. No product edit was made.

## Integration preflight refusals

The first integration invocation ran nix develop for configuration from the
workspace CWD; its shell required ./Gemfile and refused before an integration
journal existed. Retried from the configuration CWD with the same request.
Second invocation refused a shared workspace local default commit not yet
published: 92a9a8d3, containing only ordinary coordination plan/state/design/
portal records. Fetch confirmed remote still 93df8eb6. Publishing this exact
tracking-only SHA over SSH preserves shared files/index and uses the documented
tracking exemption; it includes no project feature content. No merge job or
integration journal had been created by either refusal.

## Integration e8db8fdd-22a3-42dd-a1ee-845253c9a4dd

Requested exact feature heads are integrated. See integration/e8db8fdd-22a3-42dd-a1ee-845253c9a4dd/summary.md
and integration/e8db8fdd-22a3-42dd-a1ee-845253c9a4dd/result.json for operation receipts. Feature refs and session retained.

## Completed integration

Source merge job 414489f5-4595-41cd-8965-8a49380ba2a5, workspace
abf17273-cedf-4f72-a639-a060d80b9044, configuration
e30af449-97b2-4896-9c88-9efaa55bd8ff all succeeded. Initial driver call after
submission returned temporary 75 (“integration driver is already running”);
resuming the same run succeeded and finalized records. No job was replayed and
no new run was created. The integration is complete. Normal finish subsequently released the deployment
reservation; see finish-reservation2.json.

## Final completion

The final live identity check passed again before release. The first finish
request was rejected before mutation because its acceptance evidence was an
object while this installed finish API expects a string. Preserved its request
and refusal. A new request used the accepted nonempty declaration with the
acceptance artifact path and SHA-256. Normal finish succeeded at revision 5;
no release bypass or ledger edit occurred. This was a request-shape correction,
with no application change. See finish-reservation2-request.json and
finish-reservation2.json. CI remains unawaited under the user's explicit direction.
