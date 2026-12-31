# Linked CI run evidence

## Scope and observation

Read-only evidence for `vpsfreecz/vpsadminos` run **53008248989**, run number **1623**, attempt **1**. Anonymous REST snapshot fetch began **2026-12-31 17:59:00 UTC**. Build-job timings below are final; the test-job/run status is only that snapshot, not a claim about their current or final state. No CI mutation, watcher, rerun, source edit, commit, or push was performed.

- Workflow: `CI (ci)`, `.github/workflows/ci.yml`, event `push`.
- Exact SHA: `0347ee37f5427be4771cea0807afae2117cc100a`.
- Branch: `2026-12-31-nfs-retry-final`.
- Run created / `run_started_at`: `2026-12-31T17:26:45Z`.
- Run snapshot: `status=queued`, `conclusion=null`, `updated_at=2026-12-31T17:58:03Z`.
- Run: https://github.com/vpsfreecz/vpsadminos/actions/runs/53008248989
- Build job: https://github.com/vpsfreecz/vpsadminos/actions/runs/53008248989/job/164131279385
- Test job: https://github.com/vpsfreecz/vpsadminos/actions/runs/53008248989/job/164146245483
- Source workflow at tested SHA (source/design inspection owned separately): https://github.com/vpsfreecz/vpsadminos/blob/0347ee37f5427be4771cea0807afae2117cc100a/.github/workflows/ci.yml

## Job-level evidence

| Job | Created UTC | Started field UTC | Completed UTC | Snapshot result / runner |
| --- | --- | --- | --- | --- |
| Build OS and populate binary cache (`164131279385`) | 17:26:46 | 17:26:47 | 17:58:03 | Completed, success; `gh-runner2.int.vpsadminos.org` |
| Run test suite (`164146245483`) | 17:58:03 | 17:58:03 | null | Queued, no assigned runner, no steps returned |

All table times are on **December 31, 2026**. Build runner: ID `4793`, group `vpsadminos runners` (ID `3`); requested labels: `[self-hosted]`. Test job also requests `[self-hosted]`; runner ID/name/group are null.

- Build created-to-started interval: **1 second**; run-created-to-build-started interval: **2 seconds**. This run does not show a long initial build-runner wait.
- Build-job wall time: **31m16s** (`1876` seconds).
- Test job was created at the exact second the build job completed. This is observed timing consistent with dependency gating; workflow semantics belong to the separate source/design investigation.
- Although the queued test job exposes a non-null `started_at`, its `status=queued`, null runner and absent steps do **not** establish execution. At snapshot acquisition it had been queued for approximately one minute; final queue duration and test outcome are unknown.

## Final build-job step timings

All reported steps completed successfully. Durations are `completed_at - started_at` at the API's one-second resolution; `0s` means equal reported timestamps, not proof of no work. All times are UTC on December 31, 2026.

| Step | Name | Start | End | Duration |
| --- | --- | --- | --- | --- |
| 1 | Set up job | 17:26:50 | 17:26:52 | 2s |
| 2 | Run actions/checkout@v7 | 17:26:52 | 17:26:54 | 2s |
| 3 | Check NixOS container image repository module | 17:26:54 | 17:27:03 | 9s |
| 4 | Check NixOS guest compatibility modules and generated flakes | 17:27:03 | 17:39:03 | 12m00s |
| 5 | Check squashfs cache flags and module wiring | 17:39:03 | 17:39:04 | 1s |
| 6 | Check NixOS persistent activation | 17:39:04 | 17:53:04 | 14m00s |
| 7 | Check NixOS disk image reuse | 17:53:04 | 17:54:09 | 1m05s |
| 8 | Check vpsAdminOS disk image reuse | 17:54:09 | 17:55:09 | 1m00s |
| 9 | Check builtin and external ZFS package parity | 17:55:09 | 17:56:24 | 1m15s |
| 10 | Determine branch name | 17:56:24 | 17:56:24 | 0s |
| 11 | Build toplevel closure | 17:56:24 | 17:57:57 | 1m33s |
| 12 | Copy toplevel closure to binary cache | 17:57:57 | 17:57:59 | 2s |
| 13 | Add new profile generation | 17:57:59 | 17:57:59 | 0s |
| 26 | Post Run actions/checkout@v7 | 17:57:59 | 17:58:00 | 1s |
| 27 | Complete job | 17:58:00 | 17:58:00 | 0s |

The API returned no steps numbered 14–25; no missing work was reconstructed.

## Inputs for the design decision

1. The seven named checks before `Build toplevel closure` occupy **29m30s** (`1770` seconds), continuously from 17:26:54 to 17:56:24. The OS build starts **29m37s after the job starts**. Guest compatibility/generated flakes plus persistent activation alone account for **26 minutes**.
2. The actual toplevel-build-plus-cache-copy span is **1m35s**, from 17:56:24 to 17:57:59. The long delay seen in this run precedes that build, rather than being the OS build/cache copy itself.
3. Moving independent checks out of the OS/cache dependency path can remove this observed serialized work from that path. **29m30s is observed serialized time, not a predicted end-to-end speedup.** Earlier checks may warm the same runner's Nix store, so the 1m33s build cannot be assumed unchanged when moved earlier or to another runner.
4. Independent jobs/workflows do not by themselves prove runner priority or spare capacity. This snapshot supplies one assigned build runner and an unassigned queued test job, not the runner fleet's inventory, utilization, dispatch order or other-run contention.

## Retrieval, checks and gaps

Public REST sources (HTTP 200):

- https://api.github.com/repos/vpsfreecz/vpsadminos/actions/runs/53008248989
- https://api.github.com/repos/vpsfreecz/vpsadminos/actions/runs/53008248989/jobs?per_page=100

Retrieval used bounded `curl --silent --show-error --fail --max-time 30` GETs. The jobs endpoint returned `total_count=2`; both jobs matched the exact run SHA and attempt. `jq` computed timestamp differences from the captured JSON, establishing `1876s` job wall time, `1777s` job-start-to-build delay and `1770s` check span. Follow-up `jq -e` assertions passed for SHA/attempt consistency, complete two-job coverage, the `1770s` check total and `95s` build-plus-copy total. `git diff --no-index --check /dev/null run-evidence.md` emitted no whitespace diagnostics (exit 1 for the new-file difference). No second run comparison was needed and no source workflow was read by this evidence package.

Disposable raw snapshots are outside Git at `/tmp/ci-run-53008248989.MxufeV/{observed-at.txt,run.json,jobs.json}`. The durable tables and conclusions above do not require preserving those temporary files.

Logs were not inspected, so no intra-step root-cause claim (evaluation, download, build, image creation or kernel work) is made. The default scoped CLI environment had no configured login. A single request through the normal user profile was emitted before the lead's instruction to stop authentication work; `gh` rejected its output because of terminal escape sequences and retained zero log bytes. No retry, credential search or authentication repair followed. Step names/durations come from anonymous REST, not log excerpts.

No tests/builds were launched for this evidence-only task. No application changes, commits, migrations or branch-history changes were produced. Source semantics, current-ref freshness, proposed job boundaries and verification plan remain with the architect. Next dependency: architect incorporates these measurements; lead accepts the evidence and proposal.

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-31-ci-build-prioritization/
