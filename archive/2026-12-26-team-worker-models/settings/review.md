# Full team Settings and Send after update

Read root AGENTS.md, routed instructions including projects, verification
and lifecycle, applicable repo AGENTS, installed mandatory-change-review
and all four lane references. Perform the complete review yourself.
No edits, external actions or delegated work. Read fixture evidence only.
Do not inspect private diagnostics or other sessions.

Initiative 2026-12-26-team-worker-models. Plan, design and state one
directory up. Worktrees under worktrees/2026-12-26-team-worker-models.
No current session binding, no eligible roster. Installed default
development reviewer gpt-6.2-sol xhigh. High risk due to process
replacement and retained private state across mixed versions. Trusted
development host operator. Remote clients remain untrusted.

Review the complete three ranges below and their <repo>.diff files.
The user reported Settings unavailable and disabled Send in both upgraded
teams. Aitherdev deployment and merge into master after checks authorized.
Accept provider, model and reasoning choices, exact Save recovery and
durable message admission after a released update. Verify pre-update
choices without reassigning issuers. Preserve live state, worker generation,
receipts, Stop, identity, authorization and dispatch checks. No rebinding
existing submissions, implicit changes, live Save or test message.

One dev-workspace fix with tests and operator reference because both
features need the same upgraded lead and saved selection. No superseded
commits. One mechanical pin apiece for the workspace flake and Aitherdev
channel, no intermediate updates, no migrations or public API changes.
Prior feature branch heads already merged and deployed. No worker,
host policy, schema, browser or native package changes. Roll back the
viewer alone to the preceding generation. Remote input remains untrusted.

Go primaryselection owns the retained choice, used by web durable intake
and dispatch. The existing sessionlaunch controller verifies transfers
against the full binding. One lazy local chain read per projection with
old issuers, independent of receipt count. No new polling, journal read,
native call or cross-request cache. Review exact issuer, scope and
interval limits, cut and operation, missing evidence and ordinary paths.
Operator upgrade reference docs/snajpagent-runtime-host.md linked from
the dev-workspace documentation describes the new checks. Existing
Settings and Send UI unchanged. Individual execution in ../state.md.

Quick tests in the dev-workspace Nix shell with isolated provider config.
go -C portal test -mod=readonly ./internal/snajpruntime/primaryselection
./internal/web ./internal/inputdelivery -count=1 -run
'Test.*(ManagedPrimary|ManagedFixedFull|ManagedVisitSelections|Snajpagent.*(Durable|Provider|Selection|Delivery|Update|DirectAfterStop))'
See quick.log. Updated Full HTTP case failed 503 before fix. Read-only
projection against both upgraded teams matched their current native
settings with the corrected chain. git diff --check and downstream pin
checks before review. Integration and deployment after review.

Rerun the same four lanes on these final ranges. Initial review found one
Important issue in 34c136922. The database visitor must perform no I/O.
If the local visit encounters an older issuer, it now discards the partial
result, closes the visitor, reads the verified chain once outside the gate,
then projects all rows in a fresh view. No additional queries for leads
with only current settings. The test marks the actual managed store gate
and fails if the chain reader runs inside it. All primaryselection tests
passed on the fix, see quick2.log. Prior web and inputdelivery focused
coverage applies to unchanged callers. Discarded the first unconsumed
candidate and both of its downstream pins. No change to the deployed base.
dev-workspace b2d3fc7a0310153920dc09beb2fd222ba167a41c..ca8f130ea4ca49fffe0713e123b22c18941a4241
ca8f130ea snajpagent: preserve Settings and Send across worker updates
workspace 440714cd962571985f2fdcf20633011bbe9eac8f..6ce93416a8cd8d1e51a26ee56149a3b3819efe22
6ce93416a workspace: keep Snajpagent settings and delivery after restart
vpsfree-cz-configuration 94f195c95fcae404bae65117d46ad497677af3be..817bb68418b494d574df654d3ddd205ac13f845d
817bb684 inputs: set devWorkspace to ca8f130e
