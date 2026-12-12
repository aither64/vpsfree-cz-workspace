# Configuration test pin for qualified runtime/cache/TUI provider

Session2026-10-17-confctl-rust-rewrite-plan; plan/state/design adjacent.
Outcome: refresh existing user-test branch onto current default, preserve the
supported old pair, select the reviewed/qualified final provider. No system build,
deployment, shell entry, cache workflow in configuration, or default integration.

Repository `vpsfreecz/vpsfree-cz-configuration`, worktree
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-confctl-rust-rewrite-plan/vpsfree-cz-configuration`,
branch `2026-10-17-confctl-rust-rewrite-plan`.
Complete current merge-base-to-head range:
`0140d8777c3ac9fdf8419ff47e5efdb4fbefa9ed..f8284c0f0f1940e387ee251b009ceaf037554d4f`.
Head tree `1e28e40c7432520f3f77d588d721e3655255abcb`,
lock blob `ff6ded5694614c6eb92f4b3eea0dff8366b882a6`. Clean root readback.

Exactly TWO owned commits:

1. `1c456078e2fa044995f02711880c86db099700ea`, tree
   `b1f9075532c779a3e6ad3084c8806972453d0a5b`, parent exact0140d877:
   unchanged source migration replay from6eeb2195672c49c4279ea5601c8497c4354ad705.
   Range-diff '=', same patch/message/author/date, normal hooks0.
2. `f8284c0f0f1940e387ee251b009ceaf037554d4f`, parent exact1c456078:
   single generated `inputs: set confctl to affcbf3e` pin, unedited generated
   changelog/message, ordinary confctl input command and normal hooks0.

Full final diff6paths,+164/-215: README.md, configs/confctl.nix,
docs/operations/confctl-site-migration.md, flake.lock and two removed legacy Ruby
scripts. Source migration is unchanged; current upstream updates retained.
Root input confctl has no channel owner. Only its dependency subgraph changes;
unrelated root inputs/current devWorkspace are preserved. Nix node renumbering
must be assessed semantically, including provider's independent stable input.

History/provenance: prior published/user-consumed site402772/provider097 pair
and source6eeb preserved before rewrite (exact refs in completed source receipt).
Prior76f/provider09e and earlier recovery refs retained. Genuine creation
a4847bd6bbf2a62c107cff30b47452a60548a33e remains ancestor (root checked).
All inherited current-default commits remain; two owned units only, ONE generated
confctl update stream. Superseded402 pin drops from active owned history; exact
supported pair remains recoverable. No new DB/schema/persisted-state/helper
protocol migration. Existing operator/settings/script migration, one writer,
Git-flake source-inclusion and paired old tool/settings/scripts/producer/backend
rollback contracts remain in the unchanged owning guide.

Reuse unchanged-source final paired review in review-site-final097.md at its
actual270d..402772 identity, independently assess the complete current two-commit
range/current default preservation/new input graph. Do not relabel old review.
Explicit whole-history/update-stream/migration conclusions required.

Provider affcbf3ef576c79573ddf21f53a4844c21765039/tree95ae28c46c8f17ea1f42bc9069ce0f409118ccfc:
full67 inventory and review in review-stable-cache-tui.md and
branch-history-final63-addendum.md. Independent review at96ea, ONE Important R1
resolved by root directstep9/private actual reboot admission plus focused checks;
two YAML checkout fixes directly inspected/validated/folded. No review replay.
Both native x86/ARM package qualification and ordinary Rust CI at exactaffc PASS
run40350285366; all runtime/smoke/shell/manual/closure gates passed. Actual bounded
target helper build/help ataffc PASS, doCheckfalse/no testphase/kernelcompile.
Public x86 source `/nix/store/iy5s72s932b8crndwl6jbsgckf5c2zpx-source`, drv
`/nix/store/wbqlaira0s981ri4kan4g5aa84fsjydd-confctl-rust-3.0.0.drv`, out
`/nix/store/a9k5f8bs3ig0ms3rqsjqhnwrk39njkvk-confctl-rust-3.0.0`.
Public stable nixpkgs1f607aa79b6356ed45d3cd3c8079c196e79efa2c; target helpers
retain actual target pkgs and cache hits are opportunistic.

Updater: existing local Cargo binary, direct help0, SHA256
0371610d3fcf5ff965f1de5f59c09da6e79a45a079b25161e896e6958de0464c.
Default654 and R1 checks compiled its Rust/Cargo source; final60e→affc delta only
two YAML checkout edits. Used only as session updater, never claimed as installed
public package. Previously built helper runtime was no longer present after an
unrooted build; no silent old-source substitution or redundant rebuild.

Completed source/pin hooks and quick source checks at session
`.cache/site-affc-pin-1`: bundle/nixfmt/diff/deleted-writer checks0,
source.sh/source.log, pin.stdout/pin.stderr, generated-message/history receipts.
Guarded settings/shell metadata owner0 native11249 TERMINAL0, all stderr empty;
immutable head/tree/lock and clean pre/post0. NoIFD/no flake-config acceptance,
no lock writes, max-jobs0/buildersnone, no realization/shell entry. Expected
selected identity iy5s/wbql/a9k, public alias and Rust PATH/MANPATH/site tools.
Actual selected identities matched exactly; Rust/PATH/MANPATH true, independent
Ruby3.4 tools, shell nixpkgsda6dc0e7 unchanged/provider1f607aa. Typed runtimeKernels/
netbootInventory settings and impureEval true. Current upstream devWorkspace
120c7b9c preserved. Old402/source6eeb preserved at
`preserve/2026-10-17-confctl-rust-rewrite-plan-402772-before-stable-cache-pin` and
`preserve/2026-10-17-confctl-rust-rewrite-plan-6eeb-before-stable-cache-pin`.

HIGH risk, all four lanes; retained reviewer0 saved Sol/xhigh/read_only,
roster40 verified, no overrides/fallback/nested agents. Read mandatory review
skill/all four references and applicable workspace/site instructions. Review
committed source/history/complete evidence directly; no test/eval/build/network/
Git mutation or active handle polling. Source/prose unchanged apart from pin.

External cache prerequisite remains runner host trust: secret/group allocation
passed; cache job40350285297/121668212241 failed strict SSH missing approved
ED25519 key on gh-runner2. User/admin setup requested with pre-existing trusted
key. No upload/substitution claim and no source change to weaken host checks.
Cache automation lives entirely in confctl, never this configuration repository.

## Result

Independent paired review COMPLETE: NONE (no Blocking/Important/Advisory),
reviewer0 savedSol/xhigh/read_only, roster40/thread01a14bb2-fba8-7a02-877a-0f6be1ba69b2,
all four lanes; no overrides/fallback/nested agents. Current binding verified,
read-only committed Git/source/history/JSON/completed receipts only.

Reviewed exact0140..f828/tree1e28e40c/lockff6ded56, actual two-parent sequence,
clean and6paths/+164/-215. Source patch/author/date/message byte-identical6eeb;
two replaced Ruby writers absent, owning83-line guide linked from README. Normal
hook warnings retained, not bypassed. Pin is the ordinary generated lock-only
commit. Completed metadata/status/prepost readbacks independently agree.

Architecture: provider owns typed writers/settings, site consumers and shell/
target helper injection agree. PWD/manual kernel override and ordered netboot
consumers retained; site Ruby3.4 tools independent, no duplicate legacy writer.
Scope: unchanged migration plus one pin, no incidental default/cache/deployment
framework. Risk: existing JSON/full-name/order/refresh/effect-retention contracts,
Git staging/rediscover/one-writer and paired rollback remain coherent; tool rollback
does not undo effects or require a coordinated fleet change.

History: complete two-owned-commit range/final diff accepted, inherited default
history/content retained; ONE final pin, no superseded402/097 update or obsolete
transition. Old402/source6eeb preservation refs and creationa484 ancestor verified.
Canonical graph comparison found all unrelated root subtrees unchanged, including
devWorkspace120c7b9c4a55c63d168b0859099a6829505bbcdf. Confctl subtree equals
exactaffc provider graph including stable1f607; renumbering consistent. NO DATABASE
MIGRATIONS or transitional schema; intentional operator/helper adoption provenance
and rollback sound. Prior402/provider097 development use preserved; unreported
production use remains UNKNOWN.

Qualification limits: metadata proves selection iy5s/wbql/a9k/Rust PATH/MANPATH/
Ruby3.4/sitepkgsda6, not shell entry, live inventory/refresh, machine build/deploy
or mixed-host behavior. Exact-affc provider native/default/helper evidence reused
at actual identities without a ceremonial provider review. Cache remains blocked
by runner host trust; no upload/substitution or integration approval inferred.

Root accepts the review and releases only exact-lease feature publication with
freshdefault0140/remote402/localclean guards; no source change, default merge,
deployment, shell entry or lifecycle action.

Publication completed: native71873 terminal0, explicit lease remote402→f828,
fresh full before/after map226 entries. Authoritative featuref828/default0140
and all225 other entries unchanged. Local head/tree/lock/clean and old402/source6eeb
preservation refs exact. Evidence `.cache/site-affc-publication-1`.
Single exact-head CI query returned[]/0 (schedule/dispatch-only); no dispatch,
site system build, shell entry, deployment or lifecycle action. Cache trust
remains the external blocker; this publication adds no cache-success claim.
