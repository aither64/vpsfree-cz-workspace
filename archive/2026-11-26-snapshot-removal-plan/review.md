# Final independent review: dataset snapshot removal

Reviewed 2026-11-27 by reviewer0, retained gpt-6.1-sol / xhigh, read_only, thread 01a219ca-c05f-72e0-8a90-f8aea0695f6d. High risk. Lanes: general, architecture/repetition, scope/proportionality, risk/compatibility. No fallback, nested reviewers or subagents. Bound dev-session current and live same-session roster verified. Both environment identity markers were absent; exact bound literals were supplied together only to read-only CLI queries.

## Findings

### Blocking

None identified in the assigned committed ranges.

### Important

**I1 — Retained transaction history prevents rollback to a backend lacking the new STI class.** Risk/compatibility and general/documentation. Introduced by vpsadmin 10df8f0230507d63551ec727605c61dca3c7985c, api/models/transaction_chains/dataset/remove_snapshots.rb:2; incomplete rollback advice at docs/storage/remove-snapshots.md:104-110.

RemoveSnapshots inherits TransactionChain. The existing fire2 path instantiates and saves the subclass (api/models/transaction_chain.rb:82-110); transaction_chains.type is the normal persisted ActiveRecord STI discriminator. ApplicationRecord and TransactionChain have no unknown-type fallback. The base 99207a8d has no RemoveSnapshots definition. Normal closure updates state and releases locks without deleting the chain (libnodectld/lib/nodectld/command.rb:198-231). Consequently an old API reader can raise ActiveRecord::SubclassNotFound on completed removal rows through transaction history or action-state lookup, even after every pending task is finished or reconciled. This also constrains mixed API-worker rollout once a new worker writes the first row.

Smallest correction: state the retained-history compatibility boundary in owning recovery/deployment guidance. Upgrade every API history reader before enabling removal. Once a removal chain exists, rollback must retain a compatible class definition/backend, including for completed history; merely finishing pending chains is insufficient. Do not mutate historical rows or introduce a generic fallback framework.

Disposition at report time: lead accepted I1 and assigned A a narrow documentation correction. No corrected commit was included in the assigned ranges; lead must record exact corrective head/diff and direct wording verification. The narrow correction does not call for an unchanged broad API-spec rerun.

**I2 — The new long storage scenario assumes two scheduled backup destinations, but its ordinary plan registers one.** General/verification. vpsadmin 44a76f5f1e8e61189616d88fc2aedee17bb22ea4, tests/suite/storage/dataset-snapshot-removal.nix:273-302, especially :277.

The last example expects cached_plan_jobs to contain two backup actions and then assumes both pools received the scheduled full/incremental continuation. Both ordinary and test daily_backup definitions call backup once (api/config/dataset_plans.rb:5; tests/configs/vpsadmin/api/dataset_plans.rb:5). DatasetPlans::Executor#add_backup selects one open destination using take! and creates one DatasetAction (api/lib/vpsadmin/api/dataset_plans.rb:93-105). The scenario's ensure_dataset_backup_plan helper only registers that ordinary plan (tests/suite/storage/remote-common.nix:106-126). Earlier explicit fire_backup calls create chains, not additional scheduled actions. Therefore this scenario will fail at expected size 2 before establishing the advertised continuation proof; relaxing only that assertion would leave the second pool without its expected new history.

Smallest correction: prove the actual single retained scheduled destination through its cached job, and exercise the other pool's full/incremental continuation through explicit ordinary Backup calls. Preserve both-pool data checks, the real retained-job path, source preservation and the full-then-incremental assertions. No production plan change or generalized test harness is needed.

Disposition at report time: lead accepted I2 and assigned E exactly that bounded fixture correction, with quick source checks and an exact head/diff addendum before the VM run. Correction remains outside the reviewed heads. A direct focused inspection suffices if it follows this remedy without expanding behavior.

### Advisory

**A1 — Explain the Go preview output limitation to SDK readers.** General/documentation; vpsadmin-go-client e5605d095d03311770b515facb885e1ae7dd5c86, client/resource_dataset_action_preview_snapshot_removal.go:142-146 and README.md:385.

The generated preview output retains only ManifestDigest and ManifestVersion; Custom manifest is discarded and Envelope preserves no raw payload. This is inherited generator behavior, not handwritten drift. It does not break the requested PHP/React consumers or backend stale-digest guard, and I do not require a generator expansion in this feature. However, README currently explains Custom input omission only. A brief output limitation note would prevent SDK users from assuming the new typed preview supports complete inventory review. The existing low-level transport with a suitable response type or another client is the bounded workaround. Generator enhancement is optional follow-up.

## Exact review scope

Worktree prefix: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-snapshot-removal-plan/.

- vpsadmin: 99207a8dcd92f5907c52dbc99af52b30aa7ecac1..44a76f5f1e8e61189616d88fc2aedee17bb22ea4; complete series 10df8f023 (backend), 355433439 (PHP), 44a76f5f1 (storage scenario).
- vpsadmin-go-client: c91d9aeb04c21f6a491f2703f707a661323aec61..e5605d095d03311770b515facb885e1ae7dd5c86.
- vpsadmin-rust-client: 1ea32ccac64e35e325ae6bc47af1149ba5d89d17..313ae63950c757ddba7bbdf08773f31f99b00614.
- vpsadmin-typescript-client: c4e0b85b9f12656500b3acf9b9786cecc3c3c5c1..18d58b97e48a87c7b9248e1efaddbf30dc1a6dbd.
- vpsadmin-webui: ed4e67a9db36758a7b3549141a0e348a4acf03be..93971218680ac29a9eed37bbcb36f30a65f1de99; complete series ad8511d0 (SDK input), 93971218 (feature).

Supplied bases equal each range's merge base. All five worktrees/indexes were clean and at those heads when checked during review, before owner remediation. I inspected final diffs, complete series/messages, relevant underlying storage/transaction/scheduler code, generated action bindings, both UI flows, tests, owner evidence, and documentation. No checks, builds, integration runs, source/index edits, network publication, deployment or lifecycle actions were performed.

## Scope and architecture conclusion

The original request and explicit later decisions authorize administrator-only all-pool snapshot/history removal, relevant backup branches/trees including heads/empty structures, default plan disabling with an explicit opt-out, and complete-inventory double confirmation in PHP/React. The later implement instruction authorizes the implementation. The supported boundary is active datasets with one current source and one owner, with explicit logical recursion; inactive/backup-only cleanup remains separate.

The vpsadmin diff is 28 files, +2944/-45 including tests/catalogs/docs; React is 35 files, +1535/-27 plus the 349879-byte SDK archive. SDK diffs are predominantly mechanical outputs/provenance. Handwritten growth serves the actual inventory, concurrency, deletion-order and UI requirements. It does not introduce a generic purge framework, persisted preview service, new node protocol or schema subsystem. DisableBackups reuse plus focused manifest/order helpers is proportionate. Existing ordinary deletion and cleanup behavior is retained except the necessary download base-reference reconciliation.

Recorded team initialization was 2026-11-26 21:37Z and source commits landed the following morning; available evidence does not establish one uninterrupted active-work clock, so I did not count overnight wall time or sum parallel member clocks. Delivered milestones include frozen contract, actual API serialization, corrected RR association behavior, queued-lock proof, generated SDKs, both UI flows and quick-check results. No scope reduction beyond the documented supported dataset boundary is needed.

Storage policy belongs to the API. Both UIs validate the Custom boundary but do not calculate deletion IDs/digests or duplicate branch teardown logic. PHP uses existing forms, CSRF/session progression, notification/perex and local redirect. React uses existing ConfirmDialog, preflight, task tracking and uncertainty machinery; its complete inventory remains on the underlying review and final dialog identifies the same scope/options/totals. The requested two deliberate stages justify the extra interaction. No new result page, polling subsystem or BFF endpoint appears.

## Correctness, public API and recovery conclusion

The additive actions are explicitly admin-only. Preview uses a read-only repeatable-read view without persistent resource locks. Removal reacquires the managed storage scope, refreshes authoritative associated rows, checks availability/pending/dependency/automation state and compares the complete canonical digest before staging mutation. Source/copy locks align with ordinary managed snapshot, backup, transfer, plan, clone and descendant creation writers. Supported operations cannot silently add unreviewed history after acceptance.

The branch graph rejects external/cyclic/mismatched references and orders dependent branches before origins; existing snapshot-copy deletion preserves shared metadata until its last membership. All backup history precedes source snapshot commands. Existing 5212/5207/5214 commands use exact nonrecursive zfs destroy paths. Live filesystem/DIP shells, unrelated datasets and shared group members are preserved by construction, subject to the remaining real-storage proof. The irreversible suffix and ordinary confirmation handling are truthful about partial failure. No force-unmount, clone destruction, hold release or automatic resubmission is introduced.

Generated clients add the correct paths, booleans, required digest and ordinary removal metadata. Rust retains the manifest as serde_json::Value; TypeScript retains unknown for UI validation. Existing consumers remain compatible with additive actions; new calls against old servers must be gated. PHP/React inspect capability before exposing the operation. Capability descriptions do not prove a fleet is uniformly upgraded. I1 requires all API history readers to understand the new persisted discriminator before use, even though no schema migration is needed.

The React local archive is a genuine explicitly identified development dependency, not the published 0.7.0 artifact. The manifest/lock/Nix override and provenance consistently identify that candidate, and no BFF or HaveAPI dependency update is hidden. This is allowed for development review. A separately authorized published TypeScript release containing both actions must replace the temporary archive/overrides before React merge, with refreshed evidence and applicable review. This report does not waive that gate or certify package execution.

Backend rollback cannot recover deleted snapshots or removed memberships. Failed/fatal tasks need actual node/confirmation reconciliation, with fatal ownership retained. Unknown client outcomes need existing task inspection before deliberate retry. Completed-history compatibility additionally follows I1.

## Whole-branch history and migration conclusion

The complete eight-commit cross-repository series has a coherent backend/PHP/storage-test/generated-SDK/React-input/React-feature split. Supporting tests/docs remain with their behavior. No unrelated bundled subsystem was identified.

No obsolete implementation, transitional protocol, unused branch-iteration shim or fixup commit remains in the assigned histories. Read-only range-diff confirms old B/E 10df8f0..838af886 became 10df8f0..44a76f5 with only the accepted viewport amendment in B and identical E source. Historical refs/provenance are honest; there is no claimed deployment or externally consumed migration boundary requiring a superseded implementation.

Each SDK has one generated update stream; React has one SDK dependency/input commit. No repeated update stream currently requires consolidation. The eventual published SDK replacement belongs to the same stream and must be consolidated before merge. Direct review fixes should receive the ordinary final consolidation check; no merged-history rewrite is requested.

**No migrations.** No migration versions or transitional schema steps appear in any reviewed range; none were merged, released, deployed or externally consumed. The new persisted STI value still creates the compatibility boundary in I1. A's export source is retained honestly as 10df8f0; later PHP/test commits do not change API/plugin/exporter inputs.

## Documentation placement and preservation: seven questions

