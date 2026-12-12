# Private hook trust and runner source prerequisite

This is the next private T2 unit after the accepted six-file checker at 80f8fc4cfc4352e44faa58ee12a3a75999342cae, tree 98691e381ea87507cb2fe8b901d4798e366f321f, sole parent bbde13f86ff6dae3f63c3b4de7ad5446a2907851. It makes explicit local trust, verified staged policy reuse and the checker-before-Lefthook launch boundary implementable with injected dependencies. It installs no hook and supplies no public command. Lead must read this complete brief and separately assign implementation.

The accepted full T2 contract remains [go-completion-next-units-design.md](go-completion-next-units-design.md), including staged-file predicates, service Ruby, worktree installation and the narrow bare-clone setup. [go-hooks-private-review.md](go-hooks-private-review.md) records all four review lanes; [direct remediation acceptance](evidence/go-hooks-private-f1-f3-direct-acceptance-v1.json) settles F1–F3 at the exact corrected head. Old c904, original failures and their packets remain historical; this unit neither reruns that review nor changes their status.

## Selected source unit

Base the new isolated branch on exact 80f8fc4. Add six files only:

| New file | Responsibility |
| --- | --- |
| internal/hookcheck/trust.go | Fixed policy/tool identities, canonical receipt and explicit review→publish API. |
| internal/hookcheck/trust_fs_linux.go | Own-administrative-directory receipt operations, nofollow reads, finite locks/atomic publication/cleanup. |
| internal/hookcheck/runner.go | One Capture per hook run, trust gate, controlled launch, private prepared-context handoff and reuse of CheckFiles/CheckMessage. |
| trust_test.go, trust_fs_linux_test.go and runner_test.go | Pure/scripted and disposable-filesystem cases below. |

The module remains github.com/vpsfreecz/confctl with go 1.23. Use APIs available to that module and the already declared compiler; no go.mod bump or new dependency. The Linux filesystem owner can use the existing standard syscall openat/fstat/renameat/unlinkat and os.File operations for its few descriptor-relative paths; do not require newer os.Root or introduce a general path framework.

No existing checker seam is required: these are same-package owners and can access Snapshot's already captured selected/headPaths/config/env fields. Leave index.go/checks.go/message.go and their tests byte-exact. Do not change cmd, Engine, CLI, Process, packages, shell, workflows, shared extension/config or hooks. No generic policy registry, Git parser, serializer for the whole repository, installer, job scheduler or second process runner.

The actual need for a small prepared context is concrete: Lefthook's fixed checker command is a new process, while Capture's selection/HEAD-directory/author metadata lives in memory. The child must not call Capture again in the materialized non-Git tree or inspect the real index. A single private context file transfers only that metadata. This is not a public protocol or a migration API; parent and checker come from one immutable tool output. No result ledger, daemon, socket, retry or workflow framework.

Keep Overcommit active for all ordinary source commits. Imp3 keeps current main/C-A ownership; live-view and other isolated owners remain untouched. Source-unit readiness requires none of those owners to switch operational tools.

## What the immutable inputs establish

Capture(ctx, CaptureOptions) already resolves root, own absolute Git directory and the actual index through selected Git, from the original CWD and supplied environment. It forces GIT_OPTIONAL_LOCKS=0, GIT_LITERAL_PATHSPECS=1 and GIT_NO_REPLACE_OBJECTS=1. Whole-root ls-files --full-name and cached diff --no-relative use the literal root pathspec; a relative GIT_INDEX_FILE is passed unchanged and resolved by Git, not filepath.Join(originalCWD, value). It rejects unmerged/unsafe entries, materializes one whole staged tree, and checks index/HEAD before/after collection. Preserve all of that.

CheckFiles consumes the same Snapshot, retains author env presence including empty, source predicates and sorted literal formatter arguments, and distinguishes Finding.Warning from errors. The current toolEnv removes real GIT_* bindings but otherwise retains supplied environment; the new executable adapter must narrow the child environment without editing these predicates. CheckMessage reads the supplied literal file, uses the caller-resolved comment prefix and never rewrites it. Snapshot.Close(primary) reports cleanup with errors.Join, preserving errors.Is(primary); do not promise unchanged error object identity after that existing cleanup.

The accepted fixes remain exact: raw objects ignore both ordinary/custom replacement namespaces; original subdirectory/alternate-index coordinates yield a whole-root tree independent of diff.relative; generic Ruby extraction is case-insensitive but warning categorization is case-sensitive /^warn/. Warning/WARNING remain errors, lowercase warning/warn remain warnings.

Original bbde .overcommit.yml enables Nixfmt/RuboCop and disables CapitalizedSubject. The root .rubocop.yml inherits .rubocop_todo.yml and contains ERB executing git status --ignored --porcelain. Trusting those bytes is an explicit local code-policy choice, not proof of a sandbox. Their eventual service-lane execution and original predicate comparison remain separate from the normal Ruby-free lane.

Read-only package source establishes this exact selection:

- Root flake.nix imports its declared nixpkgs, which follows root → vpsadminos → nixpkgs_2.
- The lock binds nixpkgs_2 to revision8b8c811c7c2541c30382c5de7ed26be055569c60, narHash sha256-CiOTEjmwAmG2AWnaIno9YaCJJmpca2FXPhMAsnrolCg=.
- The already nominated ordinary source /nix/store/67svmqf6wxn3bcwdvzsp9j9iy4x5nm6d-source/pkgs/by-name/le/lefthook/package.nix selects version2.1.5, official evilmartians/lefthook revision v2.1.5, source hash sha256-HLC6X9JjiiR3Ecg5MQ33vELs6ooLLjQ9x++4xB1qyHU= and vendorHash sha256-75jrXoBXoPCE/Ue7OlGAA4nUDXHM5ccIaK4rsKgfG84=. It uses buildGoModule, disables doCheck and installs completions when the build platform can execute the host.
- This is an inspected recipe, not a realized executable identity or proof of runtime config behavior. No version was selected from the earlier availability examples. No selected upstream source path or actual launch was established in this task.

The immutable original README, local AGENTS and full applicable workspace/documentation/handoff routes were read. Frozen correction receipts under /tmp/2026-10-09-evaluate-confctl-rewrite-language-hookcheck-review-fixes-v1 supply historical check/commit results only; no source/check/provider was executed again.

## Finite policy and tool binding

Use one closed policy layout, not caller-provided glob rules:

1. lefthook.yml is required, regular and exactly equal to the fixed config renderer for the selected immutable checker path.
2. Root .rubocop.yml and .rubocop_todo.yml each have an explicit present/absent record. When present they must be regular files. Their byte/mode identities are bound even during ordinary non-Ruby hooks; service execution requires the declared service binding and the currently supported root policy pair.
3. No other checkout program is a hook command. .overcommit.yml and .git-hooks remain predecessor installation inputs, not executed new-policy extensions. flake.lock, unrelated source, generated message bytes and every repository file are not part of the persistent trust digest.

Compare both staged and working policy presence, raw bytes and Git executable-bit mode. Reject symlinks/directories/gitlinks and read failures at these policy slots; do not follow a policy file outside the worktree or replace it. Treat ordinary regular0644/0664 working modes alike when their tracked executable bit agrees; the receipt binds tracked100644/100755, not incidental umask. Working root policy reads are descriptor-based with parent/leaf nofollow and before/after identity checks. Staged policy bytes come from the one captured snapshot; do not reread working files into it.

Exact fixed lefthook.yml has only pre-commit and commit-msg, each one command, using a literal immutable checker path and fixed verb/phase:

~~~yaml
pre-commit:
  commands:
    confctl:
      run: "/nix/store/SELECTED-CHECKER/bin/confctl-hooks check-prepared pre-commit"
commit-msg:
  commands:
    confctl:
      run: "/nix/store/SELECTED-CHECKER/bin/confctl-hooks check-prepared commit-msg"
~~~

SELECTED-CHECKER above is explanatory, never an accepted runtime path. Render the selected package's actual path into a fixed template. The path must be an absolute immutable store executable using shell-safe store-path characters; no arbitrary command string is accepted. A changed template needs a changed reviewed checker/tool policy. Byte equality to this renderer deliberately avoids a new YAML parser and excludes skip, extends, remotes, scripts, staged_files, stage_fixed, file substitutions, custom env and other commands. Even whitespace edits need restoring the packaged bytes; an operator cannot trust an arbitrary new command via this unit.

Before runner launch, reject extra known runner entrypoints in BOTH working root and captured root: .lefthook and lefthook-local directories/files; .lefthook-local; and the yml/yaml/json/toml file variants of lefthook, .lefthook, lefthook-local and .lefthook-local except the one required lefthook.yml. No recursive config loading is performed. The selected-version production gate must verify this covers its actual alternate discovery sources and that the fixed config triggers no parent/home/remote merge; add a concrete missing name through lead review if discovered. This finite source nomination is not an assertion that upstream discovery has already been inspected.

For the source's currently known service route, the two root RuboCop files are the finite policy owners. Do not silently add a new discovered service-policy owner to this receipt. In service mode check selected Ruby ancestors and staged config entries for additional .rubocop.yml owners; refuse with that path until a finite extension is reviewed. New inherited files exposed by policy review likewise need that extension before the production service binding is enabled. This is not a parser or proof of every dependency that arbitrary Ruby/ERB can read. The first source unit models the inspected root pair; its production service binding remains gated on the actual original/service check, including automatic and inherited config discovery. Explicitly trusted ERB is operator code, not sandboxed input. CheckFiles' Ruby globs/predicates stay exact and no normal Ruby commit is silently accepted by omitting lint.

The package-authored ToolSet is a fixed struct, not an environment-discovered list: checker, Git, Lefthook, nixfmt, gofmt; optional explicit service RuboCop/package identity; and the eventual declared shell/PATH dependencies needed by the selected runner. Each identity records the requested absolute store path, resolved regular executable path, whole executable SHA256 and owning output identity. Verify immutable symlink resolution stays inside declared store outputs and that executable bytes match. Missing/mismatched/non-executable/undeclared paths refuse; no PATH search or alternate compiler/package fallback. A private test binding may identify ordinary disposable files; that is not a production Nix-store certificate.

