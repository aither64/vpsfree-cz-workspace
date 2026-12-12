# Final-series inventory at 9d944d56

Prepared 2026-10-22 by implementer3 for root and the eventual independent
whole-branch reviewer. This is a source/history inventory, not an independent
review or a readiness decision. Root accepts the whole-product review only at
the earlier 57-commit `a9c02c9e` snapshot. This inventory covers the complete
final 59-commit source/history snapshot after serial composition and the single
accepted M5 fold. It is prepared for root's final review assignment, without a
review or readiness conclusion. Compiler, package, pure-evaluation and VM
evidence retains its actual source binding.

## Scope and checked identities

- Repository: the session's owning `confctl-product-independent` clone; product
  branch `2026-10-17-confctl-rust-rewrite-plan-product`.
- Comparison/default base: `cc40679d267165aecfa569128438bb55fe910268`.
- Genuine historical creation base: `448cca5ca81cc4cb9f3f75e2ae6b71cf28f02f92`,
  preserved as the fifth commit, not replaced by the comparison base.
- Final inspected head: `9d944d5688cb2833e71b59f92f51b7ceda3224da`;
  tree `c588bc9823430ca90fb46505fee41e23d9e58ee0`;
  parent `e0a199821dd8d5dbe95250486b9b1d3f680068c6`.
- Preserved composed60 head `P`: `110f4e3b902002ba6d7006ef7f0b6bfe46fc3346`;
  its tree equals the final tree exactly, and the P-to-final diff is empty.
- Reviewed 57-commit snapshot: `a9c02c9e4157c1c9862b481bf60f955210a63080`;
  tree `c75129c610f0392a8e34f71945a811638faeec00`;
  parent `7c44118821fba26b41439d31899b4dd8f0a187c8`.
- Protected accepted prefix: the exact 39 objects through
  `0e43efc43c47ffd75e6f39c5edf26f44954640d3`.
- Preserved pre-rewrite head: `a0b8552eb54fb2642f9109c2cb3a59beb75357a7`.
  Its tree `0e7108839eb0242e4debd6a1727f008a0da8c509` equals the rewritten
  historical 56-commit head's 7c tree, not a9's 57-commit tree. The a0-to-7c
  diff is empty.
- Isolated repair head: `a182db8b1ca255a72e5059443ee0804e838c054f`, parent a0;
  its tree equals the reviewed a9 snapshot exactly.

Read the earlier [whole-branch packet](branch-history-review.md),
[a106 inventory](branch-history-a106-inventory.md), their accepted history
dispositions, and owner1's static `.cache/tail-history-1/` new-series/new-tail lists,
old-new map, range-diff, final-git-checks log/status and before/after refs.
Ordinary read-only object checks confirm 59 linear commits: 39 protected commits
plus 20 tail owners. The first 54 objects through `1d7f28a8` remain exact. The old
62-commit series had 23 tail inputs; all 23 still occur exactly once in their 17
owning units 40–56. Three later distinct owners are PTY57, kexec58 and privacy59.
The extra pure-fixture source535 is folded only into M5 owner55, with the four
later owners replayed unchanged as patches. The original a9 source/history
remains reachable through its preservation ref and P's ancestry.

The static final-git-checks log records status0 and owner1's 17 complete-tree
hook checks/normal amendments for the earlier rewrite. The latest terminal
`.cache/m5-fixture-fold-1/` records separately bind one composed60 and five final
full-tree hook executions, with their normal amendments all0. This inventory
did not execute hooks or replay checks.

Identity was confirmed with `dev-session current` and the exact trusted
thread-bound session/workspace. Roster34 retains implementer3
Sol/xhigh/workspace_write with installed full access. Only this
assigned inventory was written; main Git refs, index, worktree, environment and
configuration were not changed. No tests, builds, evaluation or network
operations were run. Active VM/source-reuse logs and protected historical roots
were not read.

## Complete ordered final series

The first 39 entries retain their exact accepted objects, ancestry and named
functional ownership. Tail dispositions follow the complete list.

