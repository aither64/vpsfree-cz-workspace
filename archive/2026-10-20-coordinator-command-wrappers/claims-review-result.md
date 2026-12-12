# Resource coordination final review

Decision: changes required before long integration tests. One Blocking and three
Important findings follow. Review covered general, architecture/repetition,
scope/proportionality, and risk/compatibility at the exact committed ranges below.
Application source was inspected read-only; no tests, deployment, session mutation,
or nested review was launched.

## Findings

### R1 — Blocking: retained integrations mutate claimed repositories before the new guard

Lanes: general, architecture, risk/compatibility.

At runtime commit `0238450c4b992d67ddfa5f198228fd8f30bbc10e`,
`libexec/workspace-coordination-host.rb:217–233` guards only
`coordination_prepare_owned`. Retained integration runs perform substantial
repository work before that callback:

- `libexec/workspace-integration.rb:229–233` calls `refresh` before `@prepare`.
- `refresh`, at lines 357–388, fetches, retains a checkout, prepares the hook
  environment, creates scratch worktrees and rebases.
- `publish_refresh`, at lines 392–432, prepares hooks and performs checkout,
  ref changes and a feature push. Its `admit` guard provides generation/session
  admission, not repository ownership.
- Completion tracking at lines 696–724 similarly prepares hooks and merges,
  commits and pushes the workspace repository without a resource claim.

Consequently, session A can hold a repository claim while session B's retained
integration resumes a stale baseline and executes these operations. The later
`coordination_prepare` refusal occurs after the shared Git/hook operations.
That recreates the original linked-worktree hook race inside a supported
mixed-version recovery path. A retained integration's session lock is unrelated
to A's lock, and holding a claim does not hold the transition OS lock.

Apply the shared repository exclusion before these retained mutation paths,
including recipe refresh and completion tracking. Preserve their existing
journals and approval/effect recovery. Avoid reacquiring the same resource
inside an already guarded preparation. Add a regression that resumes a retained
integration with a changed baseline while another owner holds the repository,
and proves no fetch/checkout/hook setup/ref publication occurs until release.
The existing direct-preparation test covers only the later callback.

### R2 — Important: legacy collection ignores held repository claims

Lanes: general, architecture, risk/compatibility.

`libexec/workspace-coordination-gc.rb:439–454` checks only legacy claimed jobs
when deciding whether a common Git directory is busy. The new claim store is
not consulted. `remove_worktree`, at lines 563–585, can therefore remove retained
source or integration worktrees from that same Git repository while a session
holds its new repository claim and runs ordinary Git commands.

The collector's exclusive transition lock prevents new admissions during the
sweep, but cannot exclude already-held claims: those deliberately survive outside
the lock. Its ledger revision check also does not observe claims.json changes.
This leaves an internal shared-Git writer outside the new ownership contract.

Include held claim resources in the collector's busy-resource decision under its
existing transition exclusion, for ordinary and interrupted removals. Verify that
an otherwise collectible payload is preserved under a held claim and becomes
eligible after release. This concerns ordinary concurrent operations, not hostile
local filesystem manipulation.

### R3 — Important: accepted queued claims have no reserved notification capacity

Lanes: general, risk/compatibility.

`libexec/workspace-coordination-claims.rb:145–167` admits waiting claims against
the claims-file limit only. `Store#recovery_growth` in
`libexec/workspace-coordination.rb:402–438` reserves future events for legacy
jobs/reservations/integrations, but not waiting or notification-pending claims.
`tick_claims` persists the grant at claims lines 201–203 and only afterward calls
the ordinary ledger admission-capacity check at line 211 when publishing its
notification.

At the ledger admission limit, an existing owner can still acquire a queued claim.
After its blocker releases, that claim becomes held, but notification publication
fails on every retry. The receipt-count limit is a concrete permanent case:
recovery requests may exceed 16,384 retained receipts, after which
`admission_capacity!` always refuses even though recovery space remains. The
claim now excludes other sessions, while the waiting conversation receives no
grant notice. Restart does not remedy the missing capacity.

Account for each accepted queued grant's future outbox envelope before admission
and preserve that allowance through publication/delivery. Publication of an
already accepted grant must use its reserved recovery capacity rather than
require fresh admission. Add boundary coverage with an existing owner and a
ledger at capacity; verify either refusal before accepting the waiter or reliable
publication after the blocker releases. Retain the existing transient-failure
retry behavior.

### R4 — Important: suspension behavior contradicts the accepted contract

Lanes: general, scope/proportionality, risk/compatibility.

`libexec/workspace-host:1066–1068` refuses suspension whenever any resource claim
is held. The accepted design and `docs/coordination.md:91–93` state that suspension
retains ownership and waiting requests, with grants paused.

This matters for the normal idle machine-review hold: an operator cannot suspend
the workspace without first relinquishing the ownership that is supposed to
survive the suspension. The test at `test/coordination_claims_test.rb:155–169`
sets the ledger flag directly after releasing the holder, so it does not exercise
the public suspend command with held ownership.

