# Independent final review

No Blocking, Important or Advisory findings. The reviewed changes may proceed
to the planned longer verification and guarded application deployment. This is
not merge approval or evidence of live CPU improvement.

Reviewer: standalone `/root/final_review`, configured `gpt-6.1-sol` / `xhigh`
using the installed default catalog fallback because no eligible retained
review-purpose member exists. Review date: 2026-12-08. Risk: high because the
optimized decoder participates in provider admission and the transcript reader
crosses a project boundary. All four lane references were read and applied:
general, architecture/repetition, scope/proportionality, risk/compatibility.

## Exact reviewed history

| Repository | Base | Head | Feature commits |
| --- | --- | --- | --- |
| codex-web | `61aeb63ff081c9b166567963a2dd320745b059d9` | `8f7b9cf922390aca5d5ec1ba85ee5d31a6b19719` | `8f7b9cf` |
| dev-workspace | `853fac36eb80e73957feb787ef61790d45e4c637` | `b23ff42291e3c5259745295460bb94f0fff6d056` | `b24934ea`, `a3fce459`, `b23ff422` |
| workspace | `7e1b17d483b13a619d2ed577f8da3ba5e21fa3d0` | `d7da784c7fe23729c7b538e992e2ff4f6c1de4ad` | `d7da784c7` |
| vpsfree-cz-configuration | `b9ae7ab7151975d3853e0c7c11704d9824a85a9b` | `ab15609b153e4223ebcedf888c4477c783a39b2e` | `ab15609b` |

Inspected complete commit messages, each series, final diffs, adjacent code,
consumers, tests and applicable repository instructions. All four feature
worktrees were clean and at these heads during review. The first, second and
fourth bases match their local remote-default merge bases.

The workspace registration starts at remote-default merge base
`91e3b4bf720ae2acc0bbe7a4a4c2839f25b927b6`. Its full series also contains
`01881922b`, `814de8444`, `8b88a66e4` and `7e1b17d48`, already on shared local
master at `7e1b17d48`. Those are preexisting tracking/archive records; inspection
of paths outside `work/` and `archive/` finds no additional behavior before the
feature commit. The feature diff from shared master is exactly `flake.nix` and
`flake.lock`.

Full-history conclusion: the final behavior is introduced directly. No obsolete
unmerged design, fixup series, unused compatibility path or superseded feature
commit remains. The two independent runtime improvements and the dependency
selection are appropriately split. Tests and the API reference belong with the
behavior they support; downstream selections are separate commits. Generated
confctl history is preserved.

Migration conclusion: **no migrations**. There is no new persisted format,
schema, state conversion or migration lineage to retain. The packet reports
that no feature revision has been deployed.

Repeated-pin conclusion: no repeated update stream remains in any reviewed
series. dev-workspace has one codex-web selection (`b23ff422`), workspace one
runtime selection (`d7da784c7`), and configuration one `devWorkspace` selection
(`ab15609b`). Their codex-web transitive updates are part of those selections,
not redundant intermediate updates. No retention exception is needed. Semantic
lock comparison confirms only `codex-web` changes in dev-workspace, only
`dev-workspace` and `codex-web` in workspace, and only `devWorkspace` and
`codex-web` in configuration. Node sets, input edges, extension, native Codex and
unrelated identities are unchanged. Runtime revisions and codex-web revisions
and hashes agree across consumers.

## Correctness, security and component ownership

The binding optimization remains within `codexproviders`' existing immutable
wire pair (`binding_wire.go:51`, `bindings.go:163`). Publication follows strict
JSON decoding, content validation and canonical-size validation. The retained
catalog owns its provider slice; provider elements contain only comparable
scalar strings. Equality covers every current Catalog field and every Provider
field, so a retained digest alone cannot validate a changed provider list.

The skipped validation depends only on the exact bytes/decoded state and
catalog. Current workspace/root/socket identity is checked before reuse.
Changed catalogs run full validation, failed validations cannot poison the
retained pair, and callers receive deep clones. Inspection of the validator
chain found no clock, filesystem, native-state or authority dependency being
cached. Mutable `ValidateBindings` callers still validate and serialize their
current state.

