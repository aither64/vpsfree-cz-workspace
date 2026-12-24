---
lifecycle: active
---

# Stable container `sysinfo()` load averages: successor

## Current phase: review accepted; candidate source-cache approval gate

At 22:32 UTC R2 returned clean registered OS head
`f28e08b735e7b5270c8b7bbd78e2b4878c0f313b`, tree
`c1b9ad86d417fc7d9e90e40d3b52125062f45b27`. Lead accepted exact head,
scoped six-path change (+78/-14) and comparison; final seven commits,
44 paths +1616/-231 from `71a6ab2c`, no migrations, only R amended.
Recovery `refs/backup/2026-12-23-sysinfo-loadavg-backport-resume/2026-12-24-pre-r2-5f25f4e2`
retains previous head. Handoff and full series/diffs/checks in
`/tmp/2026-12-23-sysinfo-loadavg-backport-resume-os-hook.zNBsASVM/R2-release.pXrlpadT/`.
Normal hooks, nine RSpec examples (0 failures), strict docs, bounded Nix
predicate/laziness/selection checks passed. Stable/unstable match removal-only
comparator; ordinary .113/.120/.122 eligible with normal stack readiness;
.48 parent retained empty with same normal .48.1 boot/readiness, no loadavg
script/labels. Captured offline overlay fixtures match expected selection;
.48 digest-only artifact fixture is synthetic. No runtime qualification.
Same retained reviewer0 assigned new independent review of affected four
lanes at high overall risk, packet
`~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.final-review.f28e08b7.md`.
Saved Sol/xhigh, no override; confirm actual settings with returned report.
Only changed selection/supported CI contract and final history require new
review; prior accepted source/guard checks stand absent contradiction.

At 22:39 UTC reviewer0 returned all four lanes (:540–544), actual retained
`codex-lb/gpt-6.2-sol` xhigh, no override/fallback. No Blocking or Important
findings. Confirmed exact full clean ranges, both diff hashes, seven OS/one
Linux commits, no migrations, repeated streams or obsolete v3/W/S/native-only
history. Three numbered payloads match Linux byte-for-byte; one .123 repin
with folded guard. Architecture and risk confirm one lazy renderer selection
after overrides, no extra machine evaluation or forced excluded bodies, all
metadata/runner/inventory routes share scripts, exact empty lookup fails
clearly before VM, glob discovery has no row, normal readiness preserved.
Existing downstream pins do not use the opt-in. Accepted two Advisories:
maintained no-build predicate regression would be useful later; current
temporary fixture covers the boundary, no new harness in this release.
Document singleton `default` naming after filtering in a future docs pass;
existing parent naming means `parent#*` omits it while exact `#default`
works. No impact on named loadavg or generated CI selectors; preserve
path schema, no further edits/review. Exact final runtime and real older
capture activation/qualification still pending. Await explicit authorization
of exact candidate tar-only signed normal cache publication (asked again
after R2 return); push permission standing, no merge/deployment approval.

- [x] Deterministic Git source; clean consolidated series and guard fix.
- [x] R2 predicate implementation and bounded checks; .48 exact exclusion.
- [x] Fresh independent R2 review accepted; two nonblocking follow-ups recorded.
- [ ] Exact candidate tar publication approval, deployed cache preflight,
  signed ordinary publication, retained profile and cold substitution.
- [ ] Push approved exact OS feature branch, check fresh CI/runtime.
- [ ] Final readiness; no integration/deployment approval.

Workspace: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-23-sysinfo-loadavg-backport-resume/.

### R2 decision history (superseded intermediate steps below)

At 22:00–02 UTC the user objected that CI may run older kernels which
require the new sysinfo livepatch. The blanket `services.live-patches.enable`
force in the ordinary standalone loadavg test is wrong; it also excludes
captured livepatch regression routes. At 22:02 UTC the user explicitly said
"remove it and proceed". Remove only this force and related native-only
comment/wrapper; keep ordinary stable selection, explicit unstable and old
kernel selection, shared assertions and normal livepatch policy. Architect0
owns short §R2 correction brief and focused acceptance, including honest
unsupported old-kernel case if applicable; no added bypass or duplicate test.
Implementer1 finishes the separate narrow guard consolidation (unchanged R)
and then releases its writer. No release/CI until R2 review and signed cache
substitution; the separate cache publication approval is not inferred.

At 22:05 UTC architect0 settled §R2 (`design.md:753`) and implementer1
received the released writer from clean `5f25f4e2d`. Restore direct
`extraConfig = loadavg.machineConfig;` with the stable-selection opt-out
unchanged; fold into R. Inspect ordinary CI autoload readiness and captured
overlay eligibility under explicit old base versions for .113.8/.120.2/.122.1
and .48.1. .48 lacks the loadavg fix (old kernel reads global get_avenrun,
its stack contains affinity/nfsd only); expect an honest failure if selected,
not an exclusion or new fix. Default .123 and named .49 native with no
matching sysinfo livepatch. Actual final checks and runtime pending.

