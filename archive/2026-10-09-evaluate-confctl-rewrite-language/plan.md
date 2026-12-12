# Complete confctl in Go: current planning scope

## Bounded local --prebuild comparison — authorized 2026-10-17

The user requests a small aitherdev test subset run with and without --prebuild,
including the comparison in final results and monitoring disk usage. Architect0
owns the exact producer/semantics/subset/cache-order/resource plan before running.
No whole-CI campaign, cache flush, global cleanup or application change is selected.
Run after the current installed acceptance so contention does not bias comparison;
record actual timing stages, order/warm-cache limitations and disk growth.
Initial available capacity is about116GiB/50.8million inodes, not a spending budget.

Architect0's [bounded comparison plan](prebuild-comparison-design.md) is prepared.
Execution requires a runner that actually implements `--prebuild`; the pinned
vpsadminos67fcc runner, installed wrapper/library and available canonical local
refs do not. The intended producer revision/path is requested from the user.
Do not substitute prewarming or mix producer versions between arms. The selected
candidate is exactly delivery_installed, four alternating samples with one guest
at a time, a 100 GiB starting reserve and 80 GiB cancellation floor.

## Invocation timing and stable row order — authorized 2026-10-17

The user accepted the progress polish, reported the running nix eval row moving
above completed rows, selected invocation/phase timing, and said "Implement the
plan." Per-path timers were explicitly dropped after discussing parallel Nix
activities. Preserve existing Nix argv, raw logs, captures and parsers.

Keep build rows ordered Building, Fetching, optional admitted nix build, nix eval.
Use one invocation clock from Main entry across all views/groups, with Started
and Elapsed in live headers. Report once to original stderr after results/errors,
resource joins and log cleanup, including failure/cancellation and redirected
operational output. Scope: build/status/deploy/health-check, noninteractive SSH,
test-connection and GC including generation rm/rotate. Exclude help/version,
parse/availability errors, data-only commands and interactive terminal handoffs.

Use monotonic elapsed durations, local RFC3339 start/end and millisecond final
durations. Time actual evaluation/build/copy/activation-profile/status-query/
reboot-wait/health/SSH/connection/GC work. Same-phase parallel/nested intervals
count once; prompts are separately measured reads. Independent work can overlap
prompts. Other is time outside the union of work and prompts; total is never a
sum of phase durations. Preserve prompt/input ownership, error precedence and
normal effects. No public SDK, dependencies, state/protocol or migration change.

Architect0 owns the exact design record; imp0 owns shared timing/Main/Engine/UI,
SSH/prompt helper and docs, with disjoint adapter owners assigned after design.
Root coordinates scoped checks, commits/history, mandatory independent review,
monitored acceptance and final core-only configuration adoption. No default
integration, production operation, deployment or session lifecycle action.

## Finish, phase and progress layout polish — authorized 2026-10-17

After the Ruby presentation correction, the user reported duplicated final
progress and build/fetch spinners during later evaluation, requested conditional
store-hash shortening and horizontal bar alignment, then said "Implement the
plan." Fixed choices: retain the final panel; keep full paths when they fit.
The exact accepted geometry, private command-stage seam and verification brief
are in [the progress polish design](tui-progress-polish-design.md).

Append only task rows omitted from the final viewport and a complete log locator
when clipping hides it. Mark successful build children complete before later
evaluation and show one reusable counter-free nix eval row with its target.
Align visible fields using bounded widths; abbreviate only overflowing canonical
store hashes to seven characters plus an ellipsis after actual detail allocation.
Preserve raw logs, ordinary text, execution/retry/error ownership, generation
ordering, input/prompt barriers and joined teardown. No public SDK/protocol,
dependency graph or persisted-format change; NO MIGRATIONS.

