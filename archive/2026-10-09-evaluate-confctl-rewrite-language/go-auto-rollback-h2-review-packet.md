# Auto-rollback H2 committed-unit review

Final review of the coherent helper unit before longer integration. This does
not review or approve the full rewrite or authorize activation.

Initiative `2026-10-09-evaluate-confctl-rewrite-language`, workspace
`/home/aither/workspace/ai/vpsfree.cz`; current plan/state and
[H2 design](go-completion-next-units-design.md) apply.

## Source, split and complete history

Confctl worktree `worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-carrier`,
branch `2026-10-09-evaluate-confctl-rewrite-language-carrier`.
H2 base/only parent `dbdaec58dc3d932a690b6cb39abc7a4908a98442`.
Head `cd096bbbd6415d962a3cc053adecb70415b01668`.
Tree `65c4a5f5c9e573f9777de28f51d92467305e640b`.
Complete H2 series: one commit, `auto-rollback: port activation handshake to Go`,
six paths,1195 additions/20 deletions. No unit migrations or dependency/pin/update
streams. Assess these conclusions independently.

Files: `cmd/auto-rollback/{main.go,main_test.go}`,
`nix/helpers/auto-rollback.nix`, the bounded autoRollbackFor expression in
`nix/flake/mk-confctl-outputs.nix`, `docs/auto-rollback.md` and README entry link.
One commit is intentional: the standalone command, flat executable-file package
and normal output binding are one usable replacement; its docs/tests explain
and exercise that same handshake. Root Go1.23 module/dependencies are unchanged.

Full current carrier branch from bbde13f contains old H1 dbdaec58 followed by H2.
Corrected H1 is separately retained at ce15a6c40952cee32f80dd23198bd456096af827.
Final assembly must use corrected H1 once plus the H2-only patch, without
retaining both H1 implementations. This is a bounded H2 review, not final
readiness of the current carrier branch. Both complete current branch and H2
histories are released; conclude any remaining whole-product consolidation
obligation explicitly. No migration release/deployment/external-use lineage
exists for H2; older generation helper closures remain deliberately supported.

## Behavior, consumers and accepted differences

Preserve public helper/output names and stored `auto_rollback` paths. The package
must produce a flat executable file for direct old/new client execution, using
actual caller buildGoModule without compiler/CGO/pin/vendorHash fallback.
Keep banner-before-parse, default60, source Integer syntax/arbitrary precision,
permutation/POSIXLY_CORRECT presence and termination, exact operands, literal
current-system readlink and switch path, direct inherited Start/one Wait.
Clock begins after activation; each poll sleeps0.5s before reading. Stripped
confirmation wins before strict wall expiry. Confirmed unlinks the file;
rollback leaves it. Errors retain their actual written state/partial effects.

Lead explicitly retained ignored normal nonzero/signaled child statuses;
start/wait-system errors remain distinct. Confirmation establishes connectivity,
not successful activation or system health. No command deadline, group relay,
transaction, automatic file cleanup, retry or rollback-on-error is added.
Tests inject private filesystem/clock/child seams and use fake executable
children/temp files; they never run the production entrypoint on host activation.

Accepted visible corrections: concise malformed option diagnostics replace
uncaught Ruby frames, while banner and failure status remain. Optional package
version queries (empty/opaque included) fail with version unknown and no Ruby
resolver, preserving H2's startup banner. Finite segmented/case-insensitive long
matching/exact precedence and omitted-empty Zsh names follow pinned source
rules; synthetic expectations are not new original observations.

Consumers to inspect: `lib/confctl/nix.rb` activation/confirmation,
`libexec/auto-rollback.rb`, generation helper fields/readers,
`nix/flake/mk-confctl-outputs.nix` and `tests/suite/auto_rollback.nix`.
Docs contain the lead's direct writing pass and precise handshake/partial-effect
recovery. Earlier verification-status prose was moved out of operator recovery
into handoff/state, without claiming those gates complete.

## Verification and evidence

Parent rebound all six disk/committed files, clean worktree/index, complete
45958-byte native H2 diff SHA256d7b7136a5cce10163814a61ab5129cf83a18275414450c9c23fae5217079a75b,
and delivery.json14360B SHA2567bcac7f9709db6d30999b673775df628b1e9d02847cc6dcd01fdfdebb14a6045.
Evidence root:
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-auto-rollback-h2-finalization-v1`.

Focused go test (package0.073s), vet, Go/Nix format, stdlib deps, package syntax
and pure injected package checks passed. `reused-quick-checks.json` binds the
actual earlier records and exact four tested code/package files plus root module;
only accepted docs/README prose changed afterward. Do not relabel pure recipe
inspection as realization. Twenty source nominations retain two distinct AR17
rows. Native signal coverage is not inferred from synthetic ExitError cases.

Normal pre-commit/commit-msg passed. TextWidth gave advisory >72-column warnings;
every commit line is<=80. There were no tracked unstaged differences, so the
Overcommit stash/reset branch was ineligible. Initial scoped restoration127
(Ruby missing from command PATH) is preserved as failure; selected source paths
had materialized, and guard proved H2/index intact. Exact idempotent restoration
under the reviewed declared Ruby/gem route then passed0. Structured prose patch
context refusal and older static proof launch limitation are retained, with
unavailable child status/raw evidence explicitly identified. No hook bypass or
repository-wide reset/stash/clean occurred.

Actual package/per-machine compiler/bootstrap/CGO/ABI/substitute support,
installed x86_64/aarch64, packaged old/new client directions, VM suite/original
comparisons and native signals remain unverified. No fleet/current-system/profile
mutation, activation or rollback was performed.

## Review assignment

High risk: activation/rollback/check-file state, old/new persisted helper paths
and partial failure. All four lanes apply: general, architecture/repetition,
scope/proportionality, risk/compatibility. Reviewer0 is occupied by unrelated R1;
select retained reviewer1, saved Astra/xhigh/read_only, with no override.
Read mandatory-change-review and every selected reference plus applicable
workspace/repository guidance. Verify exact native/current/live identity.
Review directly with no nested reviewers, source/index/tracking edits or studied
test/build/network/activation/VM operation. Report severity-ordered concrete
findings, distinct lane conclusions, history/update/migration conclusions and
residual gates. Session remains open; no readiness/cutover/merge approval follows.
