# Affected review preparation: known-captured idle proof and fixture premise

Committed and quick-checked source packet for lead assignment, not a review
assignment or execution release. Requested affected lanes: general,
architecture/repetition, risk/compatibility. HIGH risk: native idle proof and its
actual host/HUP consumers. Preserve unaffected original observer/projection/
history review conclusions; inspect the new bounded behavior and consumers.

## Exact scope and unresolved outcome

Worktree `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-28-workspace-deploy-speed/dev-workspace`.
Base unchanged `d0e4318cb1872feb69f3109f032870c310f14bdf`.
Previous reviewed/native-failed head
`f7372e3f3bea6f8172f9369c866df1e49a56b680`.
Final clean HEAD `55b878732f1b713173b1d22a67d86ba122f41133`, tree
`86bd5d2994012b2c495e461f19e6a63a5beff494`.
Review `git diff f7372e3f 55b87873`: seven paths+589/-30, mostly regressions.
[Runtime correction diff](captured-idle-runtime.diff),
[fixture diff](captured-idle-fixture.diff),
[runtime author receipt](captured-idle-remediation.md).

This is a bounded correction for KNOWN CAPTURED turns, not full native admission
exclusion. The latest lead disposition rejects an earlier-HUP ordering candidate:
uncounted admitted tasks may survive drain accounting and then be aborted by
shutdown. No safe ordering-only solution for the selected stock pin is
established. User native-constraint disposition is pending; initial natural-idle
bootstrap has not silently been removed or replaced. Native/HUP/VM acceptance
remains HELD even if this affected source review is clean. No native upgrade,
patch, new service/API, stopped-only product substitution or experiment is
included. Deployment approval withdrawn; integration unapproved.

## Correction and consumers

