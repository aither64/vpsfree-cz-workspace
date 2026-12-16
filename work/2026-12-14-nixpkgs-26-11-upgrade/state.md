---
lifecycle: active
---

# NixOS and nixpkgs 26.11 workspace audit

- [x] Verify session identity and roster, and record scope.
- [x] Inventory effective pins and accept an upgrade brief.
- [x] Implement applicable changes on initiative branches.
- [ ] Verify and review the resulting branches as applicable.
- [x] Publish feature branches for composition and normal CI.
- [ ] Record final integration readiness after the outstanding verification.

The inventory, upgrades and reusable workspace skill are complete on the
published feature branches. The standalone KB runtime smoke passed after the
capacity and host multicast corrections, and all its guests and claims were
retired. The remaining verification is the KB managed-page suite. The final
hosted attempt ended before GitHub assigned a runner. The local exact-head
run passed Firewall and GRE, and Guix passed all five examples on
an isolated retry. The full KVM suite passed all 17 workload examples
and timed out during node1 shutdown. A one-shot full-workload serial
diagnostic reproduced the failure at `e02a187` and localized it to
vpsAdminOS shutdown during pool export, after all six stop commands
were announced and before pool unregistration. The stalled operation
is still unidentified. The user resumed the goal and authorized targeted
investigation and a correction in the owning vpsAdminOS shutdown path.
The private node1 observer reproduced the stall after all 17 examples
passed. Four containers completed shutdown. The two containers running
nested libvirt guests advanced to forced teardown and their helpers
remained blocked. The OSVM shell received the guest timeout status.
The focused networking diagnostic reproduced the failure. Both helpers
were waiting in native LXC stop, while both container init tasks remained
in PID namespace teardown. A deterministic local control now proves that
the private namespace census can identify an outside-parent zombie while
the exact init task waits in `zap_pid_ns_processes`, and that the owner's
wait releases the namespace init. The one networking-only census run is
complete: all nine examples passed and the shutdown wait reproduced, but
a valid empty procfs `children` file triggered a `nil.bytesize` error in the
private sampler and suppressed the task identities. Both late samples still
proved two translated task groups in each namespace. The exact EOF failure
now has an offline regression control. The corrected replacement run identified
the retained task in both containers: one outside-payload zombie directly
parented by each forced `kb-lxc-stop` helper while that helper blocks reading
its Unix result socket. Those zombies keep both namespace init tasks in
`zap_pid_ns_processes`. The +780 sample retained the same zombie/helper/init
identities and the run then consumed the ordinary 893-second guest timeout
reply. The source trace closes the cycle on the fallback's repeated shutdown
notice: its attach child can become the forced helper's unreaped zombie before
that helper enters native LXC stop. The exact guest composition, frozen
helper-pipe and namespace-drain controls, and a focused failing stop spec are
accepted as the red evidence for a narrowly scoped two-file osctld correction.
The reviewed correction is published at `37d43a5a`; its focused
red/green, related 213-example and complete 1,633-example daemon checks passed.
Mandatory review's daemon-side setup-error finding was fixed and the follow-up
found no remaining issues. Fresh SSH refs bind the exact feature head and leave
staging unchanged. Automatic RuboCop and RSpec passed. The OS build job in
CI 49609875523/1 passed on gh-runner2. Its dependent test-suite job ran on
gh-runner1 and failed after the `Run tests` step; log upload, result summary and
cleanup all completed successfully. The sole mismatch was `incus/arch#latest`
unexpectedly succeeding under an inherited stale expected-failure marker that
current staging already removes; the exact candidate VM stopped normally. The
lead accepted that result for the frozen provider gate without rebasing to
staging's newer kernel and inputs. A strict read-only SSH audit proved that all
three self-hosted runners were healthy and occupied. Repeated bounded runner1
liveness checks showed the exact test log, QEMUs and executor turnover advancing
without OOM or a frozen cgroup. The exact provider fixture and frozen focused
launcher are released for one networking attempt. Monitor operation
`d04fe1a2…` has only a retained lock; an older cancelled-unsent preparation
still consumes the single watcher slot and prevents authoritative by-ID status
or cancellation. The separate `2026-12-16-native-monitor-recovery` initiative
rebased that recovery contract as `996e345b`; its pre-fix regression failed and
five focused post-fix check groups passed. Follow-up commits `90499b5b` and
`4a404a35` repair repeat archival and revival navigation. Configuration pin
`9646d33e` and workspace pin `08e8d32d6` are published. Mandatory review found
one Blocking cross-session absent-ID cancellation authorization flaw and one
Important lost-response flaw in pre-journal Revive Retry recovery. Both owning
fixes, focused verification and rollout remain before this session can use the
repair. The source command remains unlaunched.
The recovery owner folded the cancellation correction into `c9a0051d`, with
repeat-archive `4eb7ea13` and revive-navigation `9dc522b1`; dependent pins
`a1883465` and `5c90e89d3` select that head. Focused cancellation, host and
native checks passed, but the browser correction is still absent. Architect0
reproduced the exact pre-journal failure against `9dc522b1`: omitted or false
`journalExpected` yielded zero status reads and no reload after a lost accepted
Retry response, while true controls recovered. The branch, pins and rollout
remain held. A browser-only patch and focused red/green evidence are delegated
under the released design brief without modifying the recovery session.
Implementer2 completed that private patch against exact `9dc522b1`. The base
failed all four omitted/false pre-journal recovery cases while retaining both
true controls; the candidate passed all 64 read-cycle browser tests, syntax and
the unit browser contract. Patch `revive-retry.patch` has SHA-256
`dd028d31d19855d8a456c051ea389425acfd86ff5c4d9780a6db27addf42b422`
and changes only `static/app.js` plus `read_cycle_browser_test.cjs`. Both source
worktrees and all refs stayed byte-identical. Owner incorporation, commit,
affected-lane review, corrected pins and rollout remain external dependencies.
The recovery owner then folded the browser fix into final runtime `27fb1af1`,
repinned configuration `eb415222` and tracking-rebased workspace `dc1d43f4`.
Reviewer0's mandatory follow-up found both original findings resolved, no new
findings, the same four logical commits and no migration or repeated update
stream. Exact-head Check run `49751856448/1` passed. The composed final graph
also built the aitherdev host and selected package
`4lbq3vvddj2v4mk3v47c0gzfivw38qss-dev-workspace-0.2.0`; all 14 native monitor
acceptance cases passed in 100.22 seconds. Integration, activation and live
recovery verification remain with the separately approved recovery owner; no
default branch or deployed profile has changed yet.
A clean unmodified full KVM run remains the acceptance check. Default
integration remains a separate decision.

## Assigned packages

