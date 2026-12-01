# Package Q: livepatch qualification selection

Current status: the user-approved kernel update and Q are integrated into
`vpsfreecz/vpsadminos` `staging` at the exact reviewed/tested head
`d63539ec7305aafa5aba0c19422197caabd46747`, Git tree
`3a186db8b6624d46b14e9d5a3115e14a0d0ed22d`. The lead fast-forwarded and pushed
that unchanged head after main CI, qualification and documentation feature
runs all passed. The repository claim was explicitly released and its released
state verified. Q's complete delta is seven files, 515 additions and 117 deletions.
Post-integration staging CI was listed once below and remains pending in that
snapshot. Implementer1 retains Q failure diagnosis and evidence ownership.
M (`dbd38e9`) is separate and unmerged under its native eight-example runtime.
No deployment or lifecycle action occurred; refs and worktrees are retained.

## Conditional integration approval

The user's exact wording in the current lead conversation was: “fine. merge it
when it will pass”, responding to the Q qualification explanation. The lead's
current-package approval update relays that message and records its scope as
Q → `vpsfreecz/vpsadminos`, target `staging`, conditional on passing exact-head
main CI and livepatch qualification. Inherited I gates remain in force. This
approval does not authorize deployment or a session lifecycle action.

The lead executed the approved integration after its gates passed, including
final source/history checks, required hooks, SSH push, fresh remote proof and
explicit repository-claim release. The authoritative outcome is recorded below;
implementer1 did not repeat the merge driver or source/history/test analysis.
Earlier no-approval statements below describe their historical checkpoints;
this section records the approval that authorized the completed integration.

## Q-R1: realistic deleted-push refusal

Reviewer0's final review of the original exact range found one Important issue
and no Blocking or other findings: on a deleted push, GitHub's `github.sha`
points at the default branch. The previous all-zero-head fixture did not model
that event. Authority:
https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#push

The narrow fix passes `github.event.deleted` as `EVENT_DELETED` and refuses a
push with that flag before creating a changed-path file, resolving the range,
or diffing trees. Normal push/manual source-to-event SHA equality is preserved.
The realistic fixture checks out a nonzero default-branch commit, sets its SHA
as `EVENT_HEAD`, sets `EVENT_BEFORE` to the deleted branch's different tip and
sets `EVENT_DELETED=true`. It requires the explicit deletion refusal and proves
that neither `range.json` nor `changed-paths.nul` was produced. Positive fixtures
supply `false`; YAML-to-event-field wiring is also asserted.

- Original independently reviewed Q range:
  `64e137c27c4a0840c3e2f84ae4f61c195e11391a..38f71135b13359c3c201de57f7698d0fc5ecf62f`.
- Remediated Q range for lead direct acceptance:
  `64e137c27c4a0840c3e2f84ae4f61c195e11391a..d63539ec7305aafa5aba0c19422197caabd46747`.
- Exact narrow delta: `38f71135b13359c3c201de57f7698d0fc5ecf62f..d63539ec7305aafa5aba0c19422197caabd46747`;
  only `.github/workflows/livepatch.yml` and
  `tools/livepatch/tests/discover-selector.sh`, 16 additions and 4 deletions.
- Backup ref retained before amend:
  `refs/heads/2026-11-30-vpsadminos-livepatch-selection-reviewed` at the original
  reviewed head. One amended logical Q commit remains; no fixup/WIP residue,
  migration, input update or inherited I/Linux change.
- Native whole-range comparison:
  `git range-diff 64e137c27c4a0840c3e2f84ae4f61c195e11391a..38f71135b13359c3c201de57f7698d0fc5ecf62f 64e137c27c4a0840c3e2f84ae4f61c195e11391a..d63539ec7305aafa5aba0c19422197caabd46747`,
  saved as `/tmp/vpsadminos-q-r1-range-diff.txt`.
- Exact patch also retained as `/tmp/vpsadminos-q-r1-narrow.diff`, SHA-256
  `280c182304a4c3755502e196c8bd8950145304e739371cd74d0e7481c793cb3f` and reproduced below.

Affected verification only:

