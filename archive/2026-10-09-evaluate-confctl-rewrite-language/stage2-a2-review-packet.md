# Stage 2 A2 final review packet

Requested outcome: general static executable extension declarations in one CLI
registry, finite explicit live-root/source binding before effects, and exact
option presence/integer transport through the existing SDK. User accepted the
Go rewrite plan and directed implementation. This is the completed A2 slice;
production Ruby defaults remain selected.

Session `2026-10-09-evaluate-confctl-rewrite-language`; workspace `/home/aither/workspace/ai/vpsfree.cz`.
Repository/worktree `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl`. Base `cc40679d267165aecfa569128438bb55fe910268`; affected parent `44740724fa6f0d49f0dd71b623d1a76bd4d7b87c`;
completed clean head `da895837948ea253559e9d1985e298223d536473`. See [state](state.md),
[accepted Stage 2 brief](stage2-design.md), [rewrite plan](go-rewrite-plan.md),
[quick evidence](evidence/stage2-a2-quick-checks.json),
[affected diff](stage2-a2-affected.diff) and [complete final diff](stage2-a2-full-branch.diff).
Source freeze `/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage2-a2-source-freeze-v1.json`,
SHA256 `529471968f6b67ff48b6d3c406f8c4ac190afbaa304e2441734e010b150a2d64`.
Lead matched all 18 frozen paths and verified exact changed scope and clean commit.

## Interfaces, ownership and consumers

`extension/registry.go` owns public declaration DTOs. Private
`internal/core/extension_registry.go` validates the paired registry/root authority,
finite regular non-symlink source bytes and general groups/options/arguments,
then compiles into the existing CLI metadata tree. Both absent means builtins
only; partial/empty/stale/foreign-root/bad-schema declarations refuse before
help/log/tool effects. Existing version-only fast path remains.

`cli.OptionSpec.DefaultPresent` owns declaration-default presence. One generic
projection includes a value exactly when parsed Present or DefaultPresent.
Integer defaults use strict decimal JSON tokens; CLI keeps accepted Ruby radix
syntax. Wire options use decimal json.Number; SDK Run uses UseNumber and EOF.
Origin hooks share the projection. Exact runtime-kernels four-field/log adapter
and process/service supervision remain; native configuration mutation/hooks
remain later B work.

Actual consumers are Main, hook-driver, the public SDK, current bundled site
handlers and the separate compatibility harness. The registry installed by the
existing opt-in package is an explicit non-operational test template with empty
bound_sources. Private candidate+Case.Extensions preparation after fixture and
script writes replaces only bindings for actual flake bytes outside the config
snapshot and passes paired env. No original-oracle preparation or loader bypass.
No current external adopter/release was found in retained consumer provenance;
configuration-owned SDK/site adoption is C. Schema1 is unreleased and rejects
unbound predecessors rather than adding a transitional decoder. Protocol stays1.0.

## Scope and verification

18 paths: public DTO; private compiler/loader and tests; hook-driver; CLI default
metadata; core adapters/tests; SDK decoder/tests; registry template; private
harness preparation/tests; SDK and experimental READMEs. No B/C, module/package/
wrapper/toolchain change, process/service policy, production CLI/default pin,
reference/normalizer rewrite, image/benchmark/deployment or default integration.
An inseparable A2 commit couples loader/compiler and typed transport with the
fixture preparation necessary for the stricter binding; tests/docs belong to
that contract. Lead directly applied required writing guidance to both settled
READMEs; lasting contracts are with their owning SDK/package, tracking here.

Fresh Luna/low quick operation passed: root module10.729s, vet0.697s,
CLI/core/SDK/site race52.165s; separate harness/module4.230s, vet0.511s,
harness race12.480s; RSpec66 examples/0 failures28.244s; RuboCop4.522s;
gofmt and whitespace checks. Actual per-stage raw streams/argv/status retained;
all tracked and new source hashes matched before/after/current commit.
No overall elapsed claim. Ruby warnings are retained; no empty-stderr claim.
Active precommit and commit-message hooks passed without bypass.
Package realization and all41 current-candidate comparisons remain pending
until final review disposition. Existing references remain byte-identical;
41 selected observations do not establish all29 runtime/deploy paths or full
replacement readiness. SDK actual-handler and Main/hook/harness tests exercise
presence, precision, invalid binding/default/schema/collision/arity and no effects.

## Review request and complete history

Overall risk HIGH: tightened public experimental schema, option transport and
executable source/root boundary. Assign all four lanes: general, architecture/
repetition, scope/proportionality, risk/compatibility. Retained independent
reviewer0 Sol/xhigh/read_only performs directly without overrides/nested agents.
Read mandatory-change-review skill and all four references. Report concrete
findings and residual gates; inspect the full series and final diff and give
explicit history and migration conclusions. No application/tracking writes,
tests/Nix/build/integration/cleanup/lifecycle actions in this review.

Complete chronological series:

```text
a57a9bd37827842e21c3e34693449d6eb57b8557 docs: catalogue confctl compatibility contracts
c2cc543a153fb524c2961a0df9f14acee0c5e2e1 tests: characterize installed confctl executables
25ddde9bbd238f2cbcf355b677dfe7725664a160 experiments: add a bounded Go confctl prototype
f11172130d246f47b88d2cdc013e729a8547a10d Add isolated real-tool measurement fixtures
a3198567b705e74cf72805440c4163f8768fecd9 cli: use one registry for experimental parsing and help
44740724fa6f0d49f0dd71b623d1a76bd4d7b87c go: promote the experimental module to the repository root
da895837948ea253559e9d1985e298223d536473 go: bind and compile executable extension declarations
```

Catalogue, characterization, measured bounded prototype, isolated fixtures,
authoritative parser/help, mechanical root promotion and general bound extension
contract are distinct independently reversible deliverables. Earlier direct
storage/fixture/parser/numeric fixes were consolidated into their owning commits.
No current obsolete implementation tree, old-import shim, dual schema loader,
fixup stream or repeated dependency update is retained. Prior affected reviews
and F-I1/parser/numeric closures cover unchanged behavior; independently assess
that inventory against the actual final tree. No migrations. No migration
version was merged, released, deployed or externally adopted. New binding
records are unreleased configuration-owned declarations, not persisted-state
conversion. Production formats/rollback and default pins stay unchanged.

A2 requires no production rollout. Later C pins the reviewed public SDK and owns
configuration registry packaging. Operational binding checks are stale-source
detection, not a sandbox or concurrent-editor lock. Full rewrite, site adoption,
real-tool acceptance and any integration/deployment remain separate gates.
