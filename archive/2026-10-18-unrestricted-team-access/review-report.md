# Independent final review

One Important finding and one Advisory finding. No Blocking finding. Resolve the
Important finding, or record an explicit acceptance decision, before proceeding
to long verification. This report does not establish deployed readiness.

## Findings

### Important R1 — Provider switching rejects retained members after the policy upgrade

Commit: dev-workspace `3cc4dbf8e5a65b6d59663f8c206055cca0c95540`.
Changed location: `portal/cmd/workspace-portal/codex_provider.go:287–295`.
Related checks: the same file at `:187–188`, `:363–367`, and `:440–444`;
`portal/internal/teamruntime/runtime.go:860–864`.

After selecting a schema-6 package, an existing idle member can legitimately
still have its preceding native `readOnly` or `workspaceWrite` sandbox: this
change deliberately applies full access on its next turn without rewriting all
retained threads. Provider inventory now loads the selected catalog and records
`danger-full-access` in that member's `Settings.Policy`. The provider capture
operation resumes the thread with its existing native policy, then
`validateProviderResumePayloads` calls `providerResumeParams`, which rejects
the difference between that native sandbox and the newly computed full-access
policy. One such idle member blocks switching providers for the workspace.

The existing `TestProviderCaptureValidatesForwardAndCompensationPayloads`
(`portal/cmd/workspace-portal/codex_provider_test.go:74–90`) explicitly asserts
rejection of this exact combination: native `readOnly`, requested policy
`danger-full-access`. The new inventory path makes that previously exceptional
combination ordinary after this upgrade.

Keep the provider transition's exact capture/compensation semantics while
allowing the supported pre-first-turn member state. For example, preserve the
captured native execution policy during the provider-only operation and apply
the installed execution override at the next ordinary member turn. Do not
silently weaken unrelated sandbox mismatch checks. Add a focused regression
covering a schema-5 retained member under a schema-6 installed catalog, including
forward and compensation payload construction.

Lanes: risk/compatibility and general correctness.

### Advisory A1 — Distinguish the watcher execution-policy source from its retained catalog

Commit: dev-workspace `3cc4dbf8e5a65b6d59663f8c206055cca0c95540`.
Location: `skills/dev-session-monitor/SKILL.md:17–25`.

The skill tells a managed session to read its pinned catalog and then read
“its” `execution_access`. If that means a retained schema-4/5 catalog, it has
no such field and its native utility TOML has no explicit full-access policy.
That interpretation bypasses the new conditional CLI flags even though the
installed package promises unrestricted execution for retained sessions too.
The workspace verification procedure explicitly supplies full-access flags, so
the site path has additional guidance, but the reusable skill's source of
execution policy remains ambiguous.

Clarify that model/effort selection retains its applicable catalog policy,
while execution access comes from the currently selected package catalog.
This should not require changing historical roster or catalog pins.

Lanes: general documentation and architecture/ownership.

## Scope and method

Independent reviewer: `/root/final_team_access_review`, selected standalone
review-purpose fallback, `gpt-6-astra` / `xhigh`, as specified by the assignment.
Overall risk: high. Reviewed the general, architecture/repetition,
scope/proportionality, and risk/compatibility lane references, applicable workspace
procedures, repository instructions, plan/design/state, complete final patches,
actual implementation and adjacent tests/documentation.

