# Private generation retention and removal

This is the implementation brief for **RT1**, a private generation-package unit:
pure rotation selection and sequential local record removal. It advances the
full Go rewrite without enabling a public mutation command. The lead assigns
an implementer after the current H1 static preparation; this document does not
reassign imp5 or imp3. Imp3 retains exclusive core, registry, CLI and Process
ownership. C remains before public B1 integration.

RT1 can start on reviewed local reader/writer
**e813d3d445cb47d00ca90757ce4991374b056216**. Reviewed R2
**d2b276da171382d515d1032332986c44321d4c2c** supplies the later remote/unified
consumer contract, but is not a prerequisite merge for the four-file private
unit. Core **707c56352d6ca5207d91bc4e200f5987a5b2a7e9** was inspected only as
immutable, unaccepted context. Its listing adapter is not a lead-accepted
handoff or a license to edit the owner's worktree.

Inputs are the accepted [completion ordering](go-completion-design.md),
[Stage4 contract](stage4-design.md), [writer brief](go-generation-writer-design.md)
and [B1 core adapter brief](go-build-core-adapter-design.md). Those documents,
R1/R2, B1a/B1b and generic JSON owners remain unchanged. Retention G2 in Stage4
is distinct from the unrelated gen-data G2 provider.

## Startable scope and interfaces

Own only new files in confctl:

| File | Responsibility |
| --- | --- |
| internal/generation/rotation.go | RotationPolicy, RotationEntry and PlanRotation; exact arithmetic and original-order index selection. |
| internal/generation/rotation_test.go | Finite policy/order/time tests and read-only composition with existing local readers. |
| internal/generation/remove.go | Writer.Remove and its narrow private unlink/predicate/rmdir operations. |
| internal/generation/remove_test.go | Complete disposable tree effects, first-error residues, root lookup order and existing reader/writer composition. |

Do not modify the frozen reader, writer, current, root, date, JSON or R2 files.
No CLI availability, scheduler, remote execution, GC process, public SDK,
configuration option, new format, marker, lock or migration is in RT1. Existing
test oracles remain exact; add new source-derived cases in these files.
A comment beside the new removal method explains that it shares Writer's path
and lazy root resolver, while leaving Save and SetCurrent behavior unchanged.

Use these concrete private-package APIs:

~~~go
type RotationPolicy struct {
    Min, Max, MaxAgeSeconds big.Int
}

type RotationEntry struct {
    Date    Timestamp
    Current bool
}

func PlanRotation(
    entries []RotationEntry,
    policy RotationPolicy,
    now func() Timestamp,
) []int

func (w *Writer) Remove(build *Build) error
~~~

Policy integers are already effective values. Zero is an ordinary value, not
absence. Do not mutate their big.Int storage or any Timestamp, slice, Build or
BuildList supplied by the caller. Work on new integer/rational values; use
existing Timestamp.Seconds/Fraction/Compare or the package's existing exact
representation. The returned native indices identify the original input
entries, in iteration order; they are not remote IDs or generation selectors.
The actual slice length bounds indices. Never narrow policy integers, historical
seconds or fractions to int64, float64, time.Duration or time.Time.

The clock callback is required and returns an already valid Timestamp. Inputs
come from the accepted reader/date owners. This typed planner has no new
timestamp parser, general raw-value validator or production clock default.
It need not return an error: there is no I/O, parsing, policy validation or
fallible callback in its contract. Wrongly constructed internal values are not
a new user-input format. The future core adapter converts its ordinary clock
sample to the existing exact representation only when the planner requests it;
it must not round historical dates. It can share the existing R2 clock
construction after the owner handoff, without a second date implementation.

Core later projects BuildList.Builds or HostList.Generations into RotationEntry
and maps returned indices back to those same objects. Projection preserves
source order and has no filesystem or remote access. No generic generation
interface or collection framework is needed.

Writer.Remove is implemented entirely in the new file. Reuse existing
w.buildDir(build), w.roots and RootName; do not create another root namespace,
configuration resolver or root cache. A same-package helper, for example
w.remove(build, removeOps), accepts only the specific operations needed for
failure tests. The exported method supplies ordinary filesystem operations.
Do not enlarge writerOps, edit Writer fields, add a public filesystem interface,
or use a global test override. NewWriter's required lazy root callback remains
the production/private-root boundary.

