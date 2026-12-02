# D1 CORE implementation evidence

## Scope and status

D1 owns exactly the 13 approved BASE-33 core fixes: CVE-2026-98978,
98985, 98989, 98996, 99130, 99218, 99220, 99225, 99228, 99229, 99231,
99244 and 99254. It does not include CVE-2026-99227, CVE-2026-99255 or
another source correction. The 99231 target adaptation is the only
non-canonical stable replay. The 99130 fix precedes 99254 and the latter
descriptor declares that prerequisite so the final producer can retain their
combined `io_uring_cancel_generic()` semantics.

The vpsAdminOS application files are committed as one logical change at
`fdae607f72c1803ae565116ad8c753948174d91e`, with exact parent
`8373ad23abe7721f8a20bf958136c352625d87e7`. The commit contains exactly the
65 D1 paths and follows the accepted BPF, storage and network-domain commits;
it does not include the three contemporaneous D7 tracked edits, which remain
unstaged. The branch started from owned-docs ancestor
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`.

Partial vpsAdminOS publication is intentionally held for coherent D5
assembly. The local feature head is `fdae607f...`; the remote feature branch
therefore truthfully remains at `f44b7c0...` rather than claiming equality.

No shared batch catalog, series, qualification registry or target page is in
D1. No native source pin, advisory repository, runtime behavior, migration,
deployment or lifecycle state changes.

## Linux source authority

- Exact target/base: `1dfea587406b7dd79973831d1677fb2418e5e9aa`.
- Registered worktree:
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/linux-core`.
- Development branch and published feature ref:
  `2026-11-18-livepatch-backport-process-core`.
- Exact local and remote head:
  `2904ad84b510af32ee889812560861507059ce2c`.
- Canonical remote: `git@github.com:vpsfreecz/linux.git`.
- The worktree is registered with the session and Git, clean, and retained.
  No scratch Linux checkout remains. Ordered payload testing used only an
  ephemeral alternate Git index and did not mutate the worktree.

The source branch has the following 13 commits in final order:

| Order | CVE | Selected stable source | D1 source commit | First 6.12 release |
| ---: | --- | --- | --- | --- |
| 1 | CVE-2026-98985 | `3c2441e21c3df867e4131e0ff784ecdb3a7a55f8` | `a0f0171bd987451900ac8604274d9fb8574d0c88` | 6.12.114 |
| 2 | CVE-2026-99130 | `8a241d7ca23be2695a1fbe587ee12eae061c31af` | `8acb31be286d2db033f2bf9f39e36e6d1f07078a` | 6.12.115 |
| 3 | CVE-2026-99231 | `bf01da1a9cca4a54e5c30b8344e52c26afb87be7` | `43dbddcc2b98635014f3af37ad712d38991b92dd` | 6.12.115 |
| 4 | CVE-2026-99229 | `a6cfc85c6bf9498aaf1978b503f9663635a1aa22` | `4d0a3f432b1e01def12566e89ef9fc7906eed212` | 6.12.115 |
| 5 | CVE-2026-99228 | `62996803c1b5f18176de255db4c843021f2d19c8` | `efde4a9e7d61256dd0751a6f36278ddcc3202b1b` | 6.12.115 |
| 6 | CVE-2026-99254 | `61c761fc21e00e45c33c2bb596be442d92fb8792` | `b55a110569d47d2421ca501725af0a28ed4671fc` | 6.12.115 |
| 7 | CVE-2026-99225 | `984a178d54515779a1bee100b92a6cee8777c830` | `69c51ee9a6ecdec38afe4349bc8f66c9285d8df4` | 6.12.115 |
| 8 | CVE-2026-99220 | `2a40bdd4409567de4c2a141ac66439dc238af752` | `feb7eae03fe913e43b9d05067bc099d8b4eb5f27` | 6.12.115 |
| 9 | CVE-2026-99218 | `0fce73efee40c65ce26641c5d93942462f9e8307` | `d0d461314a54aad3546bf3765bf96cd7d2054ddc` | 6.12.115 |
| 10 | CVE-2026-99244 | `30b274508c743f243c82904954c4e416d7143d4c` | `a05d338e467ad4903e431457a319547e8ca71629` | 6.12.115 |
| 11 | CVE-2026-98996 | `97c9ca40b67eafbe61a253e28cd51dddb7c6bec4` | `e7384cfeb31c5f38f07056fed12ff78f5fb073a9` | 6.12.117 |
| 12 | CVE-2026-98989 | `b82f3c1131456537a514595c3991b62652507c9d` | `978aa8b3b933ff5776ce848528af028b0e3a6ca6` | 6.12.117 |
| 13 | CVE-2026-98978 | `6c8013ea84fcc51cf26aa870b61b5388c7196ed5` | `2904ad84b510af32ee889812560861507059ce2c` | 6.12.117 |