[Accepted design](design.md#diagnostic-result-and-proposed-bounded-idle-proof-correction)
and [actual diagnostic](uncovered-idle-diagnostic-result.md) establish the known
pre-event false-idle premise. VerifyIdle keeps its signature and immutable
captured SourceTurn, rejects cancelled/uncertain proof, corroborates passive
metadata/latest turn and complete loaded membership, and requires positive exact
captured terminal evidence. Empty history cannot finish a known admitted turn.
Interrupted needs positive recorded completedAt; completed/failed retain the
actual native terminal variants and all effect/child/background cleanup.

Existing full cleanup runs between initial/final parent observations, with exact
identity/context checks and matching terminal/loaded evidence. The cleanup-only
copy clears SourceTurn without losing the captured evidence. No Subscribe,
resume/load/mutation, retry delay, new client API or fallback proof is introduced.
Owner2's deterministic tests retain missing-captured-before-event publication,
active transitions/successors/cancellation, terminal evidence/provenance,
pagination/shape/loaded disagreement and cold/no-turn positives.

Actual host inventory now retains SourceTurn only across the exact unchanged
participant tuple, refuses unknown loaded writers/loaded-empty uncertainty and
uses the strengthened predicate after RequireThreadIdle for both relevant modes.
Final pre-HUP and natural-completion consumers retain the original captured turn;
existing Stop/lease/recovery contracts are not waived. Representative fake-native
host tests cover these actual consumers. Owning docs/workspace-updates.md has the
lead-applied prose and compatibility limits, committed with core.

The only owner0 fixture delta is+20/-3 in the existing tagged file. A channel
closes from GENUINE entry into the existing uncovered Responses handler. After
ordinary startTurn, the intended established-active negative waits for that
entry and still requires natural-idle-wait for the exact captured participant,
without adding a watch, history row, sleep, polling or synthetic coverage. The
pre-event premise remains independently covered by runtime tests and the
preserved diagnostic; this barrier does not purport to exclude unseen admissions.

One sync.OnceFunc releases the existing provider barrier on normal completion
and failure cleanup, BEFORE native SIGTERM/Wait. Other five-case policy/sleep/
effect/no-HUP assertions and private setup smoke remain unchanged. No parallel
fixture abstraction or production bootstrap. The barrier/cleanup behavior itself
is SOURCE ONLY; no selected native case executed after this correction.

## Quick evidence

Owner2 final source checks at55fa are retained in
[author receipt](captured-idle-remediation.md): full maintenance4.149s, selected
command units1.246s, full maintenance race10.643s, selected command race3.990s,
gofmt/whitespace, `/tmp/workspace-maintenance-captured-idle-final.{log,status}`,
status0. Earlier failed host-test mode and corrected results remain in that
receipt. These application source bytes are unchanged by fixture edit/fold.

Owner0 actual repo Nix batch passed exit0 in27.559s:
`nix develop --command bash /tmp/workspace-maintenance-provider-entry-quick-690429a7.sh`.
Upfront `.sh/.log/.status/.elapsed/.source` at that prefix, child-only session
scrub/TMPDIR=/tmp/absent provider/LIVE_SWITCH_CODEX unset. Commands after gofmt:

```sh
go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run '^TestMaintenanceNativePortalSetup$' -count=1 -timeout=30s -v
go -C portal test -mod=readonly -race -tags=live_switch_integration ./cmd/workspace-portal -run '^TestMaintenanceNativePortalSetup$' -count=1 -timeout=30s -v
go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run '^$'
git diff --check
```

Actual smoke1test/package0.138s and race1test/package1.317s pass; tagged compile
only0.049s; gofmt/whitespace pass. The smoke exercises existing actual portal/
owner/HTTP/ordinary watch/stop without coverage, not the native provider premise.
Compiled fixture/final SHA256
`b946bc5cd42848ae7ce9404a90270947a2719200e020c6be2177eb719510b458`.
No native binary/version/probe/VM/product build. No broad repeated tests or Nix
check reuse claim from tree equality alone.

## Pure fold/history and compatibility

Preserved exact refs:
`2026-10-28-workspace-deploy-speed-native-failed-f7372e3f`,
`2026-10-28-workspace-deploy-speed-idle-source-55fa6b47`,
`2026-10-28-workspace-deploy-speed-provider-entry-before-fold` (f3dcdbfb051864ad7b621467fb4d887af16587c6).
Ordinary exact-path commit and interactive fixups with normal hooks,
--no-autostash/--no-update-refs under runtime-git.lock; tests unlocked. No
conflicts/source intervention/fetch/baseline update. Final entire tree equals
prefoldf3dc exactly, ordinary diff empty. [Before](captured-idle-before-fold.json),
[final identity/full series](captured-idle-final.json),
[range-diff](captured-idle-fold.range-diff).

Seven final groups:

1. bad9d57bb2e2d54634247947d5834dabc934db45 HTTP
2. 7ce7fae642873ae26c17c29697efc682d6d0eb98 ONE final client pin
3. 9f1b22c976b21a5c9bafb994c2b832f2e6d7c504 diagnostics
4. 70448b7d419c195a35b0510210141a2eec79c0f3 core, including55fa correction
5. 7872df6d9634a4742261a064306f47bcedfe8744 UI
6. c97b07909185441f72fa9d79150fd3956e20632d native fixture, includingf3dc correction
7. 55b878732f1b713173b1d22a67d86ba122f41133 VM/CI

UI/VM/HTTP/pin/diagnostics content unchanged; UI/VM have new parents. No obsolete
separate correction commits remain in final own range. All five pin hashes/full
lock graph, clientb794/public APIs/raw0.164/assembled catalog inputs unchanged.
No SQL/native/submission migration; initial private schema1 and its final readers
remain introduced directly. No supported externally consumed intermediate
maintenance format exists; prior state was disposable tests. Deployed/default
predecessor ancestry and earlier review/failure/source hashes remain preserved.

No review assignment by implementer0. Lead may assign retained reviewer0 the
affected general/architecture/risk lanes against this committed source, even
while original outcome is blocked. This packet neither accepts the broader
admission capability nor grants execution/publication/activation/lifecycle
authority. No native/VM/deploy/integration/reservation action occurred.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