## Source authority and exact retention selection

At e813d3d, lib/confctl/cli/generation.rb:182-271 owns policy resolution and
the rotation loop. There is no separate Ruby RotationPolicy class in the inspected
owners; the Go type above is a small proposed representation of those effective
arguments. lib/confctl/generation/build_list.rb:14-69 supplies supported local
records and stable date order. host_list.rb:74-75 orders remote records by numeric
ID. Remote ID order need not agree with age.

The source loop is:

~~~ruby
return ret if gens.count <= min
machine_deleted = 0
gens.each do |gen|
  next if gen.current
  if (gens.count - machine_deleted) > max || (gen.date + max_age) < Time.now
    ret << { host: gen.host, generation: gen }.merge(yield(gen))
    machine_deleted += 1
  end
  break if gens.count - machine_deleted <= min
end
~~~

Preserve these consequences exactly:

1. Count all supplied supported records, including current entries. If count
   is already <= min, return without visiting an entry or sampling time.
2. Walk the supplied sequence without sorting. Skip current before either
   predicate and before the trailing minimum check. Multiple current flags
   remain multiple protected entries; no inferred replacement current.
3. Compare remaining count with max first. If it is greater, select without
   accessing date arithmetic or calling now.
4. Otherwise compute exact date + MaxAgeSeconds, then sample now for this
   eligible candidate. Select only if the resulting instant is strictly less.
   Equality stays. The fraction is preserved when integer seconds are added.
5. Decrement remaining count only for a selected entry. After each noncurrent
   candidate, stop when remaining <= min. Do not add an initial max check or
   a second pass to reach min/max.

Rotation therefore has **per-reached-age-predicate clock samples**, not B1's
one build timestamp and not R2 age selection's one threshold sample. Both a
changing clock and backwards clock movement can affect subsequent candidates;
a single frozen invocation time would be a behavior change. The clock is
injected so tests are deterministic without sleeping.

Keep negative, zero, inverted and arbitrarily large effective policy values.
The Nix global definitions in nix/modules/confctl/generations.nix use types.int
with min=5, max=30 and maxAge=180*24*60*60. Per-machine and carried definitions
in nix/modules/cluster/default.nix:134-200,464-525 use nullOr int with null
defaults. Neither owns a positivity or min<=max constraint. Do not borrow
health/copy worker corrections for retention values.

The later adapter resolves each machine field with Ruby's value || global
rule: nil/false fall back, zero does not. Supported Nix policy values are
integers/null; malformed raw types are not silently coerced. Existing ordered
JSON/numeric ownership supplies exact values without a map/float64 roundtrip.
The private typed planner does not evaluate settings or install defaults.

For local rotation, the adapter loads each host's BuildList and calls
RequireResolvedCurrent **before** policy planning, even when count<=min.
An empty list with no CurrentError passes this check; an unresolved link fails.
Rejected records and their roots are absent from retention counts and are not
cleaned up. Missing current keeps R1's in-memory newest-supported choice only.
Local ordering is ascending exact Timestamp with enumeration ties retained;
remote ordering is stable numeric ID order with enumeration ties retained.
Do not sort by display name, normalize dates, merge remote/local plans, or
reuse the unified list's offsets as a retention order.

## Local removal: concrete order, path ownership and errors

The source is lib/confctl/generation/build.rb:117-150,
lib/confctl/gcroot.rb:9-28 and lib/confctl/utils/file.rb:14-20.
Remove receives the already selected supported Build. It does not reload JSON,
revalidate current, inspect the store closure or repair a partial save.

Compute the record directory with existing w.buildDir, which uses the physical
configuration path bound by NewWriter, SafeHost and Build.Name. Form record
paths by the same literal component concatenation used by Save. Root names use
RootName(host, name, component). Do not add filepath.Clean/Join to collapse
link/.., sanitize names/roles, or change the existing alias semantics.
The owning core must construct reader and writer from the same immutable
configuration identity; RT1 does not rebind a loaded record to a different
checkout.

