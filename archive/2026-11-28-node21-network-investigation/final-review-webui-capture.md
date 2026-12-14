# Final affected review: opt-in WebUI browser diagnostics

## Findings

**Advisory — General/documentation — tests/README.md:63, new behavior at tests/suite/webui.nix:557 and tests/runner/extensions/after_test_script_run.rb:26; head 03351110d64eeb4d43bc802ad5cf9ef69e19072f.** The durable opt-in switch and its retention limits are explained only in session records. Add one concise paragraph/example to the existing Webui Playwright section covering VPSADMIN_WEBUI_DIAGNOSTICS=1, the state-directory export location, copy_complete versus trace validity, incomplete/raw-only results and cancellation/no-destructive limits. Mention that raw browser traces can contain sensitive data and remain local/untracked. Without it, a future test maintainer must recover this session to discover the feature or understand that copied raw files do not imply a readable ZIP and that the normal CI log uploader does not retain them. No new guide or framework is needed. This does not block the bounded diagnostic run.

No Blocking or Important findings. No implementation correctness/security defect was identified within the explicitly bounded capture contract. This review does not authorize the long run, publication, integration, deployment or any lifecycle action.

## Identity, scope and exact range

Mandatory FINAL affected review after committed changes and passing quick checks, not early/advisory review. Overall branch risk remains HIGH; this new capture delta is bounded test diagnostics. All four lanes were assessed directly.

Verified dev-session current: 2026-11-28-node21-network-investigation. Both DEV_SESSION identity variables are absent; trusted session/workspace binding matches. Live roster revision 37 confirms reviewer0/thread 01a2230a-e71e-79c1-946c-7ee181f77c7c, purpose review, ready, read_only, saved gpt-6.1-sol/xhigh. No overrides, subagents, source/record writes or tests.

Read/reused mandatory-change-review and all four full lane references, applicable workspace/repository guidance and the current design/evidence. Reused prior unchanged production conclusions from final-review.md, final-review-fixture-delta.md and final-review-refresh.md. Independently inspected the new helper/hook, surrounding code, pinned native runner/OsVm interfaces and lifecycle, actual preflight scripts and receipts, current series and final diff.

Repository: git@github.com:vpsfreecz/vpsadmin.git.
Worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-28-node21-network-investigation/vpsadmin.
Branch: 2026-11-28-node21-network-investigation.
Complete reviewed range:
e1ec33c7090c4d1cb94c0955f945c41a62604e87 .. 03351110d64eeb4d43bc802ad5cf9ef69e19072f.

Exactly three commits:
1. b52fb3798cecf0ad999111f667346ab9487c407a — Bunny upgrade and necessary optional-publication compatibility.
2. cd5f2c65c3b548f5f920495ef2c3dc5805c27558 — SQL-gated AMQP watchdog and its verification.
3. 03351110d64eeb4d43bc802ad5cf9ef69e19072f — separate opt-in browser diagnostic retention.

The first two commits are unchanged. Independently verified cd5..033 changes ONLY tests/suite/webui.nix and tests/runner/extensions/after_test_script_run.rb (+76/-5), with 28 unique paths in the full feature range. Final HEAD is unchanged and project/index clean.

Recomputed delta SHA256:
d02c08007ca4f59e71b3cbc563ecf24b20ca8dfb81fc88cb37ae57236e0e5fae.
Recomputed complete range diff SHA256:
9207f4c676643d30366daed54505667a67e74fece07e661b7aeca32db89a0a01.

Local origin/master is now 426c87cabd524bb37f37d9f2aa80b1eb35fcd601, beyond the selected reviewed e1ec base. This report is for the exact supplied range, not a fresh-target integration-readiness certification. Lead retains ordinary freshness disposition before publication/integration; no remote fetch or branch mutation was performed by reviewer.

## Scope and proportionality lane

The observed current-cd5 grouped watchdog run already passed all22 cases. The remaining three WebUI failures lack retained browser/request/action timing, so capturing the missing evidence is justified. The source does not assume that unrelated SQL/NaN symptoms caused those failures and makes no speculative product fix.

