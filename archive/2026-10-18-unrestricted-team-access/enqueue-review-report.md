**No findings: no Blocking, Important, or Advisory issue identified in this follow-up.**
The committed enqueue correction and its consumers pass the general,
architecture, scope/proportionality, and risk/compatibility review. Proceed to
the required final native and packaged acceptance. This conclusion does not
establish deployed acceptance or waive the conditional integration gate.

Same independent standalone reviewer: native thread
`01a14f53-4f85-7d63-a01f-9e8e20868567`, tool-context address `/root`.
The actual native turn metadata records `gpt-6-astra` / `xhigh`, approval policy
`never`, and sandbox `danger-full-access`, matching the retained review settings
and the installed default development team's review-purpose role. The original
standalone replacement was necessary because `/root/final_team_access_review`
was no longer callable. This follow-up retained that replacement reviewer;
there was no delegation, reviewer replacement, or roster change.

Overall risk remains **high**: the change governs native execution permissions,
cross-project APIs, retained submission recovery, and live package selection.
I applied the mandatory-change-review skill and all four lane references,
workspace procedures, repository instructions, and the session plan, design,
state, review packet, ranges, and saved patches. Previous reports remain intact.
Unchanged, previously reviewed behavior was not reopened as a separate review.

**The execution boundary is now covered before enqueue.** At client
`56ec377d81e86951865068e1905b7726cff33ddd`,
`codex/client.go:4353` introduces `QueueWithPolicy`. It validates the trusted
policy, takes the existing per-thread queue lock, and reconciles an existing
queue attempt before preparing permissions. For new work, it awaits the shared
loaded-thread settings update before recording the durable queue attempt and
sending `thread/queue/add` (`codex/client.go:4360`, `:4376`, `:4386`). This
addresses the demonstrated failure: a loaded recovery-held member can start a
turn directly from queue/add, without waiting for subsequent activation.

The shared preparation at `codex/client.go:4256` and `:4270` uses passive native
metadata, whose reader verifies the returned thread identity. Loaded threads
receive absolute `sandboxPolicy: {type: dangerFullAccess}` and the explicitly
requested approval policy. A metadata or update failure returns before this
operation records or submits new queued work. Native `notLoaded` skips the
update and stays unloaded. `Queue` still delegates with an empty policy
(`codex/client.go:4347`); empty and legacy sandbox-only callers retain their
previous native request sequence.

The earlier resume correction remains intact at `codex/client.go:4241`.
Ordinary sends and queue starts, explicit resume, and explicit activation share
the same execution preparation. Loaded threads are updated before resume can
release saved queues or goals. Cold activation carries the full policy in the
resume request, then performs the absolute settings update. The lifecycle
request supplies permissions for work released during the cold load; the later
update is not relied upon to change a turn retroactively. Native settings apply
to subsequent turns, so this code neither replaces an active turn's captured
permissions nor introduces permission overrides into steering.

**The actual consumers reach the shared client boundary.** At runtime
`705301228f726bcc9c5e0b516abc03f6f6c995cf`,
`portal/internal/workspacecodex/recovery.go:60` reconciles earlier sends before
preparation. It retains the prepared send options, calls `QueueWithPolicy` at
`:69`, and only then explicitly activates at `:73`. A genuinely cold assignment
therefore remains durable before loading can execute saved work. A loaded but
recovery-held recipient receives permissions before queue/add can start it.
The runtime recovery record is not used as a substitute for native loaded
status.

The browser member override at `portal/internal/web/member_conversation.go:120`
rejects another thread, resolves the ready member of the bound session, obtains
the installed member policy through the existing turn-options resolver, and
calls the same policy-aware queue operation. The original-send-options check
still refuses conflicting retry policy. Its optional-interface assertion fails
closed when `QueueWithPolicy` is unavailable; it does not fall back to ordinary
Queue. Production `workspacecodex.Client` embeds the corrected client and
supplies this capability and original-options recovery.