Execute the following sequence, stopping at the first non-ignored error:

| Order | Operation | Missing/entry-kind behavior |
| --- | --- | --- |
| 1 | For components toplevel, auto_rollback, then input.<role> in Build.Inputs member order: call w.roots once and unlink dir + "/" + RootName. | Rescue ENOENT only. A dangling symlink is unlinked; a regular file is also unlinked; a directory fails. No root mkdir, pre-stat or root-directory removal. |
| 2 | Unlink record/toplevel unconditionally. | ENOENT is fatal after root removals. Directory fails; a regular file or symlink is unlinked. |
| 3 | Unlink record/auto_rollback unconditionally. | Rescue ENOENT only, including old records without the link. Other errors stop. Do this even when AutoRollback is nil or the payload omitted it. |
| 4 | For each input role in existing member order, evaluate File.exist?(path) OR File.symlink?(path), and unlink if true. | Follow the target for the existence predicate; only if false evaluate the symlink predicate. Dangling symlinks are removed, missing paths are skipped, directories reach unlink and fail. Once unlink is selected, its ENOENT is fatal if the entry vanished between predicate and unlink. |
| 5 | Unlink record/generation.json unconditionally. | ENOENT is fatal. A regular file or symlink is unlinked; directory fails. |
| 6 | rmdir the generation directory. | Missing, nonempty, symlink and other native errors stop. Never recurse. Keep its host parent and the GC-root directory. |

Root removal resolves the directory **once per component** at that component's
turn, including a missing root. Save's two root-directory calls per root are
not the removal contract. A later root/login error preserves earlier unlinks and
prevents every record-link operation. Do not hoist all root resolutions, cache
one result, preflight all entries, or retry a failed root lookup.

Use true unlink and rmdir semantics. Go os.Remove can remove an empty directory,
so it is not an interchangeable implementation of Ruby File.unlink here.
On the supported Unix build use the owning stdlib syscall.Unlink/syscall.Rmdir
operations with path/cause errors retained, or an equally narrow existing
platform wrapper. Do not add a dependency or non-Unix fallback merely for this
unit. Tests must demonstrate that an empty directory at a root/link/file slot
survives the failure. RemoveAll, walking/deleting unknown entries, shell rm and
a background cleanup are all outside the algorithm.

The private ops need only unlink, stat, lstat and rmdir, plus the already
injected roots resolver. Implement File.exist?/File.symlink? boolean behavior
at the input point, not by extending missing-error rescue to the whole removal.
For ordinary unsuccessful stat/lstat probes the predicate is false, with the
OR short-circuit preserved; failures of the actual selected unlink propagate.
Path-conversion errors such as an embedded NUL must not become a successful
predicate or be silently stripped. Preserve their failure at the reached path
operation, without prevalidating all roles before root deletion. A focused
optional original-provider check can confirm such unusual path diagnostics;
RT1 does not claim identical native error text on every platform.

Final symlinks are unlinked rather than traversed. The source still uses ordinary
intermediate path resolution: this is not a hostile concurrent filesystem or
mount sandbox. Do not add an unassigned containment policy or privileged-race
guarantee. Every test path/alias, including a slash-containing role, must resolve
inside the explicitly seeded private test trees.

Remove does not call SetCurrent and does not alter a Build.Current flag,
BuildList, index, rejected map or CurrentError. No current guard is added for
explicit removal. A successful removal of the current record can leave current
dangling; a fresh reader reports that state under R1's existing contract. Removing
another record leaves current bytes untouched. A missing current link stays
missing. R1's absent-link choice remains in memory and is not written back.

No operation restores removed roots on failure. An extra file, subdirectory,
obsolete swpin link or current.new-* inside the selected generation causes final
rmdir to fail after known content is removed; it is not an invitation to recurse.
Rejected record directories, sibling generations and unknown GC roots remain.
A second Remove is not idempotent success: roots may already be absent, then
the required toplevel unlink can fail. Do not report that partial state as a
completed deletion or automatically rerun it.

## Meaningful quick acceptance for RT1

