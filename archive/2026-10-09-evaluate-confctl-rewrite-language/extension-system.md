# confctl extension system v1

**Design proposal, 2026-10-09; not implemented, benchmarked or accepted.**
This replaces the sketch in [design.md](design.md). User commands and hooks remain
supported; existing Ruby scripts, ConfCtl/GLI objects, inheritance and monkey-patches
are intentionally unsupported. Reimplement both site behaviors before switching.

## Boundary and alternatives

Choose **Nix-packaged child executables, a static registry and an invocation-scoped
service channel**, with a small public Go SDK. Other languages can implement the
same protocol. confctl owns selection, Nix evaluation, SSH and CLI interaction;
the extension owns site policy and its files. No daemon, sandbox, general object
RPC or recursive spawning of confctl is involved.

Compile-linked Go registration is the simpler alternative: typed registration and
a public API avoid IPC entirely, but each site produces and rebuilds its own
confctl binary and depends directly on Go API versions. It is reasonable if that
tradeoff is preferred. Native Go plugins add in-process coupling and deployment
constraints without the chosen process boundary. Executable IPC costs a protocol,
supervisor and SDK; choose it for independently packaged extensions and a stable,
language-neutral interface, not because it is the cheapest implementation.

## Registration, packaging and command routing

The configuration owns extensions/registry.nix, passed to mkConfigDevShell's new
extensionRegistry argument. Nix builds the executable and one immutable JSON
registry with resolved paths and the source's relative filename/SHA-256. No go run,
PATH scanning, downloads, binary introspection or machine evaluation discovers commands.

The configuration shell/launcher sets CONFCTL_EXTENSION_REGISTRY to that store
file and CONFCTL_EXTENSION_ROOT to the live configuration's realpath when the
shell is entered. Both must be present together. confctl requires realpath(CWD)
to equal that root and checks the local registry-source digest before routing;
mismatch fails with instructions to enter the correct/rebuilt shell. This allows
clones to share a packaged registry while binding each invocation to its own
checkout. Registry edits require regeneration; executable edits require rebuild
and re-entry. The current invocation always uses the pinned artifacts. There is
no second registry discovery path or implicit merge with files in scripts/.

Without a registry, only builtins are registered. Existing top-level .rb files
receive a migration diagnostic, never execution; configuration-mutating builtins
refuse while those old auto-loaded files remain. Move/remove migrated files as
part of the configuration change. Help may still display builtins and diagnostics.

Registry schema 1 contains extensions with unique id, protocol major/minor,
executable argv, groups, commands and hooks. The example is the full registry;
Nix substitutes @SITE@ with an absolute store path and @SHA256@ with the source
digest. The live-root association is supplied by the shell, not a store path.
Every command has a token-array path, handler, description, arguments and options;
lock is none (default) or write. Hooks inherit their parent operation's write lock.
Options declare long name, aliases, type (bool/string/integer), repeatability,
default and optional enum. Arguments declare name, required and final variadic.
Unknown fields/names, invalid defaults and duplicate ids/options are errors.

V1 reserves builtin/global names and rejects command collisions, including a
command used as another command's group; there are no overrides. Groups declare
descriptions and can contain several extension commands without executing code.
The core parses options before positional arguments, supports --, renders help
and rejects invalid CLI input with exit 2 before starting a child. The shared
machine-filter option set supplies -a/--attr (repeated), -t/--tag (repeated) and
--show-trace; confirmation supplies -y/--yes. Global --color remains core-owned.
Commands receive typed options, ordered arguments and original argv, not shell text.
--help reads only registry/source bytes: it runs neither Nix nor an extension.

```json
{"schema":1,"source":{"path":"extensions/registry.nix","sha256":"@SHA256@"},"extensions":[
{"id":"vpsfree.netboot","protocol":{"major":1,"minor":0},
 "argv":["@SITE@/bin/vpsfree-confctl-ext"],
 "hooks":[{"event":"rediscover.after-write","handler":"netboot.rediscover",
           "order":100,"timeout_ms":600000}]},
{"id":"vpsfree.runtime-kernels","protocol":{"major":1,"minor":0},
 "argv":["@SITE@/bin/vpsfree-confctl-ext"],
 "groups":[{"path":["runtime-kernels"],"description":"Manage node runtime kernel versions"}],
 "commands":[{"path":["runtime-kernels","update"],"handler":"runtime.update",
   "description":"Update runtime kernels","option_sets":["machine-filter","confirmation"],
   "arguments":[{"name":"machine-pattern","required":false}],"lock":"write","timeout_ms":0}],
 "hooks":[{"event":"deploy.prepare","handler":"runtime.prepare",
           "order":100,"timeout_ms":600000}]}
]}
```

