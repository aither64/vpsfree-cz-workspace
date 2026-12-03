# Final review packet: relevant KB contract updates

Status: intended five-file deliverable committed, quick checks passed, and all
three feature heads published and verified by `git ls-remote`. Lead accepted the
deliverable; [independent final review](review.md) found no issues at the original
ranges. User approval now covers workspace, vpsadmin and vpsfree-kb-contracts
integration into master; lead owns claims and all final integration drivers.
The latest bounded preparation/refresh is recorded below.

## Request and acceptance

Avoid automatic vpsfree-kb-contracts pin-only updates during unrelated vpsAdmin
work. Assess visible WebUI changes and affected KB/API/runtime consumers first;
record a brief no-impact reason in existing session/change evidence and leave
contracts untouched when irrelevant. Relevant artifacts/tests and deliberate
consumer qualification retain synchronized exact pins, verification, provenance,
bilingual handling and existing publication controls.

The architect's accepted [design](design.md) defines the seven acceptance examples.
[Plan](plan.md) and [state](state.md) remain lead-owned. This packet is maintained
by implementer0; no coordination commit was made for it.

## Repositories, exact ranges and complete feature history

All branches: `2026-12-02-contracts-update-guidance`.
All worktrees: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-02-contracts-update-guidance/<repository>`.

- **workspace (current refreshed range)**: `1157c931f82d23bab4c53d4768109f0de58ebcce..1ebd3e4f4b42eb96a556aaf12e411e17e1cfc415`.

```text
1ebd3e4f4b42eb96a556aaf12e411e17e1cfc415 instructions: assess KB contract relevance before updates
```

```text
docs/agent-instructions/projects.md | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)
```

- **vpsadmin**: `ddfc1510b31c5023205f36deb52b47813c86d28a..26f577873875f5c402d0b665467b5c3f81421fa5`.

```text
26f577873875f5c402d0b665467b5c3f81421fa5 docs: assess KB impact before updating contracts
```

```text
AGENTS.md                               | 11 ++++++-----
 docs/agent-instructions/localization.md | 15 +++++++++------
 2 files changed, 15 insertions(+), 11 deletions(-)
```

- **vpsfree-kb-contracts**: `cd939375d64870264f2a934125001326699771e7..80dcb9796fe94d11136646cc951420aba860178b`.

```text
80dcb9796fe94d11136646cc951420aba860178b docs: make contract updates depend on documentation impact
```

```text
AGENTS.md                     | 10 +++---
 docs/webui-change-workflow.md | 80 +++++++++++++++++++++++++++++++++++--------
 2 files changed, 72 insertions(+), 18 deletions(-)
