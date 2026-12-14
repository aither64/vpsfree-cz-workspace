# node21 network and nodectld recovery investigation

## Unified watchdog restart decision

The operator approved implementation on vpsadmin `b9559e06f`. This section is
the settled brief for both owners. It supersedes the independent transaction
restart, AMQP-only SQL gate and simulated transaction heartbeat in the earlier
[plan](implementation-plan.md) and historical sections below. Other contracts
stand. Package isolation and merging remain paused. The lead controls release,
Git, review and run windows. No deployment or lifecycle action is authorized.

### One decision in the wrapper

Reuse the existing monotonic timers. Collect **all** currently overdue reasons
before deciding. A transaction heartbeat means a successful poll or intentional
skip while paused, draining or full. A blocked SQL retry can age that heartbeat.
Neither it nor a live control socket establishes independent SQL health.

| Current observation | Wrapper action |
| --- | --- |
| Child exited, shutdown or explicit restart underway | Preserve existing supervision and operator handling. Cancel pending authorization. |
| No valid local status for this child | Discard functional authorization. Measure from fork until the first valid reply, then from the last valid reply. At 900s stop for `control_unavailable` alone, including startup before the socket exists. No SQL prerequisite. |
| Valid status, neither reason due | Refresh control liveness, cancel obsolete authorization and leave the daemon running. |
| Valid status, `transaction`, `amqp` or both due | Require one fresh successful independent SQL read for the current decision. Otherwise defer, retain both ages and reassess on ordinary ticks. On authorization stop once with all current reasons. |

A valid same-child status refreshes liveness even when SQL is down or progress
has never started. Missing, malformed, timed-out or foreign replies cannot do
so. One failed exchange after a long deferral cannot inherit the transaction
deadline. Seed absent initial transaction progress at fork. Preserve 30s ticks,
600s warning, 90s repeats, 810s debug, 900s expiry, 10s control timeout and the
existing single wrapper stop with TERM then KILL after 60s and supervisor restart.
Preserve required-operation ages, generation checks, restored idle and at most
one 30s settling allowance per AMQP episode. Settling affects only AMQP. A quiet
healthy broker, optional drops and business errors alone never start an episode.

### Shared interface and evidence

- Add a small `NodeCtld::WatchdogPolicy` in
  `libnodectld/lib/nodectld/watchdog_policy.rb`. Keep scheduling, diagnostics and
  the single stop in `nodectld/lib/nodectld/cli.rb`. Reuse `TransactionWatchdog`
  and `WatchdogDbProbe`. No new worker framework or broker check.
- Internal `watchdog_status` retains `start_monotonic`, both transaction
  timestamps and `amqp`. Include `pid` and a required boolean `stopping`.
  An observed active drain (`!run? && !paused?`) refreshes control liveness
  and cancels functional authorization and follow-up. Start no probe while
  draining. Continue ordinary status checks. Pause alone keeps normal policy.
  Generalize `verify_amqp` to optional
  `verify_watchdog` and `amqp_db` to `watchdog_db`. Absent or nil verification
  is read-only. Echo the JSON-stable decision key in the probe's `episode`
  field. Bind it to PID and daemon start plus each due reason's identity
  (transaction progress timestamp or initial sentinel, AMQP episode and oldest
  outstanding start). Check against live metadata before requesting work.
  Bind consumption to that key and latest attempt. A newer pending, failed or
  overrun attempt invalidates earlier success.
- Recompute due reasons from the latest valid snapshot before stopping. Reject
  a different child, changed reason set or changed identity of a due reason.
  Normal polling must not invalidate an AMQP-only decision, and routine AMQP
  activity must not invalidate a transaction-only decision. Discard a
  mismatched decision and verify any surviving overdue reasons on the next
  ordinary tick, without restarting their clocks. Never act on cached status
  after a control failure. Recheck shutdown and child ownership before signaling.
- Only ordinary ticks may request the existing asynchronous single-flight table
  read. Keep its 10s budget, 0–30s success freshness at decision time, no late
  success, no overlap and no waits or I/O under metadata or Bunny locks. Allow
  one read-only follow-up per newly scheduled attempt at probe start +10s.
  Consume it once, give a due ordinary tick priority and preserve normal cadence.
  Record completed failures before a new pending attempt can obscure them.
