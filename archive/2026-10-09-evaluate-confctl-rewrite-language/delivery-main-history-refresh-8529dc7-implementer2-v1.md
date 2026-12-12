# Additive MAIN history inventory through 8529dc7

Read-only preparation for architect/lead consolidation; no reconstruction,
source selection, independent acceptance or readiness decision.
Message ID: imp2-main-history-refresh-188fadf9-7f41-4caa-91ec-9ba3ad86cd93.

## Boundary and preserved original

Exact range: `cc40679d267165aecfa569128438bb55fe910268` through
`8529dc7bd047a7e47463863a61228a902022bf66`, tree
`dcf3eb9d62c784249df836900004f976fb6d00cf`.

The original [49-commit report](delivery-main-history-inventory-implementer2-v1.md)
and [complete data](delivery-main-history-inventory-implementer2-v1.json) remain
byte-for-byte unchanged. Their SHA256 values remain respectively
`f1040645b14538177049949da9f40ad40dc96fc925afa6036208ae31d1afa997` and
`8232b2ae91cb881c0cc143a1361e99c726df0ba8294824bf66a1f078990aee97`.

This sidecar adds **8 commits / 201 path events**, yielding **57 linear
single-parent commits / 1089 path events**. The complete base-to-final delta is
744 paths:729 added,15 modified,132475 insertions/456 deletions. The extension
since9a5bb49 is201 distinct paths:152 added,28 modified,21 deleted.
[Additive machine-readable data](delivery-main-history-refresh-8529dc7-implementer2-v1.json)
contains all eight full raw headers/messages, old/new modes/blob IDs/numstats,
the complete744-path net delta and chronological path/event map for all57
commits. Each event maps to its architect-proposed checkpoint or explicit cleanup
fold. Original49 raw headers/messages remain authoritative in their linked file.

Immutable canonical Git objects were exported to an owned /tmp regular-file
snapshot for rg inspection. No MAIN or other-owner WIP was studied as final;
no worktree/index/ref operation, fetch, tests/builds, commits or publication.
Raw commands/streams/statuses are under
`/tmp/2026-10-09-confctl-main-history-refresh-implementer2-v1/commands/`.

## Added chronological series and actual path owners

| # | Exact immutable commit | Actual change / path boundary | Fold/dependency nomination |
| --- | --- | --- | --- |
|50|`c300dc23b25de03172a3d320d2be4a5dcc6c3bcb`|22paths: new core deploy adapter/tests and internal/deploy four-file sequencer; public registry/dispatch, deploy.prepare action, integer logging; docs/deployment.md and current command prose.|J, imp2 component/imp3 shared integration. Needs G health, H build/Writer/process env and F checked logging. No duplicate HTTP/health/process owner.|
|51|`639a3dd0b6b8d3aec18cf08e4eb182c4028d6a3b`|Exactly six new files: nix/docgen.nix, nix/kexec-netboot-man.nix, kexec .8.md, tests/docgen/{check.nix,check.py,fixture.md}.|Manual backend, imp5. Keep separate; test actually renders the helper manual.|
|52|`d1ebf3ea0a80a0bf8543aa043040fbd0cec6ef67`|70paths: four cmd helpers/tests, internal/netboot and internal/kexecnetboot/fixtures, helper package definitions, machine module bindings and helper docs.|H1–H4 imp4; imports #51 manual. Retain current helper executable/data/profile boundaries; no general docs or hooks implementation dependency.|
|53|`5d7812839f68de59021ec8fccfa7aa0336824eac`|Three new installed fixtures: tests/delivery/{installed_driver.rb,packages.nix}, tests/suite/delivery_installed.nix.|Imp0 fixture coverage associated with helper unit, dependent on #52 helpers/#51 manual/existing compatibility tools. Source fixture is not an executed VM result.|
|54|`dfdf75ab36bbdcc08bf92986b4f2e570ad93b447`|23paths: cmd/confctl-docs, internal/docgen/tests/goldens, nix/{docgen-tool,docs}.nix, template/docgen/. Includes two corrected availability tests.|General docs producer, imp5. Requires final registry/shared formatter and #51 backend; no helper executable or hooks requirement. Supersedes design's historical f49454b endpoint.|
|55|`ef88c486bde65f634c775f2ab6662ffa7fa45186`|26paths:21 generic UI deletions, three log-test adaptations, obsolete prototype terminal-notice install removal, surviving pager_source.NOTICE attribution addition.|Remove abandoned #27–#30 group throughout new lineage; fold test decoupling into F, surviving pager attribution into D and omit obsolete install references. No production log/process API rewrite.|
|56|`7c67d980cd136b9b397ef4a13e8cff7996ae54aa`|37 new paths: cmd/confctl-hooks, internal/hookcheck, lower checker/proxy/tools/policy Nix and tests/hooks (including nested fixture manifests). R1 correction included.|Normal hook unit, imp5. Lower checker -> proxy/tool identities + policy -> upper dev-tools bundle. Guide lives in #57 but belongs with hook capability.|
|57|`8529dc7bd047a7e47463863a61228a902022bf66`|14paths: stable cmd/confctl, normal package/shell/flake, hook guide/README, go.yml and legacy workflow policy, explicit Ruby package/shell.|Final composition, imp5 (imp0 acceptance later). Depends on final CLI, manuals/docs, hooks and selected helpers. Preserve experimental/Ruby routes rather than recopy implementations.|

