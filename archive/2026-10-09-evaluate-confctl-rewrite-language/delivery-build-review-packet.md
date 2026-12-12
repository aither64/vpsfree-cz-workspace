# Final committed build adapter unit review

Review repository `repos/confctl.git`, worktree
`worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-build-delivery`.
Base/sole parent: `5e3b34ab2ac52c11cdb3dd4e8d972005cd617ed5`.
Head: `576ed57732139be2fc7ee7b9e585831789c8a916`.
Complete unit series: one commit, `build: compose ordered Nix builds and generation persistence`.
26 paths, 4851 additions / 3 deletions. Worktree/index clean after normal commit.

Read current workspace/repository instructions, this skill and all four lane
references: `/home/aither/.codex/skills/mandatory-change-review/SKILL.md`.
Perform General, Architecture/repetition, Scope/proportionality and
Risk/compatibility directly, no nested reviewer. Overall risk High: persisted
state/GC root creation, process ownership, public operational composition.
Use retained settings and read-only access. Read actual immutable objects, the
full series/diff and relevant consumers; do not treat this packet as conclusions.

## Requested behavior and boundaries

User approved stable CLI syntax/actions, confirmations, known exits, machine
output/state and helper interoperability; human presentation may differ and
internals should be idiomatic Go. Active design is delivery-reset-design.md M2,
plus current production-login prefix. Old exact environment/Bash/header/source
provenance prerequisites do not apply. No new production environment scrubber,
terminal framework or second process runner is requested. Source tests are local
acceptance, not installed/production/full-product certification.

This unit imports missing Writer/current/reuse owners from e813d3d and private
build Plan/Run/Progress from 822b483, keeping current ordered JSON/NixLiteral,
readers and checked log/capture owners. New core Build/buildSelected adapters
compose ordered Nix settings/plan/keys, per-attempt progress, bounded Nix fallback,
ordered post-build metadata, Save/reuse/current and partial effects. Lazy root
resolution uses current namespace identity; production Linux+cgo getlogin falls
back to C USER only on null, copying/freeing immediately and preserving nil/empty.
A non-cgo build refuses only when production login is reached.

The narrow process.go change adds tagged serialized stream callbacks and optional
command-local env to the same capture body. New checked `Engine.processStreams`
binds Root/Context/Log/logOwner and is consumed by build, and forthcoming GC/deploy;
`processWithStreamsEnv` takes explicit env (nil inherits). Existing merged route
delegates through the same implementation. `generationRootDir` is the one shared
lazy resolver. Inspect complete result/error/cancellation/log ownership and fresh
retry parser behavior, not only successful source examples.

Actual consumers: current generation reader/Writer on-disk format, existing
Process/Result/log owner; forthcoming retained generation-GC and deployment
adapters consume processStreams/generationRootDir/buildSelected. Public shared
CLI/registry/full status are intentionally absent and remain imp3-owned. Package
cgo/shell wiring remains imp5-owned. No availability claim is made by this unit.

## History, compatibility and documentation inventory

One coherent capability commit combines missing private build/writer dependencies
with their only current core adapter and narrow stream prerequisite. No obsolete
intermediate adapter/fixup or repeated dependency/channel/pin/lock/generated update
stream is intentionally included. No migrations, schema conversions or helper
protocol changes. There is no new migration merge/release/deploy/external-use
lineage; temporary test state is disposable. Verify these claims independently
for this complete unit, not the inherited full branch.

Supported old/new generation file/root/current semantics and partial save effects
must remain compatible; reverting software cannot remove completed state/root
writes. No host GC/activation, production login demand, real evaluator build,
network/fleet/deployment or default merge was performed. Later shared public
routing and package acceptance remain separate. The design/API/invariant comments
own this private adapter explanation; no user-facing availability prose changes
were useful before public dispatch. Review relevant existing generation/build
contract docs and Ruby consumers where needed.

## Quick evidence and ordinary commit

Author handoff and actual argv/CWD/status/separate streams:
`/tmp/confctl-build-delivery-implementer1/handoff-staged.md` and neighboring files.
Its staged/base status is historical; final root commit/status receipts supersede it.
Declared delivery-tools.env supplies Go1.26.5/gcc/nixfmt, GOTOOLCHAIN=local,
no final CGO workaround. Full internal/generation and internal/build pass
(package .323s/.154s). Final `go test ./internal/core -run ^TestBuild -count=1
-timeout=45s` passes (.261s; wrapper7.699s), owning vet passes (1.503s).
Recorded retained test-connection/SSH selection passes3.143s and checked
capture/log/inherited-Git selection passes .068s. Meaningful tests include actual
fake Nix/two-host Save/reuse, late root/current residue, ordered metadata, option
nil/empty, retry-tail isolation, actual tagged fake child, callback/log failure,
command-local env with unchanged parent, cancellation and scripted lazy login.
Owning gofmt/whitespace pass. Root normal sign+commit receipt62ca16/native0,
all precommit/commit-msg hooks pass without warnings; exact raw root-normal-*
and root-final-* files are in the author tmp directory.

Preserve earlier authored fixture/tool/hook failures as failures. No long/race,
installed package, aarch64, real Nix/state interoperability or public Build/Status
Main dispatch check is established. Report findings by severity with source/line
references, distinct lane/history/migration/stream conclusions and residual scope.
Lead owns dispositions; this is a final UNIT review, not whole-rewrite readiness.
