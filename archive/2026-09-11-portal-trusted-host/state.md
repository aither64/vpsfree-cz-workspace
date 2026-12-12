---
lifecycle: archived
---

# 2026-09-11-portal-trusted-host

The initial redesign and the approved limits/copy/timestamp follow-up are
implemented, reviewed, tested and deployed to aitherdev.
All five repositories are merged and pushed to master at the reviewed heads.
The session remains open with its retained feature worktrees for follow-up;
no archive, delete or stop was requested.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-09-11-portal-trusted-host/

## Repositories

Branch in every repository: `2026-09-11-portal-trusted-host`.
Worktrees: `worktrees/2026-09-11-portal-trusted-host/<project>`.
All five are registered in portal.yml. Each final head is now the exact remote
master and retained feature-branch head.

| Project | Base | Final head |
| --- | --- | --- |
| codex-web | 7a05da0cd79b19f3c9a0a8fa23b7043a1f984d4e | 269962eb65007581ba69c205634f9e6c14cc39d3 |
| dev-workspace | 823a699258f443ec20d6c23d36474e0432f1feab | bcbaf825d71285cbbd05b56e78bc386f2df480bd |
| vpsfree-dev-workspace | e97d396a60e7a114e7e1c621df2557dc78450576 | 0a9c974994746e2a6d9d74e83cde8abbf0e65f0a |
| workspace | f879837134e8bd873fab6efdb4249ad5b7c3383e | b5e74dd42ccd520ce9381a874b94f431720387c0 |
| vpsfree-cz-configuration | 94b6cca76e212a81d24c853ba1cd1edb144b534d | 165b05a7a1e8f32fc4ac087ba660014c0864c843 |

Tracked implementation files are clean. Configuration retains generated Nix-shell
`.bin/` and `.bundle/` setup directories. Shared root stays on master with many
unrelated changes; only this initiative's coordination files and new lessons
were edited. Initial substantive tracking was committed as f879837. Subsequent
tracking/evidence remains in the shared working tree under normal checkpoint
cadence. Default branches were subsequently integrated by fast-forward under the
explicit merge request below; no default history was rewritten.

## Outcome and boundaries

- Portal has persistent left navigation, compact narrow-screen rail, an
  independently scrolling Codex transcript and bottom composer. Queue and
  pending requests sit above the composer. Filters have a separate header.
- Own send/steer/queue-start actions follow new output; passive output preserves
  reading position. Prominent successful acceptance notices were removed while
  durable submission reconciliation remains intact.
- Both renderers show muted local timestamps, date separators and full-time
  tooltips. Approximate turn fallbacks are marked; unavailable old timing remains
  explicitly unavailable. No new persistent timestamp storage was introduced.
- Repositories/artifacts refresh every 15 seconds while visible and on relevant
  interactions. Partial repository discovery warnings do not block artifacts.
  Index membership refreshes without losing drafts; archive starts collapsed.
- Trusted-host instructions changed only in generic dev-workspace and local
  vpsfree-dev-workspace guidance. Workspace-wide instructions, shared skills,
  codex-web instructions and configuration instructions were not changed.
  Remote clients, developed projects, guests, credentials and data safety keep
  their existing boundaries.
- Host reconciliation and VM coverage were simplified without changing persistent
  paths, ownership, passwords, CA, weekly renewal, legacy PKI or rollback layouts.

## Mandatory review

High risk due host state, TLS/authentication, rollback and reusable transcript
interfaces. All four fresh lanes used gpt-5.6-sol at xhigh; no nested reviewers.
Original packet heads are in review-packet.md. Scope found no findings. General,
architecture and risk findings were reconciled as follows:

- General Important: removed prohibited validation command text from commit
  messages and corrected a premature “reviewed” claim. Rewrote only unmerged
  feature history, then refreshed all provider/consumer pins.
- Architecture Important: one Go session-card template now serves initial lists
  and browser-cloned cards, removing duplicated DOM construction.
