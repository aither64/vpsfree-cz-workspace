---
lifecycle: archived
---

# Per-user vpsAdmin theme

## Status

- [x] Scope confirmed
- [x] Design and compatibility assessment
- [x] Implementation and quick checks
- [x] Independent final review
- [x] Publish both feature branches and open the React PR
- [x] Feature integration verification
- [x] Revised PHP and React profiles requested after screenshot review
- [x] Integrate vpsAdmin and React, then update and integrate the configuration channel
- [x] Observe supplemental hosted vpsAdmin cumulative qualification
- [x] Generate the separate `vpsadmin-webui` channel update
- [x] Independently review and publish the React channel pin
- [x] Verify the resolved `newadmin` machine configuration
- [x] Merge the React channel pin into configuration `master`

## Integration approval

The user wrote in this conversation: “okay, good enough. when verified,
update channel vpsadmin in vpsfree-cz-configuration and merge it all.”
This approves `vpsadmin` into `master`, `vpsadmin-webui` into `main` and
the `vpsadmin` channel update in `vpsfree-cz-configuration` into `master`,
conditioned on verification. The channel follows the verified integrated
vpsAdmin revision. The channel role `vpsadmin` resolves to the
`vpsadminServices` input. This session updated its pin from
`527fb78ef65121524da11dcdf68f617ececc10ab` to
`3adc0a46982b9ababfc22c580759da6c59e5fed0`.

## Current checkpoint

The production React build reports `7d5866a2`, which matches the old
`vpsadminWebui` pin. The user requested the update and clarified in this
conversation, “you won't deploy it, but you will merge the change.” The
authorized follow-up targets only `vpsfree-cz-configuration` `master` and
the `vpsadmin-webui` channel. Fresh SSH checks confirmed configuration
`master` `cc22585d` and React `main` `15851b6a`. Implementer2 prepared the pin
and verified the candidate. Confctl generated `57e292f8` on `cc22585d`.
Only the selected React input's revision, timestamp and hash changed. Signed
Overcommit and the whitespace check passed. The hook warned about the generated
changelog's width. Reviewer0 completed the general, architecture, scope and
compatibility review at retained Sol/xhigh with no findings, migrations,
obsolete unmerged work or repeated update streams. The exact branch is
published, and its comparison is captured against `cc22585d`.

The [lock comparison](gcroots/config-react-channel-15851b6a/lock-scope.json)
and [machine evaluation](gcroots/config-react-channel-15851b6a/eval-no-ifd.json)
verified React `15851b6aec1d47b5e9998b1d212f31550db1c2b6` for both frontend
and BFF, and the system and rollback derivations for `int.vpsadmin-webui1`.
The source hash and system derivation graph checks passed. The first launcher
exited before evaluating its unapplied expression. Applying the expression
explicitly completed evaluation without IFD or a system build.

The lead fast-forwarded configuration `master` to
`57e292f8b1f5db8eda561a12b1cfabd2e630f29d` over SSH, verified the resulting
ref and released the repository claim. The first coordination invocation ran
inside the repository's Nix shell and picked up its incompatible Ruby gem
paths. It acquired no claim. Running coordination outside the shell while
keeping Git and hooks in the pinned shell completed the merge. Deployment
remains with the operator. Existing configuration and React operational docs
cover the next deployment and rollback.

## Previous delivery

The feature and channel update are integrated at the exact reviewed
revisions. Final-head packaged PHP self-service, same-account browser
acceptance on both revised WebUIs, all 19 React PR contexts, configuration
evaluation and supplemental vpsAdmin cumulative qualification passed.
Fresh SSH checks confirmed that vpsAdmin `master` at `1e3980d47` contains
`3adc0a469`, React `main` equals `15851b6a`, and configuration `master`
at `2bb6d358` contains `5d8ce6ed`. No repository claims remain held.

## Review and implementation history

The API, PHP and React changes are committed and quick checks passed. The
[design](design.md) records the account setting and browser override.
Reviewer0 completed independent review of both complete branch histories
using the [review packet](review-packet.md). The React corrections first
landed locally at `ecedd64f8f3318b95ee2e29ae8072e48066cc780`. The affected-lane
review resolved the original three findings and identified one Important
idle-timer ownership case and an advisory on focus during a concurrent save.
Both narrow corrections are in the consolidated final branch. Reviewer0
cleared the exact final delta.

The independently reviewed vpsAdmin head stayed unchanged through the
React corrections. GitHub API and PHP checks exercise the existing wire
protocol. The separate joint test uses both UI candidates.

