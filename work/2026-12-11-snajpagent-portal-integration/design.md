# snajpagent in the workspace portal

## Current assembly order

The December 13 direction supersedes the component release and check
sequences below. Implement the [whole scope](plan.md#goal) together on
one integration branch per repository. Keep the existing contracts and
regressions. Add tests with the code and run focused checks needed to
proceed. Review the complete change together, then verify the assembled
package and installed workflows. No intermediate package or guest runs.
Keep grants off until their real admission and recovery paths work.
Deployment, default-branch integration and upstream submission remain
separate decisions.

The lead confirmed exclusive integration branches for 1 in
`dev-workspace-installed-backend` and 2 in `snajpagent-integrated`.
Administrative recovery covers only the unavailable component dependencies.
Both owners can reuse earlier deltas on their own branches without waiting.
Leave the original owners, refs, drafts and pending continuations unchanged
in their original trees.

* **1, dev-workspace.** Start from `caffb15f`. It includes `fa37e567`,
  `95556262`, the three New changes through `fd319b47` and the joined
  opener `db59849c`. Bring over just `56f75aa8` from the published line,
  `fa37e567..8842e39e` for cold admission, provisioning and packaging,
  then `e7595778`, `f96dc280`, `bc5732b0` and `5774b35b`. Skip
  `994abb13` and the other copies of New. Reconcile the committed
  `b1ada8d1` Web delta with those guards. 1 owns HTTP/1, final read and
  passive retry corrections at the integrated callers. Adapt the history
  and Direct draft and tests in `/tmp/s5-private-http-publication.qqieup14/repo`
  and the provider files from `64ed3292` in
  `/tmp/s5-private-provider-publish.3DX0sY9L/repo`. Complete the paired
  path once those corrections and the real cold checks pass.
* For archive, 1 takes only `f96dc280..bcba951e` from
  `/tmp/snajp-archive-review.d4eBaotR/repo` and the staged prefix tests
  from `/tmp/snajp-archive-prefix.06tAccEg/repo`. Finish the indexed
  prefix correction against the integrated store.
* Use the existing New form, shared conversation handler, composer and
  CLI opener against one original lead. Connect repeat Send and exact
  recovery to the provisioned store, protected pages and the same journal
  across CLI detach and restart. Preserve legacy reads, claims, writer
  exclusion, withdrawal and rollback. Keep the v1 gateway compatible.
  Use the indexed v2 path for managed selection with the native offer.
  Bring the shared Go module and assets forward together for goals and
  providers (`93424543` includes `438dea11`). Join the live reader
  `4a221fc6`, Stop `d1de03c0` and Goals `b45a926c` by their own deltas
  at the callers. Reuse shared actions for Team, resources, Fork and
  approved handoff. Keep literal history, fixed two-turn decoding and
  synthetic preview sources confined to their controls.
* **2, native.** Start at `53906f97` on `103ba53f`. It already has the
  VM-off UI fix. Take `5416977d..0c6452fe` once, then `c4c1e33d` and
  the corrected subscription child. Join `59404ef1` and `f57f8e6e` for
  goal metadata and attribution. Finish guarded Send, protected continuity,
  provider return and the single eligible fallback in this tree. Keep
  the native changes useful independently of portal policy.
  For Fork adapt the `src/history_helper.c` and Makefile changes and
  untracked `tests/test_history_snapshot.py` from
  `/tmp/sjfork.qi0Pkhyl/native`. Exclude generated `config.mk`.
* Join lifecycle, stopped reads, goal access and budgets, Team and
  opt-in IRC to the actual consumers. Keep unsupported actions closed
  and count them as unfinished. Use the existing paired scenario for
  final acceptance.

## Proposed integration

Register snajpagent as a third portal backend. Select the backend when creating a
session and retain that choice for its lifetime. Changing the provider, model,
effort, or fallback changes settings on the same snajpagent conversation. Each
lead or team member has its own native session. The portal owns creation and
lifecycle. Both the portal and CLI attach to that same managed session.

Use the POSIX Semantic View protocol (SV/1) and the existing native session
owner. SV/1 already has a private same-user socket, an owner incarnation,
committed journal cursors, submit and queue operations, cancellation, command
receipts, and typed IRC routes. For the first proof, start a supervised native
owner with a PTY, connect the portal through SV/1, and verify native terminal
attachment to the same owner. Production should expose explicit managed start
and resume with exact identity and a ready response.
Use the PTY only if the existing owner reliably supports unattended operation.
Otherwise expose the in-process direct owner over a reconnectable private socket.
The current direct owner ends with its peer, and one-shot `-e` disables IRC.
Terminal output scraping and per-prompt worker launches cannot provide the
receipt, interrupt, and reconnect semantics this integration needs.
[SV/1 protocol](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/session-view.md)
[Native owner entry points](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/src/app.c#L8271-L8628)

Prove CLI attachment in the supervised-owner prototype. Upstream
`snajpagent --attach` connects to the same live Linux owner using its native
session ID and dotdir. Keep both owner sockets in the private session state
directory, reachable by the workspace owner across the scratch mount
namespace. A workspace attachment command resolves the slug and member to the
exact live native ID. Start and resume stay with the managed lifecycle. The
native owner has one controller shared by the classic terminal and SV/1.
While the CLI holds it, keep the portal transcript readable and show who
has control. Preserve the portal draft and visibly defer actions that need the
controller. On detach, the portal can reacquire control with the same provider,
history and receipts. Check managed tool access, provider and goals policy,
and package/lifecycle fences at the owner boundary for both clients.
If the native PTY owner fails unattended launch, the managed direct-owner
extension must preserve both terminal attachment and SV/1. CLI attachment and
safe control handoff are required for delivery.
[Native CLI attach](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/snajpagent.1#L1359-L1376)
[Shared controller](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/snajpagent.1#L3008-L3020)

Put lifecycle, authorization, configuration, and dispatch in **dev-workspace**.
Reuse `codex-web/conversation/backend` for operations shared by Codex and
snajpagent. Extend shared contracts through optional capabilities or additive
fields that existing consumers can omit. Use Pi's host implementation as a
reference. Pi-specific changes, parity checks and migration are outside this
initiative. Keep the SV/1 client and native
provider/configuration translation in the snajpagent adapter. Use the fork
only as a temporary integration source. Each native change needs a reason
and a reproducible test independent of this portal. The workspace selects
the package and owns the site-specific profiles. Revisit host configuration
only if the managed owner needs host-level changes.
[Portal backend contract](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/portal/internal/agentbackend/README.md)
[Shared operations](https://github.com/aither64/codex-web/blob/d69f424f00757c503f34ec54aab0aa118ec137e4/conversation/backend/operations.go)

## Native changes for upstream

This decision applies to existing patches and future work. The comparison
starts at upstream `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c` and covers
the published series through `2e8be2b1`, then `064eea0b` and `deae1493`.
`d5caf26b` and `67358742` are separate children of `deae1493`. These are
source observations. The package proofs below apply only to their named
pairs. Keep published history intact. Prepare independent upstream changes
with their native tests and affected manual, design and release notes.
Drop a patch if the target already solves its problem. Submission and
selection of a new build are separate decisions. The last column gives
acceptance cases, including additions needed before upstream submission.

| Change | Standalone need and smallest native change | Native proof under `tests/` |
| --- | --- | --- |
| `945fa398` | Idle Queue can miss admission and a semantic client can overwrite an in-progress terminal edit. Keep the composer fix independently. | `test_ui_input` and `test_session_view.py` with an open edit, idle Queue and competing Submit. |
| `6a9bb867` | Ordinary Submit or cancel can hit a successor turn. Keep exact steer and cancel on the existing SV/1 controller and receipt path. | `test_session_view.py` with lease loss, successor, duplicate and conflicting ID. |
| `2c3ce267` | Cancel alone leaves autonomous goals able to restart work. Keep compare-and-pause of the exact active set before a separate cancel. | Same suite with changed revision, empty set and partial result. |
| `254b298c` | Interactive model changes lack an idle compare-and-set result for another client. Keep exact primary settings, config/catalog revision, source and capacity checks. | Same suite with stale reload, unknown model, alias, no-op and replaced owner. |
| `01a53e2e` | A subscription user cannot request an advertised access program on the existing single-call fallback. Keep the default-off provider option subject to the evidence below. | `test_daybreak_fallback.py` and `test_provider_transport` with a fake subscription, denial, stale catalog, exact wire digest and return to primary. |
| `c9cf0188` | Separate dotdirs otherwise duplicate rotating credentials or share unrelated state. Keep optional `--auth-dir`, pinned directory, refresh lock and old default. | `test_config_reload.py` and `test_login_storage.py` with two processes, rotation, reload and resume. |
| `b29f4387`, `2e8be2b1` | An offline launcher needs to distinguish the file selected now from the directory retained by a running owner. Fold sampling into the native credential selector and expose only the two observations below. | `test_login_storage.py` for precedence, expiry, races and malformed data. `test_history_helper.py` for a directory replaced after open. |
| `6e67dc0e` | A terminal handed a connected peer loses that identity if `--attach` dials by name. Keep one inherited Linux stream through the classic client. | Run `test_session_attach_fd.py` explicitly with an unlinked socket, PTY, busy and refused peers. It is outside the normal suite. |
| `53d6feb3` | The private owner reports readiness then retires the frontend. A supervisor needs a live terminal and protection against work racing the intended first input. Fold guarded startup into the existing owner path. | `test_history_helper.py` with wrong config, swapped input, pending goals, reconnect and detach. |
| `67358742` | After a stale idle observation ordinary Submit may steer or queue. Keep conditional idle admission on the same SV/1 engine and receipt path. | `test_session_direct`, `test_session_view.py` and `test_history_helper.py` with opt-in, contention, checkpoint advancement and lost reply. |
| `9a88bb9b`, `cd6bb64b` | An external viewer cannot page the in-process VM projection or safely reconcile partial text. Keep one passive pipe over that reader for reverse pages, forward fragments, stable IDs and overlap replacement. | `test_vm_public` and `test_history_helper.py` with live and stopped prefixes, split matches, withdrawal and source replacement. |
| `28346001`, `d9428ff7`, `064eea0b` | Current credentials cannot prove what a prior request exposed. Keep transport coverage and adjacent optional `0x8002` evidence for a completed response, its actual input and subsequent direct pairs. Fold the versions into one verification path. | Same helper with synthetic rotated and auxiliary sources, ambiguous admissions, masked fragments and exact closes. Require `test_store`, `snajpagent-transport` and legacy replay so protected cases cannot silently skip. |
| `62baac2f` | Coalesced SV/1 state and a cancel receipt cannot establish how a turn ended. Keep a metadata-only interval query over the existing store verifier, including legacy and non-VM builds. | `test_stop_evidence.py` with equal and mid-batch bounds, later turn, replacement and no text output. |
| `1cd94893` | A local host cannot admit preconnected agent and operator streams through the TCP-only IRC runtime. Keep paired adoption and room containment in the current IRC engine. | `test_irc` with socket pairs, refused join, foreign room, one-sided loss, queued sends and unchanged TCP. |
| `82f21946`, `deae1493`, `d5caf26b` | Isolate fixture fixes. Wait for recovered turn completion before exit, align the cancellation stub with its builder, and observe a queued local evaluation while the pending native request is silent. | Reproduce separately in `test_native_compact_api.py`, `test_batch_poll` and `test_voice_eval_driver` including the eventual matching ID. No runtime dependency. |

### Interrupt a held command on a cooked terminal

Implementer0 owns one independent fix on `9ee337ce`, separate from the
recovery fixture and 2's selection work. Keep the regression and Unreleased
entry with it. This restores the foreground priority rule already in
`snajpagent.1:383`. On resume with
`TERM=dumb`, `run_session` uses the local owner. The line discipline sends
SIGINT instead of a byte. During `/compact`, capacity discovery precedes
`compaction_started` (`src/app_compact.c`). The held UI skips
`snag_term_poll`, leaving that signal for the next editor prompt. The
retained failure at `tests/test_native_compact_api.py:211` saw three GETs
and two retries. The ANSI control interrupted on the first attempt.

* In `src/term.c` and `term.h` share the existing single-consumer take of
  **one** pending SIGINT. In `src/ui.c:read_input` keep the raw held-control
  scan first. Only on `HELD_NONE` during a real command hold (prompt
  withheld or submission awaiting activity) on the open local cooked
  POSIX terminal with installed controls, take one as `HELD_INTERRUPT`.
  Exclude suspended, external, closed, dictating and input-only states.
  Painting alone grants no permission. Reuse the current generation
  (zero maps to `UINT64_MAX`), action wake and engine filter, including at
  output checkpoints. Leave editor cancellation, drafts, typing pause,
  exit, tool yield and the raw five-press watchdog alone. A signal gives
  no ring position. Keep buffered bytes and overflow unchanged on that
  path. Raw controls still discard only through their own boundary.
* Pass the existing nonblocking `commands[1]` to the cooked terminal at
  open. After recording pending, `mark_sigint` may only notify that pipe
  via the POSIX errno-preserving write in `src/wake.c`. Use lock-free
  signal state, no UI pointers or locks. A full pipe already wakes the
  reader. Drain before checking pending, then keep the ordinary indefinite
  wait. This covers delivery between check and sleep or on another thread.
  A wake alone never interrupts the engine. Bind only for that handler's
  lifetime, disarm on failed open, close and abort, and quiesce any writer
  before pipe close or reuse. Keep the input and presentation joins. If
  another receiver can outlive them, count handler entry before loading
  the writer and invalidate the writer before checking for in-flight use.
  Preserve signal restoration, external-editor reset, resize, Windows,
  raw and detached owners. No timer, mode, provider or protocol change.
* Pin both `dumb` and `xterm-256color` in the existing resumed PTY case.
  Check actual modes, reset the catalogue gate and counters per case,
  type Ctrl-C at the first blocked GET and require the retained-context
  warning before release with one GET, zero retries or subsequent POST,
  no added compaction start or result, no late prompt cancellation and
  clean exit. Allow the tty's own echo. Keep the existing timeout.
  In `tests/test_ui_input.c` use
  its private UI inclusion to force delivery just before an indefinite
  wait and check a readable command wake without relying on EINTR. Cover
  an idle wake, one take, current and stale generations, queued typeahead,
  draft and pause preservation, ordinary prompt cancellation and teardown.
  Run these focused controls on the isolated fix, then repeat on assembly
  after reconciling any shared UI edits. Leave suite qualification separate.

### Remove policy coupling before expansion

Keep the composer and fixture fixes separable. Build exact operations on
the shared controller and receipt checks, credential observations on the
pinned selector, and protected history on the existing passive reader.
Conditional admission and retrospective history can proceed independently.
The following boundaries describe work for separate scheduling.

* **History, implementer0.** First change only `direct_protection_sources`
  and projection matching in `src/app.c`. Share the framing produced by
  `src/context.c` through its header. A name such as `codex-lb` proves
  nothing about coverage. Exercise a renamed static source in the native
  app fixture, then unretained, changed and additional sources, opaque
  continuations and retry ambiguity. Keep the real PTY and SV/1 origin
  controls. Preserve startup, the one-use second-turn check, receipt bytes
  and old reads in this step.
  An end-to-end alias still needs the startup change below. Then proceed
  with [repeated pairs](#protected-paging-across-repeated-direct-turns).
  Bind eligibility to the frozen request inputs and actual projection.
  No goal flag, prior receipt or caller-supplied literal list can substitute
  for complete per-request coverage.
* **Startup. Change only the selected provider name check.** At
  dev-workspace `acbcfd6f` and the separate enrollment fold `e785312f`,
  Web's `projectSnajpagentProvider` maps the declared host ID and kind
  to the fixed native profile. A host ID may differ from `codex-lb`.
  Another host of the same kind or a different requested native name
  fails. `providerconfig.Prepare` emits the selected model, effort,
  endpoint and key-file reference. `snajpagentAcceptedProvider` compares
  the selection and rendered digest to the accepted receipt. Provisioning
  checks the private bytes. The controller binds the full worker request
  into the stage. The supervisor rechecks the digest before saving the
  per-attempt snapshot. The marked app passes its path and digest to the
  owner, which hashes the very bytes it parses. No new INI parser or
  profile field is needed.

  **Consumer evidence first, implementer3.** The launch packages are
  identical at both revisions. Extend only two existing Go tests under
  `portal/internal/snajpruntime`. In `sessionlaunch/controller_linux_test.go`
  give `TestManagedNewControllerBindsExactStagedCommitment` a valid stage
  recomputed with a changed config digest against the original spec.
  The `LeadStageRef` comparison must fail before WorkerIssued or worker Start. In
  `supervisor/worker_server_linux_test.go` stage a marked fresh lead with
  the rendered gateway INI, then rename both the selector and section in
  `config.ini` under the original reference. Drive the real Start handler
  and `launchWorker`. Require WorkerConflict before an attempt, frozen
  file or native call. With original bytes prove one exact private snapshot
  and launch. Run those cases plus the existing provider rejection and
  `TestManagedNewLaunchAndDetach` controls in a non-root cgroup. The
  supervisor proves the authorized bytes. Web owns the policy for a new
  request with a matching digest.

  **Keep the root check.** Web derives `work/<slug>` from the receipt.
  The supervisor checks canonical paths, fixes the app executable and
  auth directory and filters the environment. `ownerlaunch.Request.command`
  sets both Dir and HOME. In native `d5caf26b` `src/app.c:9230–33`, HOME
  selects the fresh tool root. The post-exec `getcwd` comparison at
  9886 checks the actual directory after the earlier path checks. Preserve
  it and prove mismatch gives no READY or session. Attach hands the
  verified original peer to the terminal without relaunching the owner.

  **Native, implementer0.** Pair with `20b5c098`'s serving-source check.
  In `managed_gateway_config` require a nonempty explicit `config->provider`
  and resolve that exact record with `snag_config_provider`. No first-entry
  default. Require an API-key source, concrete model and counting off.
  Keep fallback, Daybreak, IRC and MCP servers disabled. Preserve fixed
  settings, effective goals-off and the first-input commitment through
  durable admission on the original controller. In
  `tests/test_history_helper.py` run an alternate name through real PTY
  startup, READY/EOF, off state, committed first Submit, loopback response
  and protected second pair. Keep the original-name positive. Refuse an
  ineligible selected profile even beside an eligible spare. Check changed
  INI rejection on startup and attached reload. The editor is blocked,
  but `/configure` can reload identical bytes and reacquire changed sources.
  Any reload attempt breaks later coverage. Preserve earlier exact reads.
  Align `design/session-{view,storage}.md` with that distinction.

  **Installed pairing.** Neither Go revision enables the action. Keep
  gateway-only selection, exact-count-off at both renders, `ManagedNewV1`,
  policy and `RequireInstalledStartAdmission` with implementer5's later
  [installed composition](#managed-startup-and-first-input). Extend
  `TestInstalledSnajpagentProviderProjection` with the admitted host and
  a renamed native profile. Require conflict before staging. Implementer4
  requalifies the exact linked binary with the unchanged gateway launch
  and two-row tests. Those inputs and guarantees stay frozen. No alias
  grant, wider marker, new option or migration. Older native startup
  rejects aliases. Pre-extension readers reject the extended stage and
  unmarked supervisors refuse its Start. On rollback withdraw actions
  and retain the original qualified app, worker, stage and capable reader
  for exact issued lookup. No rewrite, relaunch or public fallback.
* **Credentials.** The gateway checks the canonical private auth directory
  and readable key file without sampling subscription enrollment. Keep
  `auth.c`'s offline FD 3 classification for the built-in Codex selector
  separate. `managed_auth_directory_v1` identifies only the retained
  descriptor for that configured official stored profile, even when dormant.
  Preserve omission elsewhere. The [enrollment fold](#offline-enrollment-proof-for-installed-new)
  holds unissued dependent work after possible startup pending an original
  peer join. An alias gives no account, enrollment or action authority.
* **Idle input, implementer4.** In `67358742`, `direct_supported` reads
  `managed_new_off_v1` and `direct_input_refusal` requires a managed digest
  and prior turn. Pass one default-off engine support bit through the
  existing `SNAG_UI_SESSION_LISTEN` command to the relay callbacks. Advertise the existing
  feature only with support and a working controller path. Enforce it at
  admission and dispatch. Opt the guarded owner in while retaining its
  separate first-input fence. Prove an opted-in native fixture works with
  no managed field or prior turn, an ordinary owner stays unchanged and
  an outstanding first commitment cannot be bypassed. No new CLI or wire
  option. Keep [the commit fence](#idle-direct-send-on-the-original-lead)
  and exact lookup after reconnect. The portal still requires the proved
  original input, current owner, covered frontier and action grant.
* **IRC, implementer1.** Replace `team_endpoint_valid` in `src/irc.c`
  with a bounded opaque stream identity disjoint from dialable addresses.
  Preserve `team/<hex>` bytes and exact comparison on replay. Prove another
  ID in `test_irc.c`. Keep both descriptors' ownership, role checks and
  joint shutdown in `irc_runtime.c`. No saved-role restoration, redial or
  uncertain resend. The launcher owns naming, grant, peer attestation,
  fresh pair transfer and cleanup on partial bootstrap. The runtime patch
  alone supplies no bootstrap. Fence older readers before writing a new ID.
* **Providers. Remove the two primary prefix checks.** Upstream
  `a7c2d628` has neither check. `254b298c` added both to SV/1
  `select_primary` alone. At `2e8be2b1` and `d5caf26b`, ordinary
  `/model` already uses the native selector without them. A custom gateway
  owns its model names. The [fallback evidence](feasibility-provider.md)
  and recorded `gpt-6-luna` run support an explicit program on an ordinary
  subscription model. Neither establishes that a primary name beginning
  `gpt-daybreak-` requests a program, proves entitlement or must be banned.

  **Consumer first, implementer3, tests only.** At `acbcfd6f` and
  `e785312f`, extend `primaryselection/operation_linux_test.go`. Use a
  synthetic gateway model with that prefix and advertised access metadata.
  Prove only the exact authorized and loaded source, model and effort are
  offered and sent. No access option may enter the selection or receipt.
  Omit the loaded row or preserve an unsupported effort on switch and require
  zero issuance, reserve and send. Retain stale revision and historical
  lookup controls. Run the existing `providerconfig` direct, gateway,
  flag-off and deprecated fallback tests. Keep the existing New renderer
  and schema-6 receipt restrictions in sync for old readers. The renderer
  emits no model aliases. No new filter, catalog field, parser or Web edit.

  **Native, implementer0.** Delete only the two `strncmp` clauses in
  `src/model_cache.c:682–683`. Preserve the literal tuple in settings
  and receipts. `snag_config_model_upstream` resolves one exact mapping
  on the selected provider, otherwise the literal. Reject `default` or
  `none` on either side and preserve revision, idle lease, explicit
  configuration or source-bound catalog, effort and capacity checks.
  In `tests/test_session_view.py` exercise
  prefix on either side of an alias, unknown target without evidence,
  wrong effort, reload and attached `/model`. Check the effective model
  on the loopback request and absence of `access_programs` on ordinary
  gateway and subscription calls. Frozen owners still refuse mutations
  through both clients. A literal loaded row cannot prove an alias target.
  Keep installed switching held unless the original owner's authorized
  config and revision prove the mapping for both paths. No wire,
  journal or pin change. Older owners can still reject the selection.

  **Fallback stays separate.** Retain explicit consent, ordinary fallback
  model and effort, and `01a53e2e`'s default-off option. Only an unambiguous
  availability failure (502/503/504) without policy or authorization denial
  can trigger the requested Daybreak fallback. Match the official endpoint,
  current credential, resolved model, effort and advertised program in a
  fresh authenticated catalog. Serialize before hashing. Keep
  `tests/test_daybreak_fallback.py` controls for denial, missing entitlement,
  no weaker retry or duplicate tool effects, and return to primary. Request
  acceptance alone cannot establish treatment.

### Replacing the temporary source

Preserve wire and storage first. At dev-workspace `acbcfd6f`, coordinate
`ownerlaunch`, `leadattach` and `sessionview` with implementer3, profile,
enrollment and Web checks with implementer5, and `history/protected_linux.go`
and `nix/workspace-portal.nix` with implementer4. Preserve both the value and
presence of the two v1 state observations throughout a connection. Recover
direct input by its original receipt and expectation after reconnect. Keep
registry, cgroup, audience, issuer, action locks and browser
grants in consumers. If semantics must change, prepare the strict reader
and fail-closed qualification first. Require equivalent original owner,
immutable operation, same-connection admission and complete history proof
before switching the immutable app, launcher and native executable together.
Recheck the pinned attach fixture, enrollment and startup with the linked
binary. The two-row `managed_new_contract: 1` proof cannot qualify a wider
reader, a changed startup or conditional Send. For changed semantics issue
distinct qualification only after the new positive and refusal cases pass.
Refuse mixed pairs. Withdraw actions before replacement and retain the old
readers and executable for issued work until retirement.
No new format migration or rollout is authorized here.

For later work require a demonstrated native gap in the same manner.
Extend existing goal revision and dispatch checks, usage events, resume
or snapshot cuts only for facts the engine alone can establish. Keep copied
goals inactive. Tool, failed and streaming rows need actual source coverage
before display. Budgets, aggregation, Team delivery, lifecycle and UI remain
consumer concerns. Run focused native checks with local fixtures and then
the declared native suite in the relevant builds before pairing. Once an
upstream revision passes those and the same consumer proofs, select its
exact build and remove the temporary source override.

**Native suite gap, proposed for separate scope.** For fixture evidence
alone, allow the disposable text-only gateway guest to test an exact
reviewed candidate after its focused startup, attach, history and package
proofs. It exercises no Office import. Final pair qualification still
needs `make WITH_VM=1 check`, including the unresolved channel case
and the full context recipe. Both Linux shell entrypoints in
`nix/README.md` supply the LibreOffice command. The flake check omits context.
Disabling Office or hiding the engine removes the failing coverage.

The [retained diagnosis](state.md#installed-cli-and-the-protected-session-page)
on `d5caf26b` shows a PDF and rejection of a font cache link before PDF
validation. Upstream `a7c2d628` has the same code by inspection only.
The validated `d5caf26b..21bdc881` exception in `src/office.c` and
`src/media.c` applies only after successful POSIX command conversion.
`snag_convert_internal` drains both pipes, signals the process group
before reaping the leader and verifies the leader's successful exit.
There is no separate descendant join. Windows keeps the strict walk.
In the existing bounded walk, count and unlink only symlinks with one
link directly in `office-work/.cache/fontconfig`. Open each directory
by descriptor without following links. Charge the links' own sizes, never open their targets
and fail on removal error. Keep one 256 MiB, 4096-entry, depth-32 budget
across all scratch.
Retain strict checks for every other link, special file, profile and
PDF, existing conversion limits, linked-kit behavior and locked cleanup.
No environment override or extra scan.

Extend `tests/test_store.c` with cache-link cleanup preserving an outside
target, linked ancestors and output refusal, and aggregate limit cases.
Keep `tests/test_context.c`'s real engine exports and range refusals
intact. Run both test binaries to completion in the documented Linux
shell, then the combined suite after review. Record the compatibility fix in
`CHANGELOG.md`. No package, persisted format or migration change.

## Portal coverage and state

| Portal surface | Implementation and acceptance |
| --- | --- |
| New session, plan-to-implementation, Fork | Bind the backend and accepted settings before startup. Reuse the forms and receipts for [Fork and approved implementation](#fork-and-approved-implementation). Gate each action independently. |
| Workspace navigation, Files, Repositories | Keep the stable slug and the existing tracking, files, worktree and branch comparison workflows. Verify them from a new snajpagent session and its archive. |
| Conversation list, transcript, search, attachments | Reuse the conversation renderer, history paging and events. Project supported text, tool and attachment records from committed native history. Keep page/tail and stopped-session reads passive. Gate [attached files](#attached-files-on-new-and-send) by conversation and capability. |
| CLI attachment | Attach the workspace owner to the exact managed lead or member. Share transcript and provider settings with the portal. Exercise one controller, safe handoff, and explicit status while another client holds control. |
| Composer, queue, Stop, recovery | Reuse the existing composer, queued/accepted indicators and cancellation flow. Prove enqueue, steer, cancellation, and natural completion separately. For exact-turn Stop, compare and interrupt atomically at the owner and verify the outcome before reporting it. Preserve authorized pending questions, approvals and tool access where that worker requires them. |
| Settings, provider, usage | Reuse the worker provider switch and model catalog interfaces, including revision and receipt lookup. Display profile health and supported model/effort choices. Distinguish the primary selection, configured fallback and actual serving provider. Project usage and activity where native data supports them. |
| Session resources | Use the session view to show aggregate CPU, memory, process and I/O observations and temporary disk usage. Reads are passive and scoped to the current session instance. Use a last-observed timestamp for cached or stopped data and show incomplete observations explicitly. |
| Team, Communication, monitoring | Reuse Team roster, role/access, assignment, report, member transcript and activity. Bind each address to the exact member state and recheck it at delivery. Existing Communication grants and receipts remain authoritative for cross-session messaging. Expose compatible monitor inventory and passively observed work state. Gate any Codex-native monitor action that has no equivalent. |
| Stop, archive, revive, delete, package rollback | Use the existing lifecycle and operation journals. Fence admissions, quiesce workers and goal continuations, preserve native history through archive/revive, and retire only verified owners. Prove interruption recovery and safe behavior for older packages before exposing durable session creation. |

**Installed navigation and tracking.** In dev-workspace extend
`withSnajpagentWorkLinks` and the index/status renderers to include admitted
Archive links and counts. Use the existing catalog split and bounded,
nonblocking publication. Discovery alone grants nothing. Check cold candidates
on Archive demand without a recurring sweep of retained proofs. Keep the same
slug. In `web/snajpagent_history_linux.go`, `server.go` and `source_files.go`
use `FindSnajpagentTracking` only for the selected routes below. Require the
registered ingress and current protected audience, exact receipt, privacy,
deletion epoch and no conflicting operation. Under the existing transition,
runtime and applicable Team guards recheck `lead.reopen` or the terminal archive
record through bounded publication. Admit bookmarks and downloads afresh.
Bind subsequent requests to the page scope and retire stale responses.
Keep pending pages lifecycle-only and leave ordinary `session.Find` closed.

* In `templates/{index,session,details}.html` and `static/app.js` mount one
  session rail. Share the lazy Files browser and Repositories panel, including
  `source-file.js`, `repository-review.js`, fragments, back/forward and the
  existing `?tab=repositories` comparison/line links. Allow only the supported
  navigation parameters. Suspend hidden reads and clear on scope loss.
  Preserve browser Find over rendered protected pages including Load older,
  as in the ordinary view. No journal scan or separate search index.
* Dispatch the existing file, download, directory, files, artifact and preview
  handlers and `repositoryReviewAPI` before ordinary lookup. Preserve path,
  ignore, size, origin and mutation guards, including POST comparison. Supply
  the repositories fragment from `activeRepositories` and `repositories`
  on demand without invoking unrelated `sessionDetails` work. Archive uses
  retained files and registered committed heads only. No live checkout,
  staged snapshot or upload rights survive via these routes.
* In `libexec/dev-session` classify managed `worktree` in
  `with_worktree_session_lock` before Pi/tmux selection. For add/remove,
  capture-comparison and review-base, keep installed generation checks
  and preserve ordinary provider admission. Revalidate exact ready
  schema-8 work, binding, creation proof, privacy and lifecycle under the
  transition and slug locks before effects. Reuse canonical Git checks,
  register before checkout and call `sync_portal_repositories` directly.
  Pass the admitted manifest through `worktree_add`, `update_portal_repository`
  and sync. Use the strict schema-8 writer with original bytes compared.
  Preserve every non-repository field and retained branch/base.
  Never create tracking here. In `repository_{comparisons,review_base}.go`
  use the same admitted summary for CLI lookup and recheck. Include the
  managed incarnation in review scope and isolate saved comparison/cache
  keys by it. Keep ordinary keys unchanged and links valid across archive.

**Activity and Monitors.** Route the existing Team, team-stats, team-thread
and Communication handlers ahead of ordinary lookup, preserving their own
operator, Team scope, member scope and consent checks without nested locks.
In `snajpagent_team_read_linux.go` and `mountProtectedTeam` show saved role,
access and roster state separately from live availability. For the visible
selected ready member extend GET `team-stats?member=ADDRESS` with the same
scope header as `team-thread`. Require `VerifyReadyMember`,
`ConnectView`/`NextState` and peer and Team recheck. Reuse
`teamActivity.Snapshot` and the existing badges with observed time, active
turn or idle and explicit unavailable/stale states. Use the negotiated
protected turns reader for the same member. Never infer idle from membership
or a history page. Use [the same handoff observation](#managed-cli-attach-to-the-original-ready-lead)
for the lead. No all-worker polling. In Resources reuse `monitor_view.go`
and `monitors.mjs` with `X-Session-Observation` bound to this audience and
lifecycle. The current utility
and CI records have no managed producer or compatible owner. Return
`monitor_read_unsupported` on proved scope, unavailable or retired on proof
loss. Never report healthy empty inventory, translate Team activity into jobs
or start probes.

Extend the existing Ruby worktree, Go web and browser cases for registration
and re-add, Work to Archive navigation, file and comparison deep links,
reused slug, selected member changes, unsupported monitors and unchanged
ordinary behavior. Count reads with panels hidden and on selection. A
dashboard refresh must neither grant access nor open history helpers.

Persist the backend and opaque native session binding in the portal's retained
identity, separately from the transient owner incarnation and socket. Trusted
server-side resolution binds workspace, slug, member, working directory,
generation and permitted effect on every call. Use private durable native state
and a single writer per worker. Reuse upstream history readers behind a
versioned, redacted projection. Keep native journal, checkpoints, indexes, and
retained files together. History reads, reconnects and status views must never
start a worker or arm a continuation.

Persist a portal operation ID before submitting. Distinguish transport pending,
native durable admission, deferred operation completion, and turn completion.
The upstream receipt lookup covers the same owner instance. After a worker
restart, reconcile against native evidence and surface uncertainty. Add durable
operation IDs correlated with native commits where the portal contract needs
safe restart retries. Keep approval, attachment and roster authorization at the
trusted boundary even though the socket is private.
[Owner receipts](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/session-view.md#L88-L169)
[Native storage](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/session-storage.md)

### Attached files on New and Send

**What the worker receives.** Keep the ordinary portal upload and
`uploads.attachmentWire`. The user chooses a file. The portal stores it
outside version control and appends the existing JSON name, size and
absolute path to the prompt. The CLI equivalent is entering that same
reference in a plain rollout prompt in the same workspace. The model
can ask a tool to open it. A committed prompt proves the reference only.
Repository paths remain live worktree references under Files and
Repositories. They confer no upload identity or download permission.

Native `c5197ef7`/`9cdc67da` has a different operation. `/attach PATH`
and `/receive` stage a private draft. `src/app_media.c` and `media.c`
retain assets, send non-image references as `asset:` labels and resolve
images to inline bytes. Direct Send refuses a staged draft. Never drive
slash commands, consume another client's draft, infer media from a suffix
or silently embed file contents. Native media needs its own accepted
input, replay and protection evidence.

**Release first, upload custody only.** On dev-workspace `fa37e567` the
uploads owner can work in `portal/internal/uploads/store.go` and its store
and preparation tests alone. Use one small UTF-8 sample through the real
upload and both claim paths. Keep ordinary file types and limits.
`Append` verifies each chunk's SHA-256. `Complete` and `compact` discard them.
Ready mode 0400, size, claim and wire digest cannot detect an equal-size
rewrite. Keep the existing ordered `fileRecord.Checksums` through ready
and compaction, private to the store. Continue to expose checksums only
for an upload in progress. Clear on deletion. Preserve catalog and chunk
bounds, capacity headroom and the existing schema. No second blob or ledger.
Older writers can erase the hashes on any catalog transaction. Fence
them before relying on this evidence. Nonempty legacy uploads without
hashes keep ordinary behavior but require a fresh upload for managed use.
Never certify old bytes from a current read.

Join the exact scope, original submission key, text, ordered IDs and
saved wire without re-preparing. File IDs already name unique retained
objects. Keep the hashes once per file. Check chunk order, lengths and
bytes through EOF on a private regular file without following symlinks.
Compare the named file, descriptor, owner, mode, size and change metadata across
the read. Stream once per verification outside catalog and SQL locks,
under existing limits and cancellation. Never hash payloads for status,
page reads or receipt lookup. Recheck the same claim and pinned
identity after waits and immediately before use. Preserve existing
DELETE and collection exclusion through binding and unresolved use.
Hold changes, substitution, loss or ambiguity. For the trusted operator
this detects ordinary replacement through admission. A later tool opens
the path again. Prove what it actually read separately. The installed
unit remounts `/tmp` and `/var/tmp`. Prove the same object is readable by
the actual worker UID under its mounts before issuance. A portal stat or
matching path string is insufficient.

**Then join the existing callers privately.** Use the same `mountUploads`,
creation and message upload controls, draft, status and Check delivery
behavior in `web/static/{app,preparation}.js` and existing templates.
Keep ordered IDs with the original browser attempt. Do not clear edits
or a newer selection on a late response. Gate upload, action, transcript
and file read separately. Check the final wire against each existing
plain-input, slash and byte limit, including 20,000 bytes after rendering.
Exercise file-only input as well as a caption. Reject borrowed or pasted
footers as claims. Keep both installed gates closed until these joins work.

* **New, owner 3.** `preparationForm` rejects the ID field outright.
  `managedNewPlainText`, schema-4 validation, `snajpagent_new_http_linux.go`
  and the protected Ready reader require text only. In
  `snajpagent_preparation_linux.go` keep discovery free of upload effects.
  Follow [the original preparation claim](#installed-dependencies-for-the-first-managed-new)
  under creation and upload exclusion. Validate, reserve the same UUID
  and destination, claim and bind to the slug and deletion epoch before
  schema-6 publication. Resume the same reservation after interruption.
  Pass the missing `ScopeID` from `input.UploadScope` to
  `readManagedNewWire`. Keep the exact snapshot, schema-6 IDs, payload
  and wire digests, initial commitment and single issuance. Tracking keeps
  the normalized prompt digest separate from the wire digest. Check files
  before launch and with worker visibility before Submit. After input
  proof bind that same draft to the original conversation before releasing
  preparation custody. `ReadPreparationClaim` expects a pending draft.
  Read the exact bound submission after conversion. Never adopt by text.
  Fence incompatible preparation readers before the first retained write.
* **Send, owner 5.** Extend the [protected composer](#idle-direct-send-on-the-original-lead)
  (`bf848ce9`) under the same request-local mutation and destination locks.
  At shared `438dea11` through `93424543`, `conversation/handler.go` calls
  `Attachments.Prepare` before Sender and passes only rendered text.
  In a request-local preparer share `snajpagent_direct_linux.go`'s
  logical key lookup **before** claiming files. For an existing intent
  compare the selection and return its frozen wire. Only a fresh admitted
  miss may prepare `scope/send/browserID`. Reconcile a lost claim reply by
  that exact key. Keep the wire and SHA in the existing immutable intent and
  bind the original scope, text digest and ordered IDs in its detail.
  Recheck the selected owner, settings, file identity and idle frontier
  before append. Settle a pending claim only from matching native proof
  or exact pre-issue refusal under the same exclusion. A missing reply
  alone cannot release files.
  Shared `LookupSend` rejects attachment IDs. Before exposure prove an
  independently opted-in passive retry that compares the saved selection
  without calling Prepare, including with Send withdrawn. Keep existing
  text-only lookup and ordinary callers unchanged.

After possible issue on either path, use the saved wire and original
owner receipt under current read authority even if a file disappears.
Never recreate a claim, reread a file to reconstruct input or resend.
Hold an unissued reservation, changed intent or unknown outcome. Payload
loss holds affected file use and cleanup while unrelated cold reads and
saved receipt status remain available. Recheck registration, privacy,
grant lifetime, incarnation and lifecycle across waits, before effects
and through bounded publication.

**History and file access, before exposure.** `app.c`'s protected writer
requires plain input and a clean first response cycle. `history_helper.c`
rejects structured content and an intervening tool cycle. Owner 4 should
pair one native `tools_read.c` `read_file` with its exact input, call,
observed text range, next provider request and final answer on one owner,
then a later direct turn. Include a replacement between Submit and open.
Never infer the bytes consumed from the prompt or a later file read.
Require uninterrupted [protected coverage](#production-protection-for-public-history-ranges)
with masking through that entire sequence. A tool-free echo proves only
the prompt. Preserve earlier proved pages and hold an unsupported suffix.
This is also a standalone reader need.

<a id="private-input-binding"></a>

**Private input, 3 and 5.** The same wire can be pasted. Only the verified
New or Send claim supplies optional `private_input:{visible_bytes,literals}`
on managed initial `submit` and `submit_direct`. In `uploads` derive the
exact UTF-8 caption prefix length in the rendered wire (zero for files
alone) and the ordered, deduplicated raw paths from `UploadClaimProof`,
each followed by its distinct escaped wire spelling if needed. No browser
annotations. Native validates a proper UTF-8 prefix and a nonempty bounded
list of nonempty NUL-free literals. It never interprets the footer or
authorizes files.

Let D be lowercase SHA-256 hex of canonical decimal visible bytes then
NUL, then each UTF-8 literal followed by NUL. For annotated inputs only,
bind D in Submit duplicate equality, append its 64 ASCII bytes to the
existing initial commitment preimage for New, and add `private_input_sha256:D`
to Direct's expected value and the v4 Submit input proof. Preserve the
full wire, text hash, lease and guarded revision. No retry without masks.
Before append under that lease retain the literals with the bounded
producer masks or refuse. Suppress previews and use v4 from this input
onward, covering echoes, tool context and later replies with the union.
Mask across the original before projecting only the protected prefix.
Hold crossing, clipped or uncertain boundaries and any lost coverage.
Join the private owner, sequence, request ID and D to the exact saved
selection and wire before adding permitted file metadata. A pasted path
grants nothing. Keep ordinary inputs and proofs unchanged.

Join the proved input sequence and original request to the exact claim
before rendering in `snajpagent_history_linux.go`. `ObserveNeutralTranscript`
matches raw text and can write the catalog. Keep protected reads passive.
Return only protected display text and permitted file metadata. Withhold
an ambiguous, masked or clipped boundary. Keep private paths in prompts, echoes, previews
and errors from reaching the browser. Never substitute unmasked claim
text for a protected row. Extend `web/uploads.go`'s application resolver
for the exact bound conversation and epoch. Use the existing authenticated
`/uploads/s-<conversation>/<id>/content` handler with the original scope,
current file grant and verified open file. Check withdrawal before
headers and during transfer. Preserve attachment disposition,
`nosniff` and no-store. No direct filesystem URLs or unrelated references.

**Proof order.** Run `go -C portal test -mod=readonly ./internal/uploads`
normally and with `-race`. Cover cold reopen, changed bytes with unchanged
size, replacement during verification, old catalogs, failed sync, competing
claim, DELETE and collection. Then pair the actual shared handler and
browser with New and Send, lost replies, revoked access, one native input
per action, changed files before and after issue, protected history and
authenticated download. Repeat inside the installed worker mounts before
enablement. Preserve ordinary Codex behavior. No Pi changes.

### Fork and approved implementation

**First source.** One idle original Ready gateway lead, one completely
covered direct pair, automatic work off, no goals or other work. Keep
the parent running. Upstream `8d3d671d` and native `cb1df24f` have no
session fork in `cli.c`, `commands.c` or SV/1. Resume takes the original
writer. `store.c:4792` clones mutable reducer state for an append. The
[`07c0a0d4`/`4d5b5ee0` proof](state.md#continuing-protected-history)
verified frozen pages on a copy. None creates a child. A native user
needs to export a complete exchange and continue it independently,
with both roles preserved and no repeated work.

1. **Release a passive exact snapshot first.** In `src/history_helper.c`
   extend only the private protected first-page request with explicit
   `snapshot:1`. Reuse `verify_protected_range` from sequence 1 through
   W and the existing echo, two rows and proof in a distinct
   `protected_snapshot` reply. Require the exact Submit, matching terminal,
   adjacent v2 receipt and `turn_completed`. While the verifier has the
   source values, require a plain user message and one assistant
   `final_answer` (`initial_final_item` also accepts refusals),
   each nonempty and byte-identical to its complete protected field.
   Hold conversions, masking, clipping and richer histories here.
   Return only the protected fields, with no comparison details.
   Require exact named file identities and length at W before and after.
   Keep 4 MiB, five seconds, 16 KiB per field and 512 KiB per reply.
   An old helper must refuse the new shape. Document in
   `design/history-helper.md`. Use a separate focused test alongside
   implementer2's `tests/test_history_helper.py`, reusing its managed
   loopback with a clean pair. Cross owner, file, request, W and close,
   append during capture and try refusal and masked fixtures. Require
   zero effects, unchanged source bytes and ordinary pages. Start this
   independently of the timing correction. Pair the reviewed helper
   privately in Go `snajpruntime/history/protected_linux.go` using the
   typed proof and row checks. Never fall back to a display page.
2. **Prove a native child offline.** Factor `snag_session_prepare` so
   only Fork takes a fresh cryptographic ID fixed before creation. Keep
   ordinary ID generation intact. Reject collisions. Reuse the
   private staging, replay comparison, index, checkpoint, name exclusion
   and parent sync in `store_binary_import.c:118–230,1047–1129`. Add one
   required versioned `session_forked` event at sequence 2, binding the
   child and source IDs, W, operation and snapshot digest to the inert
   role pair. Give the pair fresh child-local IDs. Keep local executed
   turns and usage at zero. Use the required header feature bits
   (`store_binary.c:142–184`) on children only so an older reader refuses
   even a checkpoint hit. Cover `store_binary_event.{c,h}`, the
   `store_binary_legacy.c` prepared-log bridge, `store.c`, replay,
   checkpoint context and `context.c`. Prove in
   `test_store.c` and `test_context.c` that cold and warm reconstruction
   without the source yield exactly that prior conversation once, then
   one new explicit input. No synthetic execution events, pending input,
   provider continuation, copied files, credentials, timers, queue,
   leases, receipts or usage. Exercise the old binary on both 0.2 and
   0.3 headers. Refuse unsupported rewrite or downgrade without repair.
3. **Before serving** pass that bounded snapshot privately to a fresh
   native owner at startup by inherited descriptor, with a separate
   digest commitment and no initial Submit. Only the trusted launcher
   supplies the verified snapshot. Check the binding before persistence
   or listen. Managed New requires an input commitment and starts pending.
   Keep that startup and ordinary resume unchanged.
   Join `app.c`, CLI history, `vm_reader.c`, `vm_transcript.c` and
   the protected reader after 2's changes. Check the pair against the
   child's complete masks before persistence and disclosure. Reprove
   the actual next request and its protected close. The inherited
   pair contributes to `direct_protection_request` independently of
   local `turn_count`. Project inherited rows distinctly, with no
   claim of execution on the child. Never transplant writer proof.
   Require identical CLI and protected history after reopen and one
   real child-only follow-up on loopback, with no request at creation.
   A later goal-bearing fork must retain copied goals inactive before
   startup, with fresh IDs, remapped dependencies, reset accounting
   and [its own policy](#managed-goal-authority-continuation-and-accounting).

**Child pages, 1 and 2.** Use the repeated protected pager from the
first read. Replace `initial` with `fork:{source,watermark,operation,snapshot_sha256}`
from frozen creation, using the parent's W inside `fork`. Keep child
`watermark,instance,directory,journal,through,before`, the exact request
echo and existing progress and page envelopes. Allow 768 bytes only for
this request. Key the helper by the full binding. Verify the child feature,
unique sequence-2 event, child session, all four fields and recomputed
role/text digest before serving any page, including indexed reads.

Index the inherited pair at 2. Its one `proofs` entry is exactly
`{fork:1,seq:2,request_id,turn_id,response_id,item_id}` from that event.
Group the two ordinary role/text rows by `turn_id` with IDs
`fork/<request_id>/user` and `fork/<item_id>/assistant`. Reserve these
identities without recording input, execution or a receipt. At creation
allow child W from 2 through permitted setup, returning just this pair
with `more:false,next_before:0`. The first real Submit or terminal input
is local turn 1 and needs direct v3 proof and close. Page both pairs in
order when they fit. Otherwise page back by the oldest returned real
input sequence to the indivisible inherited pair. Keep New's v2 rules.

**Portal join on `fa37e567`.** Reuse `#fork-form` and the
[creation order](#destination-ownership-across-two-portal-writers).
Preflight under transition SH, source runtime SH, Team SH and lead
conversation EX. Bind the original read and separate transfer grants,
registration, privacy, receipt, both incarnations, package, settings,
writer, cgroup and files. Use `PinJournalWithState`, the protected helper
pool and `RecheckState`. Match a server-sealed selection over that scope,
displayed full W, turn, response and length-framed role/text digest.
Release source locks before inert destination reservation. Recheck
the sealed selection and original grants at acceptance. Release
preparation and destination locks before the tracked driver.

For fresh issue only, take transition SH, destination creation EX,
both distinct runtime locks in slug order (source SH, destination EX),
then source Team SH and lead EX. Revalidate after waits and before each
effect and publication. Hold original grant lifetimes through transfer
and bounded publication. Never put source text in URLs or diagnostics.
Require independent destination permission and at least source privacy.
Pending or uncertain Stop/delivery, lost authority or changed binding holds.
The pin allows extra bytes and portal locks cannot freeze CLI. After 2's
edits add a passive optional SV/1 `snapshot_ready` check in
`session_view.c`, `ui.c` and `app.c`. At the final transfer decision
compare session, instance, W and engine idle together, including the
exclusions behind `direct_input_refusal` and zero goals. No lease,
input or writer pause. Repeat after any intervening wait before issue.
That decision fixes the source. Earlier advance is stale. Later CLI
work cannot retarget the accepted snapshot or authorize another issue.

After 3's New join extend `web/snajpagent_creation_receipt.go` with a
distinct versioned Fork case in the same no-replace slot. Schema 6
requires New input. Freeze both identities, selection, deletion epoch,
operation and chosen child ID before issue.
Reuse `sessionlaunch`, `supervisor` and `ownerlaunch` with fresh host,
worker, session, lead, native and live IDs, dotdir, root and isolation.
Bind the child seed proof in place of `InputProved` for Fork alone.
Schema 8 already permits `forked_from` without goal digest or sent flag
(`session/manifest.go:206–223`). Qualify that case in `libexec/dev-session`,
tracking, custody and history. Retry looks up the original operation
before fresh work. After possible issue allow only passive inspection
under current read authority for that operation, child ID and digest.
Lost replies, staging debris, uncertain rename/sync, withdrawal or
conflict preserve evidence and hold. Never recreate, adopt by name,
resend or delete the source. Fence older packages while retained child
evidence exists. Test competing accepts and lock order under race,
CLI advance, loss across each wait, crash/reopen and independent child
lifetime. No installed grant yet.

**Installed synchronous Fork on `444ea730`.** Give only
`web/snajpagent_fork_linux.go:snajpagentForkRequest` one **90 s**
deadline from the existing preflight boundary through publication.
The three source captures cross lock releases and each needs its own
fresh Inspect. Child Start, its conditional Starting inspection and
the independent Inspect in `PublishForkReady` follow. On the
`7004a3a2` guest, nearby source Inspects totalled 5.51 s and the
fixed parent's first Nix connection through Start return spanned
10.80 s. These comparison timings explain why 15 s is unreliable.
They cannot identify the 409. Allow margin over that parent's 53.43 s
from acceptance to observed Ready for the source work and publication.

Keep a **15 s** child deadline around `acceptSnajpagentFork` through
sync, readback and source release because `operationMu` also gates
shutdown. On failure or expiry stop there. Use only the remaining
outer time for the tracked call and final grant check. Preserve caller,
server and grant cancellation, shorter helper limits, all locks and
fresh admission after waits. Require current authority even for 202
`held`. Only proved seed, ready binding and tracking earn `ready`.
A prior slot confers no provisioning grant. Retain the exact receipt,
epoch, seed and child across uncertainty. Never repeat an issued Start.
New and approved plan transfer already hand off before child startup.

Use the existing Go Fork fixtures to distinguish a delayed continuation
past 15 s from earlier cancellation, lost authority and exact reopen
without duplicate issue. In the private `forkCreate` helper alone bound
both the response and captured body by **100 s** from submission.
Require one POST and the same verified 202 `ready` and inherited rows
for each child. Keep other waits unchanged. No resubmission or polling.

**Approved implementation, 5 with 3's protected reader.**
Native has no typed plan mode. Grant explicit selection of the latest
verified final answer as a proposal, then require explicit approval in
the common plan actions and `#plan-session-dialog` (`web/static/app.js`,
`server.go`, `creation.go`). Re-read the snapshot server-side. Bind the
original audience and grant lifetime, W, turn, exact wording, SHA-256
and recipient through action. Supersession invalidates even identical
wording. Keep protected text out of browser storage. Never infer a plan
from prose, `/ro`, a goal or preview. Keep Codex's `completedPlan` and
collaboration checks intact. Gate the two recipient types separately.

* In the existing schema-3 declaration and `composePaired`, admit
  `new.planSame` and `new.planTransfer` independently (optional true
  `plan_same` and `plan_transfer`, both default off, write only).
  Bind `CheckPlanSame` and `CheckPlanTransfer` to that frozen decision.
  Selection needs live protected read, `CheckOperator`, `ManagedSessionV1`
  and the relevant grant. Neither Send, New nor Fork grants approval.
  Use the existing v2 `implementPlanRequest` with a sealed selection per
  recipient. Bind source scope, deletion epoch, receipt, owner, settings,
  W, turn, response, item, row and SHA. Reopen, reread and compare after
  waits before fresh issue. Hold original authority through publication.
* In `history_helper.c` negotiate `final:1` only with `turns:1` on the
  current page (`before=0, through=W.seq`). Echo it and add only
  `final:null` or `final:{turn,response,item,id}` to that reply. During
  the same forward scan keep the latest real group's unique completed
  assistant `final_answer` matched to `turn_completed`'s response and
  local item. Require its returned protected row ID and full nonempty
  text byte-identical to the original. Clean and v4 can qualify.
  No seed, refusal, partial, masked or clipped text, older candidate
  after supersession, new journal or change to unrequested pages.
* `same` additionally requires [conditional Send](#idle-direct-send-on-the-original-lead).
  Send `Implement the plan.` at exactly W with the required revision.
  Bind `plan:<turn>:<sha>` as an optional action context in canonical
  Direct detail, empty `TurnID`, no files. Ordinary Send cannot match it.
* `new` requires independent same-workspace gateway New admission.
  Reuse Fork's source and destination lock order, sensitivity floor and
  final passive `snapshot_ready` check. Permit that idle W comparison
  on otherwise eligible selectable leads too. Keep Fork's own grant
  and source rules. In `snajpagent_creation_receipt.go` use the same
  no-replace destination slot, receipt schema 8, kind `plan`, required
  private `plan` arm with the source binding above and exact approved
  wording. Freeze accepted destination settings and separately store
  `planCreationGoal(sourceSlug, wording)` as the normal normalized
  `initialInput`. One New commitment and `InputProved`, no seed,
  inherited files, grants or active goals. Keep receipts 6/7 unchanged.
  Join `matchesInitialInput`, `libexec/dev-session` tracking, reopen,
  lifecycle and package readers as an input-bearing creation with
  the existing manifest and digest. Later use is independent of source.
* Resolve the original browser ID and context (`recover`) or exact
  destination slot before checking freshness. Require current recovery
  authority. After possible issue only inspect the saved operation.
  No new approval, proposal read or dispatch on passive retry.

Exercise both in the existing dialog and Go handler fixtures. Refuse
other recipients, tampering, stale proposals, withdrawal and regrant.
After a lost reply look up the exact prior attempt first, with zero
repeat effects. Keep ordinary New, Send and Fork controls unchanged.

## Per-session process and storage boundary

Use one opt-in systemd service per workspace session incarnation. Run a small
supervisor as the workspace owner. It starts the lead, all team members, tool
children and any runtime-owned helpers inside the same cgroup v2 subtree and
mount namespace. The portal runs outside the unit and reconnects by the
verified host invocation and native worker identities. Keep the launcher
interface narrow and bind start, inspection and whole-unit stop to the
session, boot and invocation proof. Worker Stop uses the existing owner
control. Whole-session teardown fences new work and verifies the cgroup
drained, including descendants, before cleaning scratch or starting a
successor. This is a local process and temporary-storage boundary for the
trusted workspace owner. Keep IRC membership and egress decisions explicit.
[Pi host launcher reference](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/docs/pi-runtime-host.md#L1-L49)

Bind disk-backed, owner-private instance directories over `/tmp` and
`/var/tmp` in the session namespace. Point worker and tool `TMPDIR` at that
private scratch and put managed temporary caches there when practical. Keep
session journals, receipts, worktrees, and provider credentials in their
separate retained locations. Preserve scratch across portal restarts and
ordinary Stop. Remove it during authorized archive or delete after drain and
ownership proof. Revive uses fresh scratch and existing retained history.
Use a snajpagent host contract and its own service template if the existing
host pieces are Pi-specific. Install the compatible host prerequisite before
enabling the matching user-profile application.

Read aggregate CPU time, memory, process count and available I/O counters from
the verified cgroup. Counters belong to the unit invocation. Use bounded
scans of the owned scratch roots to report allocated disk bytes and, when
useful, logical file bytes. Count hardlinked files once and avoid following
symlinks or traversing unrelated mounts. Mark incomplete or stale results
explicitly and keep a last observation after Stop. Coalesce on-demand samples
per instance across browser tabs. Avoid starting owners or scanning every
retained session for a list or metrics view. Label the accounting scope in the
portal. It covers local descendants and visible scratch files. The portal,
shared Nix builds, remote workloads, separately launched host services,
worktree storage and deleted-but-open files are outside the corresponding
measurements. Directory totals are usage estimates, with no quota guarantee.
[Pi accounting reference](https://github.com/aither64/dev-workspace/blob/c360567db432eb33fc7633094ec1f0e0489f7039/portal/internal/piruntime/resources.go#L217-L258)

**On-demand session usage (`1b22c698`).** The existing Resources counts
describe clusters, reservations and services. The protected shell returns
before those controls mount. Ordinary `sessionDetails` also loads unrelated
repositories and Team data. Keep the read in the same session view.

1. **Private observation first (implementer3).** In
   `portal/internal/web/snajpagent_resources_linux{,_test}.go`
   take already admitted original Ready custody and the configured host.
   Split `verifySnajpagentHistoryOwner` just after `Inspect(lead.Host)` to
   reuse the running check without a second inspect. Match the entire
   request, boot, invocation, control group, MainPID, supervisor and original
   ready worker. Require `ValidateRequest(lead.Spec.Descriptor, lead.Host)`.
   Hold one passive `ConnectView` across the walk. Verify its Unix peer,
   writer and cgroup, then recheck that connection after the second host
   and ready worker join. No `NextState` or native history read.

   **Scratch correction on `d43acd86`, same two Web files.** A replacement
   made before Refresh passes both name checks while the original bind
   stays live. Keep the three held source descriptors and final name checks.
   Before and after the walk compare the device and inode of each private
   `instances/<instance>/{tmp,var-tmp}` descriptor with a fresh directory
   lookup of `/proc/<lead.Owner.PID>/root/{tmp,var/tmp}` respectively.
   Use the exact running peer above. `ConnectView` already verifies its
   UID, birth, cgroup and `/proc/<pid>/exe` under the portal identity.
   Traverse the kernel `root` link deliberately. For identity alone use
   `Lstat`, `IsDir` and `SameFile` on each fixed leaf (`a8fa43ec`). This
   rejects final symlinks. The unchanged sampler opens those live paths
   with `O_PATH` and `O_NOFOLLOW` and uses the verified group under
   `/sys/fs/cgroup`.
   This walks the mounted objects even if a backing name changes. No
   mount enumeration, namespace switch, new helper or privilege.

   On either mismatch, denied lookup, disappearance, interrupted walk,
   owner or admission loss return the zero observation and
   `sessionlaunch.ErrHeld`. Publish no values and mint no historical sample.
   Preserve per-field partial results for a verified source. For warm
   reuse rejoin both live targets and names against the sampled identities.
   Busy turns, CLI attachment and turn Stop need no idle proof or controller.

   On exact host `Stopped` with that full invocation and zero MainPID, show
   only its last verified sample marked historical, or unavailable when
   cold. Never walk a stopped unit. The helper can replay a drained request
   after a successor reuses both paths. Unknown, contention and timeout
   supply no values. Discard an interrupted walk even on proved drain.

2. **Private Web pairing (implementer5).** Inject the reader only into
   the protected fixture. Advertise usage on landing only with that capability and the
   existing qualified read grant. Reserve exactly bodyless
   `GET /api/sessions/<slug>/details?section=resources` in `server.go:sessionAPI`
   before ordinary resolution. Require history ingress, transport and one
   matching `X-Workspace-Conversation-Scope`. Reject aliases, member, extra
   parameters and invalid or missing grants without fallback or issuance.
   Reuse `snajpagent_history_linux.go`'s transition and existing runtime SH,
   current audience and committed Ready join. For this read use
   `requireCurrentHostProfileIdentity` with exact package, registration,
   maintenance and pair checks. The history wrapper also opens unrelated
   Codex provider state. After waiting, recheck capability, current grant,
   lifecycle, sensitivity, identical custody and pair for each response.
   Hold publication RLock and both SH locks through bounded no-store flush.
   Retire only the observed grant on replacement and all observed grants
   on shared authority loss. Cancel and join outside publication.
   Withdrawing New alone preserves reads.

   Share one bounded observation per grant and exact invocation across tabs.
   Follow `coordination_cache.go` for last-waiter cancellation and shutdown.
   Give the shared read its own admission, five seconds, up to eight callers
   per grant and no queue. Keep one immutable sample per grant (eight grants),
   reusable for two seconds after completion only with fresh source and
   owner verification. Drop late completions and clear on source change,
   grant retirement or shutdown. Cache no authorization.
   A cold running batch costs two request validations, two host inspections
   (each at most one systemctl show and two supervisor exchanges), one
   native hello and same-client recheck, four live scratch comparisons,
   four counter reads (six with process count, each capped at 64 KiB
   plus one guard byte) and one combined 20,000-entry, depth-64 walk.
   A warm batch needs one inspection, two live comparisons and no scan. Exact
   stopped replay needs one validation and one host inspect, no supervisor,
   native or sampler calls. Count retained admission and deletion evidence
   separately for each publisher.

3. **Process count separately (implementer3).** Keep `pids.current` as
   tasks including threads. In `snajpruntime/resources_linux{,_test}.go`
   add a distinct process measurement. For this non-delegated unit
   require `nr_descendants 0` in `cgroup.stat` since `cgroup.procs` covers
   only its own group. Reuse `readCounter` on the same cgroup FD for
   both files, at most 64 KiB plus one guard byte each. Count unique
   positive decimal process IDs in a complete newline-delimited read.
   Test duplicate IDs and more tasks than processes. A child group or
   empty, malformed, oversized or unavailable evidence for a running
   unit withholds just the process count. No per-PID reads or descendant walk.

4. **Presentation (implementer5).** Return only `sessionBackend`,
   `conversationScope` and a template-rendered `resourcesHTML` fragment.
   Show UTC sample start,
   cumulative CPU time, current memory, processes, tasks including threads,
   read/write bytes and operations, allocated and logical scratch. Preserve
   uint64 precision, measured zero, partial subtotals and unavailable per
   field. Label these as estimates at observation time with the scope above.
   Omit paths, host identities and raw errors.
   In `templates/session.html` and `static/app.js` share the session rail,
   keyboard and hash handling for Conversation and Resources, with the
   existing quiet Refresh and notice patterns. Only visible Resources entry,
   return and explicit refresh read usage. Use `createReadScope` and the
   details deadline. Clear and invalidate on exit, hide, pagehide, access
   loss or replacement. Check latest request, visible panel, slug, backend
   and scope even on late errors. Share scope retirement with history.

Use focused Go and race tests plus `browser_contract_test.cjs` in the
declared Nix shell. Count work for one and many retained sessions, cold,
warm, expiry, concurrent tabs and cancellation. Require zero added work
on index, landing, idle and unrelated refreshes, no starts or inventory.
Exercise wrong sources, partial data, stopped replay, replacement mid-walk,
withdrawal through flush, delayed tabs and absent capability. Preserve
ordinary details and navigation. In the private fixture substitute each
backing directory with an empty same-owner 0700 directory before Refresh
while retaining the old live target. Require refusal before scanning,
including on warm reuse. Restore and verify ordinary totals and exact
stopped replay. The [installed pilot](snajpagent-new-history-pilot/rebased-d6a82d25-gateway/README.md#attempt3-passed)
proved both binds and drain with a root observer. Before exposure exercise
the actual portal UID through authenticated ingress, both live sentinels,
stable replacement, withdrawal and stopped history. Check distinct process
and task counts on the real unit. No persistence, migration or native change.

## Provider profiles and fallback

| Profile or control | Proposal |
| --- | --- |
| Direct Codex subscription | Enroll once per workspace through snajpagent's CLI device login, with `auth=chatgpt` against its exact approved ChatGPT endpoint. All workspace workers use the same managed provider credential store and refresh locks. Report missing or expired enrollment separately from catalog/entitlement failures. |
| Custom codex-lb | Use its own bearer secret from a private file or managed credential source. Verify the actual configured base URL, Responses path, catalog and SSE shape. This revision's API-key path uses versioned generation even when a Codex-style URL selects a Codex-style catalog. If the gateway needs a different route or body, add an explicit Responses transport variant independent of how it authenticates. |
| Interactive switch | Use an explicit `provider/model/effort` selector through the native owner. Avoid rewriting the shared INI for a per-session change. For the pilot, apply at an idle boundary unless the existing portal interaction clearly requests interruption/continuation. Preserve the journal and the native selection through resume. |
| Native fallback | Configure the workspace default to direct subscription only after verifying profile/model/effort/Daybreak availability. Keep session overrides and Off through the native `/fallback` mechanism. Limit managed eligibility to appropriate provider availability failures. The engine retries one failing API call and returns to the primary for later calls, including a tool-result continuation. Preserve completed tool results and configured primary identity. Verify context boundaries before enabling any fallback destination. |
| Daybreak | The inspected snajpagent pin has no Daybreak setting. Add a scoped native option for the authorized direct-subscription fallback profile. Select an ordinary model and effort that advertise Daybreak for the enrolled account. Send the advertised access-program option on the fallback request and report redacted readiness and request outcome. A missing entitlement, unsupported option, or rejection needs visible status. |

Keep all secrets on the host. A subscription credential is valid only for its
bound official endpoint. The gateway gets its own bearer. Browser settings and
operation receipts use profile IDs and redacted status. Pin provider routing
with the worker configuration, resolve saved provider selections on resume, and
expose key rotation and managed config reload at safe boundaries. Keep the
existing Codex backend fallback under its current owner and use one fallback
engine for snajpagent calls. A harmless live probe must settle gateway
compatibility and verify the actual subscription entitlement before rollout.

Run `snajpagent --dotdir "$workspace_dotdir" login codex --openai-device-auth`
as the workspace owner after provisioning the writable, managed configuration
with a `codex` provider. Complete the displayed verification step on the
official site. The launcher must use the enrolled store for every worker,
including workers that only use it for fallback. Keep a distinct dotdir per
worker for exact launch and history ownership. Let the supervisor pass one
explicit managed auth directory to every owner and native login operation.
Use the native credential file checks, locks, and atomic replacement against
that directory. This accommodates adding workers to an existing mount
namespace with static scratch binds. Default CLI behavior retains its
`DOTDIR/auth` store. The managed directory is exactly the workspace
enrollment directory's `auth` child. Keep credentials and native state
outside scratch cleanup. Prove concurrent refresh with
two workers and apply a native config reload or restart to owners running
before enrollment or re-enrollment. Keep the portal to credential readiness
and provider settings. Browser-based enrollment is out of the initial scope.
[Authentication](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/authentication.md)
[CLI device login](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/snajpagent.1#L4830-L4854)
[Gateway and subscription request paths](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/src/provider.c#L422-L456)
[Fallback semantics](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/snajpagent.1#L3412-L3465)
[Daybreak preference in Codex](https://github.com/openai/codex/blob/8703d32bd0ea5cf26768859a3dd476df906ba053/codex-rs/app-server-protocol/src/protocol/v2/thread.rs#L130-L135)

The Codex creation work in [the Daybreak initiative](../2026-12-11-daybreak-new-session/plan.md)
already exercises the standard-model preference. Keep snajpagent fallback
independent of the deprecated Daybreak aliases. Reuse shared portal
presentation and contracts where available after the companion change lands.
snajpagent applies the flag at its own native provider boundary.

### Exact idle selection of the primary provider, model and effort

**Native contract.** At `5416977d` the optional SV/1 `select_primary`
operation changes the three next-turn defaults in the existing conversation
in one journal event. A confirmed identical selection is also a valid result.
The ordinary native owner supports this operation. Managed launch still
fixes the selection.

At native `9a88bb9babba15f2af9715e324c8f60e9f860a41` a bound operator can
select all three values with one unsaved `/model` command. It accepts an
uncached model, can switch an active turn's next response and returns command
dispatch status with a watermark. The strict `model_selection_changed` event
contains the old and new triples. An idle comparison and request-specific
acknowledgement must come from the owner. [Native selection](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/app.c#L2490) · [Journal reducer](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/store.c#L1966)

**Observation and authority.** Publish an opaque `settings_revision` with
the current primary tuple in passive state from a supporting owner. Bind it
to the native session and live instance. Use the existing committed sequence
for journal changes and an owner-local, monotonically increasing generation
for the active config and catalog. Increment the generation on adoption,
including same-value reloads and catalog replacements without a journal event.
Publish the new revision even at the same sequence. Reading alone leaves the
generation unchanged. A tuple or digest of current values cannot detect a change
away and back. Unrelated commits can conservatively expire the expectation.

The managed host authorizes the target worker and its profile configuration.
The native engine validates the exact provider, ordinary model ID and explicit
effort against its current approved inputs. Use exact model/effort entries in
trusted configuration or the provider's source-bound catalog and applicable
configured effort rules. Match the catalog provider, base URL and protocol
before using its model row. A generic effort fallback from model listing, a
stale cache, a model name alone or an unsupported effort is insufficient.
Apply the current context-choice validation to that exact target. Return an
unavailable or invalid-target result when the evidence is missing. Keep these
checks local to the loaded inputs. Passive reads and selection issue no
discovery or generation requests. The portal still needs to intersect this
with its authorized worker/catalog scope before exposing the action.
[Native model and capacity rules](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/model_cache.c#L647)

**Admission and result**

1. Accept `type=select_primary`, bound controller `generation`, 32-hex `id`,
   exact `session` and `instance`, `expected_settings_revision` and literal
   `provider`, `model`, `effort` strings.
   Keep the schema closed and the native value bounds. The operation has no
   command grammar, context change, INI save, fallback change, credential field
   or request to run work. Authenticate the native endpoint as for exact turn
   controls. Look up an existing ID before testing mutable state. A duplicate
   matches operation kind, owner, original revision and all three requested
   values. Conflicting reuse fails. The generation authorizes a fresh effect.
2. At engine consumption, resolve current inputs and check the expectation
   after any adopted reload. In the same serialized step, verify the live lease
   and idle state through append or no-op. Refuse an active/retained turn,
   pending admitted input, work ready to run or a conflicting queued/in-flight
   control or reload. Leave a paused queue and drafts intact. Neither browser
   observation nor presentation-thread validation can perform this final check.
3. If changed, commit exactly one ordinary `model_selection_changed` on the
   persisted worker. Publish its typed result after durable admission and
   before depending on renderer success. An already matching tuple must pass
   all the same checks and yields an explicit no-op, with zero selection events.
   A terminal success binds the original request, previous expectation, exact
   applied tuple, resulting revision and verified boundary. A change includes
   the selection event and its sequence. A no-op names the verified state
   boundary. Use an operation-specific result on the existing receipt channel.
   Preserve pending, definite rejection and uncertain-write outcomes distinctly.
4. On disconnect, passively look up the ID on that same session and instance.
   Repeated reads return the original result, including after a later selection.
   Portal recovery can use that proof if it saved it before owner loss. After
   owner death the strict journal proves the resulting settings. Its selection
   event carries no request ID and the live receipt table is gone. A matching
   tuple, sequence, new lease or report
   cannot attribute the original intent. Retain the issued request as
   `recovery_required` until independent exact proof is available. Never resend
   it to a new owner. Ordinary resume without overrides restores the
   journal selection with a fresh instance. A removed provider fails
   visibly. The private managed New entry creates a fresh session only.

**Independent native release on `5416977d` / `a289029d`.** An operator
attaches to a running agent, chooses a second configured profile for the
next turn and hands control back to an SV/1 editor on the same journal.
Today both edits are refused on a fixed owner even with `select_primary`
in hello. Keep the paired gateway launcher and ordinary owners unchanged.

* In `src/app.c:snag_app_managed_new_main` accept exactly one optional
  trailing `--allow-primary-selection` after the committed initial digest.
  Carry that bit through `managed_new` to `run_owner` and `src/ui.{c,h}`.
  Keep the original FD 3 handshake, digest, automatic maintenance off,
  first Submit hold and reload checks. Keep `managed_gateway_config`
  unchanged for the old argv. Use one opt-in throughout the stages below.
  From startup through reconnect emit exactly one inner state marker,
  `managed_new_select_v1: 1` for the opt-in or `managed_new_off_v1: 1`
  for the original launch.
  The new marker attests the same constraints with selection enabled after
  bootstrap. Old launchers keep their exact argv and marker. Old binaries
  refuse the extra argument and old Go admission requires the original
  marker. No new request, config grammar, receipt or journal version.
* Accept only a single direct, unsaved `/model PROVIDER/MODEL/EFFORT`
  from the attached editor or the existing typed `select_primary`.
  Use the observed terminal Submit and its `input_terminal_attachment`
  in `submit_idle` before the unconditional interrupt clear. Reuse the
  command parser and `snag_model_split_selector`. Preserve list and
  ordinary command behavior. Keep the general managed mutation guards
  closed to relayed commands, chains, tools, cache indices, save, context
  suffixes and inferred values. Selection must neither start work nor
  clear cancellation deferral, drafts, paused queues or Stop holds.
* Share the owner-side validation and single append/no-op in
  `select_primary`. Hold `snag_ui_view_admission_acquire` for the
  originating generation through that decision. Classic bind, release,
  detach and suspend currently store `session_attachment` outside
  `view_admission`. Serialize those publications with the same mutex,
  including replacement. Release before feedback or UI waits. Preserve
  SV/1 identity, CAS, receipt and uncertain-write handling. Require first
  input consumed, `primary_selection_idle`, no uncertain write and
  current context capacity. Keep active, nested and stale input out.
* Call `snag_model_primary_allowed(NULL, …)` for the opted-in menu.
  This admits the exact configured primary and literal
  `[model-limit PROVIDER/MODEL]` rows with explicit `reasoning_efforts`.
  Exclude aliases, wildcard-only matches and ambiguous selectors.
  Check the loaded credential snapshot with `snag_auth_config_check`
  and use the actual loaded capacity inputs separately. No catalog fetch,
  login, account policy, model-name convention or implicit fallback.
  The launcher chooses every authorized row. Controller possession
  identifies the writer's input source and supplies no separate user role.

**First cut includes protected continuity.** Start with two retained
API-key profiles, counting and fallback off. Refuse an unsupported
target before commit. Both keys are already enumerated on every request.
SV/1 calls `snag_session_commit` directly, bypassing the eligibility guard
in `commit_event_with_request`. At successful append on either path
preserve an already armed `direct_history` and its covered-pair digest
only across this checked idle change. Bind the new tuple and committed W
before publishing state. An unchanged selection or clean refusal leaves
the proof intact. Uncertain append, any reload attempt or a broken chain
permanently disarms the suffix and clears the live tail. A later selection
cannot rearm it. Preserve the old proved ranges and original request IDs.

In `src/app.c:direct_protection_sources` check the actual selected
configuration record, retained sources and complete capture on each
request. Verify the entire actual context as today. In
`src/history_helper.c:protected_initial_event` change **only repeated
paging**. After a proved close accept checkpoint upkeep and strict
`model_selection_changed` records. Carry one effective tuple across
progress cuts, matching every old→new transition from the preceding
selection. Require the next input, turn and primary response to agree.
A selection-only suffix is a closed cut. Return the same rows at new W,
including multiple edits with no intervening input. Keep exact ancestor
cuts, pair index, range and source checks, v2/v3 adjacent receipts and
wire unchanged. Older helpers hold on the selection. No backfill or new
format. Reuse 32 MiB staging, 4 MiB scan and five seconds per step with
constant extra cursor state. No rescan per edit.

**Files and proof.** Sequence one native change after 2's re-entry and
0's `direct_tail` edits to the same writer and UI. Include
`src/app_internal.h` and `design/history-helper.md` with the files above. Reuse
`tests/test_history_helper.py`'s managed PTY, spare profile and loopback
transport, plus `tests/test_session_view.py`'s selection controls. Include
`design/session-view.md`, the affected `snajpagent.1` reference and
Unreleased. On one live PID, instance and journal, transfer the sole
controller between CLI and SV/1, switch A→B→A, verify each actual next
request and credential source, one event per change, stale revision,
same-ID lookup after a lost reply and unchanged INI. Exercise both launch
forms, initial hold, busy, detach before admission, no-op, cache-only and
aliased targets, missing credentials, same-digest reload and append
uncertainty. Page immediately after each selection and answer, cold and
warm, including Older at the original cut. Mask both keys in both
directions. Break one transition and require a hold through return to A.
Count zero provider calls for selection. Use focused VM-enabled
cases and a VM-off build before review, then the fixture suite. No
installed opt-in or claim of managed restart recovery.

**First private Go consumer.** Against the proposed native change on
`1b849a83`, release just two Linux packages under
`portal/internal/snajpruntime` on dev-workspace `eac8827c`. Freeze the
spellings with the native commit before pairing.

* In `sessionview/state_linux.go` add `State.ManagedNewSelectV1` beside
  `ManagedNewOffV1`. Accept neither for ordinary owners. Require integer
  1 for a present marker, reject both, and freeze the pair on the first
  state through every later observation, even at equal W. For the new
  marker require `select_primary`, the complete tuple and
  `settings_revision`. Keep the auth-directory observation independent.
* In `ownerlaunch/launch_linux.go` add a zero-default
  `Request.AllowPrimarySelection` valid only on the already validated
  fresh committed managed launch. Append the single trailing option.
  In both existing one-second `verifyManagedNewPolicy` observations,
  attached and detached, require exactly the requested marker on the
  same attested writer. Preserve SA/5, EOF and uncertainty handling.
  Never retry without the option. Extend both `managed_new_linux_test.go`
  suites in normal and race runs with exact argv, ordinary and old managed
  controls, invalid combinations, both/missing/malformed markers, flips
  within a connection and across detach, and the original non-root
  cgroup, executable and writer checks. No extra probes or installed caller.

**What authorizes the menu.** `supervisor/workers_linux.go` freezes
the exact INI under the request ID. `ConfigDigest` covers those bytes,
`ManagedNewV1` commits the initial operation ID and wire hash, and
`LeadStageRef` hashes the staged host and worker request. None records
the extra argument. `Owner` identifies the process and native incarnation.
`OpenSnajpagentReadyLead` proves original r3 custody and input, permitting
an empty legacy commitment. Neither it nor the supervisor's live
`managedReady` witness attests a selectable menu. Require a positive
matching commitment, original stage, frozen config and independent launch
authorization for this mode. Keep current host, supervisor, worker Inspect
and exact `ConnectView` checks as in the
[private operation](#private-managed-provider-operation-for-the-original-ready-lead).

For the disposable pair use one private fixture input to render two
explicit loopback API-key profiles and literal model/effort rows, counting
and fallback off. `providerconfig.Prepare` renders one gateway and one
subscription profile and cannot supply this fixture. Bind the admitted
public choices and exact provider, endpoint digest, protocol and loaded
rows to those frozen bytes, executable, auth directory and original owner.
Derive both catalog and authority revisions from their respective complete
inputs. Bind the observed settings revision separately. Authorize the
whole terminal menu at launch. Withdrawing Web Change cannot revoke an
attached operator's native menu. Keep the four Web grants independent.
No inference from hello, the marker, live names or browser input.

**Real managed pair after both releases.** On `0276c97a` (the dispatch
successor of `eac8827c`) use `primaryselection/operation_linux.go` and
its Linux tests with the exact native build and disposable codex-web
`93424543` override. In both lock phases require the private `Live`
opener to match the launch witness above and recompute `LeadStageRef`.
Carry whether that verified request is managed on `connected`. In
`catalog` and `recover` check the existing first state on that socket.
Require the select marker for the managed pair, neither for the ordinary
PTY control. Recovery bypasses Catalog. Check before native lookup without
requiring current choices or Change. Neither a commitment alone nor
`AdmitDispatch` grants opt-in. Preserve saved terminal reads without a
live owner or current menu.

Launch through the real Go PTY path. Consume the committed first Submit
on A and prove its receipt and closed answer. Use the actual stage digest
and worker identity, marking host, Ready and grant inputs supplied by the
fixture. Exercise all four shared handler methods, durable issue,
same-grant EX→SH re-entry with runtime EX and the retained controller
through Pending and Await. Change A→B via SV/1, release control, return
B→A through attached CLI on that same writer. Use native test inputs
for the next turns. Check actual routing, masked pages at each cut and
the current tuple and revision after each change. Keep the
original New, INI and Ready evidence immutable. Exercise stale CAS,
withdrawal at re-entry, wrong mode, pre-admission detach and lost reply.
Reopen the store and recover B by original passive receipt even after A
returns, without control, Change or redispatch. Count zero provider calls
for selection. The ordinary PTY and synthetic peer controls alone qualify
neither this managed path nor HTTP publication.

**Keep installed admission closed.** `snajpagent_initial_input_linux.go`
requires off for first issue and issued lookup. Preserve both gates.
Only first issue compares bootstrap settings. At `f96dc280` protected
history takes its Send selection from creation. The frontier requires
`codex-lb` and `snajpagentDirectIdle` requires off through final admission.
Even a terminal provider record blocks fresh Web writes workspace-wide
in `snajpagent_writer_claim_linux.go`. Preserve that hold until reciprocal
ID exclusion is qualified. Never clear receipts to make the pair pass.

**First private selected Send, after the corrected real pair.** One native
commit on the corrected, reviewed plain-subscription series after fixture cleanup.
As on `0c6452fe`, binding excludes CLI replacement and W catches A→B→A.
Catalog adoption changes the revision at equal W. Uncertain selection can
leave both unchanged while ordinary direct admission still accepts input.

* In `src/app.c` and `src/ui.{c,h}`, offer supervised clients one optional
  SV/1 state field `protected_direct_revision`, identical to that state's
  `settings_revision` (64 lowercase hex digits). Offer it only at a covered
  idle cut on the original selectable two-key owner. Refresh through the engine
  state join on arming or loss even at cached `view_state_seq`, including
  after tail revocation. Notify outside admission. No new counter or probe.
* In `src/session_view.c` allow that same field only on `submit_direct`.
  Malformed values give `error` without a new receipt. Include presence and
  value in scoped `expected` through Pending and settlement. Exact duplicates
  (including generation) return the saved result before live checks, even
  passively. Adding, dropping or changing the guard conflicts. Old servers
  omit the offer and reject extra fields. Require the offer and existing
  capability for guarded use. Never retry unguarded. Omission preserves
  ordinary requests and receipts, including after cancellation.
* In `commit_event_with_request` under the existing generation lease through
  append, retain idle and W checks and require fresh revision equality,
  `submit_origin`, armed nonzero coverage of every turn and no ineligibility
  or uncertain selection. Share the offer predicate. Pass `next_provider(app)`
  to the retained-source check here and the actual `turn_provider` at
  generation. Keep the store's post-upkeep W comparison. A failed guard
  gives scoped rejection before input. Uncertain input stays unknown.
  Neither live tail nor input commit proves the answer. Keep actual request,
  capture, projection and durable close checks. Selection preserves a covered
  prefix. No rearming across a gap or any reload attempt.
* Extend `tests/test_history_helper.py`'s real selection, cache replacement
  via `/model list`, RLIMIT fault and broken-suffix cases. Prove withdrawal
  with identical W and revision, stale versus fresh at equal W, and exact
  passive replay after switching back. Keep the PTY and initial Submit.
  Reuse `tests/test_session_view.py` for malformed, conflicting and legacy
  shapes. Check VM on and off. Update `design/session-view.md`, the manual
  and Unreleased. Leave relay, storage, pager and mixed mode unchanged.
* **Independent Go consumer, one commit.** Start on private dev-workspace
  `db59849c` (includes `95556262` and the New replay). The two packages
  can use scripted SV/1 now. In `snajpruntime/sessionview/state_linux.go`
  expose `State.ProtectedDirectRevision` from this observation only.
  Absence clears it even at identical W and revision. If present require
  idle, nonzero W, `managed_new_select_v1` and exact equality to the
  validated native `settings_revision`. Null, empty, duplicate, mistyped,
  malformed or contradictory offers are `ErrProtocol`. Never infer one from
  settings, the shared revision or a previous push.
* In both packages' `direct_linux.go` extend `NewDirectRequest` and
  `inputadapter.BindDirect` with zero or one final revision argument.
  Zero preserves legacy frames. One requires 64 lowercase hex digits,
  including on recovery. Keep it by value in comparable `DirectRequest`,
  outside W. Only guarded `SubmitDirect` checks the same client's observed
  offer and W under the existing operation lock before writing. Retain
  capabilities, lease and pending checks. The guarded caller takes the
  first push once via bounded `NextState` on a fresh `ConnectView` before
  control. Replies can overtake it. No extra RPC, wait for a refresh or
  unguarded retry. Missing offer means no submission frame.
* Send the field at top level. In `matchesDirectExpectation` require
  exactly five keys for legacy and six with the matching guard otherwise.
  Check presence and value in `ScopedFor`, immediate and buffered results,
  `AwaitDirectReceipt` and `LookupDirectReceipt`. Neither wait nor lookup
  requires a current offer. Keep the original generation, W and text hash.
  Lookup sends only `receipt` and ID. Only its bare Unknown is an unscoped
  miss. Preserve `DispatchClient`, `AwaitClient` and `LookupClient` authority
  rechecks, strongest saved evidence and uncertainty after possible issue.
  Keep local non-entry distinct from an error or bad echo after writing.
* Run both packages normally and under race with `-mod=readonly` at `438dea11`.
  Extend `managed_new_linux_test.go` and both direct test files using the
  existing socket peers. Cover same-W replacement and withdrawal, old
  owners, missing capability, unchanged legacy, immediate refusal, Pending
  then buffered commit (`input_received` at `W.seq+1`, draft intact),
  rejection and scoped Unknown. Cross, omit, inject and duplicate guards
  in replies. Reject a mismatched saved witness before I/O. Lose authority
  or the reply, then use one passive lookup on the original owner. No control,
  resend, polling or new history work. Document in `inputadapter/README.md`.
* **Separate pairing once native is pinned.** Copy the retained step 4
  overlay with temporary `93424543`, the new executable and matching reader.
  Use the original A Submit and one successful Change to B. Pin B with
  `PinJournalWithState`, check the B offer and set the loopback fixture's
  expected credential to B. Exercise the real Go adapter through Pending
  and Await. Require one B input and request and four masked rows. After
  CLI return to A recover that exact receipt passively with no new input.
  Host and grants remain fixtures. Web issuance remains unproved.
* **Later Web join, once after 5's HTTP correction.** The private caller
  `snajpagentDirectDelivery.bind` in `web/snajpagent_direct_linux.go`
  constructs both expectations. Supply the same frozen guard to each.
  Keep the provisioned opener and off-mode caller intact in the Go unit.
  In private Web history/frontier and direct/live, join protected Newest
  at W to that pin's idle select state and the frozen two-key launch
  under current Send authority. Bind choice, source, tuple, revision
  and menu/authority revisions into a distinct frontier MAC alongside
  existing inputs. Recompute before control and compare at the three
  existing admissions. Preserve final read after action through frame.
  Missing guard or action leaves permitted rows only. No downgrade,
  new probe, Change lookup or history rescan. Keep indexed v2 exclusions.
  Save the guard in versioned direct intent detail for exact read-only
  receipt recovery before fresh checks, even after switch or Send withdrawal.
* Extend managed PTY and Go direct tests. Force both CLI race orders,
  stale return to A, same-W cache and append fault, reload and source
  loss with zero input or provider effect. Prove one B input, actual B
  routing, four masked rows warm and cold, lost reply and passive recovery
  without redispatch. Stop coverage on projection loss. Keep New, gateway,
  subscription and installed paths unchanged.
* **Mixed repeat Send.** After structured continuity and the single
  fallback are covered, extend the same `protected_direct_available`
  predicate to the original selectable mixed owner. At offer and again
  under the append lease require intact mixed capture, the next primary’s
  retained sources and the original nonempty account in the attached
  `codex` snapshot. Keep same-account renewal and all acquisition and use
  checks. No disk or network probe, live prompt, reply preview or
  `direct_tail`. Only an acknowledged protected pair and matching close
  advance coverage. A successful fallback counts once. After CLI selection
  or fallback, bind Newest at current W to the authorized selected primary
  and its current `protected_direct_revision`, even when another provider
  served the last answer.
* Derive guarded use from the frozen selectable launch. Require the exact
  select marker and matching offer on both pin and submitting client.
  Missing, stale or off-mode state permits no fresh Send or unguarded
  retry. Keep ordinary omission and passive lookup by saved expectation
  unchanged. Extend the existing mixed rotation case through guarded Send
  after CLI selection and after fallback, account loss before append,
  and lost-reply recovery without a current offer.

Before installed New, require a qualified app/native pair and an explicit
launch decision reproducible from the original authorized package, stage
and menu through cold admission. Existing managed New and gateway markers
and their locked `438dea11` composer do not qualify it. Keep pins, supervisor,
Web, legacy holders and stored formats unchanged. On mismatch hold and
retain original evidence. No conversion or relaunch. The inert Linux IRC
receiver is disjoint. Sequence later startup/PTY edits separately and do
not combine private options in this proof.

**Subscription and fallback on the same option.** Follow the static proof
with the [live source and fallback proof](#protected-paging-across-repeated-direct-turns).
Then admit an explicit enrolled subscription primary and one optional
frozen, fully specified fallback under the existing config digest.
Keep `/fallback` edits held. The caller authorizes the exact menu and
consent. Keep the two endpoint and credential paths separate. Direct
subscription selection sends an ordinary request. Only an eligible
failure on the other primary may use the advertised program on its
distinct subscription fallback. No extra switch, owner or account flow.

**Serving evidence.** The [gateway checkpoint](feasibility-provider.md)
covers the ordinary API-key `/v1` route. [Results](state.md#results)
record live Daybreak acceptance after one synthetic availability failure
on ordinary `gpt-6-luna` at low effort. The retired fixture returned the
expected answer without a credential mismatch. It supplied no treatment
attestation. The final integrated account, entitlement, path and protected
history remain unverified. Decode the existing scoped `fallback_daybreak`
observation separately in Go. Bind it to the actual responding turn,
response and owner. Lost observations stay unknown.
[Native Daybreak observation](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/design/session-view.md#L118)

### Private managed provider operation for the original ready lead

**Installed binding, 1.** The installed Codex catalog gives provider
identities and endpoints. New checks one model. Neither supplies the
finite authorized menu. In `nix/snajpagent-runtime-host.nix` and
`cmd/workspace-portal/snajpagent_new_linux.go` admit one optional set of
literal profile/model/effort rows in the paired declaration. Preserve
absent/off bytes, strict decoding and complete value comparison on reopen.
Resolve the declared gateway and `openai` through `ReadCatalog`.
In selectable `providerconfig.Prepare` render the gateway first, then
`codex` for mixed launches, counting off, exact model limits and only
the authorized fallback and consent. Include the admitted initial tuple.
Keep only host mapping facts missing from native rows in a canonical INI
comment. New and worker admission must reproduce the accepted
`ConfigDigest` from current authority before issue.

* Carry `AllowPrimarySelection` on the existing staged `WorkerRequest`
  (omit false), only for a committed fresh lead with that rendering.
  Bind it through continuation, `LeadStageRef`, supervisor launch and
  the exact expected first-state marker at issue and lookup. Factor
  `supervisor/workers_linux.go`'s launch projection for `Live`. Rejoin
  the original Ready worker by Inspect, which checks its binding and
  environment digest. Use the same executable, paths, workspace auth
  directory, commitment and cgroup. Keep raw environment in the supervisor.
  Reopen `config-<workerID>.ini` with `readWorkerConfig`, recover only
  the canonical rendering and require exact byte and digest equality.
* Build `SelectionLaunch.Initial` from the receipt and its full static
  `Catalog` from those bytes and owner. Derive stable revisions over the
  authorized mapping and complete loaded menu, including exact endpoint
  digest, protocol, models and efforts. Validate the static menu without
  inventing a launch settings revision. For fresh work rederive and
  compare the whole authorized projection. Bind only the actual peer's
  state revision and map its selected primary uniquely through that menu
  for provider state and Send, including CLI switchback and fallback
  return. The offer and marker alone grant nothing.
* At `64ed3292`'s scoped entry use the history grant's original Ready
  custody from landing. Bind its pointer and order, exact method,
  operation, identity and independently admitted lifetime in a request-local
  slot. Bind Verify, POST MutationLock and
  `Operations.WorkerProvider` to that same request. Let the v2 client's
  `Admit` own producer locks and reuse the grant through Change re-entry.
  After producer release recheck the original authority under the
  publisher's fresh locks through flush. Terminal operation reads need
  only retained read authority. Unresolved lookup uses the original
  launch menu without calling the current Catalog.

**Private Go composition.** At dev-workspace `fa37e567` the typed native
client and `primaryselection.Client` implement the four shared operations
for one original ready lead. Keep installed access disabled. Codex derives
its result from the current fork operation and binding and can report a
superseded or unavailable result after another switch. Managed selection
retains the original request and terminal evidence together.
[Shared contract](https://github.com/aither64/codex-web/blob/31c0fd9a/conversation/backend/worker_provider.go) · [Codex operation lookup](https://github.com/aither64/dev-workspace/blob/7c9ebf18/portal/internal/web/worker_provider.go#L223-L263) · [Typed native client](https://github.com/aither64/dev-workspace/blob/7c9ebf18/portal/internal/snajpruntime/sessionview/select_primary_linux.go)

**Durable owner.** A Linux package at `portal/internal/snajpruntime/primaryselection`
owns one schema-1 record per browser UUID, at
`userstate.WorkspaceDirectory(root, "snajpagent-provider-operations", workspace)/<uuid>.json`.
Use the registered canonical workspace and validated UUID. A single record
holds the issued intent and its subsequent result. Codex provider schemas
1–4, Ruby's fork executor, the native journal and the New receipt keep their
existing readers and writers. An older portal has no managed provider capability.
On return to a supporting portal reopen the same record. Unknown versions,
malformed records and unproved storage hold the ID. An authorized exact miss
can return `operation_not_found` on lookup. Reading a miss creates nothing.

- At first issue, freeze the exact shared `Requested`, including field
  presence and browser CAS. Record the workspace/slug, epoch, receipt digest,
  root/session and lead incarnations, binding revision, selected closure, host
  request/digest and boot/invocation/cgroup/MainPID, supervisor and worker
  witnesses, and full native owner. Retain the authority/catalog revision,
  approved host-to-native mapping and public choices needed to project the
  result after a catalog change. Save the observed tuple, native settings
  revision, resolved literal triple and distinct native request ID.
- At resolution, match the typed receipt to that owner, ID, native expectation
  and triple. For committed selection save `changed`, event/sequence, resulting
  revision, applied triple and complete `(seq,end,sha256)` boundary. Derive and
  save the shared applied-state snapshot using the resulting native revision
  and original mapping. For an exact rejection save the attributed disposition
  and an allowlisted reason. Store references or digests for private sources.

For paired Change take transition EX then the original slug's runtime EX
through first publication and that admission's `Release`. Borrow the
transition for the reciprocal preflight. Use the same narrower order for
the winner's separate dispatch admission below and passive checkpointing,
transition SH then original runtime EX. Never convert or nest locks.
Recheck registration, package generation, caller grant, lifecycle/Stop
holds and original scope after waiting. Follow the
private Stop store's bounded strict read, UID/mode, atomic publication and
file/directory sync rules. First publication is no-replace across processes,
including callers holding different slug locks. Updates compare the exact
previous record under its original slug lock. On collision reread under
admission. A changed intent or scope gets a conflict on change. Lookup
reveals evidence only within its authorized original scope. Reconcile an
uncertain save on disk before reporting its result. Preserve terminal records
across later selections. [Runtime locks](https://github.com/aither64/dev-workspace/blob/7c9ebf18/portal/internal/session/authority.go#L62-L94) · [Private publication precedent](https://github.com/aither64/dev-workspace/blob/7c9ebf18/portal/internal/snajpruntime/stop/store_linux.go)

**Read and admission.** Authorize the retained target before opening its
operation file. Compare an existing UUID and exact browser intent before
fresh CAS or catalog validation. Authorized reads of saved terminal evidence
need historical scope and current read permission, even if the native owner
has since died. Fresh state, models, first issue and native receipt lookup
require the respective current grant and an independently proved original
live owner. Consume the shared ready-reader result for the active schema-8
lead, ready r3 binding and original `InputProved` issuance. Use
`Inspect`, `ObserveReady` and worker `Inspect` as in `leadattach` to match
the original running invocation, supervisor and ready worker with no
replacement. The callback in the private fixture supplies this admission.
[Ready-lead reader design](#shared-receipt-and-ready-lead-readers) · [Live custody checks](https://github.com/aither64/dev-workspace/blob/7c9ebf18/portal/internal/snajpruntime/leadattach/attach_linux.go#L102-L135)

Open the selected lead's private `view.sock` with `DialWithPeer` for the
exact session/instance. Verify the actual socket UID/PID, process start,
boot, admitted executable inode, native writer lock and exact cgroup.
Keep that client through `NextState` and first issue or passive lookup.
Recheck the process/writer/cgroup at use. A prior `ObserveState` closes its
socket and cannot attest a new connection. Require `observe`, `select_primary`,
`control` for issue and `receipts` for recovery before accepting a new operation.
[Socket identity](https://github.com/aither64/dev-workspace/blob/7c9ebf18/portal/internal/snajpruntime/ownerlaunch/readiness_linux.go#L32-L81) · [Cgroup and executable checks](https://github.com/aither64/dev-workspace/blob/7c9ebf18/portal/internal/snajpruntime/ownerlaunch/terminal_linux.go#L35-L76)

`ReadWorkerProvider` returns the observed primary and an opaque CAS over
original scope/owner, binding, native settings revision and the admitted
profile/catalog revision. The explicit-only fixture carries `Inherited=false`
and an empty default in process. `WorkerProviderModels` restricts the requested
host provider to the intersection of its authorized profile and the native
owner's loaded rows for the exact provider, endpoint, protocol, model and
explicit efforts. Use a revisioned witness of that intersection bound to
the observed owner/settings revision. Fill each omitted value from the
observed tuple. A preserved value must still be valid for the target pair.
An unsupported explicit pair or inheritance request is `invalid_target`,
a changed CAS is `stale_revision`, and missing authority is
`provider_unavailable`. Revalidate that witness at issue under the caller's
admission. Native idle, lease and loaded-input checks serialize selection
against concurrent CLI changes and reloads. Reads perform no discovery,
login, config write or provider call.

**Issue and recovery.** Publish the complete `issued` record durably before
the first controller frame. Only its first successful publisher can call
`AcquireController` and `SelectPrimary` once, on that attested client.
A crash after sync but before reserve has the same recovery rule as a lost
reply. Release the connection and bounded locks on exit.

| Evidence for the original UUID | Shared operation result |
| --- | --- |
| Typed Pending on first dispatch | Queued only. Keep the controller and call `AwaitSelectPrimaryReceipt` once on that connection. |
| Exact Pending from passive original receipt lookup | `running` without `Applied`. No controller or Await. |
| Stored exact committed proof, including a verified no-op with zero event sequence and unchanged native revision | `completed` with the saved `Applied`. A later tuple, changed catalog or new owner cannot replace that historical snapshot. |
| Stored exact typed rejection, or separately recorded local failure proving the selection call was never entered | `failed` with a stable reason distinguishing the two and no `Applied`. |
| Issued with lost/malformed reply, bare miss, attributed unknown, an ID-only protocol error, or original owner unavailable | `recovery_required`, without `Applied`. Retain the issue. For unresolved evidence, a bounded reconciliation may call only `LookupSelectPrimaryReceipt` on a freshly attested connection to the exact original live owner. |

Both a repeated change and an operation lookup return the saved request and
result. Recovery never reserves a controller or sends the selection again.
If terminal publication is uncertain, return unavailable or unresolved until
the saved proof is durable. A matching journal event or current tuple has no
browser/native request identity. Owner replacement supplies neither a lookup
target nor completion. [Receipt validation](https://github.com/aither64/dev-workspace/blob/7c9ebf18/portal/internal/snajpruntime/sessionview/select_primary_linux.go#L173)

**Private controls.** Reuse the attested-peer, `primaryselection` and
`sessionview` tests. From `portal/` the focused selection is
`go test -mod=readonly ./internal/snajpruntime/{primaryselection,ownerlaunch,sessionview} -run 'Test(ManagedPrimary|ConnectView|SelectPrimary)'`.
Use real temporary records, two callers and a reopened store. Count exactly
one selection for an identical concurrent change. Check explicit and omitted
values, source mismatch, stale CAS, no-op, refused versus unknown, changed
intent reusing an ID, a same-UID socket swap, crash on each side of issue
and terminal publication, and owner loss before/after saved proof. Expect
zero selection frames on replay and zero controller frames for passive lookup.
Include an older owner without the capability, an unknown record version,
and a historical UUID read after a later selection. Compare the ordinary
provider-state files before and after the fixture.

**First shared release.** The handler at codex-web `438dea11` through
`c13ff0a5` and `5652fca5` rejects the empty default already emitted by
`primaryselection`. After the Goal GET review window, 1 can update
`conversation/backend/worker_provider.go` comments, `conversation/worker_provider{,_test}.go`
and `docs/reference.md` together. In state and Applied,
`defaultProviderId:""` means explicit-only. Require `inherited:false` and
valid nonblank provider, model and effort. For this completed result require
the requested explicit provider and each supplied setting. The adapter proves
omitted values against the frozen source. Keep exact UUID and Requested
checks, same-revision no-op, null/blank rejection and duplicate-before-CAS.
Keep nonempty defaults, unknown settings, unavailable choices, inheritance,
failure after a committed destination and ordinary Codex fork behavior intact.
No new wire fields, methods, routes, migration or asset change.

Exercise both resolver forms in focused `WorkerProvider` handler tests.
Keep 403/501, 202/200, origin, bounded body, cancellation and mutation fences.
Reject malformed state and contradictory success. Pair `93424543`
privately with `fa37e567` (1's `9d7347fe` and review correction) in
`primaryselection/operation_linux_test.go` through `conversation.NewBackendHandler`.
Use the real client, temporary store and attested peer for all four methods.
Resolve trusted identity and grant `WorkerProvider` per method and operation.
Test a literal gateway tuple, a distinct fixture profile, invalid inheritance,
omission versus explicit changes, stale CLI A→B→A, lost reply and cold
historical lookup after a later selection. Allow operation GET alone with
current original-scope read permission after write withdrawal. Crossed
identity or loss through publication yields no result. Count one change,
zero effects on replay and no control on lookup. Run focused normal and
race cases before review. Keep dependency overrides private until a compatible pin.

**Private HTTP publication.** Hold unmounted `64ed3292` on `fa37e567`
for the [local HTTP correction under protected history](#first-protected-new-page-for-the-original-lead).
Keep the provider delta in `portal/internal/web/snajpagent_provider_linux{,_test}.go`
with disposable `93424543` and controlled producers. In `TestManagedPrimarySharedProviderPublicationGap`
withdrawal immediately after the real client's read still yielded 200
with provider details. At `conversation/handler.go:194–233,1295–1299`
Verify precedes dispatch, JSON writes straight to the supplied writer
and Release follows the write. Keep the shared handler, ordinary Codex,
pins, routes and installed permissions unchanged.

1. Admit only the original authenticated lead and exact `worker-provider`
   GET/POST, `worker-provider/models` GET and `worker-provider/operation`
   GET. Freeze trusted Identity, receipt scope, audience and the original
   method grant before waiting.
   History permission alone grants none. Require one matching scope,
   canonical host/path and history ingress for GET. Use the existing
   HTTP/1.0–1.1 history transport, including its diagnostics wrapper.
   Apply the private refusal rule from entry, including bad scope,
   failed `freeze` and oversize. Reject Expect before any body read.
   Require a single exact Origin and positive fixed length for POST.
   After freeze reuse Send's bounded body read under `work`, without its
   frontier. Keep decoding, queries and statuses in `NewBackendHandler`.
   No ordinary fallback.
2. Run it once on a request-local writer that stages headers, status
   and bounded JSON privately. Inject the exact access grant, resolver
   and final read admission in this fixture. No new grant registry.
   Use one outer request budget of at most 30 seconds from ingress.
   Bind Verify, POST MutationLock and client admission to the same
   target and access. Link cancellation to shutdown and the specific
   grant lifetime. Recheck synchronously after waits and at effects.
   Keep the producer's existing transition then runtime order above,
   including reciprocal preflight for fresh Change. Use only a finite
   admitted catalog. Bound aggregate display names and descriptions
   before encoding since the encoder allocates before Write.
   No discovery, SQL across native I/O or publication lock during
   production. Let the client close its peer and release admission,
   then let shared Unlock, Release and child cancellation finish.
   Publish only after normal return,
   using the still-live outer request. Require one complete JSON reply
   within 512 KiB, including errors. Discard overflow or encoding failure.
3. For publication alone take fresh transition SH then existing original
   runtime SH with the Send 200 ms wait budget. Recheck named locks,
   registration, package, lifecycle, sensitivity and identical retained
   binding, both incarnations, receipt and deletion epoch. Take the
   caller's publication RLock last (fail closed on busy). Arm
   `boundWrite` for at most five seconds within the outer budget.
   Compare the original grant object and revision directly, including
   method, identity, audience, shutdown and cancellation immediately
   before first output. No recursive grant lookup, discovery, second
   observation or wait-capable callback under that gate. An earlier
   loss, even with regrant, discards status, headers and body. Only
   before output, drop locks and use the fixed no-store 503 under the
   still-live outer request or abort on caller cancellation or shutdown.
   Set exact Content-Length for that reply too. For admitted replies
   emit only staged status, JSON type, no-store, exact length and bytes
   under `work`. Keep all three locks through the common local flush.
   Once output starts, failure aborts and cannot fall through to
   `withhold`. Release once in reverse order even on panic. Withdrawal
   retires under publication Lock alone and waits only for admitted
   delivery. Cancel and clean up outside it. Keep the original operation
   and receipt on publication loss. Recovery stays passive.

**Pending and the original controller.** In
`snajpruntime/primaryselection/operation_linux{,_test}.go` replace the
unexposed `fc97f113` change on `df1a70fb`. Drop `PromptReturn`. At native
`76691d49`, `session_view.c:1019–1034` queues before replying Pending.
EOF can retire the generation before `ui.c:4530` or `app.c:8715` admits
the change. Keep the same attested peer, controller and action admission
through the existing Await and resolution. No handoff, second request,
background wait or shared/native change.

1. **Independent result fix, implementer1.** In `resolve` keep the
   admission check at entry. For an attributed reply save the peer-check
   outcome, then run `a.check(ctx)` on both success and failure before
   projecting any operation, including `saved.result()` and `running`.
   Loss returns a zero operation and `provider_unavailable` even with
   a live context. Preserve the issued record and `finish`'s post-save
   check. In normal and race tests use the existing `connected.check`
   callback to cancel or withdraw access during re-attestation, with
   both peer outcomes. Check zero Requested/Applied, cold passive lookup
   and no second selection. The old cancellation inside `a.Check` missed
   this interval. Retain the standalone and four-method controls.
2. **Private dispatch before control.** For fresh paired Settings Save on
   `98c29f83`, implementer5 adjusts only `primaryselection/operation_linux{,_test}.go`.
   Under transition EX then runtime EX, resolve the UUID first. Only on
   an exact miss run `Live` once in this admission under the original 30 s
   ingress budget or earlier caller deadline. Keep cancellation, the
   existing 25 s `Inspect` helper limit and both supervisor exchange
   limits. Recheck admission after the wait.
   Never borrow a prior GET. Start one shared one-second deadline immediately
   before `ConnectView`, capped by the same parent, through the initial
   `NextState` and peer recheck. The dial timeout ends at return and
   `NextState` uses `startIO(ctx, false)`. Retain that client. Preserve
   the active policy, catalog, CAS, enrollment and preflight checks.
   End EX after the no-replace winner syncs the issue.
   The retained entry now excludes competing fresh writers under the
   current reciprocal rule. Close the borrowed delivery store and release
   runtime then transition. Re-enter once through the private `Admit`
   callback with an explicit lock phase of the **same Change grant**.
   Only the still-running first publisher can dispatch. No controller
   yet. Under transition SH then runtime EX reload the exact unchanged
   nonterminal record. Compare original scope, live Origin, target,
   request and same passive peer. Reauthorize the frozen catalog witness
   against the original state and both revisions. A second `NextState`
   could wait for a change. Native admission decides the original settings
   CAS. Never rerun the directory miss against this operation's own file.
   On drift, cancellation, competing proof or uncertain save hold
   for passive recovery. A duplicate or collision may only reconcile its
   original record, with any native lookup under the narrower locks.
3. Keep these guards and the request's original grant through
   `AcquireController`, `SelectPrimary`, exact Pending, Await and durable
   result. Recheck admission after peer waits before control, selection
   and Await. Link withdrawal and shutdown to the request as above.
   `sessionview.Client.startIO(ctx, true)` caps each selection exchange
   including Await at 15 s within the 30 s from ingress or earlier caller
   deadline. No budget restart. Cancellation closes the socket and
   withholds the result. It cannot undo an admitted selection. Never
   release and reacquire across Pending. Close the peer and release
   producer locks before HTTP publication.

In `TestManagedPrimaryPairedDispatchAdmission` retain the stalled STATE
and earlier caller deadline cases with zero preflight, issue or control.
At `98c29f83` a 1.3 s `Live` alone reproduced that pre-issue 503. With
the correction require both fresh and dispatch proofs, one selection
and identical medium Applied on original-UUID lookup. Loss before issue
must still publish nothing. Refusal on re-entry leaves one issued row,
no control and passive lookup only. Keep GET and recovery unchanged.

An issued ID alone, lost reply or native miss stays `recovery_required`.
An authorized local miss is `operation_not_found` (404), never permission
to replay. Stale CAS remains 409 with no issue or rebase. Loss of
authority after possible issue withholds the POST but never
undoes selection, drops proof or authorizes another dispatch. Only the
separately granted operation GET can retrieve that result after action
withdrawal. Independent state and model grants are unchanged. Reopen by
original UUID, use saved terminal proof even after owner exit, otherwise
allow only exact original-owner passive lookup. Earlier observations
remain revisioned snapshots. A later selection cannot replace Applied
in the original receipt or be overwritten by its late arrival.

Run focused normal and race cases with the real shared handler and
`TestSnajpagentProtectedHistoryHTTPTransportPublication`'s buffered
`net.Pipe` controls. Revoke at client return and after staging, race
replacement and cancellation against a blocked flush, probe both locks,
force timeout and short write, and show zero later bytes. Stall a read
after client return. Retire its grant and finish a new caller before
releasing the first. Its old result must stay withheld. Cover all four
methods, crossed identity, malformed and oversized input/output. Then
pair the reviewed client and separate attested fixture process in a
disposable Web test overlay. For the Web-only run, map the existing
fixture into a scratch non-test file in its own package, expose its
constructor only there and forward `TestManagedPrimaryPeer` in the Web
test binary. Avoid a reverse import or second peer implementation.
Deny only Change with a live peer. Stall the terminal reply and probe
from another process. Unrelated transition SH must enter, transition EX
and same-slug runtime access must fail. Exercise re-entry loss, duplicate
UUID and cancellation. Require one selection at most, zero control on
recovery and no producer lock or peer at flush.

**Real owner proof.** Pair the same Go client, store and `93424543`
handler with an ordinary detached Linux PTY owner using
`tests/test_session_view.py:test_select_primary_applied_noop_receipt_and_cold_owner`'s
two local profiles and actual `ownerlaunch.ConnectView`. Keep injected
host, catalog and admission evidence explicit. Observe Pending with the
original controller still bound, then one committed selection, matching
event, revision, boundary and durable Applied. In a separate attempt
withhold consumption of the terminal reply until the journal append,
then disconnect. Reopen the issued record and prove completion only by
the exact same-owner passive receipt. For the opposite order use
`tests/snajpagent-fixture`'s `engine_gated` stall as a separate transport
control. Observe queued Pending and disconnect. Prove generation release
while the receipt is still Pending before allowing `engine.release`.
Require an attributed refusal and no selection event. A busy refusal
alone cannot prove detach. No sleeps or synthetic completion after EOF.
The synthetic peer proves ordering only. `app.c:8734` refuses selection
on the fixed managed owner. Neither fixture qualifies that launcher.

**Existing dialog.** After Send releases the assets, 5 can first exercise
`web/static/codex-providers.js` in `codex_providers_browser_test.cjs`, then
reuse `createSettingsPopup` in `static/app.js` and `templates/session.html`.
The protected branch currently returns before this popup. Mount it only
under its own grant and allowlist the four operations. In explicit-only mode use one Save in
`#codex-settings-dialog` for provider, model and effort through
`worker.change(providerId, settings)`, including the current provider for
settings-only edits. Omit untouched fields. Load `workerProviderModels`
only for the opened or newly chosen target. Preserve drafts and require a
supported complete tuple. No implicit first choice, catalog default, Session default,
Daybreak edit, legacy `client.settings` or confirmation by tuple equality.
Keep ordinary Codex controls, catalog traffic and feedback unchanged.

The current in-memory map loses attempts on reload and assigning historical
`applied` to `current` can undo a newer CLI selection on screen. For the
new path reuse `createDurableAttemptStore` in tab storage keyed by audience
and worker incarnations. Save and read back one UUID and exact public intent
before POST. On uncertainty keep it and use only `workerProviderOperation`
on reopen or explicit refresh, even if current state is unavailable. A miss,
denial or `recovery_required` cannot clear it or authorize a new POST.
Match UUID and request including omissions. Release a draft for correction
on definite pre-admission rejection. Show the terminal receipt
separately and refresh current state for the summary. Fence late reads and
saves by scope, client, generation, draft and target. Test reload, storage
failure, reordered replies, withdrawal and changed CLI state. No polling,
background catalog reads or action on landing.

**Settings observations.** On explicit `ReadWorkerProvider` only, add
optional `observations` to `WorkerProviderState` in the shared handler
and show it read-only in that dialog. Omission means unavailable. Keep
it out of selection CAS, saved attempts, `Applied`, models and recovery.
Use the same admitted owner, menu and live state, rechecking after waits.

* `profiles:[{providerId,state}]` uses the installed gateway's nonempty
  regular, readable key check (`key_readable|key_unavailable`) and, only
  for the declared subscription, one offline `CheckSubscriptionEnrollment`
  (`valid|absent|expired|refresh_due|unknown`). Keep authority loss fatal.
  These are local observations. No token reads by Go, remote checks,
  entitlement claims or inferred access for an already running account.
  The selected native CLI's workspace `--dotdir` is the parent of
  `snajpagentNewAuthDirectory`. Its `login codex --openai-device-auth`
  populates the same `auth` child supplied as `--auth-dir` to all workers.
  The launcher neither enrolls nor copies credentials.
* `fallback` is null for off or the frozen menu's
  `{providerId,model,reasoningEffort,daybreak}`. At `3471a8aa` use the
  gateway initial tuple and exactly two selectable profiles, gateway then
  `openai` mapped to native `codex`. Require explicit Daybreak consent for
  a fixed fallback. Keep the existing no-menu gateway path. Render only
  literal model limits in `PrepareSelectable`. Self-aliases fail native
  `provider_model_is_alias`. On reopen leave `Config.Fallback` nil as at
  creation. `LaunchMenu.Fallback` supplies it once. Never rewrite a saved
  digest or infer fallback from the current primary.
* The SV/1 primary describes the next turn. In `app.c` and `ui.c` retain
  optional live `last_completed_response:{turn_id,response_id,seq,provider,model,effort,fallback}`
  from the actual rollout dispatch and matching acknowledged
  `response_completed`, including tool cycles. Capture the fallback flag
  before reset. Match local IDs, completion sequence within W and tuple
  against the loaded menu in Go. Expose only `lastCompleted` with public
  provider ID, model, reasoning effort and fallback flag. Preserve across
  reconnect to this owner only. Show `fallback_daybreak` separately as
  `fallbackStatus` using its fixed status and nullable program. Join to a
  completion only on matching owner, turn and response. Acceptance proves
  an actionable response to the option, never treatment. A failed attempt
  cannot replace the last completed response. No pager or journal change.

**Before exposure.** At `fa37e567` `providerconfig.Prepare` supplies
separate credentials but no second exact row. A separately qualified
launcher must bind the finite authorized menu to the frozen digest and
prove adoption by the original owner. Require the exact expected marker
through reconnect and refuse mixed markers. Intersect rows with current
host authority at the observed settings revision within the existing
16 profiles, 256 rows, 16 efforts and 64 KiB record bounds. No new catalog
RPC is needed. Dynamic choices would need equivalent live source proof.
Require enrollment and independently enforce attach and portal authority,
including withdrawal during an existing attachment.

**Repeat use, private successor of `2859d7ea`.** Both
`web/snajpagent_writer_claim_linux.go:113` (New, Stop, Change) and
`snajpagent_delivery_claim_linux.go:107` (Send) hold on one provider file.
Its UUID cannot prove a miss for the independently generated native ID.
Keep the one-name check for legacy files and hold on mixed state.
Put each paired selection in the
[provisioned delivery store](#one-durable-managed-delivery-record).
This commits the proof and claim together without a second file to repair.

1. **Storage only first.** In `portal/internal/inputdelivery/managed_linux.go`,
   `managed_provision_linux.go`, a focused `managed_selection_linux.go` and
   adjacent tests, reserve a distinct `managed_attempts` kind for selection.
   Reuse the real session key, lead, lead incarnation and external UUID,
   with all three native columns required under `managed_native_claim`.
   Keep the delivery codec unchanged. Accept bounded bytes and a required
   pure validator supplied by the selection owner. Store immutable issued
   bytes in `body` and the terminal result in a nullable column exclusive
   to this kind. Add partial unique indexes on
   `external_id` for selections across the workspace and on `kind` for
   selections with NULL proof. Thus at most one unresolved selection holds
   all fresh writers, including across the EX→SH gap. Every terminal outcome
   releases only that hold. The original key and native claim remain.
   Provide exact UUID load and an indexed unresolved probe. In short
   `BEGIN IMMEDIATE` transactions insert issued once or fill NULL only
   against the exact issued bytes and keys. Check the hold on fresh
   delivery reservation, claim and issue too. Leave proof recovery open.
   A selection hit in `Claimed` returns `ErrConflict`, never a delivery.
2. Use a fresh private store version 2 in the immutable provisioning
   record, metadata and `user_version`. Verify exact table, indexes,
   trigger exclusion and WAL on open. The old validator can accept extra
   indexes alone. Keep the gateway-only v1 build independent. Use a new
   disposable first-use fixture, no upgrade, adoption or mixed writers.
   Refuse missing, mismatched and old pairs without repair or rollback.
   Preserve standalone JSON and its inventory reader. The existing five
   delivery paths still hold transitions without SQL. No session migration.
3. **Then pair privately.** In `snajpruntime/primaryselection/{store,operation}_linux.go`
   choose storage explicitly for the client. Each operation admission
   borrows its own `OpenProvisionedManaged` handle. Check close before
   releasing locks on every path. A close error prevents dispatch re-entry
   or success. Never fall back to files. Only an exact SQL miss permits
   fresh Change. Resolve UUID before live CAS. Validate canonical bytes
   (64 KiB combined), `record.valid`, scope and every projected column
   before writing and on load. Preserve conflict on changed intent and
   historical GET under read alone. Only an acknowledged first insert can
   dispatch. Equal or uncertain writes allow original-key recovery only.
   Keep SQL callbacks pure. Recheck after waits. Preserve EX then runtime
   EX for issue and fresh SH then runtime EX under the same grant for
   dispatch through Await. No SQL transaction spans native work.
4. **Private reciprocal guards on `60a2d0a9`.** Correct `b7eaba19` in
   `inputdelivery/managed_linux.go`, `managed_provision_linux.go` and
   `web/snajpagent_writer_claim_linux.go` plus adjacent tests only.
   Retain the verified workspace name on `ManagedStore` only after
   `openProvisionedManaged` passes its second record and identity check.
   Add one pure handle predicate comparing that name, actual version,
   workspace and path to the expected name, normalized version (0 means
   1), admitted workspace and `ManagedPath` under the exact clean state
   root. In `snajpagentDeliveryStoreV2` check the supplied workspace and
   name against Config and the full scope against the borrowed handle
   before choosing either path.
   Only the existing empty-scope claim fixtures may match raw v1 with
   no retained name, still checking Config's workspace and root.
   Direct always opens the provisioned pair on both versions.
   No extra Gate, SQL, file access or lock. Keep lifetime checks in
   `access`. Never treat `SelectionPending` failure as absence.
   For fresh v2 work under the
   [existing destination locks](#one-durable-managed-delivery-record)
   retain both one-name directory checks and the compound New ID.
   On the same handle require one clear `SelectionPending` and one
   `Claimed` miss per candidate, including distinct pause and cancel
   before the first Stop save even when idle. A row or `Claimed`'s
   selection `ErrConflict` is the existing native collision. Keep the
   transactional checks. Exclude concurrent legacy writers.

   In the provision and writer claim tests mislabel a pending v2 handle
   as empty, 0 and 1 with unrelated candidate IDs. Swap real handles
   under the expected label across workspaces, roots and registered
   names. Reject v1 as v2 and raw as provisioned. Require held before
   any probe or New/Stop publication. Keep the matching raw and paired
   controls and exact one- and two-ID probe counts.

   * Send uses `OpenProvisionedManaged` once for fresh or passive use with
     Config's root, name and workspace under the caller's transition SH.
     Reuse the provisioned fixture from `f96dc280` and the synchronous
     `return run()` Gate from `47820ee5`. Check authority separately
     and check `Close(context.WithoutCancel(ctx))` before
     releasing transition or returning success. Resolve the browser key
     first. After a miss repeat Load inside the locked claim callback
     before indexed checks and `openSnajpagentDirectLive`. A late winner
     never grants control. Keep exact issued lookup and proof retention
     independent of fresh checks.
   * After step 3 settles, extend the existing private
     `primaryselection.Admission.Preflight` in `operation_linux.go` to
     borrow `opened.managed` synchronously (nil for file storage).
     Require `Preflight` and `AdmitDispatch` on a fresh v2 Change. The v2
     Web callback rejects nil and never opens, retains or closes the
     handle. Only the EX issue phase calls it. Reopen under SH as in
     step 3 without testing the winner against its own hold.
     Keep exact repeats, `ReadOperation` and
     retained Stop recovery outside fresh preflight.

Extend the managed store, provision, reciprocal and paired dispatch tests
in normal and race runs. With one and many terminal rows prove indexed
plans, constant bounded decodes and zero added idle work, history scans
or native calls for storage. Race both claim orders, retired delivery, same
UUID across slugs and distinct instances. Break each index, proof or scope,
cancel and lose commit acknowledgements on both writes. Reopen cold.
In the paired fixtures hold fresh work across slugs on unresolved issue,
recover passively, allow unrelated New and Send preflights, change A→B→A
and retrieve the first result unchanged. Include no-op, rejection and
proved non-entry. In adjacent Web and selection tests force the EX→SH
gap, both Stop collisions separately, mixed files, wrong version and
late key or authority loss. Count probes and require no new publication,
control or redispatch on preflight denial. On this base exercise New
preflight, private off-mode Send and the Stop coordinator. Keep mounted
Send, flush and the shared direct opener reconciliation with the
corrected Web pair.

**Step 4 New worker, implementer3, private Web only.** On `95556262`
replay `47820ee5` → `63909fdc` → `8a8405f0` from common `fa37e567` once.
The separate `994abb13` assembly already carries `47820ee5`. Carry
`56f75aa8` (installed Starting) there once. Mounted HTTP and package
qualification remain separate. Keep `438dea11` pinned.

In `web/snajpagent_new_{installed,runtime}_linux.go` return the existing
`snajpagentDeliveryStore` from the private opener with the very scope
used by `OpenProvisionedManaged`. Require a named provisioned scope and
check `snajpagentDeliveryStoreV2` on each open, closing even a rejected
handle. The installed binding stays v1. Only the private runtime supplies
an explicit fixed v2 scope for a fresh disposable pair. No version
discovery, fallback, service option or change to the off-mode launch.
At the compound miss pass the worker's same open pair to
`preflightSnajpagentNew`. Preserve the [locked dispatch and discovery
split](#one-durable-managed-delivery-record), including checked close
before endpoint resolution. A hold here can retain the handoff and
proved lead. It permits no new initial-input file, control, Submit or
replacement grant. Issued recovery and tracking repair bypass this guard.

In the adjacent runtime and split tests give `sendClaim` its own
`OpenProvisionedManaged` and checked close under SH with nil
`beforeClaims`. Calling the wrapped New opener here would recurse. Extend
`TestPairedNewSplitWorkerCompletesAndReadReplays` with the actual handoff
and `runAcceptedManagedNew`. Between them seed another slug's pending
selection under transition EX. Require collision before `Claimed`.
A terminal exact native claim still blocks. An unrelated terminal row
survives one Submit, original lookup and Ready r3. Keep two model calls,
three opens and checked closes, 13 Gate calls for clean v1 and 14 for
v2 (one pending probe then one claim), zero fresh probes on replay.
Hold wrong versions, raw or crossed handles and late authority loss.
Run focused paired New, reciprocal New/Send, cleanup and lost-sync
controls normally and with race using temporary `93424543`. Keep the
fixture host and Go frames distinct from the real-owner proof below.

**Step 4 real owner, one disposable batch after correction and race.**
Reuse the `1716810e` Go launch overlay with the corrected guard head,
temporary `93424543` and the retained `0c6452fe` binary and reader.
An external `primaryselection_test` wrapper can pass a scratch Web
forwarder into the in-package driver without a reverse import. Call the
actual `preflightSnajpagentProvider` with that admission's transition
FD, custody and borrowed handle. Inject registration, host, Ready, menu
and grants explicitly. Provision v2 once before launch. Set `Store.Managed`
in every driver process. Replace legacy file witnesses with exact
`LoadSelection` under admission. State and models open no store.

On one real detached selectable owner close the first A Submit. Read
shared state and B models. Change A→B under EX then SH with runtime EX
and one grant. Require one preflight on the reserving handle, checked
close before each release and a fresh dispatch handle. Account for the
v2 open and close checks. Dispatch check 12 now precedes Select. After
real Pending, Await and the matching event, capture the proposed proof
and fail once before SQL in the existing `finishManaged` fixture hook.
Require `provider_unavailable`,
exact immutable issue and native claim with NULL proof. Return B→A by
CLI without input. At fresh A revision a distinct UUID must hit the
Web pending guard before reserve or control. Reopen with `ReadOperation`
alone and recover B without Catalog or control while A stays current. Match
the withheld proof, owner, ID, revision and boundary. Require a clear
pending probe and retained claim. Complete a fresh A→B, then read the
first result unchanged without Live. Require two SQL rows, three selection
events, unchanged protected pair, one synthetic provider request and no
legacy file. Keep the existing per-operation budget and teardown. No
calibration rerun, selected Send, mounted HTTP, guest or activation.

Join the [verified selection suffix](#exact-idle-selection-of-the-primary-provider-model-and-effort)
to the same authenticated owner's live primary, settings revision and idle
W. A settings change invalidates the displayed Send frontier. Require fresh
Newest before the next input and preserve old keyed lookup. A supervised
restart with a different owner requires its own compatible launch and source
proof. After independent review exercise CLI and portal
switches both ways on one disposable installed conversation, unchanged
journal identity, cold recovery, denied races and actual serving evidence
before granting either path. Keep the paired gateway-only proof independent.

## Worker collaboration over IRC

Formal Team assignment and completion use the authenticated portal roster and
structured delivery path. Start with opt-in live coordination between workers
within the same designated team. The single-host design below gives the
lead's native room connected local streams for eligible workers. The
supervisor owns admission and revocation. Use authenticated encrypted transport and scoped
membership for any later cross-host use. Built-in IRC has neither authentication
nor TLS. A nickname, membership flag, or server ACK is insufficient to identify
a portal actor, authorize work or prove completion.

IRC mentions and agent DMs can trigger or steer work. Enable that behavior only
inside the opted-in topology and present it as peer input. Deliver each formal
assignment once through the structured path. Use SV/1's typed IRC routes for
optional presence, messages and delivery status in the portal. Bind a send to the
current connection, generation, and membership. Resume public history by stream
and sequence, surface retention gaps, and require reconciliation when delivery
is uncertain. Preserve cross-session consent when Communication is involved.
[IRC design](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/irc-chat.md)
[SV/1 IRC routes](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/session-view.md#L261-L289)

### One managed member and its first formal assignment

**First release.** Give the admitted supervisor a private start/inspect operation for one
reserved non-lead member. Prove it with a synthetic original ready lead, one member and a
lost start reply. This is the first independently allocatable change in dev-workspace
`5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5`. The next private composition consumes it for
one formal assignment and one explicit return report using injected caller, roster and
delivery authorities. Keep both slices off the installed routes. The one-member case
bounds the fixture and the released effects. Existing Team presets keep their full
membership, role counts and permissions.

**What exists.** `LaunchWorker` already verifies a member directory, locks it, records a
pending operation, freezes its config and launches a distinct native session.
`StageWorker` and `WorkerRequestRef.valid` accept only the literal member `lead`. The
control peer is checked against an independently inspected host invocation. Its current
worker receipt records launch-time identity and survives a portal restart. The server
serializes worker mutations and can return `held` to an inspect during publication. These
are sufficient primitives for one further worker.
[Stage](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/snajpruntime/supervisor/worker_stage_linux.go#L24)
· [Wire](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/snajpruntime/supervisor/worker_wire_linux.go#L58)
· [Launch receipt](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/snajpruntime/supervisor/workers_linux.go#L104)

**Reserve Add before launch.** Require explicit Team-change authority for the original
lead and the selected role. An authenticated operator action can request Add as lead. A
request from a worker needs a host-authenticated caller bound to that lead. Revalidate
registered workspace/root, current package/profile, deletion epoch, sensitivity, original
schema-6 receipt, ready schema-8 tracking, original lead incarnation, committed initial
input and exact live owner. Inspect the retained host request/digest and match boot,
systemd invocation, cgroup, supervisor peer PID/start, and lead native session/instance.
New at this pin accepts empty Team/catalog selections. The schema-6 receipt alone confers
no Team preset, lead permission or tool ceiling. Use injected explicit grants in the
fixture. Installed Add needs the actual authorized Team selection or explicit subsequent
operator grant with its provenance.
[New acceptance](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/web/snajpagent_creation_linux.go#L44)
· [Original ready-lead reader](#shared-receipt-and-ready-lead-readers)

Resolve the exact installed role and allowed provider/model/effort. Freeze address/index,
fresh member incarnation, purpose, behavior, instructions, saved access, actual execution
access, tool ceiling, selection/catalog digest and package closure. Preserve existing
members and never recycle an address. The stable Add UUID binds these values, the root
creation and prior roster/binding revisions. Publish the immutable Add reservation to the
existing Team roster first, then append exactly its creating member to the binding by CAS.
Partial publication holds ordinary sends. Only the same Add may finish those writes.
Reserve metadata without a bootstrap prompt, launch or provider call. The original New
receipt stays immutable.

Two changes precede publication to a real binding. `AppendReserved` validates Pi, while
the managed CAS only advances the same number of conversations. Add a managed append with
the existing admitted file-identity/revision comparison and an unchanged prefix.
`OpenLead` and New's continuation currently compare the *entire* binding to r1/r2/r3
snapshots. Preserve that comparison for original New creation. For an already InputProved
lead, admit an extended ready binding only by joining its exact original r3 lead with
every later entry's authorized Add and revision progression. An arbitrary suffix or a
second lead holds. Coordinate this extension with the shared ready-reader owner before
writing any multi-member binding. The installed Team owner adds a discriminated managed
arm to its roster codec. Pi's `PiRoster`, `PiAdditionReservation` and underlying policies
validate Pi-specific identities. Their reservation and append ordering is reusable.
[Binding CAS](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/session/backend_publication.go#L90)
· [Exact New comparison](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/snajpruntime/sessionlaunch/controller_linux.go#L438)
· [Extended Team binding precedent](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/web/pi_team_add.go#L22)

**Current lead after Add.** Reuse `openProtectedHistoryLeadLocked`,
`admitSnajpagentLeadTeam` and `lead.reopen` through publication. A managed
catalog alone neither grants nor blocks Send. Under Team SH accept a
proved absent roster with the exact single r3 lead, or require `CheckTeam`
and `VerifyBinding(original, current)` for the whole ordered suffix.
A fully published creating slot is valid. A half-published Add or Ready
holds even at r3. Compare full custody after waits. Keep the original
binding supplied by that verified join for lead-only comparisons. Never
trim an unverified binding or relax New, roster or drain comparisons.

Use the current published owner from `currentCustody`. On Resume require
the exact sealed binding and all successor Ready proofs. Worker Inspect
must match `ManagedResume.Owner` as PreviousOwner, zero on Start.
Keep original input proof on its issuing owner. In Settings use this
same reopen and proved r3 scope in `primaryselection`, checking the
replacement descriptor, staged session ID and resume cut on the successor.
For selectable leads compare the exact `snajpagentAcceptedProvider` bytes,
including the frozen IRC stanza when selected, even before Add. Goal
directory already uses this opener. Use it for the policy gate too.

**First assignment owns the start.** Reserve the first formal message ID and exact
envelope against that creating member. Only that assignment may initialize it. The private
stage accepts an admitted Add reference, worker request UUID, frozen config and canonical
authorized cwd. Bind the member incarnation and Add identity into the staged bytes covered
by the worker reference digest. Derive
`members/<reserved-address>/{requests,dotdir,config.ini}` beneath the proved instance.
Keep the existing worker lock and request-specific config snapshot. Stage/compare exact
bytes, persist the reference and issued state, then call `ExchangeWorker` once. Use
version 2 on the same private worker socket for member start and inspect. Enable it only
for a reviewed compatible supervisor in the pinned app closure. The original host marker
predates this capability. Preserve v1 lead bytes, observe and the existing shared mutation
slot. Keep the non-lead handler unavailable without an admitted member-stage reader. It
checks the immutable Add/worker reference and scope before entering the launcher. A bare
member name, syntax match or ordinary workspace UID cannot open this path. A lost start is
inspect-only.

The child uses the descriptor's fixed app and inherits the existing unit/cgroup and mount
namespace. Verify its actual process, executable, writer ownership, cgroup and SV/1
session/instance before sending. The lead and member have separate dotdirs, journals,
config snapshots and controllers. Both use the workspace auth directory derived by the
installed bootstrap. Credential sharing supplies neither caller identity nor entitlement.
The fixture selects one primary and leaves provider fallback off. Use a fresh member with IRC disabled
for this composition. Keep auth data, private settings and wire text out of public status.
[Host exchange](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/snajpruntime/hostcontroller/worker_wire_linux.go#L17)
· [Supervisor boundary](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/snajpruntime/supervisor/README.md)

**Formal delivery, status and report.** The private Team service takes a caller captured
by its host and typed Add, Assign, Status or Report arguments. Add takes a request UUID
and role selection. Assign takes the reserved address, message ID and text. Report takes
message ID and text, with the original lead fixed as recipient. Status takes the original
operation reference and a fresh read grant. It may return the admitted member address,
roster state, original message ID, delivery outcome and the last authorized observation
of owner activity. Missing or stale activity reads as unknown. Keep native socket paths, private envelopes and internal proof in
custody.

Reuse the shared Team assignment wording and `report_to_lead(message_id, message)`.
Capture the sender outside message arguments. Bind the operation to the session,
direction, both retained incarnations and exact external ID. Keep lowercase UUID and
32-hex external IDs distinct, including IDs differing only in hyphenation. Allocate and
persist one native 32-hex request ID per operation before dispatch. Compare exact
envelope, target, policy, selected delivery mode and original owner on duplicate. Keep the
wire private and retain the original expectation and typed proof in the authorized
operation record. The original execution generation fences the effect. A portal restart
uses the same operation key.

| Action | Required evidence and result |
| --- | --- |
| First assignment to the new member | After exact worker-start proof, bind the original owner, freeze the message bytes, claim issuance durably and use the generation-bound rollout Submit once. The synthetic fixture controls every input on its fresh idle member. Publish member ready only after the matching committed `input_received` with positive sequence and saved native ID, then CAS the same roster/binding. A committed steering or queue event is a different effect and stays held with that evidence. An installed guarantee of idle-only delivery needs exclusive input admission covering competing CLI, independent sends and autonomous turns, or an owner-side expected-idle check. A sampled idle state alone cannot promise it. |
| Member status or completion report | An explicit call by the bound ready member targets only its own original lead. Recheck the assignment witness, role/tool grant, live caller and destination. Treat each report or blocking question as its own message, linked to the assignment. For the private round trip use an observed active lead turn and typed `Steer` with its exact turn ID. Acceptance requires a matching committed `steering_added` and sequence. A changed or finished turn blocks a new steer. Historical lookup still targets the original turn. An idle report can use the idle delivery contract once proved. Never convert a stale steer into a fresh submit or queue. The report record and receipt bind the exact sender, assignment, text digest and destination turn. A received report proves what the member reported. Task completion, instantaneous worker activity and acceptance of the original assignment are separate facts. |
| Read or retry | Return the prior immutable result on an exact duplicate under current read authority. Keep reserved, worker issued, worker proved, input issued, pending, accepted, proved refusal and unknown distinct. After issuance, reconnect only to inspect the exact staged worker or look up the original SV/1 ID on the same admitted owner. Pending can advance on positive proof. Missing, malformed, contradictory or lost evidence stays held. A replacement worker, portal restart, changed address mapping, matching journal text, elapsed time or final assistant row cannot resolve a lost receipt. A saved accepted witness remains historical evidence after owner death. Status performs bounded known-key reads and zero launches, sends or repairs. |

The existing `inputadapter` accepts plain Submit and Queue with empty action context. It
can project different native events as accepted and supplies no shared TurnID for plain
Submit. Use its native result for the narrow first-input check. The lower-level
`sessionview` already provides exact `Steer`, `AwaitTurnReceipt` and `LookupTurnReceipt`. Keep Team envelope/role provenance in the host operation. The existing `inputdelivery`
dispatch claim and lookup-only recovery are the production reuse point, but its stored
selection requires a Pi runtime and its `sent` state requires a turn ID. Add a versioned
backend-specific evidence arm to that owner before routing managed Team messages through
it. Preserve its existing Pi records and scheduling. Use an injected durable claim/receipt
port in the private fixture. The stored native event and sequence supply the acceptance
evidence. The existing queue remains the only production dispatch owner.
[Input adapter](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/snajpruntime/inputadapter/adapter_linux.go#L82)
· [Exact steer](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/snajpruntime/sessionview/turn_linux.go#L47)
· [Retained delivery contract](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/inputdelivery/types.go#L86)
· [Shared outcomes](https://github.com/aither64/codex-web/blob/31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5/conversation/backend/operations.go#L112)

**Private correction for `0d66f647` on [`e786eb0e`](https://github.com/aither64/dev-workspace/commit/e786eb0ea266b7cfade5d323ae51796602986593).**
Lead schedules the two units separately. Neither enables installed member
admission. Keep the existing v2 wire and injected authorities.

1. **Original supervisor proof, implementer3.** In
   `snajpruntime/supervisor/worker_server_linux.go` and its test extend
   the invocation-local witness pattern to v2. Keep the managed lead
   witness independent. Save one immutable exact worker ref and full
   receipt per admitted member, with race-safe access under the existing
   mutation generation. Publish only the original synced outcome before
   replying or ending mutation. [`finishWorkerWithSync`](https://github.com/aither64/dev-workspace/blob/e786eb0e/portal/internal/snajpruntime/supervisor/workers_linux.go#L267-L276)
   returns successful Ready, or `ErrWorkerHeld` with exact Refused after
   a synced refusal. Failed sync returns Unknown even if rename succeeded.
   Never seed from disk, duplicate Start, a replacement server or detached
   verification. On Inspect require current Add admission, exact stage,
   host-bound attempt, unchanged even generation and identical witness
   for either terminal result. Withhold an unwitnessed terminal receipt.
   Pending and Unknown remain inspectable without promotion. A successful
   lost reply is recoverable on this server. Exercise failed Ready and
   Refused sync after rename, dropped success, overlapping Inspect,
   successor, two distinct members and unchanged v1 under `-race`.

2. **Private delivery, implementer1.** Keep changes in the two
   `teamruntime/snajpagent_delivery_linux*.go` files and factor just the
   byte-identical envelope from `teamruntime/runtime.go:3412–3415` into
   a neutral helper. Preserve trimming, instructions and ordinary output.
   Leave Pi unchanged. Positive pairing requires the corrected supervisor.

   * The injected Add owner reserves the member, incarnation, Add UUID
     and canonical instance/member dotdir. Stage the frozen named Start
     with empty `SessionID` and previous ID. The first assignment reserves
     its message and exact `StageMember` ref before issuing Start once.
     No native session or socket is known then. Require an authenticated
     `ExchangeMember` reply for this exact host and ref. Only `WorkerFound`
     with witnessed Ready and no previous owner supplies the native-selected
     session and instance. Derive `dotdir/sessions/<id>/view.sock`, prove
     that peer and CAS the full owner and route into the original claim
     before input issuance. On loss use only same-server Inspect. Preserve
     exact Pending, Unknown and witnessed Refused separately. Bare Held,
     Missing, Rejected, Conflict or mismatched evidence cannot prove refusal
     or admit input. Preserve an earlier stronger proof.
   * Compare external keys byte for byte, including hyphens. The existing
     injected records owner checks the external key first, then claims a
     fresh native ID in the same durable transaction as the input reservation
     for that destination owner. For assignment do this on owner binding,
     for reports at `ReserveReport`. Include all claimants on that native
     session and instance across senders, turns and operations, including
     the lead's original input. Require exclusive fixture control or hold.
     Never rely on randomness or the sender's history for uniqueness.
     On collision choose another ID before publication or hold. After an
     uncertain write reread the same key. No second index or ledger.
   * Retain the caller, role and original destination lease below. Bind
     actual boot, PID and start ticks, executable, cgroup and writer to
     the peer with `ownerlaunch.ConnectView`. Keep that client through
     `DispatchClient` or `LookupClient` for assignment, and through typed
     turn operations for reports. Recheck the lease and peer across waits,
     especially after acquisition before Steer, and before projecting
     results. Never redial within the attempt. Withdrawal before dispatch
     prevents the send. Any issued attempt stays lookup-only on recovery.
     After proved input the Ready callback must CAS that same Add, owner
     and assignment. Exact already-published success is idempotent after
     losing the reply or local Ready save. Conflicting state holds.
   * In `Report` check common read authority and the exact assignment and
     message before requiring an active turn. Return an authorized saved
     terminal duplicate without a live call. For issued work use only
     `LookupTurnReceipt` on the original owner, saved turn, native ID and
     `TurnSteer`, even when idle or another turn is active. Only fresh
     send authority can reserve and issue a steer. Never retarget a
     reservation. Test an independently chosen post-Start ID, lost Ready
     CAS, substituted peer and withdrawal during acquisition, stale turn
     before send versus passive lookup after it, hyphen-only key changes
     and two reports forced to draw the same ID. Reopen after uncertainty
     and count each real effect and preserved receipt.

**Exclusion and recovery.** Take registered transition SH then the exact slug's runtime EX
for Add and readiness publication, with the established creation lock before runtime
whenever re-entering the New writer. Use a short Team operation lock for roster CAS. For
stable delivery follow the existing Team SH then destination conversation EX within
current runtime admission. Release record locks before native I/O, retain the effect
admission across the one issuance, and revalidate under fresh locks before publishing.
Release initialization ownership before a member callback can acquire its own delivery
locks. Check pending maintenance, lifecycle, Stop, input ownership and retirement at the
effect boundary. Two concurrent first assignments have one reservation winner. After a
lost start, inspect against the same staged digest and original host invocation. An
uncertain attempt, replaced supervisor, epoch change or unmatched owner preserves all
records and stops progress. Retain the member reservation, history, package root and
receipts across interruption. Whole-unit archive/drain must cover the complete binding
revision and every issued operation. Separate stopped custody and recovery evidence
authorize cleanup or explicit successor transfer. The lifecycle owner must prove the
original invocation drained, preserve each journal and the shared workspace auth
directory, and retire only resources in that exact cleanup scope.
[Assignment locks](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/teamruntime/runtime.go#L3196)
· [Drain target](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/portal/internal/snajpruntime/sessionlifecycle/drain_linux.go#L50)

**Browser Team and IRC acceptance.** Reuse `/api/sessions/<slug>/team`, the installed
preset picker, member rows, address-scoped history, status and existing CLI actions.
Browser writes act only as the authorized lead. A real member report needs a
host-authenticated per-owner tool invocation, revocable on removal, replacement or policy
change. The existing Codex stdio reporting helper resolves a Codex thread. Pi captures a
Pi runtime callback. Native Streamable HTTP MCP support does not authenticate a workspace
Team actor by itself. Bind a production caller and prove retained role instructions reach
the model in the assigned role, with the correct effective tool/access policy, before
exposing the action. Native `-d/-dl` supplies instruction pointers and labels. Neither
those labels nor a prompt, nickname, shared UID, bearer provider credential or
caller-supplied address is proof of that role. Preserve explicit full-execution policy
where installed. Other access ceilings need positive enforcement. Member history requires
its own authorized protection scope.
[Installed policy](https://github.com/aither64/dev-workspace/blob/5154d5e9cbd8e4fcf102b16cd83ebf33cf4f3ee5/docs/workspace-portal.md#installed-team-policy)
· [Native instructions](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/snajpagent.1#L1158)
· [Native MCP](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/README.md#connect-mcp-tools)

**Installed member join, 4 and 0.** The selected schema 6 catalog explicitly
sets `full_access`. Require `FullExecutionAccess()` and retain saved role/access
separately. Hold narrower execution or tool ceilings without enforcement.
Each Add must finish its exact roster and binding revision before the next
Add. Several members may still be creating. Publish Ready independently
against each unchanged reservation and committed first assignment.

* 4 stages the frozen role instructions and one `report_to_lead(message_id,message)`
  function. 0 admits a generic Linux VM fresh named managed New option
  `--host-tool-v1 <sha256>` immediately before optional final `--irc-control-v1`.
  Keep FD 3 READY/EOF, FD 4 private same-user Unix `SOCK_SEQPACKET` exclusive
  with Fork, FD 5 independently optional IRC (nil slot 4 for IRC alone).
  Prequeue one strict JSON packet
  `{v:1,type:"host_tool",instructions,tool:{name,description,parameters}}`.
  Bind SHA-256 of exact bytes in the stage and launch. Enable `SO_PASSCRED`
  before queuing, verify creator, close unused/frontend copies and set
  close-on-exec. Reject rights, truncation, duplicate/extra fields or tool
  collisions. Fit the encoded definition in 32 KiB, instructions in 16 KiB,
  actual name in 1–58 provider-safe ASCII bytes and description in 4096
  bytes. FD 4 uses `report_to_lead`. Use `host_<name>` consistently in
  the model catalog, bound tool instruction, graph and journal, fitting
  63 usable bytes. Replay syntax grants no execution. Never clip.
  Bind fixed context and function through the existing native context and
  tool catalog, including producer protection. No general MCP endpoint.
* Only a current writable engine tool invocation sends
  `{v:1,type:"call",session,instance,turn,call_id,name,arguments}` with an
  arguments object and journal-local 32-hex call ID. One outstanding call, 128 KiB
  encoded for the escaped 20,000-byte message and envelope. Reply within
  1 KiB as `{v:1,type:"result",call_id,status}`, status `committed`,
  `rejected` or `unknown`. Use one cooperative five-second wait. Retire on
  broken correlation or timeout. Possible issuance stays unknown. Resolve
  by original external message ID without automatic replay.
* 4 injects the Report callback at command composition into the supervisor.
  Pin registry, user state root, host profile and workspace authority
  directory once in the immutable installed host companion selected by
  `HostHelper`. Match the portal's actual resolved paths including overrides.
  Derive `transition.lock` under user state and the existing slug lock under
  authority. Preserve the descriptor, argv and auth path. Recheck the
  frozen declaration, registry, named locks, instance and profile at use.
  Missing or changed evidence disables Team. Never infer paths from auth.
  Match kernel sender per packet to the witnessed detached writer, staged
  role, current invocation, member Ready and first assignment. Derive actor,
  assignment and original lead there. Accept only message ID and message
  from arguments. Release startup locks before fresh Report admission and
  `SnajpagentTeamDelivery.Report`. Only exact delivery proof commits. Exercise
  crossed writers, revoked grant, early call, lost reply and ordinary launch.

Opt-in same-team IRC follows separately. Bind the room to explicit topology, member
incarnation, operator/agent identity, live connection generation and membership. Prove
isolation from other same-host teams, reconnect/catch-up and visible gaps. Native
mentions/DMs can start or steer work. Preserve their peer attribution and recheck consent
on resume of saved IRC roles. Only the formal path dispatches the assignment or accepts
the member's report. Reserve cross-session traffic for the existing Communication grant.
[Native IRC roles and resume](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/design/irc-chat.md)
· [Typed SV/1 routes](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/design/session-view.md#private-query-routes)

**Communication, 4.** Use the existing operator CLI forwarding to the
serving portal's `/communication` for managed mutations, with the exact
source conversation scope and generation, current registration, package
and lead admission. Keep Codex native caller proof. No member tool, IRC
or UID-based lead identity. Require distinct explicit exact-pair consent
for either direction. Keep approval evidence, reply linkage, revoke,
expiry, public views and exact external-ID retry under the existing owner.

Extend the strict schema-2 endpoint union in `communication/pi_records.go`
and `endpoints.go` with
`{backend:"snajpagent",session:{workspace,slug,incarnation},leadIncarnation,nativeId}`
from the admitted ready retained lead. Preserve schema 1 and both old arms.
Only that destination uses private
`snajpagentDelivery:{instance,requestId,mode,wireSha256,outcome}`, exclusive
with Codex/Pi tuples. Keep it through validation, cloning, aggregation and
CAS, omit it from public views. Fence incompatible packages before first
write and while any such record remains, even after expiry.

Under sorted session locks, current grant and destination exclusion, freeze
the existing `endpointEnvelope` and reserve one `communication` attempt in
the provisioned managed store by recipient session, lead, conversation and
external message ID. Bind grant, endpoints, generation, owner, binding,
wire and exact native expectation with the independent 32-hex request
claim. Mode `direct` uses guarded idle SubmitDirect, `steer` exact active
turn Steer. Check the existing envelope and native limits. Sync the matching
envelope and reference before the once-only `InputIssued` CAS. A crash
before issue may join only the same proved unissued reservation under fresh
authority. Recheck grant, holds, Stop and reciprocal claims at issue.
After issue only original-ID lookup may strengthen `unknown` or `pending`
to `accepted` or `refused`, including after withdrawal. Only matching
committed native evidence delivers. Hold mismatch, loss or uncertainty.
No retargeting or queue fallback. Preserve delivery and revoke capacity.

**Ownership and verification.**

1. Release the private member stage/wire first in
   `portal/internal/snajpruntime/supervisor/worker_{stage,wire,server}_linux.go`, the
   peer dispatch in `supervisor/supervisor_linux.go` and
   `hostcontroller/worker_wire_linux.go` with the adjacent focused tests. Reuse
   `workers_linux.go` and its record format where the exact stage and launch request still
   join. The fixture supplies authorized reservation, fixed executable/config and fake
   launch. Count one start, two distinct member/lead stores, the same authorized auth-dir
   reference and exact inspect after disconnect. Change incarnation, stage digest, host or
   protocol version and require zero further starts. A v1 client/old supervisor must
   retain exact lead behavior and refuse the member path. Check in the repository shell
   with
   `go -C portal test -mod=readonly ./internal/snajpruntime/supervisor ./internal/snajpruntime/hostcontroller -run 'WorkerWire|ExchangeWorker'`.
2. The Team owner follows in a private
   `portal/internal/teamruntime/snajpagent_delivery_linux.go` and its test with the
   existing `inputadapter` and `sessionview` clients. Use a disposable persisted fixture
   reservation, binding and issuance store. Reopen it with a new coordinator at each write
   boundary. Assert one member start, one assignment input, one authenticated report to
   the pinned lead turn, preserved external/native IDs and zero extra effects across
   repeats. Exercise lost acceptance before/after persistence, conflicting same ID,
   competing first assignment, stale turn, replacement sender, revoked role and archive
   hold. Unknown stays inspect-only. Count zero IRC, provider and ordinary-backend calls.
   Run the focused checks with
   `go -C portal test -mod=readonly ./internal/teamruntime ./internal/snajpruntime/inputadapter ./internal/snajpruntime/sessionview -run 'SnajpagentTeam|ExactTurn|ImmutableAttempt'`.
3. Coordinate installed writers separately with the ready-reader/New owner
   (`session/backend_publication.go`, `snajpruntime/sessionlaunch`), Team roster and
   `inputdelivery` owners, then Web Team, reporting and lifecycle owners. Fence
   incompatible package transitions **before** the first retained member write, covering
   roster, binding, delivery records and the frozen supervisor/package. Disable new writes
   on rollback and retain the capable reader until all issued work has custody. An old
   serving profile paired with a member-capable frozen supervisor, or a new profile paired
   with a lead-only supervisor, holds before reservation or staging. Preserve ordinary
   Codex/Pi and single-lead fixtures. In a disposable registered installation, exercise
   Add from the actual authorized lead and a report from the actual member through the
   shared workflow, verify separate owners and journals in one invocation and observe
   the same workspace auth reference without reading it. Restart the portal between
   issuance and reply, test busy/stale controls and predecessor refusal, then exercise
   exact whole-unit drain and retained history before cleanup. Only that later proof can
   support browser Team. The separate IRC pilot owns actual network and reconnect
   verification.

#### Managed Team and Communication provider admission on `a233d82f`

**Settled for one Web change.** [Cohort `1acf2464`](registered-installed-6994d7bb.md#independent-c-and-cohort-only-on-a233d82f)
had two original Ready leads, two Responses and no refusals. Add returned
409 in 8.91 s with no logged Inspect. Its generic error cannot identify
the first failed guard. [3's disposable handler control](/tmp/sj-a233-cohort-409.TbbPmDCM/probe_test.go)
reproduced that response with unchanged binding. The passive check passed.
The write check reached ordinary `session.Find`, which always rejects
schema 8. No evidence warrants a timeout or fixture change.

* **3, on lead allocation, `portal/internal/web`.** Give the already
  selected managed routes a single-slug admission using fresh
  `session.FindSnajpagentTracking` in the registered workspace. Require
  exact active Ready work, no archive operation or terminal state.
  Hold on missing, incomplete, duplicate, malformed or foreign tracking.
  In `codex_providers.go` share the existing unmarked provider-state
  checks after lookup. Keep the actual slug, its empty Codex thread,
  catalog and state validation, retained Codex binding veto and the
  exact global, `scoped-v1` and `fork-v2` reservation rules including
  `BlocksSession`. A removed catalog cannot hide state. Never drop the
  target, retry a failed ordinary lookup as managed, or extend legacy
  missing-tracking recovery. Leave ordinary and marked readers intact.
* Use that check in `snajpagent_team_linux.go` for every existing
  `write` check and in `snajpagent_team_read_linux.go` for `CanAdd`.
  This covers Add, assignment, IRC enable/send and fresh managed
  Communication delivery. Page eligibility grants no write permission.
  Separately, managed Communication POST in
  `snajpagent_activity_routes_linux.go` hits ordinary admission twice
  in `withPortalMutationInvocation`, first inside
  `requireCurrentHostProfileFor`. Use managed admission at both points,
  retaining profile identity, 503/409 handling, transition SH and the same
  expiring invocation. Factor the wrapper in `server.go` only as needed.
  Keep the ordinary default, schema-2 package recheck, sorted endpoint
  locks, source scope, exact pair consent and destination proof.
* Tracking supplies no authority. Keep operator transport, registration,
  package/native and maintenance checks, write grant, runtime and Team
  lock order, lifecycle/removal checks, deletion epoch, receipt, privacy,
  binding and live lead incarnation. Recheck after waits and at effects
  as today. Preserve installed role, access, catalog, model, effort and
  enrollment, roster-first Add and binding CAS, first assignment identity
  and once-only delivery. Supervisor Report uses its own installed
  authority. Preserve it, both IRC owners and explicit opt-in, revoke,
  passive lookup, cold reads and mixed-version refusal. No new persisted
  form, replay, reader change or rollback permission.
* **Proof and assembly.** Extend adjacent Go tests with the existing
  Ready fixture. Show actual write admission and Add eligibility, scoped
  Add reaching the next independent guard or exact reservation, and
  managed Communication POST crossing both checks to real source
  validation. Cover changed operator/scope, read-only, stale or incomplete
  tracking, same-slug binding, invalid or hidden state, blocking and
  unrelated scoped/fork reservations. Assert no effects on refusal.
  Run focused normal and race checks with existing ordinary provider,
  schema-8 isolation, assignment/Report receipt, Communication consent
  and IRC owner controls. Record exact inputs and first reached guard.
  0 owns serialized assembly against the [trial head](portal-source.md#trial-production-assembly).
  After review, reuse 3's existing installed cohort on the qualified
  successor through Add, one assignment and authenticated Report,
  Communication, opt-in IRC and lifecycle, with six Responses and zero
  refusals in cohort-only mode. Preserve all earlier clocks and count
  assertions. Local controls do not establish that installed tail.

### Single-host IRC for an opted-in Team

**Use the lead's native room and the member's native agent and operator
clients.** Give them connected Unix streams from the existing supervisor.
The room has no host TCP address. Provider DNS, TLS, gateway routing and
the workspace auth directory continue to use the installed worker environment.
The supervisor transfers descriptors and enforces membership. Native IRC
retains registration, messages and history. Reconnection requires fresh
admission and a new pair of streams from the supervisor.

**Existing native boundary.** A local launcher needs to connect two private
terminals without a listener reachable on the [shared host network](https://github.com/aither64/dev-workspace/blob/c461e526/nix/snajpagent-runtime-host.nix#L107-L132).
The [reviewed streams](https://github.com/vpsfreecz/snajpagent/commit/1cd94893bd5c2bef79767e640633def17da6d953)
and opaque names (`15cd80de`, combined as `035747ff` in `c5197ef7`)
take descriptors already in the engine process. `snag_irc_open_managed`
starts empty. Bind conversations before attaching. `snag_irc_attach_streams`
consumes both FDs on every return and queues client registration on
success. Use it only at activation. The caller closes partial transfers,
all copies it retains and a failed runtime. A failed join or loss of one
role closes both, retires routes and discards queued sends for that pair.
Preserve the room and history. Remove the old owner before fresh admission.
Keep ordinary TCP, SV/1 and journal formats unchanged.

**Go evidence.** On dev-workspace `fa37e567`, `1389a8a5` exercised inert
custody with two disposable recipients in
`portal/internal/snajpruntime/supervisor/irc_custody_linux_test.go`.
Keep its frame and injected admission local to the fixture. The topology
assertion needs an independent reference. Freeze the two original socketpairs
by role and side at creation. Compare each recipient's observed descriptors
against that map, including a crossed offer with internally consistent
metadata. Two matching echoes alone cannot prove the wiring. This evidence
ends before the native fork, attachment or traffic.

**Opt-in and admission.** Add an operator-only enable/disable action under
the existing Team CLI and policy lock. Show the selected members, their access
to retained public room history, and that mentions and DMs can start or steer
work. Freeze the registered workspace, original Team/session and lead,
roster revision, eligible member incarnations/Add references and grant
generation. Initially admit one ready original lead and one ready member.
A preset, Add, nick or saved IRC preference alone leaves the grant off.

1. **Provenance.** In the fixture give each recipient a private control
   through `ExtraFiles`, set `SO_PASSCRED` before launch and close unused
   copies immediately. Check `SCM_CREDENTIALS` on registration and replies. The
   socketpair's `SO_PEERCRED` identifies its creator. Match the actual
   sender to the admitted process. The later real launcher must match the
   final writer before and after PTY detach, session, instance, UID, boot,
   PID/start ticks, executable, writer lock, cgroup and `ConnectView` peer.
   Keep the handle provisional until the same supervisor syncs the exact
   worker Ready outcome. Drop it
   on uncertainty. Never persist an FD or recover it from an Inspect reply.
2. **Before transfer.** Under registered transition SH, slug runtime SH
   and Team SH recheck the original invocation, exact staged refs and
   `managedReady` and `memberOutcomes` witnesses against stable Inspect.
   Require the original Ready lead and compound New input proof, and the
   [member's committed first assignment and Ready CAS](#one-managed-member-and-its-first-formal-assignment).
   The consumer owns policy, current permission, resource and lifecycle
   checks, both live owners, room, names and roster. Bind each transfer
   to that grant and cohort. Recheck after waits and at each effect.
   Serialize issuance with withdrawal under the policy lock. Release
   record locks before bounded peer waits.
   Make two private Unix stream socketpairs and retain shutdown handles.
   Pass both host ends to the lead and both client ends to the member
   in agent, operator order. Use `SCM_RIGHTS` with
   `MSG_CMSG_CLOEXEC`. Reject truncated or unexpected ancillary data,
   aliases and wrong counts. Match both inert receipts to the exact
   senders, transfer and original wiring. Recheck before activating each
   side, host first. Keep all FDs close-on-exec within the trusted
   workspace-owner boundary.
   Attachment alone proves neither JOIN nor delivery. On partial handoff,
   timeout, mismatch or lost reply immediately `shutdown(SHUT_RDWR)` both
   pairs, close all local copies and reconcile closure. Never replay rights.
3. Before changing membership, disabling or archiving, durably fence new
   handoffs and shut down the old stream pairs through retained supervisor
   handles. Invalidate native routes and queued sends for that generation.
   Mark revocation effective after both owners acknowledge closure or exact
   death/drain is proved. Loss of the control descriptor also closes native
   room traffic. After portal restart recheck the grant and live cohort.
   After supervisor or worker loss require fresh owner proof and streams.
   A changed cohort needs a new grant. Preserve accepted journal events,
   and fence pending peer-triggered work at revocation. Chat recovery never
   starts or resumes a worker.

**Delivery and history.** Catch up public messages by native stream ID and
last durably accepted sequence. Suppress duplicates and show a retention gap
or a new stream. A private send requires current connection, generation,
identity, peer and membership. Keep local admission, written chunks, server
acknowledgment and recipient/model consumption distinct. Retain partial or
uncertain sends for inspection. A reconnect cannot resend them. Only formal
Assign and Report can deliver an assignment or accept its result.
[Catch-up](https://github.com/vpsfreecz/snajpagent/blob/28346001/design/irc-chat.md#irc-wire-behavior) · [Send outcomes](https://github.com/vpsfreecz/snajpagent/blob/28346001/design/irc-chat.md#durability-bounds-and-failure-semantics)

**Typed live IRC, 0 and 4.** 4 uses the existing SV/1 state catalogs and
controller `submit` with exact current operator channel/query route, ID and
receipt. No commands, draft edits, agent or connection-event writes. A
diagnostic can follow partial admission. Keep it private and claim only
proved local effects. Independently recheck read/send grants, cohort and
route through publication or issuance. Keep native selectors in the adapter.

0 adds one passive SV/1 `{type:"irc_read",session,instance,watermark,route,before}`.
Return `{type:"irc_read",status:"ok",session,instance,watermark,route,rows,next_before,more}`
or `{type:"irc_read",status:"unavailable"}`. Use the exact state selector and exclusive journal
sequence (0 starts at W). One bounded reverse page in chronological order,
advancing by examined records even on sparse pages. Keep existing byte,
event, reply and deadline bounds. Reuse `snag_session_each_event_reverse`,
`snag_irc_event_record_read` and `history_conversation_matches` for the
admitted endpoint and case-mapped room across identities, or exact query
connection, conversation and local identity. Rows are
`{seq,kind,stream,sequence,nick,text,direction,send_id,state,gap}` with native
event, direction and delivery names, integer counts, empty strings/zero for
absent values and a boolean from native history-gap classification. Deduplicate
public chat by stream and sequence. Keep delivery transitions distinct.

Use the live original managed writer itself to protect this separate read.
Pin committed W, instance and route before and after the serialized page.
For key-only launches build from the complete immutable original retained
snapshots via `snag_secret_set_build_retained_until` with `checked_config`,
no unresolved source and every credential used through W covered. Apply
`snag_vm_terminal_preview` including rescan to whole chat nick and
message/notice text before release. Other events carry fixed metadata only.
Mixed requires continuous producer coverage from launch including subscription,
every attempt and renewal through W. Current IRC teardown loses that union,
so return unavailable until the integrated producer retains it for known
IRC activity. Never reconstruct from current auth, bypass teardown or rearm
rollout. Hold on source loss, ambiguous append, stale W, malformed evidence,
restart or unsupported peer. No new persisted IRC proof, raw journal fallback
or IRC body in rollout. Cover masked chat, crossed query/room, sparse paging,
gap, changed W and mixed erasure.

**First native unit, private custody.** At `1b849a83` a local supervisor
can identify its [fresh writer](https://github.com/vpsfreecz/snajpagent/blob/1b849a83/design/session-view.md#private-managed-new-startup)
only after launch. It needs to give that same terminal two connected streams
later and withdraw them without a listener or reattachment. Start in Linux
`src/irc_runtime.c` and `src/irc.h`. Share `irc.c`'s opaque endpoint check
through `irc_internal.h`. Give the caller a nonblocking receive and release
operation for one inert pair. Document it in `design/irc-chat.md`. This
unit needs no profile, app or launcher edits.

Use one inherited same-user Unix `SOCK_SEQPACKET` socketpair per writer.
Allow one outstanding transfer. Process one bounded, versioned record per
dispatch with nonblocking replies. The writer registers its session and
SV/1 instance on this channel. Require `SCM_CREDENTIALS` from the creator
on commands and from the actual writer on registration and replies.
Bind an offer to that registration, an increasing transfer number,
host or client side and exact opaque endpoint. Only an offer carries rights.
Check exactly two distinct connected Unix streams before acknowledging
custody. Return their ordered `fstat` device and inode pairs. Hold both
without IRC I/O, history, routes or sends. An exact release shuts down and
closes both before acknowledging. Reject stale, duplicate, malformed,
truncated or extra data, including rights on other packets. Account for
every installed FD even on refusal. On protocol error, EOF or failed reply
retire the control and pair. Never close an alias of the live writer lock
during refusal. `store.c` uses process-wide `F_SETLK` via `platform.c`.
Defer disposal of such a stray FD until the writer releases its lock.
Use a forked recipient in `tests/test_irc.c` for both sides, wrong sender,
wrong session or instance, stale release, malformed ancillary data, lost
reply and a fresh transfer after clean release. Assert zero traffic and
baseline descriptor counts after cleanup.

**Shortest real proof.** Sequence the writer integration after implementer2's
overlapping profile edits in `src/app.c`, `app_internal.h`,
`design/session-view.md` and `tests/test_history_helper.py`.
Add one explicit private trailing
`--irc-control-v1` on Linux VM fresh `--internal-managed-new-v1` only.
Without the flag ignore ambient FDs. Refuse an unsupported opt-in before
launch. Validate FD 5 and set close-on-exec before
[`snag_session_process_start`](https://github.com/vpsfreecz/snajpagent/blob/1b849a83/src/session_host.c#L219-L269).
It forks without exec. Close the frontend copy immediately and all copies
on setup failure. Leave FD 4's separate owner use and FD 3's single SA/5
READY then EOF intact. Register from `run_owner` after that report without
waiting for a reply. Neither registration nor READY admits chat. Keep the
initial Submit hold. Accept offers and activation only at the idle engine
boundary after that input, with no pending turn or input. Only the supervisor
can establish both durable Ready proofs.

In `src/ui.{c,h}` include control readiness in `poll_action`'s existing engine
wait after queued-action checks, preserving deadlines and wakeups even with
zero endpoints. The engine alone receives packets. Service loss first in
idle, active and external pumps, even with automatic work held. Reuse
`managed_new_frontend` and `managed_new_observer` with a disposable launcher.
Match credentials to the child and view, close the PTY master, wait for
frontend exit, recheck the same instance and commit the original input.
Offer and release on that detached writer. Prove zero role bytes and no
extra events, unchanged writer lock and provider count, both roles shut with
retained copies, and no leak to exec. Cover bad FD, early offer, crossed or
extra rights, missing reply, EOF, exit and ordinary launches. Keep this
custody checkpoint private until activation and loss are proved together.

**Activation and loss.** Only an exact activation of the held transfer
can move both FDs once into `snag_irc_attach_streams`. Use the caller's
fixed room and nicks from the verified configuration. Select stream-only
behavior before role loading, open empty with `snag_irc_open_managed` and
bind conversations before attachment. Keep file and CLI network roles
off. Derive `networked` from attachment. Guard reload, slash and
`app_provider.c` topology tools, including removal. Distinguish attachment
from both roles joining. Partial activation can already have emitted bytes.

While active the only next command is release. Let the existing IRC owner
borrow the control FD for polling only. In `irc.c` give control readiness,
hangup and error priority over simultaneous role I/O in `snag_irc_core_tick`
and recheck before each nonblocking read or write, including after callbacks.
Leave the packet unread through removal so the stop stays visible. Check
loss before queued commands and acknowledgments too. Use `close_streams`
before disconnect callbacks, then stop polling the control while servicing
retirement. Keep `request_owner` and mailbox drains live through join. Fence
new sends, pending mentions, steering and replies before draining accepted
events. Check again before `snag_app_irc_take_pending` or admitting steering.
Use `snag_irc_remove` on the exact side and endpoint outside callbacks,
or `snag_irc_close` on failure. Keep the control FD valid through join.
Never wait for the engine from a callback holding its mailbox mutex.
Acknowledge release only after cleanup. Require a new offer after clean
removal. Control loss disables further transfers on that writer.

Keep `app_resume.c` options at no listener and no clients. Never turn opaque
snapshot history into launch arguments or rebuild pending work from those
streams in `app_events.c`. Preserve ordinary TCP and Resume. Hold supervised
Resume before exec. Prove actual role registration and traffic, simultaneous
loss and queued output, blocked admission, busy revoke, old-route rejection,
saved history without reactivation and zero trap-listener traffic. Protected
direct responses exclude networking and IRC context. Preserve the gateway
proof and require separate writer and history coverage before exposure.

**Later pairing.** Repeat with actual PTY writers through
`ownerlaunch/{launch,process}_linux.go` and `supervisor/{workers,worker_server}_linux.go`.
Preserve comparable owner receipts. Installed `supervisor_linux.go` supplies no `admitMember`.
Member v2 uses ordinary `--name`, while `ManagedNewV1` is fresh lead only.
Prove a compatible fresh member launch separately. Keep the control with
the original supervisor outside the comparable owner receipt. Require compatible
immutable launcher, supervisor, both writers and retained readers before
opting in. No retrofit, fallback or automatic restart. Preserve
`team/<32 lowercase hex>` byte for byte. Fence older readers before writing
another namespace. Never dial an opaque endpoint. The Team owner supplies
the grant in `teamruntime` and `libexec/dev-session` after actual Add and
Ready admission.

**Focused proof.** Run
`go -C portal test -mod=readonly ./internal/snajpruntime/{ownerlaunch,supervisor}`
normally and with `-race`. Reject frontend or substituted senders, failed
Ready sync, stale Add, one missing acknowledgment and supervisor replacement.
Prove no leaked descriptors, extra launches, inputs or grants and unchanged
lead-only behavior. At native pairing retain `tests/test_irc` and
`tests/test_irc_{hosted_channels,connections}.py` coverage. Add managed
PTY, trap listener, saved roles, idle control loss, busy revoke and
tool-exec controls.

**Disposable installed acceptance.** Use two actual native workers, a test
provider outside the unit, and a foreign Team under the same UID. Check zero
connections and IRC-triggered turns without consent. Enable the exact pair,
exchange public and addressed private messages, and observe a model request
from each owner reaching the provider. A foreign worker and a same-unit tool
child must receive zero descriptors, room bytes or history. Test portal
restart, reconnect, retained replay, forced gap and lost acknowledgment with
one admission per event and zero duplicate sends. Revoke during traffic,
replace a member and prove the prior route and saved roles cannot reconnect.
Exercise supervisor loss with chat held until fresh custody. Count zero
formal assignments or reports caused by IRC. The synthetic v2 launch and
native adapter fixtures precede this installed test.

## Goals

Build on the goals initiative's shared GoalRead, GoalWrite and Stop contracts,
intent and draft guards, event invalidation, goal UI and exact-lead automatic
policy. snajpagent owns goal state and continuation. Add typed read and mutation
operations over its goal controller, using retained goal ID and revision to
reject stale edits. Keep the existing Codex singleton operation compatible.
Extend the common goal view to show and address multiple native goals and handle
optional accounting explicitly. Snajpagent's operator replacement creates a new
goal ID and its cancellation retains history. Preserve those distinctions in
the common workflow. Full parity for token budgets and accounting requires
native snajpagent work. Plan that work as part of goals parity. Until it ships,
declare budget and accounting capability separately and hide the unavailable
controls. Align accounting scope and exhaustion behavior with the goals
initiative before enabling those controls.

Automatic maintenance is separately opted in for the exact lead and takes
effect at a proved owner-policy boundary. Apply the goals initiative's ownership,
amendment, opt-out and no-auto-resume rules at the native mutation/continuation
boundary. Gate both user and model paths. Pause before interrupting on Stop and
report a partial result if either step fails. A fork may retain copied history,
with goals inactive until explicit user action. A goal finishing leaves the
development session open. Match absent/unsupported/failed reads and permission
boundaries across adapters.
[Shared goals contract at the inspected goals branch revision](https://github.com/aither64/codex-web/blob/0c261a3ff87ebaa6c76f08dc4d4651723c71774c/conversation/backend/goal.go)
[Native goal design](https://github.com/snajpa/snajpagent/blob/1cb45b3babaa068cf8aba507ddd1a8508807423e/design/goals.md)

### Typed native goal reads and an exact operator edit

**First pairing after native review, implementer2.** On dev-workspace
`1b22c698` consume the ordinary live owner's `7ba8f9f8` reads as retained
in `f9566bf6` on native `16605a93`. In `portal/internal/snajpruntime/sessionview`
add `goal_read_linux{,_test}.go`. Use the caller's attested `Client`,
`begin`, `send`, `expect`, `decodeObject` and existing fragmented frames.
Expose `ReadGoalPage(ctx, scope, after)` and
`ReadGoalField(ctx, scope, id, field)`, one exchange each. No controller, polling,
eager field fan-out, journal read or new transport. In `client_linux.go`
and the `state_linux.go` comment account for goal observations when
`goal_read` **or** `pause_active_goals` is advertised. Check each operation's
own feature before sending. Managed New advertises neither new operation.
An active count of zero cannot establish an empty directory.

**Read and identity.** Use the live engine's committed `session.goals`. The
goal ID is the full native 32-lowercase-hex ID. Scope it to the retained
session/member and native session. Scope each observation or write additionally
to the current native `instance` and `goal_set_revision`. That revision starts
at the restored frontier and advances after every committed `goal_*` transition
and each goal-associated `turn_started` that updates goal counts. It detects
pause/resume and lock/unlock ABA. The row's `revision` is a wording counter.
Neither it, a timestamp, objective equality nor the legacy last-event scalar
is a lifecycle CAS. An unrelated goal change may conservatively stale an edit.
[Reducer directory and legacy restore](https://github.com/vpsfreecz/snajpagent/blob/2c3ce2674d2221792be08dc41b00a8e46156d830/src/store.c#L844-L879) · [Committed revision](https://github.com/vpsfreecz/snajpagent/blob/2c3ce2674d2221792be08dc41b00a8e46156d830/src/app.c#L564-L581)

- Freeze `State.ActiveGoals.Owner` and its set revision from the initial
  observation. Reuse them across calls even if a state push intervenes.
  `NextState` waits for unread state. Never wait for a push per page.
  Start `goal_read` with `after:null`. Follow only `goal_page.next` in
  insertion order. Non-null next equals the last ID of a full 64-row page.
  Reject a repeated cut, duplicate page IDs and mixed scopes. Validate all seven
  row fields including positive wording revision, nonnegative turns, lock,
  nullable parent and replacement IDs and the six native statuses including
  completed, cancelled and replaced. Preserve signed-64-bit range exactly.
  Only a successful empty first page with null next proves absence.
- Match the closed reply type, owner and status. Success requires the exact
  revision. On a newer observation or `conflict`, discard the traversal,
  preserve drafts and restart from page one with fresh scope. The
  five-field error envelopes carry the
  current revision and no payload. Keep missing ID, invalid input, unsupported
  capability, unavailable owner and malformed evidence distinct. Reject a
  foreign owner. For `goal_field` success match the exact ID and field.
  Preserve literal UTF-8 bytes up to 1 MiB for objective or 64 KiB each for
  blocker and wait, within the existing frame/message limits. Explicit null
  means absent blocker or unspecified wait (including legacy). A missing
  property or null objective fails. Never trim, truncate or infer a target.

Use the existing Unix peer for focused normal/race tests of these shapes,
read-only and older pause-only capabilities, stale continuation and field,
interleaved state, cancellation and malformed/oversize fragments. Pair the
Go client with the reviewed native `tests/test_session_view.py` directory
case on a disposable owner. Prove 64+4 rows, lineage, maximal escaped text,
null versus missing, CLI lock invalidation and unchanged journal, controller
and provider count during reads. No managed launch or shared pin needed.

**Shared consumer.** The handler and adapter use the optional
`backend.GoalDirectoryReader` from codex-web `c13ff0a5`. It neither
requires nor replaces the singleton `GoalReader`.

**1. Negotiated GET, implementer1, `7c5646e7`.** In `conversation/goal.go` branch
after origin, fresh resolution, Verify and `Capabilities.GoalRead`, before
requiring singleton support. Preserve plain GET and POST bytes and
behavior, both Codex adapters, `SameGoalIntent`, the absent-create guard,
Stop and drafts. Add only these bodyless `GET .../goal` forms.

| Query | Successful JSON |
|---|---|
| `view=directory` | `{scope,goals,next}` with a non-null array |
| `view=directory&cursor=C` | Same shape and scope, in native order |
| `view=directory&scope=S&id=G&field=F` | `{scope,id,field,value}` matching that selection, including explicit null |

Bound the raw query to 1 KiB before parsing. Reject duplicate, unknown,
empty, malformed or mixed arguments and any read body or transfer coding.
Require 1–256 `[A-Za-z0-9_-]` characters per token in both directions,
the exact ID and `objective|blocker|wait_for`. Use only
`Operations.GoalDirectory`. Check `GoalDirectoryPage.Valid()`, reject an
empty later page or repeated cut and emit null for end and absent lineage.
Rows contain only `id`, `status`, `revision`, `locked`, `turns`, `parent`
and `replacedBy`. Use canonical decimal **strings** through
9223372036854775807 for both counters, including turns `"0"`.

Metadata works alone. Require a request-scoped
`BackendTarget.PresentGoalField` (`conversation/backend.go`) before a
field read. The reader checks exact field access before fetching. Pass
context, trusted Identity, scope, ID, field and nullable value to the
presenter returning `(*string, error)`. Emit only its independently
approved projection. Apply `GoalDirectoryField.Valid` before and after,
preserving nullness. No raw default or fabricated null. Recheck context
before writing. The adapter must recheck admission on return, including
an exact miss, and retain publication authority through target Release.

Use 403 for denied access, 400 for bad arguments, 501 `goal_unsupported`
for missing support and existing 503 disabled/unavailable codes.
Map `ErrGoalStale` to 409 `goal_stale` and only a current, addressed
`ErrGoalMissing` to 404 `goal_missing`. Preserve opaque resolver denials.
Use fixed diagnostics even in logs. No fallback or automatic retry.

Use `createConversationClient`'s `goalPage({cursor,signal})` and
`goalField({scope,id,field,signal})` in `conversation/assets/conversation.js`.
Keep `7c5646e7`'s string checks before comparing IDs or scopes and its
cancellation checks before error mapping or presentation. Never convert
decimal strings through Number.

**2. Private projection, implementer3, `64946a36`.** In dev-workspace
`portal/internal/web/snajpagent_goals_linux{,_test}.go` the reader uses
`5f334673`'s four sessionview files replayed as `b57f9321` on `fd34ae71`.
The ordinary native fixture used a disposable module override to
`c13ff0a5`. The tracked pin on this base is `438dea11`.
The caller supplies the exact trusted Identity, session/member incarnations,
audience, private field permission, passive client and peer/read recheck.
Compare identity before use and recheck through return. Per request allow
one fresh hello and initial `NextState`, then one typed page **or** field.
Require `goal_read`. The matched revision fixes the observation. Reject
newer observed state or owner loss. No idle gate, controller, push wait
for an unchanged revision or field fan-out. Close on all exits.

Derive scope as a process-keyed MAC over the unambiguous identity above,
generation, grant lifetime, native session, instance and set revision.
Encode only the last ID from native Next and a distinct MAC over scope
and cut in the cursor. Use strict unpadded base64url and a stable key
across requests. Recompute from the fresh observation. Reject foreign
Identity before use and stale tokens before the typed request. Map native
conflict to stale and uncertain evidence to unavailable. Preserve
unsupported and exact missing. No routing data in URLs or durable state.

**First user-initiated read, private.** Use `64946a36` with a disposable
override to `7c5646e7`. No new shared API or installed grant. Two parts
can start independently in `portal/internal/web`.

* **3, actual pair.** In `snajpagent_goals_linux_test.go` reuse the Unix
  peer and `goal_browser_test.go`'s httptest and shipped module pattern.
  Repeat with the real `DialWithPeer` in the disposable
  `TestDisposableNativeGoalRead` overlay. Keep
  `/tmp/snajp-goals-projection.jNFpf3RG/real_fixture.py`, the attached
  `f9566bf6` owner and CLI checkpoint. Drive
  `createConversationClient({id: slug, ...})` through
  `conversation.NewBackendHandler` to the real `snajpagentGoalDirectory`.
  The private resolver matches the exact lead, method, operation and
  audience, supplies Verify, GoalRead and Release, and counts reads.
  Keep the native socket, identity and grants server-side.
* **5, existing view.** In `static/goal-ui.js` and `goal_browser_test.cjs`
  add a read-only directory mode selected by capability. The singleton
  strip hides without an objective and its close handler clears edits.
  Reuse the strip, dialog, status, Close and focus return without entering
  that editor. Show a neutral Goals button. Opening requests one page.
  Show full IDs, status, lock and lineage in native order. Next replaces
  the page at the same scope. Keep one page, its cut and at most one
  selected field. Preserve decimal strings. No counters, automatic
  refresh, Stop inference, mutation, storage or draft changes.
  Mount once on fresh DOM. Regrant after field retirement requires a newly rendered dialog, never a second mount in place.

After the Send changes, 5 shares the controls with the protected shell
via `server.go` page data and `templates/session.html`. Distinguish
directory and field support from singleton `GoalReadSupported`. Default
both off. In `static/app.js` mount inside `mountProtectedLeadConversation`,
which bypasses ordinary goal setup. Supply only the negotiated methods
from the shared client. Its fetch must return a Response, bind the same-origin
goal GET and `X-Workspace-Conversation-Scope`, refuse redirects and use
no-store. Keep that header distinct from the goal set scope. Update
affected asset versions together. With no grant or older assets omit
the action. Leave ordinary Codex reads, sync, drafts and writes intact.

Use the goal deadline and one abortable request. Check the original
conversation, dialog epoch, scope, cut and selection on completion.
Clear and abort on close, hide, pagehide, replacement or lost authority.
Retire the whole view on conversation retirement. A stale set clears
only the directory and offers a fresh first page. Distinguish an empty
page, missing ID, null field and unavailable read. No automatic retry.

**First field presentation.** Only an explicit field selection may call
`goalField`. In the private pair authorize the exact fixture identity,
scope, ID and field before and after the read. Have `PresentGoalField`
independently match the seeded value and return approved literal text
or the proved optional null. Render with `textContent`. Deny an unmatched
value. Prove a private canary never reaches HTTP, DOM, logs or drafts.
Keep wording out of state pushes, event streams and errors.
For managed wording require independent protection of the entire selected
value at that owner and set revision, including source and secret coverage.
Direct-turn receipts exclude goals. Until proved, omit both field controls
and presenter, so even a crafted request fetches no field.

**Acceptance.** Join 3 and 5 in the existing `PORTAL_BROWSER_TEST=1`
Chromium path. In `goal_browser_test.go` use the private resolver and
a fixture-only protected landing and transcript. Load the shipped app
and goal GET unchanged over test TLS. Click through 64+4 rows and
select the blocked child's objective. Exercise actual CLI
lock invalidation of both old tokens and fresh locked display. Keep the
adapter controls for maximum escaping, null and genuine missing. Count
zero goal calls on mount or transcript refresh. Require one hello/state
per admitted action, at most one typed read, no field read on page or
pre-fetch denial and no provider, journal or controller effect. Run Web and
sessionview normal/race plus `TestGoalViewProjectionAndBrowser`. Cover
crossed grants, cancellation, late results, unchanged Codex drafts,
keyboard and touch. Retain 1's shared Go/race and client contracts.

**Before installed metadata.** 1 checks the exact shared dependency and
asset pairing before a real pin. Native `src/app.c` disables `goal_access`
for managed owners. In `src/ui.c` and `src/session_view.c` that switch
supplies the snapshot and enables both passive fields and, with turn
input, replacement. Qualify passive access separately on the actual
owner, including who may read raw fields over its socket. Require
`goal_read` without enabling `goal_replace`. An active count of zero
cannot substitute. Keep the current paired package unchanged.

5 extends `snajpagent_history_linux.go`'s existing dispatch and resolver
before ordinary routing. Admit only the canonical lead's scoped, queried
GET to `/codex/conversations/<slug>/goal` under a distinct current
GoalRead grant. Leave query validation to the shared handler. Reuse
`openProtectedHistoryLead`'s transition then existing runtime SH, exact
Ready custody, sensitivity, lifecycle and package checks. No transcript
pin or helper. With 3, make the final owner, pair and grant checks under
publication exclusion while the passive client is still open. Recheck
the same peer after waits, then close. The typed reply fixes the observed
revision. Hold exclusion through bounded flush and Release. Withdraw
and clear on grant loss or rollback. No migration.

**Installed ingress.** Guest `08bc8243` and app `56f75aa8` share
`nix/host-module.nix:643–678` and `portal/cmd/workspace-portal/router.go:83–127`.
Pinned nixpkgs `a5cc6f2c` offers h2 and HTTP/1.1 over TLS. After Basic
Auth nginx 1.30.4 strips Authorization, sets Host and proxies HTTP/1.1
to the router socket. Request buffering defaults on with a 16 MiB
limit. `proxy_buffering off` and the one-hour upstream read timeout
concern responses. The router redirects aliases and reserializes the
canonical request over HTTP/1.1 to `portal.sock`. Local staging budgets
start inside Web. Admission through flush ends at that socket. Neither
proxy delivery nor browser receipt follows from it.

Keep the existing route. Transfer coding is per hop. Once nginx has
validated and fully received the request, it may dechunk an empty GET
or supply a length for a chunked HTTP/1 POST or an h2 POST without
a declared length. Require the
actual HTTP/1 request at Web to have no transfer coding or Expect,
a bodyless GET or a fixed POST of 1–121,024 bytes staged exactly once
before resolver locks. Keep 5's deadlines, audience and grant checks.
No framing header, host cutover or change to ordinary routes.

Before exposure reuse `nix/tests/host-module-idempotency.nix`'s
authenticated socket fixture. Negotiate each ALPN and count first
upstream bytes separately from complete requests. Hold back the final
HTTP/1 chunk or fixed byte and h2 END_STREAM (GET with omitted or zero
length, POST even after all declared bytes). Require no forwarding
until completion. Check stripped credentials and exact HTTP/1.1 framing
and bytes on valid completion. In `router_test.go` reuse the Unix backend
with real HTTP input to check Host, query, Origin, scope and Send frontier
through to Web. Require one dispatch for a valid admitted request and
zero protected work or disclosure on malformed framing, pre-completion
reset or timeout, delayed nonempty GET DATA, or local ingress refusal.
Reuse the local chunked, Expect and size boundary controls. Keep exposure
closed if completion is unproved. The two successful `662375a6` reads
prove neither negotiation nor these cuts. Reuse the next registered
guest's normal browser requests. Keep paging/Send on `438dea11` separate
from disposable `93424543` provider and directory checks.

**Standalone edit only, separate from the read pairing.** The closed
`goal_replace` request carries
`id`, bound controller `generation`, exact `session` and `instance`,
`goal_set_revision`, `goal_id` and literal `objective`. The ID is a fresh
native request ID, separate from the goal ID. The trusted operation fixes
the actor to `user`. Session routing, role and authorization come from custody. Validate
nonblank UTF-8 against the current native byte limit without slash-command
parsing. At the engine, check the exact ID, unfinished/unlocked state, idle
and absence of competing admitted work or execution holds. Serialize the
revision check and the ordinary `goal_replaced` append against other engine
work and controller release. Record old/new IDs, resulting revision, event
sequence and verified boundary after durable acknowledgement, before rendering.
An identical objective after all checks yields a verified no-op on the same
ID. The replacement retains the applicable active/paused/blocked state and
blocked dependency. Preserve other goals, existing queue, drafts and Stop
holds. A wording save must not rearm suspended execution.

At `f9566bf6` the replacement starts unlocked with wording revision one
and zero turns. Never map this operation to a managed edit, even with no
visible usage. It cannot prove lifetime accounting, policy, lock and Stop
continuity. Require an atomic native transition preserving the
[managed invariants](#managed-goal-authority-continuation-and-accounting)
through replay before enabling edits. No repair append or reinterpretation
of old records. A future shared edit also respects the 4,000-scalar limit.

Bind the request ID to operation, original session, instance, revision, target
and exact objective. Native duplicate comparison precedes mutable checks.
For a later ordinary Go caller follow `select_primary_linux.go` and the
shared pending slot. Retain Pending before same-client Await. After loss
use only passive `receipt` on the original live owner with the original ID,
operation and expected owner, revision, goal ID and literal objective SHA-256.
Generation guards dispatch and is absent from the returned expectation.
Committed requires a distinct child and `goal_replaced` sequence equal to
the new set revision within the verified watermark. No-op keeps ID and
revision with zero sequence and empty event. Separate pre-admission error,
scoped rejection, scoped unknown and bare miss. Never replace stronger
proof with a miss. A restart, fork, matching wording or lineage cannot
attribute the event to that request. Keep uncertainty and draft until
reconciled or a fresh read and explicit new decision. No automatic replay.
Later create still compares the observed set and allocates a fresh ID.
Clear retains the cancelled row. Only explicit Resume may rearm held work.

### Managed goal authority, continuation and accounting

**Integrated callers.** Use native `38252bcf` plus Fork, dev-workspace
`3471a8aa` and the shared directory writer and assets at `e10745b6`.
This supersedes the directory-only limit below for capable managed leads.

* **Owner proof.** Both old launch markers promise lifetime automatic-off.
  Preserve them, ordinary `goal_replace` and unselected launches. Freeze
  `--goal-policy-v1` on qualified lead launches independently of consent,
  after optional primary selection and before optional IRC. Exclude member
  tools. Require `goal_read`, `goal_mutate`, `goal_policy` and inner SV/1
  `managed_goal_policy_v1:{selectable,policy_generation,enabled,phase}`
  in place of either old marker. Match the fixed selection boolean to
  launch custody. Fresh New starts at `0,false,active` (manual only),
  resume and Fork at `0,false,held`, unarmed. Verify on the actual writer
  before detach and on a fresh `ConnectView` with peer, cgroup, executable,
  boot/start, lock and authority rechecks before use. Publish phase changes
  even at unchanged W (`ui.c` currently skips equal sequences). Reject
  missing, conflicting or regressing proof. Preserve guarded selection.
* **Directory.** Keep `goal_read` and its seven-field default. On this
  pairing request `accounting:true` to add `token_budget,tokens_used,active_ms`
  per row and distinguish `usage_limited,budget_limited`. Use nonnegative
  signed-64-range integers, positive budgets, null for unlimited budget
  or unknown usage/time. Omit the whole trio for unknown legacy budget.
  Advance set revision on every visible directory change. Keep `goal_field`
  for complete producer-checked unchanged text only. Bind the Web scope
  to the existing audience, grant, live lead, set and policy generations.
  Require independent field, write and policy rights and the full original
  objective at that scope for Edit. Reuse Direct's exclusion, withdrawal
  and publication checks. Keep Codex's singleton route unchanged.
* **Controller grammar.** Both requests require exactly
  `{type,id,generation,session,instance,goal_set_revision,policy_generation,action}`
  plus the fields below. Use distinct 32-lowercase-hex request IDs and
  current controller generation. Both revisions are nonnegative integers
  through INT64_MAX. Recheck both revisions and rights at the
  engine under admission. Follow `select_primary` for the one pending slot,
  Await and passive `receipt` by original ID on the same live owner.
  `result` has `{type,id,status,operation,expected}`. Operation equals type
  of request. Expected echoes all request fields except `type,id,generation`,
  replacing present objective with `objective_sha256` of literal UTF-8.
  Compare operation and expectation before mutable checks. Reject a changed
  duplicate without disturbing the original. Pending has no other fields.
  All terminal replies add `draft_cleared:0,seq,event`. Rejected and scoped
  unknown have zero sequence and only a fixed reason in event
  (`conflict|missing|busy|unavailable|unknown`). Keep pre-admission error
  and bare three-field unknown miss distinct. Neither a miss nor later
  matching state proves a mutation. Preserve uncertainty and drafts,
  never replay an unknown write.
* **goal_mutate.** Create requires objective and omits `goal_id`. All other
  actions require that exact ID. Edit takes `objective` or `token_budget`
  or both. Budget on create/edit means default/retain when absent,
  unlimited for null, else a positive integer. Pause, resume and clear
  take neither. Use the shared validated wording and native byte limit.
  Share CLI semantics. Map `create|edit|pause|resume|clear` respectively to
  `goal_started|goal_reworded|goal_paused|goal_resumed|goal_cancelled`.
  Commit wording and budget together. Permit identical wording in the
  extended event only for a budget change, without advancing wording
  revision. Preserve locks, lineage, usage and turns.
  Committed and noop add exactly `goal_id,goal_set_revision,watermark`
  with verified `{seq,end,sha256}`. Create allocates a fresh ID, otherwise
  echo the target. Commit requires the mapped event and
  `old revision < seq = new revision <= watermark.seq`. Noop keeps ID
  and revision with zero sequence and empty event, never on create.
  Return the applied ID and resulting opaque scope via `GoalDirectoryWrite`.
* **goal_policy.** Add only boolean `enabled` (desired) for
  `hold|install|activate`. Hold compares current owner-local generation N,
  fences admissions and revokes existing arms before acknowledging
  `held` at N+1, without wrap. Install requires that held choice and
  generation and yields `installed`, still fenced. Activate requires that
  installation and yields `active` at the same generation. Only active
  plus enabled permits automatic maintenance. Each successful phase returns
  `committed` with zero sequence, empty event, unchanged `goal_set_revision`,
  W in `watermark` and the resulting `managed_goal_policy_v1` object.
  This acknowledges live state only. Use hold also for revocation before
  authority changes. A later hold invalidates all earlier activation rights.
* Under runtime EX before opt-in's first Submit or an idle change, allow
  policy control through the initial input fence without consuming it.
  Hold, save the exact choice pending in unchanged `GoalPolicyStore` schema 1,
  pause any active set with the existing exact receipt, then install at
  the resulting revision. Recheck the live installed tuple, idle, preference
  and authority, sync pending clear, then activate and freshly confirm.
  On loss use passive lookup and fresh state. Only the exact live phase,
  owner, generation and choice prove current policy. A hold before pending
  leaves the saved choice authoritative. Reconcile explicitly with a new
  hold if needed. Pending, missing proof or a nonactive phase fences Send,
  Resume and scheduling even after a crash. Restart requires fresh installation.
  Keep passive reads, safety pause and Stop available throughout, including
  true opt-in. Never clear Stop or arm on policy changes or reattachment.
  Check live execution rights at tool mutation, scheduling, transport and
  retry. Only authorized create or Resume arms eligible work. Keep manual
  control when off, the CLI attachment lease and Web authority surviving
  release of its issuing controller.
* **Accounting.** In the native reducer and checkpoints carry the frozen
  membership below and fold usage incrementally at committed response
  boundaries. Record attempt coverage and monotonic active milliseconds
  per turn as deltas at response and close, excluding inactive waits.
  Preserve incomplete coverage on crash, retry or missing usage. Reuse
  the reported-work fold without replay on reads. Persist budget and
  limited reason. Enforce before tools and the next request, including
  quota instead of the current indefinite goal retry. Fence older writers via
  required journal features for new semantics. Keep legacy unknowns.
* **Goal-bearing Fork.** Keep v1 exact. For a nonempty directory use
  `snapshot:2` with the same protected pair and reply plus `snapshot:2`.
  Allow only verified goal metadata after its close through W. Under
  transfer and field rights read all ordered pages and complete objectives
  at one scope. Add `goal_set_revision` to `snapshot_ready` request and
  success echo, preserving quiescence and the final W comparison. Bind
  that revision and ordered rows into the sealed selection. FD 4 version 2
  adds exactly `goal_set_revision,goals` to v1. Each row has
  `{id,status,revision,locked,parent,replaced_by,objective,token_budget}`
  using source values and nullable links. Refuse missing coverage, unknown
  budget, bad lineage, changed W, child mask changes or excess seed bytes.
  Sequence-2 `session_forked` v2 retains those fields plus a fresh
  `child_id` in each row and top-level `seed_sha256` of exact FD 4 bytes
  matching retained custody. Replay by that map, remap all links, pause
  unfinished copies, retain terminal states and reset usage, turns and
  live waits before READY. Use the child's own revision and policy.
  In the v2 pager's `fork` request and echo substitute `seed_sha256` for
  `snapshot_sha256`. Verify the event commitment and recompute its existing
  pair digest. Keep inert proof and rows unchanged. Require that proof
  and fresh held-off child with zero active goals before publication.

**Earlier native baseline, directory only.** On an independent child of
`103ba53f`, a supervisor can follow manually started goals without taking
the terminal or reading their wording. In `src/ui.{c,h}` and
`src/session_view.{c,h}` give only the fresh native `managed_new_off_v1`
relay this additional access. Freeze page access separately from ordinary
`goal_access` at listen. Retain the immutable directory by reference with
its set revision at listen and state updates. Refresh must never grant access. Reuse
`goal_read` and the seven-field, 64-row page. Return five-field
`unavailable` for every well-formed `goal_field` before lookup. Neither
advertise nor admit `goal_replace`, even for a controller. Keep the engine
guard, ordinary fields and edits, older unsupported owners and Stop intact.

Extend `tests/test_history_helper.py` and `design/session-view.md`.
Both this base and `0c6452fe` already accept attached `/state goal add`
after committed initial Submit. In `managed_goal_controls`, refuse a
bound replacement before handing off to the PTY. Passively observe the
same ID blocked at one turn and completed at two after explicit Resume,
both with zero active goals. Require stale revision conflict, no field
bytes, no pending replacement and unchanged controller, journal and
provider count across reads. Retain detach, model denial and ordinary
`test_session_view.py` controls. Check a plain first pair in the detach
fixture. Reads preserve its bound. Goal events still break the protected
suffix. No rearming, policy acknowledgement or installed grant.

Keep the selectable branch and subscription proof separate. At later
pairing `64946a36` can omit the field callback and `b45a926c` its field
controls with `93424543`. No shared change. Keep managed edits held.
For continuity, `store.c:1688–1719` already replays user `goal_reworded`
on the same ID with turns intact. Token, time and budget continuity still
need proof. The native count advances only on participating goal turns.
Never reinterpret `f9566bf6` replacement receipts or sum lineage as usage.

**Policy inputs and ordering.** The landed workspace creation contract freezes
the accepted optional `automaticGoals` choice. A new Codex form may default
on. Omission on an older accepted request means off even after retry. The
snajpagent schema-4 preparation retains the optional choice. The first
text-only path accepts omission and false, freezes `automaticGoal=false`
in schema 6 and holds true before reservation. Schema-8 ready tracking, a successful
initial-input receipt and an owner socket establish different facts. None
acknowledges effective goal policy. A CLI-only creation starts off.
[Landed creation and policy](https://github.com/aither64/dev-workspace/blob/978489a13a98f7d506e5288627c6f59f786283f9/docs/automatic-goals.md)

| Boundary | Authoritative inputs and required behavior |
| --- | --- |
| Effective opt-in | Bind the accepted choice and current private preference to workspace, slug/incarnation, original retained root and exact current lead/member binding. Verify native session, live instance, executable/package support, managed socket and current execution rights. Reuse the workspace desired/pending/effective workflow. At an idle boundary fence all admissions, pause active goals before any load that can continue work, install the exact desired policy in the native owner, obtain a positive scoped acknowledgement and recheck identity, idle state and desired revision before clearing pending. A restart must prove or reinstall the current policy before the scheduler runs. Missing, stale, malformed or uncertain authority holds automatic work. An explicit retry reconciles the original choice. |
| Operator and model | Bind operator authority at the portal resolver and controller/CLI admission. Derive model origin from the engine's exact current lead, active turn and tool call. Goal history need not attribute creation: `goal_started` has only ID and prompt. Do not infer consent from an actor string, user-looking text, copied goals or a registered tool. With automatic maintenance off, ordinary tasks grant no implicit automatic creation. A direct operator action or a separately explicit authorized goal request retains its manual path. With opt-in on, interpret only an actionable request from this session's user. Quotes, peer/tool output and status questions alone authorize no creation or amendment. Apply the same rules in the dispatcher for built-ins, CLI and portal. Preserve existing locks, read-only/queue restrictions and completion/blocking guards. |
| Amendments | For an active unlocked ID, bind the expected objective, state and stable goal identity to the observed set revision. Recheck source user intent, active lead turn, execution rights and effective policy at append. For `extend`, append the full addition to the complete current wording. For `revise`, require an explicit correction/removal and preserve unaffected scope. Enforce the shared 4,000 Unicode-scalar and applicable native byte limits on new shared text, with no truncation. Identical wording is unchanged. Use the existing same-ID `goal_reworded` event with native model provenance for admitted active amendments. The ordinary model `rewrite` calls replacement and resets identity and counts; close that bypass for managed automatic maintenance. Preserve status, lock, budget, usage and turn count. |
| Completed or inactive goals | Identical wording is unchanged. For changed wording on a completed addressed goal, return the full reconciled successor proposal without mutation. A separately authorized create must recheck the original observation before using the proposal for newly requested work. The successor has a fresh ID and accounting, and uses the configured default budget unless the user requested another. Unrelated new work can add a separate goal. Refuse ambiguous IDs. Keep blocked, paused and limited work inactive until explicit user Resume. The model's existing `update_goal resume` and alternate command/tool paths must respect this managed restriction. Never complete unfinished work to recreate it. |
| Continuation, Stop and fork | At each actual dispatch, check membership, native active set, current execution authority, applicable manual or automatic authorization, queue/retry state and policy/Stop holds. Enabling or refreshing policy, attaching, reading and restarting never create work or release a Stop. While policy is pending, allow passive reads, safety pause/Stop and receipt reconciliation. Hold Send, Resume and automatic scheduling. Preserve legitimate manual goal control with opt-in off. Native startup currently derives `goal_armed` from active state, so fence managed resume and fork **before** entering that path. The destination creation owner reuses its accepted child ID, proves copied goals inactive before readiness or initial input and installs its own policy. A source receipt, generation or grant cannot authorize a child action. Goal completion leaves the development session open. |

[Native tool effects](https://github.com/vpsfreecz/snajpagent/blob/2c3ce2674d2221792be08dc41b00a8e46156d830/src/app_lifecycle.c#L604-L714) · [Native scheduler](https://github.com/vpsfreecz/snajpagent/blob/2c3ce2674d2221792be08dc41b00a8e46156d830/src/app.c#L7834-L7868) · [Landed amendment behavior](https://github.com/aither64/dev-workspace/blob/978489a13a98f7d506e5288627c6f59f786283f9/portal/internal/workspacecodex/goal_maintenance.go#L48-L115)

**Lead accounting decision.** Freeze the participating goals at
`turn_started`, matching native turn counts. Charge the lead turn's full
token usage and active time once to the session and in full to each of
those goals. If A and B participate in a 40-token, ten-second turn, each
gets 40 tokens and ten seconds. The session gets 40 tokens and ten seconds.
The per-goal counts overlap and must never be summed for billing. Changes
mid-turn affect membership on the next turn. Carry budget, usage and
turn count through wording edits, including a replacement that changes
the native ID. Separate workers keep their own accounting.
[Recorded decision](plan.md#decisions) ·
[Native multi-goal count](https://github.com/vpsfreecz/snajpagent/blob/2c3ce2674d2221792be08dc41b00a8e46156d830/src/store.c#L3468-L3498) · [Native response accounting](https://github.com/vpsfreecz/snajpagent/blob/2c3ce2674d2221792be08dc41b00a8e46156d830/src/store.c#L2984-L3019)

**After directory reads, reconstruct reported work.** On `103ba53f` a
native supervisor can recover session totals and current goal rows from
a checkpoint. Neither records who shared an earlier response. Add one
private, on-demand query in `src/store.{c,h}`, documented in
`design/goals.md`. Borrow the serialized native owner at the expected
session and acknowledged journal end (offset, next sequence and digest).
Use `snag_session_each_event` once from creation. Stage numeric results
until replay and the final boundary comparison succeed. Refuse pending
or faulted writers, stale cuts, unsupported history and overflow without
partial output. Response commits can leave the goal-set revision unchanged.
Accept older native records through the same reducer. Leave JSONL alone.
Keep this full replay off startup, append, paging and dispatch paths.
No new format, migration, checkpoint fields or SV/1 changes.

Give each `goal_started` one row with its original and latest ID.
Move the current ID on verified `goal_replaced`. Rewording keeps it.
At each `turn_started` freeze the active rows from the reduced directory
only for `input_kind=goal`. Other turns count only toward the session.
Apply each turn's count and usage once to the session and frozen rows,
even across a block or replacement. Mark an open turn provisional.
Rebuild from zero on reread. Extra storage scales with goals. Count
response starts and completions separately. Fold each `response_completed`
sequence once using `snag_response_usage_from_json`. Track each field's
known sum and coverage so missing values remain distinct from zero.
Derive measured uncached input per response only with valid cache and
input counts. Reasoning is part of output. Recovery adds no turn.
Unmatched starts, null usage and unrecorded transport attempts prevent
claims of complete cost. Wall timestamps cannot prove active time.

Extend `tests/test_context.c` beside `test_cache_accounting`. Start A
and B together, block and replace A before completion, then reword B.
Use 45 input, 10 cached and 5 output for that turn, then 7 for B alone,
3 direct and 2 shared after explicit Resume. Require uncached plus output
of 52 for the session, 42 for A's replacement and 49 for B across a
mid-turn checkpoint, reopen and reread. Keep replacement turns at zero
on edit. Cover two completions in one turn, failure then retry, four-key
usage, impossible cache, nulls, overflow, stale end and damaged replay.
Run `./tests/test_context` and `./tests/test_store`.
Serialize with Fork's later child store edits. Keep measured attempt
and elapsed-time evidence, budgets and managed dispatch separate.

The full budget package covers the lead's attributable work only, excluding
separate team members. The native session meter uses full reported input as
uncached when the cached figure is absent or exceeds input. Preserve that
distinction when deriving uncached input plus output. Reconcile missing
usage, retries, provider switches and elapsed active time through restart.
Preserve unknown fields, distinguish measured usage from any conservative
charge, and withhold further budgeted work if a limit cannot be enforced.
Omitted budget keeps the existing value on edit, explicit null chooses the
configured default or unlimited, and a positive integer selects a limit.
Persist usage-limited and budget-limited status with distinct reasons. At
exhaustion stop new substantive work for the affected goal, allow the bounded
same-turn wrap-up and charge its actual usage. Explicit Resume still checks the
remaining limits. The landed fixture crosses a 32-token budget at 40 and
finishes the same turn at 42 without another automatic turn. Add a two-goal
case under the accepted allocation, including one limited and one eligible
goal. Keep budget, usage and time controls gated until their evidence exists.
[Native budget fixture](https://github.com/aither64/dev-workspace/blob/978489a13a98f7d506e5288627c6f59f786283f9/portal/internal/workspacecodex/goal_budget_native_test.go#L479-L540)

**Ownership and verification.** One native implementer owns the first read and
replace package in `src/app_lifecycle.c`, `src/app.c`, the SV/1
`src/session_view.{c,h}`, `src/ui.{c,h}`, `src/term.h` and relevant internal
headers. Reuse `src/store.c`'s immutable directory and existing event.
Document the feature and locked-target limit in `design/session-view.md` and
`design/goals.md`. Lead allocates the native source/index window after the
overlapping settings changes. Shared collection/adapter work subsequently
belongs in codex-web `conversation/backend/goal.go`, `conversation/goal.go`
and dev-workspace's snajpagent adapter plus `portal/internal/web`. Keep the
landed Codex policy, Stop, provider and history owners independent.

Quick native checks use `python3 tests/test_session_view.py ./snajpagent`,
`python3 tests/test_multiple_goals_timers.py ./snajpagent` and
`./tests/test_store` in the fixture build. Verify two unfinished rows plus
terminal/replaced history, paged reads during a CLI attachment, escaped
maximum fields, revision change between pages, read-only denial of writes,
busy/detached controller, lock refusal, stale ABA, identical edit, and one
durable replacement with parent/child IDs. Inject a lost reply and repaint
failure, retry the same ID, restart and try a copied fork ID. Check native
replay and a predecessor reader. Run `make WITH_VM=1 check` after review.
Later shared checks use `go test ./conversation/...` in codex-web and
`go test ./internal/web ./internal/userstate ./internal/workspacecodex` in
dev-workspace's `portal/`. Exercise independent read/write rights, refresh
with a dirty draft, disabled/pending/opted-in paths, foreign lead and stale
turn, direct CLI/model bypasses, failed policy ACK, fork before readiness and
replay after budget crossing. The first native package depends on its source
window. Manual portal exposure also needs the shared collection, independently
authorized text projection and enforcement of existing execution holds. Automatic
maintenance additionally needs the accepted choice and effective policy supplier.
Accounting allocation is independent of the first operator read/edit release.

## Feasibility checkpoints

1. **Managed owner and dual access.** In an isolated host fixture, start two
   sessions with a fake provider and more than one worker/tool in one session.
   Verify ready/start/resume, cgroup and namespace membership, private scratch,
   native history, and control handoff. Submit from each client to one owner,
   detach during a turn, and restart the portal and owner separately. Check
   stale control, preserved drafts, and uncertain receipts. Try the supervised
   native owner first. If it cannot meet the contract, scope and prove the
   smallest managed-owner extension with both sockets.
2. **Providers and Daybreak.** Prove the existing credential and routing APIs
   with loopback fixtures, then check the actual gateway and the subscription's
   model/effort/Daybreak availability with authorized, harmless live probes.
   Verify one shared CLI enrollment, two workers using the store and refresh
   locks, and native per-call fallback using an ordinary availability failure.
   Prove the minimal native Daybreak extension and a gateway transport variant
   if required. Use this evidence before committing to the full implementation.

Continue if a bounded implementation path meets both checkpoints and the
required portal workflows in the table have a credible native or adapter path.
If a required behavior remains infeasible after the applicable prototype and
minimal upstream option, stop and record the failing case, evidence, and
affected delivery requirement. An unavailable account, endpoint, or entitlement
holds the corresponding checkpoint until it can be verified. Treat a successful
prototype or pilot as an implementation milestone.

## Implementation packages

| Package and source area | Depends on | Deliverable and checks |
| --- | --- | --- |
| Managed host and native owner, dev-workspace host module and snajpagent owner/SV/1 | Managed-owner proof | Package the supervisor, cgroup/mount unit, narrow launcher, versioned transcript and durable receipt support. Add the managed CLI attach command and expose the existing readiness/lifecycle path. Verify restart, exact-turn Stop, stale host/owner generation, scratch accounting, and descendant drain. |
| Providers, snajpagent auth/Responses and dev-workspace adapter settings | Provider proof and approved launch contract | Validate CLI enrollment and reload, profile selection, custom codex-lb, per-call fallback and effective Daybreak state. Run native fixture tests for both profiles, no duplicate tool effects, auth separation and unchanged primary after fallback. |
| Core portal and lifecycle, dev-workspace backend/session/web and shared codex-web operations | Stable owner, history, and receipt contracts | Wire New, Fork, plan handoff, history, composer, queue, Stop, attachments, settings, resource use, archive, revive and delete. Verify passive reads, permissions, stale targets, browser reconnect, restart recovery and retained-state compatibility. Scope shared changes to additive operations with Codex and snajpagent consumer tests. |
| Goals, native goal controller and shared codex-web and portal goals | Accepted goals initiative contract and native owner policy | Implement typed multi-goal operations, accounting and budget enforcement, exact-lead automatic policy, edit guards, and pause/Stop/fork behavior. Exercise the same policy with portal and CLI input. |
| Team and IRC, dev-workspace Team/Communication and snajpagent SV/1 IRC | Stable worker identities, permissions and owner receipts | Deliver member lifecycle, assignments, reports, monitoring and opt-in same-team IRC. Verify room admission, reconnect/catch-up, stale routes, retention gaps and separation from formal dispatch. |
| Package composition and rollout, workspace pin and applicable host config | Completed feature heads, quick checks and independent review | Run candidate integration tests in disposable state. Install the matching host prerequisite, select the user-profile package, and enable one workspace. Verify the full acceptance scenarios below before declaring delivery. |

### First independent host slice

The two-unit fixture establishes the cgroup and scratch primitives. Implement
the read-only sampling component in a new `portal/internal/snajpruntime`
package in dev-workspace. Its caller supplies the already-authorized host
invocation's cgroup directory and owned scratch roots. Keep host resolution,
authorization, cached display and lifecycle effects in their future owning
paths. The sampler reads bounded CPU usage, current memory and PID count, and
I/O totals, plus logical and allocated scratch bytes. Use typed values with
explicit unavailable or incomplete fields and an observation timestamp.
Count unique inodes across both scratch roots. Skip symlink targets and
mounts outside the backing roots, including same-filesystem binds. Bound the
scan and honor cancellation. Tests exercise representative counters and
unavailable data, sparse and hardlinked files, excluded subtrees, and limits
without real system services. Keep the slice internal to the new backend.
[Host feasibility evidence](feasibility-host.md)

### Native provider slice

The configured gateway passed the ordinary API-key `/v1` path. Use that
transport. Keep the optional Daybreak setting on an official subscription
fallback profile for qualifying availability failures. The site decides
whether to configure it.
Preserve the independent authorization/policy outcomes and leave the primary
route, native auth binding and ordinary unmanaged fallback semantics intact.
Require trusted authenticated capability evidence for the exact account,
model and effort. Serialize the requested option before computing the native
request digest. Keep requested, advertised and accepted status distinct from
independently observed treatment. Provide a redacted native observation for
the future portal adapter if the owner lacks one. Reuse fallback and auth
fixtures. Test that rejected, ineligible or unentitled attempts remain terminal
for this fallback, with no silent retry at weakened settings or duplicate tool
effects. Prove the versioned gateway profile and shared CLI refresh through
their established paths. No gateway transport variant is needed for this site.
[Provider feasibility evidence](feasibility-provider.md)

### Managed owner transport slice

The selected master can serve an unattended managed PTY, both owner sockets
and exact-ID CLI attachment. Build the portal's SV/1 client in
`portal/internal/snajpruntime/sessionview` against the pinned native protocol.
Keep caller admission and lifecycle outside this transport. Require bounded
frames, the actual successful hello and exact session and owner identity
before reporting readiness. Socket presence alone does not establish that the
listener can accept connections. Use advertised capabilities and controller
generation on mutating operations. Distinguish stale generation, pending,
committed and unknown outcomes. Validate with synthetic wire tests and the
approved native fixture, then expose typed operations to the owning adapter.

The native rollout draft is shared by CLI and SV/1. Keep unsent browser drafts
under the portal's existing draft custody. Admit a submitted browser prompt
using an explicit submission with the exact ID. Preserve an existing CLI draft
when handing control back and show visible ownership. The managed owner path
must preserve both frontend views on one native owner. The archived and stopped
transcript path stays passive.
[Managed owner feasibility evidence](feasibility-owner.md)

#### Managed CLI attach to the original ready lead

**Integrated caller.** The original-only limit below applied to the first
slice. Keep `dev-session attach <slug> --as-is [--member ADDRESS]`. Join
`managed_attach_incarnation` to the strict creation cases, schema 6 New
or 8 plan with `InputProved`, schema 7 Fork with matching `forked_from`,
seed and `ForkProved`. All require ready schema-8 tracking. In
`cmd/workspace-portal/snajpagent_{attach,team_attach}_linux.go` use the
same sole-lead opener for omitted or explicit lead without a suffix.
For a real suffix retain `OpenSnajpagentTeamScope`, the full ordered binding
and `VerifyReadyMember` for exactly the requested ready member. Keep the
selected package/attach markers and require `ManagedSessionV1` for the
extended paths. Preserve the existing legacy attach case. In `leadattach`
and the shared Web worker inspection compare the exact current Ready,
including zero previous owner on start or the proved previous owner and
sealed cut on managed resume. A Team successor needs the complete cohort
replacement proof in `sessionlaunch` and the roster opener before either
client can use it. Never fall back to the original or another worker.
Use the connected FD handoff and `snajpagentAttachResult` on both paths.

**Visible handoff.** Share the existing scoped GET activity read in
`snajpagent_stop_activity_linux.go` and `app.js` even when Stop is off.
Keep action, recovery and frontier admission separate. Recheck via
`lead.reopen`. Show current work separately from controller availability.
Preserve the distinction between an active turn and active goals alone.
For that worker or the selected member expose the existing
`ownerlaunch.terminalStatus` read on a separate socket to the verified
writer. Bound it within the activity deadline, leaving time for the final
peer check and Stop response even on timeout. Publish optional
`X-Workspace-Controller-Attached: 1|0` with that sample. Either classic or
SV/1 control can set it. Show another client holding control without naming
it, retain the draft and refresh on focus, return and action feedback.
Missing or stale is unknown and detached is no lease. Never suppress Stop
or authorize a write from the sample. A proved pre-effect controller busy
gets explicit contention feedback with existing NotSent semantics. Keep
ambiguous outcomes pending. Extend command, PTY and browser fixtures for
member versus lead, Fork/plan, exact successor, stale or partial proof,
busy, detach and renewed Web input against the same history.

**First independent release.** Add a private Linux attach dispatcher to
dev-workspace. It takes the installed workspace invocation and an exact slug,
admits the original ready lead, and starts the packaged terminal frontend on
the connected socket. Keep the public command wiring for the following Ruby
slice. The accepted Go input is `92560c3afb2088a0b463d3c64b35b7a05dfeeb98`
(`ownerlaunch.ConnectTerminal`). The native input is
`d04908a83b4aeaa431c39d09c6a1063bf4278744` (Linux
`--internal-session-attach-fd`, FD 3). The CLI release depends on both in
the selected app closure. The existing supervisor v1 marker alone predates
the FD entry. The dispatcher also requires the separate two-field attach
marker from the freshly selected app before connecting to the terminal.
[Package proof for the attach marker](#issue-the-terminal-attach-marker-in-the-selected-package)

**What the command authorizes.** Preserve `dev-session attach <name-or-slug>
[--as-is]` and its existing one-argument parser, exact-name/unique-suffix
resolution and ambiguity errors. The caller authorizes one terminal connection
to the current ready original lead in this registered workspace. Classify that
target before `Runner#attach` selects tmux or runs ordinary recovery. A
recognized managed target with missing, damaged, conflicting or unsupported
projection returns held. Fall through only on a positively ordinary target.
Carry the observed managed session incarnation as a comparison guard, so reuse
of a slug during a lock wait cannot select a different lead. Ordinary Codex/Pi
targets retain their existing provider admission and CLI behavior. Limit the
dispatch change to explicit attach.
Start, resume, implicit terminal entry, member selection and standalone
native CLI commands keep their own contracts. [Host invocation and profile token](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/libexec/workspace-host#L1673) · [Existing attach path](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/libexec/dev-session#L1739)

**One bounded admission scope.** Use a fixed private
`workspace-portal snajpagent-runtime attach-lead` dispatch. Its only user
selection is the canonical slug already resolved by `dev-session`. The
launcher supplies a trusted workspace name/root and registry location, authority
and user-state directories, the selected package, host-profile identity token
and transition-lock identity. Obtain host state root and exact store helper
from the installed host configuration shared with managed New. Apply the
workspace owner's existing permission to attach to that conversation. New and
history have separate grants. A socket path or native ID alone cannot authorize
an interactive connection. The terminal child receives standard TTY descriptors
and the connected stream only.

1. Reuse shared transition then per-slug runtime locks (`LOCK_SH` for each).
   For managed dispatch, have Ruby validate the selected profile, resolve
   the slug and `exec` the exact packaged Go helper, explicitly mapping its
   shared transition descriptor to private FD 4 and closing other nonstandard
   descriptors. This is a Ruby-to-Go handoff inside the installed command.
   The public lifecycle borrowed-FD parser keeps its current restrictions.
   The helper owns that descriptor after exec, verifies it
   against the configured lock inode and confirms the shared lock. After the
   bounded runtime-lock wait, recheck the selected profile token and resolved
   closure, current installed authority, and registry name/root from the
   host-selected registry. The web launch already passes its resolved registry
   path. Supply the same trusted path to the CLI invocation. Reject pending
   lifecycle/removal or failed current authorization before dialing. Keep
   ordinary attach's provider check on its ordinary branch. [CLI transition scope](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/libexec/dev-session#L12018) · [Runtime lock](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/session/authority.go#L62)
2. Extract the passive part of `openSnajpagentHistoryLead` and the strict
   private schema-6 receipt reader so both callers can use it without starting
   a Web server. The helper takes the locked registered workspace, expected
   slug and binding, plus a caller-specific admission check. A narrow
   `OpenReadyLead(ctx, scope, expectedBinding, admit)` can compose the existing
   tracking and receipt readers without exposing receipt contents. It returns
   `sessionlaunch.LeadCustody` for this call. Require schema-8 active,
   ready, original tracking, an exact matching receipt and sensitivity, and
   a ready binding for exactly one `lead`. Reopen with `Controller.OpenLead`
   and match the current binding, session/member incarnations, lead native
   ID, original request IDs and committed initial `input_received`. A
   creating binding at revision 2 is sufficient for some retained reads.
   Attach requires ready revision 3 at this contract. Verify the descriptor's
   app, effective workspace UID, canonical worker cwd and original instance
   directory against installed inputs. Keep the full receipt private, including
   initial input. History retains separate range protection and response
   publication rules. [Retained lead checks](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/snajpagent_history_linux.go#L182) · [Original custody](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/snajpruntime/sessionlaunch/custody_linux.go#L60)
3. Use passive `hostcontroller.Inspect` on the retained host instance/request
   and descriptor digest. Require the current ledger result `Running` with
   the retained boot ID, invocation, cgroup and main PID. A historical
   `stopped` result or noncurrent request holds. Call `ObserveReady` on
   the canonical private instance `control.sock` with that observation and
   workspace UID. Match the retained supervisor descriptor, invocation and
   peer PID/start ticks. Use the existing passive `WorkerWireInspect` on
   that supervisor and the original staged lead request. Require the same
   ready worker receipt and owner. An in-flight transfer, superseding request
   or replaced worker holds. Keep staging, start, resume, cleanup and input
   dispatch out of the attach method set. [Host ledger](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/libexec/workspace-snajpagent-host.rb#L357) · [Authenticated supervisor](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/snajpruntime/hostcontroller/observe_linux.go#L31) · [Worker inspection](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/snajpruntime/supervisor/worker_server_linux.go#L65)
4. Call `ConnectTerminal(ctx, dotdir, executable, custody.Owner, fresh.ControlGroup)`.
   Derive `members/lead/dotdir` under that instance and `bin/snajpagent`
   under the selected closure. The connector joins SV/1 session/instance,
   UID and peer PID with the actual connected terminal peer, then checks
   boot, process birth, executable identity, native writer lock and worker
   cgroup. It returns an owned `*net.UnixConn` before any SA/5 bytes. A
   one-shot STATUS check consumes a different connection and cannot provide
   this handoff. No second path lookup is admissible. [Go connector at the accepted composition](https://github.com/aither64/dev-workspace/blob/92560c3afb2088a0b463d3c64b35b7a05dfeeb98/portal/internal/snajpruntime/ownerlaunch/terminal_linux.go#L17)

**Release locks at descriptor handoff.** Duplicate the verified connection
for `exec.Cmd.ExtraFiles[0]`. Start exactly `<selected-app>/bin/snajpagent
--internal-session-attach-fd` with the original terminal on stdin, stdout
and stderr. Mark admission descriptors close-on-exec and explicitly inherit
only the stream at FD 3. Once the child has started with that descriptor,
close both parent socket handles and release runtime then transition. Wait
for the frontend and propagate its exit outside both locks. Failure before
handoff closes every acquired handle and releases both locks. Bound admission
I/O and process handoff independently of the interactive lifetime. Keep the
frontend in the original foreground process group, reap it and close the stream
on all exit paths. A timeout, interrupt or failed exec cannot launch another
frontend or adopt another owner.

The guarantee at handoff is one attempt on the attested peer. A path swap or
owner restart after connection cannot redirect the kernel stream. Native SA/5
then arbitrates its single controller on that stream and reports busy, refusal,
EOF or terminal exit. Successful process start alone cannot report a bound
controller. A bounded parent acknowledgment of SA/5 bind adds no identity
proof for this guarantee. The frontend keeps the existing empty reservation
and READY/COMMIT/BOUND sequence. It checks UTF-8 and TTY, exits on switch or
suspend, and has no path for replacement or reconnect. Maintenance can acquire
transition/runtime exclusion while the terminal is open. An owner action that
needs the native controller may independently receive busy. Attach leaves
existing execution and policy holds in force at native input admission. A
later explicit attach always starts with fresh admission. [Inherited frontend and PTY cases](https://github.com/vpsfreecz/snajpagent/blob/d04908a83b4aeaa431c39d09c6a1063bf4278744/tests/test_session_attach_fd.py#L138)

**Owning files and checks.** The first Go owner takes the narrow ready-lead
reader beside `portal/internal/web/snajpagent_{creation_receipt,history_linux}.go`,
the private attach dispatch beside
`portal/cmd/workspace-portal/snajpagent_runtime_linux.go`, and focused tests.
Share the validated receipt reader and `sessionlaunch.OpenLead` with the
existing callers. The dispatcher can run against synthetic admission,
inspect and launcher dependencies before public CLI allocation. Coordinate
the extraction with New and history owners. Use the committed connector and
frontend. The later command owner takes `libexec/{workspace-host,dev-session}`,
the Ruby dispatch tests and the selected package's attach availability after
the primary native composition. This package creates no route or new wire
protocol. An opted-out, older or mixed package holds a managed target before
terminal dispatch.

- In the dev-workspace development shell, run `go -C portal test -mod=readonly ./cmd/workspace-portal ./internal/web ./internal/snajpruntime/sessionlaunch ./internal/snajpruntime/hostcontroller ./internal/snajpruntime/ownerlaunch`. Exercise wrong registry/profile after lock wait, creation-only binding, pending lifecycle, stale host/worker or supervisor birth, cgroup mismatch, same-UID socket replacement, failed exec, busy and EOF. Count terminal connections, RESERVE frames and calls to start/resume. A lifecycle hold gives zero connects. A rejected substituted socket receives zero terminal bytes. Repeat the lock/handoff cases with `-race`. Test the Ruby name/slug parser, ordinary dispatch and disabled/mixed candidate paths in the CLI owner's existing suite.
- With the compatible native binary, use `python3 tests/test_session_attach_fd.py /absolute/path/to/snajpagent` in the native checkout. In a disposable installed pilot, start a synthetic ready lead through its own fixture, then use the installed **explicit managed command** and a PTY. Demonstrate display/input on the original peer, passive SV/1 with the same session/instance, busy for competing control, and independent acquisition of both exclusive workspace locks while attached. On detach, reacquire native control and compare the retained owner and binding. Replace the peer during selection and retire it after handoff in separate cases. Require zero starts, resumes and successor connections by attach. The earlier classic native attach pilot cannot prove this command path.

### Package source slice

**Combined installation supersedes the candidate pins below.** One
dev-workspace owner joins the callers on `3471a8aa` with lifecycle
`8dd5235e`. Pin one published codex-web head including `e10745b6` and
settings across Go module, assets, vendor hash, flake, lock and composer
assertion. Join Fork `d2545400` and IRC through `65042187` once on native
`38252bcf` with remaining upstream-suitable changes.

* **Factory.** The site extension `eabf68d8` calls `lib.mkPackage`.
  Its existing downstream `.override` reaches the inner arguments of
  `nix/workspace-portal.nix` only. Expose one nullable
  `snajpagentManagedSessionRevision` there and through the curried factory.
  Bind `flake.nix`'s `lockedLinuxNative` and composer check privately.
  Require canonical derivation, revision, output and final link even
  after overrides. In the workspace feature flake pin the nested runtime's
  `inputs.snajpagent.url` to the published fork. Pass that runtime's
  `packages.${system}.snajpagent` as `snajpagentPackage` and the exact SHA
  in the site override. Preserve the extension, follows and stock defaults.
* **Qualification.** Run the unchanged attach, enrollment, New and turns
  checks once on that output, preserving every marker.
  Extend the tagged `managed_new_package_linux_test.go` and its Python
  launcher with one bounded offline case on the installed link. Exercise
  selectable lead, manual goal policy and inert IRC together, guarded
  private input and masked v4 readback, held Fork and Resume, and member
  tool registration with IRC. Require actual replies, cleanup and explicit
  completion before `postFixup` installs root-owned 0444
  `share/dev-workspace/snajpagent-managed-session.json` containing exactly
  `{"schema":1,"managed_session_contract":1}` plus LF. This qualifies the
  pair only. Cover mismatches, grants and recovery in existing package
  separation, host evaluation, caller and registered guest cases.
* **One decision.** Add `supervisor.ReadManagedSessionMarker(app) (bool,error)`
  with strict bounded no-follow reading. Freeze it beside the direct native
  target in `qualifyPaired`. Compare both with the selected app, declaration
  and registration on each reopen, including CLI and lifecycle. Project
  `SnajpagentNewServices.ManagedSessionV1` in both modes. Use the same
  proof at the descriptor's supervisor before extended staging. Freeze
  `GoalPolicyV1` for qualified New and Fork leads even without goals.
  Reopen against original receipt, config, worker flags and matching SV/1
  state. Preserve old off/select promises. Never retrofit or downgrade.
  Replace the draft Team marker and attachment verifier with this check.
  4 supplies one request-bound `CheckOperator func(context.Context) error`
  at ingress. Preserve independent action, field, policy, file, Team and
  consent checks and the separate FD 4 Report identity.
* **First use and recovery.** In `snajpagent_provision_linux.go` schema 1
  create currently defaults to v1 while schema 3 verify-read expects v2.
  Select v2 from the qualified package at both cuts and every opener,
  even without a menu. Keep the old gateway-only v1 pairing separate.
  Missing required proof, malformed markers or format mismatches hold.
  Never adopt, convert or retry creation.
  On withdrawal retain paired read, original roots and claims. Preserve
  [forward recovery](#retained-native-inventory-for-package-transition-and-unregister)
  only with selected and candidate readers independently qualified and
  agreeing under transition EX, drained custody and the retained native
  target. Keep ordinary rollback fenced.
* **Site.** Follow the [Aitherdev stages](#aitherdev-first-switch-and-trial)
  below. The reviewed configuration now specifies the existing UID.

Package the tested snajpagent master-derived source as an optional
dev-workspace input using its locked Linux dependencies and native
terminal/workspace support. Build with automatic update disabled. Retain the
upstream development version-base metadata and identify the tested revision
in the package. Expose one fixed package entry and the native executable path
for the future host launcher. Keep package selection opt-in, with a
reproducible evaluation or focused build check. Use a temporary source
override only for required changes missing upstream. The host launch schema,
service lifecycle and user-profile activation are separate slices.

#### Aitherdev first switch and trial

**December 14 decision for December 15 preparation.** The [built pair](site-selection-a233d82f.md)
(`9c63fc64` configuration, `0c2b519b` workspace) selects `a233d82f`
with the host runtime disabled. It cannot start a managed worker.
The lead can allocate preparation now. The [operator
checklist](rollout.md) must cover the [full trial](#full-integration-acceptance).
System deployment, profile activation, an outage, one-time provisioning,
write access, live traffic and individual consents remain separate gates.
The earlier conditional provider check must leave the active workspace
unchanged. It does not authorize an installed pilot or integration.

**5 owns site preparation.** Keep the dated branches and normal Confctl
generations. Only `cluster/cz.vpsfree/machines/aitherdev/dev-workspace-site.nix`
needs functional configuration changes. Preserve `config.nix`'s existing
`aither` UID 1000, workspace service, HTTPS route, registry and catalog.
Use `vpsfree-cz`, `/home/aither/workspace/ai/vpsfree.cz`, `codex-lb` and
the existing private key-file reference. No credentials in configuration,
new provider service, IRC listener or system installation of the app.
Prepare separately identifiable committed selections for the stages below
on the same pin. Retain the disabled base and matching read generations.
Never mutate a generated declaration in place or deploy an implicit tip.

After 0's assembled, reviewed and published portal including the Stop and
lifecycle corrections, select its exact revision once in each source.
Use `confctl inputs channel set --commit dev-workspace devWorkspace REV`
for the configuration lock and the existing nested URL in workspace
`flake.nix` with `nix flake update vpsfree-dev-workspace/dev-workspace`.
Preserve the extension, follows, ordinary Codex, shared and Pi inputs.
Only the user profile selects the actual managed executable. Require its
direct `bin/snajpagent` link, managed-session revision
`a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc`, package proof and markers.
The configuration's stock native input does not supply that executable.

**First-use decision for this registration.** Under the trusted local
operator model the lead can establish first use through the December 14
[site observations](rollout.md#december-15-decision-and-first-use-evidence).
The September 10 registry predates the December 11 launch work. The
registered owner, root, ordinary release history and retained sessions
agree. Host generations 365–377 span the capability window. None supplied
the system template, helper or declaration. Even the early New-only
[host](https://github.com/aither64/dev-workspace/blob/542121da/nix/snajpagent-runtime-host.nix)
required the installed service. The [provisioner](https://github.com/aither64/dev-workspace/blob/c5cb36b8/portal/cmd/workspace-portal/snajpagent_provision_linux.go)
also requires the installed authority. The ordinary releases from profile
362 through 376 (`15aa4089`) corroborate this. Missing intermediate app
links 363–371 cannot supply the absent host capability.

This initiative had no site activation or provisioning authority. Its
[host probes](feasibility-host.md) used synthetic user units. The standalone
login used `dotdir/auth`, the provider probes used separate dotdirs and
the worker probes used fixture roots. The original [New attempts](snajpagent-new-history-review.md),
[Attach](snajpagent-managed-attach-pilot/README.md), [offline provisioning](state.md#paired-delivery-provisioning)
and [registered workflows](registered-installed-6994d7bb.md) used disposable
guest state. This accounts for failed attempts as well as successes.
The disabled build and private evaluations did not select a generation.
Together with both private state directories and the five absent delivery
names this establishes no prior managed use or attempt here. No user
attestation or reconstruction of individual Codex events is required.
Refresh the evidence through the cut. Hold on any conflicting activation,
prior attempt, changed registration, relevant restore, reset, loss, reuse
or unexplained break in continuity.

**Lead-owned execution.** The [runtime contract](https://github.com/aither64/dev-workspace/blob/a233d82f/docs/snajpagent-runtime-host.md#offline-paired-provisioning-child)
requires a durable record outside workspace rollback history. Use a
private UID 1000 deployment directory such as
`/home/aither/.local/state/aitherdev-deployments/` after verifying that
workspace, registry, managed-state, system and profile rollback leave it
intact. Keep it outside checkout cleanup and temporary storage. Use a fixed
slot for this machine, owner and registration independent of attempt ID.
Bind the evidence, approval and claim, roots, registry identity and digest,
boot, profile generation, package, both declarations and original attempt.
At step 4 exclusively create the consumption record and sync file and
directory before dispatch. Separately persist and sync the matching
checked-close acknowledgement. Preserve both across subsequent switches.
Loss or restoration of this history blocks creation even with empty stores.

5 prepares the exact commands and inputs in [rollout.md](rollout.md).
Keep first use separate from the initial profile switch. Prestage the
whole approved sequence through reopening so no later step depends on
the portal to launch its successor.
After approval and claim verification the lead launches the
[existing deployment pattern](../../notes/cross-project/2026-10-07-transient-deployment-launchers.md)
once as UID 1000, with `systemd-run --user --no-block`, a unique named
`Type=oneshot` unit, `RemainAfterExit=yes`, `TimeoutStartSec=infinity`,
no restart, explicit verified tool paths, session identity and claimed
machine. Use the prepared configuration shell and noninteractive Confctl
commands. The parent runs independently of the portal, tmux, coordinator
and launching client. Run each Confctl activation synchronously in a
subshell with `8<&- 9<&-`. Wait for settlement and check both system
links. Keep the parent and locks through outstanding effects. While
holding EX, avoid portal calls, commands that reacquire the transition
lock and interactive prompts. Record private phase and exit
results atomically. Observe that invocation by unit ID, journal and
receipts. A [lost client](../../notes/dev-workspace/2026-10-11-systemd-run-dbus-during-host-activation.md)
or absent exit record requires reconciliation before further action.

**Order after approval.** Follow the [site guide](../../worktrees/2026-12-11-snajpagent-portal-integration/vpsfree-cz-configuration/docs/operations/snajpagent-runtime-aitherdev.md)
and [machine retention](../../docs/coordination.md#machine-retention).

1. Select the matching disabled system and application first. Under the
   same verified Aitherdev claim and exact session identity, re-establish
   the actual predecessor, active Codex wrapper and eligible registrations.
   Compare `workspace-host status`, resolved system and profile links and
   registry identity against the retained receipts. Recheck the selected
   identities across waits and the original registration through both calls.
   For policy 5 without an activation FD to policy 5 with FD 1, use only
   the exact unselected candidate's synchronous
   `nix run .#workspace-host -- switch --source "$PWD" --from-candidate`
   from the composed workspace source with `DEV_WORKSPACE_CLAIM_ID`.
   Require retained inventory absence across the registry, unchanged
   Codex, compatible reporting and registration, settled maintenance,
   unchanged plans and no required Codex restart. A queue, prepared
   activation or maintenance handoff cannot perform this hop. Hold on
   drift. Check profile, portal and router executables, private socket,
   warm Codex dispatch and legacy access before enabling the host.
2. Keep sessions working during preparation. Before the approved short
   portal/CLI interruption, check actual clients, pane process trees,
   pending jobs and writers. Defer if the cut would interrupt work.
   The guest's sole keeper is a sufficient test fixture. A retained
   session or unrelated computation alone is no writer. Preserve Codex,
   tmux, session workers, sockets, bindings and ongoing work. Never suspend the
   workspace, force an idle state or terminate a session to obtain EX.
   Under the [offline provisioning contract](#one-durable-managed-delivery-record)
   block ingress, new CLI and pane dispatch and automatic writer starts.
   Save aliases, links and prior unit states. Persistently mask the exact
   portal instance and use persistent false start conditions for the
   other writer units. Verify skipped starts after reload, protection
   through rollback and next boot, and drain portal descendants, helpers,
   timers and queued writers. Require zero managed instances and no
   unfinished lifecycle. Transition EX excludes participating commands.
   Independently exclude stale and direct launchers. If that cannot be
   proved, hold before consumption. On contention before any declaration
   change or attempt, verify the unchanged disabled pair and restore the
   prior service state. Recheck the fence after each activation.
3. Use the proven descriptor mapping in one owner shell. As UID 1000
   open the existing 0600 user transition file on FD 8 and 0700
   authority directory on FD 9 without truncation. Take nonblocking
   exclusive `flock` in that order. Check identity and EX in fdinfo,
   including after each wait. On each provisioning command alone use
   `DEV_WORKSPACE_TRANSITION_LOCK_FD=4` and `4<&8 5<&9 8<&- 9<&-`.
   Keep the originals in the parent and out of activation. Never switch
   the profile here. Under this exclusion select the approved
   `snajpagentRuntime.enable = true` generation. Keep `new` configured,
   `gatewayTextV1 = false` throughout and `gatewayTurns` unset for schema
   1. Set `teamAuthority = null`, no menu or optional grants. Verify
   the root-owned 0444 declaration, exact scoped sudo helper and inactive
   manual `workspace-snajpagent-session@` template. There is no paired New yet.
4. Before consumption verify by metadata only that any existing
   `snajpagent/KEY` and `portal/KEY` under the user state root are real
   UID 1000 directories, mode 0700, for `KEY=vpsfree.cz-8a2a555cb2f65b33`.
   Auth leaf permissions alone cannot prove this. Hold on mismatch.
   Keep the child's own full inventory and five-name absence gate.
   Never use `create` as a probe. Durably consume one attempt
   before `profile/bin/workspace-host provision-snajpagent vpsfree-cz create`.
   Supply finite stdin per the contract, matching the independently
   prepared declaration and the user state root. Record success only
   after a clean exit and durable close. Activate the read generation
   without the FDs, changing only to schema 3 with `new.gatewayTurns = "read"`.
   Recheck the drain, paths, locks, profile, registration
   and declaration. Run `verify-read` on the same recorded attempt and
   qualified v2 pair. Join children, release locks, restore exact prior
   links and triggers and start the compatible portal before reopening
   ingress. Prove cold read with New denied and check original Codex and
   tmux identities, session access and warm dispatch. Missing durable
   proof or a fence that cannot survive failure blocks provisioning.
   Uncertain creation keeps access
   closed. Never adopt, repair, erase or repeat creation. With durable
   success recover forward to read and verify only.

**Trial selections.** Use the same drained change procedure for each
declaration, including withdrawal. A separate `gatewayTurns = "write"`
decision covers the workspace, so bound the operator window externally.
Keep all optional permissions off unless authorized. **Before any write**
with this app, including a lead-only gateway tryout, require approval
of the installed Team paths. On `a233d82f` the managed schema 6 catalog
makes `snajpagentArchiveCatalogCurrent` require `CheckTeam` even for solo
Archive, live Delete and stopped reproof. The null helper configuration
above ends at first-use read. Restore the exact `new.teamAuthority` registry,
user state, profile and authority directory from `9c63fc64` under the
fence. Verify the changed helper, sudo rule, template and matching read
selection before the first New. Keep those paths and helper for fixed
and selectable write and withdrawal. Prove a solo shutdown and cold
read on that pair. If these paths are not approved, stay in read.
Enabling this prerequisite can freeze IRC capability on acceptance.
The first lead-only turn proves startup only. It grants no member,
IRC or Communication consent. Prepare the following distinct uses.

* **Fixed provider.** Keep `selectionMenu = null`. Use a fresh fixed
  parent for Fork. The source rejects a selectable owner and the child
  rejects a menu. For the approved workflows use `forkTransfer`,
  `planSame`, `planTransfer`, `attachmentUpload`, `goalWrite` and
  `goalPolicy` only in write. Grant `attachmentRecovery`,
  `attachmentDownload` and `goalField` independently in read or write.
  Keep automatic continuation an explicit choice. Exercise attachments
  separately from a text-origin Revive case. Prove real Stop, drafts,
  queue, plan handoff, goals, CLI attach, history and Resources.
* **Team on explicit approval.** Require the managed schema 6
  full-access catalog and verified operator
  route. New freezes IRC capability at acceptance. Add and assignment
  do not authorize a connection. Require [explicit pair opt-in](#single-host-irc-for-an-opted-in-team),
  test reconnect and withdrawal, preserve separate formal assignment,
  Report and monitor proofs and require separate Communication approval.
* **Provider choice.** Use a fresh selectable lead, no Fork grant.
  Set `selectionMenu.profiles` in order to `codex-lb` then `openai`
  (native subscription). Freeze finite approved model and effort rows,
  exact current catalog and a matching gateway `initial` tuple for New.
  Require the private auth directory even on fixed gateway and valid
  [offline enrollment](#offline-enrollment-proof-for-installed-new)
  plus the original worker pin for selectable New. Use the qualified
  CLI device login only if separately needed and authorized. Verify
  switching both ways in one conversation. Optional `fallback` requires
  a listed ordinary subscription model and effort, explicit Daybreak
  consent for `daybreak = true` and native entitlement proof. Exercise
  eligible availability failure and return under the approved provider
  check. Never provoke a site outage or retry a policy refusal.

Keep the original helper, app, native, menu bytes and catalog available
for every retained owner. A fixed New and a selectable New require
different Resume configurations. Finish the approved lifecycle under
the matching selection before an incompatible change or defer the change.
Do not swap under unresolved work, retrofit a lead or delete to unblock
a switch. Withdraw to the corresponding paired read with write bits
removed. Verify cold protected history, stopped custody and original
receipts. Retained work fences ordinary downgrade. Only the existing
qualified forward recovery may change a retained reader.

**Installed fallback prerequisite for 0 on allocation.** In `a233d82f`,
`nix/snajpagent-runtime-host.nix` emits JSON keys in sorted order.
With fallback present, `fallback` precedes `initial` and `profiles`.
`portal/cmd/workspace-portal/snajpagent_selection_menu_linux.go`
compares raw bytes to a struct with `fallback` last. The existing
no-fallback example cannot detect this mismatch. Confirm with the
actual Nix output. Admit the exact generated encoding, preserve existing
accepted bytes and their authority digests, and retain strict duplicate,
unknown, null, size, order and model checks. No generic normalization.
Extend the existing host evaluation and `snajpagent_new_linux_test.go`
with the same fallback-bearing read and write declarations, both
Daybreak choices, no-fallback control and malformed variants. Require
successful resolution and exact rendered fallback under a synthetic
catalog. Hold installed fallback until proved. No native change.

**Evidence for release.** 5 records the source graphs, exact generations,
app and helper outputs and outstanding gates in [rollout.md](rollout.md).
Check the deployment checker and its adjacent tests, actual generated
declarations against the consumer, grants, unit, sudo and boot selection.
Build and root the final app, applicable Confctl generations and actual
recovery outputs before a claim. Reuse the registered disposable first-use,
withdrawal, A/B, C and Fork evidence within its exact scope. Require
remaining Stop, Team, lifecycle and provider proofs before claiming full
acceptance. The lead owns approvals and machine coordination. Only then
use the exact generation's dry activation and approved no-reboot switch,
verify both system links, service health and the rollback result under
the fence. Before provisioning retain the exact previous system and
profile. After first use preserve paired read through recovery even if
automatic rollback selects an older declaration. Keep the claim through
uncertain effects and required deployed-lineage integration, then release
promptly under the coordination procedure.

#### Make the managed portal an explicit package composition

**Decision for the Important package-pin finding.** In dev-workspace
`e0fb19c0fb9c2ebfe0c43e855e1ffaf8536ea569`, the stock
`packages.x86_64-linux.snajpagent-candidate` bundles the same official
`a7c2d628845d19399bb57a7c02f04aa3ab2ee38c` binary as the standalone CLI.
The managed portal's `postFixup` runs the bundled binary with
`--dotdir … --config … --auth-dir … login status`. That revision lacks
`--auth-dir` and the private history V1 entry. The stock candidate therefore
fails its own package check. The standalone CLI has a different contract and
continues to use the official input. The existing `generic-source` check
covers file contents and paths throughout the flake, including lock metadata.
[Original package and source boundary](package-source.md)

**First release, dev-workspace packaging owner (implementer0 upon allocation).**
In `flake.nix`, remove the unconditional `snajpagent-candidate` package output
and export the existing curried `lib.mkPackageWithSnajpagent` factory. Its
first argument is a native package explicitly selected by the consumer. Its
second argument is the existing portal package argument set, including
`pkgs`. Keep `lib.mkPackage = mkPackageWithSnajpagent null` and
`packages.x86_64-linux.snajpagent` on their current recipes. The generic
lock needs no update. Keep the four-field host marker, fixed executable link
and existing smoke in `nix/workspace-portal.nix`. The build must fail if the
fixed executable link, marker/bootstrap parsing, missing-launch refusal or
empty-store `--auth-dir … login status` check fails. The consumer must assert
the exact reviewed native revision and independently exercise each managed
interface it requires, including private history and inherited-FD attach.
Those interfaces are outside the install smoke. The generic output set and CI
need no fork identity, network lookup or exception to `generic-source`.

**Consumer contract.** The site owns the compatible revision and lock. For
this composition the approved native is
`cd6bb64b43fc1879615ca812ca5c250cb6b54442`, NAR
`sha256-Khbe3t6LJR9sQoN5zPVUUW+7dtjaW5KgwpsgDGxyJZ0=`. It has both
managed entries and uses the same native nixpkgs
`dd3cfcafd3168dacca0c76edcb40f60247041ade` and version base `0.99.9`.
Use the existing nested override, for example `portal.inputs.snajpagent.follows
= "native"` in the consumer flake, with `native` locked to that published
commit. Here `portal` denotes the corrected dev-workspace input. The site
can keep its own candidate output name with this expression (using the
portal's nixpkgs for `pkgs`).

```nix
packages.${system}.snajpagent-candidate =
  let
    nativePackage = portal.packages.${system}.snajpagent;
    approvedNativeRevision = "cd6bb64b43fc1879615ca812ca5c250cb6b54442";
  in
  assert nativePackage.sourceRevision == approvedNativeRevision;
  portal.lib.mkPackageWithSnajpagent nativePackage { inherit pkgs; };
```

Changing the nested input also changes the standalone binary *inside that
consumer graph*. A stock checkout still resolves the official standalone
binary. A consumer upgrading from the old generic candidate attribute must
call the factory. The installed New/history pilot pins portal
`9c4d14eefc2dc109c975f116bf4247c90bd67c0c` and native
`9a88bb9babba15f2af9715e324c8f60e9f860a41` together and continues to use
that portal revision's export. The earlier host pilot likewise keeps its pin.
A future compatible revision requires an explicit consumer pin and its own
checks. [Installed New/history pilot](snajpagent-new-history-pilot/rebased-9c4d14ee/README.md) · [Earlier host pilot](snajpagent-host-pilot/README.md)

**Verification for the package owner.**

- In the stock checkout, evaluate `nix eval --raw .#snajpagent.sourceRevision`
  and `nix eval --json .#packages.x86_64-linux --apply 'p: builtins.hasAttr "snajpagent-candidate" p'`.
  Expect the full official SHA and `false`. Check the ordinary portal still
  has neither the managed marker nor the bundled executable. Add the narrow
  factory-present/stock-candidate-absent regression to the existing
  `nix/tests/package-check-separation.nix`. Run
  `nix build --no-link .#checks.x86_64-linux.generic-source .#checks.x86_64-linux.package-check-separation`.
- In a disposable consumer with the factory expression above, inspect the
  resolved lock graph, then evaluate the candidate's `drvPath`. For a
  disposable consumer inheriting the stock input through `portal`, use
  `--no-write-lock-file --override-input portal/snajpagent github:vpsfreecz/snajpagent/cd6bb64b43fc1879615ca812ca5c250cb6b54442`
  when checking a direct nested override. Compare the exact native revision,
  NAR and native nixpkgs edge, and preserve unrelated inputs. Implementer0
  verified that graph substitution against the pre-change portal. Building
  `nix build --no-link .#snajpagent-candidate` **in the composed consumer**
  with that same selection must exercise the existing marker, binary symlink,
  supervisor rejection and empty-auth status checks. Record the realized
  candidate and native paths before closing the finding. Evaluation alone
  establishes only the selected inputs and derivation.

#### Issue the terminal attach marker in the selected package

The marker certifies that the selected app's fixed native executable passed
the inherited-FD terminal contract. It grants no access to a workspace or
owner. Install a regular read-only file at
`$out/share/dev-workspace/snajpagent-terminal-attach.json` with exactly
`{"schema":1,"terminal_fd_contract":1}` (JSON integers). The Go dispatcher
checks this file, the four-field supervisor marker and the fixed executable
in the same freshly admitted app. A missing, malformed, extended or unknown
marker holds a managed target before terminal connection. A package switch
requires fresh admission against the newly selected closure. The Ruby command
continues to use its existing ordinary-target dispatch rules.

**Factory decision.** Add one optional argument,
`snajpagentTerminalAttachRevision ? null`, to the second argument set of
`lib.mkPackageWithSnajpagent`. With it omitted, existing callers can still
supply their native derivation and get the existing supervisor smoke. The
ordinary portal, standalone CLI and older managed compositions receive no
attach marker. For the opt-in path only, require the consumer's literal full
native revision to match the locked `snajpagent.rev` and the selected
package's `sourceRevision`. Require the actual selected native derivation
and output path to equal the package built by this portal's
`nix/snajpagent-package.nix` from that locked input. Check the effective
package used for the final executable link. This binds the reviewed source,
fixture and binary even though the unrestricted factory accepts arbitrary
derivations. Reject a null package, mismatched pin or substituted output
when the option is set. Keep the fixture and all its inputs lazy on the
default path. [Factory](https://github.com/aither64/dev-workspace/blob/7c9ebf18/flake.nix#L76-L118) · [Native package](https://github.com/aither64/dev-workspace/blob/7c9ebf18/nix/snajpagent-package.nix)

The site/disposable consumer pins the reviewed portal source and native input
and uses its existing `portal.inputs.snajpagent.follows = "native"`. Pass
the independently selected full SHA as the new argument. This fixture used
`283460013203ca4aa71ea4eaa07c40c139332ae3`. Keep that value and the
temporary source override in the consumer. The prior exact factory
build selected `cd6bb64b43fc1879615ca812ca5c250cb6b54442`. Both have
the same native FD fixture. A later selection needs its own exact app build.

**Build proof.** In the opt-in app's unconditional `postFixup`, after the
existing link and supervisor/login smoke, run the reviewed
`tests/test_session_attach_fd.py` from the locked native input against
`"$out/bin/snajpagent"`. Use the existing build Python, a disposable short
temp path, a working UTF-8 locale archive and an outer 60-second timeout
with child cleanup. The fixture uses only a PTY and local Unix sockets.
Pin its audited bytes in the probe (SHA-256
`fcfcb2437331c71c49107a2ea40bd7b600326bf8d7c3339d79b5d239e2fbc119`)
so a changed or empty upstream test cannot silently issue the marker.
Run all six cases as the fixture's entry point does. Its positive case
unlinks the socket pathname before exec, passes the connected stream as FD 3,
checks the SA/5 handshake, observes display bytes and input on that stream,
and verifies clean detach, restored TTY and an empty disposable home. The
other cases cover busy, refusal/EOF, switch/suspend, invalid FD and preflight.
Install mode 0444 only after the probe succeeds. A builder unable to open a
PTY or complete the protocol must fail that composition. This check also
runs with `doCheck=false`. [Native PTY fixture](https://github.com/vpsfreecz/snajpagent/blob/283460013203ca4aa71ea4eaa07c40c139332ae3/tests/test_session_attach_fd.py) · [Existing package smoke](https://github.com/aither64/dev-workspace/blob/7c9ebf18/nix/workspace-portal.nix#L628-L660)

**Ownership and cost.** On lead allocation, implementer0 owns `flake.nix`,
`nix/workspace-portal.nix`, the existing factory paragraph in `README.md`,
and a narrow default/mismatch regression in
`nix/tests/package-check-separation.nix`. Implementer3 owns the private
consumer and its refusal fixtures. Implementer5 owns Ruby dispatch. The
packaging change can be prepared independently. For the release proof,
select the reviewed portal head containing the dispatcher and record both
input locks, native/app derivation and output paths, and the final link and
marker bytes. Use `nix build --dry-run .#snajpagent-candidate` in the exact consumer to size the
new graph, then one real `nix build --no-link --print-build-logs
.#snajpagent-candidate` there. Verify the default/mismatched cases by
evaluation, the earlier realized unmarked app by inspection, and the new
output by reading both markers. The earlier opt-in factory build took 108 s
on portal `cea62af0` and native `cd6bb64b` with the original smoke. The
new app derivation must be realized, and the current native revision may
also require a build. Report actual cache misses, wall time and probe
result. The earlier timing does not measure this build.

The installed PTY proof follows both the private dispatcher and explicit Ruby
command in the selected app. The proposed pilot owner is implementer3, on
separate lead allocation after implementer5's Ruby handoff. Exercise `dev-session attach`
against a disposable original ready lead, prove input/display on that same
owner and release of both admission locks while attached, and exercise a
pre-marker or replaced target with zero fallback, start or resume. An
already-connected native fixture cannot establish any of those installed
admission or dispatch properties. [Managed CLI acceptance](#managed-cli-attach-to-the-original-ready-lead)

### Managed owner launch slice

Implement a backend-local Linux process launcher for the tested build, using
the public CLI, an owned PTY, and the same existing supervised detach path
proved by the fixture. The input supplies an already-authorized executable,
working directory, native storage and provider settings. Start may create an
exactly named, empty native conversation once, then bind the exact ID before
future admission. Resume requires the retained exact ID. Readiness requires a
valid SV/1 hello and the same live owner with a reachable native terminal.
Keep the owner's lifetime independent of frontend or launch-operation exit.
Return explicit uncertain launch outcomes and preserve the identities needed
for reconciliation. This component can run inside the session's managed
systemd supervisor later. Workspace admission, unit creation and lifecycle
receipt persistence remain with that supervisor/controller. Use focused
process/argument tests and reuse the exact-master fixture for integration.

### Retained identity feasibility slice

Find an additive retained snajpagent binding and writer fence at the existing
host ownership boundary. The identity records backend, workspace, slug,
session incarnation and binding revision. A stopped runtime retains its
session identity. An owner invocation has a separate transient generation.
Reconcile plain Codex and existing Pi storage as-is. Prove what the exact
predecessor Go and Ruby readers do with a new binding before selecting its
path and schema. An old writer must hold the session before creating or
attaching a Codex owner, and an incompatible package must refuse changes that
would strand an existing snajpagent runtime. If the proposed record alone
cannot enforce both guarantees, record the missing fence with a focused
regression. This slice is a disposable format and predecessor proof. Keep
actual manifest mutation, backend dispatch and lifecycle out until the
verified identity contract is settled.

The verified shared binding namespace naturally fences predecessor readers on
the new kind. Registered workspace inventory cannot protect an unregistered
workspace by itself. Add an exact retained-state guard to the existing
unregister admission under its established locks. Treat a retained
snajpagent binding, unreadable owned binding, or unresolved teardown as a
reason to hold unregister until the runtime recovery path proves retirement.
Preserve the current transition guard for unsupported package generations.
Keep this guard independent of native startup and add a focused regression
for a stopped but still retained session.
Creation must also revalidate the exact registered workspace name/root under
the package-transition shared lock after waits and on cold retry. Profile
identity alone does not establish registration. Let the existing immutable
creation request owner reserve the destination binding before tracking,
provider or native effects. The supervisor receives the derived frozen
request and has no authority to publish that workspace binding.

The next authoring slice extends the existing binding writer for an explicit
snajpagent creation reservation under the established transition and
destination admission. Preserve the decoded backend kind and immutable
receipt, generation, and member identities across CAS. Keep the existing
Codex/Pi paths and replay checks. At this stage the new writer is an internal
operation for an authorized controller, with no route or portal feature flag.
Exercise same-ID replay, exact binding/device identity, incompatible record
refusal, and registry admission through a disposable registry fixture.
[Retained identity evidence](feasibility-identity.md)

#### Retained native inventory for package transition and unregister

**Decision on review finding 4.** Ship one passive dev-workspace host
inventory. It distinguishes verified absence, an identified native creation
and its exact retained phase, and evidence that is unsafe or cannot be joined.
For this release, only verified absence passes the native guard. A coherent
ready or stopped native session still holds switch and unregister with an
intentional recovery reason. Existing Codex, Pi, coordination and unfinished
lifecycle admission then make their own decisions. This closes the reader gap.
Enabling a transition with retained state requires a separate recovery contract.

At `6f1ec16cbd492ed65abd7fec271a35be83f80fc1`, switch enumerates binding
slugs with the Pi reader before candidate contract admission. The common
unfinished-creation scanner rejects schema 6 and the valid compound issuance
filename. Unregister then checks retained bindings before quiescence. At
predecessor `978489a13a98f7d506e5288627c6f59f786283f9` the first two
failures also occur, but unregister lacks the retained-binding check. Neither
pin establishes coverage for an orphan schema-8 manifest. A refusal on one
fixture gives no compatibility credit for another. [Switch preflight](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/libexec/workspace-host#L3278) · [Common scanner](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/libexec/workspace-host#L2930) · [Current unregister](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/libexec/workspace-host#L559) · [Predecessor unregister](https://github.com/aither64/dev-workspace/blob/978489a13a98f7d506e5288627c6f59f786283f9/libexec/workspace-host#L559)

**Admission and result.** Switch and unregister call the same private reader
before entering the Pi binding/receipt and common unfinished-state scans.
Unregister must decide before its first quiesce, disable or quarantine.
Reuse an inventory result only within one locked admission for the same
registered roots. For switch, cover every registered workspace. For
unregister, cover the selected registry entry. Derive canonical name, root,
user state and authority paths from that registry and the trusted host
configuration. If preparation has no transition lock, take a short shared
lock for an advisory read. A concurrent change can only cause a hold or
require a rescan. Reuse an already held lock without reacquiring it.
At action time, hold the host's transition EX, recheck
the lock identity, profile generation, selected/source package and fresh
registry after waits, and rescan before selecting the profile or altering
registration. Use the existing exact-source check for `--from-candidate`.
A prepared artifact, stale process or previous empty scan cannot stand in for
this read. A writer outside that exclusion needs its existing scoped fence
or the affected entry stays unknown. [Generation and lock](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/libexec/workspace-host#L4005) · [Candidate revalidation](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/libexec/workspace-host#L735)

Use one bounded, private `workspace-portal snajpagent-runtime retained-inventory`
subcommand called by `libexec/workspace-host`. Use the host's own packaged
reader, verified against the package running this admission. Pass the approved
workspace scope and inherited lock proof on a private invocation. It runs
without portal startup, New enablement, a provider, a native process or a
service. Keep the receipt/incarnation join inside the reader. Its host reply
needs only a version, disposition, evidence phases and allowlisted hold
reason for the requested scope. Return the disposition for the entire scan.
An unsafe or unresolved entry always holds the workspace, even alongside
valid ordinary or ready native entries. Treat unknown versions, timeout,
malformed replies, incomplete enumeration and changed files as held. Use fixed
diagnostics, including on decode failure. Never emit raw JSON/YAML, input
wire, prompts, upload paths, member prose, config, private paths or untrusted
exception text to stdout, stderr, progress, tracking or Go/Ruby logs.

**Inventory and proof.** Enumerate the union of the registered workspace's
private portal creation directory, backend bindings, native creation
continuations, private per-incarnation Stop records, work **and** archive
tracking, and lifecycle journals/cleanup sidecars. Join applicable privacy
markers, work and worktree locations, deletion epoch and original package
root/descriptor where evidence exists. Use schema-appropriate ownership and
size checks, canonical names, no-follow opens, strict schema/duplicate-key
checks and bounded enumeration. Classify ordinary records through their
existing readers. Preserve their legitimate companion files and pending
operations. A bare glob miss, disabled feature or unreadable directory
cannot prove absence. An optional namespace may be absent only beneath a
verified parent. Return native-absent only after every relevant namespace
has been accounted for and there is no unattributed native evidence. That
result covers this registered scope only.

| Retained evidence | Private classification and consequence |
| --- | --- |
| Original receipt only or partial tracking | Validate the immutable schema-6 New receipt against workspace name/root, slug, deletion epoch, original receipt ID and session/lead incarnations. Record receipt accepted. Missing continuation does not exclude provisioned instance paths or package root. The sensitivity-marker/work/worktree window before an attributable manifest is held. An ordinary independently attributed record retains its ordinary owner. |
| Tracking, continuation and binding | Join the schema-8 manifest's location, sensitivity, creation state and goal digest to the receipt. Validate the original spec, host/worker request IDs, descriptor, closure and binding. Preserve the continuation's exact `accepted`, `host-issued`, `host-running`, `host-ready`, `worker-issued`, `lead-proved` or `input-proved` phase alongside its binding revision. A valid accepted record can precede r1. The r1 creating reservation lacks a native ID. The owner checkpoint can precede r2, which binds the original lead ID. Recorded running/readiness describes the original creation. Current liveness requires fresh independent authority. |
| Initial input and ready | Recognize only the exact sibling `<slug>.<receiptId>.initial-input.json`. Validate its binding, owner, operation ID and wire digest against the original receipt in memory. Issuance precedes dispatch and may have an unknown result. Keep issuance, durable matching input proof, r3 ready binding and schema-8 ready tracking as distinct facts. With input proof, r3 and matching tracking still creating, only the original cold New recovery may finish tracking without resubmitting. Inventory performs zero recovery calls. |
| Stop or lifecycle state | Enumerate the Stop namespace independently of current bindings. Join its file key and full original target, including both incarnations, to the retained intent. Its hold survives terminal evidence and has no removal operation. Keep it alongside any prepared archive journal. For schema-6 archive validate operation ID, mode, exact original target, binding revision/digest, descriptor/request and invocation. Distinguish prepared with no ack from prepared with the exact durable ack. Generic pending/progress or a hash of the ack alone proves neither. Conflicting journals, pending transfer or unmatched Stop/ack hold. |
| Incomplete or unrecognized | Distinguish valid held prefixes from orphan, malformed, conflicting and unsupported evidence. Examples include manifest-only, issuance-only, continuation-only, binding-only, Stop-only or drain-only state, duplicate work/archive, a changed incarnation, and extra compound files. A recognized native receipt never falls through to ordinary New. Preserve all artifacts on every hold. |

[Receipt reader](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/portal/internal/web/snajpagent_creation_receipt.go#L150) · [Tracking discriminator](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/portal/internal/session/manifest.go#L439) · [Continuation and binding](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/portal/internal/snajpruntime/sessionlaunch/controller_linux.go#L402) · [Exact issuance](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/portal/internal/web/snajpagent_initial_input_linux.go#L56) · [Stop store](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/portal/internal/snajpruntime/stop/store_linux.go#L25)

**Source ownership.** One dev-workspace host owner takes the Ruby admission
in `libexec/workspace-host`, the narrow command in
`portal/cmd/workspace-portal/snajpagent_runtime_linux.go`, and the focused
inventory fixtures. Use a private Go facade alongside the existing
`portal/internal/web/snajpagent_{creation_receipt,initial_input_linux}.go`
readers so the host never needs their payloads. Reuse
`session.FindSnajpagentTracking`, the retained binding reader,
`sessionlaunch`'s continuation validator and `OpenLead` where its proved
lead prerequisites apply, `stop.Store.Load`, and the strict
`sessionlifecycle/archive_drain_linux.go` reader. Expose bounded read-only
projections from these owners only where private visibility requires it.
Preserve the distinction between absent and invalid in those projections.
Sequence shared New-reader, Stop and host source/index access with their
owners. The inventory produces no sidecar, store, package-transition grant
or public endpoint. The existing generic binding/Pi contract cannot advertise
native recovery. [Runtime contract](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/portal/internal/session/runtime-contract.json#L13)

**Explicit archive of the original paired lead.** On `fa37e567` the
[prepared drain](https://github.com/aither64/dev-workspace/blob/5d4f4164/portal/internal/snajpruntime/sessionlifecycle/archive_drain_linux.go#L69)
still requires the caller to prove current ownership. Its schema 6
checkpoint rejects a cleanup sidecar or services prelude. Ruby accepts
archive journals 2–5 and writes the sidecar first. Calling
`DrainArchive` inside ordinary cleanup would conflict with both owners.

**First independent unit, implementer2.** In `libexec/workspace-snajpagent-host.rb`,
`handle_existing` replays a drained request before checking
`ledger['current']`. Even a matching ack can describe a predecessor.
Add passive `inspect-current` with the exact stop arguments and existing
schema-1 reply. Under the noncreating shared instance lock require the
current request and digest, compare the exact invocation and cgroup
and freshly observe the derived unit. Running requires the active owner
and no job. Stopped requires a loaded terminal unit, no job, zero
MainPID, no foreign invocation and an empty or absent exact cgroup
including descendants. Preserve the original boot,
invocation and cgroup when systemd forgets a stopped unit's invocation.
Hold on boot change unless an exact durable host drain already exists
and fresh observation proves inactivity with no new invocation. A
passive observation cannot create a drain ack.

Use `InspectCurrent(ctx, InvocationRef)` in
`portal/internal/snajpruntime/hostcontroller/host_linux.go`. Check the
full reference on success. Keep the existing timeout and reply limit.
Older helpers refuse. Keep ordinary Inspect, Start and Stop replay
unchanged. In
`test/snajpagent_runtime_host_test.rb` and
`hostcontroller/controller_linux_test.go` prove the historical reply still
works after replacement while the strict check refuses even after
the successor exits. Cover forgotten invocation, unrecorded drain, reboot, job, PID,
descendant, busy lock and wrong tuple. Count one ledger read, at most
one unit observation and one cgroup check, zero writes, starts and stops.
Update `docs/snajpagent-runtime-host.md`. No command or service activation.

**Admission before any drain.** Start privately with one confirmed
`dev-session archive <slug> --as-is`, explicit `archived` policy and one
closed, idle gateway lead. 2 owns `libexec/dev-session` and the private
`cmd/workspace-portal/snajpagent_runtime_linux.go` handoff. Select the
native branch at `with_lifecycle_access` and the backend lock guards,
before Codex provider, tmux or conversation work. Bind confirmation to
the original receipt and binding digest as well as tracking location and
inode. Today's v2 target uses an absent Codex root for this case. Recheck
after waits. Borrow the actual transition SH, creation EX and slug runtime
EX descriptors in that order. Verify their named files, locks, generation,
registration, paired install, maintenance, coordination and exact operation.
Keep starts, transfer, attach and all writers fenced through publication.
Only the matching operation may cross its own pending fence. Neither
paired read nor write grants archive. Keep portal confirmation closed
until `web/lifecycle_target.go` and Ruby agree on the native target.

**Private Web preflight only, 3.** Start on `0f45f947` with the two
disjoint single commits `0a1b90ff` and `9e358577` from `fa37e567`.
This keeps `f96dc280`'s v1 provisioned fixture, destination lock helper,
pager and `438dea11`. Use the retained Stop format already there.
`d1de03c0` supplies the comparison and race controls. Its active opener
and Web writer, the HTTP corrections and v2 claims need no replay.
Add an unmounted, synchronous check in
`portal/internal/web/snajpagent_archive_linux{,_test}.go`. Return only
success or held. A successful sample grants no later effect.

* The private caller supplies the confirmed `sessionlifecycle.ArchiveRequest`,
  original target above, fresh archive and retained-read checks with
  synchronous withdrawal, gateway-only mode and qualified host/helper.
  Borrow its three proved descriptors through return. Check their current
  names, take `lockSnajpagentDeliveryDestination` (Team SH then stable
  lead EX) once and release in reverse. Never reacquire runtime SH.
  Use `requireSnajpagentCreationAdmission`, exact schema-6 receipt ID and
  byte digest, privacy, deletion epoch, schema-8 ready tracking, sole r3 lead
  and `OpenSnajpagentReadyLead` with committed text New, compound issuance
  and `InputProved`. Match package, UID, work and instance paths and
  `Retained.Target()`. Hold on Team, provider or competing recovery
  evidence. Before preparation refuse **all** pending operations, including
  archive and orphan sidecars. The parent owns coordination, transfer,
  launch exclusion and eventual exact-journal readmission.
* Accept proved absence or one exact Stop (two names maximum). Add a
  read in `snajpruntime/stop/retained_linux.go` with adjacent tests.
  Reuse `LoadRetainedEntry`, `confirm` and the coordinator's completion
  rules under exclusion, without running `Reconcile`. Match the entire
  target, operation, both IDs and evidence. Hold unresolved stages,
  conflict or uncertain sync even with `FinalIdle`. Allow skipped Cancel
  only for initial idle or proved natural completion. Require that same
  final W and paused goal revision live. Interruption alone cannot prove
  protected coverage.
* On `4e6ad97e` call `OpenProvisionedManaged` once with a synchronous
  borrowed Gate. In `inputdelivery/managed_linux{,_test}.go` add
  `ManagedStore.HasTeamAttempts(ctx, session) (bool, error)`. Validate
  with `managedSessionValid`. Under one `access` use `SELECT EXISTS` on
  the two v1 primary-key prefixes, kind in assignment/report and exact
  workspace, slug and session incarnation only. Include every member and
  conversation, even retired or damaged attempts. Read no bodies. In
  `readSnajpagentArchiveDirect` hold on presence, error or cancellation
  even without a roster. Only proved absence permits one `ReadDirect` on
  that handle under continuous runtime EX. No extra transaction or schema.
* **v1 prefix correction on `bcba951e`, inputdelivery only.** CAS writes
  TEXT, but the verified schema permits byte-identical BLOB keys after
  damage or partial restore. In both queries use independent
  `column IN (?N, CAST(?N AS BLOB))` for workspace, slug and incarnation
  (same parameters 3–5). Include both types for each query's own kind
  values too. Keep indexed columns bare. Team presence covers up to
  32 exact prefixes, Direct 16, still one statement and Gate each.
  Order Direct by all seven original primary-key columns to stream
  the same canonical order. Require TEXT on all four prefix columns
  in the member projection, otherwise return the existing invalid
  empty member. This exposes a bad match before decoding without
  copying its prefix or treating it as canonical.
  In `managed_linux_test.go` vary all 15 nonempty BLOB masks per kind
  with identical bytes. Require presence for both unissued Team kinds
  and `ErrInvalid` for Direct even after a valid row. Keep different
  bytes out of scope. Inspect all plan rows for four-column searches,
  covering for Team, no attempts scan or temporary Direct sort. Rerun
  the existing Web refusal and count controls.
* Keep `ReadDirect` direct-only for every caller. Reuse its bound kind and
  session in the indexed key. For member, conversation, external ID and
  the three native claims
  project only TEXT as `substr(CAST(x AS BLOB),1,N+1)`, otherwise empty
  bytes. Use existing byte maxima 64, 4096, 36 (both ID forms) and 32 per
  claim. The extra byte exposes overflow. Never filter a bad match or
  truncate to a valid key. Keep the 512 KiB BLOB check, `decodeManagedIndexed`,
  required claim and full key comparison before the predicate. Any invalid
  row invalidates the entire pass, including earlier results.
  In the archive predicate rebuild
  the exact lead reservation and claim from frozen custody and original
  key, wire, selection, generation and frontier. Exclude New and both
  Stop IDs. Require unretired issued rows, `NewDirectRequest` and
  `snajpagentSavedDirectReceipt` proving Committed or Rejected. Keep the
  highest committed input sequence. Require complete success and checked
  `Close(context.WithoutCancel(ctx))` before native I/O, including cleanup
  on denial. Allow normal SQLite WAL housekeeping. Preserve every row
  and intent without logical writes, recovery or repair. Only separately admitted
  passive original-ID recovery while live may advance uncertain proof.
* Reuse the history owner checks with `ValidateRequest` and
  `InspectCurrent` in place of historical Inspect. Require the exact
  running PID, invocation, cgroup, supervisor and original Ready worker.
  Use `VerifyDetached` (passive SA/5 STATUS) and
  `openSnajpagentProtectedSource` with paging and the original New sequence
  and ID. Require off, idle, zero goals for that owner and W covering all
  commits. One Newest page at that exact W verifies the closed prefix.
  Discard rows and close the pin and private helper pool on every exit.
  Progress or missing coverage holds. Repeat authority and custody after
  waits, then detached status and the pin's `RecheckState` before success.
  Compare named journal identity and **exact** EOF at W.end since the
  live pin permits a suffix. After pin and pool cleanup and both destination
  unlocks, check the three borrowed names and original lifetimes last.

Use the provisioned direct and protected fixtures with real locks and
injected parent and peer evidence. Run focused inputdelivery, Web and Stop
Go checks normally and with race. Check indexed plans and key order, raw
projection sizes and a bad last key or claim after a valid row (oversize,
multibyte, embedded NUL, wrong storage class). Each Team kind alone holds
before native I/O. Cross slug/incarnation without interference and reject
a foreign workspace. Keep the 0/1/48-row native counts, one page, constant
retained facts, both Stop outcomes and uncertainty, displaced locks,
withdrawal through unlock, attached CLI, W advance and extra bytes at
unchanged W. No controller, lookup, dispatch, drain or lifecycle writes.
Injected page success for interrupted or silent completion proves only
the Web checks. Real coverage still requires the `07c0a0d4` pager at that
exact W. The two-process Stop proof on `16605a93` lacks it.

**Before freeze.** Attach drops locks at frontend start. SA/5 STATUS can
miss a reservation. An SV/1 controller excludes classic attach but allows
independent `send`. Application Stop settles specific work. `quit` answers
before teardown and host drain can kill the entire group. None proves a
clean shutdown boundary.

* **Native first, from `103ba53f`.** Give a supervised relay one optional
  SV/1 `prepare_shutdown` for clean shutdown at an exact binary frontier.
  Use the existing scoped mailbox and instance-local receipt in
  `src/session_view.c` with a distinct ID, session, instance, bound
  generation and W. Require the advertised feature and original fresh
  `managed_new_off_v1` relay for this pairing. Keep ordinary launch,
  embedded direct, Resume, SA/5 and older peers unchanged. No archive
  knowledge or new journal record.
* In `app.c` accept only at top-level idle after post-turn compaction.
  Reuse direct idle and cursor checks. Refuse even paused queues, future
  timers, edits, background producers, outstanding effects, recovery or
  compaction. Require settled binary writes and checkpoints at durable W
  (`store.c`). Skip the poll-time option save for this action. Reuse
  `app_resume.c` to refuse dirty options without writing. While the
  engine waits in the existing synchronous `ui.c` request, have the
  presenter recheck the original lease, pending relay input, action
  ring, typeahead, controls, editor, saved terminal and semantic drafts.
  `unrouted_drafts` alone misses rollout. Never wait on UI holding
  `view_admission`. Refusal preserves input. In the same presenter step
  seal all mutation and both attachment paths (`session_relay.c`) and
  install the preallocated `prepared` receipt before reply. Keep passive
  state and lookup available. Park on the shutdown wake with the writer
  lock held. No thaw on EOF, timeout or lost reply, no option append on
  sealed exit. Close listeners before releasing the writer as today.
* **Later caller.** Under the same exclusions bind without displacement,
  repeat authority, original receipt and protected W checks, accounting
  for our own binding. In `ownerlaunch/journal_linux.go` pin the private
  named directory, journal and lock. Capture lock identity on the same
  descriptor proving the original whole-file POSIX writer via `F_GETLK`
  outside the writer process. Require exact EOF. Sync the sidecar and
  matching intent below with request identity, W, file IDs and original
  input before issuing once. Recheck after waits. Sync positive native
  proof before conditional host Stop. After caller loss resume only that
  operation by passive original-ID lookup. With proof retain launch
  exclusion across death, reprove current drain and compare all three
  names, exact EOF and protected W under the stopped OFD lock before
  cleanup. Never adopt a successor.
* **Refused preparation.** Keep this first CLI case free of prior effects.
  Require no service cleanup and no matching coordination owner or
  lifecycle receipt inside either creation transaction. Ordinary
  `bind_lifecycle` can cancel jobs. Defer retirement and tracking changes.
  Only proved non-issue or exact terminal `rejected` permits release.
  A lone untouched new sidecar precedes issue. For a lookup miss after
  caller loss require fresh admission, a non-displacing newer controller
  on the same live instance and a second miss under that lease. This
  proves exclusion only if seal requires the still-bound original
  generation and permanently prevents new binds. Never resend.
  Under the original locks revalidate the exact active target and
  untouched operation. Sync `no_effect` instead of positive proof in
  that journal, unlink the matching sidecar first and journal last,
  syncing each directory change. Retry that disposition only to finish
  release. Preserve captures, refs and user work. Never mark archived.
  Pending, conflicting evidence or death with possible issue and no
  durable decision keeps both fences and all recovery material for
  independent recovery. No inferred ack, drain, cleanup or restart.

Use `tests/test_session_view.py` and `test_history_helper.py` with the
real relay. Race reservation, detached drafts, independent input, stale
W, compact and disconnect on both sides of admission. Prove refusal
preserves work and acceptance survives lost reply, blocks reattach and
leaves identical bytes through signal exit. Then join the stopped pager
fixture across caller restart, both decision syncs, interrupted refusal
release and death before proof. The earlier
`07c0a0d4` clean exit proves only its own run.

**One recoverable operation.** 2 reuses `sessionlifecycle.Retained.Target`
and `Controller.Stop` in the ordinary archive phase order. Version the
existing journal and `workspace-archive-cleanup.rb` sidecar together.
Seal the same operation and original target in the sidecar then the
prepared journal. A sidecar alone recovers that preparation. In the
journal sync the original directory, lock and journal identities,
Ready record digest, initial input and exact idle W before calling Stop. Revalidate any
still-live target and W. Lost stop reply permits only same-target replay
after fresh admission. If already stopped, rejoin retained custody without
a socket, controller or new live idle check. Sync the exact ack before
advancing. With ack, reprove current stopped custody without another stop.
Changed evidence holds. Bare schema 6 retains its original replay
contract and lacks the frozen history handoff.
Never synthesize it from files after death.

Preserve schema 8 in `finalized_portal_manifest` (it currently rewrites
8 to 3), including operation ID and finalization time. Keep service cleanup,
held queue, committed heads, worktree removal, tracking sync, sensitivity
and resource release under their existing owners. Preserve native private
files, staged descriptor and original package root. Save the exact terminal
journal via `workspace-archive-recovery.rb:save_lifecycle!` in the existing
per-operation `lifecycle.json` before journal removal. Reopen and compare
on retry. No separate registry. Keep inventory and package holds.

**Communication and Team Archive/Delete.** Even without a roster, join
the schema-2 Communication aggregate in both directions to the exact
workspace, slug, session and lead incarnations and native ID. Under the
existing transition, creation, runtime EX, Team and ordered destination
locks, reuse the bounded indexed store reader for every local assignment,
report and Communication key alongside Direct. Validate both ways against
the original binding prefix, envelope, claim and typed receipt. Require
terminal proof for each issued local effect within its recipient's W.
Recover uncertainty only by passive original-owner lookup while live.
Orphans, partial Add, conflicting or missing evidence hold. Keep preflight
passive. After the matching archive or removal fence, before drain,
use `Service.Expire` for that exact endpoint. Cancel only uncaptured work.
Retire proved unissued local reservations by CAS, including a capture
before `InputIssued`. Keep every capture, key and claim without inventing
a refusal. Outbound delivery stays with its destination for recovery.
Never lock or operate on a peer session here.

After IRC grant replacement, count a terminal `ManagedIRC` row only as
local evidence. Match its indexed key, Ready caller and issuing owner,
complete binding prefix (r3 plus roster revision), grant and controller
generations, saved operator intent and digests. The external, operation,
claim and receipt IDs must agree. An issued acceptance needs `irc_event_v2`
at a positive sequence through that owner's W. A terminal refusal has no
event or sequence. Retain the claim without reconstructing the old pair.
This proves neither peer delivery nor revocation. Unresolved issued rows
hold unless the matching retained grant and original live owner admit
passive lookup, terminal CAS and reread. Never redirect, resend or defer
withdrawal.

Keep Composer's no-Stop case. When present, `stop_operation` is the original
32 lowercase hex digits. Match the current settled Stop or load the named
retired Stop via `LoadRetiredEntry(ref, "operation-"+id)` with all aliases
and the exact issuing target. Its final idle cut must precede or equal the
captured frontier. For a retired Stop the frontier and any accepted event
must also precede the current settled Stop's final idle cut. Exclude
current and retired Pause/Cancel IDs.
A later cut alone cannot establish the old Stop or redirect a claim.

In `web/snajpagent_archive*` and `dev-session` version the existing paired
record with a quiescing phase. Before withdrawal check terminal record
capacity and freeze the full `Retained.Target`, roster and grant generation.
Verify the original r3 lead and every ordered Add/Ready, first assignment,
worker ref and owner with `VerifyBinding` and the Team readers. Fence new
effects, including monitors. For active IRC sync closing and use the same
`ExchangeIRC` release. Under caller-held runtime EX the original supervisor
may admit only reduction by matching the durable quiescing operation,
closing grant, frozen roster, endpoint, generation and both Ready owners.
Avoid recursive runtime SH. Drop record locks before native waits. Require
both exact RELEASED replies before committing revocation. Recover a lost
reply only from the same supervisor's retained exchange or that exact
durable revoked transition. A missing pair proves nothing.

Coordinated authority changes still fence and drain first. In `WatchIRC`
arm one bounded inotify stream per pair before fresh admission. Watch the
exact names in their parents for declaration, registration, mutable profile
links and this slug's binding and roster/grant. Ignore unrelated siblings.
Drain queued events before offering rights. Sampling misses replacement
followed by restoration. Either change, parent or watch loss, overflow,
cancellation or uncertain authority permanently cuts that generation.
Cancel even an ongoing handshake and shut down both retained stream pairs
immediately on observation, without waiting for locks or acknowledgements.
Then serialize closing CAS and release with disable. Contention or lost
proof leaves the pair cut and held for reconciliation, never reactivation.

Keep the operation, sampled roster and grant, target, ordered owners,
file identities, initial inputs, sampled W and request IDs immutable.
Only for IRC sampled enabled or closing, after exact revocation sync one
complete final cut in `quiescing` before binding any generation. It holds
the revoked roster digest and one W per owner in order, even if unchanged.
For each advance prove the sampled (seq, end, sha256) on the same writer
and files with the bounded native chain reader beneath Stop. Reprove
protected coverage through final EOF, all detached and idle, settled Stop
and its same-owner chain, no pending queue or steering, and both directions
of the terminal input inventory. Release alone cannot explain intervening
work. Uncovered activity or changed custody holds.

The only same-phase change adds the complete final cut and sets each
unbound prepare W from it. Compare both cuts on retry and reconcile a
single legal sidecar advance before proceeding. Use final W through
drain, cold reads and Revive. Validate Delete selectors against the
sampled roster and its exact closing and revoked transitions, then pin
the final digest. Older records and cohorts without a live grant keep
their single sample. Check every owner before sealing any and sync each
generation before its one `prepare_shutdown`.
Recover partial seals forward by passive original lookup. Never replace
a committed final cut or reissue on a lost reply. Proved non-issue or
exact rejection permits rechecking an unsealed owner only at that cut.
Require all prepared proofs before one host Stop,
then current drain and every stopped OFD/EOF proof through cleanup and cold
read. Archived Delete reuses this proof. Move the exact roster with private
selectors and retain the shared stores. Extend both package inventories
and the shared Pi preflight to recognize the managed arms even after
revocation or retirement. Preserve Pi checks and hold incompatible switches.

**Recovering a bound shutdown on `ca0ef3d2`.** Ready for lead allocation
to 4. In `portal/cmd/workspace-portal/snajpagent_archive_pair_linux.go`
and `snajpagent_archive_cohort_linux.go` fix both callers of
`ownerlaunch.PrepareShutdown`. Its passive branch rejects a non-nil
binding callback before receipt lookup, even if the callback itself
would refuse to bind. Applies to Archive and live Delete, including
after a completed Resume.

* Under the existing locks reconcile the exact journal and recovery
  copy, then repeat the admitted live sample with the per-writer
  Queue rule below. Only for an unbound writer, pass the existing
  callback to persist the acquired generation
  in both copies before the single prepare frame. For a bound request
  without a receipt pass `fresh=false` and **nil**. Look up only that
  original request on its exact live writer. No acquisition, generation
  replacement or resend, even on a crash between binding and dispatch.
  Use the validated solo phase and each cohort writer's own generation.
  A later member can still be unbound while the cohort is `bound`.
  Skip proven Prepared writers in frozen order. Keep the final IRC cut,
  each original input or Fork seed, sample, invocation, journal, owner,
  request ID and watermark unchanged.
* Preserve sidecar-first publication. For solo `archiveRecordNext`
  require any already bound generation to remain identical and an
  existing receipt to survive drain unchanged. Comparing owner, ID and
  watermark alone admits a changed generation even when each document
  is individually valid. Keep the cohort's one-change rule. After
  authority recheck match the returned request to the durable binding,
  require `ScopedFor` and validate the resulting record including its
  original creation evidence before saving Prepared or Rejected.
  Rejection holds. Missing, pending, uncertain, mismatched or
  unavailable evidence cannot advance. Keep all prepared proofs and
  live reproof before host Stop, the cohort drain issue checkpoint,
  current stopped proof and each stopped journal lock and EOF check.
  Archived Delete reuses the proved drain. No schema, native, deadline,
  Revive, cold reader, rollback or `836e0a98` change.
* Extend `TestSnajpagentArchivePairPersistsOnlyForwardReceiptTransitions`
  in `snajpagent_archive_pair_linux_test.go`. Make the injected prepare
  enforce the real callback contract. Cover fresh and reopened solo,
  lost lead and member replies, prepared prefix and untouched next
  member. Reuse the existing prepare function type if needed. Prove
  one durable bind before issue, original lookup with zero new issues,
  hold on miss or crossed proof and no early drain. Reject a separately
  valid crossed-generation sidecar or changed saved receipt. Retain the
  interrupted pair and live removal controls. Run focused normal and
  race Archive pair cases in the declared shell and report the exact
  head, issue and lookup counts and both persisted phases.

**Queue evidence on the same writer.** Ready for 5 alongside 4, in
`portal/internal/web/snajpagent_archive_linux.go`,
`snajpagent_archive_preflight_linux.go`, `snajpagent_archive_cohort_linux.go`
and their focused tests. The [local Fork and Web controls](archive-prestop-ca0ef3d2.md)
show an exact empty Queue before prepare and a Queue refusal in
65 ms after sealing, with the original pin and passive Prepared
receipt still available. Native `a78fe113` checks the queue and edits
before sealing the idle watermark in `src/app.c`. Sealing closes input
in `src/ui.c`, including the enqueue used by passive Queue. Keep that
native contract. Change only how the consumer proves Queue emptiness.

* Carry the existing solo `ExpectedRecord` or cohort `team.previous`
  into the private writer check. Keep an actual empty Queue read on
  every required unbound sample, including the final IRC cut, a Fork
  or resumed lead, the cohort lead and **each** unbound member even
  in a partially bound cohort. Keep ordinary first solo New unchanged.
  An unavailable, moving, nonempty or incomplete required page holds.
  Never catch a Queue error and treat it as success.
* For a recorded seal use only that writer's exact scoped **Prepared**
  receipt in place of its Queue RPC, including a prepared prefix and
  the recheck before Stop. Validate phase and record for the current
  operation, workspace and slug. Match the retained target, invocation,
  ordered worker, owner, origin, request ID, generation and watermark.
  Match the live pin against `LeadCut().Journal` or the corresponding
  `memberCut(i)`, using the frozen final cut when present. Check member
  count and position before indexing. Keep full sample equality including
  the lock identity. A phase, generation or `ScopedFor` alone cannot
  prove a seal. Keep all existing member proof requirements and the
  separate `DirectCovered` limits on Revive.
* A bound writer with no receipt may already be sealed. In the exact
  continuation only, defer **only its Queue proof** through the other
  live checks and sample comparison to 4's passive lookup above. This
  permits only lookup of that binding. Until its exact Prepared result
  is validated and synced, hold every later issue and drain. Do not
  create a new admission, repeat lookup in Web or bypass an unbound
  sibling's Queue. Keep both running host inspections, supervisor and
  worker authentication, detach, idle STATE, settled Stop, goal and
  provider checks, protected page, EOF, custody reopen and snapshot.
  Keep the existing stopped recovery path and budgets.
* Extend the Fork origin, empty Queue and bounded sample fixtures.
  Count required pre-seal reads and prove refusal still holds before
  paging. With the same pin and a sealed peer that would refuse Queue,
  require zero Queue calls for that writer, one protected page and both
  running inspections. Cover resumed and partial cohort cases, unresolved
  binding through exact lookup, unbound suffix, final versus sampled
  cut, crossed receipts, changed owner or files and lost authority.
  Use the existing cold-only and archived-app controls. Report focused
  normal and race results with the exact source and per-writer counts.
  Join both packages before installed acceptance. Reuse the qualified
  native control and existing Fork and cohort runs. The planned stopped
  inventory and archived Delete on `836e0a98` consume neither live path.
  This gives no live shutdown claim for that reader.

Command `19169` reached the outer CLI prepared journal on its first
Fork Archive. Six InspectCurrent starts and 42.556 s across separately
bounded commands do not identify a failed cut. No host Stop was logged.
The recovery defect alone cannot explain a first unbound issue. A sealed
Queue refusal followed by stopped recovery fits the counts but remains
unconfirmed. In the existing private failure capture preserve the
primary error and compare
the original `.archive.json` and `.archive-cleanup.json` before teardown.
Report only phase, equality, binding and receipt status, and drain
presence. Do not retry. Keep the installed Fork and cohort lifecycle
assertions and the separate cold comparison on their allocated runs.

**Cohort progress after Revive (`ca0ef3d2`).** Ready for lead allocation
to 4 after the command recovery change. Own only
`portal/internal/session/lifecycle.go` and `lifecycle_test.go`. The current
`SampleSnajpagentArchiveCohort` emits inner schema 5 with `completed_resume`
for a successor. Ruby and `SnajpagentArchiveRecord.Valid` support it.
`managedDrainEvidence` accepts only cohort schema 4, so
`ReadManagedDrainProgress` fails before `matchingArchiveCohortOperation`
can compare the record on live Delete or a repeat Archive. This is a
source finding. Neither the first solo Fork nor a guest failure proves it.

* In the cohort branch accept the existing schema 4 without a Resume
  arm and schema 5 with a `completed_resume` object. Reject other versions
  and mismatched shapes. Leave solo handling intact. Use the same
  `freezeManagedDrainCohort` projection for both. Keep the schema and
  **entire** completed arm, including any source archive link, owner,
  worker and ordered member proofs, in immutable retry evidence. Keep
  the sampled roster, grant, attempts, cuts, request IDs and owners.
  Exclude only the existing progress fields, including final IRC cut
  and prepare watermark updates. Never project out nested Resume data.
* Return the untouched private record from the same bounded journal
  read. Retry evidence identifies the operation. Only the original
  typed comparison, completed custody and full pair checks can admit
  progress, IRC release or shutdown. Preserve outer Archive 6 and
  removal 3, selectors, phases and the separate archived Delete rule
  that binds the drained inner record to its archive operation. Keep
  the existing size and JSON checks. No extra reads, host or native
  calls, format conversion, deadline or rollback change.
* Extend `TestManagedDrainCohortRetryFencesTheOriginalSample` and the
  existing progress file fixture. Exercise `PendingLifecycleProgress`
  and `ReadManagedDrainProgress` on Archive prepared and Delete
  thread_retiring. Check identical evidence across legal progress,
  distinct evidence on changed Resume link, owner, member, original
  sample or request, and the complete current raw record on each read.
  Keep schema 4 and solo controls. Hold unsupported or missing arms
  and malformed cohorts. Report the exact revision and focused
  `go -C portal test -mod=readonly ./internal/session` results for
  managed drain and pending lifecycle cases, also with `-race`.
  0 assembles separately from 4's command and 5's Web changes in the
  lead's rebase window. Reuse the planned B Revive to live Delete for
  installed coverage. Keep `836e0a98` limited to its cold use.

**Host acknowledgement after native preparation (`a233d82f`).** Ready
for lead allocation to 4. The [installed Fork](/tmp/sj-fork-a233d82f.LeGWCJNZ/outcome.md)
reached Ready and both exact Prepared records. Systemd stopped the
child. Neither copy advanced to drained. No helper reply, root drain
bit or later `InspectCurrent` was captured. The specific refusal remains
open. Independently, the same-boot host can return Stopped to a passive
observer while `prepare` still refuses a successor. Only the original
conditional host Stop can confirm or publish the required acknowledgement.
This decision applies to managed Archive and live Delete, including
successors. It does not change the host protocol or retained formats.

**4 owns the command and Web join.** Use the existing
`portal/cmd/workspace-portal/snajpagent_archive{,_pair,_cohort}_linux.go`,
`portal/internal/web/snajpagent_archive_{preflight,stopped_team}_linux.go`
and adjacent tests. Keep the two facts distinct throughout the call.

* Require the original authorized Archive `prepared` or removal
  `thread_retiring`, reconciled journal and recovery copy, live tracking,
  exact operation, validated positive seal for every frozen writer,
  origin, Ready digest, current binding and retained target. Keep the
  original borrowed transition, creation and runtime locks, Team custody,
  roster, settled deliveries, grant and final IRC cut where applicable.
  Recheck authority, matching progress and locks after waits and before
  issue and publication. Preserve the full live recheck before the
  original running Stop. Solo uses its existing inner `prepared` record.
  It has no separate issue bit. A live solo re-entry still requires
  the entire original live sample and positive match before any
  conditional issue. Cohort persists `draining` first. For a cohort only
  that fresh transition can stop a running host. A reopened `draining`
  with a running host holds.
* Use the existing `sessionlifecycle.Controller.Stop` and require its
  exact `DrainProof.Target()`. A successful reply supplies the acknowledgement
  for this call. Keep it through the remaining proof. Do not send Stop
  again on a later page, custody or save error. A stopped service, a
  historical Inspect or a passive current observation alone never
  supplies that acknowledgement.
* On an uncertain Stop reply or re-entry with the original sealed
  operation still undrained, allow one terminal reconciliation under
  that admission. Include a cohort found already stopped. First prove
  the **current** exact terminal invocation with `InspectCurrent` and
  rejoin retained custody without a live socket. Only then call the same
  conditional Stop on that immutable target for the missing proof.
  Keep the original `Restart=no` unit and uninterrupted exclusion.
  The helper either returns its recorded receipt or records the terminal
  drain under its existing lock, with zero further systemd Stop jobs.
  Require fresh matching current Stopped after acknowledgement. No
  automatic second running attempt, loop, new target, descendant stop,
  start, generation, native prepare or worker action. Hold on pending
  job, live or unknown recovery observation, wrong or noncurrent tuple,
  unproved reboot, lost exclusion, cancellation or missing proof.
  A historical success after replacement cannot pass current admission.
* Keep this permission explicit at the active command boundary. The
  shared passive proof functions have no authority to acquire an
  acknowledgement. Keep drained re-entry, completed Archive, archived
  Delete, Revive's predecessor checks, cold HTTP and inventory free of
  host effects. Never backfill an older published drain. Preserve the
  exact original and successor checks on Resume, including historical
  predecessor Inspect after replacement, issue checkpoints and the
  separate `DirectCovered` gate. Uncertain Start or worker issue still
  permits only original lookup.
* Before advancing, require exact current Stopped, zero PID, the original
  boot, request, invocation and group under the established host rules,
  and every stopped journal proof. Keep all-writer OFD exclusion, named
  files and exact EOF, continuity, protected first page at the sealed
  watermark including Fork origin, Communication and settled turn Stop
  evidence. Preserve sidecar-first sync, exact one-step reconciliation,
  post-save solo verification and every later Ruby retirement check.
  A failed check leaves the last durable phase for explicit recovery.
* In the cohort proof keep fresh `InspectCurrent` around the stopped
  proof, after the host effect and again at final use. Within that
  single uninterrupted exclusion use the matching stopped observation
  for nested pager, store and evidence callbacks. Recheck local authority,
  exact operation or archive, roster and binding, cancellation and all
  existing pin and file checks at their original boundaries. No host
  subprocess per callback. Discard the observation on release, loss or
  re-entry. Keep the final exact host comparison before success.
  [4's stopped pager control](/tmp/sj-a233-drain-discriminator.JaPfhlSS/evidence.md)
  modeled 1.848 s per observation using the running helper timings.
  Five nested calls expired at 8.006 s with 18.296 s left on the
  parent. With the two outer checks, the page took 149 ms and retained
  all five local callbacks. The original solo Fork page took 107 ms
  with no nested host calls. The control used a synthetic page helper.
  No installed stopped duration was captured.

**Bound only the work that needs it.** The [guest clock](/tmp/sj-fork-a233d82f.LeGWCJNZ/guest.build.log#L13058)
shows 51.051 s for the shell. The first continuation inspection to Stop
close took 25.475 s. The Go clock began earlier. Remaining work includes
acknowledgement recovery if needed, sealed proof, sync and passive reproof.
The original 30 s does not reserve this time. For a lead and one member
with IRC, count one release inspection, three live passes of four
inspections, then current, ordinary Inspect, Stop and two stopped checks.
Those 18 helpers alone would take over 33 s at the same modeled cost.

Use one absolute maximum of 90 s from command scope entry for the live
shutdown continuation only, including setup, every wait, recovery and
publication. Keep the normal 30 s for initial sample, already drained
or archived proof, worktree and Revive. Select the longer bound only
for the original active pair. Never restart a clock at a phase boundary
or detach from earlier cancellation. Keep host 25 s, page 8 s and all
native and evidence limits. Validate the bound with the delayed control
below before release. Ruby invokes separate commands before tracking
and runtime retirement. Measure the complete CLI as well as the first
continuation. The registered 110 s guard covers the whole CLI, including
the initial sample and these passive calls. Report any demonstrated
outer conflict to the lead before another guest. Keep the 3600 s guard.

**Proof before allocation of another installed run.**

1. Join the [local control](/tmp/sj-a233-drain-local.bzj1c7jx/controls.log)
   to `archiveFixtureHost`, `TestSnajpagentArchivePairPersistsOnlyForwardReceiptTransitions`
   and the stopped reader seams. Use real retained proof and persistence
   where supported. Keep separate component evidence if the local
   process cannot satisfy installed systemd cgroup custody.
   Model the installed host at the existing runner. Count and delay
   the actual serial calls, retaining local work. Record only stage,
   elapsed and remaining parent, Stop outcome, current proof, authority,
   OFD/EOF, page, pair and final verification outcomes. Compare the old
   and corrected bounds, including an earlier cancellation during Stop
   even with a valid reply. Distinguish cancellation before passive
   dispatch from a timely stopped reply followed by a failed named file,
   page or admission. A modeled hold cannot identify guest 12036's cause.
   In the next allocated disposable case keep the existing failure
   projection and match the original target to a closed host drain
   status if available there. No raw ledger, response or journal output,
   production probe, extra effect or automatic command retry.
2. Cover fresh and reopened solo and cohort, exact Stopped, lost or
   Unknown then terminal, durable acknowledgement with lost reply,
   failed final proof and interrupted sidecar sync. Reject wrong target,
   stale seal, drift, still-running recovery, pending job, old boot
   without drain, successor even if stopped and revoked authority. Assert
   zero effects on passive entry and one manager stop at most. Preserve
   every writer check and count the two stopped observations around
   cohort proof independently of page and member count. Run focused
   normal and race Go cases for command, Web, hostcontroller,
   sessionlifecycle, ownerlaunch and history. Reuse the pinned native
   Fork proof and `test/snajpagent_runtime_host_test.rb` exact Stop,
   unrecorded drain, successor and passive file and manager controls.
   5 supplies the host evidence. No Ruby or native production change.
3. Give 0 the reviewed consumer revision for assembly. Reuse 4's Fork
   and 3's cohort fixtures for the remaining installed proof. Require
   first Archive, cold rows and exact seals, eligible Revive with one
   successor, subsequent work and reseal, live and archived Delete,
   original parent preservation and terminal inventory. Keep both
   forward readers passive with their separate 8 s Go and 10 s Ruby
   limits. Preserve rollback refusal and the private `836e0a98` cold-only
   reader unchanged. Its solo inventory and archived Delete perform no
   active acknowledgement. No trial activation follows from this brief.

**Creation evidence for shutdown and replacement (`da262506`, `7e2704dd`).**
Apply this to confirmed Archive, live and archived Delete, cold reads,
Revive and subsequent cycles. Keep the existing admission for each
creation. The qualified paired writer in `snajpagent_new_installed_linux.go`
accepts more than the earlier text-only preflight.

* Schema 6 New and schema 8 approved Plan retain `InputProved`, the exact
  original issuance, wire commitment and committed Submit. Plan still
  requires its approved text. Paired New allows separately authorized
  automatic goals and uploads, including files alone. Match the original
  caption digest even when empty, ordered selection, private commitment,
  issuance and annotated v4 proof. Never recreate wire from current files.
  Keep file custody and disclosure separate. An initial preference neither
  implies active goals nor authorizes restart. Require the existing idle,
  settled Stop, policy and zero-active-goal checks. Leave restored policy
  held pending fresh authorization. Keep older New modes unchanged.
* Schema 7 Fork has `ForkProved`, zero Input and no issuance or preparation.
  Verify the original r3 child, receipt, startup seed and commitment,
  `forked_from` and state-only creation against sequence 2
  `session_forked`. Keep the fixed solo scope and both seed versions.
  The parent can be gone. A later real input never replaces this origin.
  Never invent a Submit, initial goal, grant or parent lookup.

**3, native.** A supervisor needs to close and reopen an independent
branch before its first local turn and after work, without running the
inherited exchange. In `src/app.c` bind the existing prepare proof
`initial_seq,initial_request_id` and final two fields of the fixed
11-field `--resume-cut` to **2 and the fork operation** for that branch.
The event's random display `request_id` is separate. Only the required
fork feature and validated event on this child select the branch. Keep
the original Submit meaning everywhere else. No new flag or journal event.

At prepare and under the replacement writer lock verify the same complete
prefix, event, IDs, seed digests and W. Recheck the inherited fields and
seed objectives against the complete fresh fixed-provider masks using
`managed_fork_fields_safe` and the current key check. An untouched seed
has no serving credential or continuation to attest. Fold its pair once,
with zero local turns. For actual work require each original serving
scope, full request coverage and ordinary adjacent v3 proof and close
starting at local turn 1. Preserve all disarm and uncertainty holds.
Restore the held state without work. Permit a fresh explicit child
submission at the proved frontier under the normal controller and policy
checks, including after an untouched restore. Never release an error hold.

In `src/history_helper.c` and Go `history/protected*` allow the existing
`fork` request with optional echoed `sealed` instead of `initial`. Only
this combination gets 896 bytes for the extra watermark. Check the exact
ancestor including a cut at the seed or permitted setup before any local
turn. The seed has no producing writer. Verify each subsequent whole group
against its actual writer interval, including on indexed reads. Reject
crossed origins, changed child, seal or prefix and groups spanning a cut.

**4, custody and lifecycle.** In `sessionlaunch` expose
`LeadCustody.Origin() (sequence uint64, operation string, err error)`
on admitted custody from the two proved phases above. Preserve the
original continuation and Ready digest. Carry the pair through existing
sample and cut fields, checked against the exact original receipt and
phase at every transfer. Never infer kind from a number or absent file.
Retain `ForkProved` and the original operation and commitment in successor
custody. Clear only the startup seed payload from the Resume worker,
compare that omission explicitly and never pass the fresh Fork descriptor
again. Keep exact predecessor links, owner intervals and issue recovery.

Join `web/snajpagent_{retained,archive*,revive*,inventory*}` and the
existing command preflights to the same proof. Keep the current record
formats and fence packages that cannot read or drain these arms.
An exact prepared shutdown and verified protected EOF allow cold custody
even when the lead lacks `direct_covered`, including an annotated New in
a proved cohort. Preserve every member proof. Require positive replacement
coverage for **all** owners before restoring tracking or issuing a host.
Private annotations remain cold-only under the source rule below.

**5, Ruby.** In `libexec/dev-session` match both manifest shapes through
finalization and restore. Require the exact Go preflight for each. For
Delete require the input selector for New and Plan and its proved absence
for Fork. Validate against the digest-bound creation at its original or
exact retirement location on retry. Reject stray evidence.

**0, existing callers.** Join `history/{helper_wire,protected*}` and
`web/snajpagent_history*` to the same live and stopped `ForkPageOrigin`,
continuity and cursor binding. Add `Continuity *ProtectedContinuity` to
`ForkProtectedAdmission` and `Fork *ForkPageOrigin` to
`StoppedProtectedAdmission`. 4 supplies the verified origin from
`snajpagentForkPageOrigin` to the idle pin and archived history. Keep
the pager's Submit fields empty for Fork, even with a seal. Use proved
phase and `Origin()` for existing writer and Stop admission and ID
exclusions in `snajpagent_{writer_claim,delivery_claim,stop}*`.
Preserve both Stop claims and original lookup.
4 owns archive files and inventory, 0 owns pager and caller files.
These owners can proceed separately on this contract.

Extend the existing native session-view and history-helper, Go sessionlaunch,
history, Web and Ruby lifecycle cases. Pair the real qualified child and
consumer for seed-only Archive → cold read → Revive → explicit Send →
reseal, plus live and archived Delete. Include copied inactive goals,
lost reply and partial selector moves, changed operation, missing input
on New, stray input on Fork, unchanged legacy and Plan controls, opted-in
idle New and an annotated upload with cold read and zero replacement
effects. Prove one inherited pair, no startup work, one local result,
unchanged parent and refusal by incompatible readers before enablement.

**Cold read, 0 with 3.** Require the same current stopped proof before
cleanup and on cold reopen. In `ownerlaunch/journal_linux.go` under
lifecycle exclusion pin the private session directory, existing
`lock` and `journal.bin` without following
links. Hold a nonblocking Linux OFD read lock on the whole lock file
against the native POSIX writer. Require unchanged identities and exact
EOF at W. Recheck through use. In `history/protected_linux.go` reuse the
protected pager with this separate stopped check, frozen W and original
instance, input and file IDs. The native helper already checks these
inputs. Prove a cold protected page with the original masked rows and
unchanged bytes. `CertifyStopped` uses caller-supplied literals and
`JournalPin` requires a live writer. Neither supplies this proof.
Keep the live opener strict. A separate archived read must join
`FindSnajpagentTracking` in archive to the terminal copy, retained
creation evidence, original root and a fresh read-only audience. Recheck
through bounded publication. Drop old live grants, cursors and helpers.
No live tail, controller, dispatch, retry, attach or successor grant.

Repeat lost-reply and sync cuts in `sessionlifecycle/archive_drain_linux_test.go`,
scope and withdrawal in Web and store tests, and writer contention,
truncation, suffix, replacement and missing coverage in
`history/protected_paging_linux_test.go`. Run focused Go and race,
Ruby `test/dev_session/{lifecycle_access,archive_cleanup,archive_retirement,revive}_test.rb`
and the unchanged ordinary Codex controls. Require one real disposable
archive and cold reopen with no new input, provider call or launch before
exposure. Keep automatic archive closed.

**Revive from that stopped cut, 1.** Bind the confirmed native target
through `web/lifecycle_target.go`, `session/lifecycle.go` and
`dev-session`'s existing revive journal. Version native journal fields
in both readers. Recheck the terminal archive, current drain, files and W
under the same exclusions before issue. Restore exact heads,
schema-8 active tracking and fresh scratch. At `runtime_starting` use
`hostcontroller.Start` with a fresh rooted request on the same host
instance, original descriptor revision and closure, naming the drained
request in `replaces_request_id`. Only the request and invocation change
on the host. Retain `instances/<id>/members/lead` and its dotdir.
Before `StageWorker`, match archived `ReadySHA256` to `json.Marshal` of
the predecessor `LeadCustody`. Stage a fresh `WorkerWireResume` with
the same native ID, original commitment, cwd, frozen config and selection.
Bind the prior owner, worker ref and canonical cut in a managed-only
projection on `WorkerRequest`. Compare decoded requests by value.

Under supervisor mutation exclusion and member EX, require the existing
canonical `worker-launch.json` in Ready state. Validate its old binding,
replaced descriptor, owner and boot. Recompute `LeadStageRef` on that
observation and request against the archived ref. The custody digest
covers a different object. Missing or conflicting evidence holds.
Take `PreviousOwner` only from this record. Replace it once with synced
Pending under the successor binding, validating each owner on its own
boot. Recheck launch authority at both host Start and worker Resume
writes. Sync each issue first. After possible issue use only exact Inspect,
even if the old Ready remains. Never use legacy worker replay. Require the new
supervisor's synced Ready witness, fresh SV/1 instance, same ID and W
through detach. Before clearing the journal, atomically record current
custody linked to this operation in the existing `sessionlaunch`
continuation. Preserve New and its input proof unchanged. CLI and Web
resolve that successor with fresh grants. Never replay New, transfer a
lease, redirect an old claim or infer an unknown result.

**Team Revive.** Settled Communication alone uses the
ordinary lead cut with consent expired. Hold a member-bearing restore
before effects until the same `sessionlaunch` continuation covers the
entire frozen roster on one replacement host. Preserve membership,
Add/Ready and assignment proofs. Independently reauthorize each role and
execution ceiling. After successor lead Ready use v2 `StageMember`,
`MemberStageRef` and `ExchangeMember` with `worker-resume` and `worker-inspect`.
Freeze a new request ID, empty Name, same member, AddID, incarnation,
config, cwd, tool digest, IRC capability and first assignment commitment.
Use that assignment's original Submit sequence and ID in its sealed cut.
Take the session ID from verified Ready. A named Start has none in its
request. Recompute the predecessor's member ref under member EX. Require
exact `PreviousOwner` on Resume and its Inspect, zero for Start and its
Inspect. Match each boot separately. During recovery admit against the
exact issued continuation and successor lead witness under lifecycle
exclusion, without reopening ordinary Team scope.

On Linux VM managed `--resume ID` append to `--resume-cut CUT` the same
qualified suffixes in order, `--host-tool-v1 SHA256` for member FD 4 and
optional final `--irc-control-v1` for inert FD 5. Preserve FD 3 READY/EOF,
fresh channels, original instructions, no Fork payload or member selection.
Require verified coverage through each W including any protected coding
turns and unchanged sources below. Otherwise retain cold access. Sync each
issue first. Inspect alone can recover the same invocation's synced Ready
and fresh Report binding and IRC registration where required. Never recreate
channels on Inspect. Publish together after all detached proofs. Resolve
current Report and new IRC grant instances from this mapping while keeping
the original Ready and claims intact. No inherited grants, traffic or replay.

Keep the grant wire unchanged. In `SnajpagentIRCGrant.valid` check both
instance IDs as distinct 32-digit lowercase hex values and retain all
membership and session checks. For explicit enable CAS, activation and
live access, join `currentCustody` and `CurrentSnajpagentReadyMember` to
both fresh supervisor refs and receipts. Require the original pair or the
fully published successor pair with exact predecessors. Inspect under Team
SH and recheck unchanged custody under EX for CAS. Inside `GrantIRC` compare
the supplied `IRCCohort` directly. Closing permits only release of that
exact pair. Keep loss fencing immediate. Revive leaves absent grants inert
and revoked grants bound to their historical owners. Neither authorizes
traffic. Fence readers that reject retained successor IDs even after revoke.

Exercise capture before issue, rapid replacement and restoration under
contention, watch loss, lost release, interruptions between seals and
replacements, and unchanged protected rows for all.

**Repeated Archive and Revive, solo and Team.** Keep New, r3, each
Add/Ready and first input immutable. In `sessionlaunch` keep loading by
creation identity. Use the last published `LeadCustody` and each current
member for Archive, live Delete and the next replacement. Verify the
restored binding and Ready digest at their frozen revision, then verify
the ordered suffix separately. A later Add starts on that current host
with zero previous owner. Existing members resume from their immediate
sealed worker, even when that worker itself resumed. Require the exact
replaced request, boot, ref, owner, files, native ID and first input at
each transfer. Partial publication stays fenced.

Version the existing Resume and archive records together in Go and Ruby.
Carry the source `ArchiveOperation` and `ArchiveSHA256` from managed
Revive. When archiving a successor, freeze its completed Resume proof
with this link in that operation's immutable `lifecycle.json`. Keep one
level only. Under lifecycle exclusion compare the whole completed arm
and drained record before replacing it with the next Accepted request.
That record now supplies the predecessor for recovery. Preflight record
sizes before effects. Pending allows only the identical operation and
Inspect after possible issue. Publish the entire new cohort together.
For a legacy first transfer the original continuation and exact embedded
predecessor cuts suffice to reach the original writers. Missing later
links or incompatible package readers hold. Never search by directory.

Expose from verified custody, separately from the bytes hashed for
`ReadySHA256`, each worker's current owner, original input, optional
incoming seal from `ManagedResume.Cut` and issuer intervals on the same
files. Follow exact archive links once per admitted read as needed.
Each writer owns (incoming W, outgoing W] through its final cut, or
through the current pin while live. Equal cuts prove no intervening work.
Match Direct, Composer, Team, Communication and IRC claims and inventory
digests to their issuing owner, binding prefix and terminal proof there.
Keep old claims reserved. Exact passive results stay with the issuer.
Uncertainty cannot be redirected.

Under destination EX extend `ReadSettled` to accept a prior Stop only as
a proved barrier. Verify the unchanged intent, suppression, both claims
and `VerifyIdleJournalChain` from FinalIdle through its owner's seal,
then each transfer and later same-file cut. Also allow proved later idle
work on the same owner without IRC. Preserve original target and IDs.
Only the fresh later-work test under Repeated Stop may roll the exact
slot across a proved transfer using the existing aliases and full CAS.
Old retries remain stale. Revive issues no action.

**IRC eligibility on Resume, 3 and 4.** In `src/app.c` choose the same
proof at `prepare_shutdown_action` and `managed_resume_restore_protection`.
FD 5 alone says nothing about role or selection. A selectable lead with
inert FD 5 keeps the direct v2/v3 checks below and guarded Send. Preserve
the selection and goal options before the final IRC suffix. Never apply
the member input exception to it. Only a fixed gateway owner with FD 4
or FD 5 takes the supervised typed path. FD 4 excludes selection.
`providerconfig.Prepare` puts an unused keyless login before the gateway.
Resolve the fixed gateway by configured identity in both mask and scope
checks. Permit that dormant stanza only with no fallback, no other
serving route and exactly one unchanged gateway key in the complete mask
set. Keep the one-provider case. Do not rewrite the frozen config.

For these installed owners give positive `direct_covered` only for the complete,
closed prefix through W. Reuse the bounded restore checks where live
evidence falls short. Require a scoped gateway completion, fresh key
comparison and all actual serving scopes. Only the fixed supervised
path can restore v4 with `snag_history_restore_protected_turns`. Private
annotations, missing coverage or unresolved compaction hold replacement.
Never retry another proof path.

In `web/snajpagent_revive_linux.go` replace both IRC holds only for the
qualified pair. Before tracking restore and again before host issue match
every original launch, config, role, cut and channel requirement to its
own sealed receipt and fresh authority. Require positive coverage and
the original input at that W. The installed mixed menu requires valid
enrollment and the 12-field cut with `auth_revision`. Fixed owners take
11 fields. Hold unsupported shapes or incomplete cohorts before effects.
Enrollment proves availability only. Native rechecks source equality
under the writer lock before READY. Later drift holds the issued operation
for exact Inspect. Exercise a selectable lead with inert FD 5 and a
login-first fixed member together. Verify unchanged W, no automatic work,
IRC inert until a fresh grant, one guarded follow-up and rejection of
swapped proofs and changed sources.

**Managed resume, 1 and 2.** In `ownerlaunch` and `src/app.c` reuse the
private FD 3 `--internal-managed-new-v1` launch with `--resume ID` and
`--resume-cut` replacing
`--name` and `--initial-sha256`. Pass colon-separated decimal dev/inode
pairs for directory, lock and journal, then SV/1 seq, end, lowercase
SHA-256 and the original Submit sequence and request ID. Drop the stopped
OFD lock just before worker dispatch under launch
exclusion. Under the native writer lock open only those existing files
and check exact EOF and W with `SNAG_TAIL_REJECT` in `store_lookup.c`.
Bypass ordinary repair, trash, saved hooks, option writes and automatic
work. Validate the original frozen config path and digest, authorized cwd,
selected primary, auth and policy before READY. No first-input hold.
Keep goals, queue and Stop holds until explicit fresh authorization.

Sync `direct_covered` from the exact `prepared` receipt before teardown.
Require true for private resume. On the direct path this means protection
was armed, eligible and covered every turn at W. A reload
can disarm without moving W. Under the writer lock reuse the bounded
protected pair scan once through W, anchored to the original Submit.
Verify every adjacent v2/v3 receipt and close. Rebuild `covered_turns`
and `covered_pairs` in memory with `direct_protection_pair` on the original
prompt and final bytes. For each serving provider/model compare its
`response_completed.continuation_scope` with
`snag_context_continuation_scope` on the fresh attached credential. Require
coverage of every masking source. The unused login stanza contributes
no key in gateway-only mode. Missing proof, a changed key or extra unproved
sources hold resume and preserve the cold read.
Keep credentials and scopes inside native. Persist no new secret or digest.

**Unchanged mixed owner, 2.** OAuth scope survives token renewal. Give
Linux callers a revision of the actual stored ChatGPT login. Old readers
require exactly six JSON keys. In `src/auth.c:write_tokens` put the fresh
32 lowercase hex `snag_random_id` already made for this write in
`user.snajpagent.auth-revision` on the exclusive temporary inode before
fsync and rename. This one file publishes both on save, refresh and
rollback, even for identical values. Never copy a previous revision.
Older readers still work. Old writers, unsupported attributes or tag loss
leave ordinary auth usable and no mixed handoff. No backfill on read.

In `auth.c,h` sample the tag on the same FD decoded by `read_tokens_sample`.
Reuse the stable name, precedence and file checks from enrollment. Bind
the tag to dev, ino and ctime seconds and nanoseconds to reject ordinary
in-place edits retaining the attribute. Only native atomic writers are
supported. Pin this revision in `app.c` at the original mixed seed.
Never transfer it to refreshed tokens. Preserve live renewal and masking.
At prepare require the same pinned, attached and freshly sampled login,
including account and access value, and compare the fresh gateway file
with its retained snapshot. Require the exact deduplicated two-source
seed to equal the entire live union. Refuse extra sources, any lost
coverage or no covered gateway completion. A failed gateway attempt alone
has no key-bound scope. Track that fact at durable close and recover it
in the same prefix scan. Clear temporary values on every exit.

**Mixed binding, 1 and 2.** Extend preparation to the proved selectable
relay. Carry `auth_revision` (`tag.dev.ino.ctime_seconds.ctime_nanoseconds`,
canonical decimal numbers) only in its private positive receipt, bound
lifecycle/worker evidence and one final colon field of `--resume-cut`.
Require it for mixed restore only. Keep the original launch, menu,
auth directory and selected tuple. Recheck current enrollment and match
the exact pinned revision on the successor's actual seed before READY.
Require a matching gateway completion plus every serving scope, including
the actual fallback. Rebuild the same bounded union. Keep the existing
account fence, guarded Send and diagnostic suppression. No revision in
enrollment output, public state, transcript or browser. On uncertainty
retain cold history and allow separately authorized New without replay.

Allow only a verified successor through `direct_public_response`'s
resume guard. Retain the initial request ID for exclusion. Keep automatic
producers disarmed without blocking explicit input. READY grants no work.
Require fresh successor authority, idle frontier, controller or terminal
origin and current coverage at admission, including off mode. Keep the
actual request's full context comparison and normal permanent disarm.
No initial resubmit, preview or unguarded retry.

In `history/protected_linux.go` and `src/history_helper.c` bind the fresh
writer pin and original input to one optional, echoed `sealed` watermark on
repeated pages. Size just that request for the extra bound. Source it
only from verified lifecycle custody and include it in
the helper key. Verify the exact closed ancestor before publishing. Its
hash binds all previously proved producers through W. Return actual receipt
instances even on indexed reread. Require the successor on every later
pair and reject straddles. Keep ordinary single-instance reads strict.
Use this same request for live, stopped, member and lifecycle preflight
reads, including negotiated `turns` and `final`. Check the echo and
each producer over the whole input or start through receipt and close
against its custody interval. Verify through final EOF for sealing.
Count complete groups, including interrupted and empty v4 groups.
In native `history_helper.c` replace the single `sealed_instance` check
with each indexed group's actual producer inside the hash-verified
prefix. Exclude the current writer there and retain the strict suffix.
Apply the creation evidence rule above to Fork. No producer list on the wire.

In `src/app.c` allow shutdown of an untouched restored lead under its
initial automatic-work hold. Distinguish it positively from an error
hold. Only a durably closed cancellation with no pending signal can
count as settled. Keep all other idle and coverage requirements. Reuse
the existing prepare and restore scans with original input, fresh source
checks and actual new writer receipts. An interrupted selectable prefix
does not acquire direct coverage. Never Submit or release work to reseal.
Exercise A → B → C with work and an unchanged cut, guarded Send, later
Add, prior Stop and claims, live and cold pages, active and archived
Delete, lost issue replies, wrong issuer and a group spanning a seal.
Check that unchanged reads avoid rescanning archives per row.
In the revive case prove one explicit Send includes the original context
once, both masked pairs page together with the new v3 producer, and stale
cursors, same-W disarm or key substitution admit no new work.
Extend the existing auth and managed cases for old six-key reads, fresh
tags on replacement and rollback, both literals masked after mixed
revive, and cold-only access after tag loss, same-account renewal,
in-place change, extra prior value or fallback without a proved key.

**Delete and rollback, 1.** Under separate confirmation seal the exact
target in removal metadata and journal before retirement. Reprove the
archived drain or drain the current live target under the existing force
rules. Preserve the retired instance by ID. Move its exact slug selectors
to private recovery alongside tracking, leaving shared auth and delivery
claims in place. Sync retirement and the deletion epoch before releasing
the slug. Retry only that removal, including metadata-only interruption.
Withdraw creation and writes first for rollback. Keep the capable selected
app and roots in paired read for recovery. `workspace-host rollback`
still refuses. Permit a forward recovery switch only for a proved pair
with drained owners, both inventories under transition EX and support
for revival on the retained closure. Unknown state holds. Fence every
destructive entry and require separate verified retirement for unregister.
Selection transfers forward recovery even on a reported failure.

In the existing lifecycle cases interrupt each issue and custody replacement,
verify one transcript, unchanged masked prefix, no startup work, stale
owner refusal, exact Delete replay and incompatible switch refusal.
[Selection failure boundary](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/libexec/workspace-host#L807) · [Rollback refusal](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/libexec/workspace-host#L1373)

**Verification endpoints.** Existing source fixtures cover preflight refusal
on a native binding, current unregister refusal on creating, retained and
unsafe bindings, and library-level exact drain/retry/legacy-reader refusal.
For the new implementation, use the following disposable matrix. Record each
endpoint's actual source SHA, selected and candidate closure, command and
outcome. Scope a compatibility claim to the exact pair and direction tested.

| Receiver and check | Required observations |
| --- | --- |
| Private inventory and host quick checks | Run `go -C portal test -mod=readonly ./cmd/workspace-portal ./internal/web ./internal/session ./internal/snajpruntime/sessionlaunch ./internal/snajpruntime/stop ./internal/snajpruntime/sessionlifecycle` and `ruby -Itest test/workspace_host_test.rb -n /snajpagent/`, naming the new host cases with that filter. Exercise authorized empty and ordinary Codex/Pi, each row and intermediate CAS above, live-looking versus stopped retained evidence, lost issuance, partial sensitive tracking, exact and foreign ack, mixed ordinary/native slugs, symlink, size/permission errors, stale registry/profile and expired read. Assert exact phase/reason, sanitized outputs with synthetic canaries, unchanged files/registry/profile and zero lifecycle, replay or native calls by inventory. |
| Disposable host and mixed versions | Exercise `workspace-host prepare --source PATH`, ordinary and exact `switch --source PATH [--from-candidate]`, `activate-prepared --artifact ID --attempt ID` with state introduced after preparation, `rollback` and `unregister NAME`. Use both pinned hosts as predecessors/targets of the inventory-capable candidate. Include legacy archive/delete/revive refusal and an archived native manifest carried across the proposed switch. Assert the documented predecessor gaps explicitly. On held candidate actions verify zero quiesce, unit stop, registry removal, runtime quarantine or profile selection. On verified absence compare ordinary outcomes with baseline. |
| Later archive/transition action release | Boot disposable installed packages only after allocation. Crash before/after target sync, host stop, ack, stopped-source proof, cleanup and profile selection. Retry the original archive ID, refuse a replacement, verify journal bytes/bound and retained root, then exercise `dev-session revive <slug> --as-is` and ordinary held-queue behavior on the supported selected package. A held branch preserves every recovery resource. A successful preserve/revive pair must prove both ends before its compatibility is advertised. |

[Host preflight fixture](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/test/workspace_host/profile_transition_test.rb#L254) · [Unregister fixture](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/test/workspace_host/services_registration_test.rb#L474) · [Drain fixtures](https://github.com/aither64/dev-workspace/blob/6f1ec16cbd492ed65abd7fec271a35be83f80fc1/portal/internal/snajpruntime/sessionlifecycle/archive_drain_linux_test.go)

#### Shared receipt and ready-lead readers

**Release the exact-slug receipt read first.** At dev-workspace
`22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b`, put the two in-process
functions below in `portal/internal/web/snajpagent_retained_linux.go`. The
packaged Go command already imports `internal/web`. This placement lets
attach and inventory use the existing private decoder, including its initial
input validation, without starting a server or exporting the receipt type.
The inventory owns enumeration and the attach command owns dispatch. Neither
belongs in this reader. [Schema-6 validation](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/internal/web/snajpagent_creation_receipt.go#L110) · [Installed command composition](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/cmd/workspace-portal/snajpagent_new_linux.go#L18)

| Private function | Evidence returned under the caller's lock |
| --- | --- |
| `ReadSnajpagentReceipt(ctx, scope, admit) (ReceiptFacts, error)` | For one known registered name, canonical workspace root, trusted user-state root and validated slug, read its schema-6 receipt. Return `sessionlaunch.CreationRef`, deletion-history digest, sensitivity and SHA-256 of the **original file bytes**. Receipt acceptance identifies the reserved creation. It makes no claim about tracking, provisioning, issuance, input, readiness or liveness. |
| `OpenSnajpagentReadyLead(ctx, scope, expectedBinding, admit) (sessionlaunch.LeadCustody, error)` | Reopen that same receipt and its exact tracking, binding, continuation and compound initial-input issuance. Return original ready-lead evidence only on the complete join below. Use the existing typed custody inside the trusted command. CLI output and the host inventory response carry only their approved outcome fields. |

`admit(ctx, scope)` is a required caller-supplied recheck. For attach the
caller holds transition SH then runtime SH on the slug. For authoritative
host inventory it holds generation-checked transition EX over the relevant
writers, with any additional established exclusion required for that record.
The caller supplies current registry/profile identity, scope-specific read
permission and the expected deletion epoch. It owns checks for competing
operations and sensitive-session access. Inventory can inspect pending
lifecycle for classification under its grant. Attach must refuse that case.
Invoke admission before any private store access, including file-existence
probes, and again before returning facts or a scoped absence. Check
cancellation and compare the admitted epoch and any caller-pinned receipt
identity/digest. Use the same recheck with `Controller.OpenLead`. If
authority changes, return zero evidence. A caller cannot turn a previous
projection into a new grant. No helper acquires, transfers or releases the
caller's locks, and neither function calls New's provider-aware admission.

Derive the exact file as `userstate.WorkspaceDirectory(stateRoot, "portal",
workspace)/creations/<slug>.json`. Keep the bounded, owner-private directory
and regular-file checks, no-follow/nonblocking open and strict schema/key,
encoding and digest validation. Extract the receiver-independent file read
behind `(*Server).readSnajpagentCreationReceipt`. Leave its existing return
of the private receipt **and original bytes** intact for New. Both paths
must use the same decoder. New retains receipt ID generation and encoding,
request comparison, publication, sync, receipt-digest comparison and
one-use provision grant. A digest computed from a re-encoding would change
the meaning of that comparison. Public results never contain the private
request, raw bytes, initial text, upload IDs, wire, arbitrary key names or
decoder error text. [Existing receipt open](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/internal/web/snajpagent_creation_receipt.go#L201) · [Original-byte acceptance](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/internal/web/snajpagent_creation_linux.go#L110)

**Ready requires the original input proof.** Under the same admission,
match active original schema-8 tracking in `work`, sensitivity, exact
session incarnation, `ready`, initial goal sent, and the digest of the
accepted normalized goal text. Hold contradictory or unattributed privacy
evidence. Reopen the expected r3 ready binding for exactly one ready lead.
Use `sessionlaunch.Controller{Bindings: store}.OpenLead` and require
`InputProved`. Match the accepted reference, original owner/session/native
generation and a committed `input_received` at positive sequence for the
original operation. Validate the existing `<slug>.<receiptId>.initial-input.json`
against that receipt, owner, browser and native operation IDs, conversation
and wire/payload digests using `issuance.matches`. Perform those comparisons
inside Web. Match the frozen worker name to the original New slug. For
attach, also match the descriptor app, UID, original instance directory and
canonical worker cwd to the independently admitted installation before
consuming the result. A valid r2 or r3 with creating tracking stays
incomplete. Only the original New workflow may finish tracking. An archived
or stopped source supplies no live attach permission. Attach still needs
fresh host/supervisor/worker and actual terminal-FD proof. History still
needs its independent audience and range-protection admission.
[Original lead custody](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/internal/snajpruntime/sessionlaunch/custody_linux.go#L60) · [Issuance match](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/internal/web/snajpagent_initial_input_linux.go#L56) · [Ready publication checks](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/internal/web/snajpagent_tracking_linux.go#L24)

**Failure semantics.** A verified exact-slot miss may be returned privately
to the admitted inventory caller. An unreadable or unverifiable parent,
unknown schema, unproved epoch, duplicate key, wrong file, lost grant or
contradiction yields a classified hold with zero facts. A schema belonging
to Codex or Pi goes to its established reader only under that workflow's
admission. Managed attach never falls through to ordinary attach. A receipt
miss does not exclude orphan manifests, bindings, continuations, issuances,
Stop records or drains. Only the host's complete union can certify absence.
The two functions expose no host commands, lifecycle effects, directory
enumeration, credential/model lookup, transcript reads or native sockets.

**Source windows agreed with implementer2 and implementer1.**

1. The first independent allocation needs only the new Web read file and its
   focused test, plus the small factoring of `snajpagent_creation_receipt.go`.
   Preserve the producer's method signature and private types. Implementer2
   confirmed those paths are outside the isolated New handoff. One owner
   takes this extraction once. Attach-side tests with injected custody and
   host inventory classification tests with injected exact reads can also
   proceed in separate files. Production wiring waits for the real reader.
2. Implementer2 keeps `preparation{,_store}.go`, `creation_store.go`,
   `snajpagent_{creation,new_installed,new_runtime,tracking}_linux.go`,
   `snajpagent_preparation_linux{,_test}.go` and the preparation-reservation
   guard in `libexec/dev-session`. The handoff is factoring
   `proveSnajpagentReadyInput` and `matchesSnajpagentTracking` for private
   status. Once its exact head lands, one owner reuses the passive portions
   of those checks for `OpenSnajpagentReadyLead` and the exact issuance reader.
   Existing signers, receipt writers and recovery paths keep their ownership.
   The receipt file digest is a byte-identity check. Keep
   `snajpagent_history_linux.go` on its present read contract in the first
   slice. At this pin its fixture publishes ready via an injected witness
   and uses the payload digest in the manifest. That fixture cannot establish
   the real compound issuance or the goal-text digest required for attach.
   [History fixture](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/internal/web/snajpagent_history_linux_test.go#L41)
3. Inventory calls the receipt read even for incomplete creations. It may
   call the ready join only to classify a fully evidenced original lead.
   Each caller retains its distinct live, stopped or effect authority. Lead
   sequences the command-dispatch file and any Ruby integration separately.

**Narrow regression.** In the dev-workspace shell run
`go -C portal test -mod=readonly ./internal/web ./internal/snajpruntime/sessionlaunch -run 'Snajpagent.*(Receipt|Retained|Ready)|OpenLead'`
after implementation. Use a disposable scoped receipt from predecessor
`6f1ec16cbd492ed65abd7fec271a35be83f80fc1` with omitted `hostProvider`
and one from `22ea29a5` with that field present. Check original bytes,
optional preference presence, the older decoder's extra-field refusal and
the legacy Codex/Pi guard against schema 6. Preserve the ordinary paths
at `978489a13a98f7d506e5288627c6f59f786283f9`. Include unauthorized
and revoked reads, an unsafe file, unknown schema and an authorized exact
miss. Denial before opening must count zero private reads. Revocation before
return publishes zero facts. For the ready slice, add one real tracked
fixture and remove or change its issuance, epoch, goal digest or binding.
Receipt facts may survive a missing issuance while readiness holds. Assert
no payload canaries in returned diagnostics or command output, unchanged
file contents/modes, and zero sync, repair, provider, helper, socket or
launch calls across successful and failed reads.

### Installed host unit slice

Implement a separate opt-in snajpagent systemd template in the
dev-workspace host module, with the real workspace user and host user
namespace, static owner-private scratch binds, control-group stop, and
immutable package entry. Reuse generic host parts without changing Pi.
The host input is an exact workspace/session binding, owned instance ID,
request ID, and frozen application closure and launch digest. Use
`workspace-portal snajpagent-runtime supervise` as the fixed application
entry command. Freeze a schema-1 launch descriptor with workspace, slug,
session incarnation, binding revision, instance ID, request ID, exact
application store path, and optional drained predecessor request ID. Pass
the descriptor as a systemd credential snapshot, excluding actual provider
credentials and mutable worker configuration. The application marker is
`share/dev-workspace/snajpagent-runtime.json`, with explicit schema,
launcher contract, launch request schema and supervisor protocol versions.
Package the marker with the supervisor, once implemented.
Keep provider auth, tools, unit admission, and readiness
owned by the corresponding existing boundaries. The host launcher is
limited to exact start/inspect/stop verbs and validates boot and
invocation for stop. A running systemd process still needs authenticated
application readiness. Support partial/unknown launch or stop without
deleting scratch or starting a replacement. Begin with package/module
evaluation and deterministic launcher contract tests using a fixture
application. The installed real-owner VM check follows integration.
[Host launch feasibility evidence](feasibility-host-launch.md)

### Supervisor and history slices

The supervisor runs inside the validated host unit. Its startup accepts
the exact frozen descriptor and proves the instance, request and digest
before publishing a private readiness socket. A same-workspace caller checks
peer identity and the admitted systemd invocation before sending effects.
Keep the first supervisor slice to passive readiness, identity and lifecycle
of its own control listener. Extend it to register and launch the separately
admitted exact member with ownerlaunch once launch and retained-member
contracts are composed. Unit start by itself neither sends input nor starts
goals.

The portal-side host controller owns preparation and reconciliation of the
same accepted host invocation. Derive a private instance and request path
from the admitted session binding, persist one immutable launcher input with
the exact package closure and GC protection, then call only the fixed host
start/inspect/stop verbs. Keep host and supervisor readiness distinct.
Passive reads can inspect but cannot start or repair. A stopped successor
requires exact fresh drain evidence and preserves retained session identity.
Keep this first controller package behind the existing lifecycle gate. Treat
unregister and package-switch refusal as part of enabling real creation.

The supervisor's first worker operation takes an exact already-admitted
member launch descriptor and a stable request UUID. Scope its paths to the
instance, retain one native session ID per member and record intent before
starting the owner. Reconcile only the original request following an uncertain
launch. Bind the native launch's config, executable, provider settings and
working root to the frozen request. Explicitly hold a refused or unknown
attempt. The initial operation can stay a trusted internal API until member
and portal admission are wired. Unit stop, worker removal and lifecycle
resurrection have their separate exact-effect owners.

Choose the smallest versioned transcript interface based on the upstream
committed native history reader. First prove a page from a live and stopped
owner without mutation or work admission. Bind the read to the exact
session and watermark. Translate to shared portal items in the adapter
without duplicating native journal decoding in Go.

The adapter consumes passive pages from a trusted native reader. Scope each
source to workspace, retained incarnation, exact native ID and the validated
committed watermark. Page entries carry a stable native row ID, allowlisted
user/assistant/tool role, bounded plain text, and optional native timestamp
and turn ID when verified. The native page carries a strictly earlier
exclusive cut and an explicit more flag. Use at most 100 entries and 512 KiB
of serialized data per page. Reply with typed cursor reset/expiry on lost
source or revoked bounds. An advancing empty filtered page may still have a
continuation. Build and verify the Go projection/opaque-cursor handling
against an injected native source first, with no route capability advertised
until the real reader is available. Redaction remains with native projection.
[History reader feasibility](feasibility-history.md)

Implement the native reader as a fixed private helper invocation over
stdin and stdout that can serve repeated bounded reads on one scoped source.
Use the existing native VM projection and verified journal boundaries.
No native owner, config/provider load, socket publication, or journal
repair is allowed in the helper. Require the exact full ID at startup and
an explicit prior committed watermark for live reads. An independently
proved stopped source may use its final durable bound. The portal-side
controller determines live versus stopped admission. Bound request bytes,
entry bytes, cache size and repeated projection work; preserve a typed
continuation and reset result. Validate native producer output against the
shared Go projection fixture before integration.

The Go transport for committed history opens the native helper only for a
fresh admitted retained source, reuses it across pages for that source, and
holds at most a bounded set of warm readers. Keep per-read deadlines,
response validation and explicit reset on eviction or owner incompatibility.
An authorized caller supplies exact native ID, directory and redaction
snapshot. Keep the snapshot within the private process channel. Child
lifetime and passive source custody stay with the runtime.

The first history helper projects durable assistant terminal snapshots as
whole items with bounded previews. Portal live response presentation is a
separate stream keyed to the same native item. Verify that appending an
older page cannot replace a live/final row with an earlier text fragment
and apply consistent redaction across the row. Full portal acceptance still
requires streaming response feedback.

#### Live assistant text from committed response fragments

**Keep the prompt and turn state independent.** A second direct
turn currently takes the whole transcript out of view. At `b80452fa`,
`src/history_helper.c:1383–1414,1639–1645` requires a receipt and matching
close for every pair. A cancellation can never supply that close. Preserve
that verifier for completed history. Join one [live owner snapshot](#production-protection-for-public-history-ranges)
to the [last covered page](#protected-paging-across-repeated-direct-turns).

**Stream independently proved prefixes.** At `b80452fa` the interactive
rollout commits complete UTF-8 assistant/refusal bytes before display
(`src/app_stream.c:94–133,181–228`). The reducer fixes their item identity
and append offsets (`src/store.c:2793–2853`). A completed snapshot can
finalize the provisional phase, reorder items or fail reconciliation.
It cannot rewrite those events. The CLI can already have shown them.
Execution mode can hide them. Neither display nor `partial_public`
authorizes another reader.

The late-citation example distinguishes two **whole-response** decisions.
`design/history-helper.md:182–194` and `src/app.c:7459–7466` keep an
annotated or auxiliary response out of the protected receipts. Neither
requires revoking a previous, independently authorized text range.
`438dea11` `docs/reference.md:1298–1337` requires authorization and
redaction at each publication. It permits replacement and removal.
Keep that distinction. Once the owner has proved an exact delta public
to this audience at commit, later metadata cannot change that historical
fact. It can stop further disclosure. A preview never promises the
final answer, phase, continuation or a durable row.

**Native producer and reader, implementer2.** The prefix at `a289029d`
precedes re-entry at `76691d49` and the frozen SV/1 read at `cb1df24f`
(tree `f86ac0ae`, pending independent review). This supersedes the earlier
assignment of the live snapshot to implementer0. A native viewer
can follow this text without opening credentials. The existing journal
and `forward` helper cannot distinguish a delta from bytes first seen
in a terminal snapshot. Extend the decoder, transport and flush in
`src/responses.{c,h}`, `provider.{c,h}`, `app_provider.c`, `app_stream.c`
and the direct snapshot owner below. Exercise the producer privately
before exposing the snapshot. No new journal record, parser or helper.

* At transport setup after the actual credential and `ctx->secrets`
  capture (`provider.c:1510–1517,1999–2003`), require the same fully
  proved direct request, fixed API-key sources, complete checked UTF-8
  union and zero earlier attempts. Borrow that set only within this
  request. Bind after the first `begin_attempt` initializes its decoder.
  Disarm before retry, refresh, reconfiguration or cleanup. The returned
  protection set arrives too late for streaming.
* In the raw decoder require a created response, one identified
  `role=assistant` message, an announced empty text or refusal part
  with absent or empty annotations, then matching `response.output_text.delta`
  or `response.refusal.delta`. Check the **whole frame** before crediting its
  text. Require known fields, exact item and part, stable kind and
  live phase, no previous or concurrent auxiliary source. Use the
  existing identity and content checks at `responses.c:586–645,683–738,990–1024`.
  Only the delta value qualifies. Snapshot reconciliation also calls
  `emit_text`, including on failure. Never infer the source at flush.
  Preserve ordinary decoding and terminal checks on every preview miss.
* Carry the contiguous eligible raw end from byte zero for public
  ordinal zero. Advance only through the lesser of the accepted frame
  end and the acknowledged `response_output` end on the same turn,
  response, cycle, local/provider item and kind. Join at whichever comes
  last, successful `response_record` or delayed `snag_app_flush_public`,
  before exposing W. The first flush can run inside decoding. A later
  flush can batch several deltas. Never advance on pending bytes, a gap,
  ambiguous ordering or failed acknowledgement. Stop permanently for
  that response on another item, annotation, unknown part, hosted/tool
  activity, correction or loss of eligibility. Never bridge a gap with
  a later clean snapshot. Keep reasoning, files, Team and IRC private.

**Timing correction to `cb1df24f`, implementer2.** Keep SV/1 unchanged.
The engine can flush a buffered delta inside the following frame's
input pump (`app.c:5450–5451`, `app_stream.c:305`). In `publish_view_state`
check loss first. While the protected frame is unresolved, defer just
the new state and tail together. Leave the prior published W readable
while eligible. Never advance `view_state_seq` with old text or a
provisional null. Keep cadence, input, control and attachment service
running. The engine cannot wait on its own decoder.

Coalesce to one pending publication outside the resettable preview.
On FRAME_END (`provider.c:2021–2024`) finish the existing observer first,
including STOPPED on error. If publication was deferred, publish the
latest cut once even if the observer cleared its projection. A clean frame joins
only acknowledged bytes. Disqualification with an advanced cut retracts
the preview immediately there. Without an advance preserve only the
previously settled set until the next cut. Cover early clear and unbind
without borrowing a dead stream or waiting for another event. Preserve
the ordinary later flush join. Fail closed on publication error.

**Revocation precedes the UI request.** The enabled relay borrows a
one-way closed flag and its mutex from the existing UI runtime through
presentation join. Set it under that mutex at local loss, including
early write failure (`app.c:852–855`), before cleanup, warning or the
synchronous `SNAG_UI_DIRECT_TAIL_REVOKE`. Fence normal `out` before
metrics or teardown and accepted presentation-side quit before the next
peer. Keep signal handling wake-only and revoke on engine observation.
The queued command still releases the display snapshot. It can arrive
after `read_input` (`ui.c:3421–3443`). No later state can reopen access.

For an exact active standalone `/exit`, close before its submission
echo. A chain echoes the original line once before dispatch. Keep that
echo in place. Close only when dispatch reaches the active `/exit`
after any required route capture, before any exit-specific UI wait or
effect (`eac1e37b`, `app.c:5055,5129–5134`). Never scan ahead or run a
prefix twice. With an empty queue, `/next; /exit` keeps the eligible
frozen tail. For `/retry auto; /exit`, check closure at exit dispatch
and no subsequent positive fragment. On local loss, transfer a dirty
ordinary refresh to `ui.view_state_seq = UINT64_MAX` before clearing
the dirty bit in `revoke_direct_tail`. The next ordinary publication
must carry the update at the same W with tail access still closed.

Presentation checks the flag under the same mutex at hello and tail
admission. As sole writer it holds the mutex from the final access and
revision check through one nonblocking `snag_view_channel_write` for a
tagged positive. Repeat for each fragment. A write completed before
closure stands. After closure return `unavailable` on new tail reads and
close peers with queued or partial positives without another byte.
Unlock before peer release,
callbacks or UI messaging. Never lock the service loop, wait on the
display from itself or carry `view_admission` through a UI request.
That mutex already spans controller commits and `view_bound` reacquires it.

**Deterministic controls.** Use `tests/test_provider_transport.c`'s
buffered second delta and the `test_batch_poll.c` app seam. Make cadence
due in the third delta's pump and prove the append advanced before
FRAME_END. Assert the old published cut inside the frame, then the new
cut with exactly the settled committed prefix without another append.
Repeat with the emitting but ineligible extra field from
`test_responses.c:210`. Require the same prompt with no preview.
In `test_session_draft.c` and `test_ui_input.c` stop a positive after
one fragment, close locally for a same-W write fault and separately for
normal exit, then service the writable peer before applying the queued
command. Require no further byte or complete reply. Cover an unsent
positive, a new request, the opposite completed-write ordering and
unaffected observer and controller progress. Use barriers, no sleeps.

**First independent Go release.** Use dev-workspace `fa37e567` (tree
`419f27db`), only `portal/internal/snajpruntime/sessionview/direct_tail_linux{,_test}.go`.
The sessionview tree `e0b5ef99` also matches the `ab2ae103` opener base.
Follow `cb1df24f` `design/session-view.md` and `src/session_view.c:1282–1314`.
Add `Client.ReadDirectTail(context.Context, Identity, DirectWatermark)`
returning `(DirectTail, bool, error)`. After authenticated hello
and initial `NextState`, require `direct_tail`, exact original session and
instance and the positive published W (seq, end, sha256). Under the existing
client lock use `begin`, `send` and `expect` for one passive request with
only type, session, instance and watermark. Respect the earlier deadline,
interleaved state and receipts. Check the observed cut and turn again
before return. Never await another push at unchanged W. No controller,
generation, receipt request, retry, helper, text in State or new goroutine.
Old owners give unsupported with zero tail requests and keep ordinary reads.

* Only `ok` echoes all three scope fields and carries `tail`. Decode exact
  objects including nested keys, explicit nulls, lowercase native IDs and
  hashes, positive signed-64 numbers and policy 1. Require `submit` with
  request ID or `terminal` with request absent. Null `preceding` requires
  Submit. Otherwise require `P.seq < input_seq <= W.seq` and `P.end < W.end`.
  Allow intervening checkpoints. Always bound input by W.
* `pending` may precede the turn ID and has no response, end or text.
  `active` requires matching turn and response IDs and no end.
  `interrupted` and `failed` require the turn and `input_seq < end_seq <= W.seq`.
  A response need never have started. Keep status alone when `user` is null.
  A user requires a response, role `user` and `event/<input_seq>/input_received`.
  Only active with user can carry a nonempty `<response_id>/0` preview
  with boolean `clipped`. Preserve each masked string exactly, at most
  16 KiB decoded UTF-8. Reject lossy decoding. Never infer text or a close.
* Only `empty` gives absent without error. It and `conflict`, `invalid`,
  `unavailable` carry only type and status. Distinguish stale, invalid,
  unavailable, unsupported, ordinary refusal and transport loss. Fail the
  client on malformed replies. Return zero data on every error or race.
  The owner can clear the tail at response completion before turn close.
  Only fresh idle plus full protected coverage at W restores ordinary paging.

**Release proof.** From `portal/` run `go test ./internal/snajpruntime/sessionview`
and its race variant. Script Unix peers for all shapes above, missing,
extra and duplicate fields, crossed scope, state advance, fragmented
maximum escaped text, overflow, cancellation, partial close and positive
then unavailable at identical W. Count requests and preserve the original
controller and receipt stream. After review rebuild the exact VM-enabled
test transport (the VM-off check cleared it) and pair the builds using
the disposable Go bridge pattern of `TestRealProtectedPagingPair`
(`4d5b5ee0`/`07c0a0d4`) at the existing Linux PTY and loopback gates in
`ProtectedHistoryTests.test_managed_live_direct_tail`. Use the real
`ownerlaunch.ConnectView` and its same-peer check around each passive
sample. Keep a client across the same-W fault and test fresh reconnect
separately. Bound initial state and exchange by the caller's deadline.
Prove initial null P, masked prompt, visible `answer ` before completion,
hidden split literal, identical reconnect and settled masking. At idle
read the first closed page once with the real pin and pager, compare IDs
and text and release the pin. At the second active preview require that
exact P. Check late annotation retracts the preview, original-controller
cancel retains only the proved interrupted prompt and status, W cannot
page that suffix, and the write fault revokes at unchanged W. Require
exactly two provider requests, zero catalog/count requests and no writes
or extra effects by readers. Native-only results do not prove this join.

**Before protected publication.** Keep the [live page join](#protected-paging-across-repeated-direct-turns)
separate. For a cold join during a turn, first bring in the reviewed
active-or-idle descriptor checks from `OpenStopJournal` (`ab2ae103`,
replay `7b9c3010`). Recheck the real W and pinned source around pager waits.
Verify P on those same files with the existing pager. Never pass P as
an idle pin at W. Match null P to the original New request and sequence.
Require the exact retained lead, incarnations, frozen gateway profile,
writer and peer and explicit live read audience through publication.
One coalesced observation may serve many listeners. Reuse only the
verified closed page across observations at unchanged P, with zero reverse
work for pure previews. After waits or for a later release re-read the
tail even at equal W. Reload, uncertain append or shutdown can revoke
without a state push (`session_view.c:596–604,1570–1573`). Reject late
results and clear on loss. An already answered peer has no immediate
withdrawal signal from this read. Prove retirement through flush and
browser clearing separately before exposure. No installed grant, Send
frontier, Stop outcome, stopped read or fallback follows from a tail.

**Existing private fixture contract.** The VM `forward` helper reads an
existing journal with complete synthetic caller literals. Its terminal
and preview cases below exercise rendering independently of production
coverage. Never pass production literals to this helper or fall back to V1.

At native `9a88bb9babba15f2af9715e324c8f60e9f860a41`, `src/app_stream.c`
commits the first complete UTF-8 fragment, then batches at 100 ms or 16 KiB
and flushes at close. For a public assistant or refusal, `response_output`
supplies the native response ID, public index and raw byte offset. The exact
V1 terminal `row.id` is the 32 lowercase hex characters of that response ID,
a slash and its zero-based decimal **public** ordinal. Terminal enumeration
skips nonpublic graph items. Use that ID verbatim as `ItemID` on an
`agentMessage`, with absent turn ID and timestamp, as the Go history adapter
does. Every native history row has an item ID, so the existing browser
`transcriptEntryKey` for this entry is `JSON.stringify(["", row.id, "agentMessage", 0])`.
Use that same key when replacing the preview. Local/provider item IDs can
change between streaming and completion.

| Private helper operation | Required result |
| --- | --- |
| Open | Fix the exact dotdir, full native session ID and immutable redaction setup for the child. Require a distinct forward-ready handshake. Each read supplies the exact admitted owner's non-null committed watermark `(seq, end, sha256)`. Use `snag_session_history_open`, `snag_session_history_refresh` and `snag_session_each_event_forward`. Only native code reads raw records. |
| Bootstrap | At the first admitted bound, use one bounded lookback to locate the active `response_started` or establish there is no open preview. Assemble from the proved start in public-ordinal order, from raw byte offset zero per item. If the start is outside the budget, return a typed gap with an empty overlay. Resume at a proved subsequent start or a terminal snapshot. Never display an isolated suffix. |
| Advance | Verify the new bound against the retained chain. Consume each new record in order, even when notifications coalesce. Validate ordinal, kind, phase, fragment identity and contiguous offsets before adding bytes. Return the whole current preview set of stable IDs and safe text, the certified bound and a durable-history invalidation marker. Initialize the marker at bootstrap. Advance it to the last sequence that could change a V1 page, including durable input, steering, tool labels or a terminal. Rebaseline on a gap. A pure fragment leaves the marker unchanged. Repeated bounds reuse the result after identity validation. |
| Close or correct a response | Clear its provisional rows. Completed `items` or failed/interrupted `partial_public` supply the authoritative whole items at the durable bound. V1 presents those rows once under the same IDs. Retract every provisional ordinal omitted there. `response_output_correction` can leave no terminal row. Exclude its prompt and retract the preview. A terminal and a subsequent response in one read must update durable history and return only the new active previews. |
| Gap, reset or loss | Report a typed gap/limit on incomplete projection and withhold affected previews. Re-establish a bounded position before resuming. Contradictory sequence/end/hash, changed file identity or malformed continuity resets the reader. A socket loss, helper eviction, restart, owner/incarnation, executable or protection revision change clears provisional state and requires fresh admission and bootstrap. A fork has its own identity and starts empty. A disconnected observer provides no stopped proof. |

Redact contiguous raw bytes with `snag_wire_secret_span` before publishing
**any** fragment. Protect unfinished literal prefixes at the current end. Keep
bounded unresolved bytes privately across appends so a split match is masked
in both snapshots. Keep the redacted preview and consumed offsets so later
fragments need only suffix work. Re-redact the terminal from its whole item.
Apply V1 control replacement and UTF-8-safe 16 KiB preview clipping after
redaction. Expose only assistant/refusal text to the same admitted audience.
Exclude reasoning, provider fields, private routes/IRC, tools and their
arguments/results, process streams and raw journal data. Role filtering cannot
authorize assistant prose for a different audience. Use V1's 100-row and
512 KiB serialized bounds, a 4 MiB/100-event projection quantum and a
five-second cooperative deadline plus the caller's child deadline. Mark clipped
previews and return gap/limit for unrepresentable state. Cold binary prefix
verification can read beyond the projection quantum.

**Forward fixture and shared consumer.** Reuse `history/producer_linux.go` at `95b5a17a`.
One runtime producer per admitted workspace, session/member
identities and incarnations, native ID, live instance, executable/dotdir and
opaque redaction revision owns one observer, one forward pass in flight, one
newest pending bound and one immutable result. Recheck each subscriber's
authority at read and publication,
discard late completions from a revoked generation, and release idle readers
under the runtime's existing lifetime limits. Keep forward and reverse helper
slots distinct within the same eight-child budget, counting retiring children
until reaped. The forward cursor never advances the reverse reader. Older
retains its opaque cursor, redaction scope and original verified watermark,
including V1's typed expiry when a genuine newer page displaces that prefix.

In codex-web `438dea11`, keep
`backend.Watcher.Subscribe`, the existing SSE invalidation and 200 ms browser
debounce where enabled. Reuse newest `/thread/page` presentation in
`conversation/backend/types.go`, `conversation/handler.go` and
`conversation/assets/conversation.js`. The existing `AssistantPreview`
is an assistant-only set for `displayRows`, with opaque generation and
positive JavaScript-safe revision. Keep a proved prompt and turn status
separate on Newest. The private `b1220c30` browser still requires idle
whole pairs and renders `rows`. Qualify that change separately with
implementer5. An empty set retracts all previews. Clear it also when
the current target loses the capability or authorization. Reject obsolete
replies, including a delayed newest reply from before a reset. Older and repair
update durable rows only and cannot overwrite a newer terminal. A pure fragment
serves cached durable newest plus the updated preview set. A changed durable
marker refreshes the normal newest page once per source and publishes it
coherently with the overlay. On failed admission clear visible previews and
invalidate material under the revoked authority. Existing fixture clients
retain their V1 paging. Protected clients require the qualified reader.

**Forward fixture and later browser checks.**

- Native quick checks in a VM-enabled build use `./tests/test_vm_public` and
  `python3 tests/test_history_helper.py ./snajpagent`. Cover first and batched
  fragments, split UTF-8 and literals, controls and preview limits, mixed graph
  ordinals, divergent provider IDs and sentinel private fields. Check each
  emitted reply, including the first half of a split secret. Exercise cold
  mid-response join inside/outside budget, skipped and duplicate watermarks,
  correction, completed/failed/interrupted snapshots, omitted ordinals,
  owner replacement and source contradiction. Compare the resulting terminal
  IDs and text byte-for-byte with V1.
- Adapter and consumer quick checks use `go test ./internal/snajpruntime/history ./internal/web`
  from dev-workspace's `portal/`, and `go test ./conversation/...` plus
  `node --test test/paging_browser_contract_test.cjs test/refresh_browser_contract_test.cjs`
  from codex-web. With a fake clock and barriers, run the same warm source with
  **one and sixteen tabs**. Release identical distinct and duplicate bounds in
  controlled batches, including split redaction, a delayed Older response,
  terminal replacement and a late reply after owner/redaction reset. Assert
  one observer for all tabs within each owner generation, one forward pass per
  distinct released batch in both runs, zero extra passes on repeats, equal
  suffix bytes/events, zero reverse reads on preview-only updates and one final
  row per public ordinal. Check independent scopes, same-owner rotation during
  publication, and refusal to bootstrap an older range with only current
  protection. Record counts, independent of timing.
- Longer verification after review uses native `make WITH_VM=1 check` and Go
  `go test -race` on the same packages. Exercise the exact native helper through
  the private Go transport with a disposable journal, split secret, busy owner,
  held Older cursor and child loss. Prove the existing candidate route's
  admission and revocation before exposing live output. This brief opens no
  implementation, verification or activation window.

#### Production protection for public history ranges

**Integrated coding turns, native and conversation (5).** Generalize the interrupted-close
rule below. Keep clean v2/v3 and inert Fork proofs byte-compatible.

* **2, native.** In `app.c` separate complete producer coverage from
  `direct_public_response` and preview eligibility. Follow the actual
  typed `context.c` construction through dispatch, including loaded
  instructions, ordered tool calls/results, goal context, admitted
  steering, queue edits, scoped continuation and interruption framing.
  At send, check the exact rendered request against that construction
  and proved journal prefix, including on cache hits. Reuse the retained
  masks and capture every applicable attempt and renewal.
  Known control and process transitions alone do not lose coverage.
  Apply the same rule to compaction only with full capture and proved
  summary lineage. Unknown context, private input, lost source, gap or
  disputed append still holds the suffix. Advance the guarded frontier
  only on acknowledged contiguous closes and recognized metadata. Never
  rearm from a later clean request. Keep mixed live text withheld.
* For a richer first or later turn, stage whole masked fields with
  `vm_public` before reduction and append one optional `0x8002` v4
  immediately after acknowledged close. Bind journal, instance, policy,
  actual input origin, consumed queue ID/revision and steering IDs,
  response cycles, public ordinals/spans and close. Project actual user
  text once on consumption, public assistant items and fixed tool labels
  only. No goal boilerplate, tool payloads, private reasoning, diagnostics
  or invented answer. Advance through an exact user interruption using
  the partial checks below. Keep failed/policy holds independent.
* **Repeated pager.** In `history_helper.c` and Go `history/protected_linux.go`
  key the negotiated scope separately. Add only integer `turns:1` from the
  first request, including every echo and `protected_progress`. Return
  `protected_turns_page` with the same session, request, page_watermark,
  proofs, rows, next_before and more. Keep untagged clean pairs (including
  terminal → receipt → close), inert `fork:1` pair at 2, initial versus fork
  origin, sealed predecessor checks where admitted, and old requests exact.
  No retry without the field. A richer first New must still match the
  original Submit sequence and ID. Fork's first real input is local.
* The only new proof is
  `{v:4,instance,policy:1,turn,start,kind,outcome,close,receipt,items}`
  plus `input` **only** for `direct`. Use the producing instance and native
  turn ID (32 lowercase hex), integer sequences and exact
  `{seq,end,sha256}` watermarks. `start < close.seq`, then the adjacent
  projection `receipt.seq = close.seq + 1`. Ends strictly increase.
  The receipt may equal page W exactly. Earlier receipts precede W in
  both coordinates. Outcome is the actual `turn_completed`,
  `turn_completed_silent` or proved user `turn_interrupted`. Verify every
  cycle, span, local identity and close against the journal natively.
  For cancellation outside an open response require the same committed
  intent and user/cancelled close, all preceding cycles and tool dispositions
  accounted for. Never invent a response end or use a preview.
* Each `items:[{seq,id,role}]` consumes exactly that many flattened
  `{id,role,text}` rows in order. Require unique IDs, matching roles and
  nondecreasing `start <= seq < close.seq`. Decimal IDs use canonical
  integers. Assign the proof's turn to every row. Use existing
  `TranscriptEntry.TurnStatus` for `interrupted` on all interrupted rows
  and `completed` on other v4 rows. Preserve clean and seed presentation.
  * `direct` starts at `input.seq`. Keep `{seq,source:"submit",request}`
    or `{seq,source:"terminal"}` and exactly one leading `user` at start,
    `event/<start>/input_received`. Only an annotated Submit adds the
    [private input digest](#private-input-binding) and permits an empty
    protected caption. Only a proved `irc_admitted.input`
    adds the v4-only alternative `{seq,source:"irc"}` with no user row.
  * `queued` and `goal` start at `turn_started`. Queued has one leading
    `user` at start, ID `event/<source>/future_turn_queued` or
    `event/<source>/future_turn_edited` for the **last** effective version.
    Bind the original FIFO `queue_id,queue_seq`, edits and consumed bytes
    privately. Goal emits no prompt. A consumed operator steer is `user`,
    `event/<source>/steering_added` at the consuming `response_started`
    sequence in its exact admitted `steering_ids` order. Source is the
    earlier actual event sequence and can precede this group. Never show
    pending, superseded or cancelled input, nor repeat a deferred steer.
  * `assistant` uses `<response>/<ordinal>` at the response terminal,
    grouping public assistant/refusal items from zero in native public
    order per unique 32-hex response. Require the actual final on normal
    completion. Preserve proved partials on interruption. `tool` uses
    `event/<seq>/tool_started` or `event/<seq>/tool_finished` at that event
    with only `Tool started` or `Tool finished` respectively.
* Require at least one indivisible proof, including zero-item silent or
  interrupted groups with no public fields. Pack whole groups newest back,
  return chronological order, next start strictly after previous group end
  (v4 receipt, clean close or seed 2). End before exclusive `before`.
  `more` iff oldest start exceeds the origin floor, then `next_before` is
  that start, otherwise zero. Keep incremental full-prefix verification,
  100 rows and at most 100 groups, 16 KiB fields and both 512 KiB frame
  limits. Hold an unfit single group or missing proof. In negotiated Web
  and JS paths replace pair parity with verified group/row and cursor
  checks, including empty advancing pages. Preserve scope and overlap fences.
* **Context and disclosure.** Bind the exact rendered attachment wire,
  actual tool-read bytes and subsequent request. Keep Submit ID/sequence
  privately through the authorized claim join. Mask private paths in all
  projections and withhold ambiguous caption boundaries as above. Track
  known IRC events, admitted sequence references, nested input/steering,
  reminders and host tool context through the same complete producer
  capture, including renewals. Suppress chat, reminders and private output
  from rollout. Keep `irc_read` independently admitted. Unknown or uncovered
  context holds. Neither attachment nor IRC metadata supplies authority.
* **5, Web.** Reuse Queue and exact-turn Steer and their own receipts.
  In `snajpagent_{writer_claim,stop,direct}` support both qualified owners,
  including Stop while policy is pending. Under destination EX use
  `stop.Store.ReadSettled` for fresh explicit Send/Resume. Verify the
  original target, idle cut and revision, reserve both IDs and retain
  suppression of old work. Only a fresh Stop against proved later work
  may replace that settled slot by full-record compare-and-swap in
  `snajpruntime/stop`. An old retry never targets a successor. Uncertain
  outcomes stay held. Preserve drafts and held queues. Recheck current
  idle W, grants and selectable `protected_direct_revision` at issue.
  No downgrade or inference of a receipt from the page.

In the existing native history/goal and Go/shared cases exercise first
tool cycle → queued edit and consumed steer → goal pause/Stop → explicit
follow-up and cold page back. Include a split masked literal, lost proof,
unchanged idle work counts, stale edit, opt-in loss, two-goal exhaustion
and a child idle through first attach. No provider calls from reads.

**One live projection, implementer0 on `b80452fa`.** Give passive
viewers of the same live owner the last protected direct input while the
answer is outstanding or interrupted. Keep one volatile snapshot alongside
the SV/1 state. This survives a viewer restart and leaves journal bytes,
sequence numbers, checkpoint timing and v1–v3 replay unchanged. A new
optional record before completion would break older pair verifiers even
on successful turns. A lost owner loses this snapshot.

* In `src/app.c` and `app_internal.h`, take the preceding closed bound
  `P=(seq,end,sha256)` from the armed writer immediately before a proved
  next direct input. Adopt it only on successful admission with the actual
  written input sequence and existing Submit or attached-terminal witness.
  Allow only native checkpoint upkeep between the cut and input. For the
  exact original Submit use null P. A pending turn can attest P alone.
* At the first durable `response_started` require the full `direct` check
  at 7095–7105 even for the first turn. Use `protected_direct_input` on
  the exact admitted prompt with `snag_secret_set_build` on the selected
  credential and frozen sources. `auth.c:543–566,657–680` establishes why
  this works before network I/O. Transport reacquires the same retained
  API key and snapshots. Refreshable or unresolved sources do not qualify.
  Require checked complete UTF-8 literals, whole-field masking, conversion,
  clipping and rescan within the existing deadline. Free the temporary set.
  Retain only the protected input and its binding. A failed projection
  supplies no text and never changes dispatch. Do not wait for transport
  return, echo the draft or use the broader first-response capture.
* Advance only on acknowledged same-turn commits. Preserve that input
  through cancel intent and matching response failure/interruption.
  Only `turn_interrupted` or `turn_failed` supplies the corresponding end
  and sequence. A response end, `turn_recovery`, lost connection or idle
  sample cannot. Keep the exact ended snapshot for that owner until
  displaced. On successful close return to ordinary paging. Never rearm
  the writer from a snapshot. Contradiction, unrelated input, changed
  lineage or unsupported continuation invalidates it. A pre-append stale
  refusal leaves the previous proof intact.
* For the [eligible assistant prefix](#live-assistant-text-from-committed-response-fragments)
  reuse `src/vm_public.{c,h}`'s `snag_vm_preview_append` on new committed
  bytes only. Keep unresolved carry private even for a shorter full match
  that may grow. Publish only settled masked text. The fixture's temporary
  carry marker can change. Apply control conversion and UTF-8 clipping
  after matching, then share the terminal literal rescan at 416–423 on
  every changed preview, including markers. The existing ESC → `?`
  regression shows why the incremental matcher alone is insufficient.
  Keep the 2 MiB item, 16 KiB carry and 16 KiB preview limits. Charge
  suffix plus carry and bounded rescan to one five-second cumulative
  projection budget per response, excluding network waits. On failure
  withhold the preview without affecting the CLI, receipt or dispatch.
  Erase transient bytes on every exit.
* Pass the immutable snapshot privately with `SNAG_UI_VIEW_STATE` in
  `src/ui.{c,h}`, like the goal snapshot, before publishing that sequence.
  In `src/session_view.{c,h}` add one optional passive `direct_tail` read
  with exact session, instance and current watermark W. Reply only to that
  peer. Echo the scope and return P, input sequence and origin (request
  only for Submit), nullable turn and response IDs, policy, nullable
  protected user row, phase, nullable end sequence and nullable
  `preview={id,text,clipped}` from the outset. Use `<response>/0` only
  during the proved active response. Keep raw spans and provider IDs
  private. Distinguish pending, active, interrupted and failed from
  no tail, stale W and unavailable.
  Require positive support on the original authenticated owner. No tail
  fields on errors. Bind the snapshot before the UI deduplicates by
  sequence. Keep prompt and preview out of hello, state, logs and
  notifications. Use the same immutable result at equal W. On a later
  disqualifying frame stop adding bytes immediately. Clear at the next
  committed boundary, including interruption, failure and correction.
  Revoke immediately on authority loss, even without a new W. Only the
  unchanged protected close can replace a preview with a durable row.
  No controller, new history log or reader fallback.
  Document in `design/session-view.md`. Old peers ignore the capability.

**Interrupted direct history after the live tail.** The proposed
`direct_tail` lets a viewer reconnect to the same live owner for one
proved prompt and its interrupted status. Clear the preview. Neither
that snapshot nor Stop evidence proves a closed page. A new input
displaces the suffix. Paging through cancellation and the next answer
requires a durable close.
This is independent of [conditional admission](#portal-stop-for-one-admitted-native-conversation).

1. After implementer2's prefix and implementer0's tail, extend the writer
   in `src/app.c`, `app_internal.h`, `context.c` and the existing projection
   append in `store.c` and its headers. Start with a proved first or
   later plain direct input, cycle one, original frozen sources and full
   transport capture. Require same-turn cancel intent, matching
   `response_interrupted` and `turn_interrupted`, both `user/cancelled`.
   First prove cancellation while waiting for text, with zero committed
   fragments and empty `partial_public`. For one assistant/refusal require
   the entire item to match the contiguous acknowledged outputs and the
   eligible raw prefix in identity, kind, phase and bytes. Include any
   final flush after cancel intent (`app_stream.c:139`). Share
   `vm_public.c`'s whole-item filter and rescan on the verified
   `partial_public` array. The current `snag_vm_terminal_rows` expects
   `items`. Never promote a live preview. Uncovered output, another
   attempt, tool, source change, correction, lost capture or a different
   ending breaks coverage.
2. Before reduction clears the prompt, prepare the protected fields.
   Only after acknowledged turn close append one adjacent optional
   `0x8002` **v4** batch. Bind original journal, instance, policy,
   input and actual origin, turn, response, cancel and response-end
   sequences, exact turn-end anchor and all protected ranges. Keep the user ID and
   zero or one `<response>/0` row. Publish W including the receipt.
   A gap leaves the cancellation intact and the range held. Uncertain
   durability follows the existing writer fault path. Never backfill.
   Keep semantic events and v1–v3 unchanged. Old replay skips the record.
   Old protected readers hold across this turn.
3. Rearm only after that exact live append. At `5416977d` the three
   cancellation events invalidate `direct_history`. Recognize only the
   verified sequence. Never clear a prior disqualification.
   `direct_protection_request` assumes one final per prior input.
   `context.c:2056,2596,2634` instead emits any interrupted item and
   `append_host_interrupted`'s user-role notice. Share its exact renderer.
   Extend the private chained digest and actual request check to ordered
   typed turns, including the missing final, exact partial bytes/phase
   when present and that notice in position. No prefix match, invented
   final or skipped context. Recheck all original source constraints.
4. In `history_helper.c` reuse the bounded pager with an opt-in
   turns request and distinct reply. Verify all of W, every identity,
   range and adjacent receipt. Cut only between complete turns. Keep
   existing step, row, byte and time limits. Return interrupted status
   on the user row, never a synthetic answer. Keep pair requests strict.
   Document the optional record and negotiation in `design/session-storage.md`
   and `design/history-helper.md`. Pair implementer4's typed reader only
   after this proof. A fresh reader with original custody may verify the
   recorded range without credentials. Owner loss ends the live tail,
   controller receipts and rearming proof. Stopped access requires
   separate admission.

Extend `tests/test_history_helper.py` with cancellation before text and
during split masked text, then a fresh conditional turn and cold paging
across the boundary. Prove the real next request, unchanged cancellation
and input receipts, old reader refusal, no-row holds on altered context,
uncovered bytes and lost append, and no new provider call on recovery.

**Existing durable protection.** The binary terminal receipt remains the
authority for a completed response. A fresh reader can verify it without
the producing credentials under independently admitted custody.

**Where the evidence exists.** At `9a88bb9babba15f2af9715e324c8f60e9f860a41`,
`snag_secret_set_build` includes the selected credential value, resolved
provider keys, configured MCP credentials and declared secrets. It skips
unresolved inactive provider keys. `provider_request_perform` adds a
refreshed credential to the same request set before retrying a 401. The
ordinary Responses call passes `NULL` for the optional protection result.
The IRC summary caller already takes that owned result, merges it with its
frozen inputs, filters public text and frees the set. Reuse that ownership
pattern within the emitting request. The private graph, committed input and
raw fragment offsets serve replay, continuation and exact receipts. Filtering
their canonical values in place would change those contracts. Existing VM
source maps describe display offsets. Existing tail hashes authenticate
committed bytes. Neither records which literals were checked at creation.
[Native collector](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/secret.c#L47-L86)
[Transport setup and refresh](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/provider.c#L1508-L1605)
[Ordinary response](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/app_provider.c#L405-L416)
[Existing protected publication](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/app_irc_attention.c#L235-L252)

**What a proof covers.** For the exact producing response and literal-policy
version, the owner considered the complete applicable set of loaded values
and filtered each whole public item before control replacement and UTF-8-safe
preview clipping. Use the existing native matcher on original bytes with
the union from all applicable attempts, including pre- and post-refresh
values. Never chain filters for subsets. Scope follows the inputs to the
response. Start with a fresh managed request whose input lineage and applicable
set are known. With retained context or fallback, positively establish coverage
of earlier applicable literals or hold the new range. An unresolved applicable
input, incomplete capture, exceeded bound or unknown origin yields no proof.
A successful, explicitly complete empty set can prove a range. This policy
covers exact loaded literals for the authorized audience. It cannot certify
arbitrary model prose, transformed credentials, unrelated accounts or secrets
learned after publication. A later policy requiring another set needs its own
proof for the requested range.

**Durable representation.** Add one versioned optional public-projection
record in the existing native binary journal. Keep the semantic terminal event
and its raw provider graph intact. The optional record is necessary because
the owner can erase its literal set at request end and V1 otherwise has only
the original bytes. A transient owner collector could serve live reads but
cannot attest the range once the owner exits. Use the existing optional record
class and single-writer durable batch path. Older replay skips unknown optional
metadata. Keep it outside generic event inputs and the semantic reducer. A checkpoint, display
cache, caller-supplied JSON field or a copied record cannot issue authority.
[Optional record class](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/store_binary.h#L12-L23)
[Replay and optional records](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/store_binary_replay.c#L861-L880)

- Bind the record to the exact native journal identity, producing owner
  generation, policy version, and terminal commit `(seq, end, sha256)`.
  Enumerate all public ordinals in order, their row IDs, original logical UTF-8
  byte ranges `[0, length)`, and their bounded sanitized previews. Bind the
  generation to the native SV/1 instance of the managed writer. Resolve
  native terminal references to their original spans inside the admitted
  chain. Filtering precedes clipping even when a match crosses the preview
  edge. Store neither literal strings nor credential-derived digests. Source
  membership comes from the authenticated writer and verified journal custody.
- Append only after the terminal's durability acknowledgement, while holding
  the exact request's protection. In the first slice, place the receipt at the
  immediately following sequence under the single writer or leave the range
  unsupported. This gives the reader a bounded lookup without a new index.
  Publish only once the proof is itself in the verified prefix. A crash
  between appends leaves a valid terminal and an
  unsupported range. On uncertain acknowledgement reconcile the original
  binding before retry. Finding the exact receipt completes the retry without
  another append. A consumed slot or lost capture prevents a new proof. A
  missing proof never retries the provider or reissues the terminal event.
  Erase the transient set on every exit. Reads verify the source under V1's
  existing work and size limits and open neither credentials nor a writer.
- The private verifier rechecks the admitted journal, ancestry, record kind,
  version, terminal identity, complete ordinal group, source ranges and bounds.
  It emits only those recorded previews and their verified scope. Missing,
  mismatched, truncated, future, foreign or over-budget proof returns a typed
  coverage hold with zero rows. A request crossing an uncovered *visible* row
  holds the whole page. A changed identity/revision resets the cursor. Legacy
  JSONL, imported history and predecessor binary ranges lack coverage by
  default. New rows can qualify prospectively. Reopen or stopped custody can
  verify an existing bound without old credentials. Match the historical
  producing instance to its retained writer custody, and authorize the current
  reader separately. A fork needs independent custody and provenance.
  Restores and rewrites that lose the original anchor
  hold the affected range.

**Publication and remaining scope.** At dev-workspace `f3ea4004`, V1 takes
literal setup bytes from Go. Keep that mode for authorized fixtures. Production
uses an explicitly distinguishable protected read with no literal input. Go
supplies admitted identity, bound and range. The reply binds safe rows to that
bound and range under the authorized policy and opaque protection revision.
Bind the lease and cache to the exact reader/owner generation. The cursor's
authorization revision stays stable across ordinary page advances. The native
verifier checks each page's own range under it. A revision must never derive from
credential contents. Live reads require `ObserveState` from `0cc4e528` on
the authenticated connection. Stopped reads require independent exact inactivity
and original custody through publication. Both require caller authorization.
[Private V1 helper custody](https://github.com/aither64/dev-workspace/blob/f3ea4004f96b63356c35b2ab2b96a8cdb1dd6588/portal/internal/snajpruntime/history/helper_linux.go#L27-L52)
[Exact owner observation](https://github.com/aither64/dev-workspace/commit/0cc4e528f5e7c40ac83039e972e123ee2c370c99)

Implementer3's candidate holds its injected lease through HTTP publication,
including Newest and Older. A production lease must serialize the final
publication decision with revocation. Stage the bounded reply under the
lease. If rotation, scope loss or generation change wins before publication,
discard it, invalidate cached replies and old cursors, and return a hold/reset
with zero rows. If publication wins, keep the grant through the bounded write
and release it. Bytes already delivered cannot be recalled. Background polling,
a last-second observation and `Cache-Control: no-store` cannot establish that
ordering. An independently re-admitted immutable receipt can survive rotation
under its original policy. The production supplier that orders revocation
with the web lease is still open. Keep live browser delivery gated until it
exists.

The terminal proof does not cover earlier streaming fragments, failed or
interrupted `partial_public`, or user/steering bytes. Those producers need
their own exact field/range coverage under the same policy. Bootstrap may use
only certified material at or before its admitted watermark. For a live item,
protect unfinished literal suffixes *before every visible update*, using the
union applicable to the whole accumulated item. A terminal receipt available
later cannot license an earlier prefix. Fixed native tool labels require no
source payload. Retain the full history and live-presentation acceptance.
Legacy backfill with only current credentials is infeasible. If all historical
rows must become visible, lead needs a separately authorized historical source
with demonstrable coverage. The scoped release keeps such ranges held.

**Files and one focused regression.** The native owner wires the existing
`protection` result in `src/app_provider.c` to the selected terminal commit
in `src/app.c`. Pass the native instance through the existing view owner
interface if needed after its current edit window. Reuse `src/secret.c`,
`src/wire.c`, the public ordinal and preview logic, and the binary record,
commit and read paths in `src/store_binary.{c,h}`
and `src/store.c`. Add the private verified read to `src/history_helper.c`
after the forward-helper owner's window. Document the optional record in
`design/session-storage.md` and the read in `design/history-helper.md`.
The later Go adapter belongs in `portal/internal/snajpruntime/history` and
`portal/internal/web/snajpagent_history_linux.go`. No shared UI change is
needed for the private slice.

Use one disposable binary-journal scenario in the native test harness. A
synthetic request rotates literal A to B on a pre-body 401 and the completed
item repeats both across fragment boundaries. Commit the terminal, then its
proof. Read at both watermarks from a fresh helper after dropping the producing
owner and all fixture literals. At the first bound require a hold with zero
rows. At the second require one stable terminal row with both literals masked,
using the same row ID as V1. Inspect every helper frame and error for the
synthetic literals.
Repeat the second read and include a neighboring uncertified visible row in
one requested range to prove idempotence and whole-page hold. The original
terminal must still replay byte-for-byte. A predecessor must skip the optional
record, resume and append normally. A subsequent protected reader must hold
any newly appended, uncertified visible range. Quick checks use the focused native
fixture and `python3 tests/test_history_helper.py ./snajpagent` in a VM-enabled
build. Longer verification uses `make WITH_VM=1 check` after review. The later
Go publication fixture must force rotation before and after the write barrier
and reject an older cursor after helper reuse.

#### First protected New page for the original lead

**Decision and release order.** The first usable page is one initial user
message and one completed assistant item at an admitted idle bound. At
[native 28346001](https://github.com/vpsfreecz/snajpagent/blob/283460013203ca4aa71ea4eaa07c40c139332ae3/src/history_helper.c#L871-L916)
the protected reader rejects both `input_received` and `response_output` in
the requested range. An assistant-only read cannot establish exhaustion.
Release the native projection and helper together first. One native owner
takes `src/app.c`, `src/app_internal.h`, `src/vm_public.{c,h}`,
`src/store.{c,h}`, `src/store_binary.h`, `src/history_helper.c`,
`design/{session-storage,history-helper}.md` and `tests/test_history_helper.py`.
This is independent of enrollment, Stop and provider dispatch. Keep separate
checkout, index, build and fixture ownership. No new CLI entry is needed.

**Prove the user row at the writer.** On successful managed SV/1
`input_received` commit retain the request ID and written sequence privately
for this first direct text input. Follow the reducer's exact pending text
into `turn_started` and `active_prompt`. Invalidate on a broken association.
Only that committed text supplies `event/<seq>/input_received`. The accepted
browser text, rendered wire and normalized event may differ. The original
issuance and receipt establish attribution, never permission to echo either.
[Commit](https://github.com/vpsfreecz/snajpagent/blob/28346001/src/app.c#L558-L619) ·
[Direct input join](https://github.com/vpsfreecz/snajpagent/blob/28346001/src/store.c#L2378-L2398)

Require all [fresh response conditions](https://github.com/vpsfreecz/snajpagent/blob/28346001/src/app.c#L6113-L6144).
Before freeing the producing request's checked literal union, run the same
whole-source matcher, control conversion, UTF-8 clipping and final rescan
on the user text and the sole assistant item. This policy covers loaded
literals of that one request including retries and refresh. Hold if earlier
applicable inputs or loaded values escape that capture. Never re-resolve
credentials at read time. Add version 2 of optional record `0x8002` in the
same slot immediately after durable `response_completed`. Keep the original
session, creation, instance, policy, response, terminal anchor and ordered
ordinal proofs. Add the direct turn, input sequence, 32-hex request ID,
stable user ID, original byte span and protected preview. Preserve raw events,
append recovery and v1 assistant-only reads. Missing user proof can at most
qualify for v1. Predecessors skip the optional version on replay and cannot
serve a composite page. Never reconstruct lost proof.

**One exact read.** Extend the existing private `protected` pipe with a
distinct closed request containing `watermark`, `instance`, `first=1`,
`last=watermark.seq`, `initial={seq,id}`, `directory={dev,ino}` and
`journal={dev,ino}` (canonical unsigned decimal strings for file identities).
Match the helper's open descriptors and recheck
them through refresh. Verify the whole binary prefix and traverse it within
the existing 32 MiB verification, 4 MiB scan, five-second, 16 KiB preview
and 512 KiB frame limits. Require exactly that input, one matching direct
turn and response cycle, the completed item, adjacent v2 receipt and matching
`turn_completed`. Derive positions from the scan. Admit known invisible
bookkeeping and contiguous matching output fragments consumed by this final
item only. Never return fragments. Check IDs, ordinals, spans, anchors and
order. Any extra visible input, tool, correction, uncovered output, unknown
scope, gap, contradiction, missing close or exceeded limit holds both rows.
On success echo the exact scope with a distinct `protected_initial_page`
type, policy, turn, response and verified terminal/receipt coordinates.
Return only the ordered user and `<response_id>/0` assistant previews.
Keep old request shapes separate. Never retry through a literal-setup mode.

**Portal package at [c461e526](https://github.com/aither64/dev-workspace/blob/c461e5265b33eb3d63ac0d57d7e41d726c5437e9/portal/internal/web/snajpagent_retained_linux.go#L90-L129).**
One Go owner can prepare the passive pin and strict helper codec against
fixtures independently. Use new `portal/internal/snajpruntime/ownerlaunch/journal_linux.go`
and `history/protected_linux.go`, the existing `history/helper_linux.go` pool
and focused tests. Reuse its bounded child lifetime and deadlines with a
separate mode and scope key, no setup bytes. Accept only newest
(`Before=Sequence+1`), exact echoes and exactly two matching rows. Feed
`NativePage{More:false, NextBefore:0}` to `history.NewReader` only after
proved exhaustion. Reject Older, old helpers and malformed or partial
success. Use the existing shared handler, DTOs and renderer.

After the native proof, the Web owner composes
`portal/internal/web/snajpagent_history_linux{,_test}.go` and the history
close hook in `server.go`. Use the existing private lead-only
`GET /codex/conversations/<slug>/thread/page`. Preserve disabled defaults,
ordinary Codex/Pi dispatch and fixture-only literal mode. No browser grant.

1. Require the caller's authenticated workspace read grant before private
   access. For the disposable proof authorize only the local test operator
   in the private handler's trusted request context, scoped to the exact
   registration, slug, incarnations, sensitivity and policy revision.
   Never derive permission from a URL, origin, UID or readiness. Sensitivity
   preserves existing portal access and local retention. Require the exact
   active privacy marker for sensitive sessions and verified absence for
   ordinary ones. Reject any grant outside that audience.
2. Keep transition SH then slug runtime SH through HTTP publication. Recheck
   lock inode, registry name/root, selected profile, app, UID, deletion epoch
   and pending lifecycle. Use `ReadSnajpagentReceipt`'s package-private
   `openAdmittedSnajpagentReceipt` to check plain initial text and no uploads
   without exporting payloads. Pass the original receipt ID and byte digest
   into `OpenSnajpagentReadyLead` admission. Require original ready schema 8,
   binding r3, matching compound issuance and `InputProved`. Use
   `Creation.InitialOperationID` and `custody.Input.Sequence` as `initial`.
   Repeat the [passive host, supervisor and worker joins](https://github.com/aither64/dev-workspace/blob/c461e526/portal/internal/snajpruntime/leadattach/attach_linux.go#L102-L135).
3. Pin the private session directory and regular `journal.bin` read-only
   below the admitted dotdir. Bracket passive `ObserveState` with exact
   boot/PID/start, executable, cgroup and writer-lock checks. On Linux match
   the writer's open directory and writable journal by device/inode via
   bounded `/proc/<pid>/fd` and `fdinfo` metadata. Keep the pins, recheck
   names and writer before publication and hold on ambiguity or denied
   inspection. A lock PID alone cannot prove this join. Require the same
   idle instance and committed bound through final admission. Take no
   controller, including while the CLI owns it.

   Count distinct **file identities**. In the authenticated
   writer require at least one match for each pinned device/inode pair,
   including a regular writable non-`O_PATH` journal. Multiple descriptors
   for that same object are expected. The [terminal and view listeners](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/session_host.c#L527-L584)
   each duplicate the directory and the [renderer](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/render.c#L4428-L4435)
   duplicates the journal. [`F_DUPFD_CLOEXEC`](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/platform.c#L3130-L3144)
   preserves its access mode. The `d9428ff7` fixture observed three directory
   and two writable journal matches among 38 descriptors. It failed the
   [Go singleton test](https://github.com/aither64/dev-workspace/blob/1c4c0375/portal/internal/snajpruntime/ownerlaunch/journal_linux.go#L230-L264).
   Implementer4 corrected the predicate and tests in
   [`ownerlaunch/journal_linux{,_test}.go`](https://github.com/aither64/dev-workspace/blob/16753d59/portal/internal/snajpruntime/ownerlaunch/journal_linux.go#L228-L269).
   Finish the entire 256-FD bounded
   scan, preserving flags, re-stat, UID, name, writer and timeout checks.
   Never pool across owners or accept read-only witnesses alone. Test
   one pair, duplicate 3/2, a second writable open of the same inode,
   stale or replaced pins, lost lock and overflow. Implementer0's paired
   rerun passed with unchanged native bytes, one loopback request and
   two identical masked reads at the original idle bound.

4. Stage the validated page privately. In the page reader acquire the history
   runtime's publication read lock, recheck the original grant revision,
   custody, bound and cancellation, then retain it through the shared
   [bounded JSON write](https://github.com/aither64/codex-web/blob/662375a6/conversation/handler.go#L269-L347)
   and the local transport flush below.
   Set a finite write deadline and no-store. Revoke, replace policy or close
   under the matching write lock, retiring the revision before reuse. Cancel
   stale helpers outside that lock. Never hold the server operation mutex
   while waiting for a write. A prior revocation discards all staged
   rows. An admitted write flushes or aborts before revocation returns. Workspace
   changes require transition EX and session/visibility changes runtime EX.
   A process-local gate covers only its own grant. Keep installed delivery
   disabled for any authority that can revoke outside this ordering.

**Local HTTP publication correction.**

One Web owner can start on isolated `f96dc280` with tracked codex-web
`438dea11`. Keep the common transport and POST staging once in
`portal/internal/web/snajpagent_history_linux.go`, with Send's lifetime
in `snajpagent_direct_linux.go` and adjacent tests. Then replay the two
unmounted provider files from `64ed3292` and fold their adaptation into
that delta with temporary `93424543`. After 5's `994abb13` Web join,
reconcile once on its accepted head, preserving its admission checks.
Keep the common fix independently usable without provider. No shared
handler, pin, peer access, server, literal fixture or ordinary route changes.

* **Bound refusal too.** Once `dispatchSnajpagentHistory` selects the
  private path, on an identified lead landing and at provider entry, cover
  every early exit before output, including missing grants. Go 1.26.6
  `net/http/server.go:1382–1434,1666–1670,1904–1909` can drain on
  headers or close the original body even on abort. That Close can
  read up to 256 KiB (`transfer.go:971–1009`). For an unread or failed body set
  `Connection: close` and expire the terminal read deadline before
  rejection or abort. Leave it expired through cleanup. Bound even
  fixed no-store errors on write through flush or server completion.
  Refuse any Expect reaching these handlers before Read, which can
  synchronously flush 100 Continue (`server.go:939–953`). Go handles
  other expectations before dispatch. Keep GET bodyless. Stage only
  eligible fixed-length POSTs without transfer coding, once before
  resolver locks, at most 121,024 bytes. Reset the read deadline only
  after exact length, EOF and successful close. Never wait on an
  unfenced Close. No resolver, claim or effect on ingress refusal.
* **Frame admitted JSON once.** Both pins use `conversation/handler.go`
  blob `14bca008`. Its `writeJSON` ignores encoder errors. On Go 1.26.6
  `encoding/json.Encoder.Encode` issues one Write including LF. For
  admitted page and Send results delay forwarding status until that
  Write. Set Content-Length from the slice before the real WriteHeader,
  without copying or encoding again. Provider already has the bytes.
  Preserve no-store and diagnostics. Forward the frontier only with
  its successful page. Forbid trailers, transfer coding, missing or repeated
  output. Keep each producer's own bounds. `FlushError` drains both
  buffers but `finishRequest` can still emit a zero chunk after release
  (`server.go:408–422,1467–1494,1661–1664,1714–1724`). That is framing
  alone. Multi-write landing and dashboard templates still require all
  protected bytes flushed under admission. Never buffer the whole index.
* **Retain custody.** Support HTTP/1.0–1.1 on the real terminal or
  through `readDiagnosticWriter`. Write through the wrapper. Require
  working deadlines and terminal `FlushError`. Refuse HTTP/2, opaque
  buffers and bare Flush before protected work. Use available deadline
  controls even on denial. A wrapper hiding read control cannot bound
  server cleanup and must stay outside the supported path.
  Give each stage or publication one budget of five seconds or the
  earlier caller deadline. Interrupt blocked I/O on cancellation by expiring its
  deadline. Keep history's final grant, pin and SH locks through
  `finish` in Release, Send's publication and destination locks through
  `finish` in Unlock before Release. Use Send's `op.ctx` for output.
  Its dispatch children cancel before Unlock. Stop or join cancellation
  and recheck before clearing a successful deadline or unlocking.
  Re-expire if cancellation raced a reset. On loss during output,
  short write or flush error expire writes and abort with
  `http.ErrAbortHandler` under admission. Release once by defer.
  No second reply or retry. Panic still runs `conn.finalFlush`.
  Bytes accepted locally cannot be recalled. Client receipt remains unknown.

Extend the Go 1.26.6 `internal/web` normal and race controls with
`-mod=readonly` and `-run '^TestSnajpagentProtected(History((Mounted)?HTTPTransport|PrivatePagingFlushAndCancel)|DirectHTTP)'`,
then `^TestSnajpagentProviderPublication` with the override.
Reuse `protectedHistoryPipe` and real `http.Server.Serve` over `net.Pipe`.
Withhold body bytes across bad scope, no grant, a 121,025-byte declaration,
chunked ingress and Expect. Include keep-alive and close, a nonreading
peer and a short caller deadline. Prove bounded server close without
client rescue, no 100 and zero work. Stall accepted staging and cancel.
For small and multi-buffer replies record **every** connection Write
through close, including after handler return. Check exact length,
no chunking and no late write on successful JSON delivery.
Block the last write and probe the applicable locks, grant replacement
and pin. Cover cancellation, earlier timeout, short/error, unsupported
writer, revoke first, repeat success and passive recovery after loss.
Count one producer and no extra native work. Repeat affected controls
on the joined caller before review.

**Positive fixture and stopping point.** The [current gateway INI](https://github.com/aither64/dev-workspace/blob/c461e526/portal/internal/snajpruntime/providerconfig/config.go#L90-L115)
omits `exact_token_count`. Native defaults to auto and requires explicit
off for this proof. Sequence a separate providerconfig owner for an opt-in
gateway `exact_token_count = false` in `config.go` and tests before New
freezes the INI digest. The pilot supplies that same explicit config at
acceptance and continuation. Preserve default bytes and require exact replay.
Installed selection stays separate. Never patch a retained config.
Use a clean fixture with no inherited work notes, instructions, skills or
auxiliary activity. Real ineligible workspaces stay held.

Quick checks extend `python3 tests/test_history_helper.py ./snajpagent`
with masked canaries in both rows across 401 renewal and split output,
wrong ID/sequence, earlier bounds, v1, extra row and unchanged replay.
Run focused Go ownerlaunch, history and Web tests with swapped file, stale
owner, sensitivity mismatch, lost grant and both orders of the write barrier.
Require zero rows on failure and no private text in diagnostics. After review
run the VM-enabled native suite and adapt the [installed New pilot](snajpagent-new-history-pilot/rebased-d6a82d25-gateway/README.md)
in a disposable guest. Use one synthetic gateway POST, no token-count call,
real protected helper and the same two masked shared rows with stable IDs
before and during CLI attachment and after cold Web/helper restart. Re-admit
the original owner each time. Prove no resubmit, control takeover, credential
read by the helper or journal change from reading. This replaces the pilot's
empty literal fixture for this test only. Live fragments still need protection
before every update. Later turns, tools, partial or failed responses, stopped
custody, pagination and legacy ranges need independent coverage.

#### Second protected direct turn on the original lead

The [CLI guest](snajpagent-managed-attach-pilot-continuation-d9615ea5/run-approved-continuation1/vm.log)
at `d9615ea5`/`28346001` passed with two rows after New and four on cold
reopen during and after attachment. It used fixture literals and made two
count requests. The [published writer](https://github.com/vpsfreecz/snajpagent/blob/82f219463dd4d0542698502b03cb99b96aaf9c9f/src/app.c#L6288-L6304)
still requires the first turn. Its v2 receipt requires an SV/1 ID.
The [actual editor](https://github.com/vpsfreecz/snajpagent/blob/82f21946/src/ui.c#L3122-L3127)
supplies an attachment generation. Neither later input path has a
protected writer receipt today.

**First independent unit, native only.** When scheduled, implementer0 owns
`src/{app.c,app_internal.h,store.c,store.h,store_binary.h,history_helper.c}`,
`tests/test_history_helper.py` and
`design/{history-helper,session-storage}.md` on `82f21946`. Extend the
existing producer and verifier together. Preserve the first v2 bytes,
eligibility, old requests and responses, SV/1 and terminal behavior.

* The `064eea0b` fixture uses the same live managed New `codex-lb` API-key
  owner, fixed provider/model and exact counting off. The source checks
  below establish coverage independently of the profile name.
  [Auth setup](https://github.com/vpsfreecz/snajpagent/blob/82f21946/src/auth.c#L543-L570)
  already snapshots provider keys and declared sources.
  [Resolution](https://github.com/vpsfreecz/snajpagent/blob/82f21946/src/secret_source.c#L126-L139)
  uses those retained values. Require all applicable sources retained and
  resolved, the serving credential from that snapshot, no MCP credentials
  and complete [transport captures](https://github.com/vpsfreecz/snajpagent/blob/82f21946/src/secret.c#L47-L81)
  on **both** requests, including retries. The collector enumerates the
  same retained sources each time. With no replacement or other source,
  the second capture covers every first-request literal too.
  Erase each request set as today. Carry only eligibility and event identity.
  Invalidate on reload even with the same INI, replacement, recovery or
  uncertainty. A key-file change alone cannot change a retained snapshot.
  Never use a path, account, digest or owner identity as proof of the set.
* Arm once after the exact first v2 append returns **zero** (`1` skips it)
  and its matching `turn_completed` commits. Require the clean first-page
  conditions on both projections except for turn number and the one
  proved prior pair. Exclude opaque continuation, auxiliary input/output,
  tools, controls, goals, fallback, rebase, compaction, queue and steering.
  At `submit_idle` carry the single plain rollout action into the actual
  `input_received` commit. Accept either an admitted controller Submit
  with its exact request ID or the attached editor's `SNAG_TERM_SUBMIT`
  with its original `input_terminal_attachment`. Require current matching
  origin at dispatch. The semantic admission mutex alone cannot prove
  [classic attachment](https://github.com/vpsfreecz/snajpagent/blob/82f21946/src/ui.c#L1784-L1815).
  Never infer origin from missing ID, displayed text or a later attachment.
  Consume once, bind the committed sequence through
  the reducer to direct turn 2 and its prompt, and lose proof on ambiguity.
  This authorizes no input or retry.
* Apply the same whole-item matcher, clipping and rescan to the second
  committed user text and sole final assistant/refusal. Use the same
  adjacent optional `0x8002` batch and recovery, version 3 for this pair
  only. Keep the v2 anchors, spans, policy and IDs. Tag `input` as
  `submit` with its 32-hex request or `terminal` without one. Never mint
  a CLI request ID. The terminal anchor covers the earlier chain. Require
  matching close before disclosure. No backfill or semantic migration.
  Older replay skips the optional record. Lost proof holds the range
  without repeating a provider call, input or terminal.

**One bounded read.** On the same `protected` pipe add exactly `direct=2`
to the pinned composite request. Return `protected_direct_page` with the
same echoes including `direct`, ordered `proofs` and rows. Each proof
carries the existing turn, response, policy, instance and terminal/receipt
coordinates plus input sequence, source and Submit ID when present.
Verify from sequence one through the exact idle bound.
Require the original v2 pair matching
`InputProved` and, if present, one subsequent v3 pair. Reuse the direct
cycle checks, reset fragment state only after matching close and retain
the existing invisible bookkeeping allowlist. Reject gaps, overlapping
cycles, duplicate identities and extra records. Emit exactly two or four
chronological rows, exhausted. An uncovered row, open, failed, interrupted
or corrected response, `partial_public`, missing proof, third turn or
limit holds the whole request with zero rows. The old exact bound remains
independently verifiable. Never serve it as current or splice two reads.
Keep one forward walk and at most two bounded receipt lookups, one
4 MiB composite prefix and five-second budget, 16 KiB previews and
512 KiB frame. No index, Older cursor or raw fallback.

**Consumers after native proof.** Implementer4 extends `ProtectedSource`
in `portal/internal/snajpruntime/history/protected_linux.go` and tests.
The decoder is identical at `d9615ea5`, `0345e90d` and `03518ea4`.
Key the new operation separately in `protectedScope` on the same pool.
Validate exact echoes, ordered disjoint coordinates, distinct turns,
role/ID pairs and exhaustion before `NewReader`. Old helpers fail closed.
Keep the current marker and two-row qualification unchanged. Wider reads
need separate evidence on the exact pair before trusted opt-in.
Implementer5 then uses the existing Web grant, `PinJournal`, publication
and flush fences in `web/snajpagent_history_linux.go`. In `static/app.js`
extend only the protected shape and render-count checks. Require identical
overlapping rows by native ID, turn, role and text. Replace newest once,
discard late replies and clear on contradiction or scope loss. Keep
canonical Retry and the initial handoff. No composer or write grant.

**Checks when assigned.** In the pinned VM-enabled shell extend
`python3 tests/test_history_helper.py ./snajpagent`. Run separate real
attached PTY and controlled SV/1 second submissions with the same text.
Match the actual user-role input, prior pair and
[developer suffix](snajpagent-managed-attach-pilot-continuation-d9615ea5/README.md#scope-and-input-identity).
An unchanged host snapshot can be omitted. Require two loopback Responses
calls, zero counting, masked split and overlapping canaries in both pairs,
stable first two rows and four after fresh helper reopen. Cover changed
file versus actual reload, deleted worknote after projection, unproved
origin, missing receipt/close, failed or extra turn and predecessor replay.
At each incomplete bound assert zero rows, then reread the exact original
bound twice unchanged. Keep both marker checks and first-page controls.
After review run `make WITH_VM=1 check`. Then exercise the Go history and
mounted Web suites with stale pins, reversed replies and revoke versus
flush. Implementer3's later disposable guest repeats attached, detached
and cold Web reads on the same owner without taking control. Streaming
still requires [protection before each preview](#production-protection-for-public-history-ranges)
and terminal replacement under the same item ID. A later receipt cannot
release an earlier fragment.

#### Protected paging across repeated direct turns

**Writer after the [source and framing correction](#remove-policy-coupling-before-expansion).**
Implementer0 can then extend the
[writer at 064eea0b](https://github.com/vpsfreecz/snajpagent/blob/064eea0b/src/app.c#L7397-L7427)
in `src/app.c` and `src/app_internal.h`. Keep v2 for the original input.
Repeat the same optional v3 record for each subsequent eligible pair.
Its fields bind one actual input and response without a turn limit. Document
that extension in `design/session-storage.md`. Rearm once only on a zero
append result and the exact durable close. Consume at the next proved
direct input. Clear per-input state, especially the previous Submit ID
before an editor action. Keep the original admission and fixed settings.
Check the entire actual projection against the proved prior pairs, shared
host framing from `context.c` and current prompt on every request.
The [same retained sources and complete captures](#second-protected-direct-turn-on-the-original-lead)
must cover the chain throughout. A gap, changed snapshot, opaque context
or unproved attempt breaks eligibility for the suffix. Never rearm from
disk. Erase each capture as today. Cost follows the projected request
plus one receipt per pair, with no additional provider calls.

Use the [existing storage-record fixture](https://github.com/vpsfreecz/snajpagent/blob/064eea0b/tests/test_history_helper.py#L1340-L1357)
to prove New → SV/1 → attached PTY → SV/1 on one owner, including repeated
text, exact associations, masked split canaries and absent terminal request
ID. Break the middle pair and prove a later clean turn cannot bridge it.
Keep predecessor replay, the first two exact bounds and `direct=2` holding
on the third. This unit needs no reader, marker, migration or
[submit_direct](#idle-direct-send-on-the-original-lead) change.

**Live source and fallback proof for [explicit selection](#exact-idle-selection-of-the-primary-provider-model-and-effort).**
Keep one opt-in and one repeated reader. The original fixed-source owner
keeps its existing capture lifetime.

**First subscription primary, fallback off** (reference `80f91be4`).
After the reviewed two-key change, first commit a control in
`tests/test_history_helper.py`. Let `managed_new_frontend` use `TRANSPORT`
with only `protection_scenario`'s two loopback base overrides added to
its clean environment. Prove the existing committed two-key launch and
mixed-profile refusal. Keep PTY, FD 3 READY/EOF and both digests.
`start_managed` bypasses this launch. The override covers both providers.

Correct the held mixed change (`87aa3968`) as one unit in `src/app.c`,
`app_internal.h`, `secret.{c,h}`, the Responses path below, regressions
and affected references. Keep the initial key and frozen menu. Only slot
two may be literal `codex`, ChatGPT at `SNAG_CHATGPT_BASE`, no key, pinned
auth directory. Bind the nonempty account for the owner's lifetime from
attached `auth_state` via offline `snag_auth_load`. Before READY require
`snag_auth_config_check` on the gateway and a complete checked seed with
no unresolved sources. For this bounded seed borrow retained provider and
tool snapshots from `snag_auth_config_open` through `copy_secret` alongside
the subscription credential. Refuse missing snapshots without resolving
again. Clear temporary tokens immediately. After candidate
auth open and before network changes or swap (`app.c:3709–3746`), reject
unavailable or different subscription snapshots even with the key active
and identical INI. Keep the old configuration. Require that same usable
account at subscription selection (including no-op), app acquisition and
actual use, even after protection loss. Cover setup reacquisition and the
pre-body 401 replacement before sending. Reuse attached-state renewal's
same-account checks (`auth.c:608–664`, `auth_http.c:218`). No disk probe
or new login rule. Account failure blocks that dispatch.

Keep both live texts withheld, skip key tail comparison and preview arming.
On **every** mixed turn require final `direct` after transport, one plain
final, no auxiliary output, continuation, refusal, retry or correction,
and both masked fields before appending any proof (`app.c:7852–7880`).
Require the exact durable close to advance. Preserve the older first-turn
reader and both ordinary and two-key writers.

Current-request masks miss earlier values. Carry the mixed-owner fact
through `app_provider.c` and `provider.{c,h}` on the existing connection,
independent of capture or preview, including on key return and after loss.
Omit request and response body diagnostics at source (`provider.c:925–946`).
Keep parsing, controls, retry and policy decisions. Emit only fixed local
reasons, recognized disposition fields and numeric facts for failures.
Exclude provider text from protocol/wire diagnostics, retry notices,
HTTP and stream errors, policy and capacity journal details and terminal
notices. Preserve ordinary diagnostics, semantic output, raw context,
input pumping and provider wire. No new option, catalog or fallback.

For mixed HTTP/SSE failures (`8f7580bd`, `provider.c:2110–2146`) carry one
private SHA-256 key in the failure result only for a nonempty tuple. Hash
the three NUL-delimited bounded fields as ordinarily compared (code, type,
message with existing request masking), then wipe the mixed message buffer.
Only `turn_retry` remembers the previous key under the same code/type gates
and reset (`app.c:7790–7808,8081–8086`). Its presence in the current result
also preserves message-only rejection in `app_compact.c:145–155`. Keep it
out of diagnostics and events, including the capacity event's message.
In separate loopback controls with retries enabled, distinguish A/A from
A/B/B at fixed code/type. Extend `test_provider_transport.c` for both
failure sources. Check message-only vs absent facts at the Responses
compaction decision before both outcomes can become the same exit error.

On one owner prove gateway `/v1/responses` → subscription `/responses`
(pre-semantic 401, one `/oauth/token`, identical body with renewed bearer)
→ gateway. Check headers, exact plain prior pairs, zero selection traffic,
no count, catalog, program or automatic retry and six masked rows warm
and cold, including split old and new echoes on return. Keep the encrypted
include request. Require one plain final and empty continuation throughout.
Exercise real first-answer reasoning plus final, and refusal, each followed
by a clean turn with no warm or cold extension. Exercise active and dormant
same-INI account replacement or loss, same-account renewal after disarm
and zero wrong-account sends. Echo a synthetic earlier bearer in short
gateway errors after return in normal and verbose modes. Check diagnostic
and journal absence and unchanged dispositions. Keep the predecessor
control independent.

In `managed_new_frontend`, separate expected refusal from omitting FD 3.
Missing login/account, unresolved gateway and seed overflow each need a
valid report stream, zero bytes then EOF, nonzero exit, no traffic and an
empty `sessions/` created by `store.c:159–165`. Keep bad-FD coverage.
From fork, receiver loss on either custodian report (`P` or `S`) must enter
or continue unconditional cleanup. Record reaps before reporting. Exercise
both failures with the writer constructed. The dedicated subreaper drains
only its children and adoptees by pidfd and waitpid until `ECHILD`, under
the existing deadline. No process-table search or dependency on READY.

**Legacy launcher cleanup, separate test commit.** After the reviewed
plain change (`9cccaaaf` if cleared), touch only `tests/test_history_helper.py`.
On Linux run each `start_managed` bootstrap under the existing per-launch
`ManagedFrontend` subreaper. The launcher exits zero while its writer lives.
Preserve `--internal-session-owner`, argv, environment, PTY and collision-safe
FD 3 report and FD 4 master mapping. Close spare copies after fork. Own the
child from spawn through status setup, READY, View and bind failures.
Register cleanup before reading READY. Keep normal quit and zero exit.
On every unwind close control and join before root removal. Only the
custodian reaps its own children and adoptees through `ECHILD` (8 s drain,
12 s parent wait). Fail on timeout or nonzero status. Keep non-Linux
launches and managed New's controlling terminal and fault cases intact.

Preflight the executable, transport and `tests/test_store` for focused runs.
Inject a reader exception after rotation reaches the held refreshed reply,
before quit. Release the reply on unwind and require the original error
and that exact custodian's successful drain. Keep the normal rotation and
one two-key PTY control. Never run the failing predecessor uncontained.

* **Redaction lifetime.** A later call can echo an earlier bearer.
  `snag_auth_read` can replace it before setup, the transport can reacquire
  and refresh it on a pre-body 401, `provider_models_list` drops its set
  and the turn loop frees each cycle's capture. No existing request owns
  the union. Retain only distinct additional applicable credential values
  in an owner-private `snag_secret_set`. Capture at app acquisition before
  setup can replace it, then at setup and every replacement before use.
  Join the checked `protection_out` at close. Later stages must also cover
  failed primary, authorized program catalog and fallback. Require the same
  subscription account across renewal, catalog and generation, and the
  bound endpoint on each leg. Borrow unchanged config snapshots and the
  current checked transport set. Move or copy each extra value once.
  Use one combined matcher over complete original fields before conversion,
  clipping and rescan. No authentication use, token store, refresh-token
  collection, log, digest, record, view or helper export of this set.
* Keep `SNAG_WIRE_SECRET_MAX` (16 KiB) per literal. Only the retained mixed
  set charges distinct bytes, terminators and allocated pointer capacity
  against `SNAG_WIRE_BODY_MAX` (2 MiB). Validate and deduplicate borrowed
  values, then check total growth before copying or reallocating. Keep
  ordinary ephemeral tool and provider sets unchanged. Debit one five-second
  monotonic allowance per prospective pair across local capture (seed once),
  merge, validation, existing matcher, clipping and rescan. Exclude network
  and renewal waits. Check inside loops and at completion. Pass the remaining
  deadline to both projections without restarting it at `app.c:7860`.
  Prove exact fit, duplicate at capacity without allocation, overflow and
  exhausted budget in existing C fixtures. Include duplicate provider and
  tool snapshots at capacity in `tests/test_tools.c` and ordinary repeated
  references alongside enough distinct values to exceed 2 MiB.
* On incomplete capture, invalidity, timeout, reload attempt, uncertain
  append, other permanent ineligibility or unproved completed pair, clear
  the tail and erase the union once with `snag_secret_set_free`. Stop all
  further retention. Preserve deferred notification outside admission.
  Normal input temporarily clearing `armed` keeps the union. At committed
  `response_started`, disarm every mixed `!direct` before transport, even
  when `!clean` (`app.c:7543`). With loaded `AGENTS.md`, check erasure at
  dispatch in the transport fixture and preserve the original request. Cover early
  teardown and prove no regrowth. No eviction or historical rereads.
  Projection failure never retries or changes a provider call.
  A viewer restart may rejoin the same owner. A resumed writer cannot
  restore this set from current login, ledger or receipts. Read previously
  proved bounds under independent custody only. No rearming across a gap.
* **Automatic compaction (`9cccaaaf`).** For VM mixed owners only, expose
  `app.c`'s existing `managed_subscription_protection_lost` internally via
  `app_internal.h`. In `app_compact.c:37–50`, once `compaction_started`
  data exists, call it immediately before attempting `snag_session_commit`.
  This bypasses the normal event writer. It covers uncertain append, UI
  failure, pre-response fitting, hard-budget and rejection recovery, and
  proactive compaction after the protected close (`app.c:8191–8193`).
  Preserve account checks, request credentials and compaction behavior.
  No loss on local sizing, count or empty prefix alone. No regrowth on
  retry, interruption, completion or return to idle.

  In the test transport build check permanent ineligibility, failed
  protection, zero local time and a fully freed set before the dispatch
  split (`app_compact.c:473–478`). The direct Responses summary bypasses
  the main request probe. In `tests/test_history_helper.py` pin a masked
  pair below threshold. Keep estimates below it and have the next plain
  reply report input at threshold. Require protected close then proactive
  start and hold the one real gateway summary on loopback. Check warm and
  cold reads at the unchanged earlier bound and empty `unsupported` holds
  through start and after completion. Release the reply on unwind. Manual
  `/compact` already disarms and cannot prove this cut.
* **Scope, after the plain release and before fallback** (`62163ac3`).
  Extend only the mixed owner's protection in `src/app.c`,
  `app_internal.h` and the repeated reader in `history_helper.c` together.
  Keep count off, full direct framing, both live texts withheld and
  final masking against the complete source union. Allow one assistant
  `final_answer` with the subscription's native reasoning records.
  `responses.c` takes the terminal snapshot. Validate its ordered
  `{before,item}` array with `snag_response_continuation_valid`.
  Keep only the pair ordinal, terminal sequence and position in
  `snag_context_capture_seam`'s recent events for each such completion.
  Match the committed turn, response, scope and item before v3. Advance
  coverage only after acknowledged projection and matching close.
  Never retain borrowed pointers across commits or rescan the journal.
* In `direct_protection_request` compare the actual `create_request.input`
  with those sources on cache hits and rebuilds. Follow
  `context.c:append_response_items` exactly. Equal continuation scope
  (provider, base URL, upstream model, auth and account across renewal)
  requires every private item unchanged at positions 0 or 1 around
  the completed assistant message with its provider item ID, final phase
  and sole `output_text`. Other scopes and empty groups require plain
  text without upstream IDs. Feed the same raw user and final strings
  into the existing pair digest in both forms. Missing sources, unknown
  framing, tools, extra output, correction, retry, compaction or rebase
  end suffix coverage even on switch-back. No rearming from replay.
  Future previews still require the complete union at emission and
  cannot carry across attempts.
* Relax the later continuation refusal only for `protected_pairs`.
  For these turns match `response_started`'s serving tuple to the
  selected input. Reuse validated binary replay, fragment, adjacent
  v3 and exact close checks. Only the writer witnesses the actual
  request and account. Keep first v2, `direct=2`, old-reader holds and all
  formats unchanged. In `tests/test_history_helper.py` first show the
  plain release holds. Prove gateway → subscription twice → gateway →
  subscription on one owner, with same-account renewal, distinct private
  canaries before and after the final, exact requests and ten masked
  rows warm and cold. Check cached reuse and scope rebuild. At the
  request verifier omit, substitute, reorder or inject foreign items
  with identical visible text. Require a hold through the next clean answer.
  Require no private payload in terminal, diagnostics, views, receipts
  or either history path. No extra calls or change to ordinary replay.
* **One fallback, after structured continuity** (`0c6452fe`). First
  prove two transport facts without enabling fallback. In
  `src/provider.c:classify_non2xx` distinguish a complete, strictly parsed
  HTTP 502/503/504 from a retry sample, partial transfer or stream error.
  Reuse `responses.c:explicit_availability` for one unambiguous error.
  Reject competing envelopes before nested error precedence can hide
  policy or authorization denial. Keep ordinary classification unchanged.
  In `provider.{c,h}` thread optional `protection_out` through the existing
  Daybreak call into `provider_models_list`. Its context currently frees
  the catalog set. Return it through `provider_ctx_finish` even on failure.
  Test both facts in the existing response and transport fixtures.
* Then join `app.c`, `app_internal.h`, `app_provider.c` and the repeated
  reader. Only the opted-in mixed launch may add a frozen literal
  `codex/model/effort` from its authorized rows. Keep aliases, inferred
  defaults, cache authorization and edits out. Stop policy and authorization
  denials before automatic clarification. In `start_turn_fallback` require
  the key primary's first clean failure above, no preceding attempt,
  policy, semantic output, tool activity, effect or new input. Disable
  automatic transport and turn retries for the proof. Never fall back
  from the subscription, even to another model. A selected subscription
  gets neither catalog nor program. Only explicit `fallback_daybreak`
  on the fallback invokes `snag_app_prepare_daybreak`. Require the fresh
  official account catalog's unique listed upstream model, effort and
  advertised program before measuring the final request. Never downgrade.
* Merge the failed primary before cycle cleanup and the catalog capture
  before leaving setup, including errors. Protect diagnostics with the
  prior union via `protection_in` or omit them. Check the original nonempty
  account at setup and pre-semantic 401 renewal on both subscription
  legs. Renewal permits only the same request. Catalog failure uses
  `fail_daybreak_setup`
  before a second `response_started`, with no generation or pair. Preserve
  interruption and discard the candidate on control or recovery. Consume
  one override at dispatch. Apply the structured check to each actual
  serving scope, including return to primary on the next call. Never
  copy the failed request or replace the selected defaults.
* In the writer and `src/history_helper.c` allow exactly cycle one's
  same-turn `response_failed` with empty `partial_public`, no fragments,
  retry, policy or new input (`turn_retry_attempts=1`, `retry_count=0`),
  then `turn_fallback_started`, distinct cycle-two `response_started`
  matching that tuple and the usual proved output, adjacent projection
  and close. Check both request projections
  and serving sources. Keep the candidate private across the two acknowledged
  transition events. Narrow the writer's event and cycle guards only for
  that sequence. Reserve both response IDs in the pager. Only the successful
  response supplies an assistant row. Keep the original input once and
  the selected primary for the next turn. Failure text cannot prove HTTP
  eligibility. The qualified writer checks it before dispatch and only
  issues the existing v2/v3 proof after complete coverage. Rearm solely
  after acknowledged receipt and matching close. Old readers hold.

Extend the native rotation case in `tests/test_history_helper.py` and
`tests/test_daybreak_fallback.py` with isolated loopback fixtures.
Echo retired and current synthetic values in later inputs and outputs,
including on return to the gateway. On catalog 401 issue a synthetic
30-second bearer. The 60-second renewal window replaces it at generation
setup without sleeping. Assert the catalog-only value is masked. Exercise
generation 401 separately, changed account, policy then availability,
overlapping and split values, missing capture, overflow, cold helper,
owner loss, cross-scope continuation, conflicting errors and catalog
failure. Fail a selected subscription with the same eligible 503.
Require only the gateway failure to switch. Check exact calls, final wire
digest, one pair, no literal leaks and the next primary body without
subscription items or program. Keep `test_model_fallback.py` and ordinary
Daybreak tool-return controls unchanged. Keep integrated account verification
separate.

**One additional request on the private `protected` pipe.** A read-only
client can page long completed exchanges without credentials or repeated
full replay. Keep `protected_ready`, the assistant, initial and `direct=2`
requests and all their limits unchanged. Send one closed UTF-8 JSON line
and read one reply. Symbols stand for values, with `R` the request object.

```text
{"watermark":W,"instance":I,"initial":{"seq":2,"id":Q},"directory":{"dev":"1","ino":"2"},"journal":{"dev":"1","ino":"3"},"through":N,"before":B}
{"type":"protected_progress","session":S,"request":R,"staged":V,"checked":C,"rows":[]}
{"type":"protected_pairs_page","session":S,"request":R,"page_watermark":P,"proofs":[...],"rows":[...],"next_before":L,"more":true}
```

Keep the initial request's exact ID, file and watermark encodings. Use
the actual original input sequence and ID from `InputProved`. Echo
the session and every request field. Send only the frozen final sequence
`N` alongside current idle `W` to fit 512 bytes including newline.
Newest requires `N=W.seq,B=0,P=W`. After append from 40 to 60, Older
might use `N=40,B=22`. Require `initial.seq < B <= N <= W.seq` for Older.
`B` must be a proved input in that closed prefix. Derive `P` at the
exact end of the batch ending at `N`, after a matching close or trailing
allowed checkpoints. Never round a cut, move it to 60 or skip an open
or uncovered suffix. Verify **all of W** before returning either page.

**Native prerequisite for implementer0 after the repeated writer.**
At `96bc395b` open and refresh finish [binary staging](https://github.com/vpsfreecz/snajpagent/blob/064eea0b/src/store.c#L5044-L5126)
in one call. In `src/store.{c,h}` expose a private bounded step of that
loop to `src/history_helper.c`. Keep one read-only source. Check descriptors,
current names and private identities on entry and before every reply.

* Stage only whole checked batches, retaining the header identity, anchor
  and independently computed index tree. `V` is the last staged sequence.
  Budget 32 MiB of verification per step. Stop before a batch that won't
  fit. A short read inside the admitted prefix fails. Check exact sequence,
  end and digest at the target. On growth finish the pending target first,
  then extend from that anchor only. Require both coordinates to grow or
  the entire bound to match. Never promote an unfinished stage.
* Start at sequence one. Resume the binary cursor (batch anchor, offset
  and next sequence) at `C+1` under the verified root. Reuse the projector
  and indexed dependency reads in `native_history_visit`. Charge the larger
  of the wire record including its header and the expanded event against
  4 MiB per step. A cursor callback returning 1 accepts its record.
  On overflow resume from the **previous** saved cut, leaving that record
  unconsumed. Adopt only successful cuts and owned state.
  Preserve `protected_initial_event`'s settings, in-flight input, fragments,
  terminal ranges and pending close across cuts. Consume the adjacent
  singleton optional projection **at the cursor** before replay skips it.
  Count it in `C`. Require v2 for the original Submit, then v3 each time,
  matching ranges and a distinct later `turn_completed` before reset.
  Keep ordered input, receipt and close positions and reject repeated turn,
  response or Submit IDs across the chain. Retain O(turns) metadata only
  for closed pairs. Never search backward from the tail per response.
* Within five seconds return progress only at a safe budget cut with
  `0 <= C <= V <= W.seq`, neither decreasing and at least one advancing
  from the previous exchange (initially zero, both at `W.seq` after a page).
  At `C=V=W.seq` allow one deferral for page assembly after proving
  closure. Progress carries no cursor or visible rows. Keep resume state
  private to the helper. Use existing empty `coverage_hold`
  reasons for unsupported coverage, contradictions and hard limits,
  including an indivisible oversized record or pair. A gap, missing close,
  stall, cancellation or failed read cannot produce progress. Discard
  unfinished work on failure. Keep the existing `error` codes.
* Binary-search the pair positions. For an ancestor and each selected
  receipt and close use `snag_binary_index_read_verified` under the staged
  root and canonical `snag_binary_batch_at`/index resolution or
  `snag_binary_index_load_record`. Bound warm work to that page and its
  membership paths, including immediate predecessors. Missing or corrupt
  required index evidence holds. No repair, sidecar or fallback scan.
  Pack the newest contiguous whole pairs strictly before `B` (all eligible
  at zero), then emit chronologically. Keep 1–50 ordered seven-field
  `direct=2` proofs and exactly two matching rows each. Respect 16 KiB
  previews and 512 KiB including newline for both pipe and escaped shared
  page. Set `L` to the earliest included input iff more remain. Only a
  page including the exact initial Submit ends with `0,false`.

**Private Go consumer for implementer4.** Extend `fd3f151b` in
`portal/internal/snajpruntime/history/{protected,helper}_linux.go`.
Only for this operation, take `W` out of the pool key and replace the
cumulative size check with the step budgets. Keep the grant's pool,
operation, policy, executable, dotdir, owner, files, incarnation and
initial proof fixed. Use a fresh `JournalPin` per call. Map Newest's
`seq+1` to zero. For Older pass
`older=true` to `runHelper` and compare all of `P` with the existing
`Reader` MAC cursor. Validate closed echoes, progress against the
serialized slot, origin, ordered disjoint proofs with room for each close,
row bindings and exhaustion.
Recheck the pin after waiting and on return. Pass valid progress through
`runHelper` as success, then return `ErrHelperUnavailable` with no page.
Release the call and pin, retain the child for ordinary refresh. No loop.
Retire on proof loss or interrupted exchange. Reset on replacement or
eviction, expire a displaced bound and rebuild only on Newest.

**Pair checks.** Implementer0 extends `design/history-helper.md` and
`tests/test_history_helper.py`. Implementer4 can exercise the closed
decoder independently, then pair that executable with Go history tests
and race controls. Force cuts inside a batch, across fragments, before
the receipt and before close. Cross both budgets cold and on append.
Compare warm and cold pages, count suffix and indexed work, and page
back after append. Reject malformed or stalled progress, wrong ancestor,
split pairs, repeated IDs across pages, missing coverage, stale pins and
old helpers. Preserve predecessor shapes and qualification until paired.

**Publish the displayed bound.** `bfe01539` on `16605a93` proves the writer.
Implementer4 pairs the actual paging helper with `4d5b5ee0` on `1b22c698`
before exposing `newProtectedPagingSource` to Web. Implementer5 extends
`web/snajpagent_history_linux.go` on the `d7efa027` replay. Keep the old
two-row path for its original qualification. In the paired path replace
both fixed row checks (Go and `static/app.js`), allow only the shared
optional `cursor` and pass it to the same Reader. Reuse shared Older,
repair and rendering. Require identical overlap before merge. Recheck
declaration, grant, owner and pin after waits through bounded flush.

Only a fully proved idle Newest (`before=0,P=W`) with separate Send
admission may set `X-Workspace-Send-Frontier` on that response. Use a
domain-separated HMAC-SHA256 with the existing server key over the
unambiguous grant scope and policy, original owner, pinned directory and
journal identities, complete W and frozen gateway selection. Carry the
64-hex value with that page through `createRequest` and apply it only after
the current render succeeds, even when a checkpoint changed W without
changing rows. Never select the server's latest page across tabs. Older
cannot replace this value. Invalidate on new read failure, contradiction,
hide, scope change or retirement. Progress grants nothing. Test reversed
replies, eviction, changed overlap, cursor substitution and withdrawal
against flush. No additional read loop, retained page map or raw fallback.

**One live tail alongside the closed page.** At `95b5a17a` pair
implementer4's `4d5b5ee0`/`e02546b4` reader with the
[owner snapshot](#production-protection-for-public-history-ranges).
Implementer4 can start the closed typed `sessionview` codec and
`history/{protected,producer}_linux.go` composition against fixtures.
Real reads need the active-or-idle descriptor checks shared with
[Stop](#private-native-proof-of-a-turn-s-end). Add a private history
adapter around those held descriptors. Preserve idle-only `JournalPin`
and Stop's exact ceiling. No controller, including under CLI.

1. Authenticate the original Ready lead, peer, writer, cgroup and pinned
   files. Match W to fresh state and the reply, including active turn,
   original input proof, settings, origin, IDs and ordered bounds. Require
   `P.seq < input.seq <= W.seq` and `P.end < W.end` for later inputs.
   The live writer alone attests the single suffix. Never supply an
   arbitrary earlier bound to bypass a hold. Verify **all of P** with the
   unchanged pager on those files. Null P requires the exact first input
   and has no older rows. Only an explicit empty tail with idle state
   selects the ordinary W path. A stale, unsupported or lost proof holds.
2. Keep P as the helper's current bound and the Reader's page and MAC
   cursor bound. Check actual W separately. Never manufacture an idle
   pin at P. Append the proved `event/<seq>/input_received` once on
   Newest only. Keep 100 entries and 512 KiB escaped including newline
   as hard limits including the overlay. If needed, drop oldest whole
   pairs and sign the earliest kept input cut. Older
   and repair return only closed pairs. Require identical user ID and
   text on closure. Only a fresh fully closed idle page at W can
   participate in Send. No terminal attribution to Stop, retry, action
   grant or implicit continuation follows from history.
3. Use one coalesced owner observation and one snapshot read per distinct
   released bound, one pending latest and one in flight per admitted
   scope. Use a single attested passive query client alongside the observer.
   A blocking `NextState` owns its client. Keep the protected prompt outside
   the assistant-only fixture decoder. Cache the verified page by P.
   Pure fragments cost no further helper reads. Keep the per-step budgets, progress
   and child limit. After waiting recheck the original files, owner and
   fresh state. If W advanced, reuse only the closed page on a fresh
   matching P and discard the obsolete tail. Unlike fixture errors,
   paging progress must retain the slot for the next ordinary refresh
   even at unchanged W. No catch-up loop per tab.
   Re-admit each audience through bounded publication and flush.
4. Implementer5 later joins `web/snajpagent_history_linux.go` and
   `web/static/app.js`. Replace the idle/two-row assumptions only for
   the qualified pair. Use actual lifecycle status and the user entry's
   `turnStatus` for a proved ending. Render a fixed interrupted or failed
   label even on status-only change. Never render an invented assistant
   row or raw error. Keep `createConversationSync` and the existing
   `438dea11` newest overlay via `displayRows`. Require the grant to cover
   this live projection and the exact audience. Map the one verified
   preview to `AssistantPreview` or send the empty set. Preserve the
   generation, revision and late-response checks in `docs/reference.md`
   including `previewVersion` and `previewSourceVersion`. Repaint on
   overlay-only changes. Keep invalidations text-free.
   Clear on read failure, withdrawal, hide, replacement and late scope
   changes. Retire on definite loss. Never retry through ordinary history.

**Release checks.** First prove the eligible spans and mask boundaries
in `tests/test_responses.c:149` and `test_vm_public.c:69–133`. Then use
the requester-only read with `test_history_helper.py:962–980`. Hold
after a first committed delta ending halfway through the literal. Require
visible `answer ` before completion and no literal prefix. Resume across
another split. Check refusal, overlapping literals, control/marker
collisions, delayed flush, checkpoint, lost append, retry, source
rotation, snapshot-only text and mixed sources. A secret-free canary in
an unrelated field must never appear. Keep all auxiliary receipt controls.
An annotation before or in the delta admits no such bytes. With identical
clean deltas and a late annotation the earlier preview is identical,
subsequent text stays private and no terminal receipt qualifies.
Only the clean close gives one final `<response>/0`.

Then extend `test_session_view.py` and the real Go pager pair. Join
cold under CLI control. Confirm requester-only delivery, masked prompt
equality, unchanged Older across append, cancellation, failure versus
recovery, stale W, old clients, peer loss and withdrawal during flush.
Repeat the one/sixteen-listener checks with zero extra provider calls,
viewer writes or per-fragment helper scans. Pair before Web qualification.
Stopped sources need separate custody.

### Provider configuration slice

Render the session-owned snajpagent configuration from trusted host profile
settings. Use stable IDs for the official device-login subscription and
configured codex-lb gateway. The subscription uses the fixed official
endpoint and resolves credentials through the workspace's managed auth
directory. The gateway uses its configured `/v1` base and a private key-file
reference. Check the INI limits and encode or refuse unsafe configuration
values. Carry the exact desired primary model/effort and optional fallback
selector, with the Daybreak setting confined to the authorized subscription
profile. Expose profile configuration or local enrollment readiness without
claiming a verified model entitlement or successful request. Ordinary reads
never contact a provider. Keep these functions in the snajpagent adapter
package. The portal UI, host catalog loading, and owner mutation will use
this slice once their admission contracts are ready.

### Shared native credential selector slice

Add a native managed launch option for an explicit absolute workspace auth
directory, separate from a worker's disposable or retained dotdir. Keep
the default CLI login and auth lookup working through `DOTDIR/auth`. Reuse
the same native credential directory checks, refresh lock and atomic record
replacement for the explicit path. An invalid explicit path reports a
local configuration or authentication error and leaves other stores alone.
Carry the same path through native bootstrap and managed resume. Read and
reload use that directory across all managed workers. Verify a workspace
CLI enrollment and two low-level owners in separate dotdirs share the same
synthetic login and one rotation. Keep the prior Daybreak status and safety
behavior covered in the new feature commit.

#### Offline enrollment proof for installed New

**First release.** After the native Stop helper's source window, the native
auth owner can ship one private Linux read and a synthetic storage fixture.
It reports whether a fresh native owner would find a locally valid `codex`
ChatGPT credential outside the mandatory refresh window in this workspace's
admitted directory. The installed portal adapter can follow
independently. The operator continues to enroll once as the workspace UID with
`snajpagent --dotdir WORKSPACE_DOTDIR login codex --openai-device-auth`.
Every worker uses that dotdir's physical `auth` directory with its own separate
worker dotdir. A valid local record does not attest who completed the original
device challenge, how many times it ran, the identity of a particular human,
issuer revocation, model entitlement, Daybreak availability or service health.
The stored format has no device-issuance provenance. The accepted two-owner
fixture demonstrated one synthetic enrollment and shared renewal.
[Shared directory contract](feasibility-host-launch.md) · [Provider fixture](feasibility-provider.md)

**What the published CLI proves.** At native
`cd6bb64b43fc1879615ca812ca5c250cb6b54442`, the targeted diagnostic is
`snajpagent --dotdir DOTDIR --config CONFIG --auth-dir AUTHDIR login status codex`.
It reads the named provider from that config. For stored ChatGPT credentials
it prints `stored`, `not logged in`, or `expired; refresh on use`. All three
return exit 0. An invalid stored record or unknown provider fails. A provider
with an explicit key source takes a different branch that resolves the key.
Omitting the provider enumerates other configured sources. For valid inputs
this diagnostic is offline, but its `stored` check compares expiry only to
now. Native request admission also renews at or below 60 seconds remaining.
Installed New validates its provider projection before worker provisioning,
when a worker INI need not exist. Parsing the human output, using a mutable
enrollment config or manufacturing a temporary INI cannot supply the exact
directory-bound, refresh-aware result required here. The underlying offline
reader can. [CLI selection](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/cli.c#L146) · [Status and path handling](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/login.c#L328) · [Refresh condition](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/auth.c#L543)

**Private native interface.** Invoke the pinned executable with the single
argument `--internal-codex-enrollment-v1`. FD 3 is the already opened
workspace auth **directory**. Dispatch before normal CLI/config initialization.
Native verifies a private directory owned by the effective UID, binds
`provider.name=codex`, `auth=SNAG_AUTH_CHATGPT`, `base_url=SNAG_CHATGPT_BASE`
(`https://chatgpt.com/backend-api/codex`) and uses the existing stored-login
decoder without an owner snapshot or explicit key source. Require exactly one
fixed ASCII line, `enrollment-v1 STATE\n`, on a successful observation.
Do not return paths, tokens, account IDs, expiry times, token hashes or
diagnostic text. Close the directory and scrub native buffers on every exit.

| State | Evidence and installed-New decision |
| --- | --- |
| `valid` | On a stable selected file, the strict native decoder accepts the exact method, official endpoint, access/refresh and account fields. Stored expiry is more than 60 seconds ahead on the native clock. This satisfies the local enrollment prerequisite at the observation. |
| `absent` | The admitted directory is accessible and native finds neither the method-specific nor legacy selected record. Hold any subscription-dependent selection. A missing or unreadable directory cannot prove absence of an enrollment. |
| `expired` or `refresh_due` | Expiry is at or before now, or still in the future but within the inclusive 60-second renewal window, respectively. Hold. Neither case proves that online renewal would succeed or fail. |
| `unknown` | Hold on unsafe permissions/type/links, malformed or misbound data, unstable directory or file selection, clock failure, or unsupported native capability. The adapter maps nonzero exit, timeout, cancellation, extra/malformed output or mismatched scope to the same decision. |

Reuse `auth_path` and `read_tokens` in `src/auth.c`. An existing
`codex.chatgpt.json` takes precedence over `codex.json`. An invalid preferred
file cannot fall through. Use the existing native 96 KiB cap, strict JSON,
effective-owner/private checks and single-link regular file requirement.
Bind the classification to the descriptor actually decoded. Before returning,
recheck the selected name and file identity against that descriptor, including
preferred-name precedence, and reject an observed replacement or in-place
change. For absence recheck both names in the pinned directory. Normal
login and refresh replace a record under the stable provider lock by atomic
rename. A later observation may therefore differ. This one-shot reader
neither takes the writer path that can create a lock file nor calls
`snag_auth_read`, login, refresh or logout. Already-running owners retain
their startup/reload snapshots, can share a same-account renewal and protect
a later different login or logout from overwrite. A directory observation
cannot attest the credentials a running owner has adopted. A fresh valid
record after account replacement satisfies only the workspace-local check.
Any prior account-specific model or Daybreak evidence needs fresh authority.
[Record precedence and validation](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/auth.c#L190) · [Atomic write and passive load](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/auth.c#L281) · [Owner snapshot and renewal](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/auth.c#L429)

**Installed admission.** At dev-workspace
`22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b`, trusted startup already
matches workspace name and canonical root against the root-owned declaration,
matches real/effective UID, and checks the declared home path, selected app
closure, resolved store executable, host helper and four-field marker.
Creation rechecks the actual registration under the transition and
destination locks. The host unit and portal both derive
`OWNER_HOME/.local/state/dev-workspaces/snajpagent/KEY/dotdir/auth`, where
`KEY` is the canonical workspace basename, a hyphen and the first 16 hex
digits of SHA-256 of its full canonical path. Keep directory and lock inodes
stable across workers and restarts. Accept no caller-supplied path, provider,
UID or executable for this check. Open the canonical directory without
following symlinks, match UID, type and privacy, and retain its descriptor.
Pass a duplicate as FD 3 under the workspace UID and a minimal environment.
Check the authoritative path still names that device/inode and revalidate
selection and authority before consuming the reply. A directory swap or
split from retained managed custody holds until that custody is reconciled.
Use the reviewed native input of the selected immutable package and verify
its fixed executable link. Test this private invocation on that exact pair
when composing the package. A version banner, the existing four-field marker
and the empty-login smoke cannot establish the capability. An older or
unproved pair leaves the callback unavailable.
[Installed authority](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/cmd/workspace-portal/snajpagent_new_linux.go#L51) · [Host path derivation](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/libexec/workspace-snajpagent-host.rb#L437)

**Package proof for the enrollment callback.** Use a separate root-owned
regular file `share/dev-workspace/snajpagent-codex-enrollment.json` with
exactly `{"schema":1,"enrollment_contract":1}` as JSON integers. Omit
`native_executable`. The app closure contains both the marker and the fixed
link tested at build time. Repeating that link in the same closure adds no
independent evidence. Implementer5 uses the existing strict installed-file
reader and decoder in `portal/cmd/workspace-portal`. Check the selected
app, supervisor contract, enrollment marker and resolved fixed executable
before passing FD 3 and again under the grant before using the result.
Missing, extended, malformed or unsupported evidence holds subscription
and subscription fallback before exec. Gateway-only New requires neither
this marker nor a probe. Terminal attach remains independent.

One packaging owner takes `flake.nix`, `nix/workspace-portal.nix`,
`nix/tests/package-check-separation.nix` and the factory paragraph in
`README.md`. Add optional `snajpagentCodexEnrollmentRevision ? null` to
the [existing factory](https://github.com/aither64/dev-workspace/blob/0f8d95ed/flake.nix#L77-L111).
Use the same canonical locked Linux derivation and final link checks as
attach, independently for each requested proof. Both options must select
the same native input. Check source revision, derivation and effective
output after overrides. The published reference is native
`b29f4387089c9aafefa7e4b240b2a53f1bd9ddf1` on `62baac2f`. Pin that reviewed
revision or a verified successor in the consumer before building. Keep site
inputs out of generic locks. Null leaves existing compositions unchanged.

In the opt-in app's unconditional `postFixup`, invoke the final
`$out/bin/snajpagent --internal-codex-enrollment-v1` with FD 3 opened on
a disposable mode-0700 directory under a clean build home. Require exactly
`enrollment-v1 absent\n`, then `enrollment-v1 valid\n` with one synthetic
0600 method record from the native storage fixture and a future expiry.
Use bounded calls, byte comparisons, empty stderr, zero exit and unchanged
directory contents on each read. A closed FD must return exactly
`enrollment-v1 unknown\n` with zero exit and empty stderr on this pin.
Install mode 0444 only after success, including with checks disabled.
Evaluate omitted, mismatched and overridden packages plus attach-only,
enrollment-only and combined selection. After review realize one exact
composed app, record both inputs, derivations, final link and marker bytes
and exercise the Go callback on that pair. No enrollment or live account
access is part of the proof.

Add a private `CheckSubscriptionEnrollment(ctx) (EnrollmentState, error)`
callback to `web.SnajpagentNewServices` from that verified composition.
Pass the caller context through `installedSnajpagentProvider` and
`checkInstalledSnajpagentEnrollment`. Give the one-shot process a short
deadline bounded by that context, a 64-byte stdout limit and no stdin.
Require empty stderr and zero exit for positive evidence. Map unexpected
output to a fixed error without logging its contents. Apply the check to the
effective authorized config whose deterministic digest matches the receipt.
Keep the existing host catalog mapping, model/effort validation, receipt,
provision grant and operation ID checks. The fixed subscription endpoint
and method come from `providerconfig.Prepare`. Admission depends on the
selected primary and authorized fallback as follows.

- For a gateway primary with fallback off, retain the existing private-directory and
  readable regular gateway key-reference checks. Issue zero subscription
  probes. Go never reads the key.
- For a subscription primary, require the host `openai` subscription mapping to
  native `codex`, exact model/effort authorization and `valid`. The catalog's
  configured gateway reference remains part of the frozen INI. An unused
  gateway key supplies no evidence for the subscription.
- For a gateway primary with subscription fallback, require the gateway checks and
  `valid` for exactly that subscription. The release at `22ea29a5` always
  projects `Fallback=nil`. Keep actual fallback held until trusted settings
  independently authorize and freeze its provider/model/effort and Daybreak
  choice and validate applicable catalog membership. Never synthesize a
  fallback or silently turn it off on failure. Native retains per-call
  availability, account-bound catalog/Daybreak and serving decisions.

Check before publishing a new acceptance and before each dependent unissued
effect using the existing creation admission. Revalidate after the model
query and lock waits. A positive read is a sample, with no credential lease
across launch or a future provider call. Native still snapshots the actual
shared store at startup. Rotation/logout after a sample can change that
outcome. Keep no positive cache or durable enrollment receipt. On cold retry,
a changed config/authority or nonpositive fresh read holds new effects.
Preserve the accepted request and any issued claims for original-owner
reconciliation. A later positive observation cannot reissue input or recreate
a provisioning grant. [Installed projection and current hold](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/internal/web/snajpagent_new_installed_linux.go#L17) · [Creation admission](https://github.com/aither64/dev-workspace/blob/22ea29a5bf3a7dd2e58d64d18a0559f16a2e650b/portal/internal/web/snajpagent_creation_linux.go#L239) · [Native fallback gate](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/app.c#L5374)

**Retained worker correction for `df42e495`.** Implementer5 guards
enrollment-dependent unissued work in the existing installed New admission.
Read the exact continuation and issuance under the destination locks before
rerender, tracking writes or provisioning. From `WorkerIssued` onward,
including an uncertain attempt, hold new dependent effects unless the
original owner's *open* auth directory is independently proved. Ambiguous
evidence holds. Without that join this release refuses unissued input to
such a worker. Also require the join after a fresh launch before dependent
input. Preserve an already issued operation's passive lookup on the original
owner and all saved proof. This correction retains `df42e495`'s existing
common admission, including its nonpositive enrollment hold. It adds no
open-directory requirement to passive lookup. Separating authorized
historical reads from live admission belongs to the installed consumer.
A gateway without fallback still runs zero enrollment probes.

The [owner keeps its auth FD](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/app.c#L8721-L8730).
Keep a worker on directory A, replace the canonical name with valid B
*before* any cold sample and require zero issuance, Submit or record changes.
A probe bracketing B proves only B. Never search arbitrary process FDs
for a directory that happens to match.

**Positive original-worker proof after `d735eeab`.** Keep that hold until
the following join succeeds. The launch attempt's binding records the
auth path. The supervisor proves the original launch and `ConnectView`
proves the actual peer, executable, writer and cgroup. None identifies which directory the
provider uses. Even an open FD for B elsewhere in that process proves
nothing about its auth selector. At `d735eeab` the FD3 observer in
`snajpagent_enrollment_linux.go:89–146` closes its pin before returning
a classification. A second lookup of that path cannot bind a later
effect to the sampled directory.

**First independent release — native directory identity.** Implementer0
can take `src/app.c`, `src/ui.{c,h}`, `design/session-view.md` and
`tests/test_history_helper.py` on the corrected `851f73aa` lineage after
the startup review window. No Go, factory or provider change is needed
for this unit. In the private Linux managed New child after
[auth setup](https://github.com/vpsfreecz/snajpagent/blob/851f73aa/src/app.c#L8928-L8989)
and before the first SV/1 state, use `snag_fstat` on the retained
`app.auth_directory.fd`. Require the configured official `codex` ChatGPT
profile without an explicit key source to use that actual directory
object. The profile may be dormant on a gateway owner. Publish only
`managed_auth_directory_v1` in the inner state, an object with exactly
`dev` and `ino` as canonical unsigned 64-bit decimal strings, inode
nonzero, like the protected file identities. Omit the field where this
proof is unavailable. Leave ordinary sessions and the outer frame alone.
No new CLI, socket, FD transfer, path, account, credential or login status.

This value is constant for the owner. Native [assigns the selector](https://github.com/vpsfreecz/snajpagent/blob/851f73aa/src/auth.c#L543-L565)
to the configured providers, reuses it on [frozen reload](https://github.com/vpsfreecz/snajpagent/blob/851f73aa/src/app.c#L3328-L3358)
and closes it only at teardown. Capture once and include it on every
state, including a new observer's initial state. Never reopen the path
to compute it. Any future selector replacement must invalidate that
owner's proof. No added file reads on state refresh.

**Go join.** Implementer3 can add the optional comparable value and
strict decoder to `sessionview/state_linux.go` with its focused tests
after the launcher correction. Reuse `decodeObject` for duplicate checks.
Reject extra, partial, null, noncanonical or overflowing fields and any
change in presence or value on the connection. Absence on an older
worker holds only operations needing this proof. Keep the tuple out of
logs, durable records and browser responses. Use the first state on the
exact `ConnectView` client and keep its live check. `NextState` can wait
for an update, so do not request another state to repeat an immutable
identity.

Implementer5 owns the installed observation in
`cmd/workspace-portal/snajpagent_{enrollment,new}_linux.go` and
`web/snajpagent_new_services.go`. Factor the existing command callback
into one operation-scoped open, sample, recheck and close. A legacy
state-only callback cannot lift the worker hold. Keep the directory
FD private to the command. Expose its identity and bounded
callbacks to the trusted caller. Derive the path and executable only
from the [installed selection](https://github.com/aither64/dev-workspace/blob/d9615ea5/portal/cmd/workspace-portal/snajpagent_new_linux.go#L54-L90).
Retain the original no-symlink `openat2` FD through use. Each sample
passes that FD as child FD 3 and requires `valid`. On both sides match
the canonical name to the pin, including owner, mode, linked directory,
device and inode. Preserve the existing ctime comparison across the
sample and recheck it through the effect. Compare the live worker tuple
to that very pin whenever a worker exists. Revalidate the exact app,
markers, registration, action grant and live peer after waits and at
use. Close on all exits. A re-opened name can check the original FD,
never replace it. A changed observation holds the step.

**Where to enforce it.** After the writer, corrected launcher and
single-client input changes converge, implementer5 takes
`snajpagent_{creation,preparation,new_installed,new_runtime,initial_input}_linux.go`.
Reuse [installed admission and its lock order](#managed-startup-and-first-input).
Split common retained authority from provider and action admission before
`withSnajpagentDestinationLocks` and `handoffManagedNew` can select a
provider on replay. Under the existing locks inspect exact continuation,
binding and compound issuance first. Preserve the distinction between
a clean missing continuation and a binding hole. A reserving preparation
with a possible worker or issuance remains contradictory even on a
positive join. Hold before receipt sync or handoff rewrite.

| Evidence under lock | Allowed next step |
| --- | --- |
| New acceptance or proved pre-worker phase | Recheck the authorized effective config and digest. For a dependent choice sample before acceptance, around the model query and before dependent provisioning and sends. Keep the launch pin across Start. Reacquire and sample afresh after a lock handoff. No new provision grant on replay. |
| Handed off, `WorkerIssued` or `LeadProved`, no issuance | Before rendering, model work, tracking, root work or continuation writes, use read-only host Inspect, ObserveReady and exact worker Inspect. Require the original invocation, canonical stage and durable Ready, matching any saved owner. Join the live directory and sample first. Missing, malformed, Pending, Unknown, Refused, successor or uncertain evidence holds. A lost successful reply can recover through that same supervisor only. |
| Freshly proved launch or inspected original owner | Carry the exact owner through continuation. After launch compare against the launch pin and sample again. For r2 input require the actual dispatch client's observation, off policy, frozen settings and idle checks. Recheck before durable issuance, controller acquisition and the one Submit, including after waits. |
| Exact issuance already exists | Under retained read authority allow only original-owner receipt lookup and the existing proved completion steps, even with actions off or enrollment unavailable. No provider selection, enrollment, controller, rendering or resubmission. Missing or conflicting proof stays held. |

For retained preflight implementer3 first factors the passive validation
in `sessionlaunch/controller_linux.go` out of `continueHost` and `continueLead`.
Stop before any checkpoint or binding CAS. `Continue` itself can write.
Keep the attested client through the matching send. Recheck the pinned
identity and selection on both sides of waits, refreshing the sample
before new dependent effects. After issuance any doubt leaves that
issuance for passive reconciliation, even when Submit was never entered.
This split supersedes the older common enrollment gate for issued work
only once every unissued entry is guarded.

**Provider limits.** Decide dependency from the authorized frozen
selection, including a subscription fallback. Gateway alone keeps its
key-reference checks and runs zero enrollment probes. A directory match
plus `valid` proves local readiness at sampling. File rotation inside A
can pass a fresh stable sample. It cannot prove which snapshot the owner
adopted, same-account login, renewal, entitlement or service availability.
Require separate current account-bound evidence where needed. A split
holds until the original directory and custody are independently restored
and revalidated. Quiesce workers before replacing a whole store. Sampling
cannot guarantee stability against arbitrary renames between observations.
No automatic re-enrollment, browser login, new worker, copied auth data,
positive cache, new marker, durable schema or migration.

Keep the installed gateway release independent. At `851f73aa` the
[bootstrap](https://github.com/vpsfreecz/snajpagent/blob/851f73aa/src/app.c#L8830-L8840)
admits gateway only, [primary selection](https://github.com/vpsfreecz/snajpagent/blob/851f73aa/src/app.c#L8407-L8415)
is fixed and [first-page protection](https://github.com/vpsfreecz/snajpagent/blob/851f73aa/src/app.c#L6288-L6304)
requires counting off and excludes active fallback. `d735eeab` projects
no fallback. Keep those actions off before reservation until the exact
provider, config, installed opt-in and protected read contracts support
them. The directory proof alone enables none of them.

When selection is separately released, implementer1 applies the same
check to a dependent resolved target in `primaryselection/operation_linux.go`
after the saved-operation branch and before `Store.save`, then through
controller acquisition and `SelectPrimary` on that client. Keep catalog,
source and revision checks. Reads and receipt recovery need no probe.
Freeze explicit fallback model, effort and Daybreak consent before enabling
fallback. Require the join before work that can use it. Native owns the
actual fallback call, including its current account and model checks.
Only eligible availability failures may enter native fallback. Safety
and authorization refusals stay terminal. Require the native account's
current advertisement for requested Daybreak. Never infer consent or
retry without the requested option.

**Acceptance for this extension.** In disposable declared shells extend
the managed PTY case with an inactive official profile. Compare the
reported identity to an open fixture A before and after replacing its name
with B, reconnect and reload. Check ordinary omission, zero provider calls
and unchanged startup and protected rows in their respective tests.
Use focused Go `-mod=readonly` sessionview, sessionlaunch, command and
Web tests. On cold reopen with A still open and valid B selected, include
an unrelated open B in the owner. Assert unchanged retained evidence and
zero new effects. Swap during FD3 sampling and before use, rotate a file
in A, lose a launch reply, withdraw admission and exercise the contradictory
handoff and action-off issued branches. Assert zero probes on gateway
and passive lookup. For a proved original owner count one authorized
issue and zero duplicate sends. After review use a disposable registered
guest with the exact marked app, actual service mount, original writer
and synthetic store. Prove matching and split identities across cold Web, plus unchanged
gateway behavior. A later positive subscription dispatch requires its own
qualified pair and offline provider fixture. No live account access.

**Original observer ownership and verification.** The native owner takes `src/main.c`,
`src/auth.{c,h}`, the private invocation contract in `design/authentication.md`
and Linux cases in `tests/test_login_storage.py`. Preserve existing CLI
output, on-disk files, method precedence and non-Linux behavior. The Go
owner later takes the installed New command composition, New services and
installed provider admission files above, coordinating their index with the
New owner. Keep older closures held for subscription-dependent New and
preserve ordinary disabled and gateway-only behavior.

- Native quick check after implementation uses
  `python3 tests/test_login_storage.py ./snajpagent` with synthetic private
  directories only. Cover both filenames, precedence, no record, exact clock
  boundaries, wrong kind/endpoint, symlink, hard link, unsafe UID/mode,
  oversized/malformed data, wrong FD and two distinct workspace directories.
  Force atomic refresh/re-enrollment and logout during sampling. Assert
  complete classified output or unknown, no canary in either output channel,
  zero network calls and unchanged file inventory for the probe, including
  absence of a newly created provider lock.
- Adapter quick check uses `go -C portal test -mod=readonly ./cmd/workspace-portal ./internal/web ./internal/snajpruntime/providerconfig`.
  Inject states and count calls for every primary/fallback case. Exercise
  directory replacement during the callback, wrong app pin/UID, mixed-version
  or malformed reply, withdrawn registration and cold replay after issuance.
  Require zero provisioning, input or fallback substitution on a held case.
  A disposable paired-package fixture can then pass the real FD from two
  worker contexts to the same synthetic workspace store, rotate its file and
  verify the second observation and isolation of a different workspace.
  Production credentials and provider calls are outside these checks.

### Conversation input adapter slice

Implement the generation-bound portal composer adapter over the committed
SV/1 client. Receive a verified retained target and the portal's existing
durable input attempt from the caller. Use the original admitted request ID
and preserve pending, committed, discarded, rejected, and unknown outcomes
in the shared delivery model. Do not retry on a new owner or reroute.
Separate admission from model completion. A terminal controller conflict
defers mutation while observation stays available. A cancel-only intent
cannot satisfy the shared Stop contract until the owner supports exact-turn
interruption and goal pause. Reuse shared interfaces where their semantics
match, keep target resolution and route advertisement behind the future
portal admission wiring, and exercise the adapter with a fake SV/1 peer.
Freeze the exact native 32-hex request ID separately from the browser
attempt ID in the durable ledger. Keep journal event and sequence as an
admission witness until a real turn ID exists. Native portal submit must
remain independent of an unfinished terminal queue edit. An idle queued
submit must admit work or reject it explicitly. Add and verify those
owner guarantees and exact-target steering semantics before enabling
the corresponding browser controls.

The native exact-target slice advertises the current native turn identity
and exposes an explicitly capability-gated steer and cancel intent for that
turn. Check the requested ID and controller generation at the owner effect
boundary. Reject stale or missing turns before emitting mutations and bind
the expected identity into any retained request witness. A repeated request
can only report its original outcome. Confirm the committed steering event
and observe cancellation outcome separately from intent. Keep ordinary
terminal and older SV/1 behavior compatible. Portal Stop remains gated
until native goal pause and actual interruption are composed.

**Installed Queue and Steer, 5 with 3 and 4.** Use the scoped composer,
queue list, editor and delivery feedback. In `codex-web/conversation`
keep `POST message` with `InputDelivery` and `Send` for `followUp`
(enqueue) and `steer`. Add optional `BackendTarget.LookupDelivery`
with `LookupSend`'s signature for those exact text-only retries. Reject
files before preparation on this path. Use `GET queue` and `QueueRead`
with opaque entry IDs, protected text or withheld and optional `editable`.
Add opt-in `POST queue/mutate` with
`{action,queuedSubmissionId,clientUserMessageId,retry,message?}` for
`edit` (message required) or `withdraw` (absent). Bind separate
`QueueMutate` and `LookupQueueMutation` to the same typed request and
`SendResult` feedback. Require the exact attempt in a 202 receipt.
Only Steer has a target turn. Preserve legacy Queue, DELETE and start.
Save each attempt before POST. Check delivery only on explicit retry.
Never fall through to a sender, upload, auto-replay or queue start.

* In `web/snajpagent_{history,direct,stop_activity}` extend scoped
  HTTP/1 staging, opener, locks and publication. Require the paired
  `ManagedSessionV1` and request-bound `CheckOperator`. Admit queue
  visibility and passive lookup independently of each write action.
  Fresh effects require write mode, current action authority and the
  applicable enrollment check. On admitted `GET activity`
  offer `X-Workspace-Queue-Frontier` and `X-Workspace-Steer-Frontier`
  independently of Stop. Return the chosen value as
  `X-Workspace-Send-Frontier`. Use the current HMAC key with separate
  domains over grant, epoch, binding, owner, settings and settled Stop,
  plus the observed active turn for Steer or the exact queue tuple for
  an entry ID. Compare afresh under destination EX and one controller.
  Streaming W may advance. Never substitute the latest turn or ordinal.
* In `inputdelivery/managed_linux.go` use the provisioned v2 store and
  `ManagedComposer = "composer"`. Same key as Direct with this kind,
  exact session, lead, conversation incarnation and a fresh browser ID
  per action. Check both kinds before live preconditions and reciprocally
  on insert. Freeze `ComposerAction`, owner and receipt, binding,
  selection, settled Stop, generation, observed W, wire and digest
  (empty wire only on withdrawal), entry tuple or Steer-only `TurnID`.
  Allocate an independent native 32-hex ID under `managed_native_claim`.
  Check New, both current and retired Stop IDs and pending selection
  separately. Keep both selection indexes unchanged. No schema change.
  Only the issued CAS winner dispatches. Save Pending before waiting.
  Recover against the original owner and exact saved intent without
  requiring a current offer, queue entry or active turn. Missing or
  uncertain evidence stays held.
* Require the original request, matching operation and positive sequence
  for `future_turn_queued` via `Queue` and `AwaitReceipt/LookupReceipt`,
  or `steering_added` via exact `Steer` and
  `AwaitTurnReceipt/LookupTurnReceipt`. Neither uses Direct's W+1
  `input_received`. A v4 group proves consumption separately.
* **3, SV/1 and 5, sessionview.** Add optional
  `queue_read {session,instance,after}` (0 then last enqueue sequence).
  Return `queue_page {status:"ok",session,instance,watermark,armed,entries,more}`
  with bounded FIFO pages of `{queue_id,queue_seq,text_seq,text,editable}`.
  Use the owner's pending IDs and checkpoint creation and latest text
  sequences. Require one coherent cut, strict progress and the existing
  response budget. Text is protected or null. Allow editing only complete
  unchanged plain text. `queue_mutate {generation,id,session,instance,
  action,queue_id,queue_seq,text_seq,text?}` compares that pending tuple
  under the controller lease through append. Reject stale, consumed
  or terminal-edited targets. Use the scoped Direct result and passive
  lookup grammar with operation `queue_mutate` and expectation
  `{session,instance,generation,action,queue_id,queue_seq,text_seq,text_sha256?}`.
  Text and digest only for edit. Commit one `future_turn_edited` or
  single-ID `future_turn_cancelled`. Preserve drafts, FIFO and holds.
* Require absent or settled Stop for fresh work. On managed Queue check
  under control and at append that active input cannot arm a paused
  backlog or clear suppression. A queue mutation or Steer receipt alone
  cannot roll Stop. **4** adds `ReadComposer` beside `ReadDirect` via
  `readLifecycleAttempts` over the same bounded indexed TEXT/BLOB
  alternatives. Keep Team predicates separate. Validate every matching
  attempt and proof against the original owner and cut, including terminal
  refusal. Hold unresolved issues and pending native queue or steering
  at prepare. Retire only proved unissued work under exclusion. Preserve
  claims through Delete and exclude incompatible readers.

Cover changed target, paused queue, terminal contention, stale edit,
lost replies, cross-kind reuse, later Stop, archive and cold lookup in
the existing handler, browser, store and SV/1 cases. Preserve Codex.

#### Idle direct Send on the original lead

**Installed callers after Add.** For Direct, attachments, Composer,
Stop/activity and same-lead plan issue, pass the [held lead proof](#one-managed-member-and-its-first-formal-assignment)
through readiness, claim and lookup callbacks. Hold transition SH,
runtime SH and Team SH once, then conversation EX on
`(slug, sessionIncarnation + "/" + leadIncarnation)`. Report,
Communication and IRC targeting that lead must use the same lock.
Keep existing stronger exclusions and independent grants. Plan transfer
uses the source proof under its ordered locks and separate New admission.

Bind fresh offers to the current binding revision. Keep Direct and
Composer intents, Stop targets and provider scopes at the proved lead
revision r3 with the exact issuing owner. Inventory checks the same
prefix and issuer. Resolve saved keys first under read or recovery
authority against the original selector, wire, generation and claims.
No new offer, reissue or retargeting on lookup. Add and Ready cannot
roll Stop or clear suppression. Preserve both current and retired IDs,
the settled cut and same-owner later-work proof. Cover absent roster,
Add then Ready across a lost reply and settled Stop, partial publication,
competing lead writers and stale-owner refusal in the existing cases.

**Native admission, implementer4 on `deae1493`.** Ordinary
[Submit](https://github.com/vpsfreecz/snajpagent/blob/267c07a6/src/app.c#L7723-L7777)
can steer or queue after an idle sample. A competing turn can even
finish before dispatch. The [second protected turn](#second-protected-direct-turn-on-the-original-lead)
is a retrospective test case. Admission must work at any eligible frontier.

* Add optional controller-only SV/1 `submit_direct` in native
  `src/{session_view.c,term.h,ui.c,app.c}`. Reuse scoped actions and
  receipts. Require generation, 32-hex ID, session, instance, expected
  idle `(seq, end, sha256)` and plain rollout text. Bind operation,
  expectation and text commitment to duplicate and lookup evidence.
  Reject conflicting reuse. No fallback to `submit` or `send`.
* Reject in active and nested pumps. Before any idle action changes
  drafts, queue or automatic controls, check owner, live engine cursor,
  [engine opt-in](#remove-policy-coupling-before-expansion), satisfaction
  of any required first-input commitment and absence
  of active or pending work, controls, steering, queue and recovery holds.
  Exclude commands, `/ro`, capture, files and route changes. Share the
  existing controller generation fence with input provenance through
  the guarded `input_received` commit in `src/store.{c,h}`.
* Preserve [normal checkpoint upkeep](https://github.com/vpsfreecz/snajpagent/blob/deae1493157750c753142582d655b18eb977ab23/src/store.c#L6416-L6443).
  Closure events such as `response_completed` and `turn_completed` skip
  it. At `next_seq - 1 - checkpoint_seq >= 128` the next input can first
  publish a checkpoint and append its receipt through `binary_ack_candidate`.
  Recheck the exact expected idle boundary **after** that upkeep immediately
  before staging the input. Maintenance alone can advance sequence, end
  and digest. Refuse a proved stale request without input or automatic
  retargeting. Uncertain failure stays held for original lookup. Post-append
  upkeep may advance the tail again. Return the committed input's own
  sequence. Preserve ordinary commit behavior and wire and journal formats.
* Document in `design/session-view.md`. In `tests/test_session_view.py`
  and `tests/test_history_helper.py` force CLI, independent input and
  automatic work to win, including idle again and lease loss. Require
  unchanged drafts, no input, steering, queueing or provider call on
  refusal. Cross 128 with closure events, prove checkpoint-only advancement
  and stale refusal, then use a fresh request and frontier. Also force
  post-input upkeep and verify exact receipt lookup at the input sequence.
  Test duplicate, conflict, lost reply, passive lookup and unchanged
  legacy modes. Prove a second direct admission with four masked rows
  and another at a fresh boundary while unsupported history holds.

**First independent unit, implementer3.** On `34f8c391` over `7de9ac60`
replace the fixture's single observation with live admission for
`web/snajpagent_direct_linux.go`. In `ownerlaunch/journal_linux.go` let
the caller obtain the state already checked by `JournalPin.Recheck`.
`NextState` consumes an unread push. At `bfe01539` identical state is
coalesced and a receipt can overtake a push. Repeating it on one idle
socket can stall or return an old observation.

* After a fresh key miss under destination exclusion, check Send authority,
  pin the original journal and check the [displayed selection](#protected-paging-across-repeated-direct-turns)
  before taking control. Inject that comparison for the private fixture.
  Own one attested `ConnectView` client and its
  exact `AcquireController` result exclusively. Contention leaves the CLI,
  both drafts and the store untouched. Never take over or switch clients.
* At each `Admit` before reservation, issuance and dispatch revalidate
  action authority, Ready, live host and the acquired client/controller.
  Reobserve the same pin with its fresh passive hello and state. Require
  idle at exactly W, managed off, proved zero active goals and the frozen
  provider, model and effort. Then require a responsive original connection
  via `LookupDirectReceipt` for this candidate. Require a bare unscoped
  miss and repeat peer and authority checks. No pending input or detach.
  The miss alone proves neither uniqueness nor control. The original bind
  persists until detach or connection teardown (`ui.c:view_bound`,
  `session_view.c:release_peer`, `session_relay.c` excludes CLI replacement).
  Keep the typed generation check and guarded native append decisive.
* Beyond the initial pin and acquisition this costs three short observer
  connections and three existing receipt exchanges. A bound snapshot RPC
  could combine generation and published state in three exchanges, with
  a shorter lease but the same commit race and contention behavior.
  Prefer reuse for this on-demand operation. Test an unchanged owner,
  loss at each cut, active then idle again, stale generation,
  changed settings and collision. No native change or control during reads.

**Independent shared HTTP unit, implementer4.** On codex-web `662375a6`
extend [`conversation/handler.go`](https://github.com/aither64/codex-web/blob/662375a6/conversation/handler.go#L516-L611)
and `backend_external_test.go`. Return the existing 409 `message_pending`
with browser ID and empty delivery for a clean direct Pending. Keep 202
for matching acceptance without inventing a turn. The handler requires
Send before decoding. Add an optional passive `BackendTarget.LookupSend`
in `conversation/backend.go` as the explicit grant for text-only
`retry:true` on this POST. When supplied, dispatch retries only there,
even with Send off. Never fall through to Sender. Preserve absent-hook
behavior, attachment and delivery gates, mutation lock and shutdown budget.
Test lookup-only denial of fresh input, empty-mode pending, unknown,
refusal and unchanged ordinary callers before pairing Go and asset pins.

**One Web owner, implementer5, after private pairing.** Extend the protected
dispatcher and resolver in `snajpagent_history_linux.go` for exact
`POST /codex/conversations/<slug>/message` only. Require canonical Host,
single exact Origin, scope and frontier headers, no member or query. Keep
the GET transport strict. Buffer the bounded body before locks. Use the
shared decoder, 20,000-byte plain input, empty delivery and no attachments.
Grant `Capabilities.Send` only with separate live permission. Make
`MutationLock` own the [existing destination locks](#one-durable-managed-delivery-record)
once. Factor the locked claim body for reuse. Check fresh New, Stop,
provider and Team exclusion only for new work. Hold transition SH through
bounded publication. Under publication RLock compare the grant directly,
without recursive locking. Recheck audience, pair, lifecycle and authority
after waits and through the effect. Never hold SQL over native I/O.

Load the original key **before** controller acquisition. An existing row
must match original recipient, receipt, browser ID, canonical text and
echoed `Intent.Selection` (the saved frontier MAC). Recover W, native ID
and generation from that row. Under current independent read permission
use only passive original lookup, even after cold re-landing or withdrawal
of Send. A retry miss, conflict, retirement or unissued reservation holds.
Only a new non-retry can recompute the MAC and enter fresh admission.
Persist Pending before Await. Preserve uncertainty across disconnects.

Share `templates/session.html`'s message form, Send, keyboard, draft and
receipt feedback in `static/app.js` without mounting unrelated controls.
Use `createDurableAttemptStore` in tab storage scoped to the stable original
incarnations. Save UUID, canonical text and selection before HTTP. Hold
one unresolved direct input. Offer explicit same-attempt status recovery
on Pending or uncertainty. Only a matching committed `input_received` at
`W.seq+1` proves admission. Clear only its saved attempt on matching 202. On
proved refusal preserve the draft for deliberate resubmission. Never
auto-resend or infer receipts from rows. Preserve later edits, reject late
results and wait for a new proved Newest after acceptance.

**Installed gate remains closed.** Keep the separate clean New guest
and its 1→2→1 proof. Pair both actions to avoid draining the workspace
on each switch between them.

On `fa37e567` implementer3's nullable `new.gatewayTurns` preserves
absent and schema 1/2 bytes. Schema 3 adds only `gateway_turns="read"|"write"`
to the nine base fields and excludes `gatewayTextV1`. Keep the closed
decoder, exact equality on reopen and command inventory hold. Keep serve
and attach closed to schema 3 while assembling the independent units.

1. **Verifier, implementer1.** In `portal/cmd/workspace-portal/snajpagent_gateway_turns_linux{,_test}.go`
   add the uncalled `verifySnajpagentGatewayTurnsPackage(serveOptions, snajpagentNewAuthority) (string, error)`.
   Reuse `verifySnajpagentNewPackage` and `snajpagentReadNative` including
   the managed New marker. Additionally require the same app's
   `share/dev-workspace/snajpagent-gateway-turns.json`, root-owned regular
   0444, bounded no-follow read of exactly
   `{"schema":1,"gateway_turns_contract":1}` plus LF. Return the native
   path for equality across rechecks. Test New-only, wrong link, mixed
   outputs, symlink, bad bytes and changed selection. Callers own mode,
   audience and store checks. Offline creation still uses schema 1.
2. **Producer, implementer4.** In `flake.nix` pass nullable
   `snajpagentGatewayTurnsRevision` through `lockedLinuxNative`. Require
   the same opted-in managed New derivation, composer pin check and final
   link. Extend `nix/{workspace-portal,tests/package-check-separation}.nix`
   and the vendored build-only `history/managed_new_package_linux_test.go`.
   Preserve the New proof. Only this opt-in adds a named `postFixup`
   probe with the existing timeout, explicit completion and child cleanup.
   Prove New then two conditional inputs at successive idle bounds, three
   distinct loopback responses, exact same-owner receipt lookup and
   stable masked overlap after append. Reuse the `07c0a0d4`/`4d5b5ee0`
   pairing with `protectedSource` in paging mode and `readProtectedPaging`.
   Bind its recheck to held directory and journal FDs and fresh
   `ObserveState` in the builder.
   Only the guest proves installed cgroup admission. Reject missing or
   mixed opt-ins, wrong output, skipped or failed probe. Install the
   marker only on success. The base pins codex-web `438dea11`, but its
   default native `a7c2d628` and the first guest's `16605a93` lack this
   pair. Use one exact reviewed native input with repeated writing and
   paging for the final app, probe and guest. Qualify attach separately.
3. **Installed Web join.** The command supplies the frozen
   `SnajpagentNewServices` below. Web owns both private policies and
   the opener. No new exported grant or browser input.
   * **New, implementer3.** Independently on `63909fdc`, finish
     `web/snajpagent_new_http_linux.go:composeInstalledSnajpagentWebNew`.
     For paired write bind `runtime.managedPolicy` to the exact plain
     gateway New receipt and `openProvisionedDelivery(ctx, gate)` to
     `OpenProvisionedManaged` with Config's user state root, registered
     name, canonical workspace and caller's Gate. Reuse the paired
     `snajpagentWebCapability`, handoff and worker checks. Preserve
     `TestPairedNewSplit*`, including the fresh issuance decision after
     unlocked discovery fails. Read retains status, original issuance
     lookup and proved tracking repair. Preserve schema 2.
   * **Send, implementer5.** Correct `b1ada8d1` on `994abb13`. Keep
     `snajpagentHistoryServices`'s paging, production native defaults and
     scoped `lookupSend` in both modes. Only write supplies `admitSend`,
     a Newest frontier and fresh Send. Keep read's Check delivery without
     a composer and legacy two-row access unchanged.

**Final read after Send admission.** A current publication slot alone
cannot attest the installed audience. Under the existing guards finish
the potentially blocking action check before the final read. In the
installed pair that read also verifies the frozen write mode when selected,
the whole declaration, app and native target. Under publication RLock
compare the original grant pointer, audience and recipient and check
the original grant, request and shutdown contexts directly after the
wait. For action also compare the frozen selection and Team exclusion.
This is the decision point. A separate
action that can expire during the read needs its original lifetime held
or synchronous cancellation checked there. Otherwise withhold the action.
No alternating callbacks or recursive publication lock.

* In `snajpagent_history_linux.go` use the existing final pin observation,
  decide frontier eligibility, then recheck the lead's read admission
  including the pair before setting the frontier header.
  Read loss withholds rows and frontier. Action-only denial keeps rows
  without a frontier. In `snajpagent_direct_linux.go` put fresh
  `checkAction` before the final `recheckLocked` and bound output through
  Unlock. Withhold a fresh result on either loss.
* In `snajpagent_direct_live_linux.go` cover the actual `live.checkAction`
  passed to `DispatchClient` on both sides of Submit, beyond `live.admit`.
  Preserve peer checks. Finish with current read after the action wait,
  even on denial. Use `readAdmission`'s own short lock for the comparison.
  Never hold it over the exchange. Read loss is a hold. Only isolated
  action loss after the frame may retain a typed scoped witness under
  renewed read, peer and Ready proof, with no Await or fresh success.
* In write mode avoid waiting on Send to look up an original receipt.
  `438dea11` copies capabilities before decoding. On already staged bytes
  decode just the Go JSON `retry` bool as a restriction. True or uncertain
  parsing suppresses fresh capability and skips the resolver action check.
  Keep the shared strict decoder as sole dispatcher, fresh authorization
  and its 403 intact. No second body read. In focused normal/race fixtures
  withdraw read inside each last action check with the slot unchanged.
  Assert no disclosure or frame, retained action-only behavior and unchanged
  native observation counts. Block the action callback and prove a write-mode
  retry completes with zero action calls. Cover escaped and duplicate keys,
  malformed input, a lookup miss and a denied fresh request.

Combine the accepted deltas once. `994abb13` already replays `47820ee5`
on paging and Send `f96dc280`. Take only the New changes above `47820ee5`.
Reconcile 5's separate [common HTTP correction](#first-protected-new-page-for-the-original-lead)
from `f96dc280` with the corrected Send staging and real pipe controls.
Provider adoption is independent. Carry the `56f75aa8` Starting change
on `95b5a17a` once. Only then enable the paired
[cold path](#one-durable-managed-delivery-record) in the private
candidate. Prove both modes through `web.NewContext` and
the actual handlers without injecting private policies.

For this private guest take the `2bf6cd76` producer once via `8842e39e`.
Reuse its consumer's locked Linux native
`c5197ef755b31779b3c43e1f4b631ec5d0129dc3` for `snajpagentManagedNewRevision`,
`snajpagentGatewayTurnsRevision` and `snajpagentTerminalAttachRevision`.
The storage build omitted the last option. The inherited-FD client and
fixture match `16605a93`. No native replay or new pin stream. Keep Go
and assets at `438dea11` and use the joined app's existing host module.
Require all three executed probes, markers and exact native link on that
app. The separation fixture's `allThree` includes enrollment in place
of Turns. After focused checks and review, use a separate
`nix/tests/snajpagent-registered-https.{nix,py}`
variant with `teamConfig = null`, the `ad514a8c` catalog fixture and
distinct read and write specialisations. Drive the existing real switch
by mode as well as schema. Prove [provisioning](#one-durable-managed-delivery-record)
and cold 1 → 3/read → 3/write → 3/read. Within write, without a restart,
prove New A → Send A → New B with A's row retained → Send A again.
Keep both original owner witnesses across the drained withdrawal. Reopen
with fresh grants, recover exact receipts and deny fresh actions with
zero new effects. Keep the separate First New guest unchanged.

**Paired guest source only, implementer1.** On `a51d0197` take the
single `9e3cb312` helper change over their common `08bc8243`. Add a
default-off case exclusive of storage-only. Reuse the registered driver,
tmux, `offlineNative`, `originalLeadProof` and
`snajpagent-first-protected-new{.py,-guest.py,.cjs}`. Keep both old
cases and their inputs working. Evaluate both sibling targets and full
declarations from the original system. Extend the offline sequence only
after its one acknowledged create, switch and verify-read. Export the
verified record identity and digest and database identity from that shell
before reopening. Pin them with the same boot, registration, profile,
app, helper, native link and lock names throughout. Allow ordinary SQL
and WAL changes. Never register, select a profile or provision again.

* Use the same drain and single-shell transition EX then authority EX for
  each explicit mode switch. Compare source and destination, close both
  FDs for activation and retain the offline timeout and failure holds.
  After each successful cut release EX, restore the alias, prove a new
  portal invocation, restore only prior triggers and coordinator, nginx
  last. Prove authenticated read with no leads before enabling write.
  For withdrawal replace the singleton checks with the exact two
  slug/receipt bindings, locks, issuance and progress files, units and
  original host and worker identities. In `drained-offline` admit only
  those additional supervisors and detached writers by exact PID, start,
  executable, argv and cgroup. Keep the other exclusions. Compare both
  settled journals and idle W across withdrawal separately from immutable
  custody. Observe outside EX only.
* Keep the real New forms, running 202 and receipt-bound Ready 200 for
  each slug. Bound the CLI contention check inside the existing 55 s
  attach on A. Require 503 `message_not_sent`, preserved draft, unchanged
  history and no dispatch. Detach and refresh Newest before submitting.
  Capture each actual form POST to `/codex/conversations/<slug>/message`
  with Origin, current conversation scope, opaque Newest
  `X-Workspace-Send-Frontier` and `message`, `clientUserMessageId`,
  `retry=false`. Require matching 202, then independently compare the
  input event at prior W+1 and idle masked page and DOM. Expect four
  ordered synthetic answers, A's stable 2/4/6 rows and B's own two.
  Check A's first saved request after B. On cold read require rotated
  scopes, no composer or frontier, both original New receipts and 202
  for both exact Send lookups with fresh scope, saved frontier, ID and
  text and `retry=true`. Old scope gives 404, fresh Send 403 and fresh
  New the existing 503. No additional input, answer or owner.
* Before assembly use only the offline zero-build render and declaration
  comparisons for all three shapes, Python syntax, rendered ty/Ruff,
  Node syntax and existing disposable guard controls for wrong mode,
  pair or owner drift, extra writer and failed activation. No guest.
  At the join select a paired version of the two
  `test/snajpagent-cutover-proof` overlays against the exact app. The old
  command calls the removed `loadServeSnajpagentNew`. Use
  `loadServeSnajpagentNewCold` with both real readers, keep
  `CheckHistoryPair` and invoke the returned cold check under transition
  SH and named creation-directory observer SH before retained reads.
  Release those guards before the existing protected opener. Take idle W
  from the same attested view with `NextState` and peer recheck. Keep
  the old six-field witness intact. Only the corrected HTTP/Web and
  joined cold and CLI app with all three probes can qualify this overlay
  and the full guest.

Run focused Go/race and browser contracts with two tabs, storage failure,
lost replies, stale selection and withdrawal. Use the long paging fixture
for Older after append. Three short turns fit one page. In the guest
prove actual CLI contention and detach, one committed input at W+1 per
Send, masked stable overlap and cold receipt recovery. Hold uncovered
history. Streaming, steer, queue, Stop and failed-turn presentation
remain separate.

#### One durable managed delivery record

**Independent fixture candidate for implementer1 on `f9d50578`.** In
`portal/internal/inputdelivery/managed_linux.go` and its tests use one
private `ManagedStore` for `delivery.sqlite` under
`userstate.WorkspaceDirectory(root, "snajpagent", workspace)`.
Reuse [connection and transition admission](https://github.com/aither64/dev-workspace/blob/2216101b/portal/internal/inputdelivery/store.go#L127-L216),
private directory sync, WAL, FULL and terminal close. Factor only the
common opening mechanics in `store.go` if needed. Keep paths and schema
initializers fixed by the two constructors. Pi's selection, sent TurnID,
due scan and preflight all assume Pi records. Leave its database, bytes,
reader and scheduling intact. No migration or additional dispatcher.

* One versioned workspace schema. Expose `Load(key)`, `CAS(prior, next, admit)`
  with nil prior for insert, and indexed `Claimed(ManagedClaim)`.
  Each bounded canonical row carries immutable intent, original target,
  issue stages and strongest typed proof. Validate the body against
  indexed fields and allowed transitions. The caller validates its own
  typed detail without a reverse import. Persist no clients or grants.
  Resolve the logical key first in `BEGIN IMMEDIATE`. Compare external
  IDs byte for byte. Changing mode, wire, incarnation, binding, selection,
  owner, turn or frontier cannot turn a duplicate into new work.
* Key browser input by stable conversation and attempt, reports by
  session, sending member and message ID, first assignment by session
  and member alone. The assignment reserves Add and staged worker before
  Start. Its claim tuple stays wholly null until witnessed Ready and
  attested peer. `BindAssignment` sets it once. `ReserveReport` and
  direct reservation set it on insert. Enforce **one unique constraint
  on (native session, instance, request ID)** across those rows and later
  queue, independent of sender or turn. No separate claims table.
  Retry only a proved allocation collision before publication, bounded
  as in Team. End SQL before native I/O.
* Only the caller whose exact unissued→issued CAS durably committed
  may perform that effect once. An already equal row never wins. Map
  that case to conflict on the Team port, where nil authorizes dispatch.
  On uncertain commit reread the original key without dispatch.
  Separate worker and input issuance. Recover by original Inspect or
  typed lookup only, including after a crash before write. Save Pending
  before waiting as in `88f50ac8`. A miss cannot erase stronger proof.
  Recheck read authority even for saved duplicates and action-off
  recovery. Retirement can release ordering only with original lifecycle
  proof. Preserve unknown outcomes, keys and claims through retirement.

**Team correction for implementer1 on `4b91757f..55901586`.** In
`teamruntime/snajpagent_delivery{,_store}_linux.go` distinguish the
caller's Unknown result from saved evidence. Bare Held or Missing and
controller loss without a receipt leave the corresponding Issued bit
and proof unchanged. Skip that update. An exact `WorkerUnknown` or
ID-only input Unknown can then fill an empty proof. Neither clears
Pending or a terminal witness. Keep equal and stale CAS nonwinning.

In `inputdelivery/managed_linux.go` add one terminal input proof
`ManagedProofUnexpected` for assignments only. A matching plain Submit
committed as `future_turn_queued` or `steering_added` proves a different
effect. Require the exact claimed ID, event and positive signed-64-bit
sequence, with the same receipt in Team detail on round trip. Advance
from empty, Unknown or Pending, including on passive lookup. Return Team
Unknown with the receipt and signal `ErrUnexpectedAdmission` on observing
it. Never publish Ready or infer refusal. A cold miss retains it and a
later `input_received` conflicts. Malformed or foreign results cannot
replace prior evidence. Keep direct and report rules unchanged. No SQL
migration. Older private readers reject the new value and must stay
excluded once written.

In `snajpruntime/inputadapter/adapter_linux.go` add a checked
`DispatchClientWithPending` entry to the same dispatch body. Keep existing
callers unchanged. Require the callback before acquiring control. After
the post-Submit check, pass the exact Pending receipt by value to the
synchronous callback. Team commits it once and uses that row as the
prior for terminal CAS. Recheck lease and peer before and after
`AwaitReceipt` on the same client and controller. On failed or uncertain
save or lost authority exit without waiting or repeating the update.
Recover by original key and passive lookup. No transaction spans a wait.

In the three packages' focused tests use the real store across reopen.
Cover both missing→Unknown paths, both unexpected events immediately
and after Pending, cold miss then contradiction, and zero repeat effects.
Block the terminal reply until Pending is durable. Inject save failure
before and after commit, lease loss and EOF. Keep existing dispatch
controls and reject a changed fragment total in the Team test peer.

**First independent unit on `676c9e2f`, implementer2 when scheduled.**
In `web/snajpagent_delivery_claim_linux.go` and its test, prove the
external claims for one original ready lead under caller-held locks.
No SQL, native calls or route. Reuse
[`OpenSnajpagentReadyLead`](https://github.com/aither64/dev-workspace/blob/676c9e2f/portal/internal/web/snajpagent_retained_linux.go#L87-L133)
once under admission. It already joins the exact schema-6 receipt,
compound issuance, revision-3 binding and committed `InputProved`.
Require the managed commitment and original owner. Reserve
`(Owner.SessionID, Owner.InstanceID, Input.RequestID)` for New. Browser,
host and worker IDs have different scopes. This proof covers no later
roster revision. Keep member binding and the Team adapter separate.

* Keep transition SH, slug runtime SH, `teamruntime.Store.LockOperationShared`
  then [`LockConversation`](https://github.com/aither64/dev-workspace/blob/676c9e2f/portal/internal/teamruntime/runtime.go#L875-L907)
  EX on `(slug, sessionIncarnation + "/" + conversationIncarnation)`.
  Direct Send, Team and Stop share this destination key across owner
  changes. Stop passes a ref without NativeID to its injected `Lock`.
  Add and provider change use runtime EX. New takes creation EX before
  runtime EX. Never upgrade SH in place. Revalidate after waits and
  retain exclusion through commit and effect admission through send.
* `stop.Store.Load` addresses one exact slot. Even completed Stop holds
  delivery and both IDs. There is no retirement writer here. A missing
  slot cannot clear older or displaced intents. For fresh delivery require
  the private Stop slug directory and the provider workspace directory
  absent or empty. Expose only the directory of `Store.path(ref)` in
  `snajpruntime/stop/retained_linux.go` and reuse
  `primaryselection.Store.RetainedDirectory`. Verify private components
  from the admitted root without following links. Read at most one name
  per directory. Hold on any entry or uncertainty. This fixture excludes
  competing provider writers. [Selection](https://github.com/aither64/dev-workspace/blob/676c9e2f/portal/internal/snajpruntime/primaryselection/operation_linux.go#L362-L435)
  stores an independent random `Request.RequestID` under the external
  operation UUID. Neither stripping hyphens nor `InspectRetained` proves
  a native miss. Even terminal records retain claims.

**Pairing with implementer1.** Resolve the original logical key first.
For fresh direct or report reservation, assignment binding or input
issue, collect destination facts before CAS under the same locks.
Use the already-held transition in the store Gate.
`ManagedAdmission(next)` compares the frozen scope, owner and candidate
in memory inside `BEGIN IMMEDIATE`. Never reacquire locks, call another
store or do I/O there. The unique index covers managed rows. Authorized
duplicates and issued recovery retain their separate passive path.

**Reciprocal checks on `7de9ac60`, implementer2.** Start with the real
private Stop path in `snajpruntime/stop/stop_linux.go` and a small shared
predicate in `web/snajpagent_writer_claim_linux.go`, with adjacent tests.
Then apply it to `snajpruntime/primaryselection/operation_linux.go`.
Inject a synchronous preflight through the private coordinator or selection
admission. The paired caller must supply it. Preserve ordinary unpaired
calls, grants, file formats and first-save semantics. No route or service.

* **Exact ID availability.** Use the caller's already admitted original
  Ready lead above, including the compound New proof. Match the precise
  target, owner and generation. Compare each candidate with the original
  `Input.RequestID`, then use `ManagedStore.Claimed` on that owner's
  `(SessionID, InstanceID, request ID)`. Only the indexed miss
  `inputdelivery.ErrNotFound` clears the tuple. A reserved, issued or
  retired hit conflicts. Other tuples may exist. Borrow the held
  transition for the Gate on this exact root and workspace. Require an
  admitted existing store. Missing files, invalid evidence, SQL failure
  or cancellation hold. Never initialize on miss or span file publication
  with a SQL transaction.
* **Fresh publication only.** Resolve the original Stop slot or provider
  UUID first. Under the caller's locks reuse `emptySnajpagentClaimDirectory`
  for the Stop slug and provider workspace, at most one name each.
  Any entry, even a completed or displaced intent, holds a new
  publication. Neither directory provides
  a native-ID index. No retained record walk, retirement or replacement.
  Do not call the lock-taking `withSnajpagentDeliveryClaim` recursively.
* **Stop.** Keep transition SH, runtime SH, Team SH and destination EX
  through the existing `Coordinator.Lock` lifetime. For this original
  lead require `Target.OriginalRoot == lead.Owner.SessionID`. In `start` after
  observation and ID generation pass the full `Target` and both distinct
  native IDs by value, even for idle Stop. Check pause and cancel before
  `save(nil, intent)`. The operation ID is local. Recheck `Admit` and
  context after the preflight. Denial publishes no intent or operation
  ID and acquires no controller. An explicit Stop may still join its
  original guarded intent and issue an unissued step. `Reconcile` remains
  passive. Issued steps use original lookup only.
* **Provider.** The directory is workspace-wide. Different slug locks
  can coexist, and the no-replace link only arbitrates one external UUID.
  In the isolated pairing, take the existing
  `acquireTransitionContext(ctx, unix.LOCK_EX)` for every participating
  provider Change from the outset, then slug runtime EX through
  `Admission.Release`. This excludes other slugs' provider publications
  and the SH callers through save. No upgrade or nested Gate acquisition.
  Exclude unpaired writers from this fixture. In `ChangeWorkerProvider`
  pass `Scope`, `Origin` and the generated `Request.RequestID` after
  `s.issue`, before final `a.check`, `s.check` and `save(nil, record)`.
  Preserve `EEXIST` reread, exact repeat and terminal reads without a
  fresh preflight. Neither recovery nor issued direct lookup requires
  empty directories. A denied issue returns `provider_unavailable` before
  control. Uncertain publication on either path permits no dispatch.

Use the retained Ready, Stop and selection peer fixtures with a real
store in focused normal and race tests. Force each ID against New and
live or retired rows. A row with the same ID under a different instance
alone cannot block the original owner. Require two indexed misses for
Stop and one for selection. Change compound bytes or authority, inject
completed or orphan Stop and one versus many provider files. Assert
constant reads and zero publication or control on denial. Race both
orders against direct reservation. From another process prove a provider
Change on a second slug cannot enter during either publication. Lose
directory sync, reopen and recover by original key without repeating
issued effects or running the fresh check against the writer's own file.

**First independent unit for coexistence, implementer4 on `135a9def`.**
In `web/snajpagent_writer_claim_linux.go` and its test add the private
New preflight. Borrow the held transition and admitted store. Pass the
original receipt, launch spec, progress and prospective issuance by value.
Require `LeadProved`, creating revision 2, the selected package,
exact nonempty `ManagedNewV1` commitment and original owner. Reuse
`matchesSnajpagentSpec`, `snajpagentRetainedInitialInputRef` and
`issuance.matches`. Share just the registered workspace, bounded Stop
and provider absence and indexed claim checks above. Only
`ErrNotFound` for `(ref.Owner.SessionID, ref.Owner.InstanceID, ref.OperationID)`
clears New. Preserve the r3 checks for other writers. No new row, ID
regeneration or installed hook in this unit. In focused Web and race
tests vary owner, binding, commitment, cancellation and directory holds.
Force live and retired collisions, plus one and many unrelated rows.
Require one indexed probe on success and unchanged store contents.

**Private New join, implementer3 on `fa37e567`.** Give
`web/snajpagent_new_services.go` one closed `GatewayTurns` mode (unset,
read, write), supplied only by fixtures until cold composition. In
`snajpagent_new_runtime_linux.go` capture the actual transition from
`withSnajpagentCreationControllerLocks` before optional tracking is
cleared. Pass the original spec and a mandatory paired preflight to
`dispatchSnajpagentInitialInputLocked` in `snajpagent_initial_input_linux.go`.
After the exact compound miss, call `preflightSnajpagentNew` once with
that worker's provisioned handle and prospective issuance, before the
existing same-client observation and final live/action checks. No extra
`NextState`. Deny a missing join, including the untracked wrapper.
Keep transition SH, creation EX and slug runtime EX through publication
and bounded dispatch. Refusal creates no issuance or input. Existing or
uncertain issuance keeps original lookup only. Proved r3 tracking repair
needs no fresh miss. In focused Go/race fixtures force both orders
against Send, collisions, lost sync and withdrawal. Count one indexed
claim on a clean fresh path and zero on recovery.
The same slug's runtime SH cannot pass New's EX. Send needs the original
r3 compound proof and rejects New's ID. Other slugs start independent
native owners in their own instance directories. Admit no shared owner,
resume, Team, Stop or provider writer here. `135a9def` fixed the Stop
root join. The workspace-exclusive provider fixture stays private.
Wider use still requires bounded exclusion for retained operations and
exclusive SV/1 admission or an exact operation and payload witness.
No SQL transaction spans file publication or native I/O.

**Before enabling New**, the same owner connects the installed policy
in `snajpagent_new_{http,installed}_linux.go` and the handoff in
`snajpagent_preparation_linux.go`. Preserve schema 2. In paired mode
require write for every fresh path. Keep plain gateway input with exact
counting, fallback and automatic goals off. Exclude Team. Read keeps
the internal parsers, exact replay, issued lookup and proved tracking
repair. A nil policy cannot authorize unissued work. Validate the pair
and provisioned store per locked handoff before publication and again
under the accepted worker's own locks before effects.

HTTP discovery already releases the locks. The accepted worker's
`runSnajpagentNewLocked` also calls `ReadModels` (up to 20 s). After
proving unissued, use the same split for this query only. End the local
winner witness and close the handle before releasing locks. Re-enter
once, redecide issuance first even on query failure, then require the
same receipt, attempt, epoch, progress, owner if present, exact config,
membership and fresh authority before claiming the original grant or
continuing. No new grant on replay. Test withdrawal during both waits,
foreign contention, a raced issuance and cancellation. Keep model I/O,
turn completion and browser waits outside the parent locks.

**Provision once, before either paired action.** Start a separate clean
guest with the qualified profile and matching schema 1. Its driver owns
first registration, fresh workspace and private state, and every launch.
At a site require equivalent continuous history in the trusted operator's
durable change record outside the workspace's rollback domain. Existing
Codex-only registrations qualify with positive evidence of no previous
native use or provisioning attempt. Test with ordinary retained sessions.
Refuse reuse, restore, prior native use, a previous attempt or missing
history even with all five names absent. No adoption of a New-only workspace.

1. Reuse the [clean guest drain](#managed-startup-and-first-input).
   Block ingress, CLI and pane starts. Stop reconciliation path/timer,
   auto-archive and tracking triggers. Join portal descendants, workers
   (including reconcile-pending), coordinator, provider, maintenance,
   helpers and queued jobs. Retain the portal mask. Require fresh evidence
   of skipped starts and exact unit restoration across manager reload.
   Stopping workers alone failed during guest activation.
   Keep the exact `workspace-tmux@<name>.service` running. TERM to
   `run-tmux` kills the server. Verify its invocation, process, socket and
   sole idle `__workspace_portal_keeper` pane. Account for the fixed router
   and Codex process by role. Require zero native instances. Recheck the
   drain across activation and keep starts fenced across failure and boot.
2. The trusted cutover parent keeps `transition.lock` EX then the exact
   `instance_runtime(entry)[:authority]` directory EX through **both**
   commands and the intervening system activation. Run the installed
   `profile/bin/workspace-host provision-snajpagent NAME create|verify-read`
   as the registered owner. Pass the original open descriptions as FD 4
   (`DEV_WORKSPACE_TRANSITION_LOCK_FD=4`) and FD 5. Never unlock or acquire
   a second transition in a child. Before dispatching create, durably
   consume the single attempt for this registration in the external
   record (once per fresh VM in the driver). For each call supply one
   closed JSON object on finite stdin (32 KiB maximum, then EOF) with
   the decision (`first-use` or `created`), attempt reference, phase, UID, name,
   canonical workspace, user state root, package and expected declaration.
   Match stdin `state_root` to inventory's `--state-root` (user state).
   The declaration's `state_root` names the separate native host layout.
   The parent checks the reference against its record. Match all scope
   fields independently in the child. Only the operator can enforce
   single use across total state loss.
3. In `libexec/workspace-host` resolve the entry and paths from the
   installed registry and profile. Reuse `require_current_package_generation!`,
   `inherited_exclusive_transition_file` and
   `require_no_unfinished_lifecycle_operations!` without recovery exemptions.
   Exec `workspace-portal snajpagent-runtime provision-managed` with the
   retained-inventory identity arguments (exclusive, non-null profile
   token), `--phase`, `--authority-dir` and both FDs. Check the original
   inodes, owner, modes 0600/0700 and actual EX flocks, executable,
   profile resolution and token, `workspaceRegistrationCheck`, UID/eUID,
   `loadInstalledSnajpagentNewAuthority`, package and paired qualification
   on entry and before success. The parent compares the same identities
   across calls. Only `create` runs `web.ReadSnajpagentInventory`, once
   under schema 1 with that admission, host layout and existing 8 s limit.
   Require `absent` including all five names. Only then create missing components of
   `userstate.WorkspaceDirectory(stateRoot, "portal", workspace)` as the
   owner, mode 0700, syncing each parent. Reject unsafe paths or a
   nonprivate leaf without repair. Recheck admission before creation.
4. Call `inputdelivery.ProvisionManaged` once with the **user** state
   root and exact `ManagedProvisionScope{WorkspaceName, Workspace}`.
   Borrow exclusion in `Gate` through checked close, including cancellation
   cleanup. Repeated `ManagedFirstUse` calls check the same live attempt,
   scope and initial evidence in memory. No rescans, token consumption,
   external I/O or lock acquisition in SQL. The API syncs the v1 store
   and no-replace `portal/<workspace-key>/snajpagent-delivery.json`
   (name, root, store version), syncs its directory and reopens the pair.
5. After durably recording successful creation and close, the parent
   selects the prepared NixOS `environment.etc` generation with both FDs
   closed in the activation child. Verify the system and actual root-owned
   0444 `/etc/dev-workspaces/snajpagent-new.json`. Change only schema to 3
   and add `gateway_turns="read"`. Run `verify-read` under the same locks
   with that exact declaration and recorded success. Open and close with
   `OpenProvisionedManaged` only. Schema 3 deliberately holds inventory.
   Join children and recheck locks and drain before releasing EX. Prove
   cold read before a separate drained write selection.

On interruption keep the mask and launch exclusions. Failed sync or
uncertain creation acknowledgement holds even a readable pair for
separate durability recovery. Never recreate, delete, fill in a half or
revert to legacy service. With recorded durable creation success repeat
the drain, take both locks, reconcile to paired read and verify only.
After reboot establish fresh runtime lock identities. A site must pin
the boot selection separately from guest `switch-to-configuration test`.

**Offline guest release.** Keep the driver in the two
`nix/tests/snajpagent-registered-https.{nix,py}` files at `08bc8243`.
Add a default-false `offlineProvision` case ending at verified storage.
Only First New needs `originalLeadProof`, its extra fixture paths and the
`snajpagent-first-protected-new.py` suffix. Leave that run intact. Supply
`qualifiedApp` and `hostModule` from `ebe13606` with the single `2bf6cd76` producer delta
above their common `fa37e567` base. Keep `teamConfig = null`, the locked
`438dea11` composer, and one canonical Linux native for the New and turns
probes. Set `snajpagentManagedNewRevision` and `snajpagentGatewayTurnsRevision`
to the same reviewed locked input. Check the exact native link and the
gateway-turns marker beside managed New. Keep the terminal marker check
on the attach path. First New pins
`56f75aa8` / `16605a93` / `662375a6` and its host
module only emits schemas 1 and 2. The producer's stock `a7c2d628`
input and the standalone `c5197ef7` probe supply no built paired app.

* From fresh boot forbid restored state. Check absence of the fixture
  root, registry and prior private workspace state **before** the
  foundation's mkdir, profile selection and sole register. Retain the
  schema 1 HTTPS check and `cutover_guard_controls`. Enter `cutover`'s
  no-lead branch directly. Keep `empty_first_state`, zero native units
  and no earlier launch. Ordinary retained tracking has the separate
  `TestSnajpagentInventoryEmptyAndOrdinary` control.
* Replace the `3 - new_schema` shortcut for this case with explicit
  source and target. Use one `gateway-turns-read` specialisation setting
  `new.gatewayTurns = "read"` with `gatewayTextV1 = false`. Take both
  expected objects from the evaluated `environment.etc` entries. Compare
  each installed declaration and resolved system to its expected value.
  Supply the expected object on stdin. Extend `fixed_names` with the
  profile link's raw target and nanosecond ctime/mtime to match Ruby's
  seven-field identity. Check it, the resolved app, registry, helper,
  native link and both lock names at each boundary. Only the NixOS
  generation changes. `workspace-host` registration and profile activation
  consult retained inventory, which holds after creation and under
  matching schema 3. Never invoke either to change the declaration.
* Use one fixed slot per fresh registration in the test driver's
  `machine.out_dir`, outside the VM. Bind the attempt to this boot,
  original registration, UID, roots, profile generation, app and both
  declarations. Record consumption once with exclusive creation, file and
  directory sync before dispatch. Refuse a second attempt even with a
  new ID. Inside the existing single `machine.succeed(guest_checks(...))`
  keep 8 and 9 open. For each synchronous `OWNER` command redirect
  `4<&8 5<&9 8<&- 9<&-` on that command only. Pass the FD variable and
  finite stdin through to the profile wrapper. Check the parent's
  `fdinfo` EX locks and independent shared contention around both calls
  and activation. Splitting the shell across driver commands drops custody.
* A zero exit from the actual create child is the checked-close result.
  After the guards pass, signal that exact attempt by atomic file rename
  in the driver's existing `machine.shared_dir` (guest `/tmp/shared`).
  One bounded host waiter compares it, separately syncs the matching
  created record and its directory, then atomically returns that attempt
  ID in the fresh exchange directory. Bound both waits and join the
  waiter on every exit. It makes no machine calls. Missing, stale or
  partial acknowledgement stops the
  shell before activation. Recheck guards after the wait. Keep the existing
  FD-free `switch-to-configuration test`, then run only `verify-read`.
  Require unchanged provision record and database identities across verify.
* Extend `close_starts` guards to exclude provider and maintenance instances
  and jobs, pin the Codex app-server unit and socket, and verify the keeper
  via `pkgs.tmux` with `-S` on `RUNTIME/fixture/tmux.sock`. Retain `activation_condition`,
  `prove_skipped_starts`, alias/link snapshots and the failure drain.
  On storage-only success stop before restoring the portal alias and
  reopening writers or nginx. Assert the mask, holds and zero effects,
  then end this disposable VM. Only the corrected Web and cold join may
  continue after EX release through the existing fresh portal proof,
  exact drop-in removal, prior active triggers/coordinator and nginx last.
  Never start every worker. CLI attach needs its own qualified join.

**Quick proof before a guest.** Exercise the actual generated parent
commands on disposable locks with a recording child and activation stub.
First show that separate shells lose exclusion. Require one create, a
durable matching acknowledgement before activation, no inherited locks
in activation, one verify and both locks retained to the final guard.
Force same-target profile replacement, crossed authority, second attempt,
child failure, lost acknowledgement and failed switch or verify. Assert
the last permitted step, no automatic retry and no reopening. Reuse
the offline driver render, declaration projection, Python compile, ty
and Ruff checks for both cases. The strict child has separate Ruby
dispatch and Go store evidence. A reviewed same-output package build and
fresh VM must still prove the real wrapper, inherited FDs, manager reload
and both successful exits. None of this requires the held Web join.

**Cold admission, implementer1.** Keep `ddd31681`'s locked comparison
in `web/server.go:NewContext` even on nil or failed preliminary composition.
Within 15 s hold startup transition SH then creation writer EX or observer
SH before recovery or listening. The remaining command work can start
uncalled on `994abb13` in `cmd/workspace-portal/snajpagent_new_linux{,_test}.go`.
Use `prepareSnajpagentCold`'s paired decision. Keep its preliminary refusal
and the final refusal in `decision.check` until the private Web assembly
above is complete. Change only those two success exits in the joined
candidate. Keep `composeSnajpagentNew` and command inventory closed to
schema 3. Reject an incomplete Web composition before loading any records.

* With true absence, valid unrelated scope or schema 1/2, require only
  the fixed negative delivery check. Reuse `inspectManagedDelivery`
  with verified parents for both namespaces and a stable absence check.
  Any one of the record, database, WAL, SHM or rollback journal holds.
  No full inventory, SQL, native package or Web audience requirement for
  ordinary Codex-only startup. Preserve existing legacy selection and
  optional native behavior on a clean result.
* For matching schema 3 reuse the host paths, gateway and workspace-keyed
  auth directory construction. Freeze `GatewayTurns` as read or write in
  the service and its compared shape. Keep `GatewayTextV1` false and
  enrollment unset. `main.go` already selects `workspaceHistoryRegistrationCheck`
  with `CheckHistoryPair` and enables internal creation parsing for a
  nonnil service. Require this audience for serve in both modes. No
  fallback to ordinary registration on a missing or failed Web check.
* Bind `CheckAuthority` and Web's `CheckHistoryPair` to the same decision.
  Reload once per check, compare the whole declaration including mode and
  reuse paired qualification against the original native path. Preserve
  current UID/eUID, registration, profile, app, lock and cancellation
  checks under each caller's own guards. Never capture the startup FD.
  Keep the single cold store open and checked close between full rechecks
  even at zero rows. No store open in the permission callbacks.
* Independently on `bc5732b0` in the command's
  `snajpagent_{new,attach}_linux{,_test}.go`, share the frozen check
  from `composePaired`. CLI needs only the host root and helper, mode
  and `CheckAuthority` using attach's explicitly supplied registration.
  Only Web binds its required audience and adds `CheckHistoryPair`.
  A missing audience never selects CLI. Keep both cold refusals.
* Keep `runSnajpagentAttach`'s 30 s admission under inherited FD 4 and
  runtime SH before `LoadRetained`, terminal marker and launcher checks.
  After `OpenSnajpagentReadyLead` verifies any supplied commitment against
  the initial issuance, require nonempty `Worker.ManagedNewV1` whenever
  `GatewayTurns` is set. No second read or hash. At the existing attach
  fixture seam prove handoff in both modes and reject coherent legacy
  custody with zero launches and both locks released. Keep schema 1/2
  success with empty commitment. Real paired success waits for the join.

Keep `b1ada8d1`'s unconditional synchronous Gate. Send already calls
`OpenProvisionedManaged` even on cold lookup. As in New and cold admission,
borrow the held transition through checked `Close(context.WithoutCancel(ctx))`.
Keep authorization outside ownership transfer and cleanup. Recheck before
use and effects. No relock or native work in SQL. Missing, partial, unsafe
or foreign evidence holds without repair. A startup open grants no action.

Implementer1's [passive inventory](#retained-native-inventory-for-package-transition-and-unregister)
in `web/snajpagent_inventory_linux.go` holds on any of the five names
independently, even with no database directory. No SQL or row scan there.
Implementer3 holds a matching schema 3 in the command's
`snajpagent_inventory_linux.go` even if the passive answer would be
absent. Do the offline absence check before selecting it.

Extend the focused command and Web normal/race fixtures
`TestSnajpagentColdDecisionChecksProvisionedPairBeforeHold`,
`TestSnajpagentColdAdmissionRunsUnderBothStartupGuards` and
`TestSnajpagentAttachColdAdmissionPrecedesRetainedState`. First prove the
uncalled service and drift refusals, then the joined positive paths with
a real temporary pair. Keep `TestInstalledSnajpagentGatewayTurnsHold`
for the legacy constructor and inventory. Change mode, native target or
audience across a wait, cancel after open and offer an uncommitted old
lead. Require no leaked handles, partial service or transfer on loss.

**After EX release.** Keep the same qualified profile and its closure
rooted for the life of this state. Use the registered user unit through
`profile/bin/workspace-host run-portal` and the matching `dev-session`
and helpers. Check effective instance links and overrides, restart and
automation paths. The trusted operator excludes historical store commands,
unselected candidates including `--from-candidate`, stale queued workers
and direct profile or registry replacement. A superseded host cannot be
made safe by a check in its successor. Preserve current and prospective
registration, switch, prepared and selected activation, maintenance,
reconciliation and unregister inventory holds, even on an empty store.
No rollback, preservation exception or relaxation of lifecycle holds.

In the disposable guest prove the known launch set and same-profile cold
restart. In existing Ruby transition fixtures require refusal before
selection, quiescence or registry mutation on the record alone. Separately
exercise the actual schema-2 predecessor refusing
schema 3 for managed work and the paired binary refusing legacy or missing
declarations with each retained path alone. Test wrong registration,
generation change while waiting, writer and observer starts, busy store,
orphan or lost state and attach with no audience. Count zero recovery,
listener opens or launches on cold denial. Assert no recreation, constant
path counts with unrelated rows and zero new idle/background work.
That guest cannot establish site launch control. Keep activation closed
without the [ordered withdrawal](#managed-startup-and-first-input) procedure
and evidence covering every supported launch and rollback route.

Use disposable two-process `inputdelivery` tests for same-key races,
forced collisions across kinds and owners, hyphen-only key changes,
unbound assignment, stale CAS, lost commit acknowledgement,
crash around each issue, Pending then EOF, retired reuse and cold reopen.
Require one winner, unchanged Pi bytes, no replay and no persisted grant.
Normal claims use indexed point reads and one short transaction. No
history scan. Test orphan WAL and predecessor refusal before activation.

### Native pause of goal continuation for Stop

**Ready for lead allocation to implementer0.** Add one optional SV/1 operation,
`pause_active_goals`, to the native worker. It pauses the active goals observed
on one exact owner and turn, including an observed idle owner. The caller can
then use the existing `cancel_turn` on the original turn. This package can ship
on the native feature branch independently of portal types, policy and budgeting.

**What exists.** The combined native head is
`9a88bb9babba15f2af9715e324c8f60e9f860a41`. Its journal reducer and checkpoints
retain goals by ID, including old scalar goals restored as a one-entry directory.
The directory holds wording, status, lock, blocker/wait, lineage and goal turns.
Set/rewrite creates a new ID with a link to the replaced entry. Clear/cancel
retains a terminal entry. The existing `revision` starts at 1 on creation or
replacement and increments on `goal_reworded`. Pause, resume and lock changes
can all leave it equal. A pause/resume round trip defeats a comparison of both
wording revision and current status. [Native reducer](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/store.c#L1643)

The terminal lists and changes goals through `/goal` and `/state goal`. Model
requests receive the directory and have `create_goal` and `update_goal`.
SV/1 has goal/state command dispatch, reports and a completion watermark.
Its passive state carries
a journal boundary and current turn ID. It lacks a typed goal read or
revision-checked goal mutation. Operator `/goal pause` also pauses blocked
goals. The internal `snag_app_goal_pause` iterates active IDs only, appending
one `goal_paused` per ID. An interruption between appends can leave a committed
prefix. Existing exact cancellation refuses while any goal is active. Its
committed receipt witnesses `turn_cancel_requested`. Interruption has its own
`turn_interrupted` event carrying the turn ID. [Goal controller](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/src/app_lifecycle.c#L375) · [Exact cancellation and regression](https://github.com/vpsfreecz/snajpagent/blob/9a88bb9babba15f2af9715e324c8f60e9f860a41/tests/test_session_view.py#L847)

**Native interface and recovery**

1. Advertise the operation only on a supporting owner. Include active goal count
   and an owner-scoped goal-set revision in the existing passive state, alongside
   its turn and journal boundary. No objective text is needed for Stop. Seed
   the revision from the restored journal boundary when starting the owner and
   advance it to the admitted sequence on every goal lifecycle change, including
   terminal, model and policy paths, even if subsequent rendering fails.
   Ordinary response traffic need not invalidate it. Bind the revision to both
   native session ID and live instance. This requires no new journal format.
2. The request names that session, instance, expected revision, expected turn ID
   (explicit null for idle), bound controller generation and fresh native request
   ID. Before the first effect, compare the target and revision on the engine
   that owns the directory. Enforce the existing lease at each append and
   preserve engine serialization across the active set. Stale observation,
   foreign owner, unbound observer or stale controller gives zero effects before
   admission. Pause exactly the active IDs with existing user-reason events.
   Preserve blocked waits, locks, terminal history, current turn, ordinary queue
   and drafts. An exact empty set yields a confirmed no-op. Return the resulting
   revision and active count observed at that boundary.
3. Use the existing same-owner receipt lookup. Bind the operation kind and
   original expectation to the ID. An exact duplicate returns its saved
   disposition. Reject conflicting reuse. Distinguish no-op, fully paused,
   confirmed prefix and uncertain write. Report count and committed journal
   boundary where known. A committed first row cannot finish a multi-goal
   request. Never undo a committed pause or replay the remainder. After lost
   reply, inspect the original receipt. A replacement owner can replay journal
   state but cannot attribute the original request by matching state or a
   reused generation. Preserve unknown and require a fresh authorized action.
4. Prove composition with a *separate* request ID for `cancel_turn` and its
   existing active-goal and exact-turn checks. A newly active goal or replacement
   turn must survive a stale cancel. Observe the terminal event for the exact
   turn, or positively establish idle. Distinguish natural completion. Freshly
   reconcile continuation and turn state and preserve each error independently.
   An observed active goal, partial pause, missing terminal proof or failed
   reconciliation leaves Stop incomplete.

**Ownership and checks.** One native implementer owns the SV/1 parser, feature
and receipt in `src/session_view.{c,h}`, the view state and controller action
in `src/ui.{c,h}` and `src/term.h`, and the engine admission, pause and
publication in `src/app.c`, `src/app_lifecycle.c` and their internal header.
Use the native worker's own checkout, index window and disposable fixtures.
Update `design/session-view.md` and the affected native reference with the wire
change. Quick checks on the VM-enabled build cover the existing exact-turn and
active-goal tests in `tests/test_session_view.py` and the new operation with a
held fake response. Exercise two active IDs plus a blocked wait, idle/no goals,
stale turn, pause/resume at equal wording revision, controller detach and
same-ID replay/conflict. Check append order, target IDs and untouched queue.
Include a lost reply, partial append, cold owner replacement and refusal of
a source receipt against a different session with copied goal IDs. After
final review run the repository fixture suite (`make check`). Record exact head,
commands, receipt dispositions and journal sequences through pause, intent and
terminal outcome. Check older clients and retained journals. A predecessor
reading those journals lacks the advertised operation.

**Dependencies for full parity.** The published
`refs/heads/2026-12-10-codex-goals-support` resolved to dev-workspace
`aa67b53470fe1cbabbd2c2fa9fa30b920d39abd2` and codex-web
`31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5`. The former pins the latter in
its flake and Go module. Its singleton GoalRead/GoalWrite uses an intent/draft
guard. Stop attempts pause, best-effort interruption and a fresh goal read,
retaining errors from each step. Shared multi-goal reads and per-ID mutations,
redaction, portal execution holds and exact outcome reconciliation await the
accepted composed baseline. Keep the existing shared interfaces and capability
gates during this native package. [Published goal interfaces](https://github.com/aither64/codex-web/blob/31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5/conversation/backend/goal.go) · [Stop implementation](https://github.com/aither64/codex-web/blob/31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5/codex/goal.go)

- **Budget and usage.** Native goal turns count all active goals represented
  in a goal turn. A turn count or process token meter cannot supply per-goal
  charged tokens or active time. Codex charges uncached input plus output on
  the lead thread and allows a charged wrap-up after `budgetLimited`. Its
  fixture sets 32 tokens, crosses at 40 and finishes at 42 without another
  automatic turn. Native parity needs durable attribution across multiple
  simultaneous goals, replacements, provider switches and replay, elapsed
  accounting, configured/default and explicit budgets, and enforced limited
  states with explicit user resumption subject to remaining limits. Apply
  the [lead accounting decision](#managed-goal-authority-continuation-and-accounting)
  to all goals participating at turn start. Gate these controls separately.
  [Budget fixture](https://github.com/aither64/dev-workspace/blob/aa67b53470fe1cbabbd2c2fa9fa30b920d39abd2/portal/internal/workspacecodex/goal_budget_native_test.go)
- **Policy and Fork.** The accepted creation choice and exact original
  root/current lead need an idle, positively acknowledged effective policy.
  An omitted creation choice stays off on retry. Pending or uncertain consent
  fences new work while Stop and passive reads remain available. Native command, model-tool and
  continuation paths need to honor the same authority, including explicit
  operator control, opt-out and no automatic resume. Native `update_goal`
  currently allows the model to resume a paused or blocked goal. Follow the published
  extend/revise and completed-successor rules, preserving existing accounting
  on amendment. On fork, bind a fresh destination identity and keep admissions
  closed while copying. Verify copied goals are inactive before *any* automatic
  scheduling, initial input or readiness. Retain the same child on recovery,
  preserve source history and install the child's own policy. A source
  instance, revision, receipt or policy grant cannot authorize a child pause
  or resume. Managed Fork depends on that launch-time fence. Portal Stop depends
  on exact pause, interruption evidence and the portal's ordinary admission and
  retry suppression, including reconciliation while the policy is pending.
  [Published owner policy](https://github.com/aither64/dev-workspace/blob/aa67b53470fe1cbabbd2c2fa9fa30b920d39abd2/docs/automatic-goals.md)

### Portal Stop for one admitted native conversation

**Installed caller, 1.** In `cmd/workspace-portal` let Web
`composePaired` bind separate Stop (write) and saved Stop recovery
(read or write) checks on `SnajpagentNewServices`. Reuse the frozen
declaration, selected app/native pair and registered HTTPS operator
audience. CLI, legacy, missing checks and drift confer neither right.
The same ceiling applies to the existing action menus. Check each
operation separately against its owner’s evidence — the authorized
settings menu, goal metadata vs text vs edit and effective policy,
or Team configuration, roster and destination grants. Resources use
passive access to the exact owned cgroup. Keep unsupported actions off.

* Route scoped `interrupt` through the protected dispatcher and resolver.
  Reuse Direct's bounded body and publication, Verify, MutationLock and
  Release. Bind the reopened Ready target and receipt to the current
  audience. Borrow transition SH, the protected opener’s runtime SH,
  Team SH and destination EX once through publication. Close the one
  admitted store under exclusion. Under one 15 s deadline check the
  original grant pointer, read lifetime and separately cancellable action
  or recovery lifetime through final publication. Action loss alone keeps
  read evidence. On authenticated session re-entry recover an incomplete
  slot once under those guards by its exact target and operation ID.
  Keep Work and paging free of reconciliation.
* Use the attested invocation and cgroup, committed gateway mode and
  qualified `Restart=no` unit. Require every enabled dispatcher to honor
  the hold. Bind helper qualification to the exact selected native link.
  In the existing gateway package proof use `VerifyChain(W,W)` once
  on its pinned idle fixture to cover the Stop helper in that output.
  Reuse the mounted composer’s Stop and `stopOutcomeMessage` for current
  activity or active goals, independent of Send, its frontier and paging.
  Cover withdrawal at issue and publication and recovery with writes off.

**Mounted Stop during a held newest page.** Ready for lead allocation.
On `444ea730` and `14e61cc6` a settled Send starts independent Activity
and transcript reads. With the protected composer enabled, the newest
page's generic 404 clears both, aborting Activity or erasing an admitted
Stop. The [resumed A/B run](registered-installed-6994d7bb.md#reviewed-receipt-and-settings-catalog-batch)
on `444ea730` shows A's thread 404, router cancellation and A's Activity
hold in that order (lines 26648–51). There is no request join proving
the cause. An offer lost only after successful browser validation would
have reached the click checkpoint.

* **0, portal.** In `portal/internal/web/static/app.js` separate history
  clearing from Activity invalidation on a generic newest 404 within the
  same visible, active conversation. Keep the pending read or its current
  result through either ordering. The shared `readTranscriptPage` can
  lose that status in the local legacy refusal. Use its existing
  `onPageFallback` if needed to preserve the error locally. Keep rows,
  Direct selection, Plan and queue display cleared and the connection
  notice and same-scope retry intact. Activity alone supplies Stop and
  any independently granted Queue or Steer selectors. Never restore a
  consumed offer or infer one from history, Send or controller status.
  Keep explicit consumption, failed or superseded Activity, missing
  offers, access loss, changed evidence, offline, scope change, section
  exit, suspension and `conversation_scope_retired` fences. Late replies
  cannot cross them. Keep one exact scoped click, fresh server admission,
  original-operation recovery and all deadlines. No extra reads, replay,
  legacy fetch, server, wire, native or persisted change. Use the normal
  portal asset version update with its references and tests.
* **Quick discriminator.** In the existing mounted protected composer
  case (`TestProtectedComposerBrowser`, `paging_browser_live_test.cjs`)
  or the mounted `browser_contract_test.cjs` case, exercise the shipped
  sync and page reader after a settled Send with controlled replies.
  Prove the old failure, then both orders of held newest and working
  Activity. Check cleared history and Direct, one current enabled Stop,
  one click and one `POST interrupt {}` with the exact scope and selector.
  Cover retirement or suspension during the wait and failed or absent
  offers with zero issue. Run the changed Web case in the declared shell
  with its isolated provider catalog and browser enabled where required.
  Report head, ordering and request counts. Existing delayed-host and
  Stop admission tests cover the server separately.
* **3, private fixture.** In `snajpagent-first-protected-new.cjs` split
  the existing `installedStop` failure label across Send validation,
  Activity, count guard and click. Record only scoped status, offer
  presence, completion or cancellation and button availability on the
  existing traffic. Keep request seven held without a successful answer,
  zero refusals, working turn, exact click, Pause, Cancel, interrupted
  terminal, FinalIdle, peer invariance and both Resources samples.
  The 38 s browser action ended inside the 45 s gate. Refusals were
  sampled after release. B reads Activity separately via `page.request`
  while its Communication stream waits for the member's exact report.
  Preserve its own 115 s gate inside native 120 s idle and the original
  traffic and release checks. No stream or timer change is justified.

After review, use one registered A/B flow with the corrected qualified
app and matching observer. Only that flow retains the same two owners,
prior Send and File claims, cutover, gateway sequence and later custody.
The earlier passing prefix remains evidence on `444ea730` / `d92a1865`.
The shared browser behavior carries to `14e61cc6` / `2281f315`, with
separate installed identities. Keep native `a78fe113`.

**Installed Stop after the click, `52902b6f` / `0c3abb5b`.** Ready for
lead allocation of the local discriminator and private fixture correction.
The [A/B record](registered-installed-6994d7bb.md) shows a working offer,
one click and HTTP 503. On shared `2281f315` resolution and Verify failures
return 404. The bare hold leaves mutation Lock and Stop, including final
admission, open. A nearby Inspect began 14.77 s before the error. Thread
reads also ran Inspect. Neither attribution nor deadline expiry is proved.
The grant follows withdrawal and cancellation. The 45 s synthetic hold
began at request seven after the page read, under 33 s before the error.
The snapshot counts New records and samples refusals after release.
It establishes no Stop stage.

* **0, local first.** In `portal/internal/web/snajpagent_stop_linux_test.go`
  reuse the protected Activity/Stop resolver, granted selector, provisioned
  store and borrowed locks through Verify, Lock, Stop and return. Reuse
  the active join fixture's host, scripted peers, journal and idle pin.
  Its standalone `f.run` takes its own locks and misses Web custody. Wrap
  and delegate the real `lead.admit` with the original context and errors.
  Count a single fresh solo `openLead` first. The outer `reopenAdmitted`
  passes `c.read` into three receipt checks. Each `op.readAdmission`
  calls `op.recheck` (another full reopen) then `lead.admit`. That gives
  four custody reads and twelve leaf admissions per successful open.
  Separate these costs from action checks, four delayed host Inspects,
  supervisor/worker exchanges, native frames and evidence children.
  Report the head, counts, first failing cut, remaining parent time and
  saved stages. A controlled delay demonstrates sensitivity only.
* **Conditional portal scope for 0 on lead release.** If the borrowed
  path demonstrates the multiplier, remove only the nested custody
  opens in `snajpagent_stop_linux.go`. Use the outer full comparison
  with current grant, context, lock, profile, registration, maintenance,
  lifecycle, receipt and deletion epoch checks at its inner admissions.
  Keep retirement and authority withdrawal on the same failures. Keep
  full custody at each live join and decisive post-wait read, both
  action checks around qualification, independent recovery permission,
  both cancel-target checks, withdrawal latching and final publication.
  No cached permission, recursive publication lock or wider deadlines.
  Keep the 15 s parent, host refreshes and native caps below. If still
  insufficient, report the measured remaining cost before expanding.
  Repeat the focused normal and race Stop cases below. Require one
  original Pause and Cancel, including Noop for a zero goal set, exact
  interrupted terminal and pinned FinalIdle. Cover cancellation, custody
  drift, grant loss after sync and at publication, and lost reply with
  only original-ID lookup. An issued marker alone never permits resend.
* **3, private A/B.** In `snajpagent-first-protected-new.cjs` require
  exactly **202** for complete Stop (`conversation/goal.go`, shared
  `2281f315`). The old 200 expectation would reject success. Keep 503
  failing. Check request scope and selector equality even on failure.
  Retain elapsed POST time, equality flags, generic error versus
  `stop_incomplete` and stage booleans only. In the corresponding
  `.py` case, on failure before `release-stop` sample once from the same
  private Stop slot used for success. Distinguish absent, unavailable
  and exact owner match. Report only matched stage enums, receipt,
  terminal and FinalIdle presence. Preserve the first failure and
  unconditional release. No raw identifiers, response text, new traffic
  or retry. Keep all existing success, peer and count assertions in the
  next allocated A/B. B's separate Activity read and held Communication
  keep their existing clocks. This run never reached Team.

**Installed Stop after Pause on `a233d82f`.** The
[short combined run](registered-installed-6994d7bb.md#serial-short-ab-and-c-on-a233d82f)
on `1acf2464` reached the scoped offer in 2.951 s and one matching
POST. HTTP 503 at 15.508 s withheld all stage details. Before stream
release the exact slot showed Pause resolved with a receipt, Cancel
unissued and no terminal or FinalIdle. A resolved refusal or partial
pause also blocks Cancel. Even after a complete pause, either target
check, chain proof, second controller or fresh admission can hold.
Five same-target Inspect intervals of 1.545–1.794 s overlap thread reads.
The trace cannot assign those calls to the POST or prove timeout.
The two refusals were counted after release. The next gateway predicate
expects Communication and can reject another request for any reason
that fails that predicate. There is no proof of a tool, retry or Team
action. The short case made no File request.

**Decision for lead allocation.** Use the existing shared 30 s ceiling
for one explicitly selected Web Stop. This replaces the 15 s parent
above and below for that POST only. On the exact source, 0's
[borrowed HTTP control](/tmp/sj-stop-after-pause.KlfFYdHE/pending-control.log)
with 1.7 s per Inspect, zero goals and Pending then Await on both
leases published 202 in 8.413 s. It used 481 receipt admissions, 37
supervisor and worker checks each, four host calls, six views, five
chain checks, one terminal read and one final pin and flush.
[Delaying the two Cancel target chains](/tmp/sj-stop-after-pause.KlfFYdHE/evidence-late.final.log)
by 4.4 s each with 12 ms per admission expired the second chain under
the second lease at 15.007 s with the same stored stages. The four
host delays and two chain delays alone need 15.6 s. Each chain can
fit its own limit. These are controlled costs. The guest chain and
admission times are unknown. The [native controls and worker
probe](/tmp/sj-stop-after-pause.KlfFYdHE/result.md) distinguish
cancellation during provider wait from the Web budget. Worker delay
also reproduced the hold but the scripted peer timed out waiting for
close. That case remains diagnostic only.

* **0, portal and coordinator.** In
  `portal/internal/web/snajpagent_stop_linux.go` bound the selected
  interrupt before resolver locks by the earlier of ingress and 30 s.
  Keep that absolute deadline through Verify, Lock, action, publication
  and flush. In `portal/internal/snajpruntime/stop/stop_linux.go`
  let `StartSelected` and `ReconcileSelected` use that same budget
  with a hard 30 s maximum. No reset after resolution or Pause.
  Keep 15 s for unselected and standalone Stop and Reconcile, 200 ms
  lock waits, 5 s Verify and write caps, 1 s native Observe after
  admission, existing exchange limits and 6 s evidence including 5 s
  native. Earlier cancellation, grant loss and shutdown still win.
  Only an explicit selected request can hold the destination longer.
  No new work per request, idle work, polling or shared handler change.
* Keep all admission checks including the four host proofs, current
  supervisor, worker, mode, custody, authority and peer after waits.
  Keep suppression and the two separate controller acquisitions.
  Native `a78fe113` queues both controls before owner admission. A
  bound connection has no 15 s handshake expiry. Await once only on
  its own Pending reply with current permission. Close the Pause lease.
  Require a proved full pause or exact zero-goal Noop. Reprove the
  original turn, revision, zero goals and chain before and under the
  Cancel lease. Keep the durable issue sync and fresh pre-write checks,
  even on an authorized unissued continuation. Preserve refusal,
  contention and uncertainty. Issued stages permit only exact lookup
  after loss. No resend, successor control, forced detach or idle loop.
  Keep exact interrupted terminal, pinned FinalIdle and final authority.
* **0, caller and proof.** In `static/app.js` give only the mounted
  protected interrupt 35 s through JSON, retaining the 5 s delivery
  margin, abort and supersession. Use the normal app cache revision
  and asset controls. Old pages can still abort at 20 s. Recovery
  stays with the original operation. No schema, protocol, native,
  shared client, Activity, Queue or Team change. In adjacent Web and
  coordinator tests prove deadline propagation and earlier cancellation,
  both matching Awaits, no extra frames or host calls, refusal, CLI
  contention, drift, post-sync and publication withdrawal and lost
  reply. Run focused normal and race Stop cases in the declared shell.
  Repeat the matched delayed HTTP control through 202 and bounded
  flush, then under an earlier 15 s parent through hold without Cancel.
  Bound the delayed probe's scripted waits for issue and socket close
  by its own test guard where the ordinary 5 s fixture would cut off
  the leased proof. Require clean peer exits and record stages, calls
  and remaining time.
  Use counts and deadline inheritance in routine tests. Exercise
  `checkPostSendStop` in `paging_browser_live_test.cjs` across the old
  client limit, cancellation and expiry with at most one scoped click.
* **3, private fixture on lead release.** In the existing `stop-stages`
  helper in `nix/tests/snajpagent-first-protected-new-guest.py`, use the
  same one failure-only read of the matched original slot before release.
  Add only allowlisted receipt status and problem codes for both stages,
  `Reconcile` and `Conflict` from `stop/record_linux.go`. Map unexpected
  values to unavailable. Preserve the 5 s cap, first error and guaranteed
  release. Exercise the existing helper with Noop, refusal, controller
  loss and mismatched or malformed records. No new read, raw values,
  provider data or identifiers. A failed operation stays failed.
  In the matching `.cjs` give only `installedStop`'s POST waiter and
  `replyDeadline` one 40 s window armed before click. Keep the page
  default, earlier offer and count guards and 3600 s VM guard. The
  separate 45 s held response starts at provider acceptance. Keep it
  unanswered through cancellation, release in the existing finally
  and require zero refusals. Preserve the existing failure if it ends
  early. Use the existing helper and rendered controls before one
  allocated short Stop on a fresh pair with corrected app and observer.
  Require three real Responses, exact scoped offer and one POST, 202,
  original receipts, interruption, idle, both Resources and unchanged
  peer. C and the fresh cohort remain independent on their own inputs.

**Short installed verification on `ca0ef3d2`.** Ready for lead allocation
to 3 independently of 0's Activity investigation. The
[registered run](registered-installed-6994d7bb.md#standalone-ab-on-the-qualified-ca0ef3d2-package)
on `017b260e` proves the original pair through withdrawal, File, worker
read, download and first Resources. Keep that evidence at its own inputs.
The next Send passed. The browser reported an aborted scoped Activity,
disabled Stop and no click. The exact slot was absent before release.
The early cancellation at guest 2308 preceded a thread 200. A later
Activity logged 200 in 2548 ms at 2326 (`ab.build.log:26730`). Neither
log proves delivery of the offer. This run never tested the POST.

* **3, private fixture only.** Reuse `paired_turns` in
  `nix/tests/snajpagent-first-protected-new.py`, its `-guest.py` gateway
  and `.cjs` actions. Preserve the full selection. For a short selection
  keep the same app, observer, native, managed catalog,
  `installedContinuation`, registered HTTPS, empty-state provisioning
  and guarded initial → read → write. That write specialization inherits
  Team authority. Only the File case needs the extra attachment grants.
  Use the original A and B questions in two fresh `paired-create` calls.
  Prove each Ready, original custody, distinct identities, idle
  `same()` cut, journal digest and empty delivery claims. No restored
  VM, carried state, substitute receipt or change to cutover guards.
* Prefer one short combined run when Activity is ready. Reuse the
  scratch mounts and Resources measurements around A's real Send and
  Stop, exact B invariance, registration and provisioned pair checks.
  Then run `installed_cohort(A, B, plan)` intact through Delete, including
  A's `stopIdle` at B's cold read. Select the exact response sequence up
  front. Two New, one held Stop turn and four cohort requests give seven
  real Responses. Retain all prompt, model, tool, claim, zero-refusal,
  consent, revocation, writer, seal and rollback assertions.
* A failed Stop stays red. Release its stream in the existing finally,
  retain the exact diagnostic, end that guest and preserve the first
  failure. A may still be serving or retrying. It cannot safely supply
  B's Communication source and the shared gateway ledger. Prepare a
  separately selectable cohort case on a fresh pair for that failure
  or if Activity is still blocked. Run it independently at the next
  allocated slot. Compare A's proved original idle cut and journal at B
  cold. Expect six Responses. This covers B without claiming the
  post-Stop comparison. A Stop alone with its idle peer takes three
  Responses when B is already proved. Never reset counters or skip a
  failed phase in place. Preserve exact owner continuity within each case.
* Use the existing exact-helper and rendered-driver controls for each
  selected order, rejecting skipped, duplicate and crossed requests.
  Verify the embedded script size and input hashes. Keep the 3600 s
  guard per guest and all action and stream clocks. The observed 792 s
  to first New plus 135 s and 119 s for the two browser creates suggest
  roughly 18–20 minutes to the short tail, leaving about 40 minutes.
  The full run left 20m36s. Cohort duration remains unmeasured.
* **0, distinguish locally before a product change.** In
  `paging_browser_live_test.cjs` use `checkPostSendStop` with the real
  sync lane, concurrent held newest 404 and its retry. Track the scoped
  request from Send settlement through body consumption, signal reason,
  supersession, enabled button and exact click. The mounted reader in
  `static/app.js` starts its 3 s before transport. The server starts its
  3 s at snapshot resolution. Thread retries alone do not refresh
  Activity. Pair this with `TestProtectedStopActivityOffersStableScopedSelector`
  and delayed Inspect plus actual custody and publication. Separate
  transport delay from destination contention, failed admission, stalled
  native STATE and cancellation. Keep one Inspect, 200 ms lock waits,
  1 s native scope, controller reserve, final peer and grant, no polling
  or automatic action. If only transport clips a proved in-budget reply,
  scope a correction to the mounted lead Activity caller on lead release.
  Prove late, superseded, retired, failed and missing offers cannot act.
  No timer change from the guest log alone. B's separate scoped GET
  shares server admission and has no mounted browser deadline.

**Installed observations and Stop on `98c29f83`.** One Web package for
implementer0 on lead allocation. In `portal/internal/web` use
`snajpagent_{stop_activity,composer_queue,team_read,stop}_linux.go`
and adjacent tests. The scoped interrupt branch of
`snajpagent_history_linux.go` may carry the deadline. Keep the shared
handler, browser, Plan and write callers of the common opener, Settings,
coordinator, host helper, native protocol and stored records unchanged.
Both disposable KVM guests showed installed Inspect taking over one
second. Ten serial calls at the shortest completed C Save interval
(1.547 s) alone exceed the Stop budget. These are helper timings,
without per-request attribution or a production latency estimate.

* **Snapshots.** Bound lead Activity and Queue GET to 3 s each from
  resolution through publication, matching the browser. Keep selected
  member Activity inside the existing 8 s Team request. Earlier deadlines
  and cancellation always win. Use one fresh host Inspect per requested
  sample. For the two GETs do this after read admission under transition,
  runtime and Team SH, before taking destination EX. Keep the 200 ms lock
  waits. Require EX for Queue and for any Activity offers, retain it
  through flush and allow plain Activity without it. After waiting,
  reopen and compare the same grant and custody, recheck operator where
  required and use `verifySnajpagentRunningOwner` on that observation.
  For a selected member run the complete `VerifyReadyMember` under the
  Team parent and recheck that scope. Never sample the whole roster.
* Start one shared **one-second native** window immediately before
  `ConnectView` for each sample. Include STATE, coherent bounded Queue
  pages or optional controller status (150 ms cap and 150 ms reserve)
  and the final peer and admission checks. Preserve publication guards,
  unavailable/unknown results and independent offer checks. No extra
  polling, per-page reset, cross-request reuse or helper under the
  publication mutex.
* **Explicit Web Stop.** Start the single 15 s parent before resolver
  locks and propagate its absolute deadline through run, coordinator and
  publication. Keep the shared Verify step local. Carry the exact Running
  `HostObservation` from `observeSnajpagentHistoryOwner` at resolution
  through the borrowed access into the call. Standalone admission obtains
  its own once under exclusion. Bind request, boot, invocation, cgroup
  and MainPID to the same qualified `Restart=no` owner. Discard on release,
  re-entry or any failed join. A stored Running receipt or group alone
  cannot supply it. At every existing live check reopen custody and repeat
  authenticated supervisor Ready and worker Inspect with
  `verifySnajpagentRunningOwner`. Keep mode, qualification, peer, writer,
  intent, grants and lifetime checks after waits. Start each Observe's
  one-second native window after that admission, before connecting.
* Only the host helper proves the unit is still active with no job. Refresh
  the identical Running observation at the existing **post-sync,
  pre-write** check of each newly issued Pause or Cancel, including an
  authorized selected continuation of an Unissued stage. Refresh once at
  the last publication admission. For idle use the second admit before
  `pin.observe` and final intent comparison. Otherwise use the sole admit.
  Reauthenticate and repeat decisive checks after each refresh. Keep both
  cancel-target checks. No extra subprocess for Await, lookup, evidence
  or intermediate admissions. Failure holds without fallback. Preserve
  issued IDs even on pre-frame loss, exact passive reconciliation and
  the existing read-only evidence rule after action loss. Never replay.

Extend the protected Activity and Queue HTTP, selected-member and Stop
fixtures. Delay actual Inspect beyond one second (e.g. 1.3 s) through
successful reads and active Stop. Count subprocess calls separately from
worker exchanges. Cover destination availability during snapshot Inspect,
earlier cancellation, stalled native STATE, unit or worker drift, grant
loss during waits, post-sync refusal, idle drift and lost reply with
original lookup only. Assert ordering and counts without timing thresholds.
Run focused normal and race `go -C portal test -mod=readonly ./internal/web`
in the declared shell with `-run 'Test(ProtectedStop|ProtectedComposerQueue|SnajpagentStop|.*MemberActivity)'`.
Report exact head, counts and outcomes. Use the existing installed
Activity and Stop exercise when next allocated.

**Private caller first.** On Go `135a9def` and native `16605a93` the
[disposable proof](state.md#stop-inventory-and-installed-dispatch) verified
the active chain at 17, lost the cancel reply at 18 and reconciled the
interruption at 20. It supplied the active pin, grant and exclusion.
The cold read used a new store handle in the same process. First replace
the [active pin](#private-native-proof-of-a-turns-end), then join the
original Ready lead below. Neither step registers a shared action.

**Shared entry and authority.** The existing composer sends an empty-object
`POST /conversations/{id}/interrupt`. The shared handler checks origin, resolves
and verifies the identity, takes its mutation lock, checks
`Capabilities.Interrupt`, and calls `Operations.Stop` when supplied. Expose that
pair together for an admitted native lead. Reuse its pending feedback, 202
completion and 503 `stop_incomplete` with sanitized pause, interrupt and
reconcile errors. Omit the optional singleton `Goal`. Counts suffice for this
operation and confer no right to read wording or history. Keep plain Interrupt
unavailable as a fallback on a managed target. [Shared dispatch](https://github.com/aither64/codex-web/blob/31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5/conversation/handler.go#L477) · [Stop result](https://github.com/aither64/codex-web/blob/31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5/conversation/goal.go#L228)

The portal owner admits the registered workspace, active session incarnation,
original root and current ready lead incarnation under existing transition,
runtime and conversation mutation exclusion. Recheck Stop permission, tracking,
retained binding and original `sessionlaunch.OpenLead` evidence under those
locks. Match the current host/supervisor invocation and live writer to the saved
native session and instance. Use the peer PID on the actual mutation connection,
boot, PID start, executable and writer lock, as in `ownerlaunch.ObserveState`.
Require the exact pause, turn-cancel, state, receipt and controller facilities.
An attached CLI permits observation. A busy controller defers mutation and an
expired generation loses its lease. A stopped, archived, forked or replacement
owner cannot receive this Stop. Apply the same exact scope checks while automatic
policy is pending. Safety Stop and passive reconciliation remain available under
their grants. They neither acknowledge policy nor admit new work. [Lead custody](https://github.com/aither64/dev-workspace/blob/def3eb407b7c323143fec0d80a2264bc22b85248/portal/internal/snajpruntime/sessionlaunch/README.md) · [Owner observation](https://github.com/aither64/dev-workspace/blob/def3eb407b7c323143fec0d80a2264bc22b85248/portal/internal/snajpruntime/ownerlaunch/readiness_linux.go#L37) · [Shared policy gate](https://github.com/aither64/dev-workspace/blob/978489a13a98f7d506e5288627c6f59f786283f9/portal/internal/web/goals.go#L24)

**Durable intent and competition for the turn.** The runtime owner serializes
Stop with Send, Resume, queue start, maintenance restoration, retry and fallback.
First establish the conversation's admission hold. Capture a capable owner
observation under exclusion and sync the private intent before the first native
effect. Retain the stable conversation reference, binding revision, exact
execution and owner identities, observed turn (explicit idle is valid), active
count, goal-set revision and journal boundary `(seq, end, sha256)`. Assign one
operation ID and distinct 32-hex native IDs for pause and cancel. Record an
unissued, issued or resolved stage for each with its typed evidence and errors.
Use one claimant and compare the expected record on every advance. Sync the
issue marker before sending and the result before advancing. Reuse the private
user-state namespace and atomic file/directory sync pattern. A New initial-input
receipt, maintenance suppression marker or whole-unit drain receipt lacks these
two dispatch claims. The synced open record itself fences conflicting portal
admissions after a crash. A failed intent write permits zero native effects.
Keep the record private to the conversation. [Creation persistence](https://github.com/aither64/dev-workspace/blob/def3eb407b7c323143fec0d80a2264bc22b85248/portal/internal/snajpruntime/sessionlaunch/continuation_linux.go) · [Maintenance Stop](https://github.com/aither64/dev-workspace/blob/978489a13a98f7d506e5288627c6f59f786283f9/portal/internal/web/maintenance_stop.go)

Suppress outstanding automatic retry, fallback and maintenance restart even
when the owner is idle or a native step fails. A prior Send with uncertain
admission stays held for original-attempt reconciliation. Leave drafts and
queue entries in custody. A later portal Send or Resume needs fresh ordinary
admission, settlement of conflicting effects and applicable policy permission.
It cannot inherit or replay the Stop. The landed Codex interrupt already
suppresses these application owners. The native adapter needs the equivalent
fence at every enabled dispatch path. A portal lock cannot exclude direct CLI
input or the native ready queue. Native can run armed user work after the old
turn closes. Preserve explicit CLI ownership, observe any successor and leave
it untouched. A complete result describes the final verified boundary. A
durable hold against autonomous dispatch requires the responsible scheduler
to enforce it across restart. [Workspace suppression](https://github.com/aither64/dev-workspace/blob/978489a13a98f7d506e5288627c6f59f786283f9/portal/internal/workspacecodex/turn_retry.go#L965) · [Native ready work](https://github.com/vpsfreecz/snajpagent/blob/2c3ce2674d2221792be08dc41b00a8e46156d830/src/app.c#L7807)

| Stage | Required evidence and disposition |
| --- | --- |
| Pause the captured set | Acquire the exact controller and issue `PauseActiveGoals` once for the saved owner, turn and revision. Accept `Noop` only for an observed zero set with unchanged revision. Accept `Committed` only when the paused count equals the original positive count and resulting active count is zero. Retain the receipt's own bound and resulting revision. `Partial` proves a nonempty durable prefix. `Unknown` can carry a verified prefix, including after a later append became uncertain. Preserve that count and bound. A bare lookup miss carries no evidence. Pending, partial, unknown, rejected or inconsistent results leave pause incomplete and cancel unissued. Keep blocked goals and committed pauses intact. |
| Cancel the captured turn | After full pause, recheck admission, same owner, pause revision, zero active goals and turn. For original idle, skip cancel. For the still-active original turn, issue the distinct `CancelTurn` once under its controller lease. Native checks exact active turn, active goals and already-cancelling state at append. Its committed receipt ties this ID to the sequence of `turn_cancel_requested`. The journal event contains the turn ID alone. Concurrent CLI interruption cannot be attributed to the portal from that event. A new turn or a changed goal revision holds the operation. |
| Prove the end and reconcile | Require a private native read of the original journal between verified, continuous bounds. Return only the named turn, terminal kind, sequence, and classified origin/reason where applicable. For portal interruption require its saved committed intent and a later same-turn `turn_interrupted` with `user/cancelled`. This proves admission followed by the outcome, without identifying a sole cause. If the original turn completes before cancel issuance, verified `turn_completed` or `turn_completed_silent` permits skipping cancel. Report natural completion as `Idle` after a fresh idle observation. A matching `turn_failed` or recovery/output interruption retains its own outcome and an incomplete interrupt stage. A response end, vanished socket, newer turn or idle sample cannot explain a previously active turn. |
| Return | Revalidate current authority and same owner at publication. Require a fresh idle observation with zero active goals and the verified pause revision on the same journal chain, at or beyond all claimed effects. Report the proved stages and retain each unresolved error independently. A later idle sample cannot clear an issued refusal, missing receipt or failed suppression. A successor, reactivated goal, missing bound or failed final read sets a reconciliation error even when the original turn's end is known. |

[Typed pause receipts](https://github.com/aither64/dev-workspace/blob/def3eb407b7c323143fec0d80a2264bc22b85248/portal/internal/snajpruntime/sessionview/goal_pause_linux.go) · [Typed cancel receipts](https://github.com/aither64/dev-workspace/blob/def3eb407b7c323143fec0d80a2264bc22b85248/portal/internal/snajpruntime/sessionview/turn_linux.go) · [Native cancel admission](https://github.com/vpsfreecz/snajpagent/blob/2c3ce2674d2221792be08dc41b00a8e46156d830/src/app.c#L4899) · [Native terminal events](https://github.com/vpsfreecz/snajpagent/blob/2c3ce2674d2221792be08dc41b00a8e46156d830/src/store.c#L3323)

Set `GoalPaused` on a proved full pause or no-op and reconcile it against the
fresh zero count. Set `Interrupted` only for the proved interruption above.
If natural completion wins after a proved cancel admission, record both facts
and report verified `Idle` with `Interrupted=false`. Carry any unresolved stage
error through the shared `Complete()` check. Bound all waits by the call
deadline and keep unresolved evidence available after the HTTP response.

**Loss and recovery.** Concurrent Stops join the open intent under the same
scope. After timeout or portal restart, read the saved stages. A positively
queued operation can use its matching `Await` on the original connection.
After loss, re-admit the same live owner and use only `LookupGoalPauseReceipt`
or `LookupTurnReceipt(TurnCancel)` for the issued ID and original expectation.
Retain an earlier verified prefix if a later read supplies less evidence.
An issued marker can outlive a crash immediately before the send. A miss,
malformed reply, loss of custody or controller error carrying `Unknown` leaves
that stage held. A retained typed refusal is a resolved refusal. Only an
unissued stage with valid predecessor proof, fresh authority and the original
target can advance. Owner death preserves saved receipts and independently
verified historical outcomes. An unresolved ingress receipt dies with the
instance. Matching journal state, a replacement controller generation and a
successor's idle state cannot recreate it. Preserve the hold for disposition
under fresh authority. The shared empty POST has no original-click ID or
expected turn. It targets the server's admission observation. Recover by the
retained intent ID. A delayed POST across a later Send cannot safely stand in
for a retry of the original click. Cross-admission browser retry would need a
caller guard before enabling such replay. Reconnect or refresh may reconcile
an existing intent but must never resubmit the empty POST automatically.
[Original-ID lookup](https://github.com/aither64/dev-workspace/blob/def3eb407b7c323143fec0d80a2264bc22b85248/portal/internal/snajpruntime/sessionview/submission_linux.go#L148)

**Private Web join, implementer3.** Use `portal/internal/web/snajpagent_stop_linux{,_test}.go`
after the pin and `135a9def`'s reciprocal writer are together. Reuse
`stop.Coordinator`, `stop.Store` and `stop.EvidenceReader` unchanged.
Inject explicit Stop, passive Stop recovery, helper qualification and
execution-hold checks. No installed opener, route or scheduler. Neither
New, Send nor the history grant supplies any of these rights.

* Borrow the caller's transition SH and exact admitted workspace store.
  Take existing slug runtime SH, Team operation SH and stable conversation
  EX in the `reciprocalStopLock` fixture's order. Keep them through
  return validation.
  `Coordinator.Lock` borrows that exact scope with only NativeID cleared.
  Under fresh read admission load the retained binding and
  `OpenSnajpagentReadyLead` with its compound input. Require one r3 Ready
  lead, `InputProved`, nonempty managed commitment, exact registration,
  profile, tracking, lifecycle and maintenance admission. Derive Target
  from both incarnations and the full original owner. Set `OriginalRoot`
  to its session ID and generation to its instance ID. Reject a changed
  expectation. Require the exact helper qualification before admitting
  new work. Wire [preflightSnajpagentStop](#one-durable-managed-delivery-record)
  for both IDs only on a missing Stop slot. Never run the empty-directory
  check against a retained intent or reacquire the destination locks.
* Reopen and compare that custody and verify the exact running invocation,
  supervisor, Ready worker and cgroup as in the installed observations above.
  Derive dotdir and executable as in `a531340e`. Rejoin after waits, at
  effect and on evidence return. For `Observe` use a fresh passive
  `ConnectView`, one `NextState` and that client's peer recheck. Require
  typed goal state, turn ID when active, observe, pause, cancel, receipts
  and control support. Preserve pending-policy safety Stop. Never import
  Send's idle, selection or zero-goal precondition.
* Require action and hold before intent publication, acquisition, each
  issue checkpoint and again in the lease **after sync, before writing**.
  For each stage own one attested `ConnectView` client and its actual
  `AcquireController` result through typed dispatch and any matching Await.
  Recheck that peer and grant around each exchange. Close on all exits.
  Keep both `cancelTarget` checks, including the one under the second
  lease. CLI contention leaves the stage unissued. No forced handoff.
  If action alone lapses after dispatch, retain exact evidence under
  fresh read, original custody and peer proof. Skip further Await or
  effects and withhold success. Loss before a frame after issuance still
  leaves it issued. Loss of read or custody supplies no new proof.
* Rebuild on restart from the same Ready evidence and private 16 KiB
  slot. Call `Reconcile` with the exact saved operation ID and target
  under passive permission. Use a fresh attested lookup client, no
  controller. Preserve the strongest prefix. Discard the coordinator's
  saved outcome on a target or operation-ID conflict. Recheck the read
  grant, hold and original owner before returning any result. For completion
  reload the matching intent under exclusion and require an ordinary
  `PinJournalWithState` at its exact `FinalIdle`, zero goals and proved
  pause revision through `RecheckState`. Withhold a stale result. No
  transfer of receipts or pins to a successor. Leave `FinalIdle` as
  historical evidence until proved again on each call.

**Before shared Stop.** Implementer3 first replaces the injected execution
hold for the paired New/direct lead in `web/snajpagent_stop_linux{,_test}.go`
on the caller above (`fd34ae71` plus `ab2ae103`). Keep the separate grants
and helper checks.

* The existing destination EX blocks competitors until publication.
  Recheck mode, registration, maintenance and lifecycle under the held
  locks. Permit absence only before first publication under the
  reciprocal preflight. After sync or confirmed reopen, the **Stop
  intent itself** holds execution. Bind target, operation and both IDs
  before acquisition. At subsequent hold checks use `LoadRetainedEntry`
  under those locks, at most two names to prove a sole slot and one
  16 KiB record. Compare immutable fields across
  checkpoints. Loss, extra entries, mismatch or uncertain sync hold.
  Keep fresh delivery's empty-directory gate even on completion in this
  unit. No new marker, SQL change or lock acquisition.
* New is already issued at Ready. Boot, reads and retained New/Send
  recovery cannot dispatch. There is no paired portal queue, Resume,
  retry worker, provider fallback or maintenance restore. The unit has
  `Restart=no`. Keep other modes closed until each dispatch owner honors
  the intent across restart. Leave Codex thread retry, fallback and
  `maintenance.SuppressActive` with their owners. Pending policy still
  permits safety Stop.
* Serialize with Send through input admission. A new pause, including
  no-op, needs its own exclusive generation. Native `admit_scoped_action`
  refuses an outstanding submission and `view_admission` fences detach
  through append. Once pause succeeds a prior conditional input either
  got in first or cannot append under its old generation. Prove this race before
  allowing independent fresh work. Hold while any conflicting effect
  remains possible. Preserve uncertain keys, claims, drafts and passive
  lookup. Only original lifecycle proof can retire a delivery.
* Native retry can run until cancellation takes effect. Gateway fallback
  is off in this pair. Exercise retry wait and native fallback refusal
  after cancellation. A saved incomplete Stop fences portal dispatch.
  It cannot promise native quiescence. Leave the CLI and armed user
  queue alone. Never cancel a successor. Owner loss holds. Keep exact
  unit and cgroup drain with `sessionlifecycle.Controller.Stop`. Its
  receipt cannot prove a turn outcome.

**Explicit continuation, separately.** Keep the slot in place. In
`snajpagent_delivery_claim_linux.go` admit only a new direct key past
one exact completed intent. Require confirmed storage, full coordinator
proof above with no conflict or unresolved stage, and the same live
owner. Reconcile incomplete evidence separately by original ID under
passive permission. Send never advances Stop.
Bind the completed operation ID (or absence) into the displayed Newest
MAC even for unchanged idle W. Require a fresh post-Stop selection,
the exact `FinalIdle` or a bounded `VerifyChain` from it to W, current
policy and all ordinary Send checks. Exclude both saved IDs. Never
wake a paused goal or relax another writer's guard.

**Independent native correction on `5416977d`.** An SV/1 editor cancels
a slow answer, reconnects to the same owner and submits a different
question only if the observed idle journal is still current. First extend
`tests/test_session_view.py`'s supporting standalone case on
`tests/snajpagent-transport` with the held provider and exact cancel
fixture. Require the advertised feature and run without skips.
Observe committed cancel, same-turn
`turn_interrupted(user,cancelled)`, then idle W without a CLI command.
Rebind, preserve the draft and old receipts, reject the pre-cancel W
and detached generation, then expect one new ID committed at W.seq+1
and one new turn. Reproduce the current scoped `owner is busy` refusal
before the fix. Ordinary standalone launches still omit `submit_direct`.

* `src/app.c:exact_turn_input` sets `interrupt_requested`. The reducer
  clears `session.cancel_requested` at turn end. The app keeps deferring
  automatic work. Nonblank CLI input clears that flag, but
  `direct_input_refusal` runs before `run_tracked_turn` can do so.
  Distinguish **completed user-cancel deferral** in `app_internal.h`
  and `interrupt_turn`. Capture the live matching cancel intent before
  reduction. Classify only after successful same-turn user/cancelled
  closure. Keep it set for every existing interrupt check except this
  one direct refusal. A new interrupt supersedes it. Never derive it
  from idle, lease loss, shutdown, recovery, failed close or replay.
* Keep all other busy and error checks, nested refusal, generation lock,
  exact W and post-upkeep compare. Do not clear deferral speculatively.
  Only a committed input can enter normal turn startup. Test a checkpoint
  advancing W without input, a new submission with fresh W and ID, late
  duplicates, lost reply, uncertain append, pending work, CLI contention
  and unchanged queue/goal behavior. An old request can return only its
  own result or refusal. Preserve scoped lookup, Unknown and
  the first-input fence. No wire, writer, grant or launch change. Document
  the distinction in `design/session-view.md`. Sequence the two app files
  with implementer2's prefix producer before implementer0's `direct_tail`.
  This correction alone gives no [protected continuation](#production-protection-for-public-history-ranges).

**Repeated Stop, 5.** Keep shared `POST interrupt {}`, `Operations.Stop`
and feedback unchanged. At the admitted live activity read (shared
`GET activity`), offer one `X-Workspace-Stop-Frontier` for an active turn
or positive active goal count, independently of paging and Send. In the
managed wrapper use the first 128 bits of a separately domain-tagged
HMAC with the existing frontier key as 32 lowercase hex operation ID.
Bind grant/epoch, exact `stop.Target`, predecessor operation or absence,
displayed turn ID or idle, goal revision and count. Streaming W can advance.
Freeze and echo this header on click and exact retry. No shared wire change.

Under destination EX match saved IDs first, including across restart.
Publish settled success only with the original final idle pin and revision
reproved as above. Return stale for later work or a retired ID. Never
reconcile it against a successor. An incomplete slot only permits
that operation, with recovery passive and explicit fresh action authority
for an unissued step. Never reinterpret a missing or stale header as new.
For fresh action recompute the selector on the coordinator's actual initial
observation before publication. Require absence or exact `ReadSettled`.
For rollover verify the same owner chain from `FinalIdle` to strictly
later W and either a different, currently active turn ID or positive active
goals at revision greater than `FinalIdle.seq`. Journal growth, a queue,
or a Send receipt alone proves no such work. Repeat normal lease and effect
checks. Recheck current and retained claims on every writer.

Extend `stop.Store` and retained inventory together.
Preserve the exact old intent by synced no-replace hard links keyed by
operation and both native IDs in a private per-slot directory. Then
compare the full prior value, atomically replace and sync the slot.
Check those names directly on future claims. Partial rollover holds
for exact recovery. Exclude old writers. Older inventory must hold
on the extra entry.
Require installed grants and helper pairing. Reuse the composer Stop
button and 202/503 feedback on current activity or a positive active
goal count, independently of Send and singleton Goal access.

For the first unit run focused Web tests normally and under race. Exit
one portal process after intent sync or after a lost cancel reply. In a second
process reopen the same private state against the surviving owner.
Prove zero boot effects, blocked fresh Send, passive original lookup,
unchanged prior delivery and no second cancel. Repeat the real 17→18→20
scenario with two processes. For continuation prove stale pre-Stop tabs
fail even at equal W, one new guarded input, then a second distinct Stop
with old-ID collision and interrupted rollover controls.

- Quick after implementation, run `go -C portal test -mod=readonly ./internal/snajpruntime/stop ./internal/snajpruntime/sessionview` in the dev-workspace development shell. Cover original idle with zero and with active goals, and an active turn with two active goals plus a blocked wait. Assert exact IDs, counts, order, issue count and final flags. Test pending policy, retained refusal, partial and uncertain prefixes, bare miss, mismatched bound, lost replies, committed intent without terminal proof, natural and failed endings, CLI contention and successor isolation.
- Race and recovery, run `go -C portal test -mod=readonly -race ./internal/snajpruntime/stop`. Restart from each side of both issue markers and receipt saves. Interleave two Stops with Send, Resume, CLI turn replacement and goal reactivation. Assert at most one send per native ID and zero successor effects. Reopen unresolved state after transport or store failure, including failure to persist the final result.
- Longer integration after the proof and admission owners deliver, use a disposable candidate, local scripted provider, native CLI and isolated runtime state. Interrupt a held response, lose each acknowledgment, restart the portal and replace the owner. Verify exact journal order, pending-policy and retry suppression, retained queue/draft, same-turn natural completion and the shared 202/503 response. Re-run the landed shared interrupt-only grant/redaction test and dev-workspace goal callback serialization test in their respective modules. Production activation remains a separate decision.

#### Private native proof of a turn's end

**First independent unit, implementer2.** Use only
`portal/internal/snajpruntime/ownerlaunch/journal_linux{,_test}.go`
on `a531340e`. Its idle observation reuse overlaps `135a9def` here.
Both have the same `stop/evidence_linux.go`. Share the private descriptor
open and passive writer observation below `PinJournalWithState`. Keep
`JournalPin` acquisition and every recheck idle-only for all existing
callers. Add `OpenStopJournal(ctx, dotdir, executable, owner, group)`
returning the read-only directory and binary journal, one live
`sessionview.State` by value and a recheck closure. Never return an
active `JournalPin`, accept a caller-supplied bound or import `stop`.

Require the exact peer UID/PID, boot and birth, executable, cgroup,
writer lock, original open directory and writable journal, current names
and sufficient length around the fresh state. Require the exact goal
owner and consistent active/turn fields. Allow active or idle from that
observation. Recheck on the same descriptors via a fresh passive hello
and state at identical seq/end/SHA, activity, turn and goal summary.
No cached push or change of source mid-read. Close both files on open
failure. On transfer `EvidenceReader` closes both on every path, including
failure before `Recheck`. The closure owns no additional descriptor.

Extend `TestJournalPinJoinsOriginalWriterDescriptors` with capable active
and idle peers, the same active peer refused by both ordinary pin APIs,
changed bound/turn, cancellation, writer or name replacement, wrong
birth/group and close checks. Count one passive hello/state per open
or recheck, one second each, two writer checks each capped at 256 FDs
plus the overflow entry. No acquire, journal scan or native change.
Run focused ownerlaunch, Stop and existing Send/history controls normally
and under race in the declared shell. Require the non-root cgroup cases
to run. Then reuse the disposable native fixture with this opener in
place of its source overlay. No new harness or qualification inference.

**Caller contract.** Both coordinator callbacks use the same reader.
[Native outcome decoder](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/store_binary_event.c#L2022) · [Coordinator inputs](https://github.com/aither64/dev-workspace/blob/e0fb19c0fb9c2ebfe0c43e855e1ffaf8536ea569/portal/internal/snajpruntime/stop/stop_linux.go#L35)

| Private input | Positive evidence |
| --- | --- |
| `VerifyChain(ctx, target, from, through) error` | Verify both committed coordinates on the original journal. Each bound has a positive signed-64-bit sequence and byte end, and a 64-character lowercase SHA-256. Equal bounds require all three fields to match the source. Otherwise sequence and end must both advance along one verified chain. |
| `ReadTerminal(ctx, target, turnID, initial) (Terminal, error)` | Use the exact turn observed active at `initial`. The adapter obtains and freezes an admitted upper bound for this call. Scan `(initial, through]` in full. Return one matching `TurnID, Kind, Sequence, Through, Origin, Reason` only after verifying the entire interval. `Through` may include records after the terminal, including the rest of its batch. An absent, ambiguous or unverified outcome returns an error and zero terminal. |

**Source admission.** The Go caller owns the Stop or recovery grant and original
`Target` under the existing execution exclusion. Bind the read to the
registered workspace, session and lead incarnations, original root, binding
revision, selected app closure and native session/instance. For live reads,
join original ready-lead custody, current host/supervisor invocation and the
authenticated writer (boot, PID and start ticks) to its committed SV/1 bound.
Use that observation as the ceiling for both calls. Pin the canonical session
directory and the journal the admitted writer actually has open. Require the
helper's descriptors to match their device and inode. Recheck identity and
admission before accepting its reply. If the caller cannot make this join,
hold the read even when the path and content digest match.
[Target and observations](https://github.com/aither64/dev-workspace/blob/e0fb19c0fb9c2ebfe0c43e855e1ffaf8536ea569/portal/internal/snajpruntime/stop/record_linux.go#L148)

**Live wiring.** For each call transfer `OpenStopJournal`'s files and
state into one `EvidenceSource` under the caller's retained exclusion.
Use `Live` only. Require the qualified immutable helper before exec.
Recheck the pinned state,
Ready/host join and passive grant before accepting output. A later
ceiling can cover an earlier requested interval. Never substitute it for
the requested upper bound or advance it while the child runs.

* `savePause` checks initial → receipt and any distinct prior prefix →
  receipt. Both `cancelTarget` calls check pause → observed bound.
  Verify even equal bounds while active. A changed pin holds this read.
* `ReadTerminal` freezes its own ceiling for the original turn from
  `Initial`. If still active or no proved ending, leave it unresolved
  for passive reconciliation. No loop awaiting idle. Link the terminal
  ceiling to the latest proved bound, then verify the chain to the
  fresh final observation, including any earlier `FinalIdle`. An idle
  sample alone proves neither receipt nor ending.
* Use one 15 s parent budget including caller locks and final admission.
  Each evidence call gets at most 6 s including the 5 s native budget,
  one child and 2 KiB frames. A fresh active Stop uses at most four
  coordinator observations, two leases, one Await per stage, five
  chain checks and one terminal read. An explicit join may add one
  prior-prefix check. Passive recovery takes at most one issued lookup,
  five helper calls and no acquisition or dispatch. Allow one final
  idle pin and recheck. Count two supervisor exchanges per live join
  (retain the standalone 32 interrupted and 25 natural worker checks).
  Count full host Inspect separately, at most four with both effects,
  three with one effect and two for passive recovery including return.
  No session scan, retry loop or polling.

Use the existing Ready, reciprocal and typed-peer Web fixtures with a
real private slot in focused normal and race tests. Count the three
active checks, lose the cancel reply,
withdraw read after the child, then reconstruct the caller and recover
only that ID. Also cover action loss after sync and after reply, CLI
contention, a moving ceiling, substitution and idle drift before return.
Require no duplicate effect, successor control, leaked child or public
output. A fresh-process restart on the same live owner remains a separate
integration check.

Stopped custody is independent. A future archival caller must prove that the
original invocation stopped, retain the original journal across loss, exclude
replacement, transfer and concurrent writers, and supply a certified fixed
upper bound. Under that exclusion a native snapshot can locate a candidate
end. Require a complete tail and verify the chain from the trusted lower bound
before accepting it. A missing socket or an unissued drain cannot establish
inactivity. Without independent custody, hold the read. Even a proved stopped
terminal is historical evidence only. The coordinator still needs a fresh
original-owner idle observation and retains any unresolved ingress receipt.
[Read-only snapshot contract](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/store.h#L487) · [Final observation](https://github.com/aither64/dev-workspace/blob/e0fb19c0fb9c2ebfe0c43e855e1ffaf8536ea569/portal/internal/snajpruntime/stop/stop_linux.go#L378)

**Native read.** Dispatch `--internal-stop-evidence-v1` before ordinary CLI
startup in `src/main.c`. Give the pinned executable the admitted private dotdir
and native session ID. Use one size-limited private request and reply per pipe
invocation. The request names the expected directory/file identities, lower
and upper bounds, and an optional exact 32-hex turn ID. Omission requests chain
verification alone. Correlate success with those exact inputs. Return only
the verified bounds and, when requested, the allowlisted terminal fields.
Use fixed error codes for absence at the bound, lost custody, invalid chain,
unsupported input and resource limits. Discard partial replies and private
diagnostics, including stderr. This interface needs no transcript projection,
redaction literals, provider configuration or journal/schema change.

Use `snag_store_open_history` and `snag_session_history_open` at the lower
bound (`next_seq = seq + 1`, checked, with exact end and digest). Save the
native anchor or cursor and use `snag_session_history_refresh` on those same
handles. For binary terminal reads, walk verified batches to the fixed upper
anchor with `snag_binary_batch_read` and `snag_binary_record_next`. Decode
only top-level turn starts and the four typed endings. Preserve the native
batch sequence and predecessor anchor. For legacy JSONL, the authenticated
lower bound is essential. Opening verifies the boundary record. Refresh and
the forward envelope reader verify the intervening sequences and hashes.
Require an exact native terminal shape and turn ID. Check that the originally
active turn ends before a later turn starts. Reject a reused target ID or
second matching terminal anywhere through the upper bound. The proof covers
only that committed interval. A fork, format conversion, gap, malformed
terminal or truncation invalidates the affected proof.
[Read-only open and refresh](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/store.c#L4038) · [Verified binary batches and records](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/store_binary.h#L219) · [Legacy forward chain](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/store.c#L4429)

For `turn_completed`, `turn_completed_silent` and `turn_failed`, return empty
origin and reason. For `turn_interrupted`, return its recorded origin
(`user`, `recovery` or `output`) and reason (`cancelled`, `process_lost`,
`output_lost` or `session_recovered`). Exclude failure messages, silent
reasons, response ends, nested payloads and tool/provider data from the
reply. The coordinator links `Through` to its latest pause/cancel-admission
bound and then to fresh verified idle. Only an exact committed cancel receipt
followed by same-turn `user/cancelled` qualifies as `Interrupted`. This
establishes order. The journal omits ingress attribution. Natural completion
may win before issuance or strictly after a committed intent. It cannot
clear an issued rejection or uncertainty. Failure and other interruptions
retain their distinct outcomes. On restart, passive reconciliation may repeat
the evidence read under fresh original custody. Owner loss preserves saved
evidence and precludes sending or looking up the request on a successor.
[Native terminal shapes](https://github.com/vpsfreecz/snajpagent/blob/cd6bb64b43fc1879615ca812ca5c250cb6b54442/src/store.c#L3323) · [Reconciliation](https://github.com/aither64/dev-workspace/blob/e0fb19c0fb9c2ebfe0c43e855e1ffaf8536ea569/portal/internal/snajpruntime/stop/stop_linux.go#L341)

**Ownership and checks.** Keep the native entry and implementation in
`src/main.c`, `src/stop_evidence.{c,h}`, `Makefile` and one
`tests/test_stop_evidence.py` fixture. Reuse the store primitives above.
For this first slice, cap the cold prefix at 32 MiB and the requested interval
at 4 MiB and 100 records. Check the coordinates before opening or scanning,
bound pipe frames and scratch memory, and stop at five seconds or the
coordinator's earlier deadline. An oversized journal or expired call yields
zero evidence. These limits apply to the private reader only. The Go adapter belongs in
`portal/internal/snajpruntime/stop/evidence_linux{,_test}.go`. It adapts the
two existing callbacks after positively identifying the helper-capable app
closure. A predecessor stays held. Existing owners, journal formats, SV/1
clients, V1 history and saved Stop intents need no migration.

- Run `python3 tests/test_stop_evidence.py ./snajpagent` for the native quick check.
  Use disposable binary batches and legacy envelopes with an observed active
  turn, another turn, each ending, and private canaries. Assert the exact
  output on both channels. A matching terminal followed by corruption inside
  the interval, a mid-batch bound, wrong hash at equal sequence, wrong source,
  response-only suffix or exhausted budget must yield zero positive evidence.
  Compare the journal and directory inventory before and after each read,
  including partial tails. Require zero repair, new files, writer acquisition,
  control requests, provider calls or owner starts.
- Run `go -C portal test -mod=readonly ./internal/snajpruntime/stop` for the adapter quick check.
  Pair one real helper invocation with a disposable original owner in the
  longer integration run. Exercise same-owner cold reconciliation, custody
  loss before publication, a successor with the same native turn ID, a separately
  certified stopped source, and an unsupported predecessor. Count mutation
  calls during evidence reads and require zero. The public route still
  depends on draft, queue, retry and autonomous-dispatch owners enforcing the
  durable execution hold. That work has a separate release.

### First portal session composition

Compose a lead-only managed session under the existing accepted New request
and progress workflow. Use a disposable candidate and fake provider. Reuse
the current authorization, registered workspace selection, immutable receipt,
operation lifecycle and common composer presentation. Reserve the binding,
verify the installed unit and supervisor, launch the frozen lead once,
persist its exact native identity, and publish readiness. Connect browser
history and input to that same binding. Verify CLI attach and detach against
the accepted lead. Successful proof must survive a portal restart and keep
an unknown native receipt held. Keep this initial internal candidate behind
an opt-in. The remaining coverage in the full acceptance table governs final
delivery.

Use the existing New session backend selector and progress feedback once
the driver and admission are wired. Read and render common provider choice
through the authorized catalog path for this adapter. In the first composed
fixture use one lead and explicit fake-provider settings. Add Team and the
other required workflows after the basic flow reaches a real native owner.

The composition controller can start with one lead and an existing private
instance layout. Its dependencies are the immutable accepted receipt and
fresh registry/binding admission, a verified package/GC root, hostcontroller
prepare, observe and start, the supervisor's worker launcher and the
binding CAS writer. Use a typed continuation from accepted intent through
host and lead readiness. Keep the exact accepted request and invocation
proof after an interrupted operation. The immutable input and UI route are
separate final glue steps. Test with trusted fake host and worker peers
before enabling the option or installing a candidate.

The private creation journal is scoped by workspace and accepted slug so a
changed host or worker request ID cannot bypass replay checks. Save the frozen
specification before reserving the retained binding. Retain the exact proved
lead as a member of the still-creating session. A separate ready publication
checks the exact initial-input operation, retained lead and owner generation,
saves the admission proof, and then advances the binding by CAS.

The portal New acceptance layer must freeze the explicit backend choice,
scope, provider selections, initial input identity, and optional goal policy
under its current preparation/acceptance rules. Add a dedicated new receipt
variant for the managed lead, with no silent fallback to the Codex or Pi
initializer. Reuse trusted fresh registration, visibility and authorization.
Implement strict parse/serialization and exact same-request matching
independently of worker launch. Hook availability into the New selector only
when the complete composed runtime is ready for an isolated candidate.

Use the next available private creation receipt schema (6) for the frozen
managed request. Preserve the existing preparation UUID and digest,
deletion epoch, accepted receipt ID, worker/session incarnations, provider
configuration digest, frozen host/worker requests, automatic goal
preference and both browser and native input IDs. Keep canonical text and
attachment IDs in the private admitted input owner. The native conversation
identity is populated from verified launch evidence. Use the same stored
receipt, original scope and content digest on every retry.

Use manifest schema 8 for the retained snajpagent projection. It is unused in
the current default, goals and Daybreak source trains. The manifest contains
the backend kind, contract and retained session incarnation. Exact native
identities and accepted settings stay in private binding and receipt records.
Use the existing initial input and fork source fields as applicable. Require
admission evidence for initial input before marking a new session ready.
Preserve repository and artifact access. First implement a passive Go and Ruby
codec. Existing lifecycle writers must refuse the new kind until an explicit
snajpagent owner can enforce their contracts. Predecessors must reject the new
schema.

The first composed supervisor client can provide passive readiness over its
owned Unix socket and prove the peer UID and PID/start identity for the host
controller. Match the fixed supervisor protocol and frozen invocation scope.
Bind the observation to the fresh exact host request and unit identity
before admitting any future worker effects. Reject stale or incomplete
identity, bound frames and deadline, and leave the socket absent if no
supervisor is running. This read path composes before the worker mutation
wire.

The worker mutation wire accepts only a staged, immutable request by exact
member, ID, and digest, scoped to the current supervisor instance and
descriptor. The authenticated portal controller creates the private staged
record after admission. The supervisor derives executable and auth paths
from its own package and managed configuration. A socket caller cannot
choose an executable, credentials or arbitrary command. Bind the reply to
the same invocation and worker request. A broken response remains unknown
until exact receipt inspection. Keep passive observe and inspect distinct
from launch and resume. Test synthetic and native registered instances
without exposing a browser route in this slice.

The managed application closure selects `bin/snajpagent` at its fixed path.
Derive the shared workspace credential path from the trusted owner state
root, workspace basename and first 16 hexadecimal characters of SHA-256
of the canonical workspace path. Use
`snajpagent/<workspace-key>/dotdir/auth` under that state root. The host
bootstrap supplies the canonical path as a fixed verified argument. This is
the already-enrolled directory, independent of source checkouts and scratch.
The supervisor constructs a small child environment with an explicit UTF-8
locale, trusted executable search path and the native launcher's bound
working root and terminal settings.

Package the opt-in composed runtime with a fixed link to the native
executable and its exact compatible supervisor marker. Keep the existing
default application package independent of snajpagent. Use the site
composition to select the exact qualified revision and keep standalone
`.#snajpagent` reproducible. Feature enablement at the host and creation
entry points remains separate from packaging. Verify these paths and their
closure while parsing the committed host marker; do not activate the
profile in this package slice.

Confirm package boundaries and concrete test commands against the accepted
source revisions when implementation starts. Base the package on upstream
`master` and record the exact revision and any temporary integration patches.
Apply the [upstream criteria](#native-changes-for-upstream) to each patch.
Carry forward older proof only within its verified scope.

#### Installed dependencies for the first managed New

**Release the installed authority, provider-config projection and GC-root proof
first.** This dev-workspace slice supplies the private dependencies of
`snajpagentNewRuntime` for one explicitly selected registered workspace. It can
ship with the ordinary New selector and public operations disabled for this
backend. The next two owners supply the original upload claim and the handoff
to the shared New operation. The source trace used dev-workspace
`def3eb407b7c323143fec0d80a2264bc22b85248`, shared goals
`978489a13a98f7d506e5288627c6f59f786283f9` with codex-web
`31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5`, and native
`2c3ce2674d2221792be08dc41b00a8e46156d830`. The startup, root and handoff
paths below were checked at local portal composition
`92560c3afb2088a0b463d3c64b35b7a05dfeeb98`. The linked candidate files have
identical contents at published `9c4d14eefc2dc109c975f116bf4247c90bd67c0c`.

**Installed authority and configuration.** One dev-workspace owner takes the
optional declaration in `nix/snajpagent-runtime-host.nix`, its startup wiring
in `portal/cmd/workspace-portal/main.go` and the private dependency adapter
beside `portal/internal/web/snajpagent_new_runtime_linux.go`. Use a proposed
root-managed `/etc/dev-workspaces/snajpagent-new.json`, emitted only on
explicit New opt-in. It identifies the allowed registered workspace, module
state root and exact store-qualified `workspace-snajpagent-host` already
authorized by the module's sudo rule. Use the existing `workspace-host
run-portal` arguments for the selected user-profile package, authority, registry
and transition lock. The system module does not select or install the portal
application. The generic package has no native bundle. Missing opt-in leaves
ordinary portals on their existing startup path. An invalid opt-in holds the
candidate and cannot enable a public operation. [Installed host module](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/nix/snajpagent-runtime-host.nix#L33) · [Registered portal launch](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/libexec/workspace-host#L1794)

- Match the installed helper and its private layout to that declaration. Verify
  the preserved host-profile link identity, its resolution to the exact selected
  app, its packaged `bin/snajpagent` and its `share/dev-workspace/snajpagent-runtime.json`.
  The marker declares schema, host-launcher contract, launch-request schema and
  supervisor protocol, all 1 at this pin. Its presence alone grants no New.
  At acceptance and before each effect, use the existing shared transition
  lock and exclusive destination creation/runtime locks. Check the held lock
  inode, reread the actual registry for the same name and canonical root, and
  verify the current installed authority, profile, maintenance, removal and
  deletion epoch. Reopen the accepted receipt and match its exact bytes. A
  startup registration marker or cached selection cannot authorize a retry.
  [Packaged capability](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/nix/workspace-portal.nix#L45) · [Registration check](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/workspace_registration.go#L14) · [Receipt admission](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/snajpagent_creation_linux.go)
- Read the installed `codexproviders` catalog at its trusted path. At acceptance,
  authorize the explicit host provider, model and effort with the selected
  provider's existing model source and membership check. Preserve the host ID
  in the preparation. Map `openai` of kind `subscription` to native `codex`,
  and only the admitted gateway ID of kind `codex-lb` to native `codex-lb`.
  The current candidate compares provider strings directly. Its matcher needs
  this exact mapping for the subscription case. Use `providerconfig.Prepare`
  for the one private INI, including the catalog gateway endpoint and key-file
  reference it requires. Bind the native primary tuple and INI digest to schema
  6. Re-admit the same selection before an unissued effect. Missing metadata,
  changed effective config or withdrawn authority holds the original request.
  Keep the shared Codex routing state and model names under their existing owners.
  [Catalog and public projection](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/codexproviders/catalog.go#L20) · [Scoped model source](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/provider_models.go) · [INI renderer](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/snajpruntime/providerconfig/config.go)
- Browser inputs can select authorized public IDs. Helper paths, auth paths,
  endpoints, key files, config bytes and the installed enable switch stay
  host-owned. The supervisor already derives the workspace auth directory and
  passes it to native. A private directory, a catalog entry and a rendered INI
  establish configuration only. Where launch requires enrollment, require
  applicable native/host evidence without reading credential contents into
  the portal. Hold unsupported enrollment before launch, including a fallback
  that depends on it. Carry fallback and Daybreak only from separately
  authorized settings. New makes no claim about serving provider or entitlement.

**Prove the request's indirect Nix root.** Supply the existing
`PackageRoot(ctx, root, app, register)` hook as a private Go adapter. Derive
`instances/<host-instance>/requests/<host-request>/package-root` below the
admitted state root and the app from the frozen descriptor. Verify canonical
private parents, exact IDs and the literal app target. Use the installed local
Nix store as the workspace owner. Require both the link and store evidence for
**this exact indirect root to this exact app**. A profile, another request's
root, a transitive referrer or an unregistered symlink cannot satisfy the
check. Use the deployed store's read-only roots query for the app, match the
exact path and direct target, and discard unrelated results. If the store
cannot disclose that relation to this owner, return held. [Current root hook](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/snajpagent_new_runtime_linux.go#L289) · [Existing indirect registration](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/piruntime/manager.go#L166)

Only the winner of fresh accepted provisioning may register an absent root,
using the existing `nix-store --realise <app> --add-root <root> --indirect`
pattern on the already selected store output. Verify the resulting store
relation before staging or launching. Pass the successful first exclusive
receipt publication to the existing operation worker as one-use provisioning
authority. Adopting an existing receipt, including after process death or a
lost publication result, gives read-only root proof. The current creation code
uses the same return path for both cases and permits provisioning again in
the `Accepted` phase. Split those cases at their source.
On an exact replay, registration and configuration writes have call count zero.
An already proved root succeeds by observation. A missing, wrong, unregistered
or ambiguous retained root holds for explicit recovery without repair or
replacement. The current ready fast path can return before the root hook.
It may report historical completion. Any claim of *current* runnable custody
also requires the passive proof. Root retention and eventual cleanup remain
with the existing lifecycle owner. [Provisioning and ready fast path](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/snajpagent_new_runtime_linux.go#L123)

**Dependency 2 — use the original upload claim.** The uploads and preparation
owner supplies a read-only adapter in `portal/internal/uploads/store.go` and
the candidate `Render` seam. Keep `ValidatePreparation`, `ClaimPreparation`
and `BindPreparation` in their present roles. The key is
`<scope>/initial/preparation:<request UUID>`. Join the retained preparation
ID and digest, snapshot, original text and ordered file IDs with its exact
claim, destination slug and deletion epoch. Return the existing saved
`Snapshot.Goal`/claim wire byte-for-byte, including the established JSON
name/size/path block. Text-only uses the existing preparation normalization.
Schema 6 keeps the normalized text, ordered IDs, payload digest, wire SHA-256,
browser ID and distinct native operation ID. It needs the preparation for
scope ownership. Never create a replacement claim during a read.

A saved wire proves what was claimed. Claim replay does not restat files.
Before launch and initial issuance, prove the claimed files are still retained
regular uploads of the recorded size and accessible at those paths to this
worker UID in its mount namespace. Preserve their upload custody through
use. Check bounds, UTF-8, NUL and native plain-submit slash semantics on
the final text. SV/1 accepts text, and upload records have no trusted media
classification. Support ordinary authorized file references only. If inline
media, document parsing or inaccessible files are required, hold before launch.
After issuance, use the saved wire and original-owner receipt. A native ID or
normalized journal entry alone cannot reproduce those bytes. [Upload claim and binding](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/uploads/store.go#L864) · [Private issuance](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/snajpagent_initial_input_linux.go#L136) · [Native submit](https://github.com/vpsfreecz/snajpagent/blob/2c3ce2674d2221792be08dc41b00a8e46156d830/src/session_view.c#L809)

**Dependency 3 — join shared reservation and progress.** The New owner takes
`portal/internal/web/preparation{,_store}.go`, `creation_store.go` and the
candidate acceptance, runtime and tracking adapters. Extend the strict prepared
input for an explicit managed lead only when admitted. Preserve the existing
request UUID, naming, slug collision rules, deletion epoch, visibility and
single preparation/progress endpoints. Count a persisted schema-6 receipt as
occupying its destination even before binding revision 1. At
`handoffPreparationLocked`, persist a candidate reservation in the existing
preparation record before binding the upload or publishing schema 6. Freeze
the slug, epoch, receipt ID and generated session, lead, host, worker and
input IDs so a crash between those writes cannot allocate replacements. The
current persisted slug requires a legacy handoff, while candidate acceptance
expects an empty handoff and reacquires the locks. Give the candidate its own
validated reservation variant in that record and factor a locked acceptance
body. Bind the original claim to the reserved destination, publish or adopt the
matching receipt, and mark the shared handoff complete. Release the preparation
locks before the existing operation worker calls
`runTrackedSnajpagentNew`. An interrupted handoff reopens the same receipt
and preparation. Conflicting content, a different occupant or changed epoch
returns a conflict. [Shared reservation](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/preparation.go#L693) · [Candidate acceptance](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/snajpagent_creation_linux.go#L32)

Keep the original optional `automaticGoals` in the versioned snapshot and
same-request comparison. Derive schema-6 `automaticGoal` from that choice
once. Omitted and explicit false both execute off and remain distinguishable on
replay. True expresses a preference. Hold true before effects pending an
exact current-lead idle policy acknowledgment and native dispatch fence.
The off pilot proves no effective native policy either. Reject unsupported
team, provider or attachment combinations before naming, reservation or
launch can create work. [Shared policy semantics](https://github.com/aither64/dev-workspace/blob/978489a13a98f7d506e5288627c6f59f786283f9/docs/automatic-goals.md)

Project status, held reason, explicit retry and completion from the private
continuation through the existing operation. The legacy `s.creations` map
deliberately omits schema 6. A disabled or predecessor reader encountering that
receipt must preserve its current refusal and leave it for a compatible package.
Candidate startup and status only read retained candidate records. Bypass
the legacy startup reconciliation that can call `ClaimPreparation` or rewrite
paused and terminal preparations. Retain the original upload against collection
while its preparation or issuance is unresolved.
On explicit continuation, inspect issued host and worker requests. After
input issuance use passive lookup of the original request on the original
owner. A lost receipt or replacement stays held. Only matched input issuance
and committed `input_received` allow ready binding revision 3 and schema-8
ready tracking. A completed cold replay may verify those exact records without
rendering, claiming files, registering a root, starting a unit or owner,
sending input or rewriting ready state. A proven missing publication has its
own explicit continuation under the existing locks. Keep the candidate history
supplier unset until production protection covers the requested native bytes.
Creation alone publishes no browser history, policy or further workflow grant.
[Tracked publication](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/snajpagent_tracking_linux.go) · [History admission](https://github.com/aither64/dev-workspace/blob/9c4d14eefc2dc109c975f116bf4247c90bd67c0c/portal/internal/web/snajpagent_history_linux.go#L49)

**Verification and ownership order.** Give the first slice its own dev-workspace
index window. The Stop, native settings, history and site configuration owners
have no source dependency on it. The upload owner can prepare the claim reader
independently. Sequence shared `web` edits and indexes before the New owner
joins both dependencies.

- Quick checks for the first slice, in the dev-workspace development shell,
  use `go -C portal test -mod=readonly ./cmd/workspace-portal ./internal/web ./internal/snajpruntime/providerconfig ./internal/snajpruntime/hostcontroller`.
  Include generic and opted-in packages, old/new app and host combinations,
  disabled cold schema-6 refusal, old Codex/Pi replay, stale registry/lock
  inode, profile/helper/marker mismatch, invalid model/effort and catalog
  drift. A store double distinguishes fresh registration from read-only
  proof, including a matching unregistered link, another root, conflicting
  target, interrupted registration and inability to query. Count mutations.
- With both later dependencies, race duplicate reservations, a cold reopen
  between receipt and handoff, upload reordering/removal, true versus omitted
  preference, and loss after host, worker and initial-input issuance. Compare
  exact wire bytes and work counts across two portal processes. A completed
  replay produces zero new allocations, registrations, submissions or writes.
- In the disposable installed pilot, prove the exact indirect relation with
  the actual owner and Nix store. Exercise it once with the selected closure
  and again read-only after restart. The prepared New/history fixture can
  establish real unit and worker custody, one synthetic provider request,
  joined input and ready tracking, CLI attachment and drain on its pinned
  candidate. Its registry, renderer and redaction admission are fixture inputs.
  Proof of the installed authority, immutable upload at its worker-visible
  path and shared New reservation requires exercising those actual adapters.
  Production enrollment, provider access, historical protection, policy
  enforcement and activation remain separate. [Prepared pilot and evidence boundaries](snajpagent-new-history-pilot/README.md)

#### Destination ownership across two portal writers

**Decision at `333b42c36b4a4d5ae66b6de46a2620bd8c96dba1`.** Give ordinary and
managed New one private, read-only destination check backed by current files. Check the
preparation UUID separately at first publication. A UUID exists before naming and can
contend across two different destination locks. Both checks are needed to enable even a
custom-named, text-only managed New. The first release is the reader and mixed-process
fixture below. Connecting the writers follows in the same Web ownership window.

The installed systemd template starts one main portal for each registered name.
`workspace-host run-portal` supplies the exact state and authority directories, package,
registry, profile and transition lock. The server constructs the application before
binding its Unix listener, and the listener removes a prior socket pathname. Neither
provides a process-lifetime exclusive lock on the writable state root. Within one
`Server`, `operationMu`, `uploadCreationMu` and the loaded maps coordinate work. The
accepted fixture proves a cold reserved-only managed record blocks ordinary direct
install in that process. A second process can have an older map. Its ordinary first
save uses rename, whereas managed first publication uses a no-replace link.
[Installed unit](https://github.com/aither64/dev-workspace/blob/333b42c36b4a4d5ae66b6de46a2620bd8c96dba1/nix/systemd/workspace-portal%40.service)
· [Serve and listener](https://github.com/aither64/dev-workspace/blob/333b42c36b4a4d5ae66b6de46a2620bd8c96dba1/portal/cmd/workspace-portal/main.go#L1043)
· [Ordinary installer](https://github.com/aither64/dev-workspace/blob/333b42c36b4a4d5ae66b6de46a2620bd8c96dba1/portal/internal/web/creation.go#L561)

**One predicate for a candidate slug.** In `portal/internal/web`, take an admitted
workspace, exact dated slug and optional typed expectation from the caller's frozen
request. Return `free`, `same reservation`, `occupied` or an error that holds the
attempt. The result grants no dispatch or provisioning authority. Keep the payload and
private paths inside Web. A write requires this decision under the existing destination
locks, retained through publication. A pre-lock observation may only skip a positively
occupied naming candidate.

| Disk evidence | Decision |
| --- | --- |
| Unfinished preparations | Reuse the bounded strict reader for `session-preparations/`. Validate filename/UUID, workspace, schema/input version and record before classifying it. A nonterminal record owns its frozen slug through running, paused, failed or handed-off states. An unnamed record owns its UUID only. A compact terminal mapping, including one awaiting its directory move, reserves only the UUID. Well-formed records for other slugs do not occupy this one. |
| Exact creation slot and binding | Read `creations/<slug>.json` directly. Use the existing ordinary schema 1–5 validation and the private schema-6 reader. Read the backend binding for this exact workspace/slug with `LoadRetained`. An attributable foreign receipt or binding occupies even when missing from both process maps and even before tracking exists. Binding alone never proves same-request replay. Unsupported, unsafe, inconsistent or duplicate ownership holds. Keep ordinary authorized receipt retirement and terminal replay under their existing rules. |
| Remaining destination state | Reuse the existing work/archive/worktrees, runtime/start authority, Team and creation/lifecycle journal checks. Recheck pending removal and deletion-history epoch under each writer's existing admission. A free decision requires genuine absence of conflicts. A corrupt file, failed read, busy lock, stale epoch or changed profile cannot select the next suffix. |
| Same reservation | Compare backend, workspace, slug, UUID, predetermined receipt ID, original versioned input/snapshot and epoch. Use `preparationReceiptMatches` for ordinary handoff and the exact encoded schema-6 receipt for managed handoff. Preserve optional-field presence, package/host-state selection and frozen native IDs. For direct legacy requests lacking a UUID, retain the installer's own exact-request/compatible preset result on its validated original receipt. A content match cannot cross preparation or backend ownership. Conflicting evidence overrides any apparent same-owner match. |

Use the existing file/aggregate bounds, ignore only the recognized publication temp
names and surface a classified error without copying private input. Avoid loading all
creations or completed mappings. The active-preparation scan is necessary because records
are keyed by UUID. For ordinary automatic naming collect the positively occupied slugs
once per naming pass, then recheck the selected candidate under lock. Preserve
`suffixedSessionName`, the existing limit, one saved naming result, immediate collision
for an explicit name and the exact frozen slug on retry. A live conversation already
proved occupied must still be skippable while its runtime is shared. Managed schema 4
continues to require an explicit name. [Existing occupancy and naming](https://github.com/aither64/dev-workspace/blob/333b42c36b4a4d5ae66b6de46a2620bd8c96dba1/portal/internal/web/preparation.go#L650)
· [Bounded disk reader](https://github.com/aither64/dev-workspace/blob/333b42c36b4a4d5ae66b6de46a2620bd8c96dba1/portal/internal/web/preparation_store.go#L408)

**Publication order.** Keep transition SH across admission. Take the upload mutex where
the entry already uses it, then `operationMu`, then `<slug>.creation.lock` EX and
`<slug>.lock` EX in the trusted authority directory. Ordinary fast-fail and managed
context-bounded runtime waits retain their current behavior. A preparation handoff
passes the locks it already owns into install. Finish source/fork preflight before
destination exclusion. After waits, recheck current profile and the caller's admission,
including fresh registry/lock identity, maintenance and epoch on the managed path.
Release destination and preparation locks before entering the tracked driver.

- Use the predicate in ordinary `reservePreparationCandidateLocked` and
  `handoffPreparationLocked`, direct `installCreationLocked`, the destination portion
  of Pi New/Fork, and managed `publishManagedNewLocked` and
  `acceptSnajpagentReceiptLocked`. Protect the already-owned retry branches too.
  Remove reliance on a process-map miss or a bare `owner` string at these boundaries.
  Return an exact foreign-process ordinary receipt as an observation where legacy
  replay permits it. Only the original winner schedules the new worker.
- For a preparation UUID, inspect the exact active **and** compact mapping paths.
  Use the existing sync plus no-replace publication for the first ordinary intent as
  well as for managed intent. A bare disk check before ordinary rename can still
  replace a winner. Coordinate this two-path check and publication with the existing
  pending-to-completed move using a short exclusive flock on the same owner-private
  portal state directory (`operationStore.directory`). Take that metadata lock last.
  No new lock file is needed. Release it before any outer lock acquisition or
  provider/worker I/O. Passive status and naming need no such lock. Existing durability
  confirmation takes it if it actually moves a compact mapping. An unconfirmed sync
  leaves the published identity reserved.
  A competing identical request may return observed state under its existing admission.
  It cannot start a second worker, allocate replacement IDs, or claim the upload again.
  A changed UUID payload, backend, name or preference is a conflict.
- First receipt publication likewise claims an absent slot without replacement.
  Updating or retiring an existing receipt must compare the exact disk owner/epoch
  before replacing or unlinking that slot. Use the same short metadata lock for **all**
  publishers of that slot, including managed first publication, since ordinary progress
  writes do not all own the destination locks. Updates require the original on-disk
  receipt and expected attempt. Missing or changed ownership holds the update.
  `retireAbsentCreation` and capacity retirement reached from install must perform the
  conditional unlink under the same lock. Pass already-held locks to inner code to
  avoid reacquiring runtime SH under runtime EX. A stale
  terminal cache entry cannot retire a later winner. Preserve the existing
  file/directory sync and interruption recovery for ordinary records.
- Keep pre-reservation work attributable to its own operation. Ordinary preparation
  can already have claimed uploads and run naming before it selects a slug. Those
  effects cannot prove ownership of the candidate. At the direct form, protect
  destination-specific upload preparation before receipt install if attachments are
  supplied. Keep the same upload/operation/destination lock order and use the locked
  installer without recursion. Keep workspace-wide retention out of destination
  critical sections. Count losing **destination** effects separately from legitimate
  earlier validation, initial upload claims or the one naming call.

**Recovery and compatibility.** The accepted private schema-4 operation freezes the
original text, optional preferences, package/state and creation/host/worker/input IDs.
A cold `running/reserving` record without its exact receipt stays held byte-for-byte.
With that exact receipt, the original private handoff may advance metadata with a nil
provision grant. Only its first exclusive receipt publisher can receive the one-use
grant. Boot, status, close and the occupancy reader do no managed rewriting or claiming.
Omitted and explicit-false `automaticGoals` have distinct preparation digests.
Explicit true, attachments, slash input and missing policy authority keep their existing
pre-effect refusal. Ready replay retains the original input proof. Ruby's CLI guard already
validates the supported record shapes under creation then slug locks, admits unrelated
destinations and refuses a matching managed slug even when given its receipt ID. Unknown
or malformed pending records hold. Preserve the ordinary exact-receipt Ruby exemption.
The preceding package refuses schema 4 on cold read, and a disabled server keeps its
current startup refusal. An *already running* predecessor can have stale maps and cannot
be fixed by a newer reader. Before installed managed writes, transition admission must
exclude all older writers or keep this feature closed. No format migration or second
operation journal is needed. [Private handoff](https://github.com/aither64/dev-workspace/blob/333b42c36b4a4d5ae66b6de46a2620bd8c96dba1/portal/internal/web/snajpagent_preparation_linux.go#L91)
· [Ruby matching filter](https://github.com/aither64/dev-workspace/blob/333b42c36b4a4d5ae66b6de46a2620bd8c96dba1/libexec/dev-session#L5469)

**Release and verification.** The first independent package belongs to the Web creation
owner. Add the effect-free reader and its synthetic test in
`portal/internal/web/creation_occupancy{,_test}.go`. Factor only the exact receipt
decode from `creation_store.go` as needed, retaining the shared receipt-reader owner's
interface. A first reader-only release cannot close the writer gate. The following
allocation connects the existing preparation, creation and managed handoff writers,
the direct form upload call site, and the shared publication/move primitives. Keep Pi
changes limited to invoking the common destination guard. Leave Ruby as a compatibility
fixture and preserve its parser. Verify the following cases when those packages land.

1. Reuse implementer2's `TestManagedNewReservationAndPassiveAdoption`,
   `TestManagedNewColdReservationWithoutReceiptStaysHeld`,
   `TestManagedNewReservationAcrossProcesses` and
   `TestManagedNewPrivateWorkerAndHistoricalReplay`. They cover managed/managed
   collisions, same-process ordinary refusal, cold adoption, unchanged reservation
   bytes, and one host/worker/root registration plus joined input. They leave the
   mixed-process case open. [Pinned fixtures](https://github.com/aither64/dev-workspace/blob/333b42c36b4a4d5ae66b6de46a2620bd8c96dba1/portal/internal/web/snajpagent_preparation_linux_test.go#L49)
2. Start two fixture processes on the same private state and lock inodes and isolate
   their maps **before** either publishes. Use barriers, release the winner's locks,
   keep the loser alive and exercise its real admission entry. Test ordinary direct
   versus managed and ordinary preparation versus managed in both orders. Cover a
   pre-receipt schema-4 reservation, receipt-only and binding-only states, different
   IDs/same slug, same ID/different slug or backend, identical retry, terminal mapping
   moving during first publication, malformed/unknown and stale generation. Include a
   valid unrelated slug, explicit-name conflict and automatic `-2` with a busy base.
   While a writer still holds the slug locks, contention alone must yield busy/held.
3. Compare winner bytes, IDs and epochs before and after the loser and cold reopen.
   Count zero losing destination reservations, receipt installs/removals, final upload
   binds, provision grants, root registrations, host/worker starts and input sends.
   Cold reserved-only also performs zero repair writes. Exercise existing ordinary
   retry/retirement and predecessor/disabled refusal without modifying their fixtures.
   In the repository shell run
   `go -C portal test -mod=readonly ./internal/web -run 'CreationOccupancy|ManagedNew|SessionPreparationOccupied|CustomNameCollision'`
   and `ruby -Itest test/dev_session/preparation_reservation_test.rb`. The real
   two-process mixed-writer cases belong in the Go check. Worker-visible attachment
   custody, enrollment/fallback, effective native goal policy and protected browser
   history retain their separate acceptance gates. This release adds no public entry.

#### Authenticated New through the existing preparation workflow

The [portal base](https://github.com/aither64/dev-workspace/commit/0f8d95ed1060ba054274e28e322c63071d84a2b8)
includes Daybreak default `74aeec73`, shared client `662375a6` and managed
Daybreak refusal `6ee96a34`. The isolated writer `739a3eb1` on `c461e526`
was replayed as `68e72f2fd57bb17cc99069eb1dc82d0fe2eb2074` on this base.
**Hold writer adoption and the HTTP consumer until the recovery race below
passes review.** The host inventory can proceed on [`975bb868`](https://github.com/aither64/dev-workspace/commit/975bb86861de40b9965add0655319f3fce901f07)
with `3068ad50`'s private provider store. All releases keep installed
browser selection off.

**Writer correction before HTTP.** At `68e72f2f`, `loadPreparations` turns
a live ordinary `running/naming` into `paused/stopped` in a second process.
`samePreparationVersion` then permits `reconcilePreparationsLocked` to
publish that projection. The second portal can now retry live naming.
`loadCreations` and `requireCreationReceiptVersion` have a similar running
exception. Neither an empty local work map nor a matching receipt proves
that the other writer stopped.

1. In `server.go:NewContext`, under the configured transition SH, open the
   same workspace authority directory used by the destination locks. Verify
   the stable inode, owner, 0700 mode and no-follow directory FD. Try
   nonblocking `flock` EX **on that directory**, independently of the short
   operation-store metadata flock. Only a sole opener may reread and recover
   the exact ordinary records under EX, including interrupted acceptance,
   upload protection, pausing and authorized retirement. A contender takes
   SH before its snapshot and keeps foreign records passive, including
   through `initUploads`, status, duplicate POST, retry/name, compaction,
   collection and Close. Reopen current disk state on observation. Leave
   running work running. Skip unsafe collection. A busy peer can still
   accept distinct fresh requests under the normal writer locks.
2. Finish all exclusive recovery before converting to SH. Linux conversion
   can drop EX. Dispatch nothing in that gap, acquire SH within the startup
   context and revalidate the anchor and records before use. Retain the
   close-on-exec SH through worker join and owned close bookkeeping. Release
   on every initialization failure. No live upgrade. After all holders exit
   or crash, a true cold start can recover. Restrict any paused projection
   to its proved original disk version. Use exact compare-and-swap before
   every mutation. Never extend cold authority to a later foreign record.
   The [installed server](https://github.com/aither64/dev-workspace/blob/975bb868/portal/cmd/workspace-portal/main.go#L1032-L1053)
   requires `AuthorityDir` via `RecoverSessions`. Minimal callers omitting it
   can open and observe. Hold even unnamed publication, claim, naming and
   destructive cleanup without the common anchor. Reject unsafe configured
   authority. No per-request lease files or record migration.
3. At first publication recheck disk capacity under `withCreationMetadata`
   across processes. Account for both UUID locations, 512 unfinished,
   10,000 total, existing byte limits and the 512 creation-receipt slots.
   Count receipts separately from companion files. Preserve exact replay
   at capacity. Reclaim only proved eligible ordinary records under their
   existing outer locks, then recount. Never retire managed state to fit.
   Keep the final critical section bounded to local metadata. Do expensive
   validation outside and recheck the counted set under the lock.
4. An observer can see a link or rename before directory sync. Under the
   same metadata serialization reopen the exact UUID or receipt, establish
   publication durability (including both sides of a compact move), verify
   the saved intent and any required durable attachment claim, and recheck
   identity before positive confirmation. Use the existing unconfirmed
   response on uncertainty or `accepting`. No observer adoption or rename.
   Exact ordinary acceptance can still be observed while a real `.start.json`
   or `.fork.json` exists. Compare original request, receipt, epoch, frozen
   upload wire and applicable bound fork evidence on that read path.
   Keep the allocation hold and the original journal owner's stricter
   recovery checks for all effects. A pathname grants no retry or suffix.
5. `uploadCreationMu` is local and `uploads/catalog.lock` spans only one
   transaction. Serialize attachment acceptance through claim or retention
   against other processes' draft deletion and collection at the existing
   upload lock position, for example by locking the verified private uploads
   directory. Include `lockUploadReferences` and `collectUploads`. Rebuild
   retention from current disk evidence, defer cleanup on ambiguity, and
   preserve `ReadDirectCreationUpload` for exact passive replay. No nested
   catalog relock, outer lock acquisition under the metadata flock, or
   model, host or worker wait in an upload transaction.

Extend `creation_writers_linux_test.go` with A blocked in naming and B
opening a real `Server` **after** publication. Exercise status, identical
POST, retry/name, collection and B closing. Require unchanged owner bytes,
one naming call, no second claim, dispatch or retirement. Repeat for a live
receipt, startup cancellation, missing authority, cold recovery after exit
and crash, failed directory sync, the last free slot, real start/fork
journals and deletion between upload prepare and retention. Keep the
[existing mixed-writer matrix](#destination-ownership-across-two-portal-writers).

**Writer review corrections at `bbe01e1b`.** Keep adoption and HTTP on
hold. Use the existing transition, writer lifetime, upload, operation,
destination and short metadata locks in that order where needed. Keep
catalog transactions separate from the metadata flock. No extra ledger,
per-UUID leases, receipt schema, repair by a status read or live takeover.

* **Direct files and bounded collection (1, 5).** In `web/server.go`,
  `creation.go`, `uploads.go` and `internal/uploads/store.go`, use the
  existing upload directory EX from before preparation through receipt
  sync and durable catalog retention. Queue `runCreation` only after this
  succeeds. A linked receipt with failed sync or failed retention is the
  original stopped attempt. Preserve its ID, bytes and files. Hold on
  uncertainty even after process loss. Check the same custody before
  exact positive replay and before retry can change the attempt or call
  the CLI. Cover both retry routes without acquiring upload EX twice.
  Leave receipts without uploads and preparation-owned claims on their
  existing contracts.

  Under EX, reopen and confirm the current receipt set under the metadata
  flock. Join actual initial submissions to frozen wires. Count distinct
  live receipt owners by receipt ID, slug and epoch, coalescing both goal
  fields of one receipt. Refuse duplicate live owners, mismatched bindings,
  missing proof and competing claims before mutation. A conflict tombstone
  cannot cancel a live owner's files. Equal ordinary text alone claims
  nothing. Check scope, direct attempt digest, original text, ordered IDs,
  ready files and exact wire against the original request. A single
  attributable direct receipt lets existing retention bind its still
  prepared draft to that slug and epoch and confirm catalog durability,
  including on a cold open. Do this in the existing writer/retention
  paths before another direct or preparation claim, DELETE or collection.
  Keep foreign observation passive. `ReadDirectCreationUpload` requires
  that exact confirmed pending or observed binding. An unbound prepared
  entry never suffices. Recheck receipt and catalog identities before
  relying on them. If recovery cannot prove the join, protect the files
  and hold the affected operation. A new slug never inherits a prepared
  wire just because it presented the same text and IDs.

  Batch `requireConfirmedUploadAcceptance` over a fresh reservation
  snapshot with one catalog lock, decode, indexed claim check and directory
  confirmation per batch. A draft-specific check may restrict the set to
  affected scopes. Preserve final in-transaction checks for changed scope,
  references and ownership. Never reuse proof from a prior request. Count
  full decodes and syncs for actual draft DELETE and collect at one and
  many claims, with a constant bound independent of claim count. Include
  a changed claim between observation and mutation.

  **Two remaining gaps at `a972af2782f5156b43d6b4eeaeb3f35eee6d55cc`.**
  Restrict the follow-up to `portal/internal/uploads/store.go`, Web
  `uploads.go`, `preparation.go` and `creation.go`, with focused tests in
  the existing upload and creation writer suites. Keep the approved
  capacity, retirement, progress, cold-owner and batch behavior.

  1. **A generated wire requires its claim.** Reuse the store's
     `ReferencesInitialUploads` on the effective trimmed text. With zero
     file IDs, reject this store's canonical attachment footer even with
     an empty draft scope. An ordinary prompt, a mention of the heading
     or an unused draft remains plain text. Use the same rule in the
     direct helpers and before the empty-list returns in
     `ValidatePreparation`, `ClaimPreparation` and `ReadPreparationClaim`.
     Reject a fresh UUID before publishing intent. Never parse the footer
     into a selection or change the submitted bytes.

     At `e98233e5` check the raw submitted zero-ID prompt before any
     replay shortcut, even when an old terminal mapping has stripped
     the input. Check retained prompts, frozen goals, handoffs and receipt
     goals against the same selection. For file-bearing preparations use
     one shared, current batch proof of the exact owner, claim and files
     before positive admission and again before each effect after waits.
     Cover local and foreign POST, saved `ClaimPreparation`, Retry, Name,
     worker dispatch and `handoffPreparationLocked` including an existing
     receipt. A saved claim or matching digest alone cannot authorize
     replay. A zero-ID snapshot cannot own that wire. Keep it held
     through cold reconciliation. When counting receipt owners, join
     relevant active reservations from one disk snapshot before allowing
     retention to bind an unbound draft. Never reinterpret an invalid
     preparation as a direct owner, or drop a conflicting live receipt.

     In `confirmDirectCreationRetryUploads` a matching preparation version
     alone cannot authorize an effect. For ordinary New with a generated
     wire require either the exact bound preparation claim (original UUID,
     scope, text, ordered IDs and wire) or the confirmed direct owner.
     Use the existing claim checks and `ConfirmCreationUploads` for current
     slug, epoch, pending or observed binding and ready files. Recheck
     actual custody after waits before CLI start in `initializeCreation`
     and before Web binding, including the early proved-success and
     reconciliation paths. Never let `BindCreation` supply missing proof.
     Preserve `AdoptInitial` for genuine CLI or older-portal completion
     and inherited fork references. Keep upload EX around publication
     and retry admission only. At the effect use the bound claim and
     passive checks without inverting locks or holding EX across the CLI.

  2. **Cold open with unavailable payload.** In `RetainCreations` distinguish
     a missing or observably changed individual payload from invalid
     metadata. First require a unique live receipt, exact submission,
     scope and binding or eligible prepared state, ready records, correct
     IDs, offsets, names and reconstructed wire. Check the private store
     and files root. Only a proven per-file failure such as absence,
     changed size or mode qualifies. Finish the batch's ownership and
     metadata checks before returning a distinct payload error. A later
     contradiction takes precedence. Return without committing a partial
     catalog transaction. Preserve cancellation and durability errors.
     Duplicate owners, invalid directories, uncertain I/O and metadata
     damage stay hard failures. Require every live catalog entry. The
     installed whole-session removal below ends that live dependency.

     During sole cold open defer only that specific error at `initUploads`
     and wherever startup encounters it again while reconciling a ready
     receipt and its saved handoff before compaction or retirement.
     Skip the affected mutation, preserve both records, original request,
     catalog and remaining bytes, and continue checking independent work.
     All hard errors still fail startup. Keep passive status and unaffected
     reads available. Deferral grants no mutation, compaction, retirement,
     positive replay, adoption, cleanup or dispatch. Keep
     DELETE and collection strict on every fresh pass. Hold the batch
     where safe cleanup cannot be isolated. No persisted flag, repair on
     GET or cached permission to proceed. Ready records discard chunk
     checksums (`store.go:345,765`). The format cannot establish whether
     bytes changed with all verified attributes unchanged.

     **Observed files at `8076e90c`.** Binding the scope or publishing
     `ready` leaves the original selection reserved. `currentCreation`
     can do both without compacting the UUID. In `Backend.Delete` use the
     existing final catalog transaction and a file-specific Web check.
     Follow the selected file to its original observed initial claim,
     including through a fork reference. Recheck the exact claim and
     owner against the locked references. For a preparation require the
     sole completed-path `terminal/ready` mapping for that workspace,
     UUID, slug and epoch. Match any retained receipt by ID and binding.
     Confirm the move with `confirmObservedPreparation` and reread the
     same two paths. Active, absent, conflicting or uncertain evidence
     holds deletion. A retired receipt need not be recreated. Take no
     upload EX under runtime SH, metadata flock or operation mutex in
     the callback. Keep ordinary direct deletion, confirmation, idle and
     queue checks and the existing catalog pass count.

     **Cold reconciliation and removal at `18a3fd88`.** One Web decision
     in `preparation.go` covers the original file-bearing Codex New before
     any pause, bind, compaction or retirement. Require a saved exact
     `Handoff`, matching current validated `ready` receipt and original CLI
     completion evidence. Match UUID, workspace, slug, epoch, receipt ID,
     settings, frozen selection and wire. The handoff precedes scheduling.
     A failed later save can leave `running/reserving` or `failed/stopped`,
     including a later pause. Do not require the `handed_off` label or
     change admission of ordinary unbound drafts. A missing or paused
     receipt, changed ownership or contradictory evidence cannot qualify.

     * With live tracking, a predecessor's single-file `deleted` record
       permits only the passive hold above. Require current creation proof,
       exact non-draft binding, original observed claim, complete ordered
       metadata and reconstructed wire, even if the directory is gone.
       Preserve the hold through Close. A tombstone supplies no authority.
     * For each such cold handoff pass the original thread into the one
       catalog batch before deciding where tracking lives. Take runtime
       SH for that decision and through live validation or compaction.
       After exact disk and catalog checks, contention defers just this
       record with no cleanup. A Delete can finish between batch and SH.
       An intact earlier sample cannot settle a later removal.
     * Whole-session Delete moves tracking before the installed
       `uploads remove-session` helper runs. It can erase the entire claim.
       Only for an affected handoff with displaced tracking, use a small
       read-only projection in `session/removal.go`. Reuse private recovery
       candidates, strict lifecycle decoding, completed-removal checks and
       the retained manifest reader. Under runtime SH match one schema-1
       deletion, its operation, workspace, slug, recovery and work/archive
       paths, original tracking device/inode (same-filesystem rename),
       sensitivity, original thread, ready goal digest and sent state.
       Preserve the separate captured Codex targets and their absence
       rules. Exclude live replacements and conflicting journals. Validate
       the catalog once in the existing batch. Accept only the intact
       original before removal or the helper's exact deleted remnants
       or disappearance after removal, including surviving fork references.
       Never infer removal from a missing scope, a new epoch or progress.
       A substring match on a longer slug can be set aside only with
       strict foreign terminal proof for its own valid slug, workspace
       and exact recovery directory. Conflicts and malformed evidence hold.
     * Require identical immutable owner and targets in the delete journal
       and recovery marker, and the original completed-history digest.
       With displaced tracking let R, P, C and D denote `runtime_retired`,
       `tracking_preserved`, `tracking_committed` and `removed`. In
       journal/marker order allow R/R, R/P, P/R, P/P and P/C only with
       intact ownership. [Recovery](https://github.com/aither64/dev-workspace/blob/2216101b/libexec/dev-session#L8601-L8626)
       can advance just the journal to P. C/C can straddle the helper.
       C/D still fences settlement. All these cuts are passive holds for
       the original Delete. To finish the existing `terminal/ready` UUID
       move, the sole cold writer needs proved `removed`, journal clear,
       exact helper removal evidence and the original epoch reproduced
       by **excluding just that operation** from completed history.
       Release SH before entering the existing
       creation then runtime EX path. Recheck the proof and both exact
       versions, with the metadata flock last and no catalog lock held.
       Confirm the normal syncs. The old mapping reads
       `gone`. Ordinary retirement, collection and slug reuse retain their
       own checks. No adoption, rebind, replay or cleanup by this proof.
       Busy or interrupted ownership cannot authorize settlement. Leave
       recovery to its owner. No new journal, Ruby or helper protocol,
       permanent inventory scan or repair on GET.

     In `uploads/store.go`, `RemoveSession` reclaims only IDs owned by the
     exact slug, epoch and thread or eligible bound draft, including an
     interrupted retry. Preserve other scopes and fork references. Keep
     the deleted owner and file rows through automatic compaction until
     scoped unlink and files-directory sync succeed. Then compact eligible
     rows under existing reference rules. Never sweep unknown or unrelated
     bytes from this helper. Only the separately admitted collector may
     sweep. Before **any** reclaim, including unchanged file DELETE, helper
     retry and collection, confirm the current catalog file and directory
     under the final catalog lock before unlink. Skip this extra sync on
     an empty pass. A process-local flag cannot confirm another writer's
     rename. On failure retain retry evidence.
     Batch per pass without new lock order or per-file catalog reads.

     Exercise a second server's confirmed DELETE before and after durable
     compaction, `currentCreation`, failed move and post-schedule save,
     predecessor tombstones and contradictory owner/claim controls. Run
     disposable Ruby Delete through the real command before and after the
     upload tail, interrupt, cold reopen, retry, then verify unrelated reads,
     gone mapping, collection and slug reuse. Cover changed targets,
     epoch, manifest or receipt, another held file, surviving forks and
     failed catalog sync in both writer and observing Store. Preserve batch
     counts. In `cmd/workspace-portal/deletion_test.go` adapt only the old
     test setup to `DirectCreationAttempt` and `RetainCreations` with
     `CreationUploadOwner`. Keep the existing Pi assertions.

     **Delete before the first journal, separate from writer convergence.**
     At `6b67f875`, `libexec/dev-session:8439–8445` writes private
     `recovery.json` first. A lone `prepared/prepared` marker reserves
     the original Delete. Only its normal retry can restore the journal
     with that operation, force rules and targets, including their
     absence. Keep fresh acceptance fenced. An empty allocation has no
     owner. No change to this ordering or the journaled live hold above.

     Intact live tracking can still prove ordinary Ready compaction
     independently. A predecessor file tombstone takes a different path.
     Even at `e2fbae81`, without a journal this reaches
     `holdUnavailablePreparation` in `web/preparation.go:1398–1425`.
     Its `creationReceiptAdmission` rejects pending removal. This is a
     possible cold-start failure inferred from source. After the writer
     fold, implementer2 should interrupt the real Ruby runner
     between those writes in `creation_writers_linux_test.go`, first
     intact, then with the confirmed legacy tombstone. Require unrelated
     status, no replay or cleanup, and one original Delete retry. If
     reproduced, limit any fix to a passive hold of that tombstone in
     `web/preparation.go` and `session/removal.go`. Reuse the existing
     candidate walk under runtime SH. Require one exact original prepared
     marker, live inode, manifest, Ready, claim, epoch and matching captures.
     Exclude later-phase markers without a journal, displaced tracking
     and conflicting evidence.
     Keep `RequireNoPendingRemoval` strict. No healthy-path scan or extra
     catalog pass.

     **Independent Ruby correction for implementer5 when scheduled.**
     The Go fixture starts the shorter Delete before removing its longer
     neighbor, so retry finds a journal. Exercise the reverse order in
     `test/dev_session/deletion_recovery_test.rb`.
     In `libexec/dev-session:8506–8532`, `pending_removal_metadata`
     currently rejects the longer slug before checking completion.
     In the existing locked walk, skip only a proved foreign terminal
     candidate as in `provedUnrelatedRemoval`. Require its own valid full
     slug and exact generated UTC timestamp, slug and canonical positive
     PID basename, private bounded marker, workspace and recovery path,
     unique operation, valid schema and targets, `removed/removed`, valid
     `removed_at` and preserved non-symlink tracking directory. Reuse
     read-only field validation. The journal shape omits `removed_at`
     and `removal_recovery_root` can create or chmod directories.
     Never adopt foreign evidence, lock its slug or rescan history per
     candidate. Keep exact-owner retry and ambiguity checks unchanged.
     Exercise both real Deletes, then a marker-only retry alongside the
     terminal neighbor. Verify distinct histories, unchanged neighbor and
     refusal before effects for pending, malformed, misnamed, duplicate
     or conflicting owners. Cover the shared archive and revive guard.
     Use the existing disposable Ruby lifecycle suite. No format change.

  Extend `TestCreationWriterDirectAttachmentFailuresAcrossProcesses`
  for both receipt-directory sync failure and retention failure before
  catalog write. B must POST A's actual wire through UUID preparation
  with another slug and zero IDs. Assert no B intent, naming, claim,
  receipt or CLI. Exercise an old saved and handed-off zero-ID case
  through replay and retry. Preserve A's exact payload and one original
  dispatch after positive proof. Separately drain all holders, remove or
  truncate one retained file and reopen the sole server. Check affected
  status, another ordinary read, held retry, DELETE and collection,
  unchanged evidence and zero CLI. Pair payload loss with conflicting
  metadata to prove it cannot obscure a hard failure. Keep intact cold
  retry, ordinary text, real preparation and CLI adoption controls.

* **Capacity (2, 3).** In `snajpagent_preparation_linux.go` and
  `snajpagent_creation_linux.go`, finish the text-only wire, provider,
  policy, occupancy and authority checks before the first link. Under
  one `withCreationMetadata` recheck both UUID paths, receipt absence
  and both budgets before publishing either file. Use the existing
  locked helpers without nested flock. Publish and sync the exact schema
  4 first, then its exact schema 6 before unlocking. Keep final rereads,
  handoff and the one-use grant conditional on certain publication and
  continuing admission. A clean capacity loss creates neither record,
  cached reservation nor grant. An actual partial write still holds,
  with no cleanup or replay grant. Keep direct receipt-only acceptance
  and existing replay at capacity.

  In `creation.go` and `creation_store.go` compute the deficit from real
  disk receipt slots including managed and uncached foreign records.
  Avoid the early capped count for an exact deficit. Outside the flock
  retire only enough locally eligible ordinary receipts under existing
  destination, epoch, journal and exact version checks. Count successful
  removals only. Recount under the publisher lock before admission.
  A stale candidate, managed record or peer's receipt is never a victim.
  Test both last-slot orders, clean full refusal then success after
  release, interrupted first link, 511 ordinary plus one managed or
  uncached foreign slot, stale CAS refusal and full-store replay.

* **Browser recovery (4).** Directory sync proves persistence. A foreign
  reader cannot distinguish the failed `running/naming` save from live
  naming. On the draft's API GET and identical POST, keep the existing
  `503 preparation_persistence_unconfirmed` with the exact request ID for
  `accepting` and for foreign running work without a proved handoff.
  Check POST identity before this answer. On the owner, a GET with an
  exact pending but undispatched attempt must also ask for replay, even
  after a successful sync. GET never launches. Only the owner's exact
  POST may finish confirmation and dispatch once. Return success for
  that running attempt only after `preparationWork` records dispatch.
  Keep genuine stopped, failed, handed-off and terminal outcomes readable.

  Preserve passive progress for a browser already on `/creations/<id>/`.
  Its rendered page knows the receipt ID. If needed, send that existing
  ID as a same-origin header on `static/creation.js` status polls and
  check it against the current record in `preparation.go`. Only that
  matching progress read and the HTML page may show a foreign running
  snapshot without asserting draft acceptance. No header confers any
  mutation right. Unmarked requests, including old draft clients, take
  the safe recovery path. Keep `static/preparation.js:recover` and
  `app.js:recoverRequest`. The typed GET failure already resends the
  saved bytes once. A second 503 keeps the UUID, body, scope and files
  locked for the existing Recover button or reload. Never clear,
  redirect or spin on an observer-only reply.

  Mount the real form with tab storage and route its fetches through
  two actual handlers. Lose A's reply at running-directory sync. Send
  GET and replay to B, then use the mounted recovery path with the
  exact POST reaching A. Assert retained bytes until that success,
  one dispatch and navigation, unchanged B custody and no duplicate on
  another retry. Also exercise live progress, changed input, owner GET
  first and owner death. There is no cross-process routing promise.
  If A cannot be reached and all replies come from B, keep the draft
  and drain all compatible openers before sole EX cold recovery. Show
  the original paused attempt and use ordinary explicit Retry. Never
  take over work while any other holder may still be active.

Run small `creation_writers_linux_test.go` cases and the existing mounted
browser tests first. For each of receipt-link sync loss and post-sync
retention failure before catalog write, use real payload bytes. Race a
second process's different-slug POST, identical replay, actual draft
HTTP DELETE and collection. Check the original wire, ID, epoch, files,
one receipt and zero competing dispatches. Exercise explicit retry and
duplicate live owners. Keep wider runs behind these checks and review.
The start control at `bbe01e1b` writes four fields under a destination
lock. Only the fork control has an actual interrupted CLI journal.
Cold recovery may remain fenced by a pending provider operation. Resolve
that operation through its owner and reopen exclusively before retrying
recovery. Clearing the provider fence alone does not promote a passive
opener. Installed exclusion of predecessor writers remains required.

**Independent host release for a clean install.** Apply the
[retained inventory](#retained-native-inventory-for-package-transition-and-unregister)
before `require_profile_transition_sessions!` enters provider/Pi checks
and before `unregister` enters the common unfinished scan. Include
candidate preparation, locked activation and selected forward recovery.
Only verified absence clears this guard. Rescan under transition EX, with
the inherited lock, running package, profile and registered roots checked
after waits. An advisory SH scan cannot grant action. All writers including
boot, close and collection must honor transition exclusion. Hold if a writer
can escape it. A passive probe never takes the Server recovery lease.

Let `W(ns)` mean `userstate.WorkspaceDirectory(stateRoot, ns, registeredRoot)`.
Add these two independent inputs to the earlier union.

- Read `W("portal")/session-preparations/<uuid>.json` and its sibling
  `session-preparation-mappings/<uuid>.json` together with
  [`readPreparations`](https://github.com/aither64/dev-workspace/blob/975bb868/portal/internal/web/preparation_store.go#L410-L475).
  Preserve ordinary schemas 1–3, compact-move, temporary-file, size and
  duplicate-UUID rules. Schema 4 belongs only in active preparations.
  Validate registered name/root, unique active slug, epoch, frozen snapshot,
  selected package/state root and all original IDs. Compare
  `managedReceipt().encode()` to the exact `creations/<slug>.json` bytes
  in Web. A coherent `running/reserving` alone, or with the exact receipt
  before handoff, is an intentional hold. `handed_off/initializing` requires
  that receipt. Retain older standalone schema-6 receipt-only holds.
  A missing required link, misplaced mapping, duplicate or mismatch holds
  as unknown or orphan. No claim, synthesis or completion.
- Enumerate `W("snajpagent-provider-operations")/<uuid>.json` even with
  zero receipts or bindings. Reuse [`primaryselection.Store.load`](https://github.com/aither64/dev-workspace/blob/975bb868/portal/internal/snajpruntime/primaryselection/store_linux.go#L303-L347)
  for the canonical schema-1 record, 64 KiB limit, exact UUID and workspace.
  Inside Go join `Scope` and `Origin` to the historical receipt ID and byte
  digest, epoch, both incarnations, binding revision, native ID, package,
  invocation, supervisor and worker. Unresolved issue, completed, rejected
  and locally unentered outcomes all retain custody. A well-formed operation
  alone is an orphan hold. Never invoke the client, live lookup, catalog,
  provider or save path. Provider UUIDs have their own namespace.

Keep `W("portal")/creations` including compound issuance,
`W("snajpagent")/creation`, `W("snajpagent-stop")/<slug>/<key>.json`,
`session-backends/<full workspace SHA256>`, work/archive, privacy and
lifecycle/drain evidence independently discoverable. Reuse `LoadRetained`,
`ReadSnajpagentReceipt` and `OpenSnajpagentReadyLead` where applicable.
An exact known-slug miss, Pi-only projection or disabled flag cannot clear
the union. Bound enumeration and reject unsafe, excess or unexplained
entries. Emit only the earlier fixed dispositions and phases.

The host owner takes `libexec/workspace-host`, the private runtime dispatch,
new `portal/cmd/workspace-portal/snajpagent_inventory_linux.go`,
`portal/internal/web/snajpagent_inventory_linux.go` and
`portal/internal/snajpruntime/primaryselection/retained_linux.go` with
adjacent tests. Use package-local readers without editing the writers,
`Server.New`, attach or enrollment. Exercise both added namespaces alone,
joined and corrupt beside ordinary records, mixed versions, a racing new
file between SH and EX and a nonparticipating predecessor. Prove refusal
before selection, quiescence or registry changes, zero private output and
zero writes. In the declared shell run focused `Retained|Inventory` Go
tests in those packages and `ruby -Itest test/workspace_host_test.rb`.

**Selected activation corrections before a bridge.** Hold
`c0e46a16eb0af40460e9ce5da598e692a392da1a` on `975bb868`. Correct
the following paths in that isolated host release. Preserve the existing
inventory scope, EX transfer, private result and ordinary recovery owners.

1. **One pending owner.** In `libexec/workspace-host` compute the
   expected `pending_codex_target(candidate, candidate_codex, plans)`
   before selection. In the switch's selected `_activate` run required
   reconciliation and marker checks but leave that exact pending record
   in place on both restart branches. Never replace it with a different
   target on a busy or failed nested attempt. Registration has its own
   exact settled-profile token and no outer switch completion. Keep its
   ordinary reconciliation separate. A missing or changed switch target
   before or after the child returns is an error.

   From child return under EX through `complete_candidate_activation`,
   keep a close-on-exec nonblocking exclusive flock on the existing
   verified private pending file. Match the open inode, name and target.
   A competing reconciler or publisher under transition EX must yield
   before effects if that file is busy. Never wait for its owner while
   holding transition EX. Drop only the transition lock for the existing
   service wait. Close the pending FD on all exits. Process loss leaves
   the original record available to forward recovery. No added lock
   path, schema, process inference or transition lock across startup.

   **Interleaved switches.** The socket wait releases transition EX
   for service startup. A third selection during that wait would have
   to replace the only pending file (`workspace-host:884,4245–4255`)
   before the second can check for late residue. Allow preparation,
   coordination submission and claims. Under EX refuse a busy pending
   file before `start_maintenance_switch` calls controller `prepare`
   (`workspace-maintenance.rb:761–768`). Check again under the worker's
   EX after the readiness wait, before stop recovery, recording drained
   writers or draining (`:860–884`). Guard direct and coordinated
   `activate_candidate` before quiescence, including its failure write.
   Keep the existing claim, cancellation and recovery procedures.

   Split `live_switch_test.rb:606`. A real competing switch yields
   while the second holds the FD. Assert unchanged profile, pending
   inode and bytes, roots and terminal set. After successful completion
   and release a real third switch succeeds. A late hold instead leaves
   the second for forward recovery. Separately force a foreign profile
   or pending replacement during the wait and retain the superseded
   result with no stale clear, restoration or success. This narrows
   overlapping selection without dropping the stale-completion check.

   On reacquiring EX recheck claim, selected profile token, fresh
   registry, plans, services and exact pending identity. Require verified
   empty inventory again before retirement. Remove the `nil` success
   alternative. Keep the existing maintenance readiness and timer gates.
   A late hold leaves the selected profile, roots, operation and pending
   bytes intact. Preserve separately owned preselection failure cleanup.
   Apply the same empty-inventory gate under EX before standalone
   `reconcile-codex` (including `--pending-only`), resume reconciliation
   and `libexec/workspace-maintenance.rb` startup recovery can affect a
   pending target, and again after waits before clearing. Use the actual
   selected generation and caller's valid lock. Preserve the no-record
   timer no-op, current standalone plan recomputation and the existing
   startup-only recovery rules. A standalone caller cannot finish a
   held maintenance operation. No generic clear on a failed check.

2. **Partial tracking.** In `portal/internal/web/snajpagent_inventory_linux.go`
   seal the relevant `work/<slug>` and `worktrees/<slug>` entries as
   well as manifest presence. `libexec/dev-session:994–1009,4024–4048`
   can create both directories before either skeleton or `portal.yml`.
   An unattributed pair, even empty or restored without its receipt,
   is unknown. A matching native receipt with partial tracking still
   holds. Preserve the bare-marker hold. Check either side independently
   when native evidence names the slug. Avoid a blanket veto on unrelated
   lone directories, archived legacy notes or worktree groups. Accept
   ordinary attribution only through an existing validated owner for
   this workspace and slug, such as a matching ordinary receipt or Pi
   binding, with no contradictory native evidence. A path, skeleton,
   journal suffix or parse failure cannot supply that attribution.
   No recursive checkout scan or historical repair.

   For schema 8 use `FindSnajpagentTracking` and
   `matchesSnajpagentTracking(summary, receipt, "prepare"|"ready")`
   with an explicit creating/ready discriminator. Check active work,
   incarnation, goal, privacy and initial-sent bit together. Keep the
   separate issuance, r3 and InputProved join for ready. A creating
   manifest after r3 remains creating. Reject contradictory or inactive
   projections before emitting phases.

3. **Ordinary goal scratch.** In `inspectCreations` account for the
   exact `.goal-<canonical decimal uint32>.txt` basename produced by
   Go `CreateTemp` in `creation.go:1385–1397`. In a second pass over
   the same sealed directory, verify an owned 0600 regular file, no
   symlink or extra links, bounded by `session.MaxMessageBytes`, with
   exact nonempty bytes matching the persisted `Goal` of a validated
   ordinary Codex New or plan receipt eligible for that writer. A
   completed file can outlive the portal before any CLI journal exists.
   Equal ordinary goals need no ownership assignment for this passive
   classification. Unknown name, unsafe or changed file, mismatched,
   truncated or unowned bytes hold. Never print, parse as a receipt,
   remove or authorize work from the goal file.

4. **Prospective registration.** Keep the full selected repeat.
   Under the same current-generation EX use `Registry#register`'s
   validated, sorted result and `Registry#write`'s existing private
   fsynced temporary **before rename**. For this preflight only pass
   that precise registry path and full prospective entry set to the
   executing package's reader. It can then validate a genuinely new
   name/root with its existing `workspaceRegistrationCheck`. Verify the
   original live registry and profile have not changed, the temporary
   still names the exact checked file and the proposed delta is only
   the validated add or same-root replacement. Refuse before publication
   on retained or unknown state anywhere. Use normal temporary cleanup.
   No registration override for switches, arbitrary registry input,
   temporary selection or rollback. Retain the settled registration
   check, live registry reread in selected activation and no-profile
   first-registration behavior.

First run focused disposable tests in `test/workspace_host` covering
real nested reconciliation, no restart and ordinary restart, a timer
during the wait, lost parent, late bindingless schema 4 and provider
orphan, replaced or missing pending, startup recovery and a successful
ordinary pending-only run. Stub system effects only. For register and
same-root `--replace` exercise new and unrelated retained roots, unchanged
registry bytes and zero activation on refusal, plus clean success.
Run Go `Inventory|Retained` cases for empty and skeleton pairs, ordinary
attribution, wrong lifecycle/phase and real `CreateTemp` goal bytes
beside schema 1 with no journal. Include unsafe and near-match controls.
Align `docs/session-archive-recovery.md` with actual retirement and
forward recovery. Keep packaged migration evidence separate.

**First upgrade and lock transfer.** New hosts pass the already held
transition FD through `activate_installed` using `system_env!`'s `pass_fds`
and the existing `inherited_exclusive_transition_file` checks. Preserve
the outer lock through registration, switch and the selected `_activate`
repeat. Verify the mode, inode and per-open-description lock. A supplied
bad FD always holds. Repeat the inventory when `complete_candidate_activation`
reacquires EX after its service wait, before clearing pending state.

[The selected predecessor](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-host#L756-L824)
selects the profile, adopts Codex and installs links before invoking
[`_activate`](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-host#L1356-L1364)
without the FD. Reacquiring EX would wait for that caller. Require the FD
on every strict activation. Keep parent inspection out of admission.
The `975bb868` source fixture covers the earlier guard. The mixed-package
proof below must use the actual selected predecessor.

**First hop from a pre-FD host.** The following controls describe the
reviewed `433ec534` synchronous entry. It requires a negative restart
check, so this installation must use the separate sequence below.
The strict host adds integer `activationTransitionFD: 1` to
`portal/internal/session/runtime-contract.json` with the passing and
checking implementation. It describes the immutable host interface.
The lock itself and a complete inventory are still required.

1. Refuse an ordinary old-to-strict preparation **before selection**.
   [`prepare_profile`](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-host#L659-L725)
   calls the [target's `check-codex --codex`](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-coordination-host.rb#L52-L60).
   In the strict target's `check_codex_command`, when a different package
   is selected, require that selected host's exact FD contract. Give the
   candidate-entry instruction on a supported pre-FD predecessor. This
   also limits standalone diagnostics from that unselected target. Keep
   selected diagnostics, proved first install and compatible upgrades
   unchanged. Unreadable profile, broken link or unknown contract holds.
2. From the exact reviewed composed source and owning session, with the
   required [held machine claim](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-coordination-claims.rb#L468-L489),
   use `nix run .#workspace-host -- switch --source "$PWD" --from-candidate`.
   For this direct `switch` only, after matching the single build output
   to the running unselected candidate, run its same `check_codex` locally
   for every required binary. Preserve bounded diagnostics and registration
   probes. Do not infer direct ownership from `from_candidate` alone.
   [Candidate preparation](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-coordination-host.rb#L376-L386)
   also passes it. No first-hop artifact, bootstrap, submission to
   `activate-prepared`, pending maintenance, worker handoff or old retry.
3. Before any queue or drain and again under candidate generation EX,
   require unchanged predecessor token, source, registry, claim and plans,
   settled maintenance, unchanged Codex and registration with
   [`codex_restart_required?` false](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-host#L2530-L2541),
   and proved empty inventory. Recheck at actual selection. No preservation
   exception for native records. Pass that EX to the selected repeat.
   Normal compatible hosts retain their existing coordinated routes.

**First upgrade with automatic goals.** After the 14:32 UTC restart
checkpoint on 12 December, the selected predecessor **A** is
`/nix/store/20099m0a47krb26fjv5ads45h3svyyp3-dev-workspace-0.2.0`
(derivation hash `069znh463ln5wv44vrknq9l0nxzb8n93`, input
`/nix/store/4lbkpkr1r2ssyrvv8jx4nxqy3wrl0p0v-source`).
Workspace `49f970849be53ef43ee0fe009a910b69bdc6b477` pins
[dev-workspace `3ef0edf7ffd0244c6123289f5d0aab1367e0978c`](https://github.com/aither64/dev-workspace/tree/3ef0edf7ffd0244c6123289f5d0aab1367e0978c).
B's incoming exception is restricted to that exact output. A later
selection requires fresh comparison and qualification before preparation.

**Historical controls.** Maintenance
`155cf6e6-5c0a-44ac-8e81-519a0b80590c` completed at revision 56 with
continuations settled on
`/nix/store/jlvp9jm5d0qygsa8kzy951l7akg0cs0w-dev-workspace-0.2.0`.
Workspace `625033b2059f4eb7fd0ed02f2e0900ed87d9d5c6` selected
[dev-workspace `37a10f0c724a0cb521cd17ce96bd1cfe0715c444`](https://github.com/aither64/dev-workspace/tree/37a10f0c724a0cb521cd17ce96bd1cfe0715c444)
with the same extension `eabf68d87b6a5b966306577697df735627602094`,
Codex and codex-web `662375a61c6dd1618a90571ee9f4a79db5c3aa93` as A.
The installed host including its shebang, maintenance, coordination and
claim helpers and both runtime and coordination contracts match A exactly.
The portal and effective `adapters.confctl.command` changed.

The earlier comparison paired `jlvp9jm5` with
`/nix/store/a2n5s4f2wyrkc4vjbnjp5p5bva1qwz8y-dev-workspace-0.2.0`.
Workspace lock revision `49ee2596` selected
[`74aeec7311fc6829e64ac2f2bfe549753e8a3e82`](https://github.com/aither64/dev-workspace/tree/74aeec7311fc6829e64ac2f2bfe549753e8a3e82)
with extension `39470c64` and codex-web `662375a6`. Both installed
`libexec/.workspace-host-wrapped` files and both pinned sources agree after dropping
only the shebang (SHA-256 `bd8fd2332a3da89906e821523156f6d2e7f2c49896f50e73b5fe9c61a06cfde1`).
`workspace-maintenance.rb`, `workspace-coordination-host.rb`, the claim,
claim-host and execution helpers and the runtime contract match byte for
byte. The contract digest is
`c34b8ea49248c9649baf4efb1ab21e1174400929ce8d54a28cba08739f77d7a5`.
Both point to `3shrjqbc7z9p3afx2p0j7hdklw9klr03-codex-package-0.175.0`.
The packaged coordination and machine-claim contracts and machine
identity policy matched. The coordination catalog selected
`vpsfree:aitherdev` with different `adapters.confctl.command` store paths.
Use fresh effective catalog, source, claim and registration evidence for
each hop. Never normalize paths for admission or transfer old prepared data.
This comparison identifies the inspected files only. It proves neither
an empty fleet nor a mixed-package transition.

With package-dependent reporting arguments,
[`registration_argv_equivalent?`](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-host#L2256-L2290)
requires restart on a changed package even with equal Codex and normalized
argv when either side has `codexAutomaticGoals == 1`. A has switch policy
4, maintenance schema/policy 2 and held completion 1. It lacks
`activationTransitionFD`. Its
[maintenance switch](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-maintenance.rb#L643-L650)
therefore runs even if the startup setting is unchanged.
[Preparation and worker restart](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-maintenance.rb#L739-L810)
retain the selected **source** as protocol owner.
[Go routes control back to it](https://github.com/aither64/dev-workspace/blob/3ef0edf7/portal/cmd/workspace-portal/maintenance_control.go#L72-L100).
A's worker revalidates under EX, drains, stops sources and
[activates](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-maintenance.rb#L859-L901).
It invokes the selected child [without EX transfer](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-host#L1356-L1364).
Neither candidate entry nor queue submission changes that owner. Keep
the restart check. A direct A to strict switch must refuse at the target
probe or candidate preflight before selection.

**Strict source history and predecessor controls.** Implementer5
consolidated `c0e46a16`, `e3da4536` and
`433ec534890de5e912835002b4088c2a90cc43d8` on their `975bb868` base.
Retain the original refs. The `9e3572b2` tree matched
`9fa1a7c47a411544ab97642ae1779d3ef720fe6c`. The 25 changed paths have
no filename overlap with `975bb868..d9615ea5`. At that comparison
`d9615ea5` lacked FD transfer and differed from `37a10f0c` in unregister
and command environment. The maintenance controller and
`portal/internal/maintenance` agreed. The strict replay `8b923a9f`
preserved the 25 blobs. Before sealing either build, preserve the
Daybreak changes from `74aeec73` through `37a10f0c` and
[A's Team and worker settings changes](https://github.com/aither64/dev-workspace/commit/3ef0edf7ffd0244c6123289f5d0aab1367e0978c).
Check the shared `web/server.go`, idle-worker behavior, session template
and style. Preserve published history with the feature owner.

The earlier disposable refusals used `jlvp9jm5`. Repeat both with
`20099m0a` before relying on them. Drive A's real preparation
through the strict target's `check-codex` refusal. Separately show that
the strict candidate rejects the required restart before submission or
selection. Keep the existing ordinary controls.
The reviewed corrections protect pending ownership across waits, prospective
registration and startup recovery. `433ec534` also checks inventory under
EX before recovering an interrupted source stop. These protections apply
when the corrected source executes. A cannot acquire them by targeting B.

**Release two separately pinned steps after the host corrections.**
Use one ordinary intermediate package B, then the strict package S.
Keep B's inbound accommodation out of S. Maintain the same registered
roots, authority and operation directory inodes, selected Codex, startup
setting, ordinary recovery formats and held-completion protocol throughout.
Prove exclusion of incompatible writers before preparing A to B and
maintain it through both operations, waits, recovery and settled S.

1. **A to B.** Retain a separate B source ref from the corrected composition.
   Use the workspace's normal extension and `lib.mkPackage` with its
   default null native selection. Require no native bundle, declaration,
   launch capability or managed writer enabled. B's `libexec/workspace-host`
   accepts the exact A closure above only via B's own direct
   `switch --from-candidate` from the exact clean composed source with
   the owning session's held physical-machine claim. Retain the single
   build-output check and local Codex probes. Reject old direct
   `check-codex` preparation, queued/bootstrap entries, stale artifacts,
   foreign or unsettled operation and a different predecessor. Require
   the actual restart and normal held maintenance. No synchronous bypass.

   Limit B's change to the host and maintenance entry points, focused
   tests and recovery instructions. In `switch` and `prepare_profile`
   route this exact candidate to `start_maintenance_switch` instead of
   taking `433ec534`'s synchronous first-hop branch. Preserve the local
   checks but require a positive restart and held target. Failure to
   submit cannot fall through to direct activation. In B's
   `libexec/workspace-maintenance.rb:start_maintenance_switch`
   just before submitting `prepare` under transition EX, recheck source
   package and token, registry, claim, plans and full absent inventory
   with B's own reader. This hop is restricted to a verified ordinary
   fleet with no prior managed deployment or retained state, all writers
   accounted for and no process able to introduce managed state for the
   whole operation, including the unlocked wait and crash recovery.
   Establish that exclusion independently before submission. A cannot
   repeat a native scan after the wait. An earlier empty scan, a claim
   alone or absence of a current binary cannot establish exclusion.
   If this premise cannot be proved, **hold before preparing maintenance**.

   Let A own the unmodified schema-2 operation, stop, selection,
   pending retirement and restoration. Only B may retain the predecessor's
   ordinary selected repeat without an incoming FD for this exact held
   A-to-B activation. Require the private entry, original operation and
   saved claim, exact source and target, selected token, pending target,
   [`maintenance_activation_target!(held: true)`](https://github.com/aither64/dev-workspace/blob/3ef0edf7/libexec/workspace-maintenance.rb#L709-L735)
   and unchanged ordinary guards before effects. Validate that narrow
   context before `activate` reaches the selected inventory check. Only
   this repeat relies on the proved exclusion throughout A's operation.
   It may neither claim an inherited lock nor run a second blocking scan.
   The held operation keeps generic reconciliation out. This grants
   no lock proof or native action. A supplied invalid FD always fails.
   All other B activations
   require actual EX. Keep the existing outward `activationTransitionFD: 1`
   transfer including from B's own maintenance worker.

2. **B to S.** Require the first operation completed, B settled and
   registered, pending cleared, roots retained and the claim reverified.
   Prepare the second pin afresh via B's ordinary switch. B now owns
   maintenance including re-execution. Use its own reader at preparation,
   after readiness under EX, before any interrupted source stop and again
   before selection. Pass the held FD into strict S. Run the corrected
   selected repeat and post-wait checks before retirement. Any late
   orphan, stale profile, missing FD, unknown
   disposition or change of owner holds. S has no missing-FD branch.
   Keep New disabled. Before a later opt-in prove all old writers drained
   as specified under **Readable destination and installed gates**.

Before selection use the original operation's cancellation and recovery
rules. After selection retain the selected target, original source,
startup grants, pending evidence and both roots. Recover forward through
the selected command and the recorded source worker for that same UUID.
Do not rerun an unselected candidate, borrow a different executor, force
`recover-activation` for an initial install or revive A after selecting B.
Stop on a lost source or unverified recovery scope.

**Disposable proof and pin history.** The host owner extends
`test/workspace_host/{profile_transition,maintenance,commands_and_locks,live_switch}_test.rb`
in the declared shell. Use actual A scripts and real private child,
profile links, EX descriptors and pending files in disposable roots.
Stub machine, device and service effects. Use a fixture claim for both
hops. Verify both source-worker restarts, actual changed-root restart,
missing or bad FD, old direct and prepared refusals, changed plans or
claim, held inventory,
preselection cancellation and postselection recovery at both steps.
Include a late orphan on the strict step and successful ordinary register
and re-registration. In a separate cold S fixture retain the schema-1
declaration and reader with New disabled. Read schema 4 and 6 through
the registered root with zero unissued effects. Require
separate exact packaged mixed-pair evidence before proposing execution.
Single-closure guest pilots and `975bb868` source stubs do not cover it.
Use the exact `20099m0a` package as A. Reject `jlvp9jm5` and
`a2n5s4f2` separately as wrong predecessors. Use A's packaged portal
and effective confctl adapter selection for A to B and B's for B to S.
Exercise real protocol-owner dispatch, held startup and selected repeats.
On B to S include interruption between cutover intent and the source-stop
checkpoint, competing pending-only and
switch attempts, and successful retry after retirement. Use the existing
`TestStartupOnly` cross-language transport as a component check.

Before any real claim, pin and retain **both** composed sources in
separate clean snapshots, with matching locked inputs, output and
derivation identities, Codex link, runtime and coordination contracts,
and protected recovery roots. B must be reproducible and selectable on
its own after S exists. S must exclude B's incoming exception. Require
review and successful disposable A-to-B and B-to-S proofs on those exact
outputs, plus an independently established never-managed exclusion plan.
Restart the comparison if A, either candidate, the registry assumptions
or the machine policy changes. No current source or pilot supplies
these two packaged proofs.

If approved for rollout, preserve each supported runtime ref and composed
source, immutable outputs and recovery roots. For each step update the
workspace's nested `vpsfree-dev-workspace/dev-workspace` input and matching
configuration `devWorkspace` channel, verify effective locks with
`bin/check-dev-workspace-deployment` and keep the app in the user profile.
Record exact heads, locks, closures, operation and mixed-pair results for
whole-history review. S alone cannot receive A's restart activation.
That supported consumer boundary justifies separate pins while A remains
supported. Consolidate unrelated interim pins. No migration, installation,
claim acquisition or default integration is approved here.

**HTTP release after writer review.** One Web owner connects the shipped
form to the existing private tracked worker in a disposable fixture. Use
`portal/internal/web/{server.go,creation.go,preparation.go,snajpagent_preparation_linux.go}`,
`templates/{index,creation}.html` and `static/{app,preparation,creation}.js`.
The fixture supplies authenticated request scope and the existing synthetic
runtime to `Server.Handler()`. Keep the installed producer of this capability
absent. Reuse the current preparation routes, worker and progress UI.

- Keep Codex selected by default. Preserve existing Codex/Pi tab drafts
  2–7, frozen bodies, Daybreak and goal presence on replay. Activate the
  managed option only with matching shipped assets and explicit capability.
  Older scripts currently restore every non-Pi draft as Codex. Use tab
  envelope 8 for `backend=snajpagent` in the same storage key and require
  exact backend restoration. Keep unavailable drafts locked for recovery.
  Do not show a Codex CLI preview for this choice.
- Require the real form's UUID, date and custom short name, direct non-slash
  text, explicit admitted gateway, model and effort. Preserve sensitivity,
  notification presence and omitted versus explicit-false `automaticGoals`.
  Do not inherit the Codex default or promise unsupported notifications.
  Hold selected, pending or unresolved uploads. Preserve an empty ordinary
  draft scope for switching back, submit `uploadScope=` and zero IDs.
  Omit Pi fields, Team and catalog keys entirely. Refuse Daybreak, automatic
  true, subscription, fallback, generated names, plans and forks. The first
  fixture needs a workspace without mandatory Team selection. Where
  `installedTeams.Managed` requires a roster, hold until a real authorized
  starting preset, even Solo, survives the frozen handoff. Schema 4 cannot
  carry it. Never silently discard a required choice.
- Branch explicitly in `createSession` and `preparationForm` before legacy
  direct install, Codex discovery or naming. Accept only UUID-backed
  `POST /sessions`. Require trusted workspace ingress and current creation
  and read grants, origin and maintenance admission. Reuse the transition
  SH from `withCreationMutation`, then upload coordination, `operationMu`,
  creation EX, runtime EX and short metadata flock last. Pass the held FD
  to the locked part of `handoffManagedNew`. Recheck lock identity, registry,
  profile, exact package, scope, deletion epoch, policy and occupancy after
  waits. Leave provider work and launch outside metadata serialization.
- Split synchronous `executeManagedNew` at durable handoff. Return 202 JSON
  or the existing 303 only for confirmed `handed_off/initializing` plus the
  exact original schema-6 receipt. Set `url=/creations/<uuid>/`, backend,
  UUID, receipt ID, both attempts at 1, timestamps and safe phase. Omit
  `initialRequest`, wire, private paths and raw errors from HTML and JSON.
  Register one `preparationWork` owner under the shutdown guard. After
  releasing preparation locks, use the server context and existing worker
  accounting to invoke `runTrackedSnajpagentNew` with the first publisher's
  one-use grant and frozen claim reader. A broken response cannot cancel
  accepted work. No launch on boot, duplicate confirmation or GET.
- On lost confirmation retain the exact stored body and repeat that POST.
  GET by UUID alone cannot prove a second tab's body. Verify the frozen
  input digest before acknowledgment. A mismatched request conflicts.
  A 404 or 503 `preparation_persistence_unconfirmed` never releases the
  identity. A reservation without its receipt stays held unchanged. Exact
  receipt replay may finish only handoff metadata with a nil grant. Never
  recreate a missing config or root from replay.
- For `GET /creations/<uuid>/` and `GET /api/session-creations/<uuid>`,
  authorize before private access, use `readPreparationUUID` and
  `inspectManagedNew`, and handle schema 4 before the generic Pi projection
  in `confirmPreparationStatus` and `preparationStatusFromSnapshot`.
  Avoid `s.creations`, broad scans and host/native probes on polls. Show
  active local work as running. Treat foreign contention as temporary
  uncertainty. Only enable `POST /api/session-creations/<uuid>/retry`
  with the exact receipt and attempt, fresh authority for that phase and
  safe continuation under destination exclusion. No name action or new
  attempt identity. After issuance use same-owner lookup only. Never
  compact a managed handoff into an ordinary terminal mapping.

**Readable destination and installed gates.** Input proof establishes
historical readiness. Publish `ready` with `canonicalUrl=/<slug>/` only
when that authorized destination exists. Until then keep progress held
without a retry that could resend input. Use the existing session template
as a read-only waiting view while the first response is in progress.
Ordinary `session.Find/List` reject schema 8. Route the exact managed
tracking through `FindSnajpagentTracking` and `OpenSnajpagentReadyLead`
and separate positively recognized rows in the dashboard. Preserve holds
on malformed tracking. No ordinary recovery, send, goals or settings.

Apply the [protected two-row contract](#first-protected-new-page-for-the-original-lead).
Use the shared client's `/codex/conversations/<slug>/thread/page` with
the existing opaque `X-Workspace-Conversation-Scope` pattern bound to the
incarnation, generation and policy revision. Suppress the ordinary lead
`/api/sessions/<slug>` override and 404/501 legacy thread fallback on
this view. Require current audience authority, exact sensitive marker or
proved ordinary absence, original live owner, `PinJournal` and
`ProtectedSource` through the publication barrier. Return no rows on
revocation, replacement or uncovered history. Native `d9428ff7` includes
the protected v2 writer and reader tested with Go `16753d59`. The installed read grant,
helper pairing, Go publication and browser composition still need proof.

The [installed declaration](https://github.com/aither64/dev-workspace/blob/975bb868/portal/cmd/workspace-portal/snajpagent_new_linux.go)
and `EnableInternalSnajpagentCreation` support private dependencies and
retained decoding. At [`16753d59`](https://github.com/aither64/dev-workspace/blob/16753d59/portal/cmd/workspace-portal/main.go#L1051-L1053)
the declaration supplies this flag. Setting it false sends [schema 6](https://github.com/aither64/dev-workspace/blob/16753d59/portal/internal/web/creation_store.go#L825-L836)
to the ordinary parser and [schema 4](https://github.com/aither64/dev-workspace/blob/16753d59/portal/internal/web/preparation_store.go#L475-L490)
refuses startup. For the unprovisioned New-only case disable new actions
by turning off `new.gatewayTextV1`
while retaining the schema-1 declaration, paired app and internal reader.
After [paired provisioning](#one-durable-managed-delivery-record) use
schema 3 read mode instead.
Require an independent action check at every installed write entry. Test
cold startup, held reservations, status and authorized reading with that
combination and zero unissued effects. Keep unsupported readers closed.
Withdrawing all private dependencies while records remain needs a separate
passive-reader release. No history component may enable creation.

Before explicit operator opt-in, prove predecessor writer exclusion under
transition EX even when `codex_restart_required?` is false. Use the clean
guest cutover below for a first installation. Preserve the separate
first-upgrade rules for an existing profile.

Use the [managed startup and first input contract](#managed-startup-and-first-input)
below. Subscription enrollment, fallback, live provider switching and
worker-visible uploads remain separate from this text case.

**First release for the installed Nix command.** The diagnostic guest stopped
before host inspection. At [975bb868](https://github.com/aither64/dev-workspace/blob/975bb868/nix/snajpagent-runtime-host.nix#L93)
the module selects `${config.nix.package}/bin/nix-store`. The generated
`bjrwqibk…` declaration from `v4hy6zy0…` names output `i4bv0lvk…-nix-2.34.8`.
Its `bin/nix-store` points to `nix`, whose direct target is
`/nix/store/b8y93ncn8bqndj3iid6lla4hvjhhy9ps-nix-2.34.8/bin/nix`.
The [same-directory test](https://github.com/aither64/dev-workspace/blob/905f0f44/portal/cmd/workspace-portal/snajpagent_new_linux.go#L133-L141)
rejects this valid selection for both attach and New.

Change only `verifySnajpagentNewPackage` and focused tests in
`portal/cmd/workspace-portal/snajpagent_new_linux{,_test}.go`. Keep
the direct and same-directory cases. For the additional case check
both raw links exactly as above, with variable store outputs A and B.
Require a literal first target `nix`, a canonical absolute second target
matching `snajpagentStoreProgram(target, "nix")` in a distinct output,
real root-owned non-writable output and bin directories, and a final
root-owned non-writable regular executable. Require full resolution to
equal the second target. Preserve the root declaration check on load
and recheck. Keep the declared `A/bin/nix-store` as command and `argv[0]`
for multicall dispatch. No command execution for admission. Keep
`snajpagent_new_root_linux.go`'s daemon arguments, no-build registration,
exact indirect link and unique query match unchanged.

Test both old forms, the generated chain and refusal of a direct foreign
link, mutable hop, third link, relative escape, wrong basename, missing
or non-executable target. Verify the retained command spelling and root
checks in the disposable installed proof. Preserve `df42e495`'s separate
`loadServeSnajpagentNew` callback when sequencing the shared file. No
module, declaration, package selector, GC root or receipt change.

**Installed browser authority and landing at [905f0f44](https://github.com/aither64/dev-workspace/commit/905f0f440bd74198674834e8e467b18839d76c48).**
The first Web release after the command fix and publication correction
`6935b878de695524ffd0400233daa9128e058e2e` is the read-only destination.
Give one owner the Web, command and discovery changes below before the
form owner takes `server.go` and `static/app.js`. Prove it against an already
accepted original lead with creation disabled. Then join the reviewed
writer and startup packages to the existing New form. Keep this order so
a successful POST always has an authorized destination it can reach.

1. **One workspace audience.** [nginx](https://github.com/aither64/dev-workspace/blob/905f0f44/nix/host-module.nix#L637-L678)
   authenticates the shared operator over HTTPS and strips Authorization.
   The [router](https://github.com/aither64/dev-workspace/blob/905f0f44/portal/cmd/workspace-portal/router.go#L82-L127)
   redirects aliases and proxies the canonical Host to the registered
   private portal socket. Support this installation only where every
   ingress is authenticated or confined to that trusted operator.
   Preserve existing access to ordinary and sensitive sessions. Web
   receives no individual login, account roles or logout notification.
   A forwarded identity, Origin, scope or UUID cannot establish access.
   Per-user revocation is unavailable. Changes to the trusted perimeter
   require quiescing admitted work before cutover.

   In `cmd/workspace-portal/{main.go,router.go,snajpagent_new_linux.go}`
   bind the installed services to `run_portal`'s fixed registry, socket,
   canonical HTTPS BaseURL and trusted aliases. Extend the managed check
   with `loadWorkspaceRegistry`. The existing `workspaceRegistrationCheck`
   compares only name and root. Verify those plus hostname and the exact
   alias set under current transition SH, with `requireRegisteredWorkspace`
   checking the FD. Require the canonical request host and the existing
   exact trusted Origin for mutations. GET may omit Origin. Reject an
   untrusted or ambiguous value. Preserve maintenance and profile checks.
   Apply that common admission before managed form choices, confirmation,
   progress, landing and page access. Recheck after waits and at final
   publication. Use the existing receipt and runtime checks for each
   destination. Return a generic hold on indeterminate scope.

   **Operator actions, 4.** In the installed Linux router and
   `servePortal` bind authority to the live Unix peer per connection.
   Use kernel credentials, stable process identity and exact service
   cgroup. The authenticated router accepts nginx.service ingress only.
   Require that selected `workspace-portal` in `workspace-router.service`
   for the proxied path. A direct operator CLI must be the selected
   forwarding executable under the trusted operator account in the
   portal's host mount namespace, outside managed worker units. Compare
   pinned namespace identities. Installed workers have private mounts.
   Ordinary tmux and sudo callers need no logind session scope. Recheck
   at effects. Hold absent or ambiguous proof, including an older router.
   Keep the same request-bound check for Team, IRC, managed operator
   Communication and other operator-only grants. Preserve separate consent,
   Host, Origin and operation checks. No header, environment, UID, TTY or
   attachment grants the role. Report still requires the bound FD 4 actor.

2. **Wire readers separately.** In `serve` keep the internal 4/6 decoder
   enabled for either valid installed declaration. In `web.NewContext`,
   before `piConversationHandler`, construct the private protected
   history runtime from the admitted host state root and helper. Give
   the issuer one private check of the exact app and native executable.
   The isolated Web fixture on `d9615ea5` may inject this check. Absent
   or failed means no grant. Keep the redaction fixture mutually exclusive.

   In the installed command run the read capability check after
   `verifySnajpagentNewPackage`. Under common admission require the
   original selected immutable app, its supervisor marker and its
   [managed New marker](#managed-startup-and-first-input). Match the
   direct `bin/snajpagent` link to the same resolved store executable
   used by the worker and helper. Share the [supervisor's marker reader](https://github.com/aither64/dev-workspace/blob/806a9eaf/portal/internal/snajpruntime/supervisor/supervisor_linux.go#L104-L125).
   Recheck that pair for landing, page resolution and final publication.
   No probe on GET or configurable executable, revision or proof override.
   Schema 1 with verified ingress and that pair supports cold retained
   reads with actions off. Schema 2 selects new actions only. Keep the
   existing supervisor check for the declaration. Decoding 4/6 requires
   no managed New marker, grant or worker commitment.
   Reopen the declaration via `CheckAuthority`. On a declaration change
   stop serving the old grant and reopen Web under the new authority.
   Keep unsupported records held without ordinary decoding or repair.

   **Independent read composition after `03518ea4`.** Implementer5 can
   wire schema 1 before the writer or form. Only the trusted `serve`
   composition supplies `CheckHistoryPair` on `SnajpagentNewServices`. Capture
   the verified app and direct native target. Under the reader's transition
   SH recheck `CheckAuthority`, the exact registered audience above and
   the pair using `fc578d86`'s marker reader. In `web.NewContext` supply
   that check, state root and helper to the existing private `protected`
   services. Leave the issuer
   absent without qualification. Keep `openMounted`'s host and source
   substitutes private. In `openProtectedHistoryLead` require the nonempty
   commitment below for installed grants. The generic retained reader
   also accepts genuine legacy stages. Test absent marker, legacy stage,
   changed registration and late pair loss through this command path.
   Positive installed proof needs the final dual-qualified output and
   an original committed worker on it. Neither the fixture callback nor
   the factory's scratch run supplies those.

   For `inspectManagedNew` and reads use common authority independently
   of `requireSnajpagentCreationAdmission`, which currently also selects
   a provider. No enrollment, model query, wire rendering, root registration,
   launch or controller on progress or history GET. Correlate the
   rendered progress GET with `X-Workspace-Preparation-Receipt`. Preserve
   the [writer recovery rules](#authenticated-new-through-the-existing-preparation-workflow)
   for draft replay. Suppress slug and destination until the exact ready
   join below. In `static/creation.js` a paused state alone must never
   offer managed Retry. Add optional `canRetry` to `preparationStatus`
   for that proved case only and recheck on POST. Action off leaves
   only status and reads in the browser.

3. **Issue only on landing.** In `server.go:sessionPage` select the
   positively identified managed lead before ordinary creation or session
   rendering. Under transition then runtime SH join `LoadRetained`,
   `ReadSnajpagentReceipt` and `OpenSnajpagentReadyLead` as in the
   [two-row brief](#first-protected-new-page-for-the-original-lead).
   Share this historical check with the ready progress projection.
   Require exact active sensitivity evidence, epoch, receipt ID and byte
   digest, r3, both incarnations, original owner generation and proven
   input. For the installed issuer require a nonempty `ManagedNewV1`
   on the original worker and the [stage and commitment join](https://github.com/aither64/dev-workspace/blob/806a9eaf/portal/internal/web/snajpagent_retained_linux.go#L112-L128)
   to the schema-6 operation and wire digest. That join is conditional for
   older passive custody. A marked package cannot upgrade an earlier worker.
   Issue only for that read-only shell. No transcript or prompt
   in its HTML. The page request separately proves the live idle writer.
   A busy writer may leave the shell waiting without revoking its audience.

   In `snajpagent_history_linux.go` index the private grant by registered
   workspace and slug. Reuse an identical audience across tabs. Bind the
   above facts and execution handle to the immutable installed read policy
   for this Web lifetime. Give a replacement a fresh random scope and
   policy revision. Keep grant slots bounded by the existing warm helper
   budget, one protected lead per slot. Retire the oldest before reuse
   at capacity. Serialize changes with `grantChange`. Use the write side
   of `publication` in `replaceHistoryGrant` and `retireHistoryGrant`.
   Compare the exact entry in `currentHistoryGrant` and the page's final
   publish callback. After failed revalidation retire only the
   observed entry on changed authority, privacy, lifecycle, replacement
   or invalid custody. Retire all on authority withdrawal or `Server.Close`.
   Cancel and join retired pools outside publication. Never upgrade a
   held read lock or let an old request remove a successor. Workspace
   and visibility writers still need their respective EX locks across
   processes. Cold Web requires a fresh landing, even at the same URL.

   At the existing shared dispatch in `pi_workflows.go` reserve the
   managed opaque 64-hex scope for the exact lead page GET before any
   legacy fallback, including after slug reuse. Preserve Pi's distinct
   scope format. Require one header, no query or member. Reauthorize
   the request and attach the server's current grant to its private
   context. Never mint one here. An ordinary lookup error cannot select
   a backend. Reuse `protectedHandler`. In `resolveSnajpagentProtectedHistory`
   run common admission under transition SH before loading the binding,
   then recheck in the receipt callback through final publication.
   The [installed server](https://github.com/aither64/dev-workspace/blob/905f0f44/portal/cmd/workspace-portal/main.go#L1060-L1123)
   runs `http.Server.Serve` over Unix HTTP/1.x behind the Go router.
   The local flush rule above applies through `readDiagnosticWriter`.
   It ends at the Web connection, with no proxy or browser receipt claim.

4. **Reuse navigation and display.** Keep `sessionURL` and
   `window.location.replace`. In `session/{manifest,catalog}.go` separate
   strictly decoded schema-8 slugs during existing discovery. Keep duplicate
   and malformed entries held and ordinary `Find` strict. Feed only ordinary
   summaries to existing recovery and enrichment. In `index` and `indexStatus`
   add minimal links for freshly authorized ready leads outside the shared
   status cache. Never cache grants or start helpers for the dashboard.

   **Work links at `03518ea4`.** In `web/snajpagent_history_linux.go`
   discover before locking. For this optional batch try transition SH
   once, then each existing runtime SH once, skipping archived or busy
   entries independently. Expose `acquireRuntimeLock(nil, …, false)`
   through `session/authority.go`. Reserve time for final checks within
   the 200 ms budget. Stop adding candidates before consuming it. Check
   common authority once on entry and afresh before publishing under
   the same SH. Keep exact per-lead checks and final revalidation under
   each held lock through flush. Drop only the affected lead on local
   failure, all links on common uncertainty. Release before ordinary
   fallback. Work neither looks up nor retires grants. It must never
   wait on another publication or helper shutdown. Landing and page
   admission retain their full rechecks and retirement duties.

   Add a local Work-only check in `maintenance/admission.go`. Reuse
   `Startup` and strict current pointer, profile and operation validation
   from `store.go`. Require terminal status or proved absence. With no
   pointer, use a bounded directory read to prove no possible operation.
   Extra history without a pointer, ambiguous absence, older ownership
   or overflow withholds links. Never call `Active`'s historical scan or
   owner subprocess here. Keep explicit reads and recovery unchanged.
   Test real missing-pointer stores at two sizes and a blocking old
   owner. Require zero spawns and bounded common reads independent of
   lead count. Race a good lead with runtime EX in either order and
   withdraw common authority late. Ordinary Work must still render.

   In `session/manifest.go:missingTrackingCompanion` apply discovery's
   hard missing-state/plan rule to exact native tracking too. A present
   incomplete archive must block its active twin even after warm discovery.
   Test landing and scoped reads. For a valid protected page request
   after ingress, distinguish a missing or mismatched grant with the
   existing 404 and code `conversation_scope_retired`. In `static/app.js`
   capture that code before shared error handling. Clear
   rows and fence stale replies. On explicit Retry after expiry or cold
   restart navigate once to the canonical `/<slug>/` for fresh admission.
   No scope in the URL, automatic reload or legacy request. Keep transient
   same-scope retry for bare 404 or busy. Exercise both cases with the
   mounted client.

   Use `templates/session.html` and the existing transcript display in
   `static/app.js`. Branch before ordinary client setup. Pass the shell's
   `ConversationScope` only to same-origin `threadPage` with no cursor.
   Use `createConversationSync` with events disabled and the existing
   connection notice and retry. With [codex-web 662375a6](https://github.com/aither64/codex-web/blob/662375a6/conversation/assets/conversation.js#L406-L431)
   give `readTranscriptPage` a page-only adapter whose legacy method
   fails locally. Apply only the current two-row exhausted page through
   `createTranscriptHistory` and the shared entry renderer. Cancel stale
   reads and clear the view on invalidation, navigation or loss of access.
   No ordinary message receipts, settings, activity, older pages, composer
   or write controls. A held first answer may refresh this page only.

5. **Connect New last.** After the writer, launcher and actual-client
   releases, one Web owner joins the form and installed admission below.
   Reuse `renderCreationBackend` and `loadModels` with the one declared
   gateway and `/api/models?provider=…`. Ignore late responses from another
   selection. Derive action permission only from the rechecked schema-2
   opt-in, read capability and predecessor drain. Borrow the actual SH
   descriptor from `withCreationMutation` for the locked handoff. Its
   200 ms deadline bounds acquisition only. The accepted worker reopens
   authority under its own locks and reads `readManagedNewWire` from the
   frozen claim. Keep the issued lookup branch separate. A workspace
   requiring a Team still cannot opt into this first form.

**Evidence for release.** Extend `preparation_browser_http_test.{go,cjs}`
and `TestManagedNewPrivateWorkerAndHistoricalReplay` together. Drive the
shipped serializer through real HTTP, response loss, two tabs, cold and
foreign progress, retry and shutdown. Assert exactly one provision, host,
worker and input, zero losing effects, correct sensitive and ordinary scope,
and zero disclosure on stale or denied reads. Check disabled/old assets,
ordinary Daybreak replay and optional preferences. In the repository shell
run `go -C portal test -mod=readonly ./internal/web -run 'SessionPreparationShippedBrowserHTTP|ManagedNew|CreationWriter|Daybreak'`
and the existing Node draft and progress tests. For the read release
extend `TestSnajpagentProtectedHistoryAdmissionAndColdRead` and the HTTP
transport cases with the mounted issuer. Check two slugs and two tabs,
ordinary coexistence, wrong host or alias set, duplicate header, slug
reuse, late revoke and no legacy call. Exercise a cold schema-1 reader
over 4/6 with zero new actions. Use the existing command and session
tests for declaration and mixed catalog behavior.

After review, use one actual browser form through nginx, router and the
Unix listener in a clean registered guest without mandatory Team selection.
Require unauthenticated refusal, alias redirect, real confirmation and
progress, canonical navigation, one synthetic gateway response request
and two masked rows with stable IDs. Compare the original owner and
committed input during CLI attachment and after Web restart with actions
off. The prior header must fail. Reloading the same URL reissues scope
without another provider request. Keep enrollment-positive, wider history,
IRC, site pin and rollout evidence separate.
The earlier `d6a82d25`/`9a88` pilot used fixture authority and redaction.
It supplies no installed browser or protection proof.

#### Managed startup and first input

**Decision.** Add a fresh-only Linux entry for the original named lead.
Keep the [Go PTY frontend and parentage checks](https://github.com/aither64/dev-workspace/blob/7953d0b3/portal/internal/snajpruntime/ownerlaunch/launch_linux.go#L66-L173).
The [public native child](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/app.c#L9286-L9319)
receives `report_fd=-1`. It cannot qualify [the initial request](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/app.c#L610-L631)
or [protected response](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/app.c#L6149-L6167).
The [older private owner](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/app.c#L9391-L9440)
reports startup but omits the explicit config and immediately retires its
frontend. The real `d9428ff7` and Go `16753d59` fixture proved two protected
rows through that private path. Keep the public PTY pilot as launch, custody
and detach evidence. Neither fixture establishes installed New.

**Frozen private startup contract (`53d6feb3`).** The paired launcher
depends on the whole contract below. Transfer site-specific choices only
with the [corresponding consumer checks](#remove-policy-coupling-before-expansion).
A single native owner takes `src/main.c`,
`src/app.c`, its headers, `src/app_lifecycle.c`, `src/ui.{c,h}` and the
bounded config read in `src/config.{c,h}`. Coordinate `app.c` with the
protected writer and IRC owners. Extend `design/session-view.md` and
the existing PTY, SV/1 and history fixtures. Use a reviewed successor
containing the protected v2 writer. The earlier `d9428ff7` lacks this entry.

```text
--internal-managed-new-v1 --dotdir D --config F --auth-dir A --name NAME --config-sha256 H --initial-sha256 C
```

- Accept only this form, an actual startup socket on FD 3 and a working
  terminal. Use the private owner peer and close-on-exec checks, explicit
  canonical paths, valid name and two lowercase 64-hex values. Require
  native session and SV/1 support. No prompt, resume, bare-owner fallback
  or general CLI parsing. `H` covers the exact private INI bytes read
  [before parsing](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/config.c#L1654-L1681).
  Check them in that read, before opening providers or creating the
  session. Require the workspace auth directory open, the frozen gateway
  selection, no fallback, exact counting off and IRC disabled. Use the
  approved work root for cwd and HOME. Keep the startup policy immutable
  across reload, attach and detach. Reject a changed snapshot or a
  command that would switch the managed session or start a resumed owner.
- Use `snag_session_process_start`. Close the report FD in the frontend
  parent and retain its ordinary connected terminal loop. Only the child
  passes FD 3 to `run_owner`. After the listeners, policy and actual
  session are ready, send one existing [SA/5 READY](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/app.c#L8602-L8617)
  with the exact 32-hex session ID and close. A startup error gives no
  grant. Discard private diagnostics. Keep the child's own PTY, writer,
  SV/1 and `terminal.sock` alive in the original unit after detach.
  Leave standalone, existing private owner, VM and FD attach unchanged.
- Latch automatic goal maintenance **off** before any work can run.
  Publish integer `managed_new_off_v1: 1` in the inner SV/1 state only
  from this effective mode, starting with the first observation. Leave
  it absent elsewhere. Refuse [model create, rewrite and resume](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/app_lifecycle.c#L606-L693)
  at dispatch and guard the event and re-arm paths. Tool visibility
  alone is insufficient. Neither initial prose nor a model or peer command
  grants manual authority. Preserve status, safety pause and existing
  guarded completion/blocking. After the initial commit, preserve manual
  `/goal` and `/state goal` through the same command guard. Only an
  admitted operator's direct start/resume may arm manual work. Distinguish
  the attached operator command from a model tool or relayed command at
  dispatch. A generation alone proves only control. Recheck manual
  authority and the active set at [actual continuation](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/app.c#L8015-L8022).
  Hold dispatch on pending policy, lost authority or Stop. If the
  operator grant cannot be proved, retain the hold and limit the fixture
  to the first direct turn. The off flag confers no execution rights.
  No automatic-on setting or budget implementation in this release.
- `C` binds the first input without putting the prompt or operation ID
  in argv. Use SHA-256 over the concatenated ASCII lowercase hex values
  `InitialOperationID` (32) and `WireSHA256` (64). Until durable admission,
  allow observation and control negotiation, and only that controller's
  matching plain direct `submit` for work. Reject independent `send`,
  terminal input, commands, queue, steering, captured content, provider
  changes and autonomous dispatch. Recompute from the actual request ID
  and exact text at admission. Require a fresh idle session with no prior
  input, pending work or active goals. [`commit_input`](https://github.com/vpsfreecz/snajpagent/blob/d9428ff7/src/app.c#L760-L768)
  currently passes generation zero. For this first input carry the
  originating nonzero `input_attachment` through the existing
  `snag_ui_view_admission_acquire` check and journal commit. Consume the
  gate only on durable `input_received`, even if presentation fails.
  Keep the original receipt and v2 writer attribution. A stale idle read
  cannot authorize a different event.

**Manual goal correction on `698ed4e1`.** The response check at
`src/app.c:6889` comes after capacity compaction. The transport can
also retry a 503 without returning there. Keep each managed manual turn
bound to its explicit start or resume and that nonzero attachment
generation. Preserve this attribution through a closing response after
block or completion. A changed active set cannot silently convert a
goal request into a direct turn.

Use the same effective manual check before compaction and response
decisions, after pumping input and retry waits, and immediately before
each attributable provider attempt, including smaller-source retries.
`src/provider.c:396–400,690–720,779–846` already pumps before driving
curl. Use `src/app_provider.c`'s pump and retry callbacks on both
response and `src/app_compact.c` paths. Keep retry preference separate.
On detach, changed generation, Stop or unproved authority take the
existing interruption or hold path. No new request or cycle, even on
passive reattach. A fresh explicit start or resume can arm new work.
Keep local closure of admitted output possible. Never hold a UI lock
across network waits. Preserve the committed direct turn after detach
and ordinary retries.

Before qualifying this package, extend the native managed fixture and
`design/session-view.md`. Admit a manual turn while attached, confirm
detach before releasing a fake 503 and count zero further attempts
through backoff and passive reattach. Force lease loss before compaction.
Keep positive attached manual start and resume, detached direct input,
ordinary retry and the clean first-page control in separate cases.
No accounting, policy-setting or wire change.

**Go launch and package.** One owner takes `ownerlaunch/{launch,process}_linux.go`,
`supervisor/{supervisor,workers,worker_server,worker_records}_linux.go` and
`sessionview/state_linux.go` with focused tests. Add an omitted-by-default
`managed_new_v1` string containing `C` to `WorkerRequest` only for the
proved fresh lead Start. The immutable stage digest, continuation and
attempt already bind the complete request. Validate the new field in
`sessionlaunch/controller_linux.go` and join it to the original receipt
on the Web custody read in `snajpagent_retained_linux.go`. Preserve the
v1 outer frame
and literal older bytes. [Canonical re-encoding](https://github.com/aither64/dev-workspace/blob/7953d0b3/portal/internal/snajpruntime/supervisor/worker_wire_linux.go#L173-L182)
makes old readers refuse the extended stage. Refuse malformed, member,
Resume and mixed-mode requests. For this mode an existing attempt is
Inspect-only. Never promote uncertain startup via `VerifyDetached` alone.
Keep v2 member and existing unmarked paths unchanged.

Pass `C` and the request's config digest to the private entry with the
existing [per-attempt frozen config](https://github.com/aither64/dev-workspace/blob/7953d0b3/portal/internal/snajpruntime/supervisor/workers_linux.go#L180-L224),
fixed app executable and bootstrap auth path. Use a fresh Unix stream
socketpair, child end in `ExtraFiles[0]`. Close local duplicates promptly.
Under the existing launch deadline require one bounded exact READY and EOF,
matching the sole new session and the attached child of the launched
frontend. Verify both endpoints, writer, UID, boot, PID/birth, executable,
unit cgroup and positive off state before success. Detach and reap only
the frontend and reprove the same detached owner. Failure after Start is
uncertain. Preserve the attempt and any established identity. No blind
kill, public retry or second worker.

**Launcher correction for [806a9eaf](https://github.com/aither64/dev-workspace/commit/806a9eafef8fbed21834d7613a369e35e612dc19).**
Implementer3 owns these two fixes on `a79a6271` plus the isolated launcher.

1. Extract the pure [stage calculation](https://github.com/aither64/dev-workspace/blob/806a9eaf/portal/internal/snajpruntime/supervisor/worker_stage_linux.go#L34-L43)
   once in `supervisor/worker_stage_linux.go`. Use it for publication
   and expose the v1 lead reference calculation to `sessionlaunch`.
   Validate host and request, encode the same schema, `WorkerHost()` and
   whole request with `workerJSON` including its newline, and compare the
   complete reference. Replace the conditional `MatchesManagedNewStage`
   and loose `workerRefMatches` checks. Require this equality at staging
   and in `continuation.validate` from `WorkerIssued` onward for **every**
   lead, even with an omitted mode. This covers checkpoint, load, Inspect,
   Continue and generic `OpenLead` without opening a stage file or socket.
   Preserve literal old v1 bytes and v2 member staging. In Web's
   `snajpagent_{retained,history}_linux.go` also compare any managed
   commitment to `C` from the accepted receipt. A self-consistent stage
   alone cannot prove that text. Keep the installed issuer's stronger
   nonempty requirement. Hold mismatches without rewriting evidence.
2. The [rename precedes directory sync](https://github.com/aither64/dev-workspace/blob/806a9eaf/portal/internal/snajpruntime/supervisor/worker_records_linux.go#L108-L124).
   A visible Ready and even mutation generation can survive a failed sync.
   For the one managed lead keep a single immutable success witness in
   the original `workerServer`. Publish its exact v1 reference and Ready
   receipt atomically inside the mutation only after `launch` succeeds
   through directory sync, before returning the reply or reopening Inspect.
   The server already spans this one supervisor invocation. Keep checking
   the staged request, exact bound attempt and unchanged even generation.
   Return grant-bearing managed Ready only on equality with that witness.
   A missing or mismatched witness holds with no Ready reply. Never seed
   it from disk, a second Start, `InspectWorker` or `VerifyDetached`.
   Raw file inspection and errored launch results confer no grant.
   Keep Pending, Unknown and Refused non-authorizing. An exact lost reply
   after success remains recoverable on this supervisor after Web restart.
   A failed sync or lost supervisor holds for original-attempt reconciliation.
   No file repair, recurring fsync, new durable metadata, native call or
   change to ordinary and v2 recovery.

Replace invented lead digests in `sessionlaunch/controller_linux_test.go`
and Web composition fixtures with canonical refs. Exercise dropped mode,
changed commitment with both original and recomputed digest, wrong host
or digest through generic custody and Web, and a real unmarked stage
after removal of its source file. Inject directory sync failure after
the Ready rename. Assert visible bytes, held exact Inspect after mutation,
one launch and no `LeadProved`, binding advance or input. Contrast a
successful original sync with a lost reply. Race inspection against
publication and keep ordinary Resume and member controls. Run focused
supervisor, sessionlaunch and Web checks including the concurrent case
under `-race`. Scope public `--name`/`--resume` and detached reconciliation
in `ownerlaunch/README.md` and `supervisor/README.md` to legacy use.
Document the private marker, Inspect-only recovery and
[native session view](https://github.com/vpsfreecz/snajpagent/blob/851f73aa/design/session-view.md).

**Order withdrawal with each dispatch.** On `fc578d86` the admission at
`controller_linux.go:302,370` precedes a durable checkpoint. Neither that
sample nor passive Inspect reserves a send. The installed worker keeps
`withSnajpagentCreationControllerLocks`'s transition SH, creation EX and
runtime EX from fresh admission through the bounded calls and replies.
Require the matching transition EX for profile, registration and workspace
grant changes. Destination changes use the existing runtime exclusion. An earlier
withdrawal blocks issuance. A waiting writer takes effect after release.
The [system declaration](https://github.com/aither64/dev-workspace/blob/d9615ea5/nix/snajpagent-runtime-host.nix#L79-L95)
is an `environment.etc` file. Its replacement does not take this lock.
Repeated reads cannot serialize an independent replacement. Require an
ordered change under transition EX or full quiescence and drain for
legacy deployments. Keep schema 3 on withdrawal after
[provisioning](#one-durable-managed-delivery-record).
A system rollback from read to write could silently
restore both actions on restart. Admit only the intended system generation
and exact declaration, including on boot and restore. Exclude independent
activation, automatic rollback and stale boot selections. No file check
can detect simultaneous loss of the declaration, record and store on
an otherwise clean workspace. Without that control keep paired use off.

For either mode change close ingress and command admission, persistently
mask and drain as in the clean guest below, including the discovery
helper's own SH. Hold both EX locks across replacement. Verify the same
profile, registration, locks, base fields and provisioned state. Release
before restarting the selected unit. Prove its fresh invocation, actual
mode and original custody before reopening. Keep the gate closed across
interruption or reboot, reacquire both locks and reconcile actual state.
Recover to paired read under that procedure. A lost owner stays held.
The guest's schema-1 recovery applies only before provisioning. A sent
command may complete after a lost reply. Never resend it.

For a concurrent New confirmation, implementer5's local witness lasts
only from the accepting worker's exact receipt and read recheck under
transition SH and creation/runtime EX until **before** any lock releases.
Match server, UUID, attempt, original grant and receipt digest. The observer
holds its own transition SH, `operationMu` and the witness mutex through
the bounded handoff proof and fresh read check. Confirm only the same
durable body and receipt, with no grant or dispatch. Clear on exit. Never
carry the witness across Close or restart. Archive, delete and revive can
hold the same locks before publishing a journal. Foreign contention stays
temporarily unconfirmed (503) pending a later locked replay.

1. **Go controller first, implementer3.** In `continueHost` and
   `continueLead` call `c.admission` again after successful `HostIssued`
   and `WorkerIssued` checkpoints, before Start. Bind the same check to
   an attempt-local installed `hostcontroller.Controller` for both ports.
   Check at `host_linux.go:request` after validation just before the
   start helper runner, and at `worker_wire_linux.go:exchangeWorker`
   after dial and peer verification just before the v1 Start write.
   Keep exclusion through `CloseWrite`. Require this binding for installed
   New only. Leave Inspect, Stop and member calls unchanged. Recheck
   after waits before advancing or issuing the next effect. Denial after
   checkpoint, partial send or lost reply leaves that exact attempt
   Inspect-only, including when zero bytes were sent.
2. **One Web owner after writer composition.** Under those locks split
   common admission from action selection in `withSnajpagentDestinationLocks`
   and handoff. On recovery inspect the original receipt, continuation,
   binding and issuance before any managed selection. Use the same non-recursive
   locked action check for the controller and `a474033b`'s `DispatchClient`
   recheck, adding live client custody for input. Keep exclusion across
   reserve and commit, recheck after acquisition before Submit and after
   the reply. Only the certain publisher of the exact issuance can make
   that one dispatch. Even `NotSubmitted` leaves it lookup-only. Reopen
   with common authority and `LookupClient` as specified below. Never
   run `Continue` under read authority.
   Preserve the passive workspace transition fence on GET and lookup
   without managed provider selection, model requests or enrollment.

Pause after each checkpoint, at the helper and verified socket, and
between controller acquisition and Submit. Inject admission loss and
count zero subsequent sends. Separately prove competing EX cannot win
during dispatch, then withdraw and reopen. Check both lost replies,
unchanged issued IDs, one original effect at most and action-off lookup.

**First New after an exact Starting reply (`95b5a17a`).** One owner (1)
in `portal/internal/snajpruntime/sessionlaunch/controller_linux{,_test}.go`
and its README, with only the timeout constant shared below. Keep
transition SH, creation EX, runtime EX and the attempt-local Start
guards above. In `continueHost` only the fresh
`Accepted` branch that saved `HostIssued` and called Start for the
original `ManagedNewV1` lead under `RequireInstalledStartAdmission`
may add **one** immediate passive Inspect. No sleep, loop, new
worker, grant, checkpoint kind or retry.
Running follows the existing path. Unknown, rejected, stopped, lost,
malformed or contradictory replies get zero extra calls. A later
authorized Continue already inspects the original request once. Never
follow an Inspect with another Inspect. Leave status, preflight,
ordinary launches, attach, Stop and recovery unchanged.

* Require nil error, exact saved instance/request/digest, Starting,
  clean error code, zero MainPID, valid boot and either no invocation
  and no cgroup or the complete nonzero invocation and exact derived
  cgroup. `libexec/workspace-snajpagent-host.rb:285–309,357–366,407–433`
  saves the request before `--no-block start` and publishes its sample.
  An activating unit can already have an invocation. A pending job
  can have only boot. Inspect reads under shared host lock, checks the
  current request for a live result and never writes that ledger.
  Accept the first exact Running invocation on that boot if none was
  supplied. Otherwise require the identical invocation and cgroup. Never
  repeat Start to persist an invocation. The portal's saved Running
  proof does not establish a durable host invocation or drain. Keep
  archive's stricter `inspect-current` separate.
* Bound the added work by the earlier caller deadline and the remainder
  of **one** 25 s helper budget measured immediately before Start.
  Share the existing constant in `hostcontroller/host_linux.go` without
  changing helper behavior. The installed worker inherits cancellation
  from `s.operationContext` (`server.go:567`, `snajpagent_new_http_linux.go:266`).
  The browser's 40 s check supplies no worker deadline. Revalidate the
  retained descriptor and package root with `ValidateRequest`. Check
  cancellation before validation and current action admission immediately
  before `Host.Inspect` on the saved ref. Check the context again after
  admission and the exchange. Reuse `checkOriginalHost` plus the Starting
  identity comparison. Run the existing admission under the remaining
  budget and check cancellation on return before saving `HostRunning`.
  No new model lookup. Exhaustion, denial or a second non-running
  sample holds at `HostIssued`. On uncertain save stop and reopen the
  actual checkpoint under later admission. Never overwrite evidence.
* After successful sync keep the original cancellation and readiness
  checks. `Type=exec` can report active with no job before the supervisor
  serves `control.sock`. Keep one authenticated `ObserveReady` (one
  second maximum), exact descriptor, boot, invocation, cgroup, UID, PID and
  birth, then fresh admission for `HostReady`. Failure leaves
  `HostRunning` and zero worker calls. Progress requires the usual
  worker, binding, initial issuance and committed input proofs.

**Socket publication on fresh installed startup (`6994d7bb`, owner 0).**
In `sessionlaunch/controller_linux.go` opt in only for the invocation
of `continueHost` that entered `Accepted`, met the installed
`ManagedNewV1` condition above and synced `HostRunning`, whether Running
came from Start or the permitted Inspect. In `hostcontroller/observe_linux.go`
use the existing observation deadline, capped by the caller, for publication
through reply EOF and identity verification. On the pinned, verified instance
directory, recheck only the no-follow `control.sock` entry at short,
cancellable intervals. Wait only while the entry is initially absent
(`ENOENT`) or the expected UID's Unix socket is at `0700` between bind
under `UMask=0077` and chmod.
Once seen, require the same device and inode through `0600`. Disappearance,
replacement, any other error, type, owner or mode holds. Only `0600`
permits the single dial. Keep peer authentication before the request,
one exchange, all identity checks and fresh admission after the wait
before saving `HostReady`, staging and issuing. Never renew the budget,
retry a dial or exchange, or add a helper call. Keep default observations,
worker wire, Resume and later continuations immediate.

Extend the existing hostcontroller and sessionlaunch tests, normal and
race. Show the immediate path misses publication, then synchronize late
bind and delayed chmod with the first pending observation. Prove one
connection and request, one original worker
and no extra Inspect on direct Running. Cover an earlier deadline across
publication and reply, cancellation, wrong or changed socket, failed
exchange, withdrawn admission and failed save. Require zero worker effects
on hold and reopen the actual checkpoint after uncertain sync. Only an
authorized original Retry when offered may continue a paused New by exact
receipt and attempt. GET stays passive. Keep the guest's single POST and
Ready assertions unchanged. The observed pause does not identify which
step failed.

Extend the existing host fixture in focused normal and race runs.
Script Start separately from Inspect. Exercise the installed branch
directly in `continueHost` with the fixture ports, then `continueLead`
only on success. Keep the concrete shared-controller guard in `Continue`.
Prove both Starting shapes,
one Start → one Inspect → one ready observation and one lead start,
and absence of subsequent effects on repeated Starting, changed boot
or invocation, failed validation, lost admission, cancellation or
failed checkpoint. Assert the absolute deadline never renews and
the current fixture's Starting with positive PID gets no extra read.
Keep direct Running, unavailable supervisor and cold original-only traces.
One observation can bridge a completed transition. It cannot guarantee
startup or explain [the paused guest](gcroots/first-protected-new-phase-evidence.JDjUqsYv/evidence.md).
For the next approved guest compare only existing sudo helper verb
counts for that exact request before the first paused status
(`guest.log:5321–5326`) with the bounded failure snapshot's phase and
proof-presence flags. With one fresh attempt still at `host-issued` or
`host-running` before any worker, a matching Inspect shows the new
branch reached the helper. Later phases have other legitimate reads.
`host-running` proves the save. Neither an absent Inspect nor systemd
`Started` identifies the Start outcome. Keep IDs private, separate gateway
counts and add no probe, instrumentation or second POST.

**Package release for implementer4 — qualify managed New and its first page.**
The [factory draft](gcroots/managed-new-marker-905f0f44/evidence.md) on
`905f0f44` has no released launch-only consumer. Strengthen that producer
before its first pin. Keep `snajpagentManagedNewRevision` nullable and
require the canonical locked Linux derivation, output and final link.
Only after **both** checks below succeed on that same `$out/bin/snajpagent`
may `postFixup` install the single root-owned `0444` file
`share/dev-workspace/snajpagent-managed-new.json` with
`{"schema":1,"managed_new_contract":1}` and one newline. Keep the existing
supervisor, attach and enrollment contracts independent. The marked
supervisor requires extended lead Start and refuses public downgrade.
An unmarked app cannot process the extension or qualify protected reads.

1. Keep the independent `nix/tests/snajpagent-managed-new.py` launch
   smoke. Require a named PTY, exact FD3 READY and EOF, real parent and
   peer, off state, detach, same-owner passive reconnect and clean shutdown.
   Wrong config digest leaves no session. Zero Submit and zero HTTP.
2. With fresh private paths use that same managed PTY bootstrap, frozen
   config and matching first-input commitment. Prove one plain SV/1
   Submit, its exact committed `input_received` ID and sequence, and one
   text response from a loopback-only synthetic codex-lb gateway with
   `exact_token_count=false`. No catalog, counting, compaction, external
   requests or real credentials. While the writer stays alive, read twice
   through the portal's actual protected helper exchange. Require the same
   idle bound, full v2 proof, two stable IDs on one turn and both synthetic
   secrets masked in both rows. No literal fallback or journal change.

Keep `flake.nix`, `nix/workspace-portal.nix`, the Python fixture and
`nix/tests/package-check-separation.nix` with this owner. Add one
build-only `portal/internal/snajpruntime/history/managed_new_package_linux_test.go`.
For this opt-in only, compile the focused probe with `go test -c` into
`$TMPDIR` in the app's existing vendored `buildGoModule` build phase.
Run it by exact test name in `postFixup` even with `doCheck=false`.
Require explicit completion as well as successful exit so a skip or empty
selection cannot pass. Use the same portal sources, no dependency on a
finished app, supervisor marker, guest or separately installed probe.

The derivation tests the [Go helper exchange](https://github.com/aither64/dev-workspace/blob/806a9eaf/portal/internal/snajpruntime/history/protected_linux.go#L73-L101)
with `protectedSource` and `readProtected` inside that test package.
Take the actual directory and journal identities from retained read-only
FDs and the bound from the original live peer. Recheck names against
those FDs and use `ObserveState` to recheck the owner, writer and idle
state around the reads. Keep the probe an ancestor of the writer.
This proves wire compatibility without
assuming a builder has a non-root service cgroup. Never synthesize a
`JournalPin` or expose a production shortcut. The registered guest must
separately prove the selected unit, cgroup, writer FDs, `PinJournal`,
`ProtectedSource` and cold authorized Web read through publication.

Bound both probes, reap their children and fail the build before marker
installation on any missing proof. Check omitted/null identity, independent
and combined opt-ins, override refusal, predecessor refusal and a successful
launch followed by failed readback with no marker. Run the exact generated
hook on the corrected reviewed native input, then realize the opted-in
closure after review. Neither the older `d9428ff7`/`16753d59` private
bootstrap nor the preliminary `698ed4e1`/`806a9eaf` launch qualifies it.
On failure keep the previous closure and roots, leave actions off and
hold unsupported reads. No marker retrofit, state migration or worker replay.

**Installed admission at [`2216101b`](https://github.com/aither64/dev-workspace/tree/2216101b).**
The first independent change after the schema-1 reader is the command
contract. In `cmd/workspace-portal/snajpagent_new_linux.go` accept exactly
the old nine fields or closed schema 2 with the single extra field
`gateway_text_v1=true`. Reject duplicates, false, omissions, wrong types
and mixed shapes. Include the bit in full declaration equality on reopen.
Keep `loadServeSnajpagentNew`, `composeSnajpagentNew` and `CheckAuthority`
usable by CLI attach without HTTP inputs. Test both schemas through attach
and the inventory decoder. Only `composeServeSnajpagentNew` with the strict
audience passes the pinned `GatewayTextV1` bit (default false) beside
`CheckHistoryPair` in `web/snajpagent_new_services.go`. Neither the bit
alone nor a successful read check grants an action.

The host owner can independently prepare `nix/snajpagent-runtime-host{,-eval}.nix`.
Test `new.gatewayTextV1` default or explicit false for unchanged schema-1
bytes, absent `new` for no file, and true for exactly schema 2 on the
same registered workspace and configured gateway. Keep root ownership and
0444. Install compatible readers first. After writer review one Web owner
joins the form, installed admission and controller. Require the bit **and**
the fresh installed audience/pair under the actual transition FD for new
work. Share the canonical Host check from `snajpagentHistoryIngress`.
Keep its bodyless GET restriction local to reads and require the existing
mutation Origin check for POST. Set `RequireInstalledStartAdmission` with
the same concrete host controller on both ports. Gateway-only work needs
no positive enrollment.

**Clean guest cutover.** Reuse the registered HTTPS and browser setup of
[`nix/tests/session-creation.nix`](https://github.com/aither64/dev-workspace/blob/2216101b/nix/tests/session-creation.nix#L1371-L1390)
in a separate single-workspace case. Select the final paired app from
first install with `teamConfig = null`. The existing Solo fixture still
requires a Team. Preserve its tests. Prove the final app's New and attach
checks. Start with schema 1. In both directions use
the real NixOS `environment.etc` activation differing only in this option.
Keep app, helper, provider catalog, roots, registration and authenticated
ingress fixed. No profile switch, re-registration or native unit restart.

1. In the closed fixture stop requests and new commands, capture each old
   invocation and cgroup, persistently mask and synchronously stop the exact
   user `workspace-portal@<name>.service` instance. Check for the installed
   instance alias as well as the template. Preserve its exact enablement
   and confirm the mask actually blocks restart. Account for every
   `serve` sharing this state, including startup, collection, Close and
   child writers. Require no queued start, zero main/control PIDs and the
   old invocation and descendants gone. Join any independent creation,
   lifecycle or upload helper. nginx and the router proxy requests.
   The [host drain](https://github.com/aither64/dev-workspace/blob/2216101b/libexec/workspace-host#L2775-L2817)
   checks PIDs and attempts restoration on failure. Neither that result
   alone nor `try-restart` proves exclusion.
2. After shutdown take the owner's `transition.lock` EX to join CLI and
   inherited SH holders. Verify nonblocking EX on the same private authority
   directory as `openCreationWriter`. This covers participating portals
   only. Exclude earlier writers by the guest's known launch set. Unknown
   writers or a failed drain block replacement. Hold exclusion through
   replacement and recheck the actual file, locks, mask, profile and
   registry. In both directions compare the device and inode of the
   transition lock and authority directory before drain, through
   replacement and after restart. Release before starting any SH consumer.
   * Before New, call `cutover(2)` with no slug or callback. Under both
     exclusive locks prove empty work, worktrees, preparation, creation
     receipt and issuance, binding and native continuation slots.
   * For withdrawal call `cutover(1, prove_original_lead, slug=slug)`.
     Use the separately accepted slug to compare the device and inode of
     `authority/<slug>.lock` at the same three points.
     Verify the exact original `workspace-snajpagent-session@<uuid>`
     under exclusion. Run the passive proof only before drain and after
     restart, outside EX. Compare exactly `instance_id`, `boot_id`,
     `invocation_id`, `control_group`, `main_pid` and `custody_digest`.
3. Unmask and start the same user unit through the selected profile's
   [`workspace-host run-portal`](https://github.com/aither64/dev-workspace/blob/2216101b/libexec/workspace-host#L1934-L1977).
   Before admitting traffic verify the fresh invocation, UID, selected
   `bin/workspace-portal serve`, matching `bin/dev-session`, instance
   authority and `portal.sock` behind the registered router and HTTPS nginx.
   On failure or interruption keep traffic closed, restore the mask and
   drain as needed. Reconcile actual selection and retained attempts.
   If uncertain, restore and prove schema 1 under the same exclusion
   before reopening. Never recover by resending. If the native owner
   was lost, hold. Site deployment still needs equivalent exclusion
   across its real writers, ingress and Team policy, plus the separate
   A-to-B-to-S proofs.

Supply `runtime.managedPolicy` from the installed grant. Before reservation
and at every unissued admission recheck the declaration, registration,
authority, owner UID, profile generation, selected immutable app, supervisor
and New markers, effective link and current creation rights. Hold changes
under transition exclusion. No caller-supplied mode or nil policy on this
path. For a fresh incarnation the only desired value is the accepted
text-only gateway choice with `automaticGoals` omitted or false. No mutable
setting, new policy store or synthetic Codex thread. Unknown, pending or
true holds before publication. The pair proves it can start off. Only
the live original owner can attest effective off. Set
`GatewayExactTokenCountOff` at selection and pre-issuance
rerender before comparing the digest. Preserve schema-4 preference presence,
exact app/state and schema-6 false, wire digest, IDs and incarnations.
Derive `C` in `newSnajpagentLaunchSpec` from that original receipt for the
paired generation. Never infer a new grant from old false or rewrite old
stage, config, receipt or continuation. Choose the admission callback
under lock after reading the issuance. Keep registration, exact package,
scope and lifecycle checks for reconciliation. Apply the action gate only
to unissued effects. The issued branch cannot acquire a provisioning grant
or invoke the first-send path.

On cold schema 1 keep the 4/6 reader and protected landing. Refuse new
or unissued work. Use the existing authenticated Retry POST for exact
issued reconciliation. Under the original locks check the frozen handoff,
receipt, compound issuance, continuation, binding and prepared tracking
without provider selection. Replace the issued branch's unconditional
`writeSnajpagentTracking("prepare")` with verification. For r2 use
`PublishReady` only from proved `LeadProved` or `InputProved`. The former
requires same-owner `LookupClient`, the latter retains its original proof.
Only finish proved ready publication and tracking. No `Continue`, root
registration, control, Submit, model or enrollment request. GET never
drives reconciliation. Test lost reply, failed drain, interrupted replacement,
denied new POST and a fresh landing with the old scope refused.

**One client per attempt.** Keep transition SH, creation EX and runtime EX.
Use [`Continue` and `PublishReady`](https://github.com/aither64/dev-workspace/blob/7953d0b3/portal/internal/snajpruntime/sessionlaunch/controller_linux.go#L181-L282)
to match the original running invocation, supervisor, exact worker and
lead. For the r2 `LeadProved` issue and each passive verification, open
[`ConnectView`](https://github.com/aither64/dev-workspace/blob/7953d0b3/portal/internal/snajpruntime/ownerlaunch/view_linux.go)
with that freshly proved cgroup. The Web caller owns the client through
reply and closes it. Factor the existing `inputadapter/adapter_linux.go`
dispatch and lookup bodies to accept that client and the recheck callback.
No pathname redial. Require exact session/instance and `NextState` with
positive off on this stream. Reject malformed or changing acknowledgements.
Keep original admission on both sides of any wait. The recheck covers
peer UID/PID, boot, birth, executable, writer lock and exact cgroup.

For first issue require the admitted provider/model/effort, idle and
positively observed zero goals. Require control, submit and receipts.
Recheck admission, actual peer and writer.
Publish the exact compound issuance durably before reserving control.
Only the certain publisher acquires control, rechecks and calls `Submit`
once, awaiting the matching receipt. Recheck after the reply. A failed
lease, cancellation or lost reply after publication leaves the issuance
held. On recovery verify original frozen evidence and use `LookupReceipt`
on a newly attested connection to that same owner. Lookup needs no
controller, idle state, catalog or enrollment refresh. A replacement
gets no lookup. Require exact committed `input_received` with positive
sequence for `InputProved`
then r3. A saved proof can finish its tracking step. No resubmit, rerender
of issued work, reconstructed consent or replacement grant.

**Acceptance.** In the declared shells extend `tests/test_session_view.py`,
`tests/test_history_helper.py` and `tests/test_multiple_goals_timers.py`.
Exercise wrong bootstrap channels, missing policy, stale controller and
each competing first-input path. Separately force a model goal call and
prove no goal append, re-arm or continuation. Exercise explicit manual
control and ordinary legacy behavior. Run focused Go tests for ownerlaunch,
supervisor, sessionview, inputadapter, sessionlaunch, Web and the command.
Count zero reservations on unsupported pairs, zero sends to a substituted
listener and one issuance across lost replies, cold read and attached CLI.
After review, use the actual paired package in the disposable registered
guest, with real installed authority, one synthetic gateway POST, no
subscription probe or token-count call, unchanged owner through terminal
attach/detach and the same two protected rows after cold Web restart.
Keep unsupported workspaces held. This private proof enables no public
route, live provider, managed Resume or default deployment.

## Full integration acceptance

- Create a session in the portal, work from both clients, and see one history,
  provider selection and worker identity through attach, detach, portal
  restart, and managed resume. Verify exclusive input control, retained
  drafts, queue receipts and Stop behavior.
- Enroll once from the CLI. Use both the Codex subscription and the custom
  codex-lb in the same conversation. Exercise native fallback to the
  subscription with Daybreak effective and verify return to the primary.
- Use the shared portal workflows in the coverage table, including an
  implementation handoff, a fork, attachments, Team assignment/report,
  Communication, and monitor status. Exercise opt-in IRC exchange and reconnect
  without affecting formal delivery authority.
- Create, edit, pause, resume and clear goals with correct IDs, budget/usage,
  automatic-policy consent and stale-write handling. Prove Stop pauses
  continuation and a fork begins with copied goals inactive.
- Observe CPU, memory, I/O, process count and scratch disk usage for isolated
  sessions. Prove stop/drain, archive, revive, delete and rollback preserve the
  intended history and resources. Verify legacy manifests and existing Codex
  workflows with the candidate package.

Keep current provider credentials, auth metadata, and worker state out of
tracking. An absent snajpagent binding on existing sessions keeps its existing
resolution. Packages must advertise what retained state and managed protocol
versions they can operate. Disable new creation as the first rollback action and
retain a compatible package for reading and recovery of existing snajpagent
sessions. Fence any downgrade that cannot read or safely quiesce the state.
Preserve history and provider references across rollback. Test both a fresh
workspace and one with legacy sessions and retained snajpagent work. Product
documentation belongs beside the runtime/backend contracts, with site profile
and rollout details maintained by their respective owners.

## Evidence and open points

- Initial exploration used
  [snajpagent 1cb45b3](https://github.com/snajpa/snajpagent/tree/1cb45b3babaa068cf8aba507ddd1a8508807423e).
  The [native series comparison](#native-changes-for-upstream) uses the later
  [upstream base](https://github.com/snajpa/snajpagent/tree/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c).
- Portal baseline from the workspace package lock at
  [dev-workspace c360567](https://github.com/aither64/dev-workspace/tree/c360567db432eb33fc7633094ec1f0e0489f7039)
  and [codex-web d69f424](https://github.com/aither64/codex-web/tree/d69f424f00757c503f34ec54aab0aa118ec137e4).
  The goals initiative was read at dev-workspace `790e816` and codex-web
  `0c261a3`. Resolve its accepted revisions when implementation starts.
- Source inspection leaves the actual codex-lb route/stream compatibility, the
  subscription's available Daybreak model and entitlement, and unattended
  owner startup unverified. Resolve unattended startup in the managed-owner
  proof and account-specific behavior in the live pilot.
