# Shutdown RSS accounting investigation (package C)

## Finding and evidence boundary

The Intel `6.12.48.1--set-vendor-busy-transition--intel` example passes its
transition, cleanup and pre-shutdown health assertions, but the guest then
reports a real kernel RSS-accounting inconsistency during VM shutdown. The
test runner correctly fails the whole test. The corrupting path and affected
address-space owner are unknown. Neither an earlier clean health sample nor
the successful example justifies filtering the shutdown warning.

Evidence is [qualification run 47224508561](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508561),
attempt 1, job `144760149850`, source
`0b63ba353659632a98efa9b8e1e6722cd8718c81`, artifact `15822996465`.
The existing local raw input is `ci-raw/artifact-15822996465.zip`; no additional
download, build, Nix evaluation, test, rerun or Git mutation was performed for C.
Source reads used explicit revisions in `repos/vpsadminos.git` and
`repos/linux.git`. This note is the only file owned/changed by C.

## Exact runtime and source identity

The artifact's `config.json` and `machine-log.log:7–24` identify:

- Boot kernel: `/nix/store/9lysmjq5gnzbfbmfxck139js44jskbqz-linux-6.12.48/bzImage`.
- System: `/nix/store/dr84dybhns37dw3z80vdkf3b3pcjpmkr-vpsadminos-system-vpsadminos-26.05.git.0b63ba3`.
- Intel `GenuineIntel`, KVM, x86_64; eight vCPUs, one socket, eight cores,
  one thread/core; 8192 MiB. The marker establishes vendor/admission, not an
  exact physical CPU model or host-microcode identity.
- QEMU: `/nix/store/m6gx5r0vygwn0jv6fkaljjhhzaf7pc6i-qemu-host-cpu-only-for-vm-tests-10.2.4`.
- Set `6.12.48.1` contains one additive member, payload revision 2,
  module `lp_61248_1_087083a347eb`, target ID `configured-6-12-48-4f21727cba98`.
  Module path:
  `/nix/store/bk01k14p6nhk4s26nrh9bl2cnvciivwv-lp_61248_1_087083a347eb-2/lib/modules/6.12.48/extra/lp_61248_1_087083a347eb.ko`.
  Module SHA-256: `cd6d64c774e8f0b122d0ed157ab949d716122cd301e921be35c5cf7c3db4f27f`;
  input digest: `087083a347eb0b0edeebffd3718d3e2ee74e3793cfbec4f25df1f84342f7684b`.

At the OS anchor, `os/packages/linux/catalog/6.12.48.nix:4–5` pins Linux source
`5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44`, archive hash
`sha256-sJThPPzpW2gZinao9dLBpFokxwpsm3U4QxHvNk0S+GA=`. That exact Git object
is locally available; its Makefile identifies 6.12.48. `6.12.48.1` is the
livepatch release, not a separate boot-kernel source pin. The observed reverse
transition restores advertised release `6.12.48` before shutdown.

`os/livepatches/batches/6.12.48/1/default.nix` and its two patch files replace
`sched_setaffinity` and `nfsd4_sequence`: visible CPU-mask intersection and NFS
SEQUENCE reply-size preflight. They do not directly change RSS-counter or mm
teardown code. This narrows the direct-change hypothesis; it does not exclude
indirect timing, livepatch infrastructure, or unrelated memory corruption.

## Timeline: sample, assertion, shutdown, warning

All wall times below are artifact-local `+0100`; guest uptimes come from the
kernel log and must not be equated precisely with host wall time.

