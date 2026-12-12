# PHP WebUI themes

## Current refinement: header alignment and dark footer band

The user explicitly praised the graphite appearance and requested two remaining
corrections. One sufficient package for **implementer1**, after lead release:
edit **`webui/public/template/css/theme.css` only**. No template, runtime,
localization, main/scheme/print CSS, fixture or framework change is needed.
Current member Overview Light/Dark images from CI `48672490444` confirm the
inset controls and absent dark band; reuse those baselines and existing ten-PNG
capture composition. This package supersedes the earlier transparent-dark-footer
choice and the common header row's right inset, not the accepted graphite design.

- **Align the right edge.** In the common screen/projection rules, let
  `#slogan_wrap` fill its existing containing `.main` (`width: auto` overriding
  legacy 1100px) and set `#theme-controls` margin to zero. The containing header
  remains 1150px; do not use negative offsets or reposition the absolute logbox.
  The current 50px row-width difference plus 12px control margin explains the
  62px inset. Align the theme fieldset's outer right edge with the header main
  and existing login/logout right edge. Keep its useful internal 2px dark
  padding, native hit targets, focus clearance and flag-to-control spacing.
  This intentionally shifts the flags/theme row in Light, Dark and Auto;
  version/logo/content geometry stays unchanged. Guest, member and admin use
  the same rule. With JS disabled, flags still use the full row and inert theme
  controls stay hidden. Respect the later incident-page narrow flex layout;
  no new responsive behavior or overflow clipping.
- **Restore the footer stripe.** In both explicit-dark and automatic-dark
  blocks, replace `#footer`'s transparent background with existing
  `var(--vpsadmin-surface)` (`#1b222b`). This gives a visible quiet full-width
  footer band against page `#101419`, analogous to Light's existing filled
  footer. Keep current dark padding, type, link colors, document flow and
  content width; no sticky footer or decorative redesign. Light's footer
  color, dimensions and print remain unchanged. Do not alter semantic tokens
  globally to fix this one surface.

Acceptance: outer theme edge within 1 CSS pixel of header `.main` and the
login/logout right edge in the ordinary desktop guest/member/admin header,
for Light/Dark and their Auto equivalents. Flags, controls, admin search,
countdown and account menu retain existing reachability/non-overlap; selected
and keyboard/forced-colors cues and coarse targets remain intact. Dark footer
must visibly form a full-width band with legible text/links; no clipping or
unexpected height/content movement. Explicit/automatic dark rules stay equal.
The only intended Light difference is the requested header-row alignment.

Quick checks: owned CSS diff, identical explicit/auto footer edits, no unrelated
declaration changes, normal hooks and review in lead-owned windows. Do not add
tests mirroring two CSS declarations. After committed review, the cheapest
faithful actual-image check is **one complete existing `webui#theme` script**
through the normal pinned packaged runner, with its automatic preflights and
unchanged ten-image export. Existing header-fit/accessibility/Auto assertions
remain; D can report actual right-edge rectangles and footer computed colors
from that same released browser operation if the existing path supports it,
without a new harness or fixture. Compare guest/member/admin Light/Dark headers
and the member Overview footer in the retained raw PNGs. No transactions,
admin-core or all-25 repeat is justified solely by these cosmetics. D supplies
runner/image facts; implementer1 owns the CSS fix. Lead allocates execution,
required review and monitored capture, using the existing normal-preparation
policy rather than an old-JSON identity expectation for changed CSS.

Bounded KB assessment: localization procedure and canonical WebUI change
workflow reread; these fixes change no labels, routes, semantic controls,
documented actions or cropped content. Reuse the accepted capture assessment:
existing KB concepts exclude the header, and the footer change is dark-only.
User explicitly requires existing Light KB media to remain unchanged; no KB
branch, media regeneration, pin or prose edit is needed. Auth/API/session/storage,
no-JS/print contracts and the unresolved intermittent admin-core CI failure
remain separate and unchanged. Positive appearance feedback is not merge,
deployment or CI-residual approval. Only this brief was edited; no product
edit, check, build, browser run or CI action by architect.

### Actual-image acceptance of the two refinements

At lead-released operation `59a` milestone (D's source `deacc`, tree `90da`
binding), architect viewed exactly six unchanged raw PNGs in
`artifacts/theme-header-footer-1/screenshots/`: guest-en Light/Dark with
`os-dark`, member-overview-en and admin-header-en Light/Dark with `os-light`.
The theme group's outer right edge now visually aligns with login/logout and
the main right edge in all three roles. Flags and controls are separated and
fully visible; no new clipping or overlap is visible. The account menus are
closed in these images, so they do not prove open-menu geometry. The already
noted tight admin Jump/status spacing remains outside these two corrections.

The dark footer now has a clear, quiet full-width band and readable text/links.
The Light footer retains its previously viewed appearance; no pixel-identity
claim. Both requested corrections receive bounded image-based design acceptance
with no further correction required in these samples. No DOM rectangles were
measured, so this is not numerical proof of the 1px criterion. This does not
establish whole-app behavior, user approval or resolution of the CI residual.
No additional source/log/check investigation or image modification was done.

## Current residual decision after operation 58c

Lead reports normal-CLI operation ending `58c` completed with runner/wrapper/
metadata exits 0 and all four admin-core examples passing, including the rejected
delete/retry sequence. Source remains `1b8d21c1b29d183e2edca8b2c4690b9ec9c036a1`,
tree `c9122f029fb8b5811ca41088abc97f3f707d557a`, with the same five dependency
guards and expected `6x4j…` evaluated JSON/SHA256 `2d35aa…` below. D owns the
final receipt/quiescence reconciliation. This resolves the preparation-policy
obstruction and proves that this exact journey can pass with these inputs.
It establishes neither a fix nor CI qualification. The installed failure-only
hook correctly skipped capture on success: no new FPM journal/store evidence
was obtained. The preceding one-operation brief is consumed, not a pending
authorization to repeat it.

The missing fact is still the **failed** request transition: what session data
the rejected DELETE request actually persisted at FPM shutdown, what the next
same-cookie request read/decoded, and whether an intervening removal/reset or
native PHP error explains the lost logged-in state. The browser trace identifies
the request boundary; the passing seeded CLI graph and 58c cannot reconstruct
the failed FPM state. No retained failed-server artifact or existing cheaper
interface has been established to recover that destroyed guest's transition.

**No further bounded execution is justified from the available evidence.** An
unchanged repeat with the same failure-only hook might capture a recurrence,
but there is no established trigger or discriminator; another pass would add
no server evidence. Making collection unconditional would yield a successful
end-state baseline, not the missing failed transition. Neither justifies another
minutes-long journey. Do not add a variant matrix, new temporal collector,
application/session instrumentation or guessed correction.

The shortest valid next step is D's existing receipt reconciliation and an
explicit unresolved causal limit. Reopen diagnosis only for materially new
retained failure evidence or a concrete, separately released observation that
distinguishes one missing transition; state its cost, privacy and stop boundary
before execution. Original PHP ownership selects a correction only after such
evidence. The 24 CI passes, component passes and ten PNGs remain valid for their
scope; the failed CI aggregate remains unqualified. A local pass cannot be
imported as its missing native result, and a later green run alone would not
explain the original failure. No sufficient new qualification run is proposed
by this decision; CI retry/publication or acceptance of an unresolved residual
requires a separate lead decision under the existing verification procedure.
No source/index/ref change, preparation, check, remote action or new run was
performed for this reassessment; only this design record was updated.

## Current failure: one bounded FPM evidence pass

Sufficient brief for lead allocation to **implementer3**; architect only read
the sanitized receipts, exact rejection/header source and pinned interfaces.
No check, source edit or new execution was performed. Current source is
`1b8d21c1b29d183e2edca8b2c4690b9ec9c036a1`, tree
`c9122f029fb8b5811ca41088abc97f3f707d557a`. CI `48672490444` attempt 1 passed
24/25 native scripts; only the third serial `webui#vps-admin-core` example
failed on the retry after rejected deletion. Diagnostic operation ending `576`
reproduced that failure; the later seeded CLI files/php roundtrip passed but
did not observe the failing FPM session. Existing passes and bounded acceptance
of current images remain valid for their scope; aggregate qualification and
the cause remain unresolved. Evidence: [causal receipt](artifacts/vps-admin-core-diagnostic-1/causal-summary.json)
and [CLI boundary receipt](artifacts/php-session-boundary-1/receipt.json).

### Premise checked before another runtime round

