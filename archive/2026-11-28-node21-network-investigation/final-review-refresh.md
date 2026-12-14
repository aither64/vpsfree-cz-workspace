# Final refresh review: grouped initialization and updated VM baseline

**Findings:** No Blocking, Important or Advisory findings in the affected review. The committed refresh satisfies this review gate. Exact-current-head grouped CI remains required; this report supplies no publication, integration, deployment or lifecycle approval and makes no current-head runtime-pass claim.

## Identity, scope and method

Mandatory FINAL affected review, not early/advisory. Overall deliverable risk remains HIGH because it changes privileged daemon restart behavior and upgrades a major AMQP client.

Verified dev-session current from the bound records directory: 2026-11-28-node21-network-investigation. Both DEV_SESSION identity variables are absent; the trusted workspace/thread binding matches. Live roster revision 37 verifies reviewer0, thread 01a2230a-e71e-79c1-946c-7ee181f77c7c, purpose review, ready, read_only, saved gpt-6.1-sol/xhigh. Settings retained. Direct review, no subagents, source/record writes, tests, builds or VM launches.

Read/reused the mandatory-review skill, full selected General/Scope/Risk references and unchanged applicable workspace/repository guidance already read in this context. Reused prior unchanged production Architecture/source conclusions while independently inspecting the initialization correction, relevant baseline, current complete history and provenance.

Repository: git@github.com:vpsfreecz/vpsadmin.git.
Worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-28-node21-network-investigation/vpsadmin.
Branch: 2026-11-28-node21-network-investigation.

Current complete reviewed range:
e1ec33c7090c4d1cb94c0955f945c41a62604e87 .. cd5f2c65c3b548f5f920495ef2c3dc5805c27558.

Exactly two logical commits:
1. b52fb3798cecf0ad999111f667346ab9487c407a — nodectld: upgrade Bunny to 3.6.0
2. cd5f2c65c3b548f5f920495ef2c3dc5805c27558 — nodectld: recover AMQP stalls only when SQL works

Final inspection confirms unchanged HEAD and clean project/index. Local origin/master is e1ec33c7. Remote feature remains 2eb7974d0d463a906a965ff80986ff7031d29cc1 according to owner publication receipts; no reviewer network mutation/read or push was performed.

Review provenance remains explicit: final-review.md covers 07b9..b503, final-review-fixture-delta.md covers 07b9..e7f4, later narrow compatibility/loss/bootstrap corrections retain their lead dispositions and owner verification. This review covers the final grouped initialization plus relevant refreshed baseline and reconciles the complete current range. Prior reports are preserved rather than relabeled as reviews of new commits.

## General lane: grouped initialization

The only old2eb-to-pre-rebase010 correction is ten changed lines (+9/-1) in tests/suite/admin/nodectld-minimal-watchdog.nix:286–294. It uses existing vpsadminctl.execute and accepts ordinary status zero or status one with the precise first output line “Action failed: already unlocked”. Wrong status, unrelated error and same-prefix/different-message errors remain fatal. No broad exception rescue, shared helper, API authorization, signing implementation, backend restart or retry behavior changes.

Source inspection confirms the existing helper previously demanded command success, while TransactionSigner#unlock deliberately rejects a key already loaded. The new fixture interpretation matches that existing API state. The observed CI error is therefore addressed at its owning fixture boundary. A successful prior unlock need not be repeated, and accepting its exact rejection does not bypass another setup failure.

All earlier initialization sequencing remains intact: services/backend and SQL readiness precede DNS startup; initial daemon readiness precedes reading the possibly absent profile file; per-role normalization and the accelerated restart retain their original order. Fresh normal startup has no added restart. Actual final stop/start examples restore active services, so the correction does not add speculative stopped-fast support.

Inspected the owner discriminator and its refreshed rendered results: both script orders use shared API state, fresh absent profile files reach existing readiness without a gratuitous restart, final stop/start restoration remains exercised, exact rejection cases fail, and the 6+16 registration union remains 22 distinct cases. These are focused deterministic checks, not grouped VM runtime proof.

