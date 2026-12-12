# Final committed-deliverable review packet

Status: prepared for assignment; all intended substantive changes committed,
clean worktree and quick checks passed. Integration/measurements follow final
review and finding reconciliation.

## Outcome and scope

The user asked to implement a measurement-first language evaluation and preserve
behavior for an eventual drop-in confctl replacement. User extensions must have
a new implementation path; compatibility with their Ruby source/API is excluded.
The accepted package is an experiment, not an operational replacement:

- Source catalogue of all29 builtin leaves and cross-cutting contracts.
- Independent installed-executable Go harness,39 accepted Ruby observations,
  causal process comparison, explicit normalization and retained raw evidence.
- Separately named confctl-go-prototype: root help/static inventory, ls and
  status --generation none. Other execution modes reject before effects.
- Minimal executable extension protocol/SDK and both known site handlers.
- Controlled replay benchmarks and a rootless real-local Nix/OpenSSH tier.

Interactive latency is the priority. No numeric go/no-go cutoff was accepted.
No native deploy, production target, configuration pin, default-package switch,
Ruby/node-helper removal, Overcommit replacement or deployment is included.
Ruby-free normal tooling and hook migration belong to a later rewrite slice.

## Ownership and branch

Session:2026-10-09-evaluate-confctl-rewrite-language.
Workspace:/home/aither/workspace/ai/vpsfree.cz.
Repository:confctl; worktree:worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl.
Base:cc40679d267165aecfa569128438bb55fe910268.
Final head:cb57d8ae1cb5590cc9c4ac72d8ce58f9a4e6fdab.

Complete chronological series:

1. 76a8b15a798bd79242e6acb515faad640022a1e8, source catalogue.
2. 87f8fbed7d768dda2fb014c34cafa3d4f1e66fc9, harness, fixture/oracle provenance, replay measurements.
3. 61f3d5bf71baae58bfd58129b9382723f1a4533f, bounded native core/SDK/site handlers, additive packaging.
4. cb57d8ae1cb5590cc9c4ac72d8ce58f9a4e6fdab, isolated real-local tier and tools export.

Inventory: /tmp/2026-10-09-evaluate-confctl-rewrite-language-review-series.txt.
Final binary diff: /tmp/2026-10-09-evaluate-confctl-rewrite-language-review-final.diff.
Final diff:157 files,22725 insertions; the majority are immutable JSON corpus
fixtures/expected evidence. The real driver export enters with its source in
commit4. Shared installed-process capture stays in the independent harness.
The catalogue links later corpus additions; prototype/UI help snapshots retain
intentional final blank lines copied from Ruby. All precommit/commit-msg hooks
passed; <=80-column commit bodies have advisory inherited72-column warnings.
Configuration ae670dc0d4a5d43adf9560da1a6a0a35925cd2e5 is read-only oracle material.

Architect0 owns design/source catalogue; implementer0 owns application/harness;
lead coordinates acceptance, writing, checks and commits. Reviewer0 is independent,
read-only, retained gpt-6.1-sol/xhigh; omit overrides. High risk: executable IPC,
owned-process cancellation, extension state writes, and isolated host/Nix tests.
Applicable lanes: general, architecture/repetition, scope/proportionality,
risk/compatibility. Read the mandatory-change-review skill and all four references.

## History and migration provenance

No migrations, release, production deployment, external SDK consumer or pin update.
Existing JSON/Nix site paths and formats are preserved. Normal Ruby package stays
unchanged. The experimental module has no published release. No old Ruby fallback
or facade is retained. All superseded working iterations must enter history only
as the final coherent implementation. No superseded committed approach, pin
stream, fallback, transitional schema or branch-only migration remains.
Experimental source fixes were incorporated before the four initial commits.
No default branch integration, release, deployment or external use occurred.

## Interfaces and consumers

Confctl owns the unpublished github.com/vpsfreecz/confctl/experimental/extension
SDK, FD3/FD4 JSON-RPC2 transport (protocol major1) and core services. Current consumers are the
packaged site binary, hook-driver and tests; production configuration still uses
original Ruby scripts. Source consumers and pins should be checked independently.
CLI/Nix/OpenSSH/state contracts remain with their source owners.

The earlier extension-system.md is a broader proposal, not the prototype's full
implemented API. Current executable registration has no new operation lock,
automatic retry, worker cap, normal command timeout or output cap. Explicit
cancellation's accepted experimental policy is TERM,2s grace,KILL/wait; driver
containment is separate. Trusted extensions can write directly, and local SSH
cancellation does not prove remote termination.

## Documentation and evidence

Project:docs/compatibility/{README,commands,interfaces,fixtures}.md;
tests/compat/README.md; tests/compat/real-local/README.md;
experiments/confctl-go/{README.md,extension/README.md}; root README pointer.
Session design.md, extension-system.md and real-local-tier.md supply rationale
and operational preparation. State.md owns temporary results and rollout status.

Ruby reference source/package/tool/fixture/normalizer provenance is checked in at
tests/compat/expected/provenance.json;39 normalized expected records are verbatim
accepted originals. Raw captures remain externally retained and hash-indexed.
37 cases use the packaged CLI,2 original-hook adapters. Those adapters characterize
handlers, not native deploy/rediscover ordering. Broad families remain S/U.

Quick final evidence: fresh /root/check_post_fix39 passed all10 stages in141s:
consistent tools/oracle/hook/native package rebuilds with whole-module test/vet,
both module race checks, whole RuboCop and Nixfmt, and all39 differential cases.
Prior RSpec66 examples/0 failures still applies; production Ruby is unchanged.
TSV /tmp/2026-10-09-evaluate-confctl-rewrite-language-post-fix-checks.tsv;
raw outputs/manifests /tmp/2026-10-09-evaluate-confctl-rewrite-language-candidate-post-fix39.
Source inventory v3 SHA84932ef3ea642d354195954b968f395e9834535c9ca3443f2478aa121432fbdd
checks unchanged after commits; architect docs checked separately. No expected
record or normalizer was changed to satisfy the Go comparison. Initial invalid
JSON-value diagnostic and numeric reverse-service boundaries have regression
tests. Do not infer broader corrupt-JSON classes or full CLI parity from this.

Rootless private Podman info/unshare gate passed; UID0 maps to unprivileged host UID.
Real-module source-only metadata evaluation passed. Image, OCI/store/SSH gates and
timings remain unrun. Review those plans before execution; no host store/daemon/
home/agent mount, host networking or rootful fallback is allowed.

## Acceptance and residual boundaries

Require zero unexplained mismatches in the implemented39-case boundary, meaningful
failure/cancellation tests, no unexpected effects, and honest untested coverage.
Review normalization for hidden behavior loss and benchmark acceptance/distribution
logic. Fixture overhead remains artificial external work; critical-path spans are
not removable local time. RSS is child rusage, not live aggregate memory peak.

Broader malformed-state/missing-target/spawn-error equivalence and every leaf-help
variant are not claimed. Successful handled SSH failures must still save kernel
state and exit0; global cancellation/protocol failures must prevent subsequent
hook mutations/save. Include whole-branch history and explicit no-migrations
conclusions. Findings must name severity/lane/evidence; do not spawn reviewers.
