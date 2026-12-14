# Final review of Astra, Codex and aitherdev

User request in this thread, “update the default astra model in the workspace portal to 6.3-astra. see if we can update codex to the latest version (whatever is in numtide). aitherdev also still runs on nixos 26.05 when vpsfree-cz-configuration has 26.11, so you can update it. deploy it and merge after verification.”

See [design and acceptance](design.md), [plan](plan.md), [progress](state.md).
Use worktrees/2026-12-14-astra-63-aitherdev/<name> from the shared root.
All branches use that slug and target master. Review the complete series and
final git diff of each range below. Matching <name>.patch files are local.
The workspace range starts at remote master and excludes unpublished tracking.

High risk due to experimental protocol, retained sessions, host and native
upgrade order. All four lanes. No retained member in this threadless initiative.
Independent standalone installed delegated reviewer gpt-6.2-sol xhigh.
Trust the local development operator as in runtime AGENTS. Preserve existing
remote client, private data, startup and retry contracts. Review compatibility
and behavior of the changes, no offensive testing or probing.

## Complete history
### codex-web from 662375a61c6dd1618a90571ee9f4a79db5c3aa93
aac93d0a3eaaa08b8fde5c9ecb8c051f53d238d2 codex: support the 0.177.3 turn schema and prompted Luna catalog
 codex/ephemeral.go                                 |   4 +-
 codex/ephemeral_integration_test.go                |  44 +++++-
 codex/ephemeral_luna_models_0177.json              | 168 +++++++++++++++++++++
 codex/ephemeral_test.go                            |   3 +-
 codex/prompted_ephemeral_test.go                   |   8 +-
 .../prompted-ephemeral-models-0.177.provenance     |  13 ++
 codex/turn_context.go                              |   4 +-
 codex/turn_context_test.go                         |   5 +-
 docs/reference.md                                  |  24 ++-
 skills/update-codex-web/SKILL.md                   |  13 +-
 .../update-codex-web/scripts/refresh-catalogs.py   |  31 ++--
 test/codex_protocol_contract.py                    |  10 +-
 12 files changed, 290 insertions(+), 37 deletions(-)
### dev-workspace from cef40bf9c67fbccee83dd984bea182ccff0035d8
611ac62d1f75c2f3b34737c3b9ad60c253b554eb teams: keep Astra 6.3 when projecting Pi presets
200bc3ddca3bc5706d9cbd59d07787a10898f9e6 codex: select Numtide 0.177.3 and its prompted Luna catalog
 docs/codex-package.md                              | 24 +++---
 docs/pi-teams.md                                   |  4 +-
 docs/session-preparations.md                       | 12 +--
 flake.lock                                         | 16 ++--
 flake.nix                                          |  6 +-
 nix/workspace-portal.nix                           |  6 +-
 .../workspace-portal/goal_product_native_test.go   | 78 +++++++++---------
 portal/cmd/workspace-portal/naming_runtime.go      |  6 +-
 .../naming_runtime_integration_test.go             | 20 ++---
 portal/cmd/workspace-portal/naming_runtime_test.go | 16 ++--
 .../team_reporting_native_integration_test.go      | 18 ++--
 portal/go.mod                                      |  2 +-
 portal/go.sum                                      |  4 +-
 portal/internal/teamruntime/pi_presets.go          |  4 +
 portal/internal/teamruntime/pi_presets_test.go     | 11 +++
 .../workspacecodex/goal_budget_native_test.go      | 96 +++++++++++++++++-----
 .../workspacecodex/goal_policy_native_test.go      |  2 +-
 .../workspacecodex/queue_notice_native_test.go     |  2 +-
 skills/update-dev-workspace-codex/SKILL.md         |  4 +-
 test/workspace_protocol_contract.py                |  5 +-
 20 files changed, 208 insertions(+), 128 deletions(-)
### vpsfree-cz-configuration from 5d10674376173165caa9294222ee87679b72b04e
d385334cca5b2e522edef0e47c9d0791265eecbe aitherdev: use Home Manager 26.11 with stable NixOS
0225d5ec1e3fc2426bee905ae8bc8336ad52eac0 inputs: set devWorkspace to 200bc3dd
 flake.lock | 30 +++++++++++++++---------------
 flake.nix  |  2 +-
 2 files changed, 16 insertions(+), 16 deletions(-)
### workspace from ad4c467d30f054466fefe7e447b3441b05d069f9
88bdbd9df3adb951b460bf0a96e198b4f861d86e portal: use GPT-6.3 Astra for new Astra roles
34ac80c1a0d515b1cdd233ba084b94042f0085a2 workspace: select the Astra 6.3 and Codex 0.177.3 runtime
 AGENTS.md                       |  4 ++--
 config/agent-teams.nix          |  4 ++--
 config/pi-models.json           | 22 ++++++++++++++++++++++
 config/pi-providers.json        | 27 +++++++++++++++++++++++++++
 docs/agent-teams.md             |  5 +++--
 flake.lock                      | 24 ++++++++++++------------
 flake.nix                       | 10 +++++-----
 test/agent_instructions_test.rb |  4 +++-
 8 files changed, 76 insertions(+), 24 deletions(-)