```text
1459128f77127b3936b1845c75e1bbf2d919ce8a test: capture site and helper compatibility behavior
7ced737106e1a8f92aaf506ce27daa1d28079634 test: preserve executable Ruby compatibility oracle
c725875f95f6ab9825a94baf43e94cfb3700f701 core: add typed Rust command and execution foundations
0ae97539afe2d81ea91ad79887766c55ccc5a4f0 Add Rust adapters, job control and guarded services
448cca5ca81cc4cb9f3f75e2ae6b71cf28f02f92 Implement the Rust channel listing route
de569fa9990909e78a5d113095b8609ac3fdb3d1 Implement the Rust remote helpers and qualification fixtures
8dc63b7683288a531dbe3cc4db7cf521d088cd03 Retain task and stream attribution in the live presentation
6af008e2055a7157e27c692a69befa7e34e61433 Compare candidate behavior by its declared output consumer
4b6f4958414782956a8345ec4b4b0077d2ec64bd Show admitted work separately from executing tasks
1925ebb10d2972cceaa746e78307988753aa003e Wire runtime kernel refresh into the application
1882ab724c6baa588884ec413db5a407d1b7fc79 Share local generation reads and preserve selector text
0181fc61d74861d88932901535f03b25b7ce5387 Connect build groups to Nix and generation publication
f3b4c936e9f79df141ddce7ff3a2733c4b8e4063 Implement machine connection checks
2e165cd21c276acb52c0fef30c1f1baf3d858612 List local build generations through the Rust CLI
154e34bfdeaebc5dd1b71e8ffcaa8a70eb3bf5c2 Support native stderr merging through one output pipe
ed4f97e01c00875acfa38701e83d373cee8c4a00 Share native machine command and shell quoting helpers
739c98c1a65cdf1e572ef5d1b188eb15c5dab5a1 Copy saved generations without activation
374cf3bd507dd717f3f02e39ad72b0dd12e42499 Implement SSH commands and interactive shells
13f2d404cf051f24fd1dd826c724d2576fc653ed Read remote generation profiles through the Rust CLI
715f94718035caf12573bbee2729b7acb7f6389c Add visible line input for activation choices
8d551c4feae2ec5521e88e296fee83386943369b Prepare saved generations for boot without reboot
8432d1a24341ed9e76059bdaec9eda029005d77c Run dry activation of saved generations
2ae1241eed2a66aeee6454351dfaa7d24155adee Run configured health checks through the Rust CLI
06dbd2bb49a01b16659394aba50ee3ab6abf46ec Show machine status without building a target generation
2f4185dd627d4cad4c317d68f79e8d9b440c37cc Implement the existing rollback helper caller
a7aeb749c5baaabc1ac02ecb2ee0d45e00c610f9 Support status against saved generations
6391c3aec72311e36401662d00d9c0184eaf4cec Admit saved test with configured rollback and health checks
6effaffceec078abb468f9c356c794f39ff463f6 Complete saved switch activation and carrier profile updates
51b766e212100e9dd8473f88091ff0d0450e9b13 Compose new-build deployment and default status
c33f619979b2a4ccbc2503c072fefb80f08a0719 Implement the ClusterSSH launcher command
eaa5ff88de054e14d677643db9d94da6bffc2713 Add supervised lazy report paging
521c6c0f1a1a4a8dd39c0c078272740cf13762b9 Implement input diff and changelog comparisons
8b162abba0e62b7b5f2f23cc5c8eb18db01db5a5 Support boot deployment reboot and wait-online
0a089c7db4a6b548f380fa363c1ecd5cde42f9a2 Implement local configuration initialization
2dd3b8e3e95004c695becbc4ad9c419f8c27b4ba Implement configuration add, rename and rediscovery
f5cda5c7d6a9a0521105913dc6e5920cb2d147c8 Implement guarded root, channel and machine input mutations
f83a01784e38a8674b8d573475084e575f5f67b9 Implement generation cleanup and garbage collection
c6b0ee3d42398791d1c593589a99dac3f4628cd4 Prepare opt-in real Nix configuration qualification
0e43efc43c47ffd75e6f39c5edf26f44954640d3 Implement vpsAdmin data generation
b3c6b8678ec565ef129df3ef77c9397489df32c3 Share machine endpoint interpretation across probe consumers
007676a6dc6cdddbd30498e6091f9c8d8c78f089 Correct shared state guidance for integrated mutation routes
9e76ec00ebd69a2211d4d71e2d4ed2bebd9a8149 Add opt-in Rust packaging and hosted checks
f1d7c583d85ac4a63275ce5ea25332788c19166d tests: resolve native fixture tools before confining PATH
25a66cfef27a62785dba8d0841f515d547550a59 tests: observe increasing reboot wait elapsed time
cef7e89e84ebda5437e3d203f220837722b1d421 ci: require deliberate native tests off default branch
52c1630fbd7ce64e469c7b8c80ac3f09dc8275db tests: establish native signal fixture preconditions
76711ba74ea27748cfb3658eec95911189e55efb tests: follow fixture encounter order in netboot captures
9cc03737dab85e5f1da49b2a785c3cd57dc36f3a tests: preserve native status in health check fixtures
de5d180c55c94ecc47348f97d9f6481b5b648193 app: retain mutation ownership through checked shutdown
08161113860af47e2e8da6bc713f86864d69e748 tests: synchronize and retain GC fixture ownership
8dcb10275e5f63a8a974bcd8dfc85a01c8f2b4ad Maintain Rust references without Ruby generation
27d266c7cf79882579f9794f5ed42cf058d3e491 Refresh options from the locked module export
04a630dcfde00825cd3f0b41b98052043ca53fc9 Provide portable prerequisites for sandboxed package checks
1d7f28a8a386f0360351c7d03e760b766e92f5be Select Rust for confctl and retire the Ruby application
3685027dc21983c67dc0b98c84130a7d1c204598 Exercise installed Rust helpers and mixed-version boundaries
074f64d747ebf75b8bed7225dca58ee8eb64e767 Write carrier test executables from a waited child
5553784b77ad960996c49c7fd37ff68322351f91 Order PTY cleanup failure assertions after native hangup
e0a199821dd8d5dbe95250486b9b1d3f680068c6 Create the kexec test executable in a waited child
9d944d5688cb2833e71b59f92f51b7ceda3224da Protect terminal input before publishing private prompts
```

