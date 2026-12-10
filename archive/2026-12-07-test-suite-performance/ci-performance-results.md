# CI performance results

**Selected Incus reproduction failed; pre-cleanup capture exposed a daemon abort.**
Reviewed diagnostic `1ea7597d5ba37a6a786aa8553c06613e3d3c2c37` completed one
guest attempt in operation08c. The original preseed timed out after 293.07s;
its separate 8.219s capture recorded `incusd` aborting on
`vfsWalWrite: Assertion 'frame != NULL' failed`, before container deletion.
The diagnostic preserved the primary timeout. Runtime config bytes match the
rooted preparation; normal VM teardown completed and no owned children remain.
Architect0's [settled source-level attribution](design.md#december-10-incus-result-cowsqlsqlite-wal-incompatibility)
identifies the known cowsql/SQLite3.55 WAL incompatibility; a fixed Arch package
is not yet established. This is diagnostic evidence, not a fix or passing
qualification. The existing 11-example quick
proof and independent final review remain accepted; source is unchanged.
Current013 main remains failed. No publication or integration has run.

## Incus preseed diagnostic implementation: committed and reviewed

Accepted brief: [Recurring Arch Incus preseed timeout](design.md#recurring-arch-incus-preseed-timeout-capture-before-container-cleanup).
Isolated worktree:
`worktrees/2026-12-07-test-suite-performance/vpsadminos-incus-preseed-diagnostics`;
branch`2026-12-09-test-suite-performance-incus-preseed-diagnostics`.
Exact base`0131d33dbbf08c28512dd7fb09579292a189519d` → final
**`1ea7597d5ba37a6a786aa8553c06613e3d3c2c37`**, tree
**`fcda59d4242ddae19d55d98ab9b254ab55b5ddbf`**. Clean source worktree; complete
series is one commit, `tests/incus: capture preseed diagnostics before cleanup`.
Two files only: `tests/suite/incus/base.nix` and
`test-runner/spec/test_runner/incus_preseed_diagnostics_spec.rb`,300insertions/
14deletions. Initial unpublishedfe53bc31d was amended into this one owner;
no obsolete branch iterations, migrations, dependency/pin streams or generated
updates remain. Existing primary/default/other feature refs were preserved.

The original preseed payload and300-second timeout, success path, subsequent
assertions and outer cleanup are unchanged. A recoverable failure attempts one
fixed read-only `ct_execute` batch before the existing ensure deletes the
container, then bare-raises the original exception. Capture exceptions/statuses
do not replace it; existing cleanup-error semantics remain unchanged. Dead
machines, unrecoverable timeouts and closed driver streams skip capture without
opening another connection. Failure evidence has its own45-second budget and
elapsed/status labels; it is not extra preseed operation time.

Only Incus/systemd versions, explicit service/socket properties, last80unit
journal entries, numericMainPID PID/PPID/state/wchan/comm and one local`/1.0`
completion status are requested. API stdout is discarded. Inner commands have
short deadlines/1second kill allowances; streamed output is limited to65000bytes
plus a clipping notice below64KiB, draining remaining output. Outer timeout may
leave partial capture; no guarantee every later command/API is reached and no
retry follows. No readiness gate, service write/restart, package change, host
inventory, argv/environment, arbitrary file, secret/database dump or cleanup
refactor is added. Incus base is shared by Arch/Debian/Fedora registrations;
no exported runner/CLI/Nix contract or external consumer pin changes.

Meaningful quick proof uses the actual Nix-generated owning script and actual
candidate OSVM exception/machine interface definitions with a verifying fake
machine; actual capture shell runs against stub commands. It proves success
does not capture, unchanged payload/deadline/later assertion, one capture before
cleanup, identical original exception/backtrace after capture failure/nonzero,
dead/closed/unrecoverable skips, numericPID restriction, fixed budgets/commands,
API-body discard and clipping/draining. Final command:
`nix develop .#test-runner --command bundle exec rspec --options /dev/null test-runner/spec/test_runner/incus_preseed_diagnostics_spec.rb`
passed **11examples/0failures**,1.47s plus0.193s load. Final targetedRuboCop:
one file/no offenses. Final amend ran normal enabled Nixfmt,
KernelEntryCorrectness, RuboCop and commit-message hooks: allPASS, no bypass.
Initial operation086 preserved source/lock hash and grammar passes but stopped
at missing`spec_helper`; corrected invocation exposed missing native context.
The first faithful shared-helper version passed11/0 after source-bound existing
native reuse. A routine test-only dependency simplification had already started
before lead steering; lead authorized finishing it once. Final spec explicitly
loads RSpec/stdlib and actual OSVM definitions, needs neither shared helper nor
native extension, and retains all11 cases and verifying interface. No test
expectation was relaxed. Production body stayed identical throughout.

Final tested file SHA256:
`base.nix=379358fc24a58e239ef02f58aca69d37971fb367a91a872214c8f8a1264976b0`;
`spec=4e0e4a04f46b164a1eca4918154df986865b7f285eaf6e7c876560003d8653bf`.
Unchanged lock SHA256
`b908d866e14db205dc1b2dea8e685a2f53e824dd20309d023dfd442c9716f5e8`.
Logs `/tmp/2026-12-07-test-suite-performance-incus-preseed-` suffixes
`quick.log`, `format.log`, `lint.log`, `spec.log`, `spec-native.log`,
`spec-final.log`, `lint-final.log`, `spec-final-verified.log`,
`lint-final-verified.log`, `commit.log`, `amend.log` retain actual setup/failure/
pass attribution. Earliernative reuse receipt stays historical; it is not an
input requirement of the final spec. All owned commands/sessions joined.

Review scope is this whole one-commit range and both files. Lead classified
HIGH risk and accepted retained reviewer0/Sol-xhigh's all-four-lane final review:
no findings, no obsolete history/migrations/pin streams. This establishes review,
not runtime qualification. Documentation routing:
fixture/spec → test maintainers and failure-contract rationale; design/results
→ this individual investigation/review evidence. No product/manual/AGENTS edit
is warranted for an internal failure collector with no new user interface.

Only after independent review and a separate lead release, the proposed one-case
entrypoint is `./test-runner.sh test --test-config tests/test-configs/ci.nix
--state-dir /tmp/2026-12-07-test-suite-performance-incus-preseed-1ea7597d5-1
-f --jobs 1 -t ci --prebuild -- 'incus/arch#latest'` from this worktree. Preserve
the existing8GiB/4CPU tank VM/10GiB disk, current stable kernel and normal cache/
prebuild/OOM settings; no lock refresh, unexpected local kernel build, full CI
or automatic rerun. This command is a proposal, **not executed**. The underlying
Incus stall remains unknown until an approved failed reproduction captures
the missing daemon state; a success would qualify only that attempt.

### Selected runtime preparation and stopped operation087

One batch is prepared at
`/tmp/2026-12-07-test-suite-performance-incus-preseed-run.sh`,7313bytes,
SHA256`f032519ea01fa38a22c5e4c8f45fd55d9ad046ae4bc69097fbe499286d623cb2`.
Shell and embedded Ruby grammar pass. Exact monitor argv was `bash <that-script>`
from the isolated1ea worktree above. Its only proposed test was the existing
selector. This original command remains preserved; the registered attempt below
never reached its test invocation.

Unique absent state is
`/tmp/2026-12-07-test-suite-performance-incus-preseed-1ea7597d5-1`.
Absent evidence directory is
`ci-performance-raw/incus-preseed-runtime-1ea7597d5-1/` (`wrapper.log` and
`native.log`); absent persistent roots are
`gcroots/incus-preseed-1ea7597d5-1/{runner,source,selected-config}`.
All are owned/ignored/untracked. Normal launcher additionally roots its package
at this isolated worktree's own`result/test-runner`, also absent. Static checks
find supported CLI/config/actual helper, Nix executables/daemon and KVM access;
no local OS-test config or vendored Nixpkgs override. Available disk106GiB and
shm27GiB are observations at preparation, rechecked by normal runtime allocation.

Future monitored preparation uses the normal package and existing
`RepositorySource.open`/`NixCli` contracts. It binds Nixpkgs/system to the actual
packaged wrapper, captures source identity through the owning source scope,
roots the selected JSON/closure before launch and retains the captured source
with an explicit indirect root while the automatic root is live. Persistent
roots sit outside automaticGcRoot registries. The actual runtime config must
match the rooted prepared config; otherwise report a provenance gap without
another realization or retry.

Existing Nix dry plans guard launcher and selected`incus/arch` configuration;
any planned Linux-version derivation build stops before realization, requiring
the normal cache producer. Host Nix currently has no builders,max-jobs64,
fallback enabled and vpsAdminOS/NixOS/numtide caches. This invocation scopes
`fallback=false` so a substitution failure cannot trigger a source fallback;
allocation/prebuild/resource settings remain ordinary. Cache/closure health
is **unverified until that monitored stage**. No recursive graph audit or new
builder framework is introduced.

The batch records preparation/test boundaries, exact source/config/resource/
kernel facts, runner exit/signal and config-match result. Existing guest logs
provide image/package and failure-capture details as available. Standard
TestEvaluator owns VM stop/join/destruction; retain state/logs and explicit roots
through terminal interpretation/recovery, without manual signals/deletion or
assuming quiescence. Actual elapsed is variable: prior failed parent~450seconds
plus preparation/live Arch package work. There is no arbitrary quiet deadline,
assertion reduction, second invocation or automatic rerun. These are preparation
contracts, not successful runtime outcomes.

**087 terminal: source guard failed, no VM.** Registered operation
`6cc80b197c664d59b603a1dc1d41e087` exited1 after17.1s, all owned command sessions
joined. Wrapper log starts22:13:59UTC, builds/roots the packaged runner by
22:14:09, enters the existing declared environment/source scope, then raises
`captured source differs from committed candidate`. It stops before the
selected-config dry plan/build, normal test-runner invocation or VM launch.
State directory is absent; no config/native.log/runner.exit or QEMU identity
was produced. This is a preparation/identity gap, not an Incus test result.

The only persistent root is
`gcroots/incus-preseed-1ea7597d5-1/runner` →
`/nix/store/zq85gc6mkdgdqjjgf3qxs4l3z3kjb86w-test-runner`.
Records retain `wrapper.log`2869bytes and`runner-dry.log`226bytes plus
[terminal-receipt.json](ci-performance-raw/incus-preseed-runtime-1ea7597d5-1/terminal-receipt.json).
No source/config root was reached. The existing resolver output and its recorded
derivation are unavailable at inspection; they were not rebuilt or recovered.
Normal Nix root-query output verified the runner root and reported pruning three
already-stale indirect Nix links; no manual root or session cleanup occurred.

The wrapper asserted revision/cleanliness **before saving** returned source_info,
so the failing field/value cannot be recovered from its log. Owning code defines
symbol keys `sourcePath`(String), `revision`/`shortRev`(String or nil),
`dirty`(Boolean or nil); failed captured-byte Git comparison can clear revision.
There is no established string-key mismatch. Original/live1ea/treefcda Git
tracked files and porcelain are clean, with no GIT_DIR/WORK_TREE/INDEX override;
that does not establish cleanliness of the now-unavailable captured bytes.
The revision/clean guard must remain strict.

The grouped static audit confirms the actual packaged Nixpkgs/system matched
the declared environment in087; actual Ruby APIs loaded. NixCli's existing
testJson parent/config argument and latest selector, source-resolved CI path,
JSON machine/resource fields and persistent-versus-automatic root interfaces
match their owning definitions. Their actual selected config/cache/VM values
remain untested because087 stopped earlier. No recursive graph/source campaign,
new product check, source/index edit or uncertain inline evaluation followed.

Shortest remaining command is **metadata-only**, reusing the rooted runner:
`bash /tmp/2026-12-07-test-suite-performance-incus-source-preflight.sh`,3608bytes,
SHA256`aa356dd06840f89be855a162230151175c539ea0f421b163f48fa0c74b2e584f`.
Same frozen worktree; shell/embedded Ruby grammar pass. It uses existing
RepositorySource.open, saves returned identity/types before validation, retains
the captured source while its automatic scope is live, and reports specific
missing/type/revision/dirty failures. It does **not** rebuild the runner or proceed
to selected configuration/test/VM. New absent paths are
`ci-performance-raw/incus-source-preflight-1ea7597d5-2/` and
`gcroots/incus-source-preflight-1ea7597d5-2/source`.
That API needs resolver evaluation/possible realization, so it ran only through
fresh monitor088, not inline. Its terminal result follows; zero selected test
invocations have run and no automatic second Incus trial is authorized.

**088 terminal: captured revision matches, dirty guard correctly rejects.**
Metadata-only088 exited1 after8.8s; session73021 and all operation commands joined.
The saved identity is a Hash with symbol keys and actual types:

| Field | Saved value | Ruby type |
| --- | --- | --- |
| sourcePath |`/nix/store/g20pc44zj175lbk45f4qxm62j8q192rf-source` |String |
| revision |`1ea7597d5ba37a6a786aa8553c06613e3d3c2c37` |String |
| shortRev |`1ea7597` |String |
| dirty |**true** |TrueClass |

Exact error is **`dirty is not false: true`**. This is the owning API's actual
captured-byte dirty classification, not a missing field/type, different revision
or merely unknown metadata. It must not be bypassed. The original Git cleanliness
checks passed, which alone does not establish that captured source bytes match
the commit. Which changed/extra bytes produced the classification was not
investigated by this receipt assembly; that interpretation is lead/architect-owned.

`gcroots/incus-source-preflight-1ea7597d5-2/source` now retains that exact
existing source directory outside automatic-root cleanup. Earlier runner root
remains intact. Records under`ci-performance-raw/incus-source-preflight-1ea7597d5-2/`
contain`source-info.json`173bytes,`source-info-types.txt`85bytes,
`metadata.log`1928bytes and a compact [terminal receipt](ci-performance-raw/incus-source-preflight-1ea7597d5-2/terminal-receipt.json)
with hashes/effects. No selected configuration build/test/VM command exists in
this preflight, and none was reached; original VM state remains absent. No
Incus/capture/cleanup result follows. Both commands/scripts and roots are
preserved, with no retry, source/index edit, further evaluation/build or host
action. Next dependency is interpretation of the retained source difference,
not an automatic runtime continuation.

**Artifact-isolation remedy prepared.** Architect's accepted retained-byte
comparison proves all3517tracked entries/2749blobs match1ea/treefcda;8108extra
entries are exactly development`.gems`, generated root/test-runner`Gemfile.lock`
and the copied native extension. RepositorySource intentionally includes them;
its`dirty:true` result was correct. No product/framework/metadata bug or reason
to weaken the guard follows.

One fresh detached checkout was created at
`worktrees/2026-12-07-test-suite-performance/vpsadminos-incus-preseed-exec-1ea7597d5`,
exact1ea/treefcda. Ordinary Git/post-checkout hooks returned0 using the existing
external hook gems and Ruby3.4.12; no bypass or repeated creation. Tracked state
is clean and untracked/ignored extras are both0. Development bundles, both
generated lockfiles, native.so and`result/` are absent. Reviewed checkout,
refs,087/088 evidence and captured-source/runner roots are unchanged.

Corrected future batch:
`bash /tmp/2026-12-07-test-suite-performance-incus-isolated-run.sh`, from that
fresh execution checkout;8537bytes, SHA256
`d6642d64d0c72691588cd65eecfffcad2ce880f914b5a2fa5db1eda86a17c396`.
Shell/embedded Ruby grammar pass. It reuses the already-rooted runner and its
hash-bound packaged GEM/RUBYLIB/Nixpkgs/system/Ruby declarations entirely outside
the captured checkout. No Nix development-shell bootstrap, runner rebuild or
test-runner.sh result link is introduced there. The final supported packaged
`bin/test-runner` target is called directly with ordinary repo-root/revision
environment binding, same CI config and exact`incus/arch#latest` selector.

Its single actual source guard records identity/types and retains source before
asserting exact1ea/dirtyfalse. Only after that succeeds does existing selected
JSON/cache/root preparation proceed, then one normal8GiB/4CPU/10GiB case. Existing
stable6.12.121/Linux-cache stop, scopedfallbackfalse, resource allocation, package
flow,300-second preseed and45-second diagnostic budgets remain unchanged.
Normal CLI source authority and runtime/prepared-config comparison remain intact.
No new evaluation/realization or VM occurred during this preparation.

Fresh absent records/roots are
`ci-performance-raw/incus-isolated-1ea7597d5-3/` and
`gcroots/incus-isolated-1ea7597d5-3/{source,selected-config}`; unique absent state
is`/tmp/2026-12-07-test-suite-performance-incus-isolated-1ea7597d5-3`.
The reused runner remains under its original root. Static proof is retained in
[incus-isolated-preparation.json](ci-performance-raw/incus-isolated-preparation.json).
One guard failure stops; one actual case has no automatic second invocation.
Normal driver join/destruction and evidence/root retention rules still apply.
Fresh monitor registration was the launch dependency; the attempt follows.

**089 terminal: clean source proven; custom kernel guard overmatched packaging.**
Operation089 exited1 after16.4s, session96464/all commands joined. Actual source
metadata returned revision1ea/shortRev1ea7597/**dirtyfalse**, with source path
`/nix/store/rpfcwh3np08br2b7y8rc2w8dlr63lm8f-source`, retained under
`gcroots/incus-isolated-1ea7597d5-3/source`. The fresh-checkout remedy worked.
Selected testJson dry planning succeeded, listing19derivations; no selected
configuration realization/root, normal test invocation or VM followed. State is
absent, with no native.log/runner.exit. This is not an Incus assertion result.

The custom prefix regex incorrectly treated
`/nix/store/snhk9dvagb7yxmy52a62v0cgdm0b094d-linux-6.12.121-modules-shrunk.drv`
as a source compilation. Its retained derivation instead runs
`modules-closure.sh` over existing
`/nix/store/r689dx9jck8l57xhcwas1mbnn7yzfjxa-linux-6.12.121-modules`.
The script uses modprobe dependency lookup, copies selected modules/firmware,
strips references and runs depmod; it does not compile Linux. Owning
`os/packages/linux/manual-config.nix:424` declares the genuine `linux` producer
with version6.12.121 (`linux-6.12.121.drv`), absent from the19planned builds.
This establishes a preparation-check error, not a missing-kernel-cache or
resource blocker. Proof is retained in089's`modules-shrunk.drv.json` and
`modules-closure.sh`, script SHA256
`3621f4d7d23aa3a8226a66a1f75e2fbfb0a87a2c3b16ade18415fd5ae8e118b9`.

Originald664wrapper/source-info/dry plan/root remain unchanged;
[terminal-receipt.json](ci-performance-raw/incus-isolated-1ea7597d5-3/terminal-receipt.json)
records actual effects/hashes. Saved clean source-info SHA256 is
`3931d53ffc1e95fc7913c3ba217377d29f0e0e66098cb168291e39ea65cf92df`.
There is no need to recapture successful source metadata or rebuild the runner.

At the 089 preparation checkpoint, the remaining command was
`bash /tmp/2026-12-07-test-suite-performance-incus-continuation.sh`,8427bytes,
SHA256`04de71facd1f1610484a86427ce61765fb9f25e0c238a222611ac1fd4de79acd`,
from the same clean execution checkout. Shell/embedded Ruby grammar passed;
execution had not yet begun. It reuses the actual immutable089source path/metadata and
rooted package through existing NixCli APIs, without a fabricated RepositorySource
or repeated capture. Immutable hashes/roots/Git cleanliness are checked, then
the dynamic dry plan is refreshed before realization. The guard exempts **only
the exact verified modules-shrunk derivation**; base Linux or any other unknown
kernel producer still stops. Dry-plan errors are not caught/ignored, and scoped
fallbackfalse remains. All ordinary resources, deadlines and one-case intent
remain unchanged, including normal runner authority and runtime-config matching.

Fresh absent records/config roots are
`ci-performance-raw/incus-continuation-1ea7597d5-4/` and
`gcroots/incus-continuation-1ea7597d5-4/selected-config`; state is
`/tmp/2026-12-07-test-suite-performance-incus-continuation-1ea7597d5-4`.
Existing source/runner roots protect reused inputs through consumer/recovery.
[Preparation receipt](ci-performance-raw/incus-continuation-preparation.json)
binds the frozen command. No evaluation/build/VM/retry was performed during
this diagnosis/repair. Lead acceptance and fresh registration precede the
still-unlaunched single Incus case; once run, it has no automatic second trial.

**08a terminal: realized configuration; Unix socket prevented boot.**
Operation `6cc80b197c664d59b603a1dc1d41e08a` exited 1; session 85739 joined.
The recorded 82.1s watcher duration is separate from the wrapper's wall timestamps.
Clean actual 1ea/dirty:false source proof was reused; the 19-derivation plan and
selected configuration realization succeeded without Linux source compilation.
Rooted config `/nix/store/7xr4z6nlsw8yy7dmw6qjkkxzx5xa0583-os-test-incus-arch.json`
has SHA256 `929f52d158c75ae43d7d186e58665074e4a7e6722fdfbcf49aebaedb6aada59c`.
Its actual schema retains one 8192 MiB/4 CPU guest, 4 cores×1 socket×1 thread, 10 GiB
managed disk, stable 6.12.121 kernel, one driver shell and only the built-in
`vmSharedDir` filesystem. The normal packaged runner invocation ran
22:48:45–22:49:06Z, including ordinary discovery/prebuild; it admitted the one
script at 22:49:05Z and reported unexpected failure after 1.13s. Actual runtime
configuration bytes equal the retained rooted preparation.

QEMU PID 1078555 launched and exited 1 at 22:49:06Z: socket
`/tmp/2026-12-07-test-suite-performance-incus-continuation-1ea7597d5-4/socks/76fcf6bed1a04f2b-fs-vmSharedDir.sock`
is 112 bytes, whereas QEMU requires fewer than 108. Virtiofsd PID 1078486 also
reported `path must be shorter than SUN_LEN`. The 103-byte shell socket fit;
its later closed-stream boot-wait error and cleanup's nil-server error are
downstream driver failures. No guest boot, Incus installation/preseed or new
failure-local capture occurred. Machine logs record QEMU exit, `kill SIGNAL:NONE`
and `destroy`; both recorded PIDs are absent, no process matches the owned
state/socket identity, and no socket, managed disk or shared directory remains.
The stale pid text, failed state/logs and all roots are preserved; no manual
signals/deletion occurred. [Effect receipt and hashes](ci-performance-raw/incus-continuation-1ea7597d5-4/effect-receipt.json)
and its `launch-logs/` copies retain the deciding evidence.

Lead released a state-path-only correction. The same normal packaged command
uses fresh absent `/tmp/i1ea-1`; actual owning hash/path definitions and selected
schema derive exactly two sockets: shell 45 bytes and `vmSharedDir` 54 bytes, both
below 108. [Frozen command](ci-performance-raw/incus-short-1ea7597d5-5/command.txt)
is 746 bytes, SHA256 `87e68442c3e84e116c7cf424ff8d95a0a9becc20610332a157c3210d5af97289`;
shell grammar passes. [Preparation receipt](ci-performance-raw/incus-short-1ea7597d5-5/preparation.json)
binds cwd/argv/log and existing runner/source/config roots. There is no separate
source/config/cache preparation wrapper: the normal runner retains its ordinary
cached discovery/prebuild. Resources, selection, original 300s preseed and 45s
diagnostic budgets are unchanged. Fresh monitor registration precedes execution;
after join, compare actual config bytes and inspect normal teardown/capture.
At that preparation checkpoint no corrected launch had run; the subsequent
completed attempt follows. No automatic second trial is authorized.

**08c terminal: original timeout reproduced; bounded capture found Incus abort.**
Lead reports08b was a monitor shell-quoting failure before runner start, with no
child/session effects; it is not an Incus result. Operation
`6cc80b197c664d59b603a1dc1d41e08c` then invoked the unchanged 746-byte command
file directly through Bash. It exited 1 after the reported 720000ms;
session75718 joined. Exactly one parent/script was selected, admitted and
terminal: `incus/arch#latest`, unexpected failure; script 677.57s, parent 698.08s.
No additional case was run.

The guest booted, created Arch container `incus-15c2`, and completed pacman
installation with status0 in 52.07s. Transaction receipts list Incus7.7.0-1,
cowsql1.15.9-1, sqlite3.55.0-1 and raft0.22.1-1; capture confirms Incus CLI7.7
and systemd262.2-1. The image receipt is Arch20261205. Runtime library linkage
was not captured. The unchanged `incus admin init --preseed` command ran
23:08:22–23:13:16UTC on December9, recorded elapsed293.07s, then SIGTERM with
protocol reply124/`replies_consumed`. The final exception remains the original
`OsVm::TimeoutError`; later Incus semantic assertions were not reached.

The failure-local batch ran **once before cleanup**, 23:13:16–23:13:24UTC,
status0 in 8.219s under its separate45s budget. Its 2425-byte retained output was
not clipped. Guest journal records `incusd[1171]` at00:08:27.566461CET failing
`src/vfs.c:1062: vfsWalWrite: Assertion 'frame != NULL' failed`; systemd then
reports `code=dumped, status=6/ABRT`. At capture, service state is
`activating/start-post`, `MainPID=0`, `Result=core-dump`, `ExecMainCode=3`,
`ExecMainStatus=6`, while the socket remains `active/running`. Process-state
capture correctly skips MainPID0; local `/1.0` completion times out124, with its
body discarded. No native backtrace, core payload or build linkage is retained.
This establishes a daemon abort during this attempt's startup followed by the
preseed timeout; whether old CI failures had this same daemon failure remains
unproved. Socket activity did not imply
daemon readiness. [Bounded pre-cleanup output](ci-performance-raw/incus-short-1ea7597d5-5/precleanup-output.txt).

Architect0's separate [cowsql/SQLite WAL causal brief](design.md#december-10-incus-result-cowsqlsqlite-wal-incompatibility)
matches the exact installed versions/assertion to Incus issue4622 and the
inspected SQLite page-first versus cowsql header-first allocation mechanism.
Guest linkage/core limits above remain explicit; external backtraces are not
this guest's evidence. Upstream cowsql PR50 is open/unmerged and no released
fixed Arch package is established. Package selection or backport review is the
next lead-owned dependency; no new run or package/source change is released.

Actual runtime config resolves to the same rooted `7xr4…` path and identical
SHA256 `929f52d158c75ae43d7d186e58665074e4a7e6722fdfbcf49aebaedb6aada59c`.
Recorded QEMU parameters retain8192MiB,4CPU/4cores×1socket×1thread,10GiB disk,
kernel `/nix/store/88hv7hil5bf7gcpw6q4h1mywxwwhpdqz-linux-6.12.121/bzImage`,
and the prepared initrd/system/squashfs. Final read-only Git inspection confirms
exact1ea/treefcda, clean execution checkout and no ignored extras; original
actual clean source-info/root proof is reused, without claiming a new standalone
runtime source-info receipt. All three persistent roots remain intact.

Existing container deletion starts only after capture and returns0; redundant
user deletion returns1/`user not found` under existing ignored cleanup behavior,
then image prune returns0. Driver stop follows; QEMU PID1164301 exits0,
virtiofsd PID1164266 logs client disconnect/shutdown, then machine logs
`kill SIGNAL:NONE` and `destroy`. Both child PIDs and runner1162021 are absent;
no matching owned process, socket, managed disk or shared directory remains.
State, stale pid text and prior failure receipts are preserved; no manual signal
or deletion occurred. [Compact result and SHA256 receipt](ci-performance-raw/incus-short-1ea7597d5-5/result.json)
binds all inputs and copied `state-logs/`, including the primary exception,
shell/machine logs and prebuild selection. Product source/review are unchanged.
One selected attempt is complete; no retry, fix, further check or VM is queued.

**December10 current-staging relevance check: keep the diagnostic.**
Canonical SSH `ls-remote` observed `refs/heads/staging` at
2026-12-10 09:12:39.509091UTC as
`f92aab70997a0d5f038602aa3200e8221a4673fd`, tree
`20c6b7425e5fe930200498660d62794c066bffd1`, subject
`livepatches: clean owned metadata after rejected insertion (v2)`.
That exact commit was already present in the canonical bare clone; no fetch or
ref/worktree/index change was needed. Original013 is its ancestor, but diagnostic
1ea is not; their merge-base is013. `git cherry -v <staging> <1ea> <013>` returns
`+ 1ea7597…`, establishing no patch-equivalent inclusion. Current
`tests/suite/incus/base.nix` has the same blob as013
(`ababba0353836114be89097c86e58340e31a5d18`); the diagnostic spec is absent.
Arch/Debian/Fedora registrations and all Incus fixture files remain unchanged,
including Arch's normal pacman flow,300s preseed and ensure cleanup. No current
staging Incus/cowsql correction or retirement was found in the intervening eight
commits. This describes that source observation, not the peer's separate work.

Intervening `45efde389` adds392lines of livepatch-specific snapshot support to
`tests/runner/extensions/vpsadminos_logs.rb`; its generic collector still uses
`after_test_script_run`, after the Incus fixture's ensure deletes the container.
It does not supersede preseed-local capture. OSVM, runner library, CI config,
flake lock and image scripts are unchanged across013→current staging. Keep1ea's
bounded capture for future Incus startup failures on the remaining supported
Arch/Debian/Fedora paths; it is independently useful and has no conflicting
changes in its two owned paths. It does not repair cowsql, and the known incident
alone no longer requires another diagnostic reproduction. Coordinate any later
integration with the kernel-build-toolchains session's correction owner.
No adaptation is indicated by this source inspection; current-head application,
runtime compatibility and merge readiness were not tested or approved. No source
edit, rebase/cherry-pick, push/merge, CI read, evaluation/build/test or new VM ran.

**Current merged013 main CI failed during Incus initialization.**
[Run48384583056/attempt1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48384583056/attempts/1)
finished106successful parents and one unexpected failure, `incus/arch#latest`.
It repeats the savedf07 command-timeout signature; the underlying Incus hang
remains unresolved. The separate current013Livepatch pass and consumer passes
do not make this main run green. No retry or fix was performed by assembly.

## Current013 main full CI48384583056: repeated Incus init timeout

Workflow162100852/eventpush/staging, attempt1, exact merged source
**`0131d33dbbf08c28512dd7fb09579292a189519d`**, logged tree
**`c0c4506d08c58f390d3b1d679e588d399b299b93`**. Build148591468246 passed
19:19:54→19:41:48UTC on runner1/10650. Native
[148607037092](https://github.com/vpsfreecz/vpsadminos/actions/runs/48384583056/job/148607037092)
ran19:42:42→21:30:52UTC on **gh-runner3.int.vpsadminos.org/10916**.
Run-tests failed; evaluate-results reported one unexpected failure. Upload,
summary and state-cleanup steps succeeded. No build/provider failure is shown.

The initiating failure is `incus/arch#latest`: script427.42s, parent449.69s.
Boot/package setup progressed; Incus socket activation and the socket-or-service
`systemctl is-active` check returned0. Then `incus admin init --preseed`, with
a dir-backed default storage pool/profile payload, ran
**20:55:45→21:00:37UTC**, observed **292.69s**, before STATUS−1 and
`error: SIGTERM`. The harness records `OsVm::TimeoutError`, protocol phase
`replies_consumed` and a buffered124 reply. This locates a setup-command timeout,
not an Incus assertion failure, boot timeout or diagnosed resource/network issue.
The exact configured deadline is not established by these logs.

The retained oldf07 failure used the same init command/payload and exception/
SIGTERM/protocol signature, observed293.07s on runner2; current013 used runner3.
Current source/system/squashfs differ, while recorded QEMU/kernel/initrd and
8192MiB/4CPU/4core×1thread×1socket topology match. Repetition establishes the
failure signature across these two runs, not a causal relationship with the
cleanup change or a harmless-flake classification.

Available precleanup facts stop at successful socket activation and the timed-out
client call. Container deletion then succeeds21:00:37→21:00:41UTC; failure
diagnostics begin **21:00:43UTC, after deletion**. Their outer-VM process/kernel/
osctld state does not preserve the live Incus daemon, its journal or the blocked
initialization state. Socket activation alone does not establish daemon readiness.
Those missing service/client facts leave the hang's cause unresolved. Later
Incus functional work was not qualified. The failed VM's poweroff returns0,
QEMU exits0 and destruction is recorded; no whole-host cleanup/health inference.

Selected/admitted/terminal script ID sets match at **299**, across107parents:
**298successful IDs, one failed ID;106successful final parents, one unexpected**.
All IDs have terminal outcomes, which does not establish execution of every
intended assertion inside the failed script. The normal
`driver/rspec#script-attempts` first failure retries2/2 and succeeds separately.
No additional unexpected outcome is present in the final console summary.
No performance comparison or new baseline was prepared.

Raw directory `ci-performance-raw/main-013-48384583056-attempt1/` retains exact
run/jobs/artifacts JSON, native console, ID summary and only seven failed-parent
files extracted from artifact16338125491. ZIP2167606bytes, SHA256
**`d67127e37eff1d3ee69a4f4880ffadc13a9d31354f45a347dab3a4a6582499f7`**,
matches artifact/run/head metadata. All820member paths/symlink modes were checked;
expanded20066437bytes fits8MiB ZIP/64MiB expanded/2000member bounds. No evaluated
config JSON is published; full QEMU extra arguments are omitted. Native console
636734bytes, SHA256
**`0e5340b9c4b591cd16b21f077fc898816fd4263be681890f345a15dbb83a57de`**.
Architect0 received both retained Incus directories and the exact missing-state
boundary. Any further causal analysis/fix needs a separate lead package; this
receipt supplies no source-fix or rerun authorization. All collection joined;
no other-run API reads, SSH, host, source/index/ref or CI actions occurred.

**Older staging main CI atf07dfcc failed during Incus initialization.**
[Run48353014597/attempt1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48353014597/attempts/1)
finished106successful parents and one unexpected failure, `incus/arch#latest`:
`incus admin init --preseed` timed out after guest boot. The underlying hang
is unresolved. This result belongs to olderf07, not the newer013 cleanup
successor, and is separate from the Livepatch failure. No newer run was queried.

## Older f07 main full CI48353014597: Incus setup-command timeout

Workflow162100852/eventpush/staging, attempt1, exact source
**`f07dfccace52119c46da1981bddf4d8777692a1c`**, logged tree
**`825d4aed03b96e7bbd0067bd2993c748188d0b6f`**. Build148478471649 passed
16:45:16→17:02:11UTC on runner1/10650. Native
[148491264969](https://github.com/vpsfreecz/vpsadminos/actions/runs/48353014597/job/148491264969)
ran17:02:32→19:23:44UTC on **gh-runner2.int.vpsadminos.org/4793**.
Run-tests failed; evaluate-results correctly reported one unexpected failure.
Upload, summary and state-cleanup steps succeeded. This is a guest command
timeout, not a build/provider failure or evidence of old runner1 quota trouble.

The initiating failure is `incus/arch#latest`, admitted18:38:43.7055800 and
reported failed18:48:11.7612258UTC (parent568.05s, script546.99s). Guest commands
progressed through package/container setup; Incus socket/service activation and
`systemctl is-active` returned0. Then `incus admin init --preseed`, creating a
dir-backed default pool/profile, ran **18:42:52→18:47:45UTC**, observed293.07s.
The shell records STATUS−1, `error: SIGTERM`, followed by
`OsVm::TimeoutError`, protocol phase`replies_consumed` and a buffered124 reply.
These records establish where execution stopped, not why Incus failed to finish
or a measured configured300-second deadline. Subsequent Incus functional work
is not qualified; no separate failed expectation or boot timeout is reported.

Declared/admitted/terminal script ID sets match at **299**, across107parents:
**298successful IDs and one failed ID**, final106successful parents and one
unexpected failure. All scripts reached terminal outcomes, which does not mean
all intended assertions ran. The driver self-test's first
`driver/rspec#script-attempts` failure retried2/2 and passed; it is separate from
the sole unexpected Incus result. Passing scope remains passing, without
turning the complete run green. No performance comparison is made.

Failed-VM launch receipts bind kernel6.12.121, system path ending
`vpsadminos-26.05.git.f07dfcc`,8192MiB/4CPU/4cores×1thread×1socket. Complete
QEMU extra arguments are omitted; no evaluated-config JSON is in the artifact.
After failure, the tested container deletion and`poweroff -f` return0, QEMU
exits0 and machine destruction is recorded. Those are this VM's cleanup
receipts, not a new whole-host health proof. No OOM/resource/network/Livepatch
guard cause or harmless-flake classification follows from the timeout.

Raw directory: `ci-performance-raw/main-f07-48353014597-attempt1/`, containing
attempt-scoped run/jobs/artifacts JSON, native console, summary and only the
seven failed-parent files extracted from artifact16327075816. Archive identity
matches exact run/head; ZIP2491130bytes, SHA256
**`1c415db17ddba17dd39a51fe18c7423ebe35743f07888a7161d9010c49ed3188`**.
All820member paths/symlink modes were checked; expanded archive23656053bytes
fits the8MiB ZIP/64MiB expanded/2000member bounds. Only relevant failed-parent
logs/result were extracted. Native console639950bytes, SHA256
**`dfd5ae1ccba5fd6398992c653db6b892b3bce7e4d8521ab1b0feda32f0ec1f47`**.
Further causal diagnosis, if separately assigned, needs the Incus init/service
state before cleanup; no fix or rerun is justified by assembly alone. All
collection joined; no source, SSH, host, CI or newer-run action was taken.

**Historical measured OS full CI: PASS at408729ed.**
[Run48206835624, attempt2](https://github.com/vpsfreecz/vpsadminos/actions/runs/48206835624/attempts/2)
completed all107parents/299selected scripts on **runner3/ID10916**. Compared
with the retained successful full run on that same worker, native job elapsed
fell **3:10:32→2:10:24 (−1:00:08)**; attempt turnaround fell
**3:35:05→2:31:04 (−1:04:01)**. These are observed package results with
explicitly reduced coverage and source/cache differences, not isolated scheduler
savings. CPU-view165examples and original single-VM NFS66examples/four25-cycle
examples passed. Zero uploaded artifacts limits per-guest/config/guard/health
claims; the complete console and final success are retained.

## Successful final full OS run48206835624, attempt2

Workflow162100852; source **`408729edc5dffae3aefd0752d110920bc9a0e57b`**,
logged tree **`7f79293dd276645df323523dc487dc52d80825f3`**. This is the
explicit post-recovery rerun. Both recorded jobs belong to attempt2; cancelled
attempt1 times are excluded. Build148177292523 passed09:08:48→09:29:24UTC on
runner1/10650; native
[148189359765](https://github.com/vpsfreecz/vpsadminos/actions/runs/48206835624/job/148189359765)
passed09:29:26→11:39:50UTC on **gh-runner3.int.vpsadminos.org/10916**.
Run/evaluate/summary/cleanup steps passed; successful unfiltered upload was
skipped and artifacts API reports0. No second collection or missing-artifact
follow-up was launched.

Selection, admissions and terminal ID sets match at **299unique scripts**.
There are107successful final parent outcomes:231explicit successful script
messages plus68successful sole-default parent completions account for every
selected ID. `driver/rspec#script-attempts` intentionally fails its first attempt,
is retried2/2 and succeeds; the retained successful baseline has the same driver
self-test pattern. This is not an unresolved final failure or silently omitted
script. All299IDs are listed in the retained native inventory.

Actual profile is ci/tagci/whole suite/jobsauto/prebuild enabled/stopfalse;
logged **`Test order: cost-random`**. Runtime detects100GiB assigned,
99.2GiB available,8GiB reserve, **91.2GiB RAM/72CPU** limit and367.1GiB shm.
Preparation retains three instantiate/realize slices, max11jobs and inherited
local max-jobs48. The before full success
[47858054301/attempt1](https://github.com/vpsfreecz/vpsadminos/actions/runs/47858054301/attempts/1),
native146777776817, ran on this same runner3/10916 at91.3GiB/72CPU, exact
f2b3b9820d7b4d59a28d2b11a506b3ab098bba70. Existing before receipts were reused.

| Phase / same-worker full-run comparison | Before47858054301 | After48206835624 attempt2 | After−before |
| --- | ---: | ---: | ---: |
| Created→latest job completion |3:35:05 |2:31:04 |**−1:04:01** |
| First job start→latest job completion |3:31:14 |2:31:02 |−1:00:12 |
| Created→first job start |3:51 |0:02 |−3:49 |
| Build job, both runner1 |14:47 |20:36 |+5:49 |
| Build completion→native start |5:55 |0:02 |−5:53 |
| Native job |3:10:32 |**2:10:24** |**−1:00:08** |
| Run-tests step |3:01:31 |2:10:12 |−51:19 |
| Discovery before preparation |4:26.979 |1:11.700 |−3:15.279 |
| Preparation |1:00:55.878 |**30:55.196** |**−30:00.682** |
| Admitted execution interval |1:56:08.587 |**1:38:05.227** |**−18:03.360** |

After preparation is09:30:42.6998515→10:01:37.8960203UTC; execution is
10:01:37.9008056→11:39:43.1279430UTC. Preparation contains evaluation/build/
cache work, and admitted execution includes parent setup/VM/scripts/cleanup;
neither is relabeled pure guest time. Attempt API created09:08:46 and
run_started09:08:44 disagree by2seconds; the table uses the recorded creation
and actual job boundaries, never updated_at or cancelled attempt1 history.

NFS starts **34.980ms** after runtime begins and is last to finish:
10:01:37.9357854→11:39:43.1279430, **1:38:05.192**, with no post-NFS parent
work. The previous last parent finishes11:24:20.2990771, leaving **15:22.829**
of single-parent tail. Before NFS waited52:45.827 for admission and then took
**1:03:22.76**. Thus NFS itself was **34:42.432 longer** in this observation;
earlier admission coexists with a shorter complete native interval. Its runtime
is not assumed fixed or attributed entirely to the mount-reader change.

All66NFS examples succeed. Protocol4.0/3/4.1/4.2's25-cycle examples pass in
13:34.16/13:28.41/13:19.57/8:14.17 respectively, preserving the original
four-protocol100-cycle workload. Console does not forward the four explicit
reader-equivalence guard receipts or final unmount/tracing/poweroff commands;
parent success and workflow state cleanup are proven, individual guest cleanup
and health snapshots are not separately retained. State-directory removal is
logged11:39:44.0476661UTC.

CPU-view/cgroups-v2 passes **165/165examples**, admitted10:34:38.9913063,
finished10:54:22.0425648 (**19:43.05**); reservation is **2VMs/8GiB RAM/16CPU**.
cgroups-v1 passes155examples and finishes10:55:20.5569111. The source contract
uses4096MiB/8CPU per cgroups-v2 role, stable/unstable kernels and unchanged
topology; the console prints kernel catalog6.12.121/6.18.49 and the assertion
results, but no actual per-VM QEMU/config/topology receipt. It cannot independently
prove each guest's RAM or full input graph. No aggregate kernel-health/taint
receipt, guest dirty flag or complete evaluated configuration was uploaded.

The before inventory114parents/321scripts becomes107/299 by exactly
**eight duplicate kernel script copies**, **two user-retired host/default tests**
and **twelve user-retired guest persistence scripts**; no new ID replaces them.
The eight unique scripts remain selected under the kernel umbrella. Remaining selected IDs
are identical, including NFS; exact ID equality does not claim unchanged source
or inputs for every assertion. This is one successful pair on the same worker,
with different source, coverage, cache and host conditions; quota recovery and
image reclamation preceded attempt2. No CPU/RAM normalization, savings percentage
for equivalent scope, or controlled scheduler/reader causal attribution is made.
Supporting RSpec/RuboCop406 PASS retains its scope; Livepatch406 startup failure
remains unresolved, and408 diagnostics are not a qualification fix for it.

Raw prefix `ci-performance-raw/vpsadminos-48206835624-attempt2-` retains
run/jobs/artifacts JSON, native-inventory, summary and native console636367bytes,
SHA256 **`8f14aea29da4fe87a8434c5e2d24bb98496eaa6d143e82ac66fd33895aee6738`**.
Raw storage was checked ignored/untracked before writing. No artifact ZIP exists
to hash/extract. All collection joined; no new CI, SSH, source/index/ref or host
mutation, review or next measurement follows from this assembly.

**Historical main full CI at406b755 failed after runner communication loss.**
[Run48188755744](https://github.com/vpsfreecz/vpsadminos/actions/runs/48188755744),
attempt1/workflow162100852, now has an identity-bound **partial native snapshot**
recovered by owner2 after the provider-only collection. It records299selected
scripts/107parents,17parent admissions, six successful parents and62successful
script completions. No failed assertion is visible, but CPU-view was not admitted
and NFS has no terminal result. Full coverage, cleanup and performance remain
unestablished. Provider upload/evaluate/cleanup steps remain pending in terminal
metadata. The supporting Livepatch failure is separate.

## Main full run48188755744: terminal job, missing native evidence

### Recovered native snapshot: partial outcomes, no final qualification

Owner2's single closed read-only SSH capture is bound to **runner1/ID10650,
job147924037434**, exact repository109335108/run48188755744/attempt1 state,
matching Worker identifiers and the service's `/ci` bind. Saved provider/build
identity supplies source406b755; this capture adds no independent guest tree,
cleanliness, lock/configuration or complete evaluated-input proof. It must not
borrow the focused run's guest provenance or passing results.

All three captured log hashes, six result-text hashes and the transport hash
match [receipt.json](ci-performance-raw/ssh-native-48188755744-attempt1/receipt.json).
The125569-byte `test.log` is the entire file present at capture, **not a final
complete run log**. NFS runner log4730bytes is also incomplete; prebuild
`build.log` is only262144bytes of5094422bytes. No new collection was performed
for this reconciliation.

| Recovered boundary/outcome | Recorded evidence and limit |
| --- | --- |
| Selection |299unique script IDs/107parents, matching intended full inventory |
| Actual runtime profile |`cost-random`;100GiB assigned,98.8GiB available,8GiB reserve,90.8GiB RAM limit;72CPU;367.1GiB shm limit |
| Run-step start→first runtime record |00:17:27→00:54:31UTC,37:04 combined discovery/preparation envelope; separate prebuild boundaries unavailable |
| Native records present |00:54:31→01:08:41UTC,14:10 observed prefix; not full native duration or crash time |
| Parent admissions/results |17admitted; six`expected_success` result texts; no final aggregate or unexpected result visible |
| Script completion messages |62unique successful IDs;237selected IDs have no completion message in this snapshot |
| NFS |First admission00:54:31,1VM/8GiB/4CPU;15/66examples passed; protocol4.0's25-cycle example entered and one reader-equivalence guard matched |
| CPU-view |cgroups-v1/v2 selected; neither parent admitted in the saved prefix; no actual4GiB/role or165-example outcome |

The six successful parents are `ebpf-livepatch`, `rtnl-watchdog`, `driver/nixos`,
`driver/parallel-test-scripts`, `dist-config/systemd-rundir` and
`kernel/memory-view/cgroups-v1`. The last is **memory-view**, not CPU-view.
Initial reservations reached90/90.8GiB and62/72CPU; later logged RAM waits
do not establish a failure cause. NFS has no completed25-cycle receipt,
100-cycle/four-guard proof, parent finish or final cleanup in this capture.
An entered cycle example and one guard are partial progress, not a passing
protocol or suite. No failed assertion, retry/refusal or CPU/NFS failure is
visible; remaining assertions/outcomes are unknown rather than successful.

Provider job completion01:19:29 is10:48 after the last saved native record;
neither boundary identifies when the runner/host failed. Owner2 observed service
auto-restart/MainPID0, ExecMainCode2/Status6 and no RunnerWorker/Listener or
prebuild PID, without proving child/guest teardown or an OOM/network cause.
The retained same-worker baseline gap below remains: no verified completed full
runner1 baseline package and no completed after runtime, so no numerical
performance acceptance is possible. Derived IDs/timestamps are in
[partial-summary.json](ci-performance-raw/ssh-native-48188755744-attempt1/partial-summary.json).
Owner2 received the partial assertion/resource findings; diagnosis remains in
[implementation-scheduler.md](implementation-scheduler.md). No source fix,
rerun or further evidence work is implied.

### Initial provider-only receipt, before recovery (retained history)

The following records the original provider-evidence boundary. The partial
snapshot above supersedes its lack of any native records, while final native
results, complete artifacts and full performance evidence remain missing.

Run metadata and the successful build checkout identify published source
**`406b75524817c6205faa66a72aeddd448cb8e3d3`**. Native runtime tree, evaluated
inputs/lock/configuration, actual resource limits, prebuild boundaries, order,
admissions and final inventory are unavailable. Expected full scope is
107parents/299scripts, CPU165examples with both roles4096MiB, and original
single-VM NFS66examples/100cycles/four reader guards. Those expectations and
the earlier focused proof are **not actual outcomes of this full run**.
The build log records `TEST_RUNNER_PREBUILD: true`; native execution of that
profile cannot be verified without its missing log.

| Recorded job boundary, UTC | Result / elapsed |
| --- | --- |
| Created Dec8 23:39:23→last job end Dec9 01:19:29 |1:40:06 terminal workflow span, not completed-suite time |
| Created→first job start23:39:25 |0:02 |
| Build147910717432, Dec8 23:39:25→Dec9 00:04:16 |SUCCESS /24:51 |
| Build end→native start00:17:21 |13:05 gap; cause not assigned |
| Native147924037434, Dec9 00:17:21→01:19:29 |FAILURE /1:02:08 job span |
| Run-tests step start00:17:27→job end |1:02:02; step completion unrecorded |

Both jobs ran on **gh-runner1.int.vpsadminos.org/ID10650**. The saved check-run
annotation says **“The self-hosted runner lost communication with the server.”**
Its generic CPU/memory/network possibilities are not measured causes. No failed
parent/script/assertion, actual selected/admitted/terminal counts, retry/refusal
outcomes, NFS cycles/readers/cleanup, CPU memory/assertions or final tail can be
established. In particular, even admission versus preparation at interruption
is unknown; cleanup must not be assumed. Owner2's bounded diagnosis is in
[implementation-scheduler.md](implementation-scheduler.md).

Retained same-worker metadata includes successful run47769393275/attempt1,
native146469721866 at837c80ae0692da857a382c1aa167457b6d563968,
Dec7 07:26:37→10:34:02 (3:07:25). Its console/full scope/resources are not
retained, so it is metadata context, not a verified full baseline package.
The retained runner1 syslog-only success is focused and cannot substitute.
With this after run's native evidence missing, no same-worker execution,
preparation or successful speedup comparison is possible; other workers are
not substituted or normalized.

Bounded collection: native job-log endpoint returned **HTTP404**; artifacts API
returned **total_count0**. Attempt-scoped run-log archive is10659bytes,
SHA256`3a31a188895a3fb7b38aff7ab8c982003ff31fab0bbc8819dc905abc49aae076`.
Safe extraction checked member paths/symlinks and contains only two build files,
59258bytes total: no native log and no full test artifact. Metadata/error,
annotation, archive/extract and derived summary use raw prefix
`ci-performance-raw/vpsadminos-48188755744-attempt1-`; the empty native `.log`
is an unsuccessful-download placeholder, not a console receipt. Raw storage
was verified ignored/untracked before writes. Owner2 reused this single
collection; no source/check/CI/SSH/recovery action or further polling occurred.

**Supporting Livepatch qualification failed at406b755.** Terminal run48188755809,
attempt1, has43successful qualification rows and one failed Intel6.12.113.7 aged
transition on runner5. Workload startup failed its cleanup identity guard before
aged-transition checks; the original exception and actual worker identities were
not retained. Receipt-count closure consequently failed. Root cause remains
unresolved; this does not establish a CPU/NFS regression or a harmless flake.
The separate main full-CI result is outside this diagnosis. See the
[completed failure receipt](implementation-os-tests.md#completed-livepatch-failure-diagnosis--run-48188755809-attempt-1).

**Latest focused successor validation: PASS at406b755.** The one local combined
run at`406b75524817c6205faa66a72aeddd448cb8e3d3` /
`678dd2b7cfc1a563a0f0ff77b0f16b1a0542bec5` completed2parents/2scripts and
all231unique examples: CPU165at4096MiBperVM, original single-VMNFS66,
all100cycles and four reader-equivalence guards. All recorded guests exit0
and clean up; no observed OOM/fatal kernel marker. This launch validates the
RAM candidate and NFSreader behavior, not a universal limit or full-suite result.
Lead/architect selected this successor after the focused proof; earlier9783
selection and rejectede91split decisions below retain their historical scope.

Wrapperreceipt21:46:43→23:33:10UTC gives**106:27wall**; suite6190.53s,
CPUparent1269.71s,NFSparent6190.52s. About3:16before runtime includes launcher,
discovery and preparation; isolated prebuild durations are unknown because its
stage markers are untimestamped. Conflicting monitor9870000ms is not used.
At four actual same-cycle guards the new host mount reader took0.21s total
versus10.93s attached(98.1%less); all100hostreads total6.18s. This establishes
lower targeted read cost, without a cross-worker/full-CI speedup claim.

Recorded clean head/tree and launch/config facts are retained; guest build-info
reports`revisionDirty:true`. Runtimeconfig symlinks were read initially but their
store targets disappeared before copy after normal root release, so full retained
runtimeconfigs are unavailable. Standard logs, extracted facts and remaining
proof limits are in[the completed receipt](implementation-os-tests.md), final
section. Earlier full-run failures stay failed. Owner2/lead separately own
publication and the one changed-head full-CI comparison; no rerun was launched
by result assembly.


**Historical post-split decision (superseded by focused successor above):**
Lead/architect rejected the NFS split and selected
`9783ab9dafae103d6df34a2f3b02709f2df6c366`. They applied the original
stop rule: no demonstrated NFS/native benefit justified the extra VM, setup and
changed cross-protocol history. Published`e91de4b5b9255ff2919aae2342a482e26164073b`
remains an experiment; it is not the selected delivery optimization. See the
[design's post-measurement decision](design.md). This is not a causal regression
or bridge-failure attribution and requests no further checks.

**Latest OS NFS-split result: full run48104112585 failed.** All108parents/
300scripts reached terminal outcomes;107parents passed and `dist-config/netif-bridge`
failed. Both NFS groups passed34+32examples and all four25-cycle protocol
receipts, with real overlap, but whole-suite passing qualification is absent.
Same-runner3 comparison below is observed failed-run timing, not a successful
speedup claim. Earlier OS result sections retain their exact historical heads.

**OS: same-runner attempt2 finished with FAILURE.** It reached final outcomes
for107parents/299selected scripts:106parents passed and `kernel/syslogns` failed.
Native job time was2:16:23 versus the previous runner2 full success2:55:07,
an observed38:44 shorter interval—not a successful speedup or qualification.
Failure can change executed assertions/timing; bounded diagnosis established a
boot timeout before syslog assertions, with precise cause unresolved. The latest user
instruction is to let runs finish and compare a previous run on the same runner;
earlier large-label/cancellation gates are withdrawn. The user retired the long guest
persistence suite and its exclusive fixtures; d1ef52… is a superseded target.
For successor9783ab9… run48022479891, attempt1 was cancelled, then attempt2
completed on runner2 with **107 parents/299 scripts attempted and one failure**.
A valid observed same-worker timing comparison exists, but full passing
qualification and successful performance acceptance have not been achieved.
Attempt2 ran on runner2 with the successful same-worker baseline identified below.
Earlier runner5 receipts remain historical evidence, excluded from current
primary performance conclusions.

**Focused assertion recovery passed on a different worker.** Completed manual
run [48066779620](https://github.com/vpsfreecz/vpsadminos/actions/runs/48066779620),
attempt1, exact9783ab9/tree7854ca, selected only
`kernel/syslogns#syslogns` with ci/tagci/prebuild=true/stop-on-failure=false.
Build147478762294 passed on runner2/4793,13:07:44–13:33:11Z; native147494852020
passed on **runner1/10650**,13:33:12–13:36:30Z. Exactly1parent/1script and
all9assertions passed (parent94.19s, script74.5s). Uploaded artifact16173805000
proves normal Stage1/Stage2 boot and equality with the failed launch of all five
recorded QEMU/kernel/initrd/system/squashfs paths and8CPU/8192MiB/2socket×4core
topology. Full extra QEMU arguments are omitted from both launch receipts;
the unchanged exact source preserves the1200s boot deadline. This recovers the
nine assertions for that focused launch; it does not turn the full attempt2
green, identify its boot-hang cause, prove transience/full-concurrency reliability
or change the same-runner performance comparison above. No further CI is needed
by default. Detailed receipt: `implementation-os-tests.md`, final section.

**vpsAdmin:** its completed full run passed. Active elapsed time decreased12:16(4.90%),
excluding its3:38:35 queue before the first job. Its native job decreased11:51
(4.79%); total created-to-complete turnaround increased because of that queue.
These are single-run observations with source/provider/cache/host limits,
not isolated scheduler effects or guarantees.

| Observed comparison | Before → after | Signed change(after−before) |
| --- | --- | ---: |
| OS native job,same runner2;afterFAILED |2:55:07 →2:16:23 |−38:44(−22.12%) observed only;106pass/1failure,no successful performance acceptance |
| vpsAdmin active first-job-start→last-job-complete |4:10:15 →3:57:59 |−12:16(−4.90%) |
| vpsAdmin native job |4:07:36 →3:55:45 |−11:51(−4.79%) |
| vpsAdmin whole created→last-job-complete |4:10:19 →7:36:34 |+3:26:15(+82.40%), includes3:38:35 after-run queue |

Baseline preparation by implementer3, updated2026-12-08 with terminal exact-base
vpsAdmin evidence, both terminal after results and bounded OS diagnosis.
Prior terminal coverage assembly is complete for its recorded heads. Current
OS successful performance acceptance remains blocked by attempt2's test failure.
Its terminal same-runner observations are below; neither a failed shorter run
nor old d1ef52…/runner5 evidence supplies a passing result.
no further test or monitoring is assigned by this record. No CI launch,
monitoring, build, test, source edit or commit was performed by this assembler.
Only this file and disposable untracked `ci-performance-raw/` were written.
Architect0 owns the measurement design; the lead owns dispatch and acceptance.

Decision outcome: split NFS passed66examples/100cycles and cleanup, overlapping
86:01.318, but its envelope was89:09.717 and native execution2:02:56.671 versus
same-worker baseline1:56:08.587(+6:48.084). Preparation savings are not causally
assigned to the split; n=1,source/cache and failed-suite limits remain. The
experiment's bridge failure is unresolved. Delivery9783 has a failed full run
at syslog boot plus a separate input-matched focused9-example pass, not an
overall full-green result. Consumer72d2 with providerd1ef52 retains its full
passing result. No bridge focus/full rerun, partition search or new optimization
is implied; all historical receipts below remain unchanged.

## Terminal NFS-split run on runner3: failed full suite

[48104112585](https://github.com/vpsfreecz/vpsadminos/actions/runs/48104112585),
**attempt1**, exact source **`e91de4b5b9255ff2919aae2342a482e26164073b`**,
logged tree`edb1c414fe44cd75615b708ebaa5daf7e5cf0ec6`, ended **failure**.
Retained Git source lock SHA256:
`e1db1237de2fe8d1291da1e4223dfa01c729f2d0a2302b1c73a4c9029c3d2dfb`.
Ordinary full`ci`, tag`ci`, whole-suite pattern, prebuild enabled; no rerun.

Native [147629838675](https://github.com/vpsfreecz/vpsadminos/actions/runs/48104112585/job/147629838675)
ran on **gh-runner3.int.vpsadminos.org/ID10916**, the actual same native worker
as retained exact-base47858054301. Assigned100GiB RAM,99.5GiB available at runtime,
8GiB reserve, **91.5GiB runtime limit/72CPU**; shm375.1GiB assigned/367.1GiB limit.
Before was91.3GiB/72CPU on runner3. Preparation used three instantiate/realize
slices,max11 jobs,inherited local max-jobs48. Logged `Test order: cost-random`.
No smaller-worker comparison is used for the numerical table.

Full selection/admission/completion sets agree at **300unique IDs/108parents**.
The artifact contains108 final parent result files:107`expected_success`,
one`unexpected_failure`. Failure is `dist-config/netif-bridge`,317.74s,
18:30:42.598→18:36:00.342UTC (parent result; no failed script completion
message was emitted). Native final summary107successful tests; run-tests and
evaluate-results fail, upload/cleanup pass. All selected scripts have terminal
coverage, but parent failure can omit intended assertions. Failure-specific
assertion/source/root-cause work is implementer1-owned; this record does not
diagnose it or convert shorter failed-run timing into qualification.
Owner1's [diagnosis](implementation-os-tests.md) reports the first post-renewal
`networkctl` JSON-status query exceeded its10-second driver deadline; the new
lease-timestamp predicate and later reconfiguration assertions did not execute.
Underlying delay remains unresolved and no safe source/timeout/retry fix was
established. Those missing assertions limit failed-run performance interpretation;
the separately passing NFS groups do not qualify the bridge behavior.

Inventory delta: previous9783 unsplit107/299 removes only`osctl/nfs-cancellation`
and adds`osctl/nfs-cancellation@v3-v40`/`@v41-v42`, yielding108/300. Against
exact-base114/321, eight duplicate copies, two host/default scripts and twelve
guest scripts remain retired; replacing the one NFS parent/script by two adds
one parent/script. The unsplit four-protocol single-VM history is no longer
ordinary CI; separate two-protocol histories are the approved context tradeoff.

Actual NFS evidence from each group's`test-runner.log` and`test-result.txt`:

| Group | Host UTC admission→parent completion | Duration / admission offset | Actual assertions/cycles |
| --- | --- | --- | --- |
| `osctl/nfs-cancellation@v3-v40` |17:34:11.370→19:03:21.083 |1:29:09.71 /+0.174s |34/34examples succeeded; protocol3=25 and4.0=25 completed cycles |
| `osctl/nfs-cancellation@v41-v42` |17:34:11.366→19:00:12.688 |1:26:01.31 /+0.170s |32/32examples succeeded; protocol4.2=25 and4.1=25 completed cycles |

All66 examples and100cycles completed, with no failed/incomplete NFS example
or protocol. Per-example names/results and per-protocol cycle receipts are
retained, including the two v3-only examples in the34-example group. Groups
overlap **1:26:01.318**; combined admission-to-last-group-finish envelope is
**1:29:09.717**, not the sum of their durations. Both groups are the first two
admissions; they finish33:46.783 and36:55.178 before whole native completion.
The earlier unsplit88:35.870 on runner2 is mechanism context only, not a
same-worker numerical speedup comparison or proof of half-time execution.

Both groups' final machine-shell receipts show STATUS0 for conditional unmount
of nfs1/nfs2, tracing-off, event-disable, tracing-instance removal and`poweroff -f`.
Their parents are`expected_success`; normal cleanup completed. Runtime shell/
console/dmesg command evidence is retained, but there is no separate aggregate
kernel-health/taint snapshot JSON. Do not equate STATUS0 for diagnostic commands
with an additional health oracle or invent a missing receipt.

| Phase / UTC boundary,2026-12-08 | Same-runner3 before47858054301 | Split afterFAILED | Observed after−before |
| --- | ---: | ---: | ---: |
| Created16:17:39→maxcomplete19:37:22 |3:35:05 |3:19:43 |−15:22(−7.14%) |
| Build147611045876,runner2,16:17:41→16:42:57 |14:47(on runner1) |25:16 |+10:29(+70.91%);different build workers |
| Build→native gap16:42:57→16:45:23 |5:55 |2:26 |−3:29 |
| Native job16:45:23→19:37:22 |3:10:32 |**2:51:59** |−18:33(−9.74%) |
| Run-tests step16:45:28→19:37:07 |3:01:31 |2:51:39 |−9:52 |
| Discovery before prep |4:26.979 |1:21.160 |−3:05.819 |
| Prebuild16:46:49.160→17:34:11.175 |1:00:55.878 |**47:22.015** |−13:33.863(−22.26%) |
| Native execution17:34:11.196→19:37:07.866 |1:56:08.587 |**2:02:56.671** |**+6:48.084(+5.86%)** |

These are observed intervals of a **failed full run**, not successful savings
or a causal scheduler/split effect. Full inventory changed through explicit
retirements; cache/load/source differences remain despite the same native
worker/capacity class. Whole/build/queue/setup/preparation are separate from
execution, and overlapping group times are never summed as wall time.
NFS groups passed, but native execution did not become shorter in this
same-runner comparison. Other work continued after both groups finished; final
parent is`kernel/cpu-view/cgroups-v2`, with41.804s single-parent tail after the
private livepatch-manager parent. No source/packing diagnosis is inferred here.

Artifact **16205773340**, `os-test-logs-48104112585-1-native`, **2527732bytes**,
SHA256 **`934a273fde3c4607ce9dd9ebcdecd89cd61986d8fd6039f2a213ad8a32c1a421`**
matches GitHub metadata.826 retained files include108 parent result texts,
both NFS runner/shell/console/runtime logs and prebuild log; zero JSON configs/
qualification receipts are published. Console records exact source/tree; guest
build-info records same revision but **`revisionDirty:true`**. That is a retained
input-provenance limitation, not a diagnosed source cause; no clean byte-bound
evaluated guest configuration claim is made. Owner1 was notified of that limit.

Shared single collection under`ci-performance-raw/`:
`vpsadminos-48104112585-attempt1-{run,jobs,artifacts,summary,native-inventory}.json`,
`...-job147629838675.log`, `...-flake.lock`, ZIP/extract
`vpsadminos-48104112585-artifact16205773340{.zip,/}`. Summary retains exact group
examples/cycles, cleanup statuses, overlap and same-runner arithmetic. Owner1
reuses these files for diagnosis; no duplicate download/new test/CI/SSH/polling
or source/lifecycle action by this assembly package.

### Why the split did not demonstrate a faster native run

Retained group logs locate most elapsed time **inside the scenarios**, rather
than duplicated initial setup. These additive components use each group's own
`test-runner.log`; setup/cleanup timestamps have one-second precision. Initial
setup combines guest boot and suite setup, which cannot be separated here.

| Observed component | v3/v4.0 group | v4.1/v4.2 group |
| --- | ---: | ---: |
| Script start→first example: boot/suite setup |5:01 |5:09 |
| Two 25-cycle examples |51:48.07 |53:08.24 |
| Other semantic examples |27:37.97 |26:37.52 |
| Last example→script finish: cleanup interval |0:33 |0:22 |
| Unattributed lifecycle/internal gaps |4:09.67 |0:44.55 |
| Complete parent |**1:29:09.71** |**1:26:01.31** |

Of the unattributed time,233.37s/29.78s lies outside script elapsed time;
16.30s/14.77s is within-script gaps. These are not assigned to a command.
The same-runner3 successful exact-base47858054301 unsplit NFS parent took
**1:03:22.76**. Its protocol3/4.0/4.1/4.2 cycle examples took
**8:35.39/9:22.32/8:52.99/8:31.42**, versus
**22:08.69/29:39.38/30:12.00/22:56.24** in the split run. Thus each half
contained substantially slower observed scenarios; halving protocol count did
not halve elapsed work. Selected shell receipts include a63.89s marker write
and18.47s payload creation, but do not establish their underlying bottleneck.
All66 old example durations survive in the console; old per-machine detailed
logs and CPU/disk/load measurements are not retained.

The groups genuinely overlapped86:01.318, yielding an89:09.717 envelope, yet
native work continued **33:46.783** afterward. Last parent
`kernel/cpu-view/cgroups-v2` admitted **19:14:36.5006098Z**, ran **22:31.36**,
and finished **19:37:07.8664661Z**. It required **2VMs/16GiB RAM/16CPU**.
At19:14:32.425Z the pool held80/91.5GiB and48/72CPU: free11.5GiB could not
fit16GiB despite24CPU free. An8GiB parent then finished and admission followed.
Both NFS reservations,16GiB combined, had already been released: last NFS
finished19:03:21.083Z, **11:15.417 before CPU-view admission**. They were not
the remaining direct fit blocker. That delay plus CPU-view execution accounts
for the post-NFS interval; only41.804s was a final single-parent tail.

This explains the observed time accounting: slower per-protocol scenarios plus
a later RAM-constrained parent prevented a demonstrated native benefit.
It does not identify why scenarios slowed, prove shared-host saturation, or
quantify indirect earlier packing effects. Source/cache/input differences and
the failed full run remain material; this is one observation, not a causal
split regression. The delivery decision above remains unchanged. Derived
values: [nfs-split-mechanism-breakdown.json](ci-performance-raw/nfs-split-mechanism-breakdown.json),
from the already-retained48104112585 group artifact and47858054301 console.
No additional collection, execution or source investigation was performed.

## Terminal same-runner2 attempt2: failed full-inventory observation

[48022479891](https://github.com/vpsfreecz/vpsadminos/actions/runs/48022479891),
**attempt2**, native [147395911817](https://github.com/vpsfreecz/vpsadminos/actions/runs/48022479891/job/147395911817),
finished **failure** on2026-12-08 13:00:29UTC. Exact logged source
`9783ab9dafae103d6df34a2f3b02709f2df6c366`, tree
`7854ca9879b9fa23c6aeb0081f4bee571c969db5`; source lock retained from Git has
SHA256 `e1db1237de2fe8d1291da1e4223dfa01c729f2d0a2302b1c73a4c9029c3d2dfb`.
Ordinary full`ci`, tag`ci`, whole-suite pattern, prebuild enabled.

Actual worker is **gh-runner2.int.vpsadminos.org /ID4793**, same as baseline
47710950744. Assigned RAM96GiB, runtime available95.6GiB,8GiB reserve,
**87.6GiB runtime limit/63CPU**; shm123.7GiB assigned/115.7GiB runtime.
Baseline was87.1GiB/63CPU on this same worker. After prebuild uses three
instantiate/realize slices,max10 jobs,inherited local max-jobs42; baseline
used older bulk preparation with10jobs.

Printed selection equals admitted set, **299unique script IDs/107parents**,
all with terminal completion messages. Full log artifact contains107 parent
`test-result.txt` files: **106`expected_success`,one`unexpected_failure`**.
Failed parent/script is `kernel/syslogns` /`kernel/syslogns#syslogns`,20:02.94,
12:23:09.618→12:43:12.560UTC. Other latest script/parent outcomes passed,
including the driver's intentional initial retry. Native status reports one
unexpected failure, final summary106successful tests; run-tests and evaluate-
results fail. No overall cancellation/early inventory cutoff occurred.

Owner1's [diagnosis](implementation-os-tests.md) reports a1200-second boot wait
before assertions, console before Stage1—not a failed syslog assertion. Its
precise cause remains unresolved and no source fix was established. This timing
package does not repeat that investigation. All selected scripts reached final
outcomes, but the failed script did not execute its intended assertion body;
therefore identity coverage does **not** establish passing full behavior or a
successful performance benchmark. Owner1 retains failure diagnosis/fix work.

Baseline114/321→after107/299 removes exactly four duplicate kernel parents/
eight copies, two retired host parents/default scripts and the retired guest
parent/twelve scripts. No added IDs. Retained NFS is selected/completed
successfully under its unchanged four-protocol×25-cycle default; no per-cycle
JSON receipt is invented.

| Phase / UTC after boundary | Previous runner2 full success | After attempt2FAILED | Observed after−before |
| --- | ---: | ---: | ---: |
| Native job10:44:06→13:00:29 |2:55:07 |**2:16:23** |**−38:44(−22.12%)** |
| Run-tests step10:44:12→13:00:16 |2:54:53 |2:16:04 |−38:49(−22.20%) |
| Step start→preparation |3:14.682 |1:42.901 |−1:31.781 |
| Prebuild10:45:54.901→11:31:40.566 |54:33.780 |**45:45.664** |−8:48.116(−16.13%) |
| Admitted native11:31:40.572→13:00:16.489 |1:57:05.176 |**1:28:35.917** |−28:29.259(−24.33%) |

These are **observed failed-run intervals**, not successful savings. Deliberate
coverage retirement, source/provider/prebuild differences, cache/load and failed
assertion coverage prevent scheduler-only attribution. The actual same worker/
capacity class meets the hardware comparison request; passing-performance
acceptance remains unresolved by failure. No CPU/RAM normalization, smaller-
worker comparison or synthetic whole-workflow total.

Log reports `Test order: cost-random` at11:31:40.573Z. NFS is admitted47ms after
runtime starts and finishes last at13:00:16.489,duration1:28:35.87. After
syslogns ends unsuccessfully, NFS alone remains17:03.928; baseline single-parent
tail was guest persistence5:56.645. No algorithm/packing conclusion is inferred.

**Attempt origins:** successful build147326755852 from attempt1,18:51,
08:44:38→09:03:29, is reused. Attempt2 API lists reused record147395913685
with the old start/end times; it is not a new build. Earlier cancelled native
attempt1 and the gap are not combined into an uninterrupted workflow benchmark.
Supporting Livepatch success stays separate.

Full test logs upload succeeded before cleanup; shared artifact **16170520184**,
`os-test-logs-48022479891-2-native`, **2314652bytes**, SHA256
**`e9aeb3c471e085b29e3adb6f91ebb3010cccd5f39aebea1bbd44a31f84162891`**
matches GitHub metadata.819 files include top-level`test.log`, per-test runtime/
config logs/result text and `prebuild-20261208-3491532-yhztpy/build.log`.
There are **no evaluated input JSON files or qualification JSON**: source/tree
log, Git lock and terminal result text/logs are the actual evidence limits,
without consumer-style hash-bound evaluated configs.

Single shared download root `ci-performance-raw/`:
`vpsadminos-48022479891-attempt2-{run,jobs,artifacts,summary,native-inventory}.json`,
`...-job147395911817.log`, `...-flake.lock`, artifact ZIP/extract
`vpsadminos-48022479891-artifact16170520184{.zip,/}`. Owner1 received these
paths immediately and reused the collection. No tests,Nix/VM/SSH, active polling,
CI/rerun/cancellation, source edits or lifecycle work by this assembler.

## Same-runner2 baseline for the native attempt2 rerun

Latest instruction: let the allocated run finish, then compare a previous full
run on that same worker. No large-label routing/cancellation requirement is
retained for this package. The lead reports current run48022479891 attempt2
native147395911817 started2026-12-08 10:44:06UTC on
**gh-runner2.int.vpsadminos.org /ID4793**; its active logs/status were not read
by this baseline package. Runtime observer083428ef512944dd8ecbe011d4cc288e owns
the active run; its terminal failure is recorded above without polling.

Retained job records first identified a December4 runner2 full success. One
bounded lookup of the latest20 completed successful workflow runs found a newer
applicable full push; focused manual `kernel/tracing-tools` was excluded.
Selected baseline is **[47710950744](https://github.com/vpsfreecz/vpsadminos/actions/runs/47710950744),
attempt1**, exact source **`5464ed3bc5265d48bf3879ec674e34c150c66f13`**,
native [146316672158](https://github.com/vpsfreecz/vpsadminos/actions/runs/47710950744/job/146316672158),
actually on runner2/ID4793. Branch was
`2026-12-06-vpsadminos-kernel-6-12-121`; compare its exact head, not an assumed
kernel from the branch name. It is the most recent applicable same-native-worker
success in that bounded20-run set, not a new historical survey.

| Previous full runner2 receipt | Actual observation |
| --- | --- |
| Profile |Push, ordinary full`ci`, tag`ci`, `<whole suite>` pattern, prebuild enabled |
| Coverage |114parents/321 unique selected=admitted=completed script IDs;114 successful final parents/latest script outcomes, including expected driver retry behavior |
| RAM/CPU |96GiB assigned,95.1GiB available-at-start,8GiB reserve,87.1GiB runtime limit/63CPU |
| Shared memory |123.7GiB assigned/115.7GiB runtime limit |
| Prebuild |Older bulk preparation,10 build jobs,inherited Nix local max-jobs42; no sliced-prebuild markers |
| Native job2026-12-07 00:38:20→03:33:27UTC |**2:55:07** |
| Run-tests step |2:54:53 |
| Step start→preparation |3:14.682 |
| Prebuild00:41:41.682→01:36:15.462 |**54:33.780** |
| Native execution01:36:15.470→03:33:20.646 |**1:57:05.176** |
| Last parent / final single-parent tail |Guest persistence /5:56.645 |

Baseline NFS admitted+20:03.807, ran1:31:04.72 and finished5:56.645 before
native end. Guest persistence admitted+27:29.569, ran1:29:35.60 and finished
last. Retired host v1/v2 ran2:58.54/2:52.22 and finished1:51:08.731/1:23:35.116
before native end. These durations overlap other work and are not additive
guaranteed savings.

**Applicability limits:** same worker, older source before memory-bounded
sliced prebuild ed4f459…, stable Nixpkgs update, affinity/livepatch boot checks
and final scheduling/coverage changes. The5464ed3…→f2b3b982… range has38 changed
files. Current successor adds accepted scheduler/costs and removes four
duplicate wrappers/eight script copies, two host/default scripts and one guest
parent/twelve scripts:114/321→107/299, seven fewer parents/22 fewer scripts.
Intentional coverage retirement and provider/cache/load changes prevent
scheduler-only attribution. Actual after capacity/profile/coverage must come
from its terminal receipt; same worker does not prove equal available memory
or cache state.

**Attempt origins matter:** attempt2 reruns only the cancelled native job;
successful build147326755852 from attempt1 (08:44:38→09:03:29,18:51) is reused.
Supporting Livepatch success is separate. Preserve that origin and compare
native step/preparation/execution with this baseline; do not manufacture an
uninterrupted whole-workflow benchmark across cancellation, idle delay and
attempt2. At this baseline checkpoint no after comparison or savings was
calculated; the later failed-run observation appears above.
No run or cancellation is requested by this baseline package.

Raw prefix `ci-performance-raw/vpsadminos-47710950744-attempt1-`: run/jobs JSON,
`job146316672158.log`, `flake.lock`, native-inventory and summary JSON.
Source lock SHA256:
`304106fff334cd8267201ca0eb54ed47af771d3ad6b8405e74acee5359d5bec4`;
log SHA256 `bedc72656a07f21bcd32fc145aaff723ce6ea1cdbd7b74d1a402d3baf5da3877`.
Bounded candidate/actual-runner index: `os-runner2-baseline-candidates.json` and
`os-runner2-baseline-search.json`. Architect0 receives this baseline/timeline
only; scheduler design and active-run observation remain outside this package.

## Successor cancellation receipt: no performance result

Run [48022479891](https://github.com/vpsfreecz/vpsadminos/actions/runs/48022479891),
**attempt1**, exact source
`9783ab9dafae103d6df34a2f3b02709f2df6c366`, is terminal **cancelled**.
The lead found the allocation on the09:50 supporting-Livepatch delivery turn
and cancelled this exact owned run; observer
`a549d803fc3341bb882722df9434cb1c` confirmed terminal cancellation.
One bounded completed native log read was available and retained.

- Build [147326755852](https://github.com/vpsfreecz/vpsadminos/actions/runs/48022479891/job/147326755852)
  succeeded on runner3,2026-12-08 08:44:38→09:03:29UTC,18:51.
- Native [147336986903](https://github.com/vpsfreecz/vpsadminos/actions/runs/48022479891/job/147336986903)
  ran on runner5,09:03:31→09:51:12UTC: **47:41 of cancelled partial job work**.
  The log says `Preparing107 selected tests` at09:06:03.478 and last shows
  preparation slice5 realization starting09:46:58.522, followed by cancellation
  error09:50:58.416. These markers identify the partial phase reached, not a
  completed preparation or native-runtime duration.
- Supporting [Livepatch48022480091](https://github.com/vpsfreecz/vpsadminos/actions/runs/48022480091)
  succeeded, as reported by the lead; this independent success is retained and
  does not qualify the cancelled native suite.

Local metadata107parents/299scripts remains valid inventory evidence. This run
supplies no full result, savings estimate, admission-timing conclusion or valid
new similarly sized performance pair. No retry or comparison against this
smaller allocation is performed. Architect0 separately owns deterministic
large-runner routing; this receipt does not investigate it.

Raw prefix `ci-performance-raw/vpsadminos-48022479891-attempt1-`: `run.json`,
`jobs.json`, `job147336986903.log`, `cancellation-summary.json`.
Only terminal run/job metadata and that one native log were collected; no
current-run polling, tests, new CI or lifecycle action by this assembler.

## Historical OS diagnosis at superseded d1ef52 target

Bounded retained-evidence diagnosis before the later guest-retirement direction.
All statements in this section describe its exact recorded old heads, including
the then-retained guest suite. Existing phases/coverage remain historical facts;
neither this old final nor runner5 reference supplies current performance
acceptance for the new successor.

| Exact source/run | Actual native profile/capacity | Discovery / prebuild / native execution |
| --- | --- | --- |
| Base f2b3b982… /47858054301 /native146777776817 |Full`ci`, tag`ci`, empty configuration override, whole-suite pattern; runner3,100GiB assigned/91.3GiB runtime,72CPU,3slices/max11prebuild jobs |4:26.979 /1:00:55.878 /1:56:08.587 |
| Final d1ef52… /47932611520 /native147042440285 |Same full`ci`/tag/configuration/pattern; runner5,48GiB assigned/39.4GiB runtime,45CPU,6slices/max4prebuild jobs |1:28.455 /39:54.341 /3:02:33.002 |

The named removed **host** cases were not hour-long in either retained before
log. The separate long **guest** `dist-config/nixos-persistence-upgrade` remains
in full CI with all twelve variants and took80:52.88 in final.

| Before run / removed host case | Admission UTC(offset from native start) | Duration / finish UTC | Finished before native end |
| --- | --- | --- | ---: |
| Exact-base47858054301,`upgrade/impermanence-from-2abbe3cc1c10@v1` |18:03:09.409(+38:25.545) |2:52.95 /18:06:02.362 |1:14:50.089 |
| Exact-base47858054301,same`@v2` |17:28:14.355(+3:30.491) |2:57.21 /17:31:11.569 |1:49:40.882 |
| Older runner5 context47781030976,`@v1` |11:21:56.836(+1:58:20.888) |2:39.77 /11:24:36.610 |1:12:16.851 |
| Older runner5 context47781030976,`@v2` |11:03:39.758(+1:40:03.810) |2:21.80 /11:06:01.558 |1:30:51.903 |

All above timestamps are2026-12-07UTC. Neither removed host was a final
finisher; their execution is not on the final tail. Removing them frees their
temporary resource slots and preparation work, but its indirect effect on other
admissions is unmeasured and their durations cannot be added as guaranteed
wall-time savings. The retained guest took61:51.79 in exact base and75:58.84 in
older runner5 context; final80:52.88 therefore does not mean an80-minute test
was removed and CI still slowed. That long workload was retained. No resource-
normalized counterfactual or regression cause is inferred.

**What the extra preparation time did:** the retained native console has only
slice-start markers and completion; detailed Nix output went to each runner's
`prebuild-…/build.log`, was not uploaded, and successful cleanup removed local
test state. Marker-to-marker intervals show:

| Preparation work interval | Exact base,large pool | Older runner5 context | Final runner5 |
| --- | ---: | ---: | ---: |
| Instantiate→realize markers (evaluation/instantiation stage) |27:23.502 |25:51.567 |26:09.382 |
| Realize→next-slice/completion markers (closure realization stage) |33:32.375 |0:38.941 |13:44.956 |

Of the contextual runner5 preparation increase13:23.833, only17.815s was in
instantiation intervals; **13:06.015 was in realization intervals**. Thus it
was not13minutes of extra GitHub runner queue or parent scheduling: the process
was inside selected closure realization. The console does not expose whether
that time was compilation, substitution/IO, Nix-daemon/build-slot waiting or a
mixture. Short earlier realization intervals are compatible with warmer outputs
but do not prove a cache-hit ratio; claiming a specific cache miss is unsupported.

**Build time is a different job and machine.** Final build ran on runner2;
exact-base build on runner1; older runner5-context run's build on runner3.
Calling final28:21 build time a runner5 execution measurement is incorrect.
The contextual5:23 increase is localized by existing step timestamps:
guest compatibility/generated flakes8:12→10:57(+2:45), persistent activation
11:29→12:40(+1:11), toplevel closure0:58→1:29(+0:31), other steps/job overhead
combined+0:56. Those checks/build commands actually ran and succeeded; their
durations do not separate nested Nix build/substitution/wait activity. Detailed
build-job logs were not retained in this package, so that further split is a
precise evidence gap, not evidence of a source regression. Final build queue
was1s and build→native queue5:29, recorded independently of executing steps.

**Matched pair missing:** a bounded exact-head completed-run lookup of this
workflow returned total_count1 for f2b3b982… (only47858054301,large) and
total_count1 for d1ef52… (only47932611520,small). It did not find an existing
completed similar-capacity pair. Both native full-coverage runs pass, but
neither their capacity-mismatched times nor the older ed4f459… reference satisfy
the requested performance acceptance. Architect0 owns the complementary-pair
plan/control analysis; this diagnosis launches no run and designs no routing.

Raw receipts: `ci-performance-raw/os-removed-host-timing-diagnosis.json`,
`os-preparation-build-diagnosis.json`, `os-matched-lookup-f2b3b9820.json`,
`os-matched-lookup-d1ef52fba.json`, plus existing exact-base/final logs and
`/tmp/2026-12-07-test-suite-performance-timings/testlog-47781030976.txt`.
No historical survey, simulation, source changes, tests or CI were performed.

## Source and comparison boundary

Initial read-only SSH remote queries found OS default `staging` at
`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` and vpsAdmin default `master` at
`c45b205fc75ce7705d78454f7af90209bb8b7cf3`. These are the inspected implementation
bases, not future final heads. vpsAdmin's existing provider pin is
`e9d55bada43c888ae91139d549d156a0831817de`.

Current scope is descending static scheduling-cost groups with randomness
within each group, calibrated costs and maintenance instructions in both
repositories, removal of eight duplicate kernel script executions through
four OS wrappers and the separately authorized retirement of two host upgrade
test instances. No affected-path selection, NFS profile reduction or resource
change is part of this comparison. Full NFS and all persistence variants remain.

## Existing completed baseline receipts

All runs below completed successfully on **attempt1**. Logs and attempt-scoped
job metadata were retained: the initial two-run collection plus the later
terminal exact-base consumer run, not a new historical survey. Existing [timing evidence](run-timings.md),
[OS calibration](vpsadminos-costs.md) and [vpsAdmin calibration](vpsadmin-costs.md)
remain applicable within their recorded limits.

| Repository / linked run | Exact source | Scope and native job | Baseline strength |
| --- | --- | --- | --- |
| OS [47858054301](https://github.com/vpsfreecz/vpsadminos/actions/runs/47858054301) | `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` | Unfiltered ordinary `ci` push; [146777776817](https://github.com/vpsfreecz/vpsadminos/actions/runs/47858054301/job/146777776817); 114 parents / 321 scripts | Exact implementation base. Source-matched before observation; no new OS baseline needed |
| vpsAdmin [47931546693](https://github.com/vpsfreecz/vpsadmin/actions/runs/47931546693) | `c45b205fc75ce7705d78454f7af90209bb8b7cf3` | Manual `mode=full`; [147022438446](https://github.com/vpsfreecz/vpsadmin/actions/runs/47931546693/job/147022438446);125parents/145scripts | Exact implementation base; successful full final qualification. Primary consumer before observation |
| vpsAdmin [47162634658](https://github.com/vpsfreecz/vpsadmin/actions/runs/47162634658) | `89d6bd6d95bd5d3e0c5154087af186619512823d` | Manual `mode=full`; [144460066158](https://github.com/vpsfreecz/vpsadmin/actions/runs/47162634658/job/144460066158); 125 parents / 145 scripts | Full current inventory, older source. Historical comparison, not an isolated current-base benchmark |

The OS run's branch was `2026-12-05-gc-affinity-regression-120-delivery`; its SHA
equals current staging exactly. Branch name does not weaken source equality.
The latest completed default-branch OS full success in the bounded listing was
[47829589381](https://github.com/vpsfreecz/vpsadminos/actions/runs/47829589381),
head `e5c0b2c82c4da0de069ba481c630f1f88f1a492b`; reuse its existing timing record
as context rather than replacing the stronger exact-base run.

For the initial two runs, the contiguous native printed script selection equals
the admitted script set and completed-message set: **321/321 OS** and
**145/145 vpsAdmin**, with no duplicate IDs. All parents have final completion
messages and native summaries report 114 and 125 successful tests. The OS
driver/rspec fixture's intentional failure is covered by native expected-result
accounting; it is not an ordinary failed baseline. Full exact ID lists and
parent start/end timestamps are in the raw inventory JSON files below.

A bounded exact-head API query during initial preparation returned no `ci.yml` runs for vpsAdmin base
`c45b205...`. The most recent completed full schedule,
[47639416353](https://github.com/vpsfreecz/vpsadmin/actions/runs/47639416353)
at `f2192db212dedd32bf4deec631154c3055c757f4`, failed and is not a successful
timing baseline. The later successful push run 47563655644 selected only six
parents and cannot substitute for full. Between chosen full run 47162634658 and
current base, 28 files changed, including browser scenarios, PHP behavior and
packaged dependencies; inventory equality alone does not remove that confounder.
The terminal exact-base run47931546693 below now closes that baseline gap;
retain47162634658 as historical context rather than the primary before result.

## Terminal exact-base vpsAdmin baseline

Collected read-only after the lead forwarded terminal success,2026-12-08.
Run [47931546693](https://github.com/vpsfreecz/vpsadmin/actions/runs/47931546693),
workflow228803702, **attempt1**, successful full manual run at unchanged base
**`c45b205fc75ce7705d78454f7af90209bb8b7cf3`**. Inputs are `mode=full`,
`stop_on_failure=false`, source clean. Tree:
`1af12fde062559d899ab875eecf864988cba5f3a`; lock SHA256:
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
Both tree and lock match the exact Git object. Locked OS provider remains
`e9d55bada43c888ae91139d549d156a0831817de`; actual runner:
`/nix/store/5i0knn6xcgj3j9x989rmxp0nf8r30d84-test-runner`.

Final qualification artifact **16127851319** reports `qualified=true`,
`native_complete=true`, no errors/expected failures, runner exit0/success and
local checks success. All145 required/full-inventory/selected/admitted/completed
script IDs agree uniquely, all125 parent results match child identities and
expected-success outcomes, and every parent has a final native completion.
All script/parent referenced evaluated-input hashes match retained input bytes
(250 input JSON files). Producer source/run/attempt contexts match final source;
exact selection artifact16111025062 and native evidence artifact16126968010
are bound in the final receipt. The native producer-local receipt correctly
defers final qualification (`qualified=false`, `native_complete=true`); final
qualification success comes from the separate final job, not artifact upload.
All three downloaded ZIP SHA256s match GitHub's artifact digests.
Final `qualification.json` SHA256:
`3a4d3a9a305d8dc227802bbbb334cc91616f1f337e8a75998cb4f55ed6c02c8a`.

Native capacity: **gh-runner1.int.vpsadminos.org**, runnerID10650,
100.0GiB assigned RAM,99.6GiB available-at-start,8GiB reserve,
**91.6GiB runtime limit/72CPU**; shared memory375.1GiB assigned/
367.1GiB runtime limit. `--jobs auto` prints the125-parent worker ceiling,
not actual simultaneous VM count. Existing provider/prebuild semantics are
unchanged: workflow omits `--prebuild`, provider defaults false, and no separate
prebuild interval is logged. Parent/native execution includes any per-parent
evaluation/build/setup, VM/scripts and cleanup; **not pure guest execution**.

| Phase / UTC boundary | Exact-base observation |
| --- | ---: |
| Workflow created2026-12-07 22:12:41 → latest job complete2026-12-08 02:23:00 | **4:10:19** |
| Selection147021020676,22:12:45→22:14:52 |2:07 execution;2s job queue |
| Native147022438446,22:14:54→02:22:30 |**4:07:36** execution;2s job queue |
| Native evidence/selection validation22:15:05→22:19:22 |4:17 |
| Bind native inputs22:19:22→22:19:25 |3s |
| Run-required-tests step22:19:25→02:22:09 |**4:02:44** |
| Step start→native execution22:21:17.482 |1:52.482 discovery/runner preparation; no isolated build/prebuild attribution |
| Native execution22:21:17.482→02:22:09.675 |**4:00:52.194** |
| Qualification147154329782,02:22:32→02:23:00 |28s execution;1s job queue |
| Final parent / final single-parent tail |`vps/migrate-with-subdataset-mounts` /1:20.060 |

Whole duration uses **maximum job completed_at**, not API `updated_at` or
the lead's later02:23:04Z observation. Workflow creation→selection creation adds2s;
selection→native start is2s, native completion→qualification start2s. No parallel
script or parent durations are summed as critical-path time. No separate OS
build job/prebuild phase is part of this consumer workflow; package/build work
inside validation/run intervals is not separately timed by these receipts.

| Long parent | Admission offset from native start | Reported complete-parent duration | Finish before native end |
| --- | ---: | ---: | ---: |
| `vps/user-data` |51:07.037 |49:05.11 |2:20:40.043 |
| `cluster/node-evacuate-concurrency` |18:14.592 |19:43.29 |3:22:54.305 |
| `storage/complex-destroy-order` |2:16:13.194 |12:07.12 |1:32:31.881 |

These are full-parent observations at exact before source, not a recalibration
request or an isolated speedup. The terminal after comparison appears below,
with its full qualification, provider/lock/inputs and actual capacity context.
Current before
uses the old provider; a new-provider difference includes the full pin delta
as well as scheduling. Random admission, shared-host contention and cache state
remain; no CPU/RAM normalization or causal percentage is justified.

Raw evidence under untracked `ci-performance-raw/`:

- `vpsadmin-47931546693-attempt1-{run,jobs,artifacts}.json`,
  `...-job147022438446.log`, `...-flake.lock`,
  `...-native-inventory.json` and `...-summary.json`.
- `vpsadmin-47931546693-artifact16127851319{.zip,/qualification.json}`;
  artifact16111025062 contains selection/inventory/context; artifact16126968010
  contains native events/evaluated inputs/log/exact runner paths. ZIP digests
  and producer identity were verified before use.

Baseline collection was completed before the separately assigned terminal
consumer after-results assembly below. No new CI, current-run polling, watcher
or tests ran.

## Capacity and phase measurements

| Native capacity | OS exact-base run | vpsAdmin older full run |
| --- | --- | --- |
| Runner | gh-runner3.int.vpsadminos.org (ID 10916) | gh-runner2.int.vpsadminos.org (ID 4793) |
| Assigned RAM / runtime limit | 100.0 / 91.3 GiB | 96.0 / 87.3 GiB |
| Runtime CPU limit | 72 | 63 |
| Assigned / runtime shared-memory limit | 375.1 / 367.1 GiB | 123.7 / 115.7 GiB |
| Prebuild | Enabled; 3 slices, maximum 11 build jobs per slice, inherited Nix max-jobs 48 | Disabled; provider CLI defaults false and workflow does not pass `--prebuild` |

Job/API durations below have second resolution. Native phase boundaries use log
timestamps. Queue means job-created to job-started; runtime is the admitted
native interval and must not be relabeled as guest-only CPU or VM boot time.

| Phase | OS 47858054301 | vpsAdmin 47162634658 |
| --- | ---: | ---: |
| Workflow created → last job complete (critical span) | **3:35:05** | **6:23:05** |
| Initial build queue | 0:03:51 | Not a separate OS build job |
| Build job | 0:14:47 | Not separately reported |
| Native job queue | 0:05:55 | 0:35:44 |
| Native job elapsed | 3:10:32 | 5:38:03 |
| Native runner setup step | 0:08:49 | 0:00:01 |
| Run-tests step | 3:01:31 | 5:32:00 |
| Discovery before OS prebuild | 0:04:26.979 | Not a distinct prebuild boundary |
| Separate prebuild interval | **1:00:55.878** | **None enabled** |
| Native execution interval | **1:56:08.587** | **5:29:28.764** |
| Final single-parent tail | 0:02:15.118 (NFS) | 0:05:08.968 (storage/vps-hard-delete-after-complex-history) |

OS build job [146764285788](https://github.com/vpsfreecz/vpsadminos/actions/runs/47858054301/job/146764285788)
ran on runner1 from 15:49:45 to 16:04:32Z; native job ran from 16:10:27 to
19:20:59Z. The toplevel build itself took 47 seconds; the full build job includes
standalone checks and cache publication. OS prebuild ran 16:23:47.979 to
17:24:43.858Z; native runtime began 17:24:43.864Z and final parent ended
19:20:52.451Z. The run-tests step includes discovery and prebuild, so its entire
three hours cannot be counted as VM runtime.

vpsAdmin also has hosted selection job 144454538262 (2:06 execution, 5:56 queue)
and final qualification job 144697595399 (0:31 execution, 0:02 queue). Initial
workflow-to-selector creation adds 43 seconds. Native selection/evidence
validation takes 5:18; run-tests begins 18:17:51Z and native execution begins
18:20:23.030Z. The latter ends 23:49:51.793Z. **There is no isolated prebuild
phase to subtract:** the admitted interval/parent duration includes any
per-parent evaluation, image build, fixture setup, VM/script execution and
cleanup. The logs do not establish pure guest execution time. Provider adoption
must be compared with its actual prebuild flag, not an assumption that both
projects use OS CI's enabled prebuild mode.

## Long-parent admission and tail

Offsets are relative to native runtime start. Durations overlap other parents
and are never summed to obtain workflow savings.

| Baseline parent | Start offset | Parent execution | Finish before runtime end |
| --- | ---: | ---: | ---: |
| OS osctl/nfs-cancellation | **0:52:45.827** | 1:03:22.76 | 0:00:00 |
| OS dist-config/nixos-persistence-upgrade | **0:52:01.676** | 1:01:51.79 | 0:02:15.118 |
| vpsAdmin vps/user-data | 1:52:56.017 | 0:49:46.13 | 2:46:46.617 |
| vpsAdmin cluster/node-evacuate-concurrency | 1:10:58.112 | 0:24:23.91 | 3:54:06.737 |
| vpsAdmin storage/complex-destroy-order | 4:21:05.161 | 0:19:25.32 | 0:48:58.276 |

In OS, only persistence and NFS remain after 18:31:05.307Z, about 49m47 before
the final completion. This makes late admission visible, but moving them changes
contention: the approximately 52-minute offsets are not guaranteed savings.
In vpsAdmin, the largest parent did not finish last; a faster largest-parent
start alone cannot prove a shorter full suite.

## OS runner5 comparison clarification

Bounded static update from retained evidence, 2026-12-07. Lead reports after
run [47932611520](https://github.com/vpsfreecz/vpsadminos/actions/runs/47932611520),
native job [147042440285](https://github.com/vpsfreecz/vpsadminos/actions/runs/47932611520/job/147042440285),
started22:52:14 on gh-runner5. No terminal results or current log/capacity reads
were collected for this update. Runner5 historically offers38.8GiB runtime
RAM/45CPU, versus exact-base runner3's91.3GiB/72CPU. Keep runners as they are:
the exact-base observation remains primary for source identity, but its raw
before/after elapsed difference is **capacity-confounded**.

Use the already retained successful runner5 run below as a **secondary reference**,
with a closer capacity class and older source. It is not a new baseline run or
a controlled identical-input comparison. Receipt is from [run-timings.md](run-timings.md)
and [OS cost evidence](vpsadminos-costs.md); no log re-download/extraction was needed.

| Secondary reference | Retained observation |
| --- | --- |
| Full successful staging push / attempt | [47781030976](https://github.com/vpsfreecz/vpsadminos/actions/runs/47781030976), attempt1 |
| Exact head / native job | `ed4f459dc967f0f40bbab1b869bc88f831c4ab9b` / [146511556879](https://github.com/vpsfreecz/vpsadminos/actions/runs/47781030976/job/146511556879) |
| Scope / runner | Full ordinary CI,114parents/321scripts; gh-runner5 |
| Capacity |48GiB assigned RAM,8GiB reserve,38.8GiB runtime limit/45CPU;4preparation jobs |
| Whole / build / native job |4:06:16 /0:22:58 /3:43:15 |
| Run-tests / preparation / native runtime |3:43:02 /0:26:30.508 /3:13:17.51 |
| NFS admission / duration |1:33.724 after runtime start /1:19:01.06 |
| Persistence admission / duration |1:43:57.927 after runtime start /1:15:58.84 |
| Final tail |Persistence finished13:20.745 before runtime end; other parents finished last. Single-parent tail identity/duration not extracted in this package |

The bounded bare source range ed4f459…→f2b3b982… contains five commits/28files.
Material comparison limits are:

- `0ba59ba926bb06646c85169e5339118de87d62ea` advances provider stable Nixpkgs
  `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`→
  `3c1b4aef12b6d7161428c0a4caf721a9ebc69277`, changing transitive VM/build inputs.
- `e5c0b2c82c4da0de069ba481c630f1f88f1a492b` and
  `e26e741c34e051c56f742cc1f2eed4c65ff5f3d5` change stable livepatch
  affinity-buffer fixes and qualification inputs for6.12.113/6.12.120.
- `220d51c98492ffe70604140dd17593e95c1ad1c9` adds shared stable-kernel/livepatch
  inventory assertions to `rtnl-watchdog`, `system/install` and `zfs/boot-modes`;
  `f2b3b982…` changes livepatch-regression admission for native machines without
  module sets and its evaluation assertions. Their fixtures/assertions differ;
  ordinary/livepatch configuration relevance must not be inferred from equal
  test counts alone.

The range does not change test-runner/prebuild source, `tests/all-tests.nix`,
or the NFS/persistence source bodies directly. That narrows the source difference
but does not hold their transitive Nix inputs, cache state, contention or random
admission constant. Equal114/321 counts are not an equivalence certificate.

Later completed-results assembly should show **both** comparisons: exact-source
runner3 before versus runner5 after, and older same-runner-class runner5 before
versus runner5 after. For each, record actual after assigned/runtime RAM/CPU/shm,
preparation admission/jobs, final head/profile/selected/completed IDs, queue,
build/setup/discovery/prebuild/native intervals, long-parent admission offsets
and final tail. Report observed seconds/percent differences separately by phase
and reference, with n=1 source/capacity/cache/randomness limits. Do not divide
runtime by CPU/RAM ratios to invent normalized savings or pool incompatible
before runs into a median. Keep eight duplicate script copies and two separately
authorized retired host scripts distinct when explaining the actual108/311
after inventory.

No additional CI run or resource change is automatic. An A/B contingency belongs
to the lead only if completed after evidence cannot answer the user's question.
This clarification package is parked pending terminal after-run inputs; runtime
observers remain lead-owned.

## Terminal full OS after result

Run [47932611520](https://github.com/vpsfreecz/vpsadminos/actions/runs/47932611520),
workflow162100852, **attempt1**, terminal success at exact accepted OS successor
**`d1ef52fbace36e9f31b418ed0767f57fed6a5c95`**, tree
`6b5d9d97262c4dc3ffd2d6b23d0cf774553b14ff`, both printed by the actual native
job. Exact source lock retained from Git has SHA256
`e1db1237de2fe8d1291da1e4223dfa01c729f2d0a2302b1c73a4c9029c3d2dfb`.
Ordinary native `ci`/tag`ci`, pattern`<whole suite>`, prebuild enabled.

Native [147042440285](https://github.com/vpsfreecz/vpsadminos/actions/runs/47932611520/job/147042440285)
ran on **gh-runner5.int.vpsadminos.org**, ID12459:48GiB assigned RAM,
47.4GiB available-at-runtime-start,8GiB reserve, **39.4GiB runtime limit/45CPU**;
shared memory123.8GiB assigned/115.8GiB runtime. Prebuild logged six instantiate/
realize slices, each capped at four jobs, inherited Nix max-jobs30. Existing
capacity/admission algorithm was used; no resources were changed for comparison.

Actual scheduler evidence: log at23:33:41.801Z says **`Test order: cost-random`**.
The first admitted parent is NFS, followed by persistence, each rank50 in the
accepted metadata. Their running lines are23:33:41.831Z and23:33:41.832Z,
about31ms and32ms after native runtime starts. Thus the new ordering mode reached
CI and the two long parents were admitted immediately; this is observed behavior,
not an inference from the source head alone.
The console lists built runner derivations
`/nix/store/jj3kp04rni0fb5b3vica9rc42xrh6y4h-test-runner.drv` and
`/nix/store/9zsag0msvyy1hq18ar41hj5la6k47ws1-test-runner.drv`.
It does not publish an unambiguous executed runner output path; no such package
identity is inferred from those build lines. Logged mode/admission and source/
tree identity are the runtime evidence available here.

Declared native selection equals the admitted set,311 unique script IDs. Every
selected ID has a completed native message (singleton default scripts use the
parent final message); all latest script attempts and all108 final parents are
successful. `driver/rspec#script-attempts` intentionally logs one failed initial
attempt then success; the native status has zero unexpected failures/successes
and final summary **108 tests successful**. Evaluate-results and workflow jobs
both passed.

Compared with exact-base114/321 inventory, there are **no added IDs** and exactly
six removed parents/ten removed scripts:

- Four duplicate wrappers/eight copies: `kernel/misc` five misc scripts,
  `kernel/tmpfs/cgroups-v1#tmpfs-cgroups-v1`,
  `kernel/tmpfs/cgroups-v2#tmpfs-cgroups-v2`, `kernel/uptime#uptime`.
  The eight corresponding umbrella IDs remain selected/completed.
- Two separately authorized retired host transitions:
  `upgrade/impermanence-from-2abbe3cc1c10@v1` and`@v2`, one default script each.
  This is an explicit coverage retirement, not duplicate elimination.

All twelve exact guest-persistence IDs remain selected/completed, unchanged
against before. NFS remains one full successful parent: the accepted unchanged
fixture/profile retains four protocols×25 cycles,100 total. Native console logs
do not provide per-cycle receipts; full-depth coverage is established by its
unchanged source/default profile and successful complete parent, not by an
invented cycle-counter artifact.

| Actual after phase / UTC | Duration |
| --- | ---: |
| Created22:18:22→maximum job completion02:36:21 |**4:17:59** |
| Build147024744670,runner2,22:18:24→22:46:45 |28:21;1s job queue |
| Build→native gap22:46:45→22:52:14 |5:29 |
| Native job22:52:14→02:36:21 |**3:44:07** |
| Run-tests step22:52:19→02:36:14 |3:43:55 |
| Discovery→prebuild22:53:47.455 |1:28.455 |
| Prebuild22:53:47.455→23:33:41.796 |**39:54.341** |
| Native execution23:33:41.801→02:36:14.803 |**3:02:33.002** |
| Final parent / single-parent tail |`system/livepatch-activation` /1:16.035 |

The build's guest compatibility/generated-flakes check took10:57 and persistent
activation12:40 (23:37 combined), versus toplevel closure1:29. These are separate
from native scheduling. Critical span uses last-job completion02:36:21, not
later02:36:31 observation/API-update time.

Signed differences below are **after−before**; positive means longer, negative
shorter. Percent denominator is the named before phase; no concurrent times are
summed and no CPU/RAM normalization or pooled median is used.

| Phase | After | Versus exact-base runner3 47858054301 | Versus older runner5 47781030976 |
| --- | ---: | ---: | ---: |
| Whole critical span |4:17:59 |**+42:54(+19.95%)** |**+11:43(+4.76%)** |
| Build job |28:21 |+13:34(+91.77%) |+5:23(+23.44%) |
| Native job |3:44:07 |+33:35(+17.63%) |**+0:52(+0.39%)** |
| Run-tests step |3:43:55 |+42:24(+23.36%) |+0:53(+0.40%) |
| Prebuild |39:54.341 |−21:01.537(−34.51%) |**+13:23.833(+50.54%)** |
| Native execution interval |3:02:33.002 |+1:06:24.415(+57.18%) |**−10:44.508(−5.56%)** |

The primary source-matched baseline ran with91.3GiB/72CPU versus after39.4GiB/
45CPU: raw regressions cannot isolate scheduling. The runner5 secondary used
38.8GiB/45CPU and four preparation jobs, closer capacity but older transitive
inputs/assertions (the five-commit/28-file caveat above), cache and contention.
Its native interval decreased, while preparation, build and the queue gap
increased enough that whole CI did not improve. This is a one-run observation,
not a causal estimate or a guaranteed future saving.

| Long parent / actual after | Admission offset | Duration | Finish before native end |
| --- | ---: | ---: | ---: |
| NFS |0:00.031 |1:22:35.94 |1:39:57.027 |
| Guest persistence |0:00.032 |1:20:52.88 |1:41:40.092 |

Runner5 before admitted NFS at1:33.724 and persistence at1:43:57.927; exact-base
runner3 before admitted both about52minutes late. Both now finish long before
the suite ends, so that late-long-test pattern is removed in this observed run.
Other work extends to02:36:14; moving long parents early did not make their
durations smaller or establish that the overall resource-limited workload can
finish sooner. No further diagnosis or optimization package is implied here.

Evidence limit: this ordinary successful OS workflow deliberately skipped full
log upload and reports **zero artifacts**. Native console log plus status/
job outcomes supplies selection/completion proof; there is no consumer-style
qualification receipt or retained evaluated JSON/input-byte hashes. Source/tree
are logged and exact-source lock/input graph retained from Git; do not claim
per-VM evaluated-input provenance that the run did not publish.

Raw prefix `ci-performance-raw/vpsadminos-47932611520-attempt1-`:
`run.json`, `jobs.json`, `artifacts.json`, `job147042440285.log`, `flake.lock`,
`native-inventory.json`, `summary.json`. Native log SHA256:
`6b9ed6ad2d9c6048a62278170a395ecce7c7775f13af937b42bf27418b6f83bc`.
Summary retains precise phase/delta arithmetic, first admissions, all removed
IDs and complete guest/script/parent lists. Old baselines were reused without
redownload/reanalysis. Consumer after remains a separate future assembly;
no extra CI/A-B/profiling/check or watcher was launched.

## Terminal full vpsAdmin after result

Candidate [47937241020](https://github.com/vpsfreecz/vpsadmin/actions/runs/47937241020),
workflow228803702, **attempt1**, terminal success at exact clean consumer
**`72d2eb754abfcde250739dd9fa2a2d03d187edb7`**, tree
`e93203626092ca2b43e5961eec863bcca96d80ab`. Final source/producer contexts match
that head and its Git lock SHA256
`c869d13d58e7919955f885916facd409ac26f541c56e05e38942564090a614be`.
Inputs: `mode=full`, `stop_on_failure=false`. Provider changed from
`e9d55bada43c888ae91139d549d156a0831817de` before to
`d1ef52fbace36e9f31b418ed0767f57fed6a5c95`, narHash
`sha256-VckosaaAJNQmTVxXmmyN2255TbUBvymX1RVkYkbtEp0=` after.

Final qualification artifact **16142200079** says `qualified=true`,
`native_complete=true`, no errors/expected failures, runner exit0/success and
local checks success. All145 full-inventory/required/selected/admitted/completed
IDs agree uniquely and equal the accepted before IDs; all125 parents have
successful final outcomes and matching child identities. Every referenced
script/parent evaluated-input hash matches the retained250 input JSON files.
Selection artifact16127858126 and native artifact16141298117 contexts bind the
same source/run/attempt; all three ZIP digests match GitHub metadata.
Final `qualification.json` SHA256:
`915747b069ec58a17a832d5f1a0b092cb55ede6a8887937cc72efcde110ca7df`.
Policy digest remains
`4707f0e2843ecebb721d4c17079469d0b1bddb292b0397a34a4750e8b46ce45c`.

Actual [native147155351307](https://github.com/vpsfreecz/vpsadmin/actions/runs/47937241020/job/147155351307)
ran on **gh-runner3.int.vpsadminos.org**, ID10916, assigned100GiB RAM,
99.5GiB available-at-start,8GiB reserve, **91.5GiB runtime limit/72CPU**;
shm375.1GiB assigned/367.1GiB limit. Before was runner1 with91.6GiB/72CPU,
so capacity class is close, not identical host/load/cache. Actual packaged runner
path retained in native evidence:
`/nix/store/cdn99ifi5gq6j9agj8wiw9rly67dsqai-test-runner`.
Log at02:30:17.916Z explicitly says **`Test order: cost-random`**; first
admitted `vps/user-data` starts02:30:18.005Z,89ms after runtime start. Both
annotated rank20 parents also start within94ms. Full user-data3 and WebUI19
scripts remain selected/completed. No separate prebuild is enabled or logged;
the admitted interval includes per-parent evaluation/build/setup/VM/scripts/
cleanup and must not be relabeled pure guest execution.

All actual after-job timestamps are **2026-12-08 UTC**; workflow creation was
2026-12-07 22:44:28Z. This run waited behind the exhaustive concurrency group
before its first job. Report both turnaround and like-for-like active spans:

| Phase / boundary | Before47931546693 | After47937241020 | Signed difference |
| --- | ---: | ---: | ---: |
| Created→latest job complete |4:10:19 |**7:36:34**(22:44:28→06:21:02) |+3:26:15(+82.40%) |
| Created→first job start |0:04 |**3:38:35**(22:44:28→02:23:03) |+3:38:31 |
| First job start→latest job complete |**4:10:15** |**3:57:59**(02:23:03→06:21:02) |**−12:16(−4.90%)** |
| Selection job |2:07 |1:40(02:23:03→02:24:43) |−0:27 |
| Native job |**4:07:36** |**3:55:45**(02:24:45→06:20:30) |**−11:51(−4.79%)** |
| Native evidence/selection validation |4:17 |3:35(02:24:55→02:28:30) |−0:42 |
| Run-required-tests step |4:02:44 |3:51:39(02:28:32→06:20:11) |−11:05(−4.57%) |
| Step start→native execution |1:52.482 |1:45.915 |−0:06.567 |
| Admitted native interval |**4:00:52.194** |**3:49:53.277**(02:30:17.915→06:20:11.192) |**−10:58.917(−4.56%)** |
| Final qualification job |0:28 |0:29(06:20:33→06:21:02) |+0:01 |

Selection job147154557582 and native job each had2s job-created→start queue;
qualification147257184877 also had2s. The3:38:35 pre-first-job wait is reported
separately rather than incorrectly charged to VM execution or hidden from
turnaround. Maximum job completion06:21:02 sets the boundary, not API updated
time. Baseline active span starts22:12:45 rather than its22:12:41 creation;
comparing the same boundary avoids a spurious four-second saving.

| After complete parent | Admission offset | Parent duration | Finish before native end |
| --- | ---: | ---: | ---: |
| `vps/user-data` |0:00.089 |29:20.83 |3:20:32.351 |
| `cluster/node-evacuate-concurrency` |0:00.094 |17:49.74 |3:32:03.444 |
| `storage/complex-destroy-order` |0:00.090 |14:28.24 |3:35:24.943 |
| `admin/nodectld-minimal-watchdog` |22:27.677 |11:28.68 |3:15:56.913 |

The watchdog ran **once**, succeeded and appears in the complete qualification.
Before long-parent admission offsets were51:07,18:15 and2:16:13 respectively;
the new ordering reaches CI. These parents finish well before the final tail.
Final parent is `storage/restore-remote-interrupted-recv`, with5:13.996 of
single-parent tail versus baseline1:20.060. Early long admission is observed;
it does not establish that it caused the entire active-time decrease.

The exact consumer sources bracket only annotations/docs and the provider pin,
but that pin includes the broader Nixpkgs/runtime/source-isolation/prebuild
changes recorded in the review packet. Source/package/cache effects and
different host contention remain, and both consumer runs use prebuild off.
OS-only removal of eight duplicate copies/two retired host scripts did **not**
reduce this consumer's145/125 inventory. Do not attribute its observed4.9%
active decrease solely to scheduling, sum overlapping parent savings or promise
that every future run will improve. No CPU/RAM normalization or pooled median.

Raw prefix `ci-performance-raw/vpsadmin-47937241020-attempt1-`: run/jobs/
artifacts JSON, `job147155351307.log`, exact `flake.lock`, native-inventory and
summary JSON. ZIP/extracted directories use artifact IDs16142200079(final),
16127858126(selection),16141298117(native events/evaluated inputs). Final proof
has no missing coverage/result/input gap. No extra run, A/B, profiling, tests,
current-run polling or lifecycle action was performed by results assembly.

## Comparison policy and retained limitations

Both projects now have terminal full results and the exact head/attempt/job,
scope/results, resource/profile, phase/tail and signed-difference evidence above.
OS inventory114/321→108/311 separates eight duplicate script copies from two
user-retired host tests; guest/NFS and unique assertions remain. Consumer
inventory145/125 is unchanged. Existing runners/capacities were preserved.

Exact-source OS comparison is capacity-confounded; closer-capacity runner5
comparison is source/cache-confounded. Consumer capacity class is close, but
provider/input changes and host/cache/random admission remain. Each comparison
is one observed pair, not a distribution or isolated causal scheduler test.
Recorded terminal-results assembly is complete for those old heads. Current OS
successful performance acceptance remains unresolved: same-runner2 attempt2
reached107/299 terminal outcomes but failed one parent, so its shorter timings
are observational only. Owner1 retains failure diagnosis and any fixes.
No additional run, A/B, profiling, recalibration or background monitoring is
assigned by this evidence-presentation update.

## Retained raw evidence and limits

Compact critical-path arithmetic from the retained same-runner receipts only:
before native7025.175547s minus after5315.916525s equals **1709.259022s
(28:29.259)**. Decompose each interval as NFS admission offset + its observed
duration + time after NFS completes; this is an accounting identity, not a
controlled causal attribution.

| Observed component | Before → after | Contribution to shorter native interval |
| --- | --- | ---: |
| NFS admission offset |1203.807336s →0.046875s |**1203.760461s(20:03.760)** |
| NFS elapsed duration |5464.723629s →5315.869650s |**148.853979s(2:28.854)** |
| Time after NFS until suite end (guest was before's last finisher) |356.644582s →0s |**356.644582s(5:56.645)** |
| Separate prebuild interval |3273.780s →2745.664s |**528.116s(8:48.116)**, outside native/scheduling accounting |

The first three rows sum exactly1709.259022s. Long-first admission reached CI:
NFS starts immediately instead of waiting20minutes. The before tail ended with
the now-retired guest, but its entire89:35.60 duration overlapped other tests;
this arithmetic does not claim89minutes saved or isolate retirement's indirect
effects. NFS's2:28.854 duration change is observed, not assigned to scheduling.

Holding after NFS duration fixed, its **5315.869650s(1:28:35.870)** is a native
lower bound; observed native exceeds it by only **0.046875s**. Queue changes
alone cannot materially beat that observed bound without changing NFS elapsed
runtime or the work/profile. This says nothing about possible preparation or
NFS-runtime improvements. The22 retired scripts, older source/prebuild/cache
differences and failed syslog boot remain disclosed; focused-pass evidence is
separate and does not turn the failed full run into passing qualification.
No additional CI, source investigation or optimization task follows this
arithmetic-only appendix.

Under untracked `ci-performance-raw/`:

- `vpsadminos-47858054301-attempt1-{run,jobs}.json` and
  `vpsadminos-47858054301-attempt1-job146777776817.log`.
- `vpsadmin-47162634658-attempt1-{run,jobs}.json` and
  `vpsadmin-47162634658-attempt1-job144460066158.log` (reused previously downloaded
  native log; job metadata refreshed read-only).
- `<repo>-<run>-attempt1-native-inventory.json`: complete declared/admitted/
  completed IDs and parent timing messages; `baseline-summary.json`: extracted
  phase/offset values. These are disposable extraction evidence, not a new
  qualification format or runtime registry.

No cache-hit ratio, controlled causal speedup, resource equality across historical
runs or pure-VM timing is inferred. Raw sums of concurrent script/parent
durations do not measure critical-path savings. The GitHub CLI required
`gh api --allow-escape-sequences` when retaining the OS log; raw escapes remain
in the local log and were stripped for list extraction.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
