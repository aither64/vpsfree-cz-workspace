# Final review packet

Requested: fix stuck/unavailable model/activity/timing in the named session and
speed up the shared provider-switch engine, including whole-session switches;
remove the false stopped/Resume banner during switching. Operator deployment is
authorized. No merge or lifecycle approval for this repair.

Read plan.md, design.md and state.md for evidence and acceptance. All intended
source and mechanical consumer changes are committed and published. Review the
complete series and final diffs, independently, in all four lanes (general,
architecture/repetition, scope/proportionality, risk/compatibility).

Absolute worktree prefix:
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-portal-session-status/

- dev-workspace base c014e003e6b0d91dd812ea8b65bfc9dee91d7205, head
  34c095bdb68e2049578d07b067e09cd40021c0f3. Four separable commits:
  918e99aa activity projection; f71be103 recovery display;
  b96d9687 history checks;34c095bd proof reuse, each with its tests.
- workspace functional base117ffdd37f4556ceb68a7c898e8ed92f873148e6, head
  28cf74859ece9d3d80cb92b2d47c7f78c337ddb0. One runtime pin. Remote-master base
  978b70d691021325e43883ac9415fe489bb93bf0 additionally includes tracking-only
  commits261723e6 (this initial plan) and117ffdd37 (unrelated initial plan);
  these are shared-master coordination, not extra product scope.
- vpsfree-cz-configuration base1c645670ee6cde8a3d2d6916192b62195c1cd6fa,
  headbe9a366a23040d19a9c2899d8700550a67dd3210. One generated confctl runtime pin.

No migrations, new schemas, protocol formats or native-version changes. No
superseded commits or repeated pin streams are retained. Nothing from this
repair has been deployed. Existing fork-v1/v2 recovery and saved state stay
supported; forward compatible profile selection remains the deployment path.
Configuration selects matching runtime contract; application is a user profile.
Extension39470c642bace7a09d25194aea30100575c5efe2 and codex-web
 d69f424f00757c503f34ec54aab0aa118ec137e4 are unchanged. Deployment-contract
check passes on final locks; no changed public adapter interface.

Risk high: transaction integrity, retained histories/route publication and host
activation. Local workspace operator is trusted under runtime AGENTS; ordinary
mistakes, concurrency, remote input and interrupted recovery remain in scope.
Do not add hostile-local-operator filesystem defenses. Preserve authorization,
all histories, settings, error status, execution grants, cancellation and unknown
intent fences. No live switch should be triggered for review or benchmarking.

Checks/evidence in state.md and raw local logs:
- quick-final.log: focused final Go provider10.662s and recovery0.978s pass;
  direct Node browser-contract invocation there failed due missing server URL.
- browser-http-final.log: correct Go-owned shipped HTTP browser contract passes.
- browser-final.log/read-cycle.log:44 read-cycle cases pass (includes mounted UI).
- provider-ruby-final.log:42 provider tests991 assertions pass.
- negative-controls.log and negative-controls/{display,history,proof}.log: expected
  failures when each optimization is removed; source working tree untouched.
- provider-proof-bench-final.log:synthetic56.6MB proof5reads4.03→2.46s wall.
- Earlier provider-go.log broad selector inadvertently included HostComposition
  before review. Pass357.536s, predates final preparation-read refinement; do not
  treat as final integration proof. Packaged checks/build and exact CI acceptance
  follow final review. No live switch timing claim.

Documentation routing/fidelity:
- runtime developers → invariant comments and tests beside scoped Go transaction,
  Ruby callback cache, recovery status and activity projector; authoritative new
  details and deterministic checks live there.
- contributors → existing README→docs/how-to/portal-performance.md governs cost,
  cache bounds, fresh authority, regression and live measurement. Checked; no
  new general text needed for narrow fixes.
- provider users/operators → existing README→docs/codex-providers.md and
  worker-provider-settings.md retain supported idle/drain/fork/commit/recovery
  semantics; no UI interaction or new string was introduced, only existing
  unavailable status used. No pages moved or recovery guidance removed.
- this execution → work/2026-12-10-portal-session-status/{plan,state,design}.md
  and later rollout record. Exact SHAs, tests and incident evidence stay here.

Independent catalog fallback reviewer gpt-6.1-sol/xhigh, read-only task under
installed full_access. Team-list cannot resolve a lead for this threadless
initiative. Package/catalog/role identity recorded in state.md. Review directly;
no nested agents. Return findings with severity/paths, explicit complete-history,
migration, repeated-pin and documentation placement/preservation conclusions.
Do not edit source, run costly suites, deploy or approve merges. Save report to
work/2026-12-10-portal-session-status/review.md (the only allowed report edit).
