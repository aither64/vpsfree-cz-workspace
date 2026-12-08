---
lifecycle: archived
---

# 2026-12-08-runner-livepatch-repurpose

## Status

- Phase: delivered; implementation, checks, review, deployment and integration done.
- gh-runner5 is online/listening with persisted no-default-label policy and sole
  custom class intel-kvm. Reviewed/deployed exact head121793f is integrated into
  approved remote master. Repository and machine claims released and verified.
- User direction: "okay, make the change" authorizes preparing the runner policy
  change.
- Subsequent user approval: "you can deploy the change to the runner. new token
  is prepared there, vps is started, runner is stopped. merge the change when
  done". Scope: deploy gh-runner5, verify restricted registration, then integrate
  `vpsadminos-org-configuration` into remote `master`. Token remains private.
- Container recreation is unnecessary. Proposed runner policy removes default
  labels and uses `intel-kvm`; existing Intel qualification selectors already
  support it. NixOS applies label changes by re-registering the service.
- Verified `dev-session current` and both environment identity markers match this
  session and workspace. Retained team preset: delegated.

## Phase checklist

- [x] Investigation and minimum-change recommendation.
- [x] Implementation.
- [x] Quick checks and independent final review.
- [x] Activation/deployment and live routing verification (local policy/listener).
- [x] Approved remote master integration and machine claim release.
- [x] Remove no-longer-needed local build generation roots and finish receipts.

## Packages

| Deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| Runner routing comparison and minimum repurposing steps in design.md | architect0 | Exact configuration/workflow/registration evidence; recreation decision; offline activation steps and gaps | Accepted; design.md completed and targeted source samples confirmed |
| One-file runner policy, checks, commit and feature publication | implementer0 | Default labels absent; only intel-kvm custom class; name/group preserved; quick checks, clean focused commit and evidence | Accepted; committed/published final head, review-packet.md complete, capacity available |
| Read-only live preflight and rollout preparation | implementer1 | Exact service/host identity, stopped status, rollback paths, Intel/KVM evidence and registration gaps; no secret output or mutations | Accepted; rollout.md complete, live API limitations explicit |
| Clean merge target and hooks preparation | implementer1 | Separate target cwd, current remote base, hooks ready, exact short ff-only integration commands | Accepted; detached target/hooks ready, narrow rollout fixes applied and inspected |
| Independent final review | reviewer0 | General, architecture, scope, risk lanes; complete history/migrations/placement and activation assumptions | Accepted; final report saved, operational findings resolved |

## Next actions

- No remaining implementation/deployment/integration work. Keep session open;
  no session lifecycle action authorized or performed. Remote administrative
  label inventory and functional qualification were not run and are not claimed.

## Documentation

## Repositories

- `vpsadminos-org-configuration`, branch
  `2026-12-08-runner-livepatch-repurpose`, own worktree at
  `worktrees/2026-12-08-runner-livepatch-repurpose/vpsadminos-org-configuration`.
  Registered base: `2ddbd78421772bdf0ae793f64ec609876ba26711`; target `master`.

## Commands run

- `dev-session current`: exact bound slug; environment agrees.
- `dev-session team list 2026-12-08-runner-livepatch-repurpose --as-is`:
  architect0 owns design; implementer0/1 retain workspace-write access.
- Architect assignment accepted under message ID
  `6cc25554-16ce-49df-b588-5a0676ec9871`.
- Initial tracking/design committed as `01b662eb7` before project changes.
- Implementation assigned under message ID
  `6cc25554-16ce-49df-b588-5a0676ec9880`.

## Results

- No project, runner, registration or machine changes made.
- Architect traced AMD runners 4/6 using `noDefaultLabels = true` and
  `amd-livepatch`; Intel qualification uses `intel-kvm` in
  `os/livepatches/qualification.nix:86` and `livepatch.yml:450`.
- Pinned nixpkgs runner service compares label configuration, removes local
  registration on changes, and leaves the old GitHub registration for operator
  cleanup; replacement defaults to false.
- Live organization runner API returned HTTP 403. Current GitHub labels/status
  remain unverified; source configuration establishes the required mechanism.
- Lead acceptance sample: read current origin/master files
  `cluster/org.vpsadminos/int.gh-runner5/config.nix` and
  `cluster/org.vpsadminos/int.gh-runner4/config.nix` from the configuration bare
  clone. Runner5 sets only its name; runner4 explicitly removes default labels
  and sets `amd-livepatch`, confirming the reported configuration difference.
