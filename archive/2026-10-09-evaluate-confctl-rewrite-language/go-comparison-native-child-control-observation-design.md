# P05 child-control observation proposal

DESIGN ONLY. H = 38f426d13ab7aa21de27e240313c450e8f9102c6, tree aa6d2c327816a19677389cd7dd9fd247c1dd2207, sole parent 1d0458dfd64d7ba150f6805c07fa90741b2edda0. H and comparison-native-corrected-final-04.test remain frozen; final04 has NEVER executed. Lead selected this three-file direction for design, not implementation or native use.

The [assignment](go-comparison-native-child-control-observation-design-assignment.md), [endpoint disposition](evidence/go-comparison-native-provider-selection-design-assignment-v1/coverage-and-child-control-disposition-v2/message.txt) and [provider brief](go-comparison-native-provider-and-selection-design.md) govern. The complete provider brief matched its retained literal: 94569B/468LF/SHA9e6d35ecf4953991dd8f25e4fb5fcbdd4a5b4c215eac102721237ebaea12e3b9. Wider original coverage remains a separate mandatory UNPROVED gate.

## Existing route and missing proof

comparisonNativeRunSubject (harness:1512) records controller pipe identities, transfers control/read and status/write through ExtraFiles as fd3/fd4 and keeps their mates. The helper sets/readbacks CLOEXEC/NONBLOCK before HELLO/READY/exec (harness:2148,2607). HELLO identifies the subject and stdio; ControlFlags lacks received endpoint dev/inode. Flags prove setup, not post-exec absence.

P05/external (process-native:382) starts the peer and immediately registers its sole Wait goroutine. After peer-ready, the existing product goroutine invokes runInheritedChild. Fixed scripts exec the same anchored helper binary. comparisonNativeLeaf writes exclusive leaf-PID.json before peer-ready/term-ready, then awaits its release marker under the existing ten-second fixture watchdog. After term-ready, the subject sends READY/started with nil Data; comparisonNativeDrive immediately SIGUSR2s the owned unreaped subject, then RELEASE/started follows.

Neither that barrier nor later outcome exposes a complete external observation tuple/held interval. Markers can become stale. The first glob match in comparisonNativeWaitAnyLeaf, S08 and row return supply no authority. An unchanged-H observer remains UNBOUND; no existing observer action/argv is invented.

## Smallest future source unit

Exactly three existing root-relative files, mode100644:

| Path | H preimage blob | Proposed responsibility |
| --- | --- | --- |
| internal/core/comparison_native_harness_linux_test.go | 32a847c71f94138f44aa86786e460abf17e5ce72 | Received identities, retained HELLO, pre-Drive inspection/receipt, pure tests. |
| internal/core/comparison_process_native_linux_test.go | 1f864d7f6483039b8ac902e78829291c3a66ee5f | Exact P05 enrollment/started payload and fixed observation helper. |
| internal/core/testdata/comparison-native/README.md | b4a89c2e23028fbdbfb29c9e507c160874ac8358 | Contract, compatibility and limits. |

No product/fd-policy/provider/menu/signal/cleanup change or new child, controller, watcher or framework. The 688-row/682-protected boundary remains. One coherent future commit explains observation before cancellation; no amendment of H or intermediate/fixup stream. Parent/head/tree/binary remain UNBOUND; changed preimages require reconciliation. Complete base-to-head history/migration/repeated-stream assessment and independent all-four review precede native selection. Prior 17-capability acceptance does not accept this addition.

## Payload, ownership and hold

Keep selection/envelope version1, the 28 rows, verbs, sequences and started step. Add private P05/external Data version1 with exactly Version, Peer, Product, Endpoints. Peer/Product each have PID, PPID, Group, Session, Start, EnrollmentSHA256. Endpoints has exactly control/read fd3 and status/write fd4, each with Role, FD, Dev, Ino, Rdev, Mode. Version and fixed FD are JSON integers; native-width identities are canonical decimal strings, never floats. Bind Case/Nonce to the envelope and Root to the request. Reject unknown/missing/duplicate fields, invalid/range-overflow integers, duplicate PIDs, roles/version mismatch, nil Data and any complete base64-bearing envelope over the existing4096-byte record limit.

After existing received protection, capture identities with basicNativeIdentity and pass values to comparisonNativeSubject; no duplication, closure or reconfiguration. Retain controller journal identities and actual mate fd numbers. Compare channel Dev/Ino/type/Rdev across owners, not descriptor numbers.

