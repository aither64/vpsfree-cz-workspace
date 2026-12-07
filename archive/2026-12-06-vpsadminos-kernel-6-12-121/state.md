---
lifecycle: archived
---

# Linux6.12.121 — complete

Delivered: corrected existing CPU-view coverage, exact-head qualification, final Linux source publication and approved vpsAdminOS staging integration. No rebase or repeated manual test run was needed. All automatic staging workflows passed; session remains open; no deployment/activation, old-livepatch retirement, Linux default/series merge or session lifecycle actions occurred.

## Phase checklist

- [x] Design brief before implementation; D2 records user correction
- [x] Native+compat affinity fix and complete downstream port
- [x] Native affinity checks integrated in existing CPU-view test, no standalone .121 test
- [x] Coherent final commits, quick checks, full and affected independent final review
- [x] Exact-head ordinary CI, actual generated config/module/ZFS output qualification
- [x] Final Linux version-branch publication, fresh remote equality
- [x] Approved OS staging fast-forward, fresh remote equality, claim released
- [x] Observe existing automatic post-merge staging workflows — all passed
- Deployment/usability: out of scope

## Exact delivered revisions

| Repository | Final delivery |
| --- | --- |
| Linux, `git@github.com:vpsfreecz/linux.git` | `refs/heads/vpsadminos-6.12.121` = `06c6191d104083b0d667f12bc3b7e9df20f2c397`, tree `eabd50de24c416dd4772a32bb54363350eed1a6c`. Normal SSH push exit0; fresh postjoin equality verified. Published, not merged into default/series. Dated/backup refs retained. |
| vpsAdminOS, `git@github.com:vpsfreecz/vpsadminos.git` | `refs/heads/staging` = exact CI-tested `5464ed3bc5265d48bf3879ec674e34c150c66f13`. Two commits from base `281e8cf0263119590c931325f65b04a5ac1ebe5f`: testowner `3bee5e339dd23fb57d57955f7a63cbb9d0cac03f`, then catalog5464ed3b. Dated branch retained at same head. |

Linux flat archive-byte hash `sha256-rBATvrQYoj7zXp6rf9Sdtjl+s9wIugVYNqCzpCX20yQ=` (246998307 bytes). Catalog selects stable6.12.121, retains unstable6.18.49/all older entries and dates. ZFS remains `481845fca6ae3f61ca2262c1a5693a58ae364650`, recursive hash `sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=`, existing free-account kernel patch.

## Accepted qualification

