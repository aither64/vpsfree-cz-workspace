# Maintained dependencies for the Go implementation

Approved implementation brief, 2026-10-15. The user accepted the plan and
instructed implementation; root coordinates releases to the assigned owners.
Baseline is reviewed/published core `b8a8f4bc8c0e156f284e0009c460270cd5247ceb`
and configuration `375b5a21c901d186a2f9c9428b2d7757b7a80411`. Their accepted
results remain scoped to those revisions. This reconciliation updates this
brief, its pointer in `design.md` and the bounded
[core history owner map](dependency-core-history-owner-map.md); the earlier drift
inventory stays unchanged. Architect0 ran no product, module, build or test commands and created
no worktree, ref, source copy or temporary packet. Root's actual scoped results
are recorded below; they are not results of this design reconciliation.

## Decision and expected reduction

Use maintained libraries for text layout and terminal primitives. Keep the
custom CLI parser and application-owned input/process lifetimes. Implement these
two separately reviewable changes, with one packaging owner coordinating their
module edits:

The user's latest clarification allows better output: the Ruby presentation
was a best-effort compromise. Reimplementation remains the priority; broader
TUI design is later work. Library reuse and natural layout changes are allowed,
but preserve live Nix build logs together with the operation/machine context so
the user can see both progress and what is running. Do not replace that stream
with a spinner, defer it until completion, or introduce a UI framework here.

| Rank | Concrete replacement | Recommendation and owned-code reduction |
| --- | --- | --- |
| 1 | `github.com/charmbracelet/x/ansi v0.11.9`: `Hardwrap`, grapheme-width handling and ANSI parsing | Replace the complete private Basic wrapping implementation and Unicode tables with a small adapter. About 1,845–1,880 production source lines removed net, before tests/fixtures. No Bubble Tea, Lip Gloss or other TUI framework. |
| 2 | `golang.org/x/term v0.47.0` and `golang.org/x/sys v0.49.0` | Use `term.IsTerminal`/`GetSize`, typed Unix termios and `Ppoll` operations. Expect roughly 30–80 net production lines removed initially, with greater value in removing private syscall layouts. Preserve the small mode policies and resource owners. |
| Considered alternative, not selected directly | `github.com/clipperhouse/displaywidth v0.11.0` | Two-module grapheme/width solution, including its `uax29/v2` dependency. No wrapping API: confctl would still own ANSI-aware wrapping. It remains a transitive dependency of selected x/ansi. |
| Not selected | `github.com/yuin/goldmark/v2 v2.1.6` | Maintained, but it parses Markdown; current docgen generates declaration-backed Markdown and already delegates HTML/man rendering to Pandoc. It would not remove the relevant local responsibilities. |

These are estimates, not a patch measurement. The retained
[comparison report](evidence/codebase-comparison-v1/report.md) and its `cloc.json`
count 1,672 code lines in `internal/ui/pager_unicode_tables.go` and 243 in
`pager_wrap.go`: 1,915 before a replacement adapter of approximately 35–70 lines.
Together with the terminal change, expect about 1.9k fewer owned production
lines, around 7% of the 26,289-line application subtotal. Dependency source is
excluded from that subtotal; deleting local code transfers maintenance upstream,
not away from the delivered program. Do not claim removal of the complete pager,
270-line Linux authentication prompt, 132-line inputWait or process owners.

The tables exist because UTF-8 decoding is not terminal layout. A rune is not
necessarily a user-perceived character or one display column. Combining marks,
CJK text, emoji sequences and flags need grapheme boundaries and display widths.
The current port carries Ruby Unicode 6.2 grapheme rules and Unicode 16 width
data to reproduce historical formatting. The delivery reset permits a maintained
Unicode implementation and different wrapping. It does not require retaining
old regional-indicator/ZWJ behavior, display-offset insertion errors or unusual
ANSI replay merely to satisfy old presentation tests.

## Verified maintenance, versions and dependency graph

Maintenance and fit are separate judgments. The official repository/API
[maintenance record](evidence/dependency-library-assessment-v1/upstream-maintenance.json)
was retrieved on 2026-10-15. Supplemental read-only inspection checked actual
tags, manifests, licenses and the `ansi` path history, not just Charm's monorepo
activity. All selected repositories were unarchived. Dates below are observed
activity, not guarantees of future support.

