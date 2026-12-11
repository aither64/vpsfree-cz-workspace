# Package A review packet

Implementation is committed at `c360567db432eb33fc7633094ec1f0e0489f7039`
after the quick checks below. Independent review and narrow remediation are
accepted. The focused real-browser scenario passed on the preceding production-identical
head `84b06b28`; its evidence is retained for that scope. A fixture-only CI
correction is committed and current-head CI passed. The package is accepted. The feature branch is published. No merge or
deployment is authorized.

## Scope and compatibility

Contained Markdown image previews preserve natural proportions and small-image
size. One native dialog expands the selected source. Existing compact controls
download original bytes or open the source in a separate tab. Single-image links keep their original modified-click destination. Mixed and
multi-image anchors retain text/Enter navigation and their original name; each
image has its own toolbar outside the link and its own keyboard expansion
control. Expansion accessible names include nonempty alt text. The viewer resets on member/thread
selection changes and page departure. Decoration is shared by display and
visibility projection; one delegated listener serves replacement entries.

The shared renderer applies to Codex/Pi and lead/member conversations without
backend branches. Sanitization, CSP, file routes, authorization, protocols,
persisted data and package composition are unchanged. Existing browsers keep
the old UI until reload; rollback needs no migration. No codex-web/downstream
pin changes or new dependencies are needed.

## Source and history

Repository: dev-workspace; branch: `2026-12-10-chat-image-display`.
Base: `eee5aab473ed08c86a7e6e27d9556b85da5ca816`.
Head: `c360567db432eb33fc7633094ec1f0e0489f7039`; clean worktree.

Owned files:

- `portal/internal/web/static/app.js`: image decoration, delegated expansion,
  native-dialog selection/reset.
- `portal/internal/web/static/style.css`: preview and dialog bounds.
- `portal/internal/web/templates/session.html`: single viewer and asset versions.
- `portal/internal/web/templates/{index,automatic-archival}.html`: mechanical
  shared app.js cache version only (lead accepted this boundary addition).
- `portal/internal/web/browser_asset_versions_test.go`: fresh asset identities.
- `portal/internal/web/question_browser_test.go`: register the focused scenario,
  synthesize three PNGs in disposable test state, enable its existing member fixture.
- `portal/internal/web/composer_handoff_contract_test.cjs`: supply the new
  display-reset callback to the existing isolated composer VM (see CI diagnosis).
- `portal/internal/web/chat_images_browser_test.cjs`: existing Playwright harness
  scenario for Chromium/Firefox desktop/mobile/short viewport geometry, keyboard
  expansion/close/focus, download bytes, original tab, linked-image navigation,
  rerender/filter decoration, unread stability and member selection reset.

Whole-branch inventory: one focused commit from the stated base, no obsolete
approaches or superseded dependency/pin streams. **No migrations**; no schema,
state-format, dependency or protocol files changed. No branch content has been merged, released or deployed. A fresh fetch before
publication confirmed origin/master remains at the original base. The owner
published the exact current head without rebase or source changes; fresh SSH
ls-remote equality proves refs/heads/2026-12-10-chat-image-display points to
84b06b28c6d6ed202825a3c29eab4009ecd7c5fd, and remote master is still the base.

## Narrow review remediation

Reviewer0 independently reviewed the original range
`eee5aab473ed08c86a7e6e27d9556b85da5ca816..ba2ea85b461cb4978dd898f7ddca89980862f557`.
The Important mixed/multi-image-link finding and advisory expansion-name finding
are addressed in the current head. Architect0 clarified the existing design;
lead approved the alt-specific label. Original review passed the other lanes,
whole-branch history and documentation placement.

Delta from reviewed head to post-link-remediation head
`84b06b28c6d6ed202825a3c29eab4009ecd7c5fd`: only `static/app.js` and
`chat_images_browser_test.cjs`, +72/-19. The test scenario now includes actual
mixed-caption navigation, multi-image Enter navigation, each image's source and
keyboard actions, and alt-specific accessible names. These browser assertions
passed in the lead-monitored run recorded below. Both final Node
syntax checks and the three selected Go tests passed again after remediation
(Go: 1.523s). The old unmerged/unpublished commit was amended into the single
logical final commit; no superseded commit remains in the feature series and
there are still no migrations.

## Quick checks

All interpreter checks used the repository flake devShell. The absent provider
catalog was verified absent before the focused Go command. No hook framework or
active pre-commit/commit-msg hooks are declared/installed; only Git sample hooks
exist. No hook was disabled.