| Package | Owner | Status | Next milestone |
| --- | --- | --- | --- |
| Workspace inventory and release brief | architect0 | Accepted | 35 distinct sources and 43 distinct Nixpkgs revisions. See design for inventory |
| vpsAdminOS and downstream overlap | implementer0 | Accepted | Staging OS upstream, ORG and confctl already use 26.11. CZ stable and staging now lock 26.11. Its production track keeps 26.05 |
| B, blog | implementer1 | Implementation accepted | c35d6cc published. Article hook, both Linux evaluations and exact-head CI site checks passed |
| C, codex-web | implementer2 | Implementation accepted | 539deca published. Flake evaluation, generic-source and exact-head CI packaged suite passed |
| S, vpsfree-sms-gateway | implementer3 | Implementation accepted | af5bba3 published. Both Linux evaluations and native Go tests passed. Native build passed, both packaged binaries executable |
| A, vpsAdmin standalone | implementer0 | Parked on scope correction | An isolated lock edit is staged as evidence. No commit or publication |
| D, dev-workspace | implementer2 | Published and verified | f52e2d03. Essential checks, session creation VM and all five extended-workflow jobs passed |
| L, syslog-exporter | implementer1 | Implementation accepted | ac9617f published. Hook, two-platform evaluation, review and sandboxed CI passed |
| R, security-advisories dev shell | implementer3 | Implementation accepted | 957d1ee published. 399 specs, RuboCop and hooks passed. Review and both feature CI workflows passed |
| G1, HaveAPI guarded CI | implementer1 | Implementation accepted | d0d57f9 published. Hook, workflow lint, guard fixture and final review passed. Both normal feature CI runs passed |
| T and G3, Terraform provider | implementer0 | Published and verified | 74df1d1 native provider, helper and corrected integration VM passed |
| F and G4, status | implementer2 | Published and verified | 3cf4441 removes the unsupported Intel Mac output/input while preserving Linux and Apple Silicon. Review remediation, exact-head package/assets and Integration Tests 49582456640/1 passed |
| I and G5, IRC bot | implementer1 | Published and verified | Native package/extensions passed at 266ddf9. Corrected 9fceb77 passed RSpec and integration VMs |
| W, web | implementer0 | Published and verified | Corrected b6dc90d passed package, Composer autoload, and the browser VM |
| N, notification templates | implementer3 | Implementation accepted | 3b2941e published. Native package, checker and ordinary feature CI passed |
| U, vpsAdmin WebUI | implementer0 | Published and reviewed | b7f33a9. Local suites, both packages, provenance, hosted smoke/browser runs and disposable three-guest NixOS VM passed. Draft PR 342 |
| P, workspace composition | implementer0 | Published and verified | b5ef4d6 on c88847db. Package and all eight checks passed, including installed skill bytes, Pi and provider composition |
| Direct pin branch review | reviewer0 | Accepted | Sol/xhigh general lane. No blocking or important findings, obsolete history, repeated streams or migrations. Paging check outside existing codex-web CI scope |
| K, KB runtime fixtures and smoke | implementer3 | Public smoke passed | e02a187 passed strict verification, review and all 54 public smoke assertions on UDP 21249. Final public stop, claim release, service retirement and port guard release proved. Separate managed-page CI remains open |
| K, managed-page KVM qualification | implementer0 | Focused run blocked on monitor recovery | CI's sole mismatch was a stale Arch expected-failure marker and the successful VM stopped normally, so the lead accepted the gate. Exact roots and launch gates passed. Operation `d04fe1a2…` is unlaunched but cannot be authoritatively cancelled while a stale cancelled-unsent watcher consumes capacity. Full stock KVM brief is ready |
| Y, reusable workspace skill | implementer0 | Implementation accepted | 103e4a8 published. Review fixes, packaged skill and routing checks passed |
| E, workspace extension | implementer2 | Published and verified | 3cf2ea9. Both KB consumers and quick checks passed with the real legacy receipt shape. Host-migration VM and ordinary flake and devcluster job passed |

See [design.md](design.md) for released packages and acceptance criteria.

Worktrees use branch `2026-12-14-nixpkgs-26-11-upgrade` under
`worktrees/2026-12-14-nixpkgs-26-11-upgrade/`. Registered bases and remote default targets are in
[portal.yml](portal.yml).
All 16 affected repositories have clean worktrees whose exact heads match
their published feature refs. The WebUI uses its own `dev/` branch and
draft PR procedure.

## Retained release inputs

- The four previously handled ports remain under their existing rollout
  owners. vpsAdminOS staging and ORG are on 26.11. vpsAdmin's standalone
  OS and CZ's production track retain 26.05. CZ revision 217342a6
  locks both stable and staging to 26.11, superseding the earlier
  mixed-release staging input. The staging systems were outside this
  initiative's build verification.
- Terraform retains the last Intel Darwin package track. Status is dropping
  its unsupported Intel Mac output and compatibility input. Upstream Pi
  retains its own Intel Darwin and unstable inputs.
- The site workspace deliberately matches the CZ host's generic runtime
  `afbdcbe4` and its nested 26.05 input. The site package and standalone
  extension use 26.11. The exact K verifier follow-up is separate from
  the extension's selected launcher and source metadata.
- Moving unstable tracks, cached kernel producer inputs, historical
  recovery and guest fixtures, and persisted state versions keep
  their intended versions. See the [inventory](design.md) for owner,
  revision and applicability.

## Verification

