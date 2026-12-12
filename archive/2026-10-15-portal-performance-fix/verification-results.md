# Verification results before deployment

- Provider full CI 38811829533 passed at 523865195522ad6f4804613e6f54823ddf447924.
- Runtime full fast CI 38812023592 passed at 12291233aaf2cd532f7bc6ab99999d8955581f64.
- Provider focused race checks passed (provider-race.log/status), covering
  catalog-independent history/activity concurrency and background fork proof.
- Runtime focused Go tests passed against the actual published module.
- Real Chromium and Firefox presentation, team activity and paging fixtures
  passed (browser-remediated.log/status, 101 seconds).
- The selected native Codex generated schema accepts the full provider protocol
  corpus and the current-turn item-anchor request. Native binary SHA is in
  native-binary.sha256. Native Codex version remains unchanged.
- Matching composed workspace/configuration lock contract passed at 12291233.
- Composed workspace package build passed (composed-package.log/status),
  including aggregate Ruby/session/coordinator checks and full Go suite.
- No activation claimed.

Browser setup initially stopped before tests because its parser expected
export NODE_PATH=... while the Nix wrapper assigned then exported the variable.
The corrected invocation used the wrapper's actual immutable module/browser
paths. This was fixture setup, with no product code failure.

Independent report review.md and narrow-fix reconciliation review-remediation.md
cover the final deliverable. Live CPU/latency/transport acceptance remains
outstanding and will run under the owning machine reservation after deployment.
