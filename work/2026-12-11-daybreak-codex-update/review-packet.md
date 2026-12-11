# Manual Daybreak and Codex 0.175 review

Review the complete feature branches under
`worktrees/2026-12-11-daybreak-codex-update/` against these bases. The
session design and revised scope are in design.md and state.md. Assess
the whole series, including additive receipt fields and native scope, UI
consistency and the consumer pins. No existing site policy is being
changed. The user authorized explicit worker settings and the Numtide
upgrade as the portion to implement.

| Repository | Base | Commits in order |
| --- | --- | --- |
| codex-web | d69f424f00757c503f34ec54aab0aa118ec137e4 | db2c7c5241b48fb0bd206dd85cef56e678ebacf9 |
| dev-workspace | eee5aab473ed08c86a7e6e27d9556b85da5ca816 | 31149833a108d3fd3eabcc27d911152463a22924, eab98931725ceff94f181e594f84638ceae8d900 |
| workspace | 8be0ca65cf475220bdb5ac9bfb9b05042540ac37 | cc4fb01ca36125cfd54e06952e870c7da1ec8c26 |
| vpsfree-cz-configuration | 8fa3f4eadb87be5a6a011d2ac14fb002b7ee991d | 74736e9225dc6617727fd045b033da34b30c6035 |

Inspect each final diff with git diff BASE HEAD in that worktree.
No superseded dependency pins or database migrations in the candidate.
The client combines the preference contract with exact-release compatibility
and its fixtures because it targets a release-specific experimental protocol.
The runtime splits packaging from portal behavior. Both consumers select
the one published runtime. Configuration keeps its generated confctl message.
The portal's receipt reader is strict. Forward recovery requires the new
package when a new receipt contains the selected program.

The client owns native discovery, preference persistence, turn dispatch and
receipt checks. The application owns per-worker access, idle editing, recovery
and the settings popup. Verify no hidden policy selection is inferred, pending
or uncertain input keeps its original identity, and a queue that cannot select
Daybreak reports the limitation. A saved alias requires operator selection of a
specific model. Creation can use native thread settings and forks inherit native
metadata. The interface offered in the site UI is the worker settings dialog.

Documentation: codex-web docs/reference.md is the embedding and native-fixture
reference. Runtime docs/codex-providers.md is the operator how-to, and
docs/codex-package.md and docs/session-preparations.md cover the package and
naming boundary. Each is in the docs tree linked from the owning repository.
The four skills remain repository-owned. Release evidence is kept in the
initiative, not the configuration repository.

Quick checks: generated public and runtime native schema contracts, config
restrictions, catalog and exact signed package, full codex-web Go suite, 121
browser contract tests, manual wire selection, metadata save and queue refusal,
runtime compilation and naming gates, browser syntax and Go/Nix pin consistency.
The combined deployment contract passed. The first client suite invocation
exceeded the Unix socket pathname length in Nix's temp directory, then passed
using TMPDIR=/tmp. Native and integrated browser checks and builds follow review.
No live activation, default-branch integration or credentials-based canary.

High risk lanes: general, architecture, scope, risk and compatibility. No valid
retained lead thread or roster. Use the installed default review role,
gpt-6.1-sol/xhigh, in a fresh standalone thread.
