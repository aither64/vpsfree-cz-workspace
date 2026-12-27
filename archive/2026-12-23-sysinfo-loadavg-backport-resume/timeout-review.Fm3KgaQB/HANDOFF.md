# Review packet: shared test timeout guidance

Repository: `vpsfreecz/dev-workspace` (workspace registration
`vpsfree-dev-workspace`). Lead brief `:1097`; focused checks confirmed by
architect `:1100`. Review this repository separately from the OS package.

## Exact range

- Base and locally recorded `origin/master`: `13cb192d2679b3bd41c526ccd904f14357b9e862`.
- Feature head: `ce82c4d9bc7c58e469fc337f0777401c180fcbc2`.
- Feature tree: `4c3b01509413b7c406e10d603492ed1efe3fe0ca`.
- One linear commit: `ce82c4d` — `review: Prefer bounded test timeout defaults`.
  The registered `2026-12-23-sysinfo-loadavg-backport-resume` branch is attached
  and clean; no other extension refs moved. No remote was contacted.
- [Complete history](history.txt) and [actual base-to-head diff](full-range.patch).
  The single changed path has six insertions and no deletions.

## Placement and preservation

| Topic | Reader and class | Authoritative location | Evidence and limits |
| --- | --- | --- | --- |
| Bounded defaults, contention, and justified test deadlines | Authors and independent reviewers across projects using the workspace review skill; shared review guidance | `skills/mandatory-change-review/references/general-review.md`, §Behavior and Coverage, new bullet at line 77 | Existing README → `SKILL.md` → always-on General lane link remains valid; [placement check](placement.log). This does not automatically inject instructions into authoring sessions. |

Use the existing project suite or runner defaults for ordinary work. The
bullet warns that arbitrary short limits can cut off healthy setup or cleanup
under contention. It preserves deadlines testing timing/protocol contracts or
enforcing concrete safety limits, asks authors for nearby rationale that
accounts for expected contention, and explicitly directs reviewers to flag
unjustified overrides, including equivalent wrappers. No fixed timeout value,
new hook, new lane, test timing, application/runtime behavior, or operator
procedure is introduced. Existing prose, links, triggers, and supported
upgrade/recovery paths are unchanged. No OS, runtime, integration, or pin edit.

## History and migrations

The complete local merge-base-to-head series contains only the documentation
commit above, whose patch matches the final diff. No superseded, abandoned,
fixup, or unused compatibility code; no repeated dependency/pin update
streams; **no migrations** (no schema, persisted state, bootstrap, host-state
or transition code changed, so merge/release/deployment/consumer provenance
for migrations does not apply). The existing trusted host-operator assumption
for workspace integration/namespace migration and all other boundaries are
unchanged. No task-local references in the commit message or tracked patch.

## Checks and next gate

- Existing `ruby test/skill_policy_test.rb` (the workspace flake's skill-policy
  test): 5 runs, 72 assertions, 0 failures/errors/skips on the committed head.
- `git diff --check` on the complete exact range, single-path/linear history,
  clean worktree, and other-ref comparison passed. See [check log](checks.log).
- Normal `git commit -F`, with identity scoped to the invocation as confirmed
  in `:1104`; no hook framework declared, standard hooks directory contained
  only non-active samples, no hook disabled or configuration changed.
- No broad Nix verification, build, CI, VM, pin update, install, deployment,
  integration, or push. The installed skill was not updated by this work.
- Ready for lead-owned independent review; this packet is not approval for
  integration, deployment, or a push.
