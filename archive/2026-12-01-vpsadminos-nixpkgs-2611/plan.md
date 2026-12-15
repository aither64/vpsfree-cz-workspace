# vpsAdminOS port to nixpkgs 26.11

## Goal and scope

### Staging CI on 4150aa5a

Restore the normal success expectation for the Arch Linux Incus case now that Arch ships the cowsql fix. Preserve its CI selection, commands and assertions. Review the one-file test change and verify the result for that case. The upstream package versions and the original VM run belong in the [verification record](staging-daemon-check.md#successor-main-ci-on-staging-4150aa5a-14-december).

### Staging node port warning

Trace the Nixpkgs `libz` deprecation from the composed staging node to its owner. Fix the deprecated reference and verify both public node builds. Strengthen port acceptance so an obsolete Nixpkgs reference causes a visible failure even when ordinary Nix evaluation would succeed. Keep the check specific to verifying a port.

### Staging node build recovery

Reproduce the two staging node builds on CONFIG master `5241d352`, identify the selected OS and Nixpkgs for each, and correct the incompatible composition at its owner. Check the effect on other channels and the deployed kernel/livepatch identities. Review the committed fix and build both node systems and their rollback outputs through the operator’s public confctl flake attributes.

### Configuration repository porting guides

Write a maintainer's porting guide for each deployment repository. Refer upstream platform and application work to the existing vpsAdminOS and vpsAdmin guides. Each configuration guide must give its own release-note, channel update, module adaptation and targeted verification steps, including fixing warnings on successful builds and checking service behavior that a build does not exercise. Verify guidance without changing live pins or deploying.

### Put the new vpsAdmin WebUI host in automatic updates

Change the update policy of `cz.vpsfree/vpsadmin/int.vpsadmin-webui1` from
`manual-update` to `auto-update` in CONFIG. Compare effective confctl metadata
and update selectors on the exact public machine. Keep its other tags and all
other machine policies. Publish the feature branch for review. The change
only alters how existing deployment commands select the machine and is
reversible by restoring its tag. This package has no system build, deployment
or default-branch integration.

### APU netboot order, 13 December

Brno and Prague share the APU module. Preserve both listener addresses and order the TFTP unit after the scripted network address service. Verify both generated unit sets, compile both host configurations, and exercise delayed-address success and provider failure in one isolated boot. Merge the reviewed fix into CONFIG master after verification.

### WebUI1 and the vpsAdmin porting guide, 13 December

Change WebUI1's update tag, check membership in both deployment selectors, then merge the reviewed configuration. Revise the vpsAdmin guide so every port checks NixOS and Nixpkgs release notes, updates affected modules and configuration, and resolves port-related warnings. Show the revised guide before integration.

### NixOS nodectld startup and deployment checks, 13 December

A separate vpsAdmin porting guide will cover the standalone OS pin and verification of caller-overridden packages, using vpsAdminOS’s guide as a reference. The operator asked to prioritize merging the incident fix. Implementer3 owns documentation independently of both incident branches.

Correct the package consumed by the NixOS service and CLI. Exercise both entry points in the ns0 configuration and verify the actual command used for deployment health checks catches an unavailable daemon. Check applicability across nodectld hosts and preserve compatibility with host-selected OS inputs.

### RabbitMQ 4.3.8 overlay, 13 December

Enable a local package overlay in the shared configuration for the three RabbitMQ brokers. Use the official 4.3.8 source while Nixpkgs supplies an older server. At 4.3.8 or newer the upstream package passes through. Verify the actual host selections, package and three host builds before publication.

### Current delivery, 12 December — default branches and deployed livepatch identities

Track `NixOS/nixpkgs` branch `nixos-26.11` in the vpsAdminOS host and stable
guest inputs and in CONFIG's `nixos-stable` channel. The upstream head observed
on 12 December at 16:55 UTC was `66c57d8321982360dbdfea29dc7815778ae28b97`.
Keep the separate package-set pins defining the deployed staging kernels.

Prepare the OS, provider and configuration feature branches for merge on their current default branches. The livepatch baseline for the 26.11 userspace port is the existing supported kernel build from OS staging. Remove the earlier feature branch's kernel revisions and self-input, and document the compatibility rule for future ports. Verify the public livepatch products against staging and exercise the applicable older-boot transition. Keep the provider's incoming dependency updates, then update configuration to the verified OS and provider feature revisions. Review and publish the resulting feature branches. Default-branch integration awaits explicit direction.

[Current design and acceptance criteria](design.md) · [Branch status and results](state.md)

### Previous delivery, 12 December

Prepare the vpsAdminOS, vpsAdmin and configuration feature branches for merging
on their respective defaults. Preserve existing livepatch module identities.
The provider branch at `599ed2c7` has completed review, publication and CI.

The fixed OS preparation target is `77862890`. It includes the unstable guest
pin from `7281c006` and packaged Ruby updates to JSON 3.3.0 and io-console
0.9.6. Preserve those upstream versions and the feature's local 26.11 gems.
Validate the rebased OS against its published predecessor, including
the effective livepatch identities and the baseline and final guest selections.
The full native workflow passed at published OS head `454e37c4`.
The configuration's staged OS and provider pins were built and published at
`d422615c`. OS staging still matches the reviewed base. The provider and
configuration defaults subsequently advanced to `b674907b` and `b6f0f6d1`.
Preserve the tested feature revisions under the fixed-target plan. At
integration, reconcile the provider's dependency updates first, then carry
its verified successor into the configuration alongside the incoming
devWorkspace updates. Default-branch integration requires explicit direction.

[Current design and acceptance criteria](design.md) · [Branch status and results](state.md)

### Earlier delivery decisions

Current user direction (2026-12-05, after19cca CI): investigate, find root causes
and fix both failures. Main CI has one failed tracing/perf callgraph case;
livepatch capture fails compiling retainedLinux6.12.48's stackleak GCC plugin.
Architect0 coordinates independent owner2 perf and owner6 compiler packages.
Use existing failed-run/native artifact evidence first; retain assertions and
security functionality. Scope checks to the actual changed boundaries and avoid
repeating full campaigns for unchanged passing components. Final composition,
review and feature publication follow concrete fixes; no staging integration,
deployment or unrelated provider/CONFIG/image-builder work is inferred.

Current user direction (2026-12-05): resume the retained vpsAdminOS host26.11
port, rebase it onto current staging, and reconcile changes. This supersedes
parking of the OS source for the rebase/reconciliation package. Preserve
current upstream behavior and the intended26.11 host input, including the
separate guest inputs and four changes already delivered to staging. Architect0
owns the brief; implementer2 owns the exclusive final-worktree replay and
focused checks. Preserve exact prior heads/evidence, review material conflict
resolutions, and report unfinished qualification separately. Related provider
and CONFIG branches remain unchanged; no production deployment or host-port
staging integration is authorized by this rebase request. The image-builder
incident remains assigned to its new session.

Latest correction request (2026-12-04): replace the tiny static 32-bit C sysinfo
probe so native tests no longer need its specialized musl GCC/binutils chain.
The user suggests Go or Rust; prefer the smallest proven compatible option,
starting with standard-library Go and CGO disabled. Preserve real 32-bit syscall
coverage and all existing test assertions. Keep this isolated from the accepted
container and selector deliveries; defer broader cache-publication changes.

Current additional priority (2026-12-04): the requested preparation root-cause
investigation is complete. Exact producer logs and dependency/cache evidence
establish costly uncached test prerequisites and the full-batch preparation
barrier. See design.md for the bounded conclusion and recommended prepared-closure
publication; old compiler identities and every extra elapsed minute remain
unproved. The separate helper replacement is now committed at 5032301; no cache
publication change has been launched.
Preserve the progressing CI run and its sole observer. This does not reopen the
parked host/provider/CONFIG port or expand the two existing staging approvals.

Latest user steering (2026-12-04): "I'm wondering if we can merge support for
nixos-26.11 containers first and hold on porting vpsadminos itself. i'd like to
be able to build the container images, so that users could use them."
Prioritize an independently deliverable container-support change. Architect0
owns bounded source/dependency assessment of the existing guest patch641b1cfc,
the actual image-build path and any strictly necessary builder/CONFIG pieces.
Prepare the smallest source branch and faithful build/boot verification brief;
keep source integration, image production and image publication distinct.
The extracted change is additive: explicit numbered26.11 normal and impermanent
producers with their own exact guest input; existing generic/stable guest aliases,
older producers and repository tags stay outside this delivery. The earlier
full-port retirement/promotion changes are not part of this source split.
Broader host-port, perf/watchdog/livepatch work and the provider CI-check package
are parked at their current joined/staged boundaries. Preserve all final and
intermediate branches/worktrees, evidence and roots. No host/provider/CONFIG
repin, deployment or full-branch integration follows from this prioritization.
The user subsequently answered "Merge into staging" to the explicit
container-only integration question. After final review and image tests pass,
integrate that verified vpsAdminOS branch into staging by the ordinary
fast-forward procedure. This approval excludes the parked host port and image
publication.

The user also requested a simpler correction for unnecessary livepatch CI.
The accepted follow-up keeps the guest implementation in one owning file and
adds only its exact path exemption. Every flake declaration, lock and shared
binding change remains conservative; both content comparators were removed.
After seeing that simplification, the user said "better, this can be merged if
it works", authorizing this verified follow-up's vpsAdminOS staging integration.
Public template paths and container module aliases must remain unchanged;
existing selector, export, six-template and alias assertions cover that contract.
Deliver the container branch first; keep the follow-up's publication/CI scope
explicit. This adds no host-port, CONFIG, provider, deployment or image-publication
authority.

Runtime verification uses the published feature's existing image CI. Architect
source comparison establishes the same default configuration, factory and
assertions as the planned local pair; accept actual successful named26.11 and
26.11-impermanence cases at the reviewed head/run/attempt, including normal final
status and cleanup. Do not duplicate the local VM/setup-cost campaign or infer
success from selection/aggregate status. Observe the existing eight-image,
main-CI, RSpec and canonical-qualification fanout without trigger changes.

Earlier user steering (2026-12-04): rebase branches that have fallen behind their
defaults. Apply to the three final delivery worktrees, preserving old heads and
exact historical verification: owner2 rebases vpsadminos-final onto fresh staging;
owner5 rebases vpsadmin and vpsfree-cz-configuration onto fresh master as needed.
This explicitly supersedes earlier selected-base/no-rebase dispositions, not
the prohibition on default integration or deployment. Review changed patches and
inputs before transferring verification or repinning consumers. No intermediate
worktree refresh is requested. User also asks for the rationale of CONFIG strict
reverse-path filtering and a complete OS change/scope explanation, especially
livepatch changes. Owner5 owns the firewall fact check; retained reviewer0 owns
the user-requested independent scope/rationale assessment on preserved5b9.

User direction (2026-12-04): investigate and fix the vpsAdminOS CI failures.
This resumes the exact main-CI perf recording failure, watchdog dispatch timeout
and preparation/shared-deadline problem; other broad host/livepatch work remains
parked unless directly necessary. The user explicitly requires delegated
investigation. Architect0 owns synthesis/design, implementer2 owns perf, and
implementer6 owns watchdog/preparation. Lead owns coordination, acceptance,
review and verification admission. Use the existing final worktree and preserve
the externally consumed OS02d/CONFIG8760 boundary; no default integration,
deployment or automatic downstream repin is authorized. The three tests cut off
by the previous timeout remain incomplete rather than presumed failed.

Immediate priority (user direction, 2026-12-03): ship NixOS 26.11 container
templates. Prepare and publish a `vpsfree-cz-configuration` feature branch moving
`nixos-stable` to released `nixos-26.11`, port affected configuration and build
the `cz.vpsfree/machines/build` deployment candidate. The user will deploy
`build.vpsfree.cz` from that branch and then build the images. We do not deploy,
merge to master or publish images as part of this package.

Keep the completed vpsAdminOS port and evidence on
`2026-12-01-vpsadminos-nixpkgs-2611-final` in `vpsadminos-final`. Further host
input refresh, H runtime and K livepatch qualification are parked; they are not
builder prerequisites without a concrete dependency. Earlier work from
`2026-11-22-vpsadminos-nixpkgs-2611` remains read-only reference.

Additional user direction: read the official NixOS 26.11 release notes and make
applicable changes in both vpsAdminOS and vpsfree-cz-configuration. Architect0
owns the complete notes/applicability assessment; implementers make justified
source fixes. Reuse changes already present in the port. Configuration delivery
remains first and this does not automatically restart broad H/K qualification.
The user explicitly includes the separate nixpkgs 26.11 release notes and sets
the support policy to current stable only (now 26.11). Remove compatibility
branches introduced solely for 26.05 and state this policy in the existing
porting guide. Keep persisted-state defaults and historical evidence accurate.

## Approach and ownership

User follow-up (2026-12-04): update vpsAdminOS PORTING.md so every nixpkgs port
preserves the outgoing release on a published `vpsadminos-<release>` branch,
for example `vpsadminos-26.05`, for possible backports. Scope is the reusable
porting instructions; no maintenance branch creation or downstream repin is
part of this edit. Implementer2 owns the single-file edit/hooks/append commit
under the lead's bounded brief45d792d6; retained general-lane review precedes
normal feature publication. Keep the externally consumed02d code ancestor intact.

The retained Full team has architect0, implementer0 through implementer6,
reviewer0 and observer0. Preserve their saved settings. architect0 owns prior-work
assessment, compatibility analysis, design and verification planning, recorded
in [design.md](design.md). Implementers own released complete packages, including
source, documentation, checks, commits, evidence and fixes. The lead owns scope,
acceptance, tracking, approvals and resource coordination.

For the configuration delivery, implementer5 owns channel/source changes,
hooks, commits and review fixes; implementer6 owns disjoint read-only validation,
monitored-check preparation and result consumption. Architect0's sufficient
builder-first brief is recorded in [design.md](design.md). Use normal confctl
channel commands and preserve unrelated channels, persistent state defaults,
network/storage configuration and image-service semantics. Evaluate actual
stable consumers, review the complete committed series, then build the exact
builder target. Broader fleet realization is not part of this delivery.

The actual 26.11 evaluation exposed a necessary vpsAdmin module dependency:
the selected shared module declares removed `services.varnish` options. Owner5
also owns its narrow Vinyl Cache port and existing fixtures/documentation, under
the sufficient brief in design.md. Preserve the public options, VCL, socket and
rollback behavior. Use an isolated branch from selected991c; newer master89d6
leaves this module unchanged and brings unrelated application work. This branch
supports the actual CONFIG26.11/ddb consumer, not vpsAdmin's retained26.05 root.
Owner6 verifies affected consumers and explicit evaluation-source prerequisites;
final independent review precedes scoped builder/utils/proxy/native checks.

First establish prior provenance and current upstream state, then release safely
independent implementation packages. Reuse earlier work only when its rationale
and current compatibility remain valid. Keep all source-session resources intact.

## Compatibility and deployment

Assess Nix module/package API changes, runtime dependencies, kernel/ZFS/LXC,
persisted state, rolling upgrades, mixed versions and rollback. Avoid unrelated
upgrades. A port does not authorize default-branch integration or production
activation; prepare and publish feature branches, review and verify them first.
No merge, production rollout or session lifecycle action is currently approved.

## Documentation

Developers and operators need supported input versions, consequential port
choices and any changed upgrade/recovery constraints in vpsAdminOS's existing
documentation. Keep exact revisions, temporary failures and test evidence here.
Use the documentation skill and reconcile the documentation before final review.

## Verification and delivery

The architect selects bounded quick checks and longer integration checks based
on the affected interfaces and repository guidance. Commit intended changes and
pass quick checks before independent final review; run long integration checks
after review. Observe long/uncertain operations through the monitoring skill.
Stop unexpected local kernel builds and diagnose cache/provenance first.
Inspect and consolidate obsolete unapplied branch history, preserve supported
state paths and obtain independent whole-history/migration conclusions.
Publish the final feature branch and report exact evidence and remaining limits.

## Fresh baseline decision

The final-history fetch found staging `c02023fb91aca5dcf098b67ebe43861c23d53bde`,
six commits beyond our initial base. Accept its five retained 6.12.113 livepatch
members as upstream baseline, preserving their bytes and release status. The
architect released source-preserving equivalent replay; R owns its exclusive
execution and proof. This adds final configured/catalog/lineage checks and a
post-review five-producer capture with tip .5 qualification, while retaining
source/compiler evidence only for exactly equivalent inputs. See the bounded
staging-refresh brief in [design.md](design.md). No new numbered release,
qualification promotion, deployment or default integration is authorized.
