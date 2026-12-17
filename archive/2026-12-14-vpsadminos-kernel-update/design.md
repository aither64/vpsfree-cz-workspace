# Stable Linux 6.12.122 for vpsAdminOS

## Staging lock refresh before publication

This addendum governs the remaining OS replacement and supersedes the
earlier base, destination pin, branch and evidence reuse assumptions.
Keep the K, D, O and V contracts below except as changed here.

### Decision and authority

Staging `a3ddc6dd5cbebc868c5b5947a42d3067076c3a8c` is the direct child
of `038600925b8137e9d94cc870d6f173da6deabc05`. The only change is
`flake.lock`, now blob `9a03eddb31b00f5f88cd9869513d4bf24e8c6276`.
It advances the system, container-stable and unstable inputs. Preserve it
byte for byte. Following `.nodes[.root].inputs.nixpkgs` selects
`nixpkgs_2`, GitHub NixOS/nixpkgs, nixos-26.11. The new authored build
must use its pair even though container-stable happens to agree.

| Native input | Exact revision | Unpacked tree SRI |
| --- | --- | --- |
| Unused staging r1 and superseded topic | `ff8c1669a92f2e940794464130164ea73ed8c9a6` | `sha256-8pBgmprtVWV3hA7J31K7NwHl9W8G9B27mjrBEAHa/yM=` |
| Refreshed sole r1 | `58ac2f0e900fb9d4929b18f4e4c5864aeabeb978` | `sha256-cYyke1a3amlesLdu33moyhg7741pkxk5mSHfta6kYyo=` |

The runbook requires resolving root-pin drift in an unmerged build and
rechecking affected behavior. Staging still has the same unused catalog
entry and package layer. The user expressly approved replacing this slot,
using the system revision and merging the verified replacement into
vpsAdminOS staging. The bounded literal refresh implements that same
direction on the same target. It changes verification inputs, so no
patch-equivalence or unchanged-review shortcut applies. The lead retains
the recorded approval for that exact purpose. Return any change to the
recipe, supported behavior, source, migration boundary or target to the
lead for a fresh scope and approval decision.

### O refresh • ready for lead release

After the lead's hook setup and clean handoff, implementer0 owns the new
registered `vpsadminos-lock-refresh` worktree, its isolated index, two
commits, quick checks and [change evidence](linux-replay.md). The lead
owns publication and comparisons.

1. Use `2026-12-14-vpsadminos-kernel-update-lock-refresh` from the exact
   staging SHA above. Keep the original local and remote dated topic at
   `3ed15b672bd273de48bbf290c18cb7a09f334af7` with its comparison, signed
   artifacts, logs, roots and review. The histories diverged. No force
   update, merge commit, registration substitution or rewrite of either
   published history. Replay D `8e348bccb4434db18d7b4f0dd063c754d0f63e59`
   unchanged. Apply O `3ed15b67` without committing, update the exact
   fields below, then make one ordinary hooked O commit with accurate
   rationale. This gives the staged checker the actual staging catalog
   as parent. Do not first commit the obsolete construction.
2. Relative to the published O patch, only three files need changes.
   In `os/packages/linux/catalog/6.12.122.nix` replace only the two
   `nixpkgs` literals. I computed the expected regular 100644 Git blob
   `fa137250d3ecb18ccb84669f8399dce478623977` from the previous topic.
   Recheck after formatting. Preserve Linux
   `94fd94e70368d92109f5191be0ca9c37cbf208fd`, flat archive
   `sha256-u1n5xcc6x5IHmK2mqRtAPSVRdgVVSeX9NSUJExBm+r0=`, empty private
   list and both deletions, v2, date, features, NLM and ZFS pairing.
   Keep default and explicit r1, reject r2 and preserve every other build.
3. In `tools/kernel-entry-check.py` retain the single transition from
   staging blob `06dc8a7176ce32f190fe3d46e326a54494b8b7fd`. Replace
   destination `a8622224088265e8568c01a8bdafc09eb3b2d7e8` with the one
   new blob. Require the exact old evaluated nixpkgs pair and add the
   exact new pair to the expected normalized record. Keep all K SHA/hash,
   singleton-to-empty, owner deletion, mode, recipe, sibling and shared
   path checks. No alternative destination, general lock-following rule
   or second transition from the superseded topic.
4. Update `tools/test-kernel-entry-check.py` for the sole forward pair.
   Reject the obsolete destination, obsolete-to-new and reverse paths,
   unchanged, wrong or mixed native pairs and evaluated companion
   overrides on both sides even with exact catalog blobs. Preserve the
   old negatives and the normal checks for the rest of the catalog.
   Run O's staged and full committed comparisons against the new base,
   checker and retention tests, diff, formatting and normal hooks.
   Verify `git range-diff` for both complete two-commit ranges and diff
   their tips. Expect exactly the inherited lock and those three files
   between tips, no lock diff from current staging. Preserve earlier
   document checks with byte-identical D and recheck links and affected
   examples against the actual lock.

### V refresh • ready for lead release

Implementer1 owns the updated [verification receipts](verification.md)
and fresh attempt paths. Preparation is independent of O. Bind final
evaluations to O's committed, clean, immutable revision. Do not write
to either project worktree. Long checks follow lead release and review.

**What changed.** I compared both native trees with read-only
`nix-instantiate --eval --strict --json`, IFD and builders disabled,
then applied the published O package constructors to the two v2 bindings
in memory. The old side reproduced the [builtin](artifacts/package-v-3ed15b67/builtin.raw.json)
and [external](artifacts/package-v-3ed15b67/external.raw.json) results.
The source changes from `plv709pf…` to
`/nix/store/pq1cfy9q5cwsa1k02jmvab13cqsv8pr1-source`, whose registered
NAR hash matches the new root. Both resolve native x86_64-linux with
empty prefix. The following derivation prefixes agree on both sides.

| Inputs | Matching derivations in order |
| --- | --- |
| Host and build stdenv, GCC 16.2.0 and wrapper | `1kjr80bj`, `gff160l9`, `nb0rr1kx` |
| Binutils 2.46 and wrapper, K archive | `2w8f38gj`, `yp7dmhzd`, `hq04cz23` |
| Plain/external and built-in kernels | `7dx7q3x9`, `0bqadzhs` |
| Plain and built-in configs | `bc7l43ms`, `jh7fsxab` |
| External and built-in ZFS | `lbrfmjzw`, `gqln4yfs` |

The bridge patch and Nixpkgs kernel config module also match byte for
byte. These are bounded predictions for reuse. The actual OS systems,
cache input links, test systems and boot attestations must be resolved
again. The earlier full CI pass stays at `3ed15b67`.

1. **Before review.** O verifies the independent unpacked prefetch,
   resolved source hash, literal lock and evaluated pair, archive, order,
   both config requests, v2 bindings, ordinary and explicit role checks,
   aliases, full inventory and ZFS parity from the earlier O brief. V
   uses those receipts and compares final flake metadata, both normal
   mode graphs, user ZFS, module trees, initrds, runner and fixture
   inputs against `3ed15b67`. Compare retained livepatch producers and
   targets to **fresh staging**. Carry forward only matching identities.
   Have reviewer0 assess the new staging-to-head series, tip diff,
   migration, lock and test evidence, including the range comparison
   with the previous topic. Bind the unchanged K and D reviews by object
   and patch evidence. No new Linux work or repeated archive replay if
   source and all effective patches match.
2. **Publication and discovery.** Push the reviewed new topic once over
   SSH after an absence check. Stop on conflict. On first push
   `github.event.before` is zero. `.github/workflows/livepatch.yml`
   uses the merge base with the fetched default branch. Confirm the
   actual `range.json`, NUL changed paths including deletions and both
   discovery views. Expect `a3ddc6dd5` as base, eight changed paths
   without the inherited lock, three retained sets and 44 rows, zero
   specifically affected, nine retained producers and no .122 batch.
   Investigate drift before reusing any target result.
3. **Signed products and ABI.** Require the refreshed head's signed r1
   built-in and external CI outputs, exact derivers, closures, current
   native roots and successful profile additions for the new branch.
   Use substitution and previously realized artifacts. Do not require
   recompilation of identical inputs or completion of superseded rows.
   Reuse old ABI, config, ZFS/SPL CRC and STACKLEAK witnesses only for
   their exact kernel, dev, provider and module inputs with matching
   derivations, outputs, NAR bytes and references. Confirm the old
   ordinary-signed built-in and local external attribution separately.
   Reconcile any same-path signing differences under V below. Recheck
   changed or uncertain inputs directly on the new signed payloads.
   Prior signatures cannot establish publication of new OS roots.
4. **Guests.** Exercise the refreshed systems and boot receipts, including
   the clean OS revision, root Nixpkgs revision, K, config and actual
   kernel and ZFS providers. Use V's focused batch below or matching new
   CI cases with equivalent evidence. Keep both ZFS/data boots, autoload,
   stable native/compat affinity, seven original v3 cancellation cases
   or the full CI parent, and the connected waiter control. Recheck the
   runner and selected scripts before reusing host-only selection.
   Re-evaluate the separate unstable guest. Its kernel pin is retained
   while its userspace may change. The old 107-test run is supplemental.
   No additional full local suite is needed absent a relevant failure.
