# Stage 2 A2 independent final review

Reviewer0 delivered the final report for clean committed head
`da895837948ea253559e9d1985e298223d536473`, parent
`44740724fa6f0d49f0dd71b623d1a76bd4d7b87c`, base
`cc40679d267165aecfa569128438bb55fe910268`.
This record preserves its findings and conclusions; the full delivery is in the
same-session conversation. Reviewer performed read-only source and artifact
inspection, without tests, Nix, builds or runtime execution.

## Finding F-A2-I1 — Important — general / risk and compatibility

`internal/core/cli.go:17,28`: global parse errors emit help before the new
authority gate. With CONFCTL_EXTENSION_REGISTRY=/unused.json and ROOT absent,
argv `["--bad"]` produces builtin help and exit64 before LoadRegistry. Stale,
mismatched and explicitly empty bindings also bypass validation on this branch.
The accepted brief and both SDK/experimental READMEs require registry exit1
before help; valid version-only requests are the retained exception.
Existing rejection tests use --help and miss global errors.

Requested correction: defer emitting global errors/help until LoadRegistry
succeeds, preserving the accepted valid version-only fast path. Cover unknown
global options and missing global values with invalid authority. No extension
execution or state mutation was observed or inferred from this defect.

Lead disposition: fix, not an additional compatibility exception. This is a
narrow direct step-9 correction to the reviewed ordering, with actual Main
regressions and focused verification. No new authority or design is authorized.
Package/reference integration is held until closure. No unaffected reviewer
rerun is required unless the correction expands the accepted boundary.

## Other lane conclusions

No Blocking findings; no additional findings in the other assigned lanes.
General declaration/default/protocol/arity validation and help without executable
presence are coherent. Tests use actual Main and SDK children, including failure
logs. Public DTO ownership is extension/registry.go; core privately compiles and
loads into CLI's copied registry. DefaultPresent and invocationOptions provide
one command/hook projection; no second default map or authority exists.
The 18-path change stays within A2, with no B/C or production/package/tool policy
change. Finite source validation rejects symlink components and checks actual
hashes; identical explicit clones and unrelated edits remain allowed. Concurrent
editing and sandboxing are outside the contract. RawMessage/big.Int/json.Number
and SDK UseNumber/EOF preserve presence and precision. Known runtime-kernels
payload/log behavior remains exact. Supervisor/services/Invoke bodies are
byte-identical to parent; wire1.0 and production state/defaults remain unchanged.
Unbound schema1 predecessors are intentionally rejected within the unreleased
experimental contract. Site remains bundled until C.

## Evidence and identity

Reviewer reverified exact bound current and absent environment pair, live roster17
reviewer0 ready/read_only, gpt-6.1-sol/xhigh, thread
01a12199-a802-7142-b4ea-972500f82470. No overrides, delegation or writes.
All 18 committed hashes match freeze
529471968f6b67ff48b6d3c406f8c4ac190afbaa304e2441734e010b150a2d64.
Both 355-path source maps match the tree; all 43 quick artifacts and two hook
artifacts match. Raw evidence supports Go/module/harness/race/vet, 66 RSpec
examples and clean RuboCop. Both saved diffs match actual Git output. Reference,
normalizer and production Ruby paths remain unchanged. No overall duration or
empty-stderr claim is made.

## Complete history and migrations

Reviewed chronological series from the stated base:

1. a57a9bd37827842e21c3e34693449d6eb57b8557 — catalogue
2. c2cc543a153fb524c2961a0df9f14acee0c5e2e1 — characterization
3. 25ddde9bbd238f2cbcf355b677dfe7725664a160 — bounded prototype
4. f11172130d246f47b88d2cdc013e729a8547a10d — isolated fixtures
5. a3198567b705e74cf72805440c4163f8768fecd9 — authoritative parser/help
6. 44740724fa6f0d49f0dd71b623d1a76bd4d7b87c — root promotion
7. da895837948ea253559e9d1985e298223d536473 — bound extensions

Reviewer explicitly accepts these independently reviewable functional boundaries.
Earlier narrow fixes are consolidated; no obsolete duplicate tree, dual loader,
fixup stream or repeated pin update remains. No migrations: empty lineage, no
merged/released/deployed/externally consumed version or conversion obligation.
Earlier F-I1/parser/numeric/service/storage closures remain applicable.

## Remaining gates

Close F-A2-I1 with focused checks, then realize new packages and run all 41
unchanged-reference comparisons with the current candidate preparation harness.
A1 acceptance does not validate A2. B native hooks, C public SDK/site adoption,
wider real-tool contracts and later rewrite stages remain separate. The selected
41 cases do not prove all 29 runtime/deployment paths or replacement readiness.
No benchmark, image, deployment, release, merge or session closure is authorized.

## Lead step-9 closure

The requested ordering fix is consolidated into A2 head
`da3dfea56bbe6e6306ae9d7a71659040ccda8da3`. Only cli.go and its owning tests
changed from the reviewed snapshot. Focused actual Main tests passed in 2.505
seconds; source maps were unchanged and match the committed tree. Format and
whitespace checks and all active commit hooks passed. Invalid authority wins
over global errors with exit1/empty stdout. Valid or absent authority retains
original parse diagnostics/help; the version exception requires successful
global parsing. No new boundary was introduced, so step 9 needs no reviewer
rerun. [Raw evidence closure](evidence/stage2-a2-i1-closure.json).
Package/reference/CI gates remain pending. The amended seventh commit replaces
the reviewed preliminary hash in the current series; the other six are exact.
