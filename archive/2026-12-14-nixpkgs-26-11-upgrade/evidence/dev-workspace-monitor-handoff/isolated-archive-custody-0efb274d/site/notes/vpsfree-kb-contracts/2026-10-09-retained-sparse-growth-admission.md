# Require evidence before reserving retained disk growth

Count retained growth only for a documented reservation or active writer whose
remaining writes overlap the verifier on the same filesystem. Record the owner,
workload, host and device, time window, current evidence and basis for the
remaining incremental bytes. With no overlapping commitment, use zero. Resolve
known overlaps of unknown size before starting, or schedule the work separately.
Apparent image lengths describe theoretical growth. Allocated blocks already
reduce measured free space, so count incremental bytes once per filesystem.
See [Verification and limits](https://github.com/vpsfreecz/vpsfree-kb-contracts/blob/d74ee2f74755565196630e23794e920821d010f2/cluster/runtime-contract.md#verification-and-limits)
for the verifier's storage admission contract.

The October 2026 assessment covered two retained runs and both isolation roots.
It assumed approximately 64 GiB of potential growth in their tanks. The prior
48 GiB allowance covered the two earlier tanks and a 16 GiB host reserve. The
revised assessment assumed about 80 GiB of protected reserve and 92 GiB of new
campaign output growth. With 166.55 GiB measured free, that assessment refused
admission before builder headroom was added. State, store and daemon scratch
shared one filesystem, which the assessment counted once.

Assess package-only preparation for a small wrapper plan separately from guest
construction. Keep builder scratch unknown until concrete evidence bounds it.
Download and NAR sizes measure transfers or store contents. Seek additional
measured capacity or a separate owned disk-backed filesystem. Keep foreign or
uncertain state intact. Count cleanup savings only with explicit cleanup
authority and verified completion for the owned resources.

The [original receipt](../../archive/2026-10-05-network-ipv4-left-counter/finish-direct-capacity-blocker5.json)
was recorded at `work/2026-10-05-network-ipv4-left-counter/finish-direct-capacity-blocker5.json`.
