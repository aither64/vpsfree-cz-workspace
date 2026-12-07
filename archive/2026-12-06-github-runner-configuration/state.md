---
lifecycle: archived
---

# GitHub runner configuration

Phase: runner6 deployed and operational; verification complete and claim released.

Added AMD-specific `gh-runner6.int.vpsadminos.org`, VPS `31023`, IPv4
`172.16.4.42/32`, hosted on user-confirmed `node23.prg.vpsfree.cz` (node ID 124).
Runner4's `amd-livepatch` label and disabled default labels are retained;
fresh-install stateVersion is `26.05`. Internal DNS and unmanaged monitoring,
including the node mapping for alert inhibition, are merged in site config.

Runner6 phase checklist:

- [x] Bounded design and exact node mapping
- [x] Six-file source, DNS, monitoring and quick checks
- [x] Committed/published branches and independent final review
- [x] Both remote master branches verified at exact reviewed heads
- [x] Integration claims released and verified; operator handoff prepared
- [x] User reports DNS deployed
- [x] Exact runner6 build/copy and rollback preflight
- [x] Claimed dry activation/switch, runtime verification and release
- [ ] Monitoring/alerter rollout remains operator-owned

The earlier "merge it when done, just quick verification" direction continues
for this additional runner in the same repository/target set. User subsequently directed "dns deployed. you can deploy the runner yourself",
authorizing runner6 build/copy/activation and focused runtime verification.
No monitor/alerter deployment or workflow dispatch is included.

