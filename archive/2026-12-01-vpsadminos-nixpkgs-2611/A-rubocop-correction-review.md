# Package A affected review: bundled RuboCop contract correction

**Prepared for lead-owned affected independent review; not published.** Clean
head `454e37c4ba0f233dd7cf3f637eafbb7d9a259d28`, tree `52d198a7df038d24363075524c3aa526b6fdf1ad`, directly follows
published `ddc4aad92e9817a64b4f83096e58e26554c34ec7`. All intended two-file changes are committed, exact
hosted lint and normal Overcommit/full commit hooks pass. No reviewer, push,
manual dispatch, product evaluator/build or root mutation was launched.

Authoritative TOP design SHA256
`13c6aafeac5c4799470b10e4b51319ca955b4df61640409aa848621405b1d136`
and architect's explicit released package require a traceable appended H-owned
correction, preserving the already published twelve-owner prefix. The prior
complete [fixed7786 review packet](A-final-review-7786.md), SHA256
`ca935b33ecb2359f68323cb63831594083c2c77783c4f9f247d99906ea03a558`,
was accepted by lead from reviewer0 report606f0ed4 with zero findings. That prior
source review does not certify the newly corrected tooling boundary.

Use the same independent reviewer0, review-purpose/read_only,
`gpt-6.1-sol`/`xhigh`, without model/effort override or nested agents; lead
verifies live availability and invokes the review. General and architecture
lanes apply to the two-file tooling contract; scope and risk/compatibility
retain the high-risk complete-series context through exact prefix reuse.
Review both lint entry points, policy preservation, execution evidence, complete
history/update streams, NO MIGRATIONS and evidence limits. Unchanged product
lanes need no line-by-line reread absent a contradiction.

Repository `git@github.com:vpsfreecz/vpsadminos.git`, registered worktree
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final`,
attached `2026-12-01-vpsadminos-nixpkgs-2611-final`. Complete review base remains
`77862890714042bca134cc626385ac3b278d8d29`. Remote tracking remains publishedddc; no fresh remote query or
new default chase was part of this correction. Recovery ref
`backup/2026-12-12-vpsadminos-2611-before-rubocop-ddc-implementer0` protects ddc;
f9/21f recovery refs and three retained roots are unchanged.

## Problem, smallest change and exact boundary

Authentic hosted [RuboCop48910806875/1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48910806875/attempts/1)
job150425380545 remains FAILED. Ruby3.4.13/Bundler installation passed, then
RuboCop1.75.8 rejected `.rubocop.yml:63` before source inspection:
`unrecognized cop or department Naming/PredicatePrefix`; it suggested
`Naming/PredicateName`. H v11 had renamed that key while the unchanged root
Gemfile still pins `rubocop ~>1.75.0`. This is a feature-owned tooling mismatch
relative7786, not inherited base offenses, package-json drift or infrastructure.
[Read-only diagnosis](A-rubocop-ddc-failure.md) retains raw94010B log SHA256
`1dc2175a942764c2dc20da6c80551e1c7d262d7b0ab337c645ed1bbc7480dacb`
and diagnosis5941B SHA256
`3d1484e50b96a74f788fec74080bc0decc634ec0025c8fcab600835009dee8bc`.

Only two root tooling files change, +3/-1, mode100644 unchanged:

| File | Final change | Preserved contract |
| --- | --- | --- |
| `.rubocop.yml` | Restore `Naming/PredicateName` | `Enabled:false` and all other policy/config bytes exact; whole file equals fixed7786. |
| `.overcommit.yml` | Built-in RuboCop `required_executable: bundle`, `command: ['bundle', 'exec', 'rubocop']` | Same built-in hook, default flags, include/file filtering, modified-line diagnostics and all unrelated hooks. |

Overcommit0.76 `Base#command` combines supported command+flags; its built-in
RuboCop executes that command with applicable files and retains its normal
report parsing. No shell wrapper, linter version probe, fallback, exclusion,
policy expansion, dependency upgrade, Gemfile/lock/Ruby/workflow or production
source change. The two changes form one coherent fix: the supported cop name
lets the declared linter load config, and the explicit bundled hook prevents
local PATH resolution from claiming parity with another linter version.

Full-index two-file patch `rubocop-correction-1/source.diff` SHA256
`ac25cb5c0efec2fdb66c7b5c1060af2603d7af2f477d6500bf49e718dd999c79`. Independent byte-substitution proof establishes no
other line changed; full source/history proof SHA256
`2906b8e03af02e9d9843c5e9e984d068b092bf6e799144264f727c3193bf724a` binds every final before/after mode/blob/
byte/hash and all protected inputs. Root Gemfile and pre-existing ignored root
lock SHA values remain unchanged; `BUNDLE_FROZEN=true` guarded checks/commit.
The ignored lock was not generated, solved, edited or committed by this package.

