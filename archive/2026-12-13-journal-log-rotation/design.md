# em1 local log retention

## Scope and evidence

The operator reports entries dating back to machine creation in 2025, a 3.8 GiB persistent journal, 1.9 GiB of messages and 33 MiB of warnings on a 38 GiB root filesystem with 6.7 GiB free. Preserve local history across reboots and central forwarding, while giving the two largest consumers a retention policy.

I evaluated `cz.vpsfree/machines/em1` from configuration commit `27f6def710314de79aa5738e63dfd347749afc5d`. Its `nixos-stable` channel selects NixOS 26.11 at `66c57d8321982360dbdfea29dc7815778ae28b97` and systemd 262.2. The baseline system derivation is `/nix/store/l1han578lb5crby73s6x8rw4qhv7gg39-nixos-system-em1-26.11.20261211.66c57d8.drv`. The following facts come from the evaluated system. The deployed generation, current open files and archive dates were not inspected.

| Consumer | Current behavior on the repository baseline |
| --- | --- |
| journald | The generated `journald.conf` sets `Audit=keep` and `ForwardToSyslog=true`. Systemd's default persistent storage budget is 10% of the filesystem capped at 4 GiB, consistent with the reported size. The default has no time limit. |
| rsyslog | `syslog.service` consumes journal forwarding. Its generated configuration writes general traffic to `/var/log/messages`, warning/error/critical and higher severities to `/var/log/warn`, and the mail and local1 facilities to `/var/log/mail` and `/var/log/dhcpd`. It also forwards all facilities to the central logger over TCP. These are configured local destinations. The baseline has no rotation stanza for them. |
| nginx | The existing nginx rule covers `/var/log/nginx/*.log`, rotates weekly, keeps 26 archives, delays compression by one rotation and sends USR1 to reopen logs. |
| Login accounting | Existing `btmp` and `wtmp` rules rotate monthly above a 1 MiB minimum and retain one archive, with separate creation modes. `lastlog` is an accounting database. |

## Package ready for lead release

**Owner:** implementer0. **Edit:** only `cluster/cz.vpsfree/machines/em1/config.nix` in the session's registered `vpsfree-cz-configuration` worktree. The lead supplies the worktree and release. There are no dependencies on another implementation package. The package includes its quick checks, one project commit, review evidence and follow-up fixes. Route routine questions to architect0 and policy or scope changes to the lead.

- Set `services.journald.settings.Journal.SystemMaxUse = "1G"` and `MaxRetentionSec = "90day"` on em1 as requested by the operator. The 1 GiB budget is about 2.6% of root. On a quiet host the 90-day age limit governs retention. Higher logging volume can reach the size budget sooner. Keep persistent storage behavior, journal inputs, forwarding and rate limits as configured. Journald manages its own binary files.
- Add one `services.logrotate.settings.rsyslog` stanza for the four exact local rsyslog paths above. Use `frequency = "daily"`, `maxsize = "64M"`, `rotate = 7`, numbered archives, `missingok`, `notifempty`, `compress`, `delaycompress`, `create` and `sharedscripts`. The existing hourly timer checks each file separately. Seven archives usually cover about a week for a continuously written low-volume file. Bursts can shorten the window and quiet files can keep archives longer. A file can grow beyond 64 MiB between checks.
- Use the aitherdev rsyslog stanza in `cluster/cz.vpsfree/machines/aitherdev/config.nix` for the established rename, recreation and HUP sequence. Bare `create` inherits the old file's mode, owner and group. The shared postrotate command signals the main process of `syslog.service` once (`${pkgs.systemd}/bin/systemctl kill --kill-whom=main --signal=HUP syslog.service`). The writer reopens the replacement paths and central forwarding stays configured. The older archive remains intact during reopen. Avoid copying or truncating the live file.
- Keep the nginx and accounting stanzas, global rotation settings, timer and shared logging modules intact. A host stanza uses the existing enabled logrotate service. The settings express the host policy directly. The first-activation evidence belongs in the session record.

## First activation and recovery

