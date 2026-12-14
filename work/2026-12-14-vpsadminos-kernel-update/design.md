# Stable Linux 6.12.122 for vpsAdminOS

## Scope and evidence

Replace the stable default only. The remote vpsfreecz/vpsadminos HEAD is
`staging` at `4150aa5a9d529d190cbd6780fd080666b4f35110` on initial inspection.
It selects 6.12.121 build 1 and unstable 6.18.49. Keep every existing catalog
entry and all explicit pins. No change to nixpkgs, the ZFS project, recipes,
workflows, tests, livepatch releases, site configuration or running machines.
The [kernel update process](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/docs/os/kernel-updates.md)
and [patch-series policy](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/docs/os/patch-series-policy.md)
already document this operation for maintainers. Keep this release's evidence
in the session Markdown records. No durable product documentation change.

| Source | Tag object or ref | Commit |
| --- | --- | --- |
| kernel.org stable v6.12.121 | `da50981d0dc596f463670330baee92a59aa2a020` | `9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4` (old_base) |
| Packaged vpsfreecz/linux | `refs/heads/vpsadminos-6.12.121` | `06c6191d104083b0d667f12bc3b7e9df20f2c397` (old_head) |
| kernel.org stable v6.12.122 | `52d76480c23a0f35e4329e8fe2c3fd50e8103e30` | `d55bde4653692400e0cbb40c5400b295da34bf82` (new_base) |

These are `git ls-remote` results. Local predecessor Makefiles report
6.12.121 and the target stable mirror's Makefile reports 6.12.122.
`old_base..old_head` is linear with 50 commits, including six without a
product prefix. The series alias points elsewhere. The remote advertised
no branch matching `*6.12.122*`. An existing version ref can only count
when it equals the independently verified final SHA. A matching name or
upstream release alone cannot establish the shipped downstream behavior.

## Package K • Linux source and candidate archive

Settled for lead release to implementer0 after the lead registers the exact
old-head worktree and initial tracking is committed. Exclusive ownership covers
the session's Linux topic, its replay paths, backup, owned scratch space if
needed, and Linux inventory/evidence in session Markdown. Keep the final remote
version ref reserved for the lead's post-verification publication step.

1. Follow the repository skill and both guides above. Keep
   `GIT_NO_LAZY_FETCH=1` throughout, including continuations. Deliberately
   acquire the exact required upstream objects, verify tags, peeled SHAs,
   Makefiles and old-base ancestry of both old_head and new_base. Check local
   instructions in the acquired trees. Save the full ordered old range and
   confirm no merges before replay. Preserve old_head under an exact dated
   local backup ref. Stop and reconcile any identity or scope discrepancy.
2. On the isolated topic use the runbook's
   `git -c rerere.enabled=false rebase --no-update-refs --reapply-cherry-picks --empty=stop --onto "$new_base" "$old_base"`.
   Inspect every patch, including clean transplants, generic fixes and the
   NFS/lockd tail. Check upstream interactions in scheduler/CPU view, memory,
   namespaces, networking and filesystems. Preserve both sets of behavior.
   Resolve conflicts at the logical owner with truthful provenance and
   version history. Keep unchanged patch versions. Only omit a patch with
   exact upstream equivalent, ancestry and source/effect proof. Escalate
   behavior changes or out-of-scope fixes to the lead.
3. This is a partial clone. For stalls or interruptions preserve uncertain
   edits and check HEAD, index, done/todo and the inventory before retrying.
   Follow the runbook's non-promisor scratch and read-only alternates route
   for demonstrated classification stalls. Acquire missing objects explicitly,
   never change shared configuration. Verify import head/tree and clean state.
   An owned rebase can be aborted back to the saved start after reconciliation.
4. Supply one Markdown row per old patch with full old and new SHA or exact
   upstream equivalent, disposition, rationale and focused evidence. Include
   final order, counts, range-diff, patch equivalence, actual patch and final
   tree inspection, conflict/empty decisions, marker and `git diff --check`
   results, history/provenance and migration conclusion. Verify new_base
   ancestry. Account for all differences and preserve logical boundaries.
5. Once that source is final, publish the **dated topic only** via SSH and
   verify exact remote equality. Obtain the archive-byte SHA-256 using
   `nix store prefetch-file --json "https://github.com/vpsfreecz/linux/archive/$new_head.tar.gz"`
   without unpacking. Hand off that exact SHA, URL, hash and evidence. Any
   source revision invalidates the corresponding pin, review and affected
   product evidence. Keep one final OS pin.

## Package O • OS catalog and product checks

