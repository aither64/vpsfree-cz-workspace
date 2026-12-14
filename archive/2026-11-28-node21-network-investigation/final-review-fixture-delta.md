# Final affected-delta review: corrected watchdog VM fixture

**Findings:** No Blocking, Important or Advisory findings. The corrected committed fixture may proceed to the planned six-case recovery run and then the sixteen-case watchdog run on the same head. This is not a runtime-success, publication, integration, deployment or lifecycle approval.

## Identity, method and exact range

Mandatory FINAL affected-delta review, not early/advisory. Overall risk remains HIGH. dev-session current confirms 2026-11-28-node21-network-investigation; both DEV_SESSION identity variables are absent and the trusted binding matches. Live roster revision 37 confirms reviewer0/thread 01a2230a-e71e-79c1-946c-7ee181f77c7c, purpose review, ready, read_only, saved gpt-6.1-sol/xhigh. Settings retained. Direct independent review, no subagents, file writes, tests or VM launches.

Repository: git@github.com:vpsfreecz/vpsadmin.git.
Worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-28-node21-network-investigation/vpsadmin.
Branch: 2026-11-28-node21-network-investigation.
Current complete reviewed range: 07b9fca3a5d6e54d38aae96b5db6a520840c8e80 .. e7f4dd790d63c00d07c18f321c4132791c487a91.

Complete current history:
1. fad5ad574f3e9ce05acc09d80438ddabfbd8ffc4 — nodectld: upgrade Bunny to 3.6.0
2. e7f4dd790d63c00d07c18f321c4132791c487a91 — nodectld: recover AMQP stalls only when SQL works

Prior final-review.md covers the original complete four-lane range ending b503001cb21929ac141d5e24611d8bf04bfc5c6c. Independently verified that b503..e7f4 changes ONLY tests/suite/admin/nodectld-minimal-watchdog.nix. All runtime, dependency, maintained-documentation, selector and other test blobs are byte-identical. Reused prior unchanged architecture/source conclusions. Final HEAD remains e7f4 and project/index are clean. Local origin/master remains 07b9; fresh remote-fetch evidence is the owner's receipt.

Read/reused the mandatory-review skill, selected general/scope/risk references and unchanged applicable workspace/repository procedures from their complete reads in this context. Independently inspected the actual delta/current fixture, complete history, packet/evidence, D1 discriminator, rendered config and the pinned native runner's script/tag/hook semantics.

Recomputed hashes:
- Delta: 09ed4250c505da80f7490516a37796e2247e590677a0921f5e53e0f75d922c96.
- Complete current diff: fc0c2ca01bc83ee8cc4c8820a86f0efa6dd9e1490c3f508d87272a61ffc17612.
- Inspected retained I2 range-diff artifact: 41fa293a6d4add7b8fb4b28dc046025b1070473a998ff82d2dcf406e33cd5160.

## Scope and proportionality lane

The request remains Bunny 3.6 plus the SQL-gated AMQP restart reason, unchanged independent transaction watchdog and no added backoff. The correction is confined to meaningful verification of that deliverable.

The 604-line delta (380 additions/224 removals) substantially reflects reindentation and relocation into one shared Nix script function. Substantive additions are disposable profile selection, real-loss/recovery observations, failure diagnostics and two existing native named-script entries. No production policy, new runner/framework/export, generalized registry, dependency stream or product capability is introduced.

The failed VM evidence justifies separating production-timing recovery from intentional fast expiry. Using existing #recovery/#watchdog selection is proportionate. The unsupported --test-config route is absent from final source; neither a speculative DNS production patch nor a confidence repeat of the unchanged product suite is needed.

## General lane: fixture correctness

Production timing remains active unless the disposable acceleration marker exists (lines 23–37). Suite/backend and initial daemon prerequisites are separate (243–276). The intentional scenario context writes the marker and performs one controlled service restart after readiness (345–350). This removes the original global ten-second deadline from normal initial startup and real TCP recovery, while preserving 10s/1s acceleration for deliberate expiry. Fast-restart readiness is checked explicitly.

The real recovery example (295–340) establishes same-PID ready/nonrecovering baseline metadata, clears old recovery/error markers, injects actual TCP REJECT, waits for the recovery-start callback in that PID/generation, removes the exact rule in ensure, and requires completed/recovered snapshots with a newer generation and ready/nonrecovering state. It then requires unchanged wrapper/child PIDs and actual application work. Artificial close_transport is removed.

Concurrent workers make real RpcClient calls and cleanup; worker value/join observation precedes the completion marker and errors retain full messages/backtraces. A callback alone or an open socket cannot pass the test.

The existing AMQP-only stall, SQL-outage suppression with the old reason isolated, pause, stale polling, SIGSTOP/TERM-to-KILL, crash, nodectl restart/stop and full service-stop cases retain their assertions (362–466). No production policy assertions were weakened.

Readiness failure now captures service results/restarts, startup journal, socket/status and fixture snapshots for both roles (166–195, 243–275). The pinned evaluator's before-context exception propagation aborts further evaluation instead of repeating the same 180-second prerequisite per case. Concurrent JSON snapshot replacement is tolerated; PID/generation checks prevent stale-marker success.