Only P05/external prepares nominations. Preserve exact peer-ready bytes and require its canonical PID equal peer.Process.Pid. Preserve term-ready bytes; read only the two exact leaf-PID.json records: no-follow regular0600, bounded complete reads, stable descriptor identity and raw SHA. No glob. Validate role peer/term, PID/start/PPID/group/session, executable/hash, exact helper argv/case/subcase/nonce, request root/CWD/environment and stdio. A named version of the existing enrollment struct preserves its serialized bytes/order. Full argv/env stays in enrollment, not Data.

The product PID is bound by the sole role-term invocation, exact ready/enrollment and direct parent identity, not a PID search or new product API. Enrollment failure after product start must cancel and receive its existing done result before deferred peer finalization, as the current failed-ready path does. Earlier failure retains only already acquired owners.

Send BarrierData("started", payload). Retain controller self identity and accepted HELLO; inspect synchronously before unchanged Drive/SIGUSR2. Subject waits RELEASE; neither normal product cancellation nor peer/term release has been issued. Enrollment/readiness follows exec. Existing watchdog/outside interference can still end a leaf: validate the same live identities before and after, against enrollment. Marker presence or elapsed timing alone is insufficient.

## Fixed read-only inspection

The exact set is four /proc/PID/stat files (controller, subject, peer, product) plus eight /proc/PID/fd/N slots: controller's two mates, subject3/4, peer3/4, product3/4. Controller receives enrollment assertions/hash through Data; it does not scan files. No process/fd/task census, fdinfo, pipe-target open/read/write/close, borrowed-fd changes, new signal/Wait/PTY/ioctl, sleep or retry.

Retain raw stat before/after. Extract the existing comparisonNativeProcIdentity parser without changing its old wrapper/JSON; new validation additionally checks literal PID and live non-zombie/non-dead state. Bind controller to saved self identity, subject to owned child/HELLO, both leaf PPIDs to subject and leaf groups/sessions to subject. Both samples must match the exact accepted enrollment/start identities.

For each slot retain literal readlink bytes, metadata and exact errno/error. Present slots use one link/metadata/link coherence sequence. Compare each leaf slot against BOTH channel identities, including swapped slots. ENOENT is absence only for a leaf slot with stable live identity before/after. Unrelated fd3/4 reuse is recorded as reuse, never inherited control. Missing subject/controller endpoint, partial observation, incoherent link, EACCES, identity loss/change/reuse/death or any other read error fails/UNPROVED. Stop observation at the first failure and retain the prefix; do not manufacture after-samples or retry.

Subject endpoints and controller mates must remain the original live channels, preventing pipe inode reuse during the observation. The claim concerns these channels at their known transfer slots in this topology, whose nested exec paths do not duplicate them or use ExtraFiles. It is not an arbitrary fd census, proof about unseen aliases/hostile relocation, other exec routes, descendants, arbitrary ABI or operator lifetimes. Actual native evidence is required.

## Receipt and completion

Propose optional ControlObservation (omitempty; nil outside P05/external) in comparisonNativeOutcome, with private Version1, case/subcase/nonce/root and source/binary references; four raw-stat identity pairs, two enrollment path/hash references, endpoint mapping, eight slot results, partial errors and validation result. New identity values remain decimal strings. Preserve it in controller-local state and merge at finalization after BOTH possible subject-outcome assignments; the subject cannot overwrite controller evidence. Existing exclusive0600 outcomes/raw streams/limits persist it; retain exact raw marker/enrollment bytes in subject events without changing their enrollment files. No sidecar. Receipt failure or incomplete observation cannot pass.

Success reaches existing SIGUSR2 then RELEASE/started. Inspection refusal records its original primary, skips Drive/normal started release and enters existing journal/CANCEL handling. Existing Drive failures retain their policy. Barrier cancellation joins product completion before deferred peer finalization; observer never signals/waits a nominated PID.

runInheritedChild (process_ssh_inherited_linux.go:42) keeps sole Start/Wait and direct owned-child TERM/grace/KILL. Peer keeps its already registered Wait. Preserve product join -> peer-release -> release-error-only own-handle Kill -> peer Wait, optional foreground restore and every cause (process-native:663). Controller keeps sole subject Wait, status-reader/capture joins and owned-handle watchdogs. Subject control close/join precedes outcome/FINISHED; late status-close failure remains native status.

