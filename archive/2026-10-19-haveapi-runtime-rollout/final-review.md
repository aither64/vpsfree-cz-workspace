# Independent final review: recorded runtime adoption pins

No Blocking or Important findings in the exact committed changes reviewed below.
The content and whole-branch history review is accepted for these recorded bases.
This is not deployment readiness: the live deployment baseline advanced during
review, and the current candidate must be refreshed before admission.

## Reviewer and scope

- Standalone native collaboration identity: `/root/runtime_adoption_review`.
  The trusted launch used `fork_turns: none`, model `gpt-6-astra`, reasoning
  effort `xhigh`; `collaboration.list_agents` confirmed that identity running.
  This tool exposes no separate native UUID or settings readback. None is inferred.
- Selection: installed `default_development_team = lead_reviewed`, role
  `reviewer`, prescribed read-only access. The live same-session roster is null.
  The reviewer changed no source; this report is the only authored file.
- `dev-session current` and both environment markers independently matched
  `2026-10-19-haveapi-runtime-rollout` and
  `/home/aither/workspace/ai/vpsfree.cz`.
- Overall risk: high, because system/profile ordering, retained coordination
  state, deployed behavior and release obligations are involved. Reviewed all
  four mandatory lanes: general, architecture/repetition, scope/proportionality,
  risk/compatibility, after reading their references and applicable procedures.
- Inspected own records/worktrees, selected installed package and its guides,
  canonical published Git source and public coordinator status. No foreign
  records/worktrees/team inspection, foreign contact, source mutation, build,
  deployment, integration or session lifecycle action was performed.

## Exact history and migration conclusions

| Repository | Base | Head | Complete series |
| --- | --- | --- | --- |
| workspace | `06953f5f3e39b47a1c11569bc05c31f324ac78ae` | `43697edd328be64fd97f35b145d903ba96ed33d1` | One commit: `runtime: adopt repository-shell Ruby correction` |
| vpsfree-cz-configuration | `0067299ab9739f522fec0780cda98649ae630406` | `f34b53db6129d3de321ffeecfac125a399c0157d` | One commit: `inputs: update devWorkspace to ea3f9d36` |

Independently enumerated both complete series, merge bases and final diffs.
Workspace changes only `flake.nix` and `flake.lock`; configuration changes only
`flake.lock`. Both worktrees were clean and both base-to-head `git diff --check`
commands passed.

Each branch contains one final runtime dependency-update stream and one owning
commit. There are no repeated pin updates, superseded approaches, fixup commits
or unused compatibility paths to consolidate. Joining the direct nested URL
with its generated lock is one logical workspace change. The configuration
commit preserves confctl's generated changelog as required.

**No migrations in either branch.** There is no migration version whose merge,
release, deployment or external-consumer provenance needs preservation. There
are no transitional migrations or schema-history corrections to make.

## Content, preservation and lane conclusions

An independent semantic comparison confirmed that only workspace lock node
`dev-workspace` and configuration node `devWorkspace` change. All other nodes
and the runtime nodes' input edges remain identical. Both select published
`ea3f9d36397e8c2c846bd456e51385d73a3a358a` with the same content hash. The nested
override, extension `767dfd587e346168e1443e65ccdb67ce748f3fe3`, sibling inputs and
follows paths are preserved. Channel `dev-workspace` maps role `devWorkspace`
to the configuration input consumed by aitherdev. The configuration selects
the host module; the workspace composes the user-profile application.

Independently compared all 501 tracked files of published runtime
`6ab3b48f57981f4358094b47cac1ba724c458396` against the recorded selected-package
source `/nix/store/i5nqmglmzr0v80hq10cb5ibr0xrk6ccw-source`: zero differences.
Recomputed range-diff: deployed lifecycle commits `10eccec` and `6ab3b48`
remain patch-equivalent as `f57beef` and `ea3f9d3` after the Ruby fix.

