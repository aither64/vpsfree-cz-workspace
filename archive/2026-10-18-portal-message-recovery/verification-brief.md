# Authorized verification batch

Scope: source 7ec8bf528e0030c9df3a43d8aed19d5e1ada3474 and matching
workspace/configuration branches listed in branch-inventory.json. Launch only
after mandatory review findings have been resolved.

1. From dev-workspace Nix shell, isolate DEV_WORKSPACES_CODEX_PROVIDERS to a
missing path below an owned disposable directory and run portal Go suite.
2. Run the focused recovery_display_browser_test.cjs subtest in
TestQuestionBrowser with PORTAL_BROWSER_TEST=1 and matching Nix Playwright
1.59.1 module/browsers. Keep complete output and exact exit status.
3. Build dev-workspace package and the composed workspace default package,
then build aitherdev from the exact configuration commit in its Nix shell.
4. Observe current source CI only. Superseded CI cancellation was denied by
the API token; do not retry or cancel another branch/current-head run.

Each long operation uses a fresh Luna/low watcher from installed site policy.
Watchers own only checks and observation, never deployment/approval/integration.
Preserve logs and results under this initiative. Unexpected local kernel
builds must be stopped and escalated; no kernel change is intended.
