# Independent native-artifact provenance review

Reviewer0 reported PASS with **no Blocking, Important or Advisory findings** for
this affected boundary. Full report is retained in the lead conversation; this
record supplements [review.md](review.md), [review-corrections.md](review-corrections.md)
and [review-verification-boundary.md](review-verification-boundary.md). It is
source/provenance acceptance, not execution or merge/deploy/lifecycle approval.
Packet: [review-packet.md](review-packet.md).

Reviewer: retained purpose=review/read_only, gpt-6.1-sol/xhigh, thread
`01a23733-d37f-74d2-9243-b19659110cb5`; identity/roster verified, both environment
markers absent in reviewer shell. Lanes general, architecture, scope, risk/native
provenance. Direct read-only source/history/evidence/artifact inspection; no
nested agents, edits, tests/builds/native/browser execution or Git/lifecycle action.

## Findings and verification boundary

- Exact79dd..1be4 delta: only naming_runtime_integration_test.go4+/4-, fixed
  native expected SHA and adjacent provenance comment. Executable validation
  still compares the manifest against an independently fixed expected constant,
  verifies actual selected/opened native image identity and regular-file/hash
  guards. Existing synthetic correct/wrong digest, nonregular/missing and foreign
  equal-content identity cases remain; owner compile/image tests retain scope.
- Reviewer directly hashed/stat'ed rawk54 and assembled33v native images: ELF,
  508267040 bytes,0555, fixed SHA256
  `7b396f7f81860a63bf7da45a67328b3ba61c9796f38efd05ba8ce8738c201dbe`.
  These are native images, not wrapper scripts. Existing pinned llm-agents
  e1a90/source06gr/version0.172.0 and daemon-nix-store.patch remain selected;
  patch SHA5956d86812387d67a377a853e1939f90f4fdf886440ed80b2326e43c99d4cc1a.
  Old mergedc826667d/f73 is historical custom-artifact provenance, not another
  allowed current image. No package/dependency upgrade or local native override.
- Recipe606d->d48d changes only the exact expected native assertion. All strict
  source/head/resource/policy/ELF/native/digest/ancestry/network guards remain.
  No allowlist, submitted-manifest-derived expectation or version-only bypass.
  Single-name manifest selector reuses nodes.machine.virtualisation.additionalPaths
  and asserts one match. Manifest dependencies contain package/fixture/heads/
  stdenv/Bash/Python, no VM/driver. No new output/harness/registry/interface.
- Fixed expectation/comment plus existing constituent selection are proportionate.
  Native600s/guest660s plus reporting tail and Chromium10m limits unchanged.
  No product/Pi correction or automatic further timeout increase.

Reviewer independently checked these bindings:

| Input | SHA256 |
| --- | --- |
| final graph | b423f8485324d5f9b02fd14ad9c4e9c45f7e3ecb582b37bd19a6821987fee3cd |
| recipe | d48d7e0f3e37fd81686845eeebcd59133bed168a641b1cad0e427e831570076f |
| heads | 5f9d6925f5b14f31b8ffb0329799d12d2afdd8e733ffe69bd359b59a1eb42ee5 |
| launch | 69438f5accf02ce38b9a268384db786e92e4dada1d7d375e860fe127ff0f7012 |
| fixture source | 8318d08ce9210b1247368b52fbab3c9a431008ecf1ef60a8a522449a04347741 |

## Complete reviewed ranges and provenance

| Repository | Base | Head |
| --- | --- | --- |
| CW | 3360e1bc6b8a56f1fcb5b235c4498dde6bad863c | e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd |
| DW | 4e996b25b662259cc01f4469579bfbaceb1b9054 | 1be4dac9573d41b694e4f9cc25a38102953bba44 |
| Workspace | c9dcced13dbc5337ddc523a05b2bee5f8e556c20 | cf9e4c0296eaa59145a427d45a418a14f74df29d |
| Configuration | 47f7307f98d640dba8627b86bb09cc65a1c2b302 | 6626534d793c4d36ec7b3b07e185037f783c2a5f |

Complete final history/parents/merge bases/clean status reviewed. CW one unchanged
interface commit; DW unchanged coreab7a23b9 plus amended separate native fixture,
113paths/8418 additions/684 deletions. Native patch intentionally differs from
79dd/be3: old SHA0edb288e568ba525d887e0eba8c4c0d2fbd971ed2b2b0d404fbbe7296e915e9f,
finald882ba1ef8ca96637a8568d6ca28cf07b32e75a622a108ccdfa96fe04942ba84.
Reviewer independently reproduced them; no false identical-patch claim.

Workspace policy51feab2f remains equivalent plus one final nested-runtime pin;
baseline07b..c9d changes tracking/archive only. Configuration contains one final
pin on fresh47f. Its77f..47f baseline has exactly two disclosed scheduled upstream
commits changing five vpsAdmin/vpsAdminOS nodes. Accounting for these upstream
changes leaves only selected DW changed from prior feature graph; workspace only
selected DW changes; DW old79dd lock identical. CW/vendor/native/Pi/policy and
own graph topology/follows/siblings preserved. Three logical pin streams remain
consolidated; no obsolete approach/fixup/redundant intermediate pin remains.

No new migration/SQL/persisted format/marker/capability or migration path. Original
provider4/fork2/manifest7/binding4/authority4/retry3 lineage, supported legacy
readers/recovery and forward restrictions remain unchanged. New feature formats
remain unmerged/unreleased/undeployed; no transitional branch-only migration.

Owning fixture provenance comment is the smallest lasting documentation update.
Old custom artifact/recipe/failure records remain session history; recipe/launch/
graph remain ignored operation inputs. Prior owning documentation and recovery
placement conclusions stand, no lost prerequisite/retired path/user-facing prose.

## Actual execution evidence and remaining limits

Final1be4 Check46975294574 attempt1 SUCCESS supplied by runtime owner. Reviewer
independently checked actual successful Essential log/hash, source-package target,
1yya drv/bcvk source/gkiq output and completed full phase4m28s, web217.985s, exact
reuse receiptdbffb9fff4a6e8a07ffcc8e11e41bb770c7ac89ada4f82a62ff8a93525377ad0.
This supports final maintained-source acceptance without duplicate execution.
Creation143800903260 also succeeded; extended dispatch-only jobs skipped.

At review completion final composition/host/manifest/native/Chromium were UNRUN;
old79dd outputs differ and cannot replace them. Predicted manifest/fixture paths
are not build receipts. Root retains monitored execution/acceptance/effects;
owners retain fixes. Native metadata/synthetic guards do not prove scheduler/native
acceptance or live subscription Blue entitlement. Historical Pi contention
holder/cause remains unknown; new green CI is execution success, not proof fixed.
No merge/deploy/profile/lifecycle approval follows.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
