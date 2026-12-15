# A: main CI d7 tracing failure extraction

**Existing main CI remains FAILED; failure evidence extracted without rerun or
fix.** Independent corrected-head livepatch48724004987/1 remains PASS for its
separate exact scope. This record supplies diagnosis boundaries for lead and
architect; it authorizes no product change/check or CI action.

## Exact run and artifact

[Main CI48724004971/attempt1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48724004971)
is workflow162100852/.github/workflows/ci.yml, push at exact
`d7d09a01cf08970746eccdf9c5a25dbd127bfbaa`, completed/failure.
Job149782694400, Run test suite, ran on gh-runner2.int.vpsadminos.org from
2026-12-11T06:06:52Z to08:39:56Z. Run tests and Evaluate test results failed;
Upload full test logs succeeded. Build/cache including parity/toplevel/cache
PASS is lead-provided separate job evidence; it was not re-queried here.

Only requested artifact16500997990,
`os-test-logs-48724004971-1-native`, was downloaded. It is2,621,637B, unexpired,
created08:39:48Z, expiry2026-12-25T08:39:43Z. API digest and local archive SHA256
both equal
`72adbc1bbc5c4903d2bc1275a21220baf87c7132cf24c23e455c1f2625479a12`.
820 archive entries are unique and CRC-valid. Exactly the seven tracing files
were extracted byte-for-byte; the full raw archive is retained. No other
artifact, duplicate broad archive or live test state was downloaded.

The archive independently contains107 test-result.txt records:
106 `expected_success`, one `unexpected_failure` at
os-test-kernel__tracing-tools-6f46770f/test-result.txt. No missing or corrupt
tracing entry was encountered. The full-suite result is not relabeled PASS.

## Exact failed example and execution boundary

All9 tracing examples ran;8 succeeded and one failed:

| # | Example suffix | Result | Seconds |
| --- | --- | --- | ---: |
| 1 | creates a dedicated container tracing namespace with constrained BPF enabled | succeeded | 6.37 |
| 2 | rejects broad bpftrace instrumentation from the tracing namespace | succeeded | 18.76 |
| 3 | lists only bounded bpftrace probe targets from the tracing namespace | succeeded | 3.58 |
| 4 | runs useful bpftrace kprobes only for tasks in the same tracing namespace | succeeded | 22.48 |
| 5 | runs useful bpftrace uprobes only for tasks in the same tracing namespace | succeeded | 21.35 |
| 6 | runs selected BCC programs inside the container tracing namespace | failed | 6.73 |
| 7 | records perf callgraphs for a workload running in the container | succeeded | 24.01 |
| 8 | rejects leaked host BTF file descriptors in the container tracing namespace | succeeded | 3.86 |
| 9 | rejects leaked host perf event file descriptors in the container tracing namespace | succeeded | 4.47 |

The failed#6 example began2026-12-11 08:39:48+0100 and ended08:39:55+0100,
6.73s. Its exact guest wrapper command is:

```text
osctl ct runscript trace-tools /tmp/vpsadminos-ct-script-trace_tools-20261211-722904-wxeydo.sh
```

The command ran08:39:48..08:39:51+0100 for2.84s, status1. Output:

```text
bpf_map_create_errno=0
bpf_map_create_errno=1
Traceback (most recent call last):
  File "<stdin>", line 2, in <module>
ModuleNotFoundError: No module named 'bcc'
error: executed command failed
```

At exact source tests/suite/kernel/tracing-tools.nix:3488, the example executes
set-eu, bpf-map-smoke, unshare -Ur bpf-map-smoke --expect-eperm, then
bcc-python-smoke followed by bcc-perf-event-smoke/bcc-isolation-smoke/
bcc-tools-smoke. Native map success and expected unshare denial complete.
The helper at2156 invokes `${pkgs.python3}/bin/python3` with
`PYTHONPATH=${config.boot.kernelPackages.bcc}/lib/python${pkgs.python3.pythonVersion}/site-packages...`;
its stdin line2/import at source2161 is `from bcc import BPF`. The helper fails
at that import. Its BPF compilation/map-value assertion and the remaining three
BCC smoke commands are not reached. ct_sh_checked at3054/3066 rejects the
nonzero command and prints diagnostics. This is a captured command failure,
not a timeout or solely an inferred source line.

