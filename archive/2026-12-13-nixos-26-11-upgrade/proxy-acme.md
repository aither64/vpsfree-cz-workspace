# Proxy ACME recovery for the 26.11 reboot

Run the approved capture immediately before `org.vpsadminos/proxy` changes its
boot target, using the existing strict root SSH route through the builder. This
is specific to the proxy rollout slot. Builder and system builds can proceed
independently. The capture, reboot and recovery below are prepared procedures.

## What changes on this host

The live proxy is on generation 92, NixOS `26.05.20261118.4077fb9` with lego
`4.35.2`. Its active, booted and profile paths agree at
`/nix/store/b5bygwiidrp5nr7saxx5idpmv5cnfsac-nixos-system-proxy-26.05.20261118.4077fb9`.
The reviewed configuration `da9f12e1c9d7c5c4782544520437a027de993735` selects nixpkgs
`ff8c1669a92f2e940794464130164ea73ed8c9a6` and lego `5.6.0`. The proxy inherits
`defaults.server = null` to preserve its existing namespace. It uses nginx
HTTP-01 and the default account and certificate curves. With the existing CA
and email values, both versions select account hash `11b019437628fcd7f079`.

- The effective `/var/lib/acme/.lego/accounts/11b019437628fcd7f079` has one
  legacy `*/keys/*.key` and zero v5 sibling keys. Two other historical namespaces
  also have legacy state. The new `acme-account-11b019437628fcd7f079.service`
  mounts only the effective namespace and runs `lego migrate --account-only`.
  That migration moves the existing key next to `account.json`, deletes the
  old `keys` directory and rewrites `account.json`. The account key stays
  P-256. A generation rollback alone leaves the changed account layout in
  place. [NixOS account service][account-unit] · [lego migration][migration]
- The leaf default changes from P-256 to P-384 and contributes to the hash of
  each per-certificate lego storage directory. Boot starts all six order units,
  so expect fresh issuance into the new directories. Existing `acme-success`
  markers allow the previous trusted certificates to serve while orders run.
  Successful orders replace the served files and trigger nginx reload. A valid
  old leaf can therefore pass an early HTTPS check while a new order is failing.
  [Release notes][release] · [NixOS certificate units][cert-units]

## Read-only baseline

At 15:47 UTC on 2026-12-13, nginx and `acme-setup.service` were healthy. The six
renewal timers were active and waiting. All six order units were idle with
`Result=success` and `ExecMainStatus=0`. Each served directory had its
`acme-success` marker, `acme:nginx` ownership and a mode-0640 `key.pem`.
`/var/lib/acme` occupied 1,187,328 bytes, including historical state. It has no
submounts. It shares the guest's persistent ZFS root with `/root`, which is
`root:root` mode 0700 and had about 143 GB available.

Public TLS verification passed with SNI, hostname and CA validation for all
nine names. All six leaves were Let's Encrypt P-256 and matched the guest's
public certificate fingerprints. The three aliases shared the apex leaf.
Public DNS queries found no TLSA at the nine `_443._tcp` names and no CAA
restriction at the aliases, apex or `org.`. An HTTP-01 request for an absent
token returned HTTP 404 without a redirect on all nine names.

| Leaf | SHA-256 fingerprint prefix | Expires UTC |
| --- | --- | --- |
| `vpsadminos.org` (`www`, `man`, `ref`) | `6B:F0:B3:B5:4F:79:C5:00` | 2027-02-17 17:31:13 |
| `images.vpsadminos.org` | `A4:88:69:F5:18:80:53:75` | 2027-02-12 22:50:56 |
| `iso.vpsadminos.org` | `33:09:CF:4C:FC:4A:81:30` | 2027-02-13 16:23:24 |
| `cache.vpsadminos.org` | `38:76:E7:F6:0A:B3:73:8C` | 2027-03-11 15:08:54 |
| `docker-registry.vpsadminos.org` | `39:7F:9B:17:D3:3D:22:AE` | 2027-02-04 07:51:47 |
| `check-online.vpsadminos.org` | `29:7A:51:F3:69:C4:D2:16` | 2027-02-13 11:55:29 |

## Preboot capture after approval

Confirm the live identity and legacy layout still match the baseline, and
refresh the six public leaf fingerprints before activation. Run the following
on the proxy itself as root. The full ACME tree is small and preserves the
legacy account, current certs, lego working state, symlinks, ownership and
permissions in one archive. The five existing 26.05 ACME lock slots exclude
managed certificate writers during both capture and comparison. If a lock is
busy or missing, stop and investigate or retry when the normal work finishes.
Keep the archive on this guest under `/root`. The rollout receipt needs only
its path, mode, size, checksum and successful comparison result.

