# Carrier-env H1 committed-unit review

Review the completed H1 unit under the mandatory-change-review skill. This is
the final review of this bounded deliverable before longer integration, not
the final readiness review of the complete Go rewrite.

Initiative: `2026-10-09-evaluate-confctl-rewrite-language`.
Workspace: `/home/aither/workspace/ai/vpsfree.cz`.
Plan/state: this directory's `plan.md`, `state.md`, `go-rewrite-plan.md`.
Design: `go-completion-design.md` H1 and the unchanged
`stage6-carrier-env-design.md` and
`stage6-carrier-presentation-disposition-design.md`.

## Source and history

Repository: confctl; canonical objects in `repos/confctl.git`.
Worktree: `worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-carrier`.
Branch: `2026-10-09-evaluate-confctl-rewrite-language-carrier`.
Base: `bbde13f86ff6dae3f63c3b4de7ad5446a2907851`.
Head: `dbdaec58dc3d932a690b6cb39abc7a4908a98442`.
Tree: `587b58b80b53afb4d8c92256f3a0dc8272ee3235`.
Complete unit series: one commit, `carrier: port profile helper to Go`.
No superseded unit commits, repeated dependency/pin updates or migrations.
The complete inherited rewrite history still needs final whole-product review.
Independently assess the unit's history and migration/update-stream conclusion.

The four changed files are `cmd/carrier-env/{main.go,main_test.go}`,
`nix/modules/confctl/carrier/package.nix` and the helper binding in `base.nix`.
They are intentionally one commit: the helper requires its private callback
binding, package and module selection to be a coherent executable replacement.
Parent confirmed clean worktree/index and base-to-head whitespace check0.

## Outcome and boundaries

Replace the confctl-owned profile helper with a self-contained Go command and
its caller-pkgs Nix package/module binding. Preserve public carrier-env name,
module options/default/enablement, profile argv, private Bash callback body,
inherited stdio/env/CWD and sequential partial effects. Profile values are
opaque; option presence/permutation/termination and last-value selection are
source-defined. First command uses caller PATH nix-env; callback runs only after
first success, without early callback preflight. Production uses direct Start
and one Wait, without the core process framework, timeout, relay or retry.

Keep old-client/new-helper and new-client/old-helper interfaces. Old generation
Ruby closures and the Ruby netboot callback remain. No schema change, fleet
upgrade, rollback mechanism or production profile mutation is included.
Actual module/package execution remains separate from pure declaration checks.

Accepted diagnostic differences are the existing presentation disposition:
actual argv0/failed argv, selected help/leftover/parser/action-error text and
removal of fabricated historical Ruby wrappers. Lead additionally dispositioned
optional --version=PKG (including empty/opaque query) as unsupported package
lookup: actual program stem plus ': version unknown', status1, empty stdout,
no children/resolver. Plain --version retains accepted CE42 behavior. Do not
equate this with observed Ruby parity for that optional domain.

No historical Expected, fixture, Normalize or capture was edited. Original57
is accepted original-only evidence; all57 candidate comparisons remain required.
Signal-named injected cases are synthetic. Native signals, TTY/pager, unusual
encoding/parser/spawn domains are not certified by the unit tests.
The parked private evaluator and authority inquiry were not selected or relaxed;
ordinary declared-tool source checks and later disposable package verification
are independent of that parked operation. No handle79393 access or control.

## Verification and evidence

Owner delivery: `/tmp/2026-10-09-evaluate-confctl-rewrite-language-carrier-h1-checks-v1/delivery.json`,
17432 bytes, SHA256
`80f878e822557aff79e26a953d1094b19c8858eee4b163135a4ff46596a56295`.
Full diff: sibling `final.diff`, 29332 bytes, SHA256
`fa3eca1a46ea0130fda8ce922096deae5de31ef180dc2d96ca8a66ca6e4fd6ee`.
The delivery indexes exact invocation/raw/status records in `commands/`.
Parent rebound the delivery bytes and inspected its complete check index.

Passed quick checks: go test ./cmd/carrier-env -count=1 (latest0.119s),
go vet, Go/Nix formatting, helper-only import inventory, staged whitespace,
Nix syntax parse and pure injected package/module checks. Tests include57
named condition nominations, selected literal diagnostics and real disposable
fake Go children for inherited input/output/env/CWD/argv, exit7/23, missing and
nonexec commands, sequential calls and surviving first effects.

Compiler used was current declared Go1.26.5. Go1.23 is the unchanged module
floor; no independent1.23 execution is claimed. Package uses caller
buildGoModule/vendorHash=null, helper-only source/subPackages and targeted
checks, preserving compiler/CGO defaults. No pin or compiler fallback.
Actual supported machine builders, installed x86_64/aarch64 behavior, closure
support and mixed-version/package checks remain pending after review.

Normal Overcommit hooks passed the corrected commit. The initial signature
refusal and normal verification refusal are retained; unchanged config/plugin
were reviewed and re-signed, without bypass or override. Signature storage in
the shared canonical Git config is disclosed; no actor/cause is inferred.

## Review assignment

Risk: high, because this helper changes privileged profile/callback execution
and a mixed-version Nix interface with partial effects. Cover all four lanes:
general; architecture/repetition; scope/proportionality; risk/compatibility.
Read each lane reference and the repository/workspace applicable instructions.
Use retained reviewer0's saved Astra/xhigh/read-only settings, without override.
Review directly without nested reviewers; return concrete findings/severities,
history/migration/update conclusions and residual verification gaps to lead.

Inspect actual consumers, notably `lib/confctl/nix.rb`,
`lib/confctl/generation/host.rb` and carrier/netboot module callback composition.
Documentation currently consists of owning code comments/tests and unchanged
module/help contracts; assess whether the intentional diagnostic changes need
additional lasting project documentation. No package build, long test,
production operation, source edit, merge, deployment or session mutation is
assigned to the reviewer. Parent reconciles findings before longer integration.
