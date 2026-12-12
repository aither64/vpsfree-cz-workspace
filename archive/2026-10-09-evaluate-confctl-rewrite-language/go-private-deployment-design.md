# Private Deploy sequencing before production adapters

This selects a bounded design, D-P: new internal/deploy/plan.go, run.go and
their tests. It makes the deploy orchestration independently implementable
with scripted callbacks and reviewed generation/health types. The lead must
disposition this brief before assigning application work. This document adds
no public deploy leaf and selects no test, build, process, provider, network,
root, host, TTY or deployment operation.

The owning continuation is [Deploy convergence](go-completion-next-units-design.md).
Its copy-worker correction and native prepare context remain accepted.
Production confirmation, deploy.prepare, cache invalidation/rebinding,
BuildOrResolve, copy/SSH/health processes and public CLI remain a later
exclusive core handoff. Imp3's ownership is not reassigned. Ruby remains
operational; full Go completion, including all29 leaves, remains the goal.

## Exact dependencies and source read

Use reviewed local generation e813d3d445cb47d00ca90757ce4991374b056216,
reviewed R2 d2b276da171382d515d1032332986c44321d4c2c, and reviewed HC
f8c7f5f9bff46eb475fd31468e6c280d4512ac4f. B1a and R2 are disjoint one-commit
children of corrected R1 9f7e5ee42ed72af1c7781f85d955caf8b778c7a3:
B1a adds writer/current/reuse files and changes the build.go package comment;
R2 adds host/unified/selection files. Their Build type agrees. HC's base is
bbde13f86ff6dae3f63c3b4de7ad5446a2907851. The complete no-finding accepted
HC report is go-health-hc-review.md; it does not enable the public leaf.

The lead should supply a dependency-only composition of those exact reviewed
units for the isolated implementation branch. Preserve all dependency bytes,
including tagged original tests; do not import observed707 core as a completed
handoff. If the actual prepared base already contains these reviewed units,
use it without replaying them. No branch composition or source change was
performed for this design. D-P imports internal/generation and internal/health
only; it does not import core, cli, os/exec or a filesystem/process framework.
B1b/generic JSON/RT1 and all existing generation/health owners remain frozen.

Original source was inspected through immutable707c56352d6ca5207d91bc4e200f5987a5b2a7e9
objects, not member WIP. Relevant complete method/file owners:

| Owner | Contract used |
| --- | --- |
| lib/confctl/cli/cluster.rb deploy46–92; skip378–434; bulk436–499; one-by-one501–528; copy530–675; activation677–773; reboot775–836; health838–1009; find1159–1204; wait1547–1559; rollback predicate1593–1607 | Action validation, both source orders, skip/copy/activation/reboot/health flow and retry decisions. |
| lib/confctl/nix.rb copy, activate, activate_with_rollback, set_profile and set_carried_profile | Child operations and the existing rollback client protocol. |
| lib/confctl/machine_control.rb; machine_status.rb; machine.rb; machine_list.rb | Transport/routing, profile/current queries, reboot timing, runnable and health collection. |
| lib/confctl/nix_copy.rb; parallel_executor.rb | Literal copy interface, progress and completion-ordered results. |
| lib/confctl/cli/{app,command,log_view}.rb; system_command.rb | Declared options, actual prompts, log-view lifetime, normal versus raising process routes. |
| lib/confctl/health_checks/base.rb, run_command.rb, systemd/{properties,property_check,property_list}.rb | Existing check-local retries and predicates, not another implementation here. |
| libexec/auto-rollback.rb; nix/modules/confctl/carrier/carrier-env.rb | Old/new helper protocol and profile/callback partial effects. |
| spec/confctl/cli/cluster_skip_current_deploy_spec.rb | Existing finite skip-current cases, retained unchanged. |

The accepted completion/next-units, Stage4/writer/retention/core adapter
contracts and applicable full workspace documentation/handoff guidance were
read or reused only after full-byte unchanged confirmation. This brief does
not change their bytes. The later accepted B1-L libc/USER correction remains
current; Deploy does not revive logname or require a login provider for its
private tests.

## Private API and input boundary

Implement these package-private-to-the-repository interfaces; there is no
SDK/RPC or new registry option. Names below are the source brief, not claims
of existing application code.

~~~go
type Action string // boot, switch, test, dry-activate

type Machine struct {
    Name string
    Carried, Localhost, Runnable bool
}
type Target struct {
    Host string
    Generation *generation.Build
}
type Status struct {
    CurrentToplevel *string
    Generations *generation.HostList
}

