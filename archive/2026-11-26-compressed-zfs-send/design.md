# Compressed ZFS send implementation plan

Accepted implementation brief, revised 2026-11-26 after the user narrowed scope
to **osctl and vpsAdmin**, identified OpenZFS issue #12762 and authorized
implementation. Prior planning packages are accepted/closed. Identity and
roster were reverified. The lead is releasing the packages below; architect0
retains design clarification only. Source/configuration integration authority
is recorded below; deployment remains unauthorized.

## Scope and settled contract

Enable `-c` by default for osctl operations implemented by osctld and for
vpsAdmin-owned dataset transfers, backups, restores and ZFS stream downloads.
Use typed **`zfs.send.compressed`, default true**, in each owning daemon's
existing config. All data sends for the named operations, including root and
descendant datasets and full/incremental stages, must honor its daemon's policy.
vpsAdmin CT transfers/copies delegate to osctld and use the osctld setting.

Operator opt-out through existing Nix settings:

```nix
osctld.settings.zfs.send.compressed = false;
vpsadmin.nodectld.settings.zfs.send.compressed = false;
```

Equivalent JSON (also valid YAML):
`{"zfs":{"send":{"compressed":false}}}`. Missing means true; explicit
boolean false stays false; reject invalid values rather than treating strings
such as `"false"` as enabled. Current `nodectl set config …=false` sends a string;
document YAML/Nix as the supported opt-out, without expanding the generic CLI
parser in this work. Sample policy once per fresh stream/download and retain it
for that stream's estimate and send.

**Scope containment:** standalone osctl-image and converter feature changes,
znapzend, other backup dependencies and pool upgrades are excluded. Keep
shared libosctl Stream/Exporter defaults unchanged; pass explicit daemon policy
at owned call sites. Image export's explicit false and converter's recorded
true/false/absent options must retain their existing behavior. Do not add global
library config loading. If a shared helper must change, prove its old explicit
and omitted-option callers remain compatible. Fix the inaccurate Stream default
comment only if touched. Future options get named fields when needed; arbitrary
flag strings and a new settings framework are out of scope.

Preserve each path's existing `-p`, `-L`, `-i`/`-I`, receive flags and transport.
Exporter and download streams remain without `-L`. Existing library estimates
already conditionally add `-c`; pass the same captured policy to estimation and
actual emission. Avoid an unrelated global estimator refactor; any necessary
shared adjustment must preserve standalone behavior and download no-`-L`
semantics. Keep existing outer compression behavior: download gzip stays gzip;
osctl export `auto` may omit gzip for already-compressed ZFS streams, while
explicit `gzip` and `off` retain their meanings. Archive formats remain readable
by existing importers subject to actual ZFS receiver support.

Complete immutable-source inventories are linked, not repeated:
[vpsadminos-findings.md](vpsadminos-findings.md) at OS staging
`ff3450aad138e00d3be0e8a6b875b396d54d9e66`, and
[vpsadmin-findings.md](vpsadmin-findings.md) at vpsAdmin master
`9e98d254277114535715353edfd5ddd77fab235e`. Its libosctl input is OS
`e9d55bada43c888ae91139d549d156a0831817de`. The old standalone/znapzend proposals
in those historical findings are superseded by this narrowed scope.

## Exact historical regression and required integration test

