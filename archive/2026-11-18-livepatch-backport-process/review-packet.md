# Livepatch backport process: complete committed-source review packet

## Vulnerability-selection rule correction: final affected review

The one-file guide correction is complete, committed and locally checked at
`c15a03f1c0cc0af8970d5c6547f051b80f508d3f`, tree
`a8a46b066a6f8057705c7c39c603ab3ba480c532`. Root inspected the actual diff,
clean main and complete series. Review only this substantive rule correction
and its complete-history placement; the separate semantic selection audit is
still open and routine evidence is not submitted as a reviewed implementation.

The user rejected excluding KVM because it is not default-loaded: KVM can be
used from vpsAdminOS containers. The later direction is vulnerabilities only,
not standalone ordinary bugs, and this selection targets AMD/Intel x86_64.
Use containers for vpsAdminOS and VPS for vpsAdmin. A source-proven security
fix may lack a CVE; ordinary fixes may be exact necessary prerequisites.
The reusable guide remains target-parameterized, with this run's CPU scope in
session records. No source group is approved by a documentation-only change.

Repository/worktree: `vpsadminos` at
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos`.
Base: `30565844b628eda7af39e1f540dee9f05558146c`.
Prior independently reviewed head:
`d74e4bd56a13cb18df2c0e1a3d2e995f622e6287`, report
`a4d09cd9-1e08-4be0-9edc-05b8854bf95f` below and in review.md.
Previously consumed remote head remains `0091e151a68006100e5db3d129db838a03645b1b`;
no new push or fetch occurred. Exact d74 backup is
`2026-11-21-selection-guide-before-rewrite`.

The affected d74..c15 delta is only
`docs/os/livepatches/security-backports.md`, 45 insertions and 4 deletions,
SHA `17ba0ddc180a410131e7bbc0826eea3f89ae042e6f8c9f80690628b92a8fbf7d`.
It makes vulnerability-only scope and necessary dependencies explicit; retains
unassigned security fixes in the inventory; prevents default-loading,
unobserved-workload, privilege, delegation or container-confined impact from
being standalone exclusions; requires positive target evidence; and retains
unsafe vulnerabilities with their native-update/reboot response.
Direct exact-fix routing, selected-source approval, source faithfulness,
applicability/dependencies, suitability and advisory independence remain intact.
The superseded broad ordinary-bug draft never entered a commit.

Both entry points are byte-identical to d74: process.md SHA
`546d7d426c0b2e263005f4f643a86ad6124ff674f6d92a08cd9e72658fa361f6` and
skills/manage-livepatch/SKILL.md SHA
`33d58024dd0c66daadaeb23935eef19b3b77487d69c41608f5d2a7794cf13f8b`.
No target page, catalog, payload, kernel, producer, oracle, runtime, workflow,
configuration, API or persisted state changed. No new schema, engine or
cross-project policy copy was introduced. The advisory policy already supported
optional container configuration; it did not require a repository edit.

Complete base-to-head series:

```text
6dd897c18ec0699c3e09e1acbb8dcd5c6742c3a0 docs: add security livepatch backport workflow
13a894ec2e86343bb282131a877561b792adc0b0 livepatch: support stacked qualification catalogs
88a1080d80a25aea650d5a624c3a9da59d4ef1a4 livepatch: add selected BPF verifier fixes
e4bb7cd9ec3692ec3b0242b2d688909c30e8a3cc livepatch: add selected storage fixes
e1e8b59aa58a0a4b09a09cb06cf3d044ca89140f livepatch: add selected network fixes
be1d58b3343b784a2bc1a18af7c55c1f2e8e358f livepatch: add selected core fixes
f0adb1774b4c7e0084888a8d66b9f341b39f0161 livepatch: validate supplied qualification stacks
7bfcf3a4c6b902b1abd55cb29998e06146e04dfc ci: simplify livepatch regression coverage
d1d92ea7021e627bb4713947535236bfb9cc8fd0 livepatch: assemble 6.12.113.2 candidate
30afe3524034123edae0baa3cbb85b50b093d8c9 livepatch: add staged request-socket fixes
2af6ca9775a04cc97d8a1867b8fff288e8f23f29 livepatch: inspect changed filter objects
c15a03f1c0cc0af8970d5c6547f051b80f508d3f docs: record livepatch artifact inspection
```

The caused guide correction is folded into the first logical owner; the other
11 commits are range-diff equals. The final artifact-status owner follows
producer admission. No obsolete/fixup/WIP implementation, migration,
schema/persisted-format change, lock/native pin or repeated generated/dependency
stream exists. Previous consumed development heads/receipts remain historical;
no supported deployment or released runtime state is relabeled.

Quick checks: exact one-file diff and candidate/final tree equality, unchanged
routers/protected remainder, scope/terminology/direct-route/exclusion/residual
and link assertions, full-range whitespace, strict declared MkDocs 1.6.1 in
1.11 seconds, normal declared Overcommit precommit and commit-message hooks.
MkDocs log SHA
`1fbb0765c46483f82a1ed5d2cafb889b852cfe2e4ad3bf373c527d3c080e9d7e`.
No producer evaluation, component rebuild or VM rerun was warranted by this
documentation change. Commands are terminal and main/topic clean.
Details and reconciled hook-signature refusals are in package-b-evidence.md,
SHA `6e5f53eda52874a4b30389e491eb933069245add98e64e9227464b779ccd1967`.

Documentation routing: vulnerability-selection rules -> maintainers, reusable
how-to/reference -> existing security-backports.md -> accepted design amendment
`67046934d73b4d6b513b3fcc16d098c9a70626103bf0f4c56079167db4b5b6b7`
and source/selection findings. Existing process and skill links retain the
entry path. Transient selections, counts and source-specific CPU restrictions
remain in plan/state/design and the candidates-*-reaudit records.

Risk: HIGH because exclusion rules govern vulnerability handling. Requested
affected lanes: General, Scope/proportionality, Risk/compatibility. No new
abstraction or implementation logic requires an Architecture lane rerun.
Reviewer0 is independent, ready and retained Daybreak/xhigh/review/read_only;
use its saved settings. Require seven documentation answers and explicit
whole-series, migration and update-stream conclusions. Findings must not
promote unassessed source groups or qualification. Pending full selection,
focused/full runtime, publication, integration and rollout remain separate.

## Combined BPF framing and owning-kernel correction: final affected review

The intended two-file deliverable is committed and all quick checks passed.
Root accepted the final component and closed inventory receipts at exact d74;
all owned commands and watchers are terminal. The source is frozen for affected
review. No publication or runtime rerun is released by this packet.

Review completed: reviewer0 reporta4d09cd9-1e08-4be0-9edc-05b8854bf95f passes
all four lanes with no findings. Root accepts the committed source/history
boundary; see review.md. The original review packet and quick evidence follow.
The separately released focused AMD runtime package does not change this source.

Requested outcome: correct the two source-proven failures from the development
campaign without changing any selected payload, producer or runtime policy.
The BPF test-run must validate Linux's exact socket-filter frame representation
and retain real socket integrity. Ordinary affected selection must honor the
downstream selftest's authored kernel instead of trying to build absent source.
These fixes do not address the separate normal-runner quota failure.

Repository/worktree: `vpsadminos`,
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos`.
Initiative context is the existing `plan.md`, `state.md` and `design.md` here.
Base: `30565844b628eda7af39e1f540dee9f05558146c`.
Prior reviewed, published and consumed development head:
`0091e151a68006100e5db3d129db838a03645b1b`, tree
`0079fc16f3f39475b19b6f22a52d5b1f8c7df449`.
Final committed head: `d74e4bd56a13cb18df2c0e1a3d2e995f622e6287`, tree
`45e6e177bf828070eb221fe1b8054da63813be13`. Root verified clean main/index and
exact two-path delta, 42 insertions/19 deletions. Complete base-to-head diff is
234 files, 17,859 insertions/2,033 deletions; unchanged payload/specialist source
reviews remain accepted. This is an affected review plus complete-series
history reconciliation, not a repeat of unaffected payload investigation.

The changed paths and acceptance boundaries are:

- `os/livepatches/batches/6.12.113/2/qualification/helpers/bpf-atomic-fetch-precision.nix`:
  one shared helper used by four BPF profiles. Test input is ETH_HLEN + 64,
  return value must be 64, output must be 78 bytes, reconstructed header must
  be exactly 14 zero bytes, and all 64 payload bytes must match. The separate
  attached-socket packet remains exactly 64 bytes with content/size checks.
  Load/reload, background workload, noise, transition, reverse, capture,
  cleanup and validator contracts remain. No per-profile exception is added.
- `tests/suite/kernel/vpsadminos-selftests.nix`: import the existing kernel
  authority and force its `unstableKernelVersion`, beside existing unstable
  enablement. Normal selection retains the moving unstable source, currently
  6.18.49/a770. Under affected 6.12.113 configuration the unchanged classifier
  must exclude this test as configuration-bypassed, with no sentinel, captured
  module or manager references. No fixture label, name exception, hardcoded
  version, central classifier change or selftest backport is introduced.

The accepted briefs are the BPF framing and affected ordinary selftest sections
of `design.md`, current SHA
`80be1e7372da10477998620c14ca7f0a46fb906ddde47f0c91b375511e2b3e43`.
The actual failed BPF artifact shows the first prepare failing after only NFS.1
converged, before selected BPF replacements loaded. Object load and test-run
succeeded; the original comparison ignored the target kernel's pull/zero-push
of ETH_HLEN. The manual ordinary artifact identifies the absent
`tools/testing/selftests/vpsadminos` directory in 6.12.113. Exact receipts and
source traces are in the existing d5/d6/e1 evidence files. Normal CI's separate
daemon disk-quota crash is established by runner logs and is not a source
failure attributed to these files.

