# D8 actual-catalog qualification-check evidence

Date: 2026-11-18

## Scope and source identity

- Repository: `vpsfreecz/vpsadminos`
- Committed base: `d0633e1923e1702f211023ea5149b8e1f18bd818`
- Owned source path: `flake.nix`
- Frozen `flake.nix` SHA-256:
  `0626673ae0b7c452f42e9b951e3f5d814a14a0bb5ef6eba328b165fd1ec3487e`
- Uncommitted source delta: 475 insertions and 66 deletions in `flake.nix`
  only; binary-diff SHA-256
  `63a485397c3ee14651462db65867f633edf59496d0a0874bec7689acdb1f1594`.
- Frozen current source:
  `/nix/store/bzdr0s3yc1xw7n6v90jixmll3r3v3xjx-source`
- Source fingerprint:
  `9a00ba54f2494eb0e99a4c1fa39b6afb0c035c7b30737367742ccb6fad970da0`
- NAR hash: `sha256-CQJ7gVdFNc+qBKkGapYwm+WIqFHLZYtDqdKhymCb6HI=`
- Metadata JSON SHA-256:
  `cda1e267715d79e2f06d683be5c60ea8c7915cb23b01ea136217411e76318f17`

The snapshot and workspace `flake.nix` hashes match. D8 did not edit or stage
owner0's D5 files. The frozen co-inputs have these exact SHA-256 hashes:

| Input | SHA-256 |
| --- | --- |
| `flake.lock` | `4f8f32c0c2dd374b2982e360ba34b7645691d6b2f46e290f36910c14ab2bb030` |
| `os/livepatches/lib.nix` | `22e956986360b2a0046ee0164de242cd31548a30dca14e0e88eaaec2f3cbeca` |
| `os/livepatches/qualification.nix` | `da579a7703babbef754bb50c6ea0ce7dbe65af9eb81201a9cba6cb8c73f2414a` |
| `os/livepatches/batches/default.nix` | `efa88aa217446144cd1ec9341df29acd3100a0df43d14990335e4896c9cb069b` |
| `.1/default.nix` | `6476f313cd0897b7f56f7773e28937e3995fd24f075a2e3318ce433a89aa1206` |
| `.1/qualification/default.nix` | `47e3a6afa40fcf313d25d3f187858b0a9108f62f68d16e74b609e18aeebbea21` |
| `.1` NFS helper | `45f419442d572edaa7c05e2bb96ed7eceac42ed71b4c9f655c1f13e91b21e259` |
| `.1` NFS validator | `fadf2f76bf5cc781d26152f8113b1bd8df5450d08e2600323ac4655e31a47e59` |
| `.1` NFS oracle manifest | `d0aed6f42c05f967b7c2b60f926ed9e681f57a36bb138944121c1bd7247d815d` |
| `.2/default.nix` | `e9ee01c30be1c648b06159b6016775123457bb411df24b8220e55815cbc41558` |
| `.2/qualification/default.nix` | `88a22812752e80ac9b1148931afebb9c0b2562ceda958050c14834d81cfac7af` |
| `.2/series.nix` | `0b8cf22253510e09ff8952930c08cb91b1affdff2092a5b987a9ae2829005955` |
| `tests/suite/kernel/livepatch-set.nix` | `37df649950ad02b82e20b6040841c8c8459e47dab1daf324c947680888fac427` |
| `tools/livepatch/tests/generic-safety.sh` | `4bf35988feb7d8a6ac1742e2c37ca0a9e5830dc800ca038ed42a52836029a85f` |

The `.2` qualification selector in this snapshot is `development-short`.

## Corrected actual-catalog contract

`mkLivepatchContext` already builds one plan per catalog kernel version and
aggregates every plan's sets, releases, rows, coverage and matrix. The D8 check
now follows that supported aggregate instead of assuming `selectedSets == 1`.
It proves:

- catalog releases and per-kernel selected releases match all plan sets and
  their ordered members;
- counts equal summed members, active oracles, generic rows, fix rows, coverage
  tuples and compact matrix rows across all selected sets;