Architect0 owns design, imp0 shared UI/session/docs, imp1 build phase integration,
imp4 the existing installed helper/two cases; imp2/imp3 own necessary mechanical
padding assertions only. Root accepts prose, consolidates owning commits,
inventories complete history and requests independent final review after quicks.
Monitored actual held-build→held-eval PTYs, native/race/platform/products and
installed26 acceptance precede the final worktree handoff. Preserve cf257/5915
recovery sources and runtime data; retain SDK9a/site manifests/hashes when exact
binding permits reuse. Regenerate the final direct-core pin on current upstream,
rebuild registry/tools/shell/trust bindings, and return the configuration feature
worktree for another visual walkthrough. No default integration, deployment or
session lifecycle action is authorized.

Long acceptance exposed two unchanged verification fixtures with unsupported
read/signal scheduling assumptions. The bounded lead-owned
[fixture correction brief](verification-fixture-fix-brief.md) assigns two test
files to imp5, preserves all production code and existing outcome assertions,
and requires committed affected review plus fresh exact-head acceptance.
Original failed package/hosted receipts and passing local/ARM64 evidence remain
separate. No green retry substitutes for either correction.

Implementation, both final independent reviews and fresh full automated
acceptance are complete at cored9d22e5/configurationa2ed3abb. The final
configuration worktree is returned for the operator visual walkthrough; reload
the old development shell before testing. See the current state and
[evidence summary](evidence/tui-progress-polish-v2/final-acceptance-summary.json).
This remains an active, unmerged initiative.

## Ruby presentation parity correction — authorized 2026-10-17

User rejected the current visual baseline after trying `confctl build`: Ruby is
the preferred interface, and the rewrite must be at least as readable. Approved
plan restores all live views' colors/formatting and information hierarchy.
Print the complete build machine/input list once before the view, preserving
scrollback. Keep Command/Build group(machine count)/Full log as three persistent
lines, bordered Live view above progress bars and at least ten log rows at80x24.
Use confctl-owned emphasis/colors only; child output remains sanitized/plain.
Remove all observed-start/step explanatory labels from the UI without altering
counter or result semantics. Preserve controls, logs, error precedence and joins.

Architect0 owns the exact brief in design.md; retained implementers own their
existing areas. Root owns shared-hunk serialization, prose pass, ordinary hooks,
complete history/consolidation, independent committed review and later monitored
verification. Baseline core1882525/config90b5fce evidence remains historical.
Do not overwrite the operator worktree's runtime data. Rebuild final products,
publish the core feature, consolidate the sole generated configuration pin,
retain SDK9a and rebuild registry/shell/hooks before returning the final test
worktree. Automated success does not replace operator visual acceptance.
No migrations, default integration, release, deployment or session closure.

## Live operation TUI restoration — authorized 2026-10-16

The user reported the missing live build/copy/activation interface, directed an
inventory of all Ruby live-log operations, and approved "Implement the plan."
Preserve the concepts and operator visibility, not Ruby's exact appearance.
This supersedes the prior deferral of broader TUI work. Full operator readiness
is reopened; retained reviews/tests remain valid only for their recorded scope.

Architect0 owns the design/verification brief at the top of design.md. Restore
one reached common presentation owner using existing x/ansi/x/term/x/sys,
generalizing the working parallel SSH view. Cover all seven Ruby LogView sites:
build (including status/deploy), sequential and concurrent copy, activation,
standalone/deployment health, parallel SSH, and GC (including remove/rotate),
plus the separate reboot/wait spinner. Keep live raw logs with operation/host
context and truthful known/unknown progress. No new stdin/raw-mode owner;
suspend painting for existing prompts. Preserve effect sequencing, cancellation,
log bytes/retention, confirmations, state and SDK/protocol contracts.

Implementation ownership: imp0 shared renderer/Linux session/ordered tail and
SSH; imp1 build/status/deployBuild; imp3 copy/activation/reboot; imp2 health;
imp5 GC; imp4 packaging/downstream bindings. Shared source edits are serialized.
Root owns tracking, ordinary commits/hooks, complete history inventory, review
and verification selection. No unassigned source takeover by the lead.

Quick checks and ordinary commits precede independent final review. Real PTY
acceptance must observe live output/progress while local fixture children are
blocked on an explicit release barrier, covering every production adapter and
prompts/resize/signals/redirected output. Fresh Luna watchers own longer native,
race, platform/product/installed checks. No fleet/host/API operation is selected.
After verified core publication, generate only the final configuration core pin
and rebuild bindings; retain SDK9a and existing site manifest/vendor/proxy bytes
when their APIs/source/dependency graph remain unchanged. Preserve old pairs.
No migrations, default merge, release, deployment or session closure.

