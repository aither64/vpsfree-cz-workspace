# Stage 1: authoritative command registry, parser and help

Implementation brief for the [accepted Go plan](go-rewrite-plan.md), 2026-10-10.
Lead accepted the help/availability and extension boundaries below. This is
source-grounded planning, not implementation or new runtime evidence.

## Scope and owning files

Keep `github.com/vpsfreecz/confctl/experimental`, `confctl-go-prototype`, its
package/wrapper and SDK paths unchanged. Only current `ls`, status-none and site
handlers execute. Rediscover/deploy hooks remain test-driver-only. No process,
Nix, status, selection, state, transport, packaging, CI or shell redesign.

| File under `experiments/confctl-go/` | Responsibility |
| --- | --- |
| New `internal/cli/{registry,builtins}.go` | Pure types, validated command tree, all builtin declarations and derived lookups/availability. No core/SDK/process/filesystem dependency. |
| New `internal/cli/{parser,help}.go` | Ordered parsing and help rendering from that tree. Standard library only. |
| New `internal/core/command_registry.go` | Adapt existing validated extension metadata and parsed values to current `core.Options`. |
| `internal/core/cli.go` | Replace `Builtins`, `Inventory`, handwritten parsing and embedded help routing. Retain handler bodies and engine/log boundary. |
| `internal/core/extension.go` | Check collisions against owning registry; retain current schema and known-shape validation and execution behavior. |
| Owning tests and `README.md` | Actual CLI tests and registry-derived capability table. Remove production use of `help_{root,ls,status}.txt`; retain only as test expectations if useful. |

## Declarations and types

All 29 action declarations were directly checked in pinned [app.rb][app]:
configuration4 (37–57), inputs8 (59–159), inventory/build/status3 (161–206,
283–299), deploy/health2 (208–281), comparison2 (301–351), SSH3 (353–417),
generation/GC4 (419–513), gen-data3 (515–534). The [command catalogue][commands]
is the complete option/usage checklist; do not create another independent array.
Copy source descriptions, argument display strings and declared aliases exactly.
No application command declares a command alias. Declare group nodes from the
same source; `help` is a framework entry, excluded from the 29-leaf count.

Use `CommandSpec{Path, Summary, Usage, Arguments, ArgumentPolicy, Options,
Handler, Availability}` and `OptionSpec{Key, Names, Kind, Default, Multiple,
Negatable, Choices, Metavar, Description}`. `Names` retains source order for
help sorting; names have no dash prefix. `Kind` distinguishes switch/string/
integer; typed `Value` retains null, false, empty string, integer and string list.
`ParsedValue` records explicit presence. Copy default lists per invocation.
`Invocation` contains command, global/options values, args and unmodified raw argv.

Owning functions: `BuiltinRegistry`, `NewRegistry`, `Registry.Parse(argv)`,
`Registry.Help(path, width)` and `Registry.CheckAvailability(inv)`.
Handler IDs are None/List/StatusNone/KnownExtension. Availability is unavailable,
available or conditional with reason; status's condition is generation=`none`.
No second supported-command list. Validate path/option collisions, parent/leaf
conflicts, type/default/negation/repeat consistency and handler/availability.
Keep ordered declarations and derived indexes private, not mutable global maps.

Source subtleties to encode: switches default false and negatable unless stated;
ordinary flags default null, repeated attr/tag default `[]`. Global color is
string auto, choices always/never/auto. Nix `max-jobs`/cores and deploy wait-online
are strings (wait-online default "600"); health max-jobs and copy/GC counts are
Integer default5. `--gc` is a long alias of collect-garbage, not `-gc`.
`allow_shared` is the source key/spelling; Ruby OptionParser normalizes `_`/`-`
for long-option matching. Preserve spelling in help. Do not inject managed=yes,
status generation, deployment action or local-generation defaults into args.

## Ordered parsing and effect boundary

Parse global options, then command components and that command's option block.
Stop at first positional or `--`; keep the remaining tail literal and ordered.
Preserve repeated values, last scalar/switch wins, explicit empty values,
attached short values, clusters, `--name=value`, separate values and declared
negation. Value-taking short options consume the cluster remainder. Do not add
universal positivity/range rules or convert Nix string options to integers.

Argument display is not enforcement. GLI free-form `arg_name` suppresses its
count checks: cluster/generation and root-input ls commonly ignore extra tokens.
Keep those tokens in existing `Options.Args`/logs. Add/rename and several input
commands validate inside handlers; their future checks must not run before
stage1 unavailable refusal. Commands with no argument declaration have a
parser-level zero-argument contract. Current runtime-kernels separately retains
its pre-engine max1 check. See app declarations and `Command#require_args!`.

