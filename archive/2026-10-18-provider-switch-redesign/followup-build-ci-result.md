# Follow-up preparation and CI observation

Observed on 2026-10-18 (Europe/Amsterdam). No operation was relaunched.

| Check | Exact identity | Result | Times |
|---|---|---|---|
| System preparation | configuration `8814097470cfb1726067329be63465c250490ec7`; runtime `5ad31fb187891130d31dea77ae5b481b757af263`; output `followup-system-prepared.json` | exit 0; prepared artifact recorded | started output files at 20:12:35.472 +0200; exit/prepared output at 20:15:00.444 / 20:15:00.436 +0200 |
| Profile preparation | profile workspace `d8ca2ecf85be3d1db10468163f66f6e386ea4b9b`; runtime `5ad31fb187891130d31dea77ae5b481b757af263`; output `followup-profile-prepared.json` | exit 2; failed | started output files at 20:12:32.986 +0200; log/exit at 20:13:42.211 / 20:13:42.230 +0200 |
| GitHub Actions CI | `aither64/dev-workspace`, run `39152850104`, head `5ad31fb187891130d31dea77ae5b481b757af263` | completed, conclusion `failure`; fast and archive jobs failed, host skipped | created/started 18:09:19Z; final update 18:10:51Z (2026-10-18) |

## Evidence files

- `followup-system-prepare.exit`, `followup-system-prepare.log`, `followup-system-prepared.json`
- `followup-profile-prepare.exit`, `followup-profile-prepare.log`, `followup-profile-prepared.json`
- `followup-ci.json`, `followup-ci.log`, `followup-ci-failure.log`

## Bounded failure excerpts

- Profile preparation log begins: `error: command failed: nix build --no-link --print-out-paths /home/aither/.local/state/dev-workspaces/coordination/sources/d8ca2ecf85be3d1db10468163f66f6e386ea4b9b/checkout`.
- CI run `39152850104`: job `fast`, step `Build package and focused checks`, failed; job `archive`, step `Packaged browser archive, recovery and revival`, failed. Full output is retained in `followup-ci-failure.log`.

System preparation elapsed about 2m25s from first output-file timestamp to terminal output. Profile preparation elapsed about 1m09s. CI had completed before observation; watcher elapsed time to capture its evidence was about 4s. No operation remains running.
