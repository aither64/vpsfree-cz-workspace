# Archive recovery results

## Causes and corrections

- Browser readiness applied a 30-second budget to filesystem checks that took
  37.6 and 57.0 seconds on the affected sessions. Filesystem work now has no
  aggregate deadline; cancellation terminates and joins it, and native checks
  retain independent bounded budgets.
- Pi shutdown returned a valid asynchronous stopping observation. Retirement
  now observes the original runtime/boot/invocation/cgroup until terminal state
  and a fresh drain proof, with a three-minute native limit and no duplicate Stop.
- A live CLI test revealed that portal-discovered archive receipts have a
  journal target without a browser confirmation target. Validation now uses
  that captured journal target only with the original live journal, exact root
  and matching immutable evidence; browser receipts retain their original path.
- The large Codex session has 87 retained verification operations. The 30-second
  monitor retirement batch expired twice, reaching 40 and 51 retired operations.
  The archive action now uses the three-minute native retirement budget.

## Verification

Focused regression checks and independent reviews passed. The full Ruby and VM
archive lifecycle batch passed for the main repair (VM 1823.67 seconds). The
receipt and monitor corrections passed their focused checks and CI, with live
original-journal recovery providing their final operational validation.

All four original archives completed through their original operation journals:

| Session | Final result |
| --- | --- |
| 2026-11-08-codex-version-update | Archived, native/runtime retired, tracking synced |
| 2026-11-18-livepatch-backport-process | Archived, native/runtime retired, tracking synced |
| 2026-11-29-worker-monitor-visibility | Archived, native/runtime retired, tracking synced |
| 2026-11-22-pi-provider-fallback | Archived, Pi runtime retired, tracking synced |

No original work or worktree directory remains. No archive journal remains in
the workspace. The final Codex browser receipt reconciled to complete under its
original ID; no state file was edited to claim success.

Final exact merged heads are runtime 68a6b94a20a4f35639b66b49f11ae20ebc959a06,
configuration 8912a195f9f18a02a41d5c6af4db67ea80f91fd4, and workspace
022f17b708845bd3216189e86f56f96899dbd59c. The final archive patches rebased
unchanged over a concurrent team-assignment fix; see the review packet.
Independent review, focused checks, final CI and both Nix builds passed.
Final system generation is 2026-12-03--01-20-31; profile is
/nix/store/1yhvvp787icjd7ilf4si853kr212gc3r-dev-workspace-0.2.0.
Final activation and smoke conversation continuity passed. The smoke session
was rearchived and synced; the original automatic archive timer is active.
Aitherdev was released and its claim verified released.

Candidate recovery also needed to distinguish its verified executor from the
still-selected predecessor. Native helpers now use the candidate while explicit
CLI generation checks retain the real predecessor profile. The host lends its
existing transition descriptor to the modern archive executor, and communication
cleanup uses the predecessor helper with that admitted invocation. Real Ruby/Go
checks prove descriptor propagation and retention of the parent's exclusive lock.

Original receipts/journals and private recovery evidence were retained. No
receipt or journal was edited to claim success. The repair initiative remains
open after completion; user-requested archives are separate targets.