- Architecture Important: partial repository discovery now renders available
  results and a warning while artifacts refresh independently. A broken unrelated
  repository regression passes.
- Risk Important: new workflow dispatch requires the file on the default branch.
  Organization guidance now documents local feature-branch VM verification and
  conditional manual dispatch. Local KVM checks fulfilled the deployment gate.
- Risk Advisory: added installed-schema fixtures for item/started and
  item/completed. The final provider protocol check passed.
- Architecture Advisory accepted: shared worktree-discovery coalescing is deferred;
  current single-operator 15-second polling does not justify extra invalidation
  state in this UI change.
- General Advisory accepted: no new committed DOM test framework. Retained real
  Firefox scripts/fixtures exercise membership additions and draft/disclosure
  preservation; Go tests cover details discovery and existing browser API behavior.

Risk inspected final provider b01063d, generic 5fac440 and organization policy
4d1ac41, finding no remaining issues. Scope separately inspected the narrow
architecture fixes. No fix introduced a new public contract or design requiring
review reruns. Later CI-only changes configure the selected upstream dependency's
existing verified binary cache; production and VM sources remain identical.

## Verification and deployment

- Full provider flake suite and installed Codex 0.154.0 schemas pass.
- Full portal Go suite, browser contract and focused follow-state checks pass.
- Real Firefox checks passed at desktop, laptop and exact 390px width: timestamps,
  scroll behavior, visible composer with long queues/approvals, live artifacts,
  index additions and draft/disclosure preservation. The complete interaction
  suite passed again after the template remedy. Synthetic evidence is curated
  in portal.yml; no real conversations were captured.
- Generic full flake suite passed in 162 s; all seven KVM scenarios passed in
  118.52 s. See generic-integration-results.md.
- Organization full flake suite passed in 166 s. Final migration build passed
  in 205 s, including 53.15 s KVM execution. No kernel source builds occurred.
- Fresh final CI passed: codex-web 42 s, generic 2:05, organization 2:22. See
  ci-results.md. Previous 61–72 minute Codex source builds were eliminated by
  configuring the documented upstream cache; exact output/signature verified.
- Final workspace/package-host deployment contract passes. Final package and
  aitherdev system builds passed. Confctl dry activation and both health checks
  passed. Deployed profile 20 and NixOS system 140.
- Live profile rollback to 19 and system rollback to 139 passed authentication,
  health and state-preservation checks. Restored 20/140 and reran live checks.
  Renewal service and all application services are healthy; credentials and
  legacy PKI remain unchanged. See deployment-results.md for exact paths.

## Operational notes and cleanup

No preexisting session belonged to this API process. Created the initiative with
`dev-session start portal-trusted-host --no-attach --no-codex --json`, avoiding a
second implementing Codex worker. Explicit slug commands are used; this portal
session intentionally has no separate managed Codex thread. A normal start without
a goal and a spoofed DEV_SESSION_SLUG correctly refused before useful mutation.

Configuration checkout initially lacked ambient Bundler gems; its documented
Nix shell and Overcommit installation fixed the hook setup. Confctl-generated
messages retain their exact formatting despite the expected width warning.
Use verified root SSH endpoint 172.16.106.40; the DNS alias lacks a known-host
entry and sudo requires a password. Host-key checking was kept enabled.

Focused Go checks require GOWORK=off GOFLAGS=-mod=mod in this package dev shell.
The browser fixture variable is an output filename, not a boolean; stale URL and
missing archived-fixture finalization metadata were corrected, then complete
browser reruns passed. Temporary fixture Go files and browser servers were
removed. Extra direct Node invocation lacked required fixture URLs; the proper
Go-driven browser contract had already passed.

Organization bare fetches update FETCH_HEAD rather than its remote-tracking ref.
After a stale lease refusal, verified the exact remote head and used an explicit
expected force-with-lease. No unknown remote work was overwritten.

