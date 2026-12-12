# Handoff: NFS cancellation and livepatch CI failures

Prepared September 12, 2026. This is a standalone investigation handoff for a
separate development session. The originating initiative concerns devcluster
packaging and disk preservation; it will not change the kernel, osctld NFS
cancellation behavior, or these two fixtures.

## Requested follow-up and ownership

Investigate and repair the NFS/kernel integration and its test coverage. The
user chose to handle this in another session after seeing the findings below.
The earlier proposal to include kernel repair in the devcluster initiative is
superseded. Whether to disable osctld's legacy fallback remains undecided; do
not infer approval for that particular compatibility change.

Use a separate initiative, branches, worktrees and disposable VM state. Follow
the workspace and repository AGENTS.md rules. Do not mutate the originating
initiative's worktrees, branches, tracking records or retained devclusters, and
do not use the password-reset session's cluster. Read-only source/evidence
inspection is sufficient to pick up this handoff.

Workspace: `/home/aither/workspace/ai/vpsfree.cz`.
Canonical repositories: `repos/vpsadminos.git` and `repos/linux.git`.
Remotes: `git@github.com:vpsfreecz/vpsadminos.git` and
`git@github.com:vpsfreecz/linux.git`. Default branches are respectively
`staging` and `vpsadminos-6.12`.

## Confirmed integration mismatch

The original NFS/livepatch integration commit
`36589f99162c65ff3aaea0b60df92d78ddecb0dc` was validated with Linux 6.12.95 as
the default. It reports five identity cases, 40 NFS cases and a complete native
suite passing on that candidate.

Its rebased staging version is
`c3f219a385e605ac00f2864c9c311902620271cd`. Comparing those commits shows the
two fixtures unchanged, but the inherited default kernel changed to 6.12.109.
That default came from `69299d992725fd5f39968280fb80aee103f7d38e` on September 8.
The September 9 integration updated the retained 6.12.95 entry without selecting
it in either fixture.

At investigation time, remote staging was
`1a6c9980cf6e8c7eb8c73f063788708f5c93d447`. It differs from the devcluster
branch's original base `3eaf7b7320754715b38fc629e7f0ce23d13402cd` only by a
flake.lock update. The kernel selection mismatch remains present there.

`os/packages/linux/available-kernels.nix` selects:

| Version | Linux source | Variant | Role |
| --- | --- | --- | --- |
| 6.12.109 | `9ccd5d6597a6ddbe5b44fb885ddf96e4dbc332dd` | none | Stable and unstable default |
| 6.12.95 | `563bbb35e8753e1bb34dad19ebeec8962ee3c1cd` | `nfs-cancel` | Retained cancellation kernel |

Nix evaluation confirms that the available-patch list for 6.12.109 is empty,
with patchVersion 0. The 6.12.95 cancellation variant has patchVersion 6 and
the `bp-6.12.95-nfs-cancel-cumulative` and `bp-6.12.95-nfs-cancel-uname` inputs.

## Livepatch failure

`tests/suite/kernel/livepatch-kernel-identity.nix` enables live-patches but does
not select a kernel. Its suite setup unconditionally reads
`/etc/vpsadminos/livepatch-monitor.json` before any of its five examples.

`os/modules/services/livepatches/default.nix` defines buildEnable as
`patchVersion > 0 && cfg.enable` and emits that JSON only when buildEnable is
true. Thus the absent file is expected for default 6.12.109, which has no
registered livepatch. This failure does not demonstrate a broken loader or a
failed identity comparison: the assertions never run.

The natural fixture correction is to select the intended 6.12.95 cancellation
variant explicitly and assert the expected kernel/variant before lifecycle
checks. Do not fabricate a monitor file, skip the assertions, or load a
6.12.95 module into another kernel. The AMD and Intel lifecycle jobs already
select 6.12.95 explicitly and pass; they do not validate default 6.12.109 NFS.

## NFS assertion failure