All exact changed-path lists and event metadata are in the JSON. No post9a
commit changes a file twice in this extension:201 events/201 distinct paths.
The compatibility/docs/registry files still repeat their original49 streams.
Do not equate the absence of a fixup subject with absence of obsolete staging.

## Architect chronological checkpoint map

Read [delivery-reset-design.md:1262+](delivery-reset-design.md#proposed-final-commit-partitions-and-fold-owners)
in full, including retention/recovery conditions. Its proposal remains conditional
on later lead reconstruction authorization; this sidecar implements no history
operation. A captured line-numbered excerpt and design SHA are in the raw root.

| Checkpoint | Old ordinal source endpoints / owner | Content ordering constraint |
| --- | --- | --- |
|Contracts/fixtures|#1/#2; imp0|Standalone contracts/characterization first.|
|A|#3–#9 ->4cc0d9592; imp3|Root module/external site directly; #4 fixture only after package dependency. Keep later error/formatter APIs out.|
|B|#10–#14 ->e544c3dfe; imp3|Input readers/update/ordered setter with that endpoint's CLI/log interfaces.|
|C|#15–#19 ->707c56352; imp3/imp1|Capture/SSH plus generation readers/listing; shared dependencies present together.|
|D|#20–#26 plus#31 ->1d0458dfd; imp3|Comparison, pager, metadata/ordered decode and input readiness. Exclude all#27–#30 generic UI. Add surviving tty-screen pager attribution from#55.|
|E|#32–#39 ->28d7f05ce; imp2, imp3 formatter|G1/provider/prompt/shared scalar corrections together.|
|F|#40–#43 ->5e3b34ab2; imp3/imp1/imp2|Complete warning/log/process error interface transition after its consumers exist. Apply only#55's three targeted log-test decouplings at these versions.|
|G|#44–#47 ->cf4e054b6; imp3/imp1/imp2/imp0|Public comparison, health, gen-data and dependent delivery tests.|
|H|#48 ->5bf31e938; imp1|Build/Writer/login/status plus processWithStreamsEnv/checked stream callers together.|
|I|#49 ->9a5bb490f; imp4|Retention/GC uses H writer/stream owner.|
|J|#50 ->c300dc23; imp2/imp3|Public deploy after G/H. Accepted D-A-F1/F2 are in the imported owning source; no parallel old adapter replay.|
|After J|#51 manual; #54 docgen; #52+#53 helpers/fixtures; #56 hooks; #57 composition|Preserve these distinct reviewable units. Dependency order can differ from old chronology; #51 must precede docgen/helpers. Docs/hooks are not one implementation.|

`all_path_chronology_and_proposed_fold_map` in the sidecar is the requested
old-path/event-to-checkpoint map, not fabricated new commit SHAs. Shared files
cli/registry/extension/engine/log/process/hook-driver and tests must advance at
these preserved endpoints. Copying final versions into A/B would import future
symbols and bypass the chronological interfaces. Missing dependencies are resolved
by moving complete units/folding adjacent groups, not temporary stubs.

## Corrections and abandoned churn to fold out

- **Docgen test correction:** historical `f49454b12a52cd8d03966ee1f13f9851c7262861`
  and current#54 share parent#53. Exact source delta is only
  internal/docgen/{markdown,pandoc}_test.go: current29 available leaves and
  explicit synthetic conditional/unavailable fixture coverage replace stale
  production-availability assertions. Generator production bodies unchanged in
  that comparison. Record historical failed checks honestly; use corrected#54
  source, not both revisions in a final stream.
- **UI deletion and UI-F1 notice:**#55 removes exactly the21 named files. Tests
  in live_log_test.go/log_process_error{,_linux}_test.go use retained direct
  subscriber checks; checked logger/capture/stream/pager/prompt/SSH/input owners
  survive. pager_source.NOTICE gains tty-screen0.8.2 source identities and complete
  MIT text. Final normal package installs that pager notice at nix/package.nix37;
  prototype installs it at experiments/confctl-go/package.nix27–28. Neither path
  references deleted generic-UI notices. Do not introduce/delete the abandoned
  group in reconstructed commits just to preserve old reviewed staging. Keep
  notice transfer, not deletion of surviving attribution.
- **Hooks R1:** current#56 is byte-equal for all owning hook paths to accepted
  `518c3844aa7a31ab26479966b2ccd601545086c5` (empty scoped Git diff). The final
  tests/hooks/installed_test.go103–116 asserts absent trust receipt, wrappers and
  install record, while preserving prepared candidate bytes/mode and Git config.
  The old assertion that the candidate's parent must be absent is not present.
  [Lead disposition](delivery-review-status.md#runner-r1-final-direct-remediation)
  closes R1; it is a test correction, not a changed trust/receipt schema. Fold all
  T3/T3a/telemetry/runner/R1 fixes into the hook owner, retain actual failed
  receipts as evidence, do not replay obsolete runner variants or fixup commits.
- **Package/UI/docs staging:** no repeated final code copies are needed for
  prototype-to-root relocation, bundled-site extraction, private/public command
  availability, later log error APIs, or normal-package adoption. Use the original
  report's owner mapping plus checkpoint F for warning/process follow-ups.
  Preserve the exact consumed SDK object even when a new lineage collapses its
  old staging. Historical original Expected/goldens/captures are not cleanup.
- Current package/API consumers remain real: stable cmd/confctl and prototype
  share core.Main; flake still exposes confctl-go-prototype and fixture package
  imports its package.nix. Normal confctl now uses nix/package.nix with docs;
  confctl-ruby/legacy shell/workflows preserve explicit Ruby consumers. Do not
  broad-delete experiments/, lib/ or old helper code from naming alone.
- Final docgen intro source still includes the historical sentence about
  unavailable experimental commands (internal/docgen/command-intro.md13), while
  the corrected test asserts29 available builtins. This is a factual current
  wording reconciliation candidate for the docs owner; no source edit or
  independent finding is made here. Synthetic unavailable tests remain valid.

## Concrete dependency graph evidence

Raw rg source receipts preserve normalized file:line matches in the JSON.
These are source dependencies, not newly executed checks:

| Consumer | Provider that must precede it |
| --- | --- |
|J deploy|core/deploy.go uses buildSelected; deploy_process.go38 uses checked processStreams,34 quiet processWithStreamsEnv; reached health uses existing runHealth. G/H/F must exist.|
|M6 check and helper manual|tests/docgen/check.nix3/13 imports renderer/manual; nix/kexec-netboot-man.nix3 imports docgen.nix. Keep all six#51 paths together.|
|H4/module|nix/modules/confctl/kexec-netboot/default.nix13/15 imports manual/helper; helpers/kexec-netboot.nix43 installs supplied manPage. Manual backend required, general docs executable not required.|
|Other helpers|carrier/base.nix13 imports carrier/package.nix; netboot/nixos.nix71 imports helper builder; mk-confctl-outputs.nix418/481 uses directly executable autoRollback output. Existing stored generations retain their own helper paths.|
|General docs|cmd/confctl-docs reuses BuiltinRegistry/core.DocumentationNixLiteral; nix/docs.nix9/10 composes backend/tool and48 the shared kexec manual. No duplicate serializer or helper executable.|
|Hook bundle|nix/hook-checker.nix filters checker-only sources; nix/dev-tools.nix7–10 imports module tools and policy using the lower checker program; flake.nix169/175 supplies lower checker to upper bundle. No checker -> upper-bundle identity cycle.|
|Normal package|flake.nix148–151 supplies final docs to nix/package.nix; its subPackages are stable CLI/hook-driver and it keeps declared shell/relay/runtime inputs and surviving notices. Shells consume the upper tools bundle without implicit trust/install.|

## Refs, dependency streams and migrations

SDK `719363dbce6d360db0eccbab6a694e026015d0c4` still exists and is contained by
**51 local refs**, versus50 at the old inventory observation. No local ref points
exactly at it. Exact names/tips are in the sidecar; they were only read. Current
configuration consumption and pseudo-version
`v1.0.1-0.20261010191747-719363dbce6d` remain the lead-supplied retention contract.
No fresh remote fetch/public reachability test was selected; local origin/master
still reports cc40679. Before reconstruction the lead owns the dedicated retained
SDK ref/public reachability and final assembly/recovery refs; no ref is created,
changed or deleted by this inventory. Same-file cherry-pick is not that identity.

No root flake.lock/Gemfile.lock/go.sum update exists base-to-final; root go.mod
remains the same introduced `go 1.23` file. Five new manifests under
`tests/hooks/testdata` are synthetic offline/replacement fixtures, not an upstream
production pin/update stream. The tooling workflow introduces explicit action
refs, but this range contains no repeated updates to that new workflow. Repeated
package/shell/docs/availability changes are composition streams to consolidate,
not evidence for retaining multiple dependency versions. Later real configuration
SDK/input/vendor/proxy adoption is outside confctl and needs its own final update.

No database/versioned migration/seed/SQL change is introduced. Helpers and
Writer/retention/deploy consume existing generation/profile/current/checkfile/
SDK formats; source messages explicitly retain old stored-helper paths. This
refresh performs no state migration or migration rewrite and does not certify
mixed-version/rollback behavior. Lead still selects final source and independent
history/migration review; earlier unit review and absence of migrations do not
establish installed readiness.

## Pending changes beyond this exact head

- Prompt/signal cancellation is a new architect design investigation in lead
  assignment187: inherited synchronous confirmation/retry reads versus existing
  inputWait, borrowed descriptors, no parallel reader/stdin closure. No source
  implementation or verification is included at8529. Do not backdate any later
  fix into this inventory; assign its complete consumers to an appropriate
  checkpoint only once its final design/source is accepted.
- Native ARM CI is preparation-only in assignment185 and design1021–1102.
  The8529 go.yml still has one ubuntu-latest job and hard-coded x86_64-linux
  check attributes; no ARM matrix is present. Proposed native amd64/arm64,
  positive build capacity and explicit cgo checks remain later changes. No CI
  run/dispatch or imported-action-version check was executed by this refresh.
- Latest recorded assignment189 puts ARM preparation behind current719 installed
  hook diagnosis: dev-tools/hook-nix/pinned-runner passed in the lead's selected
  batch, current719 failed19.4324s at first commit with blank child output. That
  is attributed coordination status, not a result rerun or accepted by this
  inventory. Any diagnostic/source correction still needs an additive final
  inventory refresh. Failed historical receipts remain failed.
- Final source selection, retained refs and isolated reconstruction authorization
  are all lead-owned and not selected here. Refresh the final tree/path map after
  pending prompt/CI/tooling changes, then independent whole-branch/history review
  must assess the actual reconstructed series. No source or public readiness.

Only this new report/JSON and owned /tmp receipts were authored. Original
inventory/evidence and all application/worktree/index/ref state remain unchanged.
Session open.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
