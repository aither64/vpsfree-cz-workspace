# D11 pivot-root livepatch adaptation evidence

## Scope and package state

D5 central assembly is parked under implementer0 ownership on the unresolved
CVE-2026-99244 source decision, the batched BPF/network closure corrections and
this D11 admission. D11 is the only executing implementer0 package. It changes
only the approved CVE-2026-98985 source adaptation, its canonical payload and
descriptor, the two pivot-root tuples in the shared batch expectation, and the
pivot-root coverage/readiness wording. The existing series relation and
ordinary-operation oracle/helper/validator are unchanged.

No whole producer, vmlinux/reference link, VM campaign, capture, deployment,
native-kernel pin, advisory data, lifecycle state or vpsadminos index was
changed during focused admission.

## Source authority and published Linux history

- Exact target/base:
  `1dfea587406b7dd79973831d1677fb2418e5e9aa`.
- Approved stable source:
  `3c2441e21c3df867e4131e0ff784ecdb3a7a55f8`.
- Upstream source:
  `6b7c001eb5857fa09041f47673666060a2e5fc1c`.
- Downstream branch:
  `2026-11-18-livepatch-backport-process-pivot-root`.
- Registered worktree:
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/linux-pivot-root`.
- Downstream head:
  `6d5a58005bd774f93600580925517da48d4842be`.
- Remote:
  `git@github.com:vpsfreecz/linux.git`; the feature ref resolved to the exact
  local head after the single retained push.
- Published CORE head `2904ad84b510af32ee889812560861507059ce2c`
  and waitid adaptation `43dbddcc2b98635014f3af37ad712d38991b92dd`
  were not changed.

The downstream commit changes only `fs/namespace.c`, with eight insertions and
eight deletions. It contains the exact stable `check_mnt()` reorder, the pinned
`kpatch-syscall.h` include, the `KPATCH_SYSCALL_DEFINE2` substitution, and a
function-local GCC `push_options` / `optimize
("-fno-optimize-sibling-calls")` / `pop_options` region. Four blank lines only
inside the affected function were removed to balance the four added adaptation
lines. `recalc_flags()` remains at source line 4534 and both the target and
adapted file contain 5961 lines, so later functions do not acquire source-line
churn. The commit preserves Christian Brauner's source authorship/date and
records the stable and upstream identities plus the bounded vpsAdminOS
adaptation.

## Exact focused compile inputs

The ignored raw artifact root is:

`/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.d11-pivot-focus`

The focused compile used the retained D5 producer's saved `fs/namespace.o`
GCC command and environment, including GCC 15.3.0, the configured stackleak
plugin, `-fpatchable-function-entry=16,16`, function/data sections, the exact
generated headers and the exact retained objtool invocation. It did not run
Kbuild targets or another producer.

- Exact source archive:
  `/nix/store/b5nw0gv1gqqlflc4mb6gd7fwa323nxi8-1dfea587406b7dd79973831d1677fb2418e5e9aa.tar.gz`,
  SHA-256
  `22fc81a2c9999295b100ae01cf4b10f9107051067037e1ad071c23058d6501d4`.
- Config:
  `/nix/store/yw7by14bl6b89wwnh1f42107czykd20g-linux-config-6.12.113`,
  byte-identical to the configured development output at SHA-256
  `8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`.
- Target configuration: x86-64, `CONFIG_X86_64=y`,
  `CONFIG_IA32_EMULATION=y`; `CONFIG_X86_X32_ABI` is unset.
- Retained `create-diff-object`: SHA-256
  `cb62990e91eabdf1fe277d5d037c2896595e8a3bd638881d367b5dc98cd3742d`.
- Pinned `kpatch-syscall.h`: SHA-256
  `a61c8a4cdaf339662f5a20cb71e6bad17677b8b953420a8e3c377b1f12eff296`.
- Pinned `kpatch-macros.h`: SHA-256
  `e3deff4215087088e5a37f6078e7c6d8d948f33da21b17759266baccbdab20fd`.
- Retained stackleak plugin: SHA-256
  `030e27ddcd50841bfc0921b2c3bcb32d4c33ccbb0faa0d5d897394e40e4ffa73`.
- Retained objtool: SHA-256
  `c4c57487a7db827dfe1abbe784105c442c729fc7f7fab8df368022369bffc571`.

The saved original dependency file names 729 unique inputs. Of these, 705 are
target source files; every one other than the intentionally replaced
`fs/namespace.c` was byte-identical between exact target Git and the retained
prepared tree. All 729 existed in the retained tree. The patched compile added
only the pinned kpatch header closure (`kpatch-syscall.h`, `kpatch-macros.h` and
their configured kernel-header dependencies).

The attempted hard-link optimization was refused by protected-hardlink policy
before compilation and did not mutate the retained build. The final input was
a disposable copy of only the compiler dependency closure. An initial objtool
command received the producer output variable after sourcing the saved
environment; the already compiled original object was then passed once to the
correct retained objtool path. Patched compile setup discovered and then copied
the pinned kpatch header closure. These setup diagnostics emitted no producer,
module or qualification result; the accepted objects below are from the final
complete inputs.

## Object admission and ABI/frame result

Final artifact identities:

| Artifact | SHA-256 |
| --- | --- |
| configured original `fs/namespace.o` | `d1d48e8723f1d49103b96808013c7bdf0ce7993da1dcc9ed048d341b6307f17b` |
| configured adapted `fs/namespace.o` | `f46d0b3f5dcad5ada9686592033d9990447362745d69ea86fd4e6da976741740` |
| admitted `create-diff-object` output | `502ef8b610052b8ad404b3d4830aa48fc20b62583140d90173dbb07d0461960d` |

With the producer's exact structure-size environment and `--klp-arch`, the
existing `create-diff-object` returned zero and reported exactly:

- new function `__kpatch_do_sys_pivot_root`;
- changed function `__x64_sys_pivot_root`; and
- changed function `__ia32_sys_pivot_root`.

It reported no other changed namespace function. It explicitly ignored only
the macro's `_ftrace_events` and `__syscalls_metadata` sections. The admitted
object contains the 1466-byte new helper, a 32-byte x64 wrapper and a 30-byte
ia32 wrapper, plus the two 16-byte patchable-entry prefix symbols. Its
`.kpatch.funcs` section is 112 bytes: exactly two 56-byte records. Their target
addresses and old sizes correspond to the unique target x64 (23 bytes) and
ia32 (21 bytes) symbols, and both function records use symbol position zero.

The exact target vmlinux symbol table and `System.map` each contain one instance
of `__x64_sys_pivot_root` and one instance of `__ia32_sys_pivot_root`. The
descriptor therefore uses exactly:

```text
vmlinux:__x64_sys_pivot_root@0
vmlinux:__ia32_sys_pivot_root@0
```

The bundled helper is closure, not a redirect.

Disassembly establishes the configured ABI and active-frame contract:

- x64 retains `regs->si` at `+0x68` and `regs->di` at `+0x70`;
- ia32 retains 32-bit `regs->cx` at `+0x58` and `regs->bx` at `+0x28`, feeding
  the existing compat casts;
- each target and replacement wrapper starts after the same 16-byte patchable
  prefix and retains its `__fentry__` call;
- the native wrappers tail-jump to the old `__do_sys_pivot_root`;
- each replacement wrapper issues an actual PC-relative `call` to
  `__kpatch_do_sys_pivot_root`, then returns through `__x86_return_thunk`; no
  replacement wrapper tail-jumps to module-only helper text; and
- the wrapper relocation sections contain only `__fentry__`, the internal
  helper call and the return thunk.

The helper's global undefined imports are `const_pcpu_hot`, `path_get`,
`__wake_up`, `__stack_chk_fail`, `up_write`, `ns_capable`, `path_put`,
`user_path_at`, `__fentry__`, `__x86_return_thunk`, `_raw_spin_lock` and
`_raw_spin_unlock`. Every one has exactly one configured `Module.symvers`
record. Static target references were converted to kpatch symbol and relocation
metadata. No source or corrective prerequisite was added.

Key ignored raw logs and their SHA-256 values:

- `logs/create-diff-object-v2.log`:
  `916fde35089df37271a1371845226bcccfc4f626504b9a41676cac1f9e11ef79`;
- `logs/output-closure-summary.log`:
  `52c712d8ae734c73bffe482fc52f43e1d87c25b0206a230b2f1691be3a76586d`;
- `logs/original-pivot-focused.log`:
  `823352993a42ed303263212d7a48d4de30658ce798257ba5c8071b8794db93c2`;
- `logs/patched-pivot-focused.log`:
  `38866d987251d49feaa5de78ffe2d9168b4752e72fd70592684c4960351d484f`.

## Canonical payload and vpsadminos interfaces

The canonical payload is the byte-for-byte `git format-patch -1 --stdout`
output from downstream commit `6d5a58005bd774f93600580925517da48d4842be`:

- path:
  `os/livepatches/batches/6.12.113/2/patches/namespace-check-mounts-before-pivot-parent.patch`;
- SHA-256:
  `94e791e997638769761151d5d3e942ecc1079671e9c2c07e1a9943eca37f1845`;
- Git blob:
  `3282a48c7e7729c8f1068ded150d340658fe1e8c`;
- stable patch ID:
  `b2e81e9851ea2831b6b0c61815ff994b1379bfe3`.

An alternate index initialized from exact target `1dfea587...` accepted the
payload cleanly. The applied `fs/namespace.c` blob
`ed123be11b7d9f399c479f7265498ed9f56aebdb` exactly equals the downstream
commit blob, and the payload and commit patch IDs are identical. There was no
fuzz, reject or context deviation. The ordinary stable payload has patch ID
`27316e07d6671f2af6cef974bf80bbbe2e63fb96`; non-equivalence is intentional
and limited to the documented wrapper, compiler-option and line-balancing
adaptation.

The fix descriptor retains ID `pivot-root-mount-parent-lifetime`, patch ID
`namespace-check-mounts-before-pivot-parent`, CVE-2026-98985, empty
prerequisites, stable/upstream identities, `status = "stable"` and oracle ID
`pivot-root-operation-safety`. Its source authority is downstream
`vpsfreecz/linux@6d5a580...`, and its function list is the exact two-wrapper
set above. `series.nix` still maps the same patch ID to the same fix ID. The
existing pivot-root oracle, helper and validator have no diff.

The shared batch expectation replaces the inadmissible
`vmlinux:__do_sys_pivot_root@0` tuple with the two admitted wrapper tuples. The
target-page draft identifies `.2` as the first correcting release only with
the explicit boundary that after activation new entries use the correction,
while pre-activation native calls remain exposed until return. `transition=0`
is wrapper-convergence evidence, not old-call drain evidence, and the patch
cannot repair an in-flight call. A rollout requiring that stronger property
must pause its relevant root-switch callers and record their drain. The main
agent completed the pivot-specific writing/fidelity pass. The whole shared page
and untracked shared default remain unstaged for later D5 logical assembly.

## Checks and remaining gates

Passed so far:

- Linux cached diff check and one logical source commit;
- exact source-line and file-length comparison;
- focused original/adapted compile and objtool;
- existing `create-diff-object` focused admission;
- exact symbol, section, ABI, disassembly, relocation, helper-import and
  symbol-position inspection;
- canonical payload byte/hash/blob/patch-ID comparison;
- alternate-index exact-target application and final-blob equality;
- `nix-instantiate --parse` for the descriptor and shared batch default;
- direct catalog import/normalization: two releases, and release `.2` retained
  33 fixes, 36 patches and 33 oracle manifests; the pivot descriptor, series
  owner and shared expectation all normalized to the identical two-wrapper
  set, downstream source commit and unchanged oracle ID;
- `git diff --check` over the four D11-owned vpsadminos paths; and
- series/oracle route inspection showing unchanged IDs and adapters; and
- workflow-faithful strict documentation rendering through the declared
  clean-B4 toolchain: `mkdocs build --strict` completed successfully in 1.39
  seconds (the three pre-existing not-in-nav notices remained informational).

The ready checkpoint was based on
`756f2969b73578ee88c6c9c42c5331ca50cbf467`. After the lead granted the short
exclusive window, the exact accepted parent was
`c432ce29f3920a331b5446e5d4c6532d2fab9f3e` and the D11 vpsadminos commit was:

- head: `67c4aa3837de6b3a3eafd741da8ab58ca9f911e8`;
- subject: `livepatch: adapt pivot-root syscall entry`;
- scope: exactly the fix descriptor and canonical payload above;
- diffstat: two files, 71 insertions and 12 deletions;
- descriptor commit blob:
  `7db47e43b3afc9ef60da9f53d3106b76dd0ebb4c`; and
- payload SHA-256/blob:
  `94e791e997638769761151d5d3e942ecc1079671e9c2c07e1a9943eca37f1845` /
  `3282a48c7e7729c8f1068ded150d340658fe1e8c`.

The cached whitespace check passed. Mandatory Overcommit was run from the
actual vpsadminos worktree with the declared clean-B4 flake
`git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`.
RuboCop and Nixfmt passed in the explicit pre-run. The commit invocation used
the same flake and a temporary message file; Nixfmt, SingleLineSubject and
TrailingPeriod passed. TextWidth reported the non-blocking warning that commit
message line 7 exceeds 72 characters, and the hooks completed successfully.
Raw receipts are `.d11-pivot-focus/logs/app-overcommit.log` and
`.d11-pivot-focus/logs/app-commit.log`.

The index is empty after the commit. The shared target page and untracked D5
catalog/default files remain unstaged for later D5 assembly, and the peer D14
edits remain unstaged and unchanged by D11. The vpsadminos feature branch was
not pushed: local head is ten commits ahead of its published feature ref
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`. No peer commit was amended.

The next coherent D5 whole producer and its inspection/closure checks remain
parked until the other known closure causes and CVE-2026-99244 source decision
are settled. This focused result is source/object admission, not a complete
module, qualification, capture, activation or rollout claim. There are no
migrations, schemas, persisted-state changes or repeated-update histories in
D11.
