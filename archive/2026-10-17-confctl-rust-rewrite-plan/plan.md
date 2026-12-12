# 2026-10-17-confctl-rust-rewrite-plan

## Proposed next phase: current master and Ruby-free ordinary tooling — 2026-11-15

**Implementation authorized, 2026-11-15:** user said “proceed with implementation”.
The accepted scope and targets are unchanged. Owner0's package A is released;
owner1's B/C and owner2's D follow the rebased base. This supersedes planning-only
restrictions, without authorizing default integration, deployment or lifecycle work.

Preserve clean product64b7
and supported sitefe928, then rebase the 67-commit rewrite from cc40679 onto
current masterff5e017 after approval, recording old/new lineage and retaining
supported refs. Earlier first66/no68 TUI rules do not prevent this real rebase.
Only one upstream production behavior remains to port: guarded commit messages
must describe selected logical inputs while ancestry checks still cover the full
graph. Temporary-file commit messages and the earlier ancestry work already exist;
native Rust packaging supersedes Ruby startup handling.

The user selected Ruby-free confctl source, development tools and ordinary CI,
and clarified: “the integration tests built on vpsadminos test-framework should
remain as they are, except of course ported to use confctl in rust”. Keep that
runner, VM DSL/extensions and both active legacy helper comparison fixtures.
Retire other executable Ruby oracles/original archives only after frozen-data
replay and Rust assertions preserve coverage. Keep JSON and provenance. Remove
confctl-owned tools-mode Bundler bootstrap; configuration-owned Ruby tooling must
move into its own shell composition before adopting the new provider pin.

Keep the existing Bash Git hook, add its missing tracked-Nix formatting CI gate,
and preserve Rust/native/package/cache checks and the push/daily06:45UTC workflows.
Update rustix to1.1.6 and tokio to1.54.1 through the lock; explicitly update nix
to0.32.0, vpsadmin-client to0.2.0 and exact async-compression to0.4.52 with FHCRC
regressions. Keep exact reqwest0.13.5, Rust1.95 and the public/VM input split.