All new tests are source-derived unless separately labeled as observations.
Use only t.TempDir-style configuration, store-target and GC-root trees; override
NewWriter's root resolver explicitly. Faking nix is insufficient because the
original and Go local filesystem owners can address GC roots directly. RT1
tests spawn no Nix/Ruby/SSH/helper children and do not use the host GC-root
namespace. There is no clock sleep or large worker allocation.

### Retention tables and exact values

Give each entry an identity independent of its date, retain input order, and
assert selected indices, exact clock-call trace and unchanged inputs/policies.

- Empty sequence; count below/equal min; current first/middle/last/all-current;
  absent current with and without other records. Current entries count toward
  limits and never cause a clock call.
- Count>max selects without the clock; later count<=max candidates use it.
  Use a panic-on-call clock in a count-only case, then a finite sample sequence
  for the mixed case. Stop-at-min prevents later access.
- At one threshold, before/equal/after differ strictly. Include fractions
  separated beyond nanoseconds, signed/very large years already accepted by
  ParseISO8601, local-zone/offset equivalent instants and epoch boundaries.
  Huge positive/negative ages use exact arithmetic with a handful of entries.
- Default effective values; zero/negative min/max/maxAge; min>max; min or max
  outside native integer range. Assert original consequences rather than
  rejecting or clamping policy.
- Equal-date ties in nonlexical enumeration order; an ID-ordered remote-shaped
  sequence with nonmonotonic dates. Never sort inside PlanRotation.
- Distinguish R2's one age threshold from rotation's per-candidate sampling.
  A clock moving across equality between candidates and a backwards sample
  sequence must preserve the original loop's outcome.
- Compose LoadBuildList with manually seeded old-compatible flakes records,
  B1a-written records, excluded legacy/corrupt records, unknown nested metadata,
  absent/broken/external/non-symlink current. Call RequireResolvedCurrent at the
  adapter-equivalent point before PlanRotation, even for a generous minimum.
  Assert supported counts/warnings and complete unchanged private trees.
  Do not add a new parser or modify R1's error rules to make a test pass.

### Destruction effects and failures

Seed known bytes and modes in every regular file and directory, exact symlink
text, a supported record with ordered input roles, a sibling generation, current,
a rejected record, unknown root entries and store-target sentinels. Snapshot the
**entire bounded seeded forest**, not just expected missing filenames. Record
entry kind, mode, bytes or link text before and after. Observe parent changes
honestly; do not require an unmodified directory mtime after an unlink.
Use a fixed private umask where creation modes matter.

1. Happy removal with at least two input roles proves root order, one resolver
   call per root, known content order, final rmdir and untouched sentinels,
   parent directories/current/siblings/rejected content. JSON bytes do not get
   rewritten before deletion. A regular file in a normally symlink slot is
   removed as the source does; all external target contents remain unchanged.
2. Roots: absent directory/entry, dangling link, regular file, directory,
   non-directory ancestor, first/second/input-root failure and resolver error
   after an earlier root removal. Assert complete residue and no later calls.
   Missing roots do not skip record removal. ENOTDIR/EACCES are not ENOENT.
3. Required toplevel or JSON absent, dangling, regular, or directory; rollback
   omitted/missing/dangling/directory even with a nil payload; each input
   missing/dangling/regular/directory. Include input predicate short-circuit
   traces and disappearance after true predicate. Use injection for permission
   failures so the suite is independent of runner UID.
4. Inject failure at every reached unlink and at rmdir. Expected residue is the
   successful operation prefix only, without reconstructed roots/files or
   later operations. Extra final file/child directory leaves an otherwise
   stripped generation directory; a directory symlink is not rmdir'd through.
5. Remove the selected current record: the current link survives byte-for-byte,
   then a fresh R1 load reports unresolved current. Remove a noncurrent record:
   other state/current stays valid. Reuse the stale in-memory list only to
   assert it was not mutated; do not present it as a fresh filesystem view.
6. Two sequential selected local records: success on the first, failure on
   the second, third untouched. The private caller loop in the test stops on
   that error; this does not introduce a batch scheduler or public leaf.
   Retrying the failed object's removal is tested only as a new explicit call
   with its actual residue, not an automatic recovery path.
