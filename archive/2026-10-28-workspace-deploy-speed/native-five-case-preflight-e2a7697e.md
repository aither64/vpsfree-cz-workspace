# Exact-native five-case preflight — prepared, not executed

Implementer0, 2026-10-29. Session identity and both DEV_SESSION variables match
`2026-10-28-workspace-deploy-speed` in `/home/aither/workspace/ai/vpsfree.cz`.
Retained Sol/xhigh/workspace_write unchanged. Runtime HEAD is
`e2a7697ebdb6af35bdcc627f725b1f37c2984134`, tree
`fe038cf2a486b1ff3e6f8a89b8f17c961adb5867`; index/worktree clean.

Read the [affected packet](terminal-effects-review.md),
[original independent report](observer-revision-review-report.md),
[pending-proof diagnosis](pending-proof-diagnosis.md), failed native receipts,
current fixture run comments/isolation/cleanup and repository guidance. Lead now
reports focused e2a review completed with no findings. Execution remains HELD:
architect95868571 is assessing a genuine completed stock search/sleep step in one
existing positive case to exercise event/history digest matching. Current five
cases do not prove that path. No fixture change or run is authorized here.
If the assigned source changes, refresh this head/tree/command binding before
launch; do not run this stale e2a package.

## Verified identities (read only)

- Raw executable: `/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/bin/codex`.
- Realpath: `/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/libexec/codex/bin/codex`.
- Exists/executable; SHA256 `d2af1cd0ea4187d413c237e80204e94ffcd5c7d8142840a662156b89750f54ae`.
  No native `--version` was executed in preflight. The released test itself checks
  and logs the actual `codex-cli 0.164.0` version.
- Assembly is separately `/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0`.
  Raw acceptance does not prove the composed workspace launcher or deployment.
- Fixture SHA256 `878d794d40451118b1b58e595745788290573ddbcfa266eb0b0794a758782633`.
- Existing exact-head source/package/modules/client receipt:
  [observer-review-remediation-after-eval.json](observer-review-remediation-after-eval.json).
  Source `/nix/store/mkisnfz7wks5aczbj0vbviyaavzznbac-source`, package drv
  `/nix/store/piy5pz7i71jwd352pzzsixvpql8fbz51-dev-workspace-0.2.0.drv`,
  modules drv `/nix/store/c8qdl3adm8wz67lj2ybngfixvgx7x13f-dev-workspace-0.2.0-go-modules.drv`.
  Client b7940de0 and full input graph remain in the
  [history receipt](observer-revision-history.md). No broad evaluation/build was
  performed for this preflight.

## Prepared command and evidence