type WaitKind uint8 // NoWait, WaitForever, WaitSeconds
type WaitMode struct {
    Kind WaitKind
    Seconds *big.Int // used only for WaitSeconds; never time.Duration
}
type Options struct {
    Action Action
    Interactive, OneByOne, CopyOnly bool
    DryActivateFirst, EnableAutoRollback, DisableAutoRollback bool
    Reboot, HealthChecks, KeepGoing bool
    CopyWorkers *big.Int
    Wait WaitMode
}
type Input struct {
    Machines []Machine
    Targets []Target
    Options Options
}

func Prepare(Input) (Plan, error)
func Run(context.Context, Plan, Deps) (Report, error)
~~~

Plan owns copies of its slices/options/big.Int values. It borrows the reviewed
Build records immutably: do not clone/reparse persisted JSON, normalize dates,
resolve their paths or write them. Keep nullable AutoRollback exactly;
a nonnil pointer to an empty string is present/truthy in the original.
Remote profile/current data uses actual HostList.Current(), not another parser
or unified-generation selector. Deploy selection itself uses local Build
records, as find_generations does; R2 is needed here for status comparison,
not to deploy a remote-only Unified record.

Keep TWO explicit orders throughout:

1. Machines is original selected/rebound machine order.
2. Targets is returned host-generation order. B1 may insert reused generations
   before newly saved ones; do not rebuild this order from Machines or a Go map.

Names are unique within each slice and every Target has a corresponding
Machine and nonnil Build. Missing selected generations are permitted:
Machines may contain names absent from Targets. Those are normal source
inputs, not binding errors. The adapter guarantees these typed identities;
Prepare may reject duplicate/foreign/nil bindings as private API errors
before any callback, without claiming malformed raw-Ruby error equivalence.
It must not reject merely because the two orders differ or a subset is missing.

Machine contains only established routing facts, not eagerly decoded
profile/target/rollback/health metadata. Core owns their source meaning:
Carried means a nonnil carrier reference, Localhost is literal target
"localhost", Runnable is non-carried with nonnil target. A carried+localhost
combination remains representable; source copy sorting and copy routing use
different predicates. Do not add managed/runnable filtering at this boundary:
managed selection has already occurred; health filters runnable only when
its phase is reached.

Prepare validates the supplied action, reboot only with boot, and positive
CopyWorkers using the full arbitrary integer. Nil CopyWorkers is a missing
private binding, not an invitation to invent another default. The public
adapter supplies the declared default5. Compare requested workers to actual
queue length BEFORE conversion, then use min(requested,N). For N=0 a positive
request yields0; zero/negative is still invalid. Apply the accepted correction
to bulk, sequential interactive, one-by-one and copy-only. It prevents any
callback in this private unit for an invalid copy request; prior outer
build/preparation effects are not retrospectively undone. Public validation
placement belongs to the exclusive outer integration.

Action default switch and wait-online parsing remain the CLI owner's job.
The actual Ruby wait values are "nowait", "wait" and a value matching its
/^\d+$/ test followed by String#to_i; the earlier false/true shorthand is
not a new public syntax. Preserve exact supported parser behavior in the
later adapter, including Ruby's line-anchor/prefix-conversion edge cases if
admitted. D-P receives a typed WaitMode and does not duplicate that parser.
When Reboot is false, unused Wait data is not inspected. For Reboot with
WaitSeconds, retain the supplied arbitrary integer; do not overflow it into
a native duration or introduce a universal deadline. The normal literal
CLI default is600.

## Exact operation callbacks, with no default side effects

Deps has these concrete fields (names/types may share small declared aliases).
Every effect is injected; there is no production callback installation in D-P.

~~~go
QueryTarget func(context.Context, Machine) (Status, error)
CarrierName func(Machine) (string, error)
AutoRollbackDefault func(Machine) (bool, error)

Copy func(context.Context, Machine, []string, func(CopyProgress)) (bool, error)
Activate func(context.Context, Machine, *generation.Build, Action) (bool, error)
ActivateWithRollback func(context.Context, Machine, *generation.Build, Action) (bool, error)
SetProfile func(context.Context, Machine, string) (bool, error)
SetCarriedProfile func(context.Context, Machine, string) (bool, error)
RebootAndWait func(context.Context, Machine, WaitMode) error

Checks func([]Machine) ([]health.Check, error)
RunHealth func(context.Context, []Machine, []health.Check) (health.Report, error)

Confirm func(context.Context, Confirmation) (bool, error)
ChooseActivation func(context.Context, Target, bool) (ActivationChoice, error)
ChooseHealth func(context.Context, []Machine, health.Report) (HealthChoice, error)

WithActivation func(context.Context, Target, func() error) error
WithBulkCopy func(context.Context, []Target, func() error) error
Event func(Event)
~~~

