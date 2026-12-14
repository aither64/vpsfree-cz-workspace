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

### Livepatch discovery passed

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
