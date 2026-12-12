# IP release development and rollout record

## Earlier review schemas

The feature branch is unmerged. Earlier disposable review databases included a
campaign label and lacked the final attempt/membership layout. Those schemas
are not supported upgrade predecessors. Resetting a disposable database was the
chosen way to test rewritten migrations; no existence guards were added. The
September17 reset is recorded in state.md. This record does not authorize
another reset or overwriting changes made during the current review.

Earlier feature revisions also exposed different campaign filters and member
output. The current API and WebUI must be paired and API discovery refreshed.
These intermediate contracts are review history, not supported public releases.
The permanent guide covers the supported predecessor and target capabilities.

## vpsFree.cz notification overlay

The matching vpsFree.cz templates live on this initiative's retained
vpsfree-notification-templates branch. Install its overlay only after the API
registry includes ip_release_requested and ip_release_reminder. Remove it
before reverting to a registry that does not recognize these events. Generic
registry compatibility and software rollback ordering are documented in
vpsAdmin docs/upgrade-ip-ownership-reservations.md.

The review cluster has the localized overlay and captures mail locally. Current
revisions and executed setup are recorded in state.md and review-guide.md.
Production rollout is not part of this follow-up.

## Purpose-filter update preparation

The current WebUI forms were copied inside the review WebUI container to
/run/ip-release-previous-forms and the live forms symlink points there while
new usable_for calls are developed. Only that runtime symlink changed; ownership,
quota and campaign data are untouched. Restore the link to
/mnt/vpsadmin/webui/forms after deploying the API and refreshing discovery.
Suppress the repeat development seed during the services update, since starting
the API normally reapplies its seed-managed ownership values. Record execution
and post-update checks in state.md. No reset or reseeding is required.


At the final verification checkpoint, installed temporary runtime drop-ins on
the existing cluster. The services VM seed unit now has
ConditionPathExists=!/run/ip-release-purpose-preserve-data and the marker exists.
The WebUI live-root unit has an ExecStartPost that restores the existing frozen
forms link if activation rebuilds the symlink tree. Both files live in their
units' /run/systemd/system/*.service.d/ip-release-purpose.conf and daemon-reload
completed. No seed, service restart, ownership change or API update was run at
this step. Restore the WebUI link and remove its drop-in after new API discovery
is available. Retain the seed guard during this review runtime to preserve user
changes on subsequent API restarts; a VM reboot clears /run and requires
re-establishing the guard before starting the seed-dependent API.


The first public update build selected moving origin/staging0855b958 from the
shared vpsAdminOS bare clone, instead of the existing review runtime's d4012a723.
Main interrupted only that Nix build before any closure copy/activation. The
helper exited1 and retained the old cluster result. No kernel source build was
observed. A detached read-only vpsAdminOS worktree was created under this
initiative at d4012a7234bc849bb9253efabf229e73011437c3, which is the helper's
supported fixed-source selection. It contains no feature changes or branch.
The post-checkout hook reported a configuration-signature mismatch; checkout
itself completed and git status is clean at the intended revision. No commit
or hook bypass was performed. Keep this source checkout for reproducible review
updates; do not alter the shared origin/staging ref.


The pinned retry completed successfully. Activated services closure
/nix/store/k9vc5fwgcz75ri4r37753jk2pjgcqjh4-nixos-system-vpsadmin-services-26.05pre-git;
API/supervisor/console-router package revisions are e305efe2d. The old console
router took time to stop within its5-minute timeout; no manual kill was needed.
The wrapper buffers output across these operations. A bounded public SSH probe
waited behind the update lock and timed out; a read-only direct SSH check of the
already verified services VM identified the pending stop job.

Services activation restarted the WebUI container, clearing its /run session
files, copied old forms and runtime drop-in. Therefore the prepared restore
script was not needed or executed: the live-root unit recreated the link to
/mnt/vpsadmin/webui/forms itself. The services seed guard survived activation
and reports ConditionResult=no. All13 ownership/quota/campaign/template table
count/digests match exactly before and after update. Node runtime refresh
completed through the public helper. API discovery was refreshed in7 current
PHP sessions. The first raw PHP CLI attempt omitted the FPM ini and lacked the
session extension; it failed before opening any session. Passing the FPM ini
fixed the helper. Admin and both members then passed live OAuth/browser reads
of Networking IP/host lists and campaign privacy. No screenshots or new campaign
mutations were performed. Re-login may be needed after the container restart.

## Campaign closure follow-up, 2026-09-17

Completed: verified campaign #1 has exactly five released addresses, attempt #1
reports released and transaction chain #23 is done. Closed it through the
existing API at 13:33:57 UTC as test-admin (ID1). All address and attempt API
responses remain identical. No ownership/quota/reset operation was performed.

Executed and verified: public services update to b6b8137be completed exit0
in457.47s after mandatory review and targeted API/engine checks. The existing
OS source and seed guard were preserved. All13 ownership/quota/campaign/template
table snapshots match. API, supervisor and console router paths identify b6b;
WebUI forms point at the current worktree. Live admin and both member browser
checks passed with campaign controls absent after closure and privacy/history
intact. No screenshots. The separate full Networking/DNS browser integration
passed on the final head (exit0, 1650.28s). All hosted checks passed, including
integration, API Specs and KB managed runtime; state.md records the exact runs.
Already-prepared chains from older code have no closure confirmation; inspect
their result and explicitly close successful campaigns. This is review-branch
rollout guidance, not a new schema or global data migration.

## Default-branch integration, 2026-09-17

Integrated vpsAdmin a65a4dfe, notification templates f275bf35 and KB contracts
aaecac90 into master through fast-forward-only target checkouts. Configuration
f01bd804 is also in master: confctl updated only vpsadminServices and
vpsfreeNotificationTemplates. Built api1, webui1 and vpsadmin1 successfully;
generation2026-09-17--18-10-40. No production activation was executed.

Before a later production deployment, follow the owning vpsAdmin
docs/upgrade-ip-ownership-reservations.md: reconcile historical accounting,
coordinate the API/supervisor writers, drain older chains and registrations,
respect registry/template and API/WebUI ordering, and preserve rollback
restrictions. Merging and pinning do not establish those runtime prerequisites.
The development cluster remains on the previously verified b6b8137b packages;
its live WebUI worktree has patch-identical code after the rebase to a65a4dfe.
