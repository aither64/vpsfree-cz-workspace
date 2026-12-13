# 2026-12-13-journal-log-rotation

## Goal

i need to reconfigure em1.vpsfree.cz in vpsfree-cz-configuration to handle journal and log rotation, see:

```
[root@em1.vpsfree.cz]
 ~ # df -h
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda2        38G   29G  6.7G  82% /
tmpfs           481M  3.2M  478M   1% /run
devtmpfs         97M     0   97M   0% /dev
tmpfs           962M     0  962M   0% /dev/shm
tmpfs           962M 1008K  961M   1% /run/wrappers
none            1.0M     0  1.0M   0% /run/credentials/getty@tty1.service
none            1.0M     0  1.0M   0% /run/credentials/systemd-journald.service
tmpfs           193M  4.0K  193M   1% /run/user/0
[root@em1.vpsfree.cz]
 ~ # du -sh /var/log/
5.8G	/var/log/
[root@em1.vpsfree.cz]
 ~ # du -sh /var/log/
btmp              journal/          lastlog.migrated  nginx/            warn
btmp.1            lastlog           messages          private/          wtmp
[root@em1.vpsfree.cz]
 ~ # du -sh /var/log/*
27M	/var/log/btmp
55M	/var/log/btmp.1
3.8G	/var/log/journal
4.0K	/var/log/lastlog
4.0K	/var/log/lastlog.migrated
1.9G	/var/log/messages
43M	/var/log/nginx
4.0K	/var/log/private
33M	/var/log/warn
36K	/var/log/wtmp
```

## Affected repositories

- `vpsfree-cz-configuration`, host configuration for `em1.vpsfree.cz` only.

## Approach

- Identify the active journald settings, writer for `/var/log/messages` and
  `/var/log/warn`, and existing rotations. The operator reports logs going back
  to the machine's creation in 2025.
- Bound persistent journal usage and rotate active text logs using the host's
  NixOS configuration. Reuse existing service-specific rotation rules where they
  already cover the host.

## Decisions

- The operator chose a 1 GiB size limit and a 90-day age limit for the persistent
  journal. Rotate the four rsyslog files daily or above 64 MiB with seven
  archives, using the existing hourly timer.
- Prepare the repository change and rollout notes. Production activation and
  any manual deletion of existing log history are outside this repository change.

## Compatibility and deployment

- Keep the change local to `em1.vpsfree.cz` and use the pinned NixOS options.
  No application schema, API, input pin, or coordinated rollout is expected.
- Record first-run space needs, expected pruning and rollback limits. A previous
  system generation can restore policy but cannot recover pruned logs.

## Documentation

- Keep retention choices and the first rollout checks in the session records.

## Testing plan

- Run repository hooks and quick checks on the host's effective settings.
- Obtain independent review of the complete commit range, then build the exact
  host with confctl. Publish the feature branch, then fast-forward `master`
  under the operator's merge approval and verify the remote ref.
