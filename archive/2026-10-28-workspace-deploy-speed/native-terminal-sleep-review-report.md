# Independent affected review: native terminal-sleep fixture

Reviewer0 report saved by the lead, 2026-10-29. Reviewer made no writes.

## Decision

NO findings in the assigned general/risk fixture delta. Source is suitable for the lead's next acceptance disposition. This review does not execute or release a native/VM run and does not establish wire acceptance.

## Scope and identity

- Reviewed `e2a7697ebdb6af35bdcc627f725b1f37c2984134..b82c0ebb0eabfa40894094a887ecc1d9cf3eef94`: only `portal/cmd/workspace-portal/maintenance_native_integration_test.go`, +150/-6.
- Final tree2dedcd6a8c923af85d7c5c30e41cae940c3a1020; exact base remains d0e4318cb1872feb69f3109f032870c310f14bdf.
- HIGH risk acceptance boundary; general and risk/compatibility lanes. Retained original production/projection/scope/history conclusions; no redundant whole-source review.
- dev-session current from bound tracking CWD matched2026-10-28-workspace-deploy-speed. Both DEV_SESSION variables absent, consistent with trusted developer binding.
- Live roster reconfirmed reviewer0/thread01a182cd-7ee0-74d3-b251-99627f1e5f7e, gpt-6.1-sol/xhigh/read_only, review purpose, ready. Settings unchanged, no overrides or nested agents.
- Read packet, accepted mechanism, affected source and adjacent provider/cleanup/proof flow, final/fold/preflight/compile receipts. Reused unchanged mandatory workflow/applicable procedures/AGENTS and general/risk references.
- No edits/report writes, tests, native/VM/build, publication/push/fetch, deployment/integration, claims or lifecycle actions.

## Stock contract

Independently read official rust-v0.164.0 sleep handler, spec_plan, current_time and SleepItem source. clock namespace / sleep function / duration_ms=number, required object field and additionalProperties=false match the fixture's declaration check (fixture:414–437). Handler accepts integer1..43200000, binds item.id to call_id, emits item started/completed, and returns successful text containing "Sleep completed." (sleep.rs:95–158). SleepItem has id/durationMs without status. Local SystemTimeProvider is selected without external reminder configuration.

spec_plan.rs:1365–1390 supports declared model capability "clock" under ModelDriven selection; the fixture changes only the existing positive code_mode/strict=absent/!otherEffect catalog. Other four catalogs stay empty, five total cases remain, and no shipped model/feature/reminder/AlwaysOn/native configuration is forced. Offering curr_time as the same capability's consequence does not cause the fixture to call it. The claimed capability is explicit synthetic input, not an assertion that the previous empty catalog offered sleep.

## Provider and genuine proof

- The first direct-probe reply remains held until the ordinary observer/private owner is retained. The provider verifies an actual offered clock.sleep declaration before emitting the real call with distinct constant call_id and duration_ms=1 (:321–374).
- The next model request must contain exactly one function_call_output for that call_id whose successful output contains the native completion text. Only then is the direct maintenance MCP emitted with a separate call_id. Failure is surfaced through the bounded provider error channel and final providerFailure check, without a skip or forced fallback.
- Native history is read, not fabricated: exactly one sleep row with matching source turn/call_id/durationMs and absent status is required, and the source turn must still be inProgress (:985–1021).
- The existing private owner snapshot must have exact owner/generation/pending MCP identity and precisely one terminal digest. Actual Controller.Renew runs AFTER that row exists and verifies persisted thread/turn/socketEpoch/nonce/ack/item/boot/lease (:1047–1067). It exercises the production NativeAdapter's two parent passes, current cleanup and final snapshot reproof; the fixture adds no hasher or replacement readiness predicate.
- Digest equality survives writer drain, then the new beforeHUP callback checks the live owner snapshot and performs another actual Renew immediately before existing cutover intent/HUP handling (:1128–1146,1247–1253). Readiness is not inferred from a timer, the tool-output text or a completed row alone.
- The extra completed sleep remains in the source turn for the existing post-exit VerifyFinished check, so successful execution also traverses independent completed-turn cleanup.
- Existing direct/nested/strict refusal, real running-other-effect negative, blocked sampling, queue/goal retention, single HUP/drain/successful exit, source-owner release and passive restart checks remain. Provider call-count expectations are captured after the extra sleep exchange, preserving the original post-MCP +1 check.

## Risk and cleanup

This changes fixture model replies, bounded failure reporting and assertions only. Private temporary HOME/CODEX_HOME/profile/state/sockets and the existing real activity/owner/HTTP composition remain. No live host profile, workspace socket, systemd operation or lifecycle helper is added. The beforeHUP callback is synchronous in the existing test flow, not a background action. Existing owned native-group cleanup, one-shot FIFO release and provider/owner/client closure remain; failure cleanup is not counted as graceful-drain proof. No new cleanup authority or production bypass is introduced.

## History and provenance

Independently confirmed clean b82c HEAD/tree, exactd0 merge base, exact whole-tree equality with prefold09d0038a93a638440216a75b04f47859fe8ae695 and empty ordinary diff. Fixture SHA256 independently matches134d9ad52f82c6b362cd754bf7c3396688928fda90d0d07f5a89146e3f4fffe5.

Only the native fixture path changes frome2a. Seven final groups: bad9d57b,7ce7fae6,9f1b22c9,07705842,045a74bb,c2690894,b82c0ebb.

The sleep follow-up is folded into owning native groupc269; VM group content/patch is identical with a new parent. No obsolete separate fixture follow-up remains. Production, clientb794, all five pins, VM and base are unchanged. No repeated dependency stream, migration or supported intermediate format is introduced. Original whole-history/schema1/migration conclusions remain.

## Evidence and limits

Inspected compile receipt status0 and19.955s elapsed, expected tagged Go "[no tests to run]" output and exact source fingerprint. This is compile-only, not a passing native case. No current package closure/build/wire result is inferred from formatting, tree equality or earlier evaluated identities.

The added source now targets the previously missing real sleep event/history digest path, but it remains UNEXECUTED. Actual declared schema/exposure, function output, native event ordering/materialization, exact full-payload digest match, renewed lease after writer drain, graceful drain/exit and five-case outcomes must still be observed at the released exact head. A future sleep PASS would not establish native webSearch wire equivalence. Systemd/whole-profile recovery, composed launcher and deployment usability remain separate acceptance gates.

No new source-review finding blocks the lead's next disposition. Native execution remains held until lead release. Deployment approval withdrawn; integration unapproved; session open.

Official source references inspected:

- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/core/src/tools/handlers/sleep.rs
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/core/src/tools/spec_plan.rs#L1365
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/core/src/current_time.rs#L28
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/ext/items/src/sleep.rs
- https://github.com/openai/codex/blob/rust-v0.164.0/codex-rs/app-server/tests/suite/v2/sleep.rs#L178

Stable session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
