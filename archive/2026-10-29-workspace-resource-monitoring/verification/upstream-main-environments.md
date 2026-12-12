# Unreleased Codex main: cold-resume environment binding

Investigated 2026-11-01; main resolved at 17:13:18 UTC. Owner: architect0.
Exact session identity and retained Astra/xhigh/workspace-write roster verified.
Read-only official public source/history investigation; no native execution,
build, installation, credential access, external message or runtime change.

## Conclusion

**No fix for the required root-thread cold-resume binding was found in the
inspected current-main paths.** Main still starts a cold-resumed thread without
an explicit environment selection and falls back to the manager's defaults.
Saved capability roots do not recreate that selection. This is source evidence,
not a runtime test of main; the reproduced failure remains on installed 0.165.0.

The exact historical proposal, [PR #20520](https://github.com/openai/codex/pull/20520),
was closed as an unmerged draft. Its head is not an ancestor of the inspected
main, and the corresponding persistence/restoration behavior is absent from
the paths below. No supported newer release or prebuilt fixing this gate was
established. Full product adoption remains blocked; single-host authentication
is unchanged and is not this blocker.

Complementary evidence:

- [Actual 0.165.0 cold-gate failure](coldgate-results.md).
- [Stable 0.166.0 source/release inspection](latest-stable-cold-resume.md).
- [Independent issue/PR search and candidate patch inspection](upstream-environment-issues-prs.md).

## Pinned source and restore ordering

Official main SHA: **`4b4a5cf25aa5b064c866218b405c848745fd280f`**,
commit time `2026-11-01T16:44:41Z`, “Use local Bazel for voice release builds
(#58727)”. Resolved using the public
[commits API](https://api.github.com/repos/openai/codex/commits/main).
All source links below are pinned to that SHA.

1. [ThreadResumeParams](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/app-server-protocol/src/protocol/v2/thread.rs#L354)
   and ordinary `ThreadForkParams` (line 544) have no environment selector;
   `thread/start.environments` remains experimental (line 144). No supported
   per-thread prebinding key was found in the inspected config schema. This
   absence alone is not the conclusion: the restore path was inspected too.
2. [Persisted resume metadata](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/app-server/src/request_processors/thread_processor.rs#L4594)
   restores permissions and merges thread metadata into configuration. Actual
   [cold startup](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/app-server/src/request_processors/thread_processor.rs#L4333)
   supplies history, trace and client extensions, then uses
   `..StartThreadOptions::new(config)`. The
   [constructor](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/core/src/thread_manager.rs#L395)
   sets both supplied and inherited environments to `None`.
3. [Core selection](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/core/src/thread_manager.rs#L2354)
   uses explicit selections, or a captured/inherited snapshot for applicable
   subagent startup, otherwise
   [manager defaults](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/core/src/environment_selection.rs#L120).
   The environment provider is a
   [startup transport/default snapshot](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/exec-server/src/environment_provider.rs#L13),
   not a per-thread persisted binding registry. `environments.toml` is loaded
   from the native home at
   [environment_toml.rs:234](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/exec-server/src/environment_toml.rs#L234).
4. Persistence has a subtle but insufficient adjacent mechanism:
   [SessionMeta.selected_capability_roots](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/protocol/src/protocol.rs#L3477).
   [Session startup](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/core/src/session/mod.rs#L678)
   restores these roots, then builds selections by mapping the already chosen
   `environment_requests` through `TurnEnvironmentSelection::new`. It does not
   infer/select environments from those roots. With no requests the resulting
   selection remains empty. Neither
   [ThreadSettingsSnapshot](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/protocol/src/protocol.rs#L2451)
   nor [TurnContextItem](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/protocol/src/protocol.rs#L3594)
   contains selected environments. Runtime workspace roots explicitly exclude
   roots supplied by explicit environment selection.
5. After this startup, daemon recovery
   [invokes idle work before unloading](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/app-server/src/request_processors/thread_processor.rs#L4361).
   Client resume sends its response, then
   [emits goal snapshot and idle lifecycle](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/app-server/src/request_processors/thread_processor.rs#L4576).
   There is no client turn-rebind barrier in this ordering. A later explicit
   turn cannot guarantee binding before automatic queued/goal work.

Loaded-parent fork/context capture is distinct: it can inherit a live snapshot
([fork options](https://github.com/openai/codex/blob/4b4a5cf25aa5b064c866218b405c848745fd280f/codex-rs/core/src/thread_manager.rs#L1631)).
That does not restore a root thread after process restart or establish the new
development session's destination binding during an ordinary fork.

## Targeted unreleased history and proposals

History queries used the pinned main, the inspected protocol/thread-manager/
session/environment-provider paths, and `since=2026-10-29T17:44:31Z` (the stable
0.166.0 tag date). Each path returned fewer than the 100-result page size.
This is a bounded date/path search, not an exhaustive ancestry or PR search.
The two relevant additions were:

- [#58406 / 615be37b2b0901b6d6810c37f02c1c7e96c99a15](https://github.com/openai/codex/commit/615be37b2b0901b6d6810c37f02c1c7e96c99a15):
  Rust host APIs for inherited instructions and execution policy. Their docs
  require hosts to reapply them on cold resume. Execution policy here means
  command approval/rules, not executor selection; no public resume binding.
- [#58390 / cbe16d525c2d7362fc3d4726143288e932905daa](https://github.com/openai/codex/commit/cbe16d525c2d7362fc3d4726143288e932905daa):
  captures live parent context for host-managed child startup. It does not
  persist root-thread selections for cold resume.

For **#20520**, the official
[head-to-main comparison](https://api.github.com/repos/openai/codex/compare/97e1ace5b90fe25ebd8258e5b72a1320a8957a8c...4b4a5cf25aa5b064c866218b405c848745fd280f)
reported `diverged`, ahead 6901 / behind 19, merge base
`6014b6679ffbd92eeddffa3ad7b4402be6a7fefe`. Ancestry alone would not rule out
squash/reimplementation; the current persistence/startup inspection above is
the behavioral cross-check. Implementer1's patch inspection found persistence
in `TurnContextItem` and restoration before spawn, but a latest-nonempty scan,
no resume selector, and no fresh-process automatic-work regression. The PR
body says its tests were not run. Treat it as a relevant design reference,
not a supported fix or proof of all required semantics.

The independent report also distinguishes open draft **#31116** (child reloads,
normal resume explicitly unchanged), merged **#55375** (child eviction behind
an off-by-default feature), and merged **#57866** (retry a failed transport while
the environment remains selected). None establishes the missing root binding.
Merged status does not establish inclusion in a particular prebuilt; the report
records exact 0.166.0 ancestry where checked.

## What remains necessary to lift the gate

A candidate must restore the saved selection, or accept an explicit replacement,
**before thread startup exposes automatic work**. It must preserve explicit
empty-selection semantics, refuse missing/wrong executor identities without
host fallback, and distinguish a fork's new destination from source ownership.
The existing disposable cold gate must pass against the candidate binary, then
fresh-server queued/goal ordering, member/utility/child bindings, fork and mixed
legacy-mode cases must pass. No such main binary was built or tested here.

No equivalent fix was found in the inspected paths; this does not exclude an
uninspected internal mechanism or future change. Small downloaded public source
files were held only in an owned temporary directory and removed after recording
these immutable citations. No project source, live session or auth state changed.
