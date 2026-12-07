# Affected independent review: wire templates and readers

**PASS — no Blocking, Important or Advisory findings across all four lanes.**
Direct review covers the11-file delta, clone types and reader/validation/effect
boundaries. No tests/build/eval/CI/profile/live reads or actions were performed.

Verified current initiative and same-session roster47: reviewer0 ready/review/
read_only, saved `gpt-6.1-sol`/`xhigh`, thread
`01a23733-d37f-74d2-9243-b19659110cb5`. No override, source authorship or nested
reviewer. Mandatory-change-review and all four references applied, alongside
repository AGENTS and retained applicable workspace guidance. HIGH risk reflects
persisted wire data feeding current-authority validation.

Exact range `983868ab817c06f0ffb255bea5c651e37b48793c..5184fbdf2b5a7fb381ecdf07424576f2d34d8b34`,
tree `ee6d938ee9b138489369c5ebdb89605a40d3b045`. Actual head/tree/clean worktree and
index match. Independently matched tested binary patch SHA256
`c88371784355326d6f0a133ceaee36474bebf135f655c5154c53af4c29658620`
and publication receipt SHA256
`995e017ce84d2f141eb162d1fca8b8cd5468ac10f0f56d82938d711a4eabbf7a`.
One logical commit,921 additions/68 deletions, mostly direct tests.

## Four-lane conclusions

**General:** Each owner captures one immutable pair pointer under its mutex,
then matches that pair's owned bytes and clones that pair's graph. Replacement
cannot mix another input's certificate/template. Publication occurs only after
complete strict cold decoding and current validation, and owns a clone distinct
from the returned cold result. Errors and semantic decisions are not cached.

Explicit clones cover the actual pinned mutable field families: binding maps,
conversation maps, operation slices/maps, receipt/operation worker and automatic
pointers; communication grant/message slices, endpoints, revocation timestamps,
options/context map/MCP server arguments, receipts and Pi deliveries. Remaining
fields are scalar/immutable strings or value structs; time locations retain their
standard immutable contract. Nil/empty shapes are preserved. Field-coverage tests
expose future mutable additions; production uses no reflective/generic clone.

**Architecture/repetition:** The two fixed owner-private slots remain separate.
The existing byte-certification helper supplies owned exact matching; each owner
retains its own concrete pair/clone and validation rules. No growing map, TTL,
framework, generic typed cache, filesystem cache or authority registry is added.
Reader helpers remain small domain-local acquisition glue with their existing
permission policies, not a second shared persistence abstraction.

**Risk/compatibility:** Warm results rerun semantic/current-catalog and caller
workspace/root/socket checks. Fresh file open/stat/read, locks, admission, CAS,
Cancel, native readiness and final effect guards remain. `ReadState`'s early hit
requires the certified original binding route; a strict legacy pair cannot
promote legacy routing into another decoder route. It still reads/applies current
control sidecars after cloning. `ReadBindingState` retains its distinct behavior;
sidecar overlays and caller mutations never enter the stored graph.

Communication early hits are only from a successfully certified schema2 aggregate;
fresh detached Pi/legacy projection, domain validation, outer workspace/schema
checks and original legacy cold fallback remain. Different/malformed input cannot
borrow an old pair. Bounds/depth/UTF-8/unknown/duplicate/null/presence/trailing
validation remain on the strict cold path.

Canonical-size reuse is an immutable wire property paired with those exact bytes,
not an authority result or caller flag. Current content validation runs on each
clone. Exported `ValidateBindings` and mutating paths still serialize/check size;
the old absence of a canonical-size tail for schema1/2 is preserved. The corrected
boundary fixture uses a plain wire map to avoid custom MarshalJSON HTML escaping,
while retaining the raw-small/canonical-oversize rejection. It does not weaken
production or the assertion.

Presized acquisition treats checked size solely as an allocation hint. Actual
bytes are read through bounded EOF, limit+1 detects growth/overflow, short/shrunk
input follows whole-read behavior, and non-EOF errors refuse the prefix. Existing
open/stat order, private-file checks and missing/default distinctions remain.