Risk is HIGH because oracle truth and affected kernel-test coverage determine
host livepatch qualification. Applicable lanes are General,
Architecture/repetition, Scope/proportionality and Risk/compatibility. Intended
independent reviewer is retained reviewer0, saved Daybreak/xhigh/read_only;
revalidate live identity/settings and availability at assignment. Review directly
with no nested reviewer. Check representative four-profile consumers and the
existing owning-kernel/classifier interfaces; no exported runner API changes.

Completed quick evidence:

- Four actual generated BPF profiles render distinct identities and the shared
  78/64 contract. Extracted C comparison accepts the exact expected frame and
  refuses nonzero header, changed payload, wrong return and wrong output size.
  Four operation tools built once; their drv/out identities are unchanged by
  assembly and their successful results are reused.
- Focused normal/affected selftest evaluation, using both real configuration
  modules, preserves unstable normal selection and proves affected exclusion.
  Namespace eligibility, existing configuration-bypass/fixture controls and
  same-target corruption refusal are preserved. An initial incomplete probe
  omitted VPSADMINOS_CONFIG, was exposed by its control and discarded.
- Nix parse, pinned Nixfmt, four rendered Ruby syntax checks, whitespace and
  normal declared commit hooks passed. No hook bypass. Unsigned-hook and missing
  GEM-path setup stops preceded the successful guarded transfer and were
  reconciled. Source delta equals the two accepted candidate files exactly.
- Final plan SHA
  `61bfc8d5890061fb88dd9d049f7056f342b4e9c4956322bce7d4f62a3ba3f6aa`
  binds d74. Removing only sourceRevision matches0091; matrix and normalized
  catalog are unchanged. All four producer drv/out and normalized direct-input
  records match0091. Producer table remains
  `601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`.
- Final rooted qualification drv
  `/nix/store/d1n5gkiwwdyz1zhx9fdc3f0nrny2vd84-livepatch-qualification-check.drv`
  passed once, exit0, all33 tests in138.923s, about146s total. Its admitted dry
  graph required54 synthetic/static derivations and5 small fetches, with no
  real kernel, kpatch, producer, QEMU or VM. Log SHA
  `2396fdd49bf70a352870b2fa0cd030332421a1d19c6b1a1ae906ab525c2e6960`.
  Root read status0 and the test summary; comparison diffs are empty.
- Final closed inventory PASS, exit0 in437s: exactly324 unique rows =310
  eligible+14 excluded, configuration-bypassed6, affected definitions97 and
  normal definitions110. Exactly kernel/vpsadminos-selftests changes from
  eligible/eligible to excluded/configuration-bypassed; all other323 rows and
  reasons match0091. It is the only removed affected definition, none added.
  Both324-row unfiltered lists and normal definitions are unchanged; unknown0.
  Root read the final acceptance summary, literal delta, status and empty
  expected/current/normal/producer diffs. Metadata-only NON_ARTIFACT fixture,
  no repeated topology evaluation, kernel/producer/image/testBatch or VM build.

Durable assembly evidence `d5-assembly-evidence.md` SHA
`a8599d1c7a4dc60e89ed7654131ecf2c04bea3775ff94b46b08f6db2951f3b66`;
raw `.bpf-selftest-combine.IYhSel/` and `.bpf-atomic-framing.EWZVm1/`.
Final inventory receipt: `.selftest-final-inventory.d74e4bd.fUfPtx/`, summary SHA
`dda7dd60ff3604685ec25cd474664bb0942f1835c311ef08409b300e93a54553`,
inventory SHA `344de3cfae8718936522c278be02c38210ec7502873ecf86563c970de4b6a836`.
`d6-reqsk-assembly-evidence.md` SHA
`952eacbe14e8b073dc72dfa299dcc580ef9b9e7a30caf9c509821fd902f87d6e`
contains the focused candidate and final inventory evidence. All completed
component and inventory commands/watchers are terminal. Do not repeat successful
checks.

The full twelve-commit series is:

```text
fc46998decf1346eda28a9a52d1f6d500946834c docs: add security livepatch backport workflow
b7e0c413ccb495723d07adcc3577a94ae9d40978 livepatch: support stacked qualification catalogs
d817ee2390aec55117b87a51caf087c3e898d327 livepatch: add selected BPF verifier fixes
40b455d47943cae19631292a5c38e5f16824e3a7 livepatch: add selected storage fixes
dc3c7c1d5b021d35668c0fef5658d185c5a4d3e5 livepatch: add selected network fixes
52727bb0343d5eba7eb5b2caae90c297f1192601 livepatch: add selected core fixes
9fd9df207e20d4e98a9df4efa1d8d8ba60f0e235 livepatch: validate supplied qualification stacks
f7b1a065e3e25fc7e7b36d7c8e52fbf1a6833a5f ci: simplify livepatch regression coverage
84d5f96f7a624e5b19468a73ed7353a1b2a42cd8 livepatch: assemble 6.12.113.2 candidate
ef35ab7bcda2bc9f689c2c3b3f7045d1db84ec00 livepatch: add staged request-socket fixes
5c509dee51dea1a06f805f1c0804d108e0bd0471 livepatch: inspect changed filter objects
d74e4bd56a13cb18df2c0e1a3d2e995f622e6287 docs: record livepatch artifact inspection
```

The BPF correction belongs to the BPF owner and the affected-selection repair
to E2/CI. Nine other topics are ordinary range-diff equals. The supplied-stack
topic has only changed hunk context; its old/new zero-context patch ID is
`34a9a91614dcdf7512350d604e1625d5d56356b6`. Full range-diff SHA is
`b707a71877840aa9e1631a42d9239ce2c281e3b94d55bf24d8fdca1b50b0cd13`.
Require an explicit complete-series, obsolete-history, migration and repeated-
update conclusion. There are no migrations, schema/persisted-format changes,
lock/native-pin updates, repeated dependency/generated streams or payload/order
changes. Final artifact-status docs follow producer admission. Backup
`2026-11-21-livepatch-combined-pre-transfer-main` preserves exact consumed0091;
`2026-11-21-livepatch-bpf-framing-before-selftest` preserves BPF topicd615.
Their meanings were independently checked after correcting a receipt typo.

Documentation routing and fidelity:

| Topic / reader / class | Authority and evidence |
| --- | --- |
| BPF test representation; oracle maintainer; implementation invariant | Shared helper owns exact frame/payload checks; design and retained target-source trace explain the correction. No operator interface changes. |
| Downstream selftest kernel; test maintainer; implementation invariant | Existing test-local source-ownership comment and available-kernels authority. No classifier or public metadata contract changes. |
| Release qualification and recovery; maintainer/operator; process/reference | Existing docs/os/livepatches/process.md and 6.12.113.md remain byte-unchanged, including exact capture, pending qualification, ordering and refusal/recovery limits. |
| Failed campaign, quota diagnosis, exact revisions; development team; execution evidence | Session design/state and d5/d6/e1 evidence; no transient status added to product reference. |

No product prose change is useful for these test-local corrections. No supported
runtime state or data migration needs the superseded faulty oracle/configuration;
consumed0091 capture and12 successful rows stay at their original head. Final
d74 still needs its own source-bound capture and runtime evidence. After review,
the shortest BPF discriminator is the failed AMD atomic row plus one AMD skb-length
row, preserving full forward/reverse/cleanup; this cannot replace the complete
campaign. Fresh runner headroom admission precedes broad CI. No publication,
integration, deployment, activation or rollout authority is granted by review.

## E3 cache handoff: final committed affected review

Owner1 completed the three-path correction, normal logical-owner fold and
final source-bound focused check. Root accepts the complete local packet for
affected independent review. Reviewer0 received package6ea47bd9 as turn
01a1fd61-82e6-7181-812c-45999106fd30, preserving saved Daybreak/xhigh/read_only.
All four affected lanes completed at HIGH risk: PASS with no findings. Root
accepts the source/history disposition and releases bounded publication0d8c08a9;
real public-cache and runtime acceptance remain separate. The original packet
and exact reviewed boundaries follow.
The existing
reviewed and published boundary is
`5c2bf6bee1b81326236e6a201a58002e19ed52a3`, tree
`cb1f9b37c2dea96748ad2585f4782c653291f757`; base remains
`30565844b628eda7af39e1f540dee9f05558146c`.

Final committed local boundary is
`0091e151a68006100e5db3d129db838a03645b1b`, tree
`0079fc16f3f39475b19b6f22a52d5b1f8c7df449`. Root verified clean source/index,
exact candidate-tree equality, exact three-path142+/1- diff, unchanged first7
commits and patch-equivalent later4; only logical E2 changed. Backup
`2026-11-21-livepatch-backport-process-pre-e3-store-transport` preserves5c.
The complete current series is:

```text
fc46998decf1346eda28a9a52d1f6d500946834c docs: add security livepatch backport workflow
b7e0c413ccb495723d07adcc3577a94ae9d40978 livepatch: support stacked qualification catalogs
5bec9eaf8f0208754bd8ec3d67e89739e3add105 livepatch: add selected BPF verifier fixes
3e48749f32e50c6df84b3e920ca92b3a9cc8627c livepatch: add selected storage fixes
13370d8f1559725a395f5d518410d3113f34f4fd livepatch: add selected network fixes
dc8e55c87facedcb59afe7ecc81e1992f860bbf8 livepatch: add selected core fixes
6542c2ce31c7937aaaa50df8c58e22c4c02f2738 livepatch: validate supplied qualification stacks
c85fc02b81cf73e519e7f5b4d0ff9851858ed8bc ci: simplify livepatch regression coverage
f8a38ec67c4e5a98c28a9de5505247f7e907f2cc livepatch: assemble 6.12.113.2 candidate
3615d6e9a53b37ed38cf9ff66c1d99922a1629f3 livepatch: add staged request-socket fixes
47eea684819638db68897891febc808d5d0998b5 livepatch: inspect changed filter objects
0091e151a68006100e5db3d129db838a03645b1b docs: record livepatch artifact inspection
```