- each set is nonempty, ends at its tip, retains one-based contiguous ordinals
  and predecessor links, and contains only its own kernel version;
- every oracle/platform member maps bijectively to a fix row and coverage
  entry; and
- every plan row maps exactly to its compact matrix row.

The current frozen catalog contains one kernel set, but the check has no
single-set count or global-array-position dependency. Current derived values
are:

- releases/members `6.12.113.1`, `6.12.113.2`;
- set/tip `6.12.113.2`;
- 2 planned members;
- 34 active oracles;
- 68 oracle/platform coverage tuples and fix rows;
- 8 generic profile/platform rows; and
- 76 plan and matrix rows.

The synthetic capture maps over every set and member. Each entry has a distinct
producer, module, module name, module hash and input digest. Target identity and
vermagic derive from that set's kernel version; source revision, flake lock,
deriver, requisite and audit relations remain coherent. These identities are
synthetic contract evidence, never real artifact equality.

Actual aging expectations derive per set from the selected catalog tip's
`selectedEvidenceClass`, `developmentDwellSeconds` and
`releaseDwellSeconds`. Both Nix and jq accept exactly `development-short` or
`release`, bind dwell to the selected class, retain positive integer and
development-less-than-release checks, and retain the 60-second checkpoint
contract. The independent fixed PlanOne development-short and
ReleaseSelection release regressions remain unchanged.

## NFS identity and compatibility projection

The full actual plan remains exported and validated. The NFS catalog unit is
located by exact fix `nfs-sysfs-client-lifetime`, oracle
`nfs-client-operation-safety` and kernel identity. The AMD row is selected by
that exact identity and platform, not array position. In the current plan it is:

`6.12.113.2--fix-nfs-sysfs-client-lifetime-nfs-client-operation-safety--amd`

The generic-safety driver intentionally starts with a one-member root and
constructs its own successor. D8 therefore derives a separate compatibility
plan and capture from the chosen NFS set:

- root set/member/release `6.12.113.1` only;
- `selectedSets = 1` in plan and capture;
- the exact NFS oracle and its AMD/Intel rows and set-scoped coverage;
- the 8 generic rows;
- 1 member, 1 oracle, 2 coverage tuples and 10 plan/matrix rows; and
- fixed release/1,800-second aging for this historical root fixture.

The root release, capture set, row, helper rendering and oracle all come from
the selected NFS set rather than the first global set. Adding the real catalog
successor yields exactly contiguous `[6.12.113.1, 6.12.113.2]` with ordinals
`[1, 2]` and predecessor `6.12.113.1`. Fixed PlanOne/PlanTwo goldens remain
1/10/2 and 2/12/4 for members/matrix/coverage; no registry or `76` golden was
added.

## Cheap acceptance checks

All checks below passed on the frozen source:

- pinned f44 `nixfmt` 1.5.0 via
  `/nix/store/y7dzw78kc9rcr53j9zzsjw3imljn4ax4-nixfmt-1.5.0/bin/nixfmt`;
- `nix-instantiate --parse flake.nix`;
- `git diff --check -- flake.nix`;
- extracted final derivation builder `bash -n`;
- generated plan, capture and aging JSON parsing;
- aggregate count, membership, capture-bijection, distinct-identity,
  target/vermagic/audit and per-set aging jq relations;
- exact full-set NFS AMD row identity;
- one-member compatibility plan/capture counts, identities and release aging;
  and
- Ruby syntax for both full actual and compatibility NFS renderings.

The current path-flake dry graph exited 0 after 19.2 seconds. Log:
`/tmp/d8-dry-run-current.log`, SHA-256
`5590382f93e27f21435e0c78a05ff246f1598671c9bd9b891af105181daef693`.
It listed only the aging JSON, actual capture JSON, NFS compatibility capture
JSON and qualification-check derivations. It requested no kernel, kpatch or
livepatch producer.

Generated input hashes are:

| Generated input | SHA-256 |
| --- | --- |
| full actual plan | `0ec44838f434e4612b02cc27e762495ef1c0486c25a221f8c0c841d8e979ff3e` |
| full actual capture | `21ad6eae74930a6ec5bccc7bfafbb24bf3c55c9b4e6dc7489c441925388c5fb4` |
| per-set aging map | `35516de315b0731680ed46f89072bcff78b7dec5485d33242bfeb51c98cf465c` |
| NFS compatibility plan | `ef6f79af84195b6e7ac640e808f5765b6cc5d3621547fc5f9a3ad2937ccc128d` |
| NFS compatibility capture | `4578323af173a788d21d6674ecbd821c3daa4e4034bade05a9100f49a4cf1e39` |
| full actual NFS Ruby | `dfcd8ec628769a69b90f076a8e45af76b48014e57cd1296bc6511d9dc265080b` |
| compatibility NFS Ruby | `ca3176d8f8b261fd563fb5a123eaeff87921af2abec0a5e0f871b658896d3ee7` |

An attempt to enter the pinned development shell for formatting unexpectedly
started an unrelated `python3.13-tkinter` build. It was interrupted before
`nixfmt` ran. Read-only derivation inspection then resolved the exact formatter
store path above; no ambient formatter or hook bypass was used.

## Historical aggregate evidence

### Incorrect full-set driver input

Snapshot `/nix/store/12b976752dfpjjwb0bvdz4vfpvxy5wcv-source`, fingerprint
`5aa566bf4ee94fb545e01cd2c9fc54842130ae2575b2f2ec28f7432d226effa2`,
NAR `sha256-fsXgLj8C8jttIOu2rFc6JqQUU7bW4FUtb906u/RFD5M=` exited 1 after
about 170 seconds. Log `/tmp/d8-livepatch-qualification-12b976.log`, SHA-256
`4412a40da115e8eb7763989b73b511cc010732bb2f32cbf1566d74c5f7e7a8b0`.

The authoritative failure was `planned member release is not contiguous`.
The driver received the two-member actual set and appended its synthetic `.2`,
creating `.1,.2,.2`. Expected negative diagnostics earlier in the log were not
success. No process remained. The separate compatibility projection corrects
this input boundary without weakening the refusal.

### Release-selected diagnostic pass

Snapshot `/nix/store/llx86i0ksv2kv3b1cxgnqz9v49fv9dfv-source`, fingerprint
`68ec2e9e30e5684163a01953c99c7e547f9d88ca7ff548e91284ec1a223f3017`,
NAR `sha256-6t6ELTUO2AdHyaToNRbkHyCXUEDR4KHlfPJL3+9dHvU=` exited 0 after about
32 seconds under a fresh Luna/low watcher. Log
`/tmp/d8-livepatch-qualification-llx86.log`, SHA-256
`88ee7782eb9efbaeb92d7107bafd9519649c1c90671de052d8d0351838799a2b`;
result
`/nix/store/i9zwshngw6fd087n9inz35837pv45rhf-livepatch-qualification-check`.

This pass predates the accepted two-phase selector plan and the multi-set
correction. It is scoped diagnostic evidence only.

### Development-selected pre-multi-set diagnostic pass

Snapshot `/nix/store/jg0g12ws5ggnxwiplc7wm1cg451xmm5d-source`, fingerprint
`e511a543436005121a617eb1583cf105c2cac0fc3ea6dda1244eeb5ec51b583f`,
NAR `sha256-ByqwQ4USCtYw6KONDKdVwDsbes0cGDqzbBDbZF1mY1M=` exited 0 after about
3 minutes 45 seconds under a fresh Luna/low watcher. Log
`/tmp/d8-livepatch-qualification-jg0g12.log`, SHA-256
`65a37df18d8033461df665a776174356c0c6a0a1532183fa519db468c4be10fb`.
The watcher accounted for every owned session/cell/process and reported none
remaining. An earlier attempted watcher stopped before launching any command
because it incorrectly required a current-session lookup; it produced no check
evidence and no running effect.

This pass used the correct development selector and NFS projection, but it
predates the supported multi-set aggregate assertions. It is diagnostic only.