Settled for implementer0 after the lead accepts K's final candidate and
verified hash. Own the OS worktree, index, checks, evidence and any fixes
within this package. The lead coordinates long checks and CI observation.
Only add `os/packages/linux/catalog/6.12.122.nix` and change
`stableKernelVersion` in `os/packages/linux/available-kernels.nix` in one
logical OS commit. Use the actual UTC date of first catalog addition. No
prior entry for 6.12.122 appears in the inspected staging history.

### Package inputs and invariants

The complete predecessor is
[catalog/6.12.121.nix](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/os/packages/linux/catalog/6.12.121.nix).
Its date is 2026-12-06, with no hold. Its sole build uses old_head and
`sha256-rBATvrQYoj7zXp6rf9Sdtjl+s9wIugVYNqCzpCX20yQ=`. Start the new
regular `{ lib }:` catalog file from that definition. Replace only the
date, Linux revision and Linux archive hash. Preserve these inputs.

- `builds."1"` with recipe `v1` and nixpkgs
  `3c1b4aef12b6d7161428c0a4caf721a9ebc69277`,
  `sha256-OLXAYm7X3o5DT6GcQrD/RzZ5EzR1gPrAja/KVTvVoYI=`. Verify this
  unpacked tree through the fixed resolver. The current OS lock selects
  `ff8c1669a92f2e940794464130164ea73ed8c9a6` for runtime userspace.
  Leave the lock and all retained package sets unchanged.
- Empty `kernelPatches`, no feature/config overrides or post-config patch.
  In `os/packages/linux/`, `packages.nix` selects the native build set,
  `default.nix` adds `bridge_stp_helper`, and `generic.nix` with
  `manual-config.nix` carries the 6.12 configuration and
  `randstruct-provide-seed-5.19.patch`. Preserve these, the existing
  before-6.18 module list, built-in source integration and native tools.
- Paired vpsfreecz/zfs `481845fca6ae3f61ca2262c1a5693a58ae364650`,
  `sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=`.
  `../../zfs/zfs235-free-account.patch` applies to the kernel-side
  built-in builder and external provider through `packages.nix` and
  `os/modules/config/kernel.nix`. ZFS userspace uses the same source
  with current OS pkgs and its own existing substitutions, without that
  kernel patch. Preserve the selected util-linux helper closure.

### Quick checks before independent review

Use the repository Nix environment, with no local kernel or test overrides.
Verify installed Overcommit hooks and inspect their config before signing
if needed. Require normal hooks including Nixfmt and KernelEntryCorrectness.
Run `git diff --cached --check` and the runbook's staged check
`python3 tools/kernel-entry-check.py check --as-of "$(date -u +%F)" --base "$(git rev-parse HEAD)" --index`.
Use `--base "$base" --tree "$head"` for a committed comparison.

1. Evaluate `nix eval --json .#lib.kernelBuilds`. Expect one new pair
   (6.12.122, 1) and every predecessor pair unchanged. Use the runbook's
   `lib.vpsadminosSystem` QEMU expression for stable and unstable and
   explicit 6.12.121. Verify resolved version, revision, recipe, native
   toolchain/pin, `modDirVersion`, sources, hashes, patch order and
   derivations. Inspect the new stable in both `boot.zfsBuiltin` modes
   using `boot.zfsBuiltinPkg` or `boot.kernelPackages.zfs` as applicable
   and `boot.zfsUserPackage` for userspace. Verify stable resolves to
   new_head and unstable still selects 6.18.49 build 1.
2. Verify `boot.kernelPackage.src` by realizing only the selected fixed
   output. Inspect its actual URL, byte hash and source derivation. Check
   both generated CI output drvPaths and use the repository's existing
   metadata assertions, without building any kernel at this stage.
   The examples below are planned probes from the OS root.

   ```sh
   nix eval --impure --json --expr '
     let f = builtins.getFlake (toString ./.);
     in (import ./tools/test-kernel-builds.nix { nixpkgsSource = f.inputs.nixpkgs.outPath; }).checks'
   nix eval --impure --json --expr '
     let flake = builtins.getFlake (toString ./.);
         probe = import ./tools/test-ci-kernel-inputs.nix { inherit flake; };
     in map (zfsBuiltin: (probe.selected {
       kernelVersion = "6.12.122"; kernelBuildRevision = 1; inherit zfsBuiltin;
     }).roles) [ true false ]'
   nix build --no-link --option allow-import-from-derivation false .#checks.x86_64-linux.zfs-package-parity
   ```

   `tools/test-kernel-consumers.nix` explicitly selects 6.12.121 in its
   stable fixture. Leave this existing pin alone and do not count it as
   a test of the new default.