`webui/public/index.php` dispatches the page before its outer exception handlers,
then calls `list_transaction_chains()` with its AuthenticationFailed destroy
handler, and only afterward calls `logbox(isLoggedIn(), ..., isAdmin())`.
`XTemplate::logbox` parses the authenticated/guest header from that argument.
Thus the first rejection's authenticated header was populated **after** those
handlers, not before the rejected action. It establishes that rendering point,
not shutdown persistence or absence of later/background state effects.

The exact deletion fixture returns `failure('Fixture deletion rejection')`:
HTTP default 200 with JSON `status: false`. Packaged HaveAPI `Response.php:21`
raises AuthenticationFailed for HTTP 401; `Client.php:338` raises ActionFailed
for this unsuccessful envelope. The classes are siblings. The local delete2
ActionFailed catch formats the rejection and rerenders the deletion form;
unexpected AuthenticationFailed reaching the outer Base catch is rethrown.
This source/fixture distinction excludes treating this rejection as an observed
authentication exception. It does not prove a serializer or filesystem cause.
No synthetic exception-classification run is needed to establish this branch.

### Observation and file boundary

Use the already exercised `TestRunner::Hook.subscribe(:after_test_script_run)`
preload, filtering exact test `webui`, script `webui#vps-admin-core` and unexpected
result. Access only `machines['fixture']` through `can_execute?`, `execute` and
`pull_file(path, preserve: false)`, before normal teardown. Retain the existing
three browser failure artifacts for correlation. Add these passive reads:

- Actual unit `phpfpm-vpsadmin-webui.service`: active/substate, result, MainPID,
  control-group identity and exit status; its bounded current-boot journal,
  plus current-boot PHP/FPM syslog entries selected by their actual identifier
  or process field. Unit-filtered messages alone may omit syslog attribution.
  Capture private files, not raw journal output in runner logs. Cap each query
  at 1,000 entries/4 MiB; report any truncation. Preserve timestamps/PIDs for
  correlation and classify session encode/decode/read/write, fatal/runtime,
  worker termination/restart and permission/storage warnings without quoting
  authentication-bearing messages publicly.
- Resolve the live unit's MainPID and inspect its private mount namespace via
  `/proc/<MainPID>/root/tmp`; this is a plausible Linux access path, **not an
  already tested guest capability**. Check the actual unit/pool/ini against
  retained inputs: files handler, php serializer, unset save_path, PrivateTmp,
  syslog errors and unchanged limits. If an explicit temporary-directory
  environment setting is present, inspect only that setting/path. Do not dump
  the environment, enumerate unrelated namespaces or guess another session
  store. Record path availability and namespace/store inode identity. If the
  unit exited or access/store location is unavailable, preserve that limitation
  and the journal; do not restart FPM or mount/enter another namespace.
- In that store, collect only direct regular `sess_*` entries, bounded to 16
  files, 8 MiB each/64 MiB total. Record owner/mode, device/inode, size, mtime,
  SHA256 and store free-space/inode/permission evidence. Optional raw copies
  remain private for later key-presence assessment; avoid symlink following
  and record pre/post stat identity so a changing copy is marked unstable.
  Do not acquire a session lock, update mtimes, decode by starting a PHP
  session, or infer top-level keys from an unverified substring match.
  Raw filenames are session identifiers and stay private too.

**Passive postfailure evidence is the sufficient next observation, not a
guaranteed reconstruction of both writes.** Native warnings may directly identify
shutdown or next-start failure; the final file alone cannot distinguish the two
writes after retry. The pinned evaluator has no before-test-script hook, and
no ready temporal observer has been established. Do not invent a machine-class
wrapper, polling/inotify framework or application instrumentation now. If the
journal and final store cannot localize the cause, report the exact missing
transition and stop for a new lead decision; no automatic variant or rerun.

D owns only new ignored/untracked session files under
`artifacts/vps-admin-core-server-evidence-1/`: adapted `after-script.rb`,
`check.sh`, compact plan/input/retention receipts and `private-failure/`.
Verify ignored/untracked status before writing; directory mode 0700, payloads
0600, umask 077. Guest collection also uses a fresh private directory and
fixed diagnostic filenames. Commands must not echo cookies, tokens, bodies,
session filenames or raw journal/session contents into ordinary runner logs.
After `pull_file`, immediately copy/hash outside ephemeral SharedDir as already
proved, before teardown. Emit only sanitized correlation labels, routes/status,
validated key-presence flags, sizes/hashes and warning classes. No public CI
upload; no product/spec/fixture/CI/pin edits or general collector framework.

### Normal CLI preparation, acceptance and stopping boundary

Retain and reuse the exact rooted evaluated input through ordinary Nix caching:
`/nix/store/6x4j3aw9plkrvagz4bx8pd1gh1kg5r7d-os-test-vpsadmin-webui-mock.json`,
SHA256 `2d35aa9a709728f2ed52418ef7b1e2988eb8d2563e8271fdca976b41f34bf13f`,
with retained native root `/tmp/pwt-ac.b4q11uyg/s/os-test-webui-fd1a3b33/config.json`
and named root `gcroots/vps-admin-core-diagnostic-1/test-json`. Check source/tree,
recorded lock/input hashes and root targets against
existing `closure.json`/`evaluated-input.json`; do not use old fef inputs.

Launch reassessment: cache-only operations ending `581` and `586` never reached
a guest, preflight or evidence callback. The first refused ordinary repository
source staging; the second completed that stage but `TestConfig.build` needed
`/nix/store/5k9kqlybrn6ywwkvx3jha1nqfcy2wjqh-vpsadmin-source-unknown.drv`
during system toplevel evaluation and was refused by `max-jobs=0`. The retained
824-path output closure does not include every evaluation/source-materialization
dependency. These refusals establish an overly restrictive launch policy, not
another product failure or a requirement for per-path cache warmups.

The supported executable is
`/nix/store/cdn99ifi5gq6j9agj8wiw9rly67dsqai-test-runner/bin/test-runner`.
Use its normal `test --state-dir <fresh-private-short-state> --filter
'tag=ci-case-webui..vps-admin-core'` path with the private preload. There is no
direct evaluated-JSON CLI option; `--test-config` means Nix framework configuration.
Do not bypass the runner with internal `TestConfig.load`/`prepared_config`.
Allow **normal supported CLI preparation**, including ordinary source staging,
metadata preparation, substitution and realization of the current pinned test
dependencies, within the single monitored operation. Remove the self-imposed
no-build/no-substitution/cache-only options, including `max-jobs=0`; keep the
workspace's ordinary Nix configuration and source/dependency identity guards.
Do not treat each missing staging derivation as a separate approval or warmup.
The resulting test input must still match the retained current-source JSON/hash.
No separate metadata, dry-graph, prebuild or standalone component campaign is
needed. Keep existing automatic Node/parser preflights and the whole serial
browser journey unchanged.

Stop on an actual source/dependency/evaluated-input mismatch, preparation error,
unexpected unrelated build, or unexpected **local kernel/livepatch build**;
report its concrete identity and effects to lead before further work. An ordinary
missing source/metadata derivation is expected preparation, not that stopping
condition. No direct-JSON/internal launcher, generic build monitor, new command
path or collector is authorized. The accepted failure-only hook, privacy limits
and normal teardown remain unchanged.

Before a lead-released monitored run, D performs only the existing quick Ruby/
Bash syntax and pinned help-load checks of the adapted private hook. One fresh
native fixture VM uses the existing 4 vCPU/2 GiB allocation and short-socket
guard. Prior measured script/parent times were 149.79s/379.71s; the timestamped
outer interval was 586s, while reported 1,145s has an unclassified remainder.
Expected cost is one ordinary preparation plus the complete focused journey:
several minutes and potentially longer if preparation must realize missing
inputs. The output cache does not establish a total-time bound. Record actual
preparation and native timing separately where existing evidence permits; do
not invent the prior unclassified interval. No extra full-25 or 24-passing-case
round is justified. Resource waits remain monitored and interruptible; an
overrun triggers reassessment of actual progress, not assertion changes or an
automatic restart. Stop after the actual passive FPM evidence or a documented
inconclusive result; no per-path build-enablement chase or unmodified retry.

Acceptance is preserved native failure/success status plus a before-teardown
server-evidence receipt: exact source/input, callback/filter identity, journal
coverage/truncation, live unit/store availability, stable or racy file metadata,
private transfer/hash/mode proof and correlation with the existing browser
request sequence. A successful browser run does not establish a fix or justify
a retry to obtain failure. A collection failure must not mask the primary test
result. Actual cause/fix owner and files are selected only from the evidence.
Preserve normal runner teardown and all prior recovery roots, diagnostics and
PNGs; no restart, manual cleanup or lifecycle action. No changes to PHP
serializer/save path/GC/lifetime/pool/error behavior, forced session start/close,
request timing, assertions or fixture cardinalities are authorized.