1. **Reachable entry points:** vpsadmin docs/README.md -> storage/README.md -> remove-snapshots.md and webui-backup-cleanup.md expose the lasting behavior. React README -> design handbook -> requirements/workflows/API/client/package contracts exposes its behavior. SDK README/development paths retain generation entry points. No removed entry point was found.
2. **Audience/owner/home:** the full wire/storage contract resides in vpsadmin docs/storage/remove-snapshots.md; PHP has its owning UI explanation and React links its contract. Generation stays in API/SDK development docs. React execution evidence uses its required dated work-log convention; session plan/state/evidence remain coordination records. I1 needs the explicit maintained software-rollback constraint beside the owning recovery advice.
3. **Useful after initiative:** lasting feature/reference explanations stand without private session context. Selected development SDK input details are needed to identify current package bytes, and are explicitly temporary with a before-merge replacement condition. Execution status remains separately labeled. No supported feature contract was moved into private records.
4. **Factual/source/evidence fidelity:** defaults, full inventory, stale marker, receipt and partial-failure statements match inspected source. Prepared VM/browser/Rust/package checks are distinguished from actual owner quick passes. I2 is the concrete exception to the scenario's claimed two-destination retained-plan coverage; its source needs correction before execution.
5. **Preserved prerequisites and failure semantics:** no substantive documentation move/removal loses existing recovery paths or anchors. Data-loss, partial completion, unavailable pool, unknown acceptance and explicit retry constraints are retained. I1 adds the missing retained-history rollback limit.
6. **Upgrade applicability/retirement:** no schema/storage upgrade path is introduced or retired. API support precedes UI calls; the published SDK precedes React merge. The active-source boundary and irreversible deletion limit are explicit. Old API-worker/rollback applicability must be tightened per I1; completion of tasks alone is not enough.
7. **One authoritative contract and prose fidelity:** UIs link to the backend manifest rather than redefine storage policy. EN/CS controls preserve machine keys and destructive meaning. The feature-branch link targets retained source and must remain reachable when published. No KB page was changed, so there is no new annotation inventory to certify. Exact pushed-UI KB contract/page/capture assessment remains outstanding; no stale screenshot or unchanged-page conclusion is inferred from the cached baseline. A1 is a small SDK reader-facing omission.

Placement/preservation is otherwise appropriate. Important exceptions are I1/I2; A1 is optional. No supported upgrade/recovery guide was retired.

## Remaining gates and decision

Two Important findings require owner fixes or explicit recorded disposition before continuing under mandatory-change-review. Both were promptly reported and accepted by the lead; exact correction heads are pending this report. No separate broad review is required for the specified narrow remedies, but changed scope/contracts require the affected lane review.

After reconciliation, meaningful remaining proof is actual two-node ZFS teardown and source/content/checksum/GUID/quota/VPS/unrelated-history preservation; hold-induced partial failure and fresh-preview retry; corrected retained-job/full/incremental continuation; actual PHP/React bilingual desktop/mobile interaction/screenshots; Rust compiler/default+blocking/MSRV/docs/package/real-server gates; React build/package execution and exact-UI external KB assessment. Owner quick checks were reviewed as evidence and were not rerun here. No VM, browser, Rust execution or publication success is claimed.

This is a completed independent source/history review of the exact ranges above, not integration or deployment readiness. Lead owns reconciliation, saving this report as review.md, postreview verification and separate integration/publication/deployment authority. Reviewer remains read-only and session remains open.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/

---

Direct narrow-fix inspection complete for I1 (mandatory-change-review step9; not a broad review rerun). Read committed 44a76f5f1e8e61189616d88fc2aedee17bb22ea4..d0f549280b2f87d0a31c1e3ae1da2dc71a441f58 and full resulting docs/storage/remove-snapshots.md. Only that document changes (+11/-3). Its Safety and recovery section now explicitly covers retained completed-chain class names, every API history reader, compatible RemoveSnapshots definition/backend on rollback, pending completion being insufficient, and no historical-row deletion/rewriting. Existing pending-task reconciliation and irreversible data-loss limits remain. This directly addresses I1; recommend mark I1 resolved at d0f549280b2f87d0a31c1e3ae1da2dc71a441f58 after lead acceptance. No API/schema/export input or migration change occurs in this diff, no new design/scope, no further affected-lane review indicated. No checks/tests or mutations by reviewer. Original five-range report remains the complete review; append this closure and retain I2's pending E correction plus A1 advisory disposition. Identity reverified against bound slug, both environment markers absent. Reviewer0 retained gpt-6.1-sol/xhigh/read_only.

---

## Lead reconciliation and long-check release

The full independent report above is retained verbatim. Under the skill's direct
narrow-fix rule, the lead accepted these committed corrections without a broad
review rerun; no public API, schema, runtime or supported behavior expansion:

- I1 resolved at vpsAdmin `d0f549280b2f87d0a31c1e3ae1da2dc71a441f58`, parent
  reviewed `44a76f5f1e8e61189616d88fc2aedee17bb22ea4`. Only the owning storage
  document changes. Direct main wording inspection and reviewer addendum confirm
  retained completed STI history/readers/compatible backend requirement, no row
  rewrite and preserved irreversible/pending recovery limits. Ordinary hooks pass.
- I2 resolved at vpsAdmin `84bfc24b42bd2effc2e6e99b8e0479288ddde71d`, parent
  I1 docs head. Only the new scenario changes (+19/-5). Direct main diff confirms
  one actual retained scheduled destination; both full/incremental phases use its
  cached job and explicit ordinary Backup for the other destination. Original
  both-pool/source/data assertions stay and retained job equality is added. Owner
  Nixfmt/parse/Ruby syntax and required hooks pass; tree/index clean. No VM pass
  is claimed before execution.
- A1 resolved at Go `bc8e3c3ae37cb5e53fdb298c54c875c43b935af8`, parent reviewed
  `e5605d095d03311770b515facb885e1ae7dd5c86`. README-only +9 explains omitted
  Custom output/no raw field copy and existing DoBodyRequest workaround; exact
  supplied English copy and existing input/error guidance preserved. Generated
  source/schema/runtime/locks unchanged; no new hook framework or migrations.

Final post-remediation series retain the complete reviewed implementation plus
three independently reviewable documentation/verification corrections. No obsolete
protocol/schema/implementation, migration, repeated generated/dependency update
or hidden uncommitted feature source remains. Exact source/input equivalence is
retained by A/C/E evidence; no unnecessary export or unchanged test rerun.

Independent final source/history review is accepted with these dispositions.
Remaining long tests, packages/screenshots, exact-UI external KB assessment and
CI are execution gates, not claimed results. Published SDK replacement is still
required before React merge. No default integration, registry publication,
production deletion or deployment is approved. Session remains open.


## Postreview visual correction

The complete React range reviewed above ends at93971218. Owner inspection of
actual desktop final-dialog originals found long total labels overlapping in the
four-column modal. Narrow correction `189ce85e5836df5ecc3d098e6202fdbb943fdd96`
changes three files(+5/-4): final-dialog compact two-column totals, cell wrapping,
and actual dt containment browser assertion. No copy/data/API/digest/permissions/
stage/task behavior changes. Main directly inspected exact diff and original new
EN/CS desktop screenshots; focused40component/app+E2Etypes/style audits and four
actual newhead EN/CS desktop/Pixel5 mainflows pass. Mobile originals byte-identical
within scope. The fix meets direct narrow-fix verification without broad re-review.
Old full2680suite/12browser evidence is retained only within unchanged scope;
newhead package builds remain separate pending execution. Interrupted old build
was reconciled terminal before edits and is not represented as passed.


## Runtime fixture correction after failed first storage run

Original isolated storage run at84bfc24b terminated failed6/6 due a first setup
gap: unrelated standalone dataset on hypervisorpool lacked VPS required by the
existing snapshot action. No original deletion/preservation pass is claimed.
All original guest/process/lock effects ended through native cleanup; complete
immutable input/log/disk receipt retained. Narrow corrected commit
`830242d322cb8762d7cd152150ab37c79ec82de6` changes one scenario(+7/-3): supported
before(:context) setup stops dependentexamples on setup failure, unrelated fixture
uses existing create_vps+dataset_info pattern. Exactmain diff inspection, owner
same-lexical-context/helper/mapkeys proof, pinnedformat/parse/Rubysyntax and normal
hooks pass. No product/API/schema/runtime/generator/plan/runnerframework change.
The narrow fixture correction is accepted directly; actual corrected runtime
proof remains required and is not inferred from static checks or old failed run.

## Shared browser authentication locale correction

The PHP browser run at `830242d322cb8762d7cd152150ab37c79ec82de6`
failed when an existing bilingual cleanup test called logout after switching to
Czech: the shared helper expected English. The new removal test was
serial-skipped, so this run provides no acceptance of that flow. B reported two
passes, one failure and one not run, then accounted for all native effects and
returned VM resources.

Lead directly inspected commit `d5c30654e8f0b89a602f730cbce41d3a2e4f155a`,
parent `830242d322cb8762d7cd152150ab37c79ec82de6`, and the complete resulting
`tests/playwright/webui/lib/pages/auth.cjs`. Its sole change is four English/Czech
label alternatives, including the login check affected by persisted language.
Form selectors, username checks, OAuth flow, roles, timeouts and test coverage
are unchanged. Node syntax, whitespace and the ordinary hooks passed; B's actual
pinned Chromium check passed for four synthetic EN/CS admin/member controls,
including logout click and the post-logout login control. This check uses no
navigation/network/server and proves the locator boundary only.

The correction is accepted under direct narrow-fix verification, with no new
design or contract requiring affected-lane review. API/exporter/flake and E
scenario inputs are unchanged; no migrations. Full PHP browser verification at
the corrected source remains required. This addendum records lead acceptance,
not a new independent reviewer report or a passing VM result.

## Endpoint coverage bookkeeping correction

API Specs run `45985678144`, attempt 1, at `830242d3` failed one full-foundation
endpoint inventory example: the two new actions were absent from the covered
list. A's native topic results establish that the action/model examples passed
in both plugin modes and the other 25 topics passed; the topic mapping aggregate
reported the failed matrix rather than missing or duplicate files.

Lead inspected commit `fb1a387147397654addfa6a1d4369eb6ee56e14f`, parent
`d5c30654e8f0b89a602f730cbce41d3a2e4f155a`. It adds exactly
`dataset#preview_snapshot_removal` and `dataset#remove_snapshots` in the existing
ordered covered list in `api/spec/api/covered_endpoints.yml`. The focused actual
full-plugin endpoint inventory spec passed (1 example, 0 failures); normal hooks
passed and the index/worktree are clean. No pending entry, behavior, schema,
runtime, API, generator or migration change is involved. A retains the relevant
runtime/exporter/package/fixture/input equalities; E's sealed d5 run does not
read this YAML and remains attributed to its original tested head.

This narrow bookkeeping correction is accepted directly without another
independent review turn. It closes the identified omission; final-head remote
CI and the outstanding storage/browser outcomes remain separate required proof.

## Coherent browser locale and artifact-retention correction

The fb1 browser run passed the three preceding cases, including bilingual admin
cleanup, but the removal case failed before preview: the shared dataset editor
helper expected an English heading after a previous case persisted Czech.
Original native effects were accounted for and resources returned. Textual
failure context was retained; guest-only PNG/trace paths did not survive cleanup.

Lead inspected the full committed three-file diff at
`6dd2e06b51ee54ee57e9e115e849717a6223094e`, parent
`fb1a387147397654addfa6a1d4369eb6ee56e14f`, plus existing run_playwright error
handling and B's public transfer boundary check. The correction accepts the
actual English/Czech edit heading, captures twelve original options/review/final
unchecked PNGs across the existing locale/viewport paths, and exports only this
script's complete result directory with declared tar and public pull_file before
cleanup. The host copy sits outside shared-dir. An original browser error takes
precedence if export also fails; export failure after otherwise-successful
execution fails acceptance. No generalized collector or runner option is added.

Eight actual PHP-rendered browser boundary cases and four real public
Machine/SharedDir transfer/error cases passed, with no VM/server/network/API
mutation. JS/Nix/embedded Ruby checks and ordinary hooks passed; index/worktree
are clean. The original roles, selectors, assertions, serial setup, permissions,
digest and confirmation stages are preserved. API/PHP/runtime/package/flake/E
scenario inputs remain identical, with no migrations or new public contract.
This bounded corrective verification change is accepted directly. Full VM
removal-flow execution and twelve host-original visual inspection remain unrun;
local boundary checks are not represented as that acceptance.


## 2026-12-09 — Final affected source/history review

Lead accepted this four-lane source/history review for the frozen final ranges.
Runtime, package, cluster and integration acceptance remain separate. The two
reviewer-delivered bodies follow verbatim, in order; only their transport
headers and following blank lines were omitted with reviewer authorization.
The original review and all earlier closure text above are preserved.

