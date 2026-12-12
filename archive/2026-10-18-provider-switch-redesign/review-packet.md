# Final provider redesign review

Review the complete committed branches and final diffs in both projects. Read
`/home/aither/.codex/skills/mandatory-change-review/SKILL.md` and all four lane
references: general, architecture, scope and risk. Perform review yourself,
read-only, without nested agents. Return findings with severity and references;
explicitly conclude on whole-branch history, update streams and migrations.

## Request and acceptance

User lost about an hour to a workspace-wide provider switch and wants automatic
pause/resume, per-session selection, optional provider at creation and prompt,
precise progress without expensive global idle/ledger/transcript checks.

Acceptance: same retained histories/settings/access and queued inputs survive;
active work resumes and idle threads stay idle; unrelated sessions work through
the switch; selected provider models reach conversation and creation pickers;
retries retain accepted target/incarnation; progress shows stage/thread/counts
and safe delay reasons immediately; crash recovery never silently reverts the
workspace. No daemon restart for new scoped operations.

Workspace `/home/aither/workspace/ai/vpsfree.cz`, initiative
`2026-10-18-provider-switch-redesign`. Read top-level AGENTS and applicable
procedure routes (projects, lifecycle, documentation, Git, verification,
knowledge-base, commits); read both repository AGENTS. Plan, design and state
are `work/2026-10-18-provider-switch-redesign/{plan,design,state}.md`.
Only this initiative's repositories and records belong to the task. Shared
master has extensive unrelated work: do not change it or inspect huge status.

## Exact ranges and series

Worktrees below `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign`:

- codex-web base `5daae414ed9c1a1919242cf87d5b4af681284d0d`, head
  `9e53d02f75caffcb925471d47b8f494f28ce136e` (published).
  One commit: `codex: support session routing and scoped watch restoration`.
- dev-workspace base `c1c620f91a04a70d599d208953b412a466981999`, head
  `61830581487798af8170b307324e8a1b7da05913` (not published).
  Complete series:
  `5ef93d90f91dfa55bfcd3777f7fd41f87e608cec` dependency pin;
  `1aa036f3177d6811ee7a4b4822ad6a629f894b11` scoped runtime/backend;
  `61830581487798af8170b307324e8a1b7da05913` browser controls/docs.

Use git log/diff over each exact range. dev-workspace rebased cleanly onto the
fetched default; range-diff showed three identical patches. Native helper,
Ruby orchestration, schema, admission, recovery and creation routing form one
runtime feature. Browser integration and docs are a separate commit. The
additive shared Go interfaces and final dependency pin are separate changes.

No obsolete branch implementations remain. Earlier local codex-web commit was
amended before publication. One codex-web update stream selects `9e53d02` in
flake.nix/lock, go.mod/sum and Nix vendor hash. No intermediate pin stream or
supported intermediate consumer/release boundary. No migrations. Provider
schema 1 is deployed and supported; schema 2 is introduced directly. No earlier
schema-2 deployment, release, merged revision or external state consumer.

## Implementation and owning interfaces

codex-web owns additive ClientOptions.LifecycleRequestSettings, trusted
LifecycleRequest{Method,ThreadID,Cwd}, conversation.Target.ModelCatalog, and
Client.RefreshThreadSubscription. The original resolver/default catalog remain.
Discover consumers from imports and pins; this dev-workspace branch consumes
all new interfaces. README owns the reusable contract.

dev-workspace owns provider state, scoped snapshots, creation bindings,
background worker, public progress and session authority. New runtime files:
`libexec/workspace-provider-sessions.rb`,
`portal/cmd/workspace-portal/codex_provider_scoped.go`,
`portal/internal/web/provider_{models,watches}.go`.

Native 0.163.0 loaded resume ignores provider overrides. A disposable probe
(`native-capability-probe.py` in initiative records) proved native archive /
unarchive / cold resume preserves a queued message and changes same-thread
provider. Last unsubscribe waits 30 minutes; rejected as too slow. Native history
archive is distinct from development-session archive. Shared daemon remains.
No auto global compensation for scoped transitions; recover toward accepted
target, then ordinary later switch if another provider is desired. No explicit
rollback endpoint. Legacy accepted journals retain deployed compensation path.

New/plan creation optionally selects provider. Forks use the workspace default
and can be switched afterward. Unrelated sessions retain their authority;
workspace-default transitions exclude exact-root explicit overrides and wait
for inherited creation/fork journals. Private model servers perform no inference.

## Boundary, compatibility and rollout

High risk: private persisted state, native lifecycle and permissions, public
callbacks/protocol, package generations. Trusted local operator administers
host. Retain normal race, ownership, integrity and interruption checks; do not
invent hostile-local-operator filesystem attack requirements. Remote browser
input is untrusted. Only catalog IDs and session slugs enter public endpoints;
trusted handlers resolve cwd, native identities, endpoints and token files.

