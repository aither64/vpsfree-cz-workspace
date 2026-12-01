# VPS public-key and user-data tests: implementation plan

Status: user authorized implementation: "proceed with implementation" in this
conversation. Execution follows the accepted plan; integration and deployment
are not authorized by this instruction.

## Goal

I'd like to split vpsadmin test vps/deploy-public-key-and-user-data so that public keys and user data are separate. further, I would like the user data to test all supported configurations... so script, cloud-init config/script and nixos if possible. the user data test can be split into multiple test scripts to be able to run only a selected subset. suggest a solution.

## Affected repositories

- vpsadmin integration tests; vpsadminos image/runner support is a read-only
  dependency to assess if required.

## Approach

- Follow the accepted [technical design](design.md), including its source-backed
  six-format matrix and implementation package boundaries.
- Implementer0 is the selected execution owner, subject to capacity confirmation,
  for the cohesive change, checks, commits, fixes and evidence.
  Shared definitions, registration, tags and fixtures are changed sequentially.
- Architect0 resolves design questions; the lead owns scope, acceptance, tracking
  and independent-review invocation. See state.md for dispatch and progress.

## Decisions

- User selected the shorter names `vps/public-key` and `vps/user-data`.
- Recommend multi-script `vps/user-data` with script, cloudinit-config,
  cloudinit-script and conditional nixos-configuration,
  nixos-flake-configuration, nixos-flake-uri subsets. Each runs isolated create
  and reinstall examples; `#nixos-*` selects all NixOS formats.
- User clarified that creation and reinstallation with supplied user data,
  followed by configuration on first start, are required coverage. Every format
  needs both lifecycle scenarios and exact observable configuration effects.
- Preserve standalone deploy transaction/staging checks as secondary regression
  coverage. Do not replace lifecycle coverage with deploy-then-restart.
- Reinstall assertions must exclude stale effects from the prior installation.
  NixOS activation uses create/reinstall's ApplyUserData path.
- A NixOS test-local template and compatible inputs are prerequisites; source
  support is established, runtime feasibility remains unverified.
- Execution decision: NixOS coverage is deferred after the bounded fixture
  assessment. A published image exists, but pre-first-start routing/input
  availability is not established and plain-config selection on the modern
  flake-based image remains unverified. Complete the three Debian formats;
  document missing NixOS coverage and register no unusable selectors. Details
  are in state.md and the implementer's evidence packet.

## Ordered implementation steps

### 1. Prepare the feature baseline

- Reverify identity, roster and repository procedures; preserve required hooks.
- Commit ordinary initial plan/state before project-code commits or external
  mutations. Preserve unrelated shared workspace files and index changes.
- Fetch the canonical vpsadmin remote and create/register this session's feature
  branch and worktree through the ordinary session workflow.
- Compare relevant fresh contracts with inspected vpsadmin
  `31586a347d3d99ef75c0fc980b5a8633058f80c1` and locked vpsadminos
  `e9d55bada43c888ae91139d549d156a0831817de`; return material drift to the architect.

Acceptance: recorded base/input identities, isolated worktree, active hooks and
accepted current contracts. No merge claim or default-branch integration.

### 2. Split definitions and establish isolated fixtures

- Replace the combined definition with `tests/suite/vps/public-key.nix` and
  `tests/suite/vps/user-data.nix`; update `tests/all-tests.nix` and old-name callers.
- Preserve existing public-key transaction/count assertions and secondary script
  wrapper/payload staging assertions.
- Use small local helpers for create requests with attached user data, payloads
  and exact-effect waits. Avoid a broad `remote-common.nix` refactor.
- Keep scripts sequential, pool setup reusable and every lifecycle example's
  VPS/markers independent. Stop guests after assertions to bound memory.
- Update `tests/ci-tags.nix` to explicitly retain `vps-basic` for the shorter
  names and retain user-data selection; adjust selection expectations as needed.

Acceptance: independent and aggregate selectors resolve correctly, old assertions
survive and shared VM/database setup cannot conflict. Scaffolding alone is not a
completed deliverable.

### 3. Implement the three Debian format scripts

- Add `#script`, `#cloudinit-config` and `#cloudinit-script` using seeded Debian.
- Each script contains an isolated create case and an isolated reinstall case.
  Attach user data to the normal API request before the operation starts.
- Creation verifies the exact effect of first-start configuration. Reinstall
  prepares and verifies an old effect on its own VPS, supplies new user data,
  then verifies exact new contents, new-only evidence and removal of old-only
  evidence. Do not depend on the create example or manually clear guest state.
- Wait for normal operation chains and asynchronous guest effects. Assert
  relevant script cleanup/cloud-init completion from the design. Staging and
  transaction success alone cannot establish execution.

Acceptance: both lifecycle effects per format, fresh reinstall evidence, no
manual payload execution, cloud-init reset or repair restart.

