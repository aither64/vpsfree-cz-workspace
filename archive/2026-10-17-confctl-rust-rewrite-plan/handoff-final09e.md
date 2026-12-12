# Rust SDK integration and current configuration handoff

The registry `vpsadmin-client 0.1.0` integration and upstream guarded input/startup
ports are implemented, reviewed and published. Intentional API7/known-auth and
Rust1.95 boundaries remain documented; unknown authentication steps fail closed.

Product feature:
https://github.com/vpsfreecz/confctl/tree/2026-10-17-confctl-rust-rewrite-plan-product
Final09e248e791186b2e8b0123bee5fbb007adcc0261. Full63 history independently reviewed,
normal hooks and affected corrections checked, local default and Nix public
package618passed/0failed/2ignored each. Installed smoke/shell/manual/notices/closure
passed. Hosted Rust and native x86/ARM jobs passed:
https://github.com/vpsfreecz/confctl/actions/runs/40207207433
Featureguard Tests skipped, not a VM test pass. Earlier package failures retain
their exact identities; repaired mirror lifetime and fixture readiness regressions
passed in final qualification.

Configuration feature:
https://github.com/vpsfreecz/vpsfree-cz-configuration/tree/2026-10-17-confctl-rust-rewrite-plan
Final76f70b0b0a376bcf0ba1d788153fa4d2a91b0f6f, includes current defaultb167cd4.
Two owned commits: unchanged typed site migration and one generated final09e pin.
Paired independent review found no issues; normal hooks/quickchecks and guarded
settings/actual shell selection passed. Only required provider lock nodes changed;
all current default updates retained. Old0c3/provider9d recovery pair preserved.
No push-triggered site CI exists (exact list empty); no schedule/manual dispatch.

Clean test worktree:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-confctl-rust-rewrite-plan/vpsfree-cz-configuration`

Qualified and actual site-selected executable:
`/nix/store/69z2l727gy57vhxvlg0jhbf6ig0071yc-confctl-rust-3.0.0/bin/confctl`

Initial command (not executed as a site operation during handoff):

```sh
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-confctl-rust-rewrite-plan/vpsfree-cz-configuration
/nix/store/69z2l727gy57vhxvlg0jhbf6ig0071yc-confctl-rust-3.0.0/bin/confctl --help
```

The actual tools shell selects this exact source/derivation/output; independent
Ruby tooling remains. Shell entry and site inventory/runtime/host operations were
not run. Software rollback uses matched old pin/settings/scripts and matched old
helper wrapper/producer/JSON; preserve kernelJSON/list/generation state and use
one writer version. No database migration. See site migration guide for partial
file effects and tracked-file source inclusion.

Both features ready, awaiting explicit merge approval. Remote defaults unchanged.
No production deployment, new VM campaign, live API operation, profile/GC or session
lifecycle action. Session stays active/open; no operation owned by the completed
packages remains running. Review packets, inventory, results and recovery details
are linked from state.md.

Portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-17-confctl-rust-rewrite-plan/
