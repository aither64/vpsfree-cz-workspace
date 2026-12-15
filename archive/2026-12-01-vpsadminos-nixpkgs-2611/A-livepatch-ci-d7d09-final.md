# A: exact d7 livepatch run terminal acceptance evidence

**Existing run48724004987/attempt1: successful; final read-only acceptance reader
PASS0, consumed once.** Prepared for lead acceptance. No CI rerun, dispatch,
source edit, evaluator/store query, build/VM action or publication occurred in
this evidence pass. Reader1/reader2 remain failed history with original bytes.

## Run, source and workflow binding

[Livepatch qualification run48724004987/1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48724004987)
is workflow418457006/run195, event push, branch
2026-12-01-vpsadminos-nixpkgs-2611-final. It started2026-12-11T05:53:01Z and
terminal metadata updated07:17:42Z: completed/success. Caller
.github/workflows/livepatch-qualification.yml and referenced reusable
.github/workflows/livepatch.yml both bind exact
`d7d09a01cf08970746eccdf9c5a25dbd127bfbaa`.

Held source tree `ef7b4eae2c3bede28fe5c2c5c6c78757d1df5fbe`, index
`4bce9d2a6e31ab1747257da4a604e0727e03b6522e369b26d7b98b7eb324c1e0`
and clean source/root guards are reused from the admitted immutable proof,
not freshly queried. Canonical sourceHead/revision, clean flag, root roles,
whole lock, final-zfs terminal/source/input-proof bindings all match. Three
explicitly admitted receipts were verified before collision-refusing byte-copy
and destination rehash; no fourth external receipt or reconstruction was used.
Original16-ref/three-root snapshots remain snapshots, not a new remote-state
or root-validity query. Current CI source/plan/capture binding is independent.

Root lock SHA256
`e32b2eeaa43a35fa1e0c40e22ef24fdcd3333f1d4975b34fb848a235dc102354`.
Canonical plan79,709B SHA256
`71705d84a4b8ca865bb53878ec149c5f7499b2fe8cda74536235ebde4e135fea`;
capture98,646B SHA256
`319ccc81fffc2529827e55d12dd638fb7d0690c93907988c37008c13201dea8b`.
All44 verification receipts name these exact bytes. Discovery149777257314,
capture149781631947 and final count-closure149813435016 succeeded.

48 jobs close as47 success, zero failures, and one explained ordinary matrix
placeholder skip.47 artifacts close as plan+capture+consolidated results and
44 individual row artifacts. Only the three necessary archives were originally
downloaded; their exact API transport digests/sizes matched. No44 duplicate
row-artifact downloads or job-log downloads were needed. All later readers used
those retained files, with no new API/download/source/Git/root/store queries.

## Strict capture, inspection and native admission

Canonical discovery selects3 sets,9 members and44 rows. Capture contains9 unique
members. The exact nine matrix identities and emitted inspection mappings pass,
including raw manifest, expected-inspection, inspection, module content, target,
source/lock and closure bindings. The seven retained historical identity/fixed
audit/producer-NAR-size/requisite oracles pass. Per-realization build-log evidence
stays distinct from stable product identity.

Both inspection representations remain intact: the richer declaration in the
admitted matrix bytes and the exact physical expected-inspection JSON bytes in
capture.zip. The explicit mapping binds its exact10 keys, raw SHA/audit, ordered
physical function projection with annotations validated and retained, all five
shared fields, module/target signature/vermagic and exact framework/guard/carrier
projection. Neither representation replaces or normalizes the other. The actual
inspection/nonreplacement/additive closure checks remain strict.

The9 producer dump records and246-path local/public cache set are exact:
recorded/audit/local/public requisite sets match; current NAR hashes, sizes and
references match across the captured local/public metadata. Each producer's
serialized NAR matches its recorded metadata and all7 historical producer NAR
oracles. The existing CI job also reported success for publish/signature/cache
proof. This is inspection of its existing data, not a new local store query or
new recursive content verification.