# Final affected review — 2026-12-09 rebase and populated review preparation

## Findings

**Blocking: none. Important: none. Advisory: no new source finding.**

The prior I1 retained-STI-history correction, I2 single-scheduled-destination correction and A1 Go Custom-output explanation remain present. This review does not reopen those accepted closures.

The inherited React Router audit findings and unpublished TypeScript SDK remain explicit development limitations, discussed below. Their recorded development-only disposition is not production or integration readiness.

## Reviewer, authority and method

Reviewer0, retained gpt-6.1-sol / xhigh / read_only, review purpose, thread 01a219ca-c05f-72e0-8a90-f8aea0695f6d. Live exact-session roster verified ready and settings unchanged. No fallback, model/effort override, nested reviewer or subagent. dev-session current printed 2026-11-26-snapshot-removal-plan; both environment markers were absent and the trusted thread binding matched. Exact bound literals were supplied together only to read-only CLI queries.

This is the requested new final affected review after committed changes and owner quick checks. It covers all four mandatory lanes: general, architecture/repetition, scope/proportionality, risk/compatibility. Current workspace and repository instructions and applicable procedures were read; unchanged source-guidance reads were reused where applicable. Review consisted of committed history/diff/source and existing evidence inspection. No application/check/build/VM/cluster/package/watcher was launched, no source/index/record was edited and no lifecycle action was taken.

Return this report verbatim for the lead or authorized assembler to append/reference in existing review.md; preserve the original review and closures.

## Scope and proportionality

The current user request is rebase onto current defaults, then a populated development environment for human review of PHP and React. The settled feature remains administrator-only removal of all selected source/backup history, including relevant heads, historical/empty branches and trees, with recursive:false and disable_plans:true defaults, explicit opt-out, complete inventory/digest and two UI confirmations. Live filesystems/VPS/copy shells/unrelated state remain protected. The current request adds no default merge, registry release, production deletion, production deployment or session-lifecycle authority.

The current vpsAdmin feature diff is 36 files, +3142/-60; React is 35 files, +1535/-27 plus the retained 349879-byte SDK archive. The substantial feature was already independently reviewed. New vpsAdmin adaptation is bounded to current packaged-PHP fixture metadata/routes, finite language/plan reads, screenshots/public artifact retention and exact CI classification, plus source-consistent documentation. It does not restore the retired cluster-browser harness or add a new simulator, purge framework, persistence layer or protocol. React conflict resolution preserves current-main additions alongside the accepted feature; its extra layout fix is folded into the owning feature commit.

The retained records distinguish the November implementation/check milestones, parked expensive verification, and the December rebase/preparation milestone. Calendar elapsed time is not an uninterrupted working-time measurement; I did not sum parallel clocks or treat the historical capacity wait as implementation effort. The useful current result is clean consolidated branches with final-input quick evidence. Populated runtime and human-review URLs remain the next milestone; they are not claimed delivered by this source review.

## Exact current branch/history review

All worktrees are beneath /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-snapshot-removal-plan/. I verified all five current heads, merge bases and clean working/index states.

| Repository | Current base | Reviewed final head |
| --- | --- | --- |
| vpsadmin | d0d4d39c0a9e101a65b004521e778ada964ed53f | f9081332fe8cdaf52af234faa0276e966beea4af |
| vpsadmin-webui | ae58f7f3119c3223d1b9eafde3e243071a67a048 | 8c3ac81ef9f4fcbaec9c9dfd3f611d2c0ffb5f09 |
| vpsadmin-go-client | c91d9aeb04c21f6a491f2703f707a661323aec61 | bc8e3c3ae37cb5e53fdb298c54c875c43b935af8 |
| vpsadmin-rust-client | 1ea32ccac64e35e325ae6bc47af1149ba5d89d17 | 313ae63950c757ddba7bbdf08773f31f99b00614 |
| vpsadmin-typescript-client | c4e0b85b9f12656500b3acf9b9786cecc3c3c5c1 | 18d58b97e48a87c7b9248e1efaddbf30dc1a6dbd |

Complete current vpsAdmin series:
1. ddda6e75e94ae702c3da8f2d46458d1ea5877408 — API, supporting specs/locales/covered endpoints, owning storage documentation including STI recovery.
2. 7c0b45af4d7afafce0ba5586c78d9dece4946404 — PHP flow, supporting localized catalogs/regressions/docs and current packaged-PHP browser fixture/evidence handling.
3. f9081332fe8cdaf52af234faa0276e966beea4af — real-storage scenario plus registration/exact inventory/consumer selectors.

Complete current React series:
1. ae28617dc5e35653b41c1f3ea4da916aced17437 — one development SDK input.
2. 8c3ac81ef9f4fcbaec9c9dfd3f611d2c0ffb5f09 — feature, tests, docs and accepted compact confirmation totals fix.

Go remains generated synchronization e5605d095d03311770b515facb885e1ae7dd5c86 plus independent README correction bc8e3c3ae37cb5e53fdb298c54c875c43b935af8. Rust and TypeScript each retain their single generated synchronization commit at the listed head.

Old comparison ranges were vpsAdmin 99207a8dcd92f5907c52dbc99af52b30aa7ecac1..6dd2e06b51ee54ee57e9e115e849717a6223094e and React ed4e67a9db36758a7b3549141a0e348a4acf03be..189ce85e5836df5ecc3d098e6202fdbb943fdd96. I inspected current-base final diffs and old/new range differences, not only tip commits.

I independently confirmed vpsAdmin final tree c2e5afcf78e53bffa061dfc899f85066f4711958 equals the quick-tested unconsolidated 4a998340927bf2511475aadd2b7a9f0ea235cfe7 tree. The .a-rebase/consolidation.json file groups match the logical commit ownership. React final tree is b6927891c92a0eb88b2b7d9d5ee011b9a0066e76. Its 14 originally added feature files and accepted final source have unchanged blobs relative to old189; conflict changes are in shared documentation/catalog aggregation, with main additions preserved.

**History conclusion:** no obsolete unmerged design, fixup iteration, transitional protocol or unused compatibility path remains in the current series. The old vpsAdmin corrective/test iterations are folded into their owning final commits; React's accepted layout correction is likewise folded. The Go documentation commit remains independently useful, not a repeated generation update. Existing upstream merged history is not a feature-consolidation target.

**Repeated-stream conclusion:** one generated synchronization stream per SDK and one development SDK-input stream in React; no redundant repeated dependency/input/generated updates remain in the reviewed current ranges. A later published SDK replacement belongs to the same React input stream and must receive the ordinary consolidation/final-head check before merge.

**Migration conclusion: no migrations.** No new migration or schema path exists in any reviewed current feature range. No transitional migration or feature migration version needs merge/release/deployment/external-use preservation. Existing persisted TransactionChain STI history remains a compatibility boundary despite the absence of migrations. Retained old source refs preserve historical verification provenance; no deployed commit is being called literally merged.

## Correctness, architecture and adaptation assessment

The API/storage/PHP runtime remains the previously reviewed implementation. Independent Git-object inspection confirmed old6dd-to-finalf908 equality for api/lib, api/models, api/config, core schema/seeds, API spec helper/support, api/Gemfile, plugins, exporter source/launcher, test_db, root Gemfile and flake.lock. The PHP removal helper/forms/dataset page and both physical-removal scenario files also match old6dd. This substantiates reuse of the earlier source review and accepted narrow closures; it is not an assertion that all package/runtime inputs are equal.

The backend retains administrator authorization, read-only consistent preview, authoritative current associated-row reads under mutation ownership, complete digest comparison before mutation, external-reference/clone/pending/unavailable-state rejection, dependent-branch ordering, source-last deletion and irreversible partial-failure semantics. No new authorization, target-resolution or mutation path was introduced by the refresh.

Current PHP browser adaptation in 7c0b45a uses the owning upstream harness rather than resurrecting real-node browser fixtures:
- tests/playwright/webui/lib/mock/scenarios/storage.cjs projects real captured admin/user metadata, advertises both actions only for admin and supplies a finite typed preview after the earlier authored snapshot creation.
- Preview reads do not enter the storage mutation journal. Final removal has an explicit max:0 route. Browser assertions compare mutation counts, preserve normal PHP sessions/CSRF, require both distinct stages and return via Back without deletion.
- Added language and plan reads have finite declared counts/sequence. The component regression checks typed bodies, admin/role projection, no mutation and exhaustion. Metadata projection fails on absent source actions.
- The mock digest is intentionally an opaque fixture value for a non-submitting browser flow. It does not establish backend canonical digest behavior; real API cases retain that guarantee.
- Screenshot export uses the existing public guest pull boundary. The private rejection receipt remains outside Playwright output; export failure cannot turn into success. Actual new-head execution and original-image inspection are still required.

f908133's CI additions classify the physical scenario as backend and bind its exact source/helper and runtime consumers, including the actual snapshot_removal_manifest.rb and snapshot_removal_order.rb filenames. Private PHP helper changes select the owning mock script; shared storage helper consumers retain physical selection. Existing matching-rule unions/epoch2 semantics are preserved rather than replaced by a broad fallback. The registered physical case continues to own irreversible effects/data preservation; mocked completed responses are not substituted for that guarantee.

React adapters, boundary validation, complete inventory, option/context invalidation, two confirmations, task receipt and uncertainty handling remain unchanged from accepted final source. I inspected relevant upstream shared ConfirmDialog/Modal, uncertainty-panel, auth/BFF and dataset-layout changes: they add compatible presentation/navigation/auth behavior without changing the feature's request/digest/lock contract. The BFF and auth baseline did change, so old end-to-end/package evidence cannot certify the new conjunction. No new BFF endpoint, raw HTTP reconstruction, result page or parallel task framework was introduced by the feature.

## Client/schema conjunction and compatibility

The three SDK defaults/heads are literally unchanged after the owner's authoritative fetch/no-op rebase. Current logs/trees/series and the existing review support reuse of their generated-contract review; another broad generator investigation or SHA-only regeneration is unnecessary.

C-clients.md associates the unchanged declaration/export inputs with finalf908 while retaining the actual original10df8f023 export identity and raw schema SHA256 41a951f1a5509fd9105eb2cf27dbd14f0e0d3b15842615ec66d4774f089ba11c. My object comparison supports that association: no API/plugin/config/fixture/exporter declaration delta was introduced. HaveAPI remains0.32.2. Upstream packaged dependency locks changed, which is a runtime verification matter rather than evidence of a changed exported declaration.

The exact development archive remains SHA256 f19547ab137b37f7ed765763644686616e3c1e2618be100493b1aa2426b83002; C records all1396 regular members byte-equal to unchanged TS source. React manifest/lock/Nix override consistently select that archive. Its unchanged version0.7.0 does not identify it as the published registry0.7.0 bytes. This is acceptable DEVELOPMENT input. A published compatible SDK with both actions remains mandatory before React merge; publication is not currently authorized.

The Go typed preview still omits Custom manifest and raw payload preservation. Its README now explicitly explains why that typed result is insufficient for full inventory review and names the existing low-level suitable-response-type/other-client workaround. No generator expansion is required for the requested PHP/React flow.

Mixed-version/rollback limits remain:
- Upgrade every API process that reads transaction history before enabling use of the new action. Persisted RemoveSnapshots STI rows, including completed tasks, require a compatible class definition/backend on rollback.
- Capability discovery does not prove a uniformly upgraded fleet. Backend support precedes UI exposure.
- Software rollback cannot restore removed snapshots or plan memberships. Unknown/partial/fatal outcomes retain their ordinary reconciliation rules; no automatic destructive retry.
- No new node command/schema/host-format transition is introduced by this feature.

## Evidence reuse and remaining runtime gaps