I traced the wrappers in `portal/internal/web/server.go:3469` and the recovery
and paged conversation wrappers. They preserve the member Queue override.
Session/runtime/team locks, ready-member identity, lifecycle checks, browser
origin/capability checks, and trusted target resolution remain in place.
`codex-web/conversation/handler.go:620` accepts message data rather than an
execution policy or a caller-selected native target. Root browser Queue remains
unchanged. Full host access is the explicitly requested trusted-operator policy;
this change does not make remote input an authority for that policy.

**Error and retry behavior remains conservative.** A settings reply can be lost
after native settings have changed. The operation then returns an error without
submitting new queued work; retrying the same absolute settings is safe. There
is no settings rollback promise. In the runtime assignment path, an already
prepared send record can remain after this failure, preserving its original
options; no queue attempt is created by the failed preparation.

After queue/add is attempted, the existing durable queue identity and
queue/history reconciliation remain authoritative. An accepted or already
started queue retry returns the known entry before another policy update or
enqueue. An unknown outcome refuses resubmission. Text/identity conflicts still
fail, and the existing send-attempt guard at `codex/client.go:2500` prevents
turning an accepted, submitting, steered, or conflicting send into another queue
submission. Permission changes do not rewrite these records. Activation or
recovery bookkeeping can fail after work was accepted or started; that error is
not evidence that nothing ran and does not authorize a new message ID or replay.

From the architecture lane, codex-web correctly owns native permission
preparation. The two runtime consumers supply trusted application policy rather
than duplicating native sequencing. The optional browser extension fits the
existing conversation adapter boundary and has a clear refusal path. From the
scope/proportionality lane, this is a bounded response to an observed native
failure: one shared helper, one additive client API, and two actual consumers.
It introduces no alternate queue engine, speculative compatibility framework,
or new policy persistence. Saved roster models, efforts, instructions, and retry
options are not rewritten by this correction.

The client README at `README.md:32` and runtime portal guide at
`docs/workspace-portal.md:912` explain trusted policy ownership, immediate loaded
enqueue execution, cold passivity, and subsequent-turn semantics. The durable
feature explanation is in the owning repositories; transient rollout evidence
remains in the session records.

**The complete final series and pin streams are consolidated.** I compared the
client against previously reviewed `15cc6163013cb2b0678a0ce148ce7ebe7d178bf6`,
runtime against `b101363a5e0685263dc2dddd9b733f2e16d89f45`, workspace against
`0e58d79265e3f1ddeb3f6c11c6fe2da9c76e7f36`, and configuration against
`760424780b401d5bdfe6b481fcb7759158fd1199`. I also inspected the complete
base-to-head series and final diffs, rather than treating those incremental
comparisons as the whole-branch gate.

| Repository | Base | Reviewed final head |
| --- | --- | --- |
| codex-web | `5daae414ed9c1a1919242cf87d5b4af681284d0d` | `56ec377d81e86951865068e1905b7726cff33ddd` |
| dev-workspace | `c8f9a2bb0ef72a1c0ff0061bd9898df5df7dd5cb` | `705301228f726bcc9c5e0b516abc03f6f6c995cf` |
| workspace | `508ddab80938082c7d14c82abab49d43b2eb6814` | `4dbca8cc8c2e0d239c23d3d83bd694e7306533e1` |
| vpsfree-cz-configuration | `4af2326ef5145ea9c0fdde26cbeb445d74b0dde4` | `5066331ef1931f81b5e7f149ce893bd85c414f20` |

All four worktrees are clean at these exact heads. Each base matches the merge
base with locally recorded `origin/master`; each complete range contains
exactly one commit. Saved review patches byte-match the actual complete diffs,
and all four ranges pass `git diff --check`. No fetch or ref mutation was needed
to inspect the exact requested commits.

