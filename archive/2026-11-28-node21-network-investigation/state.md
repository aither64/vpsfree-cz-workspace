---
lifecycle: archived
---

# node21 RabbitMQ recovery implementation

## Current status

**2026-12-14 · Both changes merged. All five vpsAdmin master workflows passed.**

At 15:07 UTC a fresh fetch confirmed that both remote master branches and
the retained feature refs still pointed to the exact commits below. Both
feature worktrees were clean. No check, claim or cleanup remains open.

At 14:26 UTC the user replied “yes, merge” to the lead's question “Should
I merge both repositories into their respective `master` branches?” This
explicitly approves `vpsfreecz/vpsadmin` into `master` and
`vpsfreecz/vpsfree-cz-configuration` into `master`. The lead integrated
vpsAdmin first, then the configuration pin, and kept both dated branches.

Configuration master now pins both Services and Staging to the reviewed
vpsAdmin revision. The Production pin is unchanged. The user owns the
deployment. No host build or activation was performed. Deploy the wrapper
and daemon together and keep them paired on rollback.

| Repository | Verified remote master and feature head at merge | Previous master |
| --- | --- | --- |
| [vpsadmin](https://github.com/vpsfreecz/vpsadmin/commit/a2c7a56fdefe35cee716f757d49258659380b62d) | `a2c7a56fdefe35cee716f757d49258659380b62d` | `4e5027d1a` |
| [vpsfree-cz-configuration](https://github.com/vpsfreecz/vpsfree-cz-configuration/commit/5241d35281dabe0314a8dd66c43a4d23f85e3094) | `5241d35281dabe0314a8dd66c43a4d23f85e3094` | `efd4ba370` |

The [rerun](https://github.com/vpsfreecz/vpsadmin/actions/runs/49280578925/attempts/2)
passed at 13:26 UTC. The lead checked both remote feature refs and their
master branches again at 13:33 UTC. No configuration workflow runs on push.
See the [review](final-review-unified-watchdog.md), [native evidence](unified-tests-evidence.md),
[configuration](#final-configuration-change) and
[operating guide](https://github.com/vpsfreecz/vpsadmin/blob/a2c7a56fdefe35cee716f757d49258659380b62d/docs/operations/nodectld.md).
Both clean heads and remote bases matched the approved series at 14:27 UTC.

### Integration records

The lead made both fast-forwards with `git merge --ff-only` in the
temporary detached worktrees below `worktrees/2026-11-28-node21-network-investigation/`.
Under each separate claim the lead fetched both branches, checked the
clean target, feature and reviewed patch, verified the post-merge hook
exit and final tree, pushed over SSH without force, then read both refs
from GitHub before releasing the claim. Both dated branches were kept.

| Target checkout | Remote verification UTC | Released UTC | Claim |
| --- | --- | --- | --- |
| `.ff-vpsadmin-4e5027d1` | 14:35:09 | 14:35:10 | `c7fe4df6-e4b9-4808-abf6-d261a6d66145` |
| `.ff-vpsfree-cz-configuration-efd4ba37` | 14:35:43 | 14:35:46 | `28a22c0d-ae07-45af-bc05-87953deb58b0` |

All five push workflows on vpsAdmin master at `a2c7a56fd` passed on
their first attempt. The runtime observed
[RuboCop](https://github.com/vpsfreecz/vpsadmin/actions/runs/49310664416),
[i18n health](https://github.com/vpsfreecz/vpsadmin/actions/runs/49310664846),
[libnodectld](https://github.com/vpsfreecz/vpsadmin/actions/runs/49310664313),
[API](https://github.com/vpsfreecz/vpsadmin/actions/runs/49310664876) and
[CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/49310664370).
There was no configuration push run. GitHub printed a repository-wide
notice of two high-severity Dependabot alerts during the vpsAdmin push.
The notice does not establish a link to this change.

### Final series check

The lead compared the complete history, trees and patches with the final
review and the configuration rebase evidence. On `4e5027d1a`, vpsAdmin
has the single Bunny dependency update in `9806221d1` and the unified
watchdog, tests and guide in `a2c7a56fd`. The 32-path patch matches the
reviewed correction. On `efd4ba370`, configuration has just the generated
two-channel update `5241d3528`. The complete patch with full blob IDs has
SHA256 `bc21fcdf2f30f3911a0b3f67b5bf1822109bc8402d2bbecc2689326e3dfe0644`.
Neither series has migrations, superseded updates or an intermediate release
boundary. Both match their reviewed scope.

### Restart reconciliation

The 13:08 UTC checkpoint matched the 13:15 UTC checks. Both feature worktrees
were clean at their recorded heads. Both remote master branches still matched
the reviewed bases. The vpsAdmin feature was published. Configuration was
local only, with the verified shell root intact. No claims, queued operations,
merge checkouts or local verification processes needed recovery. The existing
runtime observer still owned attempt 2. No check was restarted.

### Verification and integration scope

Both repositories use branch `2026-11-28-node21-network-investigation`.
The corrected head is `a2c7a56fdefe35cee716f757d49258659380b62d` on
`4e5027d1a0b7606bfa1e1e943f0e310d60fa3dd2`. The user will deploy.
The user wrote “okay. when your changes are verified, you can merge it.”
in this session on 2026-12-14. This supersedes the earlier pause. The lead
requested clarification of the two repository targets before integration.
Deployment remains with the user. No activation or lifecycle action is in scope.

- [x] Publish vpsAdmin `7109c476a8605045d65dc07bf67ffe807d3287e5` with
  the exact previous feature-head lease. Verify the remote head.
- [x] Confirm node package identities after the rebase. Implementer2's
  [84-second comparison](i1-evidence.md#css-only-baseline-refresh-limited-comparison-passed)
  matched all six filtered sources, package and service identities and the
  earlier materialized baseline. Only three whole-repository source paths
  changed. The actual build and native load tests remain attributed to `0a4234474`.
- [x] Diagnose the first failed integration job. Implementer0 collected
  [test evidence](unified-tests-evidence.md) for job `151586936944`
  on [run 49270319387](https://github.com/vpsfreecz/vpsadmin/actions/runs/49270319387/attempts/1).
  The six recovery examples and 14 of 16 watchdog examples passed. The two
  simultaneous outages timed out before the test could observe deferral.
  `nodectl status` opens a business DB connection and exited 124 while the
  test deliberately rejected SQL. The journal already showed both reasons
  deferred. That attempt could not verify replacement and actual work.
  The workflow failed. At 11:51 UTC the lead requested cancellation of
  [49277603144/1](https://github.com/vpsfreecz/vpsadmin/actions/runs/49277603144/attempts/1)
  on `7109c476a` before another costly run with the identical failing fixture.
  Only upstream CSS differed from the failed run. The ordinary push workflow
  on the correction keeps that CSS and selects cumulatively from a successful
  ancestor. GitHub confirmed cancellation of that attempt. No other workflows
  were cancelled. All five independent component workflows on `7109c476a`
  passed, including API specs (49277603113/1). All 29 integration scripts
  had run on the first revision. The other
  28 passed. Each original wrapper logged 50 failed two-reason deferrals
  and one healthy authorization after cleanup. The failed test did not
  reach its final work assertions, so these logs alone cannot qualify it.
- [x] Implementer0 removed only that business status assertion. Real
  watchdog replies for the original PID with advancing timestamps and a
  fresh two-reason deferral prove local responsiveness. The rendered
  predicate accepted the captured data and rejected all nine negative
  cases. Both script orders registered 22 cases. Implementer1 folded this
  change into the owning commit with normal hooks. The other 3,377 paths
  match the previous head, including all runtime and package inputs.
- [x] [Reviewer0 accepted the correction](final-review-unified-watchdog.md#final-affected-review-of-the-dual-outage-test)
  without findings. The high-risk affected review covered the changed
  guarantee in all four lanes and confirmed the two-commit history, one
  dependency stream and no migrations. The lead published `a2c7a56fd`
  using the `7109c476a` lease and verified the exact remote head.
- [x] Diagnose the failed [ordinary cumulative workflow](https://github.com/vpsfreecz/vpsadmin/actions/runs/49280578925/attempts/1).
  Runtime observer `419f1ece-b79f-42eb-89e9-73f79dca9682` reported failure
  for attempt 1 at 12:30 UTC. The only failing script was
  `webui#vps-admin-core`. Both native watchdog scripts passed. The six recovery and
  16 watchdog examples include the corrected mailer and DNS cases (43.59s
  and 37.22s). The parent succeeded in 1,426.45s.
  Selection succeeded against the qualifying master `4e5027d1a` from
  49270808494/1. Artifact 16748189385 confirms the same 29 required
  scripts, including both watchdog scripts, and 119 deferred backend
  scripts. The separate RuboCop and libnodectld workflows passed.
- [x] Check [attempt 2](https://github.com/vpsfreecz/vpsadmin/actions/runs/49280578925/attempts/2)
  on unchanged source. Selection, integration and qualification passed.
  The lead verified the two-commit range, tree `9e52e3cb2` and 32-path
  binary diff against the exact reviewed fixture-correction receipt
  (SHA256 `9d44b469a9577445f12993a90f7615568c5fb825b1b7f3ab3168b097b6fffc2b`).
  Implementer0 verified [the complete results](unified-tests-evidence.md).
  Qualification artifact 16754367832 binds selection 16748189385 from
  attempt 1 to native artifact 16756520160 from attempt 2. All 29 required
  scripts ran once and all nine parents passed. The weekly 119 were deferred.
  The watchdog scripts ran in reverse order and passed all 22 examples.
  Both outage cases reached a single healthy restart, replacement and
  completed mail or DNS work. The previous browser failure did not recur.
- [x] Regenerate both requested pins at the corrected published revision.
- [x] Publish the configuration branch over SSH and check both exact remote
  feature refs. Both comparisons were captured in the portal.
- [x] Implementer3 released the temporary configuration shell profile
  and its version link after publication. Both links are absent. No store
  collection ran. All local work has stopped and no claims are held.
- [x] Confirm explicit approval for both master branches.
- [x] Fast-forward vpsAdmin, verify its remote master and release the claim.
- [x] Fast-forward configuration, verify its remote master and release the claim.
- [x] Implementer1 and implementer3 removed their detached targets with
  ordinary `git worktree remove` and retired their temporary shell links.
  At 14:40 UTC the lead confirmed that both paths, Git registrations and
  shell links were absent. Both feature checkouts stayed clean at the
  merged heads. No store collection or branch deletion was performed.
- [x] Check post-merge CI and record final evidence. GitHub confirmed
  success for all five exact master runs, including integration. The
  feature rerun and its earlier browser failure remain recorded separately.

### Browser result on the corrected source

Implementer0 inspected completed artifacts 16751247723, 16751322915 and
16750963232 before any retry. The second delete submission in
`specs/vps-admin-core.spec.cjs:375` reached the login-required response
after the first expected rejection. Two cases passed, one failed and one
did not run. The unused 13 fixture calls follow the interruption. No
request was rejected by the strict fixture. The retained logs establish
this boundary but do not determine why authentication was lost. Browser
trace and screenshot paths were referenced inside the guest, with no
exported copy established.

This packaged PHP mock runs on one VM, with no nodectld, live API, database
or broker. It has no runtime dependency on the watchdog. Compared with the
earlier passing browser script on `0a4234474`, the test, scenarios, session
logic and dependencies match. Only the watchdog fixture and upstream CSS
padding changed in the source trees. The prepared suite paths differ. The
launch commands match after accounting for those paths. The script ran
last among 20 browser scripts in the failure and tenth in the earlier pass.
The effect of order remains unknown.

After inspecting the failure, the lead requested one failed-jobs rerun on
this exact revision to check reproducibility and obtain complete accounting.
[Attempt 2](https://github.com/vpsfreecz/vpsadmin/actions/runs/49280578925/attempts/2)
is registered as `ce2def16-f2aa-4454-b80c-0317800b7d19`. The workflow retains the
successful selection and runs all 29 scripts together. No product, timeout
or selection change is justified. Preserve attempt 1 regardless of outcome.
All four cases in the browser script passed on attempt 2. The same script
ran sixth instead of last. The earlier authentication failure remains
unexplained. No browser changes were made.

### Final configuration change

Configuration head `5241d35281dabe0314a8dd66c43a4d23f85e3094` is the single
generated pin on `efd4ba370002a88d24e87c327f1c9eff8c5b0776`. It preserves
the upstream Home Manager and workspace updates. The earlier guard caught
those updates before any remote mutation. Implementer3 checked effective
roles, normal hooks and shell equivalence after the clean rebase. The lead
[reconstructed the lock and tree](final-review-unified-watchdog.md#configuration-refresh-after-the-workspace-update)
and refreshed the comparison. The previous head,
`a811a0882403dac781f1e3118feac3380f01e2ba` on
`8937bfbb17fcf10b6d05395ad4b21af83323eb40`, had already incorporated four
upstream Meet monitoring and DNS changes.
Implementer3 rebased the unpublished update without conflicts, preserved the
generated message and rechecked channels, effective roles, graph, hooks and
clean status. The lead [reconstructed the entire tree](final-review-unified-watchdog.md#configuration-rebase),
verified the identical patch and captured the new portal comparison.

Implementer3 ran
`confctl inputs channel set --commit '{vpsadmin,staging}' vpsadmin a2c7a56fdefe35cee716f757d49258659380b62d`
on `5d10674376173165caa9294222ee87679b72b04e`.
The lead inspected the full single-commit series, captured the comparison
and verified that `6217c7d8f546a73c98fde03b5287ff85f533bedb` changes only
the two locked revisions, timestamps and hashes. Both sources resolve to
`/nix/store/jzgz74gsl3zcjy4s4f8zj9d0dix7mw4i-source`. The two earlier
unpublished pins remain off-branch. No migration or manual change is present.
The [independent history supplement](final-review-unified-watchdog.md#configuration-history-supplement)
confirmed one consolidated update per channel and no findings.

| Channel / role | Lock node | Previous revision | Effective entries checked |
| --- | --- | --- | ---: |
| vpsadmin / vpsadmin | `vpsadminServices` | `4e5027d1a` | 17 |
| staging / vpsadmin | `vpsadminStaging` | `676df07da` | 8 |

The channel and JSON input listings, Nix effective input evaluation,
committed graph comparison, whitespace, clean worktree and normal hooks
passed. The two width warnings refer to generated changelog lines. The
other 70 lock nodes and all 44 production entries remain unchanged. The
production revision stays at `ddfc1510b31c5023205f36deb52b47813c86d28a`.
The separate WebUI and templates sources retain their pins and follow the
service input. The staging jump includes intervening upstream changes listed
in the generated commit message. No hosts were built or activated.

### Configuration candidate before the fixture fix (superseded)

Implementer3 preserved the unpublished commit
`aa84e50fbe0cb04b24e11b7847a042a2db6b4114` on the local backup branch
`backup/2026-11-28-node21-network-investigation/config-pin-aa84e50f`.
The dated branch is clean at `5d1067437` pending the next input.

The command `confctl inputs channel set --commit '{vpsadmin,staging}' vpsadmin 7109c476a8605045d65dc07bf67ffe807d3287e5`
changed only the locked revision, hash and timestamp in two nodes.
`vpsadminServices` moved from `4e5027d1a` and `vpsadminStaging` from
`676df07da`. Both resolved to `/nix/store/ihzca77y1hy3m43c9ns4vxcyjrmx97cr-source`.
The confctl listings and Nix inputsInfo check confirmed 17 service entries
and eight staging entries at the target. All 44 production entries and the
other 70 lock nodes stayed unchanged. The separate WebUI and templates pins
still follow the services input. No host build or deployment was performed.

The lead inspected the full single-commit series from `5d1067437` and its
six changed lines in `flake.lock`. The update is wholly mechanical and
has no migration, handwritten change or superseded pin in its history.
The normal hooks passed. Two generated changelog lines had width warnings
and were preserved. No new configuration documentation is needed for a
routine pin. The [operator guide](https://github.com/vpsfreecz/vpsadmin/blob/7109c476a8605045d65dc07bf67ffe807d3287e5/docs/operations/nodectld.md)
covers diagnosis, recovery and paired rollback of the wrapper and daemon.

### Preserving the current services input

Configuration master advanced to `5d10674376173165caa9294222ee87679b72b04e`.
It pins `vpsadminServices` to `4e5027d1a0b7606bfa1e1e943f0e310d60fa3dd2`.
That vpsAdmin revision changes only panel padding in `theme.css` on top of
`28a89129d`. Publishing the first local pin would revert it. Implementer1
replayed the two commits at `9806221d19e9145db2bc3be5eb64129f93427eab`
and `7109c476a8605045d65dc07bf67ffe807d3287e5`. The lead independently
[reconstructed the full tree](final-review-unified-watchdog.md#mechanical-rebase-on-2026-12-14).
Both patches and the complete feature diff are identical. Current 100 focused
specs, lint on 21 files, selector 61/823, inventory, format and parsing pass.
Implementer3 preserved the old
configuration pin as `backup/2026-11-28-node21-network-investigation/config-pin-f07306e`
and regenerated both pins on the current configuration base after publication.
The watchdog affects
no member-visible navigation, screenshot, command or KB capture scenario.
All nine component workflows on the first publication passed.

## Initial publication and verification (superseded)

The user approved the
[shared restart decision](design.md#unified-watchdog-restart-decision).
The verified feature head is `0a42344744a5c647eed626e0abb4f69c3f8090c0` after the
Bunny update `085cd6c1202193ad0a4407afd1113dddd1c00112`. The portal comparison
uses base `28a89129db914db7b459a419187938f62bc11f81`. The prior unmerged
watchdog commit `b9559e06f` is preserved locally at
`preserve/node21-i2-b955-before-unified-20261214`. The earlier package check compared
different source contents. All ten comparisons now pass against the same
committed source. Package realization passed. The first native run exposed
the fixture defect described above.

| Work | Owner | Current status and next evidence |
| --- | --- | --- |
| Decision and verification brief | architect0 | Accepted. The SQL check covers both kinds of stall. Loss of local control has its own deadline. |
| Wrapper, daemon, Ruby specs, operator guide and Git | implementer1 | Accepted including the six-file reload correction. See the [review packet](i2-review-packet.md). |
| Outage test and CI selection | implementer0 | Accepted. [Test evidence](unified-tests-evidence.md) covers the fixture, selector and both script orders. The native listing at `ba5a8cb87` (4m15s) remains applicable. The reload correction leaves all 385 registration, runner and rendering inputs unchanged. This establishes no VM result. |
| Node gem verification for the new runtime source | implementer2 | Accepted on `0a4234474`. All ten controls, both dry graphs and the actual build pass. See [I1 evidence](i1-evidence.md). |
| Exact service and staging inputs | implementer3 | Local confctl commit `f07306e27` and effective input checks accepted, then superseded before publication. |
| Acceptance, review and CI | lead and reviewer0 | [Final review](final-review-unified-watchdog.md) at `ba5a8cb87` found one Important issue. The lead verified its correction at `0a4234474`. |

- [x] Reassess the existing transaction bypass and approve one decision.
- [x] Remove the test's artificial heartbeat. Start the pending AMQP operation before rejecting SQL in one guest call. The selector passed 61 tests with 823 assertions, qualification passed 33 with 195, and both script orders registered 22 distinct examples.
- [x] Implement the shared policy and real outage scenario. Focused checks include drain, concurrent recovery, diagnostic failures and independent control loss.
- [x] Check the packaged source inputs for the new Ruby file.
- [x] Commit with normal pre-commit and commit-message hooks. Only advisory body-width warnings appeared. The message fits the documented 80-column limit.
- [x] Confirm the committed Nix source contains the policy and the native selection includes exactly `#recovery` and `#watchdog`. Both rendered script bodies match the checked versions.
- [x] Obtain independent final review. Node supervision and interrupted work make this high risk. The retained read-only reviewer0 (gpt-6.1-sol, xhigh) assessed all four lanes and confirmed coherent history, one dependency update stream and no migrations.
- [x] Correct stale authorization after database reload. The affected 100 examples and final 15 probe examples passed. The lead checked the six-path correction and closed the finding under the narrow-fix rule.
- [x] Realize the verified package check after graph inspection and review.
- [x] Publish vpsAdmin via SSH with the exact `cd5f2c65c` lease. Fresh remote proof matched `0a4234474` on the feature branch. Its master was still `28a89129d`.
- The current integration and publication checklist is at the top of this record.

The [review disposition](final-review-unified-watchdog.md#lead-disposition-after-correction)
records the reload fix. The preset reviewer assessed the full series at
`ba5a8cb87` before the correction. The amended second commit is on the same
base. Its pre-commit and commit-message hooks passed without warnings and
the portal comparison has been refreshed. The final 32-path diff SHA256 is
`e8ac1f99ad8e4588c7979713b3674d3dbdcdae7a74f1b8f8858bacf052c61536`.
The 232-second package build passed. It verified the installed policy, probe,
config and daemon, all six gem manifests, native extensions, command help,
provider wrapper, locked gems and six actual restart classifications.

The [integration workflow](https://github.com/vpsfreecz/vpsadmin/actions/runs/49270319387/attempts/1)
used attempt 1 of workflow 228803702 on `0a4234474`. Runtime observer
`a8e4d5a5-1b41-4a51-a644-90943c559ab4` reported failure. The nine
independent workflows have separate results. There was no active duplicate
feature run. Master had a qualifying artifact at 49181506806.
The [selection receipt](unified-tests-evidence.md) confirms the actual
baseline was master `28a89129d`. The 29 required scripts include both
watchdog scripts, six other backend scripts, 20 browser mocks and the
PHP/API protocol check. This leaves 119 deferred inventory entries.

The added worktree is
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-28-node21-network-investigation/vpsfree-cz-configuration`
on branch `2026-11-28-node21-network-investigation`, registered at
`a43e338e416ea91a5cc033b9cf7bf7bf46b5cdae`. The add command returned an error
after checkout when the Overcommit hook could not find the locked gems.
The branch, worktree, clean index and portal registration exist. The two
`vpsadmin` role inputs initially selected `28a89129d` for `vpsadminServices`
and `676df07da` for `vpsadminStaging`. No production pin or deployment requested.
The two inputs and the new upstream revision already select the same
`nixpkgsModuleChecks` revision, `ddb397fda`. Both follow `vpsadminosStaging`
and their respective nixpkgs input.
The WebUI and templates keep their own pins and follow the services source.
The configuration shell passed its locked bundle check. On aitherdev the
registered root `gcroots/implementer3-config-shell2-1-link` protects
`/nix/store/0mh6zsz2hd5c57rd2vgvv6i1cjfvzcdv-nix-shell-env` for the
configuration checks and publication.

The original unpublished configuration head was `f07306e27d1fff78211493fdaa7d60619924b691`.
The generated command was
`confctl inputs channel set --commit '{vpsadmin,staging}' vpsadmin 0a42344744a5c647eed626e0abb4f69c3f8090c0`.
It changed only `rev`, `narHash` and `lastModified` in the two intended
`flake.lock` nodes. All other 70 nodes and follow relationships stayed equal.
Both resolve to the checked Git source. Effective inputs match for all
17 services and eight staging entries, while 44 production entries stay
unchanged. Normal hooks passed with only generated changelog width warnings.
The complete one-commit series is a mechanical pin, with no handwritten
changes, repeated pin updates or migrations. The lead inspected the full
diff under the mechanical-content exemption.

The feature adds a Ruby source file consumed by the packaged daemon. The
repository's node package check therefore applies to this implementation.
After the metadata comparison, implementer0 verified quiescence and removed
360,088 KiB of obsolete source copies from `raw/i1-isolation-b9559e06-a0e3c2`
on aitherdev. The 27 retained logs, scripts and receipts match their original
hashes. See `retention-cleanup.json` there. No output roots belong to it.
The previous merge request and any wider packaging changes remain on hold.

The original metadata control passed when implementer2 compared matching
static inputs with the original assertions. All 3,376 baseline entries matched
the recorded manifest and only `packages/libnodectld/Gemfile.lock` changed in
the variant. Earlier evaluation used a path flake that included an ignored
`libnodectld/Gemfile.lock` alongside 429 tracked files. The Git flake and
variants contained only the tracked 429. That source difference affects
all three node packages. Compare current prepared baseline identities with
the committed Git flake before accepting the ten controls.
See `raw/i2-unified-isolation-discrimination-20261214/input-evidence.json`.

The committed Git flake evaluation, baseline dry run and preparation of all
ten controls passed on `ba5a8cb87`. The first prepared result capture
serialized the enclosing Nix attribute set as its `outPath` string, so the
parser could not inspect the controls. Implementer2 corrected the receipt
and reused the completed stages in `raw/i2-unified-isolation-ba5a8cb8-20261214`.
No repository change or build resulted from this error.
The corrected capture proved that all ten controls pass and the baseline
matches the Git flake. The policy SHA256 `7857f99e1466c334be29b049f416bd250598cd11da03c0ca9f6818d638b53078`
matches the filtered gem, committed blob and native test source.
The prepared dry run had 26 small build derivations and 19 substitutes, with
no kernel, livepatch or unrelated service producer. All three package closures
include the policy. The 2,857-derivation input graph remains in the same
session-owned raw directory. The actual build used the revised inputs in
`raw/i2-unified-isolation-0a423447-20261214` on aitherdev. The target output is
`/nix/store/9ssfk4w9753sfc9pb0iq2ln75gihjz6a-nodectld-ruby-source-isolation`.
After the final results were copied and verified, implementer2 removed
the 22 temporary source trees across both attempts (585,932,800 allocated
bytes) and released `gcroots/i2-isolation-0a423447/check`. The compact
manifests, results and full input graphs remain. No global collection ran.

## Rebase checkpoint before the policy change

2026-12-14 — Requested rebase complete on `master`
`28a89129db914db7b459a419187938f62bc11f81`, 70 commits past the prior base.
The candidate is `085cd6c1202193ad0a4407afd1113dddd1c00112` (Bunny) followed
by `b9559e06fd6455c7c1c8c25bcdf92f7822163072` (watchdog). The portal
comparison records that base and head. At rebase time the remote feature was
`cd5f2c65c`; no concurrent branch contributions were found. Implementer1
preserved upstream gem updates and mapped the two native backend tests into
the new CI inventory. Implementer1 owns feature checks, implementer0 owns the
source-isolation check, and architect0 assessed the older WebUI failure paths.
Independent review, publication and qualification of this head are pending.
The upstream selector and qualification checks passed (60 tests/808 assertions
and 33 tests/195 assertions). The added selector regression verifies that a
watchdog runtime change selects both native scripts. Touched-file Ruby lint,
Nix formatting, parsing and whitespace checks passed. The selector regression
is folded into the watchdog commit. The final amend passed all ordinary
pre-commit and commit-message hooks; worktree and index are clean.
On final `b9559e06f`, 87 focused examples passed (seed 33488) with the locked
Ruby bundle. The first launch found a missing file in the shared gem cache and
never reached examples. All 17 production/spec blobs and the watchdog fixture
match the previously reviewed feature. The new dependency context and native
CI mapping are the material differences.
The baseline package evaluation and dry run passed. Prepared control
`libnodectld-metadata` failed: changing only package metadata altered the
derivations for all three node packages where the check expects only
`libnodectld`. The fixture, overlay and check are byte-identical to current
master. The comparison of the failing control and its consumers is paused.
This blocks merge readiness. The prepared realization
has not run. See `raw/i1-isolation-b9559e06-a0e3c2/prepared-evaluation.log`.
The final native runner listed only `#recovery` and `#watchdog` for the
fixture; both setup orders and all 22 distinct example registrations passed
the rendering checks. No December VM result is claimed. [I2 review
packet](i2-review-packet.md) and [evidence](i2-evidence.md) cover the finished
product and selector checks.
The saved local ref `preserve/node21-i2-ef5-before-refresh-20261214` retains
the original three commits. Upstream `f1c248794` replaced the real-cluster
browser fixture with packaged PHP against finite HTTP fixtures. The old capture
helper has no caller there. The proposed candidate keeps the two product
changes and leaves the retired diagnostic with the saved ref. Upstream
`21603e7f8` changed restart redirect/list-context handling, but no retained
evidence establishes why the earlier WebUI requests timed out. Current mock
navigation and the real nodectld watchdog tests cover distinct guarantees.

## November verification and cleanup

User-requested cleanup completed on 2026-11-30: implementer1 removed five
inactive `/tmp/node21-i2-vm-*` directories and
`/tmp/node21-webui-diagnostic-ef5f769a0`, including three VM disk images.
The removed files occupied 7,550,263,296 allocated bytes (about 7.03 GiB).
All six native locks were held exclusively during removal; readable process
checks found no exact references and no matching host mounts. Non-collecting
`nix-store --gc --print-roots` pruned all six stale auto registrations: no
matching live roots or registration links remain. No store objects were
collected and no session lifecycle action occurred.

Logs, inputs, shutdown receipts and the incomplete browser capture were
preserved as 844 hash-verified files (51,028,951 bytes) in
`/tmp/node21-i2-retained-evidence-20261130`. Its `cleanup-result.json`,
`gcroot-result.json` and `preserved-files.json` record the cleanup and relocation.
Historical runtime paths below no longer exist; preserved evidence uses the
corresponding paths under this retained directory. Lead inspected the cleanup
receipts and confirmed the named runtime directories are absent. Product source
and verification status below are unchanged; WebUI causality remains unresolved.

Product feature is published/reviewed at
`cd5f2c65c3b548f5f920495ef2c3dc5805c27558`; its grouped22watchdogcases passed
in CI, other four workflows pass. Overall selectedCI remains FAILED only on
three WebUI scripts. Their cause/relation to this feature is UNDETERMINED;
no unrelated/preexisting claim or speculative product fix is justified.

Current LOCAL diagnostic successor is
`ef5f769a017025898f4be8a28898b9728a7b56c0` atopcd5, clean/frozen/NOTPUSHED.
Standalonecapturecode reviewed033 with noBlocking/Important and oneREADME
advisory, closed by18lineREADME-only amendment; bothreviewedcodeblobs identical,
normalhooks/newinputbinding pass. Allproductblobs unchanged. Bounded three-script
capture was INTERRUPTED at its reassessment boundary before target actions;
firstscript incomplete, othertwoUNRUN. It proves capture mechanics and preserves
safe timings, NOToriginalCIcause/reproduction or runtimepass. Allknown source/
guest/lock effects reconciled. No active checks or further run authorized.
Origin/master426c... advanced since e1ecreviewbase; intentionally not rebased
for this exact diagnostic input. Publication/integration freshness remains open.

User authorization covers **"implement it"** and the explicit unused-test-image
and GC-root cleanup request above. Default-branch integration,
production deployment and session lifecycle actions are not authorized.
Keep this session open and active. Do not declare final branch readiness until
required CI is resolved. The runtime observer owns automatic outcome delivery.

## Historical phases before the unified policy

The remaining sections record earlier decisions and results at their
original revisions. See [current status](#current-status) for the merged
revisions, final scope and deployment guidance.

- [x] December rebase and upstream test-inventory reconciliation.
- [ ] December final checks, independent review, feature publication and CI.
- [x] Investigation, accepted design and implementation plan.
- [x] Implementation, operator documentation and coherent commits.
- [x] Focused checks, formatting, selection and normal hooks.
- [x] Independent final review and affected fixture review: no findings.
- [x] Direct narrow-fix inspection and changed-scope verification.
- [x] Exact feature publication and comparison capture.
- [x] Prior2eb recovery VM: 6/6, actual inputs and normal cleanup accepted.
- [x] Prior2eb watchdog VM: 16/16, actual inputs and normal cleanup accepted.
- [x] VM runtime usability: real RPC/application work and process supervision.
- [x] Final-head clean refresh and affected quick/input checks.
- [x] Retained affected final review of refreshed services-VM context and guard: no findings.
- [x] Current-head API/i18n/libnodectld/RuboCop CI pass.
- [x] Current-head grouped watchdog fixture: recovery6+watchdog16 ALL22PASS.
- [ ] Overall selected integration CI: three WebUI failures, causality unknown.
- [x] Opt-in diagnostic capture committed/reviewed; README advisory closed.
- [x] Bounded diagnostic stopped; partial evidence/input/effects receipt accepted.
- [x] User-requested unused test-image and GC-root cleanup; evidence retained.
- [ ] WebUI CI cause remains undetermined; further diagnosis parked, no run planned.
- Integration and deployment: separately approval-bound; not performed.

## Historical ownership

| Package | Owner | Disposition |
| --- | --- | --- |
| Investigation/planning and accepted design | architect0; bounded evidence from implementer0/1 | Accepted; no design work pending. |
| I1 Bunny dependency/compatibility | implementer0 originally; I2 authorized final compatibility amendment | Accepted final logical commit d104 below. |
| I2 watchdog, documentation, specs, fixture and runtime evidence | implementer1 | Local22 accepted at2eb; cd5 reviewed/quickpassed/published/frozen, retains concrete CI defect capacity; no active mutation. |
| D1 DNS startup source discriminator | implementer0 | Accepted; initial startup hazard established, missing original journal qualified. Later C7 journal established provisioning race. |
| Independent review | reviewer0, thread `01a2230a-e71e-79c1-946c-7ee181f77c7c` | Saved gpt-6.1-sol/xhigh/read_only; reports persisted by lead. |
| CI observation and tracking | lead + runtime-ci observer | Exact current run below; no native CI watcher or manual trigger. |

No repository claim, physical-machine reservation or registered temporary service
is held. All VM runners, utilities and known guest/lock effects are reconciled.
The user authorized cleanup of unused test images and GC roots on 2026-11-30.
Session archival, deletion and stopping remain unauthorized.

## Repository history at `cd5f2c65`

- Repository: `git@github.com:vpsfreecz/vpsadmin.git`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-28-node21-network-investigation/vpsadmin`.
- Branch: `2026-11-28-node21-network-investigation`.
- Original base: `07b9fca3a5d6e54d38aae96b5db6a520840c8e80`.
- Fresh current base: `e1ec33c7090c4d1cb94c0955f945c41a62604e87`.
- Published final head: `cd5f2c65c3b548f5f920495ef2c3dc5805c27558`.
- Remote feature: exact `cd5f2c65c3b548f5f920495ef2c3dc5805c27558`.
- Candidate tree: `23aa0cd597227ecaf797a02bec19a1f3aa6f0f6b`.

Exactly two coherent feature commits,26paths:

1. `b52fb3798cecf0ad999111f667346ab9487c407a` — Bunny3.6/required closures and
   necessary optional closed-channel compatibility/regressions; patch-identical
   to prior d104.
2. `cd5f2c65c3b548f5f920495ef2c3dc5805c27558` — AMQP/SQL watchdog/docs/specs/fixture;
   patch-identical to committed old-base010dfb18 candidate.

Fullfeaturediff old07b9..010dfb18 equals newe1ec..cd5 BYTEFORBYTE, SHA256
`a828600bab57f47927c0963d9a94d9735e3715769fdd42b7380fd26266fcb0ce`.
StablepatchIDs match both commits; range-diff '=' forboth. Old010 tree plus
exactly2 upstream config blobs reconstructs currenttree. Evidence:
`/tmp/node21-i2-refresh-history.json`, `/tmp/node21-i2-refresh-range-diff.txt`,
`/tmp/node21-i2-refresh-diff.diff`. No conflicts; rebase30787 and finalnormalhook
amend54240 exit0/allhooks pass/no warnings; source/index frozen/clean.

One consolidated Bunny3.6/OpenSSL4.0.2 stream across libnodectld/nodectld/nodectl;
existingamq/logger retained. NO MIGRATIONS in feature or two upstream commits,
no newpins/generator/thirdfixup or deployed/released consumer boundary. Earlier
reviewed/tested heads remain historical receipts, not deployed/integrated lineage.
The former extra normalization ordering was discarded before publication;
current correction versus2eb is ONLY fixture10lines(+9/-1), exactunlockguard/comment.
Original readiness/profile order and all22assertions/native6+16 retained.

Upstream relevance:32ad6647 changes only tests/configs/vpsadminos/node.nix queue
startup defaults, outside our two NixOSguests. e1ec33c7 changes only
 tests/configs/nixos/vpsadmin-services.nix, adding APIwait-online After=APIservice;
relevant servicesVM ordering/compiled inputs, unchanged Ruby APIwait helper and
no overlap with feature26paths. New exact input graph (not runtime identity reuse):
`/tmp/node21-i2-refresh-derivation-inputs.txt`,6988paths SHA256
`11b40a4f6cbb10315851fcdc2a9b92ea562b15fc9c08c2cc27db0423181f782f`;
compact `/tmp/node21-i2-refresh-inputs.json`; configbsbgvwggs5ijn1yjrv4nyl9xjqck1rfy,
deriver65w7c88lh5bi3j821171lg55rwdsbl0i, sourcedyzhl4pbmh0zy6dsjv7q3xx975q5wx5i.
Actual-new-rendered sharedhooks bothorders/sharedAPI/freshABSENTprofile/exactAPI
error rejection/actualfinalstop restoration/22registration/fullRubycompile pass;
Luna preflight51368 exit0/alljoined, no VM. Nixfmt/parse/whitespace/normalhooks pass;
metadata unchanged permits selectorproof reuse; unaffected productchecks not repeated.

[Owner packet](i2-review-packet.md) and [evidence](i2-evidence.md) contain complete
ranges/hashes/inputs/failedCI cause. Review accepted and publication complete via explicit2eblease SSH push, normal
hooks/source91197exit0, fresh mastere1ec guards. Afterproof remoteexactcd5/mastere1ec,
local clean; comparison recaptured exacte1ec..cd5. Logs/proofs
`/tmp/node21-i2-cd5-{push.log,publication-before.txt,publication-after.txt,comparison.json}`.
Gitwindow relinquished; no default mutation/claim/merge/deployment authorized.

## Accepted behavior and limits

Bunny3.6 preserves RPC replies, business errors, retry/uncertain-write,
acknowledgment and replay behavior. Generation binding affects watchdog proof
only. Disposable publication additionally drops the exact ChannelAlreadyClosed
error with existing log/false/gate-release semantics and no retry.

The new AMQP restart reason requires an aged episode plus a fresh independent
same-daemon/same-episode SQL read. Failed, unknown, stale, pending or mismatched
SQL evidence suppresses this reason. The old transaction watchdog remains
unchanged and independently may restart during SQL failure. No added backoff.
Existing 600/810/900s escalation and TERM/KILL behavior remain.

Required work prevents idle reset. Normal operation-only age follows the oldest
still-outstanding operation; failure/recovery age stays latched. At most one
nonrenewable 30s settling window exists per episode; a new failure cancels it,
blocked work gets no deferral, and callbacks cannot create a fresh900s allowance.
The bounded10s single-flight probe and one scheduling-disabled early status read
retain strict30s freshness and ordinary transaction scheduling.

Residual limits: no exact original multi-broker interleaving/rtnl-holder proof;
a completed recovery pass plus idle stability does not prove every inactive
entity exists; a SQL read does not prove all writes/locks; a native probe overrun
stays single-flight/ineligible; restart cannot promise exactly-once effects.
See [design](design.md) and maintained vpsadmin `docs/operations/nodectld.md`.

## Checks and review

Passing evidence is reused within its actual scope, not summed or represented
as one final all-suite run:

- Original I1 focused14 examples; actual Bunny Session/Channel registry recovery.
- I2 full focused75, then changed batches29/33/31; all zero failures.
- Closed-channel compatibility:10 NodeBunny examples, real3.6 pre-callback failure,
  one attempt/no optional episode/gate release/unrelated-error propagation.
- Touched Ruby lint, Nix formatting/parse, selector16runs/55assertions and normal
  precommit/commitmsg/prepush hooks pass. No bypass; inherited I1 72-column body
  warning is nonblocking and all lines are within80.
- Actual retained journal MESSAGE-body positive/negative loss witnesses, fatal
  PID checks; changed bootstrap order/failure gate, rendered Ruby compile and
  6+16 distinct registration pass. Exact CI selection reused when metadata
  remained unchanged. No new runner/framework or flake exports.
- Final6+16 VM acceptance and input/cleanup receipts below.

[Original final review](final-review.md): HIGH risk, all four lanes, no findings,
complete07b9..b503 history/dependencies/migrations/docs conclusions.
[Affected final review](final-review-fixture-delta.md): General/Scope/Risk,
complete07b9..e7f4, no findings; unchanged Architecture conclusions reused.
Later exact optional typed rescue/fixture witness and six-line prerequisite-order
corrections were directly inspected and verified under mandatory-review9/10.
No new contract/framework or weakened assertions; no third full review required.
[Refreshed final review](final-review-refresh.md): HIGH, General/Scope/Risk at
completee1ec..cd5, no findings. Independently verified exact feature equivalence,
fulltree reconstruction, current history/migrations/dependency stream, precise
unlockguard and relevant APIwait-ordering baseline; unchanged Architecture reused.
Two logical purposes and empty migration inventory remain sound.

## Runtime results and reconciled failures

All native utilities used the verified installed package `fk7yl24...`, catalog
`4ae58b06...`, exact utility `dw_318b9dc041ba4a34341a3afb985331828740176eb559fd46`,
Luna/low, danger-full-access/never. Native launch/turn and actual source execution
were verified; every source was launched once. No duplicate watcher or rerun.

| Revision / selection | Operation / native command session | Result |
| --- | --- | --- |
| b503 initial whole fixture | `e1a96c10-67f4-4c1e-a32a-0464f206456e` /76734 | Failed1932.1s; accelerated10s fixture interrupted recovery, DNS readiness cascaded; exact evaluator interruption and cleanup reconciled. |
| e7f4 recovery6 | `6379c738-cc4d-49f1-ac43-b60a625d7b66` /15664 | Failed747.85s,5/6; optional status publication escaped ChannelAlreadyClosed and crashed mailer. |
| C7 recovery6 | `55993327-4771-4d1b-b3d4-adc6394f1d47` /15197 | Failed806.92s; mailer3passed, DNS auth attempts preceded Rabbit account provisioning and hit start-limit. |
| Final2eb recovery6 | `8b231ede-8dc8-4ab2-ac15-5f7d7224b378` /88137 | Passed6/6, exit0,748.94s; script511.37s. Actual inputs/normal cleanup accepted. |
| Final2eb watchdog16 | `d85d09cb-d43a-45d9-9d12-5c489b53348b` /39821 | Passed16/16, exit0; runner1032.37s/script949.08s, tool elapsed1063.41s. Actual inputs/normal cleanup accepted. |

Earlier failures remain failed evidence. The first failure was not promptly
escalated by its watcher; observer concern `vm-failure-escalation` led to bounded
owner diagnosis and stronger first-failure escalation/diagnostics. Later actual
failures escalated promptly. Typed optional-drop compatibility and fixture
production timing/real-loss evidence/backend-before-DNS ordering were corrected
without weakening same-PID/new-generation/actual-RPC-work assertions.

Final native threads/turns are terminated, source sessions/all cells joined.
Each final run used fresh `/tmp/node21-i2-vm-2eb7974d0-{recovery,watchdog}` states
and matching `.log` outer files, guarded pipefail+tee commands. Test-result is
expected_success for both. Raw receipts:
`/tmp/node21-i2-2eb-{recovery,watchdog}-acceptance.json`.
Both guests exited0/destroyed with SIGNAL NONE, original process identities
absent, no exact-prefix process or exact lock holder. No guest-controller action,
extra signal or manual deletion. Full older diagnosis/input/cleanup is retained
in [I2 evidence](i2-evidence.md), including unavailable original DNS journal;
[D1](dns-startup-evidence.md) never claimed that missing journal proved a cause.

## Accepted prior2eb local VM inputs

- Config: `/nix/store/wlw7dj3ysn67nw4k01dll1qhmp63nsvd-os-test-admin-nodectld-minimal-watchdog.json`.
- Config derivation: `/nix/store/5w47kz46kz2q5vxr3iac2vajic1kaqf2-os-test-admin-nodectld-minimal-watchdog.json.drv`.
- Actual config SHA256: `7be09f1d96a26b9bbe56cfa6096061e83bb22d5442bd56a1904650422bb75ff9`.
- Evaluation source: `/nix/store/9a7d7a5127c31834v5zpd9gzjpv5z2m4-source`.
- Flake lock SHA256: `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
- Fixture SHA256: `ff76b904e63164a8b21714b1570c5ce4aa7330e5ec0bdf803aae2c966d375342`.
- Full6,988-path derivation graph: `/tmp/node21-i2-2eb-derivation-inputs.txt`, SHA256
  `24949122c66b427a897df6f99a3573b502c0b9ccb7e1c3eb39002ae4ccdcb485`.
- Compact exact systems/scripts: `/tmp/node21-i2-2eb-inputs.json`.

Both final runs match config, derivation, scripts, systems and source/graph proof.
The graph records derivations: emitted package source output `zf6z206d...` was
previously bound to source derivation `sc6i2qrr...` in recovery receipt; the output
was no longer retained at watchdog receipt time. Identical config/systems/graph
establish watchdog input reuse without claiming a new output-path inspection.
Full source/output paths and pinned OS/nixpkgs identities are in I2 evidence.

## GitHub CI at `cd5f2c65`

Exact reviewed/publishedcd5 push attempt1 runs registered with durable
executionOwner runtime-ci /driver direct-ci and exact source digests. No native
model CI watcher, manual trigger or job rerun. One registration acknowledgment
was unconfirmed; same-ID status/unchanged start resolved it, no duplicate observer.

| Workflow | Run /attempt | Monitor operation | Result |
| --- | --- | --- | --- |
| CI228803702 | 46230309922 /1 | `84becf4d-110c-4dc5-a49e-0f672155fd8e` | Failed; exact runtime terminalfailure |
| API234996228 | 46230309914 /1 | `f9ac7f72-661f-4f0a-8d2d-c3b5c8d9e960` | Passed |
| libnodectld247475646 | 46230309848 /1 | `775dc47c-6741-48fc-a2a2-12bd7603c8d5` | Passed |
| RuboCop229534945 | 46230309853 /1 | `e1fd8422-031f-45ec-a4fc-8091879cf770` | Passed |
| i18n307073542 | 46230309866 /1 | `15de8544-1f5f-4972-9482-373b19d29b22` | Passed |

[Current grouped CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/46230309922/attempts/1).
Raw initial inventory `/tmp/node21-i2-cd5-push-workflows.json`. Prior published
2eb CI46196000137/a1 remains FAILED: one job141137215705, groupedwatchdog16PASS
then recoverybeforeSuite abort on precise already-unlockedAPI response. Retained
rawlogs/artifact15295714572 and sanitized cause are in I2 evidence. Otheroldruns
are terminal; only superseded active runs were cancelled after corrected
publication, never current-head/otherbranch workflows. No oldrun was blindly rerun.

The correction is solely fixture-local exactstatus1/firstline handling; wrong
status/unrelated/sameprefixerrors fail. Original readiness/profile ordering and
all22case assertions are unchanged. Extra synthetic stoppedfast reordering was
discarded unpublished. Current source was reviewed after clean rebase onto new
default: upstream32ad nodefixture is irrelevant to these two NixOSguests;
e1ec localAPIservice ordering changes relevant compiledservices inputs but
introduces no ordering cycle or weakened application readiness, per review.

Next: I2 diagnoses exact cd5 groupedCI failure from bounded failedjob/log/artifact
evidence (assignmenta605fef5...). No source/check/rerun released yet; no blind
rerun. All other current workflows pass. If a concrete failure
arrives, retained I2 diagnoses its logs before a fix/rerun. On groupedCI pass, refresh
final branch/default proof and report verification readiness; no extra local
productspec or longVM confidence run is needed. Integration still requires
explicit user approval for vpsfreecz/vpsadmin master. Deployment and session
lifecycle remain unauthorized, session active/open.

## Records and documentation

[Plan](plan.md), [implementation plan](implementation-plan.md), [design](design.md),
[review packet](i2-review-packet.md), [I1 evidence](i1-evidence.md), [I2 evidence](i2-evidence.md).
[Incident findings](investigation.md), [logs](log-evidence.md), [source](source-evidence.md),
[upstream](bunny-upstream.md), [recommendation](solution.md), [feasibility](watchdog-plan-evidence.md).
Maintained operator contract: vpsadmin `docs/operations/nodectld.md`, reachable
from its README/docs index; transaction failure/rollback warning preserved.
Reusable setup lesson: `notes/vpsadmin/2026-11-28-gem-metadata-and-private-bundles.md`.
Initial tracking commit `05c786ebf`; current records follow normal checkpoint
cadence without per-result tracking commits. Portal manifest remains registered.

Stable portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/

## Retained refreshed final review

- Assigned reviewer0 with saved Sol/xhigh/read_only/thread
  01a2230a-e71e-79c1-946c-7ee181f77c7c, roster37 eligible/ready/independent;
  message0ff0c8b5-78bd-41de-95a0-1aeef633c892, actualturn
  01a225ce-1322-72e3-8b96-629af7f0c71b. No settings overrides/subagents.
- FINAL after all intended changes committed and quickpassed, before newhead
  publication/longCI. OverallHIGH; affected General/Scope/Risk lanes inspect
  precise groupedfixture signingguard +newservicesVM context and complete
  refreshed range/history/migrations/dependency equivalence. Unchanged
  Architecture/production conclusions reused from prior reports. Relevant
  upstream baseline behavior precludes assuming purely mechanical reviewreuse.
- Saved role prohibits filewrites: return full report viareport_to_lead for
  lead persistence as final-review-refresh.md. No source/tests by reviewer.
  Source/publication remain held pending findings/disposition.

### Refreshed review accepted / publication completed

Full returned reviewer0 report persisted verbatim as
[final-review-refresh.md](final-review-refresh.md). Saved Sol/xhigh/read_only
identity verified; General/Scope/Risk FINAL at e1ec..cd5, no findings. Reviewer
independently recomputed identical featurediff/patchIDs/fulltree reconstruction,
complete two-commit history/no migrations/consolidatedstream and inspected new
APIservice ordering +precise fixture guard. Prior unchanged Architecture/source
conclusions reused; no current compiledruntimepass claimed.

Publication09d103ac... released: fresh mastere1ec/feature2eb/exactlocalcd5 guards,
normal SSH explicit2eblease feature-only push, remoteproof/comparison and one
newhead CIinventory; no new source/amend/rebase/test/CI rerun or default action.
Stop/report unexpectedref/default or uncertain mutation. Source remains frozen.
Current-head groupedCI is the remaining required verification; publication
completed exactly as released, API and all other current workflows pass.

### Current cd5 CI failure diagnosis

Runtime84becf4d terminalFAILURE for exact cd5/CI46230309922/a1. Source/Git
remain frozen; no merge/deploy/lifecycle. Lead verified same-session roster37
and assigned retainedI2 bounded current-package firstfailure/log/artifact
diagnosis a605fef5-afc4-4799-b488-9822c1f325cf. Need actual failedjobs/earliest
assertion and whether previous guard worked before new failure; no assumed
recurrence, speculative fixes or newVM/check. Preserve rawlogs locally and
report sanitizedevidence; smallestfaithful followup after cause/discriminator.

- First cd5CI discriminator: ONEactualfailedjob141244418354, selectedtests
  ongh-runner1; steps8/10 samefailure. ONLYunexpected groupedtest WEBUI:
  scriptsvps-admin-ops1990.71s/vps-user-ops1152.33s/vps-user-core613.37s failed,
  WEBUItotal12686.14s. Watchdog is NOTreported failed in outerlog; owner confirming
  exactguard/22case reachability separately before any acceptance claim.
  Relevantartifact15317202478~5.9MB; bounded WEBUIfailureentries retrieval, raw
  `/tmp/node21-i2-cd5-ci-job141244418354.log`. No source/check/rerun released.

### Current-head grouped watchdog proof accepted

I2 sameartifact confirms exactcd5 grouped recovery6PASS304.89s thenwatchdog16
PASS600.20s, sameguests/API; fixture1097.92s/test-result expected_success.
Bothroles realrecovery47.63/44.0s and ALL22assertions pass; precise repeated
unlockguard/reachability succeeded in recovery->watchdog order. Prior2ebCI
failure is resolved by actualnewhead evidence, retained historicalFAILED.
EmittedCIconfigdd4zgbzijav6l6xds3smm54ial210ygz/deriverffsbil5d822gz71ldlwl0kgyh3v1mcgd;
completeCIconfigJSON/graph absent, no unsupported inputidentityreuse claim.
Rawwatchdog proof runner37145..37196 retained by I2.

Only remaining selectedfixturefailure is WEBUI. Adminops outertimeout1793.49s
while6/6browsertest started, no completed Playwright error/trace. Useropsclone/
swap/delete locator.click15s timeout AFTERclick waiting schedulednavigation,
helperdeleteStoppedVps532/spec75. Usercorelistactions same AFTERclick navigation
timeout, restarthelper650/spec110. Controls existed/enabled. Allotherselected
tests pass. RawWEBUI `/tmp/node21-i2-cd5-ci-webui/test-runner.log`26988..27748;
artifact15317202478 relevantentries only. I2 continuing bounded retainedlog
discriminator of common synchronous API/navigation delay; firstadmin rootcause
unknown. Source/Git frozen, no newtest/sourcefix/retry authorized.

### WEBUI diagnosis bounded stop / missing trace route

I2 classification: genuine WebUI/navigation failures, relationtofeature
UNDETERMINED; cannot waive overallCI or claimpreexisting/unrelated. WebUI/API/
Playwright/helper source equalsbase, but that doesn't exclude nodedaemon effects.
Retainednode2 five startup NaNJSON::GeneratorError (NodeStatus#to_json before
publish_drop, unchangedsource) then eventualrunning; node1/node2 MySQL2013/2006
disconnects at later times. No contemporaneous API/AMQP error correlates actual
delete/restart browserrequests. These are competing backend symptoms, notcausation.

Firstadmin1800s outertimeout lacks finalPlaywrighterror/trace/requesttiming;
artifact15317202478 has ZEROtrace.zip/screenshot/errorcontext exports. Later
clicks completedthenwaitednavigation15s. FullCIinputgraphabsent. No additional
retainedlog expansion justified, no speculative API/CPU/NodeStatus/Bunny patch.

Architect0 boundeddesign c85383e7... investigates existing trace/errorcontext
copy-on-timeout/native#script route, smallest faithful3failedWEBUIchecks only
if needed. Verify artifactretention/paths before anyexpensive run; no newgeneral
framework/timeouts/fullcampaign/watchdogrepeat or productionaccess. Briefowner
architect0, source/check preparation/execution remainsI2; I2 parked56694fae...
at missingdiagnosticroute, no work/mutation/newtest until settledbrief/release.
OverallCIblocked; feature-specificcurrent22PASS accepted, relationnotwaived.

- Capturedesign checkpoint: existing run_playwright emits browserartifactpaths
  only after nonzero process exit; outercommandtimeout bypasses that branch.
  Existing after-script hook runs for ordinarytimeout but exports no browserfiles;
  CI upload includes only *.log/*.txt. Pinnedrunner has pull_file/share primitives,
  no proven flag-only route; files must leave temporaryshare before teardown.
  Architect finishing only timeout/teardown/extension-loading discriminator then
  smallest capturegap/brief, no code/check/VM or duplicate diagnosis. I2parked.

### Diagnostic capture package released

Architect established no sufficient flag-only route: pinned guest shell timeout
occurs at outerbudget-minus~7s thenTERM/KILL2s, explaining1793.49s and no assured
Playwright finalization. After-script ordinaryfailure hook precedes teardown;
default destroys shared-dir, no-destructive retains as backup. Nativebrace
selection supported but scripts shuffled/sharedVM, no guaranteedoriginalorder.

Lead releasec89c3a74... lets I2 proceed once settleddesign is recorded, samepackage
exclusive helper/exporthook/index window; architectsync790c7e75.... Existing
run_playwright+after-script export ONLY, guestshared output/live timing and
nativeglobaltimeout reserve below unchangedouterlimit, durablestate copy before
teardown. No CIworkflow/generalrunner/product/API changes, retry/budgetincrease,
backendreset or framework. Rawtrace local/untracked, no sensitivepayloadreport.

Prove actual syntheticbrowser native-timeout nonzero+readabletrace/errorcontext/
livetiming retained after teardown BEFORE expensive3WEBUIrun; explicit shell/
outertimeout limits, preserve originalexit/failure. FreshLuna owns uncertain
quickruntime as required; no VM/fullcampaign until leadacceptance. One separate
logical capturecommit (sharedtestdiagnostics purpose), cleanquickpassed+normal
hooks then retainedaffectedFINALreview; no push yet. If smallroute notpossible,
stop/report rather than extendframework. Exact3script command/inputs/stopbrief
prepared byowner; runtime causalrelation stillunknown/currentCI remainsred.

- Settled design.md section `Bounded WebUI diagnostic capture (current verification
  brief)` read/accepted; satisfies conditionalreleasec89c3a74. EXACTpaths:
  tests/suite/webui.nix helper +tests/runner/extensions/after_test_script_run.rb.
  Singleoptin VPSADMIN_WEBUI_DIAGNOSTICS=1, absentpreservesnormalbehavior; native
  traceon/globaltimeoutouterminus60s (1740/3540/2640s), unchangedouter1800/3600/2700,
  shared per-script output/rawtiming then30s durablecopy beforeteardown.
- Real browser assertion/nativeglobaltimeout finalizedreadabletrace +actual
  TERM/KILL survivinghostraw/incompletemarker/collectorafterteardown proof
  required before affectedreview/longrun. Preserveprimaryfailure/no retry and
  no sensitivedata summaries. Existing hostbrowser sufficient, no VMbuild yet.
- After committedquickpass/review: onlynative3scriptbraceunion (validate exact
  metadata), onejob/no-destructive localdiagnostic; shuffledsharedstate not
  originalCIorder. Browsermaxima135min+startup, NOTshortcheck estimate; first
  usefulfailure or35min withoutdiscriminator reassessment/stop boundary, no
  automatic retry/fullcampaign/watchdogrepeat. Missingcapture/inputmismatch/
  unexpectedkernel/prereqfailure immediate stop, exactownedprocess/reconcile
  cleanup/no globalkill or sessionlifecycle. Source/checkexecution nowI2; no
  extra lead/architect investigation needed absent concrete gap.

- I2 capturefirstsource: exactlytwoassignedpaths ~75+/5-, optinonly, existing
  invocation absentenv preserved; output/nativeglobaltimeout/sharedsentinel/
  durable30s export+hashinventory and primaryfailure preservation implemented.
  Lead targeted two-filediff sample fits releasedscope; realtimeoutartifact
  behavior remains required acceptance, not established by source inspection.
  FreshLuna oneactualbrowserbatch assertion/nativeglobaltimeout/outerTERM-KILL/
  success/exportfailure prepares hostfiles-survive-teardown proof. No longrun/
  VM/build, productsource or CIworkflow change. Initial Nixquote/formatter issues
  corrected beforebrowserruntime; no evidence of productfault from setup.

- Realbrowserpreflight50608exit0/~19s/alljoined source/hookcopy verified,
  BUT artifactpayload fails strictfinalizednative-timeoutcriterion: assertion/
  success have readableZIP, nativeglobaltimeout1 has rawparseable.network/.trace/
  resources/screenshot,noZIP/context; outerTERM124 same. Allsurvivecollector+
  syntheticshareteardown; exportfailurepreservesprimaryresult. No completeZIP
  guarantee from60sreserve. Sourceheldbeforecommit, no longrun.
- Architectd524e49a... settles reducedhonestcontract: usefulactualnative raw
  request/actiontimings plus explicitINCOMPLETE can meet missingevidencepurpose
  without speculativecapturelayers, provided actualsafe timing/categorystructure
  validated. Distinguish exportcopycompleteness from tracecompleteness.
- Existingouterpreflight terminatedatTERM, notKILL; I2steer1c1c733e... requires
  onlymissing ownedignoredTERM/forcedKILL2s synthetic +actualcollectorhostraw
  survival/allchildrenreconciled, afterdesignsettled. No repeatedpassingbrowser
  cases/productVM/framework; manifestonlyrefinement within2assignedpaths.

- Architect settled reducedcontractdesign and directI2brief264f9cb0...: actual
  parseableraw request/actiontiming sufficient, explicitlyINCOMPLETE; native
  status1/noZIP never green/finalized/contextpromise. Separateprocessresult/
  tracecompleteness/exportcopycompleteness. Actualexisting network UTC/monotonic/
  phase/status andlinked5before/4after records satisfy usefulcoverage; finite
  timing/linkage/safecountvalidation fromexistingfiles, no browserrepeat.
- I2 conditionalexecutionunblocked for manifest-onlyrefinement plus exactone
  missing forcedKILL proof, originalauthorized ownedTERM-ignoringgroup/2s grace/
  actualcollector/shareteardown/processreconciliation. Prior assertion/success
  finalized+native/TERMraw evidence reused. No newlayer/productpatch/VM or
  timeoutincrease; committedquickpass+affectedreview beforelongrun.

- SYNTHETICeffectsfence: existingaudit found nativeglobal/outerTERM share dirs
  recreated aftersyntheticremove; initialRuby/tool/preflight exit doesNOTprove
  browserdescendantquiescence. Durablecopiedfinite timings retained, but prior
  allchildrenclaim withdrawn/qualified. No newbrowser/forcedKILLcase/commit/
  longrun until exactoriginaleffects settled. Not a product/VM conclusion.
- I2a8c9ec78... owns bounded exactsyntheticroot PID/startticks/argv/profile/group
  ownership proof and nativeinterruption ONLY verifiedownedsurvivors (ordinary
  TERM/2s then exactremainingKILL afterfreshidentity), no unrelated/globalkill
  or directorydeletion/sessionlifecycle. Unknownownership staysfenced. Account
  allcells/toolsessions/browserdescendants, preserveartifacts and immutableold
  receipt with correction. Then smallesttemporaryharness reapingfix +single
  missingforcedKILLproof, no product/generalrunner/sourceexpansion orrepeatbatch.

- Effectreadback: no livecmdline references exactsyntheticroot; no knownowned
  activePID/no signalsneeded. Latefiles appeared earlier; original detached
  browserPIDs unrecorded, so historicalall-descendants claim remains LIMIT.
  No expanded processscan/broadcleanup justified. a8c9ec78dispatch failed
  sessionchangingrefusal; superseded by deliveredcurrent54b1c26e... disposition.
- Onefresh explicitlytrackedtiny TERM-ignoringgroup forcedKILL2s proof proceeds
  using previousactualbrowserraw, not anotherbrowsercase. RecordPID/startticks/
  group, supervisorjoins/reapschildren andallcells, actualcollector/shareteardown
  hostfinite/incompleteevidence. Preserve prioraccountinglimit honestly.
  Then manifestonlyrefinement/quick/normalhookcapturecommit, no longrun/push yet.

- MissingforcedKILL preflight PASS2.34s, no browserrepeat: freshroot
  `/tmp/node21-webui-capture-forced-kill`, leader2869716/start257014500,
  child2869738/start257014505, exactgroup2869716/argvSHA recorded. BothTERMignored,
  freshidentity/KILLafter2.00118s; supervisor/subreaper joined bothSIGKILL,
  identities+groupabsent. No knownnewremainingeffects/allnewworkjoined.
- Actualcollector retained6files/hashinventory afterfreshshareteardown; finite
 1network/4linkedactions/1unfinished, copy_complete true SEPARATEtraceINCOMPLETE,
 primaryfailure137 preserved. Receipt `/tmp/node21-webui-capture-forced-kill/receipt.json`,
 log `/tmp/node21-webui-capture-forced-kill.log`. Originaluntrackedbrowserbatch
 detachedPIDlimit/latecontextrecreation preserved, no newscan/cleanup there.
- Capturemanifestrefinement separates nativeprocessstatus/error, ZIPpresence
 unverified vs INCOMPLETE and copycompleteness. Priorpassingrealbrowsercase
 evidence reused and safe finite schema/linkagevalidation complete. I2 final
 quick/renderedinputreceipt/standalone normalhookcommit inprogress. Longrun/
 push/CIquery held pending committedpacket+retainedaffectedFINALreview.

- Standalonecapturecommit03351110d64eeb4d43bc802ad5cf9ef69e19072f directlyatop
 reviewedcd5, exactly2assignedfiles76+/5-, cleanproject/index, testedsourcehashes
 preserved. Existing2featurecommits untouched; separate diagnosticpurposethird
 commit intentional, no migrations/pins/productbehavior. Normalhooks+commitmsg
 allPASSsession77452/no warnings/bypass, `/tmp/node21-webui-capture-commit.log`.
- FreshLuna one readonlyactualWebUI Nixrender/graph/exact3selectorunionpreflight
 beingprepared/ownedI2; no guestVM/build/producttests. Finalcommittedpacket
 pendingbeforeleadretainedaffectedFINALreview. No push/CI/longrun released.

### Capture final preflight accepted / affected final review active

I2finalpacket readyat03351110, 2files76+/5-/3coherentcommits28paths, clean
normalhooks77452/finalstyle22726PASS. FreshLuna readonlypreflight73838terminal
PASS/alljoined: actual3renderedRubycompile/budgets/sentinel +native3exactpaths/
braceunion EXACT3/noother selected. New configvdal9vy79l1vj9dmkhx6zqyidaxgfd1w,
deriverq90jfl20qh2a45mbhrxqvn4m498lgn1n, source00w1m52m6mzi9n9bqdyc7p9ni55a21jy. Full7576pathgraph
`/tmp/node21-webui-capture-derivation-inputs.txt`, SHA
aed3e4d6b3aeb3e165268edf8bcafbcef48b95f78f041b4bf492af86bf49d12a;
compactinputs `/tmp/node21-webui-capture-inputs.json`. No oldcompiledidentityclaim.

Retainedreviewer0 verifiedroster37/eligible/ready/read_only/Sol-xhigh/thread
01a2230a-e71e-79c1-946c-7ee181f77c7c; assignedefd133c9... actualturn
01a22816-8dad-7241-ab08-9135023acf26. FINALaffected allfourlanes because new
sharedhelper/exporthook logic; reuse priorunchangedproductionconclusions.
Wholecurrentrangee1ec..033/history/migrations/3purposes included. No settings
overrides/subagents/tests/writes. Read-onlyreviewer returnsfullreport forlead
persistence as final-review-webui-capture.md. No longrun/pushreleased.

Prepared diagnostic command3exactnativeWEBUIscripts/shuffle/sharedVM/fresh
state+log/no-destructive/pipefailtee,135minmax+startup andfirstcapture/35min
checkpoint retained. Current033productblobs equalacceptedcd5watchdog22PASS;
WEBUIcause remainsundetermined and oldtracePIDlimit qualified.

### Capture final review accepted / documentation advisory fixed

Full reviewer0 report saved verbatim as
[final-review-webui-capture.md](final-review-webui-capture.md), completee1ec..033
three-commit28pathrange, allfourlanes. NOBlocking/Important, oneAdvisoryGeneral
 tests/README.md durableoptin/retention/privacyusage. Code/rawtiming/status/export
 contract accepted; originalharnessPIDlimit retained, no currentruntimeproof
 implied. Origin/master426c87cabd524bb37f37d9f2aa80b1eb35fcd601 advanced;
 diagnostic purpose intentionallystays reviewedcd5+capture, no rebase now.

Lead read/applyvpsfree-user-facing-writing+humanizer-en and supplied precise
READMEprose8a7ccba5...; I2 insertedverbatim. Advisory direct narrowfix under
review9, no reviewerrepeat. Amendedcapturehead
ef5f769a017025898f4be8a28898b9728a7b56c0 atopcd5, ONLYREADME18insertions
versus033; bothdiagnosticcodeblobsexact, original2featurecommits untouched.
Normalhooks66599exit0/allPASS/no warnings/bypass, cleanproject/index; three
purposes/capture3files94+/5-, no migration/pins/productchange. No repeated
synthetic/browser/selector/productspec.

Finalhead source/config/fullgraph binding only pending; I2 freshwatchercapability
notavailable/currenttoolinventorysearched and no uncertainlaunch. Monitor skill
visibleparentfallback executes readonlyNix ONCE/minimalboundedwait, no lineup
substitution or duplicate. No VM/longrun/push released pending compactexact
input/guardedcommandreceipt. Capture rawartifacts remainlocal/untracked.

### Diagnostic runtime RELEASED on ef5

Lead directlychecked033..ef5 README-only18lines suppliedprose, codeblobsequal
reviewedcapture, cleanhead/normalhooks66599PASS. AdvisoryGeneralclosed under
review9; reportoriginal033 preserved. FreshNixbindingparentfallback1466exit0/
alljoined, no duplicatewatcher or browser/selectorrepeat. New exact source
h4z45c3q6q9indfn0q8ds1sfgpykmsrd, configldirm5mi9nskvrhlvh2yak6hhmwv51yf,
deriverfyf3aqspkcqawcdnw9y4r27b7xqkg9q4;7576pathgraph
`/tmp/node21-webui-capture-doc-derivation-inputs.txt`,SHA
0d0fcb251705988b23e75f54e20e6ab0395a099c71fce209e64cea9b5a3baa83,
compactdoc-inputs.json binds3systems/unchanged3scripthashes+flake. No oldcompiled
identityreuse. Original-root exporterSHA
c1d89d33a9231b23f0a4d31a2e211c3e2db68b8f33f0e8d0ef67eb89aad1ac36 frozen.

Operation4fea516f-9592-4970-8cb7-61b8ba6616cc nativeack/launchreceipt running,
thread01a22821-c631-7d22-bfc0-4da70cb112a6, turn
01a22821-ce75-7973-b043-24bba3bddfbf. Freshinstalledfk7yl/catalog4ae58 utility
Luna/low/max1/fullaccess matchingTOMLdw_318b...danger-full-access/never verified.
Exactprepared guardedbash-c optin/pipeline+tee command, canonicalprojectcwd,
fresh `/tmp/node21-webui-diagnostic-ef5f769a0[.log]`, onlybraceunion3scripts,
 jobs1/no-destructive/-f, SHUFFLEDsharedVMorder. No otherCI/nativewatcher/run.

Firstusefulcapturedfailure or35minwithoutdiscriminator escalation retained;
35min is reassessment NOTautomaticfailure/kill. Watcherboundedinternal-log
observations owns exactsource, recordsPIDs/startticks/group/argv/lock/inputs,
reports safeinventory/copycomplete/tracestate notrawsensitivepayload. Explicit
inputmismatch/missingcapture-sentinel/sharedprereq/unexpectedlocalkernel stop
permits only exactowned evaluatorSIGINT normalcleanup afteridentityproof.
Normalbrowserfailure remainsobserveduntilleaddecision. No globalkill/QEMU/
controller/manualdiskcleanup/sessionlifecycle. Rawcaptureincomplete limits and
originalsyntheticPIDlimit preserved; originalCIorder not reproduced.

I2 phase-syncc800ac03... retains boundeddiagnosis/effects capacity but no parallel
watch/sourceedit/Git/test/CIquery. Sourcefrozenef5 and oneoperation. No publication
or masterintegration/deploy/lifecycle authorized by this diagnosticrelease.

- Actualdiagnosticnative taskstarted16:27:13Z and exactguardedsourceattempt
  ONCE16:27:24Z verified in watcherturnhistory (notmerelyregistration). Watcher
  retains originalsource/nativecells; no rootlogpolling or duplicatecommand.

- Exactsource nativehandle62223/chunkf9d448 received16:27:54Z, stillrunning;
  initialoutputonly repository-source archive derivation, notkernel/guestbuild
  failure. Watcherownsprogress/escalation/terminaldelivery. No passclaimed.

### Diagnostic35min reassessment

Runtime4fea516f escalation at2160s/exec62223 active, no completed/usefulbrowser
failure/outcome, actualshuffle userops->adminops->usercore. NOTtestfailure and
not automatic135mincontinuation. Watcher retains exactsource/nativeobservation.
I2 b0788aa1... read-only~3min currentphase/browserstart/progress/capture-sentinel/
rawtimingcounts+budget check, no guestcommands/source/test/parallelwatch; safe
counts/categories only. Return currentdiscriminator or smallestboundedcontinue
milestone vs exactownedstoprecommendation. No signaluntilleaddecision unless
watcher's existingexplicitstopcondition, no duplicateinterruption. Sharedbackup
retained/no manualcleanup. Sourcefrozenef5; causalquestion remainsunknown.

- CheckpointI2boundedread~2min: actualfirstuseropsscript16:35:16Z, setupuntil
 16:51:03/browserstart16:51:04; at16:52:17browser74s old,3540nativebudget~3466sleft.
 Capturesentinelmounted/configldirm+systems exact, stdout/rawrecordsprogress
 through16:52:15:97network41before40after/no partialJSON. SafeinitialGET302
 21.781s mostlyserverwait21.715; laterGET3028.339 mostlywait8.330, clicks
 continue0.256/1.409/2.340s withonepending. Captureworks/progressnotoriginalcause.
- Authoritativeleadclock+shell16:52:54Z vs source16:27:24 =>~25.5min, so runtime
 reported2160s/35min checkpointelapsed is not reliablewalltime. Preserve distinction
 without unrelatedruntimeaudit. Setupcostexplains currentbrowseronly~2min.
- Boundedcontinuationc9ac999d... until17:03UTC ORfirsttargetfailure/usefulevidence.
 Nativewatchersolecommand/logobservation; I2 timeddiagnosticcheckpoint after
 interruptiblewait(no pollingwhilewaiting), thenoneboundedhostrawaction/request
 timing read~3min. Reassess targetreachability/progress/stop vsbriefcompletion;
 no automatic135minrun/newtest/guestquery/sourceedit. If no targetdiscriminator
 andnotnearcompletion, stoprecommendation preferred to openwait.

### Bounded diagnostic deadline reached / exact stop released

At17:03:31Z I2singlecheckpoint: firstuseropsscriptstill[1/2], browserelapsed
~748s/notnearcompletion, native~2792sleft. Capturelatest17:03:28,213before/213after/
956network/zero partialJSON, progressreal; targetdeleteaction0/restartaction0.
Recentclick1.274/5.059s/expect0.342; GET200~0.236–0.256s mostlyserverwait.
No targetfailure/causeanswer, no automaticfurtherextension.

Leadstop5b5357be... AUTHORIZES I2one ordinarySIGINT exactverifiedowned evaluator
for operation4fea516f/exec62223 afterPIDstartticks/argv/group/state-lock/config
proof, parentretains nativewait/result. Nativewatcher soleoutcomeobserver, no
monitorcancel/duplicatecommand. No globalKILL/controller/disklockdelete/lifecycle.
Normalcleanup andallprocess/lockeffects mustreconcile; retained--no-destructive
share/disks/rawpreserved. Cancellationmay skipcollector: afterquiescence ONLY
boundedcopy ownedsharedcapture->durablestateauthorized, no delete or guestquery.

This is plannedbudgetinterruption, nottestassertion/productfailure. Markrest
coverageunrun, input/artifact/incomplete/processexit truth. Immediate mutation
receipt theneffects/inventory; onebounded<=5minsafe tracepatternassessment,
no newruns/fullcampaign/framework. OverallCIstillredWebUIcausalunknown.

- I2STOPmutation: ONE SIGINT onlyevaluator3146807/start257185359 afterfresh
  argv/config/deriver/3systems/state.lock mapping; parent3115259/start257164050
  ownslock, root3115251/start257164045/tee3115260 retained nativewait. Ownedgroup
 3115251, all3QEMU+6virtiofsd identitiesrecordedbeforeSIGINT. Receipt
 `/tmp/node21-webui-diagnostic-ef5f769a0-stop.json`. Pinnedensure764..781 handles
 normalgueststop; no-destructive retains share/disks. No global/group/QEMU/nix/
 controller signal/deletion.
- Native4fea516f TERMINALfailedexit1/source62223joined, reporterelapsed2151s/
 runner2150.97s. This follows authorizedbudgetinterruption, NOTnewproduct/test
 assertioncausality. Runnerlabelsall3scriptsunexpectedfailure, but admin/core
 not independentlyexecuted and firstuseropsscriptinterrupted; preserveunrun
 coveragehonestly. I2guest/process/lock+partialartifactreceipt pending before
 finaleffectsacceptance, boundedexistingcaptureassessment remains.

- Effectsquiescent17:07:30UTC: all13recordedroot/runner/eval/tee/3QEMU/6virtiofsd
 identitiesabsent/exactlocknoholder; nativeguestTERM/exit0 node117:06:43/node2
 17:06:45/services17:06:48. No destroy(no-destructive), shared/disksretained.
 Resultunexpected_failure fromInterrupt/MachineShellClosed is budgetstop
 semantics, notassertion/productfailure. Source62223terminalreceipt received.
- Cancellationinterruptednormalexport: originalinventorycopy_completefalse/0files
 preserved,766sharedfilessurvived. Authorizedpostquiescence exactreviewedcollector
 COPY into nonoverwritingstate/quiescent-export/webui-diagnostics/vps-user-ops,
 allfilehashesverified; no guest/controller/extrasignal/delete/sourcechange.
 Originalrawbackupandpartialinventoryretained; no finalizedtraceclaim.
- Actualef5config/scripts/3systems/deriver matchpreparedmanifest/graphSHA0d0fcb...baa83.
 I2one<=5minsafe timinganalysis inprogress, no followuprun/sourcefix released;
 firstscriptinterrupted/other2UNRUN. OverallCIWebUIcause remainsundetermined.

### Limited diagnostic final receipt accepted / execution parked

One evaluatorSIGINT17:06:39.281UTC followed normalguestexit0/final17:06:48;
ALL13 recordedidentities/group3115251 absent and exactlockunheld. Native62223
terminalexit1/allcellsjoined, utilityterminated/durableterminaldelivered.
Effects `/tmp/node21-webui-diagnostic-ef5f769a0-effects.json`, stopidentityreceipt
`/tmp/node21-webui-diagnostic-ef5f769a0-stop.json`. No secondsignal/controller/
delete/monitorcancel; --no-destructive share/disksretained, no sessionlifecycle.

Originalcancelledcollectorinventoryfalse/0files retained. Authorizedpostquiet
copy viaACTUALreviewedcollector toownedstate/quiescent-export/webui-diagnostics/
vps-user-ops preserved766files/45,531,709bytes, ALLhashverified. InventorySHA
2543be364a7c1f0d0741f7014536d93544aa222cb0b433e78b9460f43ee9adc5,
copy_complete true separateINCOMPLETEraw/noZIP. Actualsourceconfigldirm/deriver
fyf3/scripts/3systems andgraph0d0fcb...baa83 matchprepared input. No oldsystem
identityclaim or finalizedtracepromise. Sharedbackup untouched.

ONE<=5minsafeanalysis finished17:10:05UTC, captured16:51:25..17:06:42:
283before/283after/1451network/zero partialJSON;14clicks p50 1.734s/p95 6.865s/
max8.031s;37navigation p50 3.885s/max22.843s;1303knownrequestwait p50 6.53ms/
p95 418.59ms/max21.715s. SafeGET200/304/302,POST302, oneunknownGET(-1) not
provedHTTPfailure. Originaldelete/restartactions0; firstbrowser[1/2] interrupted,
no completedscript/nativebrowserexit; adminops/usercoreUNRUN. Resultunexpected
failure is BUDGETinterrupt/MachineShellClosed, notindependentassertion/product
failure. Rawfinalanalysis `/tmp/node21-webui-diagnostic-ef5f769a0-final-analysis.json`.

Supported: realsharedcapture/rawrequest-actiontimings/postquietexport work,
occasionalserverwait visible. Unsupported: originalCIcause/reproduction/
unrelatedness/green-subset or completedtargetcoverage. All evidenceaccepted
within scope; no furtherlogexpansion, sourcefix, runtimeextension/retry/
fullcampaign planned. I2finalpacketappends limitedreceipt thenparked. Current
feature-specificproofgood/overallCIunresolved; no readiness/merge/deployclaim.
