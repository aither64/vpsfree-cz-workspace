# Bounded RSS-accounting candidate search (package F)

## Result and proposed next step

No inspected post-6.12.48 fix is a good match for the observed lone
`MM_FILEPAGES val:11` warning. One concrete file-RSS bug is present in the pinned
source, but its huge-page trigger and expected accounting unit do not match the
available failure evidence. A second fix has the same warning text but requires
a device-DAX/PUD-remap scenario absent from the known VM/workload. Neither
justifies a blind backport or a claim that upgrading the kernel fixes this row.

The next proposed discriminator remains G's controlled same-target workload and
shutdown comparison, with and without the exact payload lifecycle, preserving
fatal console checking through VM exit. No execution or code change occurred.
Candidate-specific tracing is only a subsequent proposal if a reproduction
exposes the required trigger. No reproducer commands are prepared by F.

## Scope and exact inputs

- Failure: parent OS `0b63ba353659632a98efa9b8e1e6722cd8718c81`, qualification
  run `47224508561`, Intel 6.12.48.1 busy row `144760149850`, artifact
  `15822996465`. [C](shutdown-accounting.md) remains authoritative for warning
  semantics, timeline and attribution limits; F does not repeat detector tracing.
- Current OS head `7d55f313f9cfbc84105a6d9a7fccb8aa6f592803` changes only
  `flake.lock` relative to that parent. [E](recent-head-evidence.md) found no
  exact-head qualification run, so recurrence on this head is unknown.
- Pinned affected kernel source:
  `5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44` (6.12.48).
- Current catalog's supported stable selector is 6.12.120; its source is
  `51d3bf4c5324ac7d915770e82bba230dcd67959d`. This was read from exact-head
  `os/packages/linux/{available-kernels.nix,catalog/6.12.120.nix}`, without Nix
  evaluation. Upstream `v6.12.120` is an ancestor of that downstream source.
- Exact failing target's existing manifest identifies config
  `/nix/store/8kdn8zasgfjpfs2b76k982a858cb8rgc-linux-config-6.12.48`.
  Relevant facts: `CONFIG_TRANSPARENT_HUGEPAGE=y`, default `MADVISE`,
  `CONFIG_READ_ONLY_THP_FOR_FS` unset, `CONFIG_ZONE_DEVICE` unset,
  `CONFIG_UPROBES=y`. Config availability is not proof of runtime use.

Canonical local `repos/linux.git` reads searched the bounded `.48..v6.12.120`
commit messages for the exact warning, `MM_FILEPAGES`, `rss_stat`, RSS counters,
final mm release and per-CPU counters, with relevant mm/fork/exit/counter paths.
Candidate messages and hunks were read, rather than selected from titles alone.
A supplemental code-content history scan was stopped at the lead's first
checkpoint; it was incomplete and supplies no exhaustive negative claim.
The complete direct comparison found no changes to `lib/percpu_counter.c` or
`include/linux/percpu_counter.h` in this range. That does not exclude corruption
elsewhere or prove every possible mm-accounting bug has been searched.

## 1. File/shmem PMD decrement after freeing the folio — weak candidate

**Authoritative change:** stable
[`6c29a8ba084e89499ca77b947e07ae817f9c16ce`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=6c29a8ba084e89499ca77b947e07ae817f9c16ce),
upstream
[`8d878059924f12c1bc24556a92ec56add74de3c8`](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=8d878059924f12c1bc24556a92ec56add74de3c8),
`mm/huge_memory: update file PMD counter before folio_put()`.
The stable message explains:

> If folio_put() drops the last reference, mm_counter_file() can later read
> freed folio state via folio_test_swapbacked().

**Range/source evidence:** first following stable release is 6.12.94, release
commit `0b8f247169e487eff2d4c2dd531bc43f7efda2cb`; fix is retained through selected
6.12.120. It is not an ancestor of pinned .48, whose
`mm/huge_memory.c:2681–2707` still calls `folio_put(folio)` before
`add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR)`. The exact selected
6.12.120 source has the decrement before `folio_put` at `2767–2770`, and contains
the stable fix by ancestry. Thus this bug's ordering is genuinely absent from
the later source and present in the old source, not merely inferred from age.

**How it could cause a positive file residual:** the non-anonymous huge-PMD
split/unmap path removes a mapping and drops its reference, then classifies the
possibly freed folio to choose the file versus shmem RSS counter. A wrong
classification could decrement the wrong counter, leaving file accounting
positive at final mm release. The patch moves that classification/decrement
before the final put; it does not change `check_mm` or suppress its warning.

**Required trigger versus actual workload:** requires a non-anonymous huge-PMD
mapping taking this split path and a final folio reference drop with stale
classification. Generic fork/exec, cgroup migration and ordinary file I/O alone
do not establish those conditions. The exact config disables read-only file THP
and defaults THP to madvise. No huge file/shmem mapping, explicit huge-page advice
or split event was captured in the failure. Other guest services are not
excluded by the fixture's source, so this is not a categorical impossibility.

