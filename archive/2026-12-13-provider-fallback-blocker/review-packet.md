# Final review of worker switches and compatible application updates

Independent final review, all four lanes. High risk due to active worker
identity, cancellation, persisted receipts, host updates and rollback. This
threadless initiative has no retained reviewer. Use the existing independent
Sol/xhigh catalog reviewer. Respect the trusted local workspace operator
boundary in the runtime AGENTS.md. Remote input is untrusted. No edits or
operations on live sessions. See [plan](plan.md), [design](design.md) and
[state](state.md) for user scope and the separate deployment record.

## Independently reviewed series

From worktrees/2026-12-13-provider-fallback-blocker review each listed
repository's full `git log --reverse BASE..HEAD` and `git diff BASE HEAD`.
The runtime is dev-workspace, base 3ef0edf7ffd0244c6123289f5d0aab1367e0978c,
head 8e9bffc7da4f0e88d2731c50079c4286856d3626.

- 5cc477c3 removes monitor admission from provider forks and preserves grants.
- 4985cf45 recognizes retained original identities as well as current parents.
- 62c3dcfe releases a waiting automatic request after an exact Stop or policy disablement.
- 8c9f1726 uses sealed history for unresolved intermediate predecessor IDs.
- f33e21cd leaves a detached lead at its shell after rebinding.
- 31a91334 dispatches registered calls through the current user profile.
- d32b830b checks retry runtime authority against the selected client.
- 8e9bffc7 reports a pre-admission busy refusal in the worker dialog.

The original and intermediate ancestry paths are complementary. The former
also has exact downstream consumers. The latter handles the observed second
switch without additional common-path reads. Each commit carries its relevant
regression checks and guidance. The dispatcher, launch closure retention and
policy boundary must ship together so neither host nor callback can admit an
incompatible pair. The stale worker and unloaded leaf fixes are folded into
their owners. No obsolete approaches, migrations or persisted schema changes.
The readers accept existing pre-reservation cancellation and failure stages
on older routing schemas. Check the consequences for rollback. Policy 5 is
an execution compatibility boundary. Older running helpers need a cutover.

Workspace goes from cfd36b109994c4830400812d71e04cccf8dd0276 to
e34a39f37a61c9f0139c64709689cc2c367660cd with one nested runtime update.
Configuration goes from b49a80dfc1230463f1166364e9b1b17da003e9d5 to
737491ebc314022d41090e5fbfc097d854348b97 with one confctl dev-workspace/devWorkspace update.
Both select the same published runtime and hash. These are mechanical
consumer pins. The superseded bdaa1187c and 934e382f are off the final
series, retained under refs/retained/2026-12-13-provider-fallback-blocker/4985cf45
for rollout evidence. No other dependency-update streams. No migrations in
either consumer. The common workspace source is unchanged by local tracking
commits ahead of origin/master. Review the two-file workspace diff directly.

## Scope and evidence

The user wants all members of both selected sessions on codex-lb, no monitor
block on switches, browser messaging restored and a durable reduction in
disruptive native restarts. Confirm exact ownership, source and descendant
readiness, unchanged utility records, cancellation before capture only, and attached
terminal behavior. A concurrent monitor report can need an unchanged retry or
remain incomplete. Monitor lifecycle and legacy stop/restart fences stay intact.
Do not invent monitor completions, suppress unknown native ancestry, bypass
goal admission, rewrite the launch marker, change site fallback preferences
or discard interrupted work. The native binary and tool schemas are unchanged.
The new helper passes original call parameters via bounded stdin once per call.
Check the real host, selected profile and retained launch package interactions.
No scheduler frequency or native polling increase. No app activation yet.

Quick checks passed in the runtime shell with the live provider catalog isolated.
Ruby aggregate filters covered provider readiness, stopped retries, registration,
busy host switch and real attached and detached tmux. Go focused checks covered
fork composition and ancestry, fallback source ordering and binding readers,
goal registration and MCP forwarding, session contracts, retry policy, Stop,
settled idle observation and receipt reconciliation. The original authority
check reproduced the same HTTP 404 on lead and member. After correction both
passed together with selected-version mismatch refusal. The tagged managed
terminal readiness check passed. The history cleanup preserved the tested tree.
Review before running the native goal profile-change fixture and final builds.

## Documentation inventory

- Worker selection and utility isolation, operator reference in
  dev-workspace/docs/codex-providers.md, exercised by fork and tmux tests.
- Stop and admission across upgrades, operator recovery in
  docs/turn-retry-recovery.md, backed by HTTP and retry store tests.
- Registration, tool dispatch and retained helper support, developer and
  operator reference in docs/workspace-portal.md and docs/automatic-goals.md,
  covered by the launch validation and process tests.
- Compatible update, cutover and rollback, operator procedures in
  docs/workspace-updates.md and docs/team-reporting-upgrade.md. Host matrix
  tested, live production activation still pending. Existing README links and
  cross-links retained. Individual execution details remain in state.md.


## Follow-up from 33e0caeb