This package prepares configuration in the repository. On a future authorized switch, the journald configuration change triggers its NixOS-managed restart. Journald can discard the oldest archived journal files as it enforces either limit. History dating to 2025 is already older than 90 days and can disappear from the local journal at this point. The 1 GiB budget can also expire more recent history. Journald prunes whole archived files and retains active files, so reported usage can exceed 1 GiB after activation.

The switch installs the rotation policy. At the next successful hourly check, a messages file of the reported size qualifies by size even with a new logrotate state entry. Logrotate renames it to `messages.1`, creates a replacement and signals rsyslog. The rename retains all entries in that file and frees essentially no space. Delayed compression writes a compressed copy at the next eligible rotation **of messages**, temporarily needing space for the compressed output alongside the archive. Seven subsequent messages rotations age the original archive out. A 33 MiB warn file with a new state entry can wait for the next daily boundary. Missing or empty files are skipped. The baseline logrotate 3.22.0 dry-run against a disposable empty state and 65 MiB/33 MiB sparse files confirmed this size distinction.

Before any authorized switch, preserve any required historical records outside the affected retention domain and check available disk space. Central delivery and central retention of individual historical entries have not been verified. After a switch, check `journalctl --disk-usage`, `df -h /`, `systemctl status systemd-journald syslog.service logrotate.timer`, the result of the scheduled `logrotate.service`, and the inode, owner, mode and growth of the active text files.

If one file in the rsyslog stanza fails to rotate, logrotate can skip the shared postrotate command even after renaming another file. The HUP itself can also fail after a rename. In either case rsyslog can keep writing to the archive while the replacement stays empty and `notifempty` skips it on subsequent checks. Inspect `journalctl -u logrotate.service -u syslog.service` and available disk space, then correct the reported failure. Get the rsyslog PID with `systemctl show --property=MainPID --value syslog.service` and compare the device and inode of its open descriptors under `/proc/<pid>/fd/` with those of the archive and active path (`stat -Lc '%d:%i' FILE`). If rsyslog still holds the archive open for writing, run `systemctl kill --kill-whom=main --signal=HUP syslog.service`. Before retrying rotation, confirm that fresh records reach the active inode and that rsyslog has released the archive. Forcing rotation can advance the archive chain while the writer still holds the old inode.

Reverting to the preceding NixOS generation restores the previous policy and writer configuration. Rotated files remain on disk, and rollback cannot restore expired entries. Recovery of those entries requires a retained independent copy.

## Acceptance and evidence

1. Run the package's formatting hook and `git diff --check`. Confirm the complete branch diff is limited to the em1 host file.
2. Before independent review, evaluate the actual host and inspect its generated retention configuration. From the configuration worktree, the following route resolved the baseline's precise files without realizing the entire system. Inspect the two generated texts for `SystemMaxUse=1G`, `MaxRetentionSec=90day`, `ForwardToSyslog=true`, a single rsyslog stanza with the specified directives and signal, and the existing nginx and accounting policies. Realizing the logrotate file runs the pinned module's parser check or reuses its checked output.

   ```sh
   key=$(nix eval --impure --raw '.#confctl.machineKeys."cz.vpsfree/machines/em1"')
   host_drv=$(nix eval --impure --raw ".#confctl.toplevel.$key.drvPath")
   etc_drv=$(nix-store -q --references "$host_drv" | rg -- '-etc\.drv$')
   journal_drv=$(nix-store -q --references "$etc_drv" | rg -- '-etc-systemd-journald\.conf\.drv$')
   rotate_drv=$(nix-store -q --references "$etc_drv" | rg -- '-logrotate\.conf\.drv$')
   nix derivation show "$journal_drv" "$rotate_drv" | jq -r '.derivations[].structuredAttrs.text'
   nix-store --realise "$rotate_drv"
   ```

3. After independent final review, run the repository's host build via `nix develop -c confctl build cz.vpsfree/machines/em1` under the normal verification workflow. Record the exact base and head, changed file and commit inventory, evaluated directives, quick checks, review result and build output or concrete blocker. There are no schema or data migrations. Host runtime observations and deployment remain separate from local build evidence.
