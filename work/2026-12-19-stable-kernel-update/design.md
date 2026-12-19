# Stable Linux 6.12.123 — implementation and verification brief

**Settled for lead release:** one dependent port and pin, not a series upgrade.
Use [plan](plan.md) for user scope and [state](state.md) for decisions and results.
`implementer0` owns the dated Linux and vpsAdminOS topics and their evidence
through fixes; the lead releases packages, coordinates verification/review,
and owns approval-bound publication and integration. Sequence all topic/index,
rebase and commit operations under one owner per repo; transfer clean heads to
lead explicitly. No changes to shared checkouts, fleet, unstable, historical
builds, locks, recipes, livepatches, test defaults, workflows or product docs.
This run changes no documented interface or operating procedure.

## A. Linux candidate — ready after topic registration and acquisition

* Fresh `vpsfreecz/vpsadminos` default `staging` at
  `f3f47a6fb74ac453e390240d8c70af6493448ee8` selects 6.12.122 build 1.
  The controlling `os/packages/linux/catalog/6.12.122.nix` pins **old_head**
  `94fd94e70368d92109f5191be0ca9c37cbf208fd` (`vpsadminos-6.12.122-2`),
  not `.122` or the floating series. Its unprefixed final GCC 16 backport
  matters. No `*6.12.123*` ref on `git@github.com:vpsfreecz/linux.git` at
  preflight. Recheck before publication; never replace an existing release.
* Upstream stable Git (`git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git`),
  exact final tag object → peeled commit from `git ls-remote`:
  * `v6.12.122`: `52d76480c23a0f35e4329e8fe2c3fd50e8103e30` →
    `d55bde4653692400e0cbb40c5400b295da34bf82` (**old_base**).
  * `v6.12.123`: `86795ebaf6b9a32bd972308347895fead946de25` →
    `013075f5de70b3c9e3d12bd3fd15e18faad91552` (**new_base**), not RC.
  * Partial clone: export `GIT_NO_LAZY_FETCH=1` throughout. Deliberately
    acquire exact refs/objects (new commit absent at preflight); verify tags,
    peeled IDs, Makefiles including empty EXTRAVERSION and ancestry of old_base
    in old_head and new_base. No root Linux AGENTS at predecessor; check target.
* Apply OS `skills/update-kernel/SKILL.md`, `docs/os/kernel-updates.md` and
  `docs/os/patch-series-policy.md` in full. Save exact dated backup of old_head,
  predecessor catalog and complete ordered inventory **before** replay. Verified
  old_base..old_head: 52 commits, no merges. Inspect all, not just prefixed
  patches. On isolated topic starting at old_head use the runbook linear rebase
  (`-c rerere.enabled=false`, `--no-update-refs --reapply-cherry-picks
  --empty=stop --onto "$new_base" "$old_base"`). Preserve upstream and downstream
  semantics; investigate every change, conflict or empty result. Keep source and
  generic/toolchain fixes in Linux, fold repairs into logical owners, preserve
  authorship/provenance, advance patch version and history only for real changes.
  If interrupted preserve edits and reconcile done/todo, HEAD and index against
  inventory before resuming or aborting in the owned checkout. Use the runbook
  non-promisor scratch recovery if necessary; never change shared promisor config.
* Deliver complete old→new Markdown correspondence in session evidence, one row
  per logical commit with disposition, rationale and focused checks. Omission
  requires exact upstream equivalent, ancestry and actual effect. Review each
  patch and final tree, counts, patch IDs, `git range-diff`, `git diff --check`,
  markers, order, package patch overlap and clean topic. Escalate behavior loss,
  new prerequisites or scope expansion. Once final, publish only the dated
  preparation branch under lead allocation; verify full remote SHA for archive
  access. This is **not** version publication.

## B. OS build and stable selection — gated by A's immutable archive

* In the OS topic from fresh `staging`, add `os/packages/linux/catalog/6.12.123.nix`
  and change only `stableKernelVersion` in `os/packages/linux/available-kernels.nix`.
  Preserve `unstableKernelVersion = "6.18.49"`, old builds and revision default 1.
  One focused OS commit. Use first catalog UTC date, `{ lib }:` and `builds."1"`;
  use full new_head and **archive bytes** from `nix store prefetch-file --json
  "https://github.com/vpsfreecz/linux/archive/$new_head.tar.gz"` (no unpack).
* Carry `.122` recipe `v2`, empty `kernelPatches`, no additional config/features
  or post-config patches; keep paired ZFS `481845fca6ae3f61ca2262c1a5693a58ae364650`,
  its hash and `zfs235-free-account.patch`. Check actual config/build patch order:
  prePatch integrates prepared ZFS only for built-in; `bridge_stp_helper` then
  catalog patches then `randstruct-provide-seed-5.19.patch`, no extra post-config
  patch. Both kernel-side providers use the selected package set and ZFS patch;
  userspace uses current OS pkgs and the same ZFS source. Verify rather than
  assume compatibility; no duplicated source fixes or edits to shared recipes.