`ReadState` and `ReadBindingState` continue to acquire current bounded private
file bytes before cache matching. Operation controls are still read after the
clone on every ordinary read. Admission separately checks the selected package,
current manifests, binding revisions and reservations; native lifecycle callers
retain their current identity/authority proofs. No resolved route, permission,
operation control or execution decision has been promoted into the cache. This
assessment uses the documented trusted-local-operator boundary while treating
remote clients as untrusted.

`codex.Client.ReadRecentThread` (`thread_page.go:240`) belongs in the shared
client: it reuses the established page pipeline and changes only continuation
retention, rollout metadata enrichment and citation presentation. Native request
shapes, source/file checks, generation checks, item normalization, message
identities, current turn/status and live/approximate timestamps remain on the
same path. `ReadThreadPage` passes presentation=true and retains its existing
browser freshness and continuation behavior. Citation presentation augments
citations without changing the native Text consumed by the observer.

The discovered consumer is portal `progressTranscript`
(`progress_observer.go:47`), through `workspacecodex.Client`'s embedded client.
Its callers use native text, client message IDs, turn IDs/status and the
separate activity reader; they do not depend on omitted display metadata.
Current session, lifecycle, package and provider admission still precede
observer work. An error from the recent reader remains an error. Clients without
it retain the existing paged/full-read branches. This is an optional operation
on the existing client, with no backend-name branch or alternate native client.

Architecture and scope conclusions: ownership is clear, meaningful validation
and pagination logic remain shared, and there is no new parallel policy or
speculative framework. A boolean on the private page pipeline is sufficient for
these two concrete consumers. Extending the existing single-entry cache avoids
a new eviction or authority mechanism. Both changes address measured hot paths
without changing polling intervals, UI or product behavior.

Compatibility conclusion: the Go method is additive, the consumer dependency
pin selects its provider, and old client implementations retain their existing
behavior. No wire protocol, native version or retained-state boundary changes.
The configuration channel still maps `dev-workspace/devWorkspace` to the host
runtime, and the workspace selects the same runtime through its existing nested
input. The planned application-only live switch and forward recovery are
consistent with the unchanged native and host contracts, subject to the normal
candidate build and installed transition checks. No system deployment is
established by this review.

## Documentation placement and preservation

The seven general-lane documentation checks are satisfied for the changed
material:

- The new API contract lives in codex-web `docs/reference.md:546`, reachable
  through the README's technical-reference link. It answers a durable consumer
  question and accurately explains the bounded newest-page semantics, omitted
  enrichment, available timestamps and browser alternative.
- Pure-validation invariants belong beside the implementation in
  dev-workspace `bindings.go` and `binding_wire.go`. They explain the exact
  ownership and current-admission boundary without requiring session context.
  No additional product-guide change is needed for this internal optimization.
- Measurements, exact revisions, pending activation and recovery preparation
  remain in this session's design/state/rollout records. They distinguish
  benchmark results and prepared deployment from actual live improvement.
- Repeatable site deployment remains in configuration
  `docs/operations/codex-providers-aitherdev.md`; generic live-switch and forward
  recovery rules remain in dev-workspace `docs/workspace-portal.md`. They are
  unchanged. No execution receipt was added to the configuration repository.

No documentation was moved or removed, so no prerequisite, failure condition,
compatibility restriction, supported upgrade, recovery instruction or old anchor
is lost. The additive API requires no new upgrade procedure or retirement
condition. The new reference is the authoritative explanation rather than a copy
of rollout evidence. No KB or user-interface prose changed.

## Verification assessed and remaining limits

Inspected the new regression tests and relevant existing coverage: unchanged
bytes/current identity, full owned catalog, mutable clones, canonical bounds,
changed input, permissions, fresh controls, concurrent inputs, native page data,
metadata/continuation omission, normal browser enrichment, recent-reader
selection, observer result/timeout/receipt behavior, and error propagation.
The quick-check log records passing codex paging, provider and portal tests, and
the measured binding benchmark supports the reported fixture improvement. The
state additionally records pinned-dependency portal checks and codex-web CI.
Ran only read-only inspections, semantic lock comparison and `git diff --check`
on the reviewed ranges; no test suite, long integration, service or deployment
was started by this reviewer.

