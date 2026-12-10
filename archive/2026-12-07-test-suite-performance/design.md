# CI optimization plan

Revised 2026-12-07 by architect0. The user has now authorized implementation and
measured CI results for this optimization. Architects own design/measurement
planning only; assigned implementers own application changes and checks. Long
verification follows quick checks, completed commits and mandatory independent
final review. This revision supersedes bounded jitter and cost-weighted ordering.
Affected-path selection is deferred in its entirety. Only this design is current;
supporting notes retain earlier alternatives. The user's December9 instruction
“okay, merge it” now authorizes this initiative's vpsAdminOS changes into
`staging` and vpsAdmin changes into `master`, subject to the integration addendum
below. Earlier no-integration statements remain historical scope boundaries.

## December 10 Incus result: cowsql/SQLite WAL incompatibility

The single focused attempt08c at reviewed1ea reached preseed and failed after
293.07seconds. Its new capture ran once before deletion, succeeded in8.219seconds
and preserved the original TimeoutError. Owner3 retains the hash-bound packet
under `ci-performance-raw/incus-short-1ea7597d5-5/`; original shell lines782–783
record incusd1171 aborting at2026-12-09 23:08:27.566461UTC with
`src/vfs.c:1062: vfsWalWrite: Assertion 'frame != NULL' failed`, followed by
systemd `code=dumped,status=6/ABRT`. At capture, MainPID is0, service result is
core-dump, the socket remains active and the local API probe times out. This
proves that this daemon aborted during startup, minutes before the harness
deadline. Increasing the preseed timeout cannot repair it.