## Tail ownership and folds

New IDs abbreviate the full IDs above. Old IDs identify preserved source
lineage, not additional commits to import into the rewritten branch.

| # | New owner | Old input(s) | Functional disposition |
| --- | --- | --- | --- |
| 40 | `b3c6b867` | `90e846d` | Keep shared endpoint interpretation across probe consumers. |
| 41 | `007676a6` | `5f5b2f1` | Keep integrated mutation-state guidance. |
| 42 | `9e76ec00` | `fd9ac81`, `c41237a`, `a0b8552` | Keep opt-in package/helper/hosted-check capability; fold smoke tracing and plain-manual fix here; remove only the obsolete 18-line options introduction. |
| 43 | `f1d7c583` | `263cdac` | Keep fixture native-tool resolution before PATH confinement. |
| 44 | `25a66cfe` | `8d0e3e1` | Keep increasing reboot-wait elapsed-time assertions. |
| 45 | `cef7e89e` | `f25b54a` | Keep deliberate native CI scheduling off the default branch. |
| 46 | `52c1630f` | `8973917` | Keep positive native-signal fixture preconditions. |
| 47 | `76711ba7` | `1c94792` | Keep encounter-order fixture projection and unchanged raw captures. |
| 48 | `9cc03737` | `6b1af04` | Keep health-fixture native signal/exit distinctions. |
| 49 | `de5d180c` | `ac85010` | Keep application mutation ownership through checked shutdown. |
| 50 | `08161113` | `a53ac9f` | Keep the coherent GC fixture synchronization/terminal-ownership unit. |
| 51 | `8dcb1027` | `e7baa2e` | Keep reusable reference renderer, CLI/kexec manuals and owning module-copy consumer. |
| 52 | `27d266c7` | `813dc60`, `9023723` | Keep final actual locked-export options page and ordinary export guidance; remove the superseded isolation-prose step. |
| 53 | `04a630dc` | `e013a8c` | Keep sandbox package-check prerequisites; its build-time CA field stays here. |
| 54 | `1d7f28a8` | `f2c5d69`, `a4e0c4b`, `f2d8f22` | Keep coherent public/default/helper cutover, Ruby retirement, hook/test migration and matching docs; absorb its two shell-selection assertion fixes. |
| 55 | `3685027d` | `94009e7`, `a106312`, additional `5358073a` | Keep M5 installed-helper/mixed-version tests, CA/server leaf and public TLS-failure diagnostic; fold only the pure-fixture derivation correction into former owner `ab461624`. |
| 56 | `074f64d7` | `5fb2825`, via `7c441188` | Keep waited carrier-fixture writer as a distinct test-only fix: the original test belongs to protected-prefix `de569fa`. |
| 57 | `5553784b` | isolated `a182db8b`, via `a9c02c9e` | Keep the PTY pending-read acknowledgment and native cleanup/reply-retention test repair distinct; the original tests belong to protected39. |
| 58 | `e0a19982` | isolated `25c7816c`, via `a403856e` | Keep the kexec executable writer distinct; its original test belongs to protected `de569fa`. |
| 59 | `9d944d56` | `59873901` | Keep the product privacy repair, focused tests and guide paragraph together; do not fold into M5, PTY57 or protected owners. |

