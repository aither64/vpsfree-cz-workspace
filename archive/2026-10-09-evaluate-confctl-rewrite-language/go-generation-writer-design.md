# B1a: private generation writer and reuse; B1 build handoff

Current implementation brief for the full Go rewrite. The selected startable
unit is **B1a**, defined below, on reviewed corrected R1
`9f7e5ee42ed72af1c7781f85d955caf8b778c7a3`. This supplements
[Stage4](stage4-design.md) and the [completion brief](go-completion-design.md);
it does not edit or replace either. All behavior below is source-derived unless
explicitly attributed to an accepted prior result. No writer, Go/Ruby test,
Nix/build/package or runtime operation ran for this design.

The lead can assign B1a on that immutable base while imp3 finishes R2. It does
not depend on R2's remote/unified readers, SSH's pending final review or private
health checks. Public build still follows **C comparisons before B1** and an
exclusive core integration handoff; this private unit enables no CLI leaf.
Do not inspect another implementer's WIP or coordinate its edits. The session
and implementer0's natural-completion-only handle79393 remain untouched.

## Selected unit and boundaries

Add only `internal/generation/{write,current,reuse}.go` and matching tests,
plus `writer_ruby_adapter_test.go` for the optional original-reader lane.
Writer-local record encoding helpers may stay in `write.go`; do not create a
persistence framework. Reuse R1 `Build`, `BuildList`, `Object/Member`,
`Timestamp`, `SafeHost`, `RootName`, `ComputeRootIdentity`,
`LoadBuild/LoadBuildList` and reader options/warnings. Preserve corrected R1
JSON admission, physical-path handling and read-only entrypoints. Do not rewrite
its parser/date implementation or alter R2's `host/unified/selection` files.

B1a includes complete creation/save/root-add/current/reuse behavior, its failure
residue and cross-reader acceptance. It excludes destruction/rotation/GC,
`internal/build/{plan,run,progress}.go`, production login lookup, process/Nix
execution, core/CLI/registry/log/UI integration and package/module edits.
The later build split is deliberate: the current captured Process has no
separate live stderr/progress seam, and the Nix adapter needs owning support for
batched apply/cores/legacy arguments. Implementing another runner here would
cross the reserved integration boundary. Private B1b can subsequently use
injected callbacks; it cannot claim production process framing before that
handoff.

A sufficient package-private design, with names finalized by the owner:

| Owner | Interface and invariant |
| --- | --- |
| `write.go` | `CreateFlake` receives configuration root, host, toplevel, rollback, ordered inputs/info and an explicit creation time; returns the existing `*Build`. No files created by construction. `Writer.Save(build)` performs the save sequence below. |
| `reuse.go` | `FindReusable(list, toplevel, inputs) *Build` scans the list's current order and has no effects. It compares input string maps by keys/values, independent of member order. |
| `current.go` | `Writer.SetCurrent(list, build)` mutates that exact list, then creates the temporary relative link and renames it. It is separate from Save and usable for both reuse and a new record. |
| Private adapters | A root-directory resolver, six-hex-character suffix source and only the required mkdir/symlink/open/write/close/rename calls. Production defaults use ordinary OS operations; tests override specific failure points and root destinations. No global mock filesystem, operation journal, retry/transaction engine or operational override flags. |

For example, CreateFlake takes `(root, host, toplevel string, rollback *string,
inputs, info Object, at time.Time)` and returns `(*Build, error)`; Save takes
that Build, and SetCurrent takes the existing BuildList and Build. The private
Writer carries the configuration path, lazy root resolver and suffix source.
These are internal Go interfaces, not CLI/SDK additions. Preserve Timestamp's
UTC flag separately from a zero numeric offset; do not change the R1 parser to
make writer formatting convenient.

Use the existing physical configuration identity. Keep canonical configuration
root distinct from the injected GC-root directory: private tests must override
the latter explicitly, never merely fake Nix. Root paths are computed by the
existing R1 helper using the supplied login identity; do not invent USER,
os/user.Current, UID or empty-login fallback. Resolve the production root/login
lazily when roots are actually added, after JSON has been saved, so a missing
identity does not erase the source partial-save boundary. B1a tests can inject a
known login and private root; that does not implement the future production
Etc.getlogin-equivalent adapter.

