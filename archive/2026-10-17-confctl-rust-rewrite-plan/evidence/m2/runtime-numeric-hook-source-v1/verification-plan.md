# Numeric probe hook repair

This is an immutable source candidate for owner0's focused verification. It
does not modify the live worktree or staged index. No lint, Ruby execution,
Nix operation or Git action was launched by owner1 for this candidate.

The project delta is exactly a style repair and rename of
`tests/compat/site/probe-runtime-numerics.rb` to
`tests/compat/site/probe_runtime_numerics.rb`, plus that path's single reference
in `src/remote/json/PROVENANCE.md`. Original evidence paths and source hashes stay
unchanged as historical receipts. The original expected JSON fixtures are inputs
and must not be regenerated or edited.

Owner0 retains command, environment and verification ownership. Use the same
declared Ruby 3.4.9 / locked JSON 2.21.2 and existing RuboCop 1.85.1/dependencies
qualified for the normal hook. No new gem, alternate parser, warning suppression,
cop allowance or rule change is required. Keep the ordinary repository RuboCop
configuration and normal hook, including its environment receipt. A narrow lint
against the candidate needs the snake_case basename and the original repository
configuration; an evidence-directory default configuration is not equivalent.

## AST and token method

`compare_ast.rb` parses the retained exact original and candidate with Ruby's
own `RubyVM::AbstractSyntaxTree`, comparing node types, all child nodes, local
tables, operators and literal values. It omits source positions only. Extra
grouping parentheses and decimal literal underscores leave those values and
operations unchanged.

Three style rules change syntax shape. The checker constructs one explicit
style reference from the SHA-bound original using exact single-occurrence
source replacements: the two standalone map-body `begin` blocks become implicit
block rescue; the three existing default rescues spell `StandardError`; the one
known nesting String concatenation becomes interpolation of the same String
expressions. It does not claim raw AST identity or erase arbitrary nodes. The
candidate must equal this reference AST. The checker also compares the ordered
Ripper tokens to that reference, preserving strings/comments/symbols and numeric
values, ignoring only whitespace/newlines and grouping parentheses already
checked by AST. It writes all three ASTs and reports raw equality separately.
No application probe is evaluated by this checker.

The explicit rescue class is Ruby's original default. Both removed `begin`
blocks contain the entire original map body; the nesting block retains its
`begin`, since its input assignment precedes it. Interpolation evaluates the
same two String multiplications and inserts the same literal `0`; there is no
probe corpus, order, seed, guard, rescued operation, output or expected-data
change. Native output equality below remains required despite this reasoning.

## Byte comparison

Run the SHA-bound original copy and immutable candidate independently under
the identical qualified environment, arguments (none), stdin and working
directory. Capture complete stdout, stderr, native status/signal and toolchain
receipts separately. Neither path invokes hosts, Nix, child commands or state
mutation; it generates its fixed test corpus.

Require both native results to be 0 without a terminating signal, empty stderr
in the qualified direct Ruby environment, and byte-identical raw stdout. Compare
the exact original output against the retained
`evidence/m2/ruby-feature-numerics-v2/application.json` bytes, without parsing or
reserializing them for equality. Confirm that the same 2,434 float rows, port,
JSON and nesting rows remain in the complete byte-identical document; counts
are supplemental evidence, not a replacement for byte equality. Preserve all
three raw outputs and original failure logs. Do not rewrite expected data or
strip warnings, parser text, paths or any output prefix to make the check pass.

After focused lint/AST/native output acceptance and lead's literal allowlist
replacement, owner0 alone applies/restages the exact two project paths and
retries the normal-hook commit. All other held paths and unregistered helpers
remain unchanged/excluded.
