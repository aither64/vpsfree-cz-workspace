**Important W1 — Explicit activation still omits the warm-thread execution update.**
No Blocking findings and no other new findings in this follow-up. Fix W1 or
record an explicit acceptance decision before proceeding to longer verification.
This report does not establish deployment or integration readiness.

The affected client is `cc21185324f5844bdf3c690b9a61659f8421928b`.
`codex/client.go:4188–4194`, in `ActivateThreadWithSettings`, issues
`thread/resume`, validates the returned identity, and returns success without
calling `updateExecutionPolicy`. The new helper is called by
`ResumeThreadWithSettings` at `:3350` and `resumeThreadWithPolicy` at `:4240`,
but not by this other policy-bearing resume implementation. `ActivateThread`
also delegates to the omitted path at `:4164`.

For an already loaded thread retaining `readOnly`/`workspaceWrite`, calling
`ActivateThreadWithSettings` with `danger-full-access`/`never` therefore still
uses the resume-only behavior that failed native acceptance. It reports success
without applying the requested execution policy. The method does not require or
prove that the native thread is cold.

This has actual consumers in runtime
`344d10d131605c03de135ede77c6ef9ce075ef50`:

- `portal/internal/workspacecodex/recovery.go:57–74` chooses the activation path
  from the durable recovery record, prepares/enqueues a message, and calls
  `ActivateThreadWithSettings`. A recovery record without an active entry does
  not prove the native thread is unloaded.
- `portal/internal/web/recovery.go:368–421` similarly applies member policy
  through activation. Its recovery queue-start wrapper at `:579–591` bypasses
  the corrected `StartQueueWithPolicy` path.
- A concrete supported way to get a loaded thread with a held recovery record
  is provider capture: `portal/cmd/workspace-portal/codex_provider.go:161–190`
  loads retained threads while preserving their native policy. If capture or
  quiescing fails, `libexec/workspace-codex-providers.rb:580–593` deliberately
  retains the original daemon and releases the provider operation as failed;
  it does not add those threads to the session recovery activation record.
  A pre-first-full-access member can consequently reach activation while warm
  with its old policy.

Cover explicit activation with the same owned execution-policy operation,
preserving exact thread validation, environment, and active-turn semantics.
Account for saved queues/goals that can execute during activation: the supported
warm recovery path must establish policy before newly released work executes,
not merely label the recovery record active afterward. Add focused coverage for
warm activation with full access and for update failure, plus native acceptance
of a recovery-held but loaded member. The existing activation test
(`codex/recovery_test.go:344`) supplies only developer instructions and cannot
catch this omission. This finding follows from the source paths and the supplied
native warm-resume failure; I did not reproduce this additional recovery scenario
against a native daemon.

