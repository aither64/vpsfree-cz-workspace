# Final registered workflow selection

| Private flow | Head | Tree | Immediate parent |
| --- | --- | --- | --- |
| A/B | `a38c6c91774c6f46be830f1a5dd56449d4a828f2` | `508fd7152b9d6b503efd395d712f3dfa1fddd1a9` | `a00dabfe6a569c083e6344ba64a5caefbf16dd17` |
| C | `df4de6d71856e6b279d0da9dd069529cfbe2998b` | `c5b247be6866012c77bb21a806ff98711de39433` | `813280edb539b0f6a87843831977abdc99cd5257` |

Both private heads change one SHA in
`test/snajpagent-cutover-proof/select.nix`. The output is byte-identical
in both copies and has SHA-256
`55e9fd92f723ee6299e917282730b9ec034bd9cd8ab29d64c4e97c467ac77927`.
The two pin patches have SHA-256
`59cddd1cf08a0a995070fe33584db5d53db98a3a3a51fa23caa0d8f213ce1141`.
The committed selectors parse under Nix 2.34.9. Reversing the SHA
substitution reproduces the parent files byte for byte. Git whitespace
and clean-checkout checks passed. The earlier saved refs are intact.
The direct parents also have exact local refs
`refs/fixture-evidence/paired-installed-a00dabfe` and
`refs/fixture-evidence/paired-installed-813280ed` in their respective
fixture repositories.

The native input is the published managed-branch
`a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc`, tree
`dd118c0987df7c1a95857062c9b2bcc3e34fd53f`. The selector still asserts
shared composer `d92a1865c4458b8a2949924f7c433ab298632589`, exact
portal and native identities, matching native package revision and the
original Team catalog hash. It uses the same package and guest selection
with the managed-session menu and test modes recorded by each fixture.
No tracked publisher, catalog, lockfile, app source or test body was
edited for these pins.

## Changes since the earlier installed handoff

The full private review deltas from A/B `df02014e` and C `d594b2e6`
are `ab.since-release.patch` and `c.since-release.patch` under
`/tmp/sj-registered-select.U3V1Ibr4`. The matching commit lists in that
directory preserve the separate A/B and C ancestry. Only the following
fixture changes follow the earlier release in either lane.

| A/B | C | Effect |
| --- | --- | --- |
| `7b45c057` | `44685945` | Bind the corrected shared composer revision. |
| `ba2bf062` | `ab2f0c8c` | Keep one full HTTPS/browser prerequisite and retain later TLS and services readiness, offline provisioning and all cutover checks. Remove repeated generic smoke and the separable synthetic guard controls from the installed path. |
| `eafadfea`, `175d1241` | `dd6e332a`, `de0392d1` | Add bounded timings and response stage diagnostics. Give only the initial alias navigation 60 seconds; retain real redirect, canonical response, DOM and URL assertions. |
| `b4ba6d4c` | `ff48034f` | Keep the 20-second 202 check and 40-second marker, then observe the same original browser request with a 120-second passive Ready window. Stop cutover triggers before the serial fence setup. Preserve original and final worker identity samples and strict drain and lock predicates. Retain the first failed phase and safe service evidence. |
| `4e556402` | `7757f6ae` | Match the exact operator input and ordinary synthetic key occurrence after recognizing only the reserved native host envelope. Emit the synthetic-key echo while preserving provider tuple, traffic counts, request order and masked rows. |
| `a00dabfe` | `813280ed` | At existing pre-teardown failure capture, distinguish the original supervisor attempt's closed status and safe booleans. Cross-check staged scope and frozen snapshot metadata. |
| `a38c6c91` | `df4de6d7` | Select the corrected native revision. |

A/B retains fixed New, the original CLI handback and browser Send,
Files and Resources, settled Stop, Team/Report, Communication and IRC
between the two synthetic peers, and the untouched-successor
Archive, cold read, Revive and Delete path. The rollback assertion
continues to prove general refusal. C remains a distinct fixed
registration and fresh selectable owner using offline synthetic
enrollment and loopback gateway only. Settings checks the original
Save receipt and low-to-medium change across a new Send. Automation
checks the existing independent policy grant with goal creation
refused. These two fixture flows have no new assertions in the pin
commits. A separate [paired package probe](fork-paired-check.md) adds the
post-Resume objective assertion on its paused copied goal. The
[native record](native-upstream.md) covers restored fields, queue
protection, rich continuation and the cold-only annotation control.

## Candidate assembly and execution boundary

The assembly owner supplied clean candidate portal
`c134310cc242065bee2dc2d76490be1210ec71e3`, tree
`ca8f708115e461b262ff999f1feef7cc3cb3f11b`. Joined checks and release
were pending at correspondence. It includes the paired test once,
plus the progress, enrollment and creation-custody fixes. Production
Go and `libexec/dev-session` differ from the earlier app. The assets,
Go module files and flake locks retain their previous bytes. Use the
explicit nested qualified native override because the default portal
native lock remains distinct. After the approved exact portal release,
match the observer to that embedded application once and verify its
root and toolchain. Both flows can then share one qualified app with
separate verified output links after the lead releases execution.

The earlier installed run reached original fixed input proof before a
404 and synthetic gateway refusals in A/B. C remained at WorkerIssued
with a progress 503. Offline gateway controls and the isolated mixed
owner startup narrow those failures, but the prior VM had no new
supervisor-attempt diagnostic. The later browser workflows and actual
combined host lifecycle still need the scheduled installed check.
This step parsed and compared sources only. It performed no observer,
package or VM realization and no site selection. The eight earlier
registered outputs remain rooted through their final consumers.
The previous caller and overlays retain their original provenance.

[Workspace](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-snajpagent-portal-integration/)
