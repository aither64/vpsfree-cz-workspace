# Ruby and Go codebase comparison

Compared original confctl `cc40679d267165aecfa569128438bb55fe910268` with final
Go `b8a8f4bc8c0e156f284e0009c460270cd5247ceb` and configuration
`375b5a21c901d186a2f9c9428b2d7757b7a80411`. This is an analysis of the active
implementations. The final repository retains the original Ruby implementation
for recovery and compatibility tests; it is excluded from the Go column.

## Size

`cloc` counts source lines excluding blank and comment lines. The table counts
Ruby/Go source, excluding Nix, prose, data fixtures, generated help and third-party
library source. All measured original Ruby files are retained byte-identically;
the script verifies their original/final Git blobs and both clean worktrees.
Raw per-file counts and explicit file groups accompany this report.

| Source category | Ruby | Go |
| --- | ---: | ---: |
| CLI and application library | 6,357 | 22,168 |
| Four fleet helpers | 1,202 | 3,278 |
| Two configuration script replacements | 121 | 262 |
| Public executable extension SDK | Included in the in-process core API | 581 |
| Application subtotal | **7,680** | **26,289** |
| Local documentation and development-hook tools, additional | 52 | 4,043 |
| Application plus those local tools | **7,732** | **30,332** |
| Language test source in core/site | 1,273 | 48,758 |

Application source is 3.42 times larger in Go; including the local tools makes
the ratio 3.92. These are source counts, not feature-equivalence or productivity
scores. The Go application includes 1,672 lines of Unicode lookup tables; even
excluding that table, the application subtotal is 24,617 lines, or 3.21 times Ruby.
The test row is 17 Ruby spec/support files versus 145 Go test files plus two site
test files. Go tests include embedded fixture programs. More test source does
not establish proportional coverage. The separate Go compatibility harness has
another 3,106 lines, and the installed Ruby/Nix/shell fixtures are excluded from
both language-test totals. Small fixture-only entrypoints are also excluded.

Ruby's local-tool row covers Rakefile and its custom Nixfmt hook. Most of its
documentation, lint and hook machinery comes from gems. The Go tooling row owns
declaration-backed Markdown generation, documentation production integration and
the hook-check/install implementation. HTML/man rendering delegates to Pandoc.
This expansion is part of the dependency trade-off, rather than an equal-sized
tooling port.

## Dependencies

The original gemspec declares **13 direct runtime gems**. Traversing the exact
Gemfile.lock graph yields **51 gems including transitive runtime dependencies**;
the complete external lock contains **75 gems including development/test tools**.
The additional direct development/test gems are Overcommit, RSpec, RuboCop and
rubocop-rake. Counts include gems such as json/rake that can also accompany Ruby;
they describe the declared, locked dependency graph, not a measured set loaded
by each invocation.

The Go root module has **zero third-party modules**, direct or transitive. Core,
SDK and Go tests use the standard library. The separate site module has one
dependency, the public confctl SDK at its actual final pseudo-version, with no
additional transitive Go modules. This does not count standard-library packages
as third-party dependencies.

System dependencies remain: Nix, Git, OpenSSH, Bash, coreutils and glibc are
bound by the normal CLI package. Go/compiler, Nixfmt and Lefthook remain tooling.
The retained Ruby paths and configuration's explicit service-ruby environment
still have Ruby dependencies; the entire repository is not dependency-free.

Fewer library dependencies move ownership inward. CLI parsing/help, terminal
and pager handling, API/authentication, documentation production and Git-hook
checking now contain code maintained here, replacing GLI/TTY/HaveAPI and
Overcommit functionality. Documentation uses Go generation plus Pandoc rather
than the md2man gem. Standard-library-only reduces module updates and
packaging work; it increases responsibility for those local implementations.

## Architecture

Both implementations are orchestration tools over Nix, SSH, Git and the same
filesystem/state formats. Go does not replace Nix evaluation or remote operating
system activation. Its main application remains one executable with domain
packages; only executable extensions introduce a separate process boundary.

| Concern | Original Ruby | Final Go |
| --- | --- | --- |
| CLI | GLI declarations and action blocks | Explicit command/option registry shared by parser, help and documentation |
| Organization | Classes/modules, command inheritance and dynamic hashes | Domain packages for build/deploy/generation/health/inputs, composed through core Engine |
| Effects | Ruby wrappers, threads, exceptions and TTY gem behavior | Contexts, explicit results/phase states and owned process/input/log lifecycles |
| Extensions | Load local Ruby into the parent; subclasses can use internal objects | Literal executable registration, versioned JSON-RPC and public SDK services |
| Site behavior | Scripts inherit CLI/core classes | Separate configuration-owned module imports only the public SDK |

Reference owners: Ruby `lib/confctl/cli/app.rb`, `cli/cluster.rb`,
`user_scripts.rb`, `user_script.rb`, `parallel_executor.rb`; Go
`internal/cli/{registry,builtins}.go`, `internal/core/{cli,engine,extension}.go`,
`internal/build/run.go`, `internal/deploy/run.go`, and `extension/`.

The Go extension protocol has a finite set of services for selection, execution,
UI and formatting. Deploy preparation constrains selection to the owning
invocation. Registry source hashes detect mismatched live source/package pairs.
Extensions still run with the user's OS privileges: the process boundary is not
a sandbox and does not roll back their filesystem or remote effects.

## Maintainability and extensibility assessment

Go's strongest changes are explicit contracts for operation phases/errors and
cleanup, testable domain boundaries, compile-time checking of result/API shapes,
and a public extension API separate from private implementation. Packaging the
normal CLI/helpers avoids Ruby and a gem bundle. The much larger test corpus
provides concrete regression seams for ordering, partial effects and cancellation.

The costs are substantially more owned code, callback/adapter plumbing and
platform-specific process/terminal behavior. `internal/core` alone has 10,803
non-comment source lines across its production files. It remains the central
integration point. JSON metadata still uses dynamic maps in places, so static
typing does not eliminate all runtime shape checks. The auth client, parser,
pager and hook checker now need local maintenance that previously benefited
from their upstream libraries. Maintainability is an engineering judgment here,
not a measured defect-rate or development-speed result.

Ruby is easier for small ad hoc site changes: edit a script, subclass an existing
command and directly call internal objects. That flexibility also couples
scripts to internals and loads their behavior into the parent process.

Go extensions require compilation, declarations, a coherent package/registry and
rebuilding after bound-source edits. In return they have a documented,
language-independent executable protocol and can evolve separately behind the
public service boundary. Adding a genuinely new service/hook requires framework
work; arbitrary Ruby monkey-patching has no automatic equivalent. The SDK remains
marked experimental, so it is not a promise of indefinite API stability.

The architectural improvement is clearer operational and extension contracts.
The implementation is larger and more explicit. Its value is controlled changes,
testability and deployment packaging, while concision and immediate script
customization favor the Ruby version. A zero-dependency policy should be judged
against the ongoing cost of the code it replaces.

## Reproduction and scope

Run `python3 evidence/codebase-comparison-v1/measure.py` from the session tracking
directory. It reads the exact committed sources and manifests, runs the installed
cloc with explicit file lists and removes its bounded scratch directory. No
source, index, ref, package or runtime test was changed or executed for this
comparison. See `metrics.json`, `dependencies.json`, `file-groups.json` and
`cloc.json`. This investigation does not change the existing ready/merge-approval
boundary or claim new runtime coverage.
