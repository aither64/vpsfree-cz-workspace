# First-use parent inputs for review

The lead supplies a single reviewed Bash assignment file, owned by UID 1000
with mode `0600`. Keep it and the exact code digest in the private
deployment directory outside checkout cleanup and rollback. The working
directory, tools and all inputs must be available independently of the portal.
The SHA-256 argument to `cutover.sh` binds the reviewed file. Use assignments
and arrays only. The disposable fixture in `check-joined.sh` has the
complete key set. Its paths and values are synthetic.

| Inputs | Review and point-of-use evidence |
| --- | --- |
| `owner_uid`, `workspace_name`, `workspace`, `state_root` | `1000`, `vpsfree-cz`, `/home/aither/workspace/ai/vpsfree.cz`, `/home/aither/.local/state/dev-workspaces`. Exact session and held claim from the launch environment. |
| `unit_name`, `self_cgroup_file`, `receipt_dir`, `record_dir` | Unique `aitherdev-first-use-*.service`, `/proc/self/cgroup`, fresh receipt subdirectory under a physical UID 1000 mode 0700 directory, original fixed rollback-independent record directory for this machine/UID/registration. Verify backup/restore coverage keeps the record outside workspace, registry, managed state, profile and system rollback. |
| `approval_ref`, `machine_resource`, `quiet_decision`, `route_decision` | Exact approval for both generations and one-use create/verify. Canonical resource from current `verify-machine`. Require `single-operator-approved` and `sole-registration-all-aliases-no-bypass` only after the positive checks below. |
| `world_proof`, `quiet_receipt`, `route_receipt` and their `world_sha256`, `quiet_sha256`, `route_sha256` | Private contemporaneous records for roots, compatibility, admin/boot authority, same machine and read withdrawal. Record approved ingress route/listener/aliases and exclusion of alternate paths or unrelated users. Record the lead's single operator window, no active turns or pending effects that would be interrupted, exact process census and no stale or direct launchers or outside producer during the whole window. No inference from flock. |
| `quiet_clients`, `quiet_panes`, `quiet_processes` | Sorted output from the actual tmux socket for `list-clients -F '#{client_pid}'` and `list-panes -a -F '#{pane_pid}'`. The latter process record uses `ps -e -o pid=,ppid=,comm=`, retains only pane PIDs and their descendants, and sorts `PID PPID comm` under `LC_ALL=C`. Review quiet contents. The parent compares these files against new observations. |
| `profile`, `package`, `profile_link_identity`, `registry`, `registry_identity`, `registry_sha256`, `pending_codex_target` | Exact selected corrected package and numbered user profile receipt. Use `stat -c '%d:%i:%y:%z'` on the named profile link and registry and SHA-256 of exact registry bytes. The expected pending path is `$state_root/codex/pending` and must stay absent. |
| `disabled_system`, `schema1_system`, `provision_read_system`, `schema1_checkout`, `provision_read_checkout`, each `*_revision` and `*_generation` | Independently rooted immutable outputs and exact clean generation worktrees from implementer5. Bind both generation names and rollback handles in the world proof. The code only calls these two approved host activations. |
| `current_system_link`, `system_profile_link`, `booted_system_link`, `booted_system`, `boot_id_path`, `boot_id`, `grub_cfg`, `grub_env`, `boot_kernel`, `boot_initrd` | `/run/current-system`, `/nix/var/nix/profiles/system`, `/run/booted-system`, its exact target, `/proc/sys/kernel/random/boot_id` and the current value, and the actual GRUB config/env and selected kernel/initrd. The observer keeps actual boot distinct from next boot. The parent reads the expected first GRUB entry and fails if it sees a different selection or an indirection. Confirm the effective GRUB path and restrict the prepared admin read to these files. |
| `installed_declaration`, `installed_template`, `installed_sudoers`, `helper_sudo_rule` | Actual installed paths from the relevant toplevel. Use `/etc/dev-workspaces/snajpagent-new.json`, the installed service template and the exact generated sudoers path containing the reviewed helper rule line, including spacing. Check the embedding and absence of duplicate or broader authority in the generation review. |
| `transition_lock`, `authority_dir`, `portal_state_leaf`, `native_state_leaf` | Exact existing transition file, runtime instance's creation authority directory and the two physical expected UID 1000 mode 0700 leaves. Leave the provisioner's own retained-inventory check in place. |
| `user_unit_dir`, `portal_unit`, `approved_portal_link`, `writer_units`, `router_dropin`, `router_socket`, `router_runtime_dir`, `portal_socket`, `portal_origin` | Physical owner systemd user unit directory, exact current portal instance and instance symlink target, actual writer set from unit files/jobs/cgroups and the exact router drop-in in its own directory. Verify no preexisting cutover path. Order scheduled triggers before services. Bind actual `ss -H -xl` listener names, the selected router's runtime directory and exact registered HTTPS origin. The probe derives a plain HTTP URL with the same authority and connects only to the private Unix socket. Preserve shared nginx and unrelated routes. |
| `process_root`, `cgroup_root`, `codex_unit`, `tmux_unit`, each `*_pid`, `*_invocation` and `*_socket`, `*_socket_identity`, `codex_executable` | `/proc`, `/sys/fs/cgroup` and current app-native/tmux unit identities. Socket identity is `stat -Lc '%d:%i'`. Compare the immutable native process executable and exact sockets before and after the declaration-only changes. |
| `reader_unit`, `reader_socket`, `expected_reader_pid`, `expected_reader_invocation`, `reader_contract`, `reader_contract_sha256` | Verified selected saved-scope unit, UID 1000 mode 0600 socket, PID/invocation and canonical fragment path/hash, attached to the original registered home after the first disabled profile hop. The parent checks its exact serving executable and workspace/native socket argv. A changed reader needs refreshed custody and home proof before reopening. |
| `systemctl_bin`, `journalctl_bin`, `git_bin`, `ps_bin`, `tmux_bin`, `ss_bin`, `curl_bin`, `sleep_bin`, `grub_editenv_bin`, `cat_bin`, `confctl_bin`, `jq_bin`, `flock_bin`, `admin_bash_bin` | Exact pinned tools. Include GNU `timeout` on the verified PATH for local startup probes. The admin Bash, GRUB, cat and journal executables are visible on the exact SSH target. Confirm the existing Confctl route from the detached context for GRUB, helper and the scoped skipped-start journal read. The parent refuses before writer changes if the initial checks cannot read through that route. It rechecks boot and helper after each selection. |
| `admin_checkout`, `admin_revision` | Clean reviewed configuration source with the same exact Aitherdev selector mapping. Reuse its ordinary noninteractive Confctl SSH route and required approved client environment. No direct sudo or authentication fallback. Confctl deploy and SSH use `C.UTF-8`, while stable local projections use C. |
| `intent`, `create_input`, `verify_input` | Files built from the immutable stage declarations per rollout. Intent includes `attempt`, `claim`, `approval`, `boot`, `profile`, `package`, `registry_sha256`, `world_sha256`, `quiet_sha256`, `route_sha256`, `disabled_system`, `schema1_system`, `provision_read_system`, `record_dir`, `create_sha256` and `verify_sha256`. Bind owner and scope too. Use one original attempt. |

