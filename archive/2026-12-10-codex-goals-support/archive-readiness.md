# Source archive readiness — package R

Read-only diagnosis on 2026-12-10, by `implementer3` in verified session
`2026-12-10-codex-goals-support`. Target: `2026-11-23-pi-goal-completion`.
Lead owns any recovery and archive driver. This report authorizes no operation.
Source and destination private sensitivity markers are absent under the readable
`sensitive-sessions/vpsfree.cz-8a2a555cb2f65b33/`; source manifest is ordinary.

**Result: archive remains blocked by an unresolved forwarded callback. No
applicable supported original callback-result reconciliation path was found.**
Preserve the original hold and frozen runtime contract. Main goal work can
continue independently; archive must wait for a separately established supported
recovery path and the lead's independence decision.

## Exact refusal and cause

`dev-session archive-check 2026-11-23-pi-goal-completion --as-is --json`
returned exit 0 with `ready:false`, 5/6 checks passed, stage 2, one
`conversation` blocker: Pi lifecycle `preflight` returned
`Pi runtime has unresolved work`. `monitorLocal` is `quiescent`, with no operation
IDs. Readiness does not create an archive journal or retire services.

Selected package:
`/nix/store/gq59kakmvh6lwj97biziq072dfx78m8p-dev-workspace-0.2.0`;
its derivation resolves source
`/nix/store/bsyx40xlzl87gwkyqh8m2w410k8hlwaz-source`.
`portal/internal/web/pi_lifecycle.go` calls `CheckLifecycle`, which reaches
`upgradeMembers` and `assertRuntimeSettledExceptInput`. The latter refuses every
nonempty `HeldReason`, even for captured members.

Under user-state root `/home/aither/.local/state/dev-workspaces`, runtime namespace
`pi-runtime/8a2a555cb2f65b336ae8727305f7aaaac277dbdf66f266adde8c8af18bf12836/2026-11-23-pi-goal-completion/bc46650f9dc55588b609f19b7f19fe1025813e9b9feeebbd40a072c71419d7dd/`:

- `members/implementer1/cf36ebbc339648ee14762fcdec6c11e5b26a2750bb17d504f4ad924afeab144f/conversation.json`
  has `HeldReason:"forwarded callback outcome unknown"`; native conversation is
  `d413e55a-d4a3-4265-ae68-b01fdc48a8a1`.
- Its final native `team_message` targets `architect0`, original message ID
  `c1e04408b30c4b4293ca74646e3c084c`. The exact call is at line 1159 and result at
  line 1160 of its retained history
  `2026-11-23T22-43-14-012Z_d413e55a-d4a3-4265-ae68-b01fdc48a8a1.jsonl`.
  Result entry `90587205` says `host result refused or unknown`.
- Recipient `architect0` is `ready` in retained roster revision 13; its initial
  input is `91ba9f48-33c0-4dad-a88c-94e39beb0f8b`. There is no recipient
  submission receipt for `c1e04408b30c4b4293ca74646e3c084c`.
  Absence does not prove nondispatch or settle external effects.
- All 547 input receipts across seven materialized conversations are `Accepted`;
  no pending settings were found. No `team-conflict-recoveries` or
  `input-recoveries` exists at the runtime namespace root. The only exact-slug
  lifecycle record under `worktrees/.locks/` is the ready creation record;
  no archive/removal/revive journal or service cleanup prelude exists there.

## Original recovery limitation

The runtime remains frozen to
`/nix/store/60kkim4kzpy1cp2qvbbyfyd4n5nvy3jf-dev-workspace-0.2.0`, source
`/nix/store/fs6fnbjnc5pg6haydv2rfx10dmz8wsdv-source`.
In both source versions, `callbacks.go` sets the in-memory unknown flag and saves
the durable hold after a forwarded Unknown reply. The frozen supervisor has no
callback-result reconciliation operation. Its documentation explicitly retains
Unknown after cancellation/disconnect; domain idempotency is not a callback
ledger or automatic retry, and idle/unload does not settle uncertainty.

The selected source clears this specific hold only through its fenced
`team_conflict_recovery.go` recovery. The public documented operation is
`workspace-portal pi-runtime upgrade --recover-team-conflict ...`, but it is
**inapplicable to this evidence**:

- The predecessor must advertise exact `piTeamConflictRecovery:1`, or be the
  qualified `/nix/store/g7wvpp2nc9cvsa8pdf1azfdib80kkcjm-dev-workspace-0.2.0`
  legacy image. Frozen `60kk…` has no such marker and is a different image.
- The selected callback must have a positive initial-assignment-conflict proof.
  Its recipient is ready, its native reply is generic Unknown, and its receipt
  is absent. None supplies that proof. Terminal policy-refusal support for
  earlier callbacks does not waive the selected callback's conflict proof.
- Unknown-input retirement addresses an Unknown input, preserves its receipt,
  and refuses independent callback holds; these inputs are Accepted.

Therefore there is no supported recovery command to recommend executing for
this exact callback under the inspected contracts. Reconnect, input Lookup,
same-ID message delivery, host stop, forced deletion and editing/removing a hold
do not establish callback-result reconciliation. No recovery, replay, stop,
private lifecycle helper, state repair or tooling change was attempted.

