# Aitherdev first-use parent preparation

The detached `cutover.sh` joins the site guards, one-use locked
provisioning and router reopening for review. The lead accepted the
existing router condition with a positive sole-registration and no-bypass
check at the cut. The disabled-only installation has its own command path
and approvals. The actual first-use plan and live inputs remain late-bound.
[Wednesday operator preflight](../first-use-operator-preflight.md)

The separate `declaration-only.sh` handles the three exact clean solo
declaration changes. Fixed-write needs a distinct approved operator window
whose receipt is checked before selection and around reopening. Withdrawal
uses the same app and helper with the reviewed fixed-read declaration.
Both entries use the established Confctl administrative route and the
proven UTF-8 environment for Confctl children.
[Plan, approvals and recovery](plan-inputs.md)

## Ingress and quiet window

The reviewed persistent mask and drain of
`workspace-portal@vpsfree-cz.service` closes the workspace backend. Aitherdev
HTTPS still reaches `workspace-router.service`. The router uses the
registered hostname and aliases and dials the ordinary workspace
`portal.sock` for each request. When that same portal listens again, the
running router can immediately forward traffic. A portal-only mask cannot
also keep HTTPS closed during private readiness verification.
[HTTPS upstream](/nix/store/l7dna4p14b3m711qnxinjnj3kpvka8nv-source/nix/host-module.nix:656) ·
[Router selection and backend dial](/nix/store/l7dna4p14b3m711qnxinjnj3kpvka8nv-source/portal/cmd/workspace-portal/router.go:86)

