# C refresh: React/BFF source and review handoff

Owner implementer2. Source refresh, quick checks and SSH publication are complete.
Architect0 and lead accepted the current C contract and inherited limitation.
Independent final review at c978 completed without Blocking/Important findings;
lead directly accepted its exact documentation-link remediation. Final published
source is `3796b207d9276fd035f5c0c3b6edb37f36cd751e`. Actual native development contents/source attribution are accepted; the combined
PHP/API browser preview remains pending. Host-only React driver preparation is
linked in [C browser preparation](C-browser-preparation.md); its final common
current-runtime/status binding is frozen, and no browser or credential action ran.
No merge, production deployment, release, cluster action or new local server was run.

## Final review Advisory correction (accepted and published)

Lead supplied final reviewer0 report at c97822ae: no Blocking or Important,
sole Advisory C-refresh-doc-1. The released exact three-link fix is consolidated
into final published `3796b207d9276fd035f5c0c3b6edb37f36cd751e`, tree
`f04b90b8f0ff4071f7a7fec97da3532185ef1f17`, same ecc8a589 base and one feature
commit. Old review head remains at retained/oauth-theme-c978-review-20261211.
Exact delta is only CONFIGURATION/WORKFLOWS/work-log URLs: master→published439beea8.
Byte comparison proves no prose/runtime/test/dependency change; all other paths
identical. Focused doc audit, required identity/hook checks and staged/final
whitespace passed. Receipts: c-refresh-link-correction.json,
c-refresh-link-delta.diff, c-refresh-link-docs.log, c-refresh-link-commit.log.
No runtime check repeated or old CI observed/cancelled. Lead direct step9 accepted
the correction; exact SSHlease c978→379 passed, fresh SSH/local/PR335head equal,
main unchangedecc8/targetmain/OPEN. PRbody reconciled. Publication receipt:
c-refresh-final-publication.json. Earlier packet/CI receipts below retain their
reviewed c978 input. Current complete range/diff/files are
c-refresh-final-range-diff.txt, c-refresh-final-base-to-head.diff and
c-refresh-final-file-inventory.txt; old raw range/diff files remain preserved.

## Exact source and history