## Maintained dependency implementation — authorized

The user approved the implementation plan and instructed "Implement the plan."
Use new isolated follow-up worktrees; preserve the accepted b8/config375 trees.
Raise confctl's root-module minimum to Go1.26.0. Use x/ansi0.11.9,
x/term0.47.0 and x/sys0.49.0, then the regenerated public vpsAdmin client.
HaveAPI clients/go owns every generated-client API change: add compatible
CallContext and CallRaw(StatusCode, untouched Body) through templates/tests,
regenerate supported v7.0, review/publish and resolve the actual public module.
Replace confctl's dynamic description/validator/auth interpreter with generated
actions and finite raw data/auth adapters. Retain known MFA/reset/expiry,
null/exact-number/association data, ordered requests and partial-file effects.
Replace local Unicode/wrapping and raw terminal layouts with selected libraries,
retaining input/process ownership and live Nix logs with operation context.
One packaging owner serializes manifests, sums, ordinary vendor and offline-hook
proxy changes. After reviewed core publication, create a configuration follow-up
with one generated pin/SDK update and independently computed vendor/proxy hashes.
Quick checks/hooks/commits precede independent review, then longer native/PTY/
offline-hooks/site/installed acceptance. No default merge or production operation.
Retain compact evidence and promptly remove owned transient caches/images.
The design owner reconciles dependency-simplification-design.md and design.md
before source release. Generated-client license grant must be explicit before
adoption; generator gemspec is MIT but is not alone a generated-code grant.

## Finite license packaging correction

Architect0 inspected the concrete site MIT/SDK GPL packaging question and the
three delivered core products. Lead accepted exact existing-license copies in
four existing producers before final adoption, without changing code, grants,
source filters, registry contracts or dependencies. Fold core copies into their
actual owners2/14/17; preserve3bad publication/test/CI evidence and recovery ref.
Then resolve one actual new final public SDK and regenerate the configuration's
one direct pin and one functional adoption, preserving the selected default and
old accepted pairs. See the [accepted decision](evidence/configuration-dependency-adoption-root-v1/license-packaging-decision.md).
No general license audit or comprehensive compliance claim is selected; keep
exact public source/build-recipe references with final delivery. NO MIGRATIONS.

## Maintained dependency assessment (completed)

The user clarified that Ruby output was a best-effort compromise, not the UI
specification. Preserve live Nix build logs alongside operation progress/context.
Broader TUI improvements are later work; current priority remains reimplementation
and maintained-library reuse. Do not make exact Ruby presentation or a new UI
framework prerequisites for this follow-up.

Assess maintained libraries for API/auth, terminal primitives and Unicode layout
to reduce locally owned code. User specifically named vpsadmin-go-client and
TTY libraries, accepts maintained dependencies only, and questioned the copied
Unicode tables. Keep CLI and operational/state/permission contracts; presentation
may differ. Existing b8/config375 test worktrees stay intact while architect0
prepares the bounded proposal and implementer2 verifies client fit. Lead checks
upstream/transitive maintenance and integrates findings before release of changes.

## Delivery checkpoint

The selected Go delivery and configuration adoption are implemented, reviewed,
published and verified. Core `b8a8f4bc` and configuration `375b5a21` are ready,
awaiting explicit merge approval. Final installed acceptance passed24/24 with
no skips; package/shell/alert/T3 and native x86/ARM CI results are linked from
[state.md](state.md) and the [final handoff](delivery-final-handoff.md).
The original branches/SDK719 remain retained. No default merge, production
cutover or session closure is authorized. Earlier plans below retain their
historical scope; current decisions and results are summarized in state.

## Active delivery reset approved by the user

The user directed: keep CLI usage and operational actions the same initially,
allow different command presentation, and use idiomatic Go. They selected
automation compatibility and then explicitly instructed "Implement the plan."
This decision supersedes older exact-presentation/helper-environment/provenance
acceptance gates for new delivery work; historical results remain unchanged.

