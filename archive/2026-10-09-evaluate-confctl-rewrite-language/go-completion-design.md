# Go completion supplement

The target is the complete Go product described by [go-rewrite-plan.md](go-rewrite-plan.md), not completion of the parked evaluator investigation. This supplement records the current application boundary and assignable implementation units. It does not authorize production/default cutover, merge, deployment or session closure. Ruby remains operational until explicit cutover; benchmarks remain canceled.

The [next-units supplement](go-completion-next-units-design.md) supplies H2 auto-rollback, independent Stage5 health-check, deploy interfaces, the T1b backend nomination and T2 staged-content/trust recommendations, including the lead's current worker-count and renderer decisions.

The [H3/H4 helper brief](go-helper-netboot-design.md) supplies coherent netboot builder and kexec source/test/package/module units, exact mixed-version file/menu/JSON contracts, the accepted old-root cleanup boundary, and explicit transport/argv/temp-file behavior. It owns the current preserve-or-correct decisions for those two helpers.

Baseline inspected: confctl feature `bbde13f86ff6dae3f63c3b4de7ad5446a2907851`, clean working tree, five commits ahead of its recorded remote tracking branch. The root Go module and configuration/input/test-connection handlers already exist. Older prototype-only phase descriptions are historical. Current source, committed tests and their actual run/review receipts must be distinguished. The eight held design documents are inputs and remain unchanged.

## First assignable briefs

Lead accepted R1 for implementer3 and SSH for implementer1 on an isolated confctl-ssh branch. The remaining owner allocations below are proposals for lead assignment. Architect owns this supplement; implementers own application changes. Shared registry/CLI integration has one lead-assigned owner. Completed inventory pointers come through lead; no unfinished root or process is taken over. Implementer0's handle79393 remains untouched.

### R1: generation records and local selection (Stage 4)

**R1 source delivered:** immutable `be43bd45565d5bd74fe0c20f9c91f57cd3f7fc3c` contains the nine reader/test files below. This continuation inspected that commit, not imp3's working files; it does not invent a test-run or review result. Lead supplies the committed-unit handoff and affected review disposition before R2 takes it as its accepted base. R1 remains independent of evaluator/I2/SSH. Read [stage4-design.md](stage4-design.md), sections R1/R2 and verification, then Ruby `lib/confctl/generation/{build,build_list}.rb`, `lib/confctl/gcroot.rb`, `lib/confctl/conf_dir.rb`, and `lib/confctl/cli/cluster.rb` generation lookup. Use `spec/generation/build_modes_spec.rb` as existing test input, not as proof of execution. `internal/core/status.go:localGenerationCount` at that head is still an incomplete counter, not the reader implementation.

**Owned files:** new `internal/generation/{build,list,time,roots}.go` and their tests. Expose a private read-only model and `LoadBuildList`/`ResolveBuild` functions; inject configuration root, filesystem enumeration, warning sink and time-zone context where needed. Compute root identity separately; this unit never creates, changes or removes a GC root. Return valid ordered records, rejected-name reasons, resolved current or its error; retain ordered/numeric nested input metadata rather than decoding through float64. No public SDK, CLI flag or persisted schema change. Leave CLI availability, build/deploy/GC and the existing status path unchanged until the next integration commit.

**Invariants:** explicit `mode: flakes`; nonempty string toplevel; optional/null/string auto_rollback; absent inputs is an empty object but explicit null is invalid; string input paths; Ruby truthiness for inputs_info/inputsInfo fallback; unknown fields are read without rewrite. Preserve kernel/bzImage symlink inspection. Ignore symlink directories, retain rejected files/roots, sort by actual parsed date and preserve the source's enumeration behavior for equal dates. Implement the pinned Ruby ISO8601 grammar/precision rather than silently accepting only RFC3339Nano. Characterize local-zone/calendar edges before claiming that reader complete.

Resolve current with basename membership **and** realpath equality. Missing current selects newest supported generation only in memory, including the existing warning when rejected records exist; bad/broken/external/non-symlink current stays an error and is never repaired. Explicit valid names remain selectable despite bad current. Rejected names preserve their reason; any rejected record makes numeric selection ambiguous. Decimal selectors match `-?\d+` only: zero=newest, positive n=index n-1, -1=penultimate. Bound arbitrary integers against list length before native conversion; do not apply the registry's radix-aware Integer grammar.

**Acceptance:** table-driven source-backed cases for missing/null/type errors, old rejected formats, extra metadata, ties, local zones/fractions, current aliases, dangling/external links, numeric bounds and warning ordering. Snapshot the disposable tree before/after every read and assert no writes. Add new explicitly labeled Ruby-reader/writer adapter fixtures in private ConfDir/GCRoot roots, with controlled TZ/clock; do not change historical Expected/fixtures/normalizers. Initial R1 proves Ruby-created records read by Go. Go-created records read by Ruby belongs to B1, where a writer exists. Quick checks: `go test ./internal/generation` and retained core/CLI regressions in the declared environment. Commit and obtain affected independent review before longer compatibility integration. No Nix, fleet or host GC-root mutation is needed for R1.

**Next boundary:** R2 adds exact remote profile parsing and unified matching in `internal/generation/{host,unified,selection}.go`, via an injected existing SSH runner. Then replace the core counter and add `generation ls` in a separately owned integration commit. Selected-generation status can use R1 lookup; default status additionally needs B1 build behavior. Complete those modes together at B2's exclusive core handoff; reader work alone does not complete the status leaf.

### R2: remote/unified readers and selection; then exclusive core integration

**Assignable to imp3 after the R1 handoff/review.** Implement only
`internal/generation/{host,unified,selection}.go` and matching `_test.go` files.
The parser, merge and selector can be developed/tested with injected callbacks
without waiting for SSH registry integration. The production core adapter and
CLI wiring wait for imp1's committed SSH/registry handoff and a separate
exclusive lead assignment. No concurrent `core/status.go`, `core/cli.go`,
registry, Process or shared JSON changes are part of private R2.

Source authority for this unit is the immutable R1 head above:
`lib/confctl/generation/{host,host_list,unified,unified_list}.rb`,
`lib/confctl/cli/generation.rb` (`select_generations`, `list_generations`),
`lib/confctl/machine_status.rb`, `lib/confctl/machine_control.rb`, and
`lib/confctl/cli/cluster.rb` (`find_generations`, `status`, `do_build`). Reuse the
Stage4 contracts, with the precise unified-order clarification below. No new
source catalogue or runtime observation is claimed.

**Private interfaces.** Reuse R1 `Build`, `BuildList`, ordered `Object`,
`Timestamp`, `Options.Warn`/`Location`, `CheckSelection`,
`RequireResolvedCurrent` and `ResolveBuild`. Add `Host`/`HostList`, an ordered
`UnifiedList`, a profile-script/parser pair, and a pure list selector. Keep the
remote profile ID as an arbitrary decimal integer, distinct from list offsets;
retain absent versus empty parsed fields where Ruby distinguishes them. Reuse
`Timestamp` comparison and package-local calendar arithmetic for epoch dates
and strict age tests, rather than another date/JSON codec. Any required R1-file
change goes through its owner as a small explicit dependency, not a rewrite.

`FetchHostList` takes logical host/profile, options and a context-bound callback
for remote argv plus stdin. A sufficient callback result is stdout bytes,
completed-success boolean and error: the later core closure uses existing
`SSHArgs` + `Engine.Process`, preserves log/raw streams, maps an ordinary
nonzero child result to false, and returns spawn/wait/cancellation failures as
errors. No second process implementation, retry, timeout or transport setting.
The fetch returns no list on ordinary command failure, a present empty list on
successful empty output, and propagates errors. It executes only
`bash --norc` with the source profile script as stdin; uptime and optional other
queries belong to the later core query adapter. Pure parsing takes bytes and
performs no SSH or filesystem access. Inject the existing core `Match` function
into selection; do not copy its brace/glob engine into generation.

