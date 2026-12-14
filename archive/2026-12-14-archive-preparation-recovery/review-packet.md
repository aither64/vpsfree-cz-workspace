# Final review

Review the complete committed changes in worktrees/2026-12-14-archive-preparation-recovery
against the user request in plan.md, state.md and design.md. High risk due to
destructive lifecycle and deployment. Use all four mandatory review lanes.
No roster on the operator's tracking-only initiative. Installed default
delegated reviewer is gpt-6.2-sol xhigh. Read the routed workspace and project
guidance and ~/.codex/skills/mandatory-change-review/SKILL.md including all
four references. Read only, no nested agents. Report all findings to the lead.

The user says the valid archive should have succeeded, chat must remain usable
after failure or cancellation, and the narrow Retry button must be fixed.
Original session already reopened, keep it active. A replacement conversation,
automatic resend, dropping live operation fences or deleting journals are
out of scope. The unrelated existing Astra archive must finish to unblock
deployment. Git reused an administrative basename and inode after recorded
removal, new checkout has different path and inode. Candidate recovery for
created roots cannot handle a threadless archive. Plan a one-command operator
repair loading only the new proof method in the installed runner under its
normal locks and same journal. No writes to the replacement or selected package.
Elapsed about 27 minutes including incident response. Review pilot recovery,
production/rollback behavior and mixed generations. Local host operator trusted,
remote requests untrusted. No change to native protocol or data schema, no
migrations or transitional paths. Older readers retain conservative refusals.

Complete diff for each via git diff BASE HEAD in that worktree, all heads
published on the dated branch. Verify commit history, migration provenance,
consolidation and scope explicitly. Each runtime commit includes its matching
test and any recovery contract text. UI fixture drift folded into UI commit.
Two downstream streams each have one final update replacing tentative ecf4ad7b.
No prior feature deployment, release, migration or obsolete intermediate needed.
Workspace shared master contains only preexisting coordination commits since
origin/master 34ac80c1a, preserve these as baseline. No site extension update.

## dev-workspace from 200bc3ddca3bc5706d9cbd59d07787a10898f9e6
- a441bfa22340a746ade6e83b86fe6209fcc46bd0 archive: accept reconciled client versions during preparation
- a0cf1d3147217f977e239e187d79706e6b16686c portal: allow conversation input after archive preparation stops
- fd1f3ffeabb5bba9f4ca22774cafca139c620004 portal: keep archive actions readable alongside long diagnostics
- bd96f31cfaeb40b57f9a18bf90bbc5a6cbc1d273 archive: recognize a recycled Git administration inode on retry

 11 files changed, 207 insertions(+), 35 deletions(-)
ad0bbbfb2579b2f6b561d7c81ff29f63b8378fe73fd76c7cf641993e0189846f  -

## workspace from c1975640d64e6da481c120fb68aadd0f90c4a5e3
- 8a21843301823b5bd28414770510d6b813ff3f22 workspace: select archive preparation and recovery fixes

 2 files changed, 5 insertions(+), 5 deletions(-)
421fb5082ef8a61951d813542ab2de1a499eb7dbad9af70da5bc14bec127a593  -

## vpsfree-cz-configuration from 5241d35281dabe0314a8dd66c43a4d23f85e3094
- 7979f1c06d19733d60f54510e3b0f454ae3db036 inputs: set devWorkspace to bd96f31c

 1 file changed, 3 insertions(+), 3 deletions(-)
8887a2bd413f0944af7ab18b0860e14eb1945d4653b1e225d5130a7970861707  -

## Evidence and contracts

- Go tests in portal internal/web and cmd/workspace-portal with -mod=readonly
  -run 'TestColdMessageAfterArchivePreparation|TestArchivePreparationFreshRubyReceiptRegression|TestArchivePreparationReadExactOwnerAndPhase|TestRecoveryCold'
  reproduced upgrade and input failures on the old code then passed. Node
  syntax passed. PORTAL_BROWSER_TEST=1 shipped client passed. ArchiveFailurePage
  needed Automation selected on reload, then passed Chromium and Firefox
  including 1280 and 360 widths. Check consistency with neighboring controls.
- Ruby test/dev_session_test.rb -n '/accepts_reused_git_admin|refuses_remaining_checkout_or_unverified_replacement/'
  reproduced the second failure then passed 4 runs and 142 assertions.
  Workspace bin/check-dev-workspace-deployment passed with both final locks.
- Runtime docs/session-archive-recovery.md for operators owns the retry and
  continued access contracts, covered by the tests above. README and
  docs/dev-sessions.md remain accurate entry points. Configuration operations
  guide docs/operations/codex-providers-aitherdev.md still covers profile-only
  deployment. Individual recovery, review and release evidence stays in state.md.
- Generic dev-workspace via the workspace nested input through vpsfree-dev-workspace
  and configuration devWorkspace host module. Internal Ruby and Go readers
  serve CLI, portal, worker and cold conversation requests. Existing lifecycle
  API, UI, monitor, submission and profile contracts remain. No host module,
  provider, Codex or service setting changes. Plan checked package, full Ruby,
  archive VM, composed profile and CI then integrate, switch, verify and release.

## Recovery pilot

Private bridge in ~/.local/state/dev-workspaces/administrative-recovery/2026-12-14-astra-63-aitherdev.d9YWSmD0/retry.rb
extracts committed prove_absent! with guard. Confirm unchanged journal and
cleanup with cmp, receipt failed attempt 2, no active worker, exact selected
package and checkout, then from shared root in a PTY use

    RUBYOPT="-r$backup/retry.rb" "$w/profile/bin/dev-session" archive 2026-12-14-astra-63-aitherdev --as-is

The operator confirms that same pending archive only. Installed runner
resolves the existing portal operation ID and enforces the locks.
Check journal removal, receipt reconciliation and replacement pointers.
