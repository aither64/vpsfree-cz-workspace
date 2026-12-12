# Resource claims and waiting-session notifications

Accepted by the user: "yes, agreed, proceed with implementation" after the
locking-only proposal. Main agent owns substantive design and implementation
at xhigh; no retained team members have been added. This supersedes the
unselected command-wrapper design.

## Scope and interface

The generic coordinator owns canonical resource identities, exclusive claims,
waiting requests, status and notifications. Sessions own command execution,
environments, hook trust, effect verification and explicit release. No new
executor, command log, result inference, expiry timer or automatic integration.

CLI: coordination acquire SESSION --as-is --request FILE; release and
cancel-claim with --id UUID; claim-status with optional --id UUID. Schema-1
acquire requests contain requestId (UUID), repositories, machines and label.
The same request ID is idempotent, including after release; intentional new
ownership needs a new ID. Requests atomically acquire every requested resource
or wait for all of them. Disjoint requests may proceed concurrently. Earlier
eligible conflicting requests take priority. A held claim is never implicitly
reentrant, even for the same owner; request the complete set initially or use
separate disjoint claims. Release is owner-only and idempotent. Cancellation
only settles a waiting request; it never releases held ownership.

A separate bounded schema-1 claims.json stores immutable normalized requests,
canonical resources and waiting/held/released/canceled states. Both legacy and
new admission inspect it under the existing ledger mutex. Claims bind to the
existing verified session/workspace incarnation. Repository resources include
canonical SSH remote and common Git directory; physical machine aliases share
one resource. New requests need registered repositories and configured machines.

Queued grants happen under session admission, rechecking current owner and
resource mappings. Granting writes authoritative ownership before publishing
an idempotent existing-outbox notification. Notification delivery retries
independently; stale notices require reading current status. Immediate acquire
returns its state. No background work is executed by a grant. Claims survive
idle agents, disconnects, service restart and compatible package selection.
Sessions inspect remaining local/remote work before release after interruption.
This is cooperative locking; it does not intercept arbitrary Git/confctl calls.

## Lifecycle, profile activation and compatibility

Held claims block conflicting lifecycle cleanup until explicit release: this
service cannot prove arbitrary commands have stopped. Lifecycle fencing cancels
waiting requests. Suspension retains ownership and waiting requests, with no new
grants while suspended. Existing legacy reservations retain their archive and
recovery behavior. Unregistration sees held/waiting claims and pending delivery.

Ordinary workspace-host profile activation accepts a held claim covering its
configured physical machine, with exact session identity in the caller's
environment and DEV_WORKSPACE_CLAIM_ID. It rechecks under its transition locks.
Activation receipts, exact artifacts and forward recovery remain host-owned.
A claim supplies exclusion, never deployment approval or success certification.

Old snapshots/jobs/integrations/reservations, including uncertain effects,
retain their formats and payload roots. New work cannot start the legacy
automatic workflow; exact existing recovery remains available. Legacy jobs and
reservations always exclude conflicting new claims, including the same owner's
legacy reservation. Retained jobs see new held claims. Retained preparation, refresh/recipe/publication
and tracking commits share a repository ownership scope, with short admission
around acquire/release so ordinary artifact writes can use the session writer
lock. Collection preserves payloads in held common Git resources. Accepted
waiters reserve their future grant envelope in ledger recovery growth; publication
uses that allowance rather than attempting fresh admission. A package capability
requires claims-aware selection whenever claims.json exists and preserves live
resource mappings. The unselected wrapper branch produced no supported command
state; do not retain its executor/schema as a second new abstraction.

## Documentation and rollout

Generic runtime guides own supported claims, failure semantics and cooperative
locking. Workspace rules and site operations describe acquiring resources then
running ordinary commands. Preserve legacy recovery guides; install the missing
integration guide. Keep rollout details in this initiative.

User-authorized aitherdev rollout remains in scope. Build/copy outside claims;
first deploy through the selected predecessor's ordinary jobs/reservation with
real owned admission. System activation precedes composed application profile
selection. Preserve original legacy reservation/jobs for recovery and review.
No default-branch merge or another session's recovery is authorized.

## Acceptance and verification

Quick checks: syntax and focused claims tests for immediate/queued atomic
acquire, fairness and disjoint work, exact retry, foreign/incarnation rejection,
alias/common-Git exclusion, release/cancel, stale notifications, restart,
legacy coexistence, lifecycle fencing, malformed state and package capability.
Check affected browser/Go and retained recovery suites. Consolidate obsolete
unmerged wrapper history and pin streams, commit, then independent final review
of all affected branches and migration provenance before longer checks.

Long checks under a fresh installed-policy watcher: packaged Ruby suites,
focused actual CLI/coordinator notification and disposable signed-hook fixtures.
Demonstrate that ordinary checkout/merge/push hooks remain session-owned and a
failed push does not publish. After review, select matching published runtime
pins, build exact artifacts and deploy with existing authorization. Verify exact
system/profile identities, service/portal/Codex continuity and live owned
repository-only acquire/status/release. Retain reservation and recovery payloads.

