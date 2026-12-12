# Committed verification fixture corrections

Two separate one-file units from the same exact MAIN8dff03fc baseline. Keep
separate commits: they fix independent verification assumptions, with no product
behavior change. Review each assigned unit directly under mandatory-change-review
and all four full lane references: General, Architecture/repetition,
Scope/proportionality, Risk/compatibility. Conservative High classification for
validation of SSH host-effect payload/concurrency and Nix package acceptance.
Retain saved reviewer settings; no override/fallback/nested reviewer. Verify
session/current/environment/native/live identity before access and delivery.
Applicable workspace/local guidance, plan.md/state.md, design.md and source
owners remain authoritative. Read only; no studied test/runtime/Nix/build/hook/
provider/source/index/ref/tracking/evidence/lifecycle mutation.

## Reviewer0: SSH completion fixture

Isolated confctl-race-verification, branch
2026-10-09-evaluate-confctl-rewrite-language-race-verification.
Base/sole parent8dff03fc5dea6bc1949c7b5de8abc8f38f191a77 ->
f47d0076f6270df58e5c5cabe6548c8f636b673d;
treeb69adf6088646294a19dad6e0cdfa6081141d17c, clean.
Only internal/core/ssh_test.go. Full binary/index diff3135B SHA256
390c9e5a73293e8f789f5e8c9a6fc5f5facf88ab88b861f66be5b858c878bdf9.
Read packet /tmp/confctl-ssh-race-fixture-implementer3-20261015-nlo1diif/
(handoff.md, readiness.json, before/after, staged.patch/inverse, root-final.json,
root-final-unit.diff and actual raw native receipts).

Root full Go suite passed82.624s/vet6.929s at baseline. Full race failed631.567s
in both TestSSHParallelCompletionAndAggregateGroups subcases: fixed beta-first
expectation disagreed with actual process completion. No data-race diagnostic.
The focused before run reproduced both assertion failures (23.056s outer,
package2.206s), retained alongside the original full failure. Child delays do
not guarantee parent Wait order, including race-runtime exit cleanup.

Correction removes only those delays and consumes every exact expected output
block once in any actual completion order. Inspect that concurrency still has
four actual child processes/Barrier4, exact per-status/payload distinctions,
sorted alpha,zeta group members, separate beta/status0, all four traces and
rejection of missing/duplicate/extra output. No production SSH/process/rendering,
order policy, GORACE setting or parser/normalizer framework changed.
After ordinary0/package.102s/outer10.416s; focused race0/package3.246s/outer22.464s;
vet0/3.346s, empty gofmt/whitespace0. DeclaredGo1.26.5/defaultCGO1/local/offline;
source disk/index/after bytes SHA d62276e23906f956ee0a5c511abcdb8898141326113e23df53124fc34453b504
independently matched. Root sign0/.370s/commit0/1.839s with mandatory hooks.
Inline test rationale is sufficient; no product prose change is needed.

## Reviewer2: package-side policy evaluator state

Continue your hook/policy/tooling capability review. Isolated
confctl-policy-evaluation, branch
2026-10-09-evaluate-confctl-rewrite-language-policy-evaluation.
Base/sole parent8dff03fc5dea6bc1949c7b5de8abc8f38f191a77 ->
0ce3a732d6ec06efbf26dd969a03f321bae4bb7e;
tree76f2e6f1f2844060d08d71b57e09665abe946167, clean.
Only tests/hooks/config_test.go. Full binary/index diff976B SHA256
f5e137c35e6b07bde694690a0b4fbb9087c39d461e3088e7099b5c15c99343c6.
Read /tmp/2026-10-09-evaluate-confctl-rewrite-language-policy-evaluation-v1/
ready.json and all named raw receipts/streams, pre/post, source semantics
observation, root-final.json/root-final-unit.diff. Root independently matched
all66 settled artifact rows (mode/bytes/SHA), exact source/index/staged tree.

Published CIa32ff913 run38743995921 failed on BOTH native platforms in normal
package checkPhase, after source Go/native cgo checks succeeded. Actual failure:
TestNixPolicyMatchesFixedConfig Nix child tries /nix/var/nix/profiles, permission
denied inside build sandbox. Complete downloaded failed logs/status/job steps:
/tmp/confctl-native-ci-watch-v1/{final.stdout,failed-logs.stdout,watcher-result.json};
curated evidence/delivery-native-ci-result-v1.json. No failed-job retry selected.

Small correction gives only the actual nix-instantiate template child
NIX_STATE_DIR=t.TempDir() through cmd.Env. Actual expression, FixedConfig byte
equality, separate stdout/stderr, JSON diagnostics and native exit handling stay
unchanged. Parent/inherited state, profiles/home/store/global settings stay owned
by their existing consumers. No evaluator/check omission or package/prod/trust/
workflow/nativeCheckInputs change. Inspect actual Nix env semantics and cleanup.
Installed Nix2.34.8 manual documents the exact override. Before focused real Nix
under owned0500 inherited state reproduces profiles permission failure native1/
1.912s; existing diagnostics cases pass. Same inherited state after correction
actual template and all warning/nonzero7/badJSON cases pass native0/1.099s,
no skips. Inherited state remains0500/empty. Affected vet/format/whitespace0.
Go1.26.5/defaultCGO1/local/offline. Source3131B/mode0644/SHA256
284de5ef659fd7ddbad4bc24cfc94d2c8f698eafff3857ba94e1e567bf01f971.
Root sign0/.354s/commit0/2.011s with mandatory hooks. Inline explanation owns
rationale; no product documentation behavior change is appropriate.

## Scope, history, consumers and remaining gates

Actual consumers: SSH private/public core plus subprocess fixture helper and
normal package checkPhase / hook-policy Nix template. Inspect those interfaces,
not only changed lines. No SDK/config pin, public CLI/API/protocol, persisted
format, helper/module or deployment contract changes. Fixed Go130/143 mapping
and separately pending original Ruby/GLI observations unchanged. The new expanded
installed fixture8b66277a is independently accepted after step9 and imported at
MAINea012b3e; its three files do not overlap either unit.

Each assigned base-to-head range is one coherent test correction commit, no
fixup/obsolete implementation inside the unit. No repeated pin/channel/input/
lock/generated update stream. NO MIGRATIONS or merge/release/deployment/external
migration lineage. Verify independently with actual complete assigned raw commit
header/message and delta. Whole MAIN cleaned history review is still later;
these one-file reviews do not certify inherited history or reconstruction.

No broad race retry, successful actual normal package realization, hosted
package acceptance, expanded VM/state/site/signal result follows from focused
quicks. Reviewer findings/dispositions precede fresh-watched broader verification.
Report concrete findings, distinct lane/history/stream/migration conclusions,
exact source binding and remaining limits. Lead owns dispositions and selection.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
