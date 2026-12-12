# Shared Nix literal correction: T1A-F1/F2/F3

Design-only remediation brief, 2026-10-14. Lead accepts all three correctness
fixes. Implementer2 owns the shared formatter and its consumer regressions;
implementer5 owns docgen integration expectations and documentation. This brief
supersedes earlier claims that shared scalar encoding is safe or unchanged. It
does not change the eight historical held documents or their captures.

## Startable unit and ownership

Correct the existing serializer in `internal/core/extension.go`, used by
`NixLiteral`, `genDataNixLiteral` and `DocumentationNixLiteral`. Keep one recursive
formatter, one string encoder and the existing key-layout parameter. Add private
helpers where useful; do not introduce another serializer, public option,
protocol version or fallback. Both private wrappers sort map keys lexically;
G1 preserves machine request/projection and list order, not map insertion order.
Default `NixLiteral` continues to quote every key.

| Owner | Files and deliverable | Boundary |
| --- | --- | --- |
| imp2 | `internal/core/extension.go`, `internal/core/gendata_format_test.go`, `internal/core/core_test.go`, `internal/core/json_test.go`; `extension/README.md` | Shared F1/F2/F3 implementation, source-based expectations, existing RPC error path and public scalar contract explanation. No new SDK method or registration/CLI integration. |
| imp2 | `internal/gendata/files_test.go`, new `internal/core/gendata_literal_integration_test.go`, `internal/core/site_conformance_test.go`, new opt-in `internal/core/nix_literal_nix_test.go` | Exercise the real encoder at existing write boundaries, the separately supplied site executable and finite real-Nix semantics. Production G1 writer and site implementation need no change for these findings. |
| imp5 | `cmd/confctl-docs/formatter_test.go`, `cmd/confctl-docs/main_test.go`, relevant `internal/docgen/*_test.go`, `internal/docgen/README.md`; affected synthetic `internal/docgen/testdata` entries only | Consume the exact shared fix; verify rendering/error propagation and update the explanation of intentional corrections. No local quoting/number implementation. |
| lead | Immutable handoff, affected reviewer1 assignment, optional configuration-owned test assignment | Only lead coordinates cross-branch integration. No entry into another owner's active task root. |

The design reads immutable G1 formatter commit
`b14e461b63d3953ba273c157dd46ed44ef85ea6a`, G1 file-workflow commit
`abeb8cdb897d317e27567f59ed55d8111a436c2b`, and T1a head
`dfcec00f8ecb2657abab2f53953b02a0ab0f0f49`. T1a's shared dependency is
`177899d0299f02b4c3f1fcd41afd7faf6dfc6476`, recorded as content-identical to
`b14e461` in [the T1a review packet](go-docgen-t1a-review-packet.md).
The registered core checkout observed during this task was
`be43bd45565d5bd74fe0c20f9c91f57cd3f7fc3c`; its old formatter does not supersede
those owned dependency commits. Apply the fix to imp2's actual handed-off branch
and report its exact base and head, rather than replacing shared files wholesale.

## Why output changes

F1 is a language mismatch: Go quoting can produce escape spellings that are not
Nix escapes. F2 currently returns arbitrary `json.Number` text and emits negative
list items as ungrouped expressions. F3 applies the original ASCII bare-key rule
without excluding reserved tokens. Fix valid ordinary values and keys; do not
restrict metadata to examples that happen to survive the old implementation.

Language evidence is reviewer-attributed from the fully read
[completed T1a review](go-docgen-t1a-review.md) and lead's exact source-conclusion
relay. Reviewer1 inspected retained Nix 2.34.8 `lexer.l`, 11287 bytes, SHA256
`d99728c459b66439292bbbc7774865c5d3586bf38e3e0bbd6184cf540dfa007b`, and
`parser.y`, 24197 bytes, SHA256
`1d015ecd5362288568cdfdf82fd97c9d5361c61001a3717a25eda2c693dc0e25`.
The cited lexer lines 46–72, 105–106 and 128–138 establish special `n`/`r`/`t`
unescaping and the token rules; parser line 299 and lines 556–568 establish the
unary-minus/list and attribute grammar. Lead confirms FLOAT requires a point,
negative `expr_op` needs grouping in an `expr_select` list, the nine reserved
words below require quoting, and `or` is specially admitted for attributes.
Architect0 has not reread those source files or executed Nix; direct retained
literal pointers are being obtained by lead, without a new acquisition gate.

