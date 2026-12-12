# Final branch review packet

Requested outcome: restore new session submission (`unknown session request
field`) and replace the cramped saved-text copy button with the portal copy icon.
The user authorized deploying aitherdev through vpsfree-cz-configuration, with no
master integration direction. Read plan.md and state.md here.

Review every final commit and the combined diffs, including history and migration
lineage. Risk: high because request admission and coordinated system/profile
selection cross deployment contracts; the actual behavior change is bounded and
state-compatible. Lanes: general, architecture/repetition, scope/proportionality,
risk/compatibility. Read the mandatory-change-review skill and all four refs.

Read /home/aither/workspace/ai/vpsfree.cz/AGENTS.md and required procedures for
projects, sessions, git, lifecycle, documentation, verification, deployment,
knowledge-base and commits; repository AGENTS.md files in each worktree also
apply. This is read-only review: no source edits, nested reviewers or deployment.

No retained review member exists (team list roster is null). Installed catalog
437585347ac8b2cdbf498a169d8871e684f3f61ccf1dd48e8589d79ef9629abd default development
team lead_reviewed selects review-purpose role reviewer: gpt-6-astra/xhigh.
Use exactly that policy for the fresh standalone review.

### dev-workspace

Base: `2b22de8d273a3b75e6cdd62c398fdb2630871d5a`
Head: `2bc904fdc601803ccb45c1048ac74a98e181b172`

```text
fbaae428644f23f0506672a5dccee63b294f37bb portal: accept notification preferences in session requests
2bc904fdc601803ccb45c1048ac74a98e181b172 portal: use the copy icon for saved request text
```

Diff: `dev-workspace-final.diff`. No migrations. No repeated input streams; one final runtime selection per consumer.

### vpsfree-cz-configuration

Base: `ae98e9dbf05cd3f6b2d0c32255a4cb2d58c3865b`
Head: `70a773b0644b8f0cec4a74ff6c04b9df32974d40`

```text
70a773b0644b8f0cec4a74ff6c04b9df32974d40 inputs: set devWorkspace to 2bc904fd
```

Diff: `vpsfree-cz-configuration-final.diff`. No migrations. No repeated input streams; one final runtime selection per consumer.

### workspace

Base: `949e0c7063e549ab159f8cf0aa1dc6ef5de43324`
Head: `13cbd50105f440655324dbf3bf16e8c042cb6295`

```text
13cbd50105f440655324dbf3bf16e8c042cb6295 workspace: select portal session request fixes
```

Diff: `workspace-final.diff`. No migrations. No repeated input streams; one final runtime selection per consumer.

Workspace target-relative full series (shared coordination commits are baseline tracking, and have no feature behavior):

```text
3e5359607d1185591ae4ab881ed1ba816833d602 work: plan the Codex upgrade and layered update skills
0470bff8ab81848e85d58f9c3e2f7bc11ddddc82 sessions: plan reservations menu refresh and aitherdev deployment
5bb020167a4430c04805c14bfa41106641ad0ae3 work: register the Codex upgrade session scope
52dc0984634924ffcbadb241e7f1c9a9e495c9dc sessions: record owned scope for reservation refresh runtime
73396494bb6853dcfc0b312742b14e14cf8792c8 tracking: plan portal session request fixes
949e0c7063e549ab159f8cf0aa1dc6ef5de43324 workspace: archive 2026-10-14-i-d-like-the-dev-workspace
13cbd50105f440655324dbf3bf16e8c042cb6295 workspace: select portal session request fixes
```

## Scope, contracts, verification and documents

The strict allowlist now admits browserNotificationsEnabled, which already has
boolean parsing, persistence, digest and initialization support. Regressions
exercise true/false/omission admission and saved values, exact replay, changed
value conflict, empty/on/duplicate and unknown-field rejection. Old clients can
still omit the field. No journal, schema, cluster, provider or protocol changes.

The existing clipboard handler remains unchanged. Its accessible icon template
is renamed from cluster-copy to copy-button and reused for saved text; cluster
consumers retain identical output. Existing copy-row margins plus a narrow-safe
grid provide spacing. Style cache version changes only on the affected index.
Browser recovery fixture mirrors the updated markup, retaining its clipboard test.

The owner is generic dev-workspace. Consumers discovered in workspace flake.nix
and configuration flake.nix select its nested runtime and devWorkspace host input.
Only those paths change; the extension revision, sibling nodes/follows, auth,
module options and other config remain unchanged. No speculative abstractions.
Documentation changed: runtime docs/session-preparations.md for the icon.
Reviewed operational context: runtime docs/coordination{,-operations}.md and
configuration docs/operations/workspace-coordination-aitherdev.md. Exact rollout
records remain in this session. User-facing wording reviewed with the writing
skill. No KB action needed.

Quick verification passed: quick-checks.log/status, git diff --check and matching
workspace/configuration deployment contract. Long package/browser checks will
start after this review. Preserve remote-client strict validation; the local
operator is trusted per runtime AGENTS.md. Deployment must build exact sources,
use one owned machine reservation, switch the system then select the user
profile, retain review ownership, and recover forward. No merge/archive/ref
removal is authorized.

Conclude explicitly on whole-branch history, no migrations, and no redundant
pin streams. Report Blocking/Important/Advisory findings with evidence, or no
findings and residual verification gaps. Return the report to the parent.
