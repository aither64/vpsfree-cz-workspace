# Final correction selection

The exact-key review correction supersedes the earlier candidate below:
codex-web d69f424f00757c503f34ec54aab0aa118ec137e4;
runtime afc4183f6528482ec51a87506ac492473e08cdbe;
workspace a8c04378e50d23b210cd3fd4062231de4602976d;
configuration d1f0f6ebca5e0171aa6e758f16e2a772c37462aa.
The reviewer requested exact item-key semantics; the lead fixed and verified the
narrow correction under skill steps 9–10. See review.md for disposition, design.md
for corrected benchmark, and rollout.md for final build/pin evidence. All four
feature branches are clean and remote equality verified. Final histories retain
the same functional split and one consolidated pin stream per consumer; no
migrations or new interface boundary. Final composition contract passes.

---

# Follow-up final review: submission history projection

This section supersedes earlier head tables below; preserve earlier review evidence.
The user requested further CPU improvement after the first deployment. Fresh live
CPU averaged 192.23%, with 17.16% inclusive instruction reconciliation and 13.63%
submission verification. The completed change projects receipt-relevant fields
while retaining fresh native pages and shared full-page validation. No cache,
retry delay, protocol request, admission, cursor reuse or receipt change is intended.
The only new functional commit is in codex-web; downstream changes select it.

Quick checks passed: new page/content tests, existing queued-send tests, focused
race checks (1.732s), portal workspacecodex (0.822s) and web (36.725s) instruction,
retained, submission and progress tests. Synthetic 100-item page: 54.49 to 18.25 ms,
5.19 MB to 56.7 KB allocated. codex-web CI 48102210324 passed. Runtime CI is active.
Composition contract passes. Runtime tree equality is proved before/after pin
history consolidation. Nix vendor output hash is
sha256-PqtBx1IB6b3f137qeZY6cHiK7EGdPcjKtB9KUs7mF5o=.

Risk high: submission proof and deployment. All four lanes apply. Review the
complete cleaned series plus final diff across all four repos, including whether
the projected decoder preserves the prior identity/content and error semantics.
No migrations or persisted-format changes. Earlier delivered functional commits
remain, with their deployment evidence in rollout.md. Repeated codex-web and
runtime pin streams were consolidated to one commit each; no retained intermediate
pin is needed. Native Codex and extension unchanged. Workspace rebased on current
shared master c6575cd4e (tracking-only advance). No default-branch merge approved.

Documentation: decoder invariant -> maintainers/source comment ->
codex/submission_history.go. Supported public behavior unchanged; existing
submission-storage/reference guides remain applicable. Measurement and deployment
-> individual execution -> design.md/state.md/rollout.md. No product documentation
addition or move needed. Same independent reviewer /root/final_review,
gpt-6.1-sol/xhigh, retained under mandatory-change-review. No team roster exists.

## codex-web

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-08-portal-cpu-optimization/codex-web

Base: 61aeb63ff081c9b166567963a2dd320745b059d9
Head: ce3536a653ab00607d5409ef83ec322d7a751f36

```text
ce3536a codex: project receipt fields in submission history checks
8f7b9cf codex: omit display enrichment from recent background reads
codex/client.go                  |  31 +++++---
 codex/submission_history.go      |  42 +++++++++++
 codex/submission_history_test.go | 156 +++++++++++++++++++++++++++++++++++++++
 codex/thread_page.go             |  25 ++++++-
 codex/thread_page_test.go        |  39 +++++++++-
 docs/reference.md                |   7 ++
 6 files changed, 285 insertions(+), 15 deletions(-)
```

## dev-workspace

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-08-portal-cpu-optimization/dev-workspace

Base: 853fac36eb80e73957feb787ef61790d45e4c637
Head: df35947419aa4b6507f756ccc58030c53cf5fab4

```text
df359474 inputs: select cheaper transcript and submission observation
4db8677c portal: skip inactive recovery entries before backend reads
a3fce459 portal: read observer transcripts without display enrichment
b24934ea providers: reuse validation for unchanged binding bytes and catalog
flake.lock                                         |  8 +++---
 flake.nix                                          |  2 +-
 nix/workspace-portal.nix                           |  2 +-
 portal/go.mod                                      |  2 +-
 portal/go.sum                                      |  4 +--
 portal/internal/codexproviders/binding_wire.go     | 10 ++++++-
 .../internal/codexproviders/binding_wire_test.go   | 30 +++++++++++++++++++++
 portal/internal/codexproviders/bindings.go         | 16 +++++++----
 portal/internal/web/progress_observer.go           |  5 ++++
 portal/internal/web/progress_observer_test.go      | 31 ++++++++++++++++++++++
 portal/internal/web/recovery.go                    |  6 +++--
 11 files changed, 99 insertions(+), 17 deletions(-)
```

