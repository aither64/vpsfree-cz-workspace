# Affected independent review: exact-byte wire certification

**PASS — no Blocking, Important or Advisory findings across all four lanes.**
Only the six-file delta and its decoder/caller integration were reviewed. No
tests, profiles, CI queries, builds, evaluations or live reads/actions were run.

Verified current initiative and same-session roster47: reviewer0 ready/review/
read_only, saved `gpt-6.1-sol`/`xhigh`, thread
`01a23733-d37f-74d2-9243-b19659110cb5`. No override, source authorship or nested
reviewer. Mandatory-change-review and all four references applied; applicable
repository AGENTS and unchanged workspace guidance retained. Overall HIGH risk
because validation feeds persistent receipt and binding authority.

Exact range `11a174a7c2a83a02a82a34d3538698fc58a4695b..983868ab817c06f0ffb255bea5c651e37b48793c`,
tree `8727a60df308f055989c8975a2cfd55af86e3d19`. Actual head/tree/clean index and
worktree match. Six paths,430 additions/6 deletions. Independently matched binary
patch SHA256 `1b6eeb740e2f2e3bec5a731281fd48f8cf6a5dc5e43e625de5335991b999dec3`
and publication receipt SHA256
`07987ec27f96f843216f931c715874ff2a4a58d874b36833c3069fea1e884d62`.

## Lane conclusions

- **General:** `userstate/wire_validation.go` retains one owned byte copy per
  instance. Exact length/byte comparison, an immutable bound and private mutex
  protect matching/publication. No buffer is exposed; caller mutation after
  return cannot alter certification. Decode and clone work occur outside the
  mutex. Concurrent replacement can lose a hit, not validate different bytes.
- **Architecture/repetition:** The shared helper owns only comparison, copying,
  bounds and synchronization. The only two production instances are private to
  the concrete binding and communication codecs, bounded1MiB and16MiB. Their
  instance identities isolate validators; nested/generic codecs use no slot.
  No type/policy-string registry, map, TTL, typed-state or decision cache exists.
- **Scope/proportionality:** The existing low-level package supports two measured
  callers without duplicating cache rules or creating a new subsystem. The
  explicit cost is at most17MiB of retained private input, plus transient/current
  allocations. Bytes remain process-local and are neither logged nor persisted.
  No scheduler, decoder-framework or further profiling campaign was added.
- **Risk/compatibility:** Only successful complete cold validation publishes.
  Oversized/different data miss and run the unchanged strict path, including
  UTF-8, duplicate/unknown/presence/null/shape/depth/trailing checks. An exact
  match skips only that deterministic wire prepass. Both owners unmarshal a new
  zero typed result, then rerun existing semantic checks. Binding legacy-field
  presence, requested workspace/root/socket and CURRENT catalog validation
  remain. Communication domain validation, nested endpoint strict decoders and
  store size/schema/workspace checks remain. No prior typed grant, receipt,
  outcome, authority or resolved route is reused.

The slot may retain bytes previously accepted under another caller/catalog;
current semantic rejection still runs and cannot become success. Returned maps,
slices and nested pointers are freshly decoded. Input reads, file identity/drift,
locks, package/generation admission, cancellation, full-record CAS, Dispatch and
final effects are unchanged. Cache replacement after a successful match does
not revoke the already established wire property of those exact bytes.

Direct test source covers cold/warm corpus equivalence, changed malformed bytes,
caller-buffer and returned-state mutation, separate instances, bounded replacement,
concurrent inputs and changed catalog/caller identity. Supplied focused evidence:
27 top-level tests/183 subcases/0 skips PASS and helper race PASS. No rerun.

Whole additive history integrates [the prior no-op review](review-cpu-noop-11a174a7.md)
and its completed b525/633 histories/remediation conclusions. One focused commit
retains literal consumed11a, making15 logical commits from68a6. No obsolete
iteration/fixup chain or repeated pin stream is introduced. Original11a/b525/633,
fullffec/default68a6 and operation260/cf05 owners/journals remain. No unchanged
prefix or other-repository reinvestigation was performed.

**No new migrations, format/schema/API/protocol or persisted-field changes.**
Existing format lineage, reader restrictions and immutable-owner recovery remain.
No native/CW/config/reporting/comparator/helper/composer, model/provider policy,
filesystem or admission change. No generated consumer pin/output is certified.

Documentation no-update justification passes. Owning comments explain the private
retention bound and wire-versus-current-meaning distinction where maintainers
need it. No user operation or upgrade contract changes. Existing README-routed
guides and prerequisites, failure/recovery instructions and supported paths remain
unmodified; measurements and rollout status stay in session evidence.

Supplied same-caller5-iteration benchmarks demonstrate bounded fixture savings:
592-record/591-settled/one-unknown Dispatch3.3426s→1.3997s and525.3MB→227.1MB/op,
with four actual reads/two admissions/one lookup/zero writes on both sides;
ordinary binding read/current resolution69.513ms→26.395ms and4.458MB→1.952MB,
one reader call on both sides. These are not live improvement or total-CPU claims.

Actual supplied live baseline remains11a/vicz/profile323; composer and health
acceptance retain their prior scope, while user-observed600–800% CPU remains an
unresolved delivery result. Root/B/E still own exact inherited-source app build,
output/source binding, ordinary native-preserving selection and actual CPU
acceptance. Full managed/helper upgrade remains open/parked; no third attempt or
journal rewrite follows. Session OPEN/machine HELD; no merge/default/release,
lifecycle or cleanup authority. Only this requested report was written.

Completion transport outcome will be recorded if refused; no uncertain delivery
or identity adoption is claimed.

Completion `3e442ec0-5731-450c-889e-36c70edf342b` was explicitly refused by the
connector: “This caller is not an active team member in this workspace.” The
authorized unchanged reviewer0-to-lead CLI fallback then exited1 with “another
dev-session command is changing 2026-12-02-codex-provider-fallback.” Neither
transport delivered it. Root can consume this saved final report directly;
no identity repair, lock investigation or further replay occurred.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)
