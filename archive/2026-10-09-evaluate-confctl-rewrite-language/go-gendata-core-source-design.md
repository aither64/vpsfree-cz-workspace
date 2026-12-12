# Private gen-data core composition source design

This brief selects a four-new-file private source unit, in two ordinary commits,
for later assignment to imp2. It composes the reviewed HaveAPI provider, G1
Generator and corrected shared formatter. It enables no command. All three
public gen-data leaves remain unavailable until the separate prompt, warning,
provider, native, package and exclusive public-adapter gates below close.

Lead accepted the two-file provider-binding prerequisite, actual disposable G1
files with owner-level write/close fault tests, and borrowing the released Prompt
and void warning sink without duplicate prompting, stripping or eager context
checks. Those dispositions are incorporated here. No application source, tests,
provider, native operation or implementation assignment is performed by this
document. Imp3 retains exclusive existing Engine/CLI/registry/Process/log
ownership. This planning insertion changes no existing tracking or source file.

## Inputs and source boundary

The source base is immutable confctl
65e964ae0fb55a2c12cffeba5b65ad201fd15686, tree
1d5d9d1a6b862b5b1312de0118c97b6c95ca72bd, sole parent
1bf325466713bfcc8614ba900339c31fb711625a. Read it through canonical
repos/confctl.git; no active main, provider, C-A, trust or live-view worktree
is an input. At this base all four nominated new paths below are absent.
The branch contains G1, the corrected shared formatter and reviewed/fixed G2P.
Its inherited Engine/CLI source is observed context for the later handoff,
not proof that any current exclusive main work has been accepted.

