**No new findings. W1 is resolved in the committed implementation.**
The affected general, architecture/coverage, and risk/compatibility lanes permit
proceeding to the planned native and packaged verification. This is not deployed
acceptance or permission to bypass the conditional integration gate.

Same independent standalone reviewer: native thread
`01a14f53-4f85-7d63-a01f-9e8e20868567`, tool-context address `/root`.
The current native turn context again records `gpt-6-astra` / `xhigh`,
`approval_policy: never`, and sandbox `danger-full-access`. The installed
default development team's review-purpose `reviewer` role still selects
`gpt-6-astra` / `xhigh`. No reviewer replacement, delegation, or roster change
occurred. The unchanged mandatory review guidance and applicable workspace and
repository instructions read during the preceding review remain applicable.

**Reviewed remediation**

Compared client `cc21185324f5844bdf3c690b9a61659f8421928b` with
`15cc6163013cb2b0678a0ce148ce7ebe7d178bf6`, inspected final source and tests,
and traced the existing runtime activation/recovery consumers. References below
are relative to the respective repository beneath
`worktrees/2026-10-18-unrestricted-team-access/`.

`codex-web/codex/client.go:4241–4268` now owns execution preparation in
`resumeApplyingExecutionPolicy`. All three policy-bearing resume paths use it:
ordinary sends/explicit queue starts through `resumeThreadWithPolicy`, explicit
`ResumeThreadWithSettings`, and explicit `ActivateThreadWithSettings`.
The separate activation implementation that caused W1 no longer bypasses the
execution-policy operation.

For a loaded thread, the helper reads native metadata through the passive
`thread/read` operation, then waits for the absolute `thread/settings/update`
before sending `thread/resume`. This order matters: a warm resume that releases
saved work can no longer precede the requested permission update. The decision
uses native loaded status, not the runtime recovery record. It therefore covers
the W1 case where provider capture has loaded a member but its recovery record
still holds activation. Both the production assignment path in
`dev-workspace/portal/internal/workspacecodex/recovery.go:57–74` and the browser
activation path in `portal/internal/web/recovery.go:368–421` reach the corrected
helper without changes to those consumers.

For native `notLoaded`, the resume request already carries the requested
`sandbox: danger-full-access` and `approvalPolicy: never`. Those lifecycle
overrides are the policy boundary for work released by the cold load; the
following settings update is not relied upon to retroactively change that work.
The helper then sends the same absolute settings update. Explicit lifecycle
callers retain their returned thread/cwd checks, and activation still omits
unrequested cwd/environment replacements. The README now describes the two
orders accurately.

The generated native settings schema specifies sandbox and approval overrides
for subsequent turns. The change does not replace an active turn's captured
policy, interrupt it, or send turn-level permission overrides in `turn/steer`.
Empty policies and legacy sandbox-only policies produce neither the new metadata
lookup nor a settings update. Approval-bearing policies intentionally use the
new path. Provider-only snapshot/compensation operations remain separate and
continue preserving captured native policy.

**Error and retry assessment**

A passive lookup failure stops preparation. A warm settings-update refusal or
transport failure returns before this path sends resume or a new message.
If the native server applied the settings but its reply was lost, repeating
the absolute policy is idempotent; the client does not infer or fabricate a
message receipt. A subsequent resume failure can likewise leave the policy
applied without a new direct submission. This is an intentional nontransactional
settings operation, not a promise of rollback.

Cold activation can release saved work during resume. If its response or the
post-load update fails, that error must not be interpreted as proof that no
saved work ran. Existing recovery paths retain their durable prepared/queued
message identities and reconcile queue/history before any resend. The helper
does not clear those records. Ordinary accepted, submitting, and queued send
retries still reconcile before entering policy preparation; uncertain
submissions are not rewritten or replayed. Cross-generation policy mismatch
handling remains as reviewed previously.

The new warm/cold activation test checks both request orders and preserves the
activation environment. Its warm-update refusal case expects failure before
resume. Existing lifecycle, normal send, active steer, and queue tests now
expect the update before warm resume; the direct-send refusal test checks that
no send attempt was created. This is appropriate focused coverage of the new
sequencing. Actual native queue/goal release and active-turn permission behavior
remain acceptance obligations, not properties established by these mocks.

**Exact final ranges and complete-series conclusion**

Refreshed the inventory from `review-ranges.json` and verified the actual local
heads, clean worktrees, complete commit lists, final changed-file inventories,
and differences from the preceding reviewed heads. The worktrees already
contained the requested exact heads; no fetch, checkout, or ref mutation was
needed. Each base equals the merge base with locally recorded `origin/master`.

