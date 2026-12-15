# Package A: exact-21f main-CI terminal acceptance

**PASS: reviewed and published Package A at exact 21f passes main CI, including
all 107 native tests and all nine tracing examples.** The automatic run supplies
the required tracing runtime, so no focused duplicate is needed. This is not a
merge, default-integration, deployment or release-qualification claim.

[Run 48760297205/attempt 1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48760297205/attempts/1)
is workflow 162100852, `.github/workflows/ci.yml`, named `CI (ci)`, triggered by
push to `2026-12-01-vpsadminos-nixpkgs-2611-final`. API and native log bind head
`21f109682cca2df8faadd1742669fae8be914bf8`, tree
`af615e55c69dee84d5bcd9d10190116073f82e7d`. Run started
2026-12-11T10:05:25Z and completed successfully by 12:51:21Z.

Both exact-head jobs completed successfully on gh-runner2.int.vpsadminos.org:

| Job | UTC interval | Result |
| --- | --- | --- |
| [149898164709: Build OS and populate binary cache](https://github.com/vpsfreecz/vpsadminos/actions/runs/48760297205/job/149898164709) | 10:05:28–10:37:33 | All checks, ZFS parity, toplevel, cache copy and profile generation PASS |
| [149915782004: Run test suite](https://github.com/vpsfreecz/vpsadminos/actions/runs/48760297205/job/149915782004) | 10:37:45–12:51:20 | Run tests, evaluation and summary PASS; successful-run full-log upload intentionally skipped |

The build job's repository/module checks, generated guest compatibility,
persistent activation, squashfs wiring and both disk-image reuse checks passed.
`nix build .#checks.x86_64-linux.zfs-package-parity --no-link --option
allow-import-from-derivation false` passed at 10:34:37–10:35:04Z, with exact
check drv `/nix/store/y1im3qri5dgyhkk41h2v258xazkg49aw-zfs-package-parity.drv`.
Toplevel drv `/nix/store/7kijwlsz8qa0xalpjjzxx021l0yz2scm-vpsadminos-system-vpsadminos-26.11.git.21f1096.drv`
built to `/nix/store/7p6f4skh34wvxhksvbk6si1zjd0msqmb-vpsadminos-system-vpsadminos-26.11.git.21f1096`.
The log records that exact output copied to `ssh://push@cache.int.vpsadminos.org`
at 10:37:28.4846885Z; API marks copy and profile steps successful. This reads CI
evidence; no local realization, cache/store query or copy was performed.

## Native and tracing closure

Actual native configuration is suite `ci`, tag `ci`, whole-suite pattern,
prebuild true, stop-on-failure false, with no custom VPSADMINOS_CONFIG.
The log records 299 scripts of 107 tests in 5,219.48 seconds and
`107 tests successful`. Exactly 107 distinct successful test summaries cover
ordinals 1–107 with no missing/duplicate test. All nine tracing examples ran:

| # | Tracing example | Result / seconds |
| --- | --- | --- |
| 1 | Dedicated namespace with constrained BPF | PASS / 6.34 |
| 2 | Reject broad bpftrace instrumentation | PASS / 16.27 |
| 3 | List bounded probe targets | PASS / 3.14 |
| 4 | Same-namespace bpftrace kprobes | PASS / 20.17 |
| 5 | Same-namespace bpftrace uprobes | PASS / 20.69 |
| 6 | Selected BCC programs in the container namespace | PASS / 92.67 |
| 7 | Workload perf callgraphs | PASS / 22.11 |
| 8 | Reject leaked host BTF descriptors | PASS / 3.57 |
| 9 | Reject leaked host perf-event descriptors | PASS / 3.79 |

Exact excerpts from native job log lines 1484, 1506 and 3553–3554 (only terminal
display escapes removed; raw log bytes are preserved):

```text
2026-12-11T11:49:14.4045393Z [2026-12-11 12:49:14 +0100] [42/107] Example [6/9] 'container tracing namespace tooling runs selected BCC programs inside the container tracing namespace' succeeded in 92.67 seconds
2026-12-11T11:49:53.3697431Z [2026-12-11 12:49:53 +0100] [42/107] Test 'kernel/tracing-tools' successful in 273.1 seconds
2026-12-11T12:51:12.7054271Z [2026-12-11 13:51:12 +0100] Run 299 test scripts of 107 tests in 5219.48 seconds
2026-12-11T12:51:12.7062511Z [2026-12-11 13:51:12 +0100] 107 tests successful
```

Tracing started at 11:45:20.2692837Z and finished at 11:49:53.3697431Z.
Example 6 formerly stopped at `from bcc import BPF` on d7. Its success now binds
the unchanged checked `set -eu` sequence through `bcc-python-smoke`,
`bcc-perf-event-smoke`, `bcc-isolation-smoke` and `bcc-tools-smoke`, including
their existing import/compile/load, progress and security assertions. The
reviewed source and clean-head metadata/source-wiring proof remain the source
binding; the native runner provides runtime acceptance. Passing guest stdout,
per-command markers and physical module directory contents are not separately
captured by this handoff. No broad successful-run artifact was downloaded.

The exact-head automatic main run includes the same nine tracing examples and
assertions required by the proposed focused selector. Its complete success
closes that runtime need without dispatching a second workflow. Actual main
stop-on-failure is false, unlike the proposed focused true setting; no failure
occurred. No duplicate focused run or new CI action was taken here.

## Evidence and retained boundary

Ignored evidence directory in the candidate worktree:
`.gems/a-refresh-20261210/main-21f-48760297205-1/`.
Only the exact run-attempt/job API and the two existing job logs were read.
All read commands exited and are joined; no operation remains.

| File | Bytes | SHA256 |
| --- | ---: | --- |
| `run.json` | 12800 | `550768d4b07df1f679138eae90f16e0a1357749344ec72e293fba5eef0b1733b` |
| `jobs.json` | 6702 | `ab3ca9bc2e221b547befe83e33c27843d977e62c216e84ba1c9d3373cbe4bbbc` |
| `build-log-raw.txt` | 94817 | `af68b50c2e7f106ec349cc4b5037b06e340c8310bb4a56449f5802a7f6e8ba92` |
| `native-log-raw.txt` | 643174 | `38813ed4ffc12c2e1ad6d6fe4e8582e70e8956d5ca973df6e444569737952b9f` |
| `acceptance.json` | 33776 | `eb1ddadc442d092dd30315ed60622b828ff36b98f9bda7ec8530c27456308ac4` |
| `held-lead-state.txt` | 1969 | `fac98e60f6b1a3944f0453e28ded2c35f68bb0f65d7fc73f2c7239338bb3dce3` |

Initial `gh api` log reads hit its terminal-escape refusal, leaving empty stdout
and identical 99-byte stderr SHA256
`8b6407b2fdbca54bf3d53fb93e79a3560dbe59567fa5044cfee4bed1b5b6e467`.
Those receipts remain failed. The same existing logs were then saved to regular
files with documented `--allow-escape-sequences`; raw bytes are unchanged and
were never rendered as terminal escapes. This was an evidence-read adjustment,
not a CI rerun. API/query argv, status, elapsed time and channel hashes are in
the evidence directory and acceptance receipt.

Previously held lead publication evidence records exact 21f on feature ref
`refs/heads/2026-12-01-vpsadminos-nixpkgs-2611-final`, with staging still
`762597fcd54f39d3128528744f5b936673adf2ef`, after the guarded SSH lease.
The held lead-state excerpt is preserved above; no fresh local/remote ref query
was made. The [four-lane review packet](A-final-review-21f109.md), SHA256
`f4cd1637804fa50a3768dc95705469148c682c357e90e23228bb3ed304ec72c2`,
and lead's accepted reviewer0 ZERO FINDINGS remain exact twelve-owner/166-path/
NO-MIGRATIONS evidence. No source/head change was introduced by this handoff.

Package A is reviewed, published and main-CI passing at exact 21f. Preserve:

- d7 main failure and all earlier availability/observer/prep/extractor failures
  as failed historical evidence; they are not relabeled by this pass.
- Independently accepted d7 livepatch run 48724004987/1: 44 accepted rows,
  strict identity/capture/admission and count closure within its exact scope.
  Retained48 release aging is 1800 seconds; 113.7/120.1 aging is development-
  short 300 seconds on AMD/Intel. No new 21f livepatch rerun, release-length
  113.7/120.1 aging or broader release qualification is inferred.
- Actual olderBoot instantiation remains unobserved, with its separate real
  input/pairing obligation. Historical48 requisite NAR/FOD/source-availability
  reproducibility limits, distinct source identities and consumed historical
  source2 allowance remain. Held roots were neither queried nor changed.
- No default integration/merge, deployment, image publication or lifecycle
  completion follows. Lead retains subsequent package/operational decisions.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/>
