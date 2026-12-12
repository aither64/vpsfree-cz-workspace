# Verification evidence

Quick checks passed under /root/quick_checks (fresh gpt-6-luna/low) in 27 seconds.
They used the repository Nix environment, gofmt listing, browser fixture syntax,
and focused Go web regressions with an absent test provider catalog.
See quick-checks.log/status. Runtime tree is unchanged by the later commit split.

Independent final review: no findings, all four lanes, /root/final_review
(gpt-6-astra/xhigh). See review.md for exact ranges and no-migrations conclusion.

GitHub Actions run 38916328825 succeeded for runtime
2bc904fdc601803ccb45c1048ac74a98e181b172. The fast job evaluated checks and built
the package and focused checks; the feature-branch host VM job was skipped by
workflow policy. https://github.com/aither64/dev-workspace/actions/runs/38916328825

Deployment contract passed: workspace and configuration both select runtime
2bc904fdc601803ccb45c1048ac74a98e181b172. Configuration normal Overcommit hooks
passed, including Nixfmt. git diff --check passed.

The pre-deployment live parser probe reproduced HTTP 400 unknown session request
field with browserNotificationsEnabled=true and an intentionally invalid ID.
No preparation or session was created. See live-before.json.

The local composed package and deployment-contract checks passed under
/root/build_browser_checks (fresh gpt-6-luna/low). Package output:
/nix/store/cb37xvqwlsvlps3916sbqqpbfvc9yr7n-dev-workspace-0.2.0.
The first aitherdev command stopped at an interactive confirmation before its
build. The documented confctl build --yes option passed for the exact reviewed
configuration commit, building generation 2026-10-16--16-45-42. No local kernel
build occurred. Host/browser continuation used the monitor skill's visible parent
fallback when a fresh watcher was unavailable. Successful package checks were
not rerun. See package-build.log/status and aitherdev-build.log/status.

The broader creation_browser fixture failed on its pre-existing empty-model
expectation (line 140): the current shipped client selects the managed team's
model/effort. app.js has identical blob 7449b48592ac5f534ca9f1428883234865ddf4f0
at both origin/master and the final runtime head. No product code or model-policy
change was made to accommodate it. Preserve creation-browser-baseline-fixture-
failure.log/status as evidence of that unrelated suite limitation.

A focused acceptance fixture reuses the shipped local fixture server, updated
recovery markup and actual browser assets/styles, with a notification checkbox
matching the actual form. It passed in Chromium using the exact pinned provider:
notification true/false serialization; stale and lost-response recovery; raw
prompt copying; visible icon and accessible success/failure feedback; 1280px and
375px spacing with no horizontal page overflow; no-opener separate requests and
preserved original draft. See saved-request-browser.cjs and creation-browser.log/
status. The parent inspected saved-request-stale-{1280,375}.png: the icon remains
beside the text and the row has vertical margins. Screenshots contain synthetic
text only. This targeted browser acceptance passed; the unrelated broad fixture
limitation above remains recorded rather than presented as a passing full suite.