Outcome: complete transport of the captured Nix objects between independent
GitHub runners while preserving exact producer and module identities. Manual
run44877606633 at5c captured successfully on runner2, but ordinary runner3 and
dedicated runner4 could not obtain the exact producer paths. Both failed before
VM work;83 other dedicated rows were cancelled. The Actions artifact contains
capture/evidence only. Existing consumers already require the exact producer
and verify it. Job ordering never established store availability. Retain this
failed attempt and its capture at5c, without relabeling them as final evidence.

Accepted design is `design.md#e3-cross-runner-captured-store-handoff`, SHA
`123187e14fe07459e8b1697760b066d66494425ff17a16928cdeeb069e2bd97a`.
The only owned product paths are the existing reusable workflow, its existing
capture-verifier test and the process page. The capture job checks producer
count/uniqueness and recorded/local requisite-set equality, copies exact
closures through the established SSH cache convention, retains each producer
in successive generations of the separate branch-scoped livepatch profile,
and proves public recursive availability/signatures and top-producer NAR
metadata/content equality before consumers become eligible. Consumer commands,
capture schema, selected matrices, action references and producer inputs stay
unchanged. No cache configuration, new API/service/helper, closure bundle or
alternative rebuild path is introduced.

Risk is HIGH because the change crosses runner/cache trust and retention
boundaries. Proposed affected lanes are General, Architecture/repetition,
Scope/proportionality and Risk/compatibility, with retained independent
reviewer0's saved Daybreak/xhigh/read_only settings. Check the actual SSH/public
cache conventions and profile generations against configuration sourcef924aabd;
feature generations remain rooted until the existing90-day policy expires.
Normal CI's generation is separate. Partial transfer/proof failure must keep
dependent jobs closed; no production cache mutation has been performed locally.

Cheap evidence: `.e3-transport.zdhnaE/` uses tiny actual signed Nix objects in
distinct source/cache/consumer stores. Positive metadata/signature/NAR checks
passed; two producers have two retained profile generations; unavailable and
byte-corrupt NAR cases refused. Summary SHA
`4ae92a4a6be68b92b67c16c8e4128f28eb1930f523da29d7ca971d648c6e07fc`.
The initial trailing-byte corruption did not invalidate Nix's valid archive
stream and is not claimed as a negative; the accepted test corrupts the archive
itself. The existing verifier refuses missing producer availability without a
receipt. Bash/YAML/Actionlint/ShellCheck/whitespace checks passed. Four candidate
producer identities and canonical plan equal5c; no producer was realised.
The candidate focused qualification check passed once in148.968s after its
1,815-path graph was admitted, with33 manager tests passing. Normal clean-B4
RuboCop/Nixfmt and commit-message hooks passed. The initial ambient unsigned
pre-rebase refusal preceded mutation; retry in the declared environment passed
without bypass. Final source-bound evidence is `.e3-final.voiROT/` and
`.e3-history.Oxxb7s/`; durable `e1-target-ci-evidence.md` SHA is
`c9a62f1a7bd52c39c56806227c02992af877e4c1e02a0b742bc5e866d3bab22d`.
Final qualification drv is
`/nix/store/q9l2yhp42mfrb9phqpsjh68y2lk6arcs-livepatch-qualification-check.drv`.
It and the exact source were rooted before admitting the1,815-path graph,
SHA `99e7f033d7765535342c4ef690434cfe5e25d5e5a4a5cc3e5fd6b33006689de1`.
Only actual-plan/top-check identities differ from the passing candidate.
The one final check passed in150.543s, all33 tests OK; both fresh watchers and
every owned command/session are terminal. No heavy producer/kernel/VM path
is admitted. Root inspected the final exit/result and empty producer/plan diffs.

Final plan SHA is
`a7759db14be2d7fa22c5087ae0c24a37f1b3bc26e69ecd898b7c13ed17246c2e`;
removing only sourceRevision yields exact5c plan. Matrix and all four release,
attribute/module/inputDigest/target/drv/out tuples are unchanged. Current lock
is `c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`.
No producer was realised. Final workflow/verifier/process file SHAs are
`f8ee0bdf3ea7569d25d338900dae9a3d50fb5197eb1b4eb95cec600fa6df03e7`,
`d4fd99224e3fefe9ddac4076d60e46745ea43bd14be0f37512fced01f3b06b3b`,
and `546d7d426c0b2e263005f4f643a86ad6124ff674f6d92a08cd9e72658fa361f6`.

Documentation routing: CI maintainers need the lasting capture/store transport
and failure contract in `docs/os/livepatches/process.md`, the existing linked
maintainer procedure. Root performed its main writing/fidelity pass directly.
The target release/operator page remains unchanged; the failed run, temporary
fixtures and implementation history belong in state/evidence. Preserve exact
capture verification, no equivalent rebuild and all qualification/availability
limits. No deployment or qualification status is added by this prose.

History acceptance must cover the complete base305-to-final series and final
diff, not only this repair. The caused repair belongs to logical E2; preserve
other logical patches and artifact-status docs after producer admission.
Published5c has been consumed by development CI and captured its four modules,
but no workload/runtime qualification passed. Keep its exact backup and receipts.
There is no migration, schema, persisted-format or pin/update stream in E3.
No supported deployed state requires retaining the superseded workflow.

Long acceptance remains a separately released new exact-head combined campaign:
capture must prove all four real public closures, then ordinary and dedicated
consumers must recover/reverify those identities before workload/VM execution.
The small transport proof and local component tests do not establish those
runtime results. Publication, integration, activation and rollout remain outside
the review assignment.

## E2 push-range repair: final affected review accepted

Reviewer0 completed package2b6566e1: PASS with no findings in all four lanes.
The complete current series/migration/update-stream conclusion is accepted;
see review.md. Root releases development publication9f0bb175 after fresh
remote identity checks. The original review request follows.

Review the committed two-file delta from published, reviewed
`abc86902f487e385f8194654d2632ed4c0a13052` to clean local
`5c2bf6bee1b81326236e6a201a58002e19ed52a3`, tree
`cb1f9b37c2dea96748ad2585f4782c653291f757`, on unchanged base
`30565844b628eda7af39e1f540dee9f05558146c`. Repository is the canonical
vpsadminos initiative worktree. Source/index are frozen for review; no push or
new long campaign is released. Retain reviewer0, live saved
Daybreak/xhigh/read_only. Overall HIGH risk remains due release-selection
integrity; review affected General, Architecture/repetition, Scope and
Risk/compatibility lanes. Do not rerun unaffected kernel/source specialists.

Actual failure: GitHub qualification run44868529062 attempt1 on abc failed
before discovery/capture because checkout lacked the rebased-away nonzero
push-before f44 commit. Existing full-depth reachable-history fetch did not
supply that object. A focused real-Git fixture additionally exposed the
pre-existing all-null range.json produced by jq shorthand applied to null
input instead of the five --arg variables.

Final behavior and scope:
- `.github/workflows/livepatch.yml`: fetch an absent nonzero before commit by
  that exact object ID from origin, no tags/depth1, then preserve commit checks
  and the same old..new diff. An unavailable object fails closed; no substitute
  base or empty-success selection. New-branch and manual semantics are unchanged.
  Bind the existing five receipt fields to the supplied jq variables.
- `tools/livepatch/tests/verify-capture.sh`: existing workflow-interface checks
  cover that fetch/validation and five literal field mappings. No new helper,
  public schema, action reference, dependency, pipeline or qualification policy.

Acceptance evidence: extracted real workflow shell in disposable Git exercised
retrievable non-ancestor old SHA, known-before push, all-zero new branch, manual
mode and unavailable-before refusal, checking exact paths and receipt values.
The existing verifier passed directly; missing event mapping and wrong base
mapping each failed. Bash/ShellCheck0.11/Actionlint1.7.12/whitespace and normal
Overcommit/RuboCop/Nixfmt/commit-message hooks passed. The prior dynamic-grep
quoting failure is retained and fixed only in the test. Final affected Nix
qualification root ladpyigw -> kna75qmi passed, including verifier matrix,
CI tool closure and 33 manager tests. No inventory/producer/VM rerun occurred.

Verification-order deviation: an attempted drv-root command using
nix-store --realise actually started the final check before new graph admission.
It was observed to completion once, not repeated. The retained post-run
1,815-path graph differs only in source/verifier/derived-plan/check identities
from the preceding admitted graph and contains no actual kernel/kpatch/producer,
QEMU or OS build. Root records the deviation and accepts the successful check
for its actual graph and source; this does not claim pre-admission occurred.
A generic path-flake derivation was rejected/unbuilt; the exact revision-bound
Git-flake root agrees with the executed one. All commands/watchers are terminal.