Owner quick evidence is adequate for entering this final review and was not rerun by me: current vpsAdmin44 API examples,27 PHP tests/226 assertions, selector50/628, qualification32/190/inventory, prepared metadata output and144 Node fixture component tests; normal hooks passed. React current npm ci, unchanged inventory, ci:quick/type/audit gates and114 focused cases passed. Consolidation preserves the tested vpsAdmin tree. Client current quick checks and literal unchanged long-check inputs are recorded in C-clients.md.

**Acceptable reuse:**
- Earlier independent review remains applicable to unchanged feature logic and accepted closures.
- Go/Rust/TS source, generation, archive and package results retain literal same-head/input scope. Existing successful Rust/TS CI remains evidence for those exact heads; Go has no CI workflow.
- Old6dd's successful five physical examples remain valid historical proof of that exact deletion/partial-failure/data-preservation scenario on its recorded runtime, and useful evidence for unchanged orchestration/scenario source. They are not relabeled current-head passes.
- Earlier React screenshots/browser/package results remain evidence of the old189 inputs and unchanged feature behavior within that scope, including the compact totals correction.

**Why broader runtime reuse is limited:** vpsAdmin's37 upstream commits include packaged Ruby dependency changes, node-source packaging/restart/watchdog changes, compressed ZFS-stream defaults/download behavior and test fixture/queue/CI changes. In particular libnodectld/lib/nodectld/zfs_stream.rb now defaults to configured compression; new full/incremental continuation exercises that path. Current real runtime/package/input verification must cover these changed paths when automated acceptance is released. API bytes and flake.lock equality alone do not prove package/daemon/fixture equivalence. React main also changed shared layout/auth/BFF behavior despite unchanged package manifests/lock and dataset adapter basis.

No blind repeat of every old costly suite is required solely because SHAs changed. Use the smallest current-input coverage that resolves changed or uncertain behavior and retain exact graph/config/source/result identity. For current work, the following remain unclaimed:
- New-head packaged PHP whole storage browser script, all four viewport/language variants, original options/review/final screenshots and actual visual inspection.
- New-head frontend/BFF package execution/provenance checks and real PHP/React-to-current-API review-environment interoperability.
- Current public cluster source/input graph, resource admission, boot/readiness, populated real history and human-review URLs/fixture map.
- Required current-head automated integration qualification. Old failed/incomplete browser/CI attempts remain failed/incomplete; neither source review nor a later focused pass explains the historical remote transfer stall.
- A current-input physical continuation/preservation assessment for the changed stream/package/daemon baseline, with the appropriate bounded check when that acceptance is released. The zero-removal human-review preparation does not prove post-purge continuation or replace automated destructive acceptance.

Lead reports current React main/broad CI successes and pending smoke; this review made no fresh CI queries and claims no all-CI-green status.

**Known audit residual:** d-react-rebase-production-audit-20261209.json reports inherited high react-router and moderate react-router-dom findings at unchanged7.18.2; development installation also reports separate dev-dependency findings. The feature adds no dependency delta. Lead explicitly accepts this for isolated DEVELOPMENT review only, without an unproved non-exposure assertion. Keep that boundary and review credentials/data isolated; the receipt is not a production security clearance or justification to expand this feature into an unrelated dependency upgrade.

## Documentation placement and preservation — seven questions

1. **Reachability:** vpsAdmin docs/README.md and storage/README.md still lead to remove-snapshots.md and PHP cleanup guidance. React README/design handbook link requirements, workflows, API/client/package contracts and work log. SDK README/development entry points remain available.
2. **Audience/owner/home:** lasting inventory, storage safety and recovery constraints stay with vpsAdmin docs/storage/remove-snapshots.md. PHP/React explain their own workflow and link the backend contract. CI selection rationale stays in tests/registration/evidence; individual execution remains in session records or React's required dated work log.
3. **Durable reader need:** feature/reference additions answer the supported removal/review/compatibility contract. Upstream docs and main's adjacent requirements are preserved rather than replaced by historical feature prose. Temporary source/check/cluster state remains in session evidence. Selected development SDK provenance is explicitly temporary with a before-merge condition.
4. **Fidelity/evidence:** source defaults, digest/error/receipt shape, complete inventory, stage progression and partial failure statements remain correct. The PHP docs remove the old VPS-backups-link statement to match upstream8df386afd's removal; no supported action is silently promised. Historical results retain original SHAs; current runtime/build/browser/admission status must remain prepared, not passed.
5. **Safety preservation:** no recovery prerequisite, partial-failure warning, old link/anchor or supported upgrade path is lost. I1's completed-history warning survives consolidation. I2's scheduled destination and explicit other-pool continuation survive with original live-data assertions.
6. **Upgrade applicability/retirement:** no migration path is introduced or retired. Active-source boundary, backend-reader ordering, irreversible rollback limit and published-SDK-before-React-merge condition remain explicit. New review-cluster work is an individual development operation, not a supported production upgrade.
7. **Authority/links/language:** the backend remains the single authoritative manifest/storage contract; consumers link to it. EN/CS feature modules are unchanged and aggregators retain new-main translations. Existing prior KB no-impact evidence remains historical; assess new baseline/runtime effects under the current relevance workflow before claiming exact current KB/capture qualification. No KB source/pin/page mutation is part of these reviewed ranges, and no new publication is certified.

**Documentation conclusion:** placement and preservation are acceptable; no new documentation finding. The broad historical packet/A evidence headings are not current-state authority. The frozen assignment, current owner rebase sections and exact committed ranges above govern this review; the assembler should retain historical evidence and distinguish the new final review rather than overwrite it.

## Decision and next boundary

The final affected source/history review has no unresolved new findings and does not block the lead from accepting this milestone and proceeding to authorized development preparation, subject to fresh source/graph/resource admission and ordinary runtime ownership. It does not itself prove a booted/populated environment, automated final acceptance, integration readiness or approval for merge/release/production/lifecycle operations.

Preserve the original review and accepted closures, append/reference this report, and retain every later exact-head/runtime result with its actual inputs. A material source/contract change after these frozen heads needs the applicable affected review; routine receipt formatting does not.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/


# Final affected review — R-mock-cardinality

## Findings

Blocking: none. Important: none. Advisory: none.

The correction is a bounded fixture/read-cardinality change with a relevant exhaustion regression. It does not change product behavior, authorization, a public contract, dependencies or persisted state.

## Reviewer and scope

Reviewer0, retained gpt-6.1-sol / xhigh / read_only; exact live roster entry and thread 01a219ca-c05f-72e0-8a90-f8aea0695f6d verified ready with review purpose. dev-session current matches 2026-11-26-snapshot-removal-plan; both environment markers are absent. No model/effort override, fallback or nested reviewer.

I reread mandatory-change-review SKILL and General/Architecture references in full, checked current repository routes, and reused unchanged workspace/repository procedures and prior four-lane review for unaffected source. General plus Architecture/repetition are sufficient for this low-risk test-only delta. Inspection found no scope contradiction requiring a new Scope or Risk lane pass; the full destructive feature remains governed by the prior high-risk review and its recorded limits.

Reviewed exact vpsAdmin base d0d4d39c0a9e101a65b004521e778ada964ed53f to clean head 688a8055acc62b7a4778d1e25499fcf12925280d, with focused old-head comparison f9081332fe8cdaf52af234faa0276e966beea4af..688a8055acc62b7a4778d1e25499fcf12925280d. Only two test files change, +9/-2. No tests, builds, evals, browser/CI queries, runtime changes, source/index/record writes or lifecycle actions were performed by reviewer.

## Cardinality and regression assessment

The allowed total is derived from the actual PHP journey:
- Three member snapshot-form navigations each call dataset.find (webui/pages/page_backup.php:38-42; the three browser form navigations).
- Each of four EN/CS desktop/mobile variants opens the editor and then renders it again after changing language (tests/playwright/webui/specs/storage-backup-export.spec.cjs:473-497).
- Each administrator editor render reads the dataset once in dataset_edit_form and again in the existing DisableBackups form (webui/forms/dataset.forms.php:275,505-506,531-534).

Thus 3 + 4 × 2 × 2 = 19 legitimate reads. The correction at tests/playwright/webui/lib/mock/scenarios/storage.cjs:145 raises only row102's maximum to19. Every other row remains at the prior16 ceiling. Existing exact path/query matching, finite minima, GET method and eitherHeader's two explicit fixture credentials remain unchanged (:125-128). It does not create a wildcard allowance, change role metadata or relax a mutation route.

The regression at tests/playwright/webui/lib/mock-session.test.cjs:2143-2150 sends three legitimate member and sixteen administrator reads, requires the twentieth read to return599, verifies accepted count19 and compares state before/after. This is a useful test of the actual failed finite boundary, rather than a mirror of the new literal alone: the old16 limit cannot satisfy the represented journey. The existing remainder still checks admin-only capability projection in both languages, rejected member/invalid preview requests, four finite read-only previews, fifth-preview rejection, forbidden final removal and zero destructive mutation count (:2128-2135,2153-2172).

The read-state comparison is appropriately separate from the deliberately authored snapshot creation. No existing browser assertion, screenshot call, locale restoration, stage/digest/default check or zero-mutation guarantee is weakened. There is no need to split this tiny fixed allowance into a new shared abstraction or expand the fixture framework.

## Complete history, migrations and update streams

The complete current series has three logical commits:
1. ddda6e75e94ae702c3da8f2d46458d1ea5877408 — unchanged API and owning safety/recovery documentation.
2. 797361c54dd8a5d91c48409a3c559196544a47f5 — owning PHP feature/test commit, now including this fixture correction and its rationale.
3. 688a8055acc62b7a4778d1e25499fcf12925280d — identical replay of the storage scenario/registration commit.

Read-only range-diff confirms unchanged API, only the stated two-file/rationale amendment in the PHP commit, and equivalent storage replay. The correction is folded into its owning unmerged commit: no obsolete fixup, superseded implementation or transitional compatibility path remains. Existing reviewed base-to-head content is reused for unchanged ranges; this is not tip-only review.

No repeated dependency/input/generated update stream is introduced. React8c3ac81e and the three client heads remain outside this delta and retain their prior accepted review. No migrations: no migration/schema change or new migration provenance obligation is introduced.

The genuine previously applied/published f908 head remains retained under retained/snapshot-removal-applied-f908. The old runtime and immutable outputs must continue to be attributed to f908 and their actual graph. Patch/source equivalence does not make that nonancestor commit literally merged or turn its runtime into an applied688a runtime.

## Documentation placement and preservation

No product-documentation update is useful for a private mock read ceiling: there is no changed supported product question or contract to explain. The short count rationale belongs in the regression comment and owning commit; failed-attempt diagnosis, red/green checks, exact source/runtime identities and execution outcomes belong in existing session evidence.

The prior seven-question documentation conclusion remains valid: README/index reachability and authoritative contract homes are unchanged; no maintained passage or prerequisite is moved; no data-loss/partial-failure/rollback/upgrade restriction is removed or retired; links and EN/CS product prose are unchanged. Existing test guidance is the discovery route for maintainers. Verification records must continue distinguishing prepared/source-tested, executed and applied outcomes. This preserves current feature reference without placing an individual fixture incident in general product documentation.

## Verification limits and decision

Owner reports old16 regression red, corrected affected144 cases and syntax green, ordinary hooks passing and clean source/index. Those are existing owner results reviewed as evidence, not rerun here. The exact two-file diff supports reuse of prior API/PHP product/physical-source review.

CI48281895141/attempt1's39/40 outcome remains incomplete overall: the fourth CS mobile removal variant exceeded the old read ceiling. Its five physical cases passed at f908 on their distinct recorded CI OS/input graph. Neither outcome proves the pending full corrected browser journey or supplies twelve accessible original images. No all-CI-green, screenshot-original, current runtime or integration-readiness claim follows from this correction.