## Live session-creation availability correction

User reported intermittent “runtime is changing” refusal, then persistent automatic
naming failure, and explicitly requires normal work to remain usable during development.
No candidate deployment had begun. Read-only diagnosis found the selected collector
holding transition.lock exclusively for roughly 11–13 seconds per sweep, including
empty sweeps. Portal creation admission has a 200 ms shared-lock budget. One naming
request failed with the server category; restarting only portal/naming restored a
benign ephemeral inference probe. Its original backend cause remains unproven.

Separate payload-preparation exclusion from generation admission. Collection holds
the generation lock shared, plus a dedicated exclusive preparation lock; preparation
holds the dedicated lock shared. Session creation can share generation admission. New claim admission queues immediately during collection; grants share the payload guard so they cannot race the collector's final resource check and deletion. Queued-grant ticks skip a busy guard without stalling scheduling.
Package switches retain exclusive generation admission. Keep existing retention,
integration, notification, worker and process-reference protections. Cover actual
collector entry and concurrent creation, preparation exclusion and switch exclusion.
Do not loosen collection ownership or change existing operation records.

The production naming adapter must degrade to a neutral development-session name
when its model utility is unavailable, fails or times out. Preserve the original
request, files, provider and execution settings; collision handling stays atomic.
Retain the existing failure outcome as diagnostics so old readers need no new
schema or outcome value. Explicit caller cancellation still cancels, and validation
of submitted provider/settings remains authoritative. Test this fallback through
ordinary creation and recovery; utility failures must not block normal work.

Run quick availability regressions and independent affected-lane review before
long verification and any selected-package change. Include concurrent session
creation and naming in live post-selection acceptance. Installed store paths remain
immutable. The user chose a custom name to resume current work; do not modify it.

User also rejects a large compatibility layer for existing sessions. The live
inventory showed 247 settled jobs, 31 released reservations and one integration
still in preparation, with no running legacy mutation or held reservation. Existing
sessions need only the new instructions. Assess the smallest retained history and
recovery boundary from that evidence; add no session adapters or schema migrations.

Availability corrections requested during rollout: ordinary collection shares generation admission with creation, while a separate payload guard excludes preparation and resource grants during deletion. Package switching retains exclusive generation admission. Production naming errors, invalid output and timeouts fall back to an atomically collision-suffixed development-session name, preserving original input, files, settings, diagnostics and cancellation. No new persisted naming schema was added. Disposable and live acceptance passed; exact results and selected revisions are in claims-rollout-result.md. Future runtime-selection guidance requires these availability regressions before selection.

## Follow-up design: independent work and short integration (2026-10-21)

The prior broad shared-mutation instructions caused long development claims. The queue itself is cooperative and does not intercept Git; fix the authoritative instructions rather than adding enforcement or schemas. Runtime technical bindings are refreshed for normal lead turns, preserving saved roles. Change LeadThreadPolicy and generic coordination docs; reconcile workspace AGENTS/git/coordination/verification/deployment guidance and site operations. Feature commits, rebases, pushes, hook setup, test/review and approval waits take no claim. Native Git locks remain native. No coordinator-managed hook trust or signature bypass. Legacy executor internals and their recovery formats stay unchanged.

A merge is prepared without ownership, including a clean disposable target and dependencies. Acquire one repository only after approval and checks. Recheck feature, clean target and exact current remote; merge with ordinary hooks and push normally, then verify effect and release. If stale or a hook requires intervention, stop, inspect effects and release before repair. A failed/uncertain publication is reconciled under retained ownership only while resolving its actual effects. No release solely because a client exits. Post-push CI and records/cleanup occur after release. Shared workspace tracking uses its short filesystem lock without a durable repository development claim. Machine-only claims remain reservations across activation/live review; build/copy outside ownership, no repository bundled with a machine.

Compatibility: no claim/ledger/manifest/API/package-capability changes, no session migration. Existing claims remain owner-released and old operations keep recovery. Supported older runtimes still read unchanged state but retain old instruction semantics; recovery stays forward. No force release or unrelated-session mutation.

Quick checks: focused Go policy contract, Ruby parallel feature/merge fixture, whitespace, deployment selection contract. Independent final high-risk review covers general, architecture, scope and compatibility plus final history/pin consolidation; longer checks follow review. Add deterministic barrier coverage proving independent development and feature publication during held/waiting merge claims, unlocked preparation/check/CI phases, stale target release/reprepare, ordinary hook rejection and remote effects. Existing signed fixture remains applicable; extend only if needed to represent preparation outside claims. Full packaged checks and source-matching runtime availability acceptance under a fresh watcher; builds system/profile then machine-only activation, HTTPS/naming/continuity verification. Integrate each exact head with its own short claim. Preserve feature refs and all original rollout records.