Evidence: `e1-target-ci-evidence.md`, SHA
`a9a1645b50360110389c23c26c5048e64f6f82b6548a107db0952347c52d31e7`;
`.e2-push-range.abc86902/assertion-fix/` contains final binding, complete series,
range-diff, two-file patch, direct checks and final-check logs/roots. Failed
remote log `.ci-abc86902/qualification-attempt1-failed.log` SHAeab73a6b.
Root confirmed clean exact final head/tree, two-file diff, final result root,
Nix exit0, 33-test summary and full-range whitespace. No product docs change is
needed: process.md's inaccessible-range refusal and one-plan/capture semantics
remain true; temporary CI diagnosis stays in session evidence. Target operator
reference, prerequisites, availability and recovery limits are byte-unchanged.

Complete history: inspect base305..final12 series and final diff, comparing
publishedabc..final range. First7 commits are exact; logical E2 owner changed
from dc0fddf9 to57b7ea4d; later4 are patch-equivalent. Caused fixes are folded,
with exact backups for abc and intermediate0b8; no fixup/WIP residue, migration,
schema, persisted-format, lock/native-pin/payload/order change or repeated pin
stream. The final docs owner still follows producer admission. Published abc
is now externally consumed by development CI: documentation and RSpec passed,
ordinary CI remains monitored, qualification failed before capture. Preserve
those exact receipts and refs; no release/production deployment or authoritative
capture was made. Do not repeat the obsolete 'nothing after f44 was consumed'
claim for this current series. No supported runtime state requires intermediate
workflow implementations. Explicit whole-series/history/migration/update-stream
conclusions are required alongside the bounded code review.

All four accepted artifacts and their input authority remain unchanged by this
workflow/test-only delta; no new artifact or runtime result is claimed. The
next publication must bind the final plan/capture to its actual new source.
Integration, production loading and rollout remain outside authorization.

## Prior review disposition at published abc

Final main is cleanabc86902f487e385f8194654d2632ed4c0a13052, treea64e709121c0d139b2e60c5ddc0433c4cf5789d1,
base30565844. General review142959a9's sole Important finding is CLOSED in main
under direct step9: exact two-line removal of stale pending-source-review text,
unchanged remainder/parent/first11, pageSHAf5660237, normal hooks/docs passed.
No other finding or new reviewer turn. Complete current history is the same
reviewed12-series with only the final docs owner amended toabc.

Root accepted final source binding and compared all4 derivation JSONs/full
input ledgers with72aa: byte-identical; producer TSV601f1d96 unchanged. Plan
0bc7fbe9627365662eb751483a730f6baf4b8ffa18fc3db9add7ae040b28f825 bindsabc;
only sourceRevision differs. D5 evidence55fa51bd retains transfer and topology.

Current-lock quick verification is complete. Inventory (324 = 311 eligible +
13 excluded), normal reference and representative graph passed at H72aa;
selector/regression derivations were unchanged and reused. The final abc
qualification component check passed in 149 seconds with all 33 manager tests.
Its exact derivation/source/result are rooted; no kernel, producer or VM was
part of that check. E2 evidence SHA is
`6f97097239e4a688f0daa970953f7477b2b007e9ed35b88740ab14fdcc87a2ff`.
Earlier unavailable-derivation failure remains preserved; prior successful
receipts retain their actual source revisions. Publication of abc is complete with fresh SSH equality. The first workflow
stopped before capture because its checkout lacked the old nonzero push SHA.
Owner1 has the bounded exact-object retrieval correction; its committed delta
will receive affected review before another push or long campaign. Its first committed candidate0b8 passed
real-Git cases but the combined check exposed quoting in the new static test;
that test-only correction is in progress before review invocation. This is not integration or rollout approval. Historical review
follows.

## Final artifact-status documentation review at 72aa80b9

Requested outcome: independent General affected review of the completed,
committed target-page status update, with current complete-series history and
mechanical-rebase reconciliation. Prior complete code/architecture/scope/risk
reviews remain at their recorded boundaries; no application logic or producer
input changed in this package. Overall livepatch release risk remains HIGH;
this documentation-only delta uses General, including documentation fidelity
and history. Retain reviewer0, saved gpt-daybreak-blue-latest/xhigh/read_only,
with no model/effort override and no unrelated active review package.

Repository/worktree: vpsadminos at
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos`.
Current base: `30565844b628eda7af39e1f540dee9f05558146c`.
Final head: `72aa80b9b9b7d865e7ca416d5022d71e88724799`.
Tree: `9553c3433bdc6832aac893bc0cc4aa12f1c08d8e`.
Prior mechanical head: `f37451a98478ede35e6735b9b297078a4e085855`.
Prior independently reviewed old-lock head: `886666660ac269356c2eaa8e131047332e597b66`
on base `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`.

The package changes only `docs/os/livepatches/6.12.113.md`, 38+/31-.
Its final SHA is `4086882ba2cd46ead6c21d407e222fb1bf398fc088d0f80835e43c2415e8abdc`.
All seven lead-written edits are serialized. They record accepted artifact
inspection for all four configured modules, including .1 3/9/1 and39 CRCs and
.4 2/2/1, six framework relocations and22 CRCs. They preserve the original
cf062 runtime/252b compatibility evidence, maximum qualified depth one,
first-effective issue mappings, source links, pivot limitation, 99298 state
precondition and full forward/reverse/activation/recovery restrictions.
Current capture and ordinary/AMD/Intel/runtime qualification remain pending;
no qualification, operator availability, deployment or rollout is claimed.

Placement/fidelity inventory: target release status and compatibility limits
-> maintainers/operators, target-specific reference -> existing
`docs/os/livepatches/6.12.113.md`, reached via existing MkDocs/process links
-> accepted D5/D6 artifact packets and current-lock identity proof. Commands,
source/correction facts and navigation are unchanged. Generic mechanisms stay
in process.md; exact build paths, receipt hashes and individual execution
history remain in session evidence. Root applied the required writing skill
directly before owner0 serialized the text.

Acceptance evidence:
- Root checked clean final H/tree, exact one-page delta and unchanged parent
  `7d2876225447b09b83520d9a78914b7da1df52a5`; first11 commits are unchanged.
- Normal declared scoped Overcommit/Nixfmt and amend pre-commit/commit-msg
  hooks passed without bypass; all message lines <=80. Strict MkDocs1.6.1
  passed in1.17s, only three existing informational nav omissions. Whitespace
  and protected-text checks passed. No source mutation followed checks.
- `.d5-artifact-status-docs.f37451a.eXTTt7/` contains checks and topology.
  Plan SHA `e6601fde86d86c714c7be79746a9b31e54bcb9c59f3ffc2c5a0dfb2c4deabf2e`
  binds final sourceRevision. Root compared all four evaluated derivation JSONs
  and complete direct-input ledgers against f374: byte-identical. Producer TSV
  remains `601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`.
  Plan semantics/matrix/catalog agree after source/path normalization.
- D5 evidence SHA `37e39cc0edababe33e38b8dced6912cb7fbf43eba94a4bc15cfb0483d8732ff2`;
  D6 evidence SHA `0acc8ff16746b4bb2e37b4abebd916b309e59ac9486f31379e33ead232a18236`.
  Reuse detailed native/CRC/helper/module inspection at original operation
  heads; do not rerun producers or promote diagnostic modules.

Complete series (base305..finalH):

```text
fc46998decf1346eda28a9a52d1f6d500946834c docs: add security livepatch backport workflow
b7e0c413ccb495723d07adcc3577a94ae9d40978 livepatch: support stacked qualification catalogs
5bec9eaf8f0208754bd8ec3d67e89739e3add105 livepatch: add selected BPF verifier fixes
3e48749f32e50c6df84b3e920ca92b3a9cc8627c livepatch: add selected storage fixes
13370d8f1559725a395f5d518410d3113f34f4fd livepatch: add selected network fixes
dc8e55c87facedcb59afe7ecc81e1992f860bbf8 livepatch: add selected core fixes
6542c2ce31c7937aaaa50df8c58e22c4c02f2738 livepatch: validate supplied qualification stacks
dc0fddf9f99cede21d078e0e1c33282ab5ab7928 ci: simplify livepatch regression coverage
8f7839d845ccd7343984915e84381088ed40a924 livepatch: assemble 6.12.113.2 candidate
d2c1830058ea05feb7a11f29a6c9a6f646d73f1f livepatch: add staged request-socket fixes
7d2876225447b09b83520d9a78914b7da1df52a5 livepatch: inspect changed filter objects
72aa80b9b9b7d865e7ca416d5022d71e88724799 docs: record livepatch artifact inspection
```

The rebase from reviewed52eb..H886 to305..f374 has12/12 range-diff equals;
only upstream's single flake.lock update differs between final trees. The
later f374..72aa change amends only the final documentation-status owner,
after the unchanged producer correction. No interim repair/WIP/fixup remains.
Backup refs preserve exact old H886, publishedf44 and pre-amendf374.
The old published f44 remains remote-equal; its equivalent replay is fc469.
No later OS application head was published, released, deployed or externally
consumed. There are no migrations/schema/persisted-format changes. The upstream
305 lock commit is the only new input-update stream and is outside the feature
series; no repeated pin/generated update stream was added. Inspect and state
an explicit complete-history/migration/update-stream conclusion rather than
assuming these packet claims.

No new producer build, capture, prebuild, VM, CI or publication occurred.
All four installed artifacts survive the lock rebase by exact derivation/input
identity, not merely equal version strings. Current-lock capture, ordinary CI,
full development-short and release-aged campaigns, older-boot compatibility,
and final integration approval remain open. Review does not authorize rollout.

Historical evidence and review packets follow.

## Current baseline and review reconciliation

The mechanical rebase is complete at clean H
`f37451a98478ede35e6735b9b297078a4e085855`, tree
`4cf69282720e29728151d8553bff899b9fc4a538`, base
`30565844b628eda7af39e1f540dee9f05558146c`. All12 old52eb..H886 commits
map exactly to new305..Hf374. Root checked the range-diff and raw tree delta:
only upstream's flake.lock update differs. The complete source reviews below
remain applicable across this proven equivalent replay. No new independent
review is claimed for the mechanical step.

Root directly compared the four derivation JSONs/direct-input ledgers and
producer table against H886; owner0 additionally proved recursive-graph
equality. All are exact. The four installed artifacts and original inspection
receipts remain usable, with no rebuild required. New lock SHA
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`
and final source revision require a new authoritative capture and current-lock
ordinary/qualification campaigns. No historical runtime qualification transfers.

