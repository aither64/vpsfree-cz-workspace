# Deployment timing preparation

PREPARATION_ONLY at clean cored9d22e5c0c51f814eb0938e90c6670dbba05a01c.
Verified current session, absent DEV_SESSION identity variables and exact native
thread01a131f3-c3fe-7e32-bed2-82a04ace750f; live saved implementer3 is
Sol/xhigh/workspace_write. No override/delegation. Workspace routed guidance and
core AGENTS read; retained documentation/handoff procedures apply.

invocation-timing-design.md is not yet present. Source remains held pending
its complete architect brief and root SOURCE_RELEASE. No API is guessed.

Inspected owning seams in internal/core:

- deploy_process.go QueryTarget callback owns the actual queryWithInputs call:
  eventual Status-check timing wraps that operation, not transport children.
- Copy, Activate, ActivateWithRollback, SetProfile and SetCarriedProfile
  callbacks own actual work/results, before presentation decorates them.
  They provide narrow eventual copy/activation/profile timing boundaries.
- RebootAndWait owns its native/presentation branch and polling lifetime.
  Preserve that branch, no-wait policy, sleep/probe order and observer joins.
- deploy.go constructs commandInput once at132, then passes the same line to
  initial testConnectionConfirm calls at141/198/207 and Operations. A single
  shared commandLine timing wrapper at that ownership seam can cover reads
  without wrapping confirmation/choice/UI bodies or measuring a read twice.
- deploy_process.go deployChoice reads line(ctx) at195; Confirm,
  ChooseActivation and ChooseHealth all preserve this reader and prompt policy.
- deploy_presentation.scope and prompt are not operation timing boundaries:
  they span UI/permission ownership and must remain outside broad timers.
- RunHealth uses the Engine clone and imp2's shared round owner; do not add a
  second deployment timer or edit health source. deployBuild stays with imp1.

Exact category names/seam signatures/test clock ownership await architect.
No per-path timer, input forwarding, Nix transport/argv/log/parser, internal/deploy
algorithm, prompt/barrier/effect, new lifecycle or public API change proposed.

After release, adapt only assigned deployment sources and meaningful existing
owning tests. Existing TestDeployDeliveryQueryPartialStatusAndCarrier,
ActivationAndCarriedProfile, RollbackHandshakeAndJoin, RebootWait, PromptsAndWait,
RefusalHookAndAction and presentation error/prompt tests supply finite fixtures.
Add assertions for nil collector, exact elapsed/category closure on ordinary
failure/cancellation, no prompt/child double measurement and unchanged effects,
using the shared approved clock seam. No new harness or runtime checks now.

No source/index/ref/configuration/cache/roster/lifecycle mutation or check was
performed. Root owns assembled checks, ordinary commits, review and acceptance.
Session OPEN.
