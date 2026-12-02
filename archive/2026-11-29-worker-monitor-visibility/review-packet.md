# Worker monitor visibility and activity refresh — review packet

Assembly owner: implementer0, E1/E2. This packet consolidates package-owner
evidence; it is not an independent review. **Current status: both R1 findings
are remedied and accepted; consolidated head
`8fe8db89ad4d4ee98258b57b6efe5cb1238040a6` is published after a two-line
fixture correction; fresh exact-head CI is running.** See the [R1/E2 appendix](#r1-remediation-and-e2-consolidated-final-receipt)
for current ranges, acceptance, equivalence and CI receipts. The original packet
below records the pre-review head `e806ace3` and remains historical context.
Lead owns acceptance and verification decisions. E1/E2 added no test reruns.

## Requested outcome and boundaries

The user requested visible monitor context for idle workers, with a portal list
linked from worker status, then authorized implementation and added a repair for
frequent “Activity unavailable” / “Timing update unavailable” messages. The
accepted [plan](plan.md), current [design brief](design.md) and
[activity diagnosis](activity-diagnosis.md) bound this change.

Acceptance:

- Resources → Monitors lists retained monitors, with recipient-specific links
  beside conversation and Team activity. Active counts use the same safe read
  projection as the list and only the exact current recipient. Terminal results
  and notification status remain distinct from live monitoring or resumed work.
- Read admission preserves session observation, saved native lead targets and
  Pi session/member generation scope. Empty, unavailable and unsupported are
  distinct. Reads expose deliberate safe fields, use bounded passive evidence,
  and do not load/send/poll/reconcile/write monitor records.
- Native/direct-CI/Pi records share one presentation contract. Pi retains source,
  result and notification facts while reporting unsupported live utility health.
- Transcript transitions promptly refresh stale idle activity, retaining one
  follow-up when an older read is pending. Server idle-cache invalidation
  coalesces behind existing read/concurrency/cycle budgets. Real errors,
  identity/freshness checks, timing totals and coverage remain authoritative.
- Conventional Resources controls, keyboard behavior, multiple attempts,
  selection/focus/pause and late-response behavior work in the rendered page.

Non-goals: monitor controls; registration, scheduling or wake semantics; a new
monitoring framework/heartbeat; persisted health; activity duration fabrication;
provider/runtime restarts; dependency upgrade; deployment or default-branch
integration. The design rejected altering native activity state/timing to encode
between-turn monitor context. The activity diagnosis did not justify weakening
coherence checks or assuming every unavailable message has the same cause.

## Repositories, exact range and commit ownership

Only **aither64/dev-workspace** is changed. Canonical remote:
`git@github.com:aither64/dev-workspace.git`; branch
`2026-11-29-worker-monitor-visibility`; worktree
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/dev-workspace`.

- Base: `857b16b75e7958f7595a661a0c8779120cdf2e7e`.
- Final head: `e806ace3880c2b2dfc8e7673b010365555e0689f`.
- Exact final range:
  `857b16b75e7958f7595a661a0c8779120cdf2e7e..e806ace3880c2b2dfc8e7673b010365555e0689f`.
- codex-web has no feature branch/change in this initiative. DW consumes
  `github.com/aither64/codex-web v0.0.0-20261125123740-f7b22deccea4`, exact CW
  revision `f7b22deccea4dad0bb222dc982e84f905ca3b88a`; current design and A1
  diagnosis agree no CW change is needed. The DW `portal/go.mod` pin is unchanged.

| Order / package | Exact commit | Rationale and split |
| --- | --- | --- |
| 1 / M1, implementer0 | `4f9a511898e8978c864ff17700893375f22bf2af` — `portal: expose read-only monitor inventory` | Domain projection, session-bound HTTP adapter, fixtures and owning contract documentation form one additive read feature. Lead accepted the exact domain/HTTP evidence and targeted handler/identity sample. |
| 2 / M2, implementer1 | `5a59d514418f1cd64aeef93d8dfefcdb824c71de` — `portal: show recipient-specific monitor status` | Shared Resources UI, exact-recipient indicators, monitor refresh module and real-browser fixture. Separate from API and activity correction. The isolated history-fixture `monitorView: null` support belongs here because the monitor mount creates that dependency. |
| 3 / A1, implementer2 | `e806ace3880c2b2dfc8e7673b010365555e0689f` — `portal: refresh activity across transcript transitions` | Diagnosed browser/server idle refresh race, focused regressions and short owning activity documentation. Separate behavior; monitor hooks/support remain in M2. |

This is the **complete** base-to-head series, in order. Each commit's parent is
the preceding row (M1's parent is the base). Final diff: **18 files, 2,081
insertions, 31 deletions**. M1: 7 files / 1,302 insertions; M2: 9 files /
514 insertions / 9 deletions; A1: 5 files / 265 insertions / 22 deletions.

| Owner | Files / final-diff purpose |
| --- | --- |
| M1 | `portal/internal/monitoroperation/view.go`, `view_test.go`: strict retained read projection, passive health and tests. `portal/internal/web/monitor_view.go`, `monitor_view_test.go`: admitted HTTP read and fixtures. `portal/internal/web/server.go`: exact monitor path dispatch with GET-only handler/405. `portal/internal/agentbackend/README.md`: Pi live-health limitation. `docs/workspace-portal.md`: monitor contract/UI subsection only. |
| M2 | `portal/internal/web/static/monitors.mjs`; `monitor_view_browser_test.cjs` and `.go`; monitor additions in `static/style.css`; `templates/session.html`; app URL bumps in `templates/index.html` and `templates/automatic-archival.html`; monitor import/mount/pause/resume/selection hunks in `static/app.js`; isolated history fixture support in `read_cycle_browser_test.cjs`. |
| A1 | `portal/internal/web/activity.go`, `activity_test.go`, activity hunks in `static/app.js`, activity regressions in `read_cycle_browser_test.cjs`, and the opening activity paragraph in `docs/workspace-portal.md`. |

Final changed-path inventory (A = new, M = modified):

```text
M docs/workspace-portal.md
M portal/internal/agentbackend/README.md
A portal/internal/monitoroperation/view.go
A portal/internal/monitoroperation/view_test.go
M portal/internal/web/activity.go
M portal/internal/web/activity_test.go
A portal/internal/web/monitor_view.go
A portal/internal/web/monitor_view_browser_test.cjs
A portal/internal/web/monitor_view_browser_test.go
A portal/internal/web/monitor_view_test.go
M portal/internal/web/read_cycle_browser_test.cjs
M portal/internal/web/server.go
M portal/internal/web/static/app.js
A portal/internal/web/static/monitors.mjs
M portal/internal/web/static/style.css
M portal/internal/web/templates/automatic-archival.html
M portal/internal/web/templates/index.html
M portal/internal/web/templates/session.html
```

## History, migrations and compatibility provenance

Owner inventory and the complete three-commit metadata agree: there are **no
migrations**, persistence-schema, receipt-format, binding-format or
runtime-authority changes. Migration merge/release/deployment/external-use
provenance is therefore not applicable. Owners report no publication, merge,
release or deployment of this feature; no intermediate feature state needs a
supported migration path. Existing persisted-format readers remain unchanged.

Each owner folded pre-commit corrections into its one focused commit; no
obsolete committed approach, fixup or transitional compatibility stream remains
in this series according to owner provenance. There are **no repeated
dependency/channel/input/generated-artifact update streams** and **no dependency
or lockfile bumps**. Template asset URL changes belong to the single UI commit,
not successive dependency updates. No intermediate commit is retained for a
release, deployment or external-consumer boundary. The independent reviewer must
explicitly assess whole-history consolidation and migration lineage rather than
inherit these owner inventories as review approval.

This is additive API/UI exposure over existing stores. Old clients ignore the
new endpoint; a new UI on an older server reports missing-route support as
unsupported. Saved targets are never retargeted. A runtime reactivation can keep
recipient identity while invalidating native launch health; direct CI instead
uses current admission with independently fresh source/poll proof. Existing
forward package recovery and retained-state readers remain in place. Deploy
API/assets together only after separate approval; no deployment was performed.

The local workspace operator is trusted under repository AGENTS.md. Review
remote input validation, identity, authorization, secret handling and concurrent
state changes within that boundary; do not expand the task into resisting an
already-compromised local operator.

## Owning interfaces and consumers

DW's existing monitor domain owns retained native/Pi operations and direct-CI
observer records. M1 reads the strict `Store.List` / `ListObservers` snapshots,
projects an allowlisted DTO and adds
`GET /api/sessions/{slug}/monitors`. The page's `X-Session-Observation` is required.
Existing native authority, `LeadTarget` / `SameLeadOwner`, Pi scoped read and
generation admission remain their respective identity owners.

Native health consumes the pinned CW client's existing cold
`ReadThreadMetadata(..., true)` and bounded `ReadTurnState` APIs, checking exact
saved project/thread/cwd/accepted turn. Direct-CI in-flight health consumes the
existing controller's passive exact `OwnsPoll` proof, without initialization on
GET. Pi has no passive live-utility activity API; accepted lookup/submission is
not execution evidence. Shared browser consumers are the session Resources view,
conversation activity context and Team cells; no backend-specific UI branch or
new CW interface is required.

A1 changes DW's activity cache/read composition and shared browser refresh
coordination. The pinned CW activity contract and native timing calculations are
unchanged. The same browser fixtures exercise representative native/Pi consumer
composition. See the owner diagnosis for the exact original read race and limits.

## Documentation routing and fidelity inventory

| Topic | Reader / class | Authoritative destination | Supporting evidence / limits |
| --- | --- | --- | --- |
| Monitor API, recipient/health/notification distinction, UI and refresh semantics | Portal users and developers / reference | DW `docs/workspace-portal.md#read-only-monitor-inventory` | M1 commit plus final M2 rendered fixture; lead directly applied required writing pass. Current supported behavior, with no rollout claims. |
| Pi monitor-health capability limitation and shared read boundary | Adapter developers / reference | DW `portal/internal/agentbackend/README.md#monitor-inventory` | M1 native/Pi projection fixtures and scoped Pi HTTP read fixtures; links to portal contract. |
| Passive activity reads, accepted transitions, cached-idle invalidation and retained stale totals | Portal users and maintainers / reference | DW `docs/workspace-portal.md`, opening “Passive reads and current activity” explanation | A1 commit `e806ace3`, owner diagnosis, red regression and green Go/Node evidence; lead approved the idle-only boundary and final wording. |
| Diagnosed failure, own-session sample, exact source/package relation and execution evidence | Initiative participants / individual investigation and execution | [activity-diagnosis.md](activity-diagnosis.md), [state.md](state.md), `verification/` receipts | These are session records, not reusable product/runbook instructions. Raw logs/manifests are untracked disposable evidence. |
| Development/package check recipe | Developers / how-to | DW README “Development” and AGENTS.md development commands | Existing documented application-check command, quoted below. No new harness or recipe is introduced. |

DW README already links `docs/workspace-portal.md` as the portal guide and
retains its entry-point role. The adapter README links the single monitor
contract. No documents/anchors were moved or removed; no supported upgrade or
recovery procedure is retired. No deployment runbook change is needed because
this initiative does not perform a rollout or change persisted formats.

## Quick verification and failed-attempt disposition

Evidence comes from owner reports and existing receipts; E1 runs no tests.

| Check / exact command | Result and input identity | Evidence / disposition |
| --- | --- | --- |
| M1 Nix `gofmt -w` on its four new Go files; `git diff --check` and staged whitespace check | Passed before `4f9a5118`; no hook framework declared, hooks directory had only samples, no bypass | M1 final report `80272d60b8af45f1a22e52133f06a0b1`. |
| A1 browser `nix develop --command node --test portal/internal/web/read_cycle_browser_test.cjs` | 38/38 passed, Node 0.7s excluding Nix setup | [activity diagnosis](activity-diagnosis.md#a1-implementation-follow-up). Original two transition tests failed as intended; four intermediate history-harness failures were missing `monitorView: null` composition support, corrected without weakening assertions. |
| Shared initial batch: `nix develop --command bash /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/activity-go-batch.sh`; expected-red Go overlay then `go -C portal test -mod=readonly -count=1 -run '^(TestActivity\|TestMonitorView\|TestResourcesTemplateUsesOneParentAndAccessibleNestedPanels\|TestBrowserAssetVersionsForRetryAndQuestionUI)' ./internal/monitoroperation ./internal/web` | Native operation `27fb724d-970b-4896-9024-74171b5bfe9c`; input manifest SHA256 `291e4277cd01b5a872b527a22b61e7d056101aa9175e1fd833b35662062c9cdf`; terminal exit 1 after 102s, all command effects accounted for | Expected A1 red assertion reproduced (3.02s); all 13 selected current A1 Go tests ran without failure/skip; monitor domain passed 0.586s. **Whole web batch failed**, so no aggregate green claim. See `verification/activity-red.jsonl`, `activity-red.stderr`, `activity-green.log`. |
| M1 affected green: `nix develop --command go -C portal test -mod=readonly ./internal/web -run '^(TestMonitorViewHTTP\|TestMonitorViewPostProbe)' -count=1` | Exit 0; web 1.375s, about 20s including Nix/compile; final M1 source included in `4f9a5118` | Corrected fixture used `RecoveryStore.Set(automatic=false, activate=true)`, which intentionally clears active grants. Fixture now uses enabled execution; production admission correctly refused held state. Adapter post-probe identity/health separation fixed with exact regression. Initial compile-only error `receipt.Slug` was corrected to `receipt.Request.Slug` before shared batch. |
| M2 rendered browser `go -C portal test -mod=readonly -count=1 -run '^TestMonitorViewBrowser$' ./internal/web` in pinned Nix/Playwright environment below | Final inline session `89491`, exit 0; web 16.614s; Chromium and Firefox; reported by lead and M2 owner | [Final browser log](verification/monitor-ui-final.log). Earlier Team locator used link role instead of existing tab; the browser-only rerun then reached the final selection assertion but froze timers after asynchronous sync response and missed `new-recipient`. Both were fixture-only repairs; final assertions retained, no product/activity source change during repair. |
| M2 syntax: `nix develop --no-update-lock-file -c bash -c 'node --check portal/internal/web/static/app.js; node --check portal/internal/web/static/monitors.mjs; node --check portal/internal/web/monitor_view_browser_test.cjs'` | Exit 0 | Final owner report; syntax checks were repeated only after affected fixture/module corrections. |
| M2 Resources: `nix develop --no-update-lock-file -c node --test portal/internal/web/resources_browser_test.cjs` | 2/2 passed | Existing resource navigation consumer checks. |
| M2 retained pure matrix: `nix develop --no-update-lock-file -c bash -c 'gofmt -w portal/internal/web/monitor_view_browser_test.go; node portal/internal/web/monitor_view_browser_test.cjs'` | Exit 0, “Monitor identity, count, terminal, health and URL contracts passed” | No-URL existing CJS path returns before loading Playwright; `TestMonitorViewContracts` uses that same durable fixture. Formatting preceded frozen capture. An earlier ad hoc inline matrix is superseded by this repeatable fixture evidence. |

A1 browser expected-red command was
`nix develop --command node --test --test-name-pattern='new transcript transitions|still-idle response' portal/internal/web/read_cycle_browser_test.cjs`;
its two intended assertions failed on the original implementation. Owner confirms
all four A1 code/test files at final commit are byte-identical to their passing
shared manifest `291e4277` inputs; staging/commits introduced no source changes.
M2 final browser likewise exercised the final combined M2/A1 bytes before commit.
Evidence reuse is scoped to those unchanged inputs, not a claim of full-package
or deployed verification.

Existing receipts: [initial batch recipe](verification/activity-go-batch.sh),
[original-source expected red](verification/activity-red.jsonl),
[shared green-phase log with the two later-corrected failures](verification/activity-green.log),
[intermediate browser-only failure](verification/monitor-green-rerun.log), and
[final browser green](verification/monitor-ui-final.log). Raw receipts remain
untracked/disposable; the owner diagnosis and this packet retain their meaning.

Initial shared environment: selected utility package
`/nix/store/zzb605qj57njx5bdhmjpawk8fi8qvwyr-dev-workspace-0.2.0`, catalog
`4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`,
Luna/low full-access utility; native thread
`01a22c24-c961-7622-b3ee-3fe5f338237c`, turn
`01a22c24-cf95-7c10-9507-c8f89d765bef`. This identifies the check owner, not the
candidate package or a deployment.

Configured-host WebUI checks use an absent `DEV_WORKSPACES_CODEX_PROVIDERS`
catalog. Browser receipts pin `NODE_PATH` to
`/nix/store/fg778x0631ld4xd8fim2kbvxll5715xp-playwright-test-1.59.1/lib/node_modules`
and `PLAYWRIGHT_BROWSERS_PATH` to
`/nix/store/f0rap655j6wmqbfvqdw445kwcxkxwf7n-playwright-browsers`, with
`PORTAL_BROWSER_TEST=1`. Loopback TLS certificate warnings appeared alongside
browser attempts; they are not the asserted locator/timer failure causes.

## Review scope, risk and residual limits

Proposed risk: **high**, because session/read authorization, immutable recipient
binding and retained-state/mixed-version compatibility are part of the feature.
Proposed lanes: **general, architecture and repetition, scope and proportionality,
risk and compatibility**. The assembler read the mandatory-review skill and all
four lane references. Lead makes the final classification and invocation.

Retained reviewer candidate: `reviewer0`, thread
`01a2286b-ec26-7a72-8a1e-06b0ed5802e5`, `gpt-6.1-sol`, `xhigh`, review purpose,
read-only saved access. Same-session roster revision 37 verified during E1.
Lead must confirm current independence/capacity and assign without overrides.
No reviewer has been invoked by E1; no review outcome is asserted.

Residual limits: Pi passive utility health remains unsupported; freshness is a
conservative display budget, not an SLA. Saved notification acceptance is not
proof of worker resumption. The live own-session thread/activity pair was healthy
during diagnosis; no affected user's actual browser timeline was captured. A1
addresses demonstrated refresh races, not every possible unavailable condition.
Candidate deployment and live usability are unverified and unauthorized here.

## Next phase and longer verification

Historical pre-review plan: the following checklist and package recipe preceded
R1 and is superseded by the [R1/E2 appendix](#r1-remediation-and-e2-consolidated-final-receipt).
At that checkpoint, complete owner reports, exact three-commit series, clean
final tree and focused green evidence were assembled for final review. Resolve
Blocking findings and fix or explicitly decide Important findings before longer
checks. No merge/deploy approval is implied by any phase.

After review, run the repository's documented application-check target from the
final committed worktree:

```sh
nix build --no-link --print-build-logs .#checks.x86_64-linux.package
```

This existing target covers Go, Node and review-editor checks, including pin
contracts, without selecting/deploying a package. Use the repository Nix inputs
and daemon/cache access; retain the exact final head, input/derivation identity,
command, result and log receipt. Nix check isolation supplies tools/environment;
do not substitute source-check vendor mode for focused `-mod=readonly` runs.
Runtime is **unknown** from current owner evidence and may exceed one minute;
the lead registers one fresh monitor-owned batch before launch. Stop observation
at authoritative completion/failure and return logs to the appropriate owner;
do not retry automatically, treat silence as failure, or leave uncertain command
effects unaccounted for. Unexpected local kernel builds require the documented
verification escalation. Do not broaden to all flake/VM checks without an
additional requirement or identified risk. No live monitor/CI launch is needed
merely to validate this read-only visibility feature.

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-worker-monitor-visibility/).

## R1 remediation and E2 consolidated final receipt

Current as of the lead's E2 acceptance/publication report on 2026-11-30:
both Important findings are fixed and accepted. The feature branch is published
at `cb340ff7961b045eb6f20c9db38f81ed5f3d9d4b`; final-head Check CI is in
progress. CI success, deployed usability and default-branch integration are not
asserted. No merge/deployment/lifecycle action is authorized by these receipts.

### Review and accepted narrow remediations

[Original independent review](review.md) remains unchanged. Reviewer0 assessed
the complete original range
`857b16b75e7958f7595a661a0c8779120cdf2e7e..e806ace3880c2b2dfc8e7673b010365555e0689f`
in all four lanes: two Important findings, no Blocking findings. Review file
SHA256 before and after E2 is
`bfc2615ae8704b9259f7eea11f1c16c7fe752bf4631955304584c9ebefb41a0f`.

| Finding / owner | Exact corrective commit before consolidation | Remedy, evidence and acceptance |
| --- | --- | --- |
| R1-01 / M1 implementer0 | `a2498144032ed0ea0aa65b5eb1122448487db1c1`, parent `e806ace3880c2b2dfc8e7673b010365555e0689f` | Valid ordinary authority/recovery preserves catalog-free recipient identity. Absent passive provider proof remains unknown and cannot authorize a native probe/effective count. No native provider lookup/fallback; malformed/conflicting/held admission remains intact. Added pending-result/current-recipient, no-probe and genuine-hold regressions. Lead accepted exact remedy and focused evidence. |
| R1-02 / M2 implementer1 | `a3dff26fe17039975a073cc8cd6c3edfeda4c613`, parent `a2498144032ed0ea0aa65b5eb1122448487db1c1` | Mounted Pi reads supply the selected member's existing generation with observation/scope; selection identity includes generation and accepted Team replacement invalidates old reads. Shared monitor module and strict server contract remain unchanged. Actual Pi lead/member mounted fixture covers admission, missing/old generations, late generation/scope replies, unchanged retained bytes and zero native effects. App asset version moves directly to 88 after consolidation. Lead accepted exact remedy/fixture sample and focused green. |

The lead judged these corrections direct narrow remediations under the mandatory
review policy; no new lane/rerun was required. The rewritten SHAs are successors
to the reviewed range plus the accepted corrections, not a claim that the
original review ran on different commit IDs.

R1-01 focused warm check (exit 0; domain 0.535s, web 1.606s), from the DW worktree:

```sh
nix develop --command go -C portal test -mod=readonly \
  ./internal/monitoroperation ./internal/web \
  -run '^TestMonitorView(HTTP|Native|Probe|Multiple|Unknown|PostProbe)' -count=1
```

R1-02 final green command, process `42065`, exit 0, web 34.039s,
[green log](verification/m2-r1-green.log):

```sh
nix develop --no-update-lock-file -c bash -c 'set -o pipefail
export NODE_PATH=/nix/store/fg778x0631ld4xd8fim2kbvxll5715xp-playwright-test-1.59.1/lib/node_modules
export PLAYWRIGHT_BROWSERS_PATH=/nix/store/f0rap655j6wmqbfvqdw445kwcxkxwf7n-playwright-browsers
export PORTAL_BROWSER_TEST=1
go -C portal test -mod=readonly -count=1 -run "^TestMonitorView(Contracts|PiBrowser|Browser)$|^TestBrowserAssetVersionsForRetryAndQuestionUI$" ./internal/web 2>&1 | tee /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/m2-r1-green.log'
```

The mounted Pi regression failed as expected before correction with absent
generation ([expected-red log](verification/m2-r1-pi-red.log), watcher process
`1328`). M2 disclosed an accidental duplicate parent red process `66017`
([duplicate red log](verification/monitor-pi-r1-red.log)); both completed, and all
owned process effects were accounted for before delivery. No rerun was performed
for E2's tree-identical history rewrite.

### Exact final history and retained provenance

Upstream `origin/master` remained
`857b16b75e7958f7595a661a0c8779120cdf2e7e` after E2 `git fetch origin` and fresh SSH
`git ls-remote origin refs/heads/master`. The lead independently checked that
freshness, the clean final tree/index, whitespace and the exact three-commit
series. No baseline change or rebase conflict occurred.

Final range:
`857b16b75e7958f7595a661a0c8779120cdf2e7e..cb340ff7961b045eb6f20c9db38f81ed5f3d9d4b`.

| Final order / full SHA | Exact old → new mapping |
| --- | --- |
| `ca795a6b2c5c294cf37ccac1637b9f4db361ff08` — `portal: expose read-only monitor inventory` | Original M1 `4f9a511898e8978c864ff17700893375f22bf2af` plus accepted R1-01 `a2498144032ed0ea0aa65b5eb1122448487db1c1`; one final logical commit, 7 files / 1,402 additions. |
| `3612c75e8dc953c61229daf315dc448ddaef10c2` — `portal: show recipient-specific monitor status` | Original M2 `5a59d514418f1cd64aeef93d8dfefcdb824c71de` plus accepted R1-02 `a3dff26fe17039975a073cc8cd6c3edfeda4c613`; one final logical commit, 9 files / 671 additions / 9 deletions. |
| `cb340ff7961b045eb6f20c9db38f81ed5f3d9d4b` — `portal: refresh activity across transcript transitions` | A1 `e806ace3880c2b2dfc8e7673b010365555e0689f` replayed with an identical patch; 5 files / 265 additions / 22 deletions. |

Old refs are retained in the same DW repository:

- `refs/dev-session/2026-11-29-worker-monitor-visibility/e2-reviewed-r1` →
  `e806ace3880c2b2dfc8e7673b010365555e0689f` (original reviewed range).
- `refs/dev-session/2026-11-29-worker-monitor-visibility/e2-corrected` →
  `a3dff26fe17039975a073cc8cd6c3edfeda4c613` (accepted corrected five-commit range).

`git range-diff` was evaluated for both old ranges against the final range. Its
corrected-range mapping is:

```text
1: 4f9a5118 ! 1: ca795a6b  M1 with its accepted correction folded
2: 5a59d514 ! 2: 3612c75e  M2 with its accepted correction folded
3: e806ace3 = 3: cb340ff7  unchanged A1 patch
4: a2498144 < -: --------  folded into M1
5: a3dff26f < -: --------  folded into M2
```

Both accepted corrected head `a3dff26f` and consolidated final `cb340ff7` have
exact Git tree **`aab2e975072ad5e2f31c4e2afb144e47acb4b4db`**;
`git diff --exit-code a3dff26fe17039975a073cc8cd6c3edfeda4c613 cb340ff7961b045eb6f20c9db38f81ed5f3d9d4b`
exited 0. A1's old/new `git patch-id --stable` is exactly
**`760f77e584a9dee7bcb744c722451c3c30a996cb`**. Existing messages were retained
through temporary `git commit --amend -F` files; hooks were not bypassed. The
Git/index/rebase window was explicitly released after clean-status proof.

Final diff inventory is the same 18 paths listed in the original packet, now
**2,338 additions / 31 deletions**. No migrations, persistence-format changes,
dependency/lockfile changes or repeated dependency/channel/input/generated
update streams were added by either remediation or consolidation. Corrective
commits are folded; no obsolete unmerged approach or fixup-only history remains
on the feature branch. The unchanged CW pin and all retained-state recovery
obligations above continue to apply. No feature content entered `master`.

### Publication and post-review package verification

The lead published the feature over SSH to
`git@github.com:aither64/dev-workspace.git`, branch
`2026-11-29-worker-monitor-visibility`, and confirmed the remote exact head
`cb340ff7961b045eb6f20c9db38f81ed5f3d9d4b`. Repository comparison was captured with
the unchanged base and this final head.

Final-head verification is the existing **Check** push workflow, workflow ID
`354263807`, [run 46413802273](https://github.com/aither64/dev-workspace/actions/runs/46413802273),
attempt **1**, exact commit `cb340ff7961b045eb6f20c9db38f81ed5f3d9d4b`; reported
**in progress**. Runtime-CI monitor
`19bf3ef8-4e0a-4da2-aaec-7bab9969dd78` is durably registered. The lead inspected
the unchanged `.github/workflows/check.yml`: its Essential application contracts
job runs the documented `nix build --no-link --print-build-logs
.#checks.x86_64-linux.package` plus other essentials; creation smoke runs
separately. This exact-head CI supplies the next packaged check, replacing the
earlier proposal for a duplicate local package execution. No native watcher,
local package build or manually extended workflow was launched for this phase.

Remaining action belongs to the lead: observe this exact attempt, diagnose any
failure with its owner, and record terminal results. Pi passive utility health
remains unsupported; no deployed usability result or default-branch integration
is claimed. The session remains open.

### CI attempt 1 follow-up

Runtime observation of run `46413802273`, attempt 1, ended with failure.
Session creation smoke passed. Essential application contracts failed in
`TestComposerHandoffRetainsOriginalIntent` and
`TestShippedBrowserClientMatchesSessionAPI`; both reported
`ReferenceError: refreshActivityForTranscript is not defined`. Complete failed
job output is retained in `verification/ci-46413802273-attempt1-failed.log`.
The failing package derivation was
`/nix/store/lvdks687jxhjqfxlvqdvzf1dmjr7afrs-dev-workspace-0.2.0.drv`.
Lead returned bounded diagnosis/correction to the retained A1 owner, without a
blind rerun. Current status and next exact-head verification belong in [state](state.md).

### Accepted CI fixture correction and fresh final head

A1 owner amended the tip to `8fe8db89ad4d4ee98258b57b6efe5cb1238040a6`,
with unchanged parent `3612c75e8dc953c61229daf315dc448ddaef10c2`. The exact
old-to-new delta supplies `refreshActivityForTranscript() {}` alongside existing
display stubs in `composer_handoff_contract_test.cjs` and
`composer_retry_contract_test.cjs`. Production defines that collaborator before
the callback executes; neither production code nor existing assertions changed.
Lead inspected the two-line diff and accepted the focused passing Go wrappers:
`TestComposerHandoffRetainsOriginalIntent` (0.87s) and
`TestShippedBrowserClientMatchesSessionAPI` (1.42s), web 2.348s, process 12789,
`verification/ci-fixture-followup-focused.log`. No full review rerun is needed
for this direct narrow verification support. Original review remains unchanged.

The old head is retained at
`refs/heads/2026-11-29-worker-monitor-visibility-ci-46413802273-attempt1`.
There are now 20 changed paths; the original M1/M2 commits remain unchanged,
and final A1 includes these two test support lines. No new migration, dependency
or product boundary. Lead verified clean source, unchanged remote master,
published with an exact old-head lease, confirmed remote head equality and
refreshed the comparison. [New Check run 46432160886](https://github.com/aither64/dev-workspace/actions/runs/46432160886),
attempt 1, targets exact `8fe8db89ad4d4ee98258b57b6efe5cb1238040a6`.
Runtime-CI monitor `b80f7746-3b99-4ad0-ae94-74f7b2a028e9` acknowledged durable
observation. CI is pending; no duplicate local package build, deployment or
integration was performed.

## M3 CW provider review packet

This is final review of the completed CW provider change before publication and
remote selection by DW. The later DW monitor projection/pin has a separate
committed review boundary. User requested monitor notifications under Activity,
with readable formatting instead of JSON in Message-only chat. The settled M3
brief at the top of [design](design.md) and M3-I evidence identify both current
consumers and the unchanged canonical-data requirements.

CW worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/codex-web`.
Exact full range: `f7b22deccea4dad0bb222dc982e84f905ca3b88a..3360e1bc6b8a56f1fcb5b235c4498dde6bad863c`.
One commit, `conversation: present typed messages as activity`, three files,
47 insertions / 4 deletions: `conversation/assets/conversation.js`,
`test/conversation_browser_contract_test.cjs`, `docs/reference.md`.
No native-client/protocol change, dependency update, migration, obsolete history
or repeated update stream. Clean source/index and whitespace independently
checked by lead. Author remains implementer1; reviewer is independent reviewer0.

The generic shared filter treats the existing activity object as Activity while
preserving error/team precedence. The existing typed renderer honors string
`displayText`, including empty, and retains canonical `text` for user-message
copy and receipts. CW never parses monitor envelopes. DW's native/Pi presentation
hooks will supply the annotation after selecting this exact provider. Standalone
CW and the DW mounted conversation share these functions; current DW baseline
`8fe8db89` pins the old CW base. Older servers lacking annotations retain old
presentation; no persisted content is rewritten. No monitor worker/delivery/wake
behavior or new provenance infrastructure is part of M3.

Quick check reported by owner, process 96017 exit 0, from CW:

```sh
nix develop --no-update-lock-file --command bash -c 'set -e; node --check conversation/assets/conversation.js; node --check test/conversation_browser_contract_test.cjs; node test/conversation_browser_contract_test.cjs'
```

The existing shipped consumer exercises filter/body/copy, absent/empty/present
display text, malformed metadata and precedence. Owner's staged/working whitespace
checks passed; no declared hook framework and no hook bypass. No long checks or
publication yet. Required writing pass applied directly by lead to labels and
reference paragraph; adjacent filter prose was made consistent. Documentation
home is CW `docs/reference.md` (consumer developer reference, existing README
entry path); no moves, retired instructions or new rollout claims.

Lead risk classification: high for shared public presentation/canonical-data
compatibility. Assign the same retained reviewer0, gpt-6.1-sol/xhigh/read-only,
all four applicable lanes. Inspect the complete CW range and representative
consumer seams; do not treat this provider stage as final DW or deployment
approval. Save report unchanged through lead as `review-m3-cw.md`.

### M3 CW review and publication outcome

Reviewer0 completed independent final review of the exact full CW provider range
`f7b22dec..3360e1bc` in all four lanes with no findings; the complete report is
saved unchanged in [review-m3-cw.md](review-m3-cw.md). Lead accepted its complete
history/no-migrations/no-obsolete-streams and documentation conclusions, verified
clean exact source and fresh unchanged upstream base, published the feature
branch over SSH and confirmed remote exact-head equality. Comparison captured.
[CW Check run 46448439509](https://github.com/aither64/codex-web/actions/runs/46448439509),
attempt 1, exact `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c`, passed via runtime-CI
observer `db922a56-234d-44e8-ae25-8fa4a118f2a6`. DW consumer preparation remains
uncommitted and requires its own coherent pin/check/review boundary.

## M3 DW committed consumer appendix

Owner: implementer1. This receipt supersedes the preceding uncommitted DW
status. The M3 delta is
`8fe8db89ad4d4ee98258b57b6efe5cb1238040a6..6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c`,
one logical commit, `portal: present monitor notifications as activity`.
The worktree is
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/dev-workspace`.
Source and index are clean. Commit used a temporary message file with `git commit
-F`; no hook framework is declared, only sample Git hooks are installed, and no
hooks were bypassed. No DW publication, merge or deployment was performed.

### Delivered scope and files

The exact runtime envelope receives typed Activity, readable source/result,
bounded report excerpts, a validated GitHub run link where applicable, and
complete original Details. Non-GitHub CI remains plain text under CI monitor.
Zero duration is omitted; positive duration is explicitly reported. Canonical
kind/text/identity/digest/attachments and copy text remain unchanged. Native and
Pi use their existing presentation hooks and the shipped shared CW consumer.
Malformed/ordinary JSON keeps fallback; valid pasted envelopes share formatting
as an intentional display hint. This grants no runtime authority or wake.

Seventeen files, 400 insertions / 14 deletions:

```text
docs/workspace-portal.md
flake.lock
flake.nix
nix/workspace-portal.nix
portal/go.mod
portal/go.sum
portal/internal/web/browser_contract_test.cjs
portal/internal/web/monitor_transcript.go
portal/internal/web/monitor_transcript_test.go
portal/internal/web/pi_workflows.go
portal/internal/web/pi_workflows_test.go
portal/internal/web/server.go
portal/internal/web/server_test.go
portal/internal/web/static/app.js
portal/internal/web/templates/automatic-archival.html
portal/internal/web/templates/index.html
portal/internal/web/templates/session.html
```

App module version is 33 (from 32); all three app entry points use 89 (from 88).
The approved writing is unchanged. Documentation routing: monitor presentation
→ portal users/developers, feature reference →
`docs/workspace-portal.md#monitor-notification-presentation` → the native/Pi and
shipped-consumer checks below. Generic field/filter behavior remains owned by
CW `docs/reference.md`. No documentation was moved or recovery rule retired.

### Dependency and complete history

The only dependency update stream selects reviewed/published CW
`3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` from `f7b22dec` once in this M3
commit: Go `v0.0.0-20261130150437-3360e1bc6b8a`, matching Nix input/lock revision,
NAR hash `sha256-exeN8pKEMdO/pvyf3lqHbJbOIW8LhIAJZWnlctT2OpU=`, and vendor hash
`sha256-FNKQGMr7LMtHEazIUaC5ZnyqJyOKFjN0uRxbjoFx5D4=`. No unrelated module or
flake input changed, no local replacement/distribution was added, and no
intermediate pin commit remains. CW source stayed clean at the reviewed head.
CW review/publication/CI evidence is retained above, without another owner watch.

Complete DW history from original base
`857b16b75e7958f7595a661a0c8779120cdf2e7e` to current head:

```text
ca795a6b2c5c294cf37ccac1637b9f4db361ff08 portal: expose read-only monitor inventory
3612c75e8dc953c61229daf315dc448ddaef10c2 portal: show recipient-specific monitor status
8fe8db89ad4d4ee98258b57b6efe5cb1238040a6 portal: refresh activity across transcript transitions
6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c portal: present monitor notifications as activity
```

Earlier R1 corrections were consolidated as documented above; M3 adds no fixup,
superseded approach or unused compatibility path. There are no migrations in
the complete feature range and no new persistence/protocol/delivery format.
No migration was merged, released, deployed or externally consumed. Existing
retained-state recovery remains unchanged. Older browsers/servers can retain
the old presentation until compatible assets reload; canonical history is not
rewritten. Pi projection parity does not establish live Pi notification dispatch.

### Focused verification and failed-attempt accounting

Commands ran from the DW worktree, using its Nix environment and the documented
absent test-provider catalog path. The retained scripts in `/tmp` contain these
exact focused commands; no full package/integration suite was launched:

```sh
export DEV_WORKSPACES_CODEX_PROVIDERS=/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/absent-test-providers.json
nix develop --no-update-lock-file --command bash -c 'set -e
node --check portal/internal/web/static/app.js
node --check portal/internal/web/browser_contract_test.cjs
bash nix/check-codex-web-pin.sh portal/go.mod v0.0.0-20261130150437-3360e1bc6b8a "$(command -v jq)"
go -C portal test -mod=readonly ./internal/web -count=1 -run "Test(MonitorTranscript|CommunicationTranscriptProjection|CommunicationPresenterPreservesExistingMetadata|PiTranscriptUsesSharedSanitizedMarkdownForFullPageAndLive|ShippedBrowserClientMatchesSessionAPI|BrowserAssetVersionsForRetryAndQuestionUI)"'
nix build --no-link --print-build-logs .#packages.x86_64-linux.default.goModules
```

- Initial parent-owned process 1561 ended exit 1: minimal DOM fixture lacked
  `childNodes`, and an older-page fixture used literal `older` instead of a valid
  opaque cursor. Both fixture assumptions were corrected together, preserving
  production validation and all assertions. Log:
  `verification/m3-dw-focused-fixture-red.log`.
- Fresh installed Luna/low watcher `m3_dw_verify`, sole batch process 89489,
  ran `bash /tmp/m3-dw-batch.sh` once. Focused commands passed, web 1.954s:
  `verification/m3-dw-focused.log`. The subsequent vendor probe ended exit 1
  with the expected fixed-output mismatch after the CW update; its reported hash
  is the final hash above: `verification/m3-dw-vendor-probe.log`.
- Applied that hash and ran only the same measured-quick vendor command inline,
  process 67287, exit 0: `verification/m3-dw-vendor-green.log`. Final evaluated
  dependency derivation is
  `/nix/store/0dm0mb18vlr8yp0xl8f9519mbcnvkjpx-dev-workspace-0.2.0-go-modules.drv`,
  output `/nix/store/y52n9r78253i9dbk0djfwgjk9ra9j52v-dev-workspace-0.2.0-go-modules`.
- Before commit, extended the existing shipped-consumer matrix with non-GitHub
  CI and explicit link counts, proving Activity membership/generic label/no link.
  Only that affected test was repeated, process 60043, exit 0, web 0.211s:
  `verification/m3-dw-consumer-provider.log`. Exact supplemental command:

  ```sh
  nix develop --no-update-lock-file --command bash -c 'set -e
  gofmt -w portal/internal/web/monitor_transcript_test.go
  DEV_WORKSPACES_CODEX_PROVIDERS=/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/absent-test-providers.json go -C portal test -mod=readonly ./internal/web -count=1 -run "^TestMonitorTranscriptSharedConsumer$"'
  ```

All check processes are terminal; no owned check remains running. Working and
staged whitespace checks passed. No existing successful test was rerun solely
for index/commit changes. Tests cover producer-shaped envelopes through both
presentation hooks and actual pinned filter/body/copy functions, native
full/current/older HTTP reads, Pi full/live presentation, all four filters,
complete Details/copy, identity preservation, repeat projection, malformed and
ordinary fallback, reported duration, and safe links/text.

Remaining gates belong to lead: affected independent DW review, final-head
package/CI verification, publication and any authorized deployment preparation.
No current product gap is known inside the settled M3 scope. The exclusive DW
source/index/commit window is released; findings ownership remains implementer1.


### M3 DW final review and publication outcome

Retained reviewer0 completed all four lanes with no findings at the full range
`857b16b75e7958f7595a661a0c8779120cdf2e7e..6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c`.
The unchanged report is [review-m3-dw.md](review-m3-dw.md). Lead accepted the
history, migration, dependency and documentation conclusions. Fresh default is
still `857b16b7`; exact feature publication was verified over SSH and comparison
captured. Final Check run `46453223532`, attempt 1, exact `6249cc4b` is observed
by runtime operation `6405f084-650e-469e-b366-058a8905cae6`. No duplicate local
package suite. Earlier baseline run `46432160886` succeeded on `8fe8db89`.
Deployment preparation is separate in [rollout.md](rollout.md); no deployment or
integration success is asserted.

## M4/S1 committed styling appendix

Owner implementer1; sufficient direct/architect briefs and package boundaries
are at the top of [design.md](design.md). M4 requested a subtle blue monitor
result background, with current filter placement preserved. S1 corrects the
crowded separator in the existing conversation status bar. There is no new
classifier, parser, filter migration, renderer, framework, dependency or control.
Availability work remains the separate A2 package.

Exact M4/S1 range:
`6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c..aec6b770c93644e5684e616f34135a014a99fd9d`.
One logical commit: `portal: distinguish monitor results with blue styling`.
Ten files, 70 insertions / 21 deletions:

```text
docs/workspace-portal.md
portal/internal/web/monitor_transcript.go
portal/internal/web/monitor_transcript_test.go
portal/internal/web/pi_workflows_test.go
portal/internal/web/server_test.go
portal/internal/web/static/app.js
portal/internal/web/static/style.css
portal/internal/web/templates/automatic-archival.html
portal/internal/web/templates/index.html
portal/internal/web/templates/session.html
```

Both native/Pi assignments set existing `Activity.Action=monitorOutcome`.
`appendMessage` adds `.monitor-outcome`, with blue `#162b45`, border `#355f86`
and normal readable text color after the existing semantic rules. Styling also
wins against ordinary user placement; ordinary messages/JSON/malformed inputs
and other typed activities retain their colors. Canonical kind/text/IDs/digest,
Details, copy, safe links, metadata priority and current shared filtering stay
unchanged. S1's accepted scoped `white-space: pre-wrap` is included unchanged.
No DOM/control or visible label was added.

Cache delivery is one coherent stream in this commit: session stylesheet
31 → 32 and app 89 → 90 across the three owning templates. Shared CW module
version 33, reviewed CW `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` and every
Go/Nix pin/hash remain unchanged. The earlier M3 cache/dependency update is an
already reviewed, published and deployed source boundary, not a superseded
unconsumed styling attempt. S1 never had a separate commit. No obsolete M4/S1
history, fixup-only commit, transitional migration or repeated dependency update
was introduced.

Full DW series from original base
`857b16b75e7958f7595a661a0c8779120cdf2e7e` through this package's receipt head:

```text
ca795a6b2c5c294cf37ccac1637b9f4db361ff08 portal: expose read-only monitor inventory
3612c75e8dc953c61229daf315dc448ddaef10c2 portal: show recipient-specific monitor status
8fe8db89ad4d4ee98258b57b6efe5cb1238040a6 portal: refresh activity across transcript transitions
6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c portal: present monitor notifications as activity
aec6b770c93644e5684e616f34135a014a99fd9d portal: distinguish monitor results with blue styling
```

No migrations exist in the complete range. M4 uses an existing optional Activity
field, adds no protocol/store/delivery/wake behavior and rewrites no retained
history. Old browser code ignores the styling marker until reload. No supported
recovery path was removed. Earlier consolidated R1 history and migration
provenance remain recorded above; A2's later commit belongs to its own receipt.

### Quick verification and ownership

Formatted the four touched Go files with `gofmt -w` and passed
`node --check portal/internal/web/static/app.js` plus working/staged
`git diff --check` in the repository Nix environment. No product test was added
solely to mirror separator spacing. The existing shared-consumer fixture now
executes the real DW append path and pinned shared CW renderer/filter/copy;
its small DOM collaborator remains limited to the Node contract, while Chromium
uses the real browser DOM for computed colors/contrast.

The single focused command ran with these exact environment selections:

```sh
export NODE_PATH=/nix/store/fg778x0631ld4xd8fim2kbvxll5715xp-playwright-test-1.59.1/lib/node_modules
export PLAYWRIGHT_BROWSERS_PATH=/nix/store/f0rap655j6wmqbfvqdw445kwcxkxwf7n-playwright-browsers
export PORTAL_BROWSER_TEST=1
export DEV_WORKSPACES_CODEX_PROVIDERS=/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/absent-test-providers.json
nix develop --no-update-lock-file --command go -C portal test -mod=readonly ./internal/web -count=1 -v -run 'Test(MonitorTranscript|CommunicationTranscriptProjection|CommunicationPresenterPreservesExistingMetadata|PiTranscriptUsesSharedSanitizedMarkdownForFullPageAndLive|ShippedBrowserClientMatchesSessionAPI|BrowserAssetVersionsForRetryAndQuestionUI)'
```

Run once by `bash /tmp/m4-s1-focused.sh`, tool session `44944`, exit 0; web
4.438s. Log: `verification/m4-s1-focused.log`. All selected tests passed;
`TestMonitorTranscriptSharedConsumer` passed in 2.57s and reported 17 actual
append results at desktop 1365px and mobile 390px, blue/ordinary color checks
and text contrast ≥4.5:1. It includes a tagged ordinary-user container to prove
styling independence from filter category. Native/Pi hooks, canonical
identity/copy/Details, existing precedence/fallback and asset equality checks
remain covered. The accepted unchanged S1 geometry/keyboard results in
[activity-diagnosis.md](activity-diagnosis.md#s1-monitor-separator-spacing-2026-11-30)
are reused within their exact selector scope; no mobile retry was added here.

The owner mistakenly launched the batch in the parent instead of the planned
fresh verification utility, reported that ownership deviation and joined the
same process. No duplicate watcher/run or outstanding command/browser effect
remains. The shared tree included disjoint uncommitted A2 code, but this batch
did not select its monitor-view tests. No broad package/CI run was started.

Documentation routing: monitor result appearance → portal users/developers,
feature reference → existing
`docs/workspace-portal.md#monitor-notification-presentation` → projected
native/Pi and actual append/color assertions above. Lead directly approved the
one added sentence, “Monitor results use a blue background.” Existing contracts
are preserved; no document moves or operational instructions were added.

Commit used a temporary message file and `git commit -F`; no declared hook
framework is present and no hook was bypassed. Only the ten owned paths were
staged; index was empty at explicit window release, with the four peer A2 Go
files preserved unstaged. Source/index/commit window released to implementer0
and lead; findings ownership retained. No push, claim, activation or runtime
input. Remaining gates are affected independent review, ordinary final-head
package/CI and any later authorized deployment/reload. Candidate rendering is
verified; blue styling is not claimed active in the user's retained old tab.


## A2 committed freshness correction and final branch inventory

Implementer0; 2026-11-30. This appendix supplies package evidence for the lead's
already assigned affected independent review; it is not a review conclusion.

A2 follows the top `design.md` brief and observed backend race in
[availability-recurrence.md](availability-recurrence.md). A poll published while
strict snapshots were read could be compared with request-start time and
falsely counted stale. The internal reader now accepts a clock callback,
sampled once **after both strict snapshots**; both native and Pi web callers
pass `time.Now`. The public DTO, final response timestamp, admission/owner
rechecks, real-future negative-age guard, inclusive 60-second cutoff, failed/
unowned poll handling, terminal precedence and bounded native reads remain.
No clock clamping, grace window, polling/control change or UI code was added.

### Exact source and complete series

DW repository `git@github.com:aither64/dev-workspace.git`, worktree
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/dev-workspace`.
Complete base `857b16b75e7958f7595a661a0c8779120cdf2e7e` → final
`09435b1301b956aa0965f4145083ce29f7ec554c`:

| Commit | Logical purpose |
| --- | --- |
| `ca795a6b2c5c294cf37ccac1637b9f4db361ff08` | portal: expose read-only monitor inventory |
| `3612c75e8dc953c61229daf315dc448ddaef10c2` | portal: show recipient-specific monitor status |
| `8fe8db89ad4d4ee98258b57b6efe5cb1238040a6` | portal: refresh activity across transcript transitions |
| `6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c` | portal: present monitor notifications as activity |
| `aec6b770c93644e5684e616f34135a014a99fd9d` | portal: distinguish monitor results with blue styling |
| `09435b1301b956aa0965f4145083ce29f7ec554c` | portal: evaluate monitor freshness after snapshot reads |

Full final inventory: **31 files, 2,883 additions / 44 deletions**.
The [exact inventory receipt](verification/a2-final-inventory.json) retains all
31 full paths, full commit series and diffstats, plus the 14-path postdeployment
and four-path A2 inventories. Existing earlier review/history/rewrite mappings
in this packet retain their original provenance; this follow-up rewrites none.

Accepted deployed base `6249cc4b` → final `09435b13` is **14 files,
205 additions / 59 deletions**, covering M4/S1 and A2 only:

```text
docs/workspace-portal.md
portal/internal/monitoroperation/view.go
portal/internal/monitoroperation/view_test.go
portal/internal/web/monitor_transcript.go
portal/internal/web/monitor_transcript_test.go
portal/internal/web/monitor_view.go
portal/internal/web/monitor_view_test.go
portal/internal/web/pi_workflows_test.go
portal/internal/web/server_test.go
portal/internal/web/static/app.js
portal/internal/web/static/style.css
portal/internal/web/templates/automatic-archival.html
portal/internal/web/templates/index.html
portal/internal/web/templates/session.html
```

A2 alone is parent `aec6b770c93644e5684e616f34135a014a99fd9d` →
`09435b1301b956aa0965f4145083ce29f7ec554c`, **four files,
135 additions / 38 deletions**:

```text
portal/internal/monitoroperation/view.go
portal/internal/monitoroperation/view_test.go
portal/internal/web/monitor_view.go
portal/internal/web/monitor_view_test.go
```

It is one focused logical correction, with no abandoned A2 commits or repeated
update stream. There are **no migrations**, persisted-format changes, new
protocol/schema versions or transitional state in A2/M4, and no new dependency
bump. The complete historical range still includes the previously accepted
M3 CW pin/vendor update to `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c`;
this is not an A2 dependency change or another pin stream. CW, configuration
`46757a10` and workspace `e19b7810` were untouched. M4/S1 remains a separate
accepted-purpose presentation commit; no peer change was repaired or staged.

### Regression and quick evidence

`TestMonitorViewFreshnessClockFollowsBothSnapshots` uses the existing store
read counter, one native record and two observers: the clock must be sampled
exactly once after all three strict record reads. Controlled timestamps model
`request start < successful poll <= evaluation time`, with a current count of
two. The same fixture covers genuinely future evidence by 1 ns, the exact
60-second cutoff, 1 ns beyond it and a failed poll. No sleep, new store
interface or production test hook is used. It also checks zero read effects.
Existing native/Pi, ownership, previous-target, terminal/canceled, unknown/
unowned poll, cold probe and timeout tests remain. The real HTTP fixture
verifies two current/effective records through both ordinary and catalog-free
admission. Both adapters compile against the same changed internal signature.

Formatting in the repo Nix shell passed. Sole focused batch, tool session
`61988`, exit 0:

```sh
nix develop --no-update-lock-file -c bash -c 'set -o pipefail
export DEV_WORKSPACES_CODEX_PROVIDERS=/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/absent-test-providers.json
go -C portal test -mod=readonly -count=1 -run "^TestMonitorView(Empty|Native|Current|CI|Freshness|PiRetains|Probe|Multiple|Detached|Reactivated|Unknown|HTTP|Passive|Post)" ./internal/monitoroperation ./internal/web 2>&1 | tee /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/a2-monitor-view.log'
```

Results: monitoroperation **0.778 s**, web **1.649 s**.
[Exact log](verification/a2-monitor-view.log); four source hashes in
`verification/a2-owned-source.sha256` matched the committed bytes. Existing
browser/count coverage is reused; no UI/browser/Contracts selection, broad
package, CI or repeated passing check ran for A2. Owned and staged whitespace
checks passed. Nix `git commit -F` session `32114` exited 0 with normal hooks;
no hook framework is declared and the common hook directory has samples only.
Commit window was released after clean worktree/index proof. No source bytes
changed between quick checks and commit, so no rerun was needed for indexing.

### Documentation, limits and next dependency

| Topic | Reader / class | Authoritative placement | Evidence / limit |
| --- | --- | --- | --- |
| Freshness evaluation boundary | Implementer / source rationale | `portal/internal/monitoroperation/view.go` comment beside clock sample | Both strict snapshots precede evaluation; deterministic regression |
| Captured fault and A2 execution | Lead/reviewer / individual evidence | `availability-recurrence.md`, this appendix and focused log | Source race fixed; postdeployment affected-session confirmation remains |
| Existing inventory freshness contract | Operator/user / reference | `docs/workspace-portal.md` monitor subsection | 60-second and failed-poll semantics unchanged; no A2 prose rewrite needed |

No new user-visible wording or product documentation was necessary for A2.
The existing feature reference stays accurate; M4's separate wording and blue
presentation evidence are in its preceding appendix. The activity/timing
recurrence remains a **separate unresolved browser-evidence issue**, not a
claimed result of this backend monitor fix.

The retained reviewer is already assigned the combined committed delta and
complete history by lead. Its decision is pending; this appendix does not
assert an independent pass. Prior package/variant results at `6249cc4b` do not
prove final `09435b13` checks. After affected review, lead owns final-head
verification and one bounded postdeployment affected-session observation under
the existing design. No push, merge, claim, activation, new package framework or
lifecycle action is part of A2. Findings ownership remains with implementer0.


## A3 committed initial-load activity recovery

Implementer0; 2026-11-30. This appendix supersedes the earlier next-phase source
status for review of the added A3 delta; it is implementation evidence, not an
independent review conclusion. [Top A3 design](design.md#a3-sufficient-fix-brief-initial-activity-recovery-2026-11-30)
and [occurrence evidence](availability-recurrence.md#a3-post-d4-image-4-and-existing-log-metadata)
own the accepted scope and attribution limits. The avoidable stale-response /
30-second retry defect is corrected; attribution of the user's image to this
specific ordering, and postdeployment initial-load acceptance, remain unproven.

### Source, complete history and compatibility

Repository/worktree remain `git@github.com:aither64/dev-workspace.git` /
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/dev-workspace`.
A3 is one focused commit, parent `09435b1301b956aa0965f4145083ce29f7ec554c` →
**`2697283aa8ff4989d8463b671d8136106a2c19ea`**, `portal: recover activity promptly on initial page reads`.
Its eight files are **318 additions / 88 deletions**:

| Owned file | Delta / purpose |
| --- | --- |
| `portal/internal/web/activity.go` | 51+/33−; one bounded cancellable remaining-floor wait and post-wait revalidation |
| `portal/internal/web/activity_test.go` | 163+/41−; deterministic floor, sharing, cancellation/admission/backoff and event-generation regressions |
| `portal/internal/web/static/app.js` | 1+/1−; reconciled display availability selects idle cadence |
| `portal/internal/web/read_cycle_browser_test.cjs` | 89+/2−; initial-load / recovery / cadence through actual renderer and lane, fixture alignment |
| `portal/internal/web/templates/session.html` | 1+/1−; app90 → app91 |
| `portal/internal/web/templates/index.html` | 1+/1−; app90 → app91 |
| `portal/internal/web/templates/automatic-archival.html` | 1+/1−; app90 → app91 |
| `docs/workspace-portal.md` | 11+/8−; existing activity paragraph, lead-approved wording |

Complete base `857b16b75e7958f7595a661a0c8779120cdf2e7e` → A3 head is seven commits:

| Exact commit | Logical purpose |
| --- | --- |
| `ca795a6b2c5c294cf37ccac1637b9f4db361ff08` | M1 read-only inventory |
| `3612c75e8dc953c61229daf315dc448ddaef10c2` | M2 recipient-specific UI |
| `8fe8db89ad4d4ee98258b57b6efe5cb1238040a6` | A1 transcript-transition refresh |
| `6249cc4ba7f12d22262f35b88c5ae3f8eeeacf4c` | M3 notification presentation and CW pin |
| `aec6b770c93644e5684e616f34135a014a99fd9d` | M4/S1 blue styling and spacing |
| `09435b1301b956aa0965f4145083ce29f7ec554c` | A2 post-snapshot freshness clock |
| `2697283aa8ff4989d8463b671d8136106a2c19ea` | A3 initial-load activity recovery |

Final complete inventory is **31 files, 3,136 additions / 67 deletions**. Exact
base-to-head numstat (including the existing M3 dependency stream):

```text
60	0	docs/workspace-portal.md
4	4	flake.lock
1	1	flake.nix
1	1	nix/workspace-portal.nix
1	1	portal/go.mod
2	2	portal/go.sum
10	0	portal/internal/agentbackend/README.md
293	0	portal/internal/monitoroperation/view.go
533	0	portal/internal/monitoroperation/view_test.go
91	37	portal/internal/web/activity.go
262	0	portal/internal/web/activity_test.go
11	0	portal/internal/web/browser_contract_test.cjs
1	1	portal/internal/web/composer_handoff_contract_test.cjs
1	1	portal/internal/web/composer_retry_contract_test.cjs
174	0	portal/internal/web/monitor_transcript.go
200	0	portal/internal/web/monitor_transcript_test.go
224	0	portal/internal/web/monitor_view.go
252	0	portal/internal/web/monitor_view_browser_test.cjs
126	0	portal/internal/web/monitor_view_browser_test.go
399	0	portal/internal/web/monitor_view_test.go
1	0	portal/internal/web/pi_workflows.go
9	1	portal/internal/web/pi_workflows_test.go
132	5	portal/internal/web/read_cycle_browser_test.cjs
5	0	portal/internal/web/server.go
28	0	portal/internal/web/server_test.go
48	6	portal/internal/web/static/app.js
230	0	portal/internal/web/static/monitors.mjs
21	0	portal/internal/web/static/style.css
1	1	portal/internal/web/templates/automatic-archival.html
1	1	portal/internal/web/templates/index.html
14	5	portal/internal/web/templates/session.html
```

[Exact machine-readable inventory](verification/a3-final-inventory.json) retains
both ranges and the full series. No history was rewritten for A3; no obsolete A3
commit stream exists. Earlier reviewed/consolidated mappings stay intact.
There are **no migrations**, persisted-format/protocol changes, new dependency
updates or pin changes in A3. The pre-existing M3 CW pin remains
`3360e1bc6b8a56f1fcb5b235c4498dde6bad863c`; style32/CW33 remain unchanged.
The deployed predecessor boundary is DW `09435b13`, configuration `5633fccd`,
workspace `0d591e0e`, profile `2fszk27z…`; A3 is not yet deployed or published by
this owner. No earlier deployed commit is relabeled merged. No default changes,
claim, activation or lifecycle action occurred.

### Behavior and focused evidence

A dirty idle cache read waits only the remainder of the existing one-second
floor, once. It releases `readMu`, retains its per-thread gate and one of the four
read slots, honors cancellation and rechecks admission, failure/backoff and cache
state afterward. The invalidation generation is captured after waiting: events
during the wait join that observation; an event during the native read still
makes its result stale. There is one native read, no retry loop. Existing fresh
wake admission, observer budgets, current ownership, failure evidence, timing
totals and partial coverage remain intact. Browser scheduling and local throttle
both require `currentActivityDisplay().available` before using idle30s;
unusable observations use active5s without hiding their warnings.

Standard `testing/synctest` in the pinned Go **1.26.6** environment provides virtual
time, not a production clock/wait hook or wall-clock ordering sleeps. Tests cover
a 250ms-old idle cache waiting exactly the remaining750ms, duplicate reader
sharing, unrelated-thread progress, events during wait/read, immediate canceled
waits and released gates/slots, changed admission and retained genuine backoff.
Existing active-five-second and global-four-slot checks also pass.

The existing consumer fixture mounts shipped `currentActivityDisplay`, renderer,
clock, read lane and initial transcript/connected callbacks for native and Pi.
It checks initial Loading through the pending floor, one follow-up behind an old
read, retained Refreshing then Idle, genuine stale/wrong-turn HTTP200/failure
warnings and five-second recovery, and coherent idle30s in both scheduling and
local throttling. Existing hide/resume, replacement/late-response, deadlines,
readiness, totals and partial-timing assertions remain. Fixture cadence/freshness
values now match shipped policy; an old expiry assertion uses that budget, and
the slot-only fixture explicitly has no available mounted display.

Exact focused batch, canonical DW cwd above:

```sh
nix develop --no-update-lock-file --command bash /home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/a3-quick.sh
```

The retained thin script guards base/head and ten source/module hashes, checks
Go formatting and app/fixture syntax, then runs:

```sh
node --test portal/internal/web/read_cycle_browser_test.cjs
export DEV_WORKSPACES_CODEX_PROVIDERS=/home/aither/workspace/ai/vpsfree.cz/work/2026-11-29-worker-monitor-visibility/verification/absent-test-providers.json
go -C portal test -mod=readonly -count=1 -json -run '^(TestActivity|TestBrowserAssetVersionsForRetryAndQuestionUI)' ./internal/web
```

It also checks whitespace and final hashes. Final input manifest SHA256:
`6d95eb7d1d92fca59e853bab4b9146246f7dd3c0e7709774af7e3c8ad4eb4991`.
Fresh watcher `a3_corrected_quick_watcher`, command session **68354**, **exit0**,
about44.6s including Nix preparation: Node **41/41**, Go web **4.836s**,
**15** top-level Activity tests plus asset contract, **19** pass events including
three subcases, no skips/failures. [Full log](verification/a3-quick.log) and
[Go JSON](verification/a3-activity-green.jsonl) retain complete results. Selected
watcher package `2fszk27z…`, catalog `4ae58b06…`, Luna/low/full_access and matching
native utility config were used; all owned work terminated before commit.

The initial batch, session66787 exit1 (~21s), stopped before Go: Node36/41.
Four narrow lane fixtures lacked the new display-helper dependency; one retained
idle-expiry assertion assumed the older shortened budget. New A3 consumer cases
already passed. These fixture-only causes were repaired together, preserving
assertions and all production source bytes. Original log/manifest/script remain
as `verification/a3-quick-attempt1.log`, `a3-quick-attempt1.sh` and
`a3-quick-inputs-attempt1.sha256`; there was no unchanged retry or full-suite run. No warning suppression, native-read timeout increase or test alarm change
was made.

Normal Nix `git commit -F`, session **67612**, exited0. The repo declares no hook
framework and has no active nonsample hooks; no bypass occurred. Only the eight
owned files were staged. Committed bytes match green hashes; clean index/worktree
and source/cache/index/commit-window release were reported to lead. No passing
check was rerun for staging/commit metadata.

### Documentation and remaining acceptance

| Topic | Reader/class | Owning location | Evidence / limit |
| --- | --- | --- | --- |
| Cadence, pending floor and cancellation/backoff | Portal reader / reference | Existing `docs/workspace-portal.md` activity paragraph | Lead's writing pass applied; no extra document or UI string |
| Wait locking and generation boundary | Implementer / source rationale | Comment beside the floor wait in `activity.go` | Virtual-time producer tests |
| Initial-load ordering and limitations | Lead/reviewer / individual evidence | This appendix and [activity diagnosis](activity-diagnosis.md#a3-initial-load-activity-recovery-implementation-receipt) | Actual consumer tests; no deployed initial-load claim |

Lead owns affected independent review of the committed delta plus complete
history, final-head package/CI and any later publication/deployment/initial-load
acceptance. Prior V2 success at09435b13 does not prove package checks at2697283a.
The user screenshot's precise cause is not certified by these regressions.
No code/check/runtime package remains executing. Capacity returns with A3 findings
ownership retained through review.

## R2 instruction correction: deployed ownership includes integration

Owner implementer2 executed the lead's bounded direct brief after A3 evidence
acceptance. The user identified the faulty release rule and authorized merging
after the work is done, deployed and verified; integration and machine release
remain lead-owned. This package changed instructions/tests only, with no machine
claim, deployment, integration or lifecycle operation.

Workspace worktree:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-worker-monitor-visibility/workspace`.
Exact package parent `0d591e0e31a56d4f09ae6e579e7014ae564ba4d7` → committed head
`c379d7d140784a3d14d27661d21c424f444ea99f`.
Five assigned files, 44 additions / 35 deletions:

- `docs/coordination.md`: one authoritative machine-retention section requires
  settled, verified deployment/recovery **and** complete deployed lineage merged
  into approved remote defaults; unmerged workspace/runtime/configuration/
  dependency work retains ownership through follow-up. Missing integration proof
  cannot be bypassed through administrative recovery.
- `docs/agent-instructions/deployment.md`, `git.md`, `lifecycle.md`: route to
  that section and restore original installed-guide/integration-proof contracts.
- `test/agent_instructions_test.rb`: existing focused policy assertions now
  require both release conditions, follow-up retention, approval/lifecycle
  separation and removal of the faulty exception. No new framework.

The faulty semantics were traced to
`b848e8e5604a27af2910cdc5ecfe84568c5664a3` (November 27,
“rules: release settled machines independently of merge work”). The correction
preserves unrelated `0635c3912a8a2d74c472592fb84396536763f2ae` administrative
authority. Its entire Administrative recovery section is byte-identical to the
parent, SHA256 `668dac03f89f3cdeaa82d23c274b45e7019865e55334b406a2f2e1910b0a1fdc`.
Original journals, identity/rollback safeguards and genuine recovery remain.
The main retention paragraph follows the lead's reviewed wording.

Focused check, from the workspace feature worktree:

```sh
nix develop --no-update-lock-file --command ruby test/agent_instructions_test.rb
```

Tool session **61970**, **exit 0**: **10 tests, 234 assertions**, zero
failures/errors/skips; Ruby execution 0.089820s after Nix shell preparation.
`git diff --check` and staged whitespace checks passed. No full package/build or
duplicate check was launched. Normal
`nix develop --no-update-lock-file --command git commit -F
/tmp/worker-monitor-r2-message.txt` completed in session **31418**, exit 0.
No hook framework is declared; no hooks were bypassed. Final worktree/index were
clean and the source/index/commit window was explicitly released.

### Workspace history and pin boundary

At this checkpoint the complete feature range is
`76c87c112a5b3626cbc96cc308e0623f3d07312b..c379d7d140784a3d14d27661d21c424f444ea99f`:

1. `0d591e0e31a56d4f09ae6e579e7014ae564ba4d7`: existing D4 runtime selection,
   `flake.nix`/`flake.lock`, unchanged by R2.
2. `c379d7d140784a3d14d27661d21c424f444ea99f`: this focused instruction/test
   correction.

There are **no migrations**, persisted-format changes, dependencies, pin updates
or history rewrites in R2; no superseded R2 approach or compatibility path was
introduced. The existing D4 pin is not this owner's rewrite. Implementer0 owns
the next runtime-pin preparation/consolidation after this released window and
must provide the final repeated-pin-stream disposition to independent review.
No readiness or integration claim for that future range is made here.

Lead owns acceptance, affected independent review and approved integration;
machine ownership remains held by the lead until the release conditions are
proved. R2 findings remain with implementer2 through review follow-up.


## D5 final pin/history and deployment-preparation appendix

Lead accepted exact reviewed DW2697283aa8ff4989d8463b671d8136106a2c19ea and R2,
then authorized final mergeable pin consolidation. Detailed identity, commands,
reuse and recovery evidence is in [D5 rollout receipt](rollout.md#d5-final-a3-pins-and-buildcopy-preparation).
This appendix records preparation, not built/deployed/merged success.

Configuration final range:
`cf4759d50a8c789a6b032e1dff20601e8f9125af` →
`82cbe466ffeb1af598a344965f03b45ab7a06f08`, one generated runtime pin with complete
changelog, `flake.lock`7+/7−. Lead explicitly adopted the current target's six
upstream lock-node changes and rubyzip update; those are not silently reverted.
Workspace final range: tracking base `76c87c112a5b3626cbc96cc308e0623f3d07312b` →
pin `e32e78a588ea8f9c0ade444c432781e998508dc7` →
R2 **`4db1af198373c3a8cce57e7ef41b9219e3f1cf76`**, seven files53+/44−. The two
pin paths are `flake.nix`/`flake.lock`; R2's separate five paths remain
`docs/agent-instructions/{deployment,git,lifecycle}.md`, `docs/coordination.md`
and `test/agent_instructions_test.rb`.

R2 raw binary patch is byte-identical to reviewed0d591e0e..c379d7d1; stable
patch ID25d7a33efe8e596ef8823e1beb305104b6ddce02 and range-diff “=” are retained
in [history receipt](verification/d5-workspace-history.json). No R2 behavior,
admin-recovery text, dependency or migration changed on replay. No obsolete pin
stream remains in either final feature range. D1 and exact D4 deployed refs /
receipts remain preserved; rewritten nonancestor pins are not called literally
merged. DW's seven-commit857b16b7..2697283a series is unchanged from the A3
appendix, as is CW3360e1bc. No DW/CW source edit occurred in D5.

Normal Nix hooks/format/checker/commits passed; the ambient post-checkout
rubyzip warning was resolved by correct-environment bundle/hook success,
without bypass. Both indexes/worktrees were clean and exclusive windows released.
Lead published final pins/D4 backups with exact remote equalities, defaults
unchanged and no branch CI. Independent [review-d5.md](review-d5.md) found no
findings in final general+risk lanes; lead independently confirmed nineteen
matching runtime paths and R2 equivalence. Prior R2 four-lane review remains
applicable to its exact preserved patch.

Candidate profile is `/nix/store/jh49bgxfw94q6dmyav6bjpp7090wsdd5-dev-workspace-0.2.0`;
system is `/nix/store/3cdhz78dxbg2vmby1h43kaf8mwwl1j4k-nixos-system-aitherdev-26.05.20261129.9aa1957`.
Native/Pi/kernel derivations are unchanged and required outputs are warm;
no cold compilation is expected.
One frozen D3-style profile + five workspace compositions + system build/copy-only
recipe is ready, manifest3e81316a…; no builder/copy/observer ran. The five targets
are disjoint from V3's five changed application targets. Lead reports final V3
package pass90015 and owns the remaining separate serial check, then D5 execution,
claim/activation/integration and release. A new genuine confctl generation must be
captured from that future build; original347/2026-11-30--21-30-27/maz80 and2fszk
predecessor/forward-only recovery are retained. D6 received exact profile identity
only; no browser cutover acceptance is claimed. No executing package remains;
capacity returned with D5 findings ownership retained.


### D5 correction terminal outcome

D5 build/copy preparation is now executed successfully under corrected operation
`ead87620-ea11-414c-a44b-8743e2390258`, command42869, **exit0**, reported302200ms;
lead confirms native termination/all effects joined and accepts the exact outputs.
[Terminal rollout receipt](rollout.md#d5-correction-terminal-buildcopy-receipt)
links completed artifacts and preserves the earlier failed run and `.git`
preparation/build-context cause, including bounded source/packaged-skill equivalence.
The original jh49 expectation is superseded by ordinary Git-context profile
`/nix/store/p84sl6xvhbwilmz1ryf08k3d74kq9c02-dev-workspace-0.2.0`, drv
`jjk8aq81pq9pnmqmfgyqax3gz54mg33h`. That successful profile was reused, not rebuilt.

All five corrected workspace compositions passed with the exact planned
identities. Genuine local confctl generation **`2026-11-30--23-45-48`** records
`/nix/store/3cdhz78dxbg2vmby1h43kaf8mwwl1j4k-nixos-system-aitherdev-26.05.20261129.9aa1957`
and DW2697283a / stable9aa1957a; system build and exact-generation copy-only
completed. Final guards verified unchanged live selections at copy completion.
This does not certify subsequent activation or D6 acceptance; those remain
lead/implementer1-owned. Exact pin/history/review/recovery boundaries above remain;
no source/pin/migration or dependency change occurred in closeout. Original failure
artifacts, scripts and manifests are unchanged, V3 is not repeated, and no new
check/build/observer/live-state read was launched. No terminal artifact contradiction
was found. Evidence closure complete; capacity returned, findings retained.