The test source SHA256 is
`8e5994d7a5a57dbebc8d96d99fc347cb79c66a02e206dbae0593307b3dafafae`.
Runtime script sequence identification is bound by owning source plus exact
logged command/output; the temporary script contents and helper's evaluated
store path are not separately included in this artifact.

Later#7 perf callgraphs, #8 host-BTF FD rejection and #9 host-perf FD rejection
all execute and succeed. The default script began08:37:15+0100 and failed after
192.28s at08:40:27+0100. QEMU later exited0; no VM crash is evidenced. Test-log
local times and GitHub UTC job times are recorded as supplied, not conflated.

## Exact guest identities

The archived machine log records:

| Component | Exact observed path/value |
| --- | --- |
| Kernel | `/nix/store/nr7jr8kcd14dxvv88scgx6m7ffkxrz5y-linux-6.18.49/bzImage` |
| Toplevel | `/nix/store/6fng79zn1s0qpp6d0q5977n2wkbjm99n-vpsadminos-system-vpsadminos-26.11.git.d7d09a0` |
| Kernel development output from diagnostics | `/nix/store/aarc5m7hbc4xv4fnr2cbrirxvra71pcn-linux-6.18.49-dev` |
| Initrd | `/nix/store/327y6k0laxyv0pz8j1nddrjjx9xn2pdn-initrd/initrd` |
| Squashfs | `/nix/store/rzp8fv7awhm2pbphi9cwjd65928h6zr2-squashfs.img` |
| QEMU | `/nix/store/cfnhdh3nvhixnx68vqww1ww26l184sii-qemu-host-cpu-only-for-vm-tests-11.1.2/bin/qemu-kvm` |

The VM has2CPUs/4096MiB, direct boot, kernel6.18.49. Its kernel command line
names the same d7 toplevel. Diagnostics uname:
`Linux vpsadminos 6.18.49 #1-vpsAdminOS SMP PREEMPT_DYNAMIC Sun Oct 11 19:28:07 UTC 2026 x86_64 GNU/Linux`.
The failed command is inside container trace-tools; trace-peer is its isolation
peer. The test intentionally selects the6.18 tracing ABI. Kernel/internal BPF
failure messages in negative examples are expected assertions that passed,
not additional unexpected failed examples.

## Classification and next owner/check

Established: a userspace Python/BCC import failure in the composed tracing
fixture, before BCC BPF compilation/load. Main-CI failure is substantive and
must remain FAILED; the result is not random timeout/runner-noise evidence.
The8 passing tracing examples cover their actual bpftrace/perf/isolation paths.
They do not prove the unexecuted BCC subcommands.

Not established from this extraction: a kernel tracing/BPF functional regression,
BCC package defect versus fixture interpreter/PYTHONPATH defect, exact failing
interpreter path/version/effective sys.path, or the actual installed BCC Python
site directory. No version/ABI mismatch is inferred from unrelated perf log
paths. No missing artifact prevents naming the failed command/example/guest;
these runtime package details are the remaining diagnostic gap.

Owning source shows a concrete seam: kernelPackages.bcc is combined with host
pkgs.python3's minor-version path and interpreter. Recommended next owner is
architect0 for bounded package-binding diagnosis/design; implementer0 retains
correction capacity if separately released. First compare owning BCC package
Python layout/interpreter to the selected host interpreter and fixture binding,
using existing source/evidence. Any no-build projection or runtime reproduction
needs its own released check. Do not retry main CI as a substitute for diagnosis
and do not choose a fallback path/interpreter or weaken tracing assertions here.

