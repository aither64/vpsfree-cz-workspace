---
lifecycle: archived
---

# Selective security livepatch backports

Integration authority: in this conversation the user explicitly directed that
the reviewed vpsAdminOS livepatch-manager branch be merged to `staging` and the
reviewed vpsAdmin nodectl/nodectld source-isolation branch be merged to
`master`. This supersedes the earlier restriction that kept the livepatch batch
branch out of default-branch integration. It does not authorize deployment,
activation or rollout beyond the user's own staging-node verification.

## Current phase

**2026-12-02: both repositories are ready for approved default-branch
integration.** The vpsAdminOS branch was rebased onto exact fetched staging
`8cab9a6003b2d039d35f37d7bfd17f3433802eda`; range-diff and binary comparison
proved the nine logical feature owners patch-equivalent, with the only baseline
delta being staging's osctl-exporter Puma 8.1.4 lock/gemset refresh. Mandatory
complete-history review found no source defect. Its sole current-base evidence
gap is closed by the exact documented `ruby-source-gem-isolation` check at
final clean head `7019f933390d65284f5a1b0fc4ce51a35de6f55f`, tree
`daa14db88283c425479af3442ea78a093c56543c`: all 12 package drv/output
identities and osctld/osctl-oomd paths remain stable under both unrelated-change
controls, and osctl-exporter consumes Puma 8.1.4. The final manager suite passes
102 task/PTY/protocol, three configuration and 70 manager tests. The reviewed
presentation advisory was folded into the unpublished final owner: if the
transition completes before an administrator answers the same-line consent
prompt, the prompt is terminated and flushed before progress output. No schema,
state-machine or lifecycle behavior changed.

The vpsAdmin branch remains exact reviewed clean head
`ddfc1510b31c5023205f36deb52b47813c86d28a`, tree
`8316cab14eef59796dce682d70064f14b213ceae`, directly atop fetched master
`0d235bb25e98b55f9ea1eecca043bd33e77bf566`. Its prior no-findings review,
focused realized source-isolation check and 14-example watchdog remain valid.
The vpsAdminOS feature ref was lease-updated to exact head `7019f933` and
verified remotely. Under repository claim
`5f1724f1-1b14-44d8-9d51-c95239a71e46`, root freshly rechecked staging at
`8cab9a600`, fast-forwarded the disposable target checkout, pushed over SSH and
verified remote `staging` at exact head `7019f933`; the claim was then released
and its released state verified. Under the separate repository claim
`a8ec1cf9-ec60-43fd-a9d8-ec6fc6c9e74b`, root freshly rechecked vpsAdmin master
at `0d235bb25`, fast-forwarded to `ddfc1510b`, pushed over SSH and verified
remote `master` at that exact head; this claim was likewise released and
verified released. No claim was held across checks, tracking or cleanup. Both
feature refs remain retained. No session-owned deployment, activation or
rollout followed integration.

**2026-12-02: the release-5 polling race and structured lifecycle diagnostics
are fixed, reviewed, published and verified on `node2.stg`.** Initially, the
aggregate load reached release 5 in the kernel but returned with the module
active and its applied marker absent. The retained root-owned same-boot load
receipt, complete active prefix, exact object/function coverage and owned module
link admitted the existing marker-only `live-patches load 5` recovery, which the
user confirmed succeeded. Source inspection then established the manager bug:
one polling iteration could read `1/1/0`, observe the kernel complete before its
second read, and incorrectly reject the valid forward `1/0/0` tuple before
verification and marker publication.

Commit `67e98bef2f0078a819622116bce88eb78ef7f41d` accepts that exact second-read
completion and retains full uname, identity, coverage, link, marker and receipt
verification. Commit `c59fcc8a47e19bfd5e7bf28491d50d91f6bb01a5`
adds bounded schema-1 lifecycle events through Python's standard syslog API,
correlating aggregate members and recording operation, convergence, assistance,
cancel, recovery, metadata and refusal outcomes without changing CLI/JSON or
receipt schemas. Logging is best-effort, excludes sensitive/unbounded data and
never runs inside guardian or signal-handler ownership. The final review's sole
Important pre-guardian admission-event gap was folded into the unpublished L8
owner and narrow rereview closed it with no remaining findings.

The final packaged suites passed 99 task/protocol/PTY/emitter, three
configuration and 70 manager tests; documentation, hooks and strict rendering
passed. Five producer identities remain byte-identical and the 24-row plan
differs only by source revision. The exact branch
`2026-12-01-livepatch-legacy-r1-continuity` was lease-fast-forwarded from the
deployed `3c5402d4` boundary and remotely verified at `c59fcc8a`, tree
`2353e020f1c4b0bc4ef437ac508429ced5948aa2`. No default-branch integration or
session-owned node deployment occurred.

The user redeployed and exercised the full release stack on `node2.stg`: four
selective unloads from release 5 through 2, followed by one aggregate load from
2 through 5. A bounded read-only query of the canonical central logger found
210 valid schema-1 `live-patches` events across five complete invocation IDs.
Every sequence is contiguous with no gap, duplicate, malformed or truncated
record; every command exits zero with the expected active-prefix result, and
the aggregate load finishes at release `6.12.113.5` with no pending ordinal.
Both release-2 directions record consent, samples, assistance round 1 and one
paired pause/resume result for the persistent `io_cqring_wait` task, including
`stop_issued=true`, guardian success and confirmed cleanup. Kernel, convergence,
link, marker and receipt ordering is present; payload and privacy bounds pass
with no emitter error. The central format does not preserve facility/priority,
so those transport attributes remain covered by packaged tests rather than the
remote receipt. After assisted convergence, the successful operation end and
metadata events establish completion without a second explicit successful
`convergence_end` record; this is a minor diagnostic limitation, not a lifecycle
failure. No session-owned node mutation or additional remote query occurred.

**2026-12-02: vpsAdmin nodectl/nodectld source isolation is implemented,
reviewed and fully verified.** The clean vpsAdmin branch
`2026-12-02-nodectld-package-isolation` is at
`ddfc1510b31c5023205f36deb52b47813c86d28a`, tree
`8316cab14eef59796dce682d70064f14b213ceae`, one commit over exact fetched
master `0d235bb25e98b55f9ea1eecca043bd33e77bf566`. Its 14-case no-IFD identity
matrix, lint, formatting, hooks and dry graph passed without product
realization. Retained reviewer0 completed General, Architecture/repetition,
Scope/proportionality and Risk/compatibility lanes with no findings, and
confirmed the one-commit history, documentation placement, no migrations and
no repeated update streams. A narrow post-review documentation correction
replaced an invalid Nix command with the proven explicit-import form; direct
inspection, hooks and exact package/service identity comparison passed, so the
original independent review remains applicable. The focused realized
source-isolation check then passed with all ten materialized artifacts, and the
final fresh `admin/nodectld-minimal-watchdog` run passed all 14 examples with
prebuild enabled, exact source binding, the requested resource caps and clean
VM/socket teardown. The exact branch was then pushed over canonical SSH with an
absence lease and freshly verified at remote head `ddfc1510`, while
`origin/master` was the reviewed base. The approved fast-forward integration is
now complete at remote `master` `ddfc1510`; staging deployment remains a
separate action and was not performed by this session.

**Design authority for nodectl/nodectld packaging isolation.** Architect0
established that vpsAdmin's source-gem helper passes
the complete vpsAdminOS source into `libosctl`, `osctl` and `osctl-exportfs`,
which then changes all node bundles and the nodectld service path after any
unrelated vpsAdminOS change. The accepted plan is vpsAdmin-only: filtered
complete gem subtrees plus exact shared files, explicit generated-configuration
restart triggers for systemd and runit, negative identity controls for unrelated
source/configuration changes, and positive controls for every genuine source,
metadata, dependency and configuration input class. Design authority is
`design.md` lines 17867--18075, SHA-256
`f8330d04b75ea09ab89edb0a18066c875bc51e8d37054959af58052241374d27`.

| Package | Owner | Acceptance / checks | Status | Next result |
| --- | --- | --- | --- | --- |
| N1: vpsAdmin packaging, service triggers, tests and docs | implementer0 | Exact unrelated-change equality; positive input propagation; quick eval/dry graph; focused check; mandatory review | complete and published at `ddfc1510`; all checks passed | none before separate integration decision |
| N2: one staging activation proof | lead-coordinated verification | Same reviewed vpsAdmin head/config; unrelated vpsAdminOS delta; stable nodectld PID and run/command path plus nodectl target | ready after publication; not authorized or started | staging receipt or leaked-input stop |

**2026-12-02: the accessible transition-progress refinement is reviewed and
published for the user's next staging loads.** On `node1.stg`, the exact
published `c8bae10f4d3285868443387b97fb178fe02e2458` manager resumed the already
pending release `.2` transition. It found three persistent `io_cqring_wait`
blockers, paused and resumed all three process groups in one assistance round,
and the kernel then completed the transition during the next rescan. The user
confirmed the lifecycle result and requested a less repetitive interactive
display.

Follow-up commit `3c5402d43e6aa0a073e7b82083700e339f6a4b11`
(`livepatch: streamline transition progress output`), tree
`ec5d0439b0f41af1d4ec4731e3038b191936d3a9`, prints the complete blocker report
only once, shortens consent, labels each round and process pause/resume, reports
rescan/completion plainly, and routes low-level TTY audit records to best-effort
syslog while retaining exact non-TTY audit output. Its four-path quick package
passed 85 task/guardian, three configuration and 60 manager tests, real-PTY and
syslog failure coverage, strict MkDocs, manpage/ShellCheck, hooks, five producer
identity equality and all 12 Ruby package plus osctld/osctl-oomd identity
comparisons. Retained reviewer0 found no issue in the narrow and complete
six-commit history. The exact head was lease-pushed from expected remote parent
`c8bae10f4` and freshly verified at remote branch
`2026-12-01-livepatch-legacy-r1-continuity`. The user may redeploy this head and
continue selective staging loads. No merge, default-branch integration or
session-owned deployment occurred.

**2026-12-02: busy-host discovery and Ruby source isolation are complete and in
mandatory final review.** Design authority is `design.md` lines 17465--17793,
section SHA-256
`c41b92b9a3ca2541084cc652543143498de7a9e24e968d370a5c718e86e1c090`.
The exact clean combined head is
`c8bae10f4d3285868443387b97fb178fe02e2458`, tree
`453271a86ff8ed716238b9d26cc76997a3ec8c2d`, on branch
`2026-12-01-livepatch-legacy-r1-continuity`. Its five logical commits retain the
four livepatch compatibility/manager owners and add one separate Ruby packaging
owner. Package A's 20 paths and Package B's 29 paths are disjoint and
byte/mode-identical to their accepted package heads; every other path equals
base `c02023fb91aca5dcf098b67ebe43861c23d53bde`.

Package A's final quick run passed 78 task/guardian, three configuration and 60
manager/regression cases, including real-PTY output, plus the rendered manpage,
strict documentation, hooks and five unchanged producer identities. Package B's
focused userspace check passed, and the final committed-snapshot comparison
proves that unrelated source/configuration changes preserve all 12 local package
identities and both osctld/osctl-oomd run paths. A first mutable-worktree
comparison was invalidated by four ignored libosctl build products; exact Git
archives exclude those files and close with no identity drift. `nodectld` and
the vpsAdmin repository remain excluded. Retained reviewer0 completed the
HIGH-risk four-lane complete-history review with no findings and accepted the
exact head for feature-branch publication plus separately coordinated focused
staging verification. A roster-assignment delay briefly triggered the required
standalone fallback, which was interrupted before review when the retained
report arrived. After a hook-signature-only local refusal, the exact reviewed
head was lease-force-pushed over SSH from expected remote head `a0cca9d2237` and
freshly verified at remote
`refs/heads/2026-12-01-livepatch-legacy-r1-continuity`. No VM, node, CI, merge or
deployment action has run for this combined head.

**2026-12-02: the blocked-transition manager correction is final-reviewed,
published and ready for the user's temporary staging deployment.** Exact head is
`a0cca9d2237c421e2eb4e20bed4f3255e55badfd`, tree
`1a887cb70412e06151fa2978d2b8ed8c15f802e2`, on branch
`2026-12-01-livepatch-legacy-r1-continuity`; the SSH remote was verified at the
same head while `origin/staging` has independently advanced to
`8cab9a6003b2d039d35f37d7bfd17f3433802eda`. The final manager uses
human-readable tables by default, schema-1 JSON only with `--json`, tolerates
only benign pre-retention `/proc` disappearance races, refreshes blockers before
each assistance round, asks for consent once, repeats bounded guardian-owned
pause/resume rounds until convergence, reports deterministic TTY progress, and
resumes its currently owned stopped process on Ctrl-C before exiting. Status,
cancel, late completion, failed-unload resumption, accepted legacy release-1
identity and all published module identities remain preserved. Quick suites,
documentation/manpage checks, hooks, five producer projections and the
five-member/24-row plan passed; mandatory final and narrow review found no
remaining issue. A real staging scan then exposed unbounded descriptor retention
for nonblocking siblings in large process groups. The amended final owner now
pins only actual blockers and reopens ordinary siblings serially in both the
collector and guardian observation paths. Low-limit 128-sibling regressions,
deadline/race refusals and the complete 59-manager, 62-task and three-config
suite pass. Default blocker output now has a before/after state table, separated
process records and an aligned four-line summary; verified-exit counters remain
JSON-only. The normal human status footer was removed while JSON fields and
diagnostic notes remain unchanged.

The focused local VM result is intentionally recorded as inconclusive rather
than a manager failure. The first command admitted zero preparation memory
because maximum and reserve were both 8,192 MiB and started no VM. A reviewed
16,384/8,192 correction passed graph, dry-run and prebuild; its sole VM then
stopped in the external Ruby fixture before any manager/load/signal case because
the fixture called a protected `machine.config` method. QEMU terminated cleanly
and no owned process or socket remains. No further harness-repair rerun is
authorized or useful before the staging result. The next gate is the user's
redeployment of this exact branch to `node1.stg` and `node2.stg`, followed by
`live-patches blockers 2` and one selective interactive `live-patches load 2`.
No merge, default-branch integration, deployment or activation was performed by
this session.

**2026-12-01: blocked-transition manager implementation is reviewed and
published for focused temporary deployment.** Exact head is
`b2e95b56a67a8782522fe0fcb378db8914b7a251`, tree
`59027b53691fa4de6aafde3a9d5b38454e2e83db`, on branch
`2026-12-01-livepatch-legacy-r1-continuity`. Two new logical commits port the
numbered manager to immutable Python configuration, then add necessary-only
pidfd task assistance, read-only blocker inspection, explicit cancellation,
operation receipts, late-completion recovery and the AsciiDoc man page. Quick
checks passed: 56 manager, 19 task/pidfd/guardian and three configuration cases,
strict documentation rendering, installed-manpage lookup, ShellCheck, format,
parse and hooks. All five producer identities remain byte-identical and the
fresh five-member/24-row plan differs only in `sourceRevision`. Reviewer0 has
accepted the complete `c02023fb..b2e95b56` HIGH-risk four-lane result after a
narrow remediation closed failed-disable resumption and pre-`SIGSTOP` deadline
findings. Remote SSH head is verified at the same SHA. No merge, node signal,
deployment or activation has run for this package; the user-owned temporary
deployment and focused persistent-blocker/cancellation runtime remain the next
gate.

**2026-12-01: the exact legacy release-1 compatibility series is committed and
accepted by mandatory final review at `1e1c5cd70d2a0d436d54b310f04478f4d5ba6afa`,
tree `69cf0560f0bf767f7688daa2a33777e79e19940f`.** The two logical owners retain
the signed `lp_612113_1_4e10860a4326` module and recognize its exact older boot
tuple for monitoring, without renaming, reloading or changing any published
livepatch identity. Manager tests (44), exporter examples (37), documentation,
hooks, five producer projections and the 24-row plan passed; final independent
review found no issue. The focused three-generation mixed-stack verification is
the active gate. Its frozen projection and dry graph passed: all source, lock,
machine-option and producer identities match; none of the kernel, kpatch, ZFS or
six livepatch producer derivations is scheduled for build. The stopped receipt
driver remains preserved after an overbroad name-classifier refusal. One bounded
exact guest-JSON closure realization is now authorized from the saved 198-build
and 1,736-fetch sets, with substitution-only external inputs and no fallback.
The host runner and the serial AMD/Intel VMs remain separate later gates. No
merge, deployment, activation or rollout is authorized.

The saved graph was briefly unavailable after GC removed 181 derivation records
and six external sources. A single bounded recovery reproduced the six exact
store paths from frozen Git objects, verified their NAR identities, imported
them under predeclared direct roots and topologically re-registered the 181
preserved derivations. The full frozen set is valid and protected again: 5,859
derivations, 2,163 input-source paths and 6,438 recovery roots, including the
exact JSON derivation. No source evaluation, build, output substitution or VM
occurred during recovery. The admitted guest-JSON closure realization has
resumed from this exact rooted state.

At the user's direction to prioritize the deployable result, the synthetic
three-generation closure route was parked after another pre-substitution
receipt-consumer refusal. No copy, build, runner contact or VM occurred; every
owned command is terminal and all recovery/evidence roots remain intact. The
reviewed feature branch `2026-12-01-livepatch-legacy-r1-continuity` is published
over SSH and remote-verified at exact head
`1e1c5cd70d2a0d436d54b310f04478f4d5ba6afa`. It is based directly on current
`origin/staging` `c02023fb91aca5dcf098b67ebe43861c23d53bde`. Integration and
deployment still require their separate explicit approvals; the shortest
end-result path is merge, rebuild/deploy on the existing staging nodes, then
validate the retained 4e predecessor and load/reverse releases .2 through .5.

The simplified native realization then completed successfully: exact output
`y0mndfp5y7gaibhv420zk9xqh4h67avq-os-test-legacy-r1-mixed.json` is valid,
rooted and byte-equal to the frozen machine configuration. Nix substituted
1,736 paths and started 195 of the 198 allowed assembly recipes; no forbidden
kernel, kpatch, ZFS or livepatch producer and no host runner started. The user
deployed the published feature branch temporarily to `node1.stg` without a
reboot. Real `live-patches status` now reports the retained
`lp_612113_1_4e10860a4326` as configured, enabled, active and an accepted
variant of canonical `lp_612113_1_c7a5b8bcc826`, while .2--.5 remain configured
and ready. Sequential loading of .2--.5 is the remaining focused compatibility
result.

The first real `.2` activation loaded the exact configured module successfully
but exceeded the manager's 60-second observation deadline with `enabled=1` and
`transition=1`. A complete thread-level `/proc/*/task/*/patch_state` sample
identified four unpatched sleepers inside `io_cqring_wait`: three MariaDB
threads and one `io_uring_wait` thread. Release `.2` intentionally replaces
that exact function, so those old invocations must return before the kernel can
finish its consistency transition. Central logs contain no Oops, warning,
panic, module rejection or other fatal signature. The user was given a
bounded, one-node-at-a-time `SIGSTOP`/`SIGCONT` recovery while a selective
`live-patches load 2` invocation remains attached to publish the marker. Never
write the livepatch `force` attribute for this case. Independently, source
inspection confirmed a manager defect: if kernel convergence occurs after the
command exits, the healthy module has no marker and is classified inconsistent.
A narrow selective-load late-convergence reconciliation fix is now the active
source package; it does not change any published livepatch identity or payload.
The implementation brief is recorded in `design.md` lines 15876--16040,
section SHA-256
`8c535c7070702584d04cf8c9639e338a24e6ecb7d26612d7858990a9612056c6`,
but its no-quiescence boundary was superseded before implementation by an
explicit user decision. The reviewed implementation plan now requires the
manager to assist only truly persistent transitions: ordinary convergence
first, two complete blocker samples 15 seconds apart, exact candidate display,
interactive confirmation or explicit `--yes`, pidfd-bound sequential
`SIGSTOP`/`SIGCONT` at most once per process group, and immediate convergence
checks. It also adds read-only `live-patches blockers ORDINAL`, distinct
`live-patches cancel ORDINAL`, durable operation intent and late-completion
reconciliation, plus `live-patches(8)` generated from tracked AsciiDoc with the
repository's existing halt/vdevlog Asciidoctor convention. The
selected architecture is a standard-library-only Python CLI over Nix-validated
immutable JSON configuration; its complete plan is `design.md` lines
16046--16428, section SHA-256
`947b6078d0c6f1135cc9b76064d04d380ef9eaf6cfc8102c6ba3d0c3cf7b4ea9`.
Implementer0 remains held on clean head `1e1c5cd7`; no source, test or
documentation edit or check has started while the user reviews the plan. No
`force`, repeated assistance loop, payload or published livepatch identity
change is allowed.

The user approved this plan on 2026-12-01 and implementation is released to
implementer0 from the exact clean head. The package uses two logical commits:
first the behavior-preserving Python/JSON manager port, then blocker inspection,
consented necessary-only task assistance, cancellation, recovery, AsciiDoc
manual and owning process/target documentation. It stops after quick checks and
normal hook-enabled commits for mandatory independent review; no node action,
VM, push, merge, deployment or activation is part of the implementation window.

**2026-12-01: exact legacy release-1 compatibility owner1 is committed and
accepted by mandatory final review at
`15944f22efbdd5cc508f81ae398f7dc6abb20ead` (`livepatch: retain an accepted
release 1 identity`), tree `742e4ae5845bc2ad615feb40cfcfcb324bdd987a`.**
The change pins the signed `lp_612113_1_4e10860a4326` artifact, recognizes only
that exact variant beside canonical `lp_612113_1_c7a5b8bcc826`, preserves the
actual module and marker name through manager lifecycle operations, and emits
strict schema-3 monitor metadata. The exporter reads generated JSON, exact
livepatch/module sysfs entries and the manager-owned marker directory; duplicate
or incomplete variants, including module-only and dangling-marker residue,
cannot report green protection. The sole review finding about hidden duplicate
residue was folded into the owner and narrow rereview found no remaining issue.
Manager tests (44), exporter examples (32), retained-artifact materialization,
strict docs/rendering, hooks, five-producer equality and the 24-row plan passed.
The focused frozen-4e/current-2-through-5 mixed-stack VM verification is now the
active gate. No push, merge, deployment or activation is authorized.

The separate owner2 default-branch identity guard remains parked. A bounded
historical evaluation proved an additional merged identity
`lp_612113_1_bff2a9453f0f`, so 4e/c7 is not a complete historical baseline.
No partial ledger or weakened guard was shipped. The user's rule that every
default-branch livepatch identity is immutable without an exact explicit
exception remains authoritative.

**2026-12-01: implementation of the exact legacy release-1 compatibility path
is in progress.** The user rejected reboot as a continuity workaround and
authorized implementation of the reviewed design in `design.md` lines
13798--14116. The exact already-loaded module
`lp_612113_1_4e10860a4326` will be represented by release-local compatibility
metadata for canonical `lp_612113_1_c7a5b8bcc826`; this is not a generic
same-ordinal exception. The declaration is build-time input normalized into
the generated manager/monitor configuration. `osctl-exporter` will not read or
evaluate Nix source at runtime: it will consume the strictly generated
`/etc/vpsadminos/livepatch-monitor.json` and actual sysfs state, report the
accepted module actually loaded, and refuse unknown or ambiguous variants.
Implementer0 owns the fresh feature branch, source, fixtures, operator/process
documentation, quick checks and two-commit history. The package stops before
VM tests for mandatory review; no node access, deployment, activation, merge
or rollout is authorized.

The user additionally established the permanent publication rule: a livepatch
identity becomes immutable once it is merged to the repository default branch.
A later candidate must preserve that exact identity unless the user explicitly
grants a narrowly scoped exception. The continuity guard and maintainer process
must use default-branch reachability as the baseline, fail closed by default,
and permit no generic force flag or implicit builder-refresh exception. Any
approved exception must bind the exact old and new identities and retain its
reviewed compatibility and transition evidence.

**2026-11-30: the reqsk qualification helper repair is committed and accepted
by mandatory final review at `b56e13aaaa6b14e6a3e553e05df424b3d8dc76a6`
(`docs: document final 6.12.113 livepatch stack`), tree
`33b12109fd914264f61e6e0f94ec463ec731beda`.** The seven-path repair handles
only `MSG_FASTOPEN` `EINPROGRESS`, bounds connection completion with
`SO_ERROR`, sends only unsent payload bytes, and requires positive native
progress before release `.1`. Private emitted-code fixtures, inherited release
checks, formatting, hooks, the exact five producer projections, and a fresh
24-row source-bound plan passed. Reviewer0 used the retained
gpt-daybreak-blue-latest/xhigh read-only identity across General,
Architecture/repetition, Scope/proportionality, and Risk/compatibility lanes;
Blocking, Important, and Advisory findings were all empty. The six logical
owners remain clean, with no migrations or repeated dependency/input/generated
update stream. Exactly one focused native check is next. The failed prior reqsk
row remains attributed to its old head and cannot be relabelled. No batch
integration, deployment, activation, or rollout is authorized.

The first prepared focused-check command did not reach its controller, no-boot
gate, or VM. Its wrapper used absent `/run/current-system/sw/bin/python3` and
exited 127 before creating roots, units, sockets, processes, or remote files.
Read-only reconciliation found runner4's listener unchanged and healthy; claim
`1038940b-de71-4d6c-9f4e-c7f554a5e030` was released and its released state
verified. No native behavior was tested and no retry occurred. Architect0 owns
a bounded execution-brief correction using the previously proven interpreter
route and a real no-mutation process preflight before any new reservation.

That invocation-only correction restored the exact proven Nix-store Python in
both controller and cleanup commands. The real local wrapper fixtures passed,
then one fresh runner4 attempt completed two successive native operations. Each
operation passed IPv4 and IPv6 with eight request migrations, zero migration
failures, eight accepts, eight round trips, unchanged namespace identity and
payload integrity. The guest stayed on native `6.12.113` with an empty
livepatch state and no fatal kernel noise. All nine roots and every owned VM,
unit, socket, process and remote packet were removed; the GitHub listener stayed
healthy on the same PID. Claim `958c9205-fd5b-4917-8d55-e06381d91176` was
released and verified. The reviewed branch was then lease-protected published
at exact remote head `b56e13aaaa6b14e6a3e553e05df424b3d8dc76a6` after restoring normal
Overcommit configuration trust. Exact-head runtime observers own ordinary CI
`46464806641`, documentation `46464806802`, and five-member qualification
`46464807169`. This is feature-branch verification only; no integration or
deployment is authorized.

Exact-head livepatch documentation run `46464806802` completed successfully.
Ordinary CI `46464806641` and qualification `46464807169` remain active.

Exact-head livepatch qualification run `46464807169` completed successfully.
Its workflow-owned fresh capture and complete 24-row campaign close the prior
reqsk blocker at source revision `b56e13aaaa6b14e6a3e553e05df424b3d8dc76a6`.
Ordinary CI `46464806641` is the sole remaining verification gate.

Exact-head ordinary CI run `46464806641` completed successfully. Documentation,
fresh five-member capture, all 24 qualification rows, and ordinary CI are now
green at `b56e13aaaa6b14e6a3e553e05df424b3d8dc76a6`. The reviewed feature branch is
ready, awaiting explicit approval to merge vpsAdminOS into `staging`. Merge,
deployment, livepatch activation, and rollout have not occurred.

On 2026-12-01 the user explicitly directed merging the reviewed livepatch batch
into vpsAdminOS `staging`. This approval covers that repository and target only;
it does not authorize deployment, activation, or rollout. Fresh remote staging
is `dbd38e95490e319f0042302c1baac101c5b490b8` (`livepatch: handle
disappearing state during unload`), so the six reviewed owners require a clean
patch-equivalent refresh, refreshed review, and exact-head verification before
the short merge-claim section.

The refresh preflight proved all 156 feature paths disjoint from staging's 16
changed paths, but stopped because staging also updated `nixpkgs_2`,
`nixpkgsUnstable`, and the default stable selector from 6.12.119 to 6.12.120.
The user explicitly accepted these baseline changes as harmless and directed a
mechanical rebase with quick verification only. The refresh will therefore use
patch/projection equivalence, no-realization producer/plan evaluation and
focused quick checks, followed by refreshed-history review; it will not repeat
the long CI or 24-row qualification campaign solely for the base refresh.

The six owners were mechanically refreshed onto exact staging
`dbd38e95490e319f0042302c1baac101c5b490b8` and accepted at
`c02023fb91aca5dcf098b67ebe43861c23d53bde`, tree
`2129e59c5df552032ad7e8ea6fce62b537dc1a67`. Range-diff, all 156 feature
mode/blob entries, commit ownership, five complete producer projections and the
five-member/24-row plan semantics remained exact; only `sourceRevision`
changed. Refreshed mandatory review found no issues. Under the user's explicit
merge approval, root acquired repository claim
`35a7c0a5-da7e-4181-8ecd-0d0c72075fb3`, freshly verified remote staging and
the published feature, fast-forwarded a disposable target, pushed over SSH and
verified remote `refs/heads/staging` at exact `c02023fb91aca5dcf098b67ebe43861c23d53bde`.
The claim was released and verified, and the disposable target worktree was
removed. The feature branch and historical evidence refs remain retained. No
deployment, livepatch activation or rollout occurred or is authorized.

**2026-11-28: the clean six-commit batch successor is published at
`3a042ff6eaab5fe38a147ad5cc5edc4f417c6d6a` (`docs: document final
6.12.113 livepatch stack`) on branch
`2026-11-27-livepatch-6.12.113-batches-r2`. Exact-head documentation passed;
ordinary CI and five-member qualification are terminal with separate blockers.
No batch integration, deployment or activation is authorized.** The earlier
ordinary CI `46104641952` completed 109/111 tests and
exposed two staging-owned test defects. Reviewed fixes are integrated and
remotely verified as exact vpsAdminOS `staging` head `72e49d574`: `151b8d43e`
(`tests/prometheus: check livepatch samples on empty stacks`), `ed342c5cb`
(`tests/rtnl-watchdog: allow lean guard cleanup to finish`) and `72e49d574`
(`tests/rtnl-watchdog: admit probe before blocking output`). Focused VM
verification passed all four Prometheus examples and all nine watchdog examples,
including synchronized backpressure, lean-guard cleanup and dependent dispatch.
Mandatory reviews found no findings.

The batch history was mechanically refreshed again onto `b87e591bf`
(`ci: schedule livepatch qualification independently`) at the user's direction.
All six logical
owners retain their stable patches, messages and path ownership; the 154-path
batch projection is byte/mode-identical; every outside path is staging-owned;
and all five producer identities are unchanged. The target page now records that
the earlier five-member capture is bound to its old source/lock identity and
does not transfer. Refreshed-history and narrow documentation reviews found no
findings. The superseded `2db299205` workflow had completed its five-member
capture and three rows; it was canceled after the lease-protected branch update
and remains attributed only to that old head. Exact runs are CI
`46194126307`, livepatch qualification `46194126465`, and documentation
`46194126328`; their terminal outcomes remain bound to this exact head. The
optimized staging workflow avoids redundant unaffected runs. The `.5` artifact remains accepted
structurally (one `nfsd:nfsd4_sequence@0` function, 13 KLP imports and two KLP
text relocation sections), while the new source/lock identity still requires a
fresh capture and complete 24-row qualification.

Current vpsAdminOS `staging` is
`a54f3d6722243d122bca65e2b69a0408392860ec` (`flake: update nixpkgs,
nixpkgsUnstable`); this later base change is outside the livepatch-batch
projection. Ordinary CI `46194126307` completed 110/112 tests and failed only two
native-6.12.119 tests outside the batch projection. `dist-config/netif-bridge`
configured its addresses, DHCP lease and route but remained systemd-degraded;
the failed unit names were not retained. `system/install-zfs` lost its installer
shell transport after 2400 seconds without preserving installer output; its
subsequent boot timeout was dependent and the installed VM never launched. All
three reviewed staging CI-test fixes passed in this full run. Design authority
for the two missing-evidence packages is `design.md` lines 11328-11474, SHA-256
`1a01aeac50aa00f5079470db0cb3735b7d38f606866468e40b5bdfaa11c3325d`.
The reviewed bridge diagnostic commit is
`b3f00a2ed226323950f39b2f25c59cf7b9272bf1` (`tests: retain DHCP readiness
failure diagnostics`); it preserves the assertion and 900-second budget and is
the focused native selector passed once in 514.13 seconds with complete teardown.
The actual native snapshot differs from the preliminary flake snapshot only by
repository-control/ignored-output metadata and `revisionDirty`; all 3,184
functional entries and the rendered script match. The installer diagnostic
commit is `223ac7df3176108b82faf93fa047428bd9797944`
(`tests/system: retain installer output before teardown`). Review found and its
amended owner fixed a dependent-example guard gap. Its focused native ZFS selector
then passed all nine examples in 2,935.51 seconds; the preserved installer log
ended successfully and all owned processes closed. Both focused passes establish
non-reproduction only, not a cause or product fix. No full-suite rerun has begun.

Livepatch qualification `46194126465` is terminal. The fresh five-member
capture passed and 23 of 24 rows passed, including the CVE-2026-99362 NFSD
SEQUENCE row. The sole failed row is the reqsk migration row, which stopped
before target release `.3` loaded:
the workload worker disappeared after release `.1` loaded cleanly, with no fatal
kernel signature. No patch edit or full-row rerun is admitted. The bounded next
step was one captured-image native-to-`.1` progress discriminator retaining the
worker log/status. Exact captured outputs were retrieved and content-verified,
but the preparation loop never booted a VM: it first named an abstract OsVm
class, then lost unrooted inputs to GC, and the final atomic recovery misread null
path-info as present and attempted to root an absent path. That package is hard
stopped with no continuation scheduled. The reqsk row is an explicit batch
release blocker classified only as a worker/setup failure after `.1` and before
`.3`; it is neither patch evidence nor qualification success. The replacement
method is recorded in `design.md` lines 12132-12270, section SHA-256
`e87759c158bc2c9af4723a29f7ddf2c90c408a16d78857382937cced9bfb7d50`.
Its fresh package passed 26 no-mutation fixtures, copied the exact 65 missing
paths once, immediately protected all nine owned roots and verified the complete
670-path content identity. The real no-boot command then stopped in 0.569
seconds: its assertions printed `NO_BOOT_PREFLIGHT_PASSED`, but the transcript's
deliberate `exit 0` raised `SystemExit`, which native GLI caught and converted to
process status 1. That nonzero gate was not waived; no VM, workload or livepatch
ran, no repair/retry followed, and all roots/processes/sockets were released.
The terminal packet is
`.qualification-reqsk-46194126465/prepared-local-mk253bo9/result.md`, SHA-256
`c3dc985399bc43a109071d4cb3b5be30ddd47b61aa9d06a859026ede804b1ab6`.
The required real-GLI no-mutation follow-up changed only the disposable
transcript's terminal control flow to natural completion, but its single native
execution refused earlier because the exact captured initrd path is now absent:
exit 1, marker count 0, `error: parsed path differs: initrd`. No child, socket,
VM, guest command, copy or root operation occurred. Its packet is
`.qualification-reqsk-46194126465/gli-eof-contract-_ot04pr0/result.txt`,
final SHA-256 `42af2552526b64a36e2b32929eb29512d79616d341c095c4dc7d75d57f6aae93`.
The initrd path comes from the captured MachineConfig and matches the earlier
successful no-boot/QEMU identity; the exact file is now `ENOENT`, with actor and
cause unproved.
The subsequent path-independent real-GLI one-line proof printed exactly one
marker with no `error:`, but its parent monitor hit `PermissionError` reading
`/proc/<pid>/fd` before persisting the native exit status. The process/group are
absent, while complete child/socket observation and exit semantics remain
unproved. No retry followed. Its packet is
`.qualification-reqsk-46194126465/gli-synthetic-eof-s_20udvw/result.txt`,
SHA-256 `834ec4e1fae28de34a5ffdbc943d51f744e72268afc8291b65dcb9a5f6f17569`.
The final collector-free foreground proof used the same one-line transcript and
native CLI/environment, redirected the log directly and persisted `$?`
immediately. Its sole invocation exited 0 with exactly one marker and no error.
This establishes GLI natural-EOF process semantics only; it constructs no
machine/config and supplies no captured-path or reqsk behavior. The packet is
`.qualification-reqsk-46194126465/gli-foreground-eof-6OnsadBx/result.txt`,
SHA-256 `327c5af03b9a5a4a8f896e102941491cf282c3b2084510bb9acf692bed5f59ae`.
The exact initrd and VM discriminator remain absent, so the reqsk row remains
blocked.
After the user's explicit parallel release, the final package recopied the exact
58 missing paths once, immediately restored all three guest roots, verified the
full 670-path content identity and passed the real no-boot command. Its sole live
VM command then stopped after about 32 seconds with
`OsVm::TimeoutError: Timeout while starting machine machine`. The console reached
only SeaBIOS/iPXE/ROM boot; no guest command, helper, native progress counter or
livepatch load ran. QEMU/virtiofs/shell and socket teardown closed, and all nine
owned roots were removed. This is startup evidence only, not reqsk or `.1`
behavior. Packet
`.qualification-reqsk-46194126465/final-native1-538f5qgq/result.txt` has SHA-256
`ad0371e124660df61f21358cbccbee10d964f288d8477ca273480af87f7e9d65`.
Read-only comparison then proved that the disposable harness's
`default_timeout: 30` shortened its requested 100-second startup deadline. A
bounded corrected package restored and verified the same 670-path closure,
proved the effective deadline is exactly 100 seconds and ran once. It still
timed out before test-shell readiness after about 103 seconds, without a guest
command, native counter or livepatch load. The original runner4 boot reached
the shell in about 18 seconds with the same ROM prefix and virtiofs warnings;
the remaining divergence is therefore an unresolved local VM startup/environment
boundary, not evidence against reqsk or `.1`. Teardown closed and all nine
roots were removed. Packet
`.qualification-reqsk-46194126465/recovered-deadline100-aej7xheg/result.txt`
has SHA-256
`7c18f4f0700cf7892c2338731ffbcd3c32dc130da3bc8685c8f71333c5c20b40`.
The reqsk row remains a batch release blocker.
The final result-count job failed as intended because the original row failed;
the workflow conclusion is `failure`, not a partial qualification claim.

The two reviewed ordinary-CI diagnostic commits are being reconstructed as two
logical owners on exact current staging `a54f3d67`; their focused bridge and
installer runs passed as non-reproductions. After refreshed-history review they
may be integrated independently under the user's existing staging authority,
then one optimized full ordinary-CI run may supply final regression evidence.
The combined branch was published at
`36f2e581d38ecff760b6319e88159bbae91ba3fc` with commits
`3f39ecea1c8b9f54221ec31fd573993c1d582b7d` (`tests: retain DHCP readiness
failure diagnostics`) and `36f2e581d38ecff760b6319e88159bbae91ba3fc`
(`tests/system: retain installer output before teardown`). Refreshed mandatory
review found no findings. Remote vpsAdminOS `staging` is now exact `36f2e581`:
the declared hooks passed, the SSH push and remote proof succeeded, and repository
claim `61b0d184-11fa-4504-a6a0-8086c5bb65fc` was released. The superseded
feature-branch CI run `46270359261` was canceled to avoid duplicating the costly
suite. Exact staging CI run `46271303644`, attempt 1, is registered under
runtime-owned observer `9c21752d3d164fa9a5ea6d54b83883ec`. Its build and
binary-cache job passed, but the test-suite job failed before executing any
selector. It selected 112 definitions/319 scripts, then two
`nixos-test-disk-image` derivations reached the pinned Nixpkgs LKL `cptofs`
stage and emitted 5,659 `EINVAL` directory-read errors; the aggregate prebuild
exited 1 and reports `No completed test results`. The bridge and installer
diagnostics were therefore not exercised, and their earlier focused passes
remain non-reproduction evidence only. The exact artifact is GitHub artifact
`15331504844`, SHA-256
`814fa3cec08994bfa770e11a6ee270e89b819fe4cc3e06816b3119a0d364d814`.
Design authority for the bounded image-builder diagnosis is `design.md` lines
12272-12373, section SHA-256
`f376dacd6e7c321c6d8bfbaea38ecd043486c3b974ffeeb2ac843e3858ed4789`.
The read-only follow-up stopped at an exact evidence gap: both failed image
derivations and their logs are absent locally and from the authorized public
cache. Public `nix log` returned zero bytes, derivation lookup failed and
path-info returned null for both. Therefore the actual LKL/cptofs/libc/e2fsprogs
tuple, per-derivation attribution, runner filesystem/sandbox context and
consumer mapping remain unavailable; the proposed same-tool fixture is not yet
faithful or released. The evidence packet is `image-copy-read-evidence.md`,
SHA-256 `1cbeb76ae5c4497a8682afcb6fbc4a48a77f307b4836e64c3597d82b228d57dc`.
The user's explicit root-access grant then permitted a strict read-only SSH
check of `gh-runner2.int.vpsadminos.org`: UID 0 was verified, both exact
derivation bodies are absent, and both standard `.drv.bz2` log files exist but
are zero bytes. No broader runner scan or mutation occurred. The SSH evidence
packet is `image-copy-runner2-read-evidence.md`, SHA-256
`2fee0abb2fcce6421d1bba37cbb7c087283cdf92f8f62b230d7f70d52bd0ea76`.
The replacement focused-prebuild design is `design.md` lines 12375-12552,
section SHA-256
`05b04df3d085742fd4fce1ae47f92d003c5cbd8c36b1780892677f14ae225065`.
It reconstructs the exact two original image derivations, instruments only the
host `preVM` cptofs call and stops before QEMU/virtiofs. Preparation is released
locally; remote execution remains gated on exact identity/input proof and an
exclusive runner2 window. No duplicate watcher, rerun, fixture or source edit is
active.

The preparation packet then proved the exact native image union and mapping:
`driver/nixos` plus `driver/disk-preservation` own `plwlwza2...`, while
`driver/named-shells` owns `w2dfa70...`. All three uninstrumented JSONs match;
the two diagnostic derivations differ only in `preVM` and derived output
identity, and fake cptofs success/nonzero/early-failure cases all stop before the
VM sentinel. Exact LKL/e2fsprogs/libc identities are retained. Execution is not
ready: ten direct outputs are missing, and native dry runs require 80/84 builds
plus 28 fetches rather than only the diagnostic derivation. No image, VM or
remote mutation ran. The packet is `image-copy-preparation.md`, SHA-256
`326734e9e07bc597caec92afd3dd22e9c938476440f42422c20ebfe1723762a9`.
All 43 package-owned anchor links were target/inode revalidated and removed;
zero active owned roots remain. Thirty-nine daemon-owned registration symlinks
remain physically but point only to the removed anchors and are inactive. No GC
or store deletion ran. Cleanup receipt `image-copy-root-cleanup.md` has SHA-256
`adfe8a71796e5b46288a5c0771bcc19ea5ff6b4b619045e81be57d6d79d7503b`.
The final exact runner2 validity check found only one of the ten missing direct
outputs (`stdenv-linux`); both NixOS systems, both closure-info outputs and five
tool/dev outputs are absent. Runner2 therefore cannot reduce this package to a
single diagnostic build from retained inputs. No restoration or execution was
attempted. Receipt `runner2-ten-input-validity.md` has SHA-256
`99f2bf63ad9d2f95f65c778416a946c2ac36e513864b87f8b066107423eb7b47`.

At the user's direction one exact failed-jobs rerun was dispatched for run
`46271303644`, attempt 2, unchanged head `36f2e581`. The test-suite job
`141749345161` ran on `gh-runner3.int.vpsadminos.org` and passed. Runtime-owned
monitor `a1c7e4d82f3b49a6b5c0d1e7f8923a4b` reported terminal success, closing the
ordinary staging-CI gate. The prepared strict post-terminal runner3 failure
capture remained unexecuted because no failure occurred. Dispatch packet
`ci-46271303644-attempt2-handoff.md` has SHA-256
`43eace3efbe1d719332ad9002299f39d235675324a3711767b3e2c32b2dfdbd7`.

**Run `45583569485` is diagnosed and bounded remediation is in progress. The
matrix interruption is closed as an external NixOS activation on runner4; the
ordinary job completed and exposed 16 target/runtime test failures. No rerun,
default integration, deployment, activation or rollout is active.**
The clean local vpsAdminOS feature head is
`d9c0eff257a7ec643e464c8c9beacd6f3979b512`/tree
`1d7713d7afc387ac0424e58488d92ba076b8b4a2`, two unpublished children above the
remote feature head `6841a09b1c833ea9a8c775405026d6de406f415b`. The first changes
only qualification scheduling, its focused closure fixture and durable process
prose: rows remain serial, but one failed row no longer cancels independent
siblings; the unchanged aggregate still refuses every failed, cancelled,
missing, duplicate or identity-mismatched receipt. Its quick checks and complete
mandatory review passed with no findings. The second is the atomic O5-A
exact-kernel ownership and isolated Prometheus-fixture correction, now including
the source-proven CPU/syslog exact owners. Its quick checks close 111 definitions
and 318 scripts as 290 eligible plus 28 excluded, with 84 affected eligible
definitions and 20 total configuration-bypassed rows. Mandatory review found one
Blocking fixture defect: the synthetic
Prometheus exporter made `/` private but never unshared the mount namespace, so
its fake metadata mounts could contaminate the primary exporter. The amended
unpublished commit now uses pinned `unshare --mount --propagation private`,
asserts namespace separation from PID 1 and the primary exporter, and preserves
the host monitor-file digest across startup and cleanup. Review rerun is active.
That rerun accepted the namespace design but found the primary exporter PID was
queried through systemd even though vpsAdminOS owns the service through runit;
the deterministic setup blocker was replaced by the canonical `sv status`
PID contract and a strict active positive-PID parser in the same unpublished
commit. The second retained-reviewer rerun found no findings and accepted the
final O5-A source deliverable. Its focused ct-chown and Prometheus runtime paths
remain pending. No push or workflow dispatch followed.
Discovery and fresh four-member capture/public-cache proof passed. The first AMD
qualification row then received a runner shutdown signal before completing, so
all 23 rows were cancelled and the pivot correction was not exercised. Host
evidence proves that a separate runner-cleanup rollout held an authoritative
workspace machine claim, then invoked `switch-to-configuration switch` from
`172.16.106.40` at the same instant. systemd stopped and restarted the runner
because its unit changed. The boot ID stayed unchanged and there was no reboot,
OOM, disk, kernel or GC failure. The next campaign will acquire one atomic
schema-2 machine claim for runners 1-4, require drained and activation-free
hosts plus an explicit no-maintenance window, and release the claim only after
terminal identity/journal comparison.

Ordinary CI passed the previously blocked 97-test preparation boundary and ran
all 310 scripts: 81 definitions passed and 16 failed. The count-closed O4
disposition classifies ten as positive older-target/configuration
incompatibilities, one as an intentional Prometheus manager-fixture conflict,
and five as possible product/livepatch interactions requiring focused
native-versus-loaded discriminators. The composite `kernel/vpsadminos` case is
not an independent cause and remains deferred until the CPU and positive ABI
families close. No test was globally waived. Design authority for the current
two-track remediation is `design.md` lines 8990-9160, SHA-256
`51719a4e6fe86f61faaebee7beca0c51aa0c5ff2d22a67f2d810f4d56d3cb9e1`;
the accepted O5 amendment is `design.md` lines 9162-9387, SHA-256
`48ff2325d7397e26af4e8a6e597f63400fb9068d2e1ec26356e1b2c76fbc5c48`.
Implementer0 completed the atomic exact-kernel registration, file-capability
split, aggregate de-duplication and isolated Prometheus fixture package at
amended head `0581d1c6...`. Its first review did not accept the absent mount
namespace and the first rerun found the wrong systemd PID authority; both
corrections are folded into the same unpublished owner, no runtime path was
released before review, and the second retained reviewer rerun accepted the
final source with no findings. Its three focused runtime paths will run only
after the active CPU discriminator is terminal, avoiding concurrent local VM
resource interference.
Implementer1 owns the read-only CPU-view and syslog-namespace
native-versus-captured discriminators in a separate clean worktree bound to
exact published head `6841a09b...`; no broad suite is admitted. Its first CPU
native attempt stopped before VM start because the long retained state path
made an OSVM UNIX socket 158 bytes, over the 108-byte limit. A separate R2 is
released only after statically proving every generated socket path fits with
margin under a short fresh state root. R2 reproduced the exact CPU-view v1
unbounded `/proc/cpuinfo` processor-0 stream in the native guest with no
livepatch module or taint, closing v1 as positive target behavior. CPU-view v2
also reproduced the exact native no-EOF processor stream with no livepatch
presence, so O5-B is count-closed 2/2 as positive target behavior and neither
patched CPU comparison is needed. Both syslog rows also reproduced the exact
initial-versus-container namespace identity mismatch on native 6.12 with no
livepatch presence. All four direct rows are therefore count-closed as positive
target behavior. Only the three prescribed patched `kernel/vpsadminos` filters
were admitted to confirm aggregate consistency. The first filter loaded all four
captured modules, passed examples 1-72, then produced a `LIVEPATCH`-tainted
general-protection fault in `__bitmap_weight <- show_cpuinfo` at the same
above-host-capacity CPU-view boundary where native execution had only timed out.
This direct/aggregate disagreement is blocking: later filters, O5-A focused
runtime and the ownership follow-up were held for exact source/configuration
comparison. That comparison proved one 6.12 target defect: after the test asks
an eight-vCPU guest for ten virtual CPUs, `c_start()` accepts the no-next-CPU
sentinel against the requested count instead of `nr_cpu_ids`, yielding the
native repetition and the patched run's invalid topology-mask fault. None of
the four manifests replaces this path. No further CPU VM run is useful.
O5-A2 is adding same-ID 6.18.49 CPU-view v1/v2 owners and removing their two
aggregate duplicates in the same unpublished ownership commit; required final
counts were 319 scripts, 293 eligible plus 26 excluded, and 86 eligible
definitions. A parallel source comparison then proved the remaining aggregate
`syslogns` VM redundant: both independent native start paths already establish
that `osctl ct exec` joins the host syslog namespace, and no captured module
replaces syslog/setns/exec behavior. O5-A3 is folded into the same committed owner:
same-ID 6.18.49 `kernel/namespaces` and `osctld/direct-start` wrappers plus
removal of the duplicate aggregate script. Retained final metadata proves 318
scripts, 290 eligible plus 28 excluded, and 84 eligible definitions. The final
mandatory review of head `3fa615c2...` found no source/test defect, but one
Important README sentence inverted the syslog invariant. The exact prose is
corrected in amended head `d9c0eff2...` with normal hooks; narrow reviewer
reconciliation found no remaining findings and accepted the complete O5 source.
Only the shared native ct-chown, exact 6.18/ZFS ct-chown and Prometheus
real-stack-versus-isolated-fake runtime gates are released, serially with a
first-failure stop. Their preflight stopped before launch: the final source has
no current-head plan/capture, and Prometheus must consume real selected-stack
manager metadata rather than relabeling the retained `6841a09b` evidence. A
no-push current-head discovery/capture must prove the same four signed producer
identities without rebuilding them. Unrelated TestRunner
VMs also currently hold local resources and were not touched. No more CPU or
syslog VM runs are authorized; unrelated rows remain skipped.
The accepted continuation is `design.md` lines 9641-9816, SHA-256
`0826a796b8d265943f08a08cf7803d159e402f80de592fe155daea35135947d2`.
It is released to the existing O5 owner: exact plan comparison, signed public
119-path proof, no-build canonical capture/verification, then the three serial
focused tests once unrelated VM resources are free.
Stage 1 passed with exact plan identity after deleting only `sourceRevision` and
the exact four producer pairs. Stage 2 proved the signed public 119-path set and
all four raw NARs, then stopped before capture because one pre-existing local
source tarball has identical NAR content/references but lacks the public
store's deriver/signature metadata. No capture or test started. The design owner
is deciding whether local content identity plus separately retained signed
public provenance is the correct Nix boundary; no metadata repair or retry is
authorized meanwhile.
The accepted split-authority continuation is `design.md` lines 9818-9892,
SHA-256 `dacc985e0f1c11a77ab9b80b7b02c9de0d9a9934eeca640683d338a140557f2d`.
It preserves signed public provenance, verifies all local content separately,
keeps strict producer deriver/NAR identity, and permits only the proven local
registration variance for the one pre-existing source tarball. One retained-
receipt continuation is released with no copy, repair, build or publication.
That continuation exited before verification/capture on an invalid `jq all`
iterator in its ignored collector. All preceding retained-hash, exact-key and
content-map gates passed; no store or product effect occurred. A syntax-only
correction is released only after compiling and exercising every driver `jq`
program against positive and refusal fixtures before a fresh watcher starts.
Result closure failed as expected because no qualification receipt was accepted.
The unpublished Ceph-subtraction
commit `dab712c762848547d410381daf728b73bc2b97c9` is absent from active ancestry
and retained at `refs/backup/2026-11-23-pre-hybrid-qualification`.

The settled policy keeps eight generic AMD/Intel lifecycle rows and fifteen
targeted AMD operation rows selected for directness, determinism and low
fixture risk. It restores the five reviewed Ceph source fixes without making a
Ceph cluster fixture a release gate. The planned final source catalog has 38
fixes, 43 payloads and 23 qualification rows. KVM fixes remain assessed for
relevance but default to native update/defer and exclusion from livepatch
batches. A named user opt-in may admit one bounded source-review and
object/CDO feasibility attempt; any unsupported, entangled or platform-gap
result returns the fix to native update rather than another adaptation loop.
Design authority is `design.md` lines 7876-8343, SHA-256
`e73313676fcc9beb3d8fa7821e3ec7eadb134c0e7d350570eac141cc608e4587`.
The committed catalog contains 38 fixes, 43 payloads, 15 targeted AMD rows and
eight generic AMD/Intel rows. Quick catalog, planner, closure, documentation,
formatting and no-realization evaluation checks passed. Mandatory review's one
validator compatibility finding was corrected in the amended hybrid owner; the
rerun found no Blocking, Important or Advisory findings and accepted the
source-policy deliverable. The clean final topology proved release 1 byte-exact
and reusable. One fresh release-2 realization completed successfully, but the
first structural collector stopped because four catalog/manifest function or
prerequisite sets contain identical members in different order. Sorting by
semantic identity makes the complete arrays byte-identical, and the artifact
closure reports no mismatches, but the artifact remains unaccepted under the
package hard stop. A single reuse-only normalized collector was then admitted:
all normalized fixes/functions, expected and actual imports/relocations, 39
payloads, 220 CRCs and the specialized checks through extack matched. It still
stopped because it required the `filter.o` create-diff-object invocation in the
producer's internal log, while that exact invocation exists only in the
retained outer watcher log. The user subsequently directed continuation. A
separate, one-run reuse-only collector bound the exact derivation, output, NAR,
both logs and the filter/GSO command traces, then passed all structural checks.
Release 2 is accepted without a rebuild. Fresh release-3 and release-4
realizations and full inspections passed serially against their exact
predecessors, with no collateral or unexplained closure. All four members are
now structurally accepted. The target page records that status at reviewed
head `0b680226df10e0eff6994cf4771d538bf464fdf5`; its no-realization comparison
reproduced the exact four producer tuples. A local capture verified those
inputs but correctly lacked the runner-only cache credential. The reviewed
feature head is now fast-forward published. Push-triggered run `45376108870`
completed discovery and the runner-owned capture in 1h24m46s, including exact
producer realization, fresh capture verification, signed public-cache closure
publication and top-level proof. This confirms the earlier local SSH failure
was only the expected absence of the runner-owned cache credential. The first
runtime row, AMD aged-transition, passed in 7m53s. The remaining 22 rows plus
affected ordinary CI are queued for the serial qualification runners; no
failure, retry or second dispatch exists. No default-branch integration,
deployment, activation or rollout is authorized or in progress.

### Prior qualification chronology

Architect0 completed the resume design at SHA-256
`8202e33b3f963959b01c58c28a5e35c29133a8eccd3a4e2d95946b1c9f8f5e04`.
Implementer1 committed the bounded controller implementation on reserved branch
`qualification-resume/2026-11-23-livepatch-qualification-resume` at reviewed
head `67dab0ef06739d6abf4c2b6d3ff9a923f992f7b4`/tree
`b5ac00afed30bbab9ca961712a6cb90c61bfffb8`, with parent `72f2173d...`.
The one-commit/four-file change imports and revalidates the immutable attempt-1
plan, capture and accepted result, derives exactly 83 pending dedicated rows,
runs the incomplete ordinary set once, and requires exact 84-row closure. It
does not recapture modules or change ordinary campaigns. Actionlint,
ShellCheck, focused positive/negative provenance fixtures, branch-trigger
checks, the final Nix qualification check and declared commit hooks passed.
Retained reviewer0's mandatory affected review initially found a missing
current-run capture download. The same unpublished commit was amended with the
exact resume-only handoff and a focused inter-job fixture; all download actions
were also advanced consistently to compatible v8. The rerun review found no
remaining findings and explicitly accepted the source-only controller.

Root published only the reserved controller branch; its namespace is excluded
from automatic push qualification. Manual run `45147480117` stopped twice in
the first provenance step because GitHub's jobs API timed out on the 88-row
`per_page=100` response. Implementer1 added reviewed child commit
`32119370265011508c37769b71b3d8f023b3e9d0`, which pages only the jobs endpoint
at 25 while retaining artifact pagination at 100. Its focused 88-row fixture,
quick checks, Nix qualification check, hooks and mandatory affected review all
passed with no findings; the child was fast-forward published.

New exact run `45149994007` proved that pagination correction: provenance and
all three source-artifact downloads passed. Discovery then stopped before
capture, ordinary CI or dedicated workloads because `actions/download-artifact
@v8` extracted the sole matching result artifact directly into `resume/results`,
while the verifier expected the artifact-named subdirectories used when more
than one artifact matches. The job log and official action documentation close
this as an extraction-layout mismatch, not product, capture or runtime evidence.
The resulting narrow published-history-preserving child accepts direct-single
and named-multiple layouts while preserving exact service inventory,
provenance, digest, symlink, expiry and result verification. Default-branch
integration, deployment, activation and rollout remain unauthorized.

That correction is now complete at child commit
`2a8e775bec35ac2f4897036d27ad7cb527e65b2f`/tree
`5e5e1837b968fd366c51c73d4919fe29e2ce361b`. Focused direct-single and
multi-nested fixtures, quick checks, one Nix qualification check and declared
hooks passed; retained reviewer0's complete three-commit final review found no
findings. Root fast-forward published the reviewed child after the pre-push
hook passed in the declared Overcommit 0.76/Ruby 3.4.12/Git 2.54 environment.
Exact resume run `45152310941` was dispatched with the unchanged attempt-1
source/evidence inputs. It passed provenance, the 25-row jobs pagination, all
source-artifact downloads, direct-single result normalization, capture/result
verification and accepted-result import. Discovery then stopped before artifact
re-export or workloads because resume mode had written pretty-printed
`matrix.json` through the single-line `$GITHUB_OUTPUT` form; GitHub rejected its
second line as `Invalid format`. Implementer1 completed the bounded
output-format child at reviewed commit
`e162be9a075d98178b26e0d6abcaea9ce68f112f`/tree
`af53cb5fb727ffcdf0353032d1a10d2e9f0ce0e2`: both common matrices are
serialized with `jq -c`, and the focused fixture executes the real discovery
block, enforces exactly six one-line output records and proves both downstream
matrix values equal their source JSON. Quick checks, one Nix qualification
check, declared hooks and retained reviewer0's final affected review all passed
without findings. Root fast-forward published that child with the exact
declared Ruby 3.4.12 / Git 2.54 / Overcommit 0.76 hook environment.

Exact resume run `45155619140` is the sole current campaign, bound to controller
`e162be9...`, product `72f2173d...` and the unchanged attempt-1 source/evidence
inputs. Discovery completed successfully, proving the 25-row jobs pagination,
v8 direct-single result import, six GitHub output records and downstream matrix
consumers in the real service. The resume capture-alias job also completed
successfully without rebuilding modules. Ordinary CI and the Intel
aged-transition row entered first, then the fail-fast-disabled matrix continued
serially. The first 21 newly executed dedicated rows passed. AMD Ceph
dentry-lease bounds row `137635423964` then failed in its exact oracle before
any livepatch operation: module closure and kernel checks passed, the Ceph
monitor reached quorum, but the live `ceph-osd` process never became `up/in`, so
`ceph-livepatch-operation prepare` timed out after 151 seconds. Retained
artifact `14819424852` binds the failure evidence; this is an AMD oracle
environment failure and does not establish patched Ceph behavior. The Intel
counterpart and every other completed Ceph row then failed as well: all ten
Ceph AMD/Intel rows are unsuccessful and require retained-artifact comparison.
Ordinary qualification separately failed after its 350-minute active-stack
timeout, with widespread test timeouts and a refusal to clean while test
processes remained. Independent current-head CI run `45155532247` also failed
its `system/install` and `system/install-zfs` tests. The qualification campaign
therefore is not release-ready. It continues under the reviewed
`fail-fast:false` design with 41 successful jobs, 11 failed jobs, one active row
and 33 queued rows; no rerun has started. Superseded automatic CI runs
`45147430035`, `45149953653` and
`45152259453` were cancelled only after their differing old controller heads
were verified; the current-head CI and this qualification run were left
untouched. No second resume run, default integration, deployment, activation or
rollout has started.

**All eleven proposed direct-KVM additions are deferred; existing non-KVM scope
and the independent CVE-2026-99283 correction remain active.**
The count-closed reconciliation at design SHA-256
`23073a94c722a68fa9f7401e3537c000ecdbb460d782fdd331339274382ce8a4`
maps all eleven direct-KVM CVEs to accepted object outputs. It originally found
only 64283 independently complete, but that fix is now deferred after its
bounded admission harness exhausted the no-rerun limit. Nine other cases remain
deferred because their objects were never compared, their closure is incomplete,
or their accepted atomic CDO output co-emits an unfinished correction. No
further slow KVM adaptation or comparison sweep is authorized. The user asked
to address 99312 if possible. Its source and full-set `kvm_vcpu_reset()` CDO
result are complete, but its accepted atomic `x86.o` output also emits
unfinished 99082 functions. Architect0 completed one retained-evidence-only
design to determine whether a 99312-only source plus exactly one reviewed
`x86.o`/parent/CDO attempt can produce an independent output. No broad carrier
sweep or iterative adaptation was permitted. Architect0 completed that design
at SHA-256
`f7be3db2d77744b6177e706ca11bf5e28707e514270b2834d73a1a80cf63ed36`
with a supported boundary: native plus only 99312 and a reset-local x86
adaptation; the sole permissible emitted function is `kvm_vcpu_reset@0`.
The later bounded 64283 assembly produced its subset parent but exhausted the
explicit no-further-repair collector budget before local-symbol/CDO-output
admission completed. Root therefore deferred 64283 rather than repair and rerun
the evidence harness again.
The reviewed 99312-only package then reached its one permitted diagnostic, but
the no-execution dry Kbuild preflight entered syncconfig and the retained
`kpatch-cc gcc` wrapper reported an unknown compiler before emitting a command
plan. The no-fixture-repair/no-retry rule therefore deferred 99312 without
compiler, linker, parent or CDO execution.
The independent CVE-2026-99283 conntrack correction remains in the existing
36-CVE scope and is not a KVM addition.
Architect0 owns read-only post-KVM reconciliation
`a3d2444a-fafd-47ab-a735-2aa7de712b88` to identify the smallest uncompleted
non-KVM release gate without repeating accepted D6 artifacts/capture or crossing
the explicit default-branch integration/publication/deployment boundaries. No
build, runtime or external mutation is released by that reconciliation.
Architect0 completed it at design SHA-256
`a2a53b5261a261396c132e50b4e8f5076a32a4dfd6974b24de67dfab43a88cd4`.
Historical `.3/.4` source bytes remain accepted, but their modules/captures are
not final-reusable because the corrected second CVE-2026-99283 payload changes
`.2` and thus their predecessor stack. Retained producer table `cc4bb209...`
requires reusable `.1` plus fresh `.2-.4`.
- Root released serial local artifact refresh to implementer0 under assignment
  `92794867-7ce2-44c4-b5d3-d22ff259b489`: no-realization exact-head discovery
  first, then fresh `.2`, `.3`, `.4` realization and complete structured
  inspection with a stop boundary after each. `.1` must not rebuild. Source and
  target-page edits, capture/runtime, CI, publication, integration, deployment
  and all KVM work remain held.
- No-realization discovery passed at exact clean app
  `5338a562254d3d53df55993b49231412639a6ef3`/tree `d1ae521d...`, lock
  `c014c39d...` and native `1dfea587...`. After removing only
  `sourceRevision` and normalizing worktree-root path strings, plan, catalog,
  matrix, counts, member order and producer table are byte-equivalent to the
  accepted authority. Table SHA `cc4bb209...` and all four tuples match:
  reusable `.1` `q8vw->z8zb`, fresh `.2` `bz6sl->jl644`, `.3`
  `60pip->4jy2`, and `.4` `i81hh->xd554`. No realization occurred during
  discovery. Owner0 is proceeding only to `.2` dry-graph admission and one
  fresh watched realization/inspection; `.3/.4` remain held until it passes.
- Fresh `.2` realization/inspection passed. One Luna/low watcher built exact
  `bz6sl...drv -> jl644...out` in 1,661 seconds with exit 0 and no surviving
  process. Module `lp_612113_2_c8652e524827.ko` has SHA-256
  `ec9fa7de58193c1f3337a840bdf39ce25abb9ee2de0bacbb8c1c49bc4f5b780e`;
  NAR is `sha256-1VDWMdxtMXzkrtsVUAS+W3HNqai51dbr6xs8apodmXs=`.
  The exact 34-fix/39-payload manifest, 61 redirects, 359 imports, seven
  relocation sections, 220 CRCs, helper/data/key closure and all specialized
  BPF/pivot/D17/wait/filter gates pass with no collateral or skipped import.
  D5 is now
  `f37804fe496e6b993013e39985d5472cb05db24979561d9188bf42d30194da70`.
  The serial `.3` dry graph/watcher is now eligible; `.4` remains held until
  `.3` passes.
- Fresh `.3` realization/inspection passed. GC had removed the discovered drv,
  but clean-head evaluation rematerialized the identical `60pip...drv ->
  4jy2...out` tuple; its dry graph contained only three generated inputs plus
  the `.3` producer. One fresh Luna/low watcher exited 0 after 1,598 seconds.
  Module `lp_612113_3_e2dc065321a2.ko` has SHA-256
  `ba451fd9cbe6ce4e46fde99d77a02649f5d41ba1b23c5881c9186ef153b51a47`
  and NAR `sha256-SqCK+IzlB3fg4wzgNYHgRpWXNGgEMxIBHf7CCgLLqdE=`. It
  binds the fresh `.2` predecessor exactly and passes the two-payload manifest,
  five redirects, 13 imports, two relocations, 50 CRCs and framework/state/
  callback closure with no shadow import or helper/data addition. D5 is now
  `b5b6b36ce881dceb422f1e328b0aad5724c3156f83734a4bce2e047fd2811d0a`.
  `.4` is the final serial artifact gate and is now eligible; capture/runtime
  remain unclaimed and held.
- Fresh `.4` realization/inspection passed. One Luna/low watcher built exact
  `i81hh...drv -> xd554...out` in 1,591 seconds with exit 0 and no surviving
  process. Module `lp_612113_4_44bda87793df.ko` has SHA-256
  `80fc207c73c0ee910fd9a85ceccde2568a75c124597f421f193b560fdd8c0c95`
  and NAR `sha256-X55PnITqoeQ2Qkg26LN4JXAncrhKO74nOp3N/DjqFWs=`. It
  binds the fresh `.3` predecessor exactly and passes the one-payload manifest,
  two redirects, two framework imports, one relocation section with six
  records, 22 CRCs and framework/state/callback closure. No shadow import,
  skipped import, helper/data addition or `.3`/`.4` function overlap was found.
  The serial producer/structured artifact refresh is complete; `.1` was reused
  and `.2-.4` were freshly realized and inspected. D5 is now
  `b310eb54da61b69101d44efd0daba5e1b32d947150a3c3257055d31086474b2a`.
  The next package updates only the pending `.2-.4` target-page artifact status
  and runs scoped documentation checks and review. Capture, runtime
  qualification, CI, publication, integration, deployment and rollout remain
  unclaimed and held.
- The target-page artifact status update is complete at clean application head
  `72f2173dca5997bb24b9539819a7a0bfc5cb3da9`/tree
  `32e60db4582315a433d2e8add1fa6ed94513311e`. Its sole path is
  `docs/os/livepatches/6.12.113.md`, SHA-256
  `586651e79f17ab88a8032f2c86bc84f58087ac859690c7dbfdee11bf0f4a97b6`.
  Strict MkDocs, whitespace, protected-fact/stale-claim checks and declared
  hooks passed. A final clean-head no-realization evaluation reproduced producer
  table `cc4bb209...` and all four exact drv/out tuples; no artifact was rebuilt.
  Mandatory final affected review by retained reviewer0
  (Daybreak/xhigh/read_only) covered General and Risk/compatibility and found no
  Blocking, Important or Advisory findings. It confirmed the page records
  producer inspection without implying capture, runtime qualification,
  availability, activation, deployment or rollout, and preserves all transition,
  rollback and recovery constraints. The next released unit is one fresh exact
  four-member capture using reusable `.1` and the newly inspected `.2-.4`, with
  signed public-closure/top-NAR proof. Publication, CI, integration, deployment,
  activation and rollout remain held.
- That four-member local capture completed and verified against clean head
  `72f2173d...`, lock `c014c39d...`, producer table `cc4bb209...`, all four
  accepted outputs/modules and the exact 119-path requisite union. Capture
  SHA-256 is `25f6c07e...`; verification receipt `fc021b03...` reports
  `verified:true`. The first external proof step then stopped before any public
  generation was added because `push@cache.int.vpsadminos.org` rejected the
  workstation's SSH credential. No recursive public closure/signature or four
  top-level NAR equality claim was made. D5 is now `b8f786cf...`.
- The repository's reviewed GitHub qualification workflow owns the required
  cache credential and performs the same signed public-closure and NAR checks.
  Root therefore signed the unchanged Overcommit configuration with the retained
  Ruby 3.4.12 / Overcommit 0.76.0 bundle and published only the feature branch,
  guarded by the exact old remote head `0091e151...`. Remote and local feature
  heads now both equal `72f2173d...`; no default-branch integration occurred.
  Automatic Livepatch qualification run `45086108111`, attempt 1, workflow
  `418457006`, is bound to that exact commit. Discovery and the 67-minute
  capture/public-cache proof passed, and the AMD aged-transition row passed.
  Runner3 ordinary and Intel aged jobs stopped in prepare-state before capture
  download or test execution because nine processes from completed run
  `45022776552/1` remained. Their exact ownership was proved; cleanup terminated
  only those processes under the runner lock, and the repository prepare-state
  guard then passed with zero conflict. The terminal snapshot has no matching
  test process, active-job marker or `Runner.Worker`; the runner service remains
  active. Failed-job rerun cannot reuse attempt-1 artifacts because workflow
  consumers request plan and capture names keyed by the incremented
  `run_attempt`, while successful discovery/capture jobs are not rerun. Manual
  dispatch also always rebuilds discovery/capture and cannot select source
  attempt or rows. No rerun was dispatched. The campaign remains incomplete;
  architect-owned resume design must explicitly bind the accepted attempt-1
  capture and run only the remaining rows.

Owner4 confirmed that the non-KVM D6 request-socket source packet was already
complete at isolated head `63db98eaa34a8cbe6b65e618e382e63c8f73844d`
(tree `691678f2...`) with the accepted one-path target-page commit and page
SHA-256 `6e2d21aac822ea45ef2554fe4e74ecb91d02aa5f2861ba2e6209c44173af0e28`.
The stale resume assignment made no mutation and is satisfied by that retained
packet; recreating or recommitting it is prohibited. Main transfer, artifact
realization and runtime work remain separately held.
The terminal run compiled only reviewed `vmx/nested.o`, admitted the refreshed
Intel diagnostic parent with the exact 362-export/import/CRC contract, and
produced a nonempty CDO output at status 0. The emitted closure contains only
`vmx_get_nested_state_pages`, `load_vmcs12_host_state`, and
`nested_vmx_enter_non_root_mode`; all 17+9+10 unsupported eVMCS jump sites are
gone. The watcher wrapper exited 1 only because its final collector expected
the parent-local `__kvm_is_using_evmcs` key in the ordinary undefined-symbol
list. The output correctly records it as `kvm_intel` local symbol position 1
in `.kpatch.symbols`, while `static_key_count` remains the configured global
import. No rebuild or CDO retry is required. Accepted output SHA-256 is
`13180e78afd83a00688b8e3c871aabb6b045ca38e2ba278cfc57b881c949f982`;
D5 is `297913ed474a24c75a5cd6f8f7f8548416e6c49dd334bcdec05c76488df736f1`.
Root accepted that result and released only the preplanned read-only
`mmu/mmu.o` CDO gate to owner1 under assignment
`07b1264e-a0cf-4d75-a7bb-5191c5e9b133`. It reuses exact native/current
objects and patched `kvm.ko`; no source materialization, build or relink is
authorized. A refusal at the known `cache_reg` site stops for a bounded
MMU-local design, while a pass parks before the remaining 32 comparisons.
Owner1 completed the VMX collector correction with exact two-descriptor receipt
`4cc3c20e...`, then passed the complete MMU no-execution admission under driver
`65bc06cc...`. The first preflight stopped before CDO when saved environment
overwrote the receipt variable; the corrected driver isolates that import and
passed exact object/parent/tool/environment gates. One fresh Luna/low watcher
then ran only the admitted MMU CDO and stopped status 1/no output on exactly one
unsupported module-owned `__SCK__kvm_x86_cache_reg` call in
`kvm_mmu_page_fault()+0x4a1`. No retry, later row, source change, build, relink
or accepted-output mutation occurred. D5 is now
`10ed0f5628969b3ae01b958b2328a11ae7e538f3c9ee92dd37ffd1aed33d07c2`.
Architect0 owns one bounded MMU-local supportability decision under assignment
`45a5591a-e6eb-437b-a064-203fb782b539`; shared-header/TU-wide conversion and
further execution remain prohibited. Architect0 completed a sufficient local
design at SHA-256
`80be6f4290d62b2127cb8082c274cc56b6e7074386c187c5747ace0f45fb177f`:
translate exactly the inlined RIP register read in `kvm_mmu_page_fault()` with
the already reviewed typed `KPATCH_STATIC_CALL(kvm_x86_cache_reg)` helper pair.
Root released only the committed `mmu.c` plus existing canonical-payload source
unit to owner1 under `be433035-aeeb-4c8f-ad0c-02f279eae9ee`. Source replay,
quick checks and mandatory affected review precede all compilation; the prior
MMU object/parent/CDO refusal remains authoritative until then.
Owner1 completed the source unit at clean Linux
`f3dedb0850c8b2b862b94e2aa4b0eb87c34f51eb`/tree `27bd0b44...` and application
`a2643c6cbf6641ddf8a8eb2f4f763377894273f2`/tree `a7a4a64d...`. The exact
`mmu.c` +20/-1 delta, canonical payload, zero-fuzz replay, strict checkpatch and
declared hooks pass; D5 is
`879795343f9c666d455f10762a76c5daaaeef6fe7356d0a0ec0c8d49443cc7a8`.
Retained reviewer0 owns the high-risk mandatory affected review under request
`0b572c5d-f847-4ab4-8091-f3dedb0850c8`. The completed review found no Blocking,
Important or Advisory issues across General, Architecture/repetition,
Scope/proportionality and Risk/compatibility, and accepted the source-only
component. Root released exactly one post-review `mmu.o`/`kvm.ko`/MMU-CDO
diagnostic to owner1 under `46590ad7-af30-412d-a284-f3dedb0850c8`; remaining
comparisons and all artifact/runtime work stay held.
Architect0 identified the provenance loss as its earlier GNU `objcopy`
inspection rewriting both retained `x86.o` inputs in place. Design
`225acbaa3b04b54b7177895acbbcef0b92fe6a3ced538d4bb942e27e57f3bc4b`
rejects those compacted objects and permits exactly one native owning-Kbuild
reconstruction. It must reproduce the accepted 5,112,240-byte
`34f6f3dcd2ebf71aa10e1f89db05a0d9a6377814ecabd0bb8d051d2804876be8`
object, its exact command/dependency records, the other 48 native rows and the
unchanged original parents before any patched action. Root released owner1
under assignment `65ac102e-65ac-49e8-8444-cb38d7c2464a`; only after that exact
milestone may owner1 materialize final reviewed `x86.c`, rebuild patched
`x86.o`, refresh/admit patched `kvm.ko`, and run the x86 CDO comparison once.
No native relink, broad object search, later-carrier CDO, producer or runtime
work was released by that recovery package. Root stopped the reported whole-evidence hashing process at
its safe read-only boundary; explicit manifests and paths are authoritative.
At the user's request, owner1 supplied an exact recovery-independent allowlist
and root deleted 18 superseded attempt2-attempt7/preflight roots. The irreversible
cleanup removed 37,599,150,080 bytes and raised available filesystem space from
24,051,982,336 to 61,600,903,168 bytes. Attempt8, current parent/CDO receipts,
source-review receipts, retained tools and both compacted x86 objects remain.
Owner1 resumed under continuation `2a759ba0-c9cc-44d3-a095-7a0fac360096`.
R1 then rebuilt the exact accepted 5,112,240-byte `34f6f3dc...` native
object and exact `5e0ffcd1...` dependency record, but the hard gate rejected
the regenerated command because its sole difference was saved-env
`-I/build/kpatch-build/kmod/patch` instead of attempt8's retained absolute
header path. The driver preserved the exact candidate, restored the forensic
`1aed1748...` state and ran no patched action. Root verified the one-token
cause directly against the retained attempt8 script and released R2 under
`b6d752fa-bd0e-4b85-8a61-14d0b6a14280`. R2 proved the exact accepted command
bytes without mutation, then completed its single execution successfully. It
restored native `x86.o` `34f6f3dc...`, compiled reviewed patched `x86.o`
`8b6ffa75...`, admitted patched `kvm.ko` `eee30481...` with exact 362 exports
and the designed import delta, and produced x86 CDO output `579e327f...`
(3,041,280 bytes). The exact emitted union is
`emulator_read_write_onepage`, `kvm_vcpu_reset`,
`prepare_emulation_failure_exit`, and `vcpu_is_mmio_gpa`; no unsupported
jump/static-call section or unexplained function remains. AMD/Intel parents
are unchanged and the other 36 comparisons have not run.
Root released the remaining sequence under `82f81a13-af01-4660-acb5-a9de588e75fc`.
Its exact preflight passed; `regs.o` then passed CDO status0 with output
`8fae8a8e...` and emitted `__set_sregs_common.constprop.0` plus `kvm_set_cr8`.
The next ordered `svm/nested.o` comparison stopped status1/no output on one
module jump label in `enter_svm_guest_mode()` using `kvm_has_noapic_vcpu`.
VMX and the remaining 33 did not run. No retry or source widening followed.
Architect0 owns the bounded emitted-dependency disposition under
`efa9a22c-c6ac-47dd-9c1a-e9ba453c35de`; accepted x86/regs evidence is retained.
Design `d7d4953351c17a843cc2277c5b5c7e67597d5cc564186fcdec09acb1a271b05a`
count-closes the SVM translation unit at four security-carrier functions and
one unsupported KVM-state jump entry. The entry comes from the
`kvm_vcpu_apicv_active()` predicate in the real 46071
`enter_svm_guest_mode()` emitted carrier. The sufficient correction replaces
only that call with the already reviewed ordinary `kvm_has_noapic_vcpu` key
expression; broader `lapic.h` conversion remains rejected. Root released the
one-call consolidated source/payload amendment to owner1 under
`dd7f169c-02dc-4d36-82ab-70cd5ad9aff0`; rebuild/CDO work remains held for
affected review.
Observer concern `k4b-special-section-first-failure-loop` identified the risk
of another edit/rebuild/first-error cycle while VMX and 33 carriers remain
unexamined. Root accepted the sequencing change, stopped the unrelated
nine-minute recursive `/nix/store` search at its safe read-only boundary, and
held owner1 before source mutation under `49ada433-595f-4d3b-a400-5be6ced82023`.
Architect0 completed the finite retained-object inventory under
`221c59d8-34eb-4926-995e-58a084ae5e15`; final design SHA-256 is
`daea3c091d0bf0cce7353d5c5aa9ae0daa63a06e4c143d0dca35895cee86ab04`.
The first collector deadlocked on its output pipe and was retained only as a
failed setup. The corrected file-backed receipt `b3f894dc...` count-closes 34
unrun rows: 28 have no allocated/CDO-relevant delta and six objects contain
nine source-candidate functions. Exact site receipt `51f7e4c4...` finds 17
unrun VMX eVMCS jumps and one MMU cache-reg static call, but the retained
evidence does not support a narrow source-local translation for either before
an actual CDO refusal. The combined source boundary is therefore SVM-only:
release the single `enter_svm_guest_mode()` ordinary key-read hunk, review it,
then rerun SVM first; VMX and MMU remain ordered fail-closed CDO gates.

Owner1 completed that source unit at Linux
`15fb9def15406f868cb3192120548615b7c1d62c`/tree `8641a259...` and
application `71d3e57c7d38ac014ec2b05b39c79bd2e666d267`/tree `60dccfe4...`.
Exact replay, canonical payload identity, strict checkpatch and mandatory app
hooks pass; D5 is `ec64d6fb...`. Root classified the committed source-only
change high risk because it affects host KVM execution and active-VM
forward/reverse transition safety. Retained reviewer0 now owns final affected
review `8f032fb1-ce61-48ae-ae2d-5dda933e21d1` with General,
Architecture/repetition, Scope/proportionality and Risk/compatibility lanes.
Report `d61fc8d4-51c4-4ac2-9d4e-15fb9def1540` accepts every source and
compatibility lane but leaves one Important General finding open: the final
message reintroduced obsolete v1-v4 development-process prose despite the
clean consolidated history. Step 9 remediation is limited to deleting that
paragraph, regenerating the canonical payload and rerunning focused identity
and hook checks; the reviewer explicitly requires no lane rerun. No rebuild or
CDO is released before that finding is reconciled.

Owner1 completed the exact step-9 boundary at Linux
`f0a006350ad2b16b1ccb084710b1beefb31a74b8` with unchanged tree
`8641a259...` and application
`b2eaae5c0cf8157c836d4376cb65d77e96274435`/tree `b3e98d46...`.
Root directly verified the identical Linux tree, absent development-history
paragraph, retained SVM final-state rationale, exact one-path app ownership,
canonical payload SHA-256 `7156e6f7...`, and reviewed/final source-section
identity `8dda874d...`. Focused receipt `83738357...` and mandatory hook log
`5451d251...` pass; D5 is `dbc09c2b...`. The Important finding is closed
without a reviewer rerun because no source hunk or reviewed behavior changed.

Designcaec3d4 closes the R2 mismatch: normalized dependency paths identify20
carriers, of which19 required compilation; pmu_intel was already current. The
eight indirect byte changes are accounted for as nonfunctional debug/diagnostic
metadata, with functional no-collateral checks retained. Owner1's complete
reuse-only admission accepted native49 and native parent/import authority, then
stopped before any watcher or CDO because current patched regs.o added an
unlisted __x86_indirect_thunk_rax import. Architect0 closed the complete
all49 object/function/relocation/provider matrix at designdccb1e87. Root
accepted that correction and resumed owner1 under1f8e1931. The corrected
all49 admission then disproved dccb1e87's no-x86-thunk claim: x86.o adds11 rax
PLT32 relocations in the two reviewed replacement functions. It stopped before
parent acceptance, watcher or CDO and changed no object. Architect0 owns the
count-closed x86 artifact correction under ed95fc7b. Root accepted the final
design5bedffcc and resumed owner1 under820027e3. No rebuild or source change is
released. Owner1 stopped the already-running broad r3 scan safely, proved the
exact29-row matrix in5.2 seconds, reused unchanged native authority and admitted
the existing current parents under r4. Native49/original parents and the
successful header probes remain reusable. Reviewed Linux53caf067/app8f296d19
are unchanged. The first CDO-only watcher stopped before comparison because its
launcher selected but did not source the exact saved kpatch environment, leaving
BUG_STRUCT_SIZE unset. Root verified the frozen export and released only that
launcher correction under9048d646. The corrected launcher passed its exact
saved-environment preflight, then x86 CDO substantively refused the emitted
`prepare_emulation_failure_exit` replacement because it contains a module-owned
`__SCK__kvm_x86_get_exit_info` static call. No output or later CDO result exists.
Architect0 completed the bounded source/ELF/transition disposition under
design `e3214cf8f353c558ae6ba0d46b4dcedac90d93c086e68e78ed7c014dca7f295b`.
Root accepted its single mandatory `get_exit_info` conversion and released only
the consolidated source/payload amendment to owner1 under9dd1c470. Owner1
completed clean Linux `bd84d5863b054a78e5e89eccf4c2261f9c434697` and app
`76e2e7017d25321cb0c221ef33785af8cc5612f5`, with exact canonical replay and
quick checks. Root assigned the high-risk affected review to retained
reviewer0 underf988958d. Compiler, parent and CDO execution remain stopped;
emitted closure acceptance is pending.
Reviewer report `4a66d2e8-9b45-46fc-a1d9-bd84d5863b05` accepts all source,
architecture, scope and transition behavior, with no Blocking or Advisory
finding. Its sole Important finding is permanent-history fidelity: remove the
superseded v1/v2/v3 development chronology and record the final fortify-string
closure cause directly. Root accepted that narrow correction and released only
Linux message plus canonical payload metadata amendment under9f2d53a5. Root's
focused step9 verification accepts final Linux `29240d0b99924377c71d1412e1a0e25c365c4355`
and app `ca5bcb474f3f2d912dd9a6084a1cee8e49b86e71`; the source tree, source
section and stable patch ID are unchanged. The finding is closed without a
reviewer rerun. Owner1 received one bounded x86.o/kvm.ko/x86-CDO diagnostic
release under e03fb2ae, but prelaunch stopped without mutation: retained native
and patched x86.o bytes no longer match their accepted manifests while saved
commands and every other object remain exact. Architect0 owns the read-only
authority/recovery decision under4caa5012. The other36 comparisons remain
blocked.
No loadable artifact, runtime qualification or rollout is established.
The 99283 source completion passed independent review. Root verified the narrow
target-page remediation at `5338a562254d3d53df55993b49231412639a6ef3`
under mandatory-review step 9, closing both the Blocking workload-contract
contradiction and Important stale-artifact finding. Owner3 released its source
and history window. No producer or runtime campaign is released.
AMD, common and Intel source packets are accepted as source preparation only.
The shared KVM helper is committed, checked and independently reviewed. It
claims only persistent same-VM KVM_RUN continuity, with specialized coverage
limits explicit; actual VM execution remains unproven.
The user now explicitly states that vpsAdminOS cannot control users' container
workloads or restart their VMs. Routine activation and supported reversal must
preserve running workloads and system stability. No customer VM reset,
recreation, admission-denial procedure, or historical-clean-state proof is a
normal livepatch gate. Existing damage is a separate recovery concern; a real
unsafe transition still requires a concrete unsupported-suitability finding.
Architect0 completed a2596405; root accepted the reconciled KVM design/state
note and one-file permanent process brief. Root supplied the final prose and
released it to owner3 with the resumed conntrack package under 06ee6000.
Source selection and the independent AMD/Intel payload work are unchanged.

The user replied **"ok, proceed"** after the eleven direct-KVM additions and
the existing 99283 follow-up were explained. Root recorded the contextual exact
source approval in [selection-approval-kvm.md](selection-approval-kvm.md),
preserving the old 36-CVE receipt unchanged. The requested scope is now 47 unique
CVEs, with 52 distinct original/corrective source objects; the authored scope
is still 36. Conditional safety, artifact and runtime gates remain required.
No repeated source-selection question is needed for these named objects.

Architect0's sufficient implementation brief e399c0cf is accepted in
[design.md](design.md#kvm-implementation-brief-approved-direct-kvm-fixes), SHA-256
`d363e5833f543e8284f2d5639087331b146b74d00677a3c0e3e539707b9668ce`
historically, now amended under the user's operating contract at
`2a71f26eccaeb3cd8cbe7a64a13abebca5a1cb699a1aa2bcc2fa344063a7cb94`,
with the initial implementation-interface addition at
`ff509956d0ed95483b77609b1ba8468ef521c9471a7476852d1947175fb031bc`
and its corrected workload contract at
`6474d556caa856c40c0c936069eb15445990c379a463deb8e3ec60994c1d3c18`.
The earlier native-object preparation clarification is `d6f5a886...`; the
current accepted design includes the exact original native-context correction
at `5bae695f1bbb0a5ca033309e2f1a50cc2dd88ada8b3a3a5fd7dec9cda650f6d4`.
The subsequent accepted host-context amendment is
`1c9807f417ae003935f4a7f5634a841a58e0896b9df10f906742ea0b1f69b9e8`.
Its pinned-plugin correction and freshness clarification are accepted at
`e1dec5e280c36523ae5126ce1cc3d6b270d78bc76d4406d793f754e743ecd86c`.
The current owning-Makefile amendment is accepted at
`498d2ad69b7591c0f527cc6af63f1100a6de13e06c2e7cc2a7f01363b260a7d2`.
The current patched generated-input amendment is accepted at
`9d2d28a546ca751bb3040f3f47c04cce8208d35c7830ac2ea9aff2a2a253505a`.
The controlling module-parent and Kbuild metadata amendment is accepted at
`292cf64283045c712e8d41a83a77551935428834a396218fe2a1fd35036c1a8c`.
Its controlling bounded-modpost amendment is accepted at
`3a52d1edc714b3d6fefb291e9ff127e24e646158e430f9861f0cc0fc807d51ca`.
The current bounded static-key adaptation brief is accepted at
`96e54e793d6a99a4bf0769e30ceb4359ed43faa3bf60d402a3991e9e353cb174`.
The subsequent static-call source design is accepted at
`23ba64fd9f6fa986a1851c33847e794afead9627f9063ec0f27f79e1d3d26aa5`,
with final wording reconciliation at
`b02a5ddb1b051b01325ecc944e3b4a4dd818d33b926ff948a4b0a65bfc201650`.
The source-only verification clarifications are recorded below.
Root read the complete brief and verified all eleven approved source mappings
and its scoped whitespace. It selects additive 6.12.113.5 over the final
corrected .4, with target objects kvm, kvm_amd and kvm_intel; ten fix descriptors
cover eleven CVEs. Shared-function unions 46032/46071 and 68081/99176 remain
explicit. The 99082 inline carriers, 64513 adaptation and final module closure
still require exact emitted-object evidence.

The source-level transition distinction remains accepted: active VMs are not
inherently a forward mixed-generation blocker, and convergence provides
prospective protection. The earlier operational reset/recreation and
admission-held reversal prescriptions are superseded by the latest user
instruction above. The current [existing-state note](candidates-kvm-state-contract.md)
is `acf9a5503b06920fb834be19c33151036e9bd1fa2ea3ea8b12e85ad3dea21583`;
prior `8a95953b...` and `93c88049...` remain historical source receipts.
Root verified both current full-file digests and read the changed operating
contract. No source facts or approved fixes change.

Owner0 completed K1 AMD source unit e6e6cda5; root accepted the four canonical
payloads and released execution capacity. AMD and Intel source packets are
prepared; neither establishes emitted closure or runtime qualification.
Owner4 completed K3 Intel source unit 87f1238a (the two-source VMX union),
accepted below. Owner1's K2 common source unit under assignment
3acb711d-3262-4b14-8f65-7592163ddf62 is now complete and accepted. The combined
affected-object discovery pass is released separately below.
Owner3 resumed the existing 99283 follow-up 8249943b under 06ee6000 after its
terminal park 27348ca0. Its corrected four-path brief b0b55516 is
accepted at design SHA-256
`c2a795251a2220ee3fdedd6bbedf42be6e2d105a1fbd88599e1f5da3c2fb57ef`:
restore the existing ordinary helper and validator exactly, retain the faithful
payload/order/descriptor/page changes, and keep any source discrimination only
as offline evidence. The explicit fifth application path is process.md for the
user-requested permanent rule, with root-written exact prose. Source correction
and process rule were prepared as separate commits in the isolated topic.
The five-path candidate is complete and accepted for history reconciliation at
`3de5cefdb1a9ca6f6ddd8195b1a3ab0080705c52`, tree
`bb152a2f8bf287a6dfe5bf971a932b56ed6f037c`; evidence SHA-256 is
`6619662302a4abc219dd07220b2dbf33a08efeb198107cb4794a6c9afbae3555`.
Root inspected the complete five-path diff (+65/-8), all final file hashes,
exact unchanged helper/validator, canonical payload and exact root-written
process prose. One rooted focused check `ddsk579yddhg8h730gyya2ilj37qfnrb`
passed at this head: 33 manager tests, exit 0 in 158 seconds. No real producer,
kernel, capture or VM ran. Topology retains .1 exactly and invalidates .2-.4.

Owner3 completed history window f6c1cff9 and released it. Canonical main and
the isolated conntrack topic are clean at
`b47511e1f4368df367da4ef1e622639f2092687d`, tree
`bb152a2f8bf287a6dfe5bf971a932b56ed6f037c`, exactly the tested candidate tree.
Root verified attachment, clean indexes/worktrees, complete thirteen-commit
series, five-path +65/-8 delta and evidence SHA-256
`fca0da10a6968b84040a64ec86b28470ee5f124a5781fca2cefc955d4ea0ffda`.
Network owner d3f2cd4c contains descriptor/payload; assembly owner b7afd554
contains series/source mapping; the distinct workload rule remains last.
Other owners are exact or patch-equivalent; obsolete completion 3a37dc7d is
gone. Exact c15 and tested 3de5 backup refs remain. A hook-cwd failure stopped
the first transfer before ref update; the corrected guarded transfer completed
with normal hooks and no uncertain effect.

The passing 158-second check remains bound to 3de5cef and was not rerun or
relabeled. Final plan names b47511e1; removing only sourceRevision reproduces
the tested plan, and all four producer tuples match tested 3de5. Normalized
derivation comparison changes only the actual-plan input carrying that revision;
component inputs are unchanged. Final check drv a4lv96sk remains unbuilt.
Root read the mandatory-change-review skill and all four lane references.
The assigned affected review is high risk (kernel security and operational
transition contract), with General, Architecture/repetition, Scope and
Risk/compatibility lanes. Retained independent reviewer0 remains verified at
Daybreak/xhigh/review/read_only. Assignment
`748b8d2b-13fa-4163-a751-413ee00c4635` returned turn
`01a20037-6bc9-70f3-a432-f646949eecd9`; review completed at exact b47511e1.
The packet includes both repositories, full series/migration/update-stream
disposition, documentation routing and artifact-invalidation/reuse limits.
Report `c4e0b75a-067a-4f7c-9f47-99283b47511e` confirms source correctness and
coherent complete thirteen-commit history, with no migrations or repeated update
stream. Blocking: the target page still imposes a 99298 historical-state census
and socket recreation, and unbounded pivot-root caller control. Important:
the page presents superseded .2-.4 artifact inspection as current after the
99283 producer/lineage change and still counts 38 rather than 39 .2 payloads.
There are no Advisory findings. Both findings are accepted, not waived.

Progress response workload-continuity-release-page-conflict: preserve the
accepted source/design and fix the target-page contradiction before a producer
campaign. Root read the affected page and supplied exact prose under
`3129cc20-74fa-4af2-8fba-06c6d7cd6c56`, delivered to owner3 turn
`01a20046-60b5-7063-a533-52047b5e9132` (verified in the recipient transcript
after the CLI output handle was not retained; no resend). Ordinary activation
is prospective and keeps user workloads running; actual failures retain the
failover/fence/native-fixed recovery path. Pivot-root and NFS quiescence are
limited to operator-owned work and cannot stand in for user-workload transition
safety. Current .2-.4 producer/inspection status becomes pending, .2 counts 39
payloads, and .1 inspection facts remain unchanged. Superseded artifacts stay
historical. Owner3 has the exclusive short main/history window after isolated
documentation checks, with exact b475 backup and guarded transfer; artifact
status folds into its logical documentation owner and workload reconciliation
into the existing workload-rule owner. Root will verify the direct requested
remediation under mandatory-review step 9, with no automatic duplicate review
or component build. A new safety interpretation would reopen affected review.
Older consumed heads remain historical; no rollout or integration is authorized.

Owner3 completed the remediation at `5338a562254d3d53df55993b49231412639a6ef3`,
tree `d1ae521d9ff720fbdc6ebac1973c6b0efab8cf4c`. Root inspected the final
one-page diff, controlling process text and complete thirteen-commit series.
Independent assertions verified the clean head/tree, exact page SHA
`22ee02cb6e90df44986f038104ee3804c23bfb43a6b18e776500bdabc3da7d7f`,
unchanged first eleven commit objects, exact b475 backup, preserved headings,
anchors, URLs and commands, unchanged release-1 artifact facts and actual
39-entry release-2 series. Scoped whitespace passed. The final tree matches
the candidate that passed strict MkDocs and normal hooks. Evidence is in
[e1-target-ci-evidence.md](e1-target-ci-evidence.md), handoff SHA
`b4edbc17850c292811bfe8300885dc095161a0e08883b5576f9e409dad2f5193`.
Artifact-status owner is now `3c7c7eaba`; workload owner is `5338a562`.
No source, oracle, producer, process-page, schema or migration changed.

Progress response workload-continuity-release-page-conflict: resolved by the
committed one-page correction and root's focused verification. Normal activation
has no historical-state census or user socket/VM recreation gate; actual
failure recovery and transition refusal remain. Current .2-.4 inspection is
pending, with old module results kept historical. Both requested narrow fixes
meet mandatory-review step 9; no new design or behavior requires a duplicate
review. The existing independent report is retained with this resolution.
KVM source/descriptor assembly, fresh artifacts and runtime qualification remain
open, so this closes documentation findings without declaring the branch ready.

Current phase checklist:

- [x] Prepare all eleven approved KVM source payloads.
- [x] Complete and source-review the existing 99283 correction.
- [x] Resolve both target-page review findings with committed, checked prose.
- [x] Commit and quick-check the shared persistent KVM_RUN helper.
- [x] Complete the shared KVM helper's independent review.
- [x] Commit and quick-check all ten thin KVM oracle interfaces.
- [x] Complete independent review of the thin KVM oracle interfaces.
- [x] Validate post-import command/receipt paths without a build.
- [x] Prove exact native/patched configuration and generated-file equality.
- [x] Complete native host-tool preparation under the exact build context.
- [x] Preserve the pinned plugin through Kbuild and accept the first native object.
- [x] Complete all 49 native objects with owning-module proof and select 37 header/direct carriers.
- [x] Transfer the exact 24 generated headers and compile/objtool patched kvm_main.
- [x] Admit native diagnostic module parents, exports/imports and the complete no-make reuse path.
- [x] Consolidate and quick-check the five-file module-dispatch source adaptation.
- [x] Complete affected independent review of Linux53caf067/app8f296d19.
- [x] Prove the compiler-visible pinned header closure without object mutation.
- [x] Explain the19 compiled objects and classify indirect byte changes under the corrected20/29 dependency closure.
- [ ] Admit the current patched parents and complete the provisional37-carrier CDO inventory.
- [ ] Assemble exact descriptors and the coherent .1-.5 candidate, then review it.
- [ ] Produce and inspect current artifacts, capture and qualify AMD/Intel runtime.

Architect0 completed the bounded next-interface brief under d6e75a3f.
Root read and accepted its complete interface subsection and verified current
design SHA-256 `ff509956d0ed95483b77609b1ba8468ef521c9471a7476852d1947175fb031bc`.
Comparison with the retained earlier read proves the previous KVM section is
unchanged. The brief reuses the existing lifecycle/validator and fixes ten
oracle identities with thirteen platform rows. One combined native-versus-.5
affected-object pass waits for K2, because header changes can alter carriers
in every KVM object; no per-fix producer or guessed descriptor closure.
The late-module-load check remains one final-capture K5 check.

Owner0 received K4a shared-helper implementation under
`0715e94d-909f-448d-bf4b-c91407dc1ab3`, delivered turn
`01a2002e-f6df-77d2-a0e3-b91de42f65d5`. It owns exactly the shared .5
KVM adapter and validator on its accepted isolated AMD topic, preserving all
four source payloads. The same owned VM must progress across the full native,
forward and reverse lifecycle. Root inspected the one-shot kvm_smoke baseline
and required truthful profile-specific operation coverage; capability bits or
mocked output alone cannot establish exercise. Concrete implementation gaps
return to the architect instead of spawning a new harness. Thin wrappers,
descriptors, CDO, full producer and VM execution are not released by K4a.
The first interface milestone exposed a real design gap: the only existing
`kvm_smoke.c` creates a one-shot real-mode HLT VM. It does not supply a
persistent nested SVM/VMX, LBR, SEV or SMM workload/control contract. Root
withheld further implementation under 439276ff and returned this specific
promise to architect0 under dbd49303, delivered into current clarification
turn `01a20031-cbe5-71b3-8e38-1091b0209e0f`. The correction must reuse actual
mechanisms for ordinary continuity, state specialized coverage honestly and
avoid a new hypervisor/selftest framework or capability-only pass.
The combined affected-object pass and all approved source identities are
unchanged; thin wrappers must not depend on the uncorrected profile promises.

Owner0 confirmed K4a parked and all operations terminal. Its accepted K1 head
remains unchanged, but the app topic now has one untracked, unstaged validator
candidate at `.5/qualification/validators/kvm-operation-safety.sh`, 144 lines,
SHA-256 `b3ce36c05deda5a816c229e91edcebf21c6d2cd624d8a7066544c9a2aece8d8b`.
It was written just before the park instruction, had no accepted executable
mode or checks, and was preserved for the corrected brief. No helper/tool or
tracked file changed and no build/runtime ran during that attempt.

Architect0 completed the correction at design SHA-256
`6474d556caa856c40c0c936069eb15445990c379a463deb8e3ec60994c1d3c18`;
root read the full revised contract and accepted it. The runtime claim is now
only literal `persistent KVM_RUN VM continuity`, with the existing ten IDs and
thirteen rows. The patched kernel is in the TestRunner guest, and the owned
smoke VM runs one level below it; no further nesting or SEV/LBR guarantee is
inferred. Specialized path correctness remains source/transition/emitted-closure
evidence; a demonstrated path-specific transition hazard cannot be overridden
by generic progress.

K4a resumed under `e8ea31be-4e15-4bbe-8c11-72c624796529`: two shared files
plus the bounded opt-in `kvm_smoke --loop COUNT_FILE STOP_FILE` extension in
the existing C tool. No-argument behavior stays compatible. Root authorized
normal replacement of the stale owned validator draft and compilation/static
checks, but no physical VM execution. Owner0 keeps the accepted isolated AMD
topic. Main b47511e1 is the reviewed predecessor for owner3's narrow correction.
K4a completed at `f078ad7c23f24600ad40fc35d64af9b7ec6f42b6`, tree
`200bfdc758f8e9a8c2a35acc8826404a5eaf358e`, over accepted K1 `471fe68c`.
Root inspected all three changed files (455 additions/5 deletions), exact
reported hashes, executable validator mode and clean topic/index. The helper
retains the original lifecycle and one persistent VM process with identity and
progress checks; the C extension preserves the no-argument entry. Compile,
actual adapter/validator negatives, syntax/format/whitespace and normal hooks
passed; no /dev/kvm execution occurred. The first multiline synthetic-marker
fixture failure remains setup evidence, not a product result. The visible
commit hooks are authoritative; a prior explicit hook command's lost output
is not counted. K4a evidence SHA at handoff is
`1f6b9ab6a594a5215e40a93eb387b54bf883c842402890d3a3ce5a7ee529abdc`.

Root accepts the completed component for independent review and releases
owner0's execution/evidence capacity. Reviewer0 receives assignment
`ead02a72-581b-4718-b3f3-78d6693c9a3f`, turn
`01a20050-49f3-7760-b77e-30e25035ee3f`, with all four lanes and retained
Daybreak/xhigh/read_only settings. Risk is high because the component supplies
kernel-transition workload evidence and owns VM process cleanup. The packet
includes the fourteen-commit topic series, K1 source context, no-migration and
no-repeated-update inventory, actual consumers, compatibility and documentation
limits. This is a complete shared-component review, not .5 artifact or final
assembled-branch readiness. Thin fix-local wrappers remain the next independent
implementation package; no guessed descriptor function list is allowed.
Reviewer0 completed report `7d84d5d1-6d0c-46d4-9e8d-f078ad7c23f2`
at exact f078ad7c/tree200bfdc7 with no Blocking, Important or Advisory finding.
All four lanes passed. The fourteen-commit component history is coherent:
unchanged c15 context, distinct K1 source and shared helper owners; no obsolete
draft, fixup, migration, repeated update stream or changed public schema remains.
The internal source/usage documentation is sufficient for this component;
the later .5 page must retain the narrow runtime claim. Root accepts the report
and component; no physical KVM execution, specialized-path coverage, linked
module or whole .1-.5 readiness follows. Reviewer0 is parked.

Root released K4c under `2d376751-e835-459b-a30e-cd1c64f9026b`, turn
`01a20058-64aa-7b60-9ce3-974c94c41461`, to owner0 on its clean f078 topic.
One package now owns all ten fix-local manifests plus thin helpers/validators
(thirty paths) to avoid repeating interface setup across owners. This changes
file allocation only; source and eventual descriptor ownership stay with K1-K3.
Acceptance imports all actual adapters/manifests, proves ten identities and
thirteen platform rows, checks actual wrapper validation and normal hooks.
Unchanged K4a tool evidence is reused; no real build, VM or global component
check is released. K4b retains the next d5 evidence append; owner0 reports its
compact receipts to root for tracking instead of editing the shared evidence.
K4c completed at `ee98cdf825f6dfc4f9fa2bd24184c09dfb51dfc8`, tree
`368298b356fbf42a2594603966f5039f3e405a2c`, above exact f078. Root verified
clean topic/index, thirty added paths/333 lines, ten matching basename sets,
literal fix/profile bindings, exact platform lists and executable validators.
There are ten unique fixes/oracles and thirteen rows (AMD eight, Intel five).
All actual manifests/adapters evaluated through the shared interface with
empty fixedScript, one inherited lifecycle and only the generic continuity
label. The real guest-memfd thin wrapper accepted the compact positive marker
and refused wrong adapter path/profile identity without emitting a result.
Nixfmt, syntax, ShellCheck, whitespace and normal hooks passed; a jq assertion
scoping error was corrected against retained JSON without reevaluation.

Durable K4c receipt references under `.k4c-thin-kvm-oracles/`:
path ledger SHA `4b1bbd79373c44e50f09ed8bcc34931e961d281744ccbca5d878231c249a1d4a`;
rendered receipt SHA `ce34b9a81a3e0e53e49f5700fc6c09410512f58763a009f148daabf0b73bc3b9`;
validator driver SHA `6e56ac3815dba4f515579db2bbbec24e1f739a1ddaea70f35e1f445eaf249f3d`.
K1 payloads and shared K4a files are unchanged, as are canonical main and Linux.
No C tool rebuild, kernel/producer/CDO, capture, VM or CI ran. Root accepts the
completed component for review; owner0 is terminal and parked.

Reviewer0 received K4c assignment `ca9c3c5d-bbd4-420b-bcfa-030a8b3c7f1b`,
turn `01a20061-2f82-7511-9a87-fe5b0e80c5db`, retaining Daybreak/xhigh/read_only.
Root read all four lane references and classified risk high because exact
identity/coverage binding controls kernel qualification evidence. The packet
includes the complete fifteen-commit topic series, unchanged provider review,
no migrations/update streams, actual consumers and proportional documentation
reasoning. This is thin-component review, not final assembled .1-.5 readiness.
Reviewer0 completed report `0f2ebc35-e20e-4c57-937b-ee98cdf825f6` at exact
ee98cdf8/tree368298b3 with no findings in any lane. Root accepts the component
and review. The full fifteen-commit series is coherent, with the first fourteen
objects unchanged and no obsolete implementation, migration or repeated update
stream. Documentation remains sufficient for internal thin bindings; the final
.5 target page still belongs to later assembly. The synthetic release-2 fixture
proves wrapper binding only, not an assembled .5 row or physical KVM behavior.
Exact descriptor/CDO, assembly on corrected canonical lineage, artifacts,
capture and AMD/Intel/late-module runtime gates remain open. Architect0,
owner0, owner3, owner4 and reviewer0 are parked. Owner1 retains K4b ownership;
its staged continuation is released under the corrected native-context brief below.
Root independently checked
that the corrected 99283 subsection remains byte-identical at
`cb8dc594ac129f2b494e3de026081c7ba27b8352477800428fade41b11f2036e`
through the later workload-policy amendment. K1/K3 received the policy update
as clarification without source restarts (4d589039/c2851072).
The five-source K2 common unit completed on isolated topics
`vpsadminos-k2-common` and `linux-k2-common`, branch
`2026-11-21-livepatch-k2-common`, from exact c15 and 1dfea respectively.
App head is `89073e9a8d72d51334c8b975e2469af3f5d423dc`, tree
`a311048853c2f3b1a44083b53711193636909866`; Linux head is
`952185886feb4cf8996a3ef11e9c6a553a86a367`, tree
`5403388ebc6e079c195265155087dfbdca8faeda`. Root checked both clean topics,
five-path/462-line boundary, all five payload hashes, the bounded CR8 adaptation
and whitespace. Four patches retain stable patch IDs; 64513 ports only the
three-site ordering to the old helper API without importing refactors.
Canonical payload/replay/hook receipts are in e1 evidence, reported SHA
`df3e62c0c3abbdf359fc2ee120dc41b85cc6e2cbed60b5dd43a33581bc53e56b`.

K4b is released to owner1 under `a57afc90-a4df-4e37-b927-2d59f9e8248a`,
delivered turn `01a20048-db0d-7c01-a775-7f18bf57853a`. All K1-K3 source
dependencies are accepted. Its first milestone is the zero-fuzz combined tree,
pinned tool/input hashes, saved-header dependency carrier set and bounded
object/CDO command. One native preparation and one combined .5 comparison are
authorized if that admission matches the design; no full kernel, linked module,
producer, capture or VM operation. The latest user-workload and generic runtime
coverage limits remain unchanged. K4a's helper and the doc-only correction are
independent. Raw K4b evidence is isolated; owner0 has released the final d5
evidence append, now owned by owner1. No guessed descriptor functions are accepted.

K4b preflight found that D6 retained no native KVM objects, command files or
dependency records. Architect0 clarified the intended single native preparation
at design SHA `d6f5a88662084c225141d6207d7cde6d83ad242edd53e659c7015a415b9650fe`.
Root read and accepted it, then delivered current-package clarification
`3a6eea19-614f-41e7-b146-fcb281504d04` into the same K4b turn. D6 supplies the
exact generated inputs/environment/tools and symvers roles only. K4b may
generate kvm-asm-offsets.h and compile the exact configured individual TU and
assembly goals once to obtain dependency records, then select changed-header
carriers for the patched comparison. Composite KVM objects, .ko, modpost,
vmlinux/kernel linking and create-klp remain prohibited; inability to prepare
an individual goal stops the probe. The helper contract and 99283 source
brief are unchanged. This resolves the input-authority gap without another
producer or per-fix build.

K4b's first bounded milestone reports zero-fuzz replay of all eleven payloads
onto native 1dfea, producing disposable tree
`fd2c828f636bb247b12ff1047df4021c09b7ea98`: ten changed paths, eight direct
object inputs and the two changed headers `x86.h` and `kvm_mm.h`. The preflight
receipt is SHA `9c69fd303fa11569e471bb3037004d65c3286329dfa8a550bb993c65e1f717c4`.
Root verified the unchanged accepted design digest and frozen batch script SHA
`9790d56a720e1d3769cb5ef752d446600bd6dc34cec5bc80a1ad229596f3071d`.
The reported configured native set is 49 individual constituents: 31 common,
eight AMD and ten Intel. Script syntax and ShellCheck error-level checks passed.
The one owner-watched batch is expected to take 10-25 minutes, generating native
dependencies before selecting patched header carriers and CDO pairs. This is
within the existing release, with no composite/module/kernel link or producer.
No batch result or emitted function list is accepted yet. Next report is its
terminal inventory or first concrete stop, with no automatic retry or duplicate
watcher. Owner1 retains command/watcher ownership and the d5 evidence append.

The first watcher terminated with exit 1 after about ten seconds, before any
KVM compile or CDO. Root read the authoritative log and preparation function:
the target-dev overlay copied a read-only objtool, then the script attempted
to replace it before making the disposable tree writable. The resulting
`Permission denied` is a preparation-order defect, not kernel/source evidence.
All owned commands are reported terminal; failed script 9790d56a and its
`.k4b-kvm-object-discovery/object-batch/` output remain preserved.

Root released only that ordering correction plus one fresh attempt under
`23d900da-2f37-4740-8de6-8d841786ee1f`, delivered to owner1 turn
`01a2005b-675e-7973-92f2-4a9070d156f4`. Before the attempt, owner1 must prove
the actual read-only overlay/tool-copy sequence succeeds in an owned disposable
directory for both exact pinned tools and pass script syntax/ShellCheck. The
corrected script and new output directory receive separate identities. The
49-constituent scope, tools, flags, carrier selection and first-failure stop
remain unchanged. A fresh watcher owns the corrected batch; the original is
not resumed. No retained source/tool or Nix-store permissions may be changed.
The next result remains terminal object evidence or a concrete stop, not a
producer or runtime result.

Attempt 2 also terminated before compilation, exit 1 after about 56 seconds.
Root verified log SHA `8ec18ec1c501e8ae7d6f9472852f1cf8c44559bd57382ae7cb13c3fe9a03f3b5`:
native tool replacement succeeded, but the patched preflight copy retained a
read-only `.config`, overwritten before the writability step. No generated KVM
offsets, constituent/carrier log, compiler, objtool or CDO execution resulted.
The first tool-only reproduction did not cover the full preparation boundary.
Both failed outputs/scripts remain preserved and watchers are terminal.

Root released whole-preparation repair under
`f726028c-2eb0-4c5b-8fca-a1afc80c6b8e`, turn
`01a20060-0f0f-7cd1-b260-7921f1bf97f4`. The correction must address initial-copy
writability before overlays and read-only modes restored by overlays before
tool replacement. The actual complete preparation sequence for both native
and patched trees must pass all identity checks before any compiler stage;
another isolated tool-copy test is insufficient. Only then may one corrected
discovery attempt proceed, under fresh watcher ownership and unchanged scope.
No generic retry/resume framework, source change, broader build or automatic
retry after a new failure is authorized. This changes the verification method
to exercise the full failed boundary while keeping the 49-object/CDO contract.

Attempt 3 terminated after about 30 seconds, before the first Kbuild command.
Both native/patched preparation checks passed. Root read the terminal log,
SHA `0244711275dce1ba540571a0cc6a058aac6b822bf66c22663a6146aaeaba3257`,
and confirmed the next boundary: sourcing the saved producer environment
overwrote the wrapper's generic `out` variable with the producer's Nix-store
output. The subsequent temporary-directory mkdir refused on the read-only
store; no store mutation, compiler, generated offsets, constituent or CDO
result occurred. Attempts 1-3 and their terminal watchers remain preserved.

Root changed the verification method under
`806d325d-35aa-439e-af8c-168aa6f6ba1c`, delivered turn
`01a20066-0982-7473-b487-9ce79795db86`: owner1 now checks the whole driver
variable boundary across the imported environment, using task-specific local
state while preserving producer environment values. The no-compile preflight
must cover both preparation modes, environment import, allowed path relocation,
directory creation, resolved tool identities/version and command construction.
All destinations must stay in owned attempt roots. Owner1 may resolve bounded
wrapper setup defects and rerun that no-compile preflight without per-command
releases. Only after it passes may one actual discovery batch start with a fresh
watcher. The first compiler/CDO/source/input or scope failure still stops; no
automatic substantive retry or new producer/runtime scope is authorized. No
source or compiler failure has been demonstrated by the three setup failures.

Attempt 4 passed the complete pre-compilation boundary and reached the allowed
`kvm-asm-offsets.h` Kbuild goal, then stopped in required `syncconfig` with
missing declared flex 2.6.4. The exact executable
`/nix/store/6qad6kxc73m3l6dh19zvv4y036sz65jb-flex-2.6.4/bin/flex`
is absent; root independently checked it and the causal log SHA
`0f7d0f8996f8156e6919abd0615d226b0f2d7a6193a3cfef1ba121765112c694`.
Root verified full batch-log SHA
`ac3e0c64a5c183464864bace6b3d875f352dd8486f3c43c9d65fb930be7b715d`.
The watcher was terminal exit 2 after about 44 seconds. Only disposable host
configuration helpers compiled; no KVM constituent, carrier list or CDO exists.
Failed make removed generated autoconf/rustc configuration headers in that
attempt, which must not be reused as prepared authority. Imported TMPDIR
`/build` also did not exist and fell back to `/tmp`; it was not the causal error.

Root released exact declared tool-input restoration under
`5272f31e-84e9-47d3-a239-c993b097e765`, turn
`01a2006c-c397-7c33-97c4-ea29f683f42f`. Owner1 checks all required declared
tool roots together and may restore absent exact outputs/requisites from trusted
signed caches with builds disabled; no alternate versions or producer/kernel
closure are permitted. An unavailable exact input stops with its identity.
TMPDIR may be specialized to owned attempt-local storage. No timestamp or
configuration-generation bypass is allowed. After input resolution and the
existing complete preflight, one fresh object-discovery attempt is released;
effective configuration must remain equal to accepted authority. Prior failures
stay preserved, and the first new source/compiler/CDO/configuration issue stops.

Attempt 5 restored the required exact tools and ran Flex/Bison plus disposable
configuration host tools, then stopped exit 2 after about 59 seconds. Root read
the causal log SHA `345ed1bf3ead89fcf08361dfacd6e4759293d0d1e05d2d091aa5087b477eec62`
and batch log SHA `419d61b7cf3710cf7bea3d36acb225295ee0dabfcd4dc65c3ce159ae8664fb15`.
The requested top-level goal `arch/x86/kvm/kvm-asm-offsets.h` has no rule.
Syncconfig also changed the pinned configuration: its architecture header
changed from x86_64 to x86 and CONFIG_ZFS=m disappeared. Root verified the
two-hunk diff SHA `a688e45dbb6569d3e0af9fdc6a7e537a8c7f80de0c00faf415e9dea1e0bba665`.
No KVM constituent, offsets header, carrier inventory or CDO result exists;
the failed configuration/generated headers are not accepted native authority.
All five attempts are terminal and preserved. This is a baseline preparation
and Kbuild-route gap, not evidence against an approved KVM patch.

Root parked further K4b execution and released bounded design clarification
`bdc57646-a1d0-42b3-80f5-ab67691e98cc` to architect0, turn
`01a20076-9962-7951-a6d5-56be44eb5fcc`, with retained Daybreak/xhigh settings.
The architect owns only the affected design section: reconcile complete original
producer/D6 preparation, including exact ZFS builtins/Kconfig context and ARCH
selection, then derive the valid individual-object/header Kbuild route from
the exact Makefiles. Configuration must stay exact; no timestamp/header masking,
new selected source, ZFS/kernel compilation, composite/module link or producer
is authorized by this clarification. The deliverable must establish sufficient
inputs and pre-compilation checks before another execution is released. Owner1
retains driver/evidence ownership and may answer routine source questions;
architect0 is the only executing package owner during this reconciliation.

Progress response k4b-native-build-reconstruction-loop: keep compilation held
and validate the failed boundary before another full discovery attempt. The
five attempts produced preparation learning but no KVM object or CDO evidence;
another broad retry is not justified. Root sent current-package clarification
`1e8a6088-a478-456e-bd73-b91ea2437229` into the existing architect turn.
The corrected brief must first preserve exact producer ZFS/Kconfig/ARCH and
generated-input authority, then build one source-selected configured constituent
whose supported dependency route naturally generates the offsets header. Exact
configuration, command/dependencies and object identity must pass before any
other constituent. That object is reused as part of the 49-object set; only then
may the remaining native and patched/CDO work run once. No extra trial build,
config bypass or per-command release loop is added. This concern remains open
until the representative-object milestone succeeds; the design clarification
alone does not resolve it.

Architect0 completed K4b-NATIVE-CONTEXT-R1 at design SHA
`5bae695f1bbb0a5ca033309e2f1a50cc2dd88ada8b3a3a5fd7dec9cda650f6d4`,
changing only the affected-object section. Root read it in full and independently
verified the exact xrc97 ZFS source output and hncj target-dev NAR hashes/derivers,
copy-builtin hash, and auto.conf/autoconf.h/rustc_cfg authorities. The exact target
Makefiles confirm a supported `.o` route and vmx/vmenter.o's natural dependency
on the KVM offsets header. Both pinned bin/cc and bin/gcc have the accepted
wrapper hash; root clarified the symbolic command prefix to avoid ambiguity.
This restores existing target context, not another source group or ZFS build.

Root accepted the sufficient staged brief and released continuation
`15803bdb-9ec7-46cf-aef2-51c7874079f0`, turn
`01a20081-9547-7ab0-bb97-119c223ef0d4`, to owner1. Stage 1 reconstructs original
ZFS/Kconfig/script/symvers preparation with ARCH=x86_64 and requires exact
native/patched configuration and generated-file equality after syncconfig.
Stage 2 builds only native `arch/x86/kvm/vmx/vmenter.o`, retains its naturally
generated header/object/command/dependencies and rechecks configuration. Only
then may stage 3 reuse that result and build the other 48 constituents once,
followed by the original header-carrier/objtool/CDO comparison. One fresh watcher
owns the related batch; successful stages need no further permission request.
A failed stage or changed source/configuration/output scope stops the attempt.
No producer, module link, capture or VM is released. Architect0 is parked;
owner1 is the only executing package owner. The reconstruction-loop concern
remains open until the representative-object milestone actually succeeds.

Owner1 completed attempt-6 static preflight and reported launch of one fresh
watcher under the existing staged release. Root verified the frozen driver SHA
`6e278d1b4760dba271b4fbdb2ce5d176b265717ec15869ab49190f371c9c4334`;
the retained attempt-5 driver is `6ec0519913f6fe33665c3d5ff92a7617248556e8fe173d05d33d50f698a3f098`
and the reported correction diff SHA is
`375bc4c79cb73b88b97b9d39a54a1b7c89d50dcf60942d252070167a817ad3b5`.
Bash syntax and locked ShellCheck error-level checks passed. The package still
contains 49 configured objects, eight direct objects and two changed headers,
with exact producer-order ZFS/config/tool/symvers inputs and no direct header,
composite or module target. Admission reported 41,077,542,912 free disk bytes
and 68,394,053,632 available memory bytes. Static preflight is not stage-1 or
stage-2 success: configuration equality and the first native object remain the
next observable milestones. No duplicate watcher or new execution scope is released.

Attempt 6 stopped exit 127 after 97.1 seconds at the receipt-only NAR query:
the imported producer PATH did not expose `nix-store`. Root verified batch-log
SHA `7b88c124ef5f215900fa100f6de6356bb8d122331ddf6c3b5fbf6fc51480bf45`
and the durable [D5 evidence](d5-assembly-evidence.md) SHA
`a2c5892a9e36f24c707ad0cc68513527aae4f75bf86cee2c79f72683a6047729`.
Native ZFS preparation completed, but patched preparation, syncconfig and every
KVM compiler/CDO command were unreachable. No KVM object/command/dependency
result exists; all six attempts and watchers are terminal and preserved.

Progress response k4b-native-build-reconstruction-loop: attempt 6 repeats the
wrapper failure class, so another staged run waits for actual no-build receipt
execution under the imported environment. Root inspected the failing query and
the later unqualified Git/Python calls. Continuation
`dbeff989-1d49-4c46-9860-bc92d7f866ef`, turn
`01a20097-1adb-7020-bdd7-dbf108dcd5c2`, releases owner1 to inspect every actual
post-import command, move immutable receipt queries before import or use
validated absolute paths, and exercise the collectors without compilation.
The exact producer PATH and build tools remain unchanged. Routine receipt/setup
repairs are owned within the package; they do not require per-command releases.
Missing or changed pinned inputs, source/configuration drift, Kbuild/compiler/CDO
failures and forbidden output scope still stop. After the no-build check passes,
one fresh watcher may run exact configuration equality and only vmx/vmenter.o;
the other 48 remain blocked until both succeed. Successful computation must be
reused if only its receipt collector fails. No generic retry framework is added.
The concern remains open until the representative object succeeds. The reusable
failure boundary is recorded in the [producer-environment note](../../notes/vpsadminos/2026-11-22-livepatch-producer-environment-diagnostics.md).

Owner1's no-build r2 completed exit 0 in 5.9 seconds. Root read the exercised
collector path and verified its completed log SHA
`ec0c106637a8d250897e7064614aa33842ff1a9a44c25bdcf9f56d391b348416`,
final receipt manifest `ca54e0c89294840187577a33850c26e761967fe25a9406cf914d65c6c6a17655`,
command map `d102c72f866ecf71222d90e41c8a26e2e1655674df6b2b6c265ca5f1daa5510c`
and expected-failure receipt `a6a9c06b6422953c571b55a4e0c432eeefe1f5978aa90ffc19af76a097002abc`.
Producer PATH SHA remains `434479b24db4fd8d93738dece74a3fcad2d6136f533d5c4105f6542b70677ecd`.
Outer Git/Nix routes, immutable source/config receipts, script preparation,
carrier/symvers/ELF collectors and cmp/grep status propagation were exercised;
synthetic collector inputs establish no KVM object or configuration result.
Corrected driver SHA is
`5067c30476718578be871d76c4b8ec44734429dee36e29faf293a4ac8a24d2c4`,
with attempt6-to-7 diff `0737d85dd8eac6a3c36e5735bc6a6d7298bdfacdeaa6d45804480537f76157a3`.
Owner1 reports starting the one authorized fresh watcher for staged attempt 7,
with 39,450,443,776 free disk bytes and 68,409,614,336 available memory bytes.
The reconstruction-loop concern remains open until configuration equality and
the representative object succeed; no additional watcher or scope is released.

Attempt 7 is terminal, exit 2 after 4m31s. Stage 1 passed: native and combined
patched syncconfig preserved exact config8336, auto.conf e135, autoconf.h79b9
and rustc_cfg7641. Root verified the full eight-hash receipt
`d2587fea85c4fd560035977a1f0934ffa4b45213c203dc46be2df77c49daee13`,
native log `cb74b1e7069bec85b6ec6dda869aef3effa5eaceba6474516c1be8774afd1947`
and patched log `500a1c443aba0fa1fd2680eae64566e71b80b7b8e16973c4d0913aa828103075`.
Stage 2's supported vmx/vmenter.o route reached top-level prepare, which invokes
tools/objtool and its tools/build fixdep prerequisite. The exact GCC wrapper
rejected the absolute disposable fixdep output as an impure link path. Root
read the causal log `7b03ff040183a466404a57ae2ea84ccaeee675f20939d7804b165166301a5439`;
batch log is `70028856b393eb9499310f2c0892d640350583c1488944a81e6826a52a36f6e5`.
No KVM offsets header/object/`.cmd`, composite/module, or CDO result exists.
Normal prerequisite preparation occurred; the failed host-helper link is not
a KVM module link. All owned processes are terminal. D5 durable evidence is
`11f035b52e543843760abce8aa12e057d14a0e1fa60bd04947b090caf5945b44`.

Progress response k4b-native-build-reconstruction-loop: accept the first actual
configuration proof, preserve it, and hold compilation at the new host-context
boundary. Root released design-only K4b-HOST-CONTEXT-R1 to architect0 as
`0ccb3d78-3500-49d8-8e99-c315ba0a6eb7`, turn
`01a200a6-018c-7ae3-b71a-e991f6913691`. The architect must derive the exact
wrapper purity/build-root and full objtool preparation route, preserve pinned
tools/configuration, and specify whether the successful trees can be reused.
No purity bypass, broad workspace allowance, arbitrary build-directory overlay,
timestamp masking or new source is authorized. Owner1 remains parked with
driver/D5 ownership; no further attempt is released. The concern remains open
until the representative object passes.

Architect0 completed K4b-HOST-CONTEXT-R1 at design SHA
`1c9807f417ae003935f4a7f5634a841a58e0896b9df10f906742ea0b1f69b9e8`.
Root read the affected brief and verified the exact compiler wrapper predicate,
saved NIX_BUILD_TOP=/build and purity1, top-level prepare dependencies, and the
objtool command/dependency recipes for C and assembly. The correct ephemeral
build role is one exact attempt-owned root, with temporary roles below it;
compiler inputs and purity remain unchanged. Full native prepare includes host
helpers, generated headers, objtool and resolve_btfids. Those disposable host
tools do not replace pinned analysis authority: reinstall the retained stackleak
in both trees and pass the retained objtool explicitly for KVM goals, checking
hashes and saved dependencies across each boundary. Root confirmed attempt7's
native plugin differs from its pinned patched counterpart, so the asymmetric
partially prepared trees cannot be reused. Successful config receipts stay
historical proof; a fresh root repeats the settled equality admission.

Root released owner1 continuation
`0f2e9db3-ef3a-4e35-9c6f-704a15beb875`, turn
`01a200ac-aa62-7ce2-afc7-843bd0f75c77`, for that complete staged batch. No-build
command checks remain required, followed by one fresh watcher. Host preparation
and the representative object must pass before the remaining48/carriers/CDO.
Required host-helper compilation is allowed; module modpost execution,
composite/kernel/module links, real producers and runtime remain forbidden.
Architect0 is parked, owner1 owns the driver and D5 evidence. No setup repair
may waive a pinned-tool, config, source or substantive build failure.

Progress response k4b-native-build-reconstruction-loop: release the complete
source-derived host preparation rather than a fixdep-only workaround. Exact
build-root containment and pinned analysis-tool checks address the observed
failure and tool overwrite. The concern remains open until the representative
object succeeds; neither this design acceptance nor a static preflight is that
execution proof.

Owner1's attempt8 prelaunch report supersedes the observer's ShellCheck pause:
installed exact ShellCheck0.11 passed, alongside syntax and whitespace. Root
verified driver `079226185ac06620683ec01f5e56b015267003d28e7a956f0fc05a65c71d88c2`
and no-build r3 final manifest
`895109112c315ec1b9a0ce1b21c29721a7687b6ce9cb962b0c297553192ca03c`.
Completed log fab22c36 and role receipt a1c09aa6 show the unchanged producer
PATH, task-contained build/temp roles, purity1 and exact input/tool routes.
Owner reports launching one fresh watcher under the existing 0f2e9db3 release,
with 35,076,534,272 free disk bytes and 68,345,430,016 available memory bytes;
attempt7 occupies 4,365,807,616 bytes and remains preserved. These checks admit
execution only. The reconstruction-loop concern stays open pending full host
preparation, pinned-tool checks and the representative object/header result.

Attempt 8 is terminal, exit 1 after about 5m25s. Stage1 equality and complete
native top-level prepare passed. The representative command emitted vmenter.o
(7,824 bytes) and its .cmd (7,153 bytes), but the post-command hash check found
stackleak `2551bfb62a89289088bcaa15fd770b1a089d8df64e63530db784613ff6c5e4cd`
instead of pinned `030e27dd...`; the patched tree remains pinned. Root verified
batch log `aa2306519b562eab3faa7d21fe07638c9b029c04ba35ec71c00b38b5771d6de6`
and representative log `8df11c7c36ce312bf5307a024a6c18b9c2419232ce32536076b1e9baba459ec8`.
Its lines13-14 explicitly rebuild the plugin with HOSTCXX before the assembly
at line76. The representative is not accepted, and other48/carriers/CDO were
unreachable. All watcher/command processes are terminal. Root verified the
completed [D5 stop packet](d5-assembly-evidence.md#k4b-corrected-host-context-and-attempt-8-stop)
at SHA `ab14fb0a7e6e02e7137f5e3328f30d64e141b61f5ada40c657776c4f92917ac7`.
It retains exact prepare/representative/plugin command receipts and all four
diagnostic object/command/offset hashes without accepting them as inventory.
Owner1 is fully parked with K4b/D5 ownership retained; no retry is released.

Progress response k4b-native-build-reconstruction-loop: full host preparation
is now evidence, while pinned-plugin use is the remaining first-object blocker.
Root released design-only K4b-PINNED-PLUGIN-R1 as
`a9b62c73-5295-4ebc-9fb6-644c99e76224`, turn
`01a200bb-86af-7b72-a338-466c0d93c777`, to architect0. It must explain the
rebuild and establish the exact plugin compiler input across Kbuild, preserving
bytes/arguments and pinned objtool/CDO. It must also decide whether completed
preparation can be reused without losing failed-output provenance. No repeated
copy workaround, timestamp/.cmd masking, disabled stackleak or unexplained
replacement-tool acceptance is authorized. No retry is released; the concern
remains open until an object passes the full exact-tool boundary.

Architect0 completed the pinned-plugin interface at design6de0dbad. Root
verified the target's exported GCC_PLUGINS_CFLAGS/KBUILD_CFLAGS interface,
plugin FORCE/if_changed_dep rules and the retained external plugin hash030e27dd.
The current authority is design
`e1dec5e280c36523ae5126ce1cc3d6b270d78bc76d4406d793f754e743ecd86c`,
after root's narrow freshness clarification92a3d324: a newly emitted object or
header may be byte-identical. Fresh command/output receipts, not checksum
inequality, distinguish it from reuse of the failed representative.

The accepted route passes the exact external plugin and four existing arguments
through GCC_PLUGINS_CFLAGS for incremental preparation and every native goal;
patched saved commands retain that literal external path. In-tree host plugin
rebuilds are allowed but never used as target compiler authority. Pinned objtool
and CDO remain external. Preserve attempt8's failed outputs/logs, reuse its
proven preparation, let command tracking rebuild affected generated inputs,
then remove only the preserved unaccepted vmenter.o and re-emit it. Require
the natural offsets C command's pinned-plugin proof and assembly command's
pinned-objtool proof before accepting the representative.

Root released continuation `957802a4-527e-4594-806e-dc193c8d869b`, turn
`01a200c3-10fc-7ca1-8aec-9ba77ea33be1`, to owner1. The first dispatch was
refused by a session-command lock; the unchanged ID/text retry acknowledged
delivery once. Final design digest clarificationf2af61ec steered that same turn.
No-build changed-command checks precede one fresh watcher for the incremental
batch. Other48/carriers/CDO run only after the representative passes; first
substantive failure still stops. Architect0 is complete/parked. No new source,
tool identity, application, publication or runtime scope is released.

Progress response k4b-native-build-reconstruction-loop: reuse the proven trees
and prepare incrementally with an explicit external compiler plugin. This
removes the unstable copy-then-rebuild assumption without repeating full
reconstruction or weakening tool identity. The concern remains open until the
representative passes its command, dependency, config and tool checks.

Owner1 completed no-build r5 and reports launching the one authorized watcher.
Root verified continuation driver
`cd048aede9293dc22950e4af1ebfee068b8d9b8a991697c4ab3350a513420494`,
preserved attempt8 driver07922618, and receipt manifest
`aa0fafdbc0e588d0b25b1e6859f74facf66abf284fb37af93de08fd9c177d7b6`.
Completed no-build log799f76a0, role receipt1b879382 and contract5231a5c0 bind
the exact external plugin/four flags, retained objtool and contained attempt8
trees. Reported syntax/ShellCheck/whitespace checks pass; free disk is
30,674,108,416 bytes and available memory 68,196,700,160 bytes. This admits the
incremental run only; no representative or CDO result is inferred.

Continuation1 completed incremental prepare, then stopped in a receipt collector
that entered inactive copied target-dev metadata under native/lib/modules.
Root verified its exact successful command/log a1edbdfd/44ab2fd4 and terminal
log2f7cf080; no representative had run. The authorized collector repair retained
those outputs, pruned only the inactive metadata subtree, and temporarily
allowed the failed offsets command before its required representative rebuild.
Root inspected the collector: the exception is absent after the representative,
which must prove refreshed offsets and pinned tool inputs. No computation was
repeated to recover that receipt. Continuation2 driver is
`ed17b3fd84db7c7549ae7cc5d70aa1b36f00c92bfa6c29cc9ef9aadd72c27924`.

Owner1 reported the representative accepted in the running continuation2
operation. Root independently checked completed milestone receipts, without
starting another monitor or reading the running batch log:
effective config/header/object/tool hashes
`6fce20c2fd98b7acf837c90bdb10077ee67cb55c3792fed0c5c3e14a8cd86569`,
post-tool hashes `798524bbc4a4fa25beac79af9e2ad502bcdcaf2fa6b5325ccd18506d6710ded5`,
representative log `cc7b33d9226a1c2b6ca8950ea490bf6241d59b7e5b2606f9cd39714647d7180f`,
target-command receipt `f057550a9902c9c4d74b918e1fb61c8741f5d370440e2e877d49b94e1e8cd312`,
fresh-emission receipt `4249a02cb51dd13746d7b7969c20ccff2412420be38907db2c029abb413cf6eb`
and representative command `72b0e24b425b4a004423bc05c67935c7dd8b5d396945de0d97d0fecfbc97a55d`.
There is one rebuilt offsets C command using the exact external plugin and one
assembly command using pinned objtool; no in-tree plugin input remains in that
log. Config8336/e135/79b9/7641 and external tool hashes c4c57487/030e27dd remain
exact. The freshly emitted assembly object and header are byte-identical to the
prior diagnostic bytes, legitimately supported by new command/emission proof.

Progress response k4b-native-build-reconstruction-loop: resolved at the required
representative milestone. Exact source/configuration, complete preparation,
fresh object/header commands and external-tool identity now pass. The observer's
intermediate launcher concern is superseded by this accepted milestone in the
same running operation; root issued no duplicate launch. Owner1 continues the
already-authorized remaining48/carrier/patched/CDO stages under one watcher.
The whole inventory is not yet complete and this grants no artifact/runtime
acceptance or new source scope.

Continuation2 is terminal, exit1 after about77s. The remaining48 compiled, but
post-compute assertions found pinned objtool in39 arch/x86 commands and absent
from10 virt/kvm commands. Root verified terminal log
`467c4698c838491e00f5c3e2cdf20a5e165e8524d8064a137707acfa9391ec8d`.
Owner1 proposed a receipt-only 39/10 classification; root stopped that change
under `6a2147d8-eacc-4e6b-bb50-30c6827bc312` before a continuation3 launch.
Owner confirmed no new watcher, command or continuation3 root; its ignored
draft is unexecuted and held at SHA
`970ef6ca1672e7c5835a7bbbcd0086495999f7873ba3498b578d2da5a2a67fdf`,
verified by root. All49 objects and accepted representative receipts remain.

This is a substantive module-context defect, not proven objtool inapplicability.
Exact virt/kvm has neither Makefile nor Kbuild; Makefile.kvm supplies shared
constituents to arch/x86/kvm's kvm-y. Makefile.lib derives MODULE/objtool
membership from real-obj-m. Root read actual kvm_main and guest_memfd .cmd files:
both lack -DMODULE and name their individual file instead of kvm; the x86.o
control has -DMODULE and KBUILD_MODNAME=kvm. The ten physical-path goals therefore
did not establish the intended module compilation context. Their absence of
objtool cannot justify weakening the collector.
Owner1 subsequently verified the same mismatch in all ten: kvm_main, eventfd,
binary_stats, vfio, coalesced_mmio, async_pf, irqchip, dirty_ring, pfncache and
guest_memfd. Exact facts reached architect0 in clarification
`e02d0dd5-8ee0-4d94-9558-cc91fa2b72a5`. Carrier selection, patched compilation
and CDO remain unstarted; owner1 is fully parked with no owned process.

Root released design-only K4b-OWNING-MAKEFILE-R1 to architect0 as
`ca4a6249-b00c-4752-a275-c0479f9f123b`, turn
`01a200d5-65ae-70a1-af04-2e9dad836d29`. Derive an individual-object route with
the canonical owning Makefile, module name/flags, objtool and dependencies;
no forced MODULE flags, manual objtool rescue, composite/module link or new
source. Check the remaining objects' owner identities to retain valid results,
preserve wrong-context outputs, and specify one corrected shared constituent
before the other nine. Owner1 supplies read-only facts and retains driver/D5
ownership; all further execution is held.

Architect0 completed that brief at design SHA `498d2ad6...`. Root verified the
exact top-level and recursive single-target rules and the architecture's kvm-y
membership. The lexical goal
`arch/x86/kvm/../../../virt/kvm/kvm_main.o` retains the owning Makefile while
writing the canonical `virt/kvm/kvm_main.o`. This is source-grounded design;
execution must still prove the module flags/name, pinned plugin and objtool,
unique physical mapping and unchanged configuration. Root released owner1 as
`1804f50c-deea-4144-9b74-794e266c5703`, acknowledged on turn
`01a200de-77fc-7eb1-9ecd-b506473f98c2`. The 39 existing architecture objects
are audited for reuse; only the ten rejected shared objects may be rebuilt,
with kvm_main first. Carrier/patched/CDO work may follow only after those gates
pass. The unexecuted objtool-exemption draft remains rejected. No fresh trees
or full preparation restart is released. Architect execution capacity is free.

Progress response k4b-native-build-reconstruction-loop: reopened for this newly
demonstrated shared-object context defect. The accepted representative remains
valid, but is not proof of all49. A blanket objtool exemption was prevented
before execution. The owning-Makefile route is now accepted and released; the
next evidence is one freshly emitted shared object with exact module context.
Successful preparation will not be recreated.

Owner1 reported the corrected shared-object milestone under driver
`d40a5eb10de8f2b000f707071c2fcf199db8b01a0fe265305110f8c5372aca05`.
Root verified the completed 39-object audit receipt
`ffb3bdf841434cb4bd138aa3bd43010c8d54223376cd0d2a9e0d6594a548af6d`,
the exact lexical kvm_main command `8cbe3da0...`, and fresh emission receipt
`acb334d2...`. Owner1's sole watcher session 4613 remains active in the same
authorized batch; root started no parallel command or observer. This establishes
the shared-object route, not the final inventory or a livepatch artifact.

That watcher is now terminal, exit1 after about 72 seconds. Root verified log
`6e0d08fda5ac710a0592e5357f2dfcceba6f3a36aa7fe9d80a677ab2cde04d4f`,
ten corrected shared-object audit `5a669014...`, lexical/physical mapping
`0db7d624...`, and full 49-object owner audit `76e2eea0...`.
The selected-carrier receipt is
`198d332b0e8a465ed2eb3dfc3f432ba4852d231fd131e6697cd9cd1191a5a919`
with exactly 37 data rows. Compile/CDO receipts contain headers only. The first
dispatch failed because `stem` contains only the basename while the C-source
test omitted `directory`; root inspected that exact check. Owner1 may correct
it to retain the directory and resume only carrier/patched/CDO work after
preflight, reusing the completed owner audits and preserving this failure.
No module-context or pinned-tool requirement is relaxed. The native build
reconstruction concern is resolved for this inventory; artifact/runtime proof
and the next analysis stages remain separate.

The repaired launcher then reached the first patched compiler command and
stopped, exit1 after about 48 seconds. Root verified batch log
`f3272a3dfd804d33efd4cba5500fa85c4700b0fe1c40be921fc6d545c3530fbb`,
compiler command `d8532cda...` and stderr
`468c640436be4bfe795c98a8ca6e06345d8c1d677c15dd5ae60d56fe40544290`.
The owning-context command is intact; patched lacks
`arch/x86/include/generated/asm/rwonce.h`, while native contains its
asm-generic forwarding include. Owner1 reports 20 generated asm entries in
native versus none in patched. Compile results record only kvm_main failure
and no objtool; CDO has no result. The terminal receipt is in D5 SHA
`2ce7602422a51999b9a7530a101db09fd6d127435225a66a66ae7e4b8d5db838`.

Root released design-only K4b-PATCHED-GENERATED-INPUTS-R1 as
`4c90eeeb-a520-4cbd-982c-aa58440e872e`, steered turn
`01a200eb-9c2b-74d1-ad97-1a98a044982c`. Architect0 must establish which
generated inputs are byte-identical native authority and whether any changed
generator input requires regeneration, using the existing 37 dependency records
and D6 preparation contract. The brief must cover the required input class and
a no-compile completeness check before one patched kvm_main proof; it does not
release execution. Owner1's direct clarification is
`2fd525a2-d373-4c89-91ae-078647003642`. No native recompile, new tree or
broadened source scope is needed or authorized by this investigation.

Progress response k4b-patched-generated-inputs: the execution hold remains.
The existing architect assignment covers the full generated-input set from
the 37 carrier dependencies and whether the approved source union changes its
generators. Current design remains `498d2ad6...` pending that amendment; no
second assignment or compiler attempt is needed. Next acceptance is the
proven input rule, followed by one patched kvm_main object before the rest.

Architect0 completed that rule at design SHA `9d2d28a5...`. Root read the full
amendment and verified generated-output manifest `90224388...` and changed
source manifest `c8c1cabe...`. The 37 dependencies close on 24 generated headers
(9 asm, 12 uapi asm, 3 include/generated); approved source changes intersect
none of their generator inputs. Only those headers may transfer, with exact
source/destination bytes, hashes and modes and unchanged configuration. No
broader directory, command, tool, object or source copy and no patched prepare
is released. Root dispatched the resumed package as
`67bd4866-8732-467d-95e7-69b690e9892f`, acknowledged on turn
`01a200f1-2687-7861-ac6e-4e3e91c8e3e8`. Owner1 first proves input completeness,
then patched kvm_main before the other 36/CDO; all native objects are reused.
The design gap is closed, while transferred-input and compiler evidence remain
pending. Architect execution capacity is released.

The generated-input continuation is terminal at the first CDO call. Root
verified the 24-row transfer table SHA `968c0910...`, patched emission
`9e570738641b8ae2807e7cc9c0cb0f2446845be893eee34a3dc25477afbba92b`
and compile-results compiler/objtool status 0/0. CDO status1 is recorded in
`a1c28981c63803fa59830a3bffe51c2a1993e0d9eb6116cdc365f20089d5cbfa`;
batch log is `45c6c80172f7b34aed8748ad3119fd64cafdfab2a40ef6dcf463da10b5896411`.
The failure is `find_local_syms` for kvm_main.c: the accepted target config
builds KVM as modules, while the invocation and later inspectors hardcode
vmlinux and its symbol table. No other patched carrier or CDO output exists.
D5's complete stop receipt is SHA
`8655ab4826b7a0ee220b4cf8b45fce808fc009a954ad0317b6f9657411cf6dbb`.

Root released design-only K4b-MODULE-PARENT-AUTHORITY-R1 as
`97193414-32b3-459d-80b5-4f74c3bf752a`, steered turn
`01a200f9-2370-72b1-a3bb-5dcbd349d70a`. Architect0 will establish exact
kvm/kvm_amd/kvm_intel parent name, symbol-table and downstream inspection
roles from the pinned producer/CDO contract, including full-target versus
built-in symvers applicability. Existing exact cached module/debug authority
is preferred; missing authority must be reported before expanding the current
no-module-link boundary. Owner1's clarification is
`8c1dfdf0-d694-43a9-8843-adc91e96546d`. The generated-input concern is resolved;
this separate parent-symbol input gap remains open. No successful computation
will be repeated merely to repair the CDO input choice.

Architect0 delivered module-parent brief SHA
`687e8271e09ea1cecc251505118580648d1361fe44c530c3f3f4c1378e0aded5`.
Root read the full subsection and accepts its source conclusion: configured
cached KVM modules have local functions but no STT_FILE rows; no unstripped
target output exists. CDO needs exact linked original family parents, with
25 common/6 AMD/6 Intel carrier ownership, and the actual post-patched KVM
module-build symvers table. The old vmlinux parent and .2 subset remain scoped
to their prior roles. The proposed minimum is one grouped three-module native
invocation and one grouped patched invocation, with no kernel or livepatch link.

Execution is not yet released. Root inspected the actual successful patched
kvm_main output (`9f8f06a9...`) and .d (`70dcd52a...`) and confirmed its Kbuild
`.cmd` is absent. The direct compiler/objtool driver wrote external command
receipts, so the brief's mandatory .cmd reuse/no-recompile condition cannot
hold. Clarification `656c55de-074b-46b0-9659-20ba6614063b`, acknowledged on
turn `01a20109-a2be-7842-a982-07fad0ad92ad`, requests a normal-Kbuild metadata
rule and reconciled preparation limits. A session lock refused the first
dispatch before delivery; the same ID/text retry succeeded once. No fake
command files, timestamp bypass or compiler retry was used. Architect0 retains
this design correction; owner1 remains parked.

Architect0 corrected the actual metadata and preparation boundary at design
SHA `292cf642...`. Root read and accepted the amendment: normal grouped
patched Kbuild owns fixdep/.cmd and module metadata; the prior direct object
remains preserved historical evidence, not a fabricated cache entry. Natural
prerequisites may run, with exact config, transferred header values, offsets
and external tools checked. The narrow link exception covers only the three
KVM goals together once in native and once in patched; native constituent
recompile or hash drift stops. Module family/FILE/sympos/export/CRC admission
precedes the first kvm_main CDO, then the other 36 comparisons.
Root released owner1 as `05a342ab-8a37-438c-a55e-086dfbc0d928`, acknowledged
on turn `01a20110-254b-71a0-a1cc-1d0feea96ca0`. This intentional target-module
analysis is within approved KVM source work; it does not release a kernel or
livepatch-module link, producer/capture/runtime or application mutation.
Canonical application remains clean at 5338a562/tree d1ae521d. Architect
execution capacity is released; owner1 retains K4b/D5 and watcher ownership.

Owner1 reports the resumed module-parent driver at SHA
`807dee8bb2fd7238a3844ed9fe60a0ab26d96cadd0756d3696b1bda50d5b9b75`.
Syntax, locked ShellCheck and the no-build post-import/module-destination/
49-owner/direct-proof checks passed; preflight receipt is
`d1aace9ce53d633f11dcc5c34ed21bc9d97a9b63212116da3e1835bf08c83a85`
and log `bb87e710...`. An initial linker symlink expectation was corrected
against the saved PATH and pinned real target before execution, with failure
log `da284dc8...` retained. No compiler or CDO ran in preflight. Admission
reported 30,564,380,672 free disk bytes and 68.25 GB available memory. Owner1
is launching one fresh watcher for the existing 10–25 minute bounded batch;
root starts no parallel observer or command. No module-parent result is claimed.

The module-parent watcher is terminal, exit2. Root verified native command/log
`dac69ae2...` / `2986054db2542a7479fe676b9a86f77b94be959a8275fe47cf3777403dda6776`
and batch log `11897ae4...`; D5 is now `8ca38b0b...`. All49 constituent
object/.cmd hashes remain exact. Kbuild chose `modules-only.symvers` and passed
no global-symbol input to modpost; ordinary vmlinux imports caused the stop.
The seeded configured Module.symvers is not a newly produced result.
Root released design-only K4b-BOUNDED-MODPOST-R1 as
`eb3a8e86-9009-4495-ae97-ef874e665ea3`, steered turn
`01a20120-8592-7561-9510-de300819893c`. The amendment must establish both
native/patched global-symbol or diagnostic behavior, actual output table paths
and complete configured import/CRC checks without a vmlinux build, fabricated
sentinel or acceptance based solely on warning mode. Owner1's clarification is
`2dcac21a-4549-4afe-8e52-e19795242336`; its execution remains parked.

Architect0 completed the amendment at `3a52d1ed...`; root read it and the
target modpost branches. The supported in-tree diagnostic uses
KBUILD_MODPOST_WARN=1 in both modes, with all non-import diagnostics fatal.
Generated native/patched modules-only tables must match each other and exact
configured KVM export rows. Complete independent undefined-symbol/binding
validation replaces no check: unknown strong imports, CRC/ownership conflicts
or unexplained differences still stop. The immutable full fb84 table is the
global and CDO input; the generated KVM-only tables are separate evidence.
These diagnostic .ko files are explicitly non-loadable and never artifacts.
Root released owner1 as `19104d22-c413-4f32-84f8-58e461dbed69`, acknowledged
on turn `01a20127-1e74-7861-b415-e9360b2c5bdf`. Native49 and existing
composites are reused, then patched parents and first kvm_main CDO are admitted
before remaining36 comparisons. Architect capacity is released.

Progress response k4b-module-link-modpost-contract: keep the three goals
grouped because they share the accepted module/export pass. The unverified
contract is tested in stages: all available native parent/export/import checks
must pass before patched Kbuild, then pairwise table/import checks, then only
kvm_main CDO before the other36. Root sent this ordering clarification as
`ecd9d34e-2fbc-41d7-86ec-02690c6885e6`, steered into the existing owner1 turn
`01a20127-1e74-7861-b415-e9360b2c5bdf`. It adds no run or approval gate and
does not repeat any successful boundary. Parent/CDO results remain pending;
the concern is open until that execution evidence exists.

Owner1 completed the corrected no-build preflight under driver
`4aa0c5064ad48396de217beb53a258e56b29df0867c9f44013be0e131762bc80`.
Receipt `1d7de619...` and log `ca4b48a2...` cover exact commands, native owners,
preserved composites and destinations; syntax, whitespace and locked ShellCheck
passed. Both grouped invocations use the accepted diagnostic warning mode, with
native admission before patched and paired admission before CDO. Native49 and
prior failed driver/logs remain preserved. Resource admission reported
30,525,030,400 free disk bytes and 68.42 GB available RAM. Owner1 is launching
one fresh watcher; root does not duplicate its observation. Link/CDO outcomes
remain pending.

That launch stopped before make/compiler/modpost at a receipt assertion that
still expected only 49 native .o files. The preserved state correctly contains
49 constituents plus three separately pinned composites. Owner1 is correcting
the check to exact 52-path membership, preserving terminal log `b387ff91...`,
and rechecking syntax/ShellCheck and the inventory before a fresh watcher under
the existing launcher-only allowance. No computation or contract changed;
module-parent and CDO validation remain unproved.

The next launch also stopped before make, at a later reused-tree check that
omitted its existing allow-composites argument (log `79f8da26...`, 26.4s).
Owner1 corrected that call and audited all six call sites; driver `eb96530e...`
passes syntax/ShellCheck. Root clarification
`4b1eaa6b-1518-4f69-aee1-2b158235a5b6` requires the complete actual reuse path
through the first-make boundary to pass without compilation before any further
receipt-only relaunch. It was steered into the existing owner turn. A watcher
already started must be accounted for without duplication or interruption merely
to reorder checks. No native-parent or CDO milestone follows from these repairs.

The r3 watcher is terminal after 219s. Root verified batch log `b5aaa8a7...`,
successful grouped log `ffd3f171...` and the false-positive diagnostic file
`68d5a6c4...`, which contains only the echoed command. Native module identity
receipts bind all three .ko/internal names/symtabs. Export table
`230ed6974199eb0a9886f0c00d80575c2033540b4573f97cb94efbaa2c2e5eb5`
contains 362 rows, with no missing/extra/unrelated rows; import receipt has
1,126 entries and the absent-weak receipt has only its header. Native objects
and composites remain unchanged. Owner1 will anchor diagnostic collection to
actual line-start WARNING/ERROR records and rerun the complete reuse/collector
preflight without make. The native computation is preserved, not repeated.
The module-link concern now has native execution/export/import evidence;
repaired admission, patched parents and first CDO remain open.

The complete normal-mode no-build preflight now passes under driver
`8b280452676dee3f4168c4d79f14f349c381f6d8ab513fb7d00112dfb093a505`.
Root verified log `5dee74d888566fd104893122c0bd778ff63da781a9c58ac639e862d2bd6e0013`
and its native-parent admission and preflight completion markers. Missing,
extra, unrelated exports and unexpected diagnostics receipts are empty;
manifest is `ee94413f...`. This closes the native module-link/modpost admission
gap without repeating native computation. Owner1 is launching the sole r4
continuation for patched parents, paired proof and first CDO. Root starts no
duplicate watcher; the paired/CDO part of the concern remains open.

The r4 watcher is terminal at patched host fixdep preparation, before KVM
constituents/modules/CDO. Root verified logs `3b885868...` / `79215123...`
and D5 SHA `ab630fe77a36789aea24ce38f5e1bba5fd69974b5a5a5284e1f030b15b663213`.
The driver exported NIX_BUILD_TOP from the fresh receipt root, while both
actual trees remain below object-batch-attempt8. The pinned wrapper correctly
refused absolute patched objtool/resolve_btfids fixdep outputs outside that
root. Config and source/tool authorities remain unchanged.
Root's bounded implementation correction `258ee00e-309a-4149-910c-c1b9ccb79681`
was acknowledged on turn `01a20142-87d0-7f30-961a-7417d1dde59a`. It applies
the existing design rule to the reused physical tree root, including fresh
temp subdirectories there, while keeping the receipt root separate. Purity
stays enabled; no parent-directory allowance or copied host output is allowed.
Complete actual-path preflight precedes a patched-only continuation. Native
proof is reused, and any conflicting pinned-source evidence returns for
clarification before a different approach.

Owner1 reports the corrected complete preflight passed under driver
`92887aea6aaf5d9faf964c99718bfc5d55d3177044ae6d5905f84b6b4bbb396c`.
Log `8ff27e1139fa8e128363aa4cfc9c4f4c5104b57d5ee0509cb85b440295ee79f1`
and receipt `93a1f3b4563c161d4a918027be8042a80c620aab9c47b6cf7ee97650918f4bec`
record exit 0 without make/compiler, exact build/temp roles, actual pinned
wrapper containment and native re-admission. The prior r4 driver and 48-file
partial generated state remain preserved; all 26 earlier generated authorities
remain exact. The sole fresh watcher now owns patched continuation. No native
rebuild or completed paired/CDO claim follows from this preflight.

The r5 continuation reached paired diagnostic parent admission and the first
CDO gate, then stopped substantively on x86.o. Root verified batch log
`0d82dda484464bc154e1f6e8509c8bdc453bfb6be6a34113ea0408e0b935e8b2`,
CDO log `e7848e91438ddbb9f096327b3e0843dd44f83d5203f035bd611671f460b8adef`
and D5 `851a31c00831d9d1a3f9fe2f39d023bb614b55261e31dd66f71153ed8493c107`.
Both modes have identical 362-row exports (`230ed697...`), 1,126 imports
(`5854d9f0...`), header-only absent-weak tables and empty export gaps/unexpected
diagnostics. kvm_main, dirty_ring and pfncache returned CDO status 3/no diff;
guest_memfd returned 0/output; x86 returned 1 with 21 unsupported jump labels
for kvm_has_noapic_vcpu, apic_hw_disabled and apic_sw_disabled in the ioctl/run
replacement functions. Remaining 32 carriers are unrun; all processes are
terminal. Root accepts paired parent proof for its diagnostic scope only.
Progress concern `k4b-module-link-modpost-contract` is resolved by this evidence.

Architect0 completed design-only package K4b-MODULE-STATIC-KEY-R1, assigned as
`3405620e-f80b-425d-80ce-b452e1821b0e`, acknowledged on turn
`01a20152-8bac-7640-a5a2-3b33e837c8e2`. Root read the complete final section
at design SHA `96e54e793d6a99a4bf0769e30ceb4359ed43faa3bf60d402a3991e9e353cb174`
and accepted its source-faithfulness, transition and evidence-reuse boundaries.

Owner1's read-only retained-object answer narrows the anticipated static-key
adaptation to four emitted functions: x86's kvm_arch_vcpu_ioctl and
kvm_arch_vcpu_ioctl_run, regs' __set_sregs_common.constprop.0, and VMX's
nested_vmx_enter_non_root_mode. No other approved changed function intersects
the three keys in the retained relocation map; kvm_vcpu_reset and the changed
LAPIC/AMD functions are outside this boundary. This is source/object mapping,
not successful adaptation or CDO proof for regs/VMX.

The accepted adaptation retains the redundant post-SET_LAPIC target update,
uses the exact false-key ordinary predicate in regs and the two named VMX
predicates, and moves the nested-page retry request into both configured
implementations immediately before each false return. It preserves the eleven
approved corrective sources and avoids replacing the large ioctl dispatchers.
No shared lapic.h conversion or private APIC-key import is allowed. Exactly two
new family-bound static_key_count imports are anticipated; actual emitted
closure and source-faithful transition behavior still require review/checks.

Root released K4b-STATIC-KEY-SOURCE-R1 to owner1 as
`55ae62a8-325e-4744-8821-b652b0ae76c6`, turn
`01a2016d-da48-7e11-91e3-6c3b5649619d`. The unit owns a registered isolated
combined Linux topic from native1dfea, exact replay to fd2c828f, then one
downstream adaptation commit; the existing vpsadminos-k2-common topic receives
only its canonical payload. Original K1/K2/K3 topics and payloads stay intact.
Quick checks and clean commits must precede mandatory affected-source review.
No compiler/module/CDO run is released in this source unit. Descriptors, series
and shared assembly wait actual emitted closure; the subsequent diagnostic
continuation reuses native evidence and refreshes the affected patched proof.

Owner1 completed the source unit with clean Linux topic
`05151d3f92652d1c1a4bdd50c8d769d9967dec46` / tree
`e5c0e5f1164e2901a8ceb571a941244914944301` above the exact eleven-payload
tree fd2c828f. The sole adaptation is four files, 19+/7-. App topic
`cc83416e6057a1c7357b5360aec03dbf8d4199d6` / tree
`d180d5605d3bb5f7775c823701c540a2a1888188` adds only the 134-line canonical
payload, SHA `3bd24b4fccee37cc3bccaa220f011fa7f1806e7a1666fd33acbaa6828b749ad9`.
D5 SHA `7b3d4e02b544c288f76cb108cc5e02cd22fa6412e6db33e507fe643836676fde`
records full series, zero-fuzz replay, source assertions and declared hooks.
Both topics are unpushed; no compiler/module/CDO work ran in this source unit.

Root classified the source change High risk for kernel security, static-key
concurrency and mixed-generation operation. Mandatory final affected review
`76da3d57-df01-44ba-a526-53b95d8ddf6f` was acknowledged on reviewer0 turn
`01a20189-86b1-7bc1-96e8-5c5ef6d8d3f0`. Fresh roster50 verified the retained
Daybreak/xhigh/review/read_only identity; no fallback or setting override.
General, Architecture, Scope and Risk lanes cover exact predicates, every retry
failure path, module/late-load lifetime, history/provenance and documentation
placement. Packet includes Linux1dfea..05151d3f and app30565844..cc83416e
complete series, affected diffs and no-migration/update-stream provenance.
This is component review; canonical5338 assembly and all emitted/runtime gates
remain outstanding. Owner1 is parked with narrow review-fix ownership.

Reviewer0 report `df326bf0-a349-47b8-9b8f-05151d3f9265` completed the exact
Linux12/app14-commit review at the retained Daybreak/xhigh/read_only identity.
No Blocking or Advisory findings; all source algorithms, predicate polarity,
retry paths, active-workload compatibility reasoning and bounded ownership
were technically acceptable. It found no obsolete history, migration,
persisted-state/schema/pin change or repeated update stream. Source plausibility
does not establish emitted or runtime acceptance.

The sole Important General/history finding is missing validation descriptions
in Linux05151d3f and appcc83416e. Root accepts it and released correction
`01f5d4fd-b06b-4817-a245-3b61c2b76b32`, acknowledged on owner1 turn
`01a20192-9a42-7433-ab4b-446838fa9315`. The repository patch-series validation
requirement is satisfied with short prose, preserving the workspace prohibition
on command transcripts/check headings. Owner1 must back up reviewed heads,
amend the same owners, regenerate canonical payload bytes and repeat only the
required identity/replay/whitespace/hooks checks. Linux tree e5c0e5f and patch-ID
9e38bca4 must remain unchanged. Root will directly inspect step9 remediation;
no source redesign or automatic reviewer rerun is needed. The finding stays
open and all compilation remains held until that verification.

Root completed step9 directly on the final remediation. Linux owner
`08a3ebc6c3bc373a4078e37ce196ae28862126d1` retains exact reviewed tree
`e5c0e5f1164e2901a8ceb571a941244914944301` and parent334b80ff. App owner
`fca02364d25a7d520c5574ee58939e8213d28f5f` / tree
`36fad7e77001743e59bb8b065a5c972872d53682` retains parent89073e9a and only
changes the canonical payload's commit header/message, with byte-identical
source hunks. Payload SHA is
`e8ae5f0e6a690899246888ed0ccac7cb03fb2cba094b4ec4300731281dd43e6b`;
patch-ID9e38bca4 remains unchanged. Both exact reviewed-head backup refs and
clean topics were verified. Root read the validation paragraphs and fresh
replay/source-contract/hooks logs d7ee3587/c77c49c2/8ee1d6b3; all passed.
D5 is `e1804309f611189d6498453939ba7ca5520512cfab2a8d60592279ee66e28394`.
Finding df326bf0 is CLOSED; review remains bound to its actual old heads plus
this explicit unchanged-source remediation proof. No reviewer rerun is needed.

Root released the adapted diagnostic continuation as
`948835d1-c4cc-4956-b976-ec57e0700a1e`, acknowledged on owner1 turn
`01a2019c-95bb-7d12-bfcf-02ef0b470565`. One complete normal-path no-build
preflight must precede a fresh installed-policy watcher. Native49/original
parents remain reused; only four patched constituents and ordinary dependent
module metadata/links may rebuild. Exports remain the exact 362-row authority;
the only anticipated import additions are static_key_count in kvm and
kvm_intel. CDO order is x86, regs, SVM nested, VMX nested, then remaining33.
First substantive failure stops; no producer, capture, VM/runtime, app wiring,
publication or integration is released. Old r5 proof stays historical.

The adapted continuation under driverc123a8a5 passed complete resume preflight
receipt165546eb, rebuilt only the four authorized constituents, and admitted
refreshed diagnostic parents with the exact two static_key_count additions.
Root verified terminal batch log
`e1b5c6e7d14816a8226f9e964776b175fc6bbb0cf5fbc7f474e2a3e566e116bc`
and x86 CDO log
`a492559ca8143a2498be4e4c070c098cef74e3e8fb8a07ce61f2107a91b0a480`.
D5 is `6071eb63fae46ce8a9d30dd0e6de450059183fa52f3e47f5d218253261fb7eab`.
First CDO returned1/no output:15 static-call sites across two emitted functions,
with nine __SCK__kvm_x86 keys. The tool requests KPATCH_STATIC_CALL; this is a
new source/patchability question, not a setup/receipt error. All processes are
terminal, remaining36 CDOs are unrun, and no retry or source edit occurred.

Progress response `k4b-static-call-patchability`: retain passed build/import
evidence and stop compilation. Root assigned design-only package
K4b-MODULE-STATIC-CALL-R1 to architect0 as
`4c11bb62-c48b-4f08-bfdc-7f1d9a166349`, turn
`01a201b8-aaf6-73a2-b324-7f187de53bc6`. It must map static-call sites across
all37 carriers to approved replacements, explain the emulator inline closure,
prove any supported translation and transition/lifetime semantics, and define
minimal source/evidence invalidation or a concrete unsupported result. New
source changes require committed quick checks and affected review. Owner1
retains evidence and clarification ownership; execution remains parked.

Owner1 clarified that no retained complete replacement-function union exists
for the37 carriers: selected-carriers is an object/reason inventory, current
target-entry counts are empty, and both current and historical CDO runs are
partial. Only x86's15 sites/two functions/nine keys are CDO-confirmed refusals.
Root steered architect0's existing turn with clarification
`7fc58f21-20ed-4601-a1b9-ec22dc99d5d5`: distinguish all static-call sites,
new source/ELF-derived candidate replacements and actual CDO-confirmed closure.
Do not fabricate complete emitted coverage or search repeatedly for a missing
receipt. Any residual pre-CDO mapping uncertainty must remain explicit in the
bounded source brief and subsequent first-comparison gates. No execution scope
changed.

Architect0 completed K4b-MODULE-STATIC-CALL-R1 at design
`23ba64fd9f6fa986a1851c33847e794afead9627f9063ec0f27f79e1d3d26aa5`.
One retained-object pass found437 KVM-operation sites across17 objects,
216 functions and133 keys. The conservative approved-source intersection is
33 sites/14 keys/five candidate replacements: x86's two functions/15 sites
are CDO-confirmed, while regs13, AMD nested4 and Intel nested1 are source/ELF
candidates only. The emulator carrier is explained by99082's x86.h inline
correction. Root read the full brief and accepted its bounded translation:
typed KPATCH_STATIC_CALL for mandatory operations, single-query NULL-safe
post_set_cr3, and existing live keys/module lifetime rather than copied state.
The five-file boundary retains prior placement semantics and adds only pure
mmu.h value factoring; shared dispatch/header conversion remains prohibited.

Root requested wording-only reconciliation as
`e1203bc9-b5be-45c6-ac4d-0eec04509cf0`, architect turn
`01a201d5-7d63-7d33-9308-046c45dd0349`: source/dependency checks precede review;
compiler/no-collateral emitted proof follows review;33 is a site mapping, not
a literal macro-count golden; and the exact kpatch header include already
exists in accepted KCFLAGS. Root verified retained kpatch-macros.h SHA
`e3deff4215087088e5a37f6078e7c6d8d948f33da21b17759266baccbdab20fd`.
No additional include flag or changed native command is required.

The source unit K4b-STATIC-CALL-SOURCE-R1 is released to owner1 as
`0bf7e613-3078-487c-8fc9-220e558bfef1`, turn
`01a201d6-80bd-7590-b9ac-bb968c764296`. Back up08a3ebc6/fca02364 and amend
the same logical owners into one versioned final downstream adaptation after
the unchanged eleven patches. Replace the provisional APIC payload with
kvm-use-ordinary-module-dispatch-for-livepatch; do not retain a second repair
stream. Scope is source/payload/dependency analysis/quick checks/commits only.
Retain permanent truthful validation prose. Committed materially revised source
returns to the retained reviewer before any new object/module/CDO execution.
The verification-wording correction is independent of this fixed source scope.

Architect0 completed the wording correction at designb02a5ddb. Root verified
the digest and corrected sequence: pre-review source/dependency checks only,
33 mapped candidate entries rather than literal macro counts, and unchanged
existing KCFLAGS/header input. Algorithm, five-file scope and single-owner
consolidation are unchanged. Clarification4b577689 delivered the final authority
to owner1's existing source package; no new implementation or compile scope.

Owner1 completed the source-only package at Linux
`53caf067b665183e229d8558486c7b82486da1a1` / tree
`c5f016339872b0367e187690076d68b718fbc2ea` and app
`8f296d19963997e69a70ee11d26479ab08d88fd0` / tree
`16223a1864ac50519b770bc1dd2854483aa956db`. The original eleven Linux commits
and parent334b80ff are unchanged. One downstream v2 owner replaces the previous
unpublished adaptation; dated backup refs preserve08a3ebc6/fca02364. Linux scope
is exactly five files,277+/40-; app parent89073e9a gains one632-line canonical
module-dispatch payload and no obsolete APIC-key payload.

Root checked the committed messages, complete Linux12/app14 series, clean
tracked indexes, exact parents/trees and payload SHA
`19e58ac96f405d4709bfd9b6d672e60c8c22c687382b40f8b6e40fbf27229fad`.
The final source receipt3228805e, dependency receipt324611f8, strict checkpatch
receipt a4ff0dc5 and declared hook receipt f9e52050 match the delivered files.
Zero-fuzz11-plus-adaptation replay and source-contract checks passed as recorded
in D5 at21ce3bd6. All16 mmu.h dependencies are within the retained37 carriers;
this does not prove compiler no-collateral behavior. No compiler, module, CDO
or runtime execution was released by that source-completion milestone.

Mandatory affected review is HIGH risk because it changes security-fix kernel
dispatch across live transitions. The verified retained reviewer0 remains
Daybreak/xhigh/review/read_only, thread01a1ee21-a7ae-7821-8653-02c3c3cf3b40.
Assignment `e3efcb47-35da-487c-b02b-1068754ebd66` started review turn
`01a201fe-b289-7912-8b37-d302a6881a53`, with General, Architecture/repetition,
Scope/proportionality and Risk/compatibility lanes. The packet supplies complete
Linux/app ranges and commit lists, no-migration and no-consumption provenance,
consolidation of the unpublished adaptation, documentation routing and the
source-versus-emitted evidence boundary. The prior static-key review is
historical context, not acceptance of this materially revised source.

Progress response k4b-static-call-patchability: source implementation and quick
checks now provide the next observable milestone. The single consolidated owner
preserves the approved scope, and dependency enumeration adds no carrier. Review
must settle the source semantics before x86-first CDO can test patchability;
the concern remains open until that emitted proof succeeds.

Reviewer0 completed the affected review at the exact assigned heads, retaining
Daybreak/xhigh/read_only settings and independent identity. Blocking, Important
and Advisory findings are all absent. General, Architecture, Scope and Risk
accept the source component: mandatory typed calls preserve the existing live
key, the optional operation preserves a single NULL-safe query, and source-local
helpers and MMU value factoring preserve the native predicates and approved
security algorithms. Module lifetime and active-workload transitions are
source-plausible; relocation, late-module and physical transition proof remain
later gates. The complete Linux12/app14 histories have one consolidated v2
adaptation, no obsolete active repair, no migrations or repeated update stream,
and no new merged/released/deployed/consumed component. Permanent source
documentation and deferred operator-page placement are accepted. No rerun or
remediation is needed for this no-findings report.

Root rechecked Linux53caf067/treec5f01633, app8f296d19/tree16223a18, canonical
app5338a562/treed1ae521d and payload19e58ac9 unchanged and clean in the tracked
indexes. K4b-STATIC-CALL-DIAGNOSTIC-R1 is released to owner1 under
`91208b66-479f-48c8-88ee-ad03bab47a9c`, execution turn
`01a20210-52d5-7ac1-b998-4351006cd13e`. Owner1 retains D5 and ignored diagnostic
driver/output ownership; source topics, app wiring and root records are outside
the execution boundary.

The related batch reuses native49 and original diagnostic parents without
recompilation or relink. The five-file reviewed difference is applied only to
the disposable patched source; the 16 dependency-derived objects and required
patched parent metadata are refreshed, while the other33 object/command hashes
must stay unchanged. Full normal-path no-build admission precedes a fresh
installed-policy watcher. Frozen configuration, generated inputs, purity/build
root, exact KCFLAGS/header/plugin/objtool and non-loadable diagnostic modpost
rules remain unchanged. Expected effort is roughly10-25 minutes, not a timeout.
Paired export/import/CRC and parent checks precede x86 CDO; then regs, AMD nested,
Intel nested and the remaining33 comparisons run only after their earlier gates
pass. All37 decisions are refreshed. The first substantive mismatch stops;
receipt-only repairs require terminal accounting and the complete affected
no-build path before a new watcher, preserving successful computation.

Owner1's prelaunch milestone reports exact reviewed source materialized only in
the retained patched tree. Historical five-file bytes, 16 affected objects and
commands, parents and metadata are preserved under
`.k4b-kvm-object-discovery/static-call-diagnostic-r1-prelaunch`. Driver
`9eeb67bdbecd853fc1cf595284a23dd6b281340f71cd57f15b0cb10384a522b3`
passes shell syntax, scoped whitespace and locked ShellCheck0.11 error severity.
The complete actual no-build resume path at reuse-collector-static-call-r1-r2
passed with receipt
`5512cf19d884221d30a6052ae74ba794ac52458c545626c4da52cf320464b0b8`:
all11 final changed-source paths, the16-object dependency set, native49 and
parent/import authority, and the accepted prior patched object identities match.
An earlier no-build predecessor-receipt mismatch was corrected before any
compiler execution and retained separately. Disk admission reports26G free.
Owner1 is launching one fresh installed-policy watcher under the existing
release; no duplicate observation or additional execution is assigned by root.
This is prelaunch evidence, not a successful parent or CDO result.

The watched run then stopped substantively with exit2 after about212 seconds,
before patched-parent admission or CDO. Native reuse passed. The grouped make
failed compiling svm/nested.c and vmx/nested.c because kpatch-macros.h was not
compiler-visible. Its pinned bytes remain present/readable at e3deff42, and the
literal command still names the retained build's kpatch include directory.
That directory is outside NIX_STORE and the exact rebound attempt8 build root,
so the pinned GCC wrapper strips the impure include before invoking GCC. V=1
records the pre-wrapper command and does not prove the effective include path.
This is a diagnostic input/purity mismatch, not missing source or a CDO result.
Batch log SHA is
`a9ce5a434de27cc5d4f7be3c1513d8c4ed54b0dafa99639c4d259d17aa80d681`;
grouped log SHA is
`2bd5263177804c1cc9e95714de741f9f86e45920bbf97b2e6f275eccff402fc1`.
Parallel make partially refreshed dependency objects before stopping; none is
accepted as a complete new diagnostic set. No retry, header copy, purity
expansion or CDO was run.

Owner1's final accounting is recorded in D5 SHA
`61e6194200b32250126b7e4a2d2ba0c72ba0427a616359cba2c51c0811efac06`,
which root verified. Of16 invalidated constituents,13 remain absent;
svm/svm.o was re-emitted byte-identically, while svm/sev.o and vmx/vmx.o changed
bytes with unchanged command hashes. The other33 were not invalidated. Old
composites and parents remain byte-identical, with config/generated/symvers
authority unchanged. Pre-mutation source/object/parent manifest is
`6bb5b3486f4860dddffd00cb5f681f3bc41c6ca3a243b3638446e7cc63377d76`.
All watcher/tool handles and diagnostic processes are terminal; owner1 is parked.
Clarification29bb8ca1 supplied these exact effects to architect0's existing
design package without adding execution authority.

Root released design-only K4b-KPATCH-HEADER-CONTEXT-R1 to architect0 as
`f1e3778b-c85d-4716-abfc-5092a9727857`, turn
`01a2022c-c42e-7491-9e32-3a0f791a387d`. The amendment must ground the effective
compiler include route in the pinned wrapper and producer layout, preserve
purity and native authority, and account explicitly for Kbuild command-tracking
invalidation if a shared flag changes. It must settle the complete required
header-input set and a compiler-visible no-object preflight before another
launch. No driver/source/build mutation is delegated to architect0, and no
new execution is released to owner1. Source review remains accepted unless the
solution changes its behavior; the current open question is diagnostic input
preparation.

Architect0 completed the narrow correction at design SHA
`4d7c67cdf265c1886cbfcdb200f06cc97fab986e626536228e48333e95db97fb`.
Root read the full new subsection and reconciled step4, accepting the supported
existing-relative-include route. Diagnostic staging copies exactly immutable
kpatch-macros.h/e3deff42 and kpatch-syscall.h/a61c8a4c, both mode0644, into
patched arch/x86/kvm. CONFIG_LIVEPATCH=y selects the existing kernel livepatch
header; inactive kpatch.h and other kpatch files are excluded. Source includes,
KCFLAGS and all native/Kbuild flags remain unchanged, so no flag-driven widening
of the16-object invalidation is authorized. These headers remain disposable
inputs and never enter Git, the payload or final producer source.

Root released K4b-KPATCH-HEADER-PREFLIGHT-R1 to owner1 as
`6373d368-36fb-46b2-8aeb-c7b4db63464a`, turn
`01a20235-9255-74b1-8f51-79565ca25824`. It permits the two-header staging and
four exact saved-command preprocessor probes with -M/-H and NIX_DEBUG=1,
through the pinned compiler chain. The probe must show that the wrapper removes
the old absolute include but retains the existing relative KVM include and
loads exactly the staged pair. Post-staging source/config/tool and complete
object/command/dependency/parent snapshots must not change during the probes.
No make, object removal/rebuild, parent refresh or CDO is released. Owner1 must
report terminal proof and park before root releases those later operations.
This input-only correction does not alter the independently reviewed source;
another source review is not required unless behavior or that scope changes.

Owner1's preflight milestone reports that staging baseline-r2 added exactly the
two approved regular mode0644 headers, with store/retained/staged byte equality
and no kpatch.h. Stage receipt is c6259519 and the post-stage state manifest is
13d4891e. The three partial object/command outputs were preserved,13 object
absences and unchanged old parents retained, and common pre/post state is equal.
An initial set-u local-initialization failure stopped before copying headers;
its receipt is retained. Corrected driver684df6de passed syntax, whitespace and
locked ShellCheck. Normal no-execution derivation for all four TUs passed at
admission bececdef with identical before/after manifest13d4891e, retaining the
saved compiler/plugin/flags and removing only output-producing arguments before
adding -M/-H. One fresh watcher will execute the four probes. These are staging
and command-derivation milestones, not effective-wrapper or object/CDO proof.

Owner1 completed the four-probe package with all four status0 results, one
terminal watcher run of73.9 seconds and no object/metadata effects. Root checked
driver684df6de, D5 SHA
`981744e5075136d5026aa09fd0a488a76a1875fd5f8e7270117a41e8e326efe6`,
run receipt
`9d113d11cf0830e1a4d6ffe6ab79d4d83cd90f195d0da1068749f12e5f427115`
and literal before/after manifest equality at
`13d4891e485a5633b0670cefb272c5c00f140d026b8c6256c64e2f0e36ec2d94`.
Direct receipt inspection confirmed the filtered old absolute include, effective
relative KVM include, only the two pinned kpatch headers and linux/livepatch.h,
and no kpatch.h in each closure. Header counts are870/765/780/804 for
x86/regs/SVM-nested/VMX-nested. Root rechecked clean Linux53caf067/treec5f01633
and app8f296d19/tree16223a18 plus payload19e58ac9 unchanged. No probe rerun is
needed unless a relevant input changes.

K4b-STATIC-CALL-DIAGNOSTIC-R2 is released to owner1 as
`c8a512d7-7839-449f-9e5a-567440fe9a48`, execution turn
`01a20247-fe60-7aa1-ab72-a62b5cb614a3`. The initial CLI dispatch met a busy
session mutation lock; the exact same ID/text/options retry returned the single
turn receipt, with no duplicate operation. The package preserves the failed
partial set, invalidates only the16 declared disposable objects/metadata, and
rebuilds those plus patched diagnostic parents. Other33 and native49 must remain
unchanged and uncompiled. Four direct TUs must depend on the staged pair and
the other12 must not. Normal resume admission precedes one fresh watched batch;
the accepted four compiler probes are reused without repetition.

Fresh parent/export/import/CRC admission precedes x86 CDO, then regs/SVM/VMX
nested and the remaining33 comparisons. All37 CDO decisions need current
results; no source candidate or historical parent substitutes for actual emitted
closure. The first substantive mismatch stops. Driver/output/D5 work stays with
owner1; no source/app/ref/index/wiring, loadable producer, runtime or publication
action is released. The expected10-25-minute batch estimate is not a timeout.

Owner1's R2 admission milestone binds disposable driver
`9b8f387f67a9cfd91f14bb454547211d758b297c9b1c79a317ae1907e0c9dc2e`.
Syntax, whitespace and locked ShellCheck0.11 error severity passed. The first
no-build branch at reuse-collector-static-call-r2 stopped before make because
it compared current inode/mtime fields to the older baseline, although accepted
bytes/commands matched. The corrected receipt-only branch snapshots current
statistics while retaining that byte/command authority. Complete normal-path
admission at reuse-collector-static-call-r2-2 exited0 before patched make,
verifying the exact partial16, unaffected33, staged headers, reviewed source,
config/generated/tools, purity/build-root roles and native49/parents/imports.
Neither preflight performed attempt8 object/module/CDO computation. Resource
admission reports26GiB disk and63GiB available memory. The existing release owns
one fresh watcher for the normal run; no duplicate execution is assigned.

R2's sole watcher/session49051 ended at exit1 after4m50s. Grouped Kbuild itself
completed, but the post-build scope check failed before parent admission or CDO.
The exact16 were rebuilt; four directly adapted TUs depend on both staged
headers and the other12 on neither. Twelve of16 changed bytes: four direct plus
emulate, debugfs, mmu/mmu, mmu/page_track, mmu/tdp_mmu, hyperv, svm/sev and
vmx/vmx. The other four are byte-identical. All12 indirect command files are
unchanged; only four direct command files gained the expected dependencies.
Kbuild also compiled vmx/posted_intr.o, vmx/main.o and vmx/hyperv.o outside16.
Their bytes/commands stayed exact, but real compiler invocations and new stat
metadata establish recompilation. The other30 unaffected objects were not
recompiled. The causal trigger and significance of the indirect byte deltas
are not yet accepted; neither raw inequality nor the tentative path-only label
establishes a functional replacement boundary.

The first collateral assertion stopped at emulate.o, leaving an11-row partial
delta receipt. Refreshed composites/modules exist but have no current
parent/export/import/CRC admission. All37 CDOs remain unrun. Native49/original
parents were reused without compilation/relink, and source/app/main stay clean
at the reviewed heads. Root verified terminal D5 SHA
`941f3409ac1b1ea3fa0263db9206f72dabe8ee19c96bf2b8e45ebefdcea1b61a`.
Grouped log is
`a66c634cf804a593a61683db9bef9db88bf2d2911f2b2e63e461ee38cc14087e`;
before/after constituent manifests are
`d5bb2369e9baebefbe13991c7f7dadadd78b099dfdb8d5bd0597dea8cabdcc4e` /
`297c70da2b4f4990fa82a707f4c3eb2164874a07882f9fec83c032715ac4d4b5`.
Header-dependency receipt is
`f61256801c30d85bcdd6d1fec4d0dffc28e440306dae89fd5479f558aa7f00c7`.
All watcher/command handles are terminal and owner1 is parked; no retry is
authorized by this stop packet.

Root released K4b-COLLATERAL-OBJECT-R1 to architect0 under
`3c245d76-3abd-4b7b-b497-b0c5dbbd03cb`, turn
`01a2025e-22ad-7532-a626-45ba296192da`, with final-effect clarification884f8dea.
Scope is read-only source/Makefile/dependency/ELF analysis and design.md only.
The brief requires causal proof for the three extra builds and one bounded
classification of the eight indirect object changes, distinguishing metadata,
allocated code/data/relocation differences and unresolved effects. It must
either specify a necessary bounded source correction or justify a precise
corrected gate and reuse boundary without silently accepting unrelated
replacements. No compilation, CDO, source/driver edit or broad inventory repeat
is released. Actual CDO and parent admission remain future gates.

Architect0 completed the bounded classification at design SHA
`caec3d41189c7ed6d67bd03928bc185a2d15d08727c48e9d650bbb3e6fc73b7e`,
lines5542-5656. Root read the complete sufficient brief. Six VMX saved dependency
sets spell mmu.h as vmx/../mmu.h; literal matching omitted posted_intr, main,
hyperv and pmu_intel while vmx/nested were already counted. Normalized source
closure is20/49, leaving29 noncarriers. Kbuild's actual newer-prerequisite rule
explains the three extra refreshes; pmu_intel already postdated the header.
Owner1 confirms this matches retained R2 evidence and made no intervening change.

The complete19-build partition is4 direct,8 indirect changed,4 indirect
byte-identical and3 extra byte-identical. Seven indirect whole-ELF deltas have
identical allocated content, instructions, symbols and normalized functional
relocations. The remaining mmu/mmu delta has identical instructions/functional
relocations, only the source-accounted local compiler ordinal944->946 and three
bug-table diagnostic line fields202->203. No unresolved functional difference
remains in that bounded admission classification. Actual CDO replacements,
imports and special sections are still unadmitted and must satisfy the original
functional no-collateral rules. No source/payload correction or repeated source
review is required for this evidence/collector correction.

Root released K4b-CURRENT-PARENT-CDO-R1 to owner1 under
`191c5fdd-5713-446e-9364-462711982fbc`, execution turn
`01a2026c-7dfc-7de0-b3d8-de4e4c77edc7`. It permits only ignored collector/driver
updates, read-only current-output admission and fresh CDO outputs/D5 evidence.
No compiler/preprocessor/make, native or patched relink, source/ref/index change,
new trees or producer/runtime action is released. Dependency normalization must
preserve real owning-command spelling and reject source-root escapes, with
external pinned tools checked through their separate authority. Current outputs
bind to the accepted R2 manifest and classification; no repeated disassembly or
build is needed. Complete normal-path no-execution admission precedes one fresh
watched CDO operation. Parent member/local/FILE/sympos,362 exports, all imports,
CRCs and diagnostics must pass before x86, then regs/SVM/VMX nested and remaining
33 comparisons. Every37 decision needs actual current evidence; the first
substantive failure stops.

Owner1's first complete reuse-only admission used driver
`3896bc8d3e208eb08796692f8c532e91f5ca047140ffb29db1ee9e0147f2936d`
and stopped terminal in session75902 before make, compiler, preprocessor,
watcher or CDO. Native49 and native parent/import authority passed; the exact
refusal was the previously unlisted undefined
`__x86_indirect_thunk_rax` in current patched `regs.o`. Root did not treat
the symbol as implicitly safe merely because the reviewed source uses
`KPATCH_STATIC_CALL`. Architect0 received the bounded
K4b-INDIRECT-THUNK-IMPORT-R1 clarification under
`eab1b8a5-bf23-4752-b997-f5dcfb6bd02a`, turn
`01a2028a-67ba-7350-acf6-85e0dd8a0f93`: prove the exact call-site
instruction/relocation and configured provider/export/CRC, close every expected
thunk import across the current parents, or classify the import as substantive
drift. Owner1 and all existing output authority remain parked unchanged.

Progress response k4b-dispatch-thunk-import: resolved for parent admission by
designdccb1e87. The complete all49 scan maps added PLT32 thunk relocations only
to approved dispatch sites: regs rax12+rdx1, SVM nested rax4 and VMX nested
rcx1. Frozen fb84 authority binds rax/rcx/rdx to exact vmlinux EXPORT_SYMBOL
CRCs 0x65487097/0x66cca4f9/0x6383b27c. Native kvm already imports rax+rdx and
native kvm-amd imports rax, so the exact parent delta remains static_key_count
for kvm and static_key_count+rcx for kvm-intel, with no kvm-amd row or removal.
Root released owner1 under `1f8e1931-4e6f-4c6e-8fd4-b4ddf623e4c1`,
turn `01a20291-c0c5-7ed1-aeef-9e351d354515`, to enforce this matrix and
resume existing-parent admission followed by x86-first37 CDOs. No native scan,
rebuild or source edit is released; emitted imports remain separately gated.

The first continuation under dccb1e87 used driver
`00c225090f1119996b105895990394040b088df91920d092e43b6707f6b96a05`
and stopped terminal in session82549 before patched-parent acceptance, watcher
or CDO. Its all49 scan found11 additional
`R_X86_64_PLT32 __x86_indirect_thunk_rax` rows in current x86.o: two in
`emulator_read_write_onepage` and nine in `kvm_vcpu_reset`. Expected18
versus actual29 thunk additions failed only on those x86 rows; no thunk row was
removed. Actual additions are bound by
`934672a458ba93b8ba129ca2a7a04cb0e2d8eb697e0c3290a5cdc4589c0edb13`
and terminal log
`692b8f1e7d18cb2930a21d181ecdf547a330375fcbb2bc1ecd754e2b70a48e91`.
This reopens only the object-delta model, not the reviewed source. Architect0
received K4b-X86-THUNK-MATRIX-R2 under
`ed95fc7b-e024-4b47-9502-d03d6febed67`, turn
`01a202a7-dedc-7523-ac37-c86f1e2b4c2a`, to reconcile the11 additions
against the reviewed15 x86 dispatch sites and recompute the exact all49 matrix.
No whitelist widening, parent admission, rebuild or CDO retry is released.

Progress response k4b-dispatch-thunk-import: resolved by the final
design5bedffcc matrix, superseding only dccb1e87's false no-x86 expectation.
The exact count is29 added PLT32 rows and zero removals: x86 emulator rax2,
x86 reset rax9, regs rax12+rdx1, SVM nested rax4 and Intel nested rcx1; the
other45 objects are empty. The reviewed reset source map has13 old static-call
sites, while current ordinary dispatch shares four branch operations and emits
nine added calls; one unrelated native/current rax thunk is outside the delta.
Provider CRCs and the exact three-row parent delta remain unchanged. Root
released owner1 under `820027e3-97ed-455d-9662-f1707f0dc098`, turn
`01a202b2-6da5-7183-8e8b-b9d3a89a8d5f`, for one complete reuse-only
admission followed by the existing x86-first37 CDO sequence. No object rebuild,
source change or broad inventory beyond the exact matrix is authorized.

Progress response k4b-parent-admission-replay-loop: accepted; narrow the
unchanged-input replay before another full admission. The two prior complete
admissions stopped on expectation-model errors, while native49, config,
generated inputs and native-parent authority did not change. A third broad
read-only hash pass had already started when this concern arrived. Root steered
the active owner under `a488faa9-6a4b-4624-beff-d8fbe82cd02c` (same turn
`01a202b2-6da5-7183-8e8b-b9d3a89a8d5f`) to stop it at the next safe
pre-parent boundary, preserve partial receipts, and run only the corrected
29-row assertion against the retained all49 table. Exact bound input identities
must still match before reusing the successful native/config/generated/parent
receipts. If they do, execution resumes at patched-parent delta and x86-first
CDO; a changed identity reopens the full admission. No duplicate watcher,
rebuild, source edit or weakened gate is authorized.

Progress response k4b-parent-admission-replay-loop: resolved by the narrowed
method and delivered parent milestone. Broad r3 stopped terminal exit130 before
native-parent, patched-parent or CDO work. Focused driver assertion passed
exit0 in5.2s with exact29 additions/zero removals, five sections,
rax27/rcx1/rdx1, exact key/provider binding and current/native49 identities
(log `942f3b5d...`, receipt `1d88ff01...`). Reuse-only r4 then admitted
the existing current parents without make/compiler/preprocessor/relink/CDO:
exact362 exports, exact three-row import delta, no removals (parent receipt
`8f01d7a4...`, log `3201ac6f...`). The next fresh watcher uses CDO-only
driver `8d3fc5be489c345b88d2823a7855ef2c10f9284c3ae57ee4499162820352aed1`
bound to r4/current37 identities; no admission replay is needed.

The first CDO-only watcher ran the one released command and stopped on x86.o
before substantive comparison: create-diff-object reported
`BUG_STRUCT_SIZE not set`, produced no output and recorded x86 status1. Exact
log is `060e4fa652624706e28b9fd95e333f6d8adf8b9b9ca49b68824e247e556207d2`.
The saved producer environment SHA
`440d62c80e23af1c04b3a41a4b5ba7954d7f95b6211566dfbe4a63262939573c`
exports `BUG_STRUCT_SIZE=12` and `ALT_STRUCT_SIZE=14`; the CDO-only driver
selected that file but omitted the source step. This is a launcher failure, not
CDO evidence. Root released owner1 under
`9048d646-4db0-4c5d-9df8-abc1d2fc5118`, turn
`01a202d1-5c27-7c80-a7c5-3fd188be2099`, to source the complete exact
environment, assert both sizes plus admitted identities, then rerun the same
x86-first CDO-only sequence. No admission replay, lone-variable workaround,
rebuild or source edit is authorized. D5 at this stop is
`df84635ca364d07a6cf7354fecefc16b7674588e9aa8eadf841fdae56e7120e6`.

The corrected CDO-only driver `8564761c...` sourced that exact environment and
passed prelaunch identity checks with `BUG_STRUCT_SIZE=12` and
`ALT_STRUCT_SIZE=14`. Its single fresh watcher then reached substantive x86
analysis and stopped status1/no output at
`prepare_emulation_failure_exit()+0x6f`: the emitted function uses module-owned
key `__SCK__kvm_x86_get_exit_info`, and CDO requires `KPATCH_STATIC_CALL()`.
Exact refusal log SHA is
`9c5f8bf3b9ccef42fcec02da2907a11395cc7cb5182b484dd5854d9ddeb25f1f`;
regs, AMD, Intel and the remaining33 comparisons did not run. This is new
source/emission evidence, not a launcher or admission defect. Architect0
received K4b-X86-EMULATION-STATIC-CALL-R1 under
`3be01dae-a758-41f5-a93d-1bbf1cc5fb79`, turn
`01a202d5-3e58-7ab0-a0a1-6807ce982f8e`, to determine exact selection ownership,
the complete x86 replacement/static-call boundary and the smallest safe
source-level disposition. No retry, source edit, descriptor widening or CDO
continuation is released. Owner1 remains parked. D5 is now
`0613ca11fdda8aa1d5f9dad1bed7a695a801aee9525e14d36a8497879eee155b`.

Progress response k4b-x86-emitted-carrier-static-call: resolved at the design
boundary without resuming compilation. Count-closed x86 analysis proves only
three changed text sections; unchanged `prepare_emulation_failure_exit` enters
CDO closure because its owned fortify string records line8372 natively and
line8375 currently. Seven other suffix-only candidates are not converted. The
accepted choice is one mandatory, typed `KPATCH_STATIC_CALL(kvm_x86_get_exit_info)`
with the existing six arguments/casts, not fragile `#line` or source-layout
choreography. Root released only the consolidated Linux x86.c and mirrored
payload amendment under9dd1c470. That source unit is now clean and committed at
Linux `bd84d586`/tree `130c7de4` and app `76e2e701`/tree `5bee7201`.
Relative to the reviewed v2 heads, only x86.c changes by3+/2- and its canonical
payload is regenerated; the other four adaptation files remain byte-identical.
Zero-fuzz replay, strict checkpatch, source-contract, whitespace and normal app
hooks passed. High-risk General, Architecture, Scope and Risk affected review is
active under `f988958d-5b79-4a62-ac37-c8edf1e926b3`, turn
`01a20308-7128-7252-b63d-aa79181ef967`, at retained reviewer0
Daybreak/xhigh/read_only settings. A separate x86-only rebuild/parent/CDO release
still waits for review reconciliation; later36 comparisons remain blocked and
no watcher or compiler is active. Current D5 SHA is
`63a1eff995cd1b1370fec44dd776771ad5f6e5a300c12ed1ba6d12346e3a7b84`.

Reviewer0 completed the mandatory affected final review at exact Linux
`bd84d586`/tree `130c7de4` and app `76e2e701`/tree `5bee7201`, report
`4a66d2e8-9b45-46fc-a1d9-bd84d5863b05`. Risk is High because this kernel
security adaptation affects host behavior, active KVM mixed-generation frames
and supported reversal. The retained independent reviewer used
Daybreak/xhigh/review/read_only and covered General, Architecture/repetition,
Scope/proportionality and Risk/compatibility. Source correctness, exact typed
arguments, module lifetime, old/new frame behavior, one-call proportionality,
complete Linux12/app14 histories, no migrations, no obsolete active payload and
no repeated dependency/input stream all pass. Documentation placement passes
except one Important General finding: the Linux message and mirrored payload
retain superseded v1/v2/v3 chronology while omitting the decisive final-state
fortify source-line-string closure explanation. There are no Blocking or
Advisory findings.

Root accepts the Important finding and released mandatory-review step9
remediation under `9f2d53a5-3dd7-4fb0-ab1b-9a09a51e75fc`, turn
`01a20310-fe35-7221-9fee-d67a48010d95`. Owner1 may amend only the Linux
message and regenerated canonical payload/application owner. Linux tree and
source diff, patch ID and five-file boundary must remain exact; the final
message replaces development chronology with the fortify line8372-to-line8375,
identical-text/relocation, module-key rationale and preserves pending gates.
Root directly verified final Linux `29240d0b` retains tree `130c7de4` and final
app `ca5bcb47` carries the canonical patch at SHA `591d5461...`, blob
`4d642403...`, unchanged patch ID `b7287bec...`. Reviewed/final payload bytes
from `diff --git` onward are byte-identical at SHA `e6acbc8a...`; backup refs,
parents, messages, line widths, hooks, clean indexes and D5 SHA
`80d20940d6e50ca6f134f34431ae11b27f44d451f42a0e7efe564bd61b2ce943`
pass. The Important finding is closed under step9 without a reviewer rerun;
source/design did not change.

Root released K4b-X86-EMULATION-CDO-R1 under
`e03fb2ae-80ef-4233-8966-dd117c7c4b09`, turn
`01a20318-3319-7992-855b-db9b3dc769ae`. It may materialize the reviewed x86.c,
rebuild only patched x86.o, refresh/admit only patched kvm.ko and run only the
x86.o CDO through one fresh Luna/low watcher after a complete no-build preflight.
Native49, original parents, other48 current objects/commands and AMD/Intel
parents remain exact and untouched. The run stops terminal on x86 pass or first
failure; regs/AMD/Intel and the other36 comparisons are not released.

Owner1's prelaunch identity check stopped before materializing final source or
running a driver/watcher. Accepted native manifest `df1d53f9...` expects x86.o
`34f6f3dc...`/5,112,240 bytes, but retained native now has
`1aed1748...`/5,087,376. Accepted current manifest `297c70da...` expects
`c86316e4...`/5,110,552, but retained patched now has
`b4984f80...`/5,085,696. Both actual objects have mtime
2026-11-22 11:53:44+0100, later than their still-exact saved commands. Other48
native/current object-command pairs, original native parents and all current
patched parents remain exact; disposable patched x86.c is still the earlier
reviewed source. No authoritative retained copy of accepted native x86.o was
found. Receipt SHA is `f3e310da...`; D5 is
`4ca43fde41ed706fc0f8e7b647a8c99f0a2cea3607348c672656fa1f3a343c9b`.
No mutation, build, CDO or watcher occurred.

Root assigned K4b-NATIVE-X86-IDENTITY-RECOVERY-R1 to architect0 under
`4caa5012-e7d2-45c5-bbc4-682ea2bf678b`, turn
`01a20320-28e7-73b2-acb6-a172c833ff16`. The read-only design must establish
the later bytes' provenance and choose exact authoritative restoration,
reproducible reconstruction with equality gates, a fresh bounded pair, or an
unsupported stop. Guessing bytes, weakening the expected hash, extracting from
a composite without proof or relabeling the later native object is forbidden.
Owner1 remains parked and no execution is released.

Progress response k4b-indirect-rebuild-closure: resolved for build admission.
The normalized20/29 dependency partition and complete19-object classification
explain the missed gate without a source change or another rebuild. Root
accepted current-output reuse and released the smallest parent/x86-first path.
Native/probe evidence remains preserved; functional emitted closure is still a
separate mandatory CDO result and no unrelated replacement is waived.

Progress response k4b-effective-header-path: resolved. The four real wrapper
probes demonstrate the previously missing effective-path boundary and unchanged
state. Root accepted the proof and released the bounded R2 continuation, reusing
native and probe results. Header availability is now established; source
patchability and emitted no-collateral proof remain separate pending gates.

At the earlier preflight-only boundary, the observer concern matched the failure:
normal-path admission had not exercised effective post-wrapper parameters.
Release6373d368 therefore permitted only the two inputs and four preprocessor
probes, with no object build. Their successful terminal proof now satisfies
that restriction and supports the separate R2 release above. No duplicated
watcher or preflight was added in response to the observer.

Progress response k4b-static-call-patchability: independent review now accepts
the source semantics and consolidated history. The next observable result is
the refreshed patched-parent proof followed by x86's first CDO acceptance or
concrete refusal. Native evidence is reused; no setup reconstruction, source
expansion or runtime campaign is authorized.

The first K1/K2/K3 units do not build or execute code: source-faithful payload
preparation is independent of shared descriptor/oracle and emitted-closure
work. Shared .5 assembly waits for accepted source units and final corrected
.2-.4 lineage. No producer, capture, VM or runtime operation is active.

The 99283 source milestone is faithful without adaptation: isolated Linux
`a663d05141b16faa0bbf25691cd1c35ccdb5f5be` (4d39) followed by
`39af8ab261a29203849dc5e3931a902d91b55c6e` (ea913), final target file equal to
the canonical corrective source. New payload SHA-256 is
`870f93cf87f81698313bf0322b81991d8a25c36ff44f0720af28105da3a10fd5`.
Root supplied the two exact target-page sentences after the main writing pass.
The six-path candidate also added a timeout-discrimination probe to the ordinary
conntrack workload. Root inspected the actual shared adapter: it starts that
workload on native before loading .2 and keeps it running through reversal to
native. An unconditional final-union timeout assertion cannot satisfy those
stages. The canonical process also separates source/bug-discrimination evidence
from livepatch operation qualification. The kernel payload remains approved;
the accepted reconciliation is to retain the established ordinary
lifecycle helper/validator and keep the source-discrimination evidence outside
executable qualification. No runtime test exposed this finding; it was caught
by source inspection before any realization. Owner3 had admitted the changed
2,090-path graph, but interrupted its fresh watcher before realization launched:
no qualification log/status exists, the exact output is absent and all owned
processes are terminal. There is no result claim or uncertain build effect.
No blind retry or phase-sensitive replacement harness is released.

K1's accepted source packet confirms only the anticipated target adaptations:
31592 retains the target pin-memory policy while moving the approved lock
coverage; 46059 uses the target's pre-rename capability helper; 46071 and 46032
preserve the LBR/VM-exit cleanup union. No new prerequisite or refactor is
indicated. Registered topics `vpsadminos-k1-amd` and `linux-k1-amd` use branch
`2026-11-21-livepatch-k1-amd` from exact c15 and 1dfea respectively. Source
head is `a872c1e2813b1f70065bf76cfdf07498689cb847`, tree
`b6fe63e3539c57c2ec9989e10f02b7380bba454e`; the app topic is
`471fe68cde9a7079064d1a3d7d6d8895f8598b00`, tree
`cf4b9dc6595bc8a8699ded5dcf93f24903cc196b`. Root independently verified
both clean topics, exact source progression, four app paths and their hashes,
and unchanged clean main. The [owning evidence](d5-assembly-evidence.md#k1-amd-kvm-source-and-payload-package)
has SHA-256 `59e1da7925cec5e91a301af37efc6cceba2baa25685e9e17140804c4ba1a34a1`.
It records exact replay-tree equality, incomplete-union negatives and normal
hooks. The source delta is three AMD files, 27 additions/21 deletions; the
app delta is four payloads, 343 lines. All owner0 processes are terminal;
descriptor/oracle and emitted-interface work still awaits its next release.

K3's complete source packet is accepted; no adaptation or new prerequisite
was required. Root verified
the isolated Linux chain from exact 1dfea through
`489e3821b319015c17dbe6477f2e48829ca98ea9` (68081) to
`f548c27598fbe0493d1da336c8d4ecd3478e5207` (99176), final tree
`dfe101141e1469ce8abea15b152a52a0cfa31b79`. Owner4 reports canonical upstream
metadata, zero-fuzz replay and final nested.c SHA-256
`069dde0768884f9441b1767977b609c0e7c08e70501924065e1a8fd09c3cc7d2`.
The first-only source lacks MMU unwind; the second patch cannot apply alone to
the target and supplies no page cleanup. This supports the required union at
source level, not emitted-artifact or runtime acceptance. The isolated app
topic is clean at `59377c70e6652d372af702ccfa72d279824b7bd6`, tree
`42ff905164807e6b326a455d686e367791e5eee5`, with one commit adding only
the two assigned payload paths (125 lines). Root independently verified the
full heads, trees, two-file scope, both payload SHA-256 values and clean
topics/main. Payload digests are `34f2c6bc6270696a6774e5ecedc4a69c7e1aced61a31eea51e4b4331ab62bac3`
and `0a6e45314f8eb201c5ebce5cd394ed4fc443eee54781d9cadc9bdd1c2b15224b`.
The [owning evidence](d6-reqsk-assembly-evidence.md#k3-intel-kvm-source-and-payload-preparation),
SHA-256 `c1114c6d038b5686f6eb9845fecc17734a8752ba171482ac08072a2fa56b3cc9`,
records successful normal hooks and source replay. Its canonical patch-generation
workaround for missing promisor trees preserves exact source messages, authors,
dates and deltas, with the leading From object bound to the real source commit.
All owner4 operations are terminal; no descriptor or runtime continuation is
released. Mandatory final assembled-deliverable review remains open.

The user clarified: "I only wanted to add possible KVM-related CVEs" and
confirmed the intended interval is still6.12.113 excluded through6.12.118
included. Keep the existing36-CVE authored scope; propose only KVM-related
additions for AMD/Intel x86_64. Other-architecture fixes are out of scope.
The lead's expansion to hundreds of possible additions exceeded that intent.
No such payloads were authored and no broad implementation is queued.

Root retains [selection-reaudit-proposal.md](selection-reaudit-proposal.md), SHA
`c518ba29ca6073277817a6bb72cbe2cac8c9a9c4083b2f7256f23257fa7d2ccb`,
as reference research evidence, not the current implementation proposal.
The original 36-CVE authored scope is
unchanged. Additional joined CVEs comprise 201 preliminary candidates,
194 conditional possibilities, 57 native responses, two unresolved cases and
240 positive exclusions. The separately named CVE-2024-21963 adds one native
response. Source-proven unjoined vulnerability groups and five unresolved
virtualization signals remain separate from CVE counts.

The internal label `VIRT-14-99283-r1` is withdrawn. Its fourteen entries
combined eleven KVM CVEs and three IOMMUFD/vhost entries; supporting facilities
must be distinguished from KVM itself and not automatically included. It was
never a release version or an approved selection. CVE-2026-99283 is a separate
finding in the existing36: the authored group includes the original4d39 fix
but omits its later same-rangeea913 correction for tuned conntrack timeouts.
Explaining and correcting that existing group does not add another CVE.
The source-only correction package may author the newly approved99283 payload;
KVM payload work waits for the sufficient design brief. No runtime operation is
active. The prior all-parked boundary ended with the user's proceed instruction.
Progress response selection-scope-expanded-beyond-kvm: the broad proposal is
withdrawn and the [current plan](plan.md#approved-kvm-source-selection)
now lists only eleven direct-KVM CVE sources (four candidates, seven
conditional). Three other KVM CVEs have native-update responses; the three
IOMMUFD/vhost proposals remain separate and unselected. The99283 missing
follow-up is explained separately as a correction inside the original36.
The broader audit is retained without authorizing any non-KVM addition.

Ordinary bugs remain outside standalone livepatch scope. The latest user direction is: "ok let's limit live
patches to vulnerabilities, backporting also bugs would make them too large".
This supersedes the temporary broader mandate. Security fixes without a CVE
remain eligible when their source establishes security relevance; ordinary
bug fixes may enter only as necessary exact prerequisites of a selected
vulnerability correction. All active owners received this narrowing.

The user further specifies "we care only about x86_64, amd and intel".
This audit targets x86_64 AMD/Intel CPUs; other architecture/vendor-specific
source can be excluded with evidence. Shared and compatibility/guest code that
executes on these hosts remains in scope. This is session applicability, not a
hard-coded restriction for the reusable guide.

On
2026-11-21 the user rejected the default-host-only virtualization exclusion:
KVM is usable from vpsAdminOS containers. The user requested reevaluating the
patch selection and improving the rules, initially included ordinary bugs,
then narrowed the scope as quoted above. Terminology is containers in
vpsAdminOS and VPS in vpsAdmin.
The 16 historical virtualization exclusions and other default-use/module-list
assumptions are reopened. The original 3,321 stable changes and 730-CVE join
remain the frozen enumeration baseline, not proof of complete semantic review.

Architect0's earlier criteria and three-file design were accepted at SHA
`3c5ee8e734e986ff7a8cd53d48ab1b8d2420e7dd41543835e8061a5f7dde6b58`;
the ordinary-bug portions are superseded. Architect0's vulnerabilities-only
amendment c0462f94 is accepted and parked at design SHA
`67046934d73b4d6b513b3fcc16d098c9a70626103bf0f4c56079167db4b5b6b7`.
The complete commit/non-CVE universe is accepted as an enumeration baseline.
Owner0 completed the narrowed one-file guide correction; the broad draft was
never committed. At that guide checkpoint main was clean at
`c15a03f1c0cc0af8970d5c6547f051b80f508d3f`, tree
`a8a46b066a6f8057705c7c39c603ab3ba480c532`. Its only change from d74 is
`docs/os/livepatches/security-backports.md`, 45 insertions and four deletions;
both existing routers are byte-identical to d74. Strict MkDocs, declared hooks
and focused scope/link checks passed. Reviewer0's final HIGH-risk General,
Scope and Risk review `e2c1c2ab-83b7-43e5-88dd-2c7ccb36a41d` passed with no
findings, including the complete twelve-commit history and no-migration/no-
repeated-stream conclusions. Root accepts the documentation package and review.
That guide review approved no additional vulnerability source group. Its
36-CVE/prerequisite stack and checks remain historical evidence; the subsequent
approved KVM/99283 work and current head are recorded at the top of this file.
The original6.12.113-to-6.12.118 range and AMD/Intel x86_64 target are unchanged.

Architect0's first source checkpoint confirms the target builds AMD and Intel
KVM as modules and defaults nested SVM on when its module loads. Historical
boot-list and automatic-loading evidence cannot justify a KVM exclusion.
CVE-2026-99312's stable fix is
`f55a3e4e08dc004b4bab7c1e9323d7e7e96e266a`, first in 6.12.118, upstream
`c7c288d178cb0b78d3464a616b16b1aa0b316049`. It is absent from target1dfea;
its active-guest transition and emitted closure still need assessment.
The full interval has 2,591 commits without a CVE in the retained730-record
join. These require security/dependency/outside-scope dispositions, not a
general ordinary-bug livepatch assessment. Root accepts the corrected
criteria; the reviewed guide now records them independently of the remaining
per-source audit.

Owner1's final count-closed ledger is accepted for audit routing only:
3,321 unique commits = 730 with a current joined CVE + 2,591 without one.
Primary partitions are 5 release markers, 31 other non-runtime changes,
114 virtualization, 633 network/BPF, 833 storage/filesystems,
323 core/memory/security, 1,371 hardware/architecture/drivers and 11 other
runtime changes. The ledger retains 133 cross-domain overlaps separately.
No partition is a semantic applicability or exclusion result. Virtualization
contains 25 joined and 89 unjoined commits, so the audit is broader than the
16 historical excluded CVEs. Source ledger
`.selection-reaudit/universe/universe.json` SHA is
`d2c55b3417d6e2d1df53981e33f6bc87e6b38d168c5417b40fbee20e9d82aa04`.
The final record includes 17 explicit reverts and 9 exact in-range supersession
pairs. Among unjoined commits it identifies 4 approved prerequisites, one
named security record, 38 security/CVE message signals needing primary
validation, one analogy-only reference and 2,547 with no security evidence in
this bounded check. The last group is not proven unaffected; retain it for
correction/dependency joins without promoting ordinary bugs. Root verified
the durable packet SHA
`586f9ab1d1b8630a0ff5d185fbea1f2a383dd9aeda0c7732163ae6727222ba86`.
Owner1 completed the 64 joined core/misc/build/config vulnerability rows and
six routed unassigned-security signals. Root read the complete source packet
at SHA `dc764f8c210bd54000d0e36f11147d427dce43473f60791080e65b55608fd1fd`;
architect0 found no design contradiction. Joined selection is five include,
25 conditional, eight native-update responses and 26 positive exclusions;
preliminary suitability is 21 candidate, ten conditional, three native_update,
four unsafe_or_unsupported and 26 unassessed. Trusted keys/TPM, AF_RXRPC key
reads and key-type removal (99221/99222/99224) reopen; default-module/workload
assumptions cannot exclude them. New proposals include CVE-2026-99245 and
non-CVE mmap-accounting `b0544dac...` and AF_ALG disclosure `b4526c09...`.
The other four routed signals close as one exact-config exclusion, one
dependency-only source and two ordinary non-security changes.

Root accepted narrow correction5bebfe95 at final core packet SHA
`cff245f67b60c58f185481cf582102eb54d1ff11a1b6c9471a7f1c609fadd45f`:
99249/99244 preserve the existing installed .2 emitted-closure proof, and the
two new non-CVE groups now cite exact target iterator/accounting behavior.
Counts and dispositions are unchanged; no repeated compilation or source audit
ran. Owner1 is parked. Runtime qualification and approval of new exact source
groups remain open. The latest accepted network/BPF source packet is
`candidates-network-bpf-reaudit.md` SHA
`ea6fb16f4875e29b5398fbc07775cfababf71733ce7db87b703dbc6fd43d0050`.
Root independently verified one canonical current row for each of the 229
joined CVEs, exact frozen membership, source-family result counts and the two
remaining defers. Final selection is 94 include, 37 conditional, two defer,
26 native-update and 70 exclude; preliminary suitability is 95 candidate,
36 conditional, four native_update, 23 unsafe_or_unsupported and 71 unassessed.
The 633-commit universe remains 229 joined plus 404 unjoined. Eighteen already
selected CVEs are retained; five unjoined security groups remain proposals.
No new source approval or payload follows from this acceptance.

The original packet SHA9dbbdc1d and hardware intermediate SHA554b0e6d remain
historical authorities in the packet. Their competing current rows have been
reconciled. Architect0's source-group brief and exact-target citations for the
five unjoined groups are accepted. The original 100 deferred rows are frozen
as four sequential families of 34/15/20/31 in
`.selection-reaudit/network-bpf/deferred-families.json`, SHA
`13bb39ab4e7e47efde038b5f83e0a971cac62f7bc9f32ca952180453f287d04e`.
The first 34-row result is 13 candidate, eight conditional, three native-update,
nine excluded and one specific defer. The next 15-row result is nine candidate,
one conditional, four native-update and one positive exclusion. Its new ordered
team-driver source group is CVE-2026-64190 cde5c7f0 -> 99027 07a48cfc;
NETCONSOLE_DYNAMIC=n positively excludes the affected block for 2025-68319.
The completed 20-row control/BPF continuation adds nine candidate, seven
conditional and four native-update results. Conditional cases identify
pre-existing qdisc backlog, invalid filters/flow descriptors, page-pool state,
dynset ownership, surviving BPF tree nodes or a target API adaptation gap.
Native responses involve persistent MPLS/nf_hook_ops/ebtables state or consumed
module initialization. The source groups preserve all x_tables API callers,
paired netlink unicast/broadcast filtering and socket-storage clone ownership.
No source approval or actual transition implementation follows from these findings.
The final 31-row protocol continuation closes as 21 candidate, six conditional,
three native-update and one specific defer. TIPC, RDS and vsock ordered groups
remain explicit. Conditional cases include draining old skbs/per-CPU TCP state,
handling failed pre-activation RDS/RDMA objects, and target adaptations that
avoid importing an unsafe persistent TIPC layout. Registered SMC state and
persistent IEEE802154 state require native handling.

Architect check95ddfe68 corrected CVE-2026-72341 to relevant with conditional
mlx5 exposure and defer/unassessed. Exact x86 release/acquire definitions add
compiler barriers and marked accesses, so TSO does not prove non-applicability;
source alone does not prove harmful emitted reordering either. The concrete
gap is configured writer/reader compiler-object behavior followed by livepatch
closure/state suitability. This finding is accepted at design SHA
`45639ae6eed1907aa7b604e9b603e0757116e0059f6c0eb4a9a55ef79a5906b4`
and is now incorporated in the canonical row. Architect0 is parked.

The two remaining network defers are 72341 and 93105. For93105, the managed-frag
ESP correction was reverted inside the interval and no effective replacement
is established; do not claim native6.12.118 fixes it. The earlier98073 control
row now names its configured IEEE802154=m trigger while CFG80211 is unset.
Owner3's final family packagefc81d4e8 is accepted and parked; all other198
decision pairs were preserved. No compiler/object, application or runtime work
is released by the completed source audit.

Owner1 is assigned bounded master assembly8d582e7e. Its only new durable output
is `selection-reaudit-proposal.md`, with ignored supporting receipts. It must
prove the five-domain730-CVE union, compare against the exact approved36,
separate additional candidate/conditional/native/unresolved/excluded outcomes,
and reconcile unjoined security groups, named CVE-2024-21963 and prerequisites.
It may copy accepted source order and constraints but make no new semantic
selection or approval. Historical approval and domain packets remain unchanged.
Root owns the final user-facing proposal and exact-source approval request.
Root rejected the first assembly milestone because it reused the original
network decisions and reported 100 unresolved rows. The accepted final network
packet has two. Current-package correction9e2488be requires exact agreement
with each final canonical domain table before regenerating aggregate counts,
normalization and the appendix. This is an assembly input error; the accepted
source audits remain unchanged and will not be repeated. No preliminary
increment from that milestone is accepted.
Progress response reaudit-master-stale-network: corrected count milestone
accepted after root inspected the regenerated summary and draft5eb2ad39.
All five domains now assert their current canonical decisions; the joined730
axes are selection331/103/54/2/240 (include/conditional/native/defer/exclude)
and suitability251/181/12/45/241 (candidate/conditional/native/unsafe/unassessed).
Subtracting the exact36 baseline gives694 disjoint outcomes:201 preliminary
candidates,194 conditional possibilities,57 native responses, two unresolved
and240 positive exclusions. The named unjoined CVE-2024-21963 remains one
additional native response outside those730. These are source-level proposals,
not new implemented CVEs. The stale-input concern is resolved at the count
level; the master remains in final assembly. Clarificationb176eec6 requires
all four approved non-CVE prerequisites to be explicit and preserves the
accepted continuation source-group orders in the master table. No domain
audit, payload or runtime work is restarted.
Master assembly then found an independent source-reference conflict: network
rows99166/99212 describe RDS92143 ->929dc, but929dc is the separate CALIPSO
99191 fix. The actual99166 stable identity is074bb7cd. Root confirmed the
internal mismatch and assigned owner3 narrow correctionc898cc44 to verify
the actual RDS ordering and correct its authoritative packet/receipts. Owner1
continues independent assembly work and must incorporate the corrected source
fact and digest before final delivery. Counts and singleton identities remain
unchanged; no source-group approval follows from a proposed hash substitution.
Owner1 completed the independent final assembly checks and root verified the
interim master at SHA
`30b44a95cfae73d13a0bed2d46f512f9a78d82b451dfe6949b674b5d357dfc66`.
It now names all four approved non-CVE prerequisites and the accepted team,
mlx5 XDP, TIPC and vsock continuation groups. The RDS conflict remains explicit
rather than being silently resolved. Final delivery waits only for owner3's
verified correction, then owner1's digest update and invariance checks.
Root accepts NETWORK-RDS-IDENTITY-R1 at corrected network packet SHA
`8ce6678cca4a10b8af9e3de862c61843f5725da667261703257dccd4c6a3a57f`.
The actual RDS order is99212/92143c5d ->99166/074bb7cd. Exact local source
proves the first result blob equals the second parent blob21738a56; the
pre-existing failed-route/dangling-id condition is preserved. CALIPSO99191
remains independent at929dc8e2. Only the two RDS rows changed, all227 other
rows and every decision/count stayed unchanged. Root checked the corrected
hash, canonical row/count closure and source-relation receipt. Owner3 is
accepted/parked; clarification27eb0352 releases owner1's final digest and
invariance checks. The prior final network digestea6 remains historical.
Owner4's hardware packet is now accepted as preliminary source assessment and
parked. Owner2 completed the independent storage/filesystems packet e373f53d
and its narrow two-signal clarification; both are accepted and parked.

Storage's accepted preliminary packet SHA was
`003a2d9a2d19e0ff961452e953177c0b3f0af383f30b1d2de7b1da6a6664d384`.
Root accepts its count-closed preliminary source evidence and independently
matched all 189 unique CVE/source identities to the frozen ledger. Both cited
config paths have the exact same SHA8336 bytes. The 833 commits comprise
189 joined plus 644 unjoined; joined selection is 116 include, 38 conditional,
six native-update and 29 positive exclusions. Preliminary suitability is
112 candidate, 42 conditional, two native_update, four unsafe_or_unsupported
and 29 unassessed. The 14 existing storage-primary selections retain their
accepted artifact scope; no new payload or runtime evidence is claimed.

The 644 unjoined rows close as 12 security signals, eight required relation
objects and 624 retained commits without bounded security evidence. The packet
proposes seven new source-proven security groups: ksmbd private xattrs, raw
NTLMSSP session exhaustion, CIFS channel UAF, UFS directory OOB, empty-DACL
authorization, NTFS3 replay OOB and ksmbd ACL error-pointer handling. NVMe auth
timing and the 32-bit-only ksmbd offset wrap are positive target exclusions;
three other rows are ordinary correctness. Continuation01d9e5e3 resolved the
ksmbd signal from exact target code: an authenticated SMB security-info query
can turn an XFS ACL retrieval error such as -ENOMEM into an ERR_PTR dereference
and host kernel page fault. The corrective source remains one object and three
functions; the downstream invalid consumer is evidence, not an added payload.

The dm-writecache outside-scope result now rests on the full target boundary:
the caller supplies a malformed P-mode table and named devices through global
device-mapper control, gated in init_user_ns, and the failure occurs during
construction before activation. The same authority controls global table load,
suspend, clear and removal; no lower-authority, remote or stored-data trigger
was found. Privilege alone is not the rationale. Root read and accepted both
revised rows. Final storage packet SHA is
`fd5bfd299723fe037dd76a2ab1c623b28ccf6d50f6d157f284245fcbfab94bf3`.
All other ten signal results and all 189 joined decisions remain unchanged;
joined-decisions SHA remains
`50e25f6aafeca3a5421e3bf54afd314e290ddbc23dbecb4ba6b9383d5932e5eb`.
The 12 signals now close as seven candidate proposals, two positive exclusions
and three ordinary changes, with no unresolved signal. No source approval,
application change, build or runtime action followed; owner2 is parked.

Required storage correction groups remain explicit, including ublk cancellation,
vub300, netfs mempool, eventfs, CIFS stale-data and clone/copy, dm-integrity
keyed discard, and io_uring cancellation. Core and BPF overlaps retain storage
primary ownership. Input ledger SHA is
`758e623499dea8608bc8baac090d95318bda7308c29801770c45d4d0608d2c4d`;
the durable storage packet owns the exact ordered source identities and residuals.

Hardware's final bounded packet is accepted at SHA
`fe6000d45181e3d5afd9e84ca38d65d19493b963fadf8949d9404b3d19675b98`.
Root inspected its method, counts, source exclusions, dependency/ownership and
unjoined target evidence, and independently matched the 223 joined IDs/order
to the frozen primary ledger. The result is 19 candidate, 83 conditional,
14 native-update and 107 excluded rows. Of the exclusions, 101 are positive
architecture/config exclusions and six are exact later-introduced defective
implementations (58074/39921/31573/31746/72453/99190). Exact Samsung PWM config
proof moves 90208 from the preliminary relevant count to exclusion: the final
split is 116 target responses plus 107 exclusions, superseding 117 plus 106.
Historical107 unconfigured rows split47 responses/58 disabled/2 later-introduced;
historical105 defers split69 responses/32 disabled/4 later-introduced; all11
architecture rows remain positively excluded.

The 13 unjoined hardware signals close as one candidate, one conditional,
three native-update, seven config exclusions and one source-refuted vulnerability
signal. The other1,135 unjoined commits have no bounded message/join signal and
are not asserted non-security. Named CVE-2024-21963 (e8f1) requires coordinated
production and crash-kernel native updates; it is not an unassigned-CVE fix.
Hardware therefore proposes 102 potential/conditional joined livepatch CVEs
and15 additional CVE native-update responses including21963, plus four
source-proven groups without a current CNA join (two potential/conditional,
two native). None overlaps the approved36 or has been added to a payload.
All suitability remains preliminary; closure, transition, runtime and exact
source approval are open. I3C55a0b47a -> d77069a1 is retained as a required
correction chain. Expensive repeated promisor ancestry traversal was stopped;
bounded retained source/config and relation evidence was used without fetching
or mutating source. Owner4 is parked with correction ownership.
Owner1's narrow I3C cross-check found no source-established dependency between
core-owned 93202 and hardware HCI 43352/43353. The only exact in-range HCI order
is 55a0b47a -> d77069a1; 16061383 shares the original HCI introducer but is
independent. Shared enabled-stack/native-update context does not create a
livepatch prerequisite or duplicate ownership.

Owner4's virtualization packet closes 114 = 25 joined + 89 unjoined commits.
The joined result has 17 target-scope groups (four preliminary candidates,
ten conditional and three native-update responses) plus eight positive
non-x86 exclusions. The 99312 correction is relevant but requires proof that
previously reset vCPUs are recreated or safely reinitialized; function
redirection only prevents future stale MMU-role state. Root accepts this as
preliminary source evidence. Continuation b96b8a8e checked all 19 proposed
unjoined groups against exact target1dfea, finding the pre-correction semantics
present in each. Fourteen have source-demonstrated vulnerability conditions;
five remain signals requiring classification, rather than approved additions.
The 24 commits retain exact dependencies and the 89-row partition remains
24 proposed +7 context +10 s390 revert-chain +48 unpromoted/unassessed.
The TSA framework already in the target lacks the Zen5/TSA-FILL correction;
that applicable correction remains a native-update response because it changes
boot classification, mitigation and CPUID/microcode state. Root read and accepts
the bounded target closure at SHA
`c268264245b0e5c344ca0e829dc286e131c75867be80961477a3b9e423a27c51`.
Owner4 aligned the two earlier summary labels with the authoritative 14/5 split
without repeating source checks. Final packet SHA is
`e4170c999af8fa8cc43a4c41d361b563a71ce87b72200b56a4a42fd8a2844393`;
the virtualization package is accepted and parked. Capacity is released to
hardware package366e4205.
No vulnerability source group or payload is approved by this acceptance.

Network/BPF audit found an omitted in-range correction to already approved
CVE-2026-99283: selected stable
`4d39a039d0b7737f8475c2431f18572b3b186a3b` is followed by
`ea9137859d913a21aab5a3fe06414890159793a7` (upstream
`73df81b38cb7f70a347a97370386378a86e53019`, 6.12.117). Root read the exact
later diff/message: it prevents the new non-closing-RST UNACK assignment from
extending a sysctl-tuned ESTABLISHED timeout below UNACK. The later commit
explicitly fixes the selected upstream change. Current approval, descriptor
and payload contain only 4d39 and remain unchanged. Owner3 records the ordered
source union as a proposed corrective expansion, rather than excluding tuned
settings by default-profile assumptions. Architect0 confirmed this is a required
ordered regression correction within vulnerability-only scope, not an unrelated
ordinary bug. Exact target sysctls permit the affected tuning. Both commits
change the same function without layout, object or function additions; source
approval and later emitted/runtime proof remain separate. The brief records
the eventual second canonical payload, same fix/function/oracle identity and
source-order provenance. A future approved change invalidates cumulative
.2-.4 identities and requires new evidence; .1 remains source-independent.
Until exact additional-source approval, 99283 stays conditional and the
4d39-only payload must not be described as the complete correction. No payload
change or source expansion was authorized by accepting this research.

The preceding combined code candidate was
`d74e4bd56a13cb18df2c0e1a3d2e995f622e6287`, tree
`45e6e177bf828070eb221fe1b8054da63813be13`, on staging base
`30565844b628eda7af39e1f540dee9f05558146c`. Remote remains reviewed and
published `0091e151a68006100e5db3d129db838a03645b1b`. The local delta contains
exactly the accepted BPF helper and selftest corrections, 42 insertions and
19 deletions. Root verified clean main/index, accepted file hashes and the
12-commit series. The guarded transfer is complete; no mutation window is held.
Owner0's final source/input comparison and component check passed. Owner4's
single closed inventory also passed, with exactly the planned one-row change.
Both packages are accepted/parked. Reviewer0's independent four-lane HIGH-risk
review passed with no findings, including complete history and migration/update
stream conclusions. Owner0's focused AMD package is now terminal and parked.
The fresh d74 capture passed: capture SHA
`082cf53f5382d7ced098d5b4418f02b24c58e52a6db993f5e25d030d6711f861`,
verification SHA
`458721a469222d5be98f163969c0cb5c5da390f3f4d8ca3f8ac0be4dfab3d65e`.
All four retained producers were already valid and unchanged. Root explicitly
allowed exact ZFS `bm9p26q`/`qa4za7` and modules `rs3xij`/`sr4k2` realization
after the initial cached-modules-only stop; both outputs are valid and rooted.
No Linux, kpatch or livepatch producer was rebuilt. The subsequent row dry
graph failed only because the admission guard matched four generated runtime-
manifest derivations as producers. No VM row or guest ran. Watcher and commands
are terminal, with no retry or source/ref effect. Preserve the first-failure
receipt in `.focused-amd-bpf-runtime.d74.fXkb3D/`; latest D5 evidence SHA is
`1fa90dcf5bebfe69ce486619eda8b3b0bbfe54ed789c9e7b393fbd055028cc1d`.
The user-directed selection reassessment now precedes any runtime continuation
or publication; no campaign, integration or rollout is active.

All four configured modules passed producer and structured artifact inspection.
The real four-member capture at published0091 also passed signed-cache transfer,
public closure/byte checks and consumer verification across runners. The manual
campaign44889580909 is terminal: 12 dedicated rows passed, one AMD BPF atomic
row failed, and 71 were cancelled. Its ordinary row failed before a VM ran.
These receipts remain bound to0091 and do not qualify the new source.

Current selection phase checklist:

The .2/.3/.4 descriptors retain 34/1/1 CVEs, totaling the original 36.
The current approved addition is eleven direct-KVM CVEs, for 47 requested
CVEs in total. No additional source payload has yet been accepted. The missing
99283 follow-up corrects one of the original 36. Broader audit counts remain
reference-only in the retained master proposal and are not an execution queue.

- [x] Correct and independently review the permanent vulnerability-only guide.
- [x] Freeze the complete stable inventory, CVE join and dependency relations.
- [x] Reopen virtualization exclusions with source-grounded joined-row results.
- [x] Complete bounded domain source passes; preserve two explicit network defers
  and five unjoined virtualization signals without promoting them.
- [x] Reconcile exact proposed additions and native-update residuals in the
  accepted masterc518ba29; correct stale network inputs and the RDS reference.
- [x] Reconcile and record the user's exact KVM-only source approval; the broader
  proposal and VIRT-14-99283-r1 label remain withdrawn.
- [ ] Implement and review the existing99283 follow-up from its settled brief.
- [x] Settle and accept the KVM implementation/state/oracle brief.
- [x] Reconcile the user's constraint that container workloads remain running.
- [ ] Commit and independently review the one-file permanent livepatch rule.
- [ ] Author and verify only the released KVM source and implementation
  packages; preserve all conditional safety gaps and later runtime gates.

The three causal findings are separate and settled:

- The BPF oracle compared a socket-filter test-run frame against the wrong
  Ethernet-header representation before any selected BPF replacement loaded.
  The combined helper requires a 78-byte test frame, an exact zeroed 14-byte
  header and unchanged 64-byte payload; real socket traffic remains 64 bytes.
- Affected ordinary selection admitted downstream selftests absent from the
  6.12.113 source. The owning test now forces its existing moving unstable
  kernel. Final inventory proves exactly324 =310 eligible +14 excluded,
  97 affected definitions and110 normal ones; the other323 rows are unchanged.
- Original normal CI44889191328 failed when runner3's Nix daemon hit its disk
  quota while finalizing builder logs. Fresh exact compiler/helper builds passed;
  no compiler, TestRunner or livepatch change is indicated. Adequate runner store
  headroom remains a prerequisite for broad CI. Owner1's accepted read-only
  snapshot found 122–214 GiB free on idle default runners. This is materially
  more than before the failure, but not a proven completion budget. The roster
  discrepancy was another preset projection; saved settings never changed.
  The AMD-only runner4 access gap is also closed: the configured literal address
  has an existing trusted key, and strict verification succeeded without trust
  changes. Runner4 is idle with98.29 GiB free. Recheck headroom and idle markers
  immediately before publication; no cleanup, quota, service, host-key or
  infrastructure configuration change is indicated by these snapshots.

RSpec and documentation passed at0091. Ordinary CI, complete AMD/Intel runtime
qualification and later release-duration/older-boot gates remain open. Accepted
architect briefs and detailed evidence are linked below. Root owns sequencing;
publication, integration and rollout are distinct later gates.

The user authorized the necessary continuation in response to the exact
cancellation/replacement question: "by now it's probably finished, so run
whatever you feel is necessary" (2026-11-21). Root rechecked the existing run:
capture was still active and no qualification workload rows had started.
GitHub accepted one cancellation request for44873114136. Its original runtime
observer delivered terminal cancelled; all jobs are terminal and discovery,
capture and result-workspace cleanup passed. No workload rows executed. The
always-run count-closure job failed on the absent results directory after
downloading zero result artifacts, as expected for this cancelled campaign;
the retained log is `.ci-5c2bf6be/cancelled-count-closure.log`.
After that terminal accounting and another exact remote5c check, one manual
dispatch returned44877606633. API identity confirms the exact workflow,
workflow_dispatch event, branch, SHA and attempt1. No overlap or rerun occurred.

- [x] All four configured modules passed producer and complete structured
  artifact inspection; their exact outputs and result roots are retained.
- [x] Four-member reconciliation passed: native -> .1 -> .2 -> .3 -> .4,
  common target/framework/state, 71 disjoint redirects, 38 fixes, 42 payloads
  and 38 oracles; plan remains 76 coverage + 8 generic = 84 rows.
- [x] All 12 feature commits replayed without conflict onto current staging.
  Root independently verified every range-diff pair equals, clean main, and an
  old/new raw tree delta identical to upstream's single lockfile update.
- [x] Root compared all four derivation JSONs and complete direct-input ledgers
  with H886: byte-identical, as is producer table SHA `601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`.
  Owner0 also proved recursive requisite-graph equality. Zero rebuilds are
  needed; accepted physical artifact checks remain bound to their original
  realized outputs and operation heads.
- [x] Reconcile target-page artifact status for accepted .4 and current .1;
  committed in the final docs owner, after the producer correction.
- [x] Complete affected General documentation/history review at72aa80b9.
- [x] Remove the stale source-review phrase in preparedabc86902 and close the
  Important finding through direct step9 verification.
- [x] Transfer the verified correction to main and refresh final source binding;
  all four producer derivations/direct inputs remain unchanged.
- [x] Final current-lock qualification component check passed at abc86902;
  all 33 manager tests passed. Prior inventory/reference/graph checks are retained.
- [x] Publish reviewed development-short head abc86902 with exact remote proof.
- [x] Correct the observed push-range input/receipt failure; focused checks and
  all four affected review lanes passed at5c2bf6be.
- [x] Publish reviewed5c2bf6be; post-push SSH proof matches local HEAD.
- [x] Actual GitHub range/discovery passes with exact non-null range receipt.
- [x] Replace the push campaign with one explicit6.12.113 manual campaign after
  user direction and terminal cancellation/cleanup.
- [x] Verify the uploaded manual plan: exact5c, four members,84 dedicated rows
  and one affected ordinary6.12.113.4 set.
- [x] Workflow capture job passed and uploaded its artifact; independent
  acceptance and cross-runner consumer admission are not yet established.
- [x] Repair and cheaply verify the observed cross-runner store handoff before
  another reviewed full short campaign, including ordinary6.12.113 workloads.
- [x] E3 three-file repair committed; distinct-store integrity/refusal proof,
  hooks, final focused33-test check and unchanged four-producer tuples passed.
- [x] Complete affected independent review of E3; all four lanes passed.
- [x] Publish reviewed0091e151 with exact leased push and remote proof.
- [x] Manual capture job passed real signed-cache publication/public proof.
- [x] Reconcile exact capture receipts and prove ordinary consumer admission
  plus one dedicated AMD row; no full-campaign claim.
- [x] Diagnose both ordinary preparation failures: normal runner quota and
  affected-target selftest kernel mismatch are distinct, evidenced causes.
- [ ] Correct affected eligibility and establish runner headroom before the
  next publication/broad CI run; then obtain successful ordinary acceptance.
- [x] Diagnose the dedicated AMD BPF atomic-fetch oracle failure136818267701:
  test-run framing was wrong before the selected payload loaded.
- [x] Combine the two bounded source fixes at clean d74e4bd5, preserving the
  twelve logical commits and unchanged payload/producer inputs.
- [x] Complete final component and closed-inventory checks at exact d74.
- [x] Complete affected independent source/history review before runtime
  discrimination; reviewer0 passed all four lanes with no findings.
- [ ] Capture exact d74 and pass both focused AMD BPF semantic classes before
  publication and a full campaign.
- [x] Run the new capture with real public-cache proof before consumer admission.
- [ ] Complete its ordinary workload and full84-row dedicated campaign.
- [ ] After short acceptance, complete the tracked release-selector phase,
  affected review and new exact-head capture/release-duration qualification.

Current lock SHA is
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`.
Its stable/unstable root updates do not change any producer derivation, direct
input or recursive graph. They still require current-lock ordinary CI and a
new source-bound capture; historic .1 runtime qualification does not transfer.
The prior development head is published. Its workflow capture succeeded, but
the livepatch VM campaign, integration and rollout remain incomplete. Both
ordinary preparation causes are diagnosed; their source and runner-headroom
remedies precede another acceptance run. Consumer admission is proven for the
0091 capture, while the new source still requires its own capture and results.

The retained rebase receipt is `.d5-staging-rebase.886666660.zn86f1/`;
range-diff SHA `5ce80ee30236980969e717b020f61a9d46a1d74cdc895f447d08386cb04d96b5`.
The current-lock comparison is `.d5-staging-input-comparison.f37451a.8B1tSu/`.
Plan semantics, matrix and normalized catalog are equal to H886. D5 evidence
SHA is `c4dc61f65a5f3ec1da0222e41e26ae44eedc800cbfedd3dda4f713f711670947`.
Backup `backup/2026-11-21-livepatch-backport-process-pre-staging-886666660`
retains H886; published remote f44 remains unchanged. Prior source review is
reconciled across the proven equivalent replay, without claiming a new review
or relabeling old capture/runtime evidence. Architect brief324b29fd remains the
accepted baseline/qualification sequence.

Documentation package `5bc3216a-b973-407d-94bb-82cf85454813` is complete and
its exclusive window is RELEASED. Root verified the exact one-page delta,
required prose, protected facts, unchanged parent/first11 commits, and final
page SHA4086882b. Strict MkDocs, normal declared hooks and whitespace passed.
Root compared four final-H derivation JSONs/direct-input ledgers with f374;
all remain byte-identical. Final plan binds72aa80b9, SHAe6601fde. D5 evidence
is now37e39cc0edababe33e38b8dced6912cb7fbf43eba94a4bc15cfb0483d8732ff2.

Reviewer0 completed General review142959a9 at72aa: no Blocking, one
Important, no Advisory. The target page incorrectly retains 'final source
review' as a pending gate. Root accepts removing only that stale phrase;
ordinary CI and full AMD/Intel qualification remain pending. All other artifact
facts, documentation placement/limits and complete12-commit history/rebase/
migration/update-stream conclusions pass. The narrow correction is verified
by root under mandatory-review step9, without another reviewer turn.

Docs remedy7c68422c and transfer continuationd06f2576 are COMPLETE and
ACCEPTED. Main is now cleanabc86902/treea64e7091, with exact parent7d287 and
first11 commits unchanged. Guarded old-H transfer preserved the72aa backup and
clean retained topic. Root independently checked final main/pageSHAf5660237,
all four derivation JSONs/direct-input ledgers byte-equal72aa, unchanged producer
TSV601f1d96 and plan differing only sourceRevision. The Important review finding
is CLOSED in main under step9; no further reviewer turn is needed.

Final binding receipt:
`.d5-doc-review-fix.72aa80b.C8XmuE/final-topology/`, plan SHA
`0bc7fbe9627365662eb751483a730f6baf4b8ffa18fc3db9add7ae040b28f825`.
Lockc014c39d, native1dfea and normalized plan/catalog/matrix remain unchanged.
D5 evidence SHA
`55fa51bdece1466d407863d9875ce9043345741ca004c743947c7d9639800479`.
Owner0's watcher preflight initially checked tracking dirt instead of the app,
then a jq precedence error stopped a receipt expression. It reused completed
outputs and read only the missing derivations; no input mismatch or evaluation
rerun occurred. All processes are terminal, no mutation window remains.

E2 current-lock checks are COMPLETE and ACCEPTED. At H72aa, metadata passed
in 428 seconds with exactly 324 = 311 eligible + 13 excluded and the unchanged
literal partition; normal and regression unfiltered lists agree. The normal
reference selects 6.12.118 with no livepatch members, so the 6.12.113 ordinary
row remains uncovered. Selector/regression derivations match retained successes.
The representative 4,549-path graph contains all four exact producers and was
not realized. Those results remain bound to H72aa with explicit input-based
reuse for the final two-line documentation correction.

The initial qualification execution stopped before tests on an unavailable
check derivation; its cause remains unproven. Continuation 926431ab rooted the
final derivation, whole-source input and copied locked Nixpkgs source, then
admitted the 1,815-path component/synthetic graph with no real kernel, kpatch
or producer. The single executed final check at abc86902 passed in 149 seconds,
including all 33 manager tests. Root verified exit 0, the expected result root,
log hashes and the terminal test summary. All commands/watchers are terminal;
owner1 is parked and retains E2 fix ownership. Evidence SHA:
`6f97097239e4a688f0daa970953f7477b2b007e9ed35b88740ab14fdcc87a2ff`.
The initially reported d0b75 digest was a transcription error, corrected by
owner1 and independently resolved from the file. Receipts are in
`.e2-final-qualification.abc86902/`; no capture or runtime test ran locally.

Publication package 35d65bec is COMPLETE and ACCEPTED. Fresh SSH preflight
confirmed staging305 and featuref44; one explicit f44-leased push moved only
this feature ref to abc86902. Post-push SSH read/fetch proves exact equality;
staging is unchanged. Source/index remained clean and no publication process
survives. D5 evidence SHA:
`295ab1ad43a88dd46872e0dc2507f29bc296d495e4ab8b1b4c0dc16fd2b92057`.
The abc head has now been externally consumed by development CI; preserve its
backup and receipts when folding later workflow corrections. It is not merged
or rollout-approved.

Automatic attempt-1 runs at abc:
- Documentation 44868528935 / workflow418457005: PASSED, exact abc attempt1;
  runtime observer8e234cd0 delivered authoritative success.
- RSpec 44868528995 / workflow256961877: PASSED, exact abc attempt1;
  runtime observer0748b345 delivered authoritative success.
- Ordinary CI 44868528999 / workflow162100852: CANCELLED, exact abc attempt1;
  runtime observera194d76b delivered the terminal conclusion. This is neither
  a successful CI result nor evidence of a product test failure. Owner0
  publication handoff will reconcile cancellation with the replacement runs.
- Livepatch qualification 44868529062 / workflow418457006: failed before
  discovery/capture at push-range resolution (exit128).

The failed log proves EVENT_BEFORE=f44 and EVENT_HEAD=abc, but the runner's
fresh reachable-history checkout lacks rebased-away f44. `git cat-file`
therefore refuses before changed paths are produced. Root retained the log at
`.ci-abc86902/qualification-attempt1-failed.log`, SHA
`eab73a6bd4562233bb24def5de27e34604befeedccae43702d66ab226466c7c9`.
There was no capture or qualification workload to accept or repeat. No manual
dispatch or rerun was launched.

E2 package a03289cd is assigned to owner1, with sole short source/index/history
ownership after fresh live-roster confirmation. The bounded direct-lead brief
uses the small-edit exception: in the existing workflow, retrieve an absent
nonzero push-before commit from origin by its exact SHA, then retain exact
commit validation and old..new diff. If retrieval fails, fail closed. Preserve
all-zero new-branch and manual behavior; no fallback base, empty successful
selection, new helper/schema/pipeline or product scope. Own only livepatch.yml
and the smallest relevant existing test owner. Verify retrievable rebased input
and unobtainable input cheaply against the actual shell; use existing quick
checks, normal hooks, an exact abc backup and logical E2 fold. No push or long
campaign until affected independent review. Artifacts remain unchanged; do not
repeat producer/object/inventory checks. This repairs a concrete CI input
failure, not a new qualification design.

Owner1's extracted real workflow shell proved exact old-object fetching works
in a disposable force-push fixture and produces the intended changed paths.
The same fixture exposed a separate pre-existing receipt defect: jq shorthand
read null input fields instead of the five --arg variables, producing all-null
range.json. Root inspected that file and the two-path candidate. Extension
e52ba985 accepts only explicit $variable bindings in that same object, keeping
the schema and range semantics unchanged. The focused cases must assert exact
receipt values/digest as well as paths. No unrelated jq audit or broader scope
is released. Owner1 resumes the existing window; no commit or CI retry has yet
occurred for these fixes.

E2 a03289cd reached committed local candidate0b8da602/tree602e6e21, with
only the two owned files changed from publishedabc and the correction folded
into E2 owner87a3926. Exact abc backup is retained; later commits remain
patch-equivalent. All real-Git range/receipt cases, syntax/lint/actionlint and
normal hooks passed. The final rooted component check then failed after its
33 manager tests passed: a new static assertion's dynamic grep pattern expanded
incorrectly and reported an invalid back reference. Nix exited1 in148s; outer
login-shell127 from bash_logout is separate. No result, retry or GitHub action
was claimed. Evidence SHA295e51d9 retains the failure and terminal accounting.

Root verified the two-file diff and released continuation845e0b84 for only the
new test assertion's quoting. Use literal field-to-variable matching, retain
refusal for missing/wrong mappings, and run the existing script directly before
one final affected qualification root. Reuse unchanged real-Git/manager and
inventory evidence; no product workflow change, new harness or extra scope.
Owner1 retains the window through normal fold/hooks and clean final checks.
Publishedabc remains the active CI source; local0b8 is not yet review-accepted.

E2 a03289cd implementation/check package is COMPLETE and accepted for review
at clean local5c2bf6be/treecb1f9b37. Only the two assigned files differ from
publishedabc. Root verified the full range-diff: first7 exact, E2 owner57b7ea4d
changed, later4 patch-equivalent, final artifact-status docs still after producer
admission. The literal-mapping positive and both refusal cases passed directly;
final qualification ladpyigw -> kna75qmi exited0 with33 manager tests. Evidence
SHAa9a1645b. Normal hooks passed and every process is terminal; mutation window
is released and source is frozen for affected review.

A drv-root command inadvertently started that final check before graph review.
Root records this ordering error; the retained post-run graph confirms only the
expected source/verifier/plan/check changes and no real kernel/producer/VM. The
successful exact check is usable; repeating it would not repair the historical
ordering. No alternative derivation was accepted. Prior product/fixture failures
remain preserved. Reviewer0 is assigned package2b6566e1 for the committed bounded delta and
complete updated history under all four affected lanes before another push.
Saved Daybreak/xhigh/read_only settings were freshly verified; source stays
frozen and no new build or CI dispatch is released by review.

Reviewer0 completed affected review2b6566e1 at5c2bf6be: PASS, zero findings
across all four lanes, with explicit complete12-series/no-migration/no-repeated-
stream conclusion. Priorabc external CI consumption and preserved backups are
correctly recorded. Root accepts the review, final checks and actual bounded
post-run graph while retaining the sequencing deviation. Details are in review.md.

Publication9f0bb175 is assigned to owner0, prior execution parked and sole
capacity required. Fresh SSH staging305/featureabc checks precede one exact
abc-leased push of5c2bf6be; unexpected remote advance stops. No source/history,
default branch or other ref change is released. Report new automatic run IDs;
cancel only active superseded-head runs on this branch after successful push.
The existing one-capture/short-campaign workflows remain the only execution
route; no local capture or duplicate dispatch. Root owns runtime observation.

Publication9f0bb175 is COMPLETE and ACCEPTED. One exact abc-leased feature push
moved only the feature ref to5c2bf6be; fresh SSH read/fetch confirmed equality
and unchanged staging305. The superseded abc ordinary CI is terminal cancelled,
accounted through its original runtime observer. Owner0 has no owned process.
Receipt: `.d5-development-short-republish.5c2bf6be.aSxw3Z/`; D5 evidence SHA
`14584f07b5f2c891cebf62a24cb02ac260a9b5e0ca3bd4477aca46afb77ebe31`.

All four new push attempts bind exact5c2bf6be/attempt1 and have durable
runtime-ci observation. No native/model watcher duplicates them:
- CI44873114083: in progress, monitor8a7b07d7-c286-4bbc-a98c-c469fe6a185f.
- Push qualification44873114136: CANCELLED by the authorized replacement,
  monitor068b1a76-01ec-40ac-a578-3c53b65926bf delivered terminal accounting.
- Documentation44873114122: PASS, monitorb3c1c5d9-04ae-477c-aa5a-454ab3c7b93d.
- RSpec44873114100: PASS, monitor009d1edf-91c9-46dd-ab84-d82230d14752.
Both successes were delivered as authoritative runtime terminal outcomes.

Root inspected the uploaded plan in `.ci-5c2bf6be/push-plan/`. The completed
download left no matching process; it was not repeated after context recovery.
The receipt binds push baseabc/head5c/source5c and the exact two changed paths,
digest5b02d5c3. Range JSON SHA is
`dc9da3f1b4272309032e4a1190f2a4fa33577068094b497ba4cb4998e381e3c7`;
canonical plan SHA is
`6a7afaba9e141118052a20bead3de35373939c780955d9541201fb0bad88591f`.
The full matrix contains84 rows; affected plan has selectedSets0 and an empty
matrix. This is the documented workflow-only push behavior, not a selector
failure. Normal CI's6.12.118/no-members configuration cannot supply the missing
6.12.113 ordinary coverage. Root requested the explicit current-run cancellation
exception before a same-head manual kernel_versions=6.12.113 replacement, to
avoid overlapping or repeated84-row campaigns. The user's subsequent explicit
continuation is recorded above. Exact run/jobs snapshots before the accepted
cancel request are `.ci-5c2bf6be/push-before-cancel-{run,jobs}.json`.
Fresh remote branch read still resolves5c2bf6be; app worktree/index are clean.
The cancellation command exited0 and its tool handle6907 was joined; preflight
handle14378 was also joined. Integration and rollout remain outside authority.

One manual exact-kernel dispatch then exited0, handle81680 joined, returning
https://github.com/vpsfreecz/vpsadminos/actions/runs/44877606633 . Its API source
is exact5c2bf6be/workflow418457006/attempt1/eventworkflow_dispatch. The durable
monitor365d348a-8bc0-41ba-935f-f62a7a825a42 acknowledged executionOwner=runtime-ci
and phaseobserving. No native watcher or duplicate campaign is running. Raw
dispatch/API receipts are `.ci-5c2bf6be/manual-dispatch.log` and `manual-run.json`;
the final old-run jobs receipt is `push-cancelled-jobs.json`. No application
source, history or producer identity changed. New capture and workload acceptance
remain pending; neither the cancelled capture nor its absent results are reused.

Manual discovery has completed and root verified the uploaded artifact at
`.ci-5c2bf6be/manual-plan/`. Range binds workflow_dispatch with base/head/source
all5c2bf6be. Canonical and affected plans are byte-identical, SHA
`6a7afaba9e141118052a20bead3de35373939c780955d9541201fb0bad88591f`:
one6.12.113 set, four members,38 active oracles,76 coverage and8 generic rows.
The84-row matrix SHA is67533feb; affected ordinary matrix has exactly one row,
set/tip6.12.113.4 and memberCount4, SHA
`8228535e89f847c76a6bc6d679940baeee44af09ba97860f2d95de51a342d345`.
Manual range SHA is3482e06c4a31e8a10ca9c9aedb7dcde145dc75122884a591d09611bb1b5cebf1.
Download handle84911 was joined with exit0. This proves selection, not capture
or workload success. Runtime observation continues for the exact manual run and
the unchanged ordinary CI run; no local command remains active.

The earlier broad shell/hook discovery attempts stopped without source effects;
use existing declared direct tools and supported diff-scoped hooks. All rebase
and evaluation operations are terminal. No other package holds main mutation
ownership. Integration into staging and rollout remain separately unauthorized.

### Manual campaign failure and bounded E3 handoff investigation

Runtime observer365d348a reported run44877606633/attempt1 terminal failure.
Discovery136765662061 and capture136765753642 succeeded; the capture artifact
14698353742 is25,489,318 bytes. This is an actual completed capture job, not yet
independent acceptance of its downloaded contents. The ordinary consumer on
gh-runner3 failed before metadata/test execution: exact .4 store output8b414...
was required but had no available substituter. The first aged-AMD consumer on
gh-runner4 likewise failed before its profile on exact .1 outputz8zb.... Capture
had run on gh-runner2. Missing result upload and aggregate failure followed;
the other83 matrix rows were cancelled. All88 jobs are terminal.

Failed-job log `.ci-5c2bf6be/manual-attempt1-failed.log` SHA
`97ab941e3b076bb73555fea9d1deb11de332346cd150d1a1aed9397eba8d7cd4`;
API inventory is in `manual-artifacts.json` and `manual-terminal-jobs.json`
beside it. Root joined job/log/API handles65142,21897 and59624. No local build,
VM, retry, dispatch or application mutation followed this failure.

E3 design package2e970013 was delivered to architect0, turn01a1fd29-14b7-7d62-b6af-2eb4a3e2b42a;
assignment handle43703 exited0 and was joined. Fresh live roster revision50
confirmed saved Daybreak/xhigh/design/workspace_write; other owners are parked.
The bounded package owns causal source/log/artifact inspection and design.md,
not application edits or a campaign. Determine the precise missing-store
operation and existing transport gap, then specify the smallest conventional
repair preserving exact captured bytes, one plan/capture, fail-closed verification
and cleanup. Require a cheap real cross-store positive/missing/corrupt proof
before any long campaign; no producer rebuild per consumer, new engine/schema
or runner/cache mutation. Retained E2 owner1 supplies routine context and owns
implementation only after lead acceptance. First milestone is causal path plus
the smallest faithful check; reassess after20 working minutes without it.

Progress response capture-store-path-portability: keep the campaign stopped.
The observed cross-runner failures require an exact captured-closure transfer
proof in an isolated consumer, plus missing/corrupt refusal, before affected
review and one combined rerun. This is already the bounded E3 package, so no
parallel investigation or extra framework is added. At08:14 UTC the assignment
is only a few minutes old; the brief is still being prepared and no source
mutation is released. Root reconfirmed clean published5c2bf6be and retained
saved roster settings. Corrected the observer's count:83 dedicated rows were
cancelled, one dedicated row failed admission, and ordinary CI also failed
admission; zero VM workload successes are claimed. The concern remains open
until the transport contract and cheap proof are delivered.

E3 routine clarifications from owners1 and0 now confirm the missing contract.
Capture builds the selected producers and uploads metadata/evidence plus their
store identities; it does not transport installed modules or producer closures.
verify.sh requires the exact producer via fallback-false realization before
checking its bytes, deriver and requisites. Jobs have no shared-store or runner
affinity guarantee, and no workflow step publishes/imports the captured Nix
objects. The observed refusal is therefore correct; verification must not be
relaxed. Existing fake-nix-store and same-store checks did not test portability.

Normal CI publishes and roots its latest-stable generation independently. It
has no ordering or closure guarantee for this selected older livepatch target.
Owner0's retained cache evidence also shows that copying an unrooted path alone
does not ensure retention; the specific deletion timing is not proven. The
existing push-ci-generation takes one path and changes the current profile
target. The initial clarification did not account for retained generations:
root subsequently read the exact cache configf924aabd and confirmed that its
nix-env --set generations remain GC roots, with feature generations expiring
after90 days. Thus a distinct branch-scoped -livepatch profile can retain all
selected producers through successive generations without replacing normal CI.
No copy, cache mutation, build or source edit was made during these readings.

E3 design123187e14fe07459e8b1697760b066d66494425ff17a16928cdeeb069e2bd97a
is ACCEPTED after root read the complete brief and independently checked the
existing CI copy/profile command and cache retention source. Owner1 received
implementation package5a3a4d48, turn01a1fd38-37fe-7e93-9e53-dc81d8bb0c69;
handle57565 joined exit0. Scope is only livepatch.yml, verify-capture.sh and
process.md. After local capture verification, count-close exact producer and
requisite unions, copy closures using the existing signed cache convention,
retain every producer in the separate profile, and prove public recursive
closure/signatures plus producer NAR metadata/content before capture success.
Consumers and capture schema remain unchanged and fail closed.

Progress response capture-store-path-portability: design uncertainty is
resolved; the campaign stays stopped while owner1 implements the minimal
existing-cache repair. Quick proof uses a small signed disposable closure in
distinct stores, plus missing/corrupt negatives and two-producer generation
retention. This tests the actual Nix boundary without duplicating the measured
2.15GB real union locally. It does not accept real producer portability: the
first later capture must independently prove all four public closures before
releasing its consumers. Root writing pass, normal hooks/logical history and
affected independent review precede any campaign. No new cache API, service,
GitHub closure bundle, producer rebuild or per-consumer alternative is allowed.
Architect acceptance message9e077a43 was delivered; handle81241 joined exit0.

Owner1's E3 mechanism milestone passed using only tiny disposable Nix objects
in `.e3-transport.zdhnaE`: signed source-store to cache to distinct consumer,
exact metadata/signature/NAR equality, two retained profile generations, and
missing/corrupt object refusal. Summary SHA
`4ae92a4a6be68b92b67c16c8e4128f28eb1930f523da29d7ca971d648c6e07fc`.
The existing verifier's missing-producer case refuses without a receipt.
Bash/YAML/actionlint/ShellCheck/whitespace checks passed, and the candidate's
plan and four producer identity projections are unchanged from published5c.
This proves the small transport mechanism, not real public-cache acceptance.

Root applied the vpsFree writing skill and Humanizer directly to the settled
process paragraph, preserving exact producer/requisite counts, signed cache,
profile generation retention, NAR proof, consumer verification and no equivalent
rebuild. Clarification96bfd50a supplied the final prose and continued the
already-authorized rooted/admitted focused check; delivery handle41807 joined
exit0. Owner1 applied the text. No application edits were made by root.

Progress response capture-store-path-portability: the cheap positive and
missing/corrupt negatives passed, so the remaining local gates are the focused
component check, normal hooks/logical E2 fold and affected independent review.
Keep the campaign stopped until those gates pass. The first new capture must
still prove all four exact public closures before its consumers start.

Current-package clarificationda46d829 releases owner1's exclusive short
three-path/index/history window once the focused check passes and all owned
processes are terminal. Preserve exact published5c in a dated backup and fold
the repair into E2 through the required isolated reconstruction and hooks.
Other logical patches and final artifact-doc ordering remain unchanged. Only
necessary final-source-bound checks follow; no staging rebase, push or campaign
is included. Assignment handle30477 joined exit0. Ordinary CI remains under
runtime operation8a7b07d7; bounded status at08:51UTC is still in_progress.

Owner1's next checkpoint confirms the focused candidate check is terminal:
rooted drvm1yb7n36, admitted1,815-path graphe815b43a, exit0 in148.968s,
all33 tests passed. Its watcher/command are terminal and no process remains.
The root-written prose is exact. Frozen candidate tree is
`0079fc16f3f39475b19b6f22a52d5b1f8c7df449`, only the three assigned paths.
Backup `2026-11-21-livepatch-backport-process-pre-e3-store-transport` preserves
published5c exactly. The released history window is now active for normal
clean-B4 hooks and isolated E2 fold; final head/range and necessary final-source
binding evidence follow. No blocker or extra campaign was reported.
Checkpoint clarificationb46234b3 was delivered, handle96623 joined exit0.

Owner1 released the mutation window at clean local0091e151/tree0079fc16.
Root independently confirmed the exact candidate-tree equality, three-file
142+/1- published-to-local diff, exact5c backup, full-range whitespace and
12-commit range-diff: first7 exact, only E2 changed to c85fc02b, later4 equal.
The final artifact-status docs still follow producer admission. Process-page
SHA is `546d7d426c0b2e263005f4f643a86ad6124ff674f6d92a08cd9e72658fa361f6`.
Normal clean-B4 hooks passed; the ambient unsigned pre-rebase refusal occurred
before mutation and the declared-environment retry succeeded. No bypass or
push. Final source-bound read-only evidence remains with owner1; independent
review is not started before that packet is complete.

E3 final packet is COMPLETE and accepted. Root rechecked clean0091e151/tree0079,
all three file hashes and evidence SHA
`c9a62f1a7bd52c39c56806227c02992af877e4c1e02a0b742bc5e866d3bab22d`.
Final rooted qualification drv q9l2yhp42mfrb9phqpsjh68y2lk6arcs passed once,
exit0/150.543s/all33 tests, after its exact1,815-path graph was admitted.
Root read the terminal status/test summary and empty producer/normalized-plan
diffs. The graph changes only actual-plan/top-check identities from candidate.
Final plan a7759db1 binds0091e151; matrix and all4 exact producer tuples remain
unchanged. Both watchers and all owned processes are terminal. No physical
producer/capture/cache/VM action occurred.

Fresh live roster revision50 confirms reviewer0 as independent review-purpose
Daybreak/xhigh/read_only/ready, with no unrelated package. Root invokes the
mandatory-change-review skill for HIGH-risk General, Architecture/repetition,
Scope/proportionality and Risk/compatibility affected lanes. Review6ea47bd9
was delivered as turn01a1fd61-82e6-7181-812c-45999106fd30; handle40232 joined0.
Packet includes complete12-commit base305-to-final history, published5c
external CI/capture provenance, no migrations/update stream, cache owner/source,
main-written docs and real-cache limits. Owner1 acceptance/park4eb2fea8 was
delivered; handle28879 joined0. Review is pending; no publication/campaign
release follows from the local pass alone.

Reviewer0's E3 report is PASS without Blocking, Important or Advisory findings
in all four assigned lanes. It independently confirms count/closure equality,
copy/retention/public proof ordering, exact consumer verification, cache/profile
compatibility, proportionality, all seven documentation questions and clean
complete12-commit history with no migrations or repeated update stream.
The distinct-store fixture remains mechanism evidence only; actual SSH/public
cache and all4 real closures are the next required operational proof.

Progress response capture-store-path-portability: committed source/history
review passed, so no further local rerun is justified. Release the reviewed
repair for one real combined campaign, retaining the first failure and exact
source/capture boundaries. Owner0 publication0d8c08a9 owns only fresh SSH refs,
exact5c leased feature push, post-push equality and superseded-run handling.
Assignment turn01a1fd67-8d7a-7f53-8f1c-655266f64b87 is active; handle24895
joined0. The source remains frozen0091. No integration/deployment is released.

For this workflow-only repair the automatic push selects no affected ordinary
kernel. Root will use the same user-authorized replacement sequence to avoid a
duplicate dedicated campaign: identify the new-head automatic qualification,
cancel it early, account for terminal cleanup, then dispatch once with exact
kernel6.12.113. The user's continuation wording remains "by now it's probably
finished, so run whatever you feel is necessary" in response to the earlier
combined-campaign replacement question. That ongoing authorization is reused;
normal CI remains independent. The new campaign itself proves the four public
closures and admits ordinary/dedicated consumers; review does not claim those
results. No manual dispatch has occurred at0091 yet.

Publication0d8c08a9 is COMPLETE and accepted. Fresh pre/post SSH refs bind
remote5c ->0091 and unchanged staging305. Only the feature ref moved under
the explicit5c lease; source/index are clean. Receipt
`.d5-e3-publication.0091e151.alB8eH/`, D5 evidence SHA
`7404143c42c48600c0a09e31faf6ef810e8f8b12e8b66add9357db289b41f936`.
The first local backup-namespace assertion stopped before remote effects, then
the corrected exact backup check passed. Old ordinary5c run44873114083 was the
only superseded active run cancelled; runtime8a7b07d7 delivered cancelled.
No current-head or other-branch run was cancelled by owner0.

Root registered all four exact0091 push attempts with durable runtime-ci
ownership (no native watchers): normal44889191328 ->a9ab4fd5-5942-4f30-8125-3466320d3833;
qualification44889191388 ->d1d95051-5ab3-4ea8-8b89-1f7f85d9e271;
docs44889191317 ->873052da-5530-424d-bca6-b91b6c27b318;
RSpec44889191354 ->fa6d11cd-74be-440f-bb8b-87fe1f1bc921.
Pre-cancel API proof confirms the automatic qualification exact head, workflow,
event and attempt; discovery136801060434 passed and capture136801143078 was
active, with no consumers. One gh cancellation request was accepted under the
recorded replacement authorization; handle14412 joined0. Preflight handle91868
joined0. Raw evidence is `.ci-0091e151/`; no manual dispatch until terminal
cancellation and cleanup accounting. No duplicate observation or campaign.

Runtime d1d95051 delivered terminal cancelled for automatic44889191388.
Post-cancel jobs prove all5 jobs terminal: discovery succeeded, capture and
unstarted ordinary/dedicated placeholders cancelled, count closure failed
because0 result artifacts were downloaded and the results directory did not
exist. Discovery/capture/results cleanup all succeeded. Root inspected this
expected cancellation failure in `.ci-0091e151/cancelled-count-closure.log`,
SHA `d34f10c6a80ae227f0aa1aade13a5d518c448113e810064e0bc53cab1728fc6a`.
This is not a qualification pass or a new product-test failure. Cleanup/ref
preflight handle68950 and log handle31004 joined0.

After fresh SSH proof that remote still equals0091, root dispatched once:
`gh workflow run 418457006 --repo vpsfreecz/vpsadminos --ref 2026-11-18-livepatch-backport-process --raw-field kernel_versions=6.12.113`.
The CLI returned run44889580909 (handle36274 joined0); API verifies exact
workflow/head/branch/workflow_dispatch/attempt1, created2026-11-21T09:26:16Z.
Raw command/identity evidence is `.ci-0091e151/manual-dispatch.log` and
`manual-run.json`. Runtime registration18d77a45-918f-4dad-8e45-0ba47b66c183
acknowledged durable `executionOwner: runtime-ci`; no native watcher or
duplicate dispatch exists. This is the one combined new capture/ordinary/
dedicated campaign; actual selection and public proof remain evidence gates.
Runtime fa6d11cd separately delivered new-head RSpec44889191354 PASS.

The manual plan artifact14701268507 was downloaded once to
`.ci-0091e151/manual-plan/` (handle62499 joined0). SourceRevision is exact0091,
one6.12.113 set contains ordered.1-.4,38 active oracles,76 coverage tuples,
8 required profile/platform tuples and84 planned/matrix rows. Affected ordinary
matrix is exactly one6.12.113.4 row with memberCount4; affected plan equals full
plan. The manual range receipt binds base=head=source0091 and empty changed paths.
Full JSON normalized with jq-S equals the retained local final plan exactly.
An initial raw cmp exposed serialization differences only; that comparison was
corrected using the already-downloaded files, without re-evaluation or rerun.
CI plan SHA is `844d7b6a29fa7b5c689f4bc8ba566ca1d9a9426f0dda528f77f61f8cfc6f5ee9`;
matrix `67533feb36b72992d1f955211b2a164d1d65a10b41a050ea1c0e409fc08a499d`;
ordinary matrix `8228535e89f847c76a6bc6d679940baeee44af09ba97860f2d95de51a342d345`;
range `d49b81ad6ebd3d5f329ca3b15ad2ca2516356f7464f7a2da98fe2772acd1c07f`.
Runtime873052da delivered documentation44889191317 PASS. Normal0091 CI and the
combined campaign remain runtime-observed; no local operation is active.

Progress response capture-store-path-portability: implementation, local proof,
committed review and publication are complete. The single new combined campaign
has the correct exact-head selection. Keep real-cache and runtime acceptance
open until capture proves all4 public closures and consumers reverify them.
No further local test, duplicate campaign or producer rebuild is launched.

At10:38UTC runtime a9ab4fd5 delivered ordinary CI44889191328 attempt1 FAILURE
at exact0091. Root's `.ci-0091e151/ordinary-terminal-jobs.json` identifies
OS/cache job136801060641 PASS and test-suite job136806094159 FAIL at Run tests
and Evaluate test results. No rerun is authorized by that outcome. Owner1
read-only diagnosis7b9c04e6 owns exact failed logs/artifacts, actual failing cases,
causal classification and a bounded proposed next step; no source or test action.
Delivery turn01a1fdb0-eb3c-7cb0-8ad9-0a5586f9b1fd, handle47181 joined0.

A separate single manual milestone snapshot shows discovery and capture PASS,
two consumer jobs active and83 dedicated rows queued, with no failures yet.
Capture136802353821 passed Publish and prove captured producer closures, upload
and cleanup. Ordinary136818265705 on gh-runner1 is in Verify capture and
count-close ordinary CI; its workload step is pending. Dedicated136818266713
on gh-runner4 is in Verify and run the selected stable row, which does not by
itself prove verifier completion or VM success. Evidence snapshot is
`.ci-0091e151/manual-milestone-jobs.json`.

Owner0 capture reconciliation3ee7cb47 is independently scoped to downloaded
exact capture/public-proof receipts, identity and installed-artifact comparison,
and at most one consumer-admission snapshot. No evaluation, realisation,
production-cache mutation, test or repeated polling. Its prior publication is
accepted/parked; D5 evidence is separate from owner1's E1 diagnosis evidence.
Both retained identities/capacity were checked under live roster revision50.
Owner0 delivery turn01a1fdb1-3f0d-7681-82b4-6f310af0c69b; handle39900 joined0.
The existing manual campaign continues under runtime18d77a45 while the ordinary
failure is diagnosed; no shared causal defect has been established. Root owns
any cancellation decision and no new campaign, retry or source edit is released.

Owner0 reconciliation3ee7cb47 is COMPLETE/ACCEPTED and parked, no owned process.
Artifact14703586960 from manual44889580909/attempt1 has95 extracted files and
binds exact0091/current lock/target and4 planned/captured members. Root verified
capture SHA `a4d4a0ab943b00d1be141592550f0bace0ede3f4295fff3e3f65675080546e43`,
verification SHA `0db789f107e4708009fe02d2825fba6eafe8df6bfba738d5c9fc4a86a7e7ca37`,
and NAR receipt SHA `79bed5edbacf24eccc9997d42fc4b2cfb46510aa0f310614055a959921ad4706`.
All4 module hashes, manifest/inspection identities, target/lineage and producer
tuples match the accepted artifact authority. Current capture NAR/log evidence
belongs to this realization; historical captures/NAR receipts are not relabeled.

Real copy transferred4 producers plus common kpatch, with other requisites
already present. Four successful push-ci-generation calls retained the ordered
producers under one separate feature-livepatch profile. Retention is supported
by those calls and the existing helper/GC contract, without a separate remote
generation listing. Root compared recorded/local/public requisite files:
byte-equal119 paths, SHA548cd44a. Public recursive signature verification and
each top producer's NAR metadata/full byte stream matched capture-local values.
This establishes capture-time availability and integrity, not unlimited future
cache availability or whole-stack runtime qualification.

Root read the one retained consumer snapshot: ordinary136818265705 passed
Verify capture and count-close ordinary CI, then entered its still-running
workload. Dedicated AMD136818266713 completed SUCCESS, including verify/run,
result upload and cleanup. This is one of84 dedicated rows. Receipt root is
`.ci-0091e151/capture-reconciliation.18CADO/`; D5 evidence SHA is
`638121dfdf5cbfa9dadbb004dd6ec04d59bc485987ab3b3044e7f95eadd223bd`.
No local realization, new observation loop, test or source action was performed.

Progress response capture-store-path-portability: resolved for the captured
0091 stack by actual public119-path/all4-NAR proof, ordinary cross-runner
verification and one successful dedicated row. Continue the existing campaign
without rerunning the transport tests. Full ordinary/dedicated qualification
and the separate ordinary CI failure remain open under their existing owners.

Owner1 diagnosis7b9c04e6 is COMPLETE/ACCEPTED and its commands are terminal.
The exact0091 ordinary run selected110 definitions from324 rows and failed
testBatch preparation before producing a manifest or starting any VM. No
runtime case failed. The retained combined log omits the derivation failure
summary; zndqjkb71p3rd7kzyw2q82q8yg7q91hl's i686 musl bootstrap compiler is a
medium-confidence localization only. NixOS cptofs errors are separately
recorded, but downstream image JSONs built, so they are not the proven terminal
cause. Normal6.12.118 selected no livepatch modules and the readiness gate was
dormant; this run demonstrates no E2/E3 regression. The active manual ordinary
row shares sysinfo dependencies, while dedicated qualification does not.
Evidence SHA is `14d1849689d20712eb5d1b2b4ca777463d6acfd4fe16860b433ec689e4a46549`.

Root released focused follow-up8f61e5c4-d649-451a-acb4-8e06a61be124 to owner1
after fresh current/roster revision50 confirmation. Delivery turn is
01a1fdc4-afd7-7dd0-a27d-105d1410d910; assignment handle5855 joined0. Read-only
source and existing logs first; narrow locked evaluation may recover identical
CI derivations. One watched diagnostic batch may realize only the exact
bootstrap/static sysinfo chain and its declared build tools after rooting and
dry-graph admission. No kernel, livepatch producer, testBatch/image/VM closure,
source edit, CI dispatch/control or cache publication is released. Stop on
identity drift, unexpected graph scope or the first build failure. Existing or
substituted output is not a fresh reproduction, and local success alone cannot
prove that the old runner failure was transient. Keep cptofs separate.
The existing manual campaign remains solely runtime-owned by18d77a45; a bounded
status read confirms durable observation, with no second watcher or dispatch.

Focused dependency preflight8f61e5c4 is accepted within the existing release.
Exact clean0091 evaluation recovered the CI helper vfsa3mlh and the zndq/m5g5/
rw1c chain without realization. The1019-derivation recursive graph contains
toolchain inputs and fixed Linux source/headers, but no kernel, livepatch
producer, QEMU, test image or testBatch. Root inspected the retained preflight,
GC-root and dry-run receipts in `.e2-sysinfo-dep.IsFY5X/`; graph JSON SHA is
`e299283e8469e8ced462f0ca2d32f2dc5107ad0706fcef96616c81c3438a1ab2`.
The exact helper drv and clean Git-flake source are rooted. No exact local
builder log is available, and the bootstrap/helper outputs are absent locally
and from both configured caches. Bootstrap admission is3 builds/65 substitutions;
the complete helper chain is14 builds/155 substitutions. The45–120-minute
estimate reflects two compiler stages. Owner1 may continue the already-released
single watched sequential batch, stopping at the first failure; the report
records preflight only and does not yet establish a launched build or result.

Observer concern ordinary-prebuild-i686-toolchain reports the single focused
batch running and a second ordinary preparation failure. Root independently
read terminal job136818265705 from exact manual44889580909/attempt1/H0091:
capture verification PASS;98 selected definitions; testBatch preparation FAIL
at11:06:59, no completed results; evidence upload and both cleanup steps PASS.
The secondary result-aggregation failure is not a causal runtime test result.
Terminal-job JSON SHA is
`218cea48c301ee7bc4d5434da43be17be0792bd18f0f41acf75bc90bd6c41c25`;
job-log SHA is `8e070f8b9c1d5614a47a9540d1bae132d67576fab9faa9cb1f31462fcd043b56`.
Both are under `.ci-0091e151/manual-ordinary-*`. Initial gh log retrieval refused
terminal escapes and wrote no bytes; the documented allow-escape option then
saved the raw log directly to file, with sanitized excerpts only. Both download
handles13229/65246 are terminal; no CI control or added monitor occurred.
Current-package clarification5b97146a supplied these receipts to owner1 without
new work or interruption; assignment handle89333 joined0.

Progress response ordinary-prebuild-i686-toolchain: continue the one admitted
focused compiler/helper batch. Two ordinary paths now fail before VMs, which
strengthens the shared-dependency hypothesis without establishing the exact
compiler cause. The first complete builder status/stderr is the next milestone.
No broad CI/campaign rerun or livepatch code change is justified yet; dedicated
qualification continues under its existing runtime observer. A local success
will narrow reproducibility, not alone prove the historical failures transient.
At the observer's18-minute checkpoint the batch remained within its45–120m
estimate, with no result or scope deviation. Root clarified via0eb43b7f that
owner1 should stop unchanged minute-by-minute reports and status requests,
preserve one watcher and active-parent waits, and report the first terminal
compiler/helper result or concrete blocker. No additional polling or execution
was requested; assignment handle77186 joined0.

Runtime18d77a45-918f-4dad-8e45-0ba47b66c183 delivered terminal FAILURE for
manual44889580909/attempt1/H0091. Root's one terminal-job read proves all88 jobs
complete:14success,3failure,71cancelled. Success includes discovery,capture and
12 dedicated rows (all8 generic AMD/Intel profiles plus NFS/asymmetric-key on
both platforms). Failures are ordinary preparation136818265705, dedicated AMD
BPF atomic-fetch oracle136818267701 and downstream count-closure136832071558.
The remaining71 dedicated rows were cancelled; no whole-campaign qualification
is established. Terminal JSON SHA is
`efa6b784f06a8494225723083f865312f67d4851da2c0df3e5475020958381cc`.

The BPF row's retained job log proves the selected VM/test started, then its
oracle-shard example failed in1.15s; the test ended after39.09s. Result artifact
upload and both cleanup steps passed. This is distinct from the pre-VM ordinary
failure; no kernel/payload regression is inferred without diagnosis. Root saved
job log `.ci-0091e151/manual-bpf-atomic-failed.log`, SHA
`b8904e645963633cb1d23f00a0acae614aec91ed10bbe56584dd24f0ce7cb6f4`;
count-closure log SHA
`cdedb3f4c69e2229b7baf34407bf5c0a7bb537c1059149190b63eb246beaa5f4`.
Artifact listing SHA is
`c9faee5c1ecd086f621f5ff3bc6b4deda0fc1ffe47e3c052eaf2ce38a4b9ed69`.
All root read/download handles42957/49396/25108 joined0; no CI mutation.

Architect0's prior E3 package is accepted/parked. Fresh live roster50 confirms
retained Daybreak/xhigh/design/workspace_write. Root assigned bounded diagnosis
2aa3e65a-ef6f-45f8-9fac-14f1d15d54e8, turn01a1fde1-d4ed-7ab2-9654-ca9a5d31b08f,
handle37752 joined0: download exact failed artifact14705286261 once, inspect
retained VM/result/serial logs and source, identify earliest causal failure and
stage, then record a sufficient minimal remedy/check brief in design.md only
if supported. Application reads only; no evaluation, test, VM, source/index/
history edit, rerun, cache or lifecycle mutation. This is independent of owner1's
ongoing exact i686 compiler/helper diagnostic, which remains unchanged.
Both causal gates remain open; no broad campaign retry or livepatch edit is
released. Successful transport/capture evidence remains accepted at this head.

Focused dependency package8f61e5c4 is COMPLETE/ACCEPTED and parked. Root read
both authoritative Nix status files0, batch.outcome=passed and the29-file
manifest SHA `6ec37c78b2547a1157b0ac3688a2e52a9d19f2751f8aca7ff7313247dd978aaf`.
The exact bootstrap source build took734s, then the conditional static musl/
cross-GCC/helper source build took784s, about25m total. Outputs are valid/rooted
and were absent locally and from both caches before execution. The later login
shell logout-hook127 is separate from both successful Nix statuses and results.
Watcher88880 and all owned commands are terminal. Evidence SHA is
`a3ba41b1ee17ce76ada1e5b79a157fba99667744748383c68ed709d2c79ae8a9`.

Progress response ordinary-prebuild-i686-toolchain: the exact successful source
builds materially weaken the compiler localization; they do not establish the
two historical runners' cause or prove transience. Recover missing failure
evidence next, with no additional build or broad rerun. After fresh canonical
current/roster50 confirmation, owner1 received5218c35a-609b-4d17-91f2-ea6788b3d3f0,
turn01a1fde6-fb35-7ee2-8e4e-6a244e9090bd, handle69285 joined0. An initial
malformed UUID refused before delivery (handle65463 exit1); the corrected valid
ID has the confirmed receipt. Download exact
manual ordinary artifact14703853606 once (digestc730ed94), compare its prebuild
logs with the retained original attempt, then use only established bounded
read-only runner logs if causal stderr is still missing. Access refusal is a
reported limit, not authority to change access. No application edits or tests.

Architect0's first BPF causal checkpoint reports exact artifact14705286261
digest verified. The failure occurred in operation prepare after only NFS.1
loaded/converged, before .2/BPF replacements. BPF load/test-run returned64/64;
only the64-byte input/output memcmp failed. Exact target source pulls the14-byte
Ethernet header and reconstructs it as zero bytes on return, so this comparison
is incorrect. The proposed shared-helper remedy uses14+64 test-run bytes,
expects retval64/output78, checks14 zero header bytes plus unchanged64-byte
payload, and preserves the distinct real64-byte socketpair integrity test.
Architect is checking all four shared profiles/validator contracts and recording
the sufficient brief. No payload/load regression is supported by this observed
failure; no implementation release yet.

Architect package2aa3e65a is COMPLETE/ACCEPTED, clarification retained. Root read
the complete sufficient brief and diagnosis receipt: design SHA
`56db56f5f4dc2d8f761b398f5474a693ab9242a0a042677743ae59f1c9a840ba`,
diagnosis SHA `328f42f0c4ddb55722d5d216b2d3ae4e1c65555fa9327a46ff5b6a0fe4d88946`.
The one common14+64 frame contract covers all four profiles, including both
skb->len programs. Actual64-byte socket traffic and every load/transition/
capture/validator invariant stay intact. No payload/producer/schema change.

To release independent work without changing owner1's frozen forensic checkout,
root assigned the one-file helper correction to available retained owner0 as
ad86feca-75e3-4c5f-a0c3-8ec44cd4c54a. Prior D5 reconciliation is accepted/parked;
fresh roster50 confirms Daybreak/xhigh/workspace_write. This is a bounded
implementation-allocation change from the brief's default owner1, not a design
change. Owner1 retains BPF domain clarification. Owner0 uses an isolated same-
initiative worktree at exact0091, normal hooks and one-file logical BPF-owner
fold, rendering all four profiles, strict content/return/size negatives and
only admitted component checks with unchanged producer/plan semantics. Canonical
main stays0091 until the read-only investigation is terminal and root sequences
the short transfer. No runtime, push, capture or campaign authority in this
package. Assignment handle78087 joined0; source/history/quick-check packet is
the next deliverable before mandatory affected review.

Owner1 evidence-recovery milestone: exact manual artifact14703853606 was
downloaded once, verified at59918bytes/digestc730ed94 and safely extracted.
Its build.log identifies blc6k0akq7qninmmavmimljw4v8028xi-vpsadminos-kernel-
selftests-6.12.113.drv exiting2: tools/testing/selftests/vpsadminos is absent
from exact1dfea source. The downstream prebuild/system/results then fail before
VMs. No runner access is needed for that run. Original ordinary-run comparison
and owning-definition trace remain in the same read-only package.

Progress response ordinary-prebuild-i686-toolchain: existing artifact evidence
has now identified the manual failure as the missing kernel-selftests directory,
superseding the compiler hypothesis for that run. Compare the original run and
source owner without another build. The source-proven BPF oracle correction is
safely independent and released in an isolated checkout; both blockers must be
settled before another broad campaign. The failed atomic and one skb-length row
remain the first post-review runtime discriminators.

Owner1 recovery5218c35a is COMPLETE/ACCEPTED and parked; all commands terminal.
Manual build.log SHA `a150bc52b50e040f8bce4416c43a1d436fd41641300689978edc410ee72245cc`
proves the missing-directory failure and selected eligible selftest row. The
owning test explicitly selects unstable6.18, but the regression config replaces
its kernel with6.12.113; this is an affected-target eligibility/configuration
mismatch. Normal CI's same selftest built successfully from a770f508 at6.18.49.
Its causal error remains absent from uploaded evidence. Latest e1 evidence SHA
is `6943a184a84ee34202d2c1aed58c4f139437a875e25584071c5f48ddca41f404`.

Fresh current/roster50 confirmation precedes two independent packages:
architect0 ed3b12b7-fb96-4e47-b3e2-91af2ef44ced owns the sufficient minimal
owning-test/config metadata brief in design.md, preserving normal6.18 selection
and truthful affected exclusion without workflow-name exceptions or broad suite
shrink; no eval/build/edit. Owner1 7ca24df9-5a81-4e61-870d-45aa17a92b28 owns
bounded original runner3 Nix-log recovery via existing access plus source-only
analysis of the prebuild logging boundary. Access/retention refusal remains a
limit, not authority to change permissions; if evidence is unavailable, propose
the smallest diagnostic fixture/fix without executing it. No new build or CI
rerun in either package. Assignment handles40898/7992 joined0, delivery turns
01a1fdef-51ec-7a03-b630-fc66038c27a8 and01a1fdef-e82c-7ca2-abf0-01f67fb9a066.
Owner0's isolated BPF correction remains disjoint and unchanged.

Architect eligibility packageed3b12b7 is COMPLETE/ACCEPTED, clarification retained.
Root read the full one-file brief in design.md, SHA
`80be1e7372da10477998620c14ca7f0a46fb906ddde47f0c91b375511e2b3e43`.
The owning selftest imports available-kernels.nix and forces its moving unstable
kernel beside enableUnstable. The unchanged classifier then reports affected
configuration-bypassed rather than silently changing the test's authored source.
Expected one-row partition is324=310+14, configuration-bypassed6, affected97,
normal110; these remain checks to prove, not claimed results. No fixture label,
workflow exception, classifier/schema or producer change.

Fresh roster50 confirms available retained owner4 Daybreak/xhigh/workspace_write;
D6 is accepted/parked with no process. Root assigned51baac23-cf59-4827-96a9-ddd495f07b38
for the sole tests/suite/kernel/vpsadminos-selftests.nix correction in a separate
0091 worktree. Owner4 prepares focused metadata/strict existing-refusal checks,
unchanged producer identities, normal hooks and a one-file topic commit; no
main transfer or separate12-commit fold. Root will combine it with owner0's BPF
candidate, then release ONE final count-closed inventory at that clean combined
head. No redundant standalone324-row run, kernel/producer realization or runtime
campaign is authorized. Owner4 writes d6 evidence, disjoint from d5/e1. Assignment
handle91305 joined0. Source-window/assembly/review stay root-owned.

Owner1 first original-run causal learning: established documented read-only
root SSH to exact runner3 recovered two nix-daemon PID1230414 crashes at
2026-11-21T10:36:57.552–.553Z, within the09:42–10:38 job interval. Both report
`nix::SysError: error: write of 65536 bytes: Disk quota exceeded`, with stack in
ArchiveCompressionSink::callback_write -> LogFile::~LogFile. Preparation failed
at10:37:18.536Z, about21s later. The same-interval kernel filter found no OOM,
killed-process, I/O or corruption event. This is direct runner/store-log quota
evidence; it does not identify a failing derivation or implicate cptofs. Job
temp/root paths are already absent. Owner1 is completing the bounded logging
path explanation and redacted receipt; no cleanup/cache/source/CI action.

Owner1 original-cause package7ca24df9 is COMPLETE/ACCEPTED and parked. Root
verified e1 evidence SHA
`e3806a35d205c63ed2150d87b26946935599796878056bcafd7e3f204be217f4`
and redacted runner receipt SHA
`b3290d4c2f5b8fa1453d013fb6bdbdfffad5ce002acd91d983ce5117d34a2277`.
The original normal failure is high-confidence runner/store-log quota failure.
GC skipped at71% store use before the job because its threshold is75%, defers
while Runner.Worker is active, then freed235.0GiB/38,376 paths after the failure.
This explains inadequate pre-job headroom. The particular builder log identity
is no longer retained, but that does not reopen the source/compiler hypothesis.
TestRunner already captures both Nix client streams and exact exit status;
the causal daemon-only journal exception cannot be recovered by splitting them.
All owner commands are terminal, including the bounded metadata scan that was
stopped and reconciled. No source, cache/root, service or CI mutation occurred.

Progress response ordinary-prebuild-i686-toolchain: causal diagnosis is resolved.
The exact compiler/helper source builds passed, the affected run failed on a
wrongly selected kernel-selftest source, and normal CI failed on runner log
quota. No more compiler rebuilds or TestRunner logging change is warranted.
Owner0/owner4 continue their independent one-file corrections. Before another
publication that starts broad CI, establish adequate runner store headroom
through the owning infrastructure's existing admission/GC procedure; a green
retry alone cannot close this incident. No GC, privileged export contract or
new infrastructure implementation is authorized by this diagnosis acceptance.

Root accepted the two independent candidates after reading their exact diffs
and evidence hashes. BPF topicd615c839/tree51d0c988 changes only its helper
(36+/19-), file SHAe7a32ae5. Four rendered semantic profiles, actual extracted
positive/negative comparisons, all four generated helper builds and final
33-manager component check passed; four producer identities remain exact0091.
Its logical BPF fold is preserved; stacked-qualification range-diff context
noise is explained by equal zero-context patch IDs, not silently ignored.
D5 evidence SHA is
`3d91333bd92c9a94edca326d44390d95f88c07900db6f01f7fa719090fd33fbc`.

Owner4's one-file commita7e0c3df/treef34e029a has exact6 additions in the owning
selftest and patch-id0e1225d7dc3dddde3fef3e33852934b62dcd143b. Actual normal/
affected focused evaluations preserve normal6.18.49 and classify the affected
row configuration-bypassed with zero sentinel/manager/captured-module refs.
Existing controls and unchanged wrong-producer refusal hold; no whole inventory
ran. D6 evidence SHA is
`bebbb1aa977d95b38f8ea227318aca23cb43829fa0771ab8e42673c41b1811f3`.
Both candidate worktrees/indexes and canonical0091 are clean; all processes
terminal, no publication/runtime action. Owner4 remains parked for final H.

After fresh roster50/capacity confirmation, root assigned owner0 combined
assembly1fca988a-9d25-4214-85b9-9d9a73b7a84c, turn01a1fe09-d678-7c22-bea9-4eca3e245bf3,
handle19904 joined0. Exact two-file candidate equality, BPF+E2 logical folds,
12-commit history, normal hooks, preserved0091 backup and guarded clean main
transfer are required. Release mutation window before read-only final binding
and one changed final component check. Reuse exact helper successes; owner4
alone runs the final324-row inventory after assembly/check utility release.
Independent review follows that coherent clean packet, before runtime retries.

Owner1 read-only headroom package3a8415d0-0665-42fc-a376-fc4a8d277058 follows
accepted/parked quota diagnosis. It reads existing documented runner/GC/access
authority and a bounded current capacity snapshot for the eligible runner pool,
then proposes the smallest existing safe admission/GC step before publication.
No GC, deletion/root/profile mutation, quota/service/config change or CI action
is authorized. A snapshot is not a durable headroom guarantee. Assignment
handle16295 joined0; e1 evidence only, disjoint from assembly/d6 inventory.
Owner1 stopped before accepting this package after reporting a Sol/Daybreak
saved-roster mismatch. Root immediately re-read the exact live .roster: revision50,
unchanged2026-11-18 updatedAt and the retained implementer1 Daybreak/xhigh/
workspace_write/thread tuple. No actual settings change is established. Current-
package clarificationf971cbbe asks for the exact .roster projection and executable
path if needed, with no reconfiguration; proceed only after matching identity,
otherwise retain concrete mismatch evidence. Runner reads have not started.
Clarification handle6321 joined0; source assembly is unaffected.

Combined source/history transfer1fca988a is complete atd74e4bd5/tree45e6e177.
Backup2026-11-21-livepatch-combined-pre-transfer-main preserves exact0091;
BPF topicd615 is also retained. Root verified only two changed paths and exact
accepted file SHAs e7a32ae5/5586eb17. BPF correction remains ind817ee239 and
selftest correction inf7b1a065e; other patches are equivalent, including the
known context-only supplied-stack difference with patch-id34a9a916. Final docs
remains last. Normal hooks passed; an unsigned checkout-hook stop and missing
rexml signing attempt were resolved through declared gem paths before guarded
main transfer. No remote operation, source delta or surviving mutation owner.

Owner4 continuation4688173d-1dd6-4d86-950d-5745b58e2ef2 is released at this
exact frozen combined head. It waits only for owner0's final PASS and terminal
utility handoff, coordinated directly once, then runs the already-authorized
single closed inventory with fresh rooted final-source metadata inputs. No
duplicate topology/helper checks or competing watcher; failure/source movement
holds dependent inventory. Assignment handle70447 joined0. Root read the full
mandatory-change-review skill and all four lane references for the upcoming
HIGH-risk affected test/qualification review; reviewer0 remains the eligible
independent retained Daybreak/xhigh/read_only reviewer. No review assignment
before final quick checks pass.

Owner0 combined final packet is COMPLETE/ACCEPTED. Root read final status0,
33-test summary and empty plan/catalog/matrix/producer/tool comparisons;
log2396fdd4 binds d1n5 qualification atd74. All commands and utility are terminal.
Owner4 dependency handoffa3b929a2 was delivered as turn01a1fe18-0576-72f2-9d3d-ff4202663202;
handle97368 joined0. It continues the one released inventory without another
check or source change. A backup-ref transcription was corrected in d5 evidence:
combined-pre-transfer-main retains0091, while bpf-framing-before-selftest retains
acceptedd615. Root verified both refs. Final d5 evidence SHA is
`a8599d1c7a4dc60e89ed7654131ecf2c04bea3775ff94b46b08f6db2951f3b66`;
correctioncf6c561c/handle4266 joined0. No source or verification changed.

Headroom package3a8415d0 is COMPLETE/ACCEPTED. Owner1 confirmed its mismatch was
a preset projection, with no saved-roster change. At12:24Z default runners1/2/3
were idle with214.09/122.07/135.23 GiB free, respectively, and existing GC timers
healthy. All were below75%, so the guarded timer would skip collection. The
snapshot improves the conditions that preceded the quota failure; it is not a
proven build-growth budget. No cleanup is inferred or authorized.

Follow-up09dbb958-9da1-42f0-8691-e23a0cc6d692 closed runner4 access using the
configuration's existing address172.16.4.31 with StrictHostKeyChecking=yes and
an already-trusted address key. The FQDN lacked a local binding; no key was added,
replaced or accepted. At12:32:39Z runner4 was idle, marker absent, worker0,
98.29 GiB free of160 GiB, GC active/successful and below75%. No infrastructure
change is indicated now. Immediately before publication, recheck idle markers
and free bytes for the eligible pool. Material regression below these snapshots
needs reassessment; at>=75% let the existing guarded idle GC finish, then recheck.
The follow-up is COMPLETE/ACCEPTED/PARKED with all commands terminal;
assignment handle1299 joined0. Evidence e1 SHA
`f96405c6a272dfc371950aca1346c28b7c53688401e244458919b4f33fc6cb1c`.
No trust, GC, quota, source, CI or lifecycle mutation occurred.

Owner4 continuation4688173d is COMPLETE/ACCEPTED/PARKED at exactd74/tree45e6.
The one final metadata batch exited0 in437s; watcher3187 and all commands are
terminal. Root inspected acceptance-summary.json, operation.status, the sole
literal row delta, removed/added definitions and empty expected/current/normal/
producer diffs. Exact closure is324 unique =310 eligible+14 excluded, six
configuration-bypassed, unknown0, affected97, normal110. Only the owning-kernel
selftest is excluded; other323 classifications/reasons and both unfiltered
normal/regression lists match0091. NON_ARTIFACT metadata fixture is not physical
capture evidence; no producer/topology evaluation was repeated. Final d6 SHA
`952eacbe14e8b073dc72dfa299dcc580ef9b9e7a30caf9c509821fd902f87d6e`;
raw `.selftest-final-inventory.d74e4bd.fUfPtx/`, summary
`dda7dd60ff3604685ec25cd474664bb0942f1835c311ef08409b300e93a54553`.

All intended two-file changes are committed and quick checks passed. Root
completed the current review packet, SHA
`a6793a00d6d105a0dae3ff702cc519a2896723988f4638964b90c851bd740788`,
and assigned final affected review24293a7d-3957-4d30-a328-56e6a2e79bea to
retained independent reviewer0 after live roster50 verification. Saved settings
remain Daybreak/xhigh/review/read_only. HIGH risk, all four applicable lanes;
complete12-commit history/migrations/update streams and the two-file source
boundary are included. Review does not repeat unaffected payload specialist work
or successful checks. Source remains frozen; no publication/runtime release.
Delivery returned turn01a1fe2a-4695-7ce0-a65d-ab7c5ac80ea2; assignment handle46929
joined0. No duplicate review or watcher was started.

Reviewer0 reporta4d09cd9-1e08-4be0-9edc-05b8854bf95f is COMPLETE/ACCEPTED:
General, Architecture/repetition, Scope/proportionality and Risk/compatibility
all PASS atd74/tree45e6, with no Blocking, Important or Advisory findings.
The complete12-commit/history/migration/update-stream and documentation fidelity
conclusions are recorded in review.md. Reviewer settings remain retained
Daybreak/xhigh/review/read_only. No source correction or repeated quick check.

After fresh roster50/capacity preflight, root released owner0 package
4bec748e-6246-4ae5-a447-e9fb50ba385f, turn01a1fe34-0e18-7352-b39b-396c704464e1;
assignment handle44478 joined0. The accepted design's first runtime discriminator
uses the stable capture/verify/run-profile tools locally before publication.
Root lscpu sees AuthenticAMD/EPYC7551/AMD-V; owner0 must still establish actual
KVM access, guest admission and adequate local resources. It creates one new
exact-d74 four-member capture from unchanged accepted producer identities,
then runs AMD atomic-fetch followed by AMD NULL-argument precision serially
with fresh native utility ownership, full forward/reverse and semantic result
validation. First failure stops the second row/remaining execution. No producer
or kernel compilation, host module loading, source/ref/cache mutation, remote
CI action or full campaign is released. Existing exact cache substitutions and
declared focused VM/system/tool builds are allowed after graph admission.
All old0091 captures/results retain their source. This local discriminator is
not the final84-row campaign or a substitute for Intel/ordinary/aged/older-boot
qualification. On success, publication follows a fresh runner-headroom check.
The BPF-helper path is under the batch tree, so its ordinary push workflow should
select the target's full set and affected ordinary row; inspect actual selection
before deciding whether any manual dispatch is needed. Avoid redundant campaigns.

### Retained artifact and earlier execution checkpoints

Fresh .4: one Luna/low watcher, exec94108, exit0 after1607s, no owned process
remains. Output
`/nix/store/8b414vv64im8lkbjwm9ib7yms2ihhkf6-lp_612113_4_dd20ad533d84-1`.
Root independently hashed installed module (1,683,024 bytes,
`262059fabcb387c10b75da4133fb8dad6a2784471fc563ce9def5d072d201cad`),
inspection `eddc567b7fd1f1b39b0e87d1c9242d6627b41c8a23be2ea8a30a5a4cb15e6332`,
manifest `f3686cd5a20e3e7e772967733d5a025ed1d80e35ff93f375907553a03dcf3235`
and closure `0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`.
Actual matches expected2 GLOBAL@0 redirects,2 framework imports,1 nonempty text
relocation section with six records; closure matches=true/no mismatches.
All22 ordinary CRCs match native authority; framework/state/callback/carrier,
helper/data and native-per-batch inputs match. Exact .3/.4 redirect overlap is
empty, which proves artifact separation, not convergence. .2/.3 were not rebuilt.
Receipt `.d6-release4-artifact.886666660.3GJvcf/`; D6 evidence SHA
`0acc8ff16746b4bb2e37b4abebd916b309e59ac9486f31379e33ead232a18236`.

An auxiliary objcopy section comparison transiently rewrote the writable old
link-module duplicate after its output-object argument was omitted. Owner4
restored it from the independent structured copy. Root rehashed BOTH copies
against historical module312ee0ac and verified all53 historical receipt entries
with zero failures. Current store output/source were untouched. This recovery
is recorded, not hidden; future section comparisons use disposable inputs and
explicit output paths. The rejected old module remains diagnostic only.

The completed .4 source/history review under7157e546 passed all affected
General/Scope/Risk lanes without findings; review.md retains independent native
and history conclusions. Fresh .4 releaseaa397d1f is now complete. No new source
review is triggered by these artifact observations. The target page's .4
status will be reconciled with the complete artifact set in the next source
window; the current result is authoritative here.

D5 continuation `c33477ef-7811-4d70-8122-6ce0556c3ef4` RELEASES implementer0's
one current .1 producer/structured-inspection package, conditional on fresh
sole capacity, session/access and exact input/dry-graph preflight. Prior D5/D18
work is accepted/parked and owner4 owns no active operation. Exact drv/output:
`/nix/store/q8vwflswg6znhnzap5s971h07dy6k2b6-lp_612113_1_c7a5b8bcc826-1.drv`
and `/nix/store/z8zb1whj8cv7kvxs4vvg2mwl7q6jhmds-lp_612113_1_c7a5b8bcc826-1`.
Root observed the output absent. Frozen final-plan SHA
`ab4f25e6f1fabecb9994995ae3d96ee933a8bea3cfc56daca044bf1c7eaa8825`;
39-entry .1 ledger SHA
`8463f61959d781001d355a648c62403510c47e226c92315cab62f98602bdc438`.
The first three release identities remain exact from prior topology.

One fresh installed-policy Luna/low watcher and one exact build are allowed
after graph admission. Internal producer original/patched compilation is
intentional; separate native/configured kernel packages or another producer
stop the preflight. First failure preserves diagnostics and stops without
retry/edit. Expected closure is3 redirects/9 KLP imports/1 text relocation
section, plus complete CRC/framework/helper/data/payload identity inspection.
Historical .1 qualification cannot transfer across the changed common builder.
No source/index/history window, .2/.3/.4 rebuild, aggregate, capture/prebuild,
VM/CI, publication/integration/deployment or lifecycle action is included.
Owner0 completed .1 preflight at exact clean H/tree/lock. Clean-head evaluation
rematerialized identical q8vw/z8zb identities, and the39-input ledger matches
the frozen SHA byte-for-byte. Dry graph admits six derivations total: this .1
producer plus builder.pl, Python inspection environment, manifest, generated
header and expected-inspection inputs;17 small declared fetches total2.5MiB.
No second producer or separate native/configured kernel package is present.
Receipt `.d5-release1-artifact.886666660.EFY6xs/`. The one original Luna/low
exec11541 has now exited0 after about22min, with no surviving operation-owned
process or duplicate build. Result root resolves exactly to z8zb. Outer log SHA
`6b53aac82a8d8942fad04de4035155c6f3b65547dcf38156e8156d70b136c1d8`.
Owner reports structured closure matches=true: exact3 redirects/9 KLP imports/
1 relocation section, callbacks/state/framework and39 matching ordinary CRCs.
Module is1,647,408bytes, SHA
`1ed64e9a22979939ca5fbef57706ac735c20e6750564f463a274ae6cdfc9b0aa`.
Helper/data/carrier/native-binding inspection and durable evidence subsequently
completed; root accepted the final artifact packet as recorded above. No capture
or runtime work is released. Later staging30565844 lock compatibility
remains open for the chosen publication/integration baseline.

Release 3 has PASSED its fresh producer and full structured artifact inspection
at clean H `cc3fcd3538025f027662325311bf579dffcd65bf`, tree
`4bcc692053aea2a54b01cc99085dc8459b878c13`. Sole watcher exec64283 exited0
in1619s; all owned watcher/cell/session work is terminal. Root verified the
installed module, inspection, closure and manifest hashes and read the actual
5-function/13-import/2-relocation inventory. The closed review history finding
remains resolved; no source/history/index change occurred in this build.

Accepted .3 output:
`/nix/store/zac31g0ps1i54ky9gz137gwwjvc3k1j4-lp_612113_3_4186dda8b964-1`.
Module is2,567,472bytes, SHA-256
`fbdbbb41405a7e4d5e11df5f529ab61fa4198980a68580e70e456bb6b196b8e1`;
inspection `3e9929409a573e249912482e8197d4b9f46497c24ac0ea17bde038fcd8a31e81`;
closure `0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`
reports matches=true and no mismatch. All50 ordinary CRCs match native
Module.symvers; sixLOCAL/sevenGLOBAL KLP imports resolve at exact positions.
Payload20text+1static-call and framework6text give26text+1static-call records.
Framework/state/callback/carrier/guard/non-replace and helper/data inventories
match; no shadow import or forbidden skip. Both materialized payloads match
source/manifest. Raw CDO differences from the diagnostic are explained by the
Nix-output-derived GCC seed; normalized executable/data inventories match.

Receipt `.d6-release3-artifact.cc3fcd3.1GifyX/`; durable
[d6-reqsk-assembly-evidence.md](d6-reqsk-assembly-evidence.md), SHA-256
`75069e787f4aeeb61d144d49550e72f038ffe9d4ce9b310a3fc8ebfac512a8e0`.
This accepts artifact inspection only. No capture, load, convergence, ordinary
operation, VM or runtime qualification is established. The earlier failed .3
and .1 qualification stay at their original evidence heads. The .2 accepted
producer/output is unchanged and was not rebuilt.

Release 4's first producer is terminal: one watcher/exec37051, exit1 after
1579s. Compilation and linking succeeded; strict inspection rejected exactly
the provisional empty imports and relocations. The diagnostic has the expected
two GLOBAL@0 lookup redirects, two common-framework imports (`uts_proc_notify`
and `uts_sem`, both @0), and one text relocation section with six records
(five uts_sem and one uts_proc_notify). Other structured fields match, all22
ordinary CRCs match native authority, and no payload helper/data, shadow import
or skipped changed object was found. No output was installed or accepted.

Root verified the retained module SHA
`312ee0ac6eaeab2dad37c267b5cadc333b11953d40af49a67d73ac95792a59ee`,
inspection `c6f86714065715b0cb16a281189057b8dbdafe89a83e17ad466f0a346bb7b41c`,
closure `74a08d9430a42f83443662f9b87c5cf76e1c547d9ac68f9dff9ed4e005480cab`,
manifest and expected-input hashes, and independently read the module's ELF
KLP symbols and six relocations. Actual state ID is `0x48573a1786d6fe85`;
the owner's shortened report value was a transcription typo. Receipt:
`.d6-release4-artifact.cc3fcd3.yyEiAQ/`. Durable D6 evidence SHA is now
`88067032131bf998dbc4dd97008b6b4c433428b1ad9fdc3eb8ef24e5b77696d3`.
The app remained clean at cc3fcd35/tree4bcc692; no producer remains.

Completed D6 continuation `69151c6b-6c47-4288-96b0-51a096975412` released
owner4's bounded two-path correction (window now released):
`.4/default.nix` receives exactly the two observed imports and one relocation;
the target page records accepted .3 inspection and rejected .4 diagnosis.
Root supplied final prose under the writing skills. No redirects, descriptors,
payloads, framework/producer/inspector, qualification or lock changes are allowed.
The metadata folds into the request-socket logical owner. Every new artifact
status hunk belongs in the final docs-status owner AFTER the producer correction;
first nine objects, published f44 and the producer patch ID stay unchanged.

Acceptance: exact expectation transcription and retained-module diagnostic
consistency, scoped format/parse/whitespace/docs and mandatory hooks, isolated
history reconstruction with dated backup and candidate-tree equality, then
clean-head topology without realization. .1/.2/.3 producer outputs and complete
direct inputs must remain identical; .4 may change only generated manifest,
header and expected-inspection inputs. Root will inspect the complete packet
and route affected source/history review before separately releasing a fresh
.4 producer. No rebuild, capture, prebuild, VM/CI, push, integration, deployment
or lifecycle action is included. This is a small completion of the settled
D6 contract, not a new design package.

Progress response d6-release2-status-history-order: RESOLVED atcc3fcd35 by
root's direct mandatory-review step9 checks. The exact final tree and all four
producer/input identities stayed unchanged; .2 result prose now follows the
producer prerequisite. The successful .3 artifact uses that corrected head.

Release 2 has passed its fresh producer and full structured artifact
inspection at reviewed H `744f7da3d4edc073547b6e17bf60c1838d1150d2`, tree
`2a5244c2a43d833be58565a028e9634b05ffe499`. The sole watched build (exec9576)
exited zero; all owned processes are terminal. The app index/worktree remain
clean. D5 execution is accepted and parked; implementer0 retains D5/D18 fixes.

Exact output is
`/nix/store/h7xmysc1mr0rpcwy6cd3asjhzsap9k81-lp_612113_2_e41012242cd9-1`.
Root independently verified the installed 14,775,928-byte module SHA-256
`2904a090781209243722fbe1dda267540ae867daf3e2752902b81b1560c9c705`
and closure SHA-256
`0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`,
which reports matches=true and no mismatch. The fresh module has the exact
61 functions, 359 imports and seven nonempty relocation sections; 220 ordinary
CRCs match configured authority, with no shadow imports or forbidden skipped
object. filter.o actually reaches CDO/status3 without an output; GSO emits its
expected diff. Owner inspected framework, helpers/data, BPF, pivot, metrics and
do_wait jump-table closure and matched all 38 materialized payloads.

Receipt: `.d5-release2-artifact.744f7da3.OofwjS/`.
Evidence: [d5-assembly-evidence.md](d5-assembly-evidence.md), SHA-256
`444cc2458fa19ae631473ac17b4bb54f1f3d66a27dfa29a51680a2ec44dd8aa5`.
This accepts producer/structured inspection only, not capture, module loading,
transitions, ordinary operation, qualification or rollout. Historical .1
capture is not reused. D18's affected review had no findings; [review.md](review.md)
records its exact boundary and the separate source-review result.

D6's first full release-3 producer is terminal: exit 1 after 1597 seconds,
with no surviving watcher or producer. Compilation and linking completed;
strict inspection rejected exactly the provisional empty imports and relocation
expectations. The retained module emits the five declared redirects (four
GLOBAL@0 and reqsk_timer_handler LOCAL@1), 13 KLP imports and two relocation
sections. The payload accounts for 11 imports, the common uname framework for
two; the sections contain 26 text records and one static-call record. Other
structured fields match, and all 50 ordinary CRCs match configured authority.
The intended output was not installed. This is diagnostic evidence only.

Root directly verified the module, inspection, closure and binding-inventory
hashes and read the two-field mismatch. Evidence:
[d6-reqsk-assembly-evidence.md](d6-reqsk-assembly-evidence.md), SHA-256
`ef21410e35fd815fd5dd1f4e082615cd828224ca6664fb1ed689222bb612cbf7`;
retained artifacts `.d6-release3-artifact.744f7da3.cxH9Hj/retained/`.
Module SHA-256 is
`17cac5e8ea57c54129e77ffc6bd37cf7ae71ef23daaa926f2ff7cb261e5e0f31`;
closure SHA-256 is
`ab8f733e2b0b9f183fb1393ed47ef6d7e782a84d99d2e509b515c848db3d84bc`.

Completed continuation `38c73554-dea4-4a1b-bedd-5649a2d5775a` released
implementer4's two-path correction and exclusive source/index/history window
(now released): `.3/default.nix` records the observed exact 13 imports and two
relocation names; the target page records accepted .2 inspection and the .3
diagnostic stop. Root supplied the final prose under the writing skills.
This is the existing D6 artifact-reconciliation contract's bounded metadata
completion, with no new design, payload, descriptor, producer or runtime logic.
The five redirects and .4 expectations remain unchanged. Owner0 is available
for .2 artifact/history clarification; owner3 retains any fix-local change.

Acceptance requires exact normalized expectation comparison, retained diagnostic
consistency without promoting that module, scoped format/parse/docs checks,
mandatory hooks and a logical fold preserving published f44 and the fixed base.
At the new clean head, evaluate all four producer/input identities without
realization: .1/.2 must remain unchanged; explain the .3 digest and .4 lineage
cascade. Affected General/Scope/Risk review by retained reviewer0 follows the
committed packet because the native import bindings are newly declared safety
expectations. No architecture lane repeat is planned: no logic or interface
changes. A new .3 build requires a separate release after checks/review.
No .1/.4 build, capture, prebuild, VM/CI, publication or deployment is released.

Fresh origin/staging is `30565844b628eda7af39e1f540dee9f05558146c`, one
`flake.lock`-only Nixpkgs update after recorded base
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`. Root decision
`2a6ee4e9-3525-4e76-a196-5efc02bd0475` retains the recorded base for this
fixed-input correction and affected review. A rebase would change the producer
input contract and cannot reuse or relabel the current evidence. This decision
does not establish current-staging readiness: upstream-input/rebase
compatibility must be resolved before later publication or integration.
No rebase, publication or default-branch operation is authorized by this record.

History folds caused descriptor/metadata corrections into their existing
owners. The separate final three-path producer/package/test commit corrects
baseline skip behavior; its maintained patch records version 4 and actual
revision history. Payload, native target, configuration, compiler and lock
inputs are unchanged within this candidate. Historical release-1 qualification
applies only to its old capture. Release 3 has passed fresh artifact inspection;
release 4 is a rejected first-link diagnostic awaiting expectation completion.
Neither has runtime qualification.

Progress response release2-filter-object-admission: RESOLVED. The fresh
reviewed-head producer processed filter.o through CDO/status3 and independently
passed the complete 61/359/7 inspection with no forbidden skip. Exact module,
closure, CRC, helper/data and payload evidence is accepted within the fixed
input boundary. D6 has accepted .3 artifact inspection and reached the .4 diagnostic stop;
.4 acceptance requires the bounded correction and a fresh producer inspection.

D18 precision is settled at revised design96fb77a0625f10f6c948e36ffc576d951f68d16119520359c9aa5d62ae88f0ed,
accepted within existing source/probe packageb5fabf6c (no new release needed).
Actual retained CDOarg5 is patched src/Module.symvers:11973unique,
SHA0b587f815a8f838255d73a4a84dd3b4f46f69583ad8365249a18b9ab38e30dae.
Pre-patch cached11973table7c335d4b is a byte-equal subset of target-full
24119tablefb84a27c. Exactly11 BPF/XDP warning rows distinguish patched from
pre-patch. Full target table stays CRC/reference authority and is forbidden
as a probe substitution. Exact cwd/relativeargv/module/symtab/emptyflags/env
remain binding. Owner0 received architect routine clarification7631d974.
Counts now .2-.4=41 and .1-.4=42. Common kpatch change may cascade every
producer; clean committed topology must explain all new paths without
reusing historical .1 qualification or building .1/.3/.4. Original prerequisite
and no-rebuild gates are unchanged.

Progress response release2-filter-object-admission: continue only the already
released two prerequisite probes; no edit/build release beyond their conditions.
At22:55:53UTC root read own member operation metadata: owner0's current D18turn
started22:54:26, prior build handle is terminal, exact identity/roster/write and
brief are verified. Owner is reading required routed guidance, not waiting for
permission. Latest22:55:56commentary confirms actual probe symvers role is the
patched built-in src/Module.symvers; full configured authority is retained only
for independent CRC/reference comparison. Architect is reconciling that role,
payload-count literal and all-producer cascade precision in the same brief.
No blocked binding, duplicate probe, requested extra status round or elapsed
stall is demonstrated. Next evidence remains filterrc3/no output + gsorc0/nonempty;
source cleanliness is expected until this prerequisite passes. Do not rerun .2.

D18 sufficient brief3c384e2cdab2af1d2bda150ddf98855c2ca9883ed2744f5366c98ad91038e78a
is ACCEPTED with bounded precision1592a69f: .1-.4has42payloads/.2-.4has41;
probe uses the actual producer CDO symvers role, not an unproved full/subset
substitution; kpatch package changes may cascade everyproducer including .1,
so planned topology/input comparison and historical-qualified-artifact limits
are explicit. Architect reconciles these points routinely with owner0.

Owner0 complete D18 packageb5fabf6c is RELEASED subject to fresh sole-capacity/
binding/access and retained-object prerequisite. BEFORE app edits, exact
unstripped filter.o must CDOreturn3/no output; changed gso.o control must0/
nonempty under same exact saved input/env shape. Failure stops before edits.
Then batch .2central/23descriptors (61samekeys,41LOCAL@1,359imports,7sections),
.3central/twoowners (only reqsk_timer_handler@1), target page and exactly two
producer skip entries; optional existing still-skipped test literal only.
No .4metadata/import invention or payload/security/source/registry/schema change.

Progress response release2-filter-object-admission: preserve strict inspection,
remove only filter's pre-CDO bypass after measured unchanged-object proof.
Pinned CDO already distinguishes rc0diff/rc3unchanged/otherfailure; four still
skipped objects remain blanket-refused. Cheap retained-artifact/control/inspector
checks and normalized exact closure comparisons precede root prose/commit and
affected reviewer0 review. NO staging/index/rebase or new producer/.1/.3/.4/
capture/VM/push action is released. Old failed module remains diagnostic.

Release2 artifact phase1 is TERMINAL FAILED at structured inspection after
1648s, exit1, sole exec92204 accounted/no surviving owned process. Both
compilations/reference/module link completed, but no successful store output,
capture or qualification exists. Current app remains cleanHb17e2983f. Root read
durable d5 evidence62a31b3c5f3b59317c55ed4fedfa47bef6af38d26663bafb759a82efe7f7aec1:
61function keys exactly match, but41LOCALsympos1 differ from authored0;
359imports and7relocation sections lack expected metadata; filter.o is a
forbidden skipped object. All220ordinary CRC rows uniquely match configured
authority/no shadow imports; warnings do not supply skipped-object proof.

Progress response release2-filter-object-admission: no retry. Batch exact
metadata and minimal debug-only handling using retained artifacts, preserving
uninspected-skip refusal. Orig/patched filter runtime objects after exact
strip-debug are byte-identical260a92e7..., with only debug_loclists/offset
differences before stripping. Architect0 D18 design607f9c32 is released with
bounded producer/inspector questions; owner0 D5 realization is parked and
provides routine exact-table/ELF clarification. Source edit not yet released.
Assess .3/.4 proven local-position rule now where existing evidence suffices,
without claiming unbuilt modules or broadening the product contract. Corrected
retained-artifact positives/negatives and affected-lane review must precede
one revised .2derivation. No .3/.4/module retry/capture/VM/push action.

Retained full build is /nix/var/nix/builds/nix-3866449-445769284/build; selected
module/inspection/log/30diff-object/filter evidence is in
.d5-release2-artifact.b17e2983/failed-build-evidence/ (116MiB). Outer log
fb2f7b73..., module0514ceee..., exact sympos mismatchf469dbc5...,
imports b8ec9223..., relocations02ee9e5f... . Use these existing artifacts;
do not repeat compilation, source probes or inventory to rediscover metadata.

Progress response release2-preflight-cwd: owner0's phase1 has NOT begun; the
only failed preflight ran current from workspace root and returned no session.
Root repeated canonical tracking-CWD current/roster/source reads successfully:
exact slug, retained owner0/write settings, cleanHb17e2983f. Message79a1297e
directs only owner0's own canonical-CWD preflight repeat, then original
release25ff2545 fresh graph/single watched .2build without another grant. No
graph/watcher/build existed to retry. Treat this as a corrected CWD mistake,
not missing binding or a reason for session/package repair. The earlier lock
incident is independently resolved and does not gate this producer package.

Original report-command lock dependency is RESOLVED by independent process/lock
read: PID3527591 is now absent and owns zero locks. Root did not signal it,
feed EOF or replay its report. The original lost tool handle's CLI exit code
and join were not recovered; do not fabricate them. Its successful same-ID
delivery remains authoritative. The root approval prompt to interrupt that
exact process is obsolete and must not be used against a reused PID. No session
lifecycle action occurred. Owner0 current D5 checkpointd18d4b6e requests only
original operation status/handle/activity at a safe boundary, no relaunch or
additional build. Release25ff2545 remains the sole .2 build/inspection authority.

Control-plane reconciliation: original architect report command PID3527591,
startTicks172419469, still owns shared transition.lock fd5 and waits on PTY
stdin. Own architect transcript proves report73a0f435 was subsequently delivered
by a successful same-ID non-TTY call (exit0, turn01a1f59f-89ea-7382-b89c-e75a5e9521fb),
and root consumed it. First tty call fed text+oneCtrl-D without newline, flushing
canonical input without ending bounded STDIN.read; its wrapper returned without
retaining/joining the live child. Original exec handle is not exposed in the
retained command projection. No replay/signal/forced terminal/lock/lifecycle
action was performed. A bounded owner-reconciliation assignment461d982c was
definitively refused by the CLI as another command changing this session; no
delivery is claimed. D5 release25ff2545 remains separate, with no new build
status inferred from this read-only diagnosis. Original command is unresolved;
normal-handle EOF is preferred if recovered, otherwise consequential recovery
requires exact authorization. Keep the session open and preserve ownership.

SOURCE REVIEW GATE SATISFIED; Important R1 CLOSED. Root completed step9 direct
committed-fix and receipt inspection at clean
Hb17e2983f129646b99624f176b7fb850c05ce6ce/tree4832567b76dd396089d7f0f520f2be676e66d2c7.
Final3-profile positives/10refusals and manifest29ef7716 verify; evidence3f2cdc73.
All4producer metadata/input/drv/out tuples and normalized plan/matrix match the
independently reviewed source. Only head/tree provenance changes. No new
classifier/normal-suite input, so324-row inventory is not repeated. Review.md
records exact supplement; full-review rerun would be redundant for this direct
requested fix. Owner3 accepted/retains fixes, no active package.

D5 ARTIFACT phase1 RELEASED to owner0 under25ff2545-f1f6-4887-96a8-e304d7625ea5,
subject to fresh sole-capacity/binding/access and final-H/input/dry-graph checks.
Build ONLY exact .2drv8akqi6... ->4d1q7..., retain log/failed-build boundary and
explicit result root, fresh Luna/low watcher/one owned handle. Normal producer
original/patched/reference/module work is authorized; a separate unexpected
native/configured/unrelated kernel package is not. Estimated10-30min with10min
activity reassessment, no silence-based kill. Failure stops before retry/.3/.4.
Success must inspect61redirects plus helper/data/import/CRC/.klp/framework and
do_wait/BPF/bridge/Ceph/extack obligations. No .3/.4 build, physical capture,
prebuild, VM/CI, actual TCP workload, source/index edit, push/integration/
deployment/lifecycle action is released.

R1 mutation window7b1d3cca COMPLETE and RELEASED. Root verified clean final
Hb17e2983f129646b99624f176b7fb850c05ce6ce/tree4832567b76dd396089d7f0f520f2be676e66d2c7,
parent48e95088b5d49006dddc144ac33a85a0cd5f4e97 unchanged. Backup
2026-11-19-livepatch-backport-process-r1-pre-amend retains exact d5fb08e77.
First9commit objects unchanged, final reqsk owner amended with exact3-path
+207/-16; committed page/helper/validator hashes equal the checked candidate.
No payload/catalog/input/thin-wrapper change or extra/fixup boundary. Declared
full Overcommit RuboCop/Nixfmt and commit-msg hooks passed without bypass.
Owner3 now executes only authorized read-only final-H topology/fixture receipts;
no source/index/history ownership remains. Root step9 committed diff inspection
is positive, but R1 stays open pending the final source-bound receipt. Artifacts
and runtime remain held.

R1 three-file candidate ACCEPTED for the short exclusive main index/amend
window7b1d3cca-b4db-4cbc-9b76-676dd014d3a7 owned by implementer3. Root inspected
the complete helper/validator/page diff and evidenceffa83e6c..., confirming
exact+207/-16, deterministic assignment, source-isolated8/0 family deltas,
atomic complete-iteration/count binding, strict two-family validator and exact
main prose. All focused3-profile positives and missing/zero/failure/count,
identity/order/cleanup/noise negatives pass. Wrapper content/modes unchanged.
Owner's fresh sole capacity/binding/access is confirmed. No actual TCP/VM test
or producer was run; stopped broad-shell attempt is diagnostic only.

Progress response reqsk-oracle-path-observation: candidate fixes the finding
within the reviewed boundary. Fold into the existing unpublished final reqsk
logical commit with declared hooks, retain backup, release window at clean H,
then refresh only source-bound topology/focused receipts. Root will inspect the
committed fix under mandatory-review step9; no redundant full reviewer rerun.
Finding stays open until that final receipt is accepted. All artifacts/runtime
remain held.

R1 design is ACCEPTED at40401324ce2d34a2bf4260196e863dc7b99b34dc39060569c4ffc28c196366d1.
Root read the sufficient brief and released owner3's complete three-file fix
package0d1beeba-b9d6-45d4-a24e-c138f2f964fd, subject to fresh sole-capacity and
identity/roster/access confirmation before editing. Only shared .3 helper,
shared validator and target page; root exact prose supplied. No index/commit
window yet. Architect routine clarification only after accepted design.

Progress response reqsk-oracle-path-observation: uncertainty is resolved and
implementation released. Only primary listens while8 deferred clients connect;
successor then listens and primary closes. Before payload, each serial IPv4/IPv6
netns window must show success+8/failure0. This source-isolated reqsk timer
migration/rearm signal replaces the unsupported timerExpiry claim. Atomic
complete-iteration evidence and strict count/arithmetic/namespace validation
plus missing/zero/failure/count-mismatch negatives are required. Review finding
remains open until focused correction/check acceptance; artifact phase held.

Independent complete-branch source/history review COMPLETE with one Important
R1 finding, accepted for correction. No Blocking or Advisory findings. Reviewer0
saved Daybreak/xhigh/read_only covered all4 lanes/all10 commits at d5fb08e77;
payload source fidelity, CI proportionality, public framework consumers,
documentation placement/preservation, history/update streams and no-migrations
conclusions are otherwise positive. Full report/lead disposition appended to
[review.md](review.md). Physical qualification may not use the current reqsk
helper: traffic can succeed while migration/timer marker claims are unproven.

Progress response reqsk-oracle-path-observation: FIX before artifact/long
campaigns, not a waiver. Architect0's bounded R1 brief423362bb is executing in
design.md: deterministic/measured migration, genuinely observable timer evidence
or truthful claim narrowing, positive receipts and zero-evidence refusal,
ordinary operation and bounded cleanup. Intended source owner is implementer3
(retained D4b), after capacity/sufficient brief; no app edit window yet. D5
producer/artifact and all runtime/push/integration/lifecycle actions stay held.
Use focused remediation checks and step9 inspection rather than a full review
rerun unless a new consequential design/contract requires affected lanes.

E2 FINAL QUICK CHECKS ACCEPTED; independent complete-branch source review is
EXECUTING. Root verified final manifest17d19f945be0baed41c2ba3dfc85f13599f57fed59071d6b144fe76c6b5bd8e5
and evidencee8f0de5301e3189c9f963d6bff19244a8a4fa4dde2649a894ef4ead530827678.
CleanHd5fb08e77/tree37cafe15 remains exact. Final plan/public shapes and all4
producer tuples match accepted inputs; ordinary inventory closes324=311+13 and
normal selection is unchanged. Normal reference is stable6.12.118/no selected
modules, so target6.12.113 correctly needs its affected ordinary row. Full
metadata took464s; admitted synthetic focused checks158s, all33 manager cases
pass. Representative ordinary graph is inspected only, no prebuild. Root ran
strict MkDocs1.6.1 at H: exit0/1.24s, three existing informational nav notices.

Review packet80d6d6210cb56e678e410aa16300ee7c156573f2bfd8d5ac592503fa751b3823
now binds complete52eb4de0..d5fb08e7 series/diff (230paths,+17035/-2023), source
authorities, user simplification decisions, public consumers, history/migrations,
docs routing and actual check/runtime limits. Reviewer0 is assigned under
4f75f12e-ed49-40d8-832b-374dd57c5f8a with saved gpt-daybreak-blue-latest/xhigh,
read_only; HIGH risk and all4 lanes. No fallback/settings change. Source review
does not waive later module/artifact inspection. Owner1 retains E2 review fixes;
owner0 D5 actual producer realization remains held. No push, physical capture,
prebuild, VM/CI, integration, deployment or lifecycle action is released.

E2 source/history window04c61358 is COMPLETE and RELEASED. Root verified clean
HEADd5fb08e773024abd32cd5d98581c3b2cc47744fb and exact tree
37cafe158a84cce65da8285657d8c31a58e6479b, matching the temporary checked candidate
803372f39a6dc4106a727230f4127c822eb21901. H2->final is exactly21 paths,
2588insertions/2997deletions (409 fewer lines). Published f44 is unchanged;
the dated pre-e2-fold backup retains exact H2. Logical CI owner3b7793738 presents
the simplified design, followed by content-equivalent assembly48e95088b and
reqskd5fb08e77. No lock/native pin/payload/descriptor/oracle/migration changed.
Declared full pre-commit and commit-msg hooks passed; pre-commit took191s.
Source/index are clean; no rebase state or push. Owner1 retains only the assigned
read-only final-H topology/inventory/graph/focused cells now, with no mutation
window. Source acceptance is not final quick-check, review or runtime acceptance.

E2's21-path checked candidate is accepted for the short main source/index/history
window04c61358-d04e-4576-8080-122af305b215, owned exclusively by implementer1.
Root verified H2, empty index, exact11 modified+10new file boundary, applied main
prose and evidence SHAda9830492cce690fcbab6f95ac4f264a174ccb47051b7080dc18504db9506b3b.
Focused selector/regression/qualification roots now pass; qualification took161s
and its1815-path graph contains no target kernel/kpatch/producer. Closure shell
test passes directly; its ShellCheck warning tuples remain baseline-identical.
The owner will back up H2, commit with declared hooks and fold the simplified
design into the unpublished logical E1 owner, preserving f44 and the checked
candidate tree. No obsolete add/remove or fixup boundary should remain.

The owner must release the mutation window at clean finalH before the read-only
topology, actual-plan NON_ARTIFACT fixture, one324-row inventory, normal selection
comparison, representative dry graph and final focused checks. Expected closed
inventory is311eligible+13excluded if selection is unchanged. Keep the exact
locked input rooted and stop unexpected kernel/producer realization. Actual
producer/capture/prebuild/VM/CI/push/integration/lifecycle actions remain held.
Final independent review has not started.

The user explicitly approved proceeding with the simpler CI and modular flake
shape ("ok, proceed", then "proceed" after an interrupted turn). Identity,
markers and retained roster were reverified; main was clean at source baseline
H2 `481a76bc47345f34194ee8a4e5029c19eaf665b8`, tree
`a57beca1c8949501955b4471f61df19c69d2d4ef`. Prior root tool calls were terminal
and no uncertain root Git mutation exists. The source is now released for E2
edits, so H2 is a baseline rather than a claim about later worktree bytes.
No OS push/integration/deployment/lifecycle action is authorized.

E2 sufficient brief is accepted in [design.md](design.md), SHA-256
`d2f44b367304dd27e065a0ed164e444651b21197ce85a4c6893aad9802dd2e17`.
Owner1 has the complete implementation package0e40e3f4 after fresh sole-capacity
preflight. Scope includes the whole flake split, removal of the duplicate E1
ci.yml pipeline, one shared standalone plan/capture and ordinary consumer,
small normal-CI successful-autoload readiness, component-local reduced checks,
ordinary-coverage tuple evaluator, settled legacy constructor labels and
process documentation. Owner4/architect0 provide routine clarification only;
no concurrent flake/test edits. No staging/history/commit window is granted
yet; first make source/equivalence/prose/checks reviewable for short windows.

E2 milestone1 mechanical split is accepted: root flake32 lines, explicit-root
composition across outputs/tests/packages/dev-shells/checks files, all7 Nix
files parse and public attr/function shapes match. Retained controlled snapshots
are `.e2-flake-split-eval.VUmwMu/`; shape.diff and producers.diff are empty.
All4 producer drv/out pairs are exact; representative tools/runner shells/
non-livepatch check/selector/regression identities also match. CI toplevel/QEMU
transitive source-root paths and the qualification check's whole-source input/
command reference change with the candidate source content. Root inspected
these scoped drift records; they do not imply runtime/artifact equality or
reuse of changed check results. Evaluations took136s and109s respectively,
with terminal watcher/process accounting. Ambient formatter absence is solved
by the already-declared direct pinned nixfmt1.5 path, no shell realization.

E2's next source milestone is reviewable and uncommitted. The duplicate ordinary
pipeline is removed from ci.yml; only the two split-flake trigger additions remain
relative to its original two-job role. The standalone workflow shares one capture
between dedicated qualification and a conditional ordinary consumer. Root checked
the readiness module and exact tuple comparator. The flake entry point is32 lines,
its livepatch check wrapper52, and the component checks466+360 lines instead of
the1615-line inline block. Duplicate capture/audit fixtures and source greps are
removed. Owner1 reports about440 fewer total source lines including new files.
Syntax/YAML/actionlint and check-derivation evaluation pass within their reported
scope; runtime behavior is still unverified.

Root applied the main writing/fidelity pass to the settled process subsection and
sent exact final prose to owner1 in message84df5f02-4751-4742-90a8-ea3d896d8d94.
It preserves optional normal CI lanes, per-machine readiness, one capture,
selected-set identity and manual self-containment. A coverage match does not claim
that the independent normal CI result has passed. Owner1 continues targeted
metadata/readiness, selector/coverage fixtures, dry graph and bounded synthetic
checks under the existing package. No staging/history/commit window is granted.

Next E2 check milestone: targeted metadata passes for cgroups, stronger-kernel
rtnl, ZFS and both legacy generations; selector and focused regression roots pass.
The reduced qualification root passes its reused33-test manager suite but stops
at the old four-job workflow expectation. Root verified a related product defect:
the affected consumer passes an unsupported scratch-workspace job kind. Message
cba79238-8190-40c6-9123-1ac0e611b1f3 directs reuse of the existing results kind,
leaving ci-workspace.sh unchanged, and extends owner1 only to the existing
verify-capture.sh interface test. Five managed jobs and two test-state consumers
must be checked with exact wiring. Rerun only the failed qualification root before
continuing; broader inventory/graph remains pending. Private fixture corrections
retain production root-owned0400 readiness markers; their failures are retained
as diagnostics. No source is staged or committed and no artifact/VM ran.

The supported workspace-kind correction and verify-capture interface now pass
directly, along with shell/workflow syntax and lint. The qualification root's
next failure is the closed trigger list in ci-tool-closure.sh: it lacks the
already-settled split-flake, regression config and legacy-constructor paths.
Root compared actual and expected lists and granted only that list extension
to owner1 in messagef5a43056-b929-405c-b9a6-d3cb4638c365. Inspect remaining static
interface expectations first, run the corrected shell test directly, then rerun
the failed root. Existing negative trigger and closure assertions stay intact;
no new workflow scope or test harness is approved. No commit window yet.

Direct closure preflight exposed four further counts for the same settled
five-job/two-state-consumer workflow. Root verified them and extended the existing
two shell-test interface synchronization in messagea927025a-d629-4daf-84be-decbce1d1bb7:
setup name/command4->5 and state prepare/cleanup1->2, preserving exact profile
and affected state checks. Repeated permission for directly caused mechanical
counts within these two files is unnecessary; new contracts still escalate.
ShellCheck0.11 returns the same baseline SC2053/twoSC2034 warning tuples and
status1, with zero new warning delta, not a clean lint pass. No broader check or
qualification retry occurred before this correction.

The accepted simpler behavior keeps normal ci.yml in its original role. The
existing standalone livepatch workflow discovers/captures once and fans out to
dedicated qualification and ordinary regression only for uncovered targets.
An exact normal-policy target/member/module tuple reuses ordinary CI with a
small readiness assertion that expected automatic loading succeeded. Versions
alone do not prove identity; no cross-workflow scheduler/status wait/artifact
transfer is added. Different-target ordinary consumers retain exact capture,
per-boot gate and truthful eligibility. Full normal selection, optional lanes,
manual target behavior and dedicated native/intermediate/reverse/oracle
coverage remain. Same-target ordinary workload duplication is removed.

H2 full metadata evaluation succeeded in220s (JSON9c1289c9), with provisional
324 rows:311eligible+11excluded+2legacy-framework-unclassified. The existing
upgrade constructor's explicit labels close that known gap without a global
null fallback, name allow-list or transition change. Existing output is retained
for diagnosis; do not rerun a full inventory to rediscover it. Targeted normal,
stronger-kernel and ZFS target/autoload proofs remain accepted within their
recorded candidate scope. Final new-head topology, inventory, graph and
reduced focused checks remain required after E2 source is complete.

Owner0's independent D5 phase0 evidence is available in
[d5-assembly-evidence.md](d5-assembly-evidence.md), SHA-256
`3eabf48331c4b8b8564af6421f18edbd291262e1567946dc2a927b20cfee623c`.
It binds immutable H2 producers. Dry graph exited0 in16.3s:14 small/generated/
producer builds and17 small downloads, no native/unrelated kernel derivation.
Release1 exists/rooted; releases2–4 are not realized. Exact input roles/validity
and later release2 build+inspection brief are recorded. Actual compilation,
module realization/capture/VM/CI remains held; any future release revalidates
new-head producer identity and fresh graph. Owner0 must use immutable inputs,
not changing main source, during E2. One watcher slot; no duplicate operations.

Progress response e1-ci-flake-complexity: continue the reduced design. Concrete
source now removes the duplicate ci.yml pipeline, shares capture, and reduces the
inline checks as well as splitting the flake. The initial shape/producer identity
proof remains accepted. This resolves the architectural-growth concern at source
level; focused behavior checks and final independent scope review remain open.
Input-rooting concern is resolved; keep the exact Nix-managed root throughout
bounded checks.

Approved36-CVE/4-prerequisite scope, frozen research, staged source and complete
38-payload replay remain unchanged. Preserve qualified `.1` depth1, lifetime
`.3` before lookup`.4`, newest-first reversal, pivot in-flight limit,99298
pre-existing-state condition and all recovery/refusal contracts. Final
independent whole-branch/history review follows committed intended changes and
quick checks, before long campaigns. Development-short/release selection need
separate fresh captures. Session remains active/open with saved settings.

- [x] Publish guide; preserve approved scope and complete staged kernel source.
- [x] Resolve source/closure findings and consolidate existing history.
- [x] Diagnose real metadata paths and settle simpler shared-workflow design.
- [x] User approved modular flake and conditional standalone CI implementation.
- [x] Complete E2 source/equivalence/prose, logical commits and final quick checks.
- [x] Complete independent source review and resolve Important R1 by focused
      committed-fix inspection/evidence under step9.
- [x] Accept fresh .1, .2, .3 and .4 producer/structured artifact inspection.
- [x] Reconcile the complete old-lock stack and select staging baseline.
- [ ] Prove rebase equivalence and current-lock producer input identities;
      rebuild and inspect only changed or unproven realizations.
- [ ] Reconcile source status, capture the final stack and run runtime gates.
- [ ] Publish reviewed heads, capture and run CI/qualification phases.
- [ ] Integrate/deploy only with separately explicit authorization.

## Authorization and settled boundaries

User approved proceeding with the layered proposal: **"ok, proceed"**.
This authorizes guide implementation and standalone candidate research. It does
not approve a fix list, vpsadminos/staging integration, deployment, advisory
preparation/publication or email. Preserve the user corrections:

- Livepatch creation and advisory reporting share selection principles and may
  reuse source evidence, but each works independently.
- Permanent livepatch instructions belong directly in vpsadminos.
- Security-range preparation is a separate optional layer over the existing
  generic livepatch process. Existing template and direct exact-fix path remain.

Accepted [design.md](design.md) records source grounding and future packages.
No new engine, registry, schema or separate skill was introduced.

## Package status and ownership

| Package / deliverable | Owner | Acceptance/dependency | Status | Known transition |
| --- | --- | --- | --- | --- |
| A/A2: investigation and layered design | architect0 | Source-grounded guide/handoff, independent consumers and parameterization | Accepted | 2026-11-18; A assigned ~10:54 UTC, accepted ~11:06 UTC; A2 exact times not recorded |
| B: initial guide and navigation pointers | implementer0 | Three-file boundary; hooks/strict docs/links; committed evidence and review fixes | Accepted prior head; extended by B2 | Committed, reviewed, amended and final CI passed 2026-11-18 |
| A3: addressed-issue coverage design brief | architect0 | Existing target/template fields, durable first-fix lookup and content/status separation | Accepted | Brief settled and released 2026-11-18 |
| B2: coverage documentation requirement and template extension | implementer0 | Sufficient A3 brief; new doc-only checks/commit/review/CI | Accepted; ready, awaiting merge approval | Committed/published 2026-11-18 |
| C: first master candidate packet | implementer1 | Frozen source census, core27, count closure, peer integration and exact approval groups | Accepted; BASE-33 approved in context | r1 preserved byte-identically |
| C-BPF: 39 exact BPF/XDP rows | implementer2 | Frozen input and exact IDs; source/config/prerequisites/suitability, no builds | Accepted for integration | Released after path/target milestone;39/39 checkpoint received |
| C-storage: 22 exact storage-protocol rows | implementer3 | NFS/CIFS/Ceph/Lockd, .1 overlap and precise authority scope | Accepted for integration | Completed and namespace/capability clarification accepted 2026-11-18 |
| C-network: 30 exact network rows | implementer4 | Source privilege/interface prerequisites, dependencies and preliminary suitability | Accepted for integration | Completed2026-11-18 |
| B3: evidence-based suitability paragraph | implementer0 | Nine-line guide delta; docs/hooks/publication evidence | Accepted implementation; CI passed; included in eventual final review | Published805b72da5; mutation window released |
| D0: focused99288 feasibility and implementation brief | implementer4 / architect0 | Exact ref ownership,99270 prerequisite, mixed generation/reverse protocol, supported additive mechanics | Accepted | Focused result and sufficient design received2026-11-18 |
| C2/C3: corrected selection records | implementer1 | Preserve r1/r2, exact35 approved scope, counts and immutable sources | C2/C3 accepted; r3 digest1620a828 after narrow arithmetic correction | r2 digest28d9e1bd preserved before r3 |
| D1:13 core fixes | implementer0 | Accepted D0; exact source/adaptation, descriptors/payloads/oracles, quick checks/evidence | Accepted local commitfdae607; Linux source2904ad84 published | Assigned2026-11-18; exact dispatch time not recorded; capacity confirmed |
| D2:4 BPF fixes +3 exact prerequisites | implementer1 | C2 reported; accepted D0; exact union/provenance, descriptors/oracles | Accepted domain commit51bb578; local/unpushed; window released | Assigned2026-11-18; exact dispatch time not recorded |
| D3:6 storage fixes | implementer2 | Accepted D0; profile limits, source/payload/oracle closure | Accepted domain commit a172016; local/unpushed; window released | Assigned2026-11-18; exact dispatch time not recorded |
| D4:10 network-base fixes | implementer3 | Accepted D0; excludes SCTP and reqsk pair; shared CB transitions assessed | Accepted amended local8373ad23;99298 active-state handoff accepted | Assigned2026-11-18; exact dispatch time not recorded; capacity confirmed |
| D7: inherited .1 NFS oracle stack compatibility | implementer4; architect0 brief | Supplied captured-stack contract; no producer change; preserve .1 behavior | Accepted local d0633e1; focused checks and durable evidence complete | Sufficient brief712116d1 accepted; no index window yet |
| D5: central .2 assembly / artifact inspection | implementer0 retains fixes | H744f7da3 exact producer exited0; full61/359/7/CRC/helper/data inspection accepted | ACCEPTED and PARKED; no process/window | d5 evidence444cc245; installed module2904a090, closure matches; runtime remains pending |
| D18: emitted closure and debug-only filter admission | implementer0 retains review fixes | Clean H744f7da3; exact31-path correction, checks and all4 affected review lanes PASS | ACCEPTED; mutation window released, no open findings | review.md; fixed52eb base and later upstream-lock compatibility limit retained |
| D8: actual-catalog qualification check expectations/fixture | implementer4 | D7 complete; bounded flake.nix actual sections only | Accepted local93b226b; aggregate exit0, hooks and exact commit verified; window released | Frozen flake0626673a/snapshotbzdr0s3, evidence3faee0de; no running process |
| D4b:99270/99288 staged payloads | implementer3 | Exact99270 approved; accepted D0 and settled metadata/split brief b14c3c9a | Accepted corrected isolated de6722fc; payloads/source unchanged; window released | Main-worktree .3/.4 shared paths reserved for later D6 |
| D9: supplied-stack .2 oracle compatibility | implementer2 | Accepted D3; capacity/identity confirmed; existing nine shared helper/validator files only | Accepted localbe850f6; 9paths/hooks verified; index window released | 33entrypoints/66positives/25refusals; final evidencecff90c64 |
| D10:99249/99244 prerequisite implementation | implementer2; architect0 finding | Approved exact sources; faithful localization, empty-flag CDO and stronger operation checks | Accepted commit e870e7e3, exact10paths; datedLinux7d8430b published, window released | Final evidence2c2bfe4f; jump-table/KLP and full module/runtime gates remain; owner retains review fixes |
| D6: request-socket assembly and artifacts | implementer4 parked, fixes retained | .3 accepted5/13/2; .4 accepted2/2/1 at886666660 | COMPLETE artifact execution; no process or mutation window | d6 evidence0acc8ff1; capture/runtime remain central |
| D6 post-D10 source rebase | implementer4 | Accepted main2c34e4ce, isolated540c2fee/37f7fc06, brief95370491 and writing passe39713bd | RESUMED84524bd0 source-only | Finish target-page/checks/isolated commits; main transfer/artifact/runtime held |
| D5: current-builder release-1 artifact | implementer0 retains fixes | Exact39-input/six-derivation graph; original exec11541 exited0 | ACCEPTED full3/9/1/39CRC and native/helper/data inspection; operation parked | d5 evidence2c89948f; .d5-release1-artifact.886666660.EFY6xs |
| D5: complete four-artifact reconciliation | implementer0 parked, fixes retained | Four ordered immutable outputs,71 disjoint redirects, exact catalog/input binding | ACCEPTED read-only packet cfa7355b | d5 evidence90ad2f5b; old-lock authority preserved |
| Capture/qualification baseline sequence | architect0 parked, clarification retained | All4 artifacts; exact305 lock update | COMPLETE/ACCEPTED rebase-before-capture brief324b29fd | design.md; no new product approval or rollout authority |
| Current-staging rebase/input comparison | implementer0 parked, fixes retained | Main f37451a:12/12 equivalent; upstream lock is sole tree delta; all4 full producer inputs/requisites identical | ACCEPTED; window8d176247 released; zero rebuilds | d5 evidencec4dc61f6; current-lock capture/ordinary qualification pending |
| Final artifact-status page | implementer0 parked, fixes retained | Root exact prose; one page; all4 producer identities unchanged | ACCEPTED clean72aa80b9; window5bc3216a released | d5 evidence37e39cc0; next General affected docs/history review |
| Final status review | reviewer0 completed, retained | General at72aa; complete12-series/history passes | One Important stale source-review phrase; narrow step9 correction accepted | review.md; other findings none |
| Current-lock E2 quick checks | implementer1, fixes retained | H72aa inventory/reference/graph PASS; final abc qualification PASS, 33 manager tests | ACCEPTED and PARKED; no process | e1 evidence6f970972; exact prior-input reuse |
| Development-short publication | implementer0, fixes retained | Exact staging305/featuref44 lease and post-push abc equality | ACCEPTED and PARKED | D5 evidence295ab1ad; four automatic runs recorded |
| E2 push-range retrieval | implementer1, fixes retained | Actual Git cases, final check and all four review lanes PASS at5c2bf6be | ACCEPTED and PARKED; no window/process | e1 evidencea9a1645b; review2b6566e1 |
| Revised development publication | implementer0, fixes retained | Accepted5c2bf6be; exact lease/remote equality | ACCEPTED and PARKED,9f0bb175 | D5 evidence14584f07; automatic runs accounted |
| E3 cross-runner captured-store handoff | implementation/review/capture owners accepted and parked | Reviewed0091e151; exact signed-cache copy/retention/public proof | Actual4-module/119-path capture proof and ordinary admission accepted | Campaign terminal:12 dedicated successes,1 failure,71 cancelled; ordinary preparation failed |
| E2 ordinary CI failure diagnosis | implementer1 | Exact0091 run44889191328; retained logs/artifacts | ACCEPTED7b9c04e6; preparation failed before any VM, compiler localization remains uncertain | e1 evidence14d18496; no runtime regression established |
| E2 focused sysinfo dependency diagnosis | implementer1 | Frozen0091/lockc014; exact CI dependency rooted,1019-path toolchain graph admitted | COMPLETE/ACCEPTED8f61e5c4; both fresh source builds PASS,734s+784s | e1 evidencea3ba41b1; compiler hypothesis weakened, historical runner cause unresolved |
| E2 ordinary failure evidence recovery | implementer1 | Exact manual artifact14703853606 and prior failed logs | COMPLETE/ACCEPTED5218c35a; manual eligibility mismatch proved; normal6.18 selftest succeeds | e1 evidence6943a184; two causes remain distinct |
| Affected selftest eligibility brief | architect0 | Manual causal artifact and owning6.18 test contract | COMPLETE/ACCEPTEDed3b12b7, brief80be1e73 | One owning-test forced unstable kernel; classifier unchanged |
| Affected selftest owning-kernel correction | implementer4 | Accepted brief80be1e73; candidate bytes now combined atd74 | COMPLETE/ACCEPTED4688173d; no process held | Final324=310+14/97affected/110normal PASS; review24293a7d follows |
| Original ordinary-prebuild failure recovery | implementer1 parked, clarification retained | Exact0091/run44889191328/job136806094159 on runner3 | COMPLETE/ACCEPTED7ca24df9; daemon log-finalization quota crash recovered | e1 evidencee3806a35; no TestRunner fix, headroom prerequisite before next broad CI |
| Dedicated BPF atomic-fetch failure diagnosis | architect0 | Exact0091/run44889580909/job136818267701, retained artifact14705286261 and source reads | COMPLETE/ACCEPTED2aa3e65a; source-proven test-run framing defect | Sufficient one-file brief56db56f5; clarification retained |
| Shared BPF oracle framing correction | implementer0 | Accepted brief56db56f5; isolated0091 worktree, one helper path | COMPLETE/ACCEPTEDad86feca atd615c839; four helpers/33-manager check PASS | One-file semantic checks and producer identities exact; no runtime evidence |
| Combined two-fix assembly and main handoff | implementer0 | Acceptedd615 BPF and a7e0 selftest candidates | COMPLETE/ACCEPTED; mutation and utility released | Final identity/component and owner4 inventory PASS; review24293a7d active |
| Combined BPF/selftest affected review | reviewer0 saved Daybreak/xhigh/read_only | Clean d74, both quick packets PASS; HIGH/all4 lanes and complete12-series | COMPLETE/ACCEPTED24293a7d; no findings | Reporta4d09cd9; focused runtime separately released |
| Focused AMD BPF runtime discriminator | implementer0 | Review PASS; frozen d74; exact capture verified; ZFS/modules valid | PARKED4bec748e/83a9171c; terminal admission-guard failure, no VM | Preserve receipts; correct generated-metadata predicate only when selection permits resumption |
| Selection rules and revised audit design | architect0 | User narrowed to vulnerabilities only; supported container/KVM criteria retained | ACCEPTED/PARKEDc0462f94, SHA67046934; ordinary-bug design superseded | One-file security-guide change; shared advisory policy already correct |
| Corrected selection guide | implementer0, fixes retained | Accepted narrowed brief and root-written prose; both routers exact d74 | COMPLETE/ACCEPTED c15a03f1; window released | One guide45+/4-, strict docs/hooks PASS; package-b evidence6e5f53ed |
| Corrected guide affected review | reviewer0 retained Daybreak/xhigh/read_only | Committed c15; HIGH General/Scope/Risk plus complete history | COMPLETE/ACCEPTED11b26ee3; no findings | Reporte2c1c2ab; semantic selection audit remains open |
| Stable-commit and non-CVE universe reconciliation | implementer1 | Original3321 stable commits,730-CVE join, exact1dfea target | ACCEPTED/PARKEDc1f8ad6f | candidates-universe-reaudit.md SHA586f9ab1; final universe d2c55b34, vulnerability-only boundary |
| Core/memory/security, misc and build/config vulnerability audit | implementer1, fixes retained | Final ledger;64 joined rows plus6 routed signals; x86_64 AMD/Intel only | COMPLETE/ACCEPTED/PARKED cff245f6; narrow correction verified | 5 include/25 conditional/8 native/26 exclude; exact target citations and retained artifact proof |
| Virtualization source reaudit | implementer4, correction ownership retained | 25 joined +89 unjoined; x86_64 AMD/Intel | COMPLETE/ACCEPTED/PARKED e4170c99; summary alignment verified | 17 target groups/8 arch exclusions;19 no-CNA groups target-present,14 source-proven/5 signals, no payload approval |
| Network/BPF vulnerability reaudit | implementer3, correction ownership retained | Final ledger;229 joined +404 unjoined; corrected security-only scope | COMPLETE/ACCEPTED/PARKED8ce6678c; RDS reference corrected, two concrete defers retained | All four source continuations complete; one canonical current table, no source approval |
| Network correction group and remaining audit brief | architect0, clarification retained | Delivered network packet, exact 99283 correction and 100 unresolved CVEs | COMPLETE/ACCEPTED/PARKED61018716; membership receipt13bb39ab verified | design.md; 34/15/20/31 sequential packages and five target proofs, no source approval |
| Network deferred hardware/vendor driver continuation | implementer3, correction ownership retained | Accepted design61018716; exact34 membership verified | ACCEPTED/PARKED; architect correction95ddfe68 reconciled in328997ff | 13 candidate/8 conditional/3 native/9 exclude/1 defer; single canonical table |
| mlx5 publication x86 applicability | architect0, clarification retained | Exact72341 plain accesses and release/acquire correction | COMPLETE/ACCEPTED/PARKED45639ae6; no positive x86 exclusion | Relevant conditional-device exposure, defer/unassessed; exact compiler/object gap preserved, no build |
| Network deferred virtual/generic-device continuation | implementer3, correction ownership retained | Frozen15 membership and prior packet; other180 decisions preserved | COMPLETE/ACCEPTED/PARKEDbb155ad8; SHA328997ff | 9 candidate/1 conditional/4 native/1 exclude; team64190->99027 order and canonical-table correction |
| Network deferred control/datapath/BPF continuation | implementer3, correction ownership retained | Frozen20 membership; other209 decisions preserved | COMPLETE/ACCEPTED/PARKED142f4559; SHA2f183194 | 9 candidate/7 conditional/4 native; source-specific state/adaptation gaps, no runtime action |
| Network deferred protocol/transport continuation | implementer3, correction ownership retained | Frozen31 membership; other198 decisions preserved | COMPLETE/ACCEPTED/PARKEDfc81d4e8; SHAea6fb16f | 21 candidate/6 conditional/3 native/1 defer;93105 reverted/no effective interval source |
| Revised master source-selection assembly | implementer1, correction ownership retained | Five accepted domain packets, frozen universe and exact36 approval | COMPLETE/ACCEPTED/PARKED8d582e7e atc518ba29; root verified730 appendix/source identities and final authorities/counts | selection-reaudit-proposal.md; corrected network authority8ce6678c; source selection pending, no execution released |
| Network RDS source-reference correction | implementer3 | Accepted protocol packet; exact RDS99212/99166 and independent CALIPSO99191 identities | ACCEPTEDc898cc44/PARKED; source order92143 ->074bb proven | Network packet8ce6678c; source receiptc909688d; unchanged counts/other227 rows; final digest sent to master owner1 |
| Approved KVM implementation brief | architect0, clarification ownership retained | Exact 11 approved sources/target, accepted virtualization analysis | COMPLETE/ACCEPTED/PARKED e399c0cf at d363e583 | .5/module/union and transition contracts settled; source-local units released; exact emitted closure and shared assembly remain |
| KVM existing-state contract | implementer4, correction ownership retained | Approved 99312/98863/68081/99176; target 1dfea/config 8336 | COMPLETE/ACCEPTED 06b52fc5 plus correction 14dc93cc at 8a95953b | Prior 93c88049 preserved; historical leak distinguished from safe forward transition; no runtime proof |
| K1 AMD source/payload unit | implementer0, correction ownership retained | Accepted source boundary and current workload policy; four AMD sources, exact target 1dfea | COMPLETE/ACCEPTED/PARKED e6e6cda5; app 471fe68c, Linux a872c1e2, both clean | Evidence 59e1da79; four canonical payloads, exact replay/union/hooks passed; no emitted/runtime claim |
| K3 Intel source/payload unit | implementer4, correction ownership retained | Accepted source boundary and current workload policy; 68081 then 99176 | COMPLETE/ACCEPTED/PARKED 87f1238a; app 59377c70, Linux f548c275, both clean | Evidence c1114c6d; two canonical payloads, replay/union/hooks passed; emitted closure, descriptors and runtime remain open |
| K2 common source/payload unit | implementer1 | Accepted five-source brief and exact c15/1dfea topics | COMPLETE/ACCEPTED 89073e9a app /95218588 Linux | Five canonical payloads, 462 lines; exact replay/source/hooks; no emitted closure claim |
| K4b combined affected-object discovery | implementer1, parked | Accepted source53caf067/8f296d19, header proof9d113d11, dispositioncaec3d4 and matrix5bedffcc | PARENTS ADMITTED; SUBSTANTIVE x86 CDO STOP | Exact saved env passed; `prepare_emulation_failure_exit` static-call disposition blocks all later CDOs; preserve current objects/parents |
| K4b x86 emulation static-call disposition | architect0, parked | Refusal log9c5f8bf3, reviewed source and current x86 ELF/static-call authority | COMPLETE/ACCEPTEDe3214cf8 | Fortify-rodata closure cause; one mandatory get_exit_info conversion; six functions/34 sites/15 keys; ordered x86-only gates |
| K4b x86 emulation source correction | implementer1, parked | Accepted designe3214cf8; clean reviewed Linux53caf067/app8f296d19 | COMPLETEbd84d586/76e2e701; review active | One x86.c call, canonical v3 payload, replay/checkpatch/hooks pass; no build/CDO |
| K4b x86 emulation affected review | reviewer0, parked | Committed bd84d586/76e2e701, complete histories and quick checks | COMPLETE4a66d2e8; one Important message finding | Source/architecture/scope/risk pass; no migrations/obsolete stream; permanent rationale step9 fix active |
| K4b x86 emulation review remediation | implementer1, parked | Report4a66d2e8; exact reviewed trees and canonical payload | COMPLETE29240d0b/ca5bcb47; finding CLOSED | Step9 tree/source-section/patch-ID/message/hooks pass; no reviewer rerun |
| K4b corrected x86 diagnostic | implementer1, fixes retained | Accepted source29240d0b/ca5bcb47, design225acbaa and closed review | COMPLETE/ACCEPTED R2 b6d752fa; R1 launcher stop preserved | Native identity restored; patched x86/kvm parent admitted; x86 CDO PASS 579e327f; remaining36 next |
| K4b remaining emitted closure | implementer1, parked | Accepted x86 R2, exact37 carriers/parents/tools and design sequence | STOP-FIRST82f81a13; regs PASS, SVM nested status1 | Receipt28957fea; D5ae99fc66; VMX/other33 unrun; all identities clean |
| K4b SVM emitted jump-label disposition | architect0, clarification retained | Exact SVM nested CDO refusal, current/native ELF/source and accepted key contract | COMPLETE/ACCEPTEDd7d49533; architect parked | Four-function closure; one local no-APIC key translation; broader conversion rejected |
| K4b SVM jump-label source correction | implementer1, parked | Accepted final designdaea3c09; one Linux call plus existing canonical payload | COMPLETE/REVIEW ACCEPTEDf0a00635/b2eaae5c; finding CLOSED | Step9 tree/source identity and hooks pass; D5dbc09c2b; ready for separately released SVM diagnostic |
| K4b SVM focused diagnostic | implementer1, parked | Reviewed f0a00635 source; exact native/current parents and accepted x86/regs outputs | COMPLETE/ACCEPTEDe88aed03 | SVM CDO0 output4c4ebd86; exact four-function closure; no module jump/operation static call; all identities terminal |
| K4b VMX focused CDO gate | implementer1, parked | Accepted current vmx/nested object/Intel parent and post-SVM manifests | SUBSTANTIVE STOP; CDO1/no output | Exactly17 `__kvm_is_using_evmcs` jumps in nested_vmx_enter_non_root_mode; no build/relink; design dependency2cfdd9a0 |
| K4b VMX eVMCS jump-label disposition | architect0, parked | Exact17-site CDO refusal plus retained source/object/relocations | COMPLETE/ACCEPTEDd7870024 | One vmx/nested source-local cached-key/accessor mapping; no shared header; exact17 operations closed |
| K4b VMX eVMCS source correction | implementer1, parked | Final design1d6866aa; clean Linux58e46427/app48922608 | COMPLETE/REVIEW ACCEPTED8af416a9 | Final 26+10 operation boundary, one consolidated payload; no findings; source-only checks pass |
| K4b VMX final focused diagnostic | implementer1, parked | Reviewed 58e46427/48922608; exact native/current manifests and accepted x86/regs/SVM outputs | COMPLETE/ACCEPTED; CDO0 output13180e78 | One-object/Intel-parent boundary; zero eVMCS jumps, exact three-function closure; local key encoded at kvm_intel sympos1; MMU/later rows held |
| K4b MMU focused CDO gate | implementer1, parked | Accepted VMX terminal authorities; exact native/current mmu.o and kvm parent | SUBSTANTIVE STOP; CDO1/no output | Exact kvm_mmu_page_fault cache_reg refusal; no build/relink/source/later row; design45a5591a active |
| K4b MMU cache_reg disposition | architect0, parked | Exact MMU refusal, retained source/object/relocations and pinned dispatch contract | COMPLETE/ACCEPTED80be6f42 | One mmu.c-local RIP read translation; no shared header; one-source-review-one-CDO terminal route |
| K4b MMU cache_reg source correction | implementer1, parked | Accepted design80be6f42; clean reviewed Linux58e46427/app48922608 | COMPLETE f3dedb08/a2643c6c; review active | One mmu.c-local hunk, canonical payload, replay/checkpatch/hooks pass; no build/CDO |
| K4b MMU cache_reg affected review | reviewer0, parked | Committed f3dedb08/a2643c6c, full histories and quick checks; high risk/all four lanes | COMPLETE/ACCEPTED; no findings | Source/transition/history/migrations/docs pass; emitted/runtime gates remain |
| K4b MMU corrected focused diagnostic | implementer1, parked | Reviewed f3dedb08/a2643c6c; exact native/current authorities and accepted x86/regs/SVM/VMX outputs | STOPPED BY USER before mutation | No driver/build/relink/CDO/watcher; all evidence preserved; full KVM set excluded from current release |
| K4b remaining special-section inventory | architect0, parked | Retained selected objects/source candidates only; no store search or CDO | COMPLETE/ACCEPTEDdaea3c09 | 34 rows/6 delta objects; 19 known KVM-owned sites; SVM-only edit, VMX/MMU remain fail-closed CDO gates |
| K4b native x86 identity recovery | architect0, clarification retained | Accepted/actual x86.o manifests, exact commands/parents and retained receipts | COMPLETE/ACCEPTED225acbaa; architect parked | Objcopy provenance closed; exact one-object reconstruction is the sole supported recovery |
| K4b indirect-thunk import authority | architect0, parked | Current all49 objects, reviewed15 x86 dispatch sites and frozen fb84/vmlinux authority | COMPLETE/ACCEPTED5bedffcc | Exact29 additions/zero removals and unchanged parent delta; emitted import proof remains CDO-owned |
| K4b extra rebuild and collateral-object disposition | architect0, parked | Exact R2 outputs/dependencies and preserved baselines | COMPLETE/ACCEPTEDcaec3d4 | Count-closed19 builds, normalized20 carriers/29 noncarriers; indirect deltas nonfunctional, emitted gate retained |
| K4b kpatch header diagnostic context | architect0, parked | Exact failed command, pinned header/wrapper and Kbuild include | COMPLETE/ACCEPTED4d7c67cd | Two pinned diagnostic headers, unchanged flags/source, effective-wrapper preflight before rebuild |
| K4b kpatch header effective-path preflight | implementer1 | Accepted4d7c67cd; exact failed partial state preserved | COMPLETE/ACCEPTED9d113d11 | All4 probes pass; manifest13d4891e unchanged; D5 981744e5; proof reused by R2 |
| K4b module static-call patchability | architect0 | Exact adapted refusal and complete retained37-carrier inventory | COMPLETE/ACCEPTEDb02a5ddb; parked | 33 candidate sites,15 CDO-confirmed; typed mandatory and NULL-safe optional contract |
| K4b consolidated module-dispatch source | implementer1, narrow fixes retained | Acceptedb02a5ddb; source-only release0bf7e613 | COMPLETE/ACCEPTED53caf067/8f296d19 | D5 21ce3bd6; one v2 owner, exact five-file scope, quick checks and independent review pass |
| K4b module-dispatch affected review | reviewer0, parked | Committed53caf067/8f296d19, quick checks; HIGH risk/all four lanes | COMPLETE/ACCEPTED e3efcb47; no findings | Complete history/migrations/documentation pass; emitted and runtime gates remain |
| K4b module static-key patchability | architect0 | Exact r5 CDO refusal, approved sources and pinned kpatch/target contracts | COMPLETE/ACCEPTED96e54e79; parked with clarification ownership | Four-file adaptation, exact predicate/request placement and import/invalidation boundaries |
| K4b static-key source and canonical payload | implementer1 | Accepted design96e54e79 and reviewer findingdf326bf0 | COMPLETE/ACCEPTED08a3ebc6/fca02364 after root step9 | D5e1804309; source unchanged, validation prose and canonical identity reconciled |
| K4b static-key mandatory affected review | reviewer0 | Committed source component and quick evidence; High risk/all four lanes | COMPLETE/PARKEDdf326bf0; Important finding CLOSED by root step9 | Technical review retained plus exact unchanged-source remediation; emitted/runtime gates remain |
| K4b native context and Kbuild route | architect0 | Exact producer/D6 setup, attempt5 config diff and target Makefiles | COMPLETE/ACCEPTED5bae695f | Exact config proved in attempt7; later host-tool preparation is the separate current clarification below |
| K4b host-tool build context | architect0 | Attempt7 stage1 success, exact wrapper/Makefiles and fixdep refusal | COMPLETE/ACCEPTED1c9807f4; architect parked | Root verified purity/build-root and objtool routes; stage1 receipt retained, asymmetric trees rejected for reuse |
| K4b pinned compiler plugin | architect0 | Attempt8 prepare success and explicit HOSTCXX overwrite | COMPLETE/ACCEPTEDe1dec5e2; architect parked | Supported external compiler-plugin interface; attempt8 tree reuse; freshness established by new receipts, not unequal hashes |
| K4b shared-object owning Makefile | architect0 | Canonical kvm-y ownership and ten wrong-context native commands | COMPLETE/ACCEPTED498d2ad6; architect parked | Lexical owner-member goal through normal Kbuild; execution proof delegated to owner1 without fresh preparation |
| K4b patched generated inputs | architect0 | Accepted native49/carriers37, exact first compiler failure and D6 replay contract | COMPLETE/ACCEPTED9d2d28a5; architect parked | Exact24 unchanged-generator headers; bounded transfer/equality proof; execution delegated to owner1 |
| K4b module parent-symbol authority | architect0 | Exact first CDO failure, modular config and pinned producer/CDO source | COMPLETE/ACCEPTED292cf642; architect parked | Original linked family parents, post-patched table, genuine Kbuild metadata and narrow three-module link boundary |
| K4b bounded modpost interface | architect0 | Native grouped stop without vmlinux.o; actual modules-only.symvers output | COMPLETE/ACCEPTED3a52d1ed; architect parked | Diagnostic warning mode plus complete independent import/CRC checks; full configured table is CDO input; generated tables remain separate |
| KVM follow-on implementation interfaces | architect0, clarification retained | Concrete smoke/tool and runner nesting limits | COMPLETE/ACCEPTED/PARKED correction dbd49303 at 6474d556 | Persistent KVM_RUN continuity only; ten IDs/13 rows, specialized source/ELF gates retained, no new harness |
| K4a shared KVM adapter/validator | implementer0, narrow fixes retained | Corrected interface6474d556; accepted K1 parent | COMPLETE/ACCEPTED f078ad7c after independent review | Three paths, actual adapter/validator and C compile checks; no-arg compatibility; runtime unproven |
| K4a final component review | reviewer0 | Committed f078ad7c, quick checks, complete topic series and K1 context | COMPLETE/ACCEPTED 7d84d5d1; no findings; reviewer parked | All four lanes and history pass; generic continuity only, no final .5 readiness claim |
| K4c thin KVM oracle interfaces | implementer0, narrow fixes retained | Accepted f078 shared interface and d6f5 design; isolated topic only | COMPLETE/ACCEPTED ee98cdf8; owner parked | Thirty paths/333 lines; ten oracle IDs/thirteen rows; checks and independent review pass; runtime unproven |
| K4c final component review | reviewer0 | Committed ee98cdf8; actual consumer checks and complete fifteen-commit history | COMPLETE/ACCEPTED 0f2ebc35; no findings; reviewer parked | All four lanes/history/documentation pass; no whole-stack readiness claim |
| Existing99283 follow-up and permanent process rule | implementer3, narrow review fixes retained | Approved ea913 after 4d39 and user workload rule | COMPLETE/ACCEPTED for review at b47511e1/tree bb152a2f; main window released | Five paths +65/-8; source/prose/hooks/check evidence and history/input comparison preserved |
| 99283 and process-rule final affected review | reviewer0 | Committed b47511e1, complete thirteen-commit history, exact check reuse | COMPLETE c4e0b75a; source/history pass; both documentation findings resolved at 5338a562 | Original independent report retained; root step-9 narrow-fix verification; no producer campaign |
| Target-page direct review remediation | implementer3, narrow fixes retained | Root-written prose; exact b475 predecessor; one target page only | COMPLETE/ACCEPTED 5338a562; main/history window released | Prospective protection and recovery, operator-owned quiescence, pending .2-.4 inspection, 39 payloads; strict docs/hooks and root assertions passed |
| 99283 qualification-brief correction | architect0 | Canonical ordinary-operation contract; root and owner3 confirmed actual phase incompatibility | COMPLETE/ACCEPTED b0b55516 at c2a79525; KVM section unchanged | Four-path implementation; original helper/validator restored exactly; ready for owner3 continuation |
| Livepatch user-workload operating rule | architect0, clarification ownership retained | Latest user direction: no control over container workloads or customer VM restarts | COMPLETE/ACCEPTED/PARKED a2596405 at design 2a71f26e and state note acf9a550 | Clean transitions with workloads running; no routine repair/census gates; root prose and one-file implementation assigned to owner3 |
| Hardware/architecture/driver vulnerability reaudit | implementer4, correction ownership retained | Final ledger;223 joined +1148 unjoined; exact AMD/Intel x86_64 target | COMPLETE/ACCEPTED/PARKED fe6000d4 | 19 candidate/83 conditional/14 native/107 excluded joined;13 signals closed, no source approval |
| Storage/filesystem vulnerability reaudit | implementer2, correction ownership retained | Final ledger;189 joined +644 unjoined; exact AMD/Intel x86_64 target | COMPLETE/ACCEPTED/PARKED fd5bfd29 | 116 include/38 conditional/6 native/29 exclude; seven unjoined proposals, no source approval |
| Storage security-signal clarification | implementer2 | Accepted storage packet; only ksmbd5a04348b and dm-writecachef7c1a697 | COMPLETE/ACCEPTED/PARKED01d9e5e3; final hashfd5bfd29 | ksmbd host-availability candidate; dm construction boundary justified; all189 joined decisions unchanged |
| Runner headroom before publication | implementer1 | Accepted normal quota cause; existing infrastructure/access authority | COMPLETE/ACCEPTED3a8415d0 and09dbb958; all four runners observed idle | Fresh pre-publication admission; no infrastructure/trust/GC change |
| Stale-review phrase remedy | implementer0 parked, fixes retained | Mainabc exact fix accepted/Important CLOSED; unchanged4 producer inputs | COMPLETE; windowd06f2576 released; no process | d5 evidence55fa51bd; final plan0bc7fbe9 |
| D11: pivot-root suitability and bounded implementation | architect0 finding; implementer0 implementation | Accepted design0d14bbd1, D5parked/capacity confirmed | Acceptedlocal67c4aa; 2pathcommit/hooks verified, windowreleased | SeparateLinuxpivotref; focused2wrappercall/return+ABIadmission beforewholebuild |
| D12: BPF compiler closure metadata | implementer1 | AcceptedC3; exact15 verifier redirects; packet inspected | Acceptedlocalc432ce29; canonicalpreflightresolved, windowreleased | Nativec969map15unique, reference4602maproleprecision; CRC/oraclegapsretained |
| D13: storage compiler closure metadata | implementer2 | AcceptedD9; known3 descriptor substitutions | Acceptedlocal756f2969; exact3paths/hooks verified; windowreleased | Evidencea666fe99;7redirecttupleunion/internalhelper, finalmoduleproofpending |
| D14: network compiler closure/adaptation | implementer3 | AcceptedD4b; diagnostic10fix tuple evidence | Acceptedlocal5fc9443d; exact8paths/hooks verified; windowreleased | Focused exact-input CDO proves removal of two line-only redirects; published source5c8e198; final whole-module proof pending |
| C4:36-CVE/40-source selection record | implementer1 | Preserve r3; exact approval receipt membership, frozen evidence and source-faithfulness boundary | Accepted r4 digest1f3ca7f7; r3 digest1620a828 preserved | 36/36 exact CVE/source/release comparison; 730-count arithmetic; no application changes |
| E1: affected-target normal CI | implementer1 retained ownership | H2 topology/full metadata pass; two legacy labels and all safety contracts carried into E2 | Superseded orchestration consolidated by sole executing E2 package | Retain exact historical diagnostics and324-row metadata; final simplified-head checks remain |
| D15: whole-branch history consolidation and final source refresh | implementer0 | Exact fold equality, refreshed replay/page/plan/input identities verified | Accepted finalH20dbed78/tree3d474c6a; window RELEASED | Evidencee25fa23d and draft packet0573c8e0; 38-payload tree3c494d92; artifact ownership parked |
| D16: 99298 extack lifetime finding | architect0 | Bounded source/data/ACK/transition audit | Accepted finding and precision brief fb92253b | Concrete reverse/removal blocker; existing owned-buffer adaptation released as D17 |
| D17: faithful metrics message lifetime adaptation | implementer3 | Sourcef62db2f, full focused destination proof, exact main writing/docs/hooks | Accepted81b4a749/treec25a6cc0, exact3paths; window RELEASED | Final evidenced3f8b450; owner retains review fixes; module/framework/KLP/runtime gates remain |
| E2: CI/flake complexity reduction | implementer1; accepted briefd2f44b36 |21-path candidate committed/folded; all final-H quick checks accepted | Accepted; retains review-fix ownership, no executing package | Final evidencee8f0de53..., manifest17d19f94..., cleanHd5fb08e77 |
| Final complete-branch source/history review | reviewer0 saved Daybreak/xhigh/read_only | All intended source committed/clean; final checks and strict docs pass; HIGH risk/all4 lanes | COMPLETE; R1 closed by focused step9; D18 affected follow-up passed without findings | review.md, base52eb4de0..Hd5fb08e77; positive history/docs/scope conclusions retained |
| R1: reqsk oracle path-observation remediation | implementer3 source; architect0 routine clarification | Exact3-path committed fix+final-H3-profile positive/refusal receipts accepted; no producer input change | COMPLETE; Important finding CLOSED by root step9; retains fixes/no executing package | d4b evidence3f2cdc73..., manifest29ef7716..., review.md narrow acceptance |
| B4: explicit ordered stages in existing process | implementer4 | User request; two docs files, exact lead prose, strict docs/hooks/publication evidence | Accepted implementation; CI passed; eventual complete-branch final review remains | Publishedf44b7c0; exclusive index window released |

No source/index/history window is held. Final local5c2bf6be is frozen for
publication9f0bb175 after accepted review; owner1 is parked. Publication35d65bec and prior checks are terminal. Owner0/D6/rebase/
artifact packages are accepted and parked. No real producer build, capture, VM,
publication, integration or lifecycle action is released here.
Scope, acceptance, main writing, tracking and final review stay with lead.

## Repository and final guide evidence

- Repository/target: `git@github.com:vpsfreecz/vpsadminos.git`, `staging`.
- Feature branch: `2026-11-18-livepatch-backport-process`.
- Worktree: `worktrees/2026-11-18-livepatch-backport-process/vpsadminos`.
- Exact base: `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`.
- Original independently reviewed head: `12ed120956007c627c4e9596c553ea87814e0fde`.
- Prior accepted guide head: `3a5286a73ea16a362b9d66b20a69468d60a3bce6`.
- Reviewed B2 head: `0764699690586d4b49b53e2988fba408e3a00684`.
- Prior published B3 head: `805b72da52ddd8e01e4ef38af449c472d72deccf`.
- Current published B4 head: `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`.
- Fresh remote equality and unchanged remote staging/base verified; worktree clean.
- Portal comparison captured for exact base/final head.
- One logical commit, `docs: add security livepatch backport workflow`;
  four files, 314 insertions, no migrations/pins/repeated update streams.

Guide: [security-backports.md](../../worktrees/2026-11-18-livepatch-backport-process/vpsadminos/docs/os/livepatches/security-backports.md).
The generic process now includes a small coverage/readiness agreement rule;
manage-livepatch retains its range/direct routing, and template.md includes
the new coverage lookup. Runtime behavior and the current target page are unchanged. Full implementation, exact
old/new ranges, diff, checks and documentation placement/fidelity inventory:
[package-b-evidence.md](package-b-evidence.md).

Quick checks passed: whitespace/staged checks, internal links, authenticated
external policy lookup, dry dependency graph (no kernel/kpatch/livepatch build),
strict `nix develop .#vpsadminos --command mkdocs build --strict`, Overcommit,
and final amended commit hooks. One remediation command lost its process handle;
owner reconciled completion and repeated the realized exact command once with
exit 0. No uncertain command effect remains. Site output is ignored/disposable.

CI (workflow 418457005, attempt 1): old run 44334310742 passed on old head at
2026-11-18T15:30:15Z; final run 44337443460 passed on exact final head. No
superseded queued/running run required cancellation. Runtime monitor request
bc353f5f-3c62-4646-9c47-27766397638a refused caller ownership without registration;
lead used disclosed bounded read-only gh observation, with no substitute watcher.

## Independent review and remediation

[review.md](review.md): retained reviewer0, Daybreak Blue/xhigh, General lane,
medium risk for bounded docs-only procedure; original exact base/head and full
series/diff reviewed. No Blocking, two Important findings accepted and fixed:

1. Limit citation/link correction exception to identical source object/content;
   corrective source or selected payload changes renew approval, while ordinary
   approved-source adaptation remains under generic implementation review.
2. Separate five-value livepatch suitability from selection action in the packet
   and residual-response table; unsafe and unassessed remain distinct.

Both fixes folded into the single commit. Lead inspected exact old-to-new diff,
complete final series and final whitespace checks. This narrow correction adds
no unreviewed boundary; mandatory-review steps 9-10 permit direct verification
without a full rerun. Reviewer independently found no obsolete history,
migrations or repeated streams, correct owning-project placement/navigation,
and preserved generic/direct paths and safety/recovery requirements.

Reviewer/watcher shells initially lacked both session markers and root-directory
current failed. Lead and retained reviewer independently reproduced marker-free
`env -u DEV_SESSION_SLUG -u DEV_SESSION_WORKSPACE dev-session current` from the
canonical tracking directory -> exact trusted slug. Reviewer clarified that its
initial literal-marker preflight was not independent proof, then supplied the
correct marker-free proof. Same retained reviewer/model/access; no lifecycle
operation. Existing lessons: [watcher CWD](../../notes/dev-workspace/2026-10-01-watcher-session-working-directory.md),
[marker-free member](../../notes/dev-workspace/2026-11-03-marker-free-member-current.md).

## Candidate research evidence and limits

Frozen source chain/identities are in design and forthcoming candidates.md.
Stable per-release commits: .114: 856, .115: 246, .116: 4, .117: 1,535, .118: 680;
total 3321. Linux-CNA 2024-2026 snapshot
`CVEProject/cvelistV5@a7f798cc8a46e7a097b9e059df6e4d7e9719deb5` yielded 730
current exact-fix matches (549/103/3/63/12 respectively). This is not a selected
fix count or an exhaustive all-assignee/history/unassigned-security census.

Frozen evidence/candidates.json SHA-256:
`c1c9a30090c953b2581c4d4bc2aefbe4699f7627670eb5bfcc5f7e35adcec47d`.
All730 have one distinct in-range fix at this join layer. Source path/config
screens yielded 118 focused rows and 612 screened/unknown rows. Cross-scope
prerequisites72398/64006 are being promoted, so final anticipated closure is 120
individually reviewed + 610 screened only once every report is validated.
Named commit-message cross-check found an additional AMD CVE-2024-21963
mitigation exception; primary AMD record says upstream Linux unaffected.
Completeness and negative claims must remain source/profile-scoped.

Focused passes:

- Core 27: 13 include,3 conditional,3 native update,8 exclude; suitability17
  candidate,6 conditional,2 unsafe/unsupported,2 unassessed. Exact source checks:
  14 exact,8 offset-only,5 conflicts. Config, introducer absence, substantive
  correction chains and context-only adaptation are distinct. Full config
  identity/hash must be retained in master packet; no kernel was built.
- [Storage 22](candidates-storage.md):6 include,11 conditional,2 native update,
  3 exclude. Suitability16 candidate,2 conditional,2 native_update,2 unassessed.
  Ceph/NFSD reachability requires precise capability/mount/seccomp/LSM/service
  conditions; actual per-container/fleet reachability unproven. CIFS requires
  actual host mount/workload evidence. Important ordinary-contract native skips:
  CVE-2026-89682 and CVE-2026-89709. No universal impossibility claim.
- [Network 30](candidates-network.md):11 include,8 conditional,1 defer,3 native
  update,7 exclude. Suitability14 candidate,9 conditional,2 native_update,
  3 unsafe/unsupported,2 unassessed. Important responses: broad request-socket
  lifetime99288; accounting90099 also needs nokmem policy removal/review;
  nft99285 requires64006 and old-userspace compatibility review. SCTP53224 needs
  ordered72398, with74752 related cookie/closure grouping. Extra prerequisite
  records cannot be double-counted among screened rows.
- BPF 39 checkpoint:4 include,5 conditional,2 defer,7 native update,21 exclude;
  suitability26 candidate,6 conditional,4 native_update,3 unsafe/unsupported.
  Proposed43009/98019/98084/98085 have ordered prerequisite/closure groups.
  Important native/deferred responses cover persistent AF_XDP state, irq-work
  layout/protocol, verifier aux-data CFG layout, data-only metadata and named
  source-series uncertainty. Validated handoff accepted; source and primary references retained.

Research alone does not trigger automatic final change review. No source review
establishes artifact closure, runtime safety, deployment or mitigation. Existing
6.12.113.1 must remain below any later batch; next ordinal normally .2 needs
whole-stack qualification through the existing process.

## Next actions and resource state

Architect0 resolves the ten shared objects' owning-Makefile route; owner1 is
held after preserving the native batch and providing read-only command facts.
Do not accept the drafted objtool exemption or start carrier/patched/CDO work.
Descriptor finalization and
.5 assembly follow the resulting
emitted evidence on canonical 5338a562. The approved addition remains eleven
direct KVM CVEs plus the correction to already selected 99283. Producer/runtime
campaigns are not released. Integration remains a separate vpsadminos/staging
approval. Older checkpoints below are historical, not current assignments.
No repository/machine claim, temporary service, deployment or advisory write is
owned. No archive, stop, deletion or session cleanup is authorized.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/

## BPF final acceptance checkpoint

[candidates-bpf.md](candidates-bpf.md) fully read by lead;39/39 source rows,
counts/prerequisites/authority reasoning accepted for master integration.
Reported fragment digest d8f6e0f011fb2822b4611adc49c29c43da2958cc69b24b920c8e25dbdcd316ca
will change only for requested bibliography fix: replace raw ignored-clone-only
CNA links with immutable primary snapshot URLs. Owner retains file; no repeated
source review/build needed. Master told to retain self-contained source links,
ordered prerequisites/union groups and material exposure differences among
native-only rows. No artifact/runtime or fleet claims accepted from source data.

## Final BPF reference verification

Owner completed narrow durable-primary-link fix; no source/classification
change. Lead independently verified exact fragment digest
`4fde8d8b97185d7174aa0b88863c665b41ce2d9313005fd7feed700a98716462`
and all39 unique pinned primary URL paths against frozen JSON. Source analysis
and durable links accepted. All focused packages are now accepted for master
integration; remaining work is master approval-packet assembly/acceptance.

## Final candidate packet accepted; user decision required

Proposal [LP-6.12.113-114-118-r1](candidates.md), exact SHA-256
`a30d8fdc4583495a9e0eb9c8ceaf666cb9c7d40dc02a8528fc774b6f2272e32a`.
Lead read master, full durable core/BPF/storage/network analysis and accepted
source-profile limits, prerequisites, important native/unsafe/deferred responses.
Narrow final acceptance corrections resolved contradictory approval/build/D1
wording, impossible qualification-before-payload sequencing, ambiguous SCTP
scope, and the ignored-only core analysis link. No further source scope added.

Independent lead mechanical checks passed: six final packet/fragment hashes;
disjoint27/39/22/30 source rows plus two promoted prerequisites; exact120/610/730
closure; all proposed full stable SHAs; local links; exact target config hash.
Source owners verified source applicability/authority/corrections as recorded.
This is research evidence, not artifact qualification or fleet mitigation.

Approval scopes (none yet approved):

- **BASE-33**:33 exact CVEs in packet's base list, plus ordered non-CVE BPF
  prerequisites `45dd007c6a06b193ede8592f2fed3b24f0490e7b` ->
  `ac18f999a73a0c4307ab03701119d2265b0f6bd5` ->
  `dbc88b9d63ad3d99b3c2888a41af062ef86719da`.
- **C-SCTP-COOKIE**:explicit conditional indivisible extension53224 ->72398
  grouped with74752, exact SHAs and conditions in packet.
- **ALL-PROPOSED-36**:BASE-33 plus the SCTP trio,36 unique CVEs and the same
  three non-CVE BPF prerequisites. Other26 selection-conditional records are
  outside both scopes. Exposure/suitability conditions remain binding.

Approval authorizes bounded adaptation of named approved sources/prerequisites,
payload/module/reference-output builds, technical review and qualification
under the existing process without per-edit product gates. Added/changed
corrective sources or substantive prerequisites require renewed selection.
It does not approve native version upgrades, integration, deployment/advisories.

Durable supporting records: [core](candidates-core.md), [BPF](candidates-bpf.md),
[storage](candidates-storage.md), [network](candidates-network.md), and exact
[screened610 appendix](candidates-screened.md). Source record scope is120
individually reviewed,610 mechanically screened, including463 deferred rather
than falsely declared unaffected. Whole730 dispositions34 include/28 conditional/
466 defer/16 native update/186 exclude; suitability73 candidate/24 conditional/
9 native_update/8 unsafe_or_unsupported/616 unassessed. These counts are not
an exhaustive all-assigner/history/unassigned-security claim.

Remaining material risks: source profile versus actual loader/mount/service/
sysctl permissions, complex D1/closure groups, and important skipped structural
fixes. Every approved payload still needs exact configured artifact closure,
predecessor .1 lineage, independent technical review and forward/reverse
qualification before readiness. No payload/build/deployment/advisory actions
have begun. Session remains open and active awaiting approval; no cleanup or
lifecycle action is authorized. Tracking Markdown is current locally; ordinary
tracking cadence does not add a commit for each result or approval wait.

## New user addition: coverage documentation (A3/B2)

User explicitly requires vpsadminos documentation of addressed issues/CVEs as
part of each backport batch, discoverable by later advisory work. This changes
the doc deliverable, not fix selection: proposal LP-6.12.113-114-118-r1 and
its source/group hashes remain unchanged and unapproved. Prior ready head3a5286a
is historical checked evidence; readiness of the extended doc scope is pending.
A3 assigned architect0: bounded existing-source design update for existing
per-kernel pages/template and first-fixing-release/provenance lookup, with no
registry/schema/advisory prerequisite or premature CVE coverage claims.
B2 will remain delegated to implementer0 after sufficient brief. User addition
allows minimal coverage template changes; generic mechanics remain intact.

## A3 accepted and B2 released

Architect brief accepted: compact target-level issue/CVE coverage index over
existing per-release facts/descriptors, first actual correcting release,
source/fix provenance and existing qualification/availability status. Non-CVE
issues supported. Documentation is mandatory during batch authoring/finalizing
before readiness, separate from per-node activation. Later CVE association
preserves immutable fix/source identity and first actual fixing release;
published producer inputs are not rewritten. A corrected ineffective earlier
attempt must not be falsely labeled first complete fix.

B2 dispatched to verified implementer0 with complete four-file doc boundary,
exclusive own worktree/index/commit window, Nix strict-doc/hook/link checks,
main-agent writing pass before commit, final General review and CI. Source
payloads, existing target-page CVE claims and candidate r1 remain unchanged.
Lead clarified that agreement checks must allow an explicit verified later
CVE association while leaving original published producer CVE metadata intact.

## B2 draft and main-agent writing pass

B2 draft inspected in full:88 added lines across security-backports.md,
process.md and template.md; manage-livepatch and actual6.12.113 target page
unchanged. Target-level coverage index/readiness checks include non-CVE issues,
first complete effective correction, provenance and qualification/operator
status. Later verified CVE associations preserve original producer metadata and
first effective ordinal; ineffective earlier attempts are not falsely first.
No registry/schema/runtime/advisory prerequisite introduced.

Main-agent English writing/fidelity pass accepted with one exact process
paragraph correction: index positively summarizes recorded source/qualification/
operator status; per-node activation needs separate runtime evidence. Owner may
finish checks/hooks/amend/publication without another per-command release.
New substantive doc scope needs retained reviewer0 final General review after
commit+quick checks; prior3a review alone is not sufficient for B2.

## B2 committed; independent final review and CI

Accepted complete B2 implementation/evidence from implementer0. Base remains
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`; new exact published head
`0764699690586d4b49b53e2988fba408e3a00684`, one commit `docs: add security
livepatch backport workflow`. Final range4 files/314 insertions; B2 delta from
3a is88 insertions across3 docs files. No current target page/descriptor/runtime
or candidate packet change. Fresh remote equality and clean worktree reported.
Strict docs rendering, field/link/agreement checks, protected paths, whitespace
and amended hooks passed. Main-agent writing/fidelity pass applied before commit.
No migrations, repeated update streams or obsolete history.

Retained reviewer0 verified Daybreak Blue/xhigh/review/read_only; real final
General review assigned for complete base-to-head range, new coverage contract,
full history/migration/placement conclusions and prior findings regression.
Save new review-b2.md, preserving prior review.md. No automatic narrow-fix reuse
for this substantive scope extension. No tests/builds assigned to reviewer.

New docs CI run44352511519 attempt1, workflow418457005, exact head076469969,
in progress under existing disclosed bounded lead gh fallback. Both earlier
head runs completed success; no superseded queued/running run to cancel. No
kernel/VM/livepatch qualification or deployment is justified for docs-only work.
Current source selection proposal r1 remains unchanged/unapproved.

## B2 accepted and ready, awaiting merge approval

[review-b2.md](review-b2.md) independently accepts complete range
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf..0764699690586d4b49b53e2988fba408e3a00684`
with no Blocking, Important or Advisory findings. Retained reviewer0 settings
remain Daybreak Blue/xhigh, General lane; earlier review.md preserved. Explicit
history/migration/repeated-stream, scope, placement/preservation and source/
qualification/activation distinctions passed. Prior two Important fixes remain
correct. No real batch exists yet; the first approved batch must exercise the
actual row/descriptor/payload agreement contract.

Exact-head documentation CI run 44352511519 attempt 1 passed on the reviewed
head. Fresh remote staging remains base52eb4de, feature equals head076469969,
worktree is clean and final portal comparison was captured. No prior running
CI needed cancellation. No integration/machine claim or deployment exists.

Architect completed the tiny tracking-only reconciliation of stale pre-remediation
packet/source-reference wording in design.md, as noted outside branch review.
This does not change reviewed branch contents, candidate r1 scope or readiness;
no extra review/build is triggered. Remaining user actions are fix selection
and separate vpsadminos/staging merge approval. User-requested addressed-issue
coverage requirement is complete in the guide/process/template, and actual
CVE rows will be written only for an authored approved batch.

Tracking reconciliation completed: design status references implemented B2 head,
passed CI/no-findings review; separate suitability/selection fields and narrow
citation exception now match the final guide. Whitespace scan passed, only
architect-owned design file changed. No new review/build gate, source selection
or session lifecycle action. Ready to hand off this completed documentation
addition while awaiting the existing user selection/merge decisions.

## Progress response cve-99288-selection-evidence

Accepted observer concern. Lead primary diff/CNA inspection confirms only18
additions/7 removals across5 files, no struct-layout diff; original breadth-only
native-update conclusion was unsupported. Concrete correction underway, not
reassurance alone: owner4 traces exact target refcounts/old-new objects; architect
checks per-task/IRQ KLP consistency and reverse invariants; C2 preserves r1 and
revises classification/scope; B3 makes evidence-based suitability rule explicit.

First D0 source finding:99270 f7fba81b00699360f96ed7d9a47b8c801e74c6f9 changes
__inet_csk_reqsk_queue_drop(..., true) to false to stop cloned timer before
failure cleanup;99288 d69100340b4cae08d40f898f1b601032403f6be6 assumes that
behavior. It is a semantic prerequisite, correcting the original closure-only
claim. Full mixed-task/IRQ/RCU and reverse argument is pending. This is not a
proof of unsafe livepatching. No source/payload/build effects were started;
primary git-show session15698 completed exit0. Observer concern stays open until
focused evidence and corrected packet/scope are accepted. No extra review gate
or safety waiver is inferred from observer advice.


## Accepted focused correction and implementation release

Progress response **cve-99288-selection-evidence**: source diagnosis and design
are complete and accepted, with original r1/fragments retained. Current99288
result is include/conditional. The exact99270 timer-stop prerequisite and
one-phase mixed-generation limitation are concrete evidence; two existing
additive releases provide the source-safe order. The question to add99270 is
pending and remains the only pair-selection blocker. No pair payload has begun.
This resolves the missing-assessment concern; it does not establish runtime
safety or waive artifact/qualification checks.

Accepted final focused addendum hash10acc73acde680556fe8d35ee7e6b99d4fdb498a89533e2a6f80ccdf42615fca;
oldbecf284c hash retained as pre-bibliography history. C2 r2 initially accepted at
0caaeec7392790ea9c5b66285baabe255f867fbd372d07c8c185edf10a992269,
with a narrow final addendum-reference correction sequenced before D2 source
edits. No sources, classifications or count changes in that correction.

B3 final head805b72da52ddd8e01e4ef38af449c472d72deccf passed documentation
CI run44358398336 attempt1, workflow418457005. All older branch runs were
completed, so no superseded running CI was cancelled. Runtime observation
request18561a91-4427-4ded-a35d-ef55d78e7295 refused exact-caller ownership
without registration; the existing disclosed bounded read-only gh fallback
confirmed terminal success. No watcher or remote mutation was substituted.

D1-D4 released from accepted architect briefc7d65679 and application base805b72da5.
Each owns disjoint source/payload/descriptor/oracle files and evidence; first
milestone is exact inventory/applicability/transition risks, followed by
canonical payloads and bounded normal-operation adapters. Shared assembly and
all Git index/commit windows are held until explicit owner readiness. No full
producer build/capture, VM campaign, runtime deployment, native upgrade,
advisory write, merge or lifecycle action has occurred.

D3 first inventory accepted: six exact canonical stable payloads apply in stable
chronology with zero fuzz; no adaptation or added prerequisite. Source changes
are function-local, with no persistent layout/protocol state; exact libceph,
Ceph and NFSD emitted/inlined closure remains central producer evidence.
D1 inventory accounts for13 exact core IDs and the approved waitid adaptation;
D2 proposed inventory accounts for4 BPF fixes and exactly3 prerequisites.
No domain file/ID collision was identified.

C2 final phase/bibliography correction independently checked: current master
SHA-25628d9e1bd25266182ad2a821acff21970542c9c7967bc60451ab7988c79cb82ba;
final immutable addendum digest is present and obsolete conditional/under-review
source-phase wording is removed. Suitability remains conditional pending source
scope, emitted closure and qualification. Architect record durability update
SHA-2560c98ff737fc7cdc5dcbb5b8f9a813a0d6a463c0a7bd6d86ab8f2ed2c7495ae42
changes only the addendum reference/history; implementation briefs unchanged.

## User addition: ordered fix stages

User: "fwiw we can create separate livepatch batches to ensure transition order,
that is possible... and could be explicitly allowed in the process. sounds like
it would help?" Lead accepted explicit documentation of this existing additive
technique. B4 released to available implementer4 after D0 completion, with exact
main-agent prose, process.md plus one security-guide pointer, quick strict docs,
hooks and a short exclusive index/amend/publication window. No runtime change,
CVE hardcoding, template change, payload/source selection or new engine. The
pending99270 source question is unchanged. D1-D4 owners were informed and keep
disjoint edits; no application-domain commit may overlap the B4 window.

D2 first source milestone: all seven approved canonical patches apply with
exact context in order; no adaptation/additional prerequisite. Verifier
refactor/caller and final backtrack_insn union remain actual producer closure.
D4 first source milestone: all ten canonical fixes apply to exact target with
no adaptation or extra source. The GSO counter stays in existing tail padding,
initializes per synchronous segmentation call and adds no persistent state;
all three replacements/clones must form one closure. IPv6 multicast old/new
queued-dst states are source-compatible; paired bridge paths remain lock-held
closure. Actual artifact and normal-operation qualification remain required.
D1 ordered source milestone: approved waitid adaptation produced an isolated
source commit and is undergoing exact semantic/provenance comparison. Lazy
promisor-blob fetching expanded source replay time; existing owner command is
monitored with a transferable handle, with no duplicate fetch or shared index
mutation. No new prerequisite was introduced.

B4 implementation accepted: main inspected exact two-file22-line delta and
final whole docs whitespace check; final source headf44b7c0bc72adaa0b2ddb16b2300fb30b59c378c
is published over old805b72da5 with exact lease, clean owned docs and preserved
untracked domain files. Full committed docs series remains one logical commit,
four files/345 insertions, no migrations/runtime or repeated update stream.
Evidence: [b4-staged-batches-evidence.md](b4-staged-batches-evidence.md), SHA-256
9b1ad4e386ebece9f7e0f521893c05db9047adb78c0f57630747ae1008348ca6.
Strict MkDocs, anchor/link/placement, whitespace and mandatory hooks passed.
Ambient Overcommit0.71 signature refusals caused no commit/push effects;
repository Nix Overcommit0.76 completed both normally. Existing reusable
[commit-in-Nix lesson](../../notes/vpsadminos/2026-08-23-overcommit-nix-shell.md)
applies; no hook bypass. Window released and D1-D4 owners informed.

Exact-head documentation CI44364444274 attempt1/workflow418457005 is in progress
onf44b7c0; old805 run completed success, no superseded active run to cancel.
The existing exact-lead runtime registration refusal means bounded read-only gh
observation remains the disclosed fallback. Complete batch implementation,
quick checks and independent final whole-branch review still precede long
qualification; no claim that the unfinished batch is ready or covered by B2 review.


## Domain quick-check acceptance and commit sequencing

D2 evidence read and scope accepted for commit:23 owned files,4 exact CVEs and
3 approved prerequisite sources, canonical bytes/ordered application, adapter
builds and validator fixtures passed. Representative descriptor/oracle/helper
and validator inspected; BPF common lifecycle/runner and validator bodies are
shared behind narrow fix-local wrappers, rather than copied four times.
Actual target symbols/closure remain provisional. D2 has the short exclusive
vpsadminos index/commit window ahead of CORE by readiness. Owner must use
repository Nix hooks, stage only owned files and release promptly.

D3 evidence read and scope accepted for the next window:27 owned files,6 exact
canonical sources, zero-fuzz application, descriptor/oracle closure, generated
tool syntax, validator fixtures and formatting passed. Shared Ceph helper and
common validator preserve distinct fix/oracle identities. Packaged Ceph20.2.4
local daemon/memstore startup and NFSD operation remain VM gaps. D3 window has
not yet been granted; owner waits for D2 release. Scope is unchanged.

Domain commits remain local until the coherent D5 catalog/series/qualification
assembly exists, avoiding predictable CI failures on a deliberately incomplete
batch directory. This is a bounded publication dependency; final feature
publication remains required. Lead owns final review invocation after complete
intended changes/quick checks; no partial-domain review is authorized.

B4 exact-head documentation CI44364444274 attempt1 passed onf44b7c0 at
2026-11-18T18:08:02Z. The strict-build step completed successfully and the skill
route check passed. No remote mutation or duplicate watcher was used.


D2 committed and accepted at local51bb578564967296a37f49424544c4dc0f901600,
parentf44b7c0. Lead inspected committed inventory/message/parent and verified
all23 owned-file checksums. Final manifest9c5698774fa0d65e8b4dd8e8186434ccfe012e535434de4bc83c7e22b672cf5e
at d2-bpf-owned-files.sha256; evidence7cd397e18aaf6523520fdbf1fc28f3e82bdec07c01c9d6a60bdc397590da204e.
Index empty, peer untracked files preserved; no push, capture or qualification.
D2 retains fixes. Lead owns review, after complete intended batch/quick checks.

D3 storage window explicitly granted after D2 release. D4 network ready-file
report received:50 exact disjoint files,10 canonical patches/descriptors/oracles/
helpers/validators, ordered apply/ownership/syntax/fixtures/rendered-tools and
NFQUEUE helper compilation passed. Its final evidence is to be inspected before
window grant. CORE remains in source/adapter authoring. Lead asked for its safe
boundary milestone and any genuinely independent unstarted adapter subset that
could use an available implementer without overlap; no split was authorized yet.

Known hook-environment issue: incomplete batch2 default prevents dirty-flake
shell discovery before hooks. D2 ran full required hooks successfully using
exact clean B4 flake environment against actual staged files. Owner1 is sharing
the exact reproducible invocation/input identity with owners0/2/3 and adding it
to evidence. Do not repeat dirty-flake or ambient Overcommit signature failures.
D3 uses this same unchanged declared toolchain; no bypass is authorized.


D1 source milestone accepted: exact13-source branch2904ad84b510af32ee889812560861507059ce2c;
12 replays have stable patch-ID equality, only approved99231 adaptation at
43dbddcc2b98635014f3af37ad712d38991b92dd retains target task-work call while
preserving stable ownership/head-order correction. Source/payload/descriptors
and manifests are complete;12 thin wrappers and common lifecycle/validator
static/fixture checks remain. No safe split now: wrappers bind to that newly
authored shared interface and should be validated/repaired by its current owner.
Available implementer4 is not assigned duplicated work.

D4 source/quick-check evidence read; before commit, lead acceptance inspection
found ten264-line validator bodies differing only by profile identities and
normal-operation label, plus repeated capture/identity/load/reverse/marker
rules in helpers. Owner3 retains bounded current-package refinement to share
those network-family policies behind existing fix-local entry points. Distinct
subsystem operations, payloads/descriptors/IDs, five progress boundaries and
safety/cleanup binding stay intact. No global engine or cross-domain refactor.
Changed entry points get focused syntax/fixture checks, including cross-profile
identity refusal; unchanged source/tool results retain their proven scope.

D2 hook receipt updated at87b95275c7f949fda8a3f1f3fea677d816e40cd10a0eed17cc5c10327821deb0;
owned-file manifest unchanged. Exact clean-B4 toolchain source is
/nix/store/mbsjk7krc9axlg0riy1m6lwxnp3piysf-source, default devShell derivation
/nix/store/ckjp6v1vwv7jf84jx9hbrl7d6ryw6bhc-vpsadminos.drv. The pinned local-Git
flake invocation is in d2 evidence and forwarded to owners0/2/3. Native
collaboration paths do not represent retained team peers; member1 was reminded
to use the documented dev-session team assign --from implementer1 CLI for later
useful clarification. No message/access/team-policy change was needed.


D3 committed/accepted locally at a172016a56c33c90fa010b89369006a1e991be48,
parent51bb578;27 exact owned paths/1748 insertions. Lead inspected committed
inventory/message/parent and empty index. Declared clean-B4 hooks all passed;
message-width warnings remain within repository80-character requirement.
Evidencee8d60d64c68a7791e2974e47f1f2def7b8d6ac8b6e8c33a1ce15c46e462bd576.
Two domain commits are local above publishedf44b7c0; no push/capture/qualification.
D3 window released, owner retains fixes. No current index window granted.

## Required inherited-oracle compatibility (D7)

Lead acceptance inspection of the actual .1 NFS helper found a current .2
qualification blocker: it requires exactly1 member and10 total planned/matrix
rows at lines177-181, then only inserts/removes .1. The current planner supplies
one set with all contiguous members and every active oracle, so the .2 campaign
cannot satisfy those goldens. This is supported predecessor qualification,
not a new corrective source or an optional generalized test framework.

Architect0 assigned a bounded D7 design/release brief for available implementer4:
only .1 qualification helper/validator and focused checks/evidence, consuming
the supplied exact contiguous captured stack with normal forward/reverse
ordering, unchanged NFS operations/integrity and fatal-noise checks. Preserve
one-member behavior, published .1 producer/payload/module identity and prior
receipts; no fixed global row-count goldens. D1-D4 continue, D5 depends on D7.
Actual implementation is not dispatched until the brief is sufficient. Later
.3/.4 full-stack adapter changes remain conditional D6 work, not implied source
selection or current scope expansion.


D4 bounded refinement milestone received: common lifecycle/identity/marker rules
now have one network-family owner with nine thin profile-specific wrappers.
Helper total1033 lines; validators394 lines instead of2640 copied lines. Same
ten entry points, distinct subsystem operations/IDs, no new registry or public
interface. Initial Nix/bash syntax passes. Final render/semantic comparison,
ShellCheck, all-profile acceptance and cross-profile/tampered-capture refusal
checks are next, before ready-for-commit acceptance. No index window granted.


D7 sufficient three-file brief accepted at712116d17a6111f2d20c1a5c1b75afa59aa165187dab9e205f0e85108f7ba102
and dispatched to verified available implementer4 (Daybreak/xhigh/workspace_write).
It preserves .1 producer/descriptor/payload/module, original receipts and NFS
semantics; adds exact supplied-stack structural and artifact validation,
root-to-tip convergence/tip-first removal and one/two-member focused negatives.
No .2 domain, planner/capture/framework or native-pin edits. Owner4 confirms
capacity before work and reports bounded delta/checks; no index window granted.

Lead/architect are reconciling noncircular check sequencing: partial batch2
prevents dirty-flake aggregate evaluation. D7 code plus actual-source focused
checks can be accepted/committed, then D5 complete assembly runs required
current-candidate livepatch-qualification check before final review. This
preserves the check rather than running unchanged clean-B4 code or blocking
D5 on its own missing files. Producer-invariance comparison uses identical
configured target/toolchain inputs; historical .1 receipt transfers only within
its proven artifact/input scope. Different pre-existing target inputs need
fresh current-artifact qualification, not a forced historical golden.

Reusable environment lesson saved at
[hooks with incomplete catalog](../../notes/vpsadminos/2026-11-18-hooks-with-incomplete-livepatch-catalog.md).
Session stays active; no publication of partial domain commits, default merge,
production activation, native upgrade, advisory write or lifecycle action.


D4 final refinement acceptance: same50 paths and ten fixed entry points, no
new registry/common public file. Final helpers1023 lines and validators394;
all-profile render/build/syntax/fixture checks plus cross-profile and second-
member capture identity refusal passed, with no receipt on either negative.
Lead read final evidence, confirmed actual head a172016 and empty index, and
granted implementer3 the short exclusive index/commit window. CORE/D7 owners
informed; they preserve disjoint edits and do not stage. No push until D5.

Architect D7 brief reconciliation accepted at
00408cf373aaab6e12988696a8a01ff14c7912b08e0ed66cd59f4c4e9f6182fd.
It explicitly preserves aggregate current-candidate checking at D5 and same-
input producer invariance, with historical receipt reuse bounded by actual
artifact/input equality. Owner4 received direct clarification; no extra gate.


D4 initial local commitc3f96dbed9da866973cf33d76e47de60a147cb87, parenta172016,
contains exactly50 domain paths/2549 insertions, required hooks passed and
index released. Lead inspected complete inventory and ran owned diff check;
it still reported ten ordinary validator blank EOF lines plus canonical
format-patch trailer blanks. Canonical payload bytes must not be trimmed.

D4 narrow amend window regranted while it remains unpushed tip: owner3 trims
only validator extra blank EOF lines and adds -blank-at-eof to the EXISTING
numbered-batch patch-only .gitattributes rule. This is one explicitly added
owned support path (final51 paths), with no global/ordinary-source whitespace
relaxation. Recheck canonical payload equality/hash, scoped attributes, full
owned diff check and hooks; preserve CORE/D7 edits. No new broad tests needed
for EOF-only changes. The window release/new head is pending.

A separate bounded current-D4 evidence clarification is assigned after window
release: canonical99298 changes only new-route metric validation. Owner3 traces
whether pre-existing locked-zero metrics/initialized sockets remain at risk
and supplies exact preventive scope/eligibility/residual wording for D5. No
malformed-route/crash reproduction, production read, new source, route/socket
mutation or silent change to approved payload/valid-route oracle is authorized.
No source conclusion is inferred until its exact target paths are checked.


D4 narrow correction independently verified and accepted at8373ad23abe7721f8a20bf958136c352625d87e7:
exact11-path correction, no payload delta, full logical diff whitespace check
passes. Parent remainsa172016. D4 final active-state evidence accepted at
24a130fb2375d8ef509e7149bd50a72b27d84cd58e4d4b7d32fc8ea24481275a.
99298 canonical patch validates only newly created/replaced FIB metrics;
pre-existing refcounted FIB/dst, TCP cache and initialized socket state is not
repaired. D5 must document source-owned preventive scope and absence/state-
clearing precondition, or fixed native/coordinated-maintenance response. No
live state clearing, new source or poisoned-state mitigation claim occurred.

D1 committed/accepted atfdae607f72c1803ae565116ad8c753948174d91e, exact parent8373ad23,
65 paths/2877 insertions; hooks/cached diff pass, index released and D7 tracked
edits preserved. Evidencef20a67649f1e119aac7be0d8c258ab9067a5da1915354db4a7797acc1771a41f.
Lead rechecked all13 payload hashes and exact BASE-33 membership:33 descriptors,
33 unique approved CVEs,36 payloads and33 manifests, zero missing/extra.
Linux source ref fresh remote equality independently verified at2904ad84.
portal.yml correctly registers linux-core with exact1dfea587 base; no native
pin/final backports ref or default integration was created.

Architect confirmed D5 safe phase independence in designb3c0139dc8c18896904ab49d52b6986e588bd15ce7a8b3b99eba8df13a3424b5.
D7 does not change manifests, source ordering, producer inputs or outer public
result contract. Owner0 received complete D5 package after D1 acceptance,
with capacity confirmation before work. It owns shared .2 catalog/series/
qualification, target-page draft/main writing pass, source order and actual
producer/closure work; domain owners retain their metadata/source fixes.
D7 committed/accepted code remains required before current-candidate aggregate
check, final capture/review/campaign. No partial old-clean source check counts.
No forced unsupported closure, unapproved99270/SCTP payload or silent important
skip. First milestone is normalized catalog/source order, dry graph and actual
producer-discovery plan. No index/publication window granted yet.


D7 source/focused checks independently accepted: exact helper/validator/test
hashes45f41944/fadf2f76/4bf35988 matched report; three-file diff check passed.
Pinned actual-source fixturegxgixfc7fq7ax9dzk7jvxyy3yi7jpbrx, rendered oracle
ac8bcd92abd2cc89aa96278b723e4bb5c963f8f58eedb8658573630ec706ac9c,
accepted one/two-member ordering and rejected reordered/missing/extra/release/
target/marker mismatch inputs. No kernel/producer requested. Durable evidence
file was absent at acceptance inspection; owner4 completes it outside the window,
with exact source mapping/commands and no repeated unchanged checks.

D7 committed/accepted locally atd0633e1923e1702f211023ea5149b8e1f18bd818, exact
parentfdae607; three files/542 insertions230 deletions, source hashes unchanged.
Pinned hooks pass with no final message warnings; initial message-only amend
changed no source. Lead verified commit boundary and whitespace. Window released;
no current index owner. D5 notified committed-code dependency is satisfied once
catalog is coherent; current-candidate aggregate/same-input .1 artifact proof,
final capture and complete-branch review/campaign remain pending. Remote app
feature stillf44b7c0; no partial publication or qualification claim.


D7 durable packet completed/read atd7-nfs-stack-evidence.md,
SHA502b38dddd854de6c545aaf17316be14f167eecd05284e2519cc10b261d9e437.
It binds actual three changed source files to the pinned-toolchain isolated
fixture and exact absolute-path command, source/fixture/rendered hashes,
positive/negative checks and named current-candidate/same-input artifact gates.
No repeat of focused checks is needed for prose handoff. D7 owner retains fixes.
D5 final-history checklist includes message-only reword of D7 to repository
area: subject convention during planned consolidation, without another
immediate amend/check loop or source change.


## D5 normalization milestone and existing-check blocker (D8)

Owner0 confirmed D5 capacity/identity. Three shared .2 files authored unstaged.
Actual configured path-flake normalization succeeds: contiguous [.1,.2],33 new
fixes/36 patches/33 manifests plus .1,34 active oracles/68 coverage tuples,
76 rows/8 generic tuples. These are observed derived values, not descriptor
source goldens; unstaged sourceRevision honestly unversioned. Full36-payload
stable-topology application succeeds at1dfea587,21 files/+272/-130, exact tree
e0b553fa4ae081391832965cc0f65b0c31b4b077; no fuzz/reject/whitespace failure.
Current configured source/dev/config/kernel outputs are in owner report and
forthcoming D5 evidence; no artifact closure is claimed.

Dry aggregate graph exposed existing flake.nix actual-catalog test assumptions:
actual1 member/10 rows/2 fix rows, head-only synthetic capture and array-first
NFS row selection. Main inspected connected actual sections; fixed PlanOne/
PlanTwo synthetic fixtures are intentional and remain unchanged. D8 assigned to
available implementer4 as one-file bounded caused check update: catalog-derived
membership/cardinality/capture fixture, exact NFS row binding, preserved generic/
serialization/aging/handoff/refusal checks. No runtime/planner/schema/workflow
change or relaxed assertion. D5 continues independent source/producer/docs;
current aggregate passes before final review, with no unexpected kernel build.

D4 owner3 corrected only tc-action-release-ordering object's provisional act_api
to vmlinux: target CONFIG_NET_CLS_ACT=y and Makefile built-in rule are primary
proof. Main checked currentyw7by14 and original3k9xh7 config bytes: identical
SHA8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a.
Thus no selected-config change; D5 refreshes shared expected object/target list.
D4 descriptor parse/evaluation/whitespace pass; no payload/oracle/runtime change.
Final D4 evidence496de317ebd7f6f7ddae4f3145006484db3aca1abcc374f0dfce8723c699a12d.
The metadata fix is unstaged for D5 history consolidation; no index owner.


## Verified publication/long-check ordering

Lead inspected actual workflow triggers: livepatch-qualification.yml runs on
all branch pushes touching current batch/.gitattributes/flake/tools paths and
calls full capture plus serial AMD/Intel rows; flake.nix also triggers native
ci.yml. Consequently the temporary feature publication hold extends through
complete intended commits/quick checks and mandatory independent final review,
not just catalog coherence. D5 owner notified; no push-before-review, CI-skip
marker, workflow-filter expansion or cancel-current-run workaround. After
review, feature publication and exact-head CI remain required. Local producer
artifact/discovery/check work may proceed, but no VM campaign before review.


D8 first actual-snapshot normalization/dry graph accepted: full actual fixture
2 members/34 oracles/68 coverage+fix rows/8 generic/76 total, distinct capture
identities and exact NFS AMD row; fixed PlanOne/Two10/12 regressions retained.
Frozen source12b976752dfpjjwb0bvdz4vfpvxy5wcv, fingerprint5aa566bf...,
no real kernel/kpatch/producer in dry graph. Initial full check failed exit1
at170s, log/tmp/d8-livepatch-qualification-12b976.log; watcher terminal and
no remaining command. Expected negative receipt-count logs preceded real
'planned member release is not contiguous'. Owner diagnosed the fixture driver
appending .2 to already-real [.1,.2], yielding duplicate successor. Actual
planner/capture data remains correct.

D8 bounded correction accepted: retain/assert/export full actual catalog data,
derive distinct NFS-root compatibility fixture for a driver which constructs
its own successor, with helper/row/expected-set relation bound correctly.
No D7/runtime/schema edit or weakened refusal. Cheap projection/identity/
syntax checks precede one changed aggregate run with fresh watcher; no duplicate
expensive driver run, unchanged evidence reused within its scope. Failed log
and new frozen inputs/outcome remain durable D8 evidence.

V1 qualification-sequence clarification assigned to available architect0:
existing development-short then release-aged mechanism and source/capture/
review boundaries, plus exact supported older-boot/newer-userspace route for
new .2 artifact. Repo/docs/interfaces only, no VM/build/app edit/production
read. If a required interface is absent, name the smallest concrete extension
for lead allocation; no invented framework or claim old .1 receipt covers .2.
D5/D8 continue independent source/check work; final review still precedes long
CI publication/campaign. Current source99270 question remains unanswered.


## Accepted development/release qualification sequence

V1 settled exact selector enum development-short/release and no public runtime
selector. Lead accepted the canonical two tracked phases as an authorized
technical verification/history decision, not another user product gate. D5
selects development-short before first complete source/history/quick checks
and mandatory whole-branch review; only that reviewed push runs the complete
short matrix. After count-closed pass, one qualification-only release-selector
revision gets affected quick checks/same-input artifact identity proof/final
committed-selection and history review, then exact-final-head release capture,
complete1800-second matrix and final CI. Intermediate development revision is
intentional externally consumed evidence provenance, not operator publication
or WIP. No payload/target/artifact change is allowed to masquerade as selector-
only reuse, and short duration never substitutes for release evidence.

D8 release-selected snapshot passed exit0 in~32s after corrected root fixture;
resulti9zwshngw6fd087n9inz35837pv45rhf, evidenceb2f0638e77b7a37409b72ad3a07f9bddc0a254b19ebf30e2788ea24d8b163144.
Main read full332-line existing-check delta/evidence. Before commit, actual
Nix/jq aging expectations must follow selected policy rather than old literal
release1800, while fixed dev/release fixtures remain strict. Main also verified
mkLivepatchContext aggregates all catalog kernels; actual member/oracle/count/
synthetic-capture checks must honor that supported aggregate and select the NFS
set by identity rather than freeze global head/selectedSets1. Same D8 one-file
scope, no new runtime/schema/registry. Related changed-input fixes are batched
before another frozen check; no commit window yet.

V1 older-boot route accepted as documented separate manual manager procedure in
a disposable qualification guest using exact final release capture. Public
252b80df/8c259fc0 is a qualification reference, not an assertion about today's
fleet. Architect/owner0 told not to require private production predecessor
facts for batch creation; final eligibility is bounded by tested public tuples.
Later rollout outside scope requires applicable proof. Only a concrete failure
to reproduce that public/manual route can release the small proposed fixture
extension; no new framework is preemptively added. Design at V1 report70cc68a1
is being narrowly reconciled for this scope wording.


## Prerequisite approval and verification-loop reconciliation

User answered "Approve the required prerequisite" to exact99270/f7 question
call_884550e418ac4bb5872a788284feb751, item0. Updated lead-owned
selection-approval.md records35CVEs/38originalsources, source order and planned
first-correction ordinals. Earlier pending-source passages are historical.
D4b new owner3 assignment11317278-1cde-42dc-ad0e-fc140c36429b releases source
phase without waiting for unrelated D8 checks; isolated vpsadminos-reqsk avoids
incomplete batch directories changing D5/D8 evaluation. D5 owner0 notified of
full final1..4 scope; architect settles existing-schema stage metadata and D6
full-stack compatibility. C3 bounded record package confirmed after prior
dispatch was not delivered; owner1 capacity explicitly confirmed.

Progress response d8-aggregate-verification-loop: current pre-multi-set
diagnostic jg0g12 exited0 in~3m45s and watcher reports no owned process remains.
It is scoped evidence only. Main holds another aggregate until the batched
selector/multi-set diff and cheap acceptance matrix are inspected. Owner4
supplied frozen flake0626673a and snapshotbzdr0s3; current actual2/34/68/76 and
rootcompat1/1/2/10 checks pass. One fresh snapshot aggregate follows inspection;
no repetitive run or implicit policy waiver. No index/commit window granted.


## D4b release, D9 allocation and producer dependency checkpoint

Accepted sufficient architect brief b14c3c9aafa7af73064f7cb5cc417c60558653ca28b42fd230c7cd4e806182b0.
D4b owner3 released for both source splitting and fix-local metadata/oracles:
.3 stable99270 plus non-CVE d691 lifetime preparation, .4 complete99288 lookup
fix naming both.3 prerequisites. Exact final pair tree equality is mandatory;
no new schema. D9 owner2 allocated all nine existing .2 family helper/validator
paths as one compatibility package, original owners retain technical guidance;
D6 stays later, with owner4 capacity confirmed only after acceptedD8.

D8 main inspected full frozen actual-fixture diff and existing multi-kernel
context, verified flake0626673a equality/whitespace, and accepted batched cheap
membership/capture/aging/projection checks. Authorized one fresh Luna/low check
of immutable bzdr0s3, then contingent one-file hook-managed commit; no lock held
while waiting. Previous source diagnostic is scoped only to its own inputs.

D5 producer attempt2 resolved configured module-dependency modpost failure and
reached patched compilation. New concrete blocker: selected99244/30b27450
requires absent guard(no_notify_signal) supplied by unapproved stable
4a52a339587ed193e1d956c9d609283ae3f7a377 (upstream22b7f491be8f93ff72de0a3fe02b8ee9e64d3f21).
It adds PF_NO_NOTIFY_SIGNAL/save-restore and inline signal_pending semantics;
it is not in current35CVE/3BPF authority. Owner0 stopped reruns/no source edit;
architect bounded applicability/transition/minimal inline closure assessment
begins, and owner0 batches cheap declaration/context checks before another
expensive producer. No prerequisite addition or silent99244 scope removal.
Failed build /nix/var/nix/builds/nix-1366470-1904777183/build, drv
/nix/store/bdwbyi9aj5hpyq3w1rw8km6kih6w7iln-lp_612113_2_faf1765bf0d1-1.drv.
This dependency does not block isolated approved D4b or D9/D8 fixture work.


C3 acceptance inspection: r2 remains byte-identical at28d9e1bd; r3 master
60f1e334 has exact35selected scope and valid source/phase/countoverlay. One
stale narrative conditional count found:27currentconditional minus2SCTP
conditional=25other, not26. Owner1 retains narrow record correction before
final acceptance; frozenfragments/r1/r2 unchanged. Underlying-source-evidence
wording also clarified so r3's additional99270selection change stays explicit.
No application work or review gate added.


C3 final accepted r3 digest1620a828bd72ce5fff649ee8ab81456321339c094a067d11da8c9b3558d58067;
r2 historical snapshot28d9e1bd byte-identical. Exact35approval scope, remaining
conditional27-2SCTP=25 and underlying source-evidence wording inspected; no new
source authority or qualification claim. C3 owner1 now has no executingpackage.

D5 cheap added-call/guard/macro screen across all remaining payloads found only
missing no_notify_signal; same-payload helpers and target guards accounted, not
a compilation proof. Main authorized one frozen diagnostic-only subset producer
with99244 held (32fixes/35payloads/32oracles), shared33candidate untouched. Useful
compiler/closure evidence for independent fixes while arch assesses4a52; no
final qualification, capture or scope-removal claim. Expectedproducer work only,
reassess at10min/failure, no repeated expensive run absent newdiagnosis.
Main-authored .1 operational paragraph correction removes obsolete global
'onlybatch1' claim while retaining release-1 scope and qualified-stack boundary;
final target-page writing/fidelity pass remains after finalfacts.


D4b source milestone accepted: main verified Linux split tip564f9982a87625e006b8465bdb4a7deb51cf55e0
and tree944294468718afc9b6683a7f37e448f05d89596c, clean worktree, five-function
lifetime provenance and scoped source diff. Owner's canonical-pair full-tree
equality/binaryhash ab66f3c9 and15fileinventory satisfy source milestone only.
Both isolatedworktrees registered; checkout hook failure reconciled after
registration completed, no duplicate add/removal. Owner3 continuesfixlocal
authoring and hook-managed own-isolated-worktree commits; no mainindex use or
app publication before finalreview.

99244 finding checkpoint: architect found semantic stableparent4b47107f1a80c809c80093e872bcaccdbae13db4
also needed before4a52/30b. Frozenprimaryjoin identifies4b asCVE-2026-99249,
first6.12.115. Earlier corefragmentclosure-only relation is superseded by
exact-target wakeup/signal-state reasoning, not by default suspend exposure.
Proposed conditionaltwofunction adaptation still under finalbounded source
assessment; no sourceapproval for4b/4a52. If approved,36CVE+4nonCVEprereqs=40
originalobjects, but currentauthoritative scope remains35+3=38.


## D8 accepted and D10 exact-source decision pending

Progress response d8-aggregate-verification-loop: resolved for D8 by inspected
batched frozen flake0626673a, cheap per-set selector/membership/identity tests
and ONE final bzdr aggregate exit0 in202s. Main verified log11e66499, checkdrv
xp0gvr1, result46s92m9, evidence3faee0de and exact one-path commit93b226b6984713c7853298cbd51f9ea2576183af
(parentd0633e1,tree5c5daa33). Check graph contains synthetic command scripts,
not kernel/producer/VM. Index/process released; no push, localahead6. D8/D7
unscoped subjects to reword during final logical history consolidation, no
immediate repeat amendment. Final4member/current-input and release evidence
remain later changed-input gates, no blind rerun or runtimeclaim.

Accepted completed D10 source finding design0b5cf1fcfcede22187278270337433f9fd629b31292d9f3bc62d320db81f3287.
Proposed4b/99249 ->4a52 ->30b adaptation limits runtime to zap_pid_ns_processes
and staticdo_wait, target unusedflag0x00800000 with maskedrestore, same-module
per-task forward/reverse; exact emitted closure and asynchronous consumer audit
remain mandatory. Broad globalheader/707caller replacement is unsupported.
User asked via asyncchoice to approve exact99249/4b and4a52sources or hold99244,
explaining requested guide's substantive-prerequisite gate; question pending.
Until affirmative response, authoritative selection remains35CVEs+3nonCVE=38
sources, not proposed36+4=40. No nativeupgrade/merge/rollout/advisory/lifecycle
authorization. Owner0's diagnostic subset remains separate and targetpage99244
blocked/notdelivered. D4b/D9 independent work continues.


D5 diagnostic bounded checkpoints: at10min owner0 reconciled the single frozen
producer's original PTY as CPU-active in expected reference-kernel linking;
at~20min the same handle advanced past the long configured-module linker into
its next make phase (newprocess~38s). No new compiler/source/dependency error,
unexpected native-kernel derivation, duplicate run or input change. Continued
execution is supported by observed stage progress. Next boundary remains
module/inspection result, concrete failure or no-progress/duration reassessment.
Diagnostic32scope unchanged, no final33claim/VM/push. Pending user99249/4a52
source question remains separate.

D9 first milestone: capacityconfirmed/solepackage, exactninepaths;5helpers+4
validators now use supplied contiguous .1..tip including.2 atindex1, every
identity and forward/reverseboundary checks.48 positives across24entrypoints
and25representativefamily negatives pass, no false receipt. Main verified
nine other network fixedprofile wrappers import changedcommonowner, so full
connectedinventory is33not24. Owner2 instructed to addonly18missing2/4member
network cases (or direct alreadytested equivalent wrapperbinding evidence),
reuse48+25successfulscope, no VM/aggregate/producer/newfiles. Formatting,
renderedsyntax, unchangedoperationtoolidentity/hash/evidence remain before
readyforwindow. D8windowreleased; no currentmainindexowner.


D9 quick-check packet accepted for short indexwindow: evidencebe45805a, literal
33entrypoints/66positive2/4memberruns plus25representativefamilyrefusals,
operationtoolsunchangeddrv/outputidentity andexact9fileboundary verified. Main
inspected representativeCeph/sharedvalidator dynamicforward/reverse/identity
diff; fullindependentreviewlater. Owner2mainindexwindow nowgranted/stage9only,
hooks/logicalcommit/reportthenrelease; noadditionalaggregate/producer/VM/push.

D4b15filecommit312067e9 inspected exactparent/tree/pathboundary andmetadata.
Narrowacceptancefixrequested: .3nonCVEcleanup-preparation descriptor mustname
.3migration-timerfix as semanticprerequisite; .4already namesboth. Owner3
amendsisolatedappcommit withmetadataonlyquickchecks/hooks, payload/source
bytesunchanged. No mainindexconflict. Allotherreportedsource/operationfacts
acceptedforhandoff, actualemittedclosure pending. Architectaskedforroutine
D6phase-independence clarification torelease isolatedshared3/4authoringafter
correctedD4b whileD5/D9complete; fullcatalog/build/capture dependenciesremain.


## Accepted D4b/D9 and terminal diagnostic32/compiler packages

D4b acceptedcorrectedde6722fc9aa38a75a07ecdbd284e349d88b3a13a/tree07a41715;
mainverifiedoneprerequisitefieldold/newdelta andevidence2c52af93. Source/payload
bytesunchanged; owner3isolatedwindowreleased. D6assigned owner4completephased
package315807a7; sufficientbrief94026ae1, phase1six isolatedsharedfilesdirect
checks pass. Phase2 waits acceptedcoherentD5/D9 beforetransfer/fullcatalog/page/
producer/capture/review/matrices. Nofake.2/catalog/artifact inphase1.

D9 acceptedbe850f6b027d42a1816d5d1d865a821b67559fd5 parent93b226b, mainverified
exact9paths/diffcheck/evidencecff90c64/indexempty; no push. Hooks passedcleanB4
toolchain, 73-80charbodywarningsallowedunderworkspace80rule; noextraamend.
Clean93devshellstoppedbeforehooks onknownincompletecatalog, not repeated.

D5 diagnostic32 TERMINAL exit1, drv j3vncfszrbklz96zw0j58xck7m672gmb. Both
orig/patchedconfigured builds completedall32sources/dependencymodules. Kpatch
create-diff-object refused unpatchableLOCAL __do_sys_pivot_root for98985; no
module/structuredinspection/closureemitted. Retainedbuildnix-2442574-2623988479,
logba6dc9e4. x64/ia32wrappersareGLOBAL+patchablebutunchanged. D11architect
boundedwrapper/helperfeasibility includesallABIandtailcall/active-frame proof;
no code/sourceadaptationyet. Pending99244questionremainsseparate.

Knowncompilerclosures nowbatchedbeforeanotherexpensiveproducer/aggregate:
D5COREdo_coredump/propagate_mount_busy/finalnamespace; D12BPFexact15vmlinux
redirects withconservativeshared4fixgroupownership ratherthan fabricatedminimal
partition, frameworkunamecallbacks excluded and11CRCwarningsretainedasfinal
import/relocgate; D13storage3metadatachanges (mon_dispatch,2cephxcallers,
client_has_state), new__ceph_x_decrypt carriedcode notredirect; D14network
semanticTC/bridgeclosure,namechanges,newhelper/new__msgdata distinction.

D14directboundedordinarysourceadaptation preference: avoid unrelated
register_netdevice/skb_try_coalesce pureWARNline churn usingonlyblankline
balancingwithin2alreadychangednetworkfunctions; canonicalCtokens/meaning
preserved, truthfuldownstreamsourceandformat-patchidentity required. No#line/
compilerflag/ignore/newsourceexception. Uncompilednarrowerclosureisexplicit
predictionuntilaffected-objectorcentralproducerproof. Final.2stillneeds
resolved99244andpivot plusfreshcompleteartifact; no silentselectedfixremoval.
Allmainindexwindowsreleased, domainmetadataeditsdisjoint; shortcommitslater
leadsequenced, no fullproducer/aggregate loop whileknownissuesunresolved.


D6phase1 acceptedb212ebb554ff7904c918c4e71ee5177f065c0111 parentde6722fc/treeab1e3b79,
mainverifiedexact6newfiles/178lines/defaults/cleanindex/whitespace andevidence
8e8bcc95.15D4bfilespreserved, source5/2unions/prerequisites/CVEsright. Own
isolatedwindowreleased. Phase2held oncoherentacceptedD5 despiteacceptedD9;
noff/rebase/catalogsynthesis/page/producer/capture/VM/push. Ownerevidence
phraseclarification 'noexistingproducerinput changed' requestedonlyforexisting
inputs, since6newfilesdefinefuture3/4metadata; noimplementation/retestgate.


D11 early concretefinding: pinnedkpatch0.9.11/revbea635f provides kpatch-syscall.h
forunpatchablesyscallbodies. ConditionalrouteusesexistingKPATCH_SYSCALL_DEFINE2
withnewinternalhelper andbothconfiguredx64/ia32wrapperredirects (X32off).
Nativewrapperscurrentlytailjump, soforwardoldcalls mayretainexposureuntil
return; reverseadaptedwrappersmustretaintrackedcall/returnframes overhelper.
Finalbriefsettlesno-sibling-callsourceattribute/bothABIs/ELFandactive-frame
proof/correction-scopequalifier beforeowner0D5causedimplementation. No new
correctivesource/tool/globalflag andno furtherproducer authorizedyet. Published
CORE2904/waitid43db mustremainimmutable; separatepivot-sourceauthority planned.
D6evidence-only wording corrected to 'noexistingproducerinputchanged'; final
digest eed444966feedfb4d198e1d8515231fa2f1ebd3f0653777b3d35648e7f235b2b.


D13 quick packet accepted: mainverifiedexact3descriptor8+/3-diff, be850parent/
emptyindex andevidence0700de76, output.kpatch.funcs1+2+1records/newhelperPC32
callers, originalpackagedtargetnamesunique0 andsixfix7tupleunion. Mainindex
shortwindowgrantedowner2only3paths, cleanB4hooks andlogicalcommitthenrelease.
PeerBPF/network/D5paths preserved; no extraaggregate/producer/VM. Finalmodule
imports/relocs/newhelper/captureproof remaincentral gates; no runtimeclaim.


D11 sufficientbrief0d14bbd184691b534c180070270b1788dec44baacf196e59be25fe452da93aa3
read/accepted. Owner0explicitlyparkedD5/noactiveprocess andconfirmedcapacity,
nowexecutescompleteD11: separateLinuxpivotfrom1dfea, immutableCORE2904/waitid
43dbpreserved; exact3c2441 +pinnedkpatchsyscallmacro+localGCCno-siblingcalls.
TwoABIwrapperredirectsonly, focusobject/create-diff+decode/call-return proof,
newhelpersinternal, oldnativecall exposureuntilreturn explicit. Pivot-only
shareddefault/page updates includedinD11 whileotherD5actionsremainparked.
No fullproducer/VM/sourceadditionapproval needed forordinaryapproved-source
adaptation; finalreadiness/sourceclosure gates notwaived.

D13 accepted756f2969b73578ee88c6c9c42c5331ca50cbf467 parentbe850, exact3paths
8+/3-/whitespace/indexempty verified, finalevidencea666fe99. Hooks pass, 73-80
bodylinewarningsallowed, noextraamend. Owner2no nextexecutingpackage.

D12 maininspectedpacket2987fd1d/4descriptor15sharedgroup; metadataquickchecks
accepted, no artifact/safetyclaim. FourpathmaincommitwindowgrantedafterD13
release. MainnoticedSystem.maproleprecision: packagednativepskiSystem.map
hashc969921f matchesfrozenpacket, all15exacttargetnamesoccuronce (mainread
assertion). Evidence4602dcmapisretainedreferenceinputandmustbelabeledby
actualpath/role; no incompatibility inferred. Owner1correctsevidence+review
beforelongcampaignordering, thenhooks/commit/reportrelease. ElevenCRCwarnings
andnamedoperationbranchcoverage limitationsremainfinalreview/inspectiongates.


D11 milestone: owner0sourceauthority publishedon datedlinux-pivot-root ref at
6d5a58005bd774f93600580925517da48d4842be from1dfea; CORE2904/waitid43db
untouched. Exact3c2441 +pinnedmacro/localGCCscaffold8+/8-/balancedlinepositions,
payload94e791e9/blob3282a48c. Focusedconfigurednamespace.o/create-diff exit0:
onlynew__kpatch_do helper and2x64/ia32wrapperredirects, unchangedABIdecode,
call/helper/returnthunk andno tailjump forboth, sympos0. No wholeproducer/module
VM/captureproof; retainedfailedtreepreserved, ignored .d11-pivot-focus stores
objectlogs. Source/payload/focusedproofacceptedformilestone pendingfinalpacket.

Mainuser-facingwriting/fidelitypass deliveredliteralpivot coverage/conclusion/
fixtable/qualification/active-callparagraphs8c8c7a3f. Preserveauthoredunqualified
status andpreactivationnativecallscope. Removedstale35canonical+1adapt count
usingmappedsourceauthorities; correctedhistorical 'catalognormalizationpasses'
claim tocurrentpendingwholecatalog/module status. D11appcommitboundary ONLY
pivotpayload+descriptor; sharednewdefault andpageareparkedD5draft, remain
unstagedforcoherentlogicalassembly. D12currentindexwindowstillownedowner1;
owner0finishesstaticchecks/evidenceandreadyreportbefore2pathwindow. Whole
targetpagepassremainafterfinalfacts, no fullbuild/aggregate rerun.


D11 ready2pathpacket2b575b9 acceptedafterexactdescriptor/payload94e791e9/focused
admission+12uniquehelperimports anddirectmetadata33/36/33 normalization. Main
writingliteral6snippetsapplied/factcompared; sharedpage/newdefault remain
unstagedforparkedD5. Strictdocsrenderpass actualdirtysourcewithdeclaredB4tools.
D14 ready8pathpacket7ce62082 accepted aftermainreadsourceblankonlyproof and
4affected-objectcomparisons exit0: canonical23redirects ->adapted21, removes
onlyunrelatedregister_netdevice/skb_try_coalesce; trueTC/bridge/newhelper/data
gatesretained. SameCtokens/linepositions/provenance/sourceapplyproofpasses.

CurrentmainwindowownerD12hasnotyetreportedrelease; mainrequestedone safe
checkpoint507a62ee accountingcommand/effects. Emptyindex/HEAD756doesnotrelease
ownership. Nextorder explicitlyD11two paths thenD14eightpaths; neitherstages
untilgrant, no redundantchecks whilewaiting. D14mayindependentlypublishONLY
exactdatedLinuxnetworkclosurefeature5c8e1987afterfreshrefs/cleanproof/no
pre-reviewlongCItrigger, remoteequalitythenrecord. OSfeaturepushstillheld;
no finalnative/backportsref/defaultintegration/VM/wholeproducer.


## D12 unused index window: identity preflight failure found and resolved path

Rootreadownmember1thread01a1ee21-807d... aftermissingwindowrelease. Its
20:50:49Z/20:53:57Z/21:26:17Z finals stopped atdev-sessioncurrent fromWORKSPACE
ROOTwithbothmarkersabsent; theywerenotforwardedwithreport_to_lead. Every
turnprovednoevidenceedit/stage/hook/commit/process; grantedwindowunused,
HEAD756/indexempty. Earlierready state didnotproveusableidentityorcompletion.

Rootindependentlyran marker-freecurrentfromcanonicaltrackingdirectory
work/2026-11-18-livepatch-backport-process ->exactboundslugexit0. Member1
instructed2e743233 torepeatwiththat explicitworkdir andmatchYOURtrusted
developerbinding (CWDalone/copyofmessageisnotownership), notforceresultwith
literalmarkers. Thisisexisting supportedresolution, notteammode/accesschange
orleadimplementationtakeover. Ifstillfails, reportidentityblocker viaownbound
reportchannelwithoutrepomutation. D12windowremainsreserveduntilactual
commit/reconciledrelease, D11thenD14wait. Lesson already documented in
[marker-free retained member](../../notes/dev-workspace/2026-11-03-marker-free-member-current.md);
no duplicate workaround/framework needed. Userinformedofcause/noeffects.

D14Linuxpublicationacceptedreceipt: exactdatednetworkclosure5c8e1987 onSSH
remote, newnonforcefeaturebranch, no repositorydefinedautomationtrigger;
1dfeaancestor/twopathdelta/cleanproof andfreshremoteequalityrecorded. Evidence
fda208a372af6c59ca554e921468b5f259cfb50f0925a79c359c53175c4543cd. No
OSfeature/default/nativeversion/finalbackports mutation, payloadbytesunchanged.


D12 finalacceptedc432ce29f3920a331b5446e5d4c6532d2fab9f3e parent756f2969;
mainverifiedexact4paths/279+/6-/whitespace/indexempty andevidencea2e9ac52.
Memberreproducedcanonicaltrackingmarker-freecurrent matchingtrustedbinding;
noactionduringearlierfailures. Nativec969mapvsretainedreference4602roles
corrected, quickchecks->finalreview->longcampaignorderingexplicit. No push/
artifact/safetyclaim, same15group/11CRC/gaplimits.

D11two-pathmainindexwindowgrantedowner0e2962876 oncurrentc432ce29, source
payload+descriptoronly; sharednewdefault/pageunstaged, D14nextafterrelease.
No blindrepeatchecks/builds; fullD5resumptionlaterafterD11accepted.


NextD5resumption acceptancecheck: originaldiagnosticnamespaceobjectabortedat
pivotbeforefullyanalyzingothernamespacechanges. Pivot-onlyfocused2wrapper
admission isnecessarybutnot fullnamespaceclosure. Beforeanotherwholeproducer,
resumeD5withsmallfaithfulcompoundfs/namespace.o originalvsassembled namespace
payloads (pivot+recursivebind+lockedexpiry) andexistingcreate-diff, thenfinal
COREredirect/newhelper/entrymapping. Thisusesexistingobject-onlyroute tocatch
anyhiddenunpatchableentry/inlinecaller/linechurn atfailinginterfacewithout
repeating~30minreference/linkbuild. Itis centralafterD11accepted, notqueuednew
workonbusyD11ornewsourceauthority. Othercompiledstorage/BPF/networkevidence
reusedforunchangedinputs; finalwholemodule still neededafterallsourceissuesbatched.


D11accepted67c4aa3837de6b3a3eafd741da8ab58ca9f911e8 parentc432ce29; main
verifiedexact2paths/71+/12-/whitespace/indexempty andevidence4df7251d. Pivot
payload94e791e9/source6d5/focused2wrapperproof unchanged, sharedpage/default
unstaged. No push/wholemodule/VM/captureclaim. D14eightpathwindowgrantedowner3
0bc69ccd on67c4aa, D5independenteditsdisjoint/noindexwhileowner3works.

D5explicitlyresumed7bba043c afterD11accepted/owner0closedpriorpackage and
confirmedcapacity/currentbinding/roster. COREdescriptor+sharedunion and
faithfulcompoundnamespaceobjectcheck next, no wholeproducer/aggregate/VM or
new99244prereqsource. Anyhiddenunpatchableentry/materialABI/stateissue gets
boundeddesignhandling, notignore/force. D14source21tuples tocohereaftercommit;
D12/D13alreadyaccepted. D6phase2waitscoherentD5/sourceoutcome.


D14accepted5fc9443dd552df786d2d094df2f6d818d9d41921 parent67c4aa/tree7fab752a,
mainverifiedexact8paths/96+/22-/whitespace/indexempty andevidence9be504c9;
bothadaptedpayloadhashesunchanged. NoOSfeaturepush/module/runtimeclaim. All
mainindexwindowsreleased. Owner3allocatednarrowretainedD4bsourcepublication
follow-upaftercapacity: exactdatedreqsk564f9982sourceonly, noapp/code/compile
action, existingproof/automationcheck/SSH/freshremoteequality/receipt.

ArchitectallocatedboundedD6phase1bverificationindependencequestion59d0bb54:
canalreadyapprovedreqsk5objectsourceadmissionuseexistingdisposableobject-only
routewhiledistinct.2sourcegatewaits? Noauthor/buildbyarchitect; verifyactual
producerbaseline/sourceorder/typecompatibility, nofake.2/fullcatalog/module/
capture/VM/page. Ifsufficientlyindependent, leadreleasesowner4sameD6package
forfocusedcompilerdiscoveryonly; fixlocalmetadatakeepsowner3, shared3/4owner4.
Thisisboundednecessaryclosurework, notnewframeworkorprerequisiteavoidance.


D4b sourcepublication follow-up accepted: dated Linuxreqsk ref nowpublished
exact564f9982a87625e006b8465bdb4a7deb51cf55e0, nativebase1dfeaancestor,
clean5filedelta/tree94429446/binaryunionab66f3c9 and3payloadhashesunchanged.
OrdinarynewSSHbranch, no automationtrigger/default/native/finalbackports/OSref
change; memberfreshremoteequalityreceipt evidence
d67c261ace977a88a4b7579244302313007821061357595f892591fe86e2e398.
No source/helper/app/index/build/VM action; owner3follow-upcomplete, retains
fixlocalreviewownership. Thisisdevelopmentprovenance, notqualifiedoperator
release or defaultdelivery. D5COREcompoundobject andD6phase1bindependence
brief remaincurrentindependentwork; 99244sourcequestionstillpending.


D6phase1b brief880d2a16579dd5917539a6adf96a1366a09d4b9c8ecc3326cc0f4ac523cbf363
read/accepted andowner4samepackage released216ab625 aftercapacity/current
verification. Per-batchproducerbaselineconfirmedfromcode: nativeoriginal vs
onlycurrentbatchpatches, notprefixpatched. .3f7+lifetime threeobjects, .4lookup
onlytwoobjects. Existing5cmddependenciesexcludegso.h and.2nonefiveCs, layout
neutral; futureinputchange triggersreaudit. Exactconfiguredsavedcommands,
headers/dev/vmlinux/symtab/Module.symvers/objtool/pinnedCDOempty6.12flags;
separate disposable.3/.4outputs, no retainedtreewrite.

Phase1bonlyprovisionalredirect/helper/clone/entry/import/reloc/datadiscovery,
no create-klp-module/link/vmlinux/fullproducer/catalog/page/capture/VM/push.
Owner4sharedexpectations+probe, owner3fixlocalchangesafteracceptedhandoff.
Nativeoriginalcopieshash-verified; freshpatchedobjects; freshLuna/lowor
visibleactiveparentfallback,10min/failure/progressreassessment. Source35and
99244gateunchanged; fullphase2waitscoherentD5 andallfinalartifactgates.


D5compoundnamespace+sourcecheckpointaccepted evidence8d160346: exact6redirects
(do_move_mount,path_mount,path_umount,mark_mounts_for_expiry,2pivotwrappers),
2internalhelpers/check-for-nsfs+pivhelper, preservedABI/callreturn,29global
importnamesuniqueModule.symvers. Sourceonly/focusedobjectproof, notmodule.
COREmetadata17inclheldzap +BPF15+storage7+network21 =60configured,59established;
pageexactmatchmissing0/extra0for59,held99244excluded. Source36payloadapply
currenttree6c49abfa exacttarget30files/+437/-190, source-recordSHAcorrected
09d9946ddbaab52a55ba7b9394c908a8e4ddda54cdf88b1781dd8bb2817174d9.

Mainindependentexistingtreecomparisonfoundinitialsourcecounts21/+272/-130
usedwrongbaseline: oldtreee0b553fa vs1dfea actually30/+432/-181. Old->newdiff
ONLYthreeexpectedadaptedfiles(fsnamespace/dev/skbuff),5+/9-. No lostpayload;
incorrectinitialstatsnolongerverification. Owner0correctsevidencehistorylabel
andstalecurrenthead/ownershipsummary, no repeatedsourceapply/compiler.

D5FOURCOREmetadata-onlymainwindowgranted3c59f7f0, exact4inspecteddescriptors,
cleanB4hooks/logicalcommitthenrelease; shared3newcatalogfiles+pageUNSTAGED
untilsource/producerwholeassemblyready. CurrentD5notcomplete/qualified, user
99249/4a52decisionstillpending; no wholeproducer/aggregate/VM/capture.


## 2026-11-19 source approval and CI scope addition

User: "yep, add the prerequisites", after the explanation of exact 99249/4b
and 4a52 inputs for selected99244. Approval receipt updated and exact36-ID
table verified; 40 original sources =36CVEfixes+3BPF+4a52. User immediately
required existingkernelpatches rather thaninventedfixlogic. Main disclosed
that proposedtwofunctionlocalization is adaptation, notverbatim application.
Owner2 D10 startscanonicalupstreamchain/sourcefaithfulness first; material
semanticdifference orunprovennarrowing stops, no silentnewfix.

Architect0 E1 assigned existing CI/workflow/test-framework design for normal
regressions on affectedkernel+activecapturedstack, retaininglateststableCI
andresourcebounds. No suiteclone/newrunner/captureengine bydefault. Test
fixtureeligibility/reboots/activationidentity/exclusions/countclosure require
evidence. No CI/workflow authoring before sufficientbrief, no longcampaign
before final committed quickchecks and independentreview.


## 2026-11-19 C4 / E1 / source admission checkpoint

C4 accepted at r4 digest1f3ca7f7: root compared all36 CVE/source/release rows
to selection-approval.md, verified preserved r3 digest1620a828, count arithmetic
and whitespace. E1 architect brief12525de9 is accepted; complete implementation
assigned to owner1 with saved settings/access, after C4 report and fresh capacity
confirmation. Ordinary CI remains latest-stable by default; affected-target
regression is serial and binds the exact captured active stack on every boot.
Existing dedicated qualification stays separate. Eligibility/exclusions must
close against the ordinary ci set, with no suite clone or hidden coverage claim.

D5 CORE commit8b2a582 accepted: exact4 descriptors, parent5fc9443, indexempty,
evidence2fbcaa11. Shared catalog/page remain unstaged; no final module exists.
D10 Phase-A source-faithfulness release accepted from reported canonical
4b->4a52->30b reproduction and bounded synchronous/async consumer trace.
Canonical finaltree24942c90 and localized7d8430b differ explicitly; no new fix
algorithm is inferred. Owner2 retains fix-local source/app/focused-check ownership
and owner0 alone integrates accepted shared metadata. report_to_lead rejected
owner2 as inactive despite exact current and roster membership; direct same-session
report arrived. Explicit actual-sender CLI routing was specified without team
reconfiguration or adopting lead identity. Source/access authority did not change.

D6 r4 object probe terminalPASS in53s: exact five objects/CDOs, expected5+2
redirects with unique target/PFE/sympos0, no new helper/clone/data inventories.
This establishes provisional object admission only. Prior r1/r2 input-role and
r3 disposable argv failures emitted no object/CDO evidence. Owner4 finishes
compact evidence without another run; full module/framework import/relocation
inspection and actual integrated-D10 dependency/header re-audit remain later.
No new index owner, whole-producer rerun, aggregate, VM, OS push, merge, rollout
or lifecycle action was performed at this checkpoint.


D6 phase1b final packet accepted: evidence1501ba588def2125d07a8d6d90d82072f8f19555e61d31f5eed070aeb5866399,
isolated clean b212ebb/treeab1e3b79. Root read the phase1b input-role, native
per-batch and stopping contract and checked raw target-entry/import/local-KLP/
allocated-nontext/output-provenance summary hashes. No extra redirect/helper/data
or descriptor amendment. Owner4 retains phase2 explicitly parked on coherentD5
and actual integrated-D10 dependency/header/shared-representation re-audit; no
full-module/framework/.klp closure or runtime proof is inferred. Probe terminal
53s, no owned process or index/resource remains. Owner0 was informed and will
preserve this evidence without a repeated object run.

Owner3 also reported report_to_lead active-member refusals despite exact current
and roster membership. Explicit actual-sender same-session CLI routing supplied,
as for owner2; no session identity/team/access change or new runtime-fix scope.
The ordinary implementation/file ownership boundaries remain unchanged.


E1 boot-gate refinement accepted at design539a5ee0. Existing postBootCommands
is types.lines; ordinary manager automaticLoad precedes lib.mkAfter gate,
and stage2 invokes that child hook before exec runit. Refusal must print/retain
its reason and force the disposable guest reboot with a non-returning fallback;
a bare child exit would let stage2 start runit. No production stage2/runit or
canonical test-shell transport body changes are needed. Owner1 received the
accepted refinement and exact focused ordering/success/refusal/nonreuse checks;
runtime proof remains later. Owner3's explicit actual-sender CLI report validates
the reporting workaround; no source/descriptor/evidence amendment or new package.


Architect D10 qualification reconciliation accepted at design3310b722 after
root verified the digest and new bounded interface/check section. Exact source
approval is resolved; existing faithfulness/closure/transition stopping rules
remain. E1 subset comparison confirmed: full filtered plan JSON/global counts
may differ, but each selected set must retain identical qualified source/target/
ordered release/producer/output/module/hash identities. This matches the main
process prose; no new implementation scope or check rerun is needed.


D5 central draft accepted at evidencedf5bde4e: exact4b/sharedfix ownership then
localized4a52 and existing30b, do_wait+zap expected pair, separate99249/99244
coverage and current unqualified/unavailable status. No final counts/tree
or catalog normalization is claimed while D10 files are in progress. Whole
producer and page writing pass remain pending complete accepted inputs.
Stopped toolchain-realization attempt produced no formatter result. Owner0's
subsequent direct D8-pinned nixfmt1.5.0 check passed for all three central Nix
files without changes or shell/catalog evaluation; current evidencef203ced9
matches the received receipt. Required final Overcommit/commit-message hooks
remain pending the coherent window. E1 selected-per-member capture contract matches dedicated
qualification; no separate per-test equivalent module is admissible.


Post-D10 D6 delta reuse audit accepted at evidence047136d5. Root verified
digest/full new section/clean isolatedb212 tree; exact acceptedD10 changes have
no intersection with frozen865reqskdeps and no relevant header/layout/tool/
command change. No repeated compilation/CDO or descriptor correction. Reuse
is provisional and D10-delta-only; owner0 must supply full .2 tree/path/header/
dependency intersection from its single complete replay before phase2. That
existing handoff requirement was reconciled directly, with no extra replay or
new build permission. Owner4 retains parked phase2 ownership.


D5 coherent pre-producer packet accepted ataf6ce13c. Root checked saved plan/
catalog hashes, counts, empty function-key/ownership/page maps and source replay
receipt; the unsorted function JSON diff is ordering-only and the exact key diff
is empty. Actual release2=34fixes/38payloads/34oracles/61unique expectedfunctions;
set.1-.2=35oracles/70coverage/78rows/8generic. Exactnative replayd78006da
changes31paths,+469/-193; onlychangedheadergso.h and empty full865reqskdeps
intersection. Owner4 independently verified retained path/count/header artifacts;
canonical promisor lookup lacked the disposable composed object and was stopped,
without fetch/replay or new content/module proof. Owning retained replay repo/
ledger is the temporary authority, not the remote canonical partial clone.

Required main page writing/fidelity pass supplied: correct stale normalization
claim, add both D14 downstream adaptation authorities to coverage/source mapping,
keep exact PIDNS prerequisites/order, clarify unqualified index rows, require
affected-target ordinaryCI and state no actual freezer/suspend-cycle claim.
Preserve .1 historical receipts, pivot in-flight limitation,99298state precondition
and all activation/reversal/recovery contracts. Owner0 four-path central short
window9d31fa4e begins after affected agreement/strictdocs checks; no producer or
OS push. Source-only D6 phase2 brief95370491 accepted: committed coherentD5
permits reqsk rebase/transfer/fullcatalog/page authoring without a .2 artifact.
Full artifact/inspection/capture/review/runtime gates remain separately held.


D5 central SOURCE commit2c34e4ce accepted: parent72e9b020, exact4paths, all
finalfile hashes/mainprose/coverage/prerequisite/adaptation mapping verified,
strictMkDocs and requireddeclaredhooks passed. Directhook environment requires
Bundler child setup (RUBYOPT=-rbundler/setup); initial ambientRuboCop selection
is not pass evidence. No bypass; final evidenceb20c8126. Mainindex window
released; no OS push or final H claim. Owner0 artifact continuation explicitly
parked under retained D5 ownership.

Owner4 D6 source-only continuationad72417a released onexact2c34 under
brief95370491: confirmcapacity/identity, rebase accepted21reqskfiles from
d063/b212, preserve all bytes/Linuxsourceauthority, full .1-.4 normalization/
lineage/source first-correction coverage, required mainpagewritingpass and
sourcechecks/commits. Isolatedindex/rebase window granted; maintransfer awaits
explicit receipt/release. No sourcephase artifact realization/capture/VM/push.
Separate cleanfullH artifact/review/qualification gate unchanged.


D6 source rebase inspected: isolated540c2fee/37f7fc06 descend from2c34;
all21 .3/.4 paths byte-identical to oldb212, onlytargetpage dirty. Required
mainwriting/fidelity pass e39713bd returned for allthree suppliedparts: allactive
oracles, sourceprepCVE identity without claiming CNA-unassigned, native-per-batch
build baseline, exacttuple/unhash retry semantics, authored/unqualified firstfull
correction, strict3->4 and reverse removalbefore3disable, corruptedtimer-state
recovery rather than a blanket armed-timer precondition. Protected sources/IDs/
links/current.1 receipts/pivot and99298qualifiers unchanged. Existing isolated
sourcecommit grant covers affecteddocs checks/hooks/pagecommit after corrections;
maintransfer and allartifact/runtime work remain held.
## 2026-11-22 K4b VMX eVMCS source review

- Source package: Linux `2ae90e8d975e76bccfae0775ef2e032a240d537d`
  (tree `476ade9c3dfc6c1a36054f6952d012a0d3ba01f9`) and application
  `8bb0023ab61a291803814071c0c286bc8774017c`
  (tree `7c0005398c50bf7149ba2a8fe131260a75e1fbed`).
- Risk: high, because the change affects kernel/module livepatch dispatch,
  forward/reverse convergence, late module attachment, and eventual host
  deployment behavior.
- Mandatory review: retained `reviewer0`, saved
  `gpt-daybreak-blue-latest`/`xhigh`, purpose `review`, read-only. General,
  Architecture/repetition, Scope/proportionality, and Risk/compatibility lanes
  reviewed the complete Linux and application histories plus the affected
  VMX delta. Report `7c8d93ef-3a40-48bb-b89a-2ae90e8d975e` found no Blocking,
  Important, or Advisory findings.
- History: eleven unchanged canonical KVM fixes plus one consolidated Linux
  adaptation owner; one common KVM payload owner plus one consolidated
  application adaptation-payload owner. Prior adaptations are backup-only
  siblings, with no active fixup/repair stream. There are no migrations or
  repeated dependency/channel/input/generated-metadata update streams.
- Disposition: source-only VMX component accepted for a separately bounded
  `vmx/nested.o` rebuild, Intel diagnostic-parent refresh/admission, and VMX
  CDO. No module, artifact, runtime, publication, integration, deployment, or
  rollout authority follows. MMU and all remaining comparisons stay held.

## 2026-11-22 K4b VMX hardware-check closure stop

- The reviewed 13+4 conversion built exactly one patched constituent and
  refreshed only the Intel diagnostic parent, but the reuse-only admission
  stopped before CDO on nine additional `__kvm_is_using_evmcs` jump entries.
- All nine map to the compiler-inlined `nested_vmx_check_vmentry_hw()` path;
  native49, the other 48 patched objects, non-Intel parents, and accepted
  x86/regs/SVM CDO outputs remain reusable and unchanged.
- This is a substantive emitted-source boundary, not a receipt or launcher
  defect. Architect package `K4b-VMX-HW-CHECK-EVMCS-R1` is restricted to the
  retained object/source/call graph and must settle the complete local mapping
  before a new committed source package and affected review. No rebuild or CDO
  is released; MMU and later comparisons remain held.
- Architect design `aaae170fbcbf5b7f27daaa1abbe747bc11a255a720758cea3690280432dfdb67`
  count-closes the original 17 sites plus nine inlined hardware-check
  operations. The accepted source boundary remains `vmx/nested.c` and the
  existing canonical payload: add local 32-bit accessors, pass the already
  cached key value into the sole private helper, preserve operation ordering,
  and introduce no new provider/import. Source commit and affected review must
  complete before the next one-object/Intel-parent/CDO diagnostic.
- Source package completed at Linux
  `6c9485a4d3731686dac31a21d65798bfd0e61069`/tree
  `1df3c13d9ae142295e0df193db96d5e551675f90` and application
  `3d5c4e77e8349dce5df41dd1b66ecd0d82ba56d8`/tree
  `bbe2c2605b817f158c194a62fa96899fc75dfee9`. The exact one-file source
  delta, canonical payload, replay, strict checkpatch and declared hooks pass;
  mandatory affected review is assigned to retained reviewer0 under report
  request `3158847f-519b-42ef-a2bd-6c9485a4d373`. No compiler/CDO work is
  released while that review is open.
- Retained reviewer0 (`gpt-daybreak-blue-latest`/`xhigh`, review, read-only)
  completed General, Architecture/repetition, Scope/proportionality and
  Risk/compatibility review in report
  `5e7d0c4a-0aa4-45ae-918d-6c9485a4d373`. There are no Blocking, Important or
  Advisory findings. Complete active histories, no-migration lineage, absence
  of repeated update streams, source compatibility/transition reasoning and
  documentation placement pass. Review grants only the narrow VMX diagnostic;
  no artifact, module, runtime, publication, integration or rollout authority.
- The single watched build compiled only patched `vmx/nested.o`
  `00aabfcbe25d2e3538dcb253e02f731a4cdea4d7650ab9fb73081ca774ced3ca`
  and refreshed only Intel diagnostic parent
  `8357657d9ee01ce37716f3168066a5e803961065fb1348afd080d7673dee208c`.
  Native49, other48, and non-Intel parents stayed exact. The run stopped before
  parent admission/CDO because a disposable collector counted all object-wide
  eVMCS jump rows; the design-owned outer/optional-helper receipt proves
  historical `9`, current `0`. Root accepted that collector correction and
  released a no-build parent-admission plus one-CDO continuation. MMU and all
  later work remain held.
- The reuse-only admission passed all object/parent/export/import/CRC gates and
  VMX CDO ran once, but returned 1 with no output on ten module-owned eVMCS
  jump labels in selected `load_vmcs12_host_state`. Log SHA-256 is
  `2da90a8a836e32e487a10e3ae0fdd46291e76103dcb5310901082a020952077f`;
  D5 is `27608c79e30bba71d6dbb9f6b1acb64601b67f522e37556c3385f46e9fec9827`.
  Architect package `K4b-VMX-LOAD-HOST-STATE-EVMCS-R1` must inventory the
  finite remaining approved VMX replacement/call graph and make a final
  support-or-refuse decision. No source edit, rebuild or CDO is released.
- Final design
  `1d6866aad3d1f074b4e388e9aa8d72ee1c4f994e040b9d16ade4ecacb71ca89d`
  count-closes six logical/four emitted VMX comparison identities and proves
  `load_vmcs12_host_state` contains the only ten remaining eVMCS jump sites.
  It supports one final `nested.c`-local source correction: add natural-width
  `readl`, evaluate the same key once inside the unchanged helper, and convert
  exactly those ten operations. Source commit and affected review still
  precede compilation. Any further unsupported site, source correction or
  nonzero/no-output VMX CDO permanently refuses the indivisible 68081+99176
  carrier; the other nine KVM fixes and 99283 remain unaffected.
- Final source package completed at Linux
  `58e464270c5ab4737be67a6214cd4388ba38c5dc`/tree
  `98a42b112cace0888b51fb868f6453803d4f0e85` and application
  `48922608131a961be9ae0884312364550ec1c642`/tree
  `63c1a4e7379260fa33bb31366d5407f00cdf3df8`. Exact one-file source scope,
  seven accessors, two key evaluations, ten host-state operations, replay,
  strict checkpatch, canonical payload and declared hooks pass. Retained
  reviewer0 is assigned all four affected-review lanes under request
  `f89faf58-7f75-4ca9-833a-58e464270c5a`; no compiler/CDO work is released
  while review is open.
- Retained reviewer0 completed all four lanes in report
  `8af416a9-89ce-4bc7-b272-58e464270c5a` with no Blocking, Important or
  Advisory findings. The final source semantics, complete histories,
  no-migration/no-update-stream lineage, transition and late-load model, and
  documentation placement pass. Review authorizes only one final
  `vmx/nested.o`/Intel diagnostic-parent/CDO decision; it grants no artifact,
  module, runtime, publication, integration or rollout authority.

## 2026-11-22 K4b final VMX emitted closure

- The terminal watched run compiled only patched `vmx/nested.o`
  `d912c75914cb4ac301fd9b01973e62a63fd2c223805445ea3746e9c956f83ced`
  and refreshed only Intel diagnostic parent
  `823c9e282c0df14eb4b76ec844dddb1433fe2cd0f2730995f0f532a38343cbe4`.
  Native49, the other 48 patched objects, non-Intel parents, saved command and
  dependency authorities stayed exact. The 362 configured exports and exact
  import/provider/CRC gates passed.
- VMX CDO returned 0 and emitted a nonempty 2,290,400-byte object with SHA-256
  `13180e78afd83a00688b8e3c871aabb6b045ca38e2ba278cfc57b881c949f982`.
  Its exact function closure is local `vmx_get_nested_state_pages` sympos 1,
  local `load_vmcs12_host_state` sympos 1, and global
  `nested_vmx_enter_non_root_mode` sympos 0. The optional hardware helper and
  all seven accessors remain inlined.
- The accepted candidate boundary has zero eVMCS jump rows, two parent-local
  key text relocations, four `static_key_count` calls, the expected three
  tracepoint jumps, eight tracepoint/preemption static-call rows, and the one
  98863 dynamic-debug jump. There is no unsupported diagnostic, unexpected
  function, accessor symbol, or residual 17+9+10 refusal.
- The watcher wrapper's exit 1 was a terminal receipt assertion after the
  successful CDO: it looked for `__kvm_is_using_evmcs` in the ordinary
  undefined-import list. Kpatch correctly records that parent-local key as
  `kvm_intel` local symbol position 1 in `.kpatch.symbols`, rather than as an
  ordinary undefined import; `static_key_count` is the configured global
  import. Receipt SHA-256 is
  `b53a6536f62869a24d845e58e049aec064bd8e1ff354948d7a9f6bf0d15107b1`.
  No computation was rerun.
- A focused collector reconciliation subsequently found that the output has
  two identical parent-local descriptors, one for each replacement-function
  use: entry `0x50` maps `load_vmcs12_host_state+0x3a`, and entry `0xf78` maps
  `nested_vmx_enter_non_root_mode+0x43`; both name `kvm_intel` local sympos 1.
  This supersedes architect clarification R1's false single-descriptor count.
  Architect R2 confirms that pinned CDO metadata is relocation/function scoped
  and does not globally intern identical parent-local descriptors. The exact
  accepted invariant is therefore two descriptors, one-to-one with those two
  text uses, no descriptor for `vmx_get_nested_state_pages`, no ordinary key
  import, four `static_key_count` calls, and its sole configured vmlinux GPL
  provider/CRC. Missing, third or mismatched metadata remains fail-closed. The
  receipt collector alone is being corrected; no design, source, build or CDO
  rerun is authorized.
- Disposition: the indivisible CVE-2026-68081/99176 VMX carrier passes the
  bounded emitted-code gate. Accepted x86, regs, SVM and VMX outputs remain
  reusable. MMU and the other retained comparisons, descriptor/series/page
  assembly, producer/inspection, capture and AMD+Intel runtime qualification
  remain mandatory and unperformed. No module, deployment or rollout claim
  follows. D5 is
  `297913ed474a24c75a5cd6f8f7f8548416e6c49dd334bcdec05c76488df736f1`.

## 2026-11-22 K4b MMU emitted-closure stop

- The CDO-only package admitted exact native/current `mmu/mmu.o` objects
  `8446be56be295e6923f20ceab3fcaed22e0aa7659c95d487f581d9d6360943b1`
  and `1a85ef3e7b60e0a28b6cc4c384558c3f1c945afe69b1e3c400fd3d71dd37f58a`,
  saved command `5c419e4d...`, and exact native/current `kvm` parents
  `b6d908aa...`/`eee30481...`. The six-parent manifest remained exact.
- One fresh Luna/low watcher invoked only the admitted CDO once. It returned 1
  after 8.979 seconds with no output because
  `kvm_mmu_page_fault()+0x4a1` retains one module-owned
  `__SCK__kvm_x86_cache_reg` static call. Log SHA-256 is
  `16d04f767e577fbf23bc97b84569842ad381246a633a30bd8e3b83a288e712f9`.
  This is the expected substantive MMU-local supportability boundary, not a
  launcher, receipt, object, parent or environment failure.
- No source materialization, compiler, make, relink, modpost, parent/object
  mutation, retry or later CDO row occurred. Accepted x86, regs, SVM and VMX
  outputs remain reusable. Architect0 is restricted to a count-closed local
  design decision; shared `kvm_cache_regs.h` conversion, TU-wide conversion,
  copied dispatch, CDO exemption and workload intervention are rejected.
- Driver, final receipt aggregate and D5 SHA-256 values are respectively
  `65bc06cc8685aa0e33064b66591c18d5f37d0900a2a2105f73f89462e64ba7c1`,
  `87e40f6283fc40fd86ab6042a3c615fc4556659c4a595cca8c674ca9611bf4e3`,
  and `10ed0f5628969b3ae01b958b2328a11ae7e538f3c9ee92dd37ffd1aed33d07c2`.

## 2026-11-22 KVM scope correction: retain completed emitted subset

- The user decided that unfinished KVM work must not delay the release, then
  clarified that already-completed KVM fixes should still be included. Root's
  earlier blanket exclusion was too broad and is superseded.
- Retain only direct-KVM CVEs whose complete affected/collateral object closure
  already has accepted current CDO evidence and no pending source correction or
  comparison. Defer the unfinished remainder. Do not run more KVM source
  adaptations, object discovery or the remaining comparison sweep.
- The active MMU post-review diagnostic stopped before mutation. No driver or
  receipt root was created; no source was materialized; no object was removed
  or rebuilt; no parent was relinked; and no CDO or watcher ran. All
  package-owned processes are terminal.
- Preserve clean Linux `f3dedb0850c8b2b862b94e2aa4b0eb87c34f51eb`
  (tree `27bd0b44732a477e0b97bd542e5377f60c4f117e`) and application
  `a2643c6cbf6641ddf8a8eb2f4f763377894273f2`
  (tree `a7a4a64d6499410452652d1d6bdb7f2b81ebf968`), backup refs, accepted
  x86/regs/SVM/VMX outputs, attempt8 inputs/parents and raw receipts. The
  accepted outputs are active evidence for the completed-subset reconciliation;
  the unfinished MMU source package and historical refusals remain reference.
  Do not delete or rewrite them.
- Exact CVE-to-carrier reconciliation selected only 64283 for normal
  descriptor/module inspection and runtime qualification. No source/CDO
  adaptation loop is reopened, and the fix is not deployment-ready merely
  because its CDO closure passed.
- CVE-2026-99283 remains in scope because it is the independent conntrack
  correction within the existing 36-CVE set, not one of the eleven KVM
  additions. Its already reviewed source and later non-KVM assembly gates are
  unaffected by stopping KVM.

## 2026-11-22 KVM completed-subset reconciliation

- Architect0 completed a retained-evidence-only, count-closed reconciliation
  at design SHA-256
  `23073a94c722a68fa9f7401e3537c000ecdbb460d782fdd331339274382ce8a4`.
  No source, build, CDO, D5 or product state changed.
- **INCLUDE only CVE-2026-64283.** Accepted output
  `6a5f63cd0e2b3d9b2ad33751177cf5fc24b92348536bb31211afb5682a928dc2`
  contains only `kvm:kvm_gmem_bind@0`; the three other `kvm_mm.h` consumers
  are accepted no-difference comparisons.
- **DEFER 31592, 46032, 46059, 46071, 64513, 68081, 98863, 99082, 99176 and
  99312.** Their required objects are unrun/incomplete, or their accepted
  atomic CDO object co-emits functions from an unfinished correction. A
  descriptor validates an atomic output; it cannot safely filter those
  emitted functions into independent per-CVE objects.
- The smallest `.5` KVM package contains stable source `e4683654...`, patch
  `kvm-guest-memfd-unsigned-bind-range`, fix
  `kvm-guest-memfd-bind-range`, oracle
  `kvm-guest-memfd-operation-safety`, and exactly one descriptor
  (`object=kvm`, `name=kvm_gmem_bind`, `sympos=0`). It contains no AMD, Intel,
  MMU or consolidated-dispatch payload.
- Root released source/config subset assembly to owner1 under assignment
  `b6f532a9-8f4d-4556-92e2-f6bc6ba3948c`. It must branch from accepted D6
  head `63db98eaa34a8cbe6b65e618e382e63c8f73844d`, preserve `.2-.4`, replay the
  single patch, re-admit accepted CDO/parent authority without rerunning CDO,
  author exact one-fix `.5` ownership, run focused checks/hooks and commit a
  reviewable package. Full producer, capture, runtime, CI, push, integration,
  publication and deployment remain held for mandatory final review.

## 2026-11-22 bounded CVE-2026-99312 exception

- The user explicitly asked to address CVE-2026-99312 if possible after the
  completed-subset reconciliation deferred it. The fix is not starting from
  scratch: stable source `f55a3e4e...` is committed/reviewed, and the accepted
  full-set x86 CDO emitted `kvm_vcpu_reset()` successfully.
- The remaining problem is atomic packaging. That x86 output also emits two
  incomplete CVE-2026-99082 functions and compiler collateral, so it cannot be
  reused for an independent 99312 payload.
- Architect0 owns bounded design assignment
  `6d53ee40-f582-4acc-94b6-8ca8189165b4`: count-close a native-plus-99312-only
  source and dispatch boundary, exclude all other deferred KVM sources, and
  decide whether exactly one source-reviewed x86 rebuild/parent/CDO attempt is
  supportable. No build, source edit or CDO is released by the design package.
- If the single clean attempt needs 99082, a broader carrier sweep or another
  source/adaptation iteration, 99312 remains deferred. The concurrent 64283
  assembly is independent and continues unchanged.
- The design package completed with verdict **SUPPORTED for one attempt, not
  yet INCLUDE**. It removes the 99082-only functions and earlier
  `prepare_emulation_failure_exit` collateral by placing the pinned include and
  helpers after that function and translating only reset-local operations. The
  expected closure is exactly one function, nine ordinary dispatch calls and
  seven parent-local keys, with no new parent import or export delta.
- Root released the source-only package to implementer0 under assignment
  `09142927-99a7-4723-93e0-bf3327ee88c8`. It uses isolated Linux/app
  worktrees, commits only the 99312 source plus reset-only adaptation and their
  two canonical patch files, and stops for mandatory affected review. It may
  not touch owner1's 64283 assembly or shared descriptor/series/catalog/page
  paths, and it has no compiler/CDO authority.
- Implementer0 completed the isolated source package. Linux branch
  `2026-11-22-livepatch-k4d-99312-linux` is clean at
  `053dccff1a2c5f240d836579d168deb4613f3755`/tree `63987dd9...`, with exact
  native base `1dfea587...`, pristine stable source commit `b9448f62...`, then
  one reset-only adaptation. Its only source path is `arch/x86/kvm/x86.c`;
  three cache-register reads plus six reset operations map to nine ordinary
  calls/seven keys, while both 99082 functions and
  `prepare_emulation_failure_exit` remain outside the diff.
- App branch `2026-11-22-livepatch-k4d-99312-app` is clean at
  `c363dbbb57a4aacb8513a1fe27891c3f94ab2a94`/tree `5643c9dd...`, based on
  accepted D6 head `63db98ea...`, and adds exactly two canonical patch files:
  the pristine reset fix and reset-only dispatch adaptation. Zero-fuzz replay,
  source-contract checks, strict scoped checkpatch, whitespace, message width,
  canonical bytes and declared hooks pass. No compile/object/parent/CDO or
  shared assembly path ran. A compact D5 evidence append is the only open
  source-package bookkeeping step before mandatory affected review.
- Implementer0 appended that compact receipt without touching repository source;
  D5 is now
  `24a0548757ce6c25f4a373444fa40bd443503d461895a270bc8a047c95b652f9`.
  Retained reviewer0 owns the mandatory high-risk affected review under request
  `45a3d815-2595-4079-ad72-6880d4d08c27`, applying General,
  Architecture/repetition, Scope/proportionality and Risk/compatibility to both
  complete histories. No x86 compile/parent/CDO work is released while that
  review is open.
- Retained reviewer0 completed the mandatory affected review with no Blocking
  or Important findings. General correctness, architecture/repetition,
  scope/proportionality, risk/compatibility, complete two-commit Linux history,
  one-commit app history, empty migration/update-stream lineage and source-only
  documentation placement pass. The package is semantically acceptable for
  the single held x86/combined-parent/CDO attempt.
- One Advisory finding remains in permanent app history: the final message
  mentions the temporary concurrent guest_memfd “shared window.” Root released
  metadata-only step 9 remediation to implementer0 under
  `9f12496b-5c89-4401-9ed0-fb0efbcd6ce4`, replacing it with durable emitted-
  closure and separately reviewed release-5 assembly wording. App tree/payload
  bytes and Linux source must remain identical; no review rerun or build is
  needed if that exact boundary holds.
- Implementer0 completed the exact metadata-only remedy. Reviewed app head
  `c363dbbb...` is retained at
  `refs/backup/2026-11-22-k4d-99312-source-r1-reviewed-app`; final app head is
  `e7b4ed5ea27164e6a0561465cc83b4b25cb9f9e3` with unchanged tree
  `5643c9dd730ad0b3a0ba191cd22ac9d6177c3c08` and parent `63db98ea...`.
  Payload bytes/blobs/patch IDs and Linux `053dccff...`/tree `63987dd9...` are
  exact; declared hooks pass. D5 is now
  `67fbf5cb8647e9bfda940f18b76f70c0c0983a535673458745a2cf237c5c0c4b`.
  The Advisory is closed without reviewer rerun.
- Because 64283 was deferred after the original 99312 design assumed a combined
  guest-memfd+x86 diagnostic parent, root has not released compilation. Architect0
  owns reconciliation `70d36cbd-1f25-4bbe-8f44-3c1939ccdf4f` to define a pure
  99312-only x86/`kvm.ko` parent from retained native authority or declare the
  attempt unsupported. The one-build/one-CDO/no-adaptation limit remains.
- Architect0 completed that reconciliation at design SHA-256
  `62aa8d2ba296c7a57ed08eef262162f9bd8b8a6e7edd9abb1969b0587bf63ef3`.
  The pure parent is supportable without 64283: source differs from native only
  at reviewed `x86.c`, the other 48 constituent object/command pairs are exact
  native inputs, only x86 compiles, and only common `kvm.ko` is relinked. The
  parent must retain 362 exports and the native import table; seven reset keys
  remain local `kvm` sympos 1, and the sole accepted CDO function is
  `kvm_vcpu_reset@0`.
- Root released the final one-build/one-CDO diagnostic to implementer0 under
  assignment `89cc8ce2-4d4c-4e18-bccb-38bcc299f819`. A no-execution Kbuild
  preflight must first prove the exact one-object/one-parent route. Any extra
  compilation, host-tool preparation, fixture repair, import/export drift,
  collateral function, CDO failure/no output or request for a retry immediately
  defers 99312. No shared assembly or runtime work is released.
- That diagnostic stopped terminally at the required no-execution preflight.
  Driver `e8bb96c1...` passed syntax, locked ShellCheck and whitespace; reviewed
  heads/payloads, native x86/parent, native49, other48 staged identities and
  pinned inputs matched. Dry Kbuild exited 2 before a command plan because it
  requested syncconfig and evaluated `kpatch-cc gcc` as an unknown compiler.
  Only disposable generated header copies were removed by dry cleanup. No
  watcher, compiler, linker, modpost, parent build or CDO ran; output is absent.
  Terminal receipt is `029ec240...`, and D5 is now
  `5b5bdf2c798c7abb82d5d066c225f87cd8805783cfefaae414188fa411e59b00`.
  Per the hard gate, 99312 is DEFERRED and no repair/retry is permitted.

## 2026-11-22 K4c subset fixture stop

- Observer concern `k4c-subset-fixture-loop` is accepted. The 64283 diagnostic
  fixture reached four setup failures before parent admission: ineffective
  patch invocation, unsupported reflink, mode/metadata mismatch, and missing
  `modules.order`; attempt 5 then compiled objtool in another disposable tree.
- Root found no matching K4c/objtool process at the next safe boundary, treated
  attempt 5 as terminal pending the owner's exact receipt, and prohibited a
  sixth attempt.
- Owner1 must first produce one no-build, count-closed fixture contract covering
  exact patch bytes, copy/mode semantics, every generated prerequisite including
  `modules.order`, retained tool/object paths and hashes, frozen source/config
  identities, and the single natural parent-link command. If any required input
  is absent or another tool/prerequisite must be built or discovered, defer
  64283 rather than iterate. A passing contract returns for an explicit release
  of exactly one smallest parent link; no such execution is currently released.
- Attempt 5 then reported terminal exit 1 after 81 seconds, but its bounded
  computation succeeded: zero-fuzz single-patch replay and the 4,923-row
  four-carrier dependency receipt passed; no constituent recompiled; subset
  `kvm.ko` `c214098f7607586cc1fbba4a8b8190fade5673f19623a67d57b3d5feadd1bf18`
  linked successfully with 362-row symvers and byte-equal configured/subset
  exports. The only stop was a read-only UND collector treating ELF symbol zero
  as an empty `LOCAL` unresolved row. Therefore no sixth build or parent link is
  needed. The no-build contract must bind this exact retained parent and justify
  a corrected read-only admission collector before root releases it.
- Owner1 completed that contract at SHA-256
  `6478ab676817703b7e64ee303ae709ce4754406cc2dddfb75a811fc70b39fb2b`.
  It binds the exact patch/copy semantics, 4,923 dependency rows, 48 generated
  inputs, 31 unchanged constituent object/command pairs, 86 parent
  prerequisites, the two historical disposable host-tool regenerations and the
  natural absence/removal of `modules.order`. Every retained input needed for
  read-only admission exists and matches; a fresh parent link is unnecessary.
- Root released only locked ShellCheck plus one execution of read-only collector
  `admit-attempt5.sh` SHA-256
  `280a8b716ba1f09805182b2d82bb62ae5f4fc639f5aefc39cf819ad8a9c8ba5d`
  under clarification `a8ecb605-4f6e-40ef-af3c-7197c0c8d722`. It may write a
  fresh ignored receipt root but may not invoke make, compiler, objtool, linker
  or CDO. Catalog edits, commit, producer and runtime remain held until the
  retained parent/output admission passes.
- Locked ShellCheck passed, but the first collector run stopped after the
  already accepted parent/export/import prefix because its GNU `grep -E`
  assertion used literal escaped `\t` sequences. GNU grep treated them as stray
  escapes and failed to match the valid native `kvm_gmem_fops` row. No subset
  local-symbol or accepted-output inspection ran; no build/link/CDO occurred.
  The retained parent, 362 exports, 429 equal nonempty UND rows and all frozen
  inputs remained exact.
- Root released one final collector-only correction under clarification
  `2dddcdd4-61c7-4142-abcf-b7ab52893bb2`. The owner must replace every tabular
  regex with field-aware parsing, precheck every predicate against both exact
  retained parent/output records, rerun locked ShellCheck, and only then execute
  the read-only collector once. No further parser repair/rerun is authorized;
  any mismatch defers 64283 without build, link or CDO work.
- The corrected collector passed syntax, locked ShellCheck and static parser
  scans, but its focused precheck stopped on an AWK syntax error because the
  normalizer assigned to builtin name `index`. It had already revalidated both
  parent symbol tables, 362 exports, 429 equal imports and retained CDO binary
  receipts, but it failed before completing defined-function/local-relocation/
  provider predicates. No full collection, build, link or CDO ran.
- The explicit no-further-parser-repair boundary is now terminal. Root deferred
  64283 under disposition `55d3511d-05b7-4a0d-a7ea-807ee4919c25`, preserved
  the successful parent and all receipts, prohibited retry/cleanup/commit, and
  released owner1 capacity. This is a verification-budget deferral, not a
  finding that the source or accepted CDO output is incorrect.

## 2026-11-23 bounded qualification triage

- At the user's direction, root cancelled exact resumed qualification run
  `45155619140` instead of allowing the remaining queue to consume more runner
  time. Its terminal result is `cancelled`: 45 jobs succeeded, 12 failed and
  30 were cancelled. Fifty-eight artifacts remain retained. No replacement run
  or broad rerun was started.
- Ten substantive failures are the five Ceph rows on both AMD and Intel. Every
  retained artifact reaches monitor quorum and then times out in
  `ceph-livepatch-operation prepare` before loading a livepatch, with the OSD
  process still alive. Source inspection count-closes one shared fixture gap:
  the helper creates/authenticates/starts `osd.0` and requires `1 up, 1 in`, but
  never adds the OSD to CRUSH. Ceph 20.2.4 documents that placement as a
  separate required operation.
- The ordinary qualification job timed out after 350 minutes and produced no
  accepted ordinary result. Independent current-head run `45155532247` gives a
  smaller exact cause for its two install failures: both `system/install` and
  `system/install-zfs` fail `vpsadminos-install` because the generated flake
  resolves the bundled offline channel, then cannot find
  `nix/flake/outputs.nix`. The ISO channel copies `flake.nix` and `flake.lock`
  but omits the `nix/flake` directory that current `flake.nix` imports.
- A local interactive Ceph diagnostic was stopped immediately when its dry
  realization expanded to 106 builds plus roughly 900 MiB of downloads and
  4.1 GiB unpacked closure. It never reached a VM or Ceph command, and no owned
  build/test process remains. This avoids another long local fixture loop.
- Root recorded the final bounded correction in `design.md`: add the one CRUSH
  placement and carry the six-file `nix/flake` directory in the offline
  channel. Commit, focused checks and mandatory affected review precede one
  focused runtime gate. KVM remains deferred. A repeated Ceph failure removes
  the five Ceph fixes instead of reopening the fixture; an install failure
  stops the final campaign rather than triggering broad CI again.
- The bounded correction is committed as two independently meaningful
  vpsAdminOS owners over `72f2173d...`: `7bac6e49328a99602577683157a47e33d4ef7f01`
  owns the Ceph fixture, and `91bec813d40413d0cc6619f31f45c5bbdd22161d`
  owns the installer channel plus evaluation test. The final tree remains
  `8a8f427a84ad2a06e926be3b9f9b64de8b39a19b`; the superseded unpublished
  bundled commit is retained only at a backup ref and is absent from active
  ancestry. Exact scope remains three Nix files, +8/-1. Repository nixfmt,
  whitespace, channel evaluation and the synthetic `livepatch-qualification`
  check passed; the latter built no kernel and ran no VM. Declared Overcommit
  hooks passed without bypass. Retained reviewer0 completed mandatory affected
  review with no findings and accepted exactly the three focused runtime tests;
  it grants no broad campaign, KVM, push, integration, deployment or activation
  authority.
- The final runtime driver is `evidence/final-focused-runtime-r1.sh`, SHA-256
  `0c2c2ed9398e763f5f5c48d747e0451c88634c7838d5f70d5ed42296bfd2304a`.
  It verifies the exact source snapshot, holds the runner lock, runs
  `system/install` plus `system/install-zfs` together, then one AMD Ceph
  dentry-lease row, and stops on the first failure. The two installer tests
  passed. The Ceph row failed again before livepatch: the CRUSH insertion
  succeeded, but `ceph-livepatch-operation prepare` still timed out waiting for
  the OSD. Exact retained logs are `/tmp/lpf91/install.log` SHA-256
  `8bf3b57b5faabb4546618a7884a09b0e0201a8422e5dd329934b092ed880a5d3`
  and `/tmp/lpf91/ceph.log` SHA-256
  `c070a6b1a01c673b62b071c137c26a7b622be658fb3105dead1538453c05a8a3`.
  No operation-owned process remains. Per the agreed stopping rule, there will
  be no Ceph retry; the five Ceph fixes must leave the final release scope.

## 2026-11-23 final source-only scope

- Architect reconciliation at design SHA-256
  `c1f35efe15f2feb2532120c3d5d080a0b0ade06a67960a205c2efec2489cb729`
  settled the user-selected stop: remove the five Ceph fixes rather than retry
  their shared environment, keep every non-Ceph source, and do not reopen KVM,
  artifacts, capture, or broad qualification.
- Root rewrote the unpublished correction history so failed Ceph-helper commit
  `7bac6e49328a99602577683157a47e33d4ef7f01` is absent from active ancestry.
  Installer owner `a67a04c639942571b0ddf88770865429340d1c13` is directly based on reviewed
  `72f2173dca5997bb24b9539819a7a0bfc5cb3da9` and preserves stable patch ID
  `cb3c63de3a17424831be2dc9e964709c20eb59dd`.
- Final source owner `dab712c762848547d410381daf728b73bc2b97c9`
  (tree `314fd9a68640a21afa2a75b9a7d8112665568a2c`) removes the five Ceph
  patches, descriptors, oracle manifests and validators plus the sole shared
  Ceph helper. It edits only release-2 default/series and the target page.
  Final release 2 has 29 fixes, 34 payloads, 29 oracle manifests and 55
  redirects; the complete candidate has 33 active oracles and 74 matrix rows.
- Exact inventory, absence, Nix parsing/formatting, MkDocs and synthetic
  qualification checks passed. The synthetic check ran all 33 manager tests
  without a real kernel, livepatch producer, module or VM. Declared hooks
  passed without bypass. The worktree and index are clean.
- Retained reviewer0 completed mandatory final review of
  `72f2173dca5997bb24b9539819a7a0bfc5cb3da9..dab712c762848547d410381daf728b73bc2b97c9`
  with no Blocking, Important or Advisory findings. The two-commit active
  history is coherent, contains no obsolete implementation or migration, and
  is accepted as the bounded source-only stop.
- Final status is deliberately unavailable for rollout. The old Ceph-bearing
  release-2 through release-4 modules, capture, cache proof and runtime results
  are historical only. A later delivery would require fresh ordered `.2`-`.4`
  artifacts, a new exact-head capture, ordinary CI and all 74 qualification
  rows on AMD and Intel/KVM. Release 1 remains reusable under its existing
  exact authority. All KVM fixes, including CVE-2026-99312, remain deferred.
- No push, default-branch integration, deployment, activation or rollout was
  performed or authorized.

## 2026-11-24 staging rebase and ordinary-CI correction

- At the user's direction, root rebased the complete feature series from
  published head `0b680226df10e0eff6994cf4771d538bf464fdf5` onto current staging
  `5ccfc1b517c70f260ba8e6d8fcb9271188c555b6`. The pre-rebase head remains at
  `refs/backup/2026-11-24-pre-staging-rebase`.
- The clean rebased series first closed at
  `423f54ef7f670e974f19fc527faab2dfac512dbe`: all 17 feature commits remain;
  14 retain identical stable patch IDs and three were mechanically adapted to
  staging's extracted flake and release-owner qualification checks. Focused
  Nix evaluation, package evaluation, NFS acceptance/refusal, hybrid-row
  cardinality, Nixfmt, shell syntax, whitespace and declared hooks passed. The
  final plan remained four members, 15 targeted AMD rows and 23 rows total.
- Superseded old-head qualification run `45376108870` had already completed
  capture/public proof and the eight generic rows, but its affected ordinary
  job failed after about 5h50. Retained guest logs count-close the apparent
  test failures to one boot-order cause: 72 guests loaded release 1, then the
  release-2 manager refused because target object `bridge` was not yet loaded;
  the captured-state gate then observed `.2` instead of required `.4` and
  forced reboot. `boot.kernelModules` is loaded later in runit stage 1, after
  `boot.postBootCommands`, so it cannot satisfy automatic livepatch loading.
- Focused child `dd0cf77e3e9d8b8878b44963f0bc00b4792789ea` (tree
  `971a02ae3da897faf28310558a9f156b213030ef`) adds an ordinary captured-
  regression-only `mkBefore` preload for the exact non-vmlinux target set
  `bridge`, `ceph`, `libceph`, `nf_conntrack`, `nfsd`, `sctp`. The unchanged
  production loader follows, then the existing `mkAfter` captured-state gate.
  A preload failure records the exact target/output, clears verification,
  forces reboot and cannot return to the loader or tests. The focused synthetic
  fixture proves selection, deduplication, ordering, empty-vmlinux behavior and
  fail-closed reboot/nonreturn behavior without a real kernel or VM.
- Retained reviewer0 completed mandatory final review of complete range
  `5ccfc1b517c70f260ba8e6d8fcb9271188c555b6..dd0cf77e3e9d8b8878b44963f0bc00b4792789ea`
  and focused child `423f54ef7f670e974f19fc527faab2dfac512dbe..dd0cf77e3e9d8b8878b44963f0bc00b4792789ea`
  with no Blocking, Important or Advisory findings. It accepted the complete
  rebase/history and test-only preload correction; there are no migrations,
  obsolete implementations or transitional update streams.
- Publication must use an exact force-with-lease against remote feature head
  `0b680226...`. After publication, cancel only the superseded old-head run and
  select one new push-triggered qualification run for exact `dd0cf77e...`.
  Fresh exact-head capture/public proof, affected ordinary CI and the complete
  23-row campaign remain required. Default-branch integration, deployment,
  activation and rollout remain unauthorized.
- Root then verified the remote lease still equaled exact old head `0b680226...`
  and force-pushed only the existing feature ref to exact reviewed head
  `dd0cf77e3e9d8b8878b44963f0bc00b4792789ea`; a fresh SSH read confirms the
  remote ref equals that head. No default branch changed.
- The push created exactly one new `Livepatch qualification` push run,
  `45478154415`, attempt 1, bound to exact `dd0cf77e...`. Root submitted
  cancellation for superseded old-head run `45376108870`; no rerun or manual
  dispatch was created. Managed runtime-CI registration was unavailable to the
  current caller because exact monitor ownership could not be established, so
  lead observation retains the documented parent fallback rather than starting
  a native watcher or duplicate observer.
- Run `45478154415` completed `failure` on 2026-11-25. Discovery and the fresh
  four-member capture/public-cache proof passed. Of the 23 qualification rows,
  all eight generic AMD/Intel rows and ten targeted AMD rows passed; the
  pivot-root targeted row failed and four later targeted rows were cancelled.
  Count closure then failed as expected. Superseded run `45376108870` completed
  `cancelled`.
- The pivot-root failure is a fixture prerequisite failure before the oracle:
  `pivot-root-mount-parent-lifetime-operation prepare` exited 127 because its
  shell environment could not find `rm`. This is not evidence that the kernel
  patch or livepatch transition failed. Its retained artifact is
  `14987429926`.
- The affected ordinary job failed during `testBatch` preparation after about
  35 minutes. It selected the full ordinary inventory but `nix-build` exited 1
  before a preparation manifest, VM or ordinary workload; the retained client
  build log ends only with `Preparation build failed (1)` and does not identify
  one failed derivation. Therefore the new early-module preload was not reached
  or disproved by this job. Ordinary artifact `14974319586` and the pivot
  artifact were downloaded read-only to
  `/tmp/livepatch-status-45478154415.JQV3ev` for diagnosis.
- The feature worktree and remote feature ref remain clean and exact at
  `dd0cf77e3e9d8b8878b44963f0bc00b4792789ea`. No rerun, source correction,
  default integration, deployment or activation followed. The next bounded
  decisions are a focused pivot-fixture correction and a source-preserving
  ordinary-prebuild diagnosis before any new campaign.
- At the user's direction, root opened two bounded packages without rerunning
  CI. Architect0 owns a sufficient remediation/resume brief. Implementer1 owns
  read-only diagnosis of ordinary job `138805040799`, including exact
  `gh-runner1` disk/inode/quota, Nix daemon/GC, OOM/kill and retained builder
  evidence for the 2026-11-24 22:54:50Z--23:29:38Z window. No runner cleanup,
  build, realization or mutation is authorized. Pivot implementation remains
  held until the brief requires an exact tool-availability preflight.
- Progress response `qualification-preflight-fixture-loop`: accepted. Another
  campaign is prohibited until those two focused preflight boundaries pass.
  The 18 successful rows remain reusable evidence subject to exact unchanged
  source/workflow/plan/capture identities and final result-count closure.
- Ordinary diagnosis is terminal and read-only. Runner1 had ample admitted
  memory, current disk use of 8%, current inode use of 1%, and no interval
  ENOSPC/quota/filesystem/OOM/kill/Nix-daemon fault. The original parallel
  `testBatch` client log names no failing derivation and its store/build state
  is gone, so no product source fix is justified from that run. Build log SHA
  is `56a0dc7e...`; test log SHA is `8b26efe2...`.
- Architect0 completed the sufficient two-package brief in `design.md` lines
  8566--8666, SHA-256
  `4077ab3127a7c56de2c660cc842c0712fe7078b4119a4699cf48029ca9bce1dc`.
  P1 corrects only the pivot-root branch of the shared mount helper by making
  temp cleanup outer-owned, mounting `/nix/store` and `/proc` into the new
  root, using an exact store-qualified post-pivot unmount, and eliminating the
  PATH-based post-pivot trap. O1 executes one exact 97-definition preparation-
  only build with full logs and `--keep-failed`, stopping before any VM.
- Root released P1 to implementer0 and O1 to implementer1 as independent
  packages. P1 may commit/review but not run the AMD row or publish. O1 may run
  one locked preparation-only reproduction on idle runner1 but may not repair,
  clean, retry, launch a VM or mutate application source. A P1 focused row and
  a passing O1 preparation are required before one final full campaign.
- P1 is committed as `6841a09b1c833ea9a8c775405026d6de406f415b`
  (tree `d4e98e10c42d9c058cbc6ae3cc5828f6f89b8456`), exact one-file
  `+12/-9` child `os: keep pivot-root qualification tools reachable`. Focused
  qualification evaluation/build, rendered mount/command-closure assertions,
  Nixfmt/parser/whitespace and declared hooks passed without a kernel, producer
  or VM build.
- Retained reviewer0 completed mandatory affected review of
  `dd0cf77e...6841a09b` and the complete 19-commit active history with no
  Blocking, Important or Advisory findings. The one-file correction is
  accepted only for the exact AMD pivot row; no migrations, obsolete approach
  or update stream exists. The feature branch is one clean local commit ahead
  of its remote and remains unpushed.
- O1's first runner admission refused before execution because its driver
  assumed ambient `jq`, which runner1 root does not provide. No runner state or
  store changed. The owner removed that launcher-only dependency, bound the
  retained JSON hashes directly, and is continuing the single no-build
  admission/one-watcher preparation under the same stop rules. A later,
  independent runner-listener disk-quota crash is preserved separately and is
  not being repaired or attributed to the original ordinary failure.
- O1 attempt r1 then passed complete idle/resource/input admission and launched
  one fresh Luna/low watcher, but stopped before rendering or invoking the
  `testBatch`: runner Nix 2.34.9 rejected legacy `nix-build` flag
  `--print-build-logs` during source resolution. No manifest, VM, builder or
  failed derivation exists. Receipt root `.o1-ordinary-prebuild.dd0cf77.r1` and
  remote root `/tmp/o1-prebuild-dd0cf77-r1` are retained without cleanup/GC.
- Because the authorized preparation never executed, root released one final
  launcher-only correction: prove runner help supports `-L` and
  `--keep-failed`, replace only the rejected long flag, use a fresh attempt
  root/watcher, and run the still-single 97-definition preparation. Any other
  setup mismatch, anonymous failure or retry request stops O1.
- Architect0 completed the no-push focused P1 runtime package in `design.md`
  lines 8669--8803, SHA-256
  `26a4de43198e04010e7e84f03fba422daf494bf0880c9538e427ede932a881d8`.
  It transfers exact reviewed head `6841a09b` by immutable Git bundle to AMD
  runner4, creates a fresh source-bound plan/capture from the four exact signed
  public-cache outputs, and runs only the pivot AMD row. Old `dd0` plan/capture
  are comparison inputs only; a push or workflow dispatch is prohibited.
- Root released that one-row package to implementer0 with one fresh Luna/low
  watcher, exact runner/GC/resource/process admission, producer-build refusal,
  complete result/transition/progress/cleanup/noise acceptance and no retry.
  It is independent of runner1's O1 preparation-only package.
- O1 r2 passed corrected idle/resource/tool admission and source resolution,
  but stopped before rendering or invoking `testBatch`: the newly built
  repository-source derivation resolved to `/nix/store/8q3z...-source` rather
  than the old run's now-absent `/nix/store/igmb...-source`. The reconstructed
  Git head/tree, lock, evaluator and test-config contents match, but the strict
  store-path gate refused it. No preparation/VM/runtime ran; r1/r2 roots and
  effects are retained, all processes are terminal, and no further O1 retry is
  authorized pending a separate architecture disposition on content identity.
- P1 focused runtime preflight has exact clean head/tree `6841a09b`/
  `d4e98e10`, remote feature still `dd0cf77e`, retained old plan/capture hashes,
  and verified one-head bundle SHA-256 `28adfecf...`. Receipt root is
  `.p1-focused-amd.6841.yBkorY`. Runner4 transfer/admission and the sole watcher
  remain pending; no remote mutation or runtime has started at this checkpoint.
- The first focused P1 runner4 attempt stopped before admission because the
  package root was not writable by `github-runner`. A separately released
  setup-only correction proved ownership, input access, profile absence, shell
  syntax and ShellCheck in a fresh attempt root, but its watcher also stopped
  before admission: the execution script tried to create the already
  pre-created receipt directory. Neither attempt cloned or evaluated source,
  accessed producers/cache, created a capture, started a VM or ran the oracle.
  Root audited the complete execution script and found this as its sole
  pre-created-directory contradiction. Implementer0 now owns one final fresh
  launcher whose exact script must pass the real locked `runuser` setup and
  admission boundary before its one permitted workload invocation; no further
  retry is allowed.
- Architect0 replaced O1's unstable store-path equality with a full source-
  content contract in `design.md` lines 8805--8904, final SHA-256
  `1c999e4e34738afb468089a91db5811dbc20b119c38d41669aa924195b35cf3f`.
  R3 must prove the complete 2,630-entry Git/store/archive manifest, path NAR
  and no-dereference equality, then run exactly one legacy `nix-build`
  preparation with `--max-jobs 11`, `--keep-failed` and tee-captured output;
  both unsupported logging flags are forbidden. Implementer1's no-build R3
  admission passed with exact retained identities and ample runner resources.
  Its single Luna/low watcher is launching; no VM or test runtime is permitted.
- P1 attempt 3 retained the corrected directory ownership and exact final script,
  but its setup-only run stopped before its own assertions because `runuser`
  inherited root's inaccessible `/root` working directory; the first `find`
  could not restore that cwd. The receipt stayed empty and no clone, evaluation,
  cache access, capture, VM or oracle ran. Root inspected the complete script:
  this is an outer invocation contract, not another script or source defect.
  One continuation reuses the untouched attempt-3 root and identical script,
  changing only the wrapper to enter the github-runner-owned root before
  `flock`/`runuser`. The same wrapper must first pass setup-only mode, then may
  invoke full mode once under a fresh watcher. No attempt-4 root or further
  launcher correction is authorized.
- The retained attempt-3 wrapper then resolved the cwd failure and reached the
  setup-only script, but stopped before clone because the stripped
  `runuser` environment has no ambient `git`. Input hashes, empty final receipt
  and absent source/profile were preserved; no watcher or runtime started.
  Progress response `pivot-runner-launcher-preflight-loop`: accepted. Pivot
  execution is frozen. A read-only runner4 inventory must resolve every
  pre-`prepare-ci-tools` executable and define one explicit accessible cwd/PATH
  contract; the complete wrapper must then produce one terminal setup-only
  receipt before any future AMD watcher can be considered. No attempt-4 root,
  install, realization, clone or workload is part of that inventory.
- O1 R3 proved the complete 2,630-entry Git/store/archive source manifests,
  equal NAR identity, no-dereference equality and exact 97-test argv before its
  sole `nix-build` started. The client then lost its required log because
  `github-runner` could not create the root-owned
  `/tmp/o1-prebuild-dd0cf77-r3/build.log`. The owner terminated only that exact
  process group, proved the runner lock idle and preserved all receipts. The
  result is not a product/prebuild failure and no R4 custom launcher is allowed.
- Architect0's final continuation decision is `design.md` lines 8906--8988,
  SHA-256 `c951659e6b018932e5533919fd1f71f72ebd18f06c3057daa603495d45293345`.
  It rejects further SSH launcher emulation: those wrappers would have to
  recreate Actions checkout, PATH propagation, writable test state/logs,
  artifact handoff, locking and cleanup, which is the demonstrated failure
  class. The existing workflow already owns those interfaces.
- Root verified clean reviewed head `6841a09b`, exact remote lease `dd0cf77e`,
  fast-forward ancestry and no active feature-run, then made one ordinary SSH
  fast-forward push. Remote equality is proven. GitHub created exactly one new
  `push` run, `45583569485` attempt 1, for head `6841a09b`; no
  `workflow_dispatch`, rerun or second watcher exists. Runtime monitor
  registration was unavailable to this exact caller, so lead uses bounded
  parent reads. The first workflow failure/cancellation is terminal and there
  will be no rerun or runner repair.

## 2026-11-25 disposable-storage cleanup

- At the user's direction, root removed 104 inactive, ignored raw evidence/build
  directories directly beneath this session's tracking root, including the
  obsolete KVM object/CDO work and all stopped local O1/P1 launcher receipts.
  Compact decisions, identities and outcomes remain in `design.md` and this
  state record; the application worktree, source history, `.gems` hook bundle
  and active GitHub workflow inputs were preserved.
- The local failed-run download root
  `/tmp/livepatch-status-45478154415.JQV3ev` and the three exact stopped runner4
  roots `/tmp/p1-focused-amd-6841-68412511250{1,2,3}` were removed. Filesystem
  available space increased from 79,862,779,904 to 102,863,368,192 bytes, an
  observed reclaim of 23,000,588,288 bytes (about 21.4 GiB).
- Four local evidence directories remain because their retained producer files
  are root-owned and the current user has no noninteractive elevation. Their
  combined logical size is 1,035,132,928 bytes. Runner1's three O1 roots (about
  224 MiB) also remain because the new workflow's ordinary job currently owns
  a live `Runner.Worker`; cleanup correctly refused to mutate that runner while
  active. No direct Nix-store deletion or broad garbage collection was run.
- A follow-up GC-root inventory found one local result root and three stale O1
  result roots on runner1. Root unlinked the exact local
  `vpsadminos/result/test-runner` root and removed its empty `result` directory.
  Under runner1's nonblocking GC lock, after proving no process referenced the
  old O1 paths, root unlinked exactly
  `/tmp/o1-prebuild-dd0cf77-r1/work/test-runner` and the R2
  `work/{repository-source,test-runner}` roots. Final local, runner1 and runner4
  root inventories contain no root owned by these session paths. Store paths
  were not deleted and no GC was run; they are now eligible for ordinary
  collection when no other root retains them. After runner1 became idle, root
  also removed the three exact stopped O1 `/tmp` directory trees under the
  nonblocking runner/GC lock.

## 2026-11-25 final-head qualification outcome

- Push run `45583569485`, attempt 1, completed `failure` at exact published head
  `6841a09b1c833ea9a8c775405026d6de406f415b`. Discovery and fresh capture,
  signed public-cache publication/proof and ordinary coverage selection passed.
- The first matrix job, AMD aged transition on `gh-runner4`, entered its selected
  row and completed preparation, then the self-hosted runner received a shutdown
  signal at 16:21:54Z. The operation was cancelled before a result artifact;
  GitHub cancelled the remaining 22 rows, including the corrected pivot row.
  This is runner/infrastructure evidence, not a livepatch-row result.
- Ordinary CI passed capture verification, count closure and the formerly
  anonymous 97-definition Nix preparation. It ran all 97 tests (310 scripts):
  81 tests passed and 16 unexpectedly failed after about 3h10m. The failed
  groups were CPU/memory views, loadavg, namespaces/tracing/vpsadminos,
  container exec/start/filecaps, kernel protection/eBPF and two ZFS groups.
  The complete retained log artifact is
  `os-test-logs-45583569485-1-6.12.113.4`. This closes the old O1 preparation
  uncertainty but does not qualify the stack.
- Exact 23-row closure failed because no row receipt completed. No rerun or
  replacement dispatch was started. The feature branch remains clean and
  remote-equal at `6841a09b`; delivery remains blocked pending diagnosis and a
  separately reviewed continuation decision.

## 2026-11-27 exact CVE addition and verification simplification

- The user explicitly rejected any new vulnerability scan and authorized one
  exact addition only: CVE-2026-99362, using the Linux 6.12 stable backport
  `1a5a227bca6a8a9f9d31230697aeb84c62a21da6` of upstream `35ff1a7a7e38`.
- Read-only source reconciliation proved the fix is absent from the pinned
  6.12.113 base and releases `.1` through `.4`. The existing NFSD payload is a
  different `client_has_state` correction for CVE-2026-99310; it does not
  redirect the vulnerable `nfsd4_sequence` function.
- The omission was a selection-timing/process gap: the source/CVE set froze on
  2026-11-18, the CVE was published on 2026-11-19, and the later reopened
  additions were limited to KVM. No technical exclusion of CVE-2026-99362 was
  recorded.
- The superseded O5-F2 focused-runtime batch is frozen and will not launch.
  Its final-head capture/evidence and five temporary roots remain retained
  while the exact additive design is settled; no selector or watcher is active.
- Architect0 owns a bounded additive-release brief. Constraints are no new
  scan, no unrelated fix, no custom launcher/collector/preflight scripts, reuse
  of unchanged `.1` through `.4` artifacts where identity permits, one focused
  repository-native check, one narrow mandatory review and one standard final
  workflow run.

## 2026-11-27 reusable infrastructure integration

- The user explicitly authorized polishing, squashing and merging the reusable
  vpsAdminOS documentation and CI/infrastructure, including the `flake.nix`
  modularization, into `staging`. Batch payloads, catalogs and target-specific
  status text remain excluded.
- Architect0's accepted extraction brief is `design.md` lines 10084–10330,
  SHA-256
  `c7c59f88c5b67f8cecd1c6b2b02efe12f41d4f7dfc26c94022036583fe2885ab`.
  It defines four final commits: flake modules plus installer-channel support;
  generic livepatch contracts/process/skill; producer filter-object inspection;
  and generic CI/discovery/capture/regression/test ownership.
- Implementer1 owns a separate clean worktree and branch from verified current
  `origin/staging` `ff3450aad138e00d3be0e8a6b875b396d54d9e66`.
  The original release-5 worktree remains separate. No infrastructure push or
  merge has occurred; root owns the final writing pass, independent review and
  approved short merge-claim sequence.
- Release `.5` source/fixtures/docs are committed separately at
  `06716446123fa6ca9a9dba45f287684de7176f67` (`livepatch: add NFSD
  SEQUENCE reply bounds in 6.12.113.5`), tree
  `bfef8b66e83b9b9a0a0363083d823049acd9bfb6`. Quick checks, hooks and the
  mandatory source review passed. The single admitted producer build then
  stopped at MODPOST: `nfsd.ko` references four GSS symbols supplied by
  `net/sunrpc/auth_gss/auth_rpcgss`, but release `.5` selected only `vmlinux`
  and `nfsd.ko`. No artifact or structured inspection exists. The failed build
  and `--keep-failed` tree are retained; architect0 owns the bounded
  target-closure correction brief and no retry is authorized before its cheap
  MODPOST/link gate.

## 2026-11-27 reusable infrastructure review boundary

- Implementer1 completed a clean four-commit infrastructure branch from
  `origin/staging` `ff3450aad138e00d3be0e8a6b875b396d54d9e66`:
  `290f04c4c4813647d40d422d3bb6509fcebdba06` (`flake: split outputs into
  focused modules`), `a43e5da60d079f38b7e77e7a6091697e2b6fe8d8`
  (`livepatch: define generic selection contracts`),
  `8b187da298ca49c36fc519c2844f7cdac80579b3` (`livepatch: inspect changed
  filter objects`) and `6e5e98a9708ca35e4f437cc63a826e52c0f4c099`
  (`livepatch: add generic qualification CI`). The final tree is
  `fc029c54f639ddc18fcd21cc539e05f6c4d0e4ef` and the worktree is clean.
- The batch tree, `flake.lock`, the Linux 6.12.113 target page, kernel/catalog
  pins and target-specific status/evidence remain byte-identical to staging.
  No `.2` through `.5` release content entered the infrastructure branch.
  The complete flake attribute inventory was reconciled; only the intended
  generic checks and exact-kernel test registration were added.
- Formatting, parsing, actionlint, ShellCheck, installer-channel evaluation,
  18 inspection unit tests, rendered Ruby syntax and four exact Nix checks all
  passed without a kernel, kpatch or livepatch-producer build. The root writing
  pass found the reusable documentation clear and faithful and made no
  cosmetic edit. Mandatory review found and closed one discovery over-refusal:
  generic-only selected sets may have an empty oracle list and still produce
  the eight generic rows. The correction and end-to-end fixture are folded into
  the final CI owner; the retained reviewer accepted the complete four-commit
  history with no remaining findings.
- The exact reviewed head is published at
  `refs/heads/2026-11-27-livepatch-infrastructure`. Four push runs are registered
  with the runtime CI observer: CI `46025211140`, Livepatch qualification
  `46025211294`, Livepatch documentation `46025213154`, and RSpec `46025211124`.
  RSpec and Livepatch documentation passed; CI and Livepatch qualification were
  still queued without runners when the user explicitly directed integration
  now and accepted resolving any later failures afterward.
- Under repository claim `d4a7c9e2-6b31-4f80-9a5d-2c7e1b643908`, root fetched
  and rechecked clean current `staging` at `ff3450aad1`, fast-forwarded the
  disposable target worktree to reviewed head
  `6e5e98a9708ca35e4f437cc63a826e52c0f4c099` (`livepatch: add generic
  qualification CI`), pushed `staging` over SSH and freshly verified the remote
  at the exact same head. The claim was then released and its released state
  verified. The feature ref remains retained. Outstanding CI is post-integration
  evidence and does not make the completed fast-forward uncertain.

## 2026-11-27 release-5 provider closure correction

- The first `.5` producer build at reviewed head `0671644612` stopped at
  MODPOST because `nfsd.ko` referenced four GSS exports while the target list
  omitted their provider `auth_rpcgss.ko`. No module, manifest or structured
  inspection was produced; the failed build directory and log remain retained.
- Read-only target-kernel evidence proves the exact `nfsd -> auth_rpcgss`
  module dependency and matching owner/CRC rows for all four unresolved
  symbols. A preserved-tree standalone MODPOST would be unfaithful because the
  missing provider object was never built, so no ad hoc retry was run.
- The unpublished `.5` owner was amended to
  `a38ce26f41d11b6ab83263ffeda3b54599f4ac84` (`livepatch: add NFSD SEQUENCE
  reply bounds in 6.12.113.5`), tree
  `eff7cd46f2b23eca4d53e4ae5ca7d4e958c7af38`, by adding only
  `net/sunrpc/auth_gss/auth_rpcgss.ko` to the build targets. Corrected target
  argv, inputs, semantic closure, 24-row topology and `.1`--`.4` identities were
  checked; payload, descriptor, oracle and source provenance are unchanged.
  The retained reviewer accepted the correction and authorized one normal
  producer retry.
- The single retry at `a38ce26f41d1` crossed the original/reference MODPOST
  boundary and produced a candidate module in the failed build directory, but
  the existing strict closure check refused it. The patched build changed 11
  BPF/XDP symbol CRCs and emitted 13 rather than 16 authored imports plus two
  rather than five authored relocation sections. Missing entries are three
  local `__SCK__` imports and the associated NFSD/vmlinux static-call or jump
  table relocation sections; corresponding NFSD `__SCT__` trampolines were
  emitted. No output path, accepted artifact, inspection receipt, NAR, capture
  or VM exists.
- The retry package is terminal and retained under `.nfsd5-retry.Oebra0`.
  Architect0 owns a no-rebuild provenance audit/design decision using the
  original and patched objects/CDO/relocations. Expectations remain unchanged
  until that evidence establishes whether the omissions are valid kpatch
  behavior, a lost semantic requirement, or a producer defect. A third producer
  build is not authorized.
- The retained-object provenance audit established that the six missing entries
  were authored expectation errors, not lost semantics: NFSD uses the emitted
  `__SCT__` trace trampolines, preemption retains its ordinary exported static
  call record, and no KLP-local `__SCK__`/static-call/jump relocation is emitted.
  The exact 11 BPF/XDP CRC diagnostics match accepted release `.2` precedent
  and are a strict known set rather than a general allowance.
- The `.5` owner was amended to
  `af23f264d6c28bab1d802801d93a39b27cd2949c` (`livepatch: add NFSD SEQUENCE
  reply bounds in 6.12.113.5`), tree
  `dbf16518fcca2f2180836b673bca633de8f7c6d6`, removing only the three
  unemitted local import expectations and three unemitted KLP relocation
  expectations. The no-build contract now exactly matches the retained
  candidate: one function, 13 imports and two text relocation sections;
  targets, payload, source, descriptor, oracle, lineage and releases `.1`--`.4`
  are unchanged.
- Mandatory narrow review found no issue and authorized exactly one normal
  repository-native producer attempt with strict object/function/diagnostic/
  import/relocation/static-call closure. Any drift is a terminal blocker; no
  second retry or automatic expectation change is allowed.
- The single final producer attempt at `af23f264d` completed successfully in
  1,740 seconds. Accepted output
  `/nix/store/bv1j9lnfrwxhlql7rz3qls0jlgna46k9-lp_612113_5_1bb440a6f3dd-1`
  is derived by
  `/nix/store/ll0ndvxgjci7yq19ffxny9svzidmn3mx-lp_612113_5_1bb440a6f3dd-1.drv`.
  Its module SHA-256 is
  `f421904a6de0f62bca480e1bf4738de4cd53266125474a8158347591a0005197`.
  Structured inspection closes exactly on one `nfsd:nfsd4_sequence@0`
  replacement, 13 imports, two text relocation sections and changed objects
  `kernel/bpf/core.o` plus `fs/nfsd/nfs4state.o`; closure reports
  `matches: true` with no mismatch. All 35 ordinary import CRC checks match,
  the exact known 11 version diagnostics reproduced with no drift, and the
  ordinary preemption static-call records remain present. Releases `.1`--`.4`
  retain their accepted drv/output identities. No capture, VM, cache
  publication or deployment followed the build.
- With reusable infrastructure now integrated into remote `staging` at
  `6e5e98a9708ca35e4f437cc63a826e52c0f4c099`, architect0 owns the required
  clean batch-only successor design. The old 22-commit development branch and
  exact receipts remain evidence; the successor must fold caused repairs and
  status snapshots into logical release owners, exclude merged generic
  infrastructure, prove final semantic/artifact equivalence and generate a
  fresh source-revision-bound plan/capture before final qualification.
- Architect0's accepted clean-successor brief is `design.md` lines
  10641--10843, SHA-256
  `0e3a0ecc962ddca79209441d92a4504e99543c86931c705dea6ed15a16a56a2b`.
  It reconstructs six logical commits from exact staging: final `.1`
  qualification; final `.2` with repairs folded; `.3`; `.4`; `.5` plus its two
  shared NFSD helper/validator refinements; and one final target-page snapshot.
  Exact final scope is 147 additions plus six modifications. Projected blobs
  and modes must equal `af23f264d`, while every path outside the projection
  remains staging-owned. Implementer0 is the sole writer in a fresh worktree;
  the old evidence branch and unrelated dirty kernel-CVE worktree are excluded.
- The clean successor is complete in registered worktree `vpsadminos-batches`,
  branch `2026-11-27-livepatch-6.12.113-batches-r2`, at
  `e4fa13d1802cd1d0d9a99b626b8879da6a4d9fb9`, tree
  `5c75f85a40b1f0c02631a9d3e6e438c4263824e8`, from current staging base
  `3e12206ba49afd839ecdffce4d20219ed1fd8d6e`. Its six commits own final `.1`,
  `.2`, `.3`, `.4`, `.5` and the final target-page snapshot respectively.
  Target-specific `hybrid-validator-rows.sh` is correctly introduced by `.4`
  and evolved by `.5`; its `.4` fixture invokes production validators through
  the already-pinned Bash so the Nix sandbox does not depend on `/usr/bin/env`.
- Projection proof closes on exactly 154 paths (148 additions, six
  modifications), byte/mode-identical to `af23f264d`; every other path is
  byte-identical to staging, including the two staging-owned gem refresh files.
  Formatting/parsing/shell checks, `.4` and `.5` target-specific qualification,
  the 33-test aggregate/selector suite and exact five-producer no-realization
  identity evaluation passed. Release `.5` evaluates to the accepted drv/out;
  its output was later garbage-collected, so the retained artifact receipt is
  identity evidence and a future capture may need exact realization or
  substitution. No rebuild or copy occurred during reconstruction.
- Implementer1's independent read-only receipt passed every final gate: exact
  clean base/head/tree, six linear owners, 154-path projection and outside-path
  equality, `.4`/`.5` fixture ownership, staging gem isolation, exact five
  drv/out identities, resident `.1`--`.4` artifact hashes, retained `.5`
  one-function/13-import/two-relocation authority, and a fresh sourceRevision-
  bound five-member/24-row plan (plan SHA-256
  `c849a2c5f2e360271fa70e253b778e4d171aeb95761a79f1c7a536d151544396`).
  No mismatch or realization occurred.
- The final target-page blob `ddf37d19da7770d2a3884b3fa99b8e8462badc8a`
  is byte-identical to the previously reviewed final prose; the root writing
  pass made no cosmetic change. The full six-commit successor is now in
  mandatory complete-history review before any publication or fresh capture.
- Complete-history review found only stale `.5` producer-status prose. Root
  updated the target page to record the accepted one-function/13-import/two-
  relocation inspection while preserving pending capture, ordinary CI,
  24-row qualification, availability and rollout. Focused Markdown/link/MkDocs
  checks and the retained rereview passed with no remaining finding. Final
  reviewed successor is `92400a8653cb1da7e48a6e6b649d1fa48a253d34`, tree
  `24c5a93ddbd1771f31d98f82513a66d22744164a`.
- After a fresh remote-staging equality check, root published exact head
  `92400a865` to
  `refs/heads/2026-11-27-livepatch-6.12.113-batches-r2`. The first push was
  refused locally only because the fresh worktree lacked its Overcommit config
  signature; the normal signature was recorded and the single guarded push then
  succeeded with remote equality. No manual workflow dispatch or rerun exists.
- Exact push runs are registered with runtime CI observation: CI `46053102712`,
  Livepatch qualification `46053102754`, and Livepatch documentation
  `46053102731`, all attempt 1 at source revision `92400a865`. The standalone
  workflow owns fresh five-member realization/capture, ordinary target CI and
  all 24 serial qualification rows.
