# Relevant KB contract updates

Status: sufficient settled brief, ready for implementer0 under the lead's
conditional release. Architect0 owns this file; lead owns plan/state and
allocation. No design blockers remain. This is an instruction-only change.

## Finding and decision

Keep the vpsAdmin pin: it selects reproducible inputs for documentation checks,
capture clusters and managed-page runtime tests. Stop advancing it merely
because a vpsAdmin feature exists or changes an unrelated visible detail.
Assess relevance before creating or modifying a contracts branch.

A pin-only update can be useful when intentionally qualifying a new dependency
baseline or making affected captures/runtime tests exercise changed vpsAdmin
behavior, even when page text and PNGs remain unchanged. Such an update needs
a stated consumer/reason and relevant verification. A newer SHA alone is not
that reason, and updating metadata alone does not prove a running system or
an existing screenshot used the new source.

## Canonical evidence

Read-only inspection used canonical repository objects, without other sessions'
files or transcripts. These are inspected local origin/master snapshots, not
a claim of freshly fetched remote state:

- Workspace: `1f4bfc45923691ef3ad473a3c4d44564fb0d9892`.
- vpsAdmin: `ddfc1510b31c5023205f36deb52b47813c86d28a`.
- vpsfree-kb-contracts: `cd939375d64870264f2a934125001326699771e7`.

At that contracts revision:

- `flake.nix:5,46,70,191,234,275` selects vpsAdmin
  `8df386afd5c32d8c03589fa4bd60f77509780a90`, passes it to the cluster and
  page-test framework, and exposes its source to the semantic checker.
- `tools/check-contract.rb:64-83,105-161,226-245` supports an explicit
  `--vpsadmin-source`, checks navigation/capture revision agreement, compares
  bilingual labels and source fingerprints, and reports affected pages/captures.
- `tools/check-page-contract.rb:230-251` requires page revisions to match
  locked vpsAdmin/vpsAdminOS and the capture revision; it also checks the
  runtime workflow's OS revision.
- `runner/capture.cjs:16-22,43-74` requires inventory, lock and immutable source
  agreement and verifies the live cluster before fixture/capture work.
- `tests/suite/kb/kvm.nix:640-663,1909-1924` provisions a VPS through vpsAdmin
  and runs against the pinned source. Relevance therefore includes backend
  behavior and fixture/runtime dependencies, not only WebUI labels.
- `.github/workflows/check.yml` runs source checks on pushes;
  `.github/workflows/page-runtime.yml:4-22` selects runtime work for pin/registry
  paths and also schedules it weekly. Gratuitous pin changes can trigger real
  additional verification work. No CI redesign is necessary for this policy.
- Commit `cd939375d64870264f2a934125001326699771e7` changes only `flake.nix`,
  `flake.lock`, and the three revision fields. Its explanation explicitly says
  the removed administrator-only perex never appeared in member screenshot
  fixtures. This is a concrete assessment-without-automatic-pin example;
  it does not establish that all administrator changes are irrelevant.
- Commit `c064b4fe87d66486c5eb8f43cb278a464d8574ab` also changes navigation,
  KB annotation bindings and incident fixtures: a contrasting relevant update.

The direct overbroad trigger is contracts `docs/webui-change-workflow.md:3-7`
followed by unconditional pinning at `:35-52`. vpsAdmin
`docs/agent-instructions/localization.md:11-16` repeats the pin-first direction
and uses the old `vpsadmin-kb-captures` repository name. Workspace project/KB
guidance and both repository AGENTS files route to that workflow.

## One implementation package

Owner: **implementer0**, complete instruction edits, quick checks, commits and
evidence under the lead's assigned worktrees/index windows. Same-session peers:
architect0 for routine technical clarification, lead for scope/ownership,
reviewer0 for later independent final review. Dependencies are satisfied by this
brief and the lead's release; no runtime or application implementation is needed.

Use the following five files, with small routing changes and one authoritative
policy in the existing workflow:

| Repository / file | Deliverable |
| --- | --- |
| workspace `docs/agent-instructions/projects.md` | Explain the relevance assessment, include affected API/runtime consumers, and link to the canonical policy without reproducing its full decision procedure. |
| vpsadmin `AGENTS.md` | Route relevance assessment for visible WebUI changes and affected KB/capture/runtime dependencies; distinguish assessment from an obligatory contracts edit. Preserve API/client and testing routes. |
| vpsadmin `docs/agent-instructions/localization.md` | Replace unconditional pin-first wording with assessment-first routing; correct the directly related workflow pointer to `vpsfree-kb-contracts`. Preserve translation/mail rules. |
| vpsfree-kb-contracts `AGENTS.md` | Align its workflow trigger and explain that unrelated vpsAdmin changes do not require a contracts update. Link to the authoritative criteria. |
| vpsfree-kb-contracts `docs/webui-change-workflow.md` | Add applicability/decision guidance before pinning; make pinning and later capture/page/publication stages conditional on actual work and make the completion checklist cover an assessed no-change outcome. |

