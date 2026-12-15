# Runner2 readiness correction, 12 December

Read-only implementer5 preflight, observed at 08:09:46 UTC. This corrects the
earlier host-namespace `/ci` permission conclusion; preserve the original receipt
as evidence of that incomplete check.

Runner2 is locally idle and its listener is active. Listener PID1007340 has
effective UID994/GID992 and supplementary group992. Its only projected
test-state environment setting is `TEST_STATE_ROOT=/ci`.

The authoritative unit `/etc/systemd/system/github-runner-runner.service` has:

- `CacheDirectory=github-runner-test-state`, `CacheDirectoryMode=0700`;
- `BindPaths=/var/cache/github-runner-test-state:/ci:rbind`;
- `PrivateTmp=yes`, `ProtectSystem=strict`.

The host and listener mount namespaces differ. Inside the listener namespace,
`/ci` is an rw,idmapped ZFS mount from `tank/ct/27536`, rooted at
`/private/var/cache/github-runner-test-state`. It is owned by UID994/GID992 with
mode0700. Its device/inode214/4540147 match the named host cache directory.
The read-only permission check passed with the listener's exact identity:

```text
nsenter --target 1007340 --mount -- setpriv --reuid 994 --regid 992 --groups 992 -- test -w /ci
```

No permission repair is needed. The earlier root-owned host `/ci` was the covered
mountpoint, not the actual job path. The normal final454 preparation action at
`.github/actions/prepare-test-state/prepare-test-state.bash` uses this state root
and an unprivileged `mkdir`; its permission prerequisite is satisfied in the
service namespace. No write probe or service/configuration change was performed.

There are zero Worker, QEMU or virtiofsd processes. The actual state root contains
nine retained attempt directories; names and contents were not inspected and
none was removed. It exposes 173,712,211,968 bytes available and ample inodes.
The earlier host-view zero directory count is superseded. Earlier capacity
metadata reports42 CPUs,96GiB total memory and about95.6GiB available memory.
KVM exists with mode0666. Dataset/user/project quota ceilings remain unknown
because the relevant interfaces are not exposed by the available tools. Free
filesystem space does not establish those ceilings; no present quota failure
was observed. Permission metadata is not an actual write/EDQUOT test.

Exact published454 `.github/workflows/ci.yml` uses bare `runs-on: self-hosted`
for both build and test. Its dispatch inputs provide no runner/group/label target.
Org runner and group3 API reads return403 with current credentials. This is an
inventory visibility limit, not evidence that runner2 or another runner is
unavailable. Sole eligible runner2 has not been established, and draining
runner1 alone is not proved sufficient without the eligible-fleet view.

The shortest existing route is the ordinary lead-owned `ci.yml` dispatch after
the released normal administration eligibility window and fresh assignment
verification. Owner0 retains runner1 recovery/ineligibility ownership. No new
workflow, label, credential or drain mechanism is proposed. No runner was
stopped/restarted and no workflow was dispatched by this preflight.

Raw evidence is in CONFIG `.gems/runner2-preflight-20261212/`, especially
`namespace-clarification.stdout`, `namespace-corrected-readiness.json` and
`namespace-evidence-sha256.json`. Corrected receipt SHA256:
`1061eaf14a2d9e9bd43f9b2c2c58f7eb643c5231e74cca5a106065b80c5cf521`.
Report ID `f8c58dbe-0ce2-4edd-89ba-0c6c5dfc322c` is saved as
`namespace-lead-report.json`; delivery acknowledgement is uncertain. All command
handles are joined, no child is active and execution capacity is free.