* **Do not copy the old nixpkgs pin.** Follow root `inputs.nixpkgs` in candidate
  `flake.lock` to GitHub NixOS/nixpkgs: currently `d33083e70a19ddc785e800fe616d5458c4651efb`,
  `sha256-L+QR2/Mrnz3s/osFfYnHwhWvRuLm4gRwi0CdcWtnN8Y=`. Require independent
  `nix store prefetch-file --unpack --json` of that nixpkgs archive, evaluated
  pin and `nix hash path` of resolved tree to agree with lock at authoring,
  committed review and refreshed integration base. Resolve drift before merge;
  re-pin only the new entry and repeat affected qualification.

## Gates and evidence

1. **Quick, before review.** In OS `nix develop`, check formatting, actual
   Overcommit installation/trust and ordinary hooks. Stage only both files;
   `python3 tools/kernel-entry-check.py check --as-of "$(date -u +%F)" --base
   "$(git rev-parse HEAD)" --index`. Check committed range/diff and clean tree.
   `nix eval --json .#lib.kernelBuilds`; use runbook QEMU role evaluation for
   stable/unstable, retained builds vs base and both new ZFS modes. Check release,
   module ABI, source URL/hash, Linux/config/ZFS derivations, patch inputs and
   root lock proof. Realize just `c.boot.kernelPackage.src` to prove fixed output.
   Evaluate both `ci-toplevel-kernel-6_12_123-r1` and its `-external-zfs` drvPaths.
   No unexpected kernel compilation. Record exact inputs, commands and results.
2. **Independent final review before long checks or OS push.** Lead requests
   retained independent review of both committed ranges after quick passes. High
   risk (host/isolation, ABI, mixed versions); general, architecture, scope and
   risk lanes. Include direct patch review and correspondence, package inventory,
   sorted-out history, full series/diffs, one final pin, no migrations, docs
   rationale, known gaps and rollback. Resolve blockers and disposition important
   findings; recheck changed inputs. Neither CI nor review alone authorizes merge.
3. **Product checks on exact pair.** Push OS topic after review; `os/**` triggers
   CI and `os/packages/linux/**` triggers **Build all kernel versions**. Monitor
   actual workflows/jobs and record SHA, run/attempt, results and logs. Kernel
   entry workflow is PR/manual, not a push gate. Use existing monitored builds
   (`make OUTPUT=<above-output> toplevel` for each mode), verify both selected
   jobs, outputs, build-input roots, cache copy/profile and availability. Prefer
   their signed substitutions; stop and diagnose misses before duplicating builds.
   Protect needed outputs in owned registered roots and account for temporary data.
   Require executed stable `zfs/boot-modes` (both guests, provider provenance,
   module loading and data), `kernel/module-autoload` and `osctl/nfs-cancellation`
   (release/source, NFS/NLM) plus checks for adaptations. Use exact CI evidence
   where proved; otherwise select and run via `./test-runner.sh ls` / `test`.
   Tie evaluated guests and actual boot release, source, ABI and module trees to
   the candidate, not an override or uname alone. Diagnose failures, no blind
   retries. No workload duplication or unrelated suite expansion.
4. **Delivery by lead.** Refresh target and final history; on change assess
   patch equivalence, lock/recipe and test impact, repeat quick and affected
   review/product checks. Preserve exact-head requirements. Only after direct
   and independent review and qualification, check then publish verified Linux
   SHA non-force to `refs/heads/vpsadminos-6.12.123` if absent, accept identical
   only; stop on mismatch. Record fresh remote equality, OS commit and catalog
   rev/hash. No Linux default/series merge, alias move or downstream tag. Retain
   published sources; later fixes need a new numbered branch and requalification.
   Capture OS comparison, verify final target, head and approvals, use a short OS
   merge claim, clean temporary target and `--ff-only` with hooks, SSH push and
   remote proof, then release before monitoring staging CI. Record unresolved
   checks honestly; no lifecycle workaround if Linux publication isn't represented.

## Recovery and compatibility

No deployment, pool feature enablement, schema/API/protocol or fleet config
change. Mixed nodes are expected; no synchronized upgrade required. A future
rollout needs its own approval, older-boot/new-config verification (including
active livepatch stack as applicable), then incremental reboots. Rebuild external
modules; never reuse old ABI or transfer livepatch qualification. Keep old
catalog entries, boot and livepatch-managing generations and cache inputs.
On failure withhold publication/integration; if later needed restore the prior
selector via a reviewed change, or boot the retained generation only while
persisted state and pool features remain compatible. Never rewrite a release ref.