The implementation uses one host environment switch, native Playwright tracing/global timeout, the existing shared directory and the existing after-script hook. There is no new request recorder, unrestricted DEBUG, Playwright patch, generic framework/export, CI workflow, product/API change, retry or increased action/navigation budget. The diagnostic-purpose third commit is independently reviewable and should remain separate from the two product purposes.

The 60-second native cutoff reserve shortens only opt-in browser execution relative to unchanged outer budgets. It is an evidence-collection choice, not a successful-test result or revised product SLA. The planned three-script subset and first-capture/35-minute reassessment avoid a full unchanged CI/watchdog repeat. No additional mechanism is needed before trying this bounded capture.

## General lane: results, artifacts and compatibility

Without VPSADMIN_WEBUI_DIAGNOSTICS=1, helper command semantics, result directory, native status capture, existing failure output and hook journal/teardown behavior remain unchanged. New requires and an unused diagnostic branch do not alter normal browser retries/assertions.

With the switch, the helper validates a real host/guest mount sentinel before browser work, uses the existing per-script safe name, writes native results directly into the mounted shared directory and retains live stdout/UTC manifest. It deletes only that script's existing results path and existing per-script HOME. Native Playwright trace-on/global timeout uses unchanged outer budgets minus60 seconds; current targeted values are 1740/3540/2640 seconds.

The pipeline captures PIPESTATUS[0], so tee success cannot turn a failed browser into success. The shell exits that native status, and StandardError handling re-raises the original command/outer exception. Manifest-write failures warn rather than replacing it; the existing post-browser transaction-idle failure handling remains intact.

The export precedes expected-result skipping, ordinary failure journals and machine teardown. Hidden trace chunks are included. Copy and hashing run inside the30s timeout; errors are contained. Inventory records copy_complete, file sizes/hashes and a separate trace-state label. ZIP presence is explicitly unverified. A full copy of raw records is not represented as a finalized trace or successful browser result.

No source path discovered causes the export to traverse unrelated per-script directories. Current script names match run_playwright names and map to distinct safe directories. The helper/hook introduce no automatic upload of the raw artifacts.

## Architecture and repetition lane

The capability stays with its current owners: WebUI helper controls browser invocation; the existing repository after-script extension owns durable host export; native Playwright owns traces; native runner/OsVm owns command and machine lifecycle.

Verified pinned runner behavior: extensions load from original_repo_root/tests/runner/extensions; after_test_script_run supplies script and state_dir; the hook runs after script evaluation and before do_run stops/kills/destroys guests. Expected results therefore still export before the existing early return.

Verified pinned OsVm SharedDir host_path/machine_mountpoint and mount_shared_dir_once behavior. The protected access is a deliberate, narrow pinned-provider coupling also used by native shell file transfer, not reflection attempting multiple unknown shapes. The existing sentinel will validate actual mounted visibility at first VM use. No provider/public interface changed, so an upstream framework modification or cross-project adoption campaign would expand scope.

One helper/hook path covers all current WebUI scripts. Existing script metadata/selection remains authoritative; there is no new parallel registry. The targeted three native selectors and brace union evidence use existing supported selection.

## Risk and privacy lane

This is disposable test evidence, not production access. The environment variable is opt-in on the host evaluator/extension process. New manifests and inventory expose script identity, timing, categories, paths and hashes rather than adding request/header/body logging. Native traces can inherently contain sensitive values; raw records remain local/untracked and reports must continue to use safe summaries. The advisory documentation should preserve this restriction for future users.

Pinned OsVm TERM is near outer-minus7s, with only2s before KILL. The code and final design correctly do not promise ZIP finalization, error context, DOM view, hook execution on external cancellation, or that a late detached browser has stopped writing when copy completes. The separate shared backup with --no-destructive is appropriate for this diagnostic run; it is not a cancellation-hook guarantee.

No lifecycle cleanup or global signal handling is added. Copy failure cannot replace the primary result. The prepared run must retain exact native process ownership and reconciliation under its existing monitor procedure.

## Evidence assessment and limits