Owner0: serial rebase then input-message port. Owner1: ordinary Ruby retirement,
shell migration contract, hooks/CI. Owner2: dependency refresh and owning tests;
shared test files are serialized. One coherent quick batch and committed final
history/compatibility review precede default/exact-head hosted package/cache
qualification. Consumer shell adaptation precedes one final supported pin and
paired checks. No merge, host deployment, VM campaign or lifecycle work is implied.
The executable scope, file boundaries, checks and recovery are in
[design.md](design.md#planned-master-rebase-and-ruby-free-ordinary-tooling--2026-11-15).

## Goal

Current extension, 2026-10-25: user accepted the shared TUI repair plan and directed
implementation. Restore compact original-style header/horizontal separators,
full usable log path and human time; expose safe command starts, conditional
human source attribution and separate build/fetch/combined activity bars. Separate
live activity from required output to remove raw replay, add incremental painting
and bounded refreshes without losing plain bytes, logs, cancellation or terminal
ownership. Existing log retention remains. Architect records precise interfaces,
two implementers own independent packages; normal focused checks/commit/independent
review precede default/package/visible fixture qualification and refreshed test pin.
No new framework/dependency/VM/host/default integration or lifecycle work.

Final implementation status, 2026-10-25: product09e248e uses the registry SDK and
ports the accepted upstream behavior. It is independently reviewed, locally
qualified (default/public package/installed checks), hosted Rust+x86+ARM green and
published as a feature. Configuration76f70b0 includes current defaultb167 updates,
unchanged typed migration plus one generated09e pin; paired review, guarded
settings/actual shell package identity and feature publication passed. The clean
test worktree and qualified executable are recorded first in state.md. No default
integration, production deployment or lifecycle operation is included.

Current plan revision, 2026-10-25: registry publication is VERIFIED. crates.io and
its sparse index list non-yanked vpsadmin-client0.1.0/Rust1.95; downloaded registry
archive matches SHA2562099d96e698e23912879cc15a32097c920f0db96976c2bee671a5ce2239777d0
and contains generated runtime (VCS b6f84679d33ff041388535dcf4dc060aeb0d1b9d).
Remove the previous registry-availability/release-workflow prerequisite. Use normal
registry dependency vpsadmin-client="0.1.0" plus committed Cargo.lock; no Git/path
fallback/client modifications/republication. API7 known-TOTP/reset-password scope
was explicitly selected by user, unknown steps fail clearly; minimumRust1.95 accepted.
Two implementation units remain: thin SDK adapter replacing customwire/authdiscovery
while preserving gen-data outputs/prompts/cancel/expiry/redaction, and Rustbehavior
ports of upstream55071776/822c0e35 (defaultstill822c0e35 onfreshSSHread): forward-only
root/channel/machine updates, check-update, full-revisionJSON, completefollowsgraph,
transactionpreservation/exit0,3,1, sharedfullGitmirrorlocking/ancestry and callerhook
environment regression. Ordinary focusedchecks+committedindependentreview before
default/package/smoke checks, no newVMmatrix. Publishfeature then update usertest
configurationworktree throughsupportedpincommand/affectedreview+selectioncheck.
The user authorized implementation on 2026-10-25. Owner0 implements the SDK adapter;
owner1 ports upstream input/startup behavior. Default integration and deployment
remain separately gated.
The user also selected including current configuration default-branch updates with
the final Rust pin in the test worktree. Owner2 will assess fresh upstream overlap
and preserve user changes before that later site package.

Implementation authorized on 2026-10-18 by "Excellent, implement the plan."
Execute the accepted no-extension Rust design across confctl and the site
configuration, including verification and branch publication. Master integration
and production deployment require separate explicit direction.

Completion resumed by the user's "well then proceed until completion" on
2026-10-21. Root directs ordinary supported Nix-daemon development checks with
the repository's locked inputs, including normal dependency/source acquisition
needed by those checks. The unsuccessful isolated direct-store method is dropped;
it is not a prerequisite for the replacement. No new store/daemon, privilege or
host configuration change, GC/profile action, pin/lock override or protected old
operation change is included. Architects provide short executable packages;
implementers diagnose and fix actual failures. Finish source/default replacement,
site migration preparation, qualified checks, final review and feature publication
before the separate explicit default-branch integration/deployment gates.

2026-10-22 qualification refinement: reviewed/published product9d passed final
MSRV, local public package and hosted ordinary/x86/ARM checks. Its four-suite VM
attempt failed while building a different target-pkgs package: two GC fixture
spawns returned ETXTBSY before the initial deployment baseline. Preserve that
failure and the three unrun suites; a later successful same-drv realization is
separate evidence. Architect0 owns the bounded shared-fixture repair/history
brief before implementer source changes. Commit and check any repair, reconcile
history and run affected independent review before long qualification. Site A1
README correction is root-verified at0c3badc; two read-only settings/shell-selection
evaluations can proceed at provider9d, but publication/readiness and any revised
paired pin remain held for product qualification and explicit root disposition.

The bounded fixture repair is now committed3160990 (distinct60th, protected39
unchanged), focused checks passed, complete60 inventory verified and independent
HIGH/all4 source/history/migration review accepted with no findings. Root released
exact316 MSRV and existing public-package checks, then the actual target-pkgs
wrapper prerequisite from the accepted design. Guests and further publication
stay held until those gates pass; no earlier source result is relabelled.
Those exact316 gates have now passed: MSRV, public package and separately built
target prerequisite each accepted. Root released one fresh four-suite VM run,
serial exact9d-lease feature publication/hosted observation and the existing short
confined UI demo. Site final-pin publication and default integration/deployment
remain separate; no VM or new hosted result is assumed from this release.
Hosted316 checks subsequently passed, but the fresh VM run failed one saved-
generation numeric-offset copy case (auto_rollback5/0, deploy/flakes22/1;
both carrier suites unrun). All owned actors exited normally. Preserve the
failed result; architect0 traces committed source and completed evidence before
any remedy/retry. Missing local store-path cause remains unknown. Final site
pin/adoption stays held while this qualification boundary is unresolved.
The bounded source trace confirms correct local second-newest selection and the
same copy contract as Ruby; no product/fixture remedy is established. Owner1 is
checking already retained lifetime/root evidence. If absent, only finite test
diagnostics at B publication, after C and before -1 are authorized, with quick
checks/commit/affected review before any focused native observation. No root
repair, rebuild fallback, skipped assertion or blind retry is authorized.
The diagnostic-only unit is now committedde698c0 (61st, first60 exact), source-
checked with normal hooks, and assigned affected independent review with the
complete61 inventory. It records three owned link/validity checkpoints; it is
not a product remedy. Focused native observation remains unreleased until review.
Review completed without findings; root acceptance then found the diagnostic's
missing rawUSER fallback compared with the existing login contract. Launch was
held before any watcher/Nix/native operation. Only that branch is being corrected
within diagnostic61, with normal hooks and direct narrow-fix inspection before
the exact corrected-source observation is released.
The one-line fallback correction is root-verified at60fb38d (same diagnostic61,
author/message/first60 preserved); old review remains bound tode698 with explicit
direct correction record. Root released one fresh deploy/flakes observation on
corrected source only. No product remedy, historical cause or pass is inferred.

2026-10-19 user correction: keep this proportionate to the roughly8k-line Ruby
application. Resume small functional implementation units and standard repository
fmt/check/tests/fixes/review. Stop expanding custom verification launchers,
ownership machinery, evidence packages and release ceremony. Preserve existing
held invocation/snapshot without changing it; its historical evidence does not
dictate the development workflow for the remaining product work.

In  session 2026-10-09-evaluate-confctl-rewrite-language, we are rewriting confctl to golang.

I'd like to rewrite it to rust instead. what I'm interested in:

- CLI commands must have the same meaning/result
- TUI should be similar, doesn't have to be exact. But preserve the live view, progress bars, colors and formatting.
- Use maintained dependencies where appropriate, e.g. terminal handling, progress bars, etc.
- Suggest a solution for user extensions, such as are in vpsfree-cz-configuration
- Use idiomatic rust, follow best practices. I choose rust for its robust type system, memory safety, etc.
- github workflows for running tests / code formatting
- I like the operation elapsed time improvement we're making in the golang version, that can be adopted

I'd like you to go over the project and create a plan to reimplement confctl and replace user scripts in vpsfree-cz-configuration with the new solution. Ruby code will be replaced with the new rust version.

## Affected repositories

- `confctl`: Rust replacement of the Ruby runtime/helpers, compatible CLI and
  Nix/state interfaces, live presentation/timing, tests, packaging and workflows.
- `vpsfree-cz-configuration`: typed built-in feature settings, removal of the
  two scripts and compatible feature pin; preserve unrelated service Ruby.
- This workspace: coordination/design/evidence records only. Earlier Go session
  remains read-only context. Project default-branch integration and production
  operations require explicit direction.

## Approach

2026-10-18 revision: use built-in runtime-kernel collection and netboot
inventory generation with opt-in typed Nix settings. Remove the proposed generic
extension framework, wire protocol, SDK and separate site executable. Architect0
completed and lead accepted the revised design; source inventories retain
historical observations and explicitly superseded mechanism recommendations.

The completed [design](design.md) is the implementation plan. Its recommended
sequence is:

1. Capture executable Ruby compatibility fixtures for all 29 core command
   actions, site commands/hooks and four helpers (M0).
2. Establish Rust command/domain types, supervised processes, events, timing and
   typed settings for built-in kernel/netboot features (M1).
3. Port Nix/input/state adapters, live presentation and the built-in features using
   independent file packages (M2).
4. Complete operations, remote helpers and vpsAdmin data generation (M3).
5. Switch packaging, documentation and GitHub format/lint/test workflows (M4).
6. Complete differential, PTY, mixed-version, VM and operator acceptance before
   preparing cutover with a retained rollback environment (M5).

2026-10-20 M4 staging decision: begin with the accepted additive source package
in design.md13515–13709. Implementer1 owns the opt-in Rust package, helper wrapper/
producer pairing, shell selectors, manuals/docs and ordinary hosted Rust CI.
Implementer3 owns disjoint fixture-tool portability needed for Ubuntu, from the
same reviewed source base. Preserve the current Ruby package/default and legacy
workflows in this stage. Full replacement, automatic reference generation and
Ruby build-tool removal remain later M4 work; this stage does not cancel them.
Source preparation and local focused checks do not establish native package,
closure, hosted-runner, site or M5 acceptance and do not authorize default switch,
pin updates, site script removal, integration or deployment.

Publication-trigger staging update: root accepts design13711–13812's separate
CI scheduling decision. The legacy self-hosted native job will run automatically
only for default-branch pushes under its existing path filters, with deliberate
manual dispatch retained for feature qualification. This includes Ruby feature
branches and tags; their hosted checks remain automatic. A guarded source tip
must be reviewed before any push, and older refs retain their old workflow.
Future authorized hosted RSpec may install Nix/gems and use temporary input/lock/
cache fixtures on disposable GitHub runners. This is separate from unresolved
local Ruby prerequisites and does not authorize local acquisition/Nix, self-hosted
GC/VM work, site operations or waiving required prepublication checks.

Separate local prerequisite step after guard acceptance: root authorizes exact
locked Ruby gem installation into a private cache and the required Ruby checks.
Full RSpec first needs a source audit of actual native calls; permitted real Nix
effects are offline local Git-flake lock/update/cache fixtures in an owned root,
with substitution/builders/realization/import-from-derivation disabled. No pin,
lock, global tool or source change, blocked devshell retry, site/host/GC/profile
operation or native qualification campaign is included. This resolves concrete
test prerequisites prospectively; prior blocked preflight remains unexecuted.

The design defines dependencies, file boundaries and acceptance checks per
package. It recommends Tokio, Ratatui/Crossterm, clap, Serde and thiserror, with
toolchain/MSRV/license and inline-terminal validation before locking versions.

Architect-owned Rust design is informed by two completed source inventories.
The execution brief at the top of design.md defines shared APIs and file owners;
the current backlog/check outcomes live in state.md. Keep exact source revisions
and distinguish coded, locally checked, reviewed and deployed behavior.

| Owner | Result | Acceptance | Dependencies/checks |
| --- | --- | --- | --- |
| implementer0 | `inventory-confctl.md` | Commands, observable results, TUI, Go elapsed-time semantics, tests and packaging anchored to sources | Read-only source inspection |
| implementer1 | `inventory-extensions.md` | Every site Ruby script mapped to behavior and migration requirements; historical mechanism proposals superseded | Read-only configuration and confctl inspection |
| architect0 | `design.md` | Idiomatic Rust architecture, maintained crate candidates, built-in kernel/netboot features, migration, CI and milestones | Both inventories; source reconciliation |
| lead | Plan/state, acceptance inspection, portal handoff | All user requirements traceable to concrete design and next actions | Architect report and evidence |

The inventory/design packages above were completed in the planning phase.
Execution assignments now follow the state backlog and architect's current
brief; planning acceptance was not runtime verification.

## HaveAPI Rust generator question

The user asked whether a Rust client generator, analogous to HaveAPI's Go target
and vpsadmin-go-client, would be useful, while explicitly asking work to continue.
The accepted [bounded assessment](haveapi-rust-client-assessment.md) recommends
a separate HaveAPI Rust runtime and generated typed vpsAdmin client. The generator
can initially remain Ruby maintenance tooling. Confctl keeps its narrow adapter;
implementation in additional repositories remains a separate proposal. The two
confctl implementation packages continue in parallel.

## Decisions

- Rust replaces Ruby as the intended implementation language.
- User clarification, 2026-10-19: command acceptance is behavioral equivalence.
  Outputs need not be byte-for-byte identical; commands must preserve meaning,
  actions and effects. Presentation details may differ and improvements are
  allowed, with no degradation of function. The TUI is required, including live
  views and progress bars; preserve the originally requested color/formatting
  capabilities. Architect0 will reconcile differential and PTY acceptance with
  this direction and identify concrete remaining implementation packages.
  Source/evidence hashes identify reviewed artifacts; they do not impose
  byte-identical product output. Existing raw observations remain historical.
- CLI command meaning and result are compatibility requirements. Terminal
  appearance can change while retaining live output, progress, color and format.
- Adopt the useful Go elapsed-time behavior after documenting its exact contract.
- User authorized implementation after planning. Use this session's branches
  and worktrees; leave the earlier Go initiative and its refs unchanged.
- Revised direction: no user extension support. Core owns kernel collection and
  netboot inventory generation as ordinary domain services, with typed settings
  for opt-in automatic stages and output paths. No generic task/hook DSL.
- Proposed settings: `confctl.runtimeKernels.{enable,stateFile,refreshBeforeDeploy}`
  and `confctl.netbootInventory.{enable,outputFile}`. Both features default off;
  enabled paths are explicit relative strings. Keep the existing files and
  `runtime-kernels update` command; other sites gain no default probes/writes.
- This removes extension infrastructure, not feature maintenance. New custom
  behavior requires an ordinary confctl feature or separate tooling. Site
  migration/rollback pairs the tool pin, settings and script removal/restoration.
- Site migration covers `scripts/discover_netbootable.rb` and
  `scripts/runtime_kernels.rb`. Preserve generated `cluster/netbootable.nix`,
  mutable `configs/node/kernels.json` and the latter's pre-build update ordering.
  Independent Ruby service/tooling in the configuration repository is outside
  the confctl runtime removal scope.
- Cooperating Rust mutations use a persistent private `.confctl/mutation.lock`;
  this additional file is an explicit fixture difference. One borrowed guard
  spans netboot source mutation, fresh evaluation and evaluated publication.
  Earlier writes persist on later failure. Concurrent Ruby/Rust mutation is
  unsupported because Ruby does not participate in this lock.
- DISCOVERY-01 intentionally adds one pure settings evaluation after successful
  core writes on `add`, `rename` and `rediscover`, even when netboot inventory is
  disabled. Fresh dynamic Nix enablement has no existing zero-child authority.
  Keep the same guard through discovery, enabled inventory and publication;
  reuse the first lazy invocation read plus the client's separate settings read.
  Settings failure now fails the command after its core effects, retaining
  those writes and the previous netboot output. No disabled-on-error fallback,
  stale policy, pre-write query or hidden cache. Old zero-child observations stay
  frozen; exact exception/dynamic-toggle/real-Nix/migration fixtures remain gates.
  This decision releases no mutating route yet.
- HTTPS-01 deliberately corrects Ruby's plaintext image request for https URLs.
  Rust honors the scheme with certificate verification; HTTP behavior and
  redirect rejection remain compatibility requirements. Detailed dependency
  and protocol acceptance gates belong to the design and owning helper tests.
- CARRIER-01 corrects the reproduced surplus-argument NameError in carrier-env:
  preserve `Too many arguments`, print intended usage and exit 1 without child
  or callback effects. Keep the raw Ruby defect and exact exception fixtures;
  other carrier behavior remains under the compatibility contract.
- KEXEC-01 passes load parameters directly to the fixed kexec executable as
  literal argv, preserving the joined parameter bytes and printed diagnostic.
  This deliberately removes Ruby shell expansion/retokenization for that branch;
  raw defect evidence and exact literal-argument checks remain separate.
- KEXEC-02 replaces the missing interactive default's NoMethodError with an
  explicit not-found diagnostic. Preserve its header, exit 1 and single index
  request; do not download images, execute children or choose a fallback machine.
- LOCK-JSON-01 changes only the observed corrupt-lock channel-list diagnostic
  to `invalid JSON in flake.lock at line {line} column {column}`, using structured
  serde coordinates without clamping or parser-message parsing. Retain locator,
  exit1, empty stdout, no children and all file effects; raw Ruby expectations
  remain unchanged. Wider syntax/coordinate parity remains unqualified. Integer
  mapping and ENOENT lock failures retain their exact observed Ruby primaries.
- Helper wrappers inject four fixed private package fields while preserving
  public argv. The later builder producer removes only its unused JSON `ruby`
  key when paired with the Rust wrapper; Rust accepts old and stripped JSON.
  Rollback restores the old Ruby wrapper with its old JSON. This private-format
  transition does not authorize an immediate default/package/site cutover.

## Compatibility and deployment

The design must cover persisted state and GC roots, CLI output and exit codes,
Nix evaluation/build interfaces, remote helpers and protocols, mixed-version
operation, site hook ordering and errors, deployment order and rollback. Record
inapplicable database/API/Terraform concerns explicitly. Avoid a fleet-wide
coordinated update unless evidence requires it. No deployment in this session.

## Documentation

- [Rust architecture and migration design](design.md): main implementation brief.
- [Core and Go behavior inventory](inventory-confctl.md): complete built-in route
  and option matrix, source anchors, timing and runtime verification gaps.
- [Site extension inventory](inventory-extensions.md): two-script migration map,
  ordering and state contracts, packaging and differential acceptance cases.

Readers are confctl developers and site operators. The session design is the
implementation brief; evidence inventories hold baseline source details.
Supported contracts and upgrade instructions belong in the owning repositories
with the implementation, not solely in these session notes.

## Testing plan

Run the design's focused unit/differential/process/feature checks while packages
are implemented. Keep raw oracle streams/effects and native exits. Broader
verification includes real PTY/cancellation, Nix/packages and mixed-version VM
checks. Complete intended changes, commit them and pass quick checks before
mandatory independent final review; long integration acceptance follows review.
Use a fresh policy watcher for long/uncertain verification or the documented
visible parent fallback when unavailable. Routine tracking/design updates alone
do not trigger review. GitHub workflows implement format/lint/test checks.


## Accepted package/cache and stable TUI follow-up — 2026-10-26

The user approved implementation of the final conversational plan. Confctl owns
its current NixOS stable nixpkgs pin and push/daily06:45UTC build/cache workflows;
no site-specific references, pin harvesting or configuration matrix. Independent
consumer pins often match, but cache misses remain normal supported behavior.
Ordinary CLI/helpers compile runtime artifacts only; full tests move to explicit
qualification in CI/release. Auto-rollback remains Rust with unchanged protocol.

The normal-screen live panel has a stable height from first paint, no reserved
top rows, aligned Building/Fetching/Total counts and truthful completion
percentages from structured Nix activity. Keep readable decoded live output and
unchanged plain streams/raw logs. Compact group labels show group/count rather
than all names. Preserve snapshots of each build group and each machine's settled
requested deployment inside a single invocation, without finalizing concurrent
work or retry rounds. User selected that granularity explicitly.

Architect owns recorded design; renderer owner0, package/CI owner1, process/Nix/
operation producers owner2 and runner/cache preflight owner3 have disjoint scopes.
Root owns coordination, prose, acceptance and serial Git release. Preserve all
64 existing reviewed/published/consumed product commits and old site402772 pair.
New independent units should be runtime+explicit qualification/stable pin,
cache automation, and coherent TUI producer/consumer behavior, subject review.

Reuse existing fixture/environment/test ownership, no new general framework or
crate split. Committed quick-checked final work gets independent whole-history
review before full qualification and cache publication/substitution evidence.
Update the supported test configuration pin only after qualified published
product, with normal hooks, paired review and actual selected identities. No
integration, production deployment or lifecycle permission follows.


### Approved follow-up: compact completion, waiting activity and Ruby colors

User requested implementation of the settled plan on2026-10-26. During evaluation
and unknown Nix counts, show honest animated indeterminate progress. On completion
retain compact actual bars, built generations and timing together without padded
live view or logtail. Restore only ConfCtl-owned Ruby semantic colors; native
child data remains on existing paths. Preserve task/ACK/cancellation/output/log
contracts. Product implementation, focused checks, committed affected independent
review, exact hosted/native/cache qualification, fresh-store substitution and
one refreshed configuration pin form this milestone. Current published08d/site330
remain recovery boundaries. No default integration or host deployment authorized.
Architect0 records design; implementer1 owns presentation/events, implementer0
owns producer/diagnostic sites, lead owns final visible documentation/coordination.


### Approved follow-up: retired estimates and smooth uncertain motion

User approved implementation on2026-10-26. Match Nix2.34.9 activity retirement:
retain observed completed/failed totals, remove stopped expected estimates and
running work, preserve other active owners' typed estimates. Never force done
on successful exit or stop. Preserve failed counts independently of percentage
validity. Smooth indeterminate motion using fractional blocks and adaptive~30Hz
only when visible,10Hz otherwise, reusing existing timer/painter. Keep liveSTDOUT /
bothTTY gate and redirection/plain/color contracts unchanged. Narrow parser and
presentation owners work independently, followed by one coherent quickbatch,
normal-hook owning67 fold preserving supportedf65e/site480, affected independent
review and exacthead hosted/cache/fresh-store/sitepin acceptance. No new dependency,
API/event, migration, frame-cache subsystem, host build or default integration.


### Approved follow-up: compact command spinner and scoped full build view

User approved implementation on2026-10-27 after rejecting fractional animation
and full-panel takeover for unrelated operations. Replace unknown bars/Preparing
with stationary ASCII spinner100ms; keep determinate'=' and truthful counters.
Full panel for typedBuild/Deploy and any explicit shared internalbuild (status
included), returning to prior mode before actual generation report. Else one
transient stderr line with safe native command; clear on completion/first visible
output and suppress for that child, private captures remain private. StderrTTY
allows compact activity with stdoutredirect; stderrredirect/TERM dumb/TTY0 disables
transient output. Preserve exact output bytes, partial lines, prompt/foreground
parking, cancellation/join/error/evidence ownership. Native unique CommandId and
Finished pair plus build-only Begin/End event use existing acknowledged consumer;
no new framework or output payload changes. Owner1 presentation/events/app; owner0
process/build; root docs. One combined quickbatch, preserve02c then owning67fold,
independent review/exact qualification/cache/freshstore/finalsitepin/publication.
No default integration, host/VM or lifecycle action.
