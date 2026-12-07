# Affected independent review: loaded-child pause

**One Important finding; no Blocking or Advisory findings.** General,
architecture/repetition, scope/proportionality and risk/compatibility reviewed
directly under mandatory-change-review and all four references. Overall HIGH
risk. No tests, builds, evaluations, CI queries or live actions were performed.

## Important — final utility proof is assumed, not integrated

**General / risk-compatibility**, both `b6d154d8` and `8403e154`:
`portal/cmd/workspace-portal/maintenance_pause.go:478`–496 and
`maintenance_pause_regression_test.go:254`.

The new strict local `Inventory(originalRoot)` correctly classifies separate
utility ownership, but ignores its `Unresolved`/`Blockers` and protects every
returned utility from child activity/effect checks. The comment/design rely on
an existing final live utility proof before cutover. The actual managed path
does not call that proof after pause:

- `maintenanceMonitorInventoryWithView` is called by initial
  `maintenanceControl.inventory` during `prepare`.
- `pause` accepts the settled/interrupt pass and records `draining-writers`.
- `run_maintenance_worker` then validates the candidate, drains portals,
  quiesces terminals and calls `stop-intent` followed by `source-current` and
  native stop. The maintenance quiesce branch calls only
  `quiesce_native_client!`, bypassing ordinary `quiesce_and_require_idle!` and
  its monitor execution-idle check. `stop-intent` validates the phase/Cancel;
  `source-current` validates process/socket, neither utility quiescence.

The new test demonstrates the gap: `pausePass` returns settled for the retained
unresolved utility, then line275 **explicitly invokes**
`maintenanceMonitorInventory` from the test. That proves the helper would refuse,
not that the production transition invokes it. A utility whose activity or
receipt proof changes after preparation can therefore remain excluded at pause
without the promised final refusal before native shutdown.

Return this bounded integration gap to A0/architect: use the existing final live
proof at the real pre-cutover boundary, preserving its original-root identity,
Unresolved/Blockers/error handling and existing allowances. Verify that boundary
through the existing fixture rather than calling an extra proof only in the
test. No full proof per pause pass, new observer/framework or timeout expansion
is requested. If an actual existing call was overlooked, identify its precise
production path and reconcile this finding before proceeding.

## Remaining conclusions

The loaded-child correction itself has no finding. Fresh complete loaded listing
is required each pass; a missing/failed/partial page fails before child queries.
Only loaded, validated owned children receive turn reads/interrupts. Saved
ancestry remains in the journal. Late owned discovery and immediate unknown-loaded
refusal remain; independent actor/original aliases and utilities have precedence.
Cross-owner conflicts refuse. Child effects recheck frozen owner/process/socket
identity after activity reads. Query errors, Cancel and deadline failure retain
their refusal semantics. Participant checks and continuation/restoration logic
are unchanged. Local utility classification belongs to the existing store and
uses the original root; no repeated full native proof was added to each pass.

Verified live same-session roster47: reviewer0 ready/review/read_only, saved
`gpt-6.1-sol`/`xhigh`, thread `01a23733-d37f-74d2-9243-b19659110cb5`.
`dev-session current` matches this explicitly selected initiative. No overrides,
authorship, nested reviewers or identity repair. Applicable repository AGENTS
and unchanged routed procedures were reused at their prior scope.

| Stream | Exact range | Tree |
| --- | --- | --- |
| Repair | `e27703bf486d567bd6b032f0c73aac72111052ae..b6d154d80fd89afea8c4d7cbf6fc8483b92588b7` | `0ad1ca16720144d0f5208014efd1652b5dfd0b7e` |
| Final | `d20f8e619289dc2f627bd2924eebfd5fffee2c82..8403e154584f09d363ac048798993117aa9199ab` | `7861d5084f7a71e26649fda86d9f9b04cfacfad5` |

Actual heads/trees/clean indexes match. Four paths,322 additions/8 deletions each.
Independently matched stable patch ID
`fd9025afefd71e6bd17540c711a4790fea063fdf` and binary patch SHA256:
repair `f0e4e8d9ed3baeb0c1a463566b27b9f412911d4a7d6ba6599f4babfc1a4cd332`;
final `adc81d17cb297f9fb31f25fa52cfb5e5aa6eeff9017fa93592e940cde886070e`.
The differing inventory fixture base headers retain the final-only tail.

Whole-history conclusion integrates the literal prior
[two-source review](review-automated-upgrade-e27703bf-d20f8e61.md), without another
unchanged-prefix audit. Each head adds one focused commit to its consumed parent;
complete68a6 histories now have11/20 commits. Keeping those consumed parents and
the original cancelled operation's immutable owner/journal/roots is necessary
for recovery. No obsolete draft/fixup chain, repeated dependency/pin stream,
migration, private schema conversion, protocol, budget or supported-reader
retirement is introduced. Prior format/owner and unchanged CW/WS/config history
conclusions remain at their exact reviewed scopes. No new consumers are certified.

Documentation placement/preservation passes subject to the finding above: source
comments appropriately distinguish retained ancestry from current activity and
local ownership from live proof; the README-routed workspace-updates guide remains
the reusable upgrade/recovery authority. No prose, entry point or recovery
instruction was removed. The claim that the final proof remains mandatory needs
the production integration identified above, not another operator document.

Accepted supplied quick evidence only: affected batch15.744s PASS; changed utility
selector0.242s/count1 PASS. Internal package compiled with no matching tests.
The identical final-stream delta was not redundantly rerun. None of these results
proves actual cutover or resolves the integration finding.

Root retains disposition/build/activation ownership. Corrected successors must
actually be built and a compatible controller selected before a new managed
operation. Consumed46d/e277 and cancelledcf05 evidence remain; finalnny/d20 was
not selected. Actual managed cutover, helper replacement, continuation/composer,
monitor/caller and CPU acceptance remain outstanding. HELD/OPEN; no merge,
default integration, release or lifecycle authority follows.

Clarification message `2492d121-ff97-4389-b70b-823d8ed80d0b` was refused by the
connector as inactive caller; two authorized reviewer0-to-lead CLI attempts were
refused by the session command lock before delivery. No delivery is claimed.
This report is the bounded read-only handoff; completion transport follows below.

Completion `be939212-e1cb-45be-96c8-abef3d0f9222` was also refused by the connector
as inactive caller. The authorized unchanged reviewer0-to-lead CLI fallback then
completed exit0 and acknowledged delivery, `steered=true`,
`turnId=01a241d9-6f67-7581-8b7b-5ff86a88c969`. No identity repair/adoption occurred.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)