The earlier four multi-input folds remove six redundant visible commits. Their
static range-diff has 12 patch-equal pairs and five changed owner pairs. The changed
pairs are the package/manual ownership adjustment, actual-options refresh,
cutover, M5 fixture and e013's surrounding recipe context. The e013 recipe
change remains exactly its CA comment/field addition; the earlier
`dontGzipMan = true` is context, not a moved CA prerequisite. No new source
regeneration was performed for that rewrite. The latest single M5 fold removes
one additional visible follow-up from composed60, yielding final59. Its exact
map/range-diff and source provenance are recorded below; all earlier 23 inputs
remain accounted for.

The obsolete fd9 options introduction is absent from its rewritten commit:
that commit's options-page blob equals its parent. The final options page is
**exactly** 902's blob `cc3a6051812aa8bf7771d4b73d653981c4b97357`; the combined
refresh's packaging-guide blob also equals 902's. The e7 renderer/CLI/kexec
stream remains separate. The public-default cutover remains separate from the
earlier opt-in package capability. The appended terminal test fix stays after
this prefix/tail rather than rewriting its protected owner.

## Final diff inventory

The ordinary rename-aware `cc40679..9d944d56` diff has **770 entries,
+104540/-12787**: 643 additions, 24 modifications, 99 deletions and four exact
renames. These are text line counts; the unchanged immutable
`tests/compat/core/baseline.tar.gz` is a binary addition in the whole range.
The protected-prefix-to-head tail diff has 182 entries, +8678/-14860. Without
rename pairing, the final diff and complete touched-path union each have 774
distinct paths. Relative to reviewed a9, the final delta is seven paths,
+593/-45: the five kexec/privacy paths and two pure-fixture paths below. Only
`tests/support/legacy-netboot-builder.nix` adds a path to the whole-range list;
the 24 modified pre-existing paths remain the same.

Rename destinations are counted in their destination area below.

| Area | Added | Modified | Deleted | Exact rename |
| --- | ---: | ---: | ---: | ---: |
| Root files | 3 | 4 | 9 | 0 |
| `.githooks` | 1 | 0 | 0 | 0 |
| `.github` | 1 | 1 | 2 | 0 |
| `bin` | 0 | 1 | 0 | 0 |
| `docs` | 19 | 1 | 0 | 0 |
| `example` | 0 | 1 | 0 | 0 |
| `examples` | 1 | 0 | 0 | 0 |
| `lib` | 0 | 0 | 68 | 0 |
| `man` | 2 | 2 | 0 | 0 |
| `nix` | 3 | 8 | 1 | 0 |
| `skills` | 0 | 1 | 0 | 0 |
| `spec` | 0 | 0 | 17 | 0 |
| `src` | 138 | 0 | 0 | 0 |
| `template` | 0 | 0 | 2 | 0 |
| `tests` | 475 | 5 | 0 | 4 |

The four R100 records retain `auto-rollback.rb`, `carrier-env.rb`,
`build-netboot-server.rb` and `kexec-netboot.rb` as immutable `.rb.txt` baseline
inputs under `tests/compat/helpers/baseline/`; they are removed from shipped
helper paths. Ruby library/spec/ERB/application gems, Rake, Ruby-only lint/CI
and release generation are retired. The old kexec AsciiDoc source is replaced
by the Markdown/manual stream. Native runner Ruby, VM suites and oracle inputs
remain test infrastructure. A small declared hook replaces Overcommit;
`bin/confctl` becomes the source Cargo launcher.

All 24 modified pre-existing paths are:

```text
.github/workflows/tests.yml
AGENTS.md
README.md
bin/confctl
docs/flake-inputs.md
example/shell.nix
flake.nix
man/man8/confctl-options.nix.8.md
man/man8/confctl.8.md
nix/flake/mk-confctl-devshell.nix
nix/flake/mk-confctl-outputs.nix
nix/flake/mk-config-devshell.nix
nix/modules/confctl/carrier/base.nix
nix/modules/confctl/carrier/netboot/nixos.nix
nix/modules/confctl/kexec-netboot/default.nix
nix/modules/module-list.nix
nix/package.nix
shell.nix
skills/confctl-release/SKILL.md
tests/runner/extensions/confctl_helpers.rb
tests/suite/auto_rollback.nix
tests/suite/carrier/deploy.nix
tests/suite/carrier/netboot.nix
tests/suite/deploy/base.nix
```

Reproduce the full path-level inventory from the exact objects with
`git diff --no-ext-diff --no-textconv --name-status cc40679 9d944d56` and the
corresponding `--numstat`/`--stat`; no mutable branch name is required.