Flow: parse globals/version; read only explicit registry JSON; build combined
registry; resolve parsing/help; check availability and current extension arity;
then `core.New`, log and existing handler. No logs/files, Nix/Git/SSH, extension
processes or configuration setup before the execution boundary. Keep version's
pre-registry special case, including exact accepted exit1/stderr bytes.
Known unavailable actions and unsupported status modes return2; parse errors
return64 and contextual help; registry failures return1. Groups never choose a
mutating child implicitly. A valid help request succeeds without the executable.

Adapt to existing `core.Options`, including HasOutput, ordered attrs/tags and
nil/empty distinctions. Leave `LogCLI` output/order and supported raw argv
unchanged. Do not replace services with generic option maps or change successful
log creation/unlink and failure-log retention.

## Help and extension boundary (lead accepted)

Generate exact default root help (1269 stdout bytes, empty stderr) and `ls` help,
including invalid-managed error help, from metadata. Root help is the **reference
command inventory**, not an implementation claim. Preserve logical name confctl,
source summaries, ordering, padding, blank lines, defaults and wrapping. Sort by
primary declared name; use width80 as the prototype does today, without spawning
terminal utilities. No production embedded-text fallback or string insertion.

Detailed unavailable-leaf help states unavailable; status help explicitly limits
execution to `--generation none`. Group help lists children and availability.
No new `help --availability` flag. Expose availability through registry data/tests
and the README capability table, checked against registry output. No production
man-page regeneration in this slice. Full terminal-width parity remains unverified.

Honor `-h`/`--help` only within the parsed option block and `help <full path>`.
Remove Go's current scan for --help after a positional/`--`: this is a deliberate
source-derived correction, with dedicated tests. It changes none of the 41
accepted inputs. Automatic framework abbreviations, `_doc`, help completion
mode and uncovered error wording remain scoped compatibility obligations; do
not claim complete GLI emulation or grow that framework in this slice.

Keep `CONFCTL_EXTENSION_REGISTRY`, schema1 and current exact runtime-kernels
shape validation. Adapt its static group/leaf metadata into the same tree;
`machine-filter` means show-trace+attr+tag, **not managed**; confirmation means yes.
An omitted group uses the current known group definition; a supplied group still
must match. Hook-only registration adds no command. Group/leaf help never runs
extensions and works with nonexistent executable paths. Preserve collision,
unknown-field/trailing-JSON and unsupported-shape refusals. General command names,
custom options, registry/root binding and SDK publication remain stage2.

## Checks and completion

- Review declarations against app.rb and handler argument owners. Test registry
  traversal/invariants and representative alias/default/type cases, not equality
  to a second copied declaration array. Test unknown paths and malformed registry.
- Exercise Parse and actual core.Main/subprocess routing: attached/clustered and
  repeated/negated flags, empty values, positional stop/--/help, nested help,
  status guard and site argument limit. Preserve caller argv. Alter a test-only
  registry option/description/default and prove parsing/help both follow it.
- Compare root-help/version and invalid-managed streams/exits with existing
  expected JSON. Test every unavailable leaf via registry traversal in disposable
  empty CWD with child-tool/extension sentinels; assert no calls/files/logs.
  Cover builtin/extension collisions, invalid schema and hook-only/known help.
- Retain current Options/log tests and all 41 fixture/reference/normalizer files
  verbatim. Run their existing fake-tool comparisons once with new candidate
  provenance; no benchmark, container/image or real deployment check is needed.

Commands proposed, not executed here: in the declared experimental environment,
from `experiments/confctl-go`, focused `go test ./internal/cli ./internal/core`
with final test-name selection, then `go test ./...`, `go vet ./...`, and
`go test -race ./internal/cli ./internal/core ./extension ./site`. Lead owns
execution/commits/review; uncertain checks use a fresh policy watcher. Intended
commits and quick checks precede mandatory independent affected review.
Success means one registry controls parsing/help/collisions/availability, current
supported behavior still matches and unavailable handlers cannot acquire effects.
No state migration/default cutover; recovery is reverting the experimental change.

## Accepted integer compatibility correction (2026-10-10)

Lead accepted preserving Ruby's full valid Integer semantics for the second
Important finding in [the Stage 1 review](stage1-review-report.md). No machine-int
range restriction is accepted. This addendum specifies implementation and future
checks; the architect performed source reads only. Immediate command-help
precedence remains the separate narrow step9 remediation.