## Source and data contract

All repository sources below were read through immutable Git objects at the R1
head above:

- `lib/confctl/generation/build.rb`: create_flake, save, add_gcroot,
  paths and extract_kernel_version; `build_list.rb`: find/current=.
- `lib/confctl/gcroot.rb`, `utils/file.rb`, `conf_dir.rb`: root identity,
  add and replace_symlink. R1 `build.go/list.go/roots.go/time.go` and
  `ruby_adapter_test.go` supply the existing Go contracts/adapters.
- `lib/confctl/nix.rb`: build_attributes, grouped-output/input-info apply
  helpers, legacy arguments and fallback handling; `nix/args.rb`.
- `lib/confctl/cli/cluster.rb`: build, do_build, input_build_groups and
  do_build_group; `nix_build_flake.rb`, `std_line_buffer.rb`,
  `line_buffer.rb` and `system_command.rb`.
- `nix/flake/mk-confctl-outputs.nix`: buildPlan, inputs/inputsInfo/build
  outputs and per-machine autoRollback; `spec/generation/build_modes_spec.rb`.
  Existing `internal/core/engine.go`/`process.go` and the injected runner in
  `test_connection.go` define the later owning adapter boundary.

This is ordinary source context, not a new source-acquisition or provenance
project. The immutable module declares Go1.23 and no external dependencies.
No installed-CLI equivalence or new package result follows from reading it.

A created record has mode `flakes`, supplied toplevel/rollback/input paths and
full ordered input metadata. Its name is local-time
`%Y-%m-%d--%H-%M-%S`, with no host suffix, random disambiguator or retry.
Creation inspects `toplevel/kernel`, then `toplevel/bzImage`, looking at
symlink text for the existing `/nix/store/...-linux-<version>` pattern; ignore
only ENOENT/EINVAL as R1 does. Other readlink errors stop before Save. Resolve
relative toplevel inspection in configuration CWD semantics without chdir or
lexically collapsing link/..; do not require the store target to exist.

The **one build-time sample** belongs to the later orchestration: after input
evaluation/grouping and before the first group, pass it to every new record in
every group. Writer methods do not resample the clock, and current suffix
generation is unrelated to time. A direct private constructor also requires
its caller to provide a time. Retain the supplied time's fractional precision
in the in-memory Build date, but serialize the source `date.iso8601` with
zero fractional digits. A fresh read therefore has second precision, unlike
the just-created object. Keep the creation zone/offset: local zero-offset time
must not be relabeled explicit UTC simply because Go's RFC3339 formatter emits
Z. Construct the existing Timestamp without another date parser, and test
explicit UTC, local UTC, positive/negative offsets and a fractional second.
Historical arbitrary-precision R1 dates remain readable and are never rewritten
by reuse.

`generation.json` writes exactly these top-level fields in this order:

```text
mode, date, toplevel, auto_rollback, inputs, inputs_info
```

Retain nested object/array order and number types using R1 Object and exact
number tokens; never marshal Object as its underlying member slice or pass
numbers through float64. Encode a record-local ordered JSON object with
standard-library scalar encoding and two-space pretty layout plus final LF.
Do not use the Nix formatter, sort metadata maps, strip fields or replace
unrepresentable strings/numbers with U+FFFD/null. Test source-derived ordinary
bytes and original-reader value/type/order acceptance separately; no unexecuted
claim of all Ruby JSON-generator byte equivalence. Encoding errors occur at the
source generation step after file open/truncation, not a whole-batch preflight.
A narrow writer encoding helper is not a second input JSON parser or a general
serialization API.

New successful writes use `inputs_info`; reading old `inputsInfo`, omitted
rollback links, extra fields and rejected legacy modes remains R1's job.
Do not normalize or re-save old records to fit the new writer. The new-build
caller requires both output paths; an absent rollback value passed to the
writer does not authorize skipping the source rollback symlink.