```

Workspace initial registration/comparison base is
`9f2f70da37eb34f9d0b5d0531686917add13489d`, the fetched origin/master. Final
original feature review base was shared master/initial-plan commit
`1f4bfc45923691ef3ad473a3c4d44564fb0d9892`. Rebasing onto shared master changed
workspace feature head `0782cd848` to `f54131279`; `git range-diff
9f2f70da37eb34f9d0b5d0531686917add13489d..0782cd848
1f4bfc45923691ef3ad473a3c4d44564fb0d9892..f54131279` reports equality.
At original review time the inherited origin/master-to-shared-master interval
contained only preexisting
coordination changes under work/ and archive/. Those ancestors were preserved;
no unrelated dirty records were staged. The full published ancestry can be
inspected with `git log origin/master..HEAD` in the workspace worktree; the
one-commit feature range above isolates this package from that baseline.

Final diffs are available directly with `git -C <worktree> diff <base> <head>`
using the exact ranges above. The original three portal comparisons were captured.
The latest refreshed supported capture succeeded at base
`a216d51c9ddc390fcddafc6b1574012dac00b76e` and head
`1ebd3e4f4b42eb96a556aaf12e411e17e1cfc415`. It includes inherited coordination
commits; the exact one-commit feature range above excludes that baseline.

Each repository has one logical instruction-policy commit; routing edits stay
with the policy they support. No obsolete approaches, fixup commits or unused
compatibility paths remain. No migrations, schema changes, releases, deployments
or external migration consumers exist in these feature ranges. No repeated
pin/dependency/channel/input/generated-artifact update streams exist: no pin,
lockfile, registry, screenshot, runtime, checker, test or CI content changed.
No consolidation or retained-intermediate-update exception is needed.

## Workspace freshness refresh after final review

Original reviewed workspace range:
`1f4bfc45923691ef3ad473a3c4d44564fb0d9892..f54131279d7695eb51a881aafb1990f97984eac2`.
Reviewer0's no-findings result and original ranges remain in [review.md](review.md).

Selected refreshed shared-master baseline:
`6722bc23f2c2214cb9d902b17e24c073a4ba2100`, parent
`a216d51c9ddc390fcddafc6b1574012dac00b76e`. Fresh `git fetch origin` confirmed the
remote master at that parent. Its only change from the original reviewed base is
the external flake.nix/flake.lock update; the selected shared baseline adds only
three preexisting coordination files beneath work/. No instruction assumptions
changed. Later shared tracking commits are deliberately outside this bounded
refresh, following the lead's instruction; actual integration needs its own fresh
target assessment and approval.

A moving-master race was detected before publication: `git rebase master` selected
6722bc23f after the first baseline read, and a scope assertion against a216d51c
correctly rejected the inherited tracking file paths. A subsequent rebase onto
2eb81292f was already underway when the lead fixed the boundary at 6722bc23f;
the feature alone was then replayed onto that selected exact SHA. No conflict or
substantive edit occurred. Transient heads 6cf4cc313 and 7ce174bdd were never
published and are superseded; neither remains in the final feature series.

Final range:
`6722bc23f2c2214cb9d902b17e24c073a4ba2100..774f2bb0139867a9270eba5f5e33b21d915debfe`.
It contains exactly one instruction commit and one changed path,
`docs/agent-instructions/projects.md` (+5/-3). Equivalence proof:

```text
git range-diff 1f4bfc45923691ef3ad473a3c4d44564fb0d9892..f54131279d7695eb51a881aafb1990f97984eac2 6722bc23f2c2214cb9d902b17e24c073a4ba2100..774f2bb0139867a9270eba5f5e33b21d915debfe
1: f54131279 = 1: 774f2bb01 instructions: assess KB contract relevance before updates
stable patch ID (both): 1e3d589200cafca10ba77cf2631898e19aea6e76
```

Independent bounded checks compared complete old/new diffs and the final
instruction file byte-for-byte, checked exact one-file scope and clean worktree,
validated the workflow pointer/local links, and passed `git diff --check` over
the new exact range. They also proved baseline flake.nix/flake.lock are unchanged
by the feature. These reruns address the changed baseline; prior vpsAdmin/contracts
hook/quick evidence is reused because their inputs/heads are unchanged. Workspace
still has no declared hook framework. No builds, runtime tests or extra CI work
were introduced by the refresh.

Published with the explicit lease
`--force-with-lease=refs/heads/2026-12-02-contracts-update-guidance:f54131279d7695eb51a881aafb1990f97984eac2`;
fresh `git ls-remote` equals final head 774f2bb0139867a9270eba5f5e33b21d915debfe.
Final history has no obsolete feature commits, migrations or repeated update
streams. vpsAdmin remains 26f577873875f5c402d0b665467b5c3f81421fa5 and contracts
remains 80dcb9796fe94d11136646cc951420aba860178b. No affected review lane needs a
rerun for this proven equivalent rebase, as directed by the lead. Integration is
still unauthorized; existing hosted CI stays lead-owned.

Portal evidence gap closed: after three bounded lock refusals with no uncertain
mutation, the lead successfully ran `dev-session worktree capture-comparison
2026-12-02-contracts-update-guidance workspace --as-is`. The saved comparison now
binds base a216d51c9ddc390fcddafc6b1574012dac00b76e to final head
774f2bb0139867a9270eba5f5e33b21d915debfe. The lead accepted the refresh and recorded
its schema-1 equivalent-refresh receipt and independently reconstructed tree
5cfb2f8cd29dfa0aec5906fdc1a846ba18d26907 in [review.md](review.md).

## Integration preparation after user approval

The lead relayed explicit user approval to merge workspace, vpsadmin and
vpsfree-kb-contracts into master. This package prepares targets/environments and
an equivalent workspace refresh only. Lead owns all resource claims, fresh
critical-section checks, merge/push drivers, remote proof and release. No claim,
default merge/push, cleanup or lifecycle action was performed by implementer0.

Read the current installed coordination guide in full from selected package
`/nix/store/q20ay7dmf4mwfsm0ga1i4c8m93dbczz1-dev-workspace-0.2.0`, catalog
`sha256:8fc828c69bd6dde29f268c8fe49e97d9094b3ebbe17d3e08a0563f1ca5f11fa7`,
along with workspace coordination/deployment and affected Git/repository guidance.
The lead owns `dev-session coordination acquire/claim-status/release`; the
workspace-host wrapper is only the guide/status entry point in this package.

| Repository | Prepared target/path | Expected feature | Preparation conclusion |
| --- | --- | --- | --- |
| vpsadmin | Clean detached `integration-vpsadmin` under the session worktree group, initially ddfc1510b31c5023205f36deb52b47813c86d28a | 26f577873875f5c402d0b665467b5c3f81421fa5 | Fresh local/remote feature equality and target ancestry established; preparation released. Lead subsequently integrated, proved remote master equality and released/verified claim 56c599d0-03ac-48be-923d-a205649858b3. No further target mutation by implementer0. |
| vpsfree-kb-contracts | Clean detached `integration-vpsfree-kb-contracts` under the session worktree group at cd939375d64870264f2a934125001326699771e7 | 80dcb9796fe94d11136646cc951420aba860178b | Fresh origin/master and local/remote features match expected revisions; one reviewed fast-forward commit. Target released to lead; no further mutation. |
| workspace | Shared `/home/aither/workspace/ai/vpsfree.cz` master, selected exact baseline 1157c931f82d23bab4c53d4768109f0de58ebcce; no second master worktree | 1ebd3e4f4b42eb96a556aaf12e411e17e1cfc415 | Equivalent refresh published/captured. Remote master at preparation a216d51c9ddc390fcddafc6b1574012dac00b76e. Lead reconstructs/accepts and freshly checks shared target under its claim/tracking lock. |

Absolute target group:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-02-contracts-update-guidance/`.
Project worktrees were created with ordinary `git worktree add --detach` at the
exact fetched targets; feature refs and all unrelated worktrees remain unchanged.
Neither target contained tracked/untracked changes at handoff.

