# Staging node Confctl build failure

## Canonical reproduction

Canonical CONFIG master was `5241d35281dabe0314a8dd66c43a4d23f85e3094`
when checked over SSH. The detached scratch checkout has tree
`df916ec1ffe6f5712a7ec0523d8b5c0f503c0b23` and uses the committed lock,
SHA-256 `75d320e0ccafe585e4f3098807f427bf2f72f7ae641b1ba06eb33c74a490d22d`.
It has no input overrides or generated `configs/node/kernels.json`.

| Source | Revision | Store source |
| --- | --- | --- |
| CONFIG | `5241d35281dabe0314a8dd66c43a4d23f85e3094` | `/nix/store/zg59vmji039x7q9fcp5v0ssb6wlkqa6c-source` |
| Confctl | `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17` | `/nix/store/zk6akb5fjaad7x85xzzk9823gq7s1bkx-source` |
| `nixpkgsStaging` | `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e` | `/nix/store/qakjiwj73asprzx1j6zrh44va82qm9nj-source` |
| `vpsadminosStaging` | `9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2` | `/nix/store/rbcsmmwq2nygb9a6zx42jp0kb4bavvx6-source` |
| `vpsadminStaging` | `a2c7a56fdefe35cee716f757d49258659380b62d` | `/nix/store/jzgz74gsl3zcjy4s4f8zj9d0dix7mw4i-source` |

The two machine plans select the staging Nixpkgs, OS and provider roles. The
OS and provider follow `nixpkgsStaging`, whose `.version` is `26.05`.
Both `confctl.build` keys and all four leaves were checked individually with
`nix eval --impure --no-write-lock-file --raw` against `drvPath`.

| Direct machine key | `toplevel` | `autoRollback` |
| --- | --- | --- |
| `m_cz_vpsfree_nodes_stg_node1_cd7ccd6a` | exit 1 | exit 1 |
| `m_cz_vpsfree_nodes_stg_node2_c7164179` | exit 1 | exit 1 |

Each error identifies `nix.daemon` in the locked vpsAdminOS source's
`os/modules/config/defaults.nix`. Its `daemon.enable` default expects
an option provided by the 26.11 NixOS module. Confctl passes the machine's
26.05 package set into this vpsAdminOS evaluation, so both public attributes
fail before Nix produces a build plan.
[Effective inputs](staging-daemon-check-evidence-1/baseline.input-info.json) ·
[Source archive map](staging-daemon-check-evidence-1/baseline.archive.json) ·
[Combined error](staging-daemon-check-evidence-1/baseline.four.stderr) ·
[Four direct results](staging-daemon-check-evidence-1/baseline.reproduction.tsv)

## Earlier coverage