The future package handoff must settle the selected Lefthook shell/discovery requirements from its actual implementation. Do not assume /bin/sh, ambient SHELL or a runtimeShell override now. Until that gate, private scripted ToolSet bindings model the proposed launch; production launch remains unavailable. Receipt identity covers every selected tool/declared child-environment policy, including the service binding when enabled. It does not hash all transitive store files or claim NAR/signature verification.

Changing the installed immutable tool output invalidates trust even if a displayed version matches. Updating flake.lock alone does not: the run still uses its installed ToolSet. Explicit reinstall selects new tools; explicit trust approves their finite policy. There is no auto-upgrade/auto-trust on shell entry or commit.

## APIs and data ownership

Keep this interface internal. The following names/signatures are the intended boundary; opaque fields are private. TrustRefusal has a normal Error method; its finite reasons are missing-receipt, invalid-receipt, stale-identity, stale-policy, policy-disagreement, unsupported-policy and forbidden-control. Ordinary I/O/cancellation errors remain recognisable underlying errors, not empty successful trust results.

~~~go
type HookPhase string // only "pre-commit" or "commit-msg"

type ToolIdentity struct {
    Output, Program, Resolved string
    SHA256 [32]byte
}
type ToolSet struct {
    Checker, Git, Lefthook, Nixfmt, Gofmt ToolIdentity
    ServiceRuby bool
    RuboCop *ToolIdentity
    // Fixed package-owned child PATH/environment binding, no ambient merge.
    ChildBinding ChildBinding
}

type ServiceEnvironment struct {
    GemHome, GemPath, RubyLib, BundleGemfile, BundleAppConfig string
    // Present values are declared immutable paths, never inherited.
}
type ChildBinding struct {
    Path []string
    Locale string
    RunnerShell *ToolIdentity // only when established by the later pinned gate
    Service *ServiceEnvironment
}
type PreparedInput struct {
    ContextPath string
    SHA256 [32]byte
    Phase HookPhase
    MessagePath string
}
type TrustRequest struct {
    Capture CaptureOptions // original CWD/env/index context and Git Invoke
    Tools ToolSet
}
type HookRequest struct {
    TrustRequest
    Phase HookPhase
    MessagePath string     // literal original argument; used only by commit-msg
    CommentPrefix string   // actual prefix; Git's auto is resolved by entry adapter
}
var ErrTrustRequired = errors.New("explicit local hook trust required")
type TrustRefusal struct {
    Reason string // closed reason tags owned by this unit, not provider text
    Path string   // literal relevant path; no environment/credential dump
}
func (*TrustRefusal) Unwrap() error // returns ErrTrustRequired
type TrustProposal struct { /* owned candidate, old receipt image and digest */ }
type TrustChange struct { /* finite old/new identity; no ambient env dump */ }
type Publication struct { Published bool }
type HookOutcome struct {
    Started bool
    Result ToolResult      // separate actual runner streams/status, even on error
}

func LocalTrustIO() TrustIO // Linux nofollow filesystem/tool-identity reader

type TrustIO struct {
    Open func(root, ownGitDir string) (TrustDirectory, error)
    IdentifyTool func(context.Context, ToolIdentity) (ToolIdentity, error)
}
type TrustDirectory interface {
    Identity() RepositoryIdentity
    WorkingPolicy(name string) (PolicyImage, error)
    ExtraRunnerConfigs() ([]string, error)
    ReadReceipt() (ReceiptImage, error)
    Publish(context.Context, ReceiptImage, []byte) (Publication, error)
    Close() error
}

func PrepareTrust(context.Context, TrustRequest, TrustIO) (*TrustProposal, []TrustChange, error)
func CommitTrust(context.Context, TrustRequest, *TrustProposal, TrustIO) (Publication, error)
func RunHook(context.Context, HookRequest, TrustIO, Invoke) (HookOutcome, error)
func CheckPrepared(context.Context, PreparedInput, ToolSet, Invoke) ([]Finding, error)
~~~

RepositoryIdentity contains original/resolved root/admin path bytes plus root/admin device, inode and UID. PolicyImage contains present, tracked mode, data and observed file identity. ReceiptImage contains present, data and observed file identity/mode/UID/link count. They are finite owned records in trust.go; public methods return defensive copies. Their canonical on-disk representation is specified below. TrustDirectory is the small receipt/working-policy filesystem boundary, not a general filesystem abstraction. trust_fs_linux.go supplies the real owned-directory implementation for the declared x86_64-linux/aarch64-linux platforms; no cross-platform/CGO override is selected; tests inject read/publication errors through this interface and small package-private syscall wrappers. Reuse the existing Invoke/Invocation/ToolResult types. Capture.Invoke is the trusted read-only Git boundary; RunHook's separate Invoke is the post-trust runner boundary. Tests assert zero latter calls on refusal, without pretending Git identity discovery requires no Git reads.

