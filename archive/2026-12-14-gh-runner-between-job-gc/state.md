---
lifecycle: archived
---

# Runner GC rollout

All six runners verified on 87a433b and the equivalent change merged
into remote master at 05f5b9b1da61be5e59a5812e7dc311f5e56a6b54.
The original job 151927906170 succeeded on gh-runner1. All reservations
released and temporary deployment roots removed. No remaining action.
See [rollout](rollout.md) for per-host evidence and recovery details.
A single job can still exhaust disk. The gh-runner4 tracing link uses
an equivalent read-only runtime mount until the next container boot
or switch. See the [operator note](../../notes/vpsadminos-org-configuration/2026-12-14-nixos-container-tracing-projection.md).

- [x] Diagnose disk exhaustion, agree on 60%, prepare design and tracking.
- [x] Implement, quick checks, commit and publish.
- [x] Independent final review.
- [x] System builds and explicit root verification.
- [x] Graceful deployment and verification across all six hosts.
- [x] Merge, verify and release.

The user lifted the no-tracking limit with “ok, implement it. and you can
track this session of course.” Deployment must preserve jobs. Their next
message “oh and merge the changes when it's all deployed and verifed.”
authorizes merging vpsadminos-org-configuration into master after the rollout.

Worktree worktrees/2026-12-14-gh-runner-between-job-gc/vpsadminos-org-configuration
on branch 2026-12-14-gh-runner-between-job-gc. Initial base origin/master
90712909d84aa386fc6411225c67202be9320922. No project AGENTS.md.
This external conversation created a threadless tracking session. There
is no managed team or roster, so the lead owns the design and implementation.
Use the installed standalone reviewer and utility policies.
See [plan](plan.md), [design](design.md) and configs/gh-runner/README.md.

On Dec 14 the timer skipped 26 successive collections on gh-runner1.
The filesystem was 85.5% used when the test began and subsequently filled.
We already restored the lost listener with an approved restart before this
initiative. No test evidence cleanup is authorized.

## Committed work and review packet

Single published configuration commit b71d117eaf1bd8ef54bf9e06e89a58d68b6a65bb
on the base above. Inspect git diff 9071290..b71d117 and the complete log.
The Nix change, shell script and removal of the obsolete hooks implement one
switch of scheduling mechanism. The two adapted tests and operator README
cover that same behavior. No obsolete intermediate commits, migrations,
dependency updates or repeated streams. Pinned nixpkgs ff8c1669 unchanged.
No API or data contract outside these hosts. All six targets use this shared
module. Preserve both general and livepatch reservations and labels.
See plan and design for scope, exclusions and deployment assumptions.

Quick checks passed on this tree in nix develop with the pinned inputs:
nixfmt --check, bash -n, configs/gh-runner/{test,test-job-cleanup}.bash
including disposable user systemd handoff. ShellCheck 0.11.0 and git diff
--check passed. Overcommit Nixfmt and commit-msg passed with a nonblocking
subject length warning. High risk due to privileged host startup and rolling
activation. General, architecture, scope and risk review via standalone
gpt-6.2-sol xhigh per installed delegated reviewer, no retained team.
Runner operation and rollback for administrators live in
configs/gh-runner/README.md via PORTING.md, supported by scripts and tests.
Individual deployment evidence stays in this session.

[Rollout and rollback](rollout.md). Catalog 150d39be29740ba9, package
qbhrqsghip060dmx58z7xqry17nwkpdz-dev-workspace-0.2.0, native utility
dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43 (gpt-6-luna low,
full access). No monitor_operation tool in this external conversation.

Review /root/review (01a27671-b26d-7483-8e51-681cdecaf6ff, gpt-6.2-sol xhigh)
completed all four lanes on 9071290..b71d117. No blocking findings, obsolete
commits, repeated streams or migrations. Important drain race fixed in the
operator guide and rollout procedure. Only that README and subject changed
in the amended final commit 87a433b97cf4c78f4ebbcbf128b2f336558f9522.
Verified scope with git diff --exit-code excluding the README, inspected
its complete diff, checked whitespace and passed all commit hooks. All
executable checks apply unchanged. No new design or lane rerun needed.
A disposable file-backed systemd unit demonstrated that a runtime condition
with Restart=no and cleared RestartForceExitStatus lets the running process
finish and excludes new starts. A first experiment using only a condition
on a transient unit did not prevent its automatic restart. Fixtures removed.

## Final rebase and history comparison

Remote master moved from 90712909d84aa386fc6411225c67202be9320922
to e8a9f4cf8c8d345575f0590338f401ab58ce166d. Its sole intervening
change updated vpsadminos to 4150aa5a9d529d190cbd6780fd080666b4f35110
and the nested container-stable lock. The nixpkgs_3 source and shared
runner configuration stayed unchanged. The OS diff contains no changes
to the container module. git range-diff shows one equal commit after the
clean rebase from deployed 87a433b97cf4c78f4ebbcbf128b2f336558f9522
to 05f5b9b1da61be5e59a5812e7dc311f5e56a6b54. Identical stable patch
ID 66a709d2b86930861057afda4145c1f6b8d994be. Exact file comparison
excluding flake.lock passed and the lock is byte-identical to current
master. The user's integration approval therefore still applies.
On the final head nixfmt, bash syntax, ShellCheck, both GC decision and
systemd job handoff tests, and git diff --check passed.
The single commit has the same scope as the rollout, no obsolete
approaches, migrations or repeated update streams. The final review follows below.

All six final Nix evaluations resolved to the deployed service derivations
and exact GC and guard scripts. Compared each output with the service
link in the audited system. The input update changes the full NixOS
derivations, including the vpsadminos NIX_PATH input. Only runner
behavior is equivalent. Full systems remained on the original rollout.
The same independent reviewer /root/review at gpt-6.2-sol xhigh verified
the final e8a9f4c..05f5b9b range, all four lanes. No Blocking or Important
findings, prior drain concern resolved. Advisory on preserving the
container tracing link covered in the dedicated operational note
notes/vpsadminos-org-configuration/2026-12-14-nixos-container-tracing-projection.md
because it applies to container activation, independent of runner GC.
The lead compared the final full single commit and diff against the
review packet, with no obsolete commits, migrations or repeated streams.
Published final feature head and captured the updated comparison.
Temporary master target worktree is the sibling
merge-vpsadminos-org-configuration. No repo push CI is configured.