5. **Integration and recovery.** Apply V's context and failure rules.
   Recheck fresh staging and the exact native pair before final Linux
   publication and again before integration. Preserve all prior evidence
   and published heads if another update intervenes. Publish or verify
   the exact K `-2` ref only after successful qualification. Capture the
   new worktree comparison and use a fresh temporary staging checkout
   for the approved fast-forward. Retain the old topic as a separate
   unmerged historical ref. Its tip cannot become an ancestor by this
   fast-forward. Keep its registration and any resulting completion
   limitation separate from delivery. No lifecycle action. Recovery
   uses a known-good matching generation. Older-boot qualification
   remains a later rollout obligation.

## Source ownership correction after the 26.11 merge

The user directed moving the GCC 16 compatibility fix into vpsfreecz/linux
and replacing 6.12.122 again. This section supersedes earlier delivery
instructions. The prior 26.11 build at vpsAdminOS staging
`038600925b8137e9d94cc870d6f173da6deabc05` is the comparison and recovery
baseline. Preserve its [product evidence](verification.md) and history.
The earlier no-deployment statement covered only the GCC 15 construction.
The user separately confirmed the unused GCC 16 build can be replaced
in place. This permission covers only this correction.

### K • one Linux backport, independently ready for lead release

Implementer0 owns the new Linux commit, quick checks and source evidence
in [linux-replay.md](linux-replay.md). Only
`scripts/gcc-plugins/gcc-common.h` changes. The existing OS layer is a
read-only reference for this package. No OS, build, deployment or
integration dependency prevents preparing this exact backport.

1. Start on the registered clean topic at Linux
   `94dbb72c4b3a0c0dff5062e710206b688087d0ad`, tree
   `55cbc2f6b84b872a82545a48f85d1d76489bddfe`, the released NLM fix.
   The lead's SSH reads put both the dated topic and
   `refs/heads/vpsadminos-6.12.122` there and found no `-2` ref.
   Keep this whole stack under the new commit. No replay, alternate
   upstream release, rewriting or tag. Disable lazy fetching throughout.