- **DB settings after reload.** New business connections and reconnects read
  the current DB hash. Existing connections or a retry already underway can
  retain earlier settings. `AppConfig` replaces its internal configuration on
  load or patch. Load publishes the candidate before the node-settings RPC,
  so a later error can skip update callbacks. I2 should add a narrow
  `AppConfig#try_db_config` in `libnodectld/lib/nodectld/config.rb` using
  `try_lock` on its existing mutex, reading `@cfg[:db]` directly and unlocking
  in `ensure` only if acquired. Keep general reload behavior unchanged.
  Supply this reader to the single probe. On every snapshot, including
  read-only follow-ups, check the current DB hash by reference against the
  attempt's private reference. Give the worker its own copy of connection
  settings and hosts. Busy or missing configuration yields `unknown` without
  blocking control or launching work. Reject cached and in-flight evidence
  across replacement. Keep an invalidated worker's slot until its own cleanup
  releases it, discard its result and use a new attempt number for the next
  eligible request. Preserve all deadlines and reason ages. Keep settings,
  identities and digests out of status, keys and logs. Focused specs must show
  busy-lock deferral, cached and pending invalidation, no overlap, sanitized
  output and subsequent success using the replacement settings.
- Stable journal substrings are `Watchdog: deferred reasons=transaction,amqp db=failed`,
  `Watchdog: restart reasons=transaction,amqp db=healthy` and
  `Watchdog: restart reasons=control_unavailable`. Use the same forms for a
  single reason, always transaction first for both. Distinguish `failed`,
  `unknown`, `stale`, `pending` and `overrun`. Keep warnings and debug evidence,
  omit sensitive data and avoid repeated identical diagnostics on every read.

SQL uncertainty can defer functional restarts indefinitely while control responds.
Keep that condition visible. A fresh read authorizes reevaluation without extra
grace. It proves table access only. A persistent broker outage can still cause
restarts, including when startup stalls before control opens. No new backoff,
probe traffic while healthy, acknowledgment or replay changes. Ship or revert
wrapper and child together. No migration or configuration change is needed.

### Parallel ownership and acceptance

- **I2 (implementer1)** owns the runtime paths above, libnodectld's daemon,
  remote watchdog status, DB probe, focused Ruby specs and the watchdog section
  of `docs/operations/nodectld.md`. Cover the decision table, both local stalls
  with healthy SQL producing one stop, all non-authorizing SQL states, deadline
  boundaries, startup, loss and restoration of control after long SQL deferral,
  malformed or wrong-child status, recovery of either or both reasons during
  verification, replaced attempts, shutdown, single flight and follow-up timing.
  Run focused specs and affected lint. Preserve existing idle and pause checks.
- **I0 (implementer0)** owns `tests/suite/admin/nodectld-minimal-watchdog.nix`,
  `tests/ci-selection.yml` and `tests/ci-selection-test.rb` with inventory only
  if required. Map the new policy path to `node-control-runtime` and check exact
  selection. Retain the existing `#recovery` and `#watchdog` scripts, readiness
  and guest-only acceleration. Remove the fake progress override and marker.
  Combine real SQL rejection with a stuck required AMQP operation. Observe both
  deadlines elapsed, a completed failed read and both reasons deferred with
  responsive control and identical wrapper and child PIDs. Restore SQL in
  cleanup, require fresh authorization for whichever reasons remain, one
  replacement and real work. Use fresh journal evidence for each case. Keep
  transaction-only, AMQP-only, unresponsive child, pause, recovery and operator
  paths. Check the selector and fixture rendering before the VM run.

The two owners can work independently against these names. Report changed
paths, quick results and any gap to the lead. After consolidation, normal hooks
and independent final review, the lead schedules the existing two scripts on
the reviewed head. Stop at a failed assertion or infrastructure gap and retain
the relevant status, PID and journal evidence. No broader campaign is required.

## Original investigation question and scope (complete)

Explain the 2026-11-28 incident reported at about 17:30 local time on
`node21.prg`: a network interruption associated with high rtnl lock latency,
followed by nodectld losing its RabbitMQ connection and requiring an operator
restart. Establish the date/timezone from evidence before normalizing times.
Distinguish the network trigger, transport reconnection, AMQP topology/consumer
recovery, and restored application work.