Confirmation is a finite tagged value for Copy, Reboot or Health; it carries
the target/scope and check count needed for the original prompt. Activation
choices are Continue/Retry/Skip/Abort; Retry is admitted only when dry-first
is enabled. Health choices are Continue/RetryAll/RetryFailed/Abort. Prompt
callbacks own stdin parsing/re-prompting/EOF; private Run consumes a valid
choice once and rejects an impossible callback result as an adapter error.
No automatic retry on prompt error and no yes/default shortcut is added.
Source confirmation accepts only y/n after strip/downcase: blank input repeats
despite the displayed [y/N], and EOF is an error, not an implicit decline.
Source ask_action highlights default 'a' for failed health but blank input
does NOT select it: only an explicitly listed key is accepted. Interactive
per-host confirmations use always:true even when outer --yes is present.

CopyProgress carries Path and arbitrary integer Current/nullable Total:
the source can emit copying-path lines before seeing a total. D-P forwards
these facts; parsing raw stderr and rendering them belong to the copy/core
owner. Event is a finite enum plus host/phase/reason/progress, for ordering and
source message selection, not a logger or durable workflow journal. Serialize
Event calls so concurrent callbacks cannot corrupt a core presentation sink;
clone borrowed progress values before retaining them. It is a non-failing
observer; operations/presentation resource failures use the relevant
error-returning callback. No hidden I/O is performed in a nil Event sink.

WithActivation is one specific lifetime seam for source deploy_to_host:
enter before carried/standalone dispatch, run its body exactly once, successful
body flush, and release the actual core-owned logger/live resources on every
exit. A skipped or no-op normal result still reaches source flush; a body
error does not success-flush. WithBulkCopy is the corresponding single
noninteractive bulk-copy scope after sorting and before jobs, with resource
release after its body. Private tests may supply a direct body call. Neither
wrapper runs a worker, child, timer or terminal operation itself; they exist
to avoid reopening one activation view separately for every dry retry/child.
The later core implementation owns exact UI/no-UI policy and error precedence.
These two named scopes are not an extensible stage graph or generic resource
framework. Single-copy UI belongs inside Copy, after its confirmation;
health UI belongs inside RunHealth; reboot UI belongs inside RebootAndWait.

Require callbacks only when their source branch is reached. A nil unused
rollback/health/reboot callback is not a startup failure for copy-only. A
missing required callback returns a typed binding error at that phase,
retaining earlier outcomes. Scope callbacks may use their direct-call default
for pure/scripted runs; there is never a default process or filesystem action.

Boolean false from Copy/Activate/ActivateWithRollback/SetProfile/
SetCarriedProfile means a completed ordinary failure. A nonnil error wins
over the boolean and means infrastructure/cancellation/adapter failure.
The core adapter preserves actual child status/signal/streams in its error
and log ownership; D-P must not infer success from missing status or translate
an unknown remote outcome into rollback. Status query's ordinary command
failure instead returns its source partial Status with nil error; see below.

Use Report{Outcomes []Outcome, FailedCopies []string, HealthRounds
[]health.Report, RetainLog bool}. Outcomes stay in original Targets order;
each Outcome identifies its Target and Query/Copy/Activation/Profile/Reboot
phase results plus health disposition. PhaseResult holds a finite state
(NotReached, Started, Succeeded, Skipped, Noop, Failed, Unknown) and error.
Successful dry probes and repeated tries are separate Event facts, not
evidence the real activation succeeded. FailedCopies retains completion
order and HealthRounds retains round order. Each
phase distinguishes not-reached, started, normal success, explicit skip,
source no-op and failure/unknown completion. Do not label carried non-switch
or localhost copy as an activation/transfer that occurred. An error returns
the partial Report. Repeated dry/health activity is observable in the Event
trace; no resumable checkpoint, retry token, persistent state or undo API is
created.

## Run sequence and source quirks

### Current query and filtering

CopyOnly bypasses QueryTarget entirely and retains both original slices.
Otherwise enqueue QueryTarget in Targets order, at most min(len(Targets),5)
concurrent callbacks. Store returned statuses by host while preserving that
input order for decisions. Wait for the query phase to complete before any
skip message/copy. QueryTarget's later core implementation queries uptime,
then current toplevel, then profile generations in that order; normal command
failure retains prior fields and returns early. For carried machines it
uses the carrier and the carried profile; standalone current is
/run/current-system. The callback must not perform extra inputs-info queries.

A target skips only when CurrentToplevel is nonnil and equals Build.Toplevel:

