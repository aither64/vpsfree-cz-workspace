# Serial reboot health probes

Use the selectors, guest SSH routes, prior closures and boot markers in
[rollout.md](rollout.md). Use each target's **realized** toplevel and full
configuration revision from its build receipt. Run the common and role checks
after each reboot, then repeat them on all 13 guests in the final fleet pass.
Use fresh root SSH from the workspace for the builder and from the builder for
downstream guests, with the established strict route and runner6 trust from
the baseline. The probe options below require a fresh public-key login.
Run the guest blocks in that SSH shell. Supply the established target-specific
SSH config when needed.

```bash
ssh -o BatchMode=yes -o StrictHostKeyChecking=yes -o ControlPath=none \
    -o ForwardAgent=no -o PreferredAuthentications=publickey -o ConnectTimeout=8 \
    root@"$guest"
```

## Every guest

Immediately before reboot, run the first three commands. Run the full block
on reconnect. A changed boot ID proves a new boot. If the ID is stable in the
container, require PID 1 to have started after the pre-reboot sample and its
elapsed time to fit the reboot window. Compare against the accepted post-reboot
marker on the final pass.

```bash
date -u +%FT%TZ
cat /proc/sys/kernel/random/boot_id
LC_ALL=C TZ=UTC ps -p 1 -o lstart=,etimes=

# After reboot
id -u                                      # 0
profile=/nix/var/nix/profiles/system
for p in /run/booted-system /run/current-system "$profile"; do
  printf '%s -> %s\n' "$p" "$(readlink -e "$p")"
done
readlink "$profile"                         # system-N-link
hostnamectl --static
nixos-version --json
cat /etc/confctl/configuration-info.json

systemctl is-active multi-user.target
systemctl is-active sshd.service
systemctl is-active nix-daemon.socket
timeout 10s nix store info --store daemon
systemctl is-active prometheus-node-exporter.service
systemctl --failed --no-pager
set -o pipefail
curl -qfsS --noproxy '*' --max-time 8 http://127.0.0.1:9100/metrics |
  grep -E '^node_uname_info[{ ]' >/dev/null
```

