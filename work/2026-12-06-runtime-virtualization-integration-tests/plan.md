# 2026-12-06-runtime-virtualization-integration-tests

## Goal

# Runtime compatibility tests for virtualized CPU and memory interfaces

Start a separate vpsFree.cz development initiative to design and implement
repository-owned integration tests for language runtimes running in vpsAdminOS
containers whose CPU and memory views are virtualized by our kernel.

## Why this is needed

vpsAdminOS deliberately changes kernel interfaces visible to containers. These
include CPU-affinity behavior and the CPU and memory data exposed through the
relevant syscalls, procfs, sysfs and cgroup interfaces. Language runtimes often
combine several of those sources to size affinity buffers, count processors,
choose garbage-collector topology, size heaps and decide how many worker threads
to start. A coherent virtual view is therefore a product compatibility contract,
not merely a kernel unit-test concern.

The motivating incident was .NET 10.0.12 in a CPU-limited container on a host
whose possible CPU mask was much wider than the container-visible CPU set. The
runtime sized a `sched_getaffinity(2)` buffer from its visible processor view;
the kernel rejected the otherwise sufficient short buffer according to the host
mask width. CoreCLR then concluded that the process was affinitized to zero CPUs
and Server GC startup failed with its zero-CPU diagnostic and HRESULT
`0x8013200A`. A wider raw affinity buffer worked, .NET 10.0.11 worked, and
ProcessorCount/Workstation-GC controls worked. The kernel correction accepts a
short buffer only when it can represent the complete virtual affinity mask,
while retaining the old behavior for existing host-sized calls and failures.

We want tests that catch this class of mismatch before a kernel or runtime
update is released: a runtime must start, observe the intended virtual CPU and
memory limits, configure its GC/schedulers sensibly, and complete a small real
allocation/parallel workload without crashes, zero-CPU conclusions, runaway
thread counts or host-resource leakage.

## Initial runtime scope

Design the smallest useful maintained matrix, then implement it using existing
vpsAdminOS test infrastructure and conventions:

- .NET/CoreCLR: supported/current runtime plus the affected boundary and useful
  controls; validate processor count, Server/Workstation GC behavior, heap/GC
  startup and allocation.
- OpenJDK HotSpot: maintained LTS lines supported by the repository; validate
  container support, `availableProcessors`, GC ergonomics and effective memory
  sizing under CPU quota/cpuset and memory limits.
- GraalVM: test the JVM distribution where it has distinct packaging/behavior,
  and a Native Image executable because Substrate VM is a separate runtime path.
- Go: validate runtime processor count/scheduler behavior and a bounded
  allocation/parallel workload under the virtual CPU and memory view.
- Node.js/V8: validate libuv/V8 processor visibility, worker behavior and heap
  sizing/startup under the constrained view.

Investigate, rather than automatically expand to, additional distinct runtime
implementations such as Eclipse OpenJ9 or Erlang/BEAM. Python can provide a
lightweight syscall/library baseline, but ordinary interpreted Python is not a
substitute for a runtime with its own GC/thread/heap ergonomics. Avoid a broad
language popularity matrix when implementations consume the same underlying
runtime and add no new kernel-interface coverage.

## Test contract and design questions

- Inventory the exact vpsAdminOS CPU and memory virtualization interfaces and
  their intended cross-interface invariants before choosing assertions. Do not
  infer the list from the incident alone.
- Cover a discriminating topology: wide host possible-CPU mask, fewer active
  host CPUs, a smaller container-visible CPU set/quota, and bounded memory.
  Include native/unvirtualized controls and the important short/wide affinity
  behavior where relevant.
- Assert both reported values and useful behavior: runtime startup, real
  allocation/GC, bounded parallel work, exit status, and absence of fatal kernel
  or runtime diagnostics. Runtime override knobs are controls, not substitutes
  for default behavior.
- Decide which cgroup versions, CPU-limit mechanisms, memory-limit mechanisms,
  architectures and runtime versions are supported and worth maintaining.
- Pin/reuse deterministic offline runtime inputs. Tests must not fetch packages
  or depend on public networking while running. Keep fixture cost, licenses,
  cache retention and update ownership explicit.
- Prefer shared topology/container/probe helpers with small runtime-specific
  programs and assertions. Avoid a new test framework unless existing interfaces
  are demonstrably insufficient.
- Keep product documentation focused. Put mechanics and case-specific rationale
  with the tests; document only durable supported behavior in the appropriate
  feature/version/reference owner. Session records own investigation and run
  evidence.
- Preserve existing kernel tests and release qualification; these runtime tests
  supplement rather than replace syscall, ABI, livepatch, reversal or ordinary
  kernel qualification.

## Deliverables and acceptance

1. Architect-owned design and verification brief with the interface inventory,
   runtime/version matrix, package boundaries, resource/caching model, failure
   diagnostics and maintenance/update strategy.
2. Focused reusable integration-test implementation and offline fixtures in the
   appropriate repository owners, split into coherent commits.
3. Quick static/unit checks followed by independent final review, then bounded
   real VM/container executions covering the accepted matrix.
4. Clear results showing each runtime's observed CPU/memory view and behavioral
   outcome, plus honest gaps and supported combinations.

Do not modify, integrate, publish or relabel artifacts from
`2026-12-05-gc-affinity-regression`. That session is read-only reference unless
the user later authorizes an explicit cross-session handoff. No merge,
deployment or production activation is implied.

## Affected repositories

- Expected implementation owner: `vpsadminos`, subject to architect inventory of its current integration infrastructure.
- `linux` is read-only interface reference; no kernel changes are authorized by this initiative.
- No changes to the affinity-regression initiative, production configuration or default branches.

## Approach

1. Architect inventories kernel/container interfaces and records `design.md`, incorporating bounded independent infrastructure and runtime-input investigations.
2. Release coherent implementation packages only when their relevant interfaces, invariants, dependencies and file ownership are settled. Reuse existing RSpec integration infrastructure.
3. Implement small runtime probes and deterministic offline fixtures; run quick checks and commit coherent changes.
4. Independent final review of complete committed history precedes bounded VM/container execution of the accepted matrix.
5. Report observations and behavior by runtime and supported combination, including honest gaps. Keep the session open.

## Decisions

- Preserve the saved Full-team roster and settings; architect0 owns design.
- Controls do not replace default runtime behavior. Additional implementations need distinct interface coverage.
- No merge, deployment, production activation or lifecycle action is authorized.

## Compatibility and deployment

Tests supplement existing syscall, ABI, livepatch, reversal and kernel release qualification. No persisted-state, API or deployment changes are intended. The design must document supported kernel/runtime/cgroup/architecture combinations and recovery from failed disposable runs.

## Documentation

Test maintainers need mechanics, fixture ownership and case rationale beside the tests. Durable product guarantees belong with their existing reference owner only when established by inventory. Session records own investigation and run evidence; avoid duplicating them in product docs.

## Testing plan

Architect defines discriminating possible/online/container CPU topology, bounded memory, native controls, runtime-specific observations and behavioral assertions. All fixture acquisition happens before test execution; guests must not require public networking. Quick checks precede independent final review; reviewed commits then receive bounded real integration execution. Stop unexpected local kernel builds and investigate cache provenance.