No review finding blocks the lead from accepting this source milestone and releasing the bounded whole webui#storage-backup-export validation plus twelve original EN/CS desktop/mobile options/review/final images, under fresh admission and ordinary ownership. The proposed minimal one-guest2GiB/4CPU run is the faithful next validation; this review does not justify a full40-case rerun before that failing-script validation. Runtime preparation, actual provider metadata/content proof and human-review environment acceptance remain with their assigned owners and existing contracts.

Append/reference this report without overwriting earlier reviews or accepted closures. No merge, SDK release, production or lifecycle authority is supplied. Reviewer package complete; capacity available after delivery, with no next package assumed.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/

# Final affected review — S-snapshot-list

2026-12-09. Reviewer0, retained gpt-6.1-sol/xhigh/read_only, thread 01a219ca-c05f-72e0-8a90-f8aea0695f6d. Bound session/current slug and live same-session review-purpose identity/settings confirmed. Independent direct review; no nested reviewer, source/index/record write, test, build, evaluation, CI/browser query or runtime/lifecycle action. Mandatory-change-review and all four lane references applied; current workspace/repository routes read or unchanged reads reused.

## Findings, severity ordered

Blocking: none.
Important: none.

Advisory S-A1 — qualify the shared guide's acknowledgement-reset statement. In vpsAdmin docs/storage/remove-snapshots.md:32–35, API commit a4328a90587dc8f711f528a691aaf3bfdec49dc9, “Changing the options or returning to the review clears the acknowledgement” generalizes a PHP-specific Back behavior. React src/pages/app/datasets/DatasetSnapshotRemoval.tsx:182 at 43d8bea52b837f0d408a17c040d26614e34b0226 only closes ConfirmDialog on Cancel; its existing acknowledgement remains selected. This overstates the React reset guarantee and conflicts with its WORKFLOWS description of returning to the unchanged list. The smallest correction is the lead's accepted wording, “Changing the options clears the acknowledgement.” Keep PHP's specific Back-reset explanation in docs/webui-backup-cleanup.md. No React behavior change is needed. The lead accepted this Advisory and plans its narrow prose-only closure; the correction is not part of reviewed frozen 1f55fed3.

## Scope and reviewed sources

Compared the original removal request, later branch/tree and double-confirmation requirements, current S user clarification, plan/state milestones and top S design section with the actual diffs. The large complete branch includes the previously reviewed destructive feature and its tests; the S change is a bounded replacement of the public inventory/presentation plus safe local errors and regression coverage. It removes public concepts rather than adding a storage framework, compatibility bridge, deployment mechanism or unrelated feature. Existing long-test/runtime milestones remain attributable to their original inputs. No scope expansion or additional subsystem is justified by this review.

Independently inspected the complete current series, final diff and affected behavior:
- vpsAdmin e2695108ef76208eb40a149d742ef1e07a5840f0..1f55fed3bdb768c563e15abd2564ef94639ef048, clean; tree 556c4e344a24b4d3764e7e2f87f4c837cf2b76af. Three commits: API a4328a90587dc8f711f528a691aaf3bfdec49dc9, PHP 803be1b38990a18555d247efb679709461ebe178, physical scenario 1f55fed3bdb768c563e15abd2564ef94639ef048. Complete diff: 36 files, +3275/-43.
- React ae58f7f3119c3223d1b9eafde3e243071a67a048..43d8bea52b837f0d408a17c040d26614e34b0226, clean; tree 1823843922829fa35df83b3504e054b65b1b1020. Two commits: SDK ae28617dc5e35653b41c1f3ea4da916aced17437 and complete feature 43d8bea52b837f0d408a17c040d26614e34b0226. Complete diff: 36 files, +1463/-27. The S delta from accepted 8c3ac81ef9f4fcbaec9c9dfd3f611d2c0ffb5f09 is 18 files, +385/-457.
- Unchanged clients, clean exact heads confirmed: Go c91d9aeb04c21f6a491f2703f707a661323aec61..bc8e3c3ae37cb5e53fdb298c54c875c43b935af8 (generated commit plus Custom-omission documentation); Rust 1ea32ccac64e35e325ae6bc47af1149ba5d89d17..313ae63950c757ddba7bbdf08773f31f99b00614 (one commit); TS c4e0b85b9f12656500b3acf9b9786cecc3c3c5c1..18d58b97e48a87c7b9248e1efaddbf30dc1a6dbd (one commit). Prior independent client review applies to these literal unchanged inputs.

## General, architecture, scope and risk conclusions

The API actually omits private fields; it does not merely conceal columns in a UI. SnapshotRemovalManifest.export returns the three declared wrapper members and an explicit public allowlist: root_dataset_id/options/datasets/snapshots/counts; dataset id/full_name/plan_count; snapshot id/dataset_id/name/label/created_at; counts datasets/snapshots/plans_to_disable. Inspected current Rack preview JSON contains only those members. Dataset identity is logical, not a physical filesystem path. Snapshot rows come from all validated source/backup occurrences, deduplicated by Snapshot.id and sorted by dataset/id. Equal-name distinct IDs remain separate; empty selected datasets and assignment effects remain visible. Old/closed/non-head backup-only history is not filtered out.

The old complete inventory builder remains protected/internal and participates in the canonical version-2 digest alongside the public projection. The diff preserves its physical inventory body and supporting location/canonicalization logic. Removal's affected operational change is its v2 digest acceptance; preparation/current reads, locks, concerns, validation, dependency order, irreversible chain, source-last deletion and node/provider implementation remain unchanged from the accepted feature. Hidden-only membership/origin/copy/tree/plan changes still alter authority and stale the review under locks before plan edits or queued deletion. Clients submit the unchanged opaque digest and booleans, never chosen IDs or reconstructed authority.

Both actions retain administrator authorization and recursive:false/disable_plans:true defaults. Expected Rejected, ResourceLocked and missing internal RecordNotFound paths now return safe localized messages in these actions; internal reasons remain diagnostics. The inspected actual rejection and stale envelopes contain no raw topology/model details. ResourceLocked remains HTTP423 and missing records HTTP404; the stale machine marker and ordinary empty success/action-state protocol are retained. Unrelated global error behavior is unchanged.

PHP validates exact public shapes, references, ordering/counts and requested root/options before review. Stored v1/unsupported feature state is rejected before GET rendering, Continue or final submission, clearing only this feature's review state. Authentication/preferences remain. The unchecked first acknowledgement, separate final named confirm=1 submission, stage/principal/options/digest binding, scoped one-use CSRF, direct-final refusal and consume-before-call replay protection remain. The single escaped Dataset/Snapshot/Label/Created table covers the complete list; scope summary includes empty datasets. Perex, uncertainty, notification and sanitized return behavior remain conventional.

React narrows Custom at the application boundary with exact fields, supported version/prefix, safe IDs, UTC/null values, references, stable order and complete counts; the unchanged adapter binds root/options to the request. The single TableCard preserves every received logical row and selected empty dataset summary, with React text escaping. Its existing administrator/capability gates, initially unchecked acknowledgement, separate ConfirmDialog, duplicate-submit guard, task tracking, durable uncertainty locks and stale/context/option reset behavior are unchanged. The mutation component, adapter, SDK/pin/lock/archive and provenance blobs are unchanged from 8c. S-A1 concerns shared prose only.

Keeping PHP and TypeScript boundary validation in their respective consumers is appropriate; neither recreates private deletion safety. The provider owns projection/digest/safety and consumers own presentation/strict parsing. Finite browser fixtures retain typed identity/role/body checks, dataset102 maximum19, separate two-root/two-recursive preview budgets and zero permitted final removals. The changed physical scenario assertions check the logical public list while retaining its private storage/data-preservation exercise. No unrelated safety assertion or fixture scope weakening was found. Prior I1/I2/A1 accepted closures remain applicable to unchanged code.

## Complete history, migrations and update streams

The complete vpsAdmin range introduces final v2 behavior directly in the owning API/PHP commits; the physical assertions are folded into the owning scenario commit. Final tree equals retained unconsolidated d4e2ad3692388fa3bcabcc630ab802130e152db7. Comparing retained pre-rebase e1ed983891c273efebcb7e0d31dbcca9a36531fb to final shows only the 17 upstream paths, preserving all 36 feature blobs. Old688a/appliedf908 and original execution evidence remain retained provenance, not obsolete iterations inside this current series.

React likewise contains one unchanged development-SDK commit and one folded final feature commit. No v1 parser, dual-schema shim, obsolete fixup or superseded public iteration remains in either final branch. Commit splits and rationale are coherent: API/contract/safety; PHP/its faithful finite browser consumer; real-storage scenario/selection; separate SDK input and React behavior.

No migrations. Neither feature range adds a database migration, schema change, on-disk format change or transitional migration lineage; the two new default commits introduce none either. Existing transaction-history compatibility remains a software-class requirement, not a migration.

No redundant repeated dependency/generated-input stream remains. The client histories each have one generated update; Go's separate README correction is not a second generator stream. React has one genuine development SDK selection. S introduces no dependency update. Upstream default e269 contains one OS-input refresh plus separate scheduling guidance; it is the selected baseline, not a repeated feature pin. Prior development publication/deployment is preserved as provenance and is not being used to justify redundant commits.

## Compatibility and evidence reuse

The two action descriptions are structural human prose removed by exporter Snapshot::PROSE. Actual routes/methods, scalar/Custom declarations, metadata, booleans/defaults, required digest and described validator/API7/protocol2 remain unchanged; v2 is runtime Custom semantics. Current declaring/export inputs associate unchanged assessed3b source to final1f55. The no-declaration-change STOP decision is sound: no export, regeneration, repack or extra client check was required. Literal old10df/raw schema41a951f1 provenance remains old10df; genuine TS18d58 archive SHA256 f19547ab137b37f7ed765763644686616e3c1e2618be100493b1aa2426b83002 is reused without a new-source export claim. This does not certify global client freshness. Existing Go typed Custom-output omission remains a documented limitation. A compatible published registry SDK is still required before React merge; this review authorizes no release.

The public v1-to-v2 change is intentional and incompatible within this unmerged feature. New clients reject an old API's v1 preview; old React's parser rejects v2, and an already loaded v1 review submitted to the new API is stale before work queues. New PHP rejects retained v1 state before use. No transparent mixed-version operation is promised. A coordinated ordinary development-preview update and user refresh are required; the accepted short interruption/fixed PHP mount constraint is not an atomic or zero-downtime claim.

Retain a compatible TransactionChains::Dataset::RemoveSnapshots definition in every API history reader once any such chain exists, including completed history; completing pending tasks alone cannot permit rollback to a class-lacking backend. Reconcile pending/failed work, preserve the paired recovery inputs and do not rewrite history rows. Software rollback cannot restore removed snapshots or schedules. The S change preserves this prior I1 closure and irreversible/partial-failure recovery contract.

Read owner quick evidence without rerunning it: corrected old-basis risk coverage60/0 plus actual JSON cases; final current-basis parent78699 terminal0 with API10/0 (actual response captures, read-only/RR/current-read/concurrency/v1/safe-error coverage), PHP18/134 including real-client current-fixture parity, selector50/628 and inventory. B's full PHP256/2125 and focused checks retain their actual input association; React ci:quick,126 focused tests, documentation/type/inventory checks cover its committed tree. Zero-example filtering is not counted as a pass. These are owner results plus reviewer source/evidence inspection, not reviewer-executed checks.

The genuine earlier React API capture and later final capture differ in six generated identity/time/digest leaves, preserving schema/types/counts/escaped label; inspected that diff. Current-basis capture is separately retained, not falsely declared byte-equal to earlier fixtures. Actual later live API/UI interoperation remains an execution gate.

Default d0d4..e269 changes OS e9d55 to d1ef52fbace36e9f31b418ed0767f57fed6a5c95 and followed nixpkgs94c321 to3c1b4aef, with meaningful kernel/ZFS/packaging/runner inputs. Source equality cannot relabel old physical/browser/package results onto this graph. The scenario's current-input whole-parent scheduling cost is unknown, so retaining default10 with the recorded uncertainty follows tests/README; old f908's1716s result is distinct-graph evidence. No expensive calibration, invented time gate or resource/assertion change is required.