Preserve command names/aliases/options/defaults/arguments and `--` parsing,
selection/configuration, confirmations, known exit behavior, machine-consumed
data, generated configuration and state/helper interoperability. Human help,
tables/progress/diagnostic/log formatting and internal process architecture may
differ. Forwarded command output remains payload where consumers use it.

Deliver runnable milestones: (1) comparison diff/changelog using existing
reviewed readers/pager/process/logging/terminal code; (2) build/full status and
generation interoperability; (3) deploy/health/retention/GC/gen-data adapters;
(4) helpers, normal Go package/shell/docs/hooks/CI and configuration adoption.
Prepare disjoint helper/tooling work in parallel. A single owner integrates
shared CLI/core files. See [current command checklist](delivery-checklist.md)
and architect-owned design.md / delivery-reset-design.md for active briefs.

Use meaningful Go, disposable Git/API/process/PTTY/state and tiny Nix fixture
tests. Compare operational effects and data, not full terminal transcripts.
Read source when needed to implement or explain an observed discrepancy;
stop recursive Bash/header/build-provenance research as a delivery prerequisite.
Routine failures are diagnosed and fixed normally; old first-new-failure-stop
and retained-memory-only rules do not govern newly authorized implementation.
Preserve original Expected/captures and classify retired presentation-only
criteria explicitly in new functional acceptance. Do not relabel old failures.

Final independent review, installed/platform/state compatibility, ordinary
hooks and Ruby-free tooling remain required. Default-branch integration,
production cutover and lifecycle closure remain separately authorized actions.

The material below records the prior plan and useful component contracts;
where acceptance rules conflict, this user-approved reset takes precedence.

The user selected Go and canceled further benchmarking on 2026-10-10. Prepare
[the staged implementation plan](go-rewrite-plan.md) from the existing prototype,
compatibility catalogue and extension work. Preserve CLI/Nix/state contracts,
replace the Ruby extension API with the supported executable API, and remove
operational Ruby/Overcommit through verified package, helper and shell changes.
No further language-selection, Ruby settings-reuse or developer-shell benchmark
work is required. Targeted correctness tests remain necessary for implementation.

Architect0 owns the plan; lead reconciles scope, records the cancellation and
cleans unused temporary image storage. The user subsequently authorized proceeding with this plan. Implementation
starts with the existing Go tree; production deployment, default-tool replacement
and default-branch integration remain separate.
The user's latest direction is to continue until confctl is fully rewritten in
Go. The registry, configuration handlers, all eight inputs handlers and
test-connection are already coded. Complete the remaining SSH/cssh, gen-data,
generation/comparison/build/status, deployment/health families, fleet helpers,
Ruby-free normal tooling and configuration adoption under the seven-stage plan.
Architect0's [completion brief](go-completion-design.md),
[next-unit brief](go-completion-next-units-design.md) and
[netboot helper brief](go-helper-netboot-design.md) supply startable implementation
units; implementers own source changes in disjoint worktrees. No further
feasibility conclusion substitutes for that implementation goal.

The current [private Deploy brief](go-private-deployment-design.md) is accepted.
Preserve separate machine-selection and returned-generation orders and the
missing-generation bulk copy-only refusal. Ordinary failed-copy statuses drain;
infrastructure/cancellation stops new dequeue and cancels/joins owned work,
with unknown remote effects explicit. This intentionally changes exceptional
Ruby join cleanup. Later deployment health reuses the owning Integer grammar
only at a reached nonempty health run after decline opportunity, while Nix keeps
its original max-jobs text. Private source still needs exact reviewed dependencies.
The [comparison design](go-comparison-core-design.md) is accepted, including
explicit package runtime-shell dispatch for configured pager strings, with the
extra-shell/simple-command errors and signals named. Private pager callbacks and
Git option seam remain distinct from exclusive core/process/public integration.
The [Basic adapter](go-pager-basic-adapter-design.md) preserves pinned ANSI,
grapheme/width tables and cursor quirks with a bounded UTF-8/ASCII contract,
explicit no-winsize provider omissions and scoped raw key cancellation. These
are intentional formatting/encoding/native resource differences; actual finite
native/package checks still precede public C. C remains before public B1.
The [corrected login design](go-production-login-provider-design.md) selects
Linux+cgo libc getlogin followed by C getenv(USER) only on null, preserving
nil/empty and lazy root-demand order. Bare logname and child fd0/LF/linker seams
are superseded; configured Ruby/libc/encoding/native comparison remains a gate
before public roots. D2 bundle/context source excludes root README, flake and
normal package/shell/hooks/CI, and receives the main prose pass before commit.

