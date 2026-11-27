# 2026-11-26-compressed-zfs-send

## Goal

I'd like to enable compressed zfs send in vpsadminos and vpsadmin by default. there were some zfs bugs in the past that made us avoid it, but now we're transferring needlessly large data and lose time decompressing/compressing. so essentially enable the `-c` switch on `zfs send`. handle all occurrences in vpsadminos/vpsadmin, so ct sends, backups, etc.

I wonder if it would be possible to make it easier to toggle this and possible other settings in the future using configuration rather than modifying code.

Investigate and suggest a solution.

### Latest requested deliverable

Create an implementation plan only, narrowed to osctl and vpsAdmin. Exclude
znapzend; standalone image/converter work is outside the current scope. User
identifies the historical bug as https://github.com/openzfs/zfs/issues/12762.
Plan an integration regression in vpsAdminOS with compression on/off and both
same/different pool ashifts, exact received content/checksum verification, and
the original two-send trigger (receive then resend, not only full/incremental).
User-selected test name: `zfs/send-recv`, file `tests/suite/zfs/send-recv.nix`.

## Affected repositories

- vpsadminos: osctl/osctld container send/copy/migration/export, shared libosctl
  construction and a focused ZFS integration regression.
- vpsadmin: node dataset transfer, backup and restore paths and configuration modules.
- Local OpenZFS references may be read to resolve stream compatibility; no ZFS changes.

## Approach

Implementation planning only. Reuse accepted source inventories, narrow the
proposal, identify exact #12762 fix and regression trigger, and publish a concrete
code/config/docs/check plan. No application edits, new worktrees, tests or deployments.

| Package | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| vpsAdminOS send/config inventory | implementer0 | Complete operation/flag map, source references, config choices and gaps | Accepted; [findings](vpsadminos-findings.md) |
| vpsAdmin send/config inventory | implementer1 | Complete operation/flag map, source references, config choices and gaps | Accepted; [findings](vpsadmin-findings.md) |
| Original cross-project proposal | architect0 | Minimal proposal and compatibility | Accepted; superseded scope now being revised |
| Narrowed implementation plan | architect0 | osctl/vpsAdmin scope, exact bug/fix, implementation packages, integration regression and check order | Accepted; [implementation plan](design.md) |
| Regression test design | implementer0 | Same/different ashifts, compression on/off, independent byte/hash oracles, two-send chain tied to #12762 | Accepted; [test brief](zfs-test-plan.md) |

Other retained members remain unassigned; no independent review is required for
investigation/findings alone. Lead owns scope, acceptance and tracking.

## Decisions

- Preserve the session's saved delegated_5 roster/settings; use only two independent
  repository surveys plus the retained design owner for this investigation.
- Prefer repository-native configuration; determine semantics from source before
  choosing specific option names or allowing arbitrary flags.
- Historical bug identified by user as OpenZFS #12762; bind fix and regression
  to its actual trigger, rather than an unrelated compressed-send concern.
- Proposed configuration shape: daemon `zfs.send.compressed` boolean default true,
  separately applied by osctld and nodectld. Exclude znapzend and standalone
  image/converter features; assess shared-library default effects explicitly.
- Keep current operation-specific flags and archive gzip behavior. No arbitrary
  flag list, API/schema/protocol change, or persisted transfer-option addition.
- Keep shared libosctl defaults unchanged and pass daemon policy explicitly at
  osctl/vpsAdmin call sites, avoiding standalone-tool behavior changes.
- Exact #12762 fix is 376027331d7edaf0bb7bd146f2f087108b7eeac5, included in
  inspected stable ZFS. Earlier c634320e is the reported regression trigger,
  not the fix; the revised design supersedes that earlier characterization.

## Compatibility and deployment

Assess compressed stream receiver/pool features, all send modes including estimates
and resume, persisted send state and mixed-version operation. Distinguish disabling
future compression from restoring streams already produced with compressed blocks.
No integration/deployment is authorized or planned for this investigation.

## Documentation

Readers: maintainers choosing implementation and operators needing an escape hatch.
Current findings and proposal belong in this session's findings files and design.md.
An implementation should document enduring option semantics in each owning project;
concrete rollout receipts remain session records.

## Testing plan

Read-only source/issue and bounded history inspection now. Plan focused config/argv
checks and real full/incremental receive integrity checks. Regression matrix must
cover 9->9, 12->12, 9->12 and 12->9 with compressed/uncompressed streams, plus
two-send forwarding sequences matching #12762. Compare against independent known
fixture contents/checksums after every receive, including persistent/cold reads;
command success or clean scrub alone is insufficient. No tests run in planning.