- carried, test or dry-activate: that match is sufficient;
- standalone boot or switch: HostList.Current() must also exist with a
  nonnil toplevel equal to the target.

Nil differs from empty; compare literal strings, not paths, symlink resolution
or input metadata. Emit the original skip fact with host/generation name in
Targets order. Filter Targets in that same order, and Machines in original
Machines order. If no Targets remain, return without copy/activation/reboot/
health or a second confirmation. The private zero-target input likewise
returns after copy-option admission; the public selector/lookup still owns
"No machines to deploy" and "No generation found" before this boundary.

### Copy order and rollback path predicate

For sequential interactive bulk and one-by-one, copy in Targets order.
Emit copying-to-host before the interactive per-copy confirmation; decline
records a skip and performs no rollback-setting lookup or copy callback.

For noninteractive bulk, build the source queue from Machines order:
standalone machines first, then carried machines grouped by resolved carrier
name in first-seen group order, taking one per group per round. Resolve
CarrierName at this point only for carried machines; do not group by a
possibly stale metadata string without resolving the actual carrier.
No sorting by hostname, target address, profile or generation timestamp.

Preserve this source corner: copy-only leaves Machines unfiltered when a
selected generation is missing. Noninteractive bulk sort then builds a
longer queue and raises "programming error: sorted generations length !=
original generations" BEFORE any copy. Interactive bulk and one-by-one
iterate Targets and can proceed with found generations. This is an existing
observable inconsistency, not a new permission to silently drop machines.
Test it explicitly. Correcting it would need a separate lead decision.

At each reached copy, form paths in order: Build.Toplevel; then the rollback
path only if !DisableAutoRollback && (EnableAutoRollback ||
AutoRollbackDefault(machine)) && Build.AutoRollback != nil. Preserve this
short-circuit/access order: disabling reads neither default nor helper;
explicit enable skips default; otherwise read default before inspecting the
nullable helper. Empty-but-present helper remains included. Do not cache the
default result across copy and activation; the source calls the predicate
again at activation when that action needs it.

After paths are formed, Copy receives the literal paths and source Machine
for every reached copy, including localhost. Its adapter must implement
Nix.copy's localhost-first true/no-child branch; this retains the single-copy
presentation scope even when no transfer is needed. D-P records that successful
local case as a source no-op. Otherwise the adapter routes carried copies to
the carrier. A carried+localhost machine still participated in carried
grouping before reaching the no-op. The callback is an operation boundary,
not evidence a child ran; no transfer/package query/health result is inferred.

Interactive single-copy false is the original per-host copy error and stops
the workflow immediately. Noninteractive bulk normal false failures do NOT
cancel other copies: drain the queue, join, emit per-host failure facts and
collect failed names in CALLBACK COMPLETION order, matching ParallelExecutor
retvals. If any failed, return the aggregate copy failure before any
activation. Successful copies remain on targets; neither retry nor undo them.

Accepted worker correction: zero/negative never starts the workflow; huge
positive requests allocate only min(full request, actual queued targets),
with safe bounded conversion. No new cap or generic executor. Keep the two
small phase-local query/copy scheduling loops in run.go; do not export a
scheduler shared with health/GC or change those owners.

Proposed infrastructure policy for lead: on the first infrastructure error
or cancellation, stop dequeuing, cancel the phase context, join every owned
in-flight callback, and return the primary error plus truthful partial
outcomes. A callback must finish its owned child/wait before returning.
Ordinary false statuses still drain. Ruby worker exceptions can escape an
early Thread#join before later workers are joined, so this policy intentionally
changes exception-time scheduling/cleanup, not normal failure aggregation.
It follows existing owned-process cancellation and must be accepted before
the affected implementation. No remote-kill guarantee, deadline, resubmission
or supervisor is implied.

### Bulk and one-by-one effects

After copies, CopyOnly returns with no activation/reboot/health, in either
workflow. Copy success is never fabricated for a job that was not started.

Bulk then activates Targets sequentially. Copy-skipped targets record the
source activation-skip message and join skipped_activation. An explicit
activation Skip likewise records a skip. Any ordinary activation/profile
failure or infrastructure error stops immediately: later activation/reboot/
health does not run and earlier effects remain.

If Reboot is enabled, bulk next walks Targets in order, skipping only
skipped_activation. A reboot Skip does not join skipped_activation.
Only after that pass does bulk select health Machines in original machine
order minus skipped_activation. Thus localhost/carried reboot no-ops or an
interactive reboot decline do not themselves remove a bulk health candidate.

