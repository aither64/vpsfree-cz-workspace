# Consolidated direct-team review packet

## Outcome and acceptance

Review the completed replacement of virtual managed teams with independent,
persistent Codex App Server threads in one development session. The lead remains
the tmux-attached root thread. Members have stable compact addresses (for
example `architect0`, `implementer0`, `reviewer0`), one session-local roster,
direct assignment and visible transcripts, and can be added, configured and
removed from CLI and portal. Team selection, concrete model/effort, and member
creation must work at new-session creation. Existing sessions retain access to
their root conversations and can add a roster. Fork/archive/revive/delete and
cluster behavior must remain safe. The vpsFree site policy selects Sol for
retained roles and Luna/low for short-lived verification watchers; never
choose Astra automatically. The portal must present human-readable teams and
settings, and `dev-session attach` must still use tmux.

Read `work/2026-09-21-agent-teams-workflow/{plan,state}.md` and the project
docs. The live session URL is
`https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-09-21-agent-teams-workflow/`.

## Pinned-binary follow-up for retained reviewer

The prior independent Sol/xhigh four-lane review found no findings at
codex-web `aee1a8d5`, generic `462c55e7`, extension `59d47baf`, and
workspace `cad7349c` (`review-headless-result.md`). Review only the related
post-review delta, retaining that context: codex-web `aee1a8d5..0f59be16`,
generic `462c55e7..98fc2b2c`, extension `59d47baf..a24bbee2`, and workspace
`cad7349c..100eca5b`. These are committed and clean. The same four lanes
(general, architecture/repetition, scope/proportionality, risk/compatibility)
apply at High risk because exact member deletion and a public error classifier
affect persisted roster state and a cross-project App Server contract. Review
effort is xhigh, model GPT-6 Sol.

The pinned Codex 0.155 binary test exposed two real protocol behaviors after
the earlier source review: a just-started thread has no project ID in
`thread/read` until an internal history item materializes its rollout, and
`thread/list` omits a no-turn thread. The client now tolerates only the first
transient absence, requires the exact project after materialization, and
recognizes the pinned binary's exact no-rollout turns-list error. The generic
runtime no longer treats an empty project list as proof of deletion. It
deletes the exact known fresh thread and trusts an acknowledged deletion;
after an uncertain response, it requires exact `thread/read` not-found proof.
The binary returns `thread not loaded` after an acknowledged delete, so that
weaker result deliberately does not reconcile a lost delete response. Such a
rare case remains pending for operator recovery rather than risking reuse.
The vpsFree extension and site lockfile only advance exact dependency pins.

Quick verification: codex-web `go test ./codex`; its opt-in pinned-binary
no-model start/bootstrap/reconnect/fork/fresh-delete test; generic Go tests in
`internal/teamruntime`, `internal/agentteams`, `internal/web`, and
`cmd/workspace-portal`; `git diff --check`; and generic, extension, and site
`nix flake check --no-build --show-trace` passed. The protocol corpus check
passed at codex-web `7cbb426a` and CI succeeded for that head; no request
method or shape changed in the subsequent client delta. Long packaged checks,
new-head CI and live assignment follow this review. The client owns App Server
error classification and rollout safety; the generic runtime is its consumer,
with the extension and site as pinning consumers. No schema change, migration,
production configuration pin, or machine-coordinated update is involved. The
forward-only aitherdev package transition retains its ordinary generation and
idle checks; rollback compatibility is not required by the user's explicit
decision. The durable feature explanation remains in generic
`docs/workspace-portal.md`, with this binary-specific finding recorded in the
initiative state and tests.

## Repository comparisons

| Owner | Feature worktree | Base | Head |
| --- | --- | --- | --- |
| Codex App Server client | `worktrees/2026-09-21-agent-teams-workflow/codex-web` | `0a75d720171c52719679c7dd2e356d50f4b81f16` | `0f59be164036a5ed18fc16498bc9420aed037d4a` |
| Generic runtime and portal | `worktrees/2026-09-21-agent-teams-workflow/dev-workspace` | `b52a2363be8bb9985e4b9f254fb43e8cade4551d` | `98fc2b2c99fc899d1e248ebd1dea39cd4d5afbbe` |
| vpsFree extension and composed skills/providers | `worktrees/2026-09-21-agent-teams-workflow/vpsfree-dev-workspace` | `298a8a42282f193c82a24e87a95300548a4d5903` | `a24bbee2bc8411d6a526abdaddc90d9aaccb07e6` |
| Site catalog, defaults and wrapper pin | `worktrees/2026-09-21-agent-teams-workflow/workspace` | `850e46d530ba2e9395fd630a947d10e4ff380524` | `100eca5b2760c67af53cce836d4b79c9f908ec39` |