## Current baseline: dependency-only master advance

Sufficient compatibility/check brief for lead allocation; no rebase or check
was executed by architect. The inspected upstream range is
`433654d5a0bebb0a34fad695307415a54c19828d` →
`1af7d0411915efb5d3f6d46b6843b357e337f489`, comprising only
`a96f79478923f368102a1dd85dbc17b42e7336a8` (API gem dependencies) and
`1af7d0411915efb5d3f6d46b6843b357e337f489` (WebUI dependencies).
Assessment source is frozen feature
`fef3780b31489e541cc52222a458cc629f80acb1`; published feature remains
`44be345f96006cdf5d5df8d5acb7db4289b19fd1` at this checkpoint.

| Upstream files | Exact dependency change | Relevant consumer |
| --- | --- | --- |
| `packages/api/Gemfile.lock`, `packages/api/gemset.nix` | YARD 0.9.46 → 0.9.47; matching gem hash update | Declared in the API development group. `tests/webui-prepared-suite.nix` includes default/test/development groups, so this changes the prepared metadata/auth environment even without a theme-rendering dependency on YARD. |
| `webui/composer.lock`, `webui/php-packages.nix` | Guzzle 7.17.5 → 7.18.0, source `e69909f90dfeee0bd3e170057b18e0e82df030dc` → `fbb22db4a1b4619163a68dc1a7e9ff24efac63f0`; matching ZIP hash update | HaveAPI PHP client 0.32.0 uses league/oauth2-client 2.7.0, which uses Guzzle under its unchanged major-version 6-or-7 constraint. This affects the real PHP OAuth HTTP transport and packaged WebUI. |

These are the only four upstream changed paths. Guzzle's own require-dev
metadata also moves `guzzlehttp/test-server` from `^0.7` to `^0.8`; this is not
a separately upgraded installed application package. Other locked package
versions and application requirements are unchanged. This bounded assessment
does not audit the upstream libraries' implementations or promise compatibility
from version numbers alone.

No upstream source, schema, API declaration, theme asset, template, fixture or
workflow change appears in this range. None of the four dependency paths is
feature-owned. The original Light/KB, auth/API/schema and browser-local preference
contracts therefore need no design revision. No migration, rollout ordering or
new rollback state is introduced by this baseline diff. The two already-merged
upstream updates are outside the feature's history-consolidation streams.

### Rebase boundary and retained evidence

Owner **implementer3**, after lead release, may mechanically replay the four
feature payloads `830d96a87`, `2ffa90140`, `55275b420`, `fef3780b3` onto the new
base. Source/index/ref windows remain lead-owned. Require the exact old/new
base/head receipt, four equivalent range-diff entries, and unchanged feature
file blobs, including CSS/JS/templates/PHP literal wrappers and all D test/CI
files. The old-head → new-head tree difference must be exactly the four upstream
dependency changes. A conflict, altered feature payload or additional path
returns to lead and its source owner before proceeding; disjoint filenames
alone are not equivalence proof. Preserve recovery references/evidence through
the ordinary rebase workflow; no source correction is authorized by this brief.

The focused theme/transactions pass and ten actual PNGs at `fef3780` remain
valid evidence for that tested source and its old inputs. The six-image sampled
design acceptance below remains a useful appearance reference, not user approval
or a pass on the rebased runtime. Both dependency changes enter the prepared
suite's source/dependency identities; its PHP parser loads the packaged
application's vendor autoload. Guzzle also changes `webui/default.nix`'s packaged
application through `php-packages.nix`. Earlier derivation/runtime receipts
cannot certify those new inputs solely because feature blobs match.

### Shortest sufficient final verification

1. D records mechanical equivalence and runs applicable final-head quick checks
   and normal hooks in the declared environments. Retain the existing Node
   syntax checks and Ruby selector/qualification/inventory checks. Any local PHP
   helper result must use the new locked dependencies via the existing
   `nix develop .#webui --command bash -lc 'composer install && composer test'`
   path, not stale `webui/vendor`. Lead applies the existing independent-review
   freshness policy to the exact new range; this brief does not waive review.
2. After that review decision, use **one ordinary final selected CI round** on
   the rebased head. The expected current branch selection is 25 cases including
   all 20 WebUI mocks, `webui-protocol` and reviewed core. Verify the actual
   cumulative baseline, selected IDs, successful prerequisites and complete
   native accounting; the count alone is insufficient. In particular retain
   real OAuth/browser login, theme/transactions, PHP/API wire and `services-up`
   coverage. Existing qualification-policy and PHP-package mappings cover these
   layers. The prepared-suite Node/parser checks run through their normal path;
   no separate preparation campaign is needed. Independent component workflows,
   including PHPUnit, keep their own required outcomes.
3. Verify all ten actual PNGs survive in that CI run's existing artifact export,
   with exact source/input identity and hashes, then inspect representative
   Light/Dark views against the accepted `fef3780` appearance. Missing images
   are not supplied by relabeling the earlier set. Preserve the existing font,
   first-paint, incident narrow-screen, external-content and legacy-hover limits;
   KB images/pins stay unchanged and unexpected Light drift returns to lead.

There is no concrete need for a duplicate local focused VM merely to obtain the
new SHA before this final CI round: it would repeat the same changed-dependency
coverage. If selection lacks a required case or a compatible qualifying ancestor,
stop and resolve that concrete gap through the existing CI procedure rather than
assuming 25 or launching an extra full campaign. A preparation, transport or
runtime failure returns to D for bounded diagnosis before another expensive run.
No check/build/evaluation, dependency installation, browser access, ref mutation,
publication, deployment or lifecycle action was performed for this assessment.

## Current revision: dark visual rework after user rejection

**This section supersedes the earlier dark palette and appearance choices below.**
Base is published `44be345f96006cdf5d5df8d5acb7db4289b19fd1`. The user rejected
the actual delivered screenshots as looking very bad. Previous browser/CI passes
remain evidence for their exact tested revisions; they establish neither current
visual acceptance nor readiness. Auto/Light/Dark behavior, storage/root/radio
interfaces, accessibility, auth boundaries, Light appearance, print and unchanged
KB media remain the accepted contracts. Architect owns this brief only; lead
releases source/index/check windows. No merge/deployment/lifecycle authority.

### Capture fidelity and visual diagnosis

Inspected the actual ten-CI-image set under
`artifacts/ci-48641593091-attempt-1/test-logs/os-test-webui-fd1a3b33/theme-visuals/`,
especially member form/overview, guest and admin Light/Dark pairs. These are
ordinary packaged PHP/nginx pages at 1280×720, Chromium desktop/DPR 1, fullPage
capture with no crop, mask, injected styles or replacement HTML. Computed palette
assertions and visible styles agree with the source. No missing theme stylesheet
or screenshot distortion explains the blue slabs, bright grid and tiny controls.
The outcome is faithful within this inspected scope and needs product styling
rework. It is not acceptable to disguise it with capture-only CSS.

Capture limits: configured available fallback is DejaVu, while the CSS asks for
Calibri/Helvetica/Arial; actual resolved glyph faces and a complete resource/HAR
receipt were not captured. Exact user-browser font fidelity is unproven. Guest
images currently show the genuinely empty bare login page; member form is the
real unsubmitted Object history filter, with Object filled as User; admin images
deliberately leave the ordinary account dropdown open over the theme controls.
These are composition issues, not the cause of the unattractive palette/layout.

Public `vpsf-status` source and `docs/reference/appearance.md` show the useful
design principles: modest spacing around sections, padded tables with restrained
perimeters, muted secondary text, and coherent settings controls. Copying its
blue/amber color literals onto every legacy surface did not reproduce that
coherence. A single authorized read-only capture of documented deployed URL
`https://status.vpsf.cz/` was attempted at the timestamp retained in
`artifacts/visual-rework-reference/capture-time.txt`; cached Chromium timed out at
30 seconds without an image. No rendered-status comparison is claimed, and no
retry/tooling investigation is needed. The rework is grounded in the actual PHP
images and source-reference principles, with this explicit limitation.

### B2: sufficient dark appearance implementation brief