Require the configured hostname, all three paths equal to the exact realized
toplevel, and its numbered system profile. Expect `nixosVersion` beginning
`26.11.`, `nixpkgsRevision` equal to the full site nixpkgs pin, and
`revision` equal to the build's full configuration commit with
`revisionDirty: false`. Use the source and build receipt for input identity.
The [known confctl metadata discrepancy](configuration-review.md#existing-confctl-metadata-discrepancy)
affects the nixpkgs entry in `/etc/confctl/inputs-info.json`. Require the
active units and exporter metric above. Reconcile failed units with the baseline.

On the guest, inspect the effective authorization settings for this SSH
connection. Repeat with `account=push` on cache, and for any additional
account with an authorized-key source. If SSH `Match` rules vary by client,
check each applicable source address or hostname.

```bash
account=root
read -r peer _ local_addr local_port <<< "$SSH_CONNECTION"
sshd_bin=$(systemctl show -p ExecStart --value sshd.service |
  sed -n 's/^{ path=\([^ ;]*\/sshd\) ;.*/\1/p')
effective_ssh() {
  "$sshd_bin" -T -f /etc/ssh/sshd_config \
    -C "user=$account,addr=$peer,host=$peer,laddr=$local_addr,lport=$local_port"
}
effective_ssh | grep -E '^(pubkeyauthentication|usedns|authorizedkeysfile|authorizedkeyscommand|trustedusercakeys|authorizedprincipals(file|command)) '
getent passwd "$account" | cut -d: -f1,3,6
ls -1 /etc/ssh/authorized_keys.d
```

Run this for each resolved `AuthorizedKeysFile` path. Expand `%h`, `%u`
and `%U` from the account record and resolve relative paths under its home.
The usual root files are `/etc/ssh/authorized_keys.d/root` and
`/root/.ssh/authorized_keys`. The generated root file should have three keys.
Account for any additional file or non-`none` provider before accepting
revocation. The baseline uses both generated and mutable root sources.

```bash
keyfile=/etc/ssh/authorized_keys.d/root  # repeat for each effective path
if [[ -f "$keyfile" && -r "$keyfile" ]]; then
  if grep -Eq '^[[:space:]]*[^#[:space:]]' "$keyfile"; then
    ssh-keygen -l -E sha256 -f "$keyfile" 2>/dev/null |
      awk -v revoked='SHA256:cDYEb6SXPGdMwTdBYYjmkAUtUfq3YL3hUtv/QUO4Yqw' \
        '$2 == revoked {bad++} END {printf "keys=%d revoked=%d\n", NR, bad; exit (!NR || bad)}'
  else
    printf 'keys=0\n'
  fi
else
  ls -ld -- "$keyfile"  # distinguish an absent optional file from an unreadable source
fi
```

## Service checks

For each named unit run `systemctl is-active UNIT` individually. For timers
also run `systemctl list-timers --all TIMER` and look for the next firing.
Run `http` below on the indicated guest or workspace. For GET checks require
HTTP 200 and the named response. For the nginx backends, also make the
corresponding HTTP request to `127.0.0.1` with `-H 'Host: <public-name>'`.

```bash
set -o pipefail
http() {
  curl -qfsS --noproxy '*' --connect-timeout 4 --max-time 12 \
    -w '%{stderr}HTTP %{http_code}\n' "$@"
}
# For status/header checks append -D - -o /dev/null. Use -I for large products.
```

| Guest | Required units and smoke checks |
| --- | --- |
| Builder | The common checks apply. After its boot, also confirm the pinned confctl selector list from the prepared checkout and fresh builder-to-guest SSH using the [staging baseline](rollout.md#builder-staging-and-build-preflight). |
| Cache | `nix-serve.service`, `ci-gc.timer`. GET `http://127.0.0.1:5000/nix-cache-info` on cache and `https://cache.vpsadminos.org/nix-cache-info` through the proxy. Both must include `StoreDir: /nix/store`. Also require a known hit as below. |
| Registry | `docker-registry.service`, `docker-registry-garbage-collect.timer`. GET `http://172.16.4.33:5000/v2/` from proxy and `https://docker-registry.vpsadminos.org/v2/` from the workspace or runner 1–3. Expect 200 and `Docker-Distribution-Api-Version: registry/2.0`. From builder use `curl -qsS --noproxy '*' --max-time 12 -o /dev/null -w '%{http_code}\n' https://docker-registry.vpsadminos.org/v2/` and expect 403. |
| Images | `nginx.service`. GET `https://images.vpsadminos.org/v1/INDEX.json` and check for the [recorded archive](#recorded-acceptance-anchors). HEAD its local and public paths and compare HTTP 200 and `Content-Length` with its baseline. |
| ISO | `nginx.service`, plus the publishing oneshot and product checks below. |
| WWW | `nginx.service`. GET `https://vpsadminos.org/` and `https://www.vpsadminos.org/user-guide/setup/` for the docs, `https://man.vpsadminos.org/man8/osctl.8.html` for the manual, and `https://ref.vpsadminos.org/osctl/index.html` for the gem reference. Check the expected page content. |
| Runners 1–6 | `github-runner-runner.service`, `github-runner-nix-gc.timer` and the checks below. |
| Proxy | `nginx.service`. Check `ss -ltn '( sport = :80 or sport = :443 )'`. Check `acme-renew-<cert>.timer` for `vpsadminos.org` and each of `images`, `iso`, `cache`, `docker-registry`, `check-online` under `.vpsadminos.org`. The corresponding renewal units are `acme-order-renew-<cert>.service`. Check port-80 redirects to HTTPS with `http -I http://<name>/`. GET `https://check-online.vpsadminos.org/` and its HTTP equivalent, expecting 200 and `online` on both. After proxy reboot, repeat the public HTTPS checks for every vhost, including registry from both source networks. Curl validates cert chains and hostnames. |

Use the [recorded positive cache hit](#recorded-acceptance-anchors). From the
probe caller set `store_path` to the recorded path and use it after cache
reboot and on the final pass. Require HTTP 200, the exact `StorePath`,
matching `NarHash` and the `cache.vpsadminos.org` signing identity. If the
path ages out, use a positive signed replacement rooted by a cache CI profile.

```bash
store_name=$(basename "$store_path")
http "https://cache.vpsadminos.org/${store_name%%-*}.narinfo" |
  awk '/^(StorePath|NarHash):/ {print} /^Sig:/ {split($2,s,":"); print "Signer:",s[1]}'
```

## Runner pre-reboot and post-boot

Before each runner reboot, check the current listener journal as below and
capture the registration digest. At the final pre-disruption check, require
an active listener, its runtime directory present, no marker, no worker
(`pgrep` status 1), and inactive GC (`ActiveState=inactive`). Any busy or
uncertain result disqualifies the slot. Provider status returned 403 in the
baseline. A local idle sample leaves an assignment race. `--once` limits
each listener invocation, and systemd starts another when it exits. Use the
[design's runner gate](design.md#targets-and-role-checks) for the drain decision.

```bash
marker=/run/github-runner/runner/job-active
systemctl is-active github-runner-runner.service
ls -ld "${marker%/*}"
if [[ -e "$marker" || -L "$marker" ]]; then echo 'marker present'; else echo 'marker absent'; fi
pgrep -u github-runner -f '(^|/)Runner\.Worker( |$)'
printf 'worker pgrep status=%s\n' "$?"
systemctl show -p ActiveState -p SubState github-runner-nix-gc.service
sha256sum /var/lib/github-runner/runner/.runner  # registration metadata digest, before and after
```

After boot, check the registration digest. Reconcile any change against the
registered runner name and ID. Require an active listener with `--once` and
a connection/listening or accepted-job message in its current invocation.
Confirm the listener sees `/dev/kvm` and the `/ci` bind mount from
its 0700, runner-owned cache directory. Compare group and labels with the
reviewed role (`vpsAdminOS runners`, general 1–3, `amd-livepatch` 4/6,
`intel-kvm` 5). Live GitHub group/label verification requires provider access.

```bash
runner=github-runner-runner.service
pid=$(systemctl show -p MainPID --value "$runner")
test "$pid" -gt 1
tr '\0' '\n' < "/proc/$pid/cmdline" | grep -Fx -- --once
invocation=$(systemctl show -p InvocationID --value "$runner")
journalctl -b --no-pager -o cat -n 8 -g 'Connected to GitHub|Listening for Jobs|Running job' \
  "_SYSTEMD_INVOCATION_ID=$invocation" |
  grep -oE 'Connected to GitHub|Listening for Jobs|Running job'
test -c "/proc/$pid/root/dev/kvm"
findmnt -N "$pid" -n -o TARGET,SOURCE,OPTIONS --mountpoint /ci
stat -Lc '%d:%i %a %U:%G %n' /var/cache/github-runner-test-state "/proc/$pid/root/ci"
```

## ISO product

On ISO, require a completed boot invocation of `deploy-vpsadminos-iso.service`
with `Result=success` and `ExecMainStatus=0`. Its normal idle state is inactive.
The candidate publisher gives the exact label, immutable ISO and checksum
paths. It skips existing destinations, so verify the published bytes once.

```bash
unit=deploy-vpsadminos-iso.service
systemctl show "$unit" -p ActiveState -p Result -p ExecMainStatus -p ExecMainExitTimestamp
publisher=$(systemctl cat "$unit" | sed -n 's/^ExecStart=//p')
grep -E '^[[:space:]]*(name=|srciso=|&& cp ".*-sha256")' "$publisher"

latest=/var/lib/vpsadminos-iso/vpsadminos-latest-x86_64-linux.iso
readlink -e "$latest"
readlink -e "$latest.sha256"
stat -Lc '%s %n' "$latest"
awk 'NR==1 {print $1}' "$latest.sha256"
timeout 90s nice -n 10 sha256sum -- "$latest"

url=https://iso.vpsadminos.org/vpsadminos-latest-x86_64-linux.iso
http -I "$url"
http --max-filesize 4096 "$url.sha256" | awk 'NR==1 {print $1}'
```

Require both symlinks to resolve to the publisher's versioned filenames
under `/var/lib/vpsadminos-iso` (the publisher's `$arch` is `x86_64-linux`).
Compare the local and HTTP ISO size with
`stat -Lc '%s' <immutable-ISO>`, and both checksum first fields and the
computed ISO SHA-256 with the immutable checksum's first field. The public
HEAD and checksum must both return 200. If hashing times out, digest
verification is pending. On the final pass reuse the verified digest if the
resolved local file identity, size and timestamps are unchanged across passes
(`stat -Lc '%d:%i %s %y %z' "$latest"`). Recheck the symlinks and public HEAD
and checksum after proxy reboot. The public probe reads only metadata.

Record pass or concrete gap for each guest and the final public checks in
`rollout.md`. Runner journal evidence and ISO digest throughput still need
live confirmation during rollout.

## Recorded acceptance anchors

These are pre-rollout observations from December 13 at about 15:57 UTC.

- **Cache.** `ci-staging-profile` on cache resolved to
  `/nix/store/72l78rwq77cn6zr96z9fdb5gf0yj5g7l-vpsadminos-system-vpsadminos-26.11.git.606b161`.
  [Public narinfo](https://cache.vpsadminos.org/72l78rwq77cn6zr96z9fdb5gf0yj5g7l.narinfo)
  returned 200, `NarHash: sha256:1prhsb7jmd5039wrs71xpkcmafkqf6kssr7h7qlhqnrxr9vqkip3`
  and `NarSize: 47584`. `nix store verify --no-contents --sigs-needed 1`
  against the public cache passed with the configured `cache.vpsadminos.org`
  public signing key.
- **Images.** The index lists vpsadminos/minimal x86_64 Alpine 3.21. Public
  HEAD of its [archive](https://images.vpsadminos.org/v1/vpsadminos/minimal/x86_64/alpine/3.21/image-archive.tar)
  returned 200 and `Content-Length: 8917504`, matching
  `stat -Lc '%s' /srv/images/v1/vpsadminos/minimal/x86_64/alpine/3.21/image-archive.tar`
  on the guest. The corresponding backend path begins `/v1/vpsadminos/`.
- **Registry.** Public [`/v2/`](https://docker-registry.vpsadminos.org/v2/)
  returned 200 and `Docker-Distribution-Api-Version: registry/2.0` from the
  workspace and 403 from the builder. The baseline also records 200 from runners 1–3.
- **WWW, man and ref.** The [setup page](https://www.vpsadminos.org/user-guide/setup/),
  [osctl manual](https://man.vpsadminos.org/man8/osctl.8.html), and
  [osctl gem reference](https://ref.vpsadminos.org/osctl/index.html) each
  returned 200 with its expected title. The reference title was
  `Documentation by YARD 0.9.45`.

## Common guest shortcut

Use this in a fresh root SSH Bash shell, then run the key and role checks
above. Pass the exact toplevel, configured static hostname, and configuration
commit. For mode `new`, the last two arguments are the boot ID and
`date +%s` captured on that guest immediately before reboot. For the final
pass use mode `same` with the boot ID and `pid1_epoch` from its accepted
post-reboot result. The optional seventh argument overrides the site nixpkgs
revision if the approved build receipt uses a different pin.

```bash
check_guest() (
  set -uo pipefail
  fail() { printf 'FAIL %s\n' "$*" >&2; exit 1; }
  [[ $# == 6 || $# == 7 ]] ||
    fail 'usage: check_guest TOPLEVEL HOST HEAD new|same BOOT_ID EPOCH [NIXPKGS_REV]'
  want=$1 host=$2 head=$3 mode=$4 reference_boot=$5 epoch=$6
  pin=${7:-ff8c1669a92f2e940794464130164ea73ed8c9a6}
  [[ $head =~ ^[0-9a-f]{40}$ && $epoch =~ ^[1-9][0-9]*$ && -n $reference_boot ]] ||
    fail 'invalid HEAD or boot reference'
  [[ $(id -u) == 0 && $(hostnamectl --static) == "$host" ]] || fail 'root or hostname'
  boot=$(cat /proc/sys/kernel/random/boot_id) || fail 'boot ID'
  start=$(LC_ALL=C TZ=UTC ps -p 1 -o lstart=) || fail 'PID 1 start'
  pid1_epoch=$(LC_ALL=C TZ=UTC date -d "$start" +%s) || fail 'PID 1 start epoch'
  case "$mode" in
    new) [[ $boot != "$reference_boot" || $pid1_epoch -gt $epoch ]] || fail 'no new boot evidence' ;;
    same) [[ $boot == "$reference_boot" && $pid1_epoch == "$epoch" ]] || fail 'boot marker changed' ;;
    *) fail 'expected new or same mode' ;;
  esac
  profile=/nix/var/nix/profiles/system
  for path in /run/booted-system /run/current-system "$profile"; do
    actual=$(readlink -e "$path") || fail "$path cannot be resolved"
    [[ $actual == "$want" ]] || fail "$path resolves to $actual"
  done
  numbered=$(readlink "$profile") || fail 'numbered system profile'
  [[ ${numbered##*/} =~ ^system-[0-9]+-link$ ]] || fail "unexpected profile $numbered"
  release=$(nixos-version) || fail 'NixOS release'
  [[ $release == 26.11.* && $(nixos-version --revision) == "$pin" ]] || fail 'NixOS release or pin'
  info=/etc/confctl/configuration-info.json
  grep -Eq '"revision"[[:space:]]*:[[:space:]]*"'"$head"'"' "$info" &&
    grep -Eq '"revisionDirty"[[:space:]]*:[[:space:]]*false([[:space:],}]|$)' "$info" ||
    fail 'clean configuration revision'
  for unit in multi-user.target sshd.service nix-daemon.socket prometheus-node-exporter.service; do
    systemctl is-active --quiet "$unit" || fail "inactive $unit"
  done
  failed=$(systemctl --failed --no-pager --no-legend --plain | awk '{print $1}') || fail 'systemd status'
  [[ -z $failed ]] || fail "failed units: $failed"
  timeout 10s nix store info --store daemon >/dev/null || fail 'Nix daemon store'
  curl -qfsS --noproxy '*' --max-time 8 http://127.0.0.1:9100/metrics |
    grep -E '^node_uname_info[{ ]' >/dev/null || fail 'exporter metrics'
  printf 'OK %s %s HEAD=%s toplevel=%s profile=%s boot_id=%s pid1_epoch=%s\n' \
    "$host" "$release" "$head" "$want" "${numbered##*/}" "$boot" "$pid1_epoch"
)
```