[Ordinary CI47710950744, attempt1](https://github.com/vpsfreecz/vpsadminos/actions/runs/47710950744/attempts/1), workflow162100852, exact OS5464ed3b, completed success2026-12-07T03:33:28Z. Build146276234803 and test146316672158 succeeded. Whole suite321scripts/114tests/114success; required actual executed lanes:

| Existing test/script | Result |
| --- | --- |
| `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2` |165/165 examples:155 preserved unstable examples +10 stable native examples156–165, zero required skipped/failed |
| `kernel/module-autoload#default` |16/16 examples passed |
| `zfs/boot-modes#default` |2/2 external+builtin boots, resolver/package provenance and snapshot/clone/rollback/send-receive payload integrity |

Native examples actually execute amd64+real386 raw probes, word widths/syscall204/242, short/wide success, ordinary-host controls, exact zeroing/sentinel extent, zero/misalignment no-copy, EFAULT, IA32four-byte distinction, wide-proven65bit mask then8byte rejection. Mandatory setup guards verify stable6.12.121/source06c619..., unstable6.18.49/sourcea770f508..., no loaded patch/admission,128possible/8active host topology and virtual quota mask0–3. Existing unstable quota/cpuset assertions preserved. Evidence `v1-ci-qualification.txt` and `v1-ci-47710950744/` ignored/untracked; lead sampled named native results.

V2 actual published-output verification accepted: cache-only substitution with max-jobs0/builders empty, exit0/26.16s, all tools joined/no compilation. Actual signed system/config/dev/module outputs and source/compiler/ZFS graph match P1/P2. Actual stable dev.config equals published79gwq1 config SHA256 `9a4b55a80904193de4e300e3c4faa5976362cee53b875860cbd8b462e279b696`; nonbuiltin `0affad375018c18c4236edf7741148a113132db3dc3e544f8a365f527bc1d1f2`, only CONFIG_ZFS=m differs. Both IA32_EMULATION/COMPAT, CGROUPS/CPUSETS/CGROUP_SCHED/CFS_BANDWIDTH/GCC_PLUGINS/STACKLEAK=y, NR_CPUS384, RANDSTRUCT_NONE=y; actual GCC15.3.0/ld2.46 and compiled native/compat/helper symbols present. Both Module.symvers hashes retained. Actual ZFS module resolves to selected88hv kernel,2.3.5-1,intreeY,vermagic6.12.121; userspace and source bindings unchanged. Evidence `v2-generated-output.txt`/`v2-generated-config-options.json`/`v2-realized-path-info.json`/`v2-realized-security-evidence.json`/`v2-zfs-output-source-bindings.json`, ignored/untracked.

## Exact build/cache/source identities

Root nixpkgs `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e` (nixpkgs_2), narHash `sha256-ZFSdGT2a6iMRkmZY7tVc6Tuxuh2+udijk/COzwU+9Uo=`. Complete graph/config/compiler/source drvs in P1 receipts, unchanged through C2.

Normal committed `.#ci-toplevel` equals `.#ci-toplevel-kernel-6_12_121`:
- drv `/nix/store/mfgbkn2dzqg178vvf426j0m15dkwpkx6-vpsadminos-system-vpsadminos-26.05.git.5464ed3.drv`
- realized output `/nix/store/wz6nisi7nnzm79x0qw0m6m12pq3q0s3k-vpsadminos-system-vpsadminos-26.05.git.5464ed3`
- builtin kernel drv `xjwrl3y5b9d58lxl72xccq4n2zkprs8n` out/dev; nonbuiltin/builtins-config drv `v5kcww6m2nalvrnhssk53ypz0zk0nka7` dev; modules drv `p2gs2sfp6nxnmqkim219a37h184s7an2` out; both dev symlinks preserved.
- exact realized stable kernel `/nix/store/88hv7hil5bf7gcpw6q4h1mywxwwhpdqz-linux-6.12.121`, dev `/nix/store/x85pz0hj3slxbfr2rsnhlils7zl4rxa5-linux-6.12.121-dev`; nonbuiltin `/nix/store/9qm11b6hv546gsp3rdcw3l88x95vxvlr-linux-6.12.121`, dev `/nix/store/p9v8q2mcrglgkp1wqn2bkdz77mlc1r46-linux-6.12.121-dev`.

Current provenance `p2-actual-ci-identity.json`/`p2-actual-ci-system-drv.json`; full P1 source/ZFS/compiler graph `p1-final-eval.json`/`p1-final-drvs.json`, human `p1-catalog-identities.txt`. Prior4e567 Git-aware SYSTEM receipt historical after OS rewrite; earlier26.05pre-git absolute-getFlake SYSTEM receipt superseded. No duplicate compile was needed: identical existing standard version output was built/published by accepted ordinaryCI and substituted exactly.

## Source/history, corrected placement and reviews

[S0 public preflight](s0-source-preflight.md), [S1 complete correspondence/recovery/final publication](s1-source-review.md), [S2 fresh public fix visibility](s2-public-affinity-visibility.md). Exact upstream121 tagda50981d0dc596f463670330baee92a59aa2a020→9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4;120 tag365082d7753d7bc2c5abe62252acfc50e1aaf8d7→fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7. Old packaged51d3bf4c5324ac7d915770e82bba230dcd67959d.557 upstream commits leave both affinity syscall files unchanged; native correction is downstream.

Full50-owner port:49 identical patch IDs/subjects/path-status-mode maps, sole CPU-view owner adaptedv37 (`1fd0f7d15175720bd6f82d917f31579d8c9026f6`). Real parallel highestv36 accounted for without unrelated6.18 semantics. Existing kernel helper/copy/free contract unchanged, strictcheckpatch0/full whitespace/ancestry/history passed. Truthful partial-clone/replay recovery, exact canonical/scratch head+tree equality and backup identities retained S1. Public helper at sched/syscalls.c1374, native caller1429, compat.c156, sched.h2206; source user concern resolved with fresh public branch/SHA byte equality.

Later user correction superseded initial version-owned standalone native test. Existing shared `kernel/cpu-view/cgroups-v2` now owns stable native context and unchanged unstable examples in SAME script. No replacement standalone selector/script; new .121 private directory and redundant6.18 cgv2 wrapper/entry removed. Stable follows catalog role without .121 boot pin. Old .113/.120/v1/probe bytes unchanged. Quick rendered Ruby/format/parse/hooks/Git-aware metadata/selector uniqueness/two-role identity/preservation passed. Corrected two-commit history directly introduces final design; catalog range-diff '='; superseded standalone/fixup outside final ancestry, no repeated pins/migrations. Old4e567 head preserved in exact backup.

Independent final reviewer0 saved `gpt-6.1-sol`/`xhigh`, all four lanes, full Linux/OS review (`review-final.txt`) and affected corrected OS placement/history review (`review-c2.txt`), no Blocking/Important/Advisory findings. Explicit coherent history/no obsolete approach/no migrations/docs-placement preservation conclusions. Unchanged Linux/catalog/kernel graph review retained; no redundant50-owner rereview. Ignored/untracked `design.md`, `review-packet.md`, `c2-review.txt` and raw C1/C2/P1/P2/V1/V2 artifacts retained locally; never force-add sensitive material. Public source independently acquired, reference session remained read-only.

No product-doc change useful: helper/owning patch/test comments own rationale; general docs remain free of test inventory. Exact execution/limits stay here. Initial tracking0404e7d63; final checkpoint cadence2026-12-07. The voluntary tracking whitespace check flags only preserved raw range-diff code excerpts in S1 (blank diff markers and space-before-tab context); retain exact evidence, other owned tracking paths pass whitespace check. No product check failed.

## Approval, integration and ownership

User wording: “yup, ok. so, after you fix the test... and workflows are passing, this can be merged. if you're going to have to rebase, then do just targetted verification, not the whole run again.” Applied to vpsAdminOS→staging. All conditions met. Fresh target stayed281e8cf..., no rebase needed. M0/M1 clean detached target/trusted hooks/prepared Ruby3.4.12/Overcommit0.76/Bundler4.1.1 accepted; declared Nix environment entered before claim. Final feature/target/fresh remote checks, ff-only merge/hooks, normal SSH staging push and fresh exact5464ed3b equality passed. Target clean; claim `4df3f581-8d90-489b-a7c8-d46174236279` held03:46:10→released03:47:08UTC; authoritative released status verified before records/CI. Lead shell46256 exited0, all mutation effects settled.

First acquire attempt inside project Nix shell failed before admission because runtime Ruby3.4.9 saw project json extension forRuby3.4.12. Authoritative unknown-claim result proved no ownership; exact same request acquired from ordinary runtime environment while Git/hooks stayed in prepared repository shell. No bypass or trust change. Selected guide/package unchanged `/nix/store/00aa05a3784grigcs830phvvka6l95r8-dev-workspace-0.2.0`; full coordination procedure read. No repository/machine claim held, no deployment.

Owners all accepted/quiescent with capacity confirmed: architect0 design; i0 source/final publication; i1 tests/runtime evidence; i2 inputs/config/cache/module/ZFS evidence; i3 packet assembly; i4 integration target prep; reviewer0 independent review. Retain owners for any newly observed workflow failure; no automatic fix/retry/role change.

## Completed automatic workflows and remaining qualification limits

GitHub automatically started normal staging-push automation on the SAME integrated5464ed3b; no manually dispatched repeats. Durable runtime-ci observers/status verified, all attempt1:

| Existing run | Workflow | Monitor ID |
| --- | --- | --- |
|47744728293 — passed|ordinaryCI162100852|9c7d91bf34f84154a49c411fbde88e61|
|47744728179 — passed|all-kernel cache166670010|cd9553cd4f9841cb96c87799ca26ca57|
|47744728257 — passed|staging livepatch qualification418457006|930bc8e0db3141be9d26a6e050b234a1|

Automatic all-kernel cache workflow47744728179/attempt1/exact integrated5464ed3b completed success (runtime terminal2026-12-07T03:51UTC). Automatic staging ordinaryCI47744728293/attempt1 at the same exact head also completed success; runtime terminal and fresh GitHub API verified2026-12-07T06:25UTC. Staging livepatch qualification47744728257/attempt1 at exact5464ed3b completed success; runtime terminal and fresh GitHub API verified2026-12-07T08:12UTC. All automatic observations are terminal; no work or further rerun remains. Exact OS dated/staging remote equality and released merge claim freshly reverified. Fresh Linux dated/version refs both equal06c6191d104083b0d667f12bc3b7e9df20f2c397; read command joined exit0. Linux delivery retains its prescribed version-branch publication proof under the repository exception. Do not rerun accepted qualification for confidence; diagnose any actual new failure with its owner. Earlier qualification monitor a3d2345fca9b4eaf862fe34a480b4636 terminal passed/accepted. Earlier queued run47707974382 intentionally canceled at placement correction before runner/steps, no product failure. Feature-branch unrelated auto livepatch runs47707974385/47710950741 canceled before older producer work; normal default automation above is separately observed.

Successful ordinaryCI did not retain raw guest logs (upload skipped/test state removed). Accepted job logs prove executed passing assertions at exact reviewed source; no independent raw guest/loaded-module byte attestation claimed. Some intermediate config/ZFS preparation outputs not cache-published; actual signed dev configs and V1 runtime prove required facts, no rebuild warranted. Sparse/empty stored masks, LSM denial, invalid PID/allocation failure source-only; dense65 not sparse-mask proof; NULL EFAULT not every partial-copy effect. Upstream tag cryptographic signatures not verified. No new old-livepatch release qualification/fullZTS/deployment claim, no pool feature changes.

Work is complete under exact-final-head OS integration and Linux source-publication exception, with all checks/reviews/observations finished. Session stays open. Do not archive/delete/stop/clean session or remove worktrees/branches on completion. Stable portal: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-06-vpsadminos-kernel-6-12-121/>.
