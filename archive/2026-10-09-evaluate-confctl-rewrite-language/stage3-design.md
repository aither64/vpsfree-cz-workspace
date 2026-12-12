# Stage 3: inputs, SSH and gen-data

Source-grounded implementation/verification proposal, 2026-10-10. Scope is the
eight inputs leaves, three SSH leaves and three gen-data leaves in the
[Go rewrite plan](go-rewrite-plan.md). Use the root-module paths accepted in
[Stage 2](stage2-design.md); they are proposed destinations, not current moves.
Go source was inspected at `7035aa1a43e94f2dc6fb4d78cdee171ff3322cba` and Ruby
at `cc40679d267165aecfa569128438bb55fe910268`. No application/runtime work ran.
Generation readers, changelog/diff commands, build and full status stay Stage 4.

## Slices and ownership

| Slice | Commands/deliverable | Owning files after promotion |
| --- | --- | --- |
| I1: read inputs | `inputs ls`, `inputs channel ls`; lock reader, channel selector and machine-role resolver tested before mutation | `internal/inputs/{lock,selection}.go`; `internal/core/inputs.go` and narrow Nix evaluation adapters |
| I2: update | `inputs update`, `inputs channel update`, `inputs machine update`, including optional commit | `internal/inputs/{update,changes,commit_message}.go`, `internal/git/{commit,mirror}.go` |
| I3: set | `inputs set`, `inputs channel set`, `inputs machine set`; original metadata restoration and sharing guard | `internal/inputs/set.go`, same core adapter and Git helpers |
| S1: connection/serial SSH | `test-connection`, serial/interactive `ssh`; stdin and terminal modes | `internal/core/ssh.go`, `internal/ssh/{target,run}.go` |
| S2: parallel/UI SSH | parallel/aggregate `ssh`, `cssh`, terminal transcripts | Same SSH owners, existing UI/log adapter and narrow Nix-shell adapter |
| G1: data and files | Containers/network projections and file behavior behind a local fake API; not yet advertised as available | `internal/gendata/{generate,files}.go`, `internal/core/gendata.go` |
| G2: API/auth completion | `gen-data vpsadmin containers`, `network`, then `all`, after the gates below | `internal/gendata/{vpsadmin,auth,description}.go`; consumer provider proposed below |

I2 depends on I1 and the commit-message helper; I3 reuses them. S2 follows S1;
G1 is independent. Lead accepted G2's bounded private-provider design; its
remaining characterization gates below still precede implementation completion.
Each slice is independently committed/checked/reviewed. Stage 1 declarations
remain authoritative; add typed handler adapters and availability only when the
whole advertised command/mode works. Do not copy its option catalogue. Unfinished
paths and registry failures still stop before logs/tools/auth prompts. Preserve
Stage 2 binding, extension services and existing ls/status-none/site behavior.

New workflow packages receive small typed dependencies, not the core Engine or
public SDK internals. `inputs` needs `EvalChannels`, `EvalMachineInputInfo`, a
literal-argv runner and commit/mirror operations; `gendata` needs Authenticate,
ShowVPS and ListNetworks. Core supplies root, ordered selection, UI and logging.
For SSH, extract the existing process Result/ShellJoin/owned-child implementation
to `internal/process` in a mechanical subcommit if needed to avoid import cycles;
retain delegating core entrypoints. Add only required merged-output, file-input
and inherited-terminal modes. Existing Process(nil) and SDK wire behavior stay
unchanged. No general scheduler, workflow engine or repository-wide extraction.

### I1 original characterization and bounded help adaptation

Lead accepted the [original characterization](evidence/stage3-i1-original-characterization.json),
SHA256 `ee41457e0ad2948bcb35cf32ab8ef7c949729de71016f957f1e1cb8a9c9e9342`.
One 25.458-second capture completed with outer exit0: 15 listing/help cases and
four preparatory machine-resolution boundaries. Acceptance covers actual argv,
stdin/environment/results, unchanged input/Git state, PP output and retained logs.
Expected command failures are part of that evidence; it establishes no Go parity.

The accepted adaptation applies only to the two newly available, option-free
`InputsHandler` leaves, `inputs ls` and `inputs channel ls`. Render their help
from existing command metadata without `[command options]`, ending with exactly
one newline. Channel arity failure prints the same help on stdout, exits64 and
preserves the observed leading stderr newline, log-file/usage lines and final
blank line. Keep its retained PP/log behavior. Other help, groups and unavailable
paths retain their existing behavior; no general renderer/parser redesign follows.

The 15 original-backed fixture/reference additions are assigned separately from
the retained41 and B21 fixture globs. The four machine cases stay evidence and
resolver tests only: where resolution reaches update, the fake tool refuses with
exit73. I1 does not execute a mutator or advertise mutation support. Existing
references, normalizers, source/protocol/policy boundaries remain unchanged.

Lead accepted a fixture-layout correction because `harness.Load` hashes literal
fixture bytes and `Equal` retains `FixtureSHA256`. Keep all 15 fixtures verbatim,
including their historical `expected="UNACCEPTED-<ID>.json"` fields, and all 15
canonical `expected/<ID>.json` observations verbatim. Add exactly 15 fixture-local
symlinks `fixtures/UNACCEPTED-<ID>.json -> ../expected/<ID>.json` for the existing
lookup. Each must resolve directly to its owning regular canonical record inside
`stage3-i1`. `UNACCEPTED` is the historical literal filename, now an alias to an
accepted reference, not its acceptance status. This supersedes the earlier
expected-filename-only adjustment; it requires no loader, normalizer, reference
or protocol change and no recapture.

Use the explicit selector
`--cases 'tests/compat/stage3-i1/fixtures/inputs-*.json'` in owning commands and
documentation. Static freeze checks must prove it selects exactly the 15 original
case IDs/files and no aliases; broad `fixtures/*.json` would also select the
observations through their aliases. Preserve the retained41 and B21 selectors.
Require each fixture's SHA256 to equal both the accepted original source-case
hash and `expected.fixture_sha256`; canonical and alias-resolved byte hashes must
equal the accepted normalized observation. Inventory exact relative link text,
`lstat` type/mode and direct resolution alongside those hashes. These are freeze
obligations, not candidate-test or parity evidence.

I1 source is frozen and [committed](evidence/stage3-i1-committed-source.json) at
`26c1a48a2c8cf362820060cef5cdb3993abd0258`, after all 11
[quick verification stages](evidence/stage3-i1-quick-checks.json) and active hooks
passed. The 457-path before/after source maps agree, and committed source matches
the freeze: 63 paths changed and 394 preserved.

[Independent final review](evidence/stage3-i1-review-acceptance.json), with the
[completed report](stage3-i1-review-report.md), found no issues in all four lanes.
The complete ten-commit history is sufficiently consolidated and has no migrations.
The review's SDK equality statement covers implementation source bytes only;
it makes no new compiled-binary equality claim.

The [accepted package plan](evidence/stage3-i1-package-plan.json) selected exactly
two candidate packages and two retained helpers. The
[build and package checks](evidence/stage3-i1-package-acceptance.json) passed:
66.599843 seconds for the build stage, complete 141-node registered closure,
actual wrapper bytes, Go 1.26.5 build info and current external registry template.
The initial [plan-helper failure](evidence/stage3-i1-plan-helper-failure-v1.json)
and the static source/wrapper-validator failures remain recorded in these
receipts; their corrections changed no application or package bytes.

[Reference acceptance](evidence/stage3-i1-reference-acceptance.json) covers all
77 complete normalized objects: new 15, retained41 and B21. They match verbatim
expected objects after only the existing `config_root`, `run_root`,
`source_revision`, `executable` and `executable_sha256` exclusions;
`fixture_sha256` remains compared. This establishes the finite fake-tool cases
at this installed composition, not full29-command parity, mutator/deployment
readiness or default adoption. [I1 publication](evidence/stage3-i1-published-head.json)
is complete on the feature branch. [Exact-head CI acceptance](evidence/stage3-i1-ci-acceptance.json)
records success for RuboCop `38091910335`, RSpec `38091910310` and Tests
`38091910427`, all at `26c1a48a2c8cf362820060cef5cdb3993abd0258`.
The [obsolete C package cleanup](evidence/obsolete-stage2-c-package-cleanup.json)
removed only the two superseded C outputs and their two owned roots. Historical
receipts and current I1/configuration/site/SDK roots remain retained. I2 read-only
preparation is complete; lead accepted the brief and
[assigned source authoring](evidence/stage3-i2-assignment.json) to implementer0.

## Inputs: retain the existing lock and Git workflow

The [three handlers][inputs-root], [channel selector][inputs-channels],
[machine resolver][inputs-machines] and [catalogue][commands] own arity/output.
All require flake.nix before handler argument validation. They have no confirmation
or machine managed/tag filters. Mutators retain commit=false, changelog=true,
editor=true, downgrade=false; root update all=false, channel set allow_shared=false.
Stage 1 spelling/ordered parsing stays in force.

`FlakeLock` reads `nodes.root.inputs`, not an arbitrary configurable root node;
sorts root names; resolves a string node or only the first string in an array
reference. Preserve placeholders, first-eight revision display, URL/ref precedence
and GitHub/git+ formatting. Do not silently implement different follows traversal.
Root ls ignores extra positional tokens; channel ls rejects more than one.
Channels evaluate `.#confctl.channels`, treating non-object output as empty;
comma/brace selectors are literal ordered name lists, while patterns sort matches.
Preserve role iteration and deduplicate mutation inputs in first-seen order.
Only channel set guards uses outside the selected channel/role; allow-shared
prints its warning. Machine update/set resolves an exact name or key through
`confctl.machineKeys` then `confctl.inputsInfo.<key>`; no glob or sharing guard.

Keep Nix settings/impure/default/fallback behavior in the existing evaluation
adapter. Root lock listing itself does no evaluation. Do not reuse eval flags
for mutation commands: [Updater][updater] invokes `nix flake update <inputs...>`;
explicit names may create a missing lock, whereas --all requires an existing
nonempty root-input list and ignores supplied names. Its only retry is the
existing experimental-features fallback after a matching failed process.
Success with the specific cached-GitHub-metadata warning is still failure,
with the distinct rate-limit message. Other warnings are not blanket errors.

[Setter][setter] validates every selected source before starting: existing lock,
github/git only, exact override URL construction including dir/query behavior.
For each selected input, run `nix flake lock --update-input NAME --override-input
NAME URL --output-lock-file TEMP`. Restore **all selected original records** in
that output, deleting original when formerly absent, pretty-print with newline,
then rename it to flake.lock. TEMP is `flake.lock.tmp-<pid>-<12 hex>`; ensure
removes leftovers. A later failure leaves prior replacements intact. Keep
unknown lock fields, JSON value types and object ordering; avoid re-encoding
through a sorted Go map or inventing a lock schema/version migration.

Changes compare selected old/new rev only, preserving supplied order/duplicates;
metadata-only changes may leave a mutated lock yet report no changes. No-change
skips commit. Channel/machine handlers reread and print resolved revisions even
when unchanged. [CommitMessage][commit-message] groups matching URL/revision
triples, sorts names for the title and uses its existing common-short-rev rule.
Its optional `git log --oneline` has no Stage 4 generation dependency or new
50-entry limit. Downgrade reverses the log range only; mirror errors become text
inside the commit message, not rollback or command-wide failure.

[GitCommit][git-commit] uses literal `git commit [-e] -m MESSAGE flake.lock`, no
git add, push or automatic repair. `-e` requires editor=true and stdout TTY,
independent of the two-stream UI predicate. Let Git own hooks, identity, signing,
editor and index behavior; commit failure retains lock changes. Reuse the existing
`$XDG_CACHE_HOME/confctl/git-mirrors/SHA256(url)` or HOME cache path, clone/fetch
conditions and arguments. This is existing persisted behavior, not a new cache.
No transaction, lock, cleanup or new hook event. If flake.lock is a Stage 2 bound
source, its successful mutation deliberately makes the registry stale on the next
invocation; finish this invocation and require deliberate registry rebuild later.

### I2 update implementation and verification boundary

Accepted bounded follow-through from implementer0's source-only preparation at
`26c1a48` and lead disposition. Implement only root/channel/machine `update`;
all three `set` leaves remain unavailable before effects. The source contracts
above remain authoritative. Reuse I1 lock readers, ordered channel targets,
first-seen input deduplication and machine name/key/role resolution. No new
settings evaluation for root update, post-update evaluation, confirmation or hook.

**Owners and private interfaces:**

- `internal/inputs/{update,changes,commit_message}.go`: `Update(ctx, root, names,
  UpdateOptions, deps) (UpdateResult, error)`, ordered revision-only `DiffLocks`
  and `BuildCommitMessage`. Options are the four existing commit/changelog/editor/
  downgrade booleans; the compiled CLI metadata remains their default authority.
  Dependencies expose literal captured execution, changelog lookup and commit,
  not Engine or SDK objects. Captured results distinguish normal exit failure,
  spawn failure and context cancellation; only the first can trigger the source
  experimental-feature retry, and only when its message matches both predicates.
- `internal/git/{commit,mirror}.go`: `Commit(ctx, root, message, editor,
  stdoutTTY, runInherited)` and `Mirror.Setup/Log(ctx, ...)`. Supply captured and
  inherited runners separately. Preserve actual-URL cache hashing, clone versus
  fetch, grouping and log argv from `GitRepoMirror`; do not normalize the mirror
  identity to the grouping URL or add a shared mirror/fetch cache.
  Preserve [observed Ruby cache spelling](evidence/stage3-i2-ruby-cache-join.json):
  present empty XDG joins to `/confctl`, not HOME; `relative//cache/` joins to
  `relative//cache/confctl`. Do not apply lexical path cleaning.
- `internal/core/inputs.go`: select names/targets, translate parsed options,
  supply dependencies and print the original summaries. Keep the existing
  evaluator and captured process/log owner. Add an `InputsUpdateHandler` route
  in the owning registry/Main and a narrow parsed-options PP adapter; do not
  extend unrelated handler defaults or reuse the option-free PP shape blindly.
  The accepted original records below now authorize help/PP adaptation only for
  these three option-bearing leaves. Generate short `NAME update`, full-path
  synopsis, option columns, wrapping, default labels and blank lines from the
  owning metadata; do not copy runtime help or add a metadata schema. Preserve
  observed root/nested/deep PP ordering and aliases: commit/changelog/editor,
  d/downgrade, root-only all, then the appropriate parent nesting. Other help,
  unsupported commands and group rendering remain unchanged.
- `internal/core/process_inherited_linux.go`: private
  `runInheritedCommit(ctx, root, argv, stdin, stdout, stderr) (Result, error)`
  using `*os.File` streams supplied from the invocation. This is only the Git
  commit adapter; there is no general process extraction or SDK service change.

Git commit must inherit the three descriptors and CWD/environment directly:
no pipe, tee, buffering, pseudo-terminal allocation or captured process-log
records. `-e` depends only on editor=true and an actual stdout TTY check, even
when stdin or stderr is redirected. Ordinary false/nonzero/spawn failure keeps
`git commit failed`; cancellation is returned separately. Git retains ownership
of index, hooks, signing and editor execution. No git add, reset or rollback.

The current `prepareChild` creates a separate process group, so inherited streams
alone are insufficient. Reuse its owned identity/bind/cancel/finish lifecycle.
For a caller that owns the controlling terminal's foreground group, the private
adapter saves that group and uses Linux `SysProcAttr.Foreground` with a parent
controlling-TTY descriptor to foreground the owned child group. Pinned Go 1.26.5
`syscall/exec_linux.go:85-90,393-418` supports this boundary. Restore terminal
ownership on success, start/exec failure and cancellation with SIGTTOU-safe
handling; do not reset unrelated signal dispositions or change terminal modes.
Without a controlling terminal, inherit the supplied streams without a handoff.
A background caller must not steal another group's terminal; stop/resume and
terminal-interrupt behavior remain explicit original/candidate PTY gates.
Return child status/signal separately from `ctx.Err()`. Main remains the sole
invocation signal listener; preserve its cancellation/exit policy and the existing
owned-child TERM, two-second grace, KILL and Wait behavior. No routine timeout.
The existing `Process(nil)` open-empty stdin/capture topology and SDK paths stay
unchanged. Mirror/changelog catches must propagate cancellation before formatting
ordinary failures as `(changelog unavailable: ...)`; do not commit after cancel.

**Finite characterization and checks:**

The [accepted original characterization](evidence/stage3-i2-original-characterization.json)
contains 39 O records from one v2 capture, exit 0 in 55.646579 seconds. These are
immutable Ruby observations with finite fake Nix/Git rules in disposable roots,
not candidate results. They cover the three update help/arity paths and PP logs,
selection/order, retry/warning/failure boundaries, post-request lock writes,
commit/changelog cases and four pipe/PTY editor combinations. Help exits 0 with
empty stderr; the selected arity failures print the same help, retain the PP log
and emit the observed stderr newlines/error with exit 64. In the four fake-commit
cases, stdout/stderr inherit, and only PTY plus editor=true adds `-e`.

Copy the 39 literal fixtures and 39 normalized observations verbatim into their
separate I2 fixture/reference set. Each fixture already names sibling
`../expected/<ID>.json`; no aliases, filename rewrite, fixture-SHA change or
recapture is needed. Preserve all existing 77 references, harness and normalizers.
Literal source SHA, normalized `fixture_sha256` and copied reference hashes must
remain exact. Pure tests cover remaining helper/selection/option cases without
expanding the original corpus into a Cartesian matrix.

Fake writes must preserve exact post-Nix lock bytes even on failure or rejected
warnings; no undo or state normalization. A missing-new-lock case can start
without a lock and emit no writes. Seed an existing mirror's harmless HEAD for
fetch, retain the harness's private HOME and put the cache at `ROOT/.cache` so
existing fixture files can seed it. Use fake clone writes after Ruby creates its
directory. The existing occurrence keys distinguish
retry argv. Capture inherited commit stdout/stderr and pipe input/EOF explicitly;
TTY fake rules must not block on stdin. Existing PTY fixtures can prove the
editor flag and stream shape, not foreground interaction. Preserve all 77
references/aliases and normalizers. The accepted 39 authorize only the scoped
help/PP adjustment above and later comparisons against those observations.

Then implement the pure helpers, adapters and three routes with focused tests
for cancellation propagation, partial writes and unavailable set commands.
Run owning-package tests, module/harness tests and vet, formatting, relevant
process/mirror race tests and declared Ruby checks. Freeze and commit the intended
slice; independent affected final review precedes package comparisons and longer
checks. Compare new cases and retained77 with only the existing exclusions.

**Later real-Git/PTY acceptance, prepared only:**

Run this finite acceptance separately from normalized fixture comparisons, after
the intended commit, quick checks and independent final review. Use root update
to exercise the shared commit adapter; the accepted39 retain channel/machine
routing coverage. Capture the immutable original first for each case, then the
reviewed candidate from an identical fresh seed. No changes to the39+77 corpus,
references, aliases or normalizers, and no benchmark, image or real Nix update.

Preparation and launch guards, owned by the parent before a fresh watcher runs:

1. Freeze the reviewed candidate head/executable, oracle wrapper/source/runtime,
   retained Git, fake tool, helper scripts and finite request/write plan by exact
   paths and hashes. Retained I1 Git is
   `/nix/store/j7fnzcrbbxc1r2b3b9fhqkha6hqb0jh1-git-2.54.0/bin/git`;
   prove its installed bytes and dependencies remain available, without fetching
   or replacing it. Refuse missing prerequisites or a changed source freeze.
   New evidence stays in a distinct session-owned temporary root; no application
   worktree, operator HOME, current index or configuration enters the seed.
2. `COMPAT_REAL_GIT` in `tests/compat/harness/run.go` supplies only the before/after
   `gitState` queries; it neither initializes a repository nor changes the
   oracle's fake-Git PATH. Prepare a per-case hybrid tool directory explicitly:
   `git` validates the finite argv/CWD/local-URL allowlist then `exec`s that exact
   real Git without changing descriptors or process group; `nix` selects the
   unchanged finite fake rules; SSH and other external transports refuse. Derive
   temporary launch wrappers from the accepted installed wrappers, replacing
   only their runtime PATH construction with this closed mapping. Prove the
   complete wrapper delta; the oracle's two source sites (`RUBYLIB` and the
   `bin/confctl` exec operand) still point to the same immutable source, with
   unchanged Ruby, gem and Bash bytes. Candidate inner binary/arguments and other
   wrapper settings remain exact. Never rely on ambient PATH prepending, which
   both wrappers can override, or on a Ruby monkeypatch. No measured package is
   modified. The spawn-failure case below has one separately frozen tool mapping.
3. Use a cleared, explicitly allowlisted environment: private HOME, XDG config/
   cache, TMPDIR and helper paths; fixed locale, TZ and per-step author/committer
   dates; dummy local identity. Set `GIT_CONFIG_NOSYSTEM=1`, global/system config
   paths to `/dev/null`, `GIT_TERMINAL_PROMPT=0` and `GIT_ALLOW_PROTOCOL=file`.
   Seed repository-local signing=false, credential helper empty and an owned
   hooks directory; discard inherited Git/SSH-agent, credential, proxy and Ruby
   injection variables. Pin Git's exec/helper paths as well as its front binary.
   Hooks/editor use an exact retained interpreter and allowlisted commands only.
   A guard rejects nonlocal URLs, paths outside the case/seed roots, unexpected
   requests and symlink escapes. This is a disposable test boundary, not a new
   CLI credentials, retry or timeout policy.
4. Initialize synthetic repositories explicitly with the retained Git, empty
   templates and deterministic commits. Seed tracked flake.nix/flake.lock plus
   `other.txt` with unrelated staged and additional unstaged edits. Freeze each
   initial worktree and logical index. The local mirror source has only synthetic
   commits and an allowlisted absolute local URL; never clone a project or carry
   its config/hooks/remotes. Reset by making a fresh case from the seed, never by
   repairing a failed invocation. Fake Nix writes the declared lock bytes; failed
   commit/hook/editor/cancellation cases must retain those bytes as observed.

| Case | Shared setup and action | Required raw evidence |
| --- | --- | --- |
| G1: pipe success and mirror reuse | Two ordered root updates with `--commit`, default editor/changelog, all streams piped. Local source A→B→C gives clone then fetch; keep unrelated staged/unstaged edits. | Actual commit trees/messages/parents and logical index after each invocation; file-limited commit behavior, unchanged unrelated staged content, mirror refs and local clone/fetch/log argv. Editor must not run. |
| G2: Git hook failure | Fresh G1 seed, `--no-changelog`; owned pre-commit prints stream markers and exits17. | Git owns hook execution; capture CLI status/error/log, unchanged HEAD, complete resulting index and changed lock. No repair or commit retry. |
| G3: editor failure | Fresh seed, `--no-changelog`, all three streams on the controlling PTY; editor records descriptors/group then exits19. | `-e`, real Git/editor failure, partial state and terminal foreground/termios restoration. |
| T1: foreground input/success | Same PTY topology; editor emits READY, reads a controller-supplied line from stdin, adds a deterministic message line and exits0. | Genuine foreground read, inherited stdout/stderr markers, resulting commit message and return to the caller/shell foreground group. |
| T2: stdout-only predicate | Same successful editor, but stdout remains TTY while stdin is a finite pipe and stderr an owned file. | Editor still runs; exact supplied stdin and distinct stderr destination, despite the two-stream UI predicate being false. |
| T3: interrupt and cancellation | Two fresh T1 seeds paused at READY: inject terminal VINTR in one; send SIGTERM only to the owned confctl PID in the other. | Original and candidate statuses/signals separately, changed lock/index/HEAD, child/editor reap, no late commit, terminal restoration. Do not assume keyboard SIGINT and context cancellation are identical. |
| T4: stop/resume | Fresh T1 seed under a real job-control shell; inject VSUSP, observe job/process states, then use the shell's `fg` and complete the editor. | Which groups stop/continue, whether shell control returns, foreground transfer on resume and eventual state/result. A stall is a failed gate, not permission to synthesize a successful resume. |
| T5: spawn failure | Fresh PTY seed, `--no-changelog`; only this frozen tool map gives `git` an executable file with a nonexistent interpreter. | Actual exec-start failure, not a dispatcher exit127; unchanged HEAD, post-Nix lock/index evidence, no Git child and terminal restoration. This is fault injection, not a real-Git success case. |

Use a narrow disposable PTY controller and the retained Bash with profiles/rc
disabled, private history and job control enabled. Its shell launches each CLI
as a foreground job; the controller itself stays outside the tested group.
Record fd/TTY topology, SID/PGID and `tcgetpgrp` before launch, at helper READY,
after stop/resume and after completion, plus initial/final termios. Observe only
owned PIDs/groups and creation identities. The watcher has a fixed 30-second
per-case safety watchdog and an owned-process abort path; a watchdog abort is
failure evidence, never a product timeout or successful cancellation result.
No arbitrary process scan, signal, retry, automatic reset or output repair.

Keep raw stdout/stderr/PTY bytes, argv/environment, helper events, wait statuses,
Git refs, `ls-files --stage`, cached/worktree binary diffs, lock bytes and commit
objects. Retain raw index bytes too; compare its logical entries and staged
content rather than assuming host-dependent index stat fields are portable.
Fixed identity/dates permit exact commit-object comparison where inputs match.
Case paths/PIDs remain in raw evidence with explicit correspondence; this tier
does not add normalization exclusions. Compare state independently of CLI/log
output. Any unexplained byte, status, state or terminal difference needs lead
disposition before parity, even if the39+77 comparisons pass.

**Original T4 observed; commit-only correction proposed:**

The [accepted original T4 receipt](evidence/stage3-i2-original-stop-observation.json)
closes the original observation gate. Ruby PID 2137352, Git PID 2137371 and editor
PID 2137372 shared foreground group 2137352; all three stopped after VSUSP.
The shell reclaimed the terminal, `fg` resumed the group, and the editor read
its input. Commit exited 0 with the exact updated lock, unchanged unrelated
staged/unstaged diffs and restored terminal attributes. The outer probe exited 0.
This establishes a preservation requirement, not candidate acceptance or an
approved stop/resume difference. Its raw process/helper/PTY/before/after/status
records remain unchanged.

The [accepted multi-member observation](evidence/stage3-i2-original-jobgroup-observation.json)
also closes that original gate (receipt SHA256
`cb2cd1759077dd8292ef95c416a82e44915c89dbb5cca49d877e510c5d44b30b`).
Ruby 2167904, Git 2167921, editor 2167924 and peer 2167903 shared job group
2167902; they and its group shell were all T after VSUSP. Shell 2167901 reclaimed
foreground; `fg` resumed all four S in group 2167902 before editor input.
Both CLI and pipeline exited 0. Git/editor inherited the same `/dev/tty` on
fd0/1/2; the peer had FIFO EOF stdin and PTY stdout/stderr, without terminal
reads. HEAD changed from `09c528bd…` to `4775027d…`, with the exact lock/editor
message, unchanged cached/worktree/status `MM other.txt`, restored termios and
shell foreground. One fake Nix update ran. All 139 regular artifact hashes are
retained; the completed key raw records were checked against the receipt.
The outer 1.795667-second and inner 1.656111-second observations are separate
durations, not a workflow or performance result. No candidate/cancellation/general
parity follows from this original-only evidence.

#### I2 commit-only application brief after relay assessment

Lead accepted this commit-only brief and assigned source authoring to
implementer0. The 107-path v4 checkpoint remains the retained starting point;
mechanism observations do not accept candidate behavior. The following rules
supersede the earlier foreground-entry-only stop authority and unresolved
mechanism selection, while retaining the rejected approaches and evidence below.

| Owner | Concrete responsibility |
| --- | --- |
| `internal/core/process_inherited_linux.go` and its tests | Keep `runInheritedCommit` and callers unchanged; integrate the terminal snapshot, relay lifetime and exact Git event loop with existing owned-child cancellation and result/error handling. |
| `internal/core/process_inherited_jobcontrol_linux.go` and its tests | Private `commitTTY`, `commitWaitEvent`, `waitCommitEvent`, `commitStopRelay` and `commitSignalState`; raw waitid ABI, ctty/group checks, startup/reply parsing and private relay start/request/close. No exported process abstraction. |
| `internal/git/commit.go` and `git_test.go` | Add the commit-only `CommitAdapterError` marker and preserve marked runner errors after existing context-priority checks. No runner signature or core inputs callback change. |
| `libexec/confctl-commit-stop-relay.bash` | The assessed builtin-only startup record, three literal stop branches and matching ACK; no signal-state mutation or terminal input. |
| `experiments/confctl-go/package.nix` and owning README | Install the private helper with the selected literal Bash interpreter; describe commit-only behavior and remaining verification. Normal Ruby package, inputs, SDK and public CLI remain unchanged. |

`commitTTY` retains one open controlling-terminal descriptor, caller PGID/SID,
entry foreground PGID and whether this adapter handed the terminal to Git.
`commitWaitEvent` carries only exact child PID, event code and status.
`commitSignalState` retains the four validated raw startup records and parsed
masks; `eligible(signal)` is a per-signal test. `commitStopRelay` owns one helper
process, request writer, reply reader and one completion result. These are private
implementation types, not a new schema or a service shared with captured Process.

1. Obtain the existing adapter's controlling terminal and verify its `TIOCGSID`
   equals the caller's `getsid(0)`; save positive `Getpgrp()` and the open fd.
   This establishes stop-only authority over **our unchanged caller job**, even
   when it starts in the background. Without a controlling terminal, retain the
   normal inherited Wait path. Failure after a terminal was identified is an adapter
   error, not a silent downgrade. Before every relay request recheck caller PGID/
   SID, that fd's ctty SID and the still-owned helper's PGID/SID. Do not discover
   other groups or scan processes. A mismatch refuses the request and cleans up
   the owned children; it never substitutes a newly discovered group.
2. Start and validate the helper before starting Git on this terminal path.
   Join only the saved caller group (`Setpgid=true,Pgid=savedCallerPGID`), with
   no Setsid, Foreground or terminal ioctl. The helper contract below is exact.
   Git retains its separate owned group and inherited stdin/stdout/stderr/CWD/
   environment. Initial Git foreground handoff requires caller=foreground at
   entry and an immediate current-ownership recheck. Initially-background entry
   performs no handoff. The new stop/relay mechanism makes no Main, Notify,
   runtime thread/mask/handler, SDK or captured Process change. Retain the existing
   SIGTTOU-safe restoration primitive described below; `-e` remains editor=true
   AND stdout-TTY only.
3. After Git `Start` and `owned.bind`, use one exact-child raw observer:
   `waitid(P_PID,pid,...,WEXITED|WSTOPPED|WCONTINUED|WNOWAIT,nil)`.
   Retry EINTR only. Consume a stop/continue with a second targeted call using
   `WSTOPPED|WCONTINUED|WNOHANG`, without WEXITED/WNOWAIT; act on the consumed
   event, not a stale peek. Zero means re-observe. Leave exit waitable, end the
   observer, then call Git `Cmd.Wait` exactly once. Never overlap that Wait with
   the raw observer, consume exit in raw waitid, or wait for unrelated children.
   Use a zeroed 128-byte SIGCHLD buffer matching pinned Go's size/alignment and
   MIPS errno/code ordering; decode only signo/code/pid/status and reject an
   unexpected PID/code. No SIGCHLD subscription, interval polling or dependency.
4. One commit event loop owns terminal actions and requests. Its exact-child
   observer and private reply reader can block independently, so child exit or
   cancellation can end a pending ACK wait. Keep one request outstanding and
   associate it locally with the consumed stop event; the wire stays unchanged.
   Consume CONT/exit and later stop events while an ACK is pending. An old ACK
   cannot resume a newer stop or cause a second relay of the same consumed event.
   Drain already available child events before deciding on an ACK; an observed
   exit/cancellation wins. The observer finishes before the sole Git Wait, and
   every helper/reply goroutine is joined on return. No application mutex spans
   a relay request or possible suspension. External signals can still race a
   checked state; do not claim lossless kernel event history or atomicity.
5. For consumed SIGTSTP/SIGTTIN/SIGTTOU, validate the saved group/ctty association
   and send that one literal request. Do not translate SIGSTOP/tracing stops into
   a terminal signal. The helper's native `kill(0,signal)` is the only caller-job
   signal. No Go self-stop, caller CONT/TERM/KILL or signal interception. Native
   early CONT may cancel a pending stop; an eligible ACK proves this single
   native boundary returned, not that every peer physically slept. There is no
   second synthetic stop or SIGCONT acknowledgement channel.
6. For an eligible matching ACK and the same still-stopped child transition,
   recheck cancellation and terminal ownership. If the shell now foregrounds
   the saved caller job, hand Git that terminal **before** owned Git CONT. This
   applies after a legitimate shell `fg` even if the job initially started in
   the background; the adapter never foregrounds the caller itself to obtain
   authority. If another group remains foreground (including shell `bg` resume),
   send CONT only to owned Git, without any foreground change. Native next
   TTIN/TTOU can stop it again. Ineligible ACK never authorizes automatic CONT:
   wait for actual owned-child CONT/exit. An observed CONT is not another signal
   request; terminal handoff is permitted only when the caller currently owns
   foreground. A later stop must be consumed and handled as a new transition.
7. Cancellation retains the existing owned Git TERM, two-second escalation,
   KILL and reap path. It takes priority over resumption and is never formatted
   as an ordinary changelog error. A wholly stopped Go process cannot execute
   its timer before continuation; no new hard deadline is promised. Adapter/
   observer/helper errors also clean up owned Git and preserve the partial lock,
   index and Git state. Ordinary Git spawn/nonzero/signal failure remains exact
   `git commit failed`. Preserve helper/observer/protocol failures through the
   user CLI with `internal/git.CommitAdapterError{Err error}`, implementing
   `Error` and `Unwrap`. Only the core commit adapter constructs this marker,
   and only around a nonnil adapter-origin error; ordinary Git failures are not
   marked. In `internal/git.Commit`, keep existing context-priority checks first,
   then use `errors.As` to detect the marker and return the original error,
   including its wrapping or joined errors, rather than extracting just `Err`.
   Adapter failures never become successful Git outcomes or retry triggers.
   `InheritedRunner`/`RunInheritedCommit` signatures and the core inputs callback
   stay unchanged. No error-string classification, SDK/public process API,
   general process extraction or public override is introduced.
8. Close private pipes and individually kill the still-owned helper on every
   exit/cancel/error path, allowing concurrent EOF exit; finish exactly one helper
   `Wait`. Synchronize process signalling/reaping so no recycled PID is used.
   Do not rely on EOF to wake a job-stopped helper. No helper group kill, grace
   timer or caller-group cleanup. Git cancellation ownership remains separate.
   Restore the caller terminal only if this adapter handed it to Git and Git is
   still foreground; already-caller is a no-op, another live group is untouched.
   Add the required narrow ownership/empty-group check after a failed foreground
   Start: this is new bounded work, because v4 currently restores unconditionally.
   Go has reaped the failed child without exposing its PID; restore only when the
   caller owned the pre-Start foreground and the current foreground group is empty,
   never from a live replacement group. A background Start has no recovery
   authority. Retain existing `restoreCommitForeground`: `runtime.LockOSThread`,
   temporary calling-thread SIGTTOU blocking around the terminal ioctl and exact
   prior-mask restoration. Its use remains conditional on these ownership rules.
   This does not authorize a startup-thread lock, all-thread mask changes,
   eligibility repair or handler surgery for the new relay. Preserve termios;
   do not rewrite it. Cleanup failures are reported after owned-child reaping.

The helper has no terminal descriptors: stdin=/dev/null, private diagnostic
stdout/stderr, fd3 requests and fd4 startup/replies. Close unused pipe ends in
parent and child, mark unrelated fds close-on-exec, and keep them out of Git and
its descendants. Continue draining diagnostics independently of ACKs. Resolve
`../libexec/confctl-commit-stop-relay.bash` from the actual packaged executable,
including the wrapped executable case, never PATH/config/public environment.
The opt-in package installs a literal `${pkgs.bash}/bin/bash -p` shebang. Direct
source tests pass a private path explicitly; missing installed helper is an
error, not a runtime build, download or fallback. Preserve the helper body bytes
from the assessed script; any required source deviation returns through lead.

**Packaged Bash variant: source assessment, runtime gate retained.**
The [completed two-recipe capture](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-bash-package-records-v1/stdout.raw)
(SHA256 `fa1c3ec9e4e1979b5d8d15428bd5c7551a9862a4d8be04bfdab006c3446aec8c`)
and [candidate direct records](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-plan-v1/02-direct-records/stdout.raw)
select this literal interpreter for helper installation:
`/nix/store/3d6jlqvsnq8p2ix98j3qkb4i6wsk3ak1-bash-interactive-5.3p9/bin/bash`.
Prior mechanism observations used `1sr8rmx4v0v994lkbzhwc1f0qr1gxxs9-bash-5.3p9`.
Both recipes select the same Bash archive, nine patches, pgrp-pipe patch and
NIX_CFLAGS, with no postPatch. Readline selection, compiler/stdenv and outputs
differ. Keep the committed `${pkgs.bash}` selection; this finding authorizes
neither a tool substitution nor realization of the dry plan.

The supplied, hash-checked source supports the same finite noninteractive route:
[shell.c:540](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-bash-source-provision-v1/source/bash-5.3/shell.c:540)
selects noninteractive execution for literal `-p script` with no `-i/-m/-c` or
login invocation; init_noninteractive disables line editing/job control.
Privileged mode excludes BASH_ENV and imported functions/SHELLOPTS/BASHOPTS;
the script parser uses buffered input (shell.c:1214,1738,1845,1960).
[read.def:290](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-bash-source-provision-v1/source/bash-5.3/builtins/read.def:290)
starts with edit=0; the literal `read -r` from proc/pipe never selects `-e/-E`
or tty editing (read.def:480,622,728). No Readline interaction is selected.
[kill.def:192](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-bash-source-provision-v1/source/bash-5.3/builtins/kill.def:192)
passes numeric 0 with group=false; jobs.c:3961 and nojobs.c:915 both reach native
`kill(0, signal)`. The jobs implementation leaves stop dispositions unchanged
for this noninteractive, job-control-off invocation (jobs.c:4746,4949); nojobs.c:418
ignores stop signals only for login shells. sig.c:313 retains inherited stop
mask bits, with its documented SIGCHLD exception. These are source conclusions,
not recovered generated config.h, libc/compiler equivalence or runtime proof.

Preserve the old interpreter's observations as such. Before package/runtime
acceptance, prove installed helper bytes and literal shebang, then run the
existing bounded installed-helper/startup/mechanism checks on actual `3d6…`:
Threads=1 and raw stop masks/dispositions; eligible stop/ACK ordering; ineligible
ACK without automatic CONT; EOF/error/cancel/reap. Existing candidate background
TTIN/TTOU and real-Git/PTY gates remain. No new prototype or broad matrix is
required by this source assessment; a compiled discrepancy returns to lead.

**Installed-helper preparation and current package boundary.**
The [completed package receipt](evidence/stage3-i2-package-acceptance.json)
accepts exact `4e893bad` normal/fixture contents, installed `3d6…` shebang,
unchanged 607-byte helper body and complete 141-node closure. Its 35 linked raw
artifact hashes were checked. This is historical exact-head package evidence.
The [first comparison attempt](evidence/stage3-i2-reference-failure-v1.json)
stopped after the new39: 37 matched and two differed only by an extra stderr
newline. Lead assigned the narrow typed-error display correction; no complete
116 parity follows. An amended candidate needs matching package proof.

That narrow correction is now [quick-checked](evidence/stage3-i2-exit-presentation-quick-acceptance.json)
and [folded into the owning commit](evidence/stage3-i2-exit-presentation-committed-source.json)
`5b4f3e1d4a9c850922be2f74a432859d30b453b2`, with active hooks and retained
unaffected final-review conclusions. The [matching four-output plan](evidence/stage3-i2-package-plan-acceptance-v2.json)
and [package acceptance](evidence/stage3-i2-package-acceptance-v2.json) retain
the 141-node closure and identical helper body. Normal output is
`/nix/store/ih0r6pqpj5r3vxz839m7bmbpc3j9kiq8-confctl-go-prototype-0.1.0`;
the fixture output is `v8xrrrixp1rkyq0qmxgkj73ymzg2bi5q`. All
[116 complete reference objects](evidence/stage3-i2-reference-acceptance-v2.json)
now match after only the existing five identity exclusions, retaining fixture
SHA comparison. The original failure remains history. These receipts do not
accept actual candidate Git/terminal behavior.

The independent [v2 installed-helper packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-installed-helper-probe-v2/INSTALLED-HELPER-README.md)
pins the accepted, unchanged helper/interpreter bytes. It is prepared only,
with six serial cases: default, ignored, blocked, EOF, invalid request and
stopped-helper cancellation. Exact commands and absent roots are in its
[argv record](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-installed-helper-probe-v2/INSTALLED-HELPER-RUN-COMMANDS.json).
Each case creates one directly owned helper in a fresh session and non-orphaned
child group, without a controlling terminal; only individual pidfd signals and
one exit reap are allowed. Raw startup, literal descriptors, ACK/stop ordering,
exit and cleanup are recorded. The unassigned private PTY's complete attributes
are a fixture diagnostic, not foreground/restoration proof. No candidate CLI,
Go parser/launch/event loop, Git/editor, early-fg, TTIN/TTOU or application
cancellation acceptance can come from this packet. Parent source/guard/AST
inspection and a fresh watcher must precede execution; the architect ran none.
Unexecuted v1 is preserved. Parent identified Bash's temporary fd0 redirection
while `read <&3` blocks: v2 records the exact initial `/dev/null` dup2 setup,
then permits only `/dev/null` or that exact request pipe at READY/ACK. Independent
fd3/fd4 and all other assertions remain exact. Six paired-file forward/inverse
proofs isolate this correction, its record and namespace/hash changes; no
helper algorithm, wait, CONT, cleanup or case-order change was made.

Parent subsequently inspected and ran those six cases. The
[accepted installed-helper receipt](evidence/stage3-i2-installed-helper-acceptance-v2.json)
records actual `3d6` startup with one thread, eligible default TSTP stop before
ACK, individual continuation then ACK/exit0, preserved ignored/blocked startup
and ineligible ACK without CONT, EOF exit0, invalid-request exit64, and stopped
helper SIGKILL/reap. All six cleanup records are empty. The 94 linked raw hashes
were checked. Historical `4e893bad` helper bytes equal the amended package's
bytes; this is no-ctty/direct-helper evidence, not Go launch/parser/waitid,
foreground handling, TTIN/TTOU, early-fg or real-Git acceptance.

**Candidate controller identity authority, preparation only.**
Lead permits reading only the registered private candidate's exact
`/proc/<TGID>/task` entries and each listed thread's `children`. Revalidate
candidate PID/start/UID/SID/ctty/root around the read. A completed child role
requires direct relation, its own PID/start/UID/SID/PPID, literal executable/
argv and role-specific group/descriptors before pidfd registration and reread.
The helper must be installed `3d6 Bash -p` with the exact sibling script,
saved caller group/session and private protocol descriptors. Unknown roles or
identity/permission/malformed-record failures are fatal; expected disappearance
is recorded without an exit/reap/reuse inference and closes an unregistered fd.

The accepted `candidate-fork-before-exec` role is cleanup-only: require the
same direct relation and stable identities, plus exact candidate ELF/argv,
then pidfd and identity reread. Final-role groups/descriptors are not required
at that transient boundary. The pidfd follows that one child across exec;
refresh and validate a completed helper/fake-Nix/Git role before accepting
startup, protocol or stop observations. It is never a successful startup by
itself. No shim, helper override, world process scan or product change follows.

Sampling does not close an unseen birth between the last child read and parent
termination. Candidate execution therefore remains gated on abort ownership.
Lead has authorized source assessment only of the existing private subreaper's
exact controller task/children set after registered parents terminate, with
finite literal adopted-child roles and wait-to-ECHILD completion. The distinct prepared controller below now implements that assessment boundary
for parent inspection; neither an empty sample nor ESRCH authorizes a completeness
claim, and runtime cleanup remains unaccepted. Independent helper cases need no such
discovery because the controller creates and waits for its one direct child.

Lead accepted a two-phase cleanup proof for source preparation. The controller
has one concurrent private shell tree; preparation and final Git snapshots are
synchronous. Keep its command writer, PTY and verified session leader alive;
stop sending commands and verify the shell waits on that empty private pipe.
Individually terminate registered non-shell parents, then inspect only the
controller's exact task/children entries for kernel-adopted direct children.
Every live identity needs the same private UID/SID/ctty/root and literal finite
role checks, plus pidfd/reread. Terminate/reap those roles and repeat until only
the verified, non-forking shell remains. That intermediate singleton is not
completion. Individually terminate/reap the shell last, then require actual
wait ECHILD. ECHILD while that shell is still alive is impossible. An exited
direct child may be reaped/recorded without inventing its missing executable or
accepting a live role from the wait. Unknown live roles, permission/identity
errors or premature session-leader loss fail cleanup; do not relax ctty to0.
No caller-group signal, world scan or product change follows.

**Finite Git descendants for this disposable fixture.** The
[v2 source provision](evidence/stage3-i2-git-source-provision-v2.json) and
[four tail owners](evidence/stage3-i2-git-source-tail-provision.json) retain the
exact recipe archive and all six patch bodies. Full bodies show only docs,
shell translation/send-email, two tests and the OSX credential link target;
the recorded postPatch likewise does not edit these Linux commit routes.
The earlier403 remains history. Artifact recovery is not a cache-signature or
compiled-equivalence claim. Source conclusions below require the existing
fresh repository, fixed config/environment, guarded scripts and no other hooks,
merge/rebase/autostash/rerere state, attributes, filters or submodules.

| Source owner | Finite consequence for the selected commit |
| --- | --- |
| `git.c:489,556,836`; `config.c:1469–1550` | Builtin `commit` has no USE_PAGER flag; private config has no pager/aliases/configured hooks and system/global config is excluded. |
| `builtin/commit.c:780,1116,1124,1133,1966`; `commit.c:1970`; `hook.c:428,522` | Only the installed pre-commit hook exists. Other hook lookups find no executable/configured command. The hook gets `/dev/null` stdin; it is the guarded finite Python script. |
| `editor.c:27,88`; `run-command.c:288,410,786,856` | Exact absolute GIT_EDITOR has no shell metacharacters, so use_shell adds no shell. Guarded Python shebang makes the ENOEXEC fallback ineligible. Git forks then execs that editor; its pre-exec copy retains the parent Git ELF/argv. |
| `run-command.c:1944–1976` | `maintenance.auto=false` returns before constructing or starting a maintenance child; no generic maintenance role is needed. |
| `commit.c:1750`; `commit-graph.c:31`; `rerere.c:877–934` | Unsigned commit skips sign_buffer; absent GIT_TEST_COMMIT_GRAPH skips its writer; absent rerere config and rr-cache returns before rerere work. |
| `sequencer.c:1259,2965,4802` | Ref updates use normal transactions; private hooks remain finite. No cherry-pick/revert state selects further cleanup, and absent MERGE_AUTOSTASH returns before stash execution. |

Thus the intended completed Git children are exactly the nominated pre-commit
and editor processes. Cleanup-only pre-exec declarations also cover fork copies
of the literal enclosing Bash, candidate Go and commit Git executable/argv;
they do not accept arbitrary commands under those interpreters. The private
Python roles only exec or perform their fixed I/O and do not fork. Helper Bash
uses builtins only; fake Nix has its single guarded rule. Preserve config, hook,
file-state and environment guards before release. Any unexpected live executable/
argv remains a failed case/cleanup, not a reason to widen the set. This source
assessment supports preparing the controller for inspection; only later raw
candidate observations can establish its actual topology and behavior.

**Prepared candidate background packet, source freeze only.** The
[finite controller packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v1/CANDIDATE-README.md)
targets the accepted amended `5b4f3e1` normal package, preserves the installed
ELF/sibling helper and supplies only a reverse-proved wrapper PATH substitution.
Its [manifest](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v1/candidate-manifest.json)
SHA256 is `ff36501ee3d327c309ce83eb91ba592c42648c143b45dca43b7dcb081b603768`;
64 exact guards and 222 provenance records accompany the two source inverses.
[Literal commands](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v1/CANDIDATE-RUN-COMMANDS.json)
select TTIN first and a separate fresh TOSTOP/TTOU only after parent acceptance.
All four evidence/outer roots were absent at preparation. Architect performed
no program or syntax execution. Lead subsequently reported full source/cleanup,
64 guards/222 provenance, ten-file inventory, two source/two wrapper inverses,
AST/Bash syntax and 555-source/head/index preflight passing. Its one TTIN run
then [failed during private preparation](evidence/stage3-i2-candidate-terminal-failure-v1.json),
before shell/CLI launch: the manifest terminal literal had 123 characters,
three trailing zeros beyond the accepted 120-character/60-byte value. Inner
cleanup recorded no errors and actual ECHILD; source555/index stayed unchanged.
This is a prepared-fixture defect, not a candidate terminal result. All v1 bytes
and its 101 regular failure artifacts remain preserved; TTOU did not run.

The distinct [v2 packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v2/CANDIDATE-README.md)
corrects only that literal, adds pre-preparation lowercase-hex/60-byte validation
and equality to both hash-guarded original configured-base readbacks, and changes
the exclusive namespace/derived hashes. Whole reconstructed-request equality is
retained; seed, observer/role/helper/cleanup behavior and terminal state logic
are unchanged. [Termios provenance](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v2/TERMIOS-PROVENANCE.json)
records original TTIN attributes SHA256 `9fbf0c5d02f0c3e26aca82338b7fc0e1bbfd3274f044c5fe3f659cd801294217`
and TTOU SHA256 `2d0b02e109896fbfab48be94f0ceab0453f4606df34255abc2723fcc26adbbd8`.
The v2 manifest SHA256 is `b026a763d65893c6d137747e657261ffced6bc3cd320b79af37422da9e71a595`.
[Forward/inverse spans](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v2/CANDIDATE-INVERSE.json)
reconstruct v1 exactly; wrapper inverses still reconstruct the installed wrapper.
All 64 original guards and 222 provenance records remain, with 114 bounded
predecessor/readback records added. Four v2 evidence/outer roots were absent at
preparation. [Exact argv](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v2/CANDIDATE-RUN-COMMANDS.json)
was prepared for TTIN first. After parent preflight, its one
[TTIN run failed in observer refresh](evidence/stage3-i2-candidate-terminal-failure-v2.json).
The already registered job Bash PID2713415/start1099952914 had an earlier R
stat/status and later empty argv with the same exe/root/cwd/UID/SID/ctty.
The controller reads those fields sequentially; this is an incomplete sample,
not proof of an atomic process state or exact exit ordering. CLI0, fg0, both
149 stop records, bg0 and job-complete are partial evidence only. Cleanup had no
errors, shell-last/final ECHILD passed and source555/index stayed unchanged.
All 126 regular failure artifacts were hash-checked. TTOU did not run; neither
v1 nor v2 supplies candidate terminal acceptance.

Lead accepted the [v3 observer-only preparation](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v3/CANDIDATE-README.md)
boundary. Keep the original registered identity and continuously owned pidfd,
and save a last complete identity only after ordinary role/descriptor validation.
Only observation calls may label empty argv partial, requiring an already known
PID/start/open owned handle and unchanged exe/root/cwd/UIDs/PPID/PGID/SID/ctty
against that complete identity. Retain the raw sample and both prior identities.
It adds no role, descriptor, cleanup or discovery authority. New/transient-only
identity, nonempty unexpected argv, changed identity, malformed data and
permission failures remain fatal. Partial records expose no top-level state or
PGID; stopped-state acceptance explicitly rejects them. Candidate child
enumeration requires a complete owner refresh. Direct readiness/helper checks,
cleanup, genuine shell completion and full terminal/Git/state/ECHILD gates remain
strict. The handle lifetime is source-owned: this single-thread controller opens
and rereads it at registration and closes it only in final cleanup. Empty argv
proves neither exit/reap/reuse nor readiness; no extra sleep/retry is added.

The [v3 manifest](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v3/candidate-manifest.json)
SHA256 is `02016e9a93dbd6f7ffaa9b03a10035ff51ea033d64126f80c0610cf7782453c6`.
[Exact forward/inverse spans](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v3/CANDIDATE-INVERSE.json)
separate nine observation-only source spans from namespace/hash/provenance
changes and reconstruct all seven corresponding v2 files. Helper behavior is
unchanged; its only change is the private namespace. All v1/v2 preparation and
failure bytes remain guarded, along with the exact original termios proof.
The four v3 evidence/outer roots were absent at preparation. After parent
preflight, the [bounded v3 TTIN case](evidence/stage3-i2-candidate-background-ttin-acceptance-v3.json)
was accepted from its 154 intact inner artifact hashes: both149 stops, bg0, fg0,
CLI0, actual Git foreground before editor input, hook/editor/lock commit, unchanged
unrelated MM state, full termios and shell-last/final ECHILD. No partial records
occurred, so that observer path remains unexercised. The [outer capture gap](evidence/stage3-i2-candidate-ttin-capture-gap-v3.json)
retains only argv plus the reported combined tool result: stdout/stderr/status
were not separately saved. No streams were reconstructed, no empty-stderr claim
or rerun is made, and no general/early-fg/atomic observation acceptance follows.

The separate [v3 TTOU run](evidence/stage3-i2-candidate-background-ttou-failure-v3.json)
failed with intact outer captures while refreshing known launcher PID2729710/
start1100032813. Earlier stat/status described Python launcher; the later exe
was exact wrapper Bash and argv was empty. All other stable fields agreed.
The guard correctly rejected this outside v3's unchanged-exe boundary. Cleanup
had no errors and final ECHILD; source555/index remained unchanged. The watcher
initially reported a workspace SHA; the runner and corrected report confirm
actual tested core5b. These are partial observations, not TTOU acceptance.

**Proposed finite v4 observation boundary, TTOU only.** The guarded
`candidate-helper.py` launcher branch calls os.execve on the private wrapper;
its exact shebang selects 1sr Bash/-e, and its reverse-proved literal exec line
replaces it with the installed candidate ELF. Only an already registered caller
PID with last complete identity `[pinned Python, -I, private/bin/launcher]` may
therefore produce empty argv with either next executable below:

| Last complete identity | Exact later exe with empty argv | Source boundary |
| --- | --- | --- |
| Caller launcher Python | Guarded 1sr Bash interpreter | Helper os.execve of the exact wrapper; unchanged shebang |
| Same caller launcher Python | Guarded installed candidate ELF | Same wrapper's literal exec; intermediate Bash may be unsampled |

This is an explicit executable-edge check, not removal of exe validation. Keep
PID/start/open owned pidfd and all other stable identity fields exact. No other
Python/Git/helper role, new PID, nonempty unexpected argv or backward transition
from a completed candidate ELF qualifies. Preserve raw partial/prior identities
without updating role/descriptors/last complete identity, accepting stop/readiness
or adding cleanup authority. Direct checks, stopped-partial refusal and cleanup
remain unchanged; no new sleeps, retries, signals or product/helper changes.
A distinct prepared v4 must permit TTOU only and guard the accepted v3 TTIN
receipt, manifest, status and complete artifact inventory in their existing roots,
including the capture-gap receipt. It must not fabricate/copy a v4 TTIN predecessor
or recapture it. Parent source/guard/AST disposition still precedes execution.
Architect performs only static preparation and docs checks.

The distinct [v4 packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v4/CANDIDATE-README.md)
is now prepared, unexecuted. Its manifest SHA256 is
`95295676f0283101d4b5ba9903a3e1cca122047e2cdfa62950e6a7e10bc31ace`.
[Forward/inverse spans](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v4/CANDIDATE-INVERSE.json)
reconstruct six corresponding v3 files, separate the six controller edits from
namespace changes and retain the installed wrapper inverse. All 64 guards and
756 provenance records hash-match, including the accepted v3 TTIN and failed v3
TTOU records. Only the [literal TTOU argv](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v4/CANDIDATE-RUN-COMMANDS.json)
exists; both v4 TTOU inner/outer roots were absent at preparation. Parent source,
guard, AST/syntax and execution disposition remain required. No study program,
syntax checker or candidate was executed by the architect.

After complete parent v4 preflight, the one [v4 TTOU run](evidence/stage3-i2-candidate-background-ttou-failure-v4.json)
failed at initial-background-stop on a different finite exec edge: fully registered
Python git-shim PID2744988/start1100114054 had empty argv and the exact real-Git
exe. All prior stable fields agreed; the v4 caller-only rule correctly refused.
The helper records git-exec before its literal os.execve of the pinned Git in
that same PID. This supports an exec-transition explanation, not precise kernel
read ordering or a product defect. All 119 regular hashes and eight symlink
records match; cleanup/errors-empty/final ECHILD and source555/index are retained.
Zero accepted partial samples occurred; there is no TTOU acceptance.

**Proposed v5 extension, observation only:** add only last-complete
`[pinned Python, -I, private/bin/git, commit, -e, -m, exact message, flake.lock]`
to exact guarded real-Git exe with empty argv. Require the same registered
PID/start/open pidfd and every prior stable field, Git PGID equal to its PID,
direct parent equal to the registered candidate with a complete exact ELF role,
and the one matching complete git-exec log with the same child/parent identities,
literal argv and private cwd. This is not a generic Python/Git transition or a
new live role. The raw partial keeps its prior identities, never refreshes role
or descriptors and cannot satisfy stop/readiness or expand cleanup authority.
All v4 caller edges, direct checks, partial rejection at stopped gates and
cleanup stay exact. A distinct v5 is TTOU-only, guards the failed v4 and accepted
v3 TTIN/capture-gap in place, and needs parent inspection before execution.

At preparation, the distinct [v5 packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v5/CANDIDATE-README.md)
was unexecuted. Manifest SHA256 is
`d6ff0d133eedb84fcf7e681303e8ab4de576e52f9d31f8924ca115c09963ccb0`.
[Exact forward/inverse spans](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v5/CANDIDATE-INVERSE.json)
reconstruct all six corresponding v4 files; one observer span changes, with
namespace-only helper changes. All 64 guards and 885 provenance records match,
including all v4 failure bytes and the unchanged accepted v3 TTIN predecessor.
The [sole TTOU argv](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v5/CANDIDATE-RUN-COMMANDS.json)
names new exclusive inner/outer roots, both absent at preparation. Source/hash/
inverse checks by the architect were static only; parent source/AST/syntax
inspection and explicit watcher assignment were required before execution.
No application or helper mechanism
changed, and the remaining I2 acceptance gates remain open.

Parent then accepted the unchanged v5 packet's full preflight and ran TTOU once.
The [completed v5 failure](evidence/stage3-i2-candidate-background-ttou-failure-v5.json)
(SHA256 `7f47ede544f1d821d048c3cf59dbd095a10c98e9afdd5048cd9cabb9e9f087a9`)
contains intact outer streams/status, 124 regular files and eight symlinks;
all hashes/targets match. All 389 process events parse, with zero partials.
The first stop was signal22/status150, with one sampled literal-Git write(fd2).
Editor input/completion and CLI0/fg0/job-complete markers are retained. The
failure at actual-candidate-completion came from task_children's candidate-owner
role refresh receiving EACCES while statting `/proc/2757326/fd/2`. Final whole termios,
Git/index/commit validation did not run. Cleanup errors were empty, shell-last
reached actual ECHILD, and all six recorded identities were absent. Source555/
index stayed exact. This is not TTOU acceptance, product-defect attribution or
proof of precise kernel/exit ordering; all v1–v5 and accepted v3 TTIN bytes remain.

**Completion-phase boundary accepted for preparation only:** the
[lead disposition](evidence/stage3-i2-v6-completion-boundary-disposition.json)
authorizes the distinct v6 packet below, with no execution or product change.
the controller's wait_for always calls observe before its predicate (625–637),
and observe re-registers old helper-event ancestry and enumerates the live
candidate (410–446). After editor input, those objects may legitimately complete
while the sequential descriptor reads still run. Merely checking job-complete
first leaves the same false-predicate-to-observe race. An EACCES catch cannot
establish unchanged descriptor authority and is not recommended.

Use the existing editor input boundary to finish live proof **before release**:
while the fixture editor waits for its literal line, require complete, nonpartial
current roles for shell/job shell, candidate, owned Git, completed relay and
editor; retain exact identities/pidfds, descriptors, Git foreground, helper
classification and full active termios. Existing stop/writer assertions must
already have passed, and completion markers/editor-input must still be absent.
Record that final live snapshot, then send the unchanged line once. A failure
before that boundary, including permission denial, remains fatal.

Only the subsequent actual-candidate-completion wait omits live ancestry/
candidate-task/descriptor sampling. It keeps the existing PTY pump, shell pidfd
liveness check and finite watchdog, and waits for the exact private shell's
job-complete marker. The frozen command writes cli-status after waiting for the
CLI, and fg-status/job-complete only after fg returns. Validate the existing
literal marker bytes and their owned regular-file paths; a marker supplies
completion evidence, never retroactive descriptors. Then retain **all** existing
CLI/fg exit checks, full foreground/termios comparisons, real Git/index/message/
lock assertions, helper/Nix raw-event checks and normal two-phase shell-last
cleanup with final ECHILD. Direct role/readiness/discovery/cleanup code and its
fatal EACCES policy stay unchanged; no diagnostic permission exception is added.

This changes the observation phase, not product behavior or process authority.
The finite Git configuration/source proof excludes extra post-editor programs;
already registered pidfds and the accepted exact adopted-child cleanup cover
abort after release. Normal cleanup still rejects live descendants or unknown
roles. The private controller adds no new readiness shim, source hook, sleep,
retry, signal or descendant permission. It no longer collects incidental
live snapshots during normal termination; acceptance instead joins the final
pre-input role proof to explicit shell completion and unchanged state/terminal/
ECHILD gates. Parent inspection and explicit watcher assignment still precede a run.

The [prepared v6 TTOU-only packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v6/CANDIDATE-README.md)
records the complete six-role snapshot before the unchanged editor line. It
checks current identities and owned pidfds, role/parent/group, shell command-pipe
and PTY descriptors, subject descriptors, completed relay pipes/classification,
Git foreground and whole active termios. Editor-input/completion and CLI/fg/job
markers must be absent. The later wait accepts only the three exact private
regular marker files, pumps the PTY and retains shell liveness/watchdog checks.
Permission errors remain fatal; all final assertions and cleanup are unchanged.
Manifest SHA256 is `f987d70a9bc20ff3c56870c0e064b9009d43fd0302bbbe0c1574cac9f79bf7b8`.
Its [inverse map](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v6/CANDIDATE-INVERSE.json)
reconstructs six v5 files, with four owning controller spans and namespace-only
helper changes. Static checks cover 64 guards, 1022 provenance records, eight
retained symlink targets and eight inventory members. Both new roots are absent
at preparation; the [literal command](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v6/CANDIDATE-RUN-COMMANDS.json)
is TTOU-only. All v1–v5 history and the accepted v3 TTIN/capture gap stay in place.
No AST/syntax/probe or application execution was performed by the architect.
Parent subsequently accepted the [v6 preflight](evidence/stage3-i2-candidate-terminal-preflight-v6.json)
and assigned [one captured TTOU run](evidence/stage3-i2-candidate-ttou-preparation-v6.json).
The inverse map uses one-based starts and exclusive ends; parent corrected its
reader's zero-based assumption without changing the packet. The completed
[v6 failure](evidence/stage3-i2-candidate-background-ttou-failure-v6.json)
(SHA256 `40650dc2030c05ed65927b71c3285bab61f768f535d6c07e3c26a3bbe0151c0f`)
stopped at complete-live-proof-before-editor-release: editor-before-read was
present, but the editor had not been registered before the six-role proof.
wait_for observes the log before its predicate independently rereads it; the
recorded sequence supports this ordering gap, not a product defect or exact
kernel timing claim. Editor registration occurred only during later adopted-child
cleanup. No editor input/completion occurred. All 125 regular hashes and eight
symlink targets match; cleanup errors are empty and actual final ECHILD passed.
One launcher-to-Bash partial is observation-only. Source555/index/both heads stay
exact; final terminal/Git/state checks did not run.

The [lead v7 disposition](evidence/stage3-i2-v7-registration-order-disposition.json)
authorizes only one existing normal observe pass after the known editor readiness
and editor/git event extraction, before the unchanged six-role proof and input.
It registers through existing logged-role authority. No new role, exception,
sleep, retry or missing-registration relaxation is introduced. The [prepared
v7 TTOU-only packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v7/CANDIDATE-README.md)
has manifest `945c691c14a24ef685cbc39e44321600783c227ea367414bdf7dd75f663c833e`.
Its [inverse map](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v7/CANDIDATE-INVERSE.json)
reconstructs all six corresponding v6 files, with explicitly one-based starts
and exclusive ends. Removing the single observe insertion leaves namespace-only
controller changes; all 32 controller functions, final assertions and cleanup
remain text-exact. Helper/wrapper changes are namespace-only, with the installed
wrapper reverse proof retained. Static checks cover 64 guards, 1160 provenance
records, 16 retained symlink targets and eight inventory members. All v6 packet/
failure bytes and accepted v3 TTIN/capture-gap guards remain in place. The [sole
argv](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-terminal-probe-v7/CANDIDATE-RUN-COMMANDS.json)
names distinct inner/outer roots, absent at preparation. No AST/syntax/runtime
or application action was performed by the architect. Parent passed full
[v7 preflight](evidence/stage3-i2-candidate-terminal-preflight-v7.json), then accepted
the [single bounded TTOU result](evidence/stage3-i2-candidate-background-ttou-acceptance-v7.json)
(SHA256 `5470a8556430ef323039d93d35662e01bc1e5f7f4307cd4a7ae685490e6b58b7`).
All 154 linked hashes, 159 regular/eight symlink inventory entries and 412 parsed
events match. Six complete nonpartial live roles precede the single literal
input; actual helper Threads1/TTOU eligibility, Git foreground, signal22/shell
`150` and the unique sampled real-Git fd2 writer are recorded. Whole terminal
bytes match through shell exit and fixture base restoration. Commit/message/lock,
unrelated MM index/worktree state and one fake Nix match; cleanup has no errors,
shell-last reaches actual ECHILD and known identities are absent. No partial
sample occurred. Source555/both heads/index stayed exact. Parent corrected its
own string-versus-integer shell-status assertion without a studied-program rerun
or evidence change. This closes this TTOU case only; repeated foreground cycles,
inherited states, INT/TERM and editor/hook/spawn failures remain open.

**Foreground repetition gate, completed:** lead accepted the
[bounded preparation](evidence/stage3-i2-foreground-repeat-preparation-disposition-v1.json)
for one fresh installed core5b/ih0r6 invocation with exactly two VSUSP/fg cycles
before the editor's one input line. Keep the assessed3d6 sibling relay, controller1sr Bash, pinned Python/
real Git/fake Nix and wrapper inverse guards. No peer, new executable role or
signal/cleanup authority is needed for this smallest case. The enclosing job
shell remains a second caller-group member whose stopped state must be proved.

The owning comparison is the accepted original [T4](evidence/stage3-i2-original-stop-observation.json)
(manifest `012b059c5b2398aaf707799eacb68bda27e1f2781818e897f9985188aeee8067`)
and [multi-member observation](evidence/stage3-i2-original-jobgroup-observation.json)
(manifest `43900945160103de2c85d14778572e2772c2d6531b37f65c7536dafbbd08177e`).
Their 130/139 retained artifact hashes match. Both use immutable original
cc40679, copied source5m/oracle x96, Ruby pny3.4.9, Bash1sr and Gitj7 for the same
`inputs update --commit --no-changelog a`. Each observes **one** cycle: original
Ruby/Git/editor share the foreground group; the multi-member record additionally
proves the explicit EOF-pipe peer stopped and resumed with it. Their shell input
used the PTY. They supply the cycle behavior, not a paired two-cycle result or
ordinary command-entry equivalence with the command-pipe controller. Repetition
is a candidate regression of that observed contract; a new original capture is
not proposed for this bounded gate. Independent-peer candidate parity remains
unproved. Adding that peer or claiming exact two-cycle original/candidate sequence
agreement would need a separate lead disposition before preparation.

Preserve v7's finite roles and registration/partial/disappearance rules:

| Role | Required relationship and descriptors |
| --- | --- |
| Controller shell | Private SID/PGID leader; child of controller; fd0 exact command-read pipe, fd1/2 private slave |
| Job shell | Parent controller shell, PGID=self; same command-pipe/PTY descriptors; published job PID retained |
| Candidate | Exact installed ELF/argv, parent job shell, PGID=job; fd0/1/2 explicit `/dev/tty` |
| Relay | Exact installed3d6 `-p`/sibling script, direct candidate child in job group; unchanged private fd3/4 and startup/completed descriptor rules; actual Threads1/default-unblocked-uncaught **TSTP** |
| Real Git | Exact commit argv/exec/log, direct candidate child; distinct PGID=self; inherited `/dev/tty` fd0/1/2 |
| Editor | Existing exact helper/COMMIT_EDITMSG argv, Git child in Git group; same terminal descriptors; waits for the same literal line |

Use the existing parent-published background launch **only to hold the private
launcher before exec**. While it waits for launcher-release, send shell `fg %1`
and prove the unchanged registered job/caller group owns the terminal. Only then
write the existing release marker. Thus the CLI enters in the foreground, with
no new foreground subshell construction or unregistered-fork cleanup gap. The
launcher's event plus wrapper source must prove no candidate, Nix or Git action
preceded release; recheck actual caller group/foreground at that boundary. This
fixture scheduling difference is recorded, not described as a direct human launch.

After editor-before-read, run one normal observe pass and require complete live
six-role proof with Git foreground, TSTP eligibility and exact base termios;
TOSTOP stays off. Send exactly the configured VSUSP byte through the PTY.
The first `fg` returns its stop status to an owned stop-1 marker. Require literal
`148`, shell foreground and all five job/Git roles fully registered and T; partial
or unavailable samples cannot establish this state. The pinned Bash
[jobs.c wait_for](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-bash-source-provision-v1/source/bash-5.3/jobs.c:3220)
defines 128+WSTOPSIG; `148` is a source-derived assertion for the new capture,
not a previously recorded T4 status. No controller sends process/group CONT.

Send shell `fg %1` again. Before the second VSUSP, require all same identities
resumed, Git foreground, full descriptors/termios and no editor input/completion.
Repeat the stop proof as stop-2=`148`; then the final `fg` must restore the same
live proof once more. The role snapshot's TSTP selector and per-cycle output
filenames are finite probe changes, not a product protocol. Keep intermediate
stop markers separate from final CLI/fg/job-complete markers. After the second
resume, send the editor line once, then use v7's completion-only wait without
live ancestry/FD resampling. Preserve full final shell/termios/Git/index/lock/
message/hook/Nix checks and raw PID/start/argv/streams/phase records. No early-fg,
coalescing, inherited-state or cancellation conclusion follows.

Abort and normal cleanup retain the exact task/adoption boundary, finite transient
roles, registered pidfds, strict permissions and two-phase shell-last/actual
ECHILD. Keep the command writer, PTY and session leader through descendant drain;
no caller-group signal from the controller, new proc enumeration, mask repair,
helper override, unknown role or empty-sample completion. Existing fixture
watchdogs remain failure guards. The distinct [foreground v1 packet](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-foreground-probe-v1/CANDIDATE-README.md)
was prepared under manifest SHA256
`2ac1a112483f635945322089ca20c88c55c3116b7f517c1aac6359311359a8eb`;
controller SHA256 is
`f3cb19ac2eccd04dd6b6c4ba5c0819f5ef3c2bde4d4a80b351d7be39d658fc4d`.
The [six byte inverses](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-foreground-probe-v1/CANDIDATE-INVERSE.json)
use one-based starts and exclusive ends; exact owning replacements are also
recorded. Static checks retain 64 guards, 1597 provenance records and 24 symlink
targets, all original130/139 artifacts and all v1–v7 packet histories. Of 32
controller functions, 29 remain exact; only the finite TSTP helper selector,
five-role stop proof and three live snapshots change. Helper behavior changes
namespace only; installed-wrapper reversal and terminal provenance remain exact.
The sole [literal argv](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-foreground-probe-v1/CANDIDATE-RUN-COMMANDS.json)
selects `repeat`. Inner `...-candidate-foreground-evidence-v1-repeat` and outer
`...-candidate-foreground-outer-v1-repeat` were absent at preparation. After
parent preflight, one fresh watcher completed the gate. The
[accepted foreground receipt](evidence/stage3-i2-candidate-foreground-repeat-acceptance-v1.json)
(SHA256 `18800371b9ab2164d2f1962c664056e4cc37e128e8ebdc2b07a4f9d95c04580b`)
records outer0/1.9847418405115604 seconds for that invocation only. All 158 linked
hashes, 163 regular/eight symlink inventory entries and 775 events are retained.
Three complete six-role snapshots have the same PID/start identities. Entry
foreground precedes effects; both signal20/literal148/five-role-T proofs pass,
with shell fg and Git foreground before resumed input. One editor line leads to
an exact lock-only hook/editor commit, unchanged unrelated MM state, whole base
termios, six absent identities and shell-last/actual ECHILD without cleanup errors.

Two earlier **observation-only exec partials** occurred and were independently
read in full: known caller2849334/start1100555771 changed from pinned Python
launcher to the guarded1sr wrapper interpreter with empty argv; known Git-shim
2849351/start1100555796 changed from Python to literal Git with empty argv.
Both preserve the registered/last-complete identities and owned pidfds. They
supply no top-level state/PGID, role, descriptor, stop, readiness or new cleanup
authority; every acceptance snapshot is complete. Parent corrected its incidental
`file_types`/`transport` checker keys without a studied rerun or evidence change.
This accepts the finite repetition regression only, with all original comparison
limits above. The historical source555/clean-head proof belongs to this exact5b
run; active codec authoring now prevents treating it as a current whole-worktree
precondition. No I2 completion or other terminal/failure gate follows.


**Inherited-state v2 failed; both containment handoffs declined; optional-commit blocked:** the
[design disposition](evidence/stage3-i2-inherited-state-design-disposition-v1.json)
accepts the case sequence and prospective binding below. Lead accepted the
conditional
[source finding](evidence/stage3-i2-inherited-state-source-gate-v1.json) as a
material verification gate, not an observed candidate defect or mechanism change.
Select one fresh `requested-ignored` candidate case first. Hold a second,
separately approved
`requested-blocked` case until lead has dispositioned the first result. Each
uses one VSUSP/fg cycle; the accepted default foreground repetition is the
baseline, not another capture. The ignored-only packet below ran once against
the accepted committed v2 inventory and failed its Go mask prerequisite before
VSUSP or editor input. Its bytes remain frozen. Lead [accepted the Go-specific
observer correction](evidence/stage3-i2-inherited-observer-disposition-v2.json)
for distinct v2 preparation. After parent inspection, its single completed run
passed the pre-stop proof and failed the original shell-stop outcome after
VSUSP. The source-only ownership proposal below is not an implementation handoff.
Requested-blocked and new captures stay held. The table applies the accepted
observer correction; v1's all-unblocked prerequisite and both failed observations
remain recorded below.

The [accepted original v2 pair](evidence/stage3-i2-original-inherited-states-v2.json)
(manifest `a80046a75cf9ebdc0dace0ed27df2f2100766910d9ae32dfe4f442233b0abf6d`)
provides the comparison. All 271 artifact hashes were checked. In ignored, the
launcher requested TSTP-ignore and actual Ruby2256566/Git2256586/editor2256590
retained that bit, unblocked. They stayed runnable while enclosing shell/peer
stopped and controller shell reclaimed foreground; shell fg preceded editor
input and successful state/termios completion. In blocked, launcher2256633
recorded SigBlk `0x80000`, but actual Ruby/Git/editor were **unblocked** before
VSUSP; the whole original caller job stopped and resumed through fg. Requested
launcher state is therefore never the label for the effective runtime state.
The originals include a peer and share one subject group; the proposed candidate
has only the already accepted job shell as the additional caller-group member.
No independent-peer or human command-entry equivalence is claimed.

Accepted prospective setup reuses the held launcher, command-pipe interactive shell,
canonical/signals/echo-off full terminal bytes, private real Git/index/no-op hook/
editor, one finite fake Nix and blocked SSH. Only after shell fg has established
the held caller group's foreground ownership, the existing launcher would set
exactly the requested original condition immediately before exec: TSTP SIG_IGN,
or `pthread_sigmask(SIG_BLOCK,{SIGTSTP})`, respectively. Record its before/after
raw fields and exact unchanged other bits; do not clear a mask, reset a handler,
modify the Go process/helper, inject environment overrides, or repeat setup after
exec. Lead accepted this fixture initialization for ignored-only preparation;
blocked-state preparation remains held.
No new process role is needed, and every existing wrapper inverse remains exact.

Record raw `SigBlk`, `SigIgn`, `SigCgt` and `Threads` at two boundaries: each
process's first completely validated post-exec role, then the full pre-VSUSP
snapshot. Include both shells, candidate, actual literal Git, editor and
completed installed3d6 helper, plus the launcher's before/after initialization.
The Python Git shim and transient helper role cannot stand in for the completed
executables. These are observed startup states, not the instant of exec or an
atomic inheritance proof. Retain PID/start/pidfd and role identity with each row.

The Go TGID status mask describes its leader only. Use the raw status rows
already emitted by the exact candidate's authorized `task_children` reads to
classify the observed Go threads separately at both boundaries. Retain the task
IDs, owner revalidation and any unavailable rows; do not infer an unseen or
disappeared thread's state, the forking thread, or all future threads. Incomplete
state evidence cannot close the gate. No wider task scan, new observation shim
or application instrumentation is proposed. Git/editor/helper state is measured
independently, never inferred from the launcher, Go leader or other children.

Before VSUSP require complete live six-role identity/pidfd/FD/parent/group proof,
Git foreground and whole base termios, no editor input/completion or shell
completion marker. Keep source READY-before-Git plus actual completed-helper
fields; the controller neither reads private ACK bytes nor claims it recorded
the product's startup protocol. The prepared `helper_completed` separates complete
identity/FD validation from recording eligible/ineligible actual bits. It does
not accept an incomplete role or weaken descriptor checks.

| Case | Original-backed acceptance target and refusal boundary |
| --- | --- |
| requested-ignored, first | Require actual Go candidate role/task TSTP-ignore and no TSTP catch; retain each raw SigBlk for independent classification without a mask pass/fail prerequisite. Literal Git/editor still require their own ignored and unblocked state before the single VSUSP. Require default job shell T for TSTP and controller foreground while candidate/Git/editor stay runnable, matching original O. **Do not require all five job/Git roles T.** Record helper state separately without requiring eligibility or inferring an ACK. A Git stop, lost ignore, Git/editor retained block or missing caller-job stop is a finding. |
| requested-blocked, later | Prove launcher SigBlk `0x80000`, then classify the actual candidate threads/Git/editor independently. The original became unblocked, without TSTP ignore/catch, and stopped on VSUSP. Require that effective state and actual Git/caller-job stop, shell foreground and subsequent fg recovery. A retained block, mixed/incomplete state or absent stop cannot pass as preservation of the requested mask. Record helper eligibility separately. |

Require one literal148 stop marker only when the shell actually returns that
TSTP status. After the complete case-specific stopped/runnable proof, use shell
fg only; require unchanged complete roles, Git foreground and full termios before
one editor line. Then retain completion-only waiting and every exact final
CLI/fg/lock/index/message/hook/Nix/termios assertion. If the required stop or
foreground transition does not occur within the retained fixture watchdog,
preserve the complete failed observation and return through owned cleanup.
Do not continue to an editor commit after a divergent/missing stop, signal the
caller, repair masks/dispositions or relax the criterion. The finite watchdog
ends a failed private observation; it is neither a production timeout nor proof
that no future stop could occur. Controller caller-group CONT/TERM/KILL remains
forbidden.

**Accepted conditional source gate:** unchanged
[beforeStart/handoff](../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/internal/core/process_inherited_jobcontrol_linux.go:235)
puts Git in its own foreground group; [commitJobLoop](../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/internal/core/process_inherited_jobcontrol_linux.go:558)
requests a caller-group relay only after the owned Git stop event. If actual Git
and editor ignore TSTP, terminal VSUSP can produce no such event; the enclosing
caller job shell is outside the terminal's foreground group and receives neither
that signal nor a relay request. Original ignored O stops its default shell/peer
because they share the foreground group. This is a source-derived conditional
discrepancy, not an observed candidate failure or an authorized semantic change.
An ineligible helper ACK policy cannot solve a stop request that is never made.
Do not reinterpret the direct helper ineligible tests as application coverage.

Pinned Go1.26.5 [initsig](/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src/runtime/signal_unix.go:129)
skips `_SigDefault` entries; `clearSignalHandlers` resets only handlingSig entries.
[BeforeFork/AfterForkInChild](/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src/runtime/proc.go:5164)
save and restore the forking thread's mask; `minitSignalMask/blockableSig` retain
blockable inherited bits. Supplied Bash [sig.c](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-bash-source-provision-v1/source/bash-5.3/sig.c:313)
and [jobs.c](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-bash-source-provision-v1/source/bash-5.3/jobs.c:4949)
retain masks except CHLD and leave stop disposition for noninteractive shells
without job control. These source paths motivate the classification gate; they
do not establish the installed Go/Bash/Git/editor's effective states. No runtime
mask/handler repair, Main/SDK/Process change or alternative relay is proposed.

Keep the same finite task/adoption and transient cleanup-only roles, pidfd/start
rechecks, strict permissions and partial-snapshot exclusions. Retain the shell,
command writer and PTY while individually draining descendants, then shell-last
and actual final ECHILD. No caller-group CONT/TERM/KILL, arbitrary proc scan or
new observation shim. Cancellation/INT/TERM, hook/editor/spawn failures and mixed
state races remain separate gates. No new prototype/capture/role/signal authority
follows from this design.

**Accepted committed v2 binding, retained for the failed v1 observation:** use only the
historical installed package for reviewed commit
`5b4f3e1d4a9c850922be2f74a432859d30b453b2`, normal output
`/nix/store/ih0r6pqpj5r3vxz839m7bmbpc3j9kiq8-confctl-go-prototype-0.1.0`.
The [package receipt](evidence/stage3-i2-package-acceptance-v2.json) owns exact
wrapper SHA256 `a81f1bcbb966aee1251446f6b9d915939e789a1110e457f761016c4b58d93a8b`,
wrapped ELF `b98ce942fbc50f7570bcf69df21480fe4981099230c05938f6ee6111e293b543`
and installed sibling helper
`adb419c26c58d62842ea8b8b2121c6aa476395a383d88de75e48dc4b8c38bdb4`.
Keep its literal interpreter
`/nix/store/3d6jlqvsnq8p2ix98j3qkb4i6wsk3ak1-bash-interactive-5.3p9/bin/bash`,
607-byte body, existing PATH-only wrapper inverse and tool/provenance guards.
No helper override or new package is selected. This tests installed5b only,
not the newly committed isolated codec.

The source-gate receipt fixes both unchanged terminal-owner hashes. The packet
retains those plus original v2/foreground evidence and existing 116/reference/pin
guards. The [committed v2 binding](evidence/stage3-i2-inherited-complete-binding-v2.json)
explicitly supersedes the old authoring HEAD/index binding: core
`2b139db72d16a2215126424ef4728de28dbe6bfd`, companion `0c557149`.
The [committed source receipt](evidence/stage3-i3-codec-committed-source-v1.json)
owns all 601 byte/Git-mode/lstat-mode/type/symlink rows, including 47 codec-owned
and 554 protected paths, plus both literal indexes and entry hashes. The controller
checks those named bytes and the 11 companion records before private effects and
after cleanup. Parent checks current heads before launch. No source content is
excluded/reset, no historical clean555 is reused, and no codec implementation
inspection or package proof follows.

Earlier, parent accepted the [complete codec v1 preflight](evidence/stage3-i3-isolated-codec-preflight-v1.json),
601 paths including 47 codec-owned differences/554 protected paths and both
literal indexes, and assigned preparation of requested-ignored only. Architect
verified those named bytes/modes/links/indexes without inspecting codec content.
The initial private `...-stage3-i2-candidate-inherited-probe-v1` draft contained
unexecuted controller/helper text and owner-edit records only.

The [codec v1 quick failure](evidence/stage3-i3-codec-quick-failure-v1.json)
then held that binding: seven Go/harness stages passed, while RuboCop found two
verbatim `.rb` construction assets. The exact `.rb.source` renames and local
provenance adjustments are retained history. The [v2 quick acceptance](evidence/stage3-i3-codec-quick-acceptance-v2.json)
retains the seven valid stages and records the focused asset/Ruby/format checks;
[committed source and hooks](evidence/stage3-i3-codec-committed-source-v1.json) now
pass at `2b139db7`. The [completed codec final review](evidence/stage3-i3-codec-review-acceptance-v1.json)
has no findings in all four lanes; its twelve-commit history is sufficiently
consolidated and has no migrations. The completed [package](evidence/stage3-i3-codec-package-acceptance-v1.json)
and [116 comparisons](evidence/stage3-i3-codec-reference-acceptance-v1.json) are now
accepted at2b; they provide no setter or actual terminal acceptance.

**Historical ignored-only preparation, subsequently executed once by the parent:**
[packet README](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v1/CANDIDATE-README.md),
[manifest](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v1/candidate-manifest.json),
[inventory](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v1/CANDIDATE-FILES.json)
and [literal JSON argv](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v1/CANDIDATE-RUN-COMMANDS.json)
cover 11 files, 64 tool/source guards, 2061 provenance records and 32 retained links.
Manifest SHA256 is `d41354b4fc8dc6f4626da2c1d5419103528716ec7af04feb8e16681e016f6a2c`.
The exact [inverse maps](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v1/CANDIDATE-INVERSE.json)
use one-based, end-exclusive line spans: six foreground packet file inverses,
one installed-wrapper PATH inverse and three held-draft inverses. The 29 unaffected
controller functions remain exact, including role/discovery/partial/permission/
completion/cleanup. New checks bind current 601 and classify existing raw role/task
records; only the accepted ignored setup/outcome and single-cycle sequence differ.
Both new inner and outer ignored roots were absent at preparation. The architect
ran no AST, syntax or studied program. Parent preflight and one watcher capture
produced the failure below; blocked remains held. All previous artifacts,
original 271 and accepted foreground/TTIN capture limits stay exact.

**V1 mask finding and proposed classification boundary:** the [completed failure](evidence/stage3-i2-candidate-inherited-failure-v1.json)
retains all 123 regular files/eight symlinks and 404 events. Their hashes/types
were independently checked. No VSUSP or editor input was sent, so no caller stop,
relay or ignored-state outcome was observed. Cleanup reports no errors and
actual final ECHILD; the completed before/after proof retains all 601 source rows
and both raw indexes. Final commit/state/terminal acceptance did not run.

The [parent wording correction](evidence/stage3-i2-inherited-failure-wording-correction-v1.json)
confirms two distinctions from the full raw stream, preserving the initial receipt.
Zero-based event60 is the first complete installed-candidate role: PID2986897,
Threads1, SigBlk `0000000000000000`, SigIgn `0000000001081000`, SigCgt zero.
The failing `fffffffc3bba3a00` mask belongs to a subsequent live leader sample,
with TSTP still ignored; it is not that first role's mask. There are 97 task
records owned by candidate2986897: 85 ignored/unblocked, eleven ignored with
`fffffffc3bba3a00`, and one ignored with `fffffffffffbfeff`. The other four
task records (events388/392/400/401) belong to controller2986867 during cleanup,
not a pre-exec candidate. Preserve these owner distinctions and raw chronology;
these independent reads prove neither an atomic thread set nor the forking
thread, delivery choice or exact runtime call site.

Pinned [ensureSigM](/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src/runtime/signal_unix.go:1065)
locks its receiver goroutine to an OS thread and blocks nonessential signals
until enabled for os/signal. TSTP is blockable under the supplied sigtable and
`blockableSig`; [minitSignalMask](/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src/runtime/signal_unix.go:1348)
has a different per-thread initialization owner. Static application of those
flags, SIGURG preemption and the kernel-unblockable bits gives
`fffffffc3bba3a00`; the all-blockable mask is `fffffffffffbfeff`. Matching
sample values are source-consistent classifications, not proof that the leader
was the receiver or that the other thread was inside BeforeFork. Runtime main
unlocks its initial OS thread before application main; leader identity does not
identify the application goroutine. BeforeFork saves the actual calling thread's
mask, blocks signals, then AfterFork/AfterForkInChild restore that saved mask.
Leader/worker snapshots therefore cannot replace actual child-state records.
Both terminal-owner and all three pinned Go source hashes still match the five
accepted source-gate guards. No additional application source was inspected.

Lead accepted the **requested-ignored-only observer criterion amendment** for
[preparation only](evidence/stage3-i2-inherited-observer-disposition-v2.json).
The necessary Go prerequisite is observed TSTP-ignore with no
TSTP catch; requiring every Go thread also to be unblocked is not supported by
the runtime source. In the v2 packet's `inherited_state_proof` and candidate
branch of `stopped`, retain every first/live role and task record, but classify
each Go SigBlk separately without making its TSTP bit a pass/fail prerequisite.
Require the raw mask and ignored/not-caught bits in every existing sampled Go
row. Do not replace a blocked sample with another worker, wait for a different
mask, infer a process-wide mask, or whitelist only the observed hex spellings.

Keep literal Git/editor's own first/live ignored-and-unblocked checks, default
job-shell disposition, actual helper Threads1/identity/FD checks with separate
eligibility, and all strict raw-field/owner/PID/start/pidfd checks. No partial or
permission exception, observation retry, warmup, repair or new scan is proposed.
The observable criterion remains shell T/literal148 and controller foreground
while candidate/Git/editor stay runnable. Missing Git stop/caller relay remains
the accepted conditional gate: preserve failure and perform owned cleanup,
without editor input or continuing to success. Thus this changes an internal
runtime-mask prerequisite, not the required original job outcome. It does not
settle requested-blocked, signal delivery, cancellation or general parity.
Frozen v1 and all prior artifacts remain unchanged. No product/Main/helper/SDK/
process change follows; parent inspection and separate runtime approval remain.

**Historical v2 preparation, subsequently executed once by parent:** the [README](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v2/CANDIDATE-README.md),
[manifest](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v2/candidate-manifest.json),
[inventory](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v2/CANDIDATE-FILES.json)
and [ignored-only JSON argv](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v2/CANDIDATE-RUN-COMMANDS.json)
cover eleven files, 64 guards, 2198 provenance records and 40 retained symlinks.
Manifest SHA256 is `82a5e7044a350fbcdaf546e28b0640bd023a0323949bc442a011fc3e06ab85d2`.
The [exact inverses](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-candidate-inherited-probe-v2/CANDIDATE-INVERSE.json)
use explicitly one-based, end-exclusive spans for six v1-to-v2 files and the
installed-wrapper PATH proof; owner metadata has its own inverse. Four literal
predicate edits affect only `stopped` and `inherited_state_proof`; all 32 other
top-level controller functions remain byte-identical. Git/editor's original
predicate remains literal, and raw Go mask records retain their existing shape.
The helper changes only its PREP namespace; wrapper exec and sibling relay stay
exact. Both new `...-inherited-evidence-v2-requested-ignored` and
`...-inherited-outer-v2-requested-ignored` roots were absent at preparation.
All v1 preparation/failure/correction bytes are guarded, not adopted as a pass.
Static byte/mode/link/inverse checks pass, including complete601/config11 and
literal indexes. The architect ran no AST, syntax or studied runtime; parent
inspection and the completed capture below followed. Packet bytes remain frozen.

**V2 completed outcome failure and smallest ownership decision:** the [failure
receipt](evidence/stage3-i2-candidate-inherited-failure-v2.json)
(`0e78d7b326f89455d85e1c6f753f07815cec5646e04618a730949a762e0fc1ea`)
is failed original-outcome parity, not another observer-mask failure. All 125
regular/eight symlink records were hash/type checked, and all 21201 events were
streamed and parsed. Complete first/live inherited-state and six-role/FD/full
termios proof preceded exactly one terminal `1a`. The 462 subsequent phase
process samples retain six live S roles and foreground Git3072640. They are
sequential observations, not an exhaustive kernel history. The required 148
marker never arrived within the fixture watchdog; final `stop-1=137` belongs to
abort cleanup. No editor line or subsequent fg was sent. Cleanup has no errors
and actual ECHILD; complete 601/config11 and both literal indexes remain exact.
Final commit/state/terminal parity was not reached. The private helper protocol
and exact child-wait events were not instrumented, so the record proves neither
their absence nor exact kernel signal delivery.

The source explains a structural compatibility gap. Original
[GitCommit](/nix/store/687gh0mm2wkglzjadgchdnymam67jm9a-source/lib/confctl/inputs/git_commit.rb:11)
uses inherited Kernel.system; accepted original observations place Ruby, Git,
editor and the default-disposition shell/peer in one foreground job. Here
`beforeStart` hands foreground to Git's isolated group; the caller shell and
relay remain in the other group. `commitJobLoop` requests a stop relay only
after a consumed stop of the exact Git child. In the supplied Linux source,
[group signalling](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-signal-source-v1/kernel/signal.c:1425)
targets that process group, and `sig_ignored`/`prepare_signal`/`get_signal`
permit an unblocked ignored signal to be discarded without stopping its target.
This is a source model consistent with the observation, not a reconstruction of
the run. Nominal Linux6.18.34 source is hash-guarded; running-image/patch equivalence
remains unproven.

An ACK/eligibility change cannot recover a signal for which the current observer
has no event. Nor does adding a stop request alone solve resumption: Linux's
`prepare_signal(SIGCONT)` reports CLD_CONTINUED for a stopped/in-progress-stop
process, not every already-running child. Ignored Git can therefore remain
running through shell fg without the exact-child CONT event that currently
triggers handoff. The existing Bash helper only reads private requests and
signals group0; it is not a terminal-signal or caller-continuation observer.
No synthetic stop, state reset, terminal-byte interception, polling, inferred
ACK or relaxed outcome is proposed.

**Recommended target, requiring lead ownership disposition:** preserve native
terminal job membership for inherited commit: Git and its editor/hooks remain
in the saved caller job, with original descriptors and inherited signal state.
Do not hand this terminal to a separate Git group. This lets native job control
select each process's own ignore/block/default behavior and keeps default peers
in the same terminal signal recipient group. It avoids a second emulation of
stop and fg events. This is the smallest behavior-preserving topology target;
it is **not safe to implement using the current cancellation owner**.

[prepareChild/childGroup](../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/internal/core/cancellation_linux.go:49)
sets a separate PGID, records `pgid=childPID`, then signals `-pgid` with TERM and
later KILL. Merely removing Setpgid leaves that recorded PGID without a matching
child identity, so it does not preserve cancellation. Retargeting it to the
shared caller PGID would signal the caller and peers. Killing Git alone or
replacing the group operation with a sampled descendant walk does not preserve
the existing group scope: hooks/editors may fork between observations.
The necessary companion change is commit-only cancellation containment whose
membership and lifetime are independent of the shell PGID. It must prove no
caller/peer target, no lost fork/reparent window within the supported cancellation
scope, safe process identity, one reap per directly owned child and completion
of owned cleanup on cancellation and adapter failure. Define that scope against
the existing Git group; do not silently promise ownership of descendants that
would escape it. Preserve TERM/grace/KILL semantics and the existing limitation while
the executing owner is job-stopped; do not promise a new hard deadline.

That containment is the remaining consequential design choice, not an assumed
capability of the current code. A dedicated child supervisor would need a proof
covering supported Git hook/editor spawning, reparenting and supervisor failure;
production commands cannot use the fixture's finite executable allowlist as
their ownership rule. The fixture subreaper/role proof does not supply that
production proof. Kernel-backed containment would
instead need an explicit availability/delegation and deployment contract, which
this CLI currently does not establish. Neither is selected or authorized here.
The separate-foreground alternative preserves the current cancellation group,
but would require a new owner that receives terminal stop signals despite Git's
ignore, plus caller-resume notification independent of Git's stopped state. Its
dispositions, event ordering/coalescing and private protocol would be new signal
authority. It is not a smaller tweak to the current relay and is not proposed
as a ready substitute. Lead must choose the ownership expansion before another
mechanism brief, source assignment or packet; no compatibility restriction is
accepted.

The resulting application boundary, if approved, remains inherited Git commit
only: `process_inherited_linux.go` owns launch/Cancel/Wait integration and
`process_inherited_jobcontrol_linux.go` owns any retained terminal/child-event
logic; their tests own the native-group and cancellation invariants. Keep
`runInheritedCommit`, Result, `InheritedRunner`, `internal/git.Commit`, SDK,
captured Process and Main's INT/TERM owner unchanged at the caller boundary.
Do not repurpose shared `cancellation_linux.go` for other commands. Any private
supervisor/protocol, moved direct-Git Wait ownership, helper installation and
`experiments/confctl-go/package.nix`/README changes require explicit added scope
and matching installed-byte/package proof; the 607-byte relay is not silently
replaced. No public option, dependency, production pin or default change follows.

Before implementation readiness, the chosen containment needs its source proof
and exact ownership/API brief. Later focused tests must cover fork/exit/reparent,
cancel/normal-exit races, helper loss, no caller/peer signals and exact reaping.
After quick checks, intended commit and affected independent review, bounded
private PTY acceptance must retain default two-cycle behavior, ignored/default
peer behavior, native bg/TTIN and TOSTOP/TTOU, actual descriptors, foreground,
full termios, real Git partial/state outcomes and INT/TERM/failure paths. Compare
effective process states; requested-blocked remains held for lead disposition,
with no mask repair or inferred inheritance. New roles require separately
accepted observation/cleanup guards. Existing116 and codec/package acceptance
stay valid within their recorded scope; no outcome here weakens their references
or accepts I2. No new prototype, source change or runtime is authorized.

<a id="single-supervisor-source-assessment"></a>
**Selected single-supervisor source assessment: current guarantees are not met.**
Lead selected only a private single-thread supervisor outside the caller PGID,
in the same session, with Git joining the saved caller PGID before exec. This
is an assessment of that owner, not approval to replace the relay. Native job
membership remains the selected target. No second owner, cgroup, signal
emulation, process-wide subreaper or mask change is proposed here.

The [seven-file provision](evidence/stage3-i2-linux-containment-source-provision-v1.json)
and [two delegates](evidence/stage3-i2-linux-containment-delegates-provision-v1.json)
were checked against both manifest hashes, all 18 source/query records, source
0444 modes, independent Contents bytes and Git blob hashes, plus retained
provenance. They use Linux commit `18ad16ce4a6b2714583fd1e1044c6ea8e53b3519`;
running-image/patch equivalence remains unproven. The following are source
conclusions, not another candidate observation.

**Launch and signal boundary.** The supervisor would have its own PGID without
setsid, retaining the caller's session/controlling terminal. Its only initial
child would join the verified saved caller PGID before executing the literal
Git argv. [setpgid](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-containment-source-v1/kernel/sys.c:1114)
is not a new authority to move other jobs: the owning Linux function
requires the existing group in the same session and rejects the relevant
post-exec parent operation. There would be no foreground ioctl, relay stop or
automatic CONT; the shell owns fg/bg. Native terminal signalling could then
reach the default shell/peers while ignored Git/editor remain runnable.

Git must receive the same open descriptions for fd0/1/2, cwd, environment and
stdout-only editor predicate. The supervisor must not consume terminal stdin
or write its own diagnostics there. Its control/status descriptors must be
closed in Git before untrusted code, without changing the caller's descriptors.
Pinned [Go fork/exec](/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src/syscall/exec_linux.go:398)
restores the actual forking thread's mask after group setup; it supplies no
process-wide mask guarantee. Linux `copy_sighand` copies dispositions, and
`begin_new_exec`/`flush_signal_handlers` reset caught handlers while preserving
SIG_IGN. A proposed helper must fork Git from its untouched inherited signal
state; any supervisor-only event handling must not leak into that child.
No Git/caller/peer mask repair or forced default is allowed. A helper's compiled
startup is still unproved, and requested-blocked remains held. This topology
also lets terminal INT reach Main and Git together; unchanged Main ownership
does not itself prove the final context/status presentation.

**What a living sole subreaper can establish.**
[copy_process](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-containment-source-v1/kernel/fork.c:2327)
publishes parentage and inherited subreaper ancestry under tasklist_lock.
[forget_original_parent/exit_notify](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-containment-source-v1/kernel/exit.c:699)
reparent descendants and splice the child list before making the exiting parent
waitable, under that lock. Therefore a descendant forked just before a parent's
death is not lost merely because it missed a userspace sample. This supports
an inductive drain only while a surviving supervisor owns the ancestry: each
remaining descendant has a live ancestor in its direct-child set, or becomes
directly adopted as that ancestor exits. Nested subreapers do not remove the
need to terminate/reap that chain. The source has a PID-namespace boundary in
`find_new_reaper`; adoption into an unrelated namespace reaper is not covered
by this invariant. Same namespace/parentage and signal permission assumptions
must be explicit production constraints, not inferred from the private fixtures.

The [children iterator](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-containment-delegates-v1/fs/proc/array.c:718)
explicitly permits missed children during concurrent exits. Its records can
nominate direct children, never certify a complete membership snapshot. A
pidfd fixes an opened identity, not its ancestry or signal authority. A proposed
single reaper must keep SIGCHLD auto-reaping disabled and validate an opened
identity as its actual child through kernel wait ownership before signalling;
`waitid(P_PIDFD, WNOWAIT|WNOHANG|WEXITED|__WALL)` has that child check in
`kernel/exit.c:1616`. New parentage, permission or wait errors cannot be
converted into successful cleanup. No production executable allowlist replaces
this parentage proof. PID reuse after reaping cannot redirect a retained pidfd;
numeric IDs from an earlier sample alone have no such protection.

Cancellation would latch a no-new-launch state and individually terminate the
owned direct children, then process actual adoptions until drained. No negative
caller-PGID signal is permitted. Final completion requires
[P_ALL wait with WEXITED and __WALL](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-containment-source-v1/kernel/exit.c:1660)
returning ECHILD, with no future supervisor fork, no other reaper/auto-reap and
the ancestry assumptions above. WNOHANG returning no event is not ECHILD;
clone children must not be excluded by wait flags. A fork published before
its parent's fatal exit is adopted before that parent's reap; after genuine
ECHILD no member of the proved ancestry remains to fork. This establishes a
conditional completion test, not termination time or an atomic descendant list.
Uninterruptible tasks, permission loss and a failed syscall prevent a drain
claim. A still-running supervisor cannot accept an empty sampled list instead.

**Cancellation scope and behavior differ.** The current
[childGroup cancellation](../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/internal/core/cancellation_linux.go:83)
signals a separately owned Git PGID, then schedules KILL after two seconds;
Git Wait closes `done` and can end escalation first. Kernel group signalling
walks group membership under tasklist_lock. Individual parentage signals cannot
reproduce that walk or its TERM coverage using a non-atomic tree read.

| Boundary | Required explicit disposition before source authoring |
| --- | --- |
| Descendant leaves Git's old PGID/session | Current group cancellation excludes it. Subreaper ancestry can retain it and kill it. Owning all such descendants is an authority expansion. Filtering a sampled PGID before pidfd-send is not an atomic membership test. |
| TERM/grace/KILL | A descendant still behind a living parent may receive no TERM before later adoption. Granting it a new grace period, or immediately using KILL after a global deadline, is a policy choice; neither is exact group fanout parity. A tree walk cannot silently supply the missing guarantee. |
| Normal Git exit with background children | Current Git Wait returns without draining them. Waiting for ECHILD can hang; killing them changes normal behavior. Preserving ordinary return means explicitly releasing remaining descendants when the supervisor exits, with no drained claim. |
| Cancellation races with Git exit | A cancel accepted before the terminal result would need an explicit priority rule and drain policy, even if Git has exited. Current escalation may finish with Git. Context priority at the public caller remains unchanged. |
| Caller is job-stopped | It cannot send a new request until it runs. An already accepted request could progress in the outside-job supervisor, unlike an in-process timer while the caller is stopped. Neither path gives a hard deadline. |

**Supervisor death defeats containment.** If the supervisor
dies with living children, `find_new_reaper` chooses another surviving ancestor
subreaper or namespace init. Unchanged Go is not that owner. It cannot wait for
or discover every such descendant through the dead supervisor. A previously
opened Git pidfd cannot identify grandchildren born later. Private FD EOF or
helper exit can report failure; they cannot keep the dead owner's adoption
authority. Go can remain healthy throughout this failure: its former direct Git
group cancellation would still have a target, but the new shared group cannot
be killed without hitting caller/peers. This is an additional owner-loss boundary,
not a claim that the existing Go process survives its own fatal failure.
[fork clears pdeath_signal](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-containment-source-v1/kernel/fork.c:2267),
and secure exec can clear it too. Setting it on Git would affect Git alone,
not install a recursively inherited cleanup mechanism. SIGKILL/crash cannot
run a final protocol handler. Even a finite successful helper-loss fixture
would not disprove this source counterexample.

Caller death while the supervisor lives is a different case: EOF could request
the conditional drain if Go was the only control writer and every child copy
was closed. Unintended inherited writers defeat that detection. A broken status
reader must not make the supervisor exit before its selected cleanup policy;
truncated/malformed protocol, spawn/exec errors and permission failure remain
adapter errors. Abrupt supervisor loss must be reported with cleanup unknown,
never a fabricated ECHILD. Accepting that failure contract has not been approved.

There is also an unavoidable parentage effect while the supervisor lives.
[will_become_orphaned_pgrp](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-containment-source-v1/kernel/exit.c:351)
uses a parent outside the group in the same session to keep the group from being
orphaned. This supervisor is exactly such a parent for Git. It can change native
orphan-job HUP/CONT and terminal-stop behavior when the original shell/caller
parent connection dies. Membership alone therefore does not establish full
native job-control equivalence. Parent-loss/long-lived-child behavior needs an
intentional contract and proof; no change is accepted here.

**Owner/API/package consequence and recommendation.** Go would own one Cmd.Wait
for the supervisor; the supervisor would own Git's one consuming wait and each
adopted-child reap. The old Go exact-Git waitid observer cannot remain another
reaper. Private status must distinguish actual Git exec errno, raw exit/signal
status, supervisor failure and drain versus intentional release. Ordinary Git
failures retain `git commit failed`; supervisor/protocol failures retain the
typed adapter diagnostic, and context priority remains exact. Public
RunInheritedCommit/Result/InheritedRunner/Commit, Main, SDK and captured Process
stay unchanged, but direct Git parent/Wait ownership and helper protocol do not.

No supplied tool implements this proposed owner. The 607-byte Bash relay has
no subreaper/pidfd/wait protocol; ordinary Go runtime starts other threads before
main, so LockOSThread is not a single-thread supervisor proof. The opt-in package
currently installs Go binaries and the Bash relay. No compiled-helper language,
compiler/libc/header/syscall wrapper or new runtime dependency is selected or
proven by those package records. Such a choice would need exact source/build/
installed-byte provenance and explicit private-helper/package/test scope. The
current relay and both installed package proofs remain historical and unchanged.

**Do not approve an implementation handoff for this owner under the current
guarantees.** The concrete next lead disposition is whether the contract may
change to ancestry-wide cancellation with a specified grace policy, explicit
normal-exit release, and cleanup conditional on a surviving supervisor, also
accepting the new orphan-parent edge. These are substantive compatibility and
failure-policy decisions, not facts established by the source assessment.
Without those decisions the selected single supervisor cannot meet the stated
guarantees; no additional prototype can establish the missing universal property.
If they were accepted later, focused fork/reparent/clone/reuse, EOF/helper-loss,
normal-background-child and cancellation-race tests plus the retained original
terminal/state gates would still be required after quick checks, intended commit
and affected independent review. No test, helper, protocol or toolchain authoring
is authorized now. Requested-blocked, code and captures remain held; all116,
codec/source/package acceptances and frozen packets retain their exact scope.

<a id="cgroup-v2-containment-assessment"></a>
**Cgroup-v2 source/availability assessment: no implementation handoff under the
unchanged contract.** Lead accepted the preceding supervisor conclusions and
rejected its implicit authority, grace, normal-exit, owner-loss and orphan-parent
changes. The sole next assessment is kernel membership with Go retaining direct
Git parent/Wait ownership and Git inheriting the caller job PGID. Atomic placement
and a kernel SIGKILL operation are supported by the supplied source. TERM scope,
migration authority, surviving-hook lifetime and deployment support remain
unresolved compatibility decisions. Lead's [completed disposition](evidence/stage3-i2-containment-assessment-disposition-v1.json)
accepts these source conclusions and declines implementation under retained
compatibility/cancellation/deployment guarantees. No supervisor, cgroup/platform
requirement or changed TERM/grace/scope/background-child/death-cleanup policy is
accepted. I2 native optional-commit remains blocked/unaccepted; requested-blocked,
code and captures stay held. No further mechanism search, provision or probe is
assigned. The source assessment below remains retained rationale.

The [six-file provision](evidence/stage3-i2-linux-cgroup-source-provision-v1.json)
was verified against manifest SHA256
`6002c7ba31a9287b60dd2b2c7f4be3291b8798db6a002e86e9231bccfd494c9f`,
all twelve source/query hashes, source0444 modes, Contents/base64 and Git blob
identities. Its Linux commit is `18ad16ce4a6b2714583fd1e1044c6ea8e53b3519`,
with the preceding nine containment sources retained. These are source facts;
nominal Linux6.18.34 is not running-image/patch or deployment equivalence.

**Spawn and native job ownership.** Pinned Go1.26.5
[SysProcAttr and fork/exec](/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src/syscall/exec_linux.go:315)
select clone3 and `CLONE_INTO_CGROUP` when `UseCgroupFD` is true; `CgroupFD`
names an already opened cgroup directory. Failure returns without an ordinary
clone fallback. Linux [cgroup_css_set_fork/cgroup_can_fork](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-cgroup-source-v1/kernel/cgroup/cgroup.c:6685)
validate a live v2 destination, target/common-ancestor write authority, namespace
reachability and destination topology before child publication.
[copy_process](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-containment-source-v1/kernel/fork.c:2284)
reserves the placement before publishing the child and calls `cgroup_post_fork`
before `wake_up_new_task`. This closes the ordinary spawn-then-move window:
the child cannot execute Git, its hooks or a userspace fork outside the selected
cgroup first. Subsequent ordinary forks inherit the parent's membership; exec,
reparenting and a PGID/session change do not themselves move it.

With Setpgid/Foreground/Setsid disabled and CLONE_PARENT absent, Git inherits caller PGID,
session, controlling terminal and the same fd0/1/2 open descriptions. Go remains
its parent, with one exit-consuming Cmd.Wait and ordinary status/errno ownership.
There is no outside-group parent edge or helper-owned Git wait. Native shell
fg/bg and terminal signals supply job control; the current relay/handoff loop
would need a separately accepted replacement, not remain a second signal owner.
Cgroup placement does not change Go's actual forking-thread mask restoration or
exec's ignored/caught disposition rules. It cannot certify requested-blocked
parity or justify repairing masks. Main INT/TERM/context priority, stdout-only
editor selection, literal argv/streams and partial lock writes remain required.

**What kernel containment can and cannot prove.**
[cgroup_kill_write/cgroup_kill](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-cgroup-source-v1/kernel/cgroup/cgroup.c:4190)
accept only value1, reject threaded targets and send SIGKILL through the live
subtree. The cgroup mutex excludes concurrent migration during that operation;
per-cgroup `kill_seq` and `cgroup_post_fork` cover forks spanning the kill walk.
This is stronger than sampling PIDs then killing them. It does not permanently
seal admission: a process moved out before the operation is outside its scope,
and a later permitted migration/atomic spawn is not rejected merely because an
earlier kill completed. A successful write proves neither exit completion nor
reaping, and supplies no TERM or CONT operation.

An exclusive invocation cgroup would initially contain only Git; Go, its shell
and peers must remain outside. The owner must never move them into it or signal
their PGID. Exclusivity also needs an admission/migration contract. The
[permission checks](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-cgroup-source-v1/kernel/cgroup/cgroup.c:5301)
allow migration with destination/common-ancestor access. A hook with the same
credentials and visible writable delegation can move itself out, or admit another
process. A unique directory and retained FD do not revoke that authority. Privileged
external managers can also move members or remove an empty directory. A cgroup
namespace changes reachability only under its precise permission/delegation rules;
it is not an implicit sandbox. No new namespace, credential, mount or service
boundary is selected here. Production cannot substitute fixture executable lists
for an explicit trusted-admission/no-escape assumption or a separately accepted
enforcement boundary.

The kernel membership remains when an intermediary exits or loses a control FD;
there is no sole userspace supervisor whose death loses that membership. However,
membership is not a death-triggered kill/reaper. If Go itself dies before writing
kill, tasks and the cgroup can remain. Closing its last application FD does not
automatically kill members or remove the directory. External recovery would need
accepted ownership/provenance and deployment policy; no resident helper or host
manager is introduced by this proposal.

**Completion and normal-exit lifetime.** The kernel's recursive
[populated accounting](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-cgroup-source-v1/kernel/cgroup/cgroup.c:827)
is useful notification, not an atomic userspace membership snapshot.
`cgroup_events_show` uses `cgroup_is_populated`, whose header explicitly calls an
unsynchronized result a hint. A zero read cannot prove closed future admission,
termination of escaped processes, or zombie reaping. The stronger removal
boundary is [cgroup_destroy_locked](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-cgroup-source-v1/kernel/cgroup/cgroup.c:6161):
under the cgroup mutex it rejects populated/live-child cgroups, marks the object
dead and disables future admission. Successful removal of the exact owned object,
after closing launches and resolving any owned child cgroups, certifies that
object's removal; it does not certify all historical descendants are dead.
Retained directory identity must not be replaced by a reused pathname.

Go still reaps only its direct Git child. Cgroup membership grants no parentage
or wait rights over grandchildren; their actual parents/reapers remain owners.
The kernel permits removing a cgroup containing only zombies. Neither a global
ECHILD check in production nor a claim that every hook was reaped is valid here.
The private controller's existing shell-last/ECHILD proof remains a separate
fixture obligation.

Normal Git exit can leave background hook processes. Waiting for population0
changes prompt return and may never finish; killing them changes normal behavior;
moving them out changes accounting and abandons containment. Returning promptly
while leaving the populated directory requires an explicit retained-resource
owner, eventual removal/recovery and rollback policy. No automatic release agent
or bounded lifetime follows from this v2 interface. This policy cannot be hidden
in Cmd.Wait or treated as routine temporary-directory cleanup.

**Required cancellation decisions.** Current commit cancellation sends TERM to
the separately owned Git PGID, schedules KILL after two seconds and cancels that
escalation when Git Wait finishes. Sharing the caller PGID forbids reusing either
group signal. Cgroup kill cannot preserve that contract by itself:

| Boundary | Decision still required; no implicit acceptance |
| --- | --- |
| TERM recipients/grace | There is no cgroup TERM equivalent. Enumerated pidfd sends are non-atomic, can miss a concurrent fork and do not atomically test current membership. TERM only to Git is narrower; immediate subtree KILL removes grace. None is the current group operation. |
| Descendants leaving the old Git PGID | They remain in a cgroup and can be killed, even in a new session/PID namespace. This broadens the old PGID scope; filtering a sampled PGID does not restore an atomic intersection. Cgroup migration can instead escape unless prevented by the accepted environment. |
| Cancellation versus Git exit | Continuing to kill surviving members after Git exit changes the current finish boundary; stopping escalation then can leave them alive. A commit-only ordering and error policy must be chosen explicitly. |
| Caller is stopped or dies | An in-process timer/request cannot progress while Go is stopped; a kill already submitted has kernel effect, but not a hard completion deadline. Go death leaves no automatic issuer or directory collector. |
| Permission/admission changes | Access loss, an unexpected member, target removal or identity replacement must remain an adapter/containment failure, not success or a fallback caller-group kill. |

**Availability, package and rollback boundary.** This needs a Linux kernel built
with cgroups, a mounted v2 hierarchy, working clone3 with `CLONE_INTO_CGROUP`,
an accessible non-root domain target with usable `cgroup.kill`, and delegated
creation/placement/kill/events/removal authority. Seccomp/LSM/container policies,
namespace reachability, controller topology and ancestor limits can still refuse
creation or clone3. No resource controller must be enabled merely for membership;
no setting or parent process may be rearranged automatically. Exact minimum
release/backport support is not established by one supplied source revision;
uname alone cannot replace those facility and permission requirements.

The authorized host observation read only `/proc/self/cgroup`, mountinfo and
metadata/access along the resolved own path. The v2 mount is `/sys/fs/cgroup`,
root `/`, rw with `nsdelegate`. Our path is
`/sys/fs/cgroup/user.slice/user-1000.slice/user@1000.service/app.slice/app-workspace\x2dcodex.slice/workspace-codex@vpsfree-cz.service`.
Own-directory mode0755/uid1000/gid100 and effective write/search, own
`cgroup.procs`/threads/subtree_control/type0644 writable, `cgroup.kill`0200
writable and events0444 readable were observed. Ancestors through the user
service are accessible; root/user slices are not writable by this process.
The first metadata parser assertion was an observation-script assumption and
was corrected before this bounded metadata read; it was not a facility probe.
No member lists, control contents, unrelated paths, service configuration,
creation, clone, migration or kill were inspected/exercised. This establishes
only this process's visible metadata, not exclusive delegation or launch success.

The [current opt-in package](../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/experiments/confctl-go/package.nix)
packages Go binaries, Git/OpenSSH/Nix and the Bash relay, not host delegation.
The pinned standard library already exposes the spawn fields; no new compiled
helper, runtime library or language is necessary for that path. Conditional
code owners would be the commit-only inherited adapter/job-control files, a
private `internal/core/commit_cgroup_linux.go` owner and focused tests, plus the
owning README/package relay-install reconciliation. Public
RunInheritedCommit/Result/InheritedRunner/Commit, Main, SDK and captured Process
remain unchanged. No code or removal of the installed relay is authorized.
Ordinary Git spawn/exit/signal failures retain their existing presentation;
cgroup ownership/setup/cleanup failures need the existing typed adapter-error
route, with context priority retained, rather than string-based classification.

A required delegated root would be a new operator/platform contract, with its
configuration owner and supported launch environments still unassigned. No root
service, host delegation or production/configuration-pin edit is accepted. A
missing prerequisite would have to refuse before Git launch without an uncontained
fallback; a lock already changed by the inputs operation remains changed. This
would make optional `--commit` fail on otherwise supported hosts. Neither that
restriction nor a weaker fallback is approved. Rollback can retain ordinary
lock/commit formats, but cannot discard or recursively remove outstanding cgroups
with surviving processes; old binaries do not acquire a new cleanup obligation
automatically.

**Disposition to lead.** Atomic placement and native direct-parent topology are
feasible source mechanisms. A supported production contract is not established:
TERM/grace, scope/admission, normal-exit/owner-loss resource lifetime and platform
availability need explicit decisions before implementation. No missing kernfs
delegate changes this present conclusion, so no broader source provision or
experiment is requested. If those decisions are later accepted, separate bounded
tests must prove spawn refusal before Git effects, fork/migration/cancel/exit
races, target identity/removal, exact direct Wait/status, native ignored/default
job behavior and background hooks under the chosen deployment contract. Quick
checks, committed affected review and separately authorized private integration
still precede acceptance. Requested-blocked/code/captures remain held; source2b,
config0c, package116, both inherited packets and prior observations stay exact.

Lead accepted the literal-helper-startup cleanup-only role: exact direct Go
parent, PID/start/UID/SID/PPID/caller group/root/ctty, installed Bash/-p/helper
bytes and independent fd3 request-read/fd4 reply-write pipes remain mandatory.
Before READY, fd0 may only be `/dev/null`, that request pipe or this helper's
own `/proc/PID/status` opened read-only. No classification or startup success
follows from that role. After actual owned Git exists, refresh the completed
helper using the stricter fd0 rule, Threads1 and raw masks. The observer never
consumes helper protocol bytes. Known pre-exec roles authorize individual
cleanup only, and every completed role is revalidated before acceptance.

The controller retains the command pipe and private shell through descendant
drain, including the initial fork-before-observation window: parent Bash's
published job PID is validated before any singleton-shell conclusion. Exact
local Git configuration values, environment, hooks and absent merge/rerere/
attribute/submodule state guard the finite source branches above. Unknown live
roles, missing identity proof or premature session-leader loss fail cleanup.
Only after the shell waits on its empty command pipe does shell-last termination
and actual final ECHILD complete the drain. The source packet awaits parent
inspection/AST/guard acceptance and a separately authorized watcher; it proves
neither universal abort cleanup nor candidate terminal agreement. Remaining
real-Git/editor/cancellation gates are unchanged.

Focused quick tests exercise the actual adapter/helper subprocess boundary:
ABI offsets and unexpected events; peek/consume→empty/CONT/exit races and one
Git Wait; stop-event/ACK association and repeated stop; real default/ignored/
blocked helper startup plus malformed/duplicate/missing records; invalid,
truncated, duplicate or wrong ACK, EOF, helper spawn/exit/kill failure and
cancellation while waiting. Use injected raw-wait/terminal operations for
otherwise nondeterministic races, plus real finite subprocess checks so tests
are not only mocks. Assert one helper reap, closed pipes and no leaked owned
children. Cover foreground/background entry, association changes, no-steal,
conditional restore, Start failure and unchanged inherited descriptors. Pure
parsers may use supplied masks; real launch tests must record actual helper
state rather than infer it from the parent or repair it. Fixture watchdogs remain
test-only guards, never product deadlines.

Add focused `internal/git` tests for direct, wrapped and joined marked errors,
unchanged ordinary spawn/nonzero/signal failures and context precedence, including
context errors joined with a marker. Assert original wrapping/join preservation
and no nil-error marker construction. Add a composed regression that runs an
actual adapter failure through `Commit` and retains its diagnostic; testing a
synthetic marker alone does not close this boundary. Later CLI/PTY acceptance
must verify the distinct adapter diagnostic and unchanged ordinary Git failure
text. Existing goldens, references, normalizers and public overrides are unchanged.

Then run the existing focused/module/race/declared-hook checks, commit the complete
intended change and obtain affected independent final review. Lead owns later
package proof of literal interpreter/helper bytes, wrapped/unwrapped resolution
and unchanged 39+77 comparisons. Before final I2 acceptance, close the existing
real-Git/PTY matrix plus the original-first initial-background TTIN/TTOU gate:
start a read-capable job with `&`, observe TTIN stop of the original caller job,
`bg` and repeated TTIN, then `fg` and successful input; separately enable TOSTOP
only in a fresh disposable terminal to observe original background-write TTOU
and restore it. Freeze observed topology/state before candidate comparison.
Candidate tests then cover multi-member stop/resume, repeat fg, earliest shell
fg, inherited states, external CONT, helper faults, cancel/reap and restoration.
No claim of narrow early-overlap/coalescing follows from a run where all members
were already T. Synthetic relay children are not Go/Git/editor parity. No final
I2 acceptance, production cutover or new reference/normalizer follows from this
brief; any source or observed mismatch returns to lead before widening scope.

**Completed original-first initial-background gates; preparation retained.**
The distinct [v2 preparation](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-original-background-probe-v2/README.prepared.md)
has [manifest](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-original-background-probe-v2/manifest.json)
SHA256 `787a8692b8bfbf59b7278acd74b2d80a43b8aa2cf181f27e0ad42fb2bf2bf12d`,
59 exact file guards and 154 provenance records. Parent inspected source,
cleanup, guards, AST and Bash syntax before separate fresh watchers. Architect
did not execute or syntax-check these programs. The two explicit commands and
exclusive evidence/outer roots remain in the prepared README and
[literal argv record](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-original-background-probe-v2/RUN-COMMANDS.json).

The accepted [TTIN](evidence/stage3-i2-original-background-ttin-acceptance-v2.json)
and [TTOU](evidence/stage3-i2-original-background-ttou-acceptance-v2.json) receipts
close only the original gates. TTIN records two shell waits149, bg0, then
CLI0/job0 with exact lock, real commit, hook/editor, unrelated index/worktree
state and complete terminal equality. TTOU records wait150 and the unique
sampled write(fd2) in actual real Git, followed by CLI0/job0 and the same state
checks; only the fixture's TOSTOP bit was restored after shell completion,
with full base equality. That writer attribution is not a candidate prediction.
Both cleanup records are empty and the five known identities per case were
unavailable afterward. Command-pipe topology limits remain; no candidate,
cancellation or general terminal parity follows.

The [retained v1 TTIN failure](evidence/stage3-i2-original-background-failure-v1.json)
reached two shell waits of 149, bg0, editor completion, CLI0/fg0 and the job-complete
marker. Registration then re-read the disappearing logged Git PID and raised
FileNotFoundError; final termios/Git/index acceptance did not complete. TTOU
never ran. V2 preserves all v1 preparation bytes and 126 linked failure artifacts.
Only the logged registration window catches FileNotFoundError/ProcessLookupError,
including pidfd-open ESRCH, retaining the exact logged PID/start and error record.
It checks that start again during registration and closes a newly opened,
unregistered pidfd before rethrowing a failure. Other errors and authorization
assertions remain fatal; disappearance means neither exit, reap nor PID reuse.
The [five-file inverse proof](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-original-background-probe-v2/INVERSE-PROOF.json)
and exact old/new spans separate these two code changes from namespace/hash
changes. Helper behavior, known-process sampling, cleanup and all acceptance
assertions remain unchanged. Failed v1 is never a completed predecessor.

The cases reuse the pinned original wrapper/Ruby/source/dependency references,
real Git, one finite fake Nix update and blocked SSH. Each wrapper has only its
PATH line replaced, with an exact inverse and unchanged two source sites.
Private HOME/cache/repository, dummy identity and disabled signing/system/global
Git config prevent operator state from entering the observation. A real local
pre-commit records execution; the editor records inherited descriptors/input.
Raw/logical index, commit/tree/message, exact lock and unrelated staged/worktree
bytes must survive as specified. This is independent of normalized references.

Each case uses a fresh interactive command-pipe Bash controlling a private PTY,
with one enclosing background job and CLI/Git/editor fd0/1/2 explicitly /dev/tty.
There is no output-producing peer, relay or candidate. This deliberately differs
from the earlier multi-member pipeline and human terminal command entry.
`ttin` requires actual editor-read TTIN, shell `bg`, repeated TTIN, then `fg`,
input and successful commit. Separate `ttou` enables fixture TOSTOP before launch,
records the first actual shell-wait stop reason and completed phase markers,
and samples syscall/executable/fd records only for exact known stopped PIDs.
A unique write/writev on fd1/2 identifies a sampled writer candidate; ambiguous,
missing or denied evidence fails the gate rather than assuming Ruby/Git/editor
ownership. Parent interprets the raw attribution before accepting that observation.

Record raw-open/request/readback and complete terminal fields at each phase.
Set the deliberate original canonical/signals/echo-off state before baseline;
compare full active state through both job and shell completion. Only after
successful shell exit may the TOSTOP case restore its recorded base, again with
complete readback. No mask/disposition repair or arbitrary terminal difference
is accepted. Signals come only from native terminal access and private shell job
operations; abort uses individual known pidfds and a private subreaper, without
process scans or caller-group cleanup. Fixed watchdogs are fixture guards.
TTIN runs first; the second case verifies its exact-manifest completed predecessor
and hashes, with parent disposition between runs. Failures retain new artifacts;
old roots/probes remain untouched. These gates do not imply candidate parity.
Quick checks, complete commit/final review, package 116 and the remaining actual
Go/Git/editor/background acceptance still follow the existing sequence.

**V6 terminal-state finding and accepted fixture initialization.**
The [completed focused failure](evidence/stage3-i2-quick-failure-v6.json) retains
exit1 at `TestInheritedCommitShellJobRepeatStopForegroundAndDescriptors:1091`.
The subject returned0 after two VSUSP/fg cycles; raw Cflag changed from191 to983231
while the other printed fields matched. Initial/pre-subject Cflag were both191,
so the new builtin readiness barrier did not resolve it. Earlier descriptor
panics are absent and `internal/git` passed; no later module/vet/race/harness/
Ruby stage ran. Both complete 555-entry source maps match byte-for-byte; all
linked completed stage captures were hash/length checked. The four permitted
owning files match those frozen records. V6 remains preserved, not accepted.

Source facts at this freeze:

- `process_inherited_jobcontrol_linux_test.go:669-692` opens/unlocks `/dev/ptmx`
  and its slave without setting terminal attributes. Lines868-982 use zeroed
  Go `syscall.Termios` storage with raw TCGETS, first before Bash, then after the
  no-job builtin barrier. Lines1050-1091 inject VSUSP, run `fg %1` twice and
  compare exact attrs after subject0/peer completion and shell foreground.
- The pinned Go linux/amd64 struct has four uint32 flags, one line byte, 32
  control bytes, three padding bytes and two uint32 speed fields. The observed
  raw buffer is a different representation/boundary from Python's libc-backed
  termios list. No field or speed-bit interpretation alone identifies a writer.
  The frozen adapter's terminal writes are TIOCSPGRP; its TCGETS is a TTY check.
  This rules out a direct TCSETS call in these two owning files, not indirect
  shell/libc/kernel effects or every possible defect in the execution path.
- Pinned patched Bash `jobs.c:2618-2685` owns saved terminal state, with
  tcgetattr/tcsetattr in its TERMIOS branch. It restores saved state after a
  stopped/signalled interactive job at3277-3280 and around foreground resume
  at3913-3940. Ordinary `read -r` does not select read.def's special character/
  silent terminal-mode branches at568-617. These are concrete source paths,
  but generated config.h and a syscall trace of this run are absent; exact
  selected libc conversion/kernel attribution remains unproved.
- The accepted original [T4](evidence/stage3-i2-original-stop-observation.json)
  and [multi-member](evidence/stage3-i2-original-jobgroup-observation.json) probes
  explicitly call tcgetattr/tcsetattr before their baseline (`probe.py:229-233`),
  enabling canonical/signals and disabling ECHO. All their retained before/
  caller-before/after lists report Cflag983231, Lflag35379 and speeds38400.
  V6 starts with raw Cflag191/Lflag35387. Thus those original successes do not
  establish equality for v6's untouched raw-PTY initialization. They remain
  accepted within their actual setup; neither baseline is silently substituted.

The [completed Bash-only control](evidence/stage3-i2-tty-control-observation-v1.json)
reproduced the transition without Go, the adapter/relay, Ruby, Git or an editor.
Its immutable [manifest](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-tty-control-probe-v1/manifest.json)
is SHA256 `56bd20d4ddee4e900765aff84112121310ddfd2e2b40a0fd379200116c4214d0`.
Parent accepted source, 27 guards, AST and Bash syntax before the one watcher run.
All 31 linked artifacts were hash/length/mode checked. Across 12 attribute
phases, raw-open, shell-ready and pre-VSUSP1 Cflag were 191; the first changed
phase was `stopped-shell-foreground-1`, Cflag 983231, retained thereafter.
Other decoded fields matched and master/slave raw bytes matched at each phase.
Both reads and stop/fg cycles completed, direct job and shell returned 0, all four
known identities were absent and cleanup reported no errors. All 555 source
rows remained equal and the index empty. The control's reduced topology and
cleared environment limit the conclusion: this transition occurs without the
product. It does not identify the exact libc/kernel writer or establish Go parity.
All v5/v6 failures and control preparation/result bytes remain retained.

**Accepted correction, source edit assigned:** lead's
[disposition](evidence/stage3-i2-v7-fixture-disposition.json) assigns implementer0
only initialization/diagnostics for
`TestInheritedCommitShellJobRepeatStopForegroundAndDescriptors` in
`internal/core/process_inherited_jobcontrol_linux_test.go`.
Keep shared `openCommitTestPTY` and all adapter/helper code unchanged. The test
will exercise an explicitly configured private terminal, as the original probes
do, rather than require an untouched PTY to survive Bash's first stopped job.

1. Preserve the zero-initialized raw TCGETS snapshot immediately after opening
   the PTY as `rawOpen`, before any terminal setup or child launch.
2. Copy that complete struct to `requested`. Set `requested.Cflag = 983231`,
   the explicit Cflag recorded in all six original before/caller-before/after
   snapshots, and set `requested.Lflag = (rawOpen.Lflag | ISIG | ICANON) &^ ECHO`.
   Preserve every other field and control byte. This deliberately selects the
   recorded canonical/signals/echo-off fixture mode before observation. It is
   not a claim about the meaning of changed speed bits or their runtime writer.
   In the recorded environment Lflag is 35379. Do not copy Python's separate
   speed-list values 38400 into Go's raw `Ispeed`/`Ospeed` fields; those are
   different interfaces. Keep the numeric fixture value and provenance together
   in a short test comment; no new terminal library or interpreter is needed.
3. Apply exactly one raw TCSETS to the private slave before Bash starts. Read
   TCGETS into a separate zero-initialized struct and require the **complete
   struct** to equal `requested`. Fail setup on ioctl error or any mismatch;
   do not retry, change expectations, or launch the subject after failure.
4. Retain the no-job builtin shell-ready barrier. Require the complete
   pre-subject snapshot to equal that configured pre-shell readback. Preserve
   the existing complete pre-subject/after-subject equality assertion after
   both VSUSP/fg cycles. Baselines must not silently move after Bash changes
   a field. Retain `rawOpen`, `requested`, configured-before-shell,
   before-subject, after-subject and failure-observed snapshots in diagnostics.
5. Keep every inherited-FD, group, stop, foreground, input, status, no-steal and
   known-child reap assertion. Echo-off changes the initial fixture mode only;
   input consumption remains proven by the existing exact input-file checks.
   No TCSETS is allowed after Bash launch or during cleanup. There is no warm-up
   job, field masking, subset comparison, product repair or reference change.

The original observations justify this chosen fixture state, and the control
justifies removing untouched-PTY initialization as the regression's premise.
Whether the assigned raw setup/readback and complete candidate regression pass
remains unverified. An unexpected readback or later difference stops acceptance;
it does not authorize another seed, normalization or adapter change. Exact libc
conversion attribution is unnecessary for this fixture-only correction and remains
unknown; investigating it would require separately supplied owning sources.

Implementer0 is assigned this single-test delta and a distinct v7 source freeze.
Lead checks its exact scope and preserved assertions before the focused test and intended remaining quick suite. Complete commit and independent
final review still precede package 116 comparisons and bounded real-Git/PTY,
initial-background, TTIN/TTOU, cancellation and restoration acceptance. No new
runtime control or application execution is authorized by this documentation.

**Withdrawn interception sequence, retained rationale:**

Lead permitted assessment of a fresh, active-signal-only Notify/Stop channel,
but the Notify→group relay→Stop→self-tgkill sequence is withdrawn: the group
shell and peer can stop first, making `fg` available while Go is intercepted.
A later synthetic self-stop then occurs after that legitimate resume.
Channel quiescence does not repair this ordering.

There is also a pinned Go source obstacle. `initsig` skips `_SigDefault`, but
`sigenable` installs the Go handler. `sigInstallGoHandler` returns true for
these job-control signals in an ordinary executable, so `sigdisable` does
not restore `fwdSig` when Stop removes the last listener. After `wanted` is
cleared, `sighandler` returns along the non-Kill/non-Throw path. Therefore
Stop's documented channel quiescence is not proof of restored native SIG_DFL;
subsequent Tgkill cannot be assumed to suspend. Notify's receiver-thread
mask handling also does not unblock a locked calling thread's inherited mask.
No raw sigaction, Reset/Ignore, AllThreadsSyscall mask rewrite, SIGCONT
acknowledgement or SIGSTOP substitution is approved to work around this.

Source basis: declared [Go1.26.5 source](/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src)
`os/exec/exec.go:922-931`, `os/exec_unix.go:66-67` and
`os/pidfd_linux.go:108-110` explain the exit-only Wait gap;
`syscall/exec_unix.go:220-245` owns failed-start reaping;
`syscall/exec_linux.go:393-418`, `internal/syscall/unix/{waitid,siginfo}_linux.go`
and `os/signal/doc.go:41-43` ground the proposed boundary. Installed
[Linux wait(2)](/nix/store/bf85kcgfb9mwnhwfvkdwfg9sy0lvl9cp-man-pages-6.18-man/share/man/man2/wait.2.gz),
tgkill(2), raise(3), tcgetpgrp(3), and
[Linux6.16.7 UAPI](/nix/store/9a975kwlj5hyfq8y6hsapfaj5pj7g090-linux-headers-6.16.7/include/linux/wait.h)
document selected wait classes, WNOWAIT, signal targeting and terminal ownership.
These are source/manual conclusions, not a candidate execution result.

**Leader-thread assessment: insufficient ordering proof, no Main change.** Pinned
Go `runtime/proc.go:180-188,270-290,5607-5617` supports an executable `init` lock
that keeps main on the startup thread. The synchronous Main/commit path and
`syscall/zsyscall_linux_amd64.go:610-616` RawSyscall Kill would avoid a scheduler
handoff at this call. This establishes thread ownership, not exclusive signal
dequeue. Locking only at adapter entry would not even establish the leader.

The completed [Linux source manifest](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-signal-source-v1/manifest-completed.json)
records upstream stable commit `18ad16ce4a6b2714583fd1e1044c6ea8e53b3519`
(v6.18.34). All ten completed source/query byte counts and SHA256 records were
checked. Its nominal release matches the recorded host release; exact running
NixOS source/patch equivalence and runtime behavior are not established.

In that [kernel/signal.c](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-linux-signal-source-v1/kernel/signal.c),
the ordinary route does prefer an eligible current leader (`wants_signal` and
`complete_signal`, 946-1039), sets TIF_SIGPENDING (721-736), and handles pending
work before userspace in `arch/x86/entry/syscall_64.c:92-106`,
`kernel/entry/common.c:19-62` and `arch/x86/kernel/signal.c:333-341`.
However, PGID delivery queues in **shared_pending** (1056); choosing a wakeup
target does not reserve dequeue for that thread. A permitted counterexample is:

1. Another already signal-processing, unblocked Go thread dequeues the stop from
   shared_pending (618-656), marking only its own JOBCTL_STOP_DEQUEUED.
2. That thread drops siglock for the orphan-group check (2974-2982), before
   `do_signal_stop` establishes JOBCTL_STOP_PENDING on the other threads.
3. The leader acquires siglock in its return path, finds no queued stop or own
   stop-pending bit, and clears its TIF_SIGPENDING (159-182, 639, 2911-2917).
   It can return from Kill before the other thread establishes the group stop.

Go `runtime/signal_unix.go:1346-1362` preserves ordinary unblocked job-control
signals on worker threads, so the startup lock does not exclude this schedule.
This is a source counterexample to the proposed synchronization guarantee, not
an observed candidate failure. Do not add the init lock or foreground/CONT Git
on the strength of this syscall return. Preventing another thread's dequeue
would require additional signal ownership beyond the assessed invariant.

Native early-CONT semantics remain the baseline: `prepare_signal` (871-935)
removes queued stops and cancels pending group stops; `do_signal_stop` (2550-2644)
may return without sleeping after that cancellation. A return is not proof that
the process slept. An ignored signal may never queue, a blocked one can remain
pending, and orphaned groups have separate default behavior. Preserve all three
states; neither unblocking, replacing SIG_IGN nor inventing a second stop is
authorized. Tests/embedding also cannot assume executable startup-thread identity.

**Bash relay source basis and retained assessment limits.**
The [completed Bash provision](evidence/stage3-i2-bash-source-provision.json)
matches installed Bash5.3p9 output `1sr8rmx4v0v994lkbzhwc1f0qr1gxxs9` and its
literal `9kyh02xmqnbhymygqxlap5ipsxip7a9b` derivation. Manifest SHA256
`338e220cd2985b70ad5c6577eae5f71aa07bcbbf71aacf08a13218ae12d0d088`, all 21
selected source files and all 51 artifacts were independently hash/length checked.
The GNU archive, patches001..009 and exact Nix PGRP_PIPE patch are accounted for.
Generated config.h is absent; no configure/build or studied program ran.

The patched [source tree](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-bash-source-provision-v1/source/bash-5.3)
supports the following narrow path:

- A script argument, no `-i`/`-m` and privileged `-p` mode select noninteractive
  startup before signal initialization (`shell.c:532-555,1845-1859,1929-1934`).
  `-p` suppresses BASH_ENV and imported functions/SHELLOPTS/BASHOPTS
  (`shell.c:1211-1219,1960-1985`). Use a cleared helper environment with only
  `LC_ALL=C`; Git still receives its original environment and descriptors.
- `sig.c:313-329` retains inherited masks except SIGCHLD. With job control off,
  `jobs.c:4949-4965` leaves all three stop dispositions untouched. The nojobs
  alternative also leaves them untouched for a nonlogin shell (418-425).
  Neither compiled choice requires the handler/self-stop/CONT path. No trap,
  monitor mode or reset of inherited ignored signals belongs in this helper.
- `builtin kill -s TSTP 0` (and the two other literal branches) passes PID0 and
  group=false at `builtins/kill.def:186-196`, then calls native `kill(0,sig)`
  directly (`jobs.c:4024-4029`; `nojobs.c:915-925`). There is no job-table lookup,
  deferred stop handler or second synthetic signal in this path. No timeout or
  edited input is used by `read`; its mask handling concerns SIGCHLD only
  (`builtins/read.def:462-468,691-743`). The script needs no external command,
  pipeline, command substitution, child or loadable builtin.

For an actually single-threaded helper with default/unblocked disposition, the
supplied Linux return path must process its own queued stop before returning to
the next Bash command, or an intervening native CONT cancels that stop. This
avoids both the Go shared-dequeue gap and the withdrawn two-signal sequence.
An acknowledgement means that this one native boundary returned, not that a
physical stop was necessarily observed. Process-group delivery is not atomic:
early `fg` can race delivery to different peers. Do not synthesize another stop
or promise a stronger barrier than native stop/CONT cancellation/coalescing.

**Selected package and child boundary:** the two private Linux owners and
tests listed in the application brief add only
`libexec/confctl-commit-stop-relay.bash` and its installation in
`experiments/confctl-go/package.nix`. Install a literal `${pkgs.bash}/bin/bash -p`
shebang. Resolve the private sibling libexec path from the actual packaged Go
executable, not configuration, PATH or a new public environment variable. Package
proof must identify the selected interpreter and helper bytes; old installed
clients/packages remain immutable. Direct source-test helpers inject this private
path explicitly; no runtime build, download or missing-helper fallback.

Create one helper only for an adapter with verified saved own-caller-group
and same-session controlling-terminal authority, including background entry. Use `Setpgid=true,Pgid=savedCallerPGID`, no Setsid/Foreground/terminal
ioctl. Go saves the actual launching thread's mask before temporarily blocking
signals, restores it in the parent and child, and clears Go-installed handlers
in the child (`runtime/proc.go:5165-5239`, `signal_unix.go:268-273`). Ordinary
inherited ignore dispositions are not those installed handlers. This source
path explains the launch boundary; it does not certify the effective helper
state. Validate the helper's actual startup records below. No Main change,
temporary stop subscription or parent/helper mask repair is authorized.
Helper stdin is /dev/null and stdout/stderr are private diagnostic pipes, never
the CLI terminal. Git retains exactly its inherited descriptors. Private fd3
accepts only `TSTP\n`, `TTIN\n`, or `TTOU\n`, with one request outstanding;
fd4 returns `ACK TSTP\n`, `ACK TTIN\n` or `ACK TTOU\n` after the matching literal
group-zero kill succeeds. Classify the returned result from that signal's startup
bits; the token alone is not resumed-execution evidence. No PGID,
shell code or interpolated signal argument comes from the request. EOF is
shutdown, never a successful acknowledgement. Invalid/duplicate/truncated reply,
unexpected helper exit, I/O/spawn failure or kill failure is an adapter error
with lock writes retained and owned-child cleanup, not a Git success or retry.

Use one helper exit waiter, separate from the sole Git Cmd.Wait. On adapter
completion, error or cancellation, close the request/reply ends, individually
kill the still-owned helper through os.Process and finish that one reap; allow
its concurrent clean EOF exit. Explicit individual kill avoids hanging on a
stopped helper, without a new grace timer or caller-group TERM/KILL/CONT. Keep
reap/cancel ownership synchronized so no recycled PID is signalled. Git retains
its existing TERM/escalation owner. Helper cleanup never resets terminal state;
the commit adapter retains the conditional foreground-restoration rules above.

**Accepted startup classification:** before any request, Bash builtins read only
`/proc/self/status` and send its exact `SigBlk:`, `SigIgn:`, `SigCgt:` and
`Threads:` lines on fd4, followed by `READY\n`. Preserve the raw line bytes;
do not require their order. Require each once, 16 hex mask digits, numeric
Threads=1 and a complete READY boundary. Missing/duplicate/malformed records,
extra lines or a non-single-threaded helper are adapter errors with owned cleanup.
No process scan, trap or public protocol/API accompanies this private record.

For each requested signal, eligibility requires its bit to be clear in all three
masks. A default/unblocked/not-caught helper's ACK crosses the one native boundary
described above; it may mean a completed resume or kernel-coalesced early CONT.
An ignored, blocked or nondefault/caught signal is still relayed once, without
changing the inherited state. Classify its result as **ineligible** and never
derive automatic Git CONT from it. Keep observing the exact owned Git's real
CONT/exit, with cancellation taking priority. No unchanged-state assertion comes
solely from exec assumptions; preserve startup and observed process records.
The current executable has no stop listener, and this design installs none.
Arbitrary embedding or concurrent signal-state mutation is not an equivalence
claim. The v2/v3 observations below cover the stated TSTP mechanism cases only.
Lead has now accepted stop-only authority for the unchanged own caller group
with same-session ctty verification, including initial background entry; actual
background TTIN/TTOU and Go integration remain acceptance gates. The application
brief above awaits lead acceptance before implementer assignment.

**Retained assessment history: v1 transport failure, v2 observer failure, v3 completion:** the [completed failure receipt](evidence/stage3-i2-relay-assessment-failure-v1.json)
retains the single attempted `original-ignored` case. Its shell/peer stopped,
while Ruby/Git/editor retained TSTP-ignore and remained active. The editor
consumed `fg` text sent through the shared PTY instead of `probe-continue`;
the controller then expired its unlabeled foreground assertion. This was a
control-transport/diagnostic failure, not a source mismatch or completed original
acceptance. `original-blocked` and all relay cases were not run. All 109 recorded
artifact hashes and the v1 prepared files remain intact; lead verified the 107
application paths unchanged and private children reaped.

Lead accepted a separate command pipe for the **controller shell only**. The
[v2 manifest](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-relay-assessment-probe-v2/manifest.json),
[inspection brief](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-relay-assessment-probe-v2/README.prepared.md)
and [exact forward/inverse byte map](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-relay-assessment-probe-v2/changes.json)
freeze the correction. Manifest SHA256 is
`a80046a75cf9ebdc0dace0ed27df2f2100766910d9ae32dfe4f442233b0abf6d`.
The 607-byte Bash relay and all 32 tool/source guard records are unchanged.
Parent source/guard/AST/Bash syntax and inverse-byte checks passed; the 107
application hashes/index remained unchanged. Architect performed no syntax test
or execution. The original pair has now completed under this exact manifest;
the following retained command identifies its first case, not a rerun instruction:

```sh
/nix/store/jy00n3jp5xj8s40n1fbldmkcr5n7avxc-python3-3.13.15/bin/python3.13 -I \
  /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-relay-assessment-probe-v2/probe.py \
  --case original-ignored --manifest-sha256 a80046a75cf9ebdc0dace0ed27df2f2100766910d9ae32dfe4f442233b0abf6d
```

The same interactive Bash `-i` has command-pipe fd0 and PTY fd1/2 plus the same
fresh controlling terminal. Exact patched `shell.c:535-555,1728-1754` and
`jobs.c:4731-4860` support forced-interactive stdin parsing with job control from
stderr. Only launch/fg commands use the private pipe; VSUSP/editor input stays
on the PTY. CLI/Git/editor retain explicit `/dev/tty` fd0/1/2, and the peer retains
its separate EOF FIFO. This intentionally changes controller command input and
does not claim ordinary human tty-shell command-entry parity. No signal state is
repaired and no extra STOP is introduced.

The controller closes its pipe read end after fork. The forked shell dup2s that
read end to fd0, closes both original pipe descriptors and the PTY master before
exec, and cannot pass a writer to descendants. External command redirections
replace stdin without an undo copy (`execute_cmd.c:5884`, `redir.c:949-991`);
only the waiting command-group shell may retain the read end. Controller cleanup
closes its sole writer before reaping. Actual owned-shell descriptor identities
and transport-tagged input bytes are recorded. Existing assertion predicates
remain; controller/helper failures gain labels and full traceback/location
records. V2 uses fresh roots, never adopts the failed v1 root, and retains raw
failure bytes rather than treating a diagnostic failure as acceptance.

The [accepted original-pair receipt](evidence/stage3-i2-original-inherited-states-v2.json)
(SHA256 `c9075941ab61ebdd1dac60198ef1f163b5cea76c76a88df07cf51d0bcdbcb3dd`)
retains 271 hashed artifacts. `original-ignored` retained TSTP-ignore in
Ruby/Git/editor: those processes stayed runnable while the enclosing shell and
peer stopped. Command-pipe `fg` restored the job before the literal editor input.
In `original-blocked`, the launcher recorded `SigBlk=0x80000`, but actual
Ruby/Git/editor were **unblocked before VSUSP**; all caller-group members stopped
and resumed through `fg`. Do not describe the launcher mask as preserved by Ruby
or infer Go/helper signal inheritance from either case.

Both original CLI and pipeline exits were 0. The exact lock commit, unrelated
staged/unstaged `MM` changes and terminal attributes were preserved. All twelve
recorded PID/start identities were absent after cleanup. The command-pipe shell
and unchanged subject `/dev/tty` descriptors were observed; ordinary human tty
command entry remains outside this probe. These are original observations only.
Actual relay startup classification and every candidate gate remain required;
no aggregate duration or performance conclusion is accepted.

The [completed v2 mechanism receipt](evidence/stage3-i2-relay-assessment-partial-v2.json)
(SHA256 `ff1aa32ee0f5a4cdce4787604b27922af88ddc9ebcd16cced6891acdd24167db`)
retains 102 artifacts. Default and first-prompt-fg cases completed with exit 0,
unchanged termios, an actual single-thread/default/unblocked TSTP helper, ACK
before owned-child foreground/CONT, and one continued event, exit and reap.
At **both** fg-dispatch samples all recorded job members were already T;
no narrow early-fg overlap or kernel coalescing was demonstrated.

V2 ignored reported the TSTP-ignore bit `0x80000`, acknowledged ineligible while
the child remained T, and sent no automatic CONT. External exact pidfd CONT
preceded raw child exit/reap 0. The controller then failed on an exiting known
`/proc/PID/stat` with `ProcessLookupError` (`proc:84`, `observe:200`, called from
`receive_until` at the subject-exit wait). This is an observer failure, not a
completed ignored case. Blocked never ran. All 18 recorded PID/start identities
were absent afterward; parent verified all 107 application hashes/index unchanged.
V2 preparation, completed records and failure roots remain byte-exact.

**V3 preparation, later checked and executed by parent/watchers:** the
[v3 manifest](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-relay-assessment-probe-v3/manifest.json),
[inspection brief](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-relay-assessment-probe-v3/README.prepared.md)
and [exact forward/inverse byte map](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-relay-assessment-probe-v3/changes.json)
freeze one observer correction: catch `ProcessLookupError` alongside
`FileNotFoundError` only in the existing known live-record loop. Record the
unavailable PID/start/error without inferring exit, reaping or PID reuse; retain
pidfds and the successful-read identity comparison. Permission errors, arbitrary
OS errors, malformed records and authorization assertions still fail. Helper
logic differs only by its prepared-directory literal; relay bytes, pipes,
classification, assertions, diagnostics, watchdog and cleanup are unchanged.

Lead explicitly selected four completed v2 cases as immutable predecessors:
`original-ignored`, `original-blocked`, `relay-default`, `relay-early-fg`.
V3 validates their literal owner/root, both parent receipt hashes and completed
stages, exact v2 manifest/status/case, and 64 declared raw-file hashes against
the receipts. It reads them in place, never adopts or rewrites them. Failed v2
ignored is not a predecessor. V3 permits **only** fresh `relay-ignored`, then
`relay-blocked`; the latter also requires completed v3 ignored with the same
v3 manifest. No original/default/first-prompt recapture or failed-root retry.
Historical prepared command (completed by the watcher; do not rerun its root):

```sh
/nix/store/jy00n3jp5xj8s40n1fbldmkcr5n7avxc-python3-3.13.15/bin/python3.13 -I \
  /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-relay-assessment-probe-v3/probe.py \
  --case relay-ignored --manifest-sha256 7328e4059b899384dd6492fa7f184ce6ba6e609f17351026ad84ad8a91a394b7
```

The two exclusive roots are
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-relay-assessment-evidence-v3-relay-{ignored,blocked}`.
Both were absent at preparation. Parent subsequently accepted the exact five-file
inverses, 32 guards, nine provenance hashes, 64 retained records, 373 predecessor
receipt artifacts and AST/Bash syntax checks. The
[v3 mechanism receipt](evidence/stage3-i2-relay-assessment-acceptance-v3.json)
(SHA256 `c307b98b854e388d2f6d8a405346cac59ed63028c1a3aa35413ca83d7fd4b4e2`)
records both fresh ignored/blocked cases exiting 0. All 73 linked artifact hashes
and lengths were checked. Each actual helper had Threads=1 and the respective
TSTP ignored/blocked bit, hence an ineligible ACK while the child stayed T. No
automatic CONT occurred; exact external child-pidfd CONT led to continued, exit0
and reap0, with termios preserved. All twelve recorded PID/start identities were
absent afterward. All 107 application hashes/index remained unchanged. Candidate
is false: this accepts the finite TSTP relay mechanism only, not application
integration, initial-background behavior, TTIN/TTOU, failure/cancellation or
narrow early-fg overlap. The four completed v2 predecessors keep their original
limits, and failed v2 ignored remains history. The original pair retains immutable
Ruby/source/dependencies, exact reverse wrapper-byte proof, literal real Git and
one fake Nix update with blocked SSH. Only the disposable launcher's inherited
TSTP ignore/block differs; raw Ruby/Git/editor records determine actual inheritance.
The original pair observed VSUSP, then shell `fg`, commit and retained
lock/index state. No Ruby patch or runtime monkeypatch is used.

The relay mechanism cases run no Ruby, Git or candidate CLI. A fixture owner starts an
explicitly synthetic default-signal child before applying its own ineligible
state and launching Bash. That deliberate mismatch tests ineligible ACK handling;
it is not an assertion about real Git inheritance. Default ACK must precede
terminal handoff and child CONT. Ineligible ACK must leave the child stopped
until the external controller signals its known pidfd. The early-fg case sends
fg at the first available private-shell prompt, without waiting for all known
members to show T. Raw records determine whether overlap was observed; absence
of a sampled stop is not proof of kernel coalescing. This finite probe exercises
TSTP. TTIN/TTOU, initial-background entry, helper faults, cancellation and actual
Go wait/scheduler behavior remain later gates, not implied coverage.

Private PTY/session, explicit terminal descriptors, harmless EOF peer, fixed
tools/source guards, raw startup/ACK/wait/process/terminal/Git evidence and
known-process cleanup follow the retained probe boundary. Its 30-second
interactive watchdog and bounded preparation calls are fixture guards only.
No candidate execution, new reference/normalizer or application file is included.

Focused private-PTY regressions must use a real job-control shell/session with
confctl in a separate job group, not an orphaned Setsid test caller. Assert
VSUSP→caller+Git/editor stopped→shell foreground→fg→Git foreground before input,
repeat the stop/resume once, then assert exact status and restored foreground/
termios. Add background `bg`/read/TTIN then `fg`, canceled/stopped and exit/continue
race cases; retain existing success/nonzero/spawn-failure/TERM-escalation tests
and stdout-TTY with redirected stdin/stderr. Test ignored/orphaned stop behavior
and ensure a live replacement foreground group is never reclaimed. Fake helper
tests cover event consumption, ABI layout and one Wait; actual private-PTY
tests must prove stop/resume synchronization rather than assume it.

Lead requires source-compatible multi-member shell jobs; single-process-only
support is not accepted. Original single/multi-member and finite v2/v3 relay
observations are retained. The selected implementation boundary is the application
brief above, with no general signal framework or further mechanism search.
Initial-background authority is now explicit; its actual TTIN/TTOU behavior,
Go scheduling/wait integration, terminal ownership and cancellation still require
the bounded original-first and committed-candidate gates. The remaining G/T
matrix applies. No candidate runtime is authorized by this documentation.

The original-only T4 observation used the separate prepared files at
[/tmp/...-stage3-i2-original-stop-probe-v1](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-original-stop-probe-v1/manifest.json).
Its operation-specific `probe.py`/`helper.py`, derivative wrapper and manifest
were run by the watcher after lead source/guard acceptance. The exact historical
command was:

```sh
/nix/store/jy00n3jp5xj8s40n1fbldmkcr5n7avxc-python3-3.13.15/bin/python3.13 -I \
  /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-original-stop-probe-v1/probe.py \
  --run-original-only --manifest-sha256 012b059c5b2398aaf707799eacb68bda27e1f2781818e897f9985188aeee8067
```

The fixed sibling `...-original-stop-probe-evidence-v1` was created exclusively
and is retained; do not rerun into it or adopt/reuse it. The probe retains 32
literal file guards, accepted oracle/source/runtime provenance and an exact reverse-byte
proof that only the wrapper PATH line changes. Pinned Git handles only the
expected commit; the retained fake Nix handles exactly `flake update a`, writing
one declared lock; SSH refuses. Fresh deterministic local Git setup uses dummy
identity, an empty hooks/template tree and private config/HOME/cache, with no
mirror or network. The local editor waits on inherited terminal input. The
controller records PTY bytes (stdout/stderr share that terminal), helper markers,
argv/environment, known process identities, jobs/fg, state and terminal ownership.
It uses pidfds only for its observed fresh-session processes and enables
subreaping only in the disposable controller for abort cleanup. The 30-second
interactive watchdog and bounded preparation calls are fixture guards; they
never become CLI deadlines. Raw failures and state survive without repair.

This original-only probe supplies the accepted stop/resume evidence while
nonterminal implementation continues. It contains no candidate execution and
does not establish the larger real-Git/PTY matrix, ordinary cancellation or
spawn-failure parity. Candidate terminal runs still require the intended
commit, quick checks and independent final review. No new dependency/install,
application test or reusable process framework is part of this preparation.

The separate [multi-member original probe](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-original-jobgroup-probe-v1/manifest.json)
was run once by the watcher after parent guard/hash/AST/Bash-syntax/reverse-byte
checks. Its preparation manifest remains historical and unchanged. It retains the same
32 immutable tool/source guards and reverse-byte wrapper proof, plus the accepted
single-job receipt hash. It uses a new exclusive evidence root. The private shell
launches `{ original ... </dev/tty >/dev/tty 2>/dev/tty; record CLI status; }
>/dev/tty | peer`: the CLI and real Git/editor explicitly retain terminal
stdin/stdout/stderr; the harmless peer receives an unused pipe at EOF and never
reads terminal input. The outer group redirection closes its pipe writer too.
This is deliberate descriptor routing, not a claim that ordinary pipelines
retain terminal stdout. Helpers record actual fd types/devices/inodes/TTY names.

The peer stayed alive until the controller observed the separate CLI exit marker;
CLI and pipeline statuses were recorded independently. Before VSUSP, distinct
Ruby/Git/editor/peer PIDs shared the foreground job group; known members stopped,
and the record captures shell `jobs`/foreground, `fg`, input, state and restoration.
Only recorded same-private-session identities enter pidfd cleanup. Original T4
files and all normalized references remain untouched. The bounded watchdog is a
fixture abort guard. This is the exact completed historical command, not a rerun
instruction; its exclusive evidence root is retained. No candidate path exists:

```sh
/nix/store/jy00n3jp5xj8s40n1fbldmkcr5n7avxc-python3-3.13.15/bin/python3.13 -I \
  /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-original-jobgroup-probe-v1/probe.py \
  --run-original-only --manifest-sha256 43900945160103de2c85d14778572e2772c2d6531b37f65c7536dafbbd08177e
```

I2 source authoring remains assigned to implementer0. The original capture and
bounded help/PP follow-through are accepted; candidate checks, parity, commit
and this real-Git/PTY acceptance remain pending.

Source authoring remains in progress. The
[v1 original capture](evidence/stage3-i2-original-failure-v1.json) stopped after
five validated cases: the sixth CLI invocation exited0, but the broad causal
`after` selector containing `update` also matched `--no-update-lock-file` in
earlier evaluation calls. All v1 inputs/raw/failure evidence remains retained.
The accepted v2 corrected only those six selectors and artifact namespaces;
the v1 failure remains retained. No harness/application/normalizer change was
needed for that capture. Original O evidence does not establish candidate parity.

## I3 setter implementation and verification proposal

The private six-file setter unit's a44 acceptance remains recorded below.
Complete ordinary opt-in experimental CLI integration at d566 and the narrow
M02 formatter correction at current
`e544c3dfef54fe2b58f434912b3181b4201f46a5` have parent-accepted source,
quick checks, all-four review, broader checks and exact-head package evidence.
The owning Go-observer/M02 checkpoints below distinguish those milestones
from [fresh v2 candidate observation acceptance](evidence/stage3-i3-go-candidate-acceptance-v2.json)
and [all ten actual two-sided matches](evidence/stage3-i3-go-two-sided-comparison-acceptance-v2.json)
against original-v11. The old d566 M01 match/M02 intermediate-header failure
and then-unrun M03–M10 comparisons remain historical. Detailed prospective
briefs below remain the retained implementation/preparation contracts, not
new assignments.

The [v11 original-only M01–M10 observations are accepted](evidence/stage3-i3-temp-original-acceptance-v11.json),
including 37 requests, 116 boundaries and 330 lossless spans. Fresh e544
correspondence establishes the finite private no-ctty fake-tool corpus only;
it does not establish operational setter parity. The isolated codec is committed at
`2b139db72d16a2215126424ef4728de28dbe6bfd`, with quick checks/hooks, all-four final
review, package and all116 complete comparisons accepted below. Lead accepted the
[15 original-only nonmutating records](evidence/stage3-i3-nonmutating-original-acceptance-v2.json)
from the completed one-shot v2 capture; the finite-observation checkpoint below
owns its facts and retained v1 history. Expected remains empty, with no reference
copy/alias. Private SetAction and the complete experimental public routes/help
are implemented and reviewed. Parent has separately accepted
[current e544 installed116](evidence/stage3-i3-installed116-acceptance-v1.json).
The additional15 fresh P4/E2 observations and all15 complete two-sided
comparisons are [accepted below](#additional-fifteen-ordinary-installed-setter-observations-and-comparison).
The [closed counter contract](#additional15-closed-trace-counter-provenance-correction)
retains P3's incomplete operation and the first detached comparison launch as
history; neither supplied accepted results. Real-tool/terminal/
cancellation acceptance and readiness/default replacement remain pending or
blocked; no new source or execution is authorized by this reconciliation.
I2 native optional-commit remains blocked/unaccepted under the retained guarantees. The [J1–J15 preparation](evidence/stage3-i3-json-preparation-assignment.json)
subsequently produced [accepted dependency observations](evidence/stage3-i3-json-characterization-acceptance-v1.json)
(SHA256 `c1e7627a00aa9d843de54a67044ba317f4fee1eb7d7926be9acedcfec86b8000`).
All 112 completed artifact hashes, native loaded features and protected source/
reference identities were checked by parent. The one outer capture exited0 in
6.237888501957059 seconds, covering guards and 15 serial Ruby processes only.
This is neither setter CLI parity nor a performance result. The later
[F1–F6 dependency observations](evidence/stage3-i3-json-followup-acceptance-v1.json)
are also accepted (SHA256 `c059d99a7a0c85c22e3fc2f8ef8aaea3cb63866f8bab41a95104db33f4a17d68`).
All 49 completed artifact hashes and seven loaded-feature identities match;
all six Ruby processes exited0 with empty stderr under the default quiet policy.
Lead initially accepted the private fpconv port's design scope before the separate
codec assignment; the later private setter source acceptance is recorded below.
The later [E1–E4 dependency observations](evidence/stage3-i3-json-exponent-acceptance-v1.json)
and [numeric design disposition](evidence/stage3-i3-codec-numeric-disposition-v1.json)
closed the isolated brief's remaining numeric decision. The [private-codec source assignment](evidence/stage3-i3-isolated-codec-source-assignment-v1.json)
started at base5b and is now complete at2b, with the accepted review/package116
checkpoints below. These remain isolated codec/existing-command evidence, not
setter or terminal parity. The private-unit and completed ordinary CLI
checkpoints below retain their detailed historical briefs. All three set
leaves are available only in the experimental CLI; the Go-specific observer
brief requires separate preparation/check/capture assignments before use.

### Private setter unit: six-file implementation and verification brief

Lead [accepted this private-unit boundary](evidence/stage3-i3-private-setter-unit-disposition-v1.json)
and [assigned this owning brief](evidence/stage3-i3-private-setter-design-assignment-v1.json).
The subsequent [source assignment](evidence/stage3-i3-private-setter-source-assignment-v1.json)
and [committed-source/quick-check receipt](evidence/stage3-i3-private-setter-committed-source-v1.json)
complete the six-file unit at reviewed head `a5f407475e51030b9229455b0b35f790dc85dbfc`.
Parent [accepted all four final-review lanes](evidence/stage3-i3-private-setter-review-report-v1.json):
no Blocking/Important findings, and the sole Advisory I3-S1 was closed by the
[directly verified three-span/nine-comment fix](evidence/stage3-i3-private-setter-advisory-fix-acceptance-v1.json)
at `a44f03663af96a4893d9fc728f5417e7502377e2`. The reviewed complete series
contains 13 commits/final 428 paths plus four configuration commits, with no
obsolete stream and NO MIGRATIONS. The 14th comment-only commit changes no
behavior, contract, dependency, pin or migration.

Parent's [broader-check acceptance](evidence/stage3-i3-private-setter-broader-checks-acceptance-v1.json)
records root Go test/vet/race, separate compat test/vet and default Ruby
RuboCop/RSpec all passing under the fresh Luna watcher. The
[output assessment](evidence/stage3-i3-private-setter-broader-output-assessment-v1.json)
retains Bundler/RubyGems constant warnings and disposable selection diagnostics;
RuboCop reports 96 files/no offenses and RSpec 66 examples/zero failures.
Stage/tool wall times and RSpec example/load times remain distinct verification
measurements. Parent checked source603/protected602/config472/literal indexes
and both clean heads. These completed receipts are the authority; no bulk
runtime recapture or new check was performed for this reconciliation.

The following detailed six-file brief is the retained implementation contract
for `internal/inputs/set.go`+`set_test.go`, `selection.go`+`selection_test.go`
and `commit_message.go`+`commit_message_test.go`. Its future-tense instructions
describe that completed unit. Codec/Lock readers, all three unavailable CLI
leaves, registry/help/README and I2 ownership stayed unchanged. Package,
candidate comparison and real optional-commit acceptance do not follow.

**Private interfaces and direct callers.** Add
`Set(ctx context.Context, root string, names []any, rev string, opts UpdateOptions, deps SetDeps) (UpdateResult, error)`
in `set.go`. `SetDeps` contains only the existing-shaped `Run`,
`Argument`, `Changelog` and `Commit` functions from `UpdateDeps`; it has no
`Load` callback or public filesystem/entropy override. Reuse `Output`,
`ExitError`, `UpdateOptions`, `UpdateResult`, `Change`, `Changelog` and
`CheckUpdateOutput`. The present direct callers of Set are only owning package
tests; later core wiring needs a separate brief and disposition. Full
Commit/Changelog/Editor/Downgrade options are exercised through these dependency
seams, with no real-Git, terminal or cancellation-containment equivalence claim.

Use private `setWithOps` plus a small `setOps` value for tests, containing
pathname Stat, ReadFile, WriteFile, Rename and Unlink functions, a PID supplier
and a function returning exactly six random bytes or an error. Default operations
use `os.Stat`, `os.ReadFile`, `os.WriteFile(path, bytes, 0666)`,
`os.Rename`, nonrecursive `syscall.Unlink`, `os.Getpid` and
`crypto/rand.Read` into a six-byte array. No mutable package-global seam,
environment override, generic filesystem interface or process/framework
extraction. Set calls this private implementation with defaults; tests inject
only named operations. A completed write must account for the entire buffer
and close error; existing file modes stay intact and creation respects umask.
No chmod, fsync promise, directory repair, exclusive-create reservation or
replacement file helper is added.

Finite private helpers in `set.go` own document read/parse, source-ordered
member consumption, node-reference resolution, first-read input information,
override URL construction, one operation/retry, restoration, existence-gated
cleanup and final diff. Suggested names are `setReadDocument`,
`setResolveNodeID`, `setInputInfo`, `setOverrideURL`, `setApplyInput`,
`setRestoreOriginals`, `setRemoveTemp` and `setDiff`. They are not a second
codec or a public Ruby-object framework. An ordered plan slice retains supplied
names/order/duplicates; saved original values are detached. Channel callers
deduplicate before Set through existing `SelectedInputs`; Set itself must not
silently deduplicate or sort its input.

**Independent reads and deferred consumers.** After the initial context check,
reject empty names, then test literal `root/flake.lock` existence. False yields
exactly `flake.lock missing; run confctl inputs update first`. Perform first
ReadFile + `parseOrderedLock` to represent FlakeLock.load, then a separate
ReadFile + `parseOrderedLock` for the restoration snapshot. Do not clone the
first read to stand in for the second, call existing encoding/json LoadLock, or
project either document to Lock at parse time. The codec accepts scalar roots;
the source's later consumer owns shape failure. First read/parse failure
precedes second read; second parse failure precedes first input consumption.

For each supplied name, first consume the second document's
`nodes.root.inputs[name]`, accepting a string or an array whose first element
is a string. Ignore the document's outer `root` value; no follows traversal.
Save a deep clone of that resolved node's `original`, distinguishing false
from absent/null. Only then consume the first document through private
`setInputInfo`: source node lookup, node-or-empty, locked/original-or-empty,
type/revision/short revision/ref/derived URL, then raw locked/original fields
needed by the override builder. Ruby truthiness is only null/false false.
Do not globally turn false/scalars into empty maps: `dig` and the subsequent
`[]`/method consumers have distinct failure points. Preserve source operation
order and fail there rather than panic or prevalidate an entire schema early.
Retain non-string selected values until their actual lookup/error boundary;
`Argument` is used only where Ruby interpolates/to_s or builds literal argv,
not to turn a non-string lock key or Git URL into a valid one.

The existing ordered document's lookup/clone/set/delete/view operations suffice;
`ordered_lock*.go`, codec tests/assets/NOTICE, `Lock`, `Info`,
`LoadLock`, I1/I2 readers and their callers remain byte-identical. Private
first-read lookup supplies raw locked/original values without widening Info.
At final diff, consume old/new source shapes in selected-name order before the
corresponding Info comparison, then use detached `lockView()` projections and
unchanged revision-only `DiffLocks`; a narrow per-name call is permitted to
retain old-then-new error order. No serialization round trip, saved-tree alias
or early projection may substitute for these consumers. If an existing codec
operation is actually missing, stop and name it before editing another owner.
Uncharacterized malformed consumer diagnostics remain explicit verification
limits, not authority to coerce values or change existing readers.

**Prevalidation, URL and replacement contract.** Finish every name's reference,
saved-original, supported-type and URL validation before the first Run. Only
github/git types are accepted; retain exact source diagnostics for unknown
input, unsupported type, missing GitHub owner/repo and missing Git URL.
Locked fields take precedence through Ruby truthiness, including empty strings.
GitHub owner/repo are required; interpolate opaque requested revision and
truthy optional dir without URL escaping. For Git, require the source's string
method receiver, strip one leading `git+`, retain all existing query/ref bytes
and append `?rev=` or `&rev=` according to whether any `?` exists. No SHA
validation, percent escaping, query rewriting or revision resolution occurs.

Each operation obtains six cryptographic bytes and the actual process PID,
then constructs `flake.lock.tmp-PID-12lowerhex` under root. Do not precreate,
reserve, stat-for-collision or retry the name; random failure precedes that
operation's ensure region. There is no uniqueness claim beyond the source's
random naming. Run exactly `nix flake lock --update-input INPUT --override-input
INPUT URL --output-lock-file TEMP` in root, converting the input only through
Argument. No eval, impure, job count or other flags enter this command.
Only a completed `*ExitError` whose lowercased message contains
`experimental` and either `nix-command` or `flakes` permits one retry.
Insert the same two existing `--extra-experimental-features` pairs after nix;
retain the identical TEMP, input, URL and operation. Spawn failure, guard
refusal, arbitrary error and context cancellation do not retry.

After successful Run, `CheckUpdateOutput` must pass before any TEMP read or
parse. Read and parse TEMP with the ordered codec. Resolve every supplied
selected name through that new document, in the original order, and restore
ALL saved originals on every successful operation. Delete absent/null; retain
false and all other values with detached clones. If the resolved node is
absent/null/false, source `|| {}` creates an object at this point; a different
nonobject must fail at its actual consumer. Existing member replacement keeps
position, deletion removes it and insertion appends. Aliased new references
are resolved afresh for each selected name; later restoration to the same node
wins exactly as the source loop dictates. Preserve unknown nested members,
number/string semantics and unselected values; no map-sorted JSON rewrite.

Format the entire restored document with `prettyOrderedLock`, append exactly
one LF, write TEMP, then rename TEMP onto flake.lock. Do not replace lock before
format/write succeeds. A failed write may leave partial TEMP until ensure;
a failed rename leaves the previous lock. A successful earlier replacement
survives any later operation/read/parse/guard/message/commit failure. Do not
accumulate a transaction, roll back, git-add, restore old bytes, repair indexes,
invalidate caches mid-run or delete a previous lock. Once all operations finish,
perform a new independent final ReadFile/parse before diff. Only revision
changes count; metadata-only replacement returns empty Changes and calls
neither message nor commit. A later channel/machine summary needs its own
additional reread in the future core unit; this private engine cannot replace it.

**Existence and forced-unlink provenance.** The immutable setter owner is
[setter.rb][setter] (SHA256
`33d08246e76533bf803fa0b3bec5b4b2c0129288edc1b8dab84893f4b1e878a6`).
It gates ensure with File.exist? and calls FileUtils.rm_f, not recursive removal.
Exact runtime source
[fileutils.rb](/nix/store/pnyd647xzsszp5r6vicpsl7q9fsz5xyk-ruby-3.4.9/lib/ruby/3.4.0/fileutils.rb:1217)
has SHA256 `3e6b24766480999fd517e460cab4f30739d8009efa2b5410f2f3afe0d87d4922`.
Lines1217/1242/1474/2330/2336 select rm(force:true), rescue StandardError and
File.unlink on the non-Windows branch. No rmdir/remove_entry path is selected.
The [exact Ruby file.c provision](evidence/stage3-i3-ruby-file-source-provision-v1.json)
binds 217985 bytes, mode0444, SHA256
`b8f294b1e5dd32d2259f9ef21f3e32a3b182e0c83aed8f5c81b62f7e7ee1be1b`.
Its non-Windows STAT macro at131, no_gvl_stat/stat_without_gvl at1167/1174,
rb_stat at1304, rb_file_exist_p at1811 and exist? registration at7460 establish
the pathname stat route. For these literal string paths, syscall failure
returns false; success returns true regardless of file type. Path conversion/
encoding/coercion exceptions occur before that result and are not syscall
false. File.unlink at3275/3297 calls unlink, not rmdir.

Consequently initial stat syscall failure, including permission/ENOTDIR rather
than only ENOENT, produces the source missing-lock refusal. Ensure stats the
chosen TEMP following links; failure skips unlink. A dangling symlink remains;
a live symlink is unlinked as a link, leaving its target. A directory passes
existence, unlink fails and force suppresses that failure; it remains present.
A file disappearing between stat and unlink likewise supplies no new error.
Forced unlink failure never replaces or joins the operation's primary error,
nor converts failure into success or rollback. Run ensure after operation
success, ordinary failure and cancellation; do not skip it because ctx is done.
Do not catch arbitrary Go panics/programming errors as if FileUtils force
authorized them. Private path validation/conversion errors are distinct from
the injected Stat syscall result; tests must not mislabel an invalid string
or fabricated seam error as an OS-level absence. No lstat gate, generic
os.Remove directory fallback, RemoveAll or directory traversal is allowed.

Source/load-path nomination is precise but not runtime attestation. Frozen
v11 oracle-wrapper SHA256
`b28b752dd6de939c04168ed2344ac51c759b69c5af7d1e3ca16c7c6d1ef1f537`
executes the exact pny Ruby3.4.9, sets RUBYLIB to the immutable confctl source
lib and GEM_HOME/GEM_PATH to byn confctl-deps. The installed default
`fileutils-1.7.3.gemspec` under that runtime's
`lib/ruby/gems/3.4.0/specifications/default/` has SHA256
`cfff465c5ede8784a39f16870f31cd5f3b79b747789a31e3cd7a5b0802eb9a8b`;
`lib/ruby/3.4.0/x86_64-linux/rbconfig.rb` has SHA256
`dc90a9e560332000749697ecf4819fbda8bd57da71d8b198c1aaadca0526ffe0`
and nominates this runtime prefix/rubylibdir and linux host. The accepted archive/
recipe patch provenance is in the provision receipt; the patch targets only
tool/fake.rb. Neither these bytes nor v11 establish a selected FileUtils
loaded-feature record or compiled-route equivalence. Lead permits this
source-bound private brief; any later dependency runtime-equivalence claim
requires separately selected exact loaded-feature provenance. No probe,
recapture, load-path repair or new dependency is selected here.

**Errors and cancellation.** Add only an internal-package `SetError` with
typed `SetPhase`, `Path`, optional rename `Target` and `Err`;
Error returns the underlying message and Unwrap retains the original error.
Finite phases are FirstRead, SnapshotRead, Validate, TempName, TempRead,
Restore, Format, TempWrite, Rename, FinalRead and Diff. Read phases include
their parse error, distinguishable from an `*os.PathError` through Unwrap.
Preserve parser phase/kind/message/cursor rather than translating it into the
I1 initial-token shim. Path/target carry actual literal operands; do not erase
the dynamic TEMP or add user-visible phase prefixes now. Keep typed ExitError,
guard refusal, ordinary changelog/commit errors and context errors recognizable;
no string-based error classification, general process extraction or core edit.

M06's missing TEMP belongs to TempRead with the original open errno/path,
for later core rb_sysopen presentation. M07 belongs to TempRead with the
ordered parser's exact message; it must not become a missing-file diagnosis.
M05/M09 retain their actual process/guard class and failed operation, without
attempting to read TEMP after that failure. Write/rename failures retain their
own errno and both rename operands where applicable. Later core must decide
the exact filesystem operation presentation and preserve ExitError's single
final LF; current InputsUpdateHandler-only presentation is not setter parity.
No source-predicted error becomes an accepted original CLI golden.

Check ctx before work and each external attempt, immediately after Run before
retry/guard, before read/write/rename continuation, after diff and before/after
message/commit dependencies. At an observed canceled boundary return ctx.Err
ahead of a coincident ordinary dependency/filesystem error, after mandatory
ensure; do not start a subsequent mutation/message/commit. A completed rename
remains completed if cancellation arrives afterward. Preserve BuildCommitMessage's
existing handling of errors.Is(Canceled/DeadlineExceeded), even when the
callback returns that error before ctx itself changes. Ordinary changelog
failure remains body text; cancellation prevents commit. Cleanup syscall
failures remain suppressed as above, without replacing the context or primary
failure. No successful-command deadline or new signal/child ownership enters
this unit; process cancellation remains the existing dependency's contract.

**Sharing and title owners.** In selection.go add
`ChannelRoleUse{Channel, Role string}`,
`SharedInputUse{Input any; Uses []ChannelRoleUse}`,
`SharedInputUses(all, selected []Channel, role string, names []any) []SharedInputUse`
and `SharedInputMessage(uses []SharedInputUse, argument func(any) string) (string, error)`.
Build the requested set from exact selected (channel, role) pairs. Walk all
channels/roles, collect uses of selected inputs outside that set, including
another role in a selected channel; retain raw input values and source order
until formatting. Do not use a map keyed by arbitrary noncomparable JSON values
or drop repeated target output. Reuse the existing selector, ChannelTargets,
SelectedInputs and MachineResolver unchanged. For the observed string-name
cases, the diagnostic sorts inputs and each channel/role list, producing exactly
`selected input(s) are shared outside the requested channel/role: INPUT (also used by CHANNEL/ROLE)`
with comma-space uses and semicolon-space details. Do not turn non-string values
into strings to make sorting succeed; preserve the source comparison/error
boundary and report any required wider I1 selection semantics before changing
them. This is not a new public restriction or an all-JSON comparison claim.

The helper returns the message without printing, refusal suffix or Warning
prefix. Future core alone selects refusal ` (use --allow-shared to proceed)`
or immediate `Warning: ` output before Set, retaining warning on later failure.
No sharing guard is added to machine/root. Existing first-seen mutation dedup
remains separate from literal repeated channel targets and final summaries.

In commit_message.go add `CommitAction` with `UpdateAction` zero and
`SetAction`, and private action-aware title/message helpers. Keep existing
`commitTitle` and `BuildCommitMessage` signatures as UpdateAction delegates;
Set calls the private builder with SetAction. Only the title verb changes from
`inputs: update ` to `inputs: set `. No arbitrary string action, CLI option
or SDK/public process API is added. Preserve sorted title names/common-revision
suffix, first-seen grouping, plain and grouped bodies, URL handling, downgrade
range reversal, ordinary changelog-error text, trimming and cancellation checks.
Invalid typed values fail internally; they do not select a default verb.
Existing update caller and its output remain exact.

**Unit acceptance and verification order.** Implementation acceptance requires
all of the following focused tests within the six owners, without editing
codec assets, existing references or frozen private packets. Keep new fixtures
inline in the three owning test files and use disposable test directories;
cite accepted source/raw provenance for borrowed expectations. No test may
depend on a retained /tmp packet path or execute real Nix/Git/SSH/editor:

- Different first/second read bytes prove independent reads, first-read URL/
  Info versus second-read saved originals, deferred scalar/container failures,
  final reread, and all-target validation before ANY Run/name/write.
- GitHub dir/empty-string truthiness, locked/original precedence, one git+
  strip, existing query/ref and opaque revision; exact argv/CWD/input order.
  Repeated inputs and aliased new nodes prove sequential restoration of every
  selected original, false/null/absence and detached order/unknown nested data.
- Exact PID/six-byte lowercase naming with no precreate/collision retry;
  entropy failure and source-matching same-TEMP one retry/second failure.
  Successful cached/rate warning refuses before any TEMP read.
- Missing/malformed TEMP, generation error, write/rename/read failure and
  first replacement retained on second failure. Use real disposable filesystem
  cases for modes, regular file, live/dangling symlink and directory; inject
  otherwise unreliable permission/stat/unlink/partial-write/close errors.
  Assert cleanup call order, suppression, no rmdir/recursive deletion and no
  primary-error replacement. Inject cancellation at Run and filesystem/message/
  commit boundaries and prove no later side effect, while ensure still runs.
- Revision-only metadata rewrite yields no Changes/message/commit; changed
  locks retain exact semantic pretty bytes plus LF. A dependency commit refusal
  retains those lock bytes and error; it proves no real index/hook/editor policy.
- Sharing another role in a selected channel, outside channels, sorted
  diagnostics, selection repeats and first-seen mutation dedup. Preserve raw
  non-string error behavior without widening existing I1 readers.
- SetAction plain/grouped titles, common-revision suffix, downgrade, ordinary
  changelog failure, cancellation and commit Editor forwarding; unchanged
  UpdateAction bytes and existing codec/update/message tests. Existing registry
  and core no-mutation/help/unavailable sentinels must continue to pass.

Commands are prospective, not executed here. The repository declares
`nix develop --no-write-lock-file .#experimental` for Go; inside it, from the
confctl root, use `go test -count=1 ./internal/inputs` and
`go test -count=1 ./internal/cli`, then the bounded core sentinel selection
`go test -count=1 ./internal/core -run '^(TestInputsHelpAndMutatorsRemainNoEffect|TestInputsActualHelpReferenceAndNoEffects)$'`.
Check `gofmt -l` on exactly the six owned files and whitespace on their final
diff. Existing README commands `go test ./...`, `go vet ./...`,
`go test -race ./...` and the separate tests/compat module's `go test ./...` /
`go vet ./...` remain the broader local regression plan. Do not bypass an
unrelated failure or rerun it unchanged as proof. Known quick checks may run
inline after authorization; uncertain/full race, module integration and builds
use a fresh Luna/low watcher under the monitor skill and separate selection.

Ruby remains in the declared default Nix development shell; repository
`bundle exec rubocop` / `bundle exec rspec` and installed Overcommit hooks
are retained, not skipped. The owning .overcommit.yml enables RuboCop and Nixfmt;
the Nixfmt hook checks applicable Nix files, so this six-Go-file unit adds none.
No shell entry/package realization/hook action is selected by writing these
commands. Do not bootstrap a new environment or download dependencies silently.

Before source assignment bind complete accepted source2b/config0c inventories:
all601 core rows, config11, Git/lstat modes, symlinks and both literal indexes.
Record the four existing owner preimages and two absent-new-file states.
After authoring record the six-owner delta and complete protected remainder,
including unchanged codec47 paths, references116, accepted nonmutating15 and
J/F/E assets; a six-file hash list is not a replacement for complete inventory
or index ownership. Preserve unowned changes rather than resetting/excluding
them. Freeze the intended unit, pass selected quick checks/hooks, commit only
owned source, then obtain mandatory independent final review before longer
integration/package/candidate comparison. Give review the entire base-to-head
series, final diff, superseded-history inventory and explicit no-migrations
conclusion; prior codec review does not review the setter unit.

**Compatibility, recovery and downstream gates.** This unit introduces no
dependency, schema/migration, pin/default, package/helper, SDK, service, process,
I2 terminal or public CLI change. Normal Ruby remains operational. On-disk
setter behavior intentionally retains earlier successful replacements and
source-compatible leftovers; neither rollback nor an automatic Git reset/
repair is promised. Recovery uses preserved files/diagnostics and explicit
operator decisions. Do not roll package/source proof forward from2b.

Track unit coded, locally checked, committed/reviewed, packaged, candidate
compared and ready as separate states. Private implementation, quick checks,
final review/comment fix and broader checks are accepted above; no setter
package/candidate comparison/readiness is accepted. Lead selected the complete
ordinary opt-in CLI design below under the unresolved I2 block. Do not expose
“commit unavailable” or “pipe-only set” as an invented compatibility contract.
Full private options do not certify I2; the new brief owns core/CLI logging,
help/arity/immediate warning/final summaries/error presentation and availability.

Actual candidate observation needs its own reviewed Go-root/TGID/task/thread/
fork-copy/direct-leaf/FD/environment/current-pass ancestry/strict cleanup brief,
complete intended source freeze and exact installed package proof. Preserve
no controlling terminal as well as piped streams; do not relabel the Ruby
controller or add a production override. No candidate packet/role/generalized
observer or run is selected here. A later separately selected comparator uses
each exact v11 CASE and PLAN, the accepted original capture and a distinct
independently bound candidate capture. Retain fixture identity, all raw bytes/
boundaries, validated operation/TEMP bijection, retries, command IDs, independent
Running temporal restriction, unchanged Normalize/Equal and exactly the five
identity exclusions. Expected stays empty; no copied reference/alias or
original-self comparison proves parity. Full M10 fake-Git comparison can test
all eight requests, SetAction/downgrade/changelog refusal and retained lock
state; it cannot establish real Git/index/hooks/editor, terminal inherited-state
or TERM/grace/KILL containment equivalence. I2 native optional-commit remains
blocked under retained guarantees. The literal accepted plans, including pure
evaluation rows, remain authoritative over historical impure shorthand.
All frozen packet/guard dictionaries remain historical byte-identical records;
a later packet may nominate new current doc guards only after parent accepts
the completed hashes, never by rewriting an old dictionary or capture.

### Ordinary opt-in setter CLI integration brief

The [lead disposition](evidence/stage3-i3-setter-cli-integration-design-disposition-v1.json)
and [design assignment](evidence/stage3-i3-setter-cli-integration-design-assignment-v1.json)
led to complete ordinary opt-in experimental setter routing, including all
commit options. This d566 checkpoint is historical; current e544 source,
observations/comparison and installed116 acceptance are recorded in the
Go-observer/M02 and additional15 subsections below. This checkpoint's source is
`d5667c9f50777065f37cb812b5fa55d3d36d3696`, private parent
`893e663234d20259f161844a3eb68a942134afbc`. Parent accepted
[all four final-review lanes](evidence/stage3-i3-setter-cli-final-review-report-v1.json)
with no Blocking/Important findings, the directly checked
[SCLI-H1 history fold](evidence/stage3-i3-setter-cli-history-remediation-acceptance-v1.json)
and [19-byte stale unsupported-sentinel deletion](evidence/stage3-i3-setter-cli-unsupported-sentinel-fix-acceptance-v1.json).
The [fresh v2 broader run](evidence/stage3-i3-setter-cli-broader-checks-acceptance-v2.json)
passed root Go test/vet/race, separate compat test/vet and default Ruby
RuboCop/RSpec. Parent retained warnings, tool/test timing distinctions,
source604/config472/held-doc/index proofs and prior failed/refused attempts.
This reconciliation attributes those completed receipts; it runs no checks.

Parent accepted the exact-head [package plan](evidence/stage3-i3-setter-cli-package-plan-acceptance-v1.json)
and [build/content/closure141 proof](evidence/stage3-i3-setter-cli-package-acceptance-v1.json).
New normal/fixture output roots and literal ELF/wrapper/helper identities
are bound in the next subsection. These are coded, checked, reviewed,
broadly checked and packaged historical checkpoints; installed116/15,
candidate observation/comparison and readiness were then pending.
The detailed following CLI implementation instructions retain their original
a44 source nomination as historical design, not the current head or an
unassigned application unit. The full experimental route has no public
no-commit/no-ctty restriction. I2 native optional-commit terminal/job-control/
cancellation acceptance remains BLOCKED under the retained guarantees.
At that historical checkpoint the new observer subsection was design only,
before the later accepted observations and comparisons recorded below.

**Exact owners and dependencies.** Limit the prospective source unit to these
twelve paths, including one new owning test file:

- `internal/core/inputs.go`, `cli.go` and `log.go`: setter route, dependency
  adaptation, synchronous output, typed diagnostic presentation, dispatch/PP.
- New `internal/core/inputs_set_test.go`; bounded edits to existing
  `internal/core/inputs_test.go` and `internal/core/cli_test.go` for the
  changed three-leaf sentinels and actual Main behavior.
- `internal/cli/registry.go`, `builtins.go`, `help.go`,
  `registry_test.go` and `parser_test.go`: append the typed handler,
  select exactly three leaves, reuse help policy, update declaration tests
  and verify existing option parsing without editing the parser.
- `experiments/confctl-go/README.md`: executing-leaf list, three capability
  table rows, setter behavior/recovery and explicit remaining acceptance limits.
  The repository-root README, manpages and generated catalogue are not owners.

The inspected current owners match their byte/mode entries in the accepted
a44 source freeze, including core inputs SHA256
`c1667525640bedf9d8dd2da02cb53b9db217675f19a679adf0b10671e184023e`,
core cli `db0507d5f368899504649c77eb33f900ca2842adfcc58383d96d4d97372a6225`
and private Set `c9095eddd90f3fb9ee92e11b11239bd145c83e60ec982f2de9b949e1018664b0`.
Reuse `inputs.Set`, `SetDeps`, `UpdateOptions`/`UpdateResult`,
`SharedInputUses`/`SharedInputMessage`, existing channel selectors and machine
resolver, and Set's internal typed SetAction message path. Do not edit the six
private-unit files, ordered codec, Lock/read APIs, update/message implementation,
captured Process, inherited commit adapter/helper, Git/Mirror, Main's signal
ownership, SDK, schemas, dependencies, package recipes or pins. A missing
operation must return to lead before expanding these owners.

Add `Engine.SetInputs(inv cli.Invocation, emit func(string)) error` in core
and an unexported `setInputs(inv, deps inputs.SetDeps, emit)` test seam calling
the actual `inputs.Set`, not a replacement engine. Main supplies a synchronous
stdout callback. A narrow `inputSetDeps()` copies Run/Argument/Changelog/Commit
from the existing `inputUpdateDeps()`; it neither uses its Load callback nor
changes that updater entry point. Constructing these closures performs no
evaluation or commit. Tests inject only the existing dependency functions;
private filesystem/entropy operations stay inside inputs and no public override,
global mutable seam or new process abstraction is introduced.

**Execution and effect order.** Preserve Main's current registry/global parse,
help short-circuit and availability check before Engine/log/tool effects.
For an executing setter, open the full-path log (`inputs-set`,
`inputs-channel-set`, `inputs-machine-set`), record PP, then call
`e.required()` before handler arity, lock access or evaluation. Reuse
`inputUpdateArgs` with exact required names
`input-name,rev`; `channels,role,rev`; `machine,role,rev`, no optional tail.
Missing arguments report the next name; extra arguments preserve singular/
plural text and the existing options-before-arguments hint. Handler arity is
exit64 with retained log, error/blank line and exact leaf help; a missing flake
wins as exit1. Parser errors and help keep their current earlier no-log paths.

Root set passes the one literal name and opaque revision directly to Set,
without pattern selection, `--all`, settings/channel/machine evaluation or
preliminary Lock read. Channel set evaluates `.#confctl.channels` through
the existing evaluator/inputJSON route before selection: source settings first
with `max-jobs auto`, then configured jobs/settings, then the requested output.
The accepted literal plans use pure evaluation; derive the existing settings
policy, do not append `--impure` from historical shorthand or force purity
when a real setting requests impurity. Preserve show-trace/count/fallback
behavior in the unchanged evaluator.

Channel selection uses literal comma/brace order with repetitions, or sorted
pattern matches. Use exact role targets, excluding only Ruby false/nil;
retain empty-string truthiness and raw input values until their existing
consumer. An empty selection errors with the source selector; no targets uses
`no inputs selected (check role name?)`. Derive first-seen unique Set input
names from targets, but keep repeated targets for the final summaries.
Call SharedInputUses on all channels plus selected pairs and exact requested
role, including another role in a selected channel. SharedInputMessage owns
sorted input/role diagnostics. Refusal occurs before Set/lock mutation and
appends ` (use --allow-shared to proceed)`. With allow_shared, emit
`Warning: ` plus that message and LF immediately, before invoking Set.
That stdout survives later validation/process/guard/commit failure; never
buffer it into a successful return value or convert it into a log-only warning.

Machine set reuses MachineResolver's actual-name-before-key resolution,
machineKeys/inputsInfo evaluation order, requested role and source error
ordering. It performs no shared-use guard or pattern expansion. Preserve the
original machine argument for the final message even when a colliding key
resolves another internal name. Pass all four parsed booleans unchanged:
commit defaults false, changelog/editor true, downgrade false; preserve
`-d`/`--downgrade`, all declared negations and repeated-option final values.
Channel allow_shared defaults false and uses the existing underscore/hyphen
parser alias without changing its declaration spelling.

Set still owns its two independent initial reads, first-read Ruby-semantic
lookup versus ordered snapshot, all-target prevalidation, URL/truthiness/alias
rules, PID+six-random-byte TEMP without precreation, same-TEMP single matching
experimental retry, warning guard before TEMP read, all-selected original
restoration, pretty JSON+LF/write/rename, final diff read and partial retention.
Do not add a preparatory core lock read, transaction, cache/rebinder, Git add,
rollback or cleanup path. Context/error priority and forced-unlink ensure
remain the accepted implementation. SetAction supplies grouped/set titles,
downgrade/changelog/error behavior without altering UpdateAction or its caller.

On successful root Set, emit `No changes.\n` for no revision changes, otherwise
`Updated inputs (N):\n` and the ordered two-space-indented name/old-short/new-short
rows with Ruby false/nil `-` fallback. No extra root read. On successful channel
or machine Set, independently reload the final literal flake.lock through the
existing Lock reader after Set/optional commit, even when unchanged. For each
retained target obtain InputInfo and emit
`Configuring ROLE in LABEL -> RESOLVED\n`, where RESOLVED is short_rev, then rev,
then `-`, using false/nil fallback and preserving an empty string. Print each
row as it is obtained so an error on a later target does not erase earlier
stdout. Keep machine LABEL equal to its original argument. The final summary
is not derived from requested rev, cached first lock or Change records.
The core summary reader keeps the accepted I1 malformed/non-string limits;
this brief does not broaden Lock into the ordered codec or claim arbitrary
concurrent malformed lock replacement has Ruby exception equivalence.

**Typed failures and presentation.** Preserve error values through the core
route. Main's setter-only `inputSetDiagnostic(err error) string` renders a
diagnostic string from `errors.As(*inputs.SetError)`, its phase, literal Path/Target and typed
wrapped cause; it must not replace that error's identity or classify by text.
Cancellation/deadline remains recognizable and wins at the existing engine/
dependency boundaries; no formatter manufactures a canceled outcome afterward.
Use these closed rules:

- For FirstRead/SnapshotRead/TempRead/FinalRead and TempWrite, a matching
  `*os.PathError` with Op=`open`, Path equal to SetError.Path, and an errno
  uses the existing `configurationError(..., "rb_sysopen", path)` presentation.
  This covers M06's missing TEMP without replacing the actual dynamic operand.
  Do not rewrite other filesystem causes merely because they have an errno.
- For Rename with a matching `*os.LinkError` (Op=`rename`, Old=Path,
  New=Target), use the pinned Linux Ruby file.c `rb_file_s_rename`/
  `syserr_fail2_in` route: ordinary errno names both literal operands as
  `(from, to)`; EEXIST names only the target without the function suffix.
  These are source-derived short-path diagnostic rules, not an observed M-case
  rename failure. Do not silently extend them to platform-specific path
  encoding/ellipsizing or DOS retry behavior.
- Ordered parser/formatter, Validate/Restore/Diff and other causes retain
  their own messages. In particular M07's TempRead parser failure stays
  `expected object key, got 'not-json' at line 1 column 2`; no I1 shim,
  errno inference, path prefix or generic “set failed” replacement.
  Unmapped read/write/close errors retain their typed cause and diagnostic.
- Completed captured failures remain `*inputs.ExitError`; extend Main's
  existing update-only single-final-LF branch to exactly InputsSetHandler
  too. Preserve its complete escaped command/stdout/stderr and wrapping
  message, adding no second LF. Process start/cancellation errors are not
  completed exit errors. Output-guard refusal remains its existing text plus
  one Main LF; guard failure precedes any TEMP parse.
- Existing ordinary Git refusal remains `git commit failed`; marked
  CommitAdapterError and context failures retain the existing Git/core
  behavior. No new blanket catch, SDK extraction or signal authority.

Source owners are the immutable `lib/confctl/cli/inputs/{root,channels,machines}.rb`,
`cli/command.rb:41`, `inputs/setter.rb:14–173` and `flake_lock.rb` under
`/nix/store/5m2n2m6ipnfmlnzybwibdymh53xa80gq-687gh0mm2wkglzjadgchdnymam67jm9a-source`.
Setter SHA256 is `33d08246e76533bf803fa0b3bec5b4b2c0129288edc1b8dab84893f4b1e878a6`;
the [file.c provision](evidence/stage3-i3-ruby-file-source-provision-v1.json)
pins `b8f294b1e5dd32d2259f9ef21f3e32a3b182e0c83aed8f5c81b62f7e7ee1be1b`,
rename at3326 and two-path errors at3114. Compiled function-name/path behavior
outside the retained Linux observations is not attested. Exact IO read/write/
close error equivalence would require the finite pinned Ruby `io.c` delegates
and, where necessary, original evidence before claiming it; none is silently
provided by this brief. No new delegate is needed for M05–M09's observed errors.

The independently hash-checked v11 M05/M06/M07/M09 stderr artifacts have SHA256
`eca5541a63e1130446b03e84e0975c9bf957f2e6f5c2a74cd41048edd0bc69df`,
`2c4075eb094ab50f84141ec23a5941607e777e61b0be28dfc9045dea83a07f01`,
`9a7f0b99c6eebb098175fb0f8746f9844b67d8d906d4af49eb0ced8bd8334e69`
and `d3058502191796d733b1c22cca15174f3a62d062a696bce56e112b592c92eafd`.
M05 retains its earlier sharing warning and first replacement before second
process exit73; M06 reports the actual absent TEMP; M07 retains parser text;
M09 reports the multiline cached/rate refusal. These finite original records
and M08's accepted same-TEMP retry are evidence; unit source predictions are
not new original goldens or a claim of all malformed-consumer equivalence.

**Dispatch, help and logs.** Append InputsSetHandler without renumbering existing
handlers; update the finite enum-validation and available-handler branches and
only the three declared set leaves. Keep the parser/option catalogue unchanged.
Use the existing input-update NAME/synopsis/switch-default help rendering for
the set handler as well; preserve descriptions/defaults/line wrapping and the
literal `allow_shared` help spelling, distinct from `--allow-shared` refusal.
Root/help command inventory and unrelated leaf modes stay unchanged; nested
capability lists truthfully mark exactly these three leaves Available.

Add a narrow `LogInputSetCLI(inv)` entry delegating to the existing
LogInputUpdateCLI boolean-option PP owner, leaving that owner/update callers
unchanged. Retain explicit first-encounter ordering, grouped aliases/final
values, declaration-order defaults, global fields, original argument tokens
and one log-scoped ParentKey reused at the nested depths. Route setter logs by
full command path. Main passes synchronous stdout emission only to SetInputs,
then follows its existing success/retained-failure-log policy; it must not
print summaries twice. Captured lock Run continues through inputCommand
without evaluation's `cd ... &&` Running prefix. Evaluation logging, escaping,
command IDs and finish records remain untouched.

**Quick verification before a functional commit.** Add tests in the named core
file using actual Set and disposable files with injected SetDeps where needed;
reuse existing inputsCLI/actualCLI harness helpers for actual Main processes.
A finite test-only Nix child in this new test file may validate/write the
actual output-lock-file operand; it is not a private corpus observer or a
harness protocol change. Actual Main fake-commit tests must launch their
disposable subject without a controlling terminal; do not assume piped stdout proves that. This test-only
launch does not add an observer protocol or production process owner. Injected
commit/editor tests use SetDeps directly. Do not invoke real Nix/network/Git/
editor as an incidental unit-test dependency.

Cover all three routes and these causal assertions: flake before arity/eval;
help no log/tool/file effects; root no evaluation; pure settings order;
literal/pattern selection, repeated target summaries versus deduplicated Set
operations; another role in a selected channel and sorted sharing text; refusal
before mutation and immediate warning retained on failure; machine name/key
collision and no shared guard; opaque revisions/defaults/negations/aliases/PP;
no-change root versus channel/machine summary; the extra final read and
row-by-row output (including a later consumer failure). Use a Commit callback
that changes the final lock to distinguish summary reread from cached results.

Exercise actual engine-to-core/Main M05–M09-shaped process/guard/missing/malformed
failures, warning/partial replacement/TEMP cleanup and single LF, together with
direct/wrapped typed SetError positive and wrong phase/op/path negative cases,
rename source/target/EEXIST, and unmapped errors retaining their causes.
Pre-canceled/injected-cancel dependency checks must prevent subsequent
summary/commit without undoing completed writes. Test metadata-only skip commit,
SetAction grouped/downgrade/changelog-failure title/body and ordinary commit
refusal through existing dependencies. Verify editor option propagation and
the existing stdout-TTY decision at its owning tested seam; no new PTY adapter
or real editor acceptance is part of these quick checks.

Bound existing-test edits to:
`TestInputsHelpAndMutatorsRemainNoEffect` (keep read/help assertions and
replace only the three changed execution sentinels),
`TestActualCLINestedAndExtensionHelp`,
`TestInputsReadOnlyDeclarations` and new set-specific registry/parser
assertions. Retain `TestActualCLIUnavailableLeavesHaveNoEffects` for every
remaining unavailable leaf, `TestCapabilityTableMatchesREADME`, all update
help/PP/process tests, codec/Set/message/selection tests and existing core/
process regressions. Do not weaken generic no-effect assertions or copy new
original reference files. Unit assertions can check literal contract fields;
the later installed fifteen-case comparison owns complete observed help/
arity/refusal/PP bytes. References116, nonmutating15, v11 ten cases/37 rows/
41 assets and all raw/normalized identities stay immutable.

The declared environment is `nix develop --no-write-lock-file .#experimental`
from the repository root, with the accepted Go1.26.5 local toolchain and
offline module policy (GOTOOLCHAIN=local, GOPROXY=off, GOSUMDB=off). A parent
selected hash-bound cached equivalent may be reused without re-resolving pins.
Prospective quick commands are `go test ./internal/cli -count=1`,
`go test ./internal/inputs -count=1`,
`go test ./internal/core -run '^(TestInputs|TestActualCLI)' -count=1` and
`go vet ./internal/cli ./internal/inputs ./internal/core`, plus gofmt on
exact touched Go owners and static capability/doc checks. No commands ran for
this design. Known bounded quick checks may be inline once selected; an
uncertain-duration check belongs to a fresh Luna/low watcher before launch.

Use the declared default Ruby environment for active Overcommit hooks;
RuboCop and Nixfmt remain mandatory, with no bypass. Commit this complete
functional CLI unit (tests and owning README together) only after selected
quick checks, then mandatory independent final review before broader checks.
Review the then-current full base-to-head history/final diff, including the
prior 14 commits, current owned delta, companion history and explicit
NO MIGRATIONS/obsolete-stream conclusion. Earlier private-unit review does
not review CLI integration. Parent records the complete source byte/Git-mode/
lstat/link inventory and both literal indexes; the twelve-path allowlist is
not a substitute for protected-source/config/reference guards.

After review, separately select root `go test ./...`, `go vet ./...`,
`go test -race ./...`; in `tests/compat`, `go test ./...` and
`go vet ./...`; and default Ruby `bundle exec rubocop` /
`bundle exec rspec`. Watcher monitoring owns uncertain/long stages and
retains distinct tool/test timings and warnings. Then require exact-head
normal/fixture package plan/build/content/closure proof, unchanged helper/
interpreter/NOTICE/tool bytes where applicable, installed116 and the accepted
nonmutating15 comparison. No new reference generation, omission or normalizer
change may convert a mismatch into acceptance.

**Later observation and compatibility boundaries.** A separate Go observer
brief must bind a completed CLI source freeze and exact installed wrapper/ELF/
helper package, actual Go TGID/tasks/threads and fork copies, direct leaves,
private ancestry/current-pass parent proof, FDs/environment/credentials,
permissions/partials, strict cleanup and final ECHILD/live-incomplete handling.
It must explicitly establish no controlling terminal as well as piped streams
for the private fake-tool tier; stdout non-TTY alone does not exclude the
existing commit relay. No such controller, role expansion, packet, launch or
containment design is authorized implicitly here.

A later two-sided comparator call uses exact CASE, PLAN, accepted v11
ORIGINAL_CAPTURE and an independently produced CANDIDATE_CAPTURE. Preserve
unchanged Normalize/Equal, precisely ConfigRoot/RunRoot/SourceRevision/
Executable/ExecutableSHA256 exclusions, retained FixtureSHA256, validated
operation/TEMP bijection, raw fields/boundaries, causal retry identity and
independent Running <=j / corroborated adjacent j+1 temporal rules.
Original-vs-itself is not candidate parity. M10's full eight-request case,
including its three fake-Git requests, can compare finite message/argv/refusal/
state behavior; it cannot establish
actual Git/index/hooks/editor, inherited signals, foreground ownership or
TERM/grace/KILL equivalence. Those I2 gates remain blocked and separate.

No dependency, migration, persisted schema, default/pin, SDK/public process API,
helper, service or operational package switch is introduced. Normal Ruby stays
operational; recovery selects it without automatic reset/rollback/repair of
already retained setter replacements. README must distinguish experimental
capability from accepted parity and state the unresolved real optional-commit
limits without presenting a restricted replacement contract. Track source
coded, quick checked, committed/reviewed, broadly checked, packaged, installed
compared and ready separately. This closes the retained CLI design contract;
its completed checkpoints and the next design-only observer scope are above
and below. All frozen dictionaries/history stay exact; future doc guard
supersession requires parent acceptance of the completed hashes.

### Finite Go no-ctty candidate observer: implementation and verification brief

**Disposition and completed v1 checkpoint.** The
[source assessment](evidence/stage3-i3-go-observer-source-assessment-disposition-v1.json)
led to the frozen private v1 observer for source
`d5667c9f50777065f37cb812b5fa55d3d36d3696`. Its detailed prospective contract
below is retained as the historical v1 preparation boundary; it does not
authorize another packet or operation.

Parent's [completed static preflight](evidence/stage3-i3-go-observer-preflight-v1.json)
accepted 4112 guards, 3782 regular hashes, 140 inverse spans, 50 unchanged
owners and the whole wrapper/register/private/cleanup proofs. The
[separately selected 14 pure mocked methods](evidence/stage3-i3-go-observer-pure-check-acceptance-v1.json)
passed exit0: tool wall 0.8676149230450392 seconds and unittest 0.213 seconds
are distinct measurements. All 4112 postguards matched. Mocks establish no
live kernel ownership.

One fresh-watcher candidate operation, tool19501, completed0. Parent's
[finite candidate acceptance](evidence/stage3-i3-go-candidate-acceptance-v1.json)
(SHA256 `ba72b06a8e949f3a4a3faee054f47a66cdc2303d6c773236af3c18d599ba7c39`)
covers all ten cases, 37 requests, 116 boundaries, 330 spans and 2872 process
rows, with 477 inventory entries/381 regular artifacts. Parent accepted raw
13-key environment, Go root/tasks, own-PGID, FDs/current-pass ancestry,
admission/state/span inverses and actual final ECHILD for every case. No
retained owner remains. This is finite observation acceptance, not parity or
a universal atomic-snapshot/cleanup guarantee.

The [one selected unchanged v1 comparison batch](evidence/stage3-i3-go-two-sided-comparison-selection-v1.json)
[failed at M02 boundary0](evidence/stage3-i3-go-two-sided-comparison-failure-v1.json):
M01 matched; M03–M10 comparisons were then unrun. Original-v11 and d566
candidate records remain immutable; the owning M02 brief retains that failure
and its narrow implementation contract.

**Current completed v2 checkpoint.** Following the
[v2 preparation assignment](evidence/stage3-i3-go-observer-v2-preparation-assignment.json),
parent's [frozen preflight](evidence/stage3-i3-go-observer-preflight-v2.json)
accepted 5984 typed guards/5342 regular hashes, five authorized current
supersessions, 4107 retained old guard dictionaries, two capture-literal and
six wrapper inverse spans, 63 unchanged qualified bodies and 71 payload
entries. Source605/config472/scoped11/literal indexes and 1032 history rows
were verified. Parent corrected only its static owner-label/key-index
assumptions; no packet source, schema or guard predicate was relaxed.
The [separately selected mocked checks](evidence/stage3-i3-go-observer-pure-check-selection-v2.json)
[passed all 14 unchanged methods](evidence/stage3-i3-go-observer-pure-check-acceptance-v2.json),
actual exit0, tool wall 0.8490047678351402 seconds versus unittest 0.205
seconds; all 5984 postguards matched. Mocks prove no live kernel ownership.

One [separately selected fresh candidate operation](evidence/stage3-i3-go-candidate-capture-selection-v2.json)
completed native tool26988 exit0. Parent's
[all-ten finite candidate acceptance](evidence/stage3-i3-go-candidate-acceptance-v2.json)
(179223 bytes, SHA256
`341335ca821718b8c5aaf445dbb05ee089a40e73d17854de82714bd2f7cd146f`)
binds current e544 source/package, with 477 inventory entries/381 regular
artifacts, 2875 process rows and 1434 task/1251 process raw identity decodes.
All 37 requests, 116 boundaries and 330 lossless spans were accepted, including
the full 13-key environment, direct Go TGID/current tasks, own-PGID,
captured/inherited streams, fd7, ancestry and fake-Git identity checks.
Every case recorded actual final ECHILD with empty live/failure sets; no
retained owner or intervention remains. Decoded CLI exits for M01–M10 were
0,0,0,0,1,1,1,0,1,1; raw wait256 is distinct from decoded exit1.
Controller1672736/start1111592573 is a durable recorded identity, not a new
liveness observation. Native polling wall sum 16.872 seconds and
12:30:10Z–12:30:27Z second-resolution timestamps do not establish an exact
process start or setter performance. The retained watcher metadata typo
`yield_time_ms_ms` and nominal1000 remain distinct from the selected proper
`yield_time_ms` field; the record was not edited.

The [separately selected unchanged comparator batch](evidence/stage3-i3-go-two-sided-comparison-selection-v2.json)
[matched all ten cases](evidence/stage3-i3-go-two-sided-comparison-acceptance-v2.json)
(17293 bytes, SHA256
`3122259e18f4a0cebdee1607b2b8f31b9fbfa314c58eecb647d7667fb22a7057`).
Native tool59680 completed actual0 against distinct original-v11 Ruby and
accepted fresh v2 Go captures. All ten stdout records were exactly
`private complete correspondence matched` plus LF, with empty stderr;
49 raw artifact files, original478/candidate477 inventories and all 5984
postguards remained exact. Driver20.360140727832913 seconds and
outer21.111904667690396 seconds are verification timings only. Parent's initial
shortened stdout guess was refused and corrected to the exact source-main
literal in its checker; no comparator/evidence retry or change occurred.
M02's intermediate ordinary header mismatch resolves in this fresh e544
correspondence. All later plan/build/candidate/comparator outer files are
directly recorded, distinct from the earlier broader-check outer disclosure.

Comparator binary/source/tests/module, renderers and Normalize/Equal remain
unchanged. Exactly ConfigRoot, RunRoot, SourceRevision, Executable and
ExecutableSHA256 are excluded; FixtureSHA256 remains. TEMP bijection,
full-field/aggregate lossless inverses and the independent Running temporal
rule remain exact. No self-comparison, whitespace omission, reference/expected
copy, alias or regeneration was accepted. Installed116 is separately
accepted in the checkpoint below; the additional15 fresh candidate and
complete two-sided comparison gate is also accepted there. I2 real Nix/Git/editor/index/hooks/ctty/job-control/inherited-signal/
cancellation acceptance remains BLOCKED. No native String/multichunk-LF/encoding/
ambient-COLUMNS/all-input, malformed-consumer/nonstring/IO, loaded-feature,
compiled-image, kernel or lifetime guarantee follows. The frozen v2/v1 packets,
old source/records and guard dictionaries remain immutable; these current doc
hashes require parent acceptance before any separately assigned future
supersession. No further source, check, package, capture or comparison is
selected here.

**Exact subject and prospective private files.** Nominate a new, exclusive
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-go-temp-characterization-v1`
packet with separate absent candidate inner/outer evidence roots. Their literal
paths/argv must be frozen in its later manifest before parent preflight.
Derive it from frozen original
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-temp-characterization-v11`;
do not replay, adopt, overwrite or reclassify original records. Source owners
are only capture.py's finite bindings, Go semantic/task/request spans and
candidate result labels; one new `go_observer_guard_test.py`; a PATH-only
`oracle-wrapper`; README and derived manifest/guard/inventory/inverse/argv
envelopes. This is a controller specialization for ten literal cases, not a
general process framework or an application override.

Keep launch.py, tool.py, compare.go, compare_test.go, go.mod, every case/plan,
the 37 literal requests, 41 assets and closed write catalog byte-identical.
Keep capture.py's rendering, snapshot, admission, TEMP confinement/write,
response, boundary, span and process cleanup algorithms unchanged. Old mocked
tests/DATA/builders are retained history, not retargeted by rewriting fixtures.
No Go, Ruby, product helper, package, dependency, CLI or SDK source changes
belong to this private unit. The unchanged ordinary compatibility harness can
later cover installed116+15; its non-held Run/Setpgid launch has no pre-exec PID
publication seam and cannot replace this private dynamic-TEMP controller.

Use the accepted **fixture** wrapper
`/nix/store/qi1p41ai1xqxc8n3ns5jhy3gjzhz174x-confctl-go-prototype-0.1.0/bin/confctl-go-prototype`
(974B0555, SHA256
`c9ecdcf020910922fc34fb30f28e972e2c282df82b018c3722c423c68c86e6c6`)
as the reverse-byte oracle. Its hidden CLI is 4052384B0555, SHA256
`8ffdb0b3983b26aefa9fc6af4304c9ff9175da7298a1cc2b687e696123e1352c`.
Normal output
`/nix/store/zsb0sbzyss4a0v3g2imnkh87vihxh24p-confctl-go-prototype-0.1.0`
has the same CLI ELF but is not silently substituted for that wrapper.
The new hook ELF hash
`1df811dc75145e5d34a46016bbd47ee2eeca85e37c1857fa11a7473793c4e358`
differs from historical2b; equality is only between these two new outputs.
Guard the 688-byte installed helper
`adb419c26c58d62842ea8b8b2121c6aa476395a383d88de75e48dc4b8c38bdb4`,
its exact 607-byte body and 3d6 Bash `-p` interpreter, NOTICE and fixture
registry through the completed package receipt. The registry's installation
does not inject a registry environment variable. Buildinfo reports actual
Go1.26.5 without embedded VCS; immutable source/derivation/content proof binds
the package to d566, not an invented ELF revision string.

The wrapper has three PATH-normalization groups, each containing two literal
occurrences of the fixed compat-tools bin path. Replace only those six path
occurrences with this new packet's private bin path, retaining every other byte,
including shebang `1sr8rmx4v0v994lkbzhwc1f0qr1gxxs9-bash-5.3p9/bin/bash -e`,
`exec -a "$0"`, the exact fixture hidden ELF and literal argument forwarding.
Require whole-wrapper forward/inverse proof back to the installed 974 bytes.
No direct ELF relaunch, wrapper source-site insertion, helper override, shell
shim or ambient PATH component is permitted.

**Source provenance and script argv closure.** The nominated
[script-loader provision](evidence/stage3-i3-linux-binfmt-script-source-provision-v1.json)
is Linux commit `18ad16ce4a6b2714583fd1e1044c6ea8e53b3519`,
`fs/binfmt_script.c`, 4358B0444, SHA256
`81b0293a89908d56575f2b00b3550f927eb80714ef540f9634272bce56f9c656`.
Manifest 2093B0444 SHA256
`e3ba50ad33adef8c7d01ef26e43d5ca0f3a4386b244c2ad245a6bd0aa28987f8`
and all three source/query byte/mode records were independently checked for
this brief; Contents base64 equals the independently nominated Git blob and
canonical blob SHA1 `637daf6e4d4520f21d0cbfee242337f97e06d882`.
load_script removes the old argv0 and prepends interpreter, optional shebang
argument and script pathname. With the exact short, newline-terminated headers,
the wrapper nomination is `[BASH, "-e", private_wrapper, *case_argv]`;
the completed tool nomination is
`[PYTHON, "-I", private_bin/tool, *literal_request_argv]`.
Bash exec.def's `exec -a` then makes the Go root argv
`[private_wrapper, *case_argv]`, with exe equal to the installed fixture ELF.
These are source predicates, not observed compiled routes or running-kernel
patch equivalence.

The current application routes are internal/core/process.go:69–113 (direct captured
exec, explicit Env/Dir and Setpgid), internal/core/inputs.go:108–158 and
internal/core/engine.go:99–142 (literal captured requests), internal/git/commit.go
and internal/core/process_inherited_linux.go:90 onward (inherited commit), and
internal/core/process_inherited_jobcontrol_linux.go:187/382 (ctty selection and
installed sibling helper). Pin their exact d566 source-freeze rows; Process
SHA256 is `831f2bcbe24c4987ba3d85e1b5bd2d7497bada5202dc22cf26755daaf1bdab59`,
inherited adapter `e4207bede8de180d1457019e03d53b52de5515a2c5892213efc5e908b6936292`
and jobcontrol `fb1d304ca572bd3e5333f2a34534df3b8e80dd4d1a0c08c5f62d8c025a0a71d4`.
These routes use literal direct command argv and explicit os.Environ; no
additional sh -c selection or eval-specific shell is predicted.

Retain the already furnished kernel fork/exit/proc-array/exec/pidfs manifests
and selected Bash variables.c/execute_cmd.c/exec.def proof. Pin the read owners
under Go1.26.5
`/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src`:
os/exec/exec.go, os/exec_posix.go, os/pidfd_linux.go,
syscall/exec_linux.go, syscall/exec_unix.go, syscall/env_unix.go,
runtime/os_linux.go, runtime/proc.go, runtime/signal_unix.go,
runtime/runtime1.go and runtime/netpoll_epoll.go. Package build selection,
source semantics and running-image behavior are separate claims; neither
matching version names nor a successful mock collapses them. No further
finite source delegate is missing for this design. A preparation-time
contradiction must return to lead rather than extend the source search.

**Held root, completed roles and diagnostic-only transitions.** Reuse
launch.py unchanged: controller-owned fork, child setsid/chdir, exact cleared
launch environment, three inherited pipes, independent PID/start/pidfd binding
while held, then exactly one release. The direct CLI PID remains the same
through Python launcher, wrapper interpreter and Go exec; SID==PGID==PID,
tty_nr==0, unchanged credentials/root/cwd/private namespace and held stream
identities. Parent/controller itself stays outside that session and is the sole
subreaper/wait owner. No controlling terminal is allowed independently of
stdout non-TTY. The Go commit route opens /dev/tty; the exact no-ctty errors
must select its existing direct Cmd.Wait path, so no relay/helper role is
authorized. Any helper or unexpected shell at request time is a failed case.

Replace the Ruby semantic root with `go-cli`, exact installed ELF and wrapper
argv0. Keep a monotonic completed-Go marker. The finite adjacent root edges are
held Python -> exact Bash `-e` wrapper -> exact Go ELF. Only an already bound
root/open pidfd/unchanged start and all retained stable private fields may
produce a CLIExecObservation for empty argv or exact predecessor argv with
the nominated next exe. Preserve raw and last fully validated identities;
no reverse/skip edge, chained partial, unknown nonempty argv or changed
credential/parent/session/group/root/cwd/namespace is allowed. A complete later
Go sample does not retroactively validate a partial. Every incidental tag has
no role, FD, task traversal, request path, admission, signal or reap authority.
The request must still find a complete current Go root; a diagnostic tag cannot
be substituted or waited out.

Completed leaves are only exact pinned Python/-I/private-bin nix or git and
the finite literal row (one validated dynamic TEMP operand where specified).
They have PID==TGID, PPID equal to the Go TGID, PGID==their own PID, same private
SID, no ctty and exact credentials/root/cwd/namespaces. There are 34 Nix and
three fake-Git requests, zero admitted SSH requests. Keep blocked SSH bytes;
an SSH child/request fails rather than acquiring a successful role. Remove
Ruby fork-copy, sh -c and source-eval-shell roles from candidate semantic
selection; do not copy their environment or ancestry assumptions.

Two Go child routes require explicit source annotations without successful
role authority. Ordinary fork-before-exec has the Go ELF/root argv before
the eventual tool exec and may show the caller PGID before Setpgid makes it
child PID. Separately, os/pidfd_linux.go's ensurePidfd/checkPidfd can reach
syscall/exec_linux.go's checkClonePidfd: an immediate-exit
CLONE_VM|CLONE_VFORK|CLONE_PIDFD capability child with no SIGCHLD exit flag,
consumed by the Go parent with WCLONE. This is a conditional source route,
not a presumed observed probe. Neither transient can enter semantic nodes,
nominate descendants, satisfy startup or authorize cleanup from executable
matching. If encountered in a request pass it remains raw diagnostic evidence
and the incomplete semantic path refuses. If later actually adopted, only
the unchanged exact kernel-child/terminal or live cleanup branch may bind it.
No worker/probe pidfd or signal authority is added by its nomination.

**Task nomination and current-pass proof.** Add one bounded Go-task reader
used only from semantic request traversal of the freshly completed Go root.
Keep the old children(parent) implementation for controller/ordinary leaf
traversal and abort/drain consumers. Do not change it globally or call the Go
reader from cleanup. Refresh the complete root first, with owned open pidfd,
exact PID/start/ELF/argv/UIDs/GIDs/SID/PGID/ctty/root/cwd/namespaces and semantic
FD/env checks; record the pass identity. Enumerate only
/proc/<that TGID>/task. Every returned entry must be a unique positive TID
with raw stat/status and literal children bytes, never a pathname outside
this subtree. Decode stat identity/start/parent/group/session/ctty and exact
status Pid/Tgid/UID/GID/TracerPid/Threads/SigBlk/SigIgn/SigCgt records.
Require Pid==TID, Tgid==the bound root, start>0, matching private credentials,
SID/PGID/ctty/namespace/root/cwd, PPID==the refreshed root's PPID and no tracer;
bracket each children read with that TID's identity reread and retain both raw samples. Record each thread's
signal fields independently. No mask whitelist, aggregate delivery inference,
repair or equality of all thread masks is permitted.

Refresh and revalidate the root after the bounded task pass. Preserve every
task record and its TID/start/children nomination in a pass-local side record;
do not put TIDs into process nodes, run them through private()'s PID==TGID
predicate, open worker pidfds, or target workers for cleanup. All returned
tasks must be processed; missing, malformed, reused, foreign, permission-denied
or changed task/root identity fields fail the pass. Raw mask/state/Threads
changes are retained independently, not treated as a required stable signal
snapshot. Threads is a sampled field, not
a count proving every lifetime task was enumerated. No repeat pass, settling
delay, empty-list completion rule or universal short-lived-process census is
claimed.

The source distinction matters: fork.c attaches a process to the forking
task's children list, while pid.h reports that parent's TGID in child PPID.
Each nonzero child token must therefore carry the exact nominating TID/start
and current-pass Go TGID/start separately. Reject duplicate/reparented
nominations. The semantic parent node is the complete Go process, not the
worker TID. Require each child sample's PPID==Go TGID plus the task-side
nomination; PPID alone or a pending socket is insufficient. array.c explicitly
does not provide an atomic enumeration across unlocked intervals. Source
parentage plus sequential samples bounds acceptance; it is not a membership
snapshot or proof against lifetime interference.

Preserve observe's invalidation of the previous pass and parent-before-child
order. Extend only the semantic parent-proof side record so both fresh
register samples recheck the same active pass, complete parent PID/start/open
pidfd and task nomination. A stale task/pass, mismatched parent, changed start
or partial record cannot be replaced by an earlier sample. On final peer
refresh, both leaf samples retain this exact direct-Go proof, and the root's
two samples retain its direct-controller proof. Recheck the root/task identity
bindings required by that pass before returning the peer; failure returns no
basic identity. Do not add another protocol handshake or incidental full
sampling to the pump.

**Environment and descriptors.** launch_environment remains its exact
12-key cleared map: HOME=case run/home, TMPDIR=run/tmp, PWD=config root,
PATH=new packet/bin, CONFCTL_TTY=0, NO_COLOR=1, PAGER=empty, LANG=C.UTF-8,
COMPAT_CASE=the SAME absolute original-v11 cases/Mxx.json pathname,
XDG_CACHE_HOME=config/.cache, CONFCTL_PRIVATE_CONTROL=the new private control
directory and CONFCTL_PRIVATE_CASE_SHA=the unchanged case bytes' hash.
Retain byte-identical case copies/inventory, but main must call one_case with
that guarded original case pathname; changing the path of identical case
bytes would change an ordinary event field outside run-root normalization.
Plans/assets remain byte-identical and resolve through the new packet.
No operator environment, registry variable or additional product option is
inherited.

The completed Go root and every completed leaf require exactly these 12 keys
plus SHLVL=0, with exact values: **13 keys**. The fixed wrapper's Bash export/
SHLVL/exec route and explicit Go os.Environ support that finite prediction;
there is no intervening Ruby/TTY chdir shell. GEM_HOME, GEM_PATH, RUBYLIB,
OLDPWD and underscore must all be absent. No evaluation-specific OLDPWD,
per-tool underscore, M10 Ruby 16-key branch or environment normalization
carries over. The held Python sample still has the 12-key launch map; wrapper
transition samples are not silently certified as completed-Go 13-key records.
Check root and leaf whole maps on complete semantic samples and at peer
refresh; do not learn expected values from the request or observed environ.

Keep proc's complete FD enumeration/read-error policy unchanged. The root's
fd0/1/2 must equal held launch pipe target/stat identities. All leaf fd0/1/2
must be pipes with the correct per-row relationship, in addition to actual
tool.py stdin-mode evidence. For the 36 captured rows (34 Nix, M10 clone/log),
Process creates an empty-open stdin pipe and distinct stdout/stderr capture
pipes: each leaf endpoint identity must be represented by the corresponding
currently observed root pipe, the three pipes must be distinct and separate
from root fd0/1/2. Match target and device/inode/type, not a guessed numeric
root FD. This records paired sampled identities; access direction follows the
guarded source and actual stdin observation, not an invented fdinfo proof.
For the single inherited M10 commit, leaf fd0/1/2 must equal the held root
fd0/1/2 exactly and stdin is empty-eof. Repeated literal retry rows share their
captured class; they do not grant a different plan index or attempt. The
unchanged admit owner still checks the authoritative next row and full argv.

For every admitted leaf, fd7 is independently the exact retained private
control directory identity opened by unchanged tool.py with no-follow directory
checks; it is not inherited via Go ExtraFiles. Keep all other FD observations
and existing no-terminal/private-control leakage checks. Root epoll/eventfd/
pidfds and numeric descriptor allocation are recorded without inventing fixed
FD roles. No omitted FD, tolerated permission error or old descriptor cache
can complete a request. The leaf blocks before response/write, but the Go
runtime can still alter tasks/FDs: this is a source response barrier, not an
atomic or stable proc snapshot. A first pass may refuse; the design supplies
no automatic retry or claim that every finite run will succeed.

**Consumer and cleanup domain audit.** Preserve common private() exactly:
complete process identity, PID==TGID, private SID/no ctty, credentials,
namespace/root/cwd inode boundaries, full FDs and control-directory leakage,
with its original direct/adopted parent rules. It currently has no root-PGID
or 13-key environment predicate. Introduce the new Go PGID/env/stdio checks
only in semantic request validation, inside the existing optional current-pass
parent-proof branch on both register samples and in request_complete/peer.
Keep the absent-parent-proof binder statement/control path and every
semantic=False branch byte-identical; role specialization is separately owned
and is not claimed to preserve Ruby semantic-role outcomes. An implementation
may not move these predicates into shared private(), proc(), basic(), children()
or the abort classifier and then claim cleanup's accepted domain unchanged.

In particular, the leaf PGID==leaf PID rule differs from the Ruby topology.
Do not require root PGID of leaves, and do not constrain an actually adopted
cleanup-only child to a completed leaf's PGID/env/argv. Cleanup does not grant
semantic admission; its existing sole-private-tree/kernel-child identity
boundary owns that decision. Its closed per-case root/control/namespace
origin is preserved, not replaced by trusting an env nonce from the child.
Unknown executable/argv at a request remains fatal even if failure cleanup
later obtains independent kernel-child authority for that PID.

The concrete consumer map, relative to frozen v11 capture.py, is:

- Bindings/launch_environment:265 and Tree initialization:457 select the exact package,
  wrapper, original case path and Go completion marker. proc/basic,
  bind_launch's lifetime binding and common private remain exact.
- role:550/cli_exec_observation:587/observe_cli:655 specialize the three root stages and
  completed direct tool roles. Partial returns are consumed only by observe
  as diagnostics: never nodes/edges/task parents or basic()/admit inputs.
- A new semantic Go/task helper and bounded register semantic-only spans
  provide first/reread checks at register:714–770;
  request_nominated:806/request_complete:815/request_refresh:844/
  observe:853/peer:904 carry the current-pass task-to-TGID proof and
  per-row env/pipe rules. request_handle and actual pidfd lifetime checks
  remain strict; no task handle substitutes for a process handle.
- request_owner, request_edge's complete TGID parent relation and both parent
  proofs remain mandatory. peer returns basic(value) only after the complete
  root/leaf path and exact full environment/fd7 checks. admit then retains
  credentials, literal request, index/operation/attempt/TEMP/CWD/stdin and
  confinement checks before every write/reply; no partial leaks through it.
- one_case:1317/main:1544 change only case pathname/package source_revision,
  candidate-only status/output labels and fixed evidence-root bindings.
  Keep contract_revision, schemas, timing definitions, pumps, pipe ownership,
  request/response/state/boundary order, leaf terminal-ready handling,
  span construction and failure paths exact.
- abort_refresh_failure:672, AbortRefreshFailure, peek:952/reap:962/
  signal_child:989/drain:1064/retained_live:1099/close:1130 and all their default call paths remain exact.
  semantic=False uses common private and actual direct/adopted kernel-child
  proof, not semantic Go predicates or task enumeration. A transient child's
  source annotation never bypasses that proof. basic only projects already
  accepted complete semantic records; comparator peer PGID is not a
  root-PGID assertion, so the actual leaf PGID remains in raw admissions.

The abort owner's first nonconsuming P_PIDFD terminal peek, retained probe
lifetime, exact second peek only after the existing typed failure, strict
terminal reap-only handling and __WALL semantics stay unchanged. A
permission/read error is not a terminal event. No event on the typed second
peek or failed ownership retains refusal/live ownership. A nonterminal first
peek still requires the original complete live/kernel-child proof before a
signal; it does not become an unconditional refusal or permission to signal.
Go reaps its children until actual kernel adoption; controller cannot wait for live grandchildren. No task-list sample,
pidfd readiness or empty membership set substitutes for actual final P_ALL
ECHILD. Normal exit with unexpected remaining children still fails. Abort
TERM/grace/KILL remains individual proven direct/adopted pidfds only; no
caller group signals, new signal, parent-death guarantee or production
containment policy is introduced. Preserve complete failure diagnostics and
retained_live's persistent handle if drain is incomplete. Oldv6/v8 releases
are history and provide no authority over a future candidate controller.

**Frozen proof, guard tests and later execution gates.** Later preparation
must inventory complete source604/config472/scoped11 and both actual index
bytes/entries from the parent-accepted d566 freeze, installed normal/fixture
content, pinned Python/Bash/Go/helper/source delegate identities, original-v11
receipt/cases/plans/assets/raw provenance and all retained packet histories.
The immutable source-freeze SHA is
`1ad2c7d869c7d5d95475aa1339f8d391683aca904e1f450ab07c1656fb3eb2ce`.
Historical source2b/config0c/601 and package116 remain provenance, not the new
candidate binding. Guard regular bytes, modes, lstat types, links and
directories explicitly; a runtime socket has type/ownership metadata, not
invented byte content or a content hash.

Publish literal old/new owner spans, full file hashes and reversible byte maps
back to v11, including the complete wrapper inverse to the new fixture
wrapper. Show every unchanged body/default path, not just a function name
or AST shape. The semantic register additions must disappear exactly under
the inverse and leave its default/semantic=False consumer behavior intact.
Identify task side-record keys and all consumers; keep them outside the
capture/wire/comparator schemas. No broad role or environment dictionary
rewrite may obscure the concrete three-stage chain or 13 fixed keys.
The future new packet may refresh exactly the two current design-document
guard rows only after parent accepts these completed doc hashes. Preserve
complete old dictionaries and frozenv11 current-at-that-time records; no
old-path edit, duplicate contradictory current claim or reference copy.

Author the one isolated guard file against the actual candidate controller
with finite synthetic data and mocked handles, without running it during
preparation. Cover all adjacent root edges, rejection of backwards/skipped/
unknown argv and chained partials; nonleader TID children with semantic TGID
parent; foreign/reused/missing task, stale pass/root/parent and both register
samples; transient/probe noauthority; correct captured/inherited streams,
pipe swaps/aliasing, root mismatch and fd7 mismatch. Cover each missing/extra/
changed environment key, borrowed Ruby/GEM/underscore/OLDPWD, held12 versus
completed13, permission/malformed/partial refusal and no pending-socket
authority. Assert that these failures produce no admission/write/reply and
that no partial enters nodes, task traversal or basic.

Also exercise the unchanged semantic=False/kernel-child/typed terminal
fallback consumers with a Go-shaped adopted identity whose PGID/env differs
from successful leaf predicates: a genuine terminal event is reap-only;
live signal authority still requires the complete original private/kernel
proof; no event/ECHILD on the typed fallback, unclassified read/permission
failure or unowned identity retains refusal as before. Check normal-leftover
failure and retained_live ownership without actually signalling, reaping or parking a process. Mocked pidfds and
wait events do not prove live kernel ownership, finite cleanup or running-image
equivalence. Preserve old test bodies/DATA/assertions; do not retarget their
Ruby coupling or silently rerun the old suite as new Go coverage.

Parent must inspect full frozen source, guards, inverses, every changed and
unchanged consumer/default path, syntax/AST and persistent launch-handle
ownership before separately selecting focused synthetic checks. Then a fresh
authorized watcher may be selected for one finite candidate M01–M10 capture
in the exclusive no-ctty fixture, serial stop-first-failure with full outer/
inner streams and raw task/process/FD evidence. No automatic outer kill,
retry, warmup, output adaptation or extra case is part of this brief.
Parent independently accepts actual roles, all raw requests/results/state/
spans and each final ECHILD before any comparison. A failed pass or incomplete
cleanup is a finding, not a reason to widen permissions or role authority.

**Two-sided comparison and readiness.** Keep compare.go SHA256
`467916f684658ef99f74b3880d4f0d2d155cc3e03eddc7cfa00bcb05bb7930e1`,
compare_test.go
`b3c660bf5c04d0236f1933131b0d7837c30b3bca29aa416bf4d7ab270988c62f`
and module
`954ccff5e6a4f8e23e8b1f68ea9cf4fd23c23fcb3fdc15b530676a95ab1de9bd`
unchanged. Later invocation is CASE PLAN ORIGINAL_V11_CAPTURE
DISTINCT_ACCEPTED_CANDIDATE_CAPTURE, bound to the actual installed package,
case/plan/asset hashes and both raw lossless span proofs. validateCapture/
project/compareRecords check their existing schema/result/state constraints;
they do not independently certify task ancestry, so candidate raw process
acceptance remains separate. Normalize/Equal retains exactly ConfigRoot,
RunRoot, SourceRevision, Executable and ExecutableSHA256 exclusions.
FixtureSHA256, ordinary bytes, causal request/attempt order, TEMP bijection,
retry identity and independent Running <=j / corroborated adjacent j+1 rule
remain exact. No self-comparison, new omission or reference regeneration
supplies candidate parity.

M10 may compare the entire finite fake clone/log/commit sequence and actual
candidate CLI message/error/lock state. Literal fake responses are not real
Git status or actual hook/editor/index/terminal/cancellation evidence. This
private no-ctty fixture does not change the full experimental public contract
or unblock I2. No dependency, migration, persisted schema, default/pin,
deployment or host requirement is introduced. Ruby stays the operational
recovery path without automatic rollback/reset/repair of partial setter state.

The v1 contract above and its exact-head evidence remain historical; the
current v2 checkpoint records accepted e544 observations and ten-case private
correspondence. Their finite limits still apply: sequential task/FD reads may
fail with a blocked peer, enumeration is not atomic, unknown ownership or
permission failure may retain the controller, and source/kernel behavior is
not attested by version names or mocks. Installed116 is separately accepted;
the additional15 now has separately accepted ordinary fake-tool comparisons
below. Real optional-commit acceptance and readiness remain pending or blocked. No new packet or execution
is selected here.

### M02 final arguments log layout: implementation and verification brief

**Completed implementation and finite correspondence checkpoint.** Lead's
[M02 disposition](evidence/stage3-i3-go-M02-log-format-disposition-v1.json)
(SHA256 `076c5afca94bb6a4305842bdf26f6252d58539c14be096f265aef1982608a7e3`)
became the two-owner [accepted source unit](evidence/stage3-i3-go-M02-log-format-source-inspection-v1.json)
at `e544c3dfef54fe2b58f434912b3181b4201f46a5`, private parent893e663,
configuration0c. The detailed source/verification brief below is preserved as
the historical pre-authoring contract; its prospective commands are not
newly selected operations.

Parent accepted [all four final review lanes](evidence/stage3-i3-go-M02-log-format-final-review-report-v1.json)
with no Blocking/Important or source findings. The sole Advisory concerned
coordinator wording of A, corrected in a
[separate disposition](evidence/stage3-i3-go-M02-log-format-review-wording-disposition-v1.json):
A counts array tokens/brackets/comma-space; the final hash brace is separate.
The sent assignment and reviewed preimage were preserved; source, tests and
their boundary semantics did not change for that wording correction.
Full14 core commits/final430 paths and configuration4/final12 paths retain
the no-obsolete-stream/NO-MIGRATIONS conclusion and supported raw CLI/SDK/
normal Ruby consumer/pin contracts.

Parent accepted [all seven broader actual checks](evidence/stage3-i3-go-M02-log-format-broader-acceptance-v1.json):
root Go test/vet/race, separate compat test/vet and default Ruby RuboCop/RSpec.
The [outer disclosure](evidence/stage3-i3-go-M02-broader-outer-disclosure-v1.json)
limits that evidence precisely: direct stage raw stdout/stderr/status and
guards support acceptance; manually projected outer stdout is not the original
pipe stream. Recovered native text is retained and labelled separately.

Completed [exact-head package plan](evidence/stage3-i3-go-M02-package-plan-acceptance-v1.json)
and [package/content acceptance](evidence/stage3-i3-go-M02-package-acceptance-v1.json)
bind source605, helper/NOTICE/registry, ELF and closure141 to e544: normal
`/nix/store/vhknv5969mr15rwzwx6a7gpn0psjyxgz-confctl-go-prototype-0.1.0`
and fixture
`/nix/store/769cd3xmk5ans9g8c2707d8v8srd5khf-confctl-go-prototype-0.1.0`.
Parent's source/config/index postchecks remain exact. The fresh v2 observation
and actual all-ten match receipts in the preceding checkpoint now establish
finite private no-ctty fake-tool correspondence, including M02 boundary0.
The old d566 package/candidate/failure records remain exact historical evidence.
Installed116 and additional15 now have separate accepted evidence below.
Broader native String/LF/encoding/ambient-width behavior, real-tool/I2
acceptance and production readiness remain unaccepted.

**Observed boundary and immutable oracle.** The
[comparison failure](evidence/stage3-i3-go-two-sided-comparison-failure-v1.json)
(SHA256 `d339b4c17f00a359eae1334a6c33f0dfbd94acd239a243217b6d5d9aa2a059f7`)
records M01 agreement, M02 `boundary state 0` and M03–M10 unrun. The 14
completed batch artifacts were independently read/hash/mode checked during
source assessment. Parent's 4112 postguards and complete candidate inventory
proof remain attributed; no new runtime verification is claimed here.

M02 boundary0 is request0/admission, before the first settings response.
Its original/candidate log prefixes agree after only the existing explicit
GLI address mapping. The original final field is exactly:

```text
 arguments:
  ["{beta,alpha,beta,gamma,delta}",
   "os",
   "fedcba9876543210fedcba9876543210fedcba98"]}
```

The Go header has the same three inspected strings/order inline. The regular
log is removed after successful completion, so the final-observation comparison
alone does not expose this intermediate header. This is an owning formatter
error, not a new normalization allowance, a changed plan, or a setter-state
failure.

The raw original boundary is
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-temp-characterization-v11-original-inner/M02/boundary-0.json`,
4885B0600, SHA256
`14df83d87a10b59a1457be6e90023973840179e111adbc349a72680eefba4cab`;
its regular0644 log field SHA is
`68c235a1c4f8a611c5187fccf36dd23af98ad41716c52640414e7f7b6fae2573`.
The original capture SHA is
`ee1023c20284e3051da2a5c56a113c8b1a3fc4670949eb494124a3fc1c9e8f91`.
The candidate sibling is under
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-go-temp-characterization-v1-candidate-inner/M02`:
boundary0 4875B0600 SHA
`ff40611f591fda9110cc44a6c49330744f7d94ba21bb3ebe490142fd4b055f89`,
log field SHA
`8ed9d9d724c0b028c45ed18456c49d23da91f8ce7821ecfce94442508221a480`,
capture SHA
`a16052937cd1ca8a11e285044a0cff4392eb5a9c54b43174171cfd8599e07dc8`.
Keep all those bytes and source bindings unchanged.

The full original header, through its final LF and before the first Running
line, has SHA256
`0bb8508fd5ce900c0ce360df3f8a6faa0ac7134eea912ebf8de63d1630850cc3`.
The new unit test may carry that independently captured literal header and its
hash inline, then substitute only its exact repeated GLI parent address with
the existing Go literal address for comparison. Do not derive the expected
header from the new helper, copy candidate output, generate a new accepted
reference, or omit ordinary header bytes.

**Exact source rationale.** Immutable original source root
`/nix/store/5m2n2m6ipnfmlnzybwibdymh53xa80gq-687gh0mm2wkglzjadgchdnymam67jm9a-source`
owns `lib/confctl/logger.rb:39,105–113`, SHA256
`411807c834b088e470536b86e138b6d6949ad9a7e2fafa8d94ee5ec6af8b3217`:
Logger passes its regular File to PP.pp with no explicit width, with arguments
last in the ordered hash. `lib/confctl/cli/command.rb:6–24`, SHA256
`3dea0727a68ee472cf170a00c4ba368121eb99351d6c5e76366b7d341f02f5d0`,
logs before the handler and closes/unlinks a successful non-kept log.

Under the exact runtime default source root
`/nix/store/pnyd647xzsszp5r6vicpsl7q9fsz5xyk-ruby-3.4.9/lib/ruby/3.4.0`,
`pp.rb` is 18797B0444 SHA256
`acf148b89d9a56ceca8b37776c9d05630a6ea42de08e2a0ed47327a3a80f87d7`;
`prettyprint.rb` is 16310B0444 SHA256
`e926cbf1f2d08782859d3bfe1fe70ab859d1530f278c632b7771bfd86e8ba443`.
The corrected owning anchors are PP width_for78–88/pp99–105,
pp_hash/hash_pair291–321, Array401–407 and String501–514.
PrettyPrint162–195/226–258/279–285/463–475 own buffer fit, text width,
break/group nesting and outermost-group selection. These are guarded source
nominations, not new loaded-feature/compiler or running-image attestations.

For the fixed regular-file fixture without COLUMNS, width_for selects 80−1=79.
The arguments hash value has a breakable after its key, with indent2 when
broken. The nested array independently groups its comma breaks, indent3.
Text uses rendered string character length; closing bracket and final hash
brace still participate in the pending fit. Equality fits because the source
breaks only when accumulated width exceeds 79. An indivisible inspected token
may overflow; the source does not split it arbitrarily.

**Two owning files and private interface.** The source base is exact d566.
Only `internal/core/log.go` (5975B0644, SHA256
`465752c55ea64ede69362a3db0764e29813a7a19cce49839f0260a27e76813e2`)
and new `internal/core/log_test.go` are prospective owners. The latter path
is absent at this base. Add private
`inputLogArgumentsField(arguments []any) string` and only the standard-library
`unicode/utf8` import needed for character counting. Its sole production
caller is LogInputUpdateCLI's tail at line193; LogInputSetCLI:198 continues
delegating unchanged. The caller's existing construction supplies strings in
invocation order. The helper is not a generic object formatting API.

The helper inspects each argument using unchanged rubyInspect, retains those
token bytes/order, and assembles the complete final-field suffix including
the preceding comma/newline and closing hash brace/LF. It does not parse or
split an inspected token by commas or escape sequences. Let A be the character
count of the flat array, including brackets and comma-space separators, using
`utf8.RuneCountInString` over the existing rendered tokens/assembled array.

- A≤66: preserve `,\n arguments: ` followed by the flat array and `}\n`.
  This is 12+A+1≤79; the final brace counts.
- A=67..76: break after `arguments:`; next line starts two spaces and the
  entire flat array, followed by `}\n`. Its fit is 2+A+1≤79.
- A≥77: also break the array's comma group. The first line starts two spaces
  plus `[` and the first token; each continuation starts three spaces.
  Commas remain after preceding tokens, and `]}` follows the last token,
  then LF. No added break after `[` or before `]`; empty/single-element
  arrays have no comma break to invent, and a long token can overflow.

Use the 79-column final-field context, not M-case names, argument byte length,
terminal display width, live terminal queries or an ambient COLUMNS override.
M02 A=83 explains its observed two breaks. M01 A=43 remains inline and its
comparison already matched. M03 A=63 and M05/M10 A=66 predict inline, the last
two exactly at 79; their comparisons have not run. Source-derived widths
are not additional accepted original observations.

Everything preceding that tail stays exact: command/options/default/title,
explicit encounter and alias grouping, parent depths/addresses and order.
Keep sibling log functions, Set-to-Update delegation and model.go/rubyInspect
(SHA256 `4bdf343248ef902716aadd3e143155ace0d4eab3a0e033da4d469cf0d3204f01`)
unchanged. No parser, setter, selection, codec, process/helper, SDK,
dependency, package policy or CLI availability change belongs to this unit.

**Token and ambient limits retained.** This corrects array layout over the
existing rendered atomic tokens; it is not a Ruby String#inspect or general
PrettyPrint implementation. String501–514 has a separate self.lines/multiple
chunk ` +`/break group route. Actual multi-chunk LF and single-trailing-LF
native/source-path behavior, arbitrary encoding/control/interpolation spelling
and ambient COLUMNS parity remain explicit gaps. A literal backslash+n is
not an actual LF. Tests may establish preservation/layout of existing tokens,
but must not label it Ruby multiline equivalence. No previously accepted
input is rejected, rewritten or assigned a new public restriction.
Lead explicitly leaves native string.c unprovisioned and unnecessary for this
narrow unit; no serializer extension or extra source search is selected.

**Actual-code quick verification, later assignment only.** Add focused tests
in the new file; preserve every existing test/reference byte. Parse finite
invocations with the actual registry and invoke Engine.LogInputSetCLI and
Engine.LogInputUpdateCLI against disposable regular logs, then read the full
header before normal success would unlink it. Cover both root and nested
parent depths, without invoking Nix/Git or recreating the formatter as the
only test oracle.

The finite test obligations are:

- Exact full M02 observed header, independently bound as above; original
  quoted operands/order and every prefix/option/default byte must agree.
- M01 short header and the retained five update PP extracts unchanged.
  Exercise both actual logger callers, empty/one-element arguments and both
  parent-depth contexts; declaration and invocation data remain unmodified.
- Literal source-predicted expectations at A=66,67,76,77, including a case
  where the final brace alone changes the fit; equality, indent2/indent3,
  comma placement, final `]}\n` and indivisible long-token overflow.
- Quote/backslash/control and valid multibyte rendered tokens that distinguish
  character counts from raw byte/display widths, without changing inspection.
  Keep literal backslash+n distinct from actual LF in test inputs and labels.
  Any actual-LF preservation test establishes the existing atomic-token path
  only, not Ruby's multi-chunk or single-trailing-LF contract.
- Retain actual update parsed-alias/default/original PP and explicit encounter
  tests, setter help/arity/PP tests, and core/CLI log/error regressions. The
  existing116/nonmutating15 guards are regression coverage, not new long-args
  assurance. No expected/reference regeneration or copied self-comparison.

Prospective focused test names are `TestInputLogArgumentsM02ObservedHeader`,
`TestInputLogArgumentsShortHeaders` and
`TestInputLogArgumentsLayoutBoundaries`. In the repository's already cached
experimental Go1.26.5 environment, the later selected quick commands are:

```sh
nix develop --offline --no-write-lock-file .#experimental --command env GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local go test ./internal/core -run '^(TestInputLogArguments(M02ObservedHeader|ShortHeaders|LayoutBoundaries)|TestInputsUpdateLogParsedAliasDefaultsOriginal|TestInputsUpdateLogExplicitEncounterOrderAndAliasGrouping|TestInputsSetMainHelpArityLogAndPP)$' -count=1
nix develop --offline --no-write-lock-file .#experimental --command env GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local go test ./internal/core ./internal/cli
nix develop --offline --no-write-lock-file .#experimental --command env GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local go vet ./internal/core ./internal/cli
```

These commands are a verification brief, not execution approval. Missing cached
inputs/toolchain must be reported, not fetched or replaced. Known quick checks
may be inline after assignment; uncertain duration belongs to a fresh selected
Luna/low watcher. Intended functional-fix commit and mandatory declared hooks
follow the quick checks; parent owns its commit mode/assignment. Independent
affected final review follows the completed intended commit, with exact
base-to-head/inverse scope and retained history/no-migration conclusion, before
longer regression. Broader root test/vet/race, separate compat test/vet and
default Ruby RuboCop/RSpec are later fresh-watcher selections, not reruns here.

**Reversible scope and source/package gates.** The implementation must publish
literal before/after spans and whole byte/mode hashes: restoring old tail
line193, removing the helper/sole new import and deleting the new test path
must reconstruct the exact d566 log.go hash above. Prove all preceding/sibling
owners and old tests unchanged. Source inventory is expected to become605:
one existing owner changes and one test path is added; protect all other603
current paths plus config472/scoped11, HEAD/index and all immutable original/
candidate/packet/reference histories. No old guard or packet is edited;
any later current-doc guard supersession requires parent hash acceptance.

After source/quick/commit/review/broader acceptance, the changed head needs
its own normal/fixture package, ELF/content/closure proof and a distinctly
guarded fresh candidate capture binding. Existing d566 observations cannot
be adopted as changed-head results. Parent must accept that candidate's
actual records before separately selecting a new two-sided comparison
against immutable original-v11. Installed116+15 also remains pending.

Keep comparator binary SHA256
`be4e41c98a72a1bfb00be8ee17a32d9997dae69eddc08061a6020e7701928f75`,
source/test/module identities from the observer brief, exact five identity
exclusions, FixtureSHA256, TEMP bijection and independent Running causal rule
unchanged. No global whitespace/log normalization, span/protocol/schema,
renderer/environment/plan/asset or cleanup change can make M02 disappear.
All old failures and accepted observations remain immutable historical evidence.

This changes no migration, on-disk setter state, normal Ruby default or
recovery policy; prior successful setter replacements are not rolled back.
The experimental CLI remains complete, including commit options. Current e544
is coded, quick-checked, committed, reviewed, broadly checked, packaged,
candidate-observed and finite-compared as recorded above. Fake no-ctty M10
does not prove real Nix/Git/editor/index/hooks/ctty/job-control/inherited-signal/
cancellation agreement; I2 remains BLOCKED. Installed116 is separately accepted
below, as are the additional15 ordinary fake-tool comparisons. Readiness
for use, default replacement, merge/deployment and lifecycle acceptance remain
separate pending gates.
No new source, packet, check or runtime operation is authorized by this status
reconciliation. The session remains open, unmerged and not production-ready.

### Additional fifteen ordinary installed setter observations and comparison

**Current additional15 checkpoint: fresh candidate observations and all15
complete two-sided comparisons accepted.** Product
`e544c3dfef54fe2b58f434912b3181b4201f46a5`, private product parent893e663/config0c
remain unchanged. P4 private root
`c1ee71bbc5bebd2cc3cc14b3061339e999fd34d2` is coded, frozen, quick-checked and
independently reviewed. Parent's [source preflight](evidence/stage3-i3-installed15-source-preflight-v4.json)
(SHA256 `7605c308199ae5becab86e4cadbb6cf151f2b86817912cc45bac5fdcecd7f4bc`)
verified12830 guards/11333 regular hashes,10801 retained P3 dictionaries,
two accepted document supersessions, exact forward/inverse source proofs,
all18 other recorder bodies and five old accounting methods. The private
raw staged/post index bytes differ by the recorded TREE extension; entry/stat
equality is distinct and retained. Parent's checker corrected its own
namespace-literal assumption without a packet/source change.

The [quick acceptance](evidence/stage3-i3-installed15-quick-acceptance-v4.json)
(SHA256 `728c8eb403e137e2c2b43744c63fbeb2bae5e07d4a63468ea98e908d819ad528`)
records six stages exit0,13 Python methods, actual read-only wiring against
three accepted-original datasets, offline Go tests/build/buildinfo and all
12830 postguards exact. Wiring produced eight proofs per evaluation case
and nine exact byte1/0600 counters without recapture or Expected access.
The [affected step10 final review](evidence/stage3-i3-installed15-v4-final-review-report.json)
(SHA256 `26a5adcc7b2ce0cd7c1b3a778b772be03589fe51f8f6b239b05454f891890294`)
by retained reviewer0/Sol/xhigh/read_only found no findings in all four
lanes. The one11-path private root, unchanged complete core/config history
and NO MIGRATIONS conclusions are retained. I15-F1's step9 closure is
unchanged; neither mocks nor source review establish live kernel ownership.

Parent then accepted the [fresh entire15 E2/O2 capture](evidence/stage3-i3-installed15-candidate-acceptance-v2.json)
(SHA256 `ff1e906911e02f8f36f5b18c7e0d4f2345d059b7855e6e4ac5a53b1a72b117e0`):
15 controllers and complete pairs, nine literal evaluation events, nine
counter files and36 provenance proofs, eight for each of three evaluation
cases and one for each of twelve zero-event cases. Parent checked all366
inventory rows and12830 postguards, including source605/config472/scoped11,
literal indexes, selected seven core/two configuration refs and old histories.
No P3 partial pair was adopted. This is ordinary harness observation
acceptance, with no borrowed no-ctty/TGID/pidfd/P_ALL ECHILD guarantee.

The [first comparison launch](evidence/stage3-i3-installed15-comparison-launch-incomplete-v2.json)
and [exact launcher attribution](evidence/stage3-i3-installed15-comparison-watcher-launch-attribution-v2.json)
(SHA256 `d8f9326a7d189d68b6e6d6b4ab022159c5f6708b17299cd7f49b8cfa799bd391`
and `5fced19899d2bfaeccd79d6e66a7f015cefe06f2a7dae99baf457a3b9a496e4a`)
remain unaccepted history. The watcher precreated the exclusive output and
used detached Popen without wait/status. Empty watcher files/PID metadata
and absent Q batch/native status supply no accepted comparison or child
exit. Disappearance was not reconstructed as a result. Parent preserved
that evidence and the Q2 binding/source/records, then
[separately selected attached v2b output](evidence/stage3-i3-installed15-two-sided-comparison-selection-v2b.json)
(SHA256 `fedeb108c0889303c641fda3731e7deaf1d251eb1431e9b764023465d884b842`)
in a new absent namespace. This was explicit parent disposition, not an
automatic retry or correction of a comparator mismatch.

The [actual v2b comparison acceptance](evidence/stage3-i3-installed15-two-sided-comparison-acceptance-v2b.json)
(SHA256 `cab9f9b5731f8bc7a51169e0815b2f3441549ec752e89372c493fb6c79cd085c`)
records attached native26678 actual0 and all15 independent original/candidate
objects matching. Unchanged imported Load/Normalize/Equal first recomputed
each side's complete normalized record and retained all identities; cross-side
Equal excluded only ConfigRoot, RunRoot, SourceRevision, Executable and
ExecutableSHA256. FixtureSHA256, ordinary whitespace, streams, whole state/
modes/links/events/causal order and StdinMode were compared. Parent checked
129 comparison artifact rows, all366 capture rows and12830 postguards exact.
Direct outer79.368689319s and summed per-reader18.528423955s are separate
verification measurements, not product performance. No self-comparison,
Expected copy/alias, reference regeneration, source/normalizer change or
original recapture occurred.

This closes only the additional15 finite ordinary fake-tool installed gate;
installed116 and private M01–M10 remain separately completed. Real Nix/Git/
editor/index/hooks/ctty/job-control/inherited signals/cancellation and I2
native optional commit remain BLOCKED. Native String/multichunk-LF/encoding/
COLUMNS and broader runtime limits remain unproved. No public restriction,
default replacement, merge, deployment, readiness or lifecycle is selected.
The detailed base and counter briefs below remain implementation contracts;
their prospective/unassigned/then-pending statements describe earlier
checkpoints, not new assignments or the current completed status.

**Historical P3 incomplete candidate checkpoint.** P3 private commit `4985c3722b3839a2189bf26339877d170debecb8`
was coded/frozen/quick-checked. The [I15-F1 step9 acceptance](evidence/stage3-i3-installed15-I15-F1-step9-acceptance.json)
(SHA256 `b577772b3aab894195b5bcebaefba08b96801a3b6c9abccc1f4fe9aeac85f777`)
closed the wait-first metadata correction. The [first candidate failure](evidence/stage3-i3-installed15-candidate-failure-v1.json)
(SHA256 `36bbb881e9d097ea2aa18a0309e42878497cd0c6f8ae05b7801edbc7efe64266`)
records native exit1/direct outer14.341063118s, verification only. Four serial
compat controllers returned0 with CLI exits1/0/64/1; the first three produced
validated pairs. The fourth, inputs-set-channel-no-match, recorded three
valid event JSON files and three regular0600 counters containing byte0x31,
then provenance:297 refused `trace count/type`. Eleven cases did not run;
E/index.json, O/summary.json, Q binding and comparison are absent. Parent
matched10803 postguards. All partial data remains failed-attempt history,
not complete15 or comparison acceptance. Ordinary harness completion and the
watcher's no-retained-operation report imply no private pidfd/no-ctty/
P_ALL ECHILD or universal drain contract.

The [accepted counter disposition](evidence/stage3-i3-installed15-counter-provenance-design-disposition-v1.json)
(SHA256 `e5d1081e2d97d4495e5dad46b512551a134e50a63281c6cf654981f69f4532ed`)
and [source-assessment assignment](evidence/stage3-i3-installed15-counter-provenance-assessment-assignment-v1.json)
own the [bounded correction brief](#additional15-closed-trace-counter-provenance-correction)
below. P4 authoring, checks, affected final review, fresh candidate capture
and comparison were then unassigned; their completed receipts now appear
above. The following original
[design disposition](evidence/stage3-i3-installed15-source-assessment-disposition-v1.json)
(SHA256 `dc829faa78c59fed76f4f0f5c683b321d4e9651c6537ced2011f4eda28394c31`)
and base brief retain their original preparation status and namespace
nominations as history; the current checkpoint and bounded correction govern
later selection. No program, reviewer or operation is selected here.

**Completed installed116 checkpoint.** Parent's
[current-head acceptance](evidence/stage3-i3-installed116-acceptance-v1.json)
(SHA256 `02f713509d07ca339902ffc507c9fbd8a6e3d0584feb93b8a6325fa7d275f801`)
records native tool28290 actual0 at e544, four groups39/15/41/21 and all116
complete normalized objects equal after only the existing five identity
exclusions; FixtureSHA256 was compared. Parent checked 2726 artifact rows,
5990 postguards, source605/config472/literal indexes and all301 compatibility
source/reference paths. The certified direct outer monotonic elapsed time is
10.51002666912973 seconds, a verification measurement, not setter performance.
The [timing attribution correction](evidence/stage3-i3-installed116-timing-attribution-v1.json)
retains the watcher's shorter reported value as unverified; it is not a
certified sum or total duration. Direct outer byte evidence is retained. The retained15 group
inside116 is not the additional15 below. The accepted original-v11/fresh-v2
M01–M10 private correspondence is also a separate completed gate.

**Fixed inputs and source owners.** Reuse the exact15 case pathnames from
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-nonmutating-characterization-cases-v2/cases`,
in the accepted manifest order, without copying or reserializing their source
bytes. Manifest108076B SHA256
`b6efd0089830e91c44a8d7287bf97d4567e016075a8ccbf3bc2ee43fbead1321`
and the [original acceptance](evidence/stage3-i3-nonmutating-original-acceptance-v2.json)
(SHA256 `b3a8ab505804652fb5c328d78c3e6d43b89c7cbba0334ed7aa661fd125a3b138`)
bind all15 identities/0444 bytes/FixtureSHA256 and original raw/normalized
pairs. Parent independently verified those pairs, TTYfalse/no Hook/no
Extensions and the empty expected directory. Preserve all111 original
artifacts, v1 failure/v2 preparation/history, old715 guards and the then-current
601 source binding. They remain historical; do not run the original observer
again or refresh its guards. In order, the literal case basenames are
inputs-set-channel-extra-missing-flake.json, inputs-set-channel-help.json,
inputs-set-channel-missing-rev.json, inputs-set-channel-no-match.json,
inputs-set-channel-shared-refusal.json, inputs-set-machine-help.json,
inputs-set-machine-missing-rev.json, inputs-set-machine-unknown.json,
inputs-set-root-corrupt-lock.json, inputs-set-root-help.json,
inputs-set-root-missing-github-metadata.json, inputs-set-root-missing-lock.json,
inputs-set-root-missing-rev.json, inputs-set-root-unknown-input.json and
inputs-set-root-unsupported-type.json.

Current product is committed
`e544c3dfef54fe2b58f434912b3181b4201f46a5`, private parent893e663/config0c.
The [accepted fixture package](evidence/stage3-i3-go-M02-package-acceptance-v1.json)
is `/nix/store/769cd3xmk5ans9g8c2707d8v8srd5khf-confctl-go-prototype-0.1.0`.
Use its normal `bin/confctl-go-prototype` wrapper,974B0555 SHA256
`999a7edf48d44a8d73a38a7e2ca5de65d37eec015381ca306da5c8a624701a68`,
with the separately guarded hidden ELF SHA256
`1d7ee3b0fa9a51c91b15a73106ca7c5a99e45e1ef64f58c81046d2449f60c9a1`.
Do not relaunch the ELF, substitute a wrapper or inject a product override.

The unchanged controller is
`/nix/store/4hnlqddzap2zalbjfcq6jdfcpk05w4hr-confctl-compat-tools-0.1.0/bin/compat`,
SHA256 `bf9dfb94e9cd511d15f4310253337eab256306db6da1cd491855bec589de0eee`.
TOOLS denotes
`/nix/store/is6f59d03q32hnq10rp5y9dzhy8a0fy4-confctl-compat-tools-0.1.0/bin`;
its fixture-tool SHA256 is
`eb97fa6a82ec45cb493259a1058e251fcb8d17bf197f18c97e528f4ee544cfbb`.
Guard each existing literal alias and its target independently.

The immutable module is
`/nix/store/91d63v3xas3cqqw1mr9shr0rm9df15sg-10wgv2q8s2511qib7xn6ixmbj951zj3n-source/tests/compat`.
Its unchanged owners are cmd/compat/main.go, harness/schema.go, run.go,
dispatch.go, plan.go, normalize.go, log_normalize.go, ownership_linux.go and
cmd/fixture-tool/main.go. Main's observe branch only changes whether expected
data is read; it does not restrict the binary to Ruby. Its normal comparison
branch reads c.Expected, so it cannot compare two detached records without
populating expected. The new reader must import this module rather than copy
normalization. Load hashes literal case bytes; Run writes a separate internal
case.json. The internal reserialization is not the fixture identity.

**Prospective private files and immutable envelope.** Use the distinct packet
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-probe-v1`
(P), candidate evidence
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-candidate-v1`
(E), direct outer evidence
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-outer-v1`
(O), build/check output
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-build-v1`
(B), and later detached comparison evidence
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-comparison-v1`
(Q). These are nominations, not existing/absent-path claims. Parent preflight
must prove exclusive absent destinations, including dangling symlinks, before
any later selected writer creates them.

Only record.py (finite recorder and guard/validation owner), compare.go,
compare_test.go and go.mod are prospective program owners. README, manifest,
GUARDS, literal argv/environment and source/inverse inventories are metadata.
No other new program, test framework, process owner, dependency or application
file is assigned. record.py has finite capture and comparison-recording modes;
compare.go itself never launches processes or mutates files. Record/source
preparation remains unassigned until parent accepts this design.

The manifest closes the15 ordered cases and accepted original receipt/path/
byte-count/hash mappings; current source605/config472/scoped11, complete
literal indexes, held docs, installed package/helper/NOTICE/registry, pinned
interpreters/tools and unchanged imported module/dependency bytes receive
their own current guards. Preserve complete old dictionaries, receipts and
packets, without contradictory current claims. Any future two-doc current
supersession requires separate parent acceptance of these final hashes.
No old packet is edited. Publish complete new-file hashes/modes and exact
forward/inverse source spans for any reused original recorder text; explicitly
show that no application, harness, normalizer, fixture or reference changed.

After a selected capture, E/index.json records exactly one root/raw/normalized
pair per case, with byte counts/hashes, source/executable/contract/FixtureSHA256
and root identities. No arbitrary recursive search or convenient-match
selection is permitted. Before detached comparison, parent accepts the actual
candidate records and freezes Q/binding.json: fixed case, original and
candidate paths/hashes/identities, accepted receipt/index hashes and literal
comparison argv. This later read-only binding is nominated by P's manifest;
it is not invented during source preparation or learned from candidate values
as an expected result. Parent's selected recorder and the detached reader
both validate it and its fixed side provenance before comparison. No socket,
live process identity or stat-based runtime authority is added.

**Capture command and environment.** For each CASE, the exact original case
pathname named by the manifest, the prospective argv is the controller path
above followed by `--observe --cases CASE --binary FIXTURE/bin/confctl-go-prototype
--tools TOOLS --evidence E`. P/manifest must expand these named constants into
literal JSON argv arrays before preflight; no shell interpolation or open glob
chooses scope. O records per-invocation native argv, environment, CWD, binary
stdout/stderr and actual exit/status plus the batch summary. Use no registry,
hook-driver, real-Git or site-source flags: all15 cases have empty Hook and
false Extensions, so those features are not part of this gate.

The cleared outer environment contains only LANG=C.UTF-8, LC_ALL=C.UTF-8,
the exact DEV_SESSION_SLUG/DEV_SESSION_WORKSPACE pair and
COMPAT_CANDIDATE_REVISION=e544c3dfef54fe2b58f434912b3181b4201f46a5, with PATH
`/nix/store/kpw5lyh32ysqswlxhdhh9hgfqdkcm7rh-coreutils-full-9.11/bin:/nix/store/jy00n3jp5xj8s40n1fbldmkcr5n7avxc-python3-3.13.15/bin:/nix/store/1sr8rmx4v0v994lkbzhwc1f0qr1gxxs9-bash-5.3p9/bin`.
Outer CWD is the exact tracking directory. COMPAT_REAL_GIT, COMPAT_SITE_SOURCE,
CONFCTL_EXTENSION_ROOT and CONFCTL_EXTENSION_REGISTRY are absent. The pinned
Python3.13.15 is invoked with -I for P/record.py; no ambient environment is
learned or forwarded. The outer recorder adds no timeout, process-tree signal
or cleanup policy.

For each Run-created root R under E, C=R/config. Unchanged Run constructs
HOME=R/home, TMPDIR=R/tmp, PWD=C, PATH=TOOLS, CONFCTL_TTY=0, NO_COLOR=1,
PAGER="", LANG=C.UTF-8, COMPAT_CASE=R/case.json, COMPAT_ROOT=C,
COMPAT_TRACE=R/trace and COMPAT_PLAN=R/request-plan, plus the case's sole
XDG_CACHE_HOME=C/.cache. Child CWD=C, stdin is the empty case reader and both
output streams are captured. TTYfalse selects the pipe path; Setpgid does not
prove absence of a controlling tty. Do not borrow the private Go observer's
no-ctty/TGID/TID/pidfd or full environment claims.

Candidate SourceRevision must retain the harness's exact
`experimental-working-tree:e544c3dfef54fe2b58f434912b3181b4201f46a5`
spelling; ContractRevision remains
`cc40679d267165aecfa569128438bb55fe910268`. Executable/hash identify the
installed wrapper; the package receipt separately binds the ELF. Original
source/executable/hash stay those in its accepted receipt. Both sides retain
the original case FixtureSHA256, even though internal case.json is re-marshaled.

**Finite record validation.** Validate candidate records from actual bytes,
not source predictions: the accepted originals have three help exit0, three
missing-revision exit64 and nine other refusal exit1 observations. Ordinary
CLI failures are recordable outcomes, not harness failures. All12 cases
without rules require zero events; the other three require exactly three
events each, nine total: settings(auto), settings(7), then impure channels or
machineKeys. This corpus's settings literal has impureEval:true; the separate
M01–M10 pure plans remain unchanged. Require exact rule/order/occurrence1,
nonoverlap, literal expanded argv/stdin/results/CWD, no writes/signals/unknown
tool, and the existing seven-key recorded event environment. No inputsInfo,
lock/update, Git, SSH, editor or hook is permitted.

Fixture-tool records only PWD, HOME, TMPDIR, COMPAT_CASE, CONFCTL_SSH_CONFIG,
NIX_SSHOPTS and CONFCTL_MAX_JOBS; do not turn that projection into a full
process environment attestation. Preserve full StdinMode in comparison.
The original admission allows empty-open or empty-eof, but Equal must still
compare the actual field without another omission. Initial file text, modes
and links remain exact; help has Before==After, while refused handlers may
add only .confctl/.confctl/logs and their literal log files. Keep every failure
log and diagnostic for complete comparison.

Require complete raw.json and normalized.json, their identities and hashes,
and the copied case/request/event/state provenance. Main's normalized
WriteFile error is not propagated, so OBSERVED text alone is insufficient.
On missing/malformed output, guard/controller/deadline/cleanup error or
unexpected request, preserve all bytes and stop; do not repair data or retry.

**Detached complete comparison.** The reader's fixed five positional arguments
are `CASE ORIGINAL_RAW ORIGINAL_NORMALIZED CANDIDATE_RAW CANDIDATE_NORMALIZED`.
Each must exactly match the corresponding entry in the parent-approved fixed
Q/binding.json, whose receipt/index provenance is checked before reading
comparands. P's manifest fixes that binding pathname; parent freezes and
checks its digest in the separately selected comparison metadata before launch.
The reader validates every argument against the fixed binding and its accepted
original/candidate index hashes. No extra policy/discovery argument or
candidate-derived expected value is introduced. It opens only nominated case, binding and observation data; never
c.Expected, a reference/alias, the old TEMP comparator, a process or an output
file. Load and decode independent fresh objects, retaining exact byte hashes.
Reject malformed/truncated/missing records and wrong schema, case, contract,
FixtureSHA256, source, executable/hash or root binding before equality.
Original roots are fixed by original acceptance; candidate roots must equal
the accepted capture index and its exclusive E child, not a discovered path.

Call unchanged Normalize(raw, c.Normalize, side.ConfigRoot) independently
for each side. Require exact same-side complete decoded record equality to
the stored normalized record, retaining all identity fields at this step.
Then call unchanged Equal on the independently validated normalized sides.
Its only exclusions are ConfigRoot, RunRoot, SourceRevision, Executable and
ExecutableSHA256. FixtureSHA256, streams/status/signal, Before/After complete
text/mode/link objects, events and their order/ordinary bytes/StdinMode,
GitBefore/GitAfter and all other modeled fields remain compared. No ordinary
whitespace, PP output, field, filename or error may be dropped. The case's
existing declared normalization alone handles its allowed roots, log times/
IDs/GLI addresses/durations and volatile measurements. No global replacement,
TEMP correspondence or Running phase projection is needed for these15.

go.mod uses a literal local replace for github.com/vpsfreecz/confctl/compat
to the immutable module path above, with no new dependency or copied harness
source. The preparation manifest pins the complete transitive local package
and module bytes. The comparator exposes no general loader/plugin/policy API.

**Verification sequence and source ownership.** Parent first accepts this
design/hashes, then separately assigns the private unit. Complete source/
guards/default-consumer/inverse/AST or syntax inspection must cover both
recorder modes, every read/write/launch site, fixed-side binding validation,
no expected access, ordinary deadline/cleanup delegation and complete outer
capture. Reader/test imports must not call Run or start studied processes.

Prospective offline quick commands, with CWD=P and the declared Go1.26.5
`/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/bin/go`, are
`go test -buildvcs=false -count=1 .` and
`go build -buildvcs=false -o B/compare .`; literal argv must replace B before
selection. Use GOTOOLCHAIN=local, GOPROXY=off, GOSUMDB=off, CGO_ENABLED=0,
GOENV=off, GOWORK=off, GOFLAGS="", exclusive HOME=B/home,
GOCACHE=B/gocache, GOPATH=B/gopath, GOMODCACHE=B/gomodcache and TMPDIR=B/tmp.
Pin PATH to that Go bin plus the already nominated coreutils/Bash bins and
LANG/LC_ALL=C.UTF-8. No network, toolchain download, Nix realization or
ambient VCS discovery is part of these private checks; buildvcs=false does
not alter product packaging. Capture full argv/env/CWD/raw outputs/status
and hash the selected binary/build information before later use.

compare_test.go owns finite synthetic wiring/refusal coverage, without a
mandated method count: a complete unchanged pair; the five permitted identity
differences only after each side is validated; wrong case/schema/contract/
FixtureSHA256/source/executable/root or binding digest; changed stdout/stderr/
ordinary log whitespace/file mode/event argv/StdinMode; a stale same-side
normalized pair; missing/truncated data. These checks must exercise the
actual reader and unchanged imported normalization/equality, not a recreated
formula. No mock proves live kernel ownership or actual candidate parity.

This new private verification source is substantive. After all intended
source is frozen and selected quick checks pass, parent must assign mandatory
independent FINAL review to an eligible retained reviewer using saved
settings before long captures/comparisons. The final frozen source packet,
dependency/default-consumer proof, quick results and complete changes are the
review input. Parent owns required commit/tracking arrangements; this design
selects no repository commit or reviewer and cannot treat routine doc
reconciliation as that source review.

After review and explicit parent selection, one fresh Luna/low watcher owns
one serial additional15 candidate operation and its native tool handle.
The unchanged harness's30000ms case deadline, Setpgid, Cancel TERM then250ms
KILL, WaitDelay500ms and sampled-owned-tree finish/reap behavior remain exact.
It may report incomplete cleanup; no strict private pidfd/terminal-proof/
actual-P_ALL-ECHILD or retained_live guarantee is inferred. No new cleanup
signals, adoption, retry, quiet timeout or outer autokill is added. A still
running tool stays accounted for and is escalated to parent.

Parent validates and accepts actual candidate observations first. Only then
freeze the comparison binding and separately select the read-only serial
two-sided batch, with literal argv/complete stdout/stderr/status and fixed
original/candidate indexes before/after. Stop at the first mismatch or guard
failure; preserve every attempt. Actual comparison may disagree even where
source predicts a route. No source prediction, synthetic self-pair or expected
response can be relabelled as candidate acceptance.

**Compatibility, recovery and remaining gates.** There is no application,
schema/migration, SDK/process/helper, configuration/pin, dependency, default
or package change. Ruby remains operational; no rollback/reset/retry or
on-disk setter repair is introduced. Recovery retains failed private evidence
and any still-owned operation for parent disposition. Full experimental CLI
options remain available as reviewed; there is no new no-commit/no-ctty public
restriction. Coded/quick-checked/frozen/reviewed, candidate-observed and
compared were separate milestones, none selected by the original design.
Installed116, finite M01–M10 and now additional15 correspondence have separate
completed evidence above. Real Nix/Git/editor/index/hooks/ctty/signals/
job-control/cancellation and I2 native optional commit remain BLOCKED; no
default replacement, merge, deployment, production readiness or lifecycle
action follows. The session remains open.

### Additional15 closed trace-counter provenance correction

**Retained implementation contract; completed P4 evidence above.** The
following brief records the accepted private recorder boundary and its
then-unassigned preparation/verification sequence. The current checkpoint
owns the completed checks, review, fresh observations and comparison; the
historical wording below selects no new operation. The original15
case pathnames/order/FixtureSHA256, complete original receipt/pairs, current
e544 fixture package, product/source605/config472/scoped11 and ordinary
harness remain fixed. I15-F1 stays closed: P3 launch_record waits before
process.json within the same stream context. Four retained observations do
not permit continuing the incomplete batch or adopting its first three
validated pairs. P1/P2/P3, A/B, private Git histories, old successful checks,
failed E/O-v1, original111 artifacts and all old guard dictionaries remain
immutable. There is no application, dependency, schema, migration, pin,
default, SDK, process, helper or package change.

**Exact source and finite artifact domain.** Under immutable
/nix/store/91d63v3xas3cqqw1mr9shr0rm9df15sg-10wgv2q8s2511qib7xn6ixmbj951zj3n-source/tests/compat,
cmd/fixture-tool/main.go72–87 owns the occurrence identity and121–125 the
decimal PID.json event; SHA256 is
2adf99b7491199f201eab2e8efb547d905a0dbaa10b1edfe4df60bf061b4e09e.
harness/causal.go56–80 opens the digest.count at0600, flocks, increments,
truncates/seeks and Fprints the integer without LF; SHA256 is
46e6f895026b1605256c35d5202da1a4f9be741fa3ec7fe83719d2a3d17ffb85.
harness/run.go267–279 collects only event JSON and sorts by start; SHA256 is
0ef8bcbfeacb3de6a10f5114619ad5c84be33c32c23d9b9c148e2d2b1a85d43e.
The fixed fixture-tool binary/alias and compat hashes remain those nominated
in the base brief. These source/binary nominations and retained artifacts
do not attest compiler/image equivalence, a sampled syscall writer or an
atomic directory snapshot. No further source delegate is required for the
four literal ASCII identities.

Fixture-tool hashes json.Marshal([]any{tool,host,argv,string(input)}).
Here every tool is nix, host/input are empty, occurrence is1 and the exact
operands contain no quote, backslash, control, non-ASCII or HTML-escape byte.
Use only these compact literal preimages, with no terminal LF, and their
full lowercase digest followed by .count:

- A, settings(auto),128 bytes:
  `["nix","",["eval","--json","--no-write-lock-file","--no-update-lock-file","--option","max-jobs","auto",".#confctl.settings"],""]`
  SHA2564061b1923ef7232170f00f7d6989ea60fd87518421ccfc04470b6a0a550aa970.
- B, settings(7),125 bytes:
  `["nix","",["eval","--json","--no-write-lock-file","--no-update-lock-file","--option","max-jobs","7",".#confctl.settings"],""]`
  SHA256cd4727238b2bb23ff68f8fd12039cd78d8a963aef42619656800328a629d6072.
- C, impure channels,136 bytes:
  `["nix","",["eval","--json","--impure","--no-write-lock-file","--no-update-lock-file","--option","max-jobs","7",".#confctl.channels"],""]`
  SHA256bcb885b12aee2479d1489dd87e35ad9a494d50298bcebb44290a649bff79a5ef.
- D, impure machineKeys,139 bytes:
  `["nix","",["eval","--json","--impure","--no-write-lock-file","--no-update-lock-file","--option","max-jobs","7",".#confctl.machineKeys"],""]`
  SHA256d0eb6aed979824a139eed7c9aa1205b75fe8f026f2cdd413d4331e6106de861b.

The exact rules0/1/2 for inputs-set-channel-no-match and
inputs-set-channel-shared-refusal select A/B/C; inputs-set-machine-unknown
selects A/B/D. There are three distinct counters per evaluation trace, nine
physical counters and four key spellings overall. The other twelve traces
must be empty. All nine accepted-original counters and the failed candidate
no-match counters are regular0600, one byte0x31, SHA256
6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b.
The two unrun candidate evaluation cases remain predictions, not observations.
This impure recipe belongs only to these15; M01–M10 pure plans stay exact.
Do not generalize a JSON encoder, hash unchecked tuples, learn names from
directory contents, or infer arbitrary Unicode/Go/Python serializer equality.

**Owning implementation and proof consumers.** The only behavioral amendment
is P3 record.py provenance295–303 and an adjacent finite constant/helper if
needed. Preserve copied-case/request-plan277–294 and the prior return shape.
Select A/B/C/D only after existing events validation and exact tuple
agreement. Require the literal trace path to be a real directory, not a
symlink; no recursive discovery. Build the complete expected membership from
unique canonical decimal positive recorded PID.json names and the nominated
counter names. Reject duplicate PIDs or request keys before set comparison;
zero-event rows require the empty set. These PIDs are evidence identities,
never live process or signal authority.

Reject every missing/extra entry, unknown suffix, wrong PID spelling or
counter hash, and all unexpected types, including directories/symlinks.
Sample each entry's type before opening so a sampled nonregular object is
refused without reading it; retain O_NOFOLLOW/open-fstat regular verification
and strict mode checks. Sequential lstat/open/read is not atomic and supplies
no concurrent-replacement or lifetime guarantee. Permission/read/type
failures propagate; no retry, unavailable exception or suppression is added.
Require event0644, full decoded owning-row/PID equality and existing
chronological full-list equality, retaining StdinMode and every ordinary
field. Require counter0600 and exactly byte0x31; no integer parsing,
whitespace/newline trimming, repair or normalization.

Keep the four-key fileProof shape {path,bytes,sha256,mode}; bind each proof
to the exact bytes/mode that passed validation. Keep copied case, plan and
existing sorted event proof order, then append counter proofs in sorted
filename order. Each three-event case has eight proofs: case+plan+three
events+three counters. Each zero-event case has only case.json, with empty
request-plan and trace directories. No new schema field or proof domain is
needed.

capture338–345 stores all returned proofs in each validated pair and the
eventual complete index. record.py compare394–401 and compare.go
bindings337–355 already require unique confined root/request-plan/trace
paths and read every selected proof through regular/no-follow/mode/hash
verification. They accept only the separately parent-accepted complete
index; they do not independently census the directory's semantic contents.
Parent must check the full eight-proof evaluation records before accepting
that index. Do not weaken the readers or call their proof loops independent
semantic inventory evidence. Their four-source binding remains exactly
record.py, compare.go, compare_test.go, go.mod in that order; record_test.py
is a separately guarded adjunct. Normalize(raw, case.Normalize, ConfigRoot),
same-side full equality, cross-side Equal and its five exclusions remain
exact, including FixtureSHA256, streams/log whitespace/state/causal order/
StdinMode. Expected remains unopened/empty: no copy, alias or regeneration.

**Finite private owner and namespace inverses.** Prospective source owners
are record.py's trace span/helper/constants and an appended focused class/
methods in record_test.py. Preserve all five existing wait-accounting
methods, wait-first launch_record, guards, observation, state, events,
capture/compare/failure algorithms and their default consumers. compare.go
semantic code, compare_test.go, go.mod, imported harness/Load/Normalize/Equal,
schemas/fixtures and all product source stay exact. README and derived
manifest/guard/argv/inverse/source-freeze metadata describe the bounded
change. Do not add a general trace framework or another process owner.

Nominate only these distinct roots; none is an existence/absence or writer
authorization claim:

- P4=/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-probe-v4
- A4=/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-source-preparation-v4
- B4=/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-build-v4
- E2=/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-candidate-v2
- O2=/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-outer-v2
- Q2=/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-installed15-comparison-v2

The fixed future receipt is
evidence/stage3-i3-installed15-candidate-acceptance-v2.json under tracking.
Parent must prove exclusive absent destinations, including dangling
symlinks, at actual preflight before any selected creation. P4 does not reuse
or overwrite E/O-v1 or continue their incomplete records.

The namespace map is P3→P4, A3→A4, B3→B4, E-v1→E2, O-v1→O2 and Q-v1→Q2.
In record.py it covers P/E/O/B/Q constants and the candidate receipt literal
in compare:373; all consumers, including main's exact __file__/CWD/ENV check,
capture/index/summary and comparison binary/binding/selection paths, follow
those fixed constants. In compare.go it covers packet, candidateRoot,
comparisonRoot, binaryPath and candidateReceiptPath constants22–28;
bindingPath/selectionPath remain derived. Reverse these exact literals and
the owning trace amendment to reconstruct P3; do not claim whole byte
identity where a namespace changed. Old record_test method bodies remain
exact, with only separately enumerated literal substitutions if needed.
compare_test.go and go.mod stay byte-exact. Required source preimages are
record.py SHA25641313de8f467f9f605d6dc3504b861f9f0b1a8045dc70f1545611000584569e9,
record_test.py SHA2566ea0bbedd2090e9b17bc19e64a5f60e1e23a156ed4716ca7654b084b83cdee6e,
compare.go SHA2560171538c014b8744d9adad7ff198c52db099800bbfdf90b28ceed477e08fefc0,
compare_test.go SHA2563ce49bde17d0df7fba820eb97b7f8b540ea3ed9662d2288894b5de87cd30680a,
go.mod SHA2563a60a0ba8a02e2530404638c45a248c869791423fb906c7f2ea7d597d9c605d4.

Publish literal pre/postimages, byte-coordinate conventions, both-direction
whole-file reconstructions and unchanged-owner proofs. The new envelope
binds e544/current605/config472/scoped11, literal indexes, package/module/
interpreters, selected seven core and two config refs and parent-accepted
current docs. Complete unrelated canonical refs remain observations rather
than stability predicates; mandatory runtime guards are not removed.
Preserve the full old dictionaries separately; only after parent accepts
these two completed doc hashes may a future packet supersede the two current
doc guard rows. Do not edit any frozen packet or manufacture duplicate
current claims. Keep source content, filesystem bytes/modes/type, Git
tree/index/commit and raw evidence tuples distinct.

**Pure checks and selected-original wiring.** Append actual-code tests that
call existing events and then real provenance on disposable files, with no
Run/compat/candidate or real-child launch. Use literal independent expected
names/digests and eight-proof order rather than the helper under test to
derive expectations. Positives cover A/B/C channel, A/B/D machine and
zero-event/empty trace. Refusals cover missing event/counter, plausible wrong
digest, wrong/aliased PID name, duplicate PID/request key, counter0/2/01/
1+LF/empty, wrong mode, nonregular/directory/symlink, extra JSON/counter/
unknown suffix, and any entry with zero rows. Altered whole event/argv/
StdinMode must still fail through the existing validation path. Retain the
five wait-accounting tests unchanged; no mock proves kernel ownership,
actual cleanup or candidate parity.

One additional finite read-only wiring check may call the corrected owning
functions over all three already accepted original evaluation datasets,
using their immutable original case/raw rows and root paths from the
accepted disposition. It must check original hashes/modes before and after,
write nothing under originals, open no Expected data, launch no process and
produce no recapture or new accepted observation. Report its result solely
as recorder wiring against retained bytes. This is a prospective check for
parent selection, not authorization to execute it now.

For later selected Python checks, use the exact
/nix/store/jy00n3jp5xj8s40n1fbldmkcr5n7avxc-python3-3.13.15/bin/python3.13
with argv -I -B P4/record_test.py, CWD=P4 and a cleared environment containing
only LANG=C.UTF-8, LC_ALL=C.UTF-8, HOME=B4/home and TMPDIR=B4/tmp. Keep guard
inspection/check selection separate and use the recorder's exact declared
six-key ENV for the selected non-main actual guards check. A test may load
the recorder non-main as the existing adjunct does; it must not execute its
main or spawn a child.

Use the pinned /nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/bin/go,
CWD=P4, for prospective test -buildvcs=false -count=1 ., build
-buildvcs=false -o B4/compare ., and version -m B4/compare. Expand each named
path into a literal native argv before selection. Keep GOTOOLCHAIN=local,
GOPROXY=off, GOSUMDB=off, CGO_ENABLED=0, GOENV=off, GOWORK=off, GOFLAGS="",
exclusive HOME=B4/home/GOCACHE=B4/gocache/GOPATH=B4/gopath/
GOMODCACHE=B4/gomodcache/TMPDIR=B4/tmp, LANG/LC_ALL=C.UTF-8 and exact PATH
from the base brief's pinned Go/coreutils/Bash bins. Use the unchanged local
module replacement and guarded cached inputs, no downloads/toolchain
substitution/Nix realization. The private buildvcs flag never changes
product build policy. Record full native argv/env/CWD/raw streams/status,
binary hash/buildinfo and pre/postguards; no check is run by this design.

**Commit, affected review and later operation gates.** After a separate
source assignment, prepare one intended private artifact root commit with
the functional counter-contract/test rationale and exact source freeze.
Retain the old root commits as historical evidence, not a rewritten series.
The private artifact repository's recorded no-declared-framework/no-active-
hook policy remains explicit; do not borrow or bypass product hooks. Verify
that policy at preparation, preserve private Git/admin/index proofs, and
follow the mandatory commit-file/80-column rules. This brief neither
creates a repository nor selects a commit or hook action.

The new auxiliary-artifact acceptance predicate requires mandatory-review
STEP10 after intended committed/frozen source and selected focused quick
checks, before any long candidate/comparison operation. Parent assigns the
same eligible reviewer0 with saved gpt-6.1-sol/xhigh/read_only settings,
revalidated at assignment; no overrides. All four affected lanes apply:
general checks closed inventory and tests; architecture traces the single
producer and every proof consumer; scope checks the finite boundary without
glob/serializer/schema expansion; risk/compatibility checks type/path/
integrity confinement and unchanged wait/failure accounting. Preserve
I15-F1's step9 closure and unaffected prior conclusions; do not infer a full
product/I2 rerun or appoint a reviewer from this design.

After review and separate parent selection, a fresh Luna/low watcher may
own one complete fifteen-case E2/O2 operation in the unchanged case order.
All fifteen start afresh. Parent accepts actual complete observations,
including nine event identities and all eight-proof evaluation records,
before freezing Q2/binding.json, Q2/binding-selection.json and the fixed
v2 acceptance receipt. Only then may parent separately select the unchanged
two-sided reader against retained originals. Preserve complete streams,
state/log bytes, FixtureSHA256 and five cross-side exclusions; no Expected
copy/alias/learning or normalization expansion. Stop and preserve the first
controller/guard/comparison failure; no automatic retry, quiet timeout,
outer autokill, signals or new containment. Ordinary harness deadlines and
sampled-owned cleanup remain exact, with no borrowed no-ctty/TGID/pidfd/
P_ALL ECHILD contract.

P4 coded/frozen/checked/reviewed/observed/compared milestones are now accepted
in the current checkpoint above. The original brief did not select those
operations; separate parent assignments did. Additional15, installed116 and
M01–M10 remain distinct finite accepted gates. Real Nix/Git/editor/index/hooks/ctty/job-control/
signals/cancellation and I2 native optional commit remain BLOCKED. Ruby
remains operational; no partial public CLI restriction, reset/rollback,
default replacement, merge, deployment, production readiness or lifecycle
action follows. Parent accepts this brief/hashes before any source/check/
capture/comparison assignment; the session remains open.

### Owners and implementation order

1. `internal/inputs/set.go` and focused tests own `Set(ctx, root, names []any,
   rev string, opts UpdateOptions, deps SetDeps) (UpdateResult, error)`. Reuse I2's
   captured Run/Argument, output guard, revision diff, changelog and commit
   dependencies. Private file/name seams supply reads, write/rename/remove and
   six random bytes for tests; production uses the existing process PID and
   `crypto/rand`, with no public override. Do not use CreateTemp: Ruby chooses a
   name without precreating/reserving it. No transaction, lock or collision retry.
2. `internal/inputs/ordered_lock.go` and tests own the setter's ordered document,
   lookup/clone/replacement and Ruby-compatible re-encoding. Keep `Lock`'s current
   read-only map API and I1/I2 behavior. Produce a private `Lock` view from this
   document for InputInfo/Diff without a sorted JSON roundtrip or another default
   authority. The codec gate below precedes writing implementation.
3. `selection.go/tests` add only `SharedInputUses(allChannels, selected, role,
   names)` plus sorted diagnostic formatting. Core supplies existing I1 selectors
   and machine resolver. `internal/core/inputs.go` owns three setter routes,
   immediate channel warning, summary and final lock reread; narrow `cli.go`,
   `log.go`, Main tests, registry enum/builtins/help/tests and README expose only
   these leaves. No parser/default catalogue or SDK/service change.
4. Lead accepted a private `CommitAction` enum (`UpdateAction` zero, `SetAction`) and
   internal `buildCommitMessage(..., action)`; existing `BuildCommitMessage`
   delegates with UpdateAction, new setter entry delegates with SetAction. Only
   the title verb varies. Preserve I2 callers/body/grouping/output byte-for-byte;
   no arbitrary action string/public API. This is a later source boundary, not
   an application assignment.

The owning [Setter][setter] and three handlers remain source authority. Require
flake before exact handler arity. Root receives one name/rev and does no eval.
Channel set evaluates existing channels first, preserves literal repetitions or
sorted pattern results, selects the exact role and deduplicates mutation inputs
in first-seen order. Sharing means a selected input used outside the selected
(channel,role) pairs, including another role in a selected channel. Sort input
names and each diagnostic's channel/role strings. Without allow_shared, refuse;
with it, print the warning immediately before calling Set, retaining it on later
failure. Machine name precedes reverse key lookup; no sharing guard. Final channel/
machine output uses original selected labels/argument and reread resolved rev,
including unchanged outcomes. Root retains `No changes.`/`Updated inputs`.

Set requires an existing lock and preserves both original reads (FlakeLock then
raw JSON) before work. Resolve `nodes.root.inputs`: string or first array string,
not a new follows traversal. Prevalidate **all** selected types/URLs and deep-copy
all selected original values before the first Nix operation. Locked fields win
original through Ruby truthiness (only null/false false; empty strings remain
true). GitHub owner/repo are required, optional dir is appended unescaped; Git
strips one leading git+, then appends ?rev or &rev without removing existing
query/ref. Requested rev is opaque, not validated as a SHA or shell syntax.

For each ordered input choose `flake.lock.tmp-PID-12lowerhex`, run the exact
`nix flake lock --update-input INPUT --override-input INPUT URL
--output-lock-file TEMP`, with the I2 matching experimental retry once on the
**same TEMP**. No evaluation/job/impure/lock flags are added. Check successful
output warnings before reading TEMP. Parse it, resolve **all selected names
through its new references**, restore their initial original values, deleting
absent/null originals but retaining false, and preserve unknown nested fields.
Write Ruby-semantic pretty JSON plus one newline to TEMP, then rename to lock.
Ensure removes remaining TEMP only through the source's exist?/rm_f behavior;
a dangling symlink, directory, cleanup failure or rename failure needs an owning
filesystem test, not a broad atomic-write helper. Prior replacements survive
later errors. No reset, rollback, git add or cleanup of earlier locks. Compare
selected revisions only after all operations; metadata-only rewrites can report
no change and skip commit. Cancellation keeps I2 priority/partial-state behavior.
Bound flake.lock changes stale the registry on the next invocation, not mid-run.

### Ordered JSON: owning codec proposal and remaining proof

Exact declared JSON2.21.2 sources are available in the immutable oracle gem tree:
[common.rb](/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/json-2.21.2/lib/json/common.rb:518),
[parser.c](/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/json-2.21.2/ext/json/ext/parser/parser.c:1108)
and [generator.c](/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/json-2.21.2/ext/json/ext/generator/generator.c:1056).
Parsing builds Ruby hashes; generation iterates them, with two-space indent,
space after colon, multiline nonempty objects/arrays and default depth100.
Integers are arbitrary precision and re-emitted as decimal; floats become binary64
and use bundled [fpconv](/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/json-2.21.2/ext/json/ext/vendor/fpconv.c:323),
including .0, signed zero and its own exponent formatting thresholds. Overflow
can parse to infinity then fail generation; preserving number lexemes is wrong.
Default strings are not script-safe/ASCII-only. Standard Go MarshalIndent and
SetEscapeHTML(false) alone do not prove identical numbers/escapes.

Source also accepts comments and duplicate keys through deprecated paths; effective
warnings require the pinned invocation's warning policy. Do not silently tighten
this to encoding/json's strict grammar. Proposed private representation is an
ordered member slice with a lookup index, ordered arrays and distinct null/bool/
string/integer/float values; replacing a member retains its position, deleting
removes it, a new member appends. Deep clones must not alias the saved snapshot.
Keep this codec private to setter state, not a generic serialization framework.

J1–J15 establish these selected behaviors: a duplicate replaces the value in its
first key position; comments disappear on re-encoding; unknown nested values,
arbitrary integers and array order survive. Integer -0 becomes 0, float -0.0
remains negative zero, 1e14 becomes `100000000000000.0`, 1e15 becomes `1e+15`,
and 1e-7 remains `0.0000001`. J5 parses infinity then fails generation. Escapes,
selected parser errors and nonempty depth100/101 are observed. Default warnings
were false; only J11/J12 explicitly enabled deprecation. Their recorder-line
warning locations are not setter CLI expectations. Existing116 remain exact.

**Isolated codec quick checks, commit, final review, package and 116 accepted:**
The [v2 quick receipt](evidence/stage3-i3-codec-quick-acceptance-v2.json) retains seven
v1 Go/harness stages and records the focused rename/asset, Ruby and formatting
checks. [Commit 2b139db7](evidence/stage3-i3-codec-committed-source-v1.json) includes
all 47 owned paths and passed active hooks; the full 601 inventory is protected.
The v1 lint failure and v2 exact stored-asset rename history remain above. This
is isolated codec source/check/commit evidence. [Final review](evidence/stage3-i3-codec-review-acceptance-v1.json)
accepted all four lanes without findings and the complete twelve-commit history
without migrations. The [completed package plan](evidence/stage3-i3-codec-package-plan-acceptance-v1.json)
accepts exactly four recipes after 18 retained prerequisite roots, a closed
content-verified 191-node union and all 601 copied source rows. The completed
[package receipt](evidence/stage3-i3-codec-package-acceptance-v1.json) accepts the
exact four-output build stage (82.950985 seconds), complete141-node closure,
content checks, installed mode0444 NOTICE, unchanged3d6 helper, exact wrapper
composition and actual Go1.26.5 build info. The [reference receipt](evidence/stage3-i3-codec-reference-acceptance-v1.json)
accepts all116 complete normalized objects with only the existing five identity
exclusions and fixture SHA retained. The 38 package/486 comparison artifact hashes
and all116 normalized artifact hashes were independently checked. These are
isolated codec/package and existing-command proofs, not actual setter or terminal
acceptance. Historical installed5b remains the inherited-state subject.
Setter/TEMP integration remains unassigned.
The assigned scope
continues to be only private
`internal/inputs` owners:

- `ordered_lock.go`: `orderedLockDocument`, tagged values, ordered members with
  a key-to-position index, deep clone, lookup/replace/delete and detached
  `lockView() (*Lock, error)`. Replacement keeps position; deletion removes the
  entry and a later insertion appends. Keys and string values retain bytes in Go
  strings. Clone every mutable integer/container; no shared defaults or slices.
- `ordered_lock_parse.go`: `parseOrderedLock([]byte) (*orderedLockDocument, error)`
  and private phase/kind/message/cursor diagnostics. It accepts any JSON root
  value for pure dependency checks; flake schema validation belongs to its
  consumer. No filesystem, process, configuration or public parser API.
- `ordered_lock_format.go`: `prettyOrderedLock(*orderedLockDocument) ([]byte, error)`
  returns a complete buffer with JSON.pretty_generate bytes and **no final LF**.
  The later setter appends its one LF only after successful generation.
- `ordered_lock_float.go`: source-compatible numeric preprocessing and the
  faithful fpconv port below. Separate integer `big.Int` and binary64 tags;
  decimal/exponent input remains a float even when mathematically integral.
- Corresponding private tests and a small `testdata/ordered-lock/` provenance
  inventory retain selected exact J/F/E input, output, error and bit records.
  Existing116 fixtures/normalizers and their locations are untouched.

The detached projection recursively copies maps/arrays, uses canonical decimal
`json.Number` for integers and float64 for floats, and is never serialized back.
Keep existing `Lock`, LoadLock/DecodeLock and I1/I2 readers unchanged. Later
Setter reads/parses the lock **twice**, independently: the first document feeds
old InputInfo/Diff, the second saves original metadata and resolves nodes. Do not
reuse the first bytes, call existing DecodeLock on commented data, or eagerly
validate flake shape before the original consumption point. Produce the read
view only when needed after both reads; source schema errors retain their owning
order. Parse each TEMP after the existing output guard, generate fully before
File.write, rename, and independently reread the final lock for the new view.
Projection must not collapse false/null/absent or reorder failures. Pure codec
authoring alone adds none of these setter operations or command availability.

The scanner implements only the pinned default one-shot JSON.parse behavior:
comments, duplicate positioning, byte-based cursor/errors, strict numeric and
escape grammar, trailing-input rejection and the source depth accounting. No
streaming parser, configurable JSON dialect or public serializer is added.
Retain unknown members recursively and arbitrary-precision integers. Default
comments are discarded on generation; duplicate keys retain their first position
and last value. J11/J12 deliberately enabled Ruby deprecation warnings and remain
diagnostic provenance, not a new Go warning switch. Ordinary J/F records use
`$VERBOSE=false` and deprecated warnings off; the private codec emits no warning.

F4/F5 settle the string boundary: parsing retains raw `ff`, or decodes a lone low
surrogate to `edb080`, without replacing it with U+FFFD. The high-surrogate pair
checks remain in the parser. Use byte operations for the exceptional surrogate
encoding; Go rune encoders must not silently replace it. Validate UTF-8 when a
key/string is reached during generation, before escaping; invalid bytes return
the observed `source sequence is illegal/malformed utf-8` generator diagnostic.
`unicode/utf8.ValidString` can implement that validation for this fixed UTF-8
document domain; no alternate Ruby encoding/transcoding API is introduced.
Valid strings preserve two-space formatting, control escaping, raw Unicode, `/`,
`<>&` and U+2028/U+2029. Parser errors retain the source byte cursor/line/column
and token-fragment rendering, rather than substituting encoding/json errors.

Depth counters are separate: the parser closes an empty container before its
nesting increment, while the generator increments before checking emptiness.
F6 therefore parses 101 array nodes then raises the exact generator nesting100
message. Preserve J13/J14/J15's different phases/messages. No shared depth
prevalidation may move a generator error into parsing, and no partial output
buffer is returned on failure. These are private diagnostics, not a public Ruby
exception protocol or SDK extension.

**Accepted formatter design scope:** faithfully port the exact bundled fpconv.c
SHA256 `0487fd5cf86f501876c865f6a7505e6e7d82df95ee1446533838f89798ed74a2`
to pure Go. Preserve all 87 cached powers, uint64 arithmetic/rounding, normalized
bounds, digit selection, sign-bit handling, decimal/exponent branches and the
Ruby `.0` modification. Use standard `math.Float64bits`, no CGO or dependency.
Reject nonfinite numbers at the same generator boundary before formatting; do
not substitute FormatFloat followed by guessed exponent thresholds. Keep the
entire Boost1.0 notice and upstream/Ruby adaptation provenance with the port.
The gem's LEGAL names fpconv.h, while the actual guarded file is fpconv.c; its
full embedded notice is authoritative for this port. F3's 32 exact bit patterns
include `1e15` followed by `1000000000000000.1`; a guessed global formatting
threshold would change observed bytes.

Keep the full Boost notice and night-shift/fpconv plus Ruby `.0` attribution in
the Go port. `internal/inputs/ordered_lock.NOTICE` records exact upstream paths,
version and hashes, the full Boost notice, and the full supplied BSDL notice
selected through JSON2.21.2's COPYING/LEGAL for any translated parser/generator
code. Do not label those files Boost or omit their copyright/disclaimer.
No jeaiii, fast_float, Ruby strtod/dtoa, Go internal implementation or the
parser's separately attributed SIMD/SWAR excerpts are copied. Use a scalar
scanner for the source grammar/order; copying any other excerpt requires its
own exact notice first. Calling public stdlib functions introduces no vendored
license body. Before a
binary package is accepted, install this exact notice through the existing
`experiments/confctl-go/package.nix` postInstall into
`share/doc/confctl-go-prototype/ordered_lock.NOTICE`; the fixture package inherits
that installation. The accepted isolated source assignment includes this one
notice-copy step with the intended source deliverable and its committed review, before
binary package verification or redistribution. Tool/helper/wrapper/dependencies
remain unchanged; this is not permission to change their composition.

**Accepted numeric design from source plus J/F/E observations:** use public
`strconv.ParseFloat(token,64)` after the source-compatible JSON lexical/exponent
front end. The [exact numeric source provision](evidence/stage3-i3-numeric-source-provision-v1.json)
guards Ruby3.4.9's recipe archive and selected sources plus Go1.26.5's real owner.
[Public number.go](/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src/strconv/number.go:93)
delegates to [internal/strconv/atof.go](/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src/internal/strconv/atof.go:562),
which uses exact/Eisel-Lemire paths and a decimal round-even fallback. Ruby JSON
uses its guarded fast_float path for short mantissas, then
[object.c rb_cstr_to_dbl](/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-ruby-source-provision-v1/selected/object.c:3416)
for long or tiny values. util.c includes the bundled missing/dtoa.c as
ruby_strtod; its IEEE contract is nearest, ties-even. These source contracts
justify the standard conversion candidate, not compiled or all-input equality.

Preserve JSON's decisions before conversion, in source order: strict decimal
grammar/sign; integer-versus-float tag; mantissa/fraction/exponent digit counts;
exponent saturation at at least20 digits or absolute value above INT64_MAX;
explicit modulo2^64 fraction adjustment described below; out-of-int32
infinity/signed-zero branches; then the early
tiny-value zero branch. Keep the number's sign for underflow/zero. A zero mantissa
must not bypass the earlier exponent branches: F2 observes positive infinity for
`0e2147483648` and `1e00000000000000000000`, and positive zero for `0e-2147483649`.
For remaining source-defined finite conversion paths, use `strconv.ParseFloat(token, 64)`
on the original validated token. Accept its infinity with ErrRange as a parsed float,
not an earlier parser failure; generation rejects it at the original phase.
Any unexpected syntax error after lexical validation is an owning defect, not
permission to broaden Go's accepted grammar. F1 requires exact ties-even,
subnormal and signed-zero bits. All F stderr is empty under the fixed default
policy, so no Go warning emulation or alternate verbose policy is added.

**Resolved arithmetic design boundary:** parser.c1516–1539 can saturate a
negative exponent to INT64_MIN and then subtract a nonzero fractional-digit
count in signed int64 arithmetic. The retained [installed compile-policy source
note](evidence/stage3-i3-exponent-compile-policy-source-note.json) found no fwrapv
entry in the exact rbconfig/extconf sources; those files never proved the actual
extension's compiler invocation or portable overflow semantics. The original
question and its [E1–E4 preparation assignment](evidence/stage3-i3-exponent-preparation-assignment-v1.json)
remain recorded; completed evidence now supplies the selected compatibility rule.

The [accepted E1–E4 receipt](evidence/stage3-i3-json-exponent-acceptance-v1.json)
(SHA256 `a361f017c03a92284476e538e7996c4ccca2be224e63ec786cecfe403a764ab2`)
links 35 completed artifacts. Their bytes/modes/hashes and the four raw metadata/
status records were independently read; all seven actual loaded JSON features
agree and their byte hashes match. Each Ruby process exited0 with empty stdout/
stderr, `$VERBOSE=false` and deprecated warnings false. Parent retained its
artifact-count correction: J112/F49 raw records are distinct from their extra
3/1 nested provenance records; no studied rerun or evidence change occurred.

| Record | Exact ASCII input, no LF | Parsed binary64 | Generation diagnostic |
| --- | --- | --- | --- |
| E1 | `1.1e-9223372036854775808` | `7ff0000000000000` (+Infinity) | `Infinity not allowed in JSON` |
| E2 | `-1.1e-9223372036854775808` | `fff0000000000000` (-Infinity) | `-Infinity not allowed in JSON` |
| E3 | `1.1e-00000000000000000000` | `7ff0000000000000` (+Infinity) | `Infinity not allowed in JSON` |
| E4 | `-1.1e-00000000000000000000` | `fff0000000000000` (-Infinity) | `-Infinity not allowed in JSON` |

All four parse successfully, then raise `JSON::GeneratorError` at generation.
The recorder catches it; recorder exit0 is not setter success. E1/E2 isolate the
nineteen-digit magnitude above INT64_MAX, while E3/E4 isolate the at-least20-digit
saturation rule despite a mathematically zero exponent. Both exponent signs are
negative; the paired signs belong to the number. F2's no-fraction observations
remain unchanged. These finite results are dependency observations, not setter
CLI parity or all-input floating-point equivalence.

Lead's [accepted numeric disposition](evidence/stage3-i3-codec-numeric-disposition-v1.json)
selects deterministic Go behavior: after the exact source exponent sign/count/
magnitude saturation, subtract the fractional-digit count modulo2^64, then
reinterpret the result as signed64 before the existing int32, underflow and
nonfinite branches. Express that operation as
`int64(uint64(exponent) - uint64(fractionDigits))`, with exponent already an
int64 and the count kept without an implicit platform-int narrowing. This is
an intentional compatibility definition supported by E1–E4, not a claim that
signed C overflow is portable or that every compiled input has been proved.
Do not clamp, reject these valid tokens, move zero-mantissa handling earlier,
or replace the source front end with a direct ParseFloat call. Public ParseFloat
still owns the remaining validated finite conversion paths, with the documented
ErrRange/generation-phase handling. Preserve exact sign bits and F2/J/F behavior.
No further observation packet is needed for this design disposition.

The completed pure-original set is finite (12 parse/generate records plus two
separate depth records and one generator-only record), not a fuzz campaign.
Literal inputs have no trailing newline unless a row says otherwise; backslashes
inside code spans are input bytes, not a second escaping layer:

| ID | Exact UTF-8 input bytes, or explicit construction |
| --- | --- |
| J1 order/duplicate | `{"b":1,"a":2,"b":3,"unknown":{"z":false,"a":null},"arr":[null,false,{},[]]}` |
| J2 comments | `/*before*/{"b":1,//inside` + LF + `"a":2}//tail` (no trailing LF) |
| J3 integers | `[-0,9007199254740993,9223372036854775808,-9223372036854775809]` |
| J4 finite floats | `[1.0,-0.0,1e14,1e15,1e-6,1e-7,1e-10,1.2345678901234567,0.10000000000000001]` |
| J5 overflow | `[1e400,-1e-400]` |
| J6 strings | `["\u0000","\b\f\n\r\t","\"\\/","<>&","\u2028\u2029","\ud83d\ude00","ž"]` |
| J7 surrogate error | `["\ud800"]` |
| J8 malformed token | `{not-json` |
| J9 trailing comma | `{"a":1,}` |
| J10 disallowed literal | `[NaN]` |
| J11 duplicate warning diagnostic | Exact J1 bytes with only `Warning[:deprecated]=true` explicitly selected |
| J12 comment warning diagnostic | Exact J2 bytes with only `Warning[:deprecated]=true` explicitly selected |
| J13/J14 parse depth | `[` repeated 100/101 times, `0`, then matching `]`, no other bytes |
| J15 generator depth | Ruby array value constructed by exactly 101 nested single-element arrays around integer0, then pretty_generate; no parse |

The retained preparation contract below was applied to J1–J15. J11/J12 are
diagnostic warning-policy observations, not the ordinary invocation policy.
Before each record, freeze the input bytes/length/hash and the exact
original wrapper `/nix/store/x96jzlpaq69bkdardsn56px7czybkbs8-confctl/bin/confctl`,
its selected `/nix/store/pnyd647xzsszp5r6vicpsl7q9fsz5xyk-ruby-3.4.9/bin/ruby`,
GEM_HOME/GEM_PATH and JSON2.21.2 common/parser/generator/fpconv sources above.
Lead's later preparation must nominate and guard the actual loaded parser and
generator native-extension paths/bytes; a matching gem version alone is insufficient.
Use the same cleared
locale/encoding environment as original characterization; record default internal/
external encoding, `$VERBOSE`, `Warning[:deprecated]`, JSON version and selected
parser/state. No confctl handler, Nix, Git or network runs. The later program
reads its private input with File.read, then JSON.parse and JSON.pretty_generate
plus LF exactly as Setter does; each record gets a fresh process. Retain raw
stdout and warning stderr, exception class/message and stage, parsed key order,
integer decimal value and float binary64 bits as explicit metadata. Do not
serialize a parsed infinity through the metadata's own JSON numeric field.
There are no preasserted observed output/error bytes: parent accepts actual
captures before using them as expected behavior. These dependency observations
alone are not original setter O records or a complete float-equivalence proof.

**Completed finite follow-up:** the accepted F1–F6 receipt above retains the
same Ruby/gems/seven loaded-feature guards, default warning/encoding environment
and fresh-process recorder. No handler, Nix, Git or candidate ran. The six
records below preserve the exact requested inputs; they are dependency O only,
not a generic float corpus. Inputs have no trailing LF.

| Record | Exact input or finite construction | Required distinction |
| --- | --- | --- |
| F1 conversion | `[9007199254740993.0,1.00000000000000011102230246251565404236316680908203125,1.00000000000000011102230246251565404236316680908203126,4.9406564584124654e-324,2.4703282292062327e-324,-2.4703282292062327e-324,2.2250738585072014e-308,1.7976931348623157e308]` | Tie/above-tie, fallback underflow/subnormal/finite edge; parsed binary64 bits, generated bytes and stderr |
| F2 extreme/fallback | `[1.7976931348623159000e308,-1.7976931348623159000e308,0e2147483648,0e-2147483649,1e00000000000000000000]` | Long-mantissa overflow and source exponent branches; all parsed bits before generator failure and exact warning policy/results |
| F3 formatter only | For each unsigned hex seed `3ff0000000000000,42d6bcc41e900000,430c6bf526340000,3eb0c6f7a0b5ed8d,3e7ad7f29abcaf48,3ddb7cdfd9d7bdbb,3ff3c0ca428c59fb,3fb999999999999a`, construct bits−1, bits, bits+1 in that order; append `0000000000000001,8000000000000001,000fffffffffffff,800fffffffffffff,0010000000000000,8010000000000000,7fefffffffffffff,ffefffffffffffff` | Exactly 32 finite doubles from big-endian bits, no decimal parse; neighboring formatting thresholds and signed extremes |
| F4 malformed UTF-8 | File bytes hex `5b22ff225d` | Parse result/string byte hex and generation stage/error; no replacement decoding in recorder |
| F5 lone low surrogate | `["\udc00"]` | Observe decoded bytes or parse error and whether generation fails later; do not infer the high-surrogate result applies |
| F6 empty leaf | `[` repeated 100, then `[]`, then `]` repeated 100 | Parser closes an empty leaf before incrementing nesting; generator counts it. Observe both phases, not a shared generic depth check |

Raw stdout/stderr/status, exception class/message/phase, ordered values and bits
are retained. Invalid strings/nonfinite metadata use byte/bit hex. F1/F3 generate
successfully; F2 raises `Infinity not allowed in JSON` after parsing all values;
F4/F5 share the malformed-UTF-8 generator error; F6 raises generator nesting100.
The enclosing Ruby observation processes all exit0 because they record those
exceptions. This is neither setter exit behavior nor all-input equivalence.

**Isolated codec acceptance, before setter integration:** source-read all copied
fpconv tables/operations and notices; unit tests must consume the actual selected
J/F/E bytes and assert parsed tags/order/bits/invalid bytes, exact generated bytes
plus the separately added LF, and failure phase/message/cursor. J11/J12 retain
their diagnostic warning-policy distinction. Add meaningful clone/projection
isolation, replacement/deletion/append, false/null/absent and unknown-member
tests, including two independent documents built from different reads. Do not
derive expected output with the implementation being tested. Numeric tests must
cover the accepted modulo subtraction itself, both saturated-negative branches,
both number signs, E's successful parse followed by signed generator errors,
and F2's no-fraction/zero-mantissa ordering. Do not use tolerance or lexical token
preservation to hide mismatched bits or formatter bytes.

The source-ready file boundary is `internal/inputs/ordered_lock{,_parse,_format,
_float}.go`, corresponding focused tests, `testdata/ordered-lock/` with exact
J/F/E provenance, `internal/inputs/ordered_lock.NOTICE`, and the one owning
package.nix notice-install step. Keep the existing Lock implementation/API and
all production callers unchanged; detached views are exercised only in private
codec tests until setter integration is separately assigned. No setter, TEMP
adapter/comparator, title action, registry availability, SDK, service, helper,
wrapper, package dependency or configuration pin change belongs to this slice.
The [source assignment](evidence/stage3-i3-isolated-codec-source-assignment-v1.json)
is exactly these four owners/tests/testdata/NOTICE and one notice-install step,
with no change to existing callers or availability. That isolated slice is now
committed at2b with [quick checks](evidence/stage3-i3-codec-quick-acceptance-v2.json),
[final review](evidence/stage3-i3-codec-review-acceptance-v1.json),
[package/notice acceptance](evidence/stage3-i3-codec-package-acceptance-v1.json) and
[all116 comparisons](evidence/stage3-i3-codec-reference-acceptance-v1.json).
The source/check sequence below is retained as the completed slice's acceptance
contract, not a new check assignment. Setter integration remains separate;
new source discrepancies return to lead.

Lead selects cached declared-Go focused `go test ./internal/inputs`, module
tests/vet and owning race checks; architect runs none. Freeze/commit the isolated
source and obtain affected independent final review before package verification.
The licensing-only package addition must be reviewed before its package gate;
prove exact installed notices, unchanged helper/tool/wrapper contracts and all116
complete comparisons with only the existing exclusions. This can accept the
codec in isolation, not set availability, temporary-file writes or mixed CLI
behavior. Setter integration still needs its separately accepted dynamic-TEMP
adapter/comparison boundary, original setter observations, source/tests/review,
package/private comparisons and the outstanding I2 real-Git/PTY gates.

### Proposed private temporary-identity capture/comparison

**Accepted for private preparation; implementer0 assigned.** Lead's
[design acceptance](evidence/stage3-i3-temp-design-acceptance-v1.json) and
[preparation assignment](evidence/stage3-i3-temp-preparation-assignment-v1.json)
retain the ten cells and all boundaries below. Packet preflight must prove the
closed attempt/result schema, each process's control-directory FD identity and
literal intermediate/fork roles; no widening is authorized. This is private
preparation only, not application source, capture, comparator execution or parity
acceptance. The [accepted fifteen nonmutating records](evidence/stage3-i3-nonmutating-original-acceptance-v2.json)
and [isolated codec/package116](evidence/stage3-i3-codec-reference-acceptance-v1.json)
remain separate. J/F/E establish dependency semantics; they neither predict
setter output nor permit replacing actual resulting lock bytes with parsed JSON.
No adapter, launcher, comparator, fixture or capture is authored by this brief.

Source checked here: [Setter][setter] chooses a fresh name per input, reuses it
for its sole matching experimental retry, checks warnings before reading it,
restores all selected original values, writes/renames, and ensures leftover
removal. The thirteen owning Ruby handler/lock/diff/logger/command/message/mirror
files inspected match their immutable oracle copies byte-for-byte. In
[SystemCommand](../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/lib/confctl/system_command.rb),
TTY::Command0.10.1 owns shell escaping, pipe topology, Running/Finished logs and
ExitError rendering. The unchanged [loader/schema](../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/tests/compat/harness/schema.go),
[dispatcher](../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/tests/compat/harness/dispatch.go),
[runner](../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/tests/compat/harness/run.go)
and [Normalize/Equal](../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/tests/compat/harness/normalize.go)
cannot supply a dynamic write operand or a public pre-exec PID callback.
Equal excludes exactly ConfigRoot, RunRoot, SourceRevision, Executable and
ExecutableSHA256; FixtureSHA256 remains compared.

**Assignable private owners and fixed boundary.** After disposition, implementer0
prepares only a new exclusive
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-temp-characterization-v1`
packet. Parent selects separate absent original inner/outer evidence roots.
Files are `README.md`, `manifest.json`, `GUARDS.sha256`, `inverse.json`,
`cases/M01.json` through `M10.json`, `plans/M01.json` through `M10.json`,
fixed input/response byte assets, `capture.py`, `launch.py`, `tool.py`,
a derivative `oracle-wrapper`, and private `compare.go`/focused tests/`go.mod`.
Python uses only the already-pinned interpreter/stdlib from accepted private
packets. The small Go comparator imports the unchanged local compat module
through a guarded local replace; it calls Load/Normalize/Equal, without copying
their implementation or downloading dependencies. Its later compilation/check
command needs parent selection in the declared cached Go environment. No
application/module/package install or public override is added.

Each case retains ordinary schema1 Case bytes, pinned source provenance,
a literal argv and initial files, empty stdin, TTY=false, the finite 30000ms
observation guard and the existing explicit normalization policy. Expected files
are absent; private plans are not accepted observations. Their schema1 is closed: case ID/fixture SHA; ordered evaluation
rows; ordered operations `{index,input,override_url,attempts}`; optional ordered
fake-Git rows. Each request row names the exact argv/CWD, stdin contract,
result stdout/stderr byte-asset hashes and exit0..255. Attempt fields are
`index,experimental,temp_action`; temp_action is only `no_write` or
`write {asset_sha256,bytes,mode:0644}`. Reject unknown/duplicate fields, omitted
required fields, extra rows and wildcards. All root expansion is resolved once
to the verified absolute private root before launch. Only a lock row has one
typed `{temp:operation_index}` operand, immediately after its one
`--output-lock-file`; no other argv or payload substitution exists.
Malformed JSON is an exact response asset, not an adapter parse operation.

**Finite cells and literal request expansion.** The following symbols are
preparation shorthand only: packet plans contain complete arrays/bytes.
Let R be `fedcba9876543210fedcba9876543210fedcba98`, O be
`0123456789abcdef0123456789abcdef01234567`, and Q be the one opaque argument
`topic/x?y=1&z=two words`. Every case has a flake and existing lock.
Base nodes use Git URL `https://example.invalid/shared`, old locked rev O and
root inputs in a,b,c,d order where used; retain an unknown ordered object with
J3's large integer, null/false, a nested array, J4's -0.0 and J6's valid Unicode.
Initial originals for a/b/c/d are respectively a fixed ordered object, false,
null and absent. Packet assets freeze exact member order/bytes; their role is
stimulus, never predicted pretty output. Do not embed TEMP/PID tokens in assets.

`E(A)` is exactly these three tool=nix rows, all exit0/stderr empty/no writes:
settings(auto), settings(7), then impure A, using the nine-call accepted spelling:

- `["eval","--json","--no-write-lock-file","--no-update-lock-file","--option","max-jobs","auto",".#confctl.settings"]`;
- the same array with `"7"` replacing `"auto"`;
- `["eval","--json","--impure","--no-write-lock-file","--no-update-lock-file","--option","max-jobs","7",A]`.

Both settings results are the fixed `{"nix":{"maxJobs":7}}` plus LF.
Channels/machine results are exactly the row's mapping serialized into a frozen
asset. Machine M03 appends one fourth eval with the third array's last argument
`.#confctl.inputsInfo.name-key`; no repeated settings or inputsInfo for another
key is allowed. No evaluation fallback is solicited in these ten cells.

`L(i,U)` is exactly
`["flake","lock","--update-input",i,"--override-input",i,U,"--output-lock-file",TEMP]`.
Retry `LX` prepends exactly
`["--extra-experimental-features","nix-command","--extra-experimental-features","flakes"]`.
These arrays omit the tool name; the actual executable must be private fake nix.
Git URL U is `git+https://example.invalid/shared?rev=R` unless a row overrides it.
Success has empty tool stdout/stderr, exit0 and a complete fixed lock response:
the processed input's locked rev becomes R, earlier processed revs remain R,
and unprocessed ones remain O. New root references point to distinct predeclared
node IDs; selected nodes contain deliberately different original metadata so
restoration of every selected original is observable. Freeze all response bytes,
including unknown fields; never compute them from the application's current lock.

| Cell and literal CLI argv (before root expansion) | Complete tool plan and deliberate stimulus |
| --- | --- |
| M01 `inputs channel set {gh,g} os Q` | E(channels), mapping gh/os=a,g/os=b; L(a,`github:owner/repo/Q?dir=sub dir`), L(b,`git+https://example.invalid/repo?ref=main&rev=Q`). a has GitHub locked owner/repo/dir; b has locked URL `git+https://example.invalid/repo?ref=main`. Both return complete success locks. This fixes opaque argument boundaries, unescaped dir/query behavior and two ordered operations. |
| M02 `inputs channel set --allow_shared {beta,alpha,beta,gamma,delta} os R` | E(channels): beta/os=b,beta/kernel=b,alpha/os=a,gamma/os=c,delta/os=d,outside/os=a. Exactly L(b),L(a),L(c),L(d), once each, complete success locks. Preserve repeated target output, first-seen dedup, immediate sharing warning, false/null/absent/object restoration and changed node references. |
| M03 `inputs machine set collision os R` | E(machineKeys) with `{"collision":"name-key","other":"collision"}`, then the fourth inputsInfo eval returns `{"os":{"input":"a"}}`; L(a) success. Exact-name precedence wins over the colliding reverse key; output retains the original argument. |
| M04 `inputs set --commit a R` | L(a) success, but response retains old locked rev O while changing metadata/unknown order. No eval or fake Git row. Observe rewritten bytes and no-change/skip-commit behavior rather than inferring it from the requested rev. |
| M05 `inputs channel set --allow_shared {alpha,beta} os R` | E(channels): alpha/os=a,alpha/kernel=a,beta/os=b. L(a) success; L(b) writes its fixed otherwise-valid response then exits73 with stderr `private second input failure\n`. No retry/Git. Observe retained first lock, warning, second TEMP cleanup and complete failure presentation. |
| M06 `inputs set a R` | L(a), exit0/no_write, empty streams. Observe missing-file diagnostic and absence after ensure; absence is not a created-file/writer claim. |
| M07 `inputs set a R` | L(a), exit0, exact bytes `{not-json` mode0644. Observe parser phase/error, original lock and leftover cleanup. |
| M08 `inputs set a R` | L(a) writes fixed valid response then exits1 with `experimental feature nix-command is disabled\n`; LX(a) overwrites that same TEMP with fixed success bytes, exit0. Both attempts must use one operation identity. |
| M09 `inputs set a R` | L(a) exits1/no_write with the same experimental message; LX(a) writes a fixed valid response, exits0 with `unable to download 'https://api.github.com/repos/owner/repo/commits/R': rate limit exceeded; using cached version\n`. Observe warning refusal before parse/rename and cleanup, without a third request. |
| M10 `inputs channel set --commit --downgrade --no-editor {alpha,beta} os R` | E(channels): alpha/os=a,beta/os=b; L(a),L(b) success using the same source URL and O→R. Then exactly the three fake Git requests below. This is fake message/failure evidence only, not an index, real commit, terminal or cancellation acceptance. |

Q/R/O in that table expand as literal string values, not shell syntax. M01's
responses resolve to rev R even though the requested rev is Q. This keeps
requested versus resolved revision observable. M10's initial originals are
ordinary objects for both inputs, with the same source URL; other typed-original
seeds remain in M02. M01 and M05 also retain unknown data from the base stimulus.
The resulting plan is sixteen operations/eighteen lock attempts, sixteen evals
and three fake Git calls, as source-derived request expectations, not observed
CLI results. All other requests fail the private adapter, retain evidence and
stop the batch; do not complete a missing row with invented data.

For M10 let M be ROOT/.cache/confctl/git-mirrors/SHA256 of the exact
`https://example.invalid/shared` URL. Private XDG_CACHE_HOME is ROOT/.cache.
Git argv is exactly `["clone","--quiet","--mirror",URL,M]` (exit0, empty streams,
no writes), `["-C",M,"log","--no-decorate","--left-right","--cherry-mark","--oneline",R+".."+O]`
(exit42, empty stdout, stderr `private log failure\n`), then
`["commit","-m",MESSAGE,"flake.lock"]` (exit1, empty stdout, stderr
`private commit refused\n`). MESSAGE is frozen before capture from the
pinned CommitMessage/TTY ExitError source: sorted set title, ordered a/b
eight-character revision summaries and the exact caught log failure text.
Freeze its full literal array, including newlines and expanded M; no any-message
matcher. This is a finite fake request expectation as in I2, not a predicted
CLI observation/golden. The application itself creates the mirror directory;
fake Git creates no repo/index/HEAD and invokes no hook/editor/network process.

**Launch identity, no-ctty topology and confinement.** Use the private held
launcher, not unchanged compat Run with an imaginary callback. Controller
forks a known child into a new session, with stdin an explicit empty pipe at EOF,
separate stdout/stderr pipes, umask022 and no controlling terminal. Record PID/start,
UID/SID/PGID/root/CWD and open pidfd with identity reread before release.
The child closes the controller-only descriptors and execs the derivative
wrapper in the same PID. Validate the actual immutable Ruby executable/argv and
start identity before accepting the first tool request; the same start/PID,
rather than a value declared by fake Nix, owns every TEMP. No ctty is material:
piped stdout alone would still allow current RunInheritedCommit to open /dev/tty
and start a relay. Require tty_nr=0 and no terminal fds; no PTY, stop signals,
real editor or helper is part of these cells.

Derivative wrapper changes only its complete PATH assignment to the private
fake-tool directory; all three original compat-tool prefixes are replaced as
one exact source span. Reverse that span to reconstruct the entire immutable
x96 wrapper, including the unchanged 1sr interpreter, pnyd Ruby, byn deps,
RUBYLIB and the two 5m source sites. Guard all those bytes and the source-blob
inventory; no Ruby load patch/monkeypatch or ambient PATH fallback.
Only nix/git/ssh aliases exist; SSH is a recording hard refusal. The fixed
private adapter is a leaf and never launches another executable. A future
candidate needs separately committed/reviewed setter source, accepted package
and exact wrapper/ELF/helper identities; only a separately reviewed PATH-span
inverse may select these tools. Preserve its sibling-helper resolver and no-ctty
launch, with no product environment override or assumption current2b implements set.

Use one per-case private Unix socket for the finite tool rendezvous, outside
the config snapshot. Its short socket name is reached through a separately
validated private control-directory FD (literal /proc/self/fd/N/name), with
sockaddr length checked; no external short-path alias or abstract public endpoint.
Controller holds the config directory FD opened before launch, with recorded device/inode/type/UID/mode and no symlink components.
The adapter sends schema1 `request {case_sha,tool,argv,cwd,stdin_mode,stdin_hex}`;
SO_PEERCRED supplies its actual PID/UID, independently validated against the
literal adapter executable/argv and recorded private CLI ancestry. The controller
is the sole request-index/state/write owner, checks full expected argv and
root/CWD identity, and returns only the row's exact streams/status after recording
effects. It authenticates/records each tool before releasing it; private protocol
FDs never reach the CLI and are not public SDK services. EOF, duplicate/concurrent
requests, unknown credentials/role/argv or a skipped row are capture errors,
not simulated product failures. Close both ends on all error paths.

TEMP must byte-equal ROOT + `/flake.lock.tmp-` + the independently bound
decimal CLI PID + `-` + exactly12 lowercase hex, with no separators/NUL/alternate
root/leading-zero PID. The socket request cannot choose a directory or mode.
Controller assigns its first valid occurrence to (case,operation); retry must
reuse the identical name, another operation must not reuse it. With the retained
directory FD, use a single basename openat, O_NOFOLLOW and O_NONBLOCK;
new writes require O_CREAT|O_EXCL. For M08's overwrite, first open without
O_TRUNC, fstat the same previously recorded regular inode/UID/nlink1, then
truncate/write; reject a replaced inode, symlink, directory or device before
writes. Compare root/CWD device/inode again, fstat/read back the open file,
and record bytes/mode/inode plus name-to-inode check. No follow-then-reopen,
glob, arbitrary relative write, tempfile rename or product cleanup in the adapter.
All other response rows are no-write. These checks confine adapter writes in an
owned fixture with no concurrent external writer; they are not a sandbox or
atomic snapshot guarantee against arbitrary hostile same-UID processes.

Probe each tool's inherited stdin with the existing one-byte nonblocking
classification (restore flags); record actual empty-open versus EOF, not an
invented empty read. SystemCommand calls must match captured-pipe empty-open;
M10's inherited commit has EOF. Any bytes are retained and fail the row.
Freeze the cleared environment using the accepted harness variables/locale,
private HOME/TMPDIR, XDG_CACHE_HOME=ROOT/.cache, NO_COLOR, empty PAGER,
CONFCTL_TTY=0 and no IN_NIX_SHELL, credentials, agent, editor or Git config.
Store the full launch env and each adapter env separately; validate each against
its frozen recipe with only the named root/run-root path bindings. The standard
event env retains its existing seven-field view. Any extra private protocol
variable is named in the manifest, outside semantic environment equivalence; no silent
environment stripping. CWD is ROOT for every request including Git -C.
Record stdout/stderr as bytes before decoding into Observation, and full actual
exit/signal/status/resource fields. Fixture deadline is only an owned observation
guard; no automatic retry or production timeout follows.

**Raw observations, correspondence and exact span inventory.** Keep immutable
launch identity, raw pipes/status, standard complete Observation, fixture bytes/
hash, adapter requests/replies and ordered boundary snapshots. At each blocked
tool rendezvous retain the complete config/log snapshot; record
before/after each controller write, including exact lock and known TEMP bytes/
modes or explicit absent. At the next request/final wait retain the complete
post-application snapshot. The synchronous Running log has already been flushed
at request admission; retain it even when a successful CLI later unlinks its log.
A phase observation establishes what was present then, not
which syscall renamed/unlinked it. Controller response-write provenance applies
only to its own FD writes; absent TEMP in M06 has no inode/write proof. Preserve
partial/failure raw records even when batch readiness fails. Do not turn a
nonzero product status into a controller failure when it is the planned cell.

The private comparator accepts two separately validated captures, never source
predictions as one side. Validate closed record keys, duplicate keys and trailing
data before decoding into the existing structs; an extra raw field must not
vanish through permissive JSON unmarshalling. It first checks identical case+plan+fixture hashes and
finite request/attempt chronology, then builds a bijection
(case,operation) → (original TEMP,candidate TEMP). Validate each independently
against that run's recorded CLI identity/root before any projection. No mapping
exists for an extra/missing operation, pre-request error, unlogged path or absent
candidate identity. Retry identity and the exact original operation/input/URL
are mandatory; elapsed time/PID/suffix similarity cannot select an operation.

On detached comparison copies only, project the following finite locations to
a typed operation token; retain original raw fields and an invertible span table:

| Location | Required anchor and allowed projection |
| --- | --- |
| events[k].argv[j] | The sole complete TEMP operand of its validated L/LX request; one exact event/operation/attempt. No other argv element. |
| That event's writes map and private TEMP snapshot path/name | The exact validated basename/full path key only, with collision rejection; file bytes, mode, type, absence and order remain compared. This structural key projection is required because names are map keys, not text leaves. |
| Final or request-boundary .confctl log Text | Only the TEMP operand inside the exact source-rendered Running command for that event/attempt, with its paired command ID/order. Parse Shellwords escaping by the pinned source grammar, verify the entire rendered command roundtrip, and preserve all surrounding bytes. |
| CLI stderr and any actually observed owning error log field | Only the path operand in the exact failed-command rendering tied to that failed event, or the source File.read missing-TEMP diagnostic tied to M06's successful no-write request. Freeze original rendering prefix/suffix, record byte offsets/lengths and prove unique anchoring after original capture. Other phases/fields are not implicitly added. |

No TEMP expansion is allowed in stdout, tool outputs, user args, lock content,
unrelated file/log lines or arbitrary errors. If original capture reveals an
additional occurrence or ambiguous rendering, retain it and return for a narrow
span disposition before candidate comparison. A text search may detect
unlisted occurrences but cannot authorize them. Error-only paths validate name
identity from the request; they do not imply file creation or a sampled writer.
No syscall/atomic-file or exact process-scheduling claims follow.

Each span record contains capture/file SHA, JSON pointer or exact map key,
event/operation/attempt, renderer, original bytes, byte offset/length and its
typed replacement; reject overlaps, escaped-boundary mismatches, duplicates or
out-of-range spans. Reserve comparison-token spellings and refuse any literal
occurrence before projection, so ordinary bytes cannot impersonate a token. Validate reconstruction in both directions. Convert to
standard Observation and call unchanged Normalize with the exact case policy,
then unchanged Equal on the projected copies. Do not add omissions: retain
fixture_sha256, complete state/events/streams, signals, results and causal order.
For each complete boundary snapshot, use the
same unchanged log normalization on a detached Observation state, then compare
all entries; no new filesystem field is discarded.
The five existing executable/root/source identity exclusions and existing
declared time/UUID/log policies remain exactly owned by harness. Supplemental
launch/inode/process identity evidence is structurally validated on each side,
not claimed byte-equal across launches; write assets, before/after file content/
mode, stdin contract and operation transitions are compared in full. Never
serialize parsed lock JSON to make it compare, globally replace PID/hex, strip
fields, edit Normalize/Equal or rewrite raw/accepted reference files.

The prepared comparator tests use a clearly synthetic valid pair plus mutations
of that pair: wrong PID/root/uppercase or short suffix; swapped a/b operand;
second operation reusing TEMP; stale retry TEMP; changed ordinary argv or one
lock/stdout/stderr/log byte; extra request/span/path occurrence; ambiguous or
overlapping span; map-key collision; missing identity/fixture mismatch; no-write
claim with a file; changed mode/result/causal order. All must refuse; positive
tests demonstrate only correspondence mechanics, not candidate parity.
After original acceptance, replay its own recorded spans losslessly and retain
negative copies separately. Actual candidate evidence still requires an actual
reviewed setter run and identical fixture bytes; a predicted original cannot
satisfy that gate.

**Readiness, cleanup and parent handoff — v6 M01 remains failed; both investigation owners released.**
Normal capture still requires the exact finite wrapper/Ruby/intermediate shell/
authenticated leaf roles and all request, span, state and FD checks above.
An unexpected executable/argv remains a fatal capture failure. The accepted
cleanup-only boundary permits individual abort cleanup of a proved private child;
it cannot admit a request, refresh a semantic role or produce an accepted case.
Even successful cleanup/ECHILD leaves that run failed. Lead
[accepted this private boundary](evidence/stage3-i3-temp-abort-boundary-disposition-v1.json)
and [assigned the bounded packet amendment](evidence/stage3-i3-temp-abort-boundary-preparation-amendment-v1.json)
to implementer0. That disposition authorized preparation; the completed v2
checks and separate original-capture selection are recorded below. No accepted
original outcome or actual candidate comparison follows from those checks.

Parent's [completed v1 static inspection](evidence/stage3-i3-temp-static-findings-v1.json)
read the complete private source/tests and all ten literal plans; 1189 mode/type/
byte/link/directory guards and 1143 regular hashes passed. At that v1 checkpoint,
no program, test or capture ran and complete inverse replay was not accepted.
Three bounded findings remained: M10's escaped ROOT template survives normal expansion; deliberate test
mutations attempt to overwrite0444 files; returned stdout/stderr pipes are
registered too late to retain early binding-failure bytes. Lead [assigned a
distinct v2 remediation](evidence/stage3-i3-temp-preparation-remediation-assignment-v2.json)
to implementer0, preserving all v1 bytes. Corrections are limited to the literal
M10 message, owned test-file permission setup/restoration and immediate ownership
of returned pipes, plus necessary namespace/derived guard/inverse records.
Protocol, ten-cell/37-row scope, results, normalization and application behavior
remain unchanged.

Parent's [completed v2 preflight](evidence/stage3-i3-temp-preflight-v2.json)
accepts all three owning corrections, 1271 guards/1216 regular hashes, five source
inverses in both directions, the whole original wrapper inverse and old81 map.
The nine other plans, cases, responses and catalog remain unchanged. Synthetic
comparator tests passed. The [first standalone build failed VCS metadata](evidence/stage3-i3-temp-comparator-build-finding-v2.json):
parent's pinned Go source inspection, `/tmp/.git` metadata presence and read-only
Git failure explain that selection; no foreign marker contents were inspected
or altered. The [bounded private build then passed](evidence/stage3-i3-temp-comparator-checks-acceptance-v2.json)
with only `-buildvcs=false`, declared local Go1.26.5/private module/import buildinfo
and exact source/manifests. Tests were not rerun; this is synthetic mechanics
and private build evidence, not original/candidate setter parity or a production
VCS-stamping change.

The [selected original-only v2 capture](evidence/stage3-i3-temp-original-capture-selection-v2.json)
[ended exit1 during controller startup](evidence/stage3-i3-temp-original-startup-failure-v2.json),
21.143956 seconds for that outer operation only. `proc(os.getpid())` failed
before controller.json and the serial one_case loop; the inner root contains
only the copied manifest. No CLI/case/tool/child launched, no original setter
bytes were captured, and cleanup_incomplete was not entered. Parent independently
retained/matched six failure artifacts and all1271 guards.

Parent's one read-only pinned-Python own-FD diagnostic, with no children/signals/
files, observed listdir's fd3 disappear after return while immediate readlink/
stat inside live scandir succeeded. Parent attributes the startup failure to
dereferencing the materialized FD list after its enumeration handle closed.
This is that observation and source explanation, not a universal atomic-snapshot, kernel or
C-implementation claim. Lead [assigned distinct v3 preparation](evidence/stage3-i3-temp-preparation-remediation-assignment-v3.json)
to implementer0: retain the live directory iterator through immediate per-entry
link/stat reads, changing only that owning span and namespace/derived records.
No exception suppression, role/permission/cleanup change or new observation
authority is permitted. All v1/v2 bytes/history, Go comparator/test bodies and
successful synthetic tests/private build remain retained; no rerun is assigned.
Parent then accepted [v3 static preflight](evidence/stage3-i3-temp-preflight-v3.json):
1371 guards/1305 hashes, three source inverses and the wrapper inverse, with
Go/launch/leaf/case/plan/assets unchanged. The [one selected original capture](evidence/stage3-i3-temp-original-capture-selection-v3.json)
[failed before M01's first request](evidence/stage3-i3-temp-original-role-failure-v3.json).
Its19 regular artifacts and27 process records are retained and were independently
hash/length/mode checked for this assessment. M01 ended failed_drained with
actual_echild=true, no cleanup_incomplete and no request/admission/tool event.
The held CLI3917034/start1102559836 was individually terminated and reaped;
parent found controller3917031/start1102559775 absent. Historical controller.json
state R is not current liveness. CLI stdout/stderr were empty and flake.lock/
flake.nix bytes/modes unchanged. This is no original setter outcome.

Zero-based rows6/7 have the same bound PID/start/private identity. Row6 nominates
the exact wrapper Bash plus its literal case argv; row7 reads the exact pinned
Ruby executable with that preceding wrapper argv. Frozen proc reads cmdline
before exe. These are sequential mixed fields, not an atomic role or a claim
about kernel timing. Row5's empty argv is diagnostic only. Later complete Ruby
cleanup samples cannot retroactively validate row7.

**CLI exec observation boundary — accepted for distinct v4 preparation.** Lead
[accepted the exact finite boundary](evidence/stage3-i3-temp-v3-observation-disposition-v1.json)
and [assigned v4 preparation to implementer0](evidence/stage3-i3-temp-preparation-remediation-assignment-v4.json).
Scope is only the already-held root CLI and its still-owned open pidfd. Frozen source
anchors are [capture.py](</tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-temp-characterization-v3/capture.py>)
SHA256 feaf5955e6a3375adb3f69f1f79d07e4c66cd532b2b964b2bf8ca5d4041949e4,
launch.py24–105 and the636-byte oracle-wrapper, all bound by the v3 manifest.
Launch performs setsid/chdir, inherited pipe setup, held identity/pidfd binding
and then one execve of the wrapper; the wrapper's literal exec names Ruby and
RUBY_MAIN. This supports only the following adjacent observation edges:

| Complete predecessor evidence | Nominated next exe | Permitted incomplete argv |
| --- | --- | --- |
| Held Python identity with exact full controller argv | Exact1sr Bash | Empty, or that exact held argv |
| Exact1sr Bash with packet/oracle-wrapper and literal case argv | Exactpny Ruby | Empty, or that exact wrapper argv |

Every literal path/argv comes from the guarded packet, not basename/version
matching. A predecessor must be the last completely validated CLI record, or
the complete first nominee in the same two-read observation. The latter may
anchor row6→row7 without committing the nominee as a registered role. Retain
both prior records and the new raw sample. A partial cannot anchor another
partial or advance the stage. No reverse edge, direct Python→Ruby partial,
Ruby→Ruby exit exception or transition after complete Ruby validation is
included. Existing complete Ruby recognition can still succeed without having
sampled Bash. Missing predecessor proof remains fatal.

Require the held PID/open pidfd, unreaped record and unchanged start/TGID,
controller PPID, UID/GID sets, caller PGID/SID, no-ctty, tracer0, cwd/root
identities and namespace identities. Require every existing private/FD check,
the original three pipe identities and exact guarded next-executable identity.
No read_errors, permission/malformed-read exception or unknown nonempty argv
qualifies. Preserve raw environment/FD data; a partial proves neither.
Executable/argv is the only allowed mismatch, and only in the table above.

Use a distinct observation-only result consumed solely by Tree.observe;
never return a partial dict as a complete register/basic identity or substitute
a stale record. Its diagnostic envelope retains raw/previous identities and the
edge but has no top-level role/state/PGID/FD proof. Existing raw logs remain.
Do not mutate records.first/last/semantic/pidfd, ruby_seen or cleanup bookkeeping;
role's Ruby flag may change only on the existing complete path. No new pidfd or
process registration may be justified by the partial. This private observer
boundary is accepted for preparation only; it adds no accepted live role.

| Frozen consumer | Required boundary |
| --- | --- |
| proc354–420; private475–497 | Retain all raw reads and existing error/private predicates; no general unavailable branch. |
| observe591–631; register557–589 | Apply the narrow classifier at known CLI child/nominee/reread and parent-resample sites. A partial ends that PID's observation for this pass: no queue insertion or children traversal through it. Before later traversal, require a fresh complete CLI role/FD/private refresh; a cached prior role is insufficient. Other roles remain exact. |
| peer633–649 → admit272–313 | Keep direct register calls strict for CLI and leaf; complete role/FD/environment/credential validation precedes any admission. An incidental skip cannot satisfy the proven traversal requirement. No partial reaches basic, peer_raw, temp writes or replies. |
| pump992; one_case1031–1095 | Existing pumping/watchdog can encounter a later complete sample; add no sleep/retry/warmup or replacement sample to accept this one. All37 admissions, boundaries, output/state and real completion proofs remain required. |
| signal_child688–706; reap661–686; drain708–741 | Unchanged independent kernel-child registration/peek and terminal reap-only branches. No partial is a live, signal, exit, reap or ECHILD proof; retained-live escalation remains exact. |
| tool.py; compare.go validateCapture518–610 | Leaf protocol is unchanged. Comparator consumes complete launch/admissions/observations, not process.jsonl; no partial projection, new omission or normalization is permitted. |

Source preflight must trace this tagged result through every caller:
unknown/new PID, changed start/private fields, backward/unknown argv, permission
errors and attempted partial-to-admission/traversal/cleanup use must refuse.
These are finite guard obligations; completed mocked checks are recorded below. The accepted boundary
addresses the observed known-CLI mismatch only; it cannot promise complete
cross-file proc snapshots. A mismatch at strict direct admission, another role
or outside these edges remains a failed capture for separate disposition.
No additional source prerequisite is identified for this bounded preparation.
The assignment permitted distinct v4 private packet authoring and one owning
synthetic Python guard test file before separate execution selection. Parent's
[completed v4 preflight](evidence/stage3-i3-temp-preflight-v4.json) passed 1482 guards/
1399 regular hashes and 279 history rows, including the inert socket; three
source inverses, test-addition/wrapper inverses and four AST checks passed.
The 45 preexisting function bodies except observe were byte-identical, and five
test DATA records matched original v3 rows. Plans/assets/protocol/admission/
cleanup/comparator remain unchanged. Parent checked all tag consumers: only
Tree.observe consumes the observation-only result, with no records/stage mutation.

The [11 pure mocked guard tests](evidence/stage3-i3-temp-observer-guard-checks-acceptance-v4.json)
passed exit0. Tool duration was 0.44859466 seconds; unittest reported 0.082 seconds,
distinct measurements with no aggregate timing claim. All 1482 guards remained
exact afterward. Synthetic data and mocked handles do not prove live kernel
ownership; unchanged comparator checks remain retained without rerun.

Parent [selected one original-only v4 capture](evidence/stage3-i3-temp-original-capture-selection-v4.json);
its [completed FD-observation failure](evidence/stage3-i3-temp-original-FD-failure-v4.json)
is retained. All 20 regular artifacts were independently byte/hash/mode checked
and all 29 process records read for this source assessment. Parent verified
all 1482 source/protected guards. M01 ended failed_drained/actual_echild=true,
with no cleanup_incomplete or remaining live handle; controller3997896/
start1102823953 was absent at parent's check. CLI3997898/start1102824023 was
individually cleaned and reaped. No request, admission, application boundary
or write occurred; CLI streams were empty and both flake files kept bytes/modes.

Zero-based row7's held-Python→wrapper empty-argv tag was diagnostic only.
Row11 is a complete pinned Ruby nominee; row12 retains the same Ruby exe/argv/
private PID but read_errors.fds contains FileNotFoundError. Frozen proc's
single try block covers directory iteration, readlink and stat; repr identifies
neither a particular FD/path nor the failing call. No precise close, permission
event, kernel timing, known-FD exception or setter outcome follows. Later
cleanup completeness does not repair the rejected sample.

**Per-request observation phase — accepted for private v5 preparation only.**
Lead [accepted the exact phase/current-pass ancestry scope](evidence/stage3-i3-temp-v4-request-phase-disposition-v1.json)
and [assigned distinct v5 to implementer0](evidence/stage3-i3-temp-preparation-remediation-assignment-v5.json).
Remove incidental full-tree/FD observation from ordinary pump calls and require
it at every existing private request rendezvous. A pending connection only
nominates a peer; it proves no ancestry or membership. A simple deletion at
pump is insufficient: persistent records are lifetime handles, not proof that
a parent/path was fully checked for the current request. The following bounded
consumer changes are assigned for private preparation; no execution or capture
is selected.

Source anchors are frozen v4 capture.py SHA256
550a98277dfe2f8fa7fe9e9d0069d65f210a34cb95ec60373b90a2ff2e6b5e74,
launch.py24–105, tool.py20–94 and the exact wrapper, verified against manifest
874be02c24bad6ccbfa647d5d2a0a101babba34f850ee862ae0abe22552957a3.
The leaf opens its own validated fd7/control directory, restores stdin flags,
connects, sends one finite request and awaits the existing reply before output/
exit. Thus no new wire acknowledgement or helper is needed. This is a source
response barrier, not a sampled claim that every Ruby thread or even the leaf
is already sleeping: parent/intermediate FDs are not proved quiescent.

- **Held launch and ordinary pumping.** Preserve exact fork-return PID/start,
  held private identity/open pidfd, release byte, original pipes, no-ctty,
  environment/wrapper/source/compiled-route guards and single controller-owned
  case tree. At pump1100–1119 remove only its incidental tree.observe call.
  Keep owned stdout/stderr pumping, socket acceptance, connection_start,
  duplicate refusal and existing watchdog. Add no alternate lightweight proc
  sampler, FD omission, sleep, retry, warmup or synthetic success. The existing
  outer P_ALL peeks and held pidfd remain ownership/status anchors, not role
  proofs; no startup or post-reply full-FD observation is claimed.

- **Fresh request ancestry.** peer741–757 still performs a full walk, but must
  positively require CLI, peer and each intervening nominated parent to have
  complete identities in this same admission pass. observe688–739 currently
  rereads some non-CLI parents only for start/Z and peer checks membership in
  persistent records. Tighten that path rather than treating either check as
  sufficient. Keep a pass-local map of fully validated PID/start/pidfd and
  nominated parent edges; it grants no new lifetime/cleanup authority. Start
  from the sole controller's own task children and the already-bound CLI,
  refresh complete parent role/private/FD/environment data before traversing
  that parent's task children, and bind each child through the existing strict
  two-read registration. Lead [accepted the optional register654–686 owner span](evidence/stage3-i3-temp-v5-register-parent-proof-disposition-v1.json)
  and [assigned its preparation amendment](evidence/stage3-i3-temp-v5-register-parent-proof-assignment-v1.json).
  Supply the optional parent proof only for semantic authenticated-request
  refresh; require semantic=True and a complete, current-pass nominating parent
  PID/start proof established before its task-child traversal. Historical
  known.first cannot stand for either fresh sample. After each complete private
  sample, require its PPID to match that exact parent and the same current-pass
  parent start proof before role/registration updates. The first check precedes
  opening a new pidfd; the second remains inside the existing failure-close try
  boundary. Preserve child start equality and pidfd ownership/close behavior.
  No duplicate binder or additional proc sample is added. With the optional
  proof absent, old binder behavior and all cleanup callers/owners stay exact.
  These sequential checks prove only the nominated sampled edge, not atomic
  ancestry or an unobserved parent state. Reparenting,
  missing edges or stale-only membership cannot satisfy the path. Record the
  literal task-child edge and complete samples. No global/reverse-PPID scan,
  credential-only admission or cleanup-only adopted role may substitute for
  the finite normal CLI→Ruby-fork/shell/leaf route. Source-selected shell
  optimization may shorten a *complete observed* path; no missing intermediate
  may be inferred. A partial/vanished parent leaves the path incomplete and
  therefore refuses the request; it cannot borrow a prior descriptor sample.

- **Admission remains authoritative.** admit272–313 obtains SO_PEERCRED and
  invokes peer before accepting the wire request. Preserve that ordering,
  strict direct CLI and leaf refreshes, exact expected executable/argv,
  PID/start/open-pidfd/private identity, fresh complete FD/environment reads,
  literal leaf environment equality and exact fd7/control-directory identity.
  The CLI must be complete Ruby, still the held PID/start with its original
  pipes; a pending socket or observation tag cannot establish that. No partial
  tag is accepted by register/basic/peer_raw/admissions, and no read_errors
  (including missing FD or permission) are suppressed. Existing wire/schema/
  case/row/typed TEMP, stdin, CWD and root-FD checks then precede the admission
  snapshot, TEMP action and reply. Repeat the entire proof independently for
  every one of the 37 rows; prior request success supplies no fresh FD proof.

- **Progress and terminal ordering.** The leaf's descriptor setup precedes
  connect; observation needs no reply and source leaf progress beyond the
  request requires that reply, so this adds no circular protocol wait.
  The existing request-EOF/socket deadline still fails incomplete or foreign
  traffic. It does not prove universal deadlock freedom or finite hostile
  cleanup. Keep one_case1131–1198 exactly ordered: early actual terminal event/
  ECHILD before all planned requests fails; after response, continue draining
  pipes until that exact leaf pidfd is terminal-ready before admitting another
  row; retain the concurrent/duplicate/extra-request assertions and timestamps.
  Pidfd readiness is not a non-child exit-status/reap proof. After the last row,
  require the exact CLI wait status, full final snapshots, normal drain and
  actual pipe EOF; pipe EOF alone cannot complete the capture.

- **Unregistered children and refusal.** Deferring observation leaves more
  children potentially unregistered before a request, early exit or abort.
  Preserve signal_child795–814, reap769–794, drain816–849 and retained_live851
  onward unchanged. Close admission first; the sole subreaper's current
  direct/adopted child records, full private predicates and P_PIDFD kernel-child
  proof can establish only the already-accepted individual cleanup authority.
  Terminal-only children use the existing single reap branch. Terminating a
  parent may expose later adoptees; keep draining until actual P_ALL ECHILD,
  never an empty sample. Unknown role is fatal for capture; cleanup-only proof
  never restores success. A surviving/terminal leftover after normal CLI exit
  still fails normal capture and enters strict abort handling. Ownership/
  permission/incomplete-live failure retains the controller and handles under
  cleanup_incomplete; do not exit, broaden signals or infer completion.

The accepted preparation scope is this observation-phase change plus the narrow
same-pass ancestry requirement in private pump/observe/peer plus the accepted
optional register parent-proof span. The rendezvous supports those
finite proofs without a new role, protocol, signal or cleanup authority, but it
does not guarantee a stable cross-file proc snapshot. Missing full FD/ancestry
proof at admission remains a failed capture for separate disposition, with no
automatic retry. Startup/exit samples and short-lived unobserved descendants
are not an exhaustive executable census under either sampling schedule. This
proposal accepts no unknown executable and makes no new sandbox/compiled-route
equivalence claim. All existing source guards, actual admitted-role proofs and
final state requirements remain necessary. No further source member is needed
to describe this bounded change; its runtime sufficiency is unproved.

The source/guard/inverse/callsite/handle preflight contract still requires tracing
every pump/peer/admit/write/reply/cleanup consumer and refusing stale-pass,
missing-parent, wrong-credential, partial-FD, early-exit/EOF, duplicate and
next-before-prior-terminal paths. Retain the exact register inverse, absent-proof
default-path/callsite proof and current-pass consumer trace. Owning mocked guards
cover new/known PIDs, either fresh PPID mismatch, stale/incomplete parent proof,
refusal before registration mutation/admission/write/reply and unchanged default
behavior. Mocks prove no live kernel ownership.

Parent [passed frozen v5 static preflight](evidence/stage3-i3-temp-preflight-v5.json):
1604 guards/1503 regular hashes; four owning inverses/full wrapper inverse;
325 prior-packet and 65 failure-map rows; 46 unchanged function bodies; exact
default register; whole one_case changed only by the pump observation deletion;
five DATA records and four AST checks. Parent corrected its function-hash
checker to retain the declared final newline; no source changed.

The [actual 20 pure mocked checks](evidence/stage3-i3-temp-observer-guard-failure-v5.json)
exited 1: 19 passed and one raised StopIteration. The partial-wrapper test's
finite fact lookup lacked its wrapper Bash executable identity, so the intended
partial/path refusal was not reached. This is a synthetic fixture finding,
not a runtime-source or live-ownership result. Tool duration 0.7731328960508108s
and unittest 0.425s are distinct measurements, with no aggregate claim. All
1604 post-check guards remained exact; no original capture or live CLI ran.

Lead [assigned distinct v6 preparation](evidence/stage3-i3-temp-preparation-remediation-assignment-v6.json)
to implementer0: only the failing existing test's scoped wrapper fact nomination
plus namespace/derived guards/inverses. Keep all 20 tests/five DATA, runtime
capture source/current-pass proof/admission/cleanup and other payload exact;
no catch/expected-exception/assertion relaxation or new role/authority.
All v1–v5 packets, failures and checks remain retained.

Parent [passed v6 static preflight](evidence/stage3-i3-temp-preflight-v6.json):
1693 runtime guards/1582 regular hashes; 407 prior-packet and 70 failure-map
rows; three source inverses/full wrapper inverse; four ASTs and 70 unchanged
payload files. Whole capture.py is byte-exact v5. The one-test fact nomination
retains the exact partial refusal and adds diagnostic/no-current-path/
no-authority assertions; the suite remains twenty tests. Parent's initial
unqualified AST lookup collided with the nested fact name; class-method-qualified
comparison corrected only the checker, with no packet source change.

The [20 actual pure mocked checks passed](evidence/stage3-i3-temp-observer-guard-checks-acceptance-v6.json)
exit 0. Tool duration 0.7882854472845793s and unittest 0.420s are distinct
measurements, not an aggregate. All 1693 post-check guards matched. These
checks establish mocked guard mechanics, not live kernel ownership or setter
parity.

Parent [separately selected one original-only v6 capture](evidence/stage3-i3-temp-original-capture-selection-v6.json).
It [failed M01 and entered cleanup_incomplete](evidence/stage3-i3-temp-original-incomplete-v6.json);
watcher /root/i3_temp_original_v6 retained exec handle32318 and sole controller/
subreaper4086384/start1103170911 until the separately selected failure-only release
recorded below. The 210 durable process records show a complete
request-path refresh followed by literal leaf-environment refusal: only OLDPWD
differed, absent in the prediction and equal to the exact M01 config root in
the leaf. No request/admission/boundary/write/event was accepted; recorded CLI
streams were empty and flake bytes/modes exact. Abort's first kernel peek for
Ruby was nonterminal; its subsequent strict live FD refresh recorded
PermissionError and refused before any signal. The repr names no specific
FD/path/call-site or precise kernel timing. No ECHILD/drain completion exists.

Parent later sampled the same controller S and Ruby4086393/start1103170979
Z with PPID4086384; leaf4086404 was absent. Those are independent samples,
not current liveness, complete child inventory, exit/reap proof or acceptance.
The permitted cleanup-incomplete/failed-partial/process records were hash/mode
checked and all 210 records read; no unrelated active artifact or application
was inspected. Frozen capture.py SHA353bc7cd840b3a94c5f952af62c1d484b82d501ba87a39981abf101c23a90964
is the source owner below; launch.py/tool.py and pinned kernel owners were
also byte/hash checked.

**Historical v6 retained-owner checkpoint — both owners completed143.**
Lead [accepted the conditional source assessment for preparation only](evidence/stage3-i3-temp-v6-owner-terminal-assessment-disposition-v1.json)
and [assigned implementer0 the finite read-only packet](evidence/stage3-i3-temp-owner-terminal-inspection-assignment-v1.json);
[delivery is recorded](evidence/stage3-i3-temp-owner-terminal-inspection-delivery-v1.json).
Lead [selected option(a) for conditional evidence](evidence/stage3-i3-temp-owner-terminal-conditional-premises-disposition-v1.json)
and [assigned the bounded authoring clarification](evidence/stage3-i3-temp-owner-terminal-conditional-premises-assignment-v1.json).
Parent [passed full frozen source/guard/handle preflight](evidence/stage3-i3-temp-owner-terminal-inspection-preflight-v1.json)
then [selected one read-only inspection](evidence/stage3-i3-temp-owner-terminal-inspection-selection-v1.json).
The single utility slot remained occupied by original watcher32318, so parent
used plain persistent tool handle60017 without an automatic timeout/cancellation.
The [durably completed conditional evidence](evidence/stage3-i3-temp-owner-terminal-inspection-conditional-evidence-v1.json)
records inspector4128535/start1103455515 parked retaining controller/root
pidfds5/6. This is completed inspection evidence, not an exited inspector.
All three frozen packet files and seven artifact hashes/modes were independently
checked; all 104 raw records were parsed, including 23 raw byte counts, eight
stat/status identity decodes and three complete controller bindings.

Both A/B boundaries contain sole controller task4086384 and only known Ruby
4086393/start1103170979. The child's first/second records are Z, PPID4086384;
its flags0 pidfd poll is exactly65 (IN|RDNORM), with no HUP/error/extra bit.
Final controller identity/sole task/readbacks agree. No failed or missing
measured predicate was identified in this recorded sequence. Historical leaf
4086404 absent from A/B remains absence, not an exit, status or reap conclusion.
The receipt has conditional_evidence_complete=true, but owner_release_authorized,
capture_success, collected_child_status and controller_actual_echild all false.

**Parent disposition — guarded original-controller release completed.** Parent
[accepted the three unmeasured assumptions as this controlled private fixture's operational basis](evidence/stage3-i3-temp-owner-release-assumptions-disposition-v1.json).
Observed current evidence, frozen source and actual initial kernel records remain
distinct from that acceptance; none becomes a lifetime attestation. The accepted
assumptions, limited to this bounded private operation, remain:
no external ptrace/injection/source replacement disturbed the guarded sole-owner
park or its SIGCHLD/subreaper/no-fork/no-wait behavior; no competing external
reaper or unobserved namespace/parentage escape invalidated the closed ancestry
and append-only child-set argument; and the running kernel implements the
specific full-group pidfd, fork publication, reparent-before-terminal and
child-list semantics used by that argument despite unproved image/patch/config
equivalence. Current no-tracer/namespace/task samples do not attest any of these
historical assumptions. Held pidfds bind identities, not historical completeness
or continued absence of external interference.

Parent [assigned the guarded original-controller release preparation](evidence/stage3-i3-temp-owner-release-preparation-assignment-v1.json),
[passed frozen source/guard/handle preflight](evidence/stage3-i3-temp-owner-release-preflight-v1.json)
and [separately selected one controller-only action](evidence/stage3-i3-temp-owner-release-selection-v1.json).
The [completed execution receipt](evidence/stage3-i3-temp-owner-release-execution-v1.json)
(SHA706483c52119a865e04bd08355feec9ade6fd702437981bd197714eaaabc726f)
records parent audit of 213 records, 46 raw byte counts, 13 independent stat/status
decodes, 15 completed artifacts and all 1693 protected guards. Exact A=B contained
only terminal Ruby; poll 65, final controller default/unblocked TERM and durable
intent/syscall correspondence passed. Exactly one flags0 pidfd SIGTERM to
controller4086384/start1103170911 was accepted. No child/inspector signal,
numeric/group fallback, retry or reap was part of that action.

The release program exited 0 in 0.650123698s, measuring that guarded action only.
Original watcher32318 separately observed its owned process complete with
exit143. Its 4379.9790415763855s from recorded start is duration of the retained
failed operation, not setter performance. M01 remains cleanup_incomplete;
no original P_ALL ECHILD, collected child statuses, successful drain/capture
or setter outcome follows. Kernel-reaper child action was not observed.
The accepted controlled-fixture assumptions remain unmeasured; no running-image,
production or I2 containment guarantee follows. Strict live-FD drain is unchanged.

Parent [assigned distinct inspector-only preparation](evidence/stage3-i3-temp-inspector-release-preparation-assignment-v1.json),
[passed frozen preflight](evidence/stage3-i3-temp-inspector-release-preflight-v1.json)
and [separately selected the inspector action](evidence/stage3-i3-temp-inspector-release-selection-v1.json).
The [completed inspector receipt](evidence/stage3-i3-temp-inspector-release-execution-v1.json)
(SHA571f260227572547962dd29d50492b9094d3215c1ddb4360298a56b219212f6e)
records nine helper/five bootstrap-loader bodies,30 direct/1693 protected guards,
122 raw records,23 byte counts,six independent identity decodes and14 artifacts.
Two exact empty own-child sets and final default/unblocked TERM preceded one
guarded inspector-only pidfd SIGTERM. Program exit0/0.327223028s measures that
action; parent-owned60017 separately completed143. Original32318 had already
completed143. Both failed-investigation owners are accounted for, with no
original-controller ECHILD, child-status collection, successful drain/capture
or setter acceptance. M01 stays cleanup_incomplete with all bytes intact.
Controlled-fixture assumptions remain unmeasured. This was not a session
lifecycle action. Only curated completed inspector receipts were read here;
no inspector packet, live proc or handle was accessed. The retained-live
criteria below are historical. The accepted v7 TEMP boundaries passed static
preflight, then mocked checks failed as recorded below. V8 was assigned the two
synthetic fixes; its completed checks, failed capture and owner releases are
retained in the [current TEMP checkpoint](#finite-running-phase-after-v9).
Application/setter and I2 work remain unaccepted.

The source assessment and pre-release conditions below are retained as history;
the completed action above does not convert them into a successful capture.
Frozen capture.py1326–1368 closes the connection/listener before abort; failure
in strict drain enters retained_live958–988. After durable escalation/diagnostic
output that route only waits and retains exceptions: no fork, wait/reap,
next case, source reload, resume/drain command or new socket. Its source cannot
be repaired live. Durable entry establishes this source route, not an exact
sampled instruction pointer. The watcher must keep handle32318; no signal,
outer cancellation or automatic owner termination is authorized.

The completed receipt alone cannot justify release. A possible *failure-only*
owner-release proof, for separate parent selection, would require all of:

- Rebind that exact controller through PID/start and an individually held pidfd,
  exact executable/argv/UIDs/SID/no-ctty/namespace and retained-source identity;
  read only its own task set/children. Require the same sole task, no tracer,
  preserved default SIGCHLD/no SA_NOCLDWAIT, and the immutable retained route
  with no asynchronous fork/reaper or competing waiter. An R/S state alone
  proves none of these. The original one-case ownership/subreaper proof and
  closed admission must remain intact.
- Take one complete own-task child enumeration, independently bind each listed
  PID/start/pidfd/private parent identity and prove its entire thread group
  terminal, not merely a stopped task or zombie leader with live threads.
  Never use unavailable live FD metadata as a permission exception. Unknown,
  missing, live, reused, wrong-owner or unprovable child refuses this finite
  intervention; it does not authorize a signal to that child.
- After all terminal proofs, reread the complete controller task/children set
  and exact identities; require equality, not sampled emptiness. No settle loop,
  retry or assumption about absent leaf4086404 is allowed. The reason for this
  second boundary is source ordering: pinned fork.c2318–2410 publishes children
  before execution; exit.c637–771 reparents before EXIT_ZOMBIE. Under the proved
  single-thread, no-wait/no-autoreap/no-ptrace/no-namespace-change premises, this
  retained controller's direct-child list cannot shrink, and newly adopted
  descendants append. Once every member of the first list is fully terminal,
  a complete equal second list would exclude an unseen still-forking subtree.
  This is a conditional source argument, not two snapshots magically becoming
  atomic: array.c718–772 explicitly warns of missed children during concurrent
  list removals. If any premise cannot be established, the argument fails.
- The [finite pidfs provision](evidence/stage3-i3-linux-pidfs-source-provision-v2.json)
  now closes the source delegate: manifest SHA
  f2e545f2040bcaec1998339226fe07a2a81b6353bf6bcc10e890a847c32aedc2 and all
  three source/query byte/mode/hash identities were independently checked;
  Contents base64 equals the separate Git blob and canonical blob SHA1.
  The [failed raw route](evidence/stage3-i3-linux-pidfs-source-provision-failure-v1.json)
  remains retained and is not claimed as provenance. At pinned Linux18ad16c,
  pid.c634–667 plus fork.c1825–1866 reject a flags0 pidfd for a nonleader or
  already reaped task. pidfs.c247–268 returns IN/RDNORM only after exit_state
  and !delay_group_leader; signal.h731–738 excludes a leader with remaining
  group threads. No task instead adds HUP. Thus a stopped or prematurely
  zombie leader is insufficient. This proposed check requires the retained
  identity, flags0 process pidfd and terminal readiness without HUP/error,
  then exact same PID/start/parent readback; disappearance/HUP is a refusal
  for this narrowly unreaped-child proof, not substituted exit/reap evidence.
  pidfs.c213–241 supplies fdinfo Pid/NSpid binding; -1/0 or namespace mismatch
  cannot supply the required identity.
- The finite parent observation would record the controller's current exact
  identity/sole task/source-park premises, raw complete first child set, each
  known child's raw stat/status PID/TGID/start/PPID/UID/SID/no-ctty/no-tracer,
  its independently opened pidfd flags/fdinfo and nonblocking poll result,
  exact identity readbacks, then the complete equal second set and controller
  revalidation. It must retain those pidfds through any later disposition.
  Terminal identity uses the previously complete private binding; this separate
  failure-only proposal does not demand a dead process's live exe/env/FDs or
  suppress their errors inside the existing strict drain. Unknown/new identities
  or unproved ancestry remain refusal. This source assessment itself authorized
  no observation; the later parent selection and measured conditional result
  are recorded above.
- The argument additionally needs the finite launched source to exclude ptrace,
  migration to another PID namespace, outside reparenting/CLONE_PARENT escape,
  source replacement or injection, and external competing reaping; equal
  sampled namespace/parent fields alone do not prove those lifetime premises.
  The durable initial kernel SIGCHLD action/subreaper records plus the unchanged
  one-thread retained route, not a remote sigaction query, underpin preservation
  of no-auto-reap. Any unsupported premise must be reported before intervention.
  Existing exit.c1619–1789 proves an external non-ptrace observer cannot wait/reap
  the controller's children merely by opening their pidfds; its own ECHILD
  proves no relevant completion. Provisioned upstream source is not proof of
  this running kernel's patches/configuration or an executed terminal census.

Only after lead accepts such a complete read-only proof could a separate,
explicit disposition end **only the individually bound private controller**.
That would relinquish terminal zombies to the kernel-selected reaper; it is
not this controller's P_ALL ECHILD, successful drain, child-status collection
or setter capture. The watcher may observe/reap its own controller through
its existing exec handle; no grandchild wait rights are implied. Parent must
explicitly accept that failure-only ownership/reaping boundary and preserve
the incomplete receipt. Any unknown child, failed proof, owner change or
permission error leaves the controller/handle retained for further explicit
disposition. No generic tree/group kill, ptrace, injection, new control protocol,
live source change or I2 production containment change is proposed.

#### Proposed evaluation recipe and abort terminal recheck

**Accepted v7 boundaries; distinct v8 test-only preparation assigned.**
Lead's [completed disposition](evidence/stage3-i3-temp-v6-remediation-design-disposition-v1.json)
(SHAf97346a80cf9995cdcabe225ef05fe4dc01e3b9a7d2337f1cfad43037cabad3f)
and [preparation assignment](evidence/stage3-i3-temp-preparation-remediation-assignment-v7.json)
accept the two finite boundaries and narrow abort-only typed register carrier,
original-probe lifetime and two drain arguments described below. Every detailed
predicate remains required: raw identities gain no authority, errors are never
removed, and no fabricated complete sample may satisfy a check.

Parent [passed complete v7 static preflight](evidence/stage3-i3-temp-preflight-v7.json):
1858 structured guards,1719 regular hashes,635 history rows,four source inverses,
full wrapper inverse,61 unchanged owner bodies and20 old test bodies. Default
semantic register remained exact; drain's inverse contains only the two nominee
arguments. The [selected pure mocked checks failed](evidence/stage3-i3-temp-observer-guard-check-failure-v7.json):
30 methods,exit1,nine reported failures across two methods. Eight reports came
from synthetic si_signo using a Signals enum where the unchanged predicate
requires a plain int; one came from the test's source read being intercepted
by its own proc-read mock. Tool3.155430316925049s and unittest2.732s are distinct
measurements. All1858 post-guards matched. No original capture or live CLI ran
in v7, and mocks establish no live kernel ownership.

Lead [assigned implementer0 distinct unexecuted v8 preparation](evidence/stage3-i3-temp-preparation-remediation-assignment-v8.json):
only the synthetic event's plain-int construction and scoped unmocked literal
source read, preserving negative cases and both fatal-capture assertions, plus
namespace/derived guards/inverses. Capture.py bytes and mode must remain exact
v7; no runtime controller, predicate, protocol or authority change is assigned.
Frozen v8 preflight and separate mocked-check/capture selection remain held.
No active v8/private source or capture artifact was read for this checkpoint.

Complete v6
leaf rows have OLDPWD equal to M01's exact config root; the Ruby CLI environment
lacks it. M01 admitted no request and is not a setter outcome. Frozen capture.py,
launch.py, tool.py and all ten plan bytes/modes matched
manifest59027567c17aff2a25c72481e27e7a7e9fd0f48ba3e2adcee96e67aeb80c53b0.
Capture remains SHA353bc7cd840b3a94c5f952af62c1d484b82d501ba87a39981abf101c23a90964.

**Exact evaluation recipe.** Original nix.rb413 calls cmd.run with
`chdir: conf_dir`. TTY Cmd.chdir/to_command adds
`cd <Shellwords.escape(conf_dir)> && <command>`; ChildProcess.spawn passes that
single string to Process.spawn. Pinned Ruby shellwords.rb159–183 specifies
argument escaping; process.c2564–2680/1754–1795 nominates literal
`["sh","-c",full-string]` through /bin/sh. The supplied Bash variables.c952–967
and builtins/cd.def136–169 describe exported OLDPWD and assignment from pre-cd
PWD. This is the source route consistent with observed M01. The supplied Bash
tree does not prove the nominated pwxj binary's compiled branch, shell lifetime
or exec optimization; actual identity/environment admission must still pass.

Let R be the already guarded absolute case config-root string. Expand ROOT in
raw operands first, then apply pinned Shellwords escaping. For these zero-based
plan rows only, the nominated executable stays the guarded /bin/sh target
`/nix/store/pwxj9ycwqd117yra6czifh3xfx5p88lh-bash-interactive-5.3p9/bin/bash`,
argv `["sh","-c",S]`. S is exactly `cd ` +
Shellwords.escape(R) + ` && ` + one of the following strings; each displayed
backslash before # is literal:

```text
A = nix eval --json --no-write-lock-file --no-update-lock-file --option max-jobs auto .\#confctl.settings
B = nix eval --json --no-write-lock-file --no-update-lock-file --option max-jobs 7 .\#confctl.settings
C = nix eval --json --impure --no-write-lock-file --no-update-lock-file --option max-jobs 7 .\#confctl.channels
D = nix eval --json --impure --no-write-lock-file --no-update-lock-file --option max-jobs 7 .\#confctl.machineKeys
E = nix eval --json --impure --no-write-lock-file --no-update-lock-file --option max-jobs 7 .\#confctl.inputsInfo.name-key
```

| Case | Exact evaluation indices and strings | Count |
| --- | --- | --- |
| M01 | 0:A, 1:B, 2:C | 3 |
| M02 | 0:A, 1:B, 2:C | 3 |
| M03 | 0:A, 1:B, 2:D, 3:E | 4 |
| M05 | 0:A, 1:B, 2:C | 3 |
| M10 | 0:A, 1:B, 2:C | 3 |

These are all16 evaluation requests; M04/M06/M07/M08/M09 have none. Each leaf
must match the complete current peer environment plus exactly `OLDPWD=R`:
launch_environment's HOME/TMPDIR/PWD/PATH/CONFCTL_TTY/NO_COLOR/PAGER/LANG/
COMPAT_CASE/XDG_CACHE_HOME/private-control/case-SHA bindings, exact GEM_HOME/
GEM_PATH/RUBYLIB, SHLVL="0" and underscore equal to literal packet bin/nix.
All absent keys remain absent. Pre-cd PWD is already R in this fixture.
Observed M01 does not establish the other15 environments. No auto-learning,
global whitelist or normalization is proposed.

Minimum owner spans are `Tree.role:535–566` for the evaluation-only cd prefix
and `Tree.peer:827–864` for the evaluation-only whole environment. Select via
the guarded plan's existing evaluations indices, not tool name alone.
Keep shared `rendered:260` unchanged: spans_for:1052/1092 and
verify_m10_message:1144 consume it for logs/errors/message text. TTY to_s differs
from to_command. Setter.rb117 instead uses Ruby Dir.chdir around cmd.run,
without TTY's chdir option: all18 lock attempts retain their current shell/env
recipe. All three M10 Git rows5/6/7 retain literal argv, underscore, stdin and
whole environment. Plans/assets/37 rows/result schema/spans/comparator, launch,
tool and admit remain unchanged. No extra source delegate is essential to
nominate these finite expectations; compiled-route limits and exact source/
shell-byte guards remain explicit later preflight/admission obligations.

**Abort-only second terminal peek.** Frozen signal_child:903–921 peeks the
exact child with `P_PIDFD/WEXITED|WNOHANG|WNOWAIT|__WALL`, then closes an
unknown child's temporary probe before strict register(semantic=False).
Register:654–692 can fail a first/second full live sample or find a terminal
event itself; it closes a newly opened registration FD on failure but keeps a
borrowed known FD. This permits the observed failure path without identifying
v6's failed descriptor, close, exact exit cause or kernel timing.

Propose one marked branch around that exact abort refresh, not a proc/private
exception rule or a semantic-admission fallback:

1. Keep the original probe open through refresh and classification. Borrow an
   unreaped known record's pidfd without transferring ownership; retain an
   unknown child's locally opened flags0 probe. Preserve the first-terminal
   branch and unchanged strict reap owner. After a first peek with no event,
   an unknown probe needs the same drain pass's complete private nominee
   (PID/TGID/start/UIDs/PPID/SID/no-ctty/root/CWD/namespaces), current direct-child
   nomination and exact pidfd PID before it is eligible for this fallback.
   Pass that already logged nominee from drain's two signal_child call sites.
   Incomplete/contradictory nomination cannot bind a fallback probe. Known
   handles require unchanged start/unreaped ownership. No consuming wait,
   competing reaper or SIGCHLD auto-reap may intervene.
2. Keep every strict live register predicate and its successful path. Only the
   explicitly marked abort refresh failure defined below may reach this branch.
   Keep the entire cause/traceback and raw records, then perform at most one separately
   labelled nonconsuming terminal peek on the original still-open probe.
   This is fresh kernel classification, not a proc retry or acceptance of
   the failed sample. No signal is reachable from this failure branch.
3. Only a genuine WEXITED terminal event with exact PID, owner UID and terminal
   code, plus the bound start/direct-child proof, may enter unchanged reap.
   For an unknown probe, match available terminal stat/status to that retained
   binding and repeat the exact event on the same probe before reap; do not
   insert a successful live registration. Known records keep reap's existing
   start/same-pidfd event checks. No event, ECHILD, closed/unowned handle,
   malformed/permission-failed terminal proof, identity mismatch, disagreeing
   repeat or missing required terminal metadata retains refusal. Sampled Z,
   stop/continue or an earlier error is not terminal proof. In particular the
   failed live-FD PermissionError remains recorded; it is not proof of exit or
   a permission exception for the independent terminal checks.
4. Keep reap:876–901 as the sole consuming wait4 owner, exact returned PID once.
   Continue only the abort already in progress and preserve capture-fatal,
   failed-partial and refresh-error evidence. Later actual P_ALL ECHILD can
   produce only failed_drained. Otherwise cleanup_incomplete retains ownership.
   Normal drain(False) still refuses leftover live or terminal descendants.

One additional register owner span is necessary: today's plain AssertionError/
RuntimeError does not distinguish failed live refresh from logging, allocation,
decode or identity errors. Do not catch arbitrary BaseException or classify
exception text. Propose a private AbortRefreshFailure carrying phase, raw sample,
original cause/traceback and optional actual event, constructed only when
semantic=False at first/second strict private rejection with raw exe/FD read
failure, or the existing actual terminal-during-eligibility branch. The strict
check has still failed. Decoded/malformed records, explicit private identity
contradictions, other read errors, pidfd-open/logging errors and ordinary
semantic registration remain unmarked fatal errors. The marker provides no
proof: the retained binding and independent terminal checks remain mandatory.
It changes no public/wire/result protocol. Lead accepted this narrow private
failure-carrier owner for the assigned v7 preparation only, with all predicates
and retained errors intact; no runtime acceptance follows.

Minimum cleanup owners are that register failure marking, signal_child's probe
lifetime/typed-failure branch and its two drain call sites passing the logged
nominee. Reap, proc/private and semantic registration behavior stay unchanged.
An unknown local probe may coexist with register's separately owned
FD: the sole-reaper/non-auto-reap child cannot be reaped/reused between opens;
check literal PID binding of both handles before any successful live signal.
The local probe closes once in signal_child's finally after signal, terminal
reap or refusal; register closes its new FD on failure or owns it in records
on success. Borrowed known handles remain for Tree.close after actual ECHILD,
or retained_live otherwise. No FD is silently adopted twice. Lack of a valid
unknown-probe binding remains a refusal, not a cleanup-completeness claim.

Source basis is verified Linux18ad16c exit.c1619–1789: P_PIDFD selects the
referenced PID, real-parent eligibility is checked under tasklist_lock,
WNOWAIT does not consume status, and ECHILD differs from an eligible child
without a terminal event. Pid.c634–672 supplies flags0 TGID pidfd identity.
Sequential metadata is not atomic; pidfd identity alone is not parentage.
Existing private-child/no-ptrace/no-competing-reaper premises and unproved
running-image equivalence remain. This closes only the specified refresh race
when terminal proof succeeds, not every abort or owner-loss case.

**Consumer proof and later checks.** Only abort TERM/KILL branches call
signal_child. Its failure path must return no role/admission/descriptor proof;
no fallback record enters request_handle, request_refresh/observe/peer/admit,
span collection or tool replies. In one_case:1326–1368 failure closes the
connection/listener before drain; tool.py's EOF can cause exit during cleanup.
This is a possible source ordering, not an observed exit-cause claim. Preserve
tool.py's one-request/no-fork body, launch identity, pump/next-leaf ordering,
reap/retained_live/close and guard/grace durations. No new sleep, retry, traversal,
signal target or protocol is proposed.

Future owning synthetic checks: all16 exact shell strings/full environments;
missing/wrong OLDPWD, missing cd or unescaped attribute refusal; unchanged18
lock/3 Git/shared-renderer/error/message bytes. For abort, cover known and bound
unknown refresh failure -> genuine terminal -> one reap/no signal/failed result;
no event/ECHILD/permission/malformed event/wrong PID-UID-start-parent/closed FD/
disagreeing repeat -> retention; initial-terminal and successful-live paths;
both marked register failure points and terminal-during-refresh; unmarked
decode/identity/logging/open failures never enter fallback; each probe/
registration FD closes once; semantic admission and normal-exit refusals
stay exact. Mocks cannot establish live ownership. No tests are authored or
selected by this assessment.

Both finite v7 boundaries remain accepted, including the unknown-probe lifetime,
private abort-only carrier and independent terminal-only branch. Completed v7
preflight and mocked-check failure are retained above; v8 was assigned only the
two synthetic fixes and namespace/derived proofs, with capture.py byte/mode
exact v7 required. No generic unavailable catch, relaxed permission or runtime
adequacy is accepted. Parent must inspect frozen source/guards/inverses/default
paths/consumers/handle ownership before separately selecting checks or capture.
The [current Running-phase brief](#finite-running-phase-after-v9) follows the
completed v8/v9 records. Preserve all v1–v9 histories, ten cells/37 rows,41 assets,
schemas and detailed predicates, protected601/config11/index116 and I2 production
guarantees. Setter/candidate/source/title/help/availability and I2 optional commit
remain unaccepted; next private source authoring is not yet assigned.

The persistent-handle contract remains exact: no outer timeout or automatic
termination; cleanup_incomplete retains the live handle and unresolved evidence
until parent explicitly takes ownership. The existing30000ms case guard ends
acceptance, not controller ownership. No automatic retry/adoption, actual
candidate comparison, setter application source or I2 native-commit acceptance
follows. This assessment read only frozen v3 private sources and completed
evidence; no active application/codec or private packet was inspected.

The [pinned Linux owners](evidence/stage3-i2-linux-containment-source-provision-v1.json)
and [proc/exec delegates](evidence/stage3-i2-linux-containment-delegates-provision-v1.json)
were byte/hash/mode checked. At commit18ad16c, `fork.c:2318–2410` publishes the
parent/children relation before the child can run; `exit.c:637–771` reparents
before making the exiting parent waitable. `array.c:718–772` explicitly permits
missed children during concurrent changes. `exit.c:1616–1840` supplies the
kernel-child test and wait completion below, while `pid.c:634–672` and the
retained `signal.c:4007–4112` supply individual pidfd identity/signalling.
These are source conclusions, not running-image equivalence or an executed
cleanup proof.

- **Sole owner and nomination.** Before the sole private case launch, establish
  the live controller as subreaper and sole wait consumer, with no SIGCHLD
  auto-reap, ptrace or unrelated concurrent child launch. In particular, run
  no comparator/build/utility subprocess while this tree is live. Retain the
  controller and launch identities. Existing known-parent task traversal may
  nominate normal roles; an unknown role obtains cleanup consideration only
  from the exact controller TGID/task `children` records after becoming its
  direct child/adoptee. No session-wide or global process scan, name lookup,
  sampled ancestry alone or signal to a process group is allowed.
- **Kernel ownership plus private predicates.** Retain each nomination and raw
  unexpected exe/argv. Require PID/TGID/start, all UIDs, direct PPID, the exact
  launch SID, `tty_nr=0`, the launch-bound PID/user/mount namespace identities,
  inherited filesystem-root device/inode, and CWD device/inode in the closed
  per-case private directory set. The retained case directory FD anchors that
  set; `/proc/PID/root` ordinarily denotes the inherited filesystem root, not
  a private chroot. Check all existing additional namespace/identity guards.
  Open an ordinary TGID pidfd with flags0, reread those identities, and use
  `waitid(P_PIDFD, fd, WEXITED|WNOHANG|WNOWAIT|__WALL)` without consuming status.
  With the sole-waiter/no-ptrace invariants, success with no terminal event is
  a kernel check of an eligible direct child; ECHILD is refusal, not ownership.
  This closes the gap left by PPID sampling. Keep the exact pidfd open and do
  not reap during registration. Close an unregistered FD on failed validation.
- **Cleanup-only action and sampling limit.** Only after all live predicates
  pass may the accepted exception apply the already bounded private abort
  sequence to that individual pidfd (`pidfd_send_signal` flags0), with raw
  requests/results retained. Never use a numeric-PID fallback or widen a role
  allowlist. Revalidate before escalation; kernel credential checks can still
  refuse a signal. A pidfd binds the process, not an atomic snapshot of its
  executable, credentials, CWD or namespaces. Sequential samples do not prove
  those fields could never change between reads or at signal time. This is
  sampled private-child authorization plus kernel parentage, not a sandbox
  or permission to pursue a child after a failed ownership predicate.
- **Fork, exec and terminal records.** A source-nominated fork copy remains
  cleanup-only until its existing complete semantic checks pass. An unexpected
  exec remains failed evidence even if its private ownership validates. Record
  ESRCH/ENOENT/disappearance without claiming exit, reuse or reap. A terminal
  `waitid` event on an owned pidfd needs no signal and is consumed exactly once.
  For a previously unregistered terminal direct child, the accepted separate
  reap-only path must preserve its kernel PID/UID/status and available start/raw
  records, confirm the controller's actual child relationship, then consume
  that terminal status once. Missing zombie exe/root/FDs confer no live-signal
  or semantic authority. If the terminal relationship itself cannot be proved,
  hold rather than invent a successful reap. This reap-only exception is
  accepted for private preparation only.
- **Unseen forks and completion.** Close request admission and stop new launches
  before individually terminating proved parents. A child forked before its
  parent dies is published before execution and reparents through the nearest
  live ancestor subreaper before that parent becomes waitable. Process actual
  subsequent controller-child nominations/waits, including another generation
  forked before termination; never use a sampled empty list as completion.
  While the sole controller remains alive, the same-namespace ancestry has no
  unrelated launches, and all remaining children can be validated/drained,
  actual `waitid(P_ALL, ..., WEXITED|WNOHANG|__WALL)` ECHILD after the final reap
  closes that ownership tree. A successful no-event return is not ECHILD.
  There is no bounded-time or hostile-process escape guarantee: namespace/SID/
  credential drift, an inaccessible child, an intervening live reaper or an
  unkillable task can instead leave cleanup incomplete.
- **Incomplete ownership is a retained live run.** Permission errors, malformed
  records, failed private predicates, unproved relationships or inability to
  drain remain fatal. Preserve raw reads/errors, known pidfds, root/control FDs
  and the live controller/subreaper; report `cleanup_incomplete`, unresolved
  identities and the exact last successful ownership/wait step. Do not exit,
  close ownership handles, advance cases, retry capture or claim ECHILD. The
  finite observation watchdog ends capture acceptance, not the controller's
  ownership duty. Its launch owner must retain the controller process handle
  and report escalation to the lead for a separate exact intervention. No new
  command socket, broad signal interface or automatic resolution protocol is
  selected here. A wrapper/watchdog that necessarily kills the controller at
  expiry cannot meet this branch; it must remain not ready until the lead
  accepts a concrete live-retention path. Controller death is not containment.

The shell source gap is now limited by the [exact Ruby3.4.9 provision](evidence/stage3-i3-ruby-spawn-source-provision-v1.json):
`process.c` SHA256
`ad6516491493664aa7ba188b675959dce61705eb3ec72354d5ef32d530a8e450`,
273566 bytes, mode0444, from the retained recipe archive; its patch does not
change this file. `rb_exec_fillarg:2564–2690` selects shell use for a single
string containing its listed meta bytes, including backslash, `#`, `?`, quotes
and newline (also leading assignment/reserved-command cases); otherwise it
splits only spaces/tabs into direct argv. TTY Cmd's Shellwords escaping of the
finite query/opaque arguments and `.#` attributes meets those source predicates.
`proc_exec_sh:1754–1795` names `/bin/sh` with literal `sh,-c,full-string` on
ordinary Unix. `proc_exec_cmd`/`exec_with_sh:1706–1750` separately have an ENOEXEC
shell fallback; `rb_spawn_process:4619–4666` selects fork/exec under its compile
condition. Preflight must nominate the exact full escaped strings, canonical
`/bin/sh` bytes/argv, Ruby fork copies and literal fake-leaf routes, not any
ambient shell. The supplied pwxj Bash hash
`6c0c9f9e6f743914df05ac147bc5dbde85580997150f0a5a14219c75ea196090`
is executable metadata, not proof of the compiled branch, shell PID lifetime
or exec optimization. Kernel.system's fake Git call retains separate literal
argv. Actual admission still checks complete runtime identities/credentials/
start/FDs; no role is accepted merely because this source route is possible.
No further source member is nominated by this clarification.

Lead accepted the cleanup-only live-child and terminal-reap exceptions and the
retained-live-controller escalation branch for bounded packet authoring. The
completed v2 preflight/comparator checks and v3 preflight remain retained.
V3's role-observation failure and v4's FD-observation failure remain retained
and drained; v4 preflight/pure mocked checks still stand within their limits.
The exact per-request phase and fresh ancestry proof remain accepted; completed
v5 preflight and its mocked-check failure are retained above. V6 preflight and
twenty mocked checks passed; its original M01 remains cleanup_incomplete after
the separately selected releases of watcher32318 and inspector60017, both143.
Controlled-fixture assumptions remain accepted operational basis, unmeasured;
no original ECHILD, status collection, successful drain/capture or setter
acceptance follows from those releases. V7's accepted evaluation/abort boundaries,
preflight, mocked-check failure and exact post-guards remain historical.
[V8 frozen preflight](evidence/stage3-i3-temp-preflight-v8.json) and
[30 pure mocked checks](evidence/stage3-i3-temp-observer-guard-checks-acceptance-v8.json)
passed with capture.py byte/mode exact v7. Its original M01 failed and retained
cleanup_incomplete; the separate
[original-controller release](evidence/stage3-i3-temp-owner-release-execution-v8-v1.json)
and [inspector release](evidence/stage3-i3-temp-inspector-release-execution-v8-v1.json)
accounted for tools56030/56490, both actual143. Those failure-only releases
prove no original ECHILD, collected child status, drain or capture acceptance.
No v8 owner is retained; old live-owner criteria/actions remain history.

#### Finite Running phase after v9

**Historical preparation boundary, completed in v10 within its finite limits.** Lead's
[completed disposition](evidence/stage3-i3-temp-v9-running-phase-disposition-v1.json)
accepted the finite Running span rule and independent comparator restriction
below. Retain this preparation specification and its then-pending gates as
history. V10's completed preflight/checks and failed original capture, followed
by the next unassigned source boundary, are recorded in the
[current M10 brief](#finite-m10-git-expected-environment-after-v10).

[V9 frozen static preflight](evidence/stage3-i3-temp-preflight-v9.json) passed:
2147 guards/1969 regular hashes,900 history rows/39 roots, six exact pure-eval
token corrections and inverses,66 unchanged payload entries, whole wrapper
inverse and four AST checks. Capture/observation-test bodies remained exact v8;
prior mocked/comparator results retained their limited scope without rerun.
The [one separately selected original capture](evidence/stage3-i3-temp-original-capture-selection-v9.json)
[failed in spans_for at line1257](evidence/stage3-i3-temp-original-span-failure-v9.json)
(receipt SHA256
`46ad16db20117bb1574403e5a82793a594152ee7152f0bd225497e141b9745c7`).
Watcher34446 completed1 in13.164179092s for the capture stage, not setter
performance. M01's raw CLI exited0, stdout65 bytes/stderr0; settings(auto),
settings(7), pure channels, lock a and lock b were admitted in that order with
exact literal response assets. Normal root terminal reap/status0, actual normal
P_ALL ECHILD and final failure-path ECHILD preceded failed_drained. No
cleanup_incomplete, retained owner or intervention exists for v9. M02–M10 did
not run. Parent independently verified the64-row map/53 regular artifacts,
514 process rows,15 boundary views and all2147 protected postguards. The source
assessment also checked that artifact map and request/asset/state correspondence.
Final lock bytes/mode remain the observed1429-byte0644 file, SHA256
`d6b57c88bc5c4714054045a1a38d2b28aa0ae688746f6fc5d1fab42ff468bfd8`.
There is no successful capture/span/comparator/parity/reference acceptance.

The omitted fields are log text under
`.confctl/logs/2026-10-11--19-30-18-confctl-inputs-channel-set.log`.
Indices below are zero-based; offsets/lengths count UTF-8 bytes in that text.

| Boundary and owning request/phase | Bound later request/operation/attempt | Command ID | Offset / length | Corroborating boundary |
| --- | --- | --- | --- | --- |
| 5; request2 post-application | event3 / operation0 / attempt0 | `2a0e2087` | 1625 / 149 | 6; request3 admission |
| 9; request3 post-application | event4 / operation1 / attempt0 | `a2c2492d` | 2012 / 149 | 10; request4 admission |

Field hashes are respectively
`9b5fafa7a5f51bb74b2e6dfcfced33564e5243efe7774a8ba3ab5434a6d3f822`
and `b237047b97a5f59135b574f829d491cb8375e8e86093e3e16a08534c3e9234c7`.
The exact operands end in `flake.lock.tmp-990342-7bcceb6e3bd6` and
`flake.lock.tmp-990342-ca6a7f6f91ca` beneath the recorded M01 config root.
Their complete Running lines, ordinary arguments and escaping match the
unchanged renderer; each identical line/key/ID occurs once in the immediately
following admission snapshot. Observation plus boundaries contain32 TEMP
occurrences:2 argv,2 write keys,2 state keys,14 proof paths and12 Running
operands. The existing collector covers30 and excludes exactly these two.
This census identifies omitted anchors; it does not create an accepted capture.

**Source order and owning correction.** Frozen capture.py:1372–1381 waits for
the next connection, snapshots post-application(previous request), then admits
the new request. TTY ProcessRunner:40–44 prints Running before spawn;
Pretty:14–17,46–55 renders cmd.to_command with ID/LF, and ConfCtl Logger.write
writes/flushes it. Setter's literal cmd.run under Ruby Dir.chdir has no command
cd prefix; Nix's evaluation chdir option does. Cmd's Shellwords escaping agrees
with the recorded query/revision arguments. This supports the recorded phase
order, not an atomic snapshot or precise compiled-spawn/kernel timing claim.
No unescaping, command-prefix rewrite or renderer correction is justified.

For a boundary belonging to request j, ordinary Running spans may refer only
to complete admitted events <=j under all existing anchors. Exactly one further
event index is eligible: j+1 in a **nonfinal post-application(j)** boundary.
Require the immediately following boundary to be admission(j+1), with the
identical literal log key and exactly one identical complete Running line,
including command ID. The full admitted request/event/operation/attempt/TEMP
identity must independently validate before any projection. Require unique
whole-command rendering/parse roundtrip, one exact TEMP operand, stable ID
ownership across snapshots, full raw/field hashes and exact byte spans.
This is post-hoc correspondence only: a pending socket or early log grants no
role, peer admission, write, reply, descriptor, cleanup or capture authority.

Refuse event >j+1, any future event in admission/before-write/after-write/final,
missing/incomplete adjacent admission, missing/duplicate/ambiguous line, changed
ID/ordinary bytes and every unknown/unlisted occurrence. Final observation-after
uses the complete admitted list. Structural state keys and TEMP proof knowledge
stay <=j: boundary5 supplies no operation0 file proof and boundary9 supplies no
operation1 file proof. Do not increment a shared limit for all state/proof spans.
No future inode, presence, absence or writer is inferred from the log.

The only prospective program owners are:

- `capture.py`: spans_for:1154–1258 Running eligibility and boundary context.
  Preserve sampling and the raw index/request/phase/state/Temps records.
- `compare.go`: project's Running branch:939–964 independently enforces the
  same <=j/adjacent-j+1 rule; a private local helper is permitted only if needed.
  The existing branch validates command roundtrip/ID/hash but has no temporal
  ceiling. validateCapture's boundary/known-TEMP checks do not supply that
  ceiling. A Python-only adjustment would leave this acceptance gap.
- `compare_test.go`: one isolated synthetic table test with M01-shaped positive
  adjacent placements and a negative nonadjacent placement. Recompute the
  negative's raw/field hashes so it tests phase refusal, not stale hashes.
  Keep the old synthetic builder and all existing assertions/refusal tests.
  Its current post-application snapshot precedes construction of the next
  Running line, so earlier positive tests do not cover this case. Synthetic
  records remain correspondence stimuli, never original observations.

Shared shell_escape/rendered, source-sh matching, failed-command/M10 message
rendering, snapshot/one_case, launch/tool/role/admission/FD/environment/cleanup
owners, other comparator renderers, validateCapture/Load/Normalize/Equal and
all cases/plans/assets/catalog/37 requests/schema remain byte-identical.
Retain causal request/operation/attempt order, command-ID ownership, fixture
identity, ordinary state/stream/log bytes, overlap/key-collision checks, lossless
inverse reconstruction and the final unlisted-occurrence refusal. No global
PID/hex/backslash/log-text stripping, arbitrary prefix matching, unknown-span
learning or lock JSON reserialization is permitted. Preserve every v1–v9
packet/failure and the existing116/nonmutating15/codec/J/F/E evidence.

**Finite source guards and preflight.** The frozen v9 owner hashes are
capture.py `91283e6935f3370b6ce2a7e6e5138a4664ac8584c279d636ecf173045451e66e`,
compare.go `74e5684bd707c0150a2a1a954cd0c594cda20217f51869beb7818991d0f6088e`
and compare_test.go
`614a89d9701290794bcce0f9529bb77672991577dae28fcf891c1c7e32ac9cfb`.
In the later distinct packet nominate these four additional read-only delegates;
they are available source facts, not claims of previously present v9 guards.

TTY paths below are relative to the exact root
`/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/tty-command-0.10.1/lib/tty/command/`.
The Ruby path is exactly
`/nix/store/pnyd647xzsszp5r6vicpsl7q9fsz5xyk-ruby-3.4.9/lib/ruby/3.4.0/shellwords.rb`.

| Source | Bytes / mode | SHA256 |
| --- | --- | --- |
| TTY `process_runner.rb` | 5608 / 0444 | `5d63130809b415a8ddc4080a4f159ca2fc489938933a768cc69cea28339ef773` |
| TTY `printers/pretty.rb` | 2280 / 0444 | `3830490db9cf3f16405cb0d0c35b337e6c8aa7202d1461a8dc70ea5de35747d0` |
| TTY `printers/abstract.rb` | 1201 / 0444 | `298dbfb2a55bf69db817e509291752d001640e457405b10e164505ae53d380b9` |
| Ruby `shellwords.rb` | 7709 / 0444 | `9098e16b132cfecd9db62676da06b0a4a71cfe9fa2f78ab4137bfa77074e9492` |

A future source assignment must retain exact forward/inverse owning spans and
unchanged-owner/default-path proof against frozen v9. Separate namespace and
derived manifest/guard changes from those three owners. Inventory the two added
spans and statically prove lossless forward/inverse reconstruction of all32
occurrences against immutable failed M01 data; never write a reconstructed old
capture or mark it accepted. Parent separately selects source/guard/consumer/
inverse/AST preflight, any mocked/comparator checks and any fresh original-only
capture. None of those program executions is selected by this brief.

Only after parent accepts the completed document hashes may the next distinct
packet refresh exactly the two current coordination guard rows for design.md
and stage3-design.md. Preserve both complete superseded dictionaries and all
frozen v9 history as historical proof; do not rewrite old packets or retain
contradictory current-path claims. All other protected601/config11/literal-index/
116, source2b/config0c, package/SDK/pin and exclusive-root obligations remain.
No new cleanup protocol or I2 production ownership/TERM/grace/terminal policy
is selected. Source authoring remains unassigned pending parent acceptance;
setter/title/help/availability/candidate and I2 optional commit remain unaccepted.

#### Finite M10 Git expected environment after v10

**V11 completed: all ten finite original observations accepted.** Lead's
[finite M10 disposition](evidence/stage3-i3-temp-v10-git-environment-disposition-v1.json)
(SHA256 `67b24eabeba149bc545a882e83f97c4c0462038e35faae656ade506b72aed061`)
was followed by distinct v11 preparation and [completed frozen preflight](evidence/stage3-i3-temp-preflight-v11.json).
Parent verified 2869 guards / 2576 regular hashes / 1611 history rows, four
source inverses and the whole wrapper inverse, 69 unchanged payload entries
and 69 unchanged qualified capture owners. Exactly two current-document guard
rows were superseded with authorization; the other 2299 prior guards, old
dictionaries, 30 old mocked method bodies, default peer path and comparator
Running guards remain exact.

The [one focused mocked method was selected](evidence/stage3-i3-temp-focused-mock-selection-v11.json)
and [accepted with exit0](evidence/stage3-i3-temp-focused-mock-acceptance-v11.json).
Tool elapsed 1.1026262398809195s and unittest 0.501s are distinct records;
all 2869 postguards remained exact. The old 30-method suite was explicitly not
run because of historical couplings. This mock supplies no live kernel
ownership or compiled-route proof.

The [one original-only capture selected for v11](evidence/stage3-i3-temp-original-capture-selection-v11.json)
[completed and was accepted](evidence/stage3-i3-temp-original-acceptance-v11.json)
(acceptance SHA256
`828b669bb028c01cbef186e174da2a74829c798a1c898c07bd2f381760956254`).
Watcher `/root/i3_temp_original_v11` owned tool19185, which completed0 with
outer stdout260/outer stderr0. Parent audited 478 inventory rows / 382 regular
artifacts, 3759 process rows, 37 admitted requests, 116 boundary records and
330 full-field/aggregate lossless span inverses; all 2869 postguards matched.
Every case records actual final P_ALL ECHILD, an empty live list and empty
cleanup failure. M01–M09 CLI outcomes are 0,0,0,0,1,1,1,0,1. M10 admitted all
eight requests, including three fake-Git requests at indices5/6/7; their fresh
raw environments each contain the fixed 16 keys with `_` and OLDPWD absent.
The earlier separate predictions for rows6/7 are corroborated only for these
finite requests/results. M10 original CLI1/stdout0/stderr241 is distinct from
overall controller0; fake responses supply no real-Git or I2 acceptance.
No retained owner or intervention remains.

The watcher timestamps 18:58:20Z–18:59:24Z have second resolution. The recorded
31.00412007s is one blocking wait, not total capture duration or setter
performance. Parent's boundary checker was corrected to decode raw lstat/hex/
hash records into the semantic Go mode/text/link representation; this changed
neither source nor evidence. Expected remains empty, with no reference copy
or alias. Actual private comparator/candidate execution and setter application
source remain unselected and unaccepted; later source/comparison design,
assignment, checks and captures require separate lead disposition.

The v10 account and preparation specification below are retained as history;
their then-unassigned and then-unobserved statuses are superseded by this v11
checkpoint. The nine v10 records remain historical. All failures, owner-release
receipts, detailed recipes and protected scopes remain intact; original-only
corpus acceptance supplies no candidate parity, title/help/availability,
I2 optional commit or production replacement.

[V10 frozen preflight](evidence/stage3-i3-temp-preflight-v10.json) passed parent
inspection of 2301 guards/2104 regular hashes, 1046 history rows/42 roots, five
source inverses, whole wrapper inverse, 68 unchanged payload entries and 69
unchanged Python owners. The two Running additions reconstructed all 32 old
M01 occurrences without writing an accepted replacement capture. Following
[separate selection](evidence/stage3-i3-temp-comparator-checks-selection-v10.json),
the [focused/full synthetic comparator checks and private build passed](evidence/stage3-i3-temp-comparator-checks-acceptance-v10.json),
with all 2301 postguards exact. These results establish their finite synthetic
mechanics, not original outcomes or live kernel ownership.

The [one selected original-only capture](evidence/stage3-i3-temp-original-capture-selection-v10.json)
[failed at M10's first Git peer](evidence/stage3-i3-temp-original-environment-failure-v10.json)
(failure receipt SHA256
`2a9f08f90d062cdc3eabf42ee17f6e4677e8f646fc0e2282a5de7a35507e5a8b`).
Parent verified 458 inventory rows/362 regular artifacts and 3544 process rows.
Nine produced records retain CLI outcomes 0,0,0,0,1,1,1,0,1 for M01–M09;
parent verified their request/response assets, field hashes and 268 typed-span
inverses. Those records and the all-ten original corpus remain unaccepted.
M10 admitted settings(auto), settings(7), pure channels, lock a and lock b only,
with 14 boundary snapshots. Its first Git request 5 had no wire/admission;
there is no successful M10 capture. Failed_drained records actual final
P_ALL ECHILD at process row 455. Tool 45577 completed 1 in 49.985931s for the
capture stage, not setter performance. Abort reap statuses 1/125 are not the
planned Git results. Final M10 stderr has 280 failure/abort bytes; it is not
empty. No retained owner or intervention remains. All2301 postguards matched
according to parent; no source/reference change or parity acceptance follows.

**Observed recipe discrepancy.** Complete leaf 1353391/start1105041406,
role leaf-5, appears at zero-based process rows 418/419/422/423/427/428;
registrations 420/424/429 precede the environment refusal. All six raw environ
samples are 1253 bytes, SHA256
`e9091da548c1b6d21c0993ac8d8f61f3638d591aa97442bd354c8bdebc14c05d`,
exactly equal to complete Ruby 1352694/start1105041087 row 431. Their 16 decoded
keys match every common expected value. The sole expected extra is
`_=/nix/store/pnyd647xzsszp5r6vicpsl7q9fsz5xyk-ruby-3.4.9/bin/ruby`;
actual `_` and OLDPWD are absent, not empty strings. Subsequently adopted
cleanup child 1353424 is not that peer. This is a complete environment mismatch,
not a permission/read-error/role exception or evidence of the later Git rows.

The source route remains finite. Immutable GitRepoMirror.setup:17–24 and
git:65–69 invoke TTY with the exact clone operands and no chdir/env option.
Cmd's Shellwords assembly produces a single shell-safe string; ChildProcess
spawn:67 passes that string to Process.spawn. Pinned Ruby process.c:
rb_exec_getargs:2515+, rb_exec_fillarg:2564–2690 and proc_exec_cmd:1734–1758
select direct argv for this nonreserved, meta-free string and pass the
inherited environment without synthesizing `_`. The held launch recipe has
no `_`; the wrapper exports its fixed variables then uses explicit Bash exec.
Bash execute_cmd.c:4188–4196 unexports `_` after builtins; variables.c:4336
filters exports; builtins/exec.def:194–231 passes export_env directly to exec.
Ordinary external dispatch instead calls put_command_name_into_env at
execute_cmd.c:5811–5820/variables.c:5158–5160. This supports the observed
Ruby/clone equality and the earlier shell-based Nix leaf `_` value. It proves
no uninstrumented compiled branch, shell lifetime, exec timing or general
build equivalence.

Assess the unobserved rows separately: request 6's exact mirror `git -C ... log`
operands are also shell-safe, through GitRepoMirror.log:32–40/git_repo:59–62.
Request 7 instead uses Inputs::GitCommit:4–12 Kernel.system(*args) inside Ruby
Dir.chdir; process.c rb_f_system:4846+ reaches the multi-argument direct route.
Its message's spaces/newlines/backticks remain literal argument bytes. Neither
source route adds `_` or Bash OLDPWD. Predict the same 16-key dictionary, but
retain request 6 empty-open stdin versus request 7 inherited empty-eof stdin.
Neither prediction is an observed request/result; any later mismatch refuses.

**Only prospective program owners.** In frozen v10 capture.py, change only
Tree.peer's expected construction:930–934 within peer:904–945. Select validated
plan.case M10 and indices 5,6,7, asserting the finite nominated git row. Use the
fixed launch recipe plus guarded GEM_HOME/GEM_PATH/RUBYLIB and SHLVL=`0`.
The exact 16 keys are HOME, TMPDIR, PWD, PATH, CONFCTL_TTY, NO_COLOR, PAGER, LANG,
COMPAT_CASE, XDG_CACHE_HOME, CONFCTL_PRIVATE_CONTROL, CONFCTL_PRIVATE_CASE_SHA,
GEM_HOME, GEM_PATH, RUBYLIB and SHLVL. Values remain those frozen recipes and
constants; never derive them from sampled CLI/leaf env or the incoming request.
Require `_` absence, not optional presence, ignored value or empty value.
Preserve the existing default line verbatim for every other row:
`expected.update(SHLVL='0', _=str(PACKET / 'bin' / row['tool']) if row['tool']=='nix' else RUBY)`.
Keep the exact whole-dictionary equality, evaluation OLDPWD rule and subsequent
fd7 identity assertion unchanged. No generic route classifier is introduced.

The consumer order stays exact: admit obtains SO_PEERCRED, calls peer for a
new current-pass complete ancestry/role/FD/env/credential proof, refreshes both
leaf and Ruby root, then checks environment and fd7 before request-peer-path.
Only afterward can admit read/log the wire and validate full argv/CWD/stdin/
TEMP/order before any boundary write or reply. No stale/partial identity or
pending socket grants authority. The existing event-environment projection
and full raw peer/process evidence are unchanged; no `_` normalization is added.
All role/register/request-pass/admission/cleanup owners, launch/tool/wrapper
behavior, plans/cases/41 assets/catalog/37 rows/M10 message, protocol/schema,
rendered/snapshot/one_case, comparator bodies/tests/module and Load/Normalize/
Equal remain exact, including independent Running phase enforcement. Preserve
no-ctty topology, strict ECHILD/retained-live ownership and all I2 guarantees.

Append ONE isolated mocked method in observation_test.py for exact M10
rows 5/6/7, with independent fixed 16-key dictionaries and literal frozen argv.
Positive absence must pass the environment boundary. Negative `_` values of
empty/Ruby/private-tool, extra OLDPWD, changed common value or missing required
key must refuse before request-peer-path/wire/write/reply. Neighboring Nix
evaluation and lock controls must continue to require their exact private-nix
`_` value. Keep all old builders/DATA/test bodies/assertions byte-identical;
mocked handles prove no live ownership or compiled spawn behavior. This method
is specified for later authoring only, not authored or selected here.

**Frozen identities and required proof.** The v10 packet is
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i3-temp-characterization-v10`.
Its capture.py is 87708 bytes/0555, SHA256
`112b0114fa971717ef99e6cde2c3fc0b0ee1331bdcbb2bb54291cb68eac5a084`;
observation_test.py is 99009 bytes/0444, SHA256
`7590d8483156e5c570d146a7d221e645f23bbe7d51cb22deb2636eeed6cfcd02`.
M10 plan SHA256 is
`a156e7f04162836cea980aa355ebd899c3099e77db114d95a7ac7ff917717c13`;
case SHA256 is
`c727ee20aedcaa05d0f2452d2fdba24c3faf58a3cd5c0743ef1dd2b52e428ef7`.
Later preparation must give exact forward/inverse spans: removing the finite
branch and restoring the original one-line update reconstructs the complete
frozen capture.py after separate namespace inversion. Peer prefix/suffix and
every other owner/default path remain byte-identical. Deleting only the appended
test reconstructs the complete old test file; old assertions are not adjusted.
Inventory namespace/derived guard changes separately from the two owning spans.

Nominate exactly these four further source guards. TTY uses the same exact
dependency root recorded above. Bash paths are relative to
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-i2-bash-source-provision-v1/source/bash-5.3`.

| Source | Bytes / mode | SHA256 |
| --- | --- | --- |
| TTY `child_process.rb` | 5757 / 0444 | `2b07c87294027065994a692128387f56c3f7e3974922377fe809ff129fa9f40b` |
| Bash `variables.c` | 173996 / 0644 | `e5c8be22b2805b32edcc50d75bf36fc767e8f540b403c50c2e48b6783591bd2e` |
| Bash `execute_cmd.c` | 184014 / 0644 | `edca6ab242353ca928d2d991eb5cd92d6267b6be39f990aac6532263bfe0548d` |
| Bash `builtins/exec.def` | 7222 / 0644 | `9c7eec0d33255fc89967e9a4ccaf1bfb15fda9b32aac49c08f9e0a947dc85589` |

The prior source assessment verified the three Bash files against exact named
regular members of the already-provisioned archive SHA256
`0d5cd86965f869a26cf64f4b71be7b96f90a3ba8b3d74e27e8e9d9d5550f31ba`;
none of its ten hash-verified retained patches targets them. Existing exact
Ruby process.c/TTY Cmd/runner/original mirror/message/commit guards remain.
This provenance is not compiled-route or later-result proof.

V11's two authorized document guard supersessions are completed history, not
authority to refresh any frozen packet. A later separately assigned packet may
supersede only these two current rows after parent accepts the new document
hashes, retaining complete old guard dictionaries and every frozen v1–v11
packet/failure/owner receipt, without duplicate current claims. The nine v10
captures remain historical; the ten v11 original observations are accepted.
Source2b/config0c, protected 601/config11/literal indexes, existing116,
nonmutating15/codec/package/J/F/E, SDK/pins and exclusive-root obligations remain
exact. Subsequent source/comparison assignment, frozen preflight and separate
checks/captures require lead disposition; no actual comparator/candidate run,
setter/source/title/help/availability or I2 optional-commit acceptance follows.

Before any capture, parent must accept all literal assets/37 request rows,
full controller/adapter/cleanup source, byte inverses, exact field/span schema,
finite negative tests and AST/syntax preflight. Guard original wrapper/runtime/
deps/source blobs (retain the earlier28 proofs and add only named delegates),
all retained116, the15 raw/normalized/nonmutating-v1/v2 histories, J/F/E records,
core2b's complete601 byte/Git-mode/lstat/symlink inventory, config0c's11 rows,
both literal indexes/entries, package/SDK/pins and exclusive absent output roots.
No clean555 assumption or exclusion of codec changes. A changed source binding
returns to parent, not a refreshed self-approved manifest.

Then a fresh parent-selected watcher may run exactly the ten original cases
serially once. Lead accepts actual original output/lock/log/error bytes and
span inventory before setter source is delegated. A later candidate sequence
needs meaningful quick checks, intended commit, independent final review,
matching package/content proof, then private comparison. Fake commit-message
evidence never closes I2 real-Git/PTY/native optional-commit gates. Preparation,
capture, comparator execution and setter authoring remain separately gated;
this brief authorizes none of them. No deployment/default/merge or new dependency
is proposed.

### Finite observations, checks and completion

**Fifteen original-only nonmutating records accepted.** The
[completed v2 receipt](evidence/stage3-i3-nonmutating-original-acceptance-v2.json)
(SHA256 `b3a8ab505804652fb5c328d78c3e6d43b89c7cbba0334ed7aa661fd125a3b138`)
records one capture, 23.335114 seconds for that stage only: three help exits0,
three missing-rev arity exits64 and nine refusal exits1. The unchanged cases cover
missing flake before channel extra-arity, root missing/corrupt lock or unknown
input, unsupported type/missing GitHub metadata, channel sharing/no-match and
unknown machine. Twelve cases have no external calls. The other three each
perform settings(max-jobs auto), settings(7), then impure channels or machineKeys
with max-jobs7: exactly nine eval calls. No inputsInfo, mutation, Git, SSH or
commit call occurred. This is original evidence only, not candidate parity.

All111 completed artifact byte hashes/lstat modes and 15 raw/normalized identities
were independently checked; fixture_sha256 remains retained. Selected complete
help, arity/PP, sharing refusal and event records were read. Initial files retain
bytes/modes; help creates no log effects, while refusals add only logs. All three
set help NAME/synopsis/options/defaults/wrapping/blank lines and root/nested/deep
arity PP are now observed. Channel help says `allow_shared`; the sharing
error says `--allow-shared`. Preserve both literal observations; no correction,
renderer adaptation or source assignment follows. Raw/normalized bytes and
normalizers are unchanged, `expected/` remains empty, and no aliases or new
reference copies exist. Parent's receipt retains exact source601/config11 and
both literal indexes; existing116 and isolated-codec package acceptance remain
unchanged.

The [v1 guard failure](evidence/stage3-i3-nonmutating-preflight-finding-v1.json)
preceded every CLI capture: multicall coreutils received `--check` without its
sha256sum applet. Its four raw records were hash-checked; the
[static inspection](evidence/stage3-i3-nonmutating-static-inspection-v1.json) and
[bounded remediation](evidence/stage3-i3-nonmutating-preparation-remediation-assignment-v2.json)
remain history. Parent's [v2 preflight](evidence/stage3-i3-nonmutating-preflight-v2.json)
retains 28 source-blob proofs, all15 unchanged cases, four whole-file inverse
proofs and only the two namespace changes plus literal sha256sum alias/derived
metadata with the added 87th external guard. The
[capture preparation](evidence/stage3-i3-nonmutating-capture-preparation-v2.json)
authorized that single v2 operation; no retry or recapture is implied.

Dynamic-TEMP adapter/comparator preparation, the later ten mutation cells and
setter/title/help/availability/reference/application authoring remain unassigned.
I2 optional-commit is blocked/unaccepted; requested-blocked and mechanism/runtime
work stay held. These observations confer no replacement/default, merge or
deployment readiness.

After dynamic-TEMP disposition, propose ten private original-first cells:
(1) channel inputs spanning GitHub dir and Git query with opaque rev and typed/
ordered originals; (2) repeated channels, dedup, all-original restoration and
allow_shared warning; (3) name/key collision machine resolution; (4) metadata-only
rewrite/no commit; (5) second-input failure retaining the first replacement;
(6) missing TEMP; (7) malformed TEMP plus cleanup; (8) same-TEMP experimental
retry success; (9) matching retry followed by cached/rate-limit refusal;
(10) grouped set title/downgrade, ordinary mirror error and Git commit refusal.
Pure tests cover the remaining URL/truthiness variants, nonmatching/second exit
failure and generic cached-warning branch already owned by I2. Any extra original
capture is a lead-selected gap, not a Cartesian expansion. Embed false/null/
absence/nested large numbers/order in these seeds; record source-only limits.

Quick checks: actual Set/ordered codec/selection/message tests; real disposable
filesystem partial-write/rename/cleanup tests with injected failure boundaries;
Main help/PP/warning/no-effect/typed-error routes; retained I2 title/output and
116 comparisons; module/harness vet/tests and owning race checks. Freeze, commit
and obtain independent affected final review before package/private comparison
and uncertain real-Git work. Prove exact installed wrappers/helper and all new
complete objects/state after only the accepted correspondences. Reuse the I2
real-Git/editor/background/cancellation gates; add a bounded setter lock/index
commit path after those close, with no new terminal mechanism. No publication,
default adoption, deployment, schema migration or complete I3 parity is implied.

## S1a: complete test-connection leaf design

**Proposal and boundary.** This subsection owns only the entire experimental
`test-connection` leaf, following lead's S1a assignment and interim numeric
wait-status/wait-error dispositions. Source/preparation/check/capture/review
work is not assigned by this document. The earlier SSH outline below remains
a contract for later SSH units; its possible process extraction and inherited
terminal modes are not part of S1a. Installed116, private M01–M10 and additional15
remain separately accepted finite gates. The [I2 disposition](evidence/stage3-i2-containment-assessment-disposition-v1.json)
continues to block real optional commit; no supervisor/cgroup search, signal
repair or weaker cancellation guarantee follows.

**Exact source basis.** Product head is
`e544c3dfef54fe2b58f434912b3181b4201f46a5`, private parent893e663/config0c.
The inspected21 Go/CLI/test/harness owners match their files in the accepted
immutable snapshot
`/nix/store/91d63v3xas3cqqw1mr9shr0rm9df15sg-10wgv2q8s2511qib7xn6ixmbj951zj3n-source`,
bound by the [e544 package receipt](evidence/stage3-i3-go-M02-package-acceptance-v1.json).
Principal current SHA256 identities are core/cli.go
`b0734646abf05274471be784c6a637f5de3ad3c202bf55dac18a1d75a13e24c5`,
core/process.go
`831f2bcbe24c4987ba3d85e1b5bd2d7497bada5202dc22cf26755daaf1bdab59`,
core/log.go
`60929ec12c368d837c2635271d940a4ba6dfc236d70ff3a3599a5890ed77106d`
and core/cancellation_linux.go
`c13da67bbeb71233b4789cab7cacdcf7ebf3e0f9e7a052ed767076fc02c4be30`,
all relative to `internal/`. Main currently has no test-connection dispatch;
the declared leaf is unavailable. Current Engine.Machines/Select/List and
captured Process provide its ordinary dependencies. Status's carried-host
selection and subsequent input/generation queries are not reusable leaf behavior.

The immutable Ruby oracle is cc40679d267165aecfa569128438bb55fe910268.
Read-only source root R is
`/nix/store/687gh0mm2wkglzjadgchdnymam67jm9a-source/lib/confctl`.
Owners, all source claims rather than new observations, are:

- R/cli/cluster.rb297–327, SHA256
  `acf225bdc994db2c8eea77cf06a1f97824a27183f2b689a4745a24038ffb7a92`:
  selection, confirmation, sequential loop, rescue and final summary.
- R/cli/command.rb6–25,73–95,163–225, SHA256
  `3dea0727a68ee472cf170a00c4ba368121eb99351d6c5e76366b7d341f02f5d0`:
  logger lifetime, confirmation, name/key/pattern/filter/managed order and table.
  R/cli/app.rb353–370,540–544, SHA256
  `5a36902f44b7acaec1a6120269c5a4c755ddfd365cea004a53433dda10d7cdbd`:
  leaf declarations and failure log path. AttrFilters/TagFilters remain the
  source of filter semantics; malformed filters are BadCommandLine.
- R/machine_control.rb18–24,89–90,101–103,155–184, SHA256
  `8459dce118ea1da898bb2f69f225681db8e2237802c608c5cc94a35fed70940b`;
  R/machine.rb96–109, SHA256
  `59a774a077d2545b2bfa508e5effdc854196e74dae8085c13bd77d1a0982220e`;
  R/machine_list.rb60–72,114–122, SHA256
  `25c6eb0f47ede17ee0dd6b0c326d77b21db0375b0f9595a0a7aeca9e852b779e`:
  remote/local argv, timeout options, managed/runnable and inventory order.
- R/system_command.rb1–11, SHA256
  `4695f3518c75003940dcd1ecb558247648271cfb6d61287dda34d5787ca02493`,
  and R/logger.rb, SHA256
  `411807c834b088e470536b86e138b6d6949ad9a7e2fafa8d94ee5ec6af8b3217`:
  TTY::Command writes to the command log, color false; CLI header uses PP,
  symbols are pruned, successful completion unlinks the log.

The exact dependency root T is
`/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/tty-command-0.10.1/lib/tty`.
T/command.rb run/execute has SHA256
`78964497292b918b651d56fdb44dd1e23843f562dc213539026a08c2e5f0eeea`;
T/command/process_runner.rb (run!, write_stream, read_streams, waitpid) has
`5d63130809b415a8ddc4080a4f159ca2fc489938933a768cc69cea28339ef773`;
exit_error.rb has
`fbdfe88194096b17d576ee0a4777bece343c185475089e9aa917af70ec1884de`;
truncator.rb has
`c8682a19c12e840c3dce6b1db08191a4c0ed62cb92aa572e31876f0f18ed36a1`;
result.rb has
`b066f7e6d91c84c299dc8ee0ce6b0da145581aee20aac2351766d51b93e126c6`;
cmd.rb has
`133f0b19cc661aefb360c52be0be208d3cbf5b886618f8acea6e4c7729398fce`;
child_process.rb has
`2b07c87294027065994a692128387f56c3f7e3974922377fe809ff129fa9f40b`;
printers/pretty.rb has
`3830490db9cf3f16405cb0d0c35b337e6c8aa7202d1461a8dc70ea5de35747d0`.
The pinned Ruby3.4.9
/nix/store/pnyd647xzsszp5r6vicpsl7q9fsz5xyk-ruby-3.4.9/lib/ruby/3.4.0/shellwords.rb
SHA256 is
`9098e16b132cfecd9db62676da06b0a4a71cfe9fa2f78ab4137bfa77074e9492`
at that exact selected path.
GLI2.22.2 app_support.rb223–250,285–289 under the same gem root has
`eecfd443fd17abd2aa3049579e093f056f5da36ee0baa3102a6932b9b901b154`:
error prefix, blank line/help for BadCommandLine, and ordinary exception exits.

The [retained Ruby spawn-source provision](evidence/stage3-i3-ruby-spawn-source-provision-v1.json)
nominates process.c
`ad6516491493664aa7ba188b675959dce61705eb3ec72354d5ef32d530a8e450`.
Its rb_exec_fillarg2575–2690 detects shell metacharacters; rb_f_spawn5011–5028
raises the actual spawn error. TTY::Command passes a command string.
The remote last argument contains an escaped space, so a shell can mediate
remote execution; the simple local `cat /proc/uptime` can take the direct route.
Do not infer an observed exit from this source nomination or equate a shell's
status with the ultimate tool's signal. Runtime/default load path nominations
do not establish loaded-feature, patched-image or compiler equivalence.
No new source fetch is needed for these named routes; actual selected shell/
interpreter resolution must still be bound before a signal/spawn observation.

**Smallest proposed application owners.** Add internal/core/test_connection.go
and test_connection_test.go. Keep workflow and private presentation in core:
there is no new internal/ssh or internal/process package and no SDK API.
The production entry is Engine.TestConnection(inv cli.Invocation, in io.Reader,
out io.Writer) error. Its private testConnectionDeps.Run has signature
func(context.Context, string, []string, []byte) (Result, error), supplied as
Process in production. A private runTestConnection worker receives that seam;
there is no mutable global test hook. Private helpers own runnable filtering,
connection argv, confirmation and completed-exit/log display. Table output uses
Engine.List. Returned filter errors get a testConnectionArgumentError wrapper;
all other failures remain invocation errors. This permits finite injected
failures without replacing actual-code selection or the production runner. Tests may seed Engine.Inventory
and SettingsCache but must also exercise Main with disposable Nix/SSH tools.

Core/cli.go gets one typed handler branch after ordinary registry/parser/help/
availability and log setup, before the generic ls/status path. It delegates
selection to this leaf, owns CLI exit/log retention and uses a leaf-specific
typed argument error for filter failure/help. It must not call Status.
Core/log.go gets a narrow LogTestConnectionCLI(inv) header owner; append
actual-code tests in existing core/log_test.go. It consumes the existing
declaration/FirstEncounter/value metadata for precisely managed, attr, tag and
yes, preserving aliases, repeated values, nil/defaults, encounter order and
all ignored trailing operands. Do not route it through the input boolean-only
parent-key logger or change input/update/set headers. Test-connection has no
GLI parent-key entry. Reuse the accepted final arguments-field layout only
where its source context applies; retain existing atomic serializer/PP limits.
No generic PP serializer or global log-whitespace change is assigned.

In internal/cli/registry.go append TestConnectionHandler and include it in
the existing validity/Available conditions; in builtins.go change only this
leaf's handler/availability after the complete implementation is selected.
Keep its existing declarations and FreeForm positional policy. Existing
registry_test.go, parser_test.go and core/cli_test.go own the affected
availability/help/parser/no-side-effect assertions; preserve unavailable ssh,
cssh and all other sentinels. The existing help renderer should need no change:
an available leaf loses only its experimental unavailable annotation. Any
new observed byte mismatch requires lead disposition before widening help.go.
experiments/confctl-go/README.md may later add only the leaf to the capability
sentence/table and explain sequential captured behavior; catalogue/reference
bytes, product defaults and package expressions are not source owners.

Lead accepted two prospective private metadata additions in core/process.go:
an unexported numeric signal field populated from the already obtained
syscall.WaitStatus, and unexported waitErr retaining the one actual cmd.Wait
error. Keep Result.ExitCode, Signal text, Command, public return/error behavior,
JSON and every current caller exact. No second Wait, signal-name reverse map
or invented shell128+signal value. The existing finish/cleanup/accounting
sequence remains unchanged. The leaf checks context cancellation and returned
start/process error first, then typed non-*exec.ExitError waitErr (including
copy/WaitDelay), before classifying a completed host failure. A completed
*exec.ExitError is not itself a spawn/wait infrastructure failure. Add focused
metadata/JSON/current-caller tests with the leaf tests; do not change shared
error policy. The exact pinned Go1.26.5 os/exec/exec.go922–960 SHA256 is
`0bbfd988045f66e78e7416a1a0d47016ea966c65323d2c6ca7a18cdf4b7b5df0`
under /nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src.
Normal exit or a wait-error snapshot does not prove universal pipe drain.
The unchanged cmd/confctl-go-prototype/main.go, snapshot-equal SHA256
`110fe4de5bcc2d18f258c8df26b7f46ad16b3a10bef5259bb01f915ee9e583d9`,
cancels context on received INT/TERM and preserves its outer130/143 exit
mapping. Those invocation statuses are distinct from a target's status;
S1a neither changes this owner nor certifies Ruby signal/terminal equivalence.

**Ordered leaf behavior.** Parse/registry failures and immediate help still
precede log creation and tools. After opening/logging test-connection, call
Machines(false), which retains required-flake/evaluation behavior: cached
singleton settings, independently owned evaluator settings and machinesJson.
Impure mode comes from those settings, never from a fixed shorthand. There
are no machineKeys/inputsInfo/generation/status calls, input mutation or hooks.
Compile attribute filters after inventory; apply current exact-name-before-key
precedence, surviving key matches before patterns, attribute/tag filters,
managed default yes (y/yes, n/no, a/all), then runnable. Runnable means no
CarrierName and non-nil Target.Host: exclude carried entries even if they have
their own host, without rerouting them to the carrier. An empty string target
is not a nil target. Preserve inventory order; no sorting/dedup or new metadata
coercion/validation policy. Zero positional arguments selects all eligible
machines; only args[0] selects, later operands (including late --help/options)
are ignored by execution but retained in the log. Empty runnable result fails
with `No machines to test` before confirmation or any SSH/cat.

When yes is true, skip both table and prompt. Otherwise write exactly
`Test SSH connection to the following machines:\n`, then List(selected,nil,true)
using configured columns, then the existing Ruby prompt
`\nContinue? [y/N]: `. A leaf-local read-line adapter may be used to preserve
Ruby strip of NUL/ASCII whitespace instead of broad Unicode TrimSpace.
Accept y/Y after strip/downcase; n/N emits one newline then fails with Aborted;
empty/other answers repeat the prompt, not implicit no. A final non-newline
answer is still consumed; exhausted input raises `end of file reached`.
Emit one newline on accepted y or n. Do not add a TTY requirement, deadline,
default answer or make non-EOF reader failures into a handled host result.
Existing Engine.Confirm/SDK/site behavior remains unchanged. Blocking prompt
cancellation beyond its existing semantics is not certified or repaired here.

For each selected machine, sequentially construct a fresh argv. For remote
targets it is exactly ssh, optional `-F CONFCTL_SSH_CONFIG` when nonempty,
`-l root`, optional `-p PORT` when decoded port differs from22, then
`-o ConnectTimeout=3 -o ServerAliveInterval=3 -o ServerAliveCountMax=1`,
literal target and one final `cat /proc/uptime` operand. Localhost means exactly
target `localhost`; argv is only `cat /proc/uptime`, with no SSH options or
root-shell/sudo lookup. Keep literal arguments, CWD=root, inherited environment
and captured separate stdout/stderr, with Process input=nil (empty-open pipe,
not inherited stdin and not explicit EOF). No -t/-tt, BatchMode, shell
evaluation of user operands, NIX_SSHOPTS injection, new retry or routine
deadline. Existing SSHArgs can construct the fixed command's base argv and
the leaf inserts its six option tokens immediately before target/command;
do not modify default SSHArgs callers. Existing timeout flags constrain
OpenSSH, not the whole invocation or localhost cat.

Successful uptime output is consumed and discarded, including stderr; the
computed uptime is not displayed. Do not add a numeric validation failure
that Ruby's discarded conversion does not impose. For a completed ordinary
nonzero host result, print the exact TTY-style diagnostic on CLI stdout:

``Unable to connect to NAME: Running `COMMAND` failed with\n  exit status: N\n  stdout: OUT\n  stderr: ERR\n\n``.

COMMAND is TTY Cmd's Shellwords display, not strings.Join(argv," ") or the
generic commandError shape. In this fixed leaf, preserve the existing literal
runner and use a small local display adjustment for Ruby's escaped percent
(the current ShellJoin safe set includes %, Ruby's does not); preserve quote,
backslash, newline and space boundaries. NUL/native encoding/invalid metadata
limits are not repaired by a new parser or input restriction.
OUT and ERR use Ruby's strip semantics and `Nothing written` if empty.
TTY retains all stdout; its stderr result keeps first32768 and last32768
bytes with `\n... omitting N bytes ...\n` only when bytes were skipped.
Apply that bounded result presentation in the leaf, not a Process capture cap.
For ASCII byte-boundary cases the source predicts the concatenated result;
multibyte/chunk behavior remains explicitly unproved until characterized.
The command log receives original chunks, not the diagnostic truncation.

Independent child termination can be a handled TTY exit failure; use only
accepted original-backed numeric presentation. Test both local/direct and
remote/shell paths before choosing that mapping. Cancellation is always an
invocation error, even alongside a completed nonzero/signal result; stop before
the next target and omit the success/failure summary. The same applies to
spawn and non-exit wait/copy errors. Do not continue after them or return a
successful summary. The leaf-specific log adapter must not fabricate Finished
after a start failure: Ruby prints Running before spawn and no Finished when
spawn/read/wait raises. Existing Engine.Process logs are unchanged for other
callers. TTY chunk arrival/log interleaving versus Process's aggregated buffers
is a retained finite characterization gap, not permission to add a stream
framework or claim all-input logging parity. A required stream seam must be
returned to lead before expanding this owner set.

After all handled outcomes, print exactly
`\nResult: S successful, F failed\n\nFailed machines:\n`, followed by
`  NAME\n` per failed host in encounter order, including no entries if F=0.
Handled failures, even all hosts failing, do not change overall CLI exit0.
The successful command removes its log. Invocation errors retain it and use
the existing leading log-path/error presentation on stderr; filter
BadCommandLine adds its blank line and command help with exit64.
Do not mistake successful tool stderr for a host failure or invent a per-host
Connecting/Executing/progress line: this Ruby leaf adds none.

**Original characterization and smallest existing harness route.** The
catalogue marks ssh.connection source-derived; no accepted whole test-connection
case was found in the retained case index. Existing accepted root help,
selection-* and ui-status-confirm bytes remain regression evidence for their
exact old invocations, not new leaf originals. In particular
tests/compat/expected/ui-status-confirm.json SHA256
`1a8c14e573cd125eeec12c365cdcd6200972d045f1ae82680b51ce0b67699298`
contains a status uptime call without the three connection options; it cannot
be copied as a test-connection expectation. Reuse accepted bytes only at their
own unchanged boundary. Synthetic test records must be labeled synthetic.

Recommend separately selected original characterization before application
assignment for leaf help/PP, errors and the signal/truncation questions. Nominate
a finite matrix, with literal cases frozen before any run:

1. Immediate --help/-h/help test-connection; earlier invalid managed/unknown
   option before help; missing flake before malformed filter; no effects for
   parse/help, retained log only on the selected execution failures.
2. No positional default; y/yes, n/no, a/all; exact-name/key collision with a
   filtered-out exact name; key/pattern selection, braces/slashes/dots,
   repeated attr/tag and negative tags. A mixed ordered inventory includes
   managed/unmanaged, carried with own target, nil target and empty target.
   Separate empty/no-match/runnable-empty and malformed-filter cases.
3. -y bypass; --no-yes with Y; empty then invalid then y; n; immediate EOF;
   partial final y/n without LF. Check full table/blank lines and zero
   target calls after refusal. Extra positional/late --help stays literal.
4. Remote22/no config; remote2222 with a literal config pathname containing
   space/percent/quote; shared target for two inventory names, proving two
   sequential occurrences; local cat; ordered success/nonzero7/success and
   all255. Include whitespace-only and nonempty separate output, zero-exit
   nonnumeric uptime and empty uptime. No sorting or concurrent normalization.
5. Finite independently signalled fixture rules TERM, INT and KILL on remote
   ssh and local cat, with a later successful target. Actual tool events,
   original outer exit and summary select the observed mapping; never guess
   termsig,128+signal or Go's -1. This is not invocation-cancellation evidence.
6. Stderr lengths32768,65536,65537 with distinct ASCII prefix/suffix plus stdout,
   using a nonzero host and successful command completion; then one bounded
   retained-log failure to reveal log chunking. No normalizer relaxation if
   that log differs. Local cat omitted from tools gives true spawn-ENOENT;
   a nonexecutable private cat gives a source-nominated EACCES case. Bind
   actual outcome before encoding presentation. These are local cases only.
   Missing remote ssh cannot be inferred: the installed wrappers prepend a
   fixed ssh alias. No wrapper substitution for that question is selected.

Use the unchanged installed
`/nix/store/4hnlqddzap2zalbjfcq6jdfcpk05w4hr-confctl-compat-tools-0.1.0/bin/compat`
(SHA256 `bf9dfb94e9cd511d15f4310253337eab256306db6da1cd491855bec589de0eee`)
with --observe once per frozen case pathname. Original binary is
`/nix/store/x96jzlpaq69bkdardsn56px7czybkbs8-confctl/bin/confctl`
(SHA256 `eae4297146b9790b87f2e9935f3ea516ef5e1d047b683b64f9a57cf33c3c85de`).
Its wrapper binds exact pny Ruby3.4.9, byn dependencies and
`/nix/store/5m2n2m6ipnfmlnzybwibdymh53xa80gq-687gh0mm2wkglzjadgchdnymam67jm9a-source`;
the five nominated MachineControl/MachineList/Machine/SystemCommand/Logger
files were hash-equal to R during this source read; future preparation must
bind all selected CLI and dependency owners too.
TOOLS starts with the accepted
`/nix/store/is6f59d03q32hnq10rp5y9dzhy8a0fy4-confctl-compat-tools-0.1.0/bin`;
fixture-tool SHA256 is
`eb97fa6a82ec45cb493259a1058e251fcb8d17bf197f18c97e528f4ee544cfbb`.
Its existing host parser already skips -F/-l/-p/-o, and Rule supports exact argv,
occurrence, separate output, exit and the three self-signals. No fixture-tool
source change is needed. For local success/signal cases nominate a distinct
private tools directory containing only guarded aliases to this same binary,
including cat; tools.nix currently has no cat alias. Both installed wrappers
retain their fixed tools prefix and then the --tools directory. Never let a
local case resolve host cat or read the host's actual /proc/uptime.

Literal prospective controller form is
`COMPAT --observe --cases CASE --binary ORIGINAL_OR_FRESH_CANDIDATE --tools TOOLS --evidence NEW_ROOT`.
CWD is the verified confctl worktree; outer env is cleared and lists only
fixed PATH, private HOME/TMPDIR, LANG=C.UTF-8 and candidate revision on the
candidate side. No COMPAT_REAL_GIT, site source, hook driver, registry,
SSH_AUTH_SOCK, credentials or ambient COLUMNS/GLI_DEBUG. Run owns per-case
config/home/tmp/trace/request-plan; its12 initial child keys are HOME,TMPDIR,
PWD,PATH,CONFCTL_TTY,NO_COLOR,PAGER,LANG,COMPAT_CASE,COMPAT_ROOT,COMPAT_TRACE,
COMPAT_PLAN, plus only explicit case env (such as CONFCTL_SSH_CONFIG).
Wrapper-added Ruby values and actual selected shell provenance stay original
side facts, not a candidate environment recipe. Use TTY=false for the main
matrix; a separately selected existing three-PTY harness case may characterize
confirmation descriptors, without creating inherited SSH mode.
Declare exact per-case test deadlines before selection; no production timeout
or use of a capture timeout as a successful cancellation oracle.

Bind immutable harness Load/Run/plan/fixture-tool/Normalize/Equal sources in the
accepted snapshot. Relevant SHA256: run.go
`0ef8bcbfeacb3de6a10f5114619ad5c84be33c32c23d9b9c148e2d2b1a85d43e`,
schema.go `a595877daee55255771290e7ff7f973097af84c3e6345fa1c998e9d62a8bbfb1`,
normalize.go `cf781ef29a989e8624ea129aa87dc4a9ebbcaf82cd7f2484532d76d2211f01de`,
and cmd/fixture-tool/main.go
`2adf99b7491199f201eab2e8efb547d905a0dbaa10b1edfe4df60bf061b4e09e`.
Full raw stdout/stderr/native status/argv/env/CWD, before/after files/modes,
every event and counter and exact case SHA must remain. Validate actual
raw/normalized completeness: OBSERVED alone is insufficient because main
does not propagate its normalized WriteFile failure. Assert setup-Nix-before-
targets, exact per-target chronological calls, occurrence and empty-open
StdinMode; do not use IndependentSSH/ConcurrentEvents sorting for this leaf.
No new recorder framework, schema or evidence protocol is proposed.

Parent first accepts original captures and provenance. A later unchanged
normal comparison route may use separately authorized original-backed
Expected entries only after that acceptance; never synthesize, alias or learn
them from candidate output. Alternatively use an already accepted detached
Load/Normalize/Equal reader only after separately assigning its literal binding;
do not repurpose frozen I15 or TEMP packets now. Normalize each side's raw
record independently, retain full same-side identity checks, then Equal's
exact five exclusions: ConfigRoot,RunRoot,SourceRevision,Executable,
ExecutableSHA256. FixtureSHA256, ordinary whitespace, logs/state/modes,
event argv/stdin/StdinMode and order remain exact. New head/package source
and executable identities are required; e544's package cannot execute S1a.
No source prediction or self-comparison closes a candidate gate.

**Focused tests and later verification.** Add actual-code tests in
test_connection_test.go for the ordered workflow with injected Run and actual
disposable files/readers: filtered-out exact-name precedence, managed/runnable,
empty selection before prompt/run, yes skipping table, Y/n/empty/EOF/partial
line behavior, literal config/target/port/local args, duplicate target
occurrence, empty-open input, no stdout on success, exact mixed/all-failed
summary, and no summary/no later target on cancellation/spawn/wait error.
Test context error plus nonzero/signal/ExitError priority; non-exit waitErr
versus *exec.ExitError classification; keep the one returned Process metadata
without a second wait. Use a disposable test child for actual numeric status
and metadata propagation; assert old Result JSON/ExitCode/Signal/error behavior
and current callers unchanged. Synthetic injected outcomes are not originals.

Exercise Main through the actual CLI test subprocess with fixed disposable
Nix/SSH/cat helpers, not only a recreated workflow: logs before evaluation,
finite settings/build order, success removal, retained failure header and
phase ordering, filter help64, no-flake1, help0/no tools, alias/encounter/default
PP bytes, ignored operands, full stdout/stderr and summary. Preserve existing
core/log/input/codec/selection/process/supervisor/registry tests and all accepted
reference suites. Expected literal outputs in pure tests must be labeled
source-derived unless linked to accepted original captures. Quote/backslash/
percent/control and boundary-width tests retain current serializer limits;
no all-Unicode or multichunk PP equivalence claim. Existing test helpers in
core/cli_test.go, core/core_test.go and input tests are reusable patterns,
not permission to change their contracts.

After a separate source assignment, proposed quick commands run in the
declared cached experimental Go1.26.5 environment from the confctl worktree:
`nix develop --offline --no-write-lock-file .#experimental --command env GOTOOLCHAIN=local GOPROXY=off GOSUMDB=off go test ./internal/core ./internal/cli -run 'TestTestConnection|TestActualCLI|TestBuiltin|TestCommandHelp|TestInputLog' -count=1`
and the same prefix with `go vet ./internal/core ./internal/cli`.
Use private exclusive GOCACHE/GOTMPDIR and existing module cache, fixed declared
tools, no network/toolchain download or product build flags. Reconcile the
exact finite test names to the authored tests before selection. Go formatting,
normal .overcommit.yml RuboCop/Nixfmt hooks and commit-message rules still apply;
use the default Ruby environment for its hooks, not an ambient-tool workaround.

One coherent intended functional commit contains the complete leaf, its tests,
availability/capability update and the two metadata fields. Quick checks and
active mandatory hooks precede committed-source freeze and independent final
review; no history rewrite or commit is selected now. Parent assigns the
eligible retained reviewer0 Sol/xhigh/read_only all four affected lanes:
general, architecture, scope/proportionality and risk/compatibility. Review
leaf-only dependencies, error/log/source-shell distinctions, unchanged
default consumers and inverse scope. Give complete base-to-head/final diff/
migration inventory for any later branch-readiness review; there are no
planned migrations or dependency-update streams. Earlier I2/I3 reviews do
not certify S1a.

Only after source review and parent selection may a fresh Luna/low watcher
run uncertain-duration broader root test/vet/race, separate compat test/vet,
default Ruby RuboCop/RSpec, exact-head normal/fixture packaging and installed
regressions, followed by original-backed S1a candidate comparison. Preserve
every failed attempt, stop on first controller/guard/comparison failure and
require explicit disposition before retry. Bind whole source605 baseline,
configuration472/scoped11/index/docs and package/interpreter/tools to a fresh
finite envelope; no old dictionary update or reuse claim for a changed head.
Use unchanged ordinary harness deadlines, sampled-owned-tree cleanup and
actual attached native wait/status evidence. Do not borrow private Go observer
TGID/task/pidfd/no-ctty/final-P_ALL-ECHILD guarantees.

Later isolated integration can exercise ordinary remote connection options
against a disposable unprivileged loopback SSH endpoint with private keys/
config known only to the fixture; no production hosts, host root, user agent
or credentials. Localhost integration must keep cat disposable. Explicit
captured invocation cancellation tests use the current owned-child policy
and verify no next target/summary; they do not prove remote work stopped,
repair inherited signal states or close I2. A dependency on held terminal or
containment behavior returns to lead without substitution.

**Acceptance and recovery.** Recommend original leaf characterization, then
the accepted complete source unit, quick checks/commit/final review, broader
package/regression gates and distinct actual comparison, in that order.
No new interface beyond the two accepted private Result metadata fields is
currently nominated. Shell-mediated signal status, exact spawn diagnostics,
large/multichunk logs and PP input limits remain finite measurement questions;
return a demonstrated additional owner before broadening. This proposal does
not declare the leaf implemented, observed, compared or ready for use.

No migrations, state schema, dependency/pin, public SDK/site protocol,
configuration default, process containment/helper or normal Ruby package
change is proposed. Intended effects are existing Nix evaluation/cache and
command logs plus read-only remote/local uptime requests, not deployment or
input/Git mutation. Failed invocations retain logs; completed host failures
finish successfully and remove them. Recovery uses the unchanged operational
Ruby command and deliberate inspection of retained evidence, without reset,
rollback, host action or automatic retry. Full rewrite work can progress
independently; serial/interactive/parallel ssh, cssh, gen-data and Stage4+
remain separate units. Session stays open; no default replacement, merge,
deploy, readiness or lifecycle action follows.

## SSH: selection, streams and completion

[Cluster handlers][ssh-handlers] select managed by default, then runnable:
exclude carried machines and nil targets, rather than routing them to a carrier.
Preserve exact-name/key/pattern precedence and filter order; empty selection fails
before confirmation. Yes skips both prompt and its introductory table block;
empty confirmation input repeats. Common argv is ssh, optional -F, -l root,
optional non-22 -p, target, then one Shellwords-compatible remote command string.
Localhost runs the command locally. Keep SSH config/tool behavior, not an SSH
library or universal options policy.

Connection testing is sequential `cat /proc/uptime`, with only its existing
ConnectTimeout=3/ServerAliveInterval=3/ServerAliveCountMax=1. Catch host exit
failures and continue; final failed-host summary does not turn the command into
failure. Spawn failures/cancellation are separate. Exactly one SSH positional
argument selects interactive mode only for one machine; zero arguments is a
different source path and needs a captured fixture, not a new arity assumption.
Interactive mode inherits terminal descriptors and lets OpenSSH decide remote
PTY allocation; no forced -t/-tt. Local interactive mode uses root's passwd shell
as the current process user, not sudo or `$SHELL`. Characterize ignored child
false/nonzero returns before changing CLI exit behavior.

[Command SSH][ssh-run] defaults to serial; parallel uses selected-machine-count
workers. Serial results follow inventory order; parallel results follow completion
insertion order. Aggregate groups by exit status plus stdout, sorts names within
each group and retains first-seen group order. Non-aggregate prints stdout on
success and result.err on failure even though `err: :out` merges stderr into
stdout. Preserve that awkward branch unless lead explicitly accepts a correction;
host nonzero/SSH255 results do not automatically fail the whole batch.

Input-string and input-file conflict, including explicit empty string. Reopen a
file for each host rather than sharing an offset; preserve file-open failure
timing. With neither option the TTY::Command pipe stays open without supplying
data; explicit empty input sends EOF. Noninteractive commands use pipes, not a
PTY. The inspected installed tty-command0.10.1 source confirms child stderr-to-
stdout redirection, so merged failures can leave result.err empty. Its separate
stderr result truncation is a dependency contract for errors, not a proposed cap;
capture exact packaged behavior in new fixtures before marking it observed.

Keep the existing TTY progress/log path and non-TTY Executing header. Inherited
interactive SSH needs a real terminal/process-group test: backgrounding it with
the captured-process group helper can break foreground input. Preserve terminal
ownership and signal forwarding; do not claim the current helper proves this.
Use the accepted owned-child cancellation/reap policy where applicable, no new
routine deadline, and no assertion that canceling local SSH stopped remote work.

`cssh` retains `nix-shell -p perlPackages.AppClusterSSH --command` with its source
`cssh -l root <targets>` shell string and shellHook unset. It does not inherit
per-target ports/-F construction. This command-string boundary and current ignored
false return need dedicated tests; safe quoting fixes require an explicit delta.
No terminal emulator/package substitution or runtime package installation policy
is introduced by this port. Test launch shape with stubs, not a real GUI session.

## Gen-data: reusable projection, separate auth/version gates

[GenData][gendata] has no flags/positionals or yes bypass. Authenticate once per
invocation before inventory/network access. Containers iterates all inventory
entries with non-nil container metadata, including unmanaged/carried entries;
one sequential VPS show per entry, no deduplication/parallelization. Request
`_meta[includes]=node__location__environment`. Preserve host-name/location/domain
key construction, duplicate-key overwrite and exact node fields. Network calls
one list/index with no added filter/pagination loop; pinned Ruby ResourceInstanceList
wraps that response only. Preserve numeric IPv4/IPv6 selection and array order.

Use `API.ShowVPS(ctx,id)`/`ListNetworks(ctx)` with presence-aware DTOs. Ruby scalar
getters return nil for missing values, while dereferencing a nil association
fails; do not silently replace either with generated zero values. An unresolved
node/location/environment can trigger its described show action through
`_meta.resolved/path_params`; retain that finite association chain rather than
requiring every includes response to be complete. Serialize normal
data with the existing sorted-key Nix layout/newline; safe literal interpolation/
quoted-key escaping remains an explicitly tested correction. Write the existing
`data/vpsadmin/containers.nix` and `data/vpsadmin/networks/containers.nix` via fixed
`.new` sibling then rename. No mkdir/fsync/random temp/ensure cleanup: failures
can leave .new; all writes containers first, then networks using one client.
No token/config state is saved, and no logout/revoke is added.

The pinned confctl Gemfile.lock names haveapi-client0.29.8 and vpsfree-client0.19.0.
Available matching tags resolve to `22fae15809b37e66ffea53a1162544e6321d09ab` and
`121f4e4a5709f8ea8f46c1ba732a522378b09039`. VpsFree::Client.new fixes the endpoint
to https://api.vpsfree.cz; it does not load CLI config here. Ruby HaveAPI discovers
the default API description. The [generated Go client][go-client] at
`45a5170b7190a520c6cef3d4cd4ef86ca0fa43c1` supplies required data fields/includes,
but its convenience authentication path is insufficient. Lead accepted a private
**consumer-owned provider** for the following gaps, with no upstream client
change or generated-file edits. Acceptance covers design only, not execution,
API adoption or a claim that the unobserved cases already match.

| Gap and actual source interface | Smallest correction and compatibility gate |
| --- | --- |
| `SetNewTokenAuth` defaults to renewable_auto/300, retains Token but discards ValidTo. Exported `AuthTokenActionTokenRequestOutput` contains Complete/NextAction/Token/ValidTo; `DoBodyRequest(method,path,params,output)` accepts caller response types. | Provider sends explicit fixed/60, retains credentials/token/valid_to only in invocation memory and checks expiry before resource requests. Use an injected clock. Ruby `check_validity` calls request_token after expiry; characterize its expired-request behavior, including re-entry, before claiming identical failure behavior. No timer, renewal-mode change or automatic failed-request retry. |
| Generated `TotpCallback` handles only action `totp`. Ruby's [token provider][ruby-token] follows each described next action and prompts its input parameters except token. No generated description/challenge negotiator exists. | `auth.go` follows token next_action using the authentication description's method/path/input namespace, ordered fields, label/protected flags and parameter coercion/validation. Return a typed auth failure on malformed/missing action, not a TOTP fallback. Port only this described-auth surface from Params/Typed/Validator; test non-TOTP, multiple fields, nullable/typed input and repeated steps. No generic resource API or public SDK service. |
| Prepared generated VPS/network invocations expose writable `Path`, initially `/v7.0/...`. Public `DoQueryStringRequest(path,query,output)` accepts any relative route and response DTO. Neither discovers a default version. Ruby [Communicator][ruby-communicator] uses OPTIONS `/?describe=default`. | `description.go` makes that OPTIONS request with the provider's own net/http client; do not misuse DoBodyRequest, which would add a JSON body. Resolve show/index routes, namespaces and path arguments from the returned description, not a version string substitution. Validate the consumed schema/protocol, including its association show routes. Preserve separate auth discovery and subsequent resource setup timing; do not add a persistent/shared discovery cache. |
| `SetHTTPClient` is public; `Authenticator.Authenticate(*http.Request)` can attach a described token header but cannot return an auth error. Public request helpers decode caller DTOs, but do not expose HTTP status or attach context. | A private per-invocation client/transport supplies context and response-status handling. Ensure authentication **before** invoking a generated request, never perform reauthentication inside Authenticate. Supply the described header through a header-only Authenticator. Check transport, HTTP status, envelope and payload separately; use RawMessage/presence-aware DTOs where generated scalars lose null or association metadata. |

Provider interface: `Authenticate(ctx, Prompt)`, `ShowVPS(ctx,id)` and
`ListNetworks(ctx)`; private `Discover`, `EnsureToken`, `AuthStep` and
`ResolveAssociation` perform only the operations above. Inject HTTP client,
endpoint, clock and prompt reader in tests; production endpoint remains fixed.
The provider can reuse generated data actions after checking their described
shape, or the public raw query/body helpers with supplied routes/DTOs. For
description OPTIONS and any described GET/DELETE/POST/PUT auth method whose
query/body shape a helper cannot express, use the same owned net/http client.
No generated file edits or upstream change are technically required for this
consumer adapter. A later reusable HaveAPI provider would be separate scope.

Match HaveAPI protocol2.0 major checking/minor warning and the used descriptor
types against local fixtures. Validate each action/association when used, so
`all` does not preflight network behavior before saving containers. Do not claim arbitrary future incompatible schemas
work; fail before output-file replacement when required fields/actions are
unavailable. A compatible default-version change must follow its described route
without assuming v7; a non-TOTP action with supported described fields must work.
Preserve prompt echo and nil/empty coercion, credential redaction and existing
TLS/proxy/error semantics through tests. No request timeout is newly chosen.
Pinned RestClient2.1.0 leaves unconfigured open/read timeouts to Ruby Net::HTTP;
the exact packaged stdlib defaults remain to be verified. Do not assume the
generated client's default http.Client is equivalent or turn the token's
60-second lifetime into an overall HTTP deadline.

Exact provider contracts come from pinned [Params/Typed][ruby-params],
[Response][ruby-response] and [ResourceInstance][ruby-association]:

- Token request uses described input namespace, fixed/60 and only supplied
  described credentials. Decode the described output namespace inside
  `response`, then complete/next_action/token/valid_to. Parse ISO8601 expiry;
  absent expiry means no expiry check, and Ruby tests strictly earlier than now.
  Reauthentication reuses credentials and may prompt challenges again. No revoke,
  saved token, new login source or background refresh.
- Iterate challenge fields in description order, excluding token, prompting
  `label || name` plus `: `; hide protected input. Preserve initial `User name: `
  and hidden `Password: ` prompts. Carry the returned step token into the next
  request; action failure stops, not a prompt retry. Nullable blank becomes null;
  Integer accepts signed decimal digits, Float finite values, Boolean the pinned
  true/t/yes/y/1 and false/f/no/n/0 spellings, Datetime ISO8601, String/Text scalar
  conversion, Resource an integer/digit-string ID. Retain Params' validator
  activation/presence rules and described validator errors; unknown validators
  fail rather than being ignored. Test nil, empty and invalid values explicitly.
- GET/DELETE encode namespaced query parameters (nil as empty); POST/PUT encode
  the described JSON namespace. Description uses bodyless OPTIONS. Preserve
  protocol errors/warnings and the token-header name supplied by the description.
  Action HTTP403 becomes the access-forbidden error; 400/404 parse the response
  body; other transport/HTTP failures become the fatal API error. Envelope false
  retains message/errors; auth maps it to authentication failure. Exact localized
  wording and malformed-envelope exceptions need pinned Ruby adapter captures.
- For the node/location/environment chain, honor `_meta.resolved`; otherwise
  call that resource's described show with `_meta.path_params`, replacing path
  placeholders sequentially using Ruby-compatible percent encoding. Resolve once
  per association instance; no cross-entry cache. Scalars remain nullable, array
  order remains server order and network listing fetches exactly one response.

One source concern remains explicit: expired-token `check_validity ->
request_token -> login_step -> Communicator.call -> request_headers` appears
reentrant in the pinned Ruby code. Capture that branch with an offline clock/API
fixture before calling expiry behavior equivalent. The provider's non-reentrant
auth-step dispatch is the recommended correction if the original fails; lead
must record it as intentional rather than silently promise successful old-client
reauthentication. This does not block inputs, SSH or G1.

G1 can be implemented using local adapters while G2 remains unavailable before
prompts/network/files. Generated VPS/network actions are reusable; neither their
presence nor a passing TOTP test completes gen-data. No production description
capture, credentials or API calls are part of this design/verification brief.

## Verification, persisted compatibility and completion

Add fixtures under existing `inputs.*`, `ssh.*`, `gen-data.*` families; preserve
all 41 accepted definitions/goldens/normalizers/provenance unchanged. New captures
need exact oracle/package/dependency/fixture provenance. Source claims above are
S; new designs are P, and no new runtime inputs are promoted to O here.

- Inputs: ordered lock/unknown-field/follows cases, missing vs corrupt lock,
  channel dedup/shared roles, machine-key lookup, duplicate args, exact fallback
  argv, successful cached-warning refusal, second-input failure and temp cleanup.
  Check messages and real disposable Git index/commit effects, hook/editor failure
  and mirror grouping. No simulated transaction or broad state normalization.
- SSH: no matches/carried/local targets, yes/empty/EOF confirmation, no args,
  literal quoting, nil/empty/file stdin, merged output and signals; serial versus
  completion/aggregate ordering and handled errors. Use process sentinels for
  effect boundaries plus a local PTY harness for interactive job control.
- Gen-data: local schema/adapter and protected-prompt tests, all partial success,
  missing parents/leftover .new, duplicate FQDNs, malformed data, omitted network
  filters and literal serialization. Auth gates need dynamic non-TOTP input,
  fixed60 expiry/reauthentication, association resolution/nulls, HTTP/error
  envelopes and changed default-version routes, not just TOTP or version mismatch.

Quick checks proposed after each implemented slice: focused owning-package tests,
`go test ./...`, `go vet ./...`, relevant process/SSH race tests and existing 41
differentials, in declared environments. Root and harness modules remain separate.
Intended commits and mandatory affected review precede uncertain isolated checks.
Later bounded integration uses disposable local Git/flakes for update/set and
loopback SSH/PTY with disposable rootless ownership, no host-root sshd,
production host, agent or credentials; cached tools only,
stop unexpected builds. HTTP tests use local recorded schema. Long checks need
the mandated watcher; no benchmark/image campaign is a gate.

Keep lock JSON, Git mirror layout and generated Nix file paths readable by both
clients; no new database/state schema. Sequential old/new clients are supported,
concurrent mutations are not newly coordinated. Failures preserve the same
partial files/index/commits; recovery is inspection and deliberate restoration,
not automatic reset or revert. Default Ruby package, source pins, fleet helpers,
Stage 2 wire services and production tool choice remain untouched. G2 auth/version
characterization and any deliberate quirk corrections need lead disposition; the other
slices can close independently against their defined contracts.

[commands]: ../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/docs/compatibility/commands.md
[inputs-root]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/inputs/root.rb#L10
[inputs-channels]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/inputs/channels.rb#L11
[inputs-machines]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/inputs/machines.rb#L9
[updater]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/inputs/updater.rb#L11
[setter]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/inputs/setter.rb#L14
[commit-message]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/inputs/commit_message.rb#L6
[git-commit]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/inputs/git_commit.rb#L4
[ssh-handlers]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/cluster.rb#L297
[ssh-run]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/cluster.rb#L1011
[gendata]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/gen_data.rb#L7
[go-client]: https://github.com/vpsfreecz/vpsadmin-go-client/tree/45a5170b7190a520c6cef3d4cd4ef86ca0fa43c1/client
[ruby-token]: https://github.com/vpsfreecz/haveapi/blob/22fae15809b37e66ffea53a1162544e6321d09ab/clients/ruby/lib/haveapi/client/authentication/token.rb#L87
[ruby-communicator]: https://github.com/vpsfreecz/haveapi/blob/22fae15809b37e66ffea53a1162544e6321d09ab/clients/ruby/lib/haveapi/client/communicator.rb#L91
[ruby-params]: https://github.com/vpsfreecz/haveapi/blob/22fae15809b37e66ffea53a1162544e6321d09ab/clients/ruby/lib/haveapi/client/params.rb#L14
[ruby-response]: https://github.com/vpsfreecz/haveapi/blob/22fae15809b37e66ffea53a1162544e6321d09ab/clients/ruby/lib/haveapi/client/response.rb#L23
[ruby-association]: https://github.com/vpsfreecz/haveapi/blob/22fae15809b37e66ffea53a1162544e6321d09ab/clients/ruby/lib/haveapi/client/resource_instance.rb#L122