3. Give the lead exact base/head pairs, the final two-file OS diff,
   consolidated commit history, K's complete ranges and correspondence,
   provenance, documentation decision, explicit migration conclusion
   (none expected), checks and gaps. Require independent final review of
   both committed deliverables and their relationship before long product
   checks. Publish the OS feature branch after review to avoid triggering
   self-hosted long runs prematurely. Reconcile any changed staging inputs
   and update affected evidence and review before proceeding.

### Product verification and integration boundary

Use the standard monitor workflow for long or uncertain checks. Prefer one
exact-head branch push and the resulting self-hosted jobs. Record run IDs,
attempts, tested SHA, job results and focused guest evidence. The two OS
paths trigger `Build all kernel versions`, `CI` and `Livepatch qualification`.
The runbook's “Verify the selected product” section describes the matrix
and directs maintainers to build the selected outputs and choose focused
VM tests. The patch-series policy requires proportionate, exact-head
product validation before version publication. The workspace verification
procedure likewise selects sufficient self-hosted jobs.

After the quick checks and independent review, **the two exact target
builds with their input/cache evidence and the focused runtime coverage
below suffice** for source promotion and integration, provided there are
no unresolved relevant failures or missing required contexts.

- Require both `ci-toplevel-kernel-6_12_122-r1` and
  `ci-toplevel-kernel-6_12_122-r1-external-zfs` on the reviewed candidate.
  The matrix uses `make OUTPUT="$output" toplevel` and publishes each
  signed closure/profile. Record the exact derivations and outputs, inspect
  the plan, selected native roots and closure including `kernel-dev`,
  `kernel-for-builtins-config-dev` and `kernel-build-inputs/`. Verify
  generated config, module release and ABI, external module build and
  provider match. Use the cache after publication. Diagnose any miss before
  a local compile and document the intentional-source exception if needed.
  Protect any locally reused outputs under verified, unique session GC roots
  and record owned test data and its release condition.
- Use ordinary `ci` results or focused native runs of the same reviewed
  source and pinned inputs for `zfs/boot-modes` (both guests,
  CONFIG_ZFS=y versus the resolved external module, snapshot/clone/rollback
  and send/receive payloads), `kernel/module-autoload`,
  `osctl/nfs-cancellation` (actual release and source, teardown and NLM),
  and the stable native/compat affinity cases of
  `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2`. Inspect any focused
  coverage called for by K, e.g. `firewall/conntrack` for conntrack changes.
  Use `./test-runner.sh ls '<pattern>'` then `./test-runner.sh test '<pattern>'`
  for gaps. Verify evaluated guest kernel and booted identity against
  6.12.122 and new_head. `kernel/vpsadminos`, the generic CPU-view machine
  and `kernel/vpsadminos-selftests` use unstable.

GitHub on 2026-12-14 at the initial staging SHA reported
`branches/staging` unprotected with checks and contexts empty and
enforcement off, `rules/branches/staging` returned `[]`, and the protection
endpoint returned “Branch not protected”. No required GitHub status was
identified. Honor any changed rules at integration. `Kernel entry check`
is advisory for PRs or manually dispatched. Its staged counterpart remains
mandatory. The weekly retention writer's separate gate does not apply.

Pending retained-version rows, unrelated livepatch checks or the remaining
broad CI suite may continue after integration once the above evidence is in
hand. Track those runs, keep their pending status explicit, and inspect
failures, including failed attempts before retries. A failure with possible
impact on the selected kernel, shared inputs or default configuration
blocks promotion until resolved or shown unrelated. Do not treat a partial
run as a green suite. Leave other branches' and default-branch CI alone.

For this two-file diff, expect livepatch discovery to select zero affected
sets. The literal selector change qualifies for the exemption, and neither
6.12.121 nor 6.12.122 owns a numbered batch. See
`docs/os/livepatches/process.md` under “Regression tests on the livepatch
target”, `tools/livepatch/discover.sh` and the selector-plus-new-catalog
fixture in `tools/livepatch/tests/discover-selector.sh`. Investigate a
contradictory result against the actual push range.

## Compatibility, recovery and delivery

Preserve userspace, on-disk state and pool features, interfaces, module options
and downstream behavior. No schema, protocol, API, client, migration
or coordinated fleet change is planned. Rebuild modules for the target ABI.
Keep numbered livepatches and their managing generations bound to their
original builds. Preserve old kernels, generations and cache inputs. Future
deployment would be separate, rolling, with a reboot per host and checks of
kernel, modules, pools and containers. Recover by booting the retained
matching generation while pool features and persisted state remain compatible.
An OS selector regression can be undone by restoring 6.12.121 through a
reviewed follow-up. Preserve published refs. No production activation here.