## Actual quick and normal-hook evidence

Recorded root bundle: Ruby3.4.13, Bundler4.1.2, RuboCop1.75.8 from the admitted
`.gems/gems/rubocop-1.75.8`, Overcommit0.76.0. Hosted action used its own bundled
setup, so local Bundler4.1.2 is not claimed to be hosted Bundler; the root
Gemfile-constrained RuboCop version and command interface match.

Exact authentic command `bundle exec rubocop --parallel --force-exclusion`
passed0/14428ms, **1530files inspected, no offenses**, stderr empty. No baseline
offense comparison or cleanup was needed. Normal
`bundle exec overcommit --run` passed0/210800ms with all normal hooks green.
Its debug receipt proves exact prefix
`bundle exec rubocop --format=emacs --force-exclusion --display-cop-names`
and1503applicable files, preserving standard Overcommit filtering/flags.
This serial full-hook run was monitored to quiescence in the active parent;
its longer first measured duration did not cause a duplicate invocation.
Normal `bundle exec overcommit --sign` admitted the deliberately changed hook
configuration. Actual normal `git commit -F` then passed0/5694ms with active
hooks; no bypass. The config-only commit correctly does not invent staged Ruby
files; the separate full Overcommit run proves that RuboCop entry executed.

| Check receipt | Exit | Receipt SHA256 |
| --- | --- | --- |
| `root-yaml-render-parse` | 0 | `9ed7e7e13ff7469882fb282f59e026738e27800f2c26b5479dbcd1e1fbf1451a` |
| `bundle-versions` | 0 | `f03040c4607ddaf2f87b1e81640c6f89d5fe5b89d31a11c1e794478230e408cb` |
| `diff-check` | 0 | `cba1bb0524509580d669a5d302c30f966d7be493f2c23a562298d2d5f9f4bf5e` |
| `hosted-command` | 0 | `f0ebc7d629d8a6e4eeaf7992fdf4b87a5ed265e294d7289ac8392067be7e352e` |
| `hook-sign` | 0 | `3092d71ebd09f3eda67165108e67881766c9432c10881b183d397f8ed6ad66e7` |
| `normal-overcommit` | 0 | `ad968da70769adc251365e8ae66ddd27020ef9067f1cd93122dbac3075d6bdd3` |
| `commit` | 0 | `140bf2fa74d4d3ad91e97223ba5a8aa2fbde5e46b653b277b2b84638d9315523` |

Quick aggregate SHA256 `7b58731cea23714622c6a09654dad8f671dff808dc1d9cad8824dbd02a51027b`;
commit result SHA256 `5b8743bc5de997ad6c805d6da81235baeecd54323e7281c57f346b977fcabb2d`.
Rendered ERB+YAML syntax and exact2file diff checks passed. Preserve three ignored
static-wrapper failures separately: overly strict default-YAML loader rejected
aliases, then its Ruby Regexp class; raw YAML parser rejected the existing ERB.
No product/parser assertion was relaxed: the needless external-default decode
was dropped, exact bytes/default invocation were proved directly, and owning
rendered syntax/actual linter/normal hooks passed. Those failed wrappers never
ran a linter or commit and remain historical FAILED receipts, not source defects.

Earlier broad clean-index hook FAILED65/169diagnostics remains a different
historical tool-entry observation; no actual equivalence with this bundled run
is claimed. It is not imported as a new offense or waived result. Hosted failed
attempt, all earlier observer/prep/Gate1/source1/CI failures remain scoped intact.

## Complete history, migrations and source equivalence

```text
ebb7539b81fe51b738c603121cacdb2075993349 os: port host integration to nixpkgs 26.11 (v11)
018075ec29f322131dd7eb16585e184f9603be74 nixos: use current stable inputs for 26.11 templates (v9)
5bf381cdea20681785fc37df391bb99765684382 linux: retain GCC 16 kernel and livepatch build identities (v13)
a343439609d72d702bef4a86cc2d0da3790eccc7 os: set the development version to 26.11
b750e0cde583c93fce807d3661cef485f7ff4eb2 os: update packaged gem dependencies
026d1db312edc0715dc70c558102564a70a888a2 docs: document current stable porting and source gems (v3)
87e7d0d4d4be5932c999654a479c3f46bb806117 test-runner: forward direct JSON resource requirements
db530dd3f533d721e7c58c85571382279cb3c054 docs: preserve outgoing releases before nixpkgs ports
e4e8ba747b473db8f18cf3a1f036a2274ba56e19 os: fix perf map removal after stale lookup (v2)
e4ac6e5ff0227ec46ff5fd1aa1a5f89375fc74d4 tests: preserve livepatch package source context
f25c977727d25dd9c91198a4de5bb9b3f6e72a20 os: preserve kernel interface across host overrides
ddc4aad92e9817a64b4f83096e58e26554c34ec7 tests: bind BCC helpers to the kernel Python environment
454e37c4ba0f233dd7cf3f637eafbb7d9a259d28 tools: bind RuboCop hooks to the declared bundle
```

