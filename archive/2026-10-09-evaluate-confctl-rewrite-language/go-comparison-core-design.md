# Comparison core and private pager handoff

Implement C before public B1: current/selected-generation diff and changelog,
with the existing readers, Nix/SSH/Git adapters and a small private pager owner.
This is an implementation brief, not a source assignment or a parity result.
Lead supplies the accepted reader/listing handoff and assigns the exclusive
core owner. Observed core 707c56352d6ca5207d91bc4e200f5987a5b2a7e9 is immutable
context only; it is not an accepted reader handoff.

Scope is the two comparison leaves and their reached pager behavior. Private
comparison/pager source and scripted checks can start after assignment.
Production shell/terminal/fallback binding has the finite gates below.
Keep both leaves unavailable until their coherent handoff closes those gates.
Do not absorb build, status completion, retention, deployment, package cutover
or an inherited held investigation into this unit.

## Inputs, ownership and startable units

The accepted [Stage4 comparison contract](stage4-design.md) and
[completion supplement](go-completion-design.md) remain unchanged. R1 local
lookup is reused from reviewed e813d3d445cb47d00ca90757ce4991374b056216;
R2 d2b276da171382d515d1032332986c44321d4c2c and the later accepted reader core
supply the query composition. Generic ordered decoding is the existing
88d4e2903c4b1f464444ecbcc1a13c88e131cc73 export. None of these frozen
generation files needs an edit.

| Unit | Exact source/test boundary | Dependency and completion |
| --- | --- | --- |
| C-P, private pager | New internal/ui/pager.go and pager_test.go; a small pager_basic.go/test only if splitting the fallback cursor improves clarity | Pure/injected selection, writes, close, fallback cursor and error tests. No CLI or process spawn in ui. Can be committed/reviewed independently before native binding. |
| C-G, Git option seam | internal/git/mirror.go and git_test.go | Add LogWithOptions(ctx, from, to string, options []string) (string, error); existing Log delegates with exactly its current --oneline option. Preserve existing inputs consumer bytes. No clone/cache/Git replacement. |
| C-A, private core composition | New internal/core/compare.go, compare_test.go, compare_cli_test.go and compare_log_test.go; narrow additions in generation.go/status.go only through imp3's accepted handoff | Use actual readers/query adapters, injected evaluator/Git/pager callbacks and scripted streams. No availability change while any required adapter remains absent. |
| C-PROCESS, one narrow owner prerequisite | New internal/core/process_pager_linux.go/test; only the necessary extraction in process_ssh_inherited_linux.go to a private inherited-child owner and tests | Reuse caller-group, child cancellation, sole Wait and terminal restoration for actual interactive SSH and pager consumers. Preserve ordinary captured Process, B1-P, merged SSH and inherited Git. Review this seam before native pager tests. |
| C-U, exclusive public integration | internal/core/cli.go, internal/cli/{registry,builtins}.go and affected tests; owning project prose | After accepted reader/listing handoff, C-P/C-G/C-A and the selected native pager gates. Enable only diff/changelog, leave other availability untouched. Main lead owns the final prose pass. |

These are ordered subcommits of one coherent family, not assignments to new
members. Imp3 retains exclusive core/CLI/registry/Process ownership; lead makes
any package handoff separately. No architect application edit is selected.
Current 707 has no internal/ui pager and Mirror.Log hardcodes oneline.
Its existing queryOptions already permits Inputs=true with the other two
switches false. It already has generation.LoadBuildList/ResolveBuild consumers.
Use those facts instead of old count-only prototype descriptions.

C-G is independently small: base options stay
--no-decorate, --left-right, --cherry-mark; append supplied options in order,
then one literal from+".."+to argument. Log still returns
"git log for "+range+"\n"+Ruby-strip(stdout). Existing Log does not acquire
C's max-count limit. Test its old argv/output unchanged alongside C options.

The internal core entry point is:

~~~go
func (e *Engine) Compare(inv cli.Invocation, stdin, stdout, stderr *os.File) error
~~~

Dispatch both leaves here before the current generic status fallback. A
package-private comparisonDeps used by tests carries only actual operations:
read local list; construct/query status; construct the invocation's Nix
metadata resolver; mirror log; page callback; output/confirmation. Production
closures bind the existing Engine, context and immutable resolved Root.
Do not export this test seam, serialize it, or introduce a workflow framework.
Use cli.Invocation's Present/value distinction for generation, including an
explicit empty string; do not treat empty as option absence. The original
methods consume args[0]/args[1] and do not call require_args!: retain the
registry's existing FreeForm behavior, including ignored surplus positionals.

## Source sequence before the pager

1. Preserve command parse/help/availability, Engine/log initialization and
   invocation logging. Cache use_pager at command construction, as Ruby does:
   CONFCTL_TTY != "0", stdout TTY, stderr TTY, and PAGER present with nonempty
   Ruby strip result. GIT_PAGER alone does not enable it. No stdin-TTY condition.
   Global color remains the ordinary owner; comparison text adds no coloring.