Corrected scalar/list text is intentionally visible through all three
entrypoints, including public SDK/RPC `format.nix`. Only the default quoted-key
policy is unchanged. This is a correctness change to experimental serialization,
not an assertion that all old bytes remain compatible. Supported Go input kinds,
method signatures, JSON-RPC envelopes, indentation, sorted map layout and array
order remain as before. Unsupported native Go kinds still return errors.

## F1: one Nix-semantic string encoder

Implement a single pass over valid UTF-8 input, returning a double-quoted Nix
string or an error. Use it for values and quoted keys. Do not run `strconv.Quote`
and then repair its output, and do not route through JSON string syntax.

| Input content | Required Nix source spelling / result |
| --- | --- |
| Quote U+0022 | `\"` within the outer quotes |
| Backslash U+005C | `\\` |
| Literal `${` | `\${`, so no interpolation is evaluated |
| LF / CR / TAB | `\n` / `\r` / `\t` respectively |
| Other representable controls, including BS U+0008, FF U+000C, ESC U+001B and DEL U+007F | Literal byte content in the quoted string; never Go-only `\b`, `\f`, `\xNN` or `\uNNNN` spellings |
| Valid non-ASCII UTF-8, including U+0085, U+2028 and supplementary characters | Preserve the UTF-8 sequence; no Unicode normalization or ASCII-only re-encoding |
| NUL U+0000 | Explicit unsupported-NUL formatter error, no usable partial result |
| Invalid UTF-8 in a directly supplied Go string | Explicit formatter error rather than replacement or byte loss |

The table describes input characters, not a request to place invisible control
characters in documentation. Tests construct them using Go/JSON escapes and
compare actual bytes. Literal backslash followed by `n` must remain two
characters, distinct from LF. Combine backslash plus `${`, consecutive dollar
signs, embedded quotes and trailing backslash in tests; a one-pass encoder must
not double-escape its own output. Escape CR explicitly even where literal source
newline handling would normalize physical line endings.

Replace the discarded error in quoted-map-key rendering (`q, _ = ...`) with
normal error propagation. Reject a bad key even if its value renders normally;
test nested keys and values. All entrypoints return an empty text result on
failure. This does not add an input sanitizer to JSON-RPC: the existing stdlib
JSON decoding boundary retains its own decoding behavior. Direct invalid-byte
Go input and decoded, valid UTF-8 input are distinct cases.

`literalExpression` remains docgen's explicit already-Nix source bypass. Its
text is not passed through the literal encoder, number validator or reserved-key
policy. Its existing validation and trust boundary remain visible in tests and
README; these fixes do not make raw expressions into safe arbitrary data.

## F2: numbers and list grammar

Keep `json.Number` as a token. Reject the empty string explicitly, then use the
owning `encoding/json` number validation boundary, for example
`json.Marshal(json.Number(token))` with its error checked. The empty check is
necessary because that marshaler's empty-number convention is zero. Do not use
`Float64`, a machine-width integer parse or a new handwritten number grammar as
the validator. The validated original spelling remains the precision source.

If a valid token has an exponent but no decimal point in its mantissa, insert
`.0` immediately before `e`/`E`. Keep sign, digits, exponent sign/case and zeros.
Thus `1e3` becomes `1.0e3`, `-2E-4` becomes `-2.0E-4`, and `1.25e+2` is unchanged.
Plain JSON integers remain Nix integer syntax; decimal/exponent values use Nix
FLOAT syntax. This preserves token precision before Nix evaluation, not a claim
that Nix supports arbitrary-size integers or exact arbitrary decimal arithmetic.
Never silently convert an out-of-range integer to a float. No new range policy
is introduced by this unit; record any real-Nix range refusal separately.

Finite `float64` remains an accepted existing Go input kind. Keep a roundtripping
finite decimal rendering and ensure it contains a decimal point (append `.0`
when the current fixed-point rendering is integral). `float64(1)` renders `1.0`,
and a negative floating zero renders `-0.0`. Reject NaN and both infinities with
the existing error result. This intentionally corrects the previous loss of the
floating type for integral float64 values; no conversion of JSON tokens is
involved. RPC numbers remain `json.Number` after the existing `UseNumber`
decode, so Go type distinctions that JSON cannot carry are not invented on wire.