The feature history was consolidated after the first review: codex-web has
three original focused client commits plus project-registration and
headless-bootstrap fixes; generic runtime, site extension, and workspace each
have one coherent feature commit plus focused post-deployment fixes or pins.
Project registration and its dependency pins are inseparable because the
installed App Server rejects a member thread without an existing project.
The workspace branch is based on
local shared master `850e46d` (ahead of `origin/master`); do not compare its
intervening shared-master coordination commits as part of this feature. The
shared root's plan/state edits are intentionally uncommitted tracking updates
under the session cadence, not implementation changes. Review the final commit
series and trees, including the retired virtual-runtime removal and the one
final dependency pin per consumer.

## Boundaries and consumers

`dev-workspace` owns roster persistence, CLI/portal APIs and App Server
transport. `codex-web` owns the option-aware App Server client, including
preservation of per-member instructions on reads and turns. The vpsFree
extension wraps the generic package with site skills and vpsAdmin/vpsAdminOS
cluster providers. This workspace supplies the immutable catalog and pins the
extension. No other consumer was modified. No external bus, daemon,
SQLite store or separate tmux pane per member. Existing inactive virtual
member state has no supported migration value; the user explicitly chose a
forward-only aitherdev cutover while retaining root conversations and sessions.
No system-configuration pin or production KB change is in scope. Do not require
rollback support or retroactive migration of idle test teams solely for this
cutover. Persisted lifecycle/cluster ownership and package-generation checks
remain required; unrelated sessions must not be modified.

## Documentation and verification

Owning behavior docs: generic `docs/dev-sessions.md`,
`docs/workspace-portal.md` (linked from README), extension package docs and
workspace `config/agent-teams.nix` plus this plan/state. Reusable composition
lesson is in `notes/vpsfree-dev-workspace/`; the deployed rollout and exact
heads are in state. No KB or public member-facing documentation was changed.

Quick evidence at final heads: focused Ruby creation tests 8 runs/49
assertions and host registration tests 19 runs/91 assertions; focused Go
teamruntime, agentteams, web and command packages passed using module mode;
Codex client tests passed; browser JavaScript syntax, `git diff --check`,
extension and workspace `nix flake check --no-build --show-trace` passed.
The generic pagination fixture now disables background Git maintenance and
passed twice. Generic CI at `e3fa01f` then failed the `generic-source` check
because generic documentation named the vpsFree site; the text was made
site-neutral. CI at `8781448` found the changed Go vendor hash, corrected in
`b257024`; CI at that head exposed a stale auto-archive virtual-team call,
removed in `7310b52`. The earlier pagination CI failure and evidence behind its fix are in state and
`notes/vpsfree-dev-workspace/2026-09-22-review-pagination-git-maintenance.md`.
At `7310b52`, generic CI passed and focused Go teamruntime/agentteams/web/CLI packages passed; the
automatic-archive Ruby subset passed 12 runs/263 assertions; direct-team
lifecycle Ruby tests passed 2 runs/6 assertions; browser syntax, `git diff
--check`, and both downstream flake evaluations passed. Extension CI at
`ed80c2c` passed. At `b4ef59e`, focused Go teamruntime/CLI and web packages,
browser syntax, three relevant Ruby lifecycle tests (15 assertions), and
downstream flake evaluations passed. The packaged flake check and generic
pre-fix CI passed. The previous profile was installed on aitherdev, but live
creation of `architect0` in `2026-09-22-team-test-2` failed because App Server
rejected its synthetic project ID. The correction uses retry-safe
`project/create`, stores its returned UUID, verifies it with `project/read`,
then starts the thread. For the existing failed reservation, it clears the
synthetic ID only after the pinned App Server returns the exact missing-project
response; all uncertain outcomes fail closed. Codex client tests, portal
teamruntime tests, portal-wide compilation and the pinned 0.155 protocol
schema corpus passed. Codex-web, generic, and extension CI passed at the new
heads. That project-registration package was deployed; its first live
assignment exposed the headless-rollout failure described below.

