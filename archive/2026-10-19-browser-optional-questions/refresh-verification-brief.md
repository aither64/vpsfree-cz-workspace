# Changed-baseline verification

Use a fresh verification_watcher utility after refresh-review completes without
unresolved Blocking/Important findings. The feature patch remains equivalent;
codex-web641907fb is unchanged and its completed full flake/CI evidence remains
applicable to that exact source. Do not repeat those provider checks.

Runtime1afca4aba648ff2517b9de31a940767ca198cf85 includes three newly integrated
coordination commits. It overlaps the portal server/browser files at baseline,
so rerun the actual-template optional-question Chromium flow once, then observe
the exact automatically triggered runtime CI. Configurationde66fb5b and
workspace7f2eb097 select that source. Keep heads fixed during observation.

The browser command is the previously successful harness with the same pinned
Playwright paths from browser-environment.json, narrowed to
`^TestQuestionBrowser/optional_questions_browser_test.cjs$`. Use runtime's Nix
Go/GCC/Node environment, PORTAL_BROWSER_TEST=1, and retain raw log/exit receipt.
No new test code or retry is authorized. Report a failing check promptly for
lead diagnosis; do not treat silence as failure or cancel active current-head CI.

The lead separately launches coordinator system/profile preparation, in order,
through configuration's Nix shell. It owns the preparation driver and request
IDs; the utility may observe independent logs and terminal exit files but must
not start/resume mutations. Preparation builds exact new artifacts outside
execution claims and includes native Codex0.163.0 compatibility validation.
Do not separately rebuild an identical package output just to repeat coverage.

Before submitting successor jobs, require successful browser/CI/preparation
receipts and the independent refreshed review. Preserve system-to-profile
ordering and the existing held reservation. Only the lead approves refreshed
snapshots under the already recorded actual deployment direction. New snapshots
and evidence must remain immutable after preparation. No master integration,
reboot, release, roster changes or session closure is authorized.
