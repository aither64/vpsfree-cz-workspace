---
lifecycle: active
---

# 2026-10-18-portal-message-recovery

## Status

- Phase: package and exact aitherdev build verification. Implementation, quick checks and independent review are complete.
- Full Go suite, Chromium/Firefox recovery-display regression, existing paging regression and final deployment contract passed. Package/host builds are running under the verification watcher; no deployment or integration yet.
- Published heads: dev-workspace d3de362f5d8fa86bbf0c4865b0766eb614cf4e2b; workspace 5ab415afbe766a16267b7ebd5c0646eecfb310e3; configuration e9dddabf713ab6ee4b4ef24b969ebd68932346dd.
- Blocking activation: explicit permission to stop this initiative's shell-only tmux session and enable native coordination is pending. Last observed aitherdev reservation belongs to another initiative.
- Integration authorized for dev-workspace/master, workspace/master and vpsfree-cz-configuration/master after successful deployment verification.

## Phase checklist

- [x] Investigate behavior and settle user choices.
- [x] Implement and complete quick checks.
- [x] Commit intended deliverable and independent final review.
- [ ] Longer checks and CI.
- [ ] Deploy and verify aitherdev.
- [ ] Integrate exact final heads and complete handoff.

## Next actions

Collect build and current-head CI evidence. After explicit shell-stop permission,
use normal native startup and coordinated deployment admission. Preserve the
foreign reservation; do not bypass it. Verify deployment before authorized
master merges. No archive, delete or session closure is authorized.

## Documentation

## Repositories

## Commands run

## Results

Initial inspection: exact-text send matching leaves earlier unknown attempts
unresolved after revised wording. Index payload warnings bypass the shared
notice controller. Approximate timestamps use turn timing while asynchronous
rollout metadata supplies exact item times.

## Open questions

## Cleanup

## Implementation checkpoint

- Worktrees: worktrees/2026-10-18-portal-message-recovery/{dev-workspace,workspace,vpsfree-cz-configuration}; branches use the same slug.
- Source base: dev-workspace 705301228f726bcc9c5e0b516abc03f6f6c995cf; configuration base 30a20d0ea78afb9854be0845b68a1974ec069b2d. Workspace helper started at then-remote master; rebase onto current shared master before review.
- Quick checks: Nix Node syntax and Go tests TestIndexStatusDistinguishesColdLoadingFromRefreshFailure and TestShippedBrowserClientMatchesSessionAPI passed (1.081s). The latter includes actual shared refresh-controller fake-clock contracts.
- Test environment: set DEV_WORKSPACES_CODEX_PROVIDERS to an absent path beneath Nix's TMPDIR; otherwise /etc/dev-workspaces/codex-providers.json is discovered and unnamed test workspaces fail provider-state identity validation. Unsetting the variable retains that host default and is insufficient.
- Configuration worktree post-checkout initially lacked hook gems; retrying native registration from its Nix development shell succeeded. Hooks remain enabled.
- Timestamp grace uses one shared notice for the current thread's metadata-loading episode, retaining exact times by stable entry identity. This avoids a timer/listener for every transcript item.

## Native coordination ownership handoff

The external conversation continues to own implementation and operations. Native
coordinator admission requires a retained conversation, so normal startup will
create an idle native owner from the committed tracking snapshot. Its initial
instruction forbids edits, mutations, delegation and session closure. This
checkpoint is the required genuine coordination-identity handoff, not a routine
per-command tracking commit. No roster member or implementation assignment is
being added.

Final portal head before review: 7ec8bf528e0030c9df3a43d8aed19d5e1ada3474.
Quick checks passed again after history consolidation (1.042s). The source has
four focused commits, with each behavior and the combined browser regression
separate. There are no migrations. Configuration pin iterations are consolidated
to one generated commit; workspace uses one nested-runtime pin commit.

The stale source CI cancellation request returned HTTP 403 (token cannot cancel
Actions runs). Do not repeat that unauthorized request or cancel current-head
runs. Aitherdev is reserved by 2026-10-18-provider-switch-redesign; prepare and
verify independently, then queue through the coordinator without bypassing it.

## Review checkpoint

Independent final reviewer launched through the installed fallback: gpt-6-astra,
xhigh, native task /root/portal_final_review; catalog digest
ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376.
All four lanes requested. Complete branch inventory and final diffs are in
branch-inventory.json and review-packet.md. No retained reviewer exists.
The composed deployment contract passed at source 7ec8bf528e0030c9df3a43d8aed19d5e1ada3474.

Normal native conversation creation refuses because the threadless initiative
still has its shell-only runtime. Explicit permission to stop that owned shell
was requested asynchronously. This is required before normal native creation
and automatic coordinator admission; no ledger or manifest bypass is permitted.
Source review and verification continue independently.

## Source verification environment failure

First watcher completed its assigned operation and reported suite exit 1 (81.24s).
All packages except web passed; four existing recovery tests failed binding Unix
sockets beneath /tmp/nix-shell.*/TestLongRecoveryName*/007/codex.sock. These exceed
the Unix socket path limit. This is environmental, unrelated to changed source.
The script stopped before browser tests. Preserve source-go.log and original
source-verification.json. Rerun under a fresh watcher with TMPDIR=/tmp inside the
Nix environment; use separate shorttmp logs/results. No source change needed.

## Verification progress

- Full Go suite passed with TMPDIR=/tmp at source 421142e3 (73.87s).
- Existing Playwright paging regression passed (18.58s), including retained
  anchor identity after the timestamp-node fix.
- New browser regression initially needed fixture corrections: clock startup
  must wait for asynchronous application initialization before ticking timer 0;
  saved send receipts must be seeded in sessionStorage, not localStorage. These
  are test-only changes folded into the owning browser commit, not product
  design changes. Each failed run and its evidence is retained separately.
- Current source head ee87cdf86e81ebcf4b781f7a6b247b5fafec13cd is under a fresh
  focused browser watcher. Deployment pins will be refreshed once tests settle.
- Selected runtime changed while a native artifact command waited; it refused
  as superseded. Rerunning through the stable selected command succeeded. Current
  package is /nix/store/a5dcgj4hxcf6q87agjnpp20ls9jn004d-dev-workspace-0.2.0;
  its coordination guidance was loaded and its catalog policy digest is unchanged.

## Verified browser head

Source d3de362f5d8fa86bbf0c4865b0766eb614cf4e2b passes the complete new
Chromium/Firefox browser regression (19.24s Go test, 27.08s watcher operation).
Both engines exercised unknown receipt retry, revised draft preservation,
attachment ID retention, failed/successful dismissal and reload persistence,
thread changes, timestamp exact/fallback retention and selection identity,
index warning/loading grace and immediate authorization errors.

The full Go suite and existing paging browser test passed at the identical
production-code tree (421142e3); subsequent changes are solely browser fixture
startup, storage and network-clock synchronization. Final package checks will
verify the final committed tree. Source failure evidence remains retained.

Independent review has no unresolved Blocking/Important findings. Its Advisory
configuration predecessor message is corrected by regenerating the final
channel update from its actual 70530122 predecessor. No migrations or repeated
pin streams remain. Next: final pins, package and exact aitherdev builds.