At each list-element boundary, parenthesize a negative numeric expression:
`(-1)`, `(-0)`, `(-2.0E-4)`, `(-0.0)`. Base this on the numeric input kind and
validated rendering, not an arbitrary rendered string prefix. Do not add
parentheses around the string `"-1"`. Nested lists apply the same rule. Scalar
and attribute-value negative expressions can keep their ordinary unary-minus
spelling; do not implement a general expression parser.

| Input | Required source detail | Finite value/type expectation |
| --- | --- | --- |
| `json.Number("9007199254740993")` | All digits unchanged | Nix `int`, exact value; this example is within its signed range |
| `json.Number("1.0")` | `1.0` | Nix `float` with value 1 |
| `json.Number("1e3")` | `1.0e3` | Nix `float` with value 1000 |
| `json.Number("-125E-3")` in a list | `(-125.0E-3)` | One list element, Nix `float`, value -0.125 |
| `json.Number("-1")` followed by `json.Number("2")` | Separate `(-1)` and `2` elements | Length two, values -1 and 2, both `int` |
| `json.Number("-0")` in a list | `(-0)` | Integer zero; no signed-zero integer claim |
| `float64(1)` / negative floating zero | `1.0` / `-0.0`, grouped if negative in a list | Floating type; do not require JSON to expose a signed-zero bit |
| `""`, `"+1"`, `"01"`, `"1."`, `".5"`, `"1e"`, whitespace-wrapped number, `"NaN"`, `"1; builtins.abort ..."` as `json.Number` | Error, empty result | No generated expression or injected syntax |

Large valid tokens beyond the target evaluator's numeric range need a Go
text-preservation test, not a fictitious successful Nix value roundtrip. Finite
fractional roundtrip examples use exactly representable values to distinguish a
serialization bug from target floating arithmetic.

## F3: private per-map key policy

Retain the existing full ASCII test `[A-Za-z_][A-Za-z_'-]*`, including its
intentional rejection of digits even after the first character. Additionally
reject these exact, case-sensitive reserved words as bare keys:
`if`, `then`, `else`, `let`, `in`, `rec`, `with`, `assert`, `inherit`.

Keep `or` bare in private mode: the accepted grammar's attribute production
specifically admits `OR_KW`. This is a deliberate grammar exception, not a
general rule allowing keywords. `true`, `false` and `null` remain admissible
identifier spellings for attribute names. Test them as keys, distinct from their
expression meanings. Do not broaden the original ASCII rule to other identifiers
merely because Nix could parse them.

Any invalid or truly reserved key makes **all keys of that map** quoted in G1
and documentation mode. Child maps decide independently; neither parent nor
sibling quote policy leaks into them. For example, private `{if: 1, okay: 2}`
renders both `"if"` and `"okay"`, whereas `{or: 1, okay: 2}` keeps ordinary
bare keys. Both sort lexically. Default `NixLiteral` quotes every key in both
cases. Quoting does not drop, rename or normalize the key. NUL/invalid UTF-8 keys
return errors through F1, not malformed assignments.

## Consumer behavior and failure residue

The formatter is pure, but newly detected invalid input reaches existing
consumer failure phases. Preserve those phases instead of moving validation to
make tests look cleaner.

* **G1:** `internal/gendata/files.go` projects first, opens/truncates the fixed
  `.new` sibling, then calls its injected formatter. A real formatter error
  leaves the newly created/truncated sibling, closes it exactly once, retains
  the formatter error if close also fails, and performs no write or rename.
  An existing `.new` alias can already have affected its target at open; do not
  claim unconditional destination preservation. `All` completes containers
  before requesting networks; a network formatter failure retains the earlier
  containers replacement and the actual network sibling effects. There is no
  cleanup, retry or paired rollback. Keep current filenames and final single LF.
* **Docgen:** `internal/docgen/options.go` calls the injected renderer and adds
  the option name to errors. `internal/docgen/files.go` renders completely
  before opening `.new`; formatter failure leaves both destination and sibling
  untouched, including existing aliases. `cmd/confctl-docs` returns failure with
  its diagnostic and no partial stdout. Keep dynamic Markdown code-span
  delimiters and raw-expression bypass; assert the rendered Nix text as well as
  its Markdown wrapper. A complete old fixture remains unchanged unless a
  specifically identified F1/F2/F3 expectation is wrong.
