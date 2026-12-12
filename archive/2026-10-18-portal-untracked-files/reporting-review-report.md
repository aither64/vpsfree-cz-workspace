# Final independent review: reporting live-switch regression

## Findings

**Advisory — clarify the first upgrade from a strict policy-1 host.**
`docs/team-reporting-upgrade.md:13` (commit
`cf1b328a4e45733d54a93423c48a17ce54b67e8c`) says that installing reporting
policy 1 makes package-only command-path changes compatible, then unconditionally
says busy conversations defer cutover. The already deployed predecessor has
policy 1 but still uses strict argv comparison; its stable activation path
therefore requires idle for this first update. The candidate procedure below is
currently described only for predecessors that cannot decode MCP argv.

Qualify the busy-session sentence with "when a restart is required" and explain
that a predecessor with strict policy-1 comparison also needs the existing exact
candidate preparation/original-job recovery route for a live first upgrade.
This is a documentation clarification; the existing guarded candidate path
supports the operation. Do not add a new bypass or weaken its checks.

No Blocking or Important findings. The committed implementation passes this
final review; the lead may resolve or record the documentation advisory and
continue with packaged verification.

## Scope and identity

Reviewer: the same independent `/root/final_review`, assigned
`gpt-6-astra` / `xhigh`. Applied general, architecture/repetition,
scope/proportionality and risk/compatibility lanes. Risk remains high because
the change controls live host package transitions with active conversations.
No delegated review, application edits, commits or deployment were performed.

Reviewed the complete new dev-workspace branch range:

```text
base c1c620f91a04a70d599d208953b412a466981999
head cf1b328a4e45733d54a93423c48a17ce54b67e8c
cf1b328a4e45733d54a93423c48a17ce54b67e8c host: preserve Codex across reporting package updates
```

The worktree is clean at that head; its sole parent and locally fetched
`origin/master` are the stated base. The original file-access feature is
already merged/deployed history and must remain intact. While this review was
running, `bc100e32318f0667a127aed13900e9aa59834a67` was replaced by the final
head. I inspected the replacement delta: only an explanatory Go comment and
one negative foreign-command-path assertion changed.

## Implementation and compatibility assessment

The host owns the compatibility decision and reuses its existing exact
reporting-argv validator. For unequal argv, both launch and candidate packages
must advertise reporting policy 1; both complete invocations must match their
own package's command and the same workspace, state root, selected-profile path,
required-server setting, enabled tool and approval mode. No arbitrary argument
normalizer or duplicate parsing policy was added. Native executable, launch
policy, child capacity, live-switch contracts and ordinary transition/ownership
checks remain in force.

The launch marker continues to describe the actual running daemon and original
MCP helper. Inventory alone moves to the selected generation. Exact marker
matching after a real restart remains strict. Initial reporting installation,
missing/malformed launch evidence, changed native executable/capacity or
incompatible policy still follows the idle-restart path.

The retained MCP process keeps the selected profile symlink in its dev-session
command and resolves it for each report (`portal/cmd/workspace-portal/team_mcp.go`).
The pre-existing `TestRetainedTeamMCPDispatchesThroughCustomProfileAfterSwitch`
covers dispatch to a second generation with a retained helper and the same
retry ID. Native caller/session identity validation is unchanged. Provider
restart safety also uses the retained launch package and exact invocation,
so preserving the old marker remains consistent with that consumer.

The narrow implementation is proportionate to the demonstrated regression.
The Ruby host, Go producer comment, tests and owning documentation describe one
behavior and belong in the same commit. README already links the portal and
reporting-upgrade guides. Workspace and configuration currently still select
the merged runtime `c1c620f91a04a70d599d208953b412a466981999`; they require later
normal pin updates to deploy this follow-up.

## Supported first-upgrade and recovery boundary

The selected predecessor's strict host does not gain the new comparison merely
because the candidate advertises reporting policy 1. I inspected
`coordination_candidate_command`, `prepare_profile`, `activate_candidate` and
the activation-completion checks. The existing candidate entry can supply the
new host reader while the selected predecessor retains ledger/generation
authority. It requires the exact clean registered workspace source and built
candidate, unchanged profile token, actual managed owner, held reservation and
ordinary prepared profile snapshot.

If the old worker refuses before selecting the profile, candidate reconciliation
must target that original owned activation job and retained artifact, with
exited-worker proof and the original claim/locks. It enters ordinary activation
using the candidate reader; it does not grant permission, create a replacement
job or directly select the profile. After selection, recovery remains forward
through the selected generation. This code inspection establishes a supported
route, not an executed deployment or live-acceptance result for this fix.

## Verification and remaining limits

Independent focused host verification in the repository's retained Nix
development environment passed:

- On `bc100e3`, the broader reporting/busy-switch/live/candidate-upgrade filter:
  **11 tests, 124 assertions, zero failures/errors**, 2.873 seconds.
- On final `cf1b328a`, the two reporting-package tests, including the additional
  foreign-command rejection: **2 tests, 19 assertions, zero failures/errors**.
- Final complete branch diff: `git diff --check` passed.

The positive test traverses host switch logic with realistic per-package MCP
argv and busy lead/member fixtures, asserting no quiescence, restart or terminal
restoration, unchanged launch marker and refreshed inventory. Negative coverage
checks command/authority/tool/approval/required/policy changes. Existing host
tests cover initial reporting, legacy/malformed markers, capacity/native changes
and forward recovery. These are host fixtures; they do not constitute a real
native daemon/profile transition.

Full packaged checks, refreshed consumer composition/builds and live acceptance
of the follow-up remain pending. Live acceptance should retain active native
lead/member identities across the owned package transition and prove actual
member reporting through the selected profile. Earlier file-link acceptance
does not establish this new live-switch behavior.

## Complete history and migration conclusion

The final range is one focused commit with no obsolete approach or redundant
follow-up. There are **no repeated dependency/pin streams** or generated
dependency updates in this range. Preserve the previously merged base.

**No migrations.** No serialized schema, journal, marker shape, public RPC or
native version changed. Old readers can still read the state; an old host may
again require idle because of strict argv comparison. Existing forward-only
package recovery rules remain in force. Retaining a policy-1 MCP process assumes
the policy-1 protocol/authority contract remains supported; an incompatible
reporting implementation must change that contract and take the restart path.
