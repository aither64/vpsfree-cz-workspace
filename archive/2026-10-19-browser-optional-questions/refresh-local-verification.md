# Refreshed local verification

Exact sources: codex-web641907fb, runtime1afca4aba648ff2517b9de31a940767ca198cf85,
workspace7f2eb0972589fa45cc6ae5a6fc15f4d17d2bd6d0 and
configurationde66fb5b21b384f7b4d83206439af239f5eae4b2. final-inventory.json and
PROJECT-refresh.diff preserve the complete ranges. refresh-review.md records
independent affected-lane review with no findings, including consolidated history,
unchanged optional-question patch, cumulative baseline coverage and no migrations.

Git range-diff verifies runtime987a01b to1afca4ab is patch-equivalent. Four focused
portal browser/message-limit contracts passed through runtime's Nix development
shell (1.443s). Matching workspace/configuration deployment contract passed at
1afca4ab. Semantic lock checks preserve node names/input relationships and all
unrelated nodes; only runtime and codex-web nodes change from current defaults.
Configuration's declared Overcommit hooks passed for its generated pin commit.

Fresh post-review actual-template optional-question Chromium test passed at that
exact runtime head. Utility /root/refresh_verification owns its command/result:
refresh-browser.log and refresh-browser.exit (0). The harness reports inline,
pinning, dismissal, draft recovery, retry, completion and mobile passed in5.109s.
It uses the pinned Playwright environment from browser-environment.json.

Codex-web's exact source and dependencies did not change; its earlier complete
flake/CI evidence remains retained. No claim is made that old runtime derivations
verify this new baseline. Current-head CI39329073959 is observed separately and
must pass before job submission. Exact system/profile preparation includes fresh
artifact builds and native Codex0.163.0 validation; those receipts are separate
and must pass before submission. This immutable local-check record is preparation
evidence, not a claim that pending CI or preparation has already passed.