| Repository | Base | Reviewed final head |
| --- | --- | --- |
| codex-web | `5daae414ed9c1a1919242cf87d5b4af681284d0d` | `15cc6163013cb2b0678a0ce148ce7ebe7d178bf6` |
| dev-workspace | `c8f9a2bb0ef72a1c0ff0061bd9898df5df7dd5cb` | `b101363a5e0685263dc2dddd9b733f2e16d89f45` |
| workspace | `508ddab80938082c7d14c82abab49d43b2eb6814` | `0e58d79265e3f1ddeb3f6c11c6fe2da9c76e7f36` |
| vpsfree-cz-configuration | `4af2326ef5145ea9c0fdde26cbeb445d74b0dde4` | `760424780b401d5bdfe6b481fcb7759158fd1199` |

Each complete feature range contains exactly one commit. The W1 remediation,
tests, and documentation are folded into the owning client feature. Runtime's
delta from `344d10d131605c03de135ede77c6ef9ce075ef50` contains only its client
input, Go module/checksum metadata, and vendor hash. Workspace's delta from
`593b1c3d22b1e81548af718c421142b705a2c5b9` and configuration's delta from
`da17c292fac3f821741f8974cf035de073e60304` contain only the corresponding
runtime/client pin refreshes. Previously reviewed substantive runtime and site
content is unchanged, so unrelated review lanes were not reopened.

**No obsolete intermediate feature commits or redundant pin-update streams
remain.** Runtime's Go and Nix selections agree on client `15cc6163013c`.
Workspace's direct nested runtime input and configuration's
`dev-workspace/devWorkspace` channel agree on runtime `b101363a5e06`, with
identical locked runtime/client content hashes. The vpsFree extension remains
`767dfd587e346168e1443e65ccdb67ce748f3fe3`; unrelated inputs and deployment
ownership are unchanged. Superseded client checksums were also removed from
`go.sum`. No intermediate deployment or supported consumer boundary is being
used to retain redundant history. The earlier commit-grouping rationale remains
valid, and the configuration update remains a separate generated commit.

**No migrations.** Neither this remediation nor any of the four complete final
ranges adds database or persisted-session migrations. Catalog schema 6 remains
the previously reviewed immutable package contract, with schema-4/5 reader
semantics retained. Roster, creation, submission, and lifecycle formats are
unchanged. There is no intermediate migration lineage to preserve. Older
packages still cannot read schema 6; the documented forward-only package
transition remains required. No prior candidate was deployed, as recorded in
the assignment.

**Verification and remaining gates**

All four complete ranges pass `git diff --check`. In the exported codex-web Nix
environment, the following focused check passed (`ok`, 0.198s):

```sh
TMPDIR=/tmp go test -mod=readonly ./codex \
  -run '^(TestThreadLifecycleInstructionsCoverStartResumeAndFork|TestSendWithOptionsUsesStartAndSteerProtocolFields|TestSendRefusesBeforeSubmissionWhenExecutionUpdateFails|TestOriginalSendOptionsSurviveSettingChangesAndReconnect|TestQueueUsesFIFOAppServerContracts|TestActivationValidatesExactThreadWithoutReplacingEnvironment|TestActivationAppliesFullAccessBeforeWarmResume|TestSendZeroOptionsPreservesStartRequest)$' \
  -count=1 -timeout=30s
```

The complete generated protocol corpus pass is coordinator-supplied evidence.
I inspected the relevant schema and updated corpus but did not rerun the full
corpus. I inspected the prepared native harness's active-old/next-turn and
recovery-held loaded-member cases; preparation is not execution evidence.
Native and applicable packaged acceptance must still run on these final inputs.

The prior zero-thread VM `/proc/PID/exe` EACCES failure remains recorded. Its
baseline passed and its exact cause remains unproven. The required final targeted
VM check must pass before activation; this report does not accept the failed
candidate result as success. System/profile deployment and deployed acceptance
must precede all four authorized master integrations.

Only this report was written. Source, refs, state, portal manifest, and all
earlier reports, including `warm-native-review-report.md`, remain unchanged.
No long tests, native probes, builds, deployment, or nested reviewers were run.
Review phase is complete; the next action belongs to the lead: run final native
and packaged acceptance, then continue through the conditional deployment and
integration gates.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-18-unrestricted-team-access/
