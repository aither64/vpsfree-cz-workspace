# Final retention/GC adapter unit review

Repository repos/confctl.git; worktree confctl-retention-delivery under the
verified initiative's worktree group. Owning unit base/sole parent
576ed57732139be2fc7ee7b9e585831789c8a916; final clean head
065a8c3b5ef94d456bb0cec5cef478b49821a497, tree74b21249c7a023d354cc4098b2037d5a13dfbcf4.
One retention commit,14 paths/3646 additions. Branch from reviewed5e3b34a has
exactly two coherent commits: shared build dependency576ed577 then retention065a8c3.
Build dependency has a separate active reviewer0 packet, not yet accepted; inspect
its relevant roots/Writer/process APIs as dependencies and conclude this branch's
complete two-commit history without claiming a completed build review.

All four mandatory-change-review lanes; High risk due destructive generation/GC
operations, persisted state/root/profile compatibility and cancellation. Use
retained reviewer settings and read-only access, no nested reviewer. Read full
skill/all4 references and current applicable procedures/repository instructions.
Active delivery-reset-design.md M3 and author handoff retention-delivery-implementer4.md
contain operational contracts and complete focused-check/failure details.

User priority is stable CLI/actions/confirmations/known exits and machine/state
formats with flexible human presentation and idiomatic Go. Retired Bash/header,
source-proof or whole-environment equality prerequisites do not apply. No actual
host GC/profile/SSH/activation/store mutation is selected by this review.

Scope: import RT1 four files3d3a002 and GC six filesc047020, then new
core generation_mutation.go/tests and generation_gc_adapter.go/tests. Public
methods RemoveGenerations/RotateGenerations/CollectGarbage(inv,in,out,err)error
compose existing selection/reader/SSH/Writer/GC owners; no shared registry/CLI,
status/generation listing, root/login/process implementation changes. Existing
warning callback in imported tests adapted to current error return. Imported GC
numeric test no longer asserts permanent public unavailability; parser numeric
assertions retained. Check those deltas and real error/partial-effect behavior.

Preserve local-before-remote deletion, recording changed hosts only after both;
rotation remote rows before local rows and full-plan confirmation; existing current
links/rejected records/root namespace; actual carrier mapping/literal large ID argv.
Post-GC caller policies deliberately differ: removal may reach empty GC targets,
rotation's machine/global policy and nonempty guard, standalone runnable/noncarried
selection without an added managed filter. Preserve worker/numeric-admission,
ordinary host-failure aggregation versus exceptional cancel/join. GC copies current
Engine Root/task Context/Log/logOwner and uses shared checked processStreams with
nil env/input. Plain serialized output is accepted; no replacement UI/runner.

Actual consumers: generation record/GC-root format and Writer.Remove, current CLI
declarations, remote profile and carrier-env helpers (accepted helper4a01fc2), current
logged runner and selectors. Public Main dispatch/log metadata/availability remain
imp3 follow-up. There is no new availability, schema/protocol/pin or coordinated
fleet rollout claimed. Software rollback does not restore deleted state/closures.
No migrations, migration external-use lineage, repeated input/lock/generated streams
or obsolete unmerged iterations are intentionally in this two-commit series;
verify these history claims independently. No broader whole-main readiness claim.
No extra public prose was useful before routing; existing contracts and new owning
API/invariant comments remain, public availability prose follows integration.

Quick declared Go1.26.5 results (author native receipts in handoff): core focused
GenerationMutation/GC .166s; final core Generation+Build2.123s; full generation.673s;
build.111s; owning vet/gofmt/whitespace0. Temporary roots/records/fake tools and
actual fake-child cancellation/check-log tests cover refusal, partial destruction,
rotation policy, dedup, empty target differences, exact remote argv and worker join.
Earlier void Warn compile/flag-order/barrier/assertion fixture failures retained
and corrected normally; initial combined generation/build failed despite build's
pass, later checks separate. No long/race/platform/installed acceptance yet.
Root normal sign+commit294e85/native0, all hooks pass without warnings. Exact raw
argv/CWD/status/separate streams /tmp/confctl-retention-delivery-lead/{normal-sign,
normal-commit}.{json,stdout,stderr}; final.head. Author staged readiness is historical
and superseded by this final commit, not rewritten into commit evidence.

Report ordered concrete findings with source/line and distinct lane/history/
migration/stream conclusions, residual public/installed acceptance boundaries.
Lead owns dispositions; final UNIT review only, no deployment/default integration.
