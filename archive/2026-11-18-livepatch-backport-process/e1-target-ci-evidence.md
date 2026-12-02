# E1/E2 affected-target CI evidence

## Scope and authority

- Package: E1 affected-target normal CI and its user-approved E2 consolidation,
  owned by `implementer1`.
- Accepted design: `design.md`, E1 section beginning at line 1386; accepted input
  digest `12525de98c9b56196d7619d3b5d5cfc148eeae16dd9547797ca4504eecdd9f30`.
  Architect clarification later replaced the non-composable test-shell prefix
  with the existing `boot.postBootCommands` boundary and forced no-reboot guest
  termination on refusal.
- Application parent at implementation start:
  `8b2a582315d642fbc912fb3d9a05f7793d4ca58d`.
- Historical initial E1 application receipt:
  `72e9b0205ef546838bfa848df8525117e43d1052`, with exact parent
  `e870e7e3c724e936fae03ac520698a8a1e24499d`, subject
  `ci: test affected livepatch targets`, and diffstat 1,361 insertions and 3
  deletions. That pre-consolidation commit contained only the eleven assigned
  application paths; it is not the current branch head or current E1 commit.
- Historical clean E1 head before E2:
  `b123ff9133a67743bf5b1439e0530116b579ee7a`, tree
  `c244dbd07df76c17315454264bf667006165c1b5`. The corrected E1 content is
  folded into logical commit
  `e73bc78d77bb0587e0ec00cc60f4446cb4daab98`, parent
  `518fbb419c41f8911ae8fbd243fe174e2cb208e4`, with the original subject
  `ci: test affected livepatch targets`. The worktree and index were empty at
  that boundary; the current clean E2 head is recorded below.
- Bound session was verified from the canonical tracking directory with both
  environment markers absent and `dev-session current` returning
  `2026-11-18-livepatch-backport-process`. The saved roster retained
  `implementer1`, workspace-write access, Daybreak and xhigh effort.
- Under the original E1 package, no runner, osvm, local action, other workflow,
  catalog, payload, profile, production configuration, lifecycle or deployment
  interface was changed. E2 later changed only its explicitly owned standalone
  livepatch workflows and retained the other boundaries.

## Historical E1 contract before E2 consolidation

`tools/livepatch/discover.sh` now accepts one optional selection mode:

- `--changed-paths FILE` recognizes only numbered batch paths, rejects malformed
  batch-looking paths and ignores unrelated paths; or
- repeatable `--kernel-version VERSION`, rejecting invalid, duplicate or absent
  exact targets.

Selection occurs after canonical plan evaluation. It retains each selected set
and its complete ordered members, then subsets releases, rows, coverage and the
qualification matrix by selected set IDs and recomputes every count and the
dormant flag. No selector leaves the original plan bytes unchanged. An
unrelated changed-path file produces a valid dormant empty plan.

Normal CI retains its existing latest-stable build and ordinary test jobs. The
new affected-target jobs resolve and retain the exact comparison range and
changed-path digest, capture and verify all selected predecessors after the
default jobs pass, then run one serial ordinary-suite matrix row per selected
kernel. The test result artifact retains the selected plan, capture,
verification and complete script inventory.

All three jobs reuse the workspace helper's admitted `discover`, `capture` and
`results` kinds. Run ID, attempt and the helper's random suffix keep their
directories isolated; no new workspace lifecycle interface was added.

The regression guest configuration forces ordinary machines to the selected
native kernel unless a test deliberately uses a stronger kernel override. It
requires the configured module outputs to equal the captured producer/module
paths for every ordered member. The production manager loads the full stack at
boot. A `lib.mkAfter` stage-2 gate then verifies the native module tree, tip
release, exact captured module hashes, unique sysfs/livepatch membership,
enabled/transition/replace state and the manager's exact captured inventory.
Only success creates the root-owned mode-0400 `/run` marker. Refusal records the
console reason, calls `reboot -f` and cannot return to stage 2; QEMU's existing
no-reboot behavior terminates the test before runit or a test shell starts.

`tests/make-test.nix` derives one inherited metadata decision for every script
when the regression test config is selected. A script is eligible only when it
has at least one direct-boot vpsAdminOS machine and every vpsAdminOS machine
contains the evaluated sentinel. Other scripts receive a derived
`no-vpsadminos`, `firmware-boot` or `configuration-bypassed` reason. The three
accepted livepatch-state fixtures omit the regression configuration during
their own machine evaluation and retain an explicit fixture reason.

## Historical E1 focused checks

- `bash -n` passed for the selector implementation and regression.
- ShellCheck from the exact locked nixpkgs revision
  `e4bae1bd10c9c57b2cf517953ab70060a828ee6f` passed for both shell files.
- Nix parsing passed for every changed Nix file and `flake.nix`.
- Nixfmt passed from the clean B4 toolchain flake at
  `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`.
- Ruby/Psych parsed `.github/workflows/ci.yml`; Actionlint from the exact locked
  nixpkgs revision above passed.
- Official upstream Git tag refs were verified read-only before retaining the
  existing action versions:
  - `actions/checkout@v7` -> `3d3c42e5aac5ba805825da76410c181273ba90b1`;
  - `actions/upload-artifact@v7` -> `cf430e030ddbb5b0abf93d22962f4752f3646cd9`;
  - `actions/download-artifact@v7` -> `37930b1c2abaa49bbe596cd826c3c89aef350131`.
- `checks.x86_64-linux.livepatch-discover-selector` passed. It covers exact
  no-filter byte identity, unrelated/dormant selection, one and two kernels,
  complete predecessor retention, manual selection, duplicate/absent/malformed
  targets, conflicting selectors and closed counts.
- A dry graph for `checks.x86_64-linux.livepatch-regression` contained only two
  synthetic module fixtures, generated manager/uname/gate inputs and the check;
  it contained no native kernel, kpatch or real livepatch producer.
- `checks.x86_64-linux.livepatch-regression` passed at
  `/nix/store/0kmcj5lgdrbaixp7xi1j2fd03iqj6003-livepatch-regression-interface-check`.
  It accepts the ordered two-member contract and rejects wrong set, missing
  predecessor and producer mismatch at evaluation. Its generated gate accepts
  the valid state, rejects missing predecessor, transition, wrong kernel and
  wrong module hash states, proves the marker is not reused after `/run` is
  recreated, and checks the refusal's reboot/non-returning source path.
- The initial loader-order assertion records the gate as a `mkAfter` definition
  (`order` priority 1500). A focused `lib.evalModules` check using the clean B4
  input produced `automatic-loader\nregression-gate`, proving the ordinary
  priority definition precedes the gate. The source check also places stage 2's
  post-boot hook before `exec runit`. At that historical implementation
  boundary the final flake rerun was blocked by peer-owned, not-yet-committed
  catalog files. H1 now contains the coherent catalog; the final current-head
  rerun is still pending below.

## Historical E1 verification boundary before E2

- At that historical boundary, the clean complete intended source existed at
  H1 above, including E1 and
  catalog stages `.1` through `.4`. Its literal ordinary-`ci`
  eligible/excluded inventory and representative derivation graph are the next
  read-only cells and are not yet claimed complete. They use the canonical
  selected plan and a disposable, conspicuously non-artifact input derived
  from that actual set and evaluated producer/module/module-name topology.
  That input proves only metadata partition and topology; it must never enter
  capture, verification, runtime, retention or qualification evidence.
- Before whole-branch review, the representative eligible case is limited to
  derivation evaluation and dry-graph inspection. Actual prebuild, producer and
  module byte/hash verification and runtime work wait for the first
  authoritative capture after review at the same head. A head change requires
  the affected checks and review to repeat.
- No VM, aggregate producer, full qualification campaign, GitHub CI, push,
  deployment or rollout was run. The generated refusal path has focused
  synthetic proof; the existing QEMU no-reboot boundary still needs the planned
  post-review direct VM evidence.
- Selected affected-target plans are set subsets, not byte-equal full plans.
  Every selected set preserves the authoritative source revision, target and
  ordered member/release/producer/module/hash identities. Capture and verify use
  those unchanged members, so the ordinary lane cannot substitute a per-test
  equivalent producer.

## Final quick-check input identity

The clean complete pre-review source is current application H1
`b123ff9133a67743bf5b1439e0530116b579ee7a`, tree
`c244dbd07df76c17315454264bf667006165c1b5`, with an empty porcelain status.
Its exact direct-evaluation source-topology receipt is
`.e1-final-h1-topology-exact.iYt212/` under this session, with these SHA-256
values:

- `plan.json`: `0359915fc62da2efc9a283dac99fbb3473d02a70e23e5af277ab5a3e7ccbf3e2`;
- `matrix.json`: `c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`;
- `catalog.json`: `57ad8f7b4c15cbb0034cdac403769635a288946252255f15c62fd50622d771ab`;
- `producers.tsv`: `88f16f98f47f8320714245d72bf2f33e6f952cfc698c73290a9576811dc6bf60`;
  and
- `source-input-binding.tsv`:
  `1d4520ed615361a2da781201d5b2482d9d605c45dad72db22dc56b77022e0758`.

The source binding records flake-lock SHA-256
`4f8f32c0c2dd374b2982e360ba34b7645691d6b2f46e290f36910c14ab2bb030`
and native source `1dfea587406b7dd79973831d1677fb2418e5e9aa`. The plan contains one
`6.12.113.4` set with ordered `.1`, `.2`, `.3`, `.4` members, 38 active
oracles, 76 coverage tuples, 8 generic tuples and 84 rows.

The receipt reproduces owner0's exact H20db method: direct
`nix eval --json .#livepatchQualification.x86_64-linux`, `jq '.matrix'`,
direct batch-catalog evaluation and four package `drvPath`/`outPath`
evaluations. It completed once in 37 seconds and did not realize a producer.
An earlier disposable attempt used `discover.sh`; it was interrupted as soon
as the exact-command distinction arrived, its remaining evaluation processes
were terminated and joined, and its partial output is excluded from every H1
reproduction claim.

The H1 plan differs from the historical H20db plan only in `sourceRevision`.
The matrix and catalog match byte-for-byte, normalized plan/count/member-order
comparisons are empty, and all four producer derivation/output tuples match
the H20db `producers.tsv` literally. The old H20db ignored evaluation input and
capture-shaped fixture remain historical diagnostic inputs only; their hashes
are `fa846a1a4cf09a85ee01f144087f61109dc5acc81c377f55b4d9092a3d0fcb4d`
and `3a00167f5b713b0bd20d333c33383babafade6603181b4c005976e75f663ddae`.
The fresh H1 fixture has not yet been generated. Every such fixture must carry
the invalid marker `NON_ARTIFACT_EVALUATION_ONLY_NO_MODULE_BYTES` and must
never be passed to capture, verification, runtime, retention or qualification
paths.

The uncertain-duration final batch is owned by one fresh GPT-6 Luna/low
verification watcher. The installed policy source is
`config/agent-teams.nix` at workspace commit
`fcbed7990960a914eae2241a39dce9ef989bccc0`, file SHA-256
`acce62d51bae4686c86c1d0e8532bed7e47f0c9e3026d046095718cf1702ef89`,
with full-access execution and no approval prompts. The parent retains
diagnosis and acceptance ownership.

The watcher's canonical tracking-directory identity check returned the exact
session slug. Its first and only launched command was the ignored wrapper
`run-e1-final-checks.sh`, SHA-256
`01e010a8d7b93ee409af1f9a9a54849b6a1a762ffbad5edb255093dad594614e`,
at the head and tree above. It failed with exit status 1 after 11.96 seconds
(the wrapper recorded 13 wall-clock seconds), after all six frozen input hashes
passed and before any graph or check build. No operation-owned process or tool
session remained.

The preserved `tests-meta.log` records infinite recursion while evaluating
`cgroups/devices-v1`. The production module system tried to resolve the
declared optional argument `livepatchRegressionTest` through
`config._module.args` while the regression decision itself required `config`.
The earlier direct-import synthetic check supplied this private argument and
therefore did not exercise this module-argument path. The full inventory output
is empty, no partition claim is made, and remaining checks wait for an assigned
bounded correction and refreshed clean head.

The assigned first correction removed `livepatchRegressionTest` from the
declared module arguments and read the direct-import fixture from the bound
argument set instead. It passed scoped parse, pinned-B4 Nixfmt and whitespace
checks, but the exact dirty-source `cgroups/devices-v1` module-system diagnostic
still failed. Its empty JSON has SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` and its
log has SHA-256
`e83593112d1702b9afe2312a33d5766d43b810c3fd924f4e520f5e8c81c33431`.
The recursion moved to the standard `config` module argument: top-level
config-dependent assertions are forced before the module can contribute its
unconditional definitions to the module fixpoint. This dirty diagnostic is not
final-head evidence. No commit, history rewrite, inventory, graph or check run
followed; the one-file partial change remains unstaged pending scope direction.

The accepted delayed-validation refinement also passed scoped parse, pinned-B4
Nixfmt and whitespace checks, but failed the first required real metadata case.
`cgroups/devices-v1` produced empty JSON and a log with SHA-256
`eb64fff0786ab80c79f0449eca67dd9f5477258e25b48b6e2fd0d3d4c8a65fbc`.
The condition `validatedKernelMatches` forced `configValidation`, which forced
`config.system.build.livePatchModules`; that producer set depends on
`services.live-patches.enable`, supplied inside the block guarded by the same
condition. The trace therefore reached `environment.etc`, `system.build`, the
livepatch service module and `services.live-patches.enable` before reporting a
condition/content recursion. `rtnl-watchdog` and every broader cell remained
unrun. The index is empty and the single-file diff remains unstaged pending a
revised one-file design.

The superseding fixpoint split at design digest
`14622ea1d6863f571c7f133271cfd011ab6375e1613b3ef9dd8fbaa2796dfed8`
moves only the unchanged priority-60 livepatch service policy into a third
`mkIf kernelMatches` element. The validated sentinel, inventory, gate and
post-boot content remain the second element. Scoped Nix parsing, pinned-B4
Nixfmt and whitespace checks pass for this exact one-file diff. A fresh
installed-policy Luna/low watcher then ran only the required dirty-source
`cgroups/devices-v1` metadata case. It exited 1 after about 5.1 seconds before
producing metadata: Nix reported that store source path
`ydj4rymwcyzd682kd0iz5n0clvwfk0rl-7a1qazqnjxksfsambziwvyjpycngmyw6-source`
was not valid while evaluating the livepatch service definitions. The empty
JSON has SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`;
`diagnostic3-cgroups-devices-v1.log` is 1,234 bytes with SHA-256
`e69f95dda157c6d3a68dcac9313a6f1fd45287d61bbca327e6f2c3670d962c33`.
This is neither a successful eligibility result nor another recursion result.
The watcher joined cleanly and left no operation-owned process. Per the
stop-first rule, `rtnl-watchdog`, inventory and broader checks did not run; the
single application-file diff remains unstaged with an empty index.