* **SDK/RPC:** `extension/client.go`'s `Client.Nix` invokes `format.nix`.
  `internal/core/extension.go` decodes with the existing exact-number boundary
  and returns `NixLiteral`'s error through the existing service response. Exercise
  nested control strings, reserved keys, large integers, negative lists and
  exponent numbers over the actual peer/service path. NUL must return a service
  error, not successful empty text. Malformed direct `json.Number` values may be
  rejected by the existing wire marshaler before the core; test both layers
  honestly rather than requiring an impossible valid-JSON request.
* **Site:** configuration-owned `extensions/internal/site/site.go`'s Rediscover
  selects fresh full inventory, preserves chosen machine-name order, excludes
  carried machines and calls `Client.Nix` before the replacement message and
  `cluster/netbootable.nix` write. Existing
  `TestNetbootPublicProtocolOrderAndCarriedExclusion` supplies a fake formatter;
  it proves the site's consumption/order only. Add a core-owned executable
  conformance case using the real service and an explicit external site binary
  for strings with quote/backslash/interpolation/control/UTF-8 content. Use a
  private root and injected inventory, no discovery, Nix evaluation or SSH.
  A NUL name must fail before that site's message/write and preserve its
  preexisting netboot file. No production machine-name admission rule changes.

For G1 tests, use the existing injected literal function and actual small
formatter-to-generator tests in `internal/core/gendata_literal_integration_test.go`;
`gendata` must not import core and create a dependency cycle. Existing fake
write/close seams remain useful
for phase precedence. Add real NUL-key/value failure cases to prove the new
errors reach that seam. Tests use disposable roots only.

For the site case, extend `internal/core/site_conformance_test.go`'s explicit
`CONFCTL_TEST_SITE_EXECUTABLE` convention. Keep the site implementation in the
configuration module. If a configuration-owned assertion is needed, lead
assigns its owner; imp2 does not enter or edit another active worktree.

## Dependency handoff, verification and review

1. Imp2 reports the exact owned base, implements the shared correction and
   focused tests, and commits with ordinary active hooks. Prefer a small coherent
   shared formatter/tests/documentation commit that imp5 can consume unchanged;
   keep G1-only follow-on tests distinct if their source dependency is absent
   from tooling. Report file list, full commit identities and quick results.
2. Lead supplies the immutable shared commit to imp5. Imp5 verifies the dependency
   relationship/content, incorporates it through the assigned branch workflow,
   then commits only docgen expectations/README and its integration regressions.
   No temporary copy of the serializer and no concurrent edits to imp2's files.
3. Run focused checks in the declared `.#experimental` Nix development shell,
   retaining the current lock, Go module and tooling. Core quick checks cover
   `go test ./internal/core ./extension` with a focused selection first; G1
   checks cover `go test ./internal/gendata`; tooling checks cover
   `go test ./internal/docgen ./cmd/confctl-docs`. Run the relevant `go vet`
   package checks. No normal package switch is required. Commands here are a
   verification plan, not claims that this design task executed them.
4. After intended fixes are committed and quick checks pass, lead sends exact
   affected heads/diffs/results to retained reviewer1 for affected general/risk
   lanes and architecture only where the public scalar contract/dependency
   change actually warrants it. Reconcile F1/F2/F3 explicitly. Do not rerun the
   unaffected scope lane or represent the old clean lanes as review of new code.
5. Only after that affected review, perform the finite real-Nix checks below and
   longer executable conformance/race/package checks selected by lead. Use the
   fresh verification watcher for uncertain-duration work under the monitoring
   skill. Retain failures and fix causes; do not bless newly generated output as
   the expected answer. Final branch readiness still needs ordinary complete
   branch/history review and remaining product verification.

Focused Go cases must cover all three entrypoints, top-level and nested lists,
each reserved key, `or`/`true`/`false`/`null`, map-wide versus child-map quoting,
empty collections, ordinary unchanged values, raw-expression bypass, NUL and
invalid UTF-8 values/keys, exponent variants, exact large digits, malformed
numbers, nonfinite/integral float64 and unchanged unsupported Go kinds. Keep
existing source-derived tests except the assertions specifically contradicted
by these findings; write the reason beside corrected expectations. Never alter
historical Expected/captures/fixtures/normalizers to manufacture parity.

### Finite real Nix value/type/key roundtrips