The optional exact failed-job log read was attempted once because the archive
omits runner config JSON. gh refused its terminal-escape response before writing
job.log, exit1/empty stdout, stderr:
`the response contains terminal escape sequences; pass --allow-escape-sequences to output it anyway`.
That local read failure is preserved separately and was not retried. The valid
native artifact already supplies suite counts, command, all examples, timing
and full kernel/toplevel launch identities; no optional job-log result is claimed.

## Raw receipts and scope

Evidence root:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/main-d7-tracing-48724004971-1`.

| File | Bytes | SHA256 |
| --- | ---: | --- |
| `archive-inventory.json` | 54602 | `02f2f2a3c9e1ab5ad6322eee7735745b8f8c4304a5f786dc9adde11d7a24a51d` |
| `artifacts.json` | 768 | `0e73ae3f5e7b18ed1a85cfa11fe814dcfbe888a6f4dd5249336fec45b1c3615f` |
| `download.exit` | 2 | `9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa` |
| `download.stderr` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `job-log-download.exit` | 2 | `4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865` |
| `job-log-download.stderr` | 99 | `8b6407b2fdbca54bf3d53fb93e79a3560dbe59567fa5044cfee4bed1b5b6e467` |
| `job.json` | 2828 | `50b0f52fb56b681c4e624c81056eff74f9c50fa4ddec5a0c40cae1c4eac556a8` |
| `job.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `native.zip` | 2621637 | `72adbc1bbc5c4903d2bc1275a21220baf87c7132cf24c23e455c1f2625479a12` |
| `run.json` | 13609 | `706499ed6208ce397416b968d4cd35f2b184a9b471d9557d37fc29f4c5af86f4` |
| `selected-artifact.json` | 819 | `d9b39cb8a51ea8e225499eda912ec74bc4515ce218f1f7ea06dd7f93662a1498` |
| `suite-results.json` | 21891 | `742afbcf01701e1b0c0f66caae3906fec76a27f051b32d9b859996b433148501` |
| `tracing-files.json` | 2591 | `c3a538a122ca77a24f1a7174318df5c5dbf4d5192c12e8fd4ce66be8baa823d9` |
| `tracing/machine-console.log` | 5441 | `2cbd586a42d9c162bc289f14421cc3a17a7e3af1e588054651666b03790cce3d` |
| `tracing/machine-failure-diagnostics.log` | 305974 | `2d8c661d732b1f141f7e4d7e18921027a92a02553f22a005953938360803f3bc` |
| `tracing/machine-fs-vmSharedDir.log` | 672 | `9ce7e006ae3a26400b38151b5654517de7a5d64a4267db7375124f7bb6be1965` |
| `tracing/machine-log.log` | 1162 | `af87cde9a6a1aa4fa71ab53130fb6d7888e6adf1c740ea65fd955e3e2d4f7cd6` |
| `tracing/machine-shell.log` | 509096 | `9f6350917e66ab41e342e8315688a8a65ed43b76dbfd4e43ea01c8c751d8ee8b` |
| `tracing/test-result.txt` | 19 | `1cea175f0ffc0dc88366e5e19946b2e7bf4280ed4a52167048f271cc79df305c` |
| `tracing/test-runner.log` | 35252 | `dbb4925de2b7cb802d1084ea14539cd976c91adf438bd86268c97708d54943a1` |
| `failure-extraction.json` | 21829 | `02d09e9871fa8c84f1a3f8539c95f0b35126b4abc6305087b2734b75ffa4e6d4` |

All owned API/download commands are joined, with no remaining operation. Reads
were exact run/failed-job/artifact metadata, the sole requested artifact and an
optional failed-job-log read that gh refused. No rerun/dispatch/cancel/API
mutation, evaluator/Nix/store/cache query, product check/build/VM, source/index/
ref/root mutation, broad download or cleanup occurred. Current livepatch PASS,
old2e historical evidence, review/default integration, historical NAR/FOD,
olderBoot and aging limits retain their independent scopes.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/
