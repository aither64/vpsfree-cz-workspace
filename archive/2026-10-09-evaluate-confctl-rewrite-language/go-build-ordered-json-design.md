# B1/core ordered JSON handoff

Use the existing generation parser through one small export. The future exclusive adapter owner adds new internal/generation/json.go and focused tests; existing R1/B1a parser, model, reader and writer files remain unchanged. Current B1b implementation/commit/review continues against its injected values. This design does not assign application edits or run a parser, test, Ruby, Nix or package.

## Exact export and ownership

~~~go
package generation

// DecodeJSONValue decodes one complete JSON value into the existing ordered
// model. It performs JSON admission only, not generation-record validation.
// Objects are Object, arrays []any, numbers json.Number, with string/bool/nil
// scalars. It retains the parser's documented finite provider-admission limits.
func DecodeJSONValue(source []byte) (any, error) {
    return decodeRecord(source)
}
~~~

This is an exported function inside the existing internal package, not a public SDK or protocol. No options, callbacks, streaming API, reader ownership, normalizer, arbitrary depth knob or second decoder. Keep decodeRecord and its callers as they are; despite its name, it already accepts a generic root value. Do not move the parser or rename the generation model merely to improve its placement. A later broad refactor is unnecessary for B1.

The lead assigns this tiny generation export/test prerequisite to the generation owner at a named immutable handoff. The subsequent exclusive core/B1 adapter owner consumes it directly from raw successful child stdout. No application source is changed now, and an added export must not be slipped into the frozen B1a review unit. Review this addition and its actual consumer at their committed heads; unchanged parser behavior does not establish that the consumer uses it at the right time.

The existing [writer/build brief](go-generation-writer-design.md), accepted [malformed rollback disposition](go-build-output-type-disposition.md) and lead-recorded UI seam remain in force.

## Source inspected

Generation baseline: reviewed/resolved e813d3d445cb47d00ca90757ce4991374b056216. Current registered core HEAD observed and then read as the immutable object 707c56352d6ca5207d91bc4e200f5987a5b2a7e9. No member working files were inspected.

| Source | Finding |
| --- | --- |
| e813d3d internal/generation/build.go | Object/Member and Lookup preserve ordered members. recordToken owns the finite string admission adaptation over encoding/json; decodeValue walks nested objects/arrays; decodeRecord applies UseNumber and complete-value EOF checking. Only subsequent LoadBuild imposes Object root, flakes mode, fields, time and kernel/path access. |
| e813d3d internal/generation/build_test.go136–190,251–357 | Existing nested-order/duplicate/exact-number cases; finite json2.21.2 surrogate/depth cases and byte expectations. The depth fixtures are embedded in a nonempty generation object, which contributes one level. |
| e813d3d lib/confctl/nix.rb324–391 | build_plan caches nix_eval_json. Evaluation parses successful stdout with plain JSON.parse(out). nix_build_json parses successful build stdout after the child/progress completion; build_attributes ignores that returned value before evaluating authoritative build outputs. |
| e813d3d nix/flake/mk-confctl-outputs.nix272–307,474–500 | Fixed buildPlan, inputs, inputsInfo and build outputs are object-valued maps. Their values and nested metadata are not generation records. autoRollback is the declared helper output, not a schema adapter's invented target. |
| 707c563 internal/core/json.go | decodeJSONNumbers uses UseNumber and complete-value checking, but map targets lose member order at every decoded object. Converting those maps later cannot recover it. |
| 707c563 internal/core/engine.go168–178 | evaluator.eval decodes into any with json.Unmarshal, producing ordinary maps and float64 numbers. It is not the B1b decoding path. Engine.nix returns raw successful stdout; the future B1 adapter still owns its required apply/arguments/progress integration. |

Exact key identities: e813d3d generation/build.go8,028B SHA256 689bec7abf2d65079e8f04c04ab9b91848bb31a3133ff191985a095e85d2c3eb; lib/confctl/nix.rb17,067B SHA256 77463f01726f0cfc4606defce1c7924d277643eef7cc754bc2112b4310d870c0; 707c563 core/json.go568B SHA256 7e60d69387988cf6bfdc671750aff36e3cc1d7a64ea224b56822d1c0ae1d00ea; core/engine.go6,504B SHA256 244026dd601f6f26b80a7617a63300644bea0ca0b59f4529f91139ed11b9cf7b.