Owner: **implementer1**. Ready for lead release independently of D2. Exclusive
application files: `webui/public/template/css/theme.css`; changes in
`main.css`/`scheme.css` only if a narrowly necessary existing token use cannot be
overridden cleanly in theme.css, and only with identical original Light fallback.
Prefer all new appearance rules in theme.css. No template/PHP/JS/auth/fixture
edits; implementer0/2 are clarification peers, not additional execution packages.
No framework, new font dependency, icon replacement or responsive redesign.

Visual target: a quiet graphite workspace with one readable content panel,
lighter bounded widgets/tables, a visually secondary sidebar, and small warm
accents on links/current selection/focus. Stop using a saturated fill and bright
border on every surface. The logo, flags, routes, forms, data, sidebar actions
and normal perex feedback remain the existing UI.

Use the following starting dark palette in **both** explicit and automatic-dark
paths; B may refine neighboring shades from actual images/contrast without
changing meanings or Light. Keep state/inline token contracts intact.

| Existing/new token suffix | Dark value | Intended use |
| --- | --- | --- |
| page | `#101419` | Recessive outside page and column gap |
| header-bg | `#151a21` | Header; footer becomes visually recessive |
| surface | `#1b222b` | Main content panel |
| raised | `#232c37` | Bounded menus, table headings, selected control |
| text / heading | `#e6edf3` | Main text/headings |
| muted | `#b6c1ce` | Version, metadata, secondary sidebar/footer |
| link | `#f0b879` | Restrained warm link/current accent |
| link-hover | `#ffd2a0` | Hovered inline links |
| focus | `#f0b879` | Keyboard outline/selected cue |
| border | `#34404e` | Decorative table separators, panel edge, dividers |
| control-border (new) | `#8f9eb3` | Interactive input/select/button boundaries |
| table-heading-bg | `#252f3b` | Table header distinct from page/nav/sidebar |
| table-heading-text | `#e6edf3` | Header and inline heading-cell text |
| row-alt | `#1e2732` | Subtle alternate row |
| row-hover | `#2b3745` | Ordinary hovered row |
| input-bg | `#151c25` | Text/select/textarea field well |
| input-text | `#e6edf3` | Field value |
| disabled-bg | `#29323d` | Disabled control/row, still readable |
| info-bg | `#202c39` | Perex/help surface |
| nav-image / aside-image / section-image | `none` | No legacy raster/vertical sidebar gradient in dark |

Existing success/warning/danger/activity foreground and fill tokens remain
semantic; change their shades only when needed for contrast against the new
palette. Preserve state labels/icons and each inline caller's original light
fallback. The B2 CSS preserves semantic hover fills when the semantic class
remains on the row, notably in the dynamically updated sidebar.

Accepted pre-existing limitation from final review: the legacy template's
mouseover handler assigns `className` to `bg`, and the table helper defaults
`TRCLASS_HOVER` to `bg`. Some legacy list/inline state fills can therefore
disappear temporarily on hover while state text remains. B2 does not change
that behavior. This package makes no universal semantic-hover guarantee;
pointer-away screenshots do not prove one. No template/helper/CSS correction
or additional fixture/test work is required for this accepted residual.

B2 contrast refinement: the initial muted `#a9b5c3` and control-border
`#718096` were marginal on existing stronger semantic/activity fills.
Use the neighboring values above, subject to B's ordinary palette measurements:
secondary text at least 4.5:1 on its supported fills and control boundaries at
least 3:1 against their adjacent backgrounds. B may make the smallest further
shade adjustment needed to meet those constraints and report the final values.
This changes neither token meaning nor the deliberately soft `#34404e`
decorative border. Do not add a broad new fixture matrix or brighten table
gridlines to compensate for an interactive-control contrast problem.

B2 owner checkpoint: final `#b6c1ce` muted and `#8f9eb3` control-border
measurements across 16 fills have reported minima 4.5106:1 and 3.0218:1 on
activity-4. B reports explicit/automatic dark block equivalence, unchanged Light
rule AST and unchanged main/scheme/print bytes. Frozen theme.css blob is
`85881095d3536987c32efd292b85535f531f95c7`, SHA256
`eb46cf4d884ce770b2aef53e395fd92abc70afa4364a5b7d219b68547f1fcdaf`.
This is the implementer's static-check checkpoint, not a repeated architect
check or visual acceptance. Actual rendered appearance, font fidelity and
header fit remain pending the reviewed browser batch and image inspection.

Implementation constraints and appearance examples:

1. **Hierarchy and typography.** Retain `.main` 1150px, `#content` 820px and
   `#aside` 300px and existing float/flow/navigation architecture. In dark mode,
   body/content use the native system sans-serif stack at 14px/1.5; nav/header
   and dense sidebar can stay 13px. Do not add a downloadable font. Set
   `#cols .main` background transparent/no image and give it about 20px top space.
   Give `#content` the surface fill, subtle edge and approximately 6–8px corner
   radius with border-box sizing; `#content-in` gets about 20px internal padding.
   Keep overflow visible for tooltips/focus. Sidebar stays on the page rather
   than a full-height contrasting slab. Any added sidebar padding is inside its
   existing width; do not reduce/expand the fixed column allocation accidentally.
   H1 around 23–24px/600; H2 around 17–18px/600, with 20–24px preceding section
   space. Replace repeated prominent heading underlines with at most a quiet
   divider. Preserve long values and ordinary table scrolling/wrapping.

2. **Data tables.** On `.table-style01` and the real transaction table, replace
   the bright cell lattice with a soft outer edge and horizontal separators;
   remove decorative vertical cell borders. Increase ordinary content-cell
   padding to roughly 7–8px vertically/9–10px horizontally, keeping transaction
   sidebar cells compact (~5px/6px, 12–13px text). Retain column/row span, numeric
   alignment, meaningful inline cell fills, zebra and semantic state behavior.
   Use a modestly raised header and regular readable weight, not a bright color
   band. Round only exposed table corners if feasible without overflow clipping;
   no hidden rows/content or DOM changes to simulate cards. Keep compact stats
   tables naturally sized and full-width tables full width. The overview should
   read as Event log, then Cluster statistics, not one flat grid-colored canvas.

3. **Forms.** Keep the actual table-backed form architecture. There is no reliable
   universal form-only table class: a form may wrap a data/bulk-selection table,
   so do not strip all `form table` rows, infer form semantics from absent `th`,
   or introduce a form framework. Common editable text/password/number/search/
   email/date inputs, selects and textareas inside `#content` get inherited
   typography, approximately 32px minimum single-line height, 6px/9px padding,
   4px radius, input-bg and the new control-border. Preserve declared widths,
   textarea height and native select arrows; cap only to their actual available
   cell width. Exclude hidden/image/checkbox/radio inputs from text-control sizing.
   Checkbox/radio keep native semantics and modest accent styling. Buttons use
   deliberate 32px sizing and raised fill with readable text, separate from the
   inset field wells. Keep existing labels/hints and disabled/read-only behavior.
   The history filter should look like a readable form with breathing room,
   not a tightly packed spreadsheet, without changing its submission behavior.

4. **Header/nav/theme controls.** Retain logo bitmap size, language links, native
   radios and shared DOM. No Light-impacting header markup change is required.
   Keep the controls in their existing second-row space beside flags; style dark
   `#theme-controls` as one compact segmented group, approximately 32px tiles with
   18px icons, small group radius and subdued background. Avoid three bright
   boxed tiles; selected tile has a visible border/indicator plus fill, focus
   remains distinct, and forced-colors keeps its meaningful selected cue. Keep
   44px coarse targets and hidden/no-JS behavior. Align flags/group vertically
   within the existing row. Remove/soften the decorative full-width logo rule.
   Header search/session/account controls need their existing compact geometry
   (~28–30px single-line controls) and explicit specificity against legacy ID
   rules; do not let enlarged content inputs break the admin header. Navbar
   uses a quiet neutral background, no bright vertical lattice, modest padding,
   and a clear current-tab underline/inset edge instead of the broad blue band.
   Keep all existing nav items in the fixed desktop width in English/Czech.
   Ordinary dropdown placement/hover behavior is unchanged; style its surface,
   list markers, padding and soft shadow. An open menu may overlay lower content
   as it always did; do not relocate it solely to improve screenshots.

5. **Sidebar/feedback/footer.** Remove the old arrow image on sidebar headings
   in dark; use concise secondary headings, modest spacing and soft separators.
   Sidebar actions get comfortable small padding and a restrained hover surface.
   The transaction block can have a bounded raised panel/soft edge, without
   filling the entire sidebar column or clipping its values. Perex/help receives
   comfortable padding and a quiet info surface/limited accent edge, replacing
   the heavy five-pixel bottom band; preserve its normal content/feedback flow.
   Footer remains secondary: muted text/links, warmer links only on interaction,
   comfortable separation from the content. Keep original icons/images/data
   unchanged; no inversion of graph/console content.