Review the change from 33e0caeb to the final head in the context of the
earlier reviewed series. The two Important findings led to a narrow package
capability check for exactly the unreadable terminal result, plus explicit
handling for cancellation via Stop or a disabled policy, with neutral feedback.
The latter must also release the slot because it ends that exact source chain.
A changed identity stays fenced. Profile recovery remains forward-only.
The other new behavior is the host busy checkpoint, typed failed result and
existing settings feedback for a confirmed refusal. A missing receipt alone
is still uncertain. No new controls or polling. Ruby host checks (4 runs and
33 assertions, 2 runs and 37 assertions), focused Go tests including cancellation,
binding, HTTP worker and contract checks, and 72 Node provider tests passed.
Both final consumer diffs remain single updates, replacing the interim
9adb954b and a109e300 pins, retained under the 33e0caeb refs. Matched-input
deployment check passed. Inspect all affected lanes and refreshed history.

## Disposition after review

The same Sol/xhigh reviewer covered all four lanes at the three heads above.
The series contained no obsolete approaches, migrations or repeated update
streams. Both important findings and the advisory are addressed. The range
from 8e9bffc7 to 4d2d617d preserves the first six commits and includes only
the cancellation guards, independent receipt check, clearer guidance, regression
coverage and the corrected browser asset assertions. The user-facing guidance
and the worker reference agree on reopening settings after a busy refusal.
A fresh receipt check runs only on explicit busy failure. There is no new
scheduler pass, background polling or native history read. The narrow fixes
were verified directly under steps 9 and 10 of the review procedure.

The last native integration check then corrected only its tagged fixture.
It restarts the portal and its client under the new profile and retains the
same Codex process. A superseded portal must refuse Stop. The production
contracts and coverage goals are unchanged. The final runtime commits are
9179472b, c34e08c3 and 22844de2 in place of 31a91334, d32b830b and 8e9bffc7.
Workspace 6351d5a34 and configuration 89527baa each carry one
mechanical pin. Inspected both final diffs from the same bases, checked both
hashes and the deployment contract. Earlier reviewed pins remain under
refs/retained/2026-12-13-provider-fallback-blocker/8e9bffc7. See state.md
for full published heads, operational evidence and outstanding activation.

## Browser follow-up at ca868191

Reassess the completed series in all four lanes. The user saw an unavailable
operation while their switch was accepted. An independent details refresh read
the new ID before the POST returned. Keep the existing dialog and status
messages, skip pending submissions, handle lost replies by the original ID,
and retire older reads on retry. Do not change the provider policy, add a
poller or change the wire format. This is separate from a busy rejection
before the host records any intent. No restart is authorized during active work.

Use git log --reverse BASE..HEAD and git diff BASE HEAD in each project above.
The reviewed first five runtime commits remain unchanged, followed by 9179472b,
c34e08c3, 22844de2 as described above, and one independent browser correction
ca868191. Its test and cache identities travel with the behavior they check.
No new migration, obsolete iteration, interface or compatibility layer.
The latest complete ranges supersede the earlier ranges above.

- dev-workspace 3ef0edf7ffd0244c6123289f5d0aab1367e0978c to ca868191bf8fd493c1bac32703eb012041ff9a59
- workspace cfd36b109994c4830400812d71e04cccf8dd0276 to 7f1d6ed175f6c9a01d022ff51fda86ca1c79e86c
- vpsfree-cz-configuration 6dd6cb5c477783809474d8877115584434e64c78 to db7a156025cb694d31164805941211dbb8c35318

Each consumer contains one mechanical pin replacing 6351d5a34 and 89527baa
respectively, retained under refs/retained/2026-12-13-provider-fallback-blocker/22844de2.
New configuration base changes blog maintenance, RabbitMQ and vpsAdmin services,
with no change to devWorkspace. Same extension, other inputs and follows.
Both deployment inputs match. No consumer migrations.

Worker settings for operators remain documented in docs/worker-provider-settings.md,
linked from docs/codex-providers.md. The intended behavior is unchanged.
Both conversation and Team dialogs consume this controller. No new timers,
native calls, history reads or background work. The existing details refresh
skips an operation GET while submitting, then uses its normal cadence. The
test failed on the previous controller, then all 73 provider Node tests passed,
including the delayed reply, lost reply, busy rejection and retry cases. Both
JS syntax checks, focused Go web asset and worker provider tests, diff checks,
and bin/check-dev-workspace-deployment passed. Same reviewer, trust boundary
and risk classification as above. Report findings, history, pin consolidation,
documentation and migration conclusions. No live actions, edits or subagents.

## Archive cancellation and authorized deployment at 12ea08f8

Final follow-up for all four lanes. Review the complete prior nine runtime
commits plus the separate archive preparation correction 12ea08f8. Compare
the full git log --reverse BASE..HEAD and git diff BASE HEAD in each checkout.
No new migration, superseded implementation or repeated update stream.