The core JSON helper is unchanged between these two commits. Their generation/build.go difference is the package overview, not parser semantics. The [R1 review](go-generation-r1-review.md) records finite selected Ruby3.4.9/json2.21.2 admission observations and their limits. Gemfile.lock at e813d3d pins json2.21.2; the retained original adapter explicitly verifies JSON::VERSION. This is reuse of accepted source/observations, not a new provider execution or global conformance claim.

## Generic decoded-value contract

- A JSON object becomes generation.Object, an ordered slice of Member. Array elements remain ordered []any; empty object and empty array remain distinct non-nil empty containers. JSON null is nil with a nil error, not a parse failure.
- Duplicate decoded keys replace the value at the first occurrence's position. For example, object keys z,a,z become z,a with the final z value. Replacement replaces the whole value; it does not merge nested objects. Escaped and literal spellings that decode to the same key use that same equality. Every encountered value is parsed before replacement, so an invalid overwritten value still fails admission.
- Every number is json.Number containing its original JSON token, recursively. Preserve integer digits, fractional digits, exponent spelling and negative zero; do not call Float64/Int64, stringify through fmt or marshal via a map to repair lost data. This model's lexical precision is deliberate. It is not equality to every Ruby Float conversion, arithmetic result or JSON regeneration, and does not establish Nix numeric range/ABI behavior.
- String decoding uses the existing encoding/json token owner with its finite R1 adaptation: valid high/low surrogate pairs decode; incomplete high surrogates or high plus non-low fail; standalone low-surrogate escapes retain their three raw bytes as the selected Ruby provider does. An escaped literal backslash is not treated as a Unicode escape. The same rules apply to keys.
- Do not add a blanket valid-UTF8 or NUL check. The existing parser admits escaped NUL; standalone low escapes can produce Go strings that are not valid UTF-8. Invalid raw UTF-8 otherwise remains delegated to encoding/json behavior, including replacement rather than a new rejection. The export does not certify arbitrary malformed encoding equivalence with Ruby. Consumers retain their own later restrictions at the actual use point; the Nix-literal encoder's separate NUL/UTF8 policy is not a JSON parser policy.
- The inherited maximum counts nonempty arrays/objects along the current recursive path; an empty container does not add a level. At the generic root, 100 nested nonempty containers are admitted and 101 fail. Do not import the existing record-fixture wrapper's extra level into this function or use the writer's different every-container nesting rule.
- Leading/trailing JSON whitespace is allowed. Empty/whitespace-only input, malformed syntax, incomplete structures, a second value or trailing non-whitespace content fails. encoding/json remains the syntax/number-token owner. Return nil,error on failure; no partial object is usable. Preserve underlying parser errors; no RecordError/path wrapper belongs in this generic function.

The export does not validate mode/date/toplevel/rollback/inputs fields, reject unknown members, read kernel links or resolve a configuration path. Calling LoadBuild, constructing a fake record around JSON, or reusing a persistence encoder to cross this boundary would change both admission and access timing.

## Actual adapter use and timing

Consume raw stdout once with DecodeJSONValue. Do not first use evaluator.eval, decodeJSONNumbers into maps, a sorted marshal roundtrip, demod, Ruby-facing display formatting or the Nix serializer. Leave those existing core helpers and their unrelated consumers unchanged. B1 owns an ordered invocation-local plan/value cache; it must not reuse an unordered settings/inventory cache as its buildPlan.

| Adapter role | Required behavior |
| --- | --- |
| BuildPlan | Run the ordinary owned plan evaluation at the existing first demand; parse its complete successful stdout with DecodeJSONValue. Feed the existing ordered plan callback/cache. If that callback requires Object, assert only that root type when adapting to it; do not recursively validate host rows, keys, input paths or metadata. Keep failed evaluations/decodes out of a successful plan cache. |
| Eval | After the exact requested child succeeds, parse once and return the generic value without coercion. Keep Object all the way through selected row/metadata access and B1a inputs_info. Object admission needed by a typed callback is an interface requirement, never permission to validate unrelated members. Nil/false per-host fallback remains at the original B1b use point. |
| DecodeBuild | Parse the complete successful build stdout, then discard the decoded value. Equivalent adapter body is '_, err := generation.DecodeJSONValue(stdout); return err' for an error-only callback. Do not require an array, objects, outputs or paths: Ruby's build_attributes ignores this value. JSON null, false, a number, string, object or array are all syntactically admissible roots here. The later batched build-output eval remains authoritative. |