7. Compose CreateFlake -> Save -> SetCurrent -> reader -> Remove with private
   roots; also load an older supported record lacking the rollback link and
   with inputsInfo spelling, null/absent rollback and extra metadata. Observe
   the same deletion path without a schema rewrite. Manually seeded “Ruby
   layout” cases are source fixtures, not a claim that Ruby ran.
8. Reuse physical path ownership with a symlink spelling and a link/.. spelling
   of the same configuration. In a separately seeded moved-checkout case,
   inject the new private namespace and prove the old private root entries
   remain. Assert literal slash-to-colon host and existing role/path behavior,
   with every alias target inside the test forest. No migration/old-root scan.

The package owner runs gofmt checks for the four new files, focused
go test ./internal/generation and go vet ./internal/generation in the declared
development tools; existing reader/writer tests must still pass at the committed
combined head. Record which original-adapter cases were skipped and why.
An intended source commit and mandatory affected independent review follow quick
checks. This planning document itself runs none of those commands. Review should
focus on exact numeric/time arithmetic, unlink/rmdir versus path aliases, missing
cases, access order, residual state and unchanged frozen files.

## Later exclusive core, remote and GC handoff

The later public owner consumes RT1 and reviewed R1/R2/B1 roots after the reader
handoff/review and normal Stage4 integration ordering. Source context below
specifies its boundary; it is not part of the four-file assignment.

**Removal selection and confirmation.** Reuse existing SelectGenerations, its
remote-before-local loading, scoped selection/current/rejected behavior, numeric
rules and unified insertion order. Do not add managed/runnable filtering to
generation rm or rotate. Default scope is local; explicit remote-only must never
touch a local reader/root. Empty rm prints “No generations found”. Confirm the
complete selected list before destruction, including the source GC message.

**Unified destruction.** For each selected unified record, remove its Build first,
then its Host. Missing sides are skipped. A local error prevents that record's
remote action; a remote error after local success leaves the local deletion.
Append a host to changed_hosts only after the whole selected record succeeds.
Stop on the first failure; previous complete removals remain, later records and
post-GC do not run. Core checks its existing cancellation state before proceeding
with later records/actions. Private Remove adds no signal owner or context
framework; real interruption inside native filesystem operations remains a
separate observed gate. Keep source messages/presence strings. No implicit old selector,
local current veto or automatic current repair is added.

**Remote removal.** lib/confctl/generation/host.rb:28-32 supplies literal argv:

~~~text
nix-env     -p PROFILE --delete-generations FULL_DECIMAL_ID
carrier-env -p PROFILE --delete-generations FULL_DECIMAL_ID
~~~

Use the ordinary command for noncarried machines and carrier-env for carried
machines. Preserve arbitrary Host.ID with String(), no native narrowing.
The source fails “machine control not available” without its control adapter.
The existing connection owns carrier routing, argument quoting, environment,
stdin, logging, cancellation and the sole child wait. Completed ordinary nonzero
raises through MachineControl.execute; it is not a GC false-result aggregation.
Remote current protection, if any, belongs to nix-env/carrier-env's result.

Use the existing machine profile: /nix/var/nix/profiles/system normally,
or /nix/var/nix/profiles/confctl-<safe carried alias>, where slash becomes colon.
Do not manufacture a new remote script/protocol or bypass the reviewed SSH owner.
Core can inject a literal-argv delete callback into its small sequential
coordinator; R2's query runner/parser and models remain frozen. No remote Destroy
method, transport or process ownership change is required for private RT1.

**Rotation orchestration.** Build all remote deletion rows first, then all local
rows, in machine inventory order, before confirmation or any deletion.
Remote status queries finish before their inventory-ordered plan collection;
skip nil remote lists. For locals call RequireResolvedCurrent before planning.
Rows retain type/name/ID from their original side; do not unify duplicates across
remote and local plans. Empty rotation prints “No generations to delete”.
Delete sequentially in the completed plan's order and record successful changed
hosts afterward. A failure while preparing any plan causes no deletion, while
a later execution failure retains all prior effects.

**GC target policy.** Both rm and rotate first require remote && gc. After success,
walk selected machines in inventory order, keep changed hosts, map carried
machines to their carrier, skip a missing effective target, and deduplicate by
effective machine name retaining first insertion. Preserve the distinction:

- rm calls run_gc even for an empty constructed target set.
- rotate reads global hostGenerations and requires the effective machine's
  buildGenerations.collectGarbage OR global hostGenerations.collectGarbage.
  This is literally generation.rb:100, not hostGenerations on the machine,
  and not “false overrides global true”. Call run_gc only if targets remain.
- Standalone collect-garbage filters runnable machines and fails
  “No machines to collect garbage on” for none. This is distinct from the two
  post-mutation empty-set paths. No developer-host GC shortcut is added.

**GC process and progress.** The core owner uses existing Nix/MachineControl and
the sole runner/waiter. nix-collect-garbage has no extra argv. Preserve separate
stdout/stderr framing, actual raw logging, source tail flush after a completed
normal result (including false), separate infrastructure errors and TTY/live
resource lifetime. Normal failed results contribute host names in completion
order, not sorted inventory order. Keep the source
“Gargabe collection failed on: ...” diagnostic unless separately corrected.
Both original UI branches already collect executor failures; do not revive the
withdrawn missing-variable suspicion.

Retain exactly the two accepted intentional GC progress corrections: expose the
raw line, and count a path only for a matching deleting-store-path line. Ruby
initializes @path=false and path? tests !nil?, and supplies no line accessor
although callers use it. Fake-stream cases must show the original defect and
the chosen Go result without modifying historical captures; no new progress
or terminal behavior is implied.

The **max-concurrent-gc decision is still unselected**. The source parses an
arbitrary Integer with default5 and requests exactly that many workers;
zero/negative runs no queued work. No clamp, implicit minimum, positive-only
correction, HC/copy policy, universal cap or unchecked native conversion has
been accepted. Before the affected GC execution is enabled, lead must choose
the exact representability/resource and nonpositive-worker behavior with its
visible source difference and finite tests. A parser/decision test uses huge
numeric tokens, never a huge pool/workload. This decision does not block RT1,
reader/listing/C, private B1, or separately tested remote-removal composition.

## Root/provider, compatibility and recovery boundaries

Private tests supply explicit private roots. Production later reuses the
accepted B1-L root/login prerequisite: lazy declared
pkgs.coreutils/bin/logname, literal argv, inherited fd0 and captured streams,
with source-backed login/no-login validation before public root effects.
Etc.getlogin feeds File.join directly in the Ruby root owner; nil is an error.
No USER, os/user, numeric UID or empty-login fallback is selected. Do not run
a logname child through the current pipe-stdin captured Process by convenience.

The production closure must resolve at every existing removal root demand,
once per component, in the sequence above; it does not cache a successful login
or normalize arbitrary login characters. Root identity remains physical checkout
path -> SHA256 first eight hex digits under per-user/<login>/confctl-<hash8>.
Retain the exact reviewed path owner and its known provider limits. Private
injected roots prove filesystem behavior, not installed logname equivalence,
Nix GC reachability, permissions, mount behavior or real process cancellation.
The provider/package seam is a later coherent prerequisite, not an RT1 gap.

There is no persisted schema change: supported flakes records from Ruby and Go
share paths, mode, dates, ordered inputs and metadata; missing old rollback links
remain supported. Removed records cannot subsequently be read by either version.
Rejected legacy/unknown/corrupt records, their roots and old caches stay untouched.
Counts therefore need not predict total disk usage or closure reclamation.

Sequential mixed-version use requires no coordinated fleet upgrade.
Simultaneous mutating clients and adversarial concurrent path replacement are
not made safe by this port. Moving a checkout changes its root namespace;
neither remover nor writer searches/migrates old roots. Local deletion unlinks
roots and record entries, not the store targets themselves. Later local or
remote GC may reclaim unreferenced closures; remote profile removal is a separate
irreversible effect. No atomicity across roots, files, records, machines or
local/remote halves is promised.

After failure, stop and describe the completed prefix and actual residue.
Fresh reader diagnostics, the command log and a retained inventory identify
what still exists. Software rollback changes the executable; it cannot recreate
deleted records, roots, remote profile entries or collected closure contents.
Operator recovery requires deliberately retained state/closures and an explicit
plan; this unit supplies no repair, retry, reconstruction or automatic fallback.
Do not translate cancellation into an assertion that a remote action never ran
or that already completed local deletions were undone.

