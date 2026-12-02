# D10 PID namespace prerequisite evidence

## Scope and authority

- Session: `2026-11-18-livepatch-backport-process`, implementer2.
- Exact target: Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa`.
- Isolated worktree:
  `worktrees/2026-11-18-livepatch-backport-process/linux-pidns`.
- Source branch:
  `refs/heads/2026-11-18-livepatch-backport-process-pidns`.
- Approved existing sources, in stable order:
  1. CVE-2026-99249 stable
     `4b47107f1a80c809c80093e872bcaccdbae13db4`, upstream
     `81933038f5e273d17ed22792f906889393b204c5`;
  2. non-CVE stable
     `4a52a339587ed193e1d956c9d609283ae3f7a377`, upstream
     `22b7f491be8f93ff72de0a3fe02b8ee9e64d3f21`;
  3. CVE-2026-99244 stable
     `30b274508c743f243c82904954c4e416d7143d4c`, upstream
     `5c0985dd3c32fc2bbd0e8beaf13cf52cd97376a2`.
- This package uses the existing upstream correction logic. It does not add a
  replacement algorithm. The only downstream adaptation localizes 4a52's
  inline predicate so an ordinary livepatch need replace only the two
  PID-namespace functions selected by the accepted design.

No vpsAdminOS application file, shared catalog, build, VM, producer, push,
integration, deployment, advisory, or lifecycle action was part of Phase A.

## Canonical-chain reproduction

A disposable Git index was populated from the exact target and received the
three stable commit diffs with `git apply --cached --check
--whitespace=error-all`, followed by the same application without `--check`.
Every diff applied without fuzz or conflict.

| Applied source | Resulting tree |
| --- | --- |
| target + 4b | `921d7134820b6c47d3124c70be5b36c06cf1d0e7` |
| target + 4b + 4a52 | `c2d16558389897eac01c3a86d6f8262261f18283` |
| target + 4b + 4a52 + 30b | `24942c901fa6c53ab7b24819fd58407dd0b8e9b6` |

The full canonical target-to-final-tree binary diff has SHA-256
`747fa345ca82a569d388481bd238809becc91bc88e0aca7009e5a0979cbe908c`.
It changes exactly:

- `include/linux/sched.h`;
- `include/linux/sched/signal.h`;
- `kernel/exit.c`;
- `kernel/pid_namespace.c`.

`git diff --check` passed. Stable ancestry also establishes the exact order
4b -> 4a52 -> 30b.

## Guarded-path audit

The intended guard begins in `zap_pid_ns_processes()` immediately before the
first `kernel_wait4()` loop and ends by masked restoration at the function's
sole return. The source audit found:

- The first wait reaches static `do_wait()`, whose single
  `signal_pending(current)` decision is the only synchronous guarded-path
  consumer requiring 4a52's predicate.
- The final wait after 4b uses `TASK_IDLE | TASK_FREEZABLE`. It neither calls
  `signal_pending()` nor matches the `TASK_INTERRUPTIBLE` wake mask used by
  `set_notify_signal()`.
- `acct_exit_ns()` calls `pin_kill()`. That path either returns or waits in
  `TASK_UNINTERRUPTIBLE`. `acct_pin_kill()` calls `fill_ac()`, schedules
  `close_work`, and waits with `wait_for_completion()`, also
  `TASK_UNINTERRUPTIBLE`. `fill_ac()` contains no signal-pending decision.
- `close_work` executes on a separate worker task and therefore does not
  inherit the reaper task's flag.
- Direct inspection of generic IRQ/softirq and x86 entry paths found no
  `signal_pending()` consumer that needs the flag while interrupting this
  path. Task work for `TIF_NOTIFY_SIGNAL` runs at the return-to-user boundary;
  the guarded kernel reaper path does not cross that boundary.

This bounded result supports the two-function localization. It is not a claim
about every textual `signal_pending()` caller in the kernel. If later
target-bound compiler or relocation evidence adds a caller, the package stops
for source review rather than expanding silently.

## Adaptation versus canonical 4a52

Canonical 4a52:

- renames the global `PF__HOLE__00800000` definition to
  `PF_NO_NOTIFY_SIGNAL`;
- adds `no_notify_signal_save()`, `no_notify_signal_restore()`, and the cleanup
  guard to `include/linux/sched/signal.h`;
- changes the global inline `signal_pending()` predicate.

The downstream adaptation preserves the exact used bit (`0x00800000`), saved
flags value, OR-to-set operation, `current_restore_flags()` masked restore,
cleanup guard, and notify/flag predicate. Its deliberate differences are:

- alias the existing hole to `PF_NO_NOTIFY_SIGNAL` locally in `kernel/exit.c`
  and `kernel/pid_namespace.c` rather than rename the global header token;
- place the unchanged save/restore/guard logic beside
  `zap_pid_ns_processes()`;
- expand the exact new 4a52 predicate only at `do_wait()`'s one decision;
- leave every unrelated inline `signal_pending()` caller unchanged.

This is a closure adaptation, not semantic narrowing of the guarded path. Real
`TIF_SIGPENDING` still interrupts. `TIF_NOTIFY_SIGNAL` is ignored only while
the reaper owns the saved flag. The cleanup guard restores only bit
`0x00800000`, preserving concurrent changes to every other `current->flags`
bit.

Pristine 30b then applies without fuzz to the adapted tree. It inserts the
original `guard(no_notify_signal)()` and removes the original racy one-shot
`clear_thread_flag(TIF_NOTIFY_SIGNAL)`; no replacement clear was added.

## Source commits and checks

The clean target-based source chain is:

| Commit | Parent | Meaning |
| --- | --- | --- |
| `08a867c6a7a9bc80354760bfd1a19652c4900a42` | target | pristine stable-4b code |
| `1415ca4c3fcd945a940b99210281a3dd2889e8fb` | `08a867c...` | truthful localized 4a52 adaptation |
| `7d8430b9bc0d47578d0146d0d924c1d6ef355ba7` | `1415ca4...` | pristine stable-30b code |

Final source tree:
`29ba9a63500a1f57345225b5a5dfd094d4d0b98e`.
It differs from the exact target only in `kernel/exit.c` and
`kernel/pid_namespace.c` (`34` insertions, `4` deletions).

- 4b stable and backport patch ID:
  `f80016eb5da7474e37a5bb1e6da824eec1ef3033`.
- 30b stable and backport patch ID:
  `3e0d7932f452677eb9f22b4d0484f994e204b47a`.
- `git diff --check target..HEAD`: pass.
- `scripts/checkpatch.pl --no-tree --strict` on the adaptation: pass, zero
  errors/warnings/checks.
- Linux repository hook inspection: no active hook framework and no
  non-sample hook; ordinary commits ran without bypass.

## Accepted identifiers and application handoff

- Fix: `pidns-freezable-reaper-wait`.
- Patches, in source order:
  1. `pidns-make-reaper-waits-freezable`;
  2. `signal-localize-no-notify-guard`;
  3. existing `pidns-preserve-reaper-signal-progress`.
- Oracle: `pidns-freezable-reaper-operation-safety`.
- Both fix descriptors explicitly own the final function pair:
  `vmlinux:do_wait:0` and `vmlinux:zap_pid_ns_processes:0`.
- New CVE-2026-99249 descriptor owns only patch 1 and its distinct freezer
  oracle.
- Existing CVE-2026-99244 descriptor owns all three patches and retains its
  distinct signal-progress oracle. Its informational prerequisites are the
  exact stable source SHAs, in source order:
  `4b47107f1a80c809c80093e872bcaccdbae13db4` and
  `4a52a339587ed193e1d956c9d609283ae3f7a377`.
- Patch 1 is shared by both fix IDs. Patches 2 and 3 belong to the 99244 fix.

Owner0 retains `default.nix`, `series.nix`, `qualification/default.nix`, and
the target page. No shared-file edit is implied by this evidence.

## Focused configured-object admission

The bounded admission reused the retained configured producer tree at
`/nix/var/nix/builds/nix-2442574-2623988479/build`. The exact source archive
SHA-256 is
`22fc81a2c9999295b100ae01cf4b10f9107051067037e1ad071c23058d6501d4`;
the packaged config SHA-256 is
`8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`.
It replayed the saved commands for only `kernel/exit.o` and
`kernel/pid_namespace.o` with the exact producer GCC wrapper
`/nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0`, saved
random seeds, hardening settings, generated headers, stackleak plugin, objtool,
kpatch headers, parent symtab, and `Module.symvers`. The 855-file dependency
union was byte-identical between the retained prepared tree and the clean
target-derived source, apart from the two intentionally replaced C files.

Original and patched compilation and exact objtool processing passed. No Kbuild
target, vmlinux relink, reference link, producer, module, aggregate, or VM build
was started.

| Object | Original SHA-256 | Patched SHA-256 | create-diff SHA-256 |
| --- | --- | --- | --- |
| `kernel/exit.o` | `355a5fa7385c7f1d71492f36e014ac155ba249aa4ec1aa3110aed95b27fe795c` | `b7f5acdc8cc46f43ff648cab963c4614a3745a32bc3e1cbc894f1d06c0159ff8` | `72a9cb74ff240cca68debccb20bcbcf469c826ca76cce09a2a6c0f39a0792d8d` |
| `kernel/pid_namespace.o` | `8e262130db29930ee099d8761d15d198c892e93ce36a912d0f77c547ae603d7b` | `6c69c3fe6366062f4fdeac9e19996da243112c0a6fbff2edc66734c0d1ffe130` | `c359b522e3031c8ad0e99472bef36cb188b2832fcda2bfc1dc52779b470a4dbd` |

### Exact producer create-diff-object route

The exact retained binary is
`/nix/var/nix/builds/nix-2442574-2623988479/build/kpatch-build/kpatch-build/create-diff-object`,
SHA-256
`cb62990e91eabdf1fe277d5d037c2896595e8a3bd638881d367b5dc98cd3742d`.
The producer's `use_klp_arch()` selects that legacy mode only before upstream
Linux 5.8, so the exact Linux 6.12.113 CDO flag array is empty.

The corrected two commands used, in order after the binary path:

1. the unchanged focused original object;
2. the unchanged focused patched object;
3. parent name `vmlinux`;
4. retained parent
   `tmp/cache/tmp/vmlinux.symtab`, SHA-256
   `91a09174534218765d6038a9508f5df49ccd49c7a5175435a69f05c2e48d5b74`;
5. producer-built-in `tmp/cache/tmp/Module.symvers`, SHA-256
   `7c335d4b2aeeea6bf16c8d064aae9c2567e4e789d1b5a95720152ac6cc8925ad`;
6. diagnostic module name `d10_pidns_empty_flags`; and
7. the disposable output path.

The exact shell-escaped command-string SHA-256 values are
`776057a045be206e64dfe5dc3535edddb9450669d08d97e60b7852ea84797365`
for `exit.o` and
`0f18f23e3e4ab7a2a1b5ee7aa50c70c5ab26a74f1b1fcd746e784e1f260b2f1e`
for `pid_namespace.o`. The full configured target `Module.symvers` remains the
authority at SHA-256
`fb84a27c73e16a5b4ecd1e3d74031186ee70c8c80bdd72261d535e16fb12c9d6`;
the CDO input is the retained producer's verified exact built-in subset.

Both empty-flag commands exited zero and reported exactly one changed function:
`do_wait` and `zap_pid_ns_processes`. Each `.kpatch.funcs` section is one
56-byte record. No localized guard helper or extra redirect was emitted. Both
original and patched objects retain a 16-byte `__pfx_*`, entry offset `+0x10`,
and `__fentry__`.

The first focused receipt had incorrectly invoked the same CDO binary with
legacy `--klp-arch`; those two old output objects are not admission evidence.
The exact correction reused the proven original/patched objects and did not
extract or compile source again. Comparison establishes:

- the function text and `.kpatch.funcs` bytes are equal between legacy and
  correct output for both functions;
- the undefined-import sets are equal (exit set SHA-256
  `e3b28b6aeb480d03784173ac628df72c08f6a34d6b7a56b746e33a6f326e84af`,
  PID-namespace set SHA-256
  `0f08fb3ade64186cc855d5b1661589772e1882541aba926e56241e50a42f34e0`);
- the correct `do_wait` output retains its 16-byte `__jump_table`, with two
  relocations to `do_wait+0x17` and `do_wait+0xc2`, and therefore has one
  additional 40-byte kpatch relocation and symbol record; the legacy flag had
  removed that data and emitted only an empty `.kpatch.arch` pair;
- the PID-namespace function text, strings, kpatch function, relocation, and
  symbol data are byte-equal; its correct output simply omits the legacy empty
  `.kpatch.arch` pair.

The exact configured target
`/nix/store/hncj0a1kppfjfjb60k8b9iv2as5402v1-linux-6.12.113-dev/vmlinux`
contains one local `do_wait` at `ffffffff810a2080` (size `0x109`) and one
global `zap_pid_ns_processes` at `ffffffff811d3ab0` (size `0x187`), so both
descriptor sympos values are zero. The create-diff internal local-symbol
ordinal for `do_wait` is distinct from descriptor sympos.

Disassembly confirms the intended mechanics: patched `do_wait` enters state
`0x2001` (`TASK_INTERRUPTIBLE | TASK_FREEZABLE`), tests notify bit `0x20000`,
then masks current flags with `0x800000` while preserving the real pending
signal test. Patched `zap_pid_ns_processes` saves flags, sets `0x800000`, keeps
it across the wait loops and `acct_exit_ns()`, uses final state `0x2402`
(`TASK_IDLE | TASK_FREEZABLE`), and restores only that bit before return.

This is source/object admission, not final livepatch-module closure. Active
module imports, relocations, redirects, and target-bound structured capture
remain a later producer gate.

## Payload provenance and application

The payloads are canonical `git format-patch` bytes for stable 4b, the isolated
localized 4a52 commit, and stable 30b respectively:

| Patch | SHA-256 | Git blob | Stable patch ID |
| --- | --- | --- | --- |
| `pidns-make-reaper-waits-freezable.patch` | `a8c215873277429816ad74fd5d32e3a4f68a1b0f8437f304853be5bfa99f8c1e` | `9a82629e311f833f70a284b87dc480c9cec23bee` | `f80016eb5da7474e37a5bb1e6da824eec1ef3033` |
| `signal-localize-no-notify-guard.patch` | `e0ef833e776101571174cda0c9df6dcfbff7d75bdf92a1f264f3d5039160b041` | `e60a56b5af15007197f702c71c885544c8ae7dea` | `d74acbaf8a39cbfb1a446d71727c46f80aa9dcd2` |
| existing `pidns-preserve-reaper-signal-progress.patch` | `1fdd54176e8621fc2ebf262a885550285de29979eb3db6aa50aa119ecaa5f8a4` | `ed74dc83d05c707bcb086209a241840aa2de8c2b` | `3e0d7932f452677eb9f22b4d0484f994e204b47a` |

A fresh disposable index at the exact target accepted all three stored
payloads, in order, with `git apply --cached --check
--whitespace=error-all` and the matching apply. Resulting trees were:

1. 4b: `921d7134820b6c47d3124c70be5b36c06cf1d0e7`;
2. localized 4a52: `82e346ac1dd60672b2ab6227594f766338624820`;
3. 30b: `29ba9a63500a1f57345225b5a5dfd094d4d0b98e`.

The last tree exactly equals source HEAD's tree. The existing 30b payload was
already present and remains byte-unchanged; it is an ordered input, not an
owned-path modification in this package.

## Ordinary-operation qualification

The shared D9-owned operation helper now has one additional
`pidns-freezer` case. Namespace init starts three live descendants that ignore
ordinary termination signals and then blocks on a FIFO. The outer host-visible
process records init and descendant PID/start-time identities, releases init,
and requires bounded normal teardown plus disappearance of the same identities.
The 15-second launcher bound adds a one-second kill-after fallback so a failed
fixture cannot leave a special PID-namespace init behind.
This exercises ordinary `zap_pid_ns_processes()` child kill/wait and final
namespace drain. It does not groom the vulnerable race and does not perform or
claim a system freezer/suspend cycle; source review establishes the
`TASK_FREEZABLE` behavior, while this oracle observes ordinary reaper progress
and cleanup through that path.

Both the existing 99244 and new 99249 thin entrypoints select this operation
with distinct fix/oracle/adapter/validator identities. Their rendered Ruby
scripts passed syntax and exact constant checks. Their built operation tools
and hashes are:

| Fix profile | Operation output | Script SHA-256 | Rendered Ruby SHA-256 |
| --- | --- | --- | --- |
| `pidns-livepatch-reaper-progress` | `/nix/store/p84s3pj0l2gpq96zphlmd58xbxkpmjjy-pidns-livepatch-reaper-progress-operation` | `72da5026916fd79d272895f8c1013fffcfa8d8478a562081f04859f59fa518f0` | `b76e8ea69bdd9054a3cd3d461736ab73929e8937e403d5711fd84e5c6b083f41` |
| `pidns-freezable-reaper-wait` | `/nix/store/2w07znismhsqd6mbflhc3yprrmdsdkqw-pidns-freezable-reaper-wait-operation` | `bdc2f770f752ab747ed7727f67ba1bfc110c138a4c8fdd49ef5d2b6f6b019707` | `254b60b16ba2f1dd64245f4dcd4701ff1b88562cacda554781e5e856bbf8f572` |

Focused checks used a disposable user/mount namespace and immutable store PATH:

- both exact tools completed `prepare` and `operate`, with three recorded and
  cleaned descendants per operation;
- the new tool completed the background `start`/`stop`/`cleanup` path with
  `status=ok` and three operations;
- a fake non-ready `unshare` made the internal 15-second bound fail with status
  one, remove its fixture directory, and leave no fake launcher;
- both validators accepted exact synthetic two- and four-member receipts;
- each validator rejected the other fix/oracle profile and emitted no receipt;
- runner/semantic logs in all accepted cases were clean of the validator's fatal
  kernel/livepatch noise patterns.

The unchanged supplied-stack transition state machine and its 66-entrypoint
D9 evidence remain applicable. This package changed the ordinary operation
body and the two PID-namespace profile bindings, so it reran only those affected
interfaces rather than the unrelated D9 matrix.

## Owned vpsAdminOS paths

The application commit parent is
`8b2a582315d642fbc912fb3d9a05f7793d4ca58d`. The exact ten owned paths and
current SHA-256 values are:

| Path | SHA-256 |
| --- | --- |
| `fixes/pidns-freezable-reaper-wait.nix` | `8b06855c2ef1da19bcb8c57d6bc4b00484ac4ed7b0cb9b880415e8812a6c47d9` |
| `fixes/pidns-livepatch-reaper-progress.nix` | `b485f69ef0e7f447561444e472df8566b343c8432d29495ce18d606e354349c7` |
| `patches/pidns-make-reaper-waits-freezable.patch` | `a8c215873277429816ad74fd5d32e3a4f68a1b0f8437f304853be5bfa99f8c1e` |
| `patches/signal-localize-no-notify-guard.patch` | `e0ef833e776101571174cda0c9df6dcfbff7d75bdf92a1f264f3d5039160b041` |
| `qualification/helpers/mount-expiry-locked-mount.nix` | `6d958bcdd0558e1de71b0f537bf7684c091d291db7b6c1715762edd485330fc6` |
| `qualification/helpers/pidns-freezable-reaper-wait.nix` | `40a0c55d0c19a389080eca398ffaca239fc38e53df16adcaa749c2cd719e99ee` |
| `qualification/helpers/pidns-livepatch-reaper-progress.nix` | `7e166ea38c9cfe111d25a95dfd3c275c01fcf76c66413625b4cc7e77e1b9f1f1` |
| `qualification/oracles/pidns-freezable-reaper-wait.nix` | `2fc99da5618230b3eaa6bd84d7c15752d282511e65c0e5864626b84d9e068785` |
| `qualification/validators/pidns-freezable-reaper-wait.sh` | `106a3cbe56c2bbca9f8c64f6e778c300269eef0c85ae2418580823b9ff3d6079` |
| `qualification/validators/pidns-livepatch-reaper-progress.sh` | `c280fc4ad30a476d2becbe51c8b15161c26f2956fd2bbced0433e484be8147ac` |

Shared catalog/series/qualification/page paths remain owner0-owned and unstaged.
Unrelated peer changes and files were preserved.

## Application commit and hooks

The exclusive short index window began with the exact intended parent and an
empty index. Only the ten paths above were staged. Cached whitespace and the
exact staged-set comparison passed.

- Commit: `e870e7e3c724e936fae03ac520698a8a1e24499d`.
- Parent: `8b2a582315d642fbc912fb3d9a05f7793d4ca58d`.
- Subject: `livepatches: add PID namespace prerequisite fixes`.
- Parent-to-head binary diff SHA-256:
  `b3c138556a27d2544ef4d263ff0cc98e0a76ccf870125f5a33c818d66970c3d8`.
- `git diff-tree` contains exactly the ten paths above; the existing 30b
  payload is absent because it remained byte-unchanged.

Both mandatory invocations ran from the actual vpsAdminOS worktree with the
accepted clean B4 toolchain:

`git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`

- Explicit `overcommit --run`: RuboCop and Nixfmt passed.
- Toolchain `git commit -F <ignored-temporary-message>`: Nixfmt,
  TrailingPeriod, and SingleLineSubject passed. TextWidth emitted non-blocking
  warnings for two body lines over 72 columns; every message line was
  prechecked at 80 columns or fewer, and the hook completed successfully.

No hook was bypassed. The index was empty immediately after the commit and the
exclusive window was released. Peer E1, D5, page, catalog, and test changes
remained present and unstaged. The vpsAdminOS branch was not pushed.

## Linux source publication

The ordinary dated source ref was published separately as development source
authority:

`refs/heads/2026-11-18-livepatch-backport-process-pidns`

Publication preflight established:

- local branch/head exactly
  `7d8430b9bc0d47578d0146d0d924c1d6ef355ba7` and a clean worktree;
- exact three-commit ancestry from native target
  `1dfea587406b7dd79973831d1677fb2418e5e9aa`;
- canonical SSH origin `git@github.com:vpsfreecz/linux.git`;
- absent remote target ref before push;
- no `.github/workflows` paths at the source head and no active non-sample
  repository hook; and
- unchanged three payload SHA-256 values.

A normal non-force push created only that dated branch. A fresh SSH
`ls-remote --heads` returned exactly
`7d8430b9bc0d47578d0146d0d924c1d6ef355ba7`; the local worktree remained clean
and all three payload hashes remained unchanged. No native/default/final
backports ref moved, no force push occurred, and this publication is not a
merge, final delivery, or runtime result.

## Remaining gates

- Owner0 must add the accepted shared default/series/qualification/page mapping
  and ordered source handoff after this fix-local packet is accepted.
- Full producer and framework processing must validate the producer-correct
  `do_wait` jump-table data plus final module imports, relocations, redirects,
  and structured capture; the focused object receipt is not that proof.
- Aggregate qualification, VM campaigns, mandatory final review, coherent
  vpsAdminOS publication/integration, and runtime evidence remain later or
  centrally owned gates.
- Implementer2 retains D10 review-fix ownership; no next package is implied by
  this completed commit/source-publication packet.