```bash
set -euo pipefail
old=/nix/store/b5bygwiidrp5nr7saxx5idpmv5cnfsac-nixos-system-proxy-26.05.20261118.4077fb9
test "$(hostname)" = proxy
test "$(id -u)" = 0
test "$(readlink -f /run/current-system)" = "$old"
test "$(readlink -f /run/booted-system)" = "$old"
test "$(readlink -f /nix/var/nix/profiles/system)" = "$old"
test "$(stat -c '%u:%g:%a' /root)" = '0:0:700'
test -z "$(findmnt -rn -o TARGET | awk '$0=="/var/lib/acme" || index($0,"/var/lib/acme/")==1')"
systemctl is-active --quiet acme-setup.service

umask 077
(
  for lock in /run/acme/{1,2,3,4,5}.lock; do
    exec {lock_fd}<"$lock"
    flock -xn "$lock_fd"
  done
  account=/var/lib/acme/.lego/accounts/11b019437628fcd7f079
  test -n "$(find "$account" -type f -path '*/keys/*.key' -print -quit)"
  for name in vpsadminos.org images.vpsadminos.org iso.vpsadminos.org \
      cache.vpsadminos.org docker-registry.vpsadminos.org check-online.vpsadminos.org; do
    test -f "/var/lib/acme/$name/acme-success"
    test -s "/var/lib/acme/$name/fullchain.pem"
    test -s "/var/lib/acme/$name/key.pem"
  done

  capture=$(mktemp -d /root/proxy-acme-26.05.XXXXXXXX)
  archive=$capture/acme.tar
  tar --create --file "$archive" --acls --xattrs --numeric-owner \
    --one-file-system -C /var/lib acme
  tar --compare --file "$archive" --acls --xattrs --numeric-owner -C /var/lib
  test "$(stat -c '%u:%g:%a' "$capture")" = '0:0:700'
  test "$(stat -c '%u:%g:%a' "$archive")" = '0:0:600'
  sync -f "$archive"
  stat -c '%n %s bytes %U:%G mode=%a' "$archive"
  sha256sum "$archive"
)
```

The capture is acceptable only after exit zero and a recorded checksum. Keep it
through the proxy verification and rollback decision. [26.05 writer locks][old-locks]

## Verification after the reboot

1. Apply the [rollout identity checks](rollout.md) and check nginx. Confirm
   `acme-setup.service`, `acme-account-11b019437628fcd7f079.service` and each
   `acme-order-renew-<name>.service` ran successfully on this boot. Use
   `systemctl show -p ActiveState,SubState,Result,ExecMainStatus,ExecMainStartTimestampMonotonic`
   and confirm a nonzero start timestamp. The account and order oneshots can
   finish `inactive/dead`. Require all six `acme-renew-<name>.timer` units to
   be active with future triggers. Inspect pending or failed orders before
   accepting the proxy.
2. With `find` metadata only, confirm the effective account has a sibling key
   and `account.json`, with the legacy `keys` path gone and account files
   owner-only. Check all six serving directories for the success marker and
   existing modes. Resolve an OpenSSL binary from the active system closure
   if it is absent from `PATH`. Record public leaf fingerprints and P-384
   (`secp384r1`) from `cert.pem` and compare them to the leaf served for each
   SNI. Verify hostname, SAN, CA chain and expiry for all nine names. For
   example, use `openssl s_client -connect "$name:443" -servername "$name"
   -verify_hostname "$name" -verify_return_error </dev/null`, and extract only
   public leaf attributes with `openssl x509`. A 26.05 leaf or disk/served
   fingerprint mismatch calls for checking order/reload results. Let the
   boot-triggered orders run and observe them without forcing issuance.
3. Check public apex/WWW, man, ref, images, ISO and the cache backend, both
   registry access outcomes, and the `check-online` response. Recheck HTTP
   redirects and the intentional dual HTTP/HTTPS health endpoint. Use the
   existing [rollout health checks](rollout.md#serial-order-health-checks-and-recovery-closures).

## If recovery is needed

Hold the proxy claim and pause acceptance. If SSH fails to return, report the
last observed state to the lead for the user. On reachable SSH, diagnose with
service state and public TLS. If a rollback requires the 26.05 ACME state,
obtain recovery approval and verify the archive checksum on the proxy.
Quiesce all six ACME timers, their order and ensure services, the new account
service and `acme-setup` before replacing state. Confirm they and any active
ACME/nginx reload jobs are settled. Extract into a fresh root-only directory
under `/var/lib` on the same filesystem with GNU tar `--acls --xattrs
--numeric-owner --same-owner --same-permissions`. Compare the staged tree with
the archive and validate the legacy account path, six public certs and modes.
Retain the failed tree by renaming it into that protected staging directory,
then rename the staged `acme` tree to `/var/lib/acme`. If the second rename
fails, reverse the first before starting any units. Keep the 26.11 ACME units
quiesced so they cannot remigrate the restored state.

Then restore the prior system and boot profile using the exact-generation
[rollout rollback procedure](design.md#interrupted-boot-rollback-and-integration),
including its SSH revocation requirements. After reboot, verify the restored
legacy account layout, service/timer state, public TLS and role probes. The
on-guest archive covers state migration and certificate replacement while
guest storage is reachable.

[release]: https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/nixos/doc/manual/release-notes/rl-2611.section.md#L363-L377
[account-unit]: https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/nixos/modules/security/acme/default.nix#L1299-L1344
[migration]: https://github.com/go-acme/lego/blob/v5.6.0/cmd/internal/migrate/accounts.go#L109-L137
[cert-units]: https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/nixos/modules/security/acme/default.nix#L355-L656
[old-locks]: https://github.com/NixOS/nixpkgs/blob/4077fb98f09d5bd847f848ae4f214a4c5b9f0a9d/nixos/modules/security/acme/default.nix#L45-L68