**Border distinction is intentional:** decorative separators do not all need
3:1 contrast. Existing `--vpsadmin-border` now means soft chrome. B explicitly
uses new `--vpsadmin-control-border` on editable native controls and bounded
interactive buttons where needed, including specific `#input` and
`#logbox #logbox-submit` rules. Actual text/links must retain 4.5:1 and control
boundaries/focus 3:1 on their actual backing surfaces. Do not brighten the entire
table grid merely to satisfy the input-border check.

All new rules are screen/projection + resolved-dark only. Keep explicit dark and
automatic system-dark visually equivalent, with original Light values/geometry
and print untouched. Preserve forced-colors and native focus; check both dark
blocks. Respect later `admin-incidents.css` narrow-screen layout: do not override
its flex/static responsive arrangement or widen its columns. Existing bounded
incident-color override remains, with its documented runtime-coverage gap.

B2 quick evidence: changed-file/dark-scope diff, Light declaration invariance,
explicit/auto parity, normal hooks, focused source syntax/style checks applicable
to CSS, and calculated representative contrasts. These establish implementation
constraints, not appearance quality. B supplies exact source head and explains
any departure from the values/dimensions above. Lead owns source and commit window.

### D2: sufficient capture composition/check brief

Owner: **implementer3**. Safely independent from B2. Application fixtures stay
the same. Exclusive files: `tests/playwright/webui/specs/theme.spec.cjs` and
`tests/playwright/webui/specs/transactions.spec.cjs` only for palette/assertion
updates required by B2; `lib/mock/scenarios/theme.cjs` only if exact finite read
cardinalities need adjustment for the navigation below. No new fixture
rows/routes/actions, helper/API behavior, CI policy, PNG exporter or allowlist.

Keep the ten filenames, mode/locale pairs, raw full-page captures and durable
post-teardown PNG path. Capture guest `/` instead of empty bare `page=login`;
preserve the existing separate bare-login controls assertions. After normal admin
login, navigate locally to `/` for the admin pair, preserving the login helper's
About return behavior. Keep the actual open-account-menu readability/interaction
assertion, then move the pointer away and let the normal menu close before the
main image; no forced CSS hiding/cropping. Member overview and real history-filter
form remain unchanged. D confirmed both guest/admin overview already have the
same readonlyOverview data/allowed role actions; existing finite max24 appears
ample. Derive counts from the exact sequence rather than relaxing contracts.

Update exact expected palette literals only after B supplies settled values;
keep live Auto, storage, accessibility, no-JS, print, language/login and real
transaction-update assertions. Source-only composition changes need Node syntax
and fixture/parser checks through their existing path, not a new screenshot
pipeline. No broad fixture enrichment just to decorate a screenshot.

D2 may add one representative computed control-boundary assertion using the
existing dark history Object text input: actual visible border versus its inner
fill and actual adjacent exterior surface must reach 3:1. Exercise keyboard
focus through the existing real tab order, assert the focused element and
visible nonzero outline, and compare the outline with its adjacent exterior
surface. Resolve transparent backings through the rendered ancestors (including
row fill); do not substitute a guessed palette value. This is representative
input/focus evidence alongside existing native-radio focus coverage, B's palette
checks and actual visual review, not proof for every control/state. Decorative
table gridlines are explicitly excluded from the control-boundary threshold.

After B2/D2 source and the required lead-owned review/check window, run one
focused whole `webui#theme` plus existing `webui#transactions` batch using a fresh
private short state path and the existing socket-length guard. Shared CSS changes
justify transaction state coverage; no duplicate standalone preparation round.
Do not run another all-25 batch until revised source and visuals stabilize.
Automatic existing preflights remain required. Retain all ten post-teardown PNGs,
exact source/input/run identity and check results. No test/preview run by architect.

Visual acceptance is an actual image comparison: guest controls coherent beside
flags, contentful overview with distinct quiet sections, form with legible
roomier fields, admin controls readable without collisions, secondary sidebar,
and neither a saturated full-height slab nor bright decorative grid. Inspect
dark and corresponding Light at full size; compare Light against the current
44be captures for unchanged appearance apart from the stated capture route/menu
pose. Member Light overview/form remain direct comparisons. Contrast alone and
all-green tests do not satisfy this checkpoint. The lead reviews representative
images and reports the rework to the user before calling the visual result ready.
Unexpected Light/semantic drift goes to lead; existing light KB images/pins stay
unchanged. Scope ends at this sufficient rework/verification package.

### Bounded actual-image design acceptance at fef3780

Architect viewed exactly the member Overview, member Object history form and
admin header/Overview Light–Dark pairs (six raw images) from
`artifacts/d2-visual-1/screenshots/`, source
`fef3780b31489e541cc52222a458cc629f80acb1`. The revised neutral surfaces, bounded
content panel/recessive sidebar, clearer section spacing, quiet table separators,
larger form controls and integrated theme group are materially more coherent
than the rejected version. No blocking aesthetic/layout defect, clipping or
obscured content was visible in these views. The taller dark full-page images
include the complete form/footer; this is real increased spacing, not cropping.

Member Light overview/form retain the previously viewed 44be appearance in this
visual comparison, apart from variable API-time text; no pixel-identity claim.
Admin now shows Overview with the menu closed, so its changed composition cannot
establish identical pixels against the old About/open-menu image. Minor visible
rough edges are tight spacing between admin Jump and the green status icon, and
the small pre-existing empty table stub below the node table. Neither blocks
this bounded design acceptance; no additional correction is required by this
assessment. The legacy stub also exists in Light/old reference.

This accepts only the sampled design views, not user approval, whole-application
appearance or restored branch readiness. The lead still presents actual images
to the user. Font/resource fidelity, absent rendered-status reference,
incident narrow-screen coverage, first-paint transient, external image/frame and
legacy semantic-hover limitations remain unchanged. Pointer-away images are not
universal hover proof. No source investigation, check, run or product edit was
performed for this acceptance.

## Scope and settled release boundary

Architect: `architect0`. Application base:
`433654d5a0bebb0a34fad695307415a54c19828d`, in the registered session
`vpsadmin` worktree. This brief implements the requested dark theme, preserves
the existing light appearance, and adds automatic/light/dark icon choices beside
the language controls before and after login. It does not redesign the page
layout, authentication, API, database or external applications.

Packages A–C were released by the lead to implementers0–2. Package D below now
has a sufficient brief and is ready for lead allocation to implementer3, whose
bounded tooling investigation is accepted and capacity confirmed. Implementer4's
environment/hook setup is accepted; KB assessment remains with that owner.
The lead allocates execution and exclusive commit windows.

## Existing architecture and reference

- `webui/template/template.html` is shared by guests and authenticated users.
  `#slogan_wrap` contains `#version` and `#langbox`; authentication controls are
  separately positioned in `#logbox`. Preserve language URLs, CSRF parameters,
  account menus, impersonation, login and logout behavior.
  The login action redirects to API-owned OAuth pages; those Ruby-rendered pages
  are a separate UI. This PHP package themes the guest landing/header and the
  authenticated PHP UI, preserving the choice across the OAuth round trip.
- `webui/public/template/css/main.css` owns layout plus some colors;
  `scheme.css` supplies the main light palette. Navigation, sidebar and section
  backgrounds include light raster images. `print.css` is separately loaded.
- `webui/lib/xtemplate.lib.php::table_td/table_tr` accept raw background/style
  strings. Callers use these for headings and semantic state highlights. The
  helper contract can remain unchanged: CSS variables work in those values.
- JavaScript updates transaction row classes. Styling those existing classes
  covers newly inserted/updated content without a DOM recoloring observer.
- `vpsf-status` remote-default reference
  `8e17ccb9728bed308bbe7d67126eb84dfdf8a81c` uses navy surfaces, pale text, amber
  links, semantic state colors, CSS system preference, a small early preference
  reader and native radio controls. Its `public/status.css`, `public/theme.js`
  and `templates/layout.tmpl` are design references, not dependencies. No other
  session's records or sensitive source content are used here.

## Browser preference and first rendering contract

- Storage key: `vpsadmin.webui.theme`. Store only `light` or `dark`; automatic
  removes the key. An absent, invalid or unreadable value means automatic.
