# Stage 4: generations, comparisons, build and garbage collection

Source-grounded implementation/verification brief for the [Go rewrite plan](go-rewrite-plan.md),
2026-10-10. Ruby authority is `cc40679d267165aecfa569128438bb55fe910268`;
the inspected Go boundary is `a3198567b705e74cf72805440c4163f8768fecd9`.
Source conclusions are S and proposed implementation/checks are P. Nothing here
adds runtime observations to the 41 retained references or proves all 29 leaves.
[Stage 2](stage2-design.md) owns module promotion/configuration/extensions;
[Stage 3](stage3-design.md) owns inputs, Git, SSH and gen-data. Deployment,
activation, profile setting, rollback execution and health checks remain Stage 5.

## Slices, interfaces and completion

Use the accepted root-module destinations below after promotion. Implement each
row separately, with targeted quick checks, an intended commit and independent
affected review before longer integration checks. No review is assigned by this
planning document. Stage 1 declarations remain the sole parser/help authority;
the [original declarations][app] and [catalogue][commands] supply flags and arity.

| Slice | Deliverable and owning files | Completion gate |
| --- | --- | --- |
| R1: local readers | `internal/generation/{build,list,time,roots}.go`: `LoadBuildList`, `ResolveBuild`, root identity calculation | Supported/rejected formats, ordering, selectors, current links and Ruby/Go cross-reader fixtures pass without writes. |
| R2: remote and unified readers | `internal/generation/{host,unified,selection}.go`; extend the existing core status query adapter | Exact profile script/parser, carried routing, merge order and selection tests pass. Replace the prototype's separate local counter with R1. |
| C: comparisons | `internal/core/compare.go`, private `internal/ui/pager.go`; `diff`, then `changelog` using Stage 3 Git mirror | Current-configuration and selected-generation modes, partial metadata, pager/first-failure transcripts and offline Git fixtures pass. |
| B1: generation writer/build | Writer/root methods in `generation`; `internal/build/{plan,run,progress}.go`; `internal/core/build.go` | Partial state/root transitions, reuse, grouped builds, actual process framing and tiny-build acceptance below pass. |
| B2: full status | `internal/core/status.go`, R1/R2 and B1 | Default build, named/numeric/current generations and existing generation=none all have source-compatible effects, query order, concurrency and tables. |
| G1: listing | `internal/core/generation.go`: `generation ls` | Local/remote/both selection, rejected/current cases and ordered dynamic columns pass. |
| G2: deletion and GC | Same core owner, `generation` deletion/rotation functions and private Nix GC progress adapter | `generation rm`, `rotate`, `collect-garbage`: partial deletion, carrier policy, fake-process/PTY checks and numeric resource gate pass. |

R2 depends on R1; C on both readers and Stage 3 services; B1 follows C, B2 uses
B1, and G1/G2 follow. Expose only completed command/mode availability. Existing
ls, status-none and site commands remain available. Unfinished leaves/modes fail
before logs or effects. No new CLI flag, public SDK method, hook or Nix output API.

Keep dependencies narrow: generation readers receive paths and a warning sink;
writers receive the same roots/login identity and clock; remote readers receive
the existing SSH runner and machine/profile data. Build receives ordered machines,
the existing Nix adapter and generation operations, not public extension objects.
Core owns selection, confirmation, tables and command logs. Add only the streaming
stdout/stderr callbacks needed by build/GC to Stage 3's process owner. Do not
replace its argument quoting, exit-versus-spawn error, cancellation or ownership
contract. Cancellation stops further local work; it does not roll back earlier
files/roots or establish that remote commands stopped. Characterize signal exits.

## R1/R2: state and selection before mutation

[Build][build-record] reads `.confctl/generations/<safehost>/<name>/generation.json`.
`safehost` replaces `/` with `:` only. Accept only `mode: "flakes"`; missing mode,
software-pin modes and unknown modes remain rejected. Toplevel is a required
nonempty string; auto_rollback may be absent/null/string. Missing inputs means
an empty object; explicit null is invalid. Preserve string-to-string input paths,
the `inputs_info`/`inputsInfo` fallback and nested metadata. Ignore extra record
fields when reading, without rewriting records. Keep missing rollback-link
compatibility and kernel/bzImage symlink inspection; do not invent legacy conversion.

[BuildList][build-list] ignores symlink directories, reports invalid records and
leaves their files/roots intact. Keep rejected-name reasons, stderr warnings and
the existing log copy when logging is open. Sort valid entries by parsed date,
not directory name. Characterize equal-date ordering from directory enumeration;
do not introduce a lexicographic tie-break or Go map iteration. Ruby Time.iso8601
accepts more than RFC3339Nano: whitespace, case-insensitive T/Z, signed years,
optional/local zones, several offset spellings and arbitrary decimal fractions.
The private time reader must follow the pinned grammar and preserve comparison
precision; bounded calendar/local-TZ characterization precedes reader acceptance.
The prototype's RFC3339Nano counter is not the complete reader contract.

