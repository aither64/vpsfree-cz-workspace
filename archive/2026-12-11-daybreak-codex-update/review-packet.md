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
| codex-web | d69f424f00757c503f34ec54aab0aa118ec137e4 | 9a4c299ed016fc183a58fc857b9a5769c023957a |
| dev-workspace | c360567db432eb33fc7633094ec1f0e0489f7039 | 144638e066fa68dee1d407ece88e523281f3806e, 3ff50d7f60a88acb2d75c5c98f8006e1cd572baa |
| workspace | aeb571cce430ad9bdf78e953ef9cf60453f04c2c | a8655eb050050b8f309000e965f4230a0eda7559 |
| vpsfree-cz-configuration | 904b1953087aaa8ac501277338d94da7e35a5ede | be5fac92f48e75ae4e946fe0b318b0846fb6bac9 |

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

The first review covered db2c7c5, eab9893, cc4fb01 and 74736e9. Its
two Important findings concerned ordinary transient-error continuation and
proof that a queue submission was refused. Both have been addressed on
the new heads above. The native rollout projection preserves the original
program for the retry proof. Turns with an explicit access program now require
manual continuation. Earlier snapshots with no program retain their prior
serialized representation. The portal disables queueing when the preference
is visible, proves a native queue refusal for the original client input ID
and lets the operator send the retained draft directly. The generic browser
sender clears its pending queue ID only on a matching deterministic refusal.
Consumer pins were regenerated and consolidated. The Go, browser contract and
focused proof/HTTP tests passed. No stateful deployment occurred.

The second review found a pending upload binding could survive a definitive
queue refusal. The application now releases that exact attachment binding.
The client exposes this through an optional upload capability. Focused checks
for discarding or directly sending attachments, deterministic queue refusal,
and explicit-program continuation passed. The final runtime also includes
the current master image viewer. Its template conflict was resolved by retaining
the dialog and incrementing the shared app.js URL to v105. The feature commits
and both generated consumer selections are consolidated. The contract check
passed on all four final revisions. Check the client/portal attachment interface,
handler failure paths, current base composition and full final series. The
exact binary received daybreak_blue and standard in a local provider test on
the same gpt-6-sol/high worker, using disposable login state.

Final review of 9a4c299e/2b712bb5/f7287851/a8eeddad found no material
issues. After that review, only the browser fixture was corrected and the
two consumer selections regenerated. The test originally checked for a visible
queue button on the stopped Team tab. It now restores the active fixture,
opens the conversation and asserts the Daybreak-specific button explanation.
The complete worker settings test passed in 34.5 seconds at 3ff50d7f.
The chat image browser test passed against the identical production code.
The lead verified the test-only diff, final consumer pins and unchanged
production code directly. No additional review lanes resulted.