The user requested a profile-only revision after viewing the screenshots.
Both profile editors now show the saved choice. PHP puts Default theme
below Language inside the existing form. React puts preferences help into
the label column. The account reset is in the quick picker.

Review identified a blocking React issue in standalone mode. If browser
credentials change before the previous account's profile updates, an account
theme save can use the wrong credentials. Architect0's
[correction brief](design.md#review-correction-r--bind-settings-to-the-authenticated-session)
ties requests to the session that loaded the profile and allows verified
renewal of the same session. The correction passed 186 focused tests, types
and quality checks before the final follow-up verification.

The review also found that React hid the local reset during an account
settings read failure. The quick menu offers the local reset during
that failure. The advisory on uncertain save feedback is addressed by
accepting the existing readback only when it confirms the intended canonical
value in the same session. The request is sent only once.

## Repositories

- `vpsadmin`: `2026-12-15-per-user-theme-setting` at
  `3adc0a46982b9ababfc22c580759da6c59e5fed0`, based on
  `master` `d1c0441950b5e8eca20a3d8f29689af4a83d88da`.
- `vpsadmin-webui`: `dev/per-user-theme-setting` at
  `15851b6aec1d47b5e9998b1d212f31550db1c2b6`, based on
  `main` `7d5866a24e15d63e01f216edc7326cbb277ecb9f`.
  The clean worktree advanced from its registered creation base to include
  upstream OAuth appearance and remote console theme changes.
- `vpsfree-cz-configuration`: `2026-12-15-per-user-theme-setting` at
  `57e292f8b1f5db8eda561a12b1cfabd2e630f29d`, based on
  `master` `cc22585dbc82a70370ce48f9500e996da676203e` for the React pin.

Worktrees are under `worktrees/2026-12-15-per-user-theme-setting/`.

| Package | Owner | Status |
| --- | --- | --- |
| Design and verification brief | architect0 | Accepted. Existing KB crops exclude the new controls by design. PHP owner will confirm final geometry and labels |
| vpsAdmin hook preflight | implementer0 | Accepted. Nix Overcommit 0.76 dispatch passed with worktree-owned launchers and unchanged shared hooks |
| Account theme validation and reference | implementer3 | Accepted at `03bbe4a5773ebc86c4859d7eb33e6b6cf99d57dd`. Hooks and RuboCop passed. First run passed 28 of 29, and the sole failed assertion passed after correction |
| PHP profile, controls and focused checks | implementer1 | Accepted at `8e443712b0669023eca95c3afbe63c479ad6dd90`. Focused PHPUnit, localization, selector checks and hooks passed |
| React toolchain preflight | implementer2 | Accepted. Locked Node 24.21.0/npm 11.19.0 and root dependencies ready |
| React settings and transport | implementer2 | Accepted at `883b340358f2d96ea613b986fb2d5c7224e7e393`. Structural audit passed after simplifying provider and splitting OAuth tests. All 102 focused tests passed |
| React controls and browser coverage | implementer4 | Accepted at `65f671485cf8086e498271f3290842b59cae45ec`. Focused layout tests, types and applicable audits passed. Preview screenshots available |
| Joint verification feasibility | implementer0 | Accepted. Installed single/bridge cluster can run both exact worktrees with one real API and synthetic users. Run after review if cached builds and available capacity permit |
| Whole-branch review evidence | implementer3 | Packet assembled for the exact clean branch heads |
| Independent final review | reviewer0 | Sol xhigh. All four lanes completed. Focused reruns cleared the React findings. No obsolete history, migrations or repeated update streams. PHP and API had no findings |
| React authenticated-session correction | implementer2 | Committed at `ecedd64f8f3318b95ee2e29ae8072e48066cc780`. 186 focused tests, typecheck, structural, lint and design/i18n/CSP audits passed |
| React local reset and shared icon control | implementer4 | Committed at `42aa305527c26e7ee331ccfbef52c5c149e8df08`. Synthetic Chromium checks confirm one row at 320px and local reset during a failed account read with zero writes |
| PHP screenshots | implementer1 | Accepted at exact PHP head. Ten EN/CS PNGs from the actual PHP app with fixture metadata, desktop and mobile header. Preview retired and scratch removed |
| Full React profile screenshot | implementer4 | Captured EN/CS at 1440px with synthetic account, saved Light and browser Dark. The note wraps in the shared 256px control column |
| React idle-expiry ownership | implementer2 | Corrected in `9513cdfd`. 89 focused tests, types and applicable audits passed |
| React profile focus during save | implementer4 | Focused Chromium desktop/mobile and E2E types passed. Folded into UI commit `d4c1720a` with exact final tree preserved |
| React Playwright verification | implementer4 | All 90 cases accounted for. Initial preview passed 84, and the six OAuth prepaint cases passed on the unchanged branch in a fresh preview |
| Isolated shared-account acceptance | implementer0 | All seven exact-head stages passed on the first layout. Cluster retained for the narrow revised-profile follow-up |
| Revised PHP profile design and implementation | architect0, implementer1 | Reviewed and published `3adc0a46`. Preserves payment fields and valid amount syntax on retry. Focused PHPUnit, hooks and EN/CS captures with the colon passed |
| Revised React profile and screenshots | implementer4 | Reviewed and published `15851b6a`. Ten focused browser cases, four current captures, types and applicable audits passed. The two screenshot previews were retired |
| Revised PHP packaged self-service | implementer1 | Passed on the exact final commit after shortening the VM socket path. Full strict journey, zero rejected requests |
| Revised cross-WebUI browser check | implementer0 | Passed all seven stages at the exact revised heads. Cluster stopped, all 18 owned processes gone. Provider-managed disks and roots retained |
| Configuration channel update | implementer2, lead | Accepted and merged. The generated lock update is mechanical. Exact source and four API/PHP system and rollback evaluations passed |

The local Nix store retains the React shell at
`gcroots/react-toolchain-preflight-6af4728c/dev-shell` (registered link
`dev-shell-1-link`, output
`/nix/store/jl055g5kc4gl7bb2nlq03adby47vn8ka-nix-shell-env`). Keep that root
and the React worktree's ignored `node_modules/` through local feature checks.

Both registered React fixture previews on loopback port 4176 finished and
were retired. They used the session worktree, the rooted Nix environment and
synthetic test traffic. The PHP fixture previews were also retired. The
service registry now reports zero temporary services.

Current React synthetic captures are under `react-theme-evidence/` and show
the shared signed-out picker, signed-in four-icon row and profile setting.
The full-page screenshots use the committed React UI source. The Vite footer
shows the preview's startup stamp. The NixOS
host needed Nix Chromium 152.0.7977.75 because the bundled browser's loader
was unavailable. Use the same browser with the pinned Playwright wrapper
for targeted post-review checks.

The API-focused checks used the isolated MariaDB in the repository's Nix API
shell and the existing `webui_user_setting_spec.rb` file. The focused
corrected example passed after commit. The shell's logout failed after that
test returned zero. Use the combined API CI for a clean complete-file result.

The vpsAdmin feature branch was pushed over SSH with its worktree-specific
hooks. The remote reports `8e443712b0669023eca95c3afbe63c479ad6dd90` and the
exact comparison is captured. Runtime observers are registered for
[selected integration](https://github.com/vpsfreecz/vpsadmin/actions/runs/49594062124)
and [API specs](https://github.com/vpsfreecz/vpsadmin/actions/runs/49594062296),
both attempt 1.
Hosted Webui PHPUnit, RuboCop and i18n health passed at the exact vpsAdmin head.
Both full/core API plugin jobs passed. The full plugin artifact includes all
29 settings examples. The aggregate failed because the unrelated core
platform-operations job reached its one-hour RSpec job limit. The revised
commit has no API runtime/spec dependencies or declaration changes and
does not trigger this workflow. The first-head integration attempt finished
all 37 scripts with one failure in `webui#users-self-service`.
`webui#theme` and `webui-protocol` passed. The retained failure shows an
unmatched GET in the serial journey teardown and omits its path. It did
not reproduce in the final-head packaged self-service run or the final
cumulative qualification.

The revised PHP head was pushed over SSH after scoped review and verified
remotely. The [final-head selected integration](https://github.com/vpsfreecz/vpsadmin/actions/runs/49609497412/attempts/1)
passed selection, native integration and cumulative qualification on attempt 1.
Final-head Webui PHPUnit and localization also passed. The exact branch
comparison is captured.

The first React head was `6242588d9eb69f65e29814847920b907284ab96c`.
[PR 344](https://github.com/vpsfreecz/vpsadmin-webui/pull/344) now uses the
reviewed profile follow-up `15851b6aec1d47b5e9998b1d212f31550db1c2b6`, pushed
over SSH and verified remotely. The exact comparison was updated. The
additive commit records the user correction after the first tested publication.
Final profile captures are in `react-theme-evidence/profile-layout-follow-up/`.
Runtime observers are registered for [nonbrowser checks and build](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/49596567720),
[Playwright smoke](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/49596567635),
and [broad smoke](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/49596567841)
on the exact same React head, all attempt 1.
The nonbrowser and production build workflow, broad browser smoke and
Playwright smoke all passed at the first React head.
The local Playwright batch passed 84 cases and missed six OAuth prepaint
assertions because Vite served a hot-reload URL. All six passed on a new
preview at the same exact head with the original tracked assertions. The
combined 90 cases cover Chromium desktop and mobile, including the real
console renderer. See `react-theme-evidence/final-playwright-6242588d/`.
On the revised head, ten focused Chromium desktop/mobile cases passed.
An earlier persistence case exceeded an imposed 25-second local limit and
passed twice under repository defaults. The unchanged quick, public and console
inputs retain the first-head verification. Current-head PR checks are
[CI](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/49605587969),
[Playwright smoke](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/49605587916)
and [broad smoke](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/49605587917).
All three revised-head React PR workflows passed.
All 19 PR contexts were successful. The reviewed React head
`15851b6aec1d47b5e9998b1d212f31550db1c2b6` fast-forwarded into remote
`main` and GitHub reports PR 344 merged at that commit. The repository
claim was released and the detached target worktree removed.

The joint test's Nix package roots and build log are under
`gcroots/joint-react-6242588d/`. Frontend and BFF metadata report
`6242588d9eb69f65e29814847920b907284ab96c` with `dirty: false`. Keep the
roots through cluster verification and reassess after the activation receipt.

The browser round trip on the first layout passed. Member 2 saved Dark in
PHP and saw Dark in a fresh React session, then saved Auto in React and saw
Auto in PHP. Both followed live system appearance. A browser Light override
survived reload and a switch to member 3, then clearing it revealed that
member's Auto. Two profile saves each issued one theme PUT. Quick actions,
reset and other stages issued zero theme or aggregate PUTs.
The [verification receipt](gcroots/joint-react-6242588d/verification-receipt.txt)
binds both original exact heads and the applied services system. The first
round used the prior profile reset. The follow-up will use the quick control
and combined PHP Save. Keep the 17 GiB session-owned cluster and its roots
until that check is finished.

The revised exact React package build and its three package checks passed.
The [revised PHP captures](php-theme-evidence/revised-profile/README.md)
show Theme directly below Language within one Save form. Their exact-source
synthetic scenario verified ordinary failure, ordinary success, theme
failure and theme-only retry. The account theme remains the only new
preference. The existing React Language control moved its help text and
received an explicit accessible name and description.

The revised joint browser run passed all seven stages at PHP/API
`3adc0a46982b9ababfc22c580759da6c59e5fed0` and React
`15851b6aec1d47b5e9998b1d212f31550db1c2b6`. The two profile saves each
issued one theme write and zero aggregate or member writes. The other
stages issued no writes. The packaged PHP retry uses a shorter state path
because the first local VM could not bind a UNIX socket under its long path.
That exact-head retry passed the complete packaged self-service scenario in
255 seconds. The private fixture receipt confirms zero rejected requests.
The first hosted attempt's unmatched GET did not recur. Exact-head PHP
checks and joint acceptance cover the revised form. Earlier packaged theme,
wire and API plugin evidence retains its original source attribution.

The verified vpsAdmin head `3adc0a46982b9ababfc22c580759da6c59e5fed0`
fast-forwarded into remote `master` with ordinary hooks. The repository
claim was released. The configuration pin follows this exact head.

The verified configuration head `5d8ce6ed8b84e06e9d6af65666d550880bcf5ac7`
fast-forwarded into remote `master`. The Confctl update changes only the
`vpsadminServices` input revision, timestamp and NAR hash. Nix resolved it
to `3adc0a46982b9ababfc22c580759da6c59e5fed0` and evaluated
`int.api1`, `int.api2`, `int.webui1` and `int.webui2` and their rollback
derivations. The ordinary PHP source import stamped the exact revision.
The [configuration evaluation receipt](gcroots/config-toolchain-preflight-4b6a2c2d/eval-verified.json)
records the result. The detached integration worktrees were removed and
all three feature refs were retained. SSH confirmed each remote default
equals its registered final head.
The [revised verification receipt](gcroots/joint-react-15851b6a/verification-receipt.txt)
also verifies the exact applied service closure, PHP source bytes and packaged
React source. The [cluster stop receipt](gcroots/joint-react-15851b6a/cluster-stop-receipt.txt)
confirms shutdown and retention of the four provider disks and applied proof.
The ten standalone build roots were retired after the consumer check.

[PHP screenshot provenance](php-theme-evidence/README.md) records the exact
application revision and earlier fixture API metadata. Browser screenshot
checks exercised the PHP controls and override reset with zero API writes.

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-15-per-user-theme-setting/)