| Module/version | Official evidence and maintenance | License; module requirements |
| --- | --- | --- |
| `golang.org/x/term v0.47.0` | [Tag/source](https://github.com/golang/term/tree/v0.47.0), commit `0851034afad912733699827b3bb94436f059797f`, 2026-10-09; Go project's issue/Gerrit workflow | [BSD-3-Clause](https://raw.githubusercontent.com/golang/term/v0.47.0/LICENSE); [Go 1.26.0, x/sys v0.49.0](https://raw.githubusercontent.com/golang/term/v0.47.0/go.mod) |
| `golang.org/x/sys v0.49.0` | [Official repository](https://github.com/golang/sys), latest observed change 2026-10-15 | [BSD-3-Clause](https://raw.githubusercontent.com/golang/sys/v0.49.0/LICENSE); [Go 1.26.0, no module requirements](https://raw.githubusercontent.com/golang/sys/v0.49.0/go.mod) |
| `github.com/charmbracelet/x/ansi v0.11.9` | [Version source](https://github.com/charmbracelet/x/tree/ansi/v0.11.9/ansi); [ansi-specific history](https://api.github.com/repos/charmbracelet/x/commits?path=ansi&per_page=3) includes `09f75034…`, 2026-10-08 | [MIT](https://raw.githubusercontent.com/charmbracelet/x/ansi/v0.11.9/LICENSE); [Go 1.24.2 and five requirements](https://raw.githubusercontent.com/charmbracelet/x/ansi/v0.11.9/ansi/go.mod), enumerated below |
| `github.com/clipperhouse/displaywidth v0.11.0` | [Tag](https://github.com/clipperhouse/displaywidth/tree/v0.11.0) is `b6da6e784d7796398607efa9883b4d9f6e7be509`, 2026-02-17; [current history](https://api.github.com/repos/clipperhouse/displaywidth/commits?per_page=3) includes VS16 work on 2026-05-17 | [MIT](https://raw.githubusercontent.com/clipperhouse/displaywidth/v0.11.0/LICENSE); [Go 1.18, uax29/v2 v2.7.0](https://raw.githubusercontent.com/clipperhouse/displaywidth/v0.11.0/go.mod) |
| `github.com/clipperhouse/uax29/v2 v2.7.0` | [Version source](https://github.com/clipperhouse/uax29/tree/v2.7.0); actual current work 2026-02-16 includes ANSI iterator handling. Git tags go beyond the v2.5.0 GitHub release entry | [MIT](https://raw.githubusercontent.com/clipperhouse/uax29/v2.7.0/LICENSE); [Go 1.18, no requirements](https://raw.githubusercontent.com/clipperhouse/uax29/v2.7.0/go.mod). Manifest retracts v2.1.0/v2.1.1; neither is selected |
| `github.com/mattn/go-runewidth v0.0.27` (ANSI requirement) | [Repository](https://github.com/mattn/go-runewidth) active 2026-10-08; newest observed tag v0.0.31. Retain ANSI's declared version for the first change, rather than an unrelated transitive upgrade | [MIT](https://raw.githubusercontent.com/mattn/go-runewidth/v0.0.27/LICENSE); [Go 1.23, uax29/v2 v2.2.0](https://raw.githubusercontent.com/mattn/go-runewidth/v0.0.27/go.mod); selected graph raises uax29 to v2.7.0 |
| `github.com/bits-and-blooms/bitset v1.24.6` | [Repository](https://github.com/bits-and-blooms/bitset) active 2026-10-04 | [BSD-3-Clause](https://raw.githubusercontent.com/bits-and-blooms/bitset/v1.24.6/LICENSE); [Go 1.16, no requirements](https://raw.githubusercontent.com/bits-and-blooms/bitset/v1.24.6/go.mod) |
| `github.com/lucasb-eyer/go-colorful v1.4.1` | [Repository](https://github.com/lucasb-eyer/go-colorful) release-preparation commit 2026-08-02 | [MIT](https://raw.githubusercontent.com/lucasb-eyer/go-colorful/v1.4.1/LICENSE); [Go 1.12, no requirements](https://raw.githubusercontent.com/lucasb-eyer/go-colorful/v1.4.1/go.mod) |

The selected terminal + ANSI graph is eight external modules: term, sys,
ansi, bitset, displaywidth, uax29/v2, go-colorful and go-runewidth. ANSI's five
requirements are the last five at the exact versions above; displaywidth and
runewidth share uax29. Root directly imports term/sys/ansi; no full TUI framework
or `rivo/uniseg` enters this graph. This is a manifest-derived graph, not an
executed `go list`/download/vendor result. Future ordinary module resolution and
Nix fixed-output realization must confirm it and record sums. Preserve the
listed transitive versions; do not combine this work with incidental upgrades.

Do not select `rivo/uniseg` under the maintained-only requirement: the retained
official evidence shows its last default commit in April 2024 and push in May
2024, with no affirmative later maintenance evidence. This is an admission
decision, not proof that every dormant project is abandoned. Likewise, do not
select an older ANSI/runewidth version from memory without checking its actual
dependency chain. Current [displaywidth APIs](https://github.com/clipperhouse/displaywidth)
offer grapheme iteration/width and explicit ANSI/ambiguous-width options;
`x/text/width` alone does not supply grapheme-aware terminal wrapping.

Goldmark's [v2.1.6 manifest](https://raw.githubusercontent.com/yuin/goldmark/v2.1.6/go.mod)
has Go 1.25 and no requirements; its [MIT license](https://raw.githubusercontent.com/yuin/goldmark/v2.1.6/LICENSE)
and September 27 release are verified. That maintenance does not make it a
replacement for the declaration selection, Nix literal rendering, output-file
contract or man backend in `internal/docgen/` and `nix/docgen.nix`. Keep the
existing Pandoc producer. No doc-rendering dependency change is proposed.

Retain each new dependency's actual license in source/vendor distribution and
installed notices as appropriate. Update `internal/ui/pager_source.NOTICE` only
for material actually removed; surviving pager selection/cursor/screen-derived
code still needs its existing notices. Do not delete the whole notice because
its Unicode tables disappear. Package notices and dependency hashes belong to
the implementing unit, not a later optional cleanup.

## First unit: replace layout, not the input owner

Allowed main changes: `internal/ui/pager_wrap.go`, remove
`pager_unicode_tables.go`, replace the obsolete table/wrap expectations in
`pager_unicode_tables_test.go` and `pager_wrap_test.go`, and reconcile the
otherwise-unused `internal/ui/testdata/pager-source/` resources and notice.
Keep the public/private call shape `WrapBasic(string, *big.Int) (string, error)`
initially so pagination and terminal work remain separate review units.

Use `ansi.Hardwrap(text, width, true)` in the thin adapter: grapheme-width mode,
preserved indentation and ANSI sequences, no split inside a Unicode cluster.
Hard wrapping rather than the old word/ANSI insertion algorithm is an explicit
human-presentation change. Keep existing LF/content order and error propagation.
Preserve the width-zero bypass; validate UTF-8 on the wrapping path. A nonpositive
width does not start an unbounded wrapping loop. A positive width beyond native
`int` is effectively unbounded for a Go string: return unchanged rather than
overflowing or allocating a viewport-sized buffer. Conversion and malformed
input handling remain adapter duties; do not rely on undefined library UTF-8
behavior. A cluster wider than the viewport stays intact.

Remove tests that require Unicode6.2 RI grouping, split ZWJ emoji, negative
backspace widths, obsolete ANSI insertion failures or exact Ruby wrap order.
Replace them with content/escape preservation, cluster integrity, bounded width
and finite progress checks. Do not recreate the deleted tables in test fixtures.
Keep Basic's q/Q/continue contract and queued confirmation input tests. A changed
page boundary or prompt formatting is allowed; lost input, hidden failure or
changing an operational confirmation is not. Do not change SystemPager's
discovery, shell arguments, probing, pipe handling or child completion.

The unused generic terminal/live-view group was already removed. Do not bring
it back. SSH live display in `internal/core/ssh_live_linux.go` is reached, but
its rune-based truncation can be a later small reuse of the selected width API;
it is not required to delete Basic's tables. Its log stream and subscription
lifetime remain unchanged.

## Second unit: typed terminal primitives

Current owners are `internal/core/pager_basic_linux.go`,
`gendata_prompt_linux.go`, `input_wait_linux.go`, `ssh_live_linux.go`,
`process_inherited_linux.go` and `process_ssh_inherited_linux.go`.

Use `term.IsTerminal` for `sshIsTTY`/`commitStdoutTTY`, and `term.GetSize` for
the Basic and SSH size bindings. Preserve each caller's fallback selection:
Basic probes stdout, then eligible stderr, then its environment/default path;
SSH uses its existing controlling-terminal/fallback owner. A library returning
columns,rows must not be wired into rows,columns accidentally. Keep borrowed
descriptors stable via the existing `SyscallConn` binding rather than introducing
new `os.Stdin` globals or opening another reader.

Use `unix.IoctlGetTermios`/`IoctlSetTermios`, `unix.Termios`, `unix.PollFd` and
`unix.Ppoll(fds, nil, nil)` in the Basic native bindings. Remove the hand-built
winsize/poll layouts, numeric poll constants and direct `SYS_PPOLL` glue. Keep
POLLNVAL handling, EINTR/context policy and the existing wake-pipe ownership.
The shared termios binding requires mechanical type updates in the gen-data
adapter and its tests. Do not expand this into replacing the Git stop relay,
waitid observer or process/session supervisor.

`term.MakeRaw` is maintained but is not a drop-in replacement for both mode
policies. Its [Unix implementation](https://raw.githubusercontent.com/golang/term/v0.47.0/term_unix.go)
clears ISIG/OPOST and returns no saved state after a failed set. Current gen-data
deliberately enables ISIG/OPOST/BRKINT and owns an outer no-echo interval; Basic
has a different mask and restores after an attempted set, including failure.
Use the typed Unix operations and retain those small local masks in this unit.
Do not add compensating layers around MakeRaw merely to save a dozen flag lines.
`term.ReadPassword` reads the fd itself, has no context/retained-reader input and
does not expose the needed restore error handling: do not replace the protected
prompt with it. `term.Terminal` and readline/TUI input loops are likewise outside
this change.

These responsibilities remain local and mandatory:

- `commandInput`/`linuxCommandLine` and `inputWait` share one retained buffered
  reader, consume buffered bytes before polling, wake cancellation without
  closing borrowed stdin, join the notifier, restore the original terminal and
  close only acquired resources. No second reader, unjoined read goroutine or
  process-wide chdir is introduced.
- `Engine.confirm`, test-connection and deploy choice callbacks retain yes/always,
  EOF/refusal and partial-input behavior. `extension.go` still rejects prompts
  from hooks and serializes reverse confirmations with `promptGate`.
- Authentication input/editing, secret handling and current public cancellation
  exit1 remain intact; imp2's API client investigation does not own stdin.
- SystemPager keeps its current `PAGER`/TTY admission, GIT_PAGER/config discovery,
  package-bound shell, EPIPE/close policy and sole child wait. Inherited SSH keeps
  its caller process group, foreground-aware restoration and joined escalation.
  Captured runners and Git's distinct job-control ownership are not interchangeable.

## Toolchain, packaging, SDK and follow-up boundary

The concrete x/term/x/sys versions require **Go 1.26.0**, whereas b8 declares
Go1.23. **Go1.26.0 is the approved new root-module minimum, including SDK
consumers**; the known configuration caller is Go1.26.8. This is
a real source-consumer compatibility change even though terminal imports are
private: the public SDK shares the root module's `go.mod`. Do not silently select
old unsupported release lines, auto-download a compiler or split the SDK module
as a workaround. The selected ANSI unit alone requires Go1.24.2. Check actual
declared builders on both architectures with `GOTOOLCHAIN=local`.

One packaging owner owns `go.mod`, new `go.sum`, dependency licenses and the
Nix materialization changes. `nix/package.nix` and `nix/docgen-tool.nix` import
affected core/UI and currently use `vendorHash = null`; bind real fixed-output
dependencies. Reuse `buildGoModule`'s vendor/proxy outputs. Inventory the filtered
sources in `nix/hook-checker.nix`, `nix/helpers/{auto-rollback,build-netboot-server,
kexec-netboot}.nix` and `nix/modules/confctl/carrier/package.nix`: preserve their
small source sets, include required module manifests/sums and verify whether
each genuinely dependency-free imported subset can retain null vendoring.
Do not label the whole root module dependency-free after this change.

Core `flake.nix` currently binds hook directory `.` with `proxy = null`.
That must become the declared immutable root module source/file proxy through
the existing `goModules = [{ directory = "."; source; proxy; }]` interface.
`nix/hook-go-tools.nix` already rejects nonempty Require with a null proxy.
Preserve its manifest binding, offline children, private caches and telemetry
handling. No online hook fallback, operator-cache dependence, new trust schema
or framework is needed. Configuration's `extensions` descriptor remains its
own owner and gets recomputed only when its SDK changes.

Root creates/registers isolated HaveAPI, generated-client and core follow-up
worktrees under this session; core work starts from exact b8. The earlier
`confctl-dependencies` name is illustrative; root records actual registrations.
This design task takes no ref action. Preserve `confctl-final`, test worktrees,
configuration375, old0c's three preparation files and all accepted old719/b8 refs.
Use ordinary coherent commits for layout, terminal adapters and their owning
dependency/package integration; each checkpoint must compile without future
stubs. Serialize shared module/Nix edits instead of competing owner branches.

After review and required checks, publish the new core head separately. Do not
replace already published b8 or infer master integration approval. A source-only
internal change needs no SDK API/schema bump, but a new SDK pseudo-version and
the raised compiler minimum must be recorded if downstream adopts that module.
Root has registered `vpsfree-cz-configuration-dependencies` at375, with no new
configuration implementation. That is its preparation starting point, not a
requirement to retain375 as final ancestry. After the new core is published and
resolvable, use the consolidated history below. Generate the final pin with
normal confctl commands, recompute site vendor/proxy/package/registry and rerun
affected offline hooks/installed pair checks. No hand lock edits, fleet channel
update, service-Ruby removal or production operation follows. Rollback selects
accepted b8/config375 and its matching site pair; no state migration.

### Configuration follow-up: one final pin and SDK introduction

**Accepted history decision; root owns execution:** consolidate only
the NEW unmerged `-go-dependencies` branch. Do not append a new core pin after
inherited537701 while retaining both in its final feature history. Preserve the
published `-go` branch at375, its existing worktree, coreb8, old0c's exact three
dirty preparation files and all old719 refs unchanged. The current registration
at375 remains an honest preparation fact; root records the actual final comparison
base separately when preparing the new branch.

The source inventory is three commits over
`130c22480fab70ac9b0d175df875d01f2c03d696`: site introduction
`bea717d23c883af70821ba36d707e9a9cb8c3afc` (including the b8 SDK pin),
direct core pin `537701dcc84105b99e27357533381a3e79940b8e` (flake.lock only),
and normal shell/site composition `375b5a21c901d186a2f9c9428b2d7757b7a80411`.
The [publication receipt](evidence/final-configuration-publication-v1/result.json)
records feature publication and no default integration;
[local bindings](evidence/final-configuration-publication-v1/final-local-bindings.json)
retain the independent b8/375 pair and old0c dirty state. The 24 installed
examples are disposable development acceptance, not evidence of a release,
production use or an actual user test. No persisted-state migration or external
consumer is identified that requires the new configuration branch to pass
through537701/375. The explicitly retained rollback/testing pair requires its
exact refs/worktrees, not that ancestry. Go1.26 and the generated-v7 core
capabilities do not create a second configuration-pin purpose or state boundary.

The smallest final split is **two commits over root's later selected default
base**, with the input update isolated as required by repository guidance:

| Order | Final owning content | Purpose and acceptance scope |
| --- | --- | --- |
| 1. Pin the final reviewed/public core | Normal confctl-generated `flake.lock` change to the one actual final core head and its required transitive lock nodes. Do not carry537701's intermediate b8 pin or changelog as a separate commit. | One direct-input update from the selected base to final. Resolve/evaluate this input and run ordinary hooks; this intermediate checkpoint is not a ready shell/consumer rollout. |
| 2. Compose the final site and development environment | Introduce `extensions/` directly with the one final public SDK version/sums, Go1.26.0 minimum, ordinary vendor and offline proxy hashes, existing handlers/tests/registry. Combine the retained final flake package/default and confctl-go shells, explicit service-ruby, offline hook descriptor, scheduled-workflow fix and owning README/AGENTS/operations caller guidance. | One complete functional adoption. Existing site pure/protocol tests, declared caller compile/vet/format, package/registry/shell/alert/offline T3 and disposable installed pair acceptance belong to this final source. No intermediate opt-in prose or b8 SDK update stream. |

`extensions/default.nix` already accepts `pkgs`/`configSrc` and exposes the
package, registry, moduleSource and goModuleProxy; `flake.nix` composes them.
These existing interfaces need no temporary compatibility layer or a third
site-preview commit. The final functional commit introduces its required SDK
dependency atomically. Direct Nix core input and Go SDK are distinct consumer
bindings to the same final source; each appears once at its final identity.
Final hashes follow those consumers, with discoveries/fixes folded into their
owning commit. Preserve C-F1 service-Ruby workflow/caller behavior and existing
action refs. Do not dispatch a workflow or switch an operator environment at
the intermediate input-only checkpoint.

Root may use one ordinary interactive rebase in the already registered NEW
worktree: choose the later fetched default base, omit inherited537701, combine
bea717d2/375 functional material with the final SDK changes, and place the normal
generated final lock update first. Preserve the old branch/ref/worktree; do not
rewrite it, replay intermediate pins into the final series, create a history
framework or add split-only worktrees. Resolve actual conflicts in the new
branch with their owners. This is a plan for root's later action, not an action
performed or an instruction to modify the frozen accepted pair now.

The last inspected default is130c; no fetch occurred for this decision. If it
advances, root fetches/rebases only the new branch and records the actual selected
caller Nixpkgs/compiler/tools instead of reusing old caller receipts as proof.
Preserve current-default fleet/channel changes. The final direct pin is generated
with normal confctl commands, using the real final published head; do not copy
an old complete lockfile over the new base. Channel-owned inputs remain under
normal channel commands, with no channel update selected here. Compare the final
lock against that chosen base: only confctl and its necessary transitives may
change for this adoption; other nodes, follows relationships and channel roles
remain unchanged except for separately identified upstream base changes. No hand
lock edits, guessed SDK version, local replace or stale vendor/proxy hash.

For whole-branch review, root supplies the exact base-to-final two-commit series,
final diff, a mapping from the old three commits to retained functional content,
and the permitted delta from375 plus any actual upstream conflict resolutions.
The inventory names one final direct-core stream and one final SDK/module/hash
stream, proves old375/0c/719 retention, and states NO MIGRATIONS. Earlier375
acceptance remains scoped there; refreshed caller, final SDK/proxy and installed
pair evidence must bind the new final source. Reconsider append only if concrete
release/supported-consumer/state evidence later establishes a need for an
intermediate ancestry boundary; publication or development tests alone do not.
Root accepted this refinement and owns its later execution. Go1.26 minimum,
generated schema and merge-approval boundaries are unchanged. The core ancestry
plan is separately superseded below; no default integration is selected.

## Final core history: three coherent capability commits

**Superseded ancestry plan, retained as checkpoint history.** The three actual
commits after b8 reached406, but kept implementations introduced earlier and
then removed: private Unicode layout at81b067fd and runtime descriptor/auth
interpretation at50e02939. No supported-consumer, release or state boundary has
been established that requires them in the NEW branch. Published/testing refs
preserve the accepted old pair without requiring that ancestry. The records of
the three authored capabilities and their actual quick checks remain valid for
their original revisions; they are not the selected final history.

The [complete old21-to-final18 owner map](dependency-core-history-owner-map.md)
now governs root's later ordinary interactive rebase in the existing
`confctl-dependencies-assembly` worktree. Preserve all18 operational capabilities,
folding final implementations into their earliest semantic owners: root Go1.26
at2; term/sys and borrowed FD at3; typed SSH at4; ANSI/typed Basic at5; generated
provider/client and protected prompts at6; checked warnings/errors at7; public
fixtures at8; full public cancellation transition at12. Introduce Go docgen
vendor/notices at14, helper filters at15, checker filters at16 and normal
package/root proxy/CI composition at17. No future module prelude or repair tail.

Immutable406 review is complete: Important D-F1/D-H1 only, no Blocking or
Advisory findings. Lead accepted the map and ordinary-amended the narrow
challenge-cancel fixture and prototype dependency/notice corrections into
`57363fdf330f5c36bc7ff5840cb785ac6e7bea2c`, tree
`1fd180639a588d07a56019748f59ec2173f0e145`. The
[corrected reference](evidence/dependency-implementation-root-v1/core-remediated-reference.json)
binds exactly those two changed paths versus406. D-F1's owning test passed
0/9.412s with lead step9 closure. Prototype root evaluation passed0/4.709s and
rendered Bash syntax0/0.012s; owner sandbox eval1 remains retained. Its actual
dependency notices use the existing docroot's `dependencies/`, with flat source
notices, as accepted by lead. Entry points, fixture substitutions, CGO and
wrappers are unchanged. No product build or affected producer review is inferred.
Root now owns ordinary rebase execution under the accepted18-owner map; D-H1,
complete rewritten-history assessment and long acceptance remain outstanding.

Root owns stage/commit/rebase; imp0 owns terminal/layout hunks, imp3 provider and
core fixture transitions, imp4 module/Nix/licenses. Preserve the full authored
WIP in `confctl-dependencies`, accepted b8/config375 and old0c/719 refs/worktrees.
No further worktree or reconstruction framework is needed. Exact corrected
final tree/diff and nonempty `extension/` SDK binding precede reuse of unchanged
source analysis; independent assessment of the complete rewritten history is
required before long acceptance. NO MIGRATIONS; no merge or deployment follows.

### Completed layout and terminal checkpoints (2026-10-16)

The registered assembly branch completed its clean terminal checkpoint at
`e02b86fabb0d3caa6a845e18bdf6760c17eb2ffd`, tree
`83f7256107d2d700a0859efc917b0dd9a88cdcf2`. Its sole parent is layout commit
`cac5b7396f6608218ef7f2dc2a4579bea1153260`, tree
`e5153eb6611b6f089fe7793c664643b2dd577712`, whose sole parent is unchanged b8.
Both are ordinary commits with their required module/Nix/notices composition;
neither contains a future API fixture, client dependency or fake-hash marker.

| Completed checkpoint | Actual bounded results, all native exit 0 |
| --- | --- |
| [Layout: 32 paths](evidence/dependency-implementation-root-v1/layout-final.json) | UI 1.374s; compile 11.824s; vet 2.074s. [Quick summary](evidence/dependency-implementation-root-v1/layout-quicks-summary.json). Commit/hooks 2.001s, retaining actual TextWidth warnings. |
| [Terminals: 17 paths](evidence/dependency-implementation-root-v1/terminal-final.json) | UI 0.760s; core scripted 9.396s; compile 5.535s; vet 1.835s. [Quick summary](evidence/dependency-implementation-root-v1/terminals-quicks-summary.json). Commit/hooks 1.571s, no hook warnings. |

Corrected dependency-only ordinary/proxy/docgen outputs passed for
[layout](evidence/dependency-implementation-root-v1/layout-dependencies-corrected-v1-summary.json)
(8.355s total reported by root) and
[terminals](evidence/dependency-implementation-root-v1/terminal-dependencies-corrected-v1-summary.json)
(13.916s total). The independent ordinary/proxy hashes are bound in the
[layout receipt](evidence/dependency-implementation-root-v1/layout-discovered-hash-binding.json)
and [terminal receipt](evidence/dependency-implementation-root-v1/terminal-discovered-hash-binding.json).
The distinct hashes reflect the two complete capability graphs, not dependency
version churn. Their intentional fakeHash discoveries remain native exit 1.
The [layout packaging handoff](evidence/dependency-layout-packaging-implementer4-v1/handoff.md)
and [terminal packaging handoff](evidence/dependency-terminal-packaging-implementer4-v1/handoff.md)
retain the author's earlier module/license/filter quicks and preparation status;
the later root commit receipts establish completion, not a rewritten handoff.

The [author equality receipt](evidence/dependency-implementation-root-v1/terminal-author-equality.json)
matches all 20 frozen imp0 paths to committed blobs/deletions, including the
terminal-only prompt blob `46cea37a5eed8aa1969c8fa53f63b251c7c56bf1` and deferred
comparison test. Original full WIP and accepted user-testing worktrees remain
untouched. These results establish no product package, native/PTY, full-root
test, race or installed acceptance.

The first layout materialization contained 14 source/test/prose paths. Imp4
found that `internal/core/comparison_delivery_linux_test.go` brought in x/sys;
the complete authored delta is only its terminal import/type adaptation. Root
restored that path's exact b8 blob for checkpoint 1 and deferred its immutable
author blob to checkpoint 2. The additive
[deferral record](evidence/dependency-implementation-root-v1/layout-terminal-test-deferral.json)
binds checkpoint 1 blob `fb6690d7671fed566df29a0ba1fa900091909036` and deferred
blob `b96a8ab988e96bcecc95eab94fc09fd3e033bb99`, with no author-source change.
That correction left 13 source/prose paths, later combined with 19 ANSI-only
packaging paths in the completed 32-path layout commit; it introduced no
terminal/API behavior. Preserve the initial
`layout-materialization.json` receipt and the actual first ordinary offline
tidy failure caused by the future terminal import. The deferral itself was not
a successful tidy or package check; later completed checks above have their own
receipts. Root's trailing-dot argparse exit 2 also remains separate: no build
ran and raw streams were not retained. None of these failures is relabelled.

### Generator correction and regenerated-client drift (2026-10-16)

The review of generator `5ed0022adaced5bfc3c619f977755e4d22077a8b` is complete:
all four lanes/High, **Important G-F1 only**. The original pre-inspection access
blocker remains a failed attempt; the later verified read-only turn supplied
the actual review. Root accepted the requested body-owner correction and
16 redirect cases, ordinarily folded into
`3883cd825b770722117e7ae9557856b2b215dbb7`, tree
`be26361f0f009d30cdbe92014566fdaa52a423f9`, sole parent
`06865bb847a564fe20e59ea6d72856c2f01a82e3`. The
[amend/disposition receipt](evidence/dependency-implementation-root-v1/generator-gf1-amend.json)
records direct step9 closure, not a confirmation review rerun or NO FINDINGS
relabeling. Quicks/ordinary hooks passed; root's
[generated integration](evidence/dependency-implementation-root-v1/generator-integration.json)
passed 10 examples, native0 (38.425s total reported by lead). Exact declared
tools were restored/rooted after GC without version changes, as recorded in the
[environment receipt](evidence/dependency-implementation-root-v1/generator-environment-restoration-v1.json).

Root generated captured v7.0 schema
`0eff1941670f0a7b344e6c9c8fb67c936c2bcf8f3ce19e1cfcfd1ce880d93fb8` with 3883:
generation native0/8.103s, then an overstrict module-byte guard failed1 before
copy. The generator emits only the module path; root retained the repository's
existing Go1.16 directive and adopted that same output without a rerun. The
[failure](evidence/dependency-implementation-root-v1/regeneration-module-guard-v1-failure.json)
and [adoption](evidence/dependency-implementation-root-v1/regeneration-adoption.json)
remain separate. All 682 emitted Go files were copied byte-exact; 50 obsolete
files were removed. At that generation checkpoint, client HEAD was baseline
`1d9240f3d27b5831baf3694baab5fe06294875d8`, with generated changes and root-owned
README prose uncommitted/unpublished. The licensed commit below supersedes that
status without changing the emitted files or rewriting the earlier receipts.

The bounded [drift investigation](evidence/dependency-client-drift-architect0-v1/README.md)
and complete [inventory](evidence/dependency-client-drift-architect0-v1/inventory.json)
separate captured-schema changes, inherited generator changes and the approved
context/raw unit. Of 648 old Go files, 84 are added, 50 removed, 476 modified and
122 unchanged, yielding 682. The 50 deleted outputs are absent from this schema
and disconnected from surviving baseline wrappers; baseline already lacks
AuthToken/SessionToken/VpsConfig top-level fields. They are stale outputs, not
evidence of a v7 downgrade. Their exported constructors/types can still have
external users, so deletion is a source compatibility change.

There are also reachable schema removals: NewsLog input Message becomes localized
fields; Node.Update loses Cpus/TotalMemory/TotalSwap; SecurityAdvisory.NodeStatus
replaces Note and flattened output node fields. Inherited generator drift adds
localization and a variadic NewValidationError constructor with internal language
association; schema changes the OAuth revoke endpoint while existing origin
enforcement remains. These belong in the actual client review and public update
notes. Keep the exact emitted schema set, preserve older pinned consumers and
add no hand-restored outputs, shims or generic interpreter. Do not market this
as a generally source-compatible or context-only client update.

Imp3's authored finite token request/TOTP/reset, Vps.Show, lazy
Node/Location/Environment.Show and unfiltered Network.Index calls fit the actual
generated surface by source inspection. The known auth/expiry, raw consumed
data and partial-file contracts remain unchanged. The later lead checkpoint
reports client compile/vet/format/whitespace passing and imp3's
`actual-generated-static-v1` finding no required change to its frozen 14 paths.
Root also reports generator CI run38818584734 successful at3883, plus passing
i18n/RuboCop. No adapter redesign follows. Actual-client owning behavior tests
remain pending; neither compilation nor this investigation establishes runtime
or live-auth compatibility or substitutes for committed-client review.

### Licensed client306 reviewed, published and publicly resolved

The user explicitly replied **"yes, continue"** to the exact proposed MIT
LICENSE covering generated code. The
[grant receipt](evidence/dependency-implementation-root-v1/client-license-grant.json)
records that approval. Root added the exact approved proposal and committed
`6c3b341d4dad728c65ca0bc3eaa87d1152e40f1c`, tree
`9ce4dfd7601449b500459443fa1e5d0260e9b434`, sole parent
`1d9240f3d27b5831baf3694baab5fe06294875d8`. The complete change is 612 paths,
44,361 insertions and 18,118 deletions. All 682 emitted Go hashes still match
the source that passed client compile/vet/format/whitespace; only final prose
and license followed those quicks. The committed README includes the named
schema removals, orphan-output limits and inherited helper compatibility guidance.

The ordinary commit exited 0; the repository declares no hook framework and had
no actual hook executables, so no hook execution is claimed. The additive
[commit binding](evidence/dependency-implementation-root-v1/client-commit-binding.json)
separates numeric exit status from clean worktree status. Original
`client-commit.json` retains its evidence-only key collision; the correction
did not replay the commit or change source.

Retained reviewer0's original final whole-client all-four/High review is
**complete at client6c**, turn
`01a14389-574e-7e41-8603-80e994054d1e`, against the complete
[client review packet](dependency-client-review-packet.md). It found no Blocking,
Important C-F2/C-F1 and Advisory C-A1/C-A2. Root selected fixing all four; the
[exact disposition](dependency-client-review-disposition.md) preserves their
scope. This is not NO FINDINGS or client acceptance. The earlier drift report
remains a pre-grant source investigation, not the independent review.

| Finding | Selected remedy and current boundary |
| --- | --- |
| Important C-F2: new write fields change all-fields requests | Final client306 README preserves selection behavior and explicitly warns that Vps.Replace direct-struct/all-fields inputs send new PreserveBackups/PreserveBackupHistory=false instead of omitting them for captured true defaults; Network.Update similarly sends new Enabled=false. Use selected setters or deliberately set the flags, and audit other added write fields. The requested documentation remedy is accepted in final306; compilation alone does not establish safe request behavior. No default-value framework or live effect is inferred. |
| Important C-F1: required Custom inputs omitted | The bounded generator capability below passed final review/integration and is included in regenerated client306. The final affected client review accepts the remedy. CallRaw alone does not repair request fields. |
| Advisory C-A1: locale sidecar lifetime | The exact requested runtime.KeepAlive(e) after sync.Map.Load is included in the generator and regenerated client306. Original step9 inspection and final affected client acceptance remain distinct records. |
| Advisory C-A2: one-request wording | Final client306 README promises one dispatch through the configured HTTP client and no generator retry loop. Redirects/transports can cause additional requests; strict no-replay/redirect requirements belong to the caller's configuration. Final review accepts the prose remedy. |

The original report and its findings remain bound to6c. Final regenerated client
`30686062fc4ae013dc93b8ec6cc1562ee6c368ac`, tree
`dbab8d656cc0d150d5a863e73e857126143aa339`, is one coherent sole-parent capability
over `1d9240f3d27b5831baf3694baab5fe06294875d8`. Its
[final affected and whole-history review](evidence/dependency-custom-root-v1/client-final-review-disposition.json)
completed all four lanes/High with **NO FINDINGS**, reviewer0 turn
`01a143b0-2e07-76c3-854e-b650a8c6f693`. It accepts all four remedies and the exact
final source/history, with no obsolete/repeated stream and NO MIGRATIONS. This
does not relabel the original6c report or certify consumer runtime.

Ordinary feature [publication/readback](evidence/dependency-custom-root-v1/client-publication.json)
passed 0/3.443s at exact306, leaving the default branch unchanged. Public Go
proxy/sumdb [resolution and download](evidence/dependency-custom-root-v1/public-client-module.json)
establish the actual module:

- Version: `v0.0.0-20261016074816-30686062fc4a`.
- Sum: `h1:D8FR4TEIwTCeFVL48qrPQeUhXs6DytWxQ6BZE7CGJzI=`.
- GoModSum: `h1:n7aZvL8Z1XGeKF6lDkdmsfGdBOh8SiKxl07FXjpGygw=`.

All 682 public emitted hashes match the reviewed/tested source, and the approved
MIT license matches the grant. There is no licensing question. The public
module still declares Go1.16; this is not evidence of a native Go1.16 compiler
test and does not lower confctl/SDK's approved Go1.26.0 minimum.

At the earlier public-client handoff, core assembly HEAD remained e02b86fa and
root had materialized the exact
14 frozen imp3 blobs as an uncommitted API candidate. The
[materialization receipt](evidence/dependency-implementation-root-v1/api-materialization.json)
records source-only preparation: no new manifest/client pin or replace, no API
checks and no third commit. The later lead handoff records 15 staged
API/workflow paths after imp4's two-line workflow adjustment; its static check
passed 0/0.258s and preserves existing owners. That is not API runtime acceptance.
That preparation was subsequently committed as406 with the actual public client.
Its immutable review completed with Important D-F1/D-H1 only. The two selected
source corrections are now in the exact573 preservation reference above; D-F1
has focused step9 closure. Consolidation under the lead-accepted map and final
rewritten-history/affected-producer review remain pending. No long consumer
acceptance is inferred.
Original full WIP, accepted b8/config375 and retained testing worktrees remain
unchanged. Root owns review disposition, publication,
public version resolution, API packaging/checks, the remaining core checkpoint,
whole-branch review, longer acceptance, configuration follow-up, state and portal.

### Bounded Custom request inputs: generator capability

The completed client6c review identified required Custom inputs missing from
generated actions. The accepted design is committed and reviewed at generator159,
passed the whole generator suite and is included in published client306. This
record is not another review; original6c evidence stays unchanged. The remedy is
**opaque JSON for ordinary Custom request-body inputs**, generated through the existing input
selection and body owner. Do not introduce a runtime description/validator
interpreter, change authentication or extend typed output decoding.

The same captured v7.0 schema `0eff1941…` contains seven ordinary Custom inputs:

| Action | Input | Method; namespace | Required |
| --- | --- | --- | --- |
| IpReleaseCampaign.Create | addresses | POST; ip_release_campaign | yes |
| IpReleaseCampaign.Exempt | addresses | POST; ip_release_campaign | yes |
| IpReleaseRequest.Keep | addresses | POST; ip_release_request | yes |
| WebuiUserSetting.Set | value | PUT; webui_user_setting | yes |
| SystemConfig.Update | value | PUT; system_config | no |
| Webauthn.Authentication.Finish | public_key_credential | POST; authentication | yes |
| Webauthn.Registration.Finish | public_key_credential | POST; registration | yes |

All seven are nonnullable in the captured schema. The remaining 487 Custom
input occurrences are global metadata `includes`, already specialized as
string. There is no ordinary Custom GET input in this schema. The finite
generator rule covers all seven; do not hard-code four action names or leave
the older three omissions hidden. This adds a request representation, not a
WebAuthn flow to confctl. Its existing eight generated gen-data actions do not
use these fields.

Source cause: `clients/go/lib/haveapi/go_client/parameters/typed.rb` excludes
Custom, `global_meta_includes.rb` handles only metadata includes, and unmatched
parameters return nil from `parameter.rb`; `input_output.rb` then compacts them
away. `CallRaw` changes response handling only, so it cannot restore the missing
request field. In `template/action.go.erb`, `makeInputParams` already puts
selected values into the action namespace; `template/request.go.erb` calls
`json.Marshal` on that body before dispatch. Reuse those owners.

**API and serialization contract.** Generate a `json.RawMessage` field and
ordinary fluent setter, for example
`SetAddresses(value json.RawMessage) *ActionIpReleaseCampaignCreateInput` and
`SetValue(value json.RawMessage) *ActionWebuiUserSettingSetInput`. Callers may
pass `json.RawMessage("[1,2]")` or marshal an application value themselves.
No new exported wrapper type, arbitrary `interface{}` setter, runtime schema
registry or alternate request method is needed. Preserve Go1.16-compatible
syntax and the dependency-free generated module.

- Preserve the existing selection rule exactly: nil invocation Input supplies
  no action fields; nonnil Input with a nil selection map selects every field.
  Setters select their field; `SelectParameters`/`UnselectParameters` retain
  their current behavior. An explicitly nonnil empty selection map selects
  nothing. A raw field omitted by that selection is neither sent nor validated.
  Adding a Custom field means select-all inputs now include it; document that
  an unset raw field in such an input sends null, rather than silently changing
  the default selection rule for all generated types.
- Preserve standard `json.RawMessage` semantics: a selected nil value or valid
  JSON `null` emits null; a nonnil empty slice, malformed JSON or multiple JSON
  values returns the existing marshal error before authentication/HTTP dispatch.
  Valid objects, arrays, strings, numbers and booleans are embedded as JSON,
  never base64 or double-encoded strings. Numbers do not pass through float64.
  Stdlib JSON may compact whitespace and escape strings; input byte-for-byte
  preservation is not promised. The raw response contract remains unchanged.
- Generate `SetXNil(bool)` only when the schema marks that Custom input nullable,
  using the current nil-override map and setter-reset behavior. It is absent for
  these seven nonnullable inputs. Opaque `null` is still representable; required,
  nullable, shape and application validators remain the server's decision,
  consistent with keeping this a serialization capability. Do not implement
  those validators locally or coerce null into omission/zero. Caller-owned raw
  slices must remain stable through the call; no new copying/concurrency promise.
- All three call modes use the same existing body owner. Keep the specialized
  `SetIncludes(string)` for metadata, including its GET query format, and every
  standard typed conversion/validation/namespace unchanged. A Custom input
  handler must match only ordinary `:io`/`:input`, independent of registration
  order; it must never intercept metadata includes or output parameters.

**Query/output boundary.** For an ordinary Custom input on GET, fail generation
with an action/parameter-specific unsupported-query diagnostic before emitting
files. Parameter resolution already runs during ApiVersion construction before
`Generator#generate`; this needs no new generation transaction. Do not invent
JSON-in-a-query or recursive Rack encoding, silently drop the parameter, or
emit a nonexistent conversion helper. Non-GET uses the existing JSON-body
dispatch rule. Global metadata other than the existing includes specialization
and all Custom output/association-metadata decoding remain unchanged. The schema
also has Custom output values, including WebuiUserSetting value, SystemConfig
value and WebAuthn options: typed calls still omit those unsupported output
fields. CallRaw exposes the complete response for a caller to decode. Adding an
input must not be presented as complete typed support for these actions.

**Implementation ownership and finite acceptance.** The committed four-path
capability adds `clients/go/lib/haveapi/go_client/parameters/custom_input.rb`,
the conditional encoding/json import in `clients/go/template/action.go.erb`, and
updates `clients/go/spec/integration/generator_spec.rb` plus `clients/go/README.md`.
Existing setters/maps/marshaling remain the owners; no request/auth/i18n/runtime
framework or model predicate was added. No generated client hand edits. The
owning acceptance contract, now exercised by the generator suite and exact
regeneration/review recorded below, covers:

1. Generated POST/PUT raw fields and setters compile; all Call/CallContext/CallRaw
   modes send the same selected namespaced JSON with an existing typed sibling
   and specialized Custom metadata includes. Cover objects, arrays, a string,
   boolean and a number beyond float64's exact integer range.
2. Nil Input, select-all, setter selection, explicit empty selection and
   unselection; selected nil/literal null, nullable SetXNil true/false followed
   by SetX, and nonnullable fields without a nil helper. A malformed unselected
   field has no effect. Assert exact presence/absence/null, not only HTTP success.
3. Selected empty/malformed/trailing JSON fails before transport and its auth
   hook; valid input makes one configured client dispatch. Keep existing cancellation/body-close/
   rejected-redirect cases effective through the shared request owner.
4. A synthetic ordinary Custom GET schema fails during construction with the
   identified parameter. A normal GET with Custom metadata includes continues
   to generate/compile and use its existing query encoding. Custom output does
   not gain a typed field; raw output remains available.
5. Regenerate the same captured v7.0 schema. Inspect all seven resulting request
   fields and body namespaces; expect seven action-file changes plus the
   separately corrected types.go locale-lifetime line. Compile/vet/format the exact
   output and retain the full generated manifest. Do not execute IP-release,
   settings, WebAuthn or any live API mutations.

The whole existing generator integration spec at159 passed 11 examples with
zero failures, including the expanded context/raw example and separate Custom
GET-refusal example. Its own result is recorded below; the older3883 ten-example
pass remains separately scoped. These provider tests and regenerated client
checks are not confctl consumer or live API acceptance.

**Committed history and review.** The coherent Custom capability is now
`b9bccbe47c9df901c3146a153926e14cc8f6ee07`, tree
`9a931b7684eda40d2afb2a45fa9c92b62b576c34`, sole parent reviewed/published3883:
four paths, 266 insertions, implementation/tests/owning README together. The
[author handoff](evidence/dependency-custom-input-implementer2-v1/completion.md)
records final static quicks passing; ordinary
[commit/hooks](evidence/dependency-custom-root-v1/generator-custom-commit-v2.json)
passed 0/6.956s with actual TextWidth warnings on body lines 5/7/8 and existing
extensions advisories. The
[first commit attempt](evidence/dependency-custom-root-v1/generator-custom-commit.json)
failed128 before hooks because root imported Nix's placeholder home and hid Git
identity. Selective declared exports corrected that environment without source
or Git configuration changes; both receipts retain their actual outcomes.

C-A1 was then separately committed as
`159631d3ce7f6804222754a3c27510d360c7bd18`, tree
`f711083883735775773d3a0b8673c74fd78fef97`: one insertion,
`runtime.KeepAlive(e)` immediately after the sidecar Load in
`clients/go/template/types.go.erb`; all other 501 paths remain unchanged.
The [locale handoff](evidence/dependency-locale-lifetime-implementer2-v1/completion.md)
records static quicks passing, and the ordinary
[commit/hooks](evidence/dependency-custom-root-v1/generator-locale-commit.json)
passed 0/3.421s. Root inspected the exact requested remedy under step9; no
confirmation-only review rerun or generated-client correction is claimed.

The complete068..159 series is three ordinary commits, seven paths and
884 insertions/62 deletions, bound by the
[final generator inventory](evidence/dependency-custom-root-v1/generator-review-binding.json).
Reviewer0's fresh all-four/High review of the new Custom contract and complete
three-commit history completed with **NO FINDINGS**, turn
`01a143a2-6151-7013-84a6-22957a10701c`, under the
[review packet](dependency-custom-generator-review-packet.md) and
[final disposition](evidence/dependency-custom-root-v1/generator-review-disposition.json).
It accepts all three ordinary capabilities, with no obsolete/repeated stream or
further consolidation and NO MIGRATIONS. Unchanged3883 retains its original
review and scoped results; the159 review did not by itself close the6c findings.

The whole [generator integration suite](evidence/dependency-custom-root-v1/generator-integration.json)
then passed 11/0, native0/21.177s. Existing RSpec captures child Go streams
internally; no separate success streams are reconstructed. Lead reports exact159
CI all successful. Ordinary feature
[publication/readback](evidence/dependency-custom-root-v1/generator-publication.json)
passed 0/2.933s at159, leaving the default branch unchanged. Actual final306
regeneration, affected review and public module binding are recorded above.

The public RawMessage input API is a distinct addition to context/raw response
support, not a correction to G-F1; preserve3883, which remains the exact generator
for the retained client6c evidence. The separate locale commit fixes an inherited lifetime
defect without changing the public struct/sidecar design. This adds no
dependency/version-update stream. Keep the completed client review and full
report bound to6c. Final generator output/prose was folded into the single
owning client306 commit over1d9240, retaining the MIT grant and prior receipts;
its fresh affected/whole-history review and publication are complete. No
intermediate public client or core pin was needed. Core406 adopts this one
actual reviewed public version, to be folded into the original provider owner6
under the history correction. No state/server migration
or default integration follows.

After each exact checkpoint's bounded quick checks and ordinary hooks, root
records the actual commit and result. Routine fixes fold into the owning unit;
earlier authored-tree results are reused only for their demonstrated scope.
After all intended changes and consolidation are committed, supply the complete
cc40679-to-final series/diff, old21 owner mapping, distinct-stream rationale and
corrected final-tree equality to the independent whole-history reviewer before
long native/PTY/package/installed acceptance. Review must assess coherence,
obsolete/redundant streams and NO MIGRATIONS; prior b8 and immutable406 source
reviews retain their exact scopes. Actual
Nix materialization or checks of uncertain duration follow the existing watcher
policy. One final configuration pin/SDK/vendor/proxy adoption follows reviewed
core publication. This section authorizes no architect source/index/ref action.

## vpsAdmin client: approved generated-schema adoption

Read imp2's [complete fit assessment](evidence/dependency-library-assessment-v1/vpsadmin-client-fit.md).
Its inventory is useful; its proposed general description/auth interpreter in
HaveAPI is **not selected**. Moving roughly 1.5k lines upstream would enlarge the
project and would not establish useful simplification. Implement generated v7.0
actions, a small application-owned auth/projection adapter, and the accepted
context/raw request primitives upstream. The user approved this supported-schema
boundary in place of arbitrary runtime description/auth/validator interpretation.
Keep the functional contracts below; terminal/layout work remains independent.

The inspected public candidate is
`github.com/vpsfreecz/vpsadmin-go-client v0.0.0-20260604065514-1d9240f3d27b`:
Go1.16 directive, no external modules, maintained organization-owned generator
output, but **no identified license grant at that revision**. Imp2 inspected the
complete tree, not just GitHub's null license field. The required explicit grant
covering generated code is now approved and committed in client6c3b341d;
HaveAPI's MIT gemspec alone was not that grant. This old pin is assessment
evidence, not the implementation target: the actual licensed, reviewed public
client306 version is bound above.
No additional module or removal total is included in the eight-module/1.9k-line
terminal estimate above.

The source basis is concrete but is not an observation of the deployed API:

- Pinned client `client/auth_token.go` and generated request/TOTP/reset-password
  actions provide credential login, TOTP code and password-reset fields. The
  convenience helper defaults to renewable_auto/300, discards valid_to and
  lacks context; use lower-level generated actions instead.
- Locally retained vpsAdmin `b4ef8535a629ee8c9cd753afecdb05e0895d0eea`,
  `api/lib/vpsadmin/api/authentication/token_config.rb`, has exactly the
  configured extra actions `totp` and `reset_password`. TOTP also accepts the
  server's recovery-code flow through the same code field, and can lead to
  password reset. Reset requires two protected passwords and is a real account
  mutation. Do not treat it as an optional display feature. This local source
  revision is not claimed to be the live server's revision.
- HaveAPI `06865bb847a564fe20e59ea6d72856c2f01a82e3`,
  `servers/ruby/lib/haveapi/authentication/token/config.rb`, supplies the
  X-HaveAPI-Auth-Token default and default scope=all. Generated selected-field
  setters can omit scope; sending the convenience helper's empty scope is a
  meaningful difference.
- The retained server's `resources/{vps,node,location,environment,network}.rb`
  and client actions cover the consumed chain and network fields. Network Index
  orders by id and paginates on the server; keep the existing single unfiltered
  response behavior. Do not silently add a pagination loop. Generated scalar
  fields alone do not prove non-null values, resolved association metadata or
  lossless decoding of every supported input.

### Smallest useful implementation boundary

Use generated `AuthTokenResourceToken` request/TOTP/reset-password invocations,
`Vps.Show` with `node__location__environment`, and `Network.Index` with no input
filters. Node/Location/Environment Show are used only for an actually unresolved
consumed association. Keep the existing `gendata.Source`, projection, file writer
and core prompt binding. A wrapper which merely imports client types while
retaining the full local description interpreter is not the target.

At the assessed pin, `Call()` cannot cancel an in-flight request and eagerly
decodes unrelated typed output. The accepted generator contract replaces the
earlier CallInto proposal:

```go
type RawResponse struct {
    StatusCode int
    Body       json.RawMessage
}

// Example for an action whose existing response is ActionVpsShowResponse:
CallContext(ctx context.Context) (*ActionVpsShowResponse, error)
CallRaw(ctx context.Context) (*RawResponse, error)
```

Each action uses its own existing typed response. Existing `Call()` delegates
with `context.Background()`; matching no-input action convenience methods gain
`CallContext` and `CallRaw` as well. One owner performs validation, parameter/
namespace serialization and HTTP dispatch for all three paths. Raw mode returns
the status and untouched body without typed output decoding, JSON normalization
or HTTP/API status classification. The caller classifies HTTP status, envelope
failure and consumed JSON. Validation, transport, cancellation and body-read
failures remain errors; a complete non-2xx or malformed JSON body is available
to the raw caller. Typed APIs retain their existing status semantics and return
safe errors for malformed envelopes instead of dereferencing nil fields.

The context covers request dispatch and response-body reading. Close bodies
owned by the helper exactly once; on Do error retain net/http's ownership,
including rejected redirects. Add no retry. Generated syntax remains Go1.16
compatible: no `any` alias or generics are needed. Implement in HaveAPI's
`clients/go/template/{request,client,action,response,types}.go.erb` as applicable,
with its generator tests; regenerate `vpsadmin-go-client` through that generator,
never patch `client/` manually. There is no general OPTIONS/validator/regex/auth
framework in this unit. Retain the supported v7.0 schema input identity/digest,
generator revision and output drift review with the generated update.

Confctl supplies its invocation context/60-second budget and configured HTTP
client, preserving TLS verification, same-origin credentials, redirect refusal,
no retry/replay and safe errors. Authentication actions bypass installed-token
attachment and the expiry hook, so reauthentication cannot recurse. Do not
simulate cancellation by a goroutine that abandons `Call()`, mutate a shared
client's global context, or replace a
request context in a transport and lose the HTTP client's deadline. A finite
local adapter reads only consumed raw members and the known association chain;
it does not interpret server-supplied arbitrary methods, parameter types or
validators. No code-removal estimate is promised before that adapter is sketched.

### Compatibility decisions and release evidence

| Preserve as product behavior | Approved generated-client boundary |
| --- | --- |
| Prompt username/password before authentication; protected credentials/reset fields, known TOTP/recovery-code and reset-password sequences; cancellation and secret-safe failures | Keep the existing single prompt owner and credential trimming. Iterate the known actions, including a returned subsequent known step. No failed-auth reprompt, new OAuth/browser flow, credential store or background refresh. |
| Fixed 60-second token request, returned expiry, one non-reentrant credential reauthentication before a pending request, no response-triggered replay | Retain local expiry scheduling. Absent expiry, equality with now and already-expired replacement keep their existing rules. Do not use the convenience defaults or add automatic revoke/renew. |
| Generated Nix values and missing/null/exact-number semantics; ordered per-machine requests, duplicate FQDN last-wins, one network response and IPv4/IPv6 grouping | Use raw consumed fields where generated int64/string zero values would change output. Keep the pure projection; do not route it through typed reserialization. Unused fields should not make a valid consumed row fail eagerly. |
| Includes/resolved/unresolved association behavior and partial file effects | Keep finite metadata-aware resolution at the reached getter; no eager extra lookups/cross-row cache. Complete the containers file before network work; later failure retains it. Preserve fixed .new, open/render/close/rename and residue behavior. |
| Safe refusal of malformed/auth-error responses and unsupported server features | Error wording and generic descriptor-internal failure order need not mimic Ruby. A nil field must never become a successful zero value; no panic, secret disclosure, credential misrouting or additional mutation is acceptable. |

The **approved narrowing** replaces arbitrary described auth/actions/validators
with generated vpsAdmin v7.0. Remove unauthenticated/authenticated OPTIONS
discovery, arbitrary dynamic header/routes and description major/minor warning
machinery; use generated routes and the supported token header. Retire the
generic Ruby coercion/regex/descriptor tests with this recorded scope change.
Unknown challenges fail clearly before another dispatch. Known credential,
TOTP/recovery-code, reset-password and expiry behavior remains required. This
is an explicit support boundary, not a claim of full Ruby framework parity.

The implementing owner records the schema and generator input and checks the
known action fields/protection, fixed-token expiry/scope omission, v7 routes and
consumed nullability/association metadata against it. Use the existing focused
fixtures and source contracts; no production credential or password-reset
operation and no new provenance research are prerequisites. Safe failure for
malformed envelopes/consumed values remains required. The schema binding and
disposable tests do not claim an observation of the deployed API.

Acceptance reuses gen-data's owning tests: credentials/TOTP/reset chains,
expiry, cancellation while waiting for headers/body, no replay after HTTP/API
failure, redaction, nullable/exact consumed fields, resolved/unresolved includes,
ordered requests and retained first-file effects. Replace generic-descriptor
fixtures under the approved boundary above. Ordinary generated client use needs
no new generic harness. Root releases terminal/layout units independently and
coordinates generator -> reviewed/published regenerated client -> actual public
module resolution -> core adapter. The explicit MIT grant is approved and the
licensed generated client306 is committed, finally reviewed and publicly
resolved after all four original findings were remedied. Generator159 review,
whole-suite integration, CI and publication are complete. Core API packaging,
consumer compile/behavior, final core review and downstream configuration/
installed acceptance remain outstanding. No consumer or live-auth compatibility
follows from the grant or provider evidence alone.

## Acceptance before release

HaveAPI's owning generator/template tests cover query and body actions,
selected/omitted fields, path/meta/namespace serialization, and matching
no-input convenience methods. Generate and compile representative clients:
old `Call()` still returns the same typed response/status semantics;
`CallContext` cancels before dispatch and during headers/body reads;
`CallRaw` preserves status and exact body for success, API failure, non-2xx and
malformed JSON. Assert one configured HTTP-client dispatch and no generator
retry loop (not a promise about transport/redirect request counts), body close
on helper-owned paths, safe typed malformed-envelope errors and
Go1.16-compatible generated syntax.
The regenerated v7.0 client must have no unexplained schema drift and must
carry the explicit generated-code license grant. Root's generator integration
result is scoped above; this drift investigation does not substitute for
committed-client review or consumer acceptance. Remaining checks stay with
their assigned owners.

Confctl's adapter owner retains `internal/gendata/{auth,vpsadmin,description,
bindings,warning}_test.go` behavior cases that exercise the supported contract,
replacing descriptor-only fixtures with generated/raw-response seams. Keep
projection/file tests and the existing public gen-data prompt/cancellation
tests. Unit ownership follows code responsibilities; the packaging owner alone
edits the shared manifests, sums and vendor/proxy bindings.

Quick checks in the declared Nix environment, after implementation:

1. Focused UI tests: ASCII/indentation/LF, combining accents, CJK, flags, ZWJ
   families, VS15/VS16, ANSI SGR/OSC, tiny/zero/huge widths and invalid UTF-8.
   Check data order and unsplit clusters; retire exact historical presentation
   predictions. Displaywidth has later untagged VS16 work: include those cases
   in the candidate assessment, without claiming an unexecuted parity result.
2. Scripted Basic/gen-data/inputWait/command-line tests retain buffered `y\nQ`,
   EOF/partial UTF-8, prompt permission/serialization, EINTR, failed setup,
   cancellation, descriptor replacement and restoration/cleanup errors.
   Cover TTY detection/size fallback and row-column order using existing seams.
3. Formatting, vet and ordinary hooks; confirm manifests/sums/licenses and
   dependency graph. A root manifest change must reach the existing T3 preflight
   with a declared proxy, including manifest-only edits and stale refusal.

Known quick checks stay inline; test commands that spawn real helpers or have
uncertain duration use a fresh policy watcher. After committed quick checks and
mandatory affected/whole-branch review, longer acceptance reuses existing owners:

- Actual disposable pipe/PTY tests in `comparison_delivery_linux_test.go`,
  `command_line_linux_test.go`, Basic/gen-data native suites and inherited SSH/
  pager suites: queued input, INT/TERM and Ctrl-C, exact restored terminal state,
  no borrowed-fd closure, one Wait and no post-return notifier/escalation.
  Keep SystemPager early-close/cancellation and Git/SSH group separation covered.
- Full Go/vet/race and normal package/docs/hooks checks on native x86 and ARM,
  using existing hosted policy; build four helpers and verify ordinary CLI
  closure remains Ruby/Bundler-free. No invented local ARM builder or host ops.
- Existing installed delivery route for the candidate normal package: ordinary
  SystemPager, public prompt cancellation and old/new state/helper/site pairs.
  Basic has its own actual source-binary PTY tests; the installed SystemPager
  cell is not evidence that Basic ran. Reuse the fixture, not a new harness.

If documentation/Nix packaging imports cause a failure, fix the owning ordinary
unit and rerun affected review/checks. Preserve historical failures honestly.
This is an approved implementation brief; no successful new runtime, physical
PXE, ARM VM, installed gen-data TLS or live remote-effect result is claimed.
