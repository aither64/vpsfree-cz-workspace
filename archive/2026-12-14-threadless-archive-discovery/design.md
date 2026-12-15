# Archive a session by its recorded ownership

## Proposed change after the first two fixes

Keep the archive decision local to a session. The executor should ask two
different questions.

1. What, if anything, is this operation allowed to retire?
2. Is there evidence that makes removing this checkout unsafe?

The session records answer the first. A conversation found by directory can
block removal but never grants the right to stop, adopt or archive it. An
empty ownership set means no native retirement work. It does not by itself
prove that nobody is using the directory.

For the reported failure, moving a saved conversation for B while archiving
A should update B alone. A should complete on the original request, including
if the move happens after A's tracking has moved. Importing a conversation
for A at that same point should still stop retirement and preserve recovery.

### Why the distinction matters

At [15aa4089](https://github.com/aither64/dev-workspace/tree/15aa40893cc33ca51b040e93d43c0306aaf36599),
`libexec/workspace-archive-check.rb` checks the threadless manifest and
terminal. It can report all checks passed without checking saved history.
`libexec/dev-session` then calls `ensure_archive_conversations_ready!`
before quiescing, during quiescing, and twice around final retirement for
a fresh explicit threadless archive. Each can start a new Go observer.
The [saved-file reader](https://github.com/aither64/dev-workspace/blob/15aa40893cc33ca51b040e93d43c0306aaf36599/portal/internal/workspacecodex/saved_discovery.go)
walks and rechecks both trees each time. Four successful checks at the
measured size would read about 1.46 GB of first records alone, excluding
buffering, native calls and retries. This is an estimate, not a measured
total for the interrupted operation.

The selected Codex 0.177.3 schema supports exact `cwd` on `thread/list`.
An index-only answer can miss an imported file. A prior local inventory
found 3,833 saved files and 3,832 indexed. The public `thread/loaded/list`
accepts only `cursor` and `limit`. A loaded thread with zero turns may be
absent from both disk and the index. The retained-root path already skips
the full saved-file absence scan, but discovery of loaded children can
still inspect unrelated live IDs.

## Session ownership

Use the existing session and lifecycle owners. Do not introduce a second
database of roots or an independently writable “safe to archive” flag.
Resolve one of these results under the existing generation, creation, slug,
runtime and team locks applicable to the caller. Reuse their lock order.

| Result | Required evidence | Permitted action |
| --- | --- | --- |
| Tracking only | Valid explicit scope, no root, creation or fork fields, no contradictory creation/start receipts, roster, backend binding, submission or live authority. An exact owned shell is permitted only where already supported. | Archive tracking and checkouts. Retire only that verified shell. Never discover a root for retirement. |
| Bound | Exact retained root, roster and current provider mappings or the backend's own binding. Validate current runtime separately from historical version metadata. | Retire those exact conversations and native descendants proved by ancestry. Preserve queue, goal and submission rules. |
| Pending or conflicting | Partial creation, contradictory records, missing manifest, changed target, ambiguous ownership or uncertain send. | No fresh destructive action. Report the owning operation or specific conflict. Never turn a missing field into tracking-only status. |

Use the accepted target identity, original canonical `work/<slug>` path,
explicit root presence or absence, frozen native targets where applicable,
and operation ID. The current journal already distinguishes an explicitly
recorded null retained root from an unrecorded one. Keep validating the
sealed tracking projection through moves. Never derive identity from the
slug alone or mint a new identity for legacy data.

Both `start --no-codex` and first worktree registration can create intentional
tracking-only records. Starting a conversation from one must reserve it with
the existing creation journal before any native request. Check all start,
fork, attach, provider switch, restore and recovery entry points for mutual
exclusion with archive. A crashed start stays pending until the original
request is resolved. Revival preserves the same root or the same empty
ownership. Full discovery remains available for ambiguous creation recovery.

## A directory lookup for conflicting saved history

Preserve the existing rule that an unindexed same-directory import blocks
archival. With arbitrary file copies into a shared home this requires either
observing the writes or rereading every file. A per-session ownership marker,
a database miss, a short cache lifetime or directory timestamps cannot
establish that no such import occurred.

**Recommended for the current package.** Share one derived, memory-only
lookup per selected workspace Codex home. Build it outside archive and
session locks. Keep it across CLI invocations and portal restarts in a
workspace user service independent of the browser. The browser, CLI and
automatic worker all use the same Go observation path. A process-local
map in the one-shot observer would rebuild for every check.

- Reuse the strict bounded first-record reader during initial reconciliation.
  Keep file identity, thread ID, canonical directory and the mapping from
  paths to directories. Count all matching paths, including archived ones.
  Preserve plain/compressed sibling precedence and exact native metadata
  fallback. Never keep prompts or turn bodies. A missing or ambiguous scope
  is unknown, never an empty entry.
- On the supported local Linux filesystem, install directory watches before
  enumeration, including the parent of possibly absent roots. Watch new
  subtrees before reading them. Reconcile events accumulated during the
  build before publishing any result. Use one ordered reader. Coalesce
  repeated updates to the same path and revalidate the bounded header for
  changed files, including in-place writes. An append with the same header
  leaves directory membership unchanged. Validate both sides of renames,
  removals, replacements and sibling changes. A move between active and
  archived storage with unchanged identity and directory keeps membership.
- A query asks only about the exact original working directory. Before
  answering, process filesystem changes through a fresh ordering barrier
  on the same watch queue and await classification of earlier dirty entries.
  For example, enqueue a unique marker in a private watched runtime directory
  and process through that event. A queued change with unknown destination
  cannot be assumed unrelated. Apply changes atomically and advance the
  revision of each affected directory. Retain revision information for
  absent keys across an in-flight check so an add followed by removal is
  detected. Bound this state with short-lived observation handles.
- Return only `clear`, `conflict` or `unknown`, with the reader generation
  and directory revision. Compare fresh samples bracketing native reads.
  Invalidate on a target change, never on a global event count. Recheck
  public directory submission state before and after the proof. A successful
  sample is valid for this check alone. No cached authorization crosses
  a lock release, process restart or journal boundary.
- A queue overflow, lost watch, unknown event, coverage gap, unreadable
  header with no reliable fallback, stale service or home replacement must
  invalidate affected coverage. If scope is unknown, invalidate the whole
  reader. Coalesce a single rebuild outside session locks. A bounded queue,
  watch or memory limit must report unavailable, never evict a conflict and
  return clear. Do not trigger a scan per waiting session. No periodic walk.
  A stopped-writer restore or unsupported filesystem requires fresh
  reconciliation. File notifications alone cannot cover arbitrary mmap
  writes or unobserved external filesystems.

Keep this implementation behind the Codex adapter. The local socket is private
to the workspace user, separate from browser routes. Bind requests to the
selected package, workspace, home and server identity. Derive the permitted
path from the validated workspace and slug. The reader cannot mutate sessions,
grant authorization, take lifecycle locks or call back into the portal.
No new public HTTP surface or Pi dependency. On initially unsupported hosts
retain the old verified path, selected explicitly at deployment. An unavailable
enabled reader must never silently start a full scan under the archive lock.

## What remains native

Initially retain fail-closed indexed queries across project partitions and
all providers and sources. Keep public loaded-ID enumeration and exact
metadata for loaded-only conversations and native descendants. Keep strict
identity, activity, monitor, submission and receipt checks. A saved-file
lookup replaces only the two filesystem passes. Do not infer native absence
from an empty index response or a missing notification.

The first release removes work proportional to saved history from warm
archive checks. It still costs two indexed queries per project plus the
unassigned partition, project pagination and roughly one metadata read per
loaded ID per threadless proof. Initial reconciliation is linear in saved
files and stores metadata proportional to their count. Updates cost work
proportional to changed paths. Bound concurrent native fallback reads and
measure append traffic, idle cost, memory and cold rebuild time before shipping.

The preferred endpoint is a complete native lookup for one canonical directory,
including loaded-only IDs, all providers and projects, active and archived
records, and an explicit incomplete result. A scoped live descendant lookup
must preserve parent links and catch children born during shutdown. Use a
capability checked by codex-web when the selected upstream package supports
it. Retire the shared reader only if that owner also covers unindexed imports
or all imports are mediated and reconciled. The current protocol cannot
support a claim that total work depends only on the target session.

## Archive and interruption

1. **Prepare without taking the session offline.** Make the existing
   conversation check include a read-only directory lookup, native conflicts
   and submission state for tracking-only sessions. Validate the precise
   pending browser request before and after the read. The current threadless
   browser path invokes plain `archive-check`. Give the reader an explicit
   matching preparation context without a fake root or a general receipt
   exemption. A plain CLI check has no exemption. If reconciliation is in
   progress, show that reason and wait outside lifecycle locks, with normal
   cancellation. Never ask an agent to repair a missing index. A hard
   failure or cancellation here must leave ordinary conversation access
   usable with the same lead and no message replay.
2. **Admit the executor.** Revalidate the target and current ownership
   under the existing locks before the first cleanup effect, including
   service shutdown. A read-only preparation pass never authorizes removal.
   The owning executor must validate its exact accepted operation even
   before a cleanup journal exists. Use the existing service prelude,
   cleanup sidecar and journal in their current order. Immediately before
   removal, repeat admission against the captured scope. Conflicting
   starts and sends cannot cross the transition.
3. **Finish or resume.** At the current post-move boundary, check the
   original work path and the same operation again. A target conflict
   stops the operation. An unrelated archive advances no target revision.
   Collapse adjacent identical checks only when no mutation, unlock or
   observable native transition separates them. Preserve fresh proof
   on retry. Never discover a replacement lead, restart a stopped service
   or reissue a destructive step to resolve a lost acknowledgement.
4. **Recover visibly.** Before the first durable cleanup intent, failed
   or canceled preparation returns access. Once effects may exist, keep
   the existing exclusion and show the actual completed phase and the next
   safe action in the existing operation view. On temporary reader loss,
   reconnect and retry only the observation with bounded backoff under the
   original request, releasing locks while waiting where the journal permits.
   After the retry budget, keep **Retry archive** available on that same
   request. Never describe partially removed worktrees as a canceled archive
   or accept a new archive to hide an unfinished one.

Automatic observation and archiving use the same lookup with their existing
idle, grace and merge requirements. Unknown coverage must defer the action
and preserve the existing treatment of unknown activity. Do not spend one
cold reconciliation per slug. The Pi adapter keeps its own binding, runtime
and host-drain checks. Creation recovery and historical repair keep their
full discovery policy.

## Trade-off and rollout

The simpler alternative is to make imports go through a mandatory admission
step and permit orphaned, dormant files copied directly into the selected
home to go unnoticed until reconciliation. That would eliminate the
continuous reader. It changes supported recovery behavior and leaves a gap
for direct native writers. Do not silently choose it. A native index with
confirmed completeness would be preferable to maintaining a second view.

Prototype the saved-file lookup in dev-workspace on disposable state first.
Measure it against the current reader as an oracle under controlled writers.
Discard the prototype if queue ordering or coverage cannot be established
for the supported writer and filesystem combinations. Never promote a
best-effort file watcher into a permission check. Ship the reader in shadow
mode on fixtures first, then version the local socket and package capability.
Do not double-scan live homes for each archive. Use the normal downstream
runtime pins and user-profile switch. No system activation, native fork,
private SQLite access, data migration or new public API is required for
the initial step.

Bind a service instance to its generation and selected home. Reconcile
once on cold start, replacement or lost coverage. A portal restart alone
must preserve the reader. A reader restart must discard every old handle.
An independent service must follow workspace suspension, unregistration and
forward package recovery. Use the original implementation for unsupported
legacy journal formats. Keep accepted operation IDs, recorded absence and
policy intact. No manifest, journal, submission or prompt format changes
are planned. Recovery can ship the previous reader in a compatible forward
package. Document the ongoing checks in the runtime archive recovery guide.

## Acceptance before enabling

| Test | Required result |
| --- | --- |
| Warm archives with 0, 100 and 10,000 unrelated files, fixed projects and live IDs | Zero saved-tree walks and zero unrelated header opens in the archive process. Zero additional reader scans or unchanged header reads per proof. Count RPCs separately. Repeat with many tracking-only sessions in one automatic sweep. |
| Same-directory unindexed import, compressed-only file, plain sibling, replacement, in-place header edit, empty first write, populated directory moved in, file removed then reintroduced | No false clear. Match the strict reader at settled barriers. Contradictions block before cleanup. Unknown classifications never pass. |
| Unrelated archive during preparation, removal or after tracking moved | Complete on attempt one with the original operation and no rescan. Count only the changed paths in the reader. Native and submission checks still run. |
| Loaded-only thread, stale database, project drift, renamed provider, unresolved delivery, new child during shutdown | No false idle, missing child retirement, adoption or duplicated delivery. A valid provider switch retains exact identity. |
| Event overflow, reader crash or rotation, missed watches, home replacement, missing endpoint | No stale success. One reconciliation per affected home, cancelable preparation, recover the original operation after a restart. No wait while holding locks needed for recovery. |
| Crash before or after service cleanup, each checkout removal, tracking move and final retirement | Resume the same prelude or journal. Preserve exact committed heads. Revive the same binding or no conversation as appropriate. Confirm no checkout or message side effect repeats. |
| CLI, browser, automatic policy, historical journals, retained Codex and Pi | Same controls and authorization. A stopped preparation leaves chat usable. A partial archive presents a recoverable operation and never a misleading chat send. |

Use focused Go and Ruby tests, deterministic counts and an independent
review of coverage and failure handling before the full lifecycle VM and
browser tests. Measure cold rebuilds, degraded behavior, steady append
load and live-ID growth separately. A benchmark with no writes cannot
establish correctness. No performance claim until measured.

---

## Previous design deployed in generation 376

An explicit archive with no retained thread must prove absence at every current
boundary. Keep the Go reader responsible for local and native evidence. Check
the operation, target, tmux, team, submissions, projects, all saved files and
loaded IDs again on a bounded retry for observed directory membership changes.
Retry only a fresh complete proof under the same accepted operation and locks.
Never accept a failed result, skip unavailable data or replay side effects.
Refuse same-directory imports, malformed or changed evidence, and persistent
churn. Include a safe diagnostic category on failure. Preserve strict background
observation, creation and native RPC bounds. Local saved-file work for accepted
explicit archives can outgrow the one-minute native budget.

Keep one strict first-line decode per ordinary file. Recheck the bounded bytes
by digest, preserving fallback metadata checks, file ownership, path and inode.
No persistent cache, additional polling, state format change or migration.
Use disposable fixtures to show transient moves recover, repeated changes and
target imports still block, all native checks repeat, and large headers stay
bounded. Check old and new behavior, run focused Ruby and Go tests, compare on
host-sized disposable input, then independent review, package and archive VM.
Use the normal downstream pins, application-only deployment and forward
recovery. Recheck installed behavior without archiving unrelated sessions.

Time limits apply to native stages in each explicit proof. In particular,
the fallback thread/read requests for the entire saved inventory share
one minute across initial enumeration and recheck. Accumulate elapsed RPC
time only, excluding filesystem work. A retry is a fresh attempt, so at
most three such allowances can apply per proof under continuous list changes.