| Check | Result / evidence |
| --- | --- |
| Existing focused selector fixture in repository Nix environment | Passed, tool session `45074`; `/tmp/vpsadminos-q-r1-focused-final.log` |
| Two declared checks, dry dependency graph | Existing synthetic/framework graph only; `/tmp/vpsadminos-q-r1-dry-run.log`; no real kernel/module/VM build |
| `nix build --no-link .#checks.x86_64-linux.livepatch-discover-selector .#checks.x86_64-linux.livepatch-qualification` | Exit 0, tool session `2680`; `/tmp/vpsadminos-q-r1-declared-checks.log`; observed 19:54:33–19:57:23 UTC, within the expected minutes |
| Isolated standard pre-commit/commit-msg hooks during amend | All passed, tool session `16115`; `/tmp/vpsadminos-q-r1-commit.log` |
| Shell syntax, complete Q diff whitespace | Passed |
| Committed vs successful staged check derivations/outputs | Exact equality; `/tmp/vpsadminos-q-r1-staged-check-identities.json` and `/tmp/vpsadminos-q-r1-committed-check-identities.json` |

Docs did not change; the original successful documentation build is retained
without an unrelated rerun. Initial focused launch `28598` failed because the
command-local hook path used for safe Nix entry was inherited by disposable
fixture commits that have no `.overcommit.yml`. The corrected launch unsets
only those three command-local Git config variables for the fixture child,
after entering the repository environment. No product source workaround or
real-commit hook bypass was used. All Q-owned tool sessions and code cells are
terminal; no operation remains running.

Final successful check identities:

- `qualification`: `/nix/store/3dh132vs07jkwnh98phkm84lvx0109a8-livepatch-qualification-check.drv`
  → `/nix/store/jv3z52612k88b0v6c1404kqrqjryqgvx-livepatch-qualification-check`.
- `selector`: `/nix/store/vpwzwh5j5xg69ab4pg5ij9g8ihxn6clp-livepatch-discover-selector-check.drv`
  → `/nix/store/22g709n1acm4qf8sl2i92awll39gxam3-livepatch-discover-selector-check`.

Final committed source: `/nix/store/cv6r8wh5afkan3cvpmhl67xq51yzkqvq-source`, NAR hash
`sha256-Pdx7yQS9uj/iSuDkGlNE1xgIiXQrnChAyo9hw5tnFkE=`, revision `d63539ec7305aafa5aba0c19422197caabd46747`.
Full metadata: `/tmp/vpsadminos-q-r1-committed-inputs.json`.
The complete locked dependency graph and flake file hashes below are unchanged.

Reviewer0 (retained `gpt-6.1-sol`/xhigh) explicitly allowed direct lead inspection
and focused verification for this narrow fix. Other assessed lanes, complete
history/no-migration conclusion and documentation placement passed. No new design
or scope was introduced; a full reviewer rerun is not required by that decision.
The lead directly accepted Q-R1 and released the exact feature push and CI
listing. Publication/CI evidence follows below; no manual campaign is authorized.

Exact narrow patch:

```diff
diff --git a/.github/workflows/livepatch.yml b/.github/workflows/livepatch.yml
index 68590e45a..fadbe8e91 100644
--- a/.github/workflows/livepatch.yml
+++ b/.github/workflows/livepatch.yml
@@ -55,11 +55,16 @@ jobs:
         env:
           EVENT_NAME: ${{ github.event_name }}
           EVENT_BEFORE: ${{ github.event.before }}
+          EVENT_DELETED: ${{ github.event.deleted }}
           EVENT_HEAD: ${{ github.sha }}
           DEFAULT_BRANCH: ${{ github.event.repository.default_branch }}
           LIVEPATCH_CI_WORKSPACE: ${{ steps.workspace.outputs.directory }}
         run: |
           set -euo pipefail
+          if [[ "$EVENT_NAME" == push && "$EVENT_DELETED" == true ]]; then
+            echo "branch deletion has no livepatch candidate source" >&2
+            exit 1
+          fi
           changed="$LIVEPATCH_CI_WORKSPACE/changed-paths.nul"
           source_revision=$(git rev-parse HEAD)
           base=$source_revision
diff --git a/tools/livepatch/tests/discover-selector.sh b/tools/livepatch/tests/discover-selector.sh
index a37d22f50..d67218a71 100755
--- a/tools/livepatch/tests/discover-selector.sh
+++ b/tools/livepatch/tests/discover-selector.sh
@@ -302,6 +302,7 @@ extract_step() {
   done <"$workflow"
   [[ -s "$output" ]]
 }
+grep -Fq '          EVENT_DELETED: ${{ github.event.deleted }}' "$workflow"
 extract_step 'Resolve the affected push range' "$work/range-step"
 extract_step 'Discover one canonical plan and its affected view' "$work/plan-step"
 mkdir -p "$work/repo/tools/livepatch" "$work/repo/os/packages/linux/catalog" \
@@ -360,14 +361,15 @@ change_selector() {
   cp "$work/selector" os/packages/linux/available-kernels.nix
 }
 run_workflow() {
-  local name=$1 before=$2 expected=$3 affected=$4 event=${5:-push}
+  local name=$1 before=$2 expected=$3 affected=$4 event=${5:-push} deleted=${6:-false}
   current_case=$name
   LIVEPATCH_CI_WORKSPACE="$work/$name"
   GITHUB_OUTPUT="$work/$name.outputs"
   EVENT_HEAD=$(git rev-parse HEAD)
   EVENT_BEFORE=$before
   EVENT_NAME=$event
-  export LIVEPATCH_CI_WORKSPACE GITHUB_OUTPUT EVENT_HEAD EVENT_BEFORE EVENT_NAME TEST_CANONICAL_PLAN
+  EVENT_DELETED=$deleted
+  export LIVEPATCH_CI_WORKSPACE GITHUB_OUTPUT EVENT_HEAD EVENT_BEFORE EVENT_NAME EVENT_DELETED TEST_CANONICAL_PLAN
   mkdir "$LIVEPATCH_CI_WORKSPACE"
   "$bash" "$work/range-step" >"$work/$name.range-out" 2>"$work/$name.range-err" || return
   "$bash" "$work/plan-step" >"$work/$name.plan-out" 2>"$work/$name.plan-err" || return
@@ -481,7 +483,12 @@ LIVEPATCH_CI_WORKSPACE="$work/source-mismatch"
 mkdir "$LIVEPATCH_CI_WORKSPACE"
 EVENT_HEAD=$stable_head
 if "$bash" "$work/range-step"; then exit 1; fi
-EVENT_HEAD=$(printf '%040d' 0)
-if "$bash" "$work/range-step"; then exit 1; fi
+# GitHub checks out the nonzero default-branch SHA for a deleted push; before
+# still names the deleted branch tip. Refuse before producing a range or diff.
+start_case
+if run_workflow deleted-branch "$stable_head" 0 0 push true; then exit 1; fi
+[[ "$EVENT_HEAD" == "$initial" && "$EVENT_BEFORE" == "$stable_head" ]]
+grep -Fxq 'branch deletion has no livepatch candidate source' "$work/deleted-branch.range-err"
+[[ ! -e "$work/deleted-branch/range.json" && ! -e "$work/deleted-branch/changed-paths.nul" ]]
 
 echo 'livepatch discover selector checks passed'
```

## Original review checkpoint (retained evidence)

Original local reviewed head `38f71135b13359c3c201de57f7698d0fc5ecf62f`.
The evidence below describes that checkpoint and remains available alongside
Q-R1's final identities above.

## Original checkpoint ownership and scope

- Owner: implementer1; technical clarification: architect0; allocation,
  acceptance, review invocation and integration: lead.
