# Independent final review, follow-up

No Blocking, Important or Advisory findings across the four requested lanes.

The same independent reviewer `/root/guardrail_review` performed this review
directly. Native thread `01a25704-488f-7f80-a11b-ea2729f4c63a` identifies this
agent and its parent in `session_meta`; both original and current `turn_context`
records specify `gpt-6.1-sol`, `xhigh`, danger-full-access and approval never.
The current turn is `01a25747-6317-7a61-bc85-c8fb52267a56`. The installed
`gx5aii4q` catalog independently confirms the unchanged delegated review-purpose
role's model/effort; its file SHA256 is
`21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f`.
No retained session roster exists. I authored only review records, no source,
tests, design or implementation fixes, so independence is preserved. No nested
agents or long checks were used. Risk remains high because this series touches
instruction admission and maintenance fences.

## Complete history and exact heads

- Runtime: `afc4183f6528482ec51a87506ac492473e08cdbe` to
  `1df0bc8a606e937517b852239bccbea6636c88be`. Inspected the complete three-commit
  series and final diff: `f7d8ff46` maintenance wire reuse/tests, `e7587826`
  contributor guide and `1df0bc8a` current-lead preflight/tests. The earlier
  delivered behavior remains intact; the deployed `e7587826` is an ancestor.
- Workspace: `21e31fb356176ce9980485fab555458e49b52363` to
  `37de0ecbeecab9a9b44392e0e9a66ceb6eb80390`, one final runtime pin. Also checked
  the preceding shared-workspace changes from `69e31e68` to `21e31fb3`: only
  initiative tracking changed, without a product or guidance baseline change.
- Configuration: `d1f0f6ebca5e0171aa6e758f16e2a772c37462aa` to
  `f951cf2f749fbac69988ce5595a99f707a2fce8a`, one generated runtime pin with the
  base-to-final changelog.

The prior workspace pin `9627c7bf` has been replaced by the rebased final pin;
configuration updates `16c687aa` and `cebdb6ce` are consolidated. Each logical
consumer stream now has exactly one final update; no redundant repeated pin
commits or obsolete approaches remain. Both locks change only their owning
runtime node and select `1df0bc8a` with hash
`sha256-/TaZkFlqThRHwLH5XBpwOLjDgx9asTgOqE/oAxN0QCM=`. Extension, sibling,
native and codex-web selections/follows paths remain unchanged. Exact prior
rollout SHAs remain in `rollout.md`. No migrations, transitional schemas, stored
format changes or discarded supported behavior.

## Lane conclusions

General: the follow-up fits the user's request to continue CPU optimization.
The new test counts twenty busy/unavailable attempts, requires zero retained
observations and reconciliations, then proves idle progress. It also checks the
current child target and refusal when retained evidence fails after an idle
preflight. Existing authority-schema, revision and incarnation tests still
exercise final admission. The supplied negative control fails when the new
preflight is removed. All intended changes are committed and the three source
worktrees are clean.

Architecture and repetition: the added eleven production lines use the existing
team service and its already-required `RequireThreadTurnsIdle` interface.
`ResolveConversation` opens fresh route inputs and resolves the current lead
through existing binding authority. The pinned codex-web implementation normally
requests one latest turn with `itemsView=notLoaded`; its existing fresh-thread
fallback is unchanged. No new capability probe, backend interface, shared
lifecycle behavior or duplicate validator is introduced. Existing full checks
remain owned by their current components.

Scope and proportionality: this is a small early refusal at the existing
Codex-specific reconciliation boundary. It adds no cache, scheduler, polling
change or generalized compatibility mechanism. No abandoned optional-interface
implementation remains in the series. The earlier bounded wire reuse and
contributor guide remain within their previously reviewed scope.

Risk and compatibility: transition/runtime exclusion, current profile,
maintenance, session/backend and receipt prerequisites precede the new read.
Busy or unavailable preflight returns an error without invoking completion, so
the outer retry loop retains pending work. An idle result still performs full
retained observation, acquires team ownership, rereads the session/profile and
binding authority, verifies native identity, checks current policy and performs
the adapter's existing final idle/submission checks. The preflight result grants
no admission and is not retained. Route changes can defer an attempt; they cannot
authorize a write against stale identity. Deployed predecessor compatibility is
preserved: `e7587826` state and native contracts are unchanged, and the follow-up
produces no new format requiring upgrade or rollback conversion.

## Documentation and verification

Placement/preservation conclusion: the existing README/AGENTS links still lead
contributors to the durable performance how-to. Its bounded-read, work-count and
fresh-admission guidance already covers this optimization. The source comment
and named regression test appropriately own this local implementation invariant;
another broad product page would add no useful contract. Existing maintenance,
upgrade, recovery and opt-in CPU guidance remains accessible and unchanged. No
content was moved or removed. Live measurements and individual rollout evidence
remain in this initiative; there is no documentation placement exception.

Independently ran on committed `1df0bc8a`:

```sh
nix develop --command env DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/guardrail-review-no-provider-catalog go -C portal test -mod=readonly ./internal/web -run 'TestCurrentLeadInstruction|TestReconcilesDeveloperInstructions' -count=1
```

Passed, test execution 1.383 s. Also inspected `round2-quick.log`, the successful
race result in `round2-race.log` (6.042 s) and the failing negative control in
`round2-negative.log`. `git diff --check` passes for all three exact ranges.

Residual delivery limits: current-head application CI/creation smoke, composed
build, authorized compatible activation and continuity checks remain required.
Idle attempts pay an extra bounded native read inside the existing attempt
deadline; busy-path work-count savings do not establish whole-service CPU gains.
Multiple comparable live CPU/profile windows are still needed. This review does
not authorize integration or release the held machine claim.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-performance-guardrails/