One retained `--show-trace` rerun narrowed that input failure without changing
source. Its empty JSON again has SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`;
`diagnostic3-fulltrace-cgroups-devices-v1.log` is 51,076 bytes with SHA-256
`163171bd41cd0fb435886dce3c423404176730b87a9c989160e409dbbea2038d`.
The trace introduces the invalid path at `os/packages/linux/generic.nix:197`,
where `buildPackages.path` supplies NixOS' `kernel_config.nix`. The valid source
`/nix/store/7a1qazqnjxksfsambziwvyjpycngmyw6-source` is the root locked
Nixpkgs input at revision `f68407657ad294471eb4b2e65d193df26edf729f`.
Its NAR hash is
`sha256-E+XLAfnC7+bdr4qlEgRv6cdGmiqTU5oeFNKCha7epqQ=`, exactly the
`flake.lock` value, and it has no references. `nix store add-path --dry-run` on
that source deterministically names the missing copied/path input
`/nix/store/ydj4rymwcyzd682kd0iz5n0clvwfk0rl-7a1qazqnjxksfsambziwvyjpycngmyw6-source`.
This proves the repair input and content before materialization; it is not a
revision change or a replacement source.

One fresh Luna/low watcher materialized that exact copied/path input through
`nix store add-path`; it completed in 17.772 seconds. Its 84-byte stdout is the
predicted path above and has SHA-256
`d8f83d4dc6bf9a604fb3dd27f8a25dbaa035508e3edcbfc8cc91026869543037`;
stderr is empty. The realized source remains content-identical to the locked
input with NAR hash
`sha256-E+XLAfnC7+bdr4qlEgRv6cdGmiqTU5oeFNKCha7epqQ=`. No cache,
revision, lock file or application source changed.

With that exact input restored, the required targeted cases pass in order.
`cgroups/devices-v1` exited 0 in 12 seconds and reports
`livepatch-regression = eligible` with reason `eligible`; its 463-byte JSON has
SHA-256
`2382761647070594e56281c6d785abc320dccead20aa1d32c66248ad440c29d5`
and its log is empty. `rtnl-watchdog` then exited 0 in 8 seconds and reports
`livepatch-regression = excluded` with reason `configuration-bypassed`; its
492-byte JSON has SHA-256
`f85716837c6af0f21fb7f8eafdbf3211c657821656233bdf1fe2d45ac1d572d8`
and its log is empty. Disposable wrappers are
`run-targeted-cgroups-restored.sh` (SHA-256
`14c5f9ad0f23087bfdea10559cb06fba303718d265022efc808c3652f8cf1403`)
and `run-targeted-rtnl-restored.sh` (SHA-256
`86b61645a743f46109b6ba56b9f04efda124bf7d799e427f6ef6b4a7d7e4e57d`).
Each evaluation ran once. Three additional fresh watchers stopped before
evaluation on conservative preflight/tooling checks, so they produced no
duplicate operation. Every watcher is terminal and no operation-owned process
remains. These are still dirty-source diagnostics, not clean-final-head or
artifact evidence.

## Final H1 inventory attempt

At clean H1, exact producer evaluation produced
`evaluated-producers.json` with SHA-256
`3a1cc5f93b4790eb63ca1bbd224510fd63b3a88f1d5d6b9ba5c627b2429fe0d8`.
Its four derivation/output tuples match the canonical topology receipt
literally. The fresh capture-shaped input has SHA-256
`e15231223993f09aa523d652aea49fd5407bb8256fee2ff4343dc0ee38288458`.
It binds H1 and all four ordered members, uses
`NON_ARTIFACT_EVALUATION_ONLY_NO_MODULE_BYTES` for every module hash, and was
never passed to capture, verification, runtime, retention or qualification.

The first full metadata inventory attempt exited before producing JSON because
the exact copied Nixpkgs source path was no longer valid while evaluating
`osctl/ct-mounts`. The empty JSON has SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`;
the preserved `tests-meta.failed-unrooted.log` has SHA-256
`cc36f62c9576c74dc37cf2e4c7c525f9b882129ef167427645d5ce8aafdff476`.
The path had previously been valid but had no GC root and was observed invalid
afterwards. Collection by ordinary GC is the bounded explanation inferred from
those facts; no direct GC journal proof was found or claimed.

The same locked source was materialized again and registered through a
Nix-managed indirect root at
`.e1-final-h1-check.M7GaFY/locked-nixpkgs-source-root`. It resolves to
`/nix/store/ydj4rymwcyzd682kd0iz5n0clvwfk0rl-7a1qazqnjxksfsambziwvyjpycngmyw6-source`,
whose NAR hash remains
`sha256-E+XLAfnC7+bdr4qlEgRv6cdGmiqTU5oeFNKCha7epqQ=`. The
materialization stdout and root receipt have SHA-256 values
`d8f83d4dc6bf9a604fb3dd27f8a25dbaa035508e3edcbfc8cc91026869543037`
and `a6772e5547b0466d7d826f6d68ec5c5850e7b652b0b8deb05d78d9c4c4613fd4`.
Both logs are empty. Read-only path metadata still reports that exact NAR and
the root remains valid.

The one authorized rooted inventory retry progressed past the input failure
but stopped while evaluating `zfs/boot-modes`: its matching target kernel has a
configured livepatch member whose producer identity does not satisfy
`membersMatch`. The assertion at
`tests/configs/vpsadminos/livepatch-regression.nix:69` failed before metadata
JSON was emitted. The empty JSON retains the SHA-256 above; the new
`tests-meta.log` is 1,429 bytes with SHA-256
`992a43a73bf8c9062551145f41816c7351b38a10a4279c6ad90afd7e24b70cf4`.
This is a new configuration/eligibility interface, not an input-retention
failure. No literal inventory, representative graph or final focused-check
result is claimed. All watchers and read-only hash processes are terminal;
the H1 worktree and index remain clean.

## Documentation fidelity

The lead completed the required main writing pass with
`vpsfree-user-facing-writing` and `humanizer-en`. The accepted subsection is
`Regression tests on the livepatch target` in `docs/os/livepatches/process.md`.
Its selected-subset identity wording matches the architect and D5 owner
confirmation above.

## Commit receipt

The exact eleven-path staged set passed `git diff --cached --check` and the
repository's mandatory pre-commit hooks from the clean B4 toolchain flake at
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`: RuboCop and Nixfmt passed. The
commit-time Nixfmt, subject and trailing-period hooks also passed. The message
width hook emitted warnings for body lines longer than its preferred 72-column
width; every line remained within the package's required 80-column limit. No
hook was bypassed. Peer-owned page and shared catalog files remained unstaged.

The exact commit boundary is:

- `.github/workflows/ci.yml`;
- `docs/os/livepatches/process.md`;
- `flake.nix`;
- `tests/configs/vpsadminos/livepatch-regression.nix`;
- `tests/make-test.nix`;
- `tests/suite/kernel/livepatch-lifecycle.nix`;
- `tests/suite/kernel/livepatch-set/manager.nix`;
- `tests/suite/system/livepatch-activation.nix`;
- `tests/test-configs/livepatch-regression.nix`;
- `tools/livepatch/discover.sh`; and
- `tools/livepatch/tests/discover-selector.sh`.

That eleven-path receipt and its old 14-ahead branch state are historical.
D5 normalization and `.3`/`.4` catalog work are now present. The final
fixpoint correction changed only
`tests/configs/vpsadminos/livepatch-regression.nix` (17 insertions and 11
deletions relative to H20db). It passed the pinned-B4 pre-commit suite
(RuboCop and Nixfmt) and commit-message hooks. The retained hook log has
SHA-256
`9002433f48994c7fc0a8ac507fb3c33394ded41a98e5358a268d259a18f8f914`;
the temporary fixup commit log has SHA-256
`02a952ea1b35a0795880f08cf3383d1e32ae446a31746fa65257faf08e841515`.

The temporary fixup commit `91eedd42dee031f4f37f71df0d0bcb061dff56d4`
was folded into logical E1 owner
`e73bc78d77bb0587e0ec00cc60f4446cb4daab98` through the normal pinned
Overcommit 0.76 pre-rebase hook. The successful fold log has SHA-256
`2d757b3dec0f611ad6b43b3be5a3601c1fad6dc681bcd8ce60538987bc39b50c`.
The first fold attempt was refused before mutation because it ran outside the
pinned hook environment; the configuration was normally re-signed and the
corrected fold ran inside that environment, with no hook bypass. Dated backup
branch `2026-11-19-livepatch-backport-process-pre-e1-fix` preserves H20db.
The H20db-to-H1 tree delta is exactly the one file above; `git range-diff`
maps the other eight logical commits unchanged.

At that historical E1 boundary, the local branch was clean at H1
`b123ff9133a67743bf5b1439e0530116b579ee7a`, nine commits ahead of and zero
behind the published feature ref
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`. No remote ref contains H1.

## E2 consolidation

The user authorized the conventional one-plan/one-capture consolidation in the
accepted E2 design, `design.md` SHA-256
`d2f44b367304dd27e065a0ed164e444651b21197ce85a4c6893aad9802dd2e17`.
Implementation started from the now-historical clean H2
`481a76bc47345f34194ee8a4e5029c19eaf665b8`, tree
`a57beca1c8949501955b4471f61df19c69d2d4ef`. The final committed E2 head and
local-versus-remote state are recorded in the clean-head receipt below.

The mechanical whole-flake split is recorded under
`.e2-flake-split-eval.VUmwMu`. The root `flake.nix` is 32 lines and imports the
private composition under `nix/flake/`. Public attribute and function shapes
are unchanged, and all four livepatch producer derivation/output paths match
H2 byte for byte. The empty comparison files are `shape.diff` and
`producers.diff`. CI/QEMU derivations that bind the whole source root and the
livepatch checks whose fixtures were deliberately reduced have new derivation
identities; this is not artifact or runtime equivalence evidence.

Normal `.github/workflows/ci.yml` is restored to its pre-E1 two-job body. Its
only E2 additions are trigger paths for the split flake files. The standalone
livepatch workflow now evaluates one canonical plan, derives an affected view,
captures and verifies the selected run plan once, and fans the capture out to
the existing dedicated qualification jobs and one conditional serial ordinary
workload consumer. A push may reuse normal CI only when source, lock, target,
ordered releases, producers, module paths and module names all match. Manual
exact-target dispatches never suppress their ordinary rows. Empty manual input
keeps the full dedicated campaign and produces no affected ordinary row.

The former 1,615-line inline livepatch check is replaced by 52 lines of flake
wiring plus component-local checks. The qualification component keeps fixed
one/two-member planning, development/release aging, actual catalog closure and
full/one-member NFS rendering. It delegates capture, verification and manager
behavior to their existing tests rather than constructing a second audit
schema. The regression component keeps the direct validation and gate cases
and covers the normal-policy auto-load readiness check. It contains no source
or fixture-label greps.

The private normal-coverage evaluator has focused exact-match and mismatch
assertions. A push with an exact tuple produces an empty workload matrix. A
manual run or a changed target, producer, release, module path/name, source
revision or lock identity produces an uncovered row. The evaluator reads the
normal generation's configured outputs; it does not realize or hash a second
module and does not treat kernel-version equality as coverage.

Current cheap checks pass: all changed Nix parses with `nix-instantiate`, the
three workflows parse as YAML, `actionlint` 1.7.12 accepts them, the pinned
Nixfmt 1.5 formatter accepts the changed Nix, and `git diff --check` is clean.
Path-flake evaluation produced the selector, regression and reduced
qualification derivation paths without realizing them. The direct
normal-reference evaluation reports stable kernel `6.12.118`, automatic
loading enabled, and no selected livepatch members, so the current 6.12.113
affected set remains uncovered.

One fresh installed-policy Luna/low watcher ran the dirty-source targeted
metadata script once in 48.6 seconds and exited 0. The retained directory is
`evidence/e2-targeted-metadata/`; its terminal status is SHA-256
`ed163d69a09ddc0ffcbdf126a42d5745a93449fa7a39354788e948b7ac795c04`.
The actual cases classify `cgroups/devices-v1` as eligible and
`rtnl-watchdog`, `zfs/boot-modes`, and both pinned legacy impermanence
generations as excluded for `configuration-bypassed`. The combined decision
JSON is SHA-256
`128cb9ecc75f837170837020d5702bc0d13b9feaaeec93c6e1a41e676af05d15`.
The evaluated plan, producers and explicitly NON-ARTIFACT capture-shaped input
have SHA-256 values
`923e74816eb2ec02a3deb6abb3bd11a0bf6771d3cd2eb20695b56229005b8abe`,
`1ab5861ca09e6031e0dadcf6c4eb27e1bb2d644c4ab451c98275bb887a1f6651`
and
`7695846cbd3836ca1f6c03793658441f6502c06fbcf4702834b6b54e3cf5c049`.
This is metadata evidence from the dirty candidate, not artifact, capture,
runtime or final-clean-head evidence.

The three focused check graphs were admitted before realization. Their closure
lists contain 4,156 paths and no kernel, kpatch or real livepatch producer
match. The retained graph receipts are under `evidence/e2-check-graphs/`; the
root tuple and three path-list SHA-256 values are recorded in its `sha256.txt`.
A fresh Luna/low utility refused the synthetic batch before command execution
because it could not prove its own runtime model metadata. It left no process
or check result. The parent then used the monitor procedure's native fallback
for the exact graph-admitted command.

