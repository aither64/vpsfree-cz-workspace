# Current staging versus the transition candidate

The single SSH staging-only fetch authenticated
`f07dfccace52119c46da1981bddf4d8777692a1c` (committed2026-12-09 16:09:24UTC).
The tracking ref already had this value. Fetch exited0 and the window was
released18:32:14.522382UTC; all calls joined. Other refs, bare config and
FETCH_HEAD stayed unchanged.

Our base28f31 is8commits behind staging, with129 changed paths (+945/-1148).
The merge-base of staging and reviewed transition5cc is28f31. Published88 and
local candidates have not incorporated this upstream delta.

Main `ci.yml` itself has no diff. Its existing runner now defaults to descending
parent scheduling costs with random ties. Calibrated costs reduce long-tail
queueing; kernel umbrella selection replaces8 duplicate split scripts. Two old
impermanence cgroup variants and the12-script NixOS persistence-upgrade parent
are retired. Saved commit messages also describe halving the two CPU-view
VMs' local RAM reservations and removing96 repeated NFS cycle attaches. Those
latter code-level details were not separately inspected within this bound.
No runtime improvement or fresh total CI inventory was measured.

Inputs do change: nixpkgsUnstable moves c55530517→f13cc2263, the test-runner and
constructor export scheduling metadata, and generic livepatch workload startup
now captures bounded state and keeps the primary exception before cleanup.
Discovery/qualification triggers drop the retired impermanence fixture; the
compatibility map drops its unselected split misc-attrs exclusion while keeping
the umbrella exclusion. No kernel/catalog/livepatch-producer/payload path occurs
in the complete delta. The owning insertion test file is unchanged upstream;
startup evidence is not an observed fix for the Intel insertion/channel timeout.

The native/source-read deadline is closed. One further optional context pass
stopped at its local120s guard before launching any Git command; no retry or
extension. All complete inventories and inspected source diffs are saved.
[Final receipt](final-receipt.json) contains8full commit identities, the129-path
inventory, argv/times/raw hashes and exact read limits. Root/D own staging
refresh/reuse and the Intel verification decision. Arch99 and crash12 remain
separate candidates; no rebase, check, CI or runtime operation was performed.

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-kernel-build-toolchains/)