Resolve `current` by basename membership **and** realpath equality with that
generation directory. Valid relative/absolute links work; broken/external links
and an existing non-symlink produce an unresolved-current error. If current is
absent, select the newest valid record in memory, with the source warning when
rejected records exist; do not repair the link. A named valid record remains
selectable despite a bad current link. Explicit rejected names fail with their
reason; numeric selection refuses ambiguity whenever rejected entries exist.

Local numeric selectors match only `-?\d+`: 0 is newest, positive n is index n-1,
and -1 is the penultimate entry. These are decimal selector strings, not the
registry's radix-aware Integer options. No machine-int overflow/truncation:
compare a parsed arbitrary integer with list bounds before conversion. `current`
is the resolved link, not numeric zero. [Cluster lookup][lookup] prints resolved
and missing machines, refuses no matches and confirms a partial match using the
existing yes/empty-response behavior; unmatched machines are then removed.

[HostList][host-list] keeps the existing `realpath`/profile-link shell script,
semicolon fields, numeric ID sort, malformed-line warning and epoch coercion.
Use the carried machine's profile through its carrier's connection. Preserve
uptime-before-profile-query, query failure boundaries and partial status fields.
Do not replace the script with a new remote protocol or profile mutation.
[UnifiedList/Unified][unified] first receives remote entries, then local entries;
match host+toplevel, with name+inputs distinguishing multiple local builds.
Retain first-match attachment, date ordering and combined/local/remote current
flags. Remote ID is not a unified-list numeric offset.

Generation commands select machines without an extra managed filter. Default
scope is local if neither local nor remote is enabled; remote-only must not load
or reject local state. Remote queries use selected-machine-count workers and
inventory-ordered collection. [Selection][generation-cli] supports all, current,
old, strict age `< now-N*86400`, unified numeric offset and name patterns. An
out-of-range numeric offset falls through to name matching in this handler.
`old` and local rotation require resolved current. Preserve this distinction
from cluster's per-host generation lookup. Table rows sort by name then host;
input columns follow first occurrence, with existing short-revision formatting.

## C: comparison, Git and terminal behavior

[Comparisons][compare] select managed machines, confirm before queries and have
no added empty-selection error. With generation supplied, read its stored input
metadata; `none` is a literal generation name here. Without it, evaluate current
inputs per host, retaining per-host StandardError-to-unknown handling. Do not
forward comparison max-jobs/cores to an evaluator which originally ignores them.

Query machines sequentially inside the pager block, using uptime and deployed
inputs without generation/toplevel queries. Offline machines print and continue.
Roles are the sorted union, then the original Ruby-pattern filter; empty roles,
unknown revisions, no matching roles and unchanged revisions have distinct output.
URL changes alone do not count as revision changes. `diff` prints revision arrows
and the target-or-deployed URL; it does not run git diff. Downgrade reverses sides.
`changelog` reuses Stage 3 mirror setup/fetch and the original log range/options:
left-right/cherry-mark/no-decorate, oneline unless verbose, patch when requested,
and max-count50 only when neither verbose nor patch. Missing URL/revision is
unavailable; an individual Git error prints its message and processing continues.

Pager selection uses stdout/stderr TTY plus nonblank PAGER, with the pinned
tty-pager0.14.0 GIT_PAGER/PAGER/git-config/default search, lazy startup and close
semantics. Do not eagerly prefetch remaining hosts: PagerClosed ends the enclosing
block. Cover early close, stderr, subprocess failure and fallback paging. The
dependency's NullPager currently writes only when its output is a TTY, predicting
suppressed comparison-body output in a pipe. This is source inference, not a
captured result. Lead accepted preservation and a bounded original pipe/PTY
characterization gate; no redirected-output correction is approved. If a fix is
warranted afterward, propose exact old/new bytes before changing the contract.
Headers/prompts outside the pager retain their own stream behavior. This gate
does not block reader slices. See dependency source below.

## B1/B2: build ordering, persistence and status

[Build orchestration][build-cli] selects managed machines (including carried
machines), refuses empty selection, confirms and calls the build service. There
is no standalone-build hook. Keep common settings/impure/PWD, machine keys and
legacy NIX_PATH behavior in the existing Nix owner. max-jobs/cores are string
options, including `auto`, unlike GC's Integer. Preserve explicit/default/omitted
values and existing failure-triggered Nix compatibility fallbacks; no new retry.

