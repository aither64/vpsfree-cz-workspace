# Reusing test evidence after a rebase — proposal

Accepted design, 2026-12-07. User subsequently authorized implementation with
“ok, make the change”; integration and deployment remain unauthorized. Owner:
`architect0`; lead owns package release, acceptance and plan/state/portal.
The audit below inspected workspace HEAD
`1f05a289c395f79a815d7e126ef1bf944a28e91f` and the installed skill paths below.
The initial proposal changed no active instructions or CI. The implementation
brief at the end now defines the authorized source changes.

## Finding and smallest change

Allow the lead to accept earlier successful behavioral tests after assessing the
rebase case by case, with quick verification on the final head. Fresh, normally
fast GitHub-hosted checks continue as usual. Focus reuse and capacity decisions
on costly integration workflows using scarce self-hosted runners: select the
runs/jobs supplying needed evidence without keeping both costly rounds by default. An older nearly finished run may be the better
choice, and a redundant newly triggered run may be canceled, including on the
current feature-branch head. A changed SHA alone decides neither validity nor
cancellation. This is an instruction clarification, not a reuse algorithm,
certificate, new approval step or scheduling mechanism.

Two workspace procedures own the core change. One sentence in the separately
packaged review skill needs alignment to avoid an apparently universal exact-input
requirement. Keep independent review, required hooks/status checks, integration
approval and exact-final-head delivery rules intact.

## Current rules and conflicts

Line numbers refer to the inspected versions; ranges identify the whole rule.

| Source | Current rule and implication |
| --- | --- |
| `docs/agent-instructions/verification.md:96-102` | Repeat checks for relevant input changes, unresolved failure or an unrun required check; preserve evidence within its actual scope. Already supports proportional reuse, but does not explain rebases. |
| `docs/agent-instructions/verification.md:217-220` | Orders cancellation of older same-branch workflows and prohibits canceling current-head workflows. Both restrictions conflict with choosing the useful round under runner pressure: an applicable nearly finished old run can be preferable to the newly triggered duplicate. |
| `docs/agent-instructions/git.md:75-81` | Patch-equivalent rebases can retain integration approval; check with range-diff/patch IDs and rerun checks/CI “as appropriate.” Clarify that phrase by linking verification policy. |
| `docs/agent-instructions/verification.md:14-17`; `:96-98` | Exact reusable Nix/Ruby verification requires derivation/input receipts and complete shard coverage; tree equality alone is insufficient. Preserve this stronger exact-cache claim. |
| Installed `mandatory-change-review/SKILL.md:112-121` | Certified mechanical review reuse has its own restrictions; the final sentence broadly says verification reuse requires exact derivation/input identities. Distinguish exact cached proof from accepting earlier behavioral evidence. |
| Installed `dev-session-monitor/SKILL.md:18-27`, `:79-88`, `:110-124`, `:193-197` | Observations bind a run, attempt and tested SHA; canceling a monitor does not cancel the remote run. Compatible with preserving an older run; no edit needed. |
| `docs/agent-instructions/commits.md:24-39` | Hooks are mandatory; selected tests do not replace them. The proposal grants no bypass. |
| `docs/agent-instructions/git.md:58-81`, `:203-221`, `:241-248`; `docs/agent-instructions/sessions.md:144-164` | Integration approval, independent history/migration review and exact final-head integration remain separate obligations. Earlier test evidence does not satisfy these by itself. |

`docs/agent-teams.md:372-393` also encourages reuse within proven scope while
retaining final acceptance checks. No change to AGENTS.md, team prompts, monitor
policy or lifecycle rules is necessary. No repository-specific required-status
configuration was inspected; actual enforcement must be checked in each case.

## Suggested wording

In `docs/agent-instructions/verification.md`, add after the proportional-check
rule at lines 96-102:

> After a rebase, the lead may accept successful earlier costly integration tests
> as evidence for the rebased branch when intervening changes do not affect what they
> establish. Assess this case by case: inspect feature-patch equivalence and the
> baseline changes, including relevant dependencies, shared code, build/runtime
> configuration, fixtures and test workflows. A clean rebase or disjoint file
> paths alone does not establish that the changes are unrelated.
>
> Run applicable quick checks on the final head and rerun tests covering changed
> or uncertain behavior. Repeat a long suite only where needed to resolve that
> risk or satisfy an explicit requirement, rather than solely because the SHA
> changed. Failed, incomplete or missing results cannot count as passing evidence.
> In the existing verification record, briefly identify the old/new base and
> head, the reused run/attempt or command and result, why it still applies, the
> final-head checks and any remaining gap. No separate certificate or approval is
> needed for this assessment.
>
> Keep earlier results attributed to their tested SHA; accepting them as evidence
> does not make CI green on the current SHA. Required current-head checks,
> repository rules and hooks still apply; do not bypass or fabricate their
> status. Exact cached Nix verification and retained automated recovery workflows
> keep their required derivation/input receipts. Test-evidence reuse does not
> grant review reuse, integration approval or lifecycle completion.

Replace `verification.md:217-220` with:

> Let fresh GitHub-hosted checks run as usual; their normally low cost is not the
> optimization target. Before rebasing or pushing into costly self-hosted
> integration workflows, assess needed coverage, existing runs, remaining work
> and runner pressure. Batch or defer unnecessary mechanical refresh pushes only
> where this avoids costly integration duplication, while keeping substantive changes
> published at the required cadence and honoring requested publication. Do not
> hide changes or use CI-skip markers or other gate bypasses. Final integration
> still requires a current target and applicable final-head checks.
>
> Choose the self-hosted integration runs/jobs supplying needed evidence; do not
> keep duplicate costly rounds by default. When an older run still applies and is
> close to finishing, preserve it and cancel redundant newly triggered work,
> including queued or running workflows on the current feature-branch head, if
> justified reuse covers their purpose and no required current-head coverage is
> lost. Prefer the new run for coverage whose relevant inputs changed or that
> must run on the current head. Decide case by case using coverage, remaining
> cost and runner pressure; elapsed investment alone is not a reason to keep a
> run. Preserve distinct valuable diagnostic work when its benefit justifies the
> capacity, rather than assuming either the old or the new run always wins.
>
> This permission covers only authorized costly integration runs for the session's
> feature branch, not other branches or default-branch push CI. Job-level cancellation depends on
> provider support. If a redundant long suite shares a run with needed checks,
> preserve that run or first secure those checks through another permitted path;
> required status contexts must still be satisfied. Retain useful results and
> briefly record the selection/cancellation reason in existing evidence. Keep
> each retained run's exact run/attempt/SHA observation and assess reuse on actual
> results. Monitor cancellation and remote workflow cancellation are separate.

In `docs/agent-instructions/git.md:77-79`, replace “re-run checks and CI for the
new head as appropriate” with “apply the verification procedure's case-by-case
rebase evidence policy, including quick checks on the new head.” Preserve the
surrounding approval/equivalence conditions.

In the canonical **vpsfree-dev-workspace** repository
(`git@github.com:vpsfreecz/dev-workspace.git`), clarify
`skills/mandatory-change-review/SKILL.md:121` as:

> Exact cached verification requires the prescribed derivation and input
> identities. Acceptance of earlier behavioral test evidence follows the
> applicable workspace verification policy and creates no review exemption;
> retained automated equivalence and recovery contracts remain unchanged.

This skill belongs to the vpsFree extension, not the generic runtime. Its source
README identifies ownership at lines 21-27 and export at line 77. The inspected
installed copy resolves to
`/nix/store/rgxvfasyrf05m0xam39qiy26dv6w5f71-source/skills/mandatory-change-review/SKILL.md`.
Any later edit belongs in source, followed by ordinary package delivery; never
edit an installed store copy. The monitor skill inspected was
`/nix/store/kvxw95c7dbvv9kz1m5wmzpw1s6hw7jcs-source/skills/dev-session-monitor/SKILL.md`.

## Applying the rule

- **Nearly finished self-hosted integration run:** run A on old head H is
  nearly done when a rebase produces H2 over prose changes that are not consumed
  by its build/tests. Confirm patch equivalence and that input relationship,
  assess runner pressure and A's remaining work before pushing. If a mechanical
  refresh push can safely wait, batch it with the next needed publication. If H2
  is pushed and starts duplicate self-hosted integration run B, keep A and cancel
  B when permitted. Let fast GitHub-hosted checks run normally on H2 and preserve
  all required statuses. Do not keep
  both rounds merely because B is newer. If A succeeds, accept its long-test
  scope; if current-head coverage is required or inputs changed, select B instead
  and cancel obsolete A. Pending A remains pending evidence; failure requires
  investigation, never an assumed pass.
- **Disjoint files, shared impact:** a lockfile, compiler, common helper, runner
  image, workflow selection or fixture changed. File separation does not justify
  reuse. Rerun the affected coverage; run the full suite if that is the smallest
  faithful way to resolve uncertainty. Conflict resolutions or substantive edits
  likewise need affected checks and any review required by existing policy.
- **Partial relevance:** retain passing unaffected jobs, investigate failures and
  rerun the affected jobs. Identify the coverage actually reused; do not turn
  partial job success into a successful aggregate workflow or incomplete matrix.

A concise existing-record entry can say: “H/base B → H2/base B2; range-diff
unchanged; baseline prose unused by build/tests; run URL + attempt/jobs passed
on H; selected self-hosted integration A for short remaining work under runner
pressure, duplicate integration B canceled; H2 hosted/quick checks passed;
long tests accepted for scope X; H2 integration CI canceled/not run/pending as
applicable; enforced gates satisfied or still pending.” Use actual revisions,
commands and results. Exact Nix receipt fields remain necessary only where that
kind of proof is claimed or required.

## Boundaries and acceptance

The tradeoff is judgment about indirect coupling and environment drift; when it
cannot be justified, rerun the affected coverage. Runner starvation makes keeping
both useful-looking rounds costly; select sufficient coverage using remaining
work and capacity, without a deterministic schedule or runner-label rule. Do not
suppress pushes to avoid cheap hosted checks. Workflow-level
`cancel-in-progress` may cancel the older run as soon as the push arrives, before
an agent can choose; instructions alone cannot prevent that. Assess it before
pushing and defer only unnecessary refreshes when publication permits. Changing
workflow concurrency is separate implementation scope. No such configuration was
changed or audited here.