2. Load inventory and apply existing exact-name, then machine-key, then Match
   precedence, attribute/tag filters, then managed-only. Do not add runnable,
   target-present or carried exclusions and do not add an empty-selection error.
   Reuse Select(..., "yes"), with existing family argument diagnostics.
   The source constructs its inventory before validating filters.

3. Unless yes, print the machine table and the exact heading
   "Compare inputs on the following machines:", a blank line, then
   "Generation: <selector>" or "Generation: current configuration".
   ask_confirmation! owns blank-answer repeat, y/n, EOF and Aborted. --yes
   suppresses the whole confirmation block, including its table/settings work.
   No metadata/profile/Git/pager work after a declined/failed confirmation.

4. Construct status objects in selected inventory order. Ruby MachineStatus.new
   resolves a carried machine's carrier at this point, before local generation
   lookup or current metadata. Preserve missing-carrier failure here; do not
   defer it until the first query merely because 707 query currently resolves
   its carrier there. Add a small shared carrier lookup function if needed,
   with the existing error text, not another SSH adapter. A targetless ordinary
   machine is retained and fails only at its reached command route.

5. With a generation option, load each host's local list in inventory order
   and use R1 ResolveBuild(list, literalSelector). Decimal offsets/current/
   explicit names/rejected records remain exactly R1. In particular "none" is
   an explicit name; zero is local newest; missing offset yields no generation,
   never an R2 name-pattern fallback. No remote generation query, unified
   selection, date decoder, root/login callback, writer or current-link repair.

6. Collect resolved and missing hosts; if none resolved, return
   "No generation found" before printing a resolved table. Otherwise print
   "Resolved host generations:" and the cluster table, then its source blank
   line. Comparison has no interactive flag, so the source's interactive-only
   resolved-table prompt is not reached. If any hosts are missing, the existing
   non-forced confirmation prints its missing-host warning and "These hosts
   will be ignored."; yes suppresses that whole second block. Only after it
   succeeds remove missing-host statuses. A bad/rejected local record error is
   not downgraded to an ordinary missing generation.