Review findings are corrected before dependent adoption. H1's finite CLI
matching/docs fixes retain source behavior; H2 preserves the existing handshake
and ignored normal child statuses. R1 must reject the pinned Ruby reader's
malformed records and preserve physical path resolution before lexical cleaning.
The [shared literal correction](go-nix-literal-correction-design.md) intentionally
changes SDK/RPC scalar/list output to valid Nix syntax, including explicit NUL
and invalid UTF8 errors; default key quoting remains. Synthetic fixtures record
these exact corrections and never replace historical oracles.

Gen-data uses a private stdlib HTTP consumer of the fixed vpsFree API, with
invocation-only credentials/token/challenges, non-reentrant expiry authentication,
no failed-request replay, same-origin/no redirects and a total60s per-request
budget. Unsupported Ruby regex validator semantics fail explicitly before auth
step dispatch; no Ruby bridge or new public endpoint/credential setting is added.
These are recorded port choices, with local fixture/request-order and later real
consumer checks. Shared CLI integration stays exclusively owned and only enables
completed modes. Actual package, mixed-version, persisted-state/rollback and
whole-product acceptance remain distinct from source/quick-check milestones.

Lead accepted the architect's [B1b malformed-output disposition](go-build-output-type-disposition.md).
Keep the original missing/null gate, reuse-before-unused-target-type access,
pending-only metadata and constructor error priority. Reject a new non-string
rollback only after construction, before Save, without changing reviewed B1a.
This intentionally omits Ruby's malformed-host mkdir/toplevel residue and
changes precedence over unattempted Save filesystem errors. Prior hosts' effects
remain; all string targets retain their existing access points. Record this
finite exception with the private adapter and its review rather than claiming
malformed-output parity. Ordered decoding and per-retry progress-parser lifetime
remain later production-adapter work.

The [H1 finite comparison plan](go-carrier-helper-comparison-design.md) is
accepted. Start with static preparation for23 cases that leave the existing
package callback unused. The remaining28 ordinary cases require five packages
with the exact accepted callback paths; six self-signal cases are separately
selected. Preserve all57 original pairs and the unchanged comparator, including
intentional diagnostic mismatches. ALL57 has no TTY nominations. Preparation
does not select capture, package builds or signals. Architect0 next owns the
exclusive B1 core adapter brief; reader integration and C still precede public
build, and frozen reviewed B1a/B1b/JSON source is consumed through its owners.

