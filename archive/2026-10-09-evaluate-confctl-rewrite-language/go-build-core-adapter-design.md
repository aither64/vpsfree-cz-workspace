# B1: exclusive core build adapter

Prospective implementation brief for full Go completion. Consume the reviewed
private writer, build scheduler/progress parser and ordered JSON decoder;
leave their APIs unchanged. The next source unit is a private core adapter and
its narrow captured-stream prerequisite. Public build follows the accepted
reader/listing handoff and C comparisons. This document assigns no source owner
and enables no command.

Imp3 retains exclusive core ownership. Commit
707c56352d6ca5207d91bc4e200f5987a5b2a7e9 is observed immutable context,
**not a completed or accepted reader/listing handoff**. No active member WIP
was inspected. No tests, Ruby/Nix/helper/provider/package programs, terminal
or host probes ran for this brief.

## Dependencies and owned files

| Prerequisite | Reviewed immutable revision | Consume |
| --- | --- | --- |
| B1a | e813d3d445cb47d00ca90757ce4991374b056216 | Existing generation model/reader, CreateFlake, Writer, Save, SetCurrent, FindReusable and root identity. |
| B1b | 822b48378b43eebc1e2a7ff5ecad9996eb8387cc | build.Run, Plan, Group, Callbacks, Outcome and NewProgress. |
| Generic JSON | 88d4e2903c4b1f464444ecbcc1a13c88e131cc73 | generation.DecodeJSONValue from complete successful raw stdout. |
| Shared formatter | Lead's accepted F1/F2/F3 corrected handoff | Existing NixLiteral string encoder. The old formatter visible at707c563 is insufficient. |