Workspace `AGENTS.md`, `docs/agent-instructions/knowledge-base.md` and the
contracts README already route to the canonical workflow without imposing a
separate unconditional pin update; leave them unchanged. Do not repair unrelated
legacy schema examples or documentation. No pin, lock, registry, screenshot,
application, checker, test, workflow, runtime or deployment changes in this package.

## Policy and protected invariants

1. Assess every visible WebUI change for documentation impact. Also assess
   backend/API/runtime changes when they can affect KB claims or commands,
   captures, fixture preparation, or managed-page tests. Path names and a green
   vpsAdmin test suite alone do not decide relevance.
2. Relevant effects include documented labels/routes/semantic landmarks,
   navigation annotations (including pages outside the managed-page subset),
   rendered values/layout/screenshots, page claims/executable examples, and
   API/CLI/runtime behavior or dependencies consumed by fixtures/tests/captures.
   Missing existing coverage is not proof of no impact: consider whether the
   feature requires a new documented path, claim or capture.
3. If assessment finds no relevant effect and there is no intentional dependency
   qualification, record a brief reason in existing session/change evidence and
   leave contracts and its pin untouched. Do not create a pin-only companion
   branch as a routine vpsAdmin completion requirement.
4. If relevance is uncertain, inspect the affected bindings/consumers; an existing
   semantic check with `--vpsadmin-source` may provide diagnostic evidence without
   changing committed pins. Identify the source revision used. Such a check does
   not qualify captures, page runtime behavior or visual-only changes, and a
   green check is not sufficient proof of no impact.
5. When actual contracts work or an intentional dependency qualification needs
   the new source, preserve the existing five-file exact-revision synchronization,
   publication-before-fetch requirement and immutable revision rule. Review the
   relevant intervening changes from the previous pin, not just the latest feature.
   Retain vpsAdminOS/input compatibility constraints. A deliberate pin-only refresh
   must name what it qualifies and run the relevant existing checks.
6. Preserve semantic IDs, meaningful fingerprint review, bilingual page/capture
   handling, visual inspection for CSS/layout drift, immutable capture provenance
   and running-source verification. Do not relabel old media as newly captured.
   Run affected runtime tests when qualifying runtime behavior; source checks
   alone cannot establish that behavior.
7. Page/capture/publication work follows its actual impact. A relevant contract
   change does not by itself require a wiki content edit or production release.
   Preserve all existing reconciliation, staging ownership, exact release and
   direct production-approval requirements when those stages apply.

No persisted data, API/protocol interface, deployment order or compatibility
behavior changes. Recovery is an ordinary correction/revert of the instruction
commits in owned feature branches; this package authorizes no deployment,
integration, lifecycle operation or peer mutation.

## Acceptance, checks and evidence

Quick checks: review the five-file factual diff and links, run `git diff --check`
in each owned worktree, and run required repository hooks. Search the relevant
instruction entry points for remaining unconditional pin-first wording and for
the obsolete workflow repository pointer. Do not replace intentional historical
schema identifiers elsewhere. This is prose-only: do not add tests or manually
run captures/VM suites to prove instruction wording.

Confirm the instructions give these outcomes:

| Example | Required outcome |
| --- | --- |
| Internal refactor/instruction-only edit with no affected consumer | Brief no-impact rationale; no contracts edit or pin bump. |
| Unrelated administrator presentation change | Assess member and administrator documentation/consumers; no automatic pin update. |
| Documented navigation label/route or semantic ID change | Relevant contract checks, synchronized pin where needed and review affected bilingual bindings. |
| CSS/layout change affecting an existing screenshot with green semantic checks | Relevant capture review/regeneration; green fingerprints do not waive it. |
| API/default/permission change used by fixture setup or a page runtime test | Relevant consumer assessment and appropriate runtime qualification even without WebUI edits. |
| New feature needing documentation but absent from current registry | Assess/add required coverage; absence is not an exemption. |
| Deliberate runtime/dependency refresh with unchanged prose/images | Pin-only update allowed with a concrete qualification reason and applicable verification. |

Deliver exact base/head ranges, changed paths, quick-check results, remaining
limits and a no-migrations/history conclusion to the lead. Independent final
review follows committed changes and passing quick checks. Existing hosted CI
may run on branch publication; observe it under normal workspace policy, without
changing CI selection or claiming unrun runtime verification. No longer manual
test batch is justified by this instruction-only diff.

Investigation limits: source/history inspection only; no builds, contract checks,
runtime tests, production KB reads/writes or new remote freshness proof were run.
Implementation must confirm its actual base files still match these policy
assumptions. Unrelated existing documentation inconsistencies remain out of scope.