vpsAdmin hook prerequisite proof: common hooks remain installed with no
core.hooksPath override; checkout completed successfully with signature checks
enabled. `ruby` loaded Overcommit 0.71.0 and `overcommit --list-hooks` succeeded
at the detached target with existing trusted configuration/plugin signatures.
All effective PostMerge and PrePush work hooks are disabled by the existing
configuration. Ordinary merge/push therefore need the available Git/Ruby/
Overcommit environment and active framework only; no target API bundle or test
rerun is needed. The feature does not change any hook configuration/source.
Contracts declares no hook framework and has no active hooks. No new setup,
trust bypass or test infrastructure was introduced for either target.

Lead command templates after the exact held claim/fresh checks:

```sh
git -C TARGET merge --ff-only EXACT_FEATURE_HEAD
# Inspect actual hook output before pushing; an exit-zero post-merge failure is not success.
git -C TARGET push origin HEAD:refs/heads/master
git -C TARGET ls-remote origin refs/heads/master
# Lead verifies exact remote head, then releases/verifies its claim immediately.
```

Workspace uses the shared root as TARGET, preserving unrelated dirty paths/index;
claim first, then nonblocking dev-session-tracking.lock. If that lock or freshness
check fails, release ownership before repair. Project targets must remain clean.
No merge command was run in preparation. This is reviewable guidance for the
lead's authorized driver, not a held resource or an assertion of integration.

Second workspace refresh exact range:
`1157c931f82d23bab4c53d4768109f0de58ebcce..1ebd3e4f4b42eb96a556aaf12e411e17e1cfc415`.
After 6722bc23f, the selected shared baseline adds only tracking/archive paths.
The previous review certificate/ranges above and [review.md](review.md) remain
intact. `git range-diff` against the original reviewed range reports equality:
`1: f54131279 = 1: 1ebd3e4f4`. It also matches the first certified 6722..774f range
byte-for-byte. Stable patch ID remains
`1e3d589200cafca10ba77cf2631898e19aea6e76`; final tree is
`bf18fa56a4df2e6b386859adf25f9aabd9ec74b2` for lead independent reconstruction.

