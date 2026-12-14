# Final independent review: Bunny 3.6 and AMQP watchdog

**Findings:** No Blocking, Important or Advisory findings. The reviewed committed deliverable may proceed to the planned long VM verification. This is not a deployment, integration or final delivery approval.

## Identity, scope and method

- Session: 2026-11-28-node21-network-investigation, workspace /home/aither/workspace/ai/vpsfree.cz.
- Reviewer: reviewer0, native thread 01a2230a-e71e-79c1-946c-7ee181f77c7c. Live roster revision 37 confirms purpose review, state ready, access read_only, saved gpt-6.1-sol/xhigh. Settings retained; no overrides, subagents, code edits or test runs.
- dev-session current from the session records directory returned the exact bound slug. Both DEV_SESSION identity variables were absent; the trusted thread binding matches. Calling current from the workspace root initially returned no session; selecting the intended records directory resolved that lookup without adopting another identity.
- Mode: mandatory FINAL independent review, HIGH risk because this changes privileged node-daemon restart behavior and upgrades a major AMQP client.
- Read the mandatory-change-review skill and all four lane references in full, workspace/repository AGENTS and routed project, session, Git, documentation, development and verification/testing guidance. Applied documentation placement/preservation guidance and read the handoff guidance.
- Independently inspected the complete two-commit series, actual final diff, relevant surrounding runtime/spec/operations code, actual Bunny 3.6 source for recovery and private registry compatibility, package consumers and owner check logs. The packet supplied context and evidence, not the review conclusion.

Repository: git@github.com:vpsfreecz/vpsadmin.git.
Worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-28-node21-network-investigation/vpsadmin.
Branch: 2026-11-28-node21-network-investigation.
Reviewed base: 07b9fca3a5d6e54d38aae96b5db6a520840c8e80.
Reviewed final head: b503001cb21929ac141d5e24611d8bf04bfc5c6c.

The complete range is:

1. fad5ad574f3e9ce05acc09d80438ddabfbd8ffc4 — nodectld: upgrade Bunny to 3.6.0
2. b503001cb21929ac141d5e24611d8bf04bfc5c6c — nodectld: recover AMQP stalls only when SQL works

Recomputed final diff SHA256: dd9f68d6eb8a51fccbc7a10c57512dbaa8c11c13c4225e2a0f1d00ab6bccac54, matching the packet. Final inspection found HEAD unchanged and project/index clean. Local origin/master and merge-base remain the exact reviewed base; fresh remote evidence is the owner's 19:36 UTC fetch, not a new reviewer fetch.

## Scope and proportionality lane

The actual request and later decisions authorize Bunny 3.6 plus a new AMQP restart reason gated by working SQL, with no added backoff and no change to the independent transaction watchdog. The final diff is 26 files, 1225 insertions and 60 deletions, including six generated lock/gemset files, focused specs, a bounded extension of the existing VM fixture, and 38 lines in the existing operations page.

Scope is proportionate to the accepted operational boundary. The two small metadata/probe classes and wrapper integration serve current restart requirements. There is no general health framework, replacement supervisor, new health RPC, in-place session swap, custom recovery owner, service-policy change, schema/wire migration, or unrelated application dependency upgrade. One early read of the same probe addresses strict freshness under local-control latency; it does not create SQL retries or a new backoff policy. The delivered milestones and retained evidence explain the implementation growth; the investigation/design period should not be counted as undelivered implementation time. No optional subsystem needs removal before verification.

## General lane

The new reason requires a currently aged AMQP episode and a fresh successful same-episode SQL result. Missing, stale, pending, failed, overrun, mismatched and unavailable evidence cannot authorize it. The final verified snapshot checks the current oldest operation/start and daemon/episode identity before stopping.

Healthy overlapping operations advance age to the oldest still outstanding operation. Failure/recovery age remains latched. Pending required work prevents callbacks or RPC proof from clearing the episode. Local timeout detection and delayed propagation are distinguished, so final bookkeeping cannot invalidate a newer recovery pass, while a new timeout invalidates interim proof. Idle clearing and the one settling allowance match the accepted observable limit.

The wrapper retains transaction progress/check fallback and evaluates its existing restart first. transaction_watchdog.rb is byte-unchanged across the range. The new DB condition does not gate the old reason. Early AMQP reads disable probe scheduling, bind daemon/episode/attempt, are consumed before the call, do not run transaction policy, and do not reset the ordinary deadline.

Tests cover the main timing, suppression, overlap, failure propagation, cleanup and identity boundaries. No correctness finding was identified from the source or test changes. Verification limits below remain explicit.

## Architecture and repetition lane

Ownership fits the current architecture: NodeBunny owns transport observation, RpcClient supplies existing setup/cleanup and roundtrip proof, AmqpWatchdog owns short-lived metadata, WatchdogDbProbe owns independent SQL evidence, and the existing wrapper owns escalation. Existing TransactionWatchdog thresholds/results and the TERM/KILL stop path are reused rather than copied into a second supervisor.

Metadata snapshots take only the dedicated short mutex; SQL, Bunny locks, joins and backtrace collection are outside it. The SQL worker is single-flight, makes a finite rotated host pass, closes its connection in ensure, discards deadline overruns and never joins in control/shutdown. It does not enter Db's unbounded reconnect wrapper or borrow the transaction connection.

No new registry or duplicated business/protocol rule requires extraction. Private Bunny channel-registry access remains isolated in registered_channels; actual 3.6 Session source still provides the expected mutex/registry/unregister behavior, and the focused regression exercises surviving-channel recovery with real Session/Channel code.