## Migration, defaults, protocols and update streams

**No database migrations.** The complete series' touched-path union has 774
paths and no database/SQL/migration tree. Its only schema-named path,
`src/cli/schema.rs`, defines closed CLI option kinds and aliases. The retained
39-commit review and subsequent tail inventory agree; no database migration
version, release boundary or predecessor-database repair is being rewritten.
Filesystem and operator migrations below remain substantive.

The accepted prefix owns the generation/configuration/input records, mutation
lock, helper protocols and partial-effect contracts. Saved generation JSON,
input metadata aliases, unsupported/rejected records and their roots retain
those compatibility rules. Rust's advisory mutation lock coordinates only
cooperating Rust writers; publication, profile, callback, store and Git effects
are not a transaction and are not undone by reverting the tool.

The opt-in package owner precedes the deliberate Rust-default cutover.
At the cutover, public `confctl` and `confctl-rust` select the same Rust package;
configuration implementation and helper selection default to Rust. Explicit
Ruby implementation, `bundled-confctl`, `legacyCompat = true` and
`rustHelpers = false` refuse with migration guidance. Minimal/tools modes
remain, including independent configuration-repository Ruby/OpenSSL/Bundler
and Gemfile tooling. The application extension/fallback is retired. Site
migration must pair the tool/module pin, typed settings and script removal;
rollback restores that matched set without undoing prior operational effects.

Target-pkgs helper wrappers supply fixed private fields and existing argv/data
contracts. The producer omits netboot JSON's unused `ruby` key; Rust accepts old
and stripped JSON. Returning to the old builder requires matched old
wrapper/producer/JSON. Existing callback ordering, rollback check tokens and
HTTP/TFTP payload contracts remain. The HTTPS verification correction belongs
to the accepted helper implementation; the M5 CA/leaf/public-error changes
are test-fixture ownership, not a new HTTP protocol migration. Existing
mixed-version limits and actual guest results remain separately evidenced.

Cargo/toolchain changes occur only in accepted-prefix capability owners
`c725875`, `0ae9753`, `de569fa` and `154e34b`: foundations/MSRV1.88/development1.95,
adapters/signals/precision, helper HTTP/decoder/qualification, and native relay
user support. They are additive capability closures, not repeated pin refreshes.
The tail changes neither Cargo files nor toolchain or root/example flake locks.
Final Cargo manifest/lock blobs remain `3aa62cf8fa6cd2ed828b2cb67d06ee8d932e0d21`
and `10fa08a52652e9dcad45a3b5bc14b33e9fe52f93`; root flake-lock blob remains
`44c1c33362f46199cce1965ea45ad20de861bc23` from cc40679. There is no channel or
flake-input pin-update stream to consolidate. Deleting application Gemfile,
lock and gemset belongs to Ruby retirement; immutable oracle dependencies remain.

The generated-options stream is consolidated as described above. Reusable
CLI/kexec reference generation has its own owner. Baseline/candidate captures
and follows/channel observations are distinct immutable test authorities, not
superseded dependency pins. `tests/compat` tree
`1597c3c5dc6f34a64aa76f03e2658f4547c70e4b` is identical at protected0e43 and
this head; the tail did not refresh captures or archives.

## Retained lineage and consumption

Owner1's static before/after lists retain all 13 pre-existing refs other than
the deliberately moved local product branch, and add the two required backup
refs. Tags and remote-tracking values in that snapshot remain unchanged.
The subsequent static `.cache/pty-composition-1/refs-after.txt` changes only the
local product target from 7c to a9 and retains those backup/tag/tracking values.
Latest `.cache/m5-fixture-fold-1/refs.before` has 18 refs and `refs.after` has 20:
only the product value changes among the existing refs, with new exact535 peer
and composed60 preservation refs. `refs.before-rebase` and `refs.after` have
the same 20 names and differ only in the product value P-to-final. Existing
preservation refs, tags and remote-tracking values are unchanged. No fetch or
remote observation was performed for this inventory.