Superseded organization CI runs were canceled. Generic cancellation returned 403
because the current token lacks that permission; existing old runs may finish
independently. Current-head CI passed and was left intact. Running-job logs only
became available after completion/cancellation; no failed run was accepted via
an unexplained rerun.

Retain all feature worktrees, branches, prior deployed generations and this open
session. Shared unrelated changes are preserved. No additional user action is
needed to use the deployed portal; default-branch integration awaits user review.


## Follow-up baseline

Starting from the initial deployment heads in deployment-results.md, profile
20 and system 140.
User accepted the detailed follow-up in plan.md. Main allowance only; absent 5h
hidden; original Markdown and command-plus-output copied. Reuse this initiative
as explicitly specified in the approved plan. No new instruction edits.

## Follow-up implementation progress

- Provider worker owns typed account reader, shared clipboard helper and
  standalone footers. Frontend worker owns portal sidebar and message footers.
  Coordinator owns account selection/cache endpoint and deployment.
- Main-window selection, endpoint caching/failure recovery, missing client and
  concurrent-read cancellation tests pass with the race detector using a
  temporary modfile selecting the local provider worktree.
- Generic, organization and configuration default branches were fetched; all
  remain ancestors of the retained feature branches. Workspace shared master
  is still f879837 and is an ancestor of the workspace feature branch.
- Prepared a separate synthetic browser fixture for weekly/both/empty/failing
  limits and source-copy examples. Live browser checks follow committed review.

## Follow-up review checkpoint

All intended changes are committed and pushed. Review ranges and heads are in
follow-up-review-packet.md. Final pinned portal full Go suite and JS syntax
pass. Workspace/configuration deployment-contract check passes. Provider pin,
limits behavior and transcript controls are separate commits; generated
downstream updates stay separate. No instruction files changed.

High classification for additive App Server/public API and deployment pins.
Required general, architecture, scope and risk lanes use fresh gpt-5.6-sol
reviewers at xhigh. Parallel capacity limits mean lanes may run in two waves.
Long local integration and deployment wait for finding reconciliation.

General follow-up review found no Blocking, Important or Advisory findings.
Its remaining test gaps are the planned real Firefox/native popover, clipboard
and live deployment checks. Exact-head CI has passed for provider, generic and
organization; see follow-up-validation.md. Architecture/risk/scope reviews
continue in capacity-limited waves.

Architecture review found no Blocking/Important issues. Its Advisory concerns
the manual shared-module import version: accepted for this bounded UI update.
The current `?v=2` resolves stale pre-copy exports; future required browser API
adoption must refresh that version while provider assets retain max-age=300.
A provider-derived fingerprint/cache-policy change is deferred. Recorded the
observed issue and workaround in notes/dev-workspace/2026-09-11-shared-browser-module-cache.md.
No implementation remediation or reviewer rerun is required for this accepted
advisory. Both renderers' actual footer/clipboard behavior remains a browser gate.

Scope review completed with no findings. It confirmed the bounded cache,
refresh helper, public account read and shared copy behavior are justified by
the accepted requirements, with no generalized framework or instruction edits.
Risk lane has reported no Blocking/Important issues so far and is finalizing.

Risk review completed with no Blocking/Important findings. Accepted Advisory:
an int64 reset value outside JavaScript Date's representable range could break
limits rendering rather than retain the prior panel. The selected Codex 0.154.0
reports ordinary near-term reset timestamps; supporting arbitrary out-of-range
upstream timestamps is outside this bounded follow-up. Actual live values are
covered by the deployment check. No stored state or broader portal authority
is affected. No remediation introduced a new contract; no reruns required.

All four mandatory lanes are reconciled. General/scope have no findings;
architecture/risk Advisories are accepted above. Proceeding with packaged and
real-browser verification and the authorized aitherdev deployment.