One-by-one performs copy -> activation -> reboot if enabled -> health for
one Target before the next. Copy Skip, activation Skip or reboot Skip jumps
to the NEXT Target. Therefore a localhost reboot Skip suppresses that
one-by-one health call, while the equivalent bulk skip does not. Preserve
this difference. Health is reached only if HealthChecks and (switch/test or
boot+Reboot). dry-activate never gets deployment health. Source no-op carried
boot/test/dry actions are not activation Skip; their later behavior follows
the same source conditions, with runnable health filtering below.

### Activation and profile ordering

Within one WithActivation scope:

- A carried target with action other than switch returns normal no-op.
  No dry-first, activation prompt, rollback default lookup, direct activation
  or standalone profile update occurs.
- Carried switch calls SetCarriedProfile once with Build.Toplevel, with no
  extra interactive activation choice. Its false result is the carried-profile
  error. The original carrier-env may set the profile before its on-change
  callback fails; false therefore does not mean the old profile survived.
- Standalone enters pre_host_activate. If DryActivateFirst, call direct
  Activate(dry-activate), require true, then emit the chosen activation action.
  Interactive Continue proceeds, Retry repeats this ENTIRE pre-step including
  another dry activation, Skip returns skip, Abort errors. Without dry-first,
  no Retry option is offered. Noninteractive proceeds after the same dry step.
- Once admitted, switch/test use ActivateWithRollback only if the same
  short-circuit rollback predicate succeeds at this reached point; other
  actions, or disabled/unavailable helper, use Activate(Action).
- A false activation is an error. Only true boot/switch then calls SetProfile
  with Build.Toplevel; false profile result errors after activation already
  occurred. test/dry-activate never updates the system profile. With
  action=dry-activate plus dry-first, two direct dry activations are expected.

No automatic profile reset or generation/root mutation follows a failure.
Existing Build/Writer/current mutations happened before D-P and remain
owned by B1; D-P never writes a generation record or calls SetCurrent.

### Rollback and reboot adapter obligations, deliberately outside D-P

ActivateWithRollback is one semantic callback here. Its later production
adapter must preserve the existing client/helper protocol, not turn health
checking into connectivity confirmation:

1. Choose the existing /run/confctl-confirm-<six hex digits> check-file form
   with the owned random source. Read the machine timeout at that call.
   Start the selected generation's helper with literal helper, -t, timeout,
   toplevel, action and checkfile via the existing machine control owner.
2. Start the client wall clock after starting its activation thread. Poll with
   the existing null-logger control path: sh -c and the source shell-escaped
   "cat CHECKFILE 2>/dev/null". Strip as Ruby does. Break on "switched", or
   strict start+timeout+10 < now while the value is NOT "switching".
   Otherwise sleep1 between polls. There is no universal deadline while the
   file keeps saying "switching"; no new max-poll count.
3. Attempt the source sh -c "echo confirmed > CHECKFILE" up to10 times,
   stopping at the first normal success; no sleep between confirmation tries.
   Then join the activation helper and return its normal success result.
   Confirmation failure is not silently replaced with health success.
4. Preserve H2's accepted ignored normal activation/rollback child statuses.
   The helper writes switching, waits for the switch, writes switched, then
   starts its clock and sleeps0.5 before each read. Confirmed wins before
   strict expiry; successful confirmation unlinks, timeout preserves the
   file and attempts the original current-system's same action before exit1.
   No client cleanup/repair of this checkfile is added.

The true helper/client spawn/wait failure and cancellation paths need their
own coherent core/process review: the source thread may raise while the
client keeps polling. D-P must not manufacture that handshake out of generic
Activate calls or declare it implemented by a fake callback. No new helper
wire fields, shell-expansion change or coordinated fleet upgrade is selected.

D-P owns reboot SKIP decisions in source order: localhost first, then carried,
then announce/prompt; a decline is skip. RebootAndWait is called only afterward.
Its production contract is original MachineControl: nowait sends reboot and
does not test its ordinary returned status; waited mode queries initial
uptime first, takes its start time, sends reboot (ordinary status not tested),
then polls uptime with the existing SSH ConnectTimeout3,
ServerAliveInterval3, ServerAliveCountMax1 options. A lower uptime succeeds
even without a prior observed down state. Only raising command failures mark
went_down/is_down; an equal/higher uptime is not success. Finite timeout uses
timeleft<=0 after the poll; successful lower uptime wins first. Sleep0.3
between continued polls. Forever has no timeout. Preserve exact source
uptime parsing and separate clocks in that adapter, not new machinery here.
No actual reboot, /proc read or wait is part of the private tests.

### Health scope and retry loop

At the reached health phase, first restrict the supplied machine scope to
Runnable in original machine order, then invoke Checks once to obtain all
ordered health.Check values. Original MachineList.health_checks excludes
carried/non-target machines entirely, including their builderCommands.
Do not call the standalone PlanHealth selector, which would rediscover/
reselect and turn the deployment's valid empty checks into an error.