## Final development-selected aggregate

After lead inspection accepted the exact frozen diff and cheap matrix, one
fresh Luna/low watcher ran:

```sh
nix build --no-link \
  'path:/nix/store/bzdr0s3yc1xw7n6v90jixmll3r3v3xjx-source#checks.x86_64-linux.livepatch-qualification'
```

The result was exit 0 after about 202 seconds. The watcher accounted for exec
session `20118` and reported no other operation-owned cell, session or process.
Complete log: `/tmp/d8-livepatch-qualification-bzdr0.log`, 76 lines and 6,326
bytes, SHA-256
`11e66499e268d11c79e8ba33717c59711f81efce8e3220c60bedbadfa0f3482f`.

- Check derivation:
  `/nix/store/xp0gvr1pf660nca0hgbxrnjwmpcls8wa-livepatch-qualification-check.drv`
- Realized result:
  `/nix/store/46s92m9mm94sq7vbminrxnhdsv02vq4q-livepatch-qualification-check`
- Result NAR:
  `sha256-kyzbtVVYC9UtNrABzKWU6pHZF5hXj6bOcEnkaTz19/0=`
- Result base16 SHA-256:
  `932cdbb555580bd52d36b001cca594ea91d91798578fa6ce7049e4693cf5f7fd`

The result contains 15 evidence files. Its full actual plan and capture hashes
match the cheap-check inputs above. A post-result jq check confirmed 2 planned
and captured members, 34 active oracles, 68 coverage tuples, 76 plan/matrix
rows, distinct module identities and development-short actual aging. Relevant
result log hashes are:

| Result file | SHA-256 |
| --- | --- |
| `generic-safety.log` | `9597e867e056cb892aa217c1d389e26f072f3e6ac012e8a3eb3e474cfd5007d7` |
| `qualification-serialization.log` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `verify-capture.log` | `955e6a02b6e8dfdce0369d1fcd11b271fe7e3ec107963bd415fcdeed229caf0a` |

The build graph contained no kernel, kpatch or `livepatch-release-*` producer
derivation. Its twelve `live-patches.drv` entries were checked individually:
all are check-local `writeText` command scripts targeting `/bin/live-patches`,
not kernel module producers. No prohibited producer or VM was launched.

## Commit and index release

The lead granted the short one-file commit window after the aggregate passed.
The staged `flake.nix` SHA-256 still matched the inspected snapshot, and every
relevant co-input matched its frozen byte-for-byte copy before the commit.

- Parent: `d0633e1923e1702f211023ea5149b8e1f18bd818`
- Final commit: `93b226b6984713c7853298cbd51f9ea2576183af`
- Final tree: `5c5daa33e0ef675ab99141cac38b9625a1c596c0`
- Subject: `Validate actual livepatch qualification catalog`
- Changed path: `flake.nix` only
- Committed `flake.nix` SHA-256:
  `0626673ae0b7c452f42e9b951e3f5d814a14a0bb5ef6eba328b165fd1ec3487e`

The declared f44 toolchain ran Overcommit against the staged file. The
authoritative rerun passed RuboCop and Nixfmt. Commit hooks then passed Nixfmt,
subject and trailing-period checks; an initial local commit warned about one
overlong body line and was immediately amended only to wrap that line. The
final amend passed every pre-commit and commit-message hook without warnings.
The tree was unchanged by the message-only amend.

The Git index is empty and `flake.nix` has no worktree delta. Peer-owned D5
files remain unstaged and preserved. The branch is local-only, six commits
ahead of remote `origin/2026-11-18-livepatch-backport-process`; D8 performed no
push or publication.

## Remaining boundaries

D8 performs no kernel, kpatch, real livepatch producer, actual capture, VM,
rollout, publication or lifecycle action. The check's private manager fixture
is not `.1+.2` artifact evidence. The accepted campaign uses a tracked
development-short selector phase, then a qualification-only release selector
revision and exact-final-head release matrix; D8 adds no runtime override or
older-boot lane. The final committed-candidate aggregate and campaign remain
D5/final-verification obligations.
