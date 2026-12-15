# A: final published-head ordinary CI passed

[Main workflow48950988174/attempt1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48950988174/attempts/1), workflow162100852 (`.github/workflows/ci.yml`), **PASS** on published `454e37c4ba0f233dd7cf3f637eafbb7d9a259d28`, tree `52d198a7df038d24363075524c3aa526b6fdf1ad`. This consumes the existing terminal run; no tests or CI action were launched by the reader.

Build job150557898004 passed on runner3/10916,08:12:32–08:30:08UTC. All normal guest/module, persistence, disk reuse, builtin/external ZFS parity, toplevel, binary-cache copy and profile steps succeeded. Native job150562978532 passed on the same runner,08:30:18–10:12:51UTC. Run-tests took1h42m21s, including preparation; runtime was3766.2s. The API run concluded success at10:12:52UTC.

## Exact selection and result

The native log binds the exact source/tree and dispatched ordinary inputs: suite/tag `ci`, empty pattern (`<whole suite>`), empty `VPSADMINOS_CONFIG`, `prebuild=true`, `stop_on_failure=false`, jobs auto and normal cost-random order. Preparation completed107 configurations. Its299 unique script identifiers exactly equal the retained incident selection;107 unique parent names each have a terminal successful result. Terminal aggregate: **299 scripts of107 tests completed;107 tests successful; zero unexpected terminal results**.

This means the existing suite contract passed. It does not mean every script is an unconditional success:230 explicit script results succeeded, `incus/arch#latest` failed as declared by its upstream-compatibility `expectFailure` contract, and68 singleton scripts are accounted for by their successful parents. The driver/rspec retry self-test intentionally fails first, retries its declared second attempt and succeeds. Source-backed dispositions and raw lines are retained; neither is an unexplained exception.

Previously affected cases passed:

| Case | Terminal parent duration | Specific evidence |
| --- | ---: | --- |
| system/install |833.11s|Install example3/8 passed in528.52s; all later examples and parent passed.|
| system/install-zfs |888.84s|Install example3/9 passed in572.22s; all later examples and parent passed.|
| osctld/resilience |1284.36s|Pooled cleanup example9/9 passed in809.9s at09:31:00UTC.|
| dist-config/start-stop |1292.96s|Former Gentoo openrc/musl-systemd scripts passed in95.02s/46.51s.|
| dist-config/netif-routed |1614.18s|Terminal parent passed.|
| osctl/nfs-cancellation |3766.17s|All66 examples and terminal parent passed.|
| kernel/loadavg |1494.57s|Terminal parent passed.|
| osctl/ct-transient-failures v1/v2 |384.68s/390.78s|Both terminal parents passed.|
| Docker AlmaLinux/Debian/Ubuntu |1159.5s/299.53s/871.52s|All three terminal parents passed.|
| kernel/tracing-tools |240.76s|All9 examples passed; selected BCC example6 passed in84.51s.|

No EDQUOT or EPIPE appears in this native job log. Earlier cancelled-ddc failures remain preserved as historical incident evidence; this is a fresh successful result at the actual final published head.

## Normal cleanup and limits

Evaluate-test-results and summarise-test-logs both succeeded. Full log upload was intentionally skipped: this was a successful unfiltered ordinary run, so the existing upload condition was false; artifact metadata correctly reports zero artifacts. The authenticated637653-byte native job log remains saved locally.

The normal cleanup action passed its exact-attempt live-QEMU/virtiofs conflict guard and logged **“Removed test-runner state directory: /ci/os-test-runner-109335108-48950988174-1”** at10:12:45.0724423UTC. Its action concluded success. This is positive ordinary cleanup evidence for the exact attempt. No additional runner SSH, open-file or quota audit was required or performed. Runner1's historical quota cause/health remains separately unresolved; its abandoned helpers were already terminated and its failed state intentionally retained. That does not change this runner3 result.

Raw evidence: final OS checkout, ignored `.gems/a-refresh-20261210/main-454e-48950988174-1/`.

| Receipt | Bytes | SHA256 |
| --- | ---: | --- |
| native-job-log.stdout |637653|5a671608acfc7230a33b004bde34801ce2cab7b33287e1a5fad586f3624b56ae|
| terminal-consumption.json |19381|bbc57403532d4dae6b255cedafde01414b85ef206ed2ea6bf3f12504e75e4496|
| selected-and-completed.json |111861|d2d0763b7abe9dabf72c7472487ffc268ad84ffe32c3cb4cf234fbbe9a4d565e|
| run-attempt.stdout |12931|381fc7b691cc09f1983b9bb24dfe8c2cd5b3c198bed05192ac29bbdbfe36a70c|
| jobs.stdout |6704|1f75426b08dc545bfd3f07e93e83c14e65454100523d3ff823c176856555a64c|

All four API/log captures succeeded; their stdout/stderr/status hashes were verified. The consumption also binds exact cleanup/executor and expected-failure source hashes, complete parent/script accounting, affected results, nine tracing examples and raw line references. No source, ref, root, runner or CI mutation occurred. This closes the assigned current-head ordinary CI gate; lead owns state/merge readiness. No default integration, deployment or qualification outside the executed evidence is claimed.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
