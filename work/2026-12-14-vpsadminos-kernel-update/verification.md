# Package V verification brief

Preparation based on vpsAdminOS `4150aa5a9d529d190cbd6780fd080666b4f35110`.
Run after independent final review and the lead's release. Bind all receipts to
the reviewed OS commit/tree and the Linux commit, archive URL and byte hash
accepted from Package K. Record `git rev-parse HEAD:flake.lock` and the locked
input graph from `nix flake metadata --json --no-write-lock-file .`. Recheck
this brief against the final diff and add any runtime coverage selected by K.
[Design and acceptance boundary](design.md#product-verification-and-integration-boundary)

## Released source and initial evidence

Independent review passed for OS `e45fff3c7085e992a370f3afac89a5315f411485`
(tree `ccec7f3120a4bc5b3b5c3db20a82de4f56650742`, `flake.lock` blob
`259a3b8caed4aa78eea904d1df3c920fc0694869`) and Linux
`36e5266936bce294612791d92b1b0c56ea85a8fe` (archive SHA-256
`sha256-e2kzGFV4guG7/1viL+xgmh6dpydgO0MnzAdlYcZQOeM=`). The replay
preserved all downstream patches without a substantive adaptation. The four
standard focused selectors below cover this update. [Review packet](review-packet.md)

- Matrix run `49362826894` attempt 1 selected `6.12.122` build 1. Detection
  job `151914335838` passed. External `151914596483` and builtin
  `151914596742` were queued on the fallback preflight.
  [Matrix run](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826894/attempts/1)
- Ordinary CI `49362826700` attempt 1 had build job `151914336940` queued.
  Livepatch discovery `151914336925` was queued and had no plan artifact on
  the initial read. Both observations are time-bound.
  [Ordinary CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826700/attempts/1)
  [Livepatch qualification](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826952/attempts/1)
- The exact-head dry run with IFD disabled found 47 builds and three small
  substitutions. Both target toplevel narinfo requests returned HTTP 404.
  The local store also lacked both toplevels. Aitherdev had a trusted Nix
  daemon, 64 CPUs, 71 GiB of available memory, 240 GiB of free store space
  and 41 GiB of free `/dev/shm` on the release preflight. Evidence is under
  `artifacts/package-v-e45fff3-local1/` in `closures.dry-run.log` and
  `closure-identities.json` (Nix derivation JSON paths omit `/nix/store/`).

| Mode | Toplevel output basename | Kernel output and dev basenames | ZFS provider output basename |
| --- | --- | --- | --- |
| Builtin | `nssn6h9jfrxpi5rdjy34g7jkc4szwcrw-vpsadminos-system-vpsadminos-26.11.git.e45fff3` | `93481pqycal4fzvxhxym98r4y08fb2sn-linux-6.12.122`, `yiz7rl91i5bp86wm8whzgdazijpn1j5h-linux-6.12.122-dev` | `pzk6lk7dfy5nciqy5jahfhr33n89aqiz-zfs-builtin-2.3-vpsadminos-6.12.122` |
| External | `j5s88mvrmkh84c3v1ll0rf6qskx7m5hz-vpsadminos-system-vpsadminos-26.11.git.e45fff3` | `fmkyg4ayqdn69993b7gykgjy8r29r0rj-linux-6.12.122`, `6mf0an9ncpfzfbhdrk3n8cwwqp7skhfm-linux-6.12.122-dev` | `azy14ikphsvzyrns9vmmg94nvvbc6rnb-zfs-kernel-2.3-vpsadminos-6.12.122` |

Both target builds bind the reviewed source archive and GCC 15.3 native
toolchain. The external module consumes the plain kernel derivation. The
builtin source integration also uses the plain kernel to prepare its config.

### Local closures and ABI passed

Native operation `8f511ea2-c967-4f90-bd7d-84824cd6135a` built both reviewed
derivations on the Nix daemon store on `aitherdev`. The registered roots under
`gcroots/package-v-e45fff3-local1/` resolve to the exact expected toplevels.
`nix-store --query --deriver` agrees with both derivations in the review packet.
Both output `security-evidence.json` records report clean OS revision
`e45fff3c7085e992a370f3afac89a5315f411485`, kernel and module release
`6.12.122`, and Linux revision `36e5266936bce294612791d92b1b0c56ea85a8fe`.

| Mode | Registered root | Local toplevel NarHash | Closure paths | Retained input links |
| --- | --- | --- | --- | --- |
| Builtin | `toplevel` | `sha256-MVcPOmn9PbjC7pTlS6srDAZSxiIK4kdQT0Lrmqri6rY=` | 803 | 40 |
| External | `toplevel-1` | `sha256-iWnlvHR4ctRQLEDhZlaUJX4DmvADIeT45KAv/3g1Qok=` | 799 | 36 |

Every `kernel-build-inputs/` link resolves to a member of its mode's closure.
The common native nixpkgs path `/nix/store/1dmnilpl6grwwi8yq449npcpylqpf0jr-source`
has the catalog's pinned NarHash `sha256-OLXAYm7X3o5DT6GcQrD/RzZ5EzR1gPrAja/KVTvVoYI=`.
Both modes retain the exact flat archive, GCC 15.3.0, binutils 2.46 and the
paired ZFS source or mode output and patch. The builtin `kernel-dev` is its
integrated kernel's dev output. Its `kernel-for-builtins-config-dev` resolves to
the external mode's exact plain kernel dev output. Compare the full path lists
and retained-input inventories under `artifacts/package-v-e45fff3-local1/`.

| Boot payload role | Builtin store basename | External store basename |
| --- | --- | --- |
| Kernel image | `93481pqycal4fzvxhxym98r4y08fb2sn-linux-6.12.122/bzImage` | `fmkyg4ayqdn69993b7gykgjy8r29r0rj-linux-6.12.122/bzImage` |
| Initrd | `gx1hd7c7ldx8rqywbcqd6rzkvlk8ayvh-initrd/initrd` | `pk3dhlssypwn8zmbp7gggw3dgz79cx72-initrd/initrd` |
| Module tree | `jjhl89siy06ab17hw1iv974hvs1gpvz3-linux-6.12.122-modules` | `wd9v7aj66cil74bv70xnq45kv1l743l5-linux-6.12.122-modules` |
| Kernel config | `awa22ddxhkg0n3x0gbgbxmaa2igwsgvn-linux-config-6.12.122` | `4rrx3ryiyvpix43g1lxk9ig58hd4ws5y-linux-config-6.12.122` |

Each generated config matches its selected dev `.config` byte for byte.
Builtin confirms `CONFIG_ZFS=y`, a `kernel/fs/zfs/zfs.ko` record in
`modules.builtin` and no loadable ZFS module. External has no `CONFIG_ZFS`
assignment. Both configs enable `CONFIG_MODVERSIONS`. External `modinfo`
resolves `zfs.ko.xz` and its `spl.ko.xz` dependency to the exact selected
provider `azy14ikphsvzyrns9vmmg94nvvbc6rnb-zfs-kernel-2.3-vpsadminos-6.12.122`.
Both report `6.12.122 SMP preempt mod_unload modversions`. All 425 ZFS symbol
imports match the CRCs of the selected kernel (327) or SPL (98). All 189 SPL
imports match the same kernel's `Module.symvers`. The retained `local-abi.log`
and `local-spl-abi.log` include the config, symvers, module and symbol receipts.
These are static closure and ABI results. Guest boot and data operations are
tracked by native VM operation `320de3fc-b48c-4c1c-aa41-e5f329234ac8`.
It replaced `ba42cef1-dedb-4651-a1ca-981a5c4d01ee` after the command adapter
failed to preserve shell quoting before any guest ran.
Its selection and initial prebuild receipt match all four intended tests.
The runner selected one four-test preparation slice and at most two local
build jobs. The exact script selection is retained in `selection.log` and the
parent selection in `native-prebuild-selection.json`.

### Initial VM batch passed three independent suites

Native operation `320de3fc-b48c-4c1c-aa41-e5f329234ac8` finished with exit 1.
It ran four scripts. `osctl/nfs-cancellation` was the only unexpected failure.
The three passing cases have `expected_success` result receipts, six QEMU
exit-0 records and matching evaluated and launched kernel, initrd, system and
squashfs paths. The original guest logs, full per-machine payload receipts and
system `security-evidence.json` excerpts are retained under
`artifacts/package-v-e45fff3-local1/native-focused-results/`.

| Suite | Passing evidence at OS `e45fff3c7085e992a370f3afac89a5315f411485` |
| --- | --- |
| `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2` | 165 examples passed. The stable guest's last 10 examples cover native amd64 and 32-bit compat affinity, exact masks and guards, invalid lengths and copy failures. Its booted release and source assertions passed for 6.12.122 and `36e5266936bce294612791d92b1b0c56ea85a8fe`. The other guest uses the existing 6.18.49 tuple. |
| `kernel/module-autoload` | All 16 examples passed across the enabled and disabled stable guests, including wrapper logs, explicit host `modprobe`, allow/block probes and runtime toggle. Both launched the exact reviewed builtin 6.12.122 kernel image. |
| `zfs/boot-modes` | Both 6.12.122 guests passed. Builtin reported `CONFIG_ZFS=y` and no loadable ZFS module. External resolved `zfs.ko.xz` into the verified external provider. Both passed snapshot, clone, rollback and send/receive payload and cleanup checks. |

Guest OS metadata reports the reviewed revision with `revisionDirty=true`.
The native wrapper creates `result/test-runner` before taking its immutable
source snapshot. A private Git index compared that snapshot against the
reviewed commit. Tracked files match, and the sole extra entry is the ignored
wrapper symlink to the pinned runner. The same link is present in the original
and diagnostic clones. The two NFS attempts use the identical evaluated JSON
`/nix/store/6j59s8ds9lkqcvnkljms5fy6hj5l6y0h-os-test-osctl-nfs-cancellation.json`.
The diagnostic's launcher checks the dirty flag and may record an evidence
exit independently of its runner result. Interpret both receipts with this
snapshot evidence.

The original `/tmp/vp.SrJ9Yd/{os,vm}` scratch held 25 MiB of checkout and
36 MiB of VM logs/state at inspection. The watcher is terminal. No runner,
QEMU, virtiofsd, mounts, sockets or disk images remained in that path, and the
four test locks were obtainable. The diagnostic uses a different clone and
state directory and its required candidate fixture closure has its own root.
Retain the copied evidence. The original scratch is disposable once the lead
has accepted the evidence capture.

### NFSv3 remote lock reacquisition failed

In operation `320de3fc-b48c-4c1c-aa41-e5f329234ac8`, `osctl/nfs-cancellation`
booted Linux `36e5266936bce294612791d92b1b0c56ea85a8fe`, release `6.12.122`,
using the local builtin kernel image. The guest asserted the actual release and
archive source before its examples. Example 55/66, `NFS 3 cancels a remote lock
waiter without releasing another container's lock`, failed in 932.99 s. The
three NFSv4 remote-lock variants and NFSv3 legacy NLM case passed earlier.

`nfs1` started the blocked waiter and stopped successfully with the network
isolated. While `nfs2` held the lock, its independent contender failed as
expected and a write on the surviving mount succeeded. After network restore,
the FIFO release command exited 0 at `23:48:32 +0100`. `nfs2`'s post-release
nonblocking `flock` then repeatedly exited 1 until the runner's 900 s deadline
at `00:03:32 +0100`. The last command reached the shell protocol timeout with
guest status marker 124. The intended restart of `nfs1` was never reached.
Examples 56–59 immediately hit the stopped-client state left by that failure.
Later passing examples remain attributable to their individual assertions.

Exact staging `4150aa5a9d529d190cbd6780fd080666b4f35110`, packaged Linux
`06c6191d104083b0d667f12bc3b7e9df20f2c397` (`6.12.121`), passed the same
case 55/66 in 39.01 s and the full NFS test in 5161.42 s on
`gh-runner2.int.vpsadminos.org`. Its first post-release `flock` succeeded in
about two seconds, followed by the expected restart and mount. The unrelated
aggregate staging failure does not invalidate this per-test result. Job
`151997754071` is from run `49343406268` attempt 1. Downloaded artifact
`16818507735` matched GitHub's ZIP SHA-256
`d0097bb283b75dadb98f440a38b712f29ffcb97f32e7bff3ba6af2dc1e14407a`.
Full baseline and candidate shell/console logs, candidate VM boot paths and
the exact job logs are retained under
`artifacts/package-v-e45fff3-local1/nfs-cancellation-first-failure/`.
[Exact staging job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49343406268/job/151997754071)

This failure is directly relevant to the kernel update. Upstream
`d8da1e421dd48486d0ef639ffc4045da893e39e6` changes server `nlmsvc_lock()` in
`fs/lockd/svclock.c` from the export async flag to
`locks_can_async_lock(file->f_op)`. With tested fixture's default `/srv`
directory on the VM's writable tmpfs root, source inspection indicates the
change now permits a queued POSIX waiter. The guest's ZFS container pool is
separate from that export. The retained transcript has no filesystem stat of
the exported inode. If the server has received no `nfs1` cancellation, holder
unlock could grant that queued lock while `nfs1` is stopped. This is a plausible
mechanism, and the FIFO write alone does not establish holder exit, server
UNLOCK, CANCEL delivery, a later GRANTED or its response. The existing lock
diagnostic rescue stops before releasing the FIFO, while this failure occurs
in the subsequent reacquisition poll. The runner removed the trace instance
without an operation-time dump for that interval.
[Linux change](https://github.com/vpsfreecz/linux/commit/d8da1e421dd48486d0ef639ffc4045da893e39e6)

The smallest unchanged paired check is the single native
`osctl/nfs-cancellation` parent with `tests/test-configs/ci.nix`, `--prebuild`,
fresh disjoint state and one job. Compare the exact staging and candidate heads
on the same KVM host. Preserve all prior fixture setup and 900 s deadline. The
existing `VPSADMINOS_NFS_CANCELLATION_EXAMPLE_FILTER` allowlist cannot select
the remote-lock example. If a separate diagnostic run is authorized, preserve
the original isolation, teardown and contention assertions and record the
holder PID/fds, backing filesystem and server lock owners around release, plus
the same filehandle's NLM LOCK, CANCEL, UNLOCK and GRANTED/response evidence.
The active batch continued with its normal runner and timeouts during this
inspection. The NFS failure remains open and independent guest tests keep
their own results.

### Prepared NFSv3 diagnostic

Run the candidate first after the lead releases the native watcher slot. The
verified staging CI pass above is the initial control. A matched local
staging trace is conditional on ambiguous candidate evidence. Both detached
SSH clones under `/tmp/nvd.oYsSWO/` were verified clean with no branch or
remote-tracking refs.

| Source | Clone | OS head | OS tree | Expected boot |
| --- | --- | --- | --- | --- |
| Candidate | `/tmp/nvd.oYsSWO/candidate` | `e45fff3c7085e992a370f3afac89a5315f411485` | `ccec7f3120a4bc5b3b5c3db20a82de4f56650742` | `6.12.122`, Linux `36e5266936bce294612791d92b1b0c56ea85a8fe` |
| Staging | `/tmp/nvd.oYsSWO/base` | `4150aa5a9d529d190cbd6780fd080666b4f35110` | `e3a8b6a67906531838263ca89490124b1ea4cc55` | `6.12.121`, Linux `06c6191d104083b0d667f12bc3b7e9df20f2c397` |

Both use `flake.lock` blob `259a3b8caed4aa78eea904d1df3c920fc0694869`, fixture
blob `00af3d8e1ea5ae7f1e9f5830cdab07b3fc52cfd9`, and the repository's exact
unmodified host runner. The external host Ruby overlay SHA-256 is
`6ae65b2546e4ceb22edf9703794d9b8ef2d0c03bd032db91f8f4db8b1c41301a`.
It loads only in the native runner process and inherits across the runner's
fork. It changes the evaluated Ruby script in memory after Nix prebuild, so
the source identity and all guest image derivations keep the original inputs.
It records the original and observed Ruby script SHA-256 in `test-runner.log`.

The selection keeps the original suite setup, all NFSv3 context hooks, and
the six original v3 predecessors followed by the failing case. Top-level
protocol groups ordinarily run in random order, so v3 can normally run first.
The selected case keeps the original holder, contention checks, waiter,
network isolation, forced stop, surviving write, FIFO release, 900 s
reacquisition poll, restart and mount. The runner asserts seven selected v3
examples before booting. If v3 passes in isolation, preceding v4 protocol
groups in the original attempt remain a possible state difference. A future
fix needs healthy waiter progress and the unchanged complete suite.

The monitor's canonical cwd is `/tmp/nvd.oYsSWO/candidate`. Its exact argv is
the following, with one Bash argument per line of intent.

```bash
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-e45fff3-local1/nfs-v3-pair/run-one.sh candidate
```

The runner uses `tests/test-configs/ci.nix`, `--prebuild --fresh --jobs 1`,
the 900 s default and `/tmp/nvd.oYsSWO/cv` for fresh VM state. The invocation
requires absent state and log directories. It writes `candidate/test.log`,
independent runner and evidence exit receipts, and `candidate/nlm/` under
`artifacts/package-v-e45fff3-local1/nfs-v3-pair/`. The trace stays inside the
isolated test guest and is copied through its existing virtiofs share.
The normal snapshots retain original QEMU boot payload identities and exact
guest OS revision, Linux source and release. Separate `base` invocation uses
`/tmp/nvd.oYsSWO/bv` and `base/` receipts if it is later needed.

At the original FIFO release and after the original reacquisition loop, the
overlay captures server dev/inode/backing filesystem, `/proc/locks`, holder
PID/start and namespace identity, fds/fdinfo, server socket state, and bounded
trace and per-CPU loss statistics. It captures the trace immediately on each
phase marker and preserves the original loop's nonblocking attempts. Match
the retained server `fl` pointer, `fl_owner`, export dev/inode and lock range
across the `FL_SLEEP` request returning `FILE_LOCK_DEFERRED` and any successful
acquisition after holder UNLOCK. Use SunRPC and lockd events to link that
sequence to the same client peer and filehandle. An owner address can be
reused, and the server worker PID identifies the worker. Tracepoint delivery
or RPC transport status does not establish NLM acceptance. Native events
have no dedicated server CANCEL/GRANTED_RES result. If the immediate
post-FIFO snapshot precedes UNLOCK and the long poll overwrites the relevant
trace, mark the interval unobserved. If necessary,
consider a separate bounded protocol capture on the isolated guest network to
compare NLM cookie, owner, filehandle and payload status.

On aitherdev the previous candidate fixture JSON is protected under
`gcroots/nfs-v3-pair/candidate-fixture-json`, including its exact boot payload
closure. Bash and Ruby syntax passed. The overlay loaded the actual previously
evaluated candidate script in a static harness and selected precisely the seven
v3 cases and original hooks without invoking their bodies. Both kernels and
the candidate test images are available. The staging test system and squashfs
were absent locally and in the public cache. A paired run may require normal
staging image assembly, with its kernel and initrd already available. The
candidate-only diagnostic is ready. Remove the owned clones, state and root
after the diagnostic or any necessary matched retry finishes and logs are
preserved.

### Candidate diagnostic confirms the retained NLM waiter

Native operation `98b5f8c5-ecbe-41bb-9033-ff9b0b650cbf` reused the exact JSON
and boot payload of the original failed run. The first six NFSv3 examples
passed. The seventh reached the original FIFO release and reacquisition.
The host overlay logged original evaluated script SHA-256
`72ca8cca03d1188fe7f74c4aaa729047c10f7f44195dc82bb373ffb22454773c` and diagnostic
script SHA-256 `c35950165784fff60bee1759e3ea493334164e2ad83a540f5770a072a1ee3b0d`.
The exported inode was `tmpfs` dev `00:18`, inode `1583`, with the whole-file
write lock range `0..9223372036854775807`. The early trace snapshots retained
all 2,215 and 2,404 events respectively, with zero overruns or drops on all
four CPUs. Guest trace timestamps below use the trace clock.

| Time | Server and client evidence |
| --- | --- |
| `588.660266` | `nfs1` peer `192.168.1.21` sends the original nonblocking LOCK probe. Its server `F_WRLCK` returns `-11`. This is a separate request. |
| `591.998179` | Next LOCK from `.21`, XID `0xb371e1dc`, reaches lockd. VFS defers the blocking `FL_SLEEP F_WRLCK` with `ret=1`. Request `fl=0000000067d1c25c`, owner `0000000094cb7169`. |
| `601.173567` | `nfs1` starts async CANCEL. XID `0xb471e1dc` is submitted to local transport, and the task ends `-EIO` with no matching server dispatch in the intact interval. The pre-FIFO server snapshot still shows the holder and queued request while `nfs1` is stopped. |
| `618.227120` | The holder peer `.22` UNLOCK reaches lockd after the FIFO signal. Its server `F_UNLCK` returns 0. `nfs2` holder PID 604 with fd 3 for the file is absent in the post-FIFO snapshot. |
| `618.227765` | The *same* deferred request pointer, owner, inode and range acquires with `FL_SLEEP F_WRLCK ret=0`. There is no intervening `.21` LOCK. A POSIX WRITE remains on the export with `nfs1` stopped. |
| `618.228296` | The server starts `GRANTED_MSG`. The same task looks up `nfs1`'s lockd port and attempts a connection to `.21:111`. Neither confirms the NLM grant went on the wire or received a protocol response. Subsequent original nonblocking `.22` reacquire attempts return 1. |

This confirms the conditional repair discriminator. The architect and Linux
replay owner independently confirmed the exact pointer/owner correlation. The
verified exact staging case remains sufficient as the original comparator.
An extra local baseline trace is unnecessary for this attribution. Keep the
healthy connected waiter test on a distinct file and the unchanged complete
NFS suite as separate verification for any reviewed repair. The original
watcher remains responsible for the diagnostic's terminal status. The
before/after artifacts and bounded transcript snapshot were preserved during
the live poll in `nfs-v3-pair/candidate-live-evidence/` under Package V's
artifact directory.

The diagnostic then reached its natural terminal state. All six predecessor
examples passed, and the unchanged seventh example failed after 953.19 seconds
when its original `nfs2` nonblocking reacquisition command was terminated at
the 900-second polling bound. The selected test ended after 1603.33 seconds
with `runner.exit=1` and `test-result.txt` equal to `unexpected_failure`.
The final snapshot at trace time 1526 retained the POSIX whole-file write lock
on tmpfs dev `00:18`, inode `1583`, while `nfs1` was stopped and its former
holder process was absent. All four per-CPU trace buffers still reported zero
overruns, commit overruns and dropped events. The final raw trace contains
66,122 events and is preserved as `candidate/nlm/after-poll.trace`, with its
summary, loss statistics, machine logs and exit receipts beside it. Teardown
left no matching QEMU, virtiofsd, mount or socket, and the test state lock was
obtainable. The wrapper-specific evidence receipt remains 1 because of the
separately recorded `revisionDirty` source-snapshot caveat; the exact boot
payload receipt itself matched.

### Repaired-head verification batch

Wait for the lead's accepted repaired Linux commit, archive bytes and final OS
revision, and independent final review. The previous accepted source and all
its results remain bound to the first revisions. Compare the exact incremental
Linux and OS ranges before selecting coverage. Require `fs/lockd/svclock.c`
as the only incremental kernel path and only the Linux revision/hash values in
the OS catalog changing from the first candidate. Verify the input lock,
recipe/toolchain/config, ZFS inputs and ordinary fixture/runner hashes. The
first candidate's exact affinity and autoload passes remain relevant evidence
for unchanged scheduler and module policy. They do not establish final-head
runtime status. The architect confirmed final-head CI or native evidence for
both requirements. [Repair design](design.md#repair-sequence-and-acceptance)

| Check | Shortest faithful repaired-head evidence |
| --- | --- |
| Kernel and cache | On the exact new OS push, use only the two `6.12.122 r1` mode jobs for release. Evaluate fresh target toplevel, kernel, dev, initrd, module tree, selected config, ZFS and source paths. Record run/attempt, checkout, `BUILD_OUT`, cache copy and profile. Query both toplevels and recursively verify signatures on the union of the signed closures. Reconcile closure path references and NarHashes with the rooted local images. Use the first candidate's signing/config metadata findings to guide comparison. Changed inputs require fresh evidence before attributing any new byte differences. |
| ABI | On exact new mode outputs, compare generated and dev configs, release and `Module.symvers`; verify builtin `CONFIG_ZFS=y` and modules.builtin. For external, resolve `zfs` and `spl` in the booted module tree, record provider/vermagic and compare all ZFS imports against the exact kernel and SPL exports, and SPL imports against the exact kernel. Verify dev, source, recipe, toolchain and `kernel-build-inputs/` roots. The original ABI results describe the original build only. |
| Cancellation | One unmodified full `osctl/nfs-cancellation` parent on the repaired builtin image, including all 66 examples and 900 s timeout. Start as soon as the repaired builtin can substitute or is rooted. This is the long critical path. No diagnostic overlay in this process. |
| Connected waiter | Separate normal runner process on repaired builtin with only the host observer/control overlay. Reuses original v3 VM/server/client setup and context. Use a distinct file and keep both clients online. Require holder lock and nonblocking exclusion, then a later blocked server LOCK for the one supervised blocking waiter, hold transfer within 75 s, peer exclusion while the new holder is active, and final reacquisition. Preserve exact identity and raw bounded trace. |
| Both ZFS modes | `zfs/boot-modes` once at the repaired head, covering actual boot of both rebuilt kernels with their correct providers and the full payload checks. One external guest is enough for the module provider and ZFS data path. The full NFS and connected checks use the product's normal builtin fixture. |
| Autoload and affinity | Require successful `kernel/module-autoload` and `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2` with its exact stable native/compat group. Use exact repaired-head CI job logs if available. Otherwise include them in the shorter native lane. The auxiliary unstable affinity VM retains its original pin. |

On `aitherdev`, use a single monitored batch with two lanes. The first runs
unmodified NFS. The second runs the connected control and then the missing
independent cases one parent at a time. Use fresh per-parent short state
directories, separate runner processes, `--prebuild --fresh --jobs 1` for each
lane, and one Nix job at 12 cores per lane. Recheck `/dev/kvm`, memory,
`/dev/shm` and store headroom at launch. Start with `nfs` if only builtin is
ready, then use `other` for the remaining exact-head cases once the native
slot and both modes are available. When both modes are ready initially,
`all` starts the two lanes together. An operation receipt covers both child
lanes. Keep each result file and the combined exit. Stop duplicate queued
work only under the lead's separate authority. Do not start a parallel local
build of a mode already building effectively on CI.

The host-only control is `artifacts/package-v-lockd-repair/connected-v3.rb`.
Static checks against the existing evaluated fixture retained exactly the
original suite and v3 context hooks and the one added control example. The
trace parser rejects the earlier nonblocking probe, wrong peer and deferred
return. It requires a distinct `.21` LOCK after the waiter marker and the
server export's device/inode with `F_WRLCK`, `-EAGAIN` and no `FL_SLEEP`.
The waiter itself runs one blocking call. A 75 s acquisition budget covers
the 30 s kernel poll plus margin, separate from the holder's 90 s startup
grace budget. The runner is built from the locked OS flake with its output
link under the session root outside the clone. This keeps the earlier
`result/test-runner` symlink out of the Nix source snapshot. Provenance,
console, result and trace data are retained per lane.

Before local compilation, rerun the cache/status preflight from this brief
using the new evaluated output paths and fresh negative cache TTL. Check the
exact candidate archive bytes with the candidate fixed-output source path
and protect them locally if needed. The first ordinary CI failure was a 429
on the first archive. If a repaired-host fetch hits 429, preserve exact job
logs, verify the reviewed flat source hash and arrange authorized normal
runner/cache availability before a targeted retry. Reuse an already signed
target or active capable job when appropriate. For queued missing modes,
the existing exact two-target direct flake build with unique links provides
one bounded local batch. No source, CI or cache mutation was launched from
this preparation.

Bind `artifacts/package-v-lockd-repair/accepted-inputs.json` after review. Use
the exact `osHead`, `osTree`, `linuxHead` and `linuxArchiveHash` in that receipt,
the fresh absolute `scratch` prefix containing detached `os`, attempt-specific
`roots` and `evidence` directories, and evaluated `builtinKernel` and
`externalKernel` paths with `/bzImage`. Use `additionalNativeSelectors` for
the known exact-head gaps. The normal default if native evidence is needed
for all independent cases is the three selectors listed above.

The repaired input packet is otherwise concrete. Linux is
`94dbb72c4b3a0c0dff5062e710206b688087d0ad`; its rooted canonical archive is
`/nix/store/sbl9495aqikxk43x44mbzybvy718h0ad-94dbb72c4b3a0c0dff5062e710206b688087d0ad.tar.gz`
with flat hash `sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`. The OS
head is `78f9de38f373ee729a2f54e35d753974e79d98f1`, tree
`ef84f92018dcf966693763a020b800eb6ae595d7`. Its only delta from the first
candidate is the repaired Linux revision and archive hash in the 6.12.122
catalog. The evaluated builtin target is
`/nix/store/hfwjlmyxkiyzh0z26y4fwn7f9c7q53nw-vpsadminos-system-vpsadminos-26.11.git.78f9de3.drv`
and expects `/nix/store/9ays4s9albd51rlaj5ggm5mms96rswzb-vpsadminos-system-vpsadminos-26.11.git.78f9de3`.
Its selected direct-boot kernel is expected at
`/nix/store/6j5b13lvk07cqgg17jav9hqp250dcz3s-linux-6.12.122/bzImage`.
The external target is
`/nix/store/rqhv9y0gcz0agqan7wpyan7x3qah9pfn-vpsadminos-system-vpsadminos-26.11.git.78f9de3.drv`
and expects `/nix/store/zxn6s0ya7j51d8k502ncg48xh6m34f76-vpsadminos-system-vpsadminos-26.11.git.78f9de3`.
Its selected kernel is expected at
`/nix/store/pcnmdli3x4c58pg6nlga04dfwlh9w3g6-linux-6.12.122/bzImage`.
These are evaluated identities, not realized or signed-closure proof. The
independent repaired-head review passed without Blocking or Important findings,
and both dated refs now publish the exact heads. The clean detached clone is
`/tmp/vpr.Sy3sPU/os`. It has no branch or remote-tracking refs and matches the
head, tree, lock and unchanged NFS fixture blob above. The accepted input
receipt has SHA-256
`489e5ef898cd52b46a8cdcbd4acba8881b3660079223c1088efa35e6519c4332`.

The evidence collector is fail-closed for every selected parent and guest.
It requires exactly one expected test state, the exact machine count, an
`expected_success` result, every required machine launch log, equality of all
four configured and launched payload roles, direct boot, QEMU exit 0, the
mode-specific kernel, and the booted OS/Linux/release identity. Each machine
log must contain exactly one QEMU launch, exit, direct-boot marker and zero
exit status. The unchanged unstable affinity guest is also bound to the exact
evaluated 6.18.49 bzImage, release and source. The
connected control additionally requires all three trace stages and its own
boot identity. Missing state, config, log, receipt or trace makes
`evidence.exit` nonzero. Its prepared checksum is
`7362a8e6536480ff938ef79d66e2d73d3cbdad5bdcae7bef61145abab1604a42`;
Bash syntax and both stored checksum receipts pass.

At the initial exact-head check, external target job `152159573809` in kernel
run `49432037018` attempt 1 had started, while builtin target job
`152159573831` was queued. Ordinary Build OS job `152159359599` in run
`49432037012` was active. Livepatch run `49432037123` attempt 1 had passed.
Both expected toplevel narinfo objects and the repaired source narinfo still
returned HTTP 404 from the signed vpsAdminOS cache. The source bytes remain
protected by the local GC root. Give the active exact rows their initial
opportunity and hold a duplicate local cold build. Recheck their job steps and
the cache before selecting the exact two-target fallback.

Both exact target rows then passed. External job `152159573809` ran on
`gh-runner1` from 00:50:47 to 01:29:46 UTC. Builtin job `152159573831` ran on
`gh-runner2` from 00:51:46 to 01:55:40 UTC. Every checkout, build, cache copy
and profile step passed at OS head
`78f9de38f373ee729a2f54e35d753974e79d98f1`. The logged outputs and profiles
are exact.

| Mode | CI derivation and `BUILD_OUT` | Profile | Signed cache identity |
| --- | --- | --- | --- |
| Builtin | `hfwjlmyx...drv` and `9ays4s9a...-vpsadminos-system-vpsadminos-26.11.git.78f9de3` | `2026-12-14-vpsadminos-kernel-update-kernel-6.12.122-r1-builtin-zfs` | NarHash `sha256-92a/j48hEE00h6hjzIdeLvzF87+POiqnLWOpyRYf0hs=`, 803 paths, closure size 3,365,410,008 bytes |
| External | `rqhv9y0g...drv` and `zxn6s0ya...-vpsadminos-system-vpsadminos-26.11.git.78f9de3` | `2026-12-14-vpsadminos-kernel-update-kernel-6.12.122-r1-external-zfs` | NarHash `sha256-mVmvKcevf1HtkXaLCsZ+W4LlVapdu38iHHaYz1IT2OA=`, 799 paths, closure size 2,860,924,856 bytes |

The union contains 814 distinct paths. Recursive remote verification requires
one trusted signature and passed for every path. The repaired flat source is
also signed, with NarHash
`sha256-Hzdkulkvcw32XF48S0v9JEeFj2qfKgfW/htIXi8P3Ts=` and exact
`f2vakh8g...drv`. This is sufficient signed availability for the native batch.
A fresh local dry run still proposed 25 derivations and a 1.1 GiB unpacked
transfer, so do not use `nix build` for ordinary rooting.

The substitution-only wrapper is
`artifacts/package-v-lockd-repair/substitute-closures.sh`. Its first
lead-owned invocation used SHA-256
`e6f40fb6e3d1c3d0fe9ec5a32073275dd98953a38ae735eca4ab815f315e0102`.
It copied both exact closures from `https://cache.vpsadminos.org`; preserved
`copy.exit` is zero and the 803-path builtin and 799-path external remote
closure receipts are intact. The invocation then exited 1 because legacy
`nix-store --check-validity` does not accept `--recursive` on this host. It
did not create either GC root or any ABI receipt.

The second lead-owned invocation used corrected wrapper SHA-256
`79a5e04d28f0d28a415726778b0156eae0784e8df504418a6532da3e7d2fbffa`.
It recognized the preserved successful copy, did not recopy or build, and
validated all 814 distinct local requisites. It then exited 2 before roots
or ABI because local `nix store verify --recursive --sigs-needed 1` reported
267 pre-existing shared store paths as untrusted. That local database trust
metadata is not a cache-content mismatch: recursive verification against
the remote cache passes for the complete 814-path union.

The resume wrapper is now SHA-256
`7238066caaa4587062056eb90553a3514a40f4913aed4f5ec470e67db99ecf19`.
It preserves both failed-attempt receipts and skips `nix copy`. Its exact
host-side preflight passed: both remote receipts agree on every overlapping
NAR hash, size and reference list; all 814 local paths have the same NAR
hash, size and references as the signed remote union; and recursive remote
signature verification with one required signature passes.

The subsequent authorized resume completed without another copy or any
build. `remote-signature-verify.log` has one successful check for each of the
814 cache paths. `local-closure.json` equals the signed remote union on path,
NAR hash, NAR size and complete reference list. The exact roots are:

| Mode | GC root | Exact output |
| --- | --- | --- |
| Builtin | `gcroots/package-v-lockd-repair/signed-builtin` | `9ays4s9albd51rlaj5ggm5mms96rswzb-vpsadminos-system-vpsadminos-26.11.git.78f9de3` |
| External | `gcroots/package-v-lockd-repair/signed-external` | `zxn6s0ya7j51d8k502ncg48xh6m34f76-vpsadminos-system-vpsadminos-26.11.git.78f9de3` |

Both modes retain the exact repaired source archive `sbl9495...94dbb72.tar.gz`,
locked nixpkgs source `1dmnil...`, GCC wrapper `1pin5p...` and binutils wrapper
`7npg49...`. The builtin output uses kernel `6j5b13...`, dev `nkqj5p...`,
config-dev `nsfg6c...`, module tree `yc1hmh...`, initrd `j7l7g...`,
`CONFIG_ZFS=y`, a builtin ZFS entry and no loadable `zfs.ko`. The external
output uses kernel `pcnmdli...`, dev/config-dev `nsfg6c...`, module tree
`izk54f...` and initrd `6ny5xj...`. Provider `iy8694...` supplies its ZFS and
SPL modules with vermagic `6.12.122 SMP preempt mod_unload modversions`.
The CRC receipt checks 327 ZFS kernel imports, 98 ZFS-to-SPL imports and 189
SPL kernel imports, with zero mismatches and zero unknowns. Mode identities,
retained inputs, module versions, provider hashes and CRC summaries are under
`artifacts/package-v-lockd-repair/abi/`. The failed
`local-signature-verify.log` remains separate evidence from attempt two.

The successful no-copy resume used this argv; do not invoke it again after
the completed receipts and roots:

```bash
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/substitute-closures.sh \
  /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/accepted-inputs.json
```

If both exact rows fail on transport or become materially delayed before
effective compilation, the prepared fallback is
`artifacts/package-v-lockd-repair/build-closures.sh`, SHA-256
`52ebf646f60b4217d6d533c6ed2a3755969f625abc3d73366e570d23cb24e12a`.
It revalidates the clean clone and all four exact target derivation/output
identities, requires the rooted source, performs a dry run, and then builds
both locked installables in one daemon request with two jobs and 12 cores each.
Both outputs receive attempt-owned roots at `closure-toplevel{,-1}`. It records
the complete build log, exit, exact output-set comparison, roots and closure
sizes under `artifacts/package-v-lockd-repair/closure-build/`. That directory
and both roots must be absent, so the wrapper cannot silently reuse an earlier
attempt. Use `/tmp/vpr.Sy3sPU/os` as cwd and the exact argv below only after a
fresh job/cache/local-daemon check and lead release.

A read-only dry run against the accepted clone and fresh cache TTL listed 47
derivations to build and 13 small paths to fetch. The plan includes both exact
6.12.122 kernel derivations, builtin and external ZFS providers, module trees,
initrds and the two expected toplevel derivations. It did not launch a build.

```bash
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/build-closures.sh \
  /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/accepted-inputs.json
```

```bash
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/run-vm-batch.sh \
  /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/accepted-inputs.json all
```

Run the new-head closure batch only after fresh exact job/cache checks. Use
`nix build --dry-run --no-write-lock-file --option allow-import-from-derivation false --option narinfo-cache-negative-ttl 0`
on both exact `ci-toplevel-kernel-6_12_122-r1` installables from the detached
reviewed clone. Prefer `--max-jobs 0` with attempt-owned links for available
signed paths. Use two 12-core slots and `--out-link "$roots/toplevel"` only for
the local compile fallback with suitable capacity. Record both actual link
paths, matched drv/path pairs, and the fresh exact cache and ABI results in
this record. Root the fixed-output archive before any authorized local
build. Fingerprint both repaired closure payloads before guest tests so a
later signed comparison keeps its own exact provenance.

### Livepatch discovery passed

Repaired-head run `49432037123` attempt 1 and discovery job `152159359449`
passed at exact OS head `78f9de38f373ee729a2f54e35d753974e79d98f1`. Artifact
`16828443787` records push range
`e45fff3c7085e992a370f3afac89a5315f411485..78f9de38f373ee729a2f54e35d753974e79d98f1`
and the one changed path `os/packages/linux/catalog/6.12.122.nix`, digest
`bd9db2b2e125c1471c8c8d9a2a0299026b205c9fdd64116157dcab93e509f74a`.
Both selected and affected plans bind the repaired source revision and report
zero selected sets, zero planned rows and empty matrices. Their raw extracted
files and individual SHA-256 receipts are under
`artifacts/package-v-lockd-repair/livepatch-49432037123-1/`.
[GitHub artifact](https://github.com/vpsfreecz/vpsadminos/actions/runs/49432037123/artifacts/16828443787)

The first-candidate record follows for provenance.

Run `49362826952` attempt 1 and discovery job `151914336925` passed. Artifact
`16801885931` (`livepatch-plan-49362826952-1`) matched GitHub's ZIP SHA-256
`0b6012008ec91e99774132ebb46db23d8666986b517791c56b73e7afca5228e0`.
Its `range.json` recorded the push range
`4150aa5a9d529d190cbd6780fd080666b4f35110..e45fff3c7085e992a370f3afac89a5315f411485`
and source revision `e45fff3c7085e992a370f3afac89a5315f411485`. The two entries in
`changed-paths.nul` match that Git range byte for byte. They are
`os/packages/linux/available-kernels.nix` and
`os/packages/linux/catalog/6.12.122.nix`. The changed-path digest is
`7e69cbcec541176ce6b6c67c6dddb7f013c99d5bda5c9359432a44be5e99d509`.
`plan.json` and `affected-plan.json` both record zero selected sets at the
reviewed head. All three selected/affected matrices are empty. The full
unfiltered plan lists three sets. The verified archive and extracted evidence
are under `artifacts/package-v-e45fff3-local1/`.
[GitHub artifact](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826952/artifacts/16801885931)

### Ordinary CI attempt 1 failed fetching the Linux archive

Exact OS head `e45fff3c7085e992a370f3afac89a5315f411485`, run `49362826700`
attempt 1, job `151914336940` on `gh-runner3.int.vpsadminos.org`. Step 12,
`Build toplevel closure` (`make OUTPUT=ci-toplevel toplevel`), exited 2.
The seven preceding product checks passed, including ZFS package parity.
Cache copy, profile generation and VM job `151962759511` were skipped.
GitHub lists zero artifacts. The full job log is retained at
`artifacts/package-v-e45fff3-local1/job-151914336940.log`.
[GitHub job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826700/job/151914336940)

Log lines 328–364 identify the fixed-output archive derivation
`/nix/store/hjr63919m7bkrdk2laxi13a75gvyarch-36e5266936bce294612791d92b1b0c56ea85a8fe.tar.gz.drv`.
The canonical GitHub archive request returned HTTP 429 on all four attempts.
The fetcher reported `cannot download ... from any mirror`. The dependent
`ci-toplevel` derivation `sssjspp8ivl07qf9mbb2slmd0m1nd95f-…` then failed.
The runner log identifies the requested URL and the rate-limit response. It
does not identify which hop returned 429. This attempt never reached candidate
kernel compilation or a VM. There was no archive hash mismatch.

Exact staging `4150aa5a9d529d190cbd6780fd080666b4f35110` uses the same CI
job, kernel recipe and GitHub `fetchurl` route with its 6.12.121 source
`06c6191d104083b0d667f12bc3b7e9df20f2c397`. The candidate selects a new source
archive and flat hash through the existing route. Neither exact-baseline run
had finished its toplevel step at inspection. The staging run `49343406268`
was queued and the other push of the same head, `49340269023`, was in an
earlier check. A previous 6.12.121 staging push at a different head
(`606b161262f37582f61c52b2ba318cd79f4a90d4`) passed the same step. The failure
is specific to delivery of the candidate's new input on this runner. A pass
for the already published predecessor would exercise a different archive.
[Earlier staging job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49031889596/job/150817572089)

On aitherdev the failed job's expected fixed output
`/nix/store/k8drcr3rk1r7kwk1w1cmhlfj2id3wi50-36e5266936bce294612791d92b1b0c56ea85a8fe.tar.gz`
is valid and rooted. A fresh byte hash matches the reviewed
`sha256-e2kzGFV4guG7/1viL+xgmh6dpydgO0MnzAdlYcZQOeM=`. The public cache
returned 404 for this source path. Keep the existing local build and focused
runner fallback. A successful target matrix job publishes the same source
in its build-input closure. If target jobs also hit 429 and signed CI delivery
is still needed, use the normal authorized cache/runner path to make the exact
verified fixed-output archive available first, then retry only the affected jobs
with the same pin. Preserve and compare all attempts. No rerun or cache write
was performed in this diagnosis.

## CI from the reviewed feature push

Use only `event=push`, branch `2026-12-14-vpsadminos-kernel-update`, and the
full reviewed `head_sha` in `vpsfreecz/vpsadminos`. Use the numeric workflow
IDs below. Record the run ID, attempt and each selected job ID and conclusion.
The lead registers each exact run/attempt through `monitor_operation` and
verifies `executionOwner: runtime-ci` and durable registration. For job-level
evidence, list jobs by attempt so a retry cannot mask the earlier result.

```bash
repo=vpsfreecz/vpsadminos
branch=2026-12-14-vpsadminos-kernel-update
gh api --paginate "repos/$repo/actions/workflows/$workflow/runs?event=push&branch=$branch&head_sha=$head&per_page=100" \
  --jq '.workflow_runs[] | [.id,.run_attempt,.head_sha,.status,.conclusion,.html_url] | @tsv'
gh api --paginate "repos/$repo/actions/runs/$run/attempts/$attempt/jobs?per_page=100" \
  --jq '.jobs[] | [.id,.name,.status,.conclusion,.html_url] | @tsv'
gh api --allow-escape-sequences "repos/$repo/actions/jobs/$job/logs" \
  > "$evidence_dir/job-$job.log"
```

The jobs log endpoint returned the completed detection job while its run was
still active. Read the log into an evidence file. `gh run view --log` can
refuse all logs until the whole run ends. Job IDs come from the exact attempt.

| Workflow | Jobs and evidence |
| --- | --- |
| `166670010` Build all kernel versions | `Detect available kernel versions`, then exactly `Kernel 6.12.122 r1 (builtin-zfs)` and `Kernel 6.12.122 r1 (external-zfs)`. Require both target jobs successful including copy and profile generation. Read each `BUILD_OUT: /nix/store/...` from the job log and corroborate the checked-out SHA. The profiles are `${branch}-kernel-6.12.122-r1-builtin-zfs` and `${branch}-kernel-6.12.122-r1-external-zfs`. Delivery is through the signed Nix cache and profiles. [Workflow](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/.github/workflows/kernels.yml) |
| `162100852` CI | `Build OS and populate binary cache`, then `Run test suite` for ordinary `ci`. Confirm the `Source`, `Tree` and stable selector in `Run tests`. Accept completed focused successes by exact test/script and example in the job log. A successful ordinary push has no full VM-log upload. On failure or cancellation, select `os-test-logs-${run}-${attempt}-native` from this run's artifacts when present. It contains `test.log`, per-test `test-result.txt` and runner, console and shell logs when generated. An in-progress job's logs API returned HTTP 404 in a metadata probe. Use the native fallback if focused records are unavailable and only the broad CI tail would otherwise remain. [Workflow](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/.github/workflows/ci.yml) |
| `418457006` Livepatch qualification | `qualify / Discover livepatch qualification`. Inspect `livepatch-plan-${run}-${attempt}` and its `range.json`, `plan.json` and `affected-plan.json`. Expect the reviewed head and zero affected sets for the selector and new catalog entry. Investigate any different result against the actual push range. [Workflow](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/.github/workflows/livepatch.yml) |

Use `gh api --paginate "repos/$repo/actions/runs/$run/artifacts?per_page=100"`
for artifact names, IDs and expiry and `gh run download "$run" -R "$repo"
-n "$artifact" -D "$evidence_dir"` for the exact artifact. Preserve relevant
failure logs and explain the first failure before accepting a retry. Record
retained rows, broad CI and livepatch status separately if they are still active.

## Signed target closures

### External matrix publication passed, with three NAR differences

External job `151914596483` in run `49362826894` attempt 1 checked out
`e45fff3c7085e992a370f3afac89a5315f411485`. The build, cache copy, and profile
`2026-12-14-vpsadminos-kernel-update-kernel-6.12.122-r1-external-zfs` all passed.
The logged `BUILD_OUT` was the expected
`/nix/store/j5s88mvrmkh84c3v1ll0rf6qskx7m5hz-vpsadminos-system-vpsadminos-26.11.git.e45fff3`.
The published Deriver is `02347j20xvqp72dq7ax52w7ppi216brs-…drv`. Nix validated
the cache signature. The signed toplevel NarHash matches the local build.
[GitHub job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826894/job/151914596483)

The signed cache exposes all 799 paths in the local recursive closure.
References match on every path, and 796 paths match on NAR hash and size,
including the ZFS/SPL provider, assembled module tree and generated config.
The plain boot kernel, its dev output and the external initrd have different
NAR hashes at identical store paths. Raw job, narinfo, closure JSON and the
comparison are retained under `artifacts/package-v-e45fff3-local1/`.

Verified the three published NARs against their signed NarHashes before
unpacking them into disposable scratch. The kernel recipe enables automated
module signing. Local and CI builds embed different X.509 certificates with
subject `Build time autogenerated kernel key`. The kernel dev `vmlinux` files
differ only in the 1,328-byte `system_certificate_list`. The ELF images
extracted from `bzImage` match byte for byte with that certificate region
zeroed for comparison. The other 4,899 file differences in the kernel output
are in-tree module signature records. Every unsigned module payload matches.
A representative module from each build verifies with the certificate
embedded in that build's kernel.

Both initrds have the same 584 CPIO members. The 69 changed members are
compressed kernel modules with equivalent unsigned payloads. Member metadata
also matches apart from the size of those compressed modules. The external
ZFS/SPL provider is byte-identical. This explains the full external closure
comparison. Retain the native test results as evidence for the locally built
kernel and matching module set, with the per-build signatures recorded as a
delivery difference.

### Builtin matrix publication passed and both signed closures are ready

Matrix run `49362826894` attempt 1 finished successfully. Builtin job
`151914596742` checked out `e45fff3c7085e992a370f3afac89a5315f411485`, built the
expected `BUILD_OUT`, copied its closure and inputs to the cache, and added
profile `2026-12-14-vpsadminos-kernel-update-kernel-6.12.122-r1-builtin-zfs`.
The logged output was
`/nix/store/nssn6h9jfrxpi5rdjy34g7jkc4szwcrw-vpsadminos-system-vpsadminos-26.11.git.e45fff3`.
The published Deriver is `paljavs1vr9mmg6x9jhicsg4h7x534az-…drv`. The signed
toplevel NarHash equals the local `sha256-MVcPOmn9PbjC7pTlS6srDAZSxiIK4kdQT0Lrmqri6rY=`.
Nix recursively verified cache signatures on all 814 distinct paths across
both targets. The successful job and full recursive receipts are preserved
under `artifacts/package-v-e45fff3-local1/`.
[GitHub job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826894/job/151914596742)

All 803 builtin closure paths and references agree with the rooted local
build. Six NARs differ. The plain kernel and dev path have the same local
and published hash pairs already inspected for the external closure. The
other four published NARs were verified against their signed NarHashes before
inspection. Their path types and NAR executable bits match the local outputs.

| Builtin-only differing output | Comparison result |
| --- | --- |
| Integrated kernel dev | `vmlinux` differs only in the 1,328-byte autogenerated certificate list. All other dev files match, including `.config` and `Module.symvers`. |
| Integrated boot kernel | The ELF payloads extracted from `bzImage` match with the certificate list zeroed for comparison. All 4,899 differing in-tree modules have identical unsigned payloads. A representative module signature from each build verifies with its own compiled-in certificate. |
| Initrd | All 584 CPIO member paths agree. All 69 differing members are compressed modules with identical unsigned payloads. Member metadata matches apart from compressed module sizes. |
| Builtin ZFS configure output | Eight files differ, all generated Makefiles, configure logs or `config.status`. The changes are 64 versus 48 detected CPUs/test jobs, the recorded build-host kernel banner, and ordering of identical parallel probe-log lines. `zfs_config.h` is byte-identical. |

The signed closures have executable payloads equivalent to the local builds
under these comparisons. Preserve the boot result with the actual locally
booted payload and its own module signatures. The independent native VM
operation still supplies the focused runtime evidence.

Run from the clean reviewed checkout without `VPSADMINOS_CONFIG`, `NIX_PATH`,
input overrides, stage overrides or `os/configs/local.nix`. Match exact output
derivations and paths to the two matrix jobs. Use Package O's result from
`tools/test-ci-kernel-inputs.nix` for the per-mode roles. Preserve the plan,
roles, and the cache's NarHash, Deriver and signature along with each job URL.

```bash
cache=https://cache.vpsadminos.org
for attr in ci-toplevel-kernel-6_12_122-r1{,-external-zfs}; do
  drv=$(nix eval --no-write-lock-file --raw ".#$attr.drvPath")
  out=$(nix eval --no-write-lock-file --raw ".#$attr.outPath")
  printf '%s\t%s\t%s\n' "$attr" "$drv" "$out"
  # Match $out against the logged BUILD_OUT before using the cache.
  cache_name=${out##*/}
  curl -fsS "$cache/${cache_name%%-*}.narinfo"
  nix store verify --store "$cache" --no-contents --sigs-needed 1 "$out"
  nix path-info --store "$cache" --recursive --json "$out" > "$evidence_dir/$attr-closure.json"
  nix build --dry-run --no-write-lock-file --option narinfo-cache-negative-ttl 0 ".#$attr"
  nix build --max-jobs 0 --no-write-lock-file --out-link "$root_dir/$attr" ".#$attr"
  nix-store --query --roots "$out"
done
```

After the target rows finish, compare each logged `BUILD_OUT` and profile
publication to the corresponding signed store path and Deriver. Compare
`narHash` for the two toplevels and the retained build-input and boot payload
paths in `local-key-payloads-path-info.json` against the matching published
closure entries. Use `nix path-info --json --json-format 1 --store "$cache"`
for the same SRI encoding as the local receipt. Record any path or NarHash
divergence before combining local runtime proof with CI delivery proof. The
read-only signature and metadata commands worked on a previously published
6.12.121 closure while testing the evidence path. Both 6.12.122 cache entries
still returned HTTP 404 in the last active-build check.

Compare each root's real path to `$out`. Resolve `kernel-dev`,
`kernel-for-builtins-config-dev` and all `kernel-build-inputs/` links against the
evaluated roles and closure. Record the selected nixpkgs, recipe, source, config,
compiler/binutils and ZFS output. Inspect the selected dev tree's
`lib/modules/6.12.122/build/{.config,Module.symvers}` with the generated config.
Builtin must show `CONFIG_ZFS=y`. External must use the module built against
that mode's `kernel-dev` and matching symbol versions. Compare its `modinfo`
provider path and vermagic to the selected external ZFS output and release.
Use the running system's expected release, `6.12.122`, in the host-side
`modinfo` query. The external ABI check can use the built file directly.

```bash
set -euo pipefail
release=6.12.122
builtin=/nix/store/nssn6h9jfrxpi5rdjy34g7jkc4szwcrw-vpsadminos-system-vpsadminos-26.11.git.e45fff3
external=/nix/store/j5s88mvrmkh84c3v1ll0rf6qskx7m5hz-vpsadminos-system-vpsadminos-26.11.git.e45fff3
provider=/nix/store/azy14ikphsvzyrns9vmmg94nvvbc6rnb-zfs-kernel-2.3-vpsadminos-6.12.122
builtin_dev=$builtin/kernel-dev/lib/modules/$release/build
external_dev=$external/kernel-dev/lib/modules/$release/build
grep -Fx CONFIG_ZFS=y "$builtin_dev/.config"
test "$(grep -cx CONFIG_ZFS=y "$external_dev/.config")" -eq 0
grep -Fx CONFIG_MODVERSIONS=y "$external_dev/.config"
module=$(modinfo -b "$external/kernel-modules" -k "$release" -n zfs)
module=$(readlink -f -- "$module")
case "$module" in "$provider"/*) ;; *) exit 1 ;; esac
vermagic=$(modinfo -F vermagic "$module")
test "${vermagic%% *}" = "$release"
printf '%s\n' "$module" "$vermagic"
modprobe --show-modversions "$module" > "$evidence_dir/external-zfs-modversions.txt"
# ZFS can also import symbols from its own SPL or other peer modules.
# Compare all imports supplied by the kernel's Module.symvers.
awk 'NR == FNR { crc[$2] = tolower($1); next }
     $2 in crc { ++matched; if (tolower($1) != crc[$2]) { print; ++mismatch } }
     END { printf "Kernel symbol CRCs matched for %d imports\n", matched - mismatch
           exit (matched == 0 || mismatch != 0) }' \
  "$external_dev/Module.symvers" "$evidence_dir/external-zfs-modversions.txt"
```

Inspect cache misses against the exact `.drv` and published cache state before
any local compilation. Module assembly and fixed-output source fetches are
separate derivations. Record any authorized local kernel-build exception in
`state.md` and the affected evidence before proceeding.

## Local closure fallback when CI is queued

Before committing capacity, refresh both exact matrix rows, the ordinary CI
build step, signed cache availability and local Nix work for the same `.drv`
paths. Job status is per row. The matrix can remain queued even when the needed
rows have finished. The ordinary `ci-toplevel` can warm the shared builtin
kernel inputs without producing either matrix toplevel. Prefer substitution
for published paths and CI for an actively building target. If both remain
queued behind unrelated work and a fresh dry run shows neither is available,
the lead can release one local build batch for the missing target outputs.
Check again immediately before launch and record the choice. If CI starts
after launch, tell the lead which exact jobs and local builds now overlap.

Use the reviewed checkout and both locked installables in one `nix build` so
the daemon resolves shared dependencies once. The direct entry point avoids
the default developer shell's Bundler install and `.gems` writes. This is
the same flake target as `make OUTPUT=… toplevel` with an attempt-owned output
prefix. Two concurrent `make` invocations would share `os/result/toplevel`.
Use two Nix build slots with 12 cores each as the initial ceiling on aitherdev.
Use one slot or reduce cores for current CPU, RAM or storage pressure. At
planning time the host exposed 64 CPUs, roughly 65 GiB available memory and
241 GiB free on the store filesystem, with other QEMU work active. Recheck
actual host and Nix daemon capacity before release. Budget up to two hours for
the cold pair as a planning estimate. The recent cached 6.12.121 target jobs
built in under 90 seconds once scheduled and do not measure a cold compile.
Update the estimate from the observed plan and progress. Silence alone does
not establish a failure or a timeout.

```bash
set -euo pipefail
head=e45fff3c7085e992a370f3afac89a5315f411485
test "$(git rev-parse HEAD)" = "$head"
test -z "$(git --no-optional-locks status --porcelain --untracked-files=normal)"
test ! -e os/configs/local.nix
unset VPSADMINOS_CONFIG NIX_PATH TEST_RUNNER_SOURCE_INFO
session=/home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update
evidence_dir=$session/artifacts/package-v-e45fff3-local1
root_dir=$session/gcroots/package-v-e45fff3-local1
attrs=(.#ci-toplevel-kernel-6_12_122-r1 .#ci-toplevel-kernel-6_12_122-r1-external-zfs)
nix build --no-write-lock-file --max-jobs 2 --cores 12 \
  --option allow-import-from-derivation false \
  --option narinfo-cache-negative-ttl 0 --out-link "$root_dir/toplevel" \
  --print-build-logs --print-out-paths "${attrs[@]}" \
  2>&1 | tee "$evidence_dir/closures.log"
```

If one output needs the fallback, keep only its installable in `attrs` and
substitute the other under its own root. Enumerate the actual `toplevel*`
links after the build, map their resolved paths to the evaluated modes, and
verify each with `nix-store --query --roots`. Inventory both toplevels and
their retained kernel/dev/config/ZFS closures. Use the same mode, ABI and
guest checks on these outputs. The local receipt records local build or
substitution status and makes VM work possible while CI is queued. Record
CI profile generation and cache signature evidence separately when published.
Escalate a conflict between that pending evidence and the promotion gate.

## Focused guest results

| Exact runner selector | Evidence to retain |
| --- | --- |
| `zfs/boot-modes` | Both `builtin_zfs` and `external_zfs` pass their own boot and payload example. Builtin has `CONFIG_ZFS=y` and no loadable ZFS module. External resolves `modinfo` into the selected package and has ZFS loaded. Both preserve the known payload through snapshot, clone, rollback and send/receive. |
| `kernel/module-autoload` | Stable guests `autoload_enabled` and `autoload_disabled` boot and exercise the paired allow/block probes, wrapper logs, explicit host `modprobe` and runtime toggle. |
| `osctl/nfs-cancellation` | Fixture asserts `uname -r` and the exact catalog Linux source revision before its examples. Require passing NFSv3/v4, private mount teardown, legacy NLM shutdown and forced stop/restart coverage. |
| `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2` | Require the `stable native CPU affinity` example group, including raw `amd64` and `386` probes. Its stable machine asserts the release and booted source revision. The script also runs generic quota/cpuset fixtures on unstable. |

### Repaired exact-head native batch passed

The lead-owned command ran once from the clean detached
`/tmp/vpr.Sy3sPU/os` clone and completed at 2026-12-15 05:08:24+01:00:

```bash
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/run-vm-batch.sh \
  /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/accepted-inputs.json all
```

The launcher SHA-256 is
`7362a8e6536480ff938ef79d66e2d73d3cbdad5bdcae7bef61145abab1604a42`
and the accepted-input receipt SHA-256 is
`489e5ef898cd52b46a8cdcbd4acba8881b3660079223c1088efa35e6519c4332`.
`batch.exit` records `fullNfs=0` and `secondary=0`; control, full-nfs and
related each record `runner.exit=0` and `evidence.exit=0`. The control also
records `identity-matched=true`. No `run-vm-batch`, test-runner or QEMU
process remained after completion.

| Selection | Exact result |
| --- | --- |
| Connected NFSv3 control | 1/1 passed in 140.47 seconds. The supervised waiter acquired 30.69 seconds after holder release began, excluded the first peer while held, relinquished, and allowed that peer to reacquire. |
| Unchanged `osctl/nfs-cancellation` | 66/66 passed in 6,365.21 seconds. The repaired NFSv3 remote-lock cancellation example passed in 46.76 seconds. All four 25-cycle stress cases for NFS 4.2, 4.1, 3 and 4.0 passed. |
| CPU view | 165/165 passed, including all stable native `amd64` and compat `386` short-buffer affinity cases 156–165. |
| Module autoload | 16/16 passed across enabled and disabled stable guests, including paired block/allow probes and the runtime toggle. |
| ZFS boot modes | 2/2 passed. External provenance resolved to `/nix/store/iy869435prsdghlwq7gjzq79mn1j5fyi-zfs-kernel-2.3-vpsadminos-6.12.122`; builtin reported `CONFIG_ZFS=y` with no loadable ZFS module. Both completed their data operations and cleanup. |

There are eight unambiguous guest launches. Every retained machine log has
exactly one `ACTION: qemu-launch`, one `ACTION: qemu_exit`, one
`BOOT_MODE: direct` and one `STATUS: 0`. Seven stable-kernel boot receipts
bind OS `78f9de38f373ee729a2f54e35d753974e79d98f1`, clean revision state,
Linux `94dbb72c4b3a0c0dff5062e710206b688087d0ad` and release `6.12.122`.
Builtin-mode guests launched
`/nix/store/6j5b13lvk07cqgg17jav9hqp250dcz3s-linux-6.12.122/bzImage` with
config `/nix/store/dxwlwcg30nj6xb9ck0i67h1vadxw4jgj-linux-config-6.12.122`;
the external ZFS guest launched
`/nix/store/pcnmdli3x4c58pg6nlga04dfwlh9w3g6-linux-6.12.122/bzImage` with
config `/nix/store/jw18cpayp33m810qsscjir1rjlyddncd-linux-config-6.12.122`.
The auxiliary CPU-view cgv2 guest binds the same OS head to independently
pinned kernel
`/nix/store/nr7jr8kcd14dxvv88scgx6m7ffkxrz5y-linux-6.18.49/bzImage`, source
`a770f5086fc500ca258852aea1cb3e209a342d2b`, release `6.18.49` and config
`/nix/store/ypjdffqvz8fj1lv5da84b7l3flaq44v3-linux-config-6.18.49`. Each
`machine-payloads.json` preserves the evaluated kernel, initrd, toplevel and
squashfs used by that launch.

The diagnostic-only connected control used wrapper source SHA-256
`e14eb8f1baef03c6280fa2f32421193d6e959ec2aae28c2e551eda9f11bb2715`.
The runner logged original fixture script SHA-256 `8c4439b5...` and generated
test-only overlay SHA-256 `d652a193...`. The evidence binds the distinct tmpfs
export at device `0:18`, inode `1436`. The intact trace shows the original
`.22` holder, two `.21` contended LOCK attempts returning `-11` without
`FL_SLEEP`, `.22` UNLOCK, the same supervised `.21` client acquiring on its
poll, a fresh `.22` attempt denied while `.21` held, `.21` UNLOCK, then `.22`
reacquisition and UNLOCK. `/proc/locks` snapshots corroborate the holder
transition and final cleanup. All four per-CPU snapshots report zero overrun,
commit overrun and dropped events. Changing lockd owners/pointers across the
poll is expected; peer, exported inode, whole-file range and request ordering
establish the handoff.

`artifacts/package-v-lockd-repair/all/SHA256SUMS` covers all 93 retained
regular evidence files and verifies cleanly; its own SHA-256 is
`d9c3439132e99bea6181b9f84977ae813661632da981e8c268b344ebdaf79ceb`.
The two signed-closure wrapper failures recorded above remain distinct:
the first stopped only on the unsupported legacy `--recursive` flag after a
successful copy, and the second stopped on local DB trust metadata after
validating all 814 requisites. Neither reached roots or ABI; the later
no-copy resume supplied the accepted roots and receipts.

At 2026-12-15 05:11:58+01:00, ordinary run `49432037012` attempt 1 still had
its broad `Run test suite` job `152199010203` in progress in `Run tests`, with
no artifact yet. Its exact-head `Build OS and populate binary cache` job
`152159359599` had completed successfully, including all preliminary checks,
the toplevel build, cache copy and profile generation. This broad tail is
supplemental under the accepted design now that both exact target builds and
all required focused native coverage have passed; it is not recorded as a
green suite and any later relevant failure still requires diagnosis.

The exact signed roots, Linux source root, `/tmp/vpr.Sy3sPU` scratch clone and
all batch evidence remain retained. No cleanup, ref, CI, source, merge or
integration mutation was performed during result collection.

Record successful test/script exit and required example lines. Tie ZFS and
autoload boot evidence to their evaluated guest outputs as well as the tested
SHA. In retained native logs, use each `<machine>-log.log` `qemu-launch` record
of kernel, system, initrd and squashfs with the console/shell boot. Cross-check
`config.json` while the preparation roots are live. Compare each kernel
path to the selected `kernelOut` and each launched system's
`etc/vpsadminos/security-evidence.json` to the reviewed SHA and Linux source.
The direct-boot config selects the image passed to QEMU. Also retain available
guest `uname -r` and `/run/booted-system/etc/vpsadminos/security-evidence.json`
assertions and ZFS provenance. Treat absent or ambiguous focused proof as a gap.

## One native fallback batch

Once both target closures are rooted from the signed cache or the approved
local build, use this batch for missing focused VM evidence. Drop cases with
sufficient CI evidence from the same head and inputs. A quoted brace glob is
one positional argument matched by
`File.fnmatch?` with `FNM_EXTGLOB`. Multiple positional test names and regex
alternation do not select a batch. Use `#script` for a named script and `#*`
for all scripts of a multi-script parent. Check `ls` against the intended list.

The prepared clone is `/tmp/vp.SrJ9Yd/os`, with state at `/tmp/vp.SrJ9Yd/vm`.
It was fetched over SSH with `git clone --revision=<reviewed-sha> --depth=1`
and verified to have a detached HEAD with no branch or remote-tracking refs.
Recheck HEAD, tree, lock and snapshot cleanliness before launch. The owned
clone keeps the wrapper's `result/test-runner`
root in the disposable checkout. Current runner code already captures
`TEST_RUNNER_SOURCE_INFO` with a private Git index and binds it to the matching
OS snapshot. No `.git-revision` file or blanket config override is needed.
Use the locked flake's runner and test dependencies. Clear any inherited local
source, unstable, stage, proxy-exec or `VPSADMINOS_CONFIG` overrides.
Inspect the native prebuild log for an unexpected kernel compile. The stable
outputs should already be available and the affinity script's auxiliary
unstable kernel should substitute at its existing pin.

```bash
set -euo pipefail
scratch=/tmp/vp.SrJ9Yd
evidence_dir=/home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-e45fff3-local1
test "$(git rev-parse HEAD)" = e45fff3c7085e992a370f3afac89a5315f411485
test "$(git rev-parse 'HEAD^{tree}')" = ccec7f3120a4bc5b3b5c3db20a82de4f56650742
test "$(git rev-parse HEAD:flake.lock)" = 259a3b8caed4aa78eea904d1df3c920fc0694869
test -z "$(git --no-optional-locks status --porcelain --untracked-files=all --ignored)"
unset VPSADMINOS_CONFIG NIX_PATH TEST_RUNNER_SOURCE_INFO VPSADMINOS_LOCAL_KERNEL_STAGE \
  VPSADMINOS_LOCAL_ZFS_STAGE VPSADMINOS_ENABLE_SCHED_PROXY_EXEC_TEST
export NIX_CONFIG="${NIX_CONFIG:+$NIX_CONFIG$'\n'}max-jobs = 2"$'\n''cores = 12'
selectors=(zfs/boot-modes kernel/module-autoload osctl/nfs-cancellation
  'kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2')
pattern=$(IFS=,; printf '{%s}' "${selectors[*]}")
./test-runner.sh ls --test-config tests/test-configs/ci.nix -t ci -- "$pattern" \
  | tee "$evidence_dir/selection.log"
diff -u <(printf '%s\n' "${selectors[@]}" | LC_ALL=C sort) \
  <(LC_ALL=C sort "$evidence_dir/selection.log")
./test-runner.sh test --test-config tests/test-configs/ci.nix -t ci \
  --prebuild --fresh --jobs 1 --state-dir "$scratch/vm" -- "$pattern" \
  2>&1 | tee "$evidence_dir/test.log"
```

Use `/tmp/vp.SrJ9Yd/os` as the monitor's canonical cwd. With a single gap,
pass its exact selector directly. Use `--jobs 1` for the aitherdev
fallback while keeping the ordinary CI test configuration, prebuild, clean
disks, guest topologies and assertions. A prior ordinary CI run had about
85 minutes of NFS runtime and 14 minutes for the affinity script. Recheck
`/dev/kvm` access, x86_64 hardware acceleration, headroom in memory and
`/dev/shm`, and free space in `/tmp` and the store before launch. The preparation
host `aitherdev` exposed read/write `/dev/kvm`, `svm`, 48 GiB free `/dev/shm`
and the configured signed vpsAdminOS substituter. Module autoload also needs
normal guest networking and the fixture's container image repository.

Use one fresh verification utility under the monitor skill for a released
local batch. Supply exact command, canonical cwd, SHA and input identity and
expected logs. Use the validated current package's verification watcher and
keep the parent active for native-only observation. Prepare `$evidence_dir`
under this session's ignored raw evidence directory and `$root_dir` under
`gcroots/<attempt>` with unique absent link paths. The runner roots source,
prebuilt configurations and their closures through execution and teardown.
Capture required machine identities while the prebuild roots are live. If an
output is needed after that, register its own root with
`nix-store --realise --add-root "$owned_root" "$output"` and verify the link and
root registration before relying on it. Inventory owned store/root/state paths
and machine. Remove disposable data only after evidence capture and confirmed
VM/process teardown, when further diagnosis or reuse no longer needs it.