2. Carry Kees Cook's generic upstream
   [905c559e51497b8bfdbb68df8be56d2f70f0de8e](https://github.com/torvalds/linux/commit/905c559e51497b8bfdbb68df8be56d2f70f0de8e)
   as one direct child, preserving original author, date, subject,
   message and trailers. Identify the upstream commit and record the
   6.12 context adjustment retaining the GCC >= 6 closing `#endif`.
   Preserve truthful sign-offs under normal commit and hook rules.
   It remains a generic backport with no product prefix or artificial
   patch version. Leave lockd, STACKLEAK code and all configuration alone.
3. Check the original upstream object and OS patch at the exact base,
   `os/packages/linux/kernel-specific/6.12.122/gcc-plugins-gcc16.patch`
   (blob `d16c216e9bad91cfb24848a069c7b9c6cc2b15bc`). I confirmed the
   upstream delta and the expected 6.12 result by reading the header and
   hashing its transformed bytes. Independently apply the OS patch with
   zero fuzz in isolated scratch. Require the candidate diff from its
   sole parent to be exactly +3/-1 in that 100644 header, blob
   `70c67061cc448b2f0fbdfd7e2961839ae4ea51e0` →
   `a2365b442487c40ea6dd3658d1cf65cfe454f59e`. Prove equal header
   bytes, unchanged other tree entries and modes, unchanged Makefile
   version and full reviewed ancestry from `d55bde4653692400e0cbb40c5400b295da34bf82`.
   Inspect the complete range, commit metadata, whitespace and matching
   kernel style checks. Record old/new SHA and tree, patch disposition,
   proof, checks and any gaps.
4. Prove effective source equivalence. The old order was the locked
   `bridge_stp_helper` on `net/bridge/br_private.h`, the GCC patch on
   the plugin header and the seed patch on `scripts/gen-randstruct-seed.sh`.
   The new header is already in Linux. Apply only the same bridge and
   seed patches in order. Prove disjoint paths and exact equality after
   these operations, including modes. Cross-check the actual archives
   and both modes' effective inputs with the OS owner once available.
5. After quick acceptance the lead coordinates an ordinary candidate
   push over SSH to the dated Linux preparation branch, fast-forward
   only from that exact parent. Verify the fresh remote SHA before
   fetching and hashing the immutable GitHub archive. This step makes
   the source available for OS review and qualification. Keep the
   original release ref fixed. Only after joint independent review and
   successful exact product verification publish that same head at
   `refs/heads/vpsadminos-6.12.122-2` on `git@github.com:vpsfreecz/linux.git`.
   Recheck it immediately before publication. Reuse an exact match,
   create if absent, stop on a conflicting SHA. Re-read all three
   refs and preserve the original release, both source hashes and
   the consuming OS commit in the handoff. No Linux default or series
   merge. Final publication precedes any OS staging integration.

### D • kernel authoring instructions, independent of the catalog decision

Implementer2 owns the maintainer procedure in `docs/os/kernel-updates.md`
and its entry point in `skills/update-kernel/SKILL.md`. Align the short
`AGENTS.md` routing summary where needed. Finish the separate documentation
commit in the lead's first OS index window. No archive or activation
decision is needed to establish this rule.

Carry fixes to Linux source, including upstream compiler compatibility
backports, in the downstream Linux history with truthful provenance and
the normal replay, review and publication steps. Avoid new private fixes
in OS patch lists, substitutions or recipes. Inventory existing package
patches and their effective paths. Reconcile each with the target source
before dropping, porting or retaining it and prevent double application.
Preserve shared packaging integrations, reproducibility inputs, paired
ZFS behavior and historical build definitions. Explain the existing
numbered version-branch convention for later Linux revisions on the same
upstream release. A Linux branch suffix and an OS build number serve
different purposes. Keep full commit and archive-byte pins, the root
system lock procedure, normal immutable-build rules, qualification and
rollback guidance. Keep this release's exception here and in the scoped
checker change. Validate examples, links, metadata, skill-creator's
`quick_validate.py`, `make doc` in the declared environment, diff and
normal hooks. Record files, placement, commit and results for review.

### Can the merged GCC 16 construction be replaced in place?

The current 6.12.122 r1 is already in staging and the signed cache.
The only existing exception in `tools/kernel-entry-check.py` matches
the earlier GCC 15 → GCC 16 correction. It cannot authorize another
change. The standard path preserves r1 and adds r2. Both the Nix catalog
and checker require r1, the default and version-only alias select it,
retention keeps every revision of a retained version and CI builds both
modes of each revision. Adding r2 alone would leave the old default and
repeat its CI. Removing r1 or hiding it from CI would break those contracts.
Removing and reintroducing stable in two commits also fails the full
base-to-head check. The user wants one selectable construction.

Bounded activation evidence on 2026-12-15 at 15:38–15:39 UTC showed
no observed use. The retention tool's public projection accepted 13
fresh active rows and found zero 6.12.122 releases, including suffixed
versions. Both authorized monitors had 80 uname and 13 vpsAdminOS build
ID series in the six-hour window covering creation of the GCC 16 commits.
Neither showed that release or build IDs containing `9fb8364` or
`0386009`. Fresh configuration defaults at vpsfree-cz-configuration
`7c990cab1f92c0135a99d7de82112edfa97a90bc` and
vpsadminos-org-configuration `05f5b9b1da61be5e59a5812e7dc311f5e56a6b54`
had no corresponding literals and all four OS pins predate the catalog
entry. No individual node records are needed.

These observations cannot establish absence of a staged boot, offline
or external consumer, or rollback dependency. Asked specifically about
deployment, staged boot and rollback of `038600925`, the user answered
“No, it is unused and can be replaced in place”. This new direction
authorizes the sole-slot correction below. A fresh request for stable
or explicit 6.12.122 r1 will select the new construction. Keep prior Git
history, published refs and cache generations. There is no supported
transition from a running predecessor under the stated premise. Stop
for contrary consumer, livepatch or retention evidence and resolve the
exact generation, module and rollback obligations with the lead.

### O • sole r1 migration, contract ready

Implementer0 owns one atomic OS change after K acceptance, dated Linux
publication, immutable archive verification and the lead's handoff of
the clean OS index from D. The 86,747-path effective-tree comparison
passed for the prepared tree. The corrected local message produced K
`94fd94e70368d92109f5191be0ca9c37cbf208fd` with the same tree
`fa2dab181a30c149c8f7a5961edaa55241e54a23`, parent and header as
specified above. Bind all pin evidence to the final published candidate
SHA. An interim commit with identical files can have different archive
bytes. No intermediate repin.

* From `038600925` plus D, change only `rev`, `sha256` and
  `kernelPatches = [ ];` in `os/packages/linux/catalog/6.12.122.nix`.
  Use the full K SHA as `new_head` and the flat SRI from
  `nix store prefetch-file --json "https://github.com/vpsfreecz/linux/archive/$new_head.tar.gz"`
  without unpacking. Realize the actual package `fetchurl` source only.
  Match URL, bytes and hash, archive contents and K's effective source
  comparison against the parent archive after the respective patches.
  Delete only `default.nix` and `gcc-plugins-gcc16.patch` from
  `os/packages/linux/kernel-specific/6.12.122/`. Confirm the owner
  directory disappears and no active reference or other consumer remains.
* Keep only `builds."1"`, `dateAdded = "2026-12-14"`, every config and
  feature, native recipe v2, GCC 16.2.0 and binutils 2.46. Follow the
  root OS lock's system `nixpkgs` edge again. Require the exact NixOS
  nixos-26.11 revision `ff8c1669a92f2e940794464130164ea73ed8c9a6` and
  unpacked `sha256-8pBgmprtVWV3hA7J31K7NwHl9W8G9B27mjrBEAHa/yM=` in
  the catalog and resolved tree, with the independent prefetch check.
  Retain ZFS `481845fca6ae3f61ca2262c1a5693a58ae364650`,
  `sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=` and
  `../../zfs/zfs235-free-account.patch` for both modes and the same
  userspace pairing. Keep the NLM repair and all other builds. No lock,
  selector, recipe, registration helper, workflow or livepatch edit.
* Replace the spent GCC 15 migration in `tools/kernel-entry-check.py`
  and its fixtures in `tools/test-kernel-entry-check.py`. The historical
  checker remains in the historical revision. Allow one forward
  comparison for key 6.12.122 with exactly revision 1 on each side.
  Bind the regular 100644 catalog blob
  `06dc8a7176ce32f190fe3d46e326a54494b8b7fd` to the single final
  formatted 100644 blob calculated after K. Require the exact old
  Linux SHA and `sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`
  to become the exact new pair, and the sole `gcc-plugins-gcc16`
  record with that precise path and no extra settings to become empty.
  Compare the remaining normalized build deeply. Preserve the existing
  date, shape and all other build checks. Require old 100644 blobs
  `21dbeb4c30c88a25ba713fe8f06f8630f77e595a` (owner) and
  `d16c216e9bad91cfb24848a069c7b9c6cc2b15bc` (patch) and absence of
  both files on the new side.
* In `compare`, retain all old `build_paths` protections except the
  one removed GCC patch **for that build only on this exact transition**.
  Subtract from the individual path set before union, never from a
  shared accumulator. The v2 policy protects the resolver alongside
  recipe and ZFS sources. Keep normal current-source validation and
  immutable blob/mode checks on every surviving input. No bypass flag,
  history lookup, network dependency, general exception or reverse rule.
* Test the exact forward pair and rejection of the reverse, spent pair,
  wrong blob/mode, private payload drift or residue, sibling change,
  other pin, date, features, recipe, resolver and paired patch drift.
  Exercise evaluated overrides even with unchanged catalog blobs. Use
  synthetic tree/file maps for historical object IDs as needed to avoid
  embedding the old Linux fix in OS tests. Exercise the real transition
  through the staged checker and committed comparison. No test-only
  controls in production code.

**Quick acceptance.** Use the declared environment, formatting, diff
checks, checker suite, runbook `--index`, ordinary Overcommit and
`--base <fresh-staging> --tree <final-head>` on the committed range.
Compare the complete inventory and unchanged role, alias and revision
behavior. Check default QEMU and ordinary CI, version-only, explicit
r1, rejected r2, both canonical ZFS outputs, unchanged unstable 6.18.49
r1 and retained entries. Recheck root lock and resolved tree at review
and after any refresh. Capture actual source, plain kernel used for
builtins, configuration, final kernels, dev outputs, modules, providers
and cache input plans. Verify ordered bridge and seed inputs, no
double-applied header or private link, native tool binding, ZFS package
parity and built-in features directly. Reuse unchanged recipe and plugin
checks with their exact input evidence. Run affected existing evaluations
from the previous correction. Preserve their known baseline limitations.
Record exact heads, trees, paths, comparison and quick results for review.

### V • product proof and delivery sequence, contract ready

Implementer1 owns verification preparation, affected checks and receipts
in [verification.md](verification.md) and fresh ignored attempt paths.
Prepare independently against the K/O interfaces using the existing
commands and evidence collectors. Do not edit the project or share the
OS index. Bind final evaluations to the clean committed OS head and K.
The lead controls review, pushes, monitored long checks and integration.

1. **Establish the comparison.** Retain the proven source correspondence,
   unchanged plugin/toolchain probe, earlier regression diagnosis and
   qualified unchanged producers with their original identities. Do not
   rebuild the superseded r1. The source path, config and kernel derivations,
   dependent modules and OS source attestation change. In `generic.nix`
   removing a patch with no extra config can remove a blank separator.
   Compare semantic requests, then generated and installed configurations
   in each mode. Account for all differences from the previous mode.
   `manual-config.nix` uses a source-epoch timestamp. Per-build signing
   keys, build IDs, initrd packing and configure metadata can differ.
   Source equality does not prove binary, module or signed-cache identity.
2. **Before expensive checks.** Compare actual staging and dated-topic
   bases against the final OS head. Use the existing livepatch discovery
   with the real changed paths, including deletions, for the workflow
   plan and `--affected-only`. The two deleted private paths match the
   shared Linux rule. Expect three retained sets (.48, .113, .120),
   44 workflow rows, zero specifically affected sets and no .122 batch.
   Compare all nine retained producer derivations, outputs and targets
   to staging. Reassess any drift. Confirm no new legacy or enabled eBPF
   target. After quick checks and all commits, have reviewer0 independently
   assess the exact Linux parent-to-head change and complete upstream
   correspondence, plus the full staging-to-OS series and final diff.
   Include provenance, the bounded migration and user premise, no other
   migration, documentation placement, archive and package-layer proofs,
   and absence of duplicate or intermediate fixes. Resolve findings
   before launching long checks. Publish the reviewed OS feature branch
   once by ordinary fast-forward. Check actual event before/head, discovery
   artifact and rows against the plans. Preserve prior evidence.
3. **Build once per mode.** Use monitored final-head CI first. Require
   successful `ci-toplevel-kernel-6_12_122-r1` and
   `ci-toplevel-kernel-6_12_122-r1-external-zfs` builds, signed closure
   publication and matching per-mode profile additions. Record actual
   checkout, run, attempt, job, `BUILD_OUT`, deriver, signed hashes,
   references and profile evidence. A profile name or uname cannot
   distinguish the two r1 constructions. Verify kernel, config,
   `kernel-dev`, `kernel-for-builtins-config-dev` and
   `kernel-build-inputs/` roots, new source,
   tools, v2 inputs, paired ZFS and remaining applicable patches. No stale
   GCC patch. Prefer substituting those signed outputs for guest checks.
   If a documented cache delay warrants local compilation, avoid duplicate
   local work. Reconcile local and published bytes and references before
   transferring runtime evidence. Investigate every different NAR even at
   an identical path using the previous signed comparison method. Keep
   each kernel with its own signing and module set. Escalate unexplained
   differences. Reassess a cold pair around two hours or on first failure.
4. **Inspect the actual rebuilt pair.** Compare generated configs with
   shipped dev `.config`, including the plain prerequisite. Verify the
   original nine hardening settings covering GCC 160200, GCC plugins,
   STACKLEAK, threshold 100, metrics, no runtime disable, zero stack and
   default-on allocation/free initialization. Confirm direct calls to
   `stackleak_track_stack` from `initcall_blacklisted`, `calibrate_delay`
   and `x86_pmu_commit_txn` in each hashed `kernel-dev/vmlinux`. Check
   release/modDir 6.12.122, vermagic, module trees and `Module.symvers`
   against the previous modes. Require every versioned external ZFS/SPL
   import to resolve with matching CRC to the correct provider. Confirm
   built-in `CONFIG_ZFS=y` without a loadable provider and the matching
   separate external modules. No unexplained ABI or hardening drift.
5. **Exercise new boots.** Use exact successful CI cases where available.
   Batch missing coverage with the existing focused runner, normally
   about 12–20 minutes once images are available. Record evaluated and
   launched kernel, initrd, system and squashfs, expected guest count,
   clean direct boots and exits, runner and evidence status. Match
   `/run/booted-system/etc/vpsadminos/security-evidence.json` to the clean
   OS revision, K `kernelSourceRevision`, config path and actual release
   for each target. Preserve the auxiliary 6.18.49 guest's own identity.
   Run `zfs/boot-modes` with provider and snapshot, clone, rollback and
   send/receive data checks, `kernel/module-autoload` enabled and disabled,
   and stable amd64/386 affinity in
   `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2`.
   Accept exact full `osctl/nfs-cancellation` CI or the proven seven-case
   v3 selection preserving the six predecessors, remote-lock assertions,
   timeout, setup and teardown. Also check the separate connected waiter
   on a distinct file, including contention, unlock, handoff within
   75 seconds, exclusion, release and reacquisition. The NLM source,
   recipe and compiler are unchanged. No repeat failure reproduction or
   full native stress run is needed absent drift or a new failure. Label
   seven examples as such. Diagnose failures before retry or expansion.
6. **Delivery.** Check actual required GitHub contexts again. Both signed
   target jobs, ABI, hardening, focused guests and unchanged retained
   identities suffice with independent review, required contexts and
   no unresolved relevant failures. The entry workflow's advisory PR
   job and weekly writer dispatch do not gate an ordinary feature push.
   Track the broader campaigns separately. Investigate failures on
   their own inputs, including any recurring .113 diagnostic failure.
   After validation publish and re-read the exact Linux `-2` ref as in K.
   Refresh staging, root pin and full history against the reviewed heads.
   Resolve drift and repeat affected checks and review outside any claim.
   The lead verifies explicit integration authority for this OS correction
   and captures final comparisons before the short approved staging
   fast-forward, ordinary hooks, SSH push, remote verification and release.

**Recovery and rollout.** On failure leave staging untouched and retain
published sources and successful generations. Use a matching known-good
OS generation or a reviewed stable selector change to retained 6.12.121
for recovery. Never reverse the checker or mix same-uname module trees.
No userspace port, livepatch release, activation, schema, persisted format
or pool feature change is involved. No coordinated fleet update is needed.
Before a later authorized rollout, preserve actual boot and management
generations, qualify the intended older-boot transition including any
running livepatch stack and verify incremental reboot and recovery. That
mixed-generation qualification belongs to rollout, outside this merge.

---

Earlier integrated work follows for historical reference.

## Correction after integration • sole 6.12.122 build on OS nixpkgs

This decision supersedes the earlier pin, coexistence proposal and qualification
scope. The earlier C2 role change was never released. The original delivery
below is historical evidence. At vpsAdminOS staging
`a8d9592a713ed5a23a6330a79cf4991d75a76a43`, the user directed replacement
of the predecessor pin, removal of the old 6.12.122 build and retention of
only the 26.11 build. The user confirmed no deployment of that build. This
is the rollout premise. No fleet query was made. At this base the only
tracked literal 6.12.122 selection is stable in `available-kernels.nix`.
Numbered livepatch batches exist only for 6.12.48, .113 and .120. There
are no owned legacy payloads. Both enabled owned eBPF ranges end before
6.12.122 and the open-ended examples are disabled. Stop for a conflicting
supported consumer or new target before replacing this slot.

### GCC 16 plugin repair • revised C1 release boundary

The first local two-mode request for published OS feature head
`18d845fab51c746aa24f446d234ab29aca1e22bd` exited 1 after about 330 s.
Preserve [the failed attempt](artifacts/package-v-f81916cf/local-build-1/build.log)
at lines 40734–40856. The directory's label predates the final docs amend.
The plain kernel prerequisite `dp657fjlybpxqavwbh8maj15l25kgnbm` failed
building `scripts/gcc-plugins/stackleak_plugin.so`. Its shared header
expects GCC cast helpers absent from the selected 16.2 plugin headers.
The remaining dependency failures establish no independent ZFS fault.
Neither complete closure passed. Keep the existing Linux source revision,
archive bytes, compiler, config requests, v2 adapter and paired ZFS.

**Implementer0 owns the repair.** Use Kees Cook's
[upstream GCC plugin compatibility fix](https://github.com/torvalds/linux/commit/905c559e51497b8bfdbb68df8be56d2f70f0de8e).
Implementer0 found no matching 6.12.y header backport in the official
history consulted. The older header retains the GCC >= 6 closing
`#endif` immediately after the macro. Adjust only hunk context and counts
for it. Implementer0 checked application against `94dbb72c` with that
context, preserving all three added lines and the single deletion.
Record this adaptation and provenance. Limit the payload to the C++
cast compatibility in `scripts/gcc-plugins/gcc-common.h`. Preserve author, explanation and
sign-offs. The affected wrappers debug trees and GIMPLE statements. This
change must leave stack instrumentation, erasure, initialization,
thresholds, options and pass selection intact. Escalate a semantic change,
another incompatible subsystem or need to revise the published Linux
before widening. Do not mask errors, disable plugins or downgrade GCC.

Use the existing private owner
`os/packages/linux/kernel-specific/6.12.122/{default.nix,gcc-plugins-gcc16.patch}`.
Return one `kernelPatches` entry containing just its fixed name and
local patch path. The default file is the ownership marker required by
`tools/kernel_retention_transaction.py` and the existing
`kernel-specific.nix` registration contract. In the sole catalog build,
use `kernelPatches = (import ../kernel-specific/6.12.122).kernelPatches;`.
This is a fixed per-version input. No shared lookup, new recipe, changed
workflow or automatic carry-forward to another kernel. Check applicability
when porting to a newer kernel and omit a superseded backport only with
upstream equivalence evidence.

`packages.nix` passes the list to the plain and integrated builders.
`default.nix` prepends the bridge helper, `manual-config.nix` appends the
existing seed patch and `generic.nix` gives the configuration derivation
the same patch list. This covers the plain `kernelForBuiltinsConfig`
prerequisite, both final modes, overrides and selected dev consumers.
`postConfigPatches` on the module's final package would leave that failing
plain dependency untouched. The patch also enters the existing CI input
links. Never hide this change in the adapter or change shared v1 code.

**Checker and history.** This supersedes the failed candidate's blob and
two-field limit. Keep the staging input blob `49183b7b…`. Replace
the single allowed destination with the final catalog blob, predicted
`06dc8a7176ce32f190fe3d46e326a54494b8b7fd` for the expression above.
Confirm the formatted blob. Besides the exact pin and recipe transition,
allow only the original empty list becoming the exact singleton name and
path. Check the actual normalized record, including absence of extra
config and features. Require the tracked regular owner and patch. Retain
old recipe, resolver, paired patch and other build checks. The new
patch becomes immutable under the normal retained-build path checks.
Update the existing synthetic staged and committed fixtures, including
negative cases for the failed destination `8692ad6e…`, wrong or missing
patch, extra settings, later patch edit/mode change and reverse migration.
Record exact patch bytes and mode in review evidence.

Preserve an exact dated local backup of the failed feature tip, its
review and execution receipts. Start from the verified staging base
in the owned clean feature worktree under the lead's exclusive history
window. Reconstruct the unmerged C1 change without committing it first,
fold the repair, checker and fixtures into that owner, then replay the
separate final documentation change unchanged. This gives Overcommit
the actual staging parent for the only transition. Committing on top of
the failed construction or amending it in place would check the wrong
parent. Do not add a temporary exception or bypass hooks. Preserve all
merged history, including the original integration. One safe route is
a detached reconstruction from staging in the clean owned worktree,
applying each prior commit without committing and then making each
ordinary hooked commit. Reattach only the session feature branch after
checking its expected old tip. No broad reset or change to a checkout
used by a running job. Compare the old and new complete ranges and trees
before review.

**Updated gates in addition to the checks below.**

1. Implementer0 verifies authoritative source and zero-fuzz application
   in the effective order against the fixed archive. In isolated scratch,
   use the exact native GCC/G++ and plugin headers with the kernel's
   actual host flags to build just the affected plugin. Load it in GCC
   on a function whose stack frame remains above the threshold after
   optimization. Use the kernel's `arch=x86` and `track-min-size=100`
   plugin arguments and confirm emitted stack tracking.
   The failed build already supplies the negative control. This bounded
   check precedes the next costly pair. Check any other selected plugin
   or directly related error together before retrying.
2. Verify both modes' plain, configuration and final patch inputs and
   updated derivations, stage/commit comparisons, ordinary hooks, catalog,
   private registration and existing selection, parity and cache checks.
   Keep unaffected docs and source evidence attributed to the prior
   revision. Obtain independent review of the revised complete OS range,
   patch provenance, hardening, checker, ownership and migration before
   publishing or running long checks. No new Linux publication.
3. Lead confirms the expected dated remote tip, then publishes the
   reviewed successor under an explicit lease against the verified old
   feature SHA and checks fresh equality. Stop if that ref moved.
   Do not force any default branch. The failed run and previous observers
   keep their real statuses. Under the workspace procedure, retire only
   demonstrably redundant costly runs of this session's feature branch.
   Leave default-branch runs alone. Verify both discovery plans for the
   actual before/head range, including the new private package path.
   For a rewritten push the workflow consumes the previous feature tip
   as its before SHA. Keep it retrievable. Recheck the comparison saved
   for integration separately against fresh staging.
4. Implementer1 records the failed attempt and rebinds the paired build,
   cache and guest inputs to the revised OS SHA and exact new payloads
   in fresh attempt paths. Use monitored jobs as below. Preserve the
   unchanged Linux source proof. Require both fresh signed outputs and
   profile generations, ABI, runtime and retained producer checks below.
   Before accepting each mode, check the plugin build and effective
   hardening in the generated and shipped kernel configs. The failed
   plain configuration `5wv1122h585ljlzkqgqf7big9waya903` selected
   GCC 160200, GCC plugins, STACKLEAK, threshold 100, metrics, all-zero
   stack initialization and default-on allocation/free initialization,
   with runtime disabling unset. Check for actual calls to
   `stackleak_track_stack` in each mode's `kernel-dev/vmlinux`, which
   `manual-config.nix` retains. A standalone plugin check alone cannot
   qualify either kernel.

### C1 • recipe and sole catalog entry

Implementer0 owns `os/packages/linux/recipes/v2/{environment.nix,policy.json}`
and `os/packages/linux/catalog/6.12.122.nix`. The adapter is independent of
the migration check. Commit the replacement with the check below. Discard
the uncommitted second-build approach from the final change. Keep the sole
key `builds."1"`, `dateAdded = "2026-12-14"` and every field except
`recipe = "v2"`, the literal `nixpkgs` pair and the GCC compatibility
patch above. At the base above, following
`.nodes[.root].inputs.nixpkgs` in the OS root `flake.lock` resolves
`nixpkgs_2`, GitHub NixOS/nixpkgs, nixos-26.11, with the following values.

- `rev` is `ff8c1669a92f2e940794464130164ea73ed8c9a6`.
- `narHash` is `sha256-8pBgmprtVWV3hA7J31K7NwHl9W8G9B27mjrBEAHa/yM=`.

Keep Linux `94dbb72c4b3a0c0dff5062e710206b688087d0ad` including the
verified NLM repair, archive-byte hash
`sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`, paired ZFS
`481845fca6ae3f61ca2262c1a5693a58ae364650` with its exact hash and
`zfs235-free-account.patch`, configuration and relative patch order.
No OS lock, upstream source pin, ZFS, role, boot option, livepatch
release or pool changes.

The locked tree `/nix/store/plv709pf2qpqbqbzs22ymisasyxryy4k-source`
removed `hostPlatform.linux-kernel` (see `lib/systems/default.nix` near
747). Implementer0 independently hit the incomplete-interface guard in
`os/modules/config/kernel.nix` at 162–175 and the direct builder failure
at `manual-config.nix` line 422. Protected `generic.nix` also consumes
this metadata. A change to just the OS guard cannot repair the builder.

Use the existing named-recipe interface in `packages.nix`. Import
`../../nixpkgs.nix` with the selected pin, empty config and overlays.
Present only the missing native x86_64 PC metadata on this recipe's
stdenv view. Keep host and build platforms equal. The previous record
has `name = "pc"`, `baseConfig = "defconfig"`, `autoModules = true` and
`target = "bzImage"`. The locked native defaults agree and disable DTBs.
Preserve the actual selected source, stdenv derivation, compiler, binutils,
architecture, empty target prefix and native build tools. Keep this local
to the recipe, without a second package set or v1 edits.

The compatibility view must reach `kernelBuild.pkgs.stdenv` and both direct
and nested `callPackage` arguments, including default → generic → manual
and reconstruction through `.override`. A shallow copy leaves the original
scope captured. The selected `pkgs.newScope` can supply both the adapted
stdenv and recursive scoped `callPackage`. Test normal QEMU, both ZFS modes,
direct package generation, overrides and dev consumers, and check that
the existing binding guards still reject mismatches. Escalate unrelated
API or toolchain incompatibilities before expanding this adapter.

Set `bindNativeTools = true`, `preserveTargetSymvers = false` and
`mergeZfsFeatures = false`. Protect all reused `RECIPE_V1` sources from
`tools/kernel-entry-check.py`, the resolver `os/packages/linux/nixpkgs.nix`
and any other actual local recipe inputs in `protectedSources`. The named
recipe interface already includes environment and policy files. Confirm
these roots in the generated cache inputs and preserve current OS pkgs
for runtime, ZFS userspace and inspection.

### Single-build decision and migration boundary

Use an exact forward correction of the undeployed 6.12.122 build 1.
Ordinary rules forbid this in-place edit. The explicit user direction
retires only this original construction. Keep the mandatory checker active.
Both `available-kernels.nix` and `tools/kernel-entry-check.py` require
revision 1. The checker also forbids removing individual revisions.
A sole r2 would require exceptions to both rules and changing the module
default, version-only aliases, retention snapshots and test consumers.
Retiring and reintroducing a selected version in separate commits would
still fail the complete staging-to-candidate comparison. A second selectable
build would cause CI to build both. Keep all existing defaults, explicit
selection semantics and matrix generation. A fresh request for 6.12.122
r1 now means the corrected build. Preserve history and existing cache
generations. No promise of binary compatibility across this replacement.

Implementer0 owns the coupled change to `tools/kernel-entry-check.py` and
`tools/test-kernel-entry-check.py` in the same mutation window. In
`compare` permit just the one normalized build mismatch for 6.12.122
revision 1, bound to the exact regular 100644 catalog blob pair below,
with unchanged other evaluated fields and only the stated pin, recipe
and GCC plugin patch transition. Reconfirm both blob IDs against the
actual staged change.

- Original `49183b7b608c63fd43af86472f5f8ea3837f196e` with v1 and 3c1b4aef.
- Replacement as specified under the GCC 16 repair above. Reject the
  failed attempt `8692ad6eb8170a54f6cb2de6e2cedd79e55c5f9d`.

Keep all date, key, required-source, old recipe and patch blob/mode checks,
including the old build's `paths.update`, and all other builds' comparisons.
New policy and sources must pass the usual validation and become immutable
with the replacement. No base-wide skip, flag, general undeployed exemption,
selector fallback or hook bypass. Test the exact forward transition and
reject the reverse, another repin, changed sibling, date, other input,
patch or mode. Exercise both staged and full committed comparisons. Overcommit
executes the staged checker against HEAD. Keep this transition atomic under
normal hooks and publish only the final series.

Include the recipe subtree in the advisory PR check's existing input
filters in `.github/workflows/kernel-entry-check.yml` as part of C1.
The top-level Linux file globs miss nested recipe inputs. Check the
imported actions against upstream and validate the workflow. Keep its
triggers, permissions and jobs otherwise unchanged. No kernel-matrix,
livepatch-discovery or weekly retention workflow changes.

### Authoring procedure

Implementer2 owns `docs/os/kernel-updates.md` and
`skills/update-kernel/SKILL.md`. This is independent of the recipe
implementation. The lead sequences commit windows. The maintainer
runbook owns source choice and commands. The skill must make the choice
explicit and route to that procedure. Existing AGENTS, skill metadata,
MkDocs navigation and kernel-development links already route correctly.

1. Replace the arbitrary public commit example as the source of the pin.
   For **every newly authored version or numbered build**, inspect the
   candidate OS root `flake.lock`. Follow its root system `nixpkgs` edge
   to the locked GitHub NixOS/nixpkgs input. For the direct edge today,
   `jq -e '.nodes[.nodes[.root].inputs.nixpkgs].locked | {owner,repo,rev,narHash}' flake.lock`
   displays the fields. Require the correct source, full revision and
   unpacked SRI. Resolve any changed lock shape or missing identity before
   continuing. Copy the pair literally. Exclude predecessor pins, channel
   tips, guest/container inputs, ambient packages and hardcoded node names.
   The initial baseline's historical example only describes its introduction.
2. Verify the fixed resolver's actual tree against the locked source and
   the evaluated build's pair against that record. An independent unpacked
   prefetch must agree. Keep the separate Linux archive-byte hash procedure.
   Check at authoring, review and after refreshing the integration base.
   Resolve drift in the still-unmerged change, then repeat affected checks.
   A missing API requires a compatible versioned recipe and qualification.
   Keep OS-only lock updates independent of existing native build pins.
3. Keep the historical definition of every retained or restored build,
   including original dates and referenced inputs. Changing a selector
   to an existing build does not author a new one. Preserve the normal
   immutable build and retirement rules. Keep this one migration's rationale
   in the checker, tests, commit and session evidence. Do not teach an
   undeployed-build bypass. Clarify that ABI and both-mode validation
   precede delivery, with the intended older-boot transition before rollout.

The repeatable guard is the required authoring and final comparison in
the skill and runbook. Do not equate every added catalog record with a
new construction in the offline checker. The same two snapshots can show
an exact restoration, and PR validation fetches only two levels. Neither
the introduction date nor a change of selector proves new authorship.
An always-current assertion would also invalidate immutable retained pins
after a lock refresh. Keep automatic validation of the exact correction
above. No network, history scan, or second policy tool in the hook.

Check examples on the actual root and evaluated C1 result, including that
the old pin differs. Preserve retained/restore instructions, Markdown
links and skill metadata. Run skill-creator's `quick_validate.py`,
`make doc` in the repository environment and normal diff and hook checks.
Report changed files, commands, results, placement and the final commit
for review. Keep operation-specific facts here.

### Correction checks, integration and recovery

Implementer0 supplies the C1 quick checks and change evidence. Implementer1
owns verification preparation, then selected product checks and receipts
in [verification.md](verification.md) after review and lead release.
No shared index or product edits by the verifier. The lead accepts the
packages and sequences changes, final review, publication and integration.

1. **Before review.** Use the repository environment and hooks. Check
   formatting, `git diff --check`, the checker unit/CLI suite, the runbook
   staged comparison and `--base "$base" --tree "$head"` for the whole
   committed range. Compare all catalog entries to the fresh staging base.
   The version/revision inventory must be identical and contain only
   (6.12.122, 1) for this version. Expect only the intended field changes.
   Recheck the root pair and the resolved Nix store tree, source URL and
   archive-byte hash, paired ZFS and actual package patches, including
   `bridge_stp_helper` supplied by nixpkgs. Realize the fixed source only
   and inspect the native plan without compiling kernels.
2. **Selection and binding.** Verify ordinary QEMU, ordinary CI, version
   only, explicit r1 and both per-mode outputs select the replacement.
   Reject r2. Keep unstable 6.18.49 r1, explicit 6.12.121 and all other
   build definitions unchanged. Check the version-only CI alias equals
   the canonical builtin r1 output. Evaluate both modes' build, config,
   dev, module and ZFS identities, host/build stdenv, GCC 16.2.0 versus
   previous 15.3.0, binutils 2.46 and absence of cross flags. Check
   `tools/test-ci-kernel-inputs.nix`, `tests/host-nixpkgs-2611-eval.nix`,
   the existing `zfs-package-parity` check with IFD disabled and the
   selected plan from `tools/test-kernel-builds.nix`. Its v1-specific
   assertion skips v2, so verify built-in features directly. The known
   Nix 2.35.6 negative `osPkgs.hello` failure in its broader aggregate
   has [baseline evidence](staging-refresh.md). Keep it distinct from
   the positive probes and verify invalid bindings still fail. The
   6.12.121 consumer fixture does not cover this build.
3. **Review and launch.** Record the exact OS range, tree, lock graph,
   sole forward catalog migration, original and replacement identities,
   unchanged Linux publication and archive evidence, no database or
   persisted-state migration, docs inventory and quick results. The
   lead requests independent final review from reviewer0 after all intended
   commits and checks and before long runs. Inspect the complete history
   for intermediate pins or dual-build residue. Push the reviewed branch
   once. Use existing monitored jobs and exact CI results first, avoiding
   duplicate local work. No build of the removed definition is required.
4. **Build and cache.** Require fresh signed results for both
   `ci-toplevel-kernel-6_12_122-r1` and
   `ci-toplevel-kernel-6_12_122-r1-external-zfs`. Bind each run, attempt,
   checkout, derivation, output and added profile generation to the
   corrected head and native inputs. Earlier queued builds can finish out
   of order under the same branch, version, revision and mode profile.
   Check actual signed paths and references,
   including `kernel-dev`, `kernel-for-builtins-config-dev`, the finite
   `kernel-build-inputs/` tree, v2 sources, compiler and provider. Do not
   infer identity from a moving profile, r1, uname, OS nixpkgs or Linux
   SHA alone. Preserve earlier generations. Diagnose cache misses first.
   If runners have yet to publish the intended pair, a documented local
   build may cover a runtime dependency. It cannot prove cache publication.
   The prior cold pair took about an hour in parallel. Reassess around
   two hours if still building, or immediately on a substantive failure.
5. **ABI and runtime.** Compare generated configs and explain toolchain
   or package-layer differences. Check the actual kernel and dev outputs,
   module trees, `Module.symvers`, vermagic and every versioned external
   ZFS/SPL import against the paired exports. Require no unknown or
   mismatched imports. Use the reviewed guest inputs and direct boot
   receipts for exact kernel image, system, initrd, squashfs, booted
   source/config and clean exit. Check `zfs/boot-modes` with builtin
   CONFIG_ZFS=y and the correct external provider, including payloads
   through snapshot, clone, rollback and send/receive. Check enabled
   and disabled `kernel/module-autoload` and stable native/compat affinity
   in `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2`. Preserve the
   distinct 6.18.49 guest. Prefer normal `osctl/nfs-cancellation` CI.
   For a native gap, the six original v3 predecessors and original
   remote-lock case with setup, isolation, teardown, peer exclusion/I/O,
   release, reacquisition and remount intact suffice for this compiler
   correction. Report that narrower coverage as seven examples. Repeat
   the distinct connected waiter handoff described below with its existing
   75-second bound. The full repaired-source suite already passed on
   the previous toolchain. Any new behavior, unresolved failure or further
   NLM change requires reassessing and expanding affected coverage.
6. **Livepatches and CI.** Both the recipe and private patch paths trigger the shared-input
   rule in `tools/livepatch/discover.sh`. Expect all retained sets in
   the dedicated plan and zero specifically affected sets for this diff.
   Check both against the actual push range. Compare retained kernels,
   producer and target identities against staging, and confirm no .122
   batch. Changed identities require investigation and applicable fresh
   qualification. The prior zero-set exemption does not cover this push.
   The two corrected jobs, cache/ABI, targeted runtime and unchanged
   retained identities suffice when no relevant failure or required
   context remains. Check current GitHub rules again. No required staging
   contexts were found in the initial check. Track unrelated pending
   matrix, livepatch or broad CI jobs separately and investigate failures.
   Never count an incomplete campaign as passing.

**Delivery.** Recheck the current staging lock and complete reviewed
range before an approval-covered OS fast-forward. Repeat affected checks
and review on material drift. Keep the already published Linux ref and
prior evidence. A failed correction leaves staging untouched. If recovery
is needed later, choose a retained known-good matching OS generation
or restore the 6.12.121 selector through a reviewed change. Do not reverse
the migration in place, mix modules across the same uname or delete cache
generations, Git history or prior refs.

**Rollout is separate.** No activation, userspace port, livepatch release,
pool feature change, new persistent format or coordinated fleet upgrade
is involved. New build inputs require fresh product qualification above.
The runbook places the intended older-boot transition before rollout.
The replaced 6.12.122 construction was never deployed and has no
target-specific livepatch producer. No mixed-generation
switch gates this merge. Before a future rollout, identify actual older
boots, retain matching modules and managing generations, verify any
intended switch and stack transition under the livepatch process and
check incremental reboot, pool and container recovery. A fresh target
boot does not qualify switching a running system.

---

The original delivery brief and NFS investigation below apply to the
first integrated update. The correction above governs current work.

## Scope and evidence

Replace the stable default only. The remote vpsfreecz/vpsadminos HEAD is
`staging` at `4150aa5a9d529d190cbd6780fd080666b4f35110` on initial inspection.
It selects 6.12.121 build 1 and unstable 6.18.49. Keep every existing catalog
entry and all explicit pins. No change to nixpkgs, the ZFS project, recipes,
workflows, tests, livepatch releases, site configuration or running machines.
The [kernel update process](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/docs/os/kernel-updates.md)
and [patch-series policy](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/docs/os/patch-series-policy.md)
already document this operation for maintainers. Keep this release's evidence
in the session Markdown records. No durable product documentation change.

| Source | Tag object or ref | Commit |
| --- | --- | --- |
| kernel.org stable v6.12.121 | `da50981d0dc596f463670330baee92a59aa2a020` | `9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4` (old_base) |
| Packaged vpsfreecz/linux | `refs/heads/vpsadminos-6.12.121` | `06c6191d104083b0d667f12bc3b7e9df20f2c397` (old_head) |
| kernel.org stable v6.12.122 | `52d76480c23a0f35e4329e8fe2c3fd50e8103e30` | `d55bde4653692400e0cbb40c5400b295da34bf82` (new_base) |

These are `git ls-remote` results. Local predecessor Makefiles report
6.12.121 and the target stable mirror's Makefile reports 6.12.122.
`old_base..old_head` is linear with 50 commits, including six without a
product prefix. The series alias points elsewhere. The remote advertised
no branch matching `*6.12.122*`. An existing version ref can only count
when it equals the independently verified final SHA. A matching name or
upstream release alone cannot establish the shipped downstream behavior.

## Package K • Linux source and candidate archive

Settled for lead release to implementer0 after the lead registers the exact
old-head worktree and initial tracking is committed. Exclusive ownership covers
the session's Linux topic, its replay paths, backup, owned scratch space if
needed, and Linux inventory/evidence in session Markdown. Keep the final remote
version ref reserved for the lead's post-verification publication step.

1. Follow the repository skill and both guides above. Keep
   `GIT_NO_LAZY_FETCH=1` throughout, including continuations. Deliberately
   acquire the exact required upstream objects, verify tags, peeled SHAs,
   Makefiles and old-base ancestry of both old_head and new_base. Check local
   instructions in the acquired trees. Save the full ordered old range and
   confirm no merges before replay. Preserve old_head under an exact dated
   local backup ref. Stop and reconcile any identity or scope discrepancy.
2. On the isolated topic use the runbook's
   `git -c rerere.enabled=false rebase --no-update-refs --reapply-cherry-picks --empty=stop --onto "$new_base" "$old_base"`.
   Inspect every patch, including clean transplants, generic fixes and the
   NFS/lockd tail. Check upstream interactions in scheduler/CPU view, memory,
   namespaces, networking and filesystems. Preserve both sets of behavior.
   Resolve conflicts at the logical owner with truthful provenance and
   version history. Keep unchanged patch versions. Only omit a patch with
   exact upstream equivalent, ancestry and source/effect proof. Escalate
   behavior changes or out-of-scope fixes to the lead.
3. This is a partial clone. For stalls or interruptions preserve uncertain
   edits and check HEAD, index, done/todo and the inventory before retrying.
   Follow the runbook's non-promisor scratch and read-only alternates route
   for demonstrated classification stalls. Acquire missing objects explicitly,
   never change shared configuration. Verify import head/tree and clean state.
   An owned rebase can be aborted back to the saved start after reconciliation.
4. Supply one Markdown row per old patch with full old and new SHA or exact
   upstream equivalent, disposition, rationale and focused evidence. Include
   final order, counts, range-diff, patch equivalence, actual patch and final
   tree inspection, conflict/empty decisions, marker and `git diff --check`
   results, history/provenance and migration conclusion. Verify new_base
   ancestry. Account for all differences and preserve logical boundaries.
5. Once that source is final, publish the **dated topic only** via SSH and
   verify exact remote equality. Obtain the archive-byte SHA-256 using
   `nix store prefetch-file --json "https://github.com/vpsfreecz/linux/archive/$new_head.tar.gz"`
   without unpacking. Hand off that exact SHA, URL, hash and evidence. Any
   source revision invalidates the corresponding pin, review and affected
   product evidence. Keep one final OS pin.

## Package O • OS catalog and product checks

Settled for implementer0 after the lead accepts K's final candidate and
verified hash. Own the OS worktree, index, checks, evidence and any fixes
within this package. The lead coordinates long checks and CI observation.
Only add `os/packages/linux/catalog/6.12.122.nix` and change
`stableKernelVersion` in `os/packages/linux/available-kernels.nix` in one
logical OS commit. Use the actual UTC date of first catalog addition. No
prior entry for 6.12.122 appears in the inspected staging history.

### Package inputs and invariants

The complete predecessor is
[catalog/6.12.121.nix](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/os/packages/linux/catalog/6.12.121.nix).
Its date is 2026-12-06, with no hold. Its sole build uses old_head and
`sha256-rBATvrQYoj7zXp6rf9Sdtjl+s9wIugVYNqCzpCX20yQ=`. Start the new
regular `{ lib }:` catalog file from that definition. Replace only the
date, Linux revision and Linux archive hash. Preserve these inputs.

- `builds."1"` with recipe `v1` and nixpkgs
  `3c1b4aef12b6d7161428c0a4caf721a9ebc69277`,
  `sha256-OLXAYm7X3o5DT6GcQrD/RzZ5EzR1gPrAja/KVTvVoYI=`. Verify this
  unpacked tree through the fixed resolver. The current OS lock selects
  `ff8c1669a92f2e940794464130164ea73ed8c9a6` for runtime userspace.
  Leave the lock and all retained package sets unchanged.
- Empty `kernelPatches`, no feature/config overrides or post-config patch.
  In `os/packages/linux/`, `packages.nix` selects the native build set,
  `default.nix` adds `bridge_stp_helper`, and `generic.nix` with
  `manual-config.nix` carries the 6.12 configuration and
  `randstruct-provide-seed-5.19.patch`. Preserve these, the existing
  before-6.18 module list, built-in source integration and native tools.
- Paired vpsfreecz/zfs `481845fca6ae3f61ca2262c1a5693a58ae364650`,
  `sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=`.
  `../../zfs/zfs235-free-account.patch` applies to the kernel-side
  built-in builder and external provider through `packages.nix` and
  `os/modules/config/kernel.nix`. ZFS userspace uses the same source
  with current OS pkgs and its own existing substitutions, without that
  kernel patch. Preserve the selected util-linux helper closure.

### Quick checks before independent review

Use the repository Nix environment, with no local kernel or test overrides.
Verify installed Overcommit hooks and inspect their config before signing
if needed. Require normal hooks including Nixfmt and KernelEntryCorrectness.
Run `git diff --cached --check` and the runbook's staged check
`python3 tools/kernel-entry-check.py check --as-of "$(date -u +%F)" --base "$(git rev-parse HEAD)" --index`.
Use `--base "$base" --tree "$head"` for a committed comparison.

1. Evaluate `nix eval --json .#lib.kernelBuilds`. Expect one new pair
   (6.12.122, 1) and every predecessor pair unchanged. Use the runbook's
   `lib.vpsadminosSystem` QEMU expression for stable and unstable and
   explicit 6.12.121. Verify resolved version, revision, recipe, native
   toolchain/pin, `modDirVersion`, sources, hashes, patch order and
   derivations. Inspect the new stable in both `boot.zfsBuiltin` modes
   using `boot.zfsBuiltinPkg` or `boot.kernelPackages.zfs` as applicable
   and `boot.zfsUserPackage` for userspace. Verify stable resolves to
   new_head and unstable still selects 6.18.49 build 1.
2. Verify `boot.kernelPackage.src` by realizing only the selected fixed
   output. Inspect its actual URL, byte hash and source derivation. Check
   both generated CI output drvPaths and use the repository's existing
   metadata assertions, without building any kernel at this stage.
   The examples below are planned probes from the OS root.

   ```sh
   nix eval --impure --json --expr '
     let f = builtins.getFlake (toString ./.);
     in (import ./tools/test-kernel-builds.nix { nixpkgsSource = f.inputs.nixpkgs.outPath; }).checks'
   nix eval --impure --json --expr '
     let flake = builtins.getFlake (toString ./.);
         probe = import ./tools/test-ci-kernel-inputs.nix { inherit flake; };
     in map (zfsBuiltin: (probe.selected {
       kernelVersion = "6.12.122"; kernelBuildRevision = 1; inherit zfsBuiltin;
     }).roles) [ true false ]'
   nix build --no-link --option allow-import-from-derivation false .#checks.x86_64-linux.zfs-package-parity
   ```

   `tools/test-kernel-consumers.nix` explicitly selects 6.12.121 in its
   stable fixture. Leave this existing pin alone and do not count it as
   a test of the new default.
3. Give the lead exact base/head pairs, the final two-file OS diff,
   consolidated commit history, K's complete ranges and correspondence,
   provenance, documentation decision, explicit migration conclusion
   (none expected), checks and gaps. Require independent final review of
   both committed deliverables and their relationship before long product
   checks. Publish the OS feature branch after review to avoid triggering
   self-hosted long runs prematurely. Reconcile any changed staging inputs
   and update affected evidence and review before proceeding.

### Product verification and integration boundary

Use the standard monitor workflow for long or uncertain checks. Prefer one
exact-head branch push and the resulting self-hosted jobs. Record run IDs,
attempts, tested SHA, job results and focused guest evidence. The two OS
paths trigger `Build all kernel versions`, `CI` and `Livepatch qualification`.
The runbook's “Verify the selected product” section describes the matrix
and directs maintainers to build the selected outputs and choose focused
VM tests. The patch-series policy requires proportionate, exact-head
product validation before version publication. The workspace verification
procedure likewise selects sufficient self-hosted jobs.

After the quick checks and independent review, **the two exact target
builds with their input/cache evidence and the focused runtime coverage
below suffice** for source promotion and integration, provided there are
no unresolved relevant failures or missing required contexts.

- Require both `ci-toplevel-kernel-6_12_122-r1` and
  `ci-toplevel-kernel-6_12_122-r1-external-zfs` on the reviewed candidate.
  The matrix uses `make OUTPUT="$output" toplevel` and publishes each
  signed closure/profile. Record the exact derivations and outputs, inspect
  the plan, selected native roots and closure including `kernel-dev`,
  `kernel-for-builtins-config-dev` and `kernel-build-inputs/`. Verify
  generated config, module release and ABI, external module build and
  provider match. Use the cache after publication. Diagnose any miss before
  a local compile and document the intentional-source exception if needed.
  Protect any locally reused outputs under verified, unique session GC roots
  and record owned test data and its release condition.
- Use ordinary `ci` results or focused native runs of the same reviewed
  source and pinned inputs for `zfs/boot-modes` (both guests,
  CONFIG_ZFS=y versus the resolved external module, snapshot/clone/rollback
  and send/receive payloads), `kernel/module-autoload`,
  `osctl/nfs-cancellation` (actual release and source, teardown and NLM),
  and the stable native/compat affinity cases of
  `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2`. Inspect any focused
  coverage called for by K, e.g. `firewall/conntrack` for conntrack changes.
  Use `./test-runner.sh ls '<pattern>'` then `./test-runner.sh test '<pattern>'`
  for gaps. Verify evaluated guest kernel and booted identity against
  6.12.122 and new_head. `kernel/vpsadminos`, the generic CPU-view machine
  and `kernel/vpsadminos-selftests` use unstable.

GitHub on 2026-12-14 at the initial staging SHA reported
`branches/staging` unprotected with checks and contexts empty and
enforcement off, `rules/branches/staging` returned `[]`, and the protection
endpoint returned “Branch not protected”. No required GitHub status was
identified. Honor any changed rules at integration. `Kernel entry check`
is advisory for PRs or manually dispatched. Its staged counterpart remains
mandatory. The weekly retention writer's separate gate does not apply.

Pending retained-version rows, unrelated livepatch checks or the remaining
broad CI suite may continue after integration once the above evidence is in
hand. Track those runs, keep their pending status explicit, and inspect
failures, including failed attempts before retries. A failure with possible
impact on the selected kernel, shared inputs or default configuration
blocks promotion until resolved or shown unrelated. Do not treat a partial
run as a green suite. Leave other branches' and default-branch CI alone.

For this two-file diff, expect livepatch discovery to select zero affected
sets. The literal selector change qualifies for the exemption, and neither
6.12.121 nor 6.12.122 owns a numbered batch. See
`docs/os/livepatches/process.md` under “Regression tests on the livepatch
target”, `tools/livepatch/discover.sh` and the selector-plus-new-catalog
fixture in `tools/livepatch/tests/discover-selector.sh`. Investigate a
contradictory result against the actual push range.

## Compatibility, recovery and delivery

Preserve userspace, on-disk state and pool features, interfaces, module options
and downstream behavior. No schema, protocol, API, client, migration
or coordinated fleet change is planned. Rebuild modules for the target ABI.
Keep numbered livepatches and their managing generations bound to their
original builds. Preserve old kernels, generations and cache inputs. Future
deployment would be separate, rolling, with a reboot per host and checks of
kernel, modules, pools and containers. Recover by booting the retained
matching generation while pool features and persisted state remain compatible.
An OS selector regression can be undone by restoring 6.12.121 through a
reviewed follow-up. Preserve published refs. No production activation here.

**Older-boot qualification belongs to a subsequent rollout.** The kernel
runbook's “Initial pinned baseline” sets the older-boot/new-configuration
check “before rollout”. The skill defers to that process and the repository
agent instructions address userspace ports. This update adds a new Linux
source version using the predecessor's established nixpkgs pin, v1 recipe
and ZFS pairing. It changes no existing build revision, userspace or
numbered livepatch target. No mixed-generation switch is required to merge
this update. Before a future rollout, qualify its actual older boot and
candidate configuration, checking the booted module tree, loaded stack,
pool health and payload through the intended transition. A fresh target
boot provides no such evidence.

The lead owns acceptance, review dispatch, Linux version publication and
approval-bound fast-forward integration into vpsadminos staging. No Linux
default/series merge, floating alias move or downstream tag. No claim while
developing, publishing feature work, reviewing, testing or waiting for CI.

1. After exact-head review and product verification, re-read
   `refs/heads/vpsadminos-6.12.122` at `git@github.com:vpsfreecz/linux.git`.
   If absent, publish only the tested SHA there. If equal, reuse it. If
   different, preserve it and escalate. Require fresh exact remote equality
   and record the full ref, SHA, consuming OS commit and archive hash.
2. Before claiming vpsadminos, confirm approval, reviewed final series,
   migration conclusion, passing evidence, clean feature head, hooks, saved
   comparison and fresh target preparation under the coordination guide.
   Reassess changed baselines outside ownership, including patch equivalence,
   changed inputs, quick checks, review and long checks as applicable.
   Keep the claim to the fresh target check, fast-forward with hooks, SSH
   push and remote verification. Resolve uncertain effects and release
   before CI or records. Confirm the exact OS head in remote staging and
   track resulting CI separately.

## NFSv3 compatibility finding • 2026-12-15

**The repair brief is ready for lead release. Hold Linux promotion and
OS integration until the repaired candidate passes.** The [first failure and
staging comparison](verification.md#nfsv3-remote-lock-reacquisition-failed)
show a relevant difference. On Linux `36e5266936bce294612791d92b1b0c56ea85a8fe`
and OS `e45fff3c7085e992a370f3afac89a5315f411485`, example 55 stopped
`nfs1`, observed continued exclusion and successful I/O in `nfs2`, then
timed out trying to reacquire the same lock after the release FIFO write.
On 6.12.121, staging job `151997754071` passed that example and the suite.
The [diagnostic trace](verification.md#candidate-diagnostic-confirms-the-retained-nlm-waiter)
now establishes that the server granted the stopped client's queued lock.

### Supported behavior and cause

The [container shutdown contract](https://github.com/vpsfreecz/vpsadminos/blob/e45fff3c7085e992a370f3afac89a5315f411485/docs/containers/administration.md#nfs-during-container-shutdown)
requires terminal cancellation of the selected client's namespace tree,
including NLM, without waiting for connectivity or cancelling siblings.
The [stable NFS fixture](https://github.com/vpsfreecz/vpsadminos/blob/e45fff3c7085e992a370f3afac89a5315f411485/tests/suite/osctl/nfs-cancellation-common.nix#L964-L1044)
additionally requires a surviving peer to retain exclusion until release,
reacquire after release, and allow the stopped peer to restart and remount.
These are real compatibility criteria for this server/client pairing.
Terminal local shutdown cannot guarantee delivery of CANCEL to an
arbitrary unreachable remote server.

- The VM's live boot mounts a tmpfs root and overlays the store
  (`stage-1-init.sh`, lines 79, 112 and 153–165). The console shows live
  overlay creation. The fixture creates `/srv/nfs-cancellation` on the host
  and `osctl-exportfs` bind-mounts the directory in
  `operations/server/spawn.rb` lines 276–282. The probe confirmed tmpfs.
  Both `shmem_file_operations` and the
  paired ZFS `zpl_file_operations` use generic POSIX locking.
- In `fs/lockd/svclock.c`, upstream stable
  [d8da1e4](https://github.com/gregkh/linux/commit/d8da1e421dd48486d0ef639ffc4045da893e39e6)
  changed both `nlmsvc_lock` decisions. The new helper treats files with
  no custom `.lock` as async capable. Previously a contended blocking
  generic request returned NLM blocked on VFS `-EAGAIN` and removed the
  temporary server block. Now `FL_SLEEP` permits `FILE_LOCK_DEFERRED`.
  Without effective remote cancellation, the holder's UNLOCK can wake
  that waiter, and `nlmsvc_grant_blocked` acquires before GRANTED_MSG.
  RPC errors and missing GRANTED_RES can cause repeated callbacks. Explicit
  denial already unlocks in `nlmsvc_grant_reply`. A dropped acknowledgement
  is indistinguishable from an unreachable client on timeout alone.
- The kernel.org 6.12.y tip still matched new_base on inspection. No
  matching remedy appeared in the 6.12 stable queue or mainline
  `svclock.c` history. `15824bb63a07` corrects the separate NFSD v4
  guard. Mainline `fa670101d8ba` serializes retry against server-side
  host teardown, which would require evidence of a competing resource
  scan. Neither change addresses an absent response by itself.

### Diagnosis and release decision

The [seven-case diagnostic](verification.md#prepared-nfsv3-diagnostic)
used the original failed guest's evaluated JSON and boot payloads. The
[snapshot comparison](verification.md#initial-vm-batch-passed-three-independent-suites)
accounts for `revisionDirty=true` through the wrapper's ignored runner
link. Keep the runner and evidence exit receipts distinct.

On tmpfs `00:18`, inode 1583, the initial nonblocking probe returned
`-EAGAIN`. The subsequent blocking LOCK from `nfs1` deferred at 591.998215.
The client's CANCEL task ended with `-EIO` and no server dispatch in
the loss-free interval. The server still showed its queued waiter after
`nfs1` stopped. The holder in `nfs2` unlocked successfully at 618.227197.
At 618.227765, the same saved request `67d1c25c`, owner `94cb7169`, acquired
the whole-file write lock without another client LOCK. Only then did the
server submit GRANTED_MSG. The holder's fd disappeared, the server WRITE
remained and the survivor's first reacquisitions failed. This establishes
the regression without assuming callback receipt or indefinite retry.
Staging's exact passing case suffices as the control. Retain the diagnostic's
terminal outcome separately. No additional baseline run is needed.

### Repair package • ready for lead release

Implementer0 owns the Linux topic, `fs/lockd/svclock.c` only, and the
dependent catalog refresh in O. Restore 6.12.121 polling behavior for
generic **server-side NLM** requests only. In `nlmsvc_lock` derive one
local boolean from `nlmsvc_file_file(file)->f_op->fop_flags & FOP_ASYNC_LOCK`.
Use it consistently for the wait path and duplicate-block guard. With no
opt-in, preserve the original wait intent for the NLM reply, clear
`FL_SLEEP` before VFS, and on `-EAGAIN` remove the transient entry. Return
blocked for waiting clients and denied for nonblocking contention.
Preserve GFS2/OCFS2 opt-in, custom non-async handlers, NFSD v4, the shared
capability helper, and client namespace shutdown, retry and isolation.
No grant expiry, forced unlock, lost-ack assumption, client retries after
terminal shutdown, fixture-specific exception or change to the assertion.

This affects all generic NLM exports on this kernel, including ordinary
ZFS files. Linux clients poll at a 30-second interval in `clntproc.c`.
The fallback preserves the previous behavior at the cost of the new prompt
callback for healthy waiters. Clients that wait solely for a callback can
stall as on the predecessor. See the [upstream series rationale](https://github.com/torvalds/linux/commit/09ee2a670d08b309f5cf93fdeaa97fedc22ee9b7).
Special-casing tmpfs would leave the same transition on ZFS. Changing the
client protocol or extending ownership decisions across namespaces is a
broader design and requires separate direction.

### Repair sequence and acceptance

1. **K then O, implementer0.** Append one distinct `[vpsAdminOS]` server
   policy commit to `36e5266936bce294612791d92b1b0c56ea85a8fe`. Explain
   stable `d8da1e421dd48486d0ef639ffc4045da893e39e6`, the lost-CANCEL
   transition, polling trade-off and validation in its message. Keep the
   reason for requiring explicit opt-in beside the decision. Verify the
   sole incremental diff and all three handler classes above, refresh
   K's range and history checks for 50 unchanged transplants plus one new
   owner, then publish the dated topic and verify the new archive bytes.
   Preserve the first candidate and its evidence. Consolidate O into one
   two-file commit against staging. Relative to the prior candidate only
   build 1's Linux rev and hash change. Keep `dateAdded = "2026-12-14"`.
   Repeat applicable quick checks and hooks against the actual staging
   base and final heads. Retain the established negative fixture finding
   if its inputs remain unchanged.
2. **Independent review, lead dispatch.** Supply the exact old and new
   Linux ranges, all 50 correspondences and the added policy patch,
   complete OS base-to-final series, final tree diffs, refreshed archive
   and two-mode derivations, history and migration conclusions. Require
   review of both final heads and their relationship before the OS
   feature push and long checks. Prior review covers the first heads only.
3. **V, implementer1 under lead coordination.** Use the two new target
   builds, signed closure and ABI checks above. Use exact-head CI evidence
   once, with native coverage for gaps. As soon as the repaired builtin
   image is available, check healthy handoff and the unmodified complete
   `osctl/nfs-cancellation` suite. Do not wait on unrelated matrix rows
   or repeat the failed candidate's diagnostic. Cover both ZFS boot
   modes, modules and stable native/compat affinity on the repaired
   kernel as above. Preserve earlier evidence at its tested heads.
4. **Healthy handoff, separate from suite acceptance.** Reuse the same
   NFSv3 guest, export, original setup and mounted peers in a short
   host-side check on a distinct file. Keep both clients connected.
   Have `nfs2` hold an exclusive lock, establish that `nfs1` cannot take
   it nonblocking, then start a single blocking waiter. Observe its
   contended server LOCK before releasing the holder. Expect the generic
   VFS attempt to return `-EAGAIN` without `FL_SLEEP`. Release `nfs2`
   and allow a bounded wait covering the 30-second poll plus scheduling
   margin. Require that same waiter to acquire and hold, exclude a fresh
   `nfs2` attempt, then release and allow `nfs2` to reacquire. Record
   boot identity, request ordering, timing, exclusion and cleanup. No
   added client retry loop can substitute for the original blocking call.
5. **Delivery, lead.** Resolve relevant failures, confirm approval covers
   the final scope, refresh the saved comparison, then follow the existing
   version publication and staging integration order. On failure retain
   6.12.121 as stable and preserve both candidates. No rollout.