ChildBinding has fixed typed fields for declared PATH directories, locale and optional immutable service environment, not a free-form ambient dictionary. Keep encoding helpers and prepared-context structs in runner.go; no extra library or framework. Later cmd can call these functions but is not part of this assignment.

Copy borrowed slices/maps/bytes into proposals and prepared contexts. Expose changes without mutable aliases. A proposal is an in-memory review object, not a signature or reusable authorization token; RunHook never accepts it as a substitute for a stored matching receipt. There is no approve=true option on RunHook and no path from it to Publish.

## Receipt encoding and explicit trust sequence

The sole permanent new file is OWN_GIT_DIR/confctl-hooks-trust.json, mode0600, owned by the effective user. Do not use the common hooks directory, source/index tree, HOME/global config or a caller-supplied receipt path. A normal non-bare repository's own admin may also be its common directory; a linked worktree uses its distinct own admin returned by Git. This receipt capability does not install hooks or enable worktreeConfig.

Encode one fixed JSON struct plus one final LF, using encoding/json. Use arrays with fixed role/slot order, not maps. Include:

- A literal format tag confctl-hooks-trust-v1; only this exact schema is supported.
- Original absolute Git-reported root/admin path bytes, resolved directory path bytes and decimal-string device/inode identities. Both directories must be real, unchanged and owned as required by the local route. Record the euid owning the receipt.
- The fixed ordered ToolSet identities and child-binding digest/service selection.
- Exactly three policy slots: path, present bool, tracked mode, byte length and SHA256, or the explicit absent encoding.

Opaque path/env-derived bytes use []byte/base64 JSON fields so invalid UTF8, embedded LF and edge spaces are not silently replaced by JSON string conversion. Known field names/role tags remain ASCII. Numeric filesystem identities use canonical unsigned decimal strings, not floating point. Digests are fixed lowercase hex. Policy contents and original environment/credentials are not stored in the receipt.

Decode only this struct, reject unknown fields/trailing values, validate exact slots/roles and encode it again; require exact equality to the canonical input bytes. This also rejects duplicate keys/noncanonical encodings without a second JSON parser. Unknown schema or corrupt receipt refuses, including explicit trust publication; there is no migration, force-repair or legacy receipt conversion.

Do NOT bind the persistent receipt to HEAD, the whole index, its current hash, a specific alternate-index path or all source contents. Otherwise ordinary commits and partial staging would require retrust. The run uses Capture's actual index identity transiently. Root/admin relocation or replacement invalidates the receipt; an explicit review may retrust a legitimate same-owned move after current identities are established. Never transplant another admin's receipt automatically.

PrepareTrust performs:
1. Validate fixed request/tool bindings without executing selected programs. Call existing Capture once in original CWD/env; obtain one coherent staged tree.
2. Open the own administrative directory and root read handles, read existing receipt (missing is an explicit empty preimage), identify the immutable tools, collect working finite policy/extra-config observations, and compare staged policy presence/mode/bytes. No Lefthook/linter/checkout interpreter runs.
3. Validate the exact fixed runner config and supported finite policy shape. Form the candidate and changes from the old owned canonical receipt; include root/tool/presence/mode/hash changes. Return a proposal only after closing the captured snapshot and read handles. Cleanup failure is an error, not an approved candidate.
4. The later operator command displays those finite changes and requires explicit review/acceptance before invoking CommitTrust. Shell entry/ordinary commit never takes this path.

CommitTrust is a separate deliberate operation, not a retry. It calls the same Capture/collection once afresh to check that the reviewed finite policy, root/admin, tools and old receipt still match the proposal. It does not substitute new candidate bytes or approve intervening changes. Unrelated source/index changes with the same policy are allowed; a changed finite policy returns a new-review-required refusal. The candidate bytes that were reviewed are the bytes published. No linter/framework execution is needed for approval.

Publish uses a fixed own-admin lock confctl-hooks-trust.lock, created exclusively0600/no-follow; an existing lock refuses immediately, with no stale-lock deletion, polling or retry. Recheck admin/root and receipt preimage after acquiring it. Missing old receipt remains absent; existing receipt must be regular0600, euid-owned, single-link and canonical, with unchanged bytes/file identity. Symlink, foreign owner, unexpected mode/type or replacement refuses; never chmod or repair it.

Write an exclusively created random same-directory temporary file0600, record its identity, write the complete candidate, sync and close it, then recheck the lock/admin/receipt preimage and cancellation before atomic rename to the fixed receipt name. Sync the admin directory after publication. No other path is replaced. This protects cooperative writers; it is not a sandbox against a hostile same-user concurrent rename/mount actor.