The original package authorized read-only production/log/source investigation and
local session findings. Implementation follows the unified decision above.
Production changes and lifecycle operations remain outside that authorization. Lead owns
plan/state, dispatch, acceptance and any tracking commit. No peer-session
messaging is needed.

## Settled package boundaries

The lead accepted the following independent investigation boundaries. Open
causal questions do not prevent bounded log and source work from starting.

| Package | Owner and deliverable | Dependencies and acceptance |
| --- | --- | --- |
| A: synthesis and check planning | architect0; `design.md`, `investigation.md` | Combine L and S into a timestamped explanation; identify proven cause versus inference, alternative explanations, remaining gaps and smallest recommended fix. |
| L: incident evidence | implementer0; `log-evidence.md` | Read-only `log.int` host, runit and broker correlation. Confirm timezone/date; establish pre-failure, disconnect, recovery attempts/errors, restart and renewed activity with exact log locations and timestamps. Report missing intervals and source-version clues. |
| S: source diagnosis | implementer1; `source-evidence.md` | Read-only canonical vpsadmin/nodectld and its pinned client. Record exact revisions and code references; map normal and failed recovery, relevant worker/thread/error handling, discriminating log signatures and minimal remedy. Correlate L when available; distinguish current source from proven deployed code. |

Each owner writes only its named files. The live same-session roster confirms
saved design/implementation roles and workspace-write access; settings remain
unchanged. Routine clarification uses the real sender address and stable
message IDs. Scope or ownership changes go through the lead.

## Evidence boundaries and invariants

- Start at `ssh root@log.int.prg.vpsfree.cz`; host logs are under
  `/var/log/remote/cz.vpsfree/nodes/prg/node21/log`, and runit output is under
  `/var/log/remote/localhost/log` with the node FQDN embedded. Daily suffixes
  denote rotation date, not necessarily event date. Verify rather than assume.
- Bound initial extraction around the reported incident through the restart.
  Expand only to answer a named causal gap. Avoid duplicating the owner's scan.
- Keep original event timestamps and distinguish collection time, daemon time,
  and delayed/buffered delivery. Missing lines do not alone prove inactivity.
- Record exact error and backtrace excerpts sufficient to map the failure;
  redact credentials and unrelated tenant content. Raw captures remain
  untracked; concise findings stay in the assigned session records.
- An open socket or a recovery log message is insufficient proof of a working
  consumer. Require subsequent application work, consumer restoration, or
  explicit uncertainty.
- A source defect is not automatically the incident cause. Match the deployed
  version and observed failure signature where possible; state the limit if
  either cannot be recovered.

## Compatibility, deployment and recovery

No schema, message format, API, persisted state or running configuration changes
are proposed for execution. Recommendations must preserve existing transaction
acknowledgment and replay semantics. A restart observed in the logs is evidence,
not authorization to restart again. Any subsequent implementation needs its own
accepted brief, focused failure/recovery checks and ordinary review/deployment
authorization. Kernel research is limited to explaining this incident from the
available evidence unless the lead expands the package.

## Acceptance and checks

Quick evidence checks: confirm the event day/offset, align independent host and
daemon/broker clocks, identify first/last failed and recovered activity, and map
the decisive exception to exact source lines. Reconcile contradictions directly
with the owner. Check final records for traceable citations and unsupported
causal claims.

Longer verification is not currently necessary. If evidence leaves competing
software causes, propose the smallest read-only discriminator or isolated local
reproduction with a bounded expected runtime and stopping condition before
expanding work. No production fault injection, builds, CI or integration tests
are required to report this investigation. Routine findings/evidence alone do
not trigger automatic independent change review.

## Implementation contract for the follow-up plan

This earlier brief records the original implementation. The unified decision
above governs current restart authorization, ownership and verification.

The user selected a Bunny 3.6.0 upgrade plus an AMQP watchdog, requiring working
SQL before an AMQP-triggered restart and no new backoff. This supersedes the
optional backoff in the earlier [recommendation](solution.md). The
[upstream assessment](bunny-upstream.md) supports the upgrade; the
[watchdog feasibility evidence](watchdog-plan-evidence.md) establishes the
existing restart mechanism and why a fresh independent SQL read is needed.