Worktrees are under
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-unrestricted-team-access/`.
All references above are relative to its `dev-workspace` worktree. Exact ranges:

| Repository | Base | Reviewed head |
| --- | --- | --- |
| codex-web | `5daae414ed9c1a1919242cf87d5b4af681284d0d` | `4a2b49ecff8bca628272e5d107cb09a67698247f` |
| dev-workspace | `c8f9a2bb0ef72a1c0ff0061bd9898df5df7dd5cb` | `3cc4dbf8e5a65b6d59663f8c206055cca0c95540` |
| workspace | `508ddab80938082c7d14c82abab49d43b2eb6814` | `2e9dad6d77a52e42d753386873bb7d9e98309201` |
| vpsfree-cz-configuration | `4af2326ef5145ea9c0fdde26cbeb445d74b0dde4` | `b13b42fb82dffc4fcd0db842fbbfa0470f98c24f` |

Verified these heads and their commit messages from Git. Inspected the pinned
vpsFree extension at `767dfd587e346168e1443e65ccdb67ce748f3fe3`, including its
`mkPackage` forwarding of `teamConfig`. The runtime's Go module/Nix input selects
the reviewed client; the workspace nested input and configuration
`dev-workspace/devWorkspace` channel select the same reviewed runtime. The
extension revision and system/application deployment separation are preserved.

No application files were changed and no long tests, native probes, deployment,
or nested agents were launched. The packet's quick-check results were treated
as supplied evidence, supplemented by source and test inspection and diff checks.
The pre-existing untracked `codex-web/test/__pycache__/` was left untouched.

## Whole-branch history and consolidation

Each supplied feature range contains exactly its one listed final commit.
The actual workspace merge-base against locally recorded `origin/master` is
`20bab2d781fc13364d38db12d8f2e169df1aac5f`. Its full series additionally contains
the two owned tracking-only commits `5e5786cd4a310a16511d738987b41a5f2a660fb1`
and `508ddab80938082c7d14c82abab49d43b2eb6814`, preceding the feature commit.
Those record the initial plan and native coordination handoff; they do not
introduce additional feature designs or dependency updates. The other supplied
bases equal the locally recorded remote-default merge bases.

No obsolete unmerged design, follow-up fix commit, or superseded compatibility
path remains in the reviewed feature series. The single client policy commit
and the runtime commit each include their directly related tests/docs. Bundling
the runtime's exact client dependency is justified by the new `ApprovalPolicy`
API; bundling the workspace runtime pin with schema-6 site configuration is
justified because the predecessor runtime cannot consume that configuration.
The confctl-generated configuration update remains separately reviewable.

Repeated-update conclusion: no repeated update streams remain. The runtime has
one codex-web selection, represented consistently by `flake.nix`, `flake.lock`,
Go module metadata, and the vendor hash. The workspace has one nested runtime
selection with its transitive client update. Configuration has one
`dev-workspace/devWorkspace` channel update with the same transitive client.
There are no redundant intermediate pin commits to retain or consolidate, and
no deployment provenance was used to excuse such history.

Migration-lineage conclusion: **no migrations**. The changed-file inventory
contains no database or persisted-session migration. Schema 6 is a versioned
immutable package catalog, with schema-4/5 readers and digest semantics retained
by the new runtime. Roster, creation, submission, and lifecycle formats remain
unchanged; there is no intermediate migration whose merge, release, deployment,
or external-use provenance needs preservation. Older packages reject schema 6,
and the existing forward-only package selection is documented.

## Remaining observations and verification limits

The execution override has a single owner in `teamruntime.Service`; browser and
CLI construction select the package catalog. Client lifecycle, send, and queue
paths share policy serialization. No browser-controlled execution policy was
introduced. Existing remote capability/origin validation, exact member/session
resolution, CLI sender checks, lifecycle locks, and coordinator reservations
remain in place. Unrestricted trusted local execution itself is the authorized
outcome, not a security finding.

Cross-generation message retries can still be refused when their original
policy differs from the selected package policy: browser `turnOptions` rejects
the difference, and CLI sends retain digest equality. This avoids silent replay
or rewriting uncertain attempts. The existing recovery contract in
`docs/workspace-portal.md:1033–1038` explicitly requires transcript inspection
and manual reconciliation in this case; this report does not interpret the
new policy as a guarantee of automatic cross-generation retry recovery.

Packaged checks, native utility TOML acceptance, actual member Nix/network/temp
access, peer delivery while busy, stable-ID retry/resume, and deployed acceptance
remain outstanding as planned. Include an old retained member that has not yet
run under schema 6 in the provider-transition regression. Review and source
inspection cannot replace these live checks or the user's conditional
post-deployment integration gate.
