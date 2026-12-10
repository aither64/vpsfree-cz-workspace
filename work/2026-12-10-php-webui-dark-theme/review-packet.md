# PHP WebUI themes: final review and evidence packet

Current feature head: **`44be345f96006cdf5d5df8d5acb7db4289b19fd1`**.
All intended source is committed; normal hooks and quick checks pass. The lead
verified SSH publication, exact remote feature equality and clean source/index;
`origin/master` remains the initial base. Local theme behavior, durable ten-PNG
retention and actual visual inspection pass. **The final exact-head CI
verification gate passes:** all 25 required scripts and six parents pass, and
all ten uploaded PNGs were verified and viewed by D. The final settled result
is recorded from D's receipt; packet assembly repeated no checks or artifact
inspection. No verification dependency remains for this evidence assembly.
The lead accepted final D/CI/ten-PNG evidence and viewed the actual CI
member-form Light/Dark pair. **The published branch is ready, awaiting explicit
approval to integrate vpsadmin into `master`.** No deployment, integration or
session lifecycle permission is supplied by this readiness statement.

The original independent full review remains bound to `433…c7d3…`, while the
later independent general/architecture follow-up covers only `0aee…44be…`.
The entire current range has not received a new four-lane review. Narrow
lead-accepted amendments and their tested sources are distinguished below.

Packet owner: implementer4, routine evidence only. No source investigation,
tests/builds, image reinspection, Git index changes or publication were repeated
for this final update. Current receipts: [package-d.md](package-d.md),
[package-c.md](package-c.md), [review.md](review.md), [state.md](state.md),
[design.md](design.md), [plan.md](plan.md). D's receipt and lead state own ongoing
results; this packet records review/range provenance and the final outcome.

## User scope and acceptance

The user requests dark-theme support for the PHP vpsAdmin WebUI while keeping
its current design as Light, with inspiration from vpsf-status, and
Auto/Light/Dark icons beside language controls before and after login. Rendered
hardcoded colors must follow the theme. The user confirmed **Auto by default**,
explicitly directs existing **KB images to remain unchanged/light**, and requests
representative implementation screenshots.

The accepted implementation uses native accessible radio controls, early
validated preference reading, browser/origin-local persistence, automatic
system-color following, unchanged light fallbacks and semantic dark tokens.
Acceptance covers explicit override, navigation/language/login/logout,
invalid/blocked storage, cross-tab changes, keyboard/focus, no-JavaScript Auto,
print, forms/state rows and actual dynamically inserted transaction rows.
Covered local behavior and visual outcomes are recorded below with exact heads.

Scope excludes API/account preferences, authentication/authorization authority,
server state/schema, daemon/OS changes, a responsive redesign, external chart or
iframe recoloring, vendor refactoring, a new preview/test framework, KB writes,
deployment, default-branch integration and session lifecycle actions. vpsf-status
is read-only reference at `8e17ccb9728bed308bbe7d67126eb84dfdf8a81c`.

## Final repository and complete history