**Remote records.** Preserve the exact existing `hostScript`/Ruby heredoc:
first `realpath PROFILE`, then the profile glob loop with semicolon-separated
link/readlink/mtime/kernel output. Keep `kernel` then `bzImage` concatenation
without inventing a delimiter, and the original profile interpolation. This is
an internal source script, not a new public profile-input interface or a
shell-hardening change. Compare the script bytes in a fake-runner test.

Parse the original whole-output `strip`/newline split and semicolon assignment,
including Ruby's removal of trailing empty split fields and ignored surplus
fields; do not replace it with Unicode-wide trimming or CSV rules. The first line is
the current path; do not resolve it locally. Match the escaped exact profile
prefix plus decimal ID and `-link`; warn and skip invalid links in source order.
Preserve Ruby `created_at.to_i` coercion (including absent/empty/nonnumeric epoch
zero and decimal-prefix cases), rather than a new strict three-field validator.
Use the source kernel regex. Sort host records by numeric ID without a new tie
breaker. Current is literal parsed-path equality; `HostList.current` is the
first flagged entry after sorting. `approx_name` is `Time.at(...).strftime`
in the caller's local timezone, not remote timezone discovery. Test negative,
large and prefix epoch/ID cases without unchecked machine-int narrowing;
use the existing optional original-adapter tier for coercion/calendar edges.

**Unified identity and order are literal source behavior.** Add remote lists
first in machine inventory order, each in numeric-ID order; then local lists in
machine order, each in R1 date order. There is **no global date sort** in
`UnifiedList`. Stage4's phrase “date ordering” applies to local readers, not a
new unified sort. Numeric offsets use this insertion sequence; displayed table
rows separately sort by name then host.

Attach to the first existing entry with equal host+toplevel. When both sides
are local builds, also require equal name and equal input-path mapping (Ruby
Hash equality ignores map insertion order; comparing R1 `Object` slices
positionally would be wrong). Repeated remote host+toplevel records replace
the attached host record/ID, retaining the original unified name/date/kernel.
Attaching a build updates name/date and the build reference, but not the stored
kernel; a later host attachment updates ID/reference, not those other fields.
Combined `current` is sticky OR as the source setters run. `current_str` instead
uses the currently attached build/host flags, so these can differ after a
replacement. Preserve this quirk, first-match behavior and input metadata from
the attached build; do not recompute a cleaner merged record. R2 changes only
its new in-memory wrappers, never R1 input records or on-disk state.

**Selection.** Preserve nil pattern = all, explicit empty pattern = matcher
input; there is no special literal `all` selector. With neither scope flag,
select local; remote-only never loads, validates or repairs local state. When
both are selected, complete remote collection before local loading/validation.
For each included local list run R1 `CheckSelection` when a pattern is present,
and `RequireResolvedCurrent` for `old`; remote matches do not bypass excluded
local-record ambiguity. Then apply `current`/`old` to unified `current`, or the
source nonnegative `Nd` age syntax with strict date `< now - N*86400` and one
injected current time sampled at that point. Retain the Ruby age regex's final
newline behavior separately from the fully anchored numeric selector.

Offsets use decimal `-?digits`, not CLI radix/separator integer parsing: zero
selects the last entry, positive n selects n-1, negative -1 selects penultimate.
Bound arbitrary integers against the list length before conversion. An in-range
offset selects that object; out-of-range falls through to name-pattern matching,
unlike `ResolveBuild`'s per-host nil result. Do not interpret a remote ID as an
offset. Preserve selector order and defer display sorting to core.

**Finite acceptance.** Add table-driven cases beside each new owner:

* Exact script/argv/stdin; ordinary nonzero versus spawn/wait/cancel; empty output
  versus failed query; malformed links, missing/trailing/surplus fields, epoch
  coercion, both kernel links, literal current equality, duplicate/equal IDs and
  IDs beyond int64. Assert warnings and no later callback after failure.
* Two hosts with interleaved dates/IDs, two remote IDs for one toplevel, differing
  local name/input maps, equal maps in different key order, absent kernel versus
  local kernel, and replaced-current cases. Assert every retained field,
  insertion offset, presence/current label and unchanged input records.
* Nil/empty/glob/brace/current/old/age/exact-boundary patterns; zero/positive/
  negative/huge offsets and out-of-range name fallback. Include local rejected
  records and unresolved current with both scopes; a remote-only test must prove
  the local loader is never called. Test huge age arithmetic without duration
  overflow, and local timestamp fractions at the strict threshold.
* Load mixed supported Ruby-created, rejected legacy, partial, dangling-current
  and extra-metadata records from private roots using R1; combine with fake
  remote rows and snapshot files/link targets before/after. R2 creates no record,
  profile, current link or GC root. Extend the existing explicit
  `CONFCTL_GENERATION_RUBY` original-adapter tier only for finite parser/merge/
  selector comparisons with fake machine control and private paths; label those
  runs separately from source-derived Go expectations and packaged observations.

Quick checks are focused `go test ./internal/generation` and package vet in the
declared development shell, plus applicable R1 regressions. Record actual
commands/results/skips at the new commit; do not treat the existing optional
Ruby test's presence as a pass. Committed affected independent review precedes
longer original-adapter/loopback or whole-module checks. No live SSH/profile or
normal GC-root path is a test target.

**Subsequent exclusive core seam (R2-core/listing).** After imp1's SSH registry
integration is handed off, one lead-assigned owner adds
`internal/core/generation.go`/tests and adjusts `status.go`, command dispatch and
availability declarations together. Keep `RunMachine`/`SSHArgs`/Process and
existing JSON-number decoding; do not create a second machine-status client.
The logical carried host retains its own profile/metadata while the connection
uses its carrier; a missing carrier is an error. Extend the existing query with
the source's explicit toplevel/generations/inputs switches: uptime first,
optional running/profile realpath, optional R2 profile fetch, optional inputs.
An ordinary failed child returns with earlier fields retained; other errors
remain errors. `generation ls` queries with toplevel=false, generations=true,
inputs=false, so reusing today's always-input-reading status query unchanged
would be wrong. Retain selected-machine-count concurrency and inventory-order
collection; no general scheduler or new worker cap.

Replace `localGenerationCount` with `LoadBuildList` and derive the count from
accepted records, passing the established stderr/log warning sink. Store actual
remote lists and derive counts; remove the count-only profile parser instead of
maintaining both. Keep current `status --generation none` effects and regressions.
Listing has no extra managed/runnable filter, default-local/remote-only/both
scope, source selection and first-occurrence input-role columns before row sort;
reuse normalized metadata/short-revision rules without losing R1 number/order
information in an encode/decode roundtrip. Native CLI tests use injected
inventory and disposable fake children for flags, selection, carried routing,
partial failures, warnings, columns, help/availability and no state mutation.
Enable only `generation ls` and the completed reader adapter here. Build,
default/selected status and retention are still separate units below; the
bbde13f matrix is a dated availability snapshot, not a claim that R1 completes
those leaves or all29 tests.

### S1/S2: SSH and cssh (remaining Stage 3)