Twelve replay commits have the same stable patch ID as their selected source.
The 99231 adapted patch ID is
`bf711fa46407d8da4ca179e4e7fd15e327f4cb14`; the unchanged stable patch ID is
`77cdc9e07c92b7a3298604c1d37f10c7e19eeeba`. A direct patch comparison shows
one semantic-context difference: stable uses
`__io_req_task_work_add(req, IOU_F_TWQ_IN_WAKE)`, which does not exist in the
target form, while D1 retains the target's equivalent
`io_req_task_work_add(req)`. The request-reference acquisition and delayed
`->head` clearing are otherwise identical. Commit `43dbdd...` records the
stable and upstream identities and this adaptation rationale.

The published Linux ref is a dated development feature ref only. No final
`vpsadminos-6.12.113-backports` ref or native/version pin was created.

## Canonical payload identities

Each payload is byte-for-byte `git format-patch -1 --stdout` output from the
selected full stable SHA, except 99231, which is byte-for-byte output from the
approved adapted commit `43dbdd...`. The Git blob ID is for those exact bytes.

| Payload | SHA-256 | Git blob | Stable patch ID |
| --- | --- | --- | --- |
| `namespace-check-mounts-before-pivot-parent.patch` | `3ae8e5f8fd6d7e802717218900f81e8827cc69d93334d80303fce9bba633a10b` | `7f77c3971ed64d108ec85f228242fe25993b84c5` | `27316e07d6671f2af6cef974bf80bbbe2e63fb96` |
| `io-uring-cancel-stop-local-work-spin.patch` | `d579ef39effb443726f2faa312e377f83a6816680606c356d631159cc8435cf2` | `aadf5581316d69d08c8b32e91e093c3a722a486c` | `68c4405566dd4bb36eb0c580ec2cb125b56f23e7` |
| `io-uring-waitid-own-request-before-head-clear.patch` | `4a214e2b61e1c50fe9e11361695e6f5414b252378cafc1ff60e08ec1b01df1d3` | `6410e6eaf897a3d0fcf9af208f5850a7cda2490c` | `bf711fa46407d8da4ca179e4e7fd15e327f4cb14` |
| `io-uring-wait-stop-stuck-overflow-spin.patch` | `1d4bfe8b2b46e01b546292e55cb52da661aa3f3fb834f39ea748816b9ae3066d` | `d8ee6dc916638d2a3c5157beb79d0715f75d5111` | `77c93f665cf29c85f12b55c3dc4554dca1c2bb54` |
| `io-wq-preserve-exit-signal.patch` | `420d48ff5f61aee97bb3f54864f2ea231fc2bca7cbe8f4bc742604f63a626188` | `90589e8ccaa06e3e489df576458b0d1048e83ea1` | `aeec0c276dd8de07fcb1067bfdb23712d1310ed3` |
| `io-uring-limit-cancel-task-work.patch` | `b185b94c3f729846f6522b4611d4dd457b88383d281cee199600bbff4954364a` | `a08e673d803f54a59f04dccfff103b819696a5fa` | `ec7f6a30f14d09c71977a3ec55f620d23862e5af` |
| `keys-check-auth-payload-in-process-search.patch` | `a8933146205cb2bf5cf49f327b3f4dda18a9a6d5c8e9b7e4f11712b6c7092af5` | `ee931668ecc36d6c3523c44979c7326691337b2e` | `84bf59c94d5b8cbd1ace8b1bab0f85820bdccf68` |
| `asymmetric-keys-reject-trust-keys-without-ids.patch` | `616cb32b1ff803df5b3f15c129847f442873533fbf1fe332ff178c5faecc7bf6` | `5080f4ea7790ad36d8bb47b1d78b41265baa5c3c` | `eed396293fd9d0bfc88f7f4dcf44c1fe73a8229c` |
| `coredump-hold-rcu-releasing-parked-threads.patch` | `b522e1d4029ec72e7b60efc26ab00729ef06dbf34ef7df4e3950dc4741967f8f` | `51360597e45992e36872eafc9d087acc7999052f` | `4310314bfc4d87b88176a38b8f8e8976494a4434` |
| `pidns-preserve-reaper-signal-progress.patch` | `1fdd54176e8621fc2ebf262a885550285de29979eb3db6aa50aa119ecaa5f8a4` | `ed74dc83d05c707bcb086209a241840aa2de8c2b` | `3e0d7932f452677eb9f22b4d0484f994e204b47a` |
| `fs-preserve-busy-propagated-mounts.patch` | `3bceab684c781a6ef4bb54a8432a10696d1eefbbaa7c0e2e816cd20f28345d42` | `620781ca9cecb9c24b19ff55caa427f51df64d14` | `25be0b3ab9276404d8ad794357c1325f6c817690` |
| `namespace-reject-recursive-bind-loop.patch` | `d8474c3a32348c9c20b856bdb5f752f000be12c26b5ce68c54b37a285d767ada` | `17015064c8db22f95aef2b4963ff747288393005` | `6ad06d1d806219fc64a5694882357660c39685af` |
| `namespace-never-expire-locked-mount.patch` | `0169e8bb0629909d76c66f958468471ae969ccc0260d04a4334a3be6eed8f72b` | `aea5277686ba5162b2f32eaa89e2713dc65d8be9` | `024560b59bfcee3f90d5bf6451861de48d3bab9f` |

