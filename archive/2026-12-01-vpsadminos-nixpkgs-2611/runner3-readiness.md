# Runner3 readiness, 12 December

Implementer5's single read-only snapshot at08:14:17–08:14:18UTC found no local
readiness blocker for the ordinary full suite after the current job completes.
The current build was left untouched. No CI polling or job-log/content reads
were performed.

`gh-runner3.int.vpsadminos.org` has active/running
`github-runner-runner.service`, ListenerPID2617173. The current listener log's
fixed readiness projection shows one successful session/listening entry, last
01:54:39UTC. There is one Worker, consistent with lead's known build placement;
its job payload was not inspected. There are zero QEMU, virtiofsd and named
test-runner processes. No conflicting native VM resources were observed.

The listener's effective UID995/GID993/groups[993] and its
`TEST_STATE_ROOT=/ci` were projected without dumping environments. The unit
`/etc/systemd/system/github-runner-runner.service` declares
`CacheDirectory=github-runner-test-state`, mode0700, and
`BindPaths=/var/cache/github-runner-test-state:/ci:rbind`. In its actual mount
namespace, `/ci` is an rw,idmapped ZFS mount from `tank/ct/29654`, rooted at
`/private/var/cache/github-runner-test-state`, owned by995:993 with mode0700.
The exact-identity `nsenter`/`setpriv` write-permission check passes. KVM read
and write permissions also pass with that identity. No actual write probe ran.
Ten retained attempt directories were counted; names and contents were not read
and none was removed.

Compared with the earlier runner2 snapshot:

| Resource | Runner3 | Runner2 |
| --- | --- | --- |
| CPUs |48|42|
| Total RAM |100GiB|96GiB|
| Available RAM |96.6GiB|95.6GiB|
| Swap |8GiB, nearly free|none|
| Filesystem available |156.8GiB|161.8GiB|
| State writable in actual service namespace |yes|yes|

Runner3 also exposes about328.9million free inodes and375GiB available shared
memory; load is1.00/0.39/0.14. No material adverse resource difference was found.
Dataset/user/project quota ceilings remain unknown because the relevant tools
are not exposed. Ordinary free space is not quota proof. There is no exact
prior successful same107-case receipt already at hand; none was sought, and no
different provider suite is represented as equivalent evidence.

The readiness snapshot supports allowing the normal native placement on
runner3; it provides no basis to cancel solely because this host is selected.
It does not establish a product pass, runtime completion or a six-hour/quota
guarantee. Lead retains scheduling and CI decisions. No source, configuration,
service, labels, eligibility, credentials or fleet settings were changed; no
stop/restart or dispatch occurred.

Raw evidence is in CONFIG `.gems/runner3-preflight-20261212/`:
`host-preflight.stdout`, `host-preflight-result.json`, `readiness-receipt.json`
and `evidence-sha256.json`. The SSH command and tool session16180 are joined;
no owned command or child remains active. Execution capacity is free.
Lead report `43ee68be-4307-477d-9d0a-25d4f28977a7` is saved as
`lead-report.json`; delivery acknowledgement remains uncertain after one
identical retry. This tracking copy preserves the result independently.