| Release | Producer derivation | Producer output | Captured target | Producer NAR SHA256 |
| --- | --- | --- | --- | --- |
| 6.12.113.1 | `/nix/store/ank6c82xxvd634xy5blnicq4cfm8r64w-lp_612113_1_dd8ed0bd9a66-1.drv` | `/nix/store/j26pbzfn6jq8qlnkpkf4h5x9b9r1k79w-lp_612113_1_dd8ed0bd9a66-1` | `configured-6-12-113-70ed6a3d5674` | `cd8be61305d36fb1cac63422d4d0cec3758950e7b70658c71c2df1b63b17a66d` |
| 6.12.113.2 | `/nix/store/g19rxjdh9bfczwqkbb3qqxj6sqs3xfmm-lp_612113_2_01b0ba168b43-1.drv` | `/nix/store/lyz2x5h5ghznn166g46cxsjlgcsbk88c-lp_612113_2_01b0ba168b43-1` | `configured-6-12-113-70ed6a3d5674` | `2f9f951f020c8e65a3a37317d7a5df94630a75d6d1ff67dbed34e2d1a463b6ef` |
| 6.12.113.3 | `/nix/store/4glc9lsi8kw73kfik9hln4mbr3hzpf7c-lp_612113_3_5d9a3c7da418-1.drv` | `/nix/store/b51jsr50h7sggl43r4h4diacw2pc18lf-lp_612113_3_5d9a3c7da418-1` | `configured-6-12-113-70ed6a3d5674` | `b3c49a808ff00a7cceb9b366daa0c5f6aede89d59d75d5dcc7afa9f977fe74ba` |
| 6.12.113.4 | `/nix/store/fvd7hgrym6isim12f6xwic3nj4csylwf-lp_612113_4_b01035f69d5c-1.drv` | `/nix/store/14qmbypx5vmr2frkjqfqdssj1c2vrsn4-lp_612113_4_b01035f69d5c-1` | `configured-6-12-113-70ed6a3d5674` | `d78808726ad288baf48103c0097fd9fd1698e1361636db7664bc4463b2a2fcd2` |
| 6.12.113.5 | `/nix/store/69rml1x1i4lfmrjr6hbrihcriqpibhx2-lp_612113_5_6cffa6ee58db-1.drv` | `/nix/store/0cwnxhw2faiv84azq5sxp8nqgilqyrgx-lp_612113_5_6cffa6ee58db-1` | `configured-6-12-113-70ed6a3d5674` | `b0e125b800fb5ff76934ff61c045788f5bae1d0f8dfaaadde6d91e30c71d02bc` |
| 6.12.113.6 | `/nix/store/f2y586dgzv31d90qkdb95rnrh5y4pcnw-lp_612113_6_ff1c350cd591-1.drv` | `/nix/store/7bc1jggpz2mxqxpyl11jwhjh4mqvflzn-lp_612113_6_ff1c350cd591-1` | `configured-6-12-113-70ed6a3d5674` | `7edc40a6378f7ae25a99bb4f9d0bbe6d09561042c3e4ee2122c5ff22a80c53d9` |
| 6.12.113.7 | `/nix/store/b36ji9bf4a9dgspmq0yhhvdkzkcr3ix1-lp_612113_7_9cda798b7e9e-1.drv` | `/nix/store/qsavsjpr23qdwdiyf2ck0gwk5i15prhi-lp_612113_7_9cda798b7e9e-1` | `configured-6-12-113-70ed6a3d5674` | `e496aea3098e5b55930261bde9f9d63c291d40bd23cf5110d3909b4606864657` |
| 6.12.120.1 | `/nix/store/ww7y3jykvhqqb6fpyi4hi0m80k1vm11j-lp_612120_1_eddd4be8d13a-1.drv` | `/nix/store/alvq1hpsdzbfxharqwjzzfl28cmf68yv-lp_612120_1_eddd4be8d13a-1` | `configured-6-12-120-11ccee8d3543` | `c2e7e93188a2dd8d1238b3122e2e5beac165dc7868d599d2d89ee345fe1da011` |
| 6.12.48.1 | `/nix/store/lazk4f3lrzdsfm824l0xc8c1wj764qpd-lp_61248_1_656651ab1bcb-2.drv` | `/nix/store/gppx41jl8gdjh92jnc0c9mbk575jfwwp-lp_61248_1_656651ab1bcb-2` | `configured-6-12-48-bd4972b63d10` | `21e93d5b385911abfc9c7f173ca5722270ea95b3f18b61e92a27e4d7074ccd1d` |