If no checks, return quietly without a health confirmation or RunHealth.
Otherwise interactive mode announces the original scope/check count and
asks once; a decline returns normally. Preserve the presentation scope as
the source's pre-runnable machine scope even though Checks sees only runnable
machines. Each health round calls RunHealth with the selected checks and
the complete original deployment health scope; its core callback can map
machine names without reselecting. It reuses health.Run for attempts,
predicates, workers, progress and cancellation.

Use original check indices as identity: duplicate equivalent checks are
distinct. First round is every original index. Require Report.Results in
that submitted order; collect only completed non-passed results as failed
indices. An error, incomplete result or malformed callback report is an
infrastructure failure, never an interactive/keep-going predicate failure.
Accumulate RetainLog BEFORE inspecting the error/choice, including
failed-then-success, declined retry and earlier rounds. Do not reset log
retention when final health succeeds.

On ordinary failures: interactive Continue returns normally; RetryAll uses
the initial complete checks; RetryFailed uses only failures of the most
recent submitted round; Abort errors. The same already-built Check values
are reused, with fresh health.Run attempt clocks/errors each round. No
redecode, second confirmation, redeploy, recopy or invocation deadline.
In noninteractive mode KeepGoing permits normal health predicate failure
to return and proceed; it never swallows infrastructure/cancellation.
Without it, return the source "Health checks have failed". Standalone health
retains its distinct failure policy.

HC's accepted positive-worker rule and min(full request,actual checks) remain
owned by health.WorkerCount/Run. Do not duplicate that scheduler or adapt the
GC R<=0 no-work policy. The current reviewed health types retain input order,
Started/Complete, HadFailure, Err and RetainLog; use them directly.

A real public max-jobs mismatch remains and needs lead disposition. Original
deploy inherits the untyped Nix build flag from app.rb nix_build_options,
while standalone health declares Integer. Reached deployment health passes
opts['max-jobs'] || 5 to ParallelExecutor#times; an explicit string (including
numeric text) is not an Integer receiver. The observed typed Go registry
likewise distinguishes Text and arbitrary Number; D-P must not silently
change that public option's kind.

Recommend a narrow later core correction: preserve the original text exactly
for Nix build; at a reached nonempty health RUN, use5 if absent, convert an
explicit value admitted by the existing Integer parser losslessly for health,
and reject noninteger/auto
there rather than invent an automatic worker count. Then health's existing
<=0 refusal/min rule applies. This intentionally makes explicit numeric
deployment -j usable for health instead of the source's type failure; auto
still supports copy-only/health-disabled/unreached-health build paths and
fails when health actually needs workers. Do not reject that text eagerly
before build/activation or when the user declined health. Exact integer
spelling/admission uses the owning CLI's existing parser, not a new parser:
observed707 internal/cli/parser.go parseInteger gates the Ruby-compatible
integerPattern then big.Int.SetString(text,0), including admitted signs,
underscores and base prefixes while rejecting bad octal digits. A later
exclusive CLI owner can expose a thin internal ParseIntegerValue wrapper
over that function without changing its grammar; D-P imports neither CLI
nor that parser. This refines the preliminary decimal-only nomination to
the actual source-supported existing Integer grammar. Preserve the original
text passed to Nix even when the health value was parsed. No new option,
default, SDK or silent five-worker fallback.
Private RunHealth's typed callback can be implemented/scripted independently;
public parsing implementation waits for this specific decision.

## Later exclusive core/public composition

The outer adapter still owns: source selection/action validation, empty
selection errors, initial table/confirmation; native deploy.prepare exactly
once before build OR generation lookup, including copy-only; actual action
and generation/origin/options/argv/names; registry/root/source-bound identity;
settings/inventory invalidation after each subscriber and rebinding original
selected names to fresh machines. Standalone build invokes no deploy.prepare.
Do not capture stale Machine values into this private plan before that handoff.

Then BuildOrResolve supplies ordered local Builds, with existing missing-
generation display/confirmations and source partial Writer/current effects.
Only then construct the private typed input. Source action/default and
accepted copy validation belong at the owning option boundary, with no
claim that private validation can undo those earlier operations.