| Retained ref suffix under `refs/heads/` | Exact target |
| --- | --- |
| `2026-10-17-confctl-rust-rewrite-plan-product-consolidated` | `0e43efc43c47ffd75e6f39c5edf26f44954640d3` |
| `preserve/2026-10-17-confctl-product-0e43efc4-whole-review` | `0e43efc43c47ffd75e6f39c5edf26f44954640d3` |
| `preserve/2026-10-17-confctl-product-a0b8552e-before-tail-cleanup` | `a0b8552eb54fb2642f9109c2cb3a59beb75357a7` |
| `preserve/2026-10-17-confctl-product-a1063128-before-tail-cleanup` | `a1063128822affa1dfbeb21d67dc12776a5670e6` |
| `preserve/2026-10-17-confctl-product-c835ab95-before-consolidation` | `c835ab95143cab6d040679e899d3f723cb16c451` |
| `preserve/2026-10-17-confctl-product-a9c02c9e-before-qualification-fixes` | `a9c02c9e4157c1c9862b481bf60f955210a63080` |
| `preserve/2026-10-17-confctl-product-composed60-before-m5-fixture-fold` | `110f4e3b902002ba6d7006ef7f0b6bfe46fc3346` |
| `peer/2026-10-17-confctl-m5-pure-fixture-5358073a` | `5358073a871be625789cc8a42b6aae8ec2ae1789` |

The a0 backup reaches a106 and all original tail evidence heads, including
902/e013/f2/a4/940/f2d/5fb/c412. The c835 backup preserves the earlier
pre-consolidation side lineage; it is not an ancestor of the rewritten head.
Genuine448 remains an ancestor of both lineages. Earlier peer-ref provenance
remains in the linked packets. That checkpoint did not include a new peer-clone
inspection or global ref audit.

The new P backup reaches exact old59/privacy, kexec58, a9 and the original M5
owner; the535 peer remains reachable separately. These records preserve the
checked source heads without requiring obsolete visible commits in final59.

Session feature publication and CI consumption are known by the retained
records. Production deployment/release was not reported in session; outside
historical consumption remains **UNKNOWN**, not globally absent. The preserved
heads retain the actual source identities used by earlier evidence. Static
remote-tracking values are not a fresh remote-state or publication claim.

## Appended PTY repair and attributed quick checks

The original a9 append, replayed exactly as final owner `5553784b`, is 4847B,
SHA256 `e24a468f4be3d5aebc308928bfa1ff9cbbac38ecd0493afbd9b50f591de7afc0`.
Its sole file blob is `892ff21cfa1d6471721b3373a4d5e7fa21e2a3ce`, sourceSHA256
`42f018e0e213bb34bb44d29d13c586acd29dc62c5b022ebfe01a35ce853e0269`.
At the original a9 composition, main's exact patch and tree match owner0's
isolated source; that append left its first 56 objects and production code
unchanged. Final owner555 replays the exact same binary patch.

The real pending-future test waits for TerminalBusy acknowledgment before
injecting input and cancelling/dropping. The native cleanup test separately
installs protected termios, observes hangup, calls existing completion and
drops its queued reply. It retains the exact Cancelled/flush-EIO/restore-EIO
chain, private-byte redaction and one-time checked-shutdown ownership. This is
test determinism, not proof of a production defect or the old hosted cause.
No migration, protocol, dependency, default or generated stream is introduced.

