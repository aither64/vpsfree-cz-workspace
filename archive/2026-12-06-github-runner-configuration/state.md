---
lifecycle: archived
---

# gh-runner5 configuration and startup repair

Phase: runner operational; deployment verified and reservation released.

Corrected org head `bb4927effc203991822e6672238f004ccddae578` is merged and
deployed. Runner5 uses stateVersion26.05 and is active, connected to GitHub and
listening for jobs with zero restarts. No job was dispatched. Earlier monitoring
queries returned no runner series on mon1/mon2; scraping remains unestablished.

## Phases

- [x] Initial runner, DNS and monitoring inventory implementation
- [x] Quick checks, independent final review and approved integrations
- [x] User deployment and live diagnosis of first-start failure
- [x] Startup/stateVersion correction, quick checks, independent review and merge
- [x] Authorized agent build/copy/activation of corrected gh-runner5
- [x] Focused connected/listening verification and machine reservation release
- [ ] Operator monitoring deployment/scrape follow-up; no series in earlier queries

## Scope and approvals

Initial request: generic gh-runner5, VPS31016, IPv4 172.16.4.41, DNS; user then
clarified monitoring in vpsFree configuration and supplied node1.stg placement.
User initially retained deployment, then explicitly authorized:

- "merge it when done, just quick verification": both configuration repos/master.
- "no idea why you set system.stateVersion = \"24.11\"; ... should have been 26.05".
- "merge that fix right away": org/master startup repair and stateVersion.
- "well anyway you can then deploy gh-runner5 with that fix and see that it works":
  build/copy/activation/verification of org.vpsadminos/int.gh-runner5 only.

No monitor/alerter activation, workflow dispatch or lifecycle/cleanup authorized.

## Packages and evidence

| Deliverable | Owner | Acceptance/result |
| --- | --- | --- |
| Runner/DNS/monitoring and repair brief | architect0 | Accepted; [design](design.md) |
| Initial source and corrective source | implementer0 | Accepted; [review packet](review-packet.md) |
| Initial live diagnosis | implementer0 | Accepted; [live evidence](live-verification.md) |
| Corrected build/copy and rollback preparation | implementer0 | Accepted; [rollout](rollout.md) |
| Claim, activation and integration | lead | Verified effects and exact remote heads; all claims released |
| Post-switch verification and token permissions | implementer0 | Accepted; connected/listening, correct paths, root-only token |

## Source and verification

Feature branch in both repos: `2026-12-06-github-runner-configuration`.
Worktrees beneath `worktrees/2026-12-06-github-runner-configuration/`:
`vpsadminos-org-configuration` and `vpsfree-cz-configuration`.

Initial org range99f19510bd01eb2e139f330c48b7ec81bba51294..6b94c05a5dfd9aa26f464d9a2a3b93c457906cbc;
site ranged77c8c6d665a5a822e352e4f382e428f33f88614..bd2ddc98cc6062386b37f3b5dcc2e3684b72540e.
Corrective org range6b94c05..bb4927effc203991822e6672238f004ccddae578.
All are sole logical commits per range, no migrations, obsolete unmerged history
or repeated input/update streams. Retained reviewer0, saved gpt-6.1-sol/xhigh,
reviewed all four lanes on initial and corrective ranges, no findings; explicit
whole-history/no-migration/consolidation and documentation conclusions accepted.

Initial quick checks: diff/Nixfmt/hooks, rendered named-checkzone, real
runner/alerts1/2 derivation evaluation and mon1/2 infra target51→52 with only
runner5 added; node1.stg inhibition rule correct. Corrective checks: diff/Nixfmt,
bash-n guard, pinned old/new raw service-config assertions (only first guard gets
'+', remaining prestarts/listener unprivileged, both token paths isolated,
runner5state26.05 and other hosts/labels unchanged), hooks passed. Real corrected
host build passed ~71s; no kernel compile or full integration tests.

Final freshly verified SSH remote defaults at machine release:

- org/master `bb4927effc203991822e6672238f004ccddae578`;
- site/master `bd2ddc98cc6062386b37f3b5dcc2e3684b72540e`.

## Deployment and runtime

Initial failure: first ordinary sandboxed cgroup-check ExecStartPre required
absent cached .current-token via InaccessiblePaths, before stock privileged
helper could create it. Service failed226/NAMESPACE and never registered. The
shared trusted read-only guard now uses the stock '+' exception; token isolation
and listener sandbox remain intact. Wrong copied stateVersion24.11 corrected26.05.

Exact build/deploy generation2026-12-06--12-10-57, sourcebb4927e.
New system and profile BOTH:
`/nix/store/zq8vca4l98idjsvfzrnpnvpik5yhxzs2-nixos-system-gh-runner5-26.05.20261204.64ac961`.
Old system/profile rollback:
`/nix/store/7lq8sk8cvimisiy8dv90ss6w56sixqqw-nixos-system-gh-runner5-26.05.20261204.64ac961`
(profile system-2-link). Complete locked and actual effective source graphs,
store derivation, copy and rollback commands are in [rollout](rollout.md).
Confctl descriptive inputs_info discrepancy is recorded; actual source paths and
locked graph establish effective lineage without claiming the stale labels.

Lead dryactivate0 and switch0; confctl health1/1 SystemState=running. Successful
non-TTY dryactivation output suppression explained from confctl source, no
second dryactivation. Post-switch11:18:42Z: exact new system/profile, service
active/running Resultsuccess PID4274 github-runner identity, NRestarts0, all four
prestarts0. Journal11:17:55/58 Connected to GitHub;11:17:59 Listening for Jobs.
KVM read/write, disk319GiB free/RAM64GiB and DNS172.16.4.41 already verified.

Token metadata after switch differed from intended contract (originalroot0644,
parentgithub-runner:root0700). Under held reservation, guarded exact-path
nonrecursive correction restored parentroot:root0700 and original regular
fileroot:root0600 at11:20:22Z. Runner remains same activePID4274/NRestarts0.
No token values read/rewrite, cached-token mutation or extra restart.

All commands settled, no uncertain effects. Fresh remote proof establishes exact
complete deployed feature lineage integrated before release. Claim55 held for
activation/verification, then inspected/released/verified released11:21:09Z.
All repository merge claims51/53/54 released; initial52 released without mutation
when it became held during org merge. No held resources remain.

## Next and limitations

Runner is ready for normal CI jobs; no test job dispatched. Existing GitHub API
identity received403, so journal registration/listening is the live proof.
Earlier mon1/mon2 up/ALERTS queries succeeded but returned empty vectors; do not
claim healthy scraping. Operator follow-up: mon1/2 and alerts1/2 deployment/checks.
Source monitoring metadata/DNS already merged. No agent monitoring deployment.

No permanent project docs needed for additive inventory. Repair rationale is an
adjacent durable source comment; exact one-host deployment/evidence belongs in
linked records. No docs moved or recovery path removed. Early SSH new-key setup,
ambient-shell checkout hook recovery, Git-flake staging visibility, bounded VPS
API401 superseded by user node, and watcher cwd identity refusal before launch
are recorded in linked evidence; no uncertain duplicate runs remain.

Session stays open. Feature refs/worktrees retained; no archive/delete/stop/cleanup
requested or performed.