D5 evidence SHA `c4dc61f65a5f3ec1da0222e41e26ae44eedc800cbfedd3dda4f713f711670947`
links `.d5-staging-rebase.886666660.zn86f1/` and
`.d5-staging-input-comparison.f37451a.8B1tSu/`. A one-page artifact-status
completion is assigned under5bc3216a, followed by affected General documentation
review and complete-history confirmation. It must preserve the final status
owner after the producer correction. Historical review packets follow.

## Artifact progress after accepted 886666660 review

Current .1 also passed its one fresh producer and complete3/9/1 inspection,
39 native CRCs and helper/data/framework/input checks. Root independently
verified installed module1ed64e9a, inspection495b7504, manifest62659c34 and
closure matches=true. D5 evidence2c89948f4defbe9b0bac65489766d9febcfe30fa66c7990ba5b3ac706ab9fd6e
retains the exact operation. All four current artifacts are now accepted;
historical .1 runtime qualification is not transferred. Read-only complete-stack
reconciliation and a bounded baseline-sequencing design brief precede capture
and long VM work. No new source, build or capture is active.

The separately released fresh .4 producer passed at exact clean886666660:
module SHA262059fabcb387c10b75da4133fb8dad6a2784471fc563ce9def5d072d201cad,
actual=expected2 redirects/2 framework imports/1 relocation section, six
framework records,22 native CRCs and full framework/helper/data/input checks.
Root verified installed module/inspection/manifest/closure hashes; closure
matches=true. D6 evidence0acc8ff16746b4bb2e37b4abebd916b309e59ac9486f31379e33ead232a18236
and `.d6-release4-artifact.886666660.3GJvcf/` retain the result. All operation
handles are terminal. A transient write to an old writable diagnostic duplicate
was restored from the independent retained copy; root verified both original
module hashes and all53 receipt entries. No current source/store output changed.

.2/.3/.4 now have accepted artifact inspection, with no runtime/capture claim.
Current .1 producer/inspection is also complete and accepted. Historical .1
qualification remains old-capture-only. The source/history review below remains
valid; target-page status reconciliation and current-lock capture/qualification
remain open. Producer-input compatibility across staging305 is now proven above.


## D6 release-4 committed expectation completion at 886666660

Disposition: reviewer0 completed assigned General/Scope/Risk review with no
findings; root accepted PASS. See review.md for independent native/closure,
history and documentation conclusions. One fresh exact .4 producer is separately
released under aa397d1f; no new artifact outcome is claimed. The packet below
is the retained input to that completed source review.

Current affected review, after all intended commits and quick checks, before
one fresh release-4 producer. Fixed base is
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`; previous accepted source/history
boundary is `cc3fcd3538025f027662325311bf579dffcd65bf`; final clean H/tree:
`886666660ac269356c2eaa8e131047332e597b66` /
`02ca53a353c742cb54f0c8efd2508910ee819985`. Worktree:
`worktrees/2026-11-18-livepatch-backport-process/vpsadminos` under the canonical
workspace. Root verified an empty index/worktree and exact two-file delta,
45 insertions/32 deletions.

The deliverable completes `.4/default.nix` expectations from the actual rejected
first-link diagnostic: two GLOBAL@0 lookup redirects stay unchanged; imports
are exactly `.klp.sym.vmlinux.uts_proc_notify,0` and
`.klp.sym.vmlinux.uts_sem,0`; relocation is exactly
`.klp.rela.vmlinux..text`. Both imports and all six records belong to the common
publication framework, not the lookup payload. The only other file is the
target page, recording accepted .3 inspection and rejected .4 status in root's
supplied prose. No payload, descriptor, source ordering, framework, producer,
inspector, qualification, CI, schema, lock or native-pin logic changes.

Assignment `7157e546-0146-4d50-9696-f6e40936cac2`: review HIGH-risk affected
General, Scope/proportionality and Risk/compatibility lanes with retained reviewer0 (gpt-daybreak-blue-latest/xhigh, read_only).
Expectation arrays admit kernel symbol bindings, so verify their actual native
resolution and linked attribution, strict refusal preservation and source/input
identity. Architecture has no changed logic/interface and is not repeated.
Reuse prior complete-branch source conclusions outside this delta. This is not
another review of the closed .3 history remediation, but inspect the current
complete series and final diff for truthful ownership and no obsolete history.

Evidence and acceptance:

- `d6-reqsk-assembly-evidence.md`, SHA
  `fb7f6dc356bc92c9b0770e21791b8a76649fb4b219ccf06de883ba535eb8b353`;
  final section gives correction, hooks, docs and topology.
- Rejected .4 receipt `.d6-release4-artifact.cc3fcd3.yyEiAQ/` retains exact
  module/structured/CDO/native-binding/CRC artifacts. Module SHA
  `312ee0ac6eaeab2dad37c267b5cadc333b11953d40af49a67d73ac95792a59ee`;
  inspection `c6f86714065715b0cb16a281189057b8dbdafe89a83e17ad466f0a346bb7b41c`;
  original refusal `74a08d9430a42f83443662f9b87c5cf76e1c547d9ac68f9dff9ed4e005480cab`.
  Exactly two mismatch fields were empty arrays. Payload CDO import/relocation
  tables are empty; framework has five uts_sem and one uts_proc_notify record.
  All22 ordinary CRCs match native authority separately from the two KLP imports.
- Corrected retained-module inspection matches with unchanged inspection hash;
  that is diagnostic consistency only. No old module is promoted and no new
  producer ran. A fresh exact final-H producer must independently reproduce
  and pass complete module/framework/helper/data/import/CRC/relocation closure.
- `.d6-r4-closure-correction.cc3fcd3.4mtMNO/` holds final-plan.json,
  final-producers.tsv, final-inputs-6.12.113.N.txt, catalog-semantic.diff and
  final-range-diff.txt. Root compared these with the prior cc3 topology:
  .1/.2/.3 identities and full direct-input sets are byte-identical. .4 replaces
  exactly manifest/header/expected-inspection, retaining the other36 of39 inputs.
  Native/config/GCC/lock/lookup/framework/lineage state stay exact. New .4 drv/out
  prefixes are d6z6pxj12f7n0f467qq7aghp375936dh / 8b414vv64im8lkbjwm9ib7yms2ihhkf6;
  digest dd20ad533d84. Plan differs only sourceRevision; matrix remains exact.
- Quick checks passed: normalized2/2/1 exact comparison, retained diagnostic
  consistency, Nix parse/pinned formatting, whitespace, protected-text checks,
  strict MkDocs and declared hooks. Root read the complete two-path diff and
  independently checked first-nine equality and producer patch ID.

Complete twelve-commit series, base52eb to H:

1. f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c docs/process (published, preserved).
2. 1bbc14a49ff1621be8f8e119ba8407f20d9d1cc1 stacked qualification.
3. 991e66366a56d2cdf6df546e6f22b0068856952c BPF.
4. f93fe5193a4cc9618de83341a9565dd4185b14b8 storage.
5. 264b227087910073ea451162848c4e28a5a52563 network.
6. c842a21c4309ec4b1cd20c9e820c7b8e87463dca CORE.
7. 8bad1397b017743dd3424974a0a243511b110beb supplied-stack validation.
8. badf98466ad009cce1374f0d86c20bfa5e4ee80e CI/flake simplification.
9. f2d771a21ee66e8faab5ad0d177783a6b9ca21a5 .2 assembly.
10. 9ef1e35966220ca80fcd34a98d0493390f2da507 request-socket .3/.4 source and
    expectations; differs from c775 only by the .4 arrays.
11. e463c2171789e42de06a6ce7d32a8b9b93299a3f independent filter producer fix;
    patch ID bd4606ad1f86080a789a8e14b4e0a8d6a60618d4 unchanged.
12. 886666660ac269356c2eaa8e131047332e597b66 docs: record livepatch artifact
    inspection; page only, after producer, owns .2/.3 accepted and .4 diagnostic.

First nine objects are unchanged; caused expectation completion is folded into
its reqsk owner, and artifact-result prose follows its producer prerequisite.
Backup retains exact cc3. No WIP/fixup, obsolete approaches or repeated pin/update
streams; no migrations, schema/persisted-format changes or external consumption
of post-f44 OS heads. Request an explicit current whole-history/migration and
update-stream conclusion; reuse previous detailed source review elsewhere.

Documentation route/fidelity: numbered-release facts and operator eligibility
→ kernel maintainers/operators, target reference → existing
`docs/os/livepatches/6.12.113.md`, linked through current process/navigation.
Actual execution receipts remain in D6 evidence. Preserve .1 exact-capture/max
depth1, first effective correction, pivot limitation, 99298 state precondition,
3-before-4 convergence, reverse4-before-3, refusal/recovery and blocked rollout.
No navigation change or volatile artifact identity is added to the page.

Residual gates: fresh .4 and current .1 artifacts, complete capture/prebuild,
ordinary target CI, AMD/Intel-KVM development and release campaigns, older-boot
operation and chosen-baseline staging-lock compatibility. Upstream staging30565844
has a later Nixpkgs lock update; fixed52eb/old-lock diagnostic phase does not
establish publication or integration readiness. No runtime/rollout authorization.


## Latest artifact progress at cc3fcd35

The separately released fresh .3 producer passed (exit0,1619s) at the corrected
review headcc3fcd35, with exact5 redirects/13 KLP imports/2 relocation sections,
all50 ordinary CRCs and complete framework/helper/data/input checks. Root
verified installed module SHA
`fbdbbb41405a7e4d5e11df5f529ab61fa4198980a68580e70e456bb6b196b8e1`
and closure matches=true/no mismatch. Evidence is the final section of
`d6-reqsk-assembly-evidence.md`, digest
`75069e787f4aeeb61d144d49550e72f038ffe9d4ce9b310a3fc8ebfac512a8e0`.
Accepted .2 and .3 outputs remain unchanged. These are artifact results,
not capture/runtime qualification. The first .4 build compiled and linked,
then failed strict inspection on the still-empty import/relocation arrays.
Root verified the retained module and structured hashes and read the two KLP
symbols/six relocations directly. The exact closure is two GLOBAL@0 lookup
redirects, two common-framework imports at0 and one six-record text section;
no unexplained expansion was observed. Receipt:
`.d6-release4-artifact.cc3fcd3.yyEiAQ/`; updated D6 evidence SHA
`88067032131bf998dbc4dd97008b6b4c433428b1ad9fdc3eb8ef24e5b77696d3`.

Owner4 now holds the narrow .4 expectation/target-page/history window under
69151c6b. New artifact-status prose must follow the producer prerequisite in
the final documentation commit. Affected committed-source/history acceptance
precedes any fresh .4 build; no new reviewer assignment or rebuild is active.

## Current review disposition and remedy

Reviewer0's one Blocking history-placement finding is CLOSED at
`cc3fcd3538025f027662325311bf579dffcd65bf` by root's direct mandatory-review
step9 verification; details are in review.md. The final tree remains exactly
`4bcc692053aea2a54b01cc99085dc8459b878c13`. The .2 artifact-status hunks now
follow the producer prerequisite in a focused documentation commit. First nine
objects and the independent producer patch ID remain exact, and all four
producer/output/direct-input identities match reviewed7739475 byte-for-byte.

No final source/prose semantics changed; prior affected General/Scope/Risk
conclusions are retained. Owner4's evidence digest is
`6fe3515ddc2d3b4560e46287f847e019bd3aafdc8f1ca369a50aa5e03a3e81d3`.
The current plan is under
`.d6-closure-correction.7739475.xOtkHx/review-fix-cc3fcd3/`.
The fresh .3 producer released under c90cbffe subsequently passed as recorded
above; runtime remains pending. The packet below remains the historical input
to the completed affected review.

## D6 committed closure-correction review at 7739475

This is an affected review of the completed two-path correction, after quick
checks and before another release-3 producer. Fixed base is
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`; prior reviewed head is
`744f7da3d4edc073547b6e17bf60c1838d1150d2`; final head/tree are
`7739475cf1d266175aef4aa71d3cd169db8144e9` /
`4bcc692053aea2a54b01cc99085dc8459b878c13`. Root verified the clean app,
empty index, exact two-file diff and complete eleven-commit series. The
mutation window is released.