Publication.Published becomes true at the successful rename. A later directory-sync, cleanup or cancellation error returns Published=true and the error; do not lie that the old receipt remains or roll it back over a possible other writer. Before rename, failure/cancellation leaves the old receipt unchanged and attempts removal of only the owned temporary file and lock with unchanged recorded identity. Cleanup errors accompany the operation primary in errors.Join order and preserve errors.Is. A changed cleanup target refuses rather than deleting it. Successful repeat trust still needs an explicit call; matching receipt may yield a documented no-change result without rewriting.

A crash can leave an owned temporary/lock file or a fully published receipt. No startup scavenger or automatic repair runs. The later operator procedure inspects exact artifacts and selects recovery; current source scope includes only reporting the partial state. Read-only RunHook must never acquire this publication lock, write the receipt or approve a missing one.

## RunHook and verified snapshot reuse

RunHook performs exactly one normal Capture and owns its lifetime. It validates only the two HookPhase values and the package Git path matching Capture.Git, preserves the original supplied CWD and literal environment for Capture, then uses its exact returned root/admin/index identities. It never creates a disposable Git repository or serializes a new index.

Before ANY post-capture runner/linter/checkout-program call:
1. Open and validate the own receipt and root/admin identities. Missing/malformed/stale/foreign receipt is a typed refusal with Started=false.
2. Identify selected immutable tools; compare all receipt bindings.
3. Read/compare finite working policy to captured staged policy and receipt, reject extra configs, and verify the fixed lefthook bytes. Keep the verified staged bytes in the captured tree. Do not replace them from a later working read.
4. Reject supplied ambient runner controls. In this bounded route reject any presence, including empty or "0", of LEFTHOOK, LEFTHOOK_* and SKIP/SKIP_*; reject inherited CONFCTL_HOOK_* context controls too. The final selected-version gate must identify any additional operative names before public adoption.
5. Create the private prepared context and controlled environment, recheck owned snapshot/policy identity before launch, then invoke ONLY the declared Lefthook program with literal argv ["run", phase], CWD=Snapshot.Directory(), nil/empty stdin. No --force, install, filename interpolation or inherited command override.

The exact candidate launch still has an explicit gate: selected Lefthook may require a Git repository or consult Git/config even for fixed commands. This private unit does not invent proof, point it at the real .git, add a synthetic .git/index, or add a fallback runner. Its production adapter stays unbound until the selected actual-source/finite launch check confirms this invocation can execute the two fixed commands in the detached snapshot. If it cannot, return the exact source requirement for a new bounded disposition; do not make the source unit silently change its isolation model.

No automatic linter run precedes trust. The already-running immutable checker performs these gates; Lefthook then invokes that same package's checker with fixed check-prepared/phase arguments. CheckPrepared reuses the verified snapshot and calls existing CheckFiles for pre-commit or CheckMessage for commit-msg. It does not run both families for each event or copy their logic.

The working bytes compared are a finite observation, not a hostile concurrency guarantee. There is no lock on arbitrary editor activity. Tool execution uses the verified staged snapshot even if an editor changes working bytes afterward. A changed policy observed at any required recheck refuses; no recapture/retry changes the checked revision. Original Capture's index/HEAD collection checks remain its owner; do not claim a long-lived Git transaction or post-child unchanged-index proof that is not implemented.

## Prepared checker context and literal message data

Create a separate exclusively owned0700 control directory beside the captured snapshot, under the selected private temp parent. Do not add control paths to the staged source tree or collide with a tracked filename. Write one canonical context.json0600, sync/close it, and pass its absolute path and SHA256 through checker-owned environment. The child receives no arbitrary context path from checkout config.

The fixed context contains only:
- Phase, parent/checker ToolSet identity and trust candidate digest.
- Snapshot absolute path bytes plus recorded device/inode/type identity.
- Captured selected paths, applicable HEAD paths and Entry metadata needed to validate selection; preserve ordered raw path bytes with base64.
- Resolved user.name/user.email fallback values and only the original four author/committer env entries with exact presence/value/order. Do not serialize all s.env or real GIT_DIR/INDEX_FILE bindings.
- The three already verified policy images/digests and the controlled child-binding identity.
- For commit-msg only, literal absolute original message path bytes and the resolved comment prefix. No message content is parsed/reformatted here.

The later entry adapter resolves a relative message path against the ORIGINAL invocation CWD once, preserving bytes, without shell quoting or Git-relative-index assumptions. Pass it as CONFCTL_HOOK_MESSAGE data alongside CONFCTL_HOOK_CONTEXT and CONFCTL_HOOK_CONTEXT_SHA256. It must agree with the private context. The fixed YAML contains no {1}, message text, filename, env expansion or shell substitution. CheckPrepared compares the fixed verb/phase, reads the owned context nofollow, verifies canonical bytes/digest/mode/euid and unchanged snapshot identity/policy, then reconstructs a borrowed same-package Snapshot view with captured metadata. It must not own/Close the parent's snapshot or invoke Git.

This new context is a narrow projection of EXISTING Snapshot data, not another staged-tree collector. Validate selected names are in the captured entries, modes/path rules still hold, role fields agree and no malformed metadata bypasses the existing checker. Use the existing validPath and predicate owners. Context lifecycle ends with this one runner invocation; there is no backward-compatible public context reader.

