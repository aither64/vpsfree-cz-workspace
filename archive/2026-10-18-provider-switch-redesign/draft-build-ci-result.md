# Draft build and CI observation

Observed on 2026-10-18. This is status evidence only; acceptance and activation remain with the parent.

| Operation | Source / revision | Command or identity | Result | Elapsed / completion |
| --- | --- | --- | --- | --- |
| System preparation | `config58465d2e68e46709e7223468b7f96a6326e06a34`; selected runtime `f500440a4ad79dc360ddc4f5840908ce3cf9bb18` | Existing coordinator preparation; observed `draft-system-prepare.exit`, `.log`, and `draft-system-prepared.json` | **Failed, exit 3**; snapshot is empty (0 bytes). Log: `error: configuration source lacks its current remote baseline`. | Completed by 2026-10-18 20:19:42 UTC (observed). Preparation start time unavailable. |
| Profile preparation | `workspaceeb32c04604f95b25ad60928b0461e236f56464c7`; selected runtime `f500440a4ad79dc360ddc4f5840908ce3cf9bb18` | Existing coordinator preparation; observed `draft-profile-prepare.exit`, `.log`, and `draft-profile-prepared.json` | **Passed, exit 0**; 1,173-byte snapshot records workspace revision `eb32c04604f95b25ad60928b0461e236f56464c7` and runtime revision `f500440a4ad79dc360ddc4f5840908ce3cf9bb18`. Log excerpt: `Codex App Server protocol contract is compatible`; `local semantic observation protocol contract passed`; `compatible Codex: 0.163.0`. | Completed by 2026-10-18 20:25:49 UTC (observed). Preparation start time unavailable. |
| GitHub Actions | `aither64/dev-workspace`, head `f500440a4ad79dc360ddc4f5840908ce3cf9bb18` | Existing run `39162505259`; watched with `gh run watch 39162505259 --repo aither64/dev-workspace --exit-status` | **Passed, conclusion success.** `fast` and `archive` succeeded; `host` skipped. | Created 20:15:51 UTC; completed 20:25:37 UTC; elapsed 9m46s. Watch began 20:19:42 UTC and returned at 20:25:42 UTC. |

CI evidence: `draft-ci.json` (complete run/jobs JSON) and `draft-ci.log` (full logs, 1,554,952 bytes). No failure logs were needed. Preparation evidence remains in `draft-system-prepare.{exit,log}`, `draft-system-prepared.json`, `draft-profile-prepare.{exit,log}`, and `draft-profile-prepared.json`. The browser check and native proof were already completed separately and were not rerun.