Schema 1 remains readable and legacy snapshots are not reinterpreted. Retain old
contract fields=1 for installed upgrade admission; add scoped schema=2/policy=1.
Schema-2 state refuses older package candidates. No Codex version upgrade. No
DB changes. Application deployment later uses the user profile, with matching
host catalog/module; no deployment, merge or live mutation is authorized here.
The live subscription and portal are healthy and must stay untouched.

Docs: dev-workspace README, docs/codex-providers.md (behavior, rationale,
compatibility, operations), docs/dev-sessions.md, docs/workspace-portal.md;
codex-web README. Lead applied English user-facing writing skill. Reconcile
claims and placement against code and available evidence. No rollout executed.

## Quick verification and test gaps

All within repository Nix shells, explicit -mod=readonly, TMPDIR=/tmp and absent
fixture provider catalog. Both repos have no declared hook framework.

Passed: codex-web focused lifecycle/catalog/watch tests; dev-workspace
codexproviders/workspacecodex/scoped/provider/creation/preparation Go tests;
Ruby scoped tests 6/28, legacy tests 21/194, CLI tests through main suite 2/11;
provider browser 8; shipped browser and new-session settings harness; Ruby/node
syntax, gofmt and diff checks. live_switch_integration tag compiles only.

No long native/package tests yet, per review gate. Native test
TestNativeScopedProviderSwitch is isolated CODEX_HOME/local fake providers and
proves busy goal + queue, idle root, unrelated busy root, same daemon, routing
and restored intent. Inspect its validity. Goal cold capture, late descendants,
lost-reply boundaries and native policy retention deserve focused attention.

Reviewer selection: no native root/roster in this tracking-only initiative;
same-session team list reports no valid lead. Installed default lead_reviewed
review-purpose reviewer is gpt-6-astra/xhigh/read_only, fresh standalone. Digest
ca26056cb57c0936f4430ceb0338f30fa147b73199eb1bc6caabd7c378e0edaf.
Use those exact settings; do not spawn agents or edit source. Save a concise
report through your final reply; parent records findings and makes changes.

## Parent follow-up during review

Parent identified an additional UI concern while waiting; see
`sidebar-review-note.md` beside this packet. On a session page, changing the
preview scope to Workspace default may leave observedActiveProvider stuck on
the old page-session provider after a default switch; the limits reader can
then reject the new effective provider while refreshing only the preview.
No code changes have been made during review.

Parent fixed the narrow sidebar issue during review: limits mismatch now reads
the page-session provider independently from the preview scope, invalidates the
old limits and refreshes that session. Added a shipped-wiring regression; all
9 provider browser tests pass. Folded into the unpublished browser commit.
Please include the two-file delta from original reviewed head when finalizing.

## Remediation review (second complete committed deliverable)

The original review's findings were recorded in state.md. The current complete
series on the same base c1c620f is:

- 5ef93d90f91dfa55bfcd3777f7fd41f87e608cec dependency pin (unchanged)
- 85bf6d899c0daa3d7e78297e3e3528a2101d2f21 scoped runtime/backend
- c547d754b2b883cddf4ef77c358793717e8771cf browser controls/docs

Original reviewed runtime was 1aa036f and browser 6183058. Sidebar fix was briefly
45aba5d before the remediations; all unpublished fixes are folded into their
owning commits. No deployment, release, migration or dependency stream changed.
Codex-web remains exactly 9e53d02, with the original reviewed single commit.
Review all four affected lanes on the remediation delta and final complete
history. Do not repeat unrelated lane work merely for ceremony.

Finding dispositions:

1. Discover live/unarchived AND newly archived late descendants, capture/close
   them, and repeat to a fixed point. Fake native tests spawn a child during
   root archive and inject a lost close reply.
2. Current native cannot change parent-owned v2 children, as confirmed by your
   source references. New capture requires canAcceptDirectInput=true on native
   children and refuses unsupported captured children before any native close.
   Public progress gives an exact safe reason. This is an explicit supported
   boundary, not a claim of full native v2 support. A late unsupported child
   remains recovery required. The user was asked asynchronously whether to
   extend packaged native Codex or ship this limitation; no reply yet. Do not
   infer user acceptance of the limitation or native-update authorization.
3. Removed ALL direct goal/set pause/reactivation from scoped transition.
   Archive closes execution. Native cold resume restores current durable goal
   state; the worker never writes stale status. GoalOwned intent prevents an
   ordinary continuation when a preflight-active goal completes. Native source
   ext/goal/runtime.rs 412 and extension.rs 165/196 support resume/idle handling;
   actual active-goal resume still needs the isolated integration proof. Fake
   cases cover completion during close and repeated continuation recovery.