The delta is 64 insertions/38 deletions: `.3/default.nix` declares the first
linked module's exact 13 KLP imports and two relocation section names;
`docs/os/livepatches/6.12.113.md` records the accepted .2 artifact and .3's
rejected diagnostic status. Redirects, payloads, descriptor ownership,
framework/producer/inspector logic, qualification, locks, native pins and .4
expectations do not change. User scope remains the approved security backport
set, with staged request-socket semantics and the simplified existing workflow.
No new subsystem, registry, fallback or exemption is included.

Review is HIGH risk because these expectations admit kernel symbol/relocation
bindings. Retained reviewer0 uses saved gpt-daybreak-blue-latest/xhigh,
read_only. Apply General, Scope/proportionality and Risk/compatibility to the
affected boundary. Architecture is not repeated: there is no changed logic,
abstraction or interface. Review the import names/positions against native
bindings, payload/framework attribution, nonempty relocation sections,
preservation of strict inspection, exact producer-input cascade and evidence
limits. This is not a request to approve the failed module or runtime safety.

Owner evidence: `d6-reqsk-assembly-evidence.md`, SHA-256
`38bedc8040055ebc2a7b8ba0223855630cdbe65c62eb74f641a1b464dec05b86`,
final section "Release-3 closure correction and source history". Retained
first-attempt artifacts are `.d6-release3-artifact.744f7da3.cxH9Hj/retained/`;
new source/check/topology artifacts are `.d6-closure-correction.7739475.xOtkHx/`.
The original empty-expectation closure refused exactly imports/relocations;
the same inspector and retained module match the completed arrays. That second
check is diagnostic consistency only. Fresh .3 bytes remain mandatory.

Quick checks passed: normalized exact 5/13/2 inventory and descriptor union,
retained inspector consistency, parse/pinned formatting, scoped and full
whitespace, strict MkDocs, declared precommit and commit-message hooks.
Root supplied and checked the final page prose with the writing skills.
The canonical plan has one .1-.4 set, 38 oracles, 76 coverage tuples and 84
rows; only sourceRevision changes in the plan, and the matrix is unchanged.
.1/.2 derivations, outputs and direct inputs are identical to the preceding
reviewed topology. .3 changes only generated manifest/header/expectations;
.4 changes the corresponding predecessor-derived inputs. No producer was
realized. The accepted .2 artifact remains bound to its identical producer.

The first nine commits are unchanged. The request-socket owner is now
`c4836f9a1cabca9bb7a710e8211412c22c9a815f`; the independent producer descendant
is `7739475cf1d266175aef4aa71d3cd169db8144e9`, retaining patch ID
`bd4606ad1f86080a789a8e14b4e0a8d6a60618d4`. Published f44 and the fixed base
are preserved. Candidate and final trees are equal; the dated backup retains
the old head. Range-diff SHA-256 is
`d49c3fe27bb92b94f8d7c0ebdea1a62599c953194fbd9593e05ec36efc4907f6`.
Assess the updated complete series and fold, reusing the prior whole-branch
review for unchanged content. No migrations, repeated dependency/pin stream,
post-f44 OS publication or externally consumed OS head exists.

Documentation routing: release inspection/qualification status -> maintainers
and operators, versioned reference -> existing target page and anchors. Exact
attempt hashes/paths/history remain in session evidence. Preserve first
correcting releases, .1 old-capture scope, native pivot limitation, 99298 state
precondition, .3-before-.4 forward and .4-before-.3 reverse, and unavailable
rollout status. No commands, links or source identities changed.

Current-staging lock compatibility remains unresolved at the separately
recorded 30565844 update. No rebase/push/integration, .1/.4 artifact,
capture/prebuild, VM/ordinary CI or qualification is included. Review's outcome
will release only consideration of one fresh .3 producer at this fixed lock.

## Post-review artifact progress

The D18 affected review passed with no findings. At the same reviewed head
`744f7da3d4edc073547b6e17bf60c1838d1150d2`, the separately released revised
release-2 producer exited zero and passed full structured inspection. Evidence
is the final section of `d5-assembly-evidence.md`, digest
`444cc2458fa19ae631473ac17b4bb54f1f3d66a27dfa29a51680a2ec44dd8aa5`.
The exact installed module SHA is
`2904a090781209243722fbe1dda267540ae867daf3e2752902b81b1560c9c705`;
closure reports matches=true with the expected61/359/7 inventory. This is
artifact inspection only. No capture, load, transition or runtime qualification
has occurred. The review packet below describes the earlier pre-build review
boundary; its statements that no replacement producer had run are historical.
Release 3 subsequently compiled and linked, then failed only the empty import
and relocation expectations: exact13 KLP imports and two relocation sections
are accounted for. Its five redirects and other structured fields match;
50 ordinary CRCs match native authority. The failed output is diagnostic only.
Owner4 now has the bounded two-path metadata/page correction and logical fold,
under release `38c73554-dea4-4a1b-bedd-5649a2d5775a`. Evidence is
`d6-reqsk-assembly-evidence.md`, digest
`ef21410e35fd815fd5dd1f4e082615cd828224ca6664fb1ed689222bb612cbf7`.
The correction will receive affected General/Scope/Risk review after commit and
quick checks, before a separately released fresh .3 build. No new producer or
architecture logic is included. .1/.4, full capture/runtime and upstream-lock
compatibility remain pending.

## Current D18 affected-review supplement

The independent HIGH-risk source/history review of the earlier d5fb08e77 range
and the accepted reqsk correction at b17e2983 remain historical authority; see
`review.md`. The one authorized release-2 producer then compiled and linked but
failed structured inspection. D18 corrects only the observed metadata and
producer-admission causes at clean head
`744f7da3d4edc073547b6e17bf60c1838d1150d2`, tree
`2a5244c2a43d833be58565a028e9634b05ffe499`.

The affected review must inspect the 31-path D18 delta and its folds into the
complete final series. Exact retained-object probes establish that `filter.o`
has no functional diff while the changed GSO control emits a diff object. The
catalog now records the diagnostic module's 61 redirects, 359 imports and seven
relocation sections, but no replacement producer has run. The final clean-head
topology is `.d18-final-topology.NPRXd1/`, plan SHA-256
`250ab0043c835b96bada25f0ef1cbbd31051325ea92b35a610e3e3aa459ad4f7`,
manifest SHA-256
`28654e933c9b4ef1baab8403cd1b204966c5a931861491b5dfe4224b08ace178`.
All four producer identities change. This packet requests affected-lane review,
not artifact, capture, runtime, qualification or rollout acceptance.