The payloads apply in the source order above to an alternate index initialized
from exact target `1dfea587...` with `git apply --cached --verbose
--whitespace=error-all`. Git uses exact context without fuzz or rejects. The
canonical stable patches report expected line-number offsets for 98985 (-2),
99254 (-13 for three hunks), and the two later namespace payloads (-23 after
the earlier namespace change). All other hunks report no offset. The final
resulting tree is `44721a48f01f67cec9fec57329d747359034e391`.

## vpsAdminOS file and qualification inventory

D1 owns 65 files under
`os/livepatches/batches/6.12.113/2/`: 13 fix descriptors, 13 canonical
payloads, 13 fix-scoped oracle manifests, 13 fix-named helper entry points and
13 executable fix-named validator entry points. The exact fix IDs are:

- `mount-expiry-locked-mount`
- `pivot-root-mount-parent-lifetime`
- `recursive-bind-namespace-loop`
- `propagated-mount-busy-unmount`
- `io-uring-cancel-local-work`
- `coredump-parked-task-lifetime`
- `asymmetric-key-missing-id`
- `request-key-auth-payload-lifetime`
- `io-wq-exit-signal`
- `io-cq-overflow-wait-progress`
- `io-waitid-request-ownership`
- `pidns-livepatch-reaper-progress`
- `io-uring-cancel-task-work`

Every descriptor is closed over exactly one approved CVE, payload and oracle.
The 99231 descriptor truthfully names `vpsfreecz/linux` commit `43dbdd...` as
the selected source object while retaining upstream `c254eec...` and stable
`bf01da...`. The 99254 descriptor declares
`io-uring-cancel-local-work` as its only prerequisite and carries the final
`io_tctx_exit_cb`, `io_ring_exit_work` and shared
`io_uring_cancel_generic` function set. Descriptor functions and sympos remain
source-provisional until D5 reconciles them with the exact configured producer
inspection; no D1 result claims emitted closure.

