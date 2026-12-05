# One Intel 6.12.48.1 controlled pair — planning only

Package G, implementer1, 2026-12-04. No evaluation, build, test, workflow,
reservation, remote command or Git mutation was performed. Only this note was
written. Sources: accepted [B](source-tracing.md), [C](shutdown-accounting.md),
[E](recent-head-evidence.md), retained failed-row artifact and current source
`7d55f313f9cfbc84105a6d9a7fccb8aa6f592803` (**7d**). F's candidate search is
independent; a useful source-backed candidate may replace this runtime pair.

## Proposed first step and concrete prerequisites

Use one Intel/KVM host, identical guest inputs and fresh VMs, serially:
**no-payload workload/shutdown control, then exact-payload forward/reverse
lifecycle/workload/shutdown**. Keep the kernel warning fatal. The first pair
answers whether payload loading is necessary for that observed reproduction;
it cannot identify the corrupting function or prove an intermittent bug absent.

This is not launch-ready: local hardware is AMD; canonical plan/capture inputs
are not downloaded; a no-payload diagnostic and an interface to schedule just
the pair on Intel are missing. Those are bounded future prerequisites, not
reasons to run a full matrix or begin a kernel build.

The supported qualification dispatch accepts only `kernel_versions`
(`.github/workflows/livepatch-qualification.yml:48–68`); reusable workflow input
is `kernel-versions`. It has no row/control selector. Selecting 6.12.48 still
schedules its planned profiles/platforms, not just this pair. Do not invent a
`gh workflow run --field row_id=...`, assume SSH ownership, or rerun a still
queued parent workflow. A later execution package must arrange approved Intel
execution with the existing coordination rules and a minimal explicit pair
entrypoint, or accept broader dispatch as a separate scope decision. No such
workflow/entrypoint is authored here.

**Existing alternative, with no workflow edit:** after the lead selects this
broader scope, dispatch only kernel6.12.48 using the real input:

```bash
gh workflow run livepatch-qualification.yml --repo vpsfreecz/vpsadminos \
  --ref staging -f kernel_versions=6.12.48
```

This command is not executed. `staging` resolves at dispatch time: record the
resulting run/head SHA rather than assuming it is still7d. It schedules **all
selected .48 qualification rows and ordinary regression CI with the captured
stack**, not a controlled pair. Manual selection copies selected plan to
affected plan (`livepatch.yml:132–144`); `ordinary-coverage.nix:107–116` treats
coverage as reusable only for `event == "push"`, so manual dispatch leaves the
selected sets uncovered. :126–142 creates the ordinary-workload matrix;
`livepatch.yml:562–573,754–777` runs `ci`-tagged,
`livepatch-regression=eligible` tests with prebuild, jobs auto, serial sets.
Thus this alternative can run the eligible ordinary suite; do not promise
"no full suite" or the pair's short runtime.

Retained0b job metadata contains **nine .48 qualification rows**: four generic
profiles on each of AMD/Intel, plus the AMD NFS fix oracle. For one selected
set this implies nine qualification jobs, one ordinary-regression job and
discover/capture/results (13 jobs) as a **reference shape**, not a freshly
evaluated7d plan. Exact current row/test counts, substitutions, queue time and
total runtime remain unknown until discovery/coverage evaluation. The no-payload
control still does not exist in this dispatch. This broader option avoids new
scheduling work but does not answer the controlled-pair question by itself.

## What is actually available

Read-only checks were limited to C's known paths, its referenced manifest/config,
the retained artifact and `/proc/cpuinfo`/`/dev/kvm`. No store/hardware scan.