Passed:

```sh
nix develop --command node --check portal/internal/web/static/app.js
nix develop --command node --check portal/internal/web/chat_images_browser_test.cjs
nix develop --command gofmt -w portal/internal/web/question_browser_test.go
nix develop --command env DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/2026-12-10-chat-image-display-absent-providers.json go -C portal test -mod=readonly ./internal/web -run '^(TestShippedBrowserClientMatchesSessionAPI|TestBrowserClientShipsMessageAndLifecycleInteractions|TestBrowserAssetVersionsForRetryAndQuestionUI)$' -count=1
git diff --check
git diff --cached --check
```

The Go result was `ok github.com/aither64/dev-workspace/portal/internal/web
1.523s`. Initial Nix setup fetched pinned sources before the checks; it did not
run a product build. Complete tool output is in implementer0's conversation;
there are no separate raw log artifacts. The final script syntax check was
repeated after its last assertion changes. Real-browser evidence follows below.

## Focused browser command and outcome

Prepared command for the existing test harness, with Nix retaining matching
Node, Playwright and browser closures for its duration:

```sh
nix develop --impure --expr 'let f = builtins.getFlake "/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-chat-image-display/dev-workspace"; p = import f.inputs.nixpkgs { system = "x86_64-linux"; }; in p.mkShell { inputsFrom = [ f.devShells.x86_64-linux.default ]; packages = [ p.playwright-test p.playwright-driver.browsers ]; NODE_PATH = "${p.playwright-test}/lib/node_modules"; PLAYWRIGHT_BROWSERS_PATH = "${p.playwright-driver.browsers}"; PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = "true"; }' --command env DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/2026-12-10-chat-image-display-absent-providers.json PORTAL_BROWSER_TEST=1 go -C portal test -mod=readonly ./internal/web -run '^TestQuestionBrowser$/^chat_images_browser_test.cjs$' -count=1 -v
```

Canonical cwd is the feature worktree above. Pinned environment evaluation:

- NODE_PATH: `/nix/store/fg778x0631ld4xd8fim2kbvxll5715xp-playwright-test-1.59.1/lib/node_modules`
- PLAYWRIGHT_BROWSERS_PATH: `/nix/store/f0rap655j6wmqbfvqdw445kwcxkxwf7n-playwright-browsers`

Both paths presently exist. The command expression derives them from this
flake's pinned nixpkgs and holds them live; it does not rely on an unrooted path
remaining present after this handoff. The lead reports native monitor `97a429b50ee34dc49988a1c9ee67ac66` passed on
exact head `84b06b28c6d6ed202825a3c29eab4009ecd7c5fd`: exit 0, elapsed 51.3s,
source command executed once, tool session `39209` ended and all work joined.
`TestQuestionBrowser/chat_images_browser_test.cjs` passed in Chromium and
Firefox, including all preview/dialog/keyboard/focus/raw-tab/byte-equal
download/link/rerender/member assertions; Go package time was 22.960s.
No fix or repeat is needed. CI and live deployment remain separate evidence.

## Documentation placement and limits

Topic → reader/class → home → evidence:

- Image interaction → portal users/feature behavior → self-describing image
  controls → accepted design and source; no new maintained product page needed.
- Image URLs/security → portal maintainers/reference → existing
  `docs/workspace-portal.md` file/sanitization guidance → routes/CSP unchanged.
- Exact revisions/checks/results → lead/reviewer/session evidence →
  this packet and lead-owned state → command results above.

No product-documentation expansion is useful for this small UI. The lead directly
settled the control labels, including `Expand image: <alt text>` for nonempty
alt text. Screenshot
content was not used in source/fixtures. The trust boundary remains remote
clients untrusted, local host operator trusted. Browser geometry and download
assertions passed in the monitored run above.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-chat-image-display/

## Initial publication and CI

Fresh `git fetch origin` / `git ls-remote origin` confirmed the unchanged target
`eee5aab473ed08c86a7e6e27d9556b85da5ca816` and feature equality with final head
`84b06b28c6d6ed202825a3c29eab4009ecd7c5fd`. Published over the canonical SSH remote
with `git push -u origin 2026-12-10-chat-image-display`. Worktree is clean.

