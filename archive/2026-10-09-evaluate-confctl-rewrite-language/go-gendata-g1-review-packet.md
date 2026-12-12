# G1 final committed private-generator review packet

Review the completed private gen-data projection/fixed-file capability, all
four lanes, before longer integration. This does not enable the public CLI or
implement auth/API transport. G2P provider implementation is now independently
owned by implementer2; inspect immutable G1 objects, not active provider WIP.

Session `2026-10-09-evaluate-confctl-rewrite-language`, workspace
`/home/aither/workspace/ai/vpsfree.cz`, adjacent plan/state. Repository confctl,
canonical immutable objects `repos/confctl.git`; worktree confctl-gendata and
branch `<slug>-gendata`. Baseline bbde13f86ff6dae3f63c3b4de7ad5446a2907851.

Complete G1 series:

- b14e461b63d3953ba273c157dd46ed44ef85ea6a, shared ordinary map layout prerequisite,
  parent bbde13f, tree c691a8f9040b1fbc6dda622e62573ab3a2a1f8c5.
- abeb8cdb897d317e27567f59ed55d8111a436c2b, private projection/files,
  parent b14e461, tree 93b972d9d5cf45f6739a9ac5722485b07023d8bd.

The shared prerequisite is content-identical to tooling's177899d and was
already reviewed there, with three Important formatter findings. They are
accepted and corrected by ec07106fadddab33c96ba5830add134690cb9290, followed by
2387ec00135fa73d68b1e561d1497589b4c6861c's actual G1 failure/SDK/site/tagged
regressions. Both correction commits are committed and released, final tree
d25fc95bd98674be1662a97c5f7d983737f070eb. Read that final corrected provider and
the G1 consumer regression as current context. Reviewer1 retains affected
general/risk/material-architecture review of the new shared scalar/list/key
contract plus docgen consumers; do not substitute this G1 review for that
separate affected review. Here assess G1's full private production capability,
its interfaces/consumer effects and complete unit history. Report any serious
shared issue encountered; shared review ownership is not an exemption.

Released handoff and exact immutable diffs:
/tmp/2026-10-09-evaluate-confctl-rewrite-language-nix-literal-correction-implementer2-v1/completion.md.
Its g1.diff is 57821B SHA256
63705217ff82591404d320ccd2c5798e1e0688f84ead5a930fe0b5ef2e4e8963;
shared.diff and consumer-tests.diff contain complete correction commits.
Inspect complete series/diff directly from canonical Git objects as well.
Earlier unpublished projection-only/coherent iterations were consolidated;
old receipts/refs remain provenance. No known merge/release/deploy/external
intermediate consumer, migration, state conversion or repeated dependency,
channel, pin or generated-update stream requires obsolete history. Independently
assess those conclusions. Final assembly must include the shared prerequisite
and its correction once, followed by consumers, without retaining parallel
worktree copies or obsolete implementations.

G1 owners: internal/gendata/{generate,files}.go and tests, plus
internal/core/gendata_format_test.go integration. The common formatter lives
in internal/core/extension.go, used by gen-data, docgen and SDK/RPC. The G1
Generator receives Source and Literal interfaces. There is no API client,
credential store, CLI/inventory ownership or second serializer in G1.

Acceptance/source context: held G1 source design and current completion
supplement G1/G2, actual Ruby gen-data/NixFormat owners and narrow private tests.
Field distinguishes missing/null/value. Preserve consumed exact integral
json.Number IDs/prefixes and nullable strings, dereferenced association errors,
source per-machine ShowVPS/request/projection order, inclusion without invented
managed/carrier filtering, last duplicate FQDN replacement, one network
response and family/list order. Lexically sort maps in the injected formatter.
Projection finishes before the fixed .new opens; rendering follows that open,
with close exactly once on formatter failure, actual sibling/alias residue,
no rename after failure and no mkdir/automatic rollback/cleanup. All saves
containers before any network behavior and retains that replacement after a
later network failure. Distinguish docgen's render-before-open contract.

High risk: persisted Nix files and partial replacement/alias effects feeding
site configuration. General, architecture/repetition, scope/proportionality and
risk/compatibility apply. Retained reviewer2, Astra/xhigh/read_only, purpose
review, thread 01a131fc-bbe6-7ce1-86c7-0e0d61bebc5f. Reviewer0 is occupied with
H3, reviewer1 retains the open T1a correction workflow; reviewer2 has completed
HC and is the next eligible independent member. No overrides/nested reviewer.

Owner released historical quick receipts are
/tmp/2026-10-09-evaluate-confctl-rewrite-language-gendata-unit-v1/formatter-split-v1/split-final-handoff.json
SHA256 cffcb8b2689bd32c00f1ff585131841f6e9a4366051413c51c9717638b249ebe
and coherent-handoff.json SHA256
d51a295a2c5afdca0646a444d880b296381452286f8fb097b38e4fb1748a9759.
They bind the split source, focused tests/vet/normal hooks and the identical
pre-split full gendata/core/cli pass0.036/22.700/0.079s. No separate raw original
G1 hook log survives in that root; JSON receipts record the result. Preserve
that provenance limit rather than fabricate it. Source-derived fixtures are
predictions, not original captures.

Current corrections' focused scalar/key/list/SDK/G1 tests pass0.131s;
gendata/extension0.047/0.013s; core/gendata/extension vet and tagged compile-only
pass. Follow-on actual G1 failure tests pass0.015s, existing close/error
seam0.009s; tagged compile-only0.010s selects no semantic tests. Actual normal
hook logs and focused follow-on logs are released in the correction root.
Initial broad Overcommit missing-RuboCop and Nix-daemon shell failures remain
failures. Declared cached Go1.26.5 and selected proper hook tools are explicit;
no shell/package pass is inferred. Site WIP was snapshot-bound and restored
only at its exact owning path around the minimal correction commit, preserving
index/other WIP, so no framework stash/reset/bypass was invoked.

Production provider/auth/lazy source decode and public CLI remain G2. Exact
raw source schema/order must be tested there: unused network fields are not
eagerly validated; malformed host metadata must not provoke extra association
requests before its source access. Real Nix/site/backend/package/mixed-version
acceptance is still separate and follows relevant committed review. No new
formatter docs are required beyond the shared extension contract and owning
generator comments/tests/current user guide; assess discoverability independently.

Read mandatory-change-review skill/all four references, applicable workspace
routes/repository AGENTS and entire immutable scope. Review directly without
writable checks, API/Nix/Ruby execution, source/tracking edits, held evaluator
or handle79393 access. Report exact committed findings and distinct lane,
full-unit history/update/migration/provenance conclusions. Lead owns recording
and remediation. No whole-product readiness, publication/default integration,
deployment or lifecycle action is authorized; Ruby remains operational.
