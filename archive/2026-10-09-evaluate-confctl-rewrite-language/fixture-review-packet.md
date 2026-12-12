# Final affected review: canonical fixtures and preseed gate

Status: committed and quick-checked at `278ec81a77230f9a255d4fe4223c23f5c553f8cb`. Worktree/index are clean;
all 161 frozen application paths still match inventory SHA256
`6d0c716641fc566ea77f7c7e9024f6ed198bd7af127aee3bc9ec1714b5661d87`.
Active Overcommit Nixfmt and commit-message hooks passed (width advisories remain
within the required 80-column limit). No construction or runtime acceptance is
claimed. The default-shell entry realized only its shell support derivations;
this was commit preparation, not a developer-shell measurement.

Full branch base: `cc40679d267165aecfa569128438bb55fe910268`. Complete chronological series:

```text
a57a9bd37827842e21c3e34693449d6eb57b8557 docs: catalogue confctl compatibility contracts
c2cc543a153fb524c2961a0df9f14acee0c5e2e1 tests: characterize installed confctl executables
25ddde9bbd238f2cbcf355b677dfe7725664a160 experiments: add a bounded Go confctl prototype
278ec81a77230f9a255d4fe4223c23f5c553f8cb Add isolated real-tool measurement fixtures
```

The complete final diff is [fixture-final-diff-v17.patch](evidence/fixture-final-diff-v17.patch).
The affected delta from reviewed parent `4773f6a08734e7c06abfb73eabf625d493f05552` is
[fixture-affected-diff-v17.patch](evidence/fixture-affected-diff-v17.patch).
All previous fixture assembly/canonical/serialization iterations are consolidated
into the fourth owning commit; failing operational receipts remain outside Git
history. No migrations, releases, production deployment or externally adopted
schema predecessor exists. Request explicit whole-series/history/migration
conclusions as well as all four affected-lane findings.

Quick evidence: 17 actual-comparator/setup tests passed in 122.388s; unchanged
source inventory rechecked after hooks. All nine v17c inspection stages passed
in 43.909s: exact owning `builtins.toJSON` producer string, canonical/raw/client
invariants, six identity contexts/digests, four generated configurations and
four normalized registrations with empty references. Eight actual pinned Nix
NAR hash commands prove each original/normalized pair equal; complete tree byte
and executable-bit comparisons pass. Source-only acceptance receipt is
[fixture-source-acceptance-v17c.json](evidence/fixture-source-acceptance-v17c.json).
Accepted synthetic inventory is the exact emitted file, SHA256
`66057424980149f6c2ee44f95becfabcfa47bebbf47ed69458a9af5bb80a19dd`;
its runtime agreement remains pending. Prepared inspection expression/checkers
are evidence tools under `/tmp`, not application code or a replacement serializer.

The user requested the measurement-first implementation and preservation of
user-facing confctl behavior, with reimplemented extensions. The bounded Go
prototype, 41 selected reference cases and replay measurements are already
complete. The first isolated real-tool run stopped before timing because the
synthetic configuration had store-backed working-file symlinks and inconsistent
URL/lock paths. Archive metadata and eight exact archived flake/lock files
establish those fixture failures. They are not Ruby/Go performance mismatches.

The accepted correction is owned by tests/compat/real-local. fixture.nix
interpolates each raw source once and reuses that contextful spelling for URLs,
fetchTree and both lock paths. image.nix retains raw evaluation/client inputs,
constructs regular writable copies only under the four working configurations,
normalizes immutable configuration-source trees for direct confDir/self, and
emits expectedRuntime schema1 from that evaluation. Original generated configs
and source dependency references remain retained; normalized trees add exact
sourcePath/NAR receipts. JSON identity
records use outputPath and drvPathSha256; output contexts are preserved and
hash-only derivation identities add no derivation closure.

entry.sh compares all four runtime projections with that preseed before metadata
queries or cache builds. It checks matched local output/reference availability,
metadata digests, N1 key/seed environment, immutable input inventories and tracked
file sets. Its existing captured flake metadata must match the normalized
source path and NAR before timing. A fresh passed receipt is required before compat-real. Query failure,
identity mismatch, missing output or mutation stops before timing. Focused tests
exercise the actual comparator and owning shell segment with disposable files
and command stubs. Actual pinned-Nix serialization checks the producer and
runtime projection rather than relying only on handcrafted JSON records.

Affected files are real-local/{fixture.nix,image.nix,entry.sh,README.md,
preseed_gate_test.py}. The launcher, client executables, protocol, ordinary Ruby
package/defaults, 41 reference observations and normalizers are unchanged.
The old tools/native packages are reused by exact store identity; importing the
edited harness package to obtain a new measurement client is excluded.

Review all four affected lanes: general, architecture/repetition,
scope/proportionality, risk/compatibility. Overall risk is high because the gate
controls host test provisioning and the validity of performance conclusions.
Use retained independent reviewer0, Sol/xhigh/read_only, without overrides.
Review source directly; no runtime commands, writes or nested agents requested.
Read the mandatory review skill, all four lane references, applicable workspace
routes, repository AGENTS and the controlling design addenda.

The prior full review and storage affected review remain applicable to unchanged
code; direct requested fixes are recorded in review.md and state.md. This change
adds a new producer/consumer gate and canonical source boundary, so it requires
an affected committed review rather than a step9 confirmation. Independently
assess the complete base-to-head series and final diff, with explicit obsolete
history and migration conclusions.

No migrations, release, production deployment, downstream pin change or external
schema/SDK consumer exists. Internal schema1 is unreleased and rejects malformed
old string records; there is no compatibility shim for abandoned fixture
iterations. The final fourth commit contains the single final fixture/image/
launcher design and its supporting tests/docs. Earlier failing source snapshots
and operational evidence remain session artifacts, outside feature history.

Known limits: source and stub checks cannot prove OCI, real SSH, runtime identity
agreement, cache readiness or timings. Exact synthetic outputs need a separate
complete dry plan and bounded realization after review. New image identity
requires a new private tuple and capacity checks; retained failed/ready roots
remain untouched. No cleanup, rootful/host-store/network fallback or changed
runtime flags is permitted. Shell activation remains blocked on exact cached
receipt mappings and is outside this affected source patch.

Quick evidence, complete four-commit inventory, final/affected diffs and exact
head are recorded above. Review remains pending; no integration work is running.
