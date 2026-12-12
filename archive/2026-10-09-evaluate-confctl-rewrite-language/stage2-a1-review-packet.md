# Stage 2 A1 final review packet

Session: `2026-10-09-evaluate-confctl-rewrite-language`. Owning repository/worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl`.
Accepted [rewrite plan](go-rewrite-plan.md), [A1 brief](stage2-design.md),
[state](state.md). User requested proceeding with the Go rewrite after stopping
benchmarks. No default-branch integration, release or production cutover is authorized.

## Intended deliverable

Mechanical promotion of the experimental Go module to the repository root,
with public import `github.com/vpsfreecz/confctl/extension`. The 37 moved files
retain behavior; imports and the capability test README path change. Four other
paths update package source/registry inputs and current documentation. The
module go directive stays 1.23; no dependency or tool pin changes. The separately
named prototype, hook driver and bundled temporary site executable remain.
SDK protocol 1.0, registry schema1, services, handlers and production Ruby defaults
are unchanged. Source authority remains one tree; no old import shim is retained.

Current project explanations: README.md, extension/README.md,
experiments/confctl-go/README.md and docs/compatibility/fixtures.md.
Lead applied the user-facing writing procedure to the settled mechanical prose;
current tracking SDK link follows its new owner. Historical receipts stay pinned.

## Commits and migration provenance

Base `cc40679d267165aecfa569128438bb55fe910268`; affected parent `a3198567b705e74cf72805440c4163f8768fecd9`; final head `44740724fa6f0d49f0dd71b623d1a76bd4d7b87c`.
Complete chronological series:

```
a57a9bd37827842e21c3e34693449d6eb57b8557 docs: catalogue confctl compatibility contracts
c2cc543a153fb524c2961a0df9f14acee0c5e2e1 tests: characterize installed confctl executables
25ddde9bbd238f2cbcf355b677dfe7725664a160 experiments: add a bounded Go confctl prototype
f11172130d246f47b88d2cdc013e729a8547a10d Add isolated real-tool measurement fixtures
a3198567b705e74cf72805440c4163f8768fecd9 cli: use one registry for experimental parsing and help
44740724fa6f0d49f0dd71b623d1a76bd4d7b87c go: promote the experimental module to the repository root
```

[Complete diff](stage2-a1-full-branch.diff),
[affected diff](stage2-a1-affected.diff).
The first five commits are retained reviewed deliverables. Stage1 help/integer
fixes are consolidated in its owning fifth commit. A1 has a separate mechanical
commit because its path/package/public-module boundary can be reviewed and
reversed independently from A2 behavior. The earlier message-only provisional
A1 commit was replaced; its tested source is identical. No obsolete code tree,
transitional import decoder, dependency-update stream or schema migration is
intended. Require your independent whole-series and final-diff conclusions.
No migrations; no merged/released/deployed/external registry or SDK adopter was
identified. No conversion, release tag, downstream pin or rolling upgrade occurs
in A1. Ordinary Ruby commands and stored state remain selected in production.

## Consumers and scope

Discovered consumers: cmd entrypoints, core/site tests and bundled site handler;
public SDK README example; experiments/confctl-go package/fixture-package;
flake opt-in package/check; top README and compatibility catalogue; capability
table test. The fixture harness remains a separate module under tests/compat and
does not import the SDK. The real-tier image accepts literal binaries and has
unchanged executable/share paths, so no image/runtime work is part of A1.
Site ownership and a concrete reviewed post-promotion SDK pseudo-version belong
to A2/C; current site still intentionally resides in this module.

Non-goals: general extension declarations/root binding, numeric SDK transport,
configuration commands, site migration, production package/default switch,
benchmarks/images/deployment or broader command implementation. A2 DefaultPresent
and precision brief is prepared only; A1 must not introduce those changes.
All 41 fixtures, immutable observations/provenance/normalizers and original Ruby
sources remain unchanged. No new tests duplicate the mechanical move.

## Verification and independent assignment

[Quick check receipt](evidence/stage2-a1-quick-checks.json) records actual raw
streams, argv/status and unchanged before/after source maps. Module tests passed
10.078s; vet 0.677s; CLI/core/SDK/site race 36.286s; separate harness tests 4.014s
and vet 0.540s; RSpec 66 examples/0 failures (capture26.882s); RuboCop 3.974s;
declared nixfmt and whitespace passed. No aggregate/outer-stream timing is
certified. Both active pre-commit and commit-message hooks passed at final head.
Author freeze `/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage2-a1-source-freeze-v2.json`,
SHA256 `3bb4040858d74a472af9f907911158361772bb81e263a174bb269f784b288e68`.
Lead independently verified all moves and only approved Go substitutions;
committed source must match that freeze. Package realization and candidate41
comparison are deliberately pending this review; prior package does not certify
new package source topology. No runtime or replacement-ready conclusion follows.

Overall risk: high at public import/package boundary, although experimental and
behavior-preserving. Assign general, architecture/repetition, scope/proportionality
and risk/compatibility to retained independent reviewer0, saved Sol/xhigh/read_only
thread `01a12199-a802-7142-b4ea-972500f82470`, no overrides/fallback.
Read mandatory-change-review skill and all four lane references, applicable
workspace/repository procedures and this packet. Inspect directly without nested
reviewers, tests, Nix/builds or writes. Preserve prior unaffected review and
F-I1/parser closure. Report findings with severity/file/commit, residual gates,
explicit history/migration conclusions and verified session/settings to lead.
