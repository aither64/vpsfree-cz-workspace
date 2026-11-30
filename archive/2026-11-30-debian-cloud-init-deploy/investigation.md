# Debian cloud-init installation and failure visibility

Read-only investigation by architect0, 2026-11-30. No code changes, builds,
tests or production access. Lead owns plan/state and final delivery.

## Inspected revisions

- vpsadmin: `8df386afd5c32d8c03589fa4bd60f77509780a90`, local
  `refs/remotes/origin/master`, matching a fresh read-only
  `git ls-remote git@github.com:vpsfreecz/vpsadmin.git refs/heads/master`.
- vpsAdminOS: `e9d55bada43c888ae91139d549d156a0831817de`, the input selected
  by that vpsadmin revision's `flake.lock`, inspected for command output handling.
  Neither revision establishes what the affected production node runs.

Source paths and line numbers below refer to these immutable revisions.
Workspace and repository instructions, documentation entry points,
vpsadmin architecture/transaction docs and the relevant osctl manual were read.

## Answers

**No: the Debian/Ubuntu installer does not run `apt-get update`.**
`libnodectld/lib/nodectld/vps_user_data/cloud_init.rb:13-30` creates a shell
script with `set -e`, the install command and the enable command. Lines 74-85
select `apt-get install -y cloud-init`; lines 113-114 select `:` for enabling
on Debian/Ubuntu. There is no package-index refresh in this path.

The reported HTTP 404 for the specific sudo package is consistent with an old
package index referring to a superseded package. A mirror synchronization
problem or stale intermediary cache is also possible. Successful downloads of
other packages show that this is not a blanket connectivity failure. The output
alone cannot distinguish these causes or establish when indexes were refreshed.

**An ordinary vpsAdmin user can see their transaction's failure status, but
cannot see this raw APT error in vpsAdmin. No dedicated guest installer log is
created by this code.**

## Output capture and failure propagation

- `cloud_init.rb:6-8`: installation precedes writing the new NoCloud seed.
  Installation failure raises before `add_user_data`; this attempt therefore
  does not reach the seed-writing step at lines 35-67.
- `libnodectld/lib/nodectld/utils/osctl.rb:11-35` builds the `osctl -j ct
  runscript --run-container --network ...` command and calls `syscmd`.
- vpsAdminOS `osctl/lib/osctl/cli/container.rb:522-541,1972-1997` forwards
  output and returns the script's failure status. The osctl manual at
  `osctl/man/man8/osctl.8.md:1023-1059` documents forwarded stdin/stdout/stderr
  and transient execution without the guest init system when stopped.
  `osctld/lib/osctld/commands/container/runscript.rb:20-30` passes the client
  streams to the container runner.
- vpsAdminOS `libosctl/lib/libosctl/utils/system.rb:18-59` merges stderr into
  captured stdout by default and raises `SystemCommandFailed` on nonzero exit.
  nodectld imports this helper in `libnodectld/lib/nodectld/utils/system.rb:7`.
- vpsadmin `libnodectld/lib/nodectld/command.rb:527-537` records command,
  exit status and the first 32 KiB of captured error output. Lines 137-164
  persist the JSON output and failure status in the transaction database row;
  lines 427-440 also emit a node-side error log. This explains the supplied
  `execute / cmd / exitstatus / error / status` structure. Database persistence
  is the implemented evidence path, not a claim of indefinite retention.
- `api/models/transactions/vps/deploy_user_data.rb:3-6` marks this step
  `keep_going`. `command.rb:93-105,198-217,564-575` allows later steps to run.
  The dedicated one-step deploy chain closes as failed; in create/reinstall,
  later successful steps can make the overall chain finish as done. Inspect
  the individual step (`success=0`), not only the overall chain status.

## User permissions and navigation

- `api/lib/vpsadmin/api/resources/transaction.rb:44-48,79-89`: non-admin
  list/show requests are restricted to `user: u`, and `input` and `output`
  are explicitly blacklisted. Status, label and timestamps remain available.
  A direct API request or WebUI details link does not bypass this restriction.
- `api/lib/vpsadmin/api/resources/transaction_chain.rb:36-45,84-93` similarly
  restricts chains to the requesting user. Chains record `User.current` in
  `api/models/transaction_chain.rb:82-90`; mere VPS ownership does not grant
  access to an administrator's separately initiated chain.
- Navigation: **Transaction log** in the ordinary-user menu
  (`webui/public/index.php:296-313`), or **VPS → VPS detail → Transaction log**
  (`webui/forms/vps.forms.php:996`). The latter uses
  `?page=transactions&class_name=Vps&row_id=<VPS-ID>`.
- Open the chain ID, then its transaction ID / Detailed mode
  (`webui/pages/page_transactions.php:132,243,319-337`). The step's `Done?`
  and `OK?` columns show completion and success; a failed completed step has
  `OK? = 0` and error styling (lines 155-160,303-330).
  Administrators can see the captured **Output** here. For ordinary users
  the API has removed the raw input/output, even though the page contains
  the details-rendering code.

## Guest logs and minimal remedy

The installer contains no `tee`, output redirection to a guest log, or journal
logging. Its streams go back to nodectld. Guest APT/dpkg logs, if present
(`/var/log/apt/history.log`, `/var/log/apt/term.log`, `/var/log/dpkg.log`),
can be checked for clues but are not a guaranteed transcript of APT download
errors. This failure occurs during downloads before the shown output reaches
unpacking/configuration; there may be no relevant package-operation entry.
Their actual contents and the guest's logging configuration were not inspected.

`/var/log/cloud-init.log` and `/var/log/cloud-init-output.log` concern later
cloud-init runtime execution, not this external package-installation attempt.
They may be absent, or contain earlier runs; their existence would not prove
that this deployment succeeded. The code does not copy the APT failure there.

Minimal recommendation, not executed: refresh package indexes in the VPS with
`apt-get update`, confirm that the refresh succeeds, then retry user-data
deployment. If the same 404 persists after a successful refresh, investigate
mirror/cache consistency or use another valid Debian mirror. The small code-fix
direction is to refresh indexes before installing cloud-init and preserve
failure handling. Neither a patch nor a live diagnosis was requested here.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-30-debian-cloud-init-deploy/>
