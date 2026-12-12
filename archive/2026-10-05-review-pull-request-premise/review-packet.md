# Independent review packet: vpsadminos PR #91

## Requested outcome and scope

User requests mandatory-change-review plus an independent check that the PR's
premise is true and its approach is appropriate. Review the complete submitted
committed PR and report severities and residual gaps. This is a read-only PR
assessment, not authorization to edit, publish a review, merge or deploy.

Acceptance: explain whether `make qemu` really hits the reported nil-timeout
failure, whether the fix restores indefinite waits while preserving finite
timeouts and kernel-failure propagation, and whether the scope is proportional.
Explicitly conclude on complete branch history and migration lineage.

## Identity and guidance

Workspace: `/home/aither/workspace/ai/vpsfree.cz`.
Verified initiative: `2026-10-05-review-pull-request-premise` (Solo, no members).
Records: `work/2026-10-05-review-pull-request-premise/{plan,state}.md`.
Worktree:
`worktrees/2026-10-05-review-pull-request-premise/vpsadminos`.

Read workspace AGENTS.md and procedures `projects.md`, `sessions.md`, `git.md`,
`documentation.md`, and `verification.md` under `docs/agent-instructions`, and
worktree AGENTS.md. Read the mandatory-change-review skill and all four lane
references in `/home/aither/.codex/skills/mandatory-change-review/`.
Review directly; no nested agents. Remain read-only.

## Exact inventory

PR: https://github.com/vpsfreecz/vpsadminos/pull/91
Target: `staging`.
Target and merge base: `0905ff54401866c4825574c2ab6d57f1d258eed7`.
Head: `477d063b7b70a850188c8a2a550d6066d1c7d801`.
Complete base-to-head series is exactly one commit:
`477d063b7 osvm: restore joins without a timeout`.
Final diff: `work/2026-10-05-review-pull-request-premise/pr.diff`.
Changed files:
- `osvm/lib/osvm/machine.rb`: two changed lines in `wait_for_reaper`.
- `osvm/spec/osvm/machine_spec.rb`: unlimited-join example and extension of
  existing kernel-failure example to finite and nil timeout values.

Single behavior fix and directly supporting regression tests are deliberately
bundled. No follow-up or superseded commits in the submitted series, no
compatibility shims, dependency pins, configuration edits or generated updates.
No migrations in this diff or series; merge/release/deployment/external-use
provenance for migrations is inapplicable. Do not rewrite submitted history.
No project edits or uncommitted implementation from this session.

## Relevant project context and consumers

Follow root `Makefile`, `os/Makefile` and
`os/modules/system/boot/qemu.nix` to the launcher. Inspect `Machine#start`,
`join`, `stop`, reaper lifetime and console/kernel-failure methods, and nearby
specs. Trace history, including `8e3d6db5743284a1eb37192799a4928900a9e2dc`,
to determine the supported predecessor behavior yourself.

Owner: osvm Machine. In-tree consumers: generated interactive runner (nil join)
and test-runner machine lifecycle (finite stop). Packaging uses source gem
overrides in `os/overlays/osctl.nix` and
`os/packages/ruby-source-gem-config.nix`; no gem metadata change is submitted.
Actual external consumer discovered from canonical vpsadmin `origin/master`:
its flake imports `vpsadminos.lib.testFramework`, test-runner package, and
pins vpsadminos `8e44a5124439b1f3048ffc56b1717614a5360358` in flake.lock.
That is locally available ref evidence, not a newly fetched fleet snapshot.
Representative external docs: `tests/README.md` and `tests/make-test.nix`
in canonical `repos/vpsadmin.git`; no companion feature branch supplied.

Documentation checked: vpsadminos README.md, docs/index.md, AGENTS.md; inspect
docs/os/testing.md and docs/os/test-framework-integration.md as applicable.
No product-doc change is planned for a restoration of already-supported waits;
review evidence belongs in session records.

## Quick verification before assignment

- `git diff --check BASE...HEAD`: passed.
- `ruby -c osvm/lib/osvm/machine.rb` and changed spec: passed.
- Review harness `reproduce.rb` loads each revision's real Machine source;
  allocated object has isolated state and synthetic reaper, no QEMU launch.
  Parent prints TypeError for nil timeout. Head waits for a real reaper thread,
  finite deadline returns, and injected kernel failure interrupts both timeout
  forms. See `reproduce-base.log` and `reproduce-head.log`; independently
  evaluate the harness's limitations and the production behavior.
- Interpreter was Nix-profile Ruby 3.4.9; repository Nix/RSpec run pending.
- Upstream Ruby 3.4 documentation explicitly treats nil Thread#join timeout as
  unlimited: https://docs.ruby-lang.org/en/3.4/Thread.html#method-i-join.
- Initial GitHub statusCheckRollup was empty. Workflow enumeration subsequently
  found RSpec, CI and RuboCop runs with action_required and no executed jobs;
  there is no successful GitHub CI validation for this head.
- Worktree is clean at submitted head. Worktree creation's post-checkout hook
  complained about an Overcommit config signature; files were checked out and
  helper retry successfully registered the existing clean tree. No project
  commit, hook bypass or source change was made.

## Risk and reviewer policy

Overall High by skill criteria: host-side QEMU lifetime and kernel-failure
propagation. Implementation is bounded and reversible; inspect contracts rather
than infer severity from the classification. Lanes: general, architecture and
repetition, scope/proportionality, risk/compatibility.

No eligible retained member. Installed catalog default `delegated`,
lexicographically first review-purpose role `reviewer`: `gpt-6.1-sol`, xhigh,
read_only. Native behavior file:
`/nix/store/3fzif0563caiknl53a8s64axaxyf0ph8-dev-workspace-0.2.0/share/dev-workspace/agent-teams/delegated/reviewer-xhigh.toml`.
Native role identity `dw_f1f5803be5453d8dd8e3707a3dcb1b1265e4f095e05ab472`.
Fallback is a fresh standalone agent, not a roster member.

## Boundaries and compatibility questions

Do not broaden timeout input types beyond the supported numeric/nil contract.
No code changes, live VM boots, deployment, GitHub posting, pushes, merges or
history changes. No new persistent state, schemas, protocol or CLI options are
intended; check this against actual code. No coordinated node update should be
needed; verify update and rollback assumptions. Do not demand speculative
frameworks or unrelated pre-existing fixes.

Return concrete findings ordered Blocking/Important/Advisory, with commit and
file/line evidence, or explicitly no findings. Include premise and approach
conclusions, obsolete-history and migration conclusions, residual test gaps,
and exact reviewed revision. Do not perform long tests; parent coordinates them
after review.