The first final-tree review at `8781448` found member-idle lifecycle gaps,
stale delete roster retention, assignment/removal races, browser assignment
retry loss across reload, fork member-address and incomplete-source gaps, and
the retained virtual-selection CLI. The generic `7310b52` commit addresses
each: the root lifecycle checks all ready members, archive/remove check idle
under the roster operation lock, assignments take that lock, delete moves the
roster into its private recovery directory, browser retry IDs are stored per
session and assignment digest, forks reject creating sources and inject each
member's address, and the dead resolver is removed. A Sol/xhigh risk follow-up
found two remaining Important issues: browser assignment silently continued
without durable session storage, and forced deletion remained blocked by an
active team member. Generic `b4ef59e` fails closed on storage errors and adds
bounded, identity-checked forced member retirement. The same reviewer
confirmed those fixes but found one Important retry gap: App Server rejects a
second `thread/archive` after a successful first archive if the roster update
was lost. Generic `59c4ba3` now reconciles the exact archived member ID and
session directory before retrying; focused Go packages and downstream flake
evaluation pass. The retained Sol/xhigh reviewer found no remaining findings
in the pre-deployment final risk rerun. This packet requests an independent
narrow follow-up for the project-registration public client API, persisted
roster UUID, retry path, and downstream pins. The old deployed direct-team
package cannot read the new UUID roster after member start; the user selected
a forward-only cutover on this sole host, so software rollback would require
manual roster repair. The browser
regression test suggestion is Advisory and is deferred to keep the cutover
focused. Narrow deletions need focused verification but no speculative
compatibility layer.

An independent read-only GPT-6 Sol/xhigh follow-up of the four earlier commit
ranges reported no Blocking, Important, or Advisory findings. Its result is
`review-project-registration-result.md`. A parent-side read-only diagnostic
against the installed App Server confirmed that `project/read` for a missing
synthetic ID returns code `-32602` and exact `project not found: <id>`. The
reviewer sandbox itself could not access that local Unix socket. Live member
creation/retry and browser-authenticated acceptance remain necessary.

## Focused final headless follow-up

Review the four new committed ranges in context of the already-reviewed
direct-team system: codex-web `6580ba23..aee1a8d5`, generic runtime
`4e272534..462c55e7`, extension `a0c1fba9..59d47baf`, workspace
`aa106483..cad7349c`. The new commits are inseparable: generic runtime calls
the codex-web bootstrap helpers, the extension composes that runtime, and the
workspace pins the extension. No new team model is introduced. The installed
policy already selects GPT-6 Sol for retained roles and GPT-6 Luna/low for
operation-scoped watchers; Terra is not an active selection.

The pinned Codex 0.155 App Server can create a project-backed headless thread
that is ready in SQLite but has no rollout. When its creating CLI disconnects,
the next client's first assignment fails at `thread/resume` with `no rollout
found`, before submission. The new codex-web helper writes one internal
developer item in the creating connection, verifies its exact rollout marker,
and does not start a model turn. Generic runtime persists a bootstrap attempt
before injection; uncertain responses are read-only reconciled. Verified empty
direct threads may be uniquely retired and recreated with a durable
`retireIntent` covering interrupted deletion. Fork destinations receive the
same bootstrap. This is a forward-only aitherdev cutover; no software rollback
to the prior package is supported, but existing roster, lead thread, tmux,
cluster and lifecycle identities must remain intact.

Quick checks after these commits: codex-web focused Go tests; generic
`go test ./internal/teamruntime ./internal/agentteams ./internal/web
./cmd/workspace-portal` in a Nix Go/GCC shell; Go formatting and diff checks;
and generic, extension and workspace `nix flake check --no-build --show-trace`
all passed. The first generic package build exposed a stale vendor tree and
the second reported the new exact hash; `nix/workspace-portal.nix` now pins
that hash. Full build, opt-in exact pinned-binary start/inject/disconnect/fork
contract, CI, deployment and live first-assignment acceptance are intentionally
after review. Owning behavior and retry semantics are documented in generic
`docs/workspace-portal.md`; this packet and state retain rollout evidence.

Review the exact bootstrap protocol, retry/crash windows, fork history,
destructive empty-thread retirement, and package pin chain. Do not ask for
general rollback machinery, speculative bus infrastructure, or historical
Terra-to-Sol rewrites. The old `team-test` session was explicitly deleted;
`team-test-2` remains the live acceptance session with failed old members
retired, not a source of authorized unrelated mutation.

## Review assignment

Overall risk: **High**, due to persisted session state, direct thread identity,
authorization, lifecycle/destructive operations, package transitions and
cluster compatibility. Model `gpt-6-sol`, effort `xhigh`, pinned catalog digest
`bc7e3a3cc3af152879ee5b4e29fdd8a20bf1cfc2a10dcdf122c1e94a69e3743b`.
Review **general, architecture and repetition, scope and proportionality,
risk and compatibility** lanes. Provide concrete Blocking, Important or
Advisory findings with file/line and commit context. The local host operator
is trusted, but remote portal clients are not. The reviewer must not edit code,
launch nested agents, or run long checks.