Dispatch now creates the old aggregate snapshot after the existing captured-Pi
lookup handoff, before the first actual mutation or aliased field change. Lookup
still has its ordinary read/admission/lookup and later fresh locked CAS path.
Every other real transition keeps old-before-new validation/save and snapshot
refresh. The prior identical-result persistence optimization remains intact.

**Scope/proportionality:** The accepted design explicitly supersedes mandatory
typed unmarshal on a hit. It permits reuse of parsed wire strings/containers with
detached results while preserving current validation. This is a bounded response
to the measured caller cost, not a new effect or retry policy. Memory is honestly
raw1MiB+16MiB **plus one decoded graph per owner**, with in-flight old pairs,
callers and validation scratch additional. Source comments record private lifetime;
no17MiB total-heap claim, logging/persistence or supported-limit reduction occurs.

## Evidence, history and documentation

Supplied verification is retained at its actual scope: foundation32 top-level/
183 subcases and races at3f; affected readers23 top-level/48 subcases after the
documented test-only fixture correction and two codec races. Initial failure and
passing/resume scopes remain distinct. No check was rerun for this review.

Same full callers5 iterations, exact983 compiler-overlay baseline: large Dispatch
1.315s/227.14MB→67.244ms/41.403MB,491806→43041 allocations; both sides retain
four actual reads/two admissions/one lookup/zero writes. Binding ordinary read/
current resolution27.760ms/1.919MB→8.687ms/.702MB,11409→574 allocations.
Clone/graph/GC accounting is outside timed loops. Logical accounting excludes
allocator/bucket overhead and may count shared strings repeatedly; whole-process
post-GC heap is not isolated cache attribution. Reported heaps20.39MB versus
10.95MB communication and2.74MB versus2.61MB binding disclose the retention tradeoff.
These are fixture results, not live CPU closure.

Whole additive history integrates [the prior983 review](review-cpu-wire-983868ab.md),
[11a review](review-cpu-noop-11a174a7.md) and their completed b525/633/full-source
conclusions at literal unchanged scope. Final68a6 history now has16 logical
commits. The unpublished/unconsumed3f template plus required reader extension
are consolidated into this one coherent commit; the local recovery ref/evidence
remains, rather than an obsolete source/fixup chain. Consumed983/11a/b525/633,
canonicalffec/default68a6 and operation260/cf05 owners/journals remain. No unchanged
prefix or other-repository audit was repeated.

**No new migrations, format/schema/API/protocol or repeated pin stream.** No
host/native/CW/config/reporting/old comparator/helper/composer, scheduler,
model/provider policy, history pruning or graph change. Supported formats,
readers and immutable-owner recovery remain; no new output or pin is certified.

Documentation no-update preservation passes. Owning code comments explain pair
immutability, private retention, route separation, faithful clones and size-proof
scope. No new user operation/upgrade instruction is needed. README-routed guides,
prerequisites, failure/recovery limits and supported paths remain unmodified;
individual rollout/measurement records stay in session evidence.

Actual supplied source983/profile324 remains the live baseline. Its399.87% six-
second sample and user600–800% peaks remain unresolved live CPU evidence. Root/B/E
still own one unchanged inherited-graph source-override app build, actual source/
output proof, ordinary native-preserving selection and measured CPU acceptance.
Composer/health PASS remains at its deployed scope. Full native/helper/managed
upgrade stays open/parked; no third attempt or journal rewrite. Session OPEN,
machine HELD; no merge/default/release/reboot/lifecycle/cleanup authority.

Only this requested report was written. Completion transport outcome follows if
refused; no uncertain delivery or identity adoption is claimed.

Connector completion `449e627f-5164-43ce-b580-280b066612d1` was refused as inactive
caller. The authorized unchanged reviewer0-to-lead CLI fallback then completed
exit0 and acknowledged delivery, `steered=true`,
`turnId=01a242b9-a54a-74a1-8fc9-9143261dbcef`. No identity repair/adoption occurred.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)