Key new/retained tip content and structured evidence hashes are:

| Field | 6.12.113.7 | 6.12.48.1 |
| --- | --- | --- |
| module | `/nix/store/qsavsjpr23qdwdiyf2ck0gwk5i15prhi-lp_612113_7_9cda798b7e9e-1/lib/modules/6.12.113/extra/lp_612113_7_9cda798b7e9e.ko` | `/nix/store/gppx41jl8gdjh92jnc0c9mbk575jfwwp-lp_61248_1_656651ab1bcb-2/lib/modules/6.12.48/extra/lp_61248_1_656651ab1bcb.ko` |
| moduleName | `lp_612113_7_9cda798b7e9e` | `lp_61248_1_656651ab1bcb` |
| inputDigest | `9cda798b7e9e2898d06ef8c9434aae630a492c90ec6bc0f3fa29a95bd8d8e206` | `656651ab1bcb9558b931b04858a71772db4c06af7b70c4251a289f2ba4a4375c` |
| moduleSha256 | `b1b5b85e35b48010608e36b98f78984a6dd67e2ea0d1dc493f0df6f0625b0847` | `84f9cbf85aeda142d79e5f3fdea98f051ed0b26b807fc9c61bc7b7cd0c1bed53` |
| manifestSha256 | `7d55b130cbecd25172865fae34535599dd8b04f3f453c49ea291b197151a7045` | `5b8e4adfc57736f0420b5779bc7ecb604e4a55762b240ef8c3f16aead3696c40` |
| inspectionSha256 | `899ee03ceaaf11a8dca8e215ec8b8db78b6d1cf7fc9e14bd2e1cfc38accd81e1` | `afff187ca31d9380c91bc9ff4b4a803589ee897e7a75a5f4f1a6ee3279ca28c2` |
| closureSha256 | `0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9` | `0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9` |
| vermagic | `6.12.113 SMP preempt mod_unload modversions` | `6.12.48 SMP preempt mod_unload modversions` |

All44 actual primary machine kernels match the admitted graph selected by exact
(kernelVersion,kernelBuildRevision). Retained113 and48 use revision2;120 uses
revision1. Dedicated set/fix factories explicitly enable exact admission, forcing
the planned revision and configured==captured target/producer/module/moduleName
and source equality before actual configuration/VM execution. The archived
primary kernel, verified immutable plan/capture and successful exact-head job
bind that already-inspected owning source path. Auxiliary machines are retained;
`nfs_client` is not treated as the primary or forced to have revision2.

| Set | Planned revision | AMD generic | AMD fix | Intel generic | Accepted total |
| --- | ---: | ---: | ---: | ---: | ---: |
| 6.12.113.7 | 2 | 4 | 18 | 4 | 26 |
| 6.12.48.1 | 2 | 4 | 1 | 4 | 9 |
| 6.12.120.1 | 1 | 4 | 1 | 4 | 9 |

Intel coverage is the four generic roles; the20 declared fix-oracle rows are
AMD-only. This is exactly the planned coverage, not an all-platform/all-hardware
claim.24 generic rows include six each of lifecycle, busy transition, aged
transition and failure recovery. Exact admitted x86_64/KVM/vendor records,
clean kernel health, ordered forward enable/nonreplacement/transition states,
reverse predecessor order, six busy dimensions and progress/cleanup, aging
checkpoints and all five refusal/restoration booleans pass.

Every fix receipt binds a unique planned oracle and its fix ID/platforms/test
adapter/validator path, exact schema, marker SHA and success fields. The TCP
request-socket validator's ordered members are captured moduleNames and its
release is the tip. Standard fix schemas use release members/tipRelease with
only their declared checkpoint/integrity/fixId fields. Retained48 NFSd's receipt
is intentionally progress-only with exact positive/order conditions and no
invented member/tip summary. Its owning validator accepted the single captured
marker identity. No optional-key fallback or guessed universal members type.

44 plan rows, matrix entries, consolidated/archived results, qualification jobs,
row artifacts and primary configs are unique and have the same exact row-ID
set.44 accepted/zero runner failures/zero validator rejects,44 exact verification
and config bindings, zero missing/extra/duplicate rows. Final count closure is
accepted=true/plannedRows44/receipts44. Raw archived and consolidated receipts
are equal; no input/member/progress ordering was repaired to obtain acceptance.

