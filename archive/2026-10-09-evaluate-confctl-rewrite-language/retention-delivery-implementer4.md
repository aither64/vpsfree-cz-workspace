# Retention and GC delivery

Implementer4's isolated worktree is
`worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-retention-delivery`,
branch `2026-10-09-evaluate-confctl-rewrite-language-retention-delivery`.
The shared build dependency was fast-forwarded to
`576ed57732139be2fc7ee7b9e585831789c8a916` without conflicts or overwriting the
disjoint staged retention files. The accepted helper branch remains untouched.

The 14-file retention change is committed as
`065a8c3b5ef94d456bb0cec5cef478b49821a497`, sole parent
`576ed57732139be2fc7ee7b9e585831789c8a916`. The worktree is clean.
Lead completed the serialized normal signing/commit window at native receipt
`294e85`, status0. Pre-commit and commit-msg hooks passed without warnings.
Raw lead logs are `/tmp/confctl-retention-delivery-lead/normal-sign.{json,stdout,stderr}`
and `normal-commit.{json,stdout,stderr}`, with `final.head` in the same directory.
No check rerun or source change followed the commit.

## Scope and integration

The implementation follows the active `delivery-reset-design.md` retention/GC
brief. It imports RT1 `3d3a002` (four generation files) and private GC `c047020`
(six core files), then adds these four owning files:

- `internal/core/generation_mutation.go` and its test file.
- `internal/core/generation_gc_adapter.go` and its test file.

Only two imported test bindings changed: RT1's warning callback now returns an
error as required by the current reader; the GC numeric-admission test no longer
asserts that these commands must remain unavailable. Numeric/parser assertions
remain. No shared CLI, registry, status, generation listing, Writer, roots,
login or process implementation was edited.

Imp3 receives these exact methods, all returning `error`:

```go
func (e *Engine) RemoveGenerations(inv cli.Invocation, stdin, stdout, stderr *os.File) error
func (e *Engine) RotateGenerations(inv cli.Invocation, stdin, stdout, stderr *os.File) error
func (e *Engine) CollectGarbage(inv cli.Invocation, stdin, stdout, stderr *os.File) error
```

Public dispatch/availability and CLI log retention remain with imp3. Existing
`generationArgumentError` carries selection errors. No public command was enabled
by this isolated adapter change.

Local removal creates the existing Writer lazily and consumes the shared
`generationRootDir` callback at the remover's existing access points. Unified
removal is local then remote, recording a changed host only after both complete.
Rotation prepares all remote rows before local rows and confirms the complete
plan before any destruction. Current links, rejected records and completed
earlier effects remain unchanged on later failure.

Remote deletion uses existing carrier/SSH routing and literal nix-env or
carrier-env argv with the complete decimal ID. Post-GC retains the three caller
policies: removal can reach an empty GC set; rotation applies the literal
effective-machine buildGenerations OR global hostGenerations policy and calls
GC only for nonempty targets; standalone GC filters runnable noncarried machines
without an added managed filter. Carrier remapping/dedup retains inventory order.

GC copies `Root`, the task context, `Log` and `logOwner`, then invokes the shared
`processStreams(argv, nil, nil, feed)`. The existing capture owner keeps its sole
child/wait and checked logging. Raw stdout/stderr are not replayed. The retained
worker pool owns ordinary-failure drain and exceptional cancellation/join;
presentation uses small serialized text writes with `tty=false`.

## Quick checks

Declared tools come from tracking `delivery-tools.env`: Go1.26.5, gcc15.2.0 and
the declared Git/Nixfmt. GOCACHE is
`/tmp/confctl-retention-delivery-go1265-cache`.

| Command | Result / native receipt |
| --- | --- |
| `go test ./internal/core -run '^TestGeneration(Mutation\|GC)' -count=1` | Pass, 0.166s, e1e3b0 |
| `go test ./internal/core -run '^Test(Generation\|Build)' -count=1` | Pass, 2.123s, 1cb71c |
| `go test ./internal/generation -count=1` | Pass, 0.673s, e29db3 |
| `go test ./internal/build -count=1` | Pass, 0.111s, 3540fa package output |
| `go vet ./internal/core ./internal/generation ./internal/build` | Pass, de5bbb |
| `gofmt -l` on all 14 owning files | Pass, 77a52b |
| `git diff --cached --check` | Pass, 77a52b |

Tests use temporary records/roots, fake executables and scripted callbacks.
They exercise confirmation refusal, local-before-remote and later-record failure
residue, current-link preservation, remote-first rotation planning, exact policy
fallback, carrier dedup, different empty GC paths, literal remote argv/large IDs,
ordinary GC failure, checked raw logging, output-error cancellation and an owned
fake command joined after cancellation. No real GC root, profile, store cleanup,
SSH endpoint, activation or host mutation was used.

Earlier check failures remain actual failures: an imported void Warn callback
failed current-reader compilation; fixture flags after positional arguments
left confirmation enabled; a promoted bytes.Buffer.WriteString bypassed a test
barrier; and an assertion expected error identity where the existing reader
returns formatted context. They were corrected normally in owned test code.
The initial combined generation/build invocation returned native1 despite its
build package passing; the corrected generation and vet checks passed separately.

## Review and remaining work

Reviewer1 receives this committed retention unit against the build dependency;
build review0 is separately active. Lead owns review reconciliation, public import
and later installed/platform checks. There are no migration or dependency-pin changes
in the retention delta. Old generation/helper data and root namespaces remain
compatible; switching software does not restore deleted records or collected
closures. No long check or production operation has started.

No additional project documentation was useful before public wiring: the adapter
does not add flags, protocols or a new supported state format. Imp3/lead should
describe availability and the existing maximum/nonpositive-GC-worker semantics
through the normal command documentation when enabling the commands.

Session remains open.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