Read [issue #12762](https://github.com/openzfs/zfs/issues/12762), its comments
and [fix PR #12770](https://github.com/openzfs/zfs/pull/12770) via GitHub API.
The issue is specifically **A (ashift 9) → B/first (ashift 12) → B/second
(ashift 12)**, with both sends using `-c -L`. First-hop content appears correct;
the second hop can silently corrupt it, even with a clean scrub. This is not
merely a full send followed by an incremental send from the original source.

The bug misidentified compressed blocks when receive-side padding made physical
and logical sizes equal. PR #12770 changes send-side compression detection to
use block-pointer metadata and actual compressed I/O. Its merged fix
`376027331d7edaf0bb7bd146f2f087108b7eeac5` is a proven ancestor of known stable
ZFS `481845fca6ae3f61ca2262c1a5693a58ae364650` (OS stable Linux 6.12.119),
rechecked with read-only `git merge-base --is-ancestor`. This establishes the
reported fix in that source, not live fleet safety or repair of old damage.
The earlier `c634320e…` change was identified by the report as the regression
trigger; it must not be described as the fix for #12762.

Implement the bounded test described in [zfs-test-plan.md](zfs-test-plan.md):

| Dimension | Required coverage |
| --- | --- |
| Pool ashifts | 9→9, 12→12, 9→12, 12→9; assert actual leaf ashifts |
| Stream encoding | Compressed `-c -L`, uncompressed `-L`; hold other flags fixed |
| Topology | Every case A→B/first→B/second; verify after each receive |
| Snapshots | Full two-hop chain, then source changes and incremental two-hop chain |
| Integrity oracle | Independent original bytes/manifests and SHA256; exact paths, sizes and contents after pool export/reimport; retain and verify base plus updated snapshots |

Eight examples, 32 sends, one standard VM and two disposable file-backed pools;
no extra Cartesian expansion. In the compressed 9→12 case, require proof that
first-receiver data includes an LZ4 block with `psize == lsize == 4096` before
its resend. Deterministic partially compressible 4KiB payloads target that
shape. Fixture calibration and exact `zdb` parsing are implementation-time
acceptance gaps, not reasons to skip the assertion. Intermediate receivers
must never become the oracle. Process success and scrub are supplemental;
actual data survival after cold reopening is mandatory. Do not build an old
buggy kernel just to demonstrate failure.

## Implementation packages and sequencing

The user authorized implementation and the lead is releasing these packages.
Relevant contracts above are settled; unknown deployed pins/features are rollout
gates, not blockers for independent source work. Owners use their verified saved
roles. The raw ZFS regression has no daemon-policy dependency, so its disjoint
source edits can proceed concurrently with both policy packages.

| Package / assigned owner | Owned files and deliverable | Acceptance / dependency |
| --- | --- | --- |
| OS policy / implementer0 | `osctld/lib/osctld/config.rb`; container `send_{rootfs,sync,state}.rb`, `local_transfer/base.rb`, `export.rb`; `container/dataset_builder.rb`; focused config/command specs; container send/export docs and config example | Explicit policy at every owned producer, including dormant public copy helper; default on/false respected; other flags, shared library defaults and persistent logs unchanged. No standalone CLI/image config changes. |
| OS regression / implementer2 | New `tests/suite/zfs/send-recv.nix`, `tests/all-tests.nix` registration and any small test-owned fixture under existing conventions | Independent of daemon policy; concurrent disjoint edits permitted. Follow linked test brief; all eight matrix cases, exact two-hop trigger and independent cold-read integrity assertions. No production fixture or kernel source changes. Wait for the lead's OS index/commit window before staging or committing. |
| vpsAdmin policy / implementer1 | `libnodectld/lib/nodectld/config.rb`, `zfs_stream.rb`, dataset `send.rb`, `local_send.rb`, `download_snapshot.rb` as needed for one captured boolean; focused specs; `docs/storage/{README,download}.md` | Wrapper and direct downloads default on and opt out; estimates share selected compression; outer gzip and existing download flags unchanged. No API/DB/signed transaction/client changes. Can develop independently against existing library option contract. |
| vpsAdmin payload checks / implementer1, following policy delivery | Existing `tests/suite/storage/{backup-full-incremental,backup-full-incremental-remote,rollback-from-remote-backup,snapshot-download-full-stream,snapshot-download-incremental-stream}.nix`; reuse existing test helpers | Lead-assigned test-only follow-up: independent known payloads must survive actual full/incremental backup receives, backup-only restoration, and downloaded stream receives. Preserve existing metadata assertions; no production/API/framework expansion. Commit and quick-check the delta, then obtain affected-lane review before VM execution. |

Each owner reports exact base/head, changed files, focused commands/results,
remaining gaps and no-migration/history conclusion. Implementer0 owns the first
OS staging/index/commit window; implementer2 waits before staging or committing,
then proceeds in the next window released by the lead. Implementer2 exclusively
owns the new test, its fixture and registration edits; OS policy edits remain
with implementer0. vpsAdmin runs independently. Technical
clarification goes directly between assigned owners; consequential scope or
contract changes go through lead. Package selected inputs before integration
verification; no dependency pin bump is assumed necessary merely to expose an
existing libosctl option.

## Compatibility and rollback

No transfer log, API, database or protocol schema change. Existing strict OS
transfer options reject unknown fields, so add none. Old queued vpsAdmin commands
and later CT stages use current daemon policy when constructing a fresh stream.
No ZFS token-resume path exists here. Keep ordinary snapshot-stage retry and
cancel/recovery behavior, and preserve byte/checksum identity for HTTP-resumed
existing downloads. No new per-operation persisted policy is needed.

Receivers/pools must support the compressed stream's algorithms, including
`lz4_compress` or `zstd_compress` where used. `-c` preserves on-disk compression
rather than recompressing received blocks to the destination's current setting.
Large blocks may still be decompressed/split in unchanged no-`-L` export paths.
Member-operated download receivers require documentation and the opt-out.

Roll out after checking actual sender/receiver ZFS versions and pool features;
configure false before source updates where compatibility is unproven. Existing
osctld protocol-version requirements remain. No simultaneous all-node update is
inherently required. Software/config rollback retains readable logs; false
restores uncompressed fresh sends. Existing downloaded artifacts and received
blocks are not rewritten, and older-kernel pool importability is not implied.

Unstable catalog pin `60536e063336cb5daaec84637297f738a399c44c` was absent from
local objects; no ancestry claim for it or uninspected deployed pins. Those
versions and external receivers remain validation gates. No deployment,
integration, pool feature enablement or recovery operation is authorized here.

## Checks and delivery order

1. In repository Nix environments, run focused existing config, stream, transfer
   and download/export specs: missing/true/false/invalid settings, correct `-c`
   construction, unchanged other flags, estimation policy, gzip/auto semantics,
   unchanged old persistent state and unaffected standalone callers. Run required
   formatting/hooks. Inspect/evaluate new VM test registration and syntax before
   any expensive VM run; fixture calibration is bounded to the new test.
2. Finish implementation and technical docs, commit all intended changes, pass
   quick checks, then obtain mandatory independent final review of full branches
   and the exact regression assertions. Review of the original policy commits
   does not cover the subsequently assigned vpsAdmin payload-check delta: after
   its commit and quick checks, obtain affected-lane review and reconcile the
   final intended heads before any VM test. No automatic review of this plan alone.
3. After review, run `./test-runner.sh test zfs/send-recv` under the
   required long-check monitoring workflow. Then targeted existing OS CT
   send/local-transfer/export-import and vpsAdmin full/incremental backup,
   restore and download scenarios with known content checks, selected to cover
   changed entry points. Do not rerun unrelated broad kernel suites. Stop and
   diagnose unexpected kernel builds under workspace verification rules.
4. Record exact source/input identities, command/results and runtime gaps. Any
   failure returns to its owner; calibrate fixture/preconditions before another
   expensive run. Final readiness and separately authorized rollout require
   passing data-integrity evidence and actual receiver compatibility.

The selected OS application scenarios already compare known root/text payloads
or export/import SHA256 values. They do not establish descendant-dataset content
coverage; record that limit without expanding this batch. The separate raw ZFS
matrix retains its full independent-oracle and cold-reopen requirements.

The source audit found the five selected vpsAdmin scenarios insufficient for
data-survival acceptance before the test-only follow-up. Require these concrete
assertions using independent expected bytes or hashes, not received data as the
oracle:

- Local and remote backup tests compare known versioned payloads on the backup
  destination after full and incremental receives, including a retained earlier
  snapshot's content.
- Restore proves the chosen version is available on backup and absent from the
  primary before restoration, observes the actual remote transfer route, and
  compares restored primary bytes with that independently known version. A local
  snapshot rollback cannot stand in for backup restoration.
- Full download is decoded and received into a disposable test dataset before
  reading the known payload. Incremental download first receives its full base,
  then the incremental stream into the same destination, checking both baseline
  snapshot and updated contents. Existing gzip/header/GUID checks remain useful
  but do not replace readback.

Reuse existing fixtures and helpers for these narrow assertions; no new general
test framework is needed. The audit and exact file-level gaps are recorded in
[vpsadmin-policy-evidence.md](vpsadmin-policy-evidence.md).

Implementation is authorized and package release is coordinated by the lead.
Execution progress and check results belong in the session state and owner
reports; this brief does not claim they have passed. Links retain the detailed
evidence and fixture limitations without weakening acceptance. Merge and
configuration integration are now authorized as recorded below; deployment
still requires separate authorization.

## Source and configuration integration

The user has now explicitly directed source and configuration integration, with
no deployment: merge vpsAdminOS into `staging`, merge vpsAdmin into `master`,
then update the `staging` and `os-staging` configuration channels. This approval
does not authorize activation on any machine, a pool change, or a production
channel update.

### Channel roles

The mapping below is from `vpsfree-cz-configuration` `flake.nix` at master
`41af431cd1d6816a736f187da810aa16f43992f6`. Preserve it; the input update must
not edit `flake.nix` or invent a vpsAdmin role in `os-staging`.

| Channel / role | Lock input | Dependency relationship | Required result |
| --- | --- | --- | --- |
| `staging` / `vpsadminos` | `vpsadminosStaging` | follows `nixpkgsStaging` and `nixpkgsUnstable` | Contains the integrated vpsAdminOS `staging` lineage. |
| `os-staging` / `vpsadminos` | `vpsadminosOsStaging` | follows `nixpkgsStable` and `nixpkgsUnstable` | Contains the same integrated vpsAdminOS feature lineage, under the existing OS-staging dependency graph. |
| `staging` / `vpsadmin` | `vpsadminStaging` | follows `nixpkgsStaging`; its nested `vpsadminos` follows `vpsadminosStaging` | Contains the integrated vpsAdmin `master` lineage and resolves against the updated staging OS input. |

`os-staging` has no `vpsadmin` role. The separate `vpsadmin` channel maps to
`vpsadminServices` and is outside this instruction. Do not update `production`,
`vpsadmin`, `vpsadmin-webui`, nixpkgs, or any other role. At the inspected
baseline, both OS inputs lock to
`ff3450aad138e00d3be0e8a6b875b396d54d9e66`, while `vpsadminStaging` locks to
`4062a8da3314aa7b48170b0d6f441446bad9b207`; record the actual pre-update
revisions again immediately before mutation rather than assuming these remain
current.

### Patch-equivalent refresh

Prepare each source repository outside a merge claim. Fetch its target and
compare the complete reviewed old base/head range with the proposed refreshed
range. An unrelated target advance may be incorporated by a conflict-free
rebase when `git range-diff`, stable patch IDs and the final base-to-head diff
establish patch equivalence, and the migration/history conclusion is unchanged.
Record both old and new bases/heads and the equivalence evidence, repeat the
portal comparison capture for the new head, and update the published feature
branch with the repository's normal safe force-push procedure when needed.

The user's decision is that an unrelated target-only advance with this evidence
does not require another full vpsAdmin CI run. Retain the reviewed/passing CI for
its proven patch, run the repository-required merge hooks and any focused quick
check whose inputs changed, and record why broader CI was reused. Apply the same
principle to vpsAdminOS without weakening its required hooks or final-head
checks.

A rebase conflict, changed feature patch ID, altered behavior, new migration or
other material difference is not patch-equivalent. Stop before integration,
release any claim, return the change to its owner, and run the affected quick
checks, affected-lane independent review and relevant CI for the repaired range.
A material patch or scope change also needs renewed integration approval under
the Git procedure. Never resolve or repair a branch while holding a merge claim.

### Ordered integration

1. **vpsAdminOS → `staging`.** Establish the final reviewed and, if necessary,
   patch-equivalently refreshed feature head. Capture its comparison. Acquire
   the vpsAdminOS merge claim only for the critical section, fetch and verify the
   fresh remote `staging`, require the prepared feature branch to descend from
   it, fast-forward `staging`, run required merge hooks, push over SSH, and prove
   the remote target equals the pushed head. Release the claim before records or
   CI work. Record the exact feature/target head and remote proof.
2. **vpsAdmin → `master`.** Repeat the same process against fresh remote
   `master`, using the vpsAdmin reviewed range and the refresh rule above. The
   source order is intentional: downstream configuration will select a vpsAdmin
   revision together with an already integrated OS lineage. Record exact remote
   equality and release the vpsAdmin claim promptly.
3. **Refresh the configuration branch.** Outside a claim, fetch
   `vpsfree-cz-configuration` master and rebase the clean initiative branch onto
   it. The current initiative worktree starts at
   `41af431cd1d6816a736f187da810aa16f43992f6`; treat that only as the planning
   baseline. If existing branch content appears, preserve it and apply the same
   reviewed patch-equivalence rules rather than overwriting it.
4. **Update both OS channel roles in one logical stream.** From the declared
   configuration Nix environment run:

   ```sh
   nix develop -c confctl inputs channel update --commit \
     '{staging,os-staging}' vpsadminos
   ```

   Keep the generated changelog and commit message. Verify that only
   `vpsadminosStaging`, `vpsadminosOsStaging` and expected transitive lock nodes
   changed; both locked revisions must contain the integrated vpsAdminOS head.
   A later default-branch descendant is acceptable only with fresh ancestry
   evidence and must be recorded as the selected source, not described as the
   feature head itself.
5. **Update staging vpsAdmin in its own logical stream.** Run:

   ```sh
   nix develop -c confctl inputs channel update --commit staging vpsadmin
   ```

   Verify `vpsadminStaging` contains the integrated vpsAdmin head and its nested
   OS input still follows `vpsadminosStaging`; do not allow a duplicate or
   independently pinned nested OS node. Consolidate any repeated update attempt
   for either channel/role into its one final generated commit before review.
6. **Verify and review the final configuration branch.** The final diff should
   be the generated `flake.lock` changes only. As quick checks, inspect the
   complete input graph, run `confctl inputs channel ls staging` and
   `confctl inputs channel ls os-staging`, and confirm all unrelated locked
   revisions are byte-for-byte unchanged except documented necessary transitive
   changes. With all intended generated commits present, obtain final independent
   review of the configuration range and its input lineage. After that review,
   build `cz.vpsfree/nodes/stg/*` to exercise the combined staging
   vpsAdminOS/vpsAdmin graph and at least one representative `os-staging`
   consumer (for example `org.vpsadminos/int.gh-runner1`). No deploy or
   `dry-activate` belongs to this source/config integration batch.
7. **vpsfree-cz-configuration → `master`.** Capture the final comparison, then
   acquire the configuration repository merge claim for a fresh target check,
   required hooks, fast-forward-only merge, SSH push and remote-head proof.
   Release the claim immediately afterward. This publishes source selection;
   it does not activate or deploy a configuration.

### Integration acceptance and rollback

Acceptance requires three exact remote default proofs (vpsAdminOS `staging`,
vpsAdmin `master`, configuration `master`), the final configuration lock graph,
and fresh ancestry showing each selected lock revision contains its integrated
source feature. Preserve the source review/check evidence, old/new refresh
ranges, patch equivalence, whole-branch history and no-migration conclusions.
The configuration review must explicitly conclude that production and the
separate `vpsadmin` service channel remain unchanged.

The feature introduces no database, API, transfer-log or protocol migration.
The existing old/new daemon combinations remain compatible as documented
above; configuration integration simply selects the new defaults. Operators
can still set both daemon policies to `false` before a later deployment when a
receiver is not qualified. No coordinated running-node update follows from
these source merges, because this package performs no deployment.

Record the three previous channel revisions before updating. A configuration
rollback is a new forward commit generated with exact prior revisions, never a
lockfile edit or history rewrite, using separate commands when the two old OS
revisions differ:

```sh
nix develop -c confctl inputs channel set --commit staging vpsadminos OLD_STAGING_OS
nix develop -c confctl inputs channel set --commit os-staging vpsadminos OLD_OS_STAGING_OS
nix develop -c confctl inputs channel set --commit staging vpsadmin OLD_STAGING_VPSADMIN
```

Revalidate the same role mappings and representative builds before integrating
that rollback. Source default branches remain integrated; reverting source
behavior requires reviewed forward revert commits and separate integration
authority, not a rewritten default branch. Since nothing is deployed here,
there is no machine rollback or release action in this sequence.