[Nix build][nix-build] evaluates buildPlan and constructs toplevel/autoRollback
installables per ordered host. Ordinary mode makes one group; legacyNixPath groups
equal input-path maps in first-seen order and requires the existing impure guard.
One Time.now supplies all groups. Groups execute sequentially; the first failure
stops later groups. Keep the separate batched output-path evaluation after
`nix build --json --no-link`, existing machine-key aliases/fallback, deduplicated
apply keys and lazy inputsInfo evaluation only for newly created generations.
No package/client/source substitution or synchronization with helper removal.

Reuse is the first date-ordered generation with equal toplevel and input-path
map, **not** equal autoRollback/inputsInfo. It sets current immediately and does
not refresh metadata, date or roots. Reused results precede pending new results
in return/summary order. A later output/metadata/save failure can leave earlier
current links changed. Preserve per-host validation/mutation order rather than
prevalidating or transactionally staging the whole batch.

New records use local-time `%Y-%m-%d--%H-%M-%S`, second precision; same-second
collisions fail without a suffix. Save order is directory, toplevel link,
auto_rollback link, ordered input links, pretty generation.json plus newline,
then roots. Set current afterward via the existing temporary relative symlink
and rename. Failed saves/root additions/current renames retain completed partial
writes; readers must handle them. Do not add cleanup, rollback or a coordination
lock. Parsed metadata remains lossless enough for the old reader and comparisons.

[Root identity][roots] uses realpath configuration directory, first eight SHA256
hex characters and Etc.getlogin: `/nix/var/nix/gcroots/per-user/<login>/confctl-<hash8>`.
Root names are `<safehost>-generation-<name>-toplevel`, `-auto_rollback` and
`-input.<role>`, targeting local generation symlinks. Preserve roles and aliases;
do not substitute environment USER or a different escaping/hash algorithm.
Missing-login behavior needs a focused source/dependency test, not a new fallback.
Moving a checkout changes the root namespace; no automatic old-root migration.

[Build progress][build-progress] consumes stderr line buffers while preserving
raw command logs/stdout JSON, initial zero totals, both supported summary forms
and success/error flush behavior. Confirm terminal and nonterminal output, build
group/log-path messages, log keep/unlink and first errors at the actual CLI boundary.

[Full status][status] without generation builds first. Explicit generation uses
stored target inputs and toplevel; generation=none neither builds nor checks a
target toplevel. Default build mode then reevaluates current input metadata;
do not reuse the just-written record as a cache. Keep original selected-machine
worker count, even if generation selection later excludes hosts. Per-host order
is uptime, optional running/profile toplevel, profile generations, then inputs.
Carried machines use their own profile/machine metadata through the carrier.
Preserve normal command failure versus spawn/error distinctions and each partial
field; failed input reads become unknown. Tables retain local:remote counts,
sorted role union, duration edges, online/outdated coloring and extra deployed
roles. Offline/outdated status alone does not change the successful CLI exit.

## G2: mutation, rotation and accepted GC corrections

[Removal][generation-cli] has no implicit old selector or added current guard.
Confirm the complete selected list, then destroy sequentially. A unified entry
deletes local state before the remote profile entry; failure leaves earlier
deletions intact. Local destruction removes roots first, then links/record/dir;
ignore only the source's specific missing-file cases and do not repair current.
Remote destruction uses `nix-env` or carried `carrier-env -p ... --delete-generations`
through the existing connection. Collect changed hosts only after successful
destruction. Optional remote GC maps carried machines to carriers, skips missing
targets and deduplicates in inventory order. No local host GC command is added.

Rotation computes remote deletions first, then local deletions, before confirmation.
Use per-machine min/max/maxAge with source `||` fallbacks (zero is truthy);
defaults are min5, max30, maxAge180*86400 seconds. Skip current; delete in existing
order while count exceeds max or age is strictly older, stopping at min. No new
validation/reinterpretation of the policy. Preserve exactly [line100][rotation-gc]:
effective machine `buildGenerations.collectGarbage` OR global
`hostGenerations.collectGarbage` controls post-rotation GC. It is not a per-machine
hostGenerations rewrite. Standalone collect-garbage uses runnable machines and
refuses an empty set; generation commands themselves do not add that filter.

Lead accepted two intentional Go corrections in [GC progress][gc-progress]: expose
the raw line to the UI, and treat only a matched deleting-store-path line as a
path (the Ruby false-initialized field currently passes `!nil?`). Characterize
the original failure and corrected behavior with fake processes and PTYs before
G2 closes; document the intentional difference outside the immutable 41 corpus.
Both original branches already collect `failed` from executor results, including
TTY lines354-359. Preserve completion-ordered failure collection and existing
messages; the earlier suspected missing-variable defect was withdrawn.

