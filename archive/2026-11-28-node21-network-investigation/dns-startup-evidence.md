# D1: DNS startup discrimination

2026-11-28, implementer0. Bounded source-only investigation at exact reviewed
vpsadmin head `b503001cb21929ac141d5e24611d8bf04bfc5c6c`.
Session/environment identity and saved workspace_write access verified.
No project/index/hooks/package/environment writes, VM controller access,
VM rerun or production access. Only this session evidence file is written.

## Result

**The actual DNS startup failure is not proven by retained evidence.** The
existing fixture exposes startup to a ten-second transaction watchdog before
its control socket can exist. That is a concrete fixture hazard, not proof
that this DNS process was killed by it, crashed for another reason, or hit
systemd's start limit. No production patch is justified without the DNS unit's
startup journal.

Mailer cases5–10 passed and DNS cases11–15 later failed their readiness loops;
this is an independent DNS prerequisite failure, not a blanket mailer cascade.
The new SQL-gated AMQP feature cases passed; their production thresholds and
ack/replay behavior should remain unchanged.

## Exact input and retained failure

- State: `/tmp/node21-i2-vm-b503001cb/os-test-admin__nodectld-minimal-watchdog-7cec6e1c`.
- Config: `/nix/store/vnpgdz8ghb32pglp0gzgx97apdcizyqw-os-test-admin-nodectld-minimal-watchdog.json`.
  SHA256 verified: `2b48b1247812bb377692e1b2748235c9b9fecc5d1a74956c8503d20b049b0593`.
- Derivation: `/nix/store/y6cqviymmzfs90pvz8dnm9ps9x47zqcm-os-test-admin-nodectld-minimal-watchdog.json.drv`.
  Test script SHA256 supplied by lead:
  `1da74889e2ece4e672e32884ceebca3e0324c935c012e04cb13f2a72187f024a`.
- DNS system: `/nix/store/vy6iaf4w1qrka0k515gi1w4zdrh9w4q6-nixos-system-vpsadmin-dns1-26.05pre-git`.
- Exact fixture: `/nix/store/7y6gw7nd4xkajhc1xqpifn9f0axqax8g-nodectld-watchdog-fixture.rb`.
- `dns-shell.log`: BIND active at20:56:41+0100; first selected
  `timeout 5 nodectl status` at21:04:17+0100 (20:04:17UTC) returns:

  ```text
  Error occured: No such file or directory - connect(2) for /run/nodectl/nodectld.sock
  Are you sure that nodectld is running and configured properly?
  Command error: Cannot connect to nodectld
  ```

  Repeated socket absence establishes lack of control readiness, not its cause.
  A boot-console systemd Started message only establishes a Type=simple process
  launch, not completion of application initialization. Existing captures contain
  no DNS nodectld startup journal/exception. No additional log polling was done.

## Source discriminator

At b503001cb:

- `nodectld/lib/nodectld/cli.rb:101` forks and calls run_daemon; lines130–132
  start the watchdog using monotonic daemon_started_at immediately after fork.
- `cli.rb:173–182`: run_daemon calls CFG.load_db_settings before Daemon.new/init.
- `libnodectld/lib/nodectld/config.rb:369–371`: load_db_settings performs an RPC
  get_node_config; this requires backend readiness before the control socket.
- `libnodectld/lib/nodectld/daemon.rb:48–63`: construction includes
  NodeBunny.connect. `daemon.rb:83–86` starts RemoteControl only later in init.
- `cli.rb:222–249`: missing/unavailable status leaves last_check nil, then
  unchanged TransactionWatchdog.observe ages from daemon_started_at and can
  choose the normal transaction restart path. It is independent of the new
  AMQP/SQL gate.
- `transaction_watchdog.rb:3–6,16–25,43–47`: normal restart threshold900s;
  nil last_check preserves startup age. The exact fixture globally replaces
  WARN_AFTER6, DEBUG_AFTER8, RESTART_AFTER10, WARNING_INTERVAL2, and wrapper
  cadence/deadline1s from boot. Its source is not merely a per-injected-fault
  acceleration.
- Base07b9fca3→b503001cb diff is empty for TransactionWatchdog and DNS machine/
  test configuration prerequisites. This is no new production-policy change.

Immutable DNS unit
`/nix/store/xi2h06fmjr9r2p6xsy4xs14h7511bbq5-unit-vpsadmin-nodectld.service/vpsadmin-nodectld.service`
uses Type=simple, Restart=always, RestartSec=5, StartLimitBurst4/30s and the
fixture ExecStart. These settings permit restart/start-limit effects but do
not prove their occurrence. A ten-second watchdog cycle alone does not prove
four starts inside30s; actual exit/restart timestamps are required.

A tiny pure-policy probe completed before the lead's stopping clarification:
exact b503 TransactionWatchdog blob evaluated by the Ruby binary in the immutable
fixture shebang, with no Bundler, shared DB, environment install or file writes.
Production missing status at10s: restart=false. With the exact fixture constants,
missing status at9.999s: false; at10s: true. Exit0, ~0.003s. This confirms the
source rule only and supplies no extra DNS causal evidence. No further test
is needed to repeat that rule.

## Smallest next discriminator / proposed boundary

During the next lead-authorized targeted VM check, capture immediately on the
**first DNS readiness failure**, before repeating180s waits:

```sh
systemctl show vpsadmin-nodectld.service -p ActiveState -p SubState -p Result -p MainPID -p ExecMainCode -p ExecMainStatus -p NRestarts
journalctl -b -u vpsadmin-nodectld.service --no-pager -o short-monotonic
ls -ld /run/nodectl
```

This distinguishes wrapper watchdog termination, constructor/RPC exceptions,
initial backend waits, service setup failure and start-limit exhaustion. If the
journal ends in backend connection waits, correlate the already captured service
setup timestamps. Preserve full journal in the raw run log; do not print config
credentials. This is a diagnostic proposal, not a request to rerun or alter a VM.

I2 already owns fixture timing/diagnostics. The smallest candidate correction is
there: retain normal startup deadlines until readiness, then accelerate only the
injected watchdog condition being asserted. It needs the next diagnostic/check
plan; changing DNS production constructors or the900s policy is unjustified.
No project patch is proposed by D1 without that missing discriminator.

Read commands used: `git show b503001cb:<named source>`, bounded `sed`/`rg` on
those files and retained dns-shell/console logs, `cat` of the exact fixture/unit,
`sha256sum` of config, and the pure policy probe above. No expense beyond local
reads and that probe. D1 source role stops here; resume only for a concrete new
journal or compatibility gap. I2 owns the next fixture edit/check.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/).
