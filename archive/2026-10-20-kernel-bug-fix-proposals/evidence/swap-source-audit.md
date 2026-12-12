# Swap reporting source evidence

Owner: implementer1. Recorded 2026-10-20. Proposal-only source/arithmetic
investigation; no kernel build, kernel test, implementation, ref mutation,
worktree creation, livepatch or production access.

## Identity and read policy

`dev-session current` printed `2026-10-20-kernel-bug-fix-proposals`.
`DEV_SESSION_SLUG` matched that slug and `DEV_SESSION_WORKSPACE` was
`/home/aither/workspace/ai/vpsfree.cz`, matching the trusted thread binding.
The live roster retained implementer1 at thread
`01a15aed-360c-7832-9466-725fcef3e443`, `gpt-6.1-sol`, xhigh,
workspace_write. The lead's assignment and this session's own `plan.md`
provided the handoff. No original-session record was opened.

Canonical bare repository commands used `GIT_NO_LAZY_FETCH=1`. Exact source
reads below succeeded without a fetch. Linux had no root `AGENTS.md` at
the three downstream pins or its current local HEAD
`fc37ccc43227ab8eef70b50660a081f2615d0ead`. vpsAdminOS `AGENTS.md` was read
at incident `2abbe3cc1c102a4b39022d3f73ef4a432ad4d616` and current local
HEAD `49636f902704ce6019a7a8ae47ec0b3ca6902f68`.

## Exact blob matrix

| Source revision | `fs/proc/meminfo.c` | `kernel/sys.c` | `mm/swapfile.c` |
| --- | --- | --- | --- |
| Original downstream .95 `a2384967b90f24d2470c9eb15f0e66d938df7e08` | `ed2fc4f29e478b3f9527bdb35f674dd61cca65cb` | `ae89757192881fa8d76e851548f1b9eb1eb8afab` | `741cf8701384b08b622088b7a73ed306b83a10e2` |
| Initial downstream .113 `11058eb4fe1cba30653e8e643546c13bc8bcd792` | `ed2fc4f29e478b3f9527bdb35f674dd61cca65cb` | `6cc326c54535ffd9acb40a736327515207f084bb` | `b97d70fb9df5d5888b9cf3d419b6d74fceef84d5` |
| Incident downstream .113 `1dfea587406b7dd79973831d1677fb2418e5e9aa` | `6f6b1a45fd666c00a4d521be41c2c54e0ff113f8` | `9f2bee3003dc1485dcec7c1d5fe4c5c580ec7094` | `dd75472153b50e3bb972d81d36e61957ca785dac` |
| Upstream .95 `296aabce459470a4c1b68ffd0c0c0920e563aaad` | `245171d9164be3d2387cdc7711ae0909d3f5f59a` | `8283e35c9eeb54b39199f58aee7ea5d9f59daaa2` | `883333a87a45f377cc22a49bcd93a8318d5f9b77` |
| Upstream .113 `7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e` | `245171d9164be3d2387cdc7711ae0909d3f5f59a` | `6c870636ea73cd603779692537a145c0a3188864` | `4ea0ebefe92d9768625b51a45708a7f83dd85440` |

`kernel/vpsadminos.c` is blob
`062ad3f5617ddea097566d69b46006ce452aa003` at all three downstream pins.
Upstream bases do not contain that custom file. Incident
`include/linux/page_counter.h` is
`79dbd8bc35a72f072fc6ff954551be279ae05e33`.

## Independently inspected paths

All line numbers below refer to incident Linux `1dfea587` unless stated.

- Full commit diff for `1dfea587`: all three reporting files, including the
  v1 finite branch that its sysinfo changes leave unchecked. Parent
  `7ab40a1fe08da2c7cc2f6b369d10938c6579de81` already contains the raw finite
  subtraction. Path history identifies baseline virtual-view owner
  `34eca213f739506c140858d3046c5ee35f9f05c5` and CSS-lifetime owner
  `def4b8a2613fd958daf882cfd4a9ff7a7e7ac1f0`. Thus do not call the two raw
  expressions newly added by `1dfea587` itself.
- `fs/proc/meminfo.c:55–110`: U read before L, C and M; all v1/v2 branches.
  `:241–243`: one `mem_cgroup_put` at the common exit.
- `kernel/sys.c:2826–3009`: full native/shared implementation and compat
  conversion, host overflow `goto out`, U/L/C/M reads, common put, scaling,
  native and compat user-copy error exits.
- `mm/swapfile.c:2939–3122`: host iterator mutex, host KiB conversion,
  complete fake show/open/release, header-only zero handling and poll setup.
  `:3703–3718`: `si_swapinfo` samples host counters under `swap_lock`.
