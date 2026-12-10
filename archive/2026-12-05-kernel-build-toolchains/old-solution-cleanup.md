# Old retained-tool solution cleanup

The user parked the retained-tool architecture and authorized removal of its
temporary data and owned GC roots. This is file/root maintenance only; the
session remains open, and the new architecture remains planning only.

The old primary worktree, six dirty frozen R14 source/test/README files,
index, branches, commits and backup refs are preserved. The new planning
checkout is outside this cleanup. All plan/design/state/portal Markdown and
concise result Markdown are retained.

The retained conclusions are: R6–R9 supplied bounded recipe/provenance and
metadata availability/plan evidence, without historical correspondence or
production admission. R10 failed at the original deterministic binutils patch;
R11 exposed later AVR/RISC-V patch contexts. R12 qualified all fourteen source
patches and forwarded hooks and its exact eight-build offline plan. R13 built
binutils and four permitted helpers, then failed compiling GCC libsanitizer's
legacy termio size; thirteen of twenty-three approved outputs were registered,
and capture/adapter stages never ran. R14's six-path correction remains
uncommitted and unqualified: nine metadata tests passed, then the native
source-check plan proposed 803 derivations and stopped before realization.
No supported selection, runtime ABI or historical kernel proof was established.

The final cleanup result below distinguishes removed temporary filesystem data
and owned roots from Nix store data. No Nix garbage collection or direct store
path deletion is authorized or performed. Four old builder-owned failed trees
are skipped because write permission is unavailable, noninteractive sudo is
unavailable, and protected active-builder liveness cannot be resolved. No
privilege repair or process interruption is attempted.

Completed removal:

- 67 old temporary targets (3,186,688 allocated bytes), 174 raw receipt files,
  four owned root links, and two clean detached history checkouts.
- Five concise Markdown files remain in place. All primary source bytes/modes,
  the raw Git index hash and all branch/backup refs match the pre-cleanup state.
- Approximately 53.04 MiB of owned allocated filesystem data was
  removed. The shared filesystem free-space change was 7908995072 bytes;
  concurrent unrelated builder activity prevents attributing that whole change
  to this cleanup. The same filesystem is counted once.

Four protected failed trees and four permission-blocked indirect auto-root
aliases remain. All four aliases still point literally to the removed owned
links and are now dangling. Owned root removal is not a claim that store bytes
were reclaimed; no store GC ran. The retained failed trees are the larger
remaining cleanup limit. No process was killed and no sudo repair was attempted.

Deletion took 9.452 seconds. Both native worktree removals and the
cleanup process exited successfully; per-path permission refusals are retained.
All owned effects are terminal. The new planning checkout was never accessed.
Private inventory/referents remain only in ignored, untracked local receipts;
public results contain no private runtime or machine referents.

Compact receipts: `cleanup-old-solution/postconditions.json`,
`sizes-before.json`, `df-before.json` and `df-after.json`. The ignored private
allowlist/removal receipt preserves exact skipped paths without exposing them
in this public summary.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-kernel-build-toolchains/)
