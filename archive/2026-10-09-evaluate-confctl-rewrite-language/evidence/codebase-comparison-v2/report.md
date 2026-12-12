# Refreshed Ruby/Go LOC, dependencies and test coverage comparison

Exact sources: Ruby baseline `cc40679d`, previous Go `b8a8f4bc`, final Go
`9a66641e` and final site configuration `394c63ed`. This refresh preserves the
previous comparison's source boundaries. All measured baseline Ruby files and
specs are byte-identical in the final checkout.

## Owned source size

LOC below means cloc2.08 code lines, excluding comments and blank lines. Nix,
prose, data fixtures and third-party module source are outside this language
comparison. Retained Ruby recovery code is excluded from the Go column.

| Source | Ruby baseline | Previous Go | Final Go | Change from previous Go |
| --- | ---: | ---: | ---: | ---: |
| CLI/application library | 6,357 | 22,168 | 19,483 | -2,685 |
| Four fleet helpers | 1,202 | 3,278 | 3,278 | +0 |
| Two site scripts/handlers | 121 | 262 | 262 | +0 |
| Public extension SDK | In core | 581 | 581 | +0 |
| Application subtotal | 7,680 | 26,289 | 23,604 | -2,685 |
| Local docs/hook tools | 52 | 4,043 | 4,043 | +0 |
| Application plus those tools | 7,732 | 30,332 | 27,647 | -2,685 |
| Core/site test source | 1,273 | 48,758 | 47,566 | -1,192 |

Final Go application LOC fell by **2,685 lines (10.2%)**, from 26,289 to 23,604.
It remains **3.07 times Ruby**; including local tools gives **3.58 times**.
The reductions were 1,672 Unicode table lines, 219 wrapping lines, 497 auth
adapter lines, 192 provider lines and 116 description-adapter lines, offset by
11 additional integration lines. Maintained libraries now own that functionality.
Their source is excluded from the owned-code totals.

The Go test count is 144 core files plus 2 site files. Another 3,106 Go harness
LOC and 74 fixture-entrypoint LOC are reported separately, as before. Embedded
fixture programs count as test code; generated help/data and installed Ruby/Nix/
shell fixtures are excluded. More test LOC does not imply equivalent coverage.

## Library dependencies

| Declared graph | Ruby baseline | Previous Go | Final Go |
| --- | ---: | ---: | ---: |
| Direct core runtime dependencies | 13 gems | 0 modules | 4 modules |
| Core runtime, including transitive dependencies | 51 gems | 0 modules | 8 modules |
| Ruby lock including development/test tools | 75 gems | Retained for Ruby tooling | Retained for Ruby tooling |
| Site module direct dependency | In-process Ruby API | 1 SDK | 1 SDK |
| Site selected external module graph | Not a separate gem graph | 1 SDK | 9 modules including SDK |

The four direct Go modules are `x/ansi v0.11.9`, `x/sys v0.49.0`,
`x/term v0.47.0`, and generated `vpsadmin-go-client` at `30686062fc4a`. The four
indirect modules are displaywidth v0.11.0, uax29/v2 v2.7.0, go-colorful v1.4.1
and go-runewidth v0.0.27. No bitset dependency is selected.
See [dependencies.json](dependencies.json) for the complete graphs.

These are declared language-library graphs, excluding the standard library and
system tools. Ruby counts include declared gems such as json/rake even where
Ruby distributions bundle them. Gem/module counts are not equivalent measures
of code volume. Nix/Git/SSH/Bash, Pandoc and development tools remain separate.
The Go operational product does not need Ruby, while the explicit service-Ruby
environment and retained compatibility/recovery implementation still do.

The site graph inherits the SDK module's broader requirements, but its actual
74-package import closure compiles only `confctl/extension` externally. That SDK
package imports only the standard library. Nine selected modules do not mean
nine compiled external modules in the site binary.

## Measured coverage

These are fresh measurements of the existing Ruby and final Go suites. Ruby
counts executable **lines**; Go counts executable **statements**. The units,
language semantics and test boundaries differ, so the percentages are not a
cross-language improvement ratio. The previous Go comparison did not measure
coverage; no before/after coverage trend is established for the dependency change.