- Session: `2026-12-10-php-webui-dark-theme`.
- Repository: `git@github.com:vpsfreecz/vpsadmin.git`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-php-webui-dark-theme/vpsadmin`.
- Feature ref: `refs/heads/2026-12-10-php-webui-dark-theme`.
- Initial base and current target: `433654d5a0bebb0a34fad695307415a54c19828d`.
- Final head: `44be345f96006cdf5d5df8d5acb7db4289b19fd1`.
- Lead verified lease publication/remote equality, clean source/index and
  unchanged target base. Publication supplies no integration approval.

One final Git metadata/history/name-status/numstat read confirms the exact range
`433654d5a0bebb0a34fad695307415a54c19828d..44be345f96006cdf5d5df8d5acb7db4289b19fd1`:
**four functional commits, 38 files, 904 insertions and 159 deletions**.

| Owner/package | Commit | Exact parent | Subject |
| --- | --- | --- | --- |
| A / implementer0 | `830d96a87b058fb794b39e1555bbe668081514f1` | `433654d5a0bebb0a34fad695307415a54c19828d` | webui: add browser-local theme controls |
| B / implementer1 | `3019cc2c140ecc1d23c8caba537779c6a45d4c39` | `830d96a87b058fb794b39e1555bbe668081514f1` | webui: theme existing surfaces and controls |
| C / implementer2 | `3753a5ab0155fa8f00dfbeb54a4211b13657e88e` | `3019cc2c140ecc1d23c8caba537779c6a45d4c39` | webui: theme inline PHP state and heading colors |
| D / implementer3 | `44be345f96006cdf5d5df8d5acb7db4289b19fd1` | `3753a5ab0155fa8f00dfbeb54a4211b13657e88e` | tests: cover PHP WebUI themes in packaged browser suite |

A/B/C and their parents did not change during D's amendments. The complete final
changed-file inventory is:

```text
M .github/workflows/ci.yml
M tests/README.md
M tests/ci-inventory.json
M tests/ci-selection-test.rb
M tests/ci-selection.yml
M tests/ci-tags.nix
M tests/playwright/webui/lib/mock-session.test.cjs
M tests/playwright/webui/lib/mock/scenarios/index.cjs
M tests/playwright/webui/lib/mock/scenarios/navigation-readonly.cjs
A tests/playwright/webui/lib/mock/scenarios/theme.cjs
A tests/playwright/webui/specs/theme.spec.cjs
M tests/playwright/webui/specs/transactions.spec.cjs
M tests/suite/webui-mock.nix
M webui/forms/cluster.forms.php
M webui/forms/dataset.forms.php
M webui/forms/dns.forms.php
M webui/forms/networking.forms.php
M webui/forms/node.forms.php
M webui/forms/oom_reports.forms.php
M webui/forms/security_advisory.forms.php
M webui/forms/users.forms.php
M webui/forms/vps.forms.php
M webui/lang/locale/cs_CZ.utf8/LC_MESSAGES/vpsAdmin.mo
M webui/lang/locale/cs_CZ.utf8/LC_MESSAGES/vpsAdmin.po
M webui/lang/locale/vpsAdmin.pot
M webui/lib/functions.lib.php
M webui/pages/page_adminm.php
M webui/pages/page_index.php
M webui/pages/page_networking.php
M webui/public/index.php
A webui/public/js/theme.js
M webui/public/template/css/main.css
M webui/public/template/css/print.css
M webui/public/template/css/scheme.css
A webui/public/template/css/theme.css
M webui/template/template.html
M webui/tests/Regression/NetworkAvailabilityTest.php
M webui/tests/Regression/NodeEvidencePagesTest.php
```

**History/migration/update-stream conclusion:** no merges, fixup commits,
obsolete unmerged approaches or intermediate compatibility paths remain in the
four-commit series. D introduces its final tests/export directly; superseded D
objects are retained only as review/test provenance, not commits in this range.
**No migrations or transitional versions**, and no server schema changes; Git's
migration/schema inventory is empty, so migration merge/release/deployment or
external-use provenance is not applicable. No dependency/channel/pin/lock update
streams occur; the corresponding final Git path inventory is empty. A has one
synchronized generated gettext update and D one CI inventory/tag update with
its behavior; no repeated generated updates require consolidation. No supported
external consumer or deployment requires an intermediate D commit.

Tests/catalogs accompany their owning behavior: C's exact-string expectations
preserve its caller contract; D's discovery, strict fixtures and PNG retention
serve its browser suite. No independent product behavior was bundled into these
commits. The independent original and affected-lane reviewers' conclusions and
limits remain distinct from this evidence inventory.

## Review basis and amended D provenance

Overall risk remains conservatively **High** under the skill's persisted-state
trigger for the browser-local preference. Its impact is presentation-only,
contains no secret and changes no server/API/schema/authentication authority.
The full review used general, architecture/repetition, scope/proportionality and
risk/compatibility lanes; the label did not expand implementation or tests.

Retained reviewer0, thread `01a260fe-03de-7df2-a11b-6b208a9c54e2`, review purpose/
read-only, used saved `gpt-6.1-sol` / xhigh directly without nested agents or
setting overrides. [review.md](review.md) retains the original result and the
bounded follow-up. Neither review grants deployment or integration approval.

| Exact comparison/range | Evidence, scope and disposition |
| --- | --- |
| `433654d5a0bebb0a34fad695307415a54c19828d..c7d3fc79f56323a1e644fafcf9846efe6151655b` | Independent four-lane/full-history review of all four commits and 35 files, 882+/155-. No Blocking/Important findings; clean history/no migrations/no repeated streams/docs placement accepted. One stale-count Advisory. |
| `c7d3fc79f56323a1e644fafcf9846efe6151655b` versus `9570ca0458cb83a2e64bee4a74449fc4b3a2fa1e` | Two wording-only paths, 2+/2-: remove fixed browser-script and shared-consumer counts. Correct 19 rendered-auth-view count and helper warning preserved. Lead accepted exact delta under narrow-fix rule; syntax/whitespace/normal hooks pass. [Patch](artifacts/package-d/review-advisory-interdiff.patch). |
| `9570ca0458cb83a2e64bee4a74449fc4b3a2fa1e` versus `c980cedca01cde2e7c737730c2891c46e539d2ae` | One finite-map test file: explicit `theme: 20` and count-free title. Registry/cardinality/state/rejection assertions intact. Lead accepted narrow correction, changed-file checks/hooks pass, rooted prepared-suite/three Node suites pass 143/143. [Patch](artifacts/package-d/component-repair-interdiff.patch). |
| `c980cedca01cde2e7c737730c2891c46e539d2ae` versus `0aee956424563b2fef5280e83a8d541871cce3f6` | Two browser-driver specs: serialize the whole theme journey, clear hover before ordinary radio check, assert actual transaction class `done`. No A/B/C product patch; route minima/colors/localized checks intact. Lead accepted delta, changed-file checks/hooks pass. [Patch](artifacts/package-d/native-driver-repair-interdiff.patch). |
| `0aee956424563b2fef5280e83a8d541871cce3f6` versus `44be345f96006cdf5d5df8d5acb7db4289b19fd1` | Two-file 18+/2- durable-export/upload correction. Copy exact allowlisted PNGs from validated absolute SharedDir/pull paths into native-state sibling `theme-visuals`, compare SHA256, replace only existing upload glob. No action/ref/condition/cleanup/product/spec change. Independent **general + architecture only** follow-up found no Blocking/Important or source-level retention gap. [Patch](artifacts/package-d/png-retention-repair-interdiff.patch). |

These comparisons describe **sibling amended D heads**, all with exact parent C;
none of the older D heads is an ancestor of current D. Do not call them merged,
or call the current entire range independently reviewed. The original complete
review, subsequent lead-accepted narrow fixes and the independent affected-lane
follow-up establish their stated scopes only. Current source/index is clean;
final normal hooks and minimal Ruby syntax/nixfmt/actionlint/whitespace checks
pass, with 3339 peer path/mode/byte records unchanged and no hook bypass.

The retention follow-up traced pinned SharedDir destruction, the persistent
sibling, staging action `ddd301fc2c87263675d8ca02fb760d25e6618625` and upload-before-
cleanup order. It introduced no migration/dependency/pin/transitional stream and
accepted documentation placement/preservation. Its Advisory stale package-receipt
wording was returned to D and corrected as historical/current distinction in
[package-d.md](package-d.md). No full four-lane review rerun is claimed.

## Owner quick checks and source invariants

| Owner | Existing source/check receipt and limits |
| --- | --- |
| A | Six-path header/bootstrap/runtime/gettext commit. `nix shell --inputs-from . nixpkgs#nodejs -c node --check webui/public/js/theme.js` and extracted inline reader syntax pass. In `nix develop .#vpsadmin`: `php -l webui/public/index.php`, `php -d short_open_tag=0 -l webui/template/template.html`, `webui/lang/scripts/locales-update`, `webui/lang/scripts/locales-health`, `php-cs-fixer check --using-cache=no webui/public/index.php`, working/staged whitespace and normal hooks pass. Explicit short-tag setting handles the existing XML declaration. Four EN/CS labels were lead-approved; generated MO checked. API hook setup passed under monitor `2673554166604b53aef4a9077e6bd4d9`. |
| B | Four CSS paths. Balanced `var()` fallback expansion reproduces original main/scheme bytes except one maintenance comment; 32 explicit/system-dark tokens identical. Delimiters, dark-only raster/incident/breakpoint scoping, whitespace and normal hooks pass. Owner sRGB audit across 16 fills: minimum text 7.85, muted 5.16, link 4.60, hover 5.88, border 3.31, focus 4.60:1; success/warning/danger text on surface 8.37/8.15/6.19:1. Static sizing was not claimed as browser fit proof. |
| C | [package-c.md](package-c.md): 124 production wrappers plus two expectation wrappers in 15 paths reverse byte-for-byte to base. All 15 PHP syntax and exact-path PHP CS Fixer checks pass. `nix develop .#webui --command vendor/bin/phpunit --filter 'NetworkAvailabilityTest|NodeEvidencePagesTest'`: exit 0, 23 tests/414 assertions/one unknown-origin deprecation (monitor `2673554166604b53aef4a9077e6bd4e7`). Normal hooks pass; checked bytes equal committed bytes. The sole raw `'#fff'` residual is a class argument, not an omitted color. |
| D | [package-d.md](package-d.md): Node syntax (four original files); selector `50/617`; qualification `32/190`; inventory policy 2; `nixfmt` two Nix files; `actionlint 1.7.12`; whitespace; `./test-runner.sh ls 'webui#*'` (20 scripts), exact theme tag listing and normal hooks pass. Commands use repository inputs via `nix shell --inputs-from . nixpkgs#nodejs`, `nixpkgs#ruby_3_4`, `nixpkgs#nixfmt`, `nixpkgs#actionlint`. Later fixes ran only changed-file checks/hooks and the justified targeted native operations; unchanged suites/discovery were not repeatedly run. |