## Exact mutation and failure order

For one new Build, preserve each effect before proceeding to the next:

1. `FileUtils.mkdir_p` equivalent for
   `<physical-config>/.confctl/generations/<SafeHost(host)>/<name>`.
   SafeHost replaces slash with colon only. Preserve ordinary mkdir modes/
   umask; do not require exclusive directory creation or test for all later
   collisions up front.
2. Create `toplevel` symlink containing the exact supplied target, then
   `auto_rollback` containing its target. Neither replaces an existing entry,
   including a dangling link. Nil/invalid rollback fails at this step after
   the toplevel effect; no compatibility skip is allowed for a new save.
3. For input roles in original insertion order, create `<role>.input` with
   the supplied literal target. Do not sort, sanitize/re-escape roles, resolve
   targets, repair aliases or create an extra parent for a malformed role.
   Preserve Ruby path-component resolution rather than cleaning away link/..
   semantics. Test unusual components only inside disposable trees.
4. Open `generation.json` for create/write/truncate, serialize the six-field
   object, write pretty JSON plus LF, and close. This is a direct write, not
   `.new`/rename/fsync. An encoding failure can leave an empty/truncated file;
   a write failure can leave a prefix. A normal close failure prevents roots.
   Keep original primary error/close behavior in a finite original-adapter
   case; do not invent successful completion after either error.
5. Add roots in this order: toplevel, auto_rollback, then inputs in their
   insertion order. Each Ruby `GCRoot.add` resolves its directory and does
   mkdir_p before an exclusive symlink; it is not a single prevalidated batch.
   Preserve the access point of root lookup (including the lookup used for
   the destination after mkdir) in the small injected adapter. Roots target
   the **generation symlinks**, not the final store objects:
   `<safehost>-generation-<name>-toplevel`, `-auto_rollback`,
   `-input.<role>`. No root existence means success/skip shortcut.
6. Only a fully successful Save permits the caller to set current. Root
   failures leave JSON and any earlier roots intact and current untouched.

Save itself does not update a BuildList. Do not use LoadBuild as post-save
validation: an extra reader pass could change access/error order or silently
replace the original in-memory timestamp. Update the newly constructed object
and pass it to SetCurrent only after Save returns success.

A normal second save in the same second reaches the already-created toplevel
link and fails; it does not allocate another name. An existing empty/partial
directory is different: mkdir_p can succeed and the writer continues until the
actual first failing entry. If links were independently removed, later JSON
or root collisions can be reached. Preserve these partial-state cases rather
than adding a universal directory-already-exists guard, repair or cleanup.

**SetCurrent follows Ruby BuildList.current=, including failure residue.**
First clear CurrentError; set list.Current, clear prior Build.Current flags and
set the selected object's flag; update the name index and append the object
if that same object is not already in the slice. Ruby uses object identity here:
an independently created object with the same name can append, and there is no
resort. Keep rejected entries/reasons; the setter does not reclassify disk state.
The current path belongs to the list's host under the writer's configuration,
not a resolved target outside that directory. Only then obtain one
SecureRandom.hex(3)-equivalent suffix, create
`current.new-<six lower-case hex characters>` pointing to **build.Name**
(relative), and rename it over `current`. Use a private injected suffix source
with a cryptographically random production default; no suffix retry on collision.
No parent-directory repair, unlink-first, or ensure cleanup. Random-source/
symlink failure leaves the in-memory changes; rename failure also leaves the
temporary link. A later fresh reader describes disk state, not that mutated
in-memory list. Existing regular-file current can be replaced by rename;
a destination directory or another native error fails without manual removal.