- dev-workspace 3ef0edf7ffd0244c6123289f5d0aab1367e0978c to 12ea08f87d258e6e1b2ad0a3fc38371314ed2581
- workspace cfd36b109994c4830400812d71e04cccf8dd0276 to 325c826bfe3fd852817eb8ea39b96799f8d1f04d
- vpsfree-cz-configuration 4ec75825f6b726158a7ed9c9db53bd27dd4ddfc6 to dff81928dcc13a0f7c30709034bc3da38f4dea9b

Each consumer contains one mechanical pin replacing 7f1d6ed17 and db7a1560
under refs/retained/2026-12-13-provider-fallback-blocker/ca868191. No consumer
migrations. The baseline added unrelated APU and vpsAdmin changes without
changing devWorkspace. Only matching runtime inputs changed. No default
branch integration authorized. Deployment and shared restart with managed
resumption now authorized, followed by explicit operator-directed release.

The operator tried Cancel during active preparation. The browser POST returned
404 because the path filter did not allow the handler. Keep exact receipt and
current preparation guards, stop active readiness checks, refuse after handoff,
and preserve user feedback across polling. No new timers, polling, or native
calls. Existing operator contract in docs/session-archive-recovery.md under
Cancel preparation remains correct. The session page consumes the existing
status shape on cancellation. API routing, presentation, tests and cache identity
are one delivery. Actual archive cancellation during readiness, stale receipt
and late handoff checks failed with 404 before and pass after. Browser test
reproduced a lost error before and passed after. Focused Go web tests for these
cases, contention, assets, worker and shipped browser client, 118 Node provider
and read cycle tests, JS syntax, diff checks and matched deployment check passed.
Assess scope, history, compatibility and docs with the new results. Same trust
boundary, reviewer and high risk. No live actions, edits, or delegation.

## Archive attempt and recovery follow-up at 4edc23bb

The two Important findings at 12ea08f8 reproduced. Attempt 1 canceled
attempt 2 with a 200, and failure of the receipt rename left a running
operation after reconciliation. Both fixes are folded into the unmerged
archive change. Only the matching attempt can cancel, including across tabs.
Older pages which previously received 404 must reload. Reconcile from the
exact saved cancellation, retaining newer journal and completion authority.
The operator guide docs/session-archive-recovery.md explains retry and
interrupted status writes. No change to stored formats, no migrations or
new background work. The same 118 Node tests, focused web tests including
both regressions and shipped client, syntax, formatting, diff and matching
deployment checks passed. Remaining risk is actual activation and resumption.

Compare the complete final log --reverse BASE..HEAD and diff BASE HEAD.
The bases are unchanged from the previous section. The first nine commits
are unchanged. The final archive change replaces 12ea08f8. Single mechanical
runtime pin per consumer replaces the former pins 325c826b and dff81928,
now in refs/retained/2026-12-13-provider-fallback-blocker/12ea08f8.
No new scope or repeated updates remain. No change to native Codex or the
host module since the system activation. Use profile-only managed maintenance.

- dev-workspace 3ef0edf7ffd0244c6123289f5d0aab1367e0978c to 4edc23bb173c6e9653356a1d38f0145e5ffade9d
- workspace cfd36b109994c4830400812d71e04cccf8dd0276 to f0c81ae3c7c46f1060748bcb0e4128a502f49e48
- vpsfree-cz-configuration 4ec75825f6b726158a7ed9c9db53bd27dd4ddfc6 to ee1a502480dd4b2f1909e8b38e13a6aeb0d088cf

Review the affected general, risk and architecture lanes for the changed
request contract, browser, recovery, docs and full history. Scope unchanged.
Same trust boundary, model and high risk. No edits, live actions or subagents.

## Operations list and receipt phase at 9165a8b4

Index row control used a second request path. Reproduced both missing
attempts by clicking the rendered row before and after a retry. Share
createSessionClient, give each preparing attempt its own row, and show
canceled in the operations list as on the session page. The saved receipt
keeps state failed for compatibility and uses phase canceled, an open
string already supported by the store. No new fields, polling or reads.
Review affected general and risk/compatibility lanes for that phase and
its consumers. Scope and architecture unchanged. No edits or live actions.
Same docs, high risk, trust boundary, full series, pin policy and bases as
above. Diff and history via git log --reverse BASE..HEAD and git diff BASE HEAD.
No migrations. Only the tenth commit changed, plus one final runtime pin
per consumer. Previous heads preserved under refs/retained/2026-12-13-provider-fallback-blocker/4edc23bb.
All 119 Node tests passed with the rendered row test. JS syntax, focused
Go including worker, lifecycle, index and shipped browser client, gofmt,
diff and deployment lock checks passed.

- dev-workspace 3ef0edf7ffd0244c6123289f5d0aab1367e0978c to 9165a8b4ac0b434bc058690652a243a908ccc262
- workspace cfd36b109994c4830400812d71e04cccf8dd0276 to d744c19862bc1a6a1bcba9918411013d92024136
- vpsfree-cz-configuration 4ec75825f6b726158a7ed9c9db53bd27dd4ddfc6 to 75de65c38dd65749f5ad674cb7c0fe9743244e13