The existing persistent systemd false start condition works for the router
as an independent ingress fence when its actual listener serves only this
registration and aliases, with no alternate route to the backend. The exact
evaluated machine list for Aitherdev has no machine or builder command health
checks. Confctl checks system `SystemState=running` and
`firewall.service` active. Neither check requires the router or the portal.
Keep nginx and unrelated routes available. After verification and lock
release, restore the private portal while the router remains fenced. Check
its selected process and socket and the private plain HTTP `GET /healthz`
with the registered host. Verify the saved-scope reader and native continuity
before restoring the router's original state. Both services use
`Type=simple`. The parent waits within a five-second local deadline for
each selected executable and listener, clamped to the approved write
window. Check ordinary access after reopening. If the
listener or health-check boundary differs, hold for a reviewed exact
alternative.
[Exact evaluated machine list](/nix/store/zmjshn5b18pxwna74jh9w7xlhzphwp22-machine-list.json) ·
[Read-only health route](/nix/store/l7dna4p14b3m711qnxinjnj3kpvka8nv-source/portal/internal/web/server.go:1130) ·
[Proposed cutover ordering](../rollout.md#inside-the-detached-parent)

The trusted single operator must establish the quiet window at the cut.
Snapshot actual client and pane PIDs, in-flight work, pending lifecycle and
coordination jobs, disposition of direct and older launchers, and the
process trees of named daemons and owned transients. Establish that the lead
is the sole operator, stale or direct launchers are absent and no user,
automation or other session will dispatch during the window. Defer if
existing work would be interrupted. A package lock covers participating
writers and cannot prove this operator exclusion.

Use the reviewed persistent portal mask and false start conditions for the
actual writer set. The known names include
`workspace-codex-reconcile.{path,timer,service}`,
`workspace-codex-reconcile-pending.service`,
`workspace-tracking-sync@vpsfree-cz.{timer,service}`,
`workspace-auto-archive@vpsfree-cz.{timer,service}` and
`workspace-coordinator.service`. Reconcile provider/maintenance workers,
operation-owned units and scheduled starts against the live census.
Snapshot exact links, aliases, drop-ins and states before any change. An
already installed portal instance link may occupy the mask path, so retain
and check that exact link before replacing it and verify restoration from
the snapshot. Verify effective masks and false conditions, no queued starts,
zero applicable writer PIDs and drained old cgroups after each switch.
Prove persistence across rollback and actual next boot. Never stop active
sessions, Codex or tmux to obtain exclusion.
[Exact site order and cut-time requirements](../rollout.md#inside-the-detached-parent)

The site parent verifies the current typed machine claim before exclusion
and after closing the provisioning descriptors. The ordinary
`verify-machine` path acquires generation SH. Keep it outside EX.
Preserve the owning claim and exclude concurrent custody mutation through
the operation. For the router, the prepared function writes the original
unit snapshot under `receipt_dir` and uses an exact persistent
`router_dropin`. Require the reviewed skipped-start and cgroup proof
before consuming the attempt. During both Confctl activations, recheck
the exact condition, active state and jobs. Call `reopen_workspace_router`
only after restoring the selected private portal and all prerequisite
writer and reader states. Its readiness predicate runs before the condition
is removed. Preserve its before snapshot for recovery.
[Claim admission source](/nix/store/l7dna4p14b3m711qnxinjnj3kpvka8nv-source/libexec/workspace-coordination-host.rb:257) ·
[Existing skipped-start proof](../gcroots/offline-storage-a51d0197.6co8uGu0/driver-render.py)

## Locked sequence review

`cutover.sh` owns the named systemd invocation checks, approved plan,
quiet-window checks, persistent fencing, atomic receipts and recovery
holds. It sources the sequence and exact site/router guards in this
directory. Provide the exact cut-time input file and review digest.
[Plan inputs and recovery](plan-inputs.md)

1. Verify the corrected disabled pair, exact current approval, claim, roots,
   host access, ordinary native continuity and effective boot. Establish the
   single-operator quiet window. Snapshot and persistently fence the actual
   writer set, mask the exact portal and join its descendants. Use
   `fence_workspace_router` under the proven sole-registration condition.
   Prove skipped starts and zero jobs or workers before acquiring EX.
2. Call `provision_locked_pair` once. The parent owns the locks and fence
   through the two synchronous activations and child calls. It checks the
   persistent router condition as part of every site guard. On refusal,
   reconcile the original effects before releasing the locks. Restore the
   disabled state on preselection contention only after unchanged-state
   proof. After any unproved effect keep access closed.
3. After successful verification and joining all children, close FDs 8 and
   9, then reverify the claim. Restore the exact portal link and start it
   privately. Check app, schema-3 read authority, local readiness and
   saved-scope identity. Restore the other exact writer links and triggers
   in the approved order with Archive held through saved-scope proof.
   Reopen with `reopen_workspace_router` last and verify the ordinary route,
   New denial, Codex/tmux continuity and read readiness.

If reopening returns uncertain, the parent attempts to restore its exact
router condition and stop only this router under the same approved quiet
window. It records either the closed-router refusal or a distinct uncertain
router state. The original snapshots remain for the lead's reconciliation.
The same reclosure applies if either terminal receipt fails after reopening.
Separate dispatch receipts retain the original pre-dispatch evidence.

Before calling `provision_locked_pair`, the parent fixes these values:

| Input | Exact binding |
| --- | --- |
| `owner_uid`, `workspace_name`, `workspace`, `state_root` | UID 1000, `vpsfree-cz`, `/home/aither/workspace/ai/vpsfree.cz`, `/home/aither/.local/state/dev-workspaces` |
| `profile`, `package` | The state root's profile link and the exact selected/rooted corrected package. The corrected metadata expects `/nix/store/y51ddgzpav5psa42phr5hscdrfsmr7jy-dev-workspace-0.2.0`. Use the joined generation ledger to prove the output. |
| `transition_lock`, `authority_dir` | State root's `transition.lock` and `/run/user/1000/dev-workspaces/vpsfree-cz/authority` |
| `schema1_*`, `provision_read_*` | `checkout`, `generation` and `system` from the exact clean worktree and rooted generation ledger for each phase. Schema 1 source `0e8a2847`, provision-read source `650c3f00`. |
| `confctl_bin`, `flock_bin`, `jq_bin` | Verified immutable tools in the prepared environment, with the exact noninteractive Confctl path for these generations |
| `record_dir`, `intent`, `create_input`, `verify_input` | Owner-only rollback-independent location, fixed for this machine/UID/registration. The two input files follow the existing rollout JSON contract. The 0600 intent binds the original attempt, evidence/approval/claim, boot, registry identity and digest, profile, package, both declarations/generations and the input file digests `create_sha256` and `verify_sha256`. Use one durable slot `first-use.consumed.json` and separate `first-use.checked-close.json`. Both retain the exact approved intent bytes. Keep files private and record only phase and evidence references. |

`assert_site_cutover_guard` verifies the installed stage
and static/dynamic site facts with FDs 8 and 9 closed in that child. At every
phase it binds the claim, boot/current/selected system, profile and registry
identity, original native activity and fence to the approved plan. Under
schema 1 it verifies the root-owned 0444 declaration byte-for-byte, exact
scoped helper and manual template, zero instances, both private state leaves
and the five-name absence gate. After create, the matching stores are
expected. At provision-read and verified it checks the exact read
declaration, same helper, durable receipt pair and retained fence. The
supported child still performs its full inventory and store admission.
The parent records phase, hold and exit atomically in the private unit's
receipt directory. Failed activation or child effects preserve the last
dispatch receipt and keep any owned descriptors in the held invocation.
[Exact site source selection](/tmp/s5-site-terminal-restore.BHbfHuVO/sources.tsv) ·
[Input construction and detached invocation](../rollout.md#prepare-and-launch-the-detached-first-use-parent)

The sequence checks the input files, takes nonblocking EX in order on
the existing files, then checks named and held inode and fdinfo at each
guard. Confctl receives neither FD. Only the matching provisioning
commands receive the two descriptions as 4 and 5. The sequence exclusively
consumes and syncs the slot before dispatch, persists checked close after
the real create child returns success, and treats changes to either record
as a hold. The parent still owns the locks on every return. On an uncertain
activation, hold the fence and join or reconcile the original effects before
releasing those locks. With durable checked-close evidence use the existing
forward-to-read recovery procedure. Never re-enter the create sequence
for recovery. On contention before any declaration change or consumption,
prove the disabled pair and restore the original state under the approved
parent.
[Child and recovery contract](/nix/store/l7dna4p14b3m711qnxinjnj3kpvka8nv-source/docs/snajpagent-runtime-host.md:47)

## Disposable checks

The component controls cover
exact order, read-after-ack, descriptor isolation and retention on failure,
duplicate attempt, bad decision input, existing slot symlink, lock
contention and replacement, uncertain create and both activation and read
verification failures, and changed acknowledgement. The router cases
cover readiness before release, leaving an originally inactive router
inactive, refusing a queued start or failed private readiness, and
preserving a foreign drop-in. The stand-ins operate on temporary files
and use actual Linux flock and fsync. No service,
Confctl activation, managed store or real route ran. The earlier disposable
guest supplies the independent child/FD proof on v1 stores. Actual site
fence, restart and reopening and the installed v2 pair remain open.
[Component controls](check-disposable.sh) ·
[Joined parent controls](check-joined.sh) ·
[Existing v1 child proof](../gcroots/offline-storage-a51d0197.6co8uGu0/result.md)