- Live preflight: exact root SSH target resolves to `172.16.4.41`; service is
  inactive/dead with MainPID 0, enabled and unmasked. Current/booted/profile all
  `/nix/store/zq8vca4l98idjsvfzrnpnvpik5yhxzs2-nixos-system-gh-runner5-26.05.20261204.64ac961`.
- Existing nonsecret local runner metadata: ID 12459, exact runner5 name, pool 3
  `vpsAdminOS runners`. Prepared token exists root:root 0600; content not shown.
- Intel Xeon E5-2630 v4, GenuineIntel/VT-x; runner user can read/write `/dev/kvm`.
  Persistent test-state cache (~6.3 GiB) stays preserved.
- Configuration committed as `121793fecde95ab4f4a01d36b88558d158f1cebd`, one
  five-line file change. nixfmt, Overcommit pre-commit and commit-msg hooks passed.
  Effective projection confirms exact name/group, enabled=true,
  noDefaultLabels=true, extraLabels=[intel-kvm], replace=false, stateVersion=26.05.
- Final review assigned to retained `reviewer0` (`gpt-6.1-sol`, xhigh), high risk
  due deployment/registration transition; general/architecture/scope/risk lanes.
- Accepted proposed one-time stock runner environment input
  `ACTIONS_RUNNER_INPUT_REPLACE=true` for same-name/pool re-registration; remove
  its nonsecret runtime drop-in immediately after success. No permanent replace
  setting or new admin-token requirement. See rollout.md source references.
- Provisional Important review finding accepted: remove old-ID deletion advice
  because stock replacement may preserve ID12459. Rollout owner assigned exact
  deletion and wording correction: lookup is exact name across organization,
  replacement into selected pool; preserve name uniqueness assumption and
  post-start name/pool proof. No source patch change or extra review rerun needed
  for those narrow corrections.
- Lead inspected rollout remediation: obsolete DELETE command absent, exact-name
  lookup across all organization pools and unique-FQDN assumption explicit,
  ID12459 may be retained and post-start name/pool proof preserved.
- Reviewer bounded confctl metadata issue: source/build selection uses actual
  input objects/store paths; displayed and persisted inputs_info revision fields
  can be stale. Bind rollout provenance to final drv/output and exact locked
  source/input graph, not reported revision metadata. No tool repair in scope.
- Final independent report received and saved in review.md. No source findings;
  both operational findings resolved by inspected narrow text fixes. Whole
  history clean; no migrations or repeated update streams. Review accepted.
- Build monitor `a7f64c00-7867-4abb-a3dd-21e51d9b6708` registered as native:
  utility `01a25740-93f9-7030-ba5a-18e00dfc221a`, turn
  `01a25740-9a28-7962-b8aa-3db2e88da602`, selected package
  `/nix/store/gx5aii4q0iwhadhgwkb4n9vyxz763d8v-dev-workspace-0.2.0`,
  catalog `4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`,
  `gpt-6-luna`/low, danger-full-access/never verified in acknowledgement.
- First build attempt failed before compilation at confctl `Continue? [y/N]`
  prompt/EOF, exit1 after 18s. Watcher accounted for all effects; no generation.
  Exact log in feature worktree build.log and `.confctl/logs/` (see monitor report).
  CLI noninteractive-command correction assigned to implementer0; no source or
  review change needed.
- Owner confirmed pinned confctl supports build `--yes`; corrected build monitor
  `a7f64c00-7867-4abb-a3dd-21e51d9b6709` running with exact supported flag.
  Fresh native utility `01a25742-f188-7d80-afc5-e201ac5361f0`, turn
  `01a25742-f5dd-7903-955f-6ea744ddcb28`, same validated package/catalog and
  gpt-6-luna/low/full-access/never policy verified in acknowledgement.
- Corrected targeted build passed exit0 in39s, exact expected drv built;
  generation `2026-12-08--21-05-56`. All watcher sessions settled. Implementer0
  owns exact output/registered-root receipt; implementer1 checks generated
  configure arguments from built output (required unrun deployment check).
