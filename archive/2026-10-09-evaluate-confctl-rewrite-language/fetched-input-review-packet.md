# Final affected review: fetched confctl input for direct preseed

Committed clean head `1d088845df8276514d5d2e37c8262dc68090e30a`, base `cc40679d267165aecfa569128438bb55fe910268`. All 161 frozen paths match
v19b source inventory SHA256 `5ae797f2fadaac5ce8644c282b5826e2684a064b95c60190790f36a937f006a8`
after active Overcommit hooks. The index is empty. The comparison capture is current. An SSH fetch after commit confirmed upstream
master remains the pinned base and the remote feature head remains4773f6a;
no rebase or target change was needed.

Review all four affected lanes: general, architecture/repetition, risk/compatibility
and scope/proportionality. Overall risk is high because the producer controls
host fixture provisioning and measurement validity. Retain independent reviewer0,
Sol/xhigh/read_only, without overrides or nested agents. Read the mandatory review
skill and all four references, applicable workspace/repository guidance, and the
accepted design.md section “v18 rollback mismatch: direct fetched-input representation”.

The requested outcome is the accepted measurement-first experiment, preserving
user-facing CLI/state/Nix/SSH and reimplemented site workflow behavior. This final
source correction is bounded to image.nix and its owning README: fetch the unchanged
oracle source as a Nix input object and pass it only to direct inputs.confctl.
Original raw module/Nixpkgs inputs and measured clients remain fixed. No production
Ruby library, extension protocol, fixture bytes, entry/comparator, launcher,
normalizer or reference record changed in this delta.

The post-review private Git probe refused at N1 autoRollback identity. Independent
nonrecursive schema4 records establish identical script bytes and all builders,
arguments, package inputs/substitutions except copied-file versus whole-source
src dependency. See [diagnosis](evidence/rollback-input-diagnosis-v18.json).
The corrected complete derivation now equals the retained runtime node; exact
source/context and actual standard image encoder checks pass. Every producer
field except its two rollback references is unchanged. New accepted inventory is
verbatim actual emitted bytes, SHA256 `fd97ac66c7fc06d4ea7f3d5bf8a89cdd7954f3c98015d40fa8e23cb2f14c7660`.
See [source/producer acceptance](evidence/fixture-source-acceptance-v19b.json).
This proves source identities only; fresh all-four Git agreement is pending.

All six v19b stages passed. Raw per-stage streams/status are authoritative;
first bundle stage41.216s. Outer watcher files are reconstructed; its unsupported
34.3s total was withdrawn. This limitation and correction receipt are linked in
acceptance. No stage result relies on that total. The earlier v19 assertion
failure is retained, not counted as a pass. Existing eight NAR/four empty-reference
registration proofs apply to unchanged source objects; they were not repeated.
The 19 v18 comparator/setup tests passed in132.092s; entry/test files are unchanged.
F-I1 owner-executable inventory fix was inspected, checked and closed under step9;
see [closure](evidence/fixture-review-closure-v18.json) and fixture-review-report.md.
This fetched-input boundary is new and requires affected review, not F-I1 confirmation.

Complete chronological branch history:

```text
a57a9bd37827842e21c3e34693449d6eb57b8557 docs: catalogue confctl compatibility contracts
c2cc543a153fb524c2961a0df9f14acee0c5e2e1 tests: characterize installed confctl executables
25ddde9bbd238f2cbcf355b677dfe7725664a160 experiments: add a bounded Go confctl prototype
1d088845df8276514d5d2e37c8262dc68090e30a Add isolated real-tool measurement fixtures
```

[Complete final diff](evidence/fixture-final-diff-v19.patch).
[New two-file delta from committed v18](evidence/fixture-affected-diff-v19.patch).
The earlier final branch/full and storage reviews remain applicable to unchanged
first-three commits and unchanged real-tool isolation/launcher. Review the final
base-to-head series and diff explicitly for obsolete history and migration lineage.
The fourth logical commit owns the isolated fixture/launcher and supporting tests/docs;
all obsolete unmerged assembly/canonical/storage iterations and requested fixes were
folded into it. No abandoned dual path, dependency-update stream or compatibility
shim remains. No migrations; no released, deployed or external schema/SDK predecessor.
No production consumer pin was changed; normal configuration still uses Ruby.

Owner/consumer: tests/compat/real-local owns direct fixture evaluation, image manifest
and untimed runtime consumer in entry.sh; compat-real receives gated work copies.
The unchanged original mkConfctlOutputs produces the seed helper from inputs.confctl.
This correction delegates source fetching to Nix and preserves original helper code.
No library patch, replacement helper, fabricated self revision, context stripping,
expected-literal override or new framework was accepted. Only actual emitted identity
is accepted. Existing outputPath + drvPathSha256 schema/context invariants remain.

Non-goals: native deployment/full generation support, all29 command runtime parity,
Ruby source API compatibility, full-site/kernel builds, WAN/fleet speedups, changing
ordinary hooks/default package, production deployment or default-branch integration.
41 selected comparisons (39 CLI +2 original-hook adapters) and replay measurements
are bounded evidence. No current Go/Rust cost comparison or Rust prototype exists.

Residual gates before timing: affected review disposition; fresh four-scale private
Git metadata/projection match using literal entry code and pinned tools with private
HOME/XDG/no credentials/remotes and host-only IFD=false; complete bounded plan,
image/archive/closure/client/config checks; new private tuple with reserve/budget
checks; corrected-container OCI/SSH/cache and all-four pre-timing receipt. Previous
image isolation cannot certify the new image. No build/import/probe/timing operation
is running. Old tuples/failures/evidence remain untouched. No cleanup/lifecycle action
or network/privilege/host-store fallback is authorized. Shell timing remains blocked
on exact cached environment mapping receipts and is outside this correction.

Return independent findings by severity and explicit four-lane/history/migration
conclusions. Read-only source/artifact inspection only; no Nix, tests, probe/build,
application/tracking writes or lifecycle actions requested.
