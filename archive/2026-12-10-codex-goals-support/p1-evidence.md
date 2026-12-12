# P0/P1 native goal plumbing evidence

Implementer1, 2026-12-10. Source/quick-check deliverable for lead acceptance and
the final independent review packet. No integration, deployment, package
selection or session lifecycle action was performed.

## Revisions and ownership

- Repository: `git@github.com:aither64/codex-web.git`.
- Worktree: `worktrees/2026-12-10-codex-goals-support/codex-web`.
- Branch: `2026-12-10-codex-goals-support`.
- Base: `d69f424f00757c503f34ec54aab0aa118ec137e4`.
- Final head: `162f2ace125c5324cc30f70f18971b0415651cd0`.
- Superseded published head: `4e2c34f8b177d0058e7b6a5f1d9862bd55d0b5fa`;
  consolidated before final review as described below. Earlier check results
  retain that attribution.
- One commit: `goals: expose native controls and scoped Stop support`.
- Default was freshly fetched and remained at the base before publication; no
  rebase or history refresh was needed. Fresh `ls-remote` verified the feature
  ref equals the exact head above and `master` remains at the base.
- Exclusive CW source/index/commit window remained with implementer1. No DW
  files, peers' worktrees or default branches were modified. Root tracking and
  evidence remain for the lead's normal tracking cadence.

## Delivered scope and interface

Seventeen files, 1,605 added and six removed lines. Native and neutral/HTTP code
account for about half; the remainder is focused tests, the bounded native
callback fixture and reference documentation. There is no second goal store,
continuation engine, scheduler, model or Pi implementation.

| Files | Behavior |
| --- | --- |
| `codex/goal.go`, `codex/client.go` | Passive typed get; set/clear with trusted provenance; omitted/null/positive budget updates; response/event validation; explicit disabled/unknown errors; optional Stop composition. Raw `Client.Interrupt` remains native turn interruption, with a typed `ErrNoActiveTurn` preserving its prior error text. |
| `conversation/backend/goal.go`, `operations.go` | Optional neutral goal read/write and Stop providers, exact native goal values/status meanings, semantic draft comparison ignoring usage/updatedAt progress. |
| `conversation/goal_codex.go`, `backend_codex.go`, `legacy.go` | `CodexGoalOperations(reader, writer, stopper, turns)` reuses native mapping from supplied scoped providers; explicit `Target.GoalRead/GoalWrite/Stop` seams. Required `conversation.Client` unchanged. No global-client unwrap. |
| `conversation/goal.go`, `handler.go` | Capability-checked strict `/goal`; exact/unique fields, expected-goal conflict check, idle-only manual edits; `/interrupt` uses optional Stop under Interrupt grant. Full goal details are omitted without GoalRead, including partial responses. Native diagnostics are not exposed as stage text. |
| `conversation/assets/conversation.js` | `goal(options)`, `mutateGoal(change, options)`, optional `Error.stop`/`snapshot`; one request, no mutation replay or separate timer. Existing SSE invalidation/refresh ownership retained. |
| `codex/goal_test.go`, `conversation/goal_test.go`, browser/protocol corpus | Passive/wrong/disabled/missing evidence, nullable budgets, Unicode bound, clear absence versus uncertainty, exact payloads/grants, counter-progress conflict behavior, scoped adapter and idle admission, pause-before-ordinary-interrupt ordering, budget-limited nonactive result, Interrupt-only grant/redaction and browser partial-error serialization. |
| `codex/goal_callback_integration_test.go` | Disposable actual native/MCP callback feasibility fixture; production policy and lock admission deliberately excluded. |
| `docs/reference.md` | Library reference for owning types, native effects/limits, optional embedding/HTTP/browser behavior and partial Stop outcomes. |

