# Diagnostic packet: terminal owned-root cleanup

Root accepted the preparation packet as terminal/refused for execution and
explicitly released only its recorded GC-root cleanup. Cleanup completed
2026-11-30T07:38:02.997803+00:00; execution capacity
is available. No active package root remains.

All **43 recorded package anchor links** under
`/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.image-copy-preparation.cb9okhs5/roots/` were revalidated against their recorded inode/device/target,
checked for owned-process dependence and removed individually. The root
directory is now empty, and every recorded anchor link is absent.
No store path, raw artifact, source or unrelated root was deleted. No GC,
fetch, build, evaluation, remote operation or lifecycle action ran.

There are **39 root-owned Nix indirect registration symlinks** remaining under
`/nix/var/nix/gcroots/auto`. Each still points to one of the now-absent anchors;
all are dangling/inactive, with zero active owned GC roots. Local `sudo -n`
refused with `a password is required` before the scoped privileged operation
executed, so these daemon-owned registry links were not removed. This physical
registry residue is reported rather than claiming every daemon entry is absent.
Root owns any separately privileged exact-entry disposition.

All earlier Nix evaluation/substitution/fake-fixture command sessions were
joined. The immediate pre-removal user-visible commandline/cwd/FD scan found no
packet references; privileged FD inspection was unavailable and 679 inaccessible
FD directories are recorded, not claimed inspected. No actual image build or
owned Nix builder ever ran in this package. Both cleanup calls are terminal:
`1b997e` is the pre-mutation sudo refusal; `36519a` is successful anchor cleanup.
No watcher, owned tool session or long operation remains running.

Exact per-link validation/removal and inactive registry details:
`/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.image-copy-preparation.cb9okhs5/owned-root-cleanup-final.json`, SHA256
`6d532ce30ee4c6ff9face67fc431729e0ab9ef2062aa68762ff95d48d67fec0b`.
The plan, permission refusal and per-anchor progress receipts remain alongside
it. The accepted preparation report and its original artifact/hash records were
preserved; this terminal receipt supersedes only their earlier root-retention
status. The external diagnostic was never executed.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