- Root selector: `html[data-theme="light"]` / `html[data-theme="dark"]`.
  Automatic removes `data-theme`; do not store the resolved system color as an
  explicit user preference.
- Default automatic mode follows `prefers-color-scheme`. CSS media rules apply
  dark tokens to `:root:not([data-theme="light"])`; the explicit dark selector
  applies the same token values regardless of system preference. System changes
  therefore update automatic mode live without JavaScript media listeners.
  The user explicitly confirmed automatic as the default through the lead.
- Put a tiny guarded localStorage reader in `<head>` before screen stylesheets.
  It sets only a validated explicit root value. This matches the established
  inline-script policy and prevents a stored dark choice flashing light before
  first content. Do not fetch a preference from the API or wait for jQuery.
- `webui/public/js/theme.js` binds the controls after DOM parsing (deferred script
  is suitable). It updates the root and checked state immediately, then attempts
  storage. Storage exceptions must not prevent switching on the current page.
  Listen for same-origin `storage` changes to this key or storage clearing.
- Preference is browser/origin-local and persists across navigation, logout and
  account changes. It never writes a user preference or changes impersonated
  accounts. Blocked storage means there is no persistence promise across loads.
- With JavaScript unavailable, automatic CSS still follows the OS. Hide the
  nonfunctional switcher until its JavaScript handler is ready; language and
  authentication controls remain usable. Without media-query support, default
  to light. Theme switching targets browsers with CSS custom-property support;
  the existing WebUI already uses modern CSS (`grid`, `:has`). Do not claim new
  legacy-IE support from the conditional legacy stylesheet.

## Controls and accessibility contract

Use a compact native radio group `#theme-controls`, with input
`name="webui-theme"` and values `auto`, `light`, `dark`, next to `#langbox` in
the shared header. Use a group label and individual accessible labels through
the existing gettext/PHP template assignment path. Proposed source labels are
`Theme`, `Automatic theme`, `Light theme`, `Dark theme`; the lead owns final
English/Czech wording before commit. Titles may supplement but never replace
accessible labels. Inline SVG system/sun/moon icons use `currentColor` and are
decorative (`aria-hidden`); no icon font, network dependency or raster generation.
The lead's settled Czech labels are `Vzhled`, `Automatický vzhled`,
`Světlý vzhled`, `Tmavý vzhled`.

Native radio semantics provide selected state and arrow-key navigation. Keep
the actual inputs focusable even if visually transparent; show focus on the
visible icon tile. Selection needs a border/check or comparable non-color cue.
Targets should be at least 28 CSS pixels, with 44 pixels for coarse pointers
where header space permits. Fit the group beside the existing flags without
colliding with login, session countdown, account switcher or admin search.
Preserve the fixed-width page convention; this task is not a responsive redesign.
Hide theme controls in print. Keep OS forced-color behavior usable.

## Semantic palette and CSS ownership

Use `--vpsadmin-*` custom properties. Existing light literal values remain the
fallback at each declaration/callsite, preserving current differences. New
`theme.css` is loaded after `scheme.css`, with `media="screen,projection"`.
It owns dark token definitions and switcher styling. The CSS owner may replace
existing main/scheme literals with `var(--vpsadmin-TOKEN, OLD_VALUE)` and use
dark-only token definitions, which avoids forcing slightly different existing
light shades to one value. Do not define those dark-only properties in light
mode. Light declarations, raster backgrounds and native controls remain as-is.
Use screen-only color-scheme declarations; printing remains light, and inline
fallback colors still work because dark tokens are absent from print media.

Core dark palette (CSS owner may refine shades after contrast/visual evidence
without changing token meaning):

| Token suffix | Dark value | Purpose |
| --- | --- | --- |
| page | `#111f33` | Outside page background |
| surface | `#1f3959` | Main content/panels |
| raised | `#294565` | Sidebar, menus and raised surfaces |
| text | `#f8fafc` | Main text |
| muted | `#c3cede` | Secondary text |
| link | `#ffb16c` | Ordinary links |
| link-hover | `#ffd2aa` | Link hover/focus |
| border | `#93a6c0` | Borders/dividers |
| focus | `#ffb16c` | Visible keyboard focus |
| header-bg | `#111f33` | Existing dark brand/header |
| heading | `#f8fafc` | Headings |
| table-heading-bg | `#294565` | Table and inline heading cells |
| table-heading-text | `#f8fafc` | Heading text/links |
| row-alt | `#243e5e` | Zebra rows |
| row-hover | `#35516f` | Ordinary row hover |
| input-bg | `#162b44` | Inputs/selects/textareas |
| input-text | `#f8fafc` | Form values |
| success-text | `#86efac` | Positive/changed text |
| success-bg | `#163b2b` | Positive state fill |
| warning-text | `#fcd34d` | Warning text |
| warning-bg | `#493510` | Warning/pending state fill |
| danger-text | `#fca5a5` | Error text |
| danger-bg | `#4b232b` | Error/destructive state fill |
| info-bg | `#1b3658` | Perex/help/info fill |
| disabled-bg | `#3b4658` | Disabled/unavailable rows |

Inline caller contract uses these exact suffixes: `table-heading-bg`,
`table-heading-text`, `surface`, `muted`, `success-text`, `success-bg`,
`warning-bg`, `danger-bg`, `disabled-bg`. Activity/recency highlights retain
their ordered shades with additional tokens `activity-1-bg` (`#163b2b`),
`activity-2-bg` (`#1d4531`), `activity-3-bg` (`#244b37`), and `activity-4-bg`
(`#28583c`), from least to most prominent. CSS owner defines these in both dark
selector blocks. Caller owner uses the original literal as the variable fallback.
For example `var(--vpsadmin-warning-bg, #FFE27A)` or
`var(--vpsadmin-table-heading-bg, #5EAFFF); color:var(--vpsadmin-table-heading-text, #FFF); ...`.
Additional CSS-only tokens are allowed; new shared caller tokens need direct
architect/CSS-owner clarification first.

Palette calculation (sRGB relative luminance, 2026-12-10): core text/links on
surface are 11.23:1 / 6.58:1, and on row-hover 7.85:1 / 4.60:1. Activity shades
were darkened before implementation release to retain normal-link contrast as
well as text contrast. Browser verification still checks actual cascaded colors.

B's measured refinement of border from `#7186a2` to `#93a6c0` is accepted:
the original missed 3:1 against raised/hover surfaces. Independently calculated
new contrast is 4.73:1 on surface, 3.96:1 on raised, 3.31:1 on row-hover,
3.84:1 on disabled and 5.78:1 on input. Both dark token blocks use the new
value; token semantics and all original light fallbacks remain unchanged.

Caller mapping confirmed with implementer2: recency `#99FF66`, `#66FF33`,
`#33CC00` use activity 2/3/4; privilege fills `#BBFFBB`, `#66FF66`, `#22FF22`
use activity 1/2/4. Current/open-session fills reuse the corresponding recency
mapping. Paid-state `#66FF66` uses success-bg. In
`table_tr('#fff', '#fff', 'nohover')`, only the first value is a background;
preserve the existing second class argument and identify it in the residual
inventory rather than changing unrelated class behavior.

Replace light raster surface images in dark mode using theme-owned variables
with original-image light fallbacks (or equivalent scoped overrides). Keep
branding, flags and semantic action icons intact; no blanket image inversion.
Inspect text/link contrast on every semantic fill, especially activity levels,
white unpaid-user links and table headings. Dark ordinary text/links should meet
WCAG AA 4.5:1; control boundaries/focus need 3:1. State colors supplement the
existing labels/icons; do not erase error/warning/success distinctions. Preserve
existing light contrast rather than making an unrelated light redesign.

Cover body/header/navigation/sidebar/footer, headings/perex/tips, tables and
zebra/hover/state rows, native form controls/disabled states/placeholders,
dropdowns, pagination, timestamp tooltips, overlays and heatmap-window chrome.
Explicit light mode on a dark OS must also retain light native form controls.

Bounded B follow-up confirmed with implementer1: rendered administrator incident
Overview/History load `admin-incidents.css` from
`forms/admin_incidents.forms.php::admin_incidents_layout()` via `{SCRIPT}`, after
theme.css. Its card white fill/border and narrow-layout white fill need dark
overrides. Keep them in B-owned theme.css, using explicit/automatic dark root
prefixes for sufficient specificity over the later page stylesheet. Change only
`.admin-incidents-view .admin-incident-entry` background and border-color; for
`body[data-admin-incidents] #cols .main`, override background only at
`max-width:700px`, preserving the desktop sidebar gradient and all page layout.
No page-stylesheet or PHP ownership expansion is needed. D receives the routes
`?page=incidents&action=overview` and `action=history` for visual coverage where
the existing strict fixture permits it. Do not silently build a new incident
fixture; report that coverage limit if the existing scenario does not serve them.

