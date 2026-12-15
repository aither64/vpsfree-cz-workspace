---
lifecycle: archived
---

# PHP WebUI overflow fixes

## Status

- Phase: both default branches are integrated and verified.
- [x] Inspect both screenshots and confirm the two rendering paths.
- [x] Trace the generated OOM report and evaluate the mail templates.
- [x] Record the proposed WebUI changes and verification plan.
- [x] Render and measure the sidebar preview with synthetic data.
- [x] Render the separate full-width card preview with surrounding sidebar context.
- [x] User approved implementing the separate transaction card.
- [x] Record the sidebar implementation brief.
- [x] Implement the PHP WebUI change and pass the quick checks.
- [x] Independently review and fix the two accessibility findings.
- [x] Pass the packaged browser regression checks.
- [x] Publish the updated feature branch.
- [x] Commit generated OOM line breaks after quick checks.
- [x] Independently review the OOM commit.
- [x] Verify the OOM commit with the targeted API specs.
- [x] Publish the reviewed OOM commit on the feature branch.
- [x] Record all exact-head GitHub Actions results for the OOM commit.
- [x] Commit the two-line OOM correction after quick checks.
- [x] Independently review and run focused API specs on the correction.
- [x] Render the requested full-page PHP WebUI screenshot.
- [x] User approved integration of `vpsadmin` into `master` after verification.
- [x] Integrate and verify the exact `vpsadmin` remote default head.
- [x] Verify and publish the downstream `vpsadmin` channel update.
- [x] User clarified to merge the configuration channel update into `master`.
- [x] Rebase the single pin update and integrate configuration `master`.