## Two v1 hook events

| Event | Exact stage, scope and completion |
| --- | --- |
| rediscover.after-write | Once after core atomically writes cluster/cluster.nix, before success; also when add/rename invoke rediscovery. All configured machines are in scope. Invalidate evaluation caches before the first hook so machines.select evaluates the newly written list. No hook on plain ls/status. |
| deploy.prepare | Once after validation, nonempty managed-machine selection and user confirmation, before either a new build **or selected-generation lookup**, and before already-current filtering/copy/activation. Runs for all switch actions, --generation and --copy-only. Scope is the confirmed ordered selection, including carried machines; each handler applies its own narrower policy. No hook on standalone build in v1. |

Subscribers run sequentially by (order, extension id, handler), default order 100;
duplicates are rejected. Start a fresh child per handler and wait for protocol
result, exit and service work. No shared return chain or per-host hook invocation.
Each hook receives event, origin command, ordered selected names, effective
options, generation selector (null for new build) and effective action.
Action is the parsed switch/boot/test/dry-activate value, default switch: this
deliberately fixes the old opts[:action] payload typo, not a Ruby compatibility shim.

Discard all invocation-local settings/inventory/build-plan caches after **each**
hook, whether it succeeded or failed. The next hook gets fresh evaluation when
requested; build planning starts only after all hooks complete. Hook-written
kernels.json is thus visible to impure Nix evaluation through the live PWD.
Confirmed machine names remain fixed. Fail if reevaluation removes one or
changes its target/port/carrier identity; require a new confirmation/invocation.
Do not cache impure evaluation across invocations or silently expand selection.

Nonzero hook result, crash, protocol failure or timeout aborts the parent before
later stages; completed file changes are not undone. Rediscover may therefore
leave its newly generated list in place on failure. No automatic retry, ignored
hook failure, after-deploy event or build/deploy service call is included in v1.

## Process transport and lifecycle

Use JSON-RPC 2.0 objects framed as one UTF-8 JSON object plus newline, maximum
16 MiB per frame. FD 3 carries core→child messages; FD 4 carries child→core.
Core sends initialize (id c:1) with protocol {major,minor}, extension_id and
supported_services (method-name array; all table methods are mandatory in v1).
Child returns protocol {major,minor} and required_services within 5 seconds;
core verifies every required name is advertised before run. Core then sends run
(id c:2) with handler/context. Child requests use
unique e:<number> ids; responses may arrive out of order. Serialize each writer.
No batches. Major mismatch or missing required methods fails before run;
minor changes only add optional fields/methods and negotiate to the lower minor.

```json
{"jsonrpc":"2.0","id":"e:1","method":"machines.select","params":{"pattern":null,"attrs":[],"tags":[],"managed":"all"}}
{"jsonrpc":"2.0","id":"e:1","result":{"snapshot":"s:1","machines":[]}}
```

Run context contains config_root, extension_id, command_path or event,
origin_command, options, arguments, raw_argv, selected_names, action, generation
and terminal {stdin_tty,stdout_tty,stderr_tty,color,pager}. Child CWD and PWD are
the live root. FD 0 remains terminal/input; FD 1/2 are drained concurrently into
the core console/log, never parsed as protocol. Their isatty is consequently
false; use core UI services and context for terminal-aware rendering. Prompts
use the core's original stdin. Do not read FD 0 while a UI request owns it.

The child answers run with {exit_code:0..125}, closes the channel and exits with
the same status. Both result and process status must agree; missing result,
outstanding requests, crash or invalid framing is a runtime error (exit 1).
Commands propagate the agreed status; hooks succeed only with 0. Handler errors
become a structured run error and exit 1. Service errors have JSON-RPC error
data {kind,message,machine?,retryable:false}; they are never auto-retried.

Hook timeout defaults to 600 seconds; command timeout defaults to 0 (no whole-run
deadline). Both are declarative overrides. On timeout/SIGINT/SIGTERM core stops
new service requests, notifies cancel, and allows 2 seconds for child cleanup,
then sends TERM to owned local process groups, waits 2 seconds and sends KILL;
it reaps children and drains output. Cancellation exits 130/143; timeout exits 1.
Remote commands may continue after SSH is killed; do not promise remote rollback
or termination. Existing deployment auto-rollback remains a separate protocol.
These bounded defaults are new policy, requiring tests and rollout acceptance.

## V1 services and data

