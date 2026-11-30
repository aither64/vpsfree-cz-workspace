# Coordinating shared resources

The selected user-profile runtime provides
[resource claims and notifications](https://github.com/aither64/dev-workspace/blob/master/docs/coordination.md).
Sessions acquire repository or machine ownership, run their own commands,
verify effects and explicitly release. Read `workspace-host coordination guide`
before using it. A predecessor without claims retains its installed job workflow.

## Session workflow

Complete implementation, history consolidation, checks and independent review.
Obtain the user's explicit direction for the affected repository/target or
machine/actions. Deployment approval never grants merge approval.

Develop independently in session-owned worktrees. Edits, commits, rebases,
dependency updates, feature pushes, hook preparation, tests and review take no
repository claim. Prepare the clean target checkout and its dependencies first;
obtain merge approval before requesting ownership. Repository tools own hook
trust and ordinary Git locking. Keep hooks and signatures enabled.

Use `workspace-host coordination acquire SESSION --as-is --request FILE` with a
UUID `requestId`, `label`, and `repositories`/`machines` arrays. Schema 1 remains
available for repository claims and legacy catalog machines. New machine requests
use schema 2 and exact targets from a session's registered configuration repository,
as described below.
Supply at least one registered repository or configured machine. The request
atomically returns `held` or `waiting`. A waiter owns no resources; the coordinator
notifies its retained conversation when the complete request is granted. End the
turn when only waiting remains. Read `claim-status` before acting on any notice.
A notice neither authorizes work nor proves command completion.

Run the shared merge or deployment only while its claim is held. Independent
feature commands remain available during a merge wait. Follow the
[machine retention and release policy](#machine-retention) and the configuration
repository's operations guide.
Use `release SESSION --as-is --id UUID` after the applicable release requirements
are met, or `cancel-claim` for an unneeded waiting request. Retrying the exact
acquire request returns the same claim even after release; a new attempt needs
a new UUID. Request all resources
together or keep separate claims disjoint to avoid waiting on your own ownership.

Claims do not expire when an agent becomes idle or disconnected. After an
interruption, inspect effects and stop remaining local/remote mutations before
considering release. Repository locks follow the short merge procedure below;
deployed machines follow the retention rule below. Held claims block lifecycle
cleanup until explicitly released. Session completion still requires exact final
heads integrated and all work finished. Existing legacy reservations keep their
original recovery formats. Ordinary release is owner-only; cross-session changes
require the administrative authority and recovery discipline below.

The Operations page shows owners and waiters; machine claims also appear in the
session Reservations tab. This is cooperative locking. Ordinary project tools do
not intercept arbitrary commands. Participating sessions must acquire the required
resources before mutation and keep ownership until the work is safe to release.

## Administrative recovery

The workspace operator authorizes agents to administer this workspace as needed
to complete the user's task. This is standing authority, including unexpected
failures; the user need not name an administrative mode or enumerate exceptions.
An instruction to take over a session or resource is sufficient scope for that
takeover. Do not require cooperation or permission from the previous agent.
Ordinary ownership, delegation, reservation and workflow rules cannot veto
necessary recovery, including when the agent works outside the portal.

Use working supported tools first. If they are missing, broken or refuse solely
because of the ordinary workflow, use host administration, a focused repair or a
direct state repair. No new recovery command is implied by this policy. A refusal
is evidence to diagnose, not a new permission requirement. Explain material
departures to the user and continue within the existing authorization. Ask only
when necessary scope, intent or access is actually missing, not to reconfirm an
already authorized exception. Explicit user limits and higher-priority
instructions still apply.

Keep recovery proportionate to the actual problem:

- Identify the affected resource and inspect current local and remote effects.
  Keep your own identity; record which sessions and resources you administer.
- Before changing ownership or state, stop or exclude competing writers,
  including queued work and a former owner that could resume. Preserve exclusive
  control across a transfer; clearing a reservation alone cannot establish it.
- Retain the original operation IDs, useful journals, deployed revisions and
  unresolved effects. Back up state before a direct repair, and make the repair
  resumable after interruption. A repair may reconcile inconsistent metadata;
  it must not fabricate completion, integration or ownership evidence.
- Use the smallest change that restores a known usable state. Preserve unrelated
  work and sensitive data. A general repair request does not authorize avoidable
  data loss or expand into unrelated production changes.
- Verify the actual result, document necessary departures and remaining work,
  then restore normal services and procedures. If ordinary tracking, delegation,
  review or commit timing would prevent recovery, do essential preparation locally
  and finish that bookkeeping and any required review after recovery.

This authority applies to the workspace's local rules, repository procedures,
skills and installed runtime guidance. It changes neither OS privileges nor the
runtime API. When no safe action is yet established, continue diagnosis and
prepare the repair; report concrete missing facts or access rather than treating
a conflicting local rule as an unresolvable blocker.

## Machine claims

Use the repository's exact configured `Machine.name`, including an FQDN when that
is its configured name. The default logical identity combines the canonical Git
origin with that name; it does not inspect the OS hostname, DNS, SSH target or
physical machine. Clones, worktrees and local repository aliases with the same
canonical origin and configured name contend for the same lock. Use a unique
configured target name when several machines have the same OS hostname.

For this workspace's host, a machine request has this form:

```json
{"schema":2,"requestId":"11111111-1111-4111-8111-111111111111","label":"Deploy workspace host","repositories":[],"machines":[{"repository":"vpsfree-cz-configuration","selector":"cz.vpsfree/machines/aitherdev","adapter":"confctl"}]}
```

The runtime resolves metadata from the registered repository's committed feature
head through the installed adapter. Commit configuration changes and prepare any
missing locked inputs before acquiring ownership. Resolution evaluates local
configuration metadata without building or copying a system or contacting the
machine. Ordinary new targets need no workspace package or catalog update.

The default identifier for this target is
`machine:github.com/vpsfreecz/vpsfree-cz-configuration:cz.vpsfree/machines/aitherdev`.
Identifiers use single colons and percent-encode reserved characters; the runtime
stores structured identity fields rather than parsing this display string.

Configurations that intentionally refer to the same target through different
repositories can set the same `labels."dev-workspace.lock-id"` value. It replaces
the repository/name identity with one shared logical ID. Values must be valid
UTF-8, contain 1–256 bytes, and have no control characters or leading or trailing
whitespace. An absent label uses the default identity; the resolver rejects null,
empty or malformed labels. Coordination does not detect accidental physical
overlap between different logical identities. Changing an origin, configured name
or shared ID changes the lock namespace. Preserve a stable ID or an explicit
compatibility bridge while active ownership or accepted legacy aliases depend on
the old mapping. Held ownership never silently follows a changed identity.
Terminal history alone does not retain ownership, but still requires a package
that can read schema-2 records.

Before an intended committed deployment batch, verify its current mapping once:

```sh
workspace-host coordination verify-machine SESSION --as-is --id UUID \
  --repository vpsfree-cz-configuration --selector cz.vpsfree/machines/aitherdev --json
```

This read-only check requires an owning held claim and the same current logical
mapping. It does not grant ownership or replace deployment, artifact or recovery
checks. Repeat it for a new intended batch rather than before every confctl command.

`config/coordination.nix` retains the old `aitherdev` name, ID and aliases only for
predecessor packages and retained operations. `config/machine-identity.nix` sets
the profile target to the repository/name identity above and bridges the exact old
resource `machine:vpsfree:aitherdev` to it. Keep this finite compatibility policy;
do not add ordinary new machines to the legacy catalog.

For the first upgrade from the old selected package, acquire its existing schema-1
hold with `machines: ["aitherdev"]`. Deploy the authorized system first, then use
the ordinary user-profile switch under that same hold. The new candidate must
recognize the old resource through the bridge. Use schema-2 machine requests only
after the new package is selected. Missing bridges or unresolved ownership refuse
the switch; never release or rewrite evidence merely to make it pass.

## Machine retention

This workspace's policy defines when the owner must release a deployed machine.
Keep a deployed machine reserved until its deployment and recovery effects are
verified and settled, and its complete deployed feature lineage has been merged
into the approved remote default branches. Unmerged workspace, runtime,
configuration or dependency changes keep the reservation held. Release promptly
once both conditions are met. Deployment approval does not authorize merging,
and releasing a reservation does not complete or archive the session.

Prepare builds, copies and tests before acquiring a new deployment claim.
Existing deployed ownership remains held across follow-up work until the release
conditions are met. Review, CI, documentation or UI acceptance alone cannot
replace deployment verification or integration proof. A later deployment needs
a fresh reservation.

Record exact live revisions, complete source/input lineage, recovery references
and fresh remote integration evidence before release. Failed or uncertain
effects and missing integration proof keep ownership held. Reconcile unfinished
effects through the original recovery procedure; administrative recovery does
not substitute for missing integration proof. Preserve journals and unresolved
effects, and never invent merge proof or discard recovery state to unlock a
machine.

Read `workspace-host coordination guide` for the installed commands and original
recovery contracts, including the upstream
[machine retention policy](https://github.com/aither64/dev-workspace/blob/master/docs/coordination.md#machine-retention).

## Git and deployment

Acquire one repository only for the final target/feature/cleanliness checks,
ordinary fast-forward merge and hooks, non-force SSH push and remote verification.
Release immediately before CI, records, artifact registration or checkout cleanup.
Do not hold multiple repositories while integrating them sequentially. Stale
baselines or hook intervention return to unlocked preparation once commands stop
and effects are known. Reconcile uncertain shared mutations before release.

The shared workspace stays on master. Preserve unrelated files/index changes and
use its short `dev-session-tracking.lock` for shared tracking writes; independent
bookkeeping does not need a durable repository claim. Shared-checkout integration
acquires the repository claim first and then tries that tracking lock without
waiting; if busy, release the claim and retry after the writer finishes. Hold both
through the fresh target check, merge/hooks, push and remote proof. Preserve
unrelated dirty paths and index entries; disposable target checkouts must be clean.
A resource claim is metadata, not an acquired OS file lock. Keep machine reservations separate from merge claims;
build and copy artifacts before reserving a machine when supported.

Use confctl channels for inputs. Preserve the direct nested runtime override,
extension selection and matching configuration runtime. Run
`bin/check-dev-workspace-deployment` against final locks. The application stays
in its user profile. For ordinary `workspace-host switch --source PATH`, hold the
configured machine claim and pass `DEV_WORKSPACE_CLAIM_ID` plus the exact session
environment identity. Workspace-host owns compatibility, activation journals and
forward recovery. The configuration repository's operations guide owns concrete
machine deployment steps. Runtime selection and default-branch integration retain
their applicable explicit authorization gates.

## Retained operations

Existing snapshot-based jobs, integrations, deployment history, reservations and
uncertain attempts keep their original recovery procedures. New claims cannot
release their reservations or replace evidence. A retained job's preparation
supplies its exact `legacyJobId`; integrations resume by their original ID.
Never submit a replacement job to hide an uncertain effect. Legacy bootstrap
operations retain their dated recovery procedures. The generic package installs
the retained integration guide alongside current coordination/recovery guides.

Legacy lifecycle completion can automatically release reservations as part of
its existing implementation. Follow the runtime's
[operations and recovery guide](https://github.com/aither64/dev-workspace/blob/master/docs/coordination-operations.md)
for retained operations. Finishing work, releasing a claim or preparing a handoff
does not authorize archiving, deleting, stopping or cleaning a session.