**Start source-backed implementation now.** Read [stage3-design.md](stage3-design.md#ssh-selection-streams-and-completion), Ruby `lib/confctl/cli/cluster.rb` ssh/cssh and run_ssh_* methods, `lib/confctl/machine_control.rb`, and the Nix shell launcher. Reuse current `internal/core/process.go:SSHArgs`, owned process/log infrastructure and typed `cli.Invocation`. Test-connection is already coded; do not reimplement it or copy its timeout options into ordinary SSH.

**Owned files:** new `internal/core/ssh.go` and family tests, with small private `internal/ssh` owners only where they isolate real behavior. Registry handler declarations, `internal/core/cli.go` dispatch and command-log projection are an exclusive integration substep. Process-owner changes require a specific handoff: inherited-commit/job-control machinery is not automatically an approved interactive SSH runner, and implementer0's process handle is not part of this work.

**Sequence:** (1) literal argv/selection/input/result adapter and serial command SSH; (2) inherited interactive shell with terminal/process-group tests; (3) parallel/aggregate SSH; (4) cssh launch shape. Keep the leaf unavailable until its required modes are wired and tested, or have lead explicitly approve a truthful conditional availability boundary. Do not expose a partial leaf as complete.

Select managed machines by existing precedence, exclude carried entries and nil targets, and reject empty selection before confirmation. Exactly one positional selects interactive only for one machine; zero positionals is a distinct original path needing characterization. Preserve yes/prompt/table behavior. SSH uses optional -F, -l root, optional non22 -p, target and one Shellwords-compatible remote string; localhost executes locally. Interactive localhost uses root's passwd shell as current user, not sudo or $SHELL; OpenSSH owns PTY choice, without added -t/-tt.

Explicit empty input-string conflicts with input-file and supplies EOF; absent input keeps the command pipe open as in the original. Reopen input-file per host at the original point. Current captured Process preserves this input distinction but stores stdout/stderr separately: command SSH needs merging at the child FD boundary, not concatenation after exit. Interactive SSH needs an inherited/terminal path. Retain the original nonaggregate failure result.err branch and aggregate grouping by exit status+stdout until an explicit correction is accepted. Serial results use inventory order; parallel uses selected-machine count and completion insertion order; aggregate host names sort within first-seen groups. Host nonzero/SSH255 is distinct from spawn/cancellation/protocol failure. No general cap, deadline, retry or new return-code rule.

cssh preserves `nix-shell -p perlPackages.AppClusterSSH --command` and the original `cssh -l root <targets>` command-string boundary with shellHook unset, without per-host port/-F translation. Unsafe quoting or ignored-false-return corrections need a named lead decision and new tests; no silent cleanup or GUI/package substitute.

**Acceptance:** fake local executables and newly labeled original-family observations for selection, exact argv/environment/CWD, shell quoting, no-input versus empty/file input, reopen failures, merged output, host failures, logs, serial/completion order and aggregate groups. PTYs must prove foreground input, signal handling, cancellation/reap and terminal restoration; local SSH cancellation does not prove remote termination. Stub nix-shell/cssh rather than opening a GUI. Quick tests cover new owners plus existing CLI/process/test-connection regressions. Commit and independent affected review precede bounded loopback SSH integration owned by a fresh verification watcher. No production SSH or interaction with handle79393.

## Current completion matrix

This is a source/review-record reconciliation, not a new test run. `C` means routed implementation exists; `Partial` names the only available mode; `—` means the registry currently refuses execution. `T` identifies existing test coverage and its limits below, never a blanket parity pass. `R` identifies prior scoped review, not final acceptance of the current complete branch. `E` means an opt-in Go package recipe includes the code; the **normal `confctl` package remains Ruby for every row**. There are 14 coded leaves, one partial leaf and 14 unavailable leaves. Help/registry infrastructure is additional to the 29.

Owner abbreviations in the last column are imp1=implementer1 SSH, imp2=implementer2 gen-data, imp3=implementer3 generations/build, imp4=implementer4 helpers, imp5=implementer5 tooling. Only R1/SSH assignments are confirmed here. Stage3-I1/I2 in evidence columns name historical input work, not people. Lead assigns deployment, integration and acceptance-remediation owners separately.

| Builtin leaf | Coded | Tested / remaining evidence | Reviewed | Packaged | Exact next work / owner |
| --- | --- | --- | --- | --- | --- |
| init | C | CFG | B | E | Retain templates/umask/partial writes; final package smoke / integration owner |
| add | C | CFG | B | E | Retain native after-write hook and failures; final site composition / integration owner |
| rename | C | CFG | B | E | Move-only names, partial writes, hook regression / integration owner |
| rediscover | C | CFG | B | E | Live inventory/cache invalidation and external netboot regression / integration owner |
| inputs ls | C | IR | Stage3-I1 | E | Final installed read-path regression; malformed diagnostics limits explicit |
| inputs channel ls | C | IR | Stage3-I1 | E | Ordered/literal channel selection and current package regression |
| inputs update | C | IU; I2 blocked | Stage3-I2 scoped | E | Real Git index/editor/hooks/terminal acceptance; preserve Nix retry contract / assigned process owner |
| inputs channel update | C | IU; I2 blocked | Stage3-I2 scoped | E | Same, plus ordered dedupe and summary reread / assigned process owner |
| inputs machine update | C | IU; I2 blocked | Stage3-I2 scoped | E | Same, plus machine name/key resolution / assigned process owner |
| inputs set | C | IS; commit gap | setter/codec scoped | E | Retain ordered codec and finite accepted comparisons; real optional-commit acceptance |
| inputs channel set | C | IS; commit gap | setter/codec scoped | E | Preserve sharing refusal/warning before mutation and partial lock writes |
| inputs machine set | C | IS; commit gap | setter/codec scoped | E | Preserve metadata/source identity and postcommit reread; same commit gap |
| ls | C | BASE | Stage1/A1/A2 | E | Preserve selection/numbers/table/module-options; final ordinary package regression |
| test-connection | C | TC:46/47, not accepted | S1a + direct fix | E | Resolve one stdout discrepancy without changing oracle or forcing host failure / lead-assigned acceptance owner |
| ssh | — | Source brief; family tests needed | — | — | S1/S2 above / imp1 |
| cssh | — | Source brief; launch tests needed | — | — | S2 exact shell launch, confirmation and return semantics / imp1 |
| gen-data vpsadmin containers | G1 private projection/files at abeb8cd; CLI not enabled | No G2 result; checks below are prospective | G2 pending | G2 pending | Start G2P auth/association source; exclusive CLI handoff later / imp2 |
| gen-data vpsadmin network | G1 private projection/files at abeb8cd; CLI not enabled | No G2 result; checks below are prospective | G2 pending | G2 pending | G2 one-response provider and ordered decoding / imp2 |
| gen-data vpsadmin all | G1 private workflow at abeb8cd; CLI not enabled | No G2 result; checks below are prospective | G2 pending | G2 pending | Same-client ordered effects and partial failure, then CLI / imp2 |
| generation ls | — | Reader/source cases needed | — | — | R1→R2→listing integration, local/remote/both, current and columns / imp3 |
| diff | — | Source/pager cases needed | — | — | C after readers: revision comparison, no git diff, pager close / imp3 |
| changelog | — | Source/pager/Git cases needed | — | — | C uses existing private mirror/log services; per-host errors / imp3 |
| build | — | Source/state/build cases needed | — | — | B1 writer/reuse/root/progress pipeline, tiny disposable build / imp3 |
| status | Partial: generation=none | BASE only, incomplete local counter | Earlier scope only | E mode only | R1/R2 replace counters, B1 then default/selected modes; preserve none / imp3 |
| generation rm | — | Source/deletion cases needed | — | — | Stage4 G2 local-before-remote deletion, partial failure, carrier GC mapping / imp3 |
| generation rotate | — | Source/threshold cases needed | — | — | Stage4 G2 current/min/max/age/order and accepted option selection / imp3 |
| collect-garbage | — | Source/progress cases needed | — | — | Stage4 G2 numeric worker decision, progress fixes and remote-only effects / imp3 |
| health-check | — | Source-derived contract only | — | — | Private health runner, configured checks/concurrency/results and CLI / deployment owner |
| deploy | — | Hook driver exists; no workflow | — | — | Stage5 after B1: prepare hook/build-or-select/copy/activate/health/rollback / deployment owner |

Test references: **BASE** existing `internal/{cli,core}` tests and immutable 41-case corpus; these cover selected parser/ls/status-none/site inputs. **CFG** `configuration*_test.go` and separate Stage2-B21 cases. **IR** `inputs_test.go`, private selection/lock tests and I1-15 cases. **IU** `inputs_update_test.go`, `internal/{inputs,git}` and I2-39 original cases; finite fake Git is not real terminal/index/hooks acceptance. **IS** `inputs_set_test.go` and private codec/set tests; accepted installed116, private M01–M10 and additional15 are distinct finite gates. **TC** `test_connection_test.go` and original/candidate47: 46 matches plus one stdout mismatch remains unaccepted; the separate INT diagnostic did not establish its cause. None of these old results substitutes for rerunning appropriate regression suites on final commits.

Review references are [Stage1](stage1-review-report.md) with its subsequent owning fixes, [A1](stage2-a1-review-report.md), [A2 and direct closure](stage2-a2-review-report.md), [B](stage2-b-review-report.md), [I1](stage3-i1-review-report.md), [I2](stage3-i2-review-report.md), [codec](stage3-i3-codec-review-report.md), and the setter/S1a acceptance links in parent state. S1A-F1 was directly verified at bbde13f. Earlier source review is not a full-product or exact-final-head runtime pass. Lead must collect the exact complete final feature series/diffs for the final independent history/migration conclusion.

## Site, helpers, tooling and configuration

Configuration inspected at clean `0c557149fd4e6e653cd876b16382559efbb548e4`. Its raw opt-in CLI pin is core `4cc0d9592d49857da17028e2b55462c96b3f4060`; the site SDK module pins `v1.0.1-0.20261010191747-719363dbce6d`. These are older than current core by design, not evidence that new core commands are adopted. Core source has no duplicate site implementation.

| Required component | Coded | Tested | Reviewed | Packaged / remaining owner work |
| --- | --- | --- | --- | --- |
| Executable netboot handler | Yes: configuration `extensions/internal/site`, `netboot.rediscover` | Pure and FD3/4 protocol tests; core native rediscovery tests and historical composition gates | Stage2-C site/core/config scoped | Opt-in executable/registry; final Go CLI/SDK/site pin together, no Ruby autoload / config owner |
| Executable runtime-kernels handler | Yes: `runtime.update` and `runtime.prepare` | Pure/protocol tests and explicit external `siteconformance` cases | Same scoped reviews | Manual command opt-in; prepare subscription exists but native deploy origin is not wired until Stage5 / config+deployment owners |
| auto-rollback | Ruby only: `libexec/auto-rollback.rb` | Existing `tests/suite/auto_rollback.nix`; 20 source cases, no Go interoperability result | No Go helper review | Port check-file/action/timeout protocol; replace owning mkConfctlOutputs dependency / imp4 |
| carrier-env | Ruby only: `nix/modules/confctl/carrier/carrier-env.rb` | Original57 accepted; Go comparisons pending | — | Coherent H1 including accepted finite presentation changes / imp4 |
| netboot builder | Ruby/ERB only: `carrier/netboot/build-netboot-server.rb` | Existing carrier suite; 28 source cases, no Go tree/menu/JSON/locking result | — | Port both root builders, profile scan/current, templates and root switches / imp4 |
| kexec-netboot | Ruby only: `kexec-netboot/kexec-netboot.rb` | 45 source cases; Go selection/HTTP/temp/argv/PTY tests needed | — | Port source contract and decide enumerated quirks explicitly; no real kexec in unit tests / imp4 |
| Production Go CLI/package | Root module exists; binary is still named prototype | Experimental checks exist; normal Go package not ready | Earlier extraction/promotion scoped | Add production `cmd/confctl` and Go `nix/package.nix` after complete behavior; preserve old oracle tooling separately / imp5+core integrator |
| Normal shells | Ruby/Bundler bootstrap remains | Clean opt-in shell is separate, not normal-shell proof | Prior opt-in config review only | Replace `mk-{confctl,config}-devshell.nix`, root/example entrypoints; no `.gems` bootstrap / imp5 |
| Docs/man generation | Rake/md2man/ERB and kexec Asciidoctor remain | Go-generated material not established | — | T1 registry-driven command docs and module-options renderer / imp5 |
| Hooks and ordinary CI | Overcommit, Ruby checks and bundle update paths remain | 15 source-derived inert cases; no completed Lefthook migration | — | T2 exact checks/partial staging/commit exceptions, Go/nix checks; isolated service Ruby lane / imp5 |
| Configuration adoption | Separate opt-in Go shell/packages exist | Existing topology checks are finite | Stage2-C configuration scoped | Update feature pins, SDK/site registry and default shell/tooling as one reviewed adoption series; actual production cutover separately directed / config owner |

The two handlers preserve their current state paths, order and failure contracts: `cluster/netbootable.nix` and `configs/node/kernels.json`; carried/manual versus deploy filtering; successful `error` sentinel; unselected keys; completion-ordered failures; cancellation never becomes a successful save. Rediscover subscribers complete after the core write with refreshed evaluation. Deploy.prepare must run after confirmation and before build **or** generation lookup, including copy-only, with action supplied by the new API and identity revalidation. Standalone build does not invoke it. Keep protocol1.0/FD3+4 and public services; no Ruby bridge, recursive CLI or public build/deploy RPC.

### G1: gen-data projection and fixed-file writes

The coherent imp2 brief is [stage3-g1-design.md](stage3-g1-design.md), implemented at immutable `abeb8cdb897d317e27567f59ed55d8111a436c2b` in `internal/gendata/{generate,files}.go` and tests, plus its bounded private formatter mode in `internal/core/extension.go` and `gendata_format_test.go`. Do not split off a second serializer. Imp2 owns the accepted shared formatter correction; other members retain dispatch ownership. Any later delivered type/state inventory can refine the G2 adapter tests below, but another inventory is not a source-start prerequisite and narrow DTOs are not all-input proof.

Use ordered machine inputs, presence-aware `Field[T]`, exact numeric tokens and an injected Source with `ShowVPS`/`ListNetworks`; no live API or generated-client edits in G1. Pure projections are separate from `Generator.Containers/Network/All` effects. Containers skips absent/null container metadata only, preserves missing scalar versus failed association, calls each included VPS sequentially without deduplication, and lets the last successful duplicate key replace the whole value. Network makes one list call; numeric 4/6 (including 4.0/6.0) select ordered families, string/bool versions do not. Do not sort/deduplicate responses or validate unused fields early.

Preserve `data/vpsadmin/containers.nix` and `data/vpsadmin/networks/containers.nix`. Finish each projection before opening its fixed `.new` sibling; then render/write LF/close/rename, without mkdir or automatic cleanup. Open failure precedes rendering; later failures retain the actual sibling. All completes the containers replacement before any network work; second-stage failure does not roll it back. Existing NixLiteral consumers keep always-quoted keys; the private gen-data and documentation wrappers share the accepted per-map ordinary Ruby key layout and safe escaping correction. **Both wrappers sort map keys lexically.** G1 source order means machine request/projection and network-array order, not unsorted map serialization: both Ruby data writers call `NixFormat.to_nix(data)` with its default `sort: true`, and the held G1 design retains lexical map sorting. These are file-format contracts, not whitespace-normalizer exceptions.

Test actual projections and file helpers for presence/null, exact numbers, duplicate/access ordering, mixed network families, every write phase and partial All; rerun default formatter consumers with the intentional scalar corrections in [the shared literal brief](go-nix-literal-correction-design.md). Add separately labeled offline original-method adapter observations when ordinary verification is assigned; auth bypass is explicit in that adapter and supplies no G2 proof. Quick checks are focused `internal/gendata`, core and CLI tests/vet, then committed affected review before broader compatibility checks. All three leaves remain unavailable until G2 integration is complete.

### G2: vpsAdmin provider, auth and all three CLI leaves

**Start G2P independently with imp2:** add private
`internal/gendata/{vpsadmin,description,auth}.go` and focused tests against G1
`abeb8cdb897d317e27567f59ed55d8111a436c2b`. Use the existing
`Source.ShowVPS(ctx, Field[json.Number])` / `ListNetworks(ctx)` and presence-aware
DTOs; own only the consumed vps/node/location/environment/network and token
actions. Implement directly with the root Go1.23 standard library
(`net/http`, `encoding/json`, `net/url`, `time`, exact-number helpers).
Do not add the generated Go client, Ruby/Bundler execution, a public SDK,
generic provider/credential/transport framework or a second Nix serializer.
Inject an HTTP Doer, clock, prompt and warning sink; keep endpoint/transport
injection private. Production remains exactly `https://api.vpsfree.cz`: this
command reads no endpoint, credential or token config. An HTTP fixture
constructor does not establish a production legacy endpoint or new option.

The source contract is Ruby `lib/confctl/cli/gen_data.rb` at that G1 head and
the existing [Stage3 consumer brief](stage3-design.md#gen-data-reusable-projection-separate-authversion-gates).
The already-bound `confctl-deps` store root
`/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps` supplies
`lib/ruby/gems/3.4.0/gems/`: vpsfree-client0.19.0 `lib/vpsfree/client.rb`;
haveapi-client0.29.8 `lib/haveapi/client/{client,communicator,action,params,response,resource,resource_instance,resource_instance_list}.rb`,
`authentication/{base,token}.rb`, `parameters/{typed,resource}.rb` and its
registered validators; HighLine3.1.2 question/terminal owners; RestClient2.1.0
request/response owners. These were read as source, not exercised against an API.
The narrower implementation choices below supersede Stage3's optional use of
generated request helpers and its then-undecided transport/expiry questions.
No new client/source acquisition is a prerequisite.

**Request and effect order.** Preserve these traces, including empty inputs:

| Entry | Required sequence |
| --- | --- |
| `gen-data vpsadmin containers` | Construct invocation-local client without network; prompt user/password; auth discovery and token steps; only then load all machines; sequential VPS/projection work; save containers once. No managed/carrier/runnable filter. |
| `gen-data vpsadmin network` | Same auth; no machine inventory; resource discovery; exactly one unfiltered network list/index response; project numeric family 4 then 6 in server order; save networks once. |
| `gen-data vpsadmin all` | Run containers completely, including replacement, then network on the same client. No network preflight, request or projection before the containers save; no paired transaction or rollback. |

Initial auth discovery is **bodyless OPTIONS `/?describe=default`**, after
both initial prompts and without a token header. Authentication setup does not
populate the resource cache: first resource use performs a second, authenticated
default OPTIONS. Cache only that invocation's resource description thereafter.
An empty container inventory still authenticates, but need not trigger resource
discovery before writing its empty map. Validate the consumed resource action
when reached, so a bad network action cannot preempt an earlier containers save.
Match protocol2.0 major rejection/same-major mismatch warning; do not hardcode
`/v7.0` or fetch version lists/additional descriptions.

Resolve actual action/alias, method, path placeholders and input/output
namespaces from the description. VPS show sends
`_meta[includes]=node__location__environment`; network list supplies no added
filters, offset/count or pagination loop. Replace placeholders in source order
with CGI-equivalent escaped argument text (space `%20`, not `+`); a nullable
ID has the source empty-string path conversion, not ID0. Refuse unresolved
placeholders. GET/DELETE use namespaced query fields and `_meta[...]`,
nil as empty; POST/PUT use the described namespace in a JSON object plus
`_meta` when supplied. Keep `Accept: application/json` and source identity
`User-Agent: haveapi-client`. Decode status/envelope/output namespace and
`_meta` separately. Action403 is access forbidden; action400/404 still parse
the API error envelope; transport/other failed status, false status, invalid
JSON and malformed consumed schema fail distinctly. An empty/malformed reply
never becomes successful empty data. No action-state polling/general action API
is part of this read/auth consumer.

**Auth and prompts.** Expose private `Authenticate`, `EnsureToken` and
`AuthStep` operations. Initial prompts are exactly `User name: ` then
protected `Password: `. Send only supplied described credentials and explicit
`lifetime: "fixed", interval: 60`; empty strings retain Ruby truthiness.
Follow each described token `next_action`, carry its step token, and prompt
non-token input fields in descriptor insertion order with label-or-name plus
`: ` and echo inverse to `protected`. Non-TOTP and repeated challenge steps
are supported; neither failed auth nor input validation automatically reprompts.
Use stdlib JSON tokens/RawMessage to retain object member order where needed,
not a new general JSON parser. Only the supplied described input fields enter
Params coercion/validation; do not add credentials/defaults for absent fields.
Retain nullable blank handling, exact signed-decimal Integer/resource-ID
semantics, Boolean spellings, finite Float and ISO8601 Datetime conversion,
and source validator activation/order. In particular Params does not uniformly
enforce coercion errors when validators are nil; do not silently strengthen it.
Test actual `present/accept/confirm/include/exclude/length/number/format/custom`
behavior; `custom` is a source no-op and an unknown validator is an error.
Do not equate Go RE2 with Ruby Regexp. The accepted bounded unsupported-pattern
rule below is explicit, not silent validation success.

HighLine's default answer processing strips Ruby whitespace; an empty answer
with nil default remains empty. Do not use Go Unicode TrimSpace to broaden that
set. The later private core prompt adapter uses stdin/stdout, flushes the prompt,
and hides protected input without a child or credentials in argv/environment.
Preserve the source line/backspace/delete/Ctrl-U and interrupt behavior in
focused adapter tests. Echoed exhausted input raises; the raw protected-input
loop can finish on nil with its accumulated line and prints a newline. Keep
those branches separate. Save/restore the terminal's prior state on success,
error and interruption; no unconditional enable-echo or global terminal owner.
Non-TTY input uses the injected reader without terminal changes. No login
history, config/token-store migration, logout/revoke or background renewal.

A completed step stores token and parsed ISO8601 valid_to only in invocation
memory; absent expiry means no expiry check, equality with now is unexpired,
strictly earlier is expired. **Lead accepted the source-recursion correction:**
before each pending authenticated description/resource request, EnsureToken
may perform one credential/challenge reauthentication; AuthStep bypasses
installed-token validity/header hooks. Do not recursively recheck a newly
expired timestamp during that same pending dispatch. Keep all challenge steps,
but never replay a failed description/resource request, including auth errors.
A failure returns with actual earlier requests/files intact. This corrects
Ruby's `request_headers -> check_validity -> request_token -> login_step ->
communicator -> request_headers` re-entry; it is not observed runtime equality.
Validate the described HTTP token-header name and value before dispatch.
Credentials/challenges/tokens remain memory-only; do not promise forensic memory
erasure. No raw body/header dump, request URL containing secrets, prompt answer,
proxy password or reflected secret may enter logs/diagnostics.

**Transport: accepted explicit Go contract.** One client per invocation,
HTTP/1.1 fresh non-pooled requests (`DisableKeepAlives`, no HTTP/2 upgrade),
no retry/replay and no redirects. Each individual request has a **total 60s**
budget spanning dial/TLS/headers/body; dial/TLS limits cannot extend it.
There is no invocation/auth-flow/prompt deadline. Delegate to
`net/http`/`net.Dialer`, not H4's download inactivity adapter. Close response
bodies on every result; cancellation returns an error and stops later work.
Use system certificate/hostname trust and `ProxyFromEnvironment` precedence,
NO_PROXY/CGI safeguards, restricted to HTTP(S) proxies with explicit
unsupported-scheme errors. No insecure verification switch or custom credential
environment convention. Inject the proxy function in unit tests; do not rely on
changing process-global cached proxy settings between parallel tests.

Resolve every described destination against the fixed base and require the
same scheme/host/effective-port origin before adding credentials/token.
Reject userinfo, cross-origin links, HTTPS downgrade and redirects, including
same-origin redirects; do not forward a custom token header to another origin.
Private HTTP/TLS fixtures supply their own origin and test trust roots.
RestClient constructs a fresh Net::HTTP object and leaves unspecified timing/
proxy behavior to its dependency. Exact Ruby defaults/internal retries are
unestablished; this 60s/proxy policy is a named port choice. Slow trickling JSON
may now fail at the deadline. Accepted origin/redirect changes require resolving
the API description/origin mismatch, not an invented endpoint setting.
The token's 60s lifetime is unrelated to this request budget.

**G1 adapter and exclusive integration handoff.** Decode with UseNumber/
RawMessage and presence, preserving absent/null scalars versus failed association.
Resolve only node/location/environment using the described Resource path/show
and `_meta.resolved/path_params`, once per association instance and without
cross-VPS caching; repeated machine IDs still make repeated VPS calls. Keep
the source access order node.id, node.name, location.domain,
location.environment.domain, node.domain_name. Preserve duplicate host-FQDN
last-row replacement. Network versions retain their primitive identity:
integer tokens stay exact; decimal/exponent versions use the finite numeric
branch needed for 4.0/6.0; string "4" and Boolean are not family 4. Never decode
the entire payload through float64. Read selected address/prefix only in the
family 4 then 6 projection order; unused-version fields must not fail eagerly.

Lead accepted lazy/source-order adapter integration; do not label the typed G1
DTOs as all-input parity. At the adapter handoff,
cover malformed host metadata before association access and unused/malformed
network fields: eager full-chain/full-list validation can change source error
order or cause extra HTTP requests. If needed, imp2 owns the smallest private
deferred decode/association callback at the actual G1 access point, retaining
pure projection entrypoints for already-decoded fixtures. It must not become a
lazy-resource framework or silently narrow source-valid scalar domains.
Include the exact private seam/diff and affected tests in imp2's owner handoff;
route material deviations through lead. Independent description/auth/request
tests can start now.
No new inventory hunt or fixture rewrite is required.

After the SSH/R2/health exclusive CLI-owner handoff, integrate in
`internal/core/gendata.go`/tests and its private prompt adapter, then
`internal/cli/builtins.go` handler binding and `internal/core/cli.go` dispatch.
Dispatch G2 before Main's shared `e.Machines(false)`/`Select` path: otherwise
network would load inventory and containers would load it before authentication.
Use the existing typed invocation, then `e.Machines(false)` only for containers/
all after authentication. Map ordered `Machine.Attributes` (and retained raw
metadata where needed), not display values. Bind `Generator{Root: e.Root,
Source: provider, Literal: correctedPrivateFormatter}` to the canonical ConfDir
root; reuse `Engine.Context` and existing log/error handling with secret-safe
diagnostics. Test with injected inventory loading or `Engine.Inventory`, not Nix.
No new flags/positionals/yes bypass, Machine.Attr display conversion, Process
implementation or public extension/RPC service. Reuse the single corrected
core formatter under [the accepted literal correction brief](go-nix-literal-correction-design.md);
its scalar syntax fixes intentionally affect SDK consumers too, while default
map keys remain always quoted. Do not assert unchanged old scalar bytes.
Provider work does not wait for CLI edits; final composition waits for imp2's
committed formatter correction and exclusive dispatch handoff.

Keep `data/vpsadmin/containers.nix` and
`data/vpsadmin/networks/containers.nix`, lexical map sorting and ordered arrays.
Project first; open fixed `.new` before rendering; write LF/close/rename without
mkdir/fsync/random temp/cleanup. A formatter error can leave an opened/truncated
sibling. API failure before that stage does not create it. In all, a later
network/auth/timeout/write failure retains the completed containers replacement.
No partial-file rollback or token persistence. Existing Nix consumers and Ruby
rollback continue to read the same filenames/ordinary values; no fleet protocol,
state/schema migration or coordinated upgrade. G2 removes Ruby-client execution
from these leaves, not the preserved original oracle/service lanes. Root
`go.mod` remains stdlib-only Go1.23; use the declared Go build/package work,
with no new dependency/vendorHash/compiler/pin/CGO decision.

**Acceptance and handoff.** Add source-derived fixtures, never candidate-learned
goldens or changes to historical Expected/normalizers. Quick checks are private
provider/G1 tests plus affected core/CLI/formatter tests and vet in declared
tools; commit, then affected independent general/risk and interface review
before longer disposable composition checks. No new checks were run by this
design task.

- Recording Doer/prompt/clock traces: prompt-before-OPTIONS, two descriptions,
  empty inventory, changed default-version route/alias/namespace/header, fixed60,
  non-TOTP multi-field/repeated steps, expiry absent/equal/past, one pre-request
  reauthentication, failure without replay, malformed/protected input and
  diagnostic secret redaction. Include nullable/type/validator failures rather
  than just happy-path token injection.
- Local HTTP/TLS/proxy fixtures: trusted/untrusted/hostname mismatch, each
  cross-origin/downgrade/redirect refusal with zero receiving-site credentials,
  HTTP(S) proxy selection/refusal, body close/cancellation and a short injected
  total budget over a trickling body. No real 60s waits/public network.
- Actual provider+G1 projections: resolved/unresolved/missing association,
  path-argument encoding and null IDs, repeated IDs/no cache, duplicate FQDN,
  one network response with 4/6/4.0/6.0/other primitives and ignored bad fields,
  huge integral IDs/prefixes without precision loss, exact request/error order.
- Disposable core CLI composition for all three leaves: no premature inventory/
  network work, exact ordinary Nix bytes via the shared formatter, prompt/EOF/
  terminal restoration adapter cases, first/second HTTP failure, render/open/
  write/close/rename residue and all's retained first file. Later original-method
  adapters are explicitly injected/private observations, not public API parity.

**Accepted bounded validator choice:** for a known `format` validator whose
Ruby pattern cannot be translated with demonstrated equivalent semantics, fail
that auth step before dispatch with a redacted unsupported-descriptor error;
do not skip validation, run Ruby or add a general regex dependency. This narrows
exotic patterns relative to Ruby; lead explicitly accepted the difference.
Unknown validators already fail in Ruby. Tests distinguish supported syntax
from known incompatible anchors/classes/features; no generic upstream regex
conformance project. A bounded follow-up for an unsupported current descriptor
contains only non-secret schema/pattern identities, never credentials, tokens,
answers or full sensitive auth responses. This does not block the ordinary auth
flow. All material choices above are settled. Final readiness still requires the
private adapter reconciliation, committed affected review and ordinary local
composition/package checks; this is a startable brief, not implemented G2 or
full29 acceptance.

### H1: coherent carrier-env helper and module

Propose imp4 own the existing four-file unit: `cmd/carrier-env/main.go`, `main_test.go`, `nix/modules/confctl/carrier/package.nix`, and the helper binding in `carrier/base.nix`. Use [the helper brief](stage6-carrier-env-design.md) and [accepted presentation disposition](stage6-carrier-presentation-disposition-design.md) together. The 57 original observations already exist: do not restart their capture or treat selected message changes as undecided. This is one source/test/package/module change, not a source-only fallback; package readiness still needs ordinary checks against the declared per-machine package context.

Keep the helper self-contained in the Go1.23 root module, with a pure parser/presentation result and injected action function. No core Process, SDK, new module/dependency or generic runner. Preserve option permutation/termination and presence, last profile/action value, opaque generation strings, and literal `nix-env -p PROFILE --set VALUE` or `--delete-generations VALUE`. Run the packaged absolute on-change script only after success. Production owns direct inherited stdin/stdout/stderr/CWD/env Start and one Wait, without relay, timeout, retry or preflight of the later callback. Failed callback leaves the earlier profile effect intact.

Install the same public `carrier-env` and bind the existing Bash callback privately at build time, retaining its body, enable condition and module options. Preserve caller PATH lookup for nix-env. Implement exactly the accepted help/leftover/parser/action-error presentation changes using actual argv0/failed argv, never historical fixture paths or Ruby backtraces. Tests cover CE01–CE57 conditions with fake children, partial effects, input inheritance and selected diagnostics; retain all57 unchanged comparisons and reconcile only the approved actual differences. Unobserved pager/TTY, unusual parser/encoding/spawn and native signal cases remain named acceptance gaps, not new silent restrictions.

Quick check the command tests/vet, inspect the limited package/module diff, commit coherently and obtain affected review. Then ordinary disposable package and old-client/new-helper/new-client/old-helper checks can establish support without invoking the held private evaluator. Use the repository's declared builders; a genuinely unavailable per-machine compiler/API returns as a specific support decision, never an automatic pin/CGO/ABI/vendorHash/fallback change. No production profile is used in helper tests.

Other helpers are separate coherent command/test/package/module units. Auto-rollback owns the executable-file output in `mk-confctl-outputs.nix`, switching→switched→confirmed protocol, default60/strict timeout after switching, ignored child-status behavior and failure residue. Netboot owns `carrier/netboot/nixos.nix`, enumeration/current selection, exact menus/JSON and build-both→install-TFTP→install-HTTP→cleanup order; the pair is not a transaction. Kexec owns `kexec-netboot/default.nix`, old producer JSON/ordered generation selection, local HTTP download tests and fake kexec. Use the accepted 20/28/45 source-derived cases as test nominations, not observed outcomes. Source quirks (unchecked activation status, old-root targets, non-newest menus, unknown variants, no-sync default, shell quoting and HTTPS behavior) need explicit preserve-or-correct decisions in their bounded briefs. No production reboot, kexec, activation or root cleanup belongs in authoring checks.

Build helpers for the repository's supported x86_64-linux and aarch64-linux targets using each machine's declared package context. Preserve Nix options and output attributes, including toplevel/autoRollback; do not force fleet Nixpkgs pins forward to obtain a compiler. Keep old-client/new-helper and new-client/old-helper protocol tests. New generations can contain Go helpers while old generations retain Ruby closures; no synchronized fleet upgrade or deletion of old generations is required.

### T1/T2: Ruby-free tooling with an immediately startable docs unit

Propose imp5 start **T1a** in new `cmd/confctl-docs` and private `internal/docgen` with tests, leaving normal package/shell selection for integration. Consume the existing typed registry for command paths/options/defaults/help; do not maintain another CLI catalogue. Accept decoded moduleOptions data through an injected loader and keep Nix evaluation in the entry adapter. Port `lib/confctl/module_options.rb`, the two options ERB templates and Rake's generator: public confctl/cluster filter, confctl/machine/system groups, sorting, literal defaults/examples, declaration rewrite to `<confctl/...>`, HTML tags and fixed `.new`/rename. Use an explicit version/date input for reproducibility. Generate command Markdown and options Markdown with source-derived goldens; reuse core definitions without moving their ownership or widening the SDK.

**T1b** supplies a Nix-pinned non-Ruby Markdown→roff/HTML backend and the kexec manual conversion, preserving `share/man/man8`, links, tables and fenced examples. Backend selection requires a small feature build and output comparison; the inventory names no accepted replacement, so do not silently substitute a limited renderer or claim old md2man/Asciidoctor equivalence. Quick T1a tests need no backend. Include the selected backend, generated-output checks and Rake/doc instructions replacement in the final coherent tooling commit.

**T2** owns `nix/package.nix`, `nix/flake/mk-{confctl,config}-devshell.nix`, `shell.nix`, relevant `flake.nix` outputs, tool entrypoints and ordinary workflows. Prepare production `cmd/confctl` using current shared handlers; no second implementation. The normal core package uses its current lock's declared Go builder and module floor1.23; it does not inherit the parked evaluator's compiler search. Preserve minimal/tools/bundled-confctl call interfaces or obtain an explicit migration decision. Normal shell entry/help/docs/hooks must not bootstrap Ruby, Bundler or `.gems`. Keep Ruby operational through the retained original package/oracle and explicit service lane until cutover; old helper closures are not cleanup targets.

Nix-pinned Lefthook is selected by the rewrite plan; inventory versions1.13.6/2.1.5 are availability notes, not a chosen pin. The migration must preserve seven inherited precommit checks (identity email/name, broken symlinks, case conflicts, merge markers, Nixfmt, RuboCop) and four commit-message checks (empty, second-line, width, period). Ruby service lint moves to the explicit service lane; it is not silently deleted. CapitalizedSubject stays disabled; message style warnings stay advisory; generated `confctl --commit` bytes remain unwrapped with normal hooks. Add Go format/vet/test deliberately, without autoformat/restaging or enabling unrelated Lefthook defaults.

The next hook brief must choose and test staged-content execution, including initial commits, safe literal filenames and failure restoration, plus a trust/install replacement for Overcommit's merged-config/plugin digest receipts. Lefthook alone proves none of these. Preserve the inherited selected policies and distinguish intentional safe-argv/first-commit fixes from equivalence; do not copy stash/reset internals into a new framework. Start predicate tests from the 15 accepted inert scenarios while those concrete integration choices are made. Missing tools/spawn failures must refuse visibly; warnings cannot become rejection and trust checks cannot vanish by accident.

Verification uses temporary Git repositories for pass/fail, staged/unstaged/untracked bytes, renames/deletes, literal paths, changed hook config and generated commits. It requires actual installed hooks and failure results, independent of I2's still-held real terminal fixture. Ordinary core/site Go CI and configuration daily input updates move to the Go shell; optional oracle and API/mail/service Ruby jobs are explicit separate lanes. Preserve `tests.yml`'s external RSpec-style integration runner as a separately classified dependency, not a Ruby CLI fallback. Check official action versions when workflows are edited. T1/T2 quick checks and committed review precede clean package/shell/docs/hook integration; no default deployment follows.

## Remaining implementation order and gates

1. Run R1, SSH, G1, H1 and tooling preparation in disjoint owners now. Only delivered owner inventories are inputs; the lead assigns application roots/branches and shared-file integrations.
2. **R2 → exclusive reader/listing adapter → C.** Private R2 above depends on accepted R1, not imp1's WIP. Core/registry edits wait for imp1's committed SSH integration handoff. Enable `generation ls` once the reader/CLI cases close; it does not depend on a build or pager. C then adds `internal/core/compare.go` and the Stage4 private pager owner for diff/changelog, with existing Git services, original early-close/pipe behavior and current-versus-selected metadata. Selected lookup uses R1 `ResolveBuild` plus the original resolved/missing-host UI, not R2's unified offsets. Comparison reads uptime/inputs without unnecessary profile queries. Keep the Stage4 pager characterization gate specific to C; it does not block R2/listing.
3. **B1 writer/build → B2 full status.** Follow Stage4's C-before-B1 public integration order. A separately assigned private B1 writer/reuse test unit can start from reviewed R1 while C/core integration is owned elsewhere: it needs no pager, remote reader or CLI edits. It adds writer/root operations in `generation` and `internal/build/{plan,run,progress}.go`; `internal/core/build.go` and the existing Nix adapter join only at the exclusive handoff. Return ordered host→Build results for build/status and later deploy. Preserve evaluation/impure/CWD/PWD/Nix flags, first-seen input groups, one shared clock sample, build-then-batched-output evaluation and lazy new-record metadata. Reuse matches toplevel+input-path map, not metadata/rollback, and sets current before later hosts finish validation. Test directory→links→JSON→roots→current failures, same-second collisions and earlier reuse/current effects on later failure; no transactional prevalidation or cleanup. Go-written records must pass the pinned Ruby reader in private roots; original-written records remain readable by Go. Stream progress through the owned Process/Nix seam only. B2 then wires default status to B1 and named/numeric/current modes to R1 lookup, preserving none; default build reevaluates target input metadata afterward. Keep original worker count before missing-host filtering and per-host partial query fields. A read-only selected-status seam may be tested earlier, but do not enable/claim the complete status leaf before its build-backed mode and CLI checks close.
4. **Retention after reader/writer contracts.** G2 pure rotation/removal planning can use reviewed R1/R2 records independently; mutation/CLI enablement follows B1's root/current model and its own reviewed disposable tests. Unified removal performs local destruction before remote; local destruction removes roots before record links/files/directory. Later failure retains prior deletions and does not repair current or recreate roots. Remote commands retain nix-env versus carrier-env routing; successful changed-host collection and carrier-deduplicated GC follow the source. Preserve current/min/max/strict-age/order and the exact existing collectGarbage policy; moving a checkout still changes its root namespace. Test fake remote refusal after local deletion, missing files, partial roots, interruption and old/new readers without touching production state. The two accepted GC progress corrections stay explicit. max-concurrent-gc's arbitrary-precision/resource decision remains specific to G2; HC/copy corrections do not silently change this option. No clamp or huge test workload, and no retention gate blocks reader/listing/comparison work.
5. Stage5 implements private health and deploy workflows, then native deploy.prepare. Own `internal/{health,deploy}`, core handlers and narrowly extended Nix/SSH adapters. Test copy-only, all actions, one-by-one/bulk, current-target skips, carrier profiles, dry-activate-first, interactive choices, reboot/wait-online, health keep-going and each partial copy/activation/confirmation failure. Auto-rollback connectivity confirmation is separate from health success. Never report rollback or remote termination without its actual result. No new universal scheduler/cache/retry/deadline.
6. Finish H2–H4 and production Go package/docs/shell/hooks/CI on feature branches. Normal Go commands, inputs commits, hook installation and documentation generation must work with Ruby/Bundler absent. Configuration `daily-update.yml` currently installs/signs Overcommit and updates root bundles; replace that ordinary path, while preserving unrelated Ruby service checks/dependency maintenance in an explicitly selected separate shell/job. Do not remove vpsAdmin/service Ruby or old compatibility oracle merely to pass a PATH check.
7. Adopt reviewed core CLI+SDK+site pins together, rebuild source-bound registry, migrate configuration shell/hooks and stop Go autoloading old scripts. Check identical checkout rebinding/stale bindings, ordinary command families, state/helper mixed versions and rollback. Publish reviewed feature branches. Default/production deployment, default-branch integration and session closure still require explicit direction.

## Persisted state, compatibility and recovery

Keep `.confctl/generations/<host with / replaced by :>/<timestamp>/generation.json`, explicit flakes mode, date/toplevel/auto_rollback/inputs/inputs_info and aliases. Root identity is configuration **realpath** SHA256 first8 plus `Etc.getlogin` semantics under `/nix/var/nix/gcroots/per-user/<login>/confctl-<hash8>`, not environment USER. Same-second new-record collisions fail without invented suffix. Save directory→links→JSON/newline→roots→relative-current replacement; retain partial state on every failure. No new schema migration or lock purporting to coordinate old clients. Sequential old/new use is supported; simultaneous mutating clients remain unsupported.

Reader tests use private root/login/TZ/clock adapters. B1 must prove Go-written state accepted by the pinned Ruby reader as well as Ruby-written state accepted by Go; R1 alone cannot prove both. Moving a checkout changes its root namespace and does not migrate old roots automatically. Software rollback restores previous tool **and matching configuration/scripts revision**, retaining generation/site data and roots. It cannot resurrect removed generations, lost roots or an already executed remote action. Capture actionable partial-state diagnostics in owning docs.

## Verification and readiness

For each bounded unit: source-backed tests and applicable original-family characterization; focused Go tests/vet/format in declared Nix development tools; intentional commit; mandatory independent affected review; then longer disposable integration through a fresh watcher. Final module/site/harness/race and all relevant compatibility suites follow at exact final heads. This plan itself runs no application tests and claims no new runtime result.

Ordinary authorized Nix development/build and meaningful disposable tests are available. The old private-store/evaluator vectors and utility authority inquiry remain held specific operations and are parked; do not copy their acquisition machinery or treat their failure as a blanket project ban. Choose ordinary small fixtures, inspect build plans and stop unexpected kernel/toolchain work under the verification procedure. State/root integration must use genuinely disposable roots/profiles/store ownership; fake nix alone cannot protect absolute original GC-root writes. Existing image/host/session ownership is never inferred. New tiny fixture execution requires its normal concrete verification brief, not reuse of a held selection.

Retain every historical Expected/fixture/normalizer/capture. Add new separately identified family tests rather than fitting the oracle to Go. Preserve honest evidence labels: source-derived assertions, adapter tests, installed command observations, packaged integration and review are different. Resolve **I2** real Git/index/editor/hooks/ctty/job-control/signals/cancellation and **full47=46/1 unaccepted** with an explicitly assigned current owner; neither is erased or bypassed by more unrelated passing tests. All57 unchanged comparisons remain required, with already accepted presentation differences reported against actual results; no dropped subset, rewritten Expected or new normalizer. Where the strict old capture operation remains unavailable, lead must select a separate legitimate acceptance plan and explicitly disposition what historical discrepancy remains; independent functional families continue.

Completion requires all29 leaves, both site handlers and native hooks, four helpers, old/new state/helper checks, Ruby-free normal package/shell/docs/hooks/ordinary CI, configuration feature adoption and whole-branch independent review. Maintain coded/tested/reviewed/packaged distinctions until each gate has actual evidence. Final review includes the complete core and configuration histories, supported SDK/pin consumers and migration conclusion; preserve real consumed pins while consolidating obsolete unapplied work. A green test or published branch is not merge or production-cutover permission.

## Inputs and handoff

Current source inputs are the core registry/handlers/tests, Ruby owners and compatibility catalogues, seven-stage plan, Stage3 SSH/gen-data and Stage4 briefs, package/shell/workflow definitions, and configuration extensions at the heads above. Existing scoped review records are cited in the matrix. Lead delivered the completed helper/tooling artifacts below; their reports were read fully and all six artifact byte counts/SHA values matched. Their historical source context is e544c3d/core and 0c557149/configuration; this supplement uses bbde13f for current command availability.

| Delivered input | Bound receipt and use |
| --- | --- |
| [Helper report](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage6-helper-contract-inventory-v1/report.md), source-manifest/input-matrix/literal-inputs JSON siblings | Report SHA256 `0c408543e516983a2c12726b04cefdb874012d672998096d2f69b0793b70ad49`; 24 source owners and 108 inert cases (20/15/28/45). The 93 noncarrier cases remain source nominations; original carrier57 is separately accepted. H1 and remaining helper interfaces above use these contracts. |
| [Tooling report](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage6-tooling-hook-inventory-v1/report.md) and inventory.json | Report SHA256 `4ed27723ab202f9d10a90a0428d824860485812c11d19347a705e0cb42986008`; 149 sources/15 unobserved cases. T1/T2 include the actual 7+4 checks, Ruby consumers, docs and service-lane obligations. |
| [Parent inventory acceptance](evidence/stage6-source-inventory-acceptance-v1.json) | SHA256 `6684d3be5b10b39c0bc85d8773ae5dc94cf83ee0a1b3583870cf327b092eee81` binds complete sibling identities and source checks; no runtime result is implied. |

The three other owner preparation pointers, including imp2's gen-data type/state inventory, are still awaited through lead; no undisclosed root was inspected. R1 and SSH source work is assigned independently. Incorporate any delivered corrections before their affected unit is finally accepted; inventory counts never count as executed tests.

Lead references this supplement from mutable plan/state. No held design document, application source, old evidence, normalizer or fixture is edited by this design task. No review, commit, deployment, merge, portal registration retry or lifecycle action is performed here. Session stays open.

Stable portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
