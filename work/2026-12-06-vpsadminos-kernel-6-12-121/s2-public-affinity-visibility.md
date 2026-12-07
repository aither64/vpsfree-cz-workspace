# S2 public affinity visibility check

Completed 2026-12-06T22:15:44+00:00. Owner: implementer0. Bounded read-only verification of the user's
source-visibility observation; no implementation, build, CI action or publication.

The fix is present on dated Linux branch
`2026-12-06-vpsadminos-kernel-6-12-121`, freshly advertised by canonical SSH
origin at `06c6191d104083b0d667f12bc3b7e9df20f2c397`.
It is folded into the existing CPU-view owner rather than a separately titled
affinity commit:

[Limit visible CPUs for containers v37](https://github.com/vpsfreecz/linux/commit/1fd0f7d15175720bd6f82d917f31579d8c9026f6).

The new userspace helper holds the length-aware correction. The old in-kernel
helper remains unchanged, so inspecting only its body will not show the new
userspace length handling.

| Public source | Location and observation |
| --- | --- |
| [New helper](https://github.com/vpsfreecz/linux/blob/06c6191d104083b0d667f12bc3b7e9df20f2c397/kernel/sched/syscalls.c#L1374-L1406) | `sched_getaffinity_user`: host-sized delegation, genuine short-width guard, one target/LSM lookup and fake snapshot, actual high-bit fit check. |
| [Native wrapper](https://github.com/vpsfreecz/linux/blob/06c6191d104083b0d667f12bc3b7e9df20f2c397/kernel/sched/syscalls.c#L1417-L1437) | Calls the new helper at line 1429; retains zero/alignment, zero allocation and native copy. |
| [Compat wrapper](https://github.com/vpsfreecz/linux/blob/06c6191d104083b0d667f12bc3b7e9df20f2c397/kernel/compat.c#L144-L166) | Calls the same helper at line 156; retains compat alignment and bitmap conversion. |
| [Header declaration](https://github.com/vpsfreecz/linux/blob/06c6191d104083b0d667f12bc3b7e9df20f2c397/include/linux/sched.h#L2206) | Normal shared declaration of the new helper. |

## Fresh public evidence

- `GIT_NO_LAZY_FETCH=1 git ls-remote origin` for the exact dated ref returns
  `06c6191d104083b0d667f12bc3b7e9df20f2c397`. The final
  `refs/heads/vpsadminos-6.12.121` remains unadvertised/unpublished as intended.
- `merge-base --is-ancestor 1fd0f7d15175720bd6f82d917f31579d8c9026f6
  06c6191d104083b0d667f12bc3b7e9df20f2c397`: exit 0.
- Unauthenticated public commit `.patch` endpoint returned HTTP 200 and contains
  the exact v37 title, helper, both wrappers and header/high-bit changes.
- Unauthenticated raw GitHub reads at both the dated branch and final SHA returned
  HTTP 200 for all three files. Branch and exact-SHA bytes match independently
  for every file. SHA256 digests:

```text
kernel/sched/syscalls.c bd1a2e4585bb9b24244138d895d46277cc2bb5fb8ceca3ef1a5c9316aae318ad
kernel/compat.c 8a9edc3a41c60555e47b4973a416a99dfe0be1d420a7204c4e6ff1470610d0f3
include/linux/sched.h 0532f99ea090ae8e78641a7e4f49b96af63e8c93a22c9d15f9a15423f548e5b9
```

Fresh canonical OS dated ref was
`4e567c05bc74b9d84970605760ae2492cf73dafc`. Its public source returned HTTP 200:

- [Catalog revision/hash](https://github.com/vpsfreecz/vpsadminos/blob/4e567c05bc74b9d84970605760ae2492cf73dafc/os/packages/linux/catalog/6.12.121.nix#L4-L5)
  pins this exact Linux head and archive-byte SRI
  `sha256-rBATvrQYoj7zXp6rf9Sdtjl+s9wIugVYNqCzpCX20yQ=`.
- [Stable selector](https://github.com/vpsfreecz/vpsadminos/blob/4e567c05bc74b9d84970605760ae2492cf73dafc/os/packages/linux/available-kernels.nix#L19)
  selects 6.12.121; unstable remains 6.18.49.

No discrepancy found. No full accepted source analysis or checks were repeated.
Raw public response bytes remain under the existing S1 diagnostic directory's
`s2-public/`. All reads completed; no operation remains active.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-06-vpsadminos-kernel-6-12-121/).