Copy's later adapter preserves literal nix-copy-closure --to root@TARGET PATHS.
Non22 port appends "-p PORT" to existing NIX_SSHOPTS with source trimming;
port22 adds no override. It does not automatically consume CONFCTL_SSH_CONFIG.
Actual stderr parsing uses a per-copy line buffer and source first
"copying N paths"/"copying path '..." rules, including final flush on a normal
nonzero result. Do not copy B1's success-only compatibility-attempt flush rule
onto NixCopy; they are different owners. SSH/MachineControl commands retain
their existing literal argv/remote shell-quoting/logging and cancellation
contract. SetProfile runs nix-env -p PROFILE --set TOPLEVEL; carried profile
runs carrier-env on the carrier, with /nix/var/nix/profiles/confctl-<safe alias>.
No extra --list/query/canary is inserted.

Core owns the sole process runner/waiter, normal status versus infrastructure
classification, raw separate stream logging, per-command environment, UI
resources/console lock and terminal policy. D-P neither selects a package
provider nor changes Process. Later adapters require committed review and
actual script/child traces; a boolean stub proves no installed helper or
remote state. Actual native/TTY/I2 limits do not inhibit private Go work.

## Finite source acceptance, without runtime operations now

D-P quick tests use pure data and scripted callbacks with in-memory effect
records. Synchronize concurrency using explicit test channels/barriers, never
sleep-based race guesses, huge pools or real children. Retain all historical
Expected/fixtures/normalizers/captures unchanged. Add new original-source
family cases with provenance and explicit intentional corrections.

| Case family | Required assertions |
| --- | --- |
| Action/options | Four actions; reboot only boot; zero/negative/huge-positive CopyWorkers; no narrowing or callback on invalid request; valid zero targets; unused wait/health callback ignored. |
| Two orders | Machines A,B,C, returned Targets C,A,B: query/skip/activation follow Targets; copy grouping/health machine scope follow Machines. No Go map iteration order. |
| Skip-current | Port every existing source spec: runtime/profile matches and stale/missing cases, carried/test/dry rules, copy-only zero queries, nil/empty values, all-skipped no later work. |
| Status concurrency | At most5 and at mostN; later completed partial status; scripted normal missing data versus infrastructure error; no skip/copy until query phase joined. |
| Carrier queue | standalone prefix, uneven A/B carrier round-robin, first-seen order, missing carrier error before jobs, carried+localhost distinction; no hidden carrier dedup of actions. |
| Missing generations | Non-copy filter removes missing names; copy-only interactive/one-by-one proceed with Targets; noninteractive bulk retains sorter length refusal before copies. |
| Copy path/predicate | toplevel first, helper nil versus empty, both flags disable wins, explicit enable skips default lookup, default lookup before nil-helper test, localhost paths evaluated then Copy adapter no-child/no-op. |
| Copy modes/errors | interactive decline; one-by-one false stops; bulk false drains all, forced completion B-before-A gives failure B,A; no activation after aggregate failure; earlier transfer effects retained. |
| Activation | dry-first called before choice; repeated retry repeats dry; no retry option without dry; dry+dry action twice; profile only after true boot/switch; rollback predicate independently called; carried switch/no-op branches. |
| Skip/reboot ordering | bulk copy-skip prevents activation/reboot/health; bulk reboot skip still eligible for health; one-by-one reboot skip omits health and starts next target; localhost precedes carried skip; copy-only never reboots. |
| Health rounds | lazy runnable filtering, no-checks quiet, confirmation decline, all four failure choices, duplicate-check indices, failed-subset then retry-all, fresh attempt state, RetainLog across all rounds and errors, keep-going only normal predicates. |
| Partial failures | Copy B failure after A copy; profile failure after activation; carried callback failure after profile update; second-host failure after first full one-by-one workflow; health abort after successful reboots. Assert exact earlier effect ledger and absent later calls. |
| Infrastructure proposal | stop new dequeue, cancel/join in-flight callbacks, preserve unknown outcome, return primary cause, no false completion or retry. Exercise only after lead acceptance. |
| Presentation seams | exact WithActivation nesting around dry/prompt/action/profile, skip/no-op normal flush path versus error path; WithBulkCopy surrounds all queued copies/join; failed scope release cannot erase phase outcomes. |
| Existing health composition | Call reviewed health.Run with scripted Execute/Now/Cooldown for a failed-then-success round, timeout0, duplicate checks and a retry subset; no real systemctl/SSH or timer sleeps. |

Malformed callback/report tests are private contract tests, not new Ruby
oracles. If a test needs a persisted record, use reviewed generation readers
and a wholly disposable fixture; snapshot its complete tree before/after
and prove D-P made no mutation. Do not call generation Writer merely to make
a deployment test look realistic. No test callback may expose a production
profile/GC root or execute a real helper.

After source commit, quick focused go test ./internal/deploy and go vet for
that package plus dependency tests appropriate to the actual composition,
and formatting, precede mandatory affected independent review. These are
future selections, not results. Dependency-only composition does not confer
new review acceptance on unrelated core.