Residual limits:

- Full/race checks, composed package build and live health/CPU comparison remain
  delivery work. The binding microbenchmark cannot establish live CPU reduction
  under changing concurrent load.
- The new recent-reader test exercises the shared private pipeline directly.
  Existing page tests cover its validation pipeline, but it does not separately
  inject transport failures or citation-bearing input through the public entry
  point. The recent method is a direct wrapper and the citation skip is explicit.
- The modified observer fixture implements the recent method, so the existing
  observer scenarios now cover that path. The unchanged paged/full fallback
  branches are established here by source inspection rather than a new dedicated
  fallback test. No functional regression was found.

These are verification boundaries, not findings requiring a design expansion.
The lead must retain the active initiative and unmerged branches until explicit
repository/target integration direction is given.

## Final follow-up review — recovery sweep

No Blocking, Important or Advisory findings. Retained reviewer
`/root/final_review`, `gpt-6.1-sol` / `xhigh`, independently reviewed the affected
general, architecture, scope and risk concerns on 2026-12-08. The skill and all
four lane references were reread. Original conclusions remain valid for the
unchanged implementation; the overall risk remains high.

Final reviewed heads, using the original bases listed above:

| Repository | Final head | Complete feature series |
| --- | --- | --- |
| codex-web | `8f7b9cf922390aca5d5ec1ba85ee5d31a6b19719` | `8f7b9cf` |
| dev-workspace | `d4dfb57ab285d7cb55c0566a6c0bc8ce896c2ec5` | `b24934ea`, `a3fce459`, `b23ff422`, `d4dfb57a` |
| workspace | `8dc89cbf031b020b25b4d7e978a8fed7e900ece0` | `8dc89cbf0` |
| vpsfree-cz-configuration | `c47d74e8bdcc8f7ff222e39a7049bc10c9b1626d` | `c47d74e8` |

All worktrees were clean at these exact heads. Inspected complete final commit
lists/messages and diffs, including the complete workspace remote-base series;
its four preexisting tracking/archive commits remain unchanged and outside the
feature behavior. Runtime changes since the original reviewed head are exactly
the guard reordering and comment in `portal/internal/web/recovery.go:187`.

The moved predicate already rejected archived summaries, missing Codex thread
IDs and sockets belonging elsewhere. It now rejects them before
`requireCodexSessionBackend`. Inspection of that guard, its receipt readers,
the recovery sweep and subsequent admission/launch paths found no required
writer or recovery effect being skipped: the guard only validates backend
evidence. Rejected summaries return false without updating recovery state or
backoff, as before. Eligible summaries retain the same backend guard, provider
admission, saved identity, automatic-recovery intent, runtime checks, concurrency
limit and restore path. Fresh checks and locking inside the existing recovery
paths remain unchanged. No authorization or backend-isolation check is bypassed
on a path capable of acting.

Architecture/scope conclusion: moving the existing cheap rejection is a bounded
solution to the measured unnecessary archive reads. It adds no cache, policy,
interface, duplicated admission rule or abstraction. Keeping this independent
third hot-path optimization as `d4dfb57a` is appropriate; it does not repair or
replace the earlier binding/transcript changes.

Final history and consolidation conclusion: no obsolete approach or fixup
history remains. The superseded workspace selection `d7da784c7` was replaced by
the single final `8dc89cbf0` selection. Configuration's earlier/intermediate
runtime selections were consolidated into one generated final selection
`c47d74e8`, whose corrected changelog covers the full upstream range. Runtime's
one codex-web selection remains `b23ff422`; the new functional commit adds no
second dependency update. No repeated pin stream remains. Semantic comparison
again confirms only the expected runtime and transitive codex-web lock nodes
change, with matching revisions/hashes and unchanged graph edges and unrelated
inputs. Intermediate deployed identities remain execution evidence in the
original report and rollout record, not redundant pin commits.