Read main's immutable `.cache/pty-composition-1/{commit.log/status,
full-hooks.log/status,final.diff,final57-series.txt,final-checks-2.log/status,
refs-after.txt}`. Composition commit and full hooks each report0; final checks
report 0 with exact 57/parent/tree/patch and retained-prefix/ref/oracle checks.
The earlier read-only inventory command's SIGPIPE141 (`rev-list | head` under
pipefail) remains distinct from successful commit/hooks and the corrected
final-checks-2 run.

Read isolated `confctl-pty-repair-y5tvdf5b/.cache/pty-cleanup-repair/`
`run-checks.sh`, check/Clippy/terminal-test/commit logs and statuses, and
`rationale.md`. On the isolated a182 source, root supplies actual Rust1.95
identity and the retained logs show:

| Command/evidence | Actual result |
| --- | --- |
| `cargo check --locked --workspace --all-targets --all-features` | native0 |
| `cargo clippy --locked --workspace --all-targets --all-features -- -D warnings` | native0 |
| `cargo test --locked --lib terminal::tests:: -- --nocapture` | native0; 17 passed/0 failed/0 ignored, 422 filtered |
| Isolated ordinary declared-hook commit | native0 |
| Main ordinary declared-hook commit/full hook check | native0/native0 |

The raw worker panic belongs to the unchanged shutdown-error fixture and the
suite still reports 17 passed. These are isolated-source executions plus exact
committed-tree/source binding accepted by root; no Cargo replay or main-head
execution is claimed by this inventory.

## Qualification repair source and check provenance

Read the accepted history disposition at design14476–14578. Before final
composition, root reported main clean at
`598739018372e7e46eb3a98b6d02b9f4594895b3`, tree
`c533db676763bb210b0a73f5b92ca7bb08eb232c`, parent
`a403856ee34fff5cc88c045d78d1901cff7e33b9`. Exact objects confirm the original
57-object sequence followed by kexec58 and privacy59. Together these two deltas
touch five paths, +567/-35. The following evidence retains that original
checkpoint and the separate pure-fixture source identities; the final folded
series is the 59-entry list above.

**Kexec58:** `a403856ee34fff5cc88c045d78d1901cff7e33b9`, parent a9, tree
`e20e952b90e9379dfcd70021d188667147492557`. Only the cfg(test) executable writer
in `src/remote/kexec_netboot.rs` changes, +10/-5. A waited constant-shell child
writes the same script using separate path/body arguments before the unchanged
chmod and execution. Literal argv, output, status and sentinel assertions remain.
Production kexec is unchanged; the historical FD holder/interleaving remains
unknown. The patch is 1368B, SHA256
`c88a4dd47023f856bcdc617d4dd00510f6dc0435972f9e1eb073a6c09d0f3de1`.
Main's tree equals isolated `25c7816c569028014c2323e1f2d64b7427a5551a` exactly.

Read main `.cache/kexec-composition-1/{final-checks.json,commit.log/status}` and
isolated `confctl-pty-repair-y5tvdf5b/.cache/kexec-writer-repair/`
`run-checks.sh`, `versions.log`, `rationale.md`, committed patch and terminal
check/Clippy/kexec-test/commit logs/statuses. They bind Rust/Cargo1.95,
all-target/all-feature check0, strict Clippy0, focused
`remote::kexec_netboot::tests::` **8 passed/0 failed/431 filtered**, and normal
declared-hook commits0. These are isolated checked-source results and main
composition evidence, not a main-head test replay or package acceptance.

**Privacy59:** `598739018372e7e46eb3a98b6d02b9f4594895b3`, parent kexec58,
changes `src/terminal/mod.rs`, `src/terminal/tests.rs`,
`src/app/gen_data_tests.rs` and `docs/terminal-and-output.md`, +557/-30.
The broker protects/reserves input before prompt publication, then activates
reading after presentation ACK. Cancellation/drop and presentation failures
retain restoration and error ownership. Tests cover held ACKs on PTY/non-TTY
input and immediate application typing; the app fixture now checks exact exit
codes and drains final output before privacy assertions. The patch is 28998B,
SHA256 `a2a319ef6f455d3e56a9f36f7635e32b694369bf9c502dd41c7bdf6f2f840dd9`.

Read main `.cache/protected-prompt-1/final-readback.json`, `commit.log/status`,
`final-checks-4/{checks.sh,source-binding.json,*.status}` and terminal per-command
logs. Recorded source hashes match the committed objects. Fmt, locked
all-target/all-feature check and strict Clippy each report0; focused terminal
tests **25/0**, gen-data **8/0**, presentation **1/0**, SSH PTY **1/0** and
foreground stop/restoration **1/0**. The final batch/outer/watcher statuses and
normal hook commit are0. The separate terminal `negative-control-3` records
Cargo101 for the old ECHO ordering boundary and proof0; its wrapper0 means the
expected negative was established, not that old ordering passed. Earlier failed
attempts remain failed. No secrets are copied into this inventory.

**Separate pure-fixture source:** `5358073a871be625789cc8a42b6aae8ec2ae1789`,
parent exact a9, tree `e243cbf6306293084a114ea414b0bf019b8569a4`, in
`confctl-m5-pure-fixture-20261022`. Exactly `tests/suite/carrier/netboot.nix`
and new `tests/support/legacy-netboot-builder.nix` change, +26/-10. The shared
12-line recipe restores a genuine target-pkgs derivation in generated carrier
`systemPackages`. Existing `flakeInputs.confctl` supplies the immutable baseline
through an explicit single-file `builtins.path` copy. Full diff2836B SHA256
`657bf3c34ab30158a4140f707309c2443c447239511a281bc2834fae47105692`;
ordinary commit patch3854B SHA256
`3dd6c2f854f29df60e68d6d23be7b6bad644eaa2fdd32f994f7a8a441095b45b`.

Read its terminal `.cache/m5-pure-remedy-5/` final identities, carrier command,
stdout/stderr/status, guards, reference checks, syntax/Nixfmt/diff and commit
records, plus retained attempt3 identity. Exact legacy drv `y57xblf...`, output
`vgdkl9b...`, Ruby `pnyd647...`, executable bytes and derivation type are preserved.
The final guarded pure carrier drvPath query reports0 with all three unchanged
identity assertions inside `systemPackages`; result
`/nix/store/5nhmrr4fghj2hfnpyfb0cxqpdahk46zb-nixos-system-carrier-26.05.20260808.8b8c811.drv`.
Before/after byte, source and lock guards report0 on a separate candidate from
actual initial `178cafb9af580d6b1abd5839ad9848a5234416ba`. The retained failed
fixture and later marker changes were not edited. Source-only extracted Ruby
syntax, Nixfmt, diff/reference checks and normal hooks report0. Attempts1–4
remain failed with their distinct causes; this evaluation is not a build or VM
acceptance and does not qualify the original cascading positive cases.

Object checks confirm that Cargo, root/example locks, generated CLI/options
pages and immutable `tests/compat` remain identical to a9 at main59 and535.
These repairs add no database migration, persisted-format, default, protocol,
dependency or generated-reference stream. Privacy changes production input
safety; the two fixture corrections do not change production helper behavior.

## Final composition and fold readback

Read main's terminal `.cache/m5-fixture-fold-1/` `final-readback.json/status`,
`final59-series.txt`, `composed60-series.txt`, `old-new-map.tsv`, `range-diff.txt`,
three ref lists, `amended-units.jsonl`, and hook/amend/diff statuses. Final
readback reports0, clean source/index and all Git mutations stopped. These are
owner1's terminal operation records; this inventory performed no Git mutation.

The composed60 head `110f4e3b902002ba6d7006ef7f0b6bfe46fc3346` is a child of
exact old59 and carries the 2836B pure-fixture patch. Both P and final59 have tree
`c588bc9823430ca90fb46505fee41e23d9e58ee0`; their object diff is empty. The
complete final list matches both the terminal series and independently read
objects, with 59 commits, no merges, first 54 exact and protected39/genuine448
unchanged. The original 23-tail map composes through the latest map without
dropping or duplicating an input.

The latest map has these exact dispositions, using the full IDs given in the
series and source-provenance sections:

| Old source owner/input | Final owner | Disposition |
| --- | --- | --- |
| `ab461624` | `3685027d` | M5 owner plus the single pure-fixture fold. |
| Exact peer `5358073a` and composed pure-fixture unit `110f4e3b` | `3685027d` | Same correction accounted for once, not two source changes. |
| `7c441188` | `074f64d7` | Exact carrier writer patch/message/author/date. |
| `a9c02c9e` | `5553784b` | Exact PTY repair patch/message/author/date. |
| `a403856e` | `e0a19982` | Exact kexec writer patch/message/author/date. |
| `59873901` | `9d944d56` | Exact privacy patch/message/author/date. |

Object comparison confirms all five authors/dates preserved. The four suffix
binary patches and messages are byte-identical. The M5 owner-to-owner delta is
exactly peer535's 2836B patch, SHA256
`657bf3c34ab30158a4140f707309c2443c447239511a281bc2834fae47105692`;
its message adds only the owning pure-fixture rationale. Independently computed
`git range-diff 1d7f28a8..P 1d7f28a8..9d944d56` matches the terminal range-diff:
one explained M5 change, four equal suffix pairs and removal of the separate
pure-fixture follow-up. The folded owner was inspected as well as the map.
No oracle, dependency, generated stream or unrelated source drift is introduced.

The composed tree's hook/amend and each of the five final full-tree hooks and
normal amendments report0. Whole-range diff validation and P/final tree checks
also report0; no hook or source check was replayed here. Original source-bound
quick evidence above remains attributed to its checked heads. Final Rust
source and the pure-fixture files retain their recorded committed blobs, but
this fact does not establish package, pure-evaluation, MSRV or VM equivalence
for the rewritten head. There is no final-head execution or qualification claim.

## Remaining review and evidence limits

- The original whole-product57 review is accepted only at a9. Root owns the
  mandatory final review assignment on this complete59 inventory. The reviewer
  must assess the final series/diff, fold and updated migration conclusion;
  this inventory is not that independent review.
- No active VM/source-reuse logs were observed. Earlier source/derivation,
  package, smoke, shell and guest results retain their actual inputs and sources.
  Tree equality alone does not authorize their reuse for the new final head.
- Historical c412 MSRV evidence covers7c only. The attributed Rust1.95 checks
  above do not establish MSRV coverage for privacy's new production Rust or for
  all later test source. No final compiler/package/VM conclusion is inferred;
  root owns any affected verification and qualification release.

No publication, default-branch integration, deployment or session lifecycle
action was performed or authorized by preparing this inventory. Root owns
tracking, final review disposition, publication and integration approvals.