Changed-baseline quick checks passed: identical complete patch/instruction file,
only projects.md (+5/-3), clean worktree, whitespace, existing instruction links,
and baseline flake.nix/flake.lock preservation. No conflict/substantive change,
obsolete feature commit, migration, transitional path or repeated update stream.
Prior project hooks, review and all four now-passed original CI runs apply to
unchanged project heads; no CI polling/test rerun/watcher was started.

Published the refreshed workspace branch with an exact lease on previous head
774f2bb0139867a9270eba5f5e33b21d915debfe. Fresh remote feature equality is
1ebd3e4f4b42eb96a556aaf12e411e17e1cfc415; no surviving push process/effect remains
uncertain. Fresh supported portal comparison captured a216d51c..1ebd3e4f.
User integration approval carries across this proven equivalent rebase; lead
independent reconstruction/acceptance remains the next step before integration.

## Documentation routing and fidelity

| Topic | Reader / class | Authoritative home and routing | Evidence |
| --- | --- | --- | --- |
| Relevance criteria and conditional stages | vpsAdmin/KB developers; developer how-to | contracts `docs/webui-change-workflow.md` | Assessment precedes branch/pin edits; seven examples below; existing workflow command/example blocks preserved verbatim. |
| Workspace project relevance | Workspace agents; instruction/reference | workspace `docs/agent-instructions/projects.md` routes to canonical workflow | Short route includes API/runtime consumers and no-update outcome. |
| vpsAdmin impact assessment | vpsAdmin agents; instruction/how-to | vpsadmin `AGENTS.md` → `docs/agent-instructions/localization.md` → canonical workflow | Old workflow repository pointer removed only here; API/client/testing routes and translation/mail rules preserved. |
| Contracts entry point | Contracts agents; instruction | contracts `AGENTS.md` → `docs/webui-change-workflow.md` | Assessment and conditional execution align; README already links to this workflow. |
| Individual execution and review evidence | Session lead/reviewer; execution record | this packet, design/plan/state | No rollout, deployment or supported-upgrade guide is needed for instruction-only changes. |

Unchanged workspace AGENTS.md/KB guidance, contracts README and vpsAdmin docs index
still route to the owning procedures. No duplicate policy or new document bundle
was added. No content was moved and no existing headings/anchors were renamed.
The full factual diff preserves semantic IDs/fingerprint review, bilingual
captures/pages, visual inspection, immutable sources, live-source proof,
managed-page reconciliation, staging ownership and exact production approval.
Unrelated legacy schema examples were left alone as designed.

Acceptance assessment:

| Example | Final instruction outcome |
| --- | --- |
| Internal refactor/instruction-only edit with no affected consumer | Brief reason in session/change evidence; no contracts edit or pin. |
| Unrelated administrator presentation | Assess actual member/admin documentation consumers; no automatic pin. |
| Documented navigation label/route/semantic ID | Relevant checks and synchronized pin where needed; bilingual bindings reviewed. |
| CSS/layout with green semantic checks | Capture bindings/scope still select affected screenshots for review/regeneration. |
| API/default/permission used by fixture or page test | Consumer assessment and relevant runtime qualification; WebUI-only filter avoided. |
| New feature absent from registry | Consider new documented paths/claims/captures; missing coverage grants no exemption. |
| Deliberate dependency refresh with unchanged prose/images | Allowed with a stated consumer/behavior and applicable verification. |

## Quick checks, hooks and setup evidence

- `git diff --check <base> HEAD` passed in all three final worktrees; all are clean.
- Direct final-diff review and bounded Python checks verified exact five-file scope,
  instruction links, corrected repository pointer, unchanged workflow fenced
  commands/examples, unchanged contracts pin/registry artifacts, and unchanged
  localization translation/mail tail. No tests or test infrastructure were added.
- Searches over the affected entry points found no remaining unconditional
  pin-first instruction or old workflow repository pointer. The canonical pin
  stage remains conditional and explicitly synchronizes all five source files.
- Workspace/contracts declare no hook framework and contain only sample hook
  files. vpsAdmin's existing Overcommit hooks are active. Fresh-worktree trust
  signatures were established after inspecting `.overcommit.yml` and custom hooks;
  supported worktree registration then succeeded. No hooks were bypassed.
