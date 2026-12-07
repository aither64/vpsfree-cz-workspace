# Affected independent review: call-local current routes

**PASS — no Blocking, Important or Advisory findings across all four lanes.**
Direct review covers the new route operation, callers, fixture corrections and
unchanged authority/effect integration. No tests/build/eval/CI/profile/live reads
or native/service actions were performed.

Reviewer0 remains independent: current initiative and live roster47 verified,
ready/review/read_only, saved `gpt-6.1-sol`/`xhigh`, thread
`01a23733-d37f-74d2-9243-b19659110cb5`. No override, source authorship or nested
reviewer. Mandatory-change-review/all four references and applicable unchanged
AGENTS/procedure reads retained. HIGH risk: current-route and publication authority.

Exact consumed range
`c989216cbb383f786b06cdc076f0b134e173fd80..cd67f34a8b92bb942232bc50075b1b283054f7ef`,
tree `436fc1353993d742b8003c0490846c13b4ff9177`. Actual head/tree/clean worktree and
index match. Seven paths,783 additions/82 deletions, mostly direct tests.
Independently matched binary patch SHA256
`f6c8977660b9a94336432999166f473709c76c7bc7651918f07aff3746d5c9a4`.

## Four-lane conclusions

- **General:** `teamruntime/current_routes.go` creates one private synchronous
  operation per public call. Manifest, roster and binding/catalog/authority inputs
  are fresh and lazy, at most once per operation. Ready origin derives from the
  same validated roster row. Explicit-original `ResolveConversation` still rejects
  replacement originals. Lead-only lookup does not require a roster; legacy
  lookup does not require provider inputs. Ordered matching resolves lead first,
  returns an earlier match without resolving later candidates, and retains an
  earlier candidate error. Missing/malformed member state and unknown targets refuse.
- **Architecture/repetition:** The owning teamruntime helper removes repeated
  input reads while retaining per-member `RuntimeAuthority.ResolveCodexBinding`
  and `State.ResolveCurrent` checks, including active lead authority. Only resolved
  value structs escape. No reader/token, graph, global/request cache, callback,
  goroutine, new lock or generic batch framework is exposed. It is not claimed
  to be an atomic multi-file snapshot or independent effect permission.
- **Risk/compatibility:** Activity ownership, before/wait validation, after-native
  validation and presentation still invoke fresh operations separately. No route
  input is captured in validate/present closures. `publishRecovery`'s outer check
  and its check inside `RecoveryStore.Update` remain separate, with saved root/
  socket, epoch and record mutation checks intact. Runtime SH/team/read-gate
  order and short readMu bookkeeping are unchanged. Final persistence,
  providerWatchState, sidecars, baseline/seal/digest, selected generation,
  reservations, cancellation, CAS and native effects remain on their original
  fresh paths. Stale display fallback remains display-only.
- **Scope/proportionality:** The correction is confined to the measured duplicate
  route reads and quadratic recovery scan. No retry behavior, history projection,
  scheduler, receipt reconstruction, settings/model/provider change or optional
  diagnostic framework is introduced. Existing full-caller benchmarks and focused
  mutation/race coverage suffice; no duplicate prefix campaign is needed.

The operator c989 receipt-identity repair is literally preserved: no changes to
`workspacecodex/turn_retry.go`, `bindingNativeSendPresent`, its tests/docs, module/
vendor declarations or CW. Supplied consumed CW842ba168 and its independent
review/actual delivery provenance remain at that scope. Options, lineage,
conflict, replay and final effect safeguards are not weakened. No receipt,
queue, history or settings rows are rewritten by this change.

## Checks, history and documentation

Inspected the original compile/quick/race failures and corrected source rather
than relabeling them green. The Index correction is the fixture's required uint64
type. New caller failures initially stopped at an invalid Recovery identity;
the corrected fixture supplies the ordinary schema/workspace/slug/root/socket/
epoch/active-thread fields. The affected caller/drift/publication resume then
passes0.457s. The existing idle-floor admission failure is an unsynchronized test
bool; atomic.Bool replaces only its accesses, preserving cancellation/admission
assertions. Its race resume passes1.151s. Earlier race passes for direct routes,
callers and lock ownership remain scoped. Completion-result exit0/all handles
joined includes that resume and benchmarks. No tests were rerun here.

Direct regression source covers changed roster/origin/binding/provider/incarnation/
revision/manifest/authority/catalog after native activity; baseline/profile/
contract drift prevents final persistence. Recovery changes authority after the
outer check reaches the update lock, and the fresh inner check rejects with no
record change. Existing frozen-baseline/watch/admission/cancel scopes remain.

Same full32-member callers5 iterations: activity52.670ms/3.797MB→42.952ms/2.502MB,
roster reads8→4, same native read/display write and separate validations. Recovery
publication509.379ms/48.674MB→17.730ms/.986MB, roster130→2 and binding/authority66→2,
same one recovery write. This synthetic fixture is not a live member count or a
total-CPU result.

Whole additive history integrates [the prior518 review](review-cpu-template-5184fbdf.md)
and prior literal histories, plus supplied independent operator c989/CW842 repair
provenance. New cd67 is one focused successor of consumed c989; the complete68a6
series now has18 logical commits. No obsolete unconsumed iteration/fixup chain,
new migration/schema/format/API contract or redundant pin stream is introduced.
Consumed packages, operation260/cf05 owners/journals and parked b045/897 refs/
evidence remain; parked projections are excluded. No unchanged-prefix or
four-repository investigation was repeated.

Documentation no-update preservation passes. Nearby source comments explain the
local lifetime, lazy ordered matching and separate freshness boundaries. No new
user operation needs a guide. Existing README-routed reference/upgrade/recovery
instructions, prerequisites and failure restrictions remain unmodified; execution
and measurement details remain in session records.

Current supplied dhh/c989 health/operator-delivery acceptance stays at its actual
scope; the239.275% six-second CPU sample remains OPEN. Root/B/E still own build,
actual source/input/output proof, ordinary native-preserving activation and one
actual CPU acceptance sample. The recipe must retain consumed CW842/version
`v0.0.0-20261204232524-842ba1681ab7` and vendor4ZT identity; an old pdx src-only
override would lose the operator fix and is not certified. No source review hold
depends on private mechanical launcher completion. Native/helper/full managed
upgrade remains parked; no third attempt or journal rewrite. Session OPEN/machine
HELD; no merge/default/release/reboot/lifecycle/cleanup authority.

Only this requested report was written. Completion transport outcome follows if
refused; no uncertain delivery or identity adoption is claimed.

Connector completion `ac13b529-c7a2-4c12-8f02-dbc719f4c160` was refused as inactive
caller. The authorized unchanged reviewer0-to-lead CLI fallback completed exit0
and acknowledged delivery, `steered=true`,
`turnId=01a24370-ffd0-76c2-bcd2-3426ea3a39b9`. No identity repair/adoption occurred.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)
