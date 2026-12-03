# Archive recovery design and verification brief

## Evidence and scope

Four failed browser archives are present. Two readiness requests fail at exactly 30 seconds; ordinary CLI measurements take 37.600 and 57.017 seconds. They traverse tracking and worktrees as well as native identities. The portal imposes two 30-second ceilings while its identity child permits three minutes. A third request times out while reconciling its accepted repair. Its earlier authority mismatch is now a ready authority and requires fresh retry evidence.

The Pi archive reaches host Stop. The helper uses systemctl --no-block, returns a valid stopping observation, and Retire immediately requires terminal proof. The actual host stops within the same second. The original journal retry successfully retires runtime and begins removing captured checkouts.

## Changes

Keep accepted receipts, operation IDs, journal schemas, binding checks, and native authorization. Separate bounded native/admission calls from filesystem readiness: no aggregate deadline for the filesystem command, matching archive execution; cancellation still kills and joins its process group. Transition-lock acquisition remains bounded. Native repair and monitor work receive their own three-minute budget so prior filesystem work cannot consume it. Do not retry unknown submissions or ask a lead to fix infrastructure as part of this incident.

Pi retirement observes the exact requested stop until terminal or the caller deadline, validating launch identity and boot/invocation/cgroup on each observation. Never reissue Stop merely because systemd is deactivating. Unknown or changed identity remains refused; terminal receipt and fresh drain proof remain mandatory. Retry of an already stopping original request uses inspection only. Keep the helper and durable formats unchanged.

## Compatibility and deployment

Consumers are portal preparation, CLI archive/delete and Pi runtime manager. No schema or public API change, no migrations. Old receipts remain retryable and old packages can read all state. Runtime feature commit followed by one workspace nested input update and one matching configuration channel update. Review after quick checks; run relevant integration checks, build system/profile, claim aitherdev, dry-activate/switch system then switch user profile. Original Pi journal must finish before switching. Recover forward with existing receipts if activation fails.

## Acceptance

Slow filesystem readiness remains cancellable and completes without the short native budget. Repair/monitor calls and lock acquisition stay bounded. Tests cover canceled readiness process cleanup, native deadline separation, async stop completion, cancellation, changed identity and resumed pending stop. Existing archive admission/identity tests stay green. All four original requests must reconcile to completed archives with retained branches, no pending journals, and successful tracking sync. Verify portal health and conversation continuity, final remote heads and release the held machine claim.

## Documentation

Update dev-workspace/docs/session-archive-recovery.md for deadline and shutdown behavior. Keep incident timings, operation IDs, backup location and deployment results in this initiative. Configuration uses its existing Pi runtime operations guide; mechanical pin update needs no new guide.

## Live validation follow-up

CLI archive discovery produces a receipt with JournalTargetID/Location and no
browser TargetID. Native command validation unconditionally selected the absent
browser target after tracking moved, blocking terminal retirement. Preserve
browser receipts unchanged; when the accepted receipt has no browser target,
require its original live journal, exact operation ID, retained root and existing
journal evidence match, then validate the already captured journal target.
No capture, record mutation, new schema or authority is introduced. Test a moved
tracking directory and refusal for missing/changed journal and changed target.
The original smoke journal stays pending until the corrected package retries it.


## Monitor retirement budget follow-up

The Codex archive has 87 retained native monitor operations. Both the original
worker and ordinary retry exhausted monitor-lifecycle's fixed 30-second context,
advancing only to 40 and 51 archived operations respectively. Retrying preserves
progress but repeats expensive retained Git verification. Use the existing
three-minute native retirement allowance for the archive action only; keep other
monitor action budgets unchanged. This is a bounded native batch, not filesystem
work. Preserve every idle/ownership/submission/terminal proof and all uncertain
outcomes. No persisted, public or protocol change. Existing monitor lifecycle and
CLI archive tests plus independent review cover unchanged cancellation/refusal
behavior; final live original-journal recovery verifies the affected scale.


## Discovered receipt retry caller

The supported candidate recovery reached the Ruby monitor-quiescence caller and
refused before dispatch: it fetched browser targetId from the CLI-discovered
receipt, whose only target is journalTargetId. Keep the receipt on lifecycle
admission and captured-owner checks. For monitor quiescence alone, a receipt
without browser target and with the original journal must use the existing CLI
binding (empty browser receipt ID and the inherited exclusive session lock).
Moved tracking selects only its saved monitor target; the helper still proves
journal, root, incarnation, mode and exact prior binding. A browser receipt must
retain its target and receipt ID. Add parent regression cases for moved CLI
tracking, browser preservation and absent original journal refusal. No schema,
protocol, new authority, state rewrite or retry driver.

The caller supplies the original work-location identity from the retained directory
inode after tracking moves. This also covers zero observer records, where there
is no saved monitor target to select. Existing helper validation proves the
original journal/mode and rejects any differing saved observer binding.

Candidate recovery also encountered the ordinary selected-package guard. Its
verified helper now receives the candidate package through DEV_WORKSPACES_PROFILE;
the CLI retains explicit predecessor host-profile/generation arguments, and the
host holds and rechecks the real predecessor profile under the transition lock.
No actual profile change, new state field or recovery driver is introduced.

Candidate communication cleanup requires the original held transition descriptor
and selected helper. Modern recover-archive now lends that descriptor using the
existing borrowed-transition protocol. CommunicationInvocation names its selected
package; expiry uses that helper while native retirement retains the candidate.
Interactive host dispatch forwards the actual descriptor without changing the
parent lock. Legacy executor behavior remains unchanged. The real Ruby-to-Go
admission test covers both ordinary and interactive dispatch, success/failure,
selected helper routing and continued exclusive parent ownership.