Scope is vpsadmin's existing libnodectld adapter, nodectld wrapper, package pins,
focused specs/VM test and operations documentation. I1's approved generated
inventory includes `packages/{libnodectld,nodectld,nodectl}/{Gemfile.lock,gemset.nix}`:
the declared prerequisite and actual consumers must satisfy the changed gemspec,
with unrelated dependency churn minimized. This adds no behavior or product scope.
No schema, broker protocol,
transaction replay, service restart policy or new generic health framework is
introduced. The original AMQP-only SQL gate is superseded above.
Minimal/standard mode and existing watchdog-disable flags
retain their behavior and coverage limits.

The AMQP watchdog uses the existing monotonic 30s ordinary check, 600s warning, 810s debug
and 900s restart thresholds, 90s repeated warning, 10s control deadline and 60s
TERM/KILL path. At restart it requires an aged unresolved recovery/required-AMQP
operation and a successful independent database read completed within 30s, with
no newer pending/failure/overrun probe. Missing/stale/unavailable evidence
suppresses this restart. DB outages retain AMQP age; fresh DB success reevaluates
the aged deadline without a new grace or backoff.

To avoid systematically expiring fast probe results at the strict 30s freshness
boundary, one new overdue-AMQP probe may schedule at most one early existing
status read around probe-start +10s, with the same 10s control deadline and probe
scheduling disabled. Bind it to the daemon, episode and attempt; consume it
before calling, and require current matching eligible evidence at the decision.
Failure/pending/overrun/late/mismatched evidence suppresses AMQP action with no
repeat early read. The ordinary cadence and deadline remain unchanged.
New probes start only on ordinary ticks. Give an already-due
ordinary check priority, never postpone it because of the early read, and cancel
the follow-up on restoration/identity change/shutdown. No new scheduler or
health framework, DB retry traffic, backoff or freshness relaxation is introduced.
Focused CLI tests cover fast success plus control latency and these boundaries.

Recovery-start and required channel/setup/publish work establish an episode.
Before failure/recovery is latched, operation-only age follows the oldest still-
outstanding required operation; successful completion advances that start or
clears it if none remain. Healthy overlapping traffic cannot retain a finished
operation's age. Latched failure/recovery keeps its original age, and the
pre-stop snapshot uses the current oldest start despite any earlier DB result.
Initial successful startup is a ready generation. Silence and business
errors alone do not establish an AMQP failure.
Retries, drops, errors and completion callbacks alone never clear still-blocked
work. A completed recovery pass, no active recovery and no outstanding required operations clears the
episode after an existing successful RPC round trip or 30s continuously restored
idle state. This avoids requiring application traffic on idle nodes. At the
restart boundary only one 30s settling window per episode is permitted; failure
cancels it and repeated callbacks cannot renew it. No settling deferral applies
while a required operation remains outstanding.

Connection readiness is generation-scoped. A delayed re-raise of a failure
observed before forced recovery cannot overwrite the newer completed pass.
An observed local failure invalidates stable-idle/useful-progress eligibility
even if completed connection readiness remains true. Final retry exhaustion
does not restore it without newer successful required AMQP/setup/RPC work or
a completed pass. Distinct retry failures invalidate interim progress even
under one outer token; terminal propagation of the same error does not.
Successful setup retry plus actual RPC in an already completed generation can
restore without another callback; no operation can bypass active recovery or
an incomplete new generation. The plan details terminal operation bookkeeping.

Bunny 3.6's completion callback reports a completed recovery pass even when an
individual topology declaration failed. The restored-idle rule is this bounded
observable state, not proof that every entity was restored; an inactive missing
entity can escape detection until required work exposes it. Actual RPC success
is stronger progress. A partial-declaration failure and completion callback must
not erase pending required work. No new health RPC or all-entity predicate
framework is required, and no extra adapter logic is added solely to assert a
stronger callback guarantee.

For an overdue AMQP decision, one asynchronous native Mysql2 probe reads
`SELECT 1 FROM transactions LIMIT 1` using existing connection configuration on
a separate connection; empty results count as success. A finite host pass uses
a total 10s eligibility deadline/native timeouts, rotates the starting host and
does not retry/sleep. Overrun is unknown, late success is discarded, and no
overlapping probe replaces a still-running one. Ensure closes the connection;
control/shutdown never wait for its thread. Use neither the unbounded `Db` retry
wrapper nor the transaction thread's connection. This proves a fresh actual
table read, not universal SQL write/lock health.