- Repository: `git@github.com:vpsfreecz/vpsadmin-webui.git`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-oauth-dark-theme/vpsadmin-webui`.
- Branch: `dev/oauth-theme-20261126`; [PR335](https://github.com/vpsfreecz/vpsadmin-webui/pull/335), OPEN, target main.
- Old reviewed base `e311b1c0af0f50fa4c6f6ce83c514c1a866eb042`, old head `d5aea5ffe1c6171ff4f4e887531d3bcd99538444`.
- Old source retained at `refs/heads/retained/oauth-theme-20261126-d5-refresh-20261211`. It was independently reviewed and consumed by the earlier configuration/package/native fixtures; it is retained for that provenance, without claiming it was integrated.
- Fresh SSH default/base `ecc8a589fe18f5e47de3aa99ecd04ed5ccf9a059`.
- Reviewed refresh head `c97822aeb3aefe89caecba7aeabacb9221b7395b`, tree `f45388c88c59292f38c0724813c7eb0a5880b4b1`. Final accepted/published head `3796b207d9276fd035f5c0c3b6edb37f36cd751e`, tree `f04b90b8f0ff4071f7a7fec97da3532185ef1f17`.
- Fresh SSH main/feature equality and PR head/target equality confirmed after exact lease-protected d5→current publication.
- Complete series is ONE logical commit: `3796b207d9276fd035f5c0c3b6edb37f36cd751e` — auth: preserve appearance through OAuth login.
- Final diff: 39 files changed, 1156 insertions(+), 155 deletions(-). Full files: `c-refresh-file-inventory.txt`; complete diff `c-refresh-base-to-head.diff`; old/new comparison `c-refresh-range-diff.txt`; structured identity `c-refresh-source.json`.
- No migrations at any feature iteration; none merged, released, deployed or externally consumed. No SDK generation, dependency/flake/lock update or repeated input-update stream in the final series.
- Follow-up assertions and refreshed docs are consolidated into the original owning feature commit. The helper/runtime manifest/bootstrap CSP changes stay together because they package this same login mechanism. No obsolete transitional implementation is added to the refreshed history.
- Git author/committer: Jakub Skokan <jakub.skokan@havefun.cz>. No declared hook framework, core.hooksPath or active standard hooks. No hook bypass; configured identity and staged/final whitespace checked.

## Rebase intersections and scope

Five content conflicts: WORK_LOG.md, bff/server.js, bff/server.test.js,
docs/design/REQUIREMENTS.md and src/components/layout/PublicLayout.tsx.

Keep all upstream work-log entries/requirements, app layout/control changes and
published snapshot-removal SDK0.8.0. Preserve main's async BFF healthy-session
reuse/refresh/explicit reauthentication and the auth.loginUrl/standalone sign-in
fallback; apply the existing theme URL helper at that current boundary. Keep both
independent BFF test groups. Existing reauthentication regressions now also assert
light/dark/auto and the independent response opt-in. No new theme framework,
endpoint, account field, authentication authority or mutation permission.

The range comparison is not declared mechanically patch-identical: its changed
contexts include real upstream session and UI behavior. Independent review must
assess the merged interactions. Earlier expensive results remain attributed to
their tested SHA/inputs, without claiming current-head CI or artifact success.

The stable wire remains light|dark|auto plus independent theme_return=1; React
system maps to auto. Success-only selected.initiating handoff follows callback
validation/state consumption/code exchange; strict session JSON and legacy
sessionStorage fail-closed behavior remain. Optional localStorage display and
memory fallback never grants a durable mutation lock. Missing-record settings
semantics and unrelated preferences remain intact.

B owns PHP first-visit/API/return behavior and confirmed no wire deviation.
A reports actual released HaveAPI0.32.2 lacks the response hook, so a compatible
release remains a production prerequisite; do not invent a version, release or
change production dependency consumption to feature source. C retains ordinary
registry haveapi-client0.32.0 and published vpsadmin-typescript-client0.8.0 without
an override or feature dependency change.

A+D owner's final supplied receipt confirms SSH-published remote equality at
`5cd30855d61bd534f73d346072b2516080e95ee7` on default
`b7be2b728b8c357fffd6ba612c3ae5c29b1b55d0`. Both commits remain patch-equivalent
to original439beea8 with no hook-signature change. New-lock focused checks passed
129examples/0failures plus doc/i18n/lint/JS checks; all three locks remain unchanged.
This is companion-source development context, not a released provider or C
dependency change: actual released0.32.2 still lacks the hook/docs round trip.
The prepared C link Advisory uses the lead-selected retained published439beea8
contract revision; reviewed C source remains frozen until final report release.

Architect0 compared exact current main error-page/server source and lead accepted
preserving this inherited limitation: the existing error retry URL does not carry
reauth1, while main reuses a healthy OAuth session. An explicit reauthentication
failure with an old still-valid credential may therefore retry through that
shortcut. This package does not add auth-error metadata or alter that upstream
behavior. Normal fresh retry, healthy-session reuse and explicit reauth entry
regressions remain covered; failed-forced-reauth retry correctness is not claimed.

## Quick checks and exact receipts

Pinned Nix shell Node24.21.0/npm11.19.0. Both npm ci installations passed; root
uses current registry SDK0.8.0. All executed test/quality commands are terminal.

| Check | Result | Log under this session |
| --- | --- | --- |
| Root and BFF locked npm ci | PASS; root14s, BFF1s | c-refresh-npm-root.log, c-refresh-npm-bff.log |
| Focused OAuth/settings/public/layout/mutation-lock tests,13 existing homes |131/131 PASS,15.03s | c-refresh-focused.log |
| Existing complete BFF tests |67/67 PASS,4.619s | c-refresh-bff.log |
| env:locked; root/tooling/E2E-core/BFF-core types |PASS; E2E291 checked/86 deferred;6 BFF compile fixtures | c-refresh-quality.log |
| CSP/structural/design docs |PASS; no new exceptions; existing bootstrap hash preserved | c-refresh-quality.log |
| Scoped lint and reviewed format |PASS,49/86 files | c-refresh-quality.log |
| Existing package-source/content/CSP checker fixtures |17/17 PASS | c-refresh-quality.log |
| Design-doc audit after lead writing |PASS | c-refresh-final-docs.log |
| Git staged/final whitespace/identity |PASS | source JSON / committed tree |

No blanket full unit/script/build/E2E suite or Nix package/VM/cluster/browser run
was performed for this refresh before final review. Hosted workflows were triggered
by authorized feature publication; their first bounded source snapshot is
attempt1/in-progress at exact current head: CI48777877908, PR smoke48777877916,
PR broad48777877994, push broad48777869083. Parent owns observation, selection and
any later failure disposition; no owner observer/polling loop.

Parent's supplied bounded receipt at exactc978/attempt1 subsequently establishes
mainCI48777877908 SUCCESS, PRbroad48777877994 SUCCESS and pushbroad48777869083
SUCCESS. PRsmoke48777877916 remains in progress under registered runtime-ci
observer54998456b9534df1af81925dcd76f87c/workflow369520616. C performed no duplicate
observation or retest. Retained reviewer0 completed final review without Blocking/Important; lead accepted
the sole three-link remediation directly. C remains available for actual failures
and later authorized artifact/native preparation.

Current final379 publication triggered attempt1 CI48780183138/workflow369520612,
PRbroad48780183156/workflow369520614, PRsmoke48780183130/workflow369520616 and
pushbroad48780175114/workflow369520614. The first bounded snapshot reported
main/broad runs in progress and smoke pending; c-refresh-final-ci-inventory.json.
No current-head result is claimed, no owner observation/retest/cancellation.
Parent owns current and superseded observer disposition. Owner3 received exact
final379 published source for the selected preview graph.

Parent's supplied runtime receipt now establishes ALL FOUR final379/attempt1
workflows terminal SUCCESS: mainCI48780183138, PRbroad48780183156,
pushbroad48780175114 and smoke48780183130. No C observation or rerun.
E's three required changed-module builds are active under lead utility8dcd;
owner3's terminal receipts may supply an actual site C tuple first. C content
checking waits for lead release, and actual native consumption identity determines
reuse. Old artifact results are not promoted to this tuple by source equality.
C retains capacity; no new run is released by this status receipt.

## Documentation routing and review needs

| Topic and reader | Home/class | Fidelity/placement |
| --- | --- | --- |
| Theme/settings acceptance, product developers | REQ005 in docs/design/REQUIREMENTS.md | Existing acceptance extended; all other current requirements retained |
| Login/error/persistence behavior, product developers | docs/design/WORKFLOWS.md, CONFIGURATION.md / reference | Stable supported contract remains with its owning component; no new preview topology copied in |
| Feature development history and refreshed scope, maintainers | docs/work-log/2026-11-26-oauth-theme.md / dated implementation record | Stale pending statements scoped to actual historical d5 receipts; current preview/review pending |
| Discoverability | WORK_LOG.md / index | Old and2026-12-11 links; all concurrent main entries preserved |
| Exact source, conflicts, receipts, publication, remaining preview | This record / individual session evidence | Current branch/operation details stay out of general product reference |
| Provider wire extension | HaveAPI doc/en/oauth-theme.md | One authority; C references original exact439beea8 contract while refreshed A source/release is pending |

Lead directly applied required English writing to the two refreshed docs after
facts settled; no new UI labels/localization keys. Final doc audit/whitespace pass.
Original terminology revision a65a4dfeb92a59df4a80a737a20bcbf8558793ff remains
unchanged by this refresh.

Risk remains high because this branch touches OAuth, persisted preferences and
cross-project compatibility. Suggested applicable lanes: general, architecture,
scope and risk. Lead owns invocation using the retained independent reviewer0
Sol/xhigh, including complete-series/no-migrations/no-repeated-streams conclusion.
Prior independent reports remain in C-evidence.md and existing review receipts;
this packet does not substitute a rebase-equivalence certificate for review.

## Settled consumed-artifact check plan

Architect's accepted design.md “Current check-plan delta” at line197 confirms
one normal native graph producing/consuming final379 frontend/BFF. C checks the
actual outputs with existing check-package-contents.mjs under selected Node;
record clean build-info, drv/output/source/npm locks, wrapper Node and roots.
Owner3 binds those same outputs to actual nginx/BFF paths, served hashes and
health/config/session behavior. Then one bounded trusted-TLS theme/account/
storage/prepaint/explicit-reauth entry and healthy-reuse batch with meaningful
desktop/narrow captures. Reuse accepted c978 quick/379 docs-only equivalence.
No duplicate standalone C/site build or extra VM when the same checked outputs
are consumed. Source/Vite-only proof retains the immutable-artifact gap. Oldd5
and inherited failed-reauth error retry limits remain unchanged. Artifact paths
are coordinated directly with owner3 when available; no new run is released by
this planning receipt and parent CI observation stays untouched.

Owner3 acknowledged final C379 selection through normal confctl at local E478afbd3
from904b, with only three C lock fields changed and follows preserved; B pin is
pending. Exact artifact tuple follows final review/native production, with no
new build/check requested by this coordination receipt.

## Storage and next boundary

The rooted development shell is gcroots/c-refresh-devshell →
/nix/store/jl055g5kc4gl7bb2nlq03adby47vn8ka-nix-shell-env, with registered generation
root verified by nix-store. Current root/BFF node_modules remain needed for review
and focused fixes; no old retained auth fixture/service/session/root was cleaned.
The duplicate BFF setup profile links were removed after all its commands ended
and registered main-shell protection of the same output was reverified; exact
paths/reason/release conditions are in c-refresh-storage.json. Compact raw receipts
remain for review; no sizeable new browser/VM/image data was generated.

Next: await bounded lead release of actual final-preview tuple, then verify the
consumed artifacts and combined development-cluster flow. Prefer the actual same
preview frontend/BFF outputs over duplicate standalone builds; bind source/drv/
output/Node/npm inputs and actual nginx/BFF paths/served bytes. Existing package
checker fixtures are distinct from checking these actual outputs. The accepted brief is
design.md section Current resumption: PHP continuity and development preview,
2026-12-11. No further C source edit is planned absent a concrete finding.
No integration/deployment permission is inferred.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-oauth-dark-theme/)

## Actual site producer tuple supplied, checker not run

Owner3 reports requiredsitebuild8dcd terminal0 produced final379/dirtyfalse frontend
`/nix/store/fvhv126mlpd8f06a9c9rwa7qp4xca0vm-vpsadmin-webui-frontend-1.0.0` and BFF
`/nix/store/ymw7hknzq9nimbxs3cp114dfyf5ysklx-vpsadmin-webui-bff-0.1.0` under actual
Node24.22.3/2b13. Exact supplied system/output/derivation hashes are recorded in
c-refresh-site-artifact-supplied.json. This is the site-host producer, not native
cluster activation. Owner3 is binding roots/closures/nginx. C has not probed or
checked outputs and awaits lead release for the existing checker; no standalone
build. Later native consumption must establish same actual derivations/inputs
or name the changed-input gap before reuse.

## Actual site C package criterion accepted

Lead accepted the existing checker PASS:394 public assets, matching final379 clean
build-info, selected Node24.22.3, source/drv/output/root/closure identity, both npm
locks/manifests and all eight installed BFF runtime files matching frozen C.
`c-refresh-site-package-provenance.json` and `c-refresh-site-package-check.log`
bind the single checker execution to E522's normal registered generation. Saved
FE/BFF derivation JSON supplies the actual Nixv4 source paths; its metadata-only
reader was corrected without rerunning the successful checker. No build, extra
VM, CI read, production probe, startup, browser or source change occurred.

All four final379 CI workflows are successful. This accepted site-artifact result
does not establish nativecluster startup, nginx/BFF consumed paths, served bytes
or real OAuth behavior. Retain the normal generation root for that consumer;
compare the actual native source/derivations/outputs/toolchain when available
before reuse. Different native inputs require explicit assessment, not promotion
of this site result. C379 remains frozen with post-terminal read-only capacity;
no checker repeat, new build or broader campaign is planned.

## Actual native C artifact package: awaiting complete consumer receipt

Capacity confirmed after accepted site package; lead released a host-read-only
existing-checker run once protection and owner3's actual native tuple/consumption
receipt are complete. Supplied native frontendbg77/BFFz1wf are DIFFERENT outputs
and derivations from sitefvhv/ymw; Node2b13 is the same. No site394asset result or
source label is promoted. Initial host registered roots/services closure and
corrected four-guest system/root/closure receipts are present under
e-refresh-20261211/native-receipt/{initial-consumer-identities,guest-system-proofs-corrected}.json.
Owner3's actual live container-unit/served-root binding remains pending. C has
not run the native checker, guestSSH, build, VM, service, browser or OAuth action.
Frozen source379 remains clean. Exact full paths and roots are in the owning
consumer receipts; the checker will run once on the final tuple after that
precondition, with final native-specific provenance and input-difference scope.

## Actual native producer provenance gap before checker launch

Released host protection/tuple preparation passed, but actual nativeFEbg77 and
BFFz1wf build-info are BOTH commitunknown/dirtytrue/sourceunavailable. The initial
reported379/clean label is contradicted by actual immutable files. Existingchecker
executions remain ZERO and no checkerlog exists. This is not a failed contents
check or a sitepass promotion. Exact evidence c-refresh-native-provenance-gap.json
and saved native derivation JSON; C source379 stays clean/frozen.

Actual filtered source path is the same w65... source as accepted site; four npm
manifests/locks and all eight installed BFF runtime files byte-match frozen379.
FE site/native derivation differences are VITE_BUILD_SHA/VITE_BUILD_DIRTY/out; BFF
metadata installPhase/out and its metadata derivation differ. Full actual input
differences/hashes are in the gap receipt. Owner3 is reconciling native provenance
inputs; lead was promptly informed. No rebuild/sourcechange or guest/server/
browser/OAuth/CI action by C, no checker retry or speculative packaging fix.
Owner3 liveunit/configured-root proof arrived independently and remains distinct
from missing cleanbuildinfo and unrun TLS/realOAuth acceptance.

Owner3 confirmed the native provenance cause and corrected the earlier misleading
379/clean package claim: launcher labels were conflated with actual package
metadata. The native launcher selects C through path:WORKTREE without self.rev/
dirtyRev; exported revisions label the test, while unoverridden C packages
correctly emit unknown/dirty. Matching pair metadata is allowed by the module,
but does not satisfy the requested clean379 artifact criterion. Raw actual
metadata and all prior source/lock/root/livecontainer proofs remain preserved.
Owner3's bounded source-backed explanation is in
e-refresh-20261211/native-receipt/c-native-provenance-gap.json. C stops at the
lead/architect source-selection/provenance disposition: no checker launch,
speculative product or metadata/env patch, eval/build/guest action, or sitepass
promotion. All C read-only commands are terminal.

## Static checker contract inquiry (no execution or acceptance)

The unchanged checker legitimately accepts paired honest unknown/dirty metadata
under its normal CLI. There is NO development/allow/skip flag: only
`node scripts/check-package-contents.mjs --frontend PATH --bff PATH`. Maintained
test58–62 explicitly accepts revisionless dirty pairs as non-release; test99–109
rejects mismatched pairs and cleanunknown. PACKAGING106–114 retains the separate
known-clean release criterion. All schema/pair/public and BFF inventory/regular
file/localrequire/proddependency/executablewrapper assertions remain enforced.
The checker does not run startup/health/config/TLS/source-attribution checks.

It reads output frontend build-info.json and BFF share/build-info.json, not
compiled frontend __WEBUI_BUILD_INFO__. The build plugin statically feeds the
same resolved value to Vite define and emitted JSON, but this checker cannot
prove actual embedded or served metadata. Current sourcew65/fourmanifestlocks/
runtime8 byte proof is not full React/build-source attribution; complete separate
Git379 attribution needs filtered retained path/content/mode/noextra proof and
actual derivation/source/inputgraph/locks/toolchain/recipe/output/root bindings.
Live configured units/servedbytes/runtimevalues and OAuth remain separate.
Lead/architect decide the bounded development preview contract; no acceptance,
metadata relabeling, checker run, option addition, or provider/source/guest change
is authorized by this static finding. Exact findings sent directly to architect0
and lead; existingchecker executions remain zero.

## Actual native C DEVELOPMENT package completed

Lead/architect recorded and accepted the bounded development contract in design.md
at230. Complete filtered source attribution to frozen379 passed: owning unchanged
filter byte-identical in Git/worktree/actualw65,3365retainedentries (3152files and
213directories),23executable files,6filteredentries, zeroextra/missing/type/content/
executable differences. Every retained content was compared by read-only Git
hash-object --no-filters --stdin-paths to the frozen Git blob, without evaluation
or source generation. Exact attribution and full manifests are in
c-refresh-native-source-attribution.json and c-refresh-native-source-manifest.json.

The ordinary unchanged checker then executed ONCE on protected nativeFEbg77/BFFz1
under actualNode2b13/24.22.3: exit0,0.157s; entire boundedpackage2.862s. It reports
394publicassets, matchingunknownprovenance. Bothactualmetadata files remain
unknown/dirtytrue/sourceunavailable. No clean379 embedding or release qualification
is claimed. All ordinary schema/pair/inventory/regularfile/assetsourcemap/local
require/proddependency/executablewrapper assertions remain enforced. No flags,
skips, assertions, source, metadata or provider edits. Final receipts:
c-refresh-native-package-provenance.json and c-refresh-native-package-check.log.

Exact native drvs/source/input/locks/runtime8/Node/normalregisteredroot proofs are
reused within their scope, distinct from earlier site artifacts. Owner3 supplied
live configured unit/entry/root proofs remain separate. This does not read
compiledJS metadata or establish service startup/health/config/TLS/OAuth/served
response acceptance; later browser/consumer checks own them. All C command effects
are terminal; no guest/probe/npm/CI/build/eval/service/browser action, no retry
or next campaign. FrozenC379 unchanged. The clean release criterion remains unmet
and genuine revision-aware provider input remains an unimplemented follow-up.

## Next actual-cluster browser preparation: bounded seam gap

Prior native source/content criterion accepted, capacity confirmed for HOST-ONLY
React/browser preparation. Static installedprovider/unit/CA/route discovery and
direct owner0/3 clarification found no established supported hostbrowserroute,
browserCAtrust or browseraccount-filetransport receipt. Known origins/bridge/CA
and missingfields are in c-refresh-native-browser-preparation.json; current
browser record summarizes the exact boundary. OAuthclient credentialbundle is
not an accountfile. No private runtimecredentialvaluesread, URLs/config/cert
mutation command, HTTP/TLS/DNS/browser/guest/OAuth probe or newmechanism created.
Lead/architect were promptly informed; preparation stopped at first boundedgap.
No concreteargv/hash is fabricated before the supportedseam is settled. API
activation/review and parentexecution remain held. SourceC379 unchanged.