The assertion belongs to **cowsql**, Incus's replicated SQLite dependency:
[v1.15.9 src/vfs.c](https://github.com/cowsql/cowsql/blob/v1.15.9/src/vfs.c#L1011-L1065)
allocates a WAL frame when its header arrives, then assumes the frame exists
when its page arrives. Line1062 is the exact failed assertion. The retained
successful pacman transaction installs Incus7.7.0-1, cowsql1.15.9-1,
SQLite3.55.0-1 and raft0.22.1-1. Official Arch
[Incus7.7.0-1 packaging](https://gitlab.archlinux.org/archlinux/packaging/packages/incus/-/blob/7.7.0-1/PKGBUILD)
depends on cowsql/sqlite and uses the `libsqlite3` build tag;
[cowsql1.15.9-1 packaging](https://gitlab.archlinux.org/archlinux/packaging/packages/cowsql/-/blob/1.15.9-1/PKGBUILD)
uses the corresponding upstream tag and system SQLite.

The upstream source supplies the mechanism:
[SQLite3.54.1 walWriteOneFrame](https://github.com/sqlite/sqlite/blob/version-3.54.1/src/wal.c#L4049-L4064)
writes the header before the page, whereas
[SQLite3.55.0](https://github.com/sqlite/sqlite/blob/version-3.55.0/src/wal.c#L4069-L4097)
writes the page first except for the sync-padding case. A new page-first frame
violates cowsql1.15.9's allocation assumption. Upstream
[Incus issue4622](https://github.com/lxc/incus/issues/4622) reports precisely this
assertion and package combination; another reporter's stack passes through
libcowsql and libsqlite3. That external stack is corroboration, not our guest's
backtrace. The official
[Arch service unit](https://gitlab.archlinux.org/archlinux/packaging/packages/incus/-/blob/7.7.0-1/incus.service)
also declares `incusd waitready --timeout=600` as ExecStartPost, consistent with
the observed start-post state while the daemon has already aborted.

**Conclusion and limits:** the current failure is attributable to the known
cowsql/SQLite3.55 WAL compatibility defect, supported by the exact assertion,
installed versions and independently inspected source. Actual guest library
mapping/build IDs, core and native backtrace were not captured, so this is not
instruction-level proof of its loaded binaries. No additional VM is needed to
identify the responsible component. Earlier f07/013 failures remain matching
timeout symptoms only; their missing daemon journals do not prove this same
cause. The missing nested-KVM/AppArmor warnings do not identify this assertion's
cause. Reviewed vpsAdminOS source/config equality and all prior verification
limits remain as recorded by owner3.

**Minimal next dependency:** repair cowsql's WAL write-order compatibility,
not the test's preseed or deadlines. Upstream
[PR50](https://github.com/cowsql/cowsql/pull/50), inspected at head
`eaffc820115b9baa272e884558c5f047dd2656cd`, proposes allocating the frame on
whichever write arrives first while retaining offset/order/error checks. It
changes `src/vfs.c` and adds existing-suite VFS tests for header-first,
page-first, mixed order, page rewrite/readback and out-of-range frames. On this
read the PR is **open/unmerged**, and Arch's cowsql main packaging still selects
unpatched1.15.9-1. Its author's reported tests are upstream evidence, not checks
we performed or an accepted release.

Recommend that lead select a fixed Arch cowsql package once its patch provenance
is established, or separately release review of this exact backport if waiting
is unsuitable. A backport is a new dependency-change package, not an automatic
test workaround or authority granted here. It must preserve both WAL write
orders and database integrity, have owning cowsql tests/review, and retain every
existing Incus assertion/resource/deadline. No fixed released version has been
established by this inquiry; that package selection is the remaining dependency.
Do not silently downgrade SQLite, remove assertions, skip Arch or rerun unchanged
inputs. Current diagnostics/review stay frozen; no package change, build, check,
VM, restart, publication or merge was performed or released by this brief.
This source-level attribution completes the bounded inquiry.

## Recurring Arch Incus preseed timeout: capture before container cleanup

Current main48384583056/attempt1 at
`0131d33dbbf08c28512dd7fb09579292a189519d` (treec0c4506d), runner3/job148607037092,
fails only `incus/arch#latest`;106 other parents pass. The previous f07 main
48353014597 failed the same command on runner2. Current Livepatch passes and is
a separate result. Owner3's seven failed-test files are retained under
`ci-performance-raw/main-013-48384583056-attempt1/artifact16338125491/os-test-incus__arch-182336db/`;
the old packet is under `main-f07-48353014597-attempt1/artifact16327075816/`.

**Established boundary, not a daemon cause:** `tests/suite/incus/base.nix:205`
passes300seconds to `ct_shell` for `incus admin init --preseed`. OSVM's existing
`shell.rb:349–353` reserves up to5seconds for replies and2seconds before forced
kill, leaving approximately293seconds for the guest command. Current execution
lasts292.69seconds (20:55:45–21:00:37UTC), old execution293.07seconds; both consume
the timeout reply/status124 and raise `OsVm::TimeoutError`. SIGTERM is the
enforced timeout's consequence, not evidence identifying the underlying stall.

The Incus fixture, owning machine/configuration and OSVM/test-runner sources
are unchanged from passed408 through f07 and013. The f07→013 lock is unchanged.
Arch is a runtime input: both failed runs import image `arch/20261205` and install
Incus7.7.0-1 using `pacman -Syu`, independently of the Nix container-template
inputs. Current package installation succeeds in37.04seconds; its device-manager
post-transaction hook reports permission denied, but no evidence connects that
warning to this stall. The preseed only creates a `dir` default storage pool and
the default profile's root disk. It neither creates an Incus network nor fetches
the later Debian image. The parent container has nesting, an ID-mapped range,
static192.168.1.36/24 on lxcbr0 and DNS192.168.1.1; package download and its online
check succeed. These facts do not prove all runtime dependencies healthy.

The setup activates `incus.socket` and accepts socket-or-service active; it does
not establish daemon/API readiness. The current outer ensure deletes/prunes the
container at21:00:37–21:00:41UTC, before standard diagnostics start at21:00:43.
Thus neither failed packet retains Incus's journal or live daemon state at the
stall. No supported service, storage, network, version or timeout correction
follows yet. Do not insert readiness waits, raise deadlines, restart services,
change packages or attribute the failure to host load/OOM/quota.

**Smallest next package, for lead release to owner3:** change only the owning
`tests/suite/incus/base.nix` preseed failure path plus a focused contract spec
under `test-runner/spec/test_runner/` using the existing generated-script/fake-
machine test pattern. Wrap the existing preseed call locally; on its command
failure or recoverable timeout, capture one bounded read-only Incus-local batch
through existing `ct_execute`, before rethrowing the original exception and
allowing the existing ensure to run `cleanup_container`. Do not change the
preseed payload/command or its300-second limit, successful path, later assertions
or cleanup ordering. A diagnostic exception/status must never replace the
primary error or skip cleanup. Existing cleanup failures retain their existing
semantics; do not broaden this into a cleanup refactor.

The fixed capture consists of installed Incus/systemd versions; selected
`systemctl show` properties for exactly `incus.service` and `incus.socket`
(load/active/substate, result, MainPID, exit status, startup timestamps and socket
listen address); the last80 journal entries for those two units; and PID/PPID/
state/wchan/comm for the numeric service MainPID, without argv or environment.
Finally record whether one bounded local `incus query /1.0` completes, discarding
its successful body and retaining only status/bounded error text. This query is
after the failed preseed, never an added readiness gate. It cannot retroactively
prove health during the stall. No arbitrary paths, whole journal, process dump,
unit environment, secrets, database contents, restart or signals are included.
Keep output in the existing machine-shell log with labels/statuses and a total
64KiB cap. Use a single45-second outer diagnostic budget, short bounded inner
commands and no retries; this adds only failure evidence time, not operation
time. Missing tools/units or clipped output must be reported as gaps.

The existing shell interface suffices for the observed failure: replies were
consumed and the following delete succeeded. Do not capture through a dead VM
or after `OsVm::UnrecoverableTimeoutError`, whose ambiguous stream is explicitly
closed by OSVM; log that limitation and preserve the original error. If that
different failure occurs, stop this attempt. The minimum alternate evidence
path would be a fixed guest-side capture in the same preseed invocation before
its outer deadline, requiring a separate justified brief; no second shell,
reconnect, new collector or speculative fallback is part of this package.

**Preparation and verification:** owner3 first proves source/grammar and a
focused fake-machine contract: no capture on success; one capture before
cleanup on recoverable preseed failure; same original exception after capture
failure; skip on unrecoverable timeout/dead machine; fixed command/output/time
bounds; original payload,300-second timeout, all assertions and cleanup retained.
Use the repository's declared test-runner environment and normal hooks, commit
the coherent two-file change, then obtain mandatory independent final review
before any VM run. No repeated broad metadata, historical tests or full suite is
required. Lead releases the costly step only after this preparation/review.

The one future reproduction uses the existing entrypoint, selecting exactly
`incus/arch#latest`, for example `./test-runner.sh test --test-config
tests/test-configs/ci.nix --state-dir <unique-owned-state> -f --jobs 1 -t ci
--prebuild -- 'incus/arch#latest'`. Preserve the existing single8GiB/4CPU tank VM,
10GiB disk, current selected stable kernel and ordinary allocation/prebuild/OOM
limits. Reuse normal binary caches and exact candidate inputs; do not refresh
locks or build an unexpected local kernel. Record commit/tree/lock, actual
selected/booted kernel, VM parameters, image identity, installed packages,
command/result intervals and capture status. The failed parent took449.69seconds
plus preparation; runtime can vary with live Arch inputs, so this is not a
fixed-duration promise. Existing package retry policy and all operation
deadlines stay unchanged, but there is only one selected test invocation and no
automatic rerun. Join and clean its owned VM normally and stop with the terminal
result: failure should supply the missing daemon evidence; success demonstrates
only that attempt and leaves prior failure causation unresolved. Preserve the
passed408 and current106-parent evidence without repeating passing checks.

This is diagnostic preparation, not a behavioral fix or merge release. Owner3
owns implementation/checks and the later approved execution; lead owns release,
review and integration. Architect performed only source/retained-artifact reads
and this design record. Stop at this precise missing state, with no additional
collection or infrastructure campaign.

### Incus preparation: captured source includes ignored development outputs

Metadata-only attempt088 stopped before config preparation or a VM because the
actual `RepositorySource.source_info` for candidate
`1ea7597d5ba37a6a786aa8553c06613e3d3c2c37` reported dirty. The retained root points
to `/nix/store/g20pc44zj175lbk45f4qxm62j8q192rf-source`; this classification is
supported by its captured files, not a symbol/string parsing error.

A read-only comparison against committed tree
`fcda59d4242ddae19d55d98ab9b254ab55b5ddbf` examined3517 tracked tree entries,
including2749 blobs. All tracked paths, types, executable modes and Git blob
hashes match. The8108 extra entries fall under exactly five untracked paths:

| Extra path | Captured type/mode | Entries, including directory itself |
| --- | --- | ---: |
| `.gems/` | directory |5335|
| `test-runner/.gems/` | directory |2770|
| `Gemfile.lock` | regular100644,8023bytes |1|
| `test-runner/Gemfile.lock` | regular100644,4194bytes |1|
| `libosctl/lib/libosctl/native.so` | regular100755,15936bytes |1|

The three file Git blob hashes respectively are
`19d94f5d3b4e44aa366f8b66c3d339d16ffbd130`,
`13a23b77be7b5bbd31009c6b647c78fc797c5067`, and
`d4b9704d9e03774085c7a023ab6c49e1a1e47e33`.
Read-only `git check-ignore -v` binds these to root `.gitignore:4,12`,
`test-runner/.gitignore:1` and `libosctl/.gitignore:8`. Ignoring them explains
clean worktree status but does not exclude them from this captured source.
`RepositorySource#snapshot_dirty_state` deliberately uses `ls-files --others`
without `--exclude-standard`, so these extras suffice to make dirty true.
No product or source-identity defect is established. The comparison wrote no
Git index, objects or source, and disclosed no file contents.

**One preparation remedy for lead release:** owner3 uses a fresh session-owned
checkout of the same reviewed commit, leaving the current checkout, its gems,
locks/native extension and retained roots untouched. Use the already rooted
packaged `bin/test-runner` context and existing `RepositorySource`/`NixCli`
interfaces; do not bootstrap a development shell or copy these five artifacts
into the execution checkout. The packaged binary is the existing final exec
target of `test-runner.sh`; bind its normal `TEST_RUNNER_REPO_ROOT` and revision
to the new exact checkout and keep the same test/config/system arguments. This
reuses the established runner without another wrapper build/output directory
inside the source being captured. No hook bypass or new commit is required for
unchanged reviewed bodies; normal workspace checkout ownership rules still apply.

Re-enter the existing metadata guard once on that clean execution source before
any config/test work, retaining its exact source_info and root. Require actual
dirty=false and the same reviewed revision; stop on a new mismatch without
falsifying metadata or changing `RepositorySource`. Then the already accepted
cache/root/runtime preparation can continue under lead release. This is a
source-capture remedy, not a new verification campaign or permission to launch
the still-unrun selected Incus test. Architect performed comparisons and recorded
this clarification only; owner3 performs any released checkout/preparation.

## Post-merge Livepatch cleanup failure: deciding evidence before a fix

Run48353015088/attempt1 at mergedf07, busy-transition/intel row148481526502
on runner2, is a different failure from the earlier406 startup failure. Owner1's
[retained sequence](ci-performance-raw/livepatch-staging-f07-48353015088-attempt1/sequence-summary.json)
shows startup success in1.21s, seven forward loads and seven reverse disables/
removals,14 progress and16 snapshot commands succeeding. The final snapshot at
17:01:53UTC reports forkExec24000. Cleanup immediately fails in0.17s. Its deciding
record names forkExec, stage`command`, commandRead=true, expected and observed
PID/PGID2454/startTime3803, observed stateR, and both command tokens absent.
Command length/content was not captured; empty and nonempty mismatching command
lines cannot be distinguished. Startup-only capture is correctly absent because
startup succeeded. The43/44 row result and failed closure remain failures.

Exactf07 `tests/suite/kernel/livepatch-set/workload.nix` rules out a deliberate
worker exec as the helper's normal mechanism: `run_fork_exec` uses synchronous
`subprocess.run([TRUE])`, so `true` replaces a child, not the recorded session-
leading worker. The worker itself loops, notices STATE/stop and returns through
the existing entrypoint. Cleanup touches stop before classifying. This source
ordering does not prove when this particular worker observed the stop file.

`process_state` already accepts matching-identity Z/X as exited at either stat
read and treats a disappearing proc entry as gone. A same-identity live stat
with absent command tokens remains foreign. Existing `generic-safety.sh` tests
explicitly require empty live argv to be foreign; its real-child case waits
until Z before invoking the classifier, so it does not exercise the transition
into exit. A transient empty command line while an owned process exits, before
the sampled state becomes Z, is a plausible explanation still unproved for this
failure. A nonempty changed command line remains possible. Do not equate stateR
with a proven running userspace command, PID reuse, OOM or harmless flakiness.

### Reproduced exit window: narrow correction for lead release

Owner1's one-shot081 completed successfully with the real rooted f07 helper,
Python3.13.18 and coreutils9.11. The
[observation receipt](ci-performance-raw/livepatch-staging-f07-48353015088-attempt1/exit-observation-result-interface1.json)
records the first natural forkExec worker exit: both deciding stat samples have
matching PID/PGID2770271/startTime344261800 and stateR; the intervening raw command
read has zero bytes. The unchanged classifier returns foreign, then the worker
exits0. Observation took0.2027seconds, sent no signals and joined every child.
The actual worker/classifier remained unchanged apart from temporary STATE
placement. This establishes a helper correctness gap during natural exit. It
does not establish the saved CI command's byte length or explain the earlier406
startup failure. Preparation provenance remains in the adjacent
`preparation-interface1.json`; no repeated race observation is needed.

**Recommend a two-file correction**, owned by implementer1 after its current
packet is complete and the lead releases implementation:

- `tests/suite/kernel/livepatch-set/workload.nix`: keep the existing raw cmdline
  bytes before splitting into tokens. After both existing stat identity checks
  and terminal-state checks, return a distinct internal `unresolved` state only
  when the raw byte string is exactly empty. A NUL-only or otherwise nonempty
  command without the required tokens remains foreign. Preserve the same reads,
  their order and exception handling. Do not reread proc for this decision or
  infer that matching stat identity makes the process owned.
- `tools/livepatch/tests/generic-safety.sh`: extend the existing classifier and
  cleanup cases to prove this passive state and its boundaries; use the actual
  newly generated helper as the existing argument7. Retain the existing test
  producer/package bindings and userspace-only fixture boundary. No new framework,
  workload dimensions, fixtures, CI selection or public schema is required.

`unresolved` means neither owned nor proven exited. The cleanup loops already
wait for nonforeign/nongone states; make that intent clear beside the code, without
adding another loop or timeout. After requesting stop, an unresolved worker may
be observed again during the existing20-second grace and5-second final wait,
at the existing50ms interval. It must never enter the SIGTERM branch: only a
fresh classifier result of owned permits the existing signal. No state or prior
ownership may be cached to bypass that check. A later identity mismatch or
nonempty command mismatch remains foreign and aborts cleanup in either phase.
Persistent unresolved state exhausts the existing budget and fails, preserving
state files and omitting the cleanup receipt. Z/X retains its existing exited
classification; successful cleanup still requires **all workers gone**, which
is stricter than merely observing terminal states. No early removal of workload
paths or success on an empty cmdline is allowed.

Start, initial snapshot, readiness, snapshot and progress continue requiring
owned. They must reject unresolved even if counters exist and are positive.
Keep the primary-startup-exception preservation, partial-cleanup behavior,
foreign diagnostics and no-content-disclosure rules unchanged. The new state is
internal to this helper; command names, JSON receipts, worker arguments, PID
records, deadlines, signal choice and workload operations remain unchanged.
No additional diagnostic fields or raw argv/environment/owner-token output are
needed for this correction.

**Acceptance and quick proof:** extend and run the existing generic-safety
matrix once against the candidate helper, followed by its normal owning hooks.
The deterministic regression must exercise the actual classifier and cleanup
together with controlled proc samples/clock: matching live empty command,
matching Z/X, then gone must finish without a signal or premature receipt.
Include persistent empty command through25seconds, empty command in the final
phase, later identity reuse or nonempty token mismatch, and mixed records where
only freshly owned workers may receive SIGTERM. Assert failure retains paths,
success removes them only after all gone, and every wait uses the unchanged
budget/interval. Keep wrong PID/PGID/startTime, permission/malformed-read and
foreign/no-signal controls; add exact-empty versus NUL-only/nonempty controls
and assert the decision uses only the existing two stat reads and one cmdline
read. Extend existing startup/snapshot/progress rejection checks to unresolved.

The existing single real-child natural-exit test may classify before reaping
instead of deliberately waiting for Z first. Within its existing short bound,
owned/unresolved can precede exited; foreign is an error. Require eventual
terminal observation and successful reap, but do not require the transient race
to occur or add iterations/delays. The retained one-shot proves that mechanism;
deterministic cases establish the proposed policy. Existing startup-capture and
primary-error controls must remain green. This is a finite userspace quick
matrix, not a repeat of qualification or a guest/kernel build. Reuse prepared
runtime dependencies; generate the candidate helper from its actual source and
record/root it rather than accidentally testing the old f07 executable.

Lead owns the implementation release, independent affected review and any
publication/integration decision. No new merge is authorized here; f07/e269
remain merged defaults. On failed quick proof or a wider required change, retain
the candidate/evidence and return the specific gap without weakening guards or
rerunning a qualification row. Recovery before integration is simply to leave
the existing defaults unchanged. No CI/VM/race-replay campaign follows from this
brief, and passing these checks must not be described as proving the old CI
failure's cause or qualifying livepatch behavior.

### Completed deciding observation and fixture-preparation boundary

Lead has released one owner1-owned, disposable local extension of the **existing
helper test pattern**. The first preflight found the retained generated helper
but neither its configured Python nor TRUE executable. It created no observation
child or STATE, so it supplies no result about the exit hypothesis. The reason
and time of those missing dependencies remain unknown. The following bounded
fixture preparation supersedes the earlier instruction to stop on that missing
input; it does not authorize system, kernel or VM builds.

**Existing producer and exact bindings.** At f07, the qualification check already
imports `tests/suite/kernel/livepatch-set/workload.nix` and selects the first
package of its first module (`os/livepatches/tests/default.nix:115–119`). Its
caller binds `pkgs = import nixpkgs { inherit system; }`
(`nix/flake/checks/livepatch.nix:16`). Owner1 can select that same component
directly, without forcing the qualification check, NixOS or a test machine:

```nix
let
  source = builtins.getFlake
    "git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=f07dfccace52119c46da1981bddf4d8777692a1c";
  pkgs = import source.inputs.nixpkgs { system = "x86_64-linux"; };
  module = import (source.outPath + "/tests/suite/kernel/livepatch-set/workload.nix") {
    inherit pkgs;
  };
in
builtins.head (builtins.head module.modules).environment.systemPackages
```

This is the existing `pkgs.writeTextFile` helper producer, not a new wrapper or
test framework. Its shebang and TRUE constant come from real `pkgs.python3` and
`pkgs.coreutils`. Do not edit the retained helper, substitute ambient executables,
mock `pkgs`, import a full system, select the whole historical safety matrix or
refresh inputs. Record source revision/lock and require the workload source SHA256
`307f9f8b7c9bf5ebf22f03a0e8e6e23a786f5442c077814aa33fb0c6d3742940`.
The newly rendered helper need not have the old fixture's hash; record its actual
hash and both selected runtime paths. This preserves the source and owning quick
fixture binding, not the failed guest's complete environment.

Owner1 owns one fresh monitored command covering preparation and the existing
observation. Before realization, inspect the selected derivation graph and dry
plan; stop if it includes a kernel, livepatch module, NixOS/system/VM output or
another check instead of the helper and ordinary userspace dependencies. Build
only this selected component with a unique, initially absent `--out-link` under
the verified ignored/untracked attempt directory, for example
`ci-performance-raw/livepatch-staging-f07-48353015088-attempt1/exit-observation-fixture-result`.
Keep that indirect GC root through the observation and receipt. Resolve its
`bin/livepatch-generic-workload` to a regular executable and verify its embedded
Python and TRUE paths are executable and retained in the rooted runtime closure
before starting any child. Use that Python for the probe. Stop on any source,
graph, realization or runtime-preflight failure; no retry or expanded bound.
Preparation time is reported separately from the unchanged 50-exit/30-second
observation bound. No production source, default branch or CI mutation is needed.

Create only a test-owned child/session using the actual `worker("forkExec")`
body and its synchronous TRUE child operation, with STATE/counters in a unique
temporary directory. Preserve the `worker`/`forkExec` tokens on that child and
record its exact PID/PGID/startTime. After readiness/progress, request natural
exit through its test-owned stop file. Invoke the unchanged `process_state`
through the transition **before reaping**, rather than waiting for Z first.
Observe the same underlying reads without injecting delays or fabricated data:
first/second stat identity/state, command-byte length and token-match booleans,
classifier result and eventual exit status. Keep argv content, environment and
owner tokens out of output; no new `/proc` reads may be presented as the deciding
sample. Retain the host/kernel/helper identity so a local outcome is not called
a reproduction of the exact runner2 environment.

Bound this to one sequential child at a time, at most50 natural exits or30seconds
total, whichever comes first; stop on the first captured matching-identity
live-state/empty-command foreign result. This is a bounded race observation,
not an iteration/parameter search. Always join/reap the created children and
report any cleanup problem; no signals to unverified PIDs/groups, no cgroups,
namespaces, machine reservation, real workload service or host profiling. The
test parent owns any necessary disposable-child teardown. A positive result
establishes that the unchanged classifier can reject a known naturally exiting
worker; it still does not prove the retained CI command was empty. A negative
result does not disprove a rare exit window and must end this local attempt.

Keep the existing deterministic negative cases as constraints: mismatched PID,
PGID/startTime or nonempty missing tokens stay foreign; empty live command is
never signal-eligible or accepted as readiness/progress. Successful cleanup
still requires disappearance and retained timeouts. No change to those rules,
new grace delay, retry or signal choice is authorized by this design triage.

If the bounded check supplies no deciding evidence, the next minimal evidence
addition is only command-byte length (or an explicit empty flag) from the **same
already-read bytes** in the existing mismatch diagnostic, with the current
classification untouched and a focused no-extra-read/no-content-leak test. It
would distinguish the two outstanding cases on the next independently justified
execution; it does not justify a44-row rerun to obtain green. Any behavior fix
requires the lead's subsequent evidence-based release. Only the bounded local
observation and fixture preparation above are released; no production fix or
integration action is authorized by this brief. Owner1 retains execution/
fix ownership; architect is available for interpretation after that result.

## December 9 integration: evidence reuse across fresh targets

The approved repository/target set covers patch-equivalent rebases; routine
preparation needs no new user approval. Owners prove the final patch/range,
logical history and migration/pin disposition and run applicable final-head
quick checks. Lead owns review reuse or affected review, target freshness,
short merge claims, fast-forward integration and remote proof. Each repository
can finish independently. This record neither merges nor claims a branch ready
while its stated checks remain pending.

Retain OS full48206835624/attempt2 at408 onf2b3 (107parents/299scripts) and
consumer full47937241020 at72d2 onc45 (125parents/145scripts) as evidence for
their actual tested inputs. Their observed timing gains remain attributed to
those runs, not to unmeasured rebased heads. A dependency change does not by
itself require another full run; disjoint source changes do not prove identical
evaluated packages. Select only checks that resolve the actual new interaction.
Consumer provider d1 stays pinned; OS integration does not require adopting408
or a later OS head in vpsAdmin.

Review reuse is separate from verification reuse. Preserve the existing review
reports and complete-series conclusions. A mechanical refresh may use the
installed certified-equivalence route only with its required reconstruction,
exact-range/reviewer binding and migration conclusion; substantive new baseline
behavior or unresolved interactions require focused independent review of the
affected boundary. Lead decides that route after the owners' final receipts;
this evidence addendum itself triggers no new review.

### vpsAdminOS: retain full proof and evaluate the changed container inputs

Owner1 rebased the seven reviewed feature commits from408/f2b3 onto
`df9ccc94642bc9daa5942624403e30e989c4b617` (tree36b09d95), producing clean
`f07dfccace52119c46da1981bddf4d8777692a1c` (tree825d4aed). All seven range-diff
rows are `=` without conflicts; the old/new final-tree difference is exactly
the target's `flake.lock`. The coherent history has no migrations or feature
pin stream; experimental e91/95 changes remain excluded.

The target contains the earlier containerStable update and nixpkgsUnstable
c555305→f13cc226. Owner1 traced them to the26.11/unstable container outputs,
release fixtures, module/template evaluators and persistence checks. The generated
guest lock copies the root input graph, so even stable image provenance/store
identity can change. Primary nixpkgs, kernel selectors and build definitions are
unchanged. Native NixOS resolver cases use the separate pinned22.11/24.05 repository
images; do not claim those test the new local templates. Exact-target
48335012299/attempt1 passed its detection plus eight kernel jobs: useful kernel
build evidence, not native-container or compatibility proof.

Recommend **no additional107-parent VM run** for this rebase. The initial
canonical-matrix selection and1–3minute estimate were too broad: owner1's
512.61-second snapshot showed the first module evaluation still computing
(about97%CPU), with no completed JSON or persistence receipt. That expression
can force roughly26 full configurations including historical releases/aliases.
Elapsed work is not proof that any particular assertion passed. There is no
observed new failure to justify a baseline requalification campaign.

**Superseding minimal batch:** reuse existing expression interfaces with
import-from-derivation disabled, without editing their source:

1. `tests/nixos-container-templates-eval.nix`, projecting `v: v.inputLocks`.
   Keep all generated-lock assertions because every variant copies the changed
   root graph; this forces rendered text/lock checks, not guest/image/tarball
   derivations or the aliases matrix.
2. `tests/nixos-container-standalone-eval.nix`, projecting
   `v: { stable = v."26.11"; unstable = v.unstable; }`. These are the two actual
   changed-input module/toplevel evaluations. Export selector/alias logic is
   unchanged, so do not repeat the four-selector configurations per release.
3. Directly import the existing `tests/nixos-container-persistence-eval.nix`
   function with the existing persistence fixture and current inputs, selecting
   only `assertions.releases.unstable` fields `ordinary`, `legacyOrder`,
   `promotion` and `alternatives`. These retain ordinary-baseline equivalence,
   allocation ordering, persistent mount promotion and sysusers/userborn
   compatibility on the changed input. Do not select through the flake check's
   passthru: its outer `deepSeq evaluation.assertions` forces every release.

The remaining historical releases, grouped syntax, unsupported/alias matrix,
image-repository/tarball mapping and full persistence topology controls exercise
unchanged implementation and need not be repeated for these two target input
bumps. The template source and primary package/kernel inputs are unchanged.
Retain previous proof within its inputs and leave broader new-baseline runtime
coverage to normal default-push CI; this narrow bridge is not a claim that all
new upstream behavior has been requalified.

Lead may explicitly stop the superseded batch, reconcile its owned processes,
and record it as scope-interrupted with no assertion result, not a failed check.
Do not edit its running wrapper or launch the replacement until it is joined.
Keep normal final-head hooks/format/syntax. The replacement is a finite set of
two toplevel evaluations, lock text and selected persistence assertions; expect
minutes, without repeating the disproved1–3minute promise or adding a timeout
as a substitute for scope. Stop after these named results. A real failure,
unexpected realization or changed feature contract returns the precise gap to
owner1; it does not authorize full CI by default.

After those checks and accepted review reuse/affected review, combine the old408
full107/299 pass with the proved unchanged feature patches, target kernel-build
pass and new-input evaluation. That is sufficient for the bounded integration;
it is not a new-image runtime qualification or identical-derivation assertion.
No additional performance baseline, guest rebuild or Livepatch campaign is
needed. Owner1 records actual final-head check receipts before readiness; retain
the independent unresolved Livepatch startup cause and prior artifact limits.

### vpsAdmin: retain full proof and check the changed dependency boundary

Owner0's target is `d0d4d39c0a9e101a65b004521e778ada964ed53f`, following
3a0960/d0d4 dependency updates afterc45. The14-file target delta does not overlap
the feature's17 files/provider lock, but packaged runtime inputs do change:
nodectld DRb2.2.3→2.3.0 and REXML3.4.5→3.4.6, plus Prism/tool dependencies in
other component locks. The bounded exact-target CI lookup returned no runs or
check results; there is no new-target green result to cite. Owner0's clean final
head is `e2695108ef76208eb40a149d742ef1e07a5840f0` (treee905e2da). Both feature
range-diff rows and ordered stable patch IDs match72d2 without conflicts; the
provider lock is byte-identical with d1 pinned. Two coherent commits retain one
provider stream, with no migrations or obsolete history.

Recommend **no additional125-parent VM campaign** for this rebase. Close the
named gaps with one quick batch on the equivalent final head:

- Recheck actual125/145 selection, the14 cost overrides/defaults, unchanged
  resource/script records and exact d1 provider pin; preserve normal hooks and
  the final range/history/migration proof. Reuse the retained72d2 shared-runner
  CLI/pass-through/capture proof: provider d1, the consumer lockfile and both
  feature patches are unchanged, and the metadata comparison passed. The old
  runner executable being garbage-collected does not invalidate that proof or
  create a reason to restore it for a repeat. This reuse does not replace the
  application CLI/load checks against the changed component bundles below.
- Run the existing `libnodectld/spec/nodectld/dns_status_spec.rb` against the
  refreshed packaged dependency versions. Its positive DNSSEC XML and malformed/
  HTTP-error cases cover the changed REXML use. The component development bundle
  resolves separately, so assert loaded REXML3.4.6 and DRb2.3.0; an old dev-bundle
  pass is not the required new-package evidence. Use the existing test setup;
  introduce no replacement harness or guest workload.
- Check the refreshed runtime can load `drb/drb`, `pry-remote` and REXML and use
  the existing CLI/help smoke where applicable. DRb's identified caller is
  remote Pry, not the scheduler; no interactive remote-debugging campaign is
  needed. This is load/API compatibility evidence, not proof of every DRb
  interaction. Check the refreshed packaged API/tool dependency context too:
  an unchanged component-development bundle does not exercise new packaged
  DRb/Prism. A bounded load of the updated dependencies and their existing
  owning tooling/library entry points resolves that load boundary. Prism is
  transitive testing/lint tooling, not an established direct product business
  path; introduce no new business-flow test or full API campaign for it.
- Evaluate the production WebUI dependency list with its existing `noDev=true`
  filter to confirm that the only changed PHPUnit/coverage development packages
  are excluded. This does not claim the entire package/store identity unchanged
  merely because production dependencies match.

The focused checks should take seconds to a few minutes after the existing
environment is ready; dependency/environment setup may add time and is not
measured here. Stop the batch after these checks and normal hooks pass. If the
required new versions cannot be exercised, or a parser/load/filter check fails,
return that exact gap for correction before integration; do not silently reuse
the old bundle or expand to full CI as an environment workaround. With these
checks, patch equivalence and accepted affected review/reuse, the prior qualified
125/145 feature result supplies sufficient remaining coverage for this bounded
merge. It remains a historical result, not a green run on the new SHA. Owner0
records final heads/commands/results; completion need not wait for OS preparation.

## December 9 runner1 failure: cause and recovery boundary

Owner2's service-journal evidence identifies a host-side cause for interrupted
full CI48188755744/attempt1/native147924037434 on runner1/ID10650. At
01:19:30.120030UTC, `Runner.Listener` PID4024673 raised an unhandled
`System.IO.IOException: Disk quota exceeded` while writing its exact diagnostic
file `Runner_20261209-001717-utc.log`; systemd recorded SIGABRT at
01:19:30.164433UTC. Repeated listener startup attempts then failed on the same
quota error. This supports log-storage exhaustion followed by managed process
abort and lost runner communication. The provider's generic communication-loss
annotation alone did not identify this mechanism.

No kernel or oomd events were found in the covered00:10–01:25UTC journal window;
the host boot remained continuous from October18. Signal6 is not a kernel OOM
kill, and the historical82.8GiB service peak does not prove memory exhaustion.
A managed allocation failure would require its own memory exception/stack;
the observed exception is a failed file write. No concrete network/provider
error has been established, so a GitHub-status history read adds no useful
discriminator here and was not performed. This does not claim that GitHub had
no coincident fault; the actual local abort already explains the lost listener.

### Deciding storage history through the existing monitoring route

The subsequent documented Prometheus read resolves the exact storage limit
without parent SSH. The canonical access guide was read in full; only its
existing TLS/private-curl-config route was used, without exposing credentials.
Configuration's node labels and `osctl-exporter`'s container dataset collector
define the exact selector: `job="nodes"`, `fqdn="node2.stg.vpsfree.cz"`,
`pool="tank"`, `id="27535"`, `dataset="tank/ct/27535"`. The returned instance
is `node2.stg.vpsfree.cz:9101`, with relative dataset name `/`. Two queries were
sufficient: one00:10–01:50UTC range at60-second resolution and one current
instant; both used20-second server timeouts and bounded response sizes.

| Observation on December9 UTC | Dataset reference quota | Referenced / available |
| --- | ---: | --- |
|00:17, shortly before the job |240GiB |180,773,792,112 /76,924,245,648 bytes |
|01:10 through01:43,34 samples |240GiB |Available0 in every sample |
|01:43, last old-limit sample |240GiB |257,956,954,896 /0 bytes |
|01:44, first raised-limit sample |264GiB |257,957,699,664 /25,510,141,872 bytes |
|08:58:56, current query |264GiB |182.669 /81.331GiB |

The limit changed from257,698,037,760 to283,467,841,536 bytes, an increase of
24GiB. Dataset `quota` was0 (no limit at that property), and reported
used-by-snapshots/children were0 throughout the range and at the current read.
The measured240GiB **refquota exhaustion** aligns with the failed file writes;
the increase and restored availability align with owner2's last quota error at
01:43:00 and successful connection/listening at01:43:08. This is a sampled
timeline, not a second-precise property-change audit or proof of its actor.
It does not imply the physical parent pool was full or all possible user/group
quotas were inspected. Those are no longer prerequisites to identify this
observed reference-limit failure.

Owner2 additionally found the named GC service reporting100% `/nix/store`
usage at01:40:30, then failing on a Nix database SQLite disk-I/O error. That
failed GC did not establish recovery. There were242 actual quota messages in
the bounded service history; the693 restart counter is not a failure count.
The listener subsequently completed other jobs. Who increased the quota and
what later reduced referenced space remain unknown; no extra audit campaign
is needed to establish the immediate cause or restored limit.

Raw responses are retained, ignored and untracked:
[historical dataset metrics](ci-performance-raw/runner1-storage-metrics-20261209.json)
and [current dataset metrics](ci-performance-raw/runner1-storage-metrics-20261209-current.json).
No additional query, host connection, mutation or instrumentation follows.

Owner2's current snapshot identifies runner1 as LXC, with both relevant paths on
`tank/ct/27535[/private]`. Current264GiB total/183GiB used/82GiB available and3%
inode use are not historical quota evidence. The listener was active by08:45UTC;
there is no immediate need to restart it based on that snapshot. No QEMU or
recorded Worker4024701 remained, all15 recorded virtiofsd PIDs were absent, and
the bounded process/FD scan found no exact failed-state references. That supports
current quiescence, not successful historical teardown. The retained failed-state
directory occupies26,491,793,408 allocated bytes (about24.67GiB), including14
sparse images with link count1. Preserve its logs, configs, results and any roots;
potential image reclaim requires a separate exact ownership/mount safety release.
The diagnostic directory is only about64MiB, so deleting diagnostic history is
not a justified default repair. Snapshot retention can limit actual ZFS reclaim.

### Supported parent-storage dependency

Existing configuration at `d1f0f6ebca5e0171aa6e758f16e2a772c37462aa`
(`vpsfree-cz-configuration` retained origin/master) supplies a concrete route:
`cluster/org.vpsadminos/cluster.nix` binds hostname/IP to container27535;
`data/vpsadmin/containers.nix` maps `gh-runner1.int.vpsadminos.org` to
`node2.stg.vpsfree.cz`, node401; that node's module identifies the hypervisor
and172.16.0.67 address. Confctl's `MachineControl#ssh_args` explicitly uses root
on the configured target. This is a source-backed route, not proof the container
has not moved since the retained inventory.

Lead authorized owner2 to make one bounded ordinary SSH read on that exact parent
with existing access and strict host-key checking. Verify live hostname and
container27535's pool/dataset first; stop on stale mapping or access failure,
without alternate hosts, users, key searches or installed tools. Inspect the
exact dataset's enforced quota/refquota, used/referenced/available and snapshot
space, plus applicable user/group byte/object limits. Derive the container's
actual UID/GID maps before translating guest994/992 into host quota identities.
No peer-container inventory or resource mutation is needed. The required result
is the actual limit/type/usage and reclaim implication, or the exact denied route;
absence of a ZFS binary inside LXC is no longer the access boundary.

The one strict parent SSH attempt exited255 **before authentication or remote
commands**: no ED25519 host key is known for `node2.stg.vpsfree.cz`, and host-key
verification failed. Owner2 retained the exact argv/error in
`parent-quota-receipt.json`. There was no bypass, key addition, alternate
host/address/user or retry. Live parent/container binding, mapped user IDs and
the exact quota/snapshot values therefore remain unverified.

This is the concrete remaining dependency: the infrastructure owner must supply
or provision the verified public ED25519 host key through the existing trusted
SSH configuration, confirming that it belongs to `node2.stg.vpsfree.cz`. An
unverified scan or disabling host-key checking is not a substitute; private
credentials are neither requested nor needed by this brief. Once trust is
established, lead can release the same one bounded identity/quota read to owner2.
That SSH route remains unavailable, but the subsequent monitoring evidence
above resolves quota type/value and restoration without it. Trusted-key
provision is therefore not a prerequisite for this cause conclusion or a
separately released cleanup inside the already-accessible runner container.
No duplicate host collection is assigned to the architect. Source/consumer
identities and earlier failure limits remain unchanged; the Livepatch startup
failure is separately unresolved.

### Bounded public host-key lookup result

The normal local trust route was checked without connecting or editing SSH
configuration. Effective `ssh -G -l root node2.stg.vpsfree.cz` selects hostname
`node2.stg.vpsfree.cz`, port22, user known-hosts files
`/home/aither/.ssh/known_hosts` and `known_hosts2`, and global
`/etc/ssh/ssh_known_hosts`; no HostKeyAlias or KnownHostsCommand is configured,
and VerifyHostKeyDNS is false. Exact `ssh-keygen -F` lookups for the canonical
hostname and configured172.16.0.67, including their explicit port22 forms, found
no entries in either existing file; `known_hosts2` does not exist. Thus no
pre-existing matching host key or matching CA entry was available for an alias.

At the same retained configuration revision, the public-key filename inventory
and scoped host-key/knownHosts/CA/SSHFP/fingerprint searches in `data`, `modules`,
`configs`, `docs` and the node2 module found no authoritative host-trust source.
`data/ssh-keys.nix` is a login-authorized-key inventory, not this server's host
identity. No private-key or credential path was searched. No verified fingerprint
can be supplied from these sources and no temporary known-hosts entry was made.
The required input remains the infrastructure owner's verified public host key
or independently authenticated fingerprint for this exact node. An untrusted
network scan cannot resolve that trust gap.

### Repair safety and the next verification gate

Use the identified constraint to choose the smallest sufficient recovery. The
current active listener needs no ritual restart. If reclaim is needed, preserve
the captured failure evidence and review only the exact failed job's disposable
images, with fresh process/FD/mount checks and the parent's snapshot/reclaim
implications. Do not remove config symlinks, logs, results, root registrations,
peer jobs or shared store paths. A quota adjustment, shared-data removal or
runner restart is a separate lead-owned repair release, not implied by this
read-only investigation. Use existing owning configuration/operations paths;
no resource-default, cleanup-daemon or infrastructure redesign is proposed.

The quota increase, current81.331GiB available and successful later listener/jobs
establish that the immediate storage fault has cleared. No further quota increase
or runner restart is justified by this evidence. The smallest remaining candidate
housekeeping is lead-released reclaim of the exact14 failed-run images after
fresh quiescence/mount checks, retaining all other evidence and roots. The
24.67GiB allocated failed-state total is not a promised ZFS space gain; verify
actual availability afterward and stop if ownership, mounts or retention are
uncertain. Snapshot usage was0 at observation, not an irrevocable future fact.
This reclaim gives headroom without changing test memory/CPU/prebuild resources.
Current free space does not prove the full suite's peak requirement; report that
residual risk rather than invent a minimum or guarantee. Lead can settle the
single full-verification release from the recovered listener, actual headroom
and exact failed-job cleanup evidence; parent SSH access is no longer the gate.

After the concrete storage-health gap is addressed, recommend one necessary
full107-parent/299-script verification at the then-selected reviewed source
(currently published408, with the diagnostic addition distinguished from
measured406). The interrupted406 run provides no full-concurrency result and
no completed runtime measurement; its partial successes do not replace missing
coverage. Reuse unchanged review/quick/focused/supporting evidence within its
actual source/input scope and use the existing ordinary workflow, with no
duplicate manual/push run, new baseline or A/B campaign. Keep fixed runner
resources and prebuild limits, let the selected ordinary allocation finish,
and compare a completed full observation with the retained full baseline on
that actual worker. Expected cost remains several hours plus queue/cache
variation; no speedup is promised. Stop the batch at that terminal result,
retain original infrastructure and Livepatch failures, and diagnose any new
failure before another separately justified action. Lead owns release,
registration and execution; this section launches nothing.

## December 9 livepatch failure: diagnostic-only correction proposal

Supporting run48188755809/attempt1 at406 failed one aged-transition/intel row
after successful preparation/boot. Owner1 established that startup's original
exception was replaced by `worker identity changed during cleanup`; retained
artifacts omit workload state and the actual conflicting identities. This does
not establish why startup failed, why identity differed, or any connection to
the CPU-view/NFS changes. The missing row result also causes closure failure.
Across44 rows,43 succeeded and one failed; aggregate job totals are45success,
2failure and1skipped, including that dependent closure failure. Main full
CI48188755744 remains untouched at frozen406.

The smallest useful correction is confined to
`tests/suite/kernel/livepatch-set/workload.nix` and its existing generated-helper
tests in `tools/livepatch/tests/generic-safety.sh`. Lead may release implementation
after owner1 completes the causal packet; this proposal launches nothing.

1. In `start()`'s existing exception handler, retain the original exception and
   traceback. Attempt the existing `cleanup(allow_partial=True)` exactly once
   inside a nested handler; if cleanup fails, emit it as a secondary error, then
   re-raise the original startup exception. Diagnostic failures must likewise
   never replace it. Preserve propagation of non-`Exception` control-flow errors
   through the existing entrypoint. A failed startup still exits unsuccessfully;
   failed cleanup must never emit a successful cleanup receipt.
2. Before cleanup can remove workload files, emit a small failure-only snapshot
   to stderr: original error type/message, expected worker identities from the
   in-memory records and `pids.json`, plus `error.<dimension>` and log tails for
   the six fixed dimensions. Restrict reads to those known regular files under
   STATE, do not follow symlinks, and mark missing/unreadable/truncated evidence.
   Cap each file at8KiB and the file payload at128KiB; do not dump arbitrary
   paths, environments or owner tokens. This is diagnostic text in existing
   logs, not a new persistent artifact schema, service or collection framework.
3. When the existing identity classifier detects a mismatch, report the dimension,
   expected PID/PGID/startTime and the observed stat fields from the actual
   deciding read, distinguishing the first and second stat checks. Include only
   the existing worker/dimension command-token match facts, not arbitrary argv
   or unrelated process data. Preserve current classification exactly: the
   command check is token membership, not newly strengthened exact-argv matching.
   If a command read was not reached, say so. Do not reread `/proc` afterward
   and label that later state as the failed comparison. Best-effort emission
   must not turn a foreign/gone/exited process into an owned one.

The existing shell transcript captures helper stderr, and `.github/workflows/
livepatch.yml` uploads the profile directory on a failed row before profile
cleanup. Use that established path; no workflow, global machine diagnostics,
result validator or success-result schema change is needed. Emit before partial
cleanup because successful cleanup removes STATE; the observed failing guard
left it present, but future failures need not. Retain the current30-second
startup command,15-second readiness deadline,20+5-second cleanup waits,
identity rechecks, signal selection and fail-closed behavior. In particular,
never signal a mismatching process to make cleanup pass, suppress the error,
retry startup, extend a timeout or fabricate the missing successful row result.

Meaningful quick proof extends the existing generated-executable matrix with
startup failure plus successful cleanup, startup plus cleanup failure, capture
failure, missing/partial files and non-Exception propagation. Assert that the
same original exception remains primary, both errors are visible when present,
cleanup is attempted once, and startup never succeeds in these cases. Exercise
first-stat/second-stat/token mismatches with known distinct observations and
assert diagnostics report the deciding values; retain no-foreign-signal and
gone/exited/owned classification cases. Verify caps/symlink refusal and unchanged
successful stdout/result behavior. These are local mock/disposable-file proofs,
not reproduction of the observed live failure. Normal applicable formatting,
quick checks, commit and affected independent final review still apply.

Compatibility is diagnostic-only: no workload dimensions, progress/aging,
livepatch semantic coverage, ownership format, signal or success JSON changes;
consumer72d2/provider d1 remains unchanged. The new helper derivation would be
a distinct input and must not be attributed to currently running406. No costly
CI, automatic failing-row rerun, publication-triggered duplicate, new baseline
or success-row campaign follows this brief. Keep a reviewed correction local
while the current batch finishes. The next justified ordinary verification
using that correction can retain these diagnostics if failure recurs; a separate
targeted runtime trigger requires the lead's explicit risk/coverage decision.
Until actual evidence identifies the startup cause, describe this solely as
preserving failure evidence, not fixing the row or making the qualification green.

## December 9 decision: accept focused candidates; measure one changed-head full run

Accept the CPU-view memory and NFS observation changes at reviewed head
`406b75524817c6205faa66a72aeddd448cb8e3d3`, tree
`678dd2b7cfc1a563a0f0ff77b0f16b1a0542bec5`, as the delivery candidate succeeding
9783. Preserve the rejected e91 split experiment and existing refs/evidence.
This decision uses owner1's consolidated retained-local result receipt for
operation `6cc80b197c664d59b603a1dc1d41e06e`; no independent log collection or
reanalysis is required. Detailed evidence belongs in
[owner1's implementation record](implementation-os-tests.md).

The focused operation exited0 with all work joined. Both CPU-view guests used
4096 MiB/8 CPUs, retaining their distinct stable/unstable roles and all165
passing examples. Original single-VM NFS retained8192 MiB/4 CPUs, all66 examples,
four25-cycle stress examples and all four unique matching reader guards.
Normal QEMU exit0/destroy and cleanup were observed, with no forced kill or
observed OOM/kernel error. This validates the selected4GiB configuration for
this launch, not a universal memory floor or full-concurrency reliability.

The NFS usefulness criterion is met. Paired host/attached reader durations were
0.06/3.07,0.05/2.78,0.05/2.54 and0.05/2.54seconds, all status0 with matching
records. The four host reads total0.21s versus10.93s attached:98.08% less elapsed
time for those observations. All100 fresh-PID host reads total6.18s, with
median0.06s and range0.03–0.66s. These receipts support removing the96 repeated
attaches while retaining four guards; do not extrapolate a saved full-suite
duration or attribute every prior slow command to launcher overhead.

Observed parent durations were CPU1269.71s and NFS6190.52s; suite execution was
6190.53s and the wrapper wall interval was106:27. The local NFS103-minute result
is not a matched CI comparison. Use the wrapper receipt, not the disputed
monitor elapsed field, for wall time. Guest build-info reports406b with
`revisionDirty:true`: the wrapper proves the exact clean checked source, but
does not establish that every evaluated input was clean. Retain that provenance
limit without assigning a cause or silently discarding the passing behavior.

### Minimal remaining verification and stopping boundary

Recommend publishing the frozen successor once under the ordinary feature
policy and retaining **one** resulting ordinary full self-hosted CI run.
This is justified changed-input verification: the focused check cannot establish
107-parent/299-script admission, smaller-memory reliability under full concurrent
load, or actual full preparation/native/workflow duration after these changes.
The user authorized implementation and measurement and rejected blind retries;
this new-head run answers an untested requirement. No manual duplicate, unchanged
rerun, extra baseline/A-B pair or focused repeat is justified by this decision.

Reuse the accepted complete-history and affected final reviews, quick checks
and focused result at their actual source/input boundaries. Source is unchanged
after review; this evidence/decision note needs no new review. Lead assesses
known target drift before publication without silently rebasing or refreshing
inputs. Retain consumer72d2/provider d1 unchanged. Publication and this proposal
do not authorize integration, deployment or any lifecycle action.

Keep the existing full CI profile, fixed heterogeneous resources, prebuild/OOM
limits and expected-failure semantics. Let the ordinary allocation finish;
there is no worker-class cancellation or runner-routing requirement. Expect a
multi-hour commitment: earlier runner3 full workflows took3:19:43–3:35:05,
with different source/load/cache and failed-result limits. This is cost context,
not a duration promise or a new timeout. Lead owns publication, run selection
and the single registered observation.

At terminal completion, record exact head/tree/run/attempt/worker, actual limits,
all107/299 selected/completed IDs and results, CPU-view configurations, NFS
guards/cycles/cleanup, and queue/build/preparation/native/workflow phases.
Compare with the already retained qualifying full run on the actual same worker,
naming source, coverage, cache and load limits. Keep unmatched results explicit;
do not normalize or invent a causal percentage. The prior9783 full syslog boot
failure and e91 bridge failure remain unresolved historical results; a focused
pass does not turn them green, and recurrence is a material risk for this run.

Stop this verification batch after that one terminal full result. A failure
requires evidence-based diagnosis before any separately justified next action;
no automatic retry, timeout weakening or optimization campaign follows. If the
run passes, accept its full-concurrency evidence and report actual elapsed
changes, including a slower or unchanged outcome. If full speedup is absent or
unmeasurable, say so; local reader improvement is not a substitute. Retain the
successful focused evidence within scope regardless of the full-run outcome.

## NFS cycle mount observation: bounded implementation brief

The user's new direction permits refactoring for speed without reducing
coverage. Keep original9783's one VM and four-protocol accumulated history;
e91 remains a rejected, preserved experiment. This release targets only the
mount-options observation inside the four 25-cycle examples. It does not
reintroduce protocol groups or change resources, scheduling or prebuild.

At9783, `tests/suite/osctl/nfs-cancellation-common.nix#mount_nfs` separately
executes the mount and `osctl ct exec ... cat /proc/mounts`. Each cycle later
fetches the fresh `init_pid` for cancellation-control assertions. The CLI's
`OsCtl::Cli::Container#exec`, daemon `Commands::Container::Exec` and
`ContainerControl::Commands::Exec::Runner#exec_running` route the read through
a daemon call, forked user runner and `lxc-attach`; it is not an in-process read.
`OsVm::Shell#all_succeed` also maps separate commands rather than batching them.
Retained e91 command samples for that read take15.44–17.92seconds. These are
whole-command observations, not measured launcher overhead or promised savings.

### Narrow source change and namespace boundary

Owner2 may change the common NFS fixture and add one focused local helper spec
under `test-runner/spec/test_runner/`, after lead releases the source window.
Start from the9783 successor, not e91; coordinate with owner1's current frozen
evaluation/commit window. Keep registration, selector/filter behavior, stable
kernel and ABI requirements unchanged. Consumer72d2/provider d1 stays pinned.

In each cycle, keep the same mount command and its failure/deadline handling.
After mount succeeds, move the already-required fresh `init_pid` query before
the mount-options assertion. Read `cat /proc/<init_pid>/mounts` on the VM host,
select the exact `/mnt/nfs` record, and apply the existing `soft`, not `hard` or
`softerr` assertions. Pass that same fresh PID to the following namespace-control
checks; do not make a second lookup or cache a PID across stop/start. The normal
reader remains unchanged for every other example and helper call.

On cycle0 of **each** protocol, also perform the original container-side read
and require the selected mount records to match in every field. This retains
four original reads and removes96 such container launches. Compare the selected
record, not entire mount tables: `/proc/<pid>/mounts` is the kernel view of that
process's mount namespace/root, whereas the old read is made by an attached
process. The current attach path shows no explicit private mount unshare, but
static source does not prove equal root rendering or every attach behavior.
The four runtime guards are required evidence, not an optional optimization.
Do not normalize away source, filesystem type, path or option differences.

Require a valid positive integer PID, a live readable proc mount table, and
one unambiguous record at the exact requested path with the expected NFS export
source and protocol-appropriate filesystem type (`nfs` for3, `nfs4` for4.x).
Retain all original option assertions; missing/duplicate records, read errors,
invalid/dead PID or guard mismatch fail with contextual diagnostics. No fallback
to a stale table, host mount table, cached successful result or silent old reader.
The lookup is fresh after each successful mount, with no lifecycle mutation
between lookup/read/control use. This retains the existing fresh-PID race
boundary; it does not make PID reuse impossible. If the process disappears or
the observations identify a different mount, fail. A same-mount indistinguishable
PID-reuse race is not excluded by source inspection and must not be advertised
as newly solved. Do not introduce a PID-monitoring subsystem for it.

All100 cycles still generate fresh16MiB payloads, launch writers, observe
readiness, sleep5, require the unfinished writer, cancel/stop, assert stopped,
restore networking, restart, mount, check policy and fresh terminal controls,
then write the cycle marker. Preserve every timeout, retry, cleanup ordering,
original-error precedence, both v3 special cases and all66 example identities.
No waits, stop/start commands or assertions move across lifecycle boundaries.
The observation commands keep separate existing machine-call timeout budgets;
this candidate needs no batch timeout protocol or persistent container shell.

### Acceptance and one proposed runtime observation

Quick checks must execute the rendered helper with controlled command responses:
valid records, invalid/zero/dead PID, failed proc read, absent/duplicate target,
wrong source/type, failed old-reader command, root/path/options mismatch, and
hard/softerr policy violations. Verify a fresh PID is used per cycle and cleanup
still runs on failure. These tests establish helper failure handling, not Linux
namespace equivalence. Actual evaluator registration must retain the exact
66 examples/two v3 specials/four25-cycle loops, one CI parent/script and full
107/299 selection. NFS resources/kernel/ABI and all other metadata must be
unchanged, apart from the separately accepted CPU-view RAM candidate. Reuse
the existing focused NFS fixture specs and normal formatting/hooks; commit and
independent affected final review precede runtime verification.

If both independent candidates are ready, prefer **one** existing-runner
invocation selecting the complete original `osctl/nfs-cancellation` parent and
`kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2`, with the usual configuration,
prebuild, fixed resource limits and failure collection. This supersedes separate
focused launches merely to duplicate preparation. Lead settles the supported
combined selector and owns launch; no check is launched by this brief. Prior
unsplit NFS observations were63–89minutes and CPU-view14–23minutes, plus unknown
preparation; parallel completion is not guaranteed. Stop unexpected local
kernel builds under existing procedure. This is a focused candidate validation,
not a substitute for a successful full-suite result or a blind full rerun.

Require all66 NFS examples/100cycles, all four reader guards, unchanged history,
cleanup and165 CPU-view examples to pass. Use existing shell-command elapsed
records for the four paired readers and total parent durations; no new profiler,
timing service or repeated microbenchmark. Expected mechanism is fewer CLI/
daemon/attach launches for the same observation, not faster cancellation work.
If equivalence or coverage fails, reject this refactor; if saved observations do
not show a useful reduction in reader work, report that and stop rather than
broaden the patch. A focused pass and lower read overhead do not guarantee full
CI savings. Keep failed historical runs and source/worker/load differences explicit.

## CPU-view local memory candidate: implementation and validation brief

The user asks why CPU-view reserves 16 GiB. Owner1's source and retained-log
inquiry establishes that this is two inherited 8192 MiB defaults, not a
memory-stress requirement. Keep both kernel roles, their 8-vCPU configurations,
stable 128-possible-CPU topology, all 165 examples, probes, deadlines and cleanup.
The global 8 GiB default has no CPU-view-specific sizing rationale. Both guests
still need boot, ZFS tank, osctld and Alpine/Python setup headroom; retained logs
contain no peak memory or ARC measurement. **4096 MiB per guest is a candidate
to validate, not a documented safe minimum or demonstrated ZFS sizing rule.**

Release this independent, bounded implementation to owner1 after lead acceptance:
start a new successor feature branch at exact delivery
`9783ab9dafae103d6df34a2f3b02709f2df6c366`, preserving published e91 and the
experiment/delivery refs. In `tests/suite/kernel/cpu-view/cgroups-v2.nix` only,
set `boot.qemu.memory = 4096` through each existing `common.mkMachine`
`extraConfig`; merge it into the stable machine's existing configuration.
Do not edit common/global defaults, kernels, CPU counts/topology, scripts or
resource accounting. Consumer72d2/provider d1 remains unchanged. No refresh,
rebase or reverse patch of e91 is part of this package.

Quick acceptance is the actual evaluated metadata/config delta: only the two
guest memory values and derived parent memory/shared-memory fields change.
The parent remains two machines/16 CPUs with the same one script; total RAM and
shared-memory reservation each become 8192 MiB and maximum guest RAM 4096 MiB.
Full selection remains 107 parents/299 scripts; all other test records and the
165-example registration, kernel selections and topology remain identical.
Use existing formatting and fixture checks, then commit and affected independent
review before runtime verification. Changed system derivations are expected;
do not promise identical images or infer RAM use from reservation metadata.

The sole proposed runtime check for this candidate is the existing full focused
`kernel/cpu-view/cgroups-v2#cpu-view-cgroups-v2` script, with its normal profile,
prebuild and timeouts, on the reviewed exact successor. Prior executions took
14:05–22:31 plus preparation; allow that workload, not a short smoke substitute.
Require both boots, ZFS pools, containers, all 165 examples and cleanup to pass,
with no observed OOM/kernel failure in retained standard logs. Stop unexpected
local kernel builds under the existing verification procedure. A pass validates
this launch, not a universal floor or full-concurrency reliability. Failure means
restore the original local sizes and report it, without lowering assertions or
tuning global ZFS settings. Lead owns launch/observation; none is launched here.

Expected mechanism: lower admission RAM/shared-memory demand can admit this
parent earlier when memory is limiting. The rejected experiment's recorded
11.5 GiB free before admission could accommodate an 8 GiB request but not 16 GiB;
that illustrates fit, not a replay or guaranteed earlier start. CPU demand stays
16, and smaller guest caches could slow execution. Measure the focused outcome
before accepting the candidate; do not claim a saved duration from metadata.

## Post-experiment decision: reject the NFS split for delivery

The one approved experiment is complete. **Do not retain the split as the
selected delivery. Return to the simpler reviewed OS head
`9783ab9dafae103d6df34a2f3b02709f2df6c366`** (tree
`7854ca9879b9fa23c6aeb0081f4bee571c969db5`), retaining its cost ordering,
annotations, kernel deduplication and user-directed transition retirements.
This decision supersedes the NFS implementation release below; that section
remains the record of the tested hypothesis, not continuing work authorization.

Experiment `e91de4b5b9255ff2919aae2342a482e26164073b`, run48104112585/attempt1,
proved that two isolated groups execute and preserve34+32 examples/100 cycles.
Their actual overlap was about86minutes and their combined envelope89:09.717.
They finished33:46 before the final CPU-view tail. However, the full run failed
in an unchanged bridge-test status probe, and no end-to-end NFS critical-path
benefit was demonstrated. On the same runner3, versus47858054301:

| Phase | Before → experiment | Observed change |
| --- | --- | ---: |
| Native execution |1:56:08.587 →2:02:56.671 |+6:48.084 |
| Preparation |1:00:55.878 →47:22.015 |−13:33.863 |
| Native job |3:10:32 →2:51:59 |−18:33 |
| Whole workflow |3:35:05 →3:19:43 |−15:22 |

The aggregate decrease is real observed elapsed time, but the preparation gain
cannot be credited to protocol splitting. Sources, retirements, cache/load,
fixture history, one sample and the failed bridge assertions confound attribution;
guest build-info also reports dirty provenance. Do not claim that splitting
caused the execution regression or bridge failure. The runner2 unsplit88:35
result is not a controlled baseline for this runner3 experiment. The decision
rests on the agreed stop-on-failure/no-demonstrated-net-mechanism-benefit rule:
extra VM/setup/resource pressure and reduced cross-protocol history are not
justified by this result. No partition search, timeout tuning, focused bridge
retry or further full rerun follows automatically.

### Minimal recovery and evidence reuse

Lead/owner1 should preserve the exact e91 commit under an explicit experiment
ref and retain its existing CI, review, coverage and failure receipts. Preserve
rejected95 separately as already recorded. Select exact9783 as the final OS
source with its original four logical commits078/b6/d1/978; e91 is an experiment,
not a fifth delivered change. No reverse implementation patch is necessary to
recover that already-reviewed source. If the published experiment branch now
points to e91, a separate delivery ref at9783 avoids rewriting that published
branch; retain the experiment ref instead of deleting evidence or force-pushing
a default branch. Lead owns the concrete ref/tracking/publication operation;
this brief performs none and grants no default-branch integration authority.

Reuse existing9783 quick-check and independent-review receipts at their exact
source, the107-parent/299-script metadata proof, completed same-worker timing
observation and focused syslog9/9 pass. Selecting that identical commit changes
no implementation/input and does not justify another costly CI or review by
itself. Preserve the earlier full9783 failure and unresolved early-boot risk;
the focused pass does not make that run green. e91's bridge failure likewise
remains an experiment result, not a bug silently fixed by selecting9783.
Consumer72d2/provider d1 stays unchanged and keeps its passing qualification;
no pinned or merged history is rewritten, no consumer pin campaign is needed.

The immediate finish is the lead's concrete source-selection/evidence handoff:
report which improvements remain, the observed earlier38:44 OS same-worker and
12:16 vpsAdmin active-time decreases with their verification limits, and this
rejected experiment honestly. No new code/test/CI/infrastructure package is
released by this decision. Session/team remain open; merge/deploy/lifecycle
still require their own authorization.

## Completed first optimization stage and remaining readiness limit

This section records the completed first stage. The user's subsequent
**“proceed”** authorizes the NFS split released below and supersedes this stage's
no-further-work boundary for that package only.

The authorized optimization implementation and requested timing comparison have
been delivered. Do not start another scheduler or preparation campaign to obtain
an isolated causal percentage. The current OS head is9783ab9; vpsAdmin is72d2
with its already verified d1 provider pin. Published implementation includes:

- Shared positive parent costs/default10, descending cost groups with random
  ties, unchanged resource-aware first-fit/backfill and uniform-random opt-out.
- Calibrated annotations in both projects and author instructions for adding or
  updating costs when test work changes.
- Four redundant kernel wrappers removed from ordinary CI while their eight
  assertions remain in the umbrella.
- Two host-transition cases and the guest-transition parent/twelve scripts,
  plus exclusively owned fixtures, retired at the user's explicit direction.
  Shared current checks/runtime safeguards remain. These are coverage retirements,
  separately counted from scheduling and deduplication:114/321→107/299.

Observed results, with the actual boundaries kept separate:

| Measurement | Before → after | Observed decrease |
| --- | --- | ---: |
| OS native job, same runner2 |2:55:07 →2:16:23 |38:44 (22.12%) |
| OS image preparation |54:33.780 →45:45.664 |8:48.116 |
| OS admitted execution |1:57:05.176 →1:28:35.917 |28:29.259 |
| vpsAdmin full-run active elapsed |4:10:15 →3:57:59 |12:16 (4.90%) |

OS after is the completed full-inventory run48022479891/attempt2, with106 parents
passing and one early-boot failure. Its elapsed improvement is an observation,
not a passing full-run certificate. The exact-source focused syslog check later
passed all nine missing assertions with the same recorded image/topology inputs,
on a different worker. Preserve the unresolved early-boot/full-concurrency risk;
do not call the failed run green. vpsAdmin's full125-parent/145-script run passed;
its total user turnaround grew because it waited3:38:35 before starting. Neither
reused OS build time nor retries are added into a synthetic fresh workflow total.

### Why another queue algorithm is not the next improvement

Owner3's retained-receipt calculation accounts exactly for the OS execution
change (seconds):

`7025.175547 − 5315.916525 = 1203.760461 + 148.853979 + 356.644582`

The terms are earlier NFS admission (20:03.760), shorter observed NFS duration
(2:28.854), and the previous post-NFS guest-transition tail (5:56.645). This is a
critical-path arithmetic identity, not three independently measured causal
savings. The retired guest's whole runtime overlapped other tests; do not claim
its whole duration as saved time. Source/prebuild/cache/load and failed-assertion
differences remain, but they do not erase the concrete earlier-admission behavior.

After, NFS starts0.046875s into execution and runs5315.869650s, ending last.
That successful unchanged full NFS parent supplies the fixed-duration lower
bound for this observed workload: queue-only headroom is about47ms. Ranking has
removed the avoidable late-NFS tail. Different concurrency might affect NFS's
own duration, but there is no measured contention mechanism supporting such a
change. The tested FIFO/drain alternative regressed all12 offline comparisons;
slots or further queue searches are not justified.

Remaining major work is45:45 of preparation and88:35 of full NFS execution.
The existing NFS plan identifies repeated16MiB payload creation and protocol
setup as possible work, but supplies no command-time proof or settled safe reuse
change. Reusing payloads must preserve fresh markers/dirty-write/data checks;
parallel protocols require independent fixtures because cancellation mutates
shared state. Neither is a proven small follow-up patch. Keep four protocols,
25 cycles each, all assertions and waits. Reduced stress depth and selective CI
remain deferred product choices, not implied implementation authority. Likewise,
squashfs nested parallelism is a source fact, not a proven bottleneck or a reason
to alter cores, OOM-safe slices, caps or roots.

### Finish the authorized work

The next action is delivery and readiness accounting: lead presents the concrete
changes, observed38:44 OS/12:16 vpsAdmin decreases and precise test outcomes,
using existing source/review/check receipts. No further source change or costly
verification is justified solely to obtain a causal estimate or a green retry.
The remaining technical limit is the unresolved OS early-boot failure; the
focused pass recovers its assertions but not its full-concurrency reliability.
Lead must keep that residual risk visible when assessing readiness, rather than
silently mark full CI passed or leave the delivered work unexplained.

No new implementation/diagnostic/CI package is released by this reconciliation.
No merge, deployment or session closure is authorized. This final decision
supersedes earlier pending-run or speculative optimization instructions below;
those sections remain rationale/evidence for completed bounded investigations.

## Released implementation: two independent NFS protocol groups

**Approved by the user's explicit “proceed”.** Implementer1 owns the four-file
code/documentation change, quick checks, normal hooks, one logical commit,
evidence and fixes. Start from exact
`9783ab9dafae103d6df34a2f3b02709f2df6c366`; this is the fifth delivered logical
commit after078/b6/d1/978. Rejected routing95 stays a local backup, outside the
delivery series. The lead applies writing voice, accepts the package and invokes
reviewer0 after quick checks and commit, before the one full measured CI run.
No merge, deployment or lifecycle action is authorized. Consumer72d2/pind1 stays
unchanged: no runtime/framework consumer-contract change is planned; surface
any actual deviation before expanding scope. This release requires no further
design investigation before implementation.

The completed NFS parent sets essentially the entire88:35.917 execution span,
so overlapping independent protocol work is now a concrete next option. Recommend
**two** parents, protocols`3 + 4.0` and`4.1 + 4.2`, using the existing template
mechanism. This is a simple initial partition, not a measured optimal balance.
Retain all four protocols,25 forced stop/restart cycles each, all semantic
assertions, waits, deadlines, kernel checks and failure/cleanup behavior. Do not
parallelize scripts inside the existing shared VM.

### Smallest patch shape

Only four owning files are needed initially:

- `tests/suite/osctl/nfs-cancellation-common.nix`: accept a validated nonempty
  duplicate-free subset of the four supported protocol strings, defaulting to
  all four; render that list into the existing protocol loop. Accept tags from
  the wrapper while retaining current defaults for existing callers. Keep the
  complete example bodies and25-cycle loop unchanged. Print selected protocols
  and25 cycles per protocol in the normal test log.
- `tests/suite/osctl/nfs-cancellation.nix`: share its existing stable-kernel and
  VM construction between direct invocation and `make-template.nix`, selected
  by existing `templateArgs`/`templateArgsInJson` handling. Allow only group IDs
  `v3-v40` and`v41-v42`; each has its fixed protocol pair and unique test name.
  The no-template path remains the original full unsplit fixture, tagged
  `nfs-cancellation-full` instead of`ci`. Group instances alone carry`ci` and
  initially inherit the long rank50; recalibrate from measured grouped results.
- `tests/all-tests.nix`: retain the single unsplit registration and add the two
  existing-format template instances for that same path. Ordinary`ci` selects
  the two groups without also executing the full fixture. No framework/schema,
  workflow, selector service or consumer-pin change is part of this proposal.
- `docs/os/testing.md`: describe group/full selectors,25 cycles **per protocol**,
  isolation and the changed cross-protocol history.

Exact proposed CI IDs are`osctl/nfs-cancellation@v3-v40` and
`osctl/nfs-cancellation@v41-v42`. Existing workflow native pattern
`osctl/nfs-cancellation@*` with tag`ci` selects both. Old exact workflow pattern
`osctl/nfs-cancellation` plus its automatic`ci` tag no longer selects the full
fixture; update documented uses rather than silently run different coverage.
The direct local command without a`ci` tag keeps the existing full selector:
`./test-runner.sh test --prebuild -- 'osctl/nfs-cancellation'`.
No extra workflow input is needed for this proposal. Generic untagged all-tests
invocation will include the retained diagnostic, which must be documented.

### Isolation, preserved coverage and tradeoffs

Each parent owns one existing8GiB/4vCPU tank VM. The two request16GiB/8vCPU:
within the observed39.4GiB/45CPU small pool and87.6GiB/63CPU runner2 pool,
leaving23.4GiB and71.6GiB respectively for ordinary backfill. These are aggregate
reservations, not reserved machines or utilization predictions. The existing
scheduler decides when each fits; no hard slots, oversubscription or resources
are changed. Distinct parent IDs retain separate state directories and executor
network/port allocation; verify these existing isolation contracts in checks.

Both fixtures independently create their guest NFS server,`nfs1`/`nfs2`
containers, mounts, IP/iptables state, kernel control/module settings, tracefs
instance and writer files. Identical guest-local names are safe only because
the entire VM is separate. Immutable Nix helper outputs can remain shared.
Keep per-context transport tracing from before first mount, defined example
order, namespace cleanup/restoration and final guest cleanup. The two NFSv3-only
RPC-auth/legacy-NLM examples belong only to the group containing3. The existing
whitelisted example-filter diagnostic must retain its meaning and cannot count
as full grouped qualification.

The union should retain all66 existing examples and100 total cycles. Setup/ABI/
kernel/bridge checks run in **both** VMs. However, the original single server's
four-protocol lifetime becomes two separate two-protocol lifetimes: accumulated
kernel/container/transport history across the partition is no longer exercised
in ordinary CI. This is an explicit coverage-context tradeoff, even with every
assertion/cycle retained. The unsplit diagnostic preserves a way to exercise
that history; it is not also run in ordinary CI. No assertion equivalence claim
should hide this difference.

Additional boot/container/APK/setup/cleanup work and two simultaneous VM loads
can offset the overlap. JSON/script identities change; machine closure/image
reuse may occur but is not assumed. Preparation still uses the established
OOM-safe slices/caps/roots. Different groups can become unbalanced, other tests
can become the tail, and NFS runs can contend. **No half-time or guaranteed
minute saving is claimed.**

### Acceptance before one future comparison

Before the authorized long comparison, the implementer first supplies quick
configuration/selection proofs: exactly two ordinary CI parents, no unsplit
copy, full direct-selector compatibility, invalid groups rejected,1VM/8GiB/
4vCPU per parent, identical kernel/input/profile/cycle settings, and disjoint
protocol-qualified example IDs whose union equals the existing66 examples.
Verify NFSv3-only coverage, unchanged bodies/waits/25-cycle loop and separate
state/network identities. Expected ordinary inventory is108parents/300scripts
(replace one default script with two); verify rather than infer it. No fixture
concurrency before these checks, completed commits and independent final review.

Then use **one necessary full-CI comparison** at the reviewed candidate, letting
its ordinary run finish and comparing the previous full run on that actual
worker under the accepted measurement rule. Reuse the retained unsplit NFS
receipt; no blind baseline rerun. Record both groups' admission, full assertion/
cycle results, durations and overlap, plus preparation and total native interval.
Success requires preserved explicit coverage, clean cleanup/kernel health and
an observed total native improvement that is not erased by extra preparation;
shortening an individual group alone is insufficient. Report the source/failure/
cache differences honestly. If overlap is absent, any assertion/isolation fails,
or total elapsed does not improve, stop and reassess this single proposal; do
not launch a partition search or another automatic full run. Cost is one
multi-hour ordinary qualification, not an assumed faster benchmark.

## Scope and fixed boundaries

Optimize the shared runner for vpsAdminOS and vpsAdmin, annotate measured test
costs, document their maintenance, remove current kernel duplication, and retire
the two host-upgrade cases explicitly selected by the user below.
Keep heterogeneous runners, resource limits and the new OOM-safe image-prebuild
batches unchanged. No production deployment or broader support retirement is
included.

Source evidence was collected at OS staging
`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` and vpsAdmin master
`c45b205fc75ce7705d78454f7af90209bb8b7cf3`; vpsAdmin pins OS
`e9d55bada43c888ae91139d549d156a0831817de`. These are recorded inspection heads,
not a claim that remote branches remain unchanged during future implementation.

## Scheduling contract

Add typed positive integer **`schedulingCost`** to the whole parent test,
**default 10**. It is an ordinal priority rank, not duration, probability, RAM,
CPU, timeout or a multiplier. Ratios between values have no meaning.

At queue construction, group selected parents by exact cost, shuffle each group
uniformly once, then concatenate groups in descending cost order. For example,
all cost-50 parents are shuffled before the shuffled cost-20 group, then 10, 5,
and 1. Do not apply jitter, a lottery or deterministic ordering within a group.
Keep script/example randomization unchanged. Keep one priority order through
resource waits and retries; there is no scheduling-seed subsystem.

This is **queue preference, not a runtime barrier**. Preserve the existing
first-fitting-parent scan and backfill: if a higher-cost parent cannot fit,
a lower-cost fitting parent can run. Do not idle smaller workers waiting for
an entire high-cost group to finish. Preserve condition-variable waits, resource
refresh/release wakeups and the current warned oversized-alone fallback when
nothing runs and no pending parent fits. VM resources are not priority controls.

Add `--test-order cost-random|random`, default `cost-random`. Here `cost-random`
means descending exact-cost groups with random order within each; `random`
restores uniform parent ordering. Missing legacy metadata defaults to 10;
explicit invalid values fail before VM execution. A focused subset keeps its
parent's coarse rank; do not multiply by scripts, examples, cycles or retries.
Fresh ordinary RNG per invocation is sufficient; existing example seeds do not
replay parent admission. Use a controllable RNG only in scheduler unit tests.

### Common authoring bands

Use this small shared scale in both repositories. Thresholds guide manual
classification; they are not enforced duration limits or promises.

| Cost | Typical successful whole-parent VM execution |
| ---: | --- |
| 1 | At most 2 minutes |
| 5 | Over 2 through 5 minutes |
| **10 (default)** | Over 5 through 15 minutes, or not yet measured |
| 20 | Over 15 through 30 minutes |
| 50 | Over 30 minutes |

Only exceptional short/long parents need explicit annotations; ordinary or
unknown tests inherit 10. Avoid many unique values, which would eliminate useful
random groups. The typed interface accepts positive integers, but maintainers
should use these established bands rather than invent a new rank per test.

Calibration uses completed parent start-to-finish VM execution, excluding queue,
image preparation and workflow build time. Never sum concurrent script times or
infer cost from CPU/RAM. Prefer several comparable successful runs and a typical
value; retain source, selected-script coverage, runner capacity and timing range.
A cheap focused subset does not establish a cheap full parent. Treat changed
fixtures/scripts/profile and heterogeneous-runner boundary cases explicitly.

Initial OS calibration is available in [vpsadminos-costs.md](vpsadminos-costs.md):
114 parents across three successful December runs, with ranges, medians and
nineteen boundary flags. The clearest initial annotations are:

| OS rank | Parents supported by retained timings |
| ---: | --- |
| 50 | `osctl/nfs-cancellation`; the previously annotated guest transition is retired below |
| 20 | `kernel/loadavg`, `dist-config/start-stop`, `docker/almalinux`, `system/install-zfs` |
| 1 | `driver/rspec`, `driver/nixos`, `secrets`, `prometheus/exporters`, `system/boot/runit`, `system/switch-to-configuration`, `defaults`, `cgroups/system-v1`, `cgroups/system-v2`, `osctl/ct-cat` |

The full table proposes bands for other measured parents, including rank 5 short
tests; it does not require annotating every default-10 row or tuning every
boundary case. Confirm current identities/fixtures before applying historical
rows. Current `kernel/vpsadminos` belongs at default 10: its composition changed
and December median is 679 seconds, versus 1941 seconds in November. Do not
copy that obsolete long classification.

Implementation reconciliation: remove
`upgrade/impermanence-from-2abbe3cc1c10@v1` and
`upgrade/impermanence-from-2abbe3cc1c10@v2` under the user's retirement decision
below. This supersedes the earlier compatibility-default-10 exception; neither
case needs a cost annotation or a legacy-template metadata workaround.

[vpsAdmin calibration](vpsadmin-costs.md) covers all 125 current parents in one
successful full run, with an older full run and a newer six-parent run as qualified
cross-checks. Start with the firm assignments below; leave its thirteen additional
provisional rank-20 candidates at default 10 until comparable evidence supports
changing them.

| vpsAdmin rank | Initial assignment and observed parent execution |
| ---: | --- |
| 50 | `vps/user-data`: 42.8–49.8 minutes |
| 20 | `cluster/node-evacuate-concurrency`: 22.3–24.4 minutes; `storage/complex-destroy-order`: 16.8–19.4 minutes |
| 5 | Eleven confirmed short parents listed in the calibration, including `cluster/1-node`, `cluster/2-node`, `pool/create`, and four `tx/*` parents: roughly 2.8–4.6 minutes |
| 10 | Other/boundary parents initially, including current mock `webui`: 14.6–21.7 minutes |
| 1 | None justified by the observed vpsAdmin runs |

The obsolete three-VM WebUI result must not give the new one-VM mock a rank of 50.
Source/fixture changes and different runners prevent blindly pooling all samples.
Full row tables preserve evidence for later updates without becoming a runtime
database or a requirement to annotate every parent.

## Coverage retained and actual duplication removed

### User-declared completed host transition

The user explicitly said: **"i said I want to remove
upgrade/impermanence-from-2abbe…@v1/@v2"** and **"the upgrade is done and we no
longer need to test it"**. This is the user's declared completion/retirement
decision, not a claim that this investigation collected independent production
proof. Implementer1 removes exactly
`upgrade/impermanence-from-2abbe3cc1c10@v1` and `@v2`, their registration and
definition, and exclusively owned fixtures/documentation. Preserve shared
fixtures, general impermanence behavior/regressions and existing recovery
contracts. This retires real host-transition coverage; it is not kernel test
deduplication and must be reported separately in before/after inventories.

### User-directed guest-transition retirement (December 8)

This supersedes the earlier guest-retention decision. The user said **"so I'd
say that that test dist-config/nixos-persistence-upgrade can also be removed,
no? since we have already performed the upgrade and are not going back"**, then
**"remove also its fixtures and whatever we no longer need"**. Record this as
the user's completed-transition/no-rollback decision, not independently collected
production proof. Retire the historical guest transition and its twelve scripts;
current persistence/runtime safeguards remain.

**Released package: implementer1**, from reviewed OS
`d1ef52fbace36e9f31b418ed0767f57fed6a5c95`. Delete
`tests/suite/dist-config/nixos-persistence-upgrade.nix`, exclusive
`tests/fixtures/nixos-persistence-guests.nix`, and the owning
`tests/all-tests.nix` registration. Remove proven exclusively owned helpers,
source-pin exports, docs and trigger references; do not infer exclusivity from a
filename. No selector, NFS, resource, prebuild, workflow-control or production-code
change belongs to this package.

The owner's dependency inventory proves
`tests/fixtures/nixos-container-persistence.nix` is shared with retained pure
checks/evaluation. Keep its old source
`1150e37b1cc997b1728f2fda806a3433ef55b798`, release pins, impermanence module and
internal `oldMetadata` binding constructing `oldSource`: existing baseline-
equivalence assertions still consume these. Remove only the now-unused
`oldMetadata` output export after reference proof. Correct its header and the
shell-test comment claiming a registered real-allocator VM test remains. Preserve
pure check bodies, flake outputs, the CI check step, production modules/docs,
data safeguards and general impermanence coverage. No exact guest-parent CI
trigger reference was found; delete one only if actual exclusivity is established.

Verify the actual inventory delta **108 CI parents/311 scripts → 107/299**
(expected total discovery 174→173), not just arithmetic. Exactly one parent and
twelve scripts disappear; retained metadata, script bodies, costs and resource
declarations remain identical. The prior metadata receipt may be reused only
with exact relevant-input equivalence to d1ef52 proven. Run bounded reference,
metadata and retained-check validations plus ordinary hooks; commit the complete
removal and obtain affected independent final review before long native testing.
No further support investigation or permission question is needed for retirement.
Escalate a real shared-runtime dependency or ownership conflict before changing it.

**Consumer boundary:** retain verified vpsAdmin
`72d2eb754abfcde250739dd9fa2a2d03d187edb7` with provider pin `d1ef52...`.
Its source, lock, package inputs and executed framework stay unchanged. Retirement
of an OS-owned historical test is not a consumer runtime fix and requires no new
pin/consumer CI campaign. Owner1 reports whether the final delta stays within the
registered test/exclusive fixtures/comments and leaves exported runtime/framework/
package interfaces used by vpsAdmin intact. Do not equate every successor Nix
store path with its predecessor merely because this is test work. Reassess only
if an actual shared runtime/interface dependency changes.

### Remaining kernel coverage

Keep the current two-VM `kernel/vpsadminos` umbrella in CI. Remove `ci` only from
its four duplicate split cases: `kernel/misc`, `kernel/tmpfs/cgroups-v1`,
`kernel/tmpfs/cgroups-v2`, and `kernel/uptime`. They repeat eight scripts: five
`misc-*`, two `tmpfs-*`, and `uptime`. Retain direct diagnostic selectors and
unique CPU-view-v2 stable/unstable affinity, syslogns and release-owned tests.
Document canonical CI-filtered diagnostics such as
`kernel/vpsadminos#misc-attrs`; a split selector without `ci` cannot continue to
work unchanged in a dispatch that imposes `-t ci`. Preserve assertion bodies,
profiles and existing umbrella topology. Four duplicate VMs disappear; elapsed
savings remain unmeasured.

Full NFS remains the default: four protocols, all semantic assertions and
25 cycles per protocol, 100 total. Scheduling and deduplication come first.
A separate **optional** frequency proposal is quick=3 cycles per protocol
(12 total) on ordinary pushes and full=25 on nightly/manual full runs. It reduces
endurance depth while retaining protocol/assertion types. Without an affected-path
classifier, it cannot be described as automatically choosing full for relevant
or risky changes. Choosing it requires explicit workflow/profile wiring and
visible quick/full claims before discovery/prebuild; missing or invalid profile
must never silently mean quick. It is not an active implementation dependency.

The user prefers nightly full coverage and has no release process. Preserve that
preference for any later frequency proposal; do not add a release gate or an
unrelated scheduling workflow merely because selective CI is deferred. Do not
split NFS into four concurrent VMs on the small runner, cut failure timeouts,
or replace blocked-state evidence with a writer-start marker.

## Implementation packages and file ownership

Lead has assigned the following boundaries and accepts their release and results.
The contracts above are settled; exact baseline/capacity observations do not block
independent implementation. Lead sequences shared files and owns CI dispatch and
monitor registration. No session lifecycle actions are authorized.

| Package / owner | Deliverable and files | Dependency / acceptance |
| --- | --- | --- |
| Kernel dedup, host-transition retirement and OS annotations / implementer1 | Four split definitions and calibrated parent definitions under `tests/`; exact two host-upgrade cases plus the released guest-transition registration/definition and exclusive fixtures/docs above; coordinate shared documentation with implementer2 | Independent of scheduler mechanics. Eight duplicated kernel assertions selected once; two host cases and the twelve-script guest transition retired separately; current persistence checks, production safeguards, general impermanence and other distinct coverage/direct diagnostics retained; costs match evidence. |
| Shared scheduler and OS instructions / implementer2 | OS `tests/make-test.nix`, `test-runner/nix/lib.nix`, `test_list.rb`, `test.rb`, `executor.rb`, CLI app/command, nearby specs/man page, `AGENTS.md` testing pointer and `docs/os/testing.md` | Additive parent metadata; grouped shuffle and uniform opt-out; unchanged scripts, resources, prebuild and results. No `TestScript` metadata change. Incorporate implementer1's diagnostic paragraph in the owned documentation window. |
| vpsAdmin adoption, annotations and instructions / implementer0 | Provider pin via `tools/update_vpsadminos_flake.sh`, calibrated parent definitions, `AGENTS.md` testing pointer, `tests/README.md`, consumer checks/evidence | Published reviewed OS provider first. Prepare disjoint annotation/docs work beforehand; verify packaged framework, runner and native result capture together; preserve existing CI selection/recovery contracts. |
| Baseline and final measurement evidence / implementer3 | Existing session timing/calibration records plus a compact before/after measurement record | Exact run/head/attempt/profile, capacity and phase accounting; no repeated source investigation or check launches. Reports gaps to lead/architect; lead dispatches and monitors accepted checks. |
| Measurement design / architect0 | This document only | Own comparison choice and causal limits; source/check execution stays with assigned owners. |

No affected-path selector, `--tests-from`, workflow base policy or NFS profile
implementation is included in active packages, dependencies or checks.
`selection-plan.md` is future reference only. Existing vpsAdmin selection stays
unchanged; both repositories get scheduling through the same runner, not separate
implementations.

### Required maintenance guidance in both repositories

When adding a test, review its whole-parent cost: use an established band when
measured, otherwise default 10 with the uncertainty noted in normal change
records. Explicitly lower genuinely short tests when useful. When modifying
fixtures, script counts, cycle depth, setup, VM work or other runtime-relevant
behavior, review the rank against completed CI evidence and update it when its
classification changes. Preserve substantial equal-cost groups.

Record run/attempt, source, full-parent coverage, observed execution range and
classification rationale in ordinary review/session evidence, not a duration
registry. Do not force a new expensive run solely for a rank when existing
applicable evidence suffices. No automatic cost updater, service or database is
needed. Never alter CPU/RAM reservations, deadlines or assertions to achieve a
preferred rank or duration.

## Checks, compatibility and recovery

Future quick checks: typed metadata/default/invalid-value tests for ordinary and
template parents; controlled-RNG equal-group permutations and descending groups;
uniform opt-out; focused subset executes once without multiplying rank; existing
first-fit/backfill/wakeup/oversized-alone regressions; unchanged selected IDs,
script order policy and prebuild options; kernel assertion inventory and focused
selector behavior; separate removal of the two user-retired host-upgrade IDs
plus the retired guest parent/twelve scripts, with shared current persistence checks and general impermanence preserved; applicable
Ruby/Nix/workflow lint and declared hooks. Metadata71 completes its prior-state
check before implementer1 refreshes the inventory/evidence for the retirement;
the earlier inventory must not be presented as the final selected set.

After committed implementation and independent final review, exercise the native
scheduler on fixed runner resources and one ordinary full OS suite. Keep exact
inputs/selected/completed IDs and preparation/runtime/tail measurements. Retain
full NFS and remaining persistence checks; compare whole elapsed execution rather than sums of
parallel durations. One random run does not prove a guaranteed speedup.

Adopt OS in vpsAdmin only after provider availability. Its older pin also lacks
other prebuild/resource/Nix changes: review the entire pin delta and validate
packaged metadata, runner, native capture adapter and existing selection/
qualification checks plus representative native behavior. Annotation evidence
must cover both projects before claiming both benefit from long-test ordering.

New runners read old metadata as 10; additive fields can be ignored by old
runners, but new CLI options require the new provider. No production state
migration or node rollout is required. Recovery is uniform random ordering or
reverting the consumer pin. Keep original preparation roots, OOM-safe batches,
cancellation, cleanup, expected failures, retries and vpsAdmin exact-result
recovery contracts intact. Integration/deployment remain separate later actions.

## December 8 optimization diagnosis: resource-fit tail

This bounded diagnosis uses completed run47932611520/attempt1 at d1ef52 only;
active run48022479891/attempt2 at9783 continues unchanged. Current executor
`fill_queue` shuffles equal ordinal costs, then `schedulable_test_index` scans
for the first resource-fitting parent. `--jobs auto` creates enough parent
workers; RAM/shm/vCPU reservations determine concurrency. A parent retains its
whole fixture reservation through scripts, retries and cleanup. Cost is neither
resource intensity nor a duration estimate. Script parallelism shares its parent
fixture and is not an independent executor slot.

**Observed bottleneck:** repeated first-fit backfill deferred large-memory
fixtures. It is not proof of CPU, memory-pressure or disk contention. At runtime
start, NFS, guest persistence, docker/ubuntu and netif-routed reserved32GiB;
4GiB/2GiB and zero-VM work backfilled immediately, reaching38/39.4GiB but only
22/45 declared vCPUs. Thus small work was already mixed with long work. Declared
vCPUs are scheduler reservations, not measured CPU utilization.

| Completed d1 observation | Actual timing/resources |
| --- | --- |
| NFS / guest persistence, rank50 | Both start within32ms; finish about100min before suite end |
| First16GiB parent, ct-send-recv | Starts149m49s into182m33s execution |
| kernel/vpsadminos, rank10 |16GiB/16vCPU; starts150m05s, runs12m15s |
| Rank1 defaults / boot-runit |8GiB each; start about146min, finish in about1min, ahead of the blocked16GiB work |
| Final three parents |32GiB livepatch-set,24GiB conntrack,24GiB livepatch-activation; serial final6m31s, only16/12/12 declared vCPUs |

Evidence is the retained native log's `Reserved resources` and indexed parent
start/completion lines plus its inventory JSON under
`ci-performance-raw/vpsadminos-47932611520-attempt1-*`. Approximately98.92GiB-hours
of declared reservation gives150m39s at an ideal39.4GiB continuous packing,
versus182m33s observed. This is only an optimistic fixed-duration arithmetic
bound: indivisible fixtures, CPU/shm constraints, external load and
concurrency-dependent runtimes prevent treating the difference as available
savings. Preparation39m54s is separate and unchanged by admission ordering.

**Recommendation:** do not add a one-long-test or weighted-cost slot limit.
The current9783 suite has only one rank50 parent after the guest retirement,
so that limit would have no effect. A rank>=20 limit would throttle ordinary
8GiB multi-script families and may extend the long tail. Short rank1 fixtures
can require24–32GiB; arbitrary cost ratios cannot safely stand in for resources.
Investigate prevention of repeated bypass of a blocked larger fixture first.
No runtime admission change is released yet.

### Released bounded offline diagnostic for owner2

Deliver one disposable local trace replay and a short result in existing session
evidence; no source edit, Nix evaluation, VM, active-log read or CI run. Use the
completed d1 trace's exact initial queue indexes, declared RAM/shm/vCPU requests,
resource limits/updates, parent occupancy start→completion, and costs. Preserve
parent durations rather than adding parallel script durations. First reconstruct
current first-fit behavior, accounting for timestamp rounding/retry gaps. Then
compare exactly two policies on the same queue and fixed durations:

1. Current ranked first-fit/backfill.
2. **Protect the first blocked pending parent:** if the queue head fits, admit
   it. If it cannot fit, designate that one head as the reservation target.
   Admit a later parent only if its request plus current usage plus the target's
   full request fit *every* existing capacity dimension. Otherwise wait for
   existing work to release resources; admit the target as soon as it fits.
   For a target larger than total capacity, drain running work and preserve the
   existing warned oversized-alone fallback. Zero-resource work may backfill
   only when it cannot delay progress. On target admission clear the reservation
   and repeat. No new threshold, cost weight, predicted finish time or machine
   resource change is introduced.

This is deliberately conservative, conventional queue-head protection, not an
assumed production improvement. It prevents the observed repeated refill ahead
of a blocked16GiB request, at the explicit risk of idle capacity and delayed
short tests. It intentionally relaxes current work-conserving backfill; do not
hide that tradeoff. Costs and within-group randomness remain the same for both
policies. No preemption, VM splitting, script reordering, retry changes or early
resource release is allowed; full NFS and prebuild batches remain intact.

Run the observed108-parent trace, then the **107-parent/299-script** projection
with only guest persistence removed. Label that projection synthetic: resource
release and competing runtimes may change in reality. To detect reliance on a
lucky tie order, use five fixed, documented equal-cost shuffle seeds shared by
both policies; no seed API or persistent timing registry. Stop after these small
offline comparisons. Record modeled makespan, idle RAM/shm/vCPU capacity-time,
maximum/per-parent admission wait, and the16/24/32GiB tail. Explain any
counterexample or regression; do not select a favorable seed or tune parameters.

Acceptance is a faithful current-policy reconstruction (or an explicit
unresolved modeling gap), complete unchanged inventory and reservations, no
modeled oversubscription/deadlock, and a table showing whether head protection
helps or hurts both traces/seeds. Synthetic seconds are **not observed savings**.
If reconstruction needs unavailable release/resource information, identify the
smallest missing field and stop rather than inventing it. Owner2 reports the
bounded result and capacity; the lead decides any next implementation package.

The current terminal9783 trace is needed before a production scheduling decision:
it removes the retired guest and runs on runner2 with a different packing budget.
Owner3's same-worker historical baseline47710950744 is114/321,87.1GiB/63CPU,
prebuild54m33.780s and execution1h57m05.176s, with older source/prebuild behavior.
After terminal collection, check whether large-resource bypass still causes a
tail and whether the candidate predicts improvement there. Existing logs cannot
prove CPU/I/O contention; do not add contention-driven throttling on that basis.
If head protection consistently regresses, reject it and retain current
admission. Any eventual runtime patch needs focused scheduler regression checks,
unchanged cleanup/recovery/resource invariants and independent review before a
necessary native verification; no extra campaign is authorized by this brief.

## December 8 preparation-path diagnosis

Source inspected: exact9783, `test-runner/lib/test-runner/prebuild.rb`
(`open`, `identity`, `prepare_slices`, `preparation_capacity`), `nix_cli.rb`,
`test_list.rb`, `test_evaluator.rb`, and `test-runner/nix/evaluate-tests.nix`.
No command was executed against Nix, a runner or the active CI attempt.

The actual sequence is:

1. `TestList` discovers metadata with one `nix-instantiate --eval --strict
   --json … --argstr mode testsMetaAll`. Metadata evaluates resources/config
   fields needed for selection, not the full realized image closure.
2. `Prebuild#open` deduplicates selected parents by path/testArgs/templateArgs;
   multiple selected scripts already share one configuration. Each sequential
   slice calls `nix-instantiate --add-root <drv-root> --indirect
   <evaluate-tests.nix> … --argstr mode testBatch --argstr selectedTestsJson
   <slice> --max-jobs <capacity-derived-jobs>`.
3. The next command is `nix-store --realise <that-exact-rooted.drv> --add-root
   <output-root> --indirect --max-jobs <fresh-capacity-derived-jobs>`. It does
   **not** evaluate the Nix expression again. Manifest validation merges the
   exact slice union; nested output roots live through later slices/runtime.
4. Runtime `TestEvaluator` receives the prepared `TestConfig` and bypasses
   `TestConfig.build`; ordinary parent admission does not rebuild these images.

`evaluate-tests.nix` shares its lazy framework/test bindings within an evaluator
and constructs the selected manifest with retained Nix string contexts. Native
single tests use direct imports with arguments; templates/external providers
resolve registered exports. A fresh process per slice repeats access to the
flake/framework; it does not share the previous process's evaluated values.
Nix store derivations/outputs can be reused by content identity. Source inspection
does not quantify how much evaluation work is identical across distinct tests.
In particular, discovery values cannot simply be reused as prepared JSON: the
full closure fields were not all forced or materialized there.

| Completed preparation observation | Instantiate-stage interval | Realization-stage interval |
| --- | ---: | ---: |
| f2b, runner3,3 slices |27m23.502s |33m32.375s |
| d1, runner5,6 slices |26m09.382s |13m44.956s |
| Older sliced runner5 reference,6 slices |25m51.567s |38.941s |

These are intervals between console stage markers, not profiler CPU time.
Instantiation can also wait for import-from-derivation builds/substitution or
store work; realization includes builds, substitutes and manifest validation.
The same-worker runner2 historical54m33.780s used **older bulk preparation** and
has only start/end markers, so it cannot be divided honestly using these other
runs' proportions. Detailed `prebuild-*/build.log` was not retained in the
completed successful OS evidence. The near-26-minute instantiation intervals
even with warm realization identify a worthwhile target, but do not prove
26minutes of redundant evaluation or CPU saturation. `--max-jobs` constrains
local build work, including applicable IFD work; it does not parallelize Nix
expression evaluation.

**Decision: no safe small avoidance/concurrency patch is established.** Parent
identity deduplication, exact-derivation realization and runtime configuration
reuse already exist. Rejoining slices or retaining one whole-suite evaluator
would undo the OOM boundary. Concurrent evaluators or overlap with realization
would combine their memory peaks and duplicate shared evaluation; the present
2GiB/configuration and8GiB/local-build-job heuristics do not reserve a separate
simultaneous budget. More evaluator processes are therefore not a justified
speedup. An evaluation cache, cross-run registry or new long-lived service is
out of scope. Do not remove validation, roots or discovery to guess at reuse.

**Smallest next evidence, not a released implementation:** owner3's terminal9783
phase markers will establish current preparation cost after guest retirement;
compare them with the same-worker historical total while naming its bulk-source
limit. To choose a code change inside the expensive stage, the missing fields
are the existing detailed per-slice build log (which derivations were built or
substituted during instantiation) plus evaluator-process wall/user/system time
and peak RSS for the same selected identities. If they are absent after the
normal completed-run collection, report that gap; do not extend the active run,
read its live state, add a CI campaign or claim a repeated-import saving.

A later explicitly assigned, bounded preparation-only diagnostic could record
those fields around **one representative existing slice**, using the same
command/source/configuration/roots and successful cached closures; it must not
launch VMs or an unexpected local kernel build. That diagnostic would separate
computation from IFD/store waiting and establish whether a narrowly identified
shared expression is worth evaluating once within the existing slice. It is not
authority to implement memoization or run a benchmark now. A proposed expression
reuse would need exact selected JSON/derivation/context equivalence, measured
stage reduction without higher peak memory, and unchanged failure/cancellation
behavior before acceptance; no estimated saved minutes are claimed.

Any future patch must preserve selection, slice boundaries/headroom samples,
build-job estimate/caps, remote-only behavior, roots through cleanup, complete
manifest checks, zero VM admission on preparation failure, and signal/client
reaping. Existing focused `prebuild_spec`, `nix_cli_spec`, `prebuild_nix_spec`
and evaluator prepared-config checks are the quick-check boundary; real Nix
checks require normal ownership/approval and kernel-build stopping rules.
No production change or check package is released from this diagnosis. Current
CI continues untouched; the design package is complete at this evidence limit.

### Saved preparation prefix classification (11:08:58 UTC)

Read only the three saved `vpsadminos-48022479891-attempt2-prebuild-capture-*`
files. Receipt/source9783/runner2/run-attempt identity agrees; build.log is
3,811,385 bytes, SHA256
`b52635287f7fe49b7d153bb49093a5e60351b3212bd8c21ca35f1231450a8860`.
This is an **active prefix**, not final preparation or CI evidence. Selection
contains107 parents. Slice1 (43 configurations,10 local build jobs) completes
instantiation and realization/validation; the prefix ends during slice2
instantiation, also43 configurations/10 jobs.

Slice1 instantiation emits only three deprecated-option warnings and its rooted
derivation; no build/substitution activity is visible in that stage. This does
not time evaluator work or prove absence of all store/IFD waiting. Realization
announces776 derivations and368 fetched paths (951.4MiB download/3.6GiB unpacked).
There are775 complete line-start build announcements, all distinct exact store
derivations; concurrent output can merge lines, so that count is not a complete
derivation receipt. Visible work includes25 squashfs,32 initrd,31 livepatch,
two NixOS disk-image and44 test/manifest-JSON builders, plus other closure work.
Kernel outputs are visibly substituted; kernel module assembly/shrinking names
are not evidence of a full kernel compilation. No repeated exact build
announcement, top-level builder failure or retry loop is demonstrated.

Each of the25 squashfs messages says `Using 42 processors`, while preparation
permits10 local jobs. This concretely identifies nested builder parallelism,
but lacks timestamps/overlap and CPU/RSS evidence: it does **not** prove420
concurrent threads, CPU saturation or a speedup from reducing threads. Existing
builder cores/job caps remain unchanged. Four evaluation deprecation warnings
are visible in total; removing them is not an evidenced performance improvement.

The capture narrows preparation to substantial closure realization as well as
the previously observed instantiation intervals. It cannot assign elapsed
fractions to individual builds, downloads, IFD or evaluation, nor identify
avoidable duplicated computation. Missing evidence remains stage/task timing
and actual overlap/resource use; do not infer them from line counts or mtime.
No implementation or further diagnostic is released. Stop here and await the
current terminal result under the accepted measurement plan.

## CI measurement brief

### Current decision: finish ordinary CI and compare the same worker

The user's latest direction supersedes the deterministic-routing and
capacity-based cancellation plans:

> “no. you simply let the runs finish. then you can compare how long a previous run on the same runner took. it’s that simple.”

Let the ordinary generic-pool native run finish. Do not automatically cancel it
because of worker class, including runner5. After completion, choose a previous
successful full run on the **actual same worker** and report the observed
comparison. A same-worker historical comparison is useful evidence; it does not
establish a controlled or guaranteed causal speedup. If no qualifying previous
run exists, identify that specific evidence gap without inventing a comparison.

The lead has rerun only the cancelled native job of run `48022479891` at exact
retirement source `9783ab9dafae103d6df34a2f3b02709f2df6c366`. Record the actual
attempt and worker in the completed evidence. Owner1 restores the feature ref to
9783 while preserving routing commit95d63c9226e7835b6db788aa87581849f9eae3af as a
backup. **The routing proposal is rejected/superseded; unique labels, operator
label verification and a targeted workflow dispatch are not active prerequisites.**
No consumer pin or test/runtime source change is needed; consumer72d2/pind1 stays
unchanged. No additional routing mechanism or capacity normalization is planned.

Owner3 assembles the comparison when the run is terminal, reusing retained proof
where it belongs to that same worker. For both observations record exact source,
run/attempt, worker identity, actual CPU/RAM/shared-memory capacity, full-suite
profile, preparation settings, selected/completed coverage and result. Separate
queue, build, discovery/preparation and native execution; report cache/load and
source/profile differences as limitations, not adjusted or normalized durations.
For this native-only rerun, retain the successful original build/supporting
results with their own attempt identities. Do not present retry delay or reused
build time as a fresh uninterrupted whole-workflow duration.

The current native profile remains full `ci`, empty test pattern, `ci` tag,
`--jobs auto`, default `cost-random` and unchanged OOM-safe image prebuild. Expected
current coverage is107 parents/299 scripts. Against original114/321, account
separately for four kernel wrappers/eight duplicate scripts, two retired host
cases and the retired guest parent/twelve scripts. Use each historical run's
actual inventory if its source differs; do not assume it equals the original
base. Removed coverage, scheduling and other intervening changes must not be
collapsed into a proven causal saving.

Completion requires genuine observed results and a clearly qualified
same-worker duration comparison. No further research, checks, API/SSH calls or
CI action is assigned to the design owner. This section overrides conflicting
historical run-count, exact-base, large-class, label-gate and cancellation
requirements in earlier planning/evidence.

### Original comparison and reporting contract

The requested result is observed **full CI duration and time saved for both
repositories**, not a theoretical sum of expensive tests. Implementer3 owns
detailed baseline/result inventory; this section sets the minimum comparison.
Lead owns dispatch and registered observation. Do not start new long CI before
intended changes are committed, quick checks pass and mandatory final review is
complete. Existing completed runs may be inspected/reused now.

Review is staged around the provider dependency: first complete/commit/quick-check
the coherent OS provider and review it with planned consumer compatibility; then
publish it. After the consumer pin exists, commit/quick-check and review vpsAdmin
including the whole pin delta before its native CI. Do not require a fictitious
joint final review before that pin exists. Lead selects the retained independent
reviewer and may queue the unchanged vpsAdmin baseline after the applicable
review stage. Publication and CI do not authorize integration.

| Repository | Before source/run and capacity | Required after scope |
| --- | --- | --- |
| OS | Exact implementation base `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`; successful unfiltered push [47858054301](https://github.com/vpsfreecz/vpsadminos/actions/runs/47858054301), attempt 1, native job `146777776817`; runner3, 100 GiB assigned, 91.3 GiB runtime pool, 72 CPUs. All 114 parents/321 scripts declared, admitted and completed with expected-failure semantics accounted for. Whole workflow 3:35:05; Run tests 3:01:31; preparation 1:00:55.878; VM runtime 1:56:08.587. NFS starts 52:45.827 into runtime and finishes last. | One full ordinary `ci` run at committed reviewed final feature head, unchanged full NFS and prebuild settings, with remaining current persistence checks preserved. Account separately for four duplicate kernel parents/eight repeated scripts and the two user-retired host-upgrade cases. Also account for the newly retired guest parent/twelve scripts; verify remaining IDs, current persistence checks and general impermanence. Prefer the same existing capacity class; record actual assignment. |
| vpsAdmin | Implementation base currently `c45b205fc75ce7705d78454f7af90209bb8b7cf3` has no CI run. Existing full [47162634658](https://github.com/vpsfreecz/vpsadmin/actions/runs/47162634658), attempt 1, job `144460066158`, is at older `89d6bd6d95bd5d3e0c5154087af186619512823d`: 125 parents/145 scripts, runner2, 96 GiB assigned, 87.3 GiB runtime pool, 63 CPUs. Twenty-eight intervening files include browser/scenario/dependency changes, so it is historical context only. | One explicit `mode=full` run at the frozen actual implementation base, then one `mode=full` at reviewed final feature head. Match native parent/script inventory and compatible fixed runner capacity. Never substitute selected `auto` or a focused parent run for full CI. |

This is **three new full runs at most for the initial plan**: two optimized
runs and the missing vpsAdmin baseline. Reuse an existing qualifying run or a
needed run already in progress instead of duplicating it. Reconfirm exact bases
from worktree records before dispatch; a moved base invalidates the table's
identity until the evidence owner reconciles it. A dispatch ref must resolve to
the intended source, and its actual run SHA/attempt is the authority.

The older vpsAdmin reference is 6:23:05 whole workflow, 35:44 native queue and
5:29:28.764 native execution for all 125 parents/145 scripts. Its pinned runner
defaults prebuild off and the workflow does not enable it. Consequently that
native interval includes in-parent evaluation/image build/setup: it is **not pure
VM execution**, and no separate prebuild duration may be inferred or subtracted.
Check the frozen current-base and optimized modes explicitly and compare the
same phase boundary. If the mode changes with provider adoption, report the
combined preparation/execution interval and disclose the change rather than
claiming a scheduling-only reduction.

Freeze the chosen baseline and comparison scope before inspecting optimized
results. Keep full-suite inputs, NFS depth, prebuild mode/batches, native limits,
stop-on-failure and expected-failure semantics explicit. Record runner name and
assigned/runtime RAM/CPU/shared-memory budgets, plus source/lock/provider heads.
Do not change runner resources to manufacture a match. If capacity differs, raw
durations remain real observations but the paired savings claim is confounded.

For each before/after pair, retain one compact row with:

- Run URL, attempt, workflow/input mode, exact source and provider/lock identity;
  selected/completed parent and script IDs and intentional coverage differences.
- Workflow elapsed time from run/attempt start to latest actual job completion,
  plus the critical job chain. Never use mutable `updated_at` as completion.
- Initial and between-job scheduling/queue delay on that chain; build/check time;
  native discovery, image preparation, VM execution and final qualification/
  artifact tail. Do not sum parallel jobs or parent runtimes as wall time.
- Long-parent launch offsets and final tail, actual capacity and available cache/
  build evidence. Missing cache evidence is unknown, not a warm-cache assumption.

Report signed deltas `before − after` in minutes and percent separately for
workflow elapsed and VM execution; also show build/prebuild/queue deltas so a
cache hit or queue change is not presented as scheduler savings. Negative values
mean slower. One matched pair establishes an observed difference, not a guaranteed
average speedup. If a run fails or is incomplete, report that outcome and do not
use early termination as a fast successful result.

OS before/after measures the combined scheduler/annotations/kernel-dedup change
and user-directed host/guest-transition retirements. Savings cannot all be claimed as
equivalent-coverage scheduling improvement: show the two retired host IDs and
twelve retired guest scripts separately from the eight duplicated kernel copies. vpsAdmin
adoption also includes the broader provider-pin delta, so its total difference
cannot be attributed solely to ordering. Existing workflows have no order/extra
argument dispatch input. Do not add a benchmark workflow or automatically run an
extra A/B pair. Only if the initial evidence cannot support the requested claim,
lead and architect reassess one named gap: a same-head, same-selection
`random` versus `cost-random` comparison can isolate ordering, but excludes
dedup savings and requires a reviewed invocation path. A capacity/cache mismatch
may instead need one matched observation; do not broaden into a timing campaign.

Stop when both full optimized outcomes and the required comparable execution
evidence are recorded. The December 8 OS correction above requires similar actual
capacity; confounded observations alone do not complete OS performance acceptance.
For other attribution limits, state the actual durations and uncertainty. Do not rerun passing
CI merely to obtain a favorable random order or an impressive percentage; timing
is not a pass/fail budget and creates no release gate.

## Evidence

[Historical findings](findings.md), [current persistence/kernel assessment](persistence-kernel-plan.md),
[original scheduler interface inventory](scheduling-plan.md), and
[NFS costs/profile tradeoff](nfs-plan.md), [OS cost calibration](vpsadminos-costs.md),
and [vpsAdmin cost calibration](vpsadmin-costs.md).
The scheduler note's jitter/default-1
proposal is superseded by this document; its source/interface observations remain
useful.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