GitHub Check workflow `354263807`, run `48663228847`, attempt `1`, exact head
`84b06b28c6d6ed202825a3c29eab4009ecd7c5fd`, failed its Essential application contracts job (`149569403497`);
Session creation smoke (`149569402999`) passed on that exact head. Failure diagnosis
and correction follow below:
https://github.com/aither64/dev-workspace/actions/runs/48663228847

The initial CI outcome is preserved below; the focused browser monitor passed. No CI wait,
merge, deployment or lifecycle operation was performed by this package.

## CI fixture correction and current head

The exact attempt-1 failed-job log was downloaded to
`/tmp/2026-12-10-chat-image-display-ci-48663228847-attempt1/essential-contracts.log`
for diagnosis, then removed after the correction passed CI. The compact cause
and source location are preserved here. The run lists no artifacts. Lines
26167–26172 identify the only failing test,
`TestComposerHandoffRetainsOriginalIntent`: `ReferenceError: resetImageViewer is
not defined`, in the isolated extracted `renderThread` prefix at
`composer_handoff_contract_test.cjs:449`.

The fixture's Node VM supplies UI collaborators such as `resetMode` but omitted
the new viewer-reset callback. Production defines the callback before use. This
was a feature-induced fixture dependency omission, not a runtime or runner defect.
The necessary correction adds one no-op callback to that existing VM; it changes
no composer assertion, production asset, browser fixture or dependency graph.

Old base/head:
`eee5aab473ed08c86a7e6e27d9556b85da5ca816..84b06b28c6d6ed202825a3c29eab4009ecd7c5fd`.
New base/head:
`eee5aab473ed08c86a7e6e27d9556b85da5ca816..c360567db432eb33fc7633094ec1f0e0489f7039`.
The published unmerged feature commit was amended into one logical final commit.
The old-to-new diff is only `composer_handoff_contract_test.cjs`, +1/-1.
No obsolete commit remains in the feature series; **no migrations**.

Passed after the correction:

```sh
nix develop --command node --check portal/internal/web/composer_handoff_contract_test.cjs
nix develop --command env DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/2026-12-10-chat-image-display-absent-providers.json go -C portal test -mod=readonly ./internal/web -run '^(TestComposerHandoffRetainsOriginalIntent|TestShippedBrowserClientMatchesSessionAPI|TestBrowserClientShipsMessageAndLifecycleInteractions|TestBrowserAssetVersionsForRetryAndQuestionUI)$' -count=1
git diff --check
```

Go package result: passed, 2.310s. The lead accepted this direct fixture correction;
no full design/review or browser repeat is needed. The passing Chromium/Firefox
monitor and remote smoke remain attributed to `84b06b28` and are reusable only
within their unchanged production/browser/dependency scope. They do not make
current-head CI green.

Fresh fetch before corrected publication confirmed remote master is still
`eee5aab473ed08c86a7e6e27d9556b85da5ca816`, and remote feature still pointed to
`84b06b28c6d6ed202825a3c29eab4009ecd7c5fd`. No rebase or baseline migration was
needed. Corrected publication uses that exact old feature head as the expected
remote lease. The push succeeded; fresh SSH `ls-remote` proves feature head
`c360567db432eb33fc7633094ec1f0e0489f7039` and master head
`eee5aab473ed08c86a7e6e27d9556b85da5ca816`. The worktree is clean.

New Check workflow `354263807`, run `48665706978`, attempt `1`, exact head
`c360567db432eb33fc7633094ec1f0e0489f7039`, was in progress at the read:
https://github.com/aither64/dev-workspace/actions/runs/48665706978

This is a new push-triggered run after the diagnosed fix, not a blind rerun of
the failed old attempt. Lead owns its runtime observation. No merge, deployment
or lifecycle operation was performed.

## Final CI acceptance and retention

Lead runtime-ci observer `129f19728a514a819b0f326f4fffe0ae` reported success for
Check run `48665706978`, attempt `1`, exact final head
`c360567db432eb33fc7633094ec1f0e0489f7039`. The lead accepted all package work.
No merge, deployment or session lifecycle action is authorized.

The diagnosis log's owning download command and all package-owned commands were
joined. No package consumer or unfinished command remains; an accessible
user-process descriptor/cwd scan found no consumers. After verifying the exact
regular log and sole-file directory belonged to this package/user, removed only
the 12,948,929-byte raw log and empty directory. Both paths are absent. Compact
root cause, exact old/new provenance and remote CI references remain above.
Source is unchanged and clean at the accepted final head.