At 22:08 UTC user clarified 6.12.48 is used only on backuper2.prg, which
does not run containers. Do not backport the fix there; test need not fail
on that kernel. Supersede §R2's report-only .48 failure expectation. Architect0
owns the smallest existing exact-version exclusion (including standalone and
shared/umbrella cases if needed, ordinary and capture routes); implementer1
continues other checks and pauses final return until the revised brief. No
broad skip, host-name branch, new framework or kernel fix.

At 22:09 UTC the user delegated the final choice between a narrowly scoped
exclusion and a .48 backport if genuinely simpler. Architect compares existing
test conventions with the additional livepatch/qualification burden; prefer
the smallest maintainable solution. Removal-only private R2 comparison
`cd6a5aa2e65e2cb946ef317cc7656fd28c2f1af1` (tree
`ce1d5b9e0a220789e95540a09de3abe8fbbdf066`) has normal hooks passed;
registered head still `5f25f4e2d`, final return held for settled decision.

At 22:11–14 UTC user preferred a reusable clean kernel-version condition,
specifically nixpkgs lower/greater version comparison patterns. Settled
§R2 (design hash `3b41794fd9ec57b1bd8cd629cb5a5d04abdc0042`): optional
per-script `whenKernel` predicate on a lazy direct-guest base-version map,
renderer filters once before metadata/JSON, no predicate means unchanged.
Use the normal Nix version comparator, exclude only 6.12.48 (no broader
cutoff or .48.2). Empty parent publishes no scripts/eligibility; explicit
lookup gives clear unavailable error. Bounded renderer and runner specs,
docs, ordinary and captured selections. Removal-only comparator proved
171 parents/302 stable CI scripts, ordinary older stack readiness, stable/
unstable no matching stack, all four captured overlay eligibility restored;
source/ZFS and numbered CI projections byte-equal to T4 (`:521`, `:526`,
`R2.MMOGQQCP/comparison.txt`). Not runtime evidence. At 22:14 sole OS writer
implementer1 released amended brief after capacity confirmation. Preserve
comparison and recovery, normal hooks, return registered exact clean head
for fresh targeted independent review. No push/cache/build/VM in this step.

At 21:34 UTC on December 24 T4 returned the clean registered OS feature
branch at `e2cece5ff25b3bd982b27226ae8ed681c035648b`, tree
`15b90e765abc11b58076caec65a4eb85f5e90d89`; Linux remains
`22b531a15b21fb6631fecb059e1684163570d626`. T1–4 accepted. No merge,
push, cache publication, final product build or final VM run. The reviewer
received a new exact two-repository packet
`~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.final-review.e2cece5f.md`
for four lanes at high risk (host behavior, immutable build identities and
operator recovery). Same retained reviewer0; saved codex-lb/gpt-6.2-sol xhigh,
no override/fallback. Final review is pending. Separate exact tar publication
approval requested at 21:19 UTC; no operator response yet.

- [x] Deterministic local source and independent byte comparison.
- [x] Clean history without v3; exact compatibility/CI-routing and quick checks.
- [ ] Independent final review and resolution of findings (one Important guard hardening in progress).
- [ ] Authorized candidate cache publication, signed readback and empty-store substitution.
- [ ] Push exact approved OS feature branch to check workflows, then fresh stable native coverage.

**Final review returned 21:46–47 UTC:** reviewer0 confirmed actual saved
`codex-lb/gpt-6.2-sol` xhigh, no override. No Blocking findings. Important
(:488–489): `tools/kernel-entry-check.py:331–402` exact one-time .123 catalog
exception allowed modified new recipe blobs/modes on first adoption, guarding
them only after adoption. Accepted fix: bind the three exact reviewed
`git-tar/{source.nix,environment.nix,policy.json}` blob/mode identities in the
exception and add negative base→adoption fixtures; owner implementer0, only
checker and tests, private patch. Consolidate into T2 and replay T3/R unchanged,
retain prior review head and verify product identity. Advisory: lazy
`gitTarSourceChecks` has no tracked caller. Retain the directly forced focused
evaluation check; no new wiring or unrelated testing framework in this fix.
Recurring stable VM selection is a separate verified CI discovery requirement.
General/scope confirmed full merge-base ranges, seven OS/one Linux commit,
no repeated pins, migrations or old v3 history; C/D/E payloads match Linux.
Architecture/risk confirmed shared .123 archive, retained drv/output parity,
native/compat semantics and stable/unstable selection. Pending signed cache
prewarm/cold substitution, remote Git miss/backup completeness, final exact
products and runtime. No external actions in review. Integration held until
the Important fix is accepted; approval is separately pending.