- First ordinary vpsAdmin commit was rejected for missing ambient gettext and API
  gems. `nix develop .#api -c true` completed the declared shell setup: 34
  dependencies, 122 gems in ignored `api/.gems`; generated API lockfile is ignored.
- A retry with pinned gettext/Ruby passed WebUI i18n but exposed the API i18n
  hook's isolated MariaDB prerequisite. Final command:
  `nix shell --inputs-from . nixpkgs#gettext nixpkgs#ruby_3_4 nixpkgs#mariadb -c git commit -F /tmp/contracts-guidance-vpsadmin-commit.txt`.
  Nixfmt, MigrationSpecs, VpsadminWebuiI18n and VpsadminApiI18n all passed.
  Commit-message hooks passed with advisory 72-column warnings; all message
  lines satisfy the repository's 80-column limit. The isolated test DB exited;
  no session-owned runner remains active.
- The setup watcher failed its initial identity check from shared root and launched
  no setup command. The monitor skill's visible parent fallback was used once
  this was confirmed; lead accepted it. No duplicate uncertain launch occurred.
- Fetched origin before publication; vpsAdmin/contracts rebases were already
  up to date. Workspace patch-equivalent rebase is recorded above. SSH feature
  pushes and fresh remote-head equality checks succeeded for all exact heads.
- Portal comparison capture for vpsAdmin briefly refused a busy session command;
  unchanged retry succeeded. No registration or comparison effects remain uncertain.

No local contract/capture/VM/runtime suite was run for prose alone. Existing
hosted CI may run according to its unchanged push selectors; its results are
separate evidence, not proof of manually exercised runtime behavior.

## Hosted CI snapshot

Observed 2026-12-02T22:23:27+00:00.

| Repository / workflow | Run (attempt 1) | Exact head | Last status |
| --- | --- | --- | --- |
| vpsadmin / API Specs (topic parallel), workflow 234996228 | [46983865783](https://github.com/vpsfreecz/vpsadmin/actions/runs/46983865783) | `26f577873875f5c402d0b665467b5c3f81421fa5` | queued; lead runtime-ci observer owns continuation |
| vpsadmin / API Migration Specs, workflow 303487942 | [46983865758](https://github.com/vpsfreecz/vpsadmin/actions/runs/46983865758) | `26f577873875f5c402d0b665467b5c3f81421fa5` | queued; lead runtime-ci observer owns continuation |
| vpsadmin / i18n health, workflow 307073542 | [46983866032](https://github.com/vpsfreecz/vpsadmin/actions/runs/46983866032) | `26f577873875f5c402d0b665467b5c3f81421fa5` | queued; lead runtime-ci observer owns continuation |
| contracts / Check, workflow 330789667 | [46983913365](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/46983913365) | `80dcb9796fe94d11136646cc951420aba860178b` | in progress; supplied to lead for runtime observation |

Workspace has no hosted run for this branch. Contracts managed-page runtime and
vpsAdmin VM CI were not selected by this docs-only diff; no manual VM run was
started. No force-push or superseded run cancellation was needed.

## Review boundary and next dependency

Risk **low**, lane **general**: reversible instruction-only policy clarification;
existing runtime, exact-source and publication contracts are preserved. Retained
independent `reviewer0`, `gpt-6.1-sol` / `xhigh`, read-only, is the selected reviewer
without overrides. Lead owns acceptance, current reviewer verification and final
review invocation. Reviewer guidance: mandatory-change-review SKILL.md and its
`references/general-review.md`; independently conclude on whole feature history,
no migrations/repeated streams, scope and documentation placement/preservation.

No runtime behavior, API/protocol, persisted state, deployment order or mixed
version behavior changes. Recovery is an ordinary correction/revert of the owned
instruction commits. No default integration, deployment, production KB write or
session lifecycle action is authorized or performed. Existing safety/release
requirements remain; the policy adds no approval gate or heavyweight report.

Next: lead accepts/reconstructs the latest equivalent workspace range and
integrates the remaining approved repositories through short claimed critical
sections. All four original CI runs passed. Independent review remains complete
with no findings; implementer0 owns concrete preparation gaps/fixes only.
Shared tracking/design remain with their owners.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-contracts-update-guidance/