## workspace

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-08-portal-cpu-optimization/workspace

Base: c6575cd4e655136aada0a7b96b147089c43b35c1
Head: adf253ebb9cf4f84dc3b4d725f0f0659e37cc51b

```text
adf253ebb inputs: select portal CPU optimizations
flake.lock | 16 ++++++++--------
 flake.nix  |  2 +-
 2 files changed, 9 insertions(+), 9 deletions(-)
```

## vpsfree-cz-configuration

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-08-portal-cpu-optimization/vpsfree-cz-configuration

Base: b9ae7ab7151975d3853e0c7c11704d9824a85a9b
Head: 8a79c972c9681d2b80f4373d9070fe8e34b1205e

```text
8a79c972 inputs: set devWorkspace to df359474
flake.lock | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)
```

---

## Earlier packet (historical)

# Final review packet

User request: investigate and optimize frequent workspace portal CPU use above
100% on aitherdev; tracing and deployment authorized. No default merges approved.

Read plan.md, design.md and state.md for measurements and verification. Sources
are complete and committed; quick paging/metadata, provider-binding and progress
observer tests passed, including portal checks against the published dependency.
Binding fixture benchmark improved ~8.5x with ~31% less allocation. This is not a
claim about live improvement yet. Codex-web CI passed at its final head.

## Review scope and boundaries

Risk: high because binding validation participates in provider admission and an
additive cross-project reader is consumed by the portal. Review all four lanes:
general, architecture/repetition, scope/proportionality, risk/compatibility.
Local operator is trusted to administer this host; remote clients are untrusted.
No cached authorization, file permissions, routing decisions or execution proof.
The cache reuses only pure validation of exact bytes plus a fully equal owned
catalog; current caller identity and sidecar state are checked independently.

The new codex-web public method ReadRecentThread shares the page pipeline but
omits display enrichment and unused cursor storage. The actual consumer is
portal progressTranscript, via workspacecodex.Client's embedded codex.Client.
Clients without the optional method keep prior paged/full behavior. Browser
ReadThreadPage keeps its freshness/presentation contract. No UI, protocol,
model version, polling interval, persistence, lifecycle or host module change.

Review the complete series and diff in every repository. Two runtime functional
commits separate independent improvements; one dependency commit follows.
Each downstream has one final runtime-pin stream with expected transitive
codex-web identity changes. No superseded update stream or obsolete approach.
No migrations, new schema or state conversion; no feature revision deployed yet.
Workspace was rebased onto current shared master, which adds only preexisting
coordination commits; its feature diff is still the two input files. Inspect the
complete remote-base series if desired, without treating those tracking-only
records as feature behavior. Branches remain unmerged.

## Documentation routing and evidence

- Recent-thread API -> library consumer/reference -> codex-web/docs/reference.md
  (linked from README): matches native-text/status reader and display limits.
- Pure validation invariants -> maintainer/source comments ->
  dev-workspace/portal/internal/codexproviders/{bindings,binding_wire}.go:
  behavior changes internally; no product-reference addition needed.
- Profiling, benchmark and deployment of this revision -> execution evidence ->
  this session's design.md/state.md and eventual rollout.md. No execution
  receipts belong in the configuration repository.
- Repeatable deployment -> configuration docs/operations/codex-providers-aitherdev.md
  and installed runtime docs/workspace-portal.md live-switch section: unchanged.

Review selection: no retained team/lead in this threadless initiative. Installed
catalog 4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922,
package /nix/store/g5hhl8y6dkh06nhx85vl8kz4jbqh5l95-dev-workspace-0.2.0,
default delegated review-purpose reviewer is gpt-6.1-sol/xhigh. Independent
standalone review, read-only, no nested agents. Report concrete findings and
explicit history/migration, repeated-pin and documentation-placement conclusions.

## Ranges

### codex-web

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-08-portal-cpu-optimization/codex-web

Base: 61aeb63ff081c9b166567963a2dd320745b059d9
Head: 8f7b9cf922390aca5d5ec1ba85ee5d31a6b19719