Review uses fixed base `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`.
`origin/staging` later advanced to
`30565844b628eda7af39e1f540dee9f05558146c` through a `flake.lock`-only
Nixpkgs update. It has no literal feature-path overlap but changes the producer
input contract. The lead explicitly retained the recorded base for this
diagnostic correction; no rebase or evidence relabeling occurred. This head is
not current-staging integration-ready. A later publication/integration package
must compare that lock/input drift and refresh all affected
sourceRevision-sensitive evidence for its chosen baseline.

## Review boundary and requested outcome

Affected independent review of the committed D18 metadata, producer admission,
documentation and final history after the earlier complete source review. This
is not module, qualification, rollout or integration acceptance. All intended
source is clean and committed and affected quick checks pass. Replacement
.1-.4 producer/module bytes, structured artifact inspection, capture, prebuild,
VMs and GitHub CI remain pending and are not represented by evaluation output.

Initiative: `2026-11-18-livepatch-backport-process`.
Tracking: `plan.md`, `state.md`, architect-owned `design.md` in this directory.
Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/

Deliver a source-grounded security-backport process and the approved Linux
6.12.113 additive stack: 36 selected CVEs and four non-CVE prerequisite source
objects. `selection-approval.md` and `candidates.md` are the exact selection
and provenance authorities. User approved existing upstream/stable fixes and
necessary faithful backport/kpatch adaptation, not invented correction logic.
Maintain exact target/source provenance, ordinary operation, refusal, rollback
and recovery. Do not upgrade the native kernel or claim production readiness.

The user additionally requested ordinary CI on older livepatch targets, then
rejected excessive ci.yml/flake.nix complexity. Accepted final behavior: split
the whole flake into focused plain modules; keep ordinary CI's existing role;
reuse the existing standalone livepatch plan/capture pipeline. Reuse normal
ordinary workload coverage only for an exact configured target/stack tuple,
with successful-autoload readiness in the test guest. Different targets use
one conditional serial ordinary consumer. Dedicated native/intermediate/
transition/reverse/oracle qualification remains independent. No cross-workflow
scheduler, status wait, second capture, runner API or per-test module rebuild.
Manual exact-kernel selection runs its ordinary row without assuming normal CI.

Non-goals: production/fleet reads, advisory/email publication, native upgrade,
default-branch integration, deployment/activation/rollout, forced transition,
historical CVE backfill, new schema/registry, and lifecycle actions.

## Exact repository range and complete series

Repository: `vpsfreecz/vpsadminos`, SSH `git@github.com:vpsfreecz/vpsadminos.git`.
Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos`.
Branch: `2026-11-18-livepatch-backport-process`.
Base/staging reference: `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`.
Final head: `744f7da3d4edc073547b6e17bf60c1838d1150d2`.
Final tree: `2a5244c2a43d833be58565a028e9634b05ffe499`.
Only published application feature head: unchanged
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`. No application push is authorized yet.
Implementer0 verified a clean index/worktree and exact head/tree; lead packet
inspection and review invocation remain pending.
The complete base-to-head diff is 233 files, 17,632 insertions/2,032 deletions.
Inspect with `git diff <base> <head>` and each commit, not only the latest one.

```text
f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c docs: add security livepatch backport workflow
1bbc14a49ff1621be8f8e119ba8407f20d9d1cc1 livepatch: support stacked qualification catalogs
991e66366a56d2cdf6df546e6f22b0068856952c livepatch: add selected BPF verifier fixes
f93fe5193a4cc9618de83341a9565dd4185b14b8 livepatch: add selected storage fixes
264b227087910073ea451162848c4e28a5a52563 livepatch: add selected network fixes
c842a21c4309ec4b1cd20c9e820c7b8e87463dca livepatch: add selected core fixes
8bad1397b017743dd3424974a0a243511b110beb livepatch: validate supplied qualification stacks
badf98466ad009cce1374f0d86c20bfa5e4ee80e ci: simplify livepatch regression coverage
f2d771a21ee66e8faab5ad0d177783a6b9ca21a5 livepatch: assemble 6.12.113.2 candidate
c595e3f3dadce202aa63e605785f2ccc59fe5620 livepatch: add staged request-socket fixes
744f7da3d4edc073547b6e17bf60c1838d1150d2 livepatch: inspect changed filter objects
```

## History, update streams and consumption provenance

The published f44 object is preserved. Unpublished development repairs and
source/closure corrections were folded into their BPF/storage/network/CORE
owners. Cross-family supplied-stack validation remains a separate meaningful
contract boundary. Release-2 assembly and coupled staged request-socket
source/catalog/page work remain distinct domain boundaries.

E2's 21-file consolidation is folded into logical CI owner `badf98466`, which
presents the final standalone/shared-capture/readiness design directly. It also
contains the user-requested flake split and component-local check reduction:
these replace the former central CI/check construction used by that behavior.
Please independently assess whether this bundling is justified or should split;
lead acceptance does not waive the history lane. Old add/remove orchestration
and fixup boundaries must not survive. E2 removes409 source lines overall
relative to H2, while adding the explicit split files.

Backup `2026-11-19-livepatch-backport-process-pre-e2-fold` retains H2
`481a76bc47345f34194ee8a4e5029c19eaf665b8`. Candidate temporary commit803372f39
and the pre-D18 reviewed head had exactly equal tree37cafe15. H2-to-pre-D18
source delta is exactly 21 accepted files. D18 then folds emitted local-symbol
positions into the BPF/storage/network/CORE owners, release-2 expectations into
the assembly owner, and release-3 positions plus page prose into the reqsk/page
owner. The three pre-existing package/test paths form the new independent
producer-admission commit `744f7da3d`.

Backup `2026-11-20-livepatch-backport-process-pre-d18` retains exact old head
`b17e2983f129646b99624f176b7fb850c05ce6ce`. The reconstructed tree was proven
equal to the accepted 31-path candidate before the branch moved. The complete
range-diff and disposition are in `.d18-final-history.31OOEy/` and the D18
section of `d5-assembly-evidence.md`. The maintained kpatch patch advances to
real version 4 after direct lineage review; it preserves authorship, sign-off,
the original rationale and the four remaining skips while recording only the
proven `filter.o` admission change. Earlier D15/D17/E1/E2 receipts remain
historical evidence for their exact heads.

No schema/data/persisted-format migrations, dependency-lock/`flake.lock` changes,
native kernel pin updates or generated/channel/dependency update streams exist
in this range. No post-f44 application head was published, released, qualified,
deployed or externally consumed. Historical release-1 cf062322 evidence is
outside the range and proves only its exact captured realization/depth1.
Development-short and release-duration selector evidence boundaries are still
future work; no such evidence is promoted here. Require independent explicit
whole-series, repeated-stream and migration-lineage conclusions.

## Source and compatibility authorities

Linux native target remains `1dfea587406b7dd79973831d1677fb2418e5e9aa`, config8336,
GCC15.3, pinned kpatch. Producer builds each batch against native plus only
that batch's payloads, not cumulative patched source. Runtime stack is ordered
native -> .1 -> .2 -> .3 -> .4, additive replace=0.

Per-release fixes/payloads/oracles/expected functions:
.1=1/1/1/3; .2=34/38/34/61; .3=2/2/2/5; .4=1/1/1/2.
Full plan: one set/four members,38 active oracles,76 coverage tuples,
8 generic tuples,84 rows;38 fixes/42 payloads/71 unique function keys.

The exact .2 replay of38 payloads yields tree
`3c494d92dccb9ac70a37a638d27f540c40f9e64d`,31 files,+472/-193. Only changed
header is include/net/gso.h; full changed-path intersection with the frozen
865 reqsk dependencies is empty. Replay evidence is retained under
`.d15-d17-source-replay.wijIcP/`; composed Git objects belong there, not the
canonical promisor clone (avoid an accidental lazy fetch for unreferenced trees).

Published development Linux source authority uses SSH vpsfreecz/linux; these
heads are published, not merged or final rollout authority. Read their patches
and source as needed without changing refs:

| Adaptation | Exact Linux head | Native base |
| --- | --- | --- |
| CORE |2904ad84b510af32ee889812560861507059ce2c |1dfea587... |
| waitid |43dbddcc2b98635014f3af37ad712d38991b92dd |1dfea587... |
| pivot-root |6d5a58005bd774f93600580925517da48d4842be |1dfea587... |
| network closure |5c8e1987e80cff7ca6187c59d538a03802819334 |1dfea587... |
| reqsk split |564f9982a87625e006b8465bdb4a7deb51cf55e0 |1dfea587... |
| PIDNS prerequisite chain |7d8430b9bc0d47578d0146d0d924c1d6ef355ba7 |1dfea587... |
| metrics extack lifetime |f62db2f88d7bd211a7eb95aae4ad55d89ff0d206 |1dfea587... |

Evidence/provenance and actual patch application are in D5/D6/D10/D11/D12/D13/
D14/D17 records. The OS descriptors and42 payloads carry exact authorities.
Canonical stable prerequisite order4b -> localized existing4a52 -> pristine30b
must remain faithful; no task layout/header ABI is changed by localization.
.3 timer+lifetime must converge before .4 lookup; reverse remove/converge.4
before.3. Empty source-function lineage is not permission to ignore semantic
ordering. No coordinated running-node update is required by authoring these
candidates; actual activation requires separate qualification/approval.

Key residuals to inspect in source and retain as later artifact/runtime gates:
- .2 exact61 redirect inventory, BPF shared15/11 CRC warnings, network21,
  storage7, bridge new helper, Ceph internal helper, framework carrier separation.
