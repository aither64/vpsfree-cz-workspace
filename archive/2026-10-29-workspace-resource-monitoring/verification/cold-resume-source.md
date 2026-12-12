# Cold activation source check

Exact tested target remains the raw installed Codex 0.165.0 executable:
`/nix/store/2rqwqchjlv6l2nw5l491pkhvrsijn50c-codex-package-0.165.0/libexec/codex/bin/codex`.
Generated experimental schemas came from that binary with an empty private home.
No App Server conversation or native/container integration ran during this check.

The formerly used Nix source path was no longer present. Matching source was
retrieved from the official tag archive:
https://codeload.github.com/openai/codex/tar.gz/refs/tags/rust-v0.165.0

Archive SHA-256: `4e066a7dbd1234efa7458c2b137161bb7ddde1dde6be4ed4c8f38e6c45f862ab`.
Cargo workspace version is 0.165.0. Exact Nix binary/source build equivalence
remains unproven; the actual-binary regression is required.

Paths below are relative to the tag's `codex-rs/`:

- `app-server-protocol/src/protocol/v2/thread.rs`: ThreadResumeParams lacks
  environments. ThreadForkParams has no destination environment selector.
  `config` is a general config bag, not an environment-selection API.
- `config/src/config_toml.rs`: no supported per-thread execution-environment
  binding field exists. Shell environment variables are process variables,
  not executor selection. No global default swap is a safe substitute.
- `app-server/src/request_processors/thread_processor.rs:4327`: cold resume
  starts StartThreadOptions with initial_history and config but no environments.
- `core/src/thread_manager.rs:346`: new options default environments and inherited
  environments to None. Lines 2213–2237 choose defaults for an ordinary root
  thread when neither is supplied; loaded native subagent inheritance is a
  separate path, not a root-resume binding mechanism.
- `core/src/environment_selection.rs:118`: default requests come from the
  EnvironmentManager's default IDs. Default-none yields an empty selection.
- `protocol/src/protocol.rs:3278` and `:3454`: SessionMeta and TurnContextItem
  persist cwd/roots/model/permissions but no execution-environment selection.
- `app-server/src/request_processors/thread_processor.rs:4567`: after cold resume,
  goal snapshot and idle lifecycle emission can admit automatic work before a
  client's next turn override. Later rebind does not establish cold ordering.
- `app-server/src/request_processors/thread_processor.rs:5199` and
  `app-server/src/request_processors.rs:621`: the loaded resume response calls
  apply_live_thread_settings, which emits Some(environment_selections()).
  Thus actual Thread.environments is observable in cold loaded metadata.

Exact installed schema describes Thread.environments as null when unloaded or
not exposed, an empty array when no environment is selected, and an ordered
array of ThreadEnvironment otherwise. ThreadEnvironment has required
`environmentId`, `cwd`, `runtimeWorkspaceRoots`. The regression also requires
actual alpha-only sentinel effects; metadata alone cannot establish routing.

The added optional release gate preserves the already passed baseline, restarts
only the private App Server with the same home/database/config, cold resumes
alpha without turn rebind, and attempts a native command. It records the
metadata/tool/filesystem observations and fails nonzero if the prerequisite
contract fails. Queue/goal/fork/member/dynamic/mixed-mode expansion is blocked
on this first gate. No result is claimed until reviewed execution.

The owned downloaded archive/source scratch was removed after these citations
were recorded. No native rebuild, upgrade, real authentication or live settings
mutation was performed.