Applicable contracts are the complete G1/G2 section of
[go-completion-design.md](go-completion-design.md), the
[G1 brief](stage3-g1-design.md), and the scope, gen-data and verification
sections of [Stage 3](stage3-design.md#gen-data-reusable-projection-separate-authversion-gates).
Current accepted G2 decisions and released source supersede Stage 3's earlier
optional generated-client suggestion and unsettled transport/expiry discussion.
The corrected formatter is reused as released; do not revive the older scalar
encoder or treat the old narrow DTOs as all-input proof.

Read [G2P review](go-gendata-g2p-review.md),
[F1 direct acceptance](evidence/go-gendata-g2p-f1-direct-acceptance-v1.json) and
[loopback acceptance](evidence/go-gendata-g2p-loopback-acceptance-v1.json)
together. Review found the concrete Ruby nested/intersection character-class
mismatch; 65e964a rejects that syntax before auth dispatch. The later loopback
receipt establishes only the two named existing TLS/redirect/total-body-budget
tests, native exit 0, 18.229718383401632 seconds. It does not establish proxy,
real API/original protocol, native prompt, public CLI, package or mixed-version
acceptance. The old review head and listener-refusal/failure packets remain
historical. No new check or reviewer rerun is selected here.

Whole-file identities relevant to the new seam, all at 65e964a:

| Owner | Bytes | SHA256 |
| --- | ---: | --- |
| lib/confctl/cli/gen_data.rb | 2624 | 6839adcd3aaeab7174a0d5fd59576546a5a7a8ace9612b797e9aaff320d8c087 |
| lib/confctl/cli/command.rb | 5264 | 3dea0727a68ee472cf170a00c4ba368121eb99351d6c5e76366b7d341f02f5d0 |
| lib/confctl/machine_list.rb | 2324 | 25c6eb0f47ede17ee0dd6b0c326d77b21db0375b0f9595a0a7aeca9e852b779e |
| internal/gendata/vpsadmin.go | 20105 | 0501a146de5ae595ecdba59213118fb45cf4964daec1cc4ebbf98adc7d294447 |
| internal/gendata/auth.go | 22050 | 25e8352d6baf20fb18c58ee52bf9cb380133297e614c17fe66c543a614236caf |
| internal/gendata/description.go | 5654 | cd8f36617653e157afe5059aed84e15174893da5d2475a2441bef04a4efcc2cb |
| internal/gendata/generate.go | 9548 | 877a9cf1c3daed77c553b80cd627e4c95de335f8da90cc73bd0e6b7d6afc3195 |
| internal/gendata/files.go | 3069 | 0948cf1c23e7439c60b6117d953fb81902a5f7fee93200d7fd9dd16ac363ccba |
| internal/gendata/files_test.go | 13461 | ee3d9d637c5839790f3482d27eb882af71933f4eb8baccbb4ef6dd0cabc101d9 |
| internal/core/extension.go | 14806 | fa92a1abe51e35a2828f2509c651a5113c3aab745c2c1592112af2c642db0c2e |
| internal/core/engine.go | 6504 | 244026dd601f6f26b80a7617a63300644bea0ca0b59f4529f91139ed11b9cf7b |
| internal/core/model.go | 12244 | 4bdf343248ef902716aadd3e143155ace0d4eab3a0e033da4d469cf0d3204f01 |
| internal/core/cli.go | 8501 | 9c435f9f0d53377c3a3034b6e0dd42b11a99a7249df3084b2fd238a3806f4fcc |
| internal/cli/builtins.go | 14683 | ade85699196affca82ecb1e9d28f0832f50b408b1cf927ad6509d8b0cd8317b0 |

Other inspected original owners are cli/app.rb, machine.rb, nix.rb, settings.rb,
conf_dir.rb and logger.rb. GenData's immutable bytes match the original source
identity nominated by G1. App declares no local options or positional arguments
on these leaves. Command.run opens/logs the command before constructing/running
it; GenData itself owns no confirmation or log writer. MachineList.new is
unfiltered and extracts through Nix.new; Settings obtains its default maxJobs
through Nix.stateless. ConfDir.path is a cached physical current directory.

The ordinary, already nominated gem root is
/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/.
Source-only reads of HaveAPI 0.29.8 Communicator and HighLine 3.1.2 question,
asker, terminal, IOConsole, statement and template-renderer owners establish the
later prompt/warning gaps below. No acquisition or Ruby execution occurred.
Do not substitute currently available gem versions or infer an installed
runtime selection from these static reads.

## Two commits and exact file ownership

| Capability | New files, and nothing else | Dependency |
| --- | --- | --- |
| G2C-P: invocation-local provider bindings | internal/gendata/bindings.go; internal/gendata/bindings_test.go | Exact 65e964a |
| G2C-C: private core composition | internal/core/gendata.go; internal/core/gendata_test.go | The ordinary coherent G2C-P commit, with its exact head recorded |

G2C-P must be committed before G2C-C, with separate narrow diff, source/check,
hook and history receipts. Review both capabilities together after intended
commits and quick checks. This split is not permission to change frozen files:
all existing base files, including provider, G1, formatter, Engine and CLI,
remain byte/mode exact through both commits. Lead later selects the isolated
implementer/root and records those identities; this brief neither sets up a
worktree nor modifies registration.

No helper extraction, new shared process runner, HTTP/auth implementation,
regular-expression engine, ordered JSON parser, Nix serializer, filesystem
interface, SDK service, command registry abstraction or dependency is needed.
No prompt renderer/native input source is authored in this first unit.
No cmd, package, shell, CI, generated documentation or public availability
change belongs in either commit.

## G2C-P provider binding API

Add exactly this constructor to package gendata:

~~~go
func NewVPSAdminWithBindings(
    prompt Prompt,
    warn func(string),
    do func(*http.Request) (*http.Response, error),
    now func() time.Time,
) (*VPSAdmin, error)
~~~

Validate do == nil first, then now == nil, before calling NewVPSAdmin. Return
nil provider and a fixed non-secret binding error for the missing argument;
when both are nil the do error wins. Suggested stable private diagnostics are
"vpsAdmin HTTP binding is unavailable" and
"vpsAdmin clock binding is unavailable". Do not validate prompt/warn here:
nil prompt retains the actual reached AuthenticationError, and nil warn retains
the released optional-sink behavior.

Otherwise call the unchanged NewVPSAdmin(prompt, warn), replace only its doer
with a small private function-to-Do adapter and its now with the supplied
function, and return it. Use an unambiguous private name such as
boundVPSAdminDoer; the existing same-package tests already define doerFunc.
No endpoint, origin, budget, proxy, insecure-TLS or credential option is added.
productionAPI remains https://api.vpsfree.cz and requestBudget remains 60s.
The ordinary constructor and transport bytes remain exact. Reusing that
constructor creates its ordinary transport object before replacement; it does
not invoke that transport, a proxy function, either prompt, warning, Do or Now.

This is an internal-package composition API. It enables a core test to use the
real provider with a finite recording Do callback at the fixed production URL
without opening a connection. A test callback must consume only its declared
script; it must never delegate unknown requests to DefaultClient/Transport.
Production binding later continues to use the ordinary constructor explicitly.
No caller may treat this API as a new user endpoint setting.

All callbacks are borrowed for the invocation. The constructor takes no
ownership of a caller's client, logger or streams and adds no Close contract.
The provider still closes each reached response body according to its existing
implementation. Its token, credentials, resource/auth description caches and
deferred associations remain per instance. No global mutation, shared provider
cache, timer-driven renewal or background worker is introduced.

Meaningful G2C-P tests are in package gendata so they can inspect the existing
private fixed origin/budget/state without another export. Prove nil rejection
and order, no callbacks during construction, actual Authenticate followed by a
real provider resource method through the supplied Do, reached Now behavior,
fresh state per constructor and unchanged ordinary NewVPSAdmin policy. Do not
merely test that a replacement function pointer was stored.

## G2C-C core API and deterministic control flow

Use unexported finite types in the new core file. Names and signatures:

~~~go
type genDataLeaf uint8

const (
    genDataContainers genDataLeaf = iota + 1
    genDataNetwork
    genDataAll
)

type genDataBindings struct {
    NewClient func(gendata.Prompt, func(string)) (*gendata.VPSAdmin, error)
    Prompt    gendata.Prompt
    Warn      func(string)
    Machines  func(context.Context) ([]Machine, error)
    Literal   func(any) (string, error)
}

func runGenData(
    ctx context.Context,
    root string,
    leaf genDataLeaf,
    bindings genDataBindings,
) error
~~~

This is a private sequential helper, not an Engine method or public dispatcher.
A non-nil context and an invocation-owned configuration root are caller
preconditions. The helper does not read cwd/environment, resolve symlinks,
check flake.nix, create parents, open a log, inspect stdin or mutate Engine.
Root is passed unchanged to the released Generator. Later production passes
the existing physical Engine.Root and Engine.Context, not a second root owner.

The complete control flow is:

1. Reject an unknown leaf with a fixed internal error before callbacks. This
   rejects an invalid internal call, not an added user CLI grammar.
2. Require NewClient at the reached construction point. No implicit production
   fallback exists for a missing factory. Call it once with the exact supplied
   Prompt and Warn. Return its error unchanged. A nil provider with nil error
   is a fixed binding failure, not success. Do not invoke another factory.
3. Call this actual provider's Authenticate(ctx) exactly once. Return its error
   unchanged. Core does not obtain username/password separately, strip answers,
   inspect tokens, call EnsureToken itself, preflight descriptors or retry.
4. Only for containers/all, require Machines and call it once with the same
   context after successful authentication. Return its error unchanged.
   Preserve returned slice order and length. For each entry call the existing
   gendata.MachineInputFromAttributes(m.Name, m.Attributes). Do not call Attr,
   Select, Managed, runnable/carrier/target filters or a second decoder.
   This construction installs the existing lazy closures; it does not eagerly
   traverse container IDs, host attributes or provider associations.
5. Select Literal: use genDataNixLiteral when the optional field is nil, or
   the supplied wrapper when non-nil. Selecting the function is not rendering.
   The override is a private injected dependency used for observation/failure
   tests; production must bind the real shared formatter, not a serializer
   chosen from input/configuration.
6. Construct gendata.Generator{Root: root, Source: provider, Literal: literal}.
   Call exactly Containers(ctx, inputs), Network(ctx), or All(ctx, inputs).
   Return its error unchanged. Do not expand All into a second core auth path.
   Do not return the provider, credentials, partial projection or synthetic
   completion flags. The actual file tree is the record of completed effects.

Network never checks or invokes Machines, including a nil or deliberately
failing callback. Missing Machines for containers/all is a reached binding
error after auth, not a constructor prevalidation error. Nil Prompt reaches
the actual provider answer method, so the first prompt refusal happens before
description/auth transport and before Machines/files. Callback panic is not
converted into a successful result or a new recovery protocol; ordinary
callbacks must report their modeled failures as errors.

The concrete factory return type deliberately uses the existing VPSAdmin
instead of a second core auth interface. G2C-P enables all substantive core
tests to exercise its real auth/description/association/transport code.
A factory sentinel/nil result can cover binding failures, but a fake
Authenticate/Source implementation is not sufficient composition evidence.

Machines and its nested attribute maps are borrowed, read-only for the complete
synchronous call. The provider's deferred getter closures may reference them
until Generator returns. They must not be mutated concurrently or retained
by a background callback. Core copies the ordered slice into MachineInput
values but does not deep-copy, normalize or reserialize attributes. There is
no persistent core inventory/client cache added by this unit.

## Source sequence for each leaf

| Leaf | Reached sequence |
| --- | --- |
| containers | One client construction; username; protected password; unauthenticated auth discovery and token steps; all-machine inventory; sequential VPS/projection for non-null containers; one containers file operation |
| network | One client construction; identical auth; first authenticated resource discovery; one network list; family 4 then family 6 projection; one networks file operation; no inventory |
| all | Containers sequence through successful rename; then network on that same authenticated provider and its invocation cache; no second initial authentication or inventory |

"One auth" means one initial Authenticate call. Accepted expiry handling can
perform additional credential/challenge steps before a later authenticated
dispatch. It is not a promise of only one token-request HTTP call.

The original GenData#vpsadmin_client memoizes VpsFree::Client.new before asking
the two initial questions. NewVPSAdmin likewise constructs without network.
Initial labels are exactly "User name: " with protected=false and "Password: "
with protected=true. Provider Authenticate then performs bodyless OPTIONS
/?describe=default without a token, and follows its token description. The
resource cache is still empty: the first ShowVPS or ListNetworks obtains a
separate authenticated default OPTIONS. Only that resource description is
cached for the invocation. Empty containers still authenticate and save an
empty map, with no resource discovery. All with empty containers replaces that
file before its first authenticated resource OPTIONS.

Containers skips only absent/null container metadata. Empty object is included,
and a missing/null ID retains the existing nullable path conversion, not ID 0.
Malformed non-object container fails when that entry is reached, before its
show. Each included row makes its own VPS show, including repeated IDs and
duplicate eventual keys; send the exact includes meta
node__location__environment. After that show, host.name, host.location and
host.domain form the key before node association access. Malformed host
metadata must not cause association requests before its error. Previous rows
may already have caused requests; no containers file opens until all projection
succeeds. A later failed duplicate does not save an earlier partial map.

G1 and the lazy provider then own node.id, node.name, location.domain,
location.environment.domain and node.domain_name/fqdn access. Resolve only
reached node/location/environment associations according to _meta.resolved and
path_params, once per association instance, without cross-VPS caching. Preserve
missing nullable scalars versus failed missing associations. Do not silently
replace nullable/raw values with generated decoder zero values. Current G2P
accepts the consumed scalar primitive domains through its deferred getters;
core must not narrow them back to the original typed fixture subset.

Network requests one unfiltered list response, with no pagination, offsets,
deduplication or inventory. ProjectNetworks' source order is retained by
calling the actual Generator: examine versions for family 4 before reading
selected addresses/prefixes, then family 6. Preserve numeric 4/6, supported
floating numeric forms, other/string/bool/null distinctions, array ordering
and duplicates. Unselected malformed address/prefix values remain unread.
Do not eagerly decode/validate the entire response or prefetch network schema
before a successful containers save in All.

The formatter is the existing genDataNixLiteral from extension.go. It sorts
map keys lexically, keeps arrays in order and selects ordinary bare-or-all-quoted
keys independently per map, with the released reserved-word correction.
It reuses the single corrected scalar/string/list encoder. NixLiteral's default
map-key policy remains always quoted; DocumentationNixLiteral and format.nix/
SDK consumers remain at their released behavior. No mode global, output
postprocessing, Unicode normalization or old scalar-byte equality claim is
introduced.

## Inventory, options and later shared-core integration

Original GenData uses MachineList.new without selector/options. MachineList's
extract calls Nix.new; Nix defaults show_trace=false and max_jobs from
Settings.instance.max_jobs. Settings first constructs Nix.stateless with
max_jobs "auto". There is no local gen-data max-jobs, cores, show-trace, yes,
generation, managed or machine-pattern option to reinterpret.

At immutable 65e964a Engine.Machines(false) is the intended later inventory
adapter: a non-nil Inventory cache returns directly, including empty non-nil
slices. Otherwise it reads Settings through evalSettings("auto"), derives the
configuration nix.maxJobs, evaluates args settings with that max, builds
.#confctl.machinesJson with configured impureEval and trace=false, reads its
output and uses DecodeMachines. Do not borrow a selected build's maxJobs or
ShowTrace, set global knobs for this call, or add another Nix invocation path.
The new private helper receives no such options. The later callback may close
over Engine.Machines(false), with Engine.Context bound to this invocation.

Core tests can use a seeded non-nil Engine.Inventory callback to establish the
actual cached path and unchanged machine/setting fields without Nix. They
cannot establish real evaluator argv/fallback/log behavior by returning a
scripted machine slice. Test those later through the existing exclusive
Nix/Process owner; no Process seam is needed for this first unit.

The later exclusive imp3 adapter must dispatch gen-data before Main's shared
Machines(false)/Select path. Otherwise containers evaluates inventory before
auth and network incorrectly evaluates inventory at all. The existing typed
registry/arity/help/unavailable machinery stays authoritative. For this private
unit its three entries stay unavailable, and current CheckAvailability still
returns before New/OpenLog/prompt/provider/files. No handler ID or availability
flag changes now. Later log naming, CLI error/status/newline presentation,
registry binding and secret-safe diagnostics belong to one coherent exclusive
handoff, not a private sibling bypass of Main.

## Prompt, warning, error and confidentiality boundary

Use the released gendata.Prompt exactly:
func(context.Context, string, bool) (string, error).
Core passes it through; Authenticate alone owns the initial prompts, challenge
iteration, stripping and redaction. The provider strips only the source set
space, tab, LF, VT, FF, CR and NUL. It does not use Unicode TrimSpace.
A successful empty answer stays empty before the provider's nullable/coercion/
validator rules. Dynamic challenges retain descriptor member order, label or
name plus ": ", and protected state; no hardcoded TOTP shortcut or auth retry.

The private prompt callback owns any borrowed input/output. It can record
synthetic labels/protected bits and return synthetic answers/errors in tests.
Core/provider do not close caller streams, pre-read answers, start reader
goroutines, install signals, invoke children or acquire a terminal. Returning
("", io.EOF) is a callback failure; returning ("", nil) is successful empty
input. The private unit must not pretend these two values implement every
native HighLine EOF branch.

Provider answer replaces non-context prompt failures with its safe
"authentication prompt failed" cause, wrapped by AuthenticationError.
If the callback returns an error and ctx.Err() is non-nil, it uses that context
error. Core preserves that returned error and its classification. It does not
append callback error text, answer bytes, request URLs/bodies, token headers,
proxy credentials or raw API response objects. Factory/inventory/formatter
callbacks are trusted bindings; their non-provider errors are returned unchanged,
so future public adapters must provide appropriate safe diagnostics at their
own boundary, not rely on a generic secret scrubber.

Auth/description/version/validator/association errors remain in G2P. Retain
accepted exotic-pattern narrowing, including fixed Ruby nested/intersection
class refusal before the relevant auth step dispatch. Do not drop a validator
or add Ruby/regex dependencies. A bounded unsupported-descriptor follow-up may
contain non-secret schema/pattern identities only; never credentials, tokens,
answers or a full sensitive auth response. Provider errors can retain
structured API message/fields internally: only their documented safe error
surface is suitable for diagnostics, never debug/JSON/reflective dumps.

Keep credentials, token, expiry and challenge inputs in invocation memory
only. Do not add environment variables, command arguments, history, config
files, credential stores, logout/revoke, renewal jobs or cross-invocation cache.
No claim of forensic erasure is made for Go strings, closures, request buffers
or collected errors. Test values must be unmistakably fabricated, and failures
must report a fixed case/phase rather than dump a body or secret-bearing object.
No actual credentials belong in this brief, tests, logs, captures or receipts.

The released warning sink is void func(string). Its safe fixed same-major
warning occurs synchronously at descriptionVersion; it cannot carry a writer
error. Lead accepts it here only as PRIVATE ordered-capture evidence. Original
HaveAPI Communicator#description_for calls Kernel.warn before returning the
description. Production warning write/error propagation is an unresolved
exclusive adapter/API prerequisite: no silent ignored writer error, delayed
latch, panic bridge or reclassification is selected. Preserve nil optional
warning behavior in the released provider; tests supply a capture sink when
they claim warning ordering.

Concrete later protected-prompt obligations, outside these four files:

- Bind the accepted original stdin/stdout ownership, prompt bytes and flush
  before input. Protect password and protected challenge input without a child,
  argv/env credentials or a competing process/terminal owner.
- Preserve the distinction between echoed line input's exhausted-stream error
  and raw protected input ending with its accumulated line on nil. Preserve
  reached newline, backspace/delete, Ctrl-U, escape consumption and interruption
  behavior; prove restoration after each selected failure.
- The pinned IOConsole owner sets input.echo=false and restores true, rescuing
  ENOTTY; get_character uses input.getch(intr:true), falling back to getc on
  ENOTTY. The accepted future Go contract restores the saved prior state rather
  than unconditionally enabling echo. That correction and non-TTY branch need
  actual controlled terminal tests, not an io.Reader success claim.
- Prompt write/flush/read/restore error precedence, invalid input encoding and
  native cancellation wakeup must be specified by that small owner before
  implementation; the current borrowed callback is not a new universal I/O
  cleanup policy. Do not inherit pager/live-view UTF8/width/signal choices.
- A concrete additional source case has been routed to lead: read_auth_param
  passes "#{p[:label] || name}: " to HighLine.ask, whose Question#show_question
  reaches Statement#template (ERB.new with trim_mode "%") and
  TemplateRenderer#render (template.result(binding)). A label such as
  "<%= 1 + 1 %>" can therefore be evaluated by Ruby. This private helper passes
  provider label bytes unchanged to its callback and renders nothing.
  Lead accepts literal production label bytes without Ruby/template execution
  as an intentional narrowing for that later owner. Do not reject token-like
  labels to disguise the difference, claim old prompt byte equality, or add
  an interpreter. Plan finite harmless ERB-like/percent-line label cases for
  the later protected-prompt review; current callback tests only prove that
  the released provider passes those bytes unchanged.

The source-only prompt pointers have exact SHA256:
HighLine highline.rb 2111ceed021e752789f0ea5f4e730163b3fefa73318309a35f8d8b46cf3f309f;
question.rb 9409fb5962fa7db68595aaa98703f105096a41ebbcd8cd63c7f215b973f6c4e3;
terminal/io_console.rb 97921b20d0fef5578a2090aa69e8a366f4fe9cb4efa1e277df02500376bd36b2;
statement.rb ef3a4c0a2ce0730296209c9b899c6317dfe9bef0688da2c7aab3fcf8e37d19ba;
template_renderer.rb 44802317a20c37eeb06f821c8e0b358c7a09645dbcb61ef1b50504a1a5bb0baa.
HaveAPI communicator.rb is 6605B,
36c7b54a33fad062cc6c0fc5e552067414f7966a1981aa02edcdd8bd5dd2aaaf.

## Cancellation and resource/error order

There is no new invocation/prompt timeout or scheduler in core. It forwards the
same context to Authenticate, Machines and Generator and returns the first
reached error. It does not add ctx.Err preflights between source operations,
join borrowed work, replace an earlier error with cancellation, retry a
request, or compensate files. Callback owners must return only after their
own modeled operation is complete; no escaping background callbacks are part
of this contract.

The released Authenticate calls the initial prompt callback without an initial
context precheck. A prompt callback that observes cancellation and returns an
error stops immediately, before later prompt/HTTP/inventory/files. A callback
that ignores an already-canceled context and returns success can be called
again for the password; discover's request then checks ctx.Err before Do.
Those are distinct tests. Do not assert universal "canceled means no prompt"
behavior or add it silently.

Each reached provider request checks context before EnsureToken/dispatch and
uses its existing per-request total 60s budget, including the body. It returns
the established context or safe API error, closes responses and stops later
work on failure. No failed request is replayed. Equal expiry is unexpired;
strict past expiry invokes the accepted single predispatch reauthentication
path with retained credentials/challenges, bypassing installed-token hooks
for the auth step. New core code neither samples time nor changes this path.
A returned response body is closed on the existing paths, including a Do error
with a non-nil response/body. G2P currently ignores response-body Close errors;
this unit does not promote them over success or the selected request/body error.
Keep that policy separate from G1's observable file-close error policy.

G1 has no file-stage cancellation checks. If Machines cancels the context but
returns a successful empty inventory, containers still writes its empty map.
If cancellation happens after projection or in a successful formatter wrapper,
the already-reached write/close/rename can complete. In All the later provider
request can then return cancellation, leaving the first completed replacement.
These are preserved source-owner effects, not a transaction defect repaired
here. Conversely a real returned prompt/auth/inventory/projection error stops
the helper immediately; no later generator/file operation runs.

The new owner starts no loops, signal subscriptions, subprocesses or HTTP
listeners and owns no terminal/log/stream lifetime. Response body close policy
belongs to G2P; file close/primary policy belongs to G1; native prompt cleanup
belongs to its later adapter. Do not invent one universal Close/Page error rule.

## Fixed-file effects and recovery

Use only the released Generator, with its two fixed relative paths:

- data/vpsadmin/containers.nix
- data/vpsadmin/networks/containers.nix

For each file, finish all source access/projection before opening the fixed
sibling NAME.new. Open with create/write-only/truncate and requested mode 0666
under inherited umask. Only after open succeeds call Literal once, write its
complete text plus exactly one LF, close once, then rename on success.
Existing .new modes are retained; replacement inherits the actual .new inode/
mode rather than restoring the old target mode. No mkdir, fsync, random temp,
exclusive replacement, path repair, backup, lock, cleanup or rollback.

| Failure point | Required completed effects and unreached work |
| --- | --- |
| Factory/initial prompt/auth | No inventory, projection or data-file open; earlier synthetic prompt/auth attempts remain observable |
| Inventory | Auth completed; no VPS/network/file work for containers/all |
| VPS/getter/projection | Prior requests remain; no file open/render for that leaf; All never starts network |
| Open | No formatter call; preserve actual destination and pre-existing sibling effects of the failed open |
| Render | Sibling already opened/truncated; close is attempted once; no write/rename |
| Write/short write | Actual partial sibling remains; close attempted once; no rename |
| Sole close error | Complete written sibling remains; no rename |
| Rename | Completed sibling remains according to actual filesystem result; no automatic unlink/repair |
| Any later All network failure | Containers success remains; network state reflects its own reached phase |

G1 writeAndClose keeps render/write as primary over close; a sole close error
prevents rename. Core returns G1's existing phase/path-wrapped cause, without
adding alternative precedence. Ordinary path and symlink behavior is retained:
a pre-existing .new symlink can truncate its referent before a render error,
including the destination itself. The private root fixture must keep every
symlink referent disposable and inside the fixture; this is no hostile-directory
containment claim or new symlink policy.

Lead explicitly declined a new filesystem API for composition. Core exercises
real disposable files and may wrap the real formatter to inspect the just-
truncated sibling or inject a render sentinel. Real missing parents and target
directory collisions exercise open/rename failures without permission guesses.
The existing same-package G1 writeAndClose tests supply deterministic short/
partial-write and close failures. Cite their exact files_test.go identity above;
do not pretend these faults were injected through core or recopy the helper.

Seed both targets, both .new siblings, an unrelated sentinel and relevant
directories as each case needs. Compare complete before/after trees: contents,
entry kinds, modes, link text/referents and absence of extra entries. A control
file with requested 0666 can establish inherited umask without changing global
umask. Include the successful first-file residue before a network-stage error.
Recovery is deliberate inspection/restoration/re-execution by a separately
authorized caller. Changing back to Ruby does not recreate overwritten data
or undo API requests, and automatic rerun is not selected.

## Finite quick source tests

Tests use the actual released provider through G2C-P, actual G1 and actual
genDataNixLiteral, with recording Prompt/Do/Now/Machines callbacks and private
temporary roots. The Do script returns in-memory http.Response bodies and
never opens a listener or uses real transport. Record exact method, fixed
origin, escaped path, query, body shape, header presence, close events, clock
calls, prompt label/protected state, inventory and formatter phases. Assert
secret-bearing fields privately without printing them; use fixed case IDs and
safe phase traces in failures. Fixtures are independent source predictions,
not Ruby observations or Expected learned from new code.

Suggested new test groups and finite obligations:

| Group | Required cases and observation |
| --- | --- |
| TestVPSAdminBindingsConstruction | nil do; nil now; both nil precedence; no Prompt/Warn/Do/Now calls in construction; fixed origin/60s; empty auth/resource state; independent instances; original constructor unchanged |
| TestVPSAdminBindingsActualUse | Actual Authenticate with recorded user/password, OPTIONS, request token; then actual ListNetworks or ShowVPS; injected clock reached only by existing expiry checks; no live I/O or endpoint substitution |
| TestGenDataCoreConstructionAndAuth | Unknown leaf; missing factory; factory error/nil result; nil prompt; initial username error; password error; description/token/challenge refusal; no later callback/file change; actual AuthenticationError and safe cause retained |
| TestGenDataCoreLeafOrder | Each leaf, empty and populated; factory once/Authenticate initial flow once; inventory once only containers/all; All containers rename before network OPTIONS/list; no unused Machines validation on network; independent repeated invocations |
| TestGenDataCoreInventory | Raw attributes in returned order, managed=false, carried/target-nil entries retained, null container skipped, empty container included, repeated IDs and duplicate key last successful row; seed Engine.Inventory for actual cached callback and prove borrowed snapshot unchanged |
| TestGenDataCoreLazyAccess | Malformed container before show; malformed host after show but before unresolved node request; missing node/location/environment/scalar; first/second row failure; unselected bad network fields; family-order selected failure; no extra association/list requests |
| TestGenDataCoreAuthAndExpiry | Ordered non-TOTP multi-field and repeated step with real provider; fixed/60 namespace/body; changed default routes/aliases; absent/equal/past expiry, one predispatch reauth and no failed-request replay; unsupported class validator fails before dispatch |
| TestGenDataCoreFiles | Exact complete normal/empty file bytes; real formatter wrapper sees .new already truncated; creation/replacement and retained mode; open before render; real NUL/invalid-UTF8 formatter failure where reached; rename collision and alias residue inside temporary root |
| TestGenDataCoreAllPartialEffects | Containers auth/inventory/projection/open/render/rename failure prevents network; later network auth/discovery/list/projection/open/render/rename failure retains completed containers; inspect complete trees and request order |
| TestGenDataCoreCancellationAndErrors | Canceled prompt error versus prompt success on canceled context; cancellation returned by Do/inventory; inventory success with canceled context and empty containers; success after completed projection despite cancellation; All later cancellation keeps first file; no new error precedence |
| TestGenDataCoreWarningsAndSecrets | Same-major warning captured at the exact description stage; mismatch-major refusal; prompt/transport/server error markers absent from returned diagnostics; no auth headers on auth discovery/step, no credentials in generated files; no warning writer-error proof |
| TestGenDataCorePublicBoundary | Existing registry still rejects all three leaves; no new handler/export/SDK service; no mutation of default formatter consumers, Engine or external command owners |

Small table-driven scripts can combine these cases; do not build a reusable
fake-API framework or a broad conformance census. Keep independent expectations
for literal bytes and causal order. Ordinary successful traces must use an
authenticated provider, not preinstalled token state or a bypassed auth method.
An empty-input test alone cannot cover resource discovery; an association-only
test alone cannot cover core inventory/auth placement.

Reuse, without editing, existing owning cases:

- TestGendataWriteAndCloseFailuresAndPrimaryError for exactly-one-close,
  render/write primary over close, short/zero writes and sole close failure.
- TestGendataFiles* and TestGendataAll* for actual fixed-file phases and
  partial All; owning tests are not a new core injection surface.
- TestGenDataNixLiteralKeyLayoutsAndDefault, reserved-key, bare-key and safe-
  literal cases, TestGendataLiteralErrorsAfterOpenAndAliasResidue and
  TestGendataAllRealLiteralFailureKeepsFirstFile for shared formatter/default
  consumer and file timing protection.
- Existing finite G2P lazy association/scalar, non-TOTP/expiry and F1 auth
  admission tests; no copied parser/validator implementation in core tests.

After a separate source assignment, the implementer proposes exact finite
commands in the declared existing Go environment. Suitable bounded selectors
are new TestVPSAdminBindings* in internal/gendata, new TestGenDataCore* in
internal/core, the named existing G1/formatter cases and the exact G2P auth/
lazy cases above. Check the final selected test names statically before launch.
Do not select unfiltered internal/gendata or go test ./... as a shortcut:
that would also select listener/provider scope. Affected go vet, gofmt checks
and whitespace checks belong to the source assignment, not this design run.
Use declared Go/toolchain/default-CGO policy; no pin/vendor/compiler override
or installation fallback.

The two committed capabilities then receive independent final all-four review:
general correctness, architecture/repetition, scope/proportionality and
risk/compatibility. Give the reviewer the two narrow commits, exact base,
new-file-only diff, source manifests, complete quick/failure/hook receipts and
history. Retain normal Overcommit and effective hooks, file-backed commit
messages, original failures and no bypass. No migrations exist in either
capability. The inherited formatter follow-up stream still needs its already
named final-assembly consolidation assessment; a two-commit private acceptance
does not certify that whole branch.

## Later gates and public ownership

These are later finite selections, not authorization supplied by this brief:

1. A small native/private prompt adapter with the reached EOF/editing/flush/
   restoration/cancellation/encoding decisions above and the accepted literal
   label/no-evaluation narrowing. Memory-reader tests alone do not prove protected
   input or descriptor/terminal ownership. Prompt write and restore failures
   need exact caller/error effects before public use.
2. Production warning write/error propagation through an explicit exclusive
   adapter/API handoff. A void captured callback cannot certify synchronous
   Kernel.warn failure behavior. No existing provider API edit is smuggled
   into G2C-P or G2C-C to settle it.
3. Later provider/original checks: finite pinned Ruby-method/auth adapters
   with declared synthetic inputs and no real account, exact source/package
   identities, unchanged normalizers and independent expected observations.
   Preserve actual original labels/streams/errors and generated file states;
   do not call injected source fixtures production parity. Any real API/
   authentication operation requires its own explicit selection.
4. Separately selected actual transport cases still needed for production
   policy, including proxy selection and compatible default-version/description
   consumption. Preserve accepted fixed-origin/redirect/TLS/total-budget and
   exotic-pattern differences; no endpoint fallback or quiet schema downgrade.
   The two existing accepted loopback cases stay credited at their exact head,
   with their stated limits, rather than being recast as an unrun failure or
   evidence for every provider behavior.
5. Exclusive imp3 integration of core prompt/log/error, existing inventory,
   handler/registry/Main, using the exact reviewed G2C commits. Dispatch before
   shared inventory/selection and keep unavailable public leaves until all
   required adapters/gates are coherent. No independent Main edit by imp2.
6. Later installed package and clean-environment checks with declared compiler/
   CGO/CA/proxy/runtime bindings, Ruby-free operational closure, ordinary
   current/configured maxJobs/showTrace ownership and selected old/new file
   readers. No new source pin, package default or full29 readiness from a
   private Go test. Real Nix/provider/native/PTY/mixed execution uses separately
   selected finite cases and the established monitor policy.
7. Public CLI/source documentation and final comparison acceptance after the
   behavior exists. Preserve current I2/full47 limitations, Ruby service lane,
   fixtures/Expected/normalizers and all unrelated source families. No new
   comparison exclusion, capture learned from Go or forced default switch.

Long or uncertain verification belongs to the separate mandated watcher
selection. Stop on a real failure, retain complete argv/context/status/streams
and source identity, and return it to lead; no retry, enlarged suite, source
acquisition, provider execution or repair is authorized by this planning file.

## Compatibility, notices and owning prose

The private addition changes no public CLI, extension wire contract, persistent
schema, token store, dependency lock, production package or fleet component.
After later integration, sequential old/new readers use the same two Nix files
and ordinary values. Existing accepted safe-literal/scalar fixes remain named
differences; no whole-Ruby-encoding or byte-for-byte arbitrary-input claim.
Concurrent writers remain uncoordinated. A moved checkout uses the existing
physical root supplied by core; this unit invents no root namespace/migration.

No coordinated fleet rollout or database conversion is needed for this private
unit. Software rollback restores the preceding executable, while actual
already-replaced files/API effects remain. Before a later operational rerun,
inspect both targets and .new siblings, modes and symlink referents. Restoration
or replacement is a deliberate separate operation; the helper performs none.
Prior token/auth state is memory-only and is not migrated or revived.

The four new files are original composition/tests around existing confctl
owners under its LICENSE.txt (GPLv3 text); no gem implementation, table or
third-party library is copied into this unit and no new NOTICE file is needed.
Preserve existing source/license notices. A later copied HighLine fragment
requires its own source/license notice handling: the nominated LICENSE offers
GPL version 2 or the Ruby software license and attributes James Edward Gray II
and Greg Brown; do not assume MIT or import its full terminal/template system.
Static source comparison alone creates no requirement for a new runtime gem.

Keep immediate private invariants in comments and source-derived tests in the
four new files. When public behavior is implemented, update the owning
experiments/confctl-go/README.md availability table and normal project README
under the actual final product status; explain auth/file recovery and accepted
differences in docs/compatibility/commands.md and interfaces.md, and link
selected observations from fixtures.md without rewriting historical Expected.
The then-current command registry owns help/docgen declarations. Lead retains
the main user-facing writing pass. No existing prose is edited by this unit.

## Release and next selectable assignment

This document is the only authorized tracking insertion. The target's absence
was checked before authoring; exclusive no-follow creation, complete readback,
byte count, mode and SHA256 are reported separately so the file need not embed
its own digest. Finite baseline controls are existing top-level Markdown,
portal.yml and the named G2P evidence JSON files; lead-owned concurrent state.md
is excluded. Compare native integer metadata and whole bytes, and report any
concurrent differences without restoring them. No tracking commit, artifact
writer/portal retry, lifecycle action or independent review is selected for
this planning record.

Predelivery comparison found 144 of 145 baseline controls exact and a separate
portal.yml change. Lead confirmed it was the authorized ordinary registration
of confctl-family-progress at reviewed 8caf382, not a write by this task.
Retain both portal identities: before 74685B,
d8f95512801d9e16f78f19276cb358901019ad3255fc60d8713ab153236ecbfa;
current 74921B,
6b257b9d29879359fce3e42cf8b1c936260199ea7cd78c625b85a69a9548e945.
Both are mode 0644. No portal restoration, artifact retry or further
registration is selected. The release reports 144 matched controls plus this
authorized concurrent observation, never 145 unchanged or state equality.

Session/current/native/live binding was verified for
2026-10-09-evaluate-confctl-rewrite-language in
/home/aither/workspace/ai/vpsfree.cz: architect0,
thread 01a12199-9e12-7fb2-9ffa-9bfff18c2b53, retained
gpt-6-astra/xhigh/design/workspace_write. Both session environment variables
were absent, so the trusted developer binding and current slug were used.
Applicable full workspace/local routed guidance and documentation/handoff
skills were read/reverified. No override, fallback, delegation, owner WIP,
held I2/I3 or handle79393 access occurred.

The startable source assignment, after lead reads/accepts this release, is:
imp2 adds and ordinarily commits the two G2C-P files on exact 65e964a; then adds
and commits only the two G2C-C files on that prerequisite; performs only the
separately selected finite quick checks; hands both capabilities to lead for
all-four review. The private interfaces have no remaining material decision.
Production warning I/O, native prompt and literal-label acceptance tests
remain explicit later gates, not reasons to withhold this bounded
private unit or enable public leaves early. Session stays open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
