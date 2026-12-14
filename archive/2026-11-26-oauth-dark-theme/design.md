# OAuth theme and declarative branding implementation brief

## Reconcile and integrate the remaining feature branches

**vpsAdmin rebase ready for owner0.** Rebase the reviewed 23-commit range
`676df07d..922a1a57` onto canonical `master 1f90d449` in an isolated
session checkout. Save the original range and deployed `472943ff` as
recovery refs. Keep the primary preview checkout, its current local branch,
ignored files and runtime override intact. Use a separate preparation ref
and capture the old/new ranges before any leased feature publication.

| Upstream owner | Reconciliation |
| --- | --- |
| `528dba35` PHP-FPM | Keep the structured pool/session settings and the upstream `webui-protocol` fixture. Exercise the PHP auth/callback and wire paths with them. |
| `1fe3b39d` node packaging | Retain master's overlay and its three-bundle isolation assertions. Owner0's evaluation at `1f90d449` preserves all three stock locks on OS `d1ef52fb` (26.05) and aligns the three gem versions and all local exact requirements on OS `9f346619` with nixpkgs `66c57d83` (26.11). This settles omission of superseded `214b30b2` from the replay. The binary derivations differ from the earlier tested builds. After final review, exercise the composed `nodectl --help` and `nodectld --help` and run the stock materialized isolation and watchdog checks on the final inputs. |
| `9c21bbc8` gem refresh | Keep bigdecimal 4.1.4, reline 0.8.0, its io-console requirement and matching hashes. Compose those changes with the published HaveAPI 0.33.0 adoption in `packages/{api,client,download-mounter}/{Gemfile.lock,gemset.nix}`. Preserve the three upstream node lock/gemset pairs verbatim. Compare effective package records against both parents to catch version regressions or unrelated resolver changes. |
| `1f90d449` porting guide | Retain upstream `PORTING.md` and its index link alongside the feature's authentication and console documentation. |

Preserve the accepted OAuth return and forced-reset Cancel, PHP appearance,
configured branding, console protocol, UI fixtures, official Ruby/PHP/JS
release bytes and generator/exporter pins. Reuse earlier full-history review
and exact `922a1a57` evidence as precursor evidence: 13 focused API/profile
specs, packaged Ruby/PHP/JS, and all 34 selected native cases. Verify the
reconciled package and behavior on the new head. Check the final range and
migrations, selective CI decision and exact completed cases, including
packaged `services-up`, PHP wire/auth and the affected node package checks.
Run quick checks before independent review and long checks after it.
Preserve hooks. The user authorized the vpsAdmin default merge after
verification. Lead owns that release and its short claim.

**React/BFF can qualify independently.** `ecc8a589..7d5866a2` is exactly
two commits and current `main` is their direct ancestor. Keep that SHA
and the existing feature PR. Recheck its base, head, required CI, reviews
and the deployed/fixture evidence for the same C revision. The two apps
already share the reviewed console and OAuth interfaces. A merge to C
does not require another rebase or a preview restart at this baseline.

**Final C evidence, owner1.** The recorded exact revision passed four
hosted workflows and a 66-case local browser batch. The 26.11 preview also
verified the real React OAuth return/logout, and the isolated console case
used the actual router with synthetic feed. Preserve the distinction
between that fixture and a live guest console. Verify the exact PR head/base
and check conclusions, then attach those receipts to the final comparison.
Re-run a focused check only for an uncovered input or a changed target.
The commit imports the published SDK and needs no additional API schema
or SDK release. Named check results for an older revision only apply to
that revision. [React CI](php-controls-console-20261212/react-console-push-ci.json)
· [Browser batch](php-controls-console-20261212/react-console-postreview/browser-result.json)
· [26.11 OAuth receipt](preview-26.11-verification-20261213/react/result.json)

**Site configuration, owner2.** In an isolated checkout of
`master 4ec75825`, transplant the seven source, asset and documentation
paths of `15112fab` from the old `c934b172..b05bf22f` range. Keep
`common/api.nix`'s light/dark site PNG selections, both PNGs and the
independently selected sharp reverse SVG for development. Compare their
blobs and generated file references with the reviewed originals. Preserve
master's newer OS, confctl, node health, RabbitMQ, web host tag and site
changes. Site lock conflicts must be resolved from the new master.

After review and feature publication of exact B and C, generate one final
commit per input role in the site's Nix shell. Run
`confctl inputs channel set --commit vpsadmin vpsadmin <reviewed-B>`
and `confctl inputs channel set --commit vpsadmin-webui vpsadmin-webui 7d5866a24e15d63e01f216edc7326cbb277ecb9f`.
Generate from master's `vpsadminServices=1fe3b39d` and
`vpsadminWebui=ae58f7f3`; discard the old intermediate pin commits.
Verify final revs, NARs, URLs, generated changelogs and the lock graph.
C follows `vpsadminServices`, B follows `nixpkgsStable` and
`vpsadminosStaging`. Check any transitive differences against those
two selections. Keep the separate site staging and production B pins
and the upstream OS channel selections as found. E can prepare the logo
transplant while B is under review.

**Site verification and deployment boundary.** Check the final effective
`cz.vpsfree/vpsadmin/int.api1` and `int.api2` API logo copies, generated
deployment JSON and stock released HaveAPI. Check the actual PHP WebUI
service's structured FPM/session settings and package, and the effective
`int.vpsadmin-webui1` React/BFF closures, bootstrap CSP hash and API/auth
origins. Retain the current proxy routing/headers. Compare effective
settings against the new default to identify any additional changed
service. Run the normal **build-only** confctl checks on the two API
module importers and the React host for the final graph. Scope additional
builds to actual changed module consumers/effective settings. Use existing
store outputs when their exact graph matches; retain per-target results.

**26.11 PHP-FPM check, owner2.** B `28a89129` has the same PHP-FPM module
and protocol-fixture blobs as upstream `528dba35` (`79350cb9` and
`d9521d1c`). Its existing evaluation shows the structured timezone, error
mask and `session.save_path=/var/lib/webui-protocol-sessions` on
`66c57d83`. The ordinary wire test covers the actual application and
Composer update on its stock PHP input.
[Final B evaluation](vpsadmin-integration-20261213/php-fpm-rebased-eval.json)

Use the final E evaluation for `int.webui1`, `int.webui2` and
`int.webui-dev` to compare each generated unit's PHP binary, main INI,
pool configuration and ordered `PHP_INI_SCAN_DIR` with the corresponding
upstream native result. Compare the structured protocol fixture to its own
native result using the same execution inputs. Identical tuples reuse that
proof even when a host toplevel or packaged WebUI has a different identity.
For each distinct unmatched tuple, realize only the required small INI
outputs if necessary and run the selected `php-fpm -i` locally with its
actual `-c` INI and scan environment. Require clean startup stderr and
both modules enabled. Read extension directives in the order PHP reports
the INIs were parsed: session before Redis, once each. Check the effective
fixture save path in that same report. Site pools retain their existing
private configuration include, whose contents stay outside this check.
The three API/React system builds exercise other units. This FPM check
needs neither an additional system build nor a running PHP service.

Repository automation at `4ec75825` has a scheduled/manual daily lock
update workflow that pushes Git changes. The executable
`tools/deploy-infra.sh` separately copies and activates the `auto-update`
group. Upstream `78d856c6` now includes `int.vpsadmin-webui1`; the two API
and two primary PHP hosts also have that tag. Consequently a later regular
rollout can pick up these merged pins. Owner3 verified that the actual
`4ec75825` master push reached the repository's sole active webhook,
the vpsfbot notification hook. That push produced zero Actions runs,
GitHub Deployments or external checks/statuses. The receipt covers the
registered mechanisms and that event. External polling or schedules remain
unverified. Preserve the auto-update tag and limit this task to builds,
checks and the authorized Git integrations.
[Ancestry and automation receipt](integration-ancestry-automation-preflight.json)

**Integration order and preview recovery.** Lead may integrate C when
its existing evidence is reconciled, B after the refreshed review and
qualification, then E when both pins are on their verified defaults and
the configuration is qualified. Capture each exact base/head comparison
before its merge. Use an isolated target checkout and one short repository
claim for the fresh target check, ordinary hooked FF, canonical SSH push
and verification. Release before CI and tracking. A moved target returns
to its owner for re-evaluation outside the claim. Avoid changing a branch
checked out in a mounted preview path. Keep historical local refs/files
and the old rollback guards usable.

Record old/new ranges, final trees, official artifact hashes, independent
review and remote ancestry. Current deployed proof is B `472943ff` with
its HaveAPI preview override, C `7d5866a2` and E `b05bf22f`. B's stock
release adoption and the newer upstream packages are substantive changes
to that tuple. Record feature succession rather than claiming that a
nonancestor deployed B/E head was literally merged or the merged stock
is deployed. HaveAPI, workspace and provider feature heads are already
ancestors of their defaults. The original OS freeze and the 26.11 selector
are 19 and two commits behind staging `ecec859f`, respectively, each with
zero unique commits. Only vpsAdmin, React/BFF and site configuration remain
for default integration.

## Repair the failed HaveAPI 0.33.0 release check

