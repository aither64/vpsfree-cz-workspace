# Latest stable Codex: cold-resume executor binding

Investigation date: 2026-11-01. Owner: implementer1. Read-only dependency
feasibility check; no runtime upgrade is authorized by this finding.

## Result

Official stable Codex **0.166.0** exists, but the inspected release notes and
targeted source provide **no evidenced fix** for restoring a per-thread executor
binding before automatic queued or goal work on cold resume. An upgrade cannot
be presented as resolving the current gate on this evidence.

## Release identity

- Stable tag: `rust-v0.166.0`; official release API reports `prerelease: false`
  and `draft: false`.
- Published: `2026-10-29T19:47:53Z`.
- Annotated tag object: `593389380740f7b4762771573c447ccfdc59742f`, dated
  `2026-10-29T17:44:31Z`.
- Resolved source commit: `6ff1e1ca3b30fc8b914720681fcf5fe62e95f856`.
- [Official release and notes](https://github.com/openai/codex/releases/tag/rust-v0.166.0),
  [latest stable API](https://api.github.com/repos/openai/codex/releases/latest),
  [tag resolution API](https://api.github.com/repos/openai/codex/git/tags/593389380740f7b4762771573c447ccfdc59742f).

The latest five release entries returned 0.166.0 stable, three 0.166.0 alpha
entries, and 0.165.0 stable. This finding does not assess main, unreleased
changes, or broader prerelease history.

## Relevant changes and source

- [PR #57227](https://github.com/openai/codex/pull/57227), commit
  `3047741b63abd7543ed78f0f8e0f703b0125ceea`, preserves acknowledged approval
  settings and permission profiles during resume/fork. Its persisted settings
  fields do not include environment selection.
- [PR #57232](https://github.com/openai/codex/pull/57232), commit
  `4fc522f5e0d3187af8047c4d666d67da3a27ef9b`, adds `codex queue --resume`.
  It queues the message, reads thread status, then sends a resume request with
  default options. It adds no executor selector or binding guarantee before
  automatic work. See [queue resume implementation](https://github.com/openai/codex/blob/6ff1e1ca3b30fc8b914720681fcf5fe62e95f856/codex-rs/tui/src/session_queue_commands.rs#L143).
- In 0.166.0, [ThreadResumeParams](https://github.com/openai/codex/blob/6ff1e1ca3b30fc8b914720681fcf5fe62e95f856/codex-rs/app-server-protocol/src/protocol/v2/thread.rs#L354)
  has no environment/executor selector. The explicit
  [thread-start environments field](https://github.com/openai/codex/blob/6ff1e1ca3b30fc8b914720681fcf5fe62e95f856/codex-rs/app-server-protocol/src/protocol/v2/thread.rs#L136)
  remains experimental. No supported generic-config prebinding key was found.
- [ThreadManager::resume_thread_with_history](https://github.com/openai/codex/blob/6ff1e1ca3b30fc8b914720681fcf5fe62e95f856/codex-rs/core/src/thread_manager.rs#L1427)
  constructs start options using defaults with no supplied or inherited
  environments. The inspected [spawn fallback](https://github.com/openai/codex/blob/6ff1e1ca3b30fc8b914720681fcf5fe62e95f856/codex-rs/core/src/thread_manager.rs#L2348)
  selects default environments when neither is supplied.
- [ThreadSettingsSnapshot](https://github.com/openai/codex/blob/6ff1e1ca3b30fc8b914720681fcf5fe62e95f856/codex-rs/protocol/src/protocol.rs#L2440)
  persists permissions, cwd, runtime workspace roots and other settings, but no
  environment selections. Runtime workspace roots explicitly exclude roots
  supplied by explicit environment selections.
- Shipping the standalone executor in this release establishes packaging
  availability, not persisted binding restoration.

## Limits and next decision

This was a bounded public-source and release investigation, not execution proof
or an exhaustive exclusion of internal mechanisms. Whether another uninspected
path provides the required behavior is unknown. No supported newer stable
solution was established. Current-version native proof remains with the assigned
implementer and reviewer; if it fails, the lead and user retain the product
decision. No tests, source builds, binary downloads, installations, runtime
changes, or inference requests were performed for this investigation.