Real Firefox checks passed at desktop, laptop and exact 390px: panel/action/
composer visibility, uniform right footer timestamps, main weekly-only display,
returning 5h, stale recovery, initial unavailable/empty states, index popover and
resizing. Actual native clipboard paste verified Markdown, full collapsed
command output, file patch and error details. Denied writes showed local retry
feedback. Standalone copy/footer also passed. Synthetic screenshots and JSON
are curated in portal.yml; no real conversation data was captured.

The first browser run stopped because its Selenium visible-text selector could
not locate a file path inside a collapsed disclosure; changing the fixture
selector to textContent fixed the test harness. The complete suite then passed.
Temporary fixture server/file were stopped/removed; production code unchanged.

## Follow-up final deployment

- Deployed user profile 21, package
  `/nix/store/hv8p0qwk6qi04d6ac92y0x2p0x98faq7-dev-workspace-0.2.0`.
- Confctl generation `2026-09-11--16-55-24` passed build, dry activation,
  switch and both health checks. System 141 is
  `/nix/store/nlqpccihvw82h26wr2g425nz3s16axlj-nixos-system-aitherdev-26.05.20260910.d58a46e`.
- Final authenticated HTTPS checks pass with retained CA: unauthorized requests
  return 401, health is OK, both sidebar templates and versioned shared copy
  module are served, and main allowance returns only duration10080. No 5h row
  is fabricated. Only selected windows/snapshot metadata are exposed.
- Router, portal, Codex and nginx are active. Session details still discover
  all five repositories and 17 curated artifacts.
- Local package checks and deployment-contract check passed. No kernel builds
  occurred. All exact-head CI and real Firefox checks passed. See
  follow-up-validation.md and follow-up-browser-results.json.
- Previous profile20/system140 remain available; no new stored state or host
  behavior requires repeating the already-passed migration/host rollback VMs.
- All five implementation worktrees are clean apart from preexisting
  configuration `.bin/` and `.bundle/`. Temporary browser fixture/server and
  generated bytecode were removed. All feature branches are pushed and retained.
- Requested follow-up is complete. Keep this session active/open for review:
  no merge, archive, delete or stop was authorized. No instruction files were
  changed by the follow-up.

## Default-branch integration

Explicit user merge authorization covers all five repositories, including
workspace/configuration pins. Fresh upstream fetches confirm all defaults are
master and ancestors of the reviewed heads. No rebase/source change needed;
prior mandatory review still applies. Shared root index is empty; unrelated
coordination changes remain untouched.

Integration target worktrees are under `/tmp/portal-trusted-host-merge.Cn18z7`.
Provider fast-forwarded and pushed to master at 269962e; target flake checks and
new master CI run34615275659 passed. Generic target checks are running before
its default push. Configuration target checkout completed with its required
Nix/Bundler hook environment. No branch rewrites or source/pin edits are needed.

All five default branches now match their exact reviewed feature heads, verified
with git ls-remote for master and the retained feature ref. Provider/generic/
organization/configuration used fresh detached target worktrees. Workspace
merged from shared master with no staged changes; only flake.nix/flake.lock
changed and the preexisting working-tree change list was preserved.

Target verification passed: provider flake suite; generic package/focused
checks and all-output evaluation; organization full flake suite; workspace
sandbox deployment-contract check and workspace/configuration matching-pin
check from the configuration target and merged shared root. All temporary
merge checkouts and their generated configuration-shell files were removed
with non-force worktree removal. Feature branches/worktrees remain.

New master CI passed for provider 34615275659 and generic 34615577376 (including
the host VM). Organization Check 34615776081 and Host migration 34615775987 are
still running. No source changes, review reruns or redeployment were necessary.

Integration complete: all exact remote master/feature heads match the table.
All new master CI passed, including generic host VM and organization migration
VM. Organization Check 34615776081 took 2m15s; Host migration 34615775987 took
2m19s. No failures or reruns occurred. See merge-results.md for links and scope.
All temporary integration checkouts are removed. The deployed profile 21/system 141
remain at these exact source revisions. Retained feature worktrees and this
open initiative remain available for follow-up; no archival/retirement occurred.