P2/P3 received the exact exported signatures directly. The shared scope is the
retained lead; DW owns current authority, automatic setting, instruction changes,
MCP caller admission and UI. P1 does not claim that a loaded resume acknowledgement
proves effective developer-policy replacement. No subscription teardown mechanism
was added. P2's supported developer-message refresh proof remains its own work.

`StopGoalWithInterrupt(ctx, id, callback)` pauses then invokes the application's
ordinary interruption/cancellation callback, including when idle, and reconciles
the goal. DW can preserve its existing retry/provider suppression. Unknown pause,
interruption or reconciliation remains incomplete; a native limit state is
non-active. Native clients remain concurrent last writers: this is not CAS or an
atomic multi-client Stop, and no uncertain mutation is replayed.

## Quick checks

Passing checks used the repository's Nix environment. No extra final native
integration run was launched before independent review.

| Check | Result |
| --- | --- |
| New focused Go tests in `./codex`, `./conversation`, `./conversation/backend` | Passed. Final focused pass after clear-result coverage: codex 0.131s, conversation 0.030s. |
| `nix develop --command env TMPDIR=/tmp go test -mod=readonly ./... -timeout 120s` | Passed: example, codex (29.294s), conversation, backend. Native suites remain skipped without `CODEX_WEB_TEST_BINARY`; P0 is recorded separately below. |
| `python3 test/codex_protocol_contract.py /tmp/codex-goals-current-contracts-implementer1/schema` | Passed against offline schemas exported by installed Codex 0.174.0. Final corpus includes all new native call sites, nullable budgets, all statuses, goal notifications and true/false clear results. |
| `node --check conversation/assets/conversation.js` | Passed. |
| `node --test test/conversation_browser_contract_test.cjs test/sync_browser_contract_test.cjs` | 23 passed, zero failed/skipped. Includes exact goal HTTP serialization/cancellation and a partial Stop making exactly one request. |
| Focused HTTP/Stop Go tests after lead's visible-text finalization | Passed (0.023s). Codes/types unchanged. |
| `gofmt`, `git diff --check`, staged whitespace check | Passed. No declared hook framework or active pre-commit/commit-msg hooks were present; none was bypassed. |
| Original P1 GitHub `Check` / `nix flake check` | [Run 48518440926, attempt 1](https://github.com/aither64/codex-web/actions/runs/48518440926), workflow 354268218, superseded head `4e2c34f8b177d0058e7b6a5f1d9862bd55d0b5fa`: completed/success. Terminal state read once after publication; no CI wait or duplicate watcher. This is package/source coverage, not final native integration. |
| Final P1 GitHub `Check` | [Run 48520048648, attempt 1](https://github.com/aither64/codex-web/actions/runs/48520048648/attempts/1), workflow 354268218, exact final head `162f2ace125c5324cc30f70f18971b0415651cd0`: terminal SUCCESS. Lead's runtime observation operation `0b110b99-04d2-48bd-8f07-024706464c7d` acknowledged `executionOwner: runtime-ci` and delivered the exact terminal result. No duplicate watcher or additional status poll/check. |

At the original P1 milestone, the whole suite preceded the last added clear-result test and lead's visible-text
changes. Focused native/protocol coverage and then the affected HTTP/Stop tests
were rerun for those later inputs. Commit preparation changed only reference
line wrapping after the matching passing checks. The later optional-read change
and its affected checks are recorded separately below.

## Accepted P1 optional-read follow-up and consolidation

P3 found that a hung optional goal read in its joined transcript/goal refresh
could consume the required transcript's full deadline. Lead returned that one
current-package gap; architect released the existing request-deadline seam in
`design.md:485`. No new UI timer, sync API, controller or public tuning surface
was introduced.

The final head adds only these changes relative to the original P1 head:

- `conversation/assets/conversation.js`: `client.goal()` privately uses
  `min(refreshPolicy.readDeadlineMs, refreshPolicy.transcriptDeadlineMs / 2)`
  (currently 10 seconds). Its existing request controller/composed cancellation
  participates in the existing abort-race pattern, covering both fetch and body
  parsing even if the transport ignores cancellation. Settlement or parent
  cancellation clears its timer and abort listener. Other deadlines and mutation
  behavior stay unchanged.
- `test/sync_browser_contract_test.cjs`: five focused cases in the existing
  shipped-module/Node fake-timer tests cover fetch/body deadline, client/request
  parent cancellation, already-aborted admission, late settlement/no extra
  request, and success timer/listener cleanup. P3 owns the actual joined-read
  composition and healthy-transcript acceptance in DW.

Affected checks passed in the repository Nix environment:
`node --check conversation/assets/conversation.js` and
`node --test test/sync_browser_contract_test.cjs test/conversation_browser_contract_test.cjs`:
28 passed, zero failed/skipped (1.937s). `git diff --check` passed. No unchanged
Go, schema or native feasibility check was repeated. The original Go/native/API
and reference inputs are byte-identical outside these two files; their passing
evidence above remains attributed to its original input and relevant unchanged
scope, while the changed browser code has fresh checks.

Lead granted the exclusive CW follow-up window and instructed consolidation.
The original unmerged feature commit was amended, leaving one logical
base-to-final-head commit. The difference is substantive, bounded client behavior,
not whole-patch equivalence. `git range-diff d69f424..4e2c34f d69f424..162f2ac`
records that disposition in
`p1-deadline-range-diff.log` (untracked/disposable). An exact old-to-new diff
excluding the two files above is empty. No obsolete predecessor is retained in
the final feature series; default history was not rewritten.

No deployed/released/supported boundary requires the intermediate head. The
selected application at consolidation was
`/nix/store/9lwq98ky4019yd8frm5704yp9ba14phv-dev-workspace-0.2.0`; its source
`/nix/store/rpik4p0idkyy1f98agjnxw6c19d66x6g-source` still selects codex-web
`d69f424f00757c503f34ec54aab0aa118ec137e4` in both `portal/go.mod` and
`flake.lock`, as does current DW default. Prior feature publication and temporary
local test consumers supply no supported boundary. The feature push used an
explicit lease for old head `4e2c34f...`; the final remote proof and CI receipt
are reported to lead. P0 fixture checksum, native/API contracts and accepted
preliminary-evidence limits are unchanged.

Nonpassing preparation results were diagnosed and are not counted as passes:
an initial direct Go executable omitted the Nix C compiler environment; the
ordinary Nix command resolved that. The first whole Go run hit an existing
Unix-socket path-length failure under Nix's longer `TMPDIR` prefix. Setting
`TMPDIR=/tmp` inside the Nix environment fixed the same suite without changing
its fixture/assertions. A focused test had one unused import, removed before the
passing checks. The protocol call-site corpus initially retained a third
interrupt request after Stop was refactored to the ordinary callback; removing
that obsolete corpus entry restored exact call-site coverage.

## P0 feasibility pass and input identity

The accepted pre-implementation feasibility fixture runs actual Codex App Server
and actual stdio MCP. Only inference and the minimal tool endpoint are synthetic.
It uses a private native home, project, thread and loopback provider, with no
operator credentials, managed session goals or production setting/UI dependency.

- Exact binary: `/nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0/bin/codex`.
  The executable is the 0.174.0 runtime already identified in `current-contracts.md`.
- Fixture/helper is entirely
  `codex/goal_callback_integration_test.go`: parent
  `TestPinnedCodexGoalCallback`, self-executed stdio
  `TestGoalMCPHelperProcess`. No Python helper was needed.
- Fixture SHA-256:
  `c2c5065238b062b2d2c745711f8204b29e9124aa3c7f1483e30deec86028b869`;
  Git blob `637051499a1650483ccc223fc89aa2c25880b36d`.
  It has not changed since the successful run and is included in the head above.
- Tested identity was a dirty worktree based on `d69f424...`, containing the
  P1 work in progress and this exact fixture. The test deliberately used raw
  requests and existing native lifecycle helpers, not the new HTTP/Stop helpers.
  No exact final-head native or production-policy proof is inferred from this
  early run. Its checksum binds the fixture assertions, not a fictional clean
  revision or immutable snapshot of every concurrent WIP file.
- Command: `nix develop --command env CODEX_WEB_TEST_BINARY=<binary-above> go test
  -mod=readonly ./codex -run '^(TestPinnedCodexGoalCallback|TestGoalMCPHelperProcess)$'
  -count=1 -timeout 45s -v`, launched through `dev-session service run`.
- Successful service: `goals-callback-feasibility-4`, resource
  `c2c364b8-bbde-4e7b-9c24-4d29b6bd0d14`, registry
  `3a4e7821-3a8b-4e06-a792-920120d38405`, unit
  `workspace-session-c2c364b8-bbde-4e7b-9c24-4d29b6bd0d14.service`.
- Result: fixture passed in 1.15s, Go batch 1.169s, exit 0. It proves an active
  native turn can await MCP while the exact `_meta.threadId`-scoped callback
  amends objective through `set(origin:automatic)`; positive usage, elapsed
  counter, allowance and creation time are preserved. The callback returns to
  the same native turn. Pause-before-interrupt leaves one interrupted turn,
  paused goal and exactly two model requests.
- Raw journal: `p0-native-callback-pass.log` (untracked/disposable). Final
  authoritative service state was active/exited, `ExecMainStatus=0`, empty
  `ControlGroup`. The harness stopped and joined native PID 1808179. The source
  command and owned test/native processes ended; no running test effect remains.

Three earlier fixture setup failures remain attributed to their actual runs:
resource `34b80aa8-d32f-43f8-9299-6ff033fdc2b7` rejected nil shell environment;
`a549e0c7-0c9f-4101-a2cf-66df8542e5b3` rejected a bootstrap marker without the
thread ID; `5fa048dd-301a-4851-8a2d-409c735c8f14` used an obsolete flattened tool
name and then hit a blocked HTTP cleanup/45s test timeout. The final fixture uses
the source-backed namespace/name pair and explicit provider release. All four
service commands are terminal. Registrations were left intact; no service/session
stop, archive or deletion action was used as completion cleanup.

## Review, history and remaining dependency

- Risk: high, because this changes public native/HTTP contracts, optional
  authorization grants and cancellation composition. Suggested lanes: general,
  architecture/repetition, scope/proportionality, risk/compatibility. Lead owns
  reviewer selection/invocation and acceptance.
- Complete base-to-head series is one logical feature commit. There is no
  obsolete predecessor, repeated pin stream, dependency/generated update,
  migration or persisted schema. No migration was merged, released, deployed or
  externally consumed. The preliminary fixture history is in this evidence,
  not retained as obsolete code commits.
- Documentation routing: native goal/control semantics → library integrators,
  reference → `docs/reference.md` → typed client/neutral/HTTP tests and native
  source/schema. Individual P0 execution/revisions → lead/reviewer, session
  evidence → this file and the raw journal. User-facing HTTP/reference text was
  finalized directly by lead before commit; implementer applied the exact edits.
- Remaining: final independent review, future exact-head packaged/native
  integration and DW pin/consumer composition under P4. No final readiness,
  deployment or default-branch integration claim is made. P0 mechanics do not
  prove P2 production permission revocation, lock ordering or user-flow acceptance.
- Old-session uncommitted/transcript content is no longer a dependency of this
  package. Preserved source refs suffice. No new package is started without lead
  acceptance/capacity/assignment.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/>.

## Workspace update checkpoint

User requested a restart checkpoint during Q evidence confirmation. P1 remains
accepted at final published head `162f2ace125c5324cc30f70f18971b0415651cd0`;
its final CI success is recorded above. No new package, source edit, check,
commit or native goal mutation was started for Q. Q received the existing
base/head/history/compatibility/check-gap confirmation directly as same-session
message `a7e6096b-53ee-4cec-ae5d-32490468b619` (acknowledged turn
`01a25fa9-e300-7f80-92de-311a9f807c49`).

The compact lead confirmation report used message ID
`158658a6-31d9-4c57-a0c7-4616c051047d`. Its first call returned delivery
unconfirmed and explicitly requested an identical retry. One identical retry
in functions cell `g231:121` also returned unconfirmed before this turn ended;
the cell is complete. Do not send a new report ID for that message or claim
acknowledgement. If still useful after activation, retry the same ID and exact
text. This concerns report delivery only, not a source or native mutation.
The retry text is preserved verbatim in this conversation/tool call.

No owned child remains active: the sole P0 watcher finished and reported its
terminal result earlier. No native process/test/check remains owned or running
from this package. Queued prompts and goal state are untouched. Resume only on
the supplied activation command, inspecting this checkpoint and the pending
report result before retrying. Current package findings ownership remains with
implementer1; no further package is assigned.

After the user-authorized update resumed, implementer1 reverified
`dev-session current` as the bound slug; both identity environment variables
remained absent. The roster still binds implementer1 to its retained thread with
workspace-write access. CW's worktree/index are clean at accepted head
`162f2ace125c5324cc30f70f18971b0415651cd0`; fresh SSH remote evidence matches
that feature head and leaves default at `d69f424f00757c503f34ec54aab0aa118ec137e4`.
The selected workspace command now resolves to
`/nix/store/127sqkky3yn4i0rxddspgm8cqws2x6l6-dev-workspace-0.2.0/bin/workspace-host`.
No child/check/source/native mutation was restarted. Current lead state assigns
the missing final native-composition fixture to P2/architect; it does not change
accepted P1 or authorize another package here.

The original compact report was retried with identical ID/text after those
reads and is now acknowledged: message
`158658a6-31d9-4c57-a0c7-4616c051047d`, receipt turn
`01a25fb6-aa63-77a1-89db-77254184b131`. Q's earlier acknowledged confirmation
was not resent. All owned command sessions are terminal; queued prompts and
goal state remain untouched. No further P1 work is pending absent returned
findings or an explicit package assignment.

## Exact failed-creation recovery proof preparation

Implementer1 reverified current identity and roster47 (saved Sol6.1/xhigh,
workspace-write), then prepared two fixed, private scripts for request
`2b70a209-9e0b-42a3-9306-eaf178d55a65` and its original durable root. No live
proof or recovery action ran. `p1-creation-2b70-proof-prep.json` is the complete
private binding/result contract (current SHA256
`d1ddaa92d30c227c9e6abfb442774baf53fe709de2d3bd82aedaf14bb9e2ee64`).

Preproof: 230 lines, SHA256
`751a34e4eb6d45785fd094065dde5e07bd657135d70abce33d44335fb4e87ef1`.
Postproof: 230 lines, SHA256
`1ed3f24267ab2e94fd135be6ed70848b8f3487a339b4c2fdaffa6e10ea0c04f1`.
Both passed `bash -n` and embedded-Python `ast.parse` without execution.
Their exit0/compact JSON log contract is bound to the driver-held exact target
EX locks and portal exclusion. They never reacquire those locks or use portal
HTTP. Supported readers may initialize SQLite/WAL/schema/fences and import
legacy submission storage with their ordinary synchronization. This disclosed
housekeeping does not authorize target/native effects or global database rollback.
Main owns fresh invocation, immutable command/candidate/record slots, and exact
utility terminal receipts; ordinary maintenance owns fresh monitor admission.

Seven exact target-owned references were locally proved absent; flat manifest
SHA256 `21646b6f5f90f5b12cd38544892c052332509134375601c6d50094785f8dd03a`.
The extant global provider file is separate snapshot-only evidence; architect
accepted pre/post semantic checks for the unchanged registered workspace/socket
path and absent target binding, allowing unrelated bookkeeping changes. Missing
or malformed state and any new target binding refuse. The accepted earlier
materialization result is retained in a transcript-derived JSON record, without
a native rerun (SHA256
`707c77d3b2256a75c597cbd09ae7fe9ab87b82c15aa14eb2a28429887b592cb6`).

Original driver SHA256
`8021220f37da987c52d3e34c2c82739e68689efa9fd641429990318ef369edb4`
remains unchanged. Owner0 binds the returned artifacts; main owns final
operational review and actual recovery. No source/Git/index/Nix/build/CI,
native/helper/portal query, lock, service, maintenance or request effect occurred
during this preparation. Capacity returned with concrete review-fix ownership.

Main returned one source-level acceptance gap before execution: the initial
preproof compared a printable machine identifier to the raw logical resource
key. That assertion would have refused before record moves. The corrected
preproof follows the owning typed-claim schema2, ledger schema1 and structured
machine binding contracts in `workspace-coordination-claims.rb:44`,
`workspace-coordination.rb:207`/`:262` and `workspace-machine-identity.rb:27`.
It checks exact held claim55a, structured configuration/aitherdev/confctl
binding, supplied raw logical key and referenced owner/workspace/session.
Main's fresh claim-status/verify-machine and ordinary maintenance continue to
own live admission. Bash/AST syntax and static canonical-key equivalence passed;
no live query or proof ran. Postproof and all reference bytes are unchanged.
Owner0 owns rebinding its separately updated driver to this corrected preproof;
initial preproof0095 and packet e72 are superseded, not execution evidence.

Final operational review returned two Important setup findings: the cold idle
command requires the selected state root, and observation needs an explicit
canonical reader home. The released cohesive correction adds `--user-state-root`
to all three PRE native calls and POST materialization. Both proofs assert the
original marker's exact home and the child environment set by owner0. Both idle
and observation checks remain because their native-status/scope and unknown
submission coverage differ. Creating-session `RetryScope` is passive and does
not invoke ready-policy admission. Neither helper establishes goal absence.
The reviewed PRE8db5/POST35b268 bytes and exact +5/-2 per-file diff are retained
privately in the packet; diff SHA256
`e3bf72cb63a8b34523431438837dfe26dd411c6d2e63076146fd1599fdb533cd`.
Revised Bash/AST syntax passed without running either proof. All actual actions
remain main-owned and held pending final binding/fresh guards.

The first actual administrative unit438a stopped at the unsupported target
provider-selection absence assertion, before any helper call, record move,
switch log or maintenance UUID. Main restored the original records and portal.
The one authorized target snapshot proved that the accepted provider, creation
incarnation and root selection had already existed at global SHA1943. Source
writer/order evidence and the finite idle/observation setup batch are retained
privately; both getters passed without changing original request-record bytes.
That diagnostic evidence does not replace fresh PRE under held locks.

The released correction requires that exact three-field selection through one
shared hash-bound reference, `p1-creation-2b70-provider-expected.json` (SHA256
`f10c32ac6a450f46531ffb59165c000402c594492c0f1fd63722503a1a3ee0f6`).
It retains target binding absence, rejects target worker/transition receipts and
pending/reserved or unknown operation scope, and permits supported unrelated
terminal/global bookkeeping. It matches the original receipt/provider, journal
incarnation and frozen manifest/root without provider record edits or global
hash equality. PRE3fa75489, POST9c9059fb and packet2b38aeda are preserved privately;
the +48/-1 per-file diff has SHA256
`1ac8943ce45536a3f1afa678dfa43c970f3ed326df522ef3d7237bc3ee576063`.
Revised Bash/AST syntax and the isolated selection assertions on retained JSON
passed. No provider/native/helper read or operational action was repeated during
this correction. Owner0 binds the returned hashes; affected operational review
and a new intentional one-shot remain main-owned.
