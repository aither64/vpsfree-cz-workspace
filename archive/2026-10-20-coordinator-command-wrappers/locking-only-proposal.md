# Locking and notification boundary

Status: proposal following the user's question about removing command wrappers.
The wrapper candidate remains unselected. Deployment is paused while this
boundary is reconsidered; no system or profile activation was submitted. The
pending empty-terminal stop confirmation was canceled before authorization was
consumed. The terminal has not been replaced. Existing deployment authorization
is retained, but does not settle the new design.

## What wrappers add

The implemented wrappers launch independent systemd workers, capture bounded
logs and exit status, provide request idempotency and cancellation, and derive
resource release or interruption from worker completion. These features support
background execution but introduce a separate executor and recovery model beside
the session's tools. They do not certify a merge, hooks or deployment effects.

## Recommended smaller scope

The coordinator should own canonical resource identity, exclusive ownership,
waiting requests and delivery of ownership-change notifications. Sessions should
run commands, manage environments and hook trust, retain their own logs, verify
effects and explicitly release resources. A machine held for user review uses
the same ownership primitive as a short repository mutation.

Acquire all requested resources atomically; either record an exclusive claim or
queue the complete request. Grant an eligible waiting request atomically and
notify its owner, without executing anything. Require the receiver to read the
current claim before acting. Release and cancel are owner-scoped and idempotent.
Keep status small: held resources, owners and waiting requests. Reuse existing
notification delivery rather than creating a command-result channel.

Ownership is tied to the real workspace/session incarnation. Repository aliases
resolve to the same remote/common Git resources, and machine aliases to the same
physical resource. Multiple resource acquisition must not leave partial holds.
Notifications are advisory; durable ownership is authoritative.

Do not expire held claims because an agent is idle or disconnected. Without a
worker, the coordinator cannot know whether local or remote mutation continues.
The owner must inspect ongoing work before releasing after interruption. Explicit
session lifecycle cleanup retains the existing safety requirements. This is
cooperative exclusion: ordinary Git and deployment tools do not enforce claims
by themselves. Document that boundary and require participating sessions to claim
the appropriate resources before mutation.

Keep hooks, Overcommit, source copies, dependency preparation, operation approval
proofs, command dispatch and effect certification outside new coordination.
Removing historical target preparation avoids the original alternating-trust
sequence. The session still owns ordinary hook validation and reviewed signing;
repository exclusion serializes participating changes to shared trust state.

## Compatibility and next implementation

Preserve existing legacy jobs, reservations, recovery payloads and exclusion.
New claims and old operations must exclude each other under one admission mutex.
Do not translate legacy success or uncertainty into simple released claims.
Retained profile recovery must continue through its owning activation journal.
Package selection must recognize any new claim state before it is created.

If this direction is accepted, revise the design and source branches to remove
new command execution rather than ship both abstractions. Update workspace and
configuration procedures, then repeat focused checks and independent final
review before integration tests and any renewed rollout. No default-branch
integration is authorized.

Keep plan.md, state.md and portal.yml at the existing committed baseline for the
supported retained-tracking conversation creation path. This proposal records
the changed discussion without invalidating that still-unperformed transition.

## Verification already in flight

The prior build watcher completed: composed application build succeeded;
aitherdev build stopped at an unanswered confctl confirmation before activation.
No watcher-owned work remains running. Do not restart rollout builds while the
design boundary is unresolved. The existing implementation's no-op median of
0.490 seconds measures worker overhead, not merge time; no locking-only latency
claim has been measured.
