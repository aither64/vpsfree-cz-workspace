# Final review: runtime package, cache and stable inline view

Status: independent review complete at96ea28; one Important finding, direct
remediation in focused checks. No Blocking or additional findings.
Session `2026-10-17-confctl-rust-rewrite-plan`; plan/state/design are adjacent.
Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-17-confctl-rust-rewrite-plan/

## Revisions and scope

Repository: `vpsfreecz/confctl`; worktree:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-confctl-rust-rewrite-plan/confctl-product-independent`.
Branch: `2026-10-17-confctl-rust-rewrite-plan-product`.
Complete comparison base: `cc40679d267165aecfa569128438bb55fe910268`.
Previously reviewed/published/user-consumed boundary:
`097d10dbb396bf6d9459b56f4aac96f8ceba4c55` (first 64 commits).
Final head: `96ea28eee30ba6e2488d77db526ead619b626d10`;
tree `a2b50c0d34be41d4b400e3134bf4a34ba42b9d10`. Worktree/index clean.

New commits, in order:

1. `767de90c9f9e6cb3cabbc9fd3a4ef61d2f6f9068`: runtime without tests,
   explicit qualification, independent stable input and hosted package checks.
2. `c6f45cd46829d87afbf0a124b9ccb1691b9dd598`: confctl-owned push/cache and
   daily stable lock automation.
3. `96ea28eee30ba6e2488d77db526ead619b626d10`: coherent internal event/decoder,
   process relay, operation checkpoints, renderer and owning regression tests.
   Producers and consumer share a replaced event contract and private live mode;
   the final unit keeps them usable together, without an intermediate broken API.

The complete 67-commit inventory, paths, parent chain, final diff and retained
lineage are in `branch-history-final63-addendum.md` (implementer3's final append).
Earlier inventory/reviews are linked there; reuse their actual bounded conclusions
while independently assessing the complete final history. Preserve the consumed
64-commit prefix and recovery refs. No new database migrations, persisted-state
format or remote helper protocol change. Prior creation/state migration lineage
is covered by the complete inventory and its retained consumer evidence.
No loose repair commits: quick-check fixes were included before these commits.

## Requested behavior and boundaries

Accepted architecture is recorded at design.md:18999 and :19105. Ordinary CLI
and helper installs must never run cargo test/rustc --test; explicit qualification
uses the same source/lock/pkgs. All five binaries/manuals/wrappers remain.
Auto-rollback is Rust, selected with target pkgs. Public shell selection stays
public; target helper selection stays target-specific. Cache misses may compile.

Confctl independently pins `github:NixOS/nixpkgs/nixos-26.05`, now exact
`1f607aa79b6356ed45d3cd3c8079c196e79efa2c`. Old vpsadminos/transitive lock
identities and VM fixture package selection remain. This is one new independent
stable-input stream, not a sequence of intermediate refreshes. No configuration
repository names, harvested pins, matrix or input-coupling interface.

Push/daily automation belongs entirely to confctl. Qualify exact committed source,
upload ordinary runtime only using existing SSH/cache/profile mechanism. Strict
host trust, existing secret, branch/system namespace, no untrusted PR credentials.
Daily update commits only its stable lock with normal hooks and directly calls
the cache workflow, avoiding suppressed bot-push triggers. Schedule activates
only on default integration. Existing x86 runner path evidenced, ARM hosted
qualification retained; ARM cache is outside the supported scope.

Fixed-height inline view from first paint, no two-row reserve, constant status
row budget, internal padding, aligned actual-completed percentages. Structured
Nix build transport only for live tasked builds. Unknown/zero/failed/overflow
totals show unknown percent; stop alone never means success. Raw evidence retained.
Compact completed build-group and machine snapshots remain in normal scrollback.
Real publication and final requested machine steps decide boundaries. Preserve
bulk ordering, health retry-all, partial effects and failed reboot truth.
Keep plain bytes, command admission ACK, prompts/foreground ownership, no-LF
anchor safeguards, cancellation joins and log retention. No alternate screen,
input reader, generic history database, crate split or new framework/dependency.

## Verification and documentation

Quick evidence is session `.cache/stable-cache-quick-{1,2,3,4,5}`. Actual first
failures remain recorded. quick2 passed locked workspace/all-target/all-feature
check; quick3 passed matching strict Clippy. Later changes only corrected fixture
runtime annotations and two fake required outputs. quick4/5 together passed all
14 focused filters (180 test executions): presentation64, terminal30,
diagnostic-boundary13, diagnostic9, app6, nix-progress4, nix-tests11,
process quiet-retry1/build-progress2/copy-progress1, build6, deploy16,
deploy-health2, app-build15. Final fmt0. No broad duplicate retries.

Package quick checks: Nixfmt, workflow YAML/inline shell/Python syntax, semantic
lock preservation, guarded no-IFD evaluation runtimefalse/qualificationtrue and
same source/deps. These were dirty-source quick checks, not final package proof.
Evidence clarification: only Nixfmt has retained exact-source proof through the
normal hooks below. YAML/shell/Python/lock/evaluation successes are owner1's
earlier terminal observations; raw files were not retained. Action release/SHA
lookups likewise have recorded observations, not retained API readbacks.
The final lock graph was independently reconstructed in owner3's inventory.
Do not treat these observations as exact-final package qualification.
Normal hooks passed for all three commits; receipt at
`.cache/stable-cache-commits-1/receipt.json`. Root verified exact final identities,
clean status and HEAD~3 equals097d. No long default/package qualification yet.

Changed durable docs: `docs/rust-packaging.md`, `docs/terminal-and-output.md`,
`skills/confctl-release/SKILL.md`. They describe supported behavior, explicit
qualification, cache prerequisites, failure and compatibility limits. Temporary
rollout evidence stays in session records. Read product AGENTS and package guide.

## Risk and review assignment

HIGH: SSH credentials/private runners/cache publication, deployment/rollback
result presentation, internal process transport and terminal ownership.
All four lanes apply: general, architecture/repetition, scope/proportionality,
risk/compatibility. Retained independent reviewer0, saved
`gpt-6.1-sol`/xhigh/read_only, roster40, ready; no model/effort override or fallback.
Read mandatory-change-review SKILL.md and all four lane references in full.
Perform review directly, read-only, without nested agents or long tests.
Report findings with severity/path/evidence, explicit complete-history,
repeated-update and migration conclusions. Do not infer merge/deployment approval.

Consumers: public packages/apps and mkConfigDevShell; shared target-pkgs recipe
through mkConfctlOutputs and standalone modules, including autoRollback. Their
selectors remain unchanged. Existing site402772 selects prior097d and is held
until reviewed final qualification; no site edit is part of this review.

Operational prerequisites still unproven: confctl access to org group3
`vpsadminos runners` and existing `VPSADMINOS_CACHE_SSH_KEY` visibility. Prior org
403/repo-empty lists are not absence evidence. No new secret/server/trust change.
After review, exact-head default tests, explicit qualification/runtime smoke,
bounded target-helper evaluation/build, hosted CI and public cache/no-build
substitution remain. No real host/VM campaign, default merge or lifecycle action.

Rollback restores package/input source together; immutable existing generations
retain their referenced helpers. TUI rollback changes presentation only. Existing
helper/state contracts support mixed versions; cache failure permits normal builds.

## Review result

Retained reviewer0 completed all four lanes at immutable
`96ea28eee30ba6e2488d77db526ead619b626d10`/treea2b50c0d. Actual identity:
thread01a14bb2-fba8-7a02-877a-0f6be1ba69b2, roster40, saved
gpt-6.1-sol/xhigh/read_only. Current/session binding matched, no overrides,
fallback or nested reviewers. Read-only committed-source/history and completed
static evidence inspection; no tests/build/network/store/host/active-run polling.
Report returned through the session assignment on2026-10-26.

ONE Important R1 (general+risk), no Blocking/additional Important/Advisory:
deploy checkpoint inference includes the reboot ID for any error although the
reboot prompt/target/cancellation may fail before TaskPending admission. Actual
Presentation rejects the unknown ID, adding EventDelivery and preventing the
known partial/canceled checkpoint. Owner2 assigned bounded actual-admission
tracking and regression through Presentation; no long checks or Git yet.
Locations at reviewed source: deploy.rs1116–1118/1194–1198,
deploy/reboot.rs74–123, presentation/model.rs91–102 and mod.rs705.

General conclusion: apart from R1, implementation meets runtime/explicit-test
split, independent stable input, confctl-owned cache/daily automation and stable
inline view. Same recipe/source/lock/pkgs qualification is lazy; runtime has no
qualification input. Five binaries/wrappers/manuals/notices retained. Structured
live transport preserves stdout JSON, raw evidence, native outcome and publication
authority; plain output remains on its previous path. Docs match owning behavior.

Architecture/repetition: no additional finding. Shared package recipe owns public
and target builds; shared qualifier prevents copied hosted/cache rules. Nix owns
record interpretation, relay transports events, operations own completion facts,
presentation owns geometry/snapshots without model finalization. Health retry-all
remains intact. No generic ledger, alternate renderer, input reader or crate split.

Scope/proportionality: no additional finding. The three functional commits and
coherent event/producer/consumer unit are justified; no repair tail or speculative
framework. Keep R1 private and local, without execution reordering.

Risk/compatibility: R1 only. Cache workflow gates owning-repo push/schedule,
preflights missing secret before private allocation, limits write permissions to
daily update, checks revision/x86 and strict existing SSH trust, cleans only its
temporary key. Runtime upload follows explicit qualification/installed checks;
flat confctl/branch/system profile avoids collisions. Daily lock guard and normal
hooks/nonforce remote checks remain; direct reusable call avoids bot-trigger gaps.
Actual group/secret/trust/upload/server availability remains unqualified.
TUI keeps output-only diff painting, foreign/no-LF anchors, before-spawn ACK,
prompt/foreground barriers and checked joins. Progress cannot finish tasks.

Complete67 history/consolidation independently accepted: all objects/sole parents,
first64 exact097d, first61 exact60fb, protected39 and genuine448 fifth retained.
Inventory49986B SHA8913e2e24fae3745775d30247c497312257e3126e85095a7c130579de2bbb3e0;
original prefix37703B SHA7d58dabe unchanged. Whole diff777 entries,
+110674/-12804,649A/25M/99D/4R100,781 touched/unpaired equal. New delta29paths,
+2631/-606; binary diff179412B SHAee68ee39845f64ba6150918e6385a48ca24d53e751f976d406ebf54650b9c486.
Normal commit receipt SHA38398efca5be038b4bd815ea38520bc1229f10cde29d56667206140dc450fcbb;
all29 source hashes/modes, three trees/parents/messages and only owning ref
advancement independently matched. Earlier64 review reused only at its actual
7ddec identity plus separately recorded root corrections/consumed097 boundary.
No obsolete approach or transitional repair tail; R1 belongs in owning67.

Repeated streams: all8 old nonroot lock nodes' metadata/edges/follows preserved
under renumber; sole semantic root edge change is independent stable1f607aa.
Old fixture8b8c remains explicitly selected. One new public-stable stream,
no redundant refresh. Cargo/toolchain/example lock/manual/reference/src/remote/
oracle1597 unchanged from097d. Root lock blob a6f6d65c3281125667ff483d3a3b6a1bee6fee2d.

Migration conclusion: NO DATABASE MIGRATIONS across complete67, no new persisted
state/helper protocol migration in65–67, no obsolete transitional migration.
Existing Ruby→Rust/operator/site compatibility and paired source/settings/scripts/
wrapper/producer rollback contracts remain. Existing generations keep immutable
helpers; rollback does not undo completed effects. Product097/site402772 recovery
boundaries retained; future site pin separate. Production use outside recorded
consumption remains UNKNOWN. Review supplies no integration/deployment approval.

Evidence limits retained:180 executions across14 overlapping filters, not180
unique tests or a full suite. quick1–4 failed at their actual gates; later successes
do not relabel them. Package static/action-ref terminal observations lack retained
raw files, while normal hooks/source binding and independently reconstructed
lock graph are retained. Reviewer accepted this as evidence limitation, not an
additional source finding; planned guarded qualification/hosted checks resolve
the remaining relevant scope without a replay framework.

R1 source freeze: owner2 changed only deploy.rs, deploy/reboot.rs and owning
deploy/tests.rs. Private Completion returns original outcome plus a terminal ID
only after pending/final-result ACKs. Both callers consume that field. Actual
Presentation regression covers canceled/invalid-target/EOF before admission and
preserves known rows/partial marker/original error. Root inspected exact diff;
direct step9 remedy, no new public boundary or full-review rerun. Owner1 released
focused fmt/check/Clippy plus deploy/reboot/app-build filters, long checks held.
The reviewer did not inspect or approve this uncommitted remedy. Root owns direct
step9 inspection/check acceptance and folding; only changed-design/public-boundary
work would require affected-lane rereview. Exact-final package/target-helper,
hosted x86/ARM, cache signature/no-build substitution and visible/site adoption
remain later gates.

Root step9 acceptance: exact3file R1 remedy passed one focused batch at dirty96ea
plus that remedy: fmt0, locked all-target/all-feature workspace check0,
strict matching Clippy0; deploy18/reboot2/app-build15 passed (35 executions).
Evidence `.cache/stable-cache-review-quick-1`, batch/native/all6gate statuses0.
Direct inspection shows both callers use the same actual-terminal-ID boundary;
owning actual Presentation regression exercises preadmission cancellation,
invalid-target and EOF, preserves original error and known partial rows.
No changed public contract/design requiring step10 rereview. Root accepted R1
and released normal-hook folding into owning67 with immutable96ea preserved.

Corrected final owner67 is now `60e43a190a1d3756bceb7a7186631f8dc4100763`,
tree `c739f686b222e5e2e22a9e6a0b835b005d7fd623`, parent exactc6f45cd. Original
review remains bound96ea, preserved under
`preserve/2026-10-17-confctl-rust-rewrite-plan-96ea-before-stable-cache-review-fix`.
Normal amendment hooks0, same author/date/full message; exact3file R1 delta
+307/-83, source bytes/modes unchanged through hooks, clean final. First66 and
consumed64 untouched. Receipt `.cache/stable-cache-amend-1/receipt.json`.
Root independently verified head/tree/parent/clean and prefix/preservationref;
owner3 adding narrow inventory correction. No review conclusion relabelled.

Post-publication CI narrow fix: both native package jobs at60e43 failed before
qualification because shallow checkout lacks revCount. Owner2 changed ONLY
rust.yml package checkout fetch-depth1→0 and cache.yml Nix checkout fetch-depth0;
regular Rust job/action refs/other bytes unchanged. Psych parse, semantic delta,
inverse text reconstruction and root diffcheck/inspection passed. This repairs
the existing reviewed workflow contract with no new public boundary, source
filter or fallback. Root accepted narrow direct fix; normal-hook folding into
owners65/66 and unchanged Rust67 replay released, published60e43 preserved.
No fresh full review or unaffected Cargo campaign needed; corrected exact-head
hosted native qualification remains required. Old60e43 package/default results
retain their source/derivation identities, not relabelled as corrected artifacts.

Depth correction folding completed normally: final67
`affcbf3ef576c79573ddf21f53a4844c21765039`, tree
`95ae28c46c8f17ea1f42bc9069ce0f409118ccfc`; owners65d7d7a454 and6629250afd.
First64 exact097d; all three normal hooks0, same authors/dates/messages and clean.
Old published60e43 preserved first at
`preserve/2026-10-17-confctl-rust-rewrite-plan-60e43-before-checkout-depth-fold`.
Old60e→affc differs only two YAML depth edits (+2/-1); Rust/R1, pins and all other
bytes unchanged. Root inspected actual diff before folding and verified final
head/tree/chain/clean. Completed receipt `.cache/stable-cache-depth-fold-1`.
Source review remains96ea plus separately accepted narrow remedies, not a
fictional new reviewer report. Exact-head hosted package checks remain pending.