At 21:55 UTC accepted implementer0's checked two-path fix `f327582869f2a9261fe57a700e79a4822055c943`
on reviewed e2cece5f, expected final tree `e8c640e37d93cb9fc44b455cbf28d789da98f334`.
Receipt `~/.cache/2026-12-24-sysinfo-loadavg-backport.T2-review-fix.W2oqMz2U/`
(`T2-review-fix.patch` SHA-256 `0c3e0f8f767a6218ee5f4c30455b8b6bc8ae85e280ed107ac0c69490a52a48fa`).
Exact reviewed recipe modes and blobs checked; 13 entry/35 retention, normal
hooks, actual adoption/range and 27 negative cases pass. Disposable index
proof of folded T2 tree `89f39ce644449245b8bd3b1190ccd9abd499fecd` and unchanged
T3/R replay yields expected final tree. Released implementer1 to consolidate
under normal hooks, preserve review recovery ref, verify exact delta/product
identity and return clean registered branch. No source/catalog/CI change.

Guard consolidation accepted at 22:02 UTC: registered OS
`5f25f4e2d16efd3c5fb6da6bca0d3e1ef07acab1`, tree
`e8c640e37d93cb9fc44b455cbf28d789da98f334`; T2 `238eb6773655f236a0e6e36be6cd15d55d7e90e8`,
T3 `e4ab8bc1d8cfd795a6e13ca998f8125ca5869d57`, R unchanged. Normal hooks,
13 entry/35 retention, seven real ranges, exact two-path reviewed fix and
27 negative receipts, fresh both-mode and numbered CI/source identities plus
stable registry/direct/batch identical to T4. Recovery ref
`refs/backup/2026-12-23-sysinfo-loadavg-backport-resume/2026-12-24-pre-t2-review-e2cece5f`.
Receipt `/tmp/2026-12-23-sysinfo-loadavg-backport-resume-os-hook.zNBsASVM/T2-consolidated.hr2miF7H/`.
No migrations, no stale approaches, writer released. R2 is separate and
will need targeted independent review before integration gates.

### Git-based source bootstrap decision and evidence

At 20:50 UTC on December 24 the user rejected reliance on the availability of
GitHub's archive endpoint for the initial source preparation. The optional
retry was cancelled with no retained bytes (architect0 confirmed termination).
S1/S2 remain parked, S3 and R preserved. Architect0 compares existing recipes,
stock `fetchgit` from known local Git objects, and immutable archive hosting
using existing infrastructure. Implementer2 owns a bounded offline evidence
probe of the stock fetchgit fixed-output identity, not implementation. Await
design and evidence before selecting a replacement. No publication or new
infrastructure approved.

Offline proof returned at 20:57 UTC: locked nixpkgs `1fbe61b5…` stock
`fetchgit`, using the full reviewed Linux revision and local Git objects,
name `source`, submodules/LFS/leaveDotGit disabled, produced the recursive SRI
`sha256-UzAMrVkPgGahunRXXo0C4oI0+9OSNbEgD5rETRC37/0=`. Both local and
canonical Git URL derivations evaluate to
`/nix/store/51n09vx97c2jsd9904fycda2r66hm7by-source`. Private-store import
and path validity passed (NAR 1,508,145,552 bytes, empty references, all
86,749 tracked paths/modes). Evidence:
`/tmp/2026-12-23-sysinfo-loadavg-backport-resume.fetchgit.qxEPw3XN/`.
This establishes local bootstrap, not remote cold fetch or cache readback.
At 20:59 UTC the user delegated the choice of the cleanest and most reliable
solution, including whether to modify livepatches. Lead chose §T's new
`git-tar` recipe rather than changing the protected livepatch consumers:
use this verified tree with a small deterministic,
ordinary tar-producing derivation, preserving existing consumers and all
retained slots; root and retain the tree and Git objects for recovery. No
supported independent Git mirror or immutable archive host was found. A
prewarmed, verified binary-cache hit before CI should be a release gate under
the new reliability requirement; authorize the exact cache write separately.
The normal double-miss fallback uses public Git transport, not the GitHub
archive service. A retained complete Git clone permits offline recovery;
independent backup/mirror retention is still to be arranged. No external
availability guarantee.

