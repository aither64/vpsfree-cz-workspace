# HTTP browser regression

- Outcome: passed (exit 0)
- Revision: `5c799c1783db2904300d2596de23deda96e5d7ef`
- Elapsed: 16 seconds
- Command: `cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-18-provider-switch-redesign/dev-workspace && source /home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/followup-env.sh && PORTAL_BROWSER_TEST=1 NODE_PATH=/nix/store/5cwkzbaxg65vbbnjvz05w8jm9m9kbam7-playwright-test-1.61.1/lib/node_modules PLAYWRIGHT_BROWSERS_PATH=/nix/store/bcf8w1529mgspizwjsp3iwvaq26plrgj-playwright-browsers go -C portal test -mod=readonly ./internal/web -run '^TestNewSessionSettingsBrowser$' -v -count=1`
- Full log: `work/2026-10-18-provider-switch-redesign/http-browser.log`
- Exit status: `work/2026-10-18-provider-switch-redesign/http-browser.exit`
- Bounded result excerpt: `--- PASS: TestNewSessionSettingsBrowser (14.08s)`; `PASS`; package completed in 14.131s.