The former strict carrier evaluator is a parked verification route, not a
blanket prerequisite for independent command implementation or ordinary
authorized repository development and disposable verification. Its exact held
vector and historical findings remain unchanged. Static Nix2.34.8 source and
CLI/store investigation established that
the frozen local-only URI policy rejects demanded locked GitHub inputs before
NAR reuse, while global `--read-only` does not prevent the root's store-copy
request or ordinary store bookkeeping. The concrete five-object private-primary
store and four exact demanded-URI design is conditionally accepted. The completed
isolation report and one private namespace/Landlock synthetic canary are accepted
within their finite scope, including the physical hash and corrected closed-main
SQLite source predicates. The bounded enforcement report is accepted as HOLD:
Nix thread startup requires argument-aware clone semantics, and filesystem
metadata/alias mediation remains unbound. Three ordered util-linux patches and
pinned lzma transport resources are now bound. Architect0's concrete
exact flat-hash official-archive acquisition plan is accepted and separately
selected once, stopping at its first failure. Compressed flat identity and XZ
decode are bound; strict tar validation refused a disallowed extension type.
The exact returned GNU tar recipe is unavailable, so native extraction semantics
remain held. The finite PAX declarations and12 raw owner descriptor nominations
are accepted; a separately selected fixed-range reader and independent readback
bound190741B of prepatch enosys/setpriv/Landlock/build/generator source bytes.
The static enforcement-source disposition is accepted with its capability-order,
architecture/generated-table and Landlock limitations. A separately selected
eight-owner reader and independent payload readback bound another55839B of
helper/header/build source. That helper disposition is accepted with its
internal IO retry/sleep limits; controller no-relaunch does not establish
utility-internal first-error behavior,so the frozen envelope still holds the
utility route. A separately selected three-owner parser/procfs read and
independent payload readback bound another43291B,bringing the accepted prepatch
corpus to23 records. The parser disposition is accepted with its correction:
literal low=0 disables the numeric wrapper's lower-bound check; earlier range
summaries need qualification while historical receipts remain exact. A separate
one-owner procfs read and independent readback bound another13608B,bringing the
raw prepatch corpus to24 records. The procfs disposition is accepted for its
hard-error/configured-out zero and transient retry/sleep/caller source branches.
A separately selected3580B type header read and independent readback bring the
raw corpus to25 records. The final statfs type-comparison endpoint is now
[accepted after independent binding audit](evidence/stage6-carrier-private-eval-util-linux-statfs-source-acceptance-v1.json).
The relevant cast macros and source literal close the utility-local expression;
the owner chain stops here with zero further member nominations. Actual
configured/compiler/type/libc/kernel/procfs-instance and alias/read-only/resource
authority remains unbound. The proven internal retry/sleep paths independently
retain utility HOLD under the unchanged no-retry/no-sleep/first-refusal contract.
The bounded [authority-route disposition is accepted](evidence/stage6-carrier-private-eval-authority-route-design-acceptance-v1.json):
no admissible complete route is established by the current evidence. This is
not a claim that every future mechanism is impossible. The first prerequisite
is one exact enforcement implementation/resource identity and finite
setup/install/exec/error provenance packet (A0); no candidate is bound yet.
Zero relevant fetch-function entry/first underlying error and no completed
transfer/no shared writes remain separate conditional cases. Neither case,
helper fallback, resource read/probe, preparation or evaluator is selected.
No further member-body read, validation/extraction
continuation,generator or expanded probe is selected. Preparation writes,
fresh private fetcher-cache bookkeeping and
the four exact URI additions remain prospective. Stable read-only authority and
no external transfer/shared-daemon boundary must be bound before an evaluator;
neither a revised envelope, preparation nor evaluator is selected yet. Preserve
original URI/revision/locks/expression/machines and all package/compiler/CGO/
vendorHash/pin/ABI/comparison gates. Current evidence and next actions are in
[state.md](state.md).

The original evaluation plan below is historical. Its completed deliverables
and evidence remain reusable, while its outstanding measurement steps are
superseded by the user's Go decision.

# Earlier evaluation plan

## Goal and scope

Evaluate Go and Rust from confctl source and the Ruby extensions shipped by
vpsfree-cz-configuration. Recommend a language and a staged migration that
preserves user-facing commands and cluster-script functionality, and design the
new supported extension system. The user has now authorized implementation of
the accepted measurement-first plan: full behavior catalogue, differential
harness, pinned Ruby measurements and a bounded Go prototype. No default-tool
replacement, native deployment or default-branch integration is authorized.

## Affected repositories

- confctl: behavior documentation, fixture/comparison harness, separately named
  Go help/ls/status --generation none prototype and minimal extension SDK.
- vpsfree-cz-configuration: known extension behavior and portable handler fixtures;
  any site repository edits require their own registered worktree.

## Approach

The retained architect owns the nontrivial proposed design and records source
findings and a verification brief in design.md. The lead independently examines
code and extension contracts, checks language claims against primary sources,
and integrates the recommendation. The retained implementer owns application
edits from the architect's brief; independent review follows committed changes
and quick checks, before long benchmark/integration operations.