Working directory:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-28-workspace-deploy-speed/dev-workspace`.
After explicit lead run release, the attached watcher owns this ordinary command:

```sh
nix develop --command bash --noprofile --norc -c '
set -euo pipefail
for native_session_name in ${!DEV_SESSION_@}; do unset "$native_session_name"; done
export TMPDIR=/tmp
export DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/workspace-maintenance-native-five-e2a7697e-c34c39e45626.absent-provider.json
test ! -e "$DEV_WORKSPACES_CODEX_PROVIDERS"
test "$(git rev-parse HEAD)" = e2a7697ebdb6af35bdcc627f725b1f37c2984134
test "$(git rev-parse "HEAD^{tree}")" = fe038cf2a486b1ff3e6f8a89b8f17c961adb5867
test -z "$(git status --porcelain=v1)"
export LIVE_SWITCH_CODEX=/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/bin/codex
test -x "$LIVE_SWITCH_CODEX"
exec go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run "^TestNativeWorkspaceMaintenanceDirectWait$" -count=1 -v
'
```

Unused unique artifact prefix, checked absent during preflight:
`/tmp/workspace-maintenance-native-five-e2a7697e-c34c39e45626`.
No run artifacts or executable runner were created. At launch the executed
one-shot capture wrapper must establish `.log`, `.source` and `.owner` upfront,
retain its native tool handle, and write actual command exit to `.status` and
Python monotonic wall time to `.elapsed` on completion. Source record must bind
exact head/tree/clean status, fixture and five pin hashes, complete flake.lock
graph, native path/hash, command/environment and existing evaluated identities.
Record wrapper/Go/test PID, PGID, ancestry and native children in `.owner`.
Do not reuse the earlier detached wrapper or overwrite any prior receipt.
An interrupted writer may leave status absent; preserve that fact in a separate
cancellation receipt instead of manufacturing a child exit code.

Five expected leaf cases: code_mode/strict=absent;
code_mode_only/strict=absent; code_mode_only/strict=false (reader loss/no HUP);
code_mode_only/strict=true (policy refusal);
other-effect/code_mode/strict=absent (real FIFO-held yielded command).
Each has a 90s context: allow up to 450s of case contexts plus compile/setup/cleanup,
roughly 8–10min planning budget, not an established duration or automatic kill
deadline. Report overrun while retaining ownership. Require all five actual
results; zero tests, partial selection, source-only checks and old four-case
timing cannot establish acceptance. Finish on actual command exit. Concrete
failure/unexpected live effect/kernel build escalates promptly; no diagnosis by
retry, source edit or automatic next run. Silence alone never authorizes a stop.

## Monitor and disposable boundary

Selected package resolves to
`/nix/store/7wqvb8wdy58x94nh24k0kqnagqldfhvi-dev-workspace-0.2.0`.
Its schema 6 catalog has retained digest
`495ef6620926420612ee4988e69d03a4e975e41734a1a5e3208db65fcd731db7`,
verification_watcher gpt-6-luna/low, execution_access full_access; matching utility
TOML is `share/dev-workspace/agent-teams/utilities/verification_watcher-low.toml`,
identity `dw_af6ea530112c2a5e816254d08d217be90f4f5c713a51db96`,
danger-full-access/never. Native fresh-context delegation and a free slot are
available now. No watcher launched. On release use a NEW fork_turns=none
Luna/low utility, execute/report only, no edits/diagnosis/retry/nested agents.
Verify the session in its unsanitized shell before scrubbing only the test child.
If tools/capacity become unavailable, state that once and use the skill's visible
parent-monitor fallback; do not substitute another model or abandon ownership.

This is disposable MCP/native/HTTP injection, so the watcher may own the released
test. It does not launch an approval/activation driver or mutate real host state.
Every case creates private `/tmp/wmn-*` HOME/CODEX_HOME, native/portal/private-owner
sockets, profile symlink, state and loopback synthetic Responses provider. Native
receives only its private HOME/CODEX_HOME and Nix PATH. The real production
ObserveActivity/private owner/HTTP drain/tail composition supplies proof. The
selected-profile MCP control subprocess is loopback-injected; authority/tmux
inventory is disposable and lifecycle helper refuses. No live workspace socket,
profile, systemd, host activation or session operation is selected. Systemd,
Invocation/multi-service recovery and full composition remain separate VM gates.

Normal fixture cleanup releases its FIFO once before native cleanup, closes and
joins only its clients/provider/owner, and SIGTERMs/waits only its own native
process group if normal exit was not proved. It removes only its own temporary
root. Accepted HUP/exit assertions apply only to that exact owned daemon; failure
cleanup is not graceful-drain proof. Keep outer execution attached; do not detach
behind the monitor. Fixture daemons have separate groups, so tool CTRL-C alone
does not prove their exit. On cancellation, first revalidate exact owned ancestry,
argv/root/socket/group and use only the separately authorized normal signal.
Reconcile the test plus recorded native/helper descendants/listeners afterward;
no broad process match, force kill, live service or session cleanup.

Prior 74d/219e/fb77/diagnostic logs/statuses remain untouched. The fb77 status and
elapsed are genuinely absent; its cancellation receipt retains unknown child
exit and reconciled ownership. No test/native/probe/VM/build/push/reservation,
deployment/integration or lifecycle action occurred during this preparation.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