Original A/B/C evidence applies to unchanged committed bytes. Source writers and
index windows were serialized for Overcommit's ordinary automatic stash/restore;
owner receipts confirm peer bytes/modes restored unchanged. Root Overcommit
0.76.0 is installed/signed with verification enabled. Hook setup/empty-index
dispatch was not substituted for actual commit lint. Composer setup's initial
tee-path wrapper failure was reconciled once against all 45 locked packages and
unchanged project inputs; no duplicate installation occurred. Detailed command,
timing and setup hashes stay with owner/session records.

## Final local behavior and ten actual images

Authoritative current receipt: [package-d.md](package-d.md). Operation
`2673554166604b53aef4a9077e6bd543` on exact **44be** passed, exit 0/359 seconds:
**theme 9/9**, automatic **Node 143/143**, packaged PHP parsing for **six role/
locale responses**, strict private captures and native success. Native wrapper
108.93s and parent 149.51s are separate measurements, not additive wall time.
No transaction/backend/core repeat was needed for an export-only change.

The exact local source tree is `a64c262f9ad6dd6161c96c5102b5e03d7e48b050`;
unchanged lock SHA256
`c869d13d58e7919955f885916facd409ac26f541c56e05e38942564090a614be`;
script SHA256 `2ecd08df3b7631810d1dba0ec9f938fbfc2caaee8fd9647b61679f581ee83150`.
Evaluated JSON:
`/nix/store/6a2iij1gx2fwn4q7xb95dzkmazglgpgi-os-test-vpsadmin-webui-mock.json`;
deriver:
`/nix/store/4lm2cm5fc93hcnzm7nfd8zbdkiydmwvm-os-test-vpsadmin-webui-mock.json.drv`.
Both native `/tmp/pwt-img.dfc5gvku/s/os-test-webui-fd1a3b33/config.json` and named
`gcroots/png-retention-repair-1/test-json` roots bind that output. The 824-path
closure, input hashes, roots, exit and quiescence receipts are under
[final local artifacts](artifacts/png-retention-repair-1/). Normal stop/QEMU
exit 0/destroy and no surviving owned process/mount were reconciled by D.