Extend existing watchdog status/debug with scalar episode/operation/probe
snapshots. Publish them through an independent short metadata lock with no I/O,
thread joins or callbacks under it. Never acquire the publisher Monitor,
channel-creation mutex or Bunny locks for status/probe work; callbacks can be
reentered synchronously from writes while a creator waits for the generation.
Preserve uncertain-write, acknowledgment and redelivery semantics. Do not use
thread exceptions as the escalation mechanism; use the existing wrapper stop.

The [implementation plan](implementation-plan.md) assigns I1 upgrade
ownership to implementer0 and I2 watchdog/docs/verification ownership to
implementer1, sequencing shared adapter files after I1 acceptance. The lead has
released I2's disjoint policy/probe/spec files now; I1 owns the first hooks/index
window. Acceptance is a
working 3.6 adapter plus exact timer/DB/idle/lock behavior, verified by focused
quick specs, final independent review and the extended existing watchdog VM
test. Focused specs cover precise timeout/interleaving contracts; the existing
one-broker VM covers real interruption/recovery, concurrent RPC cleanup and
post-recovery application work, plus deterministic AMQP stall with a real SQL
probe and dual-outage suppression. Its host list accepts a small unavailable
alternate endpoint without a new cluster. This is layered verification, not a
reproduction of the exact multi-broker incident. Private-API/native-timeout
uncertainties remain explicit acceptance checks; I2 owns tests and receipts.

The settled fixture correction uses native `#recovery`/`#watchdog` scripts in
the existing fixture, same pinned framework/machines and shared Nix script
function. No new flake/provider interface, duplicate scenarios or product/
dependency/documentation changes. I2 owns the single fixture/Git window. Keep
the full 22-case union (prefer 6 startup/recovery/readiness and 16 intentional
watchdog cases), with independent readiness in each fresh script; concrete
metadata/case inventory governs any routine regrouping. Both scripts stay
CI-tagged, with explicit grouped/default `#*` coverage and exact focused names
proved via existing `ls`/`testsMeta` before any VM. Remove unsupported test-config
Boolean source paths but retain the failed preflight receipt. Run the 6-case
recovery target first (5–10 minute estimate), then the remaining watchdog set
once; do not rerun unchanged passing recovery for confidence. Preserve original
`b503001` review/failed-run evidence and fold correction into I2's logical commit.
A subsequent real recovery run exposed an existing
disposable-publication rescue gap: Bunny 3.6 marks channels closed before its
attempt callback, so optional status publication can raise the pre-existing
`ChannelAlreadyClosed` sibling of `ConnectionClosedError` before the recovery
gate is set. The settled minimal correction adds only that exact class to
`publish_drop`'s rescue, preserving log/false, ensure gate release and no retry.
Required publish/RPC/ack/uncertain-write semantics stay unchanged; unrelated
exceptions still propagate and optional drops do not create watchdog episodes.
I2 owns the focused actual-client regression and source/fixture batch in the
exclusive source/index/hooks/consolidation window released by lead message
`e9e9e647-9b4a-487a-ac3b-f4385d03cfed`; this is not a new exception API or proof
of the original race.

The fixture may prove TCP loss using its pre-REJECT journal cursor and fresh
same-child network-loss evidence instead of requiring the later attempt marker.
It still requires a new completed generation, real RPC/application success and
unchanged child identity. Child exit/change fails immediately with full evidence;
REJECT is removed promptly/ensured. No timeout increase, replacement acceptance,
private Session shim or new framework. The implementation plan records the
bounded compatibility batch; current fixture-only release is recorded below.
Verification and affected-review disposition remain lead-owned.

Current phase: lead message `18c5bca3-d181-4c74-9360-d675f09e54e3` released the
one-fixture shared-setup ordering correction: services first, existing actual
API/Rabbit setup-principal provisioning/supervisor/SQL prerequisites complete,
then DNS start and bind/daemon readiness. No DNS-dependent or TCP-only readiness
substitute. I2 owns the exclusive source/index/hooks/amend/conditional C7-lease
feature-publication window; production behavior and selectors/framework stay
unchanged. Historical frozen receipts remain. Final VM release awaits the lead's
packet disposition: existing 6-case recovery with changed shared setup, then
the unrun 16 watchdog cases, with no unchanged product-spec reruns. Design work
for this decision is complete.

