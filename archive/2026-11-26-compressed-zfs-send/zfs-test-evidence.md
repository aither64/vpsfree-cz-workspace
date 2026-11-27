# ZFS send/receive regression package

Owner: implementer2. Final raw regression PASS at
`ca3b829d5c253b68c8eae15f549fe3b6a51ae684`: all eight cases, 32 sends, full and
incremental trigger checks, original-oracle integrity and cold reopens passed.
The prior 6088b482e failure is historical provenance only. No integration or
deployment; application scenarios are coordinated separately by the lead.

## Current-head CI preparation failure

[CI run 45907615526](https://github.com/vpsfreecz/vpsadminos/actions/runs/45907615526),
workflow `162100852`, attempt 1, exact head
`ca3b829d5c253b68c8eae15f549fe3b6a51ae684`, branch
`2026-11-26-compressed-zfs-send`, finished `failure` at
2026-11-27 08:42:53 UTC. Build/cache job `140208029642` passed. Test job
`140314737983` failed during batch preparation: **111 tests selected, zero
executed**, then the result step correctly reported no completed test results.
This CI acquisition gap is separate from the passing local final-head raw eight
cases recorded below; CI did not produce a ZFS integrity assertion failure.

Unexpired artifact `15183802261`, `os-test-logs-45907615526-1-native`, binds
the same run/head and contains the complete prebuild log. Retained locally at
`verification/ci-45907615526-attempt1-native/`; failed step output is
`verification/ci-45907615526-attempt1-failed.log`.
`prebuild-20261127-3781869-cdt27y/build.log:6534`–`:6589` identifies two failed
hash-pinned kernel archive downloads after the configured retries:

| Source revision / URL under `https://github.com/vpsfreecz/linux/archive/` | Failed source derivation | HTTP evidence |
| --- | --- | --- |
| `36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5.tar.gz` (6.12.119) | `/nix/store/h3qmk4xlgfklhg16bkbkp6677vii3frx-36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5.tar.gz.drv` | 429 on all displayed attempts |
| `a770f5086fc500ca258852aea1cb3e209a342d2b.tar.gz` (6.18.49) | `/nix/store/34igcjs8z6nwiv9q689df009zl170wc4-a770f5086fc500ca258852aea1cb3e209a342d2b.tar.gz.drv` | repeated 502, final 429 |

The failure cascaded through stable `linux-config`/livepatch manifests and
6.18.49 kernel selftests to the aggregate prebuild JSON. Kernel images were
substituted from the OS cache; source acquisition was still needed by those
other preparation consumers. The fetch definitions, kernel catalog, workflow
and selftest source are unchanged in this feature range. No compressed-send
source/fixture correction is indicated by this evidence. Prebuild log SHA256:
`9bda3c3ed4eb73ee351bb1ec11152c24fce10215151163bc5431c2f116ebeda7`.

Lead accepted this bounded diagnosis. The next decision depends on changed
source-acquisition availability; verifying only those two hash-pinned fetch
outputs on the affected runner/cache would be smaller than another full CI run,
but no such operation or rerun is authorized or performed by this package.
Lead retains the explicit CI gap and any later allocation. No CI mutation,
dispatch, cancellation, VM/build/evaluation, source edit, commit or push occurred.

## Final raw-run acceptance receipt

- Source: published/reviewed `ca3b829d5c253b68c8eae15f549fe3b6a51ae684`, full
  range `ff3450aad138e00d3be0e8a6b875b396d54d9e66..ca3b829d5c253b68c8eae15f549fe3b6a51ae684`.
  Wrapper `verification/run-zfs-send-recv-ca3b829d.sh` required this exact HEAD,
  clean worktree and absent `VPSADMINOS_CONFIG` before executing the command below.
- Terminal native tool 29212: exit 0; numeric receipt
  `verification/zfs-send-recv-ca3b829d.exit-status` contains `0`. Outer log
  `verification/zfs-send-recv-ca3b829d.log` reports success in 677.84 seconds;
  canonical script took 594.88 seconds and `test-result.txt` is `expected_success`.
- Canonical state/log directory:
  `/tmp/os-test-compressed-zfs-send-ca3b829d5/os-test-zfs__send-recv-6327caac`.
  `test-runner.log:694` through `:1528` record all eight passing examples, critical
  compressed 9→12 first. All four ashift pairs pass with compression on/off.
- Exact shell-log inventory: 32 successful data-send pipelines (16 compressed,
  16 incremental); 288 successful independent reference verifications including
  176 snapshot reads; 32 successful export/uncached-import cycles and 32
  `cachefile=none` assertions. Each full/incremental hop, live dataset and retained
  s0/s1 snapshot has exact paths, sizes, SHA256 and `cmp` coverage before/after
  cold reopen. All actual leaf ashift assertions and eight supplemental clean
  scrubs pass. Initial pool-readiness polling returned nonzero while tank started;
  all send/verify/reopen/trigger/scrub commands returned 0.
- Trigger records at `test-runner.log:675`–`:678`: both s0 and s1 use
  `nested/partial-2048.bin`, logical offset `0x0`, source
  `('lz4', 4096, 2560)` → first `('lz4', 4096, 4096)`. Four trigger commands
  succeed: before forwarding and after the second receive for each snapshot.
  Both after-second commands also assert matching second-hop LZ4/4096/4096
  metadata. This is executed block-shape evidence, not a property or ratio proxy.
- Cleanup: `machine-log.log` records QEMU PID 2579645/start ticks 233566487,
  `qemu_exit STATUS: 0`, then native destroy at 2026-11-27 00:04:33 +0100.
  Virtiofsd logs client disconnect/shutdown. Terminal watcher reported the owned
  runner/QEMU/virtiofsd gone; a fresh exact-state process scan found none and the
  recorded QEMU PID is absent. No processes were stopped by this evidence task.

Actual prepared and immutable artifacts, read from this run:

| Artifact | Exact path |
| --- | --- |
| Repository-source root | `/nix/store/80a8yylb9vyq7wi3q8il3d3b3dsrfm43-test-runner-repository-source` |
| Frozen repository source | `/nix/store/vf0hczk7i09bap0bvmaikd639fd0sc60-source` |
| Prepared JSON | `/nix/store/kc68cw2n1wx7y7r4ppdif344xmfjwhxc-os-test-zfs-send-recv.json` |
| System | `/nix/store/8q3msl7y92v1cw4jjp0ka9jvwrvwk9mh-vpsadminos-system-vpsadminos-26.05.git.ca3b829` |
| Kernel | `/nix/store/vpsm82445hs0kq75j6c6pjn4iqwilgbk-linux-6.12.119/bzImage` |
| Kernel module tree | `/nix/store/1dnyd47sk40792z1grzq3a9zm0pq27g4-linux-6.12.119-modules` |
| ZFS module | `/nix/store/1dnyd47sk40792z1grzq3a9zm0pq27g4-linux-6.12.119-modules/lib/modules/6.12.119/kernel/fs/zfs/zfs.ko.xz` |
| ZFS userspace | `/nix/store/vlv9kds4wafqnqbx8zcaiz5h149igh96-zfs-user-2.3-vpsadminos` |
| Initrd | `/nix/store/aypswxb94nrjdw07pvdl2rhx0qs0qpri-initrd/initrd` |
| Squashfs | `/nix/store/5yhmnpsjkff54ii6avv98f9vambq8wzr-squashfs.img` |

The prepared JSON uses one 8192 MiB/four-CPU direct-boot guest and a 10 GiB tank
disk. Its SHA256 is
`a5e9048f26d7e594bc3881f961567f3a21cb76a0f8ce2fd554cfd8d5a3b2c901`.
Frozen fixture SHA256s match the final branch: Nix
`c325673613de41819139149dcaa627b47fed724941f35e1b144483de2f485664`, Python
`c5c988c0f045946bcb9467f57eec79a705466e962b39399358cb9a324220759f`.
Frozen catalog selects Linux `36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5` and
ZFS `481845fca6ae3f61ca2262c1a5693a58ae364650` with the hashes/patch already
recorded below. Actual derivations are
`/nix/store/n6z6b8vdy495qqp14wgb2427nzrzl2py-linux-6.12.119.drv` and
`/nix/store/vpvdy6pbvk68j5kl9djr2za8pj9w71zz-zfs-user-2.3-vpsadminos.drv`.

Complete frozen flake input graph: root → impermanence, netlinkrb,
**nixpkgs_2** (root's `nixpkgs`), nixpkgsUnstable, ruby-lxc;
impermanence → home-manager and nixpkgs; home-manager's nixpkgs follows
impermanence/nixpkgs. Thus the impermanence nixpkgs node is distinct from the
root's selected nixpkgs. The authoritative frozen `flake.lock` SHA256 is
`6412ce66c16851cbb920a5ecda06f414da2a45f9bfa7e57939fba38cc09c761f`.

| Lock node | Source | Revision | NAR hash |
| --- | --- | --- | --- |
| home-manager | nix-community/home-manager | `c47b2cc64a629f8e075de52e4742de688f930dc6` | `sha256-kkgA32s/f4jaa4UG+2f8C225Qvclxnqs76mf8zvTVPg=` |
| impermanence | nix-community/impermanence | `fa627f4c8b8e92f58f58a73d99ee4e1304e64eb2` | `sha256-s0TeXWG5Ci75Y/Hzon0Z7NrN/fG773Rc54/z6oPFszQ=` |
| netlinkrb | vpsfreecz/netlinkrb | `d9de53d843d2586ffa5b7b404887fa801c697ddf` | `sha256-0bXTWUdUDr2XP+bEIfIbxXap8Niva/IoPXTxFeXXImg=` |
| nixpkgs | nixos/nixpkgs | `e4bae1bd10c9c57b2cf517953ab70060a828ee6f` | `sha256-Kell/SpJYVkHWMvnhqJz/8DqQg2b6PguxVWOuadbHCc=` |
| nixpkgsUnstable | NixOS/nixpkgs | `2786a2a72088ecf32aea5b3ec52099e6a7cff78f` | `sha256-f/VVvxf5RsQgWVhUtefoca5ktVg0DA2bnkMOcmSnozo=` |
| nixpkgs_2 | NixOS/nixpkgs | `0dc498bfe49baeb18b0f9891e800b53bb2603193` | `sha256-s/0jq8usZtLVOolYBwmyUmd3JsfAu7w3FU+a0dgMqSY=` |
| ruby-lxc | vpsfreecz/ruby-lxc | `004bf35eb90d41ba60b347b5b1e73d868a4f95d9` | `sha256-guAdOSP9MyCL3BQ1LGXAhcCoXgEU1fUE69d2ATMqUGE=` |

This receipt uses existing artifacts only: no test rerun, source edit, commit,
VM control or broader cleanup. Raw regression acceptance is complete at the
exact final head; fleet/external-receiver compatibility and application tests
remain outside this receipt.

## Exact scope and history

- Repository: `git@github.com:vpsfreecz/vpsadminos.git`, target `staging`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-compressed-zfs-send/vpsadminos`.
- Branch: `2026-11-26-compressed-zfs-send`.
- Initial branch base: `ff3450aad138e00d3be0e8a6b875b396d54d9e66`.
- Package parent: `5084058d74f3971ffa921f3d71b62ce6f4254b22`.
- Final package/branch head: `ca3b829d5c253b68c8eae15f549fe3b6a51ae684`.
- Own change: `tests/all-tests.nix` registration and new
  `tests/suite/zfs/send-recv.{nix,py}`; 282 inserted lines across three files.
- Working tree and index verified clean after amend and publication. The prior
  6088b482e head and corrected ca3b829d5 head are recorded below. No repository
  merge claim was needed for the feature correction/publication.

The complete base-to-head series has two logical commits:

1. `5084058d74f3971ffa921f3d71b62ce6f4254b22`
   `osctld: enable configurable compressed ZFS sends` (implementer0).
2. `ca3b829d5c253b68c8eae15f549fe3b6a51ae684`
   `tests/zfs: cover two-hop compressed send across pool ashifts` (this package).

The second commit preserves the first unchanged. There are no intermediate
test commits, superseded approaches, dependency/pin streams, migrations,
persisted format changes or migration consumers in this package. Independent review and the lead-accepted narrow corrections cover the full
`ff3450aad..ca3b829d5` range and final diff; this evidence-only task invokes no
additional review. Nothing here is merged, released or
deployed. The regression owner was amended for the narrow findings below; the policy
commit was preserved exactly. Old reviewed/published/tested revisions remain
identified here; no old failed run is claimed as a final-head pass.

## Feature publication continuation

Lead explicitly authorized publication after accepting the cachefile correction.
Fetched origin, verified clean tree/index and observed remote feature head
`6088b482e36b4a1658a466ca0da9f691845b5f51` and default `staging` head
`ff3450aad138e00d3be0e8a6b875b396d54d9e66`. Published only the unmerged feature:

```sh
git push --force-with-lease=refs/heads/2026-11-26-compressed-zfs-send:6088b482e36b4a1658a466ca0da9f691845b5f51 \
  origin ca3b829d5c253b68c8eae15f549fe3b6a51ae684:refs/heads/2026-11-26-compressed-zfs-send
```

The origin remains SSH `git@github.com:vpsfreecz/vpsadminos.git`. Push succeeded;
fresh `git ls-remote` proves feature equality to final
`ca3b829d5c253b68c8eae15f549fe3b6a51ae684` and unchanged default
`ff3450aad138e00d3be0e8a6b875b396d54d9e66`. Tree/index clean. Captured comparison
with `dev-session worktree capture-comparison` using that exact base/head.
This is feature publication, not default integration. No merge, deployment,
local VM launch or test rerun occurred in this continuation.

New CI sources are repository `vpsfreecz/vpsadminos`, provider GitHub, event
`push`, branch `2026-11-26-compressed-zfs-send`, attempt 1 and head
`ca3b829d5c253b68c8eae15f549fe3b6a51ae684`:

| Workflow | Workflow ID | Run ID | Observed status |
| --- | --- | --- | --- |
| CI (ci) | 162100852 | [45907615526](https://github.com/vpsfreecz/vpsadminos/actions/runs/45907615526) | queued |
| Livepatch qualification | 418457006 | [45907615699](https://github.com/vpsfreecz/vpsadminos/actions/runs/45907615699) | pending |

Cancellation was limited to verified superseded active CI for the exact branch
and old 6088b482e head. Old CI (ci) `45904975142`, workflow `162100852`, attempt
1 was queued; `gh run cancel` succeeded, and the follow-on branch listing
confirmed `completed/cancelled`. Old Livepatch `45904975185`, workflow
`418457006`, attempt 1 was already `completed/cancelled` on fresh read, so no
duplicate cancellation was sent. Old RSpec `45904975055` and RuboCop
`45904975077` remain `completed/success` and were untouched. No current-head or
other-branch runs were cancelled. New CI was inventoried only, not awaited.

The old reviewed/published/tested 6088b482e provenance and its failed raw run
remain below. The new ca3b829d5 full-matrix/trigger result is now recorded above;
old seven-case evidence remains separate historical provenance.

## Runtime correction: uncached pool reopen

Final correction head: `ca3b829d5c253b68c8eae15f549fe3b6a51ae684`.
Old tested/published head: `6088b482e36b4a1658a466ca0da9f691845b5f51`.
Both full ranges start at `ff3450aad138e00d3be0e8a6b875b396d54d9e66`.
Range-diff confirms the identical policy commit
`5084058d74f3971ffa921f3d71b62ce6f4254b22`; only the regression owner changed.
No migrations, source functionality, fixture bytes, content assertions or send/
receive flags changed. Delta: one Nix file, six additions/three deletions and
commit rationale. New Nix SHA256:
`c325673613de41819139149dcaa627b47fed724941f35e1b144483de2f485664`.

Authoritative prior run receipt from lead: native exec 69241 exited 1 after
589.18 seconds; watcher verified runner/QEMU/virtiofsd gone. Script execution
was 502.43 seconds, with seven examples passing and the critical compressed
9→12 example failing in 9.5 seconds. Logs are retained under
`/tmp/os-test-compressed-zfs-send-6088b482-r2/os-test-zfs__send-recv-6327caac/`.
`machine-shell.log:6710` and `test-runner.log:2009` show successful original-byte
checks after B reopen, then `zdb` exit 1 opening `ashift-dst/first@s0` with
`File exists`. The same trigger call already parsed source `@s0` successfully.
There is no successful full-matrix/trigger claim for that run.

Cause: `cachefile` is nonpersistent (`module/zfs/spa.c:10094` at pinned ZFS
481845f...). Reopen omitted `-o cachefile=none`, so B entered the default pool
cache. ZDB initializes its userland namespace from that cache before its `-e`
import (`cmd/zdb/zdb.c:9537`, `module/zfs/spa_misc.c:2642`,
`module/zfs/spa_config.c:82`); duplicate `spa_import` returns `EEXIST`
(`module/zfs/spa.c:7112`). This was an open-path fixture error before block
inspection, not a snapshot-name error or failed data-integrity assertion.

Correction keeps `-o cachefile=none` on every B import and immediately asserts
`zpool get -H -o value cachefile ashift-dst` is `none`. That assertion is the
runtime preflight for this exact cause. The existing group now uses supported
`order: :defined`, with 9→12/compressed first, retaining all eight cases. The
actual rendered `TestRunner::TestEvaluator` DSL passed eight unskipped examples,
explicit ordering and the first critical title; no runner extension was added.
Nix parse, locked formatter, rendered Ruby syntax and mandatory amend hooks
passed. Byte/hash/snapshot/L0/metadata assertions and non-forced receives are
unchanged. Synthetic parser checks had mocked subprocess output, so they never
exercised pool import/cache state; no host runtime proof is claimed because the
host lacks `/dev/zfs` and ZFS tools. No extra VM was launched by this owner.

The lead accepted diagnosis, import preflight and critical-first ordering. The
required fresh monitored full eight-case final-head run passed as recorded above. Existing
seven-case results retain only their original scope. Old guest/test data remains
untouched; no cleanup or active guest control was performed.

## Narrow review remediation: receiver atime

Reviewer found that mounted content checks with the default `atime=on` could
modify B/first and B/second after `s0`, causing ordinary incremental receives
to reject the changed destination. Both dedicated pool roots now set
`-O atime=off`. Before reading each child dataset, the test asserts both value
`off` and source `inherited from ashift-src` or `inherited from ashift-dst`.
No forced receive was introduced; all path/byte/hash/snapshot/cold checks remain.

Pinned ZFS `module/zcommon/zfs_prop.c:498` registers atime with default value
1/on and `PROP_INHERIT`. Sends remain `-L` or `-c -L` without property-preserving
`-p`, so receiver children inherit the explicit destination pool-root setting.
The normal non-forced `s1` receives remain the integration check that integrity
reads have not dirtied the receiver since its previous snapshot.

Old reviewed range:
`ff3450aad138e00d3be0e8a6b875b396d54d9e66..350dd914fc50e71d984289f44f22aae1fb822509`.
New range:
`ff3450aad138e00d3be0e8a6b875b396d54d9e66..6088b482e36b4a1658a466ca0da9f691845b5f51`.
`git range-diff` confirms identical policy commit
`5084058d74f3971ffa921f3d71b62ce6f4254b22`; the regression delta is exclusively
six Nix diff lines (five additions, one replacement) and the commit message's
atime rationale. Fixture and registration blobs and `flake.lock` are unchanged.
Fresh `git ls-remote --heads origin refs/heads/2026-11-26-compressed-zfs-send`
returned no remote feature ref before the amendment. No migrations, deployed
heads, published history, consumers or supported state boundaries are affected.
The new Nix fixture SHA256 is
`9ba0932077da2dc96322655fe350d0c2746046761193be543d40c3e7c9c5f3dc`.

Remediation quick checks passed: Nix parse/locked nixfmt, registration/rendered
Ruby syntax, actual RSpec DSL declaring all eight non-skipped examples, Python
syntax, fixture s0/update/s1 integrity and intentional same-size corruption
rejection. Mandatory Nixfmt/KernelEntryCorrectness hooks passed on amend;
commit-message hooks passed with one advisory 72-column warning. Tree/index
verified clean afterward. At that pre-run checkpoint no push or VM operation
had started; subsequent publication and final passing VM evidence are above.

## Implemented assertions

- Eight ordinary RSpec examples: 9→9, 12→12, 9→12 and 12→9, each with `-c -L`
  and `-L`. Each example has two full sends followed by two incremental sends:
  A/source→B/first→B/second, 32 total data sends. Both pipeline statuses count.
- One standard `with-tank` VM; two dedicated 512 MiB sparse file-vdev pools.
  Assert available file-vdev module ashift parameters, then actual leaf type,
  exact backing path and ashift in `zdb -e -p <backing> -C <pool>` output.
  Dedicated pools use LZ4, 4 KiB records, no dedup, one copy, no embedded data and inherited `atime=off`.
- About 4 MiB of deterministic baseline data: three partially compressible
  1 MiB files, one entropy control, exact small text and an empty file.
  `s1` changes byte ranges, adds a file and removes a file. Expected buffers,
  reference files and SHA256/size manifests are generated independently outside
  A/B before source writes; B/first never serves as the oracle.
- Check exact paths (including directories), sizes, SHA256 and bytewise `cmp`
  for mounted data and preserved snapshots after every receive. After `s1`,
  retained `s0` and updated `s1` are both checked. Print expected/actual hashes
  on data mismatch.
- Export/import B before each resend and after each second receive, then repeat
  original-oracle checks. Pinned `dsl_pool.c:411` schedules ARC flushing on
  export; `arc.c:4679` explains that a reimport gets a different load GUID, so
  the previous ARC identity is not reused even during asynchronous eviction.
- In compressed 9→12, bind an ordinary source L0 LZ4 block with
  `psize < lsize == 4096` to the same file/logical offset on B/first with
  `psize == lsize == 4096`; check that offset's metadata on B/second. Assert
  this for both full and incremental stages. A missing shape, unsupported
  printer format or failed `zdb` is a hard failure with bounded raw evidence.
  Scrub and zero device error counters supplement subsequent byte checks.

The corrected block invocation is
`zdb -e -p /tank/zfs-send-recv/backing -dddddd -bbbbbb <dataset@snapshot> <object>`.
At ZFS `481845f...`, `cmd/zdb/zdb.c:2527` requires six `-b` flags to select
the full block-pointer printer; six `-d` flags alone omit compression.
Architect0 explicitly accepted this refinement (message
`1118689d-49b8-43b1-9c59-189d09e55ea9` and reply). Parsing uses explicit LZ4,
logical and physical sizes from the same L0 record, never allocation size.

## Quick checks and limits

Passed during implementation:

- `nix-instantiate --parse` on both changed Nix files.
- Direct `tests/all-tests.nix` evaluation with the locked nixpkgs source proves
  registered `zfs/send-recv`, name `zfs-send-recv`, tags `ci` and `regression`,
  and renders its Ruby script. `ruby -c` passes.
- The actual `TestRunner::TestEvaluator` DSL loads the rendered script with
  guest execution disabled for this check: exactly eight examples, none skipped
  or pending. This checks DSL declaration, not guest behavior.
- Python compilation with bytecode disabled; deterministic generate, source-copy,
  update and both manifest verifications in a temporary directory. Deliberate
  corruption is rejected. No generated cache remains in the repository.
- Source-format parser probe binds offset 0x1000, LZ4, lsize 4096 and psize 2560;
  rejects a nonordinary record and a nonzero `zdb` result. These are synthetic
  printer records, not executed ZFS output.
- User-space LZ4 sizing of record zero produces header-inclusive sizes
  2118/2770/3122 for prefix sizes 2048/2560/3072. Rounded ashift-9 sizes are
  2560/3072/3584. This supports fixture choice but does not establish the
  actual ZFS receive precondition; the guest assertion still must pass.
- Locked nixpkgs `nixfmt --check`, staged `git diff --check`, mandatory Nixfmt
  and KernelEntryCorrectness pre-commit hooks. Commit-message hooks pass;
  advisory 72-column warnings remain within the required 80-column limit.

Hook environment reuses implementer0's installed/signed root bundle without
reinstalling or bypassing it: source
`/tmp/compressed-zfs-send-os-policy-nohook.env`, unset `RUBYOPT`, root Gemfile,
isolated `/tmp/compressed-zfs-send-os-policy-gems`, patched Ruby
`/nix/store/gwf0a88s0h4jnb91h5mviyb1nxvi1431-ruby-3.4.12/bin` and pinned
`/nix/store/y7dzw78kc9rcr53j9zzsjw3imljn4ax4-nixfmt-1.5.0/bin` on PATH,
then `bundle exec git commit -F /tmp/compressed-zfs-send-regression-commit.txt`.
First direct Git invocation could not load the isolated Overcommit gem;
`bundle exec` resolved it. Next hook attempt lacked nixfmt on that component
shell's PATH; adding the locked formatter resolved it. Final hooks passed.

One broad `nix develop --command nixfmt ...` began substituting/building
unrelated default-shell documentation dependencies; the owned client was
interrupted at about 36 seconds and replaced with the specific locked nixpkgs
formatter. No Linux kernel build occurred. All tool sessions are completed.

No separate product documentation change is needed for this test-only package:
maintainer rationale and invariants are beside the fixture/assertions, policy
documentation is implementer0's package, and temporary verification instructions
belong here. Review inventory: ZFS regression → test maintainers/reference →
`tests/suite/zfs/send-recv.{nix,py}` → static checks and final guest PASS above.

## Source and input identity for the monitored run

Use the final reviewed OS branch head above, with no local configuration or
kernel override. `flake.lock` SHA256:
`6412ce66c16851cbb920a5ecda06f414da2a45f9bfa7e57939fba38cc09c761f`.
The complete lockfile at that head is authoritative for its dependency graph,
including home-manager and its separate nixpkgs input.

- Root nixpkgs (lock node `nixpkgs_2`): `0dc498bfe49baeb18b0f9891e800b53bb2603193`.
- Impermanence nixpkgs (lock node `nixpkgs`): `e4bae1bd10c9c57b2cf517953ab70060a828ee6f`.
  The final frozen graph above supersedes the earlier ambiguous node label.
- nixpkgsUnstable: `2786a2a72088ecf32aea5b3ec52099e6a7cff78f`.
- impermanence: `fa627f4c8b8e92f58f58a73d99ee4e1304e64eb2`.
- netlinkrb: `d9de53d843d2586ffa5b7b404887fa801c697ddf`.
- ruby-lxc: `004bf35eb90d41ba60b347b5b1e73d868a4f95d9`.
- Stable catalog: Linux 6.12.119,
  source `36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5`, hash
  `sha256-waoWJ4veFoZdrAD96XqP8Ff15Vgv+JOJAxkUm2lDSZc=`;
  ZFS `481845fca6ae3f61ca2262c1a5693a58ae364650`, hash
  `sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=`, existing
  `os/packages/zfs/zfs235-free-account.patch` unchanged.

An evaluation-only direct-import probe rendered one 8192 MiB/four-CPU guest,
10 GiB disposable tank disk and stable Linux path
`/nix/store/vpsm82445hs0kq75j6c6pjn4iqwilgbk-linux-6.12.119/bzImage`.
It built/booted nothing. The normal runner passes its flake test-framework input
graph; capture that final prepared config and output paths from the actual run,
not this preliminary probe, as the authoritative execution receipt.

## Executed final-head command

From the worktree above, with `VPSADMINOS_CONFIG` absent and final head verified:

```sh
./test-runner.sh test --stop-on-failure \
  --state-dir /tmp/os-test-compressed-zfs-send-ca3b829d5 zfs/send-recv
```

For runtime `argv`, use `./test-runner.sh`, `test`, `--stop-on-failure`,
`--state-dir`, `/tmp/os-test-compressed-zfs-send-ca3b829d5`, `zfs/send-recv`.
The lead ran this through the monitoring workflow. The retained logs, prepared
JSON, source/input identity and final status are recorded above. This package
retains diagnosis/fix ownership; no new run is requested by this receipt.

The initial estimate was 5–10 minutes; the final measured duration was
677.84 seconds including preparation and native cleanup. Small guest commands/sends use 60 seconds, scrub wait 120 seconds.
Stop/escalate an unexpected local Linux build, preserving the Nix log and
derivation identity for diagnosis; no kernel-source/config change is intended.
Quiet substitution alone is not failure. Report the first failure with its
example, command and bounded evidence; do not blindly rerun the matrix or relax
ashift/compression/byte assertions. A successful run must report all eight
examples and both trigger records, not only successful sends or a clean scrub.

Raw regression gates complete: committed review/narrow corrections, actual
leaf-ashift/ZDB fixture calibration and full cold-read integrity VM pass. Policy
integration scenarios are owned/coordinated separately. Fleet/external receiver compatibility,
other compression algorithms, encryption/raw streams and resume tokens are
outside this test's evidence. No historical buggy kernel is requested.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-compressed-zfs-send/