CheckPrepared returns the original ordered []Finding and error. A future checker command reports warnings but exits0 when err=nil and HasErrors=false; real findings or infrastructure errors refuse. Width/period advisories therefore remain success. A nonzero RuboCop warning-only result stays warnings as CheckFiles specifies; Warning/WARNING do not. Message file read errors occur at the reached CheckMessage call after trust and remain errors; the message is never rewritten, copied back, truncated or rewrapped. CommentPrefix="auto" is not a magic value here: the later entry adapter must supply its actual resolved prefix, as the existing CheckMessage API requires.

No child completion receipt or success-marker ledger is added. RunHook returns actual Lefthook streams/status, not a claim that injected status0 independently proves real framework dispatch. The later actual-version acceptance must prove fixed child invocation, warning-success/failure propagation and that no skip/config path produces false success. A fake callback tests the private call graph only.

## Passed environment and executable boundaries

Maintain two separate environments:

- Capture retains the original caller environment/CWD, including actual alternate index and Git config context, with only its existing three protective assignments. Do not strip author variables before their source presence semantics are captured.
- Lefthook and CheckPrepared/linter children receive a fresh finite environment. Set declared controlled PATH; private HOME/TMPDIR/XDG config/cache directories under the owned control directory; declared UTF8 locale; GOTOOLCHAIN=local with no automatic download, plus fixed offline Go controls if relevant. Preserve only the four explicit author/committer values needed by existing predicates. Set GIT_CEILING_DIRECTORIES to the snapshot parent and no GIT_DIR, GIT_WORK_TREE, GIT_COMMON_DIR, GIT_INDEX_FILE, ambient Git config injections or object-directory/alternate bindings. Set GIT_CONFIG_NOSYSTEM=1 and GIT_CONFIG_GLOBAL=/dev/null for these detached children; original Git config resolution already belongs to Capture.

Do not merge arbitrary caller PATH, HOME, SHELL, ENV, BASH_ENV, loader variables, RUBYOPT, BUNDLE_*/GEM_* or unrelated credentials into these tools. If the declared service wrapper requires specific immutable bundle/gem paths, they are explicit ChildBinding fields covered by tool identity, never ambient values. Ordinary non-Ruby hooks do not invoke Ruby. An unknown required service environment is an unavailable binding, not permission to import the whole shell.

The same narrowing wraps CheckFiles' existing Invoke before forwarding to the real adapter; it does not change Snapshot.env used for author checks. Allow only the expected selected absolute Nixfmt/Gofmt/RuboCop programs and their existing literal argv/CWD. No shell interpretive wrapper is added by this package. Lefthook's own shell use is the separate declared-version gate above. A tool in the snapshot has neither a real index binding nor a discovered parent repository; a staged .git entry is already rejected by Capture.

This is not a sandbox against trusted RuboCop ERB, repository code deliberately opening an absolute path, or a user bypassing hooks. State precisely the achieved property: this launcher does not supply access to the real Git context and never asks tools to update it. Broader filesystem/process confinement is not selected.

## Errors, cleanup and interruption

RunHook returns HookOutcome.Started=false on every prelaunch refusal and true only once the runner callback is entered. Preserve actual ToolResult.Stdout/Stderr/ExitCode even with an accompanying adapter error. Ordinary nonzero status is a runner result, not synthesized successful output or a spawn error. Missing tools, read errors, failed trust, spawn/wait/cancellation and cleanup are errors; no warning downgrade or fallback.

The injected Invoke must finish/join its owned process and callbacks before returning, including cancellation. It owns the actual cancellation/signal/wait policy. This library performs no second Wait, supervisor, deadline, group kill or remote-stop claim. Context cancellation is checked between collection/trust/publication/launch phases and passed to Capture and Invoke. It never retries an interrupted hook or launches a linter after cancellation was observed.

After runner return, first retain its result and primary error, then attempt cleanup of every owned control resource and Snapshot.Close(primary). Use the existing errors.Join convention with primary first; cleanup-only failure is still failure. For an ordinary nonzero runner result plus cleanup error, retain the nonzero result separately and return the cleanup error too. Do not change failure into a warning or lose earlier raw streams.

Control cleanup verifies its recorded root identity, removes only owned files/directories without following symlinks, and reports changed/missing/replaced objects honestly. Never recursively remove a parent containing a snapshot whose own Close refused identity/cleanup: that would bypass its safeguard. If a shared wrapper temp parent is used, remove it only with an empty-directory operation after both owned children are gone. Foreign/replaced contents remain. Borrowed worktree/admin roots, message files, stdout/stderr and other tools' caches are never cleanup targets.

The receipt and original worktree/index/refs are read-only during a hook run. Trust publication is the sole selected write to own admin in its explicit API; everything else created is disposable, invocation-owned data. All earlier output/log bytes and any actual child effects remain on failure; no index restoration/stash/reset/add/checkout/ref repair is introduced.

## Finite source tests after separate assignment

