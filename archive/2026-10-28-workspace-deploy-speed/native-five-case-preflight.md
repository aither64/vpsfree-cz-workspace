Latest source is now55b87873 after the [captured-idle source/fold package](captured-idle-review.md). Native/HUP/VM execution remains HELD pending affected review and the separate unresolved admission/native-constraint disposition. The f737 run instructions and prefix below are historical/consumed.

# Exact-native five-case preflight — f7372e3f run FAILED

The single released batch completed with exit1; [actual result and reconciliation](native-five-case-result-f7372e3f.md). The prefix below is CONSUMED. Prepared instructions below are historical, not authorization for another run. Native/VM execution remains held pending lead disposition.

Implementer0, 2026-10-29. Session identity and both DEV_SESSION variables match
`2026-10-28-workspace-deploy-speed` in `/home/aither/workspace/ai/vpsfree.cz`.
Retained Sol/xhigh/workspace_write unchanged. Runtime HEAD is
`f7372e3f3bea6f8172f9369c866df1e49a56b680`, tree
`65d0de4b9fedca59cfd2d5021b7a8c9ba2aceb07`; index/worktree clean.

After the failed42f transition-lock setup run, lead assigned the
[complete local setup repair and non-native smoke](native-portal-setup-repair.md).
It is committed and passes real portal/owner setup, normal watch without
coverage, HTTP read, ordinary stop, race and tagged compile-only. No native retry
is released. [Actual42f result/effects](native-five-case-result-42f1711f.md),
[consumed42f preflight](native-five-case-preflight-42f1711f.md) and all earlier
failures remain preserved. Current source is ready for lead inspection and
separate disposition. Native/VM execution remains HELD.

## Verified identities (read only)

- Raw executable: `/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/bin/codex`.
- Realpath: `/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/libexec/codex/bin/codex`.
- Exists/executable; SHA256 `d2af1cd0ea4187d413c237e80204e94ffcd5c7d8142840a662156b89750f54ae`.
  No native `--version` was executed in preflight. The released test itself checks
  and logs the actual `codex-cli 0.164.0` version.
- Assembly is separately `/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0`.
  Raw acceptance does not prove the composed workspace launcher or deployment.
- Fixture SHA256 `d2ffeafee77bb56b8ddaa937061dd442a941bb9d7571e522e8dfa8c741a2832c`.
- Current source/tree, exact fixture hash, full seven-group series, preserved
  42f/prefold refs and unchanged five input hashes:
  [native-portal-setup-final.json](native-portal-setup-final.json).
  Tagged compile-only matched these fixture bytes; the fold preserved the exact
  entire prefold tree with an empty ordinary diff.
- The [prior e2a evaluated identities](observer-review-remediation-after-eval.json)
  and [full input graph/history](observer-revision-history.md) remain historical.
  They are not asserted as this changed fixture's final source/package identities.
  Client b794 and every pin/lock blob are unchanged; no broad closure evaluation
  or product build was performed for this source-only fixture package.

## Prepared command and evidence

Working directory:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-28-workspace-deploy-speed/dev-workspace`.
After explicit lead run release, the attached watcher owns this ordinary command:

```sh
nix develop --command bash --noprofile --norc -c '
set -euo pipefail
for native_session_name in ${!DEV_SESSION_@}; do unset "$native_session_name"; done
export TMPDIR=/tmp
export DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/workspace-maintenance-native-five-f7372e3f-84a4cc7e0f96.absent-provider.json
test ! -e "$DEV_WORKSPACES_CODEX_PROVIDERS"
test "$(git rev-parse HEAD)" = f7372e3f3bea6f8172f9369c866df1e49a56b680
test "$(git rev-parse "HEAD^{tree}")" = 65d0de4b9fedca59cfd2d5021b7a8c9ba2aceb07
test -z "$(git status --porcelain=v1)"
export LIVE_SWITCH_CODEX=/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/bin/codex
test -x "$LIVE_SWITCH_CODEX"
exec go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run "^TestNativeWorkspaceMaintenanceDirectWait$" -count=1 -v
'
```

Unused unique artifact prefix, checked absent during preflight:
`/tmp/workspace-maintenance-native-five-f7372e3f-84a4cc7e0f96`.
No run artifacts or executable runner were created. At launch the executed
one-shot capture wrapper must establish `.log`, `.source` and `.owner` upfront,
retain its native tool handle, and write actual command exit to `.status` and
Python monotonic wall time to `.elapsed` on completion. Source record must bind
exact head/tree/clean status, fixture and five pin hashes, complete flake.lock
graph, native path/hash, command/environment and any final evaluated identities
required by the later run release. Prior e2a evaluations stay labeled historical.
Record wrapper/Go/test PID, PGID, ancestry and native children in `.owner`.
Do not reuse the earlier detached wrapper or overwrite any prior receipt.
An interrupted writer may leave status absent; preserve that fact in a separate
cancellation receipt instead of manufacturing a child exit code.

Five expected leaf cases: code_mode/strict=absent (declared real sleep before MCP);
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
Every case creates a private `/tmp/wmn-*` workspace/HOME/CODEX_HOME with native/
portal/private-owner sockets, profile symlink and loopback synthetic Responses
provider; its private `/tmp/wmns-*` user-state root is a separate owned sibling. Native
receives only its private HOME/CODEX_HOME and Nix PATH. The real production
ObserveActivity/private owner/HTTP drain/tail composition supplies proof. The
selected-profile MCP control subprocess is loopback-injected; authority/tmux
inventory is disposable and lifecycle helper refuses. No live workspace socket,
profile, systemd, host activation or session operation is selected. Systemd,
Invocation/multi-service recovery and full composition remain separate VM gates.

Normal fixture cleanup releases its FIFO once before native cleanup, closes and
joins only its clients/provider/owner, and SIGTERMs/waits only its own native
process group if normal exit was not proved. It removes only its own temporary
roots, including its separate wmns state root. Accepted HUP/exit assertions apply only to that exact owned daemon; failure
cleanup is not graceful-drain proof. Keep outer execution attached; do not detach
behind the monitor. Fixture daemons have separate groups, so tool CTRL-C alone
does not prove their exit. On cancellation, first revalidate exact owned ancestry,
argv/root/socket/group and use only the separately authorized normal signal.
Reconcile the test plus recorded native/helper descendants/listeners afterward;
no broad process match, force kill, live service or session cleanup.

Prior 74d/219e/fb77/diagnostic and b82 run logs/statuses remain untouched. The fb77 status and
elapsed are genuinely absent; its cancellation receipt retains unknown child
exit and reconciled ownership. Only the assigned fixture source and commit/fold
changed. Compile-only/format/whitespace passed; no native acceptance executed.
No native/probe/VM/build/push/reservation,
deployment/integration or lifecycle action occurred during this preparation.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