## General lane: failure evidence and current verification boundary

The retained CI jobs receipt identifies one actual failed job, 141137215705 in run 46196000137/attempt 1 at old2eb. Bounded sanitized inspection of the extracted fixture runner log confirms all16 watchdog examples completed, then the recovery setup failed before its six examples with the already-unlocked response. The retained test result is unexpected_failure. No raw credential-bearing command lines were copied into this report.

The observed failure is an explicit repeated API-state rejection. Complete CI config/input graph was not retained, so this review does not attribute it to different store/system identities or claim local/CI input equality.

Local old2eb recovery6 and watchdog16 passes remain valid for their exact head/input receipts and separate-fresh-run scope. They did not exercise the later CI shared-API repetition and do not establish runtime success after the present source/baseline change.

## Scope and proportionality lane

The user scope remains Bunny 3.6 plus a SQL-gated AMQP restart reason, no new backoff and unchanged independent transaction watchdog. The complete feature still has two coherent purposes and 26 paths. The current ten-line fixture correction and two upstream baseline changes do not introduce another subsystem.

Using the exact existing already-unlocked response is the smallest conventional fixture fix. A shared helper/API contract change, forced backend restart or generalized state-normalization framework would be unnecessary. The abandoned extra normalization ordering is absent. Progress since the prior review includes exact old-head local runtime passes and a concrete grouped-CI failure discriminator; it does not justify another unchanged local VM run solely for confidence.

## Risk lane: relevant baseline and preserved behavior

The refresh adds exactly two upstream commits between old07b9 and newe1ec:

- 32ad6647b679d4aba23d055392031de94ef4a7c3 changes only tests/configs/vpsadminos/node.nix, setting default zfs_send/zfs_recv startup delays to zero. This watchdog fixture imports its two NixOS machine configurations, not that vpsAdminOS node fixture, so the queue defaults do not alter its scenario behavior.
- e1ec33c7090c4d1cb94c0955f945c41a62604e87 changes only tests/configs/nixos/vpsadmin-services.nix:285, ordering vpsadmin-api-wait-online after the local API service. This is relevant to the services guest and compiled input graph.

Inspected the service definitions: the API is Type=notify and has no reverse dependency on wait-online in the affected configuration; the existing readiness unit retains its active HTTP wait and deadline after the local API start. The Ruby wait_for_vpsadmin_api helper is byte-unchanged and still validates a real API description response. The added ordering does not replace that application-level readiness assertion or the fixture's RabbitMQ/supervisor/mail/SQL prerequisites. No ordering cycle or weakened readiness condition was found in this supported topology.

Production watchdog/API/wire/reply/error/retry/ack/replay behavior is unchanged by the grouped-init correction and rebase. The existing transaction policy remains ungated and unchanged; only the new AMQP reason is SQL-gated. No new backoff was added.

The later optional Bunny::ChannelAlreadyClosed correction remains narrow: optional best-effort publication drops that exact closed-channel exception, while required publication and unrelated errors retain their behavior. Its focused real-channel and gate-release coverage stays in I1. This review found no reason to reopen the unchanged production architecture.

## Independent equivalence and complete-history conclusions

Independently recomputed both complete feature diffs:
old07b9..010dfb18 and newe1ec..cd5f2c65 are byte-identical, SHA256
a828600bab57f47927c0963d9a94d9735e3715769fdd42b7380fd26266fcb0ce.

Actual range-diff reports two equality entries. Independently computed stable patch IDs:
- old I1 d104dc6b2e5e6c6608c51c108c057ee5b67891ad and new I1 b52fb3798cecf0ad999111f667346ab9487c407a: 1393d9acf662a56f0d726d1d213c5a10a811f951.
- old I2 010dfb18c2fd549e3ae626536a798c9f82dd088f and new I2 cd5f2c65c3b548f5f920495ef2c3dc5805c27558: 222bc668899f09a13ae60c56beca818414af61c5.