## Documentation placement and preservation — seven questions

1. Reachability: vpsAdmin docs/README.md and docs/storage/README.md link the backend contract and PHP guide; React's existing design README/index, requirement/workflow/API/action/evidence pages and WORK_LOG entry provide discovery. README roles remain entry points rather than execution journals.
2. Audience/home: public wire/safety/recovery explanations stay with backend storage docs; PHP/React interactions stay with their owners; SDK/publication policy stays in existing client/package guidance. Exact source, command, promotion and rollout receipts stay in session evidence or repository-sanctioned dated work logs.
3. Durability: reusable references describe supported behavior without requiring private session context. Dated logs and retained old records explicitly distinguish superseded public presentation and original runtime/check results; they need not be rewritten into current claims.
4. Fidelity: exact v2 shapes, table/plan/default/error semantics and verification limits match inspected source and supplied evidence, with S-A1 as the one identified exception. Prepared, quick-tested, historically tested and applied states remain distinct; no v2 browser/package/runtime pass is inferred.
5. Preservation: Safety and recovery retains full private topology, unavailable/unsupported boundaries, external dependencies, source-last ordering, shared metadata/group behavior, irreversible/partial/fatal failure, reconciliation, downloads, retained destination behavior and data-loss warnings. Internal branching/transaction/disable-backups explanations and old review/closure records are preserved; the public simplification does not blanket-delete necessary internal documentation.
6. Upgrade/retirement: v1 review disposal, explicit fresh review, API/UI ordering and intentional incompatibility are documented, alongside retained-STI history readers and rollback limits. No migration or old persisted storage path is silently retired; no recovery claim depends merely on a completed rollout.
7. Authority/links/copy: the backend page owns the public contract and private safeguards; consumer pages link that owner and explain local interaction. Existing entry points remain, public EN/CS copy tracks logical snapshots/assignment effects, and unrelated member KB routes/landmarks/gates remain unchanged. The recorded canonical80dcb consumer assessment supports no KB page/pin/publication change for this admin-only delta. No new KB qualification or production-write claim is made.

Placement and preservation are acceptable subject to the narrow Advisory wording correction. Session packet formatting/stale historical headings do not redefine the frozen source tuple or create product deliverables.

## Remaining runtime gates and disposition

No Blocking or Important source finding prevents the lead from reconciling S-A1 and releasing the bounded next verification/update. This is not integration, deployment, production or release acceptance. New-head finite bilingual desktop/mobile browser journey and original-image review, actual frontend/BFF package preparation, ordinary existing-preview update with fixture/credential/live-data preservation, and real v2 API/PHP/React preview-through-final-then-Cancel proof remain unrun here. Current-input storage/CI acceptance remains distinct and must follow actual owner acceptance criteria, not be inferred from prior passes or replaced by human UI review.

Running primaryPHP688a/API f908/React8c and retained guests/fixtures are unchanged by this review. Their old successful browser/physical/UI receipts remain literal old-source/input evidence. Existing inherited React dependency audit findings remain the accepted isolated-development residual, with no production-exposure or release-safety conclusion.

Review complete; original reports and accepted closures must remain intact. Lead owns acceptance, the requested direct narrow documentation closure under skill steps9–10, later execution and append-only report assembly. Reviewer0 remains read-only and available; no next package assumed.

## Owner remediation — S-A1 (2026-12-09)

Lead released the exact documentation-only correction after the final report.
The shared guide now says “Changing the options clears the acknowledgement.”
PHP's specific Back-reset explanation remains in its own guide; neither UI's
behavior changed.

Reviewed e269..1f55 is retained. The clean successor is
`68703b708d3984006b9d6ce128312436549025b7`, tree
`ecedd7414f540f09861edc00c0972f6fcafa689d`, with three logical commits:
API `ba94be5e3dc894baa64ab64b81171d365b6dd9ab`, PHP
`019de8d7e62fcce4d470779b033eccfb2573b4dd`, storage68703. Only
`docs/storage/remove-snapshots.md` differs from reviewed1f55: the exact sentence
correction plus wrapping. All3348 other tree entries/modes/blobs and both
PHP/storage patches are equal. No migration or new update stream; normal API
amend hooks passed, no bypass. Native66346 exited0; rebase/source/index and all
owned handles are settled.

Direct inspection verifies this narrow remediation under mandatory-review
steps9–10; no repeated reviewer turn or unchanged test batch. Current-basis
78699 remains a literal1f55 result, reusable for unchanged executable/check
inputs, not relabeled a68703 run. Ignored `.s-preview-api/s-a1-closure.json`,
`s-a1-doc-only.diff` and `s-a1-range-diff.txt` retain exact proof. All2223 tracked
primary API/PHP files still hash to clean688a; appliedf908/React8c and retained
roots/fixtures are unchanged. No promotion, push, build/update, CI or lifecycle
action occurred. Owner remediation is complete; lead direct acceptance remains
pending. The report above is unchanged and still describes its reviewed freeze.

### Lead acceptance of S-A1 remediation

Lead directly inspected and accepted the exact1f55-to-68703 documentation-only
clause/wrap diff, clean index, complete three logical commits, all3348 unchanged
entries/check inputs and normal hooks. Advisory S-A1 is CLOSED under mandatory-
review steps9–10. Frozen final source remains68703/React43d8; the verbatim report
and initial owner receipt above retain their actual reviewed/recorded states.
Browser/artifact gates precede any later primary-promotion/publication release.

### Accepted browser matcher follow-up and equivalent history freeze

Whole-browser74595 at68703 remains failed/incomplete: three cases passed, then
the fourth's first variant used an input-only matcher on the named submit button.
Lead accepted B's one-line same-selector attribute assertion and pinned3473
boundary proof as direct narrow remediation, preserving reviewed behavior.
A folded accepted a4eecb07 into the owning PHP commit with normal hooks and an
equivalent storage replay. Clean final b0e1be67ae967268152b5a767df6ed7a9b26fae9,
tree46e88b3417581d7040d9e857d98409c97eac35a1, equals a4 exactly. Three streams:
APIba94be5e, PHP7d645c51, storageb0e1. Only the accepted assertion differs from
68703; all product/declaration/lock/config and other test logic are unchanged.
No migrations or obsolete fixup; exact68703/a4 refs retained. Native66988 exited0,
source/index/handles settled; clean freeze returned to B for its authorized
whole-script/original gate after fresh admission. No new reviewer or A test
batch, primary/push/CI/runtime action. Verbatim review remains attributed1f55/43d8;
S-A1 closure and all old failure/check receipts retain their original scope.

# Final affected review — S default433 dependency refresh

2026-12-09. Reviewer0, retained gpt-6.1-sol/xhigh/read_only, thread 01a219ca-c05f-72e0-8a90-f8aea0695f6d; bound session/current slug and live roster/settings verified. General and Risk/compatibility reviewed directly under mandatory-change-review; unchanged applicable procedure reads and prior Architecture/Scope conclusions reused. No subagents, tests/builds/evaluations, CI/browser/runtime/lifecycle actions or source/index/record writes.

Blocking: none. Important: none. Advisory: none newly identified.

Reviewed clean vpsAdmin base433654d5a0bebb0a34fad695307415a54c19828d..headad4cac418db6697fd80d02cbf46359f337545da3, tree23b1445922e9c1ab71d4d881208ba04991d7b1f5. Complete three-commit series: API725b6317e51f58661173981b7f6dc4a8bfe5af97, PHP4826e155cf68988ee1d694ec551ae0c3321ee8c6, storagead4cac418db6697fd80d02cbf46359f337545da3. React remains clean43d8bea52b837f0d408a17c040d26614e34b0226/tree1823843922829fa35df83b3504e054b65b1b1020 on ae58f7f3119c3223d1b9eafde3e243071a67a048; clients unchanged.

Scope/history/equivalence: compared the current user goal and delivery milestones with the actual delta. Independently reconstructed and compared complete feature patches, each owning commit patch and all36 feature blobs against accepted b0e1be67ae967268152b5a767df6ed7a9b26fae9/e2695108ef76208eb40a149d742ef1e07a5840f0: all equal. The entire b0→ad4 patch equals the upstream e269→433 patch exactly. The latter is two commits/16 dependency files/+48-48, with no product, declaration, fixture/helper, workflow or flake-source change. Relative to original reviewed1f55, b0 differs only in the accepted shared-guide clause correction and one-line button matcher. Inspected both narrow diffs. The original four-lane review and accepted closures therefore apply to the unchanged feature, without relabeling their execution evidence or reopening unaffected design.

The actual dependency diff is coherent: Ruby lock/gemset versions and hashes match across their owning components; PHP Composer reference and generated package URL/hash select the same Guzzle revision. API Faraday2.15.1→2.16.0, Puma8.1.4→8.2.0, net-imap0.6.8→0.6.9 and MIME data change; other component locks include REXML3.4.6→3.4.7. Guzzle7.17.4→7.17.5 is the PHP change. No concrete source-level incompatibility was found. These inputs affect packaged behavior and require honest runtime qualification; byte-identical application code alone does not establish it.

Complete-history conclusion: the final branch introduces final v2 behavior directly in three coherent owning commits. No obsolete unmerged iteration, fixup, dual parser or abandoned compatibility path remains. No migrations: no schema/on-disk format or transitional migration lineage changed in the feature or dependency delta. No redundant repeated dependency/generated-artifact stream remains: the new baseline contains one Ruby dependency update and a separate PHP update; the feature adds no second dependency refresh. Old reviewed/applied refs remain provenance, not redundant commits in this current series.

Evidence/reuse: inspected current73653 receipts and actual captured v2 preview/safe rejection. The single114s batch reports API10/0/four Rack captures, PHP27/241 (18 removal plus9 existing callback cases), four-response actual HaveAPI parser parity, selector50/628 and inventory146. These are owner-executed results, not reviewer reruns. Effective-input receipts correctly show the API dev lock4741 unchanged from78699. Faraday2.16.0 has36 required files; this is not network qualification. Puma8.2.0 has zero required features/no listener; net-imap0.6.8 has zero required features and differs from packaged433's0.6.9. These results do not qualify packaged IMAP/MIME/console-router or node behavior. PHP records locked installed Guzzle7.17.5/class load, HaveAPI0.32.0 and PHPUnit13.5.2; it does not claim an OAuth exchange.

Independent consumer inspection supports the selected bounded verification: HaveAPI PHP Client.php:369–426,496–535 builds/sends ordinary actions through Httpful; Authentication/OAuth2.php:39–58,110–114 supplies Guzzle to League's token exchange. The existing callback regression injects provider failures, and saved-JSON parity overrides transport. Rack cases do not start Puma. Thus these checks cannot substitute for fresh normal authorization-code login or real HTTP serving. The focused batch plus the explicitly retained real OAuth/HTTP/UI acceptance is proportional to this actual dependency-only delta; no new HTTP harness, manufactured outage or full browser/storage repetition is justified without a concrete failure.

B68436 at literalb0/e269 remains useful layout/state/cardinality/locale/confirmation evidence because its UI/fixture/configuration feature inputs are equal. Its144 component cases, four finite journeys and12 originals are not a433 packaged-runtime pass. React43d8's unchanged source/fixture-browser/CI evidence and staged fixed3c/OLX frontend+BFF checks retain their original scope. Source inspection confirms the frontend/BFF package expressions do not consume the API revision. E must nevertheless compare BOTH exact derivation paths and output paths with the actual final services graph; an unchanged pair does not make the entire services closure a cache hit. Current API CI and complete selected/applied graph are not inferred green.

