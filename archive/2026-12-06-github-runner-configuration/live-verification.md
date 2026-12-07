# gh-runner5 live verification — 2026-12-06

Result: **runner startup failed before registration**. Lead accepted the exact
diagnosis; no further broad investigation requested. No source/credential writes,
service restarts, deployment or workflow dispatch performed. All bounded reads
have completed. User owns activation of the forthcoming correction.

## Proven failure

At 10:53:41Z (11:53:41 CET), `github-runner-runner.service` was enabled but
`ActiveState=activating`, `SubState=auto-restart`, `Result=exit-code`,
`NRestarts=39`. `ExecMainStatus=0` is not success: the main listener never ran.
First `ExecStartPre` exited `226/NAMESPACE`:

```text
Failed to set up mount namespacing: /var/lib/github-runner/runner/.current-token: No such file or directory
Failed at step NAMESPACE spawning /nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash: No such file or directory
```

The bash executable exists. Effective unit order from `systemctl show`:

1. Ordinary sandboxed bash invocation of
   `/nix/store/wwrc01zmnrv374xydxbbdl59jrjivcs0-check-cgroup.bash`.
2. Stock privileged unconfigure/token-preparation helper
   `/nix/store/d9014nq1ph197khrm89p7my37wmcbhl4-github-runner-runner-unconfigure.sh`.
3. Configure and workspace setup helpers.

The first command fails before its script runs. The stock helpers have no start
timestamp and were not reached. Unit `InaccessiblePaths` is
`-/private/gh-runner/token.txt /var/lib/github-runner/runner/.current-token`.
The first sandbox requires the second path, but only the later privileged helper
creates it. This is a fresh-registration ordering/sandbox issue, independent of
the user's required stateVersion correction.

Metadata only: `/private/gh-runner/token.txt` is root:root 0600, parent
`/private/gh-runner` root:root 0700. No token, environment or credential file
contents read. The absent `.current-token` was checked with `stat` only.
Other effective paths: bind `/var/cache/github-runner-test-state:/ci:rbind`,
read/write `/nix/var/nix/gcroots/per-user/github-runner` and
`/run/github-runner-nix-gc/lock`. Cache/state directories exist with
github-runner ownership. No manual token/cache bootstrap workaround attempted.

Smallest proposed repair, pending architect brief: prefix only the first
cgroup-check ExecStartPre with `+`, matching the stock privileged preparation
convention, preserving its position before cleanup and leaving runner sandboxing
and credential isolation unchanged. Also apply user-requested
`system.stateVersion = "26.05"` only for runner5. No deployment here.

## Other bounded observations

| Check | Result |
| --- | --- |
| DNS via `timeout 10s getent ahostsv4 gh-runner5.int.vpsadminos.org` | Correct 172.16.4.41 |
| Live IPv4 | `venet0` 172.16.4.41/32 |
| Root filesystem | `tank/ct/31016`, 320 GiB total, 319 GiB available, 1% used |
| Memory | 64 GiB total, about 65,448 MiB available; swap 0 used |
| `/dev/kvm` | Character device root:kvm 0666; `runuser -u github-runner` confirms read and write access |
| Runner gcroot/lock | github-runner-owned, 0755 directory / 0660 lock |
| Runtime workdir | `/run/github-runner/runner` absent while startup fails; persistent state/cache directories exist |
| Node exporter unit | active/running, enabled, Result=success; direct HTTP endpoint not separately probed |
| Hostname | `hostname -f` returned `nixos`, although deployed system name is gh-runner5 |
| GitHub runner API | Existing local `gh` identity receives HTTP 403 (requires org runner/admin permission); no auth changes made |
| Existing job/online/group/labels | Not verified: runner never reached registration/listening, API unavailable |
| Other journal | BPF egress attach reports `Invalid argument`; startup's proven fatal error is missing namespace path |

Live system path (not the same store path as local evaluation):

```text
/nix/store/7lq8sk8cvimisiy8dv90ss6w56sixqqw-nixos-system-gh-runner5-26.05.20261204.64ac961
```

`hostnamectl --static` attempted D-Bus activation of systemd-hostnamed and failed;
the following failed-unit listing included systemd-hostnamed. Do not treat that
entry as proven pre-existing or the runner's cause. No restart was requested.

At 10:55:28Z both documented authenticated query endpoints returned success with
an **empty vector** for:

```promql
up{fqdn="gh-runner5.int.vpsadminos.org"} or ALERTS{fqdn="gh-runner5.int.vpsadminos.org"}
```

Thus neither a healthy scrape nor host alert status is established. The new
target is not present in the returned live metrics; monitor deployment/scrape
readiness remains a gap. No polling or unrelated metrics discovery followed.

## Commands and access boundaries

Bounded SSH calls used root@gh-runner5.int.vpsadminos.org, BatchMode,
ConnectTimeout=5, ConnectionAttempts=1 and a 25-second local subprocess timeout.
Strict checking first refused an unknown key before remote execution. Subsequent
first-use reads used `StrictHostKeyChecking=accept-new`,
`UserKnownHostsFile=/dev/null`, `UpdateHostKeys=no`; no key was persisted and no
changed key was accepted. This first-use access was explicitly authorized by lead.

Remote reads: `date -u`, `hostname -f`, `readlink -f /run/current-system`,
`systemctl show github-runner-runner.service` with selected status/mount/order
properties, bounded journal (`--since '-2 hours' -n 100`, then last25 for exact
namespace error), path `stat`, `ip -brief -4 address`, `free -m`, `df -h`,
`systemctl --failed`, KVM access tests and selected node-exporter unit properties.
Journal JSON was filtered locally before output; known pathnames were retained,
credential values/prefixes and arbitrary credential-related messages omitted.

Metrics used `curl -q --config
/home/aither/.config/vpsfree-observability/prometheus.curlrc`, fixed HTTPS
`https://mon{1,2}.prg.vpsfree.cz/codex/api/v1/query`, GET encoded query,
`timeout=20s`, max-time25 and max-filesize131072. The private config's metadata
was aither:users 0600; its contents were not read or printed. Each request
completed immediately. GitHub read was bounded by `timeout 15s gh api
'orgs/vpsfreecz/actions/runners?per_page=100'` with selected runner metadata only.

All network calls completed; no watcher, background process, poll loop or
uncertain command effect remains. Lead owns acceptance, tracking and any next
repair allocation.
