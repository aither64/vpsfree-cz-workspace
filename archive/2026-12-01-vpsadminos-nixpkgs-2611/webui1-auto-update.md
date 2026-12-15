# New vpsAdmin WebUI automatic update policy

## Final result

Reviewer0 found zero issues. The approved tag change was merged and verified at CONFIG master `78d856c66250ceab5056957cf3bb2ca3c05f0c28` before the shared APU fix.

The blog verification package finished before this work started. This package
owns only the update tag for `cz.vpsfree/vpsadmin/int.vpsadmin-webui1`.
The CONFIG repository is `git@github.com:vpsfreecz/vpsfree-cz-configuration.git`.
Registered worktree `configuration-webui1-auto-update` has feature branch
`2026-12-13-webui1-auto-update`.

- Base `3b3847d5ef47c63fa86aefd76db0939df3aaee05`, freshly verified CONFIG master.
- Head `78d856c66250ceab5056957cf3bb2ca3c05f0c28`, tree
  `a73513281451b5e8dd374cbee13472c4d1e37bea`.
- Complete series is one commit, `vpsadmin-config: enable auto-updates for new
  WebUI`. The only file is
  `cluster/cz.vpsfree/vpsadmin/int.vpsadmin-webui1/module.nix`.
  The only change replaces `manual-update` with `auto-update` in the
  existing tag list. No migrations, pin updates, repeated streams, abandoned
  approaches or fixup commits.

## Verification

`nix eval --impure --json --no-update-lock-file --no-write-lock-file
--max-jobs 0 --builders "" --option allow-import-from-derivation false
--apply EXPR .#confctl.machines` projected public machine key, original
cluster name, carrier, managed flag and tags at both revisions. The comparison
matched all 112 entries exactly apart from the one requested tag. The host
keeps `vpsadmin` and `webui`, is managed, and has `carrier = null`. It is
the only public record with its cluster name and has no carried alias.
Confctl key `m_cz_vpsfree_vpsadmin_int_vpsadmin_webui1_03e727ba` is unchanged.

The declared Nix shell ran `confctl ls --managed yes --hide-header
--output name,tags HOST` and the same exact-name `ls` selector with
`--tag auto-update` and `--tag manual-update`. Inventory and automatic
selection returned the exact host. Manual selection returned zero rows and
exit 0. Across the public metadata, the automatic managed cohort grew
from 31 to 32 and the manual cohort shrank from 10 to 9, with this host as
the sole delta. Pinned confctl `a5f0d8aa` shares tag filtering between
`ls` and `deploy`. `tools/deploy-infra.sh:30-41` copies and rolls the
automatic cohort, or boots it with reboot in reboot mode. Its manual
cohort receives boot staging.

Nix parsing and `git diff --check` passed. Normal Nixfmt and commit-message
hooks passed without warnings on the final commit. The first commit passed
with a subject-width warning and was amended through the same hooks.
The exact comparison was captured for the portal.
Raw evidence is in `/tmp/webui1-auto-update.VEV0MY`.

The ordinary SSH push created only the feature branch. At 21:58:33 UTC
on 13 December, canonical SSH confirmed the exact feature head and master
still at the stated base. The repository's only workflow is Daily update,
which declares manual and scheduled triggers. The feature push starts no
configured workflow.

## Review handoff

The material impact is fleet deployment selection for one public machine.
Apply general, architecture, scope and deployment-risk review to the
complete one-line range. Existing selection and rollback mechanisms apply.
The current update workflow is owned by `tools/deploy-infra.sh`; the
operator service guide `docs/operations/newadmin-webui.md` does not define
update cohort membership. The single host module is the policy source, so no
product guide change is needed. There is no system realization, remote
machine contact, deployment or master integration in this package.

The report to the lead was retried with message ID
`be365be1-ce43-49bb-9c6b-eff322c41fa8`. Delivery remains unconfirmed.