**All ten exact 1280×720 PNGs survived normal teardown and were actually viewed
by D.** Original source, native copy, post-teardown file and stable-copy SHA256
agree in [png-manifest.json](artifacts/png-retention-repair-1/png-manifest.json).
Stable images are under
[artifacts/native-driver-repair-2/screenshots/](artifacts/native-driver-repair-2/screenshots/):
the older directory name does not change their **44be/operation543 provenance**.
Five linked Light/Dark pairs are in [D's image table](package-d.md#actual-images-and-visual-findings):
English/Czech guest, member overview, member form and admin header/menu. These
are implementation verification/user images; KB media is untouched.

Owner's actual visual findings: Light keeps white controls/panels, blue legacy
navigation/table borders/headings, zebra rows, labels and covered layout; no
in-crop semantic or geometry drift observed, without a historical pixel-identical
claim. Dark navy/slate surfaces, pale text, amber links, focus/selected tiles,
state/icon/heading links and forms remain readable. EN/CS guest flags/labels/
controls and member controls fit. Admin search/jump/session/logout/open-menu
content is legible; the ordinary open dropdown overlays flags/theme temporarily,
and clearing hover restores access. No A/B/C product correction was found.
The lead opened the four actual guest-English/member-form Light/Dark PNGs and
accepted the local visual deliverable. This does not substitute for current CI
qualification or its remote artifact inventory.

### Earlier results retain their exact sources

- At **c980**, CI `48621326150/1` produced all 25 unique required script records:
  **23 pass, theme and transactions fail** in D's drivers; five backend/wire
  parents passed. Six parents, 31 events and 12 hash-verified input captures
  remain in [failed-run evidence](artifacts/ci-48621326150-attempt-1/). This is
  not a current-head result or successful aggregate.
- At **0aee**, focused operation `2673554166604b53aef4a9077e6bd53d` passed
  **theme 9/9 and transactions 5/5**, automatic Node/parser preflights and strict
  captures. SharedDir-only PNGs were removed during normal teardown: no image
  from that source supplies the user deliverable. The unchanged-driver
  transactions result stays at 0aee and was not relabeled 44be.
- At **c980**, rooted prepared-suite/three-Node-suite repair check
  `2673554166604b53aef4a9077e6bd52d` passed **143/143**. Its exact source/tree/
  lock/script/output/root receipts remain in [component-repair-1](artifacts/component-repair-1/).
- At **9570**, qualified CI `48617532887/1` failed the finite favicon-map check
  after successful preparation (142 pass/one fail); no native/PNG run occurred.
  Separate WebUI PHPUnit `48617532786/1` and i18n `48617533015/1` successes
  remain attributed to tested **9570** and unchanged-component-input scope,
  not current-SHA status.

Do not sum c980's 23 old passes with newer focused scripts into a current
aggregate. The local 44be image success proves its stated behavior/retention,
not completion of all cumulative CI obligations.

## Cumulative CI selection and final exact-head result

Final static receipt
[selection-png-retention-repair.json](artifacts/package-d/selection-png-retention-repair.json)
names exact **44be** head and compatible baseline
`e2695108ef76208eb40a149d742ef1e07a5840f0`, validated by the existing helper
against prior run `48359708017/1`. It records **25 required / 121 deferred** IDs,
prerequisites `inventory`, `mock-component`, `selector`, `workflow`, and policy
2/digest `238bd98a90c40799ec57ba4d367b4411d889235a520b2ba979e15022d9e8fb63`.
Its [54 cumulative changed paths](artifacts/package-d/changed-paths-png-retention-repair.txt)
start before this feature base; they include older dependency metadata already
in the base. They are distinct from the **38-file final feature diff**.

Required mock scripts (20):

```text
webui#admin-cluster       webui#auth                  webui#incident-escalation
webui#jumpto              webui#misc-pages            webui#navigation-readonly
webui#networking-dns      webui#security-advisories   webui#storage-backup-export
webui#support-pages       webui#theme                 webui#transactions
webui#userns              webui#users-admin           webui#users-self-service
webui#vps-admin-core      webui#vps-admin-ops          webui#vps-lifecycle
webui#vps-user-core       webui#vps-user-ops
```

Other required IDs: `webui-protocol`, `services-up`, `tx/invalid-signature`,
`vps/migrate-with-data-check`, `vps/start-stop-restart-boot`. The native invocation
uses the successful selector's exact filter:

```sh
"$runner" test --state-dir "$TEST_RUNNER_STATE_DIR" -f --jobs auto \
  --filter "$SELECTION_FILTER"
```

Final exact-head **44be** qualified CI is
[48641593091, attempt 1](https://github.com/vpsfreecz/vpsadmin/actions/runs/48641593091/attempts/1),
workflow `228803702`, runtime-owned observer
`2673554166604b53aef4a9077e6bd547`. D's final exact-attempt acceptance confirms
**`qualified: true`, `native_complete: true`, no errors, runner exit 0 and
successful local prerequisites**. All **25 unique required scripts and all six
parents pass**, with 31 events and six hash-verified input captures. Parent/child
outcomes agree. The actual 54 paths/25 required/121 deferred/four prerequisites
match the static selection; no old-source result was imported.

| Downloaded artifact | Exact ID | D's verified evidence |
| --- | --- | --- |
| `ci-selection-48641593091-1` | `16451934693` | Clean exact 44be head/tree/lock, workflow/run/repository context, canonical selection/inventory hashes, policy and actual selection. |
| `ci-evidence-48641593091-1` | `16458115412` | Complete successful script/parent records, events and six evaluated-input captures; all references and outcome relationships agree. |
| `ci-qualification-48641593091-1` | `16458080610` | Successful qualification/native completeness and exact producer IDs/attempt-1 contexts match downloaded evidence. |
| `vpsadmin-test-logs-48641593091-1` | `16458165331` | All ten exact approved 1280×720 PNGs under persistent `theme-visuals`, plus logs and evaluated configurations. |

Final receipt/raw archives and
[acceptance-summary.json](artifacts/ci-48641593091-attempt-1/acceptance-summary.json)
are under [ci-48641593091-attempt-1](artifacts/ci-48641593091-attempt-1/).
Source remains `44be345f96006cdf5d5df8d5acb7db4289b19fd1`, tree
`a64c262f9ad6dd6161c96c5102b5e03d7e48b050` and unchanged lock SHA256
`c869d13d58e7919955f885916facd409ac26f541c56e05e38942564090a614be`.
The receipt's `work_observation.complete: false` concerns only an incomplete
job-duration snapshot; it is not a qualification gap. No final total runner/
wall-cost claim is made.

**All ten actual CI images were viewed separately from local copies.** Each
archive-file SHA256 matches its CI source-log and durable-copy-log SHA256 in
the [CI PNG manifest](artifacts/ci-48641593091-attempt-1/png-manifest.json).
User-ready CI PNGs are in
[theme-visuals](artifacts/ci-48641593091-attempt-1/test-logs/os-test-webui-fd1a3b33/theme-visuals/);
priority guest-English and member-form Light/Dark pairs are linked in
[package-d.md](package-d.md#actual-images-and-visual-findings). Their independent
CI-image inspection confirms covered Light geometry/white-blue controls/tables/
labels and Dark navy/slate/pale-text/amber-link/focus readability; EN/CS guest
headers, member overview/form and admin search/session/open-menu content fit.
No new product defect was found. Equality between separately captured local and
CI PNG bytes is neither assumed nor required. Existing first-paint,
incident-`<=700px`, external-document and unchanged/light KB limits remain.
The lead inspected the final acceptance/qualification receipts and actual CI
member-form Light/Dark images, and accepted the complete D/CI/ten-PNG result.

Current RuboCop [48641593073](https://github.com/vpsfreecz/vpsadmin/actions/runs/48641593073)
passed. Prior PHPUnit/i18n results are not relabeled as current-head checks.
No additional run, verification or live chronology copy is assigned to packet
assembly.

The browser parent remains one packaged PHP/nginx strict-mock VM, four vCPUs/
2048 MiB, scheduling cost 10 (unmeasured whole-parent baseline), no backend node.
The preparation builder separately owns disposable MariaDB/Rack. Existing CI
runs the selected local prerequisites; graph/kernel/strict-fixture failure rules
remain in force. Direct native PNG upload uses the exact
`**/theme-visuals/theme-visual-*.png` glob in existing
`vpsadmin-test-logs-RUN-ATTEMPT`; the actual final artifact inventory above
establishes remote retention independently of local images. Existing selection/
evidence/qualification receipts retain their run/attempt/source/input identities.

## Documentation routing and KB no-edit assessment

| Topic → intended reader/class | Authoritative home | Fidelity/placement result |
| --- | --- | --- |
| Browser preference, token/fallback/print and external-image convention → WebUI maintainers, near-source reference | `webui/template/template.html`, `webui/public/js/theme.js`, owning CSS comments | Local rationale stays beside declarations; no broad product manual needed. Full review accepted placement/preservation. |
| Prepared-browser/shared-fixture convention → test authors, developer reference | `tests/README.md`, `navigation-readonly.cjs`, narrow fixture/export comments | Stale fixed consumer counts removed; correct auth-view count and warning against generic fallback retained. No supported instruction or entry point removed. |
| Current design/ranges/results/recovery → session owners, individual execution evidence | design.md, review.md, package-c.md, package-d.md, state.md and this packet | Keep operational and final CI receipts here; no general page/upgrade expansion. Affected review accepted placement; D corrected historical/current receipt wording. |
| KB page claims, navigation and captures → KB readers/contract maintainers | Existing `vpsfree-kb-contracts` canonical sources | Accepted no-edit assessment; user directs light images unchanged. No contracts/media/page/pin/staging/production writes. |

KB assessment used fresh canonical remote master/origin/master
`80dcb9796fe94d11136646cc951420aba860178b`, whose five vpsAdmin pins remain
`8df386afd5c32d8c03589fa4bd60f77509780a90`, with vpsAdminOS
`6bdf458fd9105379860234ff33d352e55844f08f`. Its 47 controls/38 semantic paths
keep their meanings; one-line normalized landmark fingerprints do not require
churn for unrelated header additions. All 60 bilingual concepts (54 WebUI/five
console/one CLI) crop content/nav/forms/terminals rather than the language/theme
header. Representative canonical English member-list and Czech IP-list images
were inspected during assessment. Four managed page families
firewall/kvm/guix/gre have no theme-dependent runtime claim. This covers canonical
contracts and its outside-registry inventory, not a new all-production-page audit.

Actual covered light overview/form inspection finds no semantic/layout drift;
KB assets stay supported and unchanged. Any future deliberate capture refresh
must explicitly qualify Light and preserve old media provenance; canonical
browser setup does not itself pin colorScheme/storage. A newer source SHA alone
is not a reason to update contract pins. The lead applied required user-facing
writing to EN/CS labels; no new prose/publication task is introduced here.

## Compatibility and accepted limits

- Storage key `vpsadmin.webui.theme` contains only explicit `light`/`dark`;
  Auto removes it. Missing/invalid/unreadable data means Auto. Current-page
  switching precedes guarded writes; blocked storage promises no persistence.
  Cross-tab events update root/radios. CSS follows live OS preference in Auto;
  no-JavaScript controls stay hidden while automatic CSS works.
- Preference is browser/origin-local and survives PHP navigation/account/logout;
  it never writes account/impersonated-user/server preferences. Old WebUI ignores
  the key on rollback; no migration/deletion needed. Ship ordinary assets together.
- Ordinary guest `/`, `/?page=about` and bare `/?page=login` use the shared PHP
  header. Login action begins OAuth; the API-owned Ruby credential screen is
  outside this PHP change. No authentication/authorization authority changed.
- Munin rasters and remote console/heatmap documents retain their own pixels and
  authority. Theme surrounds them without inversion or cross-origin injection.
- First-paint reader ordering is statically correct and reload/navigation works;
  **transient first-paint flash was not measured**. The incident-card/`<=700px`
  dark fixture gap is an accepted bounded cosmetic limit, not a passing claim.
  C's focused PHPUnit deprecation has unknown origin; do not call it pre-existing.
- Deployment/default-branch integration are not performed or authorized by this
  packet. Keep the session active/open. Exact roots/private state/recovery data
  and bounded release conditions stay in package-d.md; no cleanup was performed
  or authorized by this assembly. Preserve all stable user PNGs.

## Evidence assembly completion

- [x] Final four-commit/38-file feature inventory, normal hooks and owner checks.
- [x] Original four-lane/full-history review at c7; lead-accepted narrow later
  fixes; independent general/architecture-only retention follow-up at 0aee→44be.
- [x] Current 44be published/remote equality and clean source/index confirmed.
- [x] Current local theme/strict/preflight checks pass; ten post-teardown images
  hash-match and were viewed, with concrete visual findings accepted by lead.
- [x] Final **44be CI48641593091/attempt1 aggregate and actual ten-PNG artifact
  inventory** pass, preserving exact source/selection/native/input evidence.

This accepted packet now includes the settled verification result. No new
source/check/diagnosis work or further bookkeeping dependency is assigned to
packet assembly. **D-owned bounded root/temporary-state release is complete**;
the lead accepted [cleanup-result.json](artifacts/root-release-evidence/cleanup-result.json):
six inventoried roots and three disposable states are absent, owned registrations
are gone, and hashes for 370 evidence files and 20 stable user PNGs are preserved.
Fresh pre-mutation process/mount/UID/target checks were clear; source/index remain
clean at 44be, with no lifecycle/store/peer changes. Preserve all stable
local/CI user PNGs, manifests and review/input/final-result evidence. Integration,
deployment and session lifecycle actions retain their separate authority.

Stable session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-php-webui-dark-theme/
