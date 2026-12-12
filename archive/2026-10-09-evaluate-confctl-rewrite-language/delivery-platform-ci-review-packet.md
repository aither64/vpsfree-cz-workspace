# Final independent native ARM CI unit review

Request final committed-unit review, all four lanes (General,
Architecture/repetition, Scope/proportionality, Risk/compatibility). High risk:
native platform/cgo selection affects accepted package/login/tooling behavior.
Reviewer2 retained Astra/xhigh/read_only; coherent follow-up to its hooks/normal
tooling review, no override or fallback. Perform the review directly, no nested
reviewers. Read mandatory-change-review SKILL and all four full references,
applicable workspace/repository guidance and the architect's native ARM brief.
Verify current/session/native/live retained identity/settings before access and
again before final report; no runtime/test/build/provider/ref/tracking mutations.

## Exact committed boundary

Repository confctl, canonical bare repos/confctl.git. Worktree
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-platform-ci`;
branch `2026-10-09-evaluate-confctl-rewrite-language-platform-ci`.
Base 1aef3f54768f59637bfc2e79369906f762905ea2 ->
head d0a906a8713ee2e3bf72ad4ee88eeb98b2fea936;
tree fdf936e6a20c07f7f5cbd4579e869d8631f6b785, clean.
Two paths: .github/workflows/go.yml, docs/development-hooks.md.
One logical commit: ci: check normal packages on native ARM Linux.
Full-index/binary diff6275B SHA256
f145e5c2318eeb48588c6e4574cbb3f9f2ebb4d4735ddb4324187f9420c11a0b,
`root-final-unit.diff` in the packet directory below.

## Outcome and bounded contract

Existing tooling job becomes fail-fast:false two-row native matrix:
ubuntu-latest/x86_64-linux/amd64 and ubuntu-24.04-arm/aarch64-linux/arm64.
Verify runner/checked-out commit/native Nix system/Go architecture/CGO1 and
selected build_login_linux_cgo.go. Normal package drvAttrs.CGO_ENABLED must be1;
no product package change. Explicit per-system shells/packages/checks, existing
normal CLI/docs/dev-tools checks and disposable installed hook tests retained.
Build four existing tests/delivery/packages.nix helper fixture outputs only,
retain JSON derivation/output records, never execute helper outputs. Keep
normal Ruby-free closure assertion scoped to normal CLI/docs/tools; helper
fixture Ruby bindings are intentional. Installer KVM disabled; VM/testSystems
matrix unchanged. Guide describes these scopes and independent platform passes.

No GOOS/GOARCH simulation, cross compilation/binfmt/alternate host/remote-builder
fallback, workflow API, helper factory or product option. No workflow dispatch,
feature publication, native ARM job, VM or helper operation has occurred in this
unit. Failed local max-jobs0 aarch64 attempt19.0145s remains failed. Future hosted
ARM status cannot be inferred from syntax/source inspection or x86 success.

## Owners, consumers and evidence

Architect brief: delivery-reset-design.md section Native ARM package acceptance.
Session plan.md/state.md and delivery-checklist.md retain whole rewrite scope.
Normal flake packages/checks/devShells are the workflow's actual consumers;
inspect existing helper owner tests/delivery/packages.nix and nix/package.nix,
core build_login cgo source, docs and declared pinned nixpkgs owner. Existing
installed tier uses real disposable Git/hooks, no production hook installation.
Read exact official action/platform observations in
/tmp/2026-10-09-evaluate-confctl-rewrite-language-tooling-delivery/arm-ci-preparation-v1.
Current checkout@v7.0.1 and install-nix-action@v31.11.2 retained after official
latest-compatible release/tag/hosted-runner inspection. No dependency/input/lock
update in this unit. Product behavior/state/protocol formats unchanged.

Release/evidence packet:
/tmp/2026-10-09-evaluate-confctl-rewrite-language-platform-ci-v1/
ready.json binds127 settled artifacts; lead independently matched all127 plus
workflow/guide hashes. Author quicks: YAML/Psych parse, six outer Bash scripts
plus nested Go script syntax, helper Nix expression parse, static matrix/attrs/
fixture/closure/cgo/scope assertions and unit/staged/range whitespace all0.
Root exact x86 .confctl.drvAttrs.CGO_ENABLED --apply builtins.toString eval0/
1.276s outputs1 (not build/platform acceptance). Root final whitespace/sign/
commit0, ordinary hooks required. Root owns direct user-facing prose pass.
First author freeze guard1 retained: root's concurrent declared prose invalidated
its one-unstaged-path assertion before staging; corrected declared-path freeze0.
No source/test failure relabelled. No Go suite/build/CI/helper runtime by author.

## History, streams, migrations and residual gates

Assigned sole-parent unit is one coherent workflow+explanation commit, no fixup
or obsolete intermediate ancestor in this range. No repeated pin/channel/input/
lock/generated update stream. NO MIGRATIONS or new persisted-state formats;
no migration merge/release/deployment/external-use lineage. SDK719 remains
separate exact externally consumed object; root has local retention ref and
must publish it before/atomically with eventual public history replacement.

Final whole-MAIN history consolidation and branch review remain separate. Other
active units (prompt cancellation and expanded installed fixtures) are isolated
and outside this exact target. Unit review does not certify whole-product/all29
operational readiness or authorize merge/deploy/cutover/session closure.
Report findings with commit/path/line, severity and lane; give distinct lane and
history/stream/migration conclusions and evidence limits. Lead owns disposition.