The helpers share one lifecycle implementation through explicit fix profiles,
while each manifest, helper path, validator path and oracle ID stays fix-local.
Each profile expects exactly the captured contiguous set
`[6.12.113.1, 6.12.113.2]`, loads `.1` then `.2`, keeps the ordinary workload
running across `.2` activation, verifies `.2` operation, reverses `.2` to `.1`,
reruns the operation, then removes `.1` and verifies native release. Both
module removals wait for the livepatch and module sysfs state to converge.

The bounded ordinary-operation profiles cover nested/locked mount lifecycle,
pivot-root, recursive bind, mount propagation, key and request-key operations,
multithreaded coredump task parking, pid-namespace teardown, io_uring CQ waits,
io_uring WAITID, forced io-wq work and io_uring cancellation/queue exit. The
io_uring and coredump C helpers compile with `-Wall -Wextra -Werror`; the latter
parks four threads before an expected SIGABRT with core size disabled. These
are ordinary operation-safety checks, not defect or exploit reproduction.

The validators bind the exact plan row, fix/oracle identity, helper and
validator paths, two-member capture identities, platform, runner log,
fix-specific semantic marker, forward/reverse/native releases, positive work
progress and fatal kernel/livepatch noise exclusion.

## Quick-check record

Completed checks:

- exact 13-commit ancestry/count, clean source worktree and
  `git diff --check 1dfea587.....2904ad84...`;
- byte comparison of all 13 payloads against fresh `git format-patch` output;
- SHA-256, Git blob and stable patch-ID inventory above, including 12 stable
  equivalences and the explicit 99231 non-equivalence;
- exact ordered alternate-index application with no fuzz, rejects or
  whitespace errors; line offsets are inventoried above;
- exact descriptor/payload/oracle/helper/validator tuple evaluation for all
  13 fixes, including the 99130 -> 99254 prerequisite/semantic union;
- `nixfmt --check` and Nix parsing for all 39 owned descriptors, oracle
  manifests and helpers;
- `bash -n` and executable-mode checks for all 13 validators;
- Ruby syntax checks for all 13 evaluated oracle scripts;
- bounded Nix builds of the shared io_uring runner, coredump runner and
  generated operation wrapper; the generated wrapper passes `bash -n`;
- local ordinary-runner checks: all five io_uring modes pass (`io-cancel`,
  `io-cancel-task-work`, `io-cq-wait`, `io-waitid`, `io-wq`) and the
  four-thread coredump runner observes SIGABRT as expected;
- positive synthetic two-member plan/capture/semantic fixtures accepted by
  all 13 exact validator entry points; and
- Linux feature push followed by fresh local/remote equality at
  `2904ad84b510af32ee889812560861507059ce2c`.

The canonical-byte and source patch-ID loops touched lazily cloned source
objects and exceeded one minute. They remained visible through the existing
parent PTY and were polled in bounded intervals; no duplicate command or
watcher was started. The declared clean-B4 hook environment supplied by D2 was
used from the actual worktree for `overcommit --run` and the final
`git commit -F` command. RuboCop, Nixfmt and every commit-message hook passed.
The cached boundary was exactly 65 files, `git diff --cached --check` passed,
and the resulting commit is 2,877 insertions with no deletion. An optional
direct ShellCheck invocation was attempted in that environment, but
`shellcheck` is not present there; this is not a claimed passing check.
`bash -n`, rendered-script builds and mandatory repository hooks remain the
applicable shell gates.

## Deferred assembly and campaign evidence

D1 deliberately does not build a kernel/livepatch producer or run a VM
campaign. D5 must reconcile actual compiler-emitted functions, clones, inlines,
sympos, relocations and shared-function closure against these provisional
descriptors; assemble the shared catalog/series/qualification registry and
coverage page; capture the exact `.1` + `.2` set; and run the full AMD and
Intel/KVM forward/reverse/failure campaign. The source breadth or a passing
operation helper alone does not establish qualification, node activation or
delivery of any CVE.

There are no migrations, generated runtime state, repeated update paths or
historical backfill in D1. The only published D1 artifact is the isolated dated
Linux feature ref; vpsAdminOS publication remains held for coherent D5
assembly.
