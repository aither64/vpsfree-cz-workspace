# Incremental saved conversation discovery review

Independent committed final review, high risk because destructive session
lifecycle and installed host service behavior are involved. Follow the
mandatory-change-review skill and all four lane references. Use the root
and repository AGENTS and relevant routed procedures. Review only. No
edits, verification commands, delegation or deployment. Report identity,
model and effort, findings by severity, residual risks, and distinct
scope, architecture, general and risk conclusions. Include complete
history and pin dispositions, migration and documentation fidelity.
The operator initiative has no retained reviewer. Installed default
development team delegated, reviewer gpt-6.2-sol xhigh.

The user asked why archives scan 8k conversations, requested the design,
then said "all right, implement it, deploy, verify, merge." Read the first
part of [design](design.md) and [plan](plan.md), current [state](state.md).
Previous fixes through generation 376 are integrated and in use.
The current work must preserve prior early access recovery, no adoption,
no repeated sends or destructive steps, original operation and journal,
merged/abandoned/automatic rules, Pi and retained Codex behavior. A direct
same-directory import must stop removal even outside the native index.
Unrelated ordinary moves should not invalidate the target. No global
history work per warm check, no private DB access or weakening submission,
project, loaded-only or ownership evidence. No new public API or migrations.
Local workspace operator trusted per generic AGENTS. Include ordinary
concurrency, mistakes and service restarts. Remote clients untrusted.

From /home/aither/workspace/ai/vpsfree.cz use worktrees/2026-12-14-threadless-archive-discovery/
and the following exact Git ranges. Inspect git log and git diff for each.
No superseded or repeated update streams. No migrations in any project.

* dev-workspace 15aa40893cc33ca51b040e93d43c0306aaf36599 through
  111a5fe644057b7414ea939038b83299e8f2b03c (reader, private endpoint,
  shared classification and tests), then 96ceef5f2d820933877d8e9ddaadd178e84276cd
  (admission, selected host wiring, observer, cold wait, acceptance
  and documentation). Enable only with cooperating CLI and browser.
* vpsfree-cz-configuration c3218b8b58cfc93b2990ef3b48fb9f2b2ec9d994
  to ed1fb80dc788cc2c3bfbea10e9274b6b92c227fd, one generated confctl pin.
* workspace dc026e9c13c5fdb6248bd54183b5169fb6b5a60e
  to 2c24eab1ec80c2568d4dd447e0914766c36cb9f2, one nested input plus generated lock.
  Shared local master includes two preexisting tracking commits 3755fd5f9
  and dc026e9c1 above origin/master 9698204d35697f17b13dd38bfe657dcbb9f8c922. No
  changes to their content or any other workspace projects.

Runtime owns session observe, consumed by the private Ruby runner via host
dispatch for CLI, worker and portal. The independent user service shares
the workspace Codex home. Private version 1 socket uses one connection as
the generation and an invalidation bit per active empty-directory proof
as its revision. Inotify queue drains through EAGAIN including moves during
refresh. Sampled Linux local file changes only. Do not rely on arbitrary
mmap or offline restore without a rebuild. No native package, project or
extension update. Both consumer locks select 96ceef5f2d820933877d8e9ddaadd178e84276cd
with identical NAR. Deploy via profile, forward recovery only.

README links to docs/dev-sessions.md (automatic behavior for users) and
docs/session-archive-recovery.md (operator reference, failure semantics,
supported storage and recovery). Site pins do not change the deployment
workflow. Individual execution and performance evidence stays in state.md.
Quick verifications in Nix dev shell, with isolated provider catalog for Go.
Ruby dev_session and workspace_host selections 44 tests, 1456 assertions.
Go portal internal/web and cmd/workspace-portal selected archive preparation,
receipt and observation fixtures passed, internal/workspacecodex saved,
threadless and archive proofs plus host-scale overlay passed. Logs in index/.
No warm header reads in 10k scale test. On 8300 x 22k fixture cold 9.846s,
1000 warm 14ms total and 2000 appends one reread. Native metadata cost
remains proportional to loaded IDs and fallback files. Package, full Ruby,
lifecycle VM, composed profile race and activation follow review.

## Findings under verification

For the proposed cluster gap, finalize_locked! invokes
quiesce_and_require_idle!(archive: true) at dev-session:3337 which calls
ensure_archive_conversations_ready! at 11472 after cluster release and
before checkout removal. Both tests injecting a conversation during cluster
release passed. The checkout survives the conflict and retry succeeds.
No additional check is needed at that boundary. The fallback change is
an in-flight revision that invalidates stale metadata on any fallback
refresh. Before and after tests reproduced and verified same-ID, same-name
replacement for plain and compressed fallback. No protocol change.

The actual correction also tests in-place edits. Both plain and
compressed cases passed. Watch creation errors now join the coverage
failure and the guide links to the registered home. The reviewer
withdrew the cluster finding. Final runtime series 18e145969d2e600391eb492b034bf10f84026770
and c16cc4a87269cc74faa48b687d4a1826b68b5f43 above 15aa40893cc33ca51b040e93d43c0306aaf36599. Reviewed
range to final range in index/remediation-range.log. Only those narrow
fixes, regression tests and link, no design changes. The same two consumer
pins were regenerated rather than retaining intermediate commits.
Workspace master added one more unrelated tracking record at 4d62db330d23ffcb0c103ff1fa594a83569cb88b
and git range-diff proved the prior workspace pin rebased exactly before
regeneration. Latest workspace pin 0c3a6dcb3e251c14afea1de04374bdd7d4711fe6.
7d78a60c611d32f1023b9685b53ee6238d0c99e67e079c4c9fb40e9658008672  -
c16cc4a87269cc74faa48b687d4a1826b68b5f43 archive: check tracking-only conversations before cleanup
18e145969d2e600391eb492b034bf10f84026770 codex: share saved conversation scope across archive checks
827b21d1a1d2c7c5d94aa1e70396831016e4a36c27677c0d2d1a40860988966b  -
71c8a24f1373e1792a78066b6bedff065cbfd07d inputs: set devWorkspace to c16cc4a8
364977f9c3da5fe730d52e5fa5e4b8e55f9a6d80399ba0ff3ea107c08b7e780a  -
0c3a6dcb3e251c14afea1de04374bdd7d4711fe6 workspace: select the shared saved conversation reader