`tests/suite/osctl/nfs-cancellation.nix` also inherits the default kernel.
`mount_nfs` intentionally supplies no `hard` option and requires the effective
mount to be hard, because removing the kernel's forced-soft policy is part of
the feature being tested. It covers versions 3, 4.0, 4.1 and 4.2.

The pinned 6.12.109 `fs/nfs/fs_context.c`, around lines 1407–1410, explicitly
sets NFS_MOUNT_SOFT for non-initial user namespaces unless SOFTERR is selected.
This directly explains the observed `soft` mount. Supplying `hard` or weakening
the test would not repair the intended default behavior.

Linux commit `563bbb35e8753e1bb34dad19ebeec8962ee3c1cd` removes that override
and adds host-owned terminal namespace/tree cancellation. It also changes
RPC admission/activation/restart serialization, NFS client and volume lifetime,
sysfs callback draining, and shared NFS/NLM client handling. Its scope is 16
files, approximately 440 insertions and 55 deletions, over parent
`68f3357add6ad462a99b99f4e76c6441f34b05ba`.

Pinning only the fixture to 6.12.95 would validate the retained implementation,
but would not add hard-retry/cancellation support to the 6.12.109 default.
Decide and document that distinction in the follow-up.

## Separate observed kernel fault

The earlier devcluster feature run also crashed during NFS failure cleanup on
6.12.109. This is a real kernel fault, separate from the mount-option assertion:

```text
BUG: kernel NULL pointer dereference, address: 0000000000000028
CPU: 0 UID: 0 PID: 5025 Comm: master.rb:47 Not tainted 6.12.109 #1-vpsAdminOS
In memory cgroup /system/service/osctld
RIP: 0010:rpc_cancel_tasks+0x4f/0xb0
RAX: 0000000000000000 RBX: ffff8ffe990b1e18
R15: fffffffffffffff8
Call Trace:
 shutdown_store+0x103/0x1b0
 kernfs_fop_write_iter+0x14a/0x1f0
 vfs_write+0x2bd/0x4d0
 ksys_write+0x70/0x100
```

The faulting instruction is `49 8b 47 30`, reading at R15+0x30 = 0x28.
The preceding code loads a task-list link and derives a task pointer by
subtracting eight. Combined with the registers, this shows a NULL task-list
link while traversing an RPC client's tasks. It does not by itself identify
which lifetime race invalidated the list.

On old kernels, `osctld/lib/osctld/container/nfs_cancellation.rb` falls back
from missing namespace controls to writing per-filesystem `shutdown` files.
That fallback was added by `3f1639b303b320c98c6098d5fbf88deb8ecbd9b0` and is
explicitly covered by an osctld unit test. The old 6.12.109 `shutdown_store`
directly uses NFS/ACL/NLM RPC clients. The cancellation source adds callback
draining, volume locking, initialization checks, and locked NLM handling that
the default kernel lacks.

The lifetime/locking differences are investigation leads, not proof of which
individual change fixes the recorded crash. The final feature run did not
show this stack. Its absence in a later run is not evidence that the fault is
resolved. Do not treat a successful rerun as a substitute for diagnosis.

## CI evidence and retrieval