## Exact aging and ordinary-CI scope

| Set | AMD aging | Intel aging | Checkpoint interval/count |
| --- | --- | --- | --- |
| 6.12.113.7 | development-short, required/observed300s | development-short, required/observed300s | 60s /5 each |
| 6.12.120.1 | development-short, required/observed300s | development-short, required/observed300s | 60s /5 each |
| 6.12.48.1 | release, required/observed1800s | release, required/observed1800s | 60s /30 each |

The records retain developmentDwellSeconds300 and releaseDwellSeconds1800;
all exact plan-selected evidence classes and elapsed/progress conditions pass.
1800-second release aging is established here for retained48 only, and is not
established for113.7 or120.1. The raw reader acceptance residual sentence was
over-broad about48; its unchanged per-row agingEvidence and a separately bound
scope-note clarify these exact facts. No validation, artifact or result changed
and no reader rerun occurred for that prose clarification.

The sole skipped job149782906364 is
`qualify / Ordinary CI on ${{ matrix.tipRelease }}`, an unexpanded matrix
placeholder with no steps. Exact push range2e23a4b19..d7d09a01 changed only the
ordered NUL list packages/kernel/parity paths in this actual order:

1. os/modules/config/kernel.nix
2. os/packages/linux/packages.nix
3. tests/zfs-package-parity-check.nix

Its recorded SHA matches the bytes. Shared-input discovery selects all three
qualification sets; the separate affected-only plan has its complete schema
but every count zero, selectedSets0, dormant=true and empty releases/sets/rows/
coverage/matrix. Ordinary coverage has its exact five-key schema, decisions[],
workload include[], and exact normal reference: source/lock atd7/e32,
x86_64-linux, automatic load enabled, kernel6.12.121, no modules/null target.
No ordinary result exists. workload-selected-sets0 explains the placeholder
skip. **No retained-target ordinary workload coverage is claimed.**

## Terminal evidence and preserved stops

Reader3 ran once, exit0, stderr empty, no remaining operation. It hash-binds
all previous nine-member/seven-oracle/cache PASS receipts and all raw inputs,
then completes the full44-row per-schema/generic-role/config traversal and
terminal ordinary decision. Reader1's structural-inspection assumption failure
and reader2's universal fix-members assumption failure stay failed history.
The input-location preflight was unexecuted; only the explicitly admitted three
copies were added. No automatic serial correction followed a failed final read.