Implement the accepted suspend/resume behavior while retaining claims, or obtain
and record an explicit decision to narrow the contract and reconcile the guides.
Cover public suspension with a held machine claim and a waiter, preservation of
both records, refusal of new grants while suspended, and continuation after resume.
Do not infer that suspension proves arbitrary session commands have stopped.

## Exact range and whole-branch conclusions

All three worktrees were clean at inspection, and their HEADs matched the packet.
The local origin/master merge bases matched the supplied bases.

| Repository | Reviewed base | Reviewed head | Complete series, oldest first |
| --- | --- | --- | --- |
| dev-workspace | `74ff349efc9238922a63a47af815504c305c9838` | `0238450c4b992d67ddfa5f198228fd8f30bbc10e` | `0238450c` |
| workspace | `9439f4c5569997f465e51be2fb9459e4afd3e304` | `47a11e724c7eeacfea9d80cfcf4275231496d76f` | `a0c87119`, `a8be348b`, `47a11e72` |
| vpsfree-cz-configuration | `b748fb08c3f5aac12b302414cc45936f663d1cbd` | `96a6c859def5d4a9b02c90cbc5b7faa2a2001903` | `2f903442`, `96a6c859` |

The runtime commit has one coherent functional purpose. Its tests, portal
projection, package capability, policy changes and compatibility glue support that
same ownership contract. The instruction and generated-pin commits are separated.
The configuration operations guide and generated channel update are also separated;
the confctl commit message retains its generated form.

Workspace `a0c87119` is a pre-existing shared-master checkpoint containing only
initiative records and a reusable fixture note. It retains historical wrapper
evidence, not executable feature behavior. The workspace feature descends from
that current shared master. Do not rewrite that checkpoint to remove historical
evidence.

No obsolete unmerged implementation or intermediate wrapper schema remains in
the reviewed functional series. The final runtime introduces resource claims
directly; the existing command utility and snapshot executor are predecessor
behavior needed by retained operations, not an abandoned new wrapper executor.
The old coordination guide is preserved verbatim in coordination-legacy.md after
its new scope preface.

**No migrations.** There are no database migrations or conversion steps through
unapplied branch schemas. claims.json and claim-contract.json introduce schema 1
directly, alongside unchanged legacy ledger/snapshot/integration formats. Package
selection refuses a claims-incapable target once claims records exist. The
initiative records and packet consistently report the superseded wrapper and
current feature as unmerged, unreleased and undeployed, with no supported external
consumer requiring the abandoned schema. Local branch containment confirms the
runtime head remains on feature refs. Remote deployment state was not independently
probed during this read-only review.

## Repeated update streams and consumers

The complete series contains one final update for each logical runtime pin stream:

- Workspace direct nested `vpsfree-dev-workspace/dev-workspace` selection:
  `47a11e72`.
- Configuration `dev-workspace` channel, `devWorkspace` role/input: `96a6c859`.

Both select `0238450c4b992d67ddfa5f198228fd8f30bbc10e` with
`sha256-svDvgnb5D+Sjekaq7VqOkA0UnK9XRZbOngwCYY06Uvg=`.
Independent structural lock comparison found only the runtime node changed in
each consumer. The workspace extension remains
`767dfd587e346168e1443e65ccdb67ce748f3fe3`; sibling inputs and follows remain
unchanged. The final series contains no superseded f7ebc3e, cb05d6e or f26aea7 pin
updates. Repeated-stream consolidation is satisfactory; no additional boundary
justifies or requires intermediate pin commits.

The generic runtime appropriately owns the store, CLI, notifications and
exclusion contract. The workspace consumes it through policy/instructions and
the nested runtime pin. Configuration imports the matching host module and keeps
application selection in the user profile. The profile claim guard checks exact
session identity; new remote mutation endpoints were not introduced. Existing
legacy admission, retained integrations and collection are relevant runtime
consumers, which is why R1 and R2 are within this change's compatibility scope.

The chosen design is proportionate: no new command executor, expiry system,
payload preparation framework or signing adapter was added. The compatibility
work is justified by actual retained formats. Required fixes should close these
consumer gaps within that boundary.

## Verification limits and disposition

The packet's quick checks provide useful unit/fixture coverage, but they do not
exercise the conflicting retained-integration paths, collector interaction,
capacity boundary or public suspension behavior above. No quick-suite success
was treated as proof of those untested paths.

After resolving R1 and fixing or explicitly deciding the Important findings,
continue the planned packaged checks, actual CLI/coordinator delivery exercise,
disposable signed-hook fixture, exact-head CI inspection and system/application
builds. First rollout must retain the predecessor's ordinary jobs/reservation,
system-before-application ordering and exact recovery payloads. Current review
does not establish deployment success, authorize default-branch integration,
or declare the feature ready for use.

Reviewer: `/root/claims_final_review`, independently assigned
`gpt-6-astra` / `xhigh` from the installed default review-purpose role; no retained
same-session reviewer was available according to the assignment. Catalog digest:
`ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376`.
The trusted local operator boundary was applied; findings concern ordinary
concurrency, persistence and supported operations.