## Runtime, worktrees and preservation

Read-only exact-store `workspace-pi-host inspect` at 09:24:13 UTC reported the
original instance **running**, active, with no native job:

- Instance `c1da7324-f498-4e50-a61b-ba0de8b2f2f6`, request
  `fa316b55-985a-4d90-a0f2-b4d048fd2c1c`, generation
  `f5758fb12bc3fe102f9859c3201babffe452b09cc3367daa469ba68e90c0b484`.
- Frozen launch digest
  `59142f7589831d8da6dab5f5c1da84c5b1b9e9ac7e821f28d3069dac7c18f701`;
  boot `8f3d3e6c-c527-42bd-aad9-bd1ef3fd7c3d`, invocation
  `1fc21fecda4e46dfac47522c5a6ab81b`.
- Unit `workspace-pi-session@c1da7324-f498-4e50-a61b-ba0de8b2f2f6.service`.
  Running host status is not application readiness or effect settlement.

`dev-session service list TARGET --as-is` reports `registered:false`, known count
0, no history and no cleanup. This excludes the separate Pi host unit; it is not
a general assertion that no processes exist.

Both source worktrees are clean under Git reads with optional locking disabled,
with no untracked or ignored files:

| Worktree under `worktrees/2026-11-23-pi-goal-completion/` | Exact committed head |
| --- | --- |
| `codex-web` | `408ad9f40093ff461a477852e2112acc3c499a74` |
| `dev-workspace` | `eb2dc238abd1cb5f2eb1cae2178343d05c4d6abd` |

Both retain branch `2026-11-23-pi-goal-completion`. No dirty checkout recovery
copy is currently needed; recheck before any eventual archive. Explicit archive
preserves committed heads/branches but removes checkout contents. Source tracking
also contains 194 non-Markdown/non-manifest regular files, including 78 under
`review-evidence/`, plus output links such as `r4-capable-fixture` and
`fragment-lifecycle-result`. Ordinary new archive retains Markdown and
`portal.yml`, discarding raw supporting files/links. The lead should retain any
needed evidence or independent references in this session before archival;
independence of reused code and build outputs remains with architect0 and the
assigned implementation owners, not established by this report.

Preserve original runtime and member mapping bytes, accepted receipts, the native
callback history, roster/binding/creation/authority identities, frozen launch and
host receipt/package roots. No transcript audit or goal investigation was done;
only the specific held member's callback metadata/results were inspected.

## Expected ordinary archive path, once the blocker is genuinely resolved

Lead first establishes reference independence and a supported settlement of the
original callback, retaining its evidence. Repeat the ordinary read-only
`archive-check`; proceed only on a fresh passing result and settled operations.
The user-authorized operation is exactly
`dev-session archive 2026-11-23-pi-goal-completion --as-is`, with its ordinary
confirmation and executor validation. It records neutral `archived`, retains
committed heads, drains its owned runtime, removes worktrees and moves retained
tracking. It supplies neither merge proof nor a deletion authorization.

If that eventual operation is interrupted, preserve its original operation ID,
journal, sidecar and recovery contents, and retry the same ordinary command.
Do not replace an uncertain operation or clear evidence to make readiness pass.
There is currently no archive operation to resume.

Own-session handoff:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/

## R2 — selected generation revalidation, 2026-12-10

The selected profile and stable CLI now resolve
`/nix/store/9lwq98ky4019yd8frm5704yp9ba14phv-dev-workspace-0.2.0`, source
`/nix/store/rpik4p0idkyy1f98agjnxw6c19d66x6g-source`, established through derivation
`/nix/store/jq29ail6xn25q0wim2vgqr2bydy82d96-dev-workspace-0.2.0.drv`.
Own session identity and saved `implementer3` thread/access were reverified.

A fresh ordinary `archive-check` again returned exit 0, `ready:false`, 5/6
passed, stage 2, the same single `conversation` blocker from this new package's
Pi lifecycle preflight, and quiescent local monitoring with no operation IDs.
The exact held member still has `forwarded callback outcome unknown`.
Authoritative runtime metadata still names frozen `60kk…`, the same original
request, generation, instance and digest recorded above.

The complete packaged runtime contract is byte-identical to prior `gq59…`.
Comparison of the 48 non-test Pi runtime Go files plus the lifecycle/backend
caller, team-conflict domain verifier, Pi runtime CLI dispatcher and two applicable
recovery guides (54 files total) found no changed bytes. The sole specific hold
clear remains the same fenced team-conflict recovery; its predecessor and
initial-conflict requirements are unchanged. No applicable supported original
callback-result reconciliation path has appeared.

**Current outcome remains archive blocked.** No source state, runtime, Git
metadata, callback or lifecycle operation was changed. Only this own-session
report was appended; no commit. Running-host evidence above belongs to R's
09:24:13 UTC observation and was not repeated for R2. The unresolved original
effect and unsupported settlement remain intact; no further recovery work is
assigned.