The selected-to-candidate runtime delta contains only
`libexec/workspace-coordination-execution.rb`, focused coordinator tests and
`docs/coordination.md`. The functional change invokes `ruby` from the initialized
repository shell rather than the coordinator's absolute Ruby interpreter.
The surrounding environment filtering/restoration and prepared hook artifact
contract remain intact. It introduces no persisted-format or coordinator schema
change. The focused tests explicitly distinguish shell-selected Ruby and retain
failure/environment-restoration assertions. Supplied upstream review, tests, CI
and real cross-Ruby evidence are recorded separately in `parent-evidence.json`;
they do not substitute for this rollout's exact composed build and activation.

No new abstraction, duplicated policy or unrelated behavior was added by these
pins. The ownership and dependency direction remain appropriate. Existing
workspace deployment and configuration aitherdev operations guidance covers
this workflow; an additional reusable documentation change is unnecessary.

## Remaining gates and build recommendation

1. **Refresh the preservation baseline before any deployment admission.** During
   review, public ledger revision `4274` showed browser reservation
   `90fb300f-69f5-41e4-a04a-7762125cd713` held and machine job
   `97db0a42-d002-417c-8383-730a06892662` running with configuration `1c7bce32`
   and runtime `987a01b1`. The earlier lifecycle reservation had released.
   The reviewed `ea3f9d36` candidate does not prove preservation of this incoming
   browser deployment. Inspect its settled public frontier and then-selected
   package, choose a published successor preserving that behavior and the Ruby
   fix, and apply the required equivalence certification or affected review.
   Do not bypass the reservation or inspect/contact its owner.
2. **Refresh workspace master before readiness or integration.** At the remote
   check, workspace master was `f95413431bcff60fd087399a54aeba8a475837b6`, beyond
   the reviewed base. Its changes include lifecycle runtime pins and substantive
   deployment/lifecycle/coordination documentation, not merely tracking records.
   Preserve those changes in the refreshed branch and recheck its complete
   series. The public commits are `77cb45b0` (`inputs: select lifecycle lock
   reliability runtime`), changing `flake.nix` and `flake.lock` to runtime
   `6ab3b48`, and `afead613` (`workspace: document machine release after archive`),
   changing `docs/agent-instructions/deployment.md`,
   `docs/agent-instructions/lifecycle.md` and `docs/coordination.md`.
   Configuration master remained `0067299a` at that observation.
3. **Defer the old candidate's long builds.** Building these `ea3f9d36` package
   and system outputs now would provide historical verification or cache warming,
   but cannot establish final rollout acceptance after the incoming browser
   update. Prefer selecting and reviewing the preservation-safe final candidate
   first, then run exact package/check/system builds through the required utility.
   Verify installed catalog, adapters, contracts and site metadata against the
   then-selected package. Configuration artifacts must bind the exact final
   commit because confctl embeds `self.rev`.
4. **Obtain explicit named integration approval before admission.** Deployment
   approval is recorded, but workspace/master and configuration/master approval
   is absent. Do not derive it from this review. Refresh comparisons and checks
   before authorized integration. This session owns exactly those two repository
   registrations; it does not own the runtime, extension or codex-web sources.
5. **Reprove normal finish against exact final inputs.** Fresh SSH remote checks
   during review proved current unowned pins integrated: runtime `ea3f9d36`,
   extension `767dfd58`, and codex-web `c064ce09` each equaled its canonical master.
   Both owned feature heads remain unmerged. These proofs establish feasibility
   for the recorded candidate, not future pins or release authorization. Normal
   finish still requires exact final owned heads and actual deployed unowned
   inputs integrated, settled jobs, unchanged live identities and explicit
   deployment/review acceptance.
6. **Execute and verify the supported ordered transition only after those gates.**
   Use system switch then dependent profile activation without reboot under one
   reservation; verify exact system/profile/package identities, coordinator
   adoption, portal/router availability and Codex/tmux continuity. Preserve and
   reconcile original uncertain attempts. Leave the session open.

The lead should also reconcile the opening state summary and phase checklist
with this review and the changed public queue; they still describe initial
investigation despite the later implementation/review entries.