## Hardcoded source, vendor and chart boundary

Current caller inventory is confined to the following files:

- `webui/lib/functions.lib.php`: node/sysctl availability warnings.
- `webui/forms/{cluster,dataset,dns,networking,node,oom_reports,security_advisory,users,vps}.forms.php`:
  headings, disabled/state rows, changed values, paid/activity indicators.
- `webui/pages/page_{adminm,index,networking}.php`: activity/state rows and inline
  heading cells/links.

Change presentational color expressions only, preserving labels, escaping,
branches, calls, sorting, validation and authorization. Keep `table_td/table_tr`
signatures and behavior unchanged. Do not add a magic color translator in the
helper or parse arbitrary style strings. Preserve caller layout declarations.
Update exact-string expectations in `NetworkAvailabilityTest.php` and
`NodeEvidencePagesTest.php` as needed; their behavioral assertions must survive.

The inspected first-party JS does not draw local canvas/SVG charts or set color
values. Transaction updates use existing CSS classes. Munin graphs are external
raster images emitted by `webui/lib/munin.lib.php`; heatmaps and console are
external iframe content. Keep those data images and remote documents unchanged,
with legible surrounding chrome and a light image backing where necessary.
The WebUI cannot recolor a remote chart's axes/legend safely; never invert data
series or inject into cross-origin frames. Existing jQuery/MooTools/vendor code,
unused sample `template/index.html`, AppleDouble `._*` files and legacy IE-only
CSS are not a theme-refactoring target. Inspect any newly discovered rendered
color owner and report it rather than silently broadening scope.

## Implementation packages

| Package / proposed owner | Exclusive files and deliverable | Dependencies / acceptance |
| --- | --- | --- |
| A / implementer0 | `webui/template/template.html`, `webui/public/index.php`, new `webui/public/js/theme.js`, WebUI gettext catalogs; controls, bootstrap, localized labels, stylesheet/script inclusion | Stable root/storage/control contract above. Coordinate selector-only details with B. No API/session preference. Demonstrate all modes and graceful storage failure; no auth/language regression. |
| B / implementer1 | `webui/public/template/css/{main,scheme,print}.css`, new `theme.css`; palette, existing selectors/images and controls styling | Stable A markup selectors and C token names. All listed UI surfaces, semantic states, light parity and print behavior; measure dark contrast and inspect header fit. No PHP/template edits. |
| C / implementer2 | Exact PHP caller inventory above plus affected existing PHPUnit expectation files; semantic variables in presentational strings | Stable shared tokens from this brief; independent of A/B execution because fallbacks preserve light. Enumerate residual literal matches and explain intentional ones; preserve all data/action behavior. No helper contract change. |
| D / implementer3 | Theme spec/scenario, transaction refresh assertion, minimal artifact export and CI registration; exact boundary below | Brief ready for lead release. Runtime execution depends on A–C and environment setup. Own behavior assertions, screenshots, selections and follow-up failures. No application edits. |
| E / implementer4, after setup acceptance/capacity | Bounded KB impact and final verification evidence assembly; exact source files only if impact demonstrates need and lead allocates | Do not create a contracts branch merely to occupy capacity. Assess affected existing captures/claims; deliver impact decision to lead. Long-check execution and evidence can remain with D if that avoids duplication. |

Every package supplies changed paths, exact base/head, check commands/results,
limitations and any deviations. Commit/index/rebase windows are lead-owned and
serialized; disjoint file edits proceed concurrently. Routine technical questions
go directly to actual same-session peers. Scope/ownership changes go to the lead.

## Package D: browser behavior and evidence

Owner: implementer3. Exact new files: `tests/playwright/webui/specs/theme.spec.cjs`
and `tests/playwright/webui/lib/mock/scenarios/theme.cjs`. Use existing
`mockJourney`, `withSession` and actual packaged PHP rendering; register the
factory in `lib/mock/scenarios/index.cjs` and the literal `theme = [ "theme" ];`
script in `tests/suite/webui-mock.nix` (runner ID `webui#theme`). Reuse
`readonlyOverview()` data where useful, but do not instantiate whole existing
journeys and relax their finite request requirements. Keep theme fixture method,
path/query, body, role and cardinality declarations explicit. Avoid copied HTML,
application test seams, generic fixture expansion or a new screenshot harness.
Reusing `readonlyOverview()` data does not grant anonymous access to its full
action set: expose only the existing public stats/status/news metadata for
guests, following the auth fixture convention. Authenticated node/location/
environment actions remain in their corresponding role metadata.

D explicitly retains a browser-coverage gap for the administrator incident
cards and their 700px layout override: its focused scenario has no such fixture,
and the existing incident spec does not establish those routes. This is a
reported limitation, not passing runtime evidence or an instruction to expand
the fixture. The lead decides whether further verification is needed.

Additional owned test/registration files:

- `tests/playwright/webui/specs/transactions.spec.cjs`: extend its existing
  dashboard-updater case to select dark before refresh and check actual inserted
  rows/readable computed colors, then light again. Preserve its existing
  localized refresh assertions and finite transaction scenario. This is the
  dynamic-state check; do not make a second transaction simulator in theme.cjs.
- `tests/ci-inventory.json`: add `webui#theme`, test_name
  `vpsadmin-webui-mock`, layer `mock`, operations `["ui-theme"]`, core `false`.
- `tests/ci-selection.yml`: exact spec/scenario mappings and actual shared helper
  consumers (auth/webui helper imports, plus navigation-readonly if importing
  `readonlyOverview`). Existing `ui-shared` union still selects all mocks.
- `tests/ci-selection-test.rb`: exact new private-consumer checks and shared
  consumer expectations. `tests/ci-tags.nix`: extend existing script-tag mapping
  only as its convention requires; exact case tag derives from inventory.
- `tests/suite/webui-mock.nix`: bounded export of specifically named successful
  visual PNGs through the existing `pull_file`/SharedDir mechanism. Do not copy
  private rejection receipts or create a separate artifact subsystem.
- `.github/workflows/ci.yml`, after lead releases this additional file boundary:
  add only the narrow theme-PNG path below to the existing `upload-test-logs`
  step's `with.paths`. Retain its action/ref, name, conditions, upload and cleanup
  behavior; no new action, encoding format or artifact framework.

The parent is already discovered; no new parent or generated-metadata commit.
`tests/webui-prepared-suite.nix` discovers files automatically. It builds
metadata/rendered auth with temporary MariaDB/Rack, while browser VM has only
PHP/nginx/strict fixtures (4 vCPU, 2048 MiB). Parent cost remains default 10,
unmeasured here; do not claim fast cold preparation or tune cost without evidence.

Use a bounded matrix rather than multiplying every state by every page:

1. Guest normal `/` and `/?page=login` both expose the shared controls before
   authentication. Bare `page=login` does not redirect; only `action=login`
   requests OAuth. Fresh contexts in both OS schemes select Auto and show the
   corresponding computed palette. Change OS while Auto is selected and verify
   live update. Explicit Light/Dark override the opposite OS; reload retains it.
2. Verify invalid preference falls back to Auto; localStorage read/write failure
   still permits switching the current page; a same-origin second tab and
   storage clear update mode. Do not promise persistence when storage is denied.
3. Use native keyboard navigation and assert names/checked state/focus cue.
   Capture English/Czech guest headers, with flags and login button unobstructed.
4. Perform the existing real PHP/OAuth login/logout helper flow using the tiny
   theme scenario's finite session scaffolding. Assert preference on returning
   to PHP, authenticated header/account menu, language change and after logout.
   Do not assert theme propagation to API-owned OAuth pages. Include admin header
   fit, notably its search, session countdown and account controls.
5. Use real public overview tables and `/?page=history` (without `list=1`) for
   the real user-session filter form. The latter renders inputs/checkbox/submit
   without object-history list calls; expose its metadata explicitly. A callback
   with `error=access_denied` can exercise the real PHP error perex without a
   mutation. Check representative surfaces, form values, headings, status rows,
   menu and feedback in both themes. Theme assertions supplement existing
   behavioral tests rather than reproducing every application workflow.