4. Creators hold shared creation-admission.lock for their creation operation.
   Workspace-default inventory and applying publication hold EX on that lock.
   A creator admitted before journal/root publication is drained, with visible
   waiting-creation progress. Session-specific switches do not take this freeze.
   Regression interleaves root publication while a creator holds SH.
5. codexproviders.ReadModels owns bounded/cancelable private model discovery;
   workspacecodex.ModelsForDirectory shares lifecycle destination selection.
   Browser cache and CLI create, team presets, add/configure, member validation
   and fork settings consume it. Root/team helpers receive trusted profile and
   workspace identities. Target-only Daybreak model test uses no shared socket.
6. Provider is an optional frozen field in the original CLI creation journal,
   before binding. Older journals retain inheritance; omitted retry keeps the
   saved provider, changed retry refuses. Strict retained readers permit only
   a valid optional provider. A test stops at journal creation before binding.
7. Plan dialog, request, draft, accepted receipt and CLI transport select the
   destination provider. Per-select catalogs keep source and destination
   independent. Shipped-wiring browser regression and endpoint test prove this.

Additional narrow fix: page limits refresh page-session identity independently
of the preview scope. Browser tests now 10, including catalog independence.
New native integration fixture also includes non-goal busy work, repeated
continuation calls and effective permissions/model/effort comparisons. It is
compiled only, not run yet. Actual v2-child integration remains unavailable in
the unsupported path and must not be represented as covered. Existing
new-session Playwright test was skipped without its opt-in environment; the
synthetic shipped wiring and Go HTTP/browser contract tests passed.

All intended code is committed. Focused Go/Ruby/browser checks pass, no hooks
bypassed. No long tests, package build, publication or live operations yet.
Please specifically assess whether the no-goal-mutation approach preserves
native active goals safely and whether current child limitations prevent safe
verification of the supported root/direct-team path. Return findings and the
explicit residual native boundary; do not claim the user's complete v2 outcome.


## Final retained-creation compatibility review

Current complete dev-workspace range c8f9a2bb0ef72a1c0ff0061bd9898df5df7dd5cb..cb29853284a965b1b77ab16c8fc9e4bcdf7186d5:
cb29853 tests: await archive worker reconciliation after portal restart
9e155ca portal: expose session providers and immediate switch progress
ad14862 providers: switch session threads without restarting shared Codex
b3e0d23 deps: pin codex-web session lifecycle interfaces

Codex-web remains 5daae41..9e53d02, unchanged/published/checks and CI passed.
The delta since published 58d0421 is only host creation-reader/package admission,
regressions, and the linked provider compatibility documentation. Runtime/Go/
browser source has not changed since the passing native evidence at 7773937.
Previous worktree heads and intermediate native attempts are evidence only.
The branch has one consolidated codex-web pin and no migrations. There has been
no intermediate schema-2 deployment, release or external consumer. The fourth
commit fixes an existing archive restart VM timing assertion independently of
provider implementation, preserving its exact receipt proof.

Actual late discovery: the Go reader persists optional provider and plan-only
server-derived destinationSettings=true. The Ruby host reader rejected those
fields even for ready managed/direct plan receipts. An unmanaged inherited plan
can retain the marker before provider-state schema 2 exists; an older strict
portal cannot load it. The correction aligns host validation and requires the
existing scoped package capabilities for retained creation receipts with either
field. A shared private creation-directory boundary serves both inspections.
Legacy schema-1 records without new fields keep their original inspection rules.
Review these claims independently, including completed receipts, no-provider-
state windows, strict invalid shapes, read bounds, ownership and target admission.
A new capability/schema or generic receipt registry was not introduced.

Quick checks: Ruby syntax and diff checks pass; 21 provider/creation-focused host
checks with 222 assertions passed before one further marker-isolation assertion;
that focused regression passes after the edit. Nix parse and embedded VM Python
compilation pass. Earlier local full package and actual browser pass. Current
CI at 58d0421 verifies only the archive fixture change; no new long tests of this
compatibility delta have begun. Do not substitute that CI for final-head proof.

Risk remains high: persisted private state and package/rollback admission.
Affected lanes: general, architecture, scope and risk. Perform those directly;
reuse prior native/goal findings as boundary context without repeating unrelated
source investigation. Inspect complete final history and the focused compatibility
delta, explaining any new serious issue or a clean conclusion. Native v2 child
support remains an unanswered scope question and is not claimed complete.
No integration/deployment approval. No live tests/services/packages were changed.
Fallback reason: prior review identity was ephemeral and not resumable, and the
current interface lacks the collaboration tool. Installed review policy remains
Astra/xhigh/read-only at digest ca26056cb57c0936f4430ceb0338f30fa147b73199eb1bc6caabd7c378e0edaf.
