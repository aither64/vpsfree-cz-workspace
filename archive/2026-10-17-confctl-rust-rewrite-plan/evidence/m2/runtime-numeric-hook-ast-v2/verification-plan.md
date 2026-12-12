# Checker-only numeric probe follow-up

This immutable v2 changes verification support only. Project candidate
`probe_runtime_numerics.rb` remains SHA256
`2d2b0ab7f9a11a7cfd918525a40c66d26b04e130f75c00df7eceec59ed3d6637`;
`src/remote/json/PROVENANCE.md` remains SHA256
`b365da96803d688e84d068040b804b58db13fdb88507010df477abdbc0d68392`.
No live/index path, original expectation, retained v1 evidence, dependency,
package or default changes. Owner1 ran no verification.

Owner0's v1 result remains terminal1: actual lint0/empty stderr and both native0
probe results with empty stderr and complete257843-byte stdout equality to the
retained original reference. Their exact stdout SHA256 is
`c2b7cfeef0b7a61455421e2131c431348e5d9e82cd6989f5d0b6de0564df6cc2`.
AST support failed independently and is not accepted from byte equality.

The authorized parse-only diagnosis in
`milestone-commit-v1/numeric-ast-diagnosis-v1.{json,stdout,stderr}` identifies only
two structural differences. Ruby3.4.9 gives `(center + delta)` and
`(state * 6364136223846793005)` single-child BLOCK wrappers enclosing the
identical OPCALL nodes. Source locations change, but variables, operators and
literal values do not. The v1 reference omitted those grouping parentheses.
Its claim that grouping cannot change RubyVM AST shape was incorrect.

The v2 checker makes exactly two new single-occurrence source replacements:

```ruby
bits << center + delta if center + delta >= 0
bits << (center + delta) if center + delta >= 0

state = (state * 6364136223846793005 + 1442695040888963407) & mask
state = ((state * 6364136223846793005) + 1442695040888963407) & mask
```

Each pair shows the old reference expression followed by the new reference
expression. No candidate expression changes. The AST projection, complete
node/local/literal/operator fields, original source hash guard, previous exact
style translations, token projection and both equality assertions are unchanged.
No BLOCK node is removed. All grouping wrappers must now compare exactly.
Raw original/candidate AST equality remains a separate reported value; it is
not claimed or substituted for the explicit bounded-reference comparison.

Owner0 runs only the command in packet.json under the qualified existing
Ruby3.4.9/JSON2.21.2 environment, saving native status, full stdout/stderr and all
three ASTs. No new lint, application probe, output/corpus generation, Cargo, Nix
build or broad suite is required. Reuse only the prior exact lint/native-output
proof whose unchanged candidate hashes are listed above. Lead must accept this
follow-up and the revised literal97source packet before owner0 applies/restages
those exact project bytes and retries normal hooks. V1 failure and all original
captures remain unchanged.