| Observation | Exact artifact anchor | Meaning |
| --- | --- | --- |
| Patching starts at uptime 38.487352, completes 52.862684 | `machine-shell.log:3120–3122` | Forward transition converges. |
| Unpatching starts 53.899053, completes 57.290041 | `machine-shell.log:3123–3124` | Reverse transition converges; marker records release 6.12.48. |
| Workload cleanup 09:22:38–39, 0.38s, status 0, `cleanupComplete:true` | `machine-shell.log:3084–3090` | Fixture's owned-worker/path cleanup passes. |
| `dmesg \| tail -n +533` at 09:22:39, no matching fatal noise | `machine-shell.log:3111–3124` | Sample covers the test interval before poweroff. |
| Marker `kernelHealth.clean:true`, `fatalNoiseCount:0`; example succeeds in 23.27s; script finishes | `test-runner.log:4–6`, 09:22:39 | Script assertions pass; VM teardown remains. |
| Harness stop begins 09:22:39; `poweroff -f` runs 09:22:39–41 | `machine-log.log:27–30`, `machine-shell.log:3127–3138` | Shutdown is initiated by the evaluator, not by the set fixture. |
| runit shutdown stages; KILL to processes; poweroff | `machine-console.log:138–145` | Guest shutdown reaches the final poweroff phase. |
| `[64.753754] reboot: Power down` then `[64.760302] BUG: Bad rss-counter state mm:000000000f8d3b89 type:MM_FILEPAGES val:11` | `machine-console.log:146–147` | Warning is printed 6.548ms after the powerdown message; this does not mean all guest execution had already stopped. |
| Detector records unexpected kernel failure 09:22:45; QEMU exit status 0 logged 09:22:51 | `machine-log.log:33–51` | Normal QEMU exit status does not cancel the guest kernel failure. |
| `OsVm::KernelFailure` from stop/reaper and evaluator final check | `test-runner.log:7–11,30–37` | Whole-test result is failure despite successful example. |

## What `MM_FILEPAGES val:11` establishes

In exact pinned Linux `5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44`:

- `include/linux/mm_types_task.h:25–30` defines `MM_FILEPAGES` as resident file
  mapping pages, separately from anonymous, swap and shared-memory counters.
- `kernel/fork.c:826–838`, `check_mm()`, computes
  `percpu_counter_sum(&mm->rss_stat[i])` and emits this exact `pr_alert` when
  the sum is nonzero. `val:11` is a positive residual of eleven page-accounting
  units in this mm's file-mapping counter, where teardown expects zero.
- `lib/percpu_counter.c:159–184` sums the global count and per-CPU counts under
  the counter lock, including online and dying CPUs. This is not merely an
  approximate counter read overlooking an ordinary unflushed local batch.
- `kernel/fork.c:914–938`, `__mmdrop()`, runs this check on final mm-reference
  release, before destroying its counters and freeing the mm. The ordinary
  userspace-release path calls `exit_mmap()` before `mmdrop()`
  (`kernel/fork.c:1355–1384`). Comments at `885–906` describe cases where final
  mm release follows lazy-TLB references or occurs on another CPU.

The line proves an accounting invariant violation at destruction. It does not
prove eleven physical pages remain allocated, identify eleven files, show
data corruption, or identify the increment/decrement that went wrong. It is an
alert message containing `BUG:`, not a `BUG()` instruction or a reported panic
stack. This producer emits no task identity or stack trace. The sole hashed mm
pointer cannot connect it to a workload worker, shell, service or kernel thread.
Process disappearance during fixture cleanup also does not establish that all
final mm-reference release work has completed.

## Fixture and detector boundaries

At OS anchor `0b63ba35`, `tests/suite/kernel/livepatch-set.nix:12–13` routes
manager fixtures separately. This real vendor-busy row uses the generic branch.
As supplied by B and checked against the exact source:

- `livepatch-set.nix:258–291` starts workload, inserts the member, disables and
  removes it, then always requires the cleanup response exactly
  `{"cleanupComplete":true}`. Forward/reverse helpers are at `295–357`.
- `livepatch-set/workload.nix:344–396` requests cooperative stop, waits for all
  recorded workers to be gone, optionally SIGTERMs verified owned process groups,
  removes cgroups/tree/state and checks the paths are absent. It does not power
  off the guest. The log does not establish whether the fallback was used.
- `livepatch-set.nix:450–473` samples dmesg and emits its health marker before
  shutdown. Its guarantee ends at that sample.
- `test-runner/lib/test-runner/test_evaluator.rb:764–784` runs the script and
  then calls `stop` on runnable machines. Its ensure path collects/finalizes
  machines and unconditionally checks kernel failures again.
- `osvm/lib/osvm/machine.rb:347–371,952–953` issues `poweroff -f`, waits for the
  QEMU reaper and checks for failure; `1173–1184` checks while/beyond the join.
  Its console scanner at `1225–1257` latches the first unexpected signature;
  `9–16` explicitly includes `Bad rss-counter state`. `631–639` raises the
  preserved failure.

