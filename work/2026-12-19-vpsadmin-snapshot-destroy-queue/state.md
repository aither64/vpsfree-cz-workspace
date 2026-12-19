---
lifecycle: active
---

# 2026-12-19-vpsadmin-snapshot-destroy-queue

## Status

- [x] Intake and bounded discovery assignments sent to the selected Full team.
- [x] Revised architect-owned API assignment and verification brief accepted; four edit packages released.
- [ ] Replacement implementation and regression tests committed.
- [ ] Replacement exact-head quick checks passed.
- [ ] Exact branch reviewed independently.
- [ ] Applicable integration checks and branch publication.
- Not authorized: default-branch merge, deployment, production changes or live queue actions.

## Next actions

The operator confirmed daemon-first, API-second activation and explicitly ruled
out changes to existing rows on December 19, 2026. The API transaction classes
assign `zfs_destroy` when creating new rows. Nodectld uses the persisted queue
name alone. No migration, backfill, runtime handle classifier or new activation
framework. Old daemons cannot register a new queue with YAML and can crash on an
unknown name. Keep writers on `storage` until all consumers recognize the new
queue; reverse with a drain and a retry/reopen fence. Existing destroys remain
on `storage` and may still delay ordinary work until they finish.

Implement in parallel on the clean replacement branch; sequence shared index
and normal hooks D → B → C → A. Complete fresh focused checks and final review.
The native `#team` is available; the legacy team-list wrapper returned HTTP 409.

| Package | Owner | Status |
| --- | --- | --- |
| Design and verification brief | architect0 | Revised design accepted |
| D: Queue settings/defaults, config specs, documentation and hook setup | implementer3 | Released |
| B: Queue registry and persisted-queue poll windows | implementer1 | Released |
| C: MariaDB-backed scheduler and reservation regression | implementer2 | Released |
| A: API allowlist, destroy class defaults and producer specs | implementer0 | Released |

## Parked design (historical)

Do not advance the old daemon-classifier approach. Parked branch, both drafts,
and test evidence are not inputs to the replacement. Assigned retained
read-only `reviewer0` in the native room after quick checks on that design,
using saved `gpt-6.2-sol` / `xhigh`. Risk is high because the change schedules
destructive node work and affects mixed-version operations. The exact branch
review covers General, Architecture and repetition, Scope and proportionality,
and Risk and compatibility. Review completed on `67825771e810073e0d76edf50f9d24d943b0e137`
with no Blocking or runtime correctness findings for that design. Those
findings and test results are historical; they do not validate the API-first
redesign. The reviewer confirmed no obsolete commits, repeated update streams
or migrations in the parked range.

| Review finding | Disposition and owner |
| --- | --- |
| Important, General: affected CI did not select backup-prune or interrupted receive coverage. | Implementer1's `tests/ci-selection.yml` draft is parked unstaged. Reassess coverage against the replacement design. |
| Important, Risk/compatibility: service stop does not ensure a drain; the wrapper and service have kill deadlines. | Implementer3's `docs/operations/nodectld.md` draft is parked unstaged. Retain the finding for the replacement rollout plan. |
| Advisory, Risk/compatibility: output cap does not cap rows ranked; synthetic 2,000-group polls were 76–85 ms vs 49–50 ms at W=8. | Accepted as a rollout risk, not a backup-duration claim; check representative polling cost before any later rollout. |
Managed worktree admission was unavailable; the exact worktree was created
with local Git under the prescribed path and recorded in the portal manifest.
The operator docs received the writing pass. All four commits passed normal
Overcommit hooks in the declared root Ruby shell with a clean nested Bundler
environment. During A's first interrupted attempt, Overcommit retained two
unstaged B files; B recovered both tested blobs independently and verified
their committed identities without changing the stash.

## Documentation

- [Design and verification brief](design.md).

## Repositories

- vpsAdmin: `worktrees/2026-12-19-vpsadmin-snapshot-destroy-queue/vpsadmin`,
  branch `2026-12-19-vpsadmin-snapshot-destroy-queue`, base
  `13a56ac5269139bdf66dce406d48d9e23a5d5b02`, reset via a new worktree at
  that exact base (not published; repository entry remains in `portal.yml`).
- Parked (unpublished): sibling worktree `vpsadmin-parked-daemon-classifier`,
  branch `2026-12-19-vpsadmin-snapshot-destroy-queue-parked-daemon-classifier`,
  head `67825771e810073e0d76edf50f9d24d943b0e137`. The two unstaged drafts
  were preserved; diff blob `2868921ef42658218c1165d5056d681e57166382`.

## Commands run

- `dev-session current`; native team room checked against the selected roster.
- Fetched workspace and vpsAdmin `master` over SSH; the workspace tracking
  branch contains its remote base.

## Historical checks (parked branch only)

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