- Generation receipt accepted: exact output
  `/nix/store/mdb2iwjzsyrsq1p3g216j1ggp1gacah1-nixos-system-gh-runner5-26.05.20261205.3c1b4ae`,
  auto rollback `/nix/store/qd7nrf1yx0j8b4xgkw395bd8djrdbg61-auto-rollback.rb`,
  actual input roots match review packet. All four registered roots verified
  under `/nix/var/nix/gcroots/per-user/aither/confctl-d9418290/` for exact generation.
  Built configuration-info proves clean source revision121793f; full source/input
  graph in review-packet/source-inputs evidence, stale inputs_info not provenance.
- Generated script `/nix/store/k9zq0a4q7r2clh0b7a40glkzhm57aciy-github-runner-runner-configure.sh`
  contains sole labels=intel-kvm, no-default-labels, exact name/group. Stock
  runner2.338.2 confirmed. Source/check evidence accepted; no new tests needed.
- Copy-only monitor `a7f64c00-7867-4abb-a3dd-21e51d9b6710`: fresh native
  utility `01a25746-5294-7aa3-88df-d1b3c1552fb6`, turn
  `01a25746-58b0-70e1-b10b-b6474839ccf8`, same installed policy verified.
- Copy-only passed exit0 in10s, 25 paths transferred. Machine claim
  `989a228e-019c-459b-863a-c27c4e854a0f` held, exact mapping/source121793f verified
  with dev-session coordination. `workspace-host coordination` supports status
  only in selected package; claim commands used installed guide's dev-session route.
- Fresh preflight proved exact stopped target/old current/profile and copied
  output. Remote new toplevel and auto_rollback rooted under
  `/nix/var/nix/gcroots/2026-12-08-runner-livepatch-repurpose-2026-12-08--21-05-56-`
  with suffixes toplevel/auto_rollback; registered roots verified. Standard Nix
  roots query removed stale automatic links as implementation behavior; no
  evidence directories were touched.
- Lead prepared one-time registration input, then standard confctl switch
  generation2026-12-08--21-05-56 returned exit0 and systemd health passed.
  Lead driver session33364 settled; activation.log/activation.exit retain result.
  Observer6711 native utility01a25748-ba88-7df0-a7c9-d924657f660a, turn
  01a25748-c126-7b00-8025-3d23b9522fe2, same verified policy, terminal passed.
- Fresh readiness sample: exact new current output, active/running MainPID1442,
  Connected to GitHub, Runner successfully added, Listening for Jobs. One-time
  runtime drop-in removed and daemon-reload completed. Implementer1 owns final
  bounded persisted-policy/profile/evidence verification and rollout update.
- Final live check accepted: current/profile equal exact mdb2iw... output;
  active/running PID1442, no drop-ins, new registrationID12483 name exact,
  pool3/vpsAdminOS runners, persisted extraLabels=[intel-kvm] and
  noDefaultLabels=true, live generated flags match, all three retained /ci
  directories present, Connected/added/Listening journal phrases confirmed.
  Org API labels/duplicate inventory and functional qualification not performed;
  these limitations do not change source/persisted-policy/listener evidence.
- Approved integration: fresh remote base unchanged, complete reviewed one-commit
  range/file checked; ordinary ff-only merge/hooks and non-force SSH master push
  succeeded. Fresh remote master equality
  `121793fecde95ab4f4a01d36b88558d158f1cebd` proves deployed/final head integrated,
  no rebase or successor equivalence. Dependencies unchanged/published baseline.
  Repo claim16db6f7a-f1e7-4e27-a285-70e85cc1789e released20:14:22UTC.
- Remote profile `system-4-link` protects exact deployed output. Removed only
  two session temporary remote roots after profile proof; old generation retained.
  All command effects reconciled. Machine claim989a228e-019c-459b-863a-c27c4e854a0f
  authoritative held state checked, released20:15:00UTC and resulting released
  state verified. No deployment reservation remains.
- Final retention cleanup accepted: standard confctl generation rm --local --yes
  removed only local generation2026-12-08--21-05-56 and four registered roots;
  exact now-dangling current symlink removed after target check. All cleanup
  commands settled. Feature branch/worktrees preserved; no GC/lifecycle action.
- Final rollout receipt accepted after targeted read; exact deployment paths,
  graph references, claims, integration proof and verification limits retained.

## Handoff

- Configuration change: `121793fecde95ab4f4a01d36b88558d158f1cebd`, merged and
  pushed to vpsadminos-org-configuration master, deployed to gh-runner5.
- Evidence: [review](review.md), [source/check/build receipt](review-packet.md),
  [live rollout and release receipt](rollout.md).
- [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-runner-livepatch-repurpose/).

## Open questions

## Cleanup
