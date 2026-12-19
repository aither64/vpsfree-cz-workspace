---
lifecycle: active
---

# 2026-12-19-vpsadmin-snapshot-destroy-queue

## Status

- [x] Intake and bounded discovery assignments sent to the selected Full team.
- [x] Architect-owned design and verification brief accepted; four edit packages released.
- [x] Implementation and regression tests committed.
- [x] Exact-head quick checks passed.
- [ ] Exact branch reviewed independently.
- [ ] Applicable integration checks and branch publication.
- Not authorized: default-branch merge, deployment, production changes or live queue actions.

## Next actions

Run the independent exact-branch review before full Ruby or packaged checks.
The native `#team` is available; the legacy team-list wrapper returns HTTP 409.
Assigned retained read-only `reviewer0` in the native room after quick checks,
using saved `gpt-6.2-sol` / `xhigh`. Risk is high because the change schedules
destructive node work and affects mixed-version operations. The exact branch
review covers General, Architecture and repetition, Scope and proportionality,
and Risk and compatibility; no reviewer findings have been received yet.
Managed worktree admission was unavailable; the exact worktree was created
with local Git under the prescribed path and recorded in the portal manifest.
The operator docs received the writing pass. All four commits passed normal
Overcommit hooks in the declared root Ruby shell with a clean nested Bundler
environment. During A's first interrupted attempt, Overcommit retained two
unstaged B files; B recovered both tested blobs independently and verified
their committed identities without changing the stash.

| Package | Owner | Status |
| --- | --- | --- |
| Design and verification brief | architect0 | Accepted |
| A: Runtime destroy routing and queue specs | implementer0 | Committed `ebbd4f62d25f0b470a227f97fd2b99b3600ef1d5`; handed off to B |
| B: Separate worker candidate windows and SQL specs | implementer1 | Committed `67f38fab6038bde1ba527c0cbe3b0d02648894fb`; handed off to C |
| C: MariaDB-backed scheduler and reservation regression | implementer2 | Committed `67825771e810073e0d76edf50f9d24d943b0e137`; exact-head focused Ruby check passed |
| D: Queue defaults, config specs, documentation and hook preparation | implementer3 | Committed `7a5fe876fc2252292e5e7d63196f6256cc386146`; handed off to A |

## Documentation

- [Design and verification brief](design.md).

## Repositories

- vpsAdmin: `worktrees/2026-12-19-vpsadmin-snapshot-destroy-queue/vpsadmin`,
  branch `2026-12-19-vpsadmin-snapshot-destroy-queue`, base
  `13a56ac5269139bdf66dce406d48d9e23a5d5b02`, local head
  `67825771e810073e0d76edf50f9d24d943b0e137` (not published;
  repository entry recorded in `portal.yml`).

## Commands run

- `dev-session current`; native team room checked against the selected roster.
- Fetched workspace and vpsAdmin `master` over SSH; the workspace tracking
  branch contains its remote base.

## Results

- The exact committed head passed 100 focused Ruby examples (seed 27323,
  Ruby 3.4.12, disposable MariaDB 11.4.13). The first attempt stopped before
  examples because a cached native output was missing; the owner recovered
  the declared output and reran from a clean Git archive. With routing and
  defaults kept but the base scheduler restored in a separate draft control,
  the decisive example failed because neither eligible storage row was
  admitted.
- Node source-gem isolation evaluation and dry-runs passed on the exact head
  with import from derivation disabled: 10 guarded single-file controls, 14
  comparisons and six gem manifests. Neither graph planned kernel, livepatch
  or unrelated service builds. The checks were not realized.
- The final draft SQL emitted at most two forward windows in the MariaDB fixture. Query work is not bounded by the emitted row count. The test selector recognized all 11 paths and native listing matched its eight selected IDs; no VM tests ran in this phase.

## Open questions

- The packaged prune/rotation case passed metadata selection but did not clear
  closure evaluation. Its WebUI fixture needs a source output during evaluation
  when import from derivation is disabled. No VM ran. Inspect that prerequisite
  after review before deciding whether the case can be run without unrelated
  or cold kernel builds.

## Cleanup

- Retain implementer3's prepared source-isolation copy under
  `gcroots/implementer3-isolation-67825771` (282 MiB, local Nix store scope)
  through the post-review realization decision. Evidence files are in the same
  directory; no build output is rooted there yet.