| Runner6 package | Owner | Acceptance/result |
| --- | --- | --- |
| Minimal design and node23.prg mapping | architect0 | Accepted; [design addendum](design.md#runner6-addendum--2026-12-07) |
| Both repository additions/checks/commits/evidence | implementer0 | Accepted; [review packet](review-packet.md#runner6-final-review-addendum--2026-12-07) |
| Independent final review | reviewer0 | Retained gpt-6.1-sol/xhigh, read-only; all four lanes, no findings |
| Integration and remote proof | lead | Both fast-forward merges pushed over SSH; claims released |
| Runner6 build/copy, rollback preflight and focused live checks | implementer0 | Accepted; [rollout](rollout.md) |
| Runner6 activation and release | lead | Exact generation deployed, health passed, integrated lineage verified, claim58 released |

Exact reviewed and integrated ranges (one logical commit per repository):

- Org: `a433fd48d27dfad8302c4e1e599c7b7e6891eef7` →
  `1394157498b94f49a32958fa70c996ca87ef5143`.
- Site: `bd2ddc98cc6062386b37f3b5dcc2e3684b72540e` →
  `f43022f6dd5045c2843fce53e618d2203c0cc926`.

Six files, 85 insertions/1 deletion, no shared behavior or input changes.
All quick checks passed: whitespace, Nixfmt, normal hooks, rendered DNS
(serial 2026120701), single targeted evaluation (~15s) of runner options and real
monitor/alerter consumers. Monitor infra targets 52→53 on both, only runner6
added; node23 inhibition correct. This source-review stage used no system build;
the subsequently authorized deployment build and runtime proof are recorded below.
Lead inspected complete ranges/diffs against the request and supplied results.

Review classified high for production host/deployment configuration, bounded
by additive inventory and unchanged shared behavior. Retained reviewer0's live
identity/settings were verified; it personally completed all four lanes without
rerunning checks. No findings, obsolete unmerged history, migrations, transitional
paths or repeated update streams. Documentation placement/preservation accepted;
one-host instructions/evidence remain here, existing product docs unchanged.

Fresh exact head, clean detached target and remote baseline checks passed for
each integration. Ordinary fast-forward merges/hooks succeeded, normal SSH pushes
completed, and fresh ls-remote proved each master equal to the exact head above.
Org claim `ed7c8e8d-8030-43d2-8e15-03f2f4133a56` released 10:16:34Z;
site claim `ed7c8e8d-8030-43d2-8e15-03f2f4133a57` released 10:17:34Z on
2026-12-07. Authoritative status confirms both released and no active claims.
No command effects remain uncertain. Feature refs and worktrees are retained.

## Runner6 deployment and live verification

User reports DNS deployed and explicitly authorized runner deployment. Preflight
proved exact IP/VPS31023 rootfs, AMD EPYC7H12/AuthenticAMD, KVM and existing
root-only token metadata. Old current-system/profile rollback is
`/nix/store/xw6fjs7cibxwjalr34g2aglvav4p6z9x-nixos-system-nixos-26.05.20261202.02c2b5b`
(profile system-1-link), preserved.

Single build succeeded in ~78 seconds at source1394157 and unchanged locked
inputs; exact generation `2026-12-07--11-47-17`. All 150 closure paths copied
once. Initial watcher transport was delayed; reconciliation found the original
single build before any fallback launch. No duplicate build occurred. Copy used
explicit direct monitoring; all owner sessions ended. Complete locked/effective
inputs and detailed chronology remain in [rollout](rollout.md).

Lead held claim `ed7c8e8d-8030-43d2-8e15-03f2f4133a58`, verified the exact
registered selector/source binding and fresh old system/profile. One PTY
dry-activate exited0, showing expected bootstrap network/service changes. One
separate switch exited0, auto-rollback confirmation and profile update passed,
and confctl health reported SystemState=running, 1/1 checks passed. Actual switch
log: `.confctl/logs/2026-12-07--11-53-21-confctl-deploy.log` in org feature cwd.
Confctl's descriptive generation input labels retain the already documented
stale nested revisions; actual locked/effective source paths establish correct
nixpkgs64ac961 and vpsadminos281e8cf0 inputs.

At 2026-12-07T10:54:26Z, both current-system and profile matched:
`/nix/store/3ih0v2kdfhzxx241mls8jl0hw0svb3a5-nixos-system-gh-runner6-26.05.20261204.64ac961`.
Runner active/running, Result=success, PID1304 as github-runner:github-runner,
NRestarts0; all four prestarts exited0. Journal confirms Connected to GitHub at
10:53:35/39Z and Listening for Jobs at10:53:39Z, no new namespace failures.
Installed configuration confirms amd-livepatch, no-default-labels, correct FQDN
and vpsAdminOS runners group. Runner-user KVM read/write passed. Token parent
remains root:root0700, original/cache root:root0600; no permission repair needed.
No credential values, GitHub API calls, job dispatch, metrics or other-host work.

Fresh lineage proof: org/master equals1394157498b94f49a32958fa70c996ca87ef5143;
site/master advanced to4596d6edf82b07ebbb6f84fbbdbbb79d25b1718a and fresh fetch
plus merge-base proves f43022f6dd5045c2843fce53e618d2203c0cc926 is its ancestor.
Complete deployed lineage is integrated; all command effects settled. Claim58
was inspected held, released and independently verified released10:54:59Z.
No machine ownership remains. Source refs/worktrees and session are retained.

Runner6 is ready for ordinary AMD livepatch jobs; no test job was dispatched.
Monitoring/alerter rollout and live scrape confirmation remain operator-owned,
outside this completed runner-only deployment. No further agent mutation is
pending. No archive/delete/stop/cleanup operation was requested or performed.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-06-github-runner-configuration/

## Completed runner5 delivery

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

## Archive preparation — 2026-12-07

Normal development paused for the user-requested portal archival. The saved
preflight diagnostic was `archive preparation ready authority changed`:
portal.yml had Codex client_version0.172.0 while exact-session ready runtime
authority and installed codex-cli both reported0.174.0. Thread/socket/workspace
identity matched. Corrected only the manifest version to0.174.0 under the shared
tracking lock. No lifecycle journal/receipt, runtime authority, shared service,
Git history or team membership changed. No archive/delete/stop command ran.
The portal independently rechecks readiness and retries; lead remains available.