Lead retains plan/state, dispatch and acceptance; architect0 retains design
clarification ownership. Future integration/deployment needs normal approval, receipts,
machine ownership and package rollback preparation; no lifecycle action follows
from this plan.

## Bounded WebUI diagnostic capture (current verification brief)

The lead has released this settled two-file package to implementer1:
`tests/suite/webui.nix` (`run_playwright`) and
`tests/runner/extensions/after_test_script_run.rb`. I2 owns source, focused
preflight, normal hooks and one separate diagnostic-capture commit; the lead
owns affected final review and any subsequent run release. This brief satisfies
the design dependency. No product, dependency, general runner, CI workflow,
assertion, retry or timeout-increase changes are included.

The frozen product input is `cd5f2c65c3b548f5f920495ef2c3dc5805c27558`
over `e1ec33c7090c4d1cb94c0955f945c41a62604e87`; record the diagnostic
successor separately and prove all product inputs unchanged. Existing CI
46230309922/attempt 1, job 141244418354, artifact 15317202478 lacks browser
exports. Its three WebUI failures remain unexplained; the current 22 watchdog
cases already passed and must not be repeated. See [I2 evidence](i2-evidence.md)
and [review packet](i2-review-packet.md) for retained logs and competing facts.

**Capture contract.** Use a single opt-in host environment variable,
`VPSADMIN_WEBUI_DIAGNOSTICS=1`, read by the existing Ruby helper/hook. With it
absent, preserve existing invocation/output behavior. With it set:

- Write each script's Playwright output to
  `/run/osvm/shared-dir/webui-diagnostics/<safe_script_name>/results` using the
  existing mounted shared directory. Include hidden/raw trace files. Never
  remove another script's directory. Preserve script identity and UTC start/end
  markers in a small manifest; retain the native return status/error separately.
- Use native `--trace on` and `--global-timeout=<milliseconds>`, where the
  latter is `(existing_outer_timeout - 60) * 1000`: admin-ops 1740000,
  user-ops 3540000, user-core 2640000. Existing outer budgets stay
  1800/3600/2700s. This leaves 60s for Playwright cancellation and any available
  finalization; the real-browser preflight did not produce a finalized ZIP on
  native global timeout. Neither this reserve nor the flag guarantees one.
  This is a diagnostic cutoff, not a successful result or a revised product SLA.
  Preserve nonzero status and original outer exceptions. Do not retry.
- The pinned OsVm shell (`e9d55bada43c888ae91139d549d156a0831817de`,
  `osvm/lib/osvm/shell.rb:345–426`) starts guest TERM about 7s before the
  outer deadline and permits only 2s before KILL. Do not assume that path
  finalizes a trace ZIP. Native trace network/action records must already be
  host-visible in the shared output; incomplete ZIP/raw records must be labelled
  as incomplete. Network timing comes from those native records, without a new
  request recorder. Any live timing summary is restricted to timestamps,
  phase/method/status and safe identifiers: no payloads, headers, cookies,
  credentials, tokens or query strings. Do not enable unrestricted DEBUG output.
- Extend the existing after-script hook to copy this script's shared output to
  `<state_dir>/webui-diagnostics/<safe_script_name>/` before machine teardown,
  including native trace ZIPs/raw chunks, screenshots/error context when produced,
  and the manifest. Prefer direct host copy from the existing shared-dir host
  path; existing `pull_file` plus immediate host copy is the fallback for a
  guest archive. Bound collection to 30s; preserve the primary failure and report
  a missing/partial export explicitly. Record process outcome, trace completeness
  and export completeness separately: a complete copy of raw records is still
  an INCOMPLETE trace when no finalized ZIP exists, including native status 1.
  Do not label such a result green/finalized or imply error context exists.
  No complete-export receipt without an actual host inventory and hashes.
  Keep browser artifacts local/untracked;
  current CI's log/txt-only uploader is not an artifact-retention guarantee.