| Method | Parameters → result / semantics |
| --- | --- |
| settings.get | {} → normalized public confctl settings JSON; same evaluator/options as builtins. No secrets or environment dump is added to the protocol. |
| machines.select | {pattern:null|string,attrs:[],tags:[],managed:all/yes/no,refresh:false} → {snapshot,machines:[…]}. Exact name, then Nix key, then current fnmatch/brace semantics; core applies attr/tag filters. Default all; no implicit runnable/carried filter. Hook scope limits results to confirmed names for deploy, all for rediscover. refresh forces a fresh evaluation. |
| exec.run | {snapshot,machine,argv:[…],stdin_b64:"",output:capture/stream,timeout_ms:60000} → {exit_code,signal:null|string,stdout_b64,stderr_b64}. Target comes from that snapshot's machine, with existing localhost/OpenSSH quoting/config/port semantics. Never reinterpret a carried machine as its carrier. |
| ui.write | {stream:stdout/stderr,text,style:plain/bright} → {}; respects color policy and logs output. |
| ui.machines | {snapshot,names:[…],columns:null|[…],header:true} → {}; preserves requested ordering; null uses settings list columns and the same formatting as builtins. |
| ui.table | {columns:[{key,label,min_width}],rows:[{…}],separator:" ",header:true} → {}; same primitive formatter used by CLI; ordered rows/columns, no map iteration order. |
| ui.confirm | {message,always:false} → {accepted:bool}; existing confirmation text/default/no semantics, honors --yes unless always. EOF/cancel is user_abort. Commands only; hooks cannot acquire interactive prompts. |
| format.nix | {value:<JSON>} → {text}; emits literal values only, including correct quote/backslash/interpolation escaping. No expression strings, Ruby conversions or arbitrary Nix evaluation. |

Machine records are ordered objects {name,key,spin,managed,cluster_name,
carrier_name:null|string,carried_alias:null|string,target:{host,port,localhost},
profile,attributes:<complete custom metadata>}. Snapshot handles are immutable,
invocation-local and retain full carrier lookup internally. SDK Attr("a.b")
matches core dotted lookup. Distinguish missing/null/false; do not discard unknown
attributes or turn ordered inventory/tables into unordered maps. Refuse unknown
snapshot/name pairs; supplied target addresses cannot override the snapshot.

Ordinary command exit !=0, including SSH 255, is an exec.run **result**; SSH 255
does not identify a unique transport cause. Spawn failure, timeout and output
limit are typed item service errors. Protocol corruption/disconnection and global
cancellation are invocation failures. Capture is bounded to 1 MiB per stream;
on overflow terminate that local process and return output_limit, never truncated
success. stream forwards output and returns empty byte fields. No PTY/interactive
SSH API in v1; child commands can use their terminal stdin and core prompts.
Core caps concurrent exec requests at 16; callers queue with cancellation. This
deliberately replaces the script's unbounded thread scheduling, retaining data order.
Per-command timeout accepts 0 to disable; 60 seconds is a new default, not an
existing Ruby guarantee. Kernel handlers treat these item errors as host failures.

## Small SDK and both migrations

Proposed public Go package github.com/vpsfreecz/confctl/extension supplies Serve,
Client and DTOs. SDK releases follow the confctl Go module version; protocol
major/minor is negotiated separately and is not inferred from that module version.
Handlers receive context.Context; client calls take it and propagate cancellation.
Methods Select/Settings/Exec/Write/Machines/Table/Confirm/Nix map directly to the
services above; RunMany is a bounded client helper over exec.run, retaining input
order and distinguishing item errors from invocation failure. Attr and atomic
file/JSON helpers are local utilities. No internal Go packages are imported.
These illustrative skeletons use the proposed API; they are not compiled code.