The earlier CONFIG port's realized generation directories and accepted
build log cover `cz.vpsfree/machines/build`, `cz.vpsfree/containers/int.utils`
and `cz.vpsfree/containers/prg/proxy`. The retained package-C and default
refresh outputs mention the staging nodes in machine/input metadata. The
porting guide's staging node1 example also resolved only its key and input
selection. P4's proposed staging host build was explicitly unrun. The
livepatch rollout runbook contains commands for both nodes without a result
receipt. The inspected session logs and generation inventory contain no
realization of these exact two staging systems and rollbacks.
[P4 evidence](P4-host-acceptance.md#consumer-interfaces-and-remaining-claims) ·
[Porting guide verification](configuration-porting-cz.md#quick-checks)

## Candidate `529ce95b` verification

The operator selected staging Nixpkgs 26.11 at `66c57d8321982360dbdfea29dc7815778ae28b97`.
Candidate `529ce95b5b2aeb98bd18d40b3b8b3556fc2a1195` retained OS `9f346619`,
provider `a2c7a56f`, and both machine keys. It clears the original
`nix.daemon` error. Both public rollback attributes evaluate to
`/nix/store/p44fvwg9bg0f3mrc1rvvj243fbpv8cxa-auto-rollback.rb.drv` and
`/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb`.
That shared rollback output is already available locally. A dry run of the
two public rollback attributes selects zero builds or substitutions.

Both `toplevel` attributes exit 1 independently at the locked OS's
`os/overlays/packages.nix:30`. Its `perf` override asserts version `7.3.7`,
while the selected Nixpkgs provides `7.3.8`. CONFIG's `environments/base.nix`
selects `pkgs.perf` in `environment.systemPackages`, so both direct system
attributes force the assertion. This blocks the four-output dry build plan.
[Rollback identities](staging-daemon-check-evidence-1/final.rollback-identities.json) ·
[Node1 error](staging-daemon-check-evidence-1/final.node1.toplevel.stderr) ·
[Node2 error](staging-daemon-check-evidence-1/final.node2.toplevel.stderr) ·
[Full assertion trace](staging-daemon-check-evidence-1/final.trace.stderr)

## Private inputs and local fixture

The immediately preceding CONFIG lock, `c934b172a23cfd42892283a00a9184cc07ea7eb5`,
paired `nixpkgsStaging` `64ac961a` with vpsAdminOS `f2b3b982`. Its actual
node1 toplevel evaluation reached the `/secrets/nodes/initrd/ssh_host_ed25519_key`
path and stopped there. The scratch host lacks `/secrets/nodes`. Both nodes
import the common netboot configuration, which refers to the initrd host key
paths. Neither secrets nor a replacement were supplied to the evaluation.
[Previous pairing error](staging-daemon-check-evidence-1/previous-paired.four.stderr)

A separate local fixture supplies disposable RSA and Ed25519 host keys from
a `0700` scratch directory bound over `/secrets` only in a private mount
namespace. The mount is gone when the process exits, and its marker is absent
outside the namespace. No key bytes appear in the evidence directory. The
historical pair then evaluates all four attributes successfully. The frozen
26.11 candidate still reaches the same `perf` assertion. These are local
test-key derivations. The exact operator build requires the original private
inputs in its normal authorized environment. The build host configuration
imports the ordinary deployment environment, but access to the actual
initrd keys was not checked on that host. The fixture needs no such access.
[Namespace check](staging-daemon-check-evidence-1/test-secrets-namespace.log) ·
[Historical fixture derivations](staging-daemon-check-evidence-1/previous-paired.fixture.four.json) ·
[26.11 fixture failure](staging-daemon-check-evidence-1/final.fixture.four.stderr)

Both checked host definitions disable the unstable kernel choice. The
repository selector reads an optional ignored local `configs/node/kernels.json`
before falling back to the OS stable kernel. The failing and last paired OS
pins both declare `6.12.121` as that default. The release string alone leaves
the exact kernel, ZFS and livepatch derivations to be checked against the
accepted baseline after candidate selection. No production kernel inventory
was queried. The retained `c421` public product projection has a build-1
6.12.121 kernel and built-in ZFS, with public livepatch rows for 6.12.48,
6.12.113 and 6.12.120.
The earlier working CONFIG pair's two test-key system derivations select
the same direct kernel (`xjwrl3y5…`) and built-in ZFS (`wn42m459…`). Those
older CONFIG identities differ from the accepted OS projection's `8amzwnc6…`
kernel and `n45xfhsw…` ZFS. The comparison must preserve the identity of
each baseline and identify which one the new top level selects. At preflight
the retained `c421` 6.12.121 kernel output was locally valid and its built-in
ZFS producer output was absent. The candidate dry plan determines whether
that producer is needed.
[Accepted OS product reference](staging-daemon-check-evidence-1/accepted-c421.kernel-reference.json) ·
[Earlier CONFIG lineage](staging-daemon-check-evidence-1/previous-paired.fixture.lineage.tsv) ·
[Local availability](staging-daemon-check-evidence-1/accepted-c421.current-availability.tsv)

## Build preparation

Use the reviewed immutable CONFIG candidate and evaluate these four actual
attributes. A separate Nix dry run of the same roots measures substitution and
realization scope. The normal selected-machine build also registers both
Confctl generations for later use. The pinned `confctl ls` confirmed that
the brace pattern selects exactly these two physical machines.
[Selection transcript](staging-daemon-check-evidence-1/baseline.selection.log)

```sh
nix build --impure --dry-run --no-link --no-write-lock-file \
  '.#confctl.build.m_cz_vpsfree_nodes_stg_node1_cd7ccd6a.toplevel' \
  '.#confctl.build.m_cz_vpsfree_nodes_stg_node1_cd7ccd6a.autoRollback' \
  '.#confctl.build.m_cz_vpsfree_nodes_stg_node2_c7164179.toplevel' \
  '.#confctl.build.m_cz_vpsfree_nodes_stg_node2_c7164179.autoRollback'

nix develop -c confctl build --yes --max-jobs 2 --cores 4 \
  'cz.vpsfree/nodes/stg/{node1,node2}'
```

## Corrected candidate `c3f967af`

CONFIG `c3f967af6225236be3a7a4d7e2754672411698e8`, tree
`081faf4d7088edc4275c56c0734188b8ecc1bbee`, selects Nixpkgs `66c57d83`,
OS `4751264e` and vpsAdmin `a2c7a56f`. The exact public expression evaluates
all four leaves inside the test-key namespace. Both direct non-fixture
toplevels clear the two prior source failures and stop at the missing
initrd SSH key on this machine. Both evaluation routes report the `libz`
alias warning. The two test-key system outputs below are distinct from an
operator build with the deployment keys.

| Attribute | Derivation | Output |
| --- | --- | --- |
| node1 toplevel | `ydlbba2x88d2xxz4p7j0dhn83kp208v4` | `m1604pklg1wisagain4gk7bjvqvx3crl` |
| node2 toplevel | `78ga3xbyf4vmndl5r8pl7w4drg4y1qvq` | `bz96z2hz9yn6hm2x2m12i7yh8xfslhmb` |
| node1 and node2 autoRollback | `p44fvwg9bg0f3mrc1rvvj243fbpv8cxa` | `5pzrqssyskbbi66kv3zfc1f52pqwcif5` |

The four-output fixture preflight completed in 74 seconds. It planned
330 derivations and 184 substitutions, totaling 387.7 MiB to fetch and
2.8 GiB unpacked. The exact kernel output is already available. The plan
substitutes its dev output and builds its shrunk modules and the node
initrds. It contains no kernel, built-in ZFS, kpatch producer, Ruby runtime,
GCC or LLVM compilation. It includes the eBPF loader and service artifacts,
some native Ruby gems, and the same host `perf` 7.3.8 derivation owned by
the provider check. Reuse that output once its isolated check completes.
[Exact evaluated identities](staging-daemon-check-evidence-1/candidate-c3f967af.fixture.four.json) ·
[Four-output dry plan](staging-daemon-check-evidence-1/candidate-c3f967af.fixture.dry.stderr) ·
[Immutable build arguments](staging-daemon-check-evidence-1/candidate-c3f967af.fixture.roots)

## Kernel lineage and rolling scope

Both candidate toplevels reference the accepted immutable `c421` 6.12.121
build 1 by exact kernel, dev and ZFS identities. The earlier CONFIG pair
uses the pre-pin site outputs. The two kernel NAR hashes differ. The Linux
and ZFS source revisions and source hashes match, and both recipes select
the same GCC 15.3 wrapper and kernel stdenv. The numbered build conversion
in OS `907e5c082` intentionally establishes a new baseline. It pins the
kernel and built-in ZFS to `3c1b4aef` and uses the plain feature attribute
set. The generated kernel configuration gains `ZFS y`. The ZFS derivation
switches from the old caller's `os/overlays/minify.nix` util-linux 2.42.4
override (`systemdSupport = false`) to the pinned build set's systemd-enabled
variant. The ZFS recipe embeds its mount and umount paths. These inputs affect
both the ZFS build and the kernel derivations. The new kernel's `modules.builtin`
lists ZFS and SPL.

| Identity | Last paired site `c934b172` | Accepted OS `c421` and candidate `c3f967af` |
| --- | --- | --- |
| Kernel drv / output | `xjwrl3y5…` / `88hv7hil…` | `8amzwnc6…` / `byqc6hi9…` |
| Kernel dev output | `x85pz0hj…` | `psh9hmhk…` |
| Built-in ZFS drv / output | `wn42m459…` / `lbslvaa3…` | `n45xfhsw…` / `zliq89s7…` |
| Kernel NAR SHA-256 | `EPPNkDus5fRdHp7xBGQ9aiAMTa1EhHINawRsBMsvT9g=` | `JurIWoehv9OwtgNbVL35q3w3gbNjxfoiOLXVqR7BY94=` |

Both 6.12.121 closures configure an empty kernel livepatch module inventory.
The candidate includes the livepatch manager and the eBPF reload path. The
6.12.113 rolling test proves a different specific transition. It does not
prove that a running pre-pin 6.12.121 node can switch to this system while
keeping its old kernel. A deployment decision that depends on a live switch
needs each node's booted generation, resolved kernel artifact, effective
kernel selection override, and loaded patch inventory. Use the build ID if
the artifact identity is ambiguous. For the older lineage, establish a
matching compatibility check or an authorized reboot decision. No running
node or production inventory was inspected here.
[Exact identity comparison](staging-daemon-check-evidence-1/lineage.identity-check.log) ·
[Derivation differences](staging-daemon-check-evidence-1/lineage.normalized-delta.txt) ·
[Observed NAR hashes](staging-daemon-check-evidence-1/lineage.outputs.local.tsv) ·
[6.12.113 rolling scope](H-runtime.md)

## Forward-compatible candidate `e87dc431`

CONFIG `e87dc4318916d8f44f93994d95449c449866220a`, tree
`966e6ef22b58ef14f8e902d7e8808e42842e900e`, pins OS
`e1ef62c3c9bdf27148125f480481d7f3654c042f`. That OS commit is a direct child
of upstream staging `ecec859f`. The host still selects Nixpkgs `66c57d83`
and vpsAdmin `a2c7a56f`. The new OS source also advances its independent
stable guest lock to `ff8c1669` through the adopted staging graph. The
node fixture does not build a guest template.

All four exact attributes evaluated using the same disposable initrd keys.
Both rollback attributes retain the earlier shared identity. Both systems
have byte-identical selected kernel, built-in ZFS and livepatch derivation
lists to `c3f967af`. Both closure graphs contain perf derivation
`783rfiavnax8s0dm1577dzrqldc8g5s4`. Its previously tested `out` and `debug`
outputs are available locally.

| Attribute | Derivation | Output |
| --- | --- | --- |
| node1 toplevel | `gd8lsb0hi70c795lhh43phsqhrvwf380` | `lf490i1kawa627q4g7w42fqm4j1zsywp` |
| node2 toplevel | `j2dprds35qfq5g2q8ddc11g802vprp4r` | `8766jxcp7vkk70nq9bl3sywj7d0v3s1y` |
| node1 and node2 autoRollback | `p44fvwg9bg0f3mrc1rvvj243fbpv8cxa` | `5pzrqssyskbbi66kv3zfc1f52pqwcif5` |

The successor's four-output dry preflight completed in 104 seconds. It
selected 335 derivations and 157 substitutions (368.1 MiB to fetch,
2.6 GiB unpacked), with the kernel dev output substituted. There is no
kernel, built-in ZFS, kpatch producer or perf build in the plan. The
`libz` alias warnings remain. Local resources at preflight were 256 GiB
free disk and about 76 GiB available memory. The system outputs are
for the disposable keys. The running-node ABI and deployed-key build
remain outside this verification.
[Final four identities](staging-daemon-check-evidence-1/candidate-e87dc431.fixture.four.json) ·
[Final lineage](staging-daemon-check-evidence-1/candidate-e87dc431.fixture.lineage.tsv) ·
[Final dry plan](staging-daemon-check-evidence-1/candidate-e87dc431.fixture.dry.stderr)

## Realization result

The monitored `nix build --no-link` on `e87dc431` exited 0 after 20m07s.
The two systems and both rollback selections resolve to the exact
derivation/output pairs in the table above. Nix returned six JSON rows
for the four public arguments. Each system appears once and the same
rollback derivation/output pair appears four times, giving three distinct
pairs. The build log records 334 builder starts and 157 substitutions,
with no kernel, built-in ZFS, kpatch producer or perf compile. The two
`libz` alias warnings from preflight also appear in the build log.

The run used disposable initrd keys in the private namespace, created no
Confctl generations, and did not deploy or activate either system. The
build verifies realization of the fixture outputs. Deployment-key outputs
and compatibility with the actual running kernels remain outside its scope.

The run used `--max-jobs 2 --cores 4`. The operator considered that cap too
conservative for this builder. Use the configured builder defaults for
future equivalent work.
[Realized output JSON](staging-daemon-check-evidence-1/candidate-e87dc431.fixture.realize.json) ·
[Exit status](staging-daemon-check-evidence-1/candidate-e87dc431.fixture.realize.exit) ·
[Build log](staging-daemon-check-evidence-1/candidate-e87dc431.fixture.realize.stderr) ·
[Saved arguments](staging-daemon-check-evidence-1/candidate-e87dc431.fixture.roots) ·
[Local preflight script](staging-daemon-check-evidence-1/fixture-preflight.sh) ·
[One-run realization script](staging-daemon-check-evidence-1/fixture-realize.sh) ·
[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)

## Both OS roles at CONFIG `217342a6`

Candidate `217342a677b49794d914f5a778028bf51292d790`, tree
`cc3042e9687bbeb6aac07ffeb396a7c2777120c2`, is based on canonical CONFIG
`7aaa0058287321a4115fa5651eedfd3e42349af0`. It selects the same
`e1ef62c3c9bdf27148125f480481d7f3654c042f` OS in `staging` and `os-staging`.
The roles keep their respective `nixpkgsStaging` and `nixpkgsStable` follows,
both at `66c57d83`. The adopted `os-staging` graph moves its independent
stable guest source from `66c57d83` to `ff8c1669`. The stable services
provider remains `a2c7a56f`; its OS follow already selected the same staging
OS in `e87dc431`. The base carries the separate aitherdev `devWorkspace`
change to `afbdcbe4`.
[Lock roles](staging-daemon-check-evidence-1/both-roles-217342a6.follow-delta.tsv) ·
[Source paths](staging-daemon-check-evidence-1/both-roles-217342a6.archive.json)

The effective Confctl inventory has the same 112 machine keys. The new
`os-staging` pin changes the selected OS input for 42 managed and 5 unmanaged
direct NixOS entries. The managed entries consist of 41 containers or
services and `cz.vpsfree/machines/build`, the only physical machine in the
group. No carried variant selects the changed role. Across the 47 changed
rows, only the OS revision changes in their machine input metadata. The
aitherdev row has only the separate inherited devWorkspace change.
[Inventory comparison](staging-daemon-check-evidence-1/both-roles-217342a6.inventory-delta.log) ·
[Affected machines](staging-daemon-check-evidence-1/both-roles-217342a6.affected-machines.tsv)

Public `confctl.build` projections passed for `int.utils`, Prague `proxy`,
`int.api1`, `int.vpsadmin-webui1`, `int.web` and the physical build host.
These cover the plain OS role, the vpsAdmin service provider, the separate
notification-template, WebUI and website roles, and the build host's direct
image-repository module import. Normal site evaluation of `int.web`
realized the two public website IFD prerequisites, configuration and website
assets only. The previous revision requested the same website derivation
and evaluates with it available. No host system build ran during these
checks. The sampled projections leave other managed hosts at inventory
coverage.
[Public projections with IFD disabled](staging-daemon-check-evidence-1/both-roles-217342a6.sample-results.tsv) ·
[Website evaluation result](staging-daemon-check-evidence-1/both-roles-217342a6.web-with-ifd.tsv) ·
[Website IFD log](staging-daemon-check-evidence-1/both-roles-217342a6.web-with-ifd.stderr) ·
[Build host projection](staging-daemon-check-evidence-1/both-roles-217342a6.builder.json)

### Staging-node build reuse

Both node toplevels and both rollback selections evaluate with the exact
retained disposable keys. The node plans and rollback derivation and output
are identical to `e87dc431`. The new system derivations are `xfsc9bpi…`
→ `92h90rwv…` for node1 and `0dz0hzay…` → `z8ffsxc2…` for node2. Full
derivation JSON and reference comparisons trace both toplevel changes through
`/etc` to the revision field in `confctl/configuration-info.json`, the sole
leaf change. The earlier kernel, ZFS, livepatch, perf and service products
therefore carry forward. The four-root dry plan selects five derivations,
the common provenance file and the two `/etc` and system outputs, with zero
substitutions. The two revised system outputs still await realization.
[Exact node identities](staging-daemon-check-evidence-1/both-roles-217342a6.nodes.json) ·
[Derivation equality proof](staging-daemon-check-evidence-1/both-roles-217342a6.node-equivalence.log) ·
[Node-only dry plan](staging-daemon-check-evidence-1/both-roles-217342a6.nodes.dry.stderr)

### Post-review build

The build host imports an OS-owned image-repository module and its candidate
closure includes a changed embedded vpsAdminOS system and squashfs. Add this
one host to the incremental node build to verify the newly affected
composition. Its dry plan selects 28 derivations and one substitution.
The combined plan has 32 derivations and one 246.0 KiB download (688.5 KiB
unpacked), with no kernel compile. It builds the embedded squashfs without
executing the image service or a VM. An earlier build-host verification
assembled a 406 MiB embedded squashfs. The new image size and build time
remain unmeasured.
[Builder dry plan](staging-daemon-check-evidence-1/both-roles-217342a6.builder.dry.stderr) ·
[Combined dry plan](staging-daemon-check-evidence-1/both-roles-217342a6.combined.dry.stderr) ·
[Earlier build-host realization](build-nginx-config.md#final-system-handoff)

Run once from the session's scratch checkout after the lead releases review.
Omit `--with-builder` for the node-only four-root build. Both modes use the
configured builder parallelism, validate the realized output identities and
leave the Confctl generation inventory untouched.

```sh
proof=/home/aither/workspace/ai/vpsfree.cz/work/2026-12-01-vpsadminos-nixpkgs-2611/staging-daemon-check-evidence-1
cd "$(cat "$proof/config-worktree.path")"
bash "$proof/both-roles-217342a6.realize.sh" --with-builder
```

The node build uses test keys. No production boot, inspection, live-switch
verification or deployment is part of this check.
[One-pass build script](staging-daemon-check-evidence-1/both-roles-217342a6.realize.sh)

## Main CI runner loss on staging `e1ef62c3`, 14 December

At 19:44:51–19:46:02 UTC, GitHub reported workflow `162100852`,
run `49331870393` attempt 1, exact staging SHA
`e1ef62c3c9bdf27148125f480481d7f3654c042f` with a failed test job.

| UTC | Recorded step |
| --- | --- |
| 16:38:07–16:55:08 | Runner3 build job `151802976800` passed. Its guest, image, activation and ZFS parity checks, toplevel build, cache copy, and profile creation succeeded. |
| 18:55:40–18:55:45 | Runner1 job `151835863849` started. Setup, checkout, and test-state preparation passed. |
| 18:55:45 | GitHub marked `Run tests` in progress. No step finish or exit code was recorded. |
| 19:42:46 | GitHub completed the job as failed. Its sole annotation says, “The self-hosted runner lost communication with the server.” Upload, result evaluation, summary, cleanup, and post-job steps remained pending. |

The failed job's log endpoint returned HTTP 404 `BlobNotFound`. The
attempt ZIP contains only the successful build job and its system log,
and the artifact API reported zero artifacts. This establishes loss of
runner communication during the test step. It leaves the trigger, exact
disconnect time, test-runner progress, and residual runner state unknown.
The elapsed job time was about 47 minutes, below this push's 350-minute test
step and 360-minute job limits. No individual test failure or zero-test
outcome can be assigned from the available evidence.
[Failed check and annotation](https://github.com/vpsfreecz/vpsadminos/actions/runs/49331870393/job/151835863849)

The successor adds the exporter alias correction and porting instructions.
Its CI workflow, test sources, and perf sources match `e1ef62c3`. The
exact site perf already passed its maps subtest, the exporter derivation
was identical before and after the alias correction, and both successor
staging node fixtures built with warnings fatal. Those checks cover
their own scope. The disconnect provides no candidate-source correction.
If the runner fault needs a cause or recurs, runner administration owns
checking its listener/worker and host or network diagnostics around this
interval, including any leftover state from the unfinished job.
[Package and two-node evidence](staging-libz-fix.md)

At 19:46:02 UTC, existing successor main CI `49343406268` attempt 1,
exact SHA `4150aa5a9d529d190cbd6780fd080666b4f35110`, was queued with
unassigned build job `151844590449`. The session has an existing runtime
observer. This is the ordinary push workflow with a build/cache phase
followed by the whole native `ci` suite, tag `ci`, automatic concurrency,
and prebuild. The native job had no result yet. Successor push paths
do not trigger livepatch qualification. The existing qualification
`49331870829` attempt 1 was separately queued on `e1ef62c3`; it cannot
supply native main-CI completion for either head.
[Successor main CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/49343406268) ·
[Existing qualification](https://github.com/vpsfreecz/vpsadminos/actions/runs/49331870829)

Bounded metadata, annotation, and the original attempt archive are in
`.gems/staging-ci-49331870393/`. No rerun or remote change was made.
Lead report delivery remained unconfirmed after same-ID retry
(`043a76a0-ae72-4d41-a89f-5c0ef3d86bc9`).

## Livepatch qualification reducer on staging `e1ef62c3`, 14 December

GitHub run `49331870829` attempt 1 (workflow `418457006`, staging push)
tested exact `e1ef62c3c9bdf27148125f480481d7f3654c042f`. At 20:09:30 UTC
the API reported 48 completed jobs, with 46 successes, one skip and one
cancellation. Discovery `151802978915`, capture `151868987824` and all
44 qualification rows succeeded. The affected-target ordinary CI job
was skipped because the affected plan contained zero rows. The push
changed the perf overlay and still selected the full qualification plan.

The earliest failure is scheduler acquisition for count reducer job
`151961103325`. Between its recorded 19:42:57 UTC start and 20:08:09
cancellation it acquired no runner, and its step list is empty. The
only failure annotation is “The job was not acquired by Runner of
type self-hosted even after multiple attempts”. The reducer's log
endpoint returned HTTP 404. The attempt archive includes completed
jobs and no reducer log. The run failed overall. The reducer never
reached checkout, verification, upload or cleanup. No patch/CPU row
failed, and the runner availability cause beyond GitHub's scheduler
annotation remains unknown.
[Run attempt](https://github.com/vpsfreecz/vpsadminos/actions/runs/49331870829/attempts/1) ·
[Reducer check](https://github.com/vpsfreecz/vpsadminos/actions/runs/49331870829/job/151961103325)

### Local receipt verification

GitHub listed 46 unexpired artifacts, one plan, one capture, and 44
distinct row receipts. I downloaded the plan ZIP and only the 44
`livepatch-result-*` ZIPs (12,531,541 bytes total for the rows). Each
archive's length and SHA-256 matched the API. Each row artifact was
bound to the exact run, attempt suffix, SHA, and matching successful
job. Extracting only the single `result.json` per archive preserved
the byte content read by the workflow reducer. The capture archive
was confirmed in the API and was left undownloaded.

The attempt-1 `tools/livepatch/verify.sh` and
`qualification-context.jq` were copied directly from the exact Git
commit. With local jq 1.8.2, the workflow's campaign-mode command
`bash verify.sh --plan plan.json --results-dir results --output consolidated.json`
exited 0. Each receipt satisfied the original row, schema and
validator checks, with `accepted=true` and `runnerStatus=0`.

| Set tip | AMD | Intel | Planned | Accepted |
| --- | ---: | ---: | ---: | ---: |
| 6.12.113.7 | 22 | 4 | 26 | 26 |
| 6.12.120.1 | 5 | 4 | 9 | 9 |
| 6.12.48.1 | 5 | 4 | 9 | 9 |
| Total | 32 | 12 | 44 | 44 |

Plan SHA-256 `2da0378fbcfe14aa4be5760e06b2c5cad1ee36eecfe90bf0ba116e137886183f`.
Local consolidated SHA-256 `736836f2447cf6a614c3f4096a2c813d20c9b7ea6c189d5f70498bae373b91d9`.
The original verifier SHA-256 is
`11b9324cb91390648d02cfd939c4b4a3242de89ac03470eaa6951c6339537e13`.
Exact row, artifact, and receipt hashes are in
`.gems/staging-ci-49331870829/receipt-identities.tsv`
(SHA-256 `aeea5f14d8d493227c9bcdffa9b0c1377c25621d49a608b116ef45f62c8a1c24`).
This closes the original receipt count locally. The official verdict
remains failed and there is no GitHub-uploaded consolidated result.
The local run did not revalidate the raw capture or execute Nix or VMs.

### Recovery and coverage

A reducer-only rerun cannot reuse the original receipts. At
`e1ef62c3`, `.github/workflows/livepatch.yml:888–896` selects
`livepatch-plan-<run>-<attempt>` and
`livepatch-result-*-<run>-<attempt>` using `github.run_attempt`.
A new attempt would select suffix `49331870829-2` and the successful
upstream jobs would not regenerate it. The attempt-2 API returned
404. Given complete attempt-1 receipt closure, a test or full pipeline
rerun would duplicate successful work. Runner administration owns any
further scheduler diagnosis. This outcome calls for no product change.

The campaign covers the three published tips above. It does not cover
the site's selected 6.12.121/1 kernel or establish either physical
node's running kernel or livepatch stack. The current OS `4150aa5a`
changes only the exporter dependency spelling and porting guide.
The livepatch source, test, workflow and target files are unchanged.
No separate qualification was found for that head and the successor
diff does not trigger one. This remains a receipt for `e1ef62c3/1`.
At 20:11:49 UTC the separately tracked successor main
`49343406268/1` was building on runner2 (job `151844590449`,
started 20:07:21 UTC), with the native suite pending its build. No
remote action, rebuild or deployment was taken.
[Successor main CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/49343406268)

## Successor main CI on staging `4150aa5a`, 14 December

At 22:54:38 UTC, GitHub reported failure for ordinary staging push CI
`49343406268/1`, exact `4150aa5a9d529d190cbd6780fd080666b4f35110`.
Runner2 built and cached the OS successfully (`151844590449`, 20:07:21–20:33:22
UTC). Its test job `151997754071` completed checkout and preparation, ran the
native suite from 20:37:39 to 22:49:42 UTC, then uploaded logs and completed
summary, cleanup and post-job steps. The suite ran all 107 tests (299 scripts).
It counted 106 tests successful and `incus/arch` as the sole failure. The
result-evaluation step and check annotation report one unexpected test failure
because that parent test was recorded as `unexpected_failure`.
[Build job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49343406268/job/151844590449) ·
[Test job and annotations](https://github.com/vpsfreecz/vpsadminos/actions/runs/49343406268/job/151997754071)

The first failure event was at 21:59:20 UTC. `incus/arch#latest` completed
successfully in 158.16 seconds, while the fixture's `expectFailure = true`
requires it to fail. The Arch guest installed Incus `7.7.0-1` and cowsql
`1.15.9-2`. Native logs show that `incus admin init --preseed` and the final
`incus exec i1 -- true` both returned zero. The exact Arch cowsql recipe
cherry-picks `eaffc820115b9baa272e884558c5f047dd2656cd` to fix the SQLite 3.55
WAL assertion that prompted this temporary expectation in `e1c18f68c`.
[Fixture](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/tests/suite/incus/arch.nix) ·
[Arch package recipe](https://gitlab.archlinux.org/archlinux/packaging/packages/cowsql/-/raw/1.15.9-2/PKGBUILD) ·
[cowsql fix](https://github.com/cowsql/cowsql/pull/50)

The runner completed normally. The `e1ef62c3` runner-loss diagnosis applies
only to its own attempt. The successor diff is the exporter alias correction
and porting guide, with the Incus fixture unchanged and the exporter derivation
equal in the focused comparison. The stale test expectation accounts for this
attempt's failure. The receipt proves the exact Arch package combination used
here. Later rolling mirror contents can change.
[Exporter identity and site builds](staging-libz-fix.md)

The source recovery is to remove this fixture's obsolete `expectFailure` and
temporary comment, preserving setup and assertions. The focused check is
`./test-runner.sh test --prebuild --jobs 1 -t ci -- 'incus/arch#latest'`
or the existing CI workflow with `test_suite=ci` and
`test_pattern=incus/arch#latest`. An unchanged full-job rerun would duplicate
106 passing tests and leave the stale expectation in place. The exact staging
head was still `4150aa5a` when read. No code change, build, dispatch or rerun was
performed for this diagnosis.

The exact attempt log ZIP and native test artifact `16818507735` are retained
under `.gems/staging-ci-49343406268/`. The native archive's 26,740,821 bytes and
SHA-256 `d0097bb283b75dadb98f440a38b712f29ffcb97f32e7bff3ba6af2dc1e14407a`
match the upload record and GitHub API. The attempt log ZIP SHA-256 is
`db4b9892ac327f91f80a43abcf744d746dd4662cb2fd41c7bea61b737728daff`.
The direct job-log request was refused by the CLI's escape-sequence filter.
The attempt archive contains the exact job steps, including the native test,
upload, evaluation and cleanup logs.
[Attempt](https://github.com/vpsfreecz/vpsadminos/actions/runs/49343406268/attempts/1) ·
[Native test artifact](https://github.com/vpsfreecz/vpsadminos/actions/runs/49343406268/artifacts/16818507735)

Direct lead delivery remained unconfirmed after same-ID retry
(`ba1746d1-1b26-49dc-9a9d-b38ab7b36c96`).

## Arch Incus test correction for independent review

- Repository `vpsfreecz/vpsadminos`. Session-registered worktree
  `worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-incus-arch-ci`,
  local branch `2026-12-14-incus-arch-ci`. Canonical SSH staging was
  `4150aa5a9d529d190cbd6780fd080666b4f35110` when selected. The session
  assignment, local branch history and canonical branch inventory showed no
  equivalent active correction. The historical Arch pacman branch addressed a
  separate package-installation issue.
- Complete range `4150aa5a9d529d190cbd6780fd080666b4f35110..57acfdef778e9319e5f3a69aa072107ad0d90f4c`.
  Final tree `9817fdf2c0d56b3b1e6da72fadd9c60ff68810af`. One commit,
  `tests/incus: expect Arch latest to pass`, deletes nine lines (the temporary
  comment and flag) in `tests/suite/incus/arch.nix`. Existing integrated
  history is retained. No migrations, dependency updates, superseded commits,
  product configuration or deployment. General and architecture lanes cover
  the localized test expectation. The incident rationale belongs here and in the
  commit rather than in product documentation.
- The registered checkout initially reported an unsigned Overcommit config.
  Normal `overcommit --sign` in the repository's `.#rspec` shell resolved it.
  The normal pre-commit Nixfmt and KernelEntryCorrectness hooks and all
  commit-message hooks passed. Git committed the intended change. The enclosing
  development shell later returned 127 from `/etc/bash_logout` on an unset
  variable. The clean committed head, hook log, and `git diff --check` confirm
  the commit, so it was not repeated. The installed root bundle was copied into
  this worktree from the preceding same-base OS task for setup.
- Uncached Nix evaluations of the registered Incus Arch test on base and head
  differ only in `latest.expectFailure`, from `true` to `false`. The parent
  expects success, the `ci` tag and `latest` script are present, and all projected
  VM resources and scheduling metadata match. The emitted Ruby scripts are
  byte-identical (SHA-256
  `be03084e98ddd3ca6f8abecc11fbdddfa3c9104e88ee584097ccfdfba653bc5a`).
  Ruby syntax passed, and `./test-runner.sh ls -t ci -- 'incus/arch#latest'`
  returned exactly `incus/arch#latest`. Test setup, assertions, the workflow,
  and runner reporting are unchanged. The listing realized one small
  source-only runner derivation. Nix reported an ignored SQLite cache-lock
  message during listing and both checks exited zero.
- After review, the minimum runtime check is one exact script using
  `./test-runner.sh test --prebuild --jobs 1 -t ci -- 'incus/arch#latest'`.
  It requires one VM, 4 vCPUs, 8 GiB RAM and 8 GiB shared-memory admission,
  KVM and outbound access to the rolling Arch package and Incus image repositories.
  The exact test JSON dry run listed 17 local derivations, including one revised
  userspace squashfs and the test JSON, and three cached paths totaling 246 KiB
  download / 719.5 KiB unpacked. It listed no kernel build. The prior 158.16s
  script proof is attributed to baseline CI `49343406268/1`, with Arch cowsql
  `1.15.9-2`. The corrected head has had no VM run or feature publication.
- The portal comparison was deferred because the session write lock was busy.
  The exact local range above is available to the reviewer. Raw proof and the
  hook log are under `.gems/incus-arch-ci/`. The final SSH check confirmed
  staging still pointed at the base and the feature ref was absent. Direct lead
  delivery remained unconfirmed after same-ID retry
  (`2a413ffe-030c-457b-9dcf-45ccc7d60f68`).

## Corrected-head local Incus VM timeout

The focused local run on `57acfdef778e9319e5f3a69aa072107ad0d90f4c`
executed one script from 2026-12-14 23:15:14 to 23:25:20 UTC and failed.
It realized the test configuration, booted the intended system
`/nix/store/l7cbyhg0f6m46dxjrpfb10bld6nx0idx-vpsadminos-system-vpsadminos-26.11.git.57acfde`
with kernel `/nix/store/byqc6hi9hq658fvdhxlgin4z42j8hb7s-linux-6.12.121/bzImage`,
and tested with `latest.expectFailure=false`. The same kernel path and VM
resources were recorded in hosted attempt `49343406268/1` on `4150aa5a`.

| UTC | First failure boundary |
| --- | --- |
| 23:22:01–23:22:45 | Pacman returned 0 and installed Incus `7.7.0-1` and cowsql `1.15.9-2`, the same versions as hosted CI. A device-manager post-install hook logged permission denied, and package setup and the following service checks completed. |
| 23:22:54–23:23:01 | `incus admin init --preseed` returned 0. `incus image list images: debian` then returned 0 at 23:23:06. |
| 23:23:06–23:23:11 | Started background `incus init images:debian/13 i1`. The first two status-file polls returned 1 while the status was absent, as in the passing hosted execution. |
| 23:23:22–23:23:47 | The third `osctl ct exec ... test -f /tmp/incus-init.status && cat /tmp/incus-init.status` lasted 24.92 seconds. The command returned `error: SIGTERM` and the tagged VM shell reply was 124. OSVM raised `OsVm::TimeoutError`. The fixture's overall 900-second init wait never elapsed. |
| 23:23:47–23:25:20 | Test cleanup removed the outer test container. Failure diagnostics were taken after that removal. QEMU exited 0 at 23:25:19, and the runner reported `unexpected_failure`. Its recorded QEMU PID and test lock holder were absent when checked. |

The failure is at the guest command/status poll. The old SQLite WAL failure
was at Incus startup and preseed, both of which succeeded here. No Pacman or
image-metadata failure was observed. The background init's status and log were
never captured before cleanup, so the actual image fetch result and the cause
of the blocked or slow `osctl ct exec` remain unknown. The successful hosted
test's corresponding third poll returned a completed init with status 0.
The local VM took 4m22s from QEMU launch to its first shell action versus
21s in hosted CI, with slow local pool probes before Incus was installed.
That supports a runner or guest timing problem as a possibility. It does not
identify host contention, an Incus mirror fault, or a product attach failure.

There was no leftover process or lock requiring recovery. The smallest next
check, after lead coordination, is one run at the unchanged head on a runner
with normal VM performance, using a fresh dedicated `--state-dir`, the exact
`incus/arch#latest` selector, and unchanged deadlines and assertions. A
recurrence calls for capturing the background init state and guest command
latency before cleanup. There is no source change justified by this attempt.
No retry, build, publication, or default update was performed during diagnosis.

Copied the completed per-test logs, outer log, built config and prebuild log to
`.gems/incus-arch-ci/local-attempt-57acfdef-20261214T231514Z/` before further
work. The original state remains under `/tmp/os-test-runner/`. The preserved
`SHA256SUMS` manifest verified and has digest
`f8e94e777b7a372fb5fb7ac5653282e2e0763b0a412c0be015a6fca7aa12fde5`.
[Hosted comparison artifact](https://github.com/vpsfreecz/vpsadminos/actions/runs/49343406268/artifacts/16818507735)

## Arch Incus feature publication

The lead accepted the review and timeout diagnosis and released feature-only
publication. The final clean local tree was
`9817fdf2c0d56b3b1e6da72fadd9c60ff68810af`. Fresh canonical SSH confirmed
`staging` at `4150aa5a9d529d190cbd6780fd080666b4f35110`, one commit behind the
feature, and the feature ref absent. The ambient push first stopped at the
Overcommit unsigned-config guard, with no remote ref change. In the declared
`.#rspec` shell, normal `overcommit --sign` and a repeated fresh guard preceded
the successful non-force SSH feature creation.

At 2026-12-14 23:30:07 UTC, SSH verified
`refs/heads/2026-12-14-incus-arch-ci` at
`57acfdef778e9319e5f3a69aa072107ad0d90f4c` and `staging` still at the base.
The push and ref receipts are under `.gems/incus-arch-ci/publish*`.
The local timeout and preserved evidence remain applicable to the published
head. No additional VM, dispatch, cancellation, deployment, CONFIG pin or
default-branch change accompanied publication. The lead owns CI selection and
observation.
[Published exact head](https://github.com/vpsfreecz/vpsadminos/tree/57acfdef778e9319e5f3a69aa072107ad0d90f4c)

Direct publication report delivery remained unconfirmed after same-ID retry
(`c5b9c9b2-b2a2-4119-afa0-c91c85e70592`).

## Arch Incus feature refresh for staging integration

Canonical SSH staging advanced by one commit from
`4150aa5a9d529d190cbd6780fd080666b4f35110` to
`2d722392fea9bb164ca444303ab6a93c73b1639e`. Its sole change is deleting the
retired `os/packages/linux/catalog/6.12.117.nix` entry. The feature was
rebased in `vpsadminos-incus-arch-ci`, preserving the old tested head at
`refs/heads/backup/incus-arch-ci-57acfdef`.

| Range | Base | Head | Head tree |
| --- | --- | --- | --- |
| Reviewed and tested | `4150aa5a9d529d190cbd6780fd080666b4f35110` | `57acfdef778e9319e5f3a69aa072107ad0d90f4c` | `9817fdf2c0d56b3b1e6da72fadd9c60ff68810af` |
| Rebased | `2d722392fea9bb164ca444303ab6a93c73b1639e` | `fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea` | `8702624fbc348d976d475c003a2d09cc69ba32c5` |

`git range-diff` reports an equal commit and both stable patch IDs are
`d0ae86eeb8b41ac925c3e8970a4aa1a910608d7a`. The rebased range retains one
commit, `tests/incus: expect Arch latest to pass`, deleting nine lines from
`tests/suite/incus/arch.nix`. Its final fixture blob matches the old head.
The only old-head-to-new-head tree change is the staging catalog deletion.
No migrations, dependency updates or obsolete feature history.

Rebased with normal Overcommit trust in the repository's `.#rspec` shell.
Nixfmt, the indexed kernel-entry check against the new base, commit-message
hooks, Ruby syntax and `git diff --check` all passed. The shell's logout error
occurred after the rebase and checks completed, and Git showed the clean final
head. The native runner's `ls -t ci -- 'incus/arch#latest'` returned exactly
that case. The rendered script still has `expectFailure=false` and its Ruby
bytes are unchanged, SHA-256
`be03084e98ddd3ca6f8abecc11fbdddfa3c9104e88ee584097ccfdfba653bc5a`.

The old native evaluation reproduces the saved test JSON with the source
metadata dirty bit set, and its system and squashfs match the hosted run's
VM log. The matching new evaluation preserves every JSON field
except the revision-bound system toplevel and squashfs. The kernel is still
`/nix/store/byqc6hi9hq658fvdhxlgin4z42j8hb7s-linux-6.12.121/bzImage`.
The initrd, QEMU, virtiofsd, resources, disks, networking and assertions
also match. The clean-metadata projections have the same invariants. Both
runtime-matched test derivation graphs contain 4,619 entries, with
14 replacements involving OS revision metadata, dependent system wrappers,
toplevel, closure info, squashfs and test JSON. The new products were evaluated
without realizing the new VM closure.

Focused CI `49420008450/1` passed build/cache and the single
`incus/arch#latest` script in 105.23 seconds, parent in 126.06 seconds, on old
head `57acfdef`. Its original local timeout remains recorded separately.
The lead accepted reuse for this patch-equivalent refresh. No focused or
full suite was repeated for the rebased head.
[Focused run](https://github.com/vpsfreecz/vpsadminos/actions/runs/49420008450/attempts/1) ·
[Native job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49420008450/job/152127688459)

At 2026-12-15 09:17:10 UTC, canonical SSH confirmed
`refs/heads/2026-12-14-incus-arch-ci` at
`fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea` after the feature-only push with
an exact `57acfdef` lease. Staging remained at `2d722392`. The portal capture
reported a busy session write lock, so the lead will capture the new range.
The old range, local comparisons, hosted artifact, projection and ref proof
are retained under `.gems/incus-arch-ci/rebase-2d722392/`. Default integration
remains with the lead.
[Published successor](https://github.com/vpsfreecz/vpsadminos/tree/fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea)

Direct lead delivery remained unconfirmed after same-ID retry
(`6ef1447f-3f12-48df-a516-028740329cea`).
