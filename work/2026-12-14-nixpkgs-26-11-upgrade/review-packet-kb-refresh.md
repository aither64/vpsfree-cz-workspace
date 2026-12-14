# KB node refresh failure diagnostics

The [diagnostic brief](design.md#k-distinguish-node-refresh-failures) records the proven failure boundary. The first corrected-capacity smoke built and booted both guests, then failed in the node's refresh SSH call. The stopped services disk's journal proved both guests' attestation and the seed query succeeded. The exact failing refresh predicate remains unknown. Ordinary stop and service retirement completed.

## Complete branch

The worktree is `worktrees/2026-12-14-nixpkgs-26-11-upgrade/vpsfree-kb-contracts`. Canonical SSH master is `80dcb9796fe94d11136646cc951420aba860178b`.

- `e0b6bed521da0fef4c499ef431bada9a9c2b6b4b` qualifies the fixtures on 26.11. See the [fixture packet](review-packet-kb.md).
- `d74ee2f74755565196630e23794e920821d010f2` corrects capacity admission. See the [capacity packet](review-packet-kb-capacity.md).
- `e02a1879fc339124be27aecb5b87c5f15e1fe05d` reports the failing node refresh stage. It changes `cluster/lib/kb_runtime.rb`, `tools/test-runtime.rb` and `cluster/runtime-contract.md`.

The branch has no migrations or repeated pin stream. The lock keeps SHA-256 `14fb66dd2f1b9489b9c8c0a2045ad8cd253eed7e5427c169a5b1b1df086e7bff`. E and P use the older reviewed launcher. The extension forwards its exit and error message without parsing the message, so a diagnostic-only addition does not require a consumer pin refresh.

## Acceptance and verification

On failure of the fixed internal node refresh call, report native exit or signal and a single allowlisted failure stage. Retain the command and its sequence, polling counts, short-circuit and shell exit behavior, existing generic handling elsewhere and process ownership checks. Keep raw guest output, arguments and credentials private. Missing or ambiguous markers receive fixed generic detail. The brief failure explanation belongs in the runtime contract beside SSH discovery. It does not change the process for an earlier failed campaign.

Whole branch whitespace, pinned Ruby syntax and exact focused runtime tests passed, with 10 runs and 276 assertions. They execute the embedded refresh shell with isolated commands and cover startup steps, early failure, exhaustion, the latest failing predicate, pipeline semantics, eventual success, native signal, misleading markers, privacy canaries and unchanged generic/public SSH. The normal strict suite and a fresh exact-source runtime smoke still follow. The separate managed-page teardown failure uses OSVM's virtio shell and has independent evidence.

High risk because this is the public launcher's node refresh path. Retained reviewer0, Sol/xhigh, covers general, architecture, scope and risk. Verify proportionality, actual shell behavior, failure privacy and attribution, unchanged runtime and receipt semantics, consumer bounds, history and migration conclusions.
