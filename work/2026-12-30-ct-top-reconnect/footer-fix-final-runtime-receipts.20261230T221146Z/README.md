# Final ct top readiness / publication packet

**Ready for lead acceptance and separately released feature publication.**
Actual final-head whole parent passed; no new tests/capture/VM/retry/cleanup were
performed during this downstream verification. No merge or deployment occurred.
This runtime update supersedes the *outstanding runtime/proposal* status in
`../footer-fix-review-packet.md`; its accepted source/history/review evidence and
all historical failures/monitor records remain unchanged and attributable.

## Settled final runtime result

- Exact service `f4a74326-0c68-4f34-a8da-dd1c66c59a47`, registry
  `2ddb18d1-20b5-40d2-825e-dc964ade92a0` revision73, invocation
  `c4a0b9f552aa44c08b2d3fa097ab4b9f`, ExecMainPID614370. Registered argv,
  canonical worktree cwd and `ct-top-vm-<UUID>` label match the single released
  launcher. Exclusive original log UID1000/mode0600; actual outer namespace1832
  and unchanged launcher0a85aadffa309191bf008699bb70908c00bc24642b733ee354a79d3cefc06803 hash PASS.
- Actual start **2026-12-30T21:52:42Z**, exit **22:03:14Z**. Loaded/active/exited,
  RemainAfterExit=yes, no Job, MainPID0, CLD_EXITED1/status0, Resultsuccess.
  The exact *prior registered cgroup* is absent, independently of empty current
  ControlGroup. Retained registry phase `running` is admission metadata, not
  evidence contradicting terminal unit state. See `terminal-unit.log`,
  `registered-services.json`, `checks.json`.
- Attempt `vm-osctld-restart.JuXcO7Ny`; actual runtime state
  `/tmp/cttop.f7wx1k0K/os-test-osctld__restart-b891f158`, accessed via verified
  same-UID PID1031190/start352045635/mnt1832 root. Observer remained3737;
  identity reverified around preservation. No namespace entry or disk mounting.
- **All8 examples passed; whole parent571.84s**, one script/attempt/job,
  unchanged900s driver timeout. Interactive51.91s, JSON25.24s; other lifecycle
  examples also passed. Final `test-result.txt` is `expected_success`.
  `attempt-driver.log`, `test-runner.log`, `test-result.txt` retain primary proof.
- Actual pre-VM gate passed **before** the sole parent: configSHA256
  `82ef3f1430eddd00c4886c241e247056154ad95e1b649996569cff8db6b676ab`, helperSHA256
  `e0b78367fb612537585ec056726140dcf815b9b4c748707d01fe97c620bbe1e0`;
  installed command `/nix/store/l4mfb419bivpcv5p38z1r37gqs1sxk8a-osctl-26.11.0/bin/osctl`
  and gem5ajbk3hfvscdrn5dsxgzmykdlgpx5s0l match all21 clean Git top Ruby files.
  Selected guest closure includes helper/client package/environment/gem.
- Both real host preflights passed in1832 with no blockers/unreadable processes;
  one4CPU/8192MiB guest, unchanged disk/shm/resource/daemon/JSON assertions and
  stable kernel yd8vr55…/6bbgx0f… retained. Exact23 config-build plan unchanged,
  no selected-kernel build. Clean runner3827ddd… and source lkg98d62… are the
  selected inputs, not the ignored-artifact local-path alternative.
  Actual store-source Git metadata remains truthfully null; external exact-HEAD
  byte/mode/zero-extras attestation supplies provenance, not fabricated metadata.

## Existing PTY evidence / assertion phases

Regular host `machine-shell.log` preserves **25 successful frame reads,
18 unique sequence/number frames** from the real guest PTY. Derived
`observed-pty-frames.jsonl` and `pty-phase-index.json` index these exact logged
outputs; they are not a new capture or reconstructed terminal output.

| Required phase | Existing frame sequence |
|---|---:|
| Initial compact confirmed row |3|
| Graceful stop retains `?` row / retry |5|
| Paused offline, status still advancing |6|
| Daemon initialized without owning pool, paused pending |10|
| Unpaused retention after11s (>10s sample interval) |11|
| Delayed pool import confirms same row |12|
|140×24 confirmed frame and footer, all three node loads |13|
|75×12 confirmed return before abrupt death, all three loads |14|
| Held-down abrupt death retains `?` row / retry |16|
| Abrupt recovery confirms row |17|
| Offline before bounded quit |18|