Compatibility/recovery remains unchanged: private full-inventory digest/revalidation/locks and irreversible deletion order, administrator boundary/defaults, v2 exact public list, two confirmations, safe expected errors and live-filesystem/unrelated-state preservation retain the original review. V1 previews/digests intentionally fail closed and need fresh review; no transparent mixed-version path is introduced. Every API reader of retained RemoveSnapshots chain history still requires a compatible STI class, including completed history; software rollback cannot restore removed snapshots or schedules. Unchanged client declarations support the existing generation-neutral/STOP disposition and literal TS18d58/archivef195/old10df provenance. Go Custom-output omission and published-compatible-SDK-before-React-merge remain explicit limits.

Documentation placement/preservation: reuse the prior seven-question assessment of discoverability, audience/home, durability, source/evidence fidelity, safety preservation, upgrade/retirement conditions and authoritative explanations. Product documents are byte-unchanged from accepted b0; the shared acknowledgement clause is now correctly narrowed. Backend safety/STI/rollback documentation, PHP-specific Back behavior and React conventions remain preserved. Dependency/execution identities and old/new evidence limits appropriately live in the existing design addendum, packet and owner receipts; no new product document, KB mutation or certification framework is needed. Original17242-byte report and prior57080-byte prefix remain historical records, untouched by this review.

Remaining actual gates: E must verify the complete selected/applied services graph, packaged versions/startup and fixture/credential/live-data preservation, with no non-target OS/node expansion. B must exercise a fresh normal PHP OAuth authorization-code login through updated Guzzle; D must verify real OAuth/BFF. Both actual HTTP UIs must cover root/recursive/keep-plan v2 preview, first acknowledgement, distinct final confirmation then Cancel, with zero removal/disable/fixture/preference writes. Preserve ordinary failed/uncertain-update recovery. Required final-head CI remains separate. These are existing unreached execution gates, not new source findings.

This affected final-head source review is complete with no new findings; no source-review blocker was found to the lead's separately authorized bounded preparation/update. It is not deployment, integration or release acceptance. Primary688a/appliedAPIf908/React8c and retained fixtures remain unchanged by this review. No promotion, publication, SDK release, production or lifecycle authority is implied. Preserve the original report/closures and append this report separately if recorded; lead owns acceptance and later execution.

# Final affected review — S physical-v2 safety oracle

2026-12-10. Reviewer0, retained gpt-6.1-sol/xhigh/read_only, thread01a219ca-c05f-72e0-8a90-f8aea0695f6d. Bound session/current slug and live saved review-purpose identity/settings verified. Mandatory-change-review and all four lanes applied; current repository/testing routes read and unchanged workspace/procedure reads reused. Direct independent review, no subagents, tests/builds/evaluations, CI/browser/runtime/lifecycle actions or source/index/record writes.

## Findings

Blocking: none. Important: none.

Advisory P-A1 — require the root ID's integer type in the new exact public-contract oracle. tests/suite/storage/dataset-snapshot-removal-common.nix:16, owning commitea1cdbf8745c27c2c6f32a81617680b12661f03a, only checks root_dataset_id with eq(dataset_id). Ruby numeric equality accepts7.0==7, so a malformed floating-point root ID passes this assertion despite the public positive-integer contract and the stated exact-type coverage. Dataset/snapshot IDs and counts already have explicit Integer checks. Add the same root Integer assertion before equality; a malformed-root boundary case can demonstrate that narrow correction. The actual API remains byte-unchanged and correctly emits an integer, so this is a small coverage omission, not evidence of unsafe deletion or a current physical failure.

## Attribution and scope

Reviewed clean base433654d5a0bebb0a34fad695307415a54c19828d..headea1cdbf8745c27c2c6f32a81617680b12661f03a, treefe6479636154039f0b48748a1a2612b0573c5424. Complete series: unchanged API725b6317e51f58661173981b7f6dc4a8bfe5af97, unchanged PHP4826e155cf68988ee1d694ec551ae0c3321ee8c6, amended owning storageea1cdbf8745c27c2c6f32a81617680b12661f03a.

Independently compared tree entries with reviewed/published/appliedad4cac418db6697fd80d02cbf46359f337545da3: exactly the two assigned storage test files differ (+128/-43); all3347 other entries, modes and blobs match. The correction stays within the user-authorized destructive feature's verification: adapt the stale v1 test consumer and restore independent physical safety assertions. No product/public API, UI, client, exporter, SDK, dependency, lock, configuration or test-framework change is introduced. Prior full feature and dependency reviews/closures apply to unchanged content; runtime remains literalad4, notea1c.

## Oracle and four-lane conclusions

The public validator now checks v2/prefix and exact wrapper/manifest/dataset/snapshot/count keys, requested options/root, row types, sorted complete dataset identity/name/assignment counts, snapshot references, logical dedup and total effects. It compares logical IDs against all independently queried copy snapshots, rather than filtering the returned list into success. Empty selected datasets remain in the dataset comparison; all backup histories/copies are queried without open/head filtering. P-A1 is the one exact-type exception found.

The private oracle is appropriately owned by this scenario's existing common helper. Its consumer is the sole importing dataset-snapshot-removal parent, already mapped explicitly in CI selection. It uses ordinary read-only fixture model queries, not SnapshotRemovalManifest, production scope validation or the production topological sorter. The public response supplies only the opaque digest/options to the removal call. Private selected dataset scope is explicit, including the recursive root/child IDs.

A fresh topology snapshot is captured before EACH successful removal submission, including partial-failure retry, recursive and retain-plan paths. Capturing before queue avoids loss of fixture rows through confirmations. The query includes every selected copy, SIP, tree, branch and branch membership. Source snapshots are represented separately by SIP identity; they are not collapsed under a nullable membership key. Shared SIP memberships remain separate expected physical branch-snapshot commands. Empty branches/trees have their own expected commands.

Inspected model associations and actual DestroySnapshot/DestroyBranch/DestroyTree parameter definitions. The oracle's pool_fs/dataset_name/tree/branch/snapshot.id identities agree with those command contracts. Expected commands account for one branch-path snapshot destroy per membership, not one fictitious delete per public logical row. The production last-live-membership metadata behavior is unchanged. Set equality plus one-command-per-key rejects omitted/extra/duplicated selected commands; backup membership coverage rejects an unrepresented SIP. fetch lookups reject missing selected branch/tree/snapshot/origin endpoints instead of silently omitting edges. Legitimate null origins are skipped. Supported origins remain within the same copy, consistent with the production rejection boundary.

The relation checks require every source snapshot command after every backup destroy command, and dependent branch teardown before destruction of each referenced origin snapshot. Expected relations come from captured fixture edges, without reproducing the production sorting algorithm or requiring its incidental tie order. The real fixture has distinct pool paths/names; the keys identify its physical commands. This is a bounded scenario oracle, not a generalized storage registry/framework.

Retain-plan adaptation removes the obsolete public plans[].action consumer and instead checks public effect0, unchanged DB plan membership identity and pre/post cached action/job identity. Normal retained job execution and explicit other-pool full/incremental continuation remain. Existing shared/empty/closed history, partial hold/failure/reconciliation/fresh retry, stale/cached jobs, recursion, known live contents/checksums/GUIDs/properties/VPS state and unrelated history/plan assertions remain. Resource declarations, reserves, timeouts and sequential examples are unchanged. No unrelated safety weakening or scope expansion was found.

## History, migrations and documentation

The complete branch still has three coherent logical commits. The new test correction is folded into its owning storage commit; API/PHP commits are literally unchanged. No obsolete unmerged iteration/fixup or abandoned v1 test consumer remains in the reviewed helper/main paths. No migrations: no schema, persisted format or transitional lineage change. No new or redundant repeated dependency/generated-input stream; all such inputs matchad4. Retained exactad4/applied refs and original reviews are provenance, not a reason to keep redundant commits in the current series.

Product documentation is unchanged, so reuse the prior seven-question placement/preservation conclusions: index reachability, owning audiences/homes, durable references, source/evidence fidelity, safety preservation, upgrade/retirement limits and authoritative links remain applicable. Test rationale belongs in the common helper/comment and existing test documentation; this execution's failure/quick-check/CI route belongs in design.md, the packet and owner evidence. No new product guide or KB edit is needed. V1 rejection/fresh review, retained STI history readers, irreversible partial-failure recovery and software-rollback limits are preserved. No historical report/closure should be rewritten.

## Evidence and remaining gate

Inspected the actual edited-helper boundary script/log and generated-query compilation proof. Owner reports10 examples/0failures, covering positive public/shared/empty/two-source/prequeue cases and negative v1/private/duplicate/count/missing-backup/origin/endpoint/shared/empty/source/order cases. The root-float hole is not covered. The first invocation inherited api/.rspec and bootstrapped a disposable DB; the recorded24.02s examples plus13.78s load and preparation are not a physical storage run. The two generated model/transaction programs were compiled, not exercised against a real populated services database. Syntax, Nix parse/format, selector50/628, qualification32/190, inventory146 and normal hook passes are owner evidence, not reviewer reruns.

Failedad4 CI48412662091/attempt1 remains RED:39/40 outcomes, with the physical parent aborting on stale v1 expectations and zero removal calls. Its passing39 outcomes retain their literal scope; none proves the corrected purge/partial-failure/continuation path. Supplied currentad4 PHP/React OAuth/HTTP/final-Cancel and fixture-preservation readiness remains separate product evidence and does not qualify this test correction. No new runtime source update is needed for these two test files.

One ordinary exact-final-head push-triggered auto CI run is the appropriate existing route after lead disposition. Current workflow has no narrow dispatch input; failedad4 cannot be a qualifying baseline, and successful whole-prerequisite reuse is limited to the same run. Old39 plus a standalone corrected5 cannot form a new qualified receipt. New selection is authoritative (40 expected only if the stated e269/run48359708017/epoch2 baseline remains selected). No new CI harness/manual duplicate run/local VM campaign is justified. Preserve the running cluster and normal resources/reserves; the recorded local no-fit does not establish remote admission.20–30minutes estimates the physical parent, not whole CI.

Completion still needs the actual selected run/attempt/head, successful prerequisites, all selected native outcomes including all five physical examples, captured input identities and successful final qualification; independent component workflows retain their own required statuses. Until then, real model-query/transaction-command and storage effects remain unqualified at this correction.

Review complete with one Advisory and no Blocking/Important finding. Lead owns its disposition/narrow closure, publication and later execution acceptance. This report grants no merge, SDK release, production or lifecycle authority. Preserve all prior reports/closures; append this separate report if recorded. Reviewer remains read-only, no next package assumed.

## Owner narrow remediation — P-A1

The lead accepted the physical-v2 report and released its exact type-check
correction. Clean successor 7e069f5bc3e8aaf0d9246e23e814b18e8664d526, tree
ca32ea1b5a0b1bb8eb3a55da858ef78cb4af7913, differs from reviewed ea1c only by
the explicit root_dataset_id Integer assertion before equality (+1/-0).
All3348 other tree entries/modes/blobs are equal. Three logical commits remain:
unchanged API725b6317, PHP4826e155 and amended owning storage7e069; reviewed ea1c
and deployed/publishedad4 refs are retained. No migrations or obsolete fixup.

The actual-helper malformed floating-root case exposes the omission on exact
reviewed ea1c (1example/1expected failure), then all11 corrected boundary cases
pass with --options /dev/null and no API/database bootstrap. Modified Ruby/Nix
syntax/format/whitespace and all normal amend hooks pass. No broad suite or
reviewer rerun. Native54280/30043 exited0, source/index clean, handles settled.
Direct focused inspection under mandatory-review steps9–10 covers this narrow
requested remediation; lead direct closure acceptance remains pending.

Ignored correction/root-type-closure.json, root-type-narrow.diff and root-type
proof/logs retain exact source and red/green scope. The prepared primary
ad4-to-final plan changes only two test files and leaves all3347 other entries
equal toad4; primary/index/runtime are unchanged, with no publication, physical
execution or deployment update. The report above stays attributed to reviewed
ea1c, including its original finding. One later ordinary push/auto qualification
route remains subject to lead release and actual selection.

### Lead direct closure of P-A1 and test-only publication