The pinned Ruby3.4.9 `optparse.rb:2078–2089` first matches signed radix/separator
syntax, then calls `Integer(s)`. Lead's
[20-input converter observation](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage1-ruby-integer-characterization.json)
confirms `010`/`0_10`→8, `+0X1_A`→26, `-0b100`→-4, both signs beyond int64,
and rejection of `08`, `0o10`, `0d10`, bad underscores and non-ASCII digits.
This is a dependency observation, not a new CLI golden or complete grammar test.

### Representation and owning changes

Change only private `internal/cli.Value.Integer` from `int` to a value
`big.Int`, retaining `Kind == Number`; its zero value is numeric zero, while
`Kind == Null` still means absent. Keep `Int(int)` for builtin literals, setting
a fresh field with `SetInt64(int64(v))`. Parsing constructs a fresh Number value
directly. Do not add a second integer representation, nullable pointer default,
text fallback, float conversion or arbitrary range/length restriction.

Source inspection found only help formatting and availability comparison read
`.Integer`; the constructor writes it. `core.handlerOptions` and the known
extension invocation payload have no numeric consumer. Owning changes are
`internal/cli/{registry,parser,help}.go` plus their tests and the existing actual
Main tests in `internal/core/cli_test.go`. Builtin declarations retain `Int(5)`.
Keep SDK/schema/wire values, handlers, generation semantics, packages and all 41
references unchanged. Future executing handlers own any checked range conversion.

`Value.clone` must allocate independent integer storage with `Set` into a fresh
zero `big.Int`. Calling `Set` on a shallow-copied field can reuse shared storage;
reset the destination field before copying. Retain existing list copying.
This one helper covers `cloneOptions`, `cloneCommand` (including
`Availability.Equals`), constructor input copies, registry getters and parser
defaults. Treat values obtained by ordinary struct/map assignment as borrowed
until cloned before mutation; do not expose shared mutable declaration storage.
Keep current Number/Null/type validation. Format Number defaults with
`Integer.String()` and compare numeric conditions with `Cmp(...) == 0`, after
the existing kind check. Never compare pointers, limbs or decimal strings.
Unmodified default help must still print `5` with identical padding/wrapping.

### Lexical converter

Use a small private `parseInteger(text)` in `parser.go`: match the fully anchored
ASCII translation of the pinned OptionParser expression, then call
`SetString(text, 0)` on the original token and require success. The decimal
alternative permits `0_10`; base-zero conversion supplies octal meaning and
rejects `08`. The lexical gate rejects `0o`/`0d`, underscores directly after
`0x`/`0b`, doubled/leading/trailing underscores, whitespace and non-ASCII digits.
Allow the source's signs, uppercase prefixes and interdigit underscores.
Do not trim, strip separators, parse a prefix or use bare base-zero conversion.
Return the existing invalid-argument error with the untouched token on either
failure. Preserve ordered parsing, presence, last-value wins and help precedence;
Nix string flags remain Text even when they look numeric.

This follows the inspected pinned declared Go1.26.5 `math/big/int.go:16–25,94–100,
475–513`: zero-value support, explicit `Set` copying and whole-string base-zero
conversion. Its accepted `0o`/prefix-underscore forms explain the separate Ruby
lexical gate. No runtime conformance claim follows from these source reads.

### Focused verification and review disposition

- Parser tables exercise actual builtin integer options with decimal/octal/
  binary/hex, signs, separators, zero/negative zero, both beyond-int64 values
  and the observed invalid forms. Cover separate, attached-short and equals
  arguments, last-value wins and unchanged raw argv. Assert Number and exact
  numeric value, with invalid tokens retaining contextual errors.
- Mutate nonzero multiword defaults/conditions before and after `NewRegistry`,
  through returned declarations and one parsed invocation. Later help, registry
  reads, conditions and a second invocation must remain unchanged. A test-only
  numeric conditional declaration must match equal decimal/radix values and
  reject unequal values and Text; it adds no executable handler or wire feature.
- Actual Main tests distinguish valid huge/radix values reaching unavailable
  exit2 from invalid-value exit64, with existing process/file/log sentinels.
  Exercise help before/after integer errors. Preserve all exact root/ls/version/
  parser-error reference tests and default5 help; add no corpus/normalizer change.

Use the existing focused CLI/core, module and race checks above after the patch;
no benchmark or integration environment is needed. Lead accepted this addendum
and assigned implementation. After quick checks and consolidation, lead selected
step10 general/architecture/risk-numeric review for the new private mutable
ownership. The boundary remains private stdlib implementation, with no expanded
advertised contract or migration. The help-only fix stays under step9; unaffected
scope/services conclusions remain retained. No runtime action occurs here.

[app]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/app.rb#L25
[commands]: ../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/docs/compatibility/commands.md