**Typed-plan admission limit:** an Object-valued BuildPlan callback necessarily refuses a non-object root at its adapter boundary. That is a narrow fixed-provider interface contract, not a JSON syntax rule or proof of all malformed Ruby behavior. The actual producer always builds an attrset, including an empty object. Ruby can defer a non-object plan failure until fetch, and with zero selected hosts can avoid that access entirely. Do not call an earlier typed refusal equivalent in those unsupported cases, synthesize an empty object or mutate current B1b to hide the difference. Recommendation for the later handoff is to retain its typed root contract and record this explicit limit; broader malformed-root emulation is not selected. The generic export itself remains root-agnostic and can be implemented/reviewed independently.

This distinction is separate from record field validation: a successfully decoded Object is not a valid generation or a prevalidated whole plan. Nested missing/nil/false/wrong-type fields still reach their source-prescribed consumption point. In particular, the accepted malformed autoRollback rule retains reuse before type inspection and pending metadata/constructor before new-target admission. Unknown or unused fields must not cause an eager semantic failure merely because the adapter could inspect them.

Parse whole JSON before using any of its fields, as JSON.parse does. A syntax/surrogate/depth error anywhere in a successful outputs document therefore fails before its first host is processed. A well-formed but semantically wrong later host value fails only when that host is reached, retaining earlier current/save effects. These are different timings and need separate tests.

Build stdout parsing occurs after the selected child attempt succeeds and its success-tail progress flush, before authoritative output Eval, list/reuse or save. Child exit/spawn/wait/cancellation errors win over JSON parsing of that child's stdout. JSON parse/admission errors must not trigger either Nix compatibility retry: those source retries catch command-exit errors, not JSON errors. Preserve the accepted per-attempt progress-parser/line-buffer lifetime and group UI callbacks; exporting a decoder changes none of those contracts.

The later core adapter still has to supply exact CWD/env/argv/apply expressions, raw stream logging, normal versus failed child status and admission order. The current raw-stdout helper is not by itself a completed B1 integration. C-before-public-B1 ordering, package/real-Nix verification and normal product readiness remain separate.

## Finite future regressions and handoff

1. Add a small external-consumer test file in internal/generation (package generation_test) that calls the export: all seven root categories including null; nested ordered objects/arrays; a duplicate key staying at first position with its final value; escaped-key collision; exact large integer/fraction/exponent/-0 tokens. Assert explicit model values/order rather than serializing both sides through maps.
2. Test complete-input rejection and the finite inherited string/depth boundary at the generic root. Keep record-wrapper tests unchanged and distinguish their extra level. Include an invalid first duplicate value followed by a valid replacement, escaped NUL, paired/high/standalone-low escapes and a literal escaped backslash. Do not launch an arbitrary upstream engine conformance suite.
3. Future core callback tests use literal successful/failed child results, not a real evaluator: success build stdout of each generic root proceeds to output Eval; malformed or trailing stdout stops before Eval; nonzero child with malformed stdout returns the child error without decode/retry due to JSON. Record event order around progress flush and the authoritative eval.
4. Feed ordered plan and nested inputsInfo literals through the actual core adapter into B1b and a disposable B1a save. Assert nested member order, duplicate replacement and number tokens reach the existing record writer unchanged. Distinguish a parser-success claim from later save/provider byte equality. Keep output-row errors and the accepted malformed-rollback effect tests at their original points.
5. For typed-plan admission, test ordinary/empty object and clear non-object-root refusal. Explicitly label the unsupported zero-host Ruby timing distinction. Verify no recursive prevalidation of a later malformed host or unused metadata.
6. Quick implementation checks are focused generation and affected adapter/build Go tests/vet/format in declared tools. Commit the export and exact consuming adapter, then independent affected review before longer original-adapter or Nix/package checks. Current B1b commit/review requires none of this source to be edited now. Retain all historical Expected, fixtures, normalizers and frozen source bytes.

No new disk schema, protocol, SDK, helper target or fleet migration is introduced. Previously saved records keep the same reader/writer ownership. A decode failure creates no record itself and does not undo effects from earlier commands/groups. Recovery stays with the failed invocation and original source contract; no retry, repair or cleanup is added by this export.

Session current/native0 and both absent DEV_SESSION values matched the thread-bound tracking CWD; live same-session root/member remained ready Astra/xhigh/design/workspace_write. Full previously read guidance matched unchanged bytes. The sole insertion is this document; all 29 preexisting guidance/held/current-design guards matched before authoring, with state/plan excluded as parent-mutable. No application/probe/runtime/review/lifecycle or handle79393 operation occurred. Source proof is not operation authorization.

Stable portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