Lead inspected the exact ea1c-to-7e069 one-line Integer assertion, reviewed-helper
RED1/corrected-helper GREEN11 with --options /dev/null/no DB, syntax/normal hooks
and equality/effects. P-A1 is CLOSED under mandatory-review steps9–10 without a
reviewer rerun. The original10034-byte report and prior owner receipt remain
unchanged and attributed to their actual ea1c state.

Later released test-only primary promotion completed at7e069/treeca32ea1b:
exactly two test files replaced, zero product writes, all3349 working blobs and
target index verified, expected-oldad4 ref CAS. One guarded SSH publication with
exactoldad4 lease succeeded; primary/candidate/tracking/remote equal7e069,
default433 unchanged. Actual deployed API/PHP remains literalad4/React43d8,
all3347 other/product entries equal; no runtime build/update or physical run.
The initial new-head CI/RuboCop run identities were handed to lead for runtime
observation. Source publication does not prove selected native qualification.

# Final affected review — S presentation revision

2026-12-10. Reviewer0, retained gpt-6.1-sol/xhigh/read_only, thread01a219ca-c05f-72e0-8a90-f8aea0695f6d. Bound session/current slug and live saved review-purpose identity/settings verified. Mandatory-change-review and all four lanes applied; applicable workspace/repository routes and unchanged reference reads reused. Direct independent review; no subagents, tests/builds/evaluations, browser/CI/runtime/lifecycle actions or source/index/record writes. Two existing PHP render PNGs were inspected as static artifacts.

## Findings

Blocking: none. Important: none.

Advisory S-P1 — update the shared display instruction for the new presentation. vpsAdmin docs/storage/remove-snapshots.md:27–29 at reviewedfaa7c48947e428fa940be592e05a421bf99aaae7 (owning API725b6317e51f58661173981b7f6dc4a8bfe5af97) still tells clients to display dataset full names/IDs alongside snapshot names/IDs, with creation times. Both revised UIs now correctly use formatted created_at under Snapshot, omit raw names and put IDs in mouseover tooltips. The authoritative maintainer guidance conflicts with the user revision and updated consumer guides, and could reintroduce the rejected presentation. Correct only this display instruction; preserve the complete wire contract, distinct-row/completeness rules and safety/recovery text. Lead accepted S-P1 for an exact paragraph-only owner correction and direct closure under steps9–10. That planned successor is outside the frozen reviewed tuple below; no reviewer rerun is requested.

## Exact scope and history

Reviewed clean vpsAdmin433654d5a0bebb0a34fad695307415a54c19828d..faa7c48947e428fa940be592e05a421bf99aaae7/treeaace54fc05c5cc7f198cd0ddfe7f02804a9896e4, complete three logical commits: unchanged API725b6317e51f58661173981b7f6dc4a8bfe5af97; PHP8e10330bc280a3b6879188b0d39e9cff5996b779; storagefaa7c48947e428fa940be592e05a421bf99aaae7.

Reviewed clean Reactae58f7f3119c3223d1b9eafde3e243071a67a048..41791a51a30f4531e22b1cdfb1b6e05fb8042a54/tree109d53308c1e5659b15cbeb2dbee25a499e30bc3, complete two logical commits: unchanged SDKae28617dc5e35653b41c1f3ea4da916aced17437 and folded feature41791a51a30f4531e22b1cdfb1b6e05fb8042a54.

Compared the latest user screenshot-driven correction, order-safety clarification, top presentation brief and delivered milestones with the actual diffs. The change is bounded presentation/navigation in the existing destructive flow. It does not expand deletion scope, alter the public payload, replace the dependency planner or introduce a new UI framework.

Independently confirmed exactly seven changed backend-repository paths from qualified7e069f5bc3e8aaf0d9246e23e814b18e8664d526, all3342 other entries/modes/blobs equal, and all3349 final entries equal B's checkedad0ff299703c98f08211446a4c3d80ef61719b1f. PHP validation/controller/options/state prefix is byte-equal to7e; storage owning-commit patch is byte-equal. React has the stated12 affected component/test/browser/locale/documentation paths; parser/adapter/SDK/archive/locks/flake/BFF/Nix inputs are unchanged.

Complete-history conclusion: presentation changes are folded into owning PHP/React feature commits; storage replay is equivalent, API commit literal unchanged. No obsolete unmerged iteration/fixup or transitional implementation remains. No migrations: no schema, persisted format or migration lineage changes. No redundant dependency/generated-input update stream; React retains one genuine development SDK stream, with no new pin/regeneration/repack. Retained old reviewed/qualified/applied refs and reports remain literal provenance.

## Four-lane conclusions

PHP now renders exactly Dataset / Snapshot / Label. Snapshot uses tolocaltz(created_at, 'Y-m-d H:i'), matching the existing dataset_snapshot_list and backup-page convention. React reuses its ordinary DatasetSnapshotsPage formatDateTime helper. Null creation times use the existing unavailable marker. Raw names and duplicate Created columns are omitted; equal-date rows remain separate, keyed by stable snapshot ID, with complete server ordering. Full dataset names, including numeric names and descendants, remain visible. Empty selected datasets remain named in scope even when no snapshot row exists.

Dataset/snapshot IDs are retained in native title attributes on corresponding table/scope/final-root text rather than visible suffixes. PHP escapes names, labels and title attributes; React uses escaped text nodes. The complete unchanged v2 payload still validates internally, including counts.datasets; deletion summaries now show snapshots to remove and accurate plan-assignment effects, with no dataset-deletion total. Static PHP EN review/CS narrow final artifacts corroborate the timestamp columns, numeric dataset names, scope, snapshot count and grouped controls. Existing1150px PHP minimum-width behavior remains; no responsive redesign is claimed.

PHP review has two ordinary styled submit controls in one existing table cell/row; final has three. The normal .button convention, form_out_raw and existing table mechanism are used without shared CSS/template changes. Submit names/values, hidden phase/options/digest, nonce and scoped one-use CSRF remain correct; only Change options/Back use formnovalidate. The unchanged controller rejects direct final/replay/principal/options/digest drift and consumes state before the one mutation. Back returns to an unchecked acknowledgement; Change options clears both stages/list while preserving chosen options. Perex, uncertainty, notification and sanitized return behavior remain unchanged.

React groups Change options with Continue, and Change options/Back/removal in the existing ConfirmDialog footer. Back, Escape and backdrop preserve the reviewed preview/options/digest and clear acknowledgement; Change options invalidates the preview/both stages while retaining options. Synchronous pending.current guards protect the navigation callbacks and final submit, alongside the existing mutation pending/duplicate guards, durable locks and uncertainty handling. Navigation does not submit or refresh authority automatically. Administrator/capability gates, recursive:false/disable_plans:true, strictv2/v1 rejection, stale/context invalidation and action-state tracking remain intact.

The shared ConfirmDialog extension adds one optional secondary action, used only by this removal feature. It reuses existing cancelBlocked/pending protection, normal Button and Modal footer, with medium width only for the three-action form and ordinary wrapping. No copied modal/overlay mechanism is introduced. Inspected representative unchanged consumers DatasetPlansPage and DatasetSnapshotConfirmDialog: neither supplies the option, so their two-button footer, small size, callbacks and pending behavior remain unchanged. Existing Escape protection for stacked pending overlays is untouched; focused tests preserve it and cover the optional action's pending/cancel-disabled guard. The extension is proportional to the requested existing-flow controls.

Warnings retain explicit dataset/live-file preservation, irreversible snapshot deletion, possible partial removal, retained-plan recreation/longer next backup, queued-versus-completed distinction and uncertain-outcome/no-replay handling in both languages. Removing the dataset count does not remove scope information or internal validation. No new authority, storage-order or cross-project compatibility defect was found. The explicit dependency planner and destroy primitives are byte-unchanged; accepted physical-order evidence remains tied to its exact qualified inputs.

## Documentation placement and preservation

The PHP feature guide and React REQ048/WORKFLOWS/ACTION_CONTRACTS/existing work log correctly describe timestamp identity, tooltip IDs, snapshot-only deletion totals and grouped navigation. S-P1 is the one stale shared-reference instruction.

The prior seven-question assessment otherwise remains applicable: explanations remain reachable from existing indices; lasting behavior belongs with backend/consumer owners; dated execution belongs in work logs/session evidence; changed prose matches source except S-P1; no prerequisite, irreversible/partial-failure warning, compatibility ordering or recovery limit was removed; v1 disposal/fresh review and retained-STI-history reader/rollback requirements remain explicit; authoritative links and old entry points remain available. No general manual, competing contract or historical-record rewrite is needed.

Canonical KB873758f relevance evidence supports no KB change: the administrator removal flow is outside current member captures, with no shared PHP style/route change and no default ConfirmDialog-consumer behavior change. No contracts/pin/production mutation or new KB qualification is claimed. Lead's EN/CS prose pass and lockeda65 terminology association are retained.

## Verification reuse and remaining limits

Owner evidence: B's final focused PHP18 tests/171 assertions, syntax/catalog/formatter passes and byte-equal checked tree apply to reviewedfaa7. Its12 distinct no-server render cases comprise five passing cases before an incorrect Czech None expectation, then seven remaining passes after a client-only correction; failure is retained, no first-five repeat or product workaround. They use actual PHP rendering/current CSS/shared helpers and establish rendering/navigation-boundary behavior, not real HTTP or PHP session authority. Eight originals were owner-inspected; reviewer sampled two existing files. D's88982 quick evidence reports58 focused feature/shared-dialog tests plus types, locales, scoped lint/format, overlay and documentation checks. Initial four stale assertions were corrected to preserve per-row tooltip cardinality,125 rows and last-row identity. These are owner results, not reviewer executions.

Qualified CI48430582329/attempt1 at7e retains40/40 selected outcomes,22 parents and all five physical examples with input binding. It supports the unchanged backend/storage guarantees; it is not currentfaa7 UI/runtime or exact-final-head CI proof. Priorad4/43d8 runtime/OAuth/fixtures remain their original evidence. Current React finite12-case/16-original browser run, new package realization and final actual UI readiness are intentionally unrun. No new standalone physical campaign is warranted for this presentation-only delta.

After lead disposition, the retained execution gates are the finite React browser evidence, controlled PHP mount promotion/normal feature publication, E's actual selected/applied graph/root/admission/public-services refresh and B/D fresh zero-removal live flows. Preserve options/digest/state safety, fixtures/credentials/history and coherent recovery inputs. Source approval does not establish those runtime gates. The compatible published SDK-before-React-merge condition and development-only inherited audit residual remain unchanged.

Review complete with one Advisory and no Blocking/Important finding. Preserve original reports/closures and frozenfaa7/41791 attribution; lead owns the planned narrow S-P1 closure and execution acceptance. No default integration, SDK release, production or lifecycle authority is implied. Reviewer remains read-only, no next package assumed.

## Lead closure — S-P1 (2026-12-10)

Lead directly inspected exact-remediation.diff, closure.json and its reported
SHA256 `522db5a2e3debd56b1ce0d6288b5f872e26441c9db98399328532f37bb584482`.
S-P1 is CLOSED under mandatory-change-review steps9–10, without a reviewer rerun.
Final source `71f82858a7b34453ddb84231230069f356518b51`, tree
`37b824df2130f289411aa8724a0c274a6978fffa`, on base
`433654d5a0bebb0a34fad695307415a54c19828d` retains three logical streams:
API725b6317, owning PHPd6918f714 and equivalent storage71f82858.
Only the requested display paragraph and wrapping differ from reviewedfaa7;
all3348 other entries/modes/blobs and all wire, validation, warnings, safety and
recovery text are unchanged. Normal hooks, final diff check and native effects
are settled. The original11292-byte report remains verbatim atfaa7/41791 with
its original pending finding; this separate lead disposition records closure.

This accepts the source successor. Primary7e069 and live API/PHPad4/React43d8,
roots and recovery data remain unchanged. Promotion, publication and E
preparation remain held pending the correctly source-bound D finite browser gate.