| Run | Revision | Relevant outcome |
| --- | --- | --- |
| [34398676068](https://github.com/vpsfreecz/vpsadminos/actions/runs/34398676068) | staging `c3f219a38` | Same absent monitor file and soft/hard mismatch |
| [34630335805](https://github.com/vpsfreecz/vpsadminos/actions/runs/34630335805) | `e6c4c5cfa` | Same failures; additionally the teardown fault above |
| [34648101590](https://github.com/vpsfreecz/vpsadminos/actions/runs/34648101590) | `1b6566219` | 78/80 tests pass; same two failures; no matching teardown stack |

Artifact names are `os-test-logs-<run-id>`. Artifact IDs verified on September 12:
10278015008 for run 34630335805, and 10284335390 for run 34648101590.
Retrieve into this follow-up's own scratch directory:

```sh
gh run view 34630335805 --repo vpsfreecz/vpsadminos --log-failed
gh run download 34630335805 --repo vpsfreecz/vpsadminos \
  --name os-test-logs-34630335805 --dir <owned-scratch-directory>
```

Relevant artifact directories:

- `os-test-kernel__livepatch-kernel-identity-01903708`
- `os-test-osctl__nfs-cancellation-e35cd711`

Read `test-result.txt`, `test-runner.log`, `machine-shell.log` and
`machine-console.log`; the complete crash is in the earlier NFS console log.
The earlier third failure was an Alpine package/index fetch error, not another
NFS result. It did not recur in the final run.

The original initiative retains curated evidence in `ci-evidence.txt`,
`ci-investigation.md`, `disk-ci-evidence.txt` and `disk-ci-result.json`, adjacent
to this handoff. The final disk-preservation, both VM drivers, module-autoload,
distribution start/stop and full installer tests passed. The kernel failures
predate the devcluster work, but that does not resolve them.

## Repair and validation considerations

1. Reproduce the selection mismatch by evaluation and inspect the crash before
   choosing a repair. Keep fixture selection and default-kernel behavior as
   distinct acceptance criteria.
2. If porting cancellation to 6.12.109, compare the complete dependency context
   with 6.12.95. Do not blindly replay its prerequisite/security history onto
   the newer stable kernel. In particular, the old sysfs path directly reads
   the NLM RPC client, while the port relies on locked NLM helper behavior.
3. Preserve exact-source livepatch identity and module ABI boundaries. A
   shared release string is not compatibility proof. Leave the existing
   6.12.95 boot variants and matching patch artifacts intact.
4. Explicitly decide behavior on old running kernels lacking namespace
   controls. Removing osctld's unsafe legacy fallback and relying on old
   soft-mount behavior until reboot is one option; it is not yet an accepted
   implementation decision. Address daemon/kernel deployment order and
   rollback. Hard-retry kernels need a daemon capable of bounded cancellation.
5. Add regressions for the recorded legacy shutdown path and concurrent
   mount/unmount/teardown, plus the existing NFSv3/v4.0/v4.1/v4.2 outage,
   checksum, shared-client, namespace, daemon-restart and dirty-PID1 matrices.
   Inspect kernel logs after teardown, including failure cleanup. Preserve
   data assertions for ordinary outage recovery; terminal cancellation does
   not promise durability of pending writes.
6. Run required review before long integration tests. Build/publish needed
   kernels through the OS CI/cache workflow. Avoid accidental local kernel
   compilation; intentional kernel development builds require an explicit
   recorded reason. Existing 6.12.95 identity/lifecycle coverage must still
   pass, and new default-kernel coverage must verify the actual booted source.

The partial Linux bare clone made even source-object lookups expensive during
this investigation. Read-only GitHub commit APIs and exact raw source URLs
were a fast fallback. Do not run a broad history scan before checking whether
the needed objects are local. No kernel sources or runtime were changed here.

Originating session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-09-11-devcluster-packaging-investigation/

## CI addendum observed during resource cleanup

[Run 34686156204](https://github.com/vpsfreecz/vpsadminos/actions/runs/34686156204)
at integrated head 15802517e completed with 77/80 tests successful. Downloaded
artifact 10295904850 (`os-test-logs-34686156204`) confirms:

- The identity fixture still fails reading the absent livepatch-monitor.json.
- NFS still fails its hard-mount assertion and reproduces the exact teardown
  crash: 6.12.109, rpc_cancel_tasks+0x4f/0xb0, address 0x28, R15=-8, called by
  shutdown_store+0x103/0x1b0. This reinforces the separate kernel handoff.
- The additional `kernel/vpsadminos#memory-view-cgroups-v2` failure occurred
  installing Python before memory assertions: Alpine APKINDEX DNS failure,
  then xz-libs-5.8.3-r0 HTTP 404. It is a package-fetch/setup failure, not
  evidence of a failed kernel memory assertion. No blind rerun was performed.

All six driver tests, including disk preservation and both OS drivers, report
expected_success. Curated exact excerpts are in cleanup-ci-evidence.txt beside
this handoff. The full download was removed after curation. Default-branch CI
continues independently; the user explicitly waived waiting for full CI.