Evidence directory:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/livepatch-d7-48724004987-1`.

| Receipt | Bytes | SHA256 |
| --- | ---: | --- |
| `reader-3.acceptance.json` | 6820 | `80d2952a89a5ec88850051c4e725a9ca79947468a4a2c721aa75ba6d52996e9f` |
| `reader-3.consumption.json` | 12216 | `5aa036772b2d60bcf0742e7e0aa7b49181e11e25430634da4e0ea54874c82f97` |
| `reader-3.bindings.json` | 5928 | `358097136a707f8c0191d280a2ff802a2f009589c3961257029b4d370112439d` |
| `reader-3.rows.json` | 66379 | `71c3993fb030ee418c9498d0eefdaed23615b1d477b7389149e1925f5cce7308` |
| `reader-3.ordinary.json` | 1761 | `dd335e0fd1e10c7a97c90127670291b8626b1731696a03195b0971854d6fda85` |
| `reader-3.scope-note.json` | 2911 | `4c2af245e708f7aeef31bdccbe13cecd54e5f490f4e22938d6f7003496b55d9b` |
| `acceptance-reader-3.py` | 30244 | `ab8abb9d19c4e06e931643e39de656ae4ac73853a1f8068933b3bef699ad2e91` |
| `reader-3.stdout` | 6903 | `3eebcfb796c37a501e893a61238d26cce4390046b20545092f44940bec9dcb0b` |
| `reader-3.stderr` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `reader-3.exit` | 2 | `9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa` |
| `cache-source-evidence.json` | 222792 | `dc31724ecdfb94816950b8fc0fe5dee078822be67245c06683f6e932b709a3f9` |
| `admitted-inputs.json` | 2120 | `ba8e748bfbc9009ca1a09dea3a21b0d493c5472b790b3a7e8cb276c26be24349` |
| `internal-bindings.json` | 5959 | `fdd8b9fd5df21bdb95d0e2cce064d7fbd32bfb10c08aa56a5aeb61bde9d8dfc4` |
| `reader-2.consumption.json` | 3471 | `c643bccedba91d3fee9b67c1326f99f84e496d8214855cf517fc3bec266abfcb` |
| `acceptance-reader-2.failure.json` | 806 | `47ba942bc1a1a58839282d753136b479f579e3cfed2c174709e2383678cfbc23` |
| `acceptance-reader-2.py` | 26146 | `01f35bc94ec4009ff7ecc4a32707d634c9f7e26fed15a4b2b220d4eb2ab04721` |
| `acceptance.failure.json` | 237 | `82078a09509deceebc562c32da8cfc7af4b1bd189c6159e826c91eb144b77e12` |
| `acceptance-interface-diagnosis.json` | 3281 | `d1f30655eec52417e9ebb2e4ff47785986b00c22130af8828a27c8c7693cc44d` |
| `admitted-candidate.canonical.json` | 362474 | `be0a4bdcf18ac03170b0fba32b2377a0640dbc8066b82cfb6ebe454260537336` |
| `admitted-matrix.spec.json` | 204880 | `a263cabc7a44408efcaf70c4a209f2c58f9208761d5d1d252e198e18065370a9` |
| `admitted-review-source-proof.json` | 4068 | `5bee68903e059dd882c0f4aafead0095592c65658e526aac5dec0058017520de` |
| `plan-plan.json` | 79709 | `71705d84a4b8ca865bb53878ec149c5f7499b2fe8cda74536235ebde4e135fea` |
| `capture-capture.json` | 98646 | `319ccc81fffc2529827e55d12dd638fb7d0690c93907988c37008c13201dea8b` |
| `results-consolidated.json` | 175987 | `609d26b9ab20a4d180e3b17920a8b297a239e076dc3fe9fb47d8ee9529c03d5c` |
| `run.json` | 13902 | `39822158fd2ef53f6e106dcacd66c3b5381036845f99b51805b600e78aa48e2a` |
| `jobs.json` | 167430 | `83d2174fe02914a81b348f02d96899a5b345d81a64f6e6defbde25bdc2836cd4` |
| `artifacts.json` | 37156 | `bf80af6fb662eeacd202392c8b99e90290cccce9773af30f56fd3d8b16c0b110` |

Only original necessary transport archives were used: plan13,399B digest
27b1239d28548eb2d7b3b6abdc624389cdd79bbfcd049fd7c2234af5cb9135d2,
capture49,596,839B digest
d013fdcdd8abf64f4a7d9817da2a317da084aa03b95b65b89ed039bfe2a59a05,
and results2,601,080B digest
f3dd834ee8440f1b77a9b4ce01f1dea40a25c8a0738ddde4437ae6668d27e54f.
All their bytes remain intact. No additional downloads or artifact/source
reconstruction occurred in either released corrected reader.

## Remaining limits and lead decision

Lead owns terminal acceptance and any later gate release. This exact run proves
strict capture/inspection and the44 accepted planned runtime rows, with the mixed
aging evidence above. It supplies no ordinary affected-stack workload suite,
main-CI/tracing acceptance, deployment/default integration, all-hardware
certification or qualification transfer to another source/lock/producer.

Historical48's three dependency-NAR discrepancies remain historical full-closure
reproducibility limits; current246 local/public metadata equality and nine
producer NAR dumps do not erase them. Source construction56d6→b5nw, historical
registration59jk and restored local null remain distinct. OlderBoot's original
source/pairing obligation and actual unobserved instantiation remain separate.
Source2 availability/root evidence is held; its acquisition allowance stays
consumed, with no new query, recovery or cleanup. Prior failures remain scoped.

Old2e livepatch run48711726305/1 is historical only and was not queried, cancelled
or relabelled. Source/review/publication results and workflow/main-CI statuses
outside this exact livepatch acceptance task keep their own scopes. No product,
index/ref/root mutation, API/source/store/Git query, evaluation/build/VM/CI
operation, publication/default integration or lifecycle operation occurred in
this final read. Tracking updates record evidence only; keep the session open.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/