- Blog CI: [run 49315881140, attempt 1](https://github.com/vpsfreecz/blog/actions/runs/49315881140/attempts/1).
  Site check, release check and build passed at c35d6cc. Feature branch runs only checks.
- codex-web CI: [run 49315882155, attempt 1](https://github.com/aither64/codex-web/actions/runs/49315882155/attempts/1).
  Packaged flake suite passed at 539deca. The separate paging browser contract
  remains outside the packaged suite.
- syslog-exporter precommit verification operation
  28968073-5466-4ea6-9be7-d15c24f3870e passed at the fingerprinted candidate.
  rustc reports 1.99.1 and upstream Cargo reports 1.99.0 in the shell.

- SMS gateway native package build passed at af5bba3 (operation
  6efc877c-153b-420e-965b-927dccfb4497). Both installed binaries exist and
  are executable. No tracked CI workflow.
- Retained reviewer0 (Sol/xhigh general, scope and risk) reviewed D and R
  in [review-packet-standalone.md](review-packet-standalone.md).
  No blocking or important findings, obsolete history, repeated streams or
  migrations. Ordinary D push CI lacks extended host/recovery VM coverage.
- The parked vpsAdmin worktree remains at a2c7a56f. Only its generated
  lockfile was staged before the scope clarification (blob
  ef8cdcc2b26f2ef09a2731e5d75ac9bf9a664219). No commit, push or runtime
  action occurred. The staged candidate and worktree-local bundles are
  retained as evidence.

- D attempt 1 failed in both GitHub jobs at the private test-driver
  command rewrite. Upstream 26.11 writes the test script to a store file
  before configuring the driver. Correction will remove the redundant
  rewrite and preserve both VM fixtures. [Run 49317395783](https://github.com/aither64/dev-workspace/actions/runs/49317395783/attempts/1).
- Security-advisories feature CI passed for
  [RSpec](https://github.com/vpsfreecz/security-advisories/actions/runs/49317413637/attempts/1)
  and [RuboCop](https://github.com/vpsfreecz/security-advisories/actions/runs/49317413459/attempts/1).
- CZ staging on the existing configuration default pairs a 26.11 OS
  with 26.05 nixpkgs. Prior session evidence records evaluation failures
  for both staging nodes at the missing nix.daemon.enable option.
  The original initiative owns that overlap. The production 26.05 track
  is separate. This session made no changes to either channel.

- syslog-exporter [sandboxed release CI](https://github.com/vpsfreecz/syslog-exporter/actions/runs/49318328305/attempts/1)
  passed at ac9617f. Saved reviewed comparisons for the five finished direct
  branches.

- Workspace skill packaged verification at 103e4a8 passed in operation
  6da21f61-c059-4614-8375-9f7fe2b50e81. The candidate Pi composition checked
  the catalog and installed skill file. Packaged instructions tests had
  11 runs, 242 assertions and no failures. The source checkout had one
  additional applicable assertion. Source-only branch release, no profile switch.
- Corrected D push CI is [run 49320694832, attempt 1](https://github.com/aither64/dev-workspace/actions/runs/49320694832/attempts/1).
  Monitor 2e5974e8-a3fc-48c8-9d8e-1771a6509530 registered.

- HaveAPI retained reviewer0 (Sol/xhigh general, architecture and scope)
  verified complete d0d57f9 range and guarded updater contract with no
  findings, obsolete history, repeated streams or migrations. Executed the
  ordinary feature push with pinned hooks and confirmed the remote head.
  The scheduled publishing workflow was left undispatched.

- D second feature run's Session creation smoke reached NixOS test-driver
  type checks and failed for deprecated `copy_from_vm` calls. Inspect
  adjacent fixture usages before another push. Essential check still running.
- K strict monitor 20c34538-4201-4858-b217-bd73ceb9ec65 passed the
  original failing machine suite and reached the runtime verifier.
  A projection check still assumes a legacy Nix derivation text field.
- Terraform automation evidence: parent-only refresh from a2c7a56f
  proposes OS d1ef52fb instead of the qualified nested ecec859f. Those
  commits diverge. The scheduled guard rejects this proposed transition. A scoped exact OS
  selector preserves the qualified existing graph across parent updates.

- Terraform monitor e3bf38e4-c324-4823-ba86-9b95c1ae8920 passed Linux
  derivation and mocked Go checks. Its exit 2 came from my missing closing
  quote in the final tree assertion. The owner separately checked exact
  head, lock digest and tree cleanliness without rerunning the tests.

- Retained reviewer0 (Sol/xhigh general, architecture, scope and risk)
  found no Blocking or Important issues, obsolete commits, repeated streams
  or migrations for vpsf-status e39eeb7. Before triggering feature CI's
  self-hosted VM, verify exact kernel and ZFS cache inputs.
- Reviewer0's final medium-risk review of the later Intel-platform correction
  at 12708bf found no correctness issue in the final tree, but one Important
  history issue: the feature series added and then removed the same unsupported
  fallback without a retained consumer or state boundary. The lead accepted
  the finding and required consolidation rather than waiving it. Implementer2
  rewrote only the unmerged feature branch to clean head 3cf4441. Its four
  commits introduce the final three-platform contract directly and retain the
  independent provider, guard and fixture changes. The old and new heads have
  identical tree ae8326532ee2d6ce5196160d8d7eee4e46ff17db, and the lead verified
  an empty old-to-new diff, clean worktree, exact SSH feature ref and no
  migrations. No review rerun is required for this deletion-only history
  remediation; final exact-head build and Integration Tests remain.
- IRC bot frozen bootstrap 8fb71e00-0995-45bc-8cb1-9030b3eb65f5 hit
  Bundler 4.1.2's required checksum metadata for Nokogiri and Prism
  native release gems. No hook or tests ran. Corrected candidate pending.
- The notification-templates app needed exact source prefetch because its
  existing wrapper loses the store path's Nix string context. The app,
  flake checks and package passed after prefetch with no source fix.

- D third push [CI attempt](https://github.com/aither64/dev-workspace/actions/runs/49324730914/attempts/1)
  at f52e2d03. Reviewer0 affirmed general, scope, architecture and risk
  review with no blocking or important findings. Published intermediate
  heads remain as failure evidence. Final commit preserves the Go 1.24
  floor and current test-driver evidence exports.
- E's initial Minitest failure came from ambient Minitest 6.0.6. The
  repository's isolated check environment uses the pinned Ruby's
  Minitest 5.25.4 and passed all affected suites. The added schema-4
  example in D's corpus stays a rejection for E's legacy-only parser.

- D ordinary feature CI passed. Hosted
  [extended workflow](https://github.com/aither64/dev-workspace/actions/runs/49327482457/attempts/1)
  at the same head covers the archive, host and full Ruby/package checks.
- Review W and N passed without Blocking or Important issues. No repeated
  stream, obsolete commit or migration. N had an advisory on the
  pre-existing lazy-source checker. [N feature CI](https://github.com/vpsfreecz/vpsfree-notification-templates/actions/runs/49326822891/attempts/1)
  passed. W's package and both VM guests use signed cache-proven OS paths.
- T retained reviewer0 (Sol/xhigh general, architecture, scope and risk)
  found only the README ancestry advisory. That was fixed in the
  unpublished selector commit, amended to b7a3635. No effect on lock,
  workflow or test source. Lead accepted the narrow documentation fix.
- Existing self-hosted disposable CI registered for
  [status](https://github.com/vpsfreecz/vpsf-status/actions/runs/49327164998/attempts/1),
  [Terraform](https://github.com/vpsfreecz/terraform-provider-vpsadmin/actions/runs/49327740193/attempts/1)
  and [web](https://github.com/vpsfreecz/web/actions/runs/49327740753/attempts/1).
  Read-only actual fixture projections matched signed NixOS kernel and,
  where present, vpsAdminOS kernel/ZFS cache metadata.
- The user retained Intel Mac support only for Terraform and explicitly
  removed it from status. The reviewed `vpsf-status` correction 12708bf was
  consolidated into clean published head 3cf4441 after mandatory review. It removes
  `x86_64-darwin`, the direct `nixpkgs-26-05-darwin` input and exactly its
  root lock edge/node; Linux x86-64/ARM64 and Apple Silicon still use the
  primary 26.11 input. Parse, formatting, exact lock projection, all remaining
  package/shell evaluations, Go tests, i18n, hooks and the final Nix package
  build passed. Mandatory final review and exact-head Integration Tests run
  49582456640/1 passed; the integration job completed all tests successfully in
  21 minutes 30 seconds. The obsolete Intel compatibility add/remove
  stream is absent from the final four-commit feature history. Old head
  12708bf and run 49579754327/1 remain recorded as superseded evidence only.
  Exact final package realization passed at 3cf4441: output
  `/nix/store/74r1pgvkriz5j1l2pprw6f3ghsfaw8sr-vpsf-status-3cf4441`
  contains the executable and all 13 source-identical public/template assets
  with no extras. The clean worktree and SSH feature/default refs were
  reverified after the build.
- IRC source-gem policy fixed frozen install and all six native
  extension loads. RSpec reproduced one deterministic Ruby stack-label
  test drift. A narrow test-only correction is in progress. One
  discarded monitor attempt failed shell parsing before execution and
  was replaced by the validated ignored script.

- Retained reviewer0 (Sol/xhigh general, architecture, scope and risk)
  found no blocking or important findings for WebUI. BFF's packaged
  Node interpreter changes. Build-free coexistence proves module/state
  boundaries, while the synthetic VM covers session preservation and
  untouched legacy state. It does not boot the legacy PHP-FPM pool.
  [WebUI draft PR 342](https://github.com/vpsfreecz/vpsadmin-webui/pull/342).

- D hosted extended workflow passed all five jobs, including archive
  and recovery VM, host idempotency/recovery/Pi VM batch and extended
  Ruby/package composition. The separate session-creation-extended VM
  is not part of that workflow. Both script modes passed strict local
  analyzer replay.

- Retained reviewer0 (Sol/xhigh general, architecture, scope and risk)
  found no issues, obsolete history, repeated pins or migrations on
  IRC bot 266ddf9. Actual test configurations and signed cache metadata
  matched guest and image-builder kernels before branch publication.
  [RSpec](https://github.com/vpsfreecz/vpsfree-irc-bot/actions/runs/49330543442/attempts/1)
  and [integration CI](https://github.com/vpsfreecz/vpsfree-irc-bot/actions/runs/49330543437/attempts/1)
  are observed. Native package operation aadb58d4-0dd8-4496-b43d-f764eccb7d4a.

- WebUI native pkg operation 2a0233fe-ff53-4d15-b06e-5d6d577a804f
  passed full no-build eval and both native packages plus provenance,
  source contents and package contents (394 public assets). Disposable
  VM operation 034008b6-e211-46a7-b9b5-1150d77ac769 running.
- KB reviewer0 (Sol/xhigh general, architecture, scope and risk)
  found no issues, obsolete commits, repeated streams or migrations.
  [Feature checks](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/49332025157/attempts/1)
  and [page runtime](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/49332025289/attempts/1)
  observed. Public launcher smoke separate, no optional capture.
- Packaged IRC x86_64 build and actual six extension object loads passed
  under Ruby 3.4.13. Removed the verified local output root after use.
- Workspace runtime was switched by a separate session while two team
  commands awaited the generation lock. Both refused before delivery.
  Verified exact session/roster under the new package and rerouted using
  the normal command. This initiative made no profile change.

- WebUI disposable NixOS VM operation 034008b6-e211-46a7-b9b5-1150d77ac769
  passed at b7f33a9. All script steps and cleanup completed, stock kernel
  reused from cache. Exact-head
  [CI](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/49329464548/attempts/1),
  [browser smoke](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/49329464350/attempts/1)
  and both broad smoke attempts passed.
- Progress response extension-kb-process-receipt. The old KB writer
  always emitted schema 1. The selected new reader accepts that schema
  and emits schema 2 from its writer. Both extension consumer tests
  were using an invalid synthetic record with an omitted field. Released
  one-field fixture correction and scoped exact tests, preserving
  production reader and retained recovery boundaries.
- W run 49327740753 waited for a removed HTML readiness marker even
  after the new API documentation app returned 172 successful responses.
  The built site and service guests reached startup. Existing upstream
  machine-readable version discovery provides the replacement signal.
  F/T/I have copied predicates that require separate scoped updates.

- Prior F and I VM runs were canceled while queued after equivalent stale
  readiness predicates were identified. Hosted quick RSpec remained
  successful. T's already-running attempt stays available for failure
  evidence. The next exact check batches will use the normal feature CI.
- D's host, archive, normal session creation and extended Ruby/package
  suites already passed. The separate extended creation VM remains
  unbooted. Building just its extended driver locally would still
  realize 129 derivations and fetch about 2.1 GiB unpacked. Scope its
  evidence to the exact strict typed-script replay and the successful
  normal VM rather than occupying local capacity on an extra variant.

- Correction. The prior smoke stopped before launch because its private
  draft added theoretical growth from unrelated sparse images as a
  required reserve. That number is not a KB disk requirement and does
  not establish insufficient capacity. The genuine planned guest
  footprint and active reservations require a new evidence-based
  assessment. The unlaunched draft is retained privately as evidence.

- The fresh conditional KB assessment at 16:39:14 UTC measured
  288,805,867,520 bytes free on the shared store/state/build device. It
  budgeted 24 GiB in campaign disk extents, a 16 GiB base reserve,
  223,585,464 bytes in outstanding substitutions, and an 8 GiB scratch
  allowance. The exact builder stages before the writable disks exist.
  The shared-device staging peak fits inside the campaign envelope.
  There were zero known concurrent disk commitments. This planning
  result awaits a fresh measurement at execution. The
  [design](design.md#k-direct-verifier-storage-admission) specifies the
  verifier regression checks and the source of the workspace note fix.
- The [readiness review](review-packet-api-readiness.md) accepted all
  four test-only corrections without findings. The earlier Terraform VM
  received 150 successful GET responses from the new documentation app
  before timing out on the removed marker. Preserved artifact 16782227674.
  Exact corrected native Terraform provider and helper passed. Corrected
  VM attempts are recorded for
  [web](https://github.com/vpsfreecz/web/actions/runs/49336652676/attempts/1),
  [status](https://github.com/vpsfreecz/vpsf-status/actions/runs/49336674337/attempts/1),
  [IRC](https://github.com/vpsfreecz/vpsfree-irc-bot/actions/runs/49336698907/attempts/1)
  and [Terraform](https://github.com/vpsfreecz/terraform-provider-vpsadmin/actions/runs/49337818259/attempts/1).
  Status passed at 9df3f22, web at b6dc90d, Terraform at 74df1d1
  and IRC at 9fceb77.
  [Corrected IRC RSpec](https://github.com/vpsfreecz/vpsfree-irc-bot/actions/runs/49336699118/attempts/1)
  passed. The first corrected web native validation failed from shell
  quoting. The checked script in operation e075ca44-d63e-4e27-a53a-272affd6b40b
  reused the exact realized output, verified document roots, locked Composer
  versions and PHP autoload, and removed its temporary root.
- The [extension review](review-packet-extension.md) accepted exact
  3cf2ea9 without findings. Its focused KB suites passed 37 tests with 287
  assertions and its [host-migration VM](https://github.com/vpsfreecz/dev-workspace/actions/runs/49335736744/attempts/1)
  passed. The [ordinary flake and devcluster job](https://github.com/vpsfreecz/dev-workspace/actions/runs/49335546415/attempts/1)
  passed. The standalone verifier change is outside the runtime
  and source-receipt interface consumed by this extension.
- Workspace final source b5ef4d6 evaluated with the already-realized Pi SDK
  source, offline and with builders and substitutions disabled. Package,
  Pi runtime and provider-fallback checks evaluated. The selector keeps
  the CZ-matched generic runtime and its 26.05 compatibility pin.
  Reviewer0 (Sol/xhigh general, architecture, scope and risk) accepted
  the two-commit range without findings, obsolete history, repeated
  pin streams or migrations. Package realization and composition checks
  use the
  [workspace review packet](review-packet-workspace.md).
- Workspace feature publication used the exact prior skill revision as
  the lease for its patch-equivalent replay. The remote feature ref and
  portal comparison identify b5ef4d6. Package and all eight native
  checks passed in operation e3fe2fd2-769c-44e1-b764-ba25bbfa1ad9.
  Installed and catalog skill files were byte-identical to the tracked
  source. The operation removed its temporary roots after verification.
- The [KB capacity candidate](review-packet-kb-capacity.md) at d74ee2f
  passed the pinned syntax and focused verifier checks (38 tests,
  948 assertions). Reviewer0 (Sol/xhigh general, architecture, scope
  and risk) accepted the complete branch without findings, obsolete
  history, repeated pin streams or migrations. The cache-backed strict
  suite (operation 726fed66-97bc-4ac4-a132-4f34d87b2729) passed, including
  the projection and validation of 60 concepts, 120 variants, 66 Czech
  references, 61 English references and 120 PNGs. The exact standalone
  verifier package is realized and rooted for smoke preparation.
  The October workspace note now asks for an evidenced concurrent
  commitment and preserves the prior run's figures as historical
  assumptions. Local workspace coordination commit 728b0f28 links directly
  to the published corrected K contract. The previous queued
  managed-page attempt was canceled to retain one suite for the final
  source. The [final page runtime suite](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/49341109693/attempts/1)
  and [hosted checks](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/49341109593/attempts/1)
  produced terminal results at d74ee2f. Hosted checks passed. The
  managed-page evidence shows Firewall, GRE and Guix passing.
  All 17 KVM examples passed. The runner's automated node1 teardown
  then timed out running `poweroff -f` through the OSVM virtio shell
  with an empty final read buffer. The cleanup path reaped both QEMUs and
  removed the guests and workflow state. Artifact 16792213242 and the
  exact job log preserve the failure. The reason for the missing
  shutdown response is unproven, and this occurs in a different path
  from the public smoke's pre-readiness node refresh failure.
- At 17:05 UTC the exact packaged verifier's detached capacity check
  passed. The measured plan required 52,310,670,384 bytes, including
  771,062,832 bytes of unique missing substitutions and the separate
  8 GiB scratch allowance, with zero evidenced overlapping
  commitments. The exact placeholder graph projected both cached
  6.12.121 boot inputs and no kernel build. Fresh availability at launch
  was 301,058,908,160 bytes. Registered the one disposable campaign as
  6897e112-e60b-4e52-ba8f-55a2dd9b913e. Operation
  8d2bb39a-f8be-4abb-a90b-a47f4ac0cedb observes terminal verifier proof
  and resource thresholds. The lead still owns public stop and verified
  registration retirement after the verifier finishes.
  The construction plan includes the ZFS userspace derivation
  `2skbfyn4…-zfs-user-2.4.5.drv` as a local build. The boot kernel and
  selected OS kernel-module cache receipts remain separate. The planned
  userspace compiler run finished and all three outputs became valid.
- Progress response verification-status-polling. The registered
  local observer samples disk availability and owned construction
  diagnostics every 30 seconds. Use its alerts and terminal result for
  the next decision and use the registered CI observers for outcomes.
  Check directly if a new stage or safety threshold calls for action.
- The superseded unlaunched e0b6bed prep had an empty campaign and no
  service history. Its owner retired only its exact verifier GC root
  and confirmed the Nix registration was gone. The private rejected
  capacity draft remains as historical evidence.
- The d74ee2f smoke observer confirmed verifier exit 1 at 17:47 UTC.
  Construction had completed, including the actual guest image. The
  public launcher returned `SSH operation failed on node1` during
  `starting-final-runtime`, with 285,874,962,432 bytes still free.
  The verifier never reached the stop/resume assertion. Preserve the
  private native receipts and exact identified run. The ordinary public
  stop reached `stopped` for the same instance and run. The public
  `cleanup-paths` check proved process exit, the exact claim was absent
  and the session service was retired at 17:51 UTC. The owner is
  diagnosing the first SSH failure from the retained evidence.
- Progress response kb-runtime-smoke-ssh. The final keyscan retrieved
  the expected persistent host key at 17:45:39 UTC. A later
  authenticated call during attestation or refresh failed. The
  launcher discarded the native status and stderr that would identify
  that command. The startup diagnostics remain hypotheses until
  evidence ties them to the reported failure. Since node1 attests
  before services, the three authenticated sessions found in a bounded
  read-only check of the stopped services-root journal prove both
  guests' attestation and the services seed query succeeded. The
  remaining failed call was node1 refresh, about 103 seconds after
  the seed session closed. The exact predicate inside refresh is
  still unproven. The [bounded diagnostic brief](design.md#k-distinguish-node-refresh-failures)
  releases a failure-only node refresh change and focused tests.
  It preserves the exact guest inputs and readiness behavior. The
  final stop/resume test remains required.
- Diagnostic candidate e02a187 passed pinned syntax and 10 focused
  runtime tests (276 assertions). It retains only native exit/signal
  and a fixed failing step from node refresh. The
  [review packet](review-packet-kb-refresh.md) records exact scope and
  compatibility. Reviewer0 (Sol/xhigh general, architecture, scope
  and risk) accepted the exact clean range without findings, obsolete
  history, repeated pin streams or migrations. Strict check operation
  8460800a-48e1-4ad9-b118-8db7a6471282 passed, including 116 runtime
  tests with 1,555 assertions and the final documentation and inventory
  validators. The exact wrapper is realized and rooted.
- Follow-up to observer concern kb-runtime-smoke-ssh. Existing valid
  dependencies reduce the new placeholder construction plan to 34
  derivations and zero substitutable paths at evaluation. Exact image
  and system identities still change for the new source and campaign.
  Reviewed focused diagnostics and that reduced plan justify one fresh
  attempt after strict verification and refreshed capacity admission.
- At 18:20 UTC the updated exact-source capacity check passed with
  260,906,930,176 bytes free against a 48 GiB requirement. Registered
  fresh campaign 82395470-a6e9-4a5f-a628-d888e1d72242 after a fresh
  measurement and exact port check. Read-only monitor
  6cc7c79b-d32d-4c33-9aad-b52cecdb0a21 observes the exact service.
  The lead owns any failure classification and ordinary public teardown.
- The instrumented smoke reproduced the node1 refresh failure with
  native exit 1 and step `control-socket`. The read-only classification
  attested the exact guest and closure and reported the nodectld service
  up, its control socket absent, `nodectl` unavailable and a restart
  event. The initial private classifier expected an unprefixed message.
  Correcting that exact matcher in a separate private file let it match
  the launcher's `error:` prefix. The lead retained the original script.
- Progress response kb-runtime-smoke-ssh. A second bounded
  read-only check on the verified e02a187 node confirmed the supervisor
  and a daemon child were present while the socket was absent. The
  pinned daemon loads node configuration over RabbitMQ before it starts
  the control interface. The owner is checking exact peer/timestamp
  evidence from the stopped campaign to distinguish the dependency
  stages. Public stop, a complete same-run schema-2 process proof,
  claim release and registration retirement all passed at 18:42 UTC.
  Two stopped campaigns and their rooted evidence remain available.
- The architect found that both campaigns' guest multicast NICs used
  host UDP 31249. The active firewall and the pinned OSVM allocator
  allow multicast on UDP 10000–30000. The separate host-forwarded user
  NIC accounts for successful SSH even if peer traffic is filtered.
  The stopped services journal shows no RabbitMQ event after the seed
  query and before refresh failed. The bounded two-port control received
  the synthetic datagram on UDP 21249 with no delivery on UDP 31249.
  Preserve the selected host firewall and exact package. The fresh
  campaign changes only its multicast port among workload/network
  settings and uses the ordinary claims with an OSVM per-port guard.
  See the [host transport evidence](design.md#k-local-multicast-transport-on-aitherdev).
- The corrected-port smoke started at 18:58 UTC, using the reviewed
  e02a187 verifier and guarded UDP 21249. Measured capacity at launch
  was 263,896,899,584 bytes free against 51,648,853,688 bytes estimated.
  The exact placeholder plan had 49 builds and 17 substitutions,
  with signed kernel cache evidence. Service
  76fd27b7-da4a-42a6-9c0a-058cad016ebd holds the port guard and monitor
  8def194d-758f-4835-9996-86197bb06d25 observes the finite verifier.
  Corrected multicast passed node refresh. The verifier reached
  same-artifact resume at 19:12 UTC after the member-access and lease
  checks, sentinel write and ordinary public stop. The separate
  managed-page probe remains parked behind its teardown.
- The final KB diagnostic head e02a187 was fast-forwarded to the remote
  feature ref and its exact comparison was saved. The
  [hosted checks](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/49369858504/attempts/1)
  and [managed-page suites](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/49369858354/attempts/1)
  use runtime CI observers. Their results are separate from the public
  launcher's local smoke. The hosted checks passed. Managed-page attempt
  49369858354 ended with workflow conclusion failure and job 151939442101
  canceled before runner assignment. GitHub's check annotation says no
  self-hosted runner acquired the job after multiple attempts. The job
  had zero steps and the run produced zero artifacts. This attempt supplies
  no guest or teardown evidence. Local operation
  de89a6b0-664b-4ad7-947d-72b6fced4e76 runs the same published source,
  fixture derivations, 12 scripts and stock shutdown. It uses two runners
  within a single stock test command, with the prepared passive KVM
  diagnostic. The preflight verified the exact lock, signed kernel
  cache paths, fixed host ports and incremental host capacity.
- Progress response managed-page-guix-timeout. At exact e02a187, the
  local Firewall and GRE suites passed. Guix failed during channel
  preparation while KVM continued under the same run. Preserve
  the completed suites and let KVM run to its stock cleanup. The owner
  is comparing failed local and passing hosted Guix evidence before
  deciding whether a Guix-only retry is justified.
- Local Guix authenticated the pinned channel and built its command
  and profile, then hit the fixture's explicit 30-minute timeout
  while building the package cache. A substitute lookup warning was
  followed by successful lookup progress and local builds. There
  is no demonstrated continuing cache outage or certificate failure.
  The earlier hosted run passed the same five Guix assertions on the
  identical fixture derivation, with no successful shell transcript.
  Guix did shut down normally locally. Exact Guix-only operation
  969ff49c-b4af-4f15-9d9b-0b20802683de used the existing timeout and
  ordinary cleanup after the outer command joined. It passed all
  five examples and exited 0 with matching fixture, kernel and Guix
  image 20261128. No timeout or trust change was needed.
- Local managed-page operation de89a6b0 completed with runner exit 1
  and log capture exit 0. Firewall (five scripts) and GRE (one script)
  passed. The complete KVM workload passed five scripts and 17 examples,
  then reproduced the prior node1 stop timeout. The runner's cleanup
  finished. The passive shutdown diagnostic and native logs confirmed
  the boundary described below.
- Progress response managed-page-kvm-shutdown. Both stock runs timed out in
  OSVM's output read for `poweroff -f` before the QEMU reap wait, with
  an empty final read buffer. The
  passive samples show node1 stayed alive with CPU progress and no
  shutdown milestone on its serial console. Both QEMUs were then
  reaped and destroyed through stock cleanup. The focused
  [serial diagnostic](design.md#k-distinguish-managed-kvm-shutdown-stages)
  independently records guest shutdown progress. Exact
  `kb/kvm#nfs-locking` operation ce134d0f-9991-4f16-8aa1-7a41d07a4e7b
  passed both examples and joined. Its serial trace showed the pool
  export, container shutdown and kernel power-down. The QEMU exit was
  0 without a TERM fallback. This focused workload had one container
  and different shutdown output routing. Both full failures ended with
  six provisioned containers, NFS last and two nested libvirt guests
  last known active. The exact guest's base64 encoder did not flush a
  test payload comparable to historical six-container shutdown output
  while the input stayed open. A passive raw read would not reliably
  expose shutdown progress. Neither the focused pass nor absent output
  distinguishes guest container/pool shutdown from virtio reply
  delivery. The focused diagnostic is closed. A separately released
  [full KVM-only diagnostic](design.md#k-one-full-kvm-shutdown-diagnostic),
  operation c944a816-5d44-4f4c-ad44-70d94da106b9, finished with
  `runner=1 log=0`. Its exact five-script order reproduced the local
  failure after all 17 examples passed. The node1 serial trace shows
  `poweroff -f` entered, `tank` export began and all six container stops
  were announced. Pool unregistration, runit stage 3 and kernel power-down
  were absent. The announcements precede each stop call and do not establish
  completion of any individual stop. The shell timed out after 893.02 s
  in `replies_consumed`, with a framed guest timeout status `124` in the
  final read buffer. Both outer QEMUs were TERM-reaped with exit 0 and
  destroyed. The diagnostic is closed under the one-attempt brief. Its
  serial trace localizes the failure to guest shutdown before pool
  unregistration. The underlying operation remains unidentified. Full stock
  KVM shutdown remains the acceptance check after the shutdown owner resolves
  the blocker. Implementer0 reconciled the exact evaluator and both QEMU
  identities, vacant suite and UDP guard locks, and absence of owned
  listeners, sockets, writable images or mounts. The private serial and
  shell logs remain under `/tmp/os-test-kb-kvm-full-sideband-e02a187-i0`.
  The attempt has four registered links to the exact runner, source
  locator and fixture JSON (the fixture has two links). Keep these and
  the earlier evidence for the shutdown owner until the owner has taken
  the evidence or no longer needs the exact reproduction inputs.
- Progress response managed-page-kvm-shutdown. Published vpsAdminOS
  staging `4150aa5a` and master `4658d40f` are unchanged. The issue and
  pull-request search found no matching fix. The terminal milestones
  and original log hashes are preserved in the private, untracked
  `evidence/K-49369858354-attempt-1/kvm-full-sideband-terminal.txt`,
  independent of the temporary runner directory. The next evidence
  needed from the shutdown owner is which container stops completed
  and where the export then waited. The full stock acceptance run
  remains open pending a supported correction.
- After the goal resumed, remote vpsAdminOS staging advanced to
  `2d722392`. Its sole change from `4150aa5a` removes the kernel
  6.12.117 catalog entry. The managed KVM fixture boots 6.12.121.
  The new staging tip does not change the shutdown code under investigation.
- The resumed audit rechecked the 16 published release-upgrade refs by SSH.
  Each matches its clean initiative worktree. The workspace package and
  skill verification receipt is still terminal with exit 0 at `b5ef4d6`.
  The private public-launcher receipt still matches its recorded hash and
  reports a complete 54-assertion smoke. These results remain independent
  of the shutdown investigation.
- The private observer and node1 module passed Ruby, Bash and Nix parse
  checks. Offline evaluation with builders and substitutions disabled
  produced instrumented fixture derivation `zh7cwpbz9357…`. The packaged
  re-exec controls and stock-versus-instrumented realization comparison
  are in progress. This evaluation did not realize a closure or start a guest.
- Updated controls captured the owning frames for synthetic child-wait
  and pipe-read stalls. The first signed-cache plan needed ten small
  local derivations and three substitutions, with the original kernels
  and initrd. The owner is freezing the observer and checking the final
  plan before realization.
- Final preflight admitted seven changed node1 userspace derivations,
  three unchanged local prerequisites and three signed substitutions.
  The instrumented fixture preserves the services guest, exact daemon
  package, kernels, initrd, resources and all five scripts. Combined
  operation `6ef7d405-c235-43f4-9501-86a3f77e1f70` was registered once,
  with verified native Luna/low launch receipt. It builds the allowlisted
  output and runs only after a byte match against the inspected fixture
  and an empty offline realization plan. The native stop deadline and
  cleanup are unchanged. Expected prep is 2–5 minutes followed by the
  recorded 43–73 minute workload window. The fixture realized and
  the runner dispatched the five scripts in the recorded failure order
  at 10:38 CET. The live config hash matches the checked output. Node1's
  serial log confirmed the observer's startup marker. The native monitor
  owns the running command.
- All 17 examples then passed. In the first live shutdown snapshot,
  containers 1, 2, 3 and 6 completed exit cleanup and their stop workers
  returned. The pool caller is waiting in the stop executor for containers
  4 and 5. Their workers are in `ContainerControl::Frontend#readline`,
  each with a direct child in `do_sys_poll`. This is preliminary evidence.
  Compare the later samples and terminal receipt before choosing a fix.
- At 420 seconds the same workers had advanced from the graceful helper
  to the forced `:kill` helper after the payload-freeze barrier. Their
  replacement children were waiting in `unix_stream_read_generic`. The
  same worker and child identities were still waiting at 780 seconds.
  The pending containers hosted the two live nested libvirt domains.
  The remaining distinction is between the shutdown-notice attach and the
  native LXC stop request inside the forced helper. Terminal operation
  `6ef7d405` exited 1 after all five scripts succeeded. The final shell
  record shows `replies_consumed`, 893.02 s, and framed guest status `124`.
  The native monitor joined. Implementer0 verified both QEMUs were
  TERM-reaped and destroyed, helper PIDs were gone, locks and ports
  were clear and the fixture remains rooted. The compact private
  evidence is in `evidence/K-osctld-shutdown/terminal-6ef7d405.txt`.
  The [released brief](design.md#osctld-forced-stop-discriminator)
  exercises both calls through the real packaged fork and reply pipe. If
  those controls pass, one networking-only run keeps both active nested
  guests and labels the actual blocked helper stage. A clean subset would
  leave the full shutdown regression open.
- The packaged forced-stop control blocked the real forked helper at
  both candidate calls in turn. The same PID and start identity exposed
  distinct labels despite equivalent wait classes. Results and errors,
  thaw and reap, and label restoration were preserved. The control
  proves the labels distinguish the calls. The guest preflight is next.
- The networking selector, candidate fixture and signed allowlisted
  realization plan passed preflight. Native operation
  `03ee0bfd-3ba9-4c06-a23b-d767e2793c19` has a verified Luna/low launch
  receipt and a running launcher process. The one attempt checks nine
  examples with the original shutdown budgets and both nested-domain
  cases. The native runner selected only networking at 12:02 CET. The
  live fixture hash matches the inspected build, and the node1 serial
  log confirms the updated observer loaded. Qualification still requires
  the full unmodified suite after the cause is fixed.
- The networking diagnostic `03ee0bfd` passed all nine examples and
  reproduced the node1 shutdown timeout. It exited 1 after the shell
  consumed the guest timeout reply. The terminal wrapper emitted only
  the startup and shutdown entry markers. The retained node1 console
  contains both forced-child samples with label `kb-lxc-stop`, at 420
  and 780 seconds. Both payload samples report `freeze=0 frozen=0
  populated=0`. Both LXC monitors waited in `do_epoll_wait` and both
  container init processes remained in `zap_pid_ns_processes`. This
  places the wait after the notice attach and outside the observed
  payload freezer wait. The exact namespace task or reference still
  holding exit open is unresolved. The monitor joined the command.
  The team is reconciling the attempt and checking the pinned kernel
  implementation before choosing a correction.
- Implementer0 reconciled the exact fixture, both domain mappings,
  both QEMU and all virtiofsd exits, and released locks and ports. The
  rooted fixture and private logs remain available. The retained logs
  contain no task inventory for the affected PID namespaces. The pinned
  source distinguishes the observed allocation-count wait from the
  earlier direct-child wait. Architect0 verified that the kernel's nsfs
  PID translation can identify tasks outside the payload and nested
  namespaces without entering them. A bounded self-only ioctl control
  passed. The [namespace-drain brief](design.md#osctld-pid-namespace-drain)
  releases a disposable control for an outside-parent zombie, live thread,
  deeper namespace and sibling exclusion. The guest sampler is gated on
  that control and preserves the exact kernel and prior stop path.
- The corrected disposable census control passed in 0.31 seconds. It
  identified the exact target namespace init, a live nonleader thread, a
  descendant namespace and an equal-local-ID sibling that was correctly
  excluded. The same init task then remained in `zap_pid_ns_processes`
  beside a zombie linked to its outside owning TID. Withholding the owning
  wait kept that boundary stable; collecting exit status 37 released the
  init, and all owned processes joined and disappeared. The exact control,
  source and log SHA-256 values are retained in the private
  `evidence/K-osctld-pid-drain` directory. Architect0 independently
  confirmed that the host control and pinned guest kernels use the same
  child-reaper handoff and allocation thresholds; the host reports `S`
  where the guest reports `I`. The classifier is accepted. Implementer0
  froze the single networking-only guest census packet. The native monitor
  utility could not admit its replacement-provider watcher; the operation
  was reconciled and canceled as `canceled-unsent`, proving that it never
  launched the source command. A fresh Luna/low visible-fallback watcher is
  now executing the same frozen argv exactly once. Preparation admits only
  the reviewed node1 userspace derivations and signed substitutes, then
  requires the exact candidate JSON and an empty offline launch plan before
  creating the guest state.
- The visible-fallback census attempt finished once with exit 1. Its exact
  networking selector passed all nine examples in 1471.38 seconds and then
  reproduced the stock 893-second guest shutdown timeout. Both +420 and +780
  samples retained the same forced helpers, monitors and namespace init tasks;
  each namespace contained two translated task groups with no row race or
  omission. The sampler nevertheless suppressed their identities because
  Ruby returns `nil` when a bounded `File.read` reaches EOF on a valid empty
  procfs `children` file. Architect0 and implementer0 reproduced that exact
  `view=raced unreadable=1` signature offline. The EOF-normalized sampler now
  preserves valid empty reads and isolates optional owner failures. A corrected
  networking attempt passed all nine examples and reproduced the shutdown wait.
  Its +420 sample matched one zombie in each PID namespace to the same forced
  `kb-lxc-stop` helper as direct parent. Both zombies are outside the empty
  payload cgroups; both parents are blocked in `unix_stream_recvmsg`, and both
  container init tasks remain in `zap_pid_ns_processes`. The +780 repeat
  retained the same helper, zombie and init identities. The exact selector
  passed all nine examples, then the wrapper joined with exit 1 after the
  guest returned the matching 893-second timeout status. The pinned source
  identifies the fallback's second shutdown notice as the only operation that
  enters the container PID namespace and creates a direct child of the forced
  helper before native STOP. The helper then waits for STOP, init waits for the
  unreaped attach zombie, and the result pipe cannot complete. Architect0
  released the minimal osctld correction that preserves graceful notices and
  explicit `--kill --message`. The old source fails the focused stop spec
  because the fallback receives the already-formatted notice. The corrected
  guest supplies the real composition twice per container; the frozen
  fork/reply/reap and namespace-drain controls establish the two mechanisms.
  Architect0 rejected further simulation of an unobserved native LXC failure
  arm as non-decision-relevant. Implementer0 committed the two-file correction
  at `37d43a5a`. Mandatory review found that daemon-side Wall setup errors could
  still prevent the forced stop; the amended fix handles those errors only in
  optional notice delivery. Its focused regression, 213 related examples,
  1,633 complete daemon examples, syntax, changed-file RuboCop, diff check and
  hooks passed. Follow-up review found no remaining issue. Exact feature
  publication preserves staging at `038600925`. Automatic RuboCop
  49609875448/1 and RSpec 49609875597/1 passed. CI 49609875523/1 completed with
  failure. Its build job 152775920396 passed on gh-runner2; dependent test job
  152859924214 ran on gh-runner1 from 21:02:05 to 23:35:49 UTC and failed in
  `Run tests`. Upload, result evaluation, summary and cleanup reached ordinary
  terminal steps. Bounded host checks tied the job to its runner process tree
  and showed its log, executor and QEMU workload advancing without OOM or a
  frozen cgroup through the run. Artifact `16943007098` contains 106 expected
  parent successes and one unexpected success: `incus/arch#latest`. It ran the
  nested container and stopped the exact candidate VM with QEMU exit 0 and no
  signal. The marker predates the cowsql WAL fix and staging `fb66b3bf7` removes
  it independently. The lead accepted this outcome only for the frozen
  corrected-provider gate; no CI rerun, rebase or staging substitution is
  needed. The full stock KVM acceptance requirement remains open.
- A strict read-only SSH audit at 20:11 UTC verified all three generic
  self-hosted runners. gh-runner1 and gh-runner3 were processing identified
  GitHub jobs. gh-runner2 had cleanly completed the OS build, restarted its
  one-shot listener, skipped GC below its threshold, connected, and accepted
  another job within eleven seconds. All three services and Nix daemons were
  active, their cgroups populated, and disk, inode, memory and shared-memory
  headroom remained ample; no OOM, restart loop, GC or admission blocker was
  observed. The exact-head vpsf-status integration job 152677309346 subsequently
  ran on gh-runner3 and passed. The vpsAdminOS dependent test acquired
  gh-runner1 and later failed its test step after normal runner execution and
  cleanup. No runner mutation is indicated.
- The corrected-provider networking preflight selects K `e02a187` and OS
  `37d43a5a` while preserving Linux 6.12.121, initrd, modules, LXC, ruby-lxc,
  services boot/config and all nine networking examples. The candidate and
  packaged evaluator agree on fixture drv `h3yxdd9z…`; 7,842 of 7,860 recursive
  derivations are identical. The 18 changed identities are confined to the
  daemon/node1 userspace and fixture metadata. Both guests deliberately receive
  the same immutable provider source mount; services does not consume its two
  changed files. A separate immutable runner snapshot contains only the frozen
  flake files and the original byte-identical K extension under normal discovery.
  Preparation passed. Separate retained roots protect locator `mc7wr072…` and
  fixture `jm4q58cd…`. The signed plan built only the approved userspace and
  node1 fixture chain, with no kernel work. Native listing returned only
  `kb/kvm#networking`; installed `stop.rb` bytes match reviewed `37d43a5a`, and
  service/config attestation found no observer or diagnostic injection. The
  offline launch plan is empty. Frozen launcher `acca27e4…` rechecks those
  identities, capacity, ports and the UDP lock. Fresh registration checks passed
  with state absent, a zero-byte offline plan and all fixture ports free. The
  lead released one frozen networking attempt. Operation
  `d04fe1a2-31b7-4a44-93ac-8515a0ad4bb8` has not received a monitor
  acknowledgement; its command and state remain absent. Read-only recovery
  inspection confirms that the ID has only a lock and that an older
  cancelled-unsent operation consumes the one watcher slot. The monitor's
  current admission path also prevents lead by-ID status and cancellation in
  this state. `2026-12-16-native-monitor-recovery` rebased durable summaries,
  by-ID status/cancel, pre-launch intent fencing and slot release as `996e345b`.
  The original regression failed before the change and focused Go checks passed
  afterward. Follow-up commits `90499b5b` and `4a404a35` repair repeat archival
  and revival navigation. Configuration pin `9646d33e` and workspace pin
  `08e8d32d6` are published. Reviewer0's mandatory high-risk review of
  `a6d1257d..4a404a35` found a Blocking owner-scope defect in absent-ID
  cancellation and an Important lost-response defect in pre-journal Revive
  Retry recovery. No replacement or direct launch is permitted until both
  owning fixes, focused verification, affected-lane follow-up and rollout are
  complete. The recovery owner folded the cancellation fix into `c9a0051d`
  and repinned `9dc522b1` as `a1883465` and `5c90e89d3`; those heads remain
  held because the Important browser defect is unchanged. Architect0's exact
  mocked-browser control proved that omitted/false `journalExpected` performs
  no status read and never reloads after the server has accepted the Retry.
  The resulting private two-file patch `dd028d31…` is complete. Its base red
  cases failed as intended and the patched browser suite passed all 64 tests;
  no peer ref, pin or runtime changed. Owner incorporation, commit, affected-
  lane review, corrected pins and rollout remain required. The owner has since
  incorporated the correction as `27fb1af1`, with pins `eb415222` and
  `dc1d43f4`. Mandatory follow-up found no findings, exact-head CI
  `49751856448/1` passed, and the final composed host/package plus all 14 native
  cases passed. Integration, activation and live recovery verification remain
  open; `d04fe1a2…` must not be queried through the old installed runtime.
  The separate full stock five-script/17-example acceptance
  brief is recorded and remains conditional on a successful focused run.
- The resumed source trace rules out the earlier autostart-drain boundary.
  The duplicate notice is routed through an external forced helper before
  native STOP; the minimal correction removes that second attach while
  preserving the public explicit-kill notice through the existing wall
  command. No kernel, LXC, ruby-lxc or timeout change is in scope.
- The corrected-port smoke's exact verifier exited 0 at 19:16:40 UTC
  and wrote a completed immutable runtime-smoke receipt with 54
  assertions. It covered guest attestation, member access, lease
  contention and reacquisition, complete ordinary stop and same-artifact
  resume with both disk sentinels. An independent workspace profile
  selection superseded the old session command while the read-only
  observer was running. The observer stopped with exit 4. The verifier
  was unaffected. The lead used the selected session command in a
  separate private copy of the same public teardown procedure. It
  proved exact stopped instance/run, complete process exit and claim
  absence. Session service 76fd27b7 was retired at 19:18:04 UTC.
  An independent lock reacquire proved the owned UDP 21249 guard
  released. No local smoke process or live guest remains. Both run
  descriptors bind artifact 4bc524ef, under original run 586b9f2e and
  resumed run 7716697d. The private completed receipt SHA-256 is
  `f05fbc010709c06712a08c12f8360031b4c0bea96ab5ccaf255aa02540f9b8b0`.
  The private final exit binding SHA-256 is
  `89fb808c945c3e4a8ec437df08d31768c79f2da0f9392898f79dd3895f911f7c`.
  Implementer3 independently reread both exact launch and process
  records, verified the continuity data and confirmed no listener,
  mount, claim, service or guard holder remained. The attempt's
  private raw receipts and stopped artifacts retain their roots for
  inspection. They have no live recovery dependency.