Lanes: general correctness, architecture/coverage of the shared protocol
operation, and risk/compatibility. References above are relative to the named
repository worktrees under
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-unrestricted-team-access/`.

**Reviewer identity and scope**

Fresh independent standalone reviewer, native thread
`01a14f53-4f85-7d63-a01f-9e8e20868567`, tool-context address `/root`.
Actual native turn context records `model: gpt-6-astra`, `effort: xhigh`,
`approval_policy: never`, and sandbox `danger-full-access`. These match the
installed default development team's `reviewer` review-purpose role in
`/nix/store/d1yk2cyx8jky0gwsdwwf3yw3fqgjkldz-dev-workspace-0.2.0/share/dev-workspace/agent-teams.json`.
The prior reviewer `/root/final_team_access_review` was unavailable in this tool
context, as recorded in the assignment. No member was added and no delegation
was performed.

I read the mandatory-change-review skill and general, architecture, risk, and
scope references; the applicable workspace procedures and repository AGENTS;
the plan, design, state, review packet/ranges, and both earlier reports. Overall
risk remains high because execution permissions, native protocol behavior,
retained state, and live package composition are involved. This follow-up covers
the new warm-thread operation and its consumers, plus complete final history
and pin consolidation. Previously reviewed unrelated lanes and the prior R1/A1
remediation conclusions are retained. `review-report.md` and
`review-remediation-report.md` were not modified.

Compared client `4a2b49ecff8bca628272e5d107cb09a67698247f` with the new head,
then inspected actual complete final series/diffs, relevant implementations,
tests, schemas, and documentation in all four repositories:

| Repository | Base | Final reviewed head |
| --- | --- | --- |
| codex-web | `5daae414ed9c1a1919242cf87d5b4af681284d0d` | `cc21185324f5844bdf3c690b9a61659f8421928b` |
| dev-workspace | `c8f9a2bb0ef72a1c0ff0061bd9898df5df7dd5cb` | `344d10d131605c03de135ede77c6ef9ce075ef50` |
| workspace | `508ddab80938082c7d14c82abab49d43b2eb6814` | `593b1c3d22b1e81548af718c421142b705a2c5b9` |
| vpsfree-cz-configuration | `4af2326ef5145ea9c0fdde26cbeb445d74b0dde4` | `da17c292fac3f821741f8974cf035de073e60304` |

All four worktrees were clean and matched these heads. Each supplied base also
equals its merge base with the locally recorded `origin/master` at review time.
Unlike the original review checkpoint, workspace `origin/master` now includes
the two earlier tracking commits; they are outside this remaining feature range.
I did not fetch, push, rebase, or change refs.

**Corrected paths and remaining native proof**

For normal sends, `SendWithOptions` reconciles accepted, submitting, and queued
attempts before its policy-bearing resume. The new settings request therefore
does not replay an uncertain message or replace its original options. A fresh
send reaches the settings update before recording/submitting its turn. An RPC
error stops that send; a lost settings response may leave the absolute policy
applied, but no message has been submitted by this path, so repeating the same
policy is safe. Existing prepared attempts and their digest checks remain
authoritative. Cross-generation policy mismatches still refuse under the
previously documented manual-reconciliation contract.

Explicit queue start waits for the update before `thread/queue/start`, and
explicit `ResumeThreadWithSettings` waits for it before returning success.
Start/fork and true cold resumes still carry policy in their lifecycle request.
The helper sends only `sandboxPolicy: {type: dangerFullAccess}` and an explicitly
provided approval policy. Legacy empty/sandbox-only policies add no settings
request. There is no browser-controlled policy input or change to remote
capability/origin checks.

The generated native `ThreadSettingsUpdateParams` schema describes both sandbox
and approval overrides as applying to **subsequent turns**. Active sends still
use `turn/steer`, without a turn-level permission replacement. This is the right
contract for preserving active turns while configuring later work, but mocked
ordering tests and schema acceptance cannot prove actual execution permissions.
Native checks must still demonstrate old policy on an already active turn and
full access on the next turn, including Nix daemon access, warm/cold activation,
queued starts, and resumed members. W1 identifies an uncovered activation path.

The provider-only capture/compensation path continues to preserve its native
snapshot directly; the new helper does not silently apply package policy during
that operation. The runtime remains the owner of effective member policy, and
the generic client owns native permission application. The pinned vpsFree
extension `767dfd587e346168e1443e65ccdb67ce748f3fe3` still forwards `teamConfig`
to the runtime's `mkPackage` interface.

**Complete-series, consolidation, and migration conclusions**

Each final range contains exactly one commit, with the subject recorded below:

- Client: `codex: allow explicit unrestricted thread execution`.
- Runtime: `teams: apply package-wide unrestricted execution policy`.
- Workspace: `teams: enable unrestricted execution for every member`.
- Configuration: `inputs: set devWorkspace to 344d10d1`.

The warm fix is folded into the owning client feature commit. Runtime differs
from previously reviewed `df2390c61d0bbe18a75edd047d73aa87a4d42a6c` only in its
client input, Go dependency metadata, and vendor hash. Workspace differs from
`63dc890588edc88a4d19eade52e4b6c12457e7df` only in its runtime/client selection;
configuration differs from `d79066573f164a2c8d157a9ff09d8a265dfdd0ad` only in
the matching generated lock update.

**No obsolete intermediate commits or redundant pin-update streams remain.**
Runtime's Go module and Nix input both select client `cc21185324f5`. Workspace's
direct nested runtime input and configuration's `dev-workspace/devWorkspace`
channel both select runtime `344d10d13160`, with identical runtime/client content
hashes. Extension selection, sibling inputs, and deployment ownership remain
unchanged. `go.sum` retains checksums for the preceding candidate, but those
entries do not select it or constitute another dependency-update commit. The
client/runtime/site feature grouping remains justified by the shared policy API
and schema-6 dependency; the configuration pin remains a separate generated
commit. No deployed intermediate boundary is claimed or needed to justify the
history. The assignment records that previous source candidates were not deployed.

**No migrations.** The full changed-file inventory and final changes contain no
database or persisted-session migration. Catalog schema 6 is an immutable
package contract; the new reader retains schema-4/5 semantics and digests.
Roster, creation, submission-receipt, and lifecycle formats are unchanged.
There is no intermediate migration lineage requiring merge, release,
deployment, or external-consumer preservation. Older packages cannot read schema
6; the documented forward-only profile transition remains required. Native
thread policy changes do not introduce a new on-disk format or Codex version.

**Verification and handoff limits**

I ran `git diff --check` for all four complete ranges successfully. In the
exported codex-web Nix environment, I ran this bounded focused check:

```sh
TMPDIR=/tmp go test -mod=readonly ./codex \
  -run '^(TestThreadLifecycleInstructionsCoverStartResumeAndFork|TestSendWithOptionsUsesStartAndSteerProtocolFields|TestSendRefusesBeforeSubmissionWhenExecutionUpdateFails|TestOriginalSendOptionsSurviveSettingChangesAndReconnect|TestQueueUsesFIFOAppServerContracts|TestActivationValidatesExactThreadWithoutReplacingEnvironment|TestSendZeroOptionsPreservesStartRequest)$' \
  -count=1 -timeout=30s
```

It passed (`ok`, 0.201s). Other focused Go, schema-corpus, workspace instruction,
and deployment-contract results are supplied coordinator evidence, not checks
rerun by this reviewer. No long tests, native execution probes, builds,
deployment, integration, or source edits were performed. Only this report was
written; the lead retains state/manifest ownership.

The unrelated packaged runtime startup failure remains a verification issue.
During this review, `baseline-recovery-boot.result.json` appeared with exit
status 0 and elapsed time 452.54s for baseline `c8f9a2bb0ef7`. Thus the baseline
run is no longer pending, but it did not reproduce the candidate's
`/proc/PID/exe` EACCES failure. The supplied zero-thread inventory and
byte-identical Ruby/VM files support separating that failure from this permission
path; they do not establish its root cause or make the failed candidate check
green. The lead must reconcile that evidence separately.

Current phase: independent follow-up review complete, with W1 requiring
remediation or explicit acceptance. Next: address W1, refresh exact dependent
pins if needed, rerun native and applicable packaged verification, then perform
the authorized coordinated system/profile deployment and deployed acceptance.
All four master integrations remain conditional on successful deployed
verification. Neither this report nor the earlier review reports satisfy that
gate.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-18-unrestricted-team-access/