```text
8f7b9cf codex: omit display enrichment from recent background reads
```

```text
codex/thread_page.go      | 25 ++++++++++++++++++++++---
 codex/thread_page_test.go | 39 ++++++++++++++++++++++++++++++++++++---
 docs/reference.md         |  7 +++++++
 3 files changed, 65 insertions(+), 6 deletions(-)
```

### dev-workspace

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-08-portal-cpu-optimization/dev-workspace

Base: 853fac36eb80e73957feb787ef61790d45e4c637
Head: b23ff42291e3c5259745295460bb94f0fff6d056

```text
b23ff422 inputs: select recent transcript observation support
a3fce459 portal: read observer transcripts without display enrichment
b24934ea providers: reuse validation for unchanged binding bytes and catalog
```

```text
flake.lock                                         |  8 +++---
 flake.nix                                          |  2 +-
 nix/workspace-portal.nix                           |  2 +-
 portal/go.mod                                      |  2 +-
 portal/go.sum                                      |  2 ++
 portal/internal/codexproviders/binding_wire.go     | 10 ++++++-
 .../internal/codexproviders/binding_wire_test.go   | 30 +++++++++++++++++++++
 portal/internal/codexproviders/bindings.go         | 16 +++++++----
 portal/internal/web/progress_observer.go           |  5 ++++
 portal/internal/web/progress_observer_test.go      | 31 ++++++++++++++++++++++
 10 files changed, 95 insertions(+), 13 deletions(-)
```

### workspace

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-08-portal-cpu-optimization/workspace

Base: 7e1b17d483b13a619d2ed577f8da3ba5e21fa3d0
Head: d7da784c7fe23729c7b538e992e2ff4f6c1de4ad

```text
d7da784c7 inputs: select portal CPU optimizations
```

```text
flake.lock | 16 ++++++++--------
 flake.nix  |  2 +-
 2 files changed, 9 insertions(+), 9 deletions(-)
```

### vpsfree-cz-configuration

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-08-portal-cpu-optimization/vpsfree-cz-configuration

Base: b9ae7ab7151975d3853e0c7c11704d9824a85a9b
Head: ab15609b153e4223ebcedf888c4477c783a39b2e

```text
ab15609b inputs: set devWorkspace to b23ff422
```

```text
flake.lock | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)
```

## Final follow-up review packet

After deployment, the two original sampled hot paths disappeared but recovery
remained 8.9% of the follow-up profile (10.1% originally). Inventory has 401
archived and 103 active manifests. The one additional substantive change moves
the existing archived/missing-thread/wrong-socket rejection before backend
receipt reads in recoverRuntimeSession. Eligible entries retain every check.
See the recovery follow-up in design.md.

Final heads (original bases in the packet above remain):
- codex-web unchanged: 8f7b9cf922390aca5d5ec1ba85ee5d31a6b19719.
- dev-workspace: d4dfb57ab285d7cb55c0566a6c0bc8ce896c2ec5.
- workspace: 8dc89cbf031b020b25b4d7e978a8fed7e900ece0.
- configuration: c47d74e8bdcc8f7ff222e39a7049bc10c9b1626d.

Runtime adds d4dfb57a after the original three reviewed commits, an independent
recovery-sweep optimization rather than a fixup of the other optimizations.
Workspace amends its one selection; configuration consolidates its two pin
updates into one final generated selection, with a concise changelog correction
to combine the complete upstream range. No repeated pin stream remains.
No migrations or changed persisted formats. First deployed package and exact
intermediate heads are preserved in rollout.md and original review.md; runtime
d4dfb57a descends from deployed b23ff422. The next deployment will select final
workspace/configuration pins; no default-branch integration is authorized.

Focused existing recovery tests passed (56.533s). Final deployment input
contract passes at d4dfb57a; diff checks pass. Configuration hooks pass, with
expected generated-message width warnings. Runtime CI 48093001082 is running.
No new test mirrors the guard ordering; existing recovery coverage is reused.

Risk remains high overall from the original provider-admission change. Reuse
your completed original review and independently assess all affected lanes for
this follow-up plus final whole-series/pin consolidation and migration
conclusions. General, architecture, proportionality and risk lanes apply.
Documentation: rationale is a nearby source comment; operational measurements
and deployment history stay in session records. No new public contract or
user-facing behavior needs product documentation.
