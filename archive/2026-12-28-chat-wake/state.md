---
lifecycle: archived
---
# Chat wake-up, quiet refreshes and in-turn model settings

Deployed and verified on Aitherdev. Snapshot workers updated, all three
repositories merged and machine released. Master [Check 52284092265](https://github.com/aither64/dev-workspace/actions/runs/52284092265) passed. No remaining action.

[Snapshot verification](#live-recovery-succeeded) · [Integration](#remote-integration-proof) · [Storage](#aitherdev-storage)

Project guidance covers [model switching and team upgrades](https://github.com/aither64/dev-workspace/blob/94c7802bcd75fb8c7d5006f363b06dc010ad605e/docs/snajpagent-runtime-host.md), [chat and Activity](https://github.com/aither64/dev-workspace/blob/94c7802bcd75fb8c7d5006f363b06dc010ad605e/docs/workspace-portal.md) and [Tasks](https://github.com/aither64/dev-workspace/blob/94c7802bcd75fb8c7d5006f363b06dc010ad605e/docs/session-tasks.md).

- [x] Reproduce stale wake-up and transient Tasks errors.
- [x] Fix and check the browser and affected reads.
- [x] Publish and review complete ranges.
- [x] Verify packages, rollout, approvals, integration and CI.

No bound session or Tasks API. Solo administrative tracking after both
the profile and selected viewer rejected session creation on unrelated
preparation identity validation. No preparation, journal or prior tracking
matched this slug. Preserved all existing records. No existing team.
Keep shared master and its divergent unrelated checkout intact.

Branches 2026-12-28-chat-wake in worktrees/2026-12-28-chat-wake/{dev-workspace,workspace,vpsfree-cz-configuration}. See portal.yml for exact bases. [Portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-28-chat-wake/).

Read-only browser baseline for cluster and NFS showed 3.53 s and 11.14 s
to refresh, with a 202 continuation twice for NFS. The protected sync watch
waited for a 45-second gap. Tasks showed the first failed poll immediately.
Design recorded in design.md. Implementation and verification follow below.

## Committed checks and review scope

The published worktrees under worktrees/2026-12-28-chat-wake are clean.
Read the full ranges and final diffs in checks/{repository}.diff.

~~~
dev-workspace 635210d026d3da7a2decb535f6b42274817d1630..987535e94a3bc87c99c1e5e76d2b0edfaed34e99
987535e94 tasks: keep transient background refresh failures quiet
e57be1b68 portal: refresh visible protected chats promptly after sleep
946026f0b history: finish short live transcript scans in one request
workspace 816913ad4fd76d3823189a3c749f75b219cc2fcd..2cbc5a180c3b04fecb893cbe7d6aca0e862b7a7b
2cbc5a180 workspace: select faster chat recovery and quieter task refreshes
vpsfree-cz-configuration f38cc0a6bd7b360d1931d201a32c05e3f351597c..b7d929920e58f323494e9dd1746a4c6d031d2699
b7d92992 inputs: set devWorkspace to 987535e9
~~~

One independent commit each for live public Newest admission, protected
browser recovery and shared Tasks polling. Each includes its own tests,
documentation and any cache version. One final generated pin per consumer.
No superseded patches, repeated update streams or migrations. Verified clean
comparisons and task-reference scan. Only the nested workspace input and
the confctl devWorkspace revision/hash/time changed. No changes to the
extension or related lock nodes. The generated subject/body hook passed
with a text width warning. The deployment contract passed.

Nix shell quick checks passed. Browser JS syntax, Chromium tasks_browser_test,
109 read_cycle_browser_test cases and Go tests with -mod=readonly for
LiveNewestDisplaySteps, PublicDisplay, ReadStep and the shipped browser
contract. Baseline reproduced the task flicker, a missed one-second watch
and a single exchange per HTTP request. Updated mounted sync proves no
extra idle requests and a fresh reply after a simulated gap, even when
the prior fetch settles late. Fake reader verifies budgets, bounded exchanges,
progress continuation, pin loss and rejection of stalled progress.

High risk for review due to the protected history path and deployed package
pair. All four lanes. Threadless team list has no valid lead or roster.
Standalone fallback from installed delegated reviewer, gpt-6.2-sol xhigh.
Trust the development host operator, treat browsers as untrusted. Keep
the paired viewer and unchanged reader, original primary, update target,
provider policy and admission, unmodified journals and no worker restarts.
Old assets and clients keep their contracts. No changes to codex-web
52b8f961, its sync policy interface or native helper protocol. No new
timers for Tasks, credentials, API, cache of authority or session actions.
The protected client embeds the pinned sync. Both ordinary and protected
clients mount Tasks. Deployment and verification remain pending.

README links to docs/workspace-portal.md and docs/session-tasks.md for
operator refresh behavior. The native contract belongs in the history
package README under Qualified read steps. Evidence is in the matching
mounted, Chromium and helper cases. This state owns rollout evidence.

Configuration master gained only a staging OS pin. Rebased the single
devWorkspace pin. Range-diff reports the patch unchanged. Updated capture,
lock inspection and deployment contract passed. Current configuration
range 8e998fd648d6b5e9a636492f813fe022fa50bb10..73cf67d2d69d3c8d0334be217485c6b5f7f4e56d.

Review by /root/review_chat_wake. Native standalone launch accepted with
the specified installed reviewer settings. All four lanes completed,
including the rebased configuration. No Blocking or Important issues.
Accepted the Advisory about an initial list outage leaving the board
unpopulated during the grace period. The user expressly wants no transient
warning and an empty successful list has its own presentation. A persistent
failure still appears, and access and editor failures are immediate.
The live Repositories cards' history endpoints have all three final pairs.
Proceed with the viewer, site and application checks.

Read-only live Chromium baseline on cluster confirmed a failed Tasks
poll showed a notice and cleared the count. The following poll hid it
and restored the count. Another browser test withheld the latest reply
from the first render in memory only, then advanced the page clock 20 s.
The original portal made a read at 2169 ms and repainted at 5997 ms on
that sample. Other activity can refresh history independently. No message,
write or worker operation was requested.

## Settings follow-up

User approved verified master merges for all three fixes in dev-workspace,
workspace and vpsfree-cz-configuration via reply to call_64c4172e1f2a49b6bf848eb4cfeb172d.
Both live opens left the model and effort empty for 3.6 s. Selecting a
compatible model cleared effort and disabled Save. Implement and review
the browser follow-up. Consolidate each consumer to one final pin.

## Combined review

The four runtime commits each cover a separate concern. The fourth owns
the protected lead model dialog and documents the behavior for operators in
docs/workspace-portal.md. Existing Team and ordinary settings, the provider
contract and server are unchanged by this addition. No speculative writes,
no bypass of worker verification and no new persistent cache. Current
selection is a provisional read-only preview. See design.md for details.
One consolidated input per consumer replaces the unmerged wake-only pins.
No obsolete changes, migrations or repeated input streams in the final series.
All three final pairs match the portal. Deployment contract passed and
all repository checks of clean status, history and whitespace passed.

~~~
dev-workspace 635210d026d3da7a2decb535f6b42274817d1630..235d3e21389859d6c4fa85b1803369795f20a70c
235d3e213 portal: show confirmed lead settings while checking model choices
987535e94 tasks: keep transient background refresh failures quiet
e57be1b68 portal: refresh visible protected chats promptly after sleep
946026f0b history: finish short live transcript scans in one request
workspace 816913ad4fd76d3823189a3c749f75b219cc2fcd..9f7737a2ab4c574ac0efd244403c35629d17b0ce
9f7737a2a workspace: select chat recovery, task and model settings fixes
vpsfree-cz-configuration 8e998fd648d6b5e9a636492f813fe022fa50bb10..58e6e45629e7891746f7bf2bd59e19244fb4bef8
58e6e456 inputs: set devWorkspace to 235d3e21
~~~

The complete patches are in checks/{repository}.diff. Node syntax and
192 provider and sync cases passed with node --test on the two browser
suites. The pinned browser_contract_test.cjs --unit suite passed.
Browser-only candidate substitution on cluster and NFS showed the correct
pair in 80–231 ms and enabled changes after fresh verification near 2 s.
The selected compatible effort survived. Save was blocked at the network.
See settings-quick.log, final-browser.log, settings-candidate.log and
settings-nfs.log in checks. Review risk, owner, lanes, deployment and
package contract unchanged. Combined review and rollout pending.

The second review through 235d3e213 / 9f7737a2a / 58e6e456 by the same
standalone reviewer on all four lanes found a same-scope suspension
problem (Important) and missing cold placeholders (Advisory). Reproduced
both with a red mounted test, fixed them in 1931c64cb and clarified the
guide. The 194 focused cases, syntax checks, shipped browser and focused
history checks passed. Updated pinned packages and comparisons. No
migration or obsolete history. Earlier viewer and site passed. The first
application test on 987535e94 ran out of its aggregate 15-minute Go
web package budget after 1032 passed tests. The last case had been
running for two seconds. Use a longer aggregate budget on this host.

User approved both additions to all three verified master merges via
call_c28d339099f7428ea17bf7cc7f177de7 and asked to set only the snapshot
lead to 6.1 Sol with xhigh via call_357db848aebc4c25ae97b520f9efa2a8.
The running snapshot lead showed 6.2 Sol with high and the last completed
response used that setting. The existing managed ledger had no earlier
6.1 selection for that session. A guarded Chromium Save returned HTTP 200
with failed, native_rejected. A passive lookup of the same request on
the attested owner confirmed owner is busy with foreground work. Waiting
for idle on the passive native stream for one guarded portal Save.

The original idle window lasted less than the admission time. HTTP 409
stale_revision before submission. The user's clarification supersedes
the browser wait plan. Removed the uncommitted deferred-write experiment.
Activity grace committed as 8a2379e15 with 109 mounted cases passing.
Implementing the active selection and replay checks in design.md.

## Native selection and settings

Published c9af0da8811723836d6322c995cdc6eba13b7659 including 17098fff3.
The Nix-built owner/reader passed both real-owner disposable provider
tests. Held one request open, issued typed selections using the revision
from before the input, rejected stale and unauthorized requests, checked
the next tool cycle and reopened the same journal. The gateway went
from gpt-6.2-sol/high to gpt-6.1-sol/xhigh, including an intervening
effort-only round trip. Checked a gateway page during and after the
turn. Also verified the subscription request body on the direct route.
Local Go suites passed for the update checks, primary selection, live
history and browser contract. 195 mounted browser cases and 19 Ruby
host cases with 2048 assertions passed. Evidence in checks/test-active3.log,
combinedquick.log, hostquick.log and goquick.log.

At 11:19 CET a fresh idle observation on the old snapshot owner allowed
one new guarded Save under the existing authorization. The portal returned
completed for gpt-6.1-sol/xhigh and a new GET agreed. Native sequence 3090
showed the same pair and a committed receipt, preserving codex-lb. Last
completed response 3088 preceded the switch and still used 6.2/high.
No other model, member or session changed. Evidence in idle-second.log.
This is evidence of live settings persistence at the owner, separate
from the isolated in-turn tests. No production worker restart yet.

## Full candidate for final review

All three repositories on 2026-12-28-chat-wake, published, comparisons
captured. Full commits below and checks/{repository}.diff. High risk
due to persisted event ordering, mixed reader and writer generations and
the host update target. Same independent reviewer and all four lanes.
No migrations or superseded changes in the final series. The rejected
browser wait design was never committed. Each consumer has one generated
input change and configuration has a separate host authorization change.
No unrelated nodes, credentials, codex-web changes, new API or polling.
The native commit couples writer, replay, reader, retained command routing,
qualification and the package test because a separate writer rollout
would risk unreadable histories. The portal commit owns only busy feedback,
current selection terminology and the linked operator guide. README routes
and earlier checks above still apply. The generic dev-workspace Nix packages
and Go portal own select_primary and its consumers in the lead and team.
Preserve existing primary and New. The new detached target consumes the
same five source packages declared in the Aitherdev feature configuration.
Preserve legacy CLI slots for 93zs10 and 2n3fyy. Keep old owner behavior
until an explicit Update. The revision is opaque to clients. Direct input
still compares sequence, log end, and hash. Authorization and controller
checks remain live. Install host helper policy and viewer before using
Update. Retain the reader after adoption. No live upgrade until approved.
Deployment contract, generated lock comparison and hooks passed.
~~~
dev-workspace 635210d026d3da7a2decb535f6b42274817d1630..c9af0da8811723836d6322c995cdc6eba13b7659
c9af0da88 portal: show confirmed worker refusals in model settings
17098fff3 snajpagent: apply managed model changes between requests in a turn
8a2379e15 portal: keep the activity display steady during brief refresh gaps
1931c64cb portal: show confirmed lead settings while checking model choices
987535e94 tasks: keep transient background refresh failures quiet
e57be1b68 portal: refresh visible protected chats promptly after sleep
946026f0b history: finish short live transcript scans in one request
workspace 816913ad4fd76d3823189a3c749f75b219cc2fcd..0d10848c52b6819c6510a0e4561845b13b427991
0d10848c5 workspace: select chat recovery and active Snajpagent settings
vpsfree-cz-configuration 8e998fd648d6b5e9a636492f813fe022fa50bb10..86827d9894a6f707d149174fee6075ff949d1ce3
86827d98 aitherdev: authorize the active Snajpagent selection update
9f45e5e4 inputs: set devWorkspace to c9af0da8
~~~

## Addressing review

The user approved deployment and verified master integration of the
in-turn change in all three projects and updating only the snapshot
team at idle, in reply to call_457346f1046d4409bceac97931c25e16.
The retained settings and other sessions must be preserved.

Review of c9af0da88, 0d10848c5 and 86827d98 by /root/review_chat_wake,
gpt-6.2-sol xhigh, all four lanes. Blocking catalog I/O in the active
pump reproduced with the real subscription fixture. A settings lookup
now has a 2 s upper bound during work, with no change to the response
timeout or credentials. The stalled request is rejected with the same
revision usable after recovery. The reviewer also found stale package
guidance and missing direct History coverage. Updated the runtime host
guide and exercised the protected reader on both providers during and
after the switch. The mixed gateway launch additionally uses public
display. The older Room verifier failed on the switched journal, so
the update target now supplies the passive verifier built with its own
writer. Both native tests passed with the corresponding verifier and
reader and the history and restart checks. See checks/test-stall-before.log,
test-legacy-verifier.log, test-stall-after.log, native-catalog.log and
cat-quick.log. Focused Go, Ruby and mounted browser checks also passed.
Folded corrections into the same native commit on the feature branch.

## Asset test and release scope

Workflow Check run 52274284619 on c9af0da88 failed only the provider helper
asset assertion. The code imports v15 at all four call sites. Updated
the expected helper from v14 in that change and ran the asset and shipped
client checks on 4917f0d00. The superseded 73c10de6a build retains the old
assertion. Final run 52277105573 is a new push. Configuration master
changed from 8e998fd6 to 7994b267 for unrelated node key tooling and shell
packages. The Aitherdev machine, devWorkspace channel and locks were
unchanged. Regenerated the single pin on that base for the final revision.

The live snapshot currently uses 2n3fyy3g. Eight idle owners connected
and verified in checks/private/team-original at 11:33 CET. The lead and
six peers have 6.1 Sol/xhigh and the architect has 6.3 Astra/xhigh. A
guarded update can proceed only on a fresh idle observation and the
qualified source and target after deployment. No test prompts or further
selection writes planned. This rollout keeps the ordinary New writer
unchanged. Only sessions updated to the detached worker have in-turn
selection. Expanding the ordinary package chain would change the launch
and recovery authority outside this targeted upgrade.

## Committed release after review fixes

Quick checks passed again on the final head including BrowserAssetVersions.
Exact final comparisons captured, both consumer locks inspected, validation
passed. One consolidated runtime release for the active writer, reader,
its own Room verifier, tests and guide. One input update each and one
separate Aitherdev authorization. No migrations, new protocol, obsolete
commits or repeated streams. No consumer of the earlier unmerged inputs.
The verifier binding and recovery coverage merit focused follow-up on
the package and compatibility changes. Other review conclusions apply.
~~~
dev-workspace 635210d026d3da7a2decb535f6b42274817d1630..4917f0d00b724cbb4c4e636de449c5ed7d96bfc8
4917f0d00 portal: show confirmed worker refusals in model settings
01489b0f3 snajpagent: apply managed model changes between requests in a turn
8a2379e15 portal: keep the activity display steady during brief refresh gaps
1931c64cb portal: show confirmed lead settings while checking model choices
987535e94 tasks: keep transient background refresh failures quiet
e57be1b68 portal: refresh visible protected chats promptly after sleep
946026f0b history: finish short live transcript scans in one request
workspace 816913ad4fd76d3823189a3c749f75b219cc2fcd..7abdd3f1aedcbb25241ea868037b1e7b14e8fd86
7abdd3f1a workspace: select chat recovery and active Snajpagent settings
vpsfree-cz-configuration 7994b2674f4c19d653443af46e7fe1b59989883c..ff5af32079589953d62799223765a715db65cdc5
ff5af320 aitherdev: authorize the active Snajpagent selection update
96c729cc inputs: set devWorkspace to 4917f0d0
~~~

Final focused review by /root/review_chat_wake (gpt-6.2-sol xhigh)
on the ranges above, general, architecture and risk/compatibility.
No Blocking or Important issues. No obsolete history, repeated pins
or migrations. Accepted the rollback advisory. Once a Full team has
adopted this update, retain its matching host policy and update helper
with the viewer, reader and verifier. History with sealed prefixes above
32 MiB depends on this pairing. Do not downgrade any of these in isolation.
The runtime-host guide already calls for retaining the helper with the
serving applications. Package and live qualification next.

## Rollout

- [x] Package, CI and read-only preflight.
- [x] Aitherdev helper and viewer deployment.
- [x] Verify updated snapshot team and live browser behavior.
- [x] Verify remote master integration, release and push checks.

The older Check run 52276272727 failed on the same obsolete v14
assertion as 52274284619, confirmed in the failed logs. Final Check
52277105573 attempt 1 passed on 4917f0d00, including the full package
and session creation smoke. The matching installed package and supervisor
checks passed, as did six disposable native runs (two active selection
cases plus two upgrade cases per predecessor), site policy checks and
confctl build for Aitherdev. Evidence in checks/verified-feature.log,
package-batch.log, replay.log, site.log, host.log and build.log.

Machine claim 34dd46da-1013-4ecd-b561-12c9dcbc6fa8. Preserved the system
generation and profile. Installed only the checked new helper rule from
nv7qnl0gksggbgc8yyylx06sqxl4a1jf with visudo. Backup on Aitherdev at
/root/sudoers-before-34dd46da-1013-4ecd-b561-12c9dcbc6fa8. The selected
portal service now uses v2r4smyxqbz1dkzw8ps0f4cjc23vhw5g, PID 2169252.
Portal overrides, observations and MCP recovery files are under the
administrative recovery root for this initiative, recovery/activation-hm297sxi.
Health, socket peer, assets, MCP and readiness passed. No changes to
the 9 supervisors, 75 workers or delivery inventory during this reconnect.
Pre-deployment and post-viewer snapshot checks matched, 100 entries,
Send, lead selection and 12 task states. One update was submitted at
11:54 CET on confirming all eight workers idle. Only targetId was sent.
The interrupt and goal flags describe capabilities only, neither requested.
The live browser batch uses parent monitoring after a utility launch issue.
- helper `/nix/store/xskw1yar78s3ilngbw3xf32r5acsk209-workspace-snajpagent-update-host`
- primary `/nix/store/ac6dwbw1yi3sy9f72iqrnmbipmjjggia-dev-workspace-0.2.0`
- repaired `/nix/store/l8m3iri9apsgr36wgqv49izqh8ivp346-snajpagent-0.99.9-8ac06ab1`
- target `/nix/store/dkkwmcsh9ain01vlxdsy0qi27pn874xf-dev-workspace-0.2.0`
- verifier `/nix/store/a08327l6sc07jg7zgzfyhxpig4ym60dj-snajpagent-room-verifier-0.99.9-8ac06ab1`
- viewer `/nix/store/v2r4smyxqbz1dkzw8ps0f4cjc23vhw5g-dev-workspace-0.2.0`

### Snapshot recovery

Stop succeeded. The original operation paused during stopped Room
verification. A receipt-bound retry gave the same result. Preserved
the creation, operation and admitted cut under checks/private/paused.
Passive replay isolated the refusal to the lead's extended Room
interval (3090 through 3110). Five other intervals verified, two
were unchanged. Keep deployment ownership during recovery.

### Confirmed shutdown issue and review

The native verifier rejected the lead's single-record checkpoint at 3099,
between peer quit events, because it allowed such a record only after the
last disconnect. The fixed verifier passed its compiled callbacks and
independently checked all six changed intervals against their admitted
coordinates. Two journals were unchanged. A substituted route generation
was rejected. See checks/close-replay.log. The same receipt, immutable
journal, worker target, reader, helper, policy and original consent remain
in force. The repair adds no periodic work, RPC, disk pass or background
work. One constant-time kind check per record in the bounded shutdown
scan permits only a matching single-record checkpoint batch. The complete
disconnect set is still required.

Reviewer /root/review_chat_wake, installed gpt-6.2-sol xhigh, returned
no findings on the four-lane high risk review after the correction.
All three full histories below were checked against the final diff.
No migrations or superseded approaches. One final generated pin per
consumer, with unchanged host authorization separately. Previous builds
are recorded above and checks/before-close keeps their comparisons.
Only the runtime itself had a supported intermediate consumer. The live
admitted target was constructed on 4917f0d00 and cannot change during
the operation. The viewer assembly in checks/recovery.nix uses that
application and the corrected passive companion from 94c7802bc.
Compared Nix derivation environments, only the verifier path and digest
in ldflags and the resulting output differ. The exact deployed helper
authorization is unchanged. See checks/recovery-paths.json. Deployment
contract, captures, portal repository comparisons and task reference
scan passed.

~~~
dev-workspace 635210d026d3da7a2decb535f6b42274817d1630..94c7802bcd75fb8c7d5006f363b06dc010ad605e
94c7802bc snajpagent: verify checkpoints between Room disconnects
4917f0d00 portal: show confirmed worker refusals in model settings
01489b0f3 snajpagent: apply managed model changes between requests in a turn
8a2379e15 portal: keep the activity display steady during brief refresh gaps
1931c64cb portal: show confirmed lead settings while checking model choices
987535e94 tasks: keep transient background refresh failures quiet
e57be1b68 portal: refresh visible protected chats promptly after sleep
946026f0b history: finish short live transcript scans in one request
workspace 816913ad4fd76d3823189a3c749f75b219cc2fcd..d65d8fff286fd33c2f69e53863f81b76f45c9730
d65d8fff2 workspace: select chat recovery and active Snajpagent settings
vpsfree-cz-configuration 7994b2674f4c19d653443af46e7fe1b59989883c..e58fcb28013b6d2785d06235924850d4ba982cdd
e58fcb28 aitherdev: authorize the active Snajpagent selection update
c66561a2 inputs: set devWorkspace to 94c7802b
~~~

Browser verification with the new assets completed without JS errors.
On return, the first History request started at 35/39 ms on cluster/NFS.
The transcript refreshed in 2.58/8.97 s versus 3.53/11.14 s before.
Visible 20 s clock jump triggered History at 794/803 ms, restoring
the reply withheld in browser memory in 3.17/9.64 s. The larger NFS
journal still needed a second HTTP request. The idle cluster had a Send
offer, the busy NFS lead had no idle Send offer. Both Room views loaded
100 rows and paged to 200 unique rows without warning. Tasks and Activity
kept their previous state during synthetic short failures, no warning.
The model dialog showed its disabled values in 72–208 ms and verified
choices in 1.98–2.08 s. See checks/{after,clock-after,settings-after,
board-after,activity-after,rooms}.log. No test message sent to live owners.

### Live recovery succeeded

Verified machine mapping against e58fcb28. Replaced only the paired
viewer with 6sbpkp7qansswzgf17rwdr0shqgsg6g4, PID 2314040, using
the same operator override and MCP switch as the first rollout. Backup
under the initiative recovery root in recovery/activation-12nujcy2.
Verifier sq4hrdx9d5fx5p2nmx7h3x4ab5pb5mpa has SHA256
8211b0f17dc3730a542ebfa01ccfcf12b6be3ff0fa3220bb9726568bf3712b03.
The compiled verifier regression, preflight, serving checks, health,
assets, socket and MCP checks passed. The package check explicitly
expects a supervisor identity mismatch on its invalid launch fixture.
The portal's receipt-bound retry reused the original target and journal,
without interrupt or goal consent. Attempt 3 completed at 12:13 CET.
No direct repairs of native state. The supervisor uses the original
approved dkkwmcsh9ain01vlxdsy0qi27pn874xf update. The portal now
reports already_current.

All eight ready on the expected executable with new instances, original
native session IDs, no loss of journal sequence, same providers, models,
efforts and room members. Lead 6.1 Sol/xhigh on codex-lb at sequence
3136. The authorized Save was applied at idle on the previous owner.
No additional prompt or Save submitted. Chromium confirmed current model
and effort, 100 chat entries, Send, 12 unchanged task IDs and statuses,
and 152 distinct Room rows with a connected, writable route. Reopened
settings twice, 219 and 77 ms to display, 2081 and 1932 ms to enable.
Changing a compatible model retained reasoning and enabled Save. Full
inventory once again 75 workers in 9 live supervisors. The other 67
workers, creation records and managed delivery inventory were unchanged.
See checks/recovery-{activated,operation,snapshot,settings,inventory}.log
and checks/{post-model,verified-snapshot,snapshot-room}.log.

### Pre-merge decision

The final complete history check at 12:19 CET matched the review above
through 94c7802bcd75fb8c7d5006f363b06dc010ad605e,
d65d8fff286fd33c2f69e53863f81b76f45c9730 and
e58fcb28013b6d2785d06235924850d4ba982cdd against unchanged bases.
One pin per consumer and no migrations or outstanding review findings.
User explicitly approved verified master integration for these three
repositories including in-turn support and updating the snapshot team.
We are using the isolated clean targets, including the detached workspace
target under administrative recovery so shared divergent master and
unrelated local work remain intact.

Feature Check 52281388759 attempt 1 passed. All twelve real native test
cases passed across the two providers and five predecessors. Installed
target, site and host builds passed. Final Aitherdev confctl generation
2026-12-28--12-11-06 matches live dev-workspaces policy and sudoers,
checked directly with cmp and visudo. The site build's isolated PATH
alias warning was nonfatal. See checks/close-{active,site,host,target,
feature-ci}.log and checks/final-check.log.

### Remote integration proof

FF-only SSH pushes and fresh ls-remote verification from 12:19 to 12:20
CET succeeded for all three master branches. Proof in checks/merges.log.
Each repository claim released immediately. Exact remote heads

- dev-workspace 94c7802bcd75fb8c7d5006f363b06dc010ad605e
- workspace d65d8fff286fd33c2f69e53863f81b76f45c9730
- vpsfree-cz-configuration e58fcb28013b6d2785d06235924850d4ba982cdd

Confirmed ancestry of the original application revision and corrected
verifier. The final consumer input pair selects the corrected release.
Final Aitherdev system build 6bg8px1pdcvya1p4962ii0dnmrk1f2sv matches
the installed policy exactly. No outstanding recovery effects. The
first and second activation backups and live Nix references are retained.

Released Aitherdev claim 34dd46da-1013-4ecd-b561-12c9dcbc6fa8
at 12:20 CET after proof. Removed all three clean detached integration
checkouts. Retained published branches and registered worktrees.
Check 52284092265 attempt 1 on master passed on 94c7802bc.
No managed runtime monitoring interface here. Direct parent observation
after problems starting the separate utility. No other observer of this run.

### Aitherdev storage

Under ~/.local/state/dev-workspaces/administrative-recovery/2026-12-28-chat-wake,
the registered roots were verified via nix-store --query --roots.
Keep the recovery-viewer and recovery-verifier while serving or needed
for recovery. The recovery-viewer closure includes the primary, helper,
reader, detached target and writer. Keep pair and pair-1 through the
last live use of the associated journal format. Retain viewer and verifier
for the preceding deployment until the next verified replacement removes
that rollback obligation. Do not downgrade any component independently.
Recheck all retained readers and the host policy before releasing them.

- recovery-viewer uses /nix/store/6sbpkp7qansswzgf17rwdr0shqgsg6g4-dev-workspace-0.2.0
- recovery-verifier uses /nix/store/sq4hrdx9d5fx5p2nmx7h3x4ab5pb5mpa-snajpagent-room-verifier-0.99.9-8ac06ab1
- pair uses /nix/store/l8m3iri9apsgr36wgqv49izqh8ivp346-snajpagent-0.99.9-8ac06ab1
- pair-1 uses /nix/store/k3dhwaw62ncp2n48l1a37z0s6yk0am09-snajpagent-0.99.9-ad9f7708
- viewer uses /nix/store/v2r4smyxqbz1dkzw8ps0f4cjc23vhw5g-dev-workspace-0.2.0
- verifier uses /nix/store/a08327l6sc07jg7zgzfyhxpig4ym60dj-snajpagent-room-verifier-0.99.9-8ac06ab1

Removed the temporary verifier duplicate and test-only roots after
the builds, unpacked native trees and compiled inspection probes.
Compressed earlier raw package and CI logs. Kept compact checks and
private replay evidence under checks/, outside tracking commits.

## Completion

At 12:36 CET, the final master Check passed on the exact approved
dev-workspace commit, including session creation smoke and essential
application contracts. See checks/verified-master.log. Rechecked the
original completed update receipt, running supervisor, eight owners,
enabled room, viewer, machine release and remote ancestry. No pending
work. Session remains open. Use the upgraded owner for in-turn model
and reasoning changes. Ordinary New and older workers keep their
previous behavior. Provider switches still require idle.