## Compatibility and deployment

Assess CLI flags, output, exit status, Ruby script and hook APIs, Nix inputs,
SSH/process behavior, persistent build/GC-root/generation state, mixed old/new
clients, deployment order and rollback. The user explicitly excludes backward
compatibility with current Ruby scripts.
Provide a new supported extension interface and a concrete way to reimplement
both site behaviors. No legacy Ruby CLI, facade, fallback or support period.
The user additionally requires replacing Overcommit to remove the operational
Ruby environment. Assess Lefthook and Nix shell/CI dependency separation.
Use controlled local Nix, disposable Git repositories and isolated SSH targets.
No production interaction, deployment or broad GC-root cleanup.

## Documentation and readers

Keep proposal decisions, temporary results and measurement interpretation in
this session. Durable behavior and experiment documentation belongs in confctl
docs/compatibility, tests/compat and experiments/confctl-go, with README links
for maintainers deciding whether and how to complete the rewrite.

## Extension-system design

Architect owns extension-system.md: registration, commands, hooks, invocation
context/core services, transport/SDK, packaging, state ownership, failure and
cancellation semantics, and concrete migration examples for both site scripts.
The lead checks the proposal against source contracts and integrates the result.
The accepted first work package includes implementation and measurements. The
prototype is named confctl-go-prototype, never installed as the default confctl.
Other commands/status modes fail before effects. Priority is interactive latency;
the final decision is evidence-led, with no fixed speed cutoff. Preserve existing
concurrency/defaults in parity cells and isolate prospective policy changes.

## Verification

Read and cross-check source paths at recorded revisions. Distinguish plausible
performance improvements from measurements; report only observed results.
Run the accepted bounded local experiments after committed final review, and
retain raw evidence and uncertainty. Routine planning/findings alone do not
trigger final review; the implemented experiment does.

## Accepted implementation sequence

1. Architect updates the execution design and writes the full source-grounded
   behavior catalogue in confctl docs/compatibility. Every builtin command,
   option, environment input, prompt/output, failure, process boundary and state
   effect is recorded with source links and observation status.
2. Implementer adds the language-independent differential driver, immutable
   fixture responses, before/after filesystem and Git inspection, explicit
   volatile-field normalizers, and original-package tool substitution. Preserve
   raw traces, semantic request dispatch and causal ordering under concurrency.
3. Implementer builds separately named confctl-go-prototype with help/static
   registry, ls and status --generation none, plus the minimal public extension
   SDK and both known site behaviors. Reject unsupported commands/status modes
   before effects. Preserve baseline policy before experimental optimizations.
4. Commit completed deliverables, pass quick checks and get mandatory independent
   full-branch review. Resolve findings before long checks/measurements.
5. Fresh utility watchers run controlled measurements/integration operations;
   lead interprets them and writes an evidence-led recommendation.

## Measurement matrix and evidence

Measure help/version with and without site extensions; ls full/exact/filter/custom
columns; query-only status; both extension workflows; Ruby existing-generation
and default status plus cached no-op build as external-cost reference. Synthetic
inventory sizes are 1, 10, 100 and 1000; include a representative site-shaped
fixture. Separate process replay, real local Nix/Git, and isolated SSH/system
tiers. gen-data API adapters are explicitly a separate evidence tier.

Pin source/lock/toolchain/tool versions and host/settings. Randomize paired
Ruby/Go order and collect at least 30 warm samples per applicable comparison in
two independent runs. Distinguish warm caches, fresh application caches and OS
cache assumptions. Record failures, wall/CPU time, scoped memory, process counts
and phase timing; profile separately. Never sum overlapping child durations as
critical-path time. Measure shell activation and package creation separately.

Use the immutable original Ruby package as the oracle, not native-produced
goldens. If tracing reveals material duplicate evaluations, a bounded Ruby
optimization comparator must remain separate from that oracle. Report actual
milliseconds saved and remaining porting costs; no fixed numeric go/no-go gate.
Prototype parity is not full replacement readiness. No production endpoints,
operator credentials, default tool switch, deployment or merge is authorized.