Tests must use synthetic credentials/names and source-derived expectations. Private pure/scripted tests invoke no shell, Lefthook, linter, Ruby or provider. Disposable filesystem tests exercise the actual receipt writer and snapshot context only in t.TempDir. Existing checker tests and their recorded actual disposable Git fixtures remain unchanged. A source assignment can select the focused package checks; no such execution occurs in this design task.

| Case | Required result/effects |
| --- | --- |
| Missing/stale trust | Missing receipt, changed root/admin inode/path, checker/tool digest or policy slot returns refusal before any runner/linter callback. Trusted Git/Capture read traces are distinct from execution traces. |
| Matching staged/working | Exact policy permits launch using the SAME staged bytes. Partially staged policy in both directions, missing/added optional config, mode change, symlink/directory/unreadable policy refuses; source files remain untouched. |
| Explicit review | Prepare produces finite changes and no receipt. Commit accepts only the reviewed candidate and unchanged owned receipt preimage; changed tool/policy/root after review refuses without publishing a new candidate. Ordinary Run cannot call Publish. |
| Lock-only updates | Different flake.lock/source/index/HEAD with equal finite policy and installed ToolSet does not stale receipt. Different installed output does, even with same version label. |
| Foreign configs/controls | Every nominated local/alternate config and LEFTHOOK*/SKIP*/CONFCTL_HOOK_* control refuses, including present-empty values. No config parser, local script, interpreter or runner is called. |
| Canonical receipt | Unknown/duplicate/missing fields, slots/roles, trailing JSON, noncanonical encodings, invalid digest/base64/decimal identity or unsafe path refuses. Byte paths round-trip LF, edge spaces, quote/dollar and invalid UTF8 without replacement. |
| Receipt filesystem | Missing initial receipt; regular0600 success; symlink/hardlink/wrong UID/mode/type/replaced parent/preimage; existing lock. Atomic write failures before/at/after rename preserve truthful Published and exact old/new bytes. No sibling/common config/hook mutation. |
| Prepared context | No re-Capture in child, same selection/HEAD/author defaults and present-empty env; absent/changed context/snapshot/policy/tool digest refuses. Child cannot Close parent snapshot. Literal names never enter the fixed YAML command. |
| Message data | Absolute and original-CWD relative paths containing LF/quotes/dollar/edge spaces reach CheckMessage literally. Comment/diff-tail/width/fixup/squash/generated long-message behavior matches existing tests; before/after message bytes/mode exact. |
| Literal dispatch | One declared Lefthook argv run+phase, snapshot CWD, controlled env and no filename argv interpolation. Fake runner calls CheckPrepared with the captured context; only required formatter program/argv are forwarded. |
| Retained fixes | Existing F1 replacement namespaces, F2 original subdir/relative alternate index plus diff.relative true/false, and F3 warning case tests still pass. New handoff does not normalize metadata or bypass these owners. |
| Warnings/status | Advisory-only findings map to child success; real lint finding/nonzero runner/spawn/read error remain distinct; raw streams separate. No status0 callback is labelled actual Lefthook acceptance. |
| Service lane | Ordinary Ruby selection refuses rather than skips. Explicit root-policy service binding forwards original RuboCop flags/selected paths and category behavior through the narrowed env; unknown extra service policy refuses with path. No real Ruby in pure tests. |
| Cleanup/cancel | Cancel before capture, after policy verification, before invoke, inside injected invoke, and around publication. Join-before-return callback trace; all owned cleanups attempted; primary recognized with errors.Is; replaced snapshot/control survives refusal; no parent recursive bypass. |
| Exact disposable state | Seed real primary/alternate index bytes, worktree unstaged/untracked files, refs, common-hook/config sentinels and message. Compare complete before/after tree bytes/modes/link targets. Only intended own receipt and temporary entries may differ; refusal/run leaves original state exact. |

The state-preservation cases use scripted Capture Git responses or the existing disposable Git fixture helpers when separately selected. They do not create actual commits/install hooks, access real roots, allocate a workload or edit shared Git config. Explicit scripted interruptions use gates/callbacks, not signal/TTY operations or sleeps.

Prospective quick checks: gofmt for the six new Go files, focused go test ./internal/hookcheck and go vet ./internal/hookcheck in the declared Go environment, including the existing F1–F3 regressions. Keep service/provider tests injected. Commit with existing Overcommit, then obtain committed all-four review of this complete new unit before longer integration. Review owns the final lane conclusions; no review is assigned by this planning record. Any uncertain-duration check uses the normal fresh watcher policy when separately authorized.

## Later production, installation and original gates

The private source can be implemented/reviewed without enabling any public tool. Distinct later prerequisites:

1. Actual selected Lefthook source/config behavior and finite launch in a disposable detached snapshot: exact argv, parser discovery, Git requirements, shell path, no home/local/extends/remote merge, no implicit skip, literal message environment, warning-success and failure propagation. No acquisition/eval/build/run is selected here. If this launch shape cannot work, lead must decide the exact smaller alternative before public binding.
2. Package/cmd handoff for immutable checker paths, actual tool identities, environment and checked prepared verbs. Record declared provider/version/output identities through ordinary package checks; no pin/compiler/CGO/vendorHash fallback. No normal-shell or CI adoption before this handoff.
3. Explicit operator trust command presentation and resolved Git comment-prefix/auto behavior, using original CWD/index handling; generated commit messages stay literal. CI may explicitly trust reviewed checked-out policy before a generated update, never auto-trust that update's changed hook.
4. Separately reviewed install/restore, then any separately authorized bare-clone setup, with installed linked-worktree and alternate-index commit tests. Source progress in this unit does not require shared extension/config mutation.
5. Original service Ruby predicates/config ERB, controlled environment differences, actual interruption/native/process lifetime and package/clean-shell/CI/ordinary generated-update gates. Retain existing I2 BLOCKED and full47 unaccepted status; synthetic checks do not close them.

The accepted installer remains worktree-owned: own admin wrappers for pre-commit/commit-msg and own config.worktree core.hooksPath only, after verified extensions.worktreeConfig. No lefthook install, common/global hook override or common Overcommit replacement. Save the exact own previous selection and effective predecessor; restore only that own selection under ownership guards.

Extra active predecessor hooks are an explicit future disposition gate. Neither copy them into the new directory nor suppress them by installing only two replacements. Normal install refuses when the extension is disabled. The separate exact bare-clone transition retains the accepted quiescence, complete linked-worktree/client check, no dormant configs/core.worktree/ambiguous includes, core.bare relocation into the bare main config.worktree, ordered durable publication and before-adoption recovery rules in the full T2 brief. This task executes none of them or changes the current637/613 source/hook/common-config/runtime controls.

## Compatibility, notices and release

Input byte bindings: the accepted review is12071B/SHA256 170e9ec248fcfd393081a86ea36d857905f41eab4188251473b19164ae077caf; direct acceptance is5267B/SHA256 e0ac31c6fd33eb4bc8611cef20bbdc52e28957a84b819d79646e9e107b6970f5. The selected Lefthook recipe is1153B/0444/SHA256 dde767dcbb551df4a91d4176cac5ce86d47776b5a5e08dabfd15d156922f7fc1. Exact80f8fc4 owners are index.go14248B/SHA256 02bdca744b9fe99b652111380af9806b5f1e21be3868d64861c975719ab818ba, checks.go8231B/SHA256 57ac82fdbe3ecf4fa262a82d5f261093ddd016de0efe6f3550869f170c1a6cd5 and message.go2187B/SHA256 59eaa199111de467d21c30539c7b44fd343de6808bd3f1a02cba91f60a3640ca. All six source/test owners were read through immutable Git objects; the fixed tree is the complete dependency identity.

The new receipt is local, unsigned and outside the index. It grants no GPG/signing-key, credential or adversarial-sandbox guarantee. Old operational Overcommit continues unchanged; there is no installed migration in this unit. Later tool replacement requires explicit install/trust and the selected public gates. A receipt from different/moved/replaced root/admin or tools refuses until the operator deliberately reviews the appropriate current finite state. Unknown receipt formats are not migrated.

Recovery is inspecting the actual own receipt/temporary/lock state and restoring the separately recorded worktree hook selection when an installed route eventually exists. Software rollback does not reverse a completed Git commit, generated lock edit, other tool effect or terminal output. This source unit never rewrites generated messages or repairs indexes. No coordinated fleet/database/protocol migration.

New implementation uses confctl's existing GPL-3.0-only project license and preserves predecessor-check attribution in the existing checker owners. No Lefthook/RuboCop/Overcommit implementation is copied by this unit, so no new vendored license bundle is needed merely for literal config and subprocess interfaces. The selected recipe marks Lefthook MIT; eventual packaging must retain upstream package notices. If implementation later copies provider code, that is a new source/notice review requirement.

Before public adoption, docs/development-hooks.md should explain exact finite trust contents, explicit policy review, snapshot/alternate-index behavior, service lane, no automatic trust, known environment limits, install/restore/predecessor gates and recovery. Link from both consumer documentation entries. The current private source unit needs owning API comments; main lead retains the user-facing writing pass. No present README/manual/recipe/workflow edit is selected.

Release only the absent go-hooks-trust-runner-source-design.md with exclusive nofollow creation, whole-byte readback, mode/size/SHA256 and finite before/after controls. Initial guards cover 232 existing tracking/frozen-receipt/selected-recipe files, excluding concurrent lead-owned state.md. Report concurrent differences separately and never restore them. No tracking commit, artifact-writer retry, portal/registration, lifecycle, review assignment or operation follows from authoring this brief.

The concrete next assignment is six new private hookcheck files on exact80f8fc4 with injected Git/executable/receipt bindings and the finite tests above. No existing checker/API change is required. Outstanding production decisions are the actual selected Lefthook detached-snapshot/shell/config behavior and any newly encountered extra service/predecessor hook policy, not a new feasibility endpoint. Lead acceptance of this design and a separate implementer handoff remain required before source work.