**Older-boot qualification belongs to a subsequent rollout.** The kernel
runbook's “Initial pinned baseline” sets the older-boot/new-configuration
check “before rollout”. The skill defers to that process and the repository
agent instructions address userspace ports. This update adds a new Linux
source version using the predecessor's established nixpkgs pin, v1 recipe
and ZFS pairing. It changes no existing build revision, userspace or
numbered livepatch target. No mixed-generation switch is required to merge
this update. Before a future rollout, qualify its actual older boot and
candidate configuration, checking the booted module tree, loaded stack,
pool health and payload through the intended transition. A fresh target
boot provides no such evidence.

The lead owns acceptance, review dispatch, Linux version publication and
approval-bound fast-forward integration into vpsadminos staging. No Linux
default/series merge, floating alias move or downstream tag. No claim while
developing, publishing feature work, reviewing, testing or waiting for CI.

1. After exact-head review and product verification, re-read
   `refs/heads/vpsadminos-6.12.122` at `git@github.com:vpsfreecz/linux.git`.
   If absent, publish only the tested SHA there. If equal, reuse it. If
   different, preserve it and escalate. Require fresh exact remote equality
   and record the full ref, SHA, consuming OS commit and archive hash.
2. Before claiming vpsadminos, confirm approval, reviewed final series,
   migration conclusion, passing evidence, clean feature head, hooks, saved
   comparison and fresh target preparation under the coordination guide.
   Reassess changed baselines outside ownership, including patch equivalence,
   changed inputs, quick checks, review and long checks as applicable.
   Keep the claim to the fresh target check, fast-forward with hooks, SSH
   push and remote verification. Resolve uncertain effects and release
   before CI or records. Confirm the exact OS head in remote staging and
   track resulting CI separately.

## NFSv3 compatibility finding • 2026-12-15