Original logs also record unchanged ct-top PID3860 alive after recovery and the
container-init identity assertion in the successful exact script. Input19 is q
at22:00:39Z; the original helper job returns status0 at22:00:40Z (timestamps have
whole-second resolution), within the unchanged3s helper guard. No repeated pause,
response emulation, narrowed terminal or manual restart substituted for the test.

Evidence limit: guest `.raw`/`.frames.jsonl` were not separately exported. Their
observed frame contents and assertion commands/results are retained in regular
host shell logs. The original guest disk remains retained, untouched and not
copied; no new guest command, capture, mount or export was used to fill this
nonblocking diagnostic-artifact limit. Original4.46MB config-build.log is also
retained in place; `origin.json` records its hash/size rather than duplicating it.
A local receipt parser's inline-command assumption was corrected for the actual
two-line ready+Ruby command, using the same preserved logs; VM results unchanged.

## Exact source / prior accepted evidence / remaining scope

- Selected base `18f5906b53e9fd0db0b08e2e8daf6140ff592972`.
- Reconnect+caused-fixture commit `1f6b41a6e66dff07a1723ac282d569858aaee6b0`.
- Separate pre-existing footer fix/head `ee309daa82ec4e3a3a783c562c4ebb1582a0d778`.
- Tree `f5f03155e29619c6cb349811fe3f68398cde2e12`; current worktree clean.
  Two enabled-hook coherent commits,19files/1795insertions/74deletions; no fixups.
- Existing accepted315/0 osctl suite,37-file clean lint/nixfmt/hooks and independent
  zero-finding final review are reused, **not rerun**. Full inventory/equivalence/
  preserved predecessor refs and hook provenance remain in the earlier packet.
- No daemon/general-client/JSON protocol, schema/migration/data conversion,
  kernel/dependency/channel pin or generated package metadata change. Upstream
  test-runner packaging delta remains upstream provenance, not a feature edit.
  Product source, index and launcher untouched during receipt work.
- **No outstanding local required-coverage gap.** Optional finite namespace run
  remains explicitly unrun; whole-suite/remote-required-status proof is not
  claimed. Feature publication and any required remote contexts remain pending.
  Earlier remote publication1007a7df… is not publication of this final head.

## Recommended publication window — commands NOT executed

Lead owns release, remote freshness and policy/CI decisions. Preserve the final
base/head unless fresh evidence requires a separate decision; no automatic rebase.
Before publication, require clean exact local head above and fresh remote sample:

```sh
git ls-remote --heads origin \
  refs/heads/staging refs/heads/2026-12-30-ct-top-reconnect
```

Expected predecessor is `1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6`; expected frozen
staging base is18f5906b…. Changed predecessor/base requires lead decision, not an
unqualified force push. If remote already equals final HEAD, report that rather
than inventing a replacement push. After explicit publication release:

```sh
git push \
  --force-with-lease=refs/heads/2026-12-30-ct-top-reconnect:1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6 \
  origin \
  ee309daa82ec4e3a3a783c562c4ebb1582a0d778:refs/heads/2026-12-30-ct-top-reconnect
# Preserve push status/log, then obtain fresh exact remote head/base equality:
git ls-remote --heads origin \
  refs/heads/2026-12-30-ct-top-reconnect refs/heads/staging
```

Architect's existing-workflow conclusion: feature push matches **CI**, **RSpec**,
**RuboCop**. CI is costly self-hosted OS build/cache then prebuild/full stable
`ci` tag, not a separate restart job. Reuse this exact-head frozen-input8/8 parent
for restart/PTY/JSON coverage, **not** as whole-suite or required-status evidence.
Keep hosted RSpec/RuboCop. Cancel only an explicitly authorized exact feature-push
CI run if no required head context, needed shared build/check or changed input;
otherwise retain it. No dispatch/new test is recommended. Remote requirements
have not been verified by this packet. Ordinary read-only exact-SHA query after
publication (not run here):

```sh
gh run list -R vpsfreecz/vpsadminos --event push \
  --commit ee309daa82ec4e3a3a783c562c4ebb1582a0d778 \
  --json workflowName,headSha,status,conclusion,url
```

Next observable: lead receipt acceptance → separately released exact publication
and fresh remote equality/required-status decision → final handoff. Same package
remains with implementer0; no new-work capacity claimed before acceptance or park.