```go
import (
    "context"
    "strings"
    ext "github.com/vpsfreecz/confctl/extension"
)
func main() { ext.Serve(map[string]ext.Handler{
    "netboot.rediscover": rediscover,
    "runtime.update": func(ctx context.Context, c *ext.Client, in ext.Invocation) error { return kernels(ctx, c, in, false) },
    "runtime.prepare": func(ctx context.Context, c *ext.Client, in ext.Invocation) error { return kernels(ctx, c, in, true) },
}) }
func rediscover(ctx context.Context, c *ext.Client, in ext.Invocation) error {
    s, err := c.Select(ctx, ext.Selection{Managed: "all", Refresh: true}); if err != nil { return err }
    names := []string{}
    for _, m := range s.Machines { if m.Attr("netboot.enable") == true && m.CarrierName == nil { names = append(names, m.Name) } }
    text, err := c.Nix(ctx, names); if err != nil { return err }
    if err := c.Write(ctx, "stdout", "replace cluster/netbootable.nix\n", "plain"); err != nil { return err }
    return ext.AtomicWrite(ctx, in.Root, "cluster/netbootable.nix", generatedHeader+text+"\n")
}
func kernels(ctx context.Context, c *ext.Client, in ext.Invocation, hook bool) error {
    s, err := c.Select(ctx, ext.SelectionFrom(in)); if err != nil { return err }
    s = s.Filter(func(m ext.Machine) bool { return m.Spin == "vpsadminos" && (!hook || m.CarrierName == nil) })
    if hook && len(s.Machines) == 0 { return nil }
    if !hook { // SDK wrappers delegate ordered listing/confirmation to core.
        if err := showQueryAndConfirm(ctx, c, s); err != nil { return err }
    } else if err := c.Write(ctx, "stdout", "Updating runtime kernel information...\n", "bright"); err != nil { return err }
    saved, err := ext.ReadJSONMap(in.Root, "configs/node/kernels.json", ext.MissingIsEmpty); if err != nil { return err }
    results, err := c.RunMany(ctx, s, []string{"uname", "-r"}, ext.ExecOptions{TimeoutMS: 60000}); if err != nil { return err }
    for i, m := range s.Machines {
        r := results[i]
        if r.ItemError != nil || r.ExitCode != 0 || r.Signal != "" { delete(saved, m.Name); continue }
        saved[m.Name] = firstThreeDotParts(strings.TrimSpace(string(r.Stdout)))
    }
    if err := showKernelTableAndErrors(ctx, c, s, results); err != nil { return err }
    return ext.AtomicWriteJSON(ctx, in.Root, "configs/node/kernels.json", saved)
}
```

SelectionFrom maps the optional pattern and attr/tag flags, uses managed=all,
and inherits the hook's server-side scope. showQueryAndConfirm calls ui.write,
ui.machines, then ui.confirm; decline returns a command error. The result renderer
uses ui.table with HOST min_width=50 and KERNEL, then ui.write for each failure.
It prints "error" for failed hosts and the parsed version for successful hosts.
firstThreeDotParts preserves up to three components, including Ruby split's
trailing-empty handling. generatedHeader is the existing netbootable comment.
Successful save returns 0 despite SSH/item failures. Preserve unselected keys;
missing file is {}, corrupt JSON/types abort without replacing it. Explicit update
allows zero machines (prompt/header/save still run) and includes carried own-target
execution; deploy.prepare excludes carried machines. Never silently skip them.

## State, acceptance and recovery

Extensions own files, not core generation/GC-root records. Generic state belongs
under .confctl/extensions/<id>/; these migrations retain the two existing paths.
Commands default to lock=none. With lock=write, the core acquires exclusive
.confctl/operation.lock before any snapshots/selection or child startup, through
completion. Hook/build-plan parents acquire that same write lock before selection;
hooks inherit it. Lock declarations coordinate cooperating code; arbitrary trusted
extensions can still write files. Never reacquire via recursive CLI. SDK writes use
same-directory temporary files and atomic rename. The lock coordinates new
confctl processes, not editors or previous releases; simultaneous external writes
are unsupported. Failure/cancel can leave already committed files in place.

Quick acceptance: registry/root/digest/collision/parser fixtures; help with no
Nix/extension execution; handshake/framing/unknown methods; ordered metadata and
selection; shell metacharacters; prompts; nonzero/255/timeout/oversized-output
classification; both handlers' file/output parity; fresh inventory after rediscover
and each hook; gen/copy-only timing; no standalone-build hook; cancellation/reaping.
Long acceptance: disposable SSH targets and old remote helpers, partial failures,
kernel-file-driven Nix builds and interrupted runs. No production execution is
needed to validate the protocol. No checks or benchmarks have run in this task.

Ship core, registry and migrated site binary together after those gates. No
fleet-wide update is required; Nix outputs, existing local state and remote helpers
retain their contracts. Recovery restores the previous tool/configuration release
and preserves files/roots; it is not a runtime fallback. Deferred: workflow RPC
(build/deploy/generations/inputs), new hook stages, PTYs and persistent extension
processes. Add only for demonstrated extensions under later protocol versions.

Evidence: C lib/confctl/user_scripts.rb:3–28; cli/app.rb:536–538;
hook.rb:23–31; cli/configuration.rb:93–108; cli/cluster.rb:46–92;
machine_control.rb:157–183. V scripts/discover_netbootable.rb:7–22;
scripts/runtime_kernels.rb:7–126; configs/node/kernels.nix:21–48. Revisions and
source links are in [design.md](design.md). Primary protocol/tool references:
[JSON-RPC 2.0](https://www.jsonrpc.org/specification),
[Go process descriptors](https://pkg.go.dev/os/exec#Cmd),
[Go plugin constraints](https://pkg.go.dev/plugin).