That first combined build stopped in the regression check, and its log is
preserved as `evidence/e2-synthetic-checks.stderr` with SHA-256
`f8e83ea14701d5b27ba87a8f1286b7f797d2eb96626eac119975c96a9944469b`.
The direct readiness fixture had shallow-merged its manager into
`system.build`, dropping the synthetic module set and therefore deriving an
empty tip. Preserving the module set reached the success path, where the Nix
sandbox correctly refused the production-only root ownership override on a
synthetic `/tmp` marker. The private test injection now omits only that
ownership override; production still emits explicit UID/GID 0 ownership and
both paths retain mode 0400. A final fixture-only correction preserves the
wrong-hash log before the readiness cases recreate their disposable runtime
root. The two intermediate failed logs are
`evidence/e2-regression-check-rerun.stderr` and
`evidence/e2-regression-check-rerun2.stderr`, with SHA-256 values
`6e43b514ae1d428a911a182e058846b6f0d5de88ae79fb1d78c9f5c32147ed37`
and
`b5ca8c5f01b9a96df4d15af22ddd1d8e57a017cc2bf36b58377608f7266cf39d`.
The focused regression rerun then succeeded in four seconds as derivation
`/nix/store/gyp0n3167m8mpndqlrzh5qzai58bnj4z-livepatch-regression-interface-check.drv`.
Its empty stdout and 217-byte build log have SHA-256 values
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`
and
`e43094b402b208865677f460f720b410782945fe2488d0104249d19359f9f998`.

The selector root is realized successfully as
`/nix/store/60gd51xlr561g01vf7cvnih1v1njm51m-livepatch-discover-selector-check.drv`.
The first reduced qualification attempt was not accepted. Its reused 33-test
manager suite passed, but the final qualification derivation
`/nix/store/953wajnsvlm3z5ii0v6p8ly4bpcxqi2v-livepatch-qualification-check.drv`
stopped in the existing `tools/livepatch/tests/verify-capture.sh` workflow
interface check. That test still requires exactly four managed scratch
workspaces for `discover`, `capture`, `qualify` and `results`; the accepted E2
workflow truthfully has a fifth managed `affected-regression` workspace. A
retained `bash -x` diagnosis ends at the exact assertion
`5 -eq 4`. Its trace is
`evidence/e2-qualification-debug/verify-capture-trace.stderr`, SHA-256
`14da5ed00146b7ed949b2bf8f2a239567d2cfec4c6c0ad0e78836217a67b11ce`.
The lead extended E2 ownership narrowly to that workflow-interface test and
identified the underlying product issue: the affected ordinary job used an
unsupported `affected-regression` scratch kind. The GitHub job now uses the
existing supported `results` kind for both prepare and cleanup. The test
requires five exact managed workspaces, four `results` occurrences, two
test-state action pairs and the exact profile and affected ordinary state
wiring. Bash syntax, ShellCheck 0.11 at warning severity, YAML parsing,
Actionlint 1.7.12 and whitespace checks pass for that correction. A direct
trace of the corrected reused test exits 0; its trace is
`evidence/e2-qualification-rerun-debug/verify-capture-trace.stderr`, SHA-256
`11a5990d205aaf869e155907f006b1d19c8dd26cab031e079d9aa7bca8c57e1a`.

The qualification rerun is still not accepted because its next existing
interface test, `tools/livepatch/tests/ci-tool-closure.sh`, retains the old
exact qualification trigger list. The workflow correctly adds
`nix/flake/**`, `tests/test-configs/livepatch-regression.nix` and
`tests/suite/upgrade/impermanence-from-2abbe3cc1c10.nix`; the closure test
stops at the exact expected-versus-actual path-list comparison before its later
checks. The retained trace is
`evidence/e2-qualification-rerun-debug/ci-tool-closure-trace.stderr`, SHA-256
`b4641998c98316634ee6c616925fda1fe8e129ef23f05259e4e7b63bbaf74ab8`.
The lead then extended E2 ownership only to synchronize those three entries in
the expected path list. Bash syntax and whitespace pass. ShellCheck 0.11 still
reports the same normalized warning tuples as H2 (one SC2053 and two SC2034),
so this change adds no warning and does not rewrite unrelated baseline lines.
The required direct test with the current source root and
`/nix/store/ngar6djqadhz52pqfyhkz9qzj4hachrl-livepatch-ci-tools` passes the
closed path list, then stops at the next pre-existing stale assertion: the
workflow has five locked-tool setup steps while the test expects four. Its
input receipt and stderr have SHA-256 values
`ac36d7e51d98b597679939a61a2c0ec7f99965ae7def5784b343c63ad20b75fd`
and
`16652e584f5314b7333e6429c1447117084cb429d452c6588d6108fc1779db78`.
The same static preflight shows the subsequent setup-command count is also
four instead of five, and the two test-state action counts remain one instead
of the settled two. Those assertions are outside the list-only extension. No
qualification-root retry, later assertion or broad check was run; this remains
an explicit ownership decision rather than a removed trigger or bypass.

The lead extended the same bounded synchronization to those four verified
counts. Every profile-state argument, environment, artifact, cleanup, negative
trigger, event, reusable-caller, tool-closure and documentation assertion is
unchanged. The direct closure test now exits 0 in one second. Its input receipt,
stdout and empty stderr have SHA-256 values
`17d12b57ac6ed2574f046f90dd854acf2f1fe3c42777d6373a6db0de660aa993`,
`cf23963eef99252b257ad8d12139e2e5e565874bfb8ec4044ac3b2870a4b7706`
and
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.
The ShellCheck baseline and candidate both exit 1 with the same normalized
SC2053/SC2034 warning tuples; this is explicitly zero new warning delta, not a
clean lint claim.

The refreshed qualification derivation is
`/nix/store/fjj9msb2brcdp7c2p4rd3j12vcda80jy-livepatch-qualification-check.drv`.
Its 1,815-path graph contains no 6.12.113 target kernel, kpatch or real
livepatch producer. The root exits 0 in 161 seconds, including the reused 33
manager tests, which all pass. The empty stdout and 2,389-byte log have
SHA-256 values
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`
and
`cfe1616af134d02b2f002ee8ba59e9484c426dcfc90507d83431bc7af4c2ef12`.

The lead's required writing and fidelity pass was applied verbatim in
`docs/os/livepatches/process.md`, preserving the surrounding capture commands,
links and anchors.

## E2 final clean-head receipt

The complete local feature head is
`d5fb08e773024abd32cd5d98581c3b2cc47744fb`, tree
`37cafe158a84cce65da8285657d8c31a58e6479b`. The worktree and index are empty
and no rebase state remains. The published feature ref is still
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`; E2 has not been pushed.

### Commit and history receipt

The accepted 21-path candidate was committed temporarily as
`803372f39a6dc4106a727230f4127c822eb21901`, with 2,588 insertions and 2,997
deletions. Its tree is byte-identical to the final tree above. The full pinned
B4 pre-commit suite passed RuboCop and Nixfmt in 191 seconds. The commit and
fold both passed the declared pre-commit and commit-message hooks. The
commit-message hook retained only its advisory 72-column warnings; every line
meets the required 80-column limit.

The dated backup branch
`2026-11-19-livepatch-backport-process-pre-e2-fold` preserves H2 exactly at
`481a76bc47345f34194ee8a4e5029c19eaf665b8`. The final logical CI owner is
`3b77937386f388302510b838fd7781dc088dcade`, subject
`ci: simplify livepatch regression coverage`. It contains the final
standalone/shared-capture design, normal-policy readiness check, closed
ordinary inventory and modular flake construction. Range-diff maps the later
assembly and request-socket commits unchanged:

- `13d651bd1` = `48e95088b` (`livepatch: assemble 6.12.113.2 candidate`);
- `481a76bc4` = `d5fb08e77` (`livepatch: add staged request-socket fixes`).

The complete range-diff is `evidence/e2-fold.range-diff`, SHA-256
`f951809c31710ed5e814bd942eb562e5c69d4af9f71709093fc77210f5ba0d51`.
The H2-to-final source delta is exactly the accepted 21 paths. It changes no
lock, native pin, payload, fix descriptor, oracle or migration.

### Final topology and public interface

The fresh canonical topology is retained under
`.e2-final-topology.d5fb08e7/`. Its exact source binding is the final head and
tree above, flake-lock SHA-256
`4f8f32c0c2dd374b2982e360ba34b7645691d6b2f46e290f36910c14ab2bb030`
and native source
`1dfea587406b7dd79973831d1677fb2418e5e9aa`. A fresh Luna/low watcher ran the
direct canonical evaluation once in 51 seconds. No producer was realized by
that evaluation.

The final topology hashes are:

- `plan.json`: `94dcff3683cc86291e26e6e2e30719853159608447893f37684ac7454831b056`;
- `matrix.json`: `c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`;
- `catalog.json`: `57ad8f7b4c15cbb0034cdac403769635a288946252255f15c62fd50622d771ab`;
- `producers.tsv`: `88f16f98f47f8320714245d72bf2f33e6f952cfc698c73290a9576811dc6bf60`;
- `source-input-binding.tsv`:
  `583bdfae91e4569b67f0e50480295cc092a3eda3d50f981b48fcb75b8d76bdce`.

The matrix, catalog and all four producer derivation/output tuples match H2
byte for byte. Removing only `sourceRevision` makes the H2 and final plans
identical. The final plan contains the one `6.12.113.4` set with ordered `.1`,
`.2`, `.3`, `.4` members, 38 active oracles, 76 coverage tuples, 8 generic
profile/platform tuples and 84 rows.

The fresh public flake shape matches the accepted pre-split baseline exactly.
Its normalized JSON SHA-256 is
`0512912453fc950001169f763bb389112eded1e2dbba5039f99a5b6d4f68117d`
and `final-public-shape.diff` is empty. The first evidence wrapper incorrectly
tested the three NixOS configuration outputs with `builtins.isAttrs`; those
outputs are present but are not attrsets at this evaluation boundary. The
failed six-second diff is preserved as `final-public-shape.failed.diff`,
SHA-256
`c27f03301345cdf2db6e1626f75758c7f7125ce209d23a12d30f8cda3e802fc9`.
Replacing only those wrapper probes with exact `hasAttr` checks passed in
eight seconds. No product source changed.

### Final metadata inventory

The exact locked Nixpkgs source remains rooted at
`.e1-final-h2-check.ZAT8b5/locked-nixpkgs-source-root`, pointing to
`/nix/store/ydj4rymwcyzd682kd0iz5n0clvwfk0rl-7a1qazqnjxksfsambziwvyjpycngmyw6-source`
with the retained NAR identity. A fresh Luna/low watcher ran the complete final
metadata inventory once in 464 seconds. Both metadata evaluation logs are
empty.

The evaluated producer receipt is
`.e2-final-check.d5fb08e7/evaluated-producers.json`, SHA-256
`be0bf116d81ce0feee2013722592d3497f40ed2c88a4546d86f3d0268b282577`.
The disposable capture-shaped input has SHA-256
`c44c4b75e53153983506f15ae17fc4048d5a3272f7a931114e479421fd3b8ef3`.
It carries `NON_ARTIFACT_EVALUATION_ONLY`, the invalid module-hash marker
`NON_ARTIFACT_EVALUATION_ONLY_NO_MODULE_BYTES`, the one canonical target ID
and all four exact producer/module/module-name paths. It was used only for
metadata evaluation and was never passed to capture, verification, runtime,
retention or qualification.

The normal reference was evaluated twice at this same clean head. The two
files are byte-identical, each with SHA-256
`bd48a90bca15fe862836abcf9601a328fc9a6a4422c00e684f7f32b866b11f2f`.
They record stable kernel `6.12.118`, automatic loading enabled, the exact
source/lock identity and no selected livepatch members. The current 6.12.113
set therefore remains uncovered; version equality was not used.

The full ordinary-`ci` inventory contains 324 unique rows: 311 eligible and
13 excluded. Every row has a nonempty status and reason. The complete eligible
and excluded lists are retained under `.e2-final-check.d5fb08e7/`; the excluded
rows are:

- `driver/nixos`: `no-vpsadminos`;
- `driver/parallel-test-scripts#a` and `#b`: `firmware-boot`;
- `ebpf-livepatch`: `no-vpsadminos`;
- `kernel/livepatch-set@production-manager-private-stack`:
  `fixture:production-manager`;
- `osctl/nfs-cancellation`, `rtnl-watchdog`, both
  `upgrade/impermanence-from-2abbe3cc1c10` generations and `zfs/boot-modes`:
  `configuration-bypassed`;
- `system/install` and `system/install-zfs`: `firmware-boot`;
- `system/livepatch-activation`: `fixture:activation-policy`.

The inventory JSON SHA-256 is
`b564095ff90b844f629ea87463574127cd78be360c378021230005b6051e7d02`.
The normal unfiltered stable-`ci` list and regression list are byte-identical,
with SHA-256
`9bf408f4447087a39eb606367f5bef7d81733a9e95dd2803302d30d7767b8965`.
The extra eligible filter therefore applies only to the affected-target row
and does not shrink normal CI.

### Representative graph and final focused checks

The deterministic smallest eligible representative is `kernel/namespaces`.
Its evaluated test JSON derivation is
`/nix/store/l0pksgglghpkpn7l4imdscm4yd09hc1j-os-test-kernel-namespaces.json.drv`.
The 4,549-path dry graph, SHA-256
`491b9fad23fbc5298ab8d1f703c9effe1eb053e94a285222c50a2fe6dce82bb9`,
contains the expected 6.12.113 target kernel and all four configured producer
derivations. The graph was inspected only; no prebuild or test derivation was
realized. Producer `.1` output was already present from earlier session work;
outputs `.2`, `.3` and `.4` remained absent after this check.

The final focused graph roots are:

- selector:
  `/nix/store/60gd51xlr561g01vf7cvnih1v1njm51m-livepatch-discover-selector-check.drv`;
- regression:
  `/nix/store/gyp0n3167m8mpndqlrzh5qzai58bnj4z-livepatch-regression-interface-check.drv`;
- qualification:
  `/nix/store/yck8w7b1yyqbjp1wdm50cvhw3sv6p8qn-livepatch-qualification-check.drv`.

Their graphs contain no target kernel, kpatch build or exact real producer.
The qualification graph contains only its named synthetic failure fixtures.
A fresh Luna/low watcher ran the exact admitted batch in 158 seconds. Selector
passed in 2 seconds, regression in 3 seconds and qualification in 153 seconds;
the qualification check's 33 reused manager tests all passed. The final outputs
are respectively:

- `/nix/store/rkdnmcy0czvgkmvk9lbyyr74kpbd8466-livepatch-discover-selector-check`;
- `/nix/store/gjpcjp3mxwnm87zbdnhk2rmbfyxdrw98-livepatch-regression-interface-check`;
- `/nix/store/gw4cl22fp40q3linqd1f66d91r2ix2qh-livepatch-qualification-check`.

Every native watcher used the installed GPT-6 Luna/low utility policy, stayed
within one operation and reported no surviving cell or process. The topology,
inventory, representative-graph, public-shape and focused-graph/check
operations are all terminal. The corrected public-shape wrapper was a known
eight-second inline check after preserving the failed wrapper output.

### Remaining gates

E2 final quick checks are complete. They establish source/topology,
count-closed metadata, public-output shape, dry-graph admission and synthetic
interface behavior only. They do not establish producer/module bytes, physical
capture, verification after transfer, prebuild, VM boot/reboot behavior,
GitHub workflow success or production safety. No native kernel, real producer,
physical capture, VM, GitHub CI, push, integration, deployment or lifecycle
action was launched by E2. Mandatory whole-branch independent review and the
later explicitly released artifact/long-campaign phases remain lead-owned.

## Current-lock quick CI receipt

The bounded current-lock batch is tied to clean application head
`72aa80b9b9b7d865e7ca416d5022d71e88724799`, tree
`9553c3433bdc6832aac893bc0cc4aa12f1c08d8e` and `flake.lock` SHA-256
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`.
The saved live roster at revision 50 identifies implementer1 as
`gpt-daybreak-blue-latest`/xhigh with workspace-write access. An earlier
checkpoint incorrectly reported the separate installed-preset model; that was
a reporting error only, and no member setting or source was changed.

The accepted canonical source topology is
`.d5-artifact-status-docs.f37451a.eXTTt7/topology/`. Its plan, matrix,
catalog, producer and source-binding SHA-256 values are respectively
`e6601fde86d86c714c7be79746a9b31e54bcb9c59f3ffc2c5a0dfb2c4deabf2e`,
`67533feb36b72992d1f955211b2a164d1d65a10b41a050ea1c0e409fc08a499d`,
`10530e2672f51a8d06bb2d4659bb44db17a9926082334ffd6f301ba8a33957cf`,
`601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`
and
`2b6ffc8c8c940ba5ad6fa94471b5287a1cdda1b8d6b83a512ce619150d09d26d`.
It retains the one `6.12.113.4` set and ordered `.1` through `.4` members.

The exact locked Nixpkgs revision is
`3457b69ac4aba6d9ea9a743370af160fb502db29`, NAR hash
`sha256-Obi0Kr71SBfU9aaDxSncVRT4wYTjLzjMyCmmuC2XGd0=`. The current batch
uses the ordinary Nix-managed root
`.e2-current-lock-quick.72aa80b9/locked-nixpkgs-source-root`, which resolves
to the verified copied source
`/nix/store/fx88pywm2sgaxnhzkr4j08jzgclj8qgy-1d7gcx83cpb9mvsglqpz358cz20dpwav-source`.

The selector and regression derivations are byte-identical to the retained
successful E2 inputs:

- `/nix/store/60gd51xlr561g01vf7cvnih1v1njm51m-livepatch-discover-selector-check.drv`;
- `/nix/store/gyp0n3167m8mpndqlrzh5qzai58bnj4z-livepatch-regression-interface-check.drv`.

Their prior successful receipts therefore apply to those unchanged
derivations; the batch did not rerun them. The qualification derivation changed
to
`/nix/store/8dy233z1fr144lkpcmxn1aagiplnps27-livepatch-qualification-check.drv`.
Its 1,815-path dry graph, SHA-256
`1e22fc1ed6e85f57120f5e8051aac611973723eca273669b05f0de6d2ecd4a38`,
contains only the existing component and synthetic qualification fixtures, not
the configured target kernel, kpatch or a real producer.

One fresh installed-policy Luna/low watcher ran the related batch once. The
metadata inventory completed successfully in 428 seconds. Its conspicuous
evaluation-only fixture has SHA-256
`2a922de207ddf5cb7e8d5240ea7dba7d5e4665f963b4ca9b34a342e37b5620d9`,
is bound to this head and the actual evaluated target ID, and retains both
`NON_ARTIFACT_EVALUATION_ONLY` markers. It was not passed to capture,
verification, runtime, retention or qualification.

Both normal references are byte-identical, SHA-256
`0ec303de9b5be4a343007ba577b4307cbcbd1b6d00cdce6417bfd9fea02a6867`.
They record stable kernel `6.12.118`, automatic loading enabled, no selected
members and the exact current head and lock. The ordinary inventory remains
byte-identical to the accepted E2 inventory: 324 unique rows, 311 eligible and
13 excluded with the same five derived reason groups and literal excluded
list. The normal and regression unfiltered lists are also byte-identical,
SHA-256
`9bf408f4447087a39eb606367f5bef7d81733a9e95dd2803302d30d7767b8965`.
There are no unclassified rows or selection mismatches.

The representative remains `kernel/namespaces`. Its current-lock dry graph
has 4,549 paths, SHA-256
`41a50a2ad91b58f510017569fc296365c47b6c94f6173bf437a767b6717b6141`,
and contains the exact current `.1` through `.4` producer derivations. It was
inspected without realizing the test or prebuilding any input.

The batch then stopped at the first failure. Realizing only the admitted
qualification check exited 1 before running the check because Nix could no
longer obtain its derivation:
`failed to obtain derivation of ...8dy233z...-livepatch-qualification-check.drv`.
That derivation had been available for the earlier dry-graph query, but the
receipt does not establish why it later became unavailable; no GC cause is
claimed. The retained stderr has SHA-256
`ee1322f1c634315fe61186a6060c816dc5115051882b4fa6c840d14d5c3b2131`.
This is an input-retention failure before test execution, not a qualification
test result. No retry, alternate input or source edit followed.

The watcher, wrapper and all inspection commands are terminal, with no owned
process or tool session left running. The application worktree and index remain
clean at the tested head. This batch launched no native kernel, kpatch or real
producer build, capture, prebuild, VM, GitHub CI, push, integration, deployment
or lifecycle action. A later documentation-only wording correction is outside
this tested source revision and does not relabel these results.

### Final-source qualification closure

The final documentation-only source is clean head
`abc86902f487e385f8194654d2632ed4c0a13052`, tree
`a64e709121c0d139b2e60c5ddc0433c4cf5789d1`. Its canonical plan is
`.d5-doc-review-fix.72aa80b.C8XmuE/final-topology/plan.json`, SHA-256
`0bc7fbe9627365662eb751483a730f6baf4b8ffa18fc3db9add7ae040b28f825`.
The plan differs from the H72 plan only in `sourceRevision`; the lock, native
source, catalog, matrix and four producer/input identities are unchanged. The
successful H72 inventory, normal-reference, selector and regression receipts
remain bound to H72 and are reused through that explicit equivalence rather
than relabeled as final-source runs.

The final qualification check was instantiated through
`nix-instantiate --add-root`, without realizing it during preflight. Its exact
derivation and output are:

- `/nix/store/jc3841z9vrilxzccixjvxhvr6qjnbh7b-livepatch-qualification-check.drv`;
- `/nix/store/ypaq7kq404a4r4glh4nhbim359v908xw-livepatch-qualification-check`.

The derivation has a managed root at
`.e2-final-qualification.abc86902/qualification.drv-root`. Its changed
entire-source input,
`/nix/store/2w1qpd0c2iyv4qw6v0c1y1pazlrwmk37-a1gi9jyij16m8nhmi2jzmbi43x659b57-source`,
has a separate managed root at
`.e2-final-qualification.abc86902/application-source-root`. The current copied
Nixpkgs source remains rooted by the H72 receipt. All three paths were valid
before and after the graph query, so the earlier unrooted-derivation failure
mode was not repeated.

The final qualification graph contains 1,815 paths, SHA-256
`9adc20a0d46d8efb9a0526388e4fb9c85f0ea7286d138568c3ed51df880511bb`.
Its H72 difference is the final entire-source input plus the derived plan and
check identities. It contains the established component and synthetic failure
fixtures and no configured/native target kernel, kpatch or real livepatch
producer.

The first fresh watcher stopped before the verification command because it
attempted its session lookup from the application worktree. It ran no check and
left no process. A second fresh installed-policy Luna/low watcher verified the
session from the canonical tracking directory and ran the exact rooted check
once. It exited 0 in 149 seconds; all 33 manager tests passed. The output is
rooted at `.e2-final-qualification.abc86902/qualification-result-root`.
Standard output and error have SHA-256 values
`98e8ce5c983c69a82c7295797722d6878c8260489269e305a7c9f9fd9a10005b`
and
`88a20965778f2a0cc47638f50552777a92fd45e8b8d88d5bb910ba58aee84502`.
The latter includes the expected synthetic failure-path messages before the
terminal `Ran 33 tests ... OK` result.

The derivation, entire-source and result roots remain valid. Both watchers,
the preflight commands and the check command are terminal, with no owned
process or tool session left running. The final application worktree and index
are clean. No native kernel, kpatch, real producer, module, capture, prebuild,
VM, GitHub CI, publication, integration, deployment or lifecycle action was
launched by this closure check.

## Exact push-range recovery follow-up

GitHub Actions qualification run `44868529062`, attempt 1, failed before
discovery or capture at published head
`abc86902f487e385f8194654d2632ed4c0a13052`. The checkout did not contain the
exact nonzero push-before commit
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`, and the range step exited 128 at
`git cat-file`. The retained log
`.ci-abc86902/qualification-attempt1-failed.log` has SHA-256
`eab73a6bd4562233bb24def5de27e34604befeedccae43702d66ab226466c7c9`.

The bounded correction changes only `.github/workflows/livepatch.yml` and
`tools/livepatch/tests/verify-capture.sh`. A nonzero push-before object that is
absent locally is fetched by its exact object ID from `origin`, without tags
and at depth one, and then passes through the existing exact commit validation
and diff. The all-zero new-branch and manual paths are unchanged. A genuinely
unavailable object still fails before a receipt or plan can succeed; no
merge-base, default-branch or empty-path fallback was added.

The required actual-Git fixture exposed a separate pre-existing receipt defect:
the compact jq object expression ignored the shell-supplied jq variables and
emitted five null fields. The preserved null receipt is
`.e2-push-range.abc86902/pre-fix-null-range.json`, SHA-256
`5cb19e24ba2aa63b39bc4946cc735a0f1bd21c6f641b9bcabb8b2b7507ba1f3a`.
The same workflow block now binds `event`, `base`, `head`, `sourceRevision` and
`changedPathsSha256` explicitly without changing their names or schema.

The extracted workflow shell has SHA-256
`29a1941947dbb29afdf795e8f04323be54547dc7135542b59f4b309186ee91e2`.
The disposable real-Git fixture passed all five cases:

- an old non-ancestor commit absent from the runner but retrievable from the
  fixture origin produced the exact `old.txt` and `new.txt` paths and retained
  the exact old base, rewritten head, source revision and path digest;
- an ordinary locally known base produced only `known.txt`;
- an all-zero before value retained the default-branch merge-base behavior and
  produced only `feature.txt`;
- manual dispatch produced an empty changed-path set with base, head and source
  revision equal to the checked-out head;
- an unavailable 40-hex object failed at the exact fetch and produced neither a
  successful receipt nor plan input.

The force-push path file has SHA-256
`9edd0f1d65b71bd9878ab8dca8606a01e4328647b30daa869b89245c453f957f`.
The fixture script has SHA-256
`1c0c748e2134d91b07e79b4f05770a6fccfb5d37617787b195d2edf2cc1a749b`
and exited 0. Bash syntax, ShellCheck 0.11.0, actionlint 1.7.12 and cached
whitespace checks passed before commit. The mandatory clean-B4 pre-commit hook
passed Nixfmt and RuboCop in 191 seconds; commit hooks also passed without a
bypass.

The checked two-path candidate was first committed as
`27c90979f3c2aa21a8770674c28fbdfe500abc12` and then folded into the existing
unpublished logical E2 owner. The resulting owner is
`87a3926dd0fc99f0c62eaf1e7b040f557cdb2818`. The final local head is
`0b8da6020d35ebf6899c244bf623d2d7726a24d5`, tree
`602e6e21ed6b87b7d0ac35397876096b49ba361f`, and the dated backup
`2026-11-21-livepatch-backport-process-pre-range-fix` retains the published
`abc86902` head. The final tree equals the pre-fold candidate. The old-to-final
patch has SHA-256
`be10d98ca11251b68e47b2c96f77c5296bb8daf1f32f20b585cc83916d53a77e`
and names exactly the two owned files. Range-diff records the first seven
commits and all four commits after the E2 owner as patch-equivalent; only that
owner changed. The range-diff has SHA-256
`cb565c3eaee902bd11bddd0656095060e23c3b64699f3cba22ba027b9ac1becf`.
There are no migrations. The local branch is intentionally unpublished and is
five commits ahead and five behind the still-published `abc86902` feature ref.

### Final affected-check result

At the clean final head, the exact qualification derivation is
`/nix/store/8awd13aza6167ygjjd0hcvciivmhg2gx-livepatch-qualification-check.drv`.
Its copied entire-source input is
`/nix/store/8a229xliakmxnblqvl33ivba1q3qnxsr-ryf51cdidsmcm729x0gmpqlzj01asdhs-source`.
Both have valid ordinary Nix-managed roots under
`.e2-push-range.abc86902/final-check/`. The admitted dry graph contains 1,815
paths and has SHA-256
`58c12778f370db5c645f59526cd92e9463089a6ced2ad38152a25abfda354e3d`.
It contains the existing component and synthetic fixtures, not a configured or
native target kernel, kpatch, QEMU, vpsAdminOS build or real livepatch producer.

One fresh installed-policy Luna/low watcher ran the exact rooted check once.
The 33 manager tests completed successfully in 132.390 seconds. The enclosing
Nix check then failed with `grep: Invalid back reference` in the newly added
static workflow assertion, so no result root was created. The captured Nix
status is 1 after 148 seconds and the retained log has SHA-256
`42e69f6be4cdcb4abfadec62365b6db24343f573db055b5dba49f73797ea3393`.
The watcher's outer login shell subsequently reported exit 127 from an
unbound-variable error in `/etc/bash_logout`; that later environment error does
not replace the already captured Nix status or turn the check into a pass.

This was the first final-check failure. No retry or source change followed it
until the lead released the narrow test-only continuation recorded below. The
watcher, Nix command and all inspection commands were terminal, and no native
kernel, kpatch, real producer, module, capture, prebuild, VM, GitHub CI rerun,
push, integration, deployment or lifecycle action had been launched.

### Mapping assertion correction and closure

The correction changes only the newly added assertion in
`tools/livepatch/tests/verify-capture.sh`. Each of the five known mappings is
matched literally as `"${field}: \$${field}"`, avoiding shell PID expansion
without dropping the exact field-to-variable check. The workflow, its fetch
logic, explicit jq mappings and the previously passing actual-Git fixture are
unchanged. Final source SHA-256 values are
`97cc058f626a391e244203d9af627a217254d3698b55b6eb5ad0514ad537f880`
for the workflow and
`58632d9c65ef68125cc1c10c5d23d2d9b7e4b8013c3806d278811aebbd8b28c2`
for the verifier test.

The existing verifier ran directly with the same Bash, result verifier,
capture, profile, workspace and workflow inputs used by the Nix check. The real
workflow passed in 9 seconds. A disposable copy missing `event: $event` and a
copy changing `base: $base` to `base: $head` each failed in 9 seconds. The
positive log has SHA-256
`955e6a02b6e8dfdce0369d1fcd11b271fe7e3ec107963bd415fcdeed229caf0a`;
both negative status files record exit 1. Bash syntax, ShellCheck 0.11.0 and
whitespace checks also passed.

The mandatory clean-B4 pre-commit hook passed RuboCop and Nixfmt in 188
seconds. A temporary fixup commit passed its pre-commit and commit-message
hooks, then was autosquashed into the logical E2 owner. The resulting owner is
`57b7ea4d5b387f44c0ea8211b9f056ad410ea67b`. The final local head is
`5c2bf6bee1b81326236e6a201a58002e19ed52a3`, tree
`cb1f9b37c2dea96748ad2585f4782c653291f757`. The backup
`2026-11-21-livepatch-backport-process-pre-assertion-fix` retains the failed
`0b8da602` head, while the earlier backup retains published `abc86902`.

The final tree equals the staged candidate tree. The published-to-final diff
still names exactly the workflow and verifier test. Range-diff from the failed
head records only the literal assertion correction in the E2 owner; the first
seven commits and all four later commits remain patch-equivalent. The final
binding, final series, range-diff and published-to-final patch have SHA-256
values
`0bdc977444ea111e4eb618f14df2d15a796c04291a28b5ff4fe802a3149fd096`,
`fb9070765d11063f17d6b19ab94053822759591f90f20b6f341576e585a339de`,
`1612f418be95630cda7d120c68b3b5632b1e490ad69f6eec51c9a8ae2ae22eff`
and
`8e946889915e91d6448497043e2e0cd4edac62fc527288de025f48dd4cc31163`
respectively. There are no migrations.

The final check used derivation
`/nix/store/ladpyigw4x3bz8xaqibwlrb744j0diwr-livepatch-qualification-check.drv`,
entire-source input
`/nix/store/91b9v6pvcxjk11a7fg6kqkrvzcrhdch7-wfn7k1mmqcxndrgy2rhmf07dhwrzshdf-source`
and result
`/nix/store/kna75qmiwd4a3pf0bwdl7jw652pb4hik-livepatch-qualification-check`.
Each exact path has a valid ordinary Nix-managed root under
`.e2-push-range.abc86902/assertion-fix/final-check/`.

There were three evidence-wrapper corrections, all preserved. The first used
the legacy `nix-instantiate . -A` form and failed immediately because this is a
flake-only repository. The second used `nix-store --realise` while trying to
root the `.drv`; that command actually launched the one authorized final check
before the new graph receipt had been written. A generic path-input
`builtins.getFlake` derivation root did not equal the tested Git-flake
derivation and was rejected. The exact revision-qualified Git-flake root then
matched the tested derivation byte-for-byte. No alternate derivation was built
or accepted.

This caused a verification-order deviation: the check began before its new
graph was inspected, rather than after admission. It was not run a second time.
The post-run graph has 1,815 paths and SHA-256
`efead0618264648f24d2bfeda14f8e47e33d04fcb5130dc9931d7de276ab287b`.
Its eight-line difference from the already admitted failed-head graph consists
only of the old/new entire source, verifier script, derived actual plan and
check derivation identities. It contains no configured 6.12.113 kernel,
kpatch, real livepatch producer, QEMU or vpsAdminOS build. This post-run proof
does not erase the ordering deviation; it establishes the actual graph that
was executed.

The exact Nix check exited 0. Its result records `livepatch capture verifier
matrix passed` and `ci-tool-closure: accepted`; the unchanged manager suite
also reports 33 tests passing in 132.087 seconds. The build log and status have
SHA-256 values
`37925b1f1fd8d2f495ba60f225be255729ff69e5e426d797d16a077bd1673fdc`
and
`ed163d69a09ddc0ffcbdf126a42d5745a93449fa7a39354788e948b7ac795c04`.
One fresh installed-policy Luna/low watcher observed the already-running exact
command without relaunching it. The watcher, command and all follow-up receipt
queries are terminal.

The final application worktree and index are clean. The local branch remains
intentionally unpublished and is five commits ahead and five behind the
published `abc86902` feature ref. No GitHub rerun or dispatch, native kernel,
kpatch, real producer, module, capture, prebuild, VM, push, integration,
deployment or lifecycle action was launched. Affected independent review and
any later publication remain lead-owned.

## E3 cross-runner store transport

The E3 change starts from clean published application head
`5c2bf6bee1b81326236e6a201a58002e19ed52a3`, tree
`cb1f9b37c2dea96748ad2585f4782c653291f757`. Its exclusive source boundary is
`.github/workflows/livepatch.yml`,
`tools/livepatch/tests/verify-capture.sh` and
`docs/os/livepatches/process.md`. The application index remains empty.

After the existing local capture verification, the capture job now requires
the ordered producer list to contain exactly `capturedMembers` unique paths
and requires the union of their local recursive closures to equal the union of
the capture's recorded requisites. It copies those exact closures with the
existing signed-cache SSH convention and points successive generations of the
branch's distinct `-livepatch` profile at each producer in release order.
Before ordinary coverage or capture upload, the job requires the public
recursive path set to equal the recorded closure, verifies every remote path
against the configured public key, compares each local and public producer's
NAR hash, NAR size, references and deriver, and hashes the complete local and
public top-producer NAR streams. Consumers retain the exact capture,
`fallback false` realisation and existing verification commands.

The focused verifier fixture now makes the captured producer unavailable to
the fake consumer store and requires a nonzero verifier status with an empty
receipt. It retains all existing malformed evidence, product, closure and
workflow-interface refusals. Static checks also bind local verification before
publication, publication before coverage and artifact exposure, producer and
requisite count closure, signed-cache copy, ordered retention and public NAR
proof.

The disposable transport evidence is under
`.e3-transport.zdhnaE/`. Two distinct signed producer objects were copied
from an isolated source store through a local binary cache into a separate
consumer store. Exact NAR metadata matched, signature verification passed and
the complete top NAR stream matched. The same profile retained two generations
whose links point to the two different producers. An uncached third producer
failed, and a byte-corrupted cached NAR failed in a fresh consumer store.
The summary, generation list, generation links, missing-cache error and
corrupt-cache error have SHA-256 values
`4ae92a4a6be68b92b67c16c8e4128f28eb1930f523da29d7ca971d648c6e07fc`,
`ec25c635c2fce42f8df67073a32c816213510c4e228bf05751157bbdd0882a05`,
`4b012ce9c9c71368a4d9ded46b3094503e9ce31401ca94e08ca39fd2f949e8af`,
`5d8d5ecfac29393f123e1d6f3ecaf2cbf89bc7fa146f5ef4b9d723b4a11e8220`
and
`8f1dc11cb855f6ee2d1202cf43516e9c07f89680ecb70a685c82caf4bc67944e`.
The first corruption attempt appended bytes after a valid uncompressed NAR;
Nix accepted the valid stream and ignored the trailing bytes. That evidence
wrapper was rejected. The accepted negative changes a byte inside the NAR and
is the result recorded above.

The current candidate's canonical plan is byte-identical to the exact
5c plan, SHA-256
`6a7afaba9e141118052a20bead3de35373939c780955d9541201fb0bad88591f`.
An exact Git-flake comparison at 5c and the dirty three-path candidate shows
identical release, producer attribute, module name, input digest, target ID,
producer derivation and producer output for all four members. The comparison
JSON is
`.e3-candidate-topology.1IVm3W/producer-identities.json`, SHA-256
`9ddcecf7e609b6e4f82a221985b1a3ef8d192e1d89dc174e75701592b3c11afc`.
No producer was realised.

The existing verifier test passes directly. Bash syntax, YAML parsing,
Actionlint 1.7.12, ShellCheck 0.11.0 with the established literal-pattern and
subshell informational exclusions, and whitespace checks pass. A disposable
candidate qualification derivation was rooted before its 1,815-path graph was
admitted. One fresh Luna/low watcher ran that exact derivation: all 33 tests
passed in 148.968 seconds. The watcher, command and tool session are terminal.

The mandatory clean-B4 pre-commit hook passed RuboCop and Nixfmt. The temporary
amend commit passed Nixfmt and the repository commit-message hooks, then was
autosquashed into the unpublished logical E2 owner. An initial ambient rebase
attempt was refused before mutation because its Overcommit configuration was
unsigned; the declared clean-B4 environment completed the rebase. The logical
owner is now
`c85fc02b81cf73e519e7f5b4d0ff9851858ed8bc`. The final clean head is
`0091e151a68006100e5db3d129db838a03645b1b`, tree
`0079fc16f3f39475b19b6f22a52d5b1f8c7df449`. The dated backup
`2026-11-21-livepatch-backport-process-pre-e3-store-transport` retains the
published head. The final tree equals the staged candidate, the
published-to-final diff names exactly the three owned files and has SHA-256
`4b2ab98f4e9c872db860a64443dd4fc4bb2c52f59dfc4d2dc85efd8a40415fed`.
The other eleven commits are patch-equivalent. Final series and range-diff
receipts have SHA-256 values
`91322b240e9a265f1e6c4f0ec01a6e9cdc8de133f6a689a8789fe93d3d14e9fc`
and
`c8721a349bc99b1dabde235c36cc4ba5eb035e9c4b53e6777a7e5021c13a86c0`.
There are no migrations.

At the clean final head, the canonical plan has SHA-256
`a7759db14be2d7fa22c5087ae0c24a37f1b3bc26e69ecd898b7c13ed17246c2e`
and source revision `0091e151a68006100e5db3d129db838a03645b1b`. Removing only
that source-revision field leaves the exact 5c plan. Matrix and four-producer
identity files have SHA-256 values
`c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`
and
`ef4b2fe17372f9dfd9c5292f0c36a2994c88d060abd18573efcfce81d7b5ecdb`.
All four release, attribute, module, input-digest, target, derivation and output
tuples equal 5c; no producer was realised.

The clean-head qualification derivation is
`/nix/store/q9l2yhp42mfrb9phqpsjh68y2lk6arcs-livepatch-qualification-check.drv`.
Its exact source and derivation are rooted. Its 1,815-path graph has SHA-256
`99e7f033d7765535342c4ef690434cfe5e25d5e5a4a5cc3e5fd6b33006689de1`;
relative to the passing candidate it replaces only the actual-plan and top
check derivations and contains no configured/native 6.12.113 kernel, kpatch,
real livepatch producer or QEMU path. A second fresh Luna/low watcher ran the
one required clean-head check. It exited 0 in 150.543 seconds with all 33 tests
passing. Standard output and error have SHA-256 values
`6db762610985c1e82e4fd2083d9af39077192c21433d4b0ff6e2524baab92e62`
and
`30dff2ee9ee47ae7e26550062bdb24ff91026acdc7a3053c4831656b7ccc8021`.
The result remains rooted and both watchers and all owned commands are
terminal.

The final application worktree and index are clean. The local branch is five
commits ahead and five behind the still-published 5c feature ref. This package
did not publish to the production cache, build a native kernel, kpatch or real
producer, create a physical capture, run a VM or campaign, push, integrate,
deploy or perform a lifecycle action. The first real capture job must still
prove public signed availability for all four captured producer closures before
dependent jobs run. Independent affected review, publication and the combined
campaign remain lead-owned.

## Published ordinary CI attempt 1 preparation failure

This read-only diagnosis covers published clean head
`0091e151a68006100e5db3d129db838a03645b1b`, run `44889191328`, attempt 1,
workflow `162100852` and failed job `136806094159`. The saved terminal-job
receipt, artifact listing, artifact archive and job log have SHA-256 values
`b2f9ad49f2cc0f1f09a64e301eff7b5c10b24c74fdc534e7b8ab7ac87a05c437`,
`4d316f81955b47446de436ac4168e9a594e96acf7d17b423cf681068a1571d31`,
`4b79383ad9268b4c7d00470c501a30c65ffc0d87fee2e56c6279ee2119c724a9`
and
`896397a5452fa76cba4acab67cdbcebc343609a12383c5b75ddd8906345a9b0a`.
They are retained under `.ci-0091e151/ordinary-diagnosis/`. The extracted
`test.log` and prebuild `build.log` have SHA-256 values
`0d411d61c549c11da1ef75cd9bb3f3c1c138e9615d309ad410faf6651dd05ecd`
and
`7952d106e4281b36c81287d1947ae73c171ee50fac981253c3d10382a5cff92c`.

The runner enumerated all 324 ordinary rows, selected 110 test definitions and
failed the single `testBatch` preparation build before producing the manifest
or starting any VM. No individual test case ran or failed. The later `No
completed test results` error is therefore result aggregation after the
preparation failure, not its cause. The prebuild planned 2,524 derivations but
started only 2,463 before Nix stopped scheduling dependencies and let active
jobs drain. Its saved combined log does not contain Nix's derivation-level
failure summary, so it cannot establish an exact failing derivation.

The strongest retained dependency evidence points to the existing i686 static
sysinfo helper chain. The
`zndqjkb71p3rd7kzyw2q82q8yg7q91hl-i686-unknown-linux-musl-nolibc-gcc-15.2.0.drv`
build started and the log ends during its fixup after shrinking `lto1`. Its
downstream full compiler, static musl,
`vfsa3mlhnsvwix2r1yd8rdkwicdq9xni-sysinfo-compat-to-json-static-i686-unknown-linux-musl-1.drv`
and top prebuild manifest never started. Repository source creates that helper
with `pkgs.pkgsi686Linux.pkgsStatic.stdenv` in
`tests/suite/kernel/vpsadminos/common.nix`; it is consumed by the selected
`kernel/loadavg`, `kernel/cpu-view` and `kernel/memory-view` definitions. This
is a medium-confidence localization, not proof of the compiler's underlying
exit reason. The evidence does not distinguish a reproducible Nixpkgs
cross-toolchain problem from a runner/store/environment failure, and contains
no supported OOM, disk or cache-corruption diagnosis.

Two concurrently built NixOS test images also emitted 16,244
`cptofs` `Invalid argument` messages while copying their staging roots. Their
downstream `driver/named-shells` and `driver/nixos` JSON derivations nevertheless
built, so these messages do not explain the terminal Nix exit in this run. They
are a separate image-construction defect worth retaining, especially because
the ordinary selection also includes `driver/named-shells` and
`driver/disk-preservation`, rather than a reason to relabel aggregation as the
primary failure.

The normal CI configuration uses stable kernel `6.12.118`; the registered
livepatch catalog targets `6.12.113`, and the production module filters catalog
entries by the exact configured kernel and module-directory version. The E2
readiness gate additionally requires a nonempty configured release set. It is
therefore dormant in this normal build. Any livepatch-shaped derivations in the
prebuild are existing test fixtures, not normal selected modules. Nothing in
this attempt exercised E2 readiness, E3 transport, capture verification or a
livepatch VM, so it demonstrates no livepatch product regression.

The manual campaign's capture and dedicated qualification paths do not share
this 110-definition normal prebuild. Its affected ordinary row does use
`--prebuild` over the retained eligible ordinary partition, which contains the
same kernel sysinfo definitions and eligible auxiliary-image scenarios. That
row may encounter the same missing compiler/helper path or image defect unless
its runner already has the outputs or the failure was transient. This is a
concrete risk to that ordinary row, not evidence that the capture or dedicated
qualification rows have failed; campaign control remains lead-owned.

The smallest discriminating next check is an exact-source focused prebuild of
`kernel/loadavg` (or one of the two sysinfo view definitions) on a clean runner,
retaining the full Nix builder status and stderr for the bootstrap compiler.
A successful clean-runner build would support a runner/store transient; a
repeated exact derivation failure would move ownership to the pinned Nixpkgs
toolchain/test dependency. The NixOS image issue can be reproduced separately
with `driver/named-shells` if it remains relevant, but is not needed to explain
the present terminal exit. No E2/E3 source fix or architect clarification is
justified before that focused infrastructure check. This diagnosis performed
no source/index/history change, test rerun, VM/build, cache mutation, CI
control, fetch, push or lifecycle action.

### Focused dependency result

The authorized follow-up recovered the exact CI helper derivation from clean
head `0091e151a68006100e5db3d129db838a03645b1b`, tree
`0079fc16f3f39475b19b6f22a52d5b1f8c7df449` and lock SHA-256
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`.
The helper is
`vfsa3mlhnsvwix2r1yd8rdkwicdq9xni-sysinfo-compat-to-json-static-i686-unknown-linux-musl-1.drv`,
identical to the derivation listed in the failed CI prebuild. Its stored C input
and the frozen worktree source are byte-identical, SHA-256
`3ec684922cf6d244208320825e279057d6bdac87f3dbf01fa62b761b08556572`.

Non-realizing GC roots protected the exact helper derivation and clean Git-flake
source before the build. The recursive graph contains 1,019 derivations and has
SHA-256
`e299283e8469e8ced462f0ca2d32f2dc5107ad0706fcef96616c81c3438a1ab2`.
It contains the exact bootstrap compiler, static musl, full cross compiler and
helper chain, along with their declared toolchain inputs. It contains no
configured/native kernel derivation, kpatch, livepatch producer, QEMU, NixOS
test or disk image, squashfs, ZFS or `testBatch`; fixed Linux source and headers
are toolchain inputs. Before execution all four bootstrap-compiler outputs and
the helper output were locally absent, unavailable from both checked binary
caches and had no retained local builder logs. The dry run named three builds
plus 65 substitutions for the bootstrap phase and 14 builds plus 155
substitutions for the whole helper chain.

One fresh Luna/low watcher ran the admitted batch sequentially. The exact
bootstrap compiler built from source with Nix status 0 in 734 seconds. Its four
outputs are valid and rooted. Because that succeeded, the exact remaining
static musl, full cross-compiler and helper chain ran once; the helper output
built from source with Nix status 0 in 784 seconds and is valid and rooted at
`/nix/store/6cikkqrrnhjzwzd694xcks4z0ll9ccwz-sysinfo-compat-to-json-static-i686-unknown-linux-musl-1`.
The batch finished in about 25 minutes with `batch.outcome=passed`. Expected
`patchelf` diagnostics for relocatable and static objects did not fail either
build, and the full logs contain no builder-failure marker. The wrapper's login
shell subsequently returned 127 from an unrelated logout-hook unbound variable;
both recorded Nix statuses, the completed result roots and the batch outcome
precede that shell-only exit. The watcher session and every owned command are
terminal.

The complete focused evidence is under `.e2-sysinfo-dep.IsFY5X/`. Its 29-file
checksum manifest has SHA-256
`6ec37c78b2547a1157b0ac3688a2e52a9d19f2751f8aca7ff7313247dd978aaf`.
The bootstrap command stderr, authoritative Nix log, helper command stderr and
authoritative Nix log have SHA-256 values
`b4592358a7334a905e06d9a48bd826ae47cb86bb15c78d42d07887b29530ec62`,
`3565c274ab5b8ef626b5279259e98799a0556bf9606aa9a094e7acea823a0727`,
`4f11ae1c08df4ea4900540f3d5e8c66d1845cf8f5c7e71a5db05422c4d2e6aa3`
and
`80b133be5b2d2f695d66e63d306807e8c3f6166eb73e18ad848bb422c418756f`.

This focused success weakens the earlier zndq localization: neither the exact
bootstrap compiler nor the exact helper dependency is deterministically broken
at the frozen source and lock. It does not prove that the old CI runner had a
transient failure because the focused local store, machine and concurrency
differ from CI. The independent manual affected-target job `136818265705` in
run `44889580909` also passed capture verification and then failed preparation
before any completed result on runner 1, selecting 98 definitions including the
same sysinfo rows. Its terminal receipt and job log have SHA-256 values
`218cea48c301ee7bc4d5434da43be17be0792bd18f0f41acf75bc90bd6c41c25`
and
`8e070f8b9c1d5614a47a9540d1bae132d67576fab9faa9cb1f31462fcd043b56`.
Together with the earlier 110-definition failure on runner 3, this supports a
shared broad `testBatch` preparation or CI-environment problem, but neither
saved job log identifies the failed derivation. It does not implicate E2
readiness, E3 transport, a VM/test case or the separate `cptofs` image issue.

The smallest next step is evidence recovery rather than another build: obtain
the failed derivation and its builder stderr from the already uploaded manual
prebuild artifact or the two runners' Nix daemon logs for the recorded job
intervals. Only that evidence can distinguish another shared dependency from a
concurrency, resource or store failure. No source change, architect decision or
another broad preparation run is justified by the current record. This focused
package made no application/index/history change, remote CI request or control,
cache publication, VM/test execution, fetch, push or lifecycle action.

### Recovered affected-target preparation cause

The already uploaded manual ordinary artifact `14703853606`, named
`os-test-logs-44889580909-1-6.12.113.4`, was downloaded once and verified at
59,918 bytes with the advertised SHA-256
`c730ed942c539c02666f321ee90bd33ee19687d62961bf84a5a34ddff07fce89`.
Its retained artifact listing binds it to run `44889580909`, attempt 1 and
source head `0091e151a68006100e5db3d129db838a03645b1b`; the listing, job receipt and
job log have SHA-256 values
`c9faee5c1ecd086f621f5ff3bc6b4deda0fc1ffe47e3c052eaf2ce38a4b9ed69`,
`218cea48c301ee7bc4d5434da43be17be0792bd18f0f41acf75bc90bd6c41c25`
and
`8e070f8b9c1d5614a47a9540d1bae132d67576fab9faa9cb1f31462fcd043b56`.
The archive had eight safe relative entries. Its extracted prebuild and test
logs have SHA-256 values
`a150bc52b50e040f8bce4416c43a1d436fd41641300689978edc410ee72245cc`
and
`c6a0955df0a0b1b6cc7c3a02d5d0f49e568ebffb0dde9e2e88afd720f11542a0`.

The prebuild log contains the authoritative first failure. Derivation
`/nix/store/blc6k0akq7qninmmavmimljw4v8028xi-vpsadminos-kernel-selftests-6.12.113.drv`
failed with builder status 2 while unpacking exact Linux source
`1dfea587406b7dd79973831d1677fb2418e5e9aa`: its build phase ran
`make -C tools/testing/selftests/vpsadminos`, and make reported that the target
directory does not exist. The resulting dependency failures were the system
path, vpsAdminOS system, `os-test-kernel-vpsadminos-selftests.json` and finally
`os-test-prebuild.json`. No VM or test body started.

The archive also preserves the exact cause's selection context. The captured
plan and capture both bind source revision `0091e151a68006100e5db3d129db838a03645b1b`
to set `6.12.113.4`, native kernel `6.12.113` and the ordered `.1` through `.4`
members. The full ordinary metadata partition remained 324 rows: 311 eligible
and 13 excluded. It classified `kernel/vpsadminos-selftests` as eligible, and
the job's 98-test list passed that exact row to `testBatch`.

Repository source explains the deterministic mismatch. The test derives its
selftests from `config.boot.kernelPackage.src` and explicitly enables the
unstable kernel because the selected 6.18 source owns the downstream
`tools/testing/selftests/vpsadminos` directory. The livepatch regression module
overrides `boot.kernelVersion` to the selected target and still admits this
machine. The frozen `1dfea587...` target source has no such directory. This is
a high-confidence affected-target eligibility/configuration defect, not a
cache, resource or runner failure and not a defect in the captured livepatch
modules.

The normal ordinary run is distinct. It also selected
`kernel/vpsadminos-selftests`, but its retained build log shows the test using
Linux `a770f5086fc500ca258852aea1cb3e209a342d2b` and successfully installing
`vpsadminos-kernel-selftests-6.18.49`. Its log still ends with only
`Preparation build failed (1)` after unrelated concurrent work and contains no
derivation-level failure summary. The manual cause therefore does not explain
the normal run, while it conclusively supersedes the prior zndq localization
for the manual run. The original runner's exact cause remains unavailable in
the uploaded evidence; no runner access was needed or attempted after the
manual artifact supplied its causal stderr.

The smallest product correction is to preserve the selftest's owning 6.18
source contract and classify it truthfully as configuration-bypassed for a
6.12.113 affected-target row, at the test/config metadata boundary rather than
by a workflow name exception. Whether that should be an explicit intentional
fixture label or a stronger owning kernel selection needs the existing E2
architect to settle, because it changes one row of the approved ordinary
partition. A focused metadata check should then require that row to be excluded
while normal CI still selects and builds its 6.18 source. The separate normal
prebuild still needs its own retained Nix failure summary or bounded runner
daemon evidence before any source fix is proposed for it. The `cptofs` messages
remain unrelated: neither run's current evidence connects them to this exact
selftest derivation failure.

This evidence recovery performed no source/index/history edit, evaluation,
build, test, VM, cache mutation, CI control, fetch, push, runner access or
lifecycle action. The application worktree remained clean at the published
head throughout.

### Recovered original normal-CI infrastructure cause

The original normal run has a separate, authoritative cause. Read-only access
to the recorded runner `gh-runner3.int.vpsadminos.org` used the existing
root/admin-key and known-host configuration from the runner's owning repository.
In the exact job interval, Nix daemon PID `1230414` crashed twice at
`2026-11-21T10:36:57.552–553Z` with
`nix::SysError: error: write of 65536 bytes: Disk quota exceeded`. Its retained
stack passes through `nix::ArchiveCompressionSink::callback_write` and
`nix::LogFile::~LogFile`. TestRunner reported `Preparation build failed (1)`
21 seconds later, and the runner recorded job `136806094159` failed at
`10:37:28.857Z`.

This is high-confidence runner/store-log quota failure evidence, not a source
or toolchain derivation failure. The kernel journal for the same interval has
no matching OOM, killed-process, I/O-error, corruption or no-space record. The
daemon record does not name the particular derivation whose log was being
finalized, and the job's temporary state and prebuild root were no longer
retained. The exact failing derivation is therefore unavailable, but it is not
needed to distinguish this incident from the manual run's deterministic missing
selftest directory.

The runner's configured GC policy explains the resource boundary. It runs only
at or above 75% store use and defers whenever a Runner.Worker job is active. The
runner journal records `/nix/store` at 71% at both `09:30:29Z` and `09:40:29Z`,
so GC skipped immediately before the job began at `09:42:36Z`. After the job,
the next completed collection deleted 38,376 store paths and reported 235.0 GiB
freed at `10:56:50Z`. This establishes inadequate pre-job store headroom for
the broad preparation, without attributing the failure to the last interleaved
zndq, squashfs or `cptofs` output.

The missing client-side cause is also explained. TestRunner's `NixCli#run!`
already redirects both `nix-build` stdout and stderr to `build.log`, waits for
the exact process status and appends the observed exit status; existing unit
tests cover that status/signal path. The causal exception occurred inside the
daemon while compressing/finalizing a builder log and was written only to the
system journal. The `github-runner` user cannot read that journal under the
current group policy, so the artifact contains the complete client stream but
not the daemon-only crash.

The smallest corrective direction is runner-owned admission headroom: collect
or fail early before marking a job GC-ineligible, using a bound that covers the
ordinary testBatch's store growth. Lowering concurrency or rebuilding a source
dependency does not resolve the retained-output footprint. A future artifact
requirement for daemon-only failures would separately need a narrowly scoped
privileged journal-export contract; splitting TestRunner stdout and stderr
cannot recover an exception the client never received. These are infrastructure
owner decisions, not an E2 application or livepatch-source fix.

The bounded raw receipt is
`.ci-0091e151/ordinary-diagnosis/runner3-normal-failure-recovery.txt`, SHA-256
`b3290d4c2f5b8fa1453d013fb6bdbdfffad5ce002acd91d983ce5117d34a2277`.
It records the exact access route, time bounds, journal lines, retention limits
and command accounting without credentials. One read-only metadata scan was
terminated after its 30-second bound and explicitly reconciled; every owned
command is terminal. This package made no application/index/history edit,
evaluation, build, test, VM, cache/root mutation, CI control, fetch, push,
service change or lifecycle action.

### Pre-publication runner headroom boundary

A read-only pool snapshot ran from `2026-11-21T12:24:03Z` through
`12:24:05Z`. The failed-run authority remains application head
`0091e151a68006100e5db3d129db838a03645b1b`, tree
`0079fc16f3f39475b19b6f22a52d5b1f8c7df449` and lock `c014c39d…`.
The application worktree was clean at read-only candidate head `d74e4bd5…`,
tree `45e6e177…`; its relevant runner labels are unchanged. The inspected
runner-configuration source was clean at `06246b9b…`, tree `2e4c1a26…`.
The deployed GC wrapper on runners 1 through 3 has SHA-256
`89a2fe07db12985b831b1fef80e13777288aa82d488c77c4690229342ef36a25`
and matches that source's lock, active-marker, runner-user, `/nix/store` and
75%-threshold arguments.

Runners 1 through 3 have the default labels used by ordinary self-hosted jobs;
runner 4 is deliberately restricted to `amd-livepatch`. The reachable default
pool was idle: every job marker was absent, every `Runner.Worker` count was
zero, each runner service and GC timer was active, and the latest timer runs
completed successfully. Their effective ZFS-dataset values were:

| Host | Capacity | Used | Free | Latest GC decision |
| --- | ---: | ---: | ---: | --- |
| `gh-runner1` | 352.00 GiB | 40% | 214.09 GiB | 39%, skip |
| `gh-runner2` | 258.50 GiB | 53% | 122.07 GiB | 52%, skip |
| `gh-runner3` | 210.00 GiB | 36% | 135.23 GiB | 35%, skip |

On each host, the store, Nix logs, build directory, `/tmp` and `/var/log`
consume the same dataset quota. Each runner's per-user GC-root and profile
counts were zero. Build-directory entry counts were 8, 0 and 13 respectively;
with no marker or worker, they are observations rather than active-job proof or
deletion authority. The deployed configuration has no explicit `min-free` or
`max-free`. Its ten-minute timer, with up to two minutes randomized delay,
collects only at or above 75% and deliberately defers while a job is active.

This is materially better than the original runner 3 failure boundary. Its
retained pre-job samples were 71% used, which corresponds to about 60.90 GiB
nominally free at the currently visible 210.00 GiB capacity. Runner 3 now has
about 74.33 GiB more than that margin. The later `235.0 GiB freed` line is
logical Nix path accounting and exceeds the physical dataset capacity; it is
not a usable job budget. Because the broad preparation failed before
completion, even today's least-free default-runner value of 122.07 GiB cannot
be presented as a proven completion guarantee.

The existing guarded GC cannot increase headroom at this snapshot: all three
hosts are below its trigger, so it would skip, and after job admission it would
defer. The smallest safe publication boundary is an immediate fresh gate that
requires the selected runners to be idle and their free bytes not to have
regressed from this reviewed snapshot. At or above 75% usage, wait for the
existing guarded collection to finish while idle and recheck. Below 75% but
materially below this snapshot, there is no existing proactive admission path;
an infrastructure owner must choose either a coordinated collection under the
runner lock or a configuration-level minimum-headroom/admission change.

Runner 4 remains the explicit completeness limit. Its configured FQDN failed
local host-key verification once and was not retried or added. The documented
Prometheus endpoint exposes node metrics for runners 1 and 2 only, not runners
3 or 4. A complete auto-publication decision therefore needs an established
runner 4 read or an independent infrastructure-owner headroom attestation for
the AMD lifecycle job. This access limit does not block the narrower conclusion
about the ordinary default pool.

The raw receipt is
`.ci-0091e151/ordinary-diagnosis/runner-headroom-snapshot-2026-11-21.txt`,
SHA-256
`190545c812d9a5af1f4dbe68c1a4e73e3ce7977d1ab307ab99572e57fa4bc2a7`.
It also records the corrected retained-roster projection: revision 50 is
Daybreak/xhigh/workspace-write; the initial contrary result came from projecting
the installed preset catalog, and no setting changed. Every read is terminal.
No GC, root/profile/cache mutation, runner or service change, CI action, build,
evaluation, VM, source/index/history, fetch/push, credential read, deployment or
lifecycle action occurred.

### Runner 4 trusted-route and headroom closure

The earlier runner 4 refusal was a hostname-binding mismatch, not a changed or
untrusted server key. The configuration source at `06246b9b…`, tree
`2e4c1a26…`, names `gh-runner4.int.vpsadminos.org`, address `172.16.4.31`
and the sole GitHub label `amd-livepatch`. DNS resolves that FQDN to the same
address. Effective OpenSSH configuration has no `HostKeyAlias`; the local
known-host file has no FQDN entry but has one already-trusted literal-address
entry with fingerprint `SHA256:Syw3/vVSofZHWlR1SVyX9oE9jJkItd1BluF0QBUk6c4`.
One connection to that explicit configured address succeeded with
`StrictHostKeyChecking=yes`, BatchMode and a ten-second connection timeout. No
trust state changed.

The `2026-11-21T12:32:39Z` snapshot reported system
`qjp2vyi13md39y1dnnl74lp9axmdf30a…` and effective ZFS dataset
`dozer/ct/30102`:

| Host | Capacity | Used | Free | Latest GC decision |
| --- | ---: | ---: | ---: | --- |
| `gh-runner4` | 160.00 GiB | 39% | 98.29 GiB | 38%, skip |

The store, Nix logs, build directory, `/tmp` and `/var/log` share this quota.
The active marker was absent, `Runner.Worker` count was zero, the runner service
and GC timer were active, and the latest GC service result was success/status 0.
Build-directory, per-user runner-root and runner-profile counts were all zero.
There is no explicit `min-free` or `max-free`. The deployed wrapper has SHA-256
`35be75ff14e714a34ebe166a17ec13e7b934c6d6d3c0ee8a92b836e0a5658423`
and execs the same immutable inner GC path as runners 1 through 3.

This closes the access/completeness gap but does not establish a successful AMD
campaign budget. The workflow's serial `amd-livepatch` rows consume the exact
captured/cache producer closures and still create TestRunner VM/result closures.
The retained earlier runner 4 failure stopped before profile or VM preparation
because its producer was unavailable, so it provides no physical high-water
mark. The current 98.29 GiB is observed idle headroom, not a guarantee that the
full AMD lifecycle campaign will fit.

No infrastructure change is indicated by this snapshot. Immediately before
publication, the same trusted address route should require the host to remain
idle and its free bytes not to have materially regressed from 98.29 GiB. At or
above 75% usage, wait for the existing guarded GC while idle and recheck. Below
75% but materially below the reviewed value, the existing policy has no
proactive admission path and the infrastructure owner must decide the next safe
operation.

The ignored, untracked receipt is
`.ci-0091e151/ordinary-diagnosis/runner4-access-headroom-2026-11-21.txt`,
SHA-256
`671a0f3430e331bdd5f76b43b28d676cf9aa23e34bdfd31376a7b9fe36697833`.
All reads are terminal. No key/config mutation, host-key acceptance, GC,
deletion, root/profile/cache write, quota/service/config change, runner action,
Nix evaluation, build, VM, CI action, source/index/history edit, fetch/push,
deployment or lifecycle action occurred.

### CVE-2026-99283 correction and workload-continuity package

The approved conntrack source group is now prepared on an isolated application
topic from exact base `c15a03f1c0cc0af8970d5c6547f051b80f508d3f`, tree
`a8a46b066a6f8057705c7c39c603ab3ba480c532`. The clean final application head
is `3de5cefdb1a9ca6f6ddd8195b1a3ab0080705c52`, tree
`bb152a2f8bf287a6dfe5bf971a932b56ed6f037c`. Its two logical commits are:

- `3a37dc7d832c6a864fae0eeb41d23232c2de7ced`, which completes the selected
  conntrack source group and owns the four fix-local/source-mapping paths;
- `3de5cefdb1a9ca6f6ddd8195b1a3ab0080705c52`, which records the reusable
  user-workload continuity contract in `docs/os/livepatches/process.md`.

The complete base-to-head delta contains exactly five paths, 65 insertions and
8 deletions. Their final SHA-256 values are:

- `c84acf8f9e01cd319eb111d514028d4c5cf69423b1af841870bbdc5eb6ffcad4`
  for `docs/os/livepatches/6.12.113.md`;
- `a7663031e1954d71050b0a7546a597cd3e60183b3a08af998cb87db838bd8bbd`
  for `docs/os/livepatches/process.md`;
- `084d621b5407366063c03fe9245123e8604c3d4804c0fd59f515cf812a45a2c8`
  for the conntrack fix descriptor;
- `870f93cf87f81698313bf0322b81991d8a25c36ff44f0720af28105da3a10fd5`
  for the new canonical payload;
- `a9269c89bf5c5d17ec7d79a37d56a259540dc693987af0fe9d53493bf337b309`
  for release 2's series.

The clean isolated Linux lineage remains based on exact target
`1dfea587406b7dd79973831d1677fb2418e5e9aa`. Commit
`a663d05141b16faa0bbf25691cd1c35ccdb5f5be` applies stable
`4d39a039d0b7737f8475c2431f18572b3b186a3b`; commit
`39af8ab261a29203849dc5e3931a902d91b55c6e` applies stable
`ea9137859d913a21aab5a3fe06414890159793a7`. Its final tree is
`1aecf6ff129d1cc667b37b74cf0118f1e8438135`. The latter stable commit maps to
upstream `73df81b38cb7f70a347a97370386378a86e53019` and first stable release
6.12.117. The new payload is byte-identical to its canonical stable
`format-patch`, has blob `81a4d84bd949296d44674f62297e49ae7fe9a1e4` and stable patch ID
`b04c3bda21594a0d3a34b8bc4f29a8c71c0937e7`. Applying the existing payload
followed by the new payload to the exact target passed with zero fuzz and
whitespace errors, and the resulting file is byte-identical to the isolated
Linux tip. The effective fix remains the one replacement
`nf_conntrack_tcp_packet@0`; the later hunk repairs the earlier fix's behavior
when the configured ESTABLISHED timeout is below UNACK.

The approved design correction is also exact. The existing ordinary conntrack
helper and validator are byte-identical to base, with SHA-256 values
`f0c8af8f15c402d7160ba42f1556ab3c03b97e8c72b55e11505edaefbf27a7eb`
and `f0e32edb169512d75b8ddcb3f6be1b31ddc4cc1e326dea2eb9b42c20bfaad49e`.
They have no base-to-head delta. The abandoned phase-sensitive Scapy/source
discriminator and its negative fixtures remain ignored historical evidence;
they were not used as release qualification. No defect reproduction, new
marker or phase harness entered executable qualification.

The target page retains the accepted source order, first stable release and
unqualified/unavailable status. The process commit records that user-owned
container and KVM workloads stay running across clean forward and supported
reverse transitions. It does not allow workload reset, restart, recreation or
device denial to substitute for transition proof, and it distinguishes future
prevention from recovery of earlier failures.

Scoped Nix parsing, descriptor/series identity checks, canonical payload and
source-union checks, Nixfmt, validator `bash -n`, whitespace checks and strict
MkDocs all passed. The clean-B4 environment does not declare ShellCheck, so the
attempt to invoke it stopped at tool resolution; no alternate environment or
retry followed. Because the validator is byte-identical to its already accepted
base, the prior exact ShellCheck evidence remains applicable. Both logical
commits passed the installed mandatory pre-commit and commit-message hooks.

Final-H topology evaluation is retained under
`.e1-99283-followup/final-topology/`. Plan matrix, counts and member releases are
byte-identical to the base. Release 1's producer derivation and output are
unchanged, while releases 2 through 4 all have new producer derivation/output
tuples. This is the expected invalidation boundary for the release 2 source
change and its supplied-stack consumers. The final catalog contains one exact
conntrack fix with both patch IDs, the final stable/upstream provenance, the one
function and the unchanged `conntrack-tcp-operation-safety` oracle. The topology
receipt initially stopped because its assertion expected series order from the
catalog's lexically normalized patch-ID list. The completed evaluations were
reused, the receipt assertion was corrected to the catalog contract, and the
executable series order remained independently verified; no evaluation was
repeated.

The only final-source focused qualification is retained under
`.e1-99283-followup/final-qualification-3de5cef/`. Its rooted derivation is
`/nix/store/ddsk579yddhg8h730gyya2ilj37qfnrb-livepatch-qualification-check.drv`,
the rooted exact application source is
`/nix/store/qvlkr9gcpy3yds6hp8vpzycjip6g30q8-source`, and the result is
`/nix/store/drgdmd3djx0l3whrrg8rv9ghkry145aj-livepatch-qualification-check`.
The admitted dry graph contains 2,062 paths and has SHA-256
`7e5ac8306476547ddafdd1b34d9d4603feacbd8f8c87741fa7f62bf571383628`.
It contains the expected synthetic failure fixtures, but none of the exact four
current real producer derivations or outputs, configured Linux 6.12.113, kpatch,
QEMU or a vpsAdminOS system build. The first graph guard incorrectly matched
synthetic `lp_612113` fixture names; it was narrowed to exact real producer paths
before realization. No qualification command ran before this corrected graph
admission.

One fresh installed-policy Luna/low watcher realized that exact rooted check
once. It exited 0 in 158 seconds; all 33 manager tests passed in 138.225 seconds.
The stdout and stderr SHA-256 values are
`a9be017d0217a3f57e792c4cf2c5277d685b113880a597df4610909953cb279f`
and `7cad31bc1c922a4f820739738eedae4f31a2662a6ca06d4aa185ee32ef677796`.
The stderr includes the expected synthetic negative-path messages before the
terminal `Ran 33 tests ... OK`. The watcher and every package-owned command are
terminal. The application and Linux worktrees are clean.

This package did not run a native kernel, kpatch, real producer, CDO, capture,
VM, GitHub CI or cache publication. It did not push either isolated branch,
alter shared main/index/history, deploy, integrate or perform a lifecycle
action. Prior runtime capture remains historical. Actual emitted-module,
framework/import/CRC, complete capture and forward/reverse runtime gates remain
central follow-up work rather than claims of this focused package.

### CVE-2026-99283 history fold and canonical transfer

Before reconstruction, two exact dated local backup refs were created:

- `backup/2026-11-21-livepatch-99283-followup-tested-3de5cef` retains tested
  candidate `3de5cefdb1a9ca6f6ddd8195b1a3ab0080705c52`;
- `backup/2026-11-21-livepatch-backport-process-pre-99283-c15a03f1` retains the
  pre-transfer canonical head
  `c15a03f1c0cc0af8970d5c6547f051b80f508d3f`.

The isolated history was reconstructed from exact base
`30565844b628eda7af39e1f540dee9f05558146c` under the downstream patch-series
policy. The conntrack descriptor and new canonical payload were folded into
the existing network owner, now
`d3f2cd4c99de524a7fc3aea4724a5beed0a68c65`. The executable series entry and
both target-page source-mapping lines were folded into the existing assembly
and page owner, now `b7afd554262c6e774cc8e29611f37b151bb7c990`.
Both amended owners passed their declared pre-commit and commit-message hooks.
The standalone workload-continuity rule remains the final commit,
`b47511e1f4368df367da4ef1e622639f2092687d`, and changes only
`docs/os/livepatches/process.md`.

The complete final 13-commit series is:

| Final commit | Disposition |
| --- | --- |
| `6dd897c18ec0699c3e09e1acbb8dcd5c6742c3a0` | exact original workflow owner |
| `13a894ec2e86343bb282131a877561b792adc0b0` | exact original stacked-catalog owner |
| `88a1080d80a25aea650d5a624c3a9da59d4ef1a4` | exact original BPF owner |
| `e4bb7cd9ec3692ec3b0242b2d688909c30e8a3cc` | exact original storage owner |
| `d3f2cd4c99de524a7fc3aea4724a5beed0a68c65` | revised network owner; folds descriptor and corrective payload |
| `5663cc7bdb7d01c6d553d121ac165e6d36f52165` | core owner; zero-context patch-equivalent |
| `ac32e0220dfc9237ff68a0d655c06c3e4b4cabf6` | qualification owner; zero-context patch-equivalent |
| `bde6fdb462dc7568a77cbeb4b83c599f7b1cdb69` | CI owner; zero-context patch-equivalent |
| `b7afd554262c6e774cc8e29611f37b151bb7c990` | revised assembly owner; folds series and target-page mapping |
| `29ba42655c5614e323b228bc5eb32c803d40b379` | request-socket owner; zero-context patch-equivalent |
| `5992b33efd7eb98e0747fe1286945c9a4a8ff032` | object-inspection owner; zero-context patch-equivalent |
| `bb85bc81278a927d7a65a0b1507d1e6834690d4a` | artifact-status docs owner; zero-context patch-equivalent |
| `b47511e1f4368df367da4ef1e622639f2092687d` | standalone workload-continuity contract; zero-context patch-equivalent |

The obsolete `3a37dc7d…` completion commit was dropped after all of its content
was assigned to the two existing owners. No fixup, squash, WIP or later
completion residue remains. The request-socket replay encountered one page
context conflict because its original patch was authored around the old
conntrack row. Resolving it with the exact request-socket page plus the two
already-approved conntrack lines produced the same zero-context stable patch ID,
`dd0ebbc787f417775e4747d0db78c652e82d125b`, as the original commit. The other
six rewritten but otherwise unrelated commits also have identical
zero-context stable patch IDs. Complete receipts are under
`.e1-99283-followup/history-fold/`; the range-diff SHA-256 is
`8600bfb962b99ac1afe331a0a691fc04d464f45bfade5ddba472115f6ba83a06`.

The final head is `b47511e1f4368df367da4ef1e622639f2092687d`, tree
`bb152a2f8bf287a6dfe5bf971a932b56ed6f037c`. Its tree is exactly equal to the
tested `3de5cef…` tree. Relative to pre-transfer `c15a03f1…`, it still changes
exactly the same five accepted paths with 65 additions and 8 deletions, and all
five SHA-256 values remain unchanged. Both original `4d39a039…` and corrective
`ea913785…` payloads remain in execution order. No schema, migration, persisted
state, lock or native-kernel pin changed.

The first canonical transfer attempt stopped after detaching at `c15a03f1…`
and before the guarded ref update. The hook shell had been invoked from the
tracking directory, so Bundler could not locate the repository Gemfile and the
post-checkout hook refused. The branch ref was still exactly `c15a03f1…`; the
worktree was clean, the unchanged configuration was signed from the actual app
worktree with the declared clean-B4 toolchain, and the old branch was reattached.
The corrected transfer then detached from the actual app worktree, updated the
canonical feature ref only when its old value matched `c15a03f1…`, and
reattached normally. Canonical main and the isolated topic now both point to
`b47511e1…` and are clean. No shared mutation window remains held.

The final plan truthfully names source revision
`b47511e1f4368df367da4ef1e622639f2092687d`. Removing only `sourceRevision`
makes it byte-identical to the tested `3de5cef…` plan. All four producer
derivation/output tuples are byte-identical; their retained tuple file remains
SHA-256 `cc4bb209a715d4e394529e69fd83c81d0db451bfd443d326388b4a35d39a232f`.
The unevaluated final qualification derivation is
`/nix/store/a4lv96skglka0nknzqgfwc8mrp1aq3vf-livepatch-qualification-check.drv`,
instead of tested
`/nix/store/ddsk579yddhg8h730gyya2ilj37qfnrb-livepatch-qualification-check.drv`.
Normalized derivation comparison proves its only input change is the generated
actual-plan derivation/output carrying the new source revision; every component
input remains identical. The 158-second qualification result stays bound to
`3de5cef…` and was not rerun or relabeled.

This reconciliation performed no source-content change, native kernel, kpatch,
producer, CDO, capture, VM, CI, cache publication, remote fetch/push,
integration, deployment or lifecycle action. Both exact backups remain. All
owned commands are terminal, and root retains mandatory review invocation.

## K2 common KVM source and payload preparation

K2 used the accepted KVM implementation design at SHA-256
`2a71f26eccaeb3cd8cbe7a64a13abebca5a1cb699a1aa2bcc2fa344063a7cb94`
and exact-source approval at SHA-256
`3c114bb187f9e697f15ab01b023001b2e548913c21698198e91043b4465972e2`.
The current workload-state contract is
`candidates-kvm-state-contract.md` SHA-256
`acf9a5503b06920fb834be19c33151036e9bd1fa2ea3ea8b12e85ad3dea21583`.
It requires prospective protection for running container-owned KVM guests; this
source-only package does not claim forward or reverse transition safety,
historical-state cleanliness, emitted closure, artifact readiness or runtime
qualification.

The registered source topic `2026-11-21-livepatch-k2-common` starts at Linux
`1dfea587406b7dd79973831d1677fb2418e5e9aa`, tree
`98b471c891dfbc27ef5dcd9d1149f01564bd65b1`. Its final head is
`952185886feb4cf8996a3ef11e9c6a553a86a367`, tree
`5403388ebc6e079c195265155087dfbdca8faeda`. The ordered five-commit source
series is:

| CVE | Stable / upstream / first release | Topic source | Payload |
| --- | --- | --- | --- |
| CVE-2026-64283 | `e4683654881f3303ab286e45df6f91c0675d867c` / `eba85fee7fc6cf28fec38a5bf3c378bef9a79ca6` / `v6.12.114` | `fc5d8ba8804cec7414dc949d093c82e65a115951` | `kvm-guest-memfd-unsigned-bind-range.patch` |
| CVE-2026-64513 | `a7277b66511983b57e345c0fba21f1810fd07c0f` / `bb365a506b1e6fb050c0fceaad354fe395385ef0` / `v6.12.114` | `2825b9a9f2781f5028ad60c4aa300b2989acf188` | `kvm-recompute-cr8-intercept-on-ppr.patch` |
| CVE-2026-99082 | `7fd4e64f4bbc8c35ae8f0d2a1fb5b77a76d5b4fd` / `b3e6212dea2e4328a841ceb37f377583176dc735` / `v6.12.114` | `ec61c7bf7f9e26bc444f95cbc76a1273bf5722c1` | `kvm-use-active-memslots-for-mmio-cache.patch` |
| CVE-2026-98863 | `1e231eedb0c5aafdc8d96a816ec75554aa69004d` / `10180a277549339020b08000206092c07e0bff5a` / `v6.12.117` | `70073d3a8f7b3b47df88f71c1b82f5c7778fe99c` | `kvm-repend-nested-state-pages.patch` |
| CVE-2026-99312 | `f55a3e4e08dc004b4bab7c1e9323d7e7e96e266a` / `c7c288d178cb0b78d3464a616b16b1aa0b316049` / `v6.12.118` | `952185886feb4cf8996a3ef11e9c6a553a86a367` | `kvm-reset-mmu-context-on-init.patch` |

The 64283, 99082, 98863 and 99312 source diffs apply byte-faithfully and
retain their stable patch IDs. The 64513 stable diff did not apply because its
immediate parent `c67494e7fae6541c95b029e427931d8624074c0b` had moved and renamed
`update_cr8_intercept()`. The downstream commit truthfully adapts only the
approved three-site ordering correction to the target's existing helper:
`apic_update_ppr()` recomputes the intercept on the no-deliverable-interrupt
path, `__set_sregs_common()` sets CR8 after the segment state, and
`kvm_vcpu_ioctl_set_lapic()` no longer repeats that recomputation. It does not
move the helper, change its declaration or import the four unapproved refactor
series. The canonical stable patch ID is
`1e5c076a2810961f38fac62028ddf657455874cb`; the truthful adapted payload ID is
`0d3775ea722249a6574dcb4471fd7f53f5efcec5`.

The application topic starts at
`c15a03f1c0cc0af8970d5c6547f051b80f508d3f`, tree
`a8a46b066a6f8057705c7c39c603ab3ba480c532`. Commit
`89073e9a8d72d51334c8b975e2469af3f5d423dc`, tree
`a311048853c2f3b1a44083b53711193636909866`, adds exactly the five owned
payload paths and no descriptor, oracle, shared series, target-page or catalog
file. Their durable identities are:

| Payload | SHA-256 | Git blob | Stable patch ID |
| --- | --- | --- | --- |
| `kvm-guest-memfd-unsigned-bind-range.patch` | `e8cc9ed120fc4010ae0d413b5812e6952549abf94eda018a2a52baab3090bb20` | `091b67c925379ad362c3ddf8461ba133121a7879` | `8b5a9d8f6f4968caad55358c4eec2836617ad619` |
| `kvm-recompute-cr8-intercept-on-ppr.patch` | `5abe56f206b80f4a2814cf606567a390923e12efcca36b85fcf12dbb34a0f9ee` | `036ee5ca004d5e2f7732cb6b9ac7353cfc80099f` | `0d3775ea722249a6574dcb4471fd7f53f5efcec5` |
| `kvm-use-active-memslots-for-mmio-cache.patch` | `c68bd87ea3c7fe99ba50b60019dc80675917fba814b5ddbbd39ab7fdd006a11e` | `88c915bcae6d6d88f9d3006a6b06d842762f9e50` | `78b4a147a718cac14b85769ea4498724555df481` |
| `kvm-repend-nested-state-pages.patch` | `10752689a6f8c0fd8aea602283b8c4eb43c4ef54364f43c1452408807ca9ed3c` | `d8b14e224e74f06d413b42d0bdef2f0e9c0515b1` | `be8ba58d24d4bbbc93af5b95703c24c4758875e8` |
| `kvm-reset-mmu-context-on-init.patch` | `ee2f8ef8a288f187b8ffc8464409ffc74bcbfd3e605365acc966dab85efd3b28` | `e0e68bd7dae2eca7893bfde1ee5e2ffd0403871c` | `7172982e0b411bf5a576823ff45c43a70c4595bb` |

Every committed payload is byte-identical to fresh canonical `git
format-patch -1 --stdout` output from its topic source. Ordered zero-fuzz
application to a temporary index rooted at the exact Linux target produced
tree `5403388ebc6e079c195265155087dfbdca8faeda`, exactly equal to the source
topic tree. Source-contract checks also proved the `kvm_gmem_bind()` header and
implementation use the same `u64` offset type, the old CR8 helper definition
and declaration remain intact, both MMIO-generation reads use the active vCPU
memslots, the nested-page request is re-pended on the failure branch, and INIT
retains the conditional TLB request with an unconditional MMU-context reset.
The 99082 emitted inline caller set remains deliberately unclaimed pending the
later target-bound artifact inspection.

Both topics and indexes are clean. The source topic changes only six expected
Linux paths; the application topic changes only the five payloads above.
Whitespace, canonical-byte, patch-ID, header/API, source-order and final-tree
checks passed. The application commit passed the declared Nixfmt and RuboCop
pre-commit hooks and subject/trailing-period commit-message hooks in the pinned
clean-B4 environment. Its text-width hook warned about two 75-column body
lines but passed; no hook was bypassed. The first commit attempt was refused
before commit because Overcommit updated its hook executable and invalidated
the previous trust signature. The unchanged configuration was re-signed after
that update, the complete pre-commit suite passed, and the normal commit then
succeeded.

No fetch, push, build, Nix evaluation, kernel, kpatch, producer, CDO, QEMU,
VM, capture, runtime, CI, advisory, deployment or lifecycle action occurred.
Descriptor, emitted closure, artifact inspection, transition proof and
qualification remain unreleased later packages. All K2 commands are terminal.

## Reviewer remediation: current artifact status and workload continuity

Reviewer report `c4e0b75a-067a-4f7c-9f47-99283b47511e` identified two target-
page defects: release-2 through release-4 artifact claims predated the second
CVE-2026-99283 payload, and the route-metrics census plus unrestricted
`pivot_root`/NFS pauses conflicted with the workload-continuity contract. The
accepted correction changes only `docs/os/livepatches/6.12.113.md` from exact
old head `b47511e1f4368df367da4ef1e622639f2092687d`, tree
`bb152a2f8bf287a6dfe5bf971a932b56ed6f037c`.

The checked candidate resets current release-2 through release-4 producer and
structured-inspection claims to pending, records the actual 39-payload release-2
series, and retains source/focused-object evidence as expectations rather than
current artifact results. Release 1 keeps its accepted artifact and
qualification facts. CVE-2026-99298 remains prospective: activation does not
repair old FIB, destination, TCP-cache or socket state, but it does not require a
historical census or routine route/cache/socket recreation. Known failures use
the existing failover, fencing, reconciliation and approved-native recovery
path. NFS quiescence is explicitly limited to operator-owned work, and normal
activation cannot depend on pausing user-owned `pivot_root` callers.

The candidate page is blob `ffd4414c04f0c12c9cf4784f3f71ce2b110ddcc9`,
SHA-256 `22ee02cb6e90df44986f038104ee3804c23bfb43a6b18e776500bdabc3da7d7f`.
Its checked full tree is `d1ae521d9ff720fbdc6ebac1973c6b0efab8cf4c`;
the `b47511e1…`-to-candidate diff is exactly that page with 103 additions and
110 deletions. The exact dated backup
`backup/2026-11-21-livepatch-99283-review-remediation-b47511e1` retains
`b47511e1…`.

History was folded into its two logical owners. The complete final
`30565844…`-to-head series is:

| Position | Final commit | Disposition |
| --- | --- | --- |
| 1 | `6dd897c18ec0699c3e09e1acbb8dcd5c6742c3a0` | exact prior workflow owner |
| 2 | `13a894ec2e86343bb282131a877561b792adc0b0` | exact prior catalog owner |
| 3 | `88a1080d80a25aea650d5a624c3a9da59d4ef1a4` | exact prior BPF owner |
| 4 | `e4bb7cd9ec3692ec3b0242b2d688909c30e8a3cc` | exact prior storage owner |
| 5 | `d3f2cd4c99de524a7fc3aea4724a5beed0a68c65` | exact prior network owner |
| 6 | `5663cc7bdb7d01c6d553d121ac165e6d36f52165` | exact prior core owner |
| 7 | `ac32e0220dfc9237ff68a0d655c06c3e4b4cabf6` | exact prior qualification owner |
| 8 | `bde6fdb462dc7568a77cbeb4b83c599f7b1cdb69` | exact prior CI owner |
| 9 | `b7afd554262c6e774cc8e29611f37b151bb7c990` | exact prior assembly owner |
| 10 | `29ba42655c5614e323b228bc5eb32c803d40b379` | exact prior request-socket owner |
| 11 | `5992b33efd7eb98e0747fe1286945c9a4a8ff032` | exact prior object-inspection owner |
| 12 | `3c7c7eaba3ab8ce5190e60c57ed166dfa8c5ce9b` | revised `bb85bc812…` artifact-status owner |
| 13 | `5338a562254d3d53df55993b49231412639a6ef3` | revised `b47511e1f…` workload-continuity owner |

The first 11 commit objects are unchanged. No fixup, squash, WIP or completion
commit remains. The final head is
`5338a562254d3d53df55993b49231412639a6ef3`, tree
`d1ae521d9ff720fbdc6ebac1973c6b0efab8cf4c`; it exactly reproduces the checked
candidate. The old/new complete-series range-diff SHA-256 is
`7c1d8c9fe2c014d9da37ca40b7cef845161a1a379e472103a5e848011af4d196`.
There are no schema, migration, persisted-state, lock, native-pin, source,
payload, descriptor, oracle, series, qualification-helper or process-page
changes in this remediation.

Focused assertions passed: one-path scope, exact controlling prose, absence of
superseded current producer/module/source-tree claims, actual 39-entry series,
unchanged release-1 artifact facts, preserved headings, anchors, 64 URLs and 15
livepatch command references, final newline and whitespace. Strict MkDocs built
successfully in 1.20 seconds with the declared clean-B4 toolchain. Both amended
owners passed the complete declared Overcommit pre-commit suite and normal
commit-message hooks; no hook was bypassed. The prior 158-second component
result remains bound to `3de5cef…` and was neither rerun nor relabeled.

The canonical feature ref moved only through an exact-old `b47511e1…` guard.
Canonical main and the isolated topic are attached at the final head/tree with
clean indexes and worktrees, no rebase state, lock or owned process. The source
history window is released. No remote fetch/push, integration, build, Nix
evaluation, producer, CDO, capture, VM, CI, cache, deployment or lifecycle
action occurred. Root owns the requested mandatory-review step-9 inspection.
