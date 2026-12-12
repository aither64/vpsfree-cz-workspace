# HTTP activation observation 2

- Outcome: observer exited with status 0 and wrote `parent action required: original worker exited` at `2026-10-18T21:12:59.982761+00:00`.
- Command: `python3 work/2026-10-18-provider-switch-redesign/http-observe-activation.py`.
- Reservation: `reservation8e7c4402`.
- System job `50494179-bc25-4192-8cc8-a7172857e527`, attempt `eb3b932b-14c6-4fc0-8455-1bcd47d7e972`: `succeeded`; result outcome `applied`, phase `machine_intent`, error `null`. Observed machine identity `sha256:93446e8a789efec56f6d891a71403503f7cb3fc87368af49da5872779889fcf7`; running system and system profile both `/nix/store/lg6pjp0kp9lj1l1l2pg33zw73rmrdnkw9d-nixos-system-aitherdev-26.05.20261015.26f4107`.
- Profile job `af8f7f7d-36af-4dc2-80d7-9a0f37cf3b8a`, attempt `8a493dbc-5bde-4c08-b615-a0461d3e4efc`: last job state `running`, result `null`. At the observer's terminal check, worker `workspace-operation-8a493dbc-5bde-4c08-b615-a0461d3e4efc.service` was `ActiveState=active`, `SubState=exited`, `MainPID=0`, `Result=success`, `ExecMainStatus=0`.
- Expected identities recorded by parent: system `/nix/store/lg6pjp0kp9lj1l2pg33zw73rmrdnkw9d-nixos-system-aitherdev-26.05.20261015.26f4107`; profile `/nix/store/a5dcgj4hxcf6q87agjnpp20ls9jn004d-dev-workspace-0.2.0`; runtime `5c799c1783db2904300d2596de23deda96e5d7ef`; workspace `905c2fcca7d539074d576b4c00ff6df1e682c0b2`; configuration `95a8b88d383c177fc65bf67d51c901a69c0b2847`.
- Still-running operation in the observer's last job snapshot: profile activation job above. System job was succeeded.
- Evidence: `http-activation-2-observe.log` (full compact output and exit status), `http-activation-2-status.json`, `http-activation-2-result.json`, `http-activation-jobs.json`, and `http-activation-expected.json` in this initiative directory.