A separately selected finite original-method adapter may later load the
immutable Ruby deploy/skip methods with fake Nix/control/status/prompts/
health/log-view classes. Compare ordered operation traces, returned status
and surviving fake effects for selected table rows; pin the real Ruby/parser
provider for any actual admission claim. Do not normalize away missing-
generation, blank-prompt or string-worker mismatches. Preserve original
goldens and record accepted corrections separately.

Longer checks after committed review are distinct: race checks on the actual
composed Go unit; core adapter fake-child/logging/prepare/cache traces;
old/new carrier-env and auto-rollback handshake in disposable resources;
declared package composition; actual disposable multi-machine Nix/copy/
activation/reboot/health and terminal/cancellation cells. Watcher policy
applies to long/uncertain work. Existing integration suite files are source
nominations, not pass claims. No production endpoint, account, namespace,
root deletion, installed hook, I2 or handle79393 access is selected here.

## Compatibility, recovery and decisions for assignment

D-P introduces no persisted schema, profile layout, module option, helper
protocol, package default or public SDK. Reuse Build's toplevel/helper paths,
nullable old records, carried alias/profile routing and original helper
checkfile messages. Old builder/new helper and new builder/old helper remain
possible without a fleet-wide coordinated update. Old generations retain
their own helper paths. Public integration must prove those combinations;
this private unit alone cannot certify them.

Copy/activation/profile/reboot are sequential irreversible effects, not a
transaction. A false helper or lost connection can follow a real profile/
system change. Automatic rollback is its specific helper action, not an
assurance the client can undo deployment. Reports and later docs must tell
operators which actions were attempted/completed and where remote state is
unknown. Restore matching tool/configuration versions for software rollback;
inspect actual target/profile/checkfile/log state before any separately
selected retry. Software rollback cannot recreate removed data, reverse a
reboot or guarantee reversal of an activation.

When public behavior is implemented, its owner adds docs/deployment.md and
links it from the owning project entry point: workflow order/modes,
copy<=0 correction, skip/no-op distinctions, helper connectivity versus
health, health retry/keep-going, partial effects and recovery. Update
docs/health-checks.md only for its actual deployment consumer and accepted
worker-text decision. Lead retains the main user-facing writing pass.
Temporary branch/provider/check results remain session records. No prose
outside this new tracking brief is changed now.

Concrete lead dispositions needed before their affected implementation:

1. Accept the proposed stop-dequeue/cancel/join infrastructure policy, while
   preserving completion-ordered normal copy failures and no retries.
2. Accept or amend the narrowly proposed later deploy health -j text-to-integer
   correction/refusal. It is not the standalone HC option policy and does
   not block a typed/scripted private RunHealth callback.

Preserve the missing-generation copy-only sorter refusal for this port;
no fix is proposed. Essential deferred gaps are production status/SSH/copy,
rollback thread/poll/join failure handling, reboot loop, actual health option
binding, presentation lifetimes and native prepare/rebinding. They are
explicit future adapter work, not reasons to manufacture a new framework.

Next independently selectable unit: prepare the exact reviewed dependency
composition, then assign only D-P's four new plan/run/test files to a retained
implementer, with existing dependency/core/CLI files frozen. No roster,
source owner, package owner or core handoff is selected by this document.
D-P can finish meaningful private source acceptance before production B1,
C/public integration or B1-L native gates. The public deploy leaf remains
unavailable until its own coherent adapter/CLI/package/review gates close.

## Release record boundary

Same-session identity was verified in tracking CWD: current native0/exact
2026-10-09-evaluate-confctl-rewrite-language; DEV_SESSION_SLUG and
DEV_SESSION_WORKSPACE both absent; live roster67 retains root
01a12199-96b2-7773-8d2a-4f54a78c7f6e and architect0 thread
01a12199-9e12-7fb2-9ffa-9bfff18c2b53, Astra/xhigh/design/workspace_write.
Applicable guidance and immutable confctl AGENTS were read; no settings,
members, lifecycle or process ownership changed.

Author only go-private-deployment-design.md after full absence including
dangling link, O_EXCL/O_NOFOLLOW, regular0644 and complete literal readback.
Guard finite prior held/current designs and guidance before/after, including
the newly accepted B1-L release; report exact bytes/mode/SHA separately.
Exact insertion nomination adds these complete released bytes at the absent
path. Exact inverse nomination removes only that matching new file after
full literal/type/mode/identity verification; it is not executed cleanup.
No state/plan/portal/Expected/fixture/capture/source or other-owner WIP
changed. Session stays open.

Stable portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
