# P5 provider goal-policy compatibility

Latest follow-up: the returned deployed-baseline composition finding is resolved
and handed back source-only to P4 on stopped parent
`e5cec38bb0b724f3fa1afbb1aea374290a296608`. See the final section below for exact
resolution blobs, checks and ownership. P4 owns staging/replay/final head; the
original `77519542` delivery below remains attributed to its original base.

Owner: implementer5. Provider source/docs committed and published at
`775195422aace70534c4ff3761acb22195b135af`; package ready for lead acceptance and
independent review. User-authorized workspace-update pause was resumed after
identity/partial-effect checks; [checkpoint](p5-checkpoint.md) retains that boundary.
The exclusive Git window was returned to lead after remote verification.
No live provider,
machine, package, deployment, merge or session lifecycle operation was performed.

## Scope and accepted contract

The accepted [P5 brief](design.md#p5-provider-created-replacement-leads) preserves
the effective on/off choice through a trusted same-session provider replacement.
Pending policy still refuses new identity intent. Enabled handoff additionally
requires P2's passive exact native-registration proof before new intent and
before/final destination policy acknowledgement. Ordinary active goal, turn,
queue, identity and provider fences remain in force.

The source guard applies only to actual replacement lead participants after
unchanged targets are classified. Selection-only and member changes retain the
lead policy. The automatic provider source resolver now includes the exact
current goal policy rather than returning an unqualified base lead policy.

After the original first commit and strict committed-binding proof, the helper
uses the original runtime EX/team locks to prepare the accepted child's exact
pending policy when an explicit record exists. Its scope comes from the already validated durable BindingKey,
with fresh retained-root/socket and runtime-incarnation checks. It appends an
explicit new-thread grant/revocation through P2's helper, verifies current
binding/identity/tool and native idle/settings postconditions, then clears
pending. Recovery permissions and terminal publication follow that checkpoint.
The short mutable native connection disables implicit resume and closes after
the policy checkpoint; it does not change the original provider observer client.

Genuine Schema0 absence stays absent. Supported setting/creation/fork paths save
pending before any owned automatic grant, so this path has no grant to move.
It uses the original read/proof client to require an idle/nonactive/drained child,
then rechecks committed identity and unchanged absence. It performs no Save,
pause or injection and preserves the exact base policy for automatic fallback.

An uncertain pause/overlay acknowledgement retains destination pending state,
the accepted child, original journal and immutable proof. Original
`restoring-terminals` recovery uses that same child and its persisted desired
boolean, without a new fork or an old-source-scope lookup. Foreign policy is
never treated as absence; changed desired state is not overwritten. The helper
adds no journal field, schema, goal store, worker or policy mismatch bypass.

## Owned files

- `portal/cmd/workspace-portal/codex_provider_goals.go`: narrow provider-owned
  source admission and committed-child policy preparation.
- `portal/cmd/workspace-portal/codex_provider_scoped.go`: source/commit hooks and
  internal profile/authority argument threading.
- `portal/cmd/workspace-portal/codex_provider_worker.go`: exact source lead-policy
  resolution in the existing automatic-provider guard.
- `portal/cmd/workspace-portal/codex_provider_goals_test.go` and
  `codex_provider_scoped_test.go`: focused acceptance cases and the existing
  WebSocket/journal/lock fixture's policy operations.
- `docs/codex-providers.md` and `docs/worker-provider-settings.md`: supported
  setting retention, pending/registration restrictions and same-child retry.
  The provider draft paragraph also reflects schema-6 automatic-goal choices.

P2's main/create/fork, store, generic scope, activation, registration and shared
client/retry source files were not edited by P5. P3 UI/docs and P4 input files
were preserved. No staging or commits occurred outside an assigned Git window.

## Verification

Final source check, Nix repository environment and real pinned modules:

```sh
nix develop --command env \
  DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/2026-12-10-p5-absent-catalog \
  go -C portal test -mod=readonly ./cmd/workspace-portal \
  -run '^(TestProviderForkGoalPolicy.*|TestProviderForkTransaction|TestWorkerProviderForkTransaction)$' \
  -count=1 -timeout=55s
```

Result: exit 0, `workspace-portal` passed in **11.757s**. Gofmt and owned-path
`git diff --check` passed. This covers unavailable registration/pending/foreign
source refusal before effects; effective enabled/off destinations;
ordinary active-goal/turn/queue fences; same-native/member
preservation; pause/append acknowledgement failure, original same-child retry
and immutable child proof; changed/foreign destination policy protection; and
the goal-aware automatic-provider source resolver. The neighboring transaction
tests cover existing accepted-ID, intent, commit and retry recovery behavior.

Tests were written first: the original implementation reproduced the missing
guards and absent off rebinding in 4.299s. The unshipped restrictive enabled-source
expectation was revised before production edits when the lead released effective
boolean retention. Intermediate failures were resolved: all five direct test
callers received the new internal profile argument; P2 fixed a concurrent WebUI
declaration error; strict registration fixtures gained policy-4/storage fields;
the lead queue fixture now targets the lead rather than its retained member.

No additional native overlay run was needed. Exact native source
`2d42293d1d32079068f1e4ed8aa70fdbf146ec01` proves retained developer response items
are excluded from the materialized public turn/item projection:
`thread_history.rs:540–559,609–619`,
`thread_history_projection.rs:88–99`, `thread_processor.rs:3819`. Existing exact
history equality and proof digests remain unchanged. P2's previously accepted
native policy2 evidence owns real retained-overlay/no-start/reload behavior;
this package claims no new native integration result.

Performance: work occurs only during the existing provider transition or its
explicit original recovery. Explicit records use one bounded policy checkpoint/short native
connection per affected lead; absent policy retains the existing proof connection.
There is no periodic work, extra transcript scan, fleet
poll or permanent subscription. Native policy checks are fixed per lead; the
existing provider owner retains its history and receipt reads.

## Documentation and history

| Topic / reader | Authoritative path | Evidence |
| --- | --- | --- |
| Provider handoff/recovery / portal users and operators | `docs/codex-providers.md` | Matches pre-intent registration and pre-publication policy hooks; original recovery sections retained. |
| Worker controls / portal users | `docs/worker-provider-settings.md` | Same setting-retention and pending restriction, linked to provider contract. |
| Native policy/goal APIs / developers | Existing P2 automatic-goals documentation and adapter sources | Reused without duplicating the store/native contract. |
| This execution and temporary branch state / reviewers | This record | Kept outside maintained product documentation. |

The lead applied the direct user-facing writing pass and supplied the exact
inserted text, including the absence qualification. Owned documentation and
staged diff checks passed; the `automatic-goals.md#package-compatibility` link
target exists. No declared hook framework or active Git hook was present, and
no hook was bypassed.

Resolved compatibility finding reported to lead/architect/P2: an absent/default-off
source resolves the base lead policy, while the explicitly prepared off child
resolves base plus disabled-goal text. Existing
`workspacecodex/turn_retry_fallback.go:freshFallbackDestination` compares the
destination policy exactly with `Fallback.SourceProof.Options.ThreadPolicy`.
That comparison would reject continuation if an absent source were materialized
as explicit off after routing committed. Lead/architect instead released
preserving genuine absence. The source/destination base policy now stays equal;
no retry-proof comparison, Snapshot.Options field, source grant or shared retry
owner was changed. The new focused acceptance family covers unchanged base
policy, no write/injection/pause, original same-child commit retry and active/queued
child refusal. The changed-input check passed, exit 0, **1.383s**:

```sh
nix develop --command env \
  DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/2026-12-10-p5-absent-catalog \
  go -C portal test -mod=readonly ./cmd/workspace-portal \
  -run '^TestProviderForkGoalPolicyAbsentKeepsBasePolicy$' -count=1 -timeout=30s
```

Nix substituted source inputs and built the shell environment before this quick
test. No additional native, neighboring-transaction or long check was run.

P2's later root-keyed storage choice retains same-root Load/Save semantics. P5
does not depend on policy filenames or `Absent`. After P2 committed
`902ee21a641454172388ac6555d9573e48ff941c`, the same Nix command limited to
`-run '^TestProviderForkGoalPolicy' -timeout=40s` passed, exit 0, **4.414s**.
The unchanged native and neighboring-transaction results remain attributed to
their earlier runs.

Registered repository base:
`c014e003e6b0d91dd812ea8b65bfc9dee91d7205`. P5 began at
`a6a213fe49018e325cb3d492125578f5baa905cd`, the existing P4 Codex-web goal-control
pin commit. Final P5 parent is
`8e4fb5a9a9e2a86a0e1591fe4cefa207d62f66c8`; final P5 head is
`775195422aace70534c4ff3761acb22195b135af`, subject
`portal: preserve goal policy across provider handoffs`. The seven owned files
above comprise **624 insertions, 26 deletions**. No other path entered the commit.

After a successful SSH push, fresh
`git ls-remote --exit-code origin refs/heads/2026-12-10-codex-goals-support`
returned exactly `775195422aace70534c4ff3761acb22195b135af`. Remote is
`git@github.com:aither64/dev-workspace.git`. The worktree was clean and index empty;
all command sessions were settled. No native/Git effect remains uncertain.

The complete registered base-to-head series is one P4 pin (`a6a213fe`), P2
policy/tool/creation (`902ee21a`), P3 UI (`8e4fb5a9`), then one logical P5 commit
(`77519542`). P5 contains no superseded alternative or follow-up fix history.
The proposed retry-proof normalization and blanket enabled-source refusal were
never committed; final source retains structural fallback equality unchanged.
P5 adds no migration, provider journal/schema version or replacement provider
engine. It is first-unreleased feature work, with no P5 deployment or release.
Original fork-v1/fork-v2 and scoped recovery retain their supported formats and
owners; same-native/member behavior and genuine policy absence remain supported.
No obsolete unapplied P5 history or migration needs consolidation. Lead owns
whole-branch packet acceptance and independent history/migration review.

The accepted check attributions above remain exact: 11.757s covers initial
explicit-policy/neighbor behavior; 4.414s covers the final root-key dependency;
1.383s covers the final changed absence branch. The committed source/tests match
that final passing candidate. Main-approved documentation is included in the
staged diff check; commit metadata did not change source. No confidence rerun
was performed.

Final completion report `e5d7e811-193d-43e4-bd3e-911e9ba8a11e` was confirmed sent
to lead; it explicitly returned the window and reported quiescence. P4 received
the exact final head/window/check disposition directly in message
`0ce4a6ce-1e16-47bf-8eb9-2cf55c786187`. The older pre-update report remains
unconfirmed after one identical retry on resume; its facts are superseded by
the confirmed final report, so no further retry is needed.

At a second user-requested workspace-update pause, source/Git work remains fully
settled. Final packet messages `5800bdcb-90ec-4cb7-b676-744f1706944b` (lead) and
`bb36aa91-21b8-41cd-a1eb-e7b4ba4fa99b` (Q/implementer3) could not be confirmed
during the maintenance hold. Current checkpoint records their outcomes and
stable IDs. The completion/window-return report and P4 message are confirmed;
do not repeat their settled effects. No process or owned child remains running.

After the second activation resume, bound identity and unchanged clean DW
`775195422aace70534c4ff3761acb22195b135af` were verified. The external selected
package is `/nix/store/127sqkky3yn4i0rxddspgm8cqws2x6l6-dev-workspace-0.2.0`;
earlier verification keeps its original source/native attribution. No child,
check or Git effect was replayed. Identical retry of Q message
`bb36aa91-21b8-41cd-a1eb-e7b4ba4fa99b` was confirmed delivered. The optional old
packet-summary report is superseded by the confirmed completion receipt and
current saved evidence; no further retry is needed.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/>.

## Deployed-baseline composition follow-up

Lead returned this concrete compatibility finding after accepting original P5.
Read the released design's “P4 preservation of the selected deployed source” and
P4's exact selected-profile/source receipt. Selected package
`/nix/store/127sqkky3yn4i0rxddspgm8cqws2x6l6-dev-workspace-0.2.0` is proven by P4
byte comparison to committed DW `57aebea9033e3dd683e9563e57801ff4593c814a`,
including deployed bounded-history commit
`4f400680037c76bb589b0e2e7c855db0b45e946d`. No broad foreign audit or live operation
was undertaken. This is source composition, not a P5 deployment or integration.

P4 dispatched the stopped application of original
`775195422aace70534c4ff3761acb22195b135af` (original parent
`8e4fb5a9a9e2a86a0e1591fe4cefa207d62f66c8`) on composed parent
`e5cec38bb0b724f3fa1afbb1aea374290a296608`, which retains the installed baseline
and replayed pin/P2-fixture/P3 source. Exact dispatched index stages were verified
before editing:

| Path below `portal/cmd/workspace-portal/` | Base / stage 1 | Ours / stage 2 | Theirs / stage 3 |
| --- | --- | --- | --- |
| `codex_provider_scoped.go` | `3968ce1b77685be29bd09e7469f8d7e782c4780d` | `d340b38a4e5caa839d0fd5ccb1d3e5775b25ad07` | `615aa709fdd234f3a77be2f18d9d9c9cea4dd65b` |
| `codex_provider_scoped_test.go` | `fb864d85f2d841b9199b73c129b2e416f70bdff8` | `e6d4d9250202c3a2150638cec30ea3fbc5d64f89` | `aa2f203b9c5bc979c4f123768a04a4cfa7b17981` |

The source resolution preserves the installed wrapper/common-helper split and
metadata/history capture split. The existing profile argument reaches
`recheckProviderForkScopeHistory` through the wrapper and all three direct calls.
The goal-policy `newIntent` guard executes in that common helper after socket
epoch proof, so metadata-only admission cannot bypass it. Capture/reservation
retain empty history selection; between participants selects only the next
source; the full post-pause and mandatory complete final comparison remain.
Original same-child recovery, genuine absence and explicit on/off preparation
are unchanged. Fixture resolution combines installed history counters/change
simulation with goal/profile/queue state and initializes all required maps.
Neither whole input side was selected or copied over the other.

First affected check, against the stopped composed checkout with resolved two
files and read-only module pins:

```sh
nix develop --command env \
  DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/2026-12-10-p5-absent-catalog \
  go -C portal test -mod=readonly ./cmd/workspace-portal \
  -run '^(TestProviderForkGoalPolicy.*|TestProviderForkTransaction|TestWorkerProviderForkTransaction|TestProviderForkSavedRecoveryEpoch|TestProviderForkCaptureReadiness|TestProviderForkHistoryReadScaling|TestProviderForkFinalHistoryRecheckPreventsPublication|TestProviderForkPostPauseHistoryRecheckPreventsIntent)$' \
  -count=1 -timeout=90s
```

This completed in **19.380s**, exit 1, with exactly one failure:
`TestProviderForkGoalPolicyDoesNotOverwriteDestination/changed-desired`. All
other selected goal/admission/retry/history-count/post-pause/final-proof cases
completed without failures. Diagnosis: that case still used genuine policy
absence, so the accepted no-injection path correctly never invoked its intended
append-race callback. No production defect or history-proof failure was found.

Before touching a third path, P5 reported the exact fixture seam. P4 released
only `codex_provider_goals_test.go` in addition to the original two source paths.
The six-line correction seeds exact source Schema1 explicit-off solely for
`changed-desired`; no assertion, absence case, other mode, schema or production
helper changed. Rerunning only the affected family passed, exit 0, **0.953s**:

```sh
nix develop --command env \
  DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/2026-12-10-p5-absent-catalog \
  go -C portal test -mod=readonly ./cmd/workspace-portal \
  -run '^TestProviderForkGoalPolicyDoesNotOverwriteDestination$' \
  -count=1 -timeout=30s
```

Unchanged cases were not repeated. The first batch remains honestly recorded as
failed, with its passing-case scope retained and corrected family proven by the
second command. Final composed-head quick checks/review remain lead/P4-owned.
There was no native/long campaign, new harness or deployment operation.

Final source-only delivery hashes:

| File below `portal/cmd/workspace-portal/` | Git blob (hash-object without writing) | SHA-256 |
| --- | --- | --- |
| `codex_provider_scoped.go` | `410535a24ce57e285bd9e7f53f0be1ef91d8f7ac` | `a2eb4d977e90eef2e953da488e4677df7b7f54ec3ed50de52e2b0e06bf8f1730` |
| `codex_provider_scoped_test.go` | `4ab53e378a6ccc976df99767840316f5b045127e` | `17adf4e290c12af1ac4896b2dd1c696d21f86d25c28ca2adc9d23baa050f0027` |
| `codex_provider_goals_test.go` | `0b66a31a82df9785b41024fbd6d2079865de86a0` | `08b640c259f43e2e12fd5bafc3f2391a3aa3580b1bd909f6254f309966740284` |

Gofmt and owned-path diff checks passed; no conflict marker remains. All six
original unmerged index entries remained unchanged, and the third file's index
still referenced original blob `d23eb403a035d8eaa123cfe00bb08764e5fe0fec` at handoff.
P5 performed no index/stage/rebase/commit/push operation. Source was declared
frozen/quiescent in confirmed P4 message
`1ba75245-b912-4452-b9fb-a8d1051c9539` and confirmed lead report
`ac398cb7-30e2-40c3-8dd3-5585de974734`; no command or child remained active.

The history-read-count regression covers worker, session and workspace scopes:
two full source comparisons for the first participant, three for later
participants, with child verification retained. Goal checks add no transcript
scan or permanent activity; metadata-only boundaries retain fresh goal admission.
No product prose changed, because supported behavior is unchanged.

This resolution is substantive composition rather than an automatic
patch-equivalence claim. The five deployed baseline commits remain P4's original
ancestors. P4 supplies final original/replayed/cumulative ranges and final head;
P5 adds no migration, provider schema/journal or retry equality/Snapshot change.
Whole-composition independent review and any resulting P5 fixes remain required.