**Hold Linux promotion and OS integration.** The [first failure and
staging comparison](verification.md#nfsv3-remote-lock-reacquisition-failed)
show a relevant difference. On Linux `36e5266936bce294612791d92b1b0c56ea85a8fe`
and OS `e45fff3c7085e992a370f3afac89a5315f411485`, example 55 stopped
`nfs1`, observed continued exclusion and successful I/O in `nfs2`, then
timed out trying to reacquire the same lock after the release FIFO write.
On 6.12.121, staging job `151997754071` passed that example and the suite.
The original log lacks the server owner transition after release. It cannot
prove which process or RPC retained the lock.

### Supported behavior and causal hypothesis

The [container shutdown contract](https://github.com/vpsfreecz/vpsadminos/blob/e45fff3c7085e992a370f3afac89a5315f411485/docs/containers/administration.md#nfs-during-container-shutdown)
requires terminal cancellation of the selected client's namespace tree,
including NLM, without waiting for connectivity or cancelling siblings.
The [stable NFS fixture](https://github.com/vpsfreecz/vpsadminos/blob/e45fff3c7085e992a370f3afac89a5315f411485/tests/suite/osctl/nfs-cancellation-common.nix#L964-L1044)
additionally requires a surviving peer to retain exclusion until release,
reacquire after release, and allow the stopped peer to restart and remount.
These are real compatibility criteria for this server/client pairing.
Terminal local shutdown cannot guarantee delivery of CANCEL to an
arbitrary unreachable remote server.

- The VM's live boot mounts a tmpfs root and overlays the store
  (`stage-1-init.sh`, lines 79, 112 and 153–165). The console shows live
  overlay creation. The fixture creates `/srv/nfs-cancellation` on the host
  and `osctl-exportfs` bind-mounts the directory in
  `operations/server/spawn.rb` lines 276–282. Confirm the actual exported
  inode's filesystem in the probe. Both `shmem_file_operations` and the
  paired ZFS `zpl_file_operations` use generic POSIX locking.
- In `fs/lockd/svclock.c`, upstream stable
  [d8da1e4](https://github.com/gregkh/linux/commit/d8da1e421dd48486d0ef639ffc4045da893e39e6)
  changed both `nlmsvc_lock` decisions. The new helper treats files with
  no custom `.lock` as async capable. Previously a contended blocking
  generic request returned NLM blocked on VFS `-EAGAIN` and removed the
  temporary server block. Now `FL_SLEEP` permits `FILE_LOCK_DEFERRED`.
  Without effective remote cancellation, the holder's UNLOCK can wake
  that waiter, and `nlmsvc_grant_blocked` acquires before GRANTED_MSG.
  RPC errors and missing GRANTED_RES can cause repeated callbacks. Explicit
  denial already unlocks in `nlmsvc_grant_reply`. A dropped acknowledgement
  is indistinguishable from an unreachable client on timeout alone.
- The kernel.org 6.12.y tip still matched new_base on inspection. No
  matching remedy appeared in the 6.12 stable queue or mainline
  `svclock.c` history. `15824bb63a07` corrects the separate NFSD v4
  guard. Mainline `fa670101d8ba` serializes retry against server-side
  host teardown, which would require evidence of a competing resource
  scan. Neither change addresses an absent response by itself.

### Diagnosis and release decision

Implementer1 owns the [candidate diagnostic](verification.md#prepared-nfsv3-diagnostic).
Use the exact staging CI pass as the initial control. A matched local
staging trace is useful if the candidate leaves the mechanism ambiguous.
The host overlay preserves the original guest, suite and context hooks,
all six preceding v3 cases, isolation, shutdown and 900-second poll.
Protocol groups normally run in random order, so v3 can run first. A pass
in isolation leaves possible effects of earlier v4 groups unresolved.
The unchanged full suite remains the acceptance check.

Capture both sides of release before trace cleanup. Correlate export
device/inode and filehandle, holder exit, `/proc/locks`, and RPC peer,
operation and status. In `filelock:posix_lock_inode`, match the request
(`fl`), owner, range, flags and result. Both the initial blocking attempt
and `nlmsvc_grant_blocked` use the block's saved `a_args.lock.fl`.
Distinguish the earlier nonblocking probe. The server PID identifies
lockd, and a transport success cannot establish the NLM reply. Record
ring losses, especially if UNLOCK falls between the immediate snapshot
and the oldest event retained after polling.

The predicted discriminator is a deferred blocking waiter on 6.12.122,
successful holder UNLOCK followed by acquisition by that waiter without a
new client LOCK, and subsequent denial of the surviving peer. Expect no
such queued grant on 6.12.121. A live holder, failed UNLOCK, different
file, effective server cancellation of that waiter, or a new intervening
request requires a different diagnosis. An uninstrumented passing retry
alone does not close the original finding.

### Conditional repair package • blocked on diagnosis and lead acceptance

If that transition is confirmed, prefer a matching reviewed upstream fix
if available. Otherwise propose restoring 6.12.121 polling behavior for
generic **server-side NLM** requests only. Implementer0 would own the
Linux topic and `fs/lockd/svclock.c`. Use one consistent explicit
`FOP_ASYNC_LOCK` decision for both the wait path and duplicate-block
guard in `nlmsvc_lock`. Keep the existing non-wait VFS attempt, blocked
reply on contention for waiting clients, and ordinary nonblocking denial.
Preserve GFS2/OCFS2 opt-in, custom non-async handlers, NFSD v4, the shared
capability helper, and client namespace shutdown, retry and isolation.
No grant expiry, forced unlock, lost-ack assumption, client retries after
terminal shutdown, fixture-specific exception or change to the assertion.

This affects all generic NLM exports on this kernel, including ordinary
ZFS files. Linux clients poll at a 30-second interval in `clntproc.c`.
The fallback preserves the previous behavior at the cost of the new prompt
callback for healthy waiters. Clients that wait solely for a callback can
stall as on the predecessor. See the [upstream series rationale](https://github.com/torvalds/linux/commit/09ee2a670d08b309f5cf93fdeaa97fedc22ee9b7).
Special-casing tmpfs would leave the same transition on ZFS. Changing the
client protocol or extending ownership decisions across namespaces is a
broader design and requires separate direction.

If released, keep the 50 transplants accounted for. A deliberate lockd
server policy is a distinct vpsAdminOS logical change caused by the new
upstream base, separate from the existing client teardown patch. Explain
provenance, scope and trade-off in that commit and adjacent code. Preserve
the first candidate for recovery. Repeat K's source, history and archive
checks, then refresh O's single unmerged catalog pin and hash through
normal hooks without altering the introduction date. Re-review both new
histories and semantic delta before long checks. Require the exact new
builds and affected checks above, including the complete unmodified NFS
suite. Also demonstrate a connected blocking waiter eventually acquires
after a live holder releases, then relinquishes to the peer. Allow for the
Linux poll interval and verify real exclusion and progress on a distinct
file. Keep the prior failure and all old results tied to their tested SHAs.
