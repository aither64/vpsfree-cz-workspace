# Helper assembly final committed-unit review

Repository/worktree: confctl / worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-helper-delivery.
Base reviewed MAIN: 5e3b34ab2ac52c11cdb3dd4e8d972005cd617ed5.
Head: 4a01fc2d04b50c9b805578f912fe5da6d9b72271, clean.
Complete two-commit unit series:
- eb961521afd714f57810659c779507a63594d602 docs: import reviewed manual producer
- 4a01fc2d04b50c9b805578f912fe5da6d9b72271 Adopt the reviewed Go helpers in machine packages

76 paths/11081 additions/66 deletions including fixtures/tests.
Reviewed corrected helper imports: carrier ce15a6c, auto-rollback-only cd096bb,
netboot26d77f9 and kexec882f547; M6manual producer exact six-file import from12b6c60.
No old unrelated ancestors imported. Initial helper commit40a5bab was rebased
onto the committed M6 dependency; root stable patch-id comparison confirms
helper delta unchanged. Prior refs/evidence preserved. No state migration,
pin stream or repeated dependency update in this unit. Final whole-product
history/readiness review remains separate.

User contract: same CLI/options/defaults/actions/confirmations/known exit policy,
machine data/state/helper protocols; human formatting/internal Go may differ.
No Bash/header/whole-environment proof gate. No further speculative frameworks.
Inspect package/module assembly, selected pkgs, installed helper names, flat
autoRollback path and handshake, netboot data/kernel args/profile/root effects,
cleanup containment, old/new helper compatibility and actual ownership.
Expected consumers: mkConfctlOutputs autoRollback; carrier base/onChange/netboot
module; confctl kexec module; package README docs dependency handled by tooling.
Old Ruby sources and old generation helper paths remain available for rollback.
M6 is self-contained Pandoc producer, not dependent on uncommitted docgen-tool.

Author handoff: tracking helper-delivery-implementer4.md; initial head was40a5bab,
new dependency-aware reviewed head is4a01fc2. Lead main-agent prose pass approved
docs/auto-rollback and added carrier text unchanged; manual producer unchanged
previously reviewed import. Root unchanged-helper patch equivalence and M6 Nix
parse checks pass. Author collective quick checks declaredGo1.26.5:
carrier0.121s,rollback0.081s,netbootcommand0.015s,netboot1.041s,kexeccommand0.129s;
all6 vet, Go format,8 Nixfmt and whitespace pass. Sandbox private HTTP listener
failure was rerun only through root normal route: kexec private0.490s/native0
e6cff5. Earlier ambientGo1.26.8/gcc/sandbox failures retained, no source fix.
Normal active Overcommit sign/commit passed without bypass; rebase successful.
No long/installed/platform/build/fleet/reboot/kexec verification has run yet.

Apply mandatory-change-review skill ALL FOUR lanes, High (host state, deletion,
activation/rollback, boot contracts). Read applicable AGENTS/lane refs, active
delivery-reset-design.md and actual complete two-commit range. Reuse prior scoped
judgments where justified, independently assess new assembly and final code.
No nested reviewers/edits/long checks. Return concrete ranked findings or NO
FINDINGS plus residual gaps, explicit unit history/repeated-stream/migration
conclusions. This unit review does not declare full29 or default integration ready.