**Source repair ready for lead release.** Tagged run
[`49162363275/1`](https://github.com/vpsfreecz/haveapi/actions/runs/49162363275/attempts/1)
selected `linkify-it` 6.1.1. The sole failed JavaScript assertion required
6.1.0. HaveAPI pins JSDoc 4.0.5 and its scoped `markdown-it` 15.0.3 and
`markdown-it-anchor` 10.0.0 overrides. The selected `markdown-it` declares
`linkify-it: ^6.1.0`, which admits both versions. The originating commit
`4dc0f7e1` and `clients/js/test/README.md` specify the two overrides and
the actual renderer's behavior. The root-level `require("linkify-it/package.json")`
also assumes npm hoisted the transitive dependency into reach of the test.

Remove **only the exact linkify-it assertion** at
`clients/js/test/compatibility/jsdoc_markdown.spec.cjs:20`. Keep both exact
override versions and their JSDoc module-resolution assertions. Keep the
real JSDoc renderer checks for repeated headings, explicit and bare URLs,
inline links, code, HTML and generated navigation. No manifest, dependency,
renderer, lock policy or workflow change is needed for the repair.

**Fast proof.** In an isolated checkout of the candidate, use the tagged
top-level Nix environment (Node 24) and a fresh `clients/js` install with
no pre-existing local lock or modules. Run the same preparation as the
release's JS step, `npm install --no-audit --no-fund`. Record
`npm ls jsdoc markdown-it markdown-it-anchor linkify-it` and the generated
local lock's digest, then run `npm run build` and
`npm run test:compatibility` against those exact dependencies. The prior
tag already supplies the failing control. Require success with the newly
resolved graph, including the actual renderer test. The captured lock can
replay that graph via `npm ci`. Keep it outside Git. A stale local 6.1.0
install alone does not qualify the correction.

**Conditional 0.33.0 recovery.** The user's explicit exception permits
replacing this tag if every official destination is clear. The original
annotated object `6da14c31aaa437d0c04af18894a9a1f14e604784` peels to
`3af1375bd14de5b1f5c49273c4a32849538b2696`. The correction is
`ce4ffa85fa147cd20d13b4d5e60ad6628f0445c0`, its direct child, with one
test-line deletion. Use this same commit for both branches and the new
annotated tag. Keep the 0.33.0 metadata and release notes. The 0.33.1
proposal is parked.

1. Owner3/lead establish release-wide absence immediately before replacement.
   Record exact-version checks for all five RubyGems packages, npm
   `haveapi-client`, PyPI `haveapi-client` (either file counts), the
   official PHP mirror tag, master snapshot/source attribution, and
   Packagist `haveapi/client`. Check authenticated GitHub draft/public
   Releases and assets, and the repository's tagged workflow runs and
   attempts. Reconcile all runs for this version, including pending
   approvals, artifact uploads and any publishing job. The original run
   skipped both upload and publication. Its result alone does not prove
   absence elsewhere. A published item, competing publisher or ambiguous
   destination blocks replacement until resolved. Retain the failed run
   receipt and original annotated object under a private local recovery
   ref outside `refs/tags/`; verify the raw and peeled OIDs.
2. With the correction reviewed, fast-forward `master` from `3af1375b`
   to `ce4ffa85` under the normal HaveAPI claim. Verify the fresh remote
   head and release the claim. Prepare a new annotated tag named
   `v0.33.0` pointing to `ce4ffa85` and record its raw OID. Recheck
   the supported branch and both old tag OIDs by SSH. Push two refspecs
   in one `git push --atomic` to the canonical SSH remote:
   `ce4ffa85fa147cd20d13b4d5e60ad6628f0445c0:refs/heads/haveapi-0.33`
   as a normal fast-forward and `<new-tag-object>:refs/tags/v0.33.0`
   with `--force-with-lease=refs/tags/v0.33.0:6da14c31aaa437d0c04af18894a9a1f14e604784`.
   Preserve hooks and ref protections. A stale lease or uncertain push
   calls for reading both remote refs before another action.
3. Verify both remote branches and the peeled tag at `ce4ffa85`, and the
   tag's raw OID at the newly recorded object. The workflow accepts tag
   pushes matching `v*`, including forced updates. Its publish condition
   selects the official repository, a push event and a tag ref. GitHub
   exposes the force flag on push events and ignores workflow path filters
   for tag pushes. Check for a **new run ID** with event `push`, tag
   `v0.33.0` and head SHA `ce4ffa85…`. Allow ordinary delivery latency.
   A manual dispatch is build-only. The new run builds its own artifacts.
   Preserve the old run and its attempt history.
   [Push events](https://docs.github.com/en/webhooks/webhook-events-and-payloads#push)
   · [Workflow filters](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#onpushpull_requestpull_request_targetpathspaths-ignore)
4. If transport rejects only atomic multi-ref pushes, verify the refs,
   fast-forward the supported branch and perform one leased tag update.
   A separate deletion and creation is a fallback only for a demonstrated
   limitation of the tag update itself. Diagnose the push response, remote
   OIDs, ref rules and Actions delivery first. If that path is permitted and
   necessary, repeat the absence and no-competing-run checks. Verify the
   supported branch at `ce4ffa85` (fast-forward it first if still at the
   expected parent). Lease deletion to the exact raw object presently
   verified at `refs/tags/v0.33.0`. Verify remote absence and reconcile
   any deletion event, then create the prepared annotated tag with an
   explicit expected-absent lease. Stop on intervening refs or jobs.
   This fallback cannot override a protected-ref denial.

The new run follows the ordinary build, manifest, protected-environment
approval and official publication checks below. Downstream vpsAdmin remains
on the 0.33.0 adoption plan and binds its locks and assets to verified
published bytes. The earlier failed run supplies no artifacts for adoption.

## Release HaveAPI 0.33.0 and adopt it in the vpsAdmin feature

**HaveAPI release metadata is ready for lead assignment.** The cached canonical
`origin/master` is `b7be2b72` and the reviewed feature `5cd30855` adds two
commits. Master records `0.32.0`. The maintained patch branch and tag
`v0.32.2` point to `1ef9b204`. Prepare the next minor, **0.33.0**, in a
dedicated master-based feature checkout containing the reviewed feature.
The lead owns integration. Confirm fresh SSH refs, absence of the new branch/tag
and the exact target before publication.

The public release comparison is `v0.32.2..5cd30855` (43 changed files before
the version bump), wider than the two reviewed OAuth commits. It includes the
Go generator's global response metadata fix and nixpkgs/Ruff tooling updates.
Several documentation and TypeScript changes in master's history already
shipped in 0.32.2. Preserve that release's changelog entry and inspect the
release-only runtime-installation wording when reconciling notes. Keep the
published 0.32.0 npm compatibility fixture used by the TypeScript generator
smoke. In the top-level Nix shell prepare local dependencies with
`make release-deps`, run `make version VERSION=0.33.0`, add the dated
component changelog and run `make release-check`. Keep release metadata in
a separate commit from the OAuth changes. Retain the reviewed source and use
the repository's version target for synchronized maintained packages and
internal constraints. Include only tracked release inputs, preserve external
dependencies and keep ignored local tool locks out of Git.

**Merge and publish.** Lead's SSH check confirms the base and feature refs.
The `release` environment has required reviewers and
`HAVEAPI_RELEASE_ENABLED=true`. Carry forward the two existing EN/CS
generic-client install examples from 0.32.2 so they agree with the
generator's tested `haveapi-client@0.32.0` runtime. Review the final
source range and release metadata after quick checks. Use the existing
build-only release workflow for candidate checks and the tag-triggered
workflow for publication. The prepared target must pass the normal
hooks and `check-clean --master` on a clean committed checkout.

The user authorized `vpsfreecz/haveapi:master` and this minor release.
The merge owner takes the single HaveAPI repository claim for the fresh
SSH target comparison, hooked fast-forward, push and remote ancestry
verification. Release the claim before CI or publication waits. If the
target advances, reconcile the branch outside that critical section.
Cut and push `haveapi-0.33` from the exact integrated 0.33.0 commit,
then push an annotated `v0.33.0` at that same commit. Record the branch
head, peeled tag and tagged workflow run. The old patch branch and tag
remain historical refs.

An eligible protected-environment reviewer approves the tagged candidate
in GitHub after inspecting its tests, manifest and checksums. Publication
requires trusted OIDC publishers for the five RubyGems gems, npm and PyPI. The workflow
uses the scoped deploy key for the official `vpsfreecz/haveapi-client-php`
mirror. Configuration of external trust is confirmed by its own publication
receipts. Accept the wheel and sdist, five gem hashes, npm tarball integrity
and matching browser bundle, PHP mirror master/tag snapshot and its source
commit, completed GitHub Release and asynchronous Packagist indexing.
On partial failure preserve the original tag, run artifact, manifest and
draft release. Verify already published identities before rerunning failed
jobs with the same bytes. New content requires a new version.

**vpsAdmin adoption.** Base this work on the published feature
`472943ff7862` and preserve its reviewed changes. Owners may prepare the
disjoint packages below alongside HaveAPI. The released artifact identities
are inputs to their final locks, hashes and acceptance. The lead schedules
the feature commit/index windows and final independent review. The previous
coordinated downstream update is `11b26c0a5`.

| Package owner boundary | Deliverables and acceptance |
| --- | --- |
| Ruby application and generators | In `api/Gemfile`, set the five existing HaveAPI constraints to `~> 0.33.0`. Update `client/vpsadmin-client.gemspec`, `download_mounter/Gemfile` and `plugins/outage_reports/utils/Gemfile` for `haveapi-client`. Regenerate the API and download-mounter package Gemfiles and the three `packages/{api,client,download-mounter}/{Gemfile.lock,gemset.nix}` pairs using the released gems. Set the three exact documentation generator versions in `api/lib/vpsadmin/api.rb` and matching assertions in `documentation_clients_spec.rb` to 0.33.0. |
| API tools and docs, coordinated with the Ruby owner | Update the isolated `tools/api-schema-export/{Gemfile,cli.rb,runner.rb}` constraint, exact pin, version check and help together. Update the current release instructions in `docs/{api-schema-export,api-client-examples,oauth-appearance}.md`. Remove the obsolete 0.32.2 conditional pending block and tags from `oauth2_appearance_route_spec.rb`; keep both success assertions, plus opt-out, invalid input and cancellation. The normal RubyGems bundle must now execute them. |
| PHP and browser consumers | Pin Composer `haveapi/client` to exact 0.33.0, update only its resolution in `webui/composer.lock` and regenerate its archive reference and fixed hash in `webui/php-packages.nix` from the indexed official PHP mirror. Replace both `webui/public/js/haveapi-client.js` and `console_router/public/haveapi-client.js` with the same verified release asset; compare both SHA-256 values with the manifest and the npm tarball's `package/dist/haveapi-client.js`. These are two tracked files. There is no vpsAdmin npm application lock for them. |

Use the repository's current `tasks/gem_updates.rb` package machinery.
The local `vpsadmin-update-haveapi` helper still requires the removed
`tools/bundix_all.sh` even with `--skip-bundix`. Its old four-file map
also predates the five API declarations. Apply the source updates directly.
The relevant Rake tasks are `vpsadmin:gems:api`, `vpsadmin:gems:client`
and `vpsadmin:gems:download_mounter`. Their implementation removes each
prior lock. If this introduces unrelated drift, use their normal assembled
Gemfiles with a conservative named Bundler lock update and Bundix against
that lock. Review dependencies and hashes against the original three locks.
Local developer, exporter and fixture bundles must resolve the new packages.
Only the package locks listed above are tracked for these Ruby consumers.
The console's Ruby bundle and the three node bundles have no HaveAPI gem.

**What needs regeneration.** The new Go generator emits declared global
output metadata on nonblocking actions. This changes future Go output from
the same description. The OAuth change is a successful browser redirect
extension. At these heads the two changes introduce no vpsAdmin resource,
action, parameter, API/protocol version or persisted schema change. Verify
that conclusion against the final adoption diff. Exercise the real Go
profile and its upstream global-metadata regression, and the mounted Rust
and TypeScript examples with their pinned gems. Existing independent
SDKs keep their own release histories. In particular,
`vpsadmin-typescript-client@0.1.1` declares an exact peer of
`haveapi-client@0.30.2` in its published tag. Keep that documented pair,
historical release references and fixture provenance accurate. New rendered
fixtures obtain their gem/Composer identities from the updated packages.

**Verification and recovery.** Check actual loaded gem versions, sources
and the three profile matches in packaged B. Run the existing documentation
client and OAuth appearance route specs with **zero dependency-related
pendings**, the isolated exporter's preparation, guard and snapshot checks,
and the existing PHP OAuth/callback and console bundle checks. Confirm the
Nix PHP closure contains the Composer package at its locked reference.
After final review use the ordinary selected CI, including `services-up`
for the real packaged docs, and the relevant packaged `webui#auth`/console
coverage. Reuse prior evidence for unaffected UI and node behavior.
Keep the verified deployed preview as its own tuple. Future adoption there
would select the stock released API and asset closures and reconcile any
development-only HaveAPI override through its recorded guards. Downstream
rollback restores the prior feature package set together. The requested
integration target is HaveAPI only. vpsAdmin stays on its feature branch.

## Forced password change on the OAuth sign-in form

**Ready for owner0.** The 26.11 preview serves vpsAdmin `214b30b2` with
HaveAPI `5cd30855`. The two product files are under
`api/lib/vpsadmin/api/authentication/`. The forced change is the
`:reset_password` branch of `oauth2_authorize.erb`. Password recovery by
email and WebAuthn registration have separate renderers.

**Cancel.** Add the boolean `formnovalidate` attribute to the existing
`#loginForm input[type=submit][name=cancel]`. Both new-password inputs
are required and have a minimum length. Currently an empty field blocks
the POST and the browser can focus the invalid password field. The popup
is browser-specific. The same missing submitter attribute was present at
upstream `676df07d`. Keep the normal reset submitter's validation,
autocomplete, autofocus, and the form's existing action and hidden fields.
Native pointer and keyboard activation should both work without JavaScript.

The existing `OAuth2Config#handle_post_authorize` cancel branch returns
before device lookup or password reset when there is no login submitter
and `webauthn` is `0`. Both HaveAPI 0.32.2 and `5cd30855` call the same
`req.access_denied!`. The client's registered callback receives its state
and denial. The success-only theme return and token exchange do not run.
PHP's existing error callback clears its pending theme fields and shows
the authentication error. Keep those semantics and the existing temporary
auth-token lifecycle. This change needs no server, redirect or schema change.

**Informational alert.** At `676df07d` the same `.alert-primary` used
Bootstrap 4.3.1's background `#cce5ff`, text `#004085` and border
`#b8daff`. Current `assets/appearance.css` applies the raised background
to that alert and to the readonly login field. Restore the three original
values for Light and Auto on a light system. Scope the change to
`.alert-primary` and its color roles. Keep the existing effective-dark
values `#294565`, `#f8fafc` and `#7186a2`. Preserve the existing
`.alert-danger` and success rules, text, dimensions and theme selection.

**Acceptance.** Extend the existing `webui#auth` case “required password
reset uses labelled account and password fields” in
`tests/playwright/webui/specs/auth.spec.cjs`. Its fixture renders the real
ERB with the product stylesheet inline through `Appearance.head`. Check
the computed Light and Auto-light alert colors on that view and retain
the label, password-toggle and input assertions. With both fields empty,
activate the normal reset submitter and verify native invalidity and zero
POSTs. Then click Cancel and require exactly one authorize POST followed by
the PHP error callback. Bind one finite denial response in
`lib/mock/scenarios/auth.cjs` to the synthetic reset token, the original
state/PKCE fields, empty passwords, `cancel` and `webauthn=0`, without a
login submitter. Return `access_denied` and the same state to the fixture's
registered callback. Verify no code, returned theme, reset or token
exchange for this action. Exercise that route in the existing
`lib/mock-auth.test.cjs` finite journey if required by its request counts.
The existing real Rack case in `api/spec/api/routes/oauth2_appearance_route_spec.rb`
owns the provider's 302, error, state and theme-omission assertions.

Use the prepared auth-render fixture and its existing quick checks, then
the focused browser case on the reviewed successor. Lead and owner3 own
the normal services refresh and re-binding of the existing HaveAPI preview
to the new stock API. Recovery uses the previous reviewed B/API pairing.
The forced-reset view has no matched KB capture binding. The separately
reported PHP switch-user theme loss remains a review finding outside this patch.

## Recover the 26.11 boot by aligning the frozen node bundles

**Ready for lead release to owner0.** Start `c630c20e` reached services,
the pool and node1 SSH. The two installed node binstubs then failed before
their commands ran. With B `4b3a32ba` and OS staging `9f346619`, their
frozen locks require `libosctl`, `osctl` and `osctl-exportfs` 26.05.0,
while their gem directories contain 26.11.0. The vpsAdmin standalone OS
input `d1ef52fb` supplies 26.05.0. Both combinations need to work.
[Fresh-start failure](nixos-26.11-native-fresh-start-failure.json)

**Package change.** B's `nixos/overlays/default.nix` already selects the
three OS sources and passes the selected version into the node gemspecs.
At its `localNodePackage` boundary for `libnodectld`, `nodectl` and
`nodectld`, supply nixpkgs' existing `bundlerApp.lockfile` argument only
when the selected source versions differ. The scoped caller can supply
`bundlerApp` through the existing `callPackage` arguments. Start with
each package's own filtered `Gemfile.lock`. Align the spec entries for the
three names and their exact dependency references in the locally built gems
to the same `vpsadminosVersion` as `nodeSourceGemConfig`. The current two
OS releases have the same dependency declarations for those gems. Preserve
every independent version, requirement, source and platform. Keep the
original lock on a matching or absent OS override. Keep evaluation free of
import-from-derivation and preserve the existing package/source isolation.
The installed nixpkgs copies the chosen lock into the frozen runtime bundle.
The committed locks/gemsets, OS-owned exportfs package, shared gem
configuration and site release pins continue to serve their existing callers.

**Prove the installed result before retry.** Owner0 uses the existing
`ruby-source-gem-isolation` evaluation and dry graph on stock 26.05 and
the composed 26.11 selection. Compare the effective locks with their inputs
and check that the named installed gemspecs resolve to the selected version
in all three frozen environments. Verify equal stock lock bytes, and on
26.11 limit the diff to the named spec/requirement entries. Run the existing
real `nodectl --help`, `nodectld --help`, scoped `osctl-exportfs --help`
and native-load checks. Bind the 26.11 CLI proof to the actual rooted node1
executables selected for the next boot. These checks exercise Bundler setup
without a guest. Follow the repository's existing prepared isolation and
`admin/nodectld-minimal-watchdog` qualification after independent review.
The watchdog covers the minimal systemd service. The fresh node1 runit
service and a successful `nodectl` status query supply the deployed
daemon/client check. Prior CI covers its previous heads and inputs.

**Rollout and recovery.** Lead sequences reviewed/published B, owner2's
exact B channel pin in the E feature, then owner3's registered graph and
delta prebuild. Keep OS `9f346619`/nixpkgs `66c57d83`, provider, HaveAPI,
React, private dev settings and the preview's required fixtures as selected.
The failed four-guest boot has pending provenance. Installed provider
`31dm…` requires a completed applied boot for retained start/update.
Its refusal establishes a recovery boundary. The Bundler failure does not
diagnose disk corruption. Once corrected final outputs pass, owner3
rechecks quiescence and the saved private settings, retains the failure
receipt, and uses the authorized ordinary reset of this disposable cluster.
Initialize through public `config`, restore the private settings, then run
one fresh registered `start <slug> --topology single --network bridge`.
Accept completed provenance for all four guests, node daemon and CLI
readiness, then the stock/API/fixture and UI checks in the rollout below.
The old 26.05 disks were reset. Any return to that tuple requires a fresh
deployment with its matching inputs. This packaging change introduces no
schema, protocol or guest-data migration.

## Rebase the feature branches and redeploy on NixOS 26.11

**Source packages ready for lead release.** Fresh canonical SSH default refs
and the registered worktrees give the following bases and selections. Keep the
running preview, its mounted checkouts and current stock rollback inputs in
place while preparing the successors.

| Repository | Default and current feature | Owner and action |
| --- | --- | --- |
| HaveAPI | `master b7be2b728b8c` is already the base of `5cd30855d61b`, two feature commits | Owner0 retains the exact reviewed head. |
| vpsAdmin | `master 676df07da060`, eight upstream commits since `e2f04039`. The old feature is `31b76a3b371e`, 19 commits. | Owner0 reconciles the feature on the new master in the isolated visual checkout. |
| React/BFF | `main ecc8a589fe18` is already the base of `7d5866a24e15`, two feature commits | Owner1 retains the exact reviewed head and the existing shared console/OAuth checks. |
| Site configuration | `master c934b172a23c`, 16 commits since `904b1953`. The old feature is `b94f16d2d22a`, four commits. | Owner2 replays the site branding in an isolated checkout. The final vpsAdmin pin waits for its reviewed, published successor. |
| vpsAdminOS | The canonical default is **staging** `9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2`. Registered `762597fc` has no feature commits and is 17 commits behind. | Select the exact staging revision in the registered OS path during the rollout window. Retain the old freeze ref for recovery. |

**vpsAdmin replay.** Preserve the accepted PHP theme, reduced panel padding,
themed icons, remote console, OAuth appearance and its source/released test
split. Preserve upstream Vinyl Cache, gem/Composer locks, HTTP logging checks
and fixture cleanup. In the snapshot-removal spec, integrate upstream
`14766f29`'s targeted cleanup with the feature's actual owned fixtures for
the other two examples. Reconcile workflow, selector, assertions and docs by
consumer so both checks run. Compare old/new ranges, final source and test
selection. Fold superseded fixups into their owning changes where appropriate,
preserving accepted behavior and recoverable old refs. Use normal hooks and
fresh exact leases for any feature publication. Keep the live primary
checkout's ignored inputs. All four application/site branches stay features.

**Configuration and pins.** Keep both original PNGs, the verified reverse
SVG and its provenance, the production logo settings and the separate dev
SVG selection. Build the new feature from master's graph. Replace the old
transitional pins with one final ordinary confctl channel set per role:
`vpsadmin/vpsadmin` for published rebased B and `vpsadmin-webui/vpsadmin-webui`
for `7d5866a2`. Check the generated roles/follows and account for transitive
input changes. E's `nixpkgsStable` is already 26.11. Its staging/production
26.05 channels keep their upstream selection. This redeploy targets the
development cluster only.

**Runtime input.** OS staging declares version 26.11 and locks its root
`nixpkgs` and `nixpkgsContainerStable` to
`66c57d8321982360dbdfea29dc7815778ae28b97` (NAR
`sha256-iymC29jMV29VhmTBraYRszDg0RDEN/sXHIOt4IYfLHE=`), also E's
stable pin. The installed provider (`20099…` public runtime, `31dm…`
provider) overrides both `vpsadminos` and `vpsadmin/vpsadminos` with the
selected OS. Its root follows OS/nixpkgs. React follows that root and the
selected B input. Keep B's standalone `d1ef52fb` OS/test pin and C's
26.05 standalone/reference pins at their upstream values. B's separate
`nixpkgsModuleChecks` feeds the public services module fixture. Qualify
the actual provider graph separately from those repository checks.

**Cache and HaveAPI gates.** Integrated workspace/provider feature commits
`5f58edb`/`eabf68d` are already ancestors of their defaults. Installed
`31dm…` sets `vpsadmin.varnish.api`. New B exposes that legacy group via
`mkRenamedOptionModule` and its own services fixture sets the canonical
`vpsadmin.vinyl-cache`. Before interruption, evaluate the effective services
config with the installed provider, exact final sources and private fixture
config. Check the enabled Vinyl Cache unit, ordinary and maintenance API
vhosts, socket/listener, backend and override priority. Upstream provider
`17a05f25` explicitly selects the canonical option when available. Only an
actual incompatibility calls for a separately coordinated provider adoption.

Owner3's cache evaluation passed with installed `31dm…`, B `4b3a32ba`,
OS `9f346619` on 26.11, interim E `cc115a46` and private config `9487f793…`.
Both API domains and the HAProxy backend resolved correctly. The generated
unit listens on the expected Unix socket and creates its `varnish` runtime
directory. Keep the installed provider. The registered alternate checkout
`vpsadminos-26-11` selects the exact staging commit while preserving the old
freeze path. The remaining pre-reset check is to bind the final E and private
selector to the four boot outputs and establish their availability and cost.
[Cache evaluation](nixos-26.11-provider-vinyl.json)

B's released server and generators still select HaveAPI 0.32.2. The release
lacks the response hook for the OAuth theme return. Preserve the existing
development-only `5cd30855` arrangement and released client/generators.
After final stock exists, identify its actual Ruby, locked bundle, API unit
and renderer. Rebuild/recheck the existing source overlay against that stock
if needed. Bind activation and its inverse to the new boot, unit and process.
The old driver remains usable only on its recorded old tuple.

**Deployment decision: one fresh same-slug start.** The current boot exports
the old immutable OS source `/nix/store/af8m6…-source`. An ordinary
`update all` retains that export, the original disk images and host QEMU and
virtiofsd. A services-only update also leaves the other guests on their
previous selections. Use the authorized reset for a coherent new four-guest
boot. Neither a trial in-place update nor a preliminary old-disk overlay
rollback is required for a direct reset. If an old rollback is needed while
the old cluster is still in use, its original clean source selections, unit
and process guards apply.

1. Owner3 checks the actual installed provider graph before interruption, with
   the final B/E candidate trees, A/C heads, OS `9f346619`, original private
   settings and the normal source overrides. Verify both cache vhosts, the
   `/run/varnish/vpsadmin-varnish.sock` listener/parent directory and frontend
   backend, and the four guest boot derivations. Use the existing offline,
   import-from-derivation-disabled preflight. Establish substitutes or prior
   exact outputs and prepare/root the required closures once. Treat unresolved
   option errors, unavailable inputs and unexpected local kernel builds as
   blockers **before reset**. Candidate paths and first-run credentials can
   affect the final boot JSON. Compare effective closures with the registered
   selection before claiming reuse. The provider has no public build-only
   equivalent to a fresh start.
2. With the reviewed/published heads and deployable inputs ready, retain the
   private cluster settings (current config digest prefix `9487f793`), data
   needed to seed the existing dev fixtures, shared bridge/TLS/SSH inputs,
   exact old heads and necessary rollback closures. Reset discards the old
   writable guest disks, DB changes, manual fixtures, sessions, old per-cluster
   React client credentials and runtime-only API drop-in. Reproduce the named
   preview fixtures from their approved sources. Reconcile any specifically
   required non-seeded object before reset. A full guest-disk backup adds
   no requirement to this disposable refresh.
3. Use the ordinary public stop/reset path for **this cluster**, with the
   old start owner quiescent and its disposition recorded by the lead. Select
   B/E/OS in their registered paths in the interruption window, preserving
   ignored worktree inputs. Recheck exact clean heads and effective overrides.
   The supported `vpsadmin-devcluster config <slug>` initializes the fresh
   ownership marker. Keep its output private, then restore the approved private
   config before first build/start. Use the ordinary registered durable service
   context to launch `vpsadmin-devcluster start <slug> --topology single
   --network bridge` once. The historical service's retained-start arguments
   are for an existing cluster. Reconcile its registration and the fresh start
   through the normal owner procedure. Keep logs private.
4. Verify the fresh registered runner and applied result, no pending operation,
   services, DNS primary, DNS secondary and node1. Check actual booted
   system/kernel identities against the prepared descriptors, NixOS 26.11 on
   the NixOS guests, matching OS staging on node1 and the new OS export.
   Confirm the ordinary seeded pool/node, accounts/resources and separate
   PHP and React OAuth clients from the provider checks. Bridge stays `br0`
   with frontend `172.16.106.53:443` and TLS names `webui`, `newadmin`,
   `api`, `auth` and `console` under `aitherdev.int.vpsfree.cz`.
   Bind the fresh stock API/PHP packages and React frontend/BFF source, unit,
   loader and routing. Apply A5cd only against this fresh stock and establish
   its new guarded stock inverse. Preserve the seeded turn-around behavior,
   source-loaded hook and docs, and normal anonymous health.
5. **Verification boundary.** Before rollout, run normal final-head quick
   checks, impacted focused fixtures and independent final review on changed
   B/E ranges. B's exact CI selector owns the required native checks and
   component lanes; E verifies its two final channel pins, configuration
   assertions and copied logo artifacts. Compare the old/new migrations,
   permissions, fixture and dependency contracts in review. Reuse earlier
   evidence only for equivalent components at the heads it actually covered.
   After deployment run the existing anonymous PHP/API/React readiness and
   one configured-logo desktop/390px Light/Dark/Auto comparison. Include
   exact Dark SVG/Light PNG responses, 234 × 80px slot, 24px title margin,
   and served PHP stylesheet identity. Exercise one real PHP theme-return and
   one real React/BFF theme-return through their separate existing clients and
   approved private fixture, verifying callback, preference and ordinary
   session cleanup. For the console, verify the deployed router and C embedding
   identities and the existing actual-renderer finite feed scenario (theme
   change without session replacement). Synthetic feed coverage does not claim
   a live VPS connection. No second VM/browser campaign is needed.

Before interruption a failed precursor leaves the verified preview available.
After reset the prior software remains reconstructible from its recorded
heads, roots and private configuration. The former DB and session bytes
cannot be recovered from those records. If a fresh start fails, retain native
failure effects, fix the concrete cause and resume via the owning provider
procedure. For an overlay-only failure, restore that boot's stock API from its
new inverse. Keep prior receipts tied to their generations. No production
configuration, global workspace switch or default-branch integration is part
of this package.

## Storage retention for the running preview and pre-reconciliation copy

**Keep the live cluster.** Its four writable images live under
`.dev-clusters/vpsadmin/clusters/2026-11-26-oauth-dark-theme/state/`:
`services-root.img`, `dns-primary-root.img`, `dns-secondary-root.img` and
`node1-tank.img`. Preserve the owning cluster directory, service, live and
applied configuration, provider result/boot/maintenance roots, and current
stock and A5cd recovery inputs. Native start uses those live paths. The
current stock rollback uses the running deployment and its recorded software
inputs. [Recovery checkpoint](retained-recovery-20261212/checkpoint.md)

**The B17 cold copy has fulfilled its recorded purpose.** The copy preceded a
decision about replaying development fixture, password and MFA reconciliation.
The user accepted that replay. Ordinary existing-cluster starts, stock rollback,
successor health and preview verification completed. No outstanding recovery
or check names the cold copy. Its one distinct capability is returning the
four disks and associated metadata to their pre-reconciliation bytes. Removing
it retires that historical recovery point. [Copy review and release condition](review-cold-backup-20261211-retained17.md) · [Current preview and recovery evidence](state.md)

The four image copies and six opaque metadata copies named by
`cold-backup-20261211-retained17/preparation.json` under `snapshot-01` are
eligible for the authorized cleanup. Inspection found ten session-owned
regular files with single links and distinct inodes from the originals. The
exact-path open-file check found no visible user and the current mount table
had no matching root or mountpoint. The image copies account for 7,014,133,760
allocated bytes by `st_blocks`. Actual space released requires a post-removal
measurement. The executor should recheck the same manifest, ownership and use
immediately before removal, and retain the compact preparation/comparison
and completion receipts. No new image copy or guest probe is needed.

**The six audited Nix items require separate decisions.** Owner3 maps each
audited output to its registered links and actual consumers on aitherdev.
Only a session-owned reference to a completed attempt is eligible when no
current check, retry or recovery consumes it and protection of every needed
closure still holds. Preserve any provider-owned applied/maintenance roots
and shared or unresolved links. An image without an eligible session link
offers nothing to unlink. Record each removed link and re-query protection
for retained outputs. Prefer non-mutating referrer and link inspection during
discovery. Owner3 observed that querying roots can prune dangling registrations.
Unlinking a root alone releases no store bytes.

Owner3 traced six session image outputs. Each hash below names the
corresponding `/nix/store/<hash>-nixos-test-disk-image` on aitherdev.

| Image hash | Consumer and decision |
| --- | --- |
| `kiwva7p85dxwp8zc94x54k54qj8ng85n` | Completed b465 native attempt, config `xrz6…`. Release obsolete owned attempt links after quiescence. |
| `bf6w9dshr125jbsic6aw45pbyykx1k5r` | Completed 0bb native attempt, config `k22d4…`. Same release criterion. |
| `pxqp21iqk9r23s74zsfvkh2fhkvqh29c` | Completed 17a4 native attempt, config `8xj4…`. Same release criterion. |
| `knx1n5zjqdavq830ncw8hi3a6nbcac47` | Selected cluster result and applied boot reference it. Keep its direct provider maintenance root. |
| `y2na9wkk6l55cg7vps93rvds865f9gaz` | Selected cluster result and applied boot reference it. Keep its direct provider maintenance root. |
| `ysm9v098mijxcznk4y1bvvsadnk5kmbi` | Selected cluster result and applied boot reference it. Keep its direct provider maintenance root. |

For each old image the recorded reverse closure contains only that image and
its test configuration. The three image files account for 6,859,517,952 allocated
bytes. Wait for owner0's exact test-directory cleanup result, then recheck the
remaining test-JSON links' session ownership and quiescence before releasing
those specific links. Preserve a surviving shared reference. Owner3 established
these six from session evidence. The originating audit's exact list was not
supplied for independent identity comparison. The foreign `zmg2…` output is
outside the session set.

## Use the official reverse vector for the Dark OAuth logo

**Ready for one configuration asset owner.** The current Dark file is a
173 × 50 transparent PNG from the vpsFree website, copied unchanged through
vpsf-status into the site configuration (SHA-256 `c843b27b…4674e5a`).
At the accepted 234 × 80px slot it paints a 234 × 67.6px canvas, enlarging
every raster pixel by 1.35× even at device pixel ratio 1. The Light 540 × 185
file already downsamples to about 233.5 × 80px. [Website PNG](https://github.com/vpsfreecz/web/blob/7fec3e3ccc5a1aa41bad7f06f83d01fa6cd15fe9/obrazky/vpsFree-bile.png) · [Status copy](https://github.com/vpsfreecz/vpsf-status/blob/8e17ccb9728bed308bbe7d67126eb84dfdf8a81c/public/vpsfree-dark.png)

**Verified source.** The association's earlier website repository
`vpsfreecz/www.vpsfree.cz`, commit `c067e3c7d2ce781bc129a4425ca143312efd2c6b`,
contains `materials/Logo/logo.pdf`, blob `bac4414719257d8be334946fb601204ba907bc1d`,
SHA-256 `4ea884d29877e6fe4eb4424e5b112b2ed74c12c85ef017b72554d068fff19dfb`.
Page 1 of 4 is the color reverse master. Its rendered artwork matches the
website PNG's three stacked slabs, orange “vps”, white “Free.cz” and open
white frame. Page 2 is the orange/navy counterpart seen in Light. The Dark
master uses outlined lettering and white/gray slab facets. The navy backing
is a separate full-page rectangle (page object 7, content stream 11, first
filled rectangle). The frame, letters and all three slab groups are vector
paths. [Official artwork, page 1](https://github.com/vpsfreecz/www.vpsfree.cz/blob/c067e3c7d2ce781bc129a4425ca143312efd2c6b/materials/Logo/logo.pdf)

**Deliverable.** On the session's `vpsfree-cz-configuration` feature branch
from `3783185b`, add `configs/vpsadmin/auth-assets/vpsfree-dark.svg` and cite
the source page, revision and export in the adjacent README. Export page 1's
foreground paths with their original colors. Omit only the navy page backing.
Use explicit SVG width 173, height 50 and matching viewBox. Fit the group
uniformly to about 167 × 47 units at x≈3, y≈1, matching the original PNG's
nontransparent bounds. At the approved slot this gives about 226 × 64px of
visible artwork. Transparent corners and letter counters must expose the
actual panel color. Keep the SVG self-contained with vector fills and paths.
Do not embed the old PNG or retype the wordmark. The existing Light PNG, Dark
PNG and the site's production module references retain their current bytes.

**Quick acceptance.** Bind the source PDF hash and exported SVG hash. Compare
the export at the existing CSS size with the current Dark PNG for placement
and polarity, and at 2× with the vector master for contour, stack facets,
open frame and transparency. Confirm explicit intrinsic dimensions, valid
self-contained SVG, and absence of raster images, fonts or external resources.

**Preview and reversal.** The lead selects only the session devcluster's
`authentication.darkLogo` as `configs/vpsadmin/auth-assets/vpsfree-dark.svg`
relative to the selected configuration source. The existing provider and API
already copy and serve SVG. Apply the ordinary services refresh and existing
stock-bound API rebind. In the successor of `visual-oauth-stable-logo`, bind
the exact reviewed Dark SVG digest and `image/svg+xml` for the same-origin
`/_auth/appearance/logo/dark` response. Keep Light's existing PNG digest and
`image/png`. Configured SVG is still served through an HTML `img`. Reuse the
desktop manual and Auto-dark captures and 390px comparison for crisp artwork,
234 × 80 slot, stable form position and 24px title margin. No product rendering
change is needed. To reverse, restore the prior devcluster Dark PNG path and
matching configuration source through the same refresh.

## Give the PHP content and sidebar 12px more usable width

**Ready for lead release to the PHP owner.** In
`webui/public/template/css/theme.css:103–104` at `a865f61a`, set the existing
shared screen/projection shorthands to `#content-in {padding: 14px;}` and
`#aside {padding: 10px;}`, down from 20px and 16px on all four sides. Each
panel gains 6px at each horizontal edge. Light, Dark and Auto share these two
rules. Keep the 1150px wrapper, 838px content, 300px sidebar and 12px gap.
The existing higher-specificity admin incident rules at ≤700px retain
`0 15px` content and `10px 15px` sidebar padding. Print uses its own rules.

In the existing `tests/playwright/webui/specs/theme.spec.cjs` helper
`expectGeometryParity`, assert computed padding is `14px` and `10px` on
the two actual elements in its Light/Dark/Auto loop, alongside its current
outer-width and gap checks. The Time zone tip and rescue table assertions
already measure the sidebar's computed content edges with 1px tolerance.
Keep them intact. The finite preview About page omits both elements and its
20px/24px check measures `#cols .main`. That expectation still applies.

Owner2 also edits `theme.css` for the icons. Sequence this change in that
owner's source window, or after their commit, and bind the successor stylesheet
bytes in the one planned preview refresh. The existing source rollback applies.

## Keep the OAuth sign-in form still when the configured logo changes

**Ready for one vpsAdmin source owner.** The configured Light logo is the size
reference. On `a865f61a`, the retained desktop captures and measurements show
a 233.5 × 79.98 CSS px Light image and a 173 × 50 Dark image. The form top
moves from 216.78 to 186.80px and the card loses 29.98px of height. The same
shift occurs at a 390px viewport. Desktop column/card widths are 416/386px,
mobile widths are 390/360px, and the card body has 344/318px of usable width.
[Existing measurements and captures](native-browser-20261211/visual-oauth-width-dark-header/)

The configured PNG canvases are 540 × 185 and 173 × 50. Their nontransparent
artwork occupies 500 × 142 and 167 × 47 source pixels, respectively. Light
therefore paints about 216 × 61 CSS px of artwork today. In
`api/lib/vpsadmin/api/authentication/assets/appearance.css`, both images have
auto dimensions and an 80px maximum height. The visible image determines the
flex row height, so selecting the intrinsically smaller Dark file moves every
element below it.

**CSS change.** In that file, give
`.authentication-column .authentication-brand:has(> img.authentication-logo)`
a centered slot `width: min(100%, 234px)` and `height: 80px`. Keep its existing
flex centering and 12px bottom margin. Set its direct configured images to
`width: 100%; height: 100%; object-fit: contain; object-position: center`.
Keep scheme visibility on the existing explicit and system-preference rules.
The Light image content will occupy about 233.5 × 80px and Dark about 234 × 67.6px.
Dark's painted artwork will be about 226 × 64px. The remaining small difference
comes from the original transparent margins. This restores the scale without
cropping, distorting or replacing either PNG.

`oauth2_authorize.erb` already supplies `.authentication-column`.
`Appearance.brand` emits direct `img` elements for configured scheme/common
files and a `span` containing the 322 × 77 SVG for a bundled fallback. A
mixed pair uses the same slot in both themes and the existing SVG max-width
fits its fallback. A fully bundled pair keeps its natural layout. Recovery
has its own `main` and WebAuthn its own light-only template. Keep logo
routes, theme selection, accessible names and form order.

**Heading and client name.** In
`api/lib/vpsadmin/api/authentication/oauth2_authorize.erb`, change only the
sign-in `h4.card-title` bottom-margin utility from `mb-2` back to `mb-4`.
`040dba31d` reduced the earlier `mb-4` (24px) to `mb-2` (8px).
Restoring the 24px Bootstrap utility gives back 16px between the title and the client
subtitle in both themes. Keep the subtitle, its own margins and the logo's
12px bottom margin. The existing auth parity checks compare themes and do
not pin the old title margin. In the same finite OAuth geometry reading,
check the title's computed bottom margin is 1.5rem in the existing captures.

**Acceptance.** Use the existing prepared `webui#auth` case in
`tests/playwright/webui/specs/auth.spec.cjs` (`expectAuthLayoutParity`) for
bundled sign-in and recovery at 1280/390px. The configured pair belongs to the
single successor of the existing finite preview check. In its `authGeometry`
(driver lines 257–273), preserve the image byte hashes, natural dimensions,
scheme, centering and viewport checks. For configured images assert the
234 × 80 slot at the measured viewports, centered `object-fit: contain` and the
expected painted canvas sizes computed from each natural aspect ratio. The DOM
image rectangle measures the slot. Replace the configured intrinsic-size cap
and logo-relative parity with absolute brand, form, footer, card and column
rectangle parity within 1px on the existing Light/Dark/Auto passes, including
the 390px comparison. Retain the bundled SVG's aspect check. Use the existing
paired captures for visual acceptance.

Refresh through the ordinary API package update and same-A5cd rebind after
review. Verify the served inline CSS and configured logo bytes in that one
preview pass. Prior API/source recovery applies. The sign-in header and form
crops reflect the logo scale and added title spacing. React, site configuration
and asset bytes need no changes.

## Put the two PHP theme icon pairs in light/ and dark/

**Ready independently of OAuth, on vpsAdmin `a865f61a`.** One PHP owner
changes paths only. Under `webui/public/template/icons/`, move the existing
files byte-for-byte as follows. Other icons keep their current locations.

| Old path | New path | Existing Git blob prefix |
| --- | --- | --- |
| `bug.png` | `light/bug.png` | `44c7ae1e` |
| `bug-dark.png` | `dark/bug.png` | `01127dd0` |
| `transact_pending.gif` | `light/transact_pending.gif` | `5b33f7e5` |
| `transact_pending_dark.svg` | `dark/transact_pending.svg` | `e4027905` |

Keep the two historical root Light URLs as relative symlinks to their new
files. Both were already public before the theme feature. The flat Dark names
were introduced on the feature branch and all their current callers are
accounted for below. Retire those names with the callers in the same revision.
An already-open preview dashboard holds the old updater until page reload.
The WebUI serves the nested files directly beneath its existing public root.

Pass the explicit path pairs to the existing `theme_image()` helper at both
incident links in `webui/forms/networking.forms.php`, the link in
`webui/forms/vps.forms.php`, and the link in `webui/pages/page_adminm.php`.
Update pending icons in `webui/lib/xtemplate.lib.php` (initial row) and
`webui/public/js/transaction-chains.js` (`chainIcon`, inserted and updated
rows). Point both pending animation selectors in `webui/public/template/css/theme.css`
at the new `/dark/transact_pending.svg` suffix, including reduced motion.
Keep the helper, single-image fallback, translated attributes, state
transitions, Light/print, explicit Dark and system theme behavior.

**Acceptance.** Compare all four successor asset blobs with the table and
resolve the two historical paths under the public root. Update the path
expectations in `webui/tests/Regression/{NetworkAvailabilityTest,TemplateLayoutTest}.php`
and the sample paths in `XssSharedHelpersTest.php`, retaining its escaped query
strings and fallback assertion. The existing `webui#transactions` dashboard
case covers initial and polled rows, Auto, no-JS, print and reduced motion.
Check the queued pair's actual sources and successful image decode in its
existing row assertions, including after the poll. Reuse normal PHP checks
and review. The visible pixels and KB crops should match. Select the reviewed
PHP and OAuth changes together in the planned preview refresh. Reversal uses
the prior application source and corresponding API package.

## Keep the rescue distribution picker inside its sidebar

**Ready for owner0 on AUX `dbdcc1dae4258cfd99b6584de48d5952ebe6b700`.**
On `0e70185c`, Chromium placed the rescue table's right edge at 1215.96875px
and the sidebar's content edge at 1198px. The 12-character mountpoint fit its
cell. Its earlier size change alone was insufficient. The retained failure
records the table overflow but does not measure the individual columns.

The form uses automatic table layout. The sidebar asks for a 100% table width,
but its two columns still claim their intrinsic minima: the localized label,
two padded cells and the wider control in the second column. The native
distribution select is unconstrained and sizes to its longest option, including
unselected options. The failing journey supplies “Fixture Linux primary” and
“Fixture Linux reinstall”. `list_templates()` can append a much longer localized
disabled-template explanation. The shared select helper emits the complete
labels. This identifies the unbounded sizing input even though the retained
log cannot apportion the 17.97px overflow among individual controls.

**Product change.** Add a `console-rescue` class only to the table beneath the
Rescue mode heading in `webui/pages/page_console.php`. In
`webui/public/template/css/main.css` beside `#aside table`, apply fixed table
layout only to `#aside .console-rescue`. Inherit the existing 100% table width.
Give its first column's `td:first-child` a border-box width of 40% and
`overflow-wrap:anywhere`. The native controls get the remaining column. Set the
rescue select to `width:100%; min-width:0; box-sizing:border-box`. Cap the
`input[name="root_mountpoint"]` with `max-width:100%; box-sizing:border-box`
and retain its `size="12"`. This bounds the **closed** picker independently
of option length and lets both English and Czech labels wrap inside the cell.
Keep full option text and values, `/mnt/vps`, full path editing/submission,
Boot and its feedback, keyboard/focus behavior and existing cell/control padding.
The neighboring password table and other selects keep their existing styling.

**Fast evidence and acceptance.** Owner0 can use a disposable, offline page in
the available Chromium environment with the actual PHP rescue fragment, its
`#aside` wrapper, the same source styles in load order, and the two real fixture
options. Record table, label cell, control cell, input and select bounds with
the old CSS first. In that page temporarily narrow just the select and reread
the table, then restore it. This distinguishes the select's contribution from
the input's without collecting a real account or waiting for a VM. Apply the
candidate CSS and check both the fixture labels and a long disabled-template
option with the Czech label. Treat it as isolated geometry evidence only if
the old page exhibits the overflow. No committed reproduction harness is needed.

Keep the four existing input/table containment assertions and their 1px
tolerance in `tests/playwright/webui/specs/vps-user-ops.spec.cjs`. Use its same
measurement to assert the select fits its own cell on both edges. Preserve the
strict Boot fixture that accepts the full `/mnt/webui-rescue`. The existing
whole `webui#vps-user-ops` result on the successor verifies the integrated fix.
Keep the original failed run attributed to `0e70185c`. Publish and select the
reviewed successor once with the pending nav/tip changes through the normal
preview path. This scoped PHP layout change has no data or API migration.

## Align the Time zone tip with the sidebar

**Ready for owner0 after the navigation commit.** Image 8 shows the tip's left
edge aligned with the menu dividers and transaction table, while its right edge
falls short. At `0e70185c`, `webui/public/template/css/main.css:184` gives
`.webui-tip` a 10px right margin. The only current producer of this class is
`webui_render_time_zone_tip()` in `webui/lib/tips.lib.php`. It emits a normal
block directly into the sidebar.

Change `margin:0 10px 15px 0` to `margin:0 0 15px` on that existing rule.
The block's automatic width then aligns its border with both sidebar content
edges in Light, Dark and Auto. Keep the 15px bottom gap, 10px internal padding,
border and close-button inset. The CSS-only edit preserves tip visibility,
apply/dismiss behavior and profile navigation.

In `tests/playwright/webui/specs/users-self-service.spec.cjs`, extend the
existing “time zone tip can apply browser time zone” case immediately after the
visible-tip assertion. Compare the rendered tip's left and right border-box
edges to `#aside`'s content edges using its computed border and padding, within
1 CSS px. Keep the existing apply and persistence assertions. The shared rule
needs one rendered fit check in `webui#users-self-service`. Include the reviewed
increment in the planned navigation refresh. A sidebar crop displaying this
tip will show the wider box.

## Distinct navigation band in PHP Dark and Auto-dark

**Ready for owner0 on `0e70185c2334154699afa6b18ae8560ead48f158`**, confirmed
in PRIMARY and AUX (tree `26ae20477bcf686abcf8e52a198e4fdd8542b3c1`). The user
approved **`#172a43`** for the menu. It is slightly lighter than the page
(`#111f33`), giving the menu a visible band below the darker header (`#0d192b`).

In `webui/public/template/css/theme.css` lines 199 and 296, set only
`background-color: #172a43` on `:root[data-theme="dark"] #nav` and dark-media
`:root:not([data-theme="light"]) #nav`. Both dark rules already suppress the
legacy `nav.gif` through `--vpsadmin-nav-image`. The narrow admin incident
stylesheet adjusts nav width and wrapping only. Keep the two 1px inset lines,
transparent hover with text highlight, 2px active underline, keyboard focus
and menu geometry. Light retains its existing `#004c8e` fill and image, and
the print sheet hides the menu.

Owner0 updates the dark branch of the existing `expectChrome` nav background
comparison in `tests/playwright/webui/specs/theme.spec.cjs:85` to
`rgb(23, 42, 67)`. Keep the Light comparison and existing hover, line, text,
header/footer and parity assertions. For the successor of the existing finite
preview check, change just the `value.chrome.navBackground` color in
`native-browser-20261211/visual-oauth-width-dark-header/driver.mjs:174`.
Keep its shadow checks and the separate page-background expectation. Its
current driver and receipts belong to `0e70185c`. Existing quick checks and
the whole `webui#theme` script cover the source increment. The visible crop
change is the dark PHP menu band.

Prepare in AUX while the current `0e70185c` API restoration finishes. The
mounted primary can serve edited CSS on reload, but moving its HEAD would
invalidate the active recovery guard. No independent live switch preserving
that guard has been established. After review/publication, the lead uses the
existing guarded rollback while PRIMARY still matches, selects the successor,
and completes the normal services update and API rebind. Normal closure caching
and the existing finite check can be reused with successor source/asset bindings.
The change is reversible with the prior source and its matching recovery plan.

## Fit the PHP rescue mountpoint in the console sidebar

**Ready for owner0 on reviewed AUX `7d65de697941a151833275d9f93cc26dff44bcbd`.**
In `webui/pages/page_console.php`, set `size="12"` on the rescue table's
`input[name="root_mountpoint"]` (line 224). It currently uses the native
20-character default. The sidebar has 266px of content width inside its 300px
border box after two 1px borders and 16px padding on each side. Its two-column
table fills that width. Each cell has 7px horizontal padding, and the text
input has another 4px on each side. Table margins are vertical only. Reducing
the input's intrinsic width lets the table allocate space to the adjacent
localized label. Twelve characters leaves room for the default `/mnt/vps`.
Longer paths remain editable and submit in full because `size` governs only
display width. Keep the existing field name, value, Boot handler, distribution
selector, shared padding and sidebar dimensions across Light, Dark and Auto.

**Acceptance.** In the existing `tests/playwright/webui/specs/vps-user-ops.spec.cjs`
console sidebar case, beside its button-padding assertions, measure this field,
its `td`, its enclosing rescue table and `#aside`. The input border box must fit
inside the cell's content edges, and the table must fit inside the sidebar's
content edges (computed horizontal borders/padding, 1px rounding tolerance).
Keep the existing `bootConsoleRescue` flow and strict `console.boot` fixture:
they enter `/mnt/webui-rescue` and require that entire value as
`mount_root_dataset`, longer than the new display size. The fit is a browser
acceptance condition. If the measured table still overflows, identify which
control sets its minimum width before extending the scoped fix. Existing PHP/JS
quick checks, review and the whole `webui#vps-user-ops` case cover the increment.

Only the PHP view and its existing assertion site need edits. Session, API,
authentication, data and React interfaces retain their contracts. The rescue
sidebar in the console crop will show the shorter field. Include the reviewed
successor in the already planned PHP/OAuth preview refresh, using its normal
source-revert recovery. This brief adds no separate rollout.

## Narrower OAuth sign-in and a dark PHP header band

**Ready for lead release to one vpsAdmin implementer.** The user accepted the
console preview on vpsAdmin `dab1d1f5` and React `7d5866a2`. This follow-up
has two visual changes in vpsAdmin's auxiliary feature checkout.

- In `api/lib/vpsadmin/api/authentication/assets/appearance.css`, reduce
  `.authentication-column` from `max-width: 28rem` to `26rem` in all themes.
  The OAuth template's centered Bootstrap column keeps its two 15px gutters.
  At a 16px root this gives a 416px outer column and a 386px desktop card,
  a 32px reduction. The existing column can still shrink at 390px. Its brand,
  form, help and theme controls retain their order, and the standalone recovery
  and WebAuthn layouts retain their own width rules.
- In `webui/public/template/css/theme.css`, set only the background color of
  `:root[data-theme="dark"] #header` and the existing dark-media
  `:root:not([data-theme="light"]) #header` to **`#0d192b`**, the footer's
  actual literal. The shared `--vpsadmin-header-bg` also paints navigation and
  theme buttons, so keep its value at `#111f33`. The band ends above the nav.
  Preserve header text, logo, focus, transparent logo divider, nav lines and
  geometry. Light uses its existing `#1f1f1f` header and print its own sheet.

**Existing verification.** The source owner updates all three `448` values in
`tests/playwright/webui/specs/auth.spec.cjs` (`expectAuthLayoutParity`, lines
87–89) to `416` for the computed cap, viewport bound and desktop width. The
1280/390px cases already exercise Light, Dark and Auto, card containment,
overflow and brand/form/controls parity. In `specs/theme.spec.cjs`, add the
header background to the existing `expectChrome` assertions for Light
`rgb(31, 31, 31)` and effective Dark `rgb(13, 25, 43)`. Retain the separate
nav and footer expectations. Quick syntax/hooks and the existing whole
`webui#auth` and `webui#theme` scripts cover these changes under the normal
review and CI sequence.

The auth check consumes real rendered HTML from `webui-prepared-suite`.
`tests/webui-prepared-suite.nix` includes `api/lib` and `tests/playwright/webui`.
`Appearance.head` embeds `appearance.css` into the generated views, so use the
successor prepared output for the auth spec and its existing mock integrity
check. For reuse of the existing finite preview check, its `authGeometry`
has **two** `28 * rootPx` expectations (column cap and desktop card minus 30px)
to change to `26 * rootPx` in the successor. `phpGeometry` already records
header and footer fills. Compare them there on effective Dark. Bind the actual
successor PHP `theme.css` response and inline API `appearance.css` bytes, keeping
the existing Bootstrap 4.3.1 integrity and configured-logo checks. The prior
driver and results remain evidence for their recorded heads.

**Preview and recovery.** The primary PHP source is mounted live. Select its
reviewed successor in the lead's normal refresh window. OAuth CSS is read from
the immutable API package, so use the existing guarded stock rollback, ordinary
services update and same-A5cd rebind from the actual successor stock unit and
package. Verify the served styles through the ordinary preview route. Reversal
uses the corresponding prior source and stock-bound API recovery. This patch
is CSS and existing expectations only, with no migrations, protocol, React or
configuration edits. Full-header and sign-in crops can reflect the change.
The prior visual acceptance and CI receipts belong to the previous revision.

## Embedded console follows the host's effective theme

**Settled and sufficient for lead release to owner2; separate logical feature
from owner0's accepted PHP corrections.** Source findings are in
[console-findings.md](php-controls-console-20261212/console-findings.md), from
vpsAdmin `2c69e2350ddea8cdc8df45594196ec65c80e19e9` and registered React
`3796b207d9276fd035f5c0c3b6edb37f36cd751e` on
`dev/oauth-theme-20261126`. Both PHP and React iframe the existing
`vpsadmin/console_router` document. Its xterm/keyboard have no theme receiver;
parent CSS cannot style the cross-origin document. No new console application,
transport or dependency is needed.

**Stable additive contract.** At initial iframe construction, hosts add one
optional `parent_origin` query parameter containing their canonical
`window.location.origin`. Keep the session parameter/route unchanged. This
origin is public appearance binding, not authentication or a grant to access
the parent. The receiver accepts it only if there is exactly one value and it
is an exact serialized HTTP(S) origin (no credentials/path/query/fragment,
opaque `null` or normalization mismatch). Missing/invalid binding, direct
standalone navigation or an older host retains legacy renderer defaults and
ignores theme messages.

The only new message is `{type: 'vpsadmin-console-theme', theme: 'light'|'dark'}`.
Reject malformed payloads, arrays, unsupported fields/values, any source other
than `window.parent`, and any `event.origin` unequal to the bound origin;
standalone `parent === window` is not an embedding. The parent uses the exact
origin of its actual iframe URL as `postMessage` target, never `*`. No token,
session, input/clipboard data or arbitrary style is sent. No child-to-parent
channel, polling, acknowledgement, general command bridge or auth endpoint is
added. The existing server ignores extra query fields and keeps its session
gate; this is source-established compatibility, not a live framing/CSP claim.

Hosts send the current effective theme on iframe load and on effective-theme
changes. Load resend handles an early message arriving before registration;
preserve the existing React loaded/problem callback. Theme is never a changing
URL/key/token dependency. There may be a brief legacy-colored first paint;
this package does not add prepaint negotiation or treat missing theme support
as connection failure.

**Receiver and appearance, vpsAdmin files:**
`console_router/public/console.js`, `console_router/public/keyboard.css`, and
`console_router/views/console.erb`. Keep all existing asset URLs, vendored code
and keyboard layouts. Install the receiver around the actual existing console
instance; update root `data-theme`/`color-scheme` and `term.options.theme` in
place. The vendored xterm source proves that this setter updates colors; do not
reopen/refit the terminal, replace the keyboard or reset the input/output buffer.

For a bound LIGHT host, body/terminal background is white, ordinary terminal
foreground/cursor black, selection `rgba(0,76,142,0.25)`; keyboard retains its
existing `#ececec` surround, white keys, black labels, `#b5b5b5` bottom borders,
`#efefef` active fill and current selected-key treatment. For DARK, body/terminal
and keyboard surround use `#111f33`, keys `#1f3959`, labels/ordinary terminal
foreground/cursor `#f8fafc`, bottom borders `#7186a2`, active/selected fill
`#294565` and selected inset accent `#8ab4f8`; terminal selection is
`rgba(138,180,248,0.35)`. Keep xterm's standard SGR handling and indexed ANSI
colors. The pinned `ThemeService._setTheme` starts from `DEFAULT_ANSI_COLORS`
on every assignment. Applying the initial host theme or switching between Light
and Dark therefore resets any guest OSC palette overrides already in effect.
Apply the setter once per effective color change on a given terminal instance.
A duplicate load or preference message for the same theme leaves any later
guest overrides in effect. Use the existing public setter and keep the live
terminal, buffer and input stream intact. Scope owning keyboard overrides under
the explicit root theme and retain `emptySpace` transparency/no border/shadow.
Change colors only: existing key dimensions, keyboard gaps, 600px terminal
minimum, focus/modifiers/key labels and touch/input behavior remain unchanged.
With no valid host message, all old renderer defaults remain.

**PHP caller:** only `webui/pages/page_console.php` needs the console-specific
bridge. Bind the origin and load handler before the first active iframe
navigation; replace the current redundant assignment of the same src rather
than navigating a live session twice. Use an escaped data URL/JSON value and
the normal URL API. Read explicit root Light/Dark, otherwise current
`matchMedia('(prefers-color-scheme: dark)')`. Observe only root `data-theme`
and the media query; this naturally consumes existing theme-controller/storage
updates without changing `theme.js`, preference keys or login flow. Clean up
listeners on page teardown. No rescue/password/power handlers or HTML changes
belong here beyond the iframe construction/bridge.

**React caller:** `src/pages/app/vps/VpsConsoleFrame.tsx` consumes existing
`useTheme().effective`, keeps a frame ref, sends on load/change and constructs
the origin-bound src independently of theme. Preserve the existing
`consoleUrl`/`frameNonce` lifetime and callbacks. In that file and adjacent
`ConsoleViewport.tsx`, replace hardcoded black/white shell/loading/fallback
colors with existing `bg-code`, `text-fg`/`text-muted` roles. Keep iframe title,
clipboard allow policy, focus, loading/recovery text, reconnect action and the
1280×920 scale/Original-size behavior. Neither `VpsConsolePage` token logic nor
shared app theme/settings needs redesign. Both member/admin routes already
share this component.

**Ownership and sequence:** owner2 can prepare React source/tests/docs in its
own registered repository while owner0 owns the PHP AUX mutation/index window.
Do not edit or commit vpsAdmin AUX until owner0 reports its window terminal and
the lead releases the next window. Then owner2 owns the above console_router
and `page_console.php` files plus their console tests. Keep the console feature
in separate coherent commits; do not fold/rewrite the accepted PHP or API
fixture/test split. No extra checkout is required by this brief. Owner0's CSS
alone supplies the requested PHP Boot/password spacing, so no shared caller
edit is needed for that independent correction.

**Faithful verification plan:** quick checks use each repository's declared
environment/hooks, PHP/Ruby/JS syntax and existing console-router specs;
retain session validation, credential exclusion and exactly the four existing
feed fields. Pure receiver assertions cover absent/invalid/duplicate origin,
wrong window/origin, malformed theme and accepted in-place update using actual
receiver source. In the accepted-message case, a duplicate theme produces one
setter call in total and a subsequent different theme produces a second call.
Keep these in existing test infrastructure. Extend PHP's
existing `vps-user-ops.spec.cjs` console case and actual
`render_console.rb`/`lib/mock/console.cjs` path, not replacement HTML. It also
checks Boot/Generate password's shared padding without a second console suite.
React uses existing `vps_console_viewport.spec.ts` with
`E2E_CONSOLE_ROUTER_SOURCE` explicitly bound to the reviewed successor's real
`console_router` directory; its default geometry fake cannot certify theming.
The React lock still pins vpsAdmin a65a4df for its existing purposes: do not
silently advance it or claim it contains the new receiver. The existing
explicit-source fixture provides the needed current-receiver test boundary.

After committed quick checks and independent review, run the affected whole
PHP script/normal selected coverage and existing React console viewport/page/
lifetime coverage. In finite fixtures check initial/manual Light/Dark against
opposite OS preference, Auto/system OS changes while connected, and no-origin/
old receiver fallback. Verify actual body/key/xterm colors, one unchanged frame
and terminal, preserved text/input/modifier state, no extra token/revoke/feed
schema/navigation calls, and existing resize/clipboard/input behavior. Theme
changes do not require new real VPS/account actions. Keep member/admin and
existing narrow/desktop coverage; no new browser harness or broad campaign.
Owner2 records required React quick/build results and its existing actual-render
visual evidence; no tests/builds/captures were run by architect.

**Compatibility, documentation and refresh:** the optional input/message is
backward compatible in both directions. Old parents/new receiver and new
parents/old receiver keep legacy visuals and normal sessions; the CLI uses only
the unchanged feed. No API/SDK, DB, token lifetime, permissions, transport,
provider, OS or configuration change is needed for the source contract.
The router is an immutable package: host PHP edits alone cannot refresh it.
Lead-owned normal reviewed source/package refresh selects the new router and
both parents; receiver-first is preferable, without making mixed versions an
auth failure. Preserve existing preview/recovery/config470e/runtime/provider
boundaries; no profile, machine, default-branch or live session action is
authorized by this design. Source reversion is data-compatible.

Put the concise public embedding contract in `console_router/README.md` and
link it from vpsAdmin's docs index. React's REQ-020/workflow and dated work-log
entry should link that owner and state current implementation/fixture limits,
not copy the protocol or claim deployment. Console/keyboard bilingual imagery
is affected; record final crop impact without a KB pin/capture/publication
campaign. No unresolved design decision holds this package; remaining checks
are implementation acceptance, not additional design research.

## PHP icons, reinstall grid and compact controls

**Sufficient independent package for lead release to owner0.** Prior footer work
is accepted and stopped. Basis: vpsAdmin
`2c69e2350ddea8cdc8df45594196ec65c80e19e9`; images6/7 viewed in place outside
Git. Owner0's bounded source findings are in
[php-findings.md](php-controls-console-20261212/php-findings.md). The console
theme package below has separate files and does not hold these corrections.

**Progress icon and opt-in image variants.** The current 16×16, twelve-frame
`transact_pending.gif` is byte-identical to feature base e2f040 (blob
`5b33f7e54f4e55b6b8774d86d96895db9af044b4`). PHP and dynamic JS still select
the original asset. Its opaque pale pixels became conspicuous against the new
dark pending-row background; the feature did not replace or corrupt the GIF.
Keep the original GIF and all other existing icon assets unchanged.

Add one small opt-in image helper in the existing
`webui/lib/functions.lib.php`, with an original source, optional dark source and
the existing image attributes. Escape attribute values through the normal
helper. Without an explicit variant, return the ordinary single image; do not
scan directories, infer filenames or change unrelated icon producers. With a
variant, emit one inline wrapper containing original/dark images with distinct
classes. Shared screen CSS hides the dark image by default; the existing
explicit-dark and AutoDark families swap which image is displayed. The dark
image also carries existing `noprint` so print retains only the original.
Display exactly one image/accessibility equivalent at a time; preserve localized
alt/title, intrinsic dimensions, surrounding links and their attributes. No
theme JS, observer, new dependency or blanket image filter is required.

Opt in only the four bug uses (`webui/forms/networking.forms.php`,
`webui/forms/vps.forms.php`, `webui/pages/page_adminm.php`) and the pending
transaction icon. Add `webui/public/template/icons/bug-dark.png`, retaining the
original size, transparency and recognizable red bug while lightening its dark
contours for the navy surface. Add `transact_pending_dark.svg`: transparent
16×16 viewBox, simple neutral `#c3cede` open ring, no pale matte. Rotate only
this dark pending variant through CSS at 1s linear; under reduced motion keep
the ring static. Preserve the existing semantic row colors and done/failed
PNGs. This adapts the two demonstrated problem icons, not the icon inventory.

Use the helper in `webui/lib/xtemplate.lib.php`'s initial transaction producer.
`webui/public/js/transaction-chains.js` must emit the same opt-in markup for
pending rows. Its update path currently replaces every matching image; instead
replace the fifth icon cell's contents once, preserving that cell/row and the
existing state/progress update contract. Do not duplicate paired wrappers or
alter when polling/state updates occur. Non-pending states retain their existing
single-image assets and behavior.

**Reinstall right edge.** The actual shared `vps_user_data_select_form` in
`webui/forms/vps.forms.php` mixes two-cell rows/colspan2 banners with one
three-cell saved-data row. Combine its existing saved-data select and Manage
user data link in the second cell using `form_select_html`; keep their labels,
values, URL and reveal logic. This makes that section consistently two columns.
Do not change generic table counters/pagination, table widths, overflow or cell
padding, or add a global frame. Source establishes the ragged grid; it does not
prove the screenshot's exact no-configuration paint mechanism. The existing
render/browser check below must establish a closed right edge for none/saved/
custom. If that still fails, return the concrete rendered cause before adding
another remedy; do not call the visual issue fixed from source shape alone.

**Small shared padding.** In the screen/projection portion of
`webui/public/template/css/theme.css`, use zero-specificity `:where(...)`
selectors scoped to `#content`/`#aside`: ordinary button and submit/button/reset
inputs get `2px 6px`; ordinary text-like inputs and selects get `2px 4px`.
Include untyped/text/password/search/email/url/tel/number inputs; exclude hidden,
checkbox/radio, file/image/range/color controls. Leave textareas and specialized
controls unchanged. Existing explicit component padding wins, including tip
buttons/close controls; exclude decorative/icon-only controls. This reaches
Generate password and console Boot without editing `page_console.php`. Apply
equally to Light/Dark/Auto. Keep fonts, line-height, table cell padding, form
labels/validation, header/logout/theme controls, print and 1150/838/300/12 layout.
The requested small increase in ordinary control boxes is intentional; no
general minimum-height, radius, responsive or typography change.

**Checks and ownership.** Owner0 owns the above PHP/CSS/JS/assets and their
nearest existing regressions, in AUX only after lead release. Quick declared
PHP/JS syntax and PHPUnit cover original-image fallback/escaped attributes,
actual initial pending markup, two-column saved-data row and unchanged form
names/values/CSRF. Use the existing history form in `theme.spec.cjs` for ordinary
control padding and geometry. Use `transactions.spec.cjs` for the actual initial
PHP pending icon and subsequent updater output. Its finite `transaction.chains`
GET fixture can supply the needed states while retaining the existing request,
teardown, localized row and semantic-color assertions. Cover manual Light/Dark,
Auto OS changes, no-JS initial rendering and reduced motion there. Print hides
the entire transaction sidebar under its existing rule. Verify that rule and
the dark variant's print suppression without requiring a visible sidebar icon.
Check one icon per state update and the original done/failed sources. The
transaction journey exercises the shared variant behavior. Check the bug
asset and its localized attributes at its own PHP producers during source and
render review. `vps-lifecycle.spec.cjs`/its existing `pages/vps.cjs` form path checks the
actual reinstall edge and control containment in none/saved/custom, before its
ordinary finite-fixture submission. Preserve all destructive-action confirmation
and request assertions; no live reinstall/account/VPS operation is needed.
Owner2's existing console browser case also checks actual Boot/Generate password
padding when it exercises the shared CSS; do not create a second console suite.
Whole affected existing scripts and normal selector-required coverage follow
committed quick checks and independent review. No checks were run by architect.

All accepted empty-panel/header/footer/nav/logo and four-spec locator repairs
remain. No DB/API/auth/protocol/dependency or configuration change is in this
PHP package. Publish/review on the existing feature branches; primary live
source selection and ordinary refresh/revert stay lead-owned. Cosmetic rollback
needs no data conversion. Console, form and icon-bearing bilingual crops are
genuinely affected; preserve semantic landmarks/real sidebar content and record
the exact final impact without a new KB campaign or production publication.

## Footer separation: dark navy below the page tone

**Settled and sufficient for lead release; owner0 owns CSS/test source, owner1
owns the existing finite footer acceptance.** The previous empty-panel package
is accepted and stopped. This amendment supersedes only its dark footer fill.
The user reports that the footer is now indistinguishable from the page. Actual
`theme.css` at deployed `e171076177bc7c6c1aac337a5b59a6474daab8c5` and final
feature `fc51423489e7c5d24b86a272146216aea0cba89a` sets both to `#111f33`;
the footer CSS is identical at those heads. Earlier `#1f3959` made the footer
as bright as a content panel. Choose **`#0d192b`**: a small darkening within the
same navy palette that restores a separate footer band below the page tone.
This is the chosen design value, not a claim of new browser verification.

In `webui/public/template/css/theme.css`, change only `background` from
`var(--vpsadmin-page)` to `#0d192b` in both existing footer declarations:
`:root[data-theme="dark"] #footer` and dark-media
`:root:not([data-theme="light"]) #footer`. No new token or selector family.
Keep text/link/hover colors, type, `15px` padding, footer markup and geometry.
LIGHT, print, header divider, nav, panels, logos and authentication stay as they
are; explicit dark and AutoDark remain equivalent.

The exact source assertion seam is
`tests/playwright/webui/specs/theme.spec.cjs`, `expectChrome`: change only the
dark footer background expectation from `palette.dark.page` to
`'rgb(13, 25, 43)'`. Keep the LIGHT expectation `rgb(79, 79, 79)`, existing
padding/text/link/geometry assertions and all four-spec locator repairs from
fc514. Owner1 changes its existing finite footer color assertion to the same
value, retaining its current explicit-dark/AutoDark and LIGHT coverage; no new
case family, capture or harness. Use the normal quick syntax/hooks and the
existing whole `webui#theme` script after required review, plus normal selected
coverage. Reuse unaffected accepted evidence at its original revision; the
previous `1fec5` visual result is not successor evidence.

Implement only in the lead-released AUX source window. No protocol, DB,
dependency, configuration, runtime or deployment-interface change; the normal
reviewed PHP source refresh and source-revert recovery remain lead-owned.
The footer portion of full-page imagery changes; no other crop/content or KB
campaign is added. No application edits or checks were performed by architect.
There is no unresolved design blocker.

## Empty PHP panels and quieter dark chrome

**Settled and sufficient for lead release; owner0 implements in AUX, owner1
consumes the final source for verification. No unresolved design blocker.**
Source inspected at primary/AUX `a1768c0a3d2d737f79a6f77892aa7520b124f082`;
the user's image4/image5 were viewed in place outside Git. Empty-panel removal
applies to **LIGHT, dark and Auto**, including no-JS rendering. Only the footer
and header-divider color changes below are dark/AutoDark-specific.

The actual template always emits `#content-in`, its `<h1>{TITLE}</h1>`, and
`#aside`. About produces only `main.perex`; inactivity logout also uses the
ordinary perex message. This leaves an empty lower body/heading separator, and
About has no sidebar blocks. The inactivity screenshot's Help panel contains a
real **Edit help box** action and must remain. These are rendering conditions,
not page-name exceptions or evidence that all message pages lack a sidebar.

**Owning files and implementation contract:** `webui/lib/xtemplate.lib.php`,
`webui/template/template.html`, `webui/public/index.php`, and
`webui/public/template/css/theme.css`.

- Add one final layout-preparation method in the existing vpsAdmin XTemplate
  extensions, called immediately before `parse('main')` in `public/index.php`,
  after help/admin/sidebar output is assembled. Use paired leaf blocks for the
  opening/closing `#content-in` and `#aside` tags, and a leaf block for the title
  heading. Do not nest or rename existing `main.table`, `main.s_title`,
  `main.s_s_title`, `main.sidebar` or other producer blocks; their paths are an
  existing interface. Keep the generic parsing engine unchanged.
- Emit `#content-in` when the assigned `TITLE` is non-whitespace or any complete
  parsed `main.s_title`, `main.s_s_title`, `main.table` block is non-whitespace.
  Emit its title heading only for a non-whitespace title. Test strings with
  `trim(...) !== ''`, not `empty()`, so a title of `0` survives. Inspect complete
  rendered HTML without stripping tags: forms, images, empty dynamic mounts and
  other markup are content. Do not add page flags, CSS `:empty` hiding, DOM
  scripts or `strip_tags` heuristics.
- Emit `#aside` when any complete parsed `main.sidebar`,
  `main.sidebar_fragment`, `main.helpbox`, `main.transaction_chains` or
  `main.adminbox` block is non-whitespace. Whitespace-only configured adminbox
  output is absent; tags-only content is retained. Preserve actual help/edit
  links and the transaction heading/table even when it currently has no rows.
  This changes no producer, permissions, logout/session handling or API request.
- When perex exists and the lower body is absent, mark the existing `#content`
  with a fixed internal `perex-only` class. In the shared screen/projection
  rules, `#content.perex-only #perex` has no bottom margin or bottom border and
  has `7px` radius on all corners. This removes the obsolete `15px` gap/`5px`
  separator and closes the existing message card; preserve its text, title,
  padding and owning colors. Populated body cards keep their existing treatment.
  Keep the outer content column at `838px` even without an aside; no width
  expansion or unrelated empty-page cleanup.
- In both existing dark rule families, set `#footer` background to
  `var(--vpsadmin-page)` (`#111f33`, replacing surface `#1f3959`). Keep muted
  text/link colors, hover, type and `15px` vertical padding. Set `#logo`
  `border-bottom-color: transparent`, retaining its `1px` border and margins.
  LIGHT chrome remains unchanged. Preserve nav top/bottom inset lines, the
  active underline, transparent hover and keyboard focus.

**Acceptance and smallest existing checks (planned, not run by architect):**
Use the real template in the existing PHPUnit regression suite; add a small
layout regression file if needed. Cover perex-only output with no lower body or
empty aside, title-only and title `0`, table/form without title, and each actual
sidebar producer, including tags-only fragment, whitespace-only adminbox,
transaction mount with no rows, and Help containing only the edit action.
Use the real logout-message producer for the inactivity case; keep existing
`LogoutExpiredSessionTest.php` session/CSRF assertions. Existing full-template
callers in `AdminIncidentOverviewTest.php` and `IncidentPolicyTest.php` must use
the same final preparation before `parse('main')`; retain their assertions.

In `tests/playwright/webui/specs/theme.spec.cjs`, change only the dark footer
background expectation in `expectChrome` from `palette.dark.surface` to
`palette.dark.page`; add transparent dark `#logo` bottom-border color with its
width still `1px`. Preserve existing footer-padding, nav-boundary, hover/focus,
account-menu, geometry-parity and populated-sidebar assertions. Extend the
existing About/perex cases (including no-JS/print content) and
`specs/auth.spec.cjs`'s `anonymous about page renders` with absent `#content-in`
and absent genuinely empty `#aside`, while perex title/message remain visible.
Cover LIGHT/dark/Auto and existing EN/CS cases without live accounts or new
fixtures/frameworks. Do not weaken populated-page geometry checks to tolerate
missing sidebars. Quick syntax/declared PHP regressions precede commit/review;
then run the affected whole `webui#theme` and `webui#auth` scripts, preserving
normal selector-required coverage. No new browser campaign is required.

**Invariants, compatibility and refresh:** retain typography, tables, header/menu
positions, `1150/838/300/12` layout, real content/actions, logo/theme order and
print readability. Only genuinely empty vertical panel space is intentionally
removed. This is PHP presentation only: no DB, protocol, dependencies, API/auth,
configuration or provider changes. Implement in the isolated auxiliary feature
worktree; primary remains live input until the lead's normal reviewed source
window. Template/helper/CSS travel together; reversal is an ordinary source
revert with no data conversion. Existing activation/recovery ownership remains
with the lead, with no machine/profile operation implied. No default-branch
integration is authorized.

Header/footer and message-only/full-page crops can change; populated body/sidebar
content and semantic landmarks must remain intact, including the known console
crops consuming `#aside > h3` and boot actions. Record this bounded visual impact
with the final delta; do not claim no KB impact or start a full KB capture/pin/
publication campaign. This session brief and a nearby helper comment explaining
preserved block paths are sufficient documentation; no product-guide rewrite.

## Menu hover: preserve continuous navigation boundaries

Bounded immutable-source inspection at current
`3a9e40de6855fc6cc8af4edd8fec43c4fa841761`; no mutable AUX reads or browser/check
execution. In `webui/public/template/css/theme.css`, both explicit dark and
AutoDark `#nav li a:hover` change the full inactive tab from page `#111f33` to
raised `#294565`, and text from muted `#c3cede` to `#f8fafc`. There is no menu
animation/transform. Higher-specificity `#nav li#nav-active a` keeps the current
tab transparent with its2px focus-blue bottom inset even during hover; keyboard
`:focus-visible` retains its2px outline with2px offset. LIGHT keeps its owning
`scheme.css` cyan `#008ABE` inactive hover and gray current tab. Current-item
selector specificity preserves that gray fill on hover.

Retained1a42 used the same dark hover colors. Its `10px 14px` tab padding and
different typography were replaced by owning LIGHT `10px 20px`/bold geometry;
the colored tab now spans more horizontal padding. The user has now identified
the problem: "maybe i don't like how it disrupts top/bottom borders". The nav
uses inset shadows for these horizontal lines; an opaque child hover background
covers them across the tab. Preserve these lines by removing that fill.

**Settled and sufficient; owner0 implements in its coordinated source window.**
In `webui/public/template/css/theme.css`, change only the background value to
`transparent` in `:root[data-theme="dark"] #nav li a:hover` and the existing
dark-media `:root:not([data-theme="light"]) #nav li a:hover`. Retain
`color: var(--vpsadmin-text)`, nav inset lines, current-item2px underline and
keyboard focus outline. LIGHT, typography, geometry, palette tokens and other
hover targets stay unchanged. No new effect, selector family or markup is needed.

Exactly one current assertion is directly affected:
`tests/playwright/webui/specs/theme.spec.cjs:95`, in `expectChrome`, expects
`rgb(41, 69, 101)` after `link.hover()`; change it to `rgba(0, 0, 0, 0)`.
Keep its adjacent text-highlight assertion. The smallest additional continuity
assertion is `await expect(nav).toHaveCSS('box-shadow', band)` while still hovered,
where `band` is already captured and checked for two inset lines/color at87–89.
Together these verify unchanged boundary styling and removal of the covering
child fill; they are not a pixel-sampling claim. Existing dark/Auto callers and
geometry checks remain. No new harness, fixture, live account/browser campaign or
architect-run check. Source preparation/review/normal refresh retain the current
owner0/lead boundaries; this document change implements no hover behavior.

## Corrective polish: navigation, footer, language alignment and account menu

**Sufficient for lead release; owner0 owns source, owner1 verification preparation.**
This user correction supersedes only the affected visual treatment below.
Read-only comparison used primary `3a2985e17c0c7b2370443296aa304a941fcb2c71`,
auxiliary `e04e16ebbc9389e02f3048c6c8562d0c91467247` (the relevant product files
have no diff), retained `1a4292f2e111ea36cc8eef3b7d657b2659aff558`, and its
geometry successor `f13e006dfd1d606b05dbe26845bea5ecb6febd29` evidence.
The user's uploaded image was viewed in place outside Git. Existing historical
CI capture `b-visual-20261211/ci-resume-2003/vpsadmin-test-logs-48855903675-1/os-test-webui-fd1a3b33/theme-visuals/theme-visual-guest-en-dark-os-dark.png`
shows the earlier horizontal nav rules without vertical dividers and distinct
surface-colored footer. It is an earlier visual reference, not current serving
proof or a reason to restore its larger typography. Source1a42 had these chrome
rules; the geometry correction removed them together with dark-only dimensions.

**Owning product files:** `webui/public/template/css/theme.css`,
`webui/template/template.html`, and
`api/lib/vpsadmin/api/authentication/assets/appearance.css`. Use existing
`main.css`/`scheme.css` as the dimension/fallback owners; no global reset or
font, table, content/sidebar, logo-height or header-height redesign.

- **Navigation/footer:** restore dark/AutoDark `#nav` horizontal band boundaries
  using inset top/bottom1px shadows in the existing border token, so no height is
  added. Keep current LIGHT-owned `10px 20px` link padding, font/weight/line-height
  and every anchor width. Remove the dark vertical divider appearance by making
  the existing left/right border colors transparent (retain their widths), remove
  the unselected link underline, use muted text, ordinary raised hover and the
  current2px active underline/text. Keep nav background at header/page navy as in
  the earlier capture. Restore dark `#footer` background to surface `#1f3959`,
  muted text/links and existing link-hover token, retaining owning15px vertical
  padding and type. LIGHT keeps its existing blue nav and gray footer. Explicit
  dark and AutoDark declarations remain equivalent; all geometry stays equal.
- **Languages:** `#langbox ul` becomes shared flex with `align-items:center`
  and min-height32px (44px under the existing coarse-pointer media rule).
  Reset only its direct child floats, make flag images block-level and preserve
  existing10px item spacing/selected borders/links. This centers flags against
  the32/44px theme controls without introducing the old38px dark-only header row.
  Keep no-JS controls hidden and language links usable; no DOM order/locale change.
- **Actual account dropdown:** scope to `#logout .account-menu` and its direct
  `li/a`: reset list-style and margin, retain the owning dropdown padding/min-width,
  add the earlier6px radius,1px border and shadow, remove only the final separator,
  and make the existing link row the clickable block. Use identical box geometry
  in LIGHT/dark/Auto; colors use the existing surface/border/hover/text roles.
  Preserve positioning/z-index and do not clip the admin menu. Add
  `#logout:focus-within .dropdown-content` alongside existing hover display for
  keyboard access; do not introduce a menu controller or change account actions.
- **Logout chevron:** the actual template uses a submit INPUT whose value ends
  in Unicode `⯆`; glyph availability is not a network-image failure. Keep this
  input, its id/type, localized `Logout (USER_NAME)` value, POST form and CSRF.
  Remove only that decorative suffix and add an adjacent inline chevron SVG with
  `aria-hidden="true" focusable="false"`, following existing theme SVG practice.
  Position it within `#logout` beside the input (12px square, right6px, centered),
  `pointer-events:none`, and reserve22px right padding on
  `#logout > input#logbox-submit` in both themes. Do not select hidden CSRF inputs
  or add an external font/icon dependency. This retains `logoutButton()` and
  `.toHaveValue()` fixture contracts; no test helper migration is necessary.
- **OAuth width only:** change `.authentication-column` max-width32rem→28rem.
  Keep `col-12 mx-auto`, existing Bootstrap gutters/card padding, natural logo
  dimensions and footer Auto/Light/Dark controls. This is a448px outer column at
  default16px rem, not a448px card-content guarantee. At390px viewport it remains
  constrained by its container. Leave recovery/WebAuthn standalone widths alone.

**Nearest checks, planned only.** Owner0 uses normal declared syntax/hooks and
the existing actual-template renderer integrity checks. Extend the existing
`tests/playwright/webui/specs/theme.spec.cjs` guest/member/admin serial cases:
flag/control vertical centers within1px; theme geometry parity including unchanged
header/nav baseline/table metrics and1150/838/300/12 layout; dark nav rules and
footer surface; visible account menu with computed list-style:none, contained
clickable links, visible SVG and unobstructed native submit center. Cover member
and admin actual PHP-rendered menus in LIGHT/dark/AutoDark, hover and keyboard
focus, EN/CS labels, and ordinary logout already exercised by the fixture.
Retain admin search/session-countdown overlap guards. Existing auth cases in
`specs/auth.spec.cjs` already render the owning OAuth view and check1280/390
layout; assert28rem column cap, actual card containment, no horizontal overflow,
logo/form/help/footer order and LIGHT/dark/Auto equality there. Do not synthesize
replacement logged-in HTML or use live accounts. Run whole affected existing
`webui#theme` and `webui#auth` scripts after committed quick checks and independent
review; preserve selector-mandated CI coverage, with no new harness/campaign.

**Isolation/compatibility:** implement in auxiliary only; primary3a is mounted
live PHP input and must remain unchanged until the lead's normal refresh window.
No auth/session/permission/CSRF/storage/protocol, API declaration, client, DB,
runtime or source-selection change is part of this source package. Restore
original LIGHT auth-submit behavior unchanged. Owner1 consumes final source
after release; owner3 retains exact package/unit/A5cd refresh and recovery, with
no service action from this brief. Reverting the patch is source-compatible.
Header/menu/footer and account-menu captures are genuinely affected; retain the
existing bilingual KB media-impact assessment and update only affected crop
conclusions from the final delta. No blanket no-impact claim, KB campaign/pin or
publication is authorized here. Production-logo wiring is a separate independent
configuration package below; its unresolved input cannot hold these source edits.

## Development authentication logos from the configuration repository

**Sufficient provider-source package for owner2; selection/refresh remain lead
operations.** The user explicitly requests the production deployment's real logos
in this development login. E remains read-only at
`3783185bc974619c96658dda8fef9311c2c6965b`. Its
`cluster/cz.vpsfree/vpsadmin/common/api.nix:32` sets existing
`vpsadmin.authentication.lightLogo` and `darkLogo` from the following files under
`worktrees/2026-11-26-oauth-dark-theme/vpsfree-cz-configuration`:

| Relative path | Native size | SHA-256 |
| --- | --- | --- |
| `configs/vpsadmin/auth-assets/vpsfree.png` | 540×185 | `836faaf1594fbc750c5903f0b335f6556fae6fb93da77cfd124f1d6b6c02d740` |
| `configs/vpsadmin/auth-assets/vpsfree-dark.png` | 173×50 | `c843b27b0695fbcffc0d341a7a23194e025bb6ce8537a4fd23092fc624674e5a` |

Both were viewed directly; preserve their bytes/aspect ratios. The existing
`.authentication-logo` uses auto width/height, max-width100%, max-height80px.
Thus the large light image is capped, while the small dark image need not be
upscaled. They are different-aspect assets: do not claim identical image boxes,
replace them with screenshot art, stretch/crop them, or infer current bundled-logo
fixture geometry proves configured-logo geometry. Keep the requested28rem column
and logo-first/footer-controls design; report actual configured brand/form fit
in the bounded later visual check.

**Missing old interface is established.** The native provider mounts
`configSourcePath` at `/mnt/configuration` but does not import E's production API
module. Its config JSON consumes no logo fields. B's `api-app.nix` replaces
`deployment.json` during normal setup, so patching live JSON or placing a file in
the mount is not durable declarative wiring. The lead accepted the necessary
two-field provider addition; no generic module injection is needed.

**Source/file ownership:** owner2 creates the ordinary session worktree
`worktrees/2026-11-26-oauth-dark-theme/vpsfree-dev-workspace`, branch
`2026-11-26-oauth-dark-theme-branding`, from the currently selected extension
source `39470c642bace7a09d25194aea30100575c5efe2`, retaining its dependency locks.
Own only `dev-clusters/vpsadmin/nix/test.nix`, its existing
`dev-clusters/vpsadmin/README.md` configuration section and targeted assertions in
`test/devcluster_nix_smoke.rb`. Read that exact revision's AGENTS/README before
editing. No shared workspace/default branch, E/B worktree, runtime, runner,
lockfile, lifecycle schema or default site configuration edit belongs to this
implementation package. Owner0's UI source work is disjoint.

**Stable input contract:** add only optional `authentication.lightLogo` and
`authentication.darkLogo` JSON fields, whose non-null values are paths relative
to the selected `configSourcePath`. Proposed session-only configuration delta:

```json
{
  "authentication": {
    "lightLogo": "configs/vpsadmin/auth-assets/vpsfree.png",
    "darkLogo": "configs/vpsadmin/auth-assets/vpsfree-dark.png"
  }
}
```

Absent `authentication`, an empty object, or absent/null individual fields
preserve the previous module definitions/output behavior. Require the containing
value to be an object; present paths must be nonempty strings, relative with no
empty, `.` or `..` path components, and name existing regular public image files
under a nonempty selected configuration source. Reject invalid/missing inputs
with the relevant field name. Use ordinary path checks and the existing module's
format/file validation; no host-security framework or arbitrary import surface.
Resolve the two supplied paths under `configSourcePath` and conditionally assign
only `vpsadmin.authentication.lightLogo`/`darkLogo` in the services module.
Do not set a common logo option, add a new default, or consume unrelated E config.

The existing B module (`main.nix:59`, `api-app.nix:22–67`) then copies each
selected public file into the system closure and generates reserved
`authentication.light_logo_file`/`dark_logo_file` paths. Never inject those
reserved JSON keys directly. `Authentication::Appearance.logo` continues to use
scheme-specific→common→bundled fallback, with existing readable-file/extension
checks. Configured files are served by the API at
`/_auth/appearance/logo/light` and `/dark`; the existing auth vhost proxies
`/_auth`. The browser does not access `/mnt/configuration` or the host filesystem.
The legacy seeded DB `logo_url` does not select these logos.

**Checks/evidence:** owner2 extends the existing lightweight native Nix smoke
fixture to force the real services-module selections: absent/null equals the old
selection; light-only/dark-only/both resolve under the supplied configuration
root; missing root/file, wrong JSON type, absolute/escaping paths and directories
fail. Keep unrelated module/source/seed settings unchanged. Use temporary public
image fixtures and the existing evaluation layer, not a VM or new test runner.
After quick syntax/hook checks and independent review, use the existing
`devcluster-check`/applicable package checks under its declared environment.
For the actual prepared services graph, verify the two closure outputs match the
E hashes and generated deployment paths, before activation. Later owner3 proves
the effective API config/process and ordinary same-origin200/image/png bytes;
owner1's finite anonymous visual check covers correct scheme asset, intrinsic
aspect/80px cap,28rem/390px fit and footer placement. No login/DB/logo rewrite or
full auth campaign is needed to verify branding.

**Normal provider selection boundary (no execution here):** the current public
helper now resolves to runtime
`/nix/store/16gsfdqclxdymdrx377f22lh3vg52ha8-dev-workspace-0.2.0`, whose catalog
selects `/nix/store/1hav0glj1lbmaxlq0hg1mz789zjvs4jc-vpsfree-dev-workspace-tools-0.1.0`.
The relevant `nix/test.nix`, `flake.nix` and native launcher bytes equal those
inspected in preceding mmf; no whole-runtime equivalence is asserted. Current
dispatcher `libexec/.workspace-host-wrapped:1706` selects the immutable catalog
command under the current-generation lock. It has no development-provider
override. The candidate exception at4011 is for package switching, not cluster
dispatch; invoking a candidate/pinned provider directly would bypass this public
selection contract.

The smallest supported adoption is therefore a normal application-profile
recomposition selecting the reviewed extension successor, followed by public
`workspace-host switch --source <isolated-workspace-source>` through the existing
coordination/claim/maintenance workflow. Keep the workspace's direct nested
runtime revision `978489a13a98f7d506e5288627c6f59f786283f9`, nixpkgs and all other
inputs/policy unchanged; do not upgrade upstream or integrate defaults. Prepare
the isolated workspace composition separately, preserving the existing lock
graph and reusing unchanged closures. Exact candidate store paths are later
build results, not invented here. This changes the application-profile package
and provider catalog, not the runtime source revision; normal transition checks
still apply. No new provider launcher or global cgroup change.

Owner2's source can proceed before that selection window. Lead assigns/releases
the later isolated composition and actual cluster-config delta; E378/current B
and the registered running service remain untouched meanwhile. Owner3 preserves
the actual API override/recovery tuple, selects the normal new services graph
with the final UI source and these logo settings, then rebinds SAME-A5cd against
actual stock identities under the established update sequence. This is the
ordinary services update, with its previously recorded service/node effects;
it is not asset-only or permission to reset/recreate the cluster. Retain prior
package/closure/config receipts and use normal rollback/forward recovery for
partial effects. Stop on changed unrelated inputs, unavailable source files or
an ordinary transition refusal; do not weaken guards or grow a runtime project.

## Corrective visual brief: theme geometry parity and quiet login footer

**Sufficient for lead release; owner0 implements.** The user's latest correction
supersedes the font-enlargement brief below: dark text/tables are too large,
the taller dark header moves the menu, the content/sidebar gap wastes space,
and login theme controls above the logo are distracting. Requested control
order is Auto → day → night, implemented with existing localized Auto/Light/Dark
labels and unchanged `auto/light/dark` values. Prior navy remains a lead
assumption, not user approval. Current source baseline is
`1a4292f2e111ea36cc8eef3b7d657b2659aff558`. This package does not interrupt or
change the lead's in-flight API activation or authorize a runtime operation.

**Evidence and cause within this scope.** Architect viewed the user image
directly from its upload location; it was not copied into session/versioned
artifacts. It shows the controls above the prominent logo and a tall narrow
OAuth card. Owning `oauth2_authorize.erb` places controls before branding in
`col-sm-6 col-lg-4`; `appearance.css` adds a fixed110px brand region plus16px
bottom margin. PHP's actual light `main.css`/`scheme.css` owns a0.8em/1.5 body
with Calibri/Helvetica/Arial fallback,100% tables and3px7px cells. Current dark
theme overrides body font,16px content,8px10px cells, input sizing, header logo
margin/version line-height, navigation padding/weight and other spacing. Those
are concrete theme-switch geometry differences. Existing9ec light/dark form
captures corroborate them; they are historical evidence, not current live
pixel proof. No further status-palette comparison is required.

### PHP: one layout and type scale, colors vary

Owning edit is `webui/public/template/css/theme.css`. Remove theme-specific
typographic/layout overrides so both modes inherit the existing **light**
baseline from `main.css` and `scheme.css`. Do not promote the larger dark rules
into shared styles. In particular:

- Body/content/sidebar/header/footer/transaction fonts use the same light
  family, size, weight and line-height. Revert dark16px content and the earlier
 14px body/13–16px sidebar overrides. Headings use existing light percentages,
  weights, spacing and border widths (h1 160%, h2 140%, h3/h4 120%); no new font
  scale or dark-only letter-spacing. Preserve near-white dark heading/text
  colors through their existing tokens.
- Tables inherit100% font-size, normal15px vertical margins,3px7px cells and
  owning1px border geometry in both themes. Remove dark8px10px/5px6px padding
  and transaction font/margin overrides. Keep dark table-heading backing
  `#111f33`, ordinary stripe/hover and all explicit success/warning/error row
  and `td` fills. No color-only rule may introduce a different border width.
- Forms/buttons inherit the current light dimensions/fonts: remove dark-only
  min-heights, padding, line-height, box-sizing and widths. Retain dark color,
  control-border, placeholder, disabled and focus rules. If a necessary control
  boundary needs explicit border width/style, use its existing light computed
  width/style for both modes, not a larger dark control.
- Restore light header metrics in both modes: `#header`10px vertical padding,
  `#logo`3px bottom margin and existing border, ordinary version/language row;
  remove dark38px line-height/min-height and extra logo margin. Navigation uses
  light10px20px anchor padding, bold weight and existing border geometry;
  retain dark colors/active indicator without adding top/bottom border height.
  Apply the same rule to dropdown/account menus, sidebar headings/lists,
  transactions, tips, perex and footer: retain owning light metrics, dark color
  overrides only. Keep perex's ordinary position/action feedback and5px bottom
  border geometry instead of a dark-only3px left border.
- Necessary common exception: PHP native theme targets are32px squares on fine
  pointers and44px coarse, with16px icons,4px gap and1px border-box tile edges in
  **both** modes. Fieldset padding/border are0; no extra dark group surround or
  height. Existing selected/focus/forced-color cues remain within that box.
  This small common target correction must not revive the38px dark-only row.

Keep the existing shared rounded cards. The current1150px wrapper contains
820px content and300px sidebar, leaving30px between their border boxes. Set
content to**838px** and keep sidebar**300px**, giving a**12px** gap in both
themes. Preserve current shared content-in20px/sidebar16px padding,8px radius,
20px top/24px bottom outer spacing, border-box sizing and visible overflow.
The18px reclaimed width goes into content, not outside whitespace. No new grid,
responsive conversion or width expansion: preserve the incident-page exception
and print rules. Ordinary narrow PHP retains its honest horizontal viewport.

PHP markup is `webui/template/template.html`: it **already** renders Auto,
Light, Dark in that order. Preserve it; a no-op reorder is unnecessary. Do not
move the PHP application-header controls into its login form. The footer request
applies to the authentication cards shown by the user.

### OAuth and recovery: logo first, controls last

Owner0 edits these exact API files:
`api/lib/vpsadmin/api/authentication/oauth2_authorize.erb`,
`password_recovery.erb`, `assets/appearance.css`, and
`assets/appearance_controls.erb` (paths share the same authentication directory).

1. Move the single `Appearance.controls` call in OAuth to the end of
   `article.card-body`, after the entire form including Cancel and after the
   optional recovery/support paragraph. Move the recovery-template call to the
   end of `main`, after its complete state-dependent content/forms/return links.
   Keep the controls outside all forms. Branding is first visible card content;
   no absolute/fixed overlay or secondary strip above it.
2. Reorder the shared ERB mapping itself to `auto`, `light`, `dark`; retain
   native radios, icons, labels, names/values, legends, tooltips and hidden
   attribute. No CSS order/reverse trick and no translation/key changes.
   `Appearance::PREFERENCES` and JS validation order need not change. Actual
   `webauthn_register.erb` is light-only and has no appearance controls/head;
   do not add a theme system or touch it for this request. WebAuthn phases inside
   the OAuth/recovery pages use the same relocated shared controls naturally.
3. Controls become a centered quiet footer row: transparent fieldset/background,
   no enclosing panel/border, margin12px0 0, padding0, gap4px. Keep32px fine/44px
   coarse labels and16px icons. Idle icons use muted text; hover may use the
   existing raised color. Checked state uses its visible1px boundary without
   a filled raised tile; focus retains2px outline with2px offset and forced
   colors retains its non-color selected cue. No layout shift on selection.
4. Compact the actual OAuth shell in **all** themes: replace the responsive
   `col-sm-6 col-lg-4` sizing with `col-12 mx-auto authentication-column`, whose
   shared max-width is32rem, retaining Bootstrap's15px column gutters. At a
   default16px root this gives an approximately482px card rather than the
   approximately350px desktop card; on a390px viewport it keeps15px side space.
   Body top margin becomes24px instead of40px. Keep ordinary Bootstrap form
   font/input/button dimensions and card-body1.25rem padding; no giant headings
   or manual font enlargement. Change title bottom spacing from `mb-4` to `mb-2`;
   scope OAuth separators to12px vertical margins and help-paragraph bottom
   margin0. Leave Cancel as its native existing action.
5. In shared appearance CSS replace fixed110px brand height with natural height
   and12px bottom margin. Keep the bundled logo's322×77 aspect and maximum
   available width; cap configured logo images at80px height without stretching
   or clipping, with automatic width/height and max-width100%. Preserve both
   configured logo choices and their actual serving routes. The logo remains
   larger and visually stronger than footer icons. Recovery retains its existing
   standalone max-width/field dimensions; only the same brand spacing and footer
   placement change there. No new generic card/layout abstraction is needed.

The shared two themes must have equal layout metrics for the same content;
color-scheme/palette alone may differ. Preserve original Bootstrap LIGHT submit
normal/hover/focus/active/disabled states and standalone light button styling.
Keep incoming-theme priority, Auto/OS tracking, hidden-until-JS/no-JS behavior,
storage, form fields, CSRF, client/state/PKCE, return handoff, auth/MFA/recovery
semantics, help and Cancel unchanged. No appearance-JS/controller changes are
needed. This template/style diff changes no declared API contract or migration;
record the exact final diff assessment, without client/schema regeneration.

### One implementation/check package and operational boundary

Owner0 owns the above candidate files and nearest existing tests. No edit in the
live-mounted primary: primary and auxiliary currently share1a42, but the next
candidate stays isolated until lead releases its refresh. Preserve all private
ignored inputs. Do not modify the in-flight activation inputs, tuples or recovery
artifacts; its completion is independent of this source package.

Quick checks are normal hooks, PHP/ERB parsing/rendering, explicit/Auto-dark CSS
equivalence and the existing actual-render preparation/integrity checks
(`render_auth.rb`, `lib/mock-auth.test.cjs`, existing appearance/recovery specs)
for changed markup. Reuse those owners, not copied HTML. Add a small meaningful
parity assertion to the existing `tests/playwright/webui/specs/theme.spec.cjs`:
same page/viewport/content, compare Light/Dark/Auto-dark header bottom/nav position,
representative table cell font/padding/height, content/sidebar widths and12px gap;
allow at most1px rounding. Include guest/member/admin header roles already in
that script. This catches the reported movement, rather than only color ratios.

In existing `specs/auth.spec.cjs`/actual-render checks, assert native DOM order
`auto/light/dark`, brand before form, controls after form/help, keyboard traversal
and selected/focus cues. Verify existing desktop and narrow auth fixtures fit
without horizontal clipping and have equal light/dark layout; no arbitrary
fixed overall height when error/MFA content differs. Existing light-button,
hidden/no-JS, form/Cancel and protocol assertions remain intact. PHP order is
already correct; update only genuine expectation differences. After committed
quick-pass source and independent review, nearest whole existing scripts are
`webui#theme` and `webui#auth`; ordinary CI selector may additionally require
transactions/other consumers and those obligations remain. No new test harness,
all-page audit, live account action or repeated full native auth campaign.

Compare existing representative captures in the ordinary test run; stronger
contrast is retained through existing dark text/heading colors, not enlarged
geometry. Record real content/sidebar/capture impact in the existing KB
assessment without starting a KB campaign. Owner1's old visual-source checks
stay held until lead accepts the successor criteria. Later preview refresh and
actual served-source verification follow owner3's existing supported update/
new-stock A5cd binding/recovery path after separate release; no ad-hoc server,
hotpatch or new deployment framework. Lead owns acceptance, review and refresh.
Architect performs no implementation/runtime action and stops at sufficiency.

## Superseded PHP contrast follow-up, 2026-12-11

The larger dark typography below was implemented at1a42 and is superseded by
the user's geometry-parity correction above. Retained for decision history only.

User steering is exactly: **"seems to me that the dark theme in vpsf-status has
better contrast than the php webui"**. This requests a clearer PHP presentation;
it is not approval of the earlier navy assumption or a new palette, responsive
layout or OAuth redesign. The prior recovery design is closed; boot/source
selection remain held independently. Owner0's candidate is published
`4c15b7fc6ac3125d5defb7e7744cb754fbc142cb`; primaryB17 is unchanged.

**Bounded comparison.** Read status8e17 `public/status.css`, `templates/layout.tmpl`,
`index_header.tmpl` and `status.tmpl`; PHP4c15 `theme.css` plus its owning
`main.css`/`scheme.css`; and the three existing9ec CI images
`theme-visual-guest-en-dark-os-dark.png`,
`theme-visual-member-overview-en-dark-os-light.png` and
`theme-visual-member-form-en-dark-os-light.png` under
`b-visual-20261211/ci-resume-2003/vpsadmin-test-logs-48855903675-1/os-test-webui-fd1a3b33/theme-visuals/`.
Read-only comparison confirms current PHP theme.css equals both9ec and4c15
(SHA-256 `ecc127bfb1326b836b9c53aea7cd35efa820e866189d33439e2cb19b98102e58`).
These are packaged-fixture candidate captures, not current live-preview or
deployed-status proof. The exact view the user compared is not established.

| Actual role | Status8e17 | PHP4c15 and observed candidate presentation |
| --- | --- | --- |
| Ground/panel/raised | `#111f33` / `#1f3959` / `#294565` | Identical values; PHP has large content/sidebar panels containing further tables, whereas status places section headings on the page ground and tables on their own panels. |
| Reading text/hierarchy | `#f8fafc`, Bootstrap normal reading size (1rem/16px default); h1/h2 1.5rem/24px; table headers .875rem/14px bold | Same text color, but content14px, h2 18px and inherited -1px h2 letter spacing. Captures show smaller, tighter section text. |
| Secondary information | `#c3cede` for timestamps, metadata, footer and control legends | Same muted value also applied to13px sidebar section headings, demoting navigation/transaction titles; transaction table is12px. |
| Tables and boundaries | Ordinary cells/header use panel, distinct2px header rule; semantic rows have their own fills; tables are separated by page ground | Raised `#294565` headers, `#243f5e` striping and panel cells share a narrow tonal range inside the same panel; numerous1px `#7186a2` grid/section rules compete with small text. |
| Accent/semantics | Orange link/focus `#ffb16c`; green/yellow/red state roles, blue information role | Intentional sparse blue link/focus `#8ab4f8`; semantic state roles already distinct. Matching the background tokens does not reproduce status's typography, grouping or warm/cool accent contrast. |

The captures support a **hierarchy/role-use correction**, not a claim that the
base navy palette is wrong or that passing4.5:1 settles the user's perception.
Do not brighten every border or introduce saturated fills to compensate for
small text. Keep the rounded shared cards and current surface values; improve
reading size, promote sidebar titles and give PHP's nested table headings a
clearer dark backing. Status is a reference for hierarchy, not a literal clone.

**Owner0 implementation package: PHP CSS only.** After lead acceptance, edit
`vpsadmin-visual/webui/public/template/css/theme.css`, identically in explicit
dark and Auto-dark blocks:

- Set `#content` reading size to16px with the existing1.5 line-height. Keep the
  surrounding body/header/nav/footer sizing; form controls already inherit the
  content font. Keep h1 at24px/600. Set content h2 to20px/600 and h3/h4 to18px/600;
  use normal letter spacing for content headings so the legacy -1px h2 rule
  cannot compress them. These sizes preserve the existing fixed-width hierarchy.
- Give `#aside`14px reading text and its h3 titles16px/600 in
  `var(--vpsadmin-heading)` (`#f8fafc`), replacing muted title color. Keep genuinely
  secondary metadata/placeholders/footer muted. Set the transaction table to13px
  and retain its existing padding and width; no new sidebar structure.
- Change only the dark `--vpsadmin-table-heading-bg` mapping from raised
  `#294565` to the existing page/input-well `#111f33`, retaining heading text
  `#f8fafc`. This includes existing inline heading-cell/section consumers of that
  token. Use700 weight for actual table `th` in the existing main/transactions
  selectors. Keep panel/alternate/hover fills, decorative/control borders and
  state-specific row/td overrides unchanged. In particular, do not overwrite
  done/ok, queued/pending/warning or error/failed backgrounds with a generic cell
  fill. This is a PHP table-role adjustment, not a shared surface-token change.

No markup, JS, labels, storage/auth behavior, dependency, schema, migration or
API asset change is needed. OAuth has no PHP sidebar/table hierarchy and already
uses the shared panel/text roles; there is no concrete parity reason to alter
it. Preserve original Bootstrap LIGHT button states, compact native theme
controls, all light/print styling, the1150/820/300 layout and incident-page
exception. No status/C/A/provider/runtime edits. The four ignored primary inputs
remain untouched; this package stays in the auxiliary candidate.

**Acceptance/check selection.** Owner0 supplies the small final diff, identical
explicit/Auto-dark rules and ordinary declared quick checks/hooks. No new test
harness or exhaustive audit. After committed quick-pass source and independent
review, use the existing whole `webui#theme` script, with its ordinary guest,
member overview/form, perex, keyboard/focus, no-JS and print coverage. Compare its
existing guest/overview/form captures against the three retained9ec images at
the same viewport: visibly clearer sidebar titles and table heading/body
hierarchy; normal readable text, fitting inputs and no new clipping/overlap;
unchanged light cards/controls. Existing actual text/control contrast assertions
remain, but do not claim they alone establish visual improvement. No artificial
per-property assertion inventory is required for this cosmetic adjustment.

Owner0 uses ordinary CI selection for the changed path and retains any selected
transactions coverage (real inserted semantic row) and other required scripts;
the4c15 PASS receipt stays attributed to4c15. No duplicate whole auth campaign,
new native account/guest/browser action or site-build campaign is required by
this PHP-only delta. Record visual KB impact against the existing sidebar and
content/table crop assessment; no labels/routes changed, but old media is not
newly qualified. Leave contracts/pins/publication held unless separately scoped.

Recovery/preview refresh remains under the accepted operational boundary and
lead release. Reuse the existing visual driver after actual successor assets are
proved; do not hot-edit mounted primaryB17, boot the lost runner, replay seeds or
claim deployment from these captures. Owner0 owns source/check evidence, lead
accepts release and invokes review, owner3 retains recovery/refresh. This brief
is sufficient; stop the design pass here.

## Current visual revision: status surfaces and quiet controls, 2026-12-11

**Lead accepted and released geometry, compact native controls and original
light-button restoration; dark values below are released under the lead's stated
status-style navy assumption.** This user-requested
revision supersedes the earlier palette freeze and light-container restriction
only in the boundaries below. Preserve the historical design/evidence at its
original heads. Owner0 owns implementation from clean B
`17a4d7d01494ae11cf53a9c88aa276cef7a38b36` in the lead-authorized auxiliary
worktree `worktrees/2026-11-26-oauth-dark-theme/vpsadmin-visual`, branch
`2026-11-26-oauth-dark-theme-visual`. The primary B worktree/ref remains unchanged:
it is the running PHP source mount, so editing its CSS would expose unreviewed
changes on reload. No A/C/status/configuration/provider/runtime/data/credential
changes or API-override activation are part of this source package.

**Reference and correction.** Read-only status reference is locally published
`vpsf-status` `8e17ccb9728bed308bbe7d67126eb84dfdf8a81c`,
`public/status.css` and `templates/layout.tmpl`. Its actual dark page/panel/raised
colors are `#111f33/#1f3959/#294565`, with orange links; it is blue-tinted, not
graphite. The user liked graphite and requested a palette closer to status with
blue used sparingly; the user did not explicitly require neutral graphite.
The earlier wording overstated that preference. The optional choice between
status-like navy and graphite received no reply after more than 60 seconds;
this is not a user answer or approval. To follow the explicit status reference,
lead stated the working assumption of status-style navy surfaces with restrained
bright-blue emphasis and released the values below. The user may still choose
graphite later. This maps the actual reference's surfaces/text while intentionally
using sparse blue accents; do not claim a complete literal palette copy or
current deployed-status equivalence.
Owner0 traced the unsolicited light submit recolor to API appearance commit
`5adb841e`: a global primary-button rule reused the earlier brown link/focus
token. The earlier table did not request that button recolor; there is no user
requirement justifying it. Lead accepted restoring the owning original light
styles. Do not retain or rationalize that expansion.

### Visual roles and concrete changes

Use these shared dark role values and row mappings for PHP `--vpsadmin-*` and
OAuth `--auth-*` under the stated assumption. Keep the two owning stylesheets
rather than introducing a shared
package, generator or theme framework. Explicit dark and auto-with-dark-OS must
resolve identically; explicit light must win over the OS.

| Role | Dark value and use |
| --- | --- |
| Page ground | `#111f33`; PHP column area and OAuth body, from status8e17 |
| Main/sidebar/card surface | `#1f3959`; same surface in both applications, from status8e17 |
| Raised/hover surface | `#294565`; secondary controls, selected theme tile, table headings, from status8e17 |
| Header/input well | `#111f33`; PHP header/nav and text inputs; OAuth text inputs |
| Main text/headings | `#f8fafc`, from status8e17 |
| Secondary/placeholder text | `#c3cede`, from status8e17; keep opacity 1 for placeholders |
| Decorative separators | `#7186a2`, from status8e17; cards and table rules |
| Interactive-control border | `#8fa2bb`; stronger than the decorative border for control identification |
| Link/focus/accent | `#8ab4f8`; link hover `#bad3fa`; no large bright-blue fills |
| Primary OAuth action | `#8ab4f8` background with `#111f33` text, effective dark only |

Map PHP alternate rows to `#243f5e`, hover to `#294565`, disabled background to
`#294565`, and informational panel background to `#294565`. Preserve
existing success/warning/danger and activity semantics/colors unless an actual
contrast failure needs a narrow correction. OAuth success/error feedback keeps
its owning semantic colors. Keep text readable and button states distinguishable;
do not apply one hover rule to every button or recolor status information blue.
For changed dark roles, new controls and changed light containers, normal text
must meet 4.5:1 and relevant control/focus indicators 3:1 against their adjacent
colors. This is not a blanket claim about every existing control. Restored
Bootstrap 4.3.1 light-primary states remain the upstream baseline: if owner0's
actual-source measurement confirms white on `#007bff` at about 3.98:1, record that
retained limitation rather than recolor it. Do not change third-party CSS/version,
redesign the light primary, or add a check campaign/blocker to satisfy this
internal target. Soft decorative card borders need not meet control contrast.
Static sRGB contrast calculation against the lightest dark surface `#294565`
gives text 9.41:1, muted text 6.19:1, blue links/focus 4.67:1 and control border
3.77:1. The original status border gives only 2.64:1 there, hence its separate
decorative role. Primary text on blue is 7.86:1. These role calculations do not
replace the already planned check of actual rendered states.

**PHP containers in both modes.** Prefer CSS-only changes in
`webui/public/template/css/theme.css`, using the existing `#cols`, `.main`,
`#content`, `#content-in`, `#aside` and `#perex` structure. In screen/projection,
give `#cols` a light ground `#f4f4f4` or the dark page token; remove the repeated
aside image/continuous white background from `#cols .main`. Both `#content` and
`#aside` get border-box sizing, an 8px radius, a 1px decorative border and the
same surface (light `#ffffff`/border `#d4d4d4`, dark roles above). Keep the 1150px
outer width, 820px content and 300px sidebar with their existing gutter/floats.
Use the existing dark outer spacing (20px top/24px bottom) in both themes;
content-in padding 20px and sidebar padding 16px. Remove the sidebar's old
one-sided padding/image treatment and let its first heading align within the
panel. No extra nested cards, new DOM wrappers or layout framework are needed.
Preserve light typography, table colors and ordinary forms beyond this requested
container treatment; keep existing dark typography and table/form sizing.

Keep overflow visible for focus, menus and ordinary content; do not clip the
whole card to obtain rounded corners. Round the perex's exposed top corners
without changing its normal location, message, feedback color or action behavior.
Sidebar headings, links, help, fragments and transaction table remain in the
same existing sidebar, with room for their actual contents. Preserve the
incident page's existing narrow-layout exception, right-side header controls,
language/account controls, file-backed/bundled branding and full-width footer.
Print remains unchanged. This is not a general responsive conversion: ordinary
PHP still has its legacy 1150px layout; narrow captures must disclose horizontal
overflow and use a viewport crop, not assert a responsive fit.

**OAuth light identity.** In
`api/lib/vpsadmin/api/authentication/assets/appearance.css`, remove light
primary-button recoloring and scope custom primary states to effective dark.
Let the existing Bootstrap 4.3.1 stylesheet own OAuth light `.btn-primary`
normal/hover/focus/active/disabled states. Let the standalone recovery and
WebAuthn templates retain their own ordinary light button rules, including their
existing blue. Inspect generic `input:focus`, `button:hover`, `.button` and
`:focus-visible` selectors for light-primary leakage; scoping only the first
primary selector is insufficient. Preserve visible native focus, not a new
brown primary outline. No new light palette, CDN/version change or template
button replacement. Existing light appearance elsewhere stays unchanged.

**Compact accessible OAuth theme controls.** Keep the current fieldset at the
card's top right before branding, without absolute positioning or a new menu.
Use 32px square border-box choices and 16px icons on fine pointers; 44px targets
on coarse pointers, with a 4px gap and a 4px bottom margin. This intentionally
replaces the former universal 44px OAuth tile size; 32px remains above the 24px
minimum target size. PHP target behavior is unchanged. Use muted neutral icons,
transparent idle backgrounds, a subtle raised hover/selected background, 6px
radius, and a visible selected border; reserve blue for keyboard focus rather
than a large saturated selected tile. Keep a 2px focus outline with 2px offset,
and a non-color selected boundary in forced-colors mode. Native radio inputs
should cover their label targets, retaining pointer focus, Tab/arrow behavior,
checked state, translated legend/names/tooltips and Light/Dark/Auto. Keep the
existing hidden-until-enhanced behavior and OS change tracking. CSS should be
sufficient; `appearance_controls.erb` is allowed only if required for this target
geometry. No appearance JavaScript, preference storage, request parameters,
login/session/redirect/state/PKCE, return handoff or authentication changes.

### Implementation, checks and preview boundary

Owner0 owns the two stylesheets, the narrowly conditional controls markup, and
affected existing visual assertions/evidence. Prefer updating existing checks;
do not add a new browser harness. Quick work covers final diff/declared hooks,
effective-dark/auto equivalence, primary-selector leakage, measured contrast and
existing API appearance/render and PHP theme guardrails that consume the changed
assets. If a template changes, include its normal syntax/render check. Record
the exact base/head/files and source-based API assessment: CSS/control geometry
changes no declared routes, resources, parameters, client schema, persisted
state, dependencies or migrations; no schema export/client regeneration follows.

Final independent review follows committed intended changes and quick checks,
before longer checks. Run the nearest whole existing packaged `webui#theme`
script for changed PHP visuals; retain ordinary CI selection obligations, with
affected actual-renderer coverage for shared auth CSS. Reuse unchanged auth
semantic evidence at its historical scope: a CSS revision alone does not require
another full native login/MFA/recovery campaign, the earlier site build campaign,
or C artifact rebuild. Do not silently drop a required selected check; owner0
reports the exact existing selector result and any additional applicable check.

After the separately accepted refresh, use the established native browser
transport/profile and existing drivers for one bounded visual batch: matching
desktop PHP guest/content/sidebar and real OAuth entry in light/dark; Auto under
light/dark OS, selection persistence/reload, radio keyboard/focus and coarse
targets; a representative form/table and ordinary perex; and narrow PHP viewport
plus OAuth layout. Compare light primary normal/hover/focus/disabled/active
styles to the unchanged owning Bootstrap/template rules. Capture no credential
entry or secret-bearing URL. If existing accepted sessions provide authenticated
PHP sidebar content, reuse them within the lead's browser window; do not seed,
reset or add login flows for screenshots. Actual source/served-asset attribution
is necessary; a screenshot of old assets does not qualify the revision.

KB impact is **visual and potentially real**, despite unchanged labels/routes:
owner0 identified contracts `80dcb9796fe94d11136646cc951420aba860178b`
`scenarios/console.cjs` crops using `#aside > h3`, the boot-button ancestor table,
and `#content-in`. Owner0 records final CSS/crop impact and affected existing
bilingual screenshot concepts (including rescue-mode/console boot); do not claim
no impact from unchanged semantic fingerprints. Any required contracts/capture
follow-up is reported to lead under the existing workflow, not silently started
as a new campaign or made a prerequisite to independent B source edits. No KB
publication, contract pin or label/translation rewrite is authorized here.

**Refresh is separately held, owned by owner3.** Known consumers differ: PHP
external CSS/templates follow the primary mounted source; API `Appearance.head`
reads assets relative to its loaded immutable B package. Host CSS edits cannot
refresh that API. The shortest faithful candidate must therefore use the existing
normal packaging/native preview route and bind both actual consumers; a PHP-only
reload cannot claim the uniform revision. Owner3 establishes the exact supported
minimum update and recovery using current receipts, preserving running guests,
the active HaveAPI override and its exact original-unit/bundle guards. Changing
the API package invalidates old package-dependent override/rollback guards until
reconciled. No live-mount copy, guest CSS shim, alternate server, provider edit or
unreviewed unit restart is implied. Lead accepts that scope/lifecycle disposition
and reviewed update before activation. Keep original mounted B17, runtime, A/C,
roots, credentials and recovery artifacts intact meanwhile. This operational
dependency does not block the isolated visual source package.

Owner3's completed static feasibility narrows the choices: an approved primary
source switch would expose PHP CSS on reload without a build, but retain old
packaged vendor/revision metadata and leave OAuth unchanged. The sufficient
combined route is the existing public
`vpsadmin-devcluster update 2026-11-26-oauth-dark-theme services`, after publication,
selection and lead release of the final B successor. It preserves guests/disks
but is **not asset-only**: it builds/copies/switches the selected services system,
restarts API and runs the provider's existing post-seed pool/runtime preparation
and nodectld restart. Public `refresh` is nodes-only and does not solve this.
No new E pin or provider change is needed merely to select native B assets.

Before that operation, owner0/3 must prepare the existing targeted overlay
restore/stock-baseline boundary and the new package-dependent override binding
for review. The old override fixes old `skdr` code via its Puma rackup and would
keep serving old auth assets if left in place. Freeze the new unit, package,
WorkingDirectory, Puma config, Ruby environment/Gemfile and source identities;
prove the alternate bundle against them with the same exact A5cd source, and
retain both recovery tuples. Lead must explicitly accept the ordinary update's
additional service/state effects and sequencing before activation. Exact new
outputs/cost remain unknown until the accepted B successor is selected. Verify
actual API/PHP asset consumption and changed unit/override bindings afterward;
reuse A/C/other-guest evidence only where exact input/consumer identity survives.
No restart, update, rebind or other runtime action is released by this brief.

**9ec host-preparation input correction (source-only disposition).** Owner3's
existing `visual-refresh-20261211-9ec1/plan.json` retains the failed comparison;
do not replace its evidence or build its unvalidated source derivations.
The retained OS source is
`/nix/store/af8m6pnax4h9rspw02q4my2m1x1d402b-source`, revision
`762597fcd54f39d3128528744f5b936673adf2ef`. Its lockfile's
`nodes[root].inputs.nixpkgs` points to **`nixpkgs_2`**, locked to
`1a679097240bd2402722c2ee3340320ee9b770c5`, NAR
`sha256-rrW2cA6jM5VYd2NOOsqf+MhcY+SbEPWKqzGN5HQ7pIY=`. The node literally
named `nixpkgs` at `e4bae1bd...` is impermanence's transitive dependency, not
the OS-root package input. Its restored source is not proof of the native
services package context.

The existing public chain establishes the selection: provider3imi
`dev-clusters/vpsadmin/flake.nix` follows `vpsadminos/nixpkgs`, passes its outPath
to OS `tests/make-test.nix`, and that file selects the same tree's
`nixos/lib/eval-config.nix` for services. It does not forward the test runner's
overlaid package set as `specialArgs.pkgs`. NixOS constructs its module package
set; B `nixos/modules/vpsadmin/main.nix` contributes the OS Ruby overlay followed
by B's `nixos/overlays/default.nix`, with explicit B revision. These are the
overlays already used in owner3's small expression. The demonstrated mismatch
is the wrong lock edge, not a demonstrated need for a new package accessor.

Owner3 can correct only the input binding in the existing source-only and
declared-packages expressions, preserving the existing constructors:

```nix
osPath = /nix/store/af8m6pnax4h9rspw02q4my2m1x1d402b-source;
os = builtins.getFlake ("path:" + toString osPath);
nixpkgsPath =
  assert os.inputs.nixpkgs.rev == "1a679097240bd2402722c2ee3340320ee9b770c5";
  os.inputs.nixpkgs.outPath;
# Existing pkgs construction, with each checkout's immutable flake outPath:
overlays = [ (import (osPath + "/os/overlays/ruby.nix")) ]
  ++ (import (source + "/nixos/overlays/default.nix") {
    vpsadminRev = revision;
    vpsadminosPath = osPath;
  });
pkgs = import nixpkgsPath {
  system = "x86_64-linux";
  config = { };
  inherit overlays;
};
```

This is a statically justified correction, not an evaluated equivalence claim.
Owner3's authorized preparation first binds the exact input revision/NAR and
compares old17 `pkgs.vpsadmin-source` with retained native drv `1bfvqa8...` /
output `g84z5...`, stdenv `z3mnb...` and Bash `8fav...` (5.3p9). If equal, keep
source-first realization with `allow-import-from-derivation=false`; then compare
old17 API with retained drv `rbmh...` / package `skdr...`, and use the same
construction for reviewed `9ec1ccacd34bc1ca08e4115b5b864014297b654c`.
`pkgs.vpsadmin-webui pkgs` remains curried and may be forced only after its
`${vpsadmin-source}/webui` input exists. No guessed flake API output, missing
`packages/default.nix`, module edits or alternate source filter are needed.

**Subsequent owner3 result:** after lead restored the exact `cyvx`/`1a679097`
input, owner3 verified its NAR/root and the single corrected old17 comparison
passed all four identities above. Evidence is
`visual-refresh-20261211-9ec1/old17-native-baseline-result.json`, against source-only
expression SHA prefix `c9b3bd83`. This closes the source-package context mismatch;
it does not establish API/PHP package equivalence or realization. No source
output was realized and no new9ec attribute was evaluated. Further host builds
remain held by lead pending owner0's classification of API specs run
`48855903314`, attempt 1; this receipt does not release them. The original
wrong-context evidence remains retained. No further context investigation is needed.

**Later source-first/PHP clarification:** lead subsequently released source
preparation after classification of that CI failure as DNS infrastructure (not
a green CI claim). Owner3 reports both old17 and new9ec source outputs realized
and rooted. The old17 PHP evaluation still refuses with IFD disabled because
`${vpsadmin-source}` carries derivation-output context even when its output is
present. Mere output existence was therefore an insufficient condition above.
The sufficient host-preparation binding is the existing curried
`packages/webui/default.nix` constructor with its explicit `vpsadmin-source`
argument set to the **literal, already-realized source store path**, then applied
to the unchanged `pkgs`. Use the same immutable B source for the constructor:

```nix
php =
  assert toString realizedSource == pkgs.vpsadmin-source.outPath;
  (import (source + "/packages/webui/default.nix") {
    vpsadmin-source = realizedSource;
  }) pkgs;
```

Here `realizedSource` is supplied as the exact literal `g84z5...` old17 output
(then `mk86h...` new9ec output), never derived by interpolating the derivation or
discarding string context. Owner3 binds that literal to the recorded realized
deriver/NAR and retained root before evaluation. The comparison alone proves
the name, not the contents; retain those realization receipts. Keep
`allow-import-from-derivation=false`, the constructor body, `noDev=true`, package
context and source contents unchanged. This explicitly imports a prepared input
without allowing evaluation to build it; it does not change product packaging.
One old17 PHP derivation/output comparison must match the retained native
`sdkk` producer before using the same binding for new9ec. A mismatch stops the
optional prebuild; no context-discard variants or new package family. API
identity comparison remains independent. Actual new native consumer binding,
bundle/recovery review and activation remain separate; this clarification
authorizes no guest/runtime action.

If the exact input is unavailable or that bounded comparison reveals another
material difference, stop prebuild rather than vary constructions. Per lead's
scope disposition, separate flat-package reproduction is optional preparation,
not an additional preview gate. The sufficient supported fallback is the
existing maintenance sequence: reconcile old overlay rollback while primary
B17 guards still hold; select reviewed9ec; run the ordinary public services
update under lead release; consume its actual new stock packages/unit outputs
to prepare and review the same-A5cd bundle/rebind and recovery. This retains
VMs/disks and the already disclosed service/state effects. No action in that
sequence is authorized by this source-only clarification. Existing source/CI
work remains independent; architect performed no evaluation, fetch, build,
root change, helper, guest or source-selection action.

## Current resumption: PHP continuity and development preview, 2026-12-11

This section supersedes earlier PHP isolation, baseline and deployment limits.
The user requests rebasing all our feature repositories onto current defaults,
taking over the completed PHP dark theme, connecting PHP guest → API login →
PHP return appearance, and deploying to our vpsAdmin development cluster for
inspection. Default-branch integration, production deployment and HaveAPI release
publication remain outside the authorization. Existing file-backed logos, finite
API asset routes, bundled fallback and no `core.logo_url` fallback remain intact.
Older design and receipts below retain their exact historical applicability.

**Source takeover and reconciliation.** The source session
`2026-12-10-php-webui-dark-theme` is ordinary (no sensitive-session marker in the
workspace sensitivity registry; its tracking is not excluded). It was read only;
no peer messages or mutations are authorized. Take the final four-commit PHP
series from base `1af7d0411915efb5d3f6d46b6843b357e337f489` to
`deacc1fc26872afe1c532aadddd5ceb28b6972ca`, including its approved graphite
palette, right-aligned controls and full-width dark footer. Do not recover the
rejected older palette. Preserve authorship/source attribution and keep our
continuity change separately reviewable. Owner0 reports import/rebase successor
`d61e205de0f5fb742187c1db3241e47d44f34172` atop fresh vpsAdmin default
`e2f040390e5b8052ed2519f24ac1b1614e0cd0ac`: canonical regeneration resolves
the compiled gettext conflict; upstream storage and imported theme test
allowances both survive. This is source reconciliation, not new runtime proof.

**B/PHP implementation brief is sufficient and independent of cluster setup.**
Owner0 owns the existing B feature, imported PHP files, PHP continuity and its
focused regression/browser tests and documentation. Concrete continuity files
are `webui/{pages/page_login.php,lib/login.lib.php,public/index.php,
public/js/theme.js,template/template.html}` and the existing OAuth callback and
theme tests/CI selection where required. Reuse an existing small helper location;
no new UI framework, preference service, callback page or shared-domain cookie.
Keep the imported CSS/presentational/form changes unchanged except a demonstrated
integration conflict. Preserve ordinary PHP perex errors and navigation/layout.

PHP's canonical browser preference remains `vpsadmin.webui.theme`: only `light`
and `dark` are stored; absent/invalid means `auto`. Automatic appearance follows
the OS without persisting its resolved color. Keep the early pre-stylesheet
reader, native radio controls, translated names, keyboard/focus behavior and
44-pixel targets before and after login. First-time guests render in auto and
use the existing login form; do not introduce automatic login on visiting a
public page. Storage denial must not prevent rendering, selection or login.

At ordinary PHP login entry, augment the existing form with the current bounded
preference; its no-JavaScript/default value is `auto`. Existing login links on a
rendered page may carry that preference through the same small helper. A direct
login URL without a supplied preference defaults to auto; PHP cannot read
origin localStorage before a browser page has run. Do not add a handshake page
or delay server redirects merely to discover it. Normalize scalar input to
`light|dark|auto` and pass `theme` plus independent `theme_return=1` through the
released PHP client's existing `requestAuthorizationCode($queryParams)`.
Preserve `ui_locales`, account selection and all normal OAuth parameters.
Keep the initiating preference beside the existing pending PHP session, not
inside OAuth state, the PKCE verifier or the registered redirect URI.

The existing PHP client continues to validate/consume state and PKCE and perform
the code exchange. A returned theme is eligible only in the matching successful
callback after native `requestAccessToken()` succeeds. Read only scalar enum
values; missing/invalid returned theme falls back to the saved initiating
preference. Missing/invalid pending preference cannot create a cosmetic handoff.
Clear stale handoffs on new login and failure; never apply theme from an OAuth
error, bad state, failed exchange, failed PHP login setup or unrelated query.
Do not intercept or weaken native authentication exceptions.

`loginUser` currently destroys/restarts the PHP session, initializes user/API
state, touches the user, and redirects. Pass the validated cosmetic result as
an optional argument across that existing boundary. Write a one-use session
handoff only after all fallible login initialization/touch succeeds and before
the existing local redirect. Keep it bounded to selected preference and a
server-created expiry of 120 seconds; retain no code/token/state/URL in it.
On the next rendered authenticated PHP page, remove the handoff from the session,
validate expiry/enum, and expose only the enum through safe JSON encoding to the
existing early appearance script. It takes precedence over localStorage for
that render, persists light/dark or removes the key for auto, and initializes
the radio selection consistently. Storage writes are best effort; the current
page still applies the choice when storage is denied. A reload without a new
handoff uses ordinary browser preference. No account-setting write is added.
Failures retain the initiating browser preference and ordinary PHP feedback.
Existing local-return validation, impersonation, logout and session protections
remain authoritative; a cosmetic handoff is never login authority.

**Current release boundary.** Owner1 freshly fetched HaveAPI default
`b7be2b728b8c357fffd6ba612c3ae5c29b1b55d0` and checked live registry metadata
and actual server artifact. Latest stable maintained gems remain 0.32.2; the
downloaded server SHA256 is
`3b4621b3bf8ded453066b413378f74fcddd7934e8b6bac4e2530db507cb7e624`.
Neither that artifact nor current default supplies the response hook/docs theme
consumer. Released PHP client query parameters and token validation suffice for
the PHP consumer, but cannot make the released Ruby provider return its selected
theme. Full preview therefore needs exact rebased A+D source explicitly selected
only inside development. Keep production packages/locks/default shells/CI on
released dependencies; do not invent a release or revive production source pins.
Keep actual generator 0.32.2 profiles explicitly pinned to their supported
interface. The existing two-example release-mode pending exception remains
exactly scoped; it does not certify full preview or production continuity.

**Independent packages and remaining dependency.**

| Package / owner | Complete boundary and acceptance |
| --- | --- |
| A+D / owner1 | Rebase existing HaveAPI hook/docs series onto fresh default; preserve success-only bounded enum hook and empty default. Supply exact head/range, release facts, focused tests and provenance. No release, SDK API or production dependency changes. |
| B/PHP / owner0 | Reconcile old B plus exact final PHP series, implement the preceding continuity contract, preserve file logos and production dependencies; quick checks, complete history/contract assessment and final review packet. Independent of runtime activation. |
| C / owner2 | Rebase React/BFF onto fresh main, preserving upstream healthy-session reuse, forced reauthentication and auth login URL behavior. Existing `system` ↔ `auto`, opt-in, success-only cosmetic cookie/account merge and strict session JSON stay unchanged. No PHP storage sharing or broad UI retheme. |
| E/preview preparation / owner3 | Rebase site configuration onto fresh default, retain logo files/routes and reconcile final B/C pins through existing confctl channels. Prepare exact installed development-cluster inputs, bridge/TLS, initial start and recovery for lead activation. No production deploy. |

Current-main C comparison establishes that its error-page retry already omits
`reauth=1`, while its healthy-session shortcut honors that flag only on explicit
entry. The theme adaptation adds preference/opt-in but does not introduce this
behavior. Preserve upstream semantics here; no new retry/session-auth mechanism
is justified by this rebase alone. Report the inherited failed-forced-reauth
retry limitation separately, without claiming native coverage of that case.
Keep normal retry destination, explicit-reauth entry and healthy-session tests.

**Development runtime preparation: accepted and released by lead.** The installed
cluster interface mounts same-session HaveAPI at `/mnt/haveapi`, but does not
select it in the API bundle. Configuration is also merely mounted; site logo
options are not automatically imported. Mount presence is not runtime proof.
Start the ordinary fresh bridge cluster with released packages. Then explicitly
select the prepared source for only its `vpsadmin-api.service`, through ignored
preview inputs and a runtime systemd drop-in. No production package/module/CI,
installed provider/launcher or global Ruby load-path changes are included.

Owner0 prepares an alternate Gemfile and frozen lock selecting the exact rebased
HaveAPI server path at its actual 0.32.0 identity, with ordinary packaged
dependencies and registry client/generators 0.32.2 retained. Owner1's published,
fresh remote-equal head is `5cd30855d61bd534f73d346072b2516080e95ee7` on default
`b7be2b728b8c357fffd6ba612c3ae5c29b1b55d0`. Both feature patches remain equivalent;
owner1 reports passing quick checks, including 129 focused examples and same-source
documentation preparation, in [haveapi-evidence.md](haveapi-evidence.md). This
establishes the available development input, not a released artifact or deployed
runtime. Lead retains final review/CI/preview acceptance. Freeze this exact head
and prepared source content before activation. Prepare its
docs/assets from that source in an ignored snapshot, retaining full source-root
metadata needed by the gemspec. No version relabel or partial source overlay.
If archive preparation requires a tracked-file inventory replacement, keep it
equivalent and isolated to that snapshot; no product packaging mechanism returns.

The package bundle wrapper forcibly sets `BUNDLE_GEMFILE`, freezes its bundle and
sets Gem paths. An environment variable alone cannot select this preview. Owner0
must prove the installed Bundler's explicit `bundle exec --gemfile <path>` form
uses the alternate frozen lock and source before supplying final argv. The
DB-free proof records actual Ruby/Bundler, selected Gemfile/lock hashes,
`Gem.loaded_specs['haveapi']` version/path, hook source path and all three
configured generator versions/interfaces; it must fail on fallback or unrelated
dependency changes. Do not mask source code as released through `RUBYLIB`.
An unsupported CLI or dependency mismatch stops preparation for one bounded
correction, not a new source framework or repeated VM launches.

Owner3 prepares the guest plan and rollback. The owned runtime path is
`/run/systemd/system/vpsadmin-api.service.d/90-oauth-preview-haveapi.conf`.
Reset only `ExecStart` and replace it with owner0's proven bundle/Puma argv,
retaining the original Puma configuration, package/API working directory,
service user/group, RACK_ENV/SCHEMA, dependencies, limits and preStart setup.
Keep alternate Gemfile/lock as separate regular preview files; preStart removes
configuration symlinks, so do not depend on a new config symlink surviving it.
Record exact original unit/ExecStart, package wrapper and bundle hashes, original
unit absence/content at the owned override path, source mount identity and
prepared payload hashes before writes. Do not modify database/setup/supervisor
or recovery services merely to select the API response hook.

All script/unit/source payloads are explicit ignored development artifacts and
receive the package's independent final review before lead-owned activation.
After activation, prove the running API's selected source/hook and normal API,
auth, PHP and React readiness; an on-disk bundle check alone is insufficient.
Do not disclose credentials or user/token material in provenance/captures.
Rollback restores only this preview's captured override/files through the
reviewed targeted deployment-recovery commands, reloads systemd/restarts that
API and verifies the ordinary packaged identity/health. It is not session or
cluster cleanup. The `/run` override vanishes on reboot; reapplication requires
the same frozen inputs and explicit preview plan, never an automatic production
fallback claim. Keep source inputs frozen through user inspection.

**2026-12-12 durable native launch: sufficient, lead-owned execution.**
The prior geometry brief is complete. User authorization now includes ordinary
development restart/fixtures without backup overhead; the older seed-approval
gap below is historical. Reuse owner3's current retained-start plan and actual
applied qh3/3a tuple: no further services update is needed merely for recovery.

Current public runtime `1baacqdwgmp8krqfx3n0qffshh7s3p76` implements
`dev-session service run` in `libexec/workspace-session-services.rb:448–518`.
It creates a separate user `app.slice/workspace-session-UUID.service` with
`Type=exec`, **`RemainAfterExit=yes`**, `Restart=no` and `KillMode=control-group`.
Thus successful completion of the native start command retains its daemonized
runner/VM descendants. Provider `mmfqs5rn1rsf08nh22nh7wf50873kl3n` launches with
`nohup setsid` at `dev-clusters/vpsadmin/bin/devcluster:1199–1203`; this detaches
the terminal/session but does not transfer cgroups. The installed
`workspace-codex@.service` uses `KillMode=mixed`. An inherited conversation cgroup
is therefore a possible failure mechanism, **not an established historical
cause**: owner3's retained runner1374057 receipt contains no PPID/cgroup proof.

Use the existing public service interface, documented in
`/nix/store/i42a3svq0brwhsfd354z07vk23qd6dws-source/docs/dev-sessions.md:999`
(Temporary services). This is a new registered launch, not PID adoption. The
following Python constructs the exact proposed argument array; its shell body
contains real newlines and ordinary quotes. Do not copy the escaped shell body
from the precursor `start-plan.json`, stringify JSON into a shell command, or
execute this block during design. The UUID below is proposed for this launch,
not a claim that registration already exists.

```python
service_id = "3933d2c8-a25c-4c22-92c7-8fa9be322b94"
private_log = "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-26-oauth-dark-theme/recovery-boot-20261211/native-start-service.private.log"
shell_body = '''umask 077
set -C
exec >"$1" 2>&1
shift
exec "$@"
'''
service_argv = [
    "/home/aither/bin/dev-session", "service", "run",
    "2026-11-26-oauth-dark-theme", "--as-is", "--id", service_id,
    "--name", "vpsadmin-retained-cluster",
    "--cwd", "/home/aither/workspace/ai/vpsfree.cz", "--json", "--",
    "/run/current-system/sw/bin/env",
    "DEV_SESSION_SLUG=2026-11-26-oauth-dark-theme",
    "DEV_SESSION_WORKSPACE=/home/aither/workspace/ai/vpsfree.cz",
    "/run/current-system/sw/bin/bash", "-c", shell_body,
    "native-cluster-start", private_log,
    "/home/aither/bin/vpsadmin-devcluster", "start",
    "2026-11-26-oauth-dark-theme", "--existing",
]
```

Parent executes the array directly with `subprocess.run(service_argv, ...)`
after its focused acceptance, retaining the exact array/UUID and normal binding.
No shell interpolation of the array is needed. The child supplies both session
markers explicitly because the user manager need not inherit the caller's
environment. The installed launcher handles its own user-bus defaults.

The proposed log's parent already exists; the log was absent and Git-ignored at
design time. Parent checks its own path/ownership before launch. The shell's
noclobber redirect creates it mode0600 before invoking the public helper; an
existing file or failed open stops this launch. Native start's stdout/stderr,
including `urls_cluster` credential output, goes there instead of the service
journal. Do not print that log. The argument array contains no credential values.
Keep native internal logs under their existing private handling. Preserve the
old start-plan/attempt evidence; the new array is a successor, not a rewrite of
the failed quoting. One static extraction of this Python block passed AST
assignment-only validation, real-newline/ordinary-quote and redirect-order
assertions, and `bash -n` exit0; it launched no service/helper.

`service run` success establishes registration/launch, **not completed boot**.
Owner3 retains its existing boot, fresh stock/unit/override/health and A5cd
rebinding acceptance. Add only exact-unit completion status and cgroup membership
for the new recorded runner/known QEMUs: they must belong to this registered
service, outside the conversation service. `active/exited` (public service state
`exited`) is expected after a successful launcher return with descendants alive;
it is neither a guest-health result nor proof of death. No deliberate workspace
restart test or broader process scan is required. Failed/uncertain launch stops
for reconciliation; same-ID exact-request replay only reconciles registration,
and must not be used as an automatic restart loop.

This separate service survives an ordinary conversation-service restart while
the host user manager remains alive; `Restart=no` promises no automatic recovery
from host/user-manager loss or failed boot. For a later explicitly authorized
shutdown, use public `vpsadmin-devcluster stop SLUG` first, then
`dev-session service stop SLUG --as-is --id UUID --json` to retire the service.
The former uses normal owned-runner TERM/wait/KILL recovery; the latter sends
TERM to the whole service cgroup and escalates after15s, so it is not a substitute
for normal cluster shutdown. Authorized archive/delete also cleans registered
services; this brief authorizes neither lifecycle action nor cleanup. No package,
source, service policy, runner framework or global cgroup change is needed.

**Missing runner: retained-state recovery disposition (historical).**
This supersedes the old-runner rollback prerequisite below for the present
failure only. Owner3's `visual-refresh-20261211-9ec1/runner-whole-boundary-summary.json`
(SHA-256 `5ea5ed7596520a78e008dea440e79769503db9954954d396f5140888af507bb0`)
establishes absent recorded runner1971181, absent old runner script, absent21
recorded owned processes and zero kernel-listed owned sockets. The32 passing
local guards retain configuration/applied proof/roots; they do not prove guest
health. Neither refused rollback reached SSH or restored stock. Do not retry the
old driver with a replacement PID, erase its evidence, or require its dead
process tuple to pass before considering a new boot.

**Actual disks and supported boot.** The authoritative retained result1sxd
descriptors name only these writable files beneath
`.dev-clusters/vpsadmin/clusters/2026-11-26-oauth-dark-theme/state/`:
`services-root.img`, `dns-primary-root.img`, `dns-secondary-root.img`, and
`node1-tank.img`. Owner3 found all four owned regular nonsymlink positive-size
files. Node1 is vpsAdminOS with `rootDisk=null`; `node1-root.img` is not expected.
Retained OS762 `osvm/lib/osvm/machine_config.rb:48–64` defaults managed disks to
`create=true,preserve=true`; `machine.rb:1259–1307` resolves the actual destination
and skips image copy/truncation when that preserved file exists. NixOS attaches
that same root destination, not a fresh source image. Current mmf
`maintenance.rb:509–573` validates all actual retained disks and complete,
nonpending applied selection before boot. This proves image-reuse semantics,
not filesystem/database integrity from file size; preserve the operator window
against concurrent writers/removal throughout the operation.

The supported public command is
`/home/aither/bin/vpsadmin-devcluster start 2026-11-26-oauth-dark-theme --existing`.
Current mmf `README.md:3–77` and `bin/devcluster:1088–1228` show that ordinary
start, with or without `--existing`, boots **the previously proved applied
payloads**. A candidate built from selected sources only validates compatible
layout. Selecting finalB4c15 before start therefore does not cold-boot newB4c15
services: stockB17/vd5 is the retained boot, and the normal services update
remains necessary. Missing old runner code is handled by the normal current
`nix run ...#runner` construction, not a pinned-old-package invocation.

**Concrete data-preservation limit; do not release an ordinary boot yet.** The
actual vd5 database setup unit selects script `yb03a87ynzrnljxrlg5x3gfl58xpi2ik`.
It loads schema and base seeds only when
`/var/lib/vpsadmin/database/database-initialized` is absent; otherwise it runs
normal migrations and default-notification reconciliation. Its MariaDB
pre-start script initializes only when `/var/lib/mysql/mysql` is absent. Both
are within the retained services root image. No marker/content inspection was
performed, and owner3 has no retained marker-continuity proof. More materially,
vd5's separate `vpsadmin-devcluster-seed.service` selects `yq2546...`, which
unconditionally reruns `/nix/store/5f9p0p8m35qh9kzq9z62lyi87d28y4d8-vpsadmin-devcluster-seed.rb`
on boot. Its actual `upsert_dev_user` reasserts configured user/auth/MFA/account,
environment and resource fields, and restores the configured password if it no
longer matches. The React OAuth seed also reconciles its configured client.
Thus ordinary boot retains the database but is **not a no-reseed/no-fixture-write
operation**. No configured credential values were printed or retained here.
Owner3 confirms prior DB-free API activation/health evidence does not establish
marker continuity or acceptance of this later seed replay. Lead must resolve
this precise preservation conflict before a boot release; a mere PID/guard
amendment cannot do so. No destructive operation or new recovery mechanism is
proposed.

**Shortest conditional delivery route, once that limit is resolved.** Owner0
owns the already prepared source-selection packet, preserving all four ignored
primary inputs in place. It may fast-forward primaryB17 to published/reviewed
`4c15b7fc6ac3125d5defb7e7744cb754fbc142cb` and register frozen OS762 before
recovery; there is no data-preservation benefit established for another B17
source checkout first. This explicitly replaces the former after-rollback
ordering. The exact ordinary OS registration remains:

```sh
dev-session worktree add 2026-11-26-oauth-dark-theme vpsadminos --as-is \
  --name vpsadminos --branch 2026-11-26-oauth-dark-theme-os-freeze-762 \
  --base 762597fcd54f39d3128528744f5b936673adf2ef --no-fetch
```

No fallback-ref rewind, OS728/E/provider upgrade, custom registry or source
cleanup is involved. Keep actual source/input/topology compatibility guards;
do not assume path-selected762 creates identical derivations. After owner3's
fresh local public-wrapper/catalog/provider, owner/socket, complete applied,
four-disk and retained credential/root checks, the lead may release the exact
public retained-start command above under the single-cluster operator/address
window. The helper owns stale PID/ready/socket replacement, normal builds and
credential preparation; do not remove them manually. It boots all four guests,
runs ordinary boot services, waits for seeded-pool/API readiness, prepares node
pool runtime, restarts nodectld, and proves every guest's exact system/root
before clearing pending boot. These are real guest/DB writes, not just runner
repair. Preserve all old evidence and roots.

After accepted boot proof, owner3 obtains a **fresh** runner/boot/system/API
unit/package/Puma/PID tuple, actual `/run` override absence and ordinary stock
health. A cold boot is expected to lose the old ephemeral override, but no
stock-restored or absence claim is made before observation. Then the existing
public `/home/aither/bin/vpsadmin-devcluster update 2026-11-26-oauth-dark-theme services`
copies/activates finalB4c15 through its normal graph, including its previously
documented seed/node effects. Rebind the SAME-A5cd bundle/activation/recovery to
the actual new stock outputs; reuse host package proofs only where exact input
identity permits it. The original boot/PID recovery guard is historical. New
stock health and reviewed exact new tuple precede A5cd activation and the bounded
visual checks; no full old browser campaign follows from runner loss alone.

Stop on missing/changed actual disk, incomplete/pending applied proof, competing
owner/address evidence, changed source/layout, unexpected kernel build, seed
failure or any ordinary refusal; retain partial effects and journals. No reset,
recreate, fake PID/proof, old-runtime bypass or automatic retry/cleanup. A
workflow-only stale-owner/socket refusal may use the documented standing
administrative recovery after exact diagnosis, exclusion and preservation of
evidence; it does not authorize data loss. Documented maintenance boot/copy-only
is a separate writer-held route with residency/backup prerequisites, not an
automatic fallback or a way to claim missing preservation evidence. Architect
stops at this sufficient static route and concrete seed/marker gap; owner3
prepares operations, owner0 owns Git selection, and lead owns disposition/release.

**Moved canonical OS fallback: rollback and next build have different inputs
(historical live-runner prerequisite; superseded above for runner loss).**
Owner3 measured local `repos/vpsadminos.git` `refs/remotes/origin/staging` at
`7281c006da111b56bc9b0c7e94d305c67a771366`, replacing the old guard's
`762597fcd54f39d3128528744f5b936673adf2ef`. The lead's rollback attempt
session14356 exited1 at that local guard before SSH/Popen; owner3 found no
rollback log/PID/status files. No stock restoration or guest effect is claimed.

For **old API-overlay rollback**, the moving bare ref is not consumed: the
public SSH path uses the retained cluster address and existing remote recovery
payload; it performs no source selection/build. The controlling inputs remain
the retained result/applied configuration, runner, rooted stock/payload,
terminal activation receipt and exact live system/unit/PID/drop-in checks.
Smallest correction for owner3 under lead release is to make only the existing
OS-fallback-ref check in `e-refresh-20261211/api-preview-activation.py` conditional
on `mode == 'activate'`, leaving it in force there. All other source, absent-OS-
worktree, package, result, root, attempt and remote guards stay unchanged. Do not
replace the expected ref with7281, rewrite the original plan's historical input,
or change the shared bare ref. This is a narrow guard-applicability change,
not the earlier mechanical runtime-literal refresh: inspect/review that exact
diff and update the existing driver hash/evidence before a lead-owned retry.
Retain the failed attempt. Old rollback must finish and its effects be reconciled
while B17 and the original source-selection/configuration guards still hold.

For **the next normal services update**, the ref does matter. Installed mmf
`bin/devcluster` `select_vpsadminos_source` selects the local canonical
`origin/staging` whenever no OS worktree is selected; both `vpsadminos` and
`vpsadmin/vpsadminos` input overrides then use it. Keeping the retained guest
mount does not freeze these build inputs. Running the unmodified fallback now
would select7281, outside this visual revision's intended OS scope.

The smallest documented route is, **after successful old rollback**, an ordinary
registered same-session worktree at
`worktrees/2026-11-26-oauth-dark-theme/vpsadminos`, based on the existing local
commit762597f above and kept clean on its own recorded branch. This is an exact
retained build input, not OS development or an upgrade; no fetch/rebase, OS code
edit, pin update, shared-ref rewind or provider modification is required. The
current cluster `vpsadminosWorktree` setting is null/absent, so this default
worktree needs no cluster-config edit. The public selector gives it precedence,
uses `path:` for both OS inputs and obtains revision/dirty labels from its real
Git state. The unchanged762 lock retains root nixpkgs
`1a679097240bd2402722c2ee3340320ee9b770c5` / NAR `sha256-rrW2cA6jM5VYd2NOOsqf+MhcY+SbEPWKqzGN5HQ7pIY=`.
Use the existing normal registration/worktree procedure; owner3 prepares the
exact command/branch and lead releases that source-selection step. Do not
create it before rollback, which deliberately retains the no-OS-worktree guard.

The provider README's Runtime updates contract and
`flake.nix:projectUpdateConfig` explicitly preserve the booted `/mnt/vpsadminos`
host export, QEMU/virtiofsd paths, retained root image and unselected guest
descriptors during a services update. Therefore selecting this clean worktree
does not retarget the running export or upgrade node guests. Existing services
switch/API restart/post-seed node refresh effects still apply. Before update,
owner3 binds the real worktree Git762/clean tree/lock and selected1a679 inputs;
the actual services graph/consumed API/PHP packages must be reconciled with the
prepared B4c15 outputs. A `git+file` to `path:` input representation can change
store paths or source metadata, so do not claim identical derivations solely
from commit equality. Retain the old immutable OS source and all recovery roots.
Use actual normal outputs for any required bundle/recovery rebinding; do not
change source metadata to force equivalence or revive a flat-package campaign.

This gives a supported retained-OS route without an OS/provider/E upgrade. A
concrete selection/layout or package-input mismatch returns to lead before the
dependent operation; do not silently fall forward to7281. Existing ordinary
services-update recovery remains authoritative. Architect performed only static
reads and this design amendment; no helper/status/SSH/network/fetch/evaluation/
build/root/worktree/ref/configuration/lifecycle mutation or operation is released.

**Second runtime drift: current public recovery binding, source-only conclusion.**
Architect verified the public helper's realpath and bytes without invoking it.
It now selects
`/nix/store/1baacqdwgmp8krqfx3n0qffshh7s3p76-dev-workspace-0.2.0`, wrapper SHA-256
`256bb819ca50bf11278e8eb6c360b08142c5aaf76c3fc6ea9b9193149ee59da6`.
Its `share/dev-workspace/extensions.json` (SHA-256
`9e1c9a1773c4b0ce54e1e84917dfe9ba3e621505704adb11a715eea9c2352a65`)
maps provider `vpsadmin` to
`/nix/store/mmfqs5rn1rsf08nh22nh7wf50873kl3n-vpsfree-dev-workspace-tools-0.1.0/bin/vpsadmin-devcluster`,
launcher SHA-256 `e454ed853f38fe5f8a439b7f0dfb591b19a25c9f0247cb438152f281f7e70bd8`.

Compared with retained x23/3imi, both runtime wrappers and the provider launcher
are byte-equivalent after replacing only their own package prefixes; modes and
all dependency/default paths are unchanged. The provider's 20 native files and
four shared files have identical inventories, bytes and modes, including source
selection, build arguments, update/maintenance, SSH and lock/socket helpers.
Runtime contract bytes remain SHA-256 `71b66df1...`: cluster state schema1,
transition policy3, tracking8388608 and the same lifecycle/busy/release fields.
All seven directly required runtime helpers remain byte/mode identical.

The runtime core itself is **not byte-identical**: SHA-256 changes from
`b8f3d841...` to `98d0837c9a030e1f64f064046cdc78e3d39265a47635c66d10f44ba286a54945`.
Its sole diff is in `registration_argv_equivalent?`: reporting-process reuse
across package roots is refused when automatic-goal callbacks require a current
helper. That registration path is not called by `dispatch_cluster`. The latter
still selects the catalog provider under `with_current_generation_lock` and a
shared transition lock; public SSH uses `system_env_interactive!`, preserving
stdin/stdout/stderr, and the provider forwards the existing remote argv to SSH.
Generation, lifecycle ownership, per-cluster locking and socket checks remain
unchanged. Services update retains its already-disclosed system switch, API
restart, post-seed pool/runtime preparation and nodectld restart. This is narrow
public rollback/services-update contract equivalence, not whole-runtime,
reporting, KB or skill certification, nor a fresh running-cluster state proof.

Owner3's mechanical amendment surface remains exactly
`e-refresh-20261211/api-preview-plan.json` fields `runtime`,
`runtimeWrapperSha256`, `provider`, `providerLauncherSha256`, then `PLAN_HASH`
in `api-preview-activation.py` and its existing hashes/evidence. Before editing,
retained plan SHA-256 is `b686c9a4cee21da692370cc7082fea1e99eae5521011d91299242c9d1986b2a4`
and driver SHA-256 is `3d5e23a99e2125eeed864ff877236c22154eae59f6f3b103ac56cd0a8d1ed10b`.
The driver line49 correctly compares resolved public-helper path with the
literal `runtime + '/bin/vpsadmin-devcluster'`; keep that logic and lines50/51
hash checks unchanged. Preserve remote payload, drop-in, bundle, all source and
runner/root/guest guards, terminal activation receipt and recovery ordering.
Old overlay rollback still precedes any primary B17 switch. Do not substitute
the visual/test-only successor into the old rollback source guards.

Lead may release this bounded binding amendment and inspect its exact diff,
syntax and hash receipts without replaying unchanged payload review. Before any
later lead-owned rollback/update, recheck the selected public wrapper/catalog/
provider and all existing local guards; the remote payload retains its live
unit/PID checks before writes. A changed relevant input or failed guard stops
the operation. Never invoke pinned x23/3imi as a bypass. Architect left owner3's
package unchanged and performed no helper/status/SSH/guest/network/evaluation/
build/root/profile/source-selection or lifecycle action. This conclusion grants
no execution release and preserves current B17/A5cd and all recovery roots.

**Earlier API activation runtime drift: historical literal-binding refresh.** The first
reviewed host invocation refused the exact runtime-selection guard before SSH;
no guest/service action occurred. Owner3's
`e-refresh-20261211/api-preview-runtime-guard-failure.json` (SHA-256
`1fa6f6a975e7c6b27489d865e02502cc12b3a921743cf179f19e332f170d8628`)
records actual selection drift, not a canonical-path bug. Retain the supplied
first-launch stderr as lead-reported evidence and the original frozen hashes.
All 35 other local guards passed; absent attempt log/PID/status files corroborate
the guard ordering, rather than independently proving absence of effects.

At that checkpoint, public selection was
`/nix/store/x23ya0rq8ybi55v3ccfqnxl02hdg4szs-dev-workspace-0.2.0`, wrapper SHA-256
`57b65d6b5ca96a8a4ff059de219f2ba129a43efe3a164565697ce727aedecd4f`;
its selected provider is
`/nix/store/3imi4cxl3161w51l44ypqj4v1s56crxf-vpsfree-dev-workspace-tools-0.1.0`,
launcher SHA-256 `2424e47d25cc20ed487b0d208a6c46b13677e3cf8dab0d9838a996c273c73d5a`.
Owner3 proves wrapper equivalence after only each package's own prefix changes,
byte/mode identity of the runtime dispatcher and seven required helpers, all
20 native provider and four shared files, and the canonical runtime contract.
The contract remains state schema1 / transition policy3, tracking8388608 and
the same lifecycle journals/busy/release behavior. Public SSH/stdin handling,
current-generation/shared-transition locking and cluster lifecycle/socket guards
retain their behavior. The changed catalog selects the exact new provider;
unrelated skill/KB paths are not certified by this narrow comparison.

This establishes equivalent behavior for the reviewed API-only invocation.
Subject to lead release, owner3 changes only `api-preview-plan.json` fields
`runtime`, `runtimeWrapperSha256`, `provider`, `providerLauncherSha256`, then
the generated `PLAN_HASH` in `api-preview-activation.py` and existing hash/quick/
evidence records. Keep catalog identity in the comparison evidence (current
SHA-256 `d8d95317b237abae436bc4daa60b76b1d469b817342e030fa2f106b035190b4e`);
do not add a new selector, fallback or guard framework. Remote payload, drop-in,
bundle/handoff, source heads and every guard's logic remain byte-identical.
Never invoke old c818 or change/install/roll back runtime/provider packages.

Retain reviewer0's no-findings review for unchanged behavior and payloads; the
mechanical binding diff needs direct lead inspection, hashes and syntax checks,
not an unrelated full review or repeated bundle/browser/build campaign. A delta
outside these literals or an uncertain relevant contract returns to the affected
review before execution. Before the one future lead-owned retry, require the
current public wrapper/catalog/provider to match this receipt and all 36 local
source/lock/config/applied/no-pending/runner/root/payload/absent-output guards to
pass against the refreshed plan. The driver repeats its existing guards before
public SSH; its unchanged guest payload still checks the exact live unit/PID
before writes. A later selection or guest mismatch stops again. Preserve the
single-operator window, source freeze and original recovery contract. This
design releases no binding edit, helper/guest action or retry by itself.

Built-in bundled logos are accepted for this initial preview. Do not claim that
the mounted site configuration has applied its logos. Any later site-logo
preview uses the existing file/deployment-JSON contract and API endpoints,
without nginx aliases; it is unnecessary for the present continuity milestone.

**Compatibility, checks and recovery.** No new DB schema, API declaration,
generated SDK member or persistent preference migration is intended. Owners
assess the complete refreshed diff and baseline dependencies; source-neutral
contract findings suffice without gratuitous schema/client generation. Preserve
upstream changes and authorship, consolidate obsolete owned pins, and report
old/new base/head, meaningful conflict resolutions and migration conclusion.
Rebase completion alone does not transfer old checks to new inputs.

Quick B checks cover all three outgoing preferences and scalar rejection,
successful changed-theme/fallback handoff across session reset, expired/one-use
consumption, denied storage, and no handoff on bad state/token/login failures.
Retain callback sanitization/local-return regressions and peer theme controls/
palette checks. C covers affected rebase intersections and existing OAuth/theme
tests; A+D covers hook/provider and documentation consumers. Test-selection,
language catalogs, hooks and current source provenance remain owner deliverables.
Complete committed package review precedes long integration/build/native checks.

**Current check-plan delta: preview coverage, not the historical site-build
campaign.** Owners0/2/3 supplied the following remaining uncertainties and
smallest checks. The configuration repository's explicit build rule requires
the three affected site targets below; the old four-target campaign is not
inherited. Do not add duplicate standalone C packages, a second runtime candidate
or the historical native MFA/recovery/enrollment campaign. Required repository
checks, final review and parent-owned hosted CI remain applicable. Source/quick
evidence and produced artifact/runtime evidence are distinct.

| Remaining uncertainty | Owner and sufficient current evidence |
| --- | --- |
| Final E module composition, input graph and logo references | Owner3 evaluates the pinned confctl per-machine plans for `int.api1`, `int.api2`, `prg/proxy` and `int.vpsadmin-webui1`, using their complete existing machine names. Bind final B/C selections, relevant dependencies/follows and unrelated-node preservation. Check both API path options/identical public PNGs, generated reserved file keys and one expected reserved-key rejection, unrelated JSON, generated copy/JSON references; normal/maintenance auth and recovery proxy/header/basic-auth composition with no bespoke logo aliases; React frontend/BFF package identities and API/auth/callback origins. The three required site builds below follow final review. |
| Site logo copies are not consumed by the bundled-logo native preview | If the final generated deployment JSON and two PNG copy outputs are not already present with exact derivation/input identity, owner3 realizes only those small `writeText`/`runCommand` outputs and roots them for their consumer. Check source→copy bytes, supported PNG format and source/output store references for both API configurations. This closes the E-specific materialization gap without building four hosts; it does not claim live site HTTP/browser proof. |
| PHP imported visuals and new login transport in a real browser | After final B review, owner0 uses one ordinary whole `webui#theme` script, retaining its nine cases and added reload/precise favicon bound. Reuse final PHP callback/session/enum/storage quick regressions and applicable parent CI; do not launch a duplicate 25-script campaign. Preserve exact `deacc1fc` CSS and current upstream integration coverage. |
| Current immutable API/PHP/frontend/BFF payloads and native composition | The normal final native graph builds and consumes these once. Owner3 binds rooted result-config/payload, services system/derivation/root disk, host tools/shares, applied guest proofs, actual API package and PHP container package/served-root symlinks to final B. Record relevant source/lock graphs, paths and exact current-system identities; mounted source alone is insufficient. |
| Actual C package completeness and startup | Apply the accepted development-metadata contract below. Owner2 attributes the complete actual filtered source to frozen C379 and runs unchanged `scripts/check-package-contents.mjs --frontend <actualFE> --bff <actualBFF>` once under the selected Node. Retain the actual unknown/dirty metadata, derivations/outputs, npm locks and wrapper Node identity. Owner3 binds nginx static root, BFF ExecStart/library paths and served hashes to these outputs. Startup, embedded/served metadata, BFF health and strict config/session behavior remain separate consumer/browser checks. Omit duplicate standalone builds when exact checked/consumed artifact evidence suffices. |
| Development HaveAPI selection actually affects the running API | Owner0's alternate frozen bundle first proves actual source0.32.0/hook/docs and explicit registry0.32.2 generator interfaces against the packaged runner. Recheck effective invocation against the final native API package, then owner3 proves the accepted drop-in, running PID/argv, actual loaded source/hook and normal API health. Preserve all unrelated services, credentials and production bundle identity. A prior wrapper prototype cannot substitute for final consumed-package evidence. |
| User-visible continuity against the real preview | Owners0/2 prepare one bounded batch on the final trusted-TLS cluster: PHP guest auto under light/dark OS, explicit entry, provider-changed enum including auto, successful return/reload, error retention and SSO; React round trip, pre-paint preference/account merge/storage handling and affected explicit-reauth entry/healthy reuse. Cover all three enums through representative transitions rather than a Cartesian matrix. Record accessible names/keyboard/focus, normal feedback, graphite/light layouts, safe return and meaningful desktop/narrow captures. The inherited failed-forced-reauth error retry remains an explicit limit. |

**Native C provenance clarification.** Owner3's actual-output receipt
`e-refresh-20261211/native-receipt/c-native-provenance-gap.json` supersedes the
earlier claim that native frontend `bg77` and BFF `z1` embed clean C379 identity.
Both instead embed `commit: unknown`, `dirty: true`, `source: unavailable`; at
discovery their package checker had not run. The installed provider passes C as a `path:` input,
so C's existing `self.rev`/`dirtyRev` resolver has neither revision. Separate
launcher C379/clean labels reach test labels, not package construction. Pairwise
agreement of two unknown records does not establish a clean embedded revision.
Valid source/lock/root/guest evidence and checks of any different outputs retain
their own scope; the native package proof is recorded separately below.

**Accepted development-preview contract; supersedes the earlier clean-native
metadata prerequisite.** Lead accepts truthful development metadata for the
user's interactive preview. Clean embedding was an internal clean-release
criterion, not an explicit user requirement. C's maintained packaging contract
and unchanged checker already accept matching schema-1
`unknown`/`unknown`/`true`/`unavailable` metadata as a non-release build. There is
no development flag: use the ordinary CLI, without skips or assertion changes.
Build identity affects the version/footer/About display, not authentication or
session policy; the UI may truthfully show an unknown version. No provider,
runtime, C source or metadata edit, package rebuild or workspace switch is needed
for this accepted contract. A genuine Git provider input remains an unimplemented
follow-up, not a preview prerequisite.

Owner2 owns the sufficient host-only check package. First attribute the complete
actual filtered source to frozen
`3796b207d9276fd035f5c0c3b6edb37f36cd751e` under unchanged `nix/source.nix`:
retained path membership, file types/content and executable modes, with no
unexplained extra or missing files. Reuse existing exact derivation/input graphs,
locks, Node and protection/root proofs. The shared source store path with the
accepted site build, four matching manifests/locks and eight matching installed
BFF modules are useful scoped evidence, not by themselves a full React/build
source comparison. Use existing readable source/Git objects; an unexplained
difference or need for evaluation/new machinery returns a precise gap to lead.

Then run the unchanged checker once on protected native frontend `bg77` and BFF
`z1wf` using the actual selected Node and ordinary `--frontend`/`--bff` arguments.
All existing schema, exact pair, public/runtime inventory, regular-file,
asset/source-map, runtime import, production dependency and executable slim-Node
wrapper assertions remain enforced. Record exact paths, command/result and actual
metadata; a pass establishes contents under the development contract. It does
not inspect embedded JavaScript metadata or prove service startup, health,
configuration, TLS or OAuth behavior. Those remain the existing later consumer/
browser batch, including served hashes and truthful embedded/served build info.
Owner3's actual unit, configured served-entry and root receipts retain their
scope. Do not label these native packages clean379, release-ready or validated
by a different site's checker result. Combined preview acceptance remains open
until the actual content and existing runtime/continuity gates pass.

Owner2 completed this host-only package at 2026-12-11 15:47:40 UTC. The actual
filtered source matches all 3,365 retained Git379 entries (3,152 files,
213 directories, 23 executable files), with no extra, missing or differing
entries. The unchanged checker then passed once on native `bg77`/`z1wf` under
Node 24.22.3: exit 0, 0.157 seconds, 394 assets and matching unknown provenance.
`c-refresh-native-source-attribution.json` and
`c-refresh-native-package-provenance.json` satisfy the source/content criterion
above. Actual metadata remains unchanged; the distinct runtime/continuity checks
and their limitations remain open. No provider correction or repeated package
check follows from this result.

**Host browser transport, trust and account reference: lead-accepted preparation
brief.** Owner1 is released for host-only preparation and no-network quick checks,
and owns only ignored, untracked
`native-browser-20261211/` artifacts (directory 0700, private files 0600).
Owner0 owns `php/` cases/captures and owner2 owns `react/` cases/captures there;
they consume the common transport/account interface without changing it. Owner3
retains API unit/activation preparation. No source head, provider, global hosts
or trust store, proxy, server, guest configuration or account state changes.

Use the real HTTPS origins `webui`, `newadmin`, `api` and `auth` under
`aitherdev.int.vpsfree.cz`, all through bridge services `172.16.106.53:443`.
Prefer normal DNS when it resolves these names correctly. Otherwise use only
these four exact hostname mappings: curl `--resolve NAME:443:172.16.106.53`
and Chromium `--host-resolver-rules` with one `MAP NAME 172.16.106.53` per name.
Keep URLs, Host/SNI, callback origins and TLS hostname verification unchanged.
Do not use loopback10443, inner-container ports, wildcard mappings or a proxy.
The public CA is
`/nix/store/6ldffp9vmnncf2h52kf8db1mvgn7ddmd-vpsadmin-devcluster-certs/vpsadmin-ca.crt`,
DER SHA-256 `1c603b7c2c9548ed32dc3b49335aaf89c954f07dee047707031bc67cadfb5714`.
Curl uses `--cacert`; Node's CA environment is not Chromium trust evidence.

Reuse Chromium154 at the existing `browser-fixture/nix-chromium` root
(`/nix/store/7d79gfynv59x9lv4dd3n6haqw5kl4jcq-chromium-154.0.8037.57/bin/chromium`),
actual Node24.22.3 `/nix/store/2b13mzd001gzgawnf23d3prlcml2pdb8-nodejs-slim-24.22.3/bin/node`
and C's local locked Playwright1.61.0. Available preparation dependencies are
`/nix/store/fp1s4jb6a6zx9wwqb3j5v0i5dxfnxkwh-nss-3.112.2-tools/bin/certutil` and
`/nix/store/dk88liwfgr1c3zgv1ic54kd01x58if5q-bubblewrap-0.13.1/bin/bwrap`.
Owner1 freezes executable hashes and retains required outputs; missing tools
return a precise dependency gap, not an implicit build/toolchain change.

Use a private `home/.pki/nssdb` SQL database with only this public CA imported
using standard `certutil -N --empty-password` and `-A -t 'C,,'` operations.
A Chromium profile alone does not isolate its Linux NSS database. A standard
bubblewrap mount namespace exposes the private home at the existing home path,
leaving the actual `HOME` environment unchanged: read-only host/store tree,
private home, read-only exact C worktree, writable owned browser-artifact directory,
private `/tmp`, and normal `/proc`/device access. Preserve host networking for
the later bridge checks and Chromium's normal sandbox (`chromiumSandbox: true`);
do not disable its sandbox or TLS verification to cure a namespace failure.
Use separate owned PHP/React profiles through Playwright's supported persistent
context interface. Never mount or modify the real user's NSS/profile files.
Owner1 supplies the exact standard bwrap argv; no new runner/provider interface.

`transport.json` contains only schema version, exact origins/address/mappings,
public CA path/digest, executable/package paths, private profile/NSS locations
and `accountFile` path. The private `account.json` contract is
`{"schemaVersion":1,"login":"<runtime value>","password":"<runtime value>"}`.
The existing supported source is public
`vpsadmin-devcluster status 2026-11-26-oauth-dark-theme --json`: installed hpk17
`bin/devcluster:1335–1419` exposes schema-2 `services[].accounts[].fields`
with Login/Password fields for the retained seeded users. At execution, select
one existing non-administrator account consistently for PHP/React and require
matching service-origin/account entries. Bind the read to the unchanged owned
initial/applied configuration and current guest/source receipts. Capture and
parse privately in memory; write only that account file, without credential
output, shell arguments, trace/HAR, notes or prompts. No existing native account
file is claimed. Do not parse the start log, copy historical fixture values,
use OAuth-client credentials, create tokens, or seed/reset users/passwords.
The status reference establishes the retained credential source, not a successful
login; ordinary authentication later establishes that separately.

After lead accepts preparation, owner1 may prepare the ignored files, public-CA
NSS database and exact launch argv, and perform cheap no-network namespace/NSS
checks plus syntax/interface checks. These establish isolation and public-CA
selection only: status/account extraction, DNS/HTTP/TLS and browser launches stay
held for the reviewed readiness batch. Freeze paths/hashes and owner boundaries
for review; no credentials are needed to prepare either UI driver.

The later lead-released anonymous readiness batch uses normal hostname-verified
curl and Chromium against these exact origins, with no user login or API/client
mutation. Require correct destination, CA/hostname success without certificate
exceptions, expected anonymous UI/API responses, ordinary browser rendering,
and the existing actual artifact/served-hash guards. C's existing
`public.overview.page` must be visible: populated `#root` alone can contain a
caught bootstrap failure. Unknown C version display is expected.

The actual native auth vhost's ordinary `GET /` returns HTTP200/text-html through
nginx's default document root. Owner0 traced retained services `vd5` through its
nginx unit to `hmfp` config and selected nginx `5a1`: only auth/recovery/WebAuthn
prefixes are proxied, no root override exists, and the package's default HTML
index exists. The earlier404 expectation wrongly assumed an unproxied root
meant a missing file; the inspected config was native, not a production substitute.
Require exact200 and HTML in both curl/browser, with bridge destination and
CA/hostname validation. Do not require a guessed nginx body/title or treat this
as provider/backend/vhost identity, provider rendering or OAuth health. HaveAPI's
own root handler is not reached through this unproxied auth root. Do not add an
OAuth entry to anonymous readiness: later ordinary PHP authorization supplies
provider proof. Bundled inline branding adds no configured-logo HTTP200 requirement.
Stop at the first routing, trust, sandbox, identity or response
mismatch; no automatic retry or alternative server. Keep logs/captures sanitized.
Existing guest/unit receipts retain their scope; source/system drift returns to
its owner. Credential extraction is a separate explicit part of that reviewed
batch. Authenticated PHP/React cases remain sequential and held until the reviewed
API source activation and its exact unit/health proof pass. Preparation changes
only owned host files; retain them and existing cluster state, with no automatic
cleanup, trust removal, guest restart or lifecycle action.

**Mandatory configuration builds: exact rule application.** Current
`vpsfree-cz-configuration/AGENTS.md`, Testing Guidelines, requires: "For node or
module changes, run `confctl build <path>` on the nodes you touched." Quick
evaluation/native preview cannot silently replace that requirement. Bounded
source/importer inspection and owner3's matching map establish three targets:

- `cz.vpsfree/vpsadmin/int.api1` and `cz.vpsfree/vpsadmin/int.api2` are the two
  importers of changed `common/api.nix`; both consume B's new path options and
  `api-app.nix` logo-copy/deployment-JSON construction in their actual systems.
- `cz.vpsfree/vpsadmin/int.vpsadmin-webui1` imports selected C's NixOS module.
  C changes its emitted bootstrap `script-src` hash, so this is a module change,
  not merely a runtime package pin. Build the actual site composition.

Run normal `confctl build <target>` for these three at the final E source/input
graph after final review and any accepted narrow corrections. Owner3 prepares
the source-guarded invocation; lead launches the related monitored batch. The
warm estimate is 3–7 minutes, informed by old four-target runs of roughly 280
and 416 seconds, not a current measurement or bound. New 904b baseline OS,
nixpkgs/tools and final B/C inputs may change substitution/cost. Stop at the
first failure or unexpected local kernel build and return diagnosis to owner3.

`cz.vpsfree/containers/prg/proxy` is not a fourth mandatory build: its own
`common/frontend.nix` matches fresh default 904b, and selected B's frontend,
HAProxy and Varnish modules are unchanged versus B base e2f. The added unused
nullable logo option declarations do not change its enabled frontend contract.
Retain its quick routing/header/input-graph checks; a concrete changed effective
module or unresolved composition result would change this conclusion. Other
unchanged importers are not added solely because they share an input pin.

Old a62 system results do not prove these refreshed systems, and native uses a
different graph. Neither replaces the three required builds. Reuse shared
package outputs only by exact successful derivation/input identity: where a site
build and native consume the same C artifacts, check them once and bind both
consumers; otherwise verify the distinct consumed artifacts. The API site builds
also realize their logo/JSON outputs, so do not separately rebuild those small
outputs when their exact reference/byte proof can use the built systems.

Final C `3796b207d9276fd035f5c0c3b6edb37f36cd751e` differs from reviewed
`c97822ae` only in three documentation links, directly accepted by lead; runtime,
tests and dependency inputs are identical. Its accepted source/type/unit/checker
fixtures remain useful, but checker fixtures do not prove the immutable payload.
Older d5 package/browser results remain historical. B's current PHP quick checks
and release-mode appearance/route checks likewise do not prove the explicit-source
native return; the exact known two-example 0.32.2 pending boundary is retained.

Logo/SVG semantics are unchanged by this refresh. Owner0 reports the resolver,
HEAD/ETag/SVG specs and store-context implementation unchanged. Retain their
source-scoped evidence and the accepted limitation that integrated configured
PNG/SVG browser rendering was not established by the old correction campaign.
The current native check proves the actually served bundled inline logo in its
light/dark presentation, not mounted site branding. Do not relax safe inline SVG
styling/CSP, finite route/MIME/cache/fallback or store-reference requirements, and
do not manufacture new configured-logo browser coverage from bundled-logo proof.
A changed relevant implementation/input or contradictory result requires its
focused owner check; unchanged scope does not justify another artwork VM matrix.

Order: finish final source/quick checks including affected E evaluations, then
complete committed package review and accepted narrow corrections. Run the three
required site builds and the single PHP browser script; obtain logo/JSON proof
from those exact outputs. Build the native consumed graph, validate actual
payloads, then activate the reviewed
source override and execute the bounded combined preview batch. Independent
checks may overlap when owners establish resource independence. Keep long or
uncertain work under the installed monitor workflow; use the existing runner
and native resource bounds, stop on concrete failure/unexpected kernel build,
and diagnose before retrying. Beyond the three mandatory targets, add a standalone
package/system build only when
an exact artifact is not produced by native, a composition gap remains, or a
required check demonstrably covers a different input/contract. Name that gap and
owner first. Reuse only exact successful derivation/input evidence; SHA equality
or old elapsed investment alone is insufficient.

Follow the canonical KB impact workflow for visible PHP changes, reusing
still-applicable assessment with a stated delta; no production KB writes are
authorized. Evidence stays in the existing owner records: tested source/input,
command/result, output/provenance and truthful remaining limitation. No new
verification framework, repeated approval chain or alternate fixture is needed.

**Preview admission versus outstanding API CI qualification.** Lead accepts the
reviewed fixture-only auth17a4 native check (exit 0, approximately 480 seconds),
theme9, three required site builds and actual C package check. These close their
assigned gates, not the still-unrun combined interactive preview. Original
b465 API CI still has three storage failures in both modes. Owner1's immutable
same-b465 standalone 15-case pass at full seed43218 does not replace that failed
CI or explain its runtime/order context. Only the already released three-example
producer → environment-description → support context is the next diagnosis;
no full-topic/matrix/seed expansion is implied.

After that single result, a strict pass without an identified runtime defect,
or positive proof of an additional eligible fixture row with correct production
environment/user predicates, need not block ordinary registry boot solely to
make branch CI green. Keep the failed CI and unresolved context gap explicit,
with its owner; do not call it flaky, upstream or unrelated without evidence.
A demonstrated wrong-environment/user disclosure, access-control or data-integrity
failure, unsafe seed/schema/startup behavior, or regression on the preview path
does block boot until the owner fixes it and completes affected checks/review.
An unclassified repeated mismatch is not fixture-pollution proof: report the
precise remaining row/eligibility uncertainty for one bounded lead disposition,
without automatically approving it or widening the test campaign.

Actual preview gates remain the reviewed/frozen inputs and effective runner,
isolated owned cluster and exclusive startup window, intact credentials/data,
normal boot and package/guest identity-health proof, then the reviewed explicit
development HaveAPI activation and real TLS PHP/React continuity checks. Registry
boot alone cannot demonstrate provider-selected return without the hook. Do not
claim storage/provisioning acceptance from appearance checks, or full branch-CI,
default-integration or release qualification from preview readiness. The original
failed CI remains open for branch qualification; no integration or release is
authorized. No new test, product change or runtime action is released by this
applicability clarification.

Owner3 reports our cluster has only configuration/socket identity and no existing
guest disks/runtime; initial `start` on bridge, not an update/reset, is the
applicable lifecycle operation. Lead retains activation and exact input acceptance.

**Native bridge ownership: one operator window, no invented resource claim.**
Installed provider README requires: "Only one VPN-visible dev cluster should be
active at a time." It uses shared development names/addresses. Source inspection
confirms a per-cluster mutation lock and a credential-preparation lock; neither
reserves bridge addresses globally. The credential lock ends before boot, and
the background runner does not retain the lifecycle lock. Ordinary start probes
only the services address, once before its build. A successful prebuild probe
cannot itself exclude a competing start during the build or retained preview.
The installed coordinator has no matching native-cluster/address resource;
claiming the physical aitherdev deployment target would identify the wrong
resource. Do not invent a configured machine, new provider/global lock, private
helper invocation or generic reservation mechanism for this preview.

The minimal supported disposition is a lead-owned **cooperative single-operator
window** for these shared bridge addresses. It is valid when a fresh bounded
inventory shows no relevant active/starting foreign cluster or unresolved owner,
and the lead accounts for/excludes every known competing startup/update writer.
Snapshot quiescence alone is not continuing exclusion; nor is this window an
enforced coordinator reservation or a guarantee against arbitrary unknown actors.
No hypothetical future race requires a new framework or repeated user approval.
If the known writers cannot be excluded within existing authority, return that
specific coordination constraint before starting.

Record the window in the existing preview plan/lead state: exact owning
workspace/session and native attempt, topology/bridge/address set, selected
provider/input tuple, inventory timestamp/reference, and known-writer
disposition. It begins immediately before the final startup preflight and covers
the whole build, boot, source activation and user-preview lifetime. Same-session
implementers prepare only; lead is the sole mutation driver. Any known scheduled,
pending or competing operation that could start another VPN-visible cluster must
be explicitly accounted for, rather than inferred absent from an idle process.
Use existing permitted coordination if another owner actually needs the window;
this design grants no peer messaging, foreign-process control or takeover.

Owner3's private ignored admission receipt records snapshots at
2026-12-11 13:01:50Z and 13:02:21Z: no live/starting relevant native helper,
runner, QEMU or virtiofs process, no held native lock, our cluster configuration
only, and no requested address locally assigned. Retained foreign directories
have no live recorded runner. The four neighbour entries are STALE; they prove
neither a live collision nor exclusive ownership. No probes were sent. This is
bounded evidence of no observed competitor, not a reservation or a fresh launch
receipt. Keep foreign identifying details in the existing private artifact.

Immediately before the later authorized start, owner3/lead refreshes the same
bounded status/process/address evidence and confirms the window and frozen
sources still hold. Distinguish unrelated socket/user-network test VMs and
retained local fixture services from actual consumers of the shared bridge
addresses; do not stop them merely because they exist. Keep the provider's normal
probe/refusal and never use `--force` to override a positive result. No unsupported
mid-build hook is added: exclusion must hold throughout the normal single start
command. If it is lost, or a competing helper/guest, conflicting live address or
ambiguous ownership appears, stop admission/further mutations and return exact
evidence for lead coordination. Reconcile any already-started own operation via
its supported recovery before retrying; do not blind-retry, reset or stop foreign
resources. Build failure or an interrupted turn does not prove that the window
is free. Retained preview guests continue consuming addresses; ending this turn
does not release them or authorize lifecycle cleanup. The earlier PHP/browser
failure hold is closed by the lead's accepted native results above; startup still
requires the remaining preview admission and ordinary activation prerequisites.

Freeze tested source mounts through user inspection, or record any later change
and reverify affected behavior. Preserve retained older fixtures/services/roots.
For new preview failure, retain logs and exact source/bundle/unit changes; restore
only the preview override through its recorded rollback and recheck health.
Do not bootstrap/reset a retained DB, remove session resources or imply a
default-branch merge. Final delivery names the usable preview URL and explicit
development HaveAPI input; production remains blocked on a real compatible
release and later consumption update.

## Historical accepted brief

Status: accepted implementation brief, amended 2026-11-26.
User direction, relayed by the lead: "we don't need to keep core.logo_url sysctl
fallback. aside from that, implement it". This authorizes implementation with
declarative branding only; it does not authorize deployment or integration.
Owner: architect0. The lead accepts package release and implementation results.

## Current correction: released dependencies and local logo files

The user's later correction supersedes the URL-logo/site-nginx and production
HaveAPI source-package decisions below. Those passages and their native/package
receipts describe the previous accepted implementation, not the corrected target.
Light/dark/auto transport, success-only return, account preference semantics,
PHP isolation and removal of `core.logo_url` remain unchanged. This correction
authorizes implementation preparation, not release publication, deployment,
integration or changes to retained services, fixtures, databases and roots.

Inspected correction baselines: vpsAdmin
`1bf7c120beaf21f7fd30f4b75441d4b835bc57af` → one feature commit
`913806a998d66f80fcc81757d402d1797f127c43`; configuration
`0b648b23c76977bc603bd57b671035920314b767` →
`56e1b19e3494fc2e9b1d0aefcf9e8a2d49e77992` (branding `4c7c1ea5`,
API pin `5408886d`, React pin `56e1b19e`). HaveAPI A+D remains
`439beea801df3139b7154283a171f53c68295939`, unreleased source version 0.32.0.
The inspected supported release ref/tag is 0.32.2 at
`1ef9b204ba45bb261d3334be5c555cc1856b713b`; these cached refs do not establish
new registry publication. No migrations, release, deployment or default-branch
integration of this feature were reported by the owners.

**Production dependency.** Remove feature-source selection from the production
API/database/supervisor package, generated Gemfile/lock/gemset, default overlays,
ordinary development shells and normal CI. Restore legitimate existing released
dependency resolution where possible, retaining the supported explicit
`generator_version: '0.32.2'` profiles with actual 0.32.2 generators. Do not
guess a future version/hash, relabel source 0.32.0 or expand this correction into
HaveAPI release tooling/publication. A future actual released HaveAPI containing
the response hook and docs consumer is an explicit production-readiness
prerequisite; its final consumption update is pending outside this correction.
Released 0.32.2 lacks the new success-response hook, so ordinary production
packaging can be restored without claiming full round-trip acceptance on it.

Use an existing explicit developer path override or an ignored check-only
override for source-backed dev-cluster checks. Default production derivations,
locks and CI must not silently consume it. If a small tracked opt-in remains
necessary, document its explicit invocation and put it in a separate logical
development commit, with no automatic shell export or global package override.
Preserve truthful runtime versions and same-source docs/assets. Tests needing
the unreleased hook require explicitly selected compatible source; label such
evidence as development-only. Do not weaken assertions or claim released-gem
coverage from those checks. No new source packaging framework is requested.

The lead accepted one exact mixed-version test boundary: only the two
returned-theme route examples that require the response hook may be pending
when the actual selected dependency is the retained released HaveAPI 0.32.2
and its canonical base `Config#authorization_response_params` hook is absent.
Keep both examples' full assertions. Do not skip their route group, ordinary
authentication/opt-out/fallback examples or production checks. A different
selected release without the hook must fail, not inherit this exception; do
not invent a future version threshold or broader runtime capability probe.
Explicit compatible-source verification must first prove hook presence and
then prove both unchanged examples executed, with neither pending. Report
release-mode pending counts separately from source-mode passes and retain the
future-release prerequisite; this exception does not establish full theme
return under the released dependency.

**Settled Nix and HTTP contract.** Add nullable `types.path` options
`vpsadmin.authentication.logo`, `lightLogo`, `darkLogo`, each defaulting to null.
They accept public image files, not URLs or mutable runtime path strings. The
module copies configured files into an immutable store output, retaining store
references in the system closure, and verifies regular readable files with a
supported suffix at build time. Store-backed inputs carry Nix string context:
strip context only from basename/extension metadata used to form `builtins.path`
or derivation names, using `builtins.unsafeDiscardStringContext` on that metadata.
Derive the suffix from the context-free basename. Keep the actual source path,
copy derivation input and generated JSON file references intact. The module
quick check must cover a real store-backed file and confirm retained source/
output references; a plain local fixture path alone does not cover this case.
Support `.png`, `.jpg`/`.jpeg`, `.webp` and
`.svg`, mapped explicitly to their image MIME types. No MIME inference from
request parameters, directory publishing, external fetch or image conversion.
Generated deployment JSON uses `authentication.logo_file`, `light_logo_file`,
`dark_logo_file` with the resulting absolute store paths. Preserve unrelated
deployment JSON; reserve these three generated keys for the typed options in Nix
and reject manually supplied values, including equal values. Non-Nix deployments can provide
the same trusted absolute local-file keys directly.

`Authentication::Appearance` resolves effective-scheme file → common file →
existing bundled inline SVG. Keep the preference `auto` independent of effective
scheme and preserve the light-only registration page's shared branding. Null,
empty, unsupported or unavailable direct JSON files fall through to the next
valid candidate without breaking login. Nix rejects invalid configured inputs
during its normal build. Remove the new URL-setting surface and external-logo
CSP-origin discovery; no legacy sysconfig fallback is restored.

The API owns two public finite asset targets:
`GET/HEAD /_auth/appearance/logo/light` and
`GET/HEAD /_auth/appearance/logo/dark`, registered through the existing
`API.default` pre-mount route hook. Each uses the same configured-file resolver;
there is no request-supplied filesystem path, filename or URL. Templates use
these same-origin paths only for configured files; bundled fallback remains
inline. Unknown targets, missing files after rendering and an asset request
with no configured candidate return 404 without exposing paths or affecting
authentication. Ignore cosmetic query parameters for lookup. Do not redirect
to a store path or add an API resource/action declaration.

Serve exact bytes with explicit image Content-Type, inline disposition and
`X-Content-Type-Options: nosniff`. SVG support means self-contained artwork with
inline style blocks/attributes, system fonts and internal fragment references.
Use `default-src 'none'; style-src 'unsafe-inline'; sandbox; base-uri 'none';
form-action 'none'` on image responses: inline styling works while scripts and
external styles/images/fonts/fetches remain blocked. Retain sandbox navigation
restrictions; interactive SVG and hyperlinks are outside the supported artwork
contract, and this CSP is not a promise to remove every direct-document hyperlink
navigation. Inputs are trusted operator-selected public artwork. Do not add a
sanitizer, conversion or SVG rewriting. At the affected check, use one
representative SVG with a style block/attribute to verify both image embedding
and direct response behavior alongside the response-policy assertions.
Use content-derived ETags
with `Cache-Control: public, max-age=0, must-revalidate`; Nix file timestamps
alone cannot distinguish changed images. GET/HEAD and conditional requests
must agree, with no body on HEAD/304 and no cookies/auth material in responses.
Recovery's `img-src 'self'` covers both schemes. The existing frontend `/_auth`
proxy already covers these paths, including its normal maintenance behavior;
installations need no nginx logo location or additional frontend file copy.

**B ownership (implementer0).** API appearance/resolver/asset route and relevant
OAuth/recovery/registration tests; `api/lib/vpsadmin/api.rb`; Nix
`modules/vpsadmin/{main,api-app}.nix`; production dependency removal across
`packages/api/*`, source pin/overlay, `api/Gemfile`, `tasks/gem_updates.rb`,
`flake.nix`, native CI and affected docs/tooling. Keep unrelated TMPDIR behavior
and existing generic source-gem support for other components. Document the
file options, route, fallback and future-release prerequisite in owning API
docs. Source declarations remain subject to the normal API-contract assessment.

**E ownership (implementer3).** Set the two new path options in
`cluster/cz.vpsfree/vpsadmin/common/api.nix` to the existing local PNGs. Keep
their bytes, provenance and distinct aspect ratios. Remove only the introduced
auth-logo aliases/composition from `common/frontend.nix`, retaining existing
documentation headers/basic-auth behavior. Update `configs/vpsadmin/api/README.md`,
asset provenance and the existing OAuth operations guide. Both API hosts import
common/api.nix, so their own closures receive the files. E does not edit B's
modules or dependencies. Site path/docs edits can proceed now; its final API
pin waits for the reviewed/checked B successor and uses confctl's existing
channel command. Preserve the scoped configuration base and unrelated inputs;
do not pull unrelated upstream OS/tool changes into this correction.

**History and evidence.** Rework the unmerged B feature so production source
pinning and its automatic consumers are absent from the final feature commit;
do not leave the rejected approach followed by a revert as the delivered history.
Keep any explicit dev-only support separate. E retains one corrected branding
commit and one final update per affected input stream; do not churn the accepted
React pin. Preserve old heads/installed inputs/receipts as historical evidence,
without mutating retained fixtures or claiming their results cover new files,
routes or dependency inputs. Owners provide complete old/new ranges, final diff,
consolidation/equivalence limits, no-migration conclusion and current checks for
independent final review. No merged or released history is rewritten.

**Proportional checks and rollout limits.** First run touched-file Ruby/Nix
checks, focused appearance/route/recovery/registration specs, and module evaluation
for null/common/per-scheme paths plus invalid file/URL/directory inputs. Verify
exact bytes, MIME, finite routes/traversal refusal, HEAD/ETag/change/304 behavior,
CSP, fallback and packaged store-file reachability. Validate production default
dependency provenance separately from an explicit source-backed dev-cluster
check. Keep hook-dependent successes distinguishable from released 0.32.2 limits.
After all intended commits and quick checks, run required independent final
review before the affected package/services-up and selected API/frontend config
builds. A later isolated browser smoke must show both logos through built-in
routes with no site aliases; unchanged auth-flow evidence is reusable only for
unchanged behavior/inputs. Do not rerun the full native campaign here.

No deployment is released. Future rollout copies assets with the API closures
and updates all API workers before claiming stable logo-route availability;
mixed old/new workers can yield missing images while authentication remains
unchanged. Old workers ignore the new file keys; rollback restores a matched
previous API/config generation and its previous branding arrangement. Keep new
options out of older Nix module evaluations. No schema/data conversion is needed.
The future released HaveAPI consumer update is required before claiming full
production theme-return readiness. It does not block B/E path implementation.

## Scope and accepted behavior

Add light, dark and automatic appearance to vpsAdmin's OAuth browser pages,
using compact accessible sun/moon/system icon choices. Use the existing
vpsf-status palette and transparent site logos. Supply site branding through
vpsfree-cz-configuration, with bundled vpsAdmin branding when unconfigured.
Preserve the selected preference from React or HaveAPI documentation through
authorization and back to that client. A choice made on the OAuth page wins
on return. PHP does not participate in theme exchange.

Keep the existing authentication, forms, errors, MFA, recovery and redirect
mechanisms. No new theme service, UI framework, database preference, shared
domain cookie, status-service dependency or generated API-client work is
proposed. Existing React account settings remain the owner of its preference;
documentation and OAuth use browser-local preferences.

## Evidence baseline

Source inspection uses canonical bare clones; these are locally available
remote-tracking heads, not evidence of current production deployments. No
project worktrees, servers or test executions were needed for this proposal.

| Repository | Inspected head | Evidence owner |
| --- | --- | --- |
| vpsAdmin | `1bf7c120beaf21f7fd30f4b75441d4b835bc57af` (`origin/master`) | implementer0 |
| React vpsadmin-webui | `e311b1c0af0f50fa4c6f6ce83c514c1a866eb042` (`origin/main`) | implementer1 |
| HaveAPI | `cd6b1d1d0561ead050755171d25d0aa7269e2b82` (`origin/master`) | implementer1 |
| vpsfree-cz-configuration | `0b648b23c76977bc603bd57b671035920314b767` (`origin/master`) | implementer0 |
| vpsf-status, reference only | `8e17ccb9728bed308bbe7d67126eb84dfdf8a81c` (`origin/master`) | architect0 |
| web, dark-logo provenance only | `7fec3e3ccc5a1aa41bad7f06f83d01fa6cd15fe9` (`origin/master`) | architect0 |

The request is preserved verbatim in [plan.md](plan.md). Workspace project,
session, documentation, verification and team procedures, relevant repository
instructions and documentation entry points were read. Team identity/settings
were verified with `dev-session current` and `dev-session team list ... --as-is`:
`delegated_4`, architect0 Astra/xhigh; implementers Sol/xhigh with saved
workspace-write access. No peer-session material is used.

## Settled presentation contract

Use semantic CSS variables in the existing OAuth templates, including native
form controls, links, buttons, errors, warnings, focus and disabled states.
Cover each rendered authentication state rather than styling only the first
password screen. Keep the existing form hierarchy and feedback placement.

| Token | Light | Dark |
| --- | --- | --- |
| Page | `#f3f6fb` | `#111f33` |
| Panel | `#ffffff` | `#1f3959` |
| Raised surface | `#e8eef7` | `#294565` |
| Text | `#16273f` | `#f8fafc` |
| Muted text | `#475569` | `#c3cede` |
| Link / focus | `#9a450b` | `#ffb16c` |
| Border | `#68768a` | `#7186a2` |
| Danger text / surface | `#b91c1c` / `#fff0f0` | `#fca5a5` / `#4b232b` |

Source: vpsf-status `public/status.css`, `public/theme.js`,
`templates/layout.tmpl`, `docs/reference/appearance.md` at the head above.
Copy the relevant semantic colors, not the whole status-page stylesheet or
Bootstrap 5 integration into OAuth's Bootstrap 4 page. Test contrast in the
actual OAuth components; a palette alone does not prove their accessibility.

Use one compact native radio group, with nonvisual labels and visible focus
and selection, beside the existing page header. Make touch targets at least
44px while keeping the icons small. Avoid a new settings menu for three choices.
`auto` follows `prefers-color-scheme`, including later OS changes, without
becoming a stored explicit light/dark choice. Apply preference before first
paint; CSS supplies automatic fallback without JavaScript. Storage access is
guarded and failure must not block login or switching for the current flow.

The reusable files are `public/vpsfree.png` (540x185 RGBA, SHA256
`836faaf1594fbc750c5903f0b335f6556fae6fb93da77cfd124f1d6b6c02d740`)
and `public/vpsfree-dark.png` (173x50 RGBA, SHA256
`c843b27b0695fbcffc0d341a7a23194e025bb6ce8537a4fd23092fc624674e5a`).
Dark blob `41a78b8dc4f2ee76d847453b7d2da85ae4f037f6` exactly matches
`web:obrazky/vpsFree-bile.png`. Copy both into site configuration with a short
source note. Preserve each aspect ratio, fit them in a stable header box and
avoid a white backing plate for the supplied dark logo. No new artwork or
runtime/build dependency on vpsf-status is needed.

## Settled theme exchange contract

The preference enum is `light | dark | auto`. Effective scheme is only
`light | dark` and is resolved in the browser; do not send it in place of
`auto`. React maps its existing `system` value to/from `auto` at the boundary.

| Field | Meaning |
| --- | --- |
| Request `theme` | Initial allowlisted preference; optional cosmetic input |
| Request `theme_return=1` | Explicit support for a returned theme extension |
| Success response `theme` | Current selected preference, only for opted-in transactions |

The separate return capability is necessary: old HaveAPI documentation rejects
unknown callback fields. A server-side default or the OAuth selector must
never silently opt an older client in. Preserve the return bit separately from
the evolving preference in form/continuation fields. Only the exact scalar
`1` enables it. Reject or ignore malformed theme inputs according to each
endpoint's existing strict-query rules; never reflect arbitrary values into
HTML, CSS, scripts or redirect parameters. Normalize values at every boundary.

Incoming valid preference takes precedence over the OAuth origin's saved
preference; absent/invalid preference falls back to saved preference, then
`auto`. Merely arriving from a client does not overwrite the OAuth saved
preference. An explicit selector action updates the current flow and the
OAuth origin's saved preference. Forms/continuations retain that current value
even when browser storage is unavailable.

Only after a valid success callback, state validation and successful token
exchange does an opted-in client use the returned value; absent/invalid values
retain the initiating preference. A selector change therefore follows the user
back after successful sign-in. Cancellation, denial, token-exchange failure and
invalid/expired/mismatched state never apply a response theme. Errors and retry
links use the initiating preference, which the client retained separately from
opaque state. Provider error response payloads stay unchanged. This success-only
boundary was selected with the lead after considering error callback propagation.
Do not rewrite, encode theme inside, or weaken OAuth `state`, PKCE,
redirect-URI validation, origin checks, CSRF, scopes or callback replay handling.
Do not put tokens, credentials, state or return destinations in theme storage.

## Provider and complete browser flow

Source: vpsAdmin `api/lib/vpsadmin/api/authentication/oauth2_config.rb`
(`handle_get_authorize`, `handle_post_authorize`, `render_authorize_page`),
`oauth2_authorize.erb`, `password_recovery.rb` and `password_recovery.erb`;
HaveAPI `servers/ruby/lib/haveapi/authentication/oauth2/{provider,config}.rb`.

The current provider has credentials, TOTP/passkey MFA and forced password-reset
steps, plus cancel. It has no consent page; do not invent one. All existing
credential/MFA/reset errors and WebAuthn feedback stay in their normal template.
Preserve normalized theme and the independent return bit across every form,
rerender and method switch. Shared appearance code must update hidden values
when the selector changes. Existing passkey verification, CSRF/auth tokens,
password/recovery validation and retry limits remain unchanged.

HaveAPI currently validates client/redirect, invokes the configuration handler
and approves the Rack::OAuth2 response. Rack::OAuth2 2.2.1 has no `extra` response
API. Add one narrow config callback, defaulting to no extra parameters, at the
successful authorization boundary. A HaveAPI-owned per-response adapter extends
success `protocol_params` with the normalized `theme` field; it must preserve
the original `code`, `state` and `session_state` and never overwrite standard
OAuth fields. Initially allow only this explicit cosmetic extension. Do not
patch Rack globally, rewrite arbitrary Location headers or modify redirect_uri.
The vpsAdmin override returns theme only for exact `theme_return=1`. Apply the
same hook to successful GET/SSO and POST paths; SSO may never render a page.
Other Config subclasses retain their existing behavior through the empty default.

Recovery is included for visual continuity: request, sent, email landing,
verification, password, completion and invalid/error pages use the shared colors,
logos and selector. Carry the enum through same-origin links/forms/redirects.
Recovery is a separate flow, not continuation of an old OAuth state: keep the
registered `authorization_start_uri` unchanged on return to service; do not
append new fields to arbitrary external clients. Its new login starts normally.
Same-browser recovery can reuse the OAuth origin's saved choice. A fresh email
link on another browser uses that browser's saved choice or auto. Do not add
theme to recovery tokens, email URLs, database rows or authorization records.
The return-capability bit is needed only while continuing an OAuth transaction;
it does not grant a recovery flow authority to extend an external return URL.

Without JavaScript, CSS still follows the OS, valid explicit request themes
render correctly and native forms retain their fields. Hide enhanced switches
until their handlers are installed; no-script persistence of a newly selected
theme is not a new requirement. A later generic consent page, if one is added,
must follow the same contract, but is outside this implementation.

## Declarative branding and fallback

Reuse `vpsadmin.deploymentConfig` → `config/deployment.json` →
`API::DeploymentConfig.dig`. Sources are vpsAdmin
`nixos/modules/vpsadmin/{main,api-app}.nix`,
`api/lib/vpsadmin/api/deployment_config.rb`, `api/models/sys_config.rb`, and site
`cluster/cz.vpsfree/vpsadmin/common/{api,frontend}.nix`.

Use nullable strings under `deploymentConfig.authentication`:
`logo_url`, `light_logo_url`, `dark_logo_url`. Per-scheme precedence is its
override, declarative common logo, then bundled vpsAdmin wordmark. Empty entries
inherit. There is no `core.logo_url` fallback. Validate external logo URLs using the
existing recovery rule (absolute HTTP(S), host, no userinfo or fragment) and
escape them in HTML. Include both selected external origins in recovery's
existing CSP so automatic scheme changes work. Do not accept asset URLs from
browser parameters.

The concrete no-configuration fallback is a small bundled inline SVG vpsAdmin
wordmark under `api/lib/vpsadmin/api/authentication/assets/`, loaded only from
that fixed packaged path by the shared branding renderer. Its foreground uses
the page's theme color. This needs no new HTTP route, remote fetch, PHP asset
dependency or `data:` CSP exception. The API package already copies the API
tree. The existing PHP `webui/public/template/vpsAdmin-logo.png` is available
as visual reference but is not packaged by the API. Test that the bundled asset
is present in the packaged API and legible in both schemes.

Copy the two supplied site PNGs to `configs/vpsadmin/auth-assets/`. In site
`common/frontend.nix`, serve them with exact nginx locations, e.g.
`/auth-assets/vpsfree.png` and `/auth-assets/vpsfree-dark.png`, using immutable
Nix-store aliases. Derive the normal/maintenance auth vhost names from existing
`config.vpsadmin.frontend.auth.*.virtualHost` fields. Set absolute HTTPS logo
URLs in `common/api.nix` for both API instances. Assets and config are owned by
the configuration repository; there is no new status-service dependency.

The user explicitly accepted removal of the legacy setting's compatibility
behavior. Remove its registration in `api/models/sys_config.rb`, its runtime
reads and obsolete seed/test setup. The bounded source check also found a read
in `authentication/webauthn_register.rb` and its template/spec: use the shared
declarative/default branding resolver there so removal does not break that page.
This is a logo-source adjustment, not a new WebAuthn registration theme flow.
No PHP consumer was found at the inspected head.

Do not create a database migration solely to delete dormant setting rows; their
presence must not influence new-code branding. Installations that configured
only `core.logo_url` now use the bundled logo until declarative branding is set.
Document this user-directed compatibility change. A single declarative common
logo is reused for both schemes; automatic recoloring of arbitrary artwork is
unsupported. Operators wanting matched dark branding provide both variants.
No schema/data migration is needed.

## Client entry, return and persistence

### React and BFF

Sources: `index.html`, `src/app/{auth,uiSettings}.tsx`,
`src/app/uiSettingsModel.ts`, `src/lib/auth/oauth2Client.ts`,
`src/lib/runtimeBootstrap.ts`, `bff/server.js` and `bff/oauth-error-page.js`.
The UI stores `system|light|dark`; the ThemeProvider resolves the effective
scheme, and the head script applies it before paint. Account settings currently
replace local settings after login. `/session.json` accepts exactly its three
existing token/session fields, so adding a theme there would break older clients.

Use one shared entry-URL helper for public Sign in, login page, expired-session
and retry paths. Add the current preference and return opt-in to the BFF start
URL and its authorize redirect; cover the supported legacy browser OAuth path
as well. Retain the initial preference beside the existing pending state (not
inside its random value). Legacy sessionStorage validation remains fail-closed;
guarding optional localStorage never permits login without valid state storage.

After state consumption and successful code exchange, the BFF writes one
short-lived host-only cosmetic cookie with exactly two allowlisted preferences:
`selected` is the valid returned preference, or the initiating preference when
the response has none; `initiating` is the preference retained with this pending
login attempt. These are preference enums, not resolved colors. Both normalize
to `light|dark|auto`, with React's `system` mapped at the boundary. The bounded
two-value payload contains no auth data, state, return destination or extensible
metadata envelope. Validate both fields when writing and consuming it; ignore
and clear malformed payloads rather than guessing the initiating preference.

The cookie is Secure on HTTPS, SameSite=Lax, host-only, scoped to the application
and readable by the first-paint script. Use a dedicated name and a 120-second
Max-Age; clear on consumption, and clear stale values on a new flow/failure.
It is not an authentication authority. No `/session.json` schema, callback URL
trust, endpoint, second cookie or optional sessionStorage baseline is added.
The legacy browser callback uses the same handoff after its existing validation
and successful exchange, preserving the existing hard reload. Errors keep the
initial preference in their existing error/retry paths, never from failed
callback fields. Lead accepted this bounded two-value clarification on
2026-11-26: it preserves no-record save semantics even when optional browser
storage is denied. Document the meanings once in the client helper and its tests.

The head script reads but does not prematurely delete the handoff. The settings
provider consumes it into memory, applies it immediately, then merges only the
theme into the loaded account settings. Preserve every other server setting and
the original saved-server snapshot so the existing debounce writes a difference
once; retain the pending preference through settings-load retry and clear it
after incorporation. Guard localStorage acquisition/read/write. This also works
with localStorage denied and otherwise functional OAuth cookies.

Recommended visible persistence: the preference carried through successful
login wins for that login, including auto; it becomes the React browser setting
and the account theme through the existing settings save when account settings
are enabled. With an existing account record, save only if different. With no
record, retain the existing no-implicit-write behavior when selected equals
initiating; when they differ, the actual OAuth theme change can use the ordinary
explicit-settings save path. Compare preferences, so auto and explicit dark are
different even while the OS is dark. A missing/invalid initiating baseline is
not evidence of a change and must not create an account settings record.
An unchanged login therefore need not create an account settings record. With
server-backed settings disabled, persistence remains local. No new preference
service or separate synchronization loop is required.

Bounded package-C refinement approved by the lead: necessary optional-display-
storage guards brought the existing mutation-lock hook to 516 lines against its
500-line structural limit. Extract only the storage-event display reader into
the existing `localMutationLockStorage.ts`. Preserve storage-read timing, the
captured timestamp, per-object handling and corrupt-value parsing. Return only
the bounded display result or no update. Mutation acquisition, writes, reducer
behavior and OAuth remain unchanged; this does not introduce a general storage
abstraction or a structural-debt exception.

Implementer2 owns the focused storage-event, integrity, type and structural
checks and consolidates the successor before the same independent reviewer
assesses the affected architecture/risk lanes. This refinement does not change
package B's CI source-selection brief or require additional architect checks.

### HaveAPI documentation

Sources: `servers/ruby/lib/haveapi/documentation_oauth.rb`,
`public/js/documentation.js`, `views/version_sidebar/authentication_control.erb`,
and `doc/en/{documentation-ui,documentation-oauth}.md` (Ruby server paths are
relative to `servers/ruby/` where applicable).

Documentation uses ordinary same-window redirects, not auth postMessage or a
popup. Add theme/opt-in to the existing bounded login target builder and click/
auxclick path. Retain initiating theme as an optional bounded field in the
encrypted pending cookie. Accept old pending records without it; keep state,
PKCE, cookie purposes, lifetime, origin checks and bounded return fields intact.
Extend the strict callback allowlist only for scalar `theme`, and use it only
for a successful pending attempt that opted in. Duplicates and malformed
structures retain strict rejection. Invalid/unknown enum values cannot replace
the saved preference. Authenticated cookie shape and API credential isolation
remain unchanged.

After validated success/exchange, a short-lived host-only cosmetic handoff
cookie lets the existing documentation bootstrap merge only theme into
`haveapi.docs.preferences.v1`, before applying the page scheme, then clear it.
Keep language, client and example-detail preferences. This avoids adding a new
public return URL or changing documentation navigation selectors. Handle
storage failure in memory, with cookie-based handoff for the immediate return.

The existing callback error response is an unstyled paragraph and retry link.
Reuse a minimal existing documentation appearance wrapper and initiating theme
for that response/retry; do not build a separate status screen. Valid pending
return fields may be retained under the existing bounded return validator; never
take a return URL from an error. Switch user adds the current theme to its native
CSRF-protected form and the fixed login restart after successful revocation.
Ordinary logout retains its existing scope and behavior. Failure/cancel retains
the current/initiating docs preference and existing session rules.

## Compatibility, deployment and recovery

| Combination | Supported behavior |
| --- | --- |
| Old client → new provider | No opt-in means no new callback field; provider may use local/auto appearance |
| New client → old provider | Unknown request extras are ignored by current provider; client retains initial preference without response theme |
| New client → new provider | Successful callback returns selected preference; errors retain initiating preference |
| New BFF → old React | Existing bootstrap/session JSON unchanged; cosmetic cookie is safely ignored and expires |
| New React → old BFF | Missing handoff keeps local preference and existing login behavior; full round-trip requires paired rollout |
| Old docs pending cookie → new docs | Optional new fields absent; normal state/PKCE flow remains valid |
| New pending cookie → rolled-back docs | Old exact-key reader may reject this in-flight login; retry starts a fresh one |

PHP makes no request changes, shares no theme storage, and receives no callback
theme. OAuth itself can use its origin preference when PHP starts login; PHP
remains light. The `core.logo_url` setting is intentionally removed from the
registered public sysconfig surface. No generated SDK, protocol-version, token,
database-schema or node-interface change is otherwise expected. Assess the
final source diff, including any declarations derived from the sysconfig
registry; only actual declared-contract changes trigger client synchronization.

### HaveAPI source-package identity

The lead accepted an exact source pin through vpsAdmin's existing
`packages/ruby-source-gem-config.nix` helper, limited to the `haveapi` server
gem. Keep unrelated client gems unchanged. A fixed repository revision/hash
must identify the completed A+D source; its prepared derivation must include
shared documentation produced from that same source and an explicit shipped-file
inventory suitable for an archive without `.git`. Both packaged API and API dev
shell use that prepared input. Check actual packaged Ruby code, static assets and
documentation routes, not just successful Nix evaluation.

The inspected source declares HaveAPI 0.32.0, while vpsAdmin currently requires
the published 0.32.2 gem. Never relabel source as 0.32.2 only in Nix, patch version
strings to imply a release, or silently lower the ordinary registry requirement.
Before the final pin, package B must establish the source's relationship to
required 0.32.2 behavior and reconcile effective Gemfile/lock/runtime identity.
An isolated source override can use its honest source version; ordinary registry
installs retain their supported minimum. Any schema-export tooling guard remains
truthful to its selected declaration, with its deliberate published tooling
override assessed separately. No package publication is authorized or needed
merely to prepare this source-pinned implementation.

Settled package-B route (2026-11-26): use the existing source-gem normalization
pipeline in `tasks/gem_updates.rb`, not a second patch stream against the registry
gem. The owners' bounded comparison of source baseline
`4c126e3b0ed259b2be18a241a0c4c716046eb816` with `v0.32.2` found no lost server
runtime fixes: differences were the source version, compatible client constraint
and a documentation label. Keep the exact comparison and final A+D revision in
the package evidence; this source comparison is not packaged-runtime validation.

- `api/Gemfile` uses actual `= 0.32.0` with a path only when the explicit
  `VPSADMIN_HAVEAPI_PATH` override selects the prepared source; its ordinary
  branch retains `~> 0.32.2`.
- `write_api_gemfile` emits a deterministic package Gemfile with actual
  `= 0.32.0`, rather than retaining the environment-dependent branch. Generate
  its lock/gemset against the prepared source and reuse the existing
  `normalize_lockfile` / `normalize_gemset` handling. Final generated metadata
  contains no transient checkout path. The package's runtime effective Gemfile,
  lock, gemspec and `HaveAPI::VERSION` must agree without relying on a host
  environment override.
- The prepared fixed-source derivation copies the shared docs and replaces only
  the archive-unsafe Git-derived file list with an equivalent shipped-file
  inventory. The same derivation supplies the API dev-shell path and package
  gemConfig. Published 0.32.2 client gems remain unchanged.
- Keep the schema-export tooling's deliberate published `= 0.32.2` override
  and original ordinary-declaration guard. Since merely retaining that guard
  would not stop the new source branch from taking precedence, reject inherited
  `VPSADMIN_HAVEAPI_PATH` for this isolated exporter, or use its existing isolation
  boundary to remove it explicitly. A focused check must prove the exporter
  cannot silently resolve the source branch. No schema export/regeneration is
  required solely for this packaging change.

The selected route is implementation-ready; the final immutable pin and actual
packaged/dev verification remain package-B deliverables. Respect any lead-owned
source/check freeze before editing the affected Gemfiles.

Native API CI must select that same source before Bundler installs dependencies.
The initial full/core foundation jobs at vpsAdmin
`1d3f5bcae05f3d44ca9ad22011721202c48c0124` selected ordinary RubyGems HaveAPI
0.32.2 and failed the two success-callback theme cases. This is dependency
selection evidence; it does not establish a product defect in the tested source
package. The correction reuses the repository's existing Nix-install workflow
convention: evaluate the locked nixpkgs input, build only
`packages/haveapi-source.nix` with `callPackage`, and export the resulting
prepared path as `VPSADMIN_HAVEAPI_PATH` before `ruby/setup-ruby` invokes Bundler
in both API spec matrices. Keep the ordinary Gemfile branch intact.

No new metadata parser, fetch/unpack helper, pin authority, flake output or
general CI-runner conversion is needed. Key Bundler's cache by the selected
prepared-source identity so an unchanged 0.32.0 version string cannot reuse a
different source. Before database/spec setup, assert the loaded HaveAPI gem path
and expected response-hook interface come from that prepared input; append its
identity and loaded server/generator versions to the existing environment
receipt. Preserve full/core topic manifests and coverage aggregation. First
validate source selection and the two affected callback cases; let the normal
CI coverage run on the corrected committed head. Other Ruby components retain
their own dependency setup. The API owner retains diagnosis/checks and the lead
applies the existing narrow-fix/affected-lane review policy.

Bounded CI environment correction: the lead's corrected-B62 hosted evidence
passed source provenance for exact HaveAPI
`439beea801df3139b7154283a171f53c68295939` / server 0.32.0 / generators 0.32.2,
then ran zero examples because MariaDB received EACCES while creating files
under the inherited install-nix-action `TMPDIR` in `runner_work/_temp`. The
AppArmor explanation remains unproven; record the observed failure without
claiming that mechanism.

Set step-level `TMPDIR: /tmp` only on **Run RSpec** in both full/core jobs. This
restores the prior temporary-database location while preserving the selected
source, cache, runner and test contracts. Do not change database code, relax
permissions or alter the Nix installer environment. Package B owns a faithful
inherited-temp/step-environment `Dir.mktmpdir` proof and the official TMPDIR
assignment evidence, then hooks/history consolidation and the same reviewer's
affected general/risk lanes. Final hosted execution supplies the runtime proof;
do not repeat database/spec batches merely to diagnose this environment setting.
This note releases no held provider, user or empty-branding fixture work and
does not release package E before the lead's final-B disposition.

### Explicit documentation generator profiles

The first actual-source API check failed before any examples ran: the server
reports 0.32.0 while the installed Go generator reports 0.32.2. Rust and
TypeScript have the same mismatch. This exposed the implicit profile default,
not a requirement to source-package every generator. At HaveAPI
`439beea801df3139b7154283a171f53c68295939`,
`servers/ruby/lib/haveapi/documentation_clients.rb#validate_config` defaults
`generator_version` to the server version; each loader checks that configured
version against its actual installed generator. The existing explicit override
is documented in `doc/en/client-examples.md` under Configure an API client.

Lead decision, 2026-11-26: vpsAdmin sets fixed `generator_version: '0.32.2'`
on each of its existing Go, Rust and TypeScript profiles in
`api/lib/vpsadmin/api.rb`. Keep the exact source server's honest 0.32.0 identity
and published 0.32.2 generators/client runtime. The existing configured-versus-
installed mismatch checks remain active. Do not derive the expected value from
the loaded generator's VERSION, relabel versions or expand the source-gem
closure. This uses the supported explicit profile interface and avoids another
three source packages and their packaging requirements.

Replace vpsAdmin's old server/generator version-equality assertion and prose
with this independently pinned profile policy. Keep explicit profile versions,
installed dependency locks and actual generator interfaces aligned on future
updates; a mismatch must still fail clearly. This changes the bundle's previous
same-version convention, not generated SDK identities, API schemas or HaveAPI's
profile-validation behavior. Update `docs/api-client-examples.md` and the
focused `api/spec/lib/vpsadmin/api/documentation_clients_spec.rb`; the lead
applies the writing pass before commit. Include this contract/dependency change
in B's ordinary final review with all applicable lanes, without an extra review
gate or release.

Before another behavior batch, B must run a database-free check in the actual
selected environment which requires the real server and three real generators,
records their versions/source paths and registers all three unchanged package
identities with explicit 0.32.2 expectations. This must prove their profile
interfaces load, rather than merely printing version constants. Then run the
smallest existing mounted-profile/renderer examples needed to prove actual
rendering and resume the affected OAuth behavior checks. Do not repeat a broad
documentation suite to diagnose this known setup mismatch. B owns evidence and
failure diagnosis; source inspection here is not a passing runtime result.

Proposed rollout, under later deployment authority:

1. Land/package compatible HaveAPI response support and docs consumer changes;
   update vpsAdmin's pinned HaveAPI dependency using its existing packaging flow.
   A required public package release needs its own approval. Development can use
   an exact compatible source/package input without inventing a version.
2. Prepare and serve the static site logo paths on normal/maintenance frontends
   before enabling their URLs. Build the API workers with matching framework,
   provider, templates and bundled assets. Activate new branding only on workers
   with the new provider; restart all workers because deployment config is cached.
3. Roll out React frontend and BFF as their normal matched release. Enable docs
   theme exchange with the upgraded documentation package. Mixed-version fallback
   keeps authentication working but does not claim full theme round-trip until
   both ends are new. API docs live in that same API/package deployment.
4. Verify real chosen revisions/asset responses and the isolated browser matrix.
   No production accounts or mutations are needed to prepare these checks.

Site changes are prepared last against settled app/package interfaces; frontend
asset activation precedes their API configuration use. Use confctl channel
commands for exact input updates, and inspect the complete lock/input graph.
No vpsAdminOS or kernel change is required. Integration is a separate explicit
repository/target decision; implementation authorization performs none of these
operations by itself.

Rollback restores the previous matched API/HaveAPI/config and React/BFF releases;
older binaries use their previous configuration and setting semantics. Do not
preserve a legacy fallback in new code to support rollback. No setting-row
deletion is part of this change; exact old branding remains dependent on the
old deployment's configuration, not the new declarative keys. New JSON branding
keys are ignored by the old API. Extra static assets may remain harmlessly
available. Theme localStorage values and cosmetic cookies can be ignored/expire;
there is no auth/data conversion. An in-flight new documentation pending cookie
may require one fresh sign-in after rollback. Do not rotate auth secrets, delete
clients or clear authenticated sessions merely to roll appearance back.

## Implementation packages

These accepted briefs define authorized implementation scope. The lead allocates
packages, confirms capacity/current heads and coordinates short shared Git
mutation windows. All owners supply exact base/head, changed files, checks,
remaining gaps and whole-branch history/migration provenance. No migrations are
planned. Independent final review is lead-owned.

| Package / owner | Files and deliverable | Dependencies and acceptance |
| --- | --- | --- |
| A: HaveAPI response extension / implementer1 | `authentication/oauth2/{provider,config}.rb`, `spec/authentication/oauth2_spec.rb`, provider-facing contract documentation | First; safe success-only hook for POST and SSO GET, empty default, only bounded theme extension, unchanged state/code/redirect behavior |
| B: vpsAdmin OAuth and branding / implementer0 | `authentication/oauth2_config.rb`, both OAuth/recovery ERBs and recovery controller; small shared appearance/branding helper and bundled SVG; `api/models/sys_config.rb`, obsolete test seed/setup, WebAuthn registration controller/template/spec for logo source only; existing OAuth/recovery specs; `docs/oauth-appearance.md` plus index; dependency/package files for A | A interface settled; complete forms/errors/MFA/reset/recovery, enum/opt-in propagation, declarative/default branding with no legacy setting reads or registration, CSP and packaged assets |
| C: React/BFF exchange / implementer2 | `index.html`, `src/app/{auth,uiSettings}.tsx`, settings model, `src/lib/auth/oauth2Client.ts`, small enum/URL helper, `bff/{server,oauth-error-page}.js`; necessary entry/retry call sites; listed unit/BFF/browser tests and design/work log docs | Stable wire contract; may proceed alongside B/D; both OAuth paths, prepaint/memory handoff, account merge, errors/retries and old/new compatibility |
| D: HaveAPI docs exchange / implementer1 | `documentation_oauth.rb`, `public/js/documentation.js`, `views/version_sidebar/authentication_control.erb`, existing shared/error appearance pieces; docs OAuth/fixture/JS tests; `doc/en/{documentation-oauth,documentation-ui}.md` | After A owner has reported completion; stable wire contract; strict callback handling, optional pending data, clean return, switch/retry/local persistence |
| E: site assets/config / implementer3 | `configs/vpsadmin/auth-assets/*`, `cluster/cz.vpsfree/vpsadmin/common/{api,frontend}.nix`, config README and existing OAuth operations guide; exact channel pins after app acceptance | B/D interfaces and asset paths settled; logos served before reference, API1/API2 + auth frontends evaluate/build, source provenance and rollback preserved |

A and D share a repository/owner and run sequentially. B/C can proceed against
A's settled contract with compatible development dependencies; their final
integration checks require the actual shared package. E may prepare static assets
independently, but no config/pin activation occurs before compatible packages.
All application edits belong to implementers. Architect owns this brief and
consequential design clarification; lead owns scope/release/acceptance.

## Checks and acceptance evidence

Planning performed source inspection only. The commands below are future checks,
not reported passes. Implementers read the current repository procedures before
running them; uncertain/long checks use the monitor skill.

Quick checks, then committed independent review, then longer integration:

- vpsAdmin: inside `nix develop .#api`, touched-file RuboCop and focused
  `bundle exec rspec spec/lib/vpsadmin/api/authentication/oauth2_config_spec.rb
  spec/api/routes/password_recovery_route_spec.rb`, plus shared-helper specs.
  Use required full/core plugin modes and retain exact topic coverage. Assess
  custom-route coverage only if implementation adds routes; the inline default
  asset does not require one.
- HaveAPI: prepare docs with the repository's `make doc`; use the server Ruby
  shell and focused `spec/authentication/oauth2_spec.rb`,
  `spec/documentation/oauth_spec.rb`, `oauth_fixture_spec.rb`; run
  `node servers/ruby/spec/client_examples/assets/documentation_test.cjs`.
- React: pinned Nix environment, typecheck and focused OAuth/settings/layout
  tests (`oauth2Client.test.ts`, `OAuthPages.test.tsx`, `uiSettings.test.tsx`,
  `uiSettingsModel.test.ts`, `PublicLayout.test.tsx`), `npm run test:bff`,
  `npm run typecheck:bff:core`, and `npm run audit:design-docs`. Relevant BFF
  homes include `server.test.js`, `security.test.js`, `oauth-error-page.test.js`.
- Site: Nix formatting and selected configuration evaluation; after review,
  normal builds for API1/API2 and the auth frontend owners. Do not select node
  builds. Full HaveAPI docs checks, package builds, vpsAdmin `services-up`, and
  applicable browser suites follow final review under each repository's rules.

Browser acceptance uses isolated accounts/fixtures, desktop and narrow/touch
views, and captures actual rendered light/dark screens. Cover:

1. All three preferences at entry and return, automatic OS change, no unwanted
   first-paint flash, keyboard selection and accessible names, contrast,
   autocomplete attributes and filled-control appearance,
   disabled/loading/errors, blocked localStorage and no-script fallback.
2. Password, invalid credentials, TOTP and passkey success/failure/retry,
   forced reset, cancel and SSO without rendering; recovery request/email/MFA/
   password/completion/error continuity and unchanged registered service return.
3. React/BFF and legacy browser callbacks: state mismatch/expiry/replay, failed
   exchange, absent/invalid/duplicate theme, selector changes, account settings
   load/save retry, unchanged-login/no-record behavior with denied optional
   storage, malformed/timed-out handoff, direct/retry/new-tab entry and unrelated
   settings retained.
4. Docs success/cancel/error/retry/switch user, strict query/origin/CSRF checks,
   old pending cookie acceptance, preference JSON fields retained and clean
   return navigation. The docs cookie must never authenticate API actions.
5. Mixed-version rows above, PHP without theme opt-in, scheme/common/bundled
   logo precedence, dormant `core.logo_url` ignored and registration removed,
   WebAuthn registration logo rendering, both site-logo aspect ratios and
   recovery CSP in each scheme.

Add focused tests for semantic behavior, not copies of implementation details.
Source packet and final review must include complete base-to-head series, final
diff, actual dependency inputs, no-migration conclusion, API declaration-neutral
assessment, and screenshots/evidence limitations. Review scope includes auth
security invariants and consistency with existing forms/feedback.

### Remaining provider browser coverage: bounded B fixture brief

Lead accepted this verification refinement on 2026-11-26. Implementer0 owns
preparation within the existing B package; the parent owns the eventual native
driver. This closes unrun provider flows after C default (7 scenarios), C site
(6) and D (6). Reuse their terminal results and existing route/helper/framework,
installed-package and services proofs within their demonstrated scope. There
is no product change, old-provider stack, manual screen-reader campaign or
password-manager automation in this batch.

**Preparation is released; live work remains held.** Implementer0 may write
the disjoint ignored files under `browser-fixture/`:
`b-provider-fixture.rb`, `b-provider-acceptance.mjs`,
`b-private-manifest.json`, `b-recovery-links.json` and `captures-provider/`.
Verify they are Git-ignored and untracked before writing sensitive content;
private JSON files use mode 0600 and private capture directories mode 0700.
Do not edit the running `server.rb`, original `private-manifest.json`,
`branding.json`, C/D scripts or product source. Script preparation and static
syntax checks must not load the API, attach a database, authenticate, create
users, process mail, reload branding or launch a browser/service. The parent
launches the exact prepared driver only after all C/default/site/D work is
terminal and it explicitly opens the exclusive provider window.

**Attach only; no provider refresh.** The earlier proposed restart is withdrawn:
`server.rb` calls `SchemaExport::Bootstrap.load`, which starts a new TestDb,
loads schema and seeds data. Restarting would replace the protected C/D data;
SIGUSR1 reloads branding only. Use the current API/TLS/Chromium and existing
database, without restart, SchemaExport/SpecSeed bootstrap, schema loading,
new attach-existing-server mode, service, route or framework. The API sees new
rows through its existing model interfaces.

Before any live action, the parent verifies the registered provider's current
service ID, PID, argv/source and its owned MariaDB PID/datadir/database name,
loopback endpoint and TLS identity, plus `/v7.0/` readiness. Earlier receipt
`0bcd9c93-34e9-4e55-ac2f-12649061112e`, PID 1566923, backend 5190 and auth TLS
5189 identifies the candidate, not fresh readiness. Parse the exact owned
TestDb `state_dir/env` metadata (`DATABASE_URL`, `STATE_DIR`) privately; never
eval it, print connection secrets or accept arbitrary inherited connection
overrides. Attach failure must not fall back to creating a database. Bind the
helper to this verified instance and record sanitized before/after identity
and readiness evidence, rather than claiming a provider refresh.

Create only two additional low-privilege synthetic users (MFA/recovery and
forced reset) and one separate synthetic OAuth client through existing model
interfaces. Use `User.new` and canonical `User#set_password`; do not invoke
SpecSeed to create these rows. Reuse the existing local callback and a fixed registered
`authorization_start_uri`; do not add a callback route. The original manifest's
two normal users and C/D clients, credentials, settings and existing SSO records
are protected. Record private before/after comparisons and report only whether
they are unchanged. New B authentication/session/recovery records must belong
to B identities. No global reset, deletion/reseed or signing-key rotation is
allowed. Reuse the existing canonical mail-template/test-node prerequisites
only as needed in this isolated fixture; a prerequisite that would alter
protected data stops preparation/execution for owner diagnosis.

Owner0's subsequent full signer inspection corrected the presumed unlock
prerequisite: `TransactionSigner#can_sign?` currently always returns true, while
`#sign_base64` returns nil without an in-memory key. The operation specs unlock
for signature assertions; that setup alone does not establish a native recovery
requirement. Preserve the current optional-signature behavior. Do not install
keys, unlock the helper/Puma or authenticate an admin merely because bootstrap
has no unlock, and do not treat `can_sign?` as proof that a key is loaded.

The lead's conditional operator allowance remains dormant unless an actual
canonical prerequisite requires signing. Only then, in the parent-owned post-D
window, verify the requirement against the exact Puma process and use the
existing synthetic SpecSeed admin through the normal local authenticated
`ApiServer::UnlockTransactionSigningKey` action with the private fixture
passphrase. Unlocking the helper does not unlock Puma. No third user, new key,
rotation, unconditional unlock, production/external API or auth/CSRF bypass is
permitted. Preserve C/D SSO and isolate any operator credential/session from
browser captures and the low-privilege identities. Identity, permission or
prerequisite contradictions stop the batch; they do not authorize another
setup mechanism or an automatic retry.

**Canonical recovery and private mail capture.** Submit the ordinary HTTP
`POST /oauth2/password-reset`; it enqueues `PasswordRecoverySubmission`.
Use one bounded `PasswordRecoveryWorker#process_next` per dedicated submission,
which invokes `Operations::Authentication::RequestPasswordRecovery.run`.
The operation generates the real token, persists its digest/expiry and renders
the link through `Account#reset_url` and `TransactionChains::PasswordRecoveryMail`.
Read only that B request's `MailLog` rendered link into the private links file.
Verify no unrelated pending submission can be claimed before invoking the
worker. Leave `Transactions::Mail::Send` queued and unexecuted: no transaction
dispatcher, SMTP adapter, production mail or new daemon is needed.

Use at most two canonical recovery submissions/captures: one for the completed
flow, then one unused link for expiry. Expire only that second B recovery
record through the existing model interface before following its link. Reusing
the consumed first token proves replay rejection, not expiry. Do not fabricate
tokens, verification results or auth state. Use only the mail/test-node setup
actually required by these operations, preserving the optional-signature
behavior above; do not copy signature-specific assertions' setup or run global
test reset helpers against this shared fixture.

One native script executes these six sequential chains, with isolated B browser
contexts and the existing CDP virtual authenticator:

| Chain | Required observable result |
| --- | --- |
| 1. Credentials and controls | Invalid credentials rerender retains preference, return capability and normal feedback. Keyboard selection, accessible names, visible focus and 44px targets work at desktop/narrow widths. A no-JS context retains native login/forms and CSS fallback. Check autocomplete attributes and filled-control colors; synthetic filling is not real password-manager autofill evidence. |
| 2. TOTP | B MFA user reaches the real challenge; an invalid code displays the normal themed error, and a valid TOTP retry continues with the chosen preference. Method-switch coverage follows enrollment in chain 3. |
| 3. Passkey and registration | Enroll through the existing real registration flow with a CDP virtual authenticator; the light registration page renders declarative/default branding. After enrollment, verify method switching retains theme/continuation fields, then exercise a rejected/cancelled assertion and successful retry without stubbing verification. |
| 4. Forced reset | B reset user reaches the real forced-reset form; invalid confirmation/validation preserves themed feedback, then valid submission resumes authorization normally. |
| 5. Recovery | Request/sent and private email landing lead to an invalid TOTP attempt, then the real recovery passkey rejection/valid retry using chain 3's credential. This exercises recovery's distinct browser appearance/URL handling within the same token. Password error/retry, completion and a second unused expired-link rejection retain expected appearance. Same-origin steps retain preference; a fresh email context uses its own saved/auto mode. Check selected logo/CSP and the unchanged registered service-return URL, with no theme added to it. |
| 6. SSO and opt-out | Reuse only B's authenticated SSO session for GET authorization without the credentials page. Opt-in success returns the selected enum; the old-client-shaped request omits `theme_return` and receives no response theme. Preserve ordinary callback/state checks and avoid exposing code/state values. |

The TOTP-only fixture has no passkey method to switch to before chain 3;
do not fabricate that state. Chain 5 reuses the canonical enrolled credential
and existing authenticator, with no additional mail, recovery submission or
browser stack. Set the dedicated client's existing
`authorization_start_requires_user_action: true` so recovery completion and
the exact registered service-return link can both be observed through the
normal flow. This fixture choice changes no product behavior.

Exercise light/dark/auto across the chains rather than multiplying every flow
by every theme. Reuse C/site logo and preference evidence; do not mutate shared
branding to repeat it. The provider packet reports any needed but unavailable
branding condition before launch. DOM/keyboard evidence is not a claim of a
manual screen-reader run, and the virtual authenticator is not physical-key
coverage.

Disable raw auth traces, HAR, video and unsanitized URL/network/console dumps.
Never print passwords, OTP seeds/codes, credentials, cookies, auth/state/code
values, recovery links/fragments, mail bodies or DB connection metadata.
Captures contain only rendered UI with sensitive fields masked; do not capture
enrollment secrets/QRs or browser address bars. Driver errors must be sanitized
before leaving private output. Durable evidence contains scenario/assertion
names, sanitized results, tested heads/installed inputs, script hashes and
capture paths, without private values.

Plan one 5–10 minute native batch, with a 15-minute deadline, bounded element/
request waits and at most one TOTP-window wait. Fail fast on the first failed
precondition/assertion, unexpected request/destination, mail dispatch attempt or
protected-data change. Keep partial results and the exact stopped step; do not
automatically retry the batch, restart services or reset data. Owner0 diagnoses
failures and proposes only the smallest affected follow-up. Parent uses the
existing native monitoring policy. Preparation completion reports paths/hashes,
static-check results, prerequisite order and remaining unrun coverage to the
lead; no architect tests, service/data mutations or native execution are part
of this amendment.

### Accepted hostname companion for the remaining B chains

The lead accepted this narrowly scoped fixture exception after static origin
preflight. It supersedes the earlier no-new-service/no-auth-origin-change
boundary only as described here. Implementation preparation may proceed;
service, TLS, configuration and browser mutations remain parent-owned and held
until the exact prepared hashes, transition plan and recovery are accepted.
Implementer0 owns the companion and helper/runner successors; implementer2 owns
the existing TLS fixture's candidate and rollback configuration. Neither edits
the other's active files. Preparation has a 15-minute milestone; return an
actual contradiction instead of expanding the fixture.

The original IP origin is unsuitable for native WebAuthn credential creation.
This is a supported-origin constraint, not a proven diagnosis of attempt 1:
the failed callback's message was not retained and zero credentials persisted.
Preserve PASS1/2, existing B setup and the original helper/runner receipts
(`df1da4308a48d654a3a4f6e517283f6879856ac66e00acc298c151bff53c3e9a`
and `8805782fbe1db092e2b3a622047fed27ad9430ef9f3e54d599ea472b50c6a636`).
Run only the remaining four chains with normal fresh B authentication where
needed; do not repeat the passed chains or re-create B identities.

Source basis at vpsAdmin `913806a998d66f80fcc81757d402d1797f127c43`:
`API.default` configures WebAuthn once from `core.auth_url`; the fixture's only
reload signal changes branding. `tools/test_db.rb:364–379` registers an exit
handler that stops and prunes its TestDb. Therefore the original registered
provider must remain alive and untouched, including its database ownership.
No supported in-process WebAuthn reload was found. Do not inject code, alter
signals, restart/stop that provider, or call Bootstrap/schema/SpecSeed.

Use one separately registered B-only Puma companion from the same exact
installed API package and dependency closure. Attach to the freshly guarded
existing TestDb using the prior private connection/ownership checks; the
database owner remains the original provider PID and its direct MariaDB child,
not the companion. Require installed `api/lib/vpsadmin`, then call ordinary
`API.default`; omit the original fixture's client-creation/documentation
configuration block and all data setup. Mount the real app on free loopback
`127.0.0.1:5191`, with its own registration and PID receipt. No new product
route, API behavior, plugin migration or framework is introduced. Preserve
the current branding input and optional-signature behavior.

Before mounting, capture the existing `core.auth_url` row identity and value
privately and change only its value to `https://localhost:5189`, using
`SysConfig.find_by!(category: 'core', name: 'auth_url').update!(value: ...)`.
Do not use the currently broken `SysConfig.set` convenience method or fix it
as part of this task. Keep `core.api_url`, original manifests, all original
users/clients/SSO and branding unchanged. `SysConfig.get` is uncached, so this
temporary setting affects both processes: the exclusive window permits no
C/D or unrelated auth work. It is needed for canonical recovery mail links
(`RequestPasswordRecovery::Account#reset_url`) and OAuth action URLs; changing
only the runner or proxy would leave an inconsistent flow.

The existing certificate has `DNS:localhost` and `IP Address:127.0.0.1` SANs.
Add only a `localhost` SNI/Host vhost on the existing loopback TLS listener
5189, proxying to 5191 with fixed `Host: localhost:5189`, HTTPS forwarding and
the same existing loopback forwarding headers; clear forwarded Host as before.
Keep UI and IP-provider server blocks unchanged and retain their TLS identity.
The new vhost may reuse the exact existing logo aliases; configured IP logo
URLs remain valid under the existing CSP. No new certificate, DNS service or
trust bypass is needed. Confirm localhost resolves to the selected loopback
listener without changing browser security or accepting an unexpected host.

Browser origin, proxy Host, API allowed origin and recovery links must all be
`https://localhost:5189`. Leave the normal RP-ID configuration unset: WebAuthn
3.5.1 creation options use the normal caller hostname and verification derives
the RP ID from the single allowed origin when no explicit ID is set. Thus the
effective RP ID is `localhost`; do not substitute an IP ID, inject credentials,
override browser domain validation or broaden allowed origins. Original B
client callback/service-return URIs stay fixed. Use fresh B browser contexts;
do not copy C/D cookies or count old IP cookies as hostname SSO evidence.

Bounded successors may update only their explicit auth-origin checks, real
recovery-link validation, companion identity and existing-setup continuation.
Retain the original files/receipts and report successor paths/hashes. Keep the
original-provider/database binding in the helper; separately verify companion
registration/PID/package and TLS routing. Before any write, compare protected
records and capture the auth_url baseline. During the override, verify that
the only allowed settings difference is that exact row/value and report it
as active. A passing protected-user comparison is not a claim that settings
are restored. Do not rewrite baselines to hide the override.

Parent transition order: verify identities, current setup and free port;
retain the exact previous TLS configuration and private auth_url restoration
record; set the bounded origin, launch the registered companion, validate its
source/readiness, then apply the syntax-checked TLS candidate through the
existing registration. Check CA/hostname/routing agreement before the single
remaining-four browser batch. Keep the existing 5–10 minute expectation,
15-minute deadline, fail-fast, secret-output restrictions and two-recovery-
submission cap. Sanitized registration outcomes may distinguish browser create
failure from begin/finish rejection without dumping tokens or response bodies.

On success or failure, cease browser/auth requests, restore the exact previous
auth_url value on the same row and restore the prior TLS configuration before
final protected-settings/helper verification. Record original provider/DB
identity, original users/clients/SSO equality, settings restoration and original
IP/UI readiness. If an intervening value, ownership mismatch or uncertain
mutation prevents exact restoration, stop and report that recovery obligation;
do not overwrite unknown changes or claim completion. The companion remains
registered and retained without further auth traffic; session/services/roots
are not stopped or cleaned up by this brief.

Evidence must distinguish retained IP PASS1/2 from the hostname remaining-four
results, include the companion's actual installed source/dependency identity,
script/TLS hashes, real credential persistence, auth/recovery outcomes and
restoration proof. This changes disposable fixture configuration only. Product
heads and earlier reviewed code stay unchanged; no additional native run or
success is claimed by this source-backed design amendment.

### B virtual-credential checkpoint recovery

This is a bounded recovery of the existing real B credential, not another
enrollment or a product change. Attempt 3 completed registration and real
rejected/valid passkey MFA, method switching and OAuth return, then failed its
private checkpoint. Preserve those leaf results and the original mode-0600
credential file. Its counter predates the accepted assertion; do not reuse it
as current or infer a replacement from clicks. Remaining reset/recovery/SSO
execution stays held for the lead's frozen-plan acceptance.

The single authorized isolated CDP add/get probe completed in 1.624 seconds,
without navigation, network, assertions, database access or file writes. It
reproduced only removal of `userName`, `userDisplayName` and `userHandle`.
No fields were added or changed; key bytes, credential ID and RP ID were equal,
counter stayed 1, and `isResidentCredential`, `backupEligibility` and
`backupState` all remained false. The initial saved handle is nonempty. These
facts explain the overstrict whole-object checkpoint comparison; they do not
show an authentication defect or reconstruct the lost post-assertion counter.

Installed Playwright 1.61 `playwright-core/types/protocol.d.ts:19714–19738`
declares CDP `Credential.userHandle` optional. Its comment describes the user
mapping but does not claim a resident-only restriction. Both `addCredential`
and `getCredentials` use that type. The probe establishes omission for this
exact nonresident credential, not a general permission to discard handles.
At vpsAdmin `913806a998d66f80fcc81757d402d1797f127c43`,
`resources/webauthn.rb` Authentication::Begin resolves the user from the valid
MFA token and supplies only that user's enabled credential IDs. Recovery's
`webauthn_begin` does the same for the eligible locked recovery user;
`PasswordRecoveryWebauthn` locks the user/recovery/challenge and calls the same
`WebauthnFactor`. That factor matches the exact user's enabled external ID,
then verifies signature/challenge/origin/RP and the persisted counter under
lock. WebAuthn 3.5.1 permits an absent assertion userHandle. These known-user,
ID-bound paths support the observed omission without changing user authority.
No discoverable/resident or username-less flow is being certified.

The permitted checkpoint correction is specific: for this saved credential
and proven runtime, accept omission of those three fields only while
`isResidentCredential` stays false and the canonical known-user mapping above
remains in use. Preserve the original handle in the original private evidence;
do not fabricate it in an assertion or switch resident mode. A returned handle
must equal the saved bytes; an empty/different value is not the observed omission.
Keep credential ID, private key bytes, RP ID, resident flag, backup flags and
every other exported field unchanged, with only the separately checked counter
allowed to advance. Any other normalization needs owner disposition; do not
ignore all optional or identity fields.

With that concrete condition established, the lead's conditional release
permits one exact authoritative-counter read by owner0 under the existing
original-provider/DB and private credential provenance guards. Use a read-only
transaction and roll it back, matching the actual saved raw credential ID to
its canonical external ID and the exact B user; require exactly one enabled
row. Keep full matching data private. Return only the counter, match booleans
and sanitized guard proof. Require an unsigned 32-bit integer no lower than
the saved baseline. Missing, duplicate, disabled, mismatched or regressed state
stops recovery. No server-row update, key installation, admin authentication,
additional enrollment/deletion or second diagnostic probe is released.

That persisted value is the server's last accepted counter, not reconstructed
authenticator history. Restoring it into the existing virtual key and the next
normal assertion remain held until the continuation packet is accepted. The
packet preserves the original private file, identifies the observed baseline
and approved narrow comparison, and uses the existing checkpoint mechanism;
no new resumer or generic credential framework is needed. The native import
must retain the actual key/ID/RP and demonstrated flags. Its next genuine
assertion must advance beyond the observed baseline and pass the unchanged
server signature/counter check; never lower the database counter or bypass
validation. Save actual subsequent exports privately at existing boundaries.
If provenance becomes stale or an assertion/checkpoint fails, retain partial
evidence and stop rather than resetting state or retrying automatically.

Architect work for this amendment is source inspection and this brief only.
Owner0 retains preparation/diagnosis; the lead retains acceptance and actual
continuation authority. Existing hostname/settings restoration and protected
C/D data obligations remain unchanged.

### B continuation from the actual recovery session

Lead accepted this fixed-session continuation after attempt 5 saved actual flow
and CSRF cookies but failed at the landing/navigation boundary. The precise
driver failure remains unresolved; do not infer it from the stage label. The
saved mode-0600 snapshot has no completion cookie, and no subsequent MFA
assertion is reported. Preserve the real credential and its latest proven
counter; no new enrollment, mail or recovery token is part of this correction.

Source `password_recovery.rb#exchange` sets the flow cookie only after
`consume_email_token!` stores its SHA256 digest/expiry and clears the email-token
digest, then redirects to `/oauth2/password-reset/verify`. `current_recovery`
uses that flow-cookie digest; the later CSRF check compares the actual CSRF
cookie with the form/header value. The CSRF cookie is a double-submit value,
not a separate database-bound token. Normal GET of the existing verify route
with this actual session is supported; replaying the consumed email link is not.

Release one owner0 read-only transaction plus rollback against the exact
existing B recovery ID/user/request/client and SHA256 of the actual saved flow
cookie, under the existing private-file, original DB and retained-companion
provenance guards. Require one match, consumed email token with nil email-token
digest, recoverable outcome, usable session and future session expiry; require
nil MFA verification timestamp/factor IDs, completion and invalidation. Validate
the saved flow/CSRF cookie names, host-only localhost scope, recovery path,
Secure/HttpOnly/SameSite attributes and unmodified absolute expirations against
the actual snapshot. Observe current remaining cookie and database TTL; the
earlier reported 717 seconds is not a current validity guarantee. Return safe
match/state booleans and TTL only, never cookie values/digests or record IDs.
Do not call a controller that could invalidate state during this read.

Any expiry, missing/ambiguous row, provenance mismatch or inconsistent state
stops continuation. Do not refresh expiry, reset consumption/MFA, mint cookies,
resubmit mail or expand the two-submission cap. Positive observation permits
owner0 to prepare only the fixed same-session remaining-two driver, targeted
within three minutes; parent still accepts its frozen plan before importing
cookies or making a request. Import the exact captured snapshot into the
isolated B context without changing values, scopes or expiry, then ordinary
GET `/oauth2/password-reset/verify` with the same bounded client/locale/auto
parameters. Rendered forms provide normal CSRF values; no fabricated form or
auth state, CSRF bypass, first-link replay or transient response-body dependency
is permitted. Recheck expiration immediately before the parent launch.

Continue only the outstanding recovery and SSO acceptance, using the existing
canonical routes, real credential and fail-fast bounds. Retain all earlier
results and the same protected-data/settings restoration obligations. This
does not introduce a generic resumer or product change. Architect work remains
source inspection and documentation; no live query/browser action was performed.

### Prepared three-submission cap and native diagnostic condition

The lead accepted preparation of a bounded total-three-submission successor,
including the ignored helper's exact cap guard. This does not activate that
guard or release requests: actual execution waits for the frozen parent plan.
The saved first recovery session expired at 17:45:36; its consumed email token
cannot supply an unused-link expiry check. A fresh positive recovery and a
separate unused email-link expiry check need two more canonical submissions,
at most three total. Preserve the expired session; no import, reset, reopen or
lifetime extension is permitted.

The isolated full-DOM probe passed in 1.109 seconds with the canonical selector,
actual selection and appearance check. This establishes that those interfaces
work in the isolated document; it does not identify the earlier native error,
whose exact subtype remains unavailable. The next live check is one controlled
native MFA theme diagnostic with stable-frame readiness, separate click and DOM
stages, safe error classification and counts. Keep the original assertions;
do not force clicks or add a permissive fallback. Only if this checkpoint
passes may the same prepared browser continue the outstanding positive recovery
and SSO. On failure, stop with a precise sanitized artifact and do not spend
the third submission. Do not describe this as a proven fixture-root-cause fix
or run an unconditional two-flow batch.

At source `913806a998d66f80fcc81757d402d1797f127c43`,
`PasswordRecoverySubmission.enqueue!` trims/truncates identifiers to 127
characters and hashes their lowercase form. It permits at most one submission
per identifier per ten minutes and ten per source IP per ten minutes, with a
100-pending queue limit. Finished submissions still count toward cooldowns.
`request_submit` exposes 429 with Retry-After or 503 rather than bypassing them.
The canonical operation resolves exact login first, otherwise accounts with
that email; its inspected policy checks lifecycle/login eligibility and effective
MFA, without an additional account-wide recovery-request cooldown. These are
source rules, not a current database-rate/readiness claim.

Supported conditional order: use the existing B MFA user's actual unique email
for submission 2 and the native diagnostic, continue its real MFA/password/error/
service-return flow only on diagnostic success, then use that same user's
original login for submission 3 only after positive completion. The reported
first login submission at 17:08 predates the reported expired session by over
ten minutes; email and login have distinct canonical identifier digests.
Thus this order needs no artificial delay between submissions 2 and 3 if
there were no other recent submissions under those identifiers/source. Confirm
the existing private identity mapping and rate evidence in the parent packet;
an email matching another account or login is a blocker. Do not invent an alias,
change identifier case/source IP, delete rate records or reset timestamps.

Prepare the fixed driver fully before consuming submission 2's email link so
its real fifteen-minute session is spent on the bounded acceptance. Use normal
HTTP forms/CSRF and exactly one canonical worker turn per accepted submission,
capturing only the matching B MailLog link privately. Only after positive
completion create submission 3; leave its email token unused, expire only that
dedicated recovery's email expiry through the already-scoped model operation,
and test canonical rejection. An already-consumed token or expired session is
not equivalent evidence. Stop on another positive-flow failure without spending
the third request. No fourth request, automatic enqueue retry or worker retry
is part of the plan.

Real HTTP cooldown/queue responses take precedence over elapsed-time inference.
If waiting is required, record Retry-After and keep the parent wait interruptible
outside an active recovery session; if it exceeds the accepted window, return
the exact blocker. Do not hold a freshly consumed session while diagnosing setup.
For SSO, use normal B authentication with its actual post-recovery password and
reuse only the resulting B session; do not assume pre-reset authority survives.
Keep the same two B users, one client, existing real key and canonical counter
checks. All mail remains queued, with no SMTP/dispatcher, fabricated token,
counter/session reset, product change or protected C/D mutation. Original
provider/DB retention and exact hostname/settings restoration stay mandatory.

Architect inspected only the rate/operation/policy source and wrote/amended this
brief; the isolated DOM result is the owner's evidence. No architect DOM probe,
live rate query, auth/request, cap-guard edit or submission was performed.
Owner0 may prepare the ignored total-three successor now; live cap activation,
requests and browser execution remain held for parent acceptance.

## Documentation and remaining decisions

The provider's theme extension and preference/return semantics have one durable
home in HaveAPI; vpsAdmin and React reference it. vpsAdmin owns logo precedence,
appearance and recovery behavior; site config docs own assets/rollout/rollback.
React updates existing REQ-005, relevant workflow/configuration explanation and
a dated work-log entry. HaveAPI user docs explain local theme persistence.
The lead applies user-facing writing guidance before commits. Inspect the KB
contract's affected login/recovery captures and bilingual pages during
implementation; unchanged PHP does not establish that auth screenshots are
unaffected. Any production KB writes need exact staged-change approval.

No blocking product decision remains for implementation. Accepted defaults
are auto, successful-login theme wins, errors retain initiating preference,
browser-local OAuth/docs preferences and existing React account persistence.
Branding uses only declarative scheme/common values or the bundled wordmark.
Cookie names, helper names, SVG wordmark details and the pinned Rack response
adapter's smallest implementation are bounded implementation choices; they must
satisfy the settled contract and checks rather than adding a broader subsystem.