Retain product status, observation/controller primary and subsequent cancellation/protocol/capture/cleanup causes separately. No primary replacement, group-wide signal, wait(-1), borrowed close, delayed repair or retry. Reads/callbacks must return; watchdog/SIGKILL does not prove every join, descendant termination or restoration. Existing cooperative lifetime limits remain.

## Finite checks and later selection

Add memory-only TestComparisonNativeProtocol subtests of actual parser/validator/flow: absence/reuse/either or swapped endpoint leakage; malformed/duplicate/oversize payload; marker/enrollment role/hash/argv/root/nonce mismatch; every changed identity component; zombie/dead/exited/reused PID; missing owner endpoint; ENOENT versus EACCES/link incoherence; every error prefix with no later read/Drive; cancellation and validation-before-signal/release; partial receipt surviving both subject loads; refusal plus each product/peer/controller join/cleanup failure. Use finite injected bytes/metadata/channels, no native effect or production scheduler/hook.

A later source assignment binds declared Go/env/hooks, formatting/diff checks and these anchored checks:

- go test -count=1 ./internal/core -run '^TestComparisonNativeProtocol$'
- go vet -all ./internal/core
- go test -c -o NEW_ABSENT_OWNED_BINARY ./internal/core

Native/helper/request activation variables are absent. The anchored test runs only memory regressions; Linux native code is compiled and the separate -c output is NEVER executed. Ordinary commit/hooks and all-four/whole-history review precede any native selection. Bind resulting bytes/modes/head/tree and binary SHA; changed source cannot reuse final04.

A separate finite P05/external selection may later bind argv [BOUND_NEW_BINARY,"-test.run=^TestComparisonProcessNative$/^external$","-test.count=1"], exact CWD, existing selection fields/provider/config/env tuple and new absent root/nonce. Capture whole separate stdout/stderr/native status/signal/duration. Existing helper argv/scripts/three-pipe topology/request files remain. Filtering adds no menu field; unrun subcases gain no proof. First failure stops before another selection; acceptance requires complete raw observations and every owned join, not row return. Static eligibility is not loaded-provider acceptance.

Preserve unavailable-watcher/minimal-output parent fallback and cancellation ownership without launching work now. Original Ruby remains operational; public C before B1. Wider originals, O03/S08/EINTR/EPIPE, loaded specs/encoding/compiled mask, ABI/aarch64/package/notices/mixed/race/full-module/full29/final history remain gates.

## Inputs and release boundary

Complete immutable reads/bindings cover six harness files; process.go, cancellation_linux.go, process_inherited_linux.go, process_inherited_jobcontrol_linux.go, process_pager_linux.go, process_ssh_inherited_linux.go, pager_basic_linux.go, input_wait_linux.go; root AGENTS.md. All15 path/blob/mode/byte/LF/SHA rows remain in this turn's native transcript. [Static eligibility](evidence/go-comparison-native-declared-components-static-acceptance-v1/continuation-v2/acceptance.json) is context only; system202/wal->samezq7/Nix is current disposition, not historical equality.

Full current AGENTS16301B/sessions11612B/lifecycle7942B apply under the [guidance disposition](evidence/go-comparison-native-provider-query-preparation-assignment-v1/current-guidance-disposition-v1/disposition.json); old content equality is FALSE. Documentation/monitor metadata changed since the preceding task, bytes unchanged. No attribution, restoration or sensitivity/config/lifecycle inference. Applicable documentation/handoff/routed guidance applies.

One absent/O_EXCL/O_NOFOLLOW0644 writer, whole descriptor equality and independent full literal/count/LF/SHA/mode/identity readback;19 current document/guidance/portal descriptors and15 immutable bindings are finite before/after controls. State is concurrent/excluded. Report deltas without restoration/global equality. The nested ls-tree search returned native0/empty: NO MATCH, not a failed file read. Historical source/packet/JS/os7/readback/roster/wait/schema/profile/guidance failures and missing streams remain distinct.

Private Data/receipt compatibility requires a matched controller/helper binary; H, mixed binaries and old receipts cannot satisfy this gate. Keep the existing GPL-3.0-only fixture and source notices unchanged; no copied provider algorithm. No product state/schema/migration/CLI/API/pin/package/default/fleet/deployment change. Rollback cannot undo child/input/terminal effects. I2 BLOCKED/full47 unaccepted; held I2/I3/79393/artifact writer/Expected/normalizers/MAIN/LOG/GP-LINUX/other WIP remain excluded. Lead full acceptance, then separately bound source/native assignments; no automatic queue or readiness. Session remains open.