- do_wait16-byte jump-table/two relocations/matching40-byte KLP record; legacy
  --klp-arch outputs are explicitly excluded from evidence for Linux6.12.
- pivot x64/IA32 wrapper call/return tracking; configured x32 off. Already-entered
  native calls may remain exposed until return; transition0 is not drain proof.
- metrics new extack message must escape only in caller-owned storage, old four
  messages native-persistent via KLP relocation, NULL trace parity retained.
- CVE99298 activation does not repair old FIB/dst/TCP-cache/socket state.
- .3/.4 complete framework/import/relocation/module identity and emitted overlap.
- full AMD and Intel/KVM, older-boot/new-userspace and per-boot runtime gates.

## Interfaces, ownership and consumers

Catalog/validation authority: os/livepatches/lib and batch descriptors/series.
Producer/inspection authority: os/packages/livepatch-module and pinned kpatch.
Manager authority: existing services.live-patches and live-patches CLI; no new
runner/capture protocol. Canonical tools remain discover.sh/capture.sh/verify.sh.
The standalone workflow fans out to dedicated profiles and ordinary consumers
from the same verified capture. Exact normal tuple coverage is a subset decision,
not whole-plan byte equality, and does not assert another workflow passed.

Flake public testFramework/tests/testsMeta/config/package/check/shell/module/lib
shapes remain equal. In-repository consumers include test-runner/nix evaluators,
normal CI, livepatch workflows and NFS/manager fixtures. The pinned production
impermanence upgrade constructor is explicitly outside the current classifier;
its existing labels are preserved, without changing upgrade machines/scripts,
configuration=null dependency semantics, integrity assertions or selection.
External test-framework consumers such as vpsAdmin should be discovered from
current imports/pins, not an invented consumer catalog; reviewer may inspect
canonical local repositories read-only. No Ruby runner/osvm API, schema or new
option contract is introduced by E2.

## Documentation routing and fidelity

| Topic | Reader/class | Authority | Evidence or pending applicability |
| --- | --- | --- | --- |
| Security selection/approval | maintainer reference/how-to | docs/os/livepatches/security-backports.md | process/skill entry links; exact selection receipt |
| Numbered release, verification and recovery | maintainer/operator reference and reusable operations | docs/os/livepatches/process.md | source-grounded capture/manager contracts; ROOT final E2 prose pass applied |
| Target-page authoring | maintainer reference template | docs/os/livepatches/template.md | preserved coverage, first correction, compatibility and qualification obligations |
|6.12.113 release facts/status | target-specific operator reference | docs/os/livepatches/6.12.113.md | .1 historical captured proof only; .2-.4 authored/unqualified/unavailable; D18 diagnostic inventory and pending fresh-build wording |
| Agent routing | maintainer development route | skills/manage-livepatch/SKILL.md | process/template/policy/tools links |
| CI coverage and normal boot readiness | maintainer process reference | process.md regression subsection | actual code, exact tuple tests, final324-row inventory; runtime gate still unexecuted |
| Individual command/results/head provenance | session execution record | state.md and linked domain/E2 evidence | not substituted for durable project reference |

Root applied vpsfree-user-facing-writing/humanizer-en after settled facts. Existing
capture commands, links, anchors, safety and recovery constraints are protected.
Root's earlier writing pass and the D18 exact writing pass preserve existing
capture, safety and recovery contracts. Declared MkDocs1.6.1 at final H exits0
in1.18s with only the three existing informational nav omissions. Output is
`.d18-final-docs-site/`; the log is in `.d18-final-history.31OOEy/`.
Final review should assess current docs/link fidelity.
No KB production write or public advisory is included.

## Final quick-check evidence and limits

Historical E1/E2 source-check record: `e1-target-ci-evidence.md`, SHA256
`e8f0de5301e3189c9f963d6bff19244a8a4fa4dde2649a894ef4ead530827678`.
Its receipt manifest `.e2-final-check.d5fb08e7/final-packet.sha256`, SHA256
`17d19f945be0baed41c2ba3dfc85f13599f57fed59071d6b144fe76c6b5bd8e5`.
Root verified those manifest contents and literal inventory counts at their
exact source head. D18 changes no CI/test selector behavior; it does change
all producer identities and has the following affected evidence.

- The exact retained `filter.o` CDO returns status3/no output and the changed
  GSO control returns status0/nonempty. Receipt SHA-256 is
  `b156ad5b33a3c4154930af296f3f43ed63d416247834d3aabbc6d65d85291652`.
- Candidate normalization matches the rejected diagnostic inventory exactly:
  61 functions (20 global@0, 41 local@1), 359 imports and seven relocation
  sections. All four BPF descriptors own the same 15-function local group;
  release3 changes only `reqsk_timer_handler` to local@1.
- Existing inspector tests pass18/18. The final tree is byte-equal to that
  checked candidate; no probe, compiler, CDO or broad inventory was repeated
  after history-only reconstruction.
- Every final commit passed declared Nixfmt pre-commit and commit-msg hooks;
  no bypass. D18 and full base-to-head whitespace checks pass. Every message
  line is at most80 columns.
- Final canonical topology sourceRevision is
  `744f7da3d4edc073547b6e17bf60c1838d1150d2`; plan SHA-256 is
  `250ab0043c835b96bada25f0ef1cbbd31051325ea92b35a610e3e3aa459ad4f7`.
  Normalized plan/catalog and the matrix match the candidate; all four producer
  drv/out identities change. Each direct-input list replaces exactly kpatch,
  build header, manifest and expected-inspection JSON, with all other input
  roles unchanged. `.d18-final-topology.NPRXd1/` is evaluation-only and
  realized no kernel, kpatch or producer.
- D18 range-diff and disposition are in `.d18-final-history.31OOEy/`.
  Published f44 is unchanged, the old head has a dated backup, and no obsolete
  fixup/WIP or migration/update stream remains in the final series.
- Pinned-B4 full precommit RuboCop/Nixfmt and commit-msg hooks passed for the
  earlier source boundary; no bypass.
- Nix parse/format, YAML/actionlint, shell syntax and relevant ShellCheck pass;
  ci-tool-closure retains baseline-identical SC2053/twoSC2034 status1 warnings,
  not a clean lint claim. Both changed interface tests pass directly.
- Public shapeSHA0512912453fc950001169f763bb389112eded1e2dbba5039f99a5b6d4f68117d
  equals pre-split baseline. Final shape.diff empty. Source-dependent CI/QEMU
  paths intentionally track the new source root; no artifact equality inferred.
- Rooted exact locked nixpkgs input retained; final testsMetaAll/inventory exit0
  in464s. 324 unique ordinary rows=311eligible+13excluded, no unknown/null.
  Reasons: configuration-bypassed5,firmware4,no-vpsadminos2,manager fixture1,
  activation fixture1. Normal unfiltered and regression row lists byte-equal
  SHA9bf408f4447087a39eb606367f5bef7d81733a9e95dd2803302d30d7767b8965.
- Normal reference twice equal, SHA
  bd48a90bca15fe862836abcf9601a328fc9a6a4422c00e684f7f32b866b11f2f:
  latest stable6.12.118, automatic load true,no selected members; target6.12.113
  correctly uncovered. Optional lanes and manual behavior remain unchanged.
- Evaluation-only NON_ARTIFACT fixtureSHAc44c4b75e53153983506f15ae17fc4048d5a3272f7a931114e479421fd3b8ef3
  derived from actual topology/targetId; forbidden capture/verify/runtime input.
- Representative kernel/namespaces derivation graph4549paths inspected only;
  includes expected target kernel+four producers, no prebuild/realization.
- Final admitted focused selector/regression/qualification batch exit0 in158s
  (2+3+153), all33 manager tests pass. Graphs contain no real target kernel,
  kpatch or producer (named synthetic failure fixtures only).
- Failed diagnostic wrappers, the rejected module and fixtures are retained
  separately and are not successes. All owned handles are terminal; source is
  clean at final H.

No accepted current .2-.4 module bytes or successful structured inspection
exist. The retained release-2 module is rejected diagnostic evidence only.
Source/object probes do not prove absence of unresolved relocation,
CRC/load incompatibility, persistent-data escape or transition failure. Do not
promote synthetic checks, NON_ARTIFACT hashes or historical failed producer logs
to module/runtime evidence. A later artifact check phase needs exact H/input
binding, fresh graph and explicit release. No long campaigns start here.

## Independent review assignment and decisions

Overall risk HIGH: privileged kernel behavior/security fixes, transition and
rollback order, mixed boot/userspace, host manager and CI/recovery contracts.
Selected independent reviewer: reviewer0, saved gpt-daybreak-blue-latest/xhigh,
read_only review purpose. No model/effort override; no nested reviewers.
The earlier complete four-lane review remains recorded in `review.md`. This
follow-up requests affected review of General, Architecture/repetition,
Scope/proportionality and Risk/compatibility because D18 changes metadata,
producer admission and final history. Independently inspect the complete range
and affected consumers,
with explicit history/update-stream/migration and documentation-placement/
preservation conclusions. Findings ordered Blocking/Important/Advisory with
concrete files/lines/commits and consequences, plus residual gaps.

The prior DRAFT's artifact-before-review list is superseded by the now-complete
committed-source/quick-check boundary. This review does not waive artifact
inspection; any later source/design change is reconciled under the skill's
narrow-fix/affected-lane policy. Long CI/VM qualification, physical capture,
publication, integration/deployment/activation and lifecycle authority remain
separate. No source edit/build/push is authorized for the reviewer.