| Scope | Ruby covered / executable lines | Ruby coverage | Final Go covered / statements | Go coverage |
| --- | ---: | ---: | ---: | ---: |
| CLI/application library | 1,579 / 4,298 | 36.7% | 10,053 / 11,303 | 88.9% |
| Four fleet helpers | 0 / 718 | 0.0% | 1,687 / 1,892 | 89.2% |
| Site scripts/handlers | 0 / 85 | 0.0% | 144 / 167 | 86.2% |
| Public extension SDK | Included in core | Included in core | 105 / 273 | 38.5% |
| **Application subtotal** | **1,579 / 5,101** | **31.0%** | **11,989 / 13,635** | **87.9%** |
| Local docs/hook tools | 0 / 29 | 0.0% | 1,960 / 2,391 | 82.0% |
| Application plus tools | 1,579 / 5,130 | 30.8% | 13,949 / 16,026 | 87.0% |

The Ruby RSpec run passed **66 examples, zero failures/pending** in 22.4 seconds.
Its main suite does not execute the helper or site files. Unloaded production
files remain in the denominator through `Coverage.line_stub`; no forced loading
was used to raise coverage. Ruby definition/loading lines count as executable.
This profile covers the parent RSpec process, without child-process or installed
test coverage.

The final Go root run passed in **124.6 seconds**, with 3,141 named test/subtest
pass events and 15 named skips. These events include parent tests and helper
entrypoints, so they are not 3,141 independent scenarios. The site run passed in
12.3 seconds with 20 named pass events and no named skips. The exact skip list
is retained in [go-coverage-summary.json](go-coverage-summary.json).

Root-module coverage, including tools and fixture entrypoints but excluding the
separate site, is **13,805 / 15,898 statements (86.8%)**. Fixture-only entrypoints
have 0 / 39 statements in this profile and are excluded from the application
subtotal, matching the LOC boundaries. The separate compatibility harness has no
own-package profile in this run.

The SDK's **38.5% own-package coverage** is the clearest measured gap. Go uses
default per-package instrumentation here: calling the SDK from another package's
tests does not add coverage to its own profile. Site protocol tests and installed
acceptance therefore provide additional behavior evidence, but do not raise this
number. These percentages exclude external libraries and platform-excluded code,
and do not measure branch coverage, assertion quality or live-system success.

The first core coverage attempt failed because re-executed instrumented test
binaries receive sanitized environments without `GOCOVERDIR`. Go then emits a
coverage warning on stderr, which existing exact-output assertions correctly
reject. The successful measurement used an external test-only overlay that
supplies an owned coverage output directory when absent. No repository source,
assertion or test selection changed. The successful parent profile was 85.1%;
merging child profiles by exact source-block coordinates adds 282 covered
statements, reaching 86.8%, without adding duplicate denominator statements.

The initial Ruby wrapper also exited successfully with zero examples because it
omitted the explicit `spec` directory. That result is rejected; the corrected
66-example run supplies all reported Ruby coverage. Both original attempts and
their qualifications remain intact. Existing native/race/hosted CI and 24/24
installed-pair acceptance are separate evidence, outside these coverage profiles.

## Method and evidence

The scripts and native receipts are retained with this report:

- [metrics.json](metrics.json), [file-groups.json](file-groups.json) and
  [cloc.json](cloc.json) record explicit source boundaries and per-file LOC.
  [measure.py](measure.py) reproduces the counts.
- [ruby-coverage-summary.json](ruby-coverage-summary.json) and
  [go-coverage-summary.json](go-coverage-summary.json) retain exact denominators,
  source groups, skip identities and profile digests. The latter also contains
  per-package results.
- `run-coverage.py` preserves the initial attempt. `ruby-coverage-v2.rb` and
  `run-core-overlay.py` describe the successful corrections. Native status,
  argv, environment, duration and paired raw streams accompany each command.
- [summarize-coverage.py](summarize-coverage.py) reproduces the final Go totals
  from `core-overlay.cover`, `core-children.cover` and `site.cover`. It verifies
  matching block statement weights and writes `core-combined.cover`.

The runs use declared Ruby 3.4.9/core Go 1.26.5/site Go 1.26.8 environments,
private caches and immutable file proxies. They run on Linux amd64 without race
instrumentation. Private transient caches are released after extraction; compact
profiles, raw streams and inventories are retained. No application source,
assertion, index, ref or dependency pin is changed. This investigation does not
authorize integration or deployment.