| Item | Observed locally / retained evidence |
| --- | --- |
| Host | `AuthenticAMD`, AMD EPYC 7551, family23/model1/stepping2, microcode `0x800126e`; `/dev/kvm` exists and current user has read/write access. This does **not** satisfy the fixture's `GenuineIntel` assertion (`livepatch-set.nix:155–176`). No emulated-vendor substitution proposed. |
| Failing Intel runner | E/A retained runner id10650, `gh-runner1.int.vpsadminos.org`, machine `gh-runner1`, group3 `vpsadminos runners`, label `intel-kvm`; run47224508561/job144760149850. Guest admission says Intel/KVM, eight cores ×one thread ×one socket,8192MiB. Exact physical CPU/microcode is unknown and must be recorded later; no remote inspection performed. |
| Old kernel | `/nix/store/9lysmjq5gnzbfbmfxck139js44jskbqz-linux-6.12.48/bzImage` present/readable; SHA256 `9c6255acc8f7eadaccd46b9bb821b124373f068455172ad3e68c697179b8e37f`. Read-only deriver query returns `/nix/store/chmq79ij8s93flnrvq3id491pcn3b0a4-linux-6.12.48.drv`. |
| Old payload | `/nix/store/bk01k14p6nhk4s26nrh9bl2cnvciivwv-lp_61248_1_087083a347eb-2/lib/modules/6.12.48/extra/lp_61248_1_087083a347eb.ko` present; SHA256 `cd6d64c774e8f0b122d0ed157ab949d716122cd301e921be35c5cf7c3db4f27f`, matching C. Deriver `/nix/store/bm5pqcw2nqii5iha842k7h6dj3h85gph-lp_61248_1_087083a347eb-2.drv`. Its manifest binds configured target `configured-6-12-48-4f21727cba98`, payload revision2/inputDigest `087083a347eb0b0edeebffd3718d3e2ee74e3793cfbec4f25df1f84342f7684b`. |
| Old config/QEMU | Manifest config `/nix/store/8kdn8zasgfjpfs2b76k982a858cb8rgc-linux-config-6.12.48` exists, SHA256 `9fdbcfbc44a3db4c212f3c3a78e520371d5b995d0acbcfdb223bba26ab64d50b`. `/nix/store/m6gx5r0vygwn0jv6fkaljjhhzaf7pc6i-qemu-host-cpu-only-for-vm-tests-10.2.4` exists. Presence does not establish a complete runnable closure on Intel. |
| Old guest system | C's `/nix/store/dr84dybhns37dw3z80vdkf3b3pcjpmkr-vpsadminos-system-vpsadminos-26.05.git.0b63ba3` is absent locally. |
| Old canonical inputs | `ci-raw/artifact-15822996465.zip` retains the failed config/script, selected context and selection.json. It is not a standalone canonical campaign plan/capture. A/E did not download plan artifact15791429785 (`livepatch-plan-47224508561-1`) or capture15798700306 (`livepatch-capture-47224508561-1`). Their contents/availability must be acquired and verified later; do not reconstruct a purported canonical plan from the selected script context. |
| Current7d | Direct parent is0b; only `flake.lock` changed. E's .48 build run47259724806/job144796037253 succeeded on `gh-runner3.int.vpsadminos.org`/id10916. Published output identity was not extracted; left unknown rather than another collection task. Base-kernel build success does not prove guest/payload equality or availability. |

## Separate identities: current validation versus old causal diagnostic

Prefer **current7d inputs** for the pair: discover its 6.12.48 plan, capture the
matching producer, then determine guest/kernel/config/payload/QEMU identities
and missing outputs before execution. No current Nix evaluation or dry-run has
been performed. A lock update may change toolchain, kernel derivation, payload,
guest userspace and QEMU even though handwritten fixture/source is unchanged.

An optional **0b captured-input pair** diagnoses the originally observed bytes
only. It needs the original canonical artifacts and old guest closure, an
owned0b checkout and the same Intel execution context. It is not current7d
validation. Do not load old0b payload into a newly evaluated7d kernel based only
on `uname -r=6.12.48`. Require full target/configuration and producer identity
verification; cross-version equality is currently unknown.

## Exact supported invocation and later preflight

These are proposed commands, **not executed**. Use an owned isolated checkout
at the selected revision, the repository's Nix environment, an agreed Intel
execution window and a fresh short diagnostic directory. Here `g=/tmp/lp-g`
names a future directory owned by this operation; it must not pre-exist. Keep
row state-prefix length at most63 bytes. Paths below are future outputs, not
claims that local plan/capture files already exist.

```bash
g=/tmp/lp-g
row=6.12.48.1--set-vendor-busy-transition--intel
test "$(git rev-parse HEAD)" = 7d55f313f9cfbc84105a6d9a7fccb8aa6f592803
mkdir -m 700 "$g"
tools/livepatch/discover.sh --kernel-version 6.12.48 \
  --plan "$g/plan.json" --matrix "$g/matrix.json"
jq -e --arg row "$row" '[.rows[] | select(.rowId == $row)] | length == 1' "$g/plan.json"
nix build --dry-run --no-link .#test-runner
producer_attr=$(jq -er '.sets[] | select(.kernelVersion == "6.12.48") | .members[] | select(.release == "6.12.48.1") | .producerAttr' "$g/plan.json")
nix build --dry-run --no-link ".#$producer_attr"
```

Discovery evaluates Nix (`discover.sh:115`); these commands are therefore a
later execution-package step. Review dry-run output first: if a Linux output
needs compilation, stop and resolve substitution/current runner publication.
Do not treat a successful base-kernel job as proof the full guest or producer
will substitute. Then authorized preparation may run:

```bash
tools/livepatch/capture.sh --plan "$g/plan.json" \
  --output "$g/capture.json" --evidence-dir "$g/evidence"
tools/livepatch/verify.sh --plan "$g/plan.json" \
  --capture "$g/capture.json" --evidence-dir "$g/evidence"
export VPSADMINOS_ENABLE_GENERIC_LIVEPATCH_QUALIFICATION=1
export VPSADMINOS_ONLY_GENERIC_LIVEPATCH_QUALIFICATION=1
export VPSADMINOS_LIVEPATCH_PLAN="$g/plan.json"
export VPSADMINOS_LIVEPATCH_CAPTURE="$g/capture.json"
export VPSADMINOS_LIVEPATCH_ROW_ID="$row"
nix-build --dry-run --no-out-link test-runner/nix/evaluate-tests.nix \
  --arg repoRoot "$PWD" --argstr system x86_64-linux \
  --argstr mode testJson --argstr testPath "kernel/livepatch-set@$row" \
  --argstr testArgsJson '{}'
```

The last command targets only the row's guest JSON/closure through the existing
`testJson` mode (`nix_cli.rb:33–34,71–100`; `evaluate-tests.nix:105–112,135–136`).
It is a proposed preflight, not a proven successful evaluation. Missing input,
IFD/build requirements or unresolved output identities stop preparation; do not
let evaluation silently grow into a kernel build. Capture itself calls
`nix build` (`capture.sh:94–97`), so it follows cache preflight, not vice versa.
Record exact7d kernel/config/module/guest/QEMU paths and hashes from these
outputs, compare with0b if causal equivalence is claimed, and preflight the
future control's closure too before either VM starts.

The **existing supported command for exactly the failing payload row** is:

```bash
tools/livepatch/run-profile.sh --plan "$g/plan.json" \
  --capture "$g/capture.json" --evidence-dir "$g/evidence" \
  --row-id "$row" --state-dir "$g/payload"
```

It internally launches `./test-runner.sh test --fresh --prebuild --jobs 1`
with `kernel/livepatch-set@$row` (`run-profile.sh:100–114`). The wrapper builds
the packaged runner and prebuilds the selected guest; it is **not** a free
cached launch. Exact old0b replay would use verified original inputs and an0b
checkout instead, not edit `sourceRevision` to pass current verification.

## Missing control boundary, pair order and stop criteria

No no-payload profile/flag exists in the inspected qualification entrypoint.
Removing `insmod` from the production qualification script would invalidate its
transition/release assertions. A later small diagnostic script must reuse the
same guest configuration, six workers and ownership-aware cleanup, explicitly
assert native6.12.48/no livepatch or payload module for the control, and retain
the ordinary evaluator's console detector through shutdown. Its invocation is
unknown until that boundary is implemented; no fictional command is supplied.

There is also **no fixed-duration knob in the existing busy row**: it runs for
the forward/reverse lifecycle, not a constant dwell. If equal-duration control
is required, the smallest future diagnostic boundary must provide both arms
with the same monotonic **30-second minimum worker window**, starting after
all six counters are positive. Payload arm retains the exact apply/converge,
reverse/completed-disable/remove and release assertions; any remaining window
is spent running workers. Control performs no payload action and uses the
same progress checkpoints/window. Transitions exceeding30s are recorded as
unequal exposure and make that pair inconclusive; do not extend silently or
weaken the existing qualification profile. This diagnostic pair complements
the supported unmodified row command above and is not itself an accepted
qualification receipt.

Run the control first; after its original worker identities disappear, owned
paths/cgroups are removed and its VM/QEMU is reaped, start a fresh payload VM.
Keep8vCPU/8cores/1thread/1socket,8192MiB, Intel/KVM, disk inputs and runner load
conditions alike. Retain progress in all six dimensions, exact lifecycle state,
cleanup completion, runner status/test-result, complete machine console/log/
shell and post-example shutdown outcomes. A clean marker alone never passes.

One first batch is at most one pair. Stop before arm2 for uncertain cleanup,
unreaped processes, input/admission mismatch, unexpected build, resource
conflict or another first-cause failure. A cleanly reaped control RSS failure
already shows loading is unnecessary for that reproduction: retain evidence
and stop for diagnosis. If only payload fails, strengthen association without
blaming either patched function. If both pass, report non-reproduction; do not
launch repetitions, matrix or112-test suite automatically. F/architect decides
the next discriminating step from returned evidence.

The prior row took74.04s including shutdown (example23.27s); with already
prepared inputs, budget roughly2–3minutes per arm,5–6minutes for the first
serial pair, with a five-minute per-arm checkpoint for progress/cleanup review,
not an automatic kill. Setup/download/substitution time is unknown until
preflight; compiling a kernel is outside this estimate. A fresh verification
watcher under `dev-session-monitor` owns the later bounded batch/logs; the
parent remains responsible for diagnosis and any authorized cancellation.
No watcher, reproduction, CI dispatch or remote reservation was started here.

Session portal: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-04-livepatch-ci-failures/>.