Existing specs explicitly protect fragmented RSS warnings after powerdown
(`osvm/spec/osvm/machine_spec.rb:778–790`) and failure discovered by final console
collection (`test-runner/spec/test_runner/test_evaluator_spec.rb:641–662`). These
were read, not rerun. No detector change is justified by this evidence.

## Known comparison boundary

A's nearest green workflow sample is run `46961918745`, source
`7019f933390d65284f5a1b0fc4ce51a35de6f55f`, Intel busy-transition job
`143963162805`, artifact `15685724486` (existing local ZIP also inspected).
It runs base 6.12.113 with members `6.12.113.1` through `6.12.113.5`, each payload
revision 1, not the failing 6.12.48 single-member payload. Its kernel is
`/nix/store/pski98ds5k19gik8xg2i7vcs9qw600rn-linux-6.12.113/bzImage`, pinned by
`os/packages/linux/catalog/6.12.113.nix` to
`1dfea587406b7dd79973831d1677fb2418e5e9aa`. It uses the same QEMU store path,
eight-vCPU topology, memory and configured kernel command line. Its console ends
with `reboot: Power down` at uptime 90.522549, without this warning.

The 6.12.48 catalog pin itself is identical at both OS revisions, but
`os/livepatches/batches/6.12.48/1/` is absent at the green revision. The generic
fixture's load/reverse/cleanup and health sequence is unchanged between the
revisions. Relevant differences are qualification-context validation and
workload process-stat parsing/identity checks, including recognition of exited
states; cleanup's all-`gone` requirement remains. `osvm` detector and evaluator
shutdown sources are unchanged. `flake.lock` changes nixpkgs inputs, so complete
guest/environment identity is not equal merely because some settings match.

A found no 6.12.48.1 Intel busy row in its bounded sampled green runs; see
[ci-evidence.md](ci-evidence.md). A also reports the anchor's AMD 6.12.48.1 busy
job `144760149955` passed (artifact `15803950754`, not downloaded by C). Thus an
exact same-row green boundary, repeatability rate, Intel-specific cause and
introducing commit are not established. The green 7019f933 sample proves only
that another kernel/set with the same profile can finish shutdown successfully.

## Plausible mechanisms and minimum next diagnostic

**Supported hypothesis:** a base-kernel accounting/lifetime defect is exposed by
process churn, cgroup migration, filesystem activity or final shutdown. The
workload performs repeated fork/exec (`workload.nix:148–156`) and cgroup migration
(`159–162`); shutdown also terminates services. Deferred final mm release explains
how detection can follow a clean sample, without proving whose mm it was or when
the imbalance arose.

**Possible but unproven:** livepatch application/removal, its changed functions,
or fixture timing affects the corrupting path. Neither patched function directly
updates RSS accounting; removal before the warning does not disprove an earlier
effect. No current evidence selects payload, manager logic, fixture bookkeeping,
CPU hotplug, another service, or hardware as the cause.

The smallest useful future experiment is a controlled pair on the exact
6.12.48 pin/config and Intel CPU/host context: (1) the same bounded workload and
shutdown with no livepatch loaded, and (2) the exact captured failing payload's
full apply/reverse lifecycle, workload cleanup and shutdown. Keep console
collection and the current fatal detector through final VM exit in both. The
no-payload control needs a separate explicit diagnostic script; simply skipping
`insmod` in this qualification test would violate its transition assertions.

Reproduction without a payload establishes that livepatch loading is not
necessary for that reproduction and focuses the base-kernel/workload/shutdown
path. Failure seen only with the payload strengthens an association with its
lifecycle or changed timing, but does not by itself identify a bad patched
function. A single clean control or rerun cannot exclude an intermittent base
bug. Record exact CPU/microcode, kernel/config, payload bytes, workload duration
and full shutdown outcome when authorizing such reproduction.

If the pair does not localize the path, a focused diagnostic kernel/trace must
capture task/mm identity and a stack at this nonzero final check, with earlier
RSS accounting/allocation or mapping events for that same mm if required.
The destruction stack alone can show where detection occurs while still missing
the earlier corrupting update. No such allocation/faulting-stack evidence is
present here. Choose a kernel/accounting fix or a fixture correction only after
that evidence identifies the owner; retain exact-target payload compatibility
and all shutdown failure assertions. Further archaeology, reproduction and any
corrective implementation are outside this investigation package.