| Package | Owner | Current status |
| --- | --- | --- |
| T1: stock fetchgit and deterministic tar adapter | implementer2 | Accepted private `2aeff307bf75d693fc193c0349083dc82cc5e855`, parent `0651c68e9`, tree `9bac3e47734a01fd453e58dfdff064d8e8757a76`. Exact five-path transfer `t1-git-tar.oOvqEQii/T1.mbox` (SHA-256 `a2fb25a4892dc1a89761b661b1294c79a27642e6318fe24bb415d0963aa41130`); normal hooks and `gitTarSourceChecks=true`. Two independent canonical sandboxed offline packs byte-identical (89.745 s and 238.992 s including checkout/object proof); all 1 commit, 5759 trees, 86189 blobs rehashed offline, no lazy fetch despite promisor config. gzip, sole safe root, `kernel/sys.c`, 86687 files/62 symlinks, extracted NAR exact. Tar 247437948 bytes `sha256-fdlaKlN2MuyJ2+C7d4sbaPiSqN4jEGUEYmT+0zHZcSE=`; NAR 247438064 `sha256-rSIWOqsi/TmwpZ6VaMhfYzK+n1hGC/YPA5kQUptuUUc=` refs empty. Both outputs rooted separately in `t1-git-tar.oOvqEQii/{pack-preflight,pack-second}/roots/{tree,tar}`. `pack-comparison.json` SHA-256 `506d5b4a28b5b59571915efa2bdf54e8a01e5cb4b4fc5528c111705dc78c0529`; exact snapshot proof, not historical completeness or independent backup. |
| T2: exact transition and guard | implementer0 | Accepted private `6da438ef600fdbdfd0002e560bfe295e17f68b41` on T1, tree `2de320429a39db5807026433d2b82c39256c1fa8`, `~/.cache/2026-12-24-sysinfo-loadavg-backport.T2.mGwWxkQN/T2.mbox` (SHA-256 `e475abb1060c652a74aaee5d2de777800d181e693da6dd6d95c95e37e056472a`). Exact catalog blob `23921f27…` → `2bbe16f4…`, one-way guard, 13 entry/35 retention, combined committed checks against base/T1/staging, normal hooks, simulated recipe retirement, stable/r1/version-only and both ZFS modes equal; r2 rejected. Both modes select `abr0d9dag…tar.gz.drv` → `zdbmpzdy77drvqbhcw740sqj930dwsba-…tar.gz`. Real evaluated identities in `configured-check/identities.json`; no realization from T2. |
| T3: update instructions | implementer4 | Accepted private `19f407005aae65defe5398db161791b38d39d4b7` on pre-v3 base, tree `c50e1283cc8420b2168cf5793506823653d5f4a0`; `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.T3.uN8mof/T3-final.mbox` (SHA-256 `30775b245096a08551cbb409b5e3bf48051847283ce780f0bed4e629fe6dd65e`). Three documentation paths, normal hooks, make doc, strict MkDocs, skill, 27 links/22 fragments, 19 shell/2 Nix parses, 9 rendered examples. T1 and T2 identities verified; mandatory signed readback and cold substitution before first CI, normal misses afterwards, separate cache-write approval. Replay T3 not S3. |
| T4: assembly and recurring stable CI | implementer1 | Accepted at 21:34 UTC: clean registered `e2cece5ff25b3bd982b27226ae8ed681c035648b`, tree `15b90e765abc11b58076caec65a4eb85f5e90d89`; base `71a6ab2c`, unchanged C/D/E, exact T1/T2/T3 and R unchanged patch. Recovery ref `refs/backup/2026-12-23-sysinfo-loadavg-backport-resume/2026-12-24-pre-s-004802f38`. `HANDOFF.md` under `/tmp/2026-12-23-sysinfo-loadavg-backport-resume-os-hook.zNBsASVM/T4.8ainZaLl/`; full diff SHA-256 `d493978e43c3322cc1891e75954f914ee5d7a76522f96f9a671f94ee3d26b92b`, seven commits/39 paths/+1520/-226, no migrations. Normal hooks, 13 entry/35 retention, strict docs/skill/range pass. Seven retained builds and 12 pre-W producers match drv/out in both ZFS modes; nine original producers match base. .123 all consumers and both numbered direct CI src links use exact tar. §R registry/direct/batch, 171 parents/302 effective scripts, stable `.123` and explicit unstable `.49`, four overlay projections match; evaluation only. No push, cache or long tests. |
| Cache retention preflight (local only) | implementer0 | Passed 21:17 UTC, Nix 2.35.6, `~/.cache/2026-12-24-t-source-profile-probe.ESRMJ2Vp/probe.log` SHA-256 `467ca67e494f369ff1246e941dd23dca9e4805045c9731ea6050545309c8c3c0`. Direct synthetic regular-file generation listed as GC root and survives real isolated GC (unrooted control deleted); ordinary store read-only, state/socket hidden. Exact planned tar `/nix/store/zdbmpzdy77drvqbhcw740sqj930dwsba-linux-22b531a15b21fb6631fecb059e1684163570d626.tar.gz`, profile label `candidate-kernel-source-6.12.123-r1-22b531a15b21fb6631fecb059e1684163570d626`, `/nix/var/nix/profiles/ci-<label>-profile`. Cached config b67bf83d/c064bea0 daily candidate 90d expiry; deployed policy, GC window, conflict check and publisher identity unverified. No remote contact/write. |