[Existing child input construction and launcher](../rollout.md#prepare-and-launch-the-detached-first-use-parent) ·
[Exact latest site sources](/tmp/s5-site-terminal-restore.BHbfHuVO/sources.tsv)

The admin dispatch uses the pinned
`confctl --color never ssh --yes --aggregate cz.vpsfree/machines/aitherdev`
from the approved checkout. It requires the exact one-host output header,
an explicit remote exit status of zero, root on the target and a boot ID
match bound into the remote command. Those checks prevent a Confctl-level
success from masking authentication or remote command failure. The original
route already read the selected GRUB config and environment. The detached
context must still have the existing route without interactive prompts.
[GRUB access receipt](../rollout.md#december-15-next-boot-and-first-hop-readback) ·
[Pinned Confctl response format](/nix/store/zk6akb5fjaad7x85xzzk9823gq7s1bkx-source/lib/confctl/cli/cluster.rb:1141)

## Go or hold

Launch only after the operator signs the quiet and route decision, verifies
authority and root identities, and has the exact compatible read recovery
and original profile/system snapshots. Keep the claim through verified
effects and integrated deployed lineage under the normal machine rules.
The detached invocation uses the documented systemd properties and executes
the exact Bash path with `cutover.sh VERIFIED_PLAN_FILE APPROVED_PLAN_SHA256`
as the final command inside the pinned shell.

Observe the same invocation through `systemctl --user show`, its journal and
the private phase, dispatch, hold and exit receipts. A terminal receipt
failure after reopening attempts to reclose the router and records the
result. Treat a hold as authoritative over a partially written terminal
receipt. The separate pre-dispatch receipts remain even after the current
phase changes. After mutation the same invocation keeps any open original
descriptors. Resolve actual child, Confctl and rollback effects before
releasing custody. Terminating the held unit or reopening is a separate
operator decision and must follow that proof. Use the original snapshots
for restoration. For durable checked-close evidence, recover only forward
to the approved read generation and original `verify-read`. The initial
parent rejects an existing intent slot or checked-close receipt. Later
fixed-read, fixed-write and withdrawal use separate same-app declaration
operations and have no provisioning entry.

## Separate declaration-only decisions

Use the same detached unit command pattern with `declaration-only.sh`
and its own reviewed plan file and SHA-256. Retain the common fields above,
including the site, native, writer, quiet and route proofs. The later entry
uses the original matching durable first-use records and expects the
existing paired files under the same app.

| Additional input | Required decision |
| --- | --- |
| `declaration_decision` | Exactly `provision-read-to-fixed-read`, `fixed-read-to-fixed-write` or `fixed-write-to-fixed-read`. The current and target modes are inferred only from that approved pair. |
| `active_system`, `target_system`, `target_checkout`, `target_revision`, `target_generation` | Existing installed and selected target paths, exact reviewed clean source and rooted target generation. No profile switch. |
| `active_helper_rule`, `target_helper_rule`, `fixed_helper_approval`, `first_use_sha256` | Exact helper rules, separately approved fixed Team-compatible host paths, and digest of the original provision-and-checked-close intent bytes. The two fixed generations keep the same helper and differ in gateway mode. No optional action or menu flags. |
| `write_decision`, `write_release_approval`, `write_window_receipt`, `write_window_sha256`, `write_window_end` | Required for fixed-write only. Explicit `operator-only-window-approved`, separate approval covering opening the existing authenticated route for this operator, its exact evidence digest and the approved Unix deadline. Establish that no other user can reach the write window, with the original login and route intact. Supply approval for one harmless input separately and plan timely withdrawal before opening. |

The later parent rechecks zero managed workers and quiet/drained writers,
the original paired record/file identities and both exact system and
declaration boundaries under EX. It starts the compatible private portal
and rechecks the reader and native identities before release. Each local
startup check has up to five seconds to prove the expected executable and
listener. Fixed-write also checks the separate write window before selection
and around ingress reopening and uses the earlier deadline for readiness.
If the approval expires during reopening, the parent attempts
to close only the approved router and keeps the outcome held. The lead
ends the operator write window by the separate reviewed fixed-read
withdrawal while zero workers can be proved. The code creates no timer or
automatic grant. For an incomplete operation, reconcile the original
phase and keep ingress closed. The separate entry never provisions or
modifies the original first-use records.