| Package | Owner | Status | Evidence |
| --- | --- | --- | --- |
| Overflow diagnosis and proposal | `architect0` | Accepted | [Design and verification brief](design.md) |
| Offline transaction sidebar screenshot | `implementer0` | Accepted | [Before/after PNG](transaction-sidebar-preview.png) |
| OOM message formatting brief | `architect0` | Accepted | [Copy decisions and selector compatibility](design.md#oom-line-break-release-brief) |
| Separate transaction sidebar card preview | `implementer0` | Accepted | [Before/after PNG](transaction-sidebar-roomier-preview.png) |
| Separate transaction sidebar card design | `architect0` | Accepted | [Implementation brief](design.md#transaction-sidebar-release-brief) |
| PHP WebUI implementation and regression coverage | `implementer0` | Accepted | Commit `2250def215288c65c2b59be91f6d11268a1f8f54` |
| Full branch independent review | `reviewer0` | Accepted with fixes | Range `a2c7a56f..0c5e3657`; remediation accepted on `afd6cb2e` |
| Sidebar accessibility review fixes | `implementer0` | Accepted | Light-mode failed-row contrast and empty console status announcement |
| Packaged mock fixture correction | `implementer0` | Accepted | Amend to `2250def215288c65c2b59be91f6d11268a1f8f54` |
| Two-line OOM follow-up | `implementer1` | Accepted | Commit `72764a5559ca20894feed89fb3252c4b4742f362`, four locale and assertion files |
| Final OOM and branch review | `reviewer0` | Accepted | Exact range `a2c7a56f..72764a55` |
| Full-page Transaction chains screenshot | `implementer0` | Accepted | [Actual PHP page with synthetic data](transaction-chains-full-page.png) |
| Configuration channel update | `implementer2` | Integrated | Config commit `af75ea04f72855bfd15e3713255bae48b871ea55` |
| OOM locale implementation and quick checks | `implementer1` | Accepted | Commit `ddb86ad80eb918b5e46504646a5791b3a5222912` |
| OOM independent final review | `reviewer0` | Accepted | Complete committed range `a2c7a56f..ddb86ad8` |

## Next actions

The requested merges and channel pin are complete. Upstream `master`
passed all integration checks. The feature run's session interruption was
isolated to the redirect after a successful fixture deletion.

## Repositories

Source inspected at the screenshot revision `vpsadmin` `4e5027d1`. The
registered worktree uses branch `2026-12-14-fix-vpsadmin-overflow-issues`
from `a2c7a56fdefe35cee716f757d49258659380b62d`. The mail template and KB
revisions are in the design brief.

Integration approval in this session's user message after the full-page
capture and two-line OOM correction reads “acceptable. merge it when done.
update channel vpsadmin in vpsfree-cz-configuration.” The reviewed upstream
target is `vpsadmin/master`. After asking whether configuration had been
merged, the user clarified “well i told you to *merge*.” That authorizes
integration of the published channel update into
`vpsfree-cz-configuration/master`. No deployment approval was given.

## Results

The approved card uses the same sidebar width and the stock text size.
Prepared the locked PHP WebUI development dependencies in the worktree
with the declared Nix shell (verification operation
`a6721bea-4656-4220-8d74-39020b776a5d`, Composer installed 45 packages).
The implementer reports matching PHP and JavaScript row structure and named
progress updates. PHP lint, catalog verification, Composer (272 tests and
2469 assertions), JavaScript syntax, CI selection, normal commit hooks and
offline PHP/Chromium checks passed. The offline render measured 300/298 px
and 240/238 px card/table widths, verified responsive admin spacing, and
exercised an inserted transform row, a status-only change and the guard for
old markup. Console capture selectors and control geometry were preserved
in the offline comparison. The heading outer box includes the new border.

The independent reviewer checked the complete two-commit branch in the
general, architecture, scope and risk lanes. No blocking findings, obsolete
history, migrations or dependency streams were found. Two Important findings
returned to the implementer: failed-row action contrast in the light theme,
and preserving the console's empty status region for screen readers.
The fixes pass offline Chromium checks for readable failed and hovered text
in both themes and for a zero-height, accessible status region receiving
its first status update. The unpublished sidebar commit was amended through
normal hooks and the final two-commit ancestry and remediation diff were
verified. The earlier OOM commit is unchanged.

Verification operation `a4435a28-44db-4ab1-9294-277097ea8b48` selected
transactions, theme, VPS user operations/console, miscellaneous pages and
self-service users on `afd6cb2e`. All five stopped before Playwright in the
shared Node setup. Test 0194 in `lib/mock-session.test.cjs` received two
extra layout rows in its exact fallback identity assertion. The failure
log is `/tmp/vpa-side-20261214/os-test-webui-fd1a3b33/test-runner.log`.
The common assertion now requires those two declared IDs followed by the
same three originals, preserving identity projections and request bounds.
All 146 Node checks passed. The runner did not start in operation
`00e57cf2-ae03-4633-a4e3-1c96bdb3b554` because its shell command failed
parsing. A syntax-checked wrapper runs the same five cases on `2250def2`
in operation `7ee69887-d08a-4aeb-b4a3-37d22be482ff`, using disposable state
at `/tmp/vpa-side-20261214-b`. The runner captured its source before the
OOM edit.
All five packaged scripts passed on `2250def2`: transactions, theme,
VPS user operations, miscellaneous pages and self-service users. The final
OOM follow-up touches only four API locale/spec files. The reviewed sidebar,
PHP/CSS assets and browser fixture files are byte-identical to the tested
snapshot; the only shared catalog input difference is the four OOM values
verified separately.

The full-page screenshot uses the committed PHP Transaction chains route,
sidebar producer, XTemplate, production CSS and native icons at `2250def2`.
Chromium rendered 2520 × 2148 pixels from a synthetic member session at a
1260 CSS px viewport. The 298 px table fit inside its 300 px card alongside
the main page, Help and Support. The capture uses offline PHP and synthetic
API data with polling suppressed.

The user preferred two lines for OOM restart and stop reports. The follow-up
changes exactly four translated bodies and their existing assertions, and
keeps the first published OOM commit in history. Locale regeneration and
health, both Ruby syntax checks, RuboCop, ordinary commit hooks and the final
diff check passed. All 36 actual template render cases passed. Flattening the
one interior break recovers each original body byte-for-byte, and the final
LF, other keys and forwarded body are preserved. Synthetic line lengths
are 61/77 or 56/77 characters in Czech and 64/84 or 64/82 in English.

Final same-reviewer review of `a2c7a56f..72764a55` accepted all four lanes,
both sidebar remediations and the narrow fixture assertion. It confirmed no
migrations or dependency update streams. The original published OOM
ancestor is retained and its three-line format is superseded by `72764a55`.
The 51 focused API specs passed on the exact final head with no failures
(operation `998c1a08-b9fb-42d2-a7ce-c15940d6e279`, seed 19202). Its GitHub
RuboCop, WebUI PHPUnit, i18n and
[API Specs](https://github.com/vpsfreecz/vpsadmin/actions/runs/49338017833/attempts/1)
passed. [Integration CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/49338017926/attempts/1)
failed on the same head. The transaction browser script and the WebUI
protocol test passed. The administrator VPS browser script received a
login-required response while resubmitting its synthetic deletion form.
The independent [master integration run](https://github.com/vpsfreecz/vpsadmin/actions/runs/49339057946/attempts/1)
passed all 21 required scripts and qualification on the same SHA, including
`webui#vps-admin-core` (130.86 s). The failed run recorded both expected
fixture deletion calls and zero rejected requests. The page lost its
authenticated state after the successful deletion redirect. The scenario
gets an empty transaction list and the combined branch leaves its delete
and session paths unchanged. The uploaded evidence has no Playwright
trace or session timeline, so it cannot identify the precise cause of the
interruption. Preserve both outcomes. No repeat run or product correction
is indicated by the available evidence.

The upstream feature ref and `refs/heads/master` were both verified over SSH
at `72764a5559ca20894feed89fb3252c4b4742f362` after fast-forwarding master
from `a2c7a56fdefe35cee716f757d49258659380b62d`. The comparison was saved
before the merge. Repository claim `da21a3ad-b046-4d54-bd58-d2461890ff58`
was released after remote proof.

The configuration channel `vpsadmin` has the sole role `vpsadmin` and
updates `vpsadminServices`. The declared Nix shell and `confctl inputs channel
update --commit vpsadmin` generated `e2b31a1f` on config base `217342a6`.
The generated changelog lists the three upstream commits. The complete JSON
lock comparison found exactly one changed lock entry. The new `rev` is the
merged `72764a5559ca20894feed89fb3252c4b4742f362` and the archive hash is
`sha256-S7RskwogxXrOZloDDEncJFdQAqdN2isQRPgGbONhejY=`. Fresh upstream
archive metadata, confctl channel/read-back and normal hooks agreed. The
generated changelog retained its full SHA despite the ordinary advisory
line-width warning. All remaining lock data and channel roles are identical.
This is a mechanical pin change with no migration or separate review lane.
The configuration feature ref was verified over SSH at
`e2b31a1ffbe038ac6da128947bf1be84939b7007` before the merge was clarified.
The rebase onto `da9795ae79a9d664ef4084c8253a990b8adcbf60` preserved the
pin patch (stable patch ID `2739cb3f91091f9833e448a99ab6f507eb5aeed2`),
the intervening documentation change and both OS staging pins. The
rebased commit `af75ea04f72855bfd15e3713255bae48b871ea55` passed normal
hooks and confctl channel readback. The repository claim
`531a7532-459b-40a2-8411-67f85bca5acb` was released after the SSH push and
verification of both remote refs at that head. Confirmed the merged
configuration lock pins `vpsadminServices` to `72764a55`. The disposable
merge checkout was removed. No deployment took place.

The source findings were checked against the screenshot revision. The architect's
in-memory render confirmed one long line in the Czech and English generated
messages, plain-text passthrough and HTML escaping for synthetic inputs.
Browser and application verification is planned for implementation.

The offline sidebar preview uses the existing dark layout, ten synthetic rows
and native icons in headless Chromium. At 1450 and 1150 CSS pixels the fixed
table fits the full 278 px interior of the 300 px card, compared with about
347 px before. The proposed table uses 12 px text and 3 px vertical / 1 px
horizontal cell padding. Eight-digit IDs and percentages stay on one line.
The sampled Object and Action labels wrap at word boundaries. An exceptional
unbroken token can wrap within a word. The preview does not exercise live
polling or other languages and platform fonts.

The separate-card preview keeps the stock 12.8 px text and 7 px horizontal
cell padding. Transaction rows occupy 298 px inside the 300 px sidebar.
Object and action stack in a flexible middle column, with the linked ID on
the left and percentage and existing icon on the right. Headless Chromium
also verified a 240 px card, where the progress percentage and icon stack.
The synthetic rows stayed within both card sizes, with the full table
approximately 47 px taller at the desktop card width than the original
overflowing table. This is static English dark-theme evidence. Live updates
and packaged PHP behavior remain to be checked during implementation.

Cold setup of both vpsAdmin Nix shells passed under the verification watcher
(`6b2e2982-1781-4984-84b9-7d79d351c6c6`). The original worktree creation
reported an unsigned Overcommit configuration after checkout. The implementer
verified and signed the existing configuration in the root Nix shell. Required
pre-commit hooks and commit-message hooks passed on the OOM patch.

The final locale diff contains four decoded value changes, each replacing two
interior spaces with line breaks. The API Nix shell locale update and health
checks passed, as did syntax and RuboCop for both changed specs. All 36 plain
and HTML mail renders passed for site Czech, site English and built-in English
templates using generated and synthetic forwarded text. The four-file change
does not touch API declarations, dependencies or migrations. Existing site
OOM rules match event identity and provenance. A custom matcher that depends
on the old line breaks could differ for newly generated incidents.

Independent review of `a2c7a56f..ddb86ad8` by `reviewer0`
(GPT-6.2 Sol, xhigh) covered general, architecture and repetition, scope,
and risk and compatibility. The persisted presentation text and possible
custom matcher effect called for risk and compatibility coverage. The
reviewer found no blocking or important issue, no obsolete history or
repeated update streams, and no migrations. Its advisory notes that a prose
matcher may see both new line breaks. The source change is limited to this
notification, and the risk is recorded in the design for this rollout. The
existing policy reference still describes the selector contract.

Targeted API RSpec passed on `ddb86ad8` in the API Nix shell with all plugins
and isolated MariaDB 11.4.13. The existing incident report, node-event and
incident mail send specs ran 51 examples with 0 failures (seed 37105).
Verification operation `61d2a86c-7928-405c-bd92-e11ba0f320e0` took 97 seconds.

The feature ref was confirmed at `ddb86ad80eb918b5e46504646a5791b3a5222912`
on GitHub. All four existing workflows have exact attempt-1 runtime observers.
[RuboCop](https://github.com/vpsfreecz/vpsadmin/actions/runs/49317973033/attempts/1),
[i18n health](https://github.com/vpsfreecz/vpsadmin/actions/runs/49317973060/attempts/1)
and [integration CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/49317973145/attempts/1)
passed, along with [API Specs](https://github.com/vpsfreecz/vpsadmin/actions/runs/49317973107/attempts/1).
No merge or deployment was requested.

## Documentation and cleanup

The [brief](design.md) holds the proposal and source references. The KB contract
inspection found no affected navigation or capture. The supplied screenshots
remain in the original upload area. There are no temporary services or build
outputs to deploy. The worktree-local ignored Ruby bundles support verification
of the OOM branch. The preview PNGs stay outside Git.
