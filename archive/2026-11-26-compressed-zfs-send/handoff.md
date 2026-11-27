# Compressed ZFS send status

Implemented, published, independently reviewed and locally verified. The OS CI
retry passed; the vpsAdmin full run's only unrelated WebUI locale leak is fixed,
reviewed and proven by the exact focused VM batch. The user authorized merging
vpsAdminOS into `staging`, vpsAdmin into `master`, and then updating the
`staging`/`os-staging` configuration channels. All three integrations are now
complete: vpsAdminOS `staging` is `39d2ebdac`, vpsAdmin `master` is
`6c45b87ab`, and vpsfree-cz-configuration `master` is `9b0e2f211`. No
deployment, activation, or session lifecycle action was requested. Keep the
session open.

## Delivered behavior

- osctld and vpsAdmin node daemon default `zfs.send.compressed` to true and pass
  that boolean to every owned data-send constructor/direct download. Explicit
  false disables future compressed streams. Existing properties/large blocks/
  snapshot selection, gzip/auto semantics and persistent logs/protocols preserved.
- Existing structured JSON/YAML/freeform Nix settings provide opt-out; no raw flag
  list or speculative settings framework. Shared libosctl defaults and excluded
  standalone image/converter/znapzend behavior remain unchanged.
- vpsAdmin rejected configuration reload retains prior effective config and
  skips success callbacks, including preserving a false compression opt-out.
- New `zfs/send-recv` tests same/different ashifts9/12, compressed/uncompressed,
  full/incremental receive-resend chains, exact bytes/SHA256/manifests after cold
  reopen and actual #12762 compressed-block shape. Existing vpsAdmin storage
  scenarios now compare received/restored/downloaded contents.

Operator opt-out:

```nix
osctld.settings.zfs.send.compressed = false;
vpsadmin.nodectld.settings.zfs.send.compressed = false;
```

## Exact published branches and checks

All three repositories retain feature branch
`2026-11-26-compressed-zfs-send`, equal to their integrated defaults:

- vpsAdminOS `3e12206ba49afd839ecdffce4d20219ed1fd8d6e` ->
  `39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39` (policy `5250c7eb` and
  regression `39d2ebda`).
- vpsAdmin `991c455b1d515886642e680939fc2a5db8d39e87` ->
  `6c45b87ab4f1934f90f0575f58e1149e72c8f0b6` (policy `6225e41f`,
  integrity tests `a000b85c`, and WebUI locale isolation `6c45b87a`).
- vpsfree-cz-configuration
  `3ddf5487d02398c90a5c2e462b380050ac24710e` ->
  `9b0e2f2112520ec608baf0040f26a30ba7627f2d` (both staging OS roles
  at `39d2ebda`, staging vpsAdmin at `6c45b87a`).

Quick specs OS90/0 plus library16/0; vpsAdmin33/0 plus targeted rejected-reload15/0.
Required formatting/hooks pass. Independent original/follow-up review findings
resolved, coherent final histories/no migrations/no dependency updates. Source
receipts/old-new consolidation and exact input graphs are in linked owner evidence.

Raw final-head regression **passes8/8**,32 sends,288 content verifies,32 cold
reimports,8 clean scrubs and full/incremental actual trigger metadata. Runtime
677.84s, exit0. OS image fetch passes6/6, local transfer11/11 and both remote
send/receive scripts pass (895.83s, exit0, guests quiescent). vpsAdmin local
backup passes6/6 and full download1/1; final P3 remote backup4/4, remote restore4/4
and incremental download1/1 also pass. All five vpsAdmin scenarios (16 examples)
compare actual received/restored contents. P3 exit0,2856.57s; no owned guests remain.
Interrupted outer batches are not claimed as clean passes; successful component
results and exact inputs are preserved in owner evidence.

The CI-exposed WebUI locale leak is fixed at the owning localized test. A
general+architecture affected review found no issues. The focused four-script
VM batch passed1/1 in3889.68s: storage-backup-export restored English, and the
strict networking/DNS login passed afterward. The exact head is published.

At the user's request, all eight persistent team members now use
`gpt-daybreak-blue-latest` with their existing xhigh effort, roles and access.
Earlier reviews retain their original reviewer/model provenance.

## Integration status and remaining limits

All targeted local checks are complete. Fresh remote reads prove every retained
feature ref equals its intended default at the exact heads above. No source
change followed the accepted review or narrow fixes.
Earlier interrupted/path-limit/duplicate attempts remain historical evidence;
only authoritative successful components are reused. Actual source, lock graph,
prepared JSON, systems/kernel/ZFS paths and quiescence are in owner receipts.
The vpsAdmin artifacts identify the frozen system/kernel/ZFS package closures
but do not separately print the loaded ZFS kernel-module version; no extra run
was made to fill that metadata field.

OS CI is green. Run45907615526 attempt1 failed
before any guest during unchanged kernel-source downloads (GitHub HTTP429/502,
111 selected/zero executed); exact-head failed-job attempt2 completed successfully
under its durable runtime observer. vpsAdmin run45905000812 attempt1 passed all
five changed storage scenarios but exposed deterministic WebUI locale-state
leakage. Its unchanged attempt2 was canceled while queued rather than accepted
as corrective verification. The fix is independently reviewed and proven by the
exact focused four-script VM pass. A fresh broad CI run was informational rather
than an integration gate; per the user, no further CI wait was required. OS
livepatch qualification45907615699 and vpsAdmin lint/daemon-spec workflows
succeeded. See exact receipts in state/owner evidence.

vpsAdminOS `staging` now equals
`39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39`; vpsAdmin `master` now equals
`6c45b87ab4f1934f90f0575f58e1149e72c8f0b6`. Both integrations were
fast-forward-only with hook-enabled SSH pushes, exact remote proof and released
repository claims. vpsfree-cz-configuration `master` and its retained feature
ref now equal `9b0e2f2112520ec608baf0040f26a30ba7627f2d`; the generated lock
updates passed review and the focused two-node staging build, then were
fast-forwarded and pushed under a third released claim. The broad os-staging
consumer build was stopped as unrelated oververification and is not a gate.
Nothing is deployed; keep the session open.

Receiver ZFS versions/pool features still gate any later rollout, particularly
external download consumers. False affects future streams, not existing artifacts.
No fleet-wide compatibility or deployment result inferred from local tests.

See [state](state.md), [design](design.md), [review](final-review.md),
[follow-up review](final-review-followup.md), [OS evidence](os-policy-evidence.md),
[regression evidence](zfs-test-evidence.md), [vpsAdmin evidence](vpsadmin-policy-evidence.md),
[configuration evidence](configuration-evidence.md), and
[integration evidence](integration-evidence.md).

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-compressed-zfs-send/