No obsolete intermediate feature commits or redundant dependency-update commits
remain. The client correction, its tests, and documentation are folded into its
owning feature. Runtime's consumer changes and required client dependency belong
to its execution-policy feature. Workspace's schema-6 policy requires the
matching runtime, and configuration retains its separate generated pin commit.
The prior commit-grouping rationale remains valid.

Runtime's Go module and Nix input select client `56ec377d81e8`. Workspace's direct
nested runtime input and configuration's `dev-workspace/devWorkspace` stream both
select runtime `705301228f72`. Their locked runtime and client content hashes
match. The Go checksum set and vendor hash were refreshed; superseded client
checksums are absent. The vpsFree extension remains
`767dfd587e346168e1443e65ccdb67ce748f3fe3`. The downstream deltas from the preceding
review contain only the corresponding pin refreshes. No intermediate release,
deployment, or supported-consumer boundary is being used to retain redundant
updates. The session records and assignment state that no candidate was deployed.

**No migrations.** None of the four complete final ranges adds a database or
persisted-session migration. This enqueue correction adds neither a native wire
format nor a queue-ledger schema. The earlier schema-6 immutable package catalog
contract remains intentional, with schema-4/5 reader semantics retained.
Roster, creation, submission-ledger, and lifecycle-journal formats remain
unchanged. There is no intermediate migration lineage to preserve. Older
packages cannot read schema 6; the documented forward-only package transition
and matched runtime/configuration selection remain required.

**Focused verification passed; native acceptance is still pending.** In the
exported repository Nix environments I ran the following bounded checks with
`-mod=readonly`, `-count=1`, `-timeout=30s`, and `TMPDIR=/tmp`:

- Client `go test ./codex`: enqueue ordering/cold passivity/update refusal/stable
  retry, already-started and unknown queue retries, duplicate-start/steer
  protection, lifecycle policy, send/steer fields, send update refusal,
  original-options recovery, FIFO queue contracts, warm/cold activation, and
  zero-options compatibility. Result: pass, 0.255s.
- Runtime `go test ./internal/web ./internal/workspacecodex`: ready-member
  browser wiring and wrong-thread refusal, persisted hot-send retry in recovery,
  and retained cold-assignment receipts after execution. Results: pass, 0.140s
  and 0.382s. The provider catalog was explicitly isolated from host `/etc`.

The new queue tests are at `codex/recovery_test.go:434`; the representative browser
wiring assertions are at `portal/internal/web/server_test.go:4646`. The complete
generated protocol corpus and broader catalog/team/provider quick-check passes
are coordinator-supplied evidence, not checks rerun by this reviewer.

The prior resolved-package native probe passed retained roles, new reviewer,
fork, utility, peer delivery/replies/busy/stable retries, and active-old/next-turn
permissions before exposing the enqueue defect. Its recorded trace places
`task_started` at 14:41:05.382 before the settings update at .396, followed by a
read-only turn context and Nix daemon EPERM. That is failure evidence for the
preceding package, not acceptance of these final heads. The prepared native
harness must now prove the recovery-held loaded member through the production
enqueue/activation path, alongside cold durability, actual Nix access, and
active-turn preservation. Unit ordering checks cannot substitute for that run.

The unchanged provider VM `/proc/PID/exe` EACCES failure remains recorded;
baseline passed, but the exact cause is unproven. The unchanged browser-upload
fixture timing failure also remains recorded despite an isolated pass. Required
final native and packaged checks, including the targeted VM check, must succeed
before activation. Neither failed result is accepted as success here.

Only `enqueue-review-report.md` was written. Source, refs, state, portal manifest,
and all earlier reports remain unchanged; the four earlier report SHA-256 values
match those recorded before this review. No long test, native probe, deployment,
integration, or nested reviewer was launched. Review is complete. The lead's next
action is final native/package verification, followed by the authorized
system/profile deployment and successful deployed verification. Only then may
the four master integrations proceed.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-18-unrestricted-team-access/
