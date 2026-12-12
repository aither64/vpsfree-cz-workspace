# HTTP integration and equivalent profile preparation monitor

## Integration driver

- Invocation exit: **75** (terminal). Run: `d3da9ea5-cf87-49f3-82cc-a3d69d60c867`.
- Stderr says: `error: integration driver is already running` after two `merging` progress lines. See `http-integration.log`; stdout artifact `http-integration-result.json` is empty.
- The final read-only status snapshot is `http-integration-observed-status.json`. It reports phase `merging`, outcome `null`, and all four merge jobs in `waiting_approval`:
  - `codex-web`: `0262d24f-51ab-4e8f-be71-8350b6e5db4a`
  - `dev-workspace`: `61f99953-e41e-45c0-ad89-79bcbfb2da1e`
  - `vpsfree-cz-configuration`: `93983003-dfdc-43e2-b8c0-a3c2d46f24db`
  - `workspace`: `d3c14947-7967-48ba-9d49-37dbbb6c7032`
- Status-reported heads remain `codex-web=c064ce09cfcea8d8af6bf676635a53cd823f772c`, `dev-workspace=5c799c1783db2904300d2596de23deda96e5d7ef`, `vpsfree-cz-configuration=95a8b88d383c177fc65bf67d51c901a69c0b2847`, `workspace=bfdb72d78e188a8659bee7fd4f55b5256d2243a2`. These are the journal's reported heads; no completed final integration heads were observed.
- At the final process check, no matching local integration or preparation command remained. The journal itself is still nonterminal. Observation span from first captured integration log timestamp (23:26:59 +0200) to final check (23:31:26 +0200): about 4m27s.

## Equivalent profile candidate preparation

- Exit: **0** (terminal). See `http-equivalent-profile-prepare.log` and `http-equivalent-profile-prepared.json`.
- Candidate package: `/nix/store/kq91slynglsq95c0ca5rg0pmbahfr4py-dev-workspace-0.2.0`; prepared runtime package: `/nix/store/a5dcgj4hxcf6q87agjnpp20ls9jn004d-dev-workspace-0.2.0`.
- Reported coverage: workspace `bfdb72d78e188a8659bee7fd4f55b5256d2243a2`; codex-web `c064ce09cfcea8d8af6bf676635a53cd823f772c`; dev-workspace `5c799c1783db2904300d2596de23deda96e5d7ef`; vpsfree-dev-workspace `767dfd587e346168e1443e65ccdb67ce748f3fe3`.
- Preparation elapsed approximately 6m15s from its captured log creation at 23:25:11 +0200 to terminal observation at 23:31:26 +0200.

## Escalation state

The driver invocation exited nonzero with an “already running” message while the specified journal still reports four jobs waiting for approval and no outcome. No matching local command process was present at the final check. This report does not infer whether another driver remains active or whether any operation should be replayed.
