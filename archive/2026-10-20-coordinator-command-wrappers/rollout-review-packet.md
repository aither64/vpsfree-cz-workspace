# Focused rollout composition review

Act as the independent reviewer, read-only. Read mandatory-change-review SKILL.md
and the general and risk/compatibility lane references. No nested reviewers,
source/tracking edits, builds, deployment, session mutations or package selection.
Review directly and return ordered findings and explicit whole-branch history,
migration and pin-stream conclusions. Do not assume unrun checks succeeded.

Initiative: /home/aither/workspace/ai/vpsfree.cz/work/2026-10-20-coordinator-command-wrappers.
Read plan.md, design.md, state.md, review-packet.md, review-result.md and
verification.md. The original four-lane final review accepted the architecture
and scope, with two directly remediated findings. Subsequent production changes
are those requested narrow fixes; other source deltas improve fixtures only.
This review focuses on the newly authorized deployment composition and final
history after adding mechanical pins, without rerunning unaffected lanes.

User: "you can deploy aitherdev using vpsfree-cz-configuration and verify that it
is working". Authorizes aitherdev system and matching application selection,
not default-branch integration. Do not change or recover other sessions. Local
operator is trusted; preserve ordinary ownership, concurrency and recovery checks.

Read /home/aither/workspace/ai/vpsfree.cz/AGENTS.md and its applicable procedures:
docs/agent-instructions/{projects,sessions,git,lifecycle,documentation,verification,
deployment,commits}.md. Read each repository AGENTS.md. Paths below are dedicated
worktrees under /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-20-coordinator-command-wrappers.

- dev-workspace: base 74ff349efc9238922a63a47af815504c305c9838,
  head f7ebc3e151cd52d1e45c22adb8da7b9fc1940e18. One feature commit.
  Original independent review and narrow-remediation provenance are retained.
- workspace: base 9439f4c5569997f465e51be2fb9459e4afd3e304,
  head 28a524a4ed57160a4db84074ddc64f2690d81f5c. Two commits: adopt command
  wrappers in instructions; select runtime f7ebc3e through the existing direct
  nested override. Inspect complete series and final diff.
- vpsfree-cz-configuration: base b748fb08c3f5aac12b302414cc45936f663d1cbd,
  head 029cf654 (resolve exact full SHA). One generated confctl channel update:
  dev-workspace/devWorkspace -> f7ebc3e. Its AGENTS and
  docs/operations/workspace-coordination-aitherdev.md own deployment guidance.

No migrations. New command state introduces schema 1 directly, separately from
the unchanged legacy ledger. No source or pin commits have been merged, released
or deployed. Runtime f7ebc3e and workspace instruction head 5e6c5aa are published;
new pin commits will be published after this check. The current selected runtime
and system use 74ff349, an ancestor of f7ebc3e. No deployed branch is discarded.
The two repositories each contain one new runtime-selection stream, with no
superseded pins. Retain a separate workspace instructions commit and mechanical
pin commit because they serve separate purposes; no obsolete fixups remain.

Owning docs describe wrappers and retained recovery; the original legacy guide
text is preserved and integration.md is now installed. No extra configuration
documentation is needed for a routine channel update; per-rollout evidence lives
in this initiative. Generic/runtime and extension command-library ABI stay the
same. The vpsFree extension remains at 767dfd5, sibling/follows paths unchanged.

Quick checks: normal configuration pre-commit hooks pass; deployment-contract
checker passes with both locks; runtime command tests and targeted recovery tests
pass. Local package/Go/browser checks and complete 851-case Ruby aggregate pass
(16 declared environment skips, 9,630 assertions). Signed Overcommit 0.73.0 and
actual systemd fixtures pass. Runtime CI fast job passed; archive/creation VM
jobs are still running. Aitherdev/composed application builds have not started.

Rollout must use supported predecessor coordination: build/copy outside claims,
dry activation and no-reboot system switch, then matching profile activation under
the same owner/reservation; preserve forward recovery and existing native clients.
This initiative is currently threadless. Ordinary native conversation creation
from committed retained tracking is the supported admission route; no team is
selected and no members are added. Its empty terminal needs replacement first,
but dev-session stop refuses without interactive exact-slug confirmation. That
step is paused; do not bypass it or initial-bootstrap's nonempty-ledger refusal.
Review the planned boundaries, not an invented completed deployment.

Selection: previous native reviewer is no longer addressable through this turn's
delegation interface. Standalone CLI replacement uses the installed default
lead_reviewed/reviewer policy gpt-6-astra/xhigh and full_access execution policy.
Remain independent and read-only; do not substitute a lead self-review.
