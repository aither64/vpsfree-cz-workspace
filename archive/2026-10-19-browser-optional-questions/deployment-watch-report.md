# Deployment watch report

Result: incomplete; coordinator job remains running, and the exact original worker unit is retained active/exited with successful exit status.

- Status revision: 4274
- Machine activation: `97db0a42-d002-417c-8383-730a06892662`, attempt `9a41c4fc-2f7e-4a75-99f9-52c6e93749b7`, coordinator state `running`, job revision 5
- Original attempt unit fields: `LoadState=loaded; ActiveState=active; SubState=exited; FragmentPath=/run/user/1000/systemd/transient/workspace-operation-9a41c4fc-2f7e-4a75-99f9-52c6e93749b7.service; Result=success; ExecMainPID=2442788; ExecMainStatus=0`
- Profile activation: `65f8a575-1d81-4a71-bd42-ecbdb38dd5d9`, state `waiting_dependency`, reason `dependency_pending`
- Reservation: `90fb300f-69f5-41e4-a04a-7762125cd713`, state `held`
- System snapshot: `sha256:ed154424ee9341347083609148cec864bfe1009b52412ee82fc9f04ddf4da79f`; configuration `1c7bce32dbcbb5a32c6aaa304c7579ddeaa7853f`; runtime `987a01b164c8309ff80a8018ac62794ff4acf440`
- Profile snapshot: `sha256:a800976e10085c5e08f8a4db0b11fb04e6e19923e9a01d22ac89251410b80d4e`; coverage `workspace=61509b1944435b1e12f2ecd029630749521dc727, codex-web=641907fb3afa2977050fe61331f9a3411c091245, dev-workspace=987a01b164c8309ff80a8018ac62794ff4acf440, vpsfree-dev-workspace=767dfd587e346168e1443e65ccdb67ce748f3fe3`
- Phase/result files were not found under configured user state root. Owner status has no terminal result or action-required code.
- Still unresolved in coordinator: attempt `9a41c4fc-2f7e-4a75-99f9-52c6e93749b7`; profile activation waits on it. No cancellation authorized or taken.
- Evidence: `deployment-watch-status.json` (exact owner status output, revision 4274); original-attempt systemd fields above.

The earlier observation used a mistyped unit name and is superseded; it is not evidence about this attempt. The exact unit is exited, not a running worker. No reconciliation was performed.