6. With JavaScript disabled, load `/?page=about` in a fresh dark-OS context:
   automatic dark colors work, theme controls are hidden and language/login
   controls remain available. No OAuth completion is needed for this case.
   Emulate print with explicit Dark and verify light content and hidden switcher.

Take successful screenshots using `testInfo.outputPath(...)` as in the existing
admin-cluster spec, with mode/OS/locale/page in filenames. Save representative
guest English/Czech, authenticated overview/form and admin header pairs; shared
color surfaces can be combined in these captures. View the actual exported PNGs
and record visual findings. Failure-only screenshots/retained traces remain the
normal diagnostics. Confirm host export paths in the completion report; VM-only
screenshots are not a reviewable visual artifact. Keep files untracked under the
session's artifact root. External raster/iframe content needs no new fixtures.

CI image retention is direct PNG upload, not Base64 text companions. The first
successful focused run at `0aee956424563b2fef5280e83a8d541871cce3f6`
passed theme 9/9 and transactions 5/5, but proved that transfer alone is not
retention: pinned osvm SharedDir teardown deletes `shared-dir`, including all ten
pulled PNGs. Logs established that copies existed before teardown; no images
survived for visual acceptance. The earlier SharedDir upload glob is superseded
by the following bounded correction inside D's existing owned export block.

Keep the exact ten-basename allowlist, then immediately copy each `pull_file`
result to `<native-test-state>/theme-visuals/<original-approved-basename>.png`
using ordinary Ruby FileUtils. In the observed pinned path,
`<native-test-state>/shared-dir/pull/<encoded-name>`, three parent directories
from the file reach the native test state. Confirm the `shared-dir/pull` shape
before deriving that destination; do not assume the random encoded filename
preserves the original basename. Derive the target name from the already
allowlisted guest path. Create only the `theme-visuals` sibling, outside the
SharedDir subtree that teardown destroys. Compare source/copy SHA256 and log
the retained destination while both files exist; fail export on missing or
unequal bytes. No change to native cleanup or lifecycle behavior is needed.

Replace the previous single PNG path in the existing workflow upload list with:

```yaml
${{ steps.prepare-tests.outputs.state-directory }}/**/theme-visuals/theme-visual-*.png
```

The private native-state directory and original filename prefix narrow selection
to deliberate theme captures; generic `**/*.png` would be unnecessarily broad.
The existing upload action passes these paths directly to upload-artifact;
following CI cleanup already depends on upload success. After this correction,
one complete theme-script run is justified to produce and verify retained images;
unchanged passing transaction behavior does not need another run solely for
images. After native teardown, verify all ten actual PNG files still exist with
matching hashes, copy them to ignored session storage and view them before
claiming the user image deliverable complete. For CI retention, also inspect the
exact run/attempt's test-log artifact. A pre-teardown copy log or an artifact
containing only logs does not prove image retention. Existing KB screenshots
and pins remain untouched. This is a local export fix, not a new screenshot
framework, serialization format or reason to disable ordinary cleanup.

Quick checks, before final review:

```sh
nix shell --inputs-from . nixpkgs#nodejs -c node --check PATH_TO_CHANGED_JS
nix shell --inputs-from . nixpkgs#ruby_3_4 -c ruby tests/ci-selection-test.rb
nix shell --inputs-from . nixpkgs#ruby_3_4 -c ruby tests/ci-qualification-test.rb
nix shell --inputs-from . nixpkgs#ruby_3_4 -c ruby tools/select_ci_tests.rb --check-inventory
nix shell --inputs-from . nixpkgs#actionlint nixpkgs#shellcheck -c actionlint
./test-runner.sh ls 'webui#*'
./test-runner.sh ls --filter 'tag=ci-case-webui..theme'
```

Feed new private spec/scenario and shared runtime filenames into the existing
selector to prove exact private selection and unchanged shared unions. Syntax
checks do not qualify the browser. After intended commits, quick checks and lead
independent review, use monitored execution for `./test-runner.sh test
'webui#theme'`, then `./test-runner.sh test 'webui#*'` for shared header/CSS
coverage. If the full retained batch includes the exact focused script and no
prior diagnosis requires a focused run, the lead may run it once rather than
duplicate passing work. The ordinary selected CI run may be that single browser
batch now that it retains PNGs; do not run a duplicate local full suite solely
for images. Record actual complete-branch selection: D's inventory/selection
policy changes can also select wire and reviewed core tests, so do not claim
the branch necessarily selects only mocks. Follow documented prepared-suite/three Node component
checks when selected; building the prepared suite is not assumed to be quick.
Strict missing/unexpected requests or parser/preparation failures require bounded
diagnosis before another costly run. Backend/wire/node suites are not necessary
to establish a browser-local color preference; ordinary selected CI obligations
still apply. Stop at this coverage unless changes or failures justify more.

## Verification, compatibility and recovery

Quick checks: owned PHP syntax and JavaScript syntax, repository hooks, relevant
existing PHPUnit regressions, gettext health for A, CSS diff/light-fallback audit
for B, and selector/inventory validation for D. Use the existing Nix shells;
implementer4 supplies exact setup commands. Browser testing belongs in the
existing packaged PHP/nginx mock lane, not a new preview framework or real-node
test. D's exact commands and execution order are recorded above.

Browser acceptance covers fresh auto in light/dark OS, live system changes in
auto, explicit override against opposite OS, storage persistence across reload,
language/navigation/login/logout, invalid/blocked storage, cross-tab preference,
keyboard radio/focus/checked accessibility, no-JS automatic fallback, print,
guest/member/admin header fit, state tables, forms and dynamic transaction rows.
Collect representative light/dark screenshots (English and Czech header/login,
member VPS/detail/form, admin state table). Visually inspect them; computed color
assertions alone do not prove a good theme. Keep raw screenshots/logs untracked.

Independent final review follows all intended commits and passing quick checks,
before long browser/integration runs. Reuse unchanged evidence and stop after the
chosen acceptance batch; unexpected kernel builds require stopping and diagnosis.

No persisted server state, migrations, API/client/daemon protocol or Nix options
change. Old/new backends remain interchangeable. Browser preference contains no
secret and old WebUI ignores it on rollback. Deploy the ordinary WebUI asset
package together; retain normal asset behavior and inspect cached-page behavior.
Rollback restores the prior WebUI package; no migration or storage deletion is
needed. This design authorizes neither deployment nor integration/lifecycle work.

## KB relevance assessment

Implementer4's bounded read-only assessment used freshly verified
`vpsfree-kb-contracts` remote master
`80dcb9796fe94d11136646cc951420aba860178b`, whose existing contract pins target
vpsAdmin `8df386afd5c32d8c03589fa4bd60f77509780a90`. Findings:

- 47 semantic controls and 38 paths contain no theme instruction. Existing
  `session.login` and `member.edit-profile` intents, routes and labels remain
  unchanged. Fingerprints cover normalized landmark snippets with one context
  line, not entire template files; new unrelated header markup alone does not
  justify updating them.
- Four managed bilingual page families (firewall, KVM, Guix, GRE) have no
  theme-dependent claims or runtime tests.
- 60 capture concepts (54 WebUI, five console, one CLI) use explicit content,
  navigation, form or terminal crops. None targets header/langbox/logbox.
  `lib/capture-session.cjs` clips to target unions; its usual helpers target
  `#content-in` or `#nav`. The assessor visually inspected existing English
  members-list and Czech ip-address-list media and confirmed header exclusion.
- `lib/browser.cjs` creates fresh capture contexts with locale, timezone and
  viewport but no explicit colorScheme/preference. A future deliberate recapture
  against automatic-theme source must explicitly qualify/select Light for the
  existing light concepts. Existing media retains its original source provenance.

Design decision: no contracts branch/pin/prose/media edit is currently required.
Use D's already-planned light visual evidence to confirm unchanged in-crop layout,
labels and colors. Reopen this decision only for actual light crop drift or a
separately chosen theme documentation claim. Optional dark appearance alone does
not require duplicating existing KB images. No contract check or new capture was
run by this assessment, and no existing media is represented as recaptured.
Production KB writes remain separately approval-gated.

Explicit user direction relayed by lead: “KB screenshots should remain as they
are, i.e. use the light theme”. Preserve existing KB media and pins. New dark
screenshots are session verification artifacts only. If verification discovers
unexpected light layout or semantic drift, report it to the lead; do not
recapture or update KB media under this package.

Durable developer explanation is limited to inline maintenance comments near
the owned CSS/JS: preference semantics, token/fallback convention and external
image boundary. The lead accepted this destination; no general product page is
needed. Session-specific commands and screenshots remain here.