Reused, without rerunning:
- Actual extracted helper plus actual hook real-browser cases for assertion failure, success, native global timeout and outer TERM, and export-error preservation.
- Readable ZIP for assertion/success; timeout cases retain native raw network/trace/resources and finite linked timing records, with one unfinished action. They are explicitly incomplete and do not promise error context.
- Original copied files surviving synthetic shared teardown.
- One forced-KILL proof using a fresh precisely owned TERM-ignoring group plus previously emitted real raw browser records through the actual final collector. Receipt records TERM-to-KILL about2.00118s, both owned PIDs joined SIGKILL/group absent, preserved137, six retained hash-verified files, copy_complete true and incomplete trace state. It launched no new browser and is not a real guest KILL or original-CI reproduction.
- Final syntax/Nix format/parse/whitespace/touched Ruby lint, normal hooks/commit-message checks, rendered script validation and exact selector union.

The historical real-browser harness did not record detached browser PIDs. Late source error-context recreation disproves any claim that its initial tool completion established all-descendant quiescence. The evidence now explicitly withdraws that claim. A bounded absence of live root references does not prove historical reaping, and the later fully reconciled tiny forced-KILL group does not repair that old evidence limit. No extra scan or cleanup is justified by this review.

The new host collector can preserve files that exist when copied; it cannot guarantee records a still-running browser writes afterward. This is consistent with the narrowed incomplete-trace contract and is material when interpreting a later timeout capture.

No VM or three-script runtime result exists at033. The synthetic proof is about capture mechanics and status/retention, not the application fault. A green three-script subset would not explain the original full-CI failure or prove its relation to the AMQP change. Native scripts shuffle/share guest state and do not reproduce preceding full-CI state/order.

## History, dependency streams and migrations

The full current range has three coherent independent purposes. The third message explains final behavior/rationale and retains no superseded capture approach or fixup commit. Prior product corrections remain folded into their owning commits; no obsolete unmerged approach/transitional implementation remains.

One consolidated Bunny3.6/OpenSSL4.0.2 stream remains in I1 across the actual libnodectld/nodectld/nodectl closures and constraint. The capture commit adds no dependency/input pin, repeated update stream, generated churn or external supported-consumer boundary.

**No migrations.** No schema, persisted-state, protocol, generated-client or transitional migrations appear in the complete current feature range or capture delta. Empty migration lineage remains sound. Old receipts remain scoped and no reviewed predecessor is falsely called merged or deployed.

## Documentation placement and preservation

Existing product/operator docs remain byte-unchanged and accurate for prior review conclusions: README/docs route, nodectld timing/SQL gate, transaction uncertainty and recovery/unit-rollback warnings are preserved. No supported upgrade path or prerequisite was removed or moved.

Current investigation, exact commands/inputs/budget, raw paths and historical PID limitations appropriately belong in session design/evidence. Those execution records should stay there. The reusable opt-in itself deserves the small tests/README addition identified above; this is the only placement gap. No new document bundle, per-command metadata or duplication of session receipts is requested.

## Current prepared inputs and next boundary

Independently matched both changed source blobs to /nix/store/00w1m52m6mzi9n9bqdyc7p9ni55a21jy-source.
Prepared config:
 /nix/store/vdal9vy79l1vj9dmkhx6zqyidaxgfd1w-os-test-vpsadmin-webui.json
Derivation:
 /nix/store/q90jfl20qh2a45mbhrxqvn4m498lgn1n-os-test-vpsadmin-webui.json.drv

Full7576-path graph hash verified:
aed3e4d6b3aeb3e165268edf8bcafbcef48b95f78f041b4bf492af86bf49d12a.
Manifest records current three script hashes and guest systems; no earlier compiled-input equality is claimed. Actual emitted runtime inputs remain authoritative when launched.

Lead should record/dispose of the advisory and decide release of the prepared exact three-script diagnostic run. Preserve fresh state/log guards, opt-in, pipefail/tee, --no-destructive and the existing first-useful-capture/35-minute reassessment/owned-stop boundaries. No broader campaign, watchdog repeat, retry, publication, merge, deployment or session lifecycle action follows from this review.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/

Returned through report_to_lead for lead persistence as final-review-webui-capture.md. Reviewer remained read-only.