**Counterevidence:** this update is `HPAGE_PMD_NR` (512 base pages on this x86_64
target). Its simplest wrong-counter outcome leaves a PMD-sized residual and a
compensating counter error, whereas the console has one file-counter residual
of 11. That is a poor match; no evidence supplies the additional events needed
to reconcile it. A known old-source bug is not the observed cause by itself.

**Smallest discriminator / backport feasibility:** if the controlled pair
reproduces, establish whether this same mm has a non-anonymous huge PMD and
actually reaches `__split_huge_pmd_locked`, with folio classification captured
before the last put. Absence of the required path rules out this mechanism for
that reproduction. A stack showing only final mm destruction is insufficient.
The inspected stable hunk is mechanically small and addresses the same old
sequence, making a source backport plausible; it has not been applied, built or
validated, and is not recommended as the current-row fix without trigger evidence.

## 2. PUD-leaf mremap loses device-DAX accounting — trigger mismatch

**Authoritative change:** stable
[`0cd3154f7137cfc768d0af9aee333bf5f875705e`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=0cd3154f7137cfc768d0af9aee333bf5f875705e),
upstream
[`440c8779757f09f290770b1d361dc1516a9d0b3e`](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=440c8779757f09f290770b1d361dc1516a9d0b3e),
`mm/mremap: fix moving PUD leaves`. The commit explicitly connects dropped PUD
entries to device-DAX folio-reference/mapcount/RSS leaks and `Bad rss-counter
state` on exit.

**Range/source evidence:** first following stable release is 6.12.119, release
commit `e2e4b92c2b2a3ae78423cb343951cb5d2241b405`; fix is in selected 6.12.120.
Pinned .48 has the unconditional `pud_none_or_clear_bad(pud)` in
`mm/mremap.c:get_old_pud` that the patch guards, and lacks the fix by ancestry.
The selected .120 source contains the guard and fix. However, the message says
the device-DAX RSS-leak effect additionally depends on `aed877c2b4257`
(`device/dax: properly refcount device dax pages when mapping`). That prerequisite's
applicability to .48 was not established; presence of the older bad PUD handling
alone does not prove the same RSS consequence on .48.

**Mechanism and trigger:** moving a huge PUD leaf through `mremap` can clear it
as though it were a bad page-table entry; lost mappings then escape normal
reference/RSS subtraction. The fix accepts PUD leaves, moves them whole where
possible, and otherwise splits/unmaps with accounting. It requires a PUD-sized
mapping, particularly device-DAX for the stated RSS failure, and the relevant
`mremap` path.

**Counterevidence / discriminator:** the failing VM has no declared extra DAX
device, the fixture has no device-DAX mapping or huge-PUD remap operation, and
the captured config has `CONFIG_ZONE_DEVICE` unset. A PUD-sized accounting loss
also poorly matches +11 base pages. This is a warning-text match with missing
trigger/prerequisite evidence, not a practical current-failure candidate.
Only demonstrated device-DAX/PUD mapping plus the relevant `mremap` calls would
justify revisiting it. Its small `get_old_pud`/`move_page_tables` hunk is a possible
source backport for a separately established affected case; no applicability or
backport validation was done for this row.

## Attractive textual matches rejected

- Stable `6346bbe3dfa8b716d977b1ff56f32b286bbc3973`, upstream
  `5898aa8f9a0b42fe1f65c7364010ab15ec5c38bf`, changes OOM task selection/dumps to
  precise RSS sums. C's final-mm check already sums the per-CPU counters. This
  reader-accuracy correction cannot repair that nonzero final accounting sum.
- Stable `b07fc09a226c7f059e27e7263a59bba47682d095`, upstream
  `079c24d5690262e83ee476e2a548e416f3237511`, corrects the `rss_stat` trace event's
  `curr` label when a kernel thread borrows an mm. It changes trace attribution,
  not the RSS counters; it matters when interpreting future traces, not as this
  warning's fix.
- Stable `7030046a9b4de8199a3cbc3de20366d95dce2142`, upstream
  `2b12d06c37fd3a394376f42f026a7478d826ed63`, prevents an installed uprobe PTE
  from being overwritten during a specific sequence of file mappings and
  `mremap`/VMA merges. Its reported residual is `MM_ANONPAGES val:1`, from the
  uprobe's anonymous breakpoint page, and the fixture does not install uprobes
  or implement that remap sequence. It is not evidence for the observed file
  residual just because both messages begin `Bad rss-counter state`.

## Stop and remaining evidence gap

The bounded result is negative for a well-matched source fix, not proof that
the old kernel is bug-free. No candidate identifies the affected task/mm,
faulting update or required trigger in the failing artifact. Kernel age,
candidate inclusion in a later point release, and an unrelated green row cannot
supply that evidence. Present the controlled diagnostic path to the user before
execution, preserving the original failure condition. A later source fix needs
attribution and validation rather than another warning filter.

Only this note was written. No builds, Nix evaluation, tests, reproduction,
patch application, product/index/Git mutation, remote CI action or new runtime
was performed. The pending supplemental source scan was stopped and its process
completion reconciled at the lead's stopping instruction. Package F is complete
within the bounded search; G owns concrete runtime/input planning and architect0
owns synthesis.