Use the existing declared `pkgs.nix` in the ordinary development workflow, with
private fixtures and the committed corrected formatter. No package input/pin,
compiler fallback, flake evaluation, external URI or fleet effect is needed for
this check. Invoke the executable with a literal argv equivalent to
`nix --extra-experimental-features nix-command eval --json --file CHECK.nix`.
`CHECK.nix` imports only the generated literal file beside it and returns the
value, selected `builtins.typeOf` results, list lengths and `builtins.attrNames`.
It contains no derivation, external import or fetch expression. The finite
fixture values and expected bytes/types are committed before the run.

Keep this check in `internal/core/nix_literal_nix_test.go` behind an explicit
`nixliteral` build tag, separate from ordinary Go-only unit checks. An expressly
requested `go test -tags nixliteral ./internal/core -run '^TestNixLiteralRoundtrip$'`
must fail clearly if the declared Nix executable is unavailable, not skip or
substitute another parser. The test creates its own private directory and calls
Nix with literal argv; it uses the real shared formatter, not a test serializer.
This is a finite language check, not a return to the parked private evaluator
vectors. Longer scheduling remains lead-owned.

Run a small set of compound cases, rather than a backend census:

1. All F1 representative bytes, quote/backslash/literal interpolation and Unicode
   in both values and quoted keys. Decode returned JSON and compare actual UTF-8
   bytes and exact key spellings with the input. Literal `${builtins.abort ...}`
   remains inert string content, never an executed expression.
2. Positive and negative integer items, the exact large in-range integer,
   decimal `1.0`, exponent `1e3`, and exact fraction `-125E-3`, separately and in
   nested lists/maps. Check length, order, integer-versus-float type and value;
   JSON equality alone cannot prove numeric type. Decode integer outputs with
   `UseNumber`, never float64. Do not compare floating JSON spellings as proof
   of preserved original decimal tokens.
3. Each reserved key and the grammar exception `or`, with an ordinary sibling
   and an independently laid-out child map. Check exact `attrNames` and values,
   in both private and default-key policies. Include `true`, `false`, `null` as
   keys. This verifies successful parsing and preserved meaning, not just that
   the generated file happens to be accepted.
4. The docgen shared-renderer fixture's ordinary literal-value cases. Feed the
   Nix literal result itself to the semantic check; do not mistake a Markdown
   code span for Nix source. Keep arbitrary raw `literalExpression` inputs in
   Go bypass assertions; do not execute them. The existing `${alreadyNix}` raw
   example deliberately has no binding in this finite evaluator fixture.

Invalid/NUL cases stop at the formatter and are not sent to Nix. Separately
record executable identity, argv, committed fixture identity, status and
stdout/stderr for the finite semantic checks. Neither source review nor a Go
golden alone proves target evaluation. A failed check blocks the correction's
acceptance; no formatter-output-driven golden regeneration or restriction to
only the surviving valid metadata is an acceptable resolution.

## Compatibility, recovery and completion

No persisted schema, output filename, method, service name or mixed-fleet
protocol changes. Corrected generated Nix remains ordinary Nix data consumable
by existing readers; the finite real-Nix checks must establish that claim for
the covered values. A rollback to the old formatter can reintroduce corrupt
output for affected inputs. Retain prior output/normal source history for normal
operator recovery; this unit performs no automatic file repair or regeneration
and adds no version gate. G1's partial effects and docgen's different render
boundary remain part of their recovery documentation.

Imp2 documents the public scalar/error change in `extension/README.md`; imp5
documents the same shared semantics, exact-number limitations and raw bypass
in `internal/docgen/README.md`, linking the owning contract where appropriate.
Remove ambiguous claims that all controls use backslash escapes or that scalar
bytes are unchanged. Preserve ordinary sorted layout and clearly identify the
specific corrections rather than presenting generated bad output as parity.

Done for this unit means source fixes and source-backed regressions committed,
affected review accepted, and finite semantic plus actual consumer checks
reported at the exact heads. This document itself is only the startable design;
it does not claim implementation, passing checks, deployment or rewrite
completion. Other full-Go work proceeds. Ruby remains operational; benchmarks
stay canceled; parked evaluator/authority work and handle79393 remain untouched.
No hook transition, review invocation, commit, merge, package/runtime operation
or session lifecycle action is performed by authoring this brief.

Stable session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