Migration/compatibility conclusion: **no migrations**, changed persisted formats,
public contracts, native selection or host behavior. The final runtime descends
directly from the first deployed runtime. The original additive reader and
current-authorization conclusions still apply; ordinary candidate verification,
live-switch admission and forward recovery remain required.

Documentation conclusion: the nearby comment correctly explains the lasting
ordering rationale. No product-guide update is useful for this internal
optimization. Profiling, deployed intermediate revisions and pending final
activation remain in session records; existing reference and operations homes,
README navigation, upgrade applicability and recovery instructions are
preserved. No document, prerequisite, failure condition or supported path was
removed or moved.

Assessed the recorded focused recovery-check result (56.533s), the final
deployment-contract result, and existing recovery/backend-guard coverage. Ran
only source/history inspection, semantic lock comparison and diff whitespace
checks. No tests, deployments or nested agents were launched. Residual limits:
final runtime CI/build and live comparison are separate delivery evidence;
existing tests do not independently measure skipped backend reads. A new test
that simply asserts statement ordering is unnecessary for this unchanged
behavior. Review passes for the final heads above, without granting merge
approval.

## Submission-history projection final review

### Important — projected item keys no longer have exact map semantics

Originating lanes: general and risk/compatibility. Commit
`ce3536a653ab00607d5409ef83ec322d7a751f36`,
`codex/submission_history.go:15`–`19`, consumed by
`codex/client.go:3472`–`3489`.

The original item is a `map[string]any`, so `id`, `type`, `clientId` and
`content` are exact JSON keys. The new item is a struct. Go's `encoding/json`
matches struct fields ignoring case, then `itemPage()` publishes those values
under canonical map keys. Consequently the new decoder can turn a field the
old proof ignored into identity/content evidence.

For example, with a recorded queue attempt for client ID `message` and text
`hello`, this response was unresolved before the change:

```json
{"data":[{"turnId":"turn","item":{"id":"item","type":"userMessage","ClientID":"message","content":[{"type":"text","text":"hello"}]}}]}
```

The old lookup of `Item["clientId"]` returns nil. The projected struct accepts
`ClientID`, rewrites it as `clientId`, and `RequireSubmissionAttemptsResolved`
can now return success. Similarly, an item with only `ID` passes the projected
identity check but fails full decoding; a later `ID` beside canonical `id` can
overwrite the projected identity while leaving the full map's `id` unchanged.
Shared page-validation code cannot preserve equivalence after this different
normalization. A malformed native response or unexpected field extension can
therefore change a receipt-readiness decision. This is a concrete divergence
from the agreed identity/content and malformed-page semantics, not an asserted
remote exploit of the current native server.

Preserve the original exact-key behavior for projected item fields. Add parity
coverage for alternate-case keys and canonical/alternate-case collisions,
including the public submission-proof result for the response above. The
current parity table covers ordinary missing/null/duplicate/cursor cases but
does not cover this struct-versus-map distinction. This finding requires a fix
or an explicit recorded decision before continuing to longer verification or
deployment. The earlier no-finding reviews remain evidence for their exact
earlier heads only.

### Reviewed ranges and remaining conclusions

Retained independent reviewer `/root/final_review`, configured
`gpt-6.1-sol` / `xhigh`, 2026-12-08. Read the updated packet/design, mandatory
review skill and all four lane references. Reused unchanged applicable guidance
and earlier implementation conclusions. All final worktrees were clean.

| Repository | Base | Reviewed head | Complete feature series |
| --- | --- | --- | --- |
| codex-web | `61aeb63ff081c9b166567963a2dd320745b059d9` | `ce3536a653ab00607d5409ef83ec322d7a751f36` | `8f7b9cf`, `ce3536a` |
| dev-workspace | `853fac36eb80e73957feb787ef61790d45e4c637` | `df35947419aa4b6507f756ccc58030c53cf5fab4` | `b24934ea`, `a3fce459`, `4db8677c`, `df359474` |
| workspace | `c6575cd4e655136aada0a7b96b147089c43b35c1` | `adf253ebb9cf4f84dc3b4d725f0f0659e37cc51b` | `adf253ebb` |
| vpsfree-cz-configuration | `b9ae7ab7151975d3853e0c7c11704d9824a85a9b` | `8a79c972c9681d2b80f4373d9070fe8e34b1205e` | `8a79c972` |

