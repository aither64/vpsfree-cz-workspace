# 2026-11-28-node21-network-investigation

## Current scope on 2026-12-14

Implement the [unified restart decision](design.md#unified-watchdog-restart-decision)
in the existing vpsAdmin feature branch. This supersedes the earlier plan to
restart for an overdue transaction loop during a database outage. An SQL
outage can itself stall the loop. While local control responds, a fresh
independent table read must succeed before the wrapper restarts for stalled
transaction polling, stalled AMQP recovery or both. Retain the deadlines during
deferral. Give loss of usable local status its own deadline from fork or the
last good reply so the wrapper can still recover an unresponsive child.

Ship and revert the wrapper and daemon together. The status exchange is local
to the pair. The feature needs no data migration or change to the API,
clients, broker protocol or daemon settings. Keep the Bunny upgrade separate. Update
`docs/operations/nodectld.md` for maintainers who need to interpret deferrals,
investigate a stalled child or roll back the package.

Check the decision table, race handling and supervision in focused specs.
Verify that CI selects the native recovery and watchdog scripts. After
independent final review, exercise the real simultaneous SQL and AMQP outage,
then verify recovery and actual work. [State](state.md) tracks ownership,
evidence and the integration results. The user approved both merges after
verification. Fast-forward vpsAdmin master first, then configuration master,
and retain both feature refs. The user will
deploy. No activation or lifecycle action is in scope.

## Configuration handoff requested on 2026-12-14

After the implementation is verified and published, pin its exact commit in
`vpsfree-cz-configuration` on this initiative's branch. The user asked for the
`vpsadmin` channel and the `vpsadmin` role in `staging` so they can deploy it.
These select `vpsadminServices` and `vpsadminStaging`. Use the repository's
confctl command and normal hooks. Verify both effective inputs and account
for every lock change. Keep the production, OS and separate WebUI pins intact.
Deployment remains with the user. To revert the input change
before deployment, return to the preceding configuration revision. For running
nodes, keep wrapper and child together and follow the operator guide.

## Previous work

The user's 2026-11-30 request to remove unused test images and GC roots is
complete: six inactive runtime directories and six associated registrations
were removed, with logs and diagnostic evidence retained separately. See
[state](state.md) for the cleanup receipt and relocated evidence. This did not
resume tests, collect Nix store objects or change the project source.

## Goal and history

The initial request was to investigate node21.prg's network incident around
17:30 on 2026-11-28, high rtnl-lock latency and nodectld's failure to recover its
RabbitMQ connection before a manual restart. Investigation distinguished the
network trigger from failed recovery and preserved uncertainty around the exact
multi-broker interleaving and rtnl holder.

The November implementation introduced Bunny 3.6.0 and required a fresh
independent database read to restart the daemon for blocked AMQP recovery.
That revision allowed an independent transaction restart during SQL failure.
The December decision above replaces this behavior.

## Earlier scope and ownership

- Implementation repository: vpsadmin, in the registered initiative worktree.
  Dependency closures: libnodectld, nodectld and nodectl. No unrelated app pins.
- Historical read-only references: production logs/configuration and vpsAdminOS
  inputs needed to interpret the incident. No production mutation occurred.
- architect0 owns the accepted technical design/implementation brief;
  implementer0/1 supplied bounded investigation evidence. I1 originally owned
  upgrade packaging; I2 owned watchdog/source/specs/docs/runtime verification
  and authorized compatibility/fixture fixes. Lead owns acceptance/tracking/CI.

## Earlier implementation

Reuse the existing watchdog escalation and TERM/KILL supervision. Observe
required AMQP operations/recovery without taking transport locks in metadata
status. A native single-flight bounded SQL probe provides same-daemon/episode
proof; one bounded early status read preserves strict freshness without changing
ordinary transaction scheduling or adding SQL retries/backoff.

Preserve pending required operations, latched failure age and one nonrenewable
idle settling allowance. A completed topology pass does not prove every inactive
entity exists. Preserve RPC message/reply/error/retry/ack/replay semantics.
The necessary Bunny3.6 compatibility fix handles the exact closed-channel error
only in disposable publication, keeping drop/log/false/no-retry behavior.

The existing VM fixture uses production timing for startup/real recovery,
accelerates only intentional expiry scenarios, captures first-failure journals,
uses fresh same-child loss/new-generation/actual-work proof, and provisions
backend Rabbit accounts before DNS startup. No production unit, credentials,
start-limit, retry policy, generic framework or flake interface changed.

## Earlier acceptance and verification

Focused component specs, dependency coherence, touched lint/formatting,
selector checks and normal hooks passed. All intended changes are committed as
two coherent logical commits; no migrations or repeated dependency streams.
Independent full and affected final reviews found no issues. Later narrow fixes
were directly inspected/verified under review policy9/10.

Prior2eb native recovery6 and watchdog16 runs pass with matching actual Nix
inputs and normal process/lock cleanup. Its groupedCI ran watchdog16 successfully
then exposed repeated signing-key initialization before recovery examples. The
precise fixture correction is reviewed and published in refreshedcd5; current
API/groupedCI must establish new-head composition on the updated VM baseline.
Earlier failures remain failed evidence. No unchanged local VM is repeated merely
for confidence; exact runtime observers own the current CI attempts.

## Documentation, delivery and recovery

Maintainers/operators use vpsadmin `docs/operations/nodectld.md`, linked from the
README/docs index. It owns supported timing, SQL meaning, recovery limits and
supervision/rollback caveats; transaction uncertainty/rollback remains in its
existing authoritative page. Incident hypotheses, exact execution and historical
failed attempts remain in session findings and I1/I2 evidence, linked by state.

AMQP/wire/persisted-state contracts remain compatible; no conversion/migration
is required. Rolling deployment/rollback was planned but not executed. Review,
publication and testing do not authorize master integration or deployment.
Keep lifecycle active/open until explicit authorized next steps and actual
completion criteria are satisfied; no archive/delete/stop/cleanup is requested.

## Bounded WebUI diagnostic outcome

The feature's exactcd5 grouped22cases passed. OverallCI failed only on three
WebUI scripts whose artifacts lacked browsertraces. A separate opt-in capture
commit, reviewed with a READMEadvisory now fixed locally atef5, preserves native
rawdiagnostics without product changes or increasedtimeouts. Its bounded local
run was interrupted before the originaltargetactions; usefulsafe timingcapture
was retained and alleffects reconciled, but causality remains undetermined.
No speculativeWebUIfix or additionalruntimecampaign is planned. Capture successor
remains local/unpublished; currentmasterfreshness and overallCI are unresolved.
See state/evidence for exactlimitations, no completedruntime/merge/deployclaim.