### 4. Attempt NixOS fixtures and add its three scripts

- Establish a test-local image/template, suitable resources, compatible container
  configuration and deterministic available flake inputs. Keep global seeds and
  production behavior unchanged.
- Add `#nixos-configuration`, `#nixos-flake-configuration` and `#nixos-flake-uri`
  through create/reinstall's deploy -> start -> ApplyUserData flow. Check activated
  configuration effects for both lifecycle cases.
- The URI fixture must remain resolvable after reinstall and select a different
  effective configuration for its fresh-effect assertion.
- Bound feasibility work to the image, configuration, tooling/inputs,
  connectivity/cache and resource prerequisites. Report the exact blocker and
  affected formats if broader infrastructure/product work would be needed.

Acceptance: complete lifecycle examples and established fixture prerequisites.
Runtime feasibility is proven by the later integration runs. Do not register
placeholder/pending/unusable scripts, silently skip failures or claim missing
formats covered. A specific NixOS blocker does not invalidate the Debian split;
the lead records the resulting coverage boundary.

### 5. Reconcile docs, quick checks and final review

- Update `tests/README.md` with actual format selectors, lifecycle coverage and
  NixOS prerequisites/limits. Update CI selection rules/tests only as required.
- Preserve `vps/reinstall-with-user-data-and-keys` and its key redeployment,
  transaction-handle and start-reversibility assertions.
- Run required hooks, Nix parsing/evaluation, generated Ruby syntax checks,
  `ruby tests/ci-selection-test.rb` and representative selector listings in the
  repository environment. Confirm old-name removal and retained CI coverage.
- Finish intended commits: a coherent split with complete Debian coverage and
  registration/tags/docs, followed by NixOS fixtures/coverage if feasible.
  Consolidate caused follow-up fixes before final review.
- Supply exact base/head, changed files, commands/results, limits, whole-branch
  history and migration inventory (expected: no migrations). The lead accepts
  completeness and invokes independent final review; the owner resolves findings.

Acceptance: all intended changes committed, quick checks passing and complete
history/final diff independently reviewed before long integration tests.

### 6. Verify integration and prepare the branch result

- Use the monitor workflow for long checks. Run `vps/public-key`, each implemented
  user-data format independently, then `vps/user-data#*` for shared-state coverage.
  Include the preserved combined reinstall/key regression.
- Require both create and reinstall results for each format. Record source/input
  identities, commands, results/log locations and gaps; publish the feature branch
  and inspect CI under ordinary repository rules.
- Diagnose the first failing boundary before another expensive run; fixes stay
  with the owner and receive required affected checks/review. Stop unexpected
  local kernel builds under workspace policy. Reuse unchanged passing evidence.

Acceptance: independent and aggregate results pass for every implemented format,
and the complete branch has final history/review evidence. This test-only change
needs no production deployment; integration remains separately approval-bound.

## Compatibility and deployment

- Aim for test-only changes with no API, persisted-state or production deployment
  changes. Assess test-name callers and image prerequisites in the design brief.

## Documentation

- Developers selecting deployment tests are the intended readers.
- This plan records execution order; [design.md](design.md) owns technical
  invariants, exact assertions, package boundaries and detailed check commands.
- Implementation updates the owning repository's test selection documentation;
  receipts and temporary branch details remain in this session.

## Testing plan

- No checks or builds are run while preparing this plan. Quick checks and
  independent final review precede long integration tests.
- Examples for later execution:

  ```sh
  ./test-runner.sh test vps/public-key
  ./test-runner.sh test 'vps/user-data#script'
  ./test-runner.sh test 'vps/user-data#cloudinit-config'
  ./test-runner.sh test 'vps/user-data#cloudinit-script'
  ./test-runner.sh test 'vps/user-data#nixos-configuration'
  ./test-runner.sh test 'vps/user-data#nixos-flake-configuration'
  ./test-runner.sh test 'vps/user-data#nixos-flake-uri'
  ./test-runner.sh test 'vps/user-data#*'
  ```

- NixOS commands apply once those scripts/fixtures exist. `#nixos-*` selects its
  three formats; `#*` selects all scripts. The bare multi-script name requires a
  selection.
- Runs involve services/node VMs and guest creation. Cloud-init adds package
  connectivity; NixOS adds rebuild/cache costs. No measured duration is available.
  Use bounded monitored batches and diagnose failures before costly reruns.

## File scope and recovery

Primary files: the two new test definitions, removal of the combined definition,
`tests/all-tests.nix`, `tests/ci-tags.nix`, `tests/README.md`; small adjacent NixOS
fixtures and CI-selection changes only when required. No runner framework,
production API/schema/protocol/input upgrade or deployment change is planned.
Revert the test changes to recover old selection; disposable test resources use
the existing runner procedure. The user's subsequent implementation instruction
authorizes execution; default-branch integration, deployment and session lifecycle
actions remain outside its scope.