**Reuse is deliberately smaller than “identical generation”.** Scan
BuildList.Builds in its existing ascending-date order (stable enumerated ties)
and take the first equal toplevel plus equal input map. Ignore input member
order for equality, but retain it in the object and link/JSON order. Rollback
path, inputs_info, date, kernel text and current status are not equality keys.
An all-empty input map is valid. A successful reuse calls SetCurrent immediately
and returns that same object; it does not save, inspect kernel again, add missing
roots or fetch metadata. Old missing rollback links remain missing. Invalid or
legacy current can therefore be deliberately replaced by a reuse/new-save
operation; R1 read-only selection remains strict and never performs that repair.

## Subsequent B1b: concrete private build seam, not selected B1a work

After B1a handoff, the next private source unit is
`internal/build/{plan,run,progress}.go` with tests. It receives ordered hosts,
an invocation-scoped Nix service, existing generation operations and one clock.
It does not import core or start subprocesses. Use function callbacks for the
few consumed operations: buildPlan/settings/machine-key lookup, Eval with an
optional apply expression, Build with progress, LoadBuildList, Create/Save/
SetCurrent. Do not make a resource/plugin/job scheduler or persistence service.
The later core closure owns Engine.Process, CWD/env/raw logs/stdio, JSON decoding
and normal exit versus spawn/wait/cancellation errors. Reuse the existing
JSON-number/ordered-object owners through a narrow internal adapter, not another
parser in build. Expose no SDK/Nix-output API.

The source order to implement and test is:

| Step | Source-preserving behavior |
| --- | --- |
| Inputs and groups | Evaluate/cache `.#confctl.buildPlan`; fetch each selected host's plan and its `inputs || {}`. Ordinary mode has one group with all ordered hosts and an empty displayed input map. Only literal true legacyNixPath groups equal input maps in first-seen order, hosts in input order. Map equality is order-insensitive; the first map supplies displayed order. |
| Clock and group loop | Sample once after grouping, before the first group. Run groups sequentially; first error prevents later groups. Carry that same date into every new generation. Emit source group/log messages at the core/UI boundary, not from persistence. |
| Per-group installables | Access each host plan in host order; choose Ruby-truthy `key || machineKey || flakeKey || machine_key_for(host)`. Append toplevel then autoRollback installable for each host. Retain duplicate installables; only later apply keys deduplicate in first-seen order. Do not use map iteration or treat empty strings as false. |
| Legacy arguments | When selected, require impureEval at the source legacy-argument point. Evaluate `.#confctl.inputs` for deduplicated mapped keys, falling back per host when absent/false. Merge only nonempty string input paths and reject conflicting same-role values. Emit `-I name=path` in declared legacyNames order (default nixpkgs/vpsadminos/vpsadmin); never mutate process-wide NIX_PATH. |
| Build, then output eval | Complete `nix build --json --no-link` for the installables and parse its JSON even though it is not the authoritative output map. Only afterward evaluate `.#confctl.build` once with the deduplicated-key apply expression. Do not substitute paths from build stdout or eagerly query the later metadata. |
| First host pass | In host order, fetch output row and check source missing/nil toplevel/autoRollback conditions, then load that host's R1 list. Reuse changes current and enters the ordered result immediately. Non-reused hosts enter an ordered pending set. A later invalid output/list/current error leaves prior reuse effects; do not prevalidate all output rows. |
| New records | Only if pending is nonempty, evaluate `.#confctl.inputsInfo` once for its deduplicated keys. For each pending host in order, use that entry or source per-host fallback when nil/false, construct, Save, SetCurrent, then enter the result. No metadata call for an all-reuse group. First failure stops later hosts but retains earlier mutations. |
| Result order | Each group returns reused hosts first, followed by new hosts, each in source insertion order. Core merges groups in order and groups the final summary by first-seen generation name. Error return is not permission to report partial results as full success. |

The batched apply expression remains the existing
`x: builtins.listToAttrs (map (k: { name = k; value = x.${k}; }) [ ... ])`
over ordered unique keys. Reuse the owning key/string handling; do not replace
it with individual evaluations, a new build output or a public expression
interface. Current mkConfctlOutputs generates `m_<sanitized>_<hash8>` keys and
provides buildPlan inputs/inputsInfo plus by-key build/inputs/inputsInfo outputs.
The buildPlan's metadata is not a substitute for the later lazy inputsInfo call.
Tests cover legacy key aliases/fallback as well as this current producer.