Independently compared every recursive path/mode/blob entry: old010 and finalcd5 trees differ only in the two upstream configuration blobs. Substituting precisely those entries produces the complete final tree inventory, matching recorded tree 23aa0cd597227ecaf797a02bec19a1f3aa6f0f6b. This establishes feature patch equivalence without assuming compiled-input equivalence.

The full current series directly introduces the final dependency and watchdog behavior. Corrections are folded into their owning logical commits. No obsolete unmerged approach, intermediate test-config route, normalization experiment, redundant fixup or transitional behavior remains. Old published/failed/reviewed heads are retained as historical receipts, not claimed to be ancestors, deployed or merged revisions of the refreshed head.

There is one consolidated Bunny3.6/OpenSSL4.0.2 dependency-selection stream in I1 across packages/{libnodectld,nodectld,nodectl} and the matching gem constraint. Existing amq-protocol/logger selections remain. No repeated dependency update stream, new input pin, unrelated generator churn or release/consumer boundary requires retaining an intermediate update.

**No migrations.** Neither the complete feature range nor the two upstream commits add schema, persisted-state, generated-client or transitional migrations. Empty migration lineage remains sound.

## Documentation preservation and review reuse

No maintained-documentation blob changed in the initialization correction or refresh. The prior placement/preservation conclusions remain applicable: root README links to docs index and existing docs/operations/nodectld.md; transaction failure/recovery links, SQL-gate limits, idle observability, external-effect uncertainty and effective-service rollback warnings remain intact. No supported upgrade instruction or consequential prerequisite was removed or moved.

Grouped-run failure, superseded attempts, exact source/input identity and current unrun boundary belong in the session packet/evidence and remain there. Final sections distinguish prior exact-head passes from prepared current inputs. No additional project runbook or public API explanation is needed for a fixture-only composition fix.

## Verification evidence and remaining limits

Reused scoped passing owner evidence: normal trusted rebase/amend hooks; Nix syntax/format/whitespace; refreshed rendered setup in both orders with exact-error rejection; complete Ruby compilation; 22 distinct registrations. Inspected final hooks and rendered-check logs; all required listed checks passed. Selector metadata is unchanged, so existing native CI eligibility evidence remains reusable. No product spec or local VM confidence rerun was performed by this reviewer.

Independently matched fixture hash 8b86ce3bf6ba62556deff6930d5fdf650dff2765b11550c8a59895131104c15f to the native source archive /nix/store/dyzhl4pbmh0zy6dsjv7q3xx975q5wx5i-source. Flake lock remains 217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858. Refreshed rendered config has exactly recovery/watchdog, unchanged CI tags, testScriptJobs=1 and matching recorded script hashes.

Prepared current config:
 /nix/store/bsbgvwggs5ijn1yjrv4nyl9xjqck1rfy-os-test-admin-nodectld-minimal-watchdog.json
Derivation:
 /nix/store/65w7c88lh5bi3j821171lg55rwdsbl0i-os-test-admin-nodectld-minimal-watchdog.json.drv
Full 6988-path input graph /tmp/node21-i2-refresh-derivation-inputs.txt has verified SHA256
11b40a4f6cbb10315851fcdc2a9b92ea562b15fc9c08c2cc27db0423181f782f.

The current DNS/services systems differ from earlier runtime receipts. Source equivalence does not establish equivalent compiled systems, and the relevant local API ordering requires current grouped validation. No current-head grouped runtime or CI pass is claimed. The old CI failure remains a failed receipt until resolved by appropriate new evidence.

Prior accepted residual limits remain: no proof of the original multi-broker interleaving; recovery-pass idle settling cannot prove every inactive entity exists; a successful SQL table read does not prove every write/lock operation; process restart cannot guarantee exactly-once external effects.

**Next action:** lead persists this report as final-review-refresh.md and follows the separately authorized publication/freshness procedure. Exact published-current-head grouped CI must verify both scripts sharing guests/API on the refreshed inputs. Do not substitute old local passes or repeat unchanged local tests for confidence.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/

Returned through report_to_lead for lead persistence because reviewer0 remains read-only. No file or lifecycle mutation.