7. The resolved table is not generationTable(UnifiedList). Reuse/extract a small
   core resolvedBuildTable over ordered host/*generation.Build pairs plus
   missing names. Columns are name,generation,kernel, then roles in first
   occurrence across resolved records' normalized metadata. Role labels
   uppercase; missing rows have generation="not found". Input-role collisions
   with base row keys retain source overwrites and duplicate columns.
   Format cells before sorting by name,generation as the original
   OutputFormatter does; reuse Table's column bytes. R1 enumeration/order and
   warning stderr/log sink stay unchanged.

8. Assign target metadata before constructing/entering the pager. Selected mode
   normalizes each chosen record's stored InputsInfo in selected order; its
   errors propagate (there is no per-host rescue in that branch).
   Current mode constructs one new Nix resolver outside the per-host rescue,
   even for zero hosts. Its constructor/settings failure propagates. For each
   host, evaluate then normalize inside the source StandardError-to-unknown
   boundary. Ordinary evaluation/decoding/normalization failures set that
   host's Target=nil and continue. Existing invocation cancellation is never
   swallowed as unknown or followed by another child.

No generation/root/profile writes occur in C. Empty current selection still
reaches the Nix constructor/settings boundary and enabled pager discovery; it
has no remote queries and never starts a system pager without a write.
Empty selected-generation selection raises No generation found before paging.
This differs from both status and generation ls; test it explicitly.

## Current metadata and deployed-query adapters

Do not forward comparison -j/--max-jobs or --cores into the metadata evaluator:
Ruby passes only show_trace when constructing its Nix owner. Keep their existing
CLI parse/log values, but use Settings.maxJobs, no explicit cores. A new resolver
has its own lazy settings and name/key cache; inventory's Nix instance does not
prepopulate it. The existing n.inputJSON returns raw successful stdout with the
owned settings/impure/trace/Nix fallback behavior. Reuse it, with the same CWD,
inherited environment and no added NIX_PATH, rather than evaluator.eval's
float64/map decode or a second Nix implementation.

Reuse inputs.MachineResolver's name/key algorithm by a narrow factored key
lookup/metadata method, keeping Resolve(machine,role) behavior for its existing
consumer. Alternatively use the equivalent already-accepted reader adapter if
it owns this exact operation at handoff. There must be one key-map algorithm:
first demand evaluates .#confctl.machineKeys, exact host membership wins, then
matching mapped key accepts the host string, else Unknown machine. The selected
key is interpolated after .#confctl.inputsInfo. with the source's current key
formatting; no quote/escape reform or reuse of a displayed FQDN as flake key.

Preserve successful key caching and failed-demand timing. A mapping evaluation/
JSON failure on host A does not poison later hosts into skipping their source
attempt. A successful map persists even if A's metadata fails. Do not eagerly
evaluate all host metadata in one Nix apply or parallel batch. Nix compatibility
retry remains only in the existing child-exit owner; malformed successful JSON
does not trigger retry. A named-generation comparison has no current-input eval.

Use the existing ordered DecodeJSONValue once from raw JSON when source member
order matters (role columns and shortRev/short_rev overwrite order). Preserve
its finite provider-admission limits; never construct a fake record or perform
an encode/map/decode roundtrip. Normalization is an InputsInfo semantic adapter,
not another parser/serializer. The 707 generationInputInfo helper already
consumes Object; reconcile it with the reader owner's accepted implementation
before factoring a common helper. Its str-based malformed-revision coercion
is not proof of Ruby slicing semantics. Do not silently expand that coercion
or globally change unrelated consumers in C.

InputsInfo rules to test against literal source: non-object outer value is
unknown; each string role value becomes rev plus its first eight characters;
object role values keep only input,url,rev,shortRev,lastModified, with short_rev
renamed at its encountered position. Missing/nil shortRev derives from a truthy
rev; explicit empty shortRev stays empty, false follows Ruby truthiness at the
later display fallback. Other role values become empty objects. Preserve raw
values until their source use; no recursive schema prevalidation. Fixed Nix/
normal generation/deployed metadata use string revisions/URLs or absent/null.
Finite malformed-type cases must follow reached normalization/display error
timing rather than panic or stringify into invented revisions. Numeric-token
preservation alone is not Ruby numeric equality or arbitrary malformed-metadata
parity; route any actual unsupported reached case with its exact value and
source expression before claiming that case.

Inside the page block, iterate surviving statuses sequentially. Query precisely
toplevel=false,generations=false,inputs=true through the existing status/SSH
owner: logical host/profile retained, connection through carrier if carried.
Never call generationStatuses (parallel/profile work), never prefetch the next
host, and never query current-system realpath or remote profile enumeration.
The query order is cat /proc/uptime, then input metadata only if uptime succeeds.
An ordinary failed uptime child leaves uptime nil: print "<host> is offline"
with one LF and continue (no added blank line). Infrastructure/cancellation
remains distinct through the existing Process owner.

Ordinary host: cat /etc/confctl/inputs-info.json. Carried host: first cat
<profile>/machine.json; parse it and use truthy "inputs-info"; on ordinary read/
JSON failure or false/nil/missing field, read <profile>/etc/confctl/inputs-info.json.
A truthy empty object/string suppresses this fallback just as Ruby does.
Missing/failed input reads and the source InputsInfo parse errors leave unknown
metadata while retaining uptime. The existing query owner must distinguish
those rescued cases from other reached type/infrastructure errors.
Do not broadly swallow all errors, insert remote retries or add deadlines.
Use ordinary existing SSHArgs/environment and logging. Carrier lookup timing
is the earlier construction step, not a second inventory evaluation.

## Exact comparison rendering and Git effects

Compute sorted unique union of target/deployed roles first. If that union is
empty print "<host>: no inputs info\n\n" regardless of role-pattern. Otherwise
apply existing Match to the role-pattern, including explicit empty pattern.
If no roles match, print nothing for that host. Preserve selected host order;
only roles sort.

A missing role or nil rev is unknown. Equal revisions are same regardless of
URL, input name or lastModified differences. Do not compare entire metadata
objects or shortened revisions. Ordinary string equality and false/nil
distinctions must not become unchecked Go interface equality on uncomparable
values. Reuse the accepted semantic adapter for admitted malformed values.

| Reached state | diff | changelog |
| --- | --- | --- |
| unknown | "<host> @ <role> in unknown state\n" | same line; track any_unknown |
| changed | "<host> @ <role>[ (<url>)]: <from> -> <to>\n" | "<host> @ <role>:\n", then log/unavailable/error and one blank line |
| all matched roles same | "<host>: no changes\n" | "<host>: no changes\n\n" |
| end of nonempty diff entries | one blank line | only an additional blank when unknown exists and none changed |

For diff, from is deployed shortRev or rev slice or "unknown"; to is target.
Downgrade swaps from/to only. URL uses Ruby target-url OR deployed-url; empty
string is truthy (so displays "role ()"), false falls through. Diff never
constructs a mirror or executes git diff/log. For changelog, use full deployed
and target revisions, reversed for downgrade; URL preference does not reverse.
If URL or either rev is nil, emit "(changelog unavailable)". Do not redefine
empty URL/rev as missing: those reach the original Git/error path.

For each changed role in changelog, emit its header before reaching Git, then
construct a fresh Mirror and call Setup even when an earlier role used the same
URL. Reuse existing inputMirrorCache: XDG_CACHE_HOME present empty is distinct
from absent; fallback HOME and cache join remain the Stage3 owner. Cache path is
git-mirrors/SHA256(exact URL bytes), not a normalized/display URL.
Setup's stat→mkdir+clone or existing-path fetch effects remain; failed clone can
leave the directory, and a later role may consequently take the fetch path.
No new cache cleanup, transaction, origin rewriting or same-URL memoization.

Exact existing setup argv: git clone --quiet --mirror URL PATH, or
git -C PATH fetch --no-show-forced-updates --quiet. C LogWithOptions argv:
git -C PATH log --no-decorate --left-right --cherry-mark, then
--oneline unless verbose, then -p if patch, then --max-count=50 only when neither
verbose nor patch, then one OLD..NEW argument. CWD stays Engine.Root. Preserve
Git captured streams and its existing logged command/error adapter; neither
the pager shell policy nor shell escaping is applied to metadata-derived Git
argv. No new argument terminator changes are selected.

The source rescue surrounds inputs_git_log AND io.puts(log), not the role
header or trailing blank. Normal per-role Git/setup errors print e.message and
continue; do not fail the whole command for an ordinary missing repository/ref.
The original also catches StandardError from that write: if it is PagerClosed,
it attempts to print that exception's message, and a further closed write
escapes to the outer Page rescue. Model this exact reached retry in a finite
fake sink, including a one-shot write failure, rather than moving all pager
errors outside the rescue. Context cancellation remains a core error and stops
work, even though ordinary Git errors are printable. No error is a request to
retry a Git command.

All body output passes through the same pager Sink; do not accumulate the
entire comparison first. A closed sink prevents later role/Git/host work at the
point the source leaves the block. Previously prepared target metadata and
previously completed queries/mirror effects remain. Normal successful page
close (including a pager's completed nonzero result) completes the command and
normal success-log cleanup; a command-level error retains the normal log.

## Private pager API and exact discovery

A sufficient package-private implementation surface within internal/ui is:

~~~go
type PagerSink interface {
    Puts(string) error
}
type PagerPipe interface {
    Write([]byte) (int, error)
    Close() error // core maps completed child status separately from errors
}
type PagerOptions struct {
    Enabled bool
    Output io.Writer
    OutputTTY func() bool
}
type PagerOps struct {
    Env func(string) (string, bool)
    Exists func(string) bool
    GitConfig func(context.Context) (string, error)
    Probe func(context.Context, string) (clean bool, err error)
    Start func(context.Context, string) (PagerPipe, error)
    Basic func(context.Context, io.Writer) (PagerSinkCloser, error)
}
type PagerSinkCloser interface {
    PagerSink
    Close() error
}
func Page(context.Context, PagerOptions, PagerOps,
          func(PagerSink) error) error
~~~

Names can follow repository style, but keep this ownership: ui owns selection/
lazy writes and Page cleanup; core owns actual children and original streams.
Null/System Puts write the same string with a final LF only when one is not
already present, including ""→LF. Basic receives the original string and uses
its own source line loop below: in particular an empty string has no lines
and does not automatically produce that blank LF. No line scanner token limit,
formatter or extra flush per host. System write maps EPIPE to a private ErrPagerClosed with the source
"The pager process (\`<command>\`) was closed" message; other write failures
propagate. Check short writes and preserve partial output in tests.

Disabled Page uses NullPager without Env/discovery/probe/start/Basic calls.
NullPager checks output TTY when writing. It forwards puts to TTY output and
silently discards comparison body otherwise, while still allowing all queries/
Git effects to occur. CONFCTL_TTY=0 or blank PAGER with stdout still TTY disables
system paging but does not suppress output. stderr not TTY similarly disables
paging without necessarily suppressing stdout. This deliberately retains
Stage4's accepted source behavior; do not "fix" pipes in this unit.

Enabled discovery reproduces tty-pager0.14.0:

- Form the whole candidate list before choosing:
  GIT_PAGER, PAGER, git_pager, less -r, more -r, most, pg, cat, pager.
  The git_pager expression is eager even if the first candidate will win.
  Only if source command_exist?("git") is true, run
  git config --get-all core.pager. Capture stdout, inherit stderr and original
  stdin, ignore an ordinary nonzero exit as backticks do. Do not convert this
  into an Engine.Process log event; the Ruby dependency does not use Logger.
- Remove nil, Ruby-strip each string, remove empty strings and stable-dedupe.
  For each candidate, existence-test its FIRST whitespace word, not a parsed
  shell executable. Absolute words test that path and PATHEXT suffixes; relative
  words iterate source PATH components then suffixes. Existence is not
  executable permission. A directory/nonexecutable file can win and fail later.
  Empty/trailing PATH components use Ruby split/File.join behavior, not
  exec.LookPath's different security/admission policy.
- The class selection calls discovery once. If it finds a command, SystemPager
  construction calls discovery again, including a second git-config call.
  Use the second winner; if it is now absent, raise the source lack-of-pager
  error, not Basic fallback. If the first discovery has no command, construct
  BasicPager immediately; do not rerun discovery or silently disable paging.
- Discovery occurs after all target metadata but before the first remote query,
  even with zero hosts. SystemPager construction does not launch/probe its
  command. On the first Puts only, run the selected command once as a probe
  with immediate EOF and captured separate stdout/stderr. Success means exit0
  AND exactly empty stderr; stdout is ignored. Nonzero, signaled completion or
  any stderr (including whitespace) chooses the first whitespace word of the
  selected command as the live command, with no second probe.
- Probe ENOENT follows Ruby's false/fallback path; other spawn errors propagate.
  A failed probe is not selection of another candidate. The final live command
  may still fail. Keep its original command string in closed-pager diagnostics.
  No timeout, retry, LESS/GIT_PAGER rewrite, shellHook change or temp output file.

Close is always reached for an acquired pager. No write means no probe/child
and a successful no-op close. System close closes its write end, waits/reaps
its own child, and makes repeated close harmless. Ordinary completed exit code
or signal status is recorded by the adapter but ignored by Page, matching the
source's ignored close return. Source PagerIO rescues ECHILD/EPIPE at close;
this does not authorize ignoring an unowned/missing Go wait. There is exactly
one exit-consuming Wait, no synthetic Process.waitpid2 retry. Unexpected
start/wait/close/terminal-restore failures are errors, not successful early quit.
An actual write EPIPE is swallowed by Page after Close, stopping the body.
If Close itself fails, its error has ensure precedence over an ordinary body
error; invocation cancellation retains the established core priority.
Retain prior error/partial trace in test observations without inventing a new
public combined-error protocol.

## Narrow native process seam and material command-string choice

Current Process has a deliberately open pipe for nil stdin and separately
captured outputs; inherited Git owns different foreground/relay machinery.
Neither is a pager pipe. Do not alter their defaults or pass user pager text
through SSHArgs/ShellJoin. B1-P's tagged captured-stream seam is independent.

Extract only the raw inherited-child mechanism currently in runInheritedSSH:
same caller process group, actual fd inheritance, context cancellation with
direct owned-child TERM then two-second KILL, cancellation escalation joined,
one Wait, and conditional saved-termios restore while the caller still owns
the foreground. Keep sshStatus in the SSH wrapper so pager completed nonzero/
signal statuses can remain results. Add a start acknowledgement for a private
pager pipe and share this owner between its two real consumers. No exported
Process interface, second signal relay, new session, caller-group kill,
terminal seize, universal supervisor or new deadline.

Suggested internal shape: runInheritedChild takes context/root/argv, stdin
*os.File, stdout/stderr io.Writer, and an optional onStarted(error) callback.
The inherited callers pass the original *os.File values as those writers;
only Git-config discovery passes a stdout buffer. It invokes
that callback exactly once on startup success or failure and returns raw
Result plus infrastructure/cancellation/restore error. runInheritedSSH calls
it without callback and retains its original status mapping.
startPagerPipe creates its own os.Pipe, starts one goroutine in this owner,
waits for acknowledgement before returning the writer, and retains one done/
result channel for Close. The owner closes only its own pipe ends. It never
closes caller stdout/stderr/stdin. Close shuts input, joins the owner and maps
only actual ordinary completion to success. EPIPE on its own close is the
documented benign case, not a rule for arbitrary IO errors.
On surrounding context cancellation no later host begins; outstanding owned
child cancellation/wait completes before return. Child-only cancellation does
not prove that shell grandchildren exited; do not claim tree termination.

Git-config discovery uses the same narrowly owned descriptor mode with stdout
capture, inherited stderr and original fd0; ordinary completed status is
ignored. Its immediate stdout capture is an internal output destination,
not a public process mode. The probe uses explicit non-nil empty stdin and
captured streams, and can reuse the existing captured owner with command-level
logging disabled. It must not use nil Process stdin, which would keep it open.
UI selection tests replace both with callbacks; no real Git/pager is needed.

**Lead disposition requested before production binding:** tty-pager passes one
String to Open3.capture3 and IO.popen; that interface permits shell command
syntax and Ruby can directly exec simple commands. Existing Go owners accept
literal argv. Recommend one declared runtime shell route, fixed by the package,
with [runtimeShell, "-c", command] for pager probe/live command only. Preserve
the complete selected/fallback command string, never append machine/revision
data or quote it into an altered command. Use the same source existence
preselection. This retains configured pipes/quotes/redirections and avoids a
new shell parser, but is an intentional simple-command process/error difference:
an extra shell may exist; exec failure may become child127 rather than a
Start error; signals and argv0 can differ. Finite simple/quoted/pipeline/
nonexecutable/missing-after-discovery cases must record actual differences.
No silent equivalence or automatic approval is claimed here.

Bind this shell from the existing evaluated pkgs.runtimeShell in the eventual
owning Go package. A small package-supplied private build variable in core
is sufficient; an unbound source build returns a clear reached pager-adapter
error instead of guessing /bin/sh or $SHELL. Tests inject a fake dispatcher.
The opt-in package at observed707 is experiments/confctl-go/package.nix; it
already references pkgs.bash for the commit relay but does not bind a pager
shell. Lead assigns that narrow later composition change after the real
package owner handoff. Do not edit normal nix/package.nix or switch default
tools in C. No new pin, compiler, dependency, vendorHash fallback or provider
acquisition is implied.

If lead instead selects exact Ruby direct-versus-shell dispatch, that finite
dispatch rule/source must be supplied before production C-PROCESS binding.
Private comparison/UI callbacks and literal Git option work do not depend on
that decision. Native terminal validation below remains necessary for either
choice; this document never certifies current I2/TTY/signal boundaries.

## BasicPager fallback: retain the source, bound the native gap

C-P includes the exact source cursor/leftover algorithm against injected
dimensions, wrap and read-character functions. Do not remove fallback because
cat normally exists, turn it into unpaged output, or reuse Table's rune width
as if it were Strings.wrap. This keeps the startable private unit finite.
The later real Basic adapter is part of C's completion, not a fake pass.

Source basic.rb computes height then width separately through TTY::Screen;
prompt height is wrapped DEFAULT_PROMPT(100).lines.count, subtracted without
a positive-height clamp. Default prompt is exactly:
"\n--- Page -%<page>s- Press enter/return to continue (or q to quit) ---".
Page starts at1. For each text.lines item, prepend stored leftover, wrap only
that line, fill until lines_left==0 (not <=0), retain the rest, write the chunk
through the requested puts/write method, then write wrapped prompt via puts.
Read one character; chomp and /q/i quits, any other character continues.
Do not replace this with line input accepting only Return. Empty Puts strings
have no text.lines items, so source Basic does not print the Null/System blank
line automatically; retain this variant-specific quirk. Source getch is
used when input responds to it, otherwise getc; EOF failure is not a quit.
Advance page once; debit leftover count as the source does, and output
remaining_content at the end without an invented clearing/reflow loop.
Close resets cursor and leftover. Reproduce finite odd-height/long-leftover/
empty-text cases as source cases, not an improved pagination algorithm.

The exact Strings.wrap owner uses printability, grapheme boundaries,
unicode-display_width and ANSI preservation/reset insertion. Source width0
returns input unchanged; short text may bypass wrapping. A Unicode-rune count
is insufficient for combining marks, wide characters or escapes. Do not add
a general terminal library or substitute new Unicode tables without a concrete
comparison and lead disposition. The private cursor tests inject literal
source-backed wrapping examples; separately nominated wrap cases cover ASCII
word/long-word/CRLF/newlines, SGR, combining marks and a wide character.
Native wrap fidelity outside those selected cases is not established by this
design. Lead must assign the bounded exact-source wrap/native completion
before C-U, or explicitly disposition an intentional fallback change.

Read ordinary tty-screen0.8.2 owner shows Linux-relevant size order: ioctl on
standard streams; IO-console winsize; optional Readline size; tput lines then
cols; stty size; COLUMNS with LINES-or-ROWS; ANSICON; default [27,80].
Only positive columns admit a result; rows are not clamped positive.
The source rescue/short-circuit within ioctl can skip later fds after an error.
Native availability/configuration of IO-console/Readline branches is not
established here. Do not claim ioctl→env is identical or launch a backend
census. Core's private dimensions/getch adapter tests can script this sequence;
ordinary valid-winsize PTYs and the finite no-winsize branch checks must settle
actual supported behavior before public fallback is called complete.
No screen command, getch, terminal probe or provider execution occurs now.

## Finite acceptance plan, without executing it

Every test records stdout/stderr separately, ordered callback/argv/CWD/env/
stdin/result events and relevant disposable tree state. Preserve historical
Expected, fixtures, normalizers and captures. Add new family files; derive
expected text from the Ruby owners above, never from Go output. Mark pure/
scripted, explicit original adapter, native child, packaged and reviewed
evidence separately.

| Set | Required finite cases and assertions |
| --- | --- |
| C1 selection/confirmation | Managed/unmanaged/carried/targetless; exact-name/key/pattern and filters; zero hosts with/without generation; yes, n, y, blank-repeat, EOF; extra args retained. No post-refusal effects. |
| C2 local selection/table | Current/zero/positive/negative/huge/explicit/empty/none; rejected numeric ambiguity; named valid with bad current; all missing and partial missing with yes/no; ordered role columns/collisions and missing rows. Disposable old/current format records: complete files/links/bytes/modes before=after, no roots callback. |
| C3 current metadata | Nix construction outside rescue even empty; per-host settings/key-map/metadata failure traces; successful cache retained, failed first map attempted later; literal key aliases; ignored CLI max/cores, trace/settings options, failed child versus bad JSON. No batching or float64/map roundtrip. |
| C4 query/metadata | Uptime ordinary failure vs infrastructure; ordinary inputs missing/bad/empty; carried embedded truthy/false/nil/empty and malformed machine.json fallback; missing carrier before target metadata; no toplevel/profile/timezone child. Two hosts prove strict serial order. |
| C5 renderer | Empty union vs filter miss vs all same; unknown-only; changed+unknown blank-line rules; same rev/different URL; target empty URL; absent shortRev vs explicit empty/false; full-rev equality despite equal short strings; downgrade; diff asserts zero Git calls. Alias order and reached malformed values are explicit fixtures. |
| C6 Git | Four verbose/patch combinations and downgrade; literal range/URL/cache; two roles same URL still Setup twice; clone residue→later fetch; stat/mkdir/fetch/log failures printed in place and next role continues; cancellation stops; legacy inputs Log argv unchanged. Fake children/private cache only. |
| P1 outer/Null | stdout/stderr TTY combinations, CONFCTL_TTY=0, absent/blank/nonblank PAGER, GIT_PAGER-only; disabled no discovery; redirected body discarded but queries/Git still occur; outside-pager headers unchanged. |
| P2 discovery | Exact list/order/dedupe/Ruby strip/first word; eager Git query twice with System, once with Basic; git-config nonzero stdout and inherited stderr; PATH/PATHEXT/existence edge, first/second discovery change, nonexecutable winner. No write gives zero probes/children. |
| P3 probe/live | EOF distinct from open input; exit0 empty stderr; exit0 with whitespace stderr; nonzero/signal; ENOENT vs other spawn error; only-first-word fallback/no re-probe; exact command string and no env rewrite. |
| P4 close/error | Normal/status-nonzero/signal child close; repeated/no-start close; write EPIPE, short write, other write error, close error; close always once per resource; cancellation distinct from early quit; no later remote host after closure. Script changelog's rescued write/message-write boundary separately. |
| P5 Basic cursor | Exact prompts/pages, source width0/height0/negative/leftover quirks, one key q/Q/other/EOF, reset; scripted wrapped chunks including line endings/SGR/Unicode cases. No actual terminal needed. |
| P6 sole-owner regression | Start ack failure/success once, pipe-end ownership, exactly one Wait, normal status vs start/wait/cancel/restore error, joined escalation; current interactive SSH, captured Process/test-connection/B1-P and inherited Git signatures/behavior stay unchanged. |

Quick source checks after implementation: focused Go tests/vet for internal/ui,
internal/git, internal/core and affected internal/inputs, using declared tools;
gofmt of changed Go files and retained registry/help/log/SSH/process regressions.
Meaningful assertion is exact trace and expected bytes, not merely no error.
Tests using external children belong to a separately selected disposable tier;
the design itself runs none. Whole module/race or uncertain-duration checks
use the normal fresh verification watcher after committed affected review.
Review C-PROCESS's extraction and both real consumers together; routine design
release does not itself request substantive application review.

Optional finite original-adapter tier: invoke immutable original comparison
methods with explicit fake inventory/status/Nix/local lists/Git mirror and
recording pager, plus actual nominated tty-pager classes with fake IO/process
boundaries. Supply fixed invocation options/streams and exact source identities.
Distinguish injected adapter observations from untouched packaged CLI.
For scripted comparisons no Ruby invocation is needed until lead selects it.
Do not change any old oracle to incorporate C results.

Later native/pager gates, separately selected and disposable:

- Original/new pipe and PTY transcripts for Null behavior, outside headers,
  enabled System discovery/probe/live output, empty body, small/large writes and
  pager early close. Ruby IO buffering may affect when EPIPE becomes observable;
  compare actual next-host effects, not a normalized signal label.
- Local fake pager executables only: successful consume, stderr-only probe,
  nonzero probe, close-before-write, nonzero close, no executable,
  quoted command and pipeline for whichever dispatch policy lead selects.
  Explicitly private PATH/HOME/XDG_CACHE_HOME/config and no real user git config.
- Existing native process owner tests for fd identity, controlling TTY,
  foreground/background, stop/continue, cancellation and terminal restoration.
  Never signal unrelated jobs or infer grandchild termination. I2 is neither
  accessed nor declared solved by these C tests.
- Basic fallback with private PATH omitting every candidate; controlled PTY
  size, literal key input and Unicode/ANSI examples; finite no-valid-winsize
  branch/provider results if that context is supported. Failed or unobserved
  cells remain named, not silently skipped into a readiness claim.
- A small local Git mirror fixture with two commits/two refs and no network;
  exact changelog range/options and current/selected metadata via fake Nix/SSH.
  Later actual declared Nix configuration evaluation/package smoke is separate
  from this family trace and does not require building a machine system.
- Go/Ruby mixed records and installed opt-in package with Ruby absent from the
  ordinary Go comparison path. Record actual package revision/shell/Git/pager
  identities. Native shell/pager coverage is not proved by synthetic fixtures.

All disposable tests bind root/cache/environment explicitly. A fake Nix binary
does not protect normal absolute GC roots; C must never call root/writer/GC
operations at all. No production target, public network, runtime benchmarks,
provider acquisition, package realization or terminal operation is selected
by this brief.

## Compatibility, recovery and owning prose

No generation schema, profile, helper protocol, public SDK or Nix output changes.
Old Ruby-created records remain read through R1 and never rewritten by C.
Selected current means local record current; default comparison means current
configuration metadata, not current generation or default status's build.
Keep R1 failures and excluded-record warnings visible; no migration/repair.
Software rollback can read the same records. C can create/update a shared Git
mirror cache and command log; it cannot undo an earlier clone/fetch when a later
role fails or pager quits. Retain the original cache owner rather than deleting
it on errors. Queries may already have happened before closure; do not describe
early quit as canceling past remote work.

After actual integration, update docs/flake-inputs.md with comparison roles,
default-versus-selected/none behavior, downgrade, diff versus changelog, missing
metadata and the source pager/pipe quirks. Update the existing experimental
README/compatibility command matrix with actual availability and finite limits,
and generated help/man through the existing registry/docgen owner only.
Document any accepted shell-dispatch/fallback difference with its concrete
operator effect. Do not claim native equality or full29 readiness from C.
Main lead performs the user-facing writing pass. Normal package/default switch,
fleet cutover, merge and session closure are not part of C.

## Exact source basis and remaining handoff

All confctl reads used canonical repos/confctl.git immutable objects; no member
WIP was entered. Main Ruby owners at observed707: cli/cluster.rb207–295,
1159–1251 and1385–1545; cli/command.rb; cli/app.rb; cli/output_formatter.rb;
inputs_info.rb; machine_status.rb; machine.rb/machine_control.rb;
nix.rb19–25,82–84,324 onward; nix/args.rb; git_repo_mirror.rb;
system_command.rb; logger.rb; ui.rb. Current Go owners: Engine/Process,
generation/status, CLI/registry/builtins, inputs.MachineResolver,
internal/git.Mirror, log/model and inherited SSH/child cancellation.
README/docs/flake-inputs.md and the actual experimental package were read.
Names nix/go-package.nix and lib/confctl/output_formatter.rb were absent at
707; the actual owners are experiments/confctl-go/package.nix and
lib/confctl/cli/output_formatter.rb, respectively. No replacement source was
acquired and those absent-path reads are not runtime failures.

Ordinary dependency root explicitly nominated by Stage4:
 /nix/store/z126jpcgqyvl5fmcddksr1aczyll0f27-confctl-deps/lib/ruby/gems/3.4.0/gems/
Complete source reads, regular0444:

| Relative source | Bytes | SHA256 |
| --- | ---: | --- |
| tty-pager-0.14.0/lib/tty/pager.rb | 2911 | fbc39323e98a3f460ee531a4d4c9cc38c0d02258799a6442223251fb4e6d44a7 |
| tty-pager-0.14.0/lib/tty/pager/null.rb | 611 | 481f9804e88dd8788efb227e70bb6bb89be42b37a703c8c190a095c1b5475e0b |
| tty-pager-0.14.0/lib/tty/pager/system.rb | 6857 | 99a1deb7f4202aec0bbc62fcdff43f717d701111ec5597558005e532b0d0afc1 |
| tty-pager-0.14.0/lib/tty/pager/abstract.rb | 3271 | e01c15e313c9636042e6cc0e18dd0ccef64f4dc901937f158100edfc25e23b49 |
| tty-pager-0.14.0/lib/tty/pager/basic.rb | 5183 | b8d0eb70266769fe868dbda0b8be47152c8a65dd105d88bcd0d705c04e3f7597 |
| strings-0.2.1/lib/strings/wrap.rb | 4984 | 26d37b82eeebf31805971c7e0ec359a02db1e7a56159159729908d16dccdb329 |
| tty-screen-0.8.2/lib/tty/screen.rb | 12338 | d02841f63c0ab2653b726e1ee607ea7b497c3e3405f2ba4fdba0ad840c083fbb |

These establish source behavior, not package/native observations or all
underlying Ruby/core/Unicode-provider branches. No held I2/I3/source roots,
handle79393, acquisition or program probes were used.

Next assignment is C-P plus C-G, and C-A scripted composition for the exclusive
core owner after lead's actual reader handoff. The remaining concrete gaps are
the small key-resolver/normalization and cluster-table handoff, the inherited
pager pipe/start acknowledgement, lead's command-string dispatch disposition,
and the named native Basic/wrap/terminal checks. Public C follows their coherent
committed review/verification; public B1 follows C. Private B1/other families
continue independently. This is a startable bounded source unit with explicit
later gates, not a project feasibility hold.

Session/current returned native0 with the exact bound slug and both DEV_SESSION
values absent; live retained architect0 stayed ready Astra/xhigh/design/
workspace_write. Full unchanged guidance/skill/control bytes were checked;
the accepted D-P design is also protected. The sole authorized tracking
insertion is this absent file, created exclusively without following a link,
mode0644, with full-byte readback and exact release hash reported to lead.
Other current/held designs, state/plan/portal, application/tests/Expected/
fixtures/captures remain untouched. No tracking commit, artifact registration,
roster/settings/lifecycle or source execution is performed. Session stays open.

Stable portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