Read the complete [writer brief](go-generation-writer-design.md),
[malformed-output disposition](go-build-output-type-disposition.md),
[accepted B1b callbacks](go-generation-b1b-lead-brief.md),
[ordered JSON contract](go-build-ordered-json-design.md), and relevant
[completion ordering](go-completion-design.md#remaining-implementation-order-and-gates).
This supplements their composition, not their scheduler or persistence model.

Lead selects one exclusive owner after the existing handoff:

| Unit | Concrete files and scope | Delivery boundary |
| --- | --- | --- |
| B1-P | internal/core/process.go; new process_stream_test.go and build_process.go/tests; narrowly reuse capture writer in test_connection.go | Tagged separate streams on the existing captured runner/waiter and a B1 logging/status wrapper. Preserve current Process/test-connection/SSH/inherited Git. Coherent committed, reviewed prerequisite. |
| B1-A | New internal/core/build.go, build_nix.go, build_test.go, build_nix_test.go; optional build_roots.go/tests | Invocation-local callbacks into frozen build.Run; exact options/cache/JSON/attempt/persistence composition. Scripted runner and private roots suffice. No registry/CLI enablement. |
| B1-L | New internal/core/build_login.go/tests and the actual Go package's fixed logname binding | Separate narrow package/core prerequisite below; candidate design accepted, provider validation still required before public roots. |
| B1-U | Exclusive changes to internal/core/cli.go, internal/cli/{registry,builtins}.go; build_live_linux.go/tests; narrowly shared log viewport if needed | Public build, group UI lifetime and owning docs after reader/listing review and C. No concurrent core edits or public status/deploy/retention enablement. |

B1-A can start with scripted B1-P calls and an injected private root before
B1-L's provider result. Real consumers of the stream prerequisite are B1
build/evaluation, existing captured Process and test-connection. SSH's merged
child-FD pipe and inherited Git are regression consumers, not migration targets.
No universal process/persistence framework, second scheduler, global retry,
deadline, transaction, repair, cleanup or public SDK is introduced.

## Invocation and exact callback handoff

A sufficient private shape, with ordinary core naming, is:

~~~go
func (e *Engine) buildSelected(hosts []string, options buildOptions,
    ui buildPresentation, deps buildDeps) (build.Outcome, error)
~~~

buildOptions carries optional string maxJobs/cores and showTrace.
buildDeps contains the owned process seam, Now and lazy roots/login provider;
production fills them once, tests inject scripted calls and disposable roots.
Presentation needs only groups-prepared/group-start/progress/close-current-group.
No plugin registration or public dependency injection mechanism.

Public Build later consumes typed cli.Invocation: handlerOptions currently
omits max-jobs/cores, so do not silently lose them through that projection.
Keep their string type, "auto", explicit empty versus absent, and defaults;
no integer parser or HC/copy positivity/clamping policy. Select ordered managed
machines; fail "No machines to build" before confirmation/build. Retain --yes
and the existing confirmation contract. Standalone build has no deploy.prepare.
Later status/deploy call the internal selected-host function, not the CLI parser.

Capture e.Root/e.Context for the invocation. Engine.New resolves the physical
checkout; callbacks must not replace it with ambient CWD/PWD or chdir globally.
All Nix children use this CWD and the current Process inherited environment.
Do not add/clear NIX_PATH, NIX_SSHOPTS, HOME, locale, loader or credential values.

Source constructs the Nix-instance options before "Evaluating inputs".
Absent maxJobs resolves the global Settings.max_jobs equivalent through
Engine.Settings at that point; explicit empty is truthy and still passed.
Inventory/confirmation may already have filled that global cache. Keep it
distinct from the new Nix instance's argument-settings cache. Do not substitute
global settings for its source per-instance evaluation or add redundant calls.

| Frozen callback | Production adapter responsibility |
| --- | --- |
| BuildPlan | At first demand evaluate .#confctl.buildPlan; decode raw stdout once, assert only Object root, cache successful ordered value for this invocation. Explicit cache-ready flag preserves empty Object. Never cache failures. |
| Settings | Build-instance settings Object. Bootstrap .#confctl.settings with impure=false and explicit empty settings to prevent recursion; same instance maxJobs/cores/showTrace still apply. Remove _module recursively only here, retaining ordered children; never demod plan/outputs/metadata. |
| MachineKey | Preserve source instance name↔key mapping and truthiness. A fresh do_build Nix instance lazily evaluates .#confctl.machineKeys only when needed. Do not seed it from another inventory instance. If the same instance actually loaded full machine data, use key/machineKey/flakeKey/name mapping. Name membership wins, then an existing mapped key, otherwise Unknown machine. |
| KeyLiteral | Corrected shared NixLiteral(string), at B1b's actual unique-key access. No second serializer or strconv.Quote. |
| Eval | Exact requested installable/apply child, then generation.DecodeJSONValue once, generic any unchanged. No map/float64/roundtrip/fake record. |
| Build | Exact attempts below; fresh raw captures and existing Progress per actual child. Return only successful attempt stdout, without decoding it here. |
| DecodeBuild | Direct generation.DecodeJSONValue, signature func([]byte) (any,error). B1b discards the value. Every complete root category is valid. |
| Load/Create | Existing LoadBuildList with core warnings; CreateFlake with Run's supplied date. No eager whole-plan validation, post-save reread or copied kernel reader. |
| Save/SetCurrent | Same lazy Writer, actual source sequence; reuse calls only SetCurrent. No login preflight. |
| Now | One time.Now through injection, called by Run after GroupsPrepared. No per-group or constructor resampling. Log durations are independent. |
| UI callbacks | Source order/lifetime below. Borrowed group views are read-only; no mutation, reordering, mutable retention or reentry. |

The global settings path retains its existing projection/errors if used for
the default. The build-instance bootstrap uses ordered decoding and settings-only
demodulification. Do not run the existing evaluator.eval (map/float64) first
and try to reconstruct lost order afterward. No new cross-invocation cache,
invalidation service or persistent inventory is needed. Each fresh build after
a configuration write, rediscover or deploy.prepare receives a fresh plan owner.

Reuse the decoder's exact Object/Member, arrays, json.Number and string/bool/nil
model: last duplicate value replaces at its first position, number lexemes
remain exact. No new NUL/UTF8/depth rule at JSON admission. Existing finite
provider limits in the ordered-JSON brief remain; parser admission is not
generation-record validation.

Keep the accepted typed-plan exception: a nonobject root fails at the adapter,
including zero hosts; Ruby may defer or avoid a fetch error. The fixed producer
returns an attrset. Never substitute an empty plan or widen B1b to obscure that
difference. Whole-document syntax failure precedes field consumption; a
well-formed but invalid later host remains lazy at its B1b access point.
Unused buildPlan.inputsInfo is not prevalidated or used for later metadata.

## Nix argv, result precedence and exact fallback scope

Use literal argv with no shell. Eval order:

~~~text
nix eval --json
[--extra-experimental-features nix-command --extra-experimental-features flakes]
[--impure]
--no-write-lock-file [--no-update-lock-file]
[--show-trace]
[--option max-jobs VALUE] [--option cores VALUE]
[--apply EXPRESSION]
INSTALLABLE
~~~

Build order is nix build --json --no-link, those same ordered common options,
then B1b's exact LegacyArgs tokens and ordered Installables. Preserve empty
option values; impureEval/legacyNixPath mean literal true. Explicit settings
bootstrap is pure. No NIX_PATH mutation, joined -I shell text or reordering.
Each host appends toplevel then autoRollback, including duplicate installables.
Only apply keys deduplicate first occurrence:

~~~text
x: builtins.listToAttrs (map (k: { name = k; value = x.${k}; }) [ KEYLITERALS ])
~~~

Use the existing batch .#confctl.build/.#confctl.inputs/.#confctl.inputsInfo
and source per-host nil/false fallback. Empty keys skip output Eval.
Fixed mkConfctlOutputs generates safe m_<sanitized>_<hash8> keys. Preserve
source direct installable concatenation, not a new attr-path grammar.
Correct shared quoting intentionally differs for unusual custom interpolation/
control strings; it is not old all-input byte equality. Encoder NUL/invalidUTF8
refusal belongs at actual KeyLiteral use, not JSON or plan preflight.

Every logical Eval or Build starts extraExperimental=false and
noUpdateLockFile=true. On a completed command-exit failure only:

1. While noUpdateLockFile, a case-sensitive --no-update-lock-file literal
   plus case-insensitive unknown|unrecognized|invalid|unsupported in the
   source error message disables that flag.
2. Otherwise, while extraExperimental is false, case-insensitive experimental
   plus nix-command|flakes enables both experimental features.
3. Otherwise return failure. Each flag changes at most once; at most three
   attempts. Preserve either possible order and reset for the next operation.

**Use TTY::Command::ExitError's message, not raw stderr.** It includes displayed
argv/status/full stdout and source-truncated stderr, with Ruby strip and
"Nothing written" for empty streams. Argv itself normally contains
--no-update-lock-file, so "invalid" in stdout can trigger branch1 with no
matching stderr phrase. A keyword wholly in omitted stderr middle cannot
trigger merely because Go retained raw bytes. The observed707 e.nix
stderr-only classifier must not be copied into B1.

Reuse/narrowly share current test-connection's source-backed command display,
strip and finite diagnostic truncation helpers where applicable. Display uses
Ruby Shellwords behavior, including escaped percent, but execution stays literal.
TTY's stderr view is first32768/last32768 with omission marker; actual logs,
captures and progress receive all bytes. The accepted ASCII projection does
not certify every Ruby multibyte/chunk boundary: retain finite provider checks,
not a new normalizer or unbounded parity claim. Do not change existing
non-B1 Engine.nix consumers opportunistically.

Error priority: context cancellation, spawn/run failure, non-exit wait/copy
error, completed child status, then JSON. Inspect Result.waitErr:
completed *exec.ExitError is a result, non-exit wait/copy failure is not.
Retain the source's supported numeric exitstatus-or-termsig mapping; actual
native signal equality remains a separate verification gate. Preserve raw
Result/error identity with %w context. No compatibility retry on cancellation,
spawn/wait/copy, callback/type or JSON admission failure. No second Wait,
detached supervisor, process search, fixed command deadline or repair.

On successful Build: drained child/Wait, success-tail flush, return raw stdout,
B1b DecodeBuild, then authoritative output Eval. Parse generic build stdout
once and discard it; do not require an array/output paths or use those paths.
Failed child with invalid JSON is a child failure without parsing; successful
child with invalid/trailing JSON stops without another attempt or output Eval.

## Narrow stream seam and per-attempt progress

B1-P adds only an unexported stream-aware route to the existing captured runner:

~~~go
func processWithStreams(ctx context.Context, root string, argv []string,
    input []byte, chunk func(stdout, stderr []byte)) (Result, error)
~~~

Process delegates with nil callback. test-connection adapts tags to its existing
merged log callback. Keep nil []byte as the existing **open pipe**, nonnil input
as its byte reader, inherited env, one Start/bind/Wait/finish, cancellation owner
and complete separate Result buffers. Reuse the current capture writer with
stdout=(bytes,nil), stderr=(nil,bytes); serialize capture/log/parser handoffs
from the two readers and consume borrowed slices before return. Do not retain
reusable buffer aliases or synthesize arrival order from whole buffers at exit.
Cross-FD kernel timing is not a deterministic total-order guarantee.

Core's B1 wrapper logs Running before spawn; every raw chunk reaches the
existing command-log presentation once. Finished follows only a completed
handled-status result, never start/read/wait infrastructure failure.
Pass empty streams to processLogFinish after streaming so it does not dump
all bytes twice. Keep per-attempt IDs/durations. Source log prefixes/chomp are
presentation; full raw capture/progress input remains unmodified. In particular,
CRLF/chunk behavior must not silently change when sharing helpers.

Lead accepted the **adapter-only** parser lifetime:

~~~go
Build: func(req build.BuildRequest, _ func([]byte, []byte)) ([]byte, error) {
    // For EACH actual compatibility attempt:
    p := build.NewProgress(groupEventSink)
    // Stream this owned child's separate chunks into p.Feed.
    // Failure: retain raw logs and already emitted events; do not p.Finish().
    // Success: p.Finish(), then return this attempt's stdout.
}
~~~

This sketch locates the parser within the exact fallback loop, not a second
loop implementation. Deliberately ignore B1b's supplied group Feed: its
one-per-group parser would otherwise retain failed tails/totals into a retry.
Do not feed both parsers or replay successful captured buffers. B1b still
Finishes its unused empty parser; a composition test must show zero additional
events and no duplicate flush. No frozen build/generation API change.

Each actual attempt owns separate raw buffers, progress line buffers, totals
and old-list mode. Success flushes its final remainder once; failure neither
flushes nor concatenates tails. Already emitted complete-line events remain.
Stdout never drives progress. Group sink/bar lifetime spans retries; non-TTY
prints actual per-attempt event counters while source TTY bars advance at group
scope, including earlier failed-attempt events. GroupStart is never repeated
for an internal retry.

## Presentation and core resource lifetime

Preserve this source order:

1. Nix-instance option/default construction, then "Evaluating inputs for N
   machines...".
2. Plan/input lookup and grouping; GroupsPrepared prints blank line,
   "Machines will be built in G groups", blank line. Failure precedes Now.
3. Run samples one generation date.
4. First GroupStart prints "Build log: ABSOLUTE_LOG_PATH" plus blank line
   once. Every GroupStart prints "Building machines", indented ordered hosts,
   "with inputs", ordered input key=value lines, then forms the header.
5. Header: Command: source format_command(10); Build group: index+1/count
   (N machines); Full log: relative log path; trailing blank line.
   Callback index is zero-based; count fixed, including unvisited groups.
   This precedes all per-group key/installable/legacy/child/output/state access.
6. Only complete Run prints blank line, "Built generations:", first-seen
   generation names and ordered host lines. No partial success summary.

format_command(10) is the executable basename plus raw ARGV joined by spaces,
not the escaped child argv. It reads console columns, defaults to80 when absent/
nonpositive, subtracts10, and retains the source truncation: if the maximum is
above4 and the string is longer, take characters0 through max-4 inclusive plus
three dots. Do not replace it with ShellJoin or infer raw args from parsed
options. Test fixed injected widths, long/Unicode command text and the small-
width return-unchanged branch. Absolute Build log and relative Full log fields
remain distinct. Existing command-log open/header/success-close-and-unlink and
failure-retention stay with core's invocation lifetime, not the group view.

Ordinary zero hosts still gives one empty group and Build(empty installables),
successful build JSON admission, no output Eval. Literal-true legacy zero hosts
gives zero groups, but GroupsPrepared and Now still run. For successful zero
groups, emit pending Build log after Run before summary. The public empty
selection guard is earlier; private behavior stays tested.

Live view surrounds the **whole group**, including legacy eval, retries,
output/metadata eval, reuse, Save and SetCurrent. Core closes the previous view
at the beginning of the next GroupStart before any next header, and closes the
last/current view when Run returns success/error, with deferred cleanup as a
backstop. B1b has no GroupEnd; its intervening completed-result merge has no
next-group external effects. No B1b callback/API extension is needed. A failed
view close is still an error and suppresses the summary even if Outcome.Complete
is true; preserve source ensure/stop error precedence rather than reporting a
successful build after cleanup failure.

Only core owns the log-reader descriptor, console descriptor, renderer tasks
and resize subscription. Release/join its own resources on every exit. The
view never waits for/controls a child. CONFCTL_TTY=0 or either non-TTY output
disables it before acquiring resources. Preserve color/NO_COLOR semantics.

Original LogView uses the group header, Live view title, automatic size with10
reserved/minimum10 lines and24x80 fallback. Build has Building/Fetching/top bars;
unknown totals are indeterminate, each child bar takes its first positive
total, source advances on events and sets the top total when both are known.
Progress counters remain arbitrary precision; do not narrow unchecked for UI.

Existing ssh_live_linux.go has a usable viewport/size/resize lifetime but a
different Executing header, Command bar and a success-only one-second flush.
Build's source does **not** call LogView.flush: do not copy that delay.
If needed, B1-U extracts only the common log viewport into
internal/core/log_view_linux.go with explicit header/title/reserved-lines and
existing reader/close ownership. Keep SSH's own behavior/tests. Build-specific
bar state belongs in build_live_linux.go. No terminal framework/global signal
handler replacement. Finite rendering/resize/output-error checks and affected
review precede a public terminal claim; scripted non-TTY work proceeds first.

## Persistence, fixed checkout and lazy login

Use the same physical e.Root for LoadBuildList, CreateFlake and Writer. No
fresh ambient CWD identity. Lazy Writer construction at first persistence use
is sufficient; login is never a constructor precondition. Reuse only changes
current, with no new metadata/kernel/save/root access. Pending hosts alone
receive the batched metadata and per-host nil/false fallback.

B1b already owns the accepted malformed rollback exception: nil fails early;
nonnil unsupported values may reuse. Finish first-pass reuse, pending metadata
and one constructor before nonstring admission fails before Save. Omitted
mkdir/toplevel residue and precedence over unattempted Save errors are limited
intentional differences. No raw-invalid Build state, coercion or fake Save.

Actual new-state order stays generation mkdir → toplevel → rollback → ordered
input links → JSON open/truncate/encode/write/close → top/rollback/input roots →
caller SetCurrent. Each root calls roots() before mkdir and again before its
symlink. B1a close error priority stays intact. SetCurrent mutates the exact
list first, then random six-hex suffix, relative current.new-* link, rename.
Retain partial JSON/roots/current-link residue and same-second failures.
No post-save reader, retry, repair, transaction or migration.

On each roots() demand, call the existing
generation.ComputeRootIdentity(fixedConfigurationRoot, suppliedLogin), using
its Directory and existing SafeHost/RootName. Root targets are generation-local
links. The supplied root is the invocation's physical checkout path; existing
generation helpers resolve it, not an invented alternate or ambient path.
Supported stable-checkout behavior is explicit: this adds no concurrent-rename
identity transaction or mount sandbox. Moving a checkout between invocations
changes its hash namespace. Tests use explicit private root destinations;
fake Nix alone cannot protect absolute original root writes.

**B1-L candidate accepted at design level:** literal argv
["${pkgs.coreutils}/bin/logname"], no shell, inherited original fd0,
captured separate stdout/stderr. A sufficient private API is:

~~~go
func productionBuildLogin(ctx context.Context, root string,
    stdin *os.File) (string, error)
~~~

Bind evaluated pkgs.coreutils/bin/logname via the actual Go package's fixed
private core string ldflag. No PATH/which, runtime environment override, getent,
USER/LOGNAME/os-user/UID substitution, Ruby helper or native shim. Unset binding
is an explicit provider-unavailable error on demand. Tests inject an absolute
fake provider; development builds writing roots must use the declared binding
too. No new pin/compiler/CGO selection follows.

Use the same underlying captured child runner with a borrowed stdin *os.File.
A narrow private common runner taking an already prepared io.Reader may support
both callers: ordinary Process still creates/closes its own open pipe for nil
input; login supplies original fd0 and never closes/replaces it. Do not route
login through today's pipe-stdin Process, merged SSH, inherited Git relay,
a /dev/tty reopen or a shell. Same owned Start/Wait/cancellation, no second runner.

After success, remove exactly the final LF added by logname and require that
framing. Preserve every other byte, including spaces/CR; never TrimSpace,
strip, take only a first line or sanitize arbitrary login characters.
A supplied empty value differs from nil/unavailable; never manufacture it on
error. Context/spawn/non-exit wait priority remains. Nonzero/signal or malformed
success framing gives a contextual provider error and no directory, no retry.
Keep raw streams in owned logging, never splice diagnostics into the login.
Original GCRoot.dir passes Etc.getlogin directly to File.join; nil fails,
without this design selecting an alternative user's root namespace.

The closure invokes login at **every actual Writer root-dir demand**, twice
per root, after record close; no caching or invocation-start preflight.
No login on reuse. A failure on the second demand retains mkdir; a later failure
retains earlier roots. This reproduces the required lazy access structure,
not a proven native equivalence.

Before public roots, separately bind/validate declared logname and selected
Ruby Etc.getlogin for supported login/no-login and inherited-fd0 contexts.
Additional child/log entries and provider errors are explicit integration
differences, not Ruby diagnostic equality. Current package PATH declares
git/openssh/nix/glibc.bin, not this binding; getent is not an equivalent.
Provider validation/package wiring is a real dependency, not a broad identity
framework or blocker for scripted private adapter work. No provider execution,
source acquisition or installed-path availability is asserted here.

## Finite checks and staged acceptance

Implementation quick checks use the actual core adapter with scripted raw child
results and existing private build/writer, not a parallel imitation. Add named
source-backed tests; keep historical Expected/fixtures/normalizers/captures exact.

| Family | Required finite assertions |
| --- | --- |
| Options/settings | Absent/empty/auto maxJobs; absent/empty cores; trace; pure bootstrap; literal-true impure; exact global-versus-instance settings calls/error timing and argv/CWD/env. No NIX_PATH mutation. |
| Ordered/cache | One raw plan decode, empty Object cached, failed admission not cached; nested z,a,z final replacement at first position; exact huge/fraction/exponent/-0 tokens, unused metadata untouched. Typed nonobject timing exception named separately. |
| Group entry | Ordinary group, equal maps in different member order, first-seen legacy groups/hosts; ordinary/legacy zero hosts; count/index; GroupsPrepared error before clock, GroupStart before key access; one date for every new record. |
| Keys/legacy/apply | Alias fallback and lazy machineKeys independent from plan keys; duplicate installables/unique apply keys; exact apply bytes, safe producer and quoted unusual strings; impure requirement, ordered -I names, conflict before Build. |
| Attempt classification | Each fallback alone/both orders/both messages with branch1 priority/exhaustion; new operation resets flags. Trigger in stdout/display argv, no stderr trigger; keyword only in omitted middle; context/spawn/wait/JSON/type errors never retried. |
| Parser lifetime | Failed attempt emits a complete event then unfinished tail/old-list state; retry starts at zero and succeeds with tail. Earlier event retained, failed tail absent, successful tail once, no concatenation; unused B1b parser emits nothing. Split/interleaved streams and stdout-only cases. |
| Child/JSON order | Failed child with invalid stdout never decodes. Success invalid/trailing JSON stops before authoritative Eval. Every complete JSON root category proceeds. Wait/drain/Finish → DecodeBuild → output Eval; no JSON-triggered retry. |
| Persistence composition | Actual B1b+B1a in private config/roots; reuse makes no metadata/Save/login calls. First-pass later reuse precedes earlier pending failure. Valid/new/mixed records preserve ordered metadata and all accepted malformed rollback cases. |
| Partial effects | Same-second collision, JSON/close errors, late missing login first/second demand, later root collision, current link/rename failure. Assert tree membership, bytes, modes and literal links plus in-memory/disk distinction; no repair. |
| UI lifetime | Scripted resources begin before key/legacy work, close before next header/on each error/final return. No new view per retry, no non-TTY/zero-group resources, no partial success summary or copied SSH flush delay. |
| Process regressions | Existing captured Process/test-connection output/logs; SSH child-FD merge and inherited Git unchanged. Error priority, full raw chunks once, no false Finished, copy error, cancellation and exactly one Wait. |
| Login candidate | Fixed fake executable, borrowed fd0 identity/not closed, exactly final-LF removal, whitespace/CR preserved; missing binding/nonzero/signal/framing/cancel; exact lazy multiplicity and no fallback. No production root access. |

Use one fixed local time/timezone and an explicitly separate private GC-root
resolver. Fake toplevel/input/rollback links need no real store targets.
Use existing callback failures or disposable collisions for residue; do not
expand the writer with a generic filesystem framework. Assert effect traces
and actual complete trees, not just returned errors.

Quick implementation gates: focused internal/core, internal/build,
internal/generation and affected internal/cli Go tests/vet/format in declared
tools; current affected Process/SSH/test-connection regressions. Keep ordinary
bounded race checks where relevant. Record exact committed heads, commands and
optional skips. Commit B1-P and B1-A coherently and obtain mandatory affected
independent review before longer integration. No check or review ran here.

Later independently selected lanes, delegated under the monitor skill when
longer than one minute or uncertain:

- **Finite original/provider checks.** Reuse pinned Ruby3.4.9/json2.21.2 and
  original immutable source in private adapters. Check group/UI/access order,
  TTY error classification including encoded truncation edge cases, progress
  tails, Go-writer→Ruby-reader and original-writer→Go-reader. Private ConfDir/
  GCRoot injection must prevent absolute host-root writes. Preserve raw
  comparisons; never regenerate Expected from the candidate.
- **Login provider.** Compare the exact declared logname candidate with selected
  Etc.getlogin in supported login/no-login/fd0 contexts, including framing and
  error behavior. No public root mutation is needed. Design acceptance is not
  that result; a missing/failed case stays a provider gap.
- **Actual tiny Nix/package.** Immutable source and declared evaluated pkgs,
  bounded inspected build plan, disposable config and explicitly owned
  root/store exposure. Verify both build targets, batch applies, lock bytes,
  records/roots/current and fixed provider packaging. Stop unexpected
  kernel/toolchain work per verification guidance. This does not resume a
  held evaluator/URI vector.
- **Public native/TTY/mixed.** Selected public invocation, finite rendering,
  resize, failure/cancellation using owned fake children or small disposable
  outputs; Ruby-free new package with old generation closures retained;
  cross-reader and actual fd/provider results. Non-TTY scripted success is
  not native/terminal/I2 or all29 acceptance. B2 full status and later
  deploy/retention remain separate units.

First error stops later groups/hosts/operations; preserve actual raw output
and partial effects. No retry outside the two source predicates, cleanup,
root reconstruction or automatic mismatch acceptance. A new runtime mismatch
is an owner finding, not a new behavior exception. Unrun native/provider
cells remain unproved while ordinary private progress continues.

## Compatibility, project prose and recovery

When public behavior is implemented, update the owning
docs/compatibility/interfaces.md build/root/reuse contracts and
docs/compatibility/commands.md build row. README's build entrypoint links to
the useful operator material; docs/flake-inputs.md owns relevant common-option/
fallback facts. Generated help/man uses the registry and accepted docgen,
not a second handwritten option catalogue. A focused generation recovery page
linked from README can explain partial states if existing docs cannot do so
clearly. Lead retains the main user-facing writing pass; this tracking brief
is not product prose ready to publish.

Record the two accepted admission exceptions, corrected shared string encoding,
per-operation compatibility attempts, login provider's actually verified domain
and source partial effects. Six-field flakes records and public toplevel/
autoRollback output/link/root names stay compatible. Reuse never rewrites old
metadata. Old generations may retain Ruby helper closures; this unit does not
replace them or select H2 adoption. No schema migration, coordinated fleet
upgrade or concurrent-mutator guarantee.

Ruby remains operational. Restoring the previous tool/configuration version
does not undo current changes, partial JSON, earlier roots or completed build
effects. Inspect actual state with the reader and select recovery explicitly;
neither adapter nor reader repairs it. No default switch, production deployment,
merge/integration, cleanup or session closure follows.

## Startable handoff and remaining APIs

Next select **B1-P then private B1-A** for the exclusive core owner after its
committed reader/listing handoff is accepted. Scripted raw-result traces and
disposable writer composition can start without a real evaluator/login/public
leaf. Retain C-before-public-B1. Deliver exact committed files, meaningful
quick results, affected independent review and the explicitly outstanding
provider/UI/package cells.

Only these internal connections are needed: tagged captured streams on the
existing runner; B1's ordered Nix adapter/cache with exact options/apply and
source exit classification; lazy root/login binding; group presentation/lifetime.
No generation/build/decoder signature change, public SDK or second formatter.
Lead accepted the per-actual-attempt Progress solution and prospective logname
prerequisite during this task. Native/provider/terminal validation is absent;
observed707's old unordered decoder/formatter cannot supply corrected
prerequisites merely because the private packages are reviewed.

Source anchors: immutable e813d3d lib/confctl/nix.rb1–32,70–181,324–599;
nix/args.rb; cli/cluster.rb33–44,1252–1383; nix_build_flake.rb18–30;
std_line_buffer.rb, line_buffer.rb, system_command.rb, logger.rb;
cli/log_view.rb; gcroot.rb9–27, conf_dir.rb and generation/build{,_list}.rb.
At822b483 internal/build/run.go owns the actual callbacks/Run/runGroup;
progress.go owns Feed/Finish. At88d4e290 internal/generation/json.go owns
the export. At707c563 core/process.go, engine.go, test_connection.go,
process_ssh.go, cancellation_linux.go, ssh_live_linux.go, log.go, cli.go and
cli/{registry,builtins}.go are context, not accepted integration.
nix/flake/mk-confctl-outputs.nix272–307/418–500 owns the normal output shape.

Central exact identities:

| Source | Bytes | SHA256 |
| --- | ---: | --- |
| e813d3d lib/confctl/nix.rb | 17067 | 77463f01726f0cfc4606defce1c7924d277643eef7cc754bc2112b4310d870c0 |
| e813d3d internal/generation/write.go | 7944 | f12f0b45dbef8eb5853cedc2638cf9147a05cb18b1b3c3cd3e1b5c01ed03bbac |
| 822b483 internal/build/run.go | 11495 | 1a506ba1549e413b49ed791b0187c21c435e182acff109bd6f14351890ffb4cf |
| 822b483 internal/build/progress.go | 3457 | 8d4ace5d765caea74bbafe3ec48363f5ad75149e4d05ab94d874097bd330429b |
| 88d4e290 internal/generation/json.go | 416 | e24980a221370a42ea56a96998ae4a451c5b2fbb7b085deabc738b4078486191 |
| 707c563 internal/core/process.go | 3159 | 3b9f3b2d355a5e2d9686fa1b1cc33ec7374ce267282cce4f66630153a73edc0c |

The accepted tty-command0.10.1 dependency source was reused at the exact
immutable path recorded in held Stage3:

/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/tty-command-0.10.1/lib/tty/command/

exit_error.rb819B SHA
fbdfe88194096b17d576ee0a4777bece343c185475089e9aa917af70ec1884de;
process_runner.rb5608B SHA
5d63130809b415a8ddc4080a4f159ca2fc489938933a768cc69cea28339ef773;
truncator.rb2591B SHA
c8682a19c12e840c3dce6b1db08191a4c0ed62cb92aa572e31876f0f18ed36a1.
This is accepted source reuse, not new provider acquisition or execution.

Authoring identity: tracking/current native0, both DEV_SESSION variables absent,
live ready root01a12199-96b2-7773-8d2a-4f54a78c7f6e and architect0
01a12199-9e12-7fb2-9ffa-9bfff18c2b53 retained Astra/xhigh/design/workspace_write.
Full applicable guidance was read/reused after unchanged-byte confirmation;
documentation/handoff skills apply. Explicit task boundaries leave state/plan
and portal with lead; no setting/roster/lifecycle change.

Existing held/current guidance/design controls and named immutable dependency
sources are guarded before/after; state/plan are parent-mutable and excluded.
This file is created only on complete absence including dangling links, with
O_EXCL/O_NOFOLLOW, regular0644 and full literal readback/size/SHA release.
Insertion is this one B1 document; inverse nomination removes only this exact
file after future explicit selection, never cleanup now.

The separately authorized H1 provider-only correction was already released:
43194B/SHA4590765025f612c77420ab3d981277ec1ab8f02dbb5180d139bea4965382627c,
all other bytes exact. Lead durably retained its original and delta. It selects
no package realization and asserts no current availability of historical store
outputs. No further H1 edit belongs to B1. All other designs/source/Expected/
fixtures/captures stay unchanged. handle79393 is excluded; I2/full47 and
full-Go acceptance retain their separate outstanding obligations.
The session remains open.

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/).