Keep max-jobs/cores as the existing string-valued options (including auto),
show-trace/impure/default/omitted distinctions, no-write-lock-file and the two
source failure-triggered compatibility fallbacks. There is no universal retry
policy. The owning Nix adapter, not a new private process loop, distinguishes
an unsupported no-update-lock-file failure and experimental-feature failure
from other child errors. Settings/common arguments and actual configuration
CWD remain owned there.

For progress, feed raw stdout/stderr to the existing logger/result collector;
the private parser consumes only stderr line events. Start both totals at zero,
support the modern singular/plural totals and old indented store-path lists,
then count building/copying lines exactly. StdLineBuffer keeps separate streams,
newline-inclusive complete lines and a final remainder. In Ruby NixBuildFlake
flush occurs **after cmd.run returns**, not in ensure: an exception skips the
explicit final flush. Test success and error-tail behavior, split chunks,
interleaved streams, zero-total events and both summaries. Do not infer
interleaving by concatenating complete captured streams after exit. The current
test-connection merged log callback is not a stderr-only progress channel.
Streaming extension and TTY/live-view behavior need the Process/UI owner's
exclusive committed handoff; SSH head de409bee awaiting review supplies no
automatic authorization to change it.

C comparisons remains the public prerequisite. Later core/build.go selects
managed machines, rejects empty selection, confirms, then invokes this service;
standalone build has no deploy.prepare hook. B2 default status builds first,
explicit generation uses stored state, and generation=none retains existing
behavior. Listing/R1/R2 may proceed independently; deletion/retention and deploy
are subsequent separately owned effects. This supplement grants no source
assignment outside B1a by itself.

## Acceptance, tests and honest completion gates

All ordinary filesystem cases use a fresh private configuration directory and
a separately injected private GC-root directory. Use fake toplevel/input/
rollback targets: a symlink target need not be a real Nix store object. Snapshot
file type, content and literal link targets at each failure, plus the live
BuildList fields when testing SetCurrent. Never touch host GC roots, a normal
configuration checkout, a production profile or a frozen runtime root.

Quick Go-only acceptance for B1a:

1. Construct from a fixed local date with fractional seconds; verify name,
   mode, in-memory fraction versus persisted seconds, zone spelling, kernel/
   bzImage precedence, absent link and non-ignored readlink failure. Save/read
   using R1 and retain all exact numeric/nested metadata values and ordering.
   Cover empty maps, Unicode/escaping, nested arrays/null and malformed encoder
   inputs without silent replacement. Expected bytes are independent source
   fixtures, not writer output copied into a golden.
2. Assert ordered symlink/JSON/root targets, default file/dir modes under a
   controlled test umask, safehost slash-only behavior and canonical-config
   alias/link/.. identity. Do not require real store paths to exist. Test source
   root collisions (including dangling links) and missing login at its late
   access point, not constructor time.
3. Inject each mkdir/symlink/open/encode/write/close/root/rename failure at the
   actual call. Assert exactly the completed prefix, no subsequent action and
   no cleanup. Include a root2 failure after root1, serialization failure after
   generation.json truncation, same-second existing top link, existing empty
   directory and an interrupted partial directory.
4. SetCurrent with valid/absent/broken/external/rejected/file/directory current,
   an existing same-name distinct object and suffix collision. Assert index/
   flags/append/current_error timing, no sort, relative destination and
   temporary-link retention after failed rename. Reading afterward must retain
   R1's own disk-derived outcome and never repair anything.
5. Reuse earliest matching date/tie with equal maps in different member order,
   unequal toplevel/input values, differing rollback/info/kernel fields and a
   missing root/old rollback link. Assert no Save/root/metadata call and no
   changes other than the intended current replacement. A two-host scripted
   caller demonstrates that later failure does not undo an earlier reuse.

