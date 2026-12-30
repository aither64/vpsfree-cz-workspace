---
lifecycle: active
---

# NFS hard mounts — managed Snajpagent team

Phase: source implementation and local checks. The live team has an architect, six workspace-write implementers, an independent reviewer and an observer. The original session is read-only reference. [Plan](plan.md) · [Design](design.md) · [Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-30-nfs-hard-mounts-team/)

- [x] Verify managed session, team, Tasks and handed-off local refs; assign independent packages.
- [x] Register distinct Linux and vpsAdminOS worktrees and release the settled, disjoint briefs.
- [ ] Implement and quick-check stable packaging, the two additive policy releases and test/documentation changes.
- [x] Resolve .113 cancellation-first feasibility: hold .9/.10 and retain forced soft.
- [ ] Review exact committed heads independently, then run long checks and record qualification gaps.
- [ ] Exact-source publication as permitted; seek separate cache approval before OS CI can run.

| Package | Owner | Current status |
| --- | --- | --- |
| Technical design and release briefs | architect0 | A–E released; F feasibility accepted as HOLD |
| .123 stable build 1, exact checker and archive proof | implementer0 | Local commit `35d5885d`; 14 tests and staged hooks passed. Exact archive and staging-lock compatibility pending |
| .120.3 and retained .120 consumers | implementer1 | Source edits released; emitted closure still to prove |
| .122.2 and emitted module evidence | implementer2 | Guarded local diagnostic registered; emitted closure still to prove |
| .113 cancellation-first, existing clients and reversal | implementer3 | Feasibility accepted; no source release or policy switch |
| .123 retained boot/rollback inventory | implementer3 | Checking existing local evidence for the authoritative inventory path and gaps, not querying production hosts |
| NFS outage/integrity and terminal cancellation tests | implementer4 | Local commit `93cc99ab`; quick checks and hooks passed. VM work parked until final review and exact artifacts |
| Activation/reversal tests and operator/docs | implementer5 | Source edits released, including separately bound target selectors |

## Repositories

Registered against canonical `repos/{linux,vpsadminos}.git`, branch/group `2026-12-30-nfs-hard-mounts-team`. Linux fast-forwarded locally from `22b531a15b21fb6631fecb059e1684163570d626` to the unchanged direct child `9247251ccab9bf29ca3811515c5e2ea2ec2fba2e` (tree `cac98d1f180265031f67606c5df9fec936f71fd5`, only five deletions from `fs/nfs/fs_context.c`); exact comparison captured. The published `vpsadminos-6.12.123` remains at `3a5b415a9f267ea289cb5b208c2f5ffe9f1ec1df`; `-2` was unoccupied on lookup and must be rechecked before publication. OS stays based on requested `cf0d9de03569c7c19d45c17d8ec2f3f64ed02d5d`. Fetched `origin/staging` is one flake-lock update newer at `f5686f310b1f58af0f0ca6e2d9377489cd35fd25`; no retained .123 catalog, recipe, pinned toolchain or ZFS files changed in that diff. Evaluate the final compatibility implications without silently moving the base.

Shared workspace `master` is already diverged and dirty; the initial path-only tracking commit is `0bc13a9a1`. Preserve local and upstream histories, index and unrelated edits. No project push, cache write, deployment, production activation or OS CI. Next: accept owners' source/check reports and serialize the OS index and commit windows. Defer long tests to committed, quick-checked, independently reviewed heads.

## First implementation checks

- Stable build 1: candidate OS commit `35d5885d1c0c48f2b1245afdd8658519ffb03c83` touches only the catalog entry, exact checker exception and checker tests. All 14 quick tests passed, including direction and changed-input negatives. Staged full catalog check and normal Overcommit passed; unrelated unstaged/untracked identities were restored. Fresh running-version observations do not cover boot artifact identity and retained rollback generations. No unused-build release claim.
- Livepatch development: `nfs_fs_context_validate` is inlined into built-in `nfs_get_tree` on both observed targets; cold text can rejoin the hot body. The emitted module, all actual imports/relocations and those joins must be checked, not assumed from source. First .122 local attempt registered under monitor `cd256acb-d207-424c-b979-f8ceec0e1287` with pinned isolated source, target dependencies and guarded build plan. This development producer is deliberately incomplete and must be rejected by the unchanged inspector; its ELF can inform the final expectations but cannot become an admitted artifact. This is not qualification.
- .113: accepted cancellation-first feasibility HOLD for .9 and .10; see [design F](design.md#f--612113--investigation-only--held) and [implementation-owner evidence](nfs-113-feasibility.md). A first RPC can run before a published server shutdown control exists; a processless held child is outside the task scan and the legacy daemon can make zero writes. Independently, .9 disable would remove its sticky terminal-state fence even with forced soft. .10 reversal adds a distinct surviving-hard-client fence. Both retained .1 module identities and target-bound inspection results were cross-checked; older accepted boot source was unavailable. No .113 edits/builds; forced soft and legacy coverage remain unchanged.
- Stable source: no-build evaluation of exact local commit confirms stable/default and explicit `.123.1` with both ZFS modes, and unchanged compared inputs for retained `.122.1` and unstable. The normal canonical archive output is known by path but has not been produced or byte-verified. The direct dry-run would bootstrap an unrelated toolchain, so the owner is preparing a guarded, offline, archive-only realization using the verified source tree. No cache request until exact archive readback and staging lock compatibility. Operator inventory still needs to cover retained/reachable boot and rollback generations as well as running versions.
- `.120.3`: owner reports that `.1/.2` producer identities and target-bound manifests, closures and headers match before/after in both ZFS modes. The bounded local development monitor `003806ee-02f4-4ce6-8454-2dab7f91fe9b` launched Nix, which exited before compilation because its build user could not traverse the private build-directory ancestors. No ELF evidence or admission result. The first attempt is preserved; preparation only is authorized for a separate, traversable build directory with the same frozen inputs and explicit preflight. No retry started. `.122.2` integrated diagnostic is still monitored; separately evaluated external target lacks its exact prepared config and retained `.1` artifact locally. Integrated evidence will not be treated as external evidence.
- Product checks: ordinary outage/cancellation fixture committed at `93cc99ab97cc20f52d23dbc9225a7bf80e9b98dc` on `35d5885d`: exactly seven paths, 85 focused local examples passed, strict C and rendered shell checks passed, and the actual evaluator enumerated 71 guest examples. Normal Nixfmt, catalog, RuboCop and commit hooks passed. No new ordinary selector; legacy `.113` and the registry were unchanged. Unrelated bytes, modes and index were verified after the hook window. Benign transition fixture passed 12 focused checks and rendered both target scripts; real captured producers/VMs pending. The lead finished the prose pass; the owner resumed tests and rendered-doc checks. The one authorized selector change in [design E](design.md#e--transition-product-check-and-references--implementer5--sufficient) prevents three existing exclusive discovery modes from silently ignoring a simultaneous explicit NFS opt-in. No ordinary or generic expansion by default.