**Preflight before a long scenario.** The completed real-browser preflight
(I2's retained `/tmp/node21-webui-capture-synthetic/result.json`) establishes
readable finalized traces for assertion failure and success, with error context
for the assertion failure. Native global timeout returns 1 and outer TERM
returns 124; both retain raw trace/network records and resources but no finalized
ZIP/error context. The actual helper and collector retain those host files after
synthetic share teardown. Reuse those results; do not repeat the browser batch.

For the narrow diagnostic purpose, parseable raw native timing is sufficient
when explicitly marked INCOMPLETE. I2's schema inspection found network
`resource-snapshot.snapshot` records with `startedDateTime`, `_monotonicTime`,
`time`, request method, response status and DNS/connect/send/wait/receive timing
fields; trace records contain five `before` and four `after` actions with
`callId` and start/end timestamps. The unmatched action exposes the cutoff.
Finish extraction validation on these existing files: verify actual finite
timestamp/timing values and before/after linkage, report only safe schema keys,
counts and method/status categories, and retain raw values/resources locally.
No URLs, query strings, headers, bodies or tokens in reports. Missing action end
or unfinished request is evidence of interruption, not an inferred successful
operation. This supplies a request/action timing discriminator; it does not
establish the original CI's cause or guarantee a browser DOM/error-context view.

One bounded forced-KILL case remains: the existing owned tiny harness may
deliberately ignore TERM within its owned process group, verify KILL after the
same 2s grace, and pass actual previously emitted raw browser records through
the same actual collector and share teardown. Require retained parseable timing,
INCOMPLETE trace status, separate copy status, preserved failure and reconciliation
of every owned process. The TERM-only result is not KILL proof. No native
Playwright patch, request recorder, extra capture layer, timeout increase or full
VM is authorized for this check. If this cannot be proved within the existing
primitives, report the exact gap. A collector failure must preserve the original
error. The first later VM startup still validates the real shared mount with a
harmless sentinel round trip before browser cases. Quick checks, commit and
affected final review remain prerequisites for long-run release.

**Selection and execution boundary.** After quick checks, commit and affected
final review, the lead may release a local diagnostic run with fresh Luna/low
ownership. First list each exact path (fast native lookup), then validate this
supported union selects exactly the three paths and no other tests:

```sh
./test-runner.sh ls 'webui#vps-admin-ops'
./test-runner.sh ls 'webui#vps-user-ops'
./test-runner.sh ls 'webui#vps-user-core'
./test-runner.sh ls 'webui#{vps-admin-ops,vps-user-ops,vps-user-core}'
VPSADMIN_WEBUI_DIAGNOSTICS=1 ./test-runner.sh test \
  --state-dir /tmp/node21-webui-diagnostic-capture --jobs 1 --no-destructive -f \
  'webui#{vps-admin-ops,vps-user-ops,vps-user-core}'
```

These are planned commands, not executed receipts. Use a fresh uniquely owned
state directory if the shown path exists. Record exact head/source archive,
full pinned input graph, config/store paths, selected list, actual script order,
operation/PIDs, stdout log and durable artifact directory. The native executor
shuffles scripts; the three share one machine set and fixture state, with default
one script worker. This subset does not reproduce the full CI's preceding state
or order. Verify actual metadata before launch; do not invent deterministic order.

`--no-destructive` retains the shared directory/disks as cancellation backup;
normal execution still stops guests. After-script hooks are not guaranteed on
external cancellation, so already host-visible records are the backup, not a
promise of a finalized ZIP. The watcher must retain the exact command process
identity, request ordinary interruption on a released stop condition, wait for
the runner's cleanup and report unresolved child/guest state; no blind KILL or
session lifecycle operation. Do not delete artifacts during this diagnosis.

Budget the existing browser maxima (30/60/45 minutes; 135 minutes total plus
startup), not an unsupported short all-three estimate. Reassess after the first
useful captured failure or first 35 minutes without a useful discriminator;
the lead can stop the owned run after capture and leave remaining coverage
explicitly unrun. Stop immediately for missing capture, unexpected local kernel
build, input mismatch or failed prerequisite. No retries, watchdog rerun or
broader CI campaign follows automatically. A green subset cannot establish why
the original CI failed or prove the failure unrelated to this feature.
