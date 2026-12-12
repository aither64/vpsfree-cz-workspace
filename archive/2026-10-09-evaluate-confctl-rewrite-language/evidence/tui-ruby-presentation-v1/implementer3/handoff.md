# Deployment Ruby presentation source handoff

SOURCE_READY, unstaged over core1882525f. Four owned source paths changed:
`deploy_presentation.go`, `deploy_presentation_test.go`,
`deploy_live_linux_test.go`, and `deploy_health_live_linux_test.go` under
`internal/core/`. Shared `deploy.go` and `deploy_process.go` remain predecessor
exact; the existing build and health calls need no integration hunk.

Copy, activation and reboot now pass typed operation/target/action/generation
roles through Engine.liveHeader. Only actual machine rows carry Target=true;
the aggregate remains ordinary. No operation order, phase, callback, input,
process, cancellation, raw-log or error policy changed. No deployment summary
phase, SDK/dependency/protocol/state changes or migrations.

Deterministic tests cover compact header context through an Engine value copy,
no invented invocation/log locator, header/row state styles, child records
remaining plain, frame width and bordered logs above progress. Existing snapshot,
truthful outcome, error-precedence, prompt and reboot-poll tests are retained.

Production PTY tests retain the existing tools/held-child barriers. They request
24x80 before observing work. The frame observer accepts only the last complete
frame ending at ESC[24;1H ESC[2K, excluding partial tails. Bulk still requires
aggregate running, first succeeded and second running in that same frame; it
also requires the log token between both borders above bars. Activation checks
typed context and the same layout with raw child output; one existing mode uses
--color=always together with NO_COLOR=1 and requires confctl-only styles. The
existing copy NO_COLOR transcript still rejects SGR. Reboot checks actual typed
context/current waiting-up frame before release/cancel.

M1 health f/r/c/a counts, subsets, gated answers, retained log and partial/later
effects are unchanged; semantic assertions strip generated SGR and use imp2's
exact Health checks: N checks on first header. M2 exact codes, INT/TERM, child
reaping before fixture cleanup, prompt quiet resize, termios and reader joins
remain intact. M3 all-current/no-copy and nowait/local/carried no-extra-probe/
skipped-effect negatives remain intact with only their header spellings updated.

Declared Go1.26.5 gofmt passed (0.028s) and scoped whitespace passed (0.012s).
Each receipt records argv/CWD/effective environment/status/duration/source hashes
and complete separate streams. No core compile, tests, PTYs, race, vet, build,
Nix or product execution. All new assertions remain unproven until root's
assembled compile/checks, committed independent review and monitored acceptance.

Suggested root quick selector: ^TestDeploy(Presentation|RebootObservations)
Suggested post-review monitored PTY selector:
^TestDeployLivePTY(HealthChoices|CopyBeforeCompletion|ActivationAndPromptBeforeCompletion|RebootBeforeCompletion|AllCurrent|RebootAbsence)$

No design deviation, other-owner edit, staging, commit/ref/history, network,
configuration, worktree/cache or lifecycle action. Product docs are imp0/lead
owned. Root owns state/portal, ordinary commit/history, review and acceptance.
Session remains OPEN:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