## Scope and history disposition

No superseded iterations, repeated update streams, fixups or locally authored
migrations. The first comparison only covered state/migrations. Full comparison
of all SQL files in the exact sources found one released upstream addition,
codex-rs/state/thread_history_migrations/0010_thread_turn_client_id.sql.
It adds nullable TEXT client_turn_id to thread_turns. Upstream merged and
released it in the selected native source 58a34cde. It ships in the immutable
Numtide binary, has not yet been deployed here and is not ours to rewrite.
No other SQL changed. Both runtime migrators ignore newer applied versions,
retaining checksum validation for known migrations. Verify new-writer upgrade
and the 0.175 reader only on a full disposable snapshot. No downgrade write
guarantee. Roll forward under the original operation. Existing catalogs and Pi projections have
released/retained consumers. Do not remove them. Saved teams stay unchanged.
codex-web owns the App Server client, default-mode omission, strict and prompted
catalog contracts. One compatibility commit binds source, generated resource,
prompted selector and protocol validation for the new native release. No new
public method or broad strict allowance. dev-workspace consumes the library
via Go and Nix. Pi projection is separate from the release. Native selection,
matching Go/Nix dependency, vendor hash, naming guards, fixtures and validator
move together because unmatched versions prevent naming startup. Numtide
92ed3c3ffc6ce4331415c5167b7f84068b9a4d46 with unchanged upstream graph,
no private build. Configuration independently updates Home Manager to 26.11
and pins devWorkspace through confctl once. Workspace adds preset defaults,
Pi route and checks together and selects the runtime once through the nested
input. Both runtime pins include the same transitive updates. No extension,
other channel, saved roster, stateVersion, Pi SDK, unrelated host or client
change. Preserve Sol and Luna. No reboot or broad rollback. System first,
then user profile under managed maintenance, recover forward on the original
attempt. Test exact native, disposable resume/fork and old-reader behavior,
packages, service continuity, model availability and live identities before
fast-forward integration.

## Documentation and checks

* Public client consumers and maintainers use codex-web docs/reference.md and
  skills/update-codex-web for resource derivation, exact combinations and test
  invocation. Evidence in catalog bytes, provenance and selector tests.
* Package maintainers use dev-workspace docs/codex-package.md, docs/session-preparations.md
  and skills/update-dev-workspace-codex for startup and state compatibility.
  docs/pi-teams.md explains retained projection for operators, backed by Go tests.
* Workspace operators and agents use docs/agent-teams.md and AGENTS.md for new
  roles, backed by config/agent-teams.nix and flake assertions.
* Configuration's existing operations/porting and codex-deepseek-aitherdev guides
  still apply. No new recurring steps. Individual rollout evidence belongs here.
* Passed signed no-build closure proof, exact schema and fixed settings scripts,
  DeepSeek validation, focused Go tests including tagged catalog controls, browser
  syntax, Go pin consistency, fresh Nix vendor output, Pi and naming tests, Nix
  catalog evaluation and Ruby instructions (10 tests, 238 assertions), Overcommit,
  actual machine evaluation and bin/check-dev-workspace-deployment. See session
  logs and state. No live activation or merge claimed yet.

## Final fixture changes

The previous review covered the same production sources at 16f5a606,
54a79f14, fc3fe607 and 79c2f1f13. The ordinary positive control now opts
into descriptions and immediate questions only for 0.177.3. Production
requests retain native defaults. The native fixtures with a synthetic loopback provider now discover
deferred goal tools before calling them, correlate results to search IDs
and check explicit namespaces. The selected profile in the reporting fixture
now provides the compiled helper used by current forwarding. No changes to
the runtime defaults or reporting policy. Folded the changes into their
owning commits, regenerated each downstream pin once and checked the full
ranges against remote defaults. The runtime lock, go get, go mod tidy,
new Nix vendor output and positive/negative pin contracts match.
The site and confctl locks differ from the earlier review only in these two
transitive source identities. Current published candidate heads above.

The 0.177.3 catalog test, Pi, naming, goal discovery and budget fixture
checks passed in nix develop. Native diagnostics passed real creation,
continuation, pause, amendment, budget exhaustion and migration (see state).
The workspace Ruby suite passed 10/238 and bin/check-dev-workspace-deployment
passed with the same runtime. Machine evaluation and hook checks passed.
Recheck the affected fixture, package and history lanes. After review, verify
final native checks and packages, then the pinned Pi SDK on the configured
provider before any deployment.