Run focused `go test ./internal/generation` and `go vet ./internal/generation`
with the optional Ruby environment unset, using declared repository tools.
Keep the full R1 regression suite intact; no changes to historical Expected,
reference fixtures or normalizers. Record actual selected commands/head and
skip status; tests listed here have not run. Commit the completed source unit
and quick checks, then obtain mandatory affected independent review before
longer composition or Nix/package checks.

Add the new **Go-writer -> original-Ruby-reader** adapter alongside, not in
place of, R1's original-writer -> Go-reader test. Reuse its explicit
CONFCTL_GENERATION_RUBY selection, pinned Ruby3.4.9 and json2.21.2 check with
the established original lib source at the reviewed immutable base. The adapter
loads original Build/BuildList after private ConfDir/GCRoot injection; no full
confctl CLI, Nix child, host root, activation or global installed-state change.
Read Go-created records, inspect date/offset, ordered inputs/info, kernel,
current/numeric selection and every root/link. Preserve huge integers as
decimal strings in the test observation boundary, not float64 JSON decoding.
Then include a mixed directory of old supported records (inputsInfo/optional
rollback), newly written records and untouched rejected/partial records.
Snapshot the whole private tree around every reader pass to prove no mutation.

The finite original adapter is a separate opt-in compatibility lane, never a
normal runtime dependency. Retain source-derived versus runtime-observed labels
and original failures. Controlled TZ/private roots and test-specific failure
injection do not establish untouched packaged-CLI behavior. Compare ordinary
record bytes only where the pinned adapter actually captured them; broader
acceptance is precise fields/types/ordering/link behavior. A missing or failed
adapter result remains a compatibility gap, not a reason to teach fixtures
candidate output. Combined encode/write-plus-close failure precedence needs a
finite original source/adapter assertion before claiming exact error parity.

After committed affected review, a separately assigned longer lane can exercise
B1a with the pinned Ruby reader/writer in disposable roots and B1b with scripted
Nix/Process results. The later genuine tiny-build/package lane must use the
declared flake tools and supported targets with an inspected bounded plan,
private configuration/store/root exposure, unchanged output/module interfaces
and no unexpected kernel/toolchain build. No test/build/Ruby/Nix probe is
selected by this design assignment; scheduling/monitoring belongs to lead.
Private fake-runner passes will not close live streaming, public CLI/pager/log,
production login, package or source-to-installed-result gaps. The Ruby lane is
optional in ordinary Go-only CI, but a passing finite Go-writer -> pinned Ruby
reader result is required before accepting mixed-version writer compatibility;
a skip is not that result.

## Compatibility, deployment and recovery

No schema/version marker, manifest, extra lock, roots migration or required
fleet upgrade is introduced. Old and new readers share the six-field flakes
record and file/link names; reuse never rewrites extra metadata or old formats.
The public per-machine toplevel/autoRollback output contract remains unchanged.
At this immutable source autoRollback is the per-machine Ruby executable from
mkConfctlOutputs; the separately owned H2 Go package transition must preserve
that output, and older generations retain their old executable closure. B1a
does not select a helper, compiler/pin/CGO/vendorHash change or fallback.

Sequential old/new use is supported only after the finite cross-reader gates.
Simultaneous mutating clients have no new coordination guarantee. Reinstalling
Ruby can read successfully written supported generations; it cannot undo a
current change, restore a removed root or repair an interrupted JSON write.
A failure report should identify the host/generation and failed stage without
claiming rollback. Operator recovery inspects the actual partial directory,
roots and current link and deliberately restores/removes only the intended
partial state under a separately authorized operation. Neither reader nor
writer auto-cleans, retries, regenerates roots or repairs current. A fresh
reader's rejection/current diagnostics remain meaningful recovery information.

B1a source handoff means its coherent private source and meaningful quick
checks at an exact commit, followed by affected independent review. Final B1a
compatibility acceptance also needs the finite original-reader pass above. It does not mean public B1, B2/status, retention, deploy, all29
acceptance or normal-package cutover. Ruby remains operational, the session
remains open, and no merge/deployment/default switch or lifecycle action is
selected.

Stable portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