- Sufficient brief: [design.md, Package Q](design.md#package-q-select-only-relevant-livepatch-qualification-targets).
- Repository: `git@github.com:vpsfreecz/vpsadminos.git`; target `staging`.
- Registered name: `vpsadminos-livepatch-selection`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vpsadminos-kernel-update/vpsadminos-livepatch-selection`.
- Branch: `2026-11-30-vpsadminos-kernel-update-livepatch-selection`.
- Exact Q base: `64e137c27c4a0840c3e2f84ae4f61c195e11391a`.
- Original review head: `38f71135b13359c3c201de57f7698d0fc5ecf62f`.
- Original review Git tree / tested staged tree: `38dbee0658f52425756262e8ff1fd90540c465d2`.
- Worktree and index are clean. I's kernel checkout, Linux source and
  `kernel-update.md` were not edited.

The change keeps the broad qualification trigger and existing job interfaces.
Catalog/batch edits select complete sets for matching kernels, literal-only
stable and unstable updates without batches select zero, and watched shared
inputs select all retained sets. Shared selection takes precedence over specific
targets, while the ordinary-workload subset remains specific. Empty plans survive
workflow wiring. Actual before/head sources prove selector exemptions and complete
removals; errors remain failures. Manual full/exact behavior is retained.

Historical pre-remediation diff: seven files (503 additions, 117 deletions; validator movement accounts
for part of the diff):

| File | Change |
| --- | --- |
| `.github/workflows/livepatch.yml` | Exact checkout/event identity, NUL no-renames range, separate full/specific views, remove empty fallback |
| `tools/livepatch/discover.sh` | Existing selector extended with catalog/shared/none classes, literal proof, removals and prefilter validation |
| `tools/livepatch/tests/discover-selector.sh` | Existing synthetic plans plus disposable Git histories executing actual YAML range/planning bodies |
| `tools/livepatch/tests/ci-tool-closure.sh` | Existing zero-selection job guards |
| `nix/flake/checks/livepatch.nix` | Git/grep dependencies and workflow input for the existing selector check |
| `os/livepatches/tests/default.nix` | Empty and mixed ordinary-subset fixtures; exact-tuple comparison unchanged |
| `docs/os/livepatches/process.md` | Current selection, mixed-change, range/error/removal explanation |

No new framework, general dependency analyzer, action-ref migration, input pin,
kernel catalog, payload, ABI, persisted format or migration change.

## Historical pre-remediation quick verification

All checks in this historical section passed on the pre-remediation head before
final review; current Q-R1 check identities are listed above. Native utility capacity remained
occupied by I, so the lead explicitly released active-parent fallback under
`dev-session-monitor`. No watcher or product campaign was added.

| Command / evidence | Result |
| --- | --- |
| `bash -n tools/livepatch/discover.sh tools/livepatch/tests/discover-selector.sh tools/livepatch/tests/ci-tool-closure.sh` | Passed |
| Focused existing selector fixture under repository `nix develop` | Passed; `/tmp/vpsadminos-q-selector.log` |
| `nix build --dry-run --no-link .#checks.x86_64-linux.livepatch-discover-selector .#checks.x86_64-linux.livepatch-qualification` | Synthetic/framework dependencies only; `/tmp/vpsadminos-q-declared-dry-run.log`; no real kernel/kpatch/producer build |
| `nix build --no-link .#checks.x86_64-linux.livepatch-discover-selector .#checks.x86_64-linux.livepatch-qualification` | Historical pre-remediation run exit 0, tool session `19764`; `/tmp/vpsadminos-q-declared-checks-final.log` |
| `nix develop --option max-jobs 0 --option builders '' --command make doc` | Final committed prose exit 0, tool session `76213`; `/tmp/vpsadminos-q-doc-final.log`; existing three unlisted-nav-page notices only |
| Normal isolated pre-commit and commit-msg callbacks | Nixfmt, KernelEntryCorrectness and all message checks passed; `/tmp/vpsadminos-q-commit-final.log` |
| `git diff --check 64e137c27c4a0840c3e2f84ae4f61c195e11391a..HEAD` | Passed |

Earlier declared run `34914` also exited 0 on tree
`f2fad540673c043ce6289aa0ff2c0ebadb12e729`, log
`/tmp/vpsadminos-q-declared-checks.log`. The final run followed two added required
malformed/shared failure assertions and paragraph spacing; it was an affected-input
rerun, not a second concurrent attempt. All owned check, shell and commit tool
sessions are terminal; no Q process or code cell remains running. Fixture checks
completed within minutes. No actual kernel/livepatch module/VM test was launched.

Historical pre-remediation check identities were re-evaluated after that commit
and match its successful staged derivations exactly, so no rebuild was needed for commit metadata alone:

- `qualification` derivation: `/nix/store/klfsipc981c9cjlxxwzb8qv3g544gksj-livepatch-qualification-check.drv`.
  Output: `/nix/store/gcrmjm80m2vmaiq6sy1d9s1lkln6lrgw-livepatch-qualification-check`.
- `selector` derivation: `/nix/store/gdmqbv2q2v1nd1i3zr3b5j2d4w9gnzcr-livepatch-discover-selector-check.drv`.
  Output: `/nix/store/p30cwr5qh11hwqyw9j9l0mz9148vzrif-livepatch-discover-selector-check`.

Accepted output markers: `livepatch discover selector checks passed`,
`livepatch capture verifier matrix passed`, `ci-tool-closure: accepted`.

Coverage includes both selector-only paths, simultaneous selectors, stable and
unstable new unbatched catalogs, exact `.113` Linux/ZFS/batch paths with all
predecessors, unions, shared precedence and ordinary subsets, unknown watched
shared paths, near-miss selector/code changes, actual normal/new/force ranges,
unavailable refs, checkout/plan mismatch, moves in/out with newline-safe paths,
complete/inconsistent removal, empty catalog, evaluation/plan errors, manual
full/exact/unknown/duplicate/malformed requests and unsupported events. Malformed
or absent batch paths still fail alongside a global shared change.

## Historical pre-remediation source and unchanged input graph

Historical pre-remediation Nix source: `/nix/store/gcg2ja532fqvj0xrxc2wx4firhki5hfz-source`; NAR hash
`sha256-gkcVx3uaMMROlWSYKVif2kRhw6/S4pWytbr3xuqGIYo=`; revision `38f71135b13359c3c201de57f7698d0fc5ecf62f`.

- `flake.nix` SHA-256: `67e88dfe510bd5981ac55b4a9fcafa621379b1429b376c06e0d23493ba2124f4`.
- `flake.lock` SHA-256: `f3a1c03cf962939c91292b867c9654c31dda0f5aa4d2a14a213a03391d529b29`.
- Both files are unchanged from the exact Q base.
- Full native metadata: `/tmp/vpsadminos-q-committed-inputs.json`; final check
  identities: `/tmp/vpsadminos-q-committed-check-identities.json`.

Complete lock graph (root/version 7; hashes and edges retained below):

| Node | Repository / exact revision | NAR hash | Input edges |
| --- | --- | --- | --- |
| `home-manager` | `nix-community/home-manager` `c47b2cc64a629f8e075de52e4742de688f930dc6` | `sha256-kkgA32s/f4jaa4UG+2f8C225Qvclxnqs76mf8zvTVPg=` | `{"nixpkgs": ["impermanence", "nixpkgs"]}` |
| `impermanence` | `nix-community/impermanence` `fa627f4c8b8e92f58f58a73d99ee4e1304e64eb2` | `sha256-s0TeXWG5Ci75Y/Hzon0Z7NrN/fG773Rc54/z6oPFszQ=` | `{"home-manager": "home-manager", "nixpkgs": "nixpkgs"}` |
| `netlinkrb` | `vpsfreecz/netlinkrb` `d9de53d843d2586ffa5b7b404887fa801c697ddf` | `sha256-0bXTWUdUDr2XP+bEIfIbxXap8Niva/IoPXTxFeXXImg=` | `{}` |
| `nixpkgs` | `nixos/nixpkgs` `e4bae1bd10c9c57b2cf517953ab70060a828ee6f` | `sha256-Kell/SpJYVkHWMvnhqJz/8DqQg2b6PguxVWOuadbHCc=` | `{}` |
| `nixpkgsUnstable` | `NixOS/nixpkgs` `e713fda5ec9fad59317d86214b1ee646a11896ea` | `sha256-OKvZpNQnLc24N/vuklyiHDYmFT4ZQRb5b3Rovh1/Hkg=` | `{}` |
| `nixpkgs_2` | `NixOS/nixpkgs` `9aa1957a97793db1ac0df0b9f6a9d1da286a24f9` | `sha256-n1a5xx+EsopmJXtW7iCKm/ZdWxndx4FJT8ZFpGbvkXo=` | `{}` |
| `ruby-lxc` | `vpsfreecz/ruby-lxc` `004bf35eb90d41ba60b347b5b1e73d868a4f95d9` | `sha256-guAdOSP9MyCL3BQ1LGXAhcCoXgEU1fUE69d2ATMqUGE=` | `{}` |

Root edges: `{"impermanence": "impermanence", "netlinkrb": "netlinkrb", "nixpkgs": "nixpkgs_2", "nixpkgsUnstable": "nixpkgsUnstable", "ruby-lxc": "ruby-lxc"}`.

## Hook isolation and setup reconciliation

Ordinary creation `27469` reached the requested branch/head, then exited 1 on
the known host Overcommit 0.71 signature check. The partial checkout was retained.
An exact retry after isolated setup registered it successfully (`47456`, exit 0).
Warnings about I's pre-existing scratch/detached targets were retained; no repair
of those targets was attempted.

The complete standard Overcommit 0.76 callbacks and master helper are installed
under Q's own Git metadata:
`repos/vpsadminos.git/worktrees/vpsadminos-livepatch-selection/hooks`.
The ten callback/helper names match the original common inventory; each isolated
file has SHA-256
`247d2a1d4fc3d57c2bfc906697f298f703a57d44491db6d2a2b16315e322be12`.
Installation used `GIT_CONFIG_COUNT=1`, `GIT_CONFIG_KEY_0=core.hooksPath` and
`GIT_CONFIG_VALUE_0` set to that absolute Q hook directory, followed by repository
`nix develop --option max-jobs 0 --option builders '' --command overcommit --install`.
Configuration/plugin trust and all callbacks remain enabled. `--list-hooks` and
the isolated normal `post-checkout` callback passed. No stored `core.hooksPath`
or source/plugin/config override was introduced.

The initial common config/hook snapshot matched after isolation setup. A later
probe observed all ten common callbacks at 0.76 rather than original 0.71,
mtime 2026-11-30 20:33:08+0100. This later replacement is **unattributed**;
our initial suggestion that ordinary Nix shell entry auto-installed them was
incorrect: the tracked shell hook has no installer, and Q has no local shell
hook. The exact original 0.71 template exists at
`/home/aither/.gem/ruby/3.4.0/gems/overcommit-0.71.0/template-dir/hooks/overcommit-hook`,
SHA-256 `a81910ebf3fd7a535b81cc3497d14bbed38190d6e2a6473ee71f04634c516cc5`.
Lead directed that the observed common files remain untouched without causal
proof; no restoration or shared installer write was attempted. Common config
remained unchanged. The final Q commit/amend window independently preserved all
32 snapshotted common config/callback/signature files exactly; snapshot
`/tmp/vpsadminos-q-before-commit-common.json`. Q's isolated readiness is proven
and the bounded setup investigation is closed.

Initial fixture failures were confined to test/JQ authoring: the fixture's quoted
regex was corrected, and selector-key counting was anchored so
`stableKernelVersion` cannot also match inside `unstableKernelVersion`.
Nixfmt formatting and commit-message width warnings were corrected before the
final commit. Final hooks/checks are clean; no failure was bypassed.

## Review and history packet

Overall Q risk: medium, because this changes CI scheduling/error semantics while
remaining reversible and adding no deployed runtime or persisted-state contract.
Suggested lanes: general, architecture/repetition and scope/proportionality.
Lead selects/invokes the eligible retained independent reviewer and owns acceptance.
Reviewer0 completed final review on the original range; the single Important
Q-R1 finding and its narrow remediation are recorded above. The lead directly accepted Q-R1 and released exact-head feature publication.
At this historical pre-approval checkpoint, default integration approval was
absent; the current conditional approval is recorded at the top.

Q currently has one logical commit owning behavior, its fixtures and the process explanation:
`d63539ec7305aafa5aba0c19422197caabd46747 livepatch: select qualification targets by changed inputs`.
There is no obsolete, fixup/WIP, superseded pin stream or transitional Q history.
The Q-R1 amend preserves one logical owner; its exact tested final tree and
required hooks passed as recorded above. The original reviewed head and backup
ref remain available as historical evidence.
There are **no migrations**, no database/state conversions and no repeated input
updates or generated lockfile changes.

Current complete series from staging base
`1eea04b4c674aa10e76b0dbe32cf086a6f10c283`:

1. `ee1c5f78251807971317109d61dbe7d53010464e` — I's stable kernel update.
2. `64e137c27c4a0840c3e2f84ae4f61c195e11391a` — I's replay-recovery guide.
3. `d63539ec7305aafa5aba0c19422197caabd46747` — Q selection change, including Q-R1.

I's inherited kernel/source history and independent review remain in
[kernel-update.md](kernel-update.md) and [review.md](review.md). Q changes only
the exact-parent delta and does not claim new kernel/runtime qualification.
No alternate kernel refs or payload identities were introduced.

Documentation routing/fidelity:

| Topic | Reader / class | Authority | Evidence |
| --- | --- | --- | --- |
| Qualification selection, shared precedence, ranges and removals | Maintainer / reusable operations with behavior explanation | `docs/os/livepatches/process.md`, existing README/MkDocs entry point | Actual workflow-body Git fixtures and declared checks; `make doc` passed |
| Q revisions, checks, input identity, setup and publication state | Lead/reviewer / individual execution | This receipt, linked from lead-owned state | Exact Git/Nix/tool evidence above |
| Kernel update/replay/qualification | Maintainer / existing operations and individual execution | Existing kernel guide plus I's receipt/review | Unchanged by Q; no recovery or supported upgrade retired |

Upstream imported-action releases were checked: checkout v7.0.1, upload-artifact
v7.0.2 and download-artifact v8.0.2. Lead explicitly kept existing uses refs
unchanged; no download-artifact migration is part of Q. Broad caller trigger,
ordinary exact source/lock/target/ordered-module-tuple comparison and runtime
qualification/activation safeguards are unchanged.

Q-R1 acceptance and feature-push release were complete at the publication
checkpoint. The lead subsequently integrated exact Q as recorded below.
No deployment or lifecycle action was taken. Pushing shared discovery/workflow changes will
intentionally select a full qualification campaign; the lead controls that phase.

## Feature publication and exact-head CI

The lead directly accepted Q-R1 and released the first feature push of the
unchanged tested head. The required upstream fetch completed before publication;
`staging` remained `1eea04b4c674aa10e76b0dbe32cf086a6f10c283`.
No rebase or history rewrite followed the accepted Q-R1 amend, and I's active
kernel/source inputs remain untouched. No changed-baseline integration gap was
found. Q integration approval was absent at that publication checkpoint; the
user subsequently supplied the conditional approval recorded above.

The push ran in the repository Nix environment with Q's complete isolated
Overcommit hooks via command-local `core.hooksPath` and normal callbacks, tool
session `26171`, exit 0. Head and feature-ref equality were checked inside the
push command before sending. Log: `/tmp/vpsadminos-q-publication-push.log`.
Fetch log: `/tmp/vpsadminos-q-publication-fetch.log`.

Fresh SSH remote proof after publication, retained in
`/tmp/vpsadminos-q-publication-remote.txt`:

```text
d63539ec7305aafa5aba0c19422197caabd46747 refs/heads/2026-11-30-vpsadminos-kernel-update-livepatch-selection
1eea04b4c674aa10e76b0dbe32cf086a6f10c283 refs/heads/staging
```

At the feature-publication checkpoint, the local feature branch tracked the
matching remote feature ref and was clean at the exact published head. No default
branch mutation, deployment or lifecycle action had yet occurred.

A fresh paginated GitHub run listing filtered by the exact published SHA
returned every workflow below. Each has only attempt 1; each attempt-specific
endpoint was independently read and confirms the same head. No previous attempt
or other exact-head workflow was present in that snapshot.

| Workflow / workflow ID | Run / all attempts | Observed state | Snapshot UTC |
| --- | --- | --- | --- |
| Livepatch qualification / `418457006` | [46501970689](https://github.com/vpsfreecz/vpsadminos/actions/runs/46501970689) / `1` | `queued`; no conclusion yet | `2026-11-30T20:04:05+00:00` |
| CI (ci) / `162100852` | [46501970415](https://github.com/vpsfreecz/vpsadminos/actions/runs/46501970415) / `1` | `queued`; no conclusion yet | `2026-11-30T20:04:05+00:00` |
| Livepatch documentation / `418457005` | [46501970431](https://github.com/vpsfreecz/vpsadminos/actions/runs/46501970431) / `1` | `in_progress`; no conclusion yet | `2026-11-30T20:04:05+00:00` |

All three runs were triggered by this feature push on
`2026-11-30-vpsadminos-kernel-update-livepatch-selection`, with head
`d63539ec7305aafa5aba0c19422197caabd46747`. The complete raw list/summary is
`/tmp/vpsadminos-q-ci-pages.json` and `/tmp/vpsadminos-q-ci-list.json`; each exact
attempt snapshot is `/tmp/vpsadminos-q-ci-<run-id>-attempt-1.json`.

Shared discovery/workflow changes intentionally select the full automatically
triggered qualification campaign. No manual dispatch or cancellation of a new
current-head run was requested or performed. Lead received all exact source IDs
for runtime-owned CI observation; implementer1 retains Q failure diagnosis and
follow-up fixes. No duplicate watcher was started. These rows retain the exact
publication-time snapshots. The lead subsequently confirmed all three feature
runs passed before integration: main CI `46501970415`, qualification
`46501970689` and documentation `46501970431`, each at exact Q. Implementer1
used that supplied authoritative outcome without re-polling those existing runs.
Local publication/listing processes are terminal.

## Approved staging integration and claim release

Authoritative execution outcome supplied by the lead in the current conversation
on 2026-12-01, rather than a repeated mutation or source/history check:

- Approval: the user's “fine. merge it when it will pass” for Q → vpsAdminOS
  `staging`, with inherited I gates retained. The lead confirmed exact-head main
  CI `46501970415`, livepatch qualification `46501970689` and documentation
  `46501970431` all passed before submission.
- Prepared target: `vpsadminos-merge-target`, freshly based on
  `1eea04b4c674aa10e76b0dbe32cf086a6f10c283`.
- Approved repository claim:
  `f97f07bf-2b9b-4379-8aa2-ad80448a2fe3`, held from 01:20:31 UTC to
  01:20:44 UTC on 2026-12-01. The lead explicitly released this exact claim
  and verified its released state. No repository claim remains held.
- Integration: successful fast-forward from
  `1eea04b4c674aa10e76b0dbe32cf086a6f10c283` to
  `d63539ec7305aafa5aba0c19422197caabd46747`. Required ordinary hooks and the
  direct isolated `post-merge 0` outcome were verified before pushing.
- Normal SSH push to `git@github.com:vpsfreecz/vpsadminos.git`, target
  `refs/heads/staging`, exited 0.
- Fresh remote proof reported by the lead:
  `refs/heads/staging = d63539ec7305aafa5aba0c19422197caabd46747`.
- Final head and complete three-commit history remain identical to the accepted
  final review/remediation ranges; no rebase or history change occurred.
- User kernel + Q scope is integrated. M (`dbd38e9`) remains a separate,
  unmerged package under its native eight-example runtime; this integration
  makes no claim about M's validation or delivery.

Implementer1 recorded these outcomes without redoing source/history analysis,
tests, target preparation, hooks, claims or pushes. Refs and worktrees remain
retained. No deployment, lifecycle action or cleanup was performed.

## Newly triggered staging CI: one bounded listing

One paginated API listing of all runs at exact integrated head
`d63539ec7305aafa5aba0c19422197caabd46747` was filtered to `head_branch=staging`.
The three already registered feature runs were excluded from the new-reader
inventory. The following four staging runs were present, each with only
`run_attempt=1`, `event=push`, exact matching `head_sha`, and creation time
`2026-12-01T01:20:42Z`. This is a fresh source binding for lead runtime readers;
no observer, await, polling loop, rerun, cancellation or dispatch was started.

Snapshot UTC: `2026-12-01T01:21:45+00:00`.

| Workflow / workflow ID | New staging run / all attempts | Observed state | Head / event |
| --- | --- | --- | --- |
| Livepatch qualification / `418457006` | [46552581875](https://github.com/vpsfreecz/vpsadminos/actions/runs/46552581875) / `1` | `queued`; no conclusion yet | `d63539ec7305aafa5aba0c19422197caabd46747` / `push` |
| CI (ci) / `162100852` | [46552581718](https://github.com/vpsfreecz/vpsadminos/actions/runs/46552581718) / `1` | `queued`; no conclusion yet | `d63539ec7305aafa5aba0c19422197caabd46747` / `push` |
| Livepatch documentation / `418457005` | [46552581708](https://github.com/vpsfreecz/vpsadminos/actions/runs/46552581708) / `1` | `in_progress`; no conclusion yet | `d63539ec7305aafa5aba0c19422197caabd46747` / `push` |
| Build all kernel versions / `166670010` | [46552581679](https://github.com/vpsfreecz/vpsadminos/actions/runs/46552581679) / `1` | `queued`; no conclusion yet | `d63539ec7305aafa5aba0c19422197caabd46747` / `push` |

Raw paginated response: `/tmp/vpsadminos-q-staging-ci-pages.json`.
Complete filtered source inventory: `/tmp/vpsadminos-q-staging-ci-list.json`.
No additional attempts were present in this one snapshot. Lead received all four
workflow/run/attempt/head identities for runtime-owned observation. Staging CI
is pending in the snapshot; successful integration is not a claim that these
newly triggered runs have finished. Implementer1 retains later Q failure
diagnosis/evidence work. This listing command is terminal.

Session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-30-vpsadminos-kernel-update/
