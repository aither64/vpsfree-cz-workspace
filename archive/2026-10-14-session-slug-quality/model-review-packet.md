# Model compatibility correction: final committed review

Review all four affected lanes (general, architecture, scope and risk) under the
mandatory-change-review skill, retaining prior independent reviewer identity and
settings. Reuse your earlier completed naming/recovery review; assess affected
model-profile boundaries plus current whole-branch series/history. Overall high
risk because isolated native model actions and cross-project deployment are in
scope. No persistent state migrations; none merged/released/deployed/consumed.

Observed acceptance blocker: real helper returned utility_error/server in979ms;
original reported request did likewise in948ms. Actual selected provider has9
models and does not list GPT-5.5. Auth helper itself succeeds. Official Codex
models page fetched2026-10-14T22:24Z confirms GPT-5.5 retirement for ChatGPT sign-in
at2026-10-14T19:00Z (API-key access is unaffected). URL:
https://developers.openai.com/codex/models/

Correction: codex-web owns a one-model immutable Luna catalog derived from the
original Codex0.160.0 source metadata, changing only Luna tool_mode to direct.
Its unit test proves that full semantic relationship. New model/catalog pairing
is Luna/low+derived hash95a3b4...; original GPT-5.5/low+original catalog remains
supported for existing API-key callers. Existing private cwd/instructions,
startup catalog-origin proof, tool-disable policy, deadline, no model fallback,
provider selection and cleanup remain. Runtime selects Luna and exact catalog
through the pinned codex-web source. Ordinary conversation catalogs/settings
unchanged. This prevents CodeModeOnly from introducing a code executor.

Scope includes the demonstrated naming outage only. Do not expand model picker,
provider routing, native client version or endpoint/auth configuration. Trusted
local operator assumption from runtime AGENTS still applies. Browser and API
recovery remain as previously reviewed.

Quick verification: codex-web TestEphemeral suite passed2.215s, runtime focused
naming/preparation suite passed15.840s,24 browser contracts passed, tagged native
fixture compiles, whitespace and exact deployment contract passed. Measured
vendor hash from go mod vendor+nix hash path is U2Y3qfJ...; Nix develop built its
fixed-output dependency successfully. No long checks of correction yet.

Documentation: codex-web docs/reference.md owns supported profile/cross-project
contract; runtime docs/session-preparations.md and docs/workspace-portal.md
explain actual selection. Existing runtime README links those. Rollout evidence
stays in this initiative. Plan/design addendum records discovered blocker,
compatibility and final profile. Main agent applied user-facing writing skill.

Current branches follow. Each consumer contains one final runtime-pin update;
superseded consumer pins were consolidated and no deployment occurred. Runtime
has3 logical commits: task naming policy, request recovery, supported-model
selection+shared dependency. Vendor hash in recovery follows its import-set
change; subsequent hash in model selection follows the different shared-library
revision, not a repeated consumer pin stream. Codex-web has1 profile commit.
No superseded approach or migration history is intended to remain. Verify these
conclusions independently and report any problem. No migrations.

codex-web: 5f15b9293f9b1eef7469a34d7b2044c743160283..e1c16c2150105f26d23cf186d44fd28a3ba9c456
e1c16c2150105f26d23cf186d44fd28a3ba9c456 codex: support tool-free Luna utility turns

dev-workspace: ba8669b14536f72b559abc912bba8eac430111e4..4deccdbf11f195df9616d19270ef4cbc6d1da0d6
b9eb142a6e7779a24e132e42d34beb52f43b48cd portal: generate concise task-oriented session names
1853beb29e58db967553a52fa0895ba116e20386 portal: preserve requests when automatic naming fails
4deccdbf11f195df9616d19270ef4cbc6d1da0d6 portal: use a supported tool-free naming model

workspace: e9202f88e94cf5dddd86174df5388fa015a74245..dcbdcd501a2cb34bc58c3e28cae358778c1403c8
dcbdcd501a2cb34bc58c3e28cae358778c1403c8 workspace: select recoverable session naming runtime

vpsfree-cz-configuration: 661236f0b2cdebecafeaa0dd50bccc8634f898b2..db520499d50f615a8b031fc2434d970972983cba
db520499d50f615a8b031fc2434d970972983cba inputs: set devWorkspace to 4deccdbf