- `kernel/vpsadminos.c:29–75`: RCU/css acquisition and selected-ancestor
  reference transfer; one returned caller-owned reference or NULL.
- `include/linux/memcontrol.h:191–197`: v1 memsw and v2 swap are a union.
- `include/linux/page_counter.h:44–48,63–66`: sentinel sizes and atomic
  unsigned-long page read. Atomic reads are not a joint snapshot.
- `mm/memcontrol.c:2243–2255`: v1 combined charge before memory charge and
  its failure unwind. `:2430–2438`, `:4691–4707`: memory/combined uncharge.
- `mm/memcontrol-v1.c:2331–2361`: writers serialize and enforce L <= C;
  reporting does not take that writer mutex. `mm/page_counter.c:118–169`
  speculatively charges before checking limits, and `:195–224` changes
  limits with accounting coherence rather than reader snapshot coherence.
- `mm/internal.h:481`: `K(x)` shifts pages by `PAGE_SHIFT-10`.
- Old/initial full reporting regions: finite sysinfo lower and upper bounds;
  virtual Used capped at capacity after proactive adjustment. Old wrappers
  did not fix the pre-existing capacity race or the byte-valued virtual ABI.
- vpsAdminOS incident `os/packages/linux/available-kernels.nix:47–54` pins
  .113 to `1dfea587`; `:80–87` pins .95 to `a2384967` with livepatch enabled.
  The .113 entry does not enable `features.livepatch`.

Relevant docs read: Linux README/admin-guide entry, cgroup-v1 memory swap
extension and usage accuracy sections, cgroup-v2 swap controls, livepatch
consistency/transition sections; vpsAdminOS README, cgroup guide,
patch-series policy, kernel/ZFS development guide and .95 livepatch guide.
The selected scope uses those as reference, without executing their commands.

## Bounded official HTTP check

Read-only requests at 2026-10-20 20:13:11–12 UTC, timeout 20 seconds,
maximum 600,000 bytes per response. No Git fetch/ref update. HTTP 200 for
all four successful requests. Initial git.kernel.org plain/tree requests
through the web tool failed; no content or absence claim relies on them.

| URL | Bytes | Content SHA-256 |
| --- | ---: | --- |
| [kernel.org releases](https://www.kernel.org/releases.json) | 7,576 | `5242d3a2cc1e260080a8e77e0d2ffcff950ca363c7ea276b86f694f90763c2a4` |
| [Torvalds v7.3 meminfo](https://raw.githubusercontent.com/torvalds/linux/v7.3/fs/proc/meminfo.c) | 6,046 | `d6c5807421a69eac21efd737b39d099c711b3132b371dc34986d181746e3deda` |
| [Torvalds v7.3 sysinfo](https://raw.githubusercontent.com/torvalds/linux/v7.3/kernel/sys.c) | 74,554 | `aa89d4c1b7368e3cf9de9776a1499ecb4d663bc9f18d6afab79ba219b63d6d88` |
| [Torvalds v7.3 swapfile](https://raw.githubusercontent.com/torvalds/linux/v7.3/mm/swapfile.c) | 106,863 | `a5790de6e9b5cb251e9687a32f47ecd8edb4dcf5ac19665c92631f97b8b6ff2a` |

The release listing identifies latest 6.12 longterm as 6.12.113, released
2026-10-15, and latest released mainline as 7.3, released 2026-10-18.
The v7.3 source Git blob IDs calculated from response bytes are respectively
`b2813ff13cb23bb26985bd6cfd6cd6a46cdb49ca`,
`35b538ba843c705dba5378f3626ce5610e9db0cf`,
`601979b97f95b277019cd734154870f4bf7ba52c`.
All omit `get_current_most_limited_memcg`, `fake_swap_show` and
`linux/vpsadminos.h`. This confirms downstream ownership of the audited
virtual views, not a search of every upstream topic branch or a proof about
unrelated upstream reporting bugs.

## Performed arithmetic check

Run `python3 work/2026-10-20-kernel-bug-fix-proposals/evidence/swap-arithmetic.py`.
This is an arithmetic/source reasoning aid, not a kernel or product test.
It models both handed-off interleavings, the legal mixed-limit witness,
32/64-bit page arithmetic and 4/64-KiB page sizes, and checks proposed page
invariants over selected scalar combinations including sentinel/extreme
inputs. All 1,288,408 combinations passed. Output is preserved in
`swap-arithmetic-output.txt`. Exact upstream .95/.113 source reads also
confirmed absence of the three custom reporting markers in all three files.

Every implementation regression, integration, parser-compatibility, build and
livepatch test in the proposal remains **unexecuted**.