Thirteen literal commits: the exact twelve accepted/published objects followed
by this narrow H-owned tooling correction. No fold/reconstruction/replay changed
the published prefix. Appending is explicitly released because ddc is already
published; the correction owner is not a new unrelated feature or redundant
pin/version update. No superseded update stream or repair chain is introduced.
The prior host/guest/K v13/version/Gems/docs/JSON/Perf/context/interface/tracing
owner split remains as reviewed; no dependency/channel stream was repinned.

There are166unique paths in the final7786→454e diff,157present/9deleted.
The union across all13owners is167paths: `.rubocop.yml` is part of historicalH
and this correction but returns exactly to fixed7786, so is absent from the
finaldiff. State those scopes explicitly; do not call the ownerunion166.
Complete `full.diff`, `full.raw`, `series.txt`, `paths.txt`, per-owner lastdiff,
range-diff and content inventory are retained in the ignored correction dir.
**NO MIGRATIONS.** No new migration file, persisted schema/format or conversion;
merge/release/deploy/external-use migration provenance is N/A. No product ABI,
CLI or deployed mixed-version policy changes; coordinated node updates are not
required for this developer-tool correction.

Full final whitespace remains FAILED2 for the same108literal patch-context
diagnostics in `os/packages/ruby/namespace-support.patch` and
`os/packages/perf/0001-perf-maps-fix-index-lookup-and-removal.patch`. Both exact
artifacts equal ddc; all other164finalpaths PASS. No additional exclusion,
normalization, attribute waiver or source change.

Exactly every other tracked entry equals ddc. Livepatch/kernel/package/guest
constructors, inventories/recipes, version and whole lock bytes remain exact.
Prior accepted ddc metadata consumption SHA256
`d594bfa5363d17a344b580cd7b507a427104df09a7454b6f718e3a804790dcea`
therefore supports effective10graphs/9rows, retained113/48tuples, sixguest
4d32/a349 routing/transition semantics under this source-equivalence boundary.
No new-head evaluator ran, no new source-revision-dependent tarball drv equality
is claimed, and prior runtime results stay attributed to their actual heads.
Any main ddc result remains useful only at its tested scope; this packet does
not fetch or consume another CI result. Current corrected-head hosted RuboCop
remains pending lead review/publication/CI, not supplied by local success.

Residual limits remain: no a349 image runtime qualification transfer, olderBoot
actual instantiation unobserved, no admitted originalBoot, historical48 NAR/FOD/
source-deriver/availability disclosures and source2 allowance consumed, prior
113.7/120.1 aging scope development-short. No product realization or extra
livepatch/guest/runtime campaign is required or claimed for these tooling bytes.

## Documentation, next owner and release limits

| Topic → reader | Class / authoritative home | Preservation |
| --- | --- | --- |
| Declared linter and hook invocation → developers | owning configuration, root Gemfile/.rubocop.yml/.overcommit.yml | Correct supported name and normal bundled command; no new prose/framework required. |
| Port and hook setup → maintainers | supported workflow, PORTING.md and repository AGENTS | Existing declared shell/sign/install instructions remain exact; no lost navigation/recovery warning. |
| Published source/product behavior → operators | prior product docs/reference and reviewed fixed7786 packet | No product docs/source change or new runtime claim. |
| This failure/correction → reviewer/lead | individual execution, A-rubocop-ddc-failure.md and this packet | Raw failure/success receipts stay session-owned, not product-guide incident backfill. |

No product-documentation move/anchor change/supported upgrade retirement or
cross-project interface change. Minimal config correction needs no new general
guide. Lead invokes affected review with the retained reviewer, then owns a
fresh exact-ddc feature lease/publication and current-head RuboCop CI decision.
No blind job rerun, default merge, deploy, CONFIG pin or current-head-green claim.
CONFIG must wait for the accepted published OS successor. Source is clean,
all owned command sessions joined, recovery refs/roots retained.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/