The user clarified that a warmed binary cache should avoid GitHub downloads;
a normal cache miss may still download from GitHub. They asked to rework the
cache-only `v3` source recipe on December 24. Retain the Linux fix and the sole
patched 6.12.123 slot. Prepare the exact ordinary `fetchurl` output for the
existing cache path. At 08:12 UTC on December 24 the user explicitly authorized
pushing the reworked vpsAdminOS feature branch to check its workflows. Nothing
authorizes a default-branch merge, Linux release ref or deployment. The exact
Linux SHA is already served by GitHub from an existing candidate ref; a new
Linux push is unnecessary. `architect0` owns the minimal rework brief. Do not
invent the GitHub archive hash or substitute a separately exported tarball.

On December 24 the user required recurring stable-kernel coverage now that the
fix is backported. The unchanged, existing ABI test passed on the exact native
6.12.123 image in a one-off local VM (166 examples); ordinary discovery still
routes that case through a 6.18.49 wrapper. The follow-up must make the standard
CI path exercise the stable kernel without a temporary override, a duplicated
suite, or weakened assertions. `architect0` owns the selection and verification
brief (settled in [design §R](design.md#r--recurring-native-loadavg-coverage-settled-december-24)).
Starting OS head: `8ecc1f99fac4244b232b46e25ecac79f23668690`. The native fixture
will follow the configured kernel, and disable livepatches only in that guest
so an installed patch cannot mask a native regression. Existing unstable and
livepatch selectors must keep their coverage. No change to the prior
publication, integration or production boundaries.

Prior local milestone: register only the patched 6.12.123 build, build it and the three livepatch artifacts through ordinary repository targets, and leave ordinary livepatch boot loading enabled. Complete a focused native smoke, not a bespoke harness or full compatibility matrix. This milestone did not publish or deploy anything; its native runtime evidence is for the prior v3 inputs.

The saved plan, design, state and manifest were read in their working-tree form. No predecessor state was changed. The previously completed cache access rollout and org configuration integration are excluded. The successor's Linux worktree is registered and clean at `22b531a15b21fb6631fecb059e1684163570d626`; no new Linux changes were needed. The OS worktree was admitted at `71a6ab2cb0149677c1e9c9afb7284602f5ff7d01`; it is now clean at `004802f389dea8452b809ccff175f8634f4b2592` (stable test selection on the historical v3 head `8ecc1f99fac4244b232b46e25ecac79f23668690`). The ordinary `fetchurl` topic remains isolated and incomplete.

- [x] Read saved handoff and identify the fresh same-session team.
- [x] Check Git writers and pending tracking operations; no matching active writer or pending tracking sync found at initial inspection. Recheck before each mutation window.
- [x] Verify the saved linear livepatch chain and compare it with the local staging preimage. Its 19 paths do not collide. Changed upstream livepatch validation and fixtures require fresh checks after transfer.
- [x] Reconcile the retained source-tool and docs changes; accept the saved archive, its fixed-output identity, and the selected lock binding for preparation.
- [x] Verify normal OS worktree admission.
- [x] Replay the candidate commits and verify all 19 paths, commit provenance, and ordinary hook exits. Quick checks on this head are separate.
- [x] Commit the first wrapper, v3 catalog and docs series. Historical head `d027b8c0a5c9b2a6a6c2e965c3b5dd7edf77b7b5` is retained as provenance for the prior focused check and original artifact launch, not as the delivery head.
- [x] Exact focused check passed at `d027b8c0` (199 manager tests, two plan assertions, and all three gate logs). Offline discovery evaluation exited 0; reporting hit a stale absolute `jq` path (127). Replaying raw JSON through installed `jq` and the repository's discovery command emitted all expected rows and declarations. The original wrapper invocation was not a clean end-to-end pass.
- [x] Independent review of `d027b8c0` and the Linux commit; review follow-up needed on the corrected scope and final committed head.
- [x] Prove that the patched kernel in the sole 6.12.123 build slot 1 evaluates to the same source, kernel `out`/`dev` and paired ZFS derivations and outputs as the admitted build in both ZFS modes. Scope: immutable private catalog-only comparison, not a toplevel or boot comparison.
- [x] Update retained `.113` and `.120` fixtures: exact local commit `20a4e62adbee80c7f53753c291d83fc3ec583d6d`; five offline evaluations passed, C/D/E producer identities match planned artifacts, and ordinary hooks passed.
- [x] Replace the unused original 6.12.123 registration and streamline the kernel-update procedure. Final six commits on the unchanged staging base; no temporary r2 registration, no migrations, no lock change. The existing stable default follows the replaced slot; ordinary livepatch boot loading remains enabled for compatible configured nodes.
- [x] Exact final focused check passed on the ordinary daemon at `0af418297`, with 199 manager tests, two synthetic plans, capture verifier, CI tools closure, generic handoff and safety matrices green. The committed source envelope and two verifier wrappers changed from `d027b8c0`; no prior aggregate pass carried forward.
- [x] Capture exact final portal comparisons; live Repositories API confirmed both revision pairs. Linux's separate frozen review preserves the existing broader comparison.
- [x] Independent full-range review completed at 22:39 UTC after quick checks and comparison capture; no code or scope blocker. Two direct prose follow-ups before the runtime release.
- [x] Both directly reviewed docs fixes verified; exact OS comparison captured and live, Linux unchanged. Full tree difference from reviewed `0af418297` is only two Markdown blobs (+5/−1). No suite or independent review rerun for prose-only remediation.
- [x] Build and verify the exact final 6.12.123 builtin kernel artifacts and all three retained-kernel livepatch producers.
- [x] Run the reviewed, isolated runtime smoke with the exact native 6.12.123 image: 166/166 examples passed, one stock VM test, exit 0.

| Package | Owner | Current status |
| --- | --- | --- |
| Successor design and release boundaries | architect0 | Settled in [design](design.md); the runtime route remains a preflight requirement |
| Staging, livepatch chain, retained fixtures and assembly | implementer1 | Returned the final six-commit series to the registered successor at 22:24 UTC; clean post-checkout, only the registered ref/worktree moved. Local backup `refs/backup/2026-12-23-sysinfo-loadavg-backport-resume/2026-12-23-pre-assembly-20a4e62a`. Receipt `/tmp/2026-12-23-sysinfo-loadavg-backport-resume-os-hook.zNBsASVM/final-assembly.aniIxokN/`. Canonical patch bytes, zero-fuzz application, hooks, normalizer and strict docs passed. Both ZFS modes confirm retained CI projections, four mode-specific roots and exact C/E/D producers. |
| v3 recipe and explicit build-2 catalog consumer | implementer0 | Exact ten-path patch committed at `d07f6cb6f` on `c46402c15`; 14 entry tests, 36 retention tests and four ordinary Git hook steps passed. Both ZFS modes select the same verified source and unchanged r1/default controls. Configured old targets and 16 prior producer identities match staging; only the intended three successors are added in each mode. Writer released. The private source-only probes proved isolation and matched all six prerequisite NAR hashes. The final probe reached prerequisite copy, then rejected the retained `xgcc-16.2.0-libgcc` output because it lacked a trusted signature. No trust bypass, archive import, source realization or recovery. The private mounts detached, and the owner is parked. Full CI/QEMU toplevel identity and runtime remain open. |
| Verified archive, retained wrapper and focused check | implementer2 | Receipt accepted. The strict replacement publisher patch passed 12 isolated tests; prepare and receipt unchanged. Prior exact check at `d027b8c0`: `focus-attempt.Zy4jwQzW/`. Final exact check passed by 22:33 UTC in `focus-final.aD8aS2zz/`: `yx4jm7zc693bb6kzlkghqz845h3mzvxd-livepatch-qualification-check.drv` → `/nix/store/if56fky34x2jy7icryz8xznm8gjrbp3d-livepatch-qualification-check` (GC root verified). 108 admitted fixture/tool builds, 29 substitutions, no kernel/module builds. |
| Focused 6.12.123 and C/D/E artifacts | implementer3 | Builtin kernel built and rooted via the historical target. The realized exact final boot kernel is `xvjfybw4999b4p786r60vwr5a82gxdw2-linux-6.12.123.drv`; artifact receipt below. C 6.12.122.1 passed in 2,952 s and is rooted; prior `0af418297` and final `8ecc1f99f` exact C drv/out match (`b95khg0mlaf9pgngkr4hdblfja8cpj3j` / `yacya1xpd5fpigrf6gsi8px34xd1bnja`). Additive module, manifest, 6.12.122 vermagic and 116-path runtime closure recorded at `gcroots/artifact-C.uE5GgagI/captured.54mFPoix/receipt.json`. E 6.12.120.2 passed (final `8ecc1f99f`), with registered root, exact drv/out, 6.12.120 vermagic, additive module/manifest and 116-path runtime closure: `gcroots/artifact-E.mhSiqCl2/captured.a4JLxsWW/receipt.json`. D 6.12.113.8 passed on final `8ecc1f99f` at 23:53 UTC (2,241 s, exact producer and three small derivations, no substitutions). Registered root, exact drv/out, 6.12.113 vermagic, additive module/manifest and 116-path runtime closure: `gcroots/artifact-D.BHCztw0x/captured.k7guLjNt/receipt.json`. Bounded at builtin + two modules, each `-j1 --cores 12`, 35 GiB floor; no overlap between **this initiative's** Q and its producer builds. Separately owned background VM left untouched, no actual capacity conflict. |
| Consumer docs and repeatable runbook | implementer4 | Finished two narrow review fixes on the final docs commit. Ordinary hooks, `make doc`, MkDocs strict, 24 links/22 fragments pass. Exact OS comparison `71a6ab2c…8ecc1f99f` confirmed via live portal API (frozen `2d5ea3a6194c1cd4984b6f065d3afcd1`); Linux comparison unchanged. Receipts `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.docs-review.nH5xml/`. Writer released. |
| R: recurring native `kernel/loadavg` CI | implementer1 | Accepted at clean `004802f389dea8452b809ccff175f8634f4b2592`. Hooks passed; same 171 parents/302 CI scripts in all three selections. Stable JSON registry/direct/batch resolves Q's boot and script bytes; explicit unstable selects 6.18.49. Actual overlay evaluation with bounded capture fixtures for .113/.120/.122/.48 preserved projected eligibility; not qualification. Carry R unchanged into S. |
| S1: clean topic assembly and checks | implementer1 | Released isolated on `0651c68e9`, parked pending S2 and S3. Keep registered R until full final assembly; no superseded v3 VM rerun. |
| S2: existing-recipe pin + exact entry guard | implementer0 | Parked with an uncommitted two-file fail-closed draft on `0651c68e9`, at `~/.cache/2026-12-24-sysinfo-loadavg-backport.S2.7UVdvuvT/` (`PREP.md`, checks). Original catalog/index unchanged; 13 entry and 35 retention tests pass before the pin. The exact kernel nixpkgs input at `1fbe61b5…` was checked. The positive replacement test and both-mode evaluation require the genuine GitHub archive. |
| S3: command-first ordinary cache/update docs | implementer4 | Accepted private `990a5e1f0825e704d7008e65ebb648088758dec9` on `0651c68e9`, tree `7ca81e235ba234192ce21b319633e6b5d82ecca4`, three files. Transfer `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.S3.nALiuw/S3-final.mbox` (SHA-256 `1c3276c407a010546549899f1fd406e7f5365e3da1c995be79e0e17642028d6b`); final checks in `check.ldNHdQ/`: normal hooks, strict MkDocs, `make doc`, skill, 24 links/19 fragments and 18 command parses. Commands not executed against the cache. Writer released; S1 holds replay until S2. |

## Next

- [x] Prove stock `fetchgit` source identity can be prepared from the local clone without GitHub; choose the deterministic tar adapter to preserve livepatch compatibility (design §T).
- [ ] T1–T3 private implementation and reproducibility checks, T4 exact assembly plus stable CI selection; then independent review of the final clean series.
- [ ] Authorize exact cache publication separately, prewarm and verify the resulting tar from a fresh store, then push the authorized OS feature branch and monitor stable-native workflow evidence. Keep recovery objects and roots independently retained.

Historical §S checklist (archive route withdrawn; do not resume its unfinished items):

- [x] Implement recurring stable-native test selection locally (`004802f38`); preserve the assertions and the separate named unstable profile. Verify selection/projection without claiming a completed final VM run.
- [x] Confirm the existing published Linux candidate ref contains the exact SHA; no Linux push is needed. Ordinary GETs at 08:12 and 08:17 UTC returned HTTP 429. After a longer pause, the final bounded attempt at 08:27:30–08:27:52 UTC also returned 429, 0 bytes and no `Retry-After` (`gcroots/s-archive.JawPplp9/transport.log`). No fetch is running or scheduled. No preserved eligible copy was found in the session/predecessor stores and caches checked; the old `git-archive-v1` export cannot be used for `fetchurl`.
- [ ] After rate limiting clears, fetch and verify the exact GitHub gzip, then finish the one-way S2 replacement and evaluate the source path in both ZFS modes. Do not retry concurrently, guess a hash, or push an incomplete topic. A traceable preserved copy of the exact GitHub gzip is also valid.
- [ ] Assemble S2/S3 plus unchanged R on the isolated pre-v3 base; finish quick checks, exact series/diff comparisons and independent review. Only then push the authorized OS feature branch, watch the exact workflows, and verify the resulting stable-native coverage. No final workflow has run; prior local smoke is historical. No default-branch merge, separate cache write or deployment is approved.

Earlier qualification and handoff (v3 inputs):

Use the ordinary development daemon for artifact builds, with its configured signed read caches, no remote builders and unique rooted outputs. The exact focused check recorded 108 check/tool build starts and 29 substitutions, no kernel/kpatch/bootstrap. Source-only private proof reached its exact sole-source dry plan with both installed trust keys, but Nix sandbox setup stopped before the negative builder; that probe is parked. The receipt-verified build-2 source was imported into the development daemon and rooted at `gcroots/source-admit.9rVUqSSn/linux-6.12.123-r2-src`; flat and NAR hashes, 242,404,912 bytes, empty references and singleton closure matched. This is a local preload, not publication or a cold substitution proof.

The checked staging preimage is twelve commits ahead of the saved OS base and matches a read-only check of the upstream staging ref. Preserve exact committed heads and do not treat parsed discovery output or dry plans as completed checks. The unchanged base's kernel-build fixture also fails with missing `kernelBuild`; historical subchecks passed and matched base/final. No long qualification until required quick checks, independent review and input/isolation preflight pass. No publication, upload, integration or production change is released.

Final focused check passed. OS exact comparison is captured; Linux's exact separate frozen review (`ca1a6102dd807abcf2218f5118138edc`) retains the older broad comparison byte-for-byte. Live portal evidence is in `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.linux-portal-review.dMZAsr/live-repositories-view.json` (live view data, not a browser-render claim). Reviewer0 has the read-only packet `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.final-review.0af418297.md` for general, architecture/repetition, scope/proportionality and risk/compatibility lanes (host behavior, old/new kernel compatibility and operator tooling), including full history, migration and supported-path conclusions. Do not broaden to unrelated kernels or all compatibility profiles.

## Independent review decision

High risk for host `sysinfo()` behavior, retained kernel/source identities, and update recovery. `reviewer0` (`codex-lb/gpt-6.2-sol`, saved xhigh, no fallback) reviewed OS `71a6ab2c…0af418297` and Linux `3a5b415a…22b531a1` in the four lanes above. Correctness/retained compatibility and architecture clear within source/evaluation scope; boot is still unproven. Six logical OS commits and one Linux commit, no transient r2, obsolete history or migrations. Scope note: wrapper and documentation are separable from the artifact dependency, but the simpler update procedure is explicitly requested; no publisher expansion, cold probe, unrelated profiles or custom VM harness.

- **Important, runbook:** distinguish unavailable source or optional probe setup failure (verified preload can proceed) from observed signature, path or content mismatch (stop that operation and preserve evidence). Accepted; implementer4 owns direct prose fix. No need to interrupt admitted builds using the independently verified local source.
- **Advisory, recovery:** retain the trusted publisher revision and matching `flake.lock` with the receipt for interrupted or later publication. Accepted as nearby prose only; fail-closed wrapper remains unchanged.
- Verified local amend to `8ecc1f99f`, only the two Markdown paths, both findings addressed directly. Affected strict docs and live portal comparison passed; old reviewed tip retained at `refs/backup/2026-12-23-sysinfo-loadavg-backport-resume/2026-12-23-pre-doc-review-0af418297`. Narrow remediation adds no behavior or contract; no repeat review or focused gate solely for changed prose/source envelope.

The builtin-ZFS build passed at 00:26 UTC on December 24 (9,103 s). Registered root, exact 6.12.123 boot image and dev outputs, builtin ZFS, module tree, 50 build-input links and a 737-path closure are verified in `gcroots/artifact-r2-builtin.SmdZN9le/captured.dPT8I5XN/receipt.json`. The build started on `d027b8c0`; the same kernel and matching ZFS artifacts are selected on final slot 1, but the realized CI toplevel is historical, not the final OS generation. Slot 1 parity: `~/.cache/2026-12-23-sysinfo-loadavg-backport-resume.slot1-parity.bFU9fbYt/`. The user confirmed that compatible configured livepatches should load at boot by default and authorized replacing the unused original 6.12.123 build on December 23, 2026. No integration or publication.

Direct `testJson` on final `8ecc1f99f` matched the reviewed head byte-for-byte: same JSON drv/out, only `loadavg`, machine `cgv2`, exact builtin image `/nix/store/bhmxbx78wpg94pawya1sb2k83a5gx2rv-linux-6.12.123/bzImage`, initrd `/nix/store/asgn559j1yl6phx921zj32cd7zvlm49f-initrd/initrd`, and native test system `/nix/store/jb5xa5qjr1bnq5d43fidp1jhq9ngw9kn-vpsadminos-system-vpsadminos-26.11pre-git`. After release at 22:45 UTC and producer settlement, capacity/isolation and both repeat dry plans passed with no further kernel/kpatch/bootstrap builds. Registered JSON/runner roots have 992/37-path closures. The single stock run started at 00:37:35 UTC on December 24. Exact live QEMU argv, osvm inputs, successful guest boot and initial loaded/idle/host native+compat assertions are verified in `gcroots/artifact-Q.cZWQBDzQ/` (`actual-qemu.json`, `first-loaded-{assertions,samples}.txt`). The loaded container's native 15.25/6.99/2.70 and later compat 15.39/7.16/2.77 samples each match their own stable proc bracket; the idle sibling is 0.14/0.07/0.02 and host proc/native/compat match at 16.16/9.02/4.08. The stock test finished at 01:13:47 UTC: exit 0, one script and 166/166 examples passed, including decay and restart; QEMU settled. Sealed evidence: `gcroots/artifact-Q.cZWQBDzQ/run-evidence.JBhhMZxS/` (`SHA256SUMS`, `boot.status`, `actual-qemu.json`, `core-assertions.txt`, `test-result.txt`, raw logs). This is native smoke coverage, not runtime qualification on the three older kernels or a release. No more local checks are pending in the agreed scope.

Cache access and archive publication are separate: the predecessor completed and merged the access configuration. The v3 path avoids GitHub archive rate limits, but the verified source is still local. Upload to `cache.int.vpsadminos.org` and signed substitution from `cache.vpsadminos.org` into a clean store have not been done and remain outside the released work.
