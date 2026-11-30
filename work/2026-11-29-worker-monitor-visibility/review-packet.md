# Worker monitor visibility and activity refresh — review packet

Assembly owner: implementer0, E1/E2. This packet consolidates package-owner
evidence; it is not an independent review. **Current status: both R1 findings
are remedied and accepted; consolidated head
`cb340ff7961b045eb6f20c9db38f81ed5f3d9d4b` is published and exact-head CI is in
progress.** See the [R1/E2 appendix](#r1-remediation-and-e2-consolidated-final-receipt)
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