## Native selection and CI coverage

Inspected tests/make-test.nix and the actual pinned native runner. Both entries use the same machines/profile helpers, with testScriptJobs=1. Each has its own backend, per-role production readiness and accelerated readiness prerequisites; neither requires the other script to have run.

The original 20 scenarios are partitioned without omission, with two added fast-profile readiness examples:
- #recovery: 6 examples, normal work/real recovery/fast readiness for both mailer and DNS.
- #watchdog: 16 examples, eight intentional watchdog/supervision cases per role.
There are 22 distinct role/scenario pairs.

Rendered configuration contains exactly these two script keys. The pinned TestScript inherits test tags, so both retain ci/admin/node/dns and existing metadata. The unchanged CI workflow selects by tag filters without an exact single-script path and therefore includes both. Native exact-path CI receipts agree. Whole-suite/default CI coverage is not narrowed.

The bare exact path admin/nodectld-minimal-watchdog is now ambiguous under the existing runner because there are two scripts. Current packet/brief correctly select #recovery and #watchdog; the full group is quoted 'admin/nodectld-minimal-watchdog#*'. This is normal named-script behavior, not silent omission of a default script.

## Risk and compatibility lane

No production, protocol, configuration, acknowledgment, retry/replay, daemon-cleanup or deployment behavior changes in this delta. Prior unchanged production architecture/risk conclusions remain applicable.

The correction verifies recovery under production timing and both supported minimal roles, then uses fast timing only for intentional faults. Rule cleanup, same-PID/generation proof, real RPC/application work and existing TERM/KILL/service assertions are retained.

The old VM remains failed evidence. Mailer case 4 was interrupted by the accelerated AMQP restart; mailer cases 5–10 passed at b503. D1 correctly leaves the actual DNS missing-socket startup cause unproven because its startup journal was unavailable. This fixture correction does not convert that uncertainty into a DNS diagnosis. New runtime evidence is required.

## Complete history, dependency streams and migrations

Current history preserves the two logical purposes. Fixture corrections and native selection are consolidated into amended I2; no obsolete correction/fixup commits, unsupported selector path or transitional fixture mode remains in the current range. The final I2 message explains the timing/partition correction.

I1 is unchanged. No new dependency/channel/input update occurred. Its one Bunny stream remains consolidated across the three actual libnodectld consumer closures. No repeated or superseded dependency stream remains.

**No migrations.** No schema, persisted-state, generated-client or transitional migration changes were added. Empty migration lineage remains sound. Old reviewed/failed and intermediate heads remain historical receipts; they are not claimed to be ancestors or deployed revisions of the amended head. No deployment/integration is established.

## Documentation placement and preservation

No maintained-documentation blob changed. The prior placement/preservation conclusion remains: README → docs index → docs/operations/nodectld.md provides operator guidance; transaction failure/rollback links, recovery limits and effective-unit rollback warnings remain intact. No prerequisite, supported upgrade instruction or recovery requirement was removed or moved.

Failed execution, superseded selector attempts, exact native inputs and next commands appropriately stay in i2-evidence.md/i2-review-packet.md. Their final sections distinguish preflight/preparation from unrun runtime results. No project runbook addition is needed solely for this test partition.

## Verification evidence and limits

Reused owner Ruby syntax, Nix parse/format, whitespace, extracted deadline/profile, rendered registration, native exact-selection/CI and normal-hook evidence within its scope. Final normal-hook log confirms all precommit and commit-message checks passed. No unchanged product checks were rerun.

Independently verified current fixture hash da8db7210a8ef270f03c1a39770600fcf616ffe689f4339138bb0b9fa08fac8d and lock hash 217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858 match native archive /nix/store/4jclvmn84n17cwmdhffnq1yllxqpxq0b-source. Rendered recovery/watchdog hashes match b68aeb3b8410ce62e3f00e60e070c4475ceb9bc6bdaeccc3eb00d4bdcc86e62d and d38085b033af46bd309c49cc82a4bbcffaec314577e71efa38658b7c7aab2650. The retained input graph binds preflight; emitted actual run inputs still require comparison.

No corrected-head VM has booted. Neither script has a corrected-head runtime pass. The failed old run and partial mailer successes do not replace completing the two corrected sets. Runtime may still expose fixture/product failures, and the actual former DNS startup cause remains unknown.

Accepted prior limits remain: one broker plus a refused alternate is not exact multi-broker reproduction; idle recovery does not prove every inactive entity exists; a SQL read does not prove all writes/locks; restarting cannot guarantee exactly-once external effects.

**Next:** lead persists this report as final-review-fixture-delta.md and releases the prepared monitored six-case recovery run. On success, run the sixteen remaining cases once at this same head with separate fresh states and captured outer logs. Escalate the first meaningful failure with diagnostics.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/

Returned through report_to_lead for lead persistence. Reviewer remained read-only; no session lifecycle action.