max-concurrent-gc remains arbitrary-precision parsed Integer, default5. The Ruby
executor requests exactly that many workers; zero/negative requests execute no
queued jobs. No cap, clamp or implicit minimum is accepted. Representability and
resource-exhaustion semantics require lead disposition before G2 enables affected
execution; do not allocate enormous test workloads or narrow the shared parser.
This gate does not block readers, comparisons or build. Streaming GC retains
both output streams, per-host summaries, normal false-result aggregation and
separate process errors. No live host GC is part of verification.

## Verification, compatibility and recovery gates

Preserve the existing 41 fixture/reference/provenance/normalizer files. Add focused
new tests beside their owners and new, separately identified characterization
fixtures. The Ruby [generation specs][generation-spec] already isolate ConfDir
and GCRoot.dir: reuse that explicit adapter tier for original-writer comparison,
without calling it untouched packaged-CLI evidence. Faking nix alone is unsafe
because original GCRoot writes absolute host paths directly. Production root
defaults stay exact; Go tests inject private temporary roots/login/clock only
through internal constructors, never a new operational flag or SDK setting.

Quick checks exercise actual CLI routing/availability, help and logs as well as
the private owners: corrupt/rejected/current/numeric/date/alias readers; each
write/root/delete failure boundary; Ruby-written state read by Go and Go-written
state read by Ruby; reruns/reuse after interruption; remote profile/partial errors;
comparison pager close and Git failures; grouped builds/stream chunks; status
none/default/selected modes; rotation thresholds and corrected GC progress.
Control TZ/time, feed explicit timestamps and check exact link targets/JSON field
types/order, exits and raw events. Do not normalize signal results, state mutations
or causally ordered subprocess effects. Concurrent event comparisons may retain
independent completion order without inventing serial equivalence.

Run focused Go packages, then the complete promoted module and its race checks
under declared tools, plus retained CLI/SDK/reference regressions and relevant
Ruby reader specs. Lead selects the exact commands after each small slice lands;
known quick checks precede the intended commit and mandatory affected review.
No API credentials, production SSH targets, mutation of a normal checkout or
host GC-root path is permitted in these tests. No new runtime measurements.

After review, a fresh watcher may run a bounded tiny-build/state integration:
genuine unchanged mkConfctlOutputs/module metadata, a tiny configured build
attribute and the original rollback helper, with exact frozen inputs and cached
prerequisite closures. Inspect the complete offline plan first; reject unexpected
kernel/toolchain/standard-package work. Use a separately proven disposable store
and root namespace with no writable host GC-root exposure. Verify exact outputs,
state/roots, reuse, old/new readback and failure recovery; do not reuse an image
or run fleet activation/GC merely because old benchmark infrastructure exists.
If that isolation/cached plan is unavailable, record the integration blocker.

Support sequential Ruby-to-Go and Go-to-Ruby use of the accepted flake generation
format. Simultaneous mutating clients are unsupported; no new shared lock promises
otherwise. Read-only inspection never deletes rejected records or repairs links.
Software rollback keeps generated state and roots; lost roots or deleted remote
generations are not recreated by reinstalling the old CLI. Preserve partial-state
diagnostics and provide the owning recovery explanation with implementation.
Feature packages remain opt-in. No default switch, production operation, new
Nix API, migration, SDK expansion or repository integration is authorized here.

## Source map

Links pin original source; ranges in the prose name the owning behavior. Existing
specs are implementation evidence, not a claim that they ran during this design.
Pager dependency: installed pinned tty-pager0.14.0 at
`/nix/store/z126jpcgqyvl5fmcddksr1aczyll0f27-confctl-deps/lib/ruby/gems/3.4.0/gems/tty-pager-0.14.0/lib/tty/`:
`pager.rb:63-93`, `pager/null.rb:11-24`, `pager/system.rb`, `pager/abstract.rb` and
`pager/basic.rb`. Ruby date grammar: pinned3.4.9 `lib/ruby/3.4.0/time.rb:623-652,721-730`.
Current Go gaps are in `experiments/confctl-go/internal/core/status.go` (count-only
profile/local readers) and `internal/cli/registry.go` (typed registry); move them
only through Stage 2's mechanical promotion, not as part of this design task.

[app]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/app.rb#L188
[commands]: ../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/docs/compatibility/commands.md
[build-record]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/generation/build.rb#L51
[build-list]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/generation/build_list.rb#L14
[lookup]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/cluster.rb#L1159
[host-list]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/generation/host_list.rb#L1
[unified]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/generation/unified.rb#L33
[generation-cli]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/generation.rb#L5
[compare]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/cluster.rb#L1385
[build-cli]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/cluster.rb#L1252
[nix-build]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/nix.rb#L104
[roots]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/gcroot.rb#L9
[build-progress]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/nix_build_flake.rb#L1
[status]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/cluster.rb#L116
[rotation-gc]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/generation.rb#L100
[gc-progress]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/nix_collect_garbage.rb#L4
[generation-spec]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/spec/generation/build_modes_spec.rb#L1
