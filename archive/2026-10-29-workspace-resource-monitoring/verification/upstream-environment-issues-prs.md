# Upstream environment persistence: issues and pull requests

Investigation date: 2026-11-01. Owner: implementer1, retained Sol/xhigh.
Bound current identity and same-session roster verified before access. All
upstream reads used official `openai/codex` public GitHub APIs. No external
messages, source changes, builds, installations, runtime changes, or tests.

## Conclusion

There is an exact historical proposal, **[PR #20520](https://github.com/openai/codex/pull/20520)**,
to persist and restore selected execution environments on resume/fork, but it
was **closed as an unmerged draft**. The closest open proposal,
**[PR #31116](https://github.com/openai/codex/pull/31116)**, only addresses child
reloads and explicitly leaves normal thread resume unchanged. Neither is an
available fix. No inspected issue or PR established a supported resume/config
selector that binds an executor before automatic queued or goal work.

This complements the [stable 0.166.0 source finding](latest-stable-cold-resume.md).
Architect0 independently owns current-main source/history assessment; this search
does not claim that all equivalent or unindexed fixes have been excluded.

## Best matching proposals and adjacent merged work

- **#20520 — Persist selected environments in turn context replay.** Created
  2026-04-30; closed 2026-05-10; draft, `merged_at: null`, merge SHA absent.
  Head: `97e1ace5b90fe25ebd8258e5b72a1320a8957a8c`.
  The [patch](https://github.com/openai/codex/pull/20520/files) adds optional
  environment selections to persisted `TurnContextItem`, then calls
  `restore_thread_environment_selections_from_history` before spawning resumed
  and forked threads. Explicit inputs take precedence; otherwise it scans for
  the latest nonempty stored selection and falls back to defaults. It adds no
  `thread/resume` environment selector. The changed test
  `resume_and_fork_restore_thread_environments_from_rollout` checks local rollout
  persistence and restore; the inspected patch does not demonstrate a fresh
  app-server process consuming queued/goal work. The PR body says tests were
  not run. This is a proposal and design reference, not a supported fix or a
  complete proof for empty selections, remote bindings, or automatic work.
- **#31116 — [multi-agent] Preserve child environments across reload.**
  [Open draft](https://github.com/openai/codex/pull/31116), created 2026-07-04,
  updated 2026-07-08; no merge date/SHA.
  Head: `ab86f230223ccdd189f17fd68c61addfbce6ce87`.
  Its [two-file patch](https://github.com/openai/codex/pull/31116/files) uses an
  inherited in-memory environment snapshot instead of manager defaults during
  child reload. A regression test verifies a nondefault inherited environment
  survives unloading/reloading the registered child. It does not persist root
  thread bindings across process restart; its description explicitly excludes
  normal thread resume. Later merged child work below may overlap its intent;
  equivalence was not established.
- **[#55375 — Add configured thread environment inheritance for subagents](https://github.com/openai/codex/pull/55375).**
  Merged 2026-10-19T20:31:00Z, SHA
  `e389b2444c75cbc92d40b2135ca5db300d076979`.
  Inspected changes retain configured child selections and runtime bindings in
  `EvictedEnvironments` across idle eviction. The feature
  `subagent_thread_environments` is `UnderDevelopment`, disabled by default;
  tests cover child eviction, changed parent workspace and permissions. This
  does not establish root-thread process-restart persistence. GitHub's
  [comparison to 0.166.0](https://api.github.com/repos/openai/codex/compare/e389b2444c75cbc92d40b2135ca5db300d076979...rust-v0.166.0)
  reports `ahead`, `behind_by: 0`, merge base equal to this SHA: the exact
  commit is included in stable 0.166.0. Inclusion does not make the required
  cold-resume behavior supported.
- **[#57866 — Retry transient environment startup failures on the next turn](https://github.com/openai/codex/pull/57866).**
  Merged 2026-10-29T00:42:36Z, SHA
  `4e2dfd22306985f846115758bbf7f9a59351bb29`.
  The inspected patch retries retryable resolution failures while the same
  workspace remains selected. Its test recovers command execution on a later
  turn after endpoint availability returns. It does not recover a lost selection.
  The [comparison to 0.166.0](https://api.github.com/repos/openai/codex/compare/4e2dfd22306985f846115758bbf7f9a59351bb29...rust-v0.166.0)
  reports `diverged`, ahead 1 / behind 9, merge base
  `d373d649673ca8a5bca71f54be0ae47dbd79b466`; this exact merged commit is not an
  ancestor of that stable tag. Equivalent release content or a prebuilt
  containing it was not established. It is adjacent merged work, not a fix for
  this gate.
- **[#29926 — Persist selected capability bindings across thread reloads](https://github.com/openai/codex/pull/29926).**
  Closed unmerged 2026-06-25; no merge SHA. Head
  `ed5f212879684de427ff0a86c5d38c2d310d6b38`.
  Its description concerns executor-qualified capability/plugin roots, not
  restoring selected execution environments. No executable fix inferred.
- **[#8990 — update environment_context on resume](https://github.com/openai/codex/pull/8990).**
  Closed unmerged 2026-01-12 (`merged_at: null`). It refreshes model context about
  current settings, not executor routing. A nonnull GitHub `merge_commit_sha`
  alone was not treated as proof of merging.

## Closest open issue reports

- [#56517](https://github.com/openai/codex/issues/56517), open, updated
  2026-10-24: per-task local executor unavailable despite a connected desktop;
  other tasks work and later retries recover. Closest per-task availability
  symptom, but no deterministic cold-resume or lost-selection reproduction.
- [#58187](https://github.com/openai/codex/issues/58187), open, updated
  2026-11-01: exact error in an existing cloud task and a new task using the
  same offline environment. Allocation/connectivity symptoms differ from the
  observed local restart followed by `environments: []`.
- [#52531](https://github.com/openai/codex/issues/52531), open, updated
  2026-10-09: exec-server disconnect, failed capability query, then the exact
  unavailable-environment error. It does not establish persisted binding loss.
- [#56926](https://github.com/openai/codex/issues/56926), closed 2026-10-25 as a
  duplicate, explicitly says the closure is not evidence of recovery or a fix.

## Search coverage and limits

GitHub `/search/issues` queries below used `repo:openai/codex`, descending update
order, and no open/closed state restriction. Therefore both states were included.
Initial broad queries inspected the first 30 results; focused PR queries used
50 results and covered their full result sets unless noted. GitHub reported
`incomplete_results: false`; that does not guarantee indexing completeness.

- `"execution environment" resume` — 308 results, first 30.
- `"thread/resume" environments` — 118 results, first 30.
- `"environment selection"` — broad first 30.
- `"exec-server" resume` — 315 results, first 30.
- `is:pr environment resume in:title` — 1 result.
- `is:issue "No usable execution environment"` — all 14 results.
- `is:pr environment in:title updated:>=2026-10-01` — all 31 results.
- `is:pr environments resume in:body` — all 34 results.
- `is:pr persist environment in:title` — 1 result, #20520.
- `is:pr "thread/resume" environment in:body` — all 49 results.
- `is:pr environment restore in:title` — 1 unrelated setup-table result.
- `is:pr fork environment in:body` — 84 results, first 30.
- `is:issue environment resume in:title` — 1 publication/setup issue.

The anonymous search rate limit briefly returned 403 for four focused queries;
those queries subsequently succeeded. Candidate bodies, merge metadata and
selected patches/tests were read through `/repos/openai/codex/pulls/<id>` and
`/pulls/<id>/files`. No repository clone, broad commit-history sweep or binary
download was performed. Release availability of unmerged proposals is not
established; equivalent implementation through another PR remains for the
independent current-main investigation.
