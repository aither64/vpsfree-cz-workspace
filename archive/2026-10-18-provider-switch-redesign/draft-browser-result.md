# Browser regression result

- Outcome: passed (exit 0).
- Revision: `f500440a4ad79dc360ddc4f5840908ce3cf9bb18`.
- Command: `PORTAL_BROWSER_TEST=1 NODE_PATH=/nix/store/5cwkzbaxg65vbbnjvz05w8jm9m9kbam7-playwright-test-1.61.1/lib/node_modules PLAYWRIGHT_BROWSERS_PATH=/nix/store/bcf8w1529mgspizwjsp3iwvaq26plrgj-playwright-browsers go -C portal test -mod=readonly ./internal/web -run '^TestNewSessionSettingsBrowser$' -v -count=1`.
- Elapsed: 13s.
- Artifacts: `draft-browser.log`; `draft-browser.exit`.
- Excerpt: `Concrete creation settings, drafts and recovery passed`; `--- PASS: TestNewSessionSettingsBrowser`.