Consumer discovery confirms the changed libnodectld dependency closure is packaged libnodectld, nodectld and nodectl. All three lock/gemset pairs select Bunny 3.6.0 and OpenSSL 4.0.2 consistently. API/console-router own separate Bunny dependency sets and are not accidentally repinned. No external shared-provider interface change or additional consumer migration is required by this patch.

## Risk and compatibility lane

The AMQP message shape, persistent flag, correlation/reply handling, read/write retry counts, business error interpretation, acknowledgments and replay policy are unchanged. The new request-generation capture only controls watchdog recovery proof: send_and_receive still returns the received response, and existing send_request result/error/retry handling remains intact. Old-generation replies are not dropped.

RPC cleanup still deletes the reply queue then closes the channel. Setup keeps the existing timeout retry count/delay and channel-registration safety rule; the new pre-attempt nil assignment identifies whether a timeout was already observed by channel-open recovery. It does not unregister a timed-out later setup channel or add a replay path.

Watchdog status gains additive local scalar snapshots. Missing fields suppress the AMQP reason while preserving transaction fallback. Existing wrapper-disable modes retain their coverage limits. Mixed node/client versions need no fleet-wide cutover; the planned VM run still needs to establish actual packaged messaging/recovery with the current server-side consumers.

No new credential exposure or trust boundary was found. Probe output uses categories instead of exception text, and the native connection follows the existing node connection security policy. This table read proves authentication/table-read access, not universal SQL write or lock health.

Rollback selects the prior package/client behavior, with no state conversion. It cannot undo already executed external effects, and the existing service-unit rollback coverage warning remains. No deployment or integration has occurred or is authorized by this review.

## Complete history, dependency streams and migrations

Both commits have coherent independent purposes, rationale-bearing messages and supporting tests. Watchdog corrections are folded into its owning commit. The superseded unpublished e374da7ad052dfb52c62b94c49e05d4042735d24 is absent from the reviewed range. No obsolete unmerged approach, transitional shim or fixup history remains.

There is one Bunny dependency-selection stream in fad5ad574f3e9ce05acc09d80438ddabfbd8ffc4, consistently updating the three actual consumer closures and the constraint. OpenSSL is the necessary new dependency; existing amq-protocol/logger selections are retained. There are no repeated/superseded dependency update streams across the two commits, and no retained intermediate release/consumer/state boundary requires justification. The later shared NodeBunny spec edit adds watchdog coverage, not another dependency update.

**No migrations.** No schema, persisted-state, generated-client or transitional migration paths appear in either commit or the final diff. Migration lineage is sound with an empty inventory; no unapplied intermediate schema is retained. Owner evidence records no merge, release, deployment or external consumption of this work.

## Documentation placement and preservation

Documentation is appropriately placed and preserved. Root README links to docs/README.md, which already links to docs/operations/nodectld.md. The maintained operator page owns timing, SQL gate meaning, early follow-up behavior, callback limitations and supervision. These explanations remain useful without branch or private-session context.

The changed prose agrees with final source and distinguishes a completed recovery pass from proof of every topology entity. It states the independent transaction-watchdog DB-outage caveat and preserves uncertainty/acknowledgment semantics. It contains no claim that the prepared VM or production rollout has succeeded.

No passages or supported upgrade instructions were moved or removed. Existing service-manager commands, shutdown deadlines, post-recovery application checks, transaction failure/rollback link and effective-unit rollback warning remain. docs/transactions.md#failure-and-rollback exists and remains the authoritative application-failure reference. Individual incident hypotheses, exact revisions and execution evidence remain in session records. No new ordered upgrade/state conversion requires a separate upgrade guide. No documentation-placement or preservation exception was identified.

## Verification evidence and limits

Owner passing evidence was reused within its scope; no unchanged check was duplicated:
- I1: 14 focused examples; dependency metadata consistency; touched lint and normal hooks.
- I2: full focused 75 examples, followed by changed scheduler/adapter 29, metadata/CLI 33 and final metadata/NodeBunny/RPC 31 examples, all with zero failures. Inspected logs confirm the stated successful batches.
- Root lint: 17-file clean batch and final six-file clean batch.
- Nix formatting; selector 16 runs/55 assertions with zero failures; final normal precommit and commit-message hooks.

These are scoped passing results and source review, not a claim that every test was rerun together on the final commit. Reuse for unchanged inputs is reasonable.

The extended admin/nodectld-minimal-watchdog VM is prepared and unrun. It must next validate real single-broker interruption with a refused alternate, concurrent RPC setup/cleanup, subsequent real work, AMQP-only stall with real SQL eligibility, SQL outage suppression with the old reason isolated, restoration, and retained process-stop/service behavior.

Accepted residual limits: no reproduction or proof of the original multi-broker interleaving; a completed Bunny recovery pass plus 30 seconds quiescence cannot prove every inactive entity exists; SQL reads do not prove every write/lock operation; a native probe overrun intentionally remains single-flight/ineligible; watchdog restart cannot guarantee exactly-once external effects. These limits are documented and do not justify expanding this change into a health framework.

**Next action:** lead records this review, then the assigned I2 owner runs the planned VM under the required monitor and owns any resulting fixes. Full delivery readiness, publication, integration and deployment remain separate steps.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/

Report returned through report_to_lead for lead persistence as final-review.md because reviewer0 remains read-only. No file writes or lifecycle actions were performed.
