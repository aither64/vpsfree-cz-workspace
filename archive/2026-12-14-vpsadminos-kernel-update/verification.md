# Package V verification brief

Preparation based on vpsAdminOS `4150aa5a9d529d190cbd6780fd080666b4f35110`.
Run after independent final review and the lead's release. Bind all receipts to
the reviewed OS commit/tree and the Linux commit, archive URL and byte hash
accepted from Package K. Record `git rev-parse HEAD:flake.lock` and the locked
input graph from `nix flake metadata --json --no-write-lock-file .`. Recheck
this brief against the final diff and add any runtime coverage selected by K.
[Design and acceptance boundary](design.md#product-verification-and-integration-boundary)

## Staging lock refresh verification

The refreshed V contract binds OS `076f9fd81b54a5b5c9106c84ac09d8ee8f36d4ae`,
tree `aeb985873e0716aaa88c303ac9ec21861ae46166` and docs parent
`8e8664f84a225901fed2570720fa068d9670b4ee` to staging
`a3ddc6dd5cbebc868c5b5947a42d3067076c3a8c` and Linux
`94fd94e70368d92109f5191be0ca9c37cbf208fd`. The lock blob is
`9a03eddb31b00f5f88cd9869513d4bf24e8c6276` on both staging and O.
The normal flake resolves system Nixpkgs
`58ac2f0e900fb9d4929b18f4e4c5864aeabeb978` with NAR hash
`sha256-cYyke1a3amlesLdu33moyhg7741pkxk5mSHfta6kYyo=` at
`pq1cfy9q5cwsa1k02jmvab13cqsv8pr1-source`. This matches O's evaluated
role receipt SHA-256 `1b13601ae8a7c4922d5a4945e6c6f755884c5c5cbfb7b209f6683f1396d56d95`.
Both canonical modes, ordinary toplevel, runner and four fixtures evaluated
from the immutable Git object with builders and IFD disabled.
[Refreshed design](design.md#staging-lock-refresh-before-publication)
[Exact O role receipt](artifacts/package-o-lock-refresh/final-evaluation.json)
[Final V evaluation](artifacts/package-v-076f9fd8/final-evaluation.json)

| Output | Deriver prefix | Output prefix |
| --- | --- | --- |
| Builtin r1 | `gq6jgqbr` | `hmz10hr4` |
| External r1 | `9d17qqph` | `z0sx8r4g` |
| Ordinary | `a3c9kmv0` | `ii6q8yif` |
| Test runner | `m16yc8wq` | `1kqjr58h` |

Kernel, dev and config derivations and outputs match `3ed15b67` in both
modes, including the plain prerequisite. Both module trees, initrds,
ZFS providers, ZFS userspace, compiler and binutils match. The flat K
archive hash matches. Effective patch paths rebind with byte-identical
content. I compared the prior seed and ZFS patch bytes through the
immutable Git object after its evaluated source snapshot was collected.
The 17 existing kernel-role roots have the same 155-path local closure
with matching NAR hashes, sizes and references. All 17 root NARs were
rehash-verified against that metadata. This supports reuse of the
ordinary-signed builtin and local-external ABI and STACKLEAK inputs after
the new signed outputs match the tested tuples or the exact approved
normalization pairs. The refreshed OS roots have distinct identities.
[Mode and patch comparison](artifacts/package-v-076f9fd8/previous-comparison.json)
[Realized kernel-role comparison](artifacts/package-v-076f9fd8/realized-role-comparison.json)
[Root NAR hashes](artifacts/package-v-076f9fd8/role-root-byte-hashes.tsv)

All four fixtures retain their script hashes and resources. All seven
machine definitions retain their kernel and initrd paths, including the
independently pinned 6.18.49 guest. Every system and squashfs changes, and
the runner evaluates to a new path that is currently unavailable locally.
Product verification needs fresh guest boot and userspace evidence.
The prepared collector checks the exact clean OS and system Nixpkgs
revision along with the source, release, config and direct-boot paths.
Recheck discovery and the selected script on the new runner once
available. Use both ZFS boot/data modes, autoload, stable native and
compat affinity, seven original NFSv3 examples or the full CI parent,
and the connected waiter control. The prior 107-test run remains evidence
for `3ed15b67`. [Refreshed guest payload map](artifacts/package-v-076f9fd8/guest-payloads.tsv)

Local discovery uses `a3ddc6dd5..076f9fd8`, the merge-base comparison
expected for a zero-before first push with the fetched default unchanged.
The eight changed paths include both private-file deletions. The normal
plans match fresh staging apart from `sourceRevision`, and all nine
retained producer and target identities match. The workflow view selects
three retained sets and 44 rows, and its affected view has zero sets and
rows. Verify the actual range and both plans after publication.
[Producer comparison](artifacts/package-v-076f9fd8/livepatch-comparison.json)
[Workflow plan](artifacts/package-v-076f9fd8/workflow-plan.json)
[Affected plan](artifacts/package-v-076f9fd8/affected-plan.json)

Exact discovery `49678395522/1`, job `153020813924`, passed on
`076f9fd8`. Artifact `16947807382` matched the advertised SHA-256
`ba69a8857b308c112bfa82ddd7431658e88584a73a618dbbe4feaccc5f43036c`.
The job logged a zero-before push with default `staging`. Its merge base
was `a3ddc6dd5`, and its eight NUL-delimited changed paths matched both
the sealed bytes and an independent Git diff. The full and workflow
matrices match the three retained sets and 44 rows, with zero affected
sets or rows. All nine artifact members map to the same evaluated producer
and target identities at the candidate and the staging base. This records
discovery and the affected scope. [Discovery receipt](artifacts/package-v-076f9fd8/livepatch-ci-49678395522-1/receipt.sha256)

After staging integration, runtime observer
`e4d7eaf7-2b98-4c7c-b358-580d4e625a71` reported terminal success for the
exact livepatch qualification workflow at
`076f9fd81b54a5b5c9106c84ac09d8ee8f36d4ae`.
[Livepatch qualification run 49678395522, attempt 1](https://github.com/vpsfreecz/vpsadminos/actions/runs/49678395522/attempts/1)

Runtime observer `b995b249-5ccc-4080-8b1e-338a757012f3` also reported
terminal success for the ordinary vpsAdminOS CI workflow at that exact
commit, including the full guest suite.
[Ordinary CI run 49678395609, attempt 1](https://github.com/vpsfreecz/vpsadminos/actions/runs/49678395609/attempts/1)

Signed publication for `076f9fd8` is verified at matrix `49678395626/1`.
Builtin job `153021026075` published `hmz10hr4…` with 736 signed paths.
External job `153021026082` published `z0sx8r4g…` with 732 signed paths.
All 721 shared paths have equal signed NAR hashes, sizes and references,
for 747 distinct paths. The original external comparison exited 1 on
the sole unresolved `pzarxj77…-initrd` tuple. The lead accepted that
exact pair after all 69 changed modules matched as unsigned ELF and
both sets of signatures verified against the accepted kernel certificates.
The final offline receipt applies that pair and the two earlier exact
kernel/dev pairs. Both reference graphs, literal role links and clean
OS, Linux and Nixpkgs identities agree with the realized local pair.

The 152 builtin and 130 external role paths cover the 155-path prior
ABI evidence union. The carried checks include generated and shipped
config, module release/provider/vermagic, 327 ZFS/kernel, 98 ZFS/SPL
and 188 SPL/kernel import CRCs with zero mismatches or unknowns, and
three direct STACKLEAK call-site witnesses per mode. Fresh guest boot
and userspace evidence is tracked separately.
[Joint signed receipt](artifacts/package-v-076f9fd8/signed-pair-acceptance-1/receipt.sha256)

The prepared commands are for release after independent review. Require
the exact new jobs, logged output and profile steps, and recursive
signatures. Any changed signed NAR tuple or reference graph needs exact
reconciliation before carrying runtime or ABI evidence. The first
evaluation attempts and their successful retries are recorded separately.
The input manifest SHA-256 is
`fdcc72f44ae0b312b998280a96716bde92a1cf6d0d03ffed89b12e12ff4da0c3`.
The evidence manifest SHA-256 is
`e235fef1849544135771bd33a74b0201a8c5c318c6326ad5d10aa97becdf2ca6`.
[Command contract](artifacts/package-v-076f9fd8/command-contract.json)
[Evaluation notes](artifacts/package-v-076f9fd8/evaluation-notes.txt)

## Linux ownership correction verification preparation

Comparison and recovery baseline is accepted OS `038600925b8137e9d94cc870d6f173da6deabc05`
and Linux `94dbb72c4b3a0c0dff5062e710206b688087d0ad`. Keep its
`package-v-03860092/` receipts, scratch and roots intact. New source is
Linux `94fd94e70368d92109f5191be0ca9c37cbf208fd`, tree
`fa2dab181a30c149c8f7a5961edaa55241e54a23`. Reuse K's effective-source
correspondence and the existing plugin/toolchain probe for their covered
inputs. Retain the earlier NLM diagnosis and results at their original
heads. The exact K archive/hash and final committed O head/tree are still
needed before sealing outputs. [Product design](design.md#v--product-proof-and-delivery-sequence-contract-ready)

The [preparation inputs](artifacts/package-v-ownership-prep/preparation.sha256)
are in `artifacts/package-v-ownership-prep/`, with manifest SHA-256
`2412a7e3fa3d428125626ba982cff46e8c0b150dc07e628c1a4f02356cdf14a2`.
They deliberately lack a launch receipt. After O handoff and release,
create `artifacts/package-v-<final OS short SHA>/` and a matching new root
prefix under `gcroots/`. Bind the accepted inputs to the exact clean OS
head, tree, lock, unchanged NFS source blob, K source/archive flat SHA-256
and actual fetched source path. Evaluate both modes, plain/config/dev,
runner and four fixtures in bounded splits with IFD, local build slots
and remote builders disabled. Keep exact argv, exits, evaluation JSON
and checksums. The prepared `evaluate.nix` exposes catalog, effective
kernel and both configuration patch lists. Require empty catalog patches,
only the reviewed bridge and seed effective inputs, the unchanged v2
recipe sources, root nixpkgs `ff8c1669…`, GCC 16.2.0, Binutils 2.46 and
the existing ZFS source/user/provider pairing. Bind the reverse and
retired-reference negatives to O's reviewed quick receipt.

Use the prepared `evaluate-livepatch.nix` for the final `.48`, `.113`
and `.120` producer drv/output and target identity comparison against
fresh staging. The previous comparison anchor is
`package-v-03860092/livepatch.raw.json`. Feed the canonical plan into
`tools/livepatch/discover.sh --input` with real NUL changed paths for
both staging and dated-topic ranges. Include private patch and owner
deletions with `git diff --no-renames --name-only -z`. Require 44 workflow
rows, zero specifically affected sets and no `.122` batch or new legacy
or enabled eBPF target. Reconcile the actual push `range.json`, discovery
artifact and producer names against those exact evaluations. Previous
retained campaign diagnostics remain on their own targeted inputs.

Prefer the two current-head signed r1 mode jobs. Compare checkout,
run/attempt, `BUILD_OUT`, deriver, signed references and added profile
against evaluated output for each. Check the exact archive and recipe
links and absence of the old source archive or private GCC patch in both
signed graphs and retained inputs. From the bound attempt cwd the
substitution-first command is `bash root-signed.sh` after a separate
release. It verifies the remote signatures and local path/hash/reference
equality, then roots the exact two systems and runs the existing ABI and
targeted Stackleak proof. A documented cache backlog can justify the
usual monitored two-attr local pair with separate out-links. In that case
compare signed metadata against the preserved local snapshot and resolve
each changed NAR in verified off-store scratch before carrying runtime
evidence. The previous signing, boot, initrd and ZFS analysis is a method
and ABI comparator. Reuse its payload conclusions only for identical NAR
pairs. The source date, hashes, modules and signed outputs are rebound
even with effective source equality.

On the realized pair compare generated and dev configs for both final
kernels and the common plain prerequisite. Compare with the prior modes,
explaining every change including harmless separator or source-epoch
effects. Require the nine hardening settings, direct calls from
`initcall_blacklisted`, `calibrate_delay` and `x86_pmu_commit_txn`, correct
builtin/external ZFS roles, release, vermagic, `Module.symvers` and zero
unknown or mismatched external ZFS/SPL import CRCs. The old counts are
comparators and require fresh actual imports and exports. Keep exact
boot module sets and signing identities paired.

After publication and separate runtime release use a fresh detached SSH
checkout. From the bound attempt cwd the focused argv is
`bash run-focused.sh "$scratch" all` for all coverage gaps. Use `nfs-v3`
only for the seven original cases, `control` for the separate connected
handoff, `nfs` for both NFS phases, or `other` followed by just the missing
selectors below. An exact full NFS CI pass can cover the cancellation
cases. Keep the connected waiter proof, including the 75-second handoff,
peer exclusion and final reacquisition. No full native replay is planned.

- `zfs/boot-modes` for both mode guests and ZFS data through snapshot,
  clone, rollback and send/receive.
- `kernel/module-autoload` for disabled and enabled guests.
- `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2` for stable amd64/386
  affinity and separate pinned unstable guest identity.

The copied NFS overlay uses the real `TestConfig#[]` form and its validated
seven-case bench. Use the new rendered script hash after re-evaluation
because the original test interpolates K's source revision. The
`booted-source.rb` preload records `uname -r`, the `/run/booted-system`
target and its `security-evidence.json` from each actual guest. The
collector requires that receipt, the expected source/config and exact
kernel/initrd/system/squashfs direct launch with one clean exit per guest.
The connected receipt must agree with the in-guest capture. The prepared
files passed Bash, Ruby and Nix syntax checks and the pinned runner
loaded the preload for `--help`. In-guest capture, final paths, signatures
and results await the bound release. No CI, builds, copies or VMs ran.

### Sealed ownership-correction inputs for `08a12455`

Bound the clean committed OS `08a124559f26e27a22cf866db7f16e82f297bb9e`,
tree `4edcd1d19dfac44dc01e52ace096fc35e6eda5b3`, with docs parent
`da2d8055fd8520575a2e9d7a2ce19948cd24b33c`, to K
`94fd94e70368d92109f5191be0ca9c37cbf208fd`. Both product modes select the
rooted archive `2yd4yr11jl591lhqphp8hjhnszqx5qxh-94fd94e70368d92109f5191be0ca9c37cbf208fd.tar.gz`
with flat SHA-256 `sha256-u1n5xcc6x5IHmK2mqRtAPSVRdgVVSeX9NSUJExBm+r0=`.
The lock and NFS common source blobs match `038600925`. O's role and
lock evidence SHA-256 is
`a517b0d2b3e9ec942185541abe4a17de12d122ce4d280fd9dff648a3e2488d26`.
It covers the unchanged nonblank config requests, sole r1 and aliases,
ordinary target, overrides, and empty private patch list. The
[product evaluation](artifacts/package-v-08a12455/final-evaluation.json)
agrees on all exact roles and bridge/seed order. Bounded offline metadata
evaluations passed with builders and IFD disabled.

| Mode | Toplevel derivation | Toplevel output |
| --- | --- | --- |
| Builtin | `/nix/store/iq0dznjk2wv54956hpgxifj2rh4wh2l7-vpsadminos-system-vpsadminos-26.11.git.08a1245.drv` | `/nix/store/vfzb92mffqqph634q478p83hbk0m3cxl-vpsadminos-system-vpsadminos-26.11.git.08a1245` |
| External | `/nix/store/g3jpgwqhkh1aw92qrgs4xa36774ljgr5-vpsadminos-system-vpsadminos-26.11.git.08a1245.drv` | `/nix/store/h72ird5v7fmdqhilcgkfx96wyq1hgzxi-vpsadminos-system-vpsadminos-26.11.git.08a1245` |

The [guest payload map](artifacts/package-v-08a12455/guest-payloads.tsv)
binds all seven machines. Stable guests use the new mode-specific kernel,
initrd, system and squashfs. `cgv2` retains its independent 6.18.49 image
and initrd with new OS-bearing system and squashfs. Autoload and ZFS
rendered scripts are identical to the comparison. The NFS and CPU scripts
change only the stable source assertion. The NFS fixture now evaluates to
`dzvak1mhs3v5jqlpn861j7iw1pfr04bn-os-test-osctl-nfs-cancellation.json.drv`.
On the newly evaluated JSON, the real pinned runner bench preserved 66
original and seven selected registrations, hook placement and defined order.
The original and selected script hashes are `1ad5f1fc…` and `645544cf…`.
No machines were constructed and no hooks or examples ran.

Local discovery uses `038600925..08a12455` for both staging and the dated
topic. The changed path hash is
`0c28a33d69d1254974eb92874aae45de5d9580e318d2961d3f989feebda6eafa`,
including both private-file deletions. The canonical plan matches the
baseline apart from `sourceRevision`. All nine producer drv/output pairs
and target identities match. The workflow selects three sets and 44 rows.
The affected view has zero sets and rows. Confirm the actual push artifact
after publication. There is no `6.12.122` livepatch set.

Use the commands from cwd `artifacts/package-v-08a12455/` under the session
only after their separate release. Verify `inputs.sha256` and
`verification-receipts.sha256` with `sha256sum --check`. The manifest
SHA-256 values are `4da53332a2800823a4aa814196d3d8207dd731e018e99236a573f9b90dd20344`
and `0ebc337cf70dff90963a51b10fb02670b1e4aeea0bdf908dbd0c53a80ecba867`.

| Operation | Exact command and output |
| --- | --- |
| Signed first | `bash root-signed.sh` after both exact CI job and profile receipts. Records `signed-cache/`, `abi/`, `stackleak/`, and roots under `gcroots/package-v-08a12455/`. |
| Local fallback if warranted | `bash build-local-pair.sh "$scratch"` from the exact published detached checkout after checking active runners, signed availability and local builders. Uses at most two 12-core slots. Records `local-build-1/` and separate `gcroots/package-v-08a12455-local1/toplevel{,-1}` roots. |
| Local proof or signed reconciliation | `bash collect-fallback-proof.sh local` after joined successful local pair. `bash collect-fallback-proof.sh signed` after exact signed publication. Outputs `local-abi-1/` and `signed-vs-local-1/`. |
| Missing exact guest coverage | `bash run-focused.sh "$scratch" all` or the already documented `nfs-v3`, `control`, `nfs`, or exact `other` selections. Captures actual guest source and validates the bound NFS script or case proof. |

After the reviewed feature is published and scratch preparation released,
verify the exact SSH tip, then create a fresh absolute scratch with
`git clone --revision=08a124559f26e27a22cf866db7f16e82f297bb9e --depth=1 --no-tags git@github.com:vpsfreecz/vpsadminos.git "$scratch/os"`.
The previous proof remains in its original paths. New OS publication,
actual CI selection, signed builds, ABI and guests await independent
review and release. No product outputs were realized, copied or run.

### Final `3ed15b67` rebind and post-push readiness

Final OS `3ed15b672bd273de48bbf290c18cb7a09f334af7`, tree
`444098f9ee088ade1be4d477ddbd8a4e6f1d9c1a`, docs parent
`8e348bccb4434db18d7b4f0dd063c754d0f63e59`. Compared with `08a12455`,
the tree delta is `AGENTS.md` only and the O commit has the same stable
patch ID. K, the archive, lock and NFS source blob are unchanged.
The earlier O role receipt remains on `08a12455`. Bounded final metadata
comparison confirmed equal kernel/dev/config/initrd/module and ZFS
package tuples. The seed and paired ZFS patch references retain the same
files under a new Git source snapshot. Final toplevels are:

| Mode | Deriver | Toplevel |
| --- | --- | --- |
| Builtin | `/nix/store/1m2w7qkyjjsbsfqfylf9cwrn0z3rk7kj-vpsadminos-system-vpsadminos-26.11.git.3ed15b6.drv` | `/nix/store/d952b87zhkxria2343y5kxra3wwb409j-vpsadminos-system-vpsadminos-26.11.git.3ed15b6` |
| External | `/nix/store/vybg5jzln22gbbrv6ch13a4xvq5f67s1-vpsadminos-system-vpsadminos-26.11.git.3ed15b6.drv` | `/nix/store/zdvl5qw1z6880qnlphw9hip20jbv2ka0-vpsadminos-system-vpsadminos-26.11.git.3ed15b6` |

The combined revision query reached its 55 s bound. The split ordinary
and runner evaluations passed. Ordinary output is `zqv6l4z…-vpsadminos-system-vpsadminos-26.11.git.3ed15b6`.
All four rendered scripts and all seven guest kernel/initrd paths equal
`08a12455`. The [guest map](artifacts/package-v-3ed15b67/guest-payloads.tsv)
records new system and squashfs stamps for those same guests. The unchanged
runner and rendered hashes allow reuse of the `08a12455` real-runner
seven-case bench. New guest executions and in-guest boot receipts remain due.

The exact local `038600925..3ed15b67` staging/topic range includes
`AGENTS.md` and the private-file deletions. The NUL changed-path hash is
`809a8dbdf6cab0d1cb6e1968d405c1201676a9a0cba015097a672f535157bd34`.
Both discovery views and all nine retained producer/target identities
match the comparison apart from the source revision. The normal workflow
selects three retained sets and 44 rows, with zero specifically affected
sets or rows. Livepatch run `49586315700/1` discovery `152691144987` was
queued at the readiness read. Compare its actual range and artifact on
availability. Earlier plan receipts remain attributed to their own push.

The lead verified publication and unchanged staging. The released SSH
checkout is `/tmp/vp3ed.ZtYCna/os`, detached and clean with one shallow
commit, the exact tree, lock and NFS blob, absent private patch and absent
VM state. The [17:15:21 CET snapshot](artifacts/package-v-3ed15b67/post-push-49586315484-1/checksums.sha256)
found matrix `49586315484/1` detection `152691141848` successful and
exact builtin `152691478911` and external `152691479097` queued and
unassigned. Ordinary Build OS `152691162873` in `49586315929/1` was also
queued. Both exact toplevels and kernel/dev/ZFS outputs missed local and
public cache. The exact K archive is valid locally and its public cache
query returned 404. No matching local build or process was observed.
The host had 64 CPUs, 71 GiB RAM available, 41 GiB free in `/dev/shm`,
202 GiB store/scratch free and an available KVM device and pinned runner.
The push was under two minutes old. Prefer the already-triggered signed
jobs and hold fallback until runner delay or transport failure becomes material.

Use cwd `artifacts/package-v-3ed15b67/` under the session. The sealed
`inputs.sha256` and `verification-receipts.sha256` have SHA-256 values
`5764e760086b0c0ed4974a8c2b8aa6e422caff119d3adc4eea9b1677f49e164b` and
`9b34a244cb5936f7215d2c50c7c0e501d653d0dcc13b9850b04466e27dcf22fe`.
After the separate lead release, the signed-first command is
`bash root-signed.sh`, followed by `bash run-focused.sh /tmp/vp3ed.ZtYCna all`
or the exact outstanding selections. A later authorized local fallback
uses `bash build-local-pair.sh /tmp/vp3ed.ZtYCna` only with fresh evidence
of advantage and no equivalent active work. No build, copy, guest or
observer ran in this readiness step.

#### Published livepatch discovery for `3ed15b67`

Discovery job `152691144987` in `49586315700` attempt 1 passed and its
checkout log reports `3ed15b672bd273de48bbf290c18cb7a09f334af7`. The push
range starts at `038600925b8137e9d94cc870d6f173da6deabc05`.
The changed-path list matches the sealed `809a8dbd…` NUL file byte for
byte, including `AGENTS.md` and the two private-file deletions. Artifact
`16906327589`, `livepatch-plan-49586315700-1`, matches GitHub's SHA-256
`20f0b654af675bb5c0f0bd62ebf26fe5fbbdff75a2fe6784dcb3dc4bdcdfd896`.
[Discovery job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49586315700/job/152691144987)

The actual canonical, workflow and affected plans and all four matrices
match the sealed local comparison. The workflow retains `.48`, `.113`
and `.120` with 44 rows, zero specifically affected sets or rows and no
`.122` batch. All nine planned producer names map to the exact evaluated
derivations, outputs and target identities shared by `08a12455` and staging.
There is no new affected qualification gap. Retained campaign execution
stays with the runtime observer. The signed-first dependency remains
the two exact mode rows.
[Comparison receipt](artifacts/package-v-3ed15b67/livepatch-ci-49586315700-1/comparison.json)

The archive, metadata and exact job log are preserved under
`artifacts/package-v-3ed15b67/livepatch-ci-49586315700-1/`. The receipt
manifest SHA-256 is `77e775d081bfa175328ad52f94f036e36ad33b81aebe82078317ab3085b99364`.

#### 18:11 CET fallback decision for `3ed15b67`

One exact snapshot at 18:11:21 CET found both matrix rows in
`49586315484/1` still unassigned, builtin `152691478911` and external
`152691479097`. Ordinary `49586315929/1` job `152691162873` was in
`Build toplevel closure` since 17:40:28 CET. The three exact toplevels
and both stable kernel/dev/ZFS outputs missed local and public cache.
The exact K archive is locally valid and has a public cache miss. The
pinned auxiliary 6.18.49 image is already in public cache. No equivalent
build lock, scratch work or compiler was observed. The matching Nix
client was the checkpoint dry run, and the short-lived `nix-store`
reader had exited by confirmation. Capacity was 64 CPUs, 75 GiB RAM
available, 48 GiB shared memory and 210 GiB store/scratch free, with
KVM and the pinned runner available.

The two-mode dry run reached its 52 s evaluation bound. The direct
derivation fallback stopped before planning because the sealed external
`.drv` was no longer locally valid. The single external target dry run
then succeeded from the exact clean scratch with builders and IFD
disabled. It planned 29 derivations, including the external kernel,
ZFS provider and exact toplevel, and listed no fetches. The
[checkpoint manifest](artifacts/package-v-3ed15b67/fallback-checkpoint-1/checksums.sha256)
SHA-256 is `d5b39a0e70529a73a3f20d872ca0c975a2fe27c93ac9d3b1320ea36e7c00303a`.

Keep signed CI first at this checkpoint. The comparable local pair
took 142 min, with external registered after 74 min. The comparable
external matrix job took 65 min once assigned. A local external leg
would therefore need roughly another nine minutes of runner delay
to win its own race at this read. Ordinary closure build took about
68 min in the comparison. With 31 min already elapsed, ordinary may
publish shared builtin inputs well before a cold local external build.
Its distinct `ci-toplevel` cannot satisfy the sealed guest launcher's
exact builtin matrix toplevel check. The snapshot supplies no path to
run both modes ahead of both signed rows. A local pair would also
duplicate the builtin kernel already in ordinary CI. These measurements
bound the decision and leave actual runner and transport progress open.

If the exact builtin matrix toplevel becomes signed well ahead of
external, the lead can release a builtin-only transfer. Verify that
row's job/profile identity, remote recursive signatures and local
path/NAR/reference equality. Copy only the exact builtin closure and
give it a separate early root so the normal paired `root-signed.sh`
can later create its own links and skip already present paths. The
normal runner can then start `bash run-focused.sh /tmp/vp3ed.ZtYCna nfs`
or just `control` if exact full NFS CI supplies cancellation coverage.
Keep `other` for the remaining roles after the pair is available. These
phases keep distinct state and exact boot receipts. Ordinary signed
shared inputs can support an early comparison, with the dedicated
builtin cache/profile and later paired ABI still required. No build,
copy, VM or observer was started for this decision.

#### Ordinary CI passed for `3ed15b67`

Ordinary CI `49586315929/1` passed for
`3ed15b672bd273de48bbf290c18cb7a09f334af7`, tree
`444098f9ee088ade1be4d477ddbd8a4e6f1d9c1a`. Build OS job
`152691162873` and guest job `152806138088` both concluded successfully.
The guest runner logged the exact source and tree, the whole `ci` suite
with tag `ci`, and 107 successful tests across 299 scripts in 5,147.74
seconds. The test evaluation step passed. The guest job completed at
00:17:51 CET on 16 December 2026. [Ordinary CI run](https://github.com/vpsfreecz/vpsadminos/actions/runs/49586315929)

The bounded job log confirms NFS cancellation 66/66 across v3, v4.0, v4.1
and v4.2, including NFSv3 remote-lock cancellation and reacquisition in
37.99 seconds. CPU-view passed 165/165, including stable amd64 and 386
affinity cases 156–165. Module autoload passed 16/16, and builtin and
external ZFS boot and data cases passed 2/2. Full-log upload was skipped
for this successful whole-suite run. The ordinary receipt records runner
outcomes. The separate native receipt retains the connected NFS trace
and exact per-guest boot provenance, and the realized ABI receipt retains
the ordinary-signed builtin and local external attribution. The two
dedicated signed matrix publications and payload reconciliation remain
pending as of callback `65ef2e99`.
[Ordinary CI evidence](artifacts/package-v-3ed15b67/ordinary-ci-49586315929-1/receipt.sha256)
[Native acceptance](artifacts/package-v-3ed15b67/native-acceptance-1/receipt.sha256)
[Realized ABI](artifacts/package-v-3ed15b67/realized-mixed-abi-1/receipt.sha256)

The ordinary evidence manifest SHA-256 is
`92cce30e73c0a6155bf72d493efa20d2c911a2e9fa4264e979b0ce4764369321`.

## Preparation for the sole 6.12.122 build on root nixpkgs

The inspected staging head is `a8d9592a713ed5a23a6330a79cf4991d75a76a43`.
Its root lock edge `root.inputs.nixpkgs` resolves through `nixpkgs_2` to
26.11 commit `ff8c1669a92f2e940794464130164ea73ed8c9a6` and unpacked
NAR hash `sha256-8pBgmprtVWV3hA7J31K7NwHl9W8G9B27mjrBEAHa/yM=`.
The original 6.12.122 r1 used separate native nixpkgs `3c1b4aef…`, GCC
15.3.0 and binutils 2.46. It was never deployed, per the user. The
replacement is the sole current 6.12.122 build 1 and uses recipe `v2`. It keeps
the reviewed Linux
`94dbb72c4b3a0c0dff5062e710206b688087d0ad` archive, ZFS
`481845fca6ae3f61ca2262c1a5693a58ae364650` and pairing. This is a new
native build with the same release, build number and CI names.

Before any long check, evaluate ordinary CI and both per-version outputs
against the reviewed final OS head and lock. Require the corrected stable
tuple in normal CI and both ZFS modes, exactly one 6.12.122 build in
`lib.kernelBuilds`, and unchanged unstable 6.18.49 r1 and other retained
kernel tuples. Normal and explicit build-1 selections must agree, and
explicit build 2 must fail. The canonical targets remain
`ci-toplevel-kernel-6_12_122-r1` and
`ci-toplevel-kernel-6_12_122-r1-external-zfs`. The legacy
`ci-toplevel-kernel-6_12_122` alias must equal the corrected builtin target.
Prove no current 6.12.122 entry point resolves the superseded native pin.
Record the selected
native nixpkgs source and hash, compiler, binutils, configuration, kernel
and ZFS derivations and outputs. Compare effective configuration and
package-layer patches with the historical receipts, including the resolved
nixpkgs-provided patches. Keep earlier r1 outputs and logs attributed to
their original build and OS SHA.

The locked 26.11 platform lacks the `linux-kernel` record consumed by the
protected v1 configuration and kernel builders. Before compilation, prove
both explicit modes and kernel/dev/config metadata resolve with the
recipe-local v2 compatibility adapter. Compare native
host and build behavior and the computed x86 config and boot target while
preserving recipe inputs for the other retained kernels. The existing
fixed-output Linux archive is still rooted locally and has a signed
cache entry. Confirm the
actual replacement source derivation resolves to the same fixed output.

| Shortest existing runtime case | Selection and evidence needed |
| --- | --- |
| `zfs/boot-modes`, two examples | Follows normal default. Require corrected builtin and external direct boots, actual provider provenance and snapshot, clone, rollback and send/receive data checks. |
| `kernel/module-autoload`, 16 examples | Both guests follow the normal default. Require corrected boots in enabled and disabled guests and the paired allow/block, explicit load and runtime-toggle assertions. |
| `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2` | Both machines force revision 1. Confirm the stable machine evaluates to the corrected build while the auxiliary 6.18.49 guest stays on its own pin. Stable examples 156–165 cover amd64 and 386. The separate `short-affinity` tests belong to 6.12.113 and 6.12.120. |
| `osctl/nfs-cancellation` and existing connected-v3 control | The fixture reads build 1 and forces revision 1. Confirm it evaluates to the corrected build. Prefer the unmodified 66-case CI result at the corrected head. For a native gap, the approved fallback is the six original v3 predecessors and original remote-lock case, with intact setup, ordering and teardown. Report seven examples. Run the separate distinct-file connected control in either case. |

Use the [prior seven-case selection](#prepared-nfsv3-diagnostic) as the
template if the native fallback is needed. Retain the evaluated original
fixture and selected script hashes. The fixture's environment filter only
accepts two unrelated early examples. Reassess coverage if the NLM inputs
change beyond this compiler correction or any selected case fails.

Reuse r1 source provenance and the previous NLM diagnosis as the control.
For fresh runtime confidence, preserve the original remote-lock assertions
through cancellation, surviving holder exclusion and I/O, release, reacquisition
and restart/remount. The separate connected control should again show real
contended LOCK without `FL_SLEEP`, success after polling, peer exclusion
and relinquish within its existing 75-second acquisition budget. No replay
of the failed pre-repair image is needed.

Both modes need new signed cache/profile evidence and static ABI receipts.
Use the existing collection workflow with new expected paths and hashes.
Verify recursive remote signatures and local path/NAR/reference equality,
then verify the retained native input links, dev `.config` and
`Module.symvers`, matching module release and builtin/external mode.
Compare external ZFS and SPL vermagic and every versioned import against
the actual replacement kernel and paired provider exports. Record complete counts
with zero mismatches or unknowns. Prior import counts are a comparison,
since a new build can change them. Guest receipts must pair the evaluated
kernel, initrd, system and squashfs with one actual direct QEMU launch
and one clean exit. Match the booted OS/source/config and exact replacement payload.
The stock security receipt exposes OS nixpkgs, source and release, and
does not identify the native build revision by itself.

Run the staged and complete-range entry checks with the exact forward
catalog exception and its negative tests from the design. Keep the
normal host-pin, default ZFS parity, and retention selection contracts.
Recipe v2 is a shared livepatch input for discovery. With only this
correction in the push range, expect all retained dedicated sets in the
selected plan and zero specifically affected sets. Compare the 6.12.48,
6.12.113 and 6.12.120 producer and target identities with the staging
control, and inspect both plans against the actual push range. Any later rollout may need
older-boot and livepatch-stack qualification against the actual deployed
predecessor. The superseded 6.12.122 build was never deployed.

Use one reviewed push to trigger the kernel matrix, ordinary CI and
livepatch discovery. Confirm exactly two 6.12.122 rows, one per ZFS mode.
Match each run, attempt and job's checkout, derivation and BUILD_OUT to
the precise added profile generation and signed closure. Older queued
jobs can finish later under the same branch/version/revision/mode label.
Use the signed output path for substitution and guest preparation, even
if a newer profile generation points to an earlier build.
At the preparation read, staging matrix `49509487930`, livepatch run
`49509488191` and dated-branch matrix `49509320233` were queued on the
original OS head. Recheck row overlap and cache before a fallback.
Once both corrected outputs
are signed, use substitution-only rooting if needed. If both exact rows
are unstarted and the lead chooses local compilation, use both explicit
targets in one Nix request, up to two 12-core build slots, with distinct
new root and evidence paths. The original matrix rows took roughly 39
and 64 minutes once started, against a different native pin. Allow up
to two hours for a cold local pair as a planning estimate.

For remaining native gaps, run the NFS branch and one sequential related
branch under the existing runner, one prebuild job per phase with 12 cores.
The prior NFS guest used 8 GiB RAM/shared memory and four CPUs. Two concurrent
phases peak at 24 GiB RAM/shared memory and 20 vCPUs across the measured
selections. At the preparation read the host had 64 logical CPUs, 73 GiB
available RAM, 42 GiB free shared memory, 202 GiB free store/scratch space and
KVM access. Other QEMU jobs were active. Recheck capacity and keep fresh
state, sockets, logs and roots for any later released attempt. The old
66-case native NFS run took about 106 minutes. The native fallback here
covers seven v3 examples plus the separate connected control. Exact
replacement outputs and runtime receipts await the reviewed OS head.

### Published correction • evaluation and launch contracts

Reviewed and published OS `18d845fab51c746aa24f446d234ab29aca1e22bd`, tree
`35eb3210542a1adc4d342030c9494f73d43aff6e`, lock blob
`259a3b8caed4aa78eea904d1df3c920fc0694869`. Fresh SSH equality matched
the dated branch. The amended runbook changed only `docs/os/kernel-updates.md`
relative to `f81916cf`. Both modes and four fixtures evaluated offline
with IFD disabled. No outputs were realized.

| 6.12.122 r1 mode | Expected derivation | Expected output |
| --- | --- | --- |
| Builtin | `/nix/store/q38mpf5d8c7snydhya0k9rh740c6d8yb-vpsadminos-system-vpsadminos-26.11.git.18d845f.drv` | `/nix/store/fxg7qpz2wkg5a0f7xwj9ikw3yxachzv2-vpsadminos-system-vpsadminos-26.11.git.18d845f` |
| External | `/nix/store/angnv0dk7462xbk8pjr9z2w2i8ln2709-vpsadminos-system-vpsadminos-26.11.git.18d845f.drv` | `/nix/store/vsjxk56bbkbkk3gggryagdqg2p7szk36-vpsadminos-system-vpsadminos-26.11.git.18d845f` |

The [evaluation receipt](artifacts/package-v-f81916cf/final-evaluation.json)
holds the exact kernel, dev, configuration, module, ZFS and fixture tuples.
Both native package tuples match the comparator, with only the OS toplevel
and local ZFS patch snapshot path changed. That patch's Git blob is
unchanged. All seven machine configurations kept the same kernel and
initrd, and changed to new toplevel and squashfs paths. All four rendered
script hashes agree. The NFS fixture now evaluates to
`/nix/store/6f2nkmwdhi3j3jlii5z5m51ra17gzkmw-os-test-osctl-nfs-cancellation.json.drv`,
with original script SHA-256
`8c4439b5252dab656b31997d370545137f1fa7ce7355b284a75e2659f08ce701`.
The guest image is the corrected builtin `pf3y4lz1…/bzImage` and the
fixture system is `yswg14sd…-vpsadminos-system-vpsadminos-26.11.git.18d845f`.
This is evaluation evidence. Runner success and actual launch receipts
must establish the runtime result.

[Kernel matrix 49516687763/1](https://github.com/vpsfreecz/vpsadminos/actions/runs/49516687763)
detection `152445070511` succeeded. Target jobs `152445419763` builtin
and `152445419781` external were queued, as were ordinary Build OS
`152445072170` in [49516687623/1](https://github.com/vpsfreecz/vpsadminos/actions/runs/49516687623)
and discovery `152445071012` in [49516687543/1](https://github.com/vpsfreecz/vpsadminos/actions/runs/49516687543).
The two exact toplevel and stable kernel cache queries returned 404. The
Linux archive query returned 200. No target transport failure was visible.
Local full livepatch metadata compared staging `a8d9592a` with
`18d845fa`: nine producer drv/output pairs, target identities and target
metadata match exactly across the three retained sets, with 44 planned
rows. The [comparison receipt](artifacts/package-v-f81916cf/retained-livepatch.json)
records those identities. The actual CI selection remains pending the
discovery artifact.

The directory `artifacts/package-v-f81916cf/` retains the comparator and
the final sealed inputs. Check [inputs.sha256](artifacts/package-v-f81916cf/inputs.sha256)
before launch. Its SHA-256 is
`23d2a38406b172935467022086cd4e3d75cc0847e207ccce510ded5fcad810a8`.
On a substitution-first attempt, after both exact signed outputs are
published and the lead releases the transfer, run
`bash "$attempt/root-signed.sh"` with cwd `$attempt`, the absolute path
to that directory. It records `signed-cache/` and `abi/`
and uses the unique `gcroots/package-v-18d845fa/signed-{builtin,external}`
links. The cache step compares remote signatures and local path/hash/size/
references. Its ABI step checks each versioned SPL/ZFS import against the
actual exports. An incomplete attempt should be reconciled from its own
receipts before a new invocation.

After separate native release, give the runner a fresh absolute scratch
directory containing a clean detached clone of the exact published head
at `os/`. Use cwd `$attempt` and
`bash "$attempt/run-focused.sh" "$scratch" all` for the seven-case
v3 fallback, separate connected control and three related tests. `nfs`
limits the batch to the seven cases plus control, `control` runs only
the handoff, and `other` takes the exact remaining related selectors
as separate arguments. The runner groups those selectors internally.
`full` runs the unmodified 66 examples if independently needed.
Each phase writes `runner.exit`, `evidence.exit` and original logs
under its own phase directory. The collector requires every evaluated
machine and its exact direct launch payload, one clean exit and each
selected example count. Check trace semantics and actual suite outcomes
before accepting. Shell, Ruby and Nix syntax and receipt hashes passed.
No execution release was used during this preparation.

The prepared scratch directory is `/tmp/vp18d.AG2bqV` (mode `0700`). Its
only child, `os/`, is a clean, detached single-commit shallow SSH clone of
the published head and matches the reviewed tree and lock above. The
original `tests/suite/osctl/nfs-cancellation-common.nix` blob is
`00af3d8e1ea5ae7f1e9f5830cdab07b3fc52cfd9`. From cwd `$attempt`, the exact
fallback argv is `bash run-focused.sh /tmp/vp18d.AG2bqV all`. The launcher
checks both exact toplevel paths for local validity before `all`. Scratch
state, output receipts and generation-specific roots are absent. Both
exact matrix rows were still queued at the checkout readiness check.
The host had 64 logical CPUs, 71 GiB RAM available, 41 GiB free in
`/dev/shm` and 195 GiB free on the shared `/tmp` and store filesystem.
KVM was readable and writable, the pinned runner was executable and no
matching Package V process was active. Recheck headroom before launch
given concurrent host activity and the batch's measured peak of 24 GiB
RAM/shared memory and 20 vCPUs. Launch remains subject to lead release.

#### Local closure fallback preflight

At 11:26 CET both exact matrix rows were still unassigned. One two-target
[dry run](artifacts/package-v-f81916cf/local-build-preflight.log) from the
detached clone completed successfully with remote builders and IFD disabled.
It planned 55 builds, including both exact kernels, configurations, ZFS
providers and toplevels, and 31 substitutions (12.2 MiB download, 50.1 MiB
unpacked). No matching daemon lock or build directory was observed. Both
toplevels and kernel, dev, config and ZFS outputs missed the local store and
the vpsAdminOS cache. The Linux archive was locally valid, matched the
reviewed SHA-256 and returned HTTP 200 on the cache. GCC 16.2.0 and binutils
2.46 were already valid locally. Reserve up to two hours for the cold pair.

If the exact rows remain unassigned and no matching local build is active,
the lead may launch one native watcher from cwd `$attempt` with
`bash build-local-pair.sh /tmp/vp18d.AG2bqV`. The launcher passed Bash syntax
validation and has SHA-256
`a3896d36ab83128558d1e15ced0026622242cd39aeb046326c98d3295b3b4fd7`.
It verifies the sealed source, receipt and archive, uses two slots of 12
cores and records `local-build-1/{build.log,build.exit,output-paths.txt,roots.txt,local-path-info.json}`.
Its roots are `gcroots/package-v-18d845fa-local1/toplevel{,-1}`. Keep the
watcher log in `$attempt/local-build-1-monitor.log` and identify each root
from its resolved output in `roots.txt`. Only preflight has run.

Local outputs can supply exact-head ABI and guest evidence. Signed
publication requires the two exact CI job, profile and cache receipts.
Reconcile the signed closure's NAR hashes and references with the local
build. For kernel, dev, module or initrd NAR differences, identify the
differing payload and compare its config, ABI and boot semantics before
reusing local guest evidence. Keep both receipts if the store paths agree
and bytes differ.

#### Local ABI and signed-cache reconciliation

The commands below are retained for rebind. The `18d845fa` attempt failed
before it could produce their inputs. See its terminal receipt below.

The lead started the sealed local pair at 11:32:20 CET. Native watcher
`01a27942-6cb4-7862-9808-e0570c901818` owns that build. After its terminal
success and separate release, run `bash collect-fallback-proof.sh local`
from `$attempt`. The helper SHA-256 is
`34b64aab7f954973c903517e6b849001b849fa4d4de0fcc772199dd848fa5707`.
It requires the completed build receipt, both expected drv/output pairs,
both registered local roots and valid requisites. It calls the unchanged
sealed ABI helper in `local-abi-1/` and records both security-evidence files,
retained input and boot identities, configs, `Module.symvers`, external
provider/vermagic, and ZFS/SPL import counts with zero CRC mismatch or
unknown symbol. `local-abi-1/completed-at` follows successful checks and a
receipt manifest. This is local `18d845fa`/`94dbb72c` evidence. The runner's
actual direct-boot receipts are still required for the selected VM cases.

Harvest matrix `49516687763/1` builtin job `152445419763` and external job
`152445419781` once each finishes. Save the attempt-scoped job metadata,
bounded log and any published plan evidence. Match the exact checkout
`18d845fab51c746aa24f446d234ab29aca1e22bd`, mode-specific build, `BUILD_OUT`,
cache copy and added profile generation to the expected receipt. A moving
branch profile or queued original r1 job cannot establish generation
identity. After both exact rows are proven and the lead releases the
comparison, run `bash collect-fallback-proof.sh signed` from `$attempt`.
It writes `signed-vs-local-1/` and compares path, NarHash, NarSize and sorted
references to the preserved local snapshot. Signature proof comes from
recursive remote verification. Both cache and local store payloads stay in
place. Bash syntax and synthetic metadata equality and mismatch cases
passed. The local and remote proof commands still await release.

`byte-identical-closure` permits attribution of local ABI and passed VM
evidence to the matched signed bytes once job/profile provenance and guest
payload relationships are established. Exit 3 (`graph-difference`) needs
path/reference diagnosis. Exit 4 (`nar-differences`) requires examination
of every changed payload before carrying evidence forward. Use the local
build's roots and original receipts for this reconciliation. The earlier
`root-signed.sh` transfer applies only on the substitution-first path.

For a changed path, after release, run `nix store dump-path --store
https://cache.vpsadminos.org "$path" > "$new/nar"` in a fresh ignored
evidence child. Compare `nix hash file --sri "$new/nar"` and its byte count
to the signed remote NarHash and NarSize before `nix-store --restore
"$new/payload" < "$new/nar"`. The destination is outside the store. Read
symlinks as paths and resolve a referenced payload independently so an
absolute link cannot silently read the local copy. Inspect only distinct
differing path/hash pairs. The [first-head comparison](#signed-target-closures)
supplies the method. Compare dev config and `Module.symvers`, then locate
the actual compiled-in certificate region in each dev and extracted boot
ELF. Compare the remaining bytes. Compare module inventories, unsigned
ELF payloads and signature linkage to each build's own certificate. For
initrds compare ordered members, metadata and decompressed module bytes.
For changed ZFS configure outputs distinguish generated build-host metadata
from changed headers or module/provider payloads. Treat any unexplained
change in code, configuration, ABI, provider or boot contents as an open
signed-runtime gap. Reuse earlier comparison results only for an identical
verified local/signed NAR pair.

#### Obsolete `18d845fa` local pair failed during compilation

The sole lead-owned local pair ran from `/tmp/vp18d.AG2bqV/os` with Nix
2.35.6 against OS `18d845fab51c746aa24f446d234ab29aca1e22bd`, Linux
`94dbb72c4b3a0c0dff5062e710206b688087d0ad`, native nixpkgs
`ff8c1669a92f2e940794464130164ea73ed8c9a6`, GCC 16.2.0 and binutils 2.46.
Native operation `01a27942-6cb4-7862-9808-e0570c901818`, outer command
session `19367`, child PID `1081379`. The child started at 11:32:20 CET
and wrote `build.exit=1` at 11:37:50 CET on 2026-12-15. The lead confirmed
the CLI joined. The [build log](artifacts/package-v-f81916cf/local-build-1/build.log)
has SHA-256 `cd2c2c4f26aa9338cfc8a979530ef58f5564796cec51cdb98bda6862ba79251b`.

At lines 40731–40751 the external Linux derivation
`/nix/store/dp657fjlybpxqavwbh8maj15l25kgnbm-linux-6.12.122.drv` failed
while compiling `scripts/gcc-plugins/stackleak_plugin.so`. The compiler
reported undeclared `CONST_CAST_TREE` in `gcc-common.h:455` and undeclared
`CONST_CAST` with a parse error in `gcc-common.h:341`. The kernel builder
exited 2. The external toplevel derivation `angnv0dk…drv` then reported a
failed dependency. The builtin kernel and toplevel appear in the Nix plan.
No separate builtin compiler failure is present in this receipt.
`output-paths.txt` is empty, both local root links are absent, and the
completion, path-info, ABI, signed comparison and guest steps have no
results for this attempt. [Receipt hashes](artifacts/package-v-f81916cf/obsolete-18d845fa/receipts.sha256)

At approximately 11:39 CET, attempt 1 of matrix `49516687763` still had
successful detection `152445070511` and queued, unassigned target jobs
`152445419763` builtin and `152445419781` external. Attempt 1 livepatch
discovery `152445071012` in `49516687543` was also queued and unassigned.
All four rows report `18d845fab51c746aa24f446d234ab29aca1e22bd`. No exact
CI failure was available to collect at that read. Proof stays parked for
the reviewed replacement head. [CI snapshot](artifacts/package-v-f81916cf/obsolete-18d845fa/ci-attempt1-jobs.json)

#### GCC 16 repair hardening gate

The failed plain configuration is
`/nix/store/5wv1122h585ljlzkqgqf7big9waya903-linux-config-6.12.122`
(SHA-256 `808a43f740a3307b3ffa3c2e0f78d06cd6c0e01f19f3d55a6a6eff77e89a4c3f`).
It selected GCC 160200, GCC plugins, Stackleak with threshold 100 and
metrics, all-zero stack initialization and default-on allocation/free
initialization, with the Stackleak runtime-disable option unset.
The [hardening comparator](artifacts/package-v-f81916cf/obsolete-18d845fa/stackleak-hardening.txt)
matches all nine selected lines in that configuration.

On the reviewed replacement, record the patch Git blob and store path,
and bind both configuration derivations, the plain kernel and both final
mode derivations to the same singleton package patch. Require its exact
retained input link and presence in each signed closure. Rebind the
toplevel, dev, config, module, ZFS and exact guest payloads. Runtime
selections follow the existing correction plan.

After the lead releases the exact builds, run `bash check-stackleak-elf.sh
"$replacement_receipt" "$new_evidence/stackleak"` from the sealed helper
directory. It matches generated and shipped `.config` to the required
hardening values and uses the reviewed Binutils to read each mode's exact
`kernel-dev/vmlinux`. It records ELF hashes, total direct `.text` calls to
`stackleak_track_stack` and up to 12 caller/instruction examples per mode.
Both modes require observed call sites. The pinned source references the
symbol in the plugin, tracking function, header, Kconfig and objtool.
A symbol by itself is insufficient. The helper SHA-256 is
`799068284115dd2078e62a85be63fff9e7fb22b808cf1ef7d02519a45c72881d`.
The comparator, Bash syntax and synthetic direct-call parsing passed.
Actual injected call sites and patch retention await the new builds.

#### Replacement `03860092` • sealed evaluation and launch contracts

Exact local head `038600925b8137e9d94cc870d6f173da6deabc05`, tree
`9f3dd5212948f1289b95c4dd9694f12f1983c59e`. Builders and IFD were disabled
for offline evaluation. The first CLI form returned a function instead of
JSON and the aggregate expression reached its 110-second bound. The split
mode, metadata and four fixture evaluations all passed. Their exit, argv
and logs are retained with the earlier attempts. The C1 owner confirmed
the source, config and retention receipt SHA-256
`be56248294252ee466f4626eaf7f03cde70a442f267dec16daaefba3e47330af`.
Its mode outputs, plain/config/dev roles and patch identity agree with the
[Package V evaluation](artifacts/package-v-03860092/final-evaluation.json).

| Mode | Toplevel derivation | Toplevel output |
| --- | --- | --- |
| Builtin | `/nix/store/wh4rfck546q54pm79nvfpzpai8lpn9pv-vpsadminos-system-vpsadminos-26.11.git.0386009.drv` | `/nix/store/xs9ybz18k4v9h7n2qdhd9r04w0047jsn-vpsadminos-system-vpsadminos-26.11.git.0386009` |
| External | `/nix/store/by9cnyjq0bj6psqb06r7i12pan66gsvq-vpsadminos-system-vpsadminos-26.11.git.0386009.drv` | `/nix/store/cj5swc9ji0h9976ycixksydn2r4sfqxa-vpsadminos-system-vpsadminos-26.11.git.0386009` |

The exact patch blob is `d16c216e9bad91cfb24848a069c7b9c6cc2b15bc`.
Its flat SHA-256 is `9567162c19db32f9b8326de1b57a419c5271ad988f8c11fbd9c8a542ca218f2c`.
The C1 receipt binds both configurations, the shared plain prerequisite,
and the final kernels to the patch and names the retained input
`/nix/store/xj6v8scxxqy2w0xxim7gkk8hyksncqxz-gcc-plugins-gcc16.patch`.
Both recursive signed closures must contain that exact path. The local ABI
helper requires its retained input link and verifies its bytes. The paired
Stackleak check runs with ABI after either delivery route. The Linux
archive, native pin, recipe, toolchain and ZFS source are unchanged.

The [guest payload map](artifacts/package-v-03860092/guest-payloads.tsv)
binds all seven machines to exact kernel, initrd, system and squashfs.
All rendered scripts and resource requirements match the previous receipt.
Stable guests use the replacement kernel for their existing mode. The
unstable `cgv2` guest preserves its pinned 6.18.49 image and initrd and
has fresh revision-bearing system and squashfs paths. The original NFS
fixture evaluates to `h3acdi788sl4ilz3br4wvl8hny6qp8sz-os-test-osctl-nfs-cancellation.json.drv`
with script SHA-256 `8c4439b5252dab656b31997d370545137f1fa7ce7355b284a75e2659f08ce701`.
Scope remains seven original v3 cases plus connected control when needed,
CPU-view including stable native/compat affinity, module autoload, and
both ZFS boot/data modes. Exact full NFS CI can supply the original
suite evidence. The connected control keeps its own handoff receipt.

The [livepatch receipt](artifacts/package-v-03860092/livepatch.raw.json)
matches all nine retained producer drv/output pairs, target identities and
target metadata from the verified staging comparison. Local discovery over
proposed push range `18d845fa..03860092` and staging range
`a8d9592a..03860092` selected `.48`, `.113` and `.120`, 44 workflow rows,
and zero specifically affected sets or rows. After publication compare
the actual discovery artifact's before/head range and plans, verify exact
runner assignment and check only the two exact target outputs for signed
availability. Earlier r1 profile generations remain separate.

All commands below use cwd `artifacts/package-v-03860092/` under the session.
Before released execution check `sha256sum --check inputs.sha256` and
`sha256sum --check verification-receipts.sha256` from that directory.
The respective manifests hash to
`0558d77ac5c74832e2e8ef618e7c2580df421202250d50efe757d778a8d6b113` and
`1c375f08bd3b7cf2155d1ca99379c986f0ff404fba27b182d00e6bb55f9af29c`.

| Released operation | Command and evidence |
| --- | --- |
| Signed first | `bash root-signed.sh` after exact CI checkout/build/copy/profile proof. Writes `signed-cache/`, `abi/`, `stackleak/` and `gcroots/package-v-03860092/signed-{builtin,external}`. |
| Ledgered local pair if warranted | `bash build-local-pair.sh "$scratch"` from the exact published detached checkout, with a matching builder and cache recheck first. Caps at two 12-core slots. Separate `local-build-1/` and `gcroots/package-v-03860092-local1/toplevel{,-1}`. |
| Local ABI and later cache comparison | `bash collect-fallback-proof.sh local` after joined successful local pair; `bash collect-fallback-proof.sh signed` after exact signed publication. Outputs `local-abi-1/` and `signed-vs-local-1/`. Remote comparison reads metadata only and reconciles any NAR differences before attribution. |
| Focused guests | `bash run-focused.sh "$scratch" all` or the already documented `nfs`, `control`, `full`, `other` selections for exact outstanding cases. Uses the sealed guest map and fails on absent or conflicting machine receipts. |

After the lead releases scratch preparation, use `scratch=$(mktemp -d
/tmp/vp0386.XXXXXX)` and `git clone --revision=038600925b8137e9d94cc870d6f173da6deabc05
--depth=1 --no-tags git@github.com:vpsfreecz/vpsadminos.git "$scratch/os"`
after confirming the exact remote topic. Check the reviewed head, tree,
lock blob, NFS fixture blob, clean detached status and absent VM state.
The sealed wrappers check these identities again. Preparation created no
scratch checkout, GC roots or product result. No build, copy or guest ran.

#### Post-publication readiness for `03860092`

Fresh SSH equality and the clean shallow detached checkout are verified.
`/tmp/vp0386.zWZyTt` contains only `os/` at the reviewed head, tree, lock,
NFS common fixture and patch blobs. The 12:00:02 CET
[snapshot](artifacts/package-v-03860092/post-push-49523991068-1/readiness.json)
recorded matrix `49523991068/1` detection `152470640227` successful,
builtin `152470925169` and external `152470925203` queued and unassigned.
Ordinary Build OS `152470641036` in `49523991033/1` and livepatch discovery
`152470651361` in `49523990948/1` were also queued and unassigned. The
actual livepatch plan remains due from runtime observation. Its expected
artifact is `livepatch-plan-49523990948-1` for `18d845fa..03860092`.

Both exact closure and kernel/dev/ZFS outputs missed the store and cache.
The pinned Linux archive was valid locally and the cache returned 200.
The toolchain and runner were available. No matching local build lock,
compiler process or scratch build was observed. Host capacity at the read
was 64 CPUs, 78 GiB available memory, 48 GiB shared memory and 213 GiB free
on the store/scratch filesystem. The KVM device was readable and writable.
The two-target [dry run](artifacts/package-v-03860092/post-push-49523991068-1/dry-run.log)
completed successfully. It planned 54 builds including both kernels and
toplevels, plus 16 substitutions (1.6 MiB download, 8.4 MiB unpacked).

The [native monitor source](artifacts/package-v-03860092/post-push-49523991068-1/native-monitor-source.json)
sets cwd to `artifacts/package-v-03860092/` under the session and argv to
`bash build-local-pair.sh /tmp/vp0386.zWZyTt`. Allow up to two hours with
two 12-core slots. Release a single local pair if the lead's current
runtime view still has both rows unassigned. Prefer the exact CI work if
it has started. The released guest fallback uses `bash run-focused.sh
/tmp/vp0386.zWZyTt all` from the same cwd. No build, copy, VM or monitor
was launched in this readiness step.

#### Published livepatch discovery for `03860092`

Discovery job `152470651361` in run `49523990948` attempt 1 passed. The
checkout log and `range.json` both bind it to
`038600925b8137e9d94cc870d6f173da6deabc05`. The push event base is the
previous topic tip `18d845fab51c746aa24f446d234ab29aca1e22bd`. The preserved
NUL path list matches the sealed old-topic comparator byte for byte and
has SHA-256 `a02541173430c190248af470735d27e46f42c738df5408c1306b5dcc35b29459`.
It includes the new private package and GCC patch. The archive matches
GitHub artifact `16875609875`, `livepatch-plan-49523990948-1`, with SHA-256
`389db548fabda1647f6cfd5cd71060eb0aaee4db51c124dbc0a92914501b0910`.
[Discovery job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523990948/job/152470651361)

The canonical plan, workflow plan, affected plan and all four matrices
match the sealed local receipts. The old-topic and staging comparisons
agree on the same three retained sets (`6.12.48`, `6.12.113`, `6.12.120`),
all 44 workflow rows and zero specifically affected sets or rows. There is
no `6.12.122` livepatch batch. Each of the nine planned producer names
maps to the exact evaluated producer derivation, output and target
identity already compared with staging. No producer or target drift
opens a new affected qualification gap. This is discovery evidence.
The 44 retained workflow rows have their own execution results.
[Comparison receipt](artifacts/package-v-03860092/livepatch-ci-49523990948-1/comparison.json)

The ignored evidence directory retains the archive contents, exact job
log and excerpt, GitHub metadata and checksum manifest. The manifest
SHA-256 is `dcfcb45d7537145008d8129809c82d6f629e1840cb47b43eb584fb1af345c3e8`.

#### Realized local closure, ABI and Stackleak proof for `03860092`

Native operation `01a2795f-cb76-7db1-9431-b8b5796e2d6d`, outer shell
`3670`, child `48221`, ran 12:04:33–14:26:35 CET and joined with exit 0.
The exact local roots under `gcroots/package-v-03860092-local1/` are
`toplevel` for builtin `xs9ybz18…` and `toplevel-1` for external `cj5swc9…`.
The exact derivations agree with the sealed evaluation. The closures have
737 and 733 requisites, respectively, and 748 valid paths in the union.
Local toplevel NAR hashes are
`sha256-TPlmXbwZJE12e7ewa1tHpHjwF5T9cBCDbCIwlc7P2qc=` (builtin) and
`sha256-Bqk/UwxXBgIS3zS3BPPKNxwjtQBETGuW8BLp+sH7oKg=` (external).
The [build log](artifacts/package-v-03860092/local-build-1/build.log)
SHA-256 is `09d7f26f19e8b2a035209adcb1e210d345eca009bc6812a9bc8b52d5015c15e5`.
It shows the patch applied to both configs and kernel sources and
`stackleak_plugin.so` compiled in both kernel derivations.

Both realized systems report clean OS `038600925b8137e9d94cc870d6f173da6deabc05`,
Linux `94dbb72c4b3a0c0dff5062e710206b688087d0ad`, and release/modDir
`6.12.122`. Kernel/dev/config, initrd, modules, native nixpkgs, GCC 16.2.0,
Binutils 2.46, source archive hash and exact patch bytes checked. The
standalone recipe links and file bytes match C1 and the clean checkout.
Both generated configs match their shipped dev `.config` byte for byte,
and the plain configuration used for builtin decisions matches its own dev
receipt. All nine Stackleak settings match the failed-config comparator.
Builtin verifies `CONFIG_ZFS=y` and no loadable ZFS module. External ZFS
and SPL resolve to the exact `fay902l8…` package and share vermagic
`6.12.122 SMP preempt mod_unload modversions`. ZFS imported 327 kernel and
98 SPL symbols. SPL imported 188 kernel symbols. All CRCs matched and
there were zero unknowns. [ABI provider receipt](artifacts/package-v-03860092/local-abi-resume-1/abi/external-provider.txt)

The original sealed collector exited 1 after successful roots/closure and
patch checks. Its recipe check expected links ending in repository paths.
The realized graph uses standalone store files. The follow-up verified
their two exact C1 identities, completed ABI, then returned 124 at its
45-second builtin full-`.text` disassembly bound. The partial call count
is retained as partial evidence. The final targeted disassembly exited
0 and records direct calls to each mode's `stackleak_track_stack` from
`initcall_blacklisted`, `calibrate_delay`, and `x86_pmu_commit_txn` in
the exact hashed `kernel-dev/vmlinux`. No kernel work was repeated.
[Targeted ELF receipts](artifacts/package-v-03860092/local-stackleak-witnesses-1/)

The consolidated local manifest
`local-abi-resume-1/receipt.sha256` has SHA-256
`17f369dade88fa9102460dfebe81ef65a98177d95b39baaa21051c86af394a8b`
and completion timestamp 14:32:42 CET. It retains both failed evidence
invocations and the final ABI/ELF receipts. Use `bash
collect-fallback-proof-resume.sh signed` only after the two exact job,
profile and cache receipts and a separate release. The wrapper SHA-256 is
`784bf2341db3661172549dcb6d47ed68ad5cfd0ffaefd0b3ca4f5f8bdf02eaeb`.
Signed-cache reconciliation and guest outcomes remain open.

The scratch checkout, absent phase state, runner and KVM checks passed.
The host had 79 GiB RAM available, 48 GiB `/dev/shm` free,
210 GiB store/scratch free and 64 CPUs. Guest fixture JSON and guest
initrds need normal runner prebuild. Both exact stable kernels are local.
The unchanged pinned `6.18.49` image returned cache HTTP 200. The guest
command remains `bash run-focused.sh /tmp/vp0386.zWZyTt all` from the sealed
attempt cwd, or the corresponding exact selections under lead release.
The exact builtin matrix row `152470925169` moved to in progress. No
signed transfer, build or guest ran in this proof step.

#### Signed external closure and payload comparison for `03860092`

External matrix job `152470925203` in `49523991068` attempt 1 passed on
`038600925b8137e9d94cc870d6f173da6deabc05`. The checkout log contains that
exact SHA. `BUILD_OUT` was the expected
`/nix/store/cj5swc9ji0h9976ycixksydn2r4sfqxa-vpsadminos-system-vpsadminos-26.11.git.0386009`.
The cache-copy and profile-generation steps passed with that output and
profile `2026-12-14-vpsadminos-kernel-update-kernel-6.12.122-r1-external-zfs`.
The step log does not expose a numeric generation ordinal. The signed
narinfo Deriver is `by9cnyjq0bj6psqb06r7i12pan66gsvq…drv` and the toplevel
NAR hash `sha256-Bqk/UwxXBgIS3zS3BPPKNxwjtQBETGuW8BLp+sH7oKg=` matches local.
[External matrix job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523991068/job/152470925203)

All 733 signed paths passed recursive signature checks and match the
local path/reference graph. The 730 byte-identical NARs include the exact
external ZFS/SPL provider, module tree, generated config and retained GCC
compatibility patch. The three differing NARs were verified against their
signed hashes and sizes before restoring into `/tmp/vp0386signed.PaMMfA`,
outside the Nix store. Dev differs only in the 1,324-byte autogenerated
certificate region of `vmlinux`. `.config` and `Module.symvers` are
identical. The unpacked `bzImage` payload also matches after certificate
normalization. In the boot wrapper the packed length differs by 188
bytes and the aligned bootstrap moves by 192 bytes. Changed wrapper
words match those shifts. The EFI section map and fixed data match and
both image CRCs verify. All 4,899 differing in-tree modules have identical
unsigned ELF payloads. A sample from each build verifies with its own
compiled-in certificate. The initrds have the same 584 ordered members
and metadata apart from compressed sizes for 69 differing modules,
whose unsigned payloads all match.

This establishes external executable/ABI equivalence for carrying forward
the matching local guest evidence, with the signing and packing differences
attributed to their own builds. No local store path was replaced. The
[external receipt](artifacts/package-v-03860092/signed-ci-49523991068-1/external-receipts.sha256)
manifest SHA-256 is `5bd8da370aceffe7697c3f72caa79753890afde0f4fdf1f7c2d116c7c83a21d6`.
The builtin row and signed union proof were open during this collection.

#### Early builtin payload evidence from exact ordinary CI

Ordinary Build OS `152470641036` in `49523991033` attempt 1 passed
checkout, build, copy and profile steps for exact OS `03860092`. Its
`BUILD_OUT` was the expected ordinary toplevel `l5n328av…`, with 747
recursively signed paths. That closure carries the exact evaluated builtin
kernel/dev, initrd, ZFS build input, generated config and module tree.
The plain kernel and dev signed hashes match the verified external pair.
It covers 735 of 737 paths in the local builtin matrix closure. Only the
matrix toplevel and its `local-cmds` path fall outside that overlap.
The builtin matrix toplevel `xs9ybz18…` still needs its own job and profile
receipt. [Ordinary build job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523991033/job/152470641036)

Four verified NARs were restored to `/tmp/vp0386builtin-early.q0TgiI` for
semantic comparison. Integrated dev and boot ELF payloads match after
normalizing the 1,324-byte autogenerated certificate region. The boot
wrapper differs by four packed bytes, with unchanged section map,
bootstrap position and fixed data and valid CRCs. All 4,899 differing
in-tree modules and 69 initrd module members normalize to identical
unsigned payloads. The sample signatures verify with their own kernel
certificates. Builtin ZFS build-input differences are confined to eight
generated logs and Makefiles, covering host banner, 64 versus 42 build
and test jobs and ordering of identical parallel logs. `zfs_config.h`
and the rest of that tree match byte for byte.

Reuse only on a matching final builtin matrix signed/local NAR pair.
The [early receipt manifest](artifacts/package-v-03860092/signed-ci-49523991068-1/ordinary-early-receipts.sha256)
SHA-256 is `0162c4dc2c5816498c04d927a298eafb0196bdf06d205e2b36f26bfcec2a6a05`.

#### Builtin publication and final signed union for `03860092`

Builtin job `152470925169` in successful matrix `49523991068` attempt 1
checked out `038600925b8137e9d94cc870d6f173da6deabc05`. The exact
`BUILD_OUT` was
`/nix/store/xs9ybz18k4v9h7n2qdhd9r04w0047jsn-vpsadminos-system-vpsadminos-26.11.git.0386009`.
Build, cache copy and the profile generation step for
`2026-12-14-vpsadminos-kernel-update-kernel-6.12.122-r1-builtin-zfs` all
passed with that path. As for external, the log does not include a numeric
generation ordinal. The signed Deriver matches `wh4rfck546q54pm79nvfpzpai8lpn9pv…drv`
and the toplevel NAR hash is the same as the rooted local output,
`sha256-TPlmXbwZJE12e7ewa1tHpHjwF5T9cBCDbCIwlc7P2qc=`.
[Builtin matrix job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523991068/job/152470925169)

The sealed remote-only proof verified all 748 signatures across 737
builtin and 733 external paths. The path/reference graph matches the
local receipt. Both signed closures retain the exact GCC patch and have
the expected native input and ABI payloads. Of 748 distinct NARs, 741 are
byte-identical and seven differ. The builtin graph has six differences
and external has three, with the plain kernel and dev shared. Exit 4
from the sealed proof records those NAR differences and preserves the
completed signature and identity receipts.

The final local hash, signed hash, NAR size and reference list for every
changed path agree with an already verified signed pair. All external
metadata matches its first read. The four builtin-only differences
match the exact ordinary build evidence. Those comparisons account for
the differences in signing certificates, module signatures, initrd
packing and ZFS build-host metadata. The signed executable payloads,
configs and ABI therefore carry the corresponding local boot and runtime
evidence. The final union required no further NAR restoration or local
store write. [Final signed comparison](artifacts/package-v-03860092/signed-ci-49523991068-1/final-reuse-comparison.json)

#### Focused guest acceptance for `03860092`

The original native batch `01a279e8-4d0a-7a02-8531-5c2a2706b905`, outer
`26019`, child `65136`, joined with exit 1. Its seven-case overlay used
`fetch` on the real `TestRunner::TestConfig` and stopped before the first
example or guest launch. The other phases completed independently with
runner and evidence exit 0. The independent recheck verified every
guest's exact direct-boot kernel, initrd, system and squashfs, one clean
QEMU exit and the corresponding OS, Linux and config receipt.
[Original batch receipt](artifacts/package-v-03860092/guest-batch-independent-receipt.json)

- Connected NFSv3 control passed `1/1` in 136.17 s. The connected waiter
  acquired in 27.64 s after release began. On the same tmpfs inode the
  trace shows the contended `.21` LOCK after the blocking marker, holder
  `.22` UNLOCK, successful `.21` poll, `.22` exclusion, `.21` release and
  `.22` reacquisition. All four snapshots report zero overruns or drops.
- CPU-view passed `165/165`, including stable native amd64 and compat
  386 affinity under `6.12.122` and the separate pinned `6.18.49` guest.
- Module autoload passed `16/16` in the enabled and disabled guests.
- Both ZFS boot/data modes passed `2/2`.

The dedicated retry `01a27a26-7c3e-7281-a6a0-45634facae5d`, outer `89153`,
child `14408`, joined with exit 0. It ran the seven original v3 cases in
defined order with the original suite/context hooks and assertions.
The overlay changed only the configuration accessor. The original and
selected rendered-script hashes match the bench. One exact builtin
guest directly booted and exited cleanly. The seven cases passed in
682.67 s including setup and teardown. The remote-lock cancellation and
reacquisition case passed in 47.42 s. Runner and evidence both exited 0.
No matching guest or runner remains in either scratch. The earlier failed
selector, both scratch checkouts, logs and local build roots are retained.
[Seven-case retry receipt](artifacts/package-v-03860092/nfs-v3-retry-1/accepted-result.json)

The approved focused Package V runtime, ABI, Stackleak and signed
delivery gates are complete for `03860092` and Linux
`94dbb72c4b3a0c0dff5062e710206b688087d0ad`. This closes the authorized
seven-case fallback and its separate connected control. The broad ordinary
CI and retained livepatch campaign have independent result handling.
The [final receipt manifest](artifacts/package-v-03860092/signed-ci-49523991068-1/final-acceptance.sha256)
SHA-256 is `012f70b364b19a2f71cedef754846d902719628788409f532d00e95d8f9d82e1`.

## Released source and initial evidence

Independent review passed for OS `e45fff3c7085e992a370f3afac89a5315f411485`
(tree `ccec7f3120a4bc5b3b5c3db20a82de4f56650742`, `flake.lock` blob
`259a3b8caed4aa78eea904d1df3c920fc0694869`) and Linux
`36e5266936bce294612791d92b1b0c56ea85a8fe` (archive SHA-256
`sha256-e2kzGFV4guG7/1viL+xgmh6dpydgO0MnzAdlYcZQOeM=`). The replay
preserved all downstream patches without a substantive adaptation. The four
standard focused selectors below cover this update. [Review packet](review-packet.md)

- Matrix run `49362826894` attempt 1 selected `6.12.122` build 1. Detection
  job `151914335838` passed. External `151914596483` and builtin
  `151914596742` were queued on the fallback preflight.
  [Matrix run](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826894/attempts/1)
- Ordinary CI `49362826700` attempt 1 had build job `151914336940` queued.
  Livepatch discovery `151914336925` was queued and had no plan artifact on
  the initial read. Both observations are time-bound.
  [Ordinary CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826700/attempts/1)
  [Livepatch qualification](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826952/attempts/1)
- The exact-head dry run with IFD disabled found 47 builds and three small
  substitutions. Both target toplevel narinfo requests returned HTTP 404.
  The local store also lacked both toplevels. Aitherdev had a trusted Nix
  daemon, 64 CPUs, 71 GiB of available memory, 240 GiB of free store space
  and 41 GiB of free `/dev/shm` on the release preflight. Evidence is under
  `artifacts/package-v-e45fff3-local1/` in `closures.dry-run.log` and
  `closure-identities.json` (Nix derivation JSON paths omit `/nix/store/`).

| Mode | Toplevel output basename | Kernel output and dev basenames | ZFS provider output basename |
| --- | --- | --- | --- |
| Builtin | `nssn6h9jfrxpi5rdjy34g7jkc4szwcrw-vpsadminos-system-vpsadminos-26.11.git.e45fff3` | `93481pqycal4fzvxhxym98r4y08fb2sn-linux-6.12.122`, `yiz7rl91i5bp86wm8whzgdazijpn1j5h-linux-6.12.122-dev` | `pzk6lk7dfy5nciqy5jahfhr33n89aqiz-zfs-builtin-2.3-vpsadminos-6.12.122` |
| External | `j5s88mvrmkh84c3v1ll0rf6qskx7m5hz-vpsadminos-system-vpsadminos-26.11.git.e45fff3` | `fmkyg4ayqdn69993b7gykgjy8r29r0rj-linux-6.12.122`, `6mf0an9ncpfzfbhdrk3n8cwwqp7skhfm-linux-6.12.122-dev` | `azy14ikphsvzyrns9vmmg94nvvbc6rnb-zfs-kernel-2.3-vpsadminos-6.12.122` |

Both target builds bind the reviewed source archive and GCC 15.3 native
toolchain. The external module consumes the plain kernel derivation. The
builtin source integration also uses the plain kernel to prepare its config.

### Local closures and ABI passed

Native operation `8f511ea2-c967-4f90-bd7d-84824cd6135a` built both reviewed
derivations on the Nix daemon store on `aitherdev`. The registered roots under
`gcroots/package-v-e45fff3-local1/` resolve to the exact expected toplevels.
`nix-store --query --deriver` agrees with both derivations in the review packet.
Both output `security-evidence.json` records report clean OS revision
`e45fff3c7085e992a370f3afac89a5315f411485`, kernel and module release
`6.12.122`, and Linux revision `36e5266936bce294612791d92b1b0c56ea85a8fe`.

| Mode | Registered root | Local toplevel NarHash | Closure paths | Retained input links |
| --- | --- | --- | --- | --- |
| Builtin | `toplevel` | `sha256-MVcPOmn9PbjC7pTlS6srDAZSxiIK4kdQT0Lrmqri6rY=` | 803 | 40 |
| External | `toplevel-1` | `sha256-iWnlvHR4ctRQLEDhZlaUJX4DmvADIeT45KAv/3g1Qok=` | 799 | 36 |

Every `kernel-build-inputs/` link resolves to a member of its mode's closure.
The common native nixpkgs path `/nix/store/1dmnilpl6grwwi8yq449npcpylqpf0jr-source`
has the catalog's pinned NarHash `sha256-OLXAYm7X3o5DT6GcQrD/RzZ5EzR1gPrAja/KVTvVoYI=`.
Both modes retain the exact flat archive, GCC 15.3.0, binutils 2.46 and the
paired ZFS source or mode output and patch. The builtin `kernel-dev` is its
integrated kernel's dev output. Its `kernel-for-builtins-config-dev` resolves to
the external mode's exact plain kernel dev output. Compare the full path lists
and retained-input inventories under `artifacts/package-v-e45fff3-local1/`.

| Boot payload role | Builtin store basename | External store basename |
| --- | --- | --- |
| Kernel image | `93481pqycal4fzvxhxym98r4y08fb2sn-linux-6.12.122/bzImage` | `fmkyg4ayqdn69993b7gykgjy8r29r0rj-linux-6.12.122/bzImage` |
| Initrd | `gx1hd7c7ldx8rqywbcqd6rzkvlk8ayvh-initrd/initrd` | `pk3dhlssypwn8zmbp7gggw3dgz79cx72-initrd/initrd` |
| Module tree | `jjhl89siy06ab17hw1iv974hvs1gpvz3-linux-6.12.122-modules` | `wd9v7aj66cil74bv70xnq45kv1l743l5-linux-6.12.122-modules` |
| Kernel config | `awa22ddxhkg0n3x0gbgbxmaa2igwsgvn-linux-config-6.12.122` | `4rrx3ryiyvpix43g1lxk9ig58hd4ws5y-linux-config-6.12.122` |

Each generated config matches its selected dev `.config` byte for byte.
Builtin confirms `CONFIG_ZFS=y`, a `kernel/fs/zfs/zfs.ko` record in
`modules.builtin` and no loadable ZFS module. External has no `CONFIG_ZFS`
assignment. Both configs enable `CONFIG_MODVERSIONS`. External `modinfo`
resolves `zfs.ko.xz` and its `spl.ko.xz` dependency to the exact selected
provider `azy14ikphsvzyrns9vmmg94nvvbc6rnb-zfs-kernel-2.3-vpsadminos-6.12.122`.
Both report `6.12.122 SMP preempt mod_unload modversions`. All 425 ZFS symbol
imports match the CRCs of the selected kernel (327) or SPL (98). All 189 SPL
imports match the same kernel's `Module.symvers`. The retained `local-abi.log`
and `local-spl-abi.log` include the config, symvers, module and symbol receipts.
These are static closure and ABI results. Guest boot and data operations are
tracked by native VM operation `320de3fc-b48c-4c1c-aa41-e5f329234ac8`.
It replaced `ba42cef1-dedb-4651-a1ca-981a5c4d01ee` after the command adapter
failed to preserve shell quoting before any guest ran.
Its selection and initial prebuild receipt match all four intended tests.
The runner selected one four-test preparation slice and at most two local
build jobs. The exact script selection is retained in `selection.log` and the
parent selection in `native-prebuild-selection.json`.

### Initial VM batch passed three independent suites

Native operation `320de3fc-b48c-4c1c-aa41-e5f329234ac8` finished with exit 1.
It ran four scripts. `osctl/nfs-cancellation` was the only unexpected failure.
The three passing cases have `expected_success` result receipts, six QEMU
exit-0 records and matching evaluated and launched kernel, initrd, system and
squashfs paths. The original guest logs, full per-machine payload receipts and
system `security-evidence.json` excerpts are retained under
`artifacts/package-v-e45fff3-local1/native-focused-results/`.

| Suite | Passing evidence at OS `e45fff3c7085e992a370f3afac89a5315f411485` |
| --- | --- |
| `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2` | 165 examples passed. The stable guest's last 10 examples cover native amd64 and 32-bit compat affinity, exact masks and guards, invalid lengths and copy failures. Its booted release and source assertions passed for 6.12.122 and `36e5266936bce294612791d92b1b0c56ea85a8fe`. The other guest uses the existing 6.18.49 tuple. |
| `kernel/module-autoload` | All 16 examples passed across the enabled and disabled stable guests, including wrapper logs, explicit host `modprobe`, allow/block probes and runtime toggle. Both launched the exact reviewed builtin 6.12.122 kernel image. |
| `zfs/boot-modes` | Both 6.12.122 guests passed. Builtin reported `CONFIG_ZFS=y` and no loadable ZFS module. External resolved `zfs.ko.xz` into the verified external provider. Both passed snapshot, clone, rollback and send/receive payload and cleanup checks. |

Guest OS metadata reports the reviewed revision with `revisionDirty=true`.
The native wrapper creates `result/test-runner` before taking its immutable
source snapshot. A private Git index compared that snapshot against the
reviewed commit. Tracked files match, and the sole extra entry is the ignored
wrapper symlink to the pinned runner. The same link is present in the original
and diagnostic clones. The two NFS attempts use the identical evaluated JSON
`/nix/store/6j59s8ds9lkqcvnkljms5fy6hj5l6y0h-os-test-osctl-nfs-cancellation.json`.
The diagnostic's launcher checks the dirty flag and may record an evidence
exit independently of its runner result. Interpret both receipts with this
snapshot evidence.

The original `/tmp/vp.SrJ9Yd/{os,vm}` scratch held 25 MiB of checkout and
36 MiB of VM logs/state at inspection. The watcher is terminal. No runner,
QEMU, virtiofsd, mounts, sockets or disk images remained in that path, and the
four test locks were obtainable. The diagnostic uses a different clone and
state directory and its required candidate fixture closure has its own root.
Retain the copied evidence. The original scratch is disposable once the lead
has accepted the evidence capture.

### NFSv3 remote lock reacquisition failed

In operation `320de3fc-b48c-4c1c-aa41-e5f329234ac8`, `osctl/nfs-cancellation`
booted Linux `36e5266936bce294612791d92b1b0c56ea85a8fe`, release `6.12.122`,
using the local builtin kernel image. The guest asserted the actual release and
archive source before its examples. Example 55/66, `NFS 3 cancels a remote lock
waiter without releasing another container's lock`, failed in 932.99 s. The
three NFSv4 remote-lock variants and NFSv3 legacy NLM case passed earlier.

`nfs1` started the blocked waiter and stopped successfully with the network
isolated. While `nfs2` held the lock, its independent contender failed as
expected and a write on the surviving mount succeeded. After network restore,
the FIFO release command exited 0 at `23:48:32 +0100`. `nfs2`'s post-release
nonblocking `flock` then repeatedly exited 1 until the runner's 900 s deadline
at `00:03:32 +0100`. The last command reached the shell protocol timeout with
guest status marker 124. The intended restart of `nfs1` was never reached.
Examples 56–59 immediately hit the stopped-client state left by that failure.
Later passing examples remain attributable to their individual assertions.

Exact staging `4150aa5a9d529d190cbd6780fd080666b4f35110`, packaged Linux
`06c6191d104083b0d667f12bc3b7e9df20f2c397` (`6.12.121`), passed the same
case 55/66 in 39.01 s and the full NFS test in 5161.42 s on
`gh-runner2.int.vpsadminos.org`. Its first post-release `flock` succeeded in
about two seconds, followed by the expected restart and mount. The unrelated
aggregate staging failure does not invalidate this per-test result. Job
`151997754071` is from run `49343406268` attempt 1. Downloaded artifact
`16818507735` matched GitHub's ZIP SHA-256
`d0097bb283b75dadb98f440a38b712f29ffcb97f32e7bff3ba6af2dc1e14407a`.
Full baseline and candidate shell/console logs, candidate VM boot paths and
the exact job logs are retained under
`artifacts/package-v-e45fff3-local1/nfs-cancellation-first-failure/`.
[Exact staging job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49343406268/job/151997754071)

This failure is directly relevant to the kernel update. Upstream
`d8da1e421dd48486d0ef639ffc4045da893e39e6` changes server `nlmsvc_lock()` in
`fs/lockd/svclock.c` from the export async flag to
`locks_can_async_lock(file->f_op)`. With tested fixture's default `/srv`
directory on the VM's writable tmpfs root, source inspection indicates the
change now permits a queued POSIX waiter. The guest's ZFS container pool is
separate from that export. The retained transcript has no filesystem stat of
the exported inode. If the server has received no `nfs1` cancellation, holder
unlock could grant that queued lock while `nfs1` is stopped. This is a plausible
mechanism, and the FIFO write alone does not establish holder exit, server
UNLOCK, CANCEL delivery, a later GRANTED or its response. The existing lock
diagnostic rescue stops before releasing the FIFO, while this failure occurs
in the subsequent reacquisition poll. The runner removed the trace instance
without an operation-time dump for that interval.
[Linux change](https://github.com/vpsfreecz/linux/commit/d8da1e421dd48486d0ef639ffc4045da893e39e6)

The smallest unchanged paired check is the single native
`osctl/nfs-cancellation` parent with `tests/test-configs/ci.nix`, `--prebuild`,
fresh disjoint state and one job. Compare the exact staging and candidate heads
on the same KVM host. Preserve all prior fixture setup and 900 s deadline. The
existing `VPSADMINOS_NFS_CANCELLATION_EXAMPLE_FILTER` allowlist cannot select
the remote-lock example. If a separate diagnostic run is authorized, preserve
the original isolation, teardown and contention assertions and record the
holder PID/fds, backing filesystem and server lock owners around release, plus
the same filehandle's NLM LOCK, CANCEL, UNLOCK and GRANTED/response evidence.
The active batch continued with its normal runner and timeouts during this
inspection. The NFS failure remains open and independent guest tests keep
their own results.

### Prepared NFSv3 diagnostic

Run the candidate first after the lead releases the native watcher slot. The
verified staging CI pass above is the initial control. A matched local
staging trace is conditional on ambiguous candidate evidence. Both detached
SSH clones under `/tmp/nvd.oYsSWO/` were verified clean with no branch or
remote-tracking refs.

| Source | Clone | OS head | OS tree | Expected boot |
| --- | --- | --- | --- | --- |
| Candidate | `/tmp/nvd.oYsSWO/candidate` | `e45fff3c7085e992a370f3afac89a5315f411485` | `ccec7f3120a4bc5b3b5c3db20a82de4f56650742` | `6.12.122`, Linux `36e5266936bce294612791d92b1b0c56ea85a8fe` |
| Staging | `/tmp/nvd.oYsSWO/base` | `4150aa5a9d529d190cbd6780fd080666b4f35110` | `e3a8b6a67906531838263ca89490124b1ea4cc55` | `6.12.121`, Linux `06c6191d104083b0d667f12bc3b7e9df20f2c397` |

Both use `flake.lock` blob `259a3b8caed4aa78eea904d1df3c920fc0694869`, fixture
blob `00af3d8e1ea5ae7f1e9f5830cdab07b3fc52cfd9`, and the repository's exact
unmodified host runner. The external host Ruby overlay SHA-256 is
`6ae65b2546e4ceb22edf9703794d9b8ef2d0c03bd032db91f8f4db8b1c41301a`.
It loads only in the native runner process and inherits across the runner's
fork. It changes the evaluated Ruby script in memory after Nix prebuild, so
the source identity and all guest image derivations keep the original inputs.
It records the original and observed Ruby script SHA-256 in `test-runner.log`.

The selection keeps the original suite setup, all NFSv3 context hooks, and
the six original v3 predecessors followed by the failing case. Top-level
protocol groups ordinarily run in random order, so v3 can normally run first.
The selected case keeps the original holder, contention checks, waiter,
network isolation, forced stop, surviving write, FIFO release, 900 s
reacquisition poll, restart and mount. The runner asserts seven selected v3
examples before booting. If v3 passes in isolation, preceding v4 protocol
groups in the original attempt remain a possible state difference. A future
fix needs healthy waiter progress and the unchanged complete suite.

The monitor's canonical cwd is `/tmp/nvd.oYsSWO/candidate`. Its exact argv is
the following, with one Bash argument per line of intent.

```bash
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-e45fff3-local1/nfs-v3-pair/run-one.sh candidate
```

The runner uses `tests/test-configs/ci.nix`, `--prebuild --fresh --jobs 1`,
the 900 s default and `/tmp/nvd.oYsSWO/cv` for fresh VM state. The invocation
requires absent state and log directories. It writes `candidate/test.log`,
independent runner and evidence exit receipts, and `candidate/nlm/` under
`artifacts/package-v-e45fff3-local1/nfs-v3-pair/`. The trace stays inside the
isolated test guest and is copied through its existing virtiofs share.
The normal snapshots retain original QEMU boot payload identities and exact
guest OS revision, Linux source and release. Separate `base` invocation uses
`/tmp/nvd.oYsSWO/bv` and `base/` receipts if it is later needed.

At the original FIFO release and after the original reacquisition loop, the
overlay captures server dev/inode/backing filesystem, `/proc/locks`, holder
PID/start and namespace identity, fds/fdinfo, server socket state, and bounded
trace and per-CPU loss statistics. It captures the trace immediately on each
phase marker and preserves the original loop's nonblocking attempts. Match
the retained server `fl` pointer, `fl_owner`, export dev/inode and lock range
across the `FL_SLEEP` request returning `FILE_LOCK_DEFERRED` and any successful
acquisition after holder UNLOCK. Use SunRPC and lockd events to link that
sequence to the same client peer and filehandle. An owner address can be
reused, and the server worker PID identifies the worker. Tracepoint delivery
or RPC transport status does not establish NLM acceptance. Native events
have no dedicated server CANCEL/GRANTED_RES result. If the immediate
post-FIFO snapshot precedes UNLOCK and the long poll overwrites the relevant
trace, mark the interval unobserved. If necessary,
consider a separate bounded protocol capture on the isolated guest network to
compare NLM cookie, owner, filehandle and payload status.

On aitherdev the previous candidate fixture JSON is protected under
`gcroots/nfs-v3-pair/candidate-fixture-json`, including its exact boot payload
closure. Bash and Ruby syntax passed. The overlay loaded the actual previously
evaluated candidate script in a static harness and selected precisely the seven
v3 cases and original hooks without invoking their bodies. Both kernels and
the candidate test images are available. The staging test system and squashfs
were absent locally and in the public cache. A paired run may require normal
staging image assembly, with its kernel and initrd already available. The
candidate-only diagnostic is ready. Remove the owned clones, state and root
after the diagnostic or any necessary matched retry finishes and logs are
preserved.

### Candidate diagnostic confirms the retained NLM waiter

Native operation `98b5f8c5-ecbe-41bb-9033-ff9b0b650cbf` reused the exact JSON
and boot payload of the original failed run. The first six NFSv3 examples
passed. The seventh reached the original FIFO release and reacquisition.
The host overlay logged original evaluated script SHA-256
`72ca8cca03d1188fe7f74c4aaa729047c10f7f44195dc82bb373ffb22454773c` and diagnostic
script SHA-256 `c35950165784fff60bee1759e3ea493334164e2ad83a540f5770a072a1ee3b0d`.
The exported inode was `tmpfs` dev `00:18`, inode `1583`, with the whole-file
write lock range `0..9223372036854775807`. The early trace snapshots retained
all 2,215 and 2,404 events respectively, with zero overruns or drops on all
four CPUs. Guest trace timestamps below use the trace clock.

| Time | Server and client evidence |
| --- | --- |
| `588.660266` | `nfs1` peer `192.168.1.21` sends the original nonblocking LOCK probe. Its server `F_WRLCK` returns `-11`. This is a separate request. |
| `591.998179` | Next LOCK from `.21`, XID `0xb371e1dc`, reaches lockd. VFS defers the blocking `FL_SLEEP F_WRLCK` with `ret=1`. Request `fl=0000000067d1c25c`, owner `0000000094cb7169`. |
| `601.173567` | `nfs1` starts async CANCEL. XID `0xb471e1dc` is submitted to local transport, and the task ends `-EIO` with no matching server dispatch in the intact interval. The pre-FIFO server snapshot still shows the holder and queued request while `nfs1` is stopped. |
| `618.227120` | The holder peer `.22` UNLOCK reaches lockd after the FIFO signal. Its server `F_UNLCK` returns 0. `nfs2` holder PID 604 with fd 3 for the file is absent in the post-FIFO snapshot. |
| `618.227765` | The *same* deferred request pointer, owner, inode and range acquires with `FL_SLEEP F_WRLCK ret=0`. There is no intervening `.21` LOCK. A POSIX WRITE remains on the export with `nfs1` stopped. |
| `618.228296` | The server starts `GRANTED_MSG`. The same task looks up `nfs1`'s lockd port and attempts a connection to `.21:111`. Neither confirms the NLM grant went on the wire or received a protocol response. Subsequent original nonblocking `.22` reacquire attempts return 1. |

This confirms the conditional repair discriminator. The architect and Linux
replay owner independently confirmed the exact pointer/owner correlation. The
verified exact staging case remains sufficient as the original comparator.
An extra local baseline trace is unnecessary for this attribution. Keep the
healthy connected waiter test on a distinct file and the unchanged complete
NFS suite as separate verification for any reviewed repair. The original
watcher remains responsible for the diagnostic's terminal status. The
before/after artifacts and bounded transcript snapshot were preserved during
the live poll in `nfs-v3-pair/candidate-live-evidence/` under Package V's
artifact directory.

The diagnostic then reached its natural terminal state. All six predecessor
examples passed, and the unchanged seventh example failed after 953.19 seconds
when its original `nfs2` nonblocking reacquisition command was terminated at
the 900-second polling bound. The selected test ended after 1603.33 seconds
with `runner.exit=1` and `test-result.txt` equal to `unexpected_failure`.
The final snapshot at trace time 1526 retained the POSIX whole-file write lock
on tmpfs dev `00:18`, inode `1583`, while `nfs1` was stopped and its former
holder process was absent. All four per-CPU trace buffers still reported zero
overruns, commit overruns and dropped events. The final raw trace contains
66,122 events and is preserved as `candidate/nlm/after-poll.trace`, with its
summary, loss statistics, machine logs and exit receipts beside it. Teardown
left no matching QEMU, virtiofsd, mount or socket, and the test state lock was
obtainable. The wrapper-specific evidence receipt remains 1 because of the
separately recorded `revisionDirty` source-snapshot caveat; the exact boot
payload receipt itself matched.

### Repaired-head verification batch

Wait for the lead's accepted repaired Linux commit, archive bytes and final OS
revision, and independent final review. The previous accepted source and all
its results remain bound to the first revisions. Compare the exact incremental
Linux and OS ranges before selecting coverage. Require `fs/lockd/svclock.c`
as the only incremental kernel path and only the Linux revision/hash values in
the OS catalog changing from the first candidate. Verify the input lock,
recipe/toolchain/config, ZFS inputs and ordinary fixture/runner hashes. The
first candidate's exact affinity and autoload passes remain relevant evidence
for unchanged scheduler and module policy. They do not establish final-head
runtime status. The architect confirmed final-head CI or native evidence for
both requirements. [Repair design](design.md#repair-sequence-and-acceptance)

| Check | Shortest faithful repaired-head evidence |
| --- | --- |
| Kernel and cache | On the exact new OS push, use only the two `6.12.122 r1` mode jobs for release. Evaluate fresh target toplevel, kernel, dev, initrd, module tree, selected config, ZFS and source paths. Record run/attempt, checkout, `BUILD_OUT`, cache copy and profile. Query both toplevels and recursively verify signatures on the union of the signed closures. Reconcile closure path references and NarHashes with the rooted local images. Use the first candidate's signing/config metadata findings to guide comparison. Changed inputs require fresh evidence before attributing any new byte differences. |
| ABI | On exact new mode outputs, compare generated and dev configs, release and `Module.symvers`; verify builtin `CONFIG_ZFS=y` and modules.builtin. For external, resolve `zfs` and `spl` in the booted module tree, record provider/vermagic and compare all ZFS imports against the exact kernel and SPL exports, and SPL imports against the exact kernel. Verify dev, source, recipe, toolchain and `kernel-build-inputs/` roots. The original ABI results describe the original build only. |
| Cancellation | One unmodified full `osctl/nfs-cancellation` parent on the repaired builtin image, including all 66 examples and 900 s timeout. Start as soon as the repaired builtin can substitute or is rooted. This is the long critical path. No diagnostic overlay in this process. |
| Connected waiter | Separate normal runner process on repaired builtin with only the host observer/control overlay. Reuses original v3 VM/server/client setup and context. Use a distinct file and keep both clients online. Require holder lock and nonblocking exclusion, then a later blocked server LOCK for the one supervised blocking waiter, hold transfer within 75 s, peer exclusion while the new holder is active, and final reacquisition. Preserve exact identity and raw bounded trace. |
| Both ZFS modes | `zfs/boot-modes` once at the repaired head, covering actual boot of both rebuilt kernels with their correct providers and the full payload checks. One external guest is enough for the module provider and ZFS data path. The full NFS and connected checks use the product's normal builtin fixture. |
| Autoload and affinity | Require successful `kernel/module-autoload` and `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2` with its exact stable native/compat group. Use exact repaired-head CI job logs if available. Otherwise include them in the shorter native lane. The auxiliary unstable affinity VM retains its original pin. |

On `aitherdev`, use a single monitored batch with two lanes. The first runs
unmodified NFS. The second runs the connected control and then the missing
independent cases one parent at a time. Use fresh per-parent short state
directories, separate runner processes, `--prebuild --fresh --jobs 1` for each
lane, and one Nix job at 12 cores per lane. Recheck `/dev/kvm`, memory,
`/dev/shm` and store headroom at launch. Start with `nfs` if only builtin is
ready, then use `other` for the remaining exact-head cases once the native
slot and both modes are available. When both modes are ready initially,
`all` starts the two lanes together. An operation receipt covers both child
lanes. Keep each result file and the combined exit. Stop duplicate queued
work only under the lead's separate authority. Do not start a parallel local
build of a mode already building effectively on CI.

The host-only control is `artifacts/package-v-lockd-repair/connected-v3.rb`.
Static checks against the existing evaluated fixture retained exactly the
original suite and v3 context hooks and the one added control example. The
trace parser rejects the earlier nonblocking probe, wrong peer and deferred
return. It requires a distinct `.21` LOCK after the waiter marker and the
server export's device/inode with `F_WRLCK`, `-EAGAIN` and no `FL_SLEEP`.
The waiter itself runs one blocking call. A 75 s acquisition budget covers
the 30 s kernel poll plus margin, separate from the holder's 90 s startup
grace budget. The runner is built from the locked OS flake with its output
link under the session root outside the clone. This keeps the earlier
`result/test-runner` symlink out of the Nix source snapshot. Provenance,
console, result and trace data are retained per lane.

Before local compilation, rerun the cache/status preflight from this brief
using the new evaluated output paths and fresh negative cache TTL. Check the
exact candidate archive bytes with the candidate fixed-output source path
and protect them locally if needed. The first ordinary CI failure was a 429
on the first archive. If a repaired-host fetch hits 429, preserve exact job
logs, verify the reviewed flat source hash and arrange authorized normal
runner/cache availability before a targeted retry. Reuse an already signed
target or active capable job when appropriate. For queued missing modes,
the existing exact two-target direct flake build with unique links provides
one bounded local batch. No source, CI or cache mutation was launched from
this preparation.

Bind `artifacts/package-v-lockd-repair/accepted-inputs.json` after review. Use
the exact `osHead`, `osTree`, `linuxHead` and `linuxArchiveHash` in that receipt,
the fresh absolute `scratch` prefix containing detached `os`, attempt-specific
`roots` and `evidence` directories, and evaluated `builtinKernel` and
`externalKernel` paths with `/bzImage`. Use `additionalNativeSelectors` for
the known exact-head gaps. The normal default if native evidence is needed
for all independent cases is the three selectors listed above.

The repaired input packet is otherwise concrete. Linux is
`94dbb72c4b3a0c0dff5062e710206b688087d0ad`; its rooted canonical archive is
`/nix/store/sbl9495aqikxk43x44mbzybvy718h0ad-94dbb72c4b3a0c0dff5062e710206b688087d0ad.tar.gz`
with flat hash `sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`. The OS
head is `78f9de38f373ee729a2f54e35d753974e79d98f1`, tree
`ef84f92018dcf966693763a020b800eb6ae595d7`. Its only delta from the first
candidate is the repaired Linux revision and archive hash in the 6.12.122
catalog. The evaluated builtin target is
`/nix/store/hfwjlmyxkiyzh0z26y4fwn7f9c7q53nw-vpsadminos-system-vpsadminos-26.11.git.78f9de3.drv`
and expects `/nix/store/9ays4s9albd51rlaj5ggm5mms96rswzb-vpsadminos-system-vpsadminos-26.11.git.78f9de3`.
Its selected direct-boot kernel is expected at
`/nix/store/6j5b13lvk07cqgg17jav9hqp250dcz3s-linux-6.12.122/bzImage`.
The external target is
`/nix/store/rqhv9y0gcz0agqan7wpyan7x3qah9pfn-vpsadminos-system-vpsadminos-26.11.git.78f9de3.drv`
and expects `/nix/store/zxn6s0ya7j51d8k502ncg48xh6m34f76-vpsadminos-system-vpsadminos-26.11.git.78f9de3`.
Its selected kernel is expected at
`/nix/store/pcnmdli3x4c58pg6nlga04dfwlh9w3g6-linux-6.12.122/bzImage`.
These are evaluated identities, not realized or signed-closure proof. The
independent repaired-head review passed without Blocking or Important findings,
and both dated refs now publish the exact heads. The clean detached clone is
`/tmp/vpr.Sy3sPU/os`. It has no branch or remote-tracking refs and matches the
head, tree, lock and unchanged NFS fixture blob above. The accepted input
receipt has SHA-256
`489e5ef898cd52b46a8cdcbd4acba8881b3660079223c1088efa35e6519c4332`.

The evidence collector is fail-closed for every selected parent and guest.
It requires exactly one expected test state, the exact machine count, an
`expected_success` result, every required machine launch log, equality of all
four configured and launched payload roles, direct boot, QEMU exit 0, the
mode-specific kernel, and the booted OS/Linux/release identity. Each machine
log must contain exactly one QEMU launch, exit, direct-boot marker and zero
exit status. The unchanged unstable affinity guest is also bound to the exact
evaluated 6.18.49 bzImage, release and source. The
connected control additionally requires all three trace stages and its own
boot identity. Missing state, config, log, receipt or trace makes
`evidence.exit` nonzero. Its prepared checksum is
`7362a8e6536480ff938ef79d66e2d73d3cbdad5bdcae7bef61145abab1604a42`;
Bash syntax and both stored checksum receipts pass.

At the initial exact-head check, external target job `152159573809` in kernel
run `49432037018` attempt 1 had started, while builtin target job
`152159573831` was queued. Ordinary Build OS job `152159359599` in run
`49432037012` was active. Livepatch run `49432037123` attempt 1 had passed.
Both expected toplevel narinfo objects and the repaired source narinfo still
returned HTTP 404 from the signed vpsAdminOS cache. The source bytes remain
protected by the local GC root. Give the active exact rows their initial
opportunity and hold a duplicate local cold build. Recheck their job steps and
the cache before selecting the exact two-target fallback.

Both exact target rows then passed. External job `152159573809` ran on
`gh-runner1` from 00:50:47 to 01:29:46 UTC. Builtin job `152159573831` ran on
`gh-runner2` from 00:51:46 to 01:55:40 UTC. Every checkout, build, cache copy
and profile step passed at OS head
`78f9de38f373ee729a2f54e35d753974e79d98f1`. The logged outputs and profiles
are exact.

| Mode | CI derivation and `BUILD_OUT` | Profile | Signed cache identity |
| --- | --- | --- | --- |
| Builtin | `hfwjlmyx...drv` and `9ays4s9a...-vpsadminos-system-vpsadminos-26.11.git.78f9de3` | `2026-12-14-vpsadminos-kernel-update-kernel-6.12.122-r1-builtin-zfs` | NarHash `sha256-92a/j48hEE00h6hjzIdeLvzF87+POiqnLWOpyRYf0hs=`, 803 paths, closure size 3,365,410,008 bytes |
| External | `rqhv9y0g...drv` and `zxn6s0ya...-vpsadminos-system-vpsadminos-26.11.git.78f9de3` | `2026-12-14-vpsadminos-kernel-update-kernel-6.12.122-r1-external-zfs` | NarHash `sha256-mVmvKcevf1HtkXaLCsZ+W4LlVapdu38iHHaYz1IT2OA=`, 799 paths, closure size 2,860,924,856 bytes |

The union contains 814 distinct paths. Recursive remote verification requires
one trusted signature and passed for every path. The repaired flat source is
also signed, with NarHash
`sha256-Hzdkulkvcw32XF48S0v9JEeFj2qfKgfW/htIXi8P3Ts=` and exact
`f2vakh8g...drv`. This is sufficient signed availability for the native batch.
A fresh local dry run still proposed 25 derivations and a 1.1 GiB unpacked
transfer, so do not use `nix build` for ordinary rooting.

The substitution-only wrapper is
`artifacts/package-v-lockd-repair/substitute-closures.sh`. Its first
lead-owned invocation used SHA-256
`e6f40fb6e3d1c3d0fe9ec5a32073275dd98953a38ae735eca4ab815f315e0102`.
It copied both exact closures from `https://cache.vpsadminos.org`; preserved
`copy.exit` is zero and the 803-path builtin and 799-path external remote
closure receipts are intact. The invocation then exited 1 because legacy
`nix-store --check-validity` does not accept `--recursive` on this host. It
did not create either GC root or any ABI receipt.

The second lead-owned invocation used corrected wrapper SHA-256
`79a5e04d28f0d28a415726778b0156eae0784e8df504418a6532da3e7d2fbffa`.
It recognized the preserved successful copy, did not recopy or build, and
validated all 814 distinct local requisites. It then exited 2 before roots
or ABI because local `nix store verify --recursive --sigs-needed 1` reported
267 pre-existing shared store paths as untrusted. That local database trust
metadata is not a cache-content mismatch: recursive verification against
the remote cache passes for the complete 814-path union.

The resume wrapper is now SHA-256
`7238066caaa4587062056eb90553a3514a40f4913aed4f5ec470e67db99ecf19`.
It preserves both failed-attempt receipts and skips `nix copy`. Its exact
host-side preflight passed: both remote receipts agree on every overlapping
NAR hash, size and reference list; all 814 local paths have the same NAR
hash, size and references as the signed remote union; and recursive remote
signature verification with one required signature passes.

The subsequent authorized resume completed without another copy or any
build. `remote-signature-verify.log` has one successful check for each of the
814 cache paths. `local-closure.json` equals the signed remote union on path,
NAR hash, NAR size and complete reference list. The exact roots are:

| Mode | GC root | Exact output |
| --- | --- | --- |
| Builtin | `gcroots/package-v-lockd-repair/signed-builtin` | `9ays4s9albd51rlaj5ggm5mms96rswzb-vpsadminos-system-vpsadminos-26.11.git.78f9de3` |
| External | `gcroots/package-v-lockd-repair/signed-external` | `zxn6s0ya7j51d8k502ncg48xh6m34f76-vpsadminos-system-vpsadminos-26.11.git.78f9de3` |

Both modes retain the exact repaired source archive `sbl9495...94dbb72.tar.gz`,
locked nixpkgs source `1dmnil...`, GCC wrapper `1pin5p...` and binutils wrapper
`7npg49...`. The builtin output uses kernel `6j5b13...`, dev `nkqj5p...`,
config-dev `nsfg6c...`, module tree `yc1hmh...`, initrd `j7l7g...`,
`CONFIG_ZFS=y`, a builtin ZFS entry and no loadable `zfs.ko`. The external
output uses kernel `pcnmdli...`, dev/config-dev `nsfg6c...`, module tree
`izk54f...` and initrd `6ny5xj...`. Provider `iy8694...` supplies its ZFS and
SPL modules with vermagic `6.12.122 SMP preempt mod_unload modversions`.
The CRC receipt checks 327 ZFS kernel imports, 98 ZFS-to-SPL imports and 189
SPL kernel imports, with zero mismatches and zero unknowns. Mode identities,
retained inputs, module versions, provider hashes and CRC summaries are under
`artifacts/package-v-lockd-repair/abi/`. The failed
`local-signature-verify.log` remains separate evidence from attempt two.

The successful no-copy resume used this argv; do not invoke it again after
the completed receipts and roots:

```bash
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/substitute-closures.sh \
  /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/accepted-inputs.json
```

If both exact rows fail on transport or become materially delayed before
effective compilation, the prepared fallback is
`artifacts/package-v-lockd-repair/build-closures.sh`, SHA-256
`52ebf646f60b4217d6d533c6ed2a3755969f625abc3d73366e570d23cb24e12a`.
It revalidates the clean clone and all four exact target derivation/output
identities, requires the rooted source, performs a dry run, and then builds
both locked installables in one daemon request with two jobs and 12 cores each.
Both outputs receive attempt-owned roots at `closure-toplevel{,-1}`. It records
the complete build log, exit, exact output-set comparison, roots and closure
sizes under `artifacts/package-v-lockd-repair/closure-build/`. That directory
and both roots must be absent, so the wrapper cannot silently reuse an earlier
attempt. Use `/tmp/vpr.Sy3sPU/os` as cwd and the exact argv below only after a
fresh job/cache/local-daemon check and lead release.

A read-only dry run against the accepted clone and fresh cache TTL listed 47
derivations to build and 13 small paths to fetch. The plan includes both exact
6.12.122 kernel derivations, builtin and external ZFS providers, module trees,
initrds and the two expected toplevel derivations. It did not launch a build.

```bash
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/build-closures.sh \
  /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/accepted-inputs.json
```

```bash
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/run-vm-batch.sh \
  /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/accepted-inputs.json all
```

Run the new-head closure batch only after fresh exact job/cache checks. Use
`nix build --dry-run --no-write-lock-file --option allow-import-from-derivation false --option narinfo-cache-negative-ttl 0`
on both exact `ci-toplevel-kernel-6_12_122-r1` installables from the detached
reviewed clone. Prefer `--max-jobs 0` with attempt-owned links for available
signed paths. Use two 12-core slots and `--out-link "$roots/toplevel"` only for
the local compile fallback with suitable capacity. Record both actual link
paths, matched drv/path pairs, and the fresh exact cache and ABI results in
this record. Root the fixed-output archive before any authorized local
build. Fingerprint both repaired closure payloads before guest tests so a
later signed comparison keeps its own exact provenance.

### Livepatch discovery passed

Repaired-head run `49432037123` attempt 1 and discovery job `152159359449`
passed at exact OS head `78f9de38f373ee729a2f54e35d753974e79d98f1`. Artifact
`16828443787` records push range
`e45fff3c7085e992a370f3afac89a5315f411485..78f9de38f373ee729a2f54e35d753974e79d98f1`
and the one changed path `os/packages/linux/catalog/6.12.122.nix`, digest
`bd9db2b2e125c1471c8c8d9a2a0299026b205c9fdd64116157dcab93e509f74a`.
Both selected and affected plans bind the repaired source revision and report
zero selected sets, zero planned rows and empty matrices. Their raw extracted
files and individual SHA-256 receipts are under
`artifacts/package-v-lockd-repair/livepatch-49432037123-1/`.
[GitHub artifact](https://github.com/vpsfreecz/vpsadminos/actions/runs/49432037123/artifacts/16828443787)

The first-candidate record follows for provenance.

Run `49362826952` attempt 1 and discovery job `151914336925` passed. Artifact
`16801885931` (`livepatch-plan-49362826952-1`) matched GitHub's ZIP SHA-256
`0b6012008ec91e99774132ebb46db23d8666986b517791c56b73e7afca5228e0`.
Its `range.json` recorded the push range
`4150aa5a9d529d190cbd6780fd080666b4f35110..e45fff3c7085e992a370f3afac89a5315f411485`
and source revision `e45fff3c7085e992a370f3afac89a5315f411485`. The two entries in
`changed-paths.nul` match that Git range byte for byte. They are
`os/packages/linux/available-kernels.nix` and
`os/packages/linux/catalog/6.12.122.nix`. The changed-path digest is
`7e69cbcec541176ce6b6c67c6dddb7f013c99d5bda5c9359432a44be5e99d509`.
`plan.json` and `affected-plan.json` both record zero selected sets at the
reviewed head. All three selected/affected matrices are empty. The full
unfiltered plan lists three sets. The verified archive and extracted evidence
are under `artifacts/package-v-e45fff3-local1/`.
[GitHub artifact](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826952/artifacts/16801885931)

### Ordinary CI attempt 1 failed fetching the Linux archive

Exact OS head `e45fff3c7085e992a370f3afac89a5315f411485`, run `49362826700`
attempt 1, job `151914336940` on `gh-runner3.int.vpsadminos.org`. Step 12,
`Build toplevel closure` (`make OUTPUT=ci-toplevel toplevel`), exited 2.
The seven preceding product checks passed, including ZFS package parity.
Cache copy, profile generation and VM job `151962759511` were skipped.
GitHub lists zero artifacts. The full job log is retained at
`artifacts/package-v-e45fff3-local1/job-151914336940.log`.
[GitHub job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826700/job/151914336940)

Log lines 328–364 identify the fixed-output archive derivation
`/nix/store/hjr63919m7bkrdk2laxi13a75gvyarch-36e5266936bce294612791d92b1b0c56ea85a8fe.tar.gz.drv`.
The canonical GitHub archive request returned HTTP 429 on all four attempts.
The fetcher reported `cannot download ... from any mirror`. The dependent
`ci-toplevel` derivation `sssjspp8ivl07qf9mbb2slmd0m1nd95f-…` then failed.
The runner log identifies the requested URL and the rate-limit response. It
does not identify which hop returned 429. This attempt never reached candidate
kernel compilation or a VM. There was no archive hash mismatch.

Exact staging `4150aa5a9d529d190cbd6780fd080666b4f35110` uses the same CI
job, kernel recipe and GitHub `fetchurl` route with its 6.12.121 source
`06c6191d104083b0d667f12bc3b7e9df20f2c397`. The candidate selects a new source
archive and flat hash through the existing route. Neither exact-baseline run
had finished its toplevel step at inspection. The staging run `49343406268`
was queued and the other push of the same head, `49340269023`, was in an
earlier check. A previous 6.12.121 staging push at a different head
(`606b161262f37582f61c52b2ba318cd79f4a90d4`) passed the same step. The failure
is specific to delivery of the candidate's new input on this runner. A pass
for the already published predecessor would exercise a different archive.
[Earlier staging job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49031889596/job/150817572089)

On aitherdev the failed job's expected fixed output
`/nix/store/k8drcr3rk1r7kwk1w1cmhlfj2id3wi50-36e5266936bce294612791d92b1b0c56ea85a8fe.tar.gz`
is valid and rooted. A fresh byte hash matches the reviewed
`sha256-e2kzGFV4guG7/1viL+xgmh6dpydgO0MnzAdlYcZQOeM=`. The public cache
returned 404 for this source path. Keep the existing local build and focused
runner fallback. A successful target matrix job publishes the same source
in its build-input closure. If target jobs also hit 429 and signed CI delivery
is still needed, use the normal authorized cache/runner path to make the exact
verified fixed-output archive available first, then retry only the affected jobs
with the same pin. Preserve and compare all attempts. No rerun or cache write
was performed in this diagnosis.

## CI from the reviewed feature push

Use only `event=push`, branch `2026-12-14-vpsadminos-kernel-update`, and the
full reviewed `head_sha` in `vpsfreecz/vpsadminos`. Use the numeric workflow
IDs below. Record the run ID, attempt and each selected job ID and conclusion.
The lead registers each exact run/attempt through `monitor_operation` and
verifies `executionOwner: runtime-ci` and durable registration. For job-level
evidence, list jobs by attempt so a retry cannot mask the earlier result.

```bash
repo=vpsfreecz/vpsadminos
branch=2026-12-14-vpsadminos-kernel-update
gh api --paginate "repos/$repo/actions/workflows/$workflow/runs?event=push&branch=$branch&head_sha=$head&per_page=100" \
  --jq '.workflow_runs[] | [.id,.run_attempt,.head_sha,.status,.conclusion,.html_url] | @tsv'
gh api --paginate "repos/$repo/actions/runs/$run/attempts/$attempt/jobs?per_page=100" \
  --jq '.jobs[] | [.id,.name,.status,.conclusion,.html_url] | @tsv'
gh api --allow-escape-sequences "repos/$repo/actions/jobs/$job/logs" \
  > "$evidence_dir/job-$job.log"
```

The jobs log endpoint returned the completed detection job while its run was
still active. Read the log into an evidence file. `gh run view --log` can
refuse all logs until the whole run ends. Job IDs come from the exact attempt.

| Workflow | Jobs and evidence |
| --- | --- |
| `166670010` Build all kernel versions | `Detect available kernel versions`, then exactly `Kernel 6.12.122 r1 (builtin-zfs)` and `Kernel 6.12.122 r1 (external-zfs)`. Require both target jobs successful including copy and profile generation. Read each `BUILD_OUT: /nix/store/...` from the job log and corroborate the checked-out SHA. The profiles are `${branch}-kernel-6.12.122-r1-builtin-zfs` and `${branch}-kernel-6.12.122-r1-external-zfs`. Delivery is through the signed Nix cache and profiles. [Workflow](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/.github/workflows/kernels.yml) |
| `162100852` CI | `Build OS and populate binary cache`, then `Run test suite` for ordinary `ci`. Confirm the `Source`, `Tree` and stable selector in `Run tests`. Accept completed focused successes by exact test/script and example in the job log. A successful ordinary push has no full VM-log upload. On failure or cancellation, select `os-test-logs-${run}-${attempt}-native` from this run's artifacts when present. It contains `test.log`, per-test `test-result.txt` and runner, console and shell logs when generated. An in-progress job's logs API returned HTTP 404 in a metadata probe. Use the native fallback if focused records are unavailable and only the broad CI tail would otherwise remain. [Workflow](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/.github/workflows/ci.yml) |
| `418457006` Livepatch qualification | `qualify / Discover livepatch qualification`. Inspect `livepatch-plan-${run}-${attempt}` and its `range.json`, `plan.json` and `affected-plan.json`. Expect the reviewed head and zero affected sets for the selector and new catalog entry. Investigate any different result against the actual push range. [Workflow](https://github.com/vpsfreecz/vpsadminos/blob/4150aa5a9d529d190cbd6780fd080666b4f35110/.github/workflows/livepatch.yml) |

Use `gh api --paginate "repos/$repo/actions/runs/$run/artifacts?per_page=100"`
for artifact names, IDs and expiry and `gh run download "$run" -R "$repo"
-n "$artifact" -D "$evidence_dir"` for the exact artifact. Preserve relevant
failure logs and explain the first failure before accepting a retry. Record
retained rows, broad CI and livepatch status separately if they are still active.

## Signed target closures

### External matrix publication passed, with three NAR differences

External job `151914596483` in run `49362826894` attempt 1 checked out
`e45fff3c7085e992a370f3afac89a5315f411485`. The build, cache copy, and profile
`2026-12-14-vpsadminos-kernel-update-kernel-6.12.122-r1-external-zfs` all passed.
The logged `BUILD_OUT` was the expected
`/nix/store/j5s88mvrmkh84c3v1ll0rf6qskx7m5hz-vpsadminos-system-vpsadminos-26.11.git.e45fff3`.
The published Deriver is `02347j20xvqp72dq7ax52w7ppi216brs-…drv`. Nix validated
the cache signature. The signed toplevel NarHash matches the local build.
[GitHub job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826894/job/151914596483)

The signed cache exposes all 799 paths in the local recursive closure.
References match on every path, and 796 paths match on NAR hash and size,
including the ZFS/SPL provider, assembled module tree and generated config.
The plain boot kernel, its dev output and the external initrd have different
NAR hashes at identical store paths. Raw job, narinfo, closure JSON and the
comparison are retained under `artifacts/package-v-e45fff3-local1/`.

Verified the three published NARs against their signed NarHashes before
unpacking them into disposable scratch. The kernel recipe enables automated
module signing. Local and CI builds embed different X.509 certificates with
subject `Build time autogenerated kernel key`. The kernel dev `vmlinux` files
differ only in the 1,328-byte `system_certificate_list`. The ELF images
extracted from `bzImage` match byte for byte with that certificate region
zeroed for comparison. The other 4,899 file differences in the kernel output
are in-tree module signature records. Every unsigned module payload matches.
A representative module from each build verifies with the certificate
embedded in that build's kernel.

Both initrds have the same 584 CPIO members. The 69 changed members are
compressed kernel modules with equivalent unsigned payloads. Member metadata
also matches apart from the size of those compressed modules. The external
ZFS/SPL provider is byte-identical. This explains the full external closure
comparison. Retain the native test results as evidence for the locally built
kernel and matching module set, with the per-build signatures recorded as a
delivery difference.

### Builtin matrix publication passed and both signed closures are ready

Matrix run `49362826894` attempt 1 finished successfully. Builtin job
`151914596742` checked out `e45fff3c7085e992a370f3afac89a5315f411485`, built the
expected `BUILD_OUT`, copied its closure and inputs to the cache, and added
profile `2026-12-14-vpsadminos-kernel-update-kernel-6.12.122-r1-builtin-zfs`.
The logged output was
`/nix/store/nssn6h9jfrxpi5rdjy34g7jkc4szwcrw-vpsadminos-system-vpsadminos-26.11.git.e45fff3`.
The published Deriver is `paljavs1vr9mmg6x9jhicsg4h7x534az-…drv`. The signed
toplevel NarHash equals the local `sha256-MVcPOmn9PbjC7pTlS6srDAZSxiIK4kdQT0Lrmqri6rY=`.
Nix recursively verified cache signatures on all 814 distinct paths across
both targets. The successful job and full recursive receipts are preserved
under `artifacts/package-v-e45fff3-local1/`.
[GitHub job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826894/job/151914596742)

All 803 builtin closure paths and references agree with the rooted local
build. Six NARs differ. The plain kernel and dev path have the same local
and published hash pairs already inspected for the external closure. The
other four published NARs were verified against their signed NarHashes before
inspection. Their path types and NAR executable bits match the local outputs.

| Builtin-only differing output | Comparison result |
| --- | --- |
| Integrated kernel dev | `vmlinux` differs only in the 1,328-byte autogenerated certificate list. All other dev files match, including `.config` and `Module.symvers`. |
| Integrated boot kernel | The ELF payloads extracted from `bzImage` match with the certificate list zeroed for comparison. All 4,899 differing in-tree modules have identical unsigned payloads. A representative module signature from each build verifies with its own compiled-in certificate. |
| Initrd | All 584 CPIO member paths agree. All 69 differing members are compressed modules with identical unsigned payloads. Member metadata matches apart from compressed module sizes. |
| Builtin ZFS configure output | Eight files differ, all generated Makefiles, configure logs or `config.status`. The changes are 64 versus 48 detected CPUs/test jobs, the recorded build-host kernel banner, and ordering of identical parallel probe-log lines. `zfs_config.h` is byte-identical. |

The signed closures have executable payloads equivalent to the local builds
under these comparisons. Preserve the boot result with the actual locally
booted payload and its own module signatures. The independent native VM
operation still supplies the focused runtime evidence.

Run from the clean reviewed checkout without `VPSADMINOS_CONFIG`, `NIX_PATH`,
input overrides, stage overrides or `os/configs/local.nix`. Match exact output
derivations and paths to the two matrix jobs. Use Package O's result from
`tools/test-ci-kernel-inputs.nix` for the per-mode roles. Preserve the plan,
roles, and the cache's NarHash, Deriver and signature along with each job URL.

```bash
cache=https://cache.vpsadminos.org
for attr in ci-toplevel-kernel-6_12_122-r1{,-external-zfs}; do
  drv=$(nix eval --no-write-lock-file --raw ".#$attr.drvPath")
  out=$(nix eval --no-write-lock-file --raw ".#$attr.outPath")
  printf '%s\t%s\t%s\n' "$attr" "$drv" "$out"
  # Match $out against the logged BUILD_OUT before using the cache.
  cache_name=${out##*/}
  curl -fsS "$cache/${cache_name%%-*}.narinfo"
  nix store verify --store "$cache" --no-contents --sigs-needed 1 "$out"
  nix path-info --store "$cache" --recursive --json "$out" > "$evidence_dir/$attr-closure.json"
  nix build --dry-run --no-write-lock-file --option narinfo-cache-negative-ttl 0 ".#$attr"
  nix build --max-jobs 0 --no-write-lock-file --out-link "$root_dir/$attr" ".#$attr"
  nix-store --query --roots "$out"
done
```

After the target rows finish, compare each logged `BUILD_OUT` and profile
publication to the corresponding signed store path and Deriver. Compare
`narHash` for the two toplevels and the retained build-input and boot payload
paths in `local-key-payloads-path-info.json` against the matching published
closure entries. Use `nix path-info --json --json-format 1 --store "$cache"`
for the same SRI encoding as the local receipt. Record any path or NarHash
divergence before combining local runtime proof with CI delivery proof. The
read-only signature and metadata commands worked on a previously published
6.12.121 closure while testing the evidence path. Both 6.12.122 cache entries
still returned HTTP 404 in the last active-build check.

Compare each root's real path to `$out`. Resolve `kernel-dev`,
`kernel-for-builtins-config-dev` and all `kernel-build-inputs/` links against the
evaluated roles and closure. Record the selected nixpkgs, recipe, source, config,
compiler/binutils and ZFS output. Inspect the selected dev tree's
`lib/modules/6.12.122/build/{.config,Module.symvers}` with the generated config.
Builtin must show `CONFIG_ZFS=y`. External must use the module built against
that mode's `kernel-dev` and matching symbol versions. Compare its `modinfo`
provider path and vermagic to the selected external ZFS output and release.
Use the running system's expected release, `6.12.122`, in the host-side
`modinfo` query. The external ABI check can use the built file directly.

```bash
set -euo pipefail
release=6.12.122
builtin=/nix/store/nssn6h9jfrxpi5rdjy34g7jkc4szwcrw-vpsadminos-system-vpsadminos-26.11.git.e45fff3
external=/nix/store/j5s88mvrmkh84c3v1ll0rf6qskx7m5hz-vpsadminos-system-vpsadminos-26.11.git.e45fff3
provider=/nix/store/azy14ikphsvzyrns9vmmg94nvvbc6rnb-zfs-kernel-2.3-vpsadminos-6.12.122
builtin_dev=$builtin/kernel-dev/lib/modules/$release/build
external_dev=$external/kernel-dev/lib/modules/$release/build
grep -Fx CONFIG_ZFS=y "$builtin_dev/.config"
test "$(grep -cx CONFIG_ZFS=y "$external_dev/.config")" -eq 0
grep -Fx CONFIG_MODVERSIONS=y "$external_dev/.config"
module=$(modinfo -b "$external/kernel-modules" -k "$release" -n zfs)
module=$(readlink -f -- "$module")
case "$module" in "$provider"/*) ;; *) exit 1 ;; esac
vermagic=$(modinfo -F vermagic "$module")
test "${vermagic%% *}" = "$release"
printf '%s\n' "$module" "$vermagic"
modprobe --show-modversions "$module" > "$evidence_dir/external-zfs-modversions.txt"
# ZFS can also import symbols from its own SPL or other peer modules.
# Compare all imports supplied by the kernel's Module.symvers.
awk 'NR == FNR { crc[$2] = tolower($1); next }
     $2 in crc { ++matched; if (tolower($1) != crc[$2]) { print; ++mismatch } }
     END { printf "Kernel symbol CRCs matched for %d imports\n", matched - mismatch
           exit (matched == 0 || mismatch != 0) }' \
  "$external_dev/Module.symvers" "$evidence_dir/external-zfs-modversions.txt"
```

Inspect cache misses against the exact `.drv` and published cache state before
any local compilation. Module assembly and fixed-output source fetches are
separate derivations. Record any authorized local kernel-build exception in
`state.md` and the affected evidence before proceeding.

## Local closure fallback when CI is queued

Before committing capacity, refresh both exact matrix rows, the ordinary CI
build step, signed cache availability and local Nix work for the same `.drv`
paths. Job status is per row. The matrix can remain queued even when the needed
rows have finished. The ordinary `ci-toplevel` can warm the shared builtin
kernel inputs without producing either matrix toplevel. Prefer substitution
for published paths and CI for an actively building target. If both remain
queued behind unrelated work and a fresh dry run shows neither is available,
the lead can release one local build batch for the missing target outputs.
Check again immediately before launch and record the choice. If CI starts
after launch, tell the lead which exact jobs and local builds now overlap.

Use the reviewed checkout and both locked installables in one `nix build` so
the daemon resolves shared dependencies once. The direct entry point avoids
the default developer shell's Bundler install and `.gems` writes. This is
the same flake target as `make OUTPUT=… toplevel` with an attempt-owned output
prefix. Two concurrent `make` invocations would share `os/result/toplevel`.
Use two Nix build slots with 12 cores each as the initial ceiling on aitherdev.
Use one slot or reduce cores for current CPU, RAM or storage pressure. At
planning time the host exposed 64 CPUs, roughly 65 GiB available memory and
241 GiB free on the store filesystem, with other QEMU work active. Recheck
actual host and Nix daemon capacity before release. Budget up to two hours for
the cold pair as a planning estimate. The recent cached 6.12.121 target jobs
built in under 90 seconds once scheduled and do not measure a cold compile.
Update the estimate from the observed plan and progress. Silence alone does
not establish a failure or a timeout.

```bash
set -euo pipefail
head=e45fff3c7085e992a370f3afac89a5315f411485
test "$(git rev-parse HEAD)" = "$head"
test -z "$(git --no-optional-locks status --porcelain --untracked-files=normal)"
test ! -e os/configs/local.nix
unset VPSADMINOS_CONFIG NIX_PATH TEST_RUNNER_SOURCE_INFO
session=/home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update
evidence_dir=$session/artifacts/package-v-e45fff3-local1
root_dir=$session/gcroots/package-v-e45fff3-local1
attrs=(.#ci-toplevel-kernel-6_12_122-r1 .#ci-toplevel-kernel-6_12_122-r1-external-zfs)
nix build --no-write-lock-file --max-jobs 2 --cores 12 \
  --option allow-import-from-derivation false \
  --option narinfo-cache-negative-ttl 0 --out-link "$root_dir/toplevel" \
  --print-build-logs --print-out-paths "${attrs[@]}" \
  2>&1 | tee "$evidence_dir/closures.log"
```

If one output needs the fallback, keep only its installable in `attrs` and
substitute the other under its own root. Enumerate the actual `toplevel*`
links after the build, map their resolved paths to the evaluated modes, and
verify each with `nix-store --query --roots`. Inventory both toplevels and
their retained kernel/dev/config/ZFS closures. Use the same mode, ABI and
guest checks on these outputs. The local receipt records local build or
substitution status and makes VM work possible while CI is queued. Record
CI profile generation and cache signature evidence separately when published.
Escalate a conflict between that pending evidence and the promotion gate.

## Focused guest results

| Exact runner selector | Evidence to retain |
| --- | --- |
| `zfs/boot-modes` | Both `builtin_zfs` and `external_zfs` pass their own boot and payload example. Builtin has `CONFIG_ZFS=y` and no loadable ZFS module. External resolves `modinfo` into the selected package and has ZFS loaded. Both preserve the known payload through snapshot, clone, rollback and send/receive. |
| `kernel/module-autoload` | Stable guests `autoload_enabled` and `autoload_disabled` boot and exercise the paired allow/block probes, wrapper logs, explicit host `modprobe` and runtime toggle. |
| `osctl/nfs-cancellation` | Fixture asserts `uname -r` and the exact catalog Linux source revision before its examples. Require passing NFSv3/v4, private mount teardown, legacy NLM shutdown and forced stop/restart coverage. |
| `kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2` | Require the `stable native CPU affinity` example group, including raw `amd64` and `386` probes. Its stable machine asserts the release and booted source revision. The script also runs generic quota/cpuset fixtures on unstable. |

### Repaired exact-head native batch passed

The lead-owned command ran once from the clean detached
`/tmp/vpr.Sy3sPU/os` clone and completed at 2026-12-15 05:08:24+01:00:

```bash
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/run-vm-batch.sh \
  /home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-lockd-repair/accepted-inputs.json all
```

The launcher SHA-256 is
`7362a8e6536480ff938ef79d66e2d73d3cbdad5bdcae7bef61145abab1604a42`
and the accepted-input receipt SHA-256 is
`489e5ef898cd52b46a8cdcbd4acba8881b3660079223c1088efa35e6519c4332`.
`batch.exit` records `fullNfs=0` and `secondary=0`; control, full-nfs and
related each record `runner.exit=0` and `evidence.exit=0`. The control also
records `identity-matched=true`. No `run-vm-batch`, test-runner or QEMU
process remained after completion.

| Selection | Exact result |
| --- | --- |
| Connected NFSv3 control | 1/1 passed in 140.47 seconds. The supervised waiter acquired 30.69 seconds after holder release began, excluded the first peer while held, relinquished, and allowed that peer to reacquire. |
| Unchanged `osctl/nfs-cancellation` | 66/66 passed in 6,365.21 seconds. The repaired NFSv3 remote-lock cancellation example passed in 46.76 seconds. All four 25-cycle stress cases for NFS 4.2, 4.1, 3 and 4.0 passed. |
| CPU view | 165/165 passed, including all stable native `amd64` and compat `386` short-buffer affinity cases 156–165. |
| Module autoload | 16/16 passed across enabled and disabled stable guests, including paired block/allow probes and the runtime toggle. |
| ZFS boot modes | 2/2 passed. External provenance resolved to `/nix/store/iy869435prsdghlwq7gjzq79mn1j5fyi-zfs-kernel-2.3-vpsadminos-6.12.122`; builtin reported `CONFIG_ZFS=y` with no loadable ZFS module. Both completed their data operations and cleanup. |

There are eight unambiguous guest launches. Every retained machine log has
exactly one `ACTION: qemu-launch`, one `ACTION: qemu_exit`, one
`BOOT_MODE: direct` and one `STATUS: 0`. Seven stable-kernel boot receipts
bind OS `78f9de38f373ee729a2f54e35d753974e79d98f1`, clean revision state,
Linux `94dbb72c4b3a0c0dff5062e710206b688087d0ad` and release `6.12.122`.
Builtin-mode guests launched
`/nix/store/6j5b13lvk07cqgg17jav9hqp250dcz3s-linux-6.12.122/bzImage` with
config `/nix/store/dxwlwcg30nj6xb9ck0i67h1vadxw4jgj-linux-config-6.12.122`;
the external ZFS guest launched
`/nix/store/pcnmdli3x4c58pg6nlga04dfwlh9w3g6-linux-6.12.122/bzImage` with
config `/nix/store/jw18cpayp33m810qsscjir1rjlyddncd-linux-config-6.12.122`.
The auxiliary CPU-view cgv2 guest binds the same OS head to independently
pinned kernel
`/nix/store/nr7jr8kcd14dxvv88scgx6m7ffkxrz5y-linux-6.18.49/bzImage`, source
`a770f5086fc500ca258852aea1cb3e209a342d2b`, release `6.18.49` and config
`/nix/store/ypjdffqvz8fj1lv5da84b7l3flaq44v3-linux-config-6.18.49`. Each
`machine-payloads.json` preserves the evaluated kernel, initrd, toplevel and
squashfs used by that launch.

The diagnostic-only connected control used wrapper source SHA-256
`e14eb8f1baef03c6280fa2f32421193d6e959ec2aae28c2e551eda9f11bb2715`.
The runner logged original fixture script SHA-256 `8c4439b5...` and generated
test-only overlay SHA-256 `d652a193...`. The evidence binds the distinct tmpfs
export at device `0:18`, inode `1436`. The intact trace shows the original
`.22` holder, two `.21` contended LOCK attempts returning `-11` without
`FL_SLEEP`, `.22` UNLOCK, the same supervised `.21` client acquiring on its
poll, a fresh `.22` attempt denied while `.21` held, `.21` UNLOCK, then `.22`
reacquisition and UNLOCK. `/proc/locks` snapshots corroborate the holder
transition and final cleanup. All four per-CPU snapshots report zero overrun,
commit overrun and dropped events. Changing lockd owners/pointers across the
poll is expected; peer, exported inode, whole-file range and request ordering
establish the handoff.

`artifacts/package-v-lockd-repair/all/SHA256SUMS` covers all 93 retained
regular evidence files and verifies cleanly; its own SHA-256 is
`d9c3439132e99bea6181b9f84977ae813661632da981e8c268b344ebdaf79ceb`.
The two signed-closure wrapper failures recorded above remain distinct:
the first stopped only on the unsupported legacy `--recursive` flag after a
successful copy, and the second stopped on local DB trust metadata after
validating all 814 requisites. Neither reached roots or ABI; the later
no-copy resume supplied the accepted roots and receipts.

The exact signed roots, Linux source root, `/tmp/vpr.Sy3sPU` scratch clone and
all batch evidence remain retained. No cleanup, ref, CI, source, merge or
integration mutation was performed during result collection.

### Ordinary CI failure reproduced on the staging parent

[Feature run 49432037012, attempt 1][repaired-ordinary] checked out OS
`78f9de38f373ee729a2f54e35d753974e79d98f1`, tree
`ef84f92018dcf966693763a020b800eb6ae595d7`. Build OS job `152159359599` passed
its preliminary checks, toplevel build, cache copy and profile steps. Suite
job `152199010203` finished at 04:30:23 UTC on 2026-12-15. `Run tests` and
`Evaluate test results` both exited 1. Upload, summary and cleanup succeeded.
The [native artifact 16843752237][repaired-ordinary-artifact] records 299
scripts across 107 tests, with 106 expected successes and one terminal
`unexpected_failure`. The [exact staging parent control][staging-arch-control]
ran the same 299 scripts. All 107 terminal test-result files match by test
and content between the two runs.

| Signature | Feature run on 6.12.122 | Staging control on 6.12.121 |
| --- | --- | --- |
| `incus/arch#latest` | Script succeeded in 215.78 seconds. The runner rejected the success under `expectFailure = true`. | Run `49343406268/1`, suite job `151997754071`, at OS `4150aa5a9d529d190cbd6780fd080666b4f35110`. The same script succeeded in 158.16 seconds and triggered the same expectation mismatch. |
| `driver/rspec#script-attempts` | The fixture deliberately raises `intentional first failure` on attempt 1. The configured attempt 2 passed and the test finished `expected_success`. | Same exception and successful retry, with the same test-runner store path. |

Both Incus guests installed cowsql `1.15.9-2` and Incus `7.7.0-1`. Both
reported the nested container running and recorded exit 0 from
`incus exec i1 -- true`. The feature's first package install attempt hit
slow mirror downloads, then recovered through the existing setup retry.
Guest readiness probes and best-effort cleanup account for the other
nonzero shell statuses in the Incus logs. The runner logs and recorded
machine outcomes establish that Incus exercised its expected behavior on
both kernels. The workflow, lock file, test sources and runner sources are
identical across the feature and exact parent. The earlier nearby staging
run `49331870393/1` at `e1ef62c3c9bdf27148125f480481d7f3654c042f` also
failed, but its suite job `151835863849` has a lost-runner-communication
annotation and no artifact or terminal test result.

The feature's broad run independently passed the complete NFS cancellation
suite, including the NFSv3 remote-lock case in 39.10 seconds. Its guest log
records the repaired builtin `bzImage`, release `6.12.122` and exact Linux
source `94dbb72c4b3a0c0dff5062e710206b688087d0ad`. CPU-view cgroups v2,
module autoload and both ZFS boot modes also passed. The signed target
closures, ABI receipts and lead-owned focused batch above retain their
original result and provenance.

Fresh remote staging was
`fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea` on 2026-12-15 at 10:23+01:00.
Relative to the exact parent it contains two changes. `2d722392f` removes
only the unused 6.12.117 catalog entry and leaves the stable and unstable
selectors intact. No active test or workflow selects 6.12.117.
`fb66b3bf7` removes only the Arch expected-failure flag and
its explanatory comments. The test body, shared fixture and guest setup are
identical, and the runner now expects that script to pass by default.
[New staging run 49506387850/1][staging-arch-refresh] was in Build OS job
`152409545782`, with no suite result at the read.

This terminal failure adds no feature-specific merge blocker. Before reusing
the costly native evidence on the refreshed branch, compare the final patch,
selected Linux source and configuration, relevant fixtures, and evaluated
kernel and module payloads. Treat any revision-bearing toplevel change as a
new identity and keep the original signed closure receipt on its tested SHA.
Require the final-head quick checks and lead-owned review. If positive proof
of the corrected Arch expectation is needed, use the existing newer run or
the single `incus/arch#latest` selector on the relevant revision. Require
`expected_success`, the intended guest payload and exit 0 from the nested
command. Resolve any newly relevant failure or changed payload before
promotion.

Retained downloads are under `artifacts/ci-49432037012-1/{feature,staging-4150aa5}/`.
The staging download is artifact `16818507735`. The 19-file
[`SHA256SUMS`](artifacts/ci-49432037012-1/SHA256SUMS) checks the selected
runner, machine and result receipts. Its SHA-256 is
`d661cfa1844ed233359cf20860c8ba0cf968fbaaf26f22696a17a9386c7dbddc`.

[repaired-ordinary]: https://github.com/vpsfreecz/vpsadminos/actions/runs/49432037012/job/152199010203
[repaired-ordinary-artifact]: https://github.com/vpsfreecz/vpsadminos/actions/runs/49432037012/artifacts/16843752237
[staging-arch-control]: https://github.com/vpsfreecz/vpsadminos/actions/runs/49343406268/job/151997754071
[staging-arch-refresh]: https://github.com/vpsfreecz/vpsadminos/actions/runs/49506387850

Record successful test/script exit and required example lines. Tie ZFS and
autoload boot evidence to their evaluated guest outputs as well as the tested
SHA. In retained native logs, use each `<machine>-log.log` `qemu-launch` record
of kernel, system, initrd and squashfs with the console/shell boot. Cross-check
`config.json` while the preparation roots are live. Compare each kernel
path to the selected `kernelOut` and each launched system's
`etc/vpsadminos/security-evidence.json` to the reviewed SHA and Linux source.
The direct-boot config selects the image passed to QEMU. Also retain available
guest `uname -r` and `/run/booted-system/etc/vpsadminos/security-evidence.json`
assertions and ZFS provenance. Treat absent or ambiguous focused proof as a gap.

## One native fallback batch

Once both target closures are rooted from the signed cache or the approved
local build, use this batch for missing focused VM evidence. Drop cases with
sufficient CI evidence from the same head and inputs. A quoted brace glob is
one positional argument matched by
`File.fnmatch?` with `FNM_EXTGLOB`. Multiple positional test names and regex
alternation do not select a batch. Use `#script` for a named script and `#*`
for all scripts of a multi-script parent. Check `ls` against the intended list.

The prepared clone is `/tmp/vp.SrJ9Yd/os`, with state at `/tmp/vp.SrJ9Yd/vm`.
It was fetched over SSH with `git clone --revision=<reviewed-sha> --depth=1`
and verified to have a detached HEAD with no branch or remote-tracking refs.
Recheck HEAD, tree, lock and snapshot cleanliness before launch. The owned
clone keeps the wrapper's `result/test-runner`
root in the disposable checkout. Current runner code already captures
`TEST_RUNNER_SOURCE_INFO` with a private Git index and binds it to the matching
OS snapshot. No `.git-revision` file or blanket config override is needed.
Use the locked flake's runner and test dependencies. Clear any inherited local
source, unstable, stage, proxy-exec or `VPSADMINOS_CONFIG` overrides.
Inspect the native prebuild log for an unexpected kernel compile. The stable
outputs should already be available and the affinity script's auxiliary
unstable kernel should substitute at its existing pin.

```bash
set -euo pipefail
scratch=/tmp/vp.SrJ9Yd
evidence_dir=/home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-vpsadminos-kernel-update/artifacts/package-v-e45fff3-local1
test "$(git rev-parse HEAD)" = e45fff3c7085e992a370f3afac89a5315f411485
test "$(git rev-parse 'HEAD^{tree}')" = ccec7f3120a4bc5b3b5c3db20a82de4f56650742
test "$(git rev-parse HEAD:flake.lock)" = 259a3b8caed4aa78eea904d1df3c920fc0694869
test -z "$(git --no-optional-locks status --porcelain --untracked-files=all --ignored)"
unset VPSADMINOS_CONFIG NIX_PATH TEST_RUNNER_SOURCE_INFO VPSADMINOS_LOCAL_KERNEL_STAGE \
  VPSADMINOS_LOCAL_ZFS_STAGE VPSADMINOS_ENABLE_SCHED_PROXY_EXEC_TEST
export NIX_CONFIG="${NIX_CONFIG:+$NIX_CONFIG$'\n'}max-jobs = 2"$'\n''cores = 12'
selectors=(zfs/boot-modes kernel/module-autoload osctl/nfs-cancellation
  'kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2')
pattern=$(IFS=,; printf '{%s}' "${selectors[*]}")
./test-runner.sh ls --test-config tests/test-configs/ci.nix -t ci -- "$pattern" \
  | tee "$evidence_dir/selection.log"
diff -u <(printf '%s\n' "${selectors[@]}" | LC_ALL=C sort) \
  <(LC_ALL=C sort "$evidence_dir/selection.log")
./test-runner.sh test --test-config tests/test-configs/ci.nix -t ci \
  --prebuild --fresh --jobs 1 --state-dir "$scratch/vm" -- "$pattern" \
  2>&1 | tee "$evidence_dir/test.log"
```

Use `/tmp/vp.SrJ9Yd/os` as the monitor's canonical cwd. With a single gap,
pass its exact selector directly. Use `--jobs 1` for the aitherdev
fallback while keeping the ordinary CI test configuration, prebuild, clean
disks, guest topologies and assertions. A prior ordinary CI run had about
85 minutes of NFS runtime and 14 minutes for the affinity script. Recheck
`/dev/kvm` access, x86_64 hardware acceleration, headroom in memory and
`/dev/shm`, and free space in `/tmp` and the store before launch. The preparation
host `aitherdev` exposed read/write `/dev/kvm`, `svm`, 48 GiB free `/dev/shm`
and the configured signed vpsAdminOS substituter. Module autoload also needs
normal guest networking and the fixture's container image repository.

Use one fresh verification utility under the monitor skill for a released
local batch. Supply exact command, canonical cwd, SHA and input identity and
expected logs. Use the validated current package's verification watcher and
keep the parent active for native-only observation. Prepare `$evidence_dir`
under this session's ignored raw evidence directory and `$root_dir` under
`gcroots/<attempt>` with unique absent link paths. The runner roots source,
prebuilt configurations and their closures through execution and teardown.
Capture required machine identities while the prebuild roots are live. If an
output is needed after that, register its own root with
`nix-store --realise --add-root "$owned_root" "$output"` and verify the link and
root registration before relying on it. Inventory owned store/root/state paths
and machine. Remove disposable data only after evidence capture and confirmed
VM/process teardown, when further diagnosis or reuse no longer needs it.