This design changes no API, persisted state, deployment, recovery mechanism or
machine-release proof. All final heads must still meet ordinary integration and
lifecycle rules. The initial recommendation was checked by source comparison and
a wording/conflict pass without CI or review; source implementation now follows
the bounded brief below. The session remains open.

## Implementation and verification brief

**Release status:** relevant contracts are settled; sufficient for lead release
as one package to `implementer0`. No open design blocker or parallel package.
User approval covers implementation, not integration or deployment. `architect0`
owns only this design and is available for routine clarification; lead owns
plan/state/portal, allocation, acceptance and independent review invocation.

| Repository / source worktree | Implementer-owned files and deliverable |
| --- | --- |
| Workspace / `worktrees/2026-12-07-rebase-test-result-reuse/workspace` | `docs/agent-instructions/verification.md`: add scoped reuse policy and replace old-only cancellation rule. `docs/agent-instructions/git.md`: link the rebase check requirement to that policy. |
| `vpsfree-dev-workspace` / `worktrees/2026-12-07-rebase-test-result-reuse/vpsfree-dev-workspace` | `skills/mandatory-change-review/SKILL.md`: clarify exact cached verification versus earlier behavioral evidence, preserving independent review and retained recovery contracts. Canonical remote: `git@github.com:vpsfreecz/dev-workspace.git`. |

`implementer0` owns worktree/branch creation and registration, source edits,
applicable checks/hooks, commits, feature pushes, evidence and follow-up fixes
for both repositories. Use the initiative branch name subject to repository
rules. Keep shared workspace master unchanged by feature edits. No repository
merge claim is needed. There are no conflicting file owners; sequence each
repository's index/commit/rebase operations normally and preserve unrelated work.
Read the actual repository AGENTS.md and applicable routed procedures before
worktree operations or edits; derive commands/hooks from that repository. Inspect
the current target and source skill, and report a material departure from the
audited contract rather than expanding the package. Existing guidance can be
reused while unchanged. Implementation needs no installed-package mutation.

**Acceptance:** implement the settled wording above, with concise editorial
adjustments permitted while preserving these boundaries:

- Fresh, normally fast GitHub-hosted checks run as usual. The optimization is
  costly self-hosted integration coverage, assessed case by case rather than
  through an automated path/runner-label algorithm.
- Before refresh pushes, consider required coverage, remaining work and scarce
  capacity. Preserve an applicable nearly finished integration run and cancel a
  redundant new integration run, including on the current feature head, when
  justified. Prefer the new run for changed inputs or required current-head
  coverage. Do not keep both costly rounds by default or use sunk time alone.
- Respect publication cadence; no general push suppression to save cheap hosted
  work, CI-skip markers, forged statuses or hook bypass. Cancellation stays on
  authorized feature-branch runs; retain the provider/job and mixed-run limits.
- Attribute evidence to its actual SHA/run/attempt and retain pending/failure
  distinctions. Quick final-head checks, required statuses, exact cached-input
  receipts, independent review, integration approval and exact-head delivery
  remain separate obligations. One concise existing-record entry suffices.

**Checks and evidence:** this is three Markdown instruction edits, with no code,
workflow, schema, migration or generated artifact change. Use applicable existing
Markdown/instruction checks, link/anchor inspection, `git diff --check`, and the
repository's declared hooks; add no tests or testing mechanism. Check the final
cross-file wording for the acceptance points above, including the example where
old self-hosted integration A finishes, duplicate B is canceled and fresh hosted
checks pass on the new head. The skill must not introduce a review exemption.
Record each actual command/result or explicit non-applicability. All intended
source changes must be committed and quick checks pass before the lead invokes
mandatory independent final review. Follow local required CI after publication;
do not start a long build/integration campaign merely for these prose changes.
If a repository explicitly requires a longer check, report its purpose to the
lead for normal sequencing/monitoring rather than bypassing it.

Supply both repository/worktree/branch/remotes, exact base and final head SHAs,
complete base-to-head commit series and diffstat, changed files, commands/results,
feature-push proof and known gaps. Include whole-branch history disposition and
an explicit no-migrations conclusion; consolidate obsolete unmerged iterations
before final review. A focused instruction commit per repository is sufficient.
Lead accepts the packet and coordinates review; fixes stay with `implementer0`.

**Packaging and recovery:** workspace instructions are source changes in their
feature worktree until separately approved integration. The extension skill is
packaged source: its eventual rollout follows ordinary package selection and
compatibility procedures, but this package neither edits installed/store copies
nor builds/deploys/selects a new package. No runtime mechanism, certificate,
scheduler or configuration change is included. Before integration, corrections
are ordinary feature-branch edits; do not rewrite a merged default. No deployed
state needs rollback. After review and required checks, publish readiness with
any remaining CI/approval limits; do not merge, deploy or close the session.