Inspected complete final histories/messages and diffs, the new decoder, shared
walker and consumers, tests and Go's actual JSON field-selection implementation.
The complete workspace series from remote merge base `91e3b4bf7` includes the
previously described coordination commits plus `c6575cd4e`; this latest shared
advance contains session evidence and a reusable measurement note, with no
project implementation or routed-instruction change.

History/consolidation conclusion: no superseded functional design, unused
compatibility path or redundant dependency-update commit remains. Runtime's
earlier codex-web selections are consolidated into `df359474`, with the
unchanged recovery optimization replayed as `4db8677c` before that selection.
Workspace/configuration likewise each retain one final runtime selection.
Superseded pins such as `b23ff422`, `d7da784c7`/`8dc89cbf0` and
`ab15609b`/`c47d74e8` remain historical evidence rather than intermediate
updates in the final series. The earlier deployed identities and outputs remain
recorded in rollout evidence. No repeated update stream remains and no
consolidation exception is needed. Semantic lock comparison shows only expected
runtime/codex-web nodes, matching revisions/hashes, and unchanged input edges,
extension/native selection and unrelated dependencies. The final runtime
implementation outside its dependency files equals the previously reviewed
recovery follow-up.

Migration conclusion: **no migrations** or new persisted formats. No native
request, receipt storage, public API, deadline or execution-admission change is
introduced by design. Existing forward recovery and compatible application
switch rules remain applicable.

Architecture/scope conclusion: the optimization belongs in the shared native
client, which owns submission proof. The new mode preserves one pagination
validator and leaves prompt, identity-lookup, send-discovery and display
consumers on the full decoder. The small projection addresses a measured
allocation cost without adding a cache, retry policy or parallel protocol
walker. Apart from the exact-key finding above, the retained fields and shared
consumer preserve user-message text normalization, client IDs, duplicate item
and cursor rejection, full-page validation before visiting, fresh RPCs and
transport/cancellation propagation. No further abstraction is required.

Documentation placement conclusion: the source comment is the proper home for
the internal decoder invariant. The supported submission-storage/reference
guides and README navigation remain applicable; no new public product behavior
needs documenting. Measurements and intermediate deployments remain in session
records, and the reusable measurement note belongs under workspace notes. No
documentation, prerequisite, supported upgrade, failure condition or recovery
instruction was moved or removed. The claim of unchanged proof semantics needs
the finding resolved; no separate documentation change is otherwise required.

Verification assessed: packet-recorded focused/race checks, existing queued-send
tests, projected/full page-validation tests, invalid-content tests and the
synthetic benchmark. The benchmark measures decoder work, not live CPU impact.
This reviewer ran only read-only inspections, semantic lock comparison and diff
whitespace checks; no tests, services, deployment or nested agents. New final
build/CI and live measurements remain delivery work after the finding is
resolved or explicitly accepted. Overall outcome: one Important finding;
no additional Blocking or Advisory findings.

### Lead disposition: exact-key finding fixed

The Important finding is fixed in codex-web
`d69f424f00757c503f34ec54aab0aa118ec137e4`, amending the original functional
commit. Item fields remain an exact-key `map[string]json.RawMessage`; only
canonical consumed keys are decoded into the proof map. No case folding or
alias normalization remains. Regression cases cover ClientID, ID, Type, Content
and canonical id plus ID hiding a repeated canonical id. The public submission
proof rejects every case. Existing malformed page/content, queue receipt and
focused race checks pass (final race 1.814s). Full-body allocation is still
avoided, with corrected measured costs in design.md.

This is the requested narrow correction, retaining the reviewed shared page
validator, consumer, request, receipt and storage boundaries. Per mandatory
review steps 9–10 the lead inspected and verified it directly; no new review
lane or whole-review rerun is needed. Updated pins remain mechanical and will
be consolidated into the same single streams. Original reviewed heads and
finding remain above; final selection/evidence is recorded in rollout.md.