## Subsequent verification and owning prose

Keep acceptance layers distinct:

| Layer | Concrete finite checks | What it establishes |
| --- | --- | --- |
| RT1 quick source/disposable | Policy tables, private operation traces, complete seeded trees, old-layout and B1a composition; four-file diff and existing generation regressions. | Private source algorithm and observed disposable filesystem effects. No public leaf or Ruby runtime equality. |
| Optional original adapter after committed review | Original Build/BuildList/GCRoot/Generation rotation owners with private ConfDir and GCRoot.dir, fixed injected Time.now sequence, finite policy/removal cases and exact snapshots/status/streams. | Actual pinned Ruby comparison for selected cases, including entry-kind/path-conversion diagnostics. No untouched packaged-CLI claim. |
| Exclusive core scripted unit | Confirmation/refusal, scope/current/rejected rules, remote/local row order, local-success/remote-failure, later hosts untouched, full decimal argv, carrier dedup/policy and empty-set differences; fake children and private roots. | Adapter integration and documented partial effects without fleet mutation. |
| Later native/package/mixed unit | Finite login/no-login provider tests, declared package composition, Ruby-written/Go-removed and Go-written/Ruby-removed private records, bounded original remote-helper adapters, actual process cancellation/TTY and separate GC progress cases. | Only the exact installed/provider/terminal cells actually run. No universal parity or I2 resolution. |

The optional Ruby adapter may extend the existing explicitly enabled
CONFCTL_GENERATION_RUBY tier in a separately owned new test file. Load immutable
original classes rather than a live full CLI. Stub both ConfDir and GCRoot.dir
before any mutation; use controlled TZ/clock and fake MachineControl. Fixing PATH
or supplying fake nix alone is not sufficient isolation. Do not reuse frozen
runtime roots, old Expected, normalizers or captures. Record complete native
status and separate streams/effects for both sides; stop the finite case on
unexpected path/child/provider, preserve the result, and route a mismatch rather
than retrying or changing the oracle.

Long or uncertain-duration checks and package/native/PTY comparisons follow
committed affected review and a fresh policy watcher under a separate concrete
verification assignment. No public target, real store deletion, profile mutation,
activation, original held evaluator, I2 or handle79393 is selected by this plan.
A passing private suite neither resolves those gates nor blocks unrelated
rewrite families while they remain open.

When public mutation is implemented, update confctl's owning README sections
“Local generation formats” and “Rotate build generations” with strict age/order,
current-link and partial-deletion behavior. Keep command/help facts in the
existing registry/docgen path and compatibility command/interface references;
do not hand-adjust historical generated Markdown fixtures. The existing
docs/swpins-to-flakes.md “Saved generations and GC roots” and “Rollback”
sections own the older-format/retained-closure boundary. Link any concise
repeatable partial-removal recovery explanation there rather than implying
that the port migrates or resurrects old records. Correct unrelated-looking
example mismatches only in their separately owned prose change. Lead retains
the main user-facing writing pass; no project prose edit is included here.

## Release and next assignment

Assign **RT1: four new generation files on reviewed e813d3d**, with the APIs,
exact source order and finite disposable acceptance above. No essential existing
reader/writer API change is needed: a new method in remove.go can use the
already reviewed private Writer fields/helpers. Source implementation proceeds
without R2/core WIP, production login, Nix or a GC worker decision. Hand back
the committed exact head, four-file diff, quick results and independent affected
review before selecting longer checks.

The later exclusive public handoff needs accepted reader/core/C ordering, the
production root/provider prerequisite, scripted remote/unified composition and
a separately dispositioned GC worker contract. It does not need a new decoder,
date model, root namespace, process scheduler or transaction framework.

This artifact is design/source inspection only. No source implementation, tests,
Ruby/Nix/provider/package execution, runtime deletion/GC, review, lifecycle or
portal operation occurred for it. Existing designs/state/plan/application files,
all historical fixtures/captures and handle79393 are unchanged. The session stays
open.

Stable session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
