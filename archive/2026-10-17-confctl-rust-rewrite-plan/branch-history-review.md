# Confctl complete-branch review packet

Prepared 2026-10-20. Reviewer0 completed this exact range; Important shared-endpoint
rule duplication and Advisory stale compatibility text are CLOSED by direct root
step9 inspection of appended90e846d and5f5b2f1, now41 commits. Current clean head
5f5b2f1c2a3dfa7ad39533b787294e9a97a6d091/tree427c4cc4b2bb6ed2ef235363f225b360093530f2.
Below retains the exact original39-commit packet/revisions. See review.md for
findings, repair evidence and independent history/migration/stream conclusions.
This packet supplies evidence, not a readiness or merge decision. Session active.

Review tool clarification: ordinary read-only Git source/object/history queries
are authorized in the owning clone, including log/show/diff/cat-file/rev-parse/
rev-list/merge-base/for-each-ref/ls-tree. Use no optional locks, external diff or
textconv effects. The assignment's earlier broad "no Git runtime" wording is
superseded for these inspections; it prohibits fixture/product Git operations
and ref/index/config mutations. No other checkout/bare/held access is authorized.

## Scope and revisions

Repository: confctl; independent clone `confctl-product-independent` in this
session's worktrees. Product branch:
`2026-10-17-confctl-rust-rewrite-plan-product`.
Comparison base: `cc40679d267165aecfa569128438bb55fe910268`.
Actual historical product creation base: `448cca5ca81cc4cb9f3f75e2ae6b71cf28f02f92`.
Final head: `0e43efc43c47ffd75e6f39c5edf26f44954640d3`.
Final tree: `15839e699aa6eb1e0a208c76c52a502a2e719cf1`.
Pre-consolidation head: `c835ab95143cab6d040679e899d3f723cb16c451`.
Preservation ref:
`preserve/2026-10-17-confctl-product-c835ab95-before-consolidation`.
Local consolidated candidate branch is retained too. No fetch, publication,
default-branch integration, deployment or native operation was performed.

Requested outcome: independently assess the entire final branch history and
final diff, with explicit migration and update-stream conclusions. Earlier
incremental reviews in review.md provide context but do not satisfy this gate.
Overall risk HIGH; all four mandatory review lanes apply. Selected reviewer0:
retained gpt-6.1-sol/xhigh/read_only, roster34, no overrides or nested reviewers.

User intent: compatible command meaning/results, similar live TUI, idiomatic
Rust and maintained dependencies, elapsed time, and replacement of site hooks
with accepted built-ins. Keep the solution proportionate to the Ruby application;
no speculative extension SDK or new verification framework. Current milestone
has all30 parsed leaves implemented. Dispatch coverage does not establish Ruby
replacement, native/site correctness, packaging/cutover or initiative completion.
Review actual project guides and design against those boundaries; identify gaps
instead of silently claiming they are satisfied.

## Consolidation and compatibility dispositions

The original59 commits became39: inherited first5 kept exactly, suffix54 folded
into34 functional owners. Root independently verified all54 old suffix SHAs occur
exactly once in mapping, new order matches ancestry, Original-commit trailers and
message widths, immutable448 ancestry, clean checkout and exact final tree/empty
old-final diff. See complete mapping below. Ordinary enabled hooks passed on34
commits. Two blocked attempts diagnosed missing ambient RuboCop and local-gem
prism; already-installed Nix RuboCop1.91 closure resolved these without acquisition,
hook bypass or source edits. Full log remains in owning clone:
`.cache/history-consolidation/git-commands.log`.

Folds include helper/kexec/qualification/carrier-test fixes, native fixture fixes
with admitted-phase implementation, build cancellation, copy records, profile
qualification, saved-status plus selector delegation and status fixture atomically,
and adjacent route documentation with owners. Distinct functional units remain.
No claimed need to retain superseded fixes as independent commits. Published448
checkpoint stays exact; no merged/default history rewritten. No supported state
or compatibility path was removed merely to simplify history.

DB migrations: NONE. No schema/data-conversion migration lineage to rewrite.
Operator site-hook-to-typed-settings migration remains documented, with paired
pin/settings/script rollback. Ruby default/executables/libs/helpers untouched;
existing generation JSON, inputs_info/inputsInfo read alias, helper JSON with old
unused ruby key, original lock/follows/unknown metadata, old/rejected generations
and roots remain supported. The additive .confctl mutation lock excludes only
cooperating Rust writers. Partial publication/profile/commit effects and manual
recovery limits are retained; no rollback/undo claim.

Dependency streams: Cargo created in preserved c725875, additive nix/sha2 and
arbitrary_precision in preserved0ae9753, exact reqwest0.13.5/async-compression0.4.51
closure in helper owner now de569fa, nix user feature in relay154e34b. Lock sets
134->143->262 are additive feature-owned closures, not version replacement churn.
External-main gating belongs to helper owner after consolidation. Final manifest
blob3aa62cf8fa6cd2ed828b2cb67d06ee8d932e0d21 and lock
10fa08a52652e9dcad45a3b5bc14b33e9fe52f93 retained. Toolchain1.95 introduced once;
declared MSRV1.88 is unqualified. flake.lock unchanged at
44c1c33362f46199cce1965ea45ad20de861bc23. No channel/input pin update stream.
Immutable source/oracle/help/extra observations are distinct coverage additions,
not replacement revisions; do not regenerate or collapse original/candidate data.
Reviewer must independently assess these proposed stream classifications.

Current allowed remote read reports master/HEAD atcc40679 and no remote product
ref. This proves present unmerged state only. State records448 as published;
outside historical release/deployment/external use remains unknown. Exact old
and peer refs/provenance are preserved. No DB migrations have a release boundary.
Protected original/sharedbare/O2/held invocations/source/processes/logs were not
observed and must not be inspected for this review.

## Final diff and verification evidence

Final diff unchanged:640 paths,634 additions/6 modifications,+97936/-1 and one
binary oracle archive. src136 paths, tests475, docs19, Cargo.toml/Cargo.lock,
rust-toolchain/README/flake.nix one each, nix5. Existing modified paths are ONLY
README.md, docs/flake-inputs.md, flake.nix, nix/flake/mk-confctl-devshell.nix,
nix/flake/mk-confctl-outputs.nix and nix/modules/module-list.nix. Inspect complete
ordinary `git diff --name-status/--stat BASE HEAD` and final diff in owning clone.
No existing Ruby/lib/bin/libexec/man/pkg/Gemfile.lock/flake.lock delta.

Project documentation entry is README; owning guides under docs include command,
configuration, process/terminal, cleanup/input/gen-data and compatibility behavior.
Review placement, final contract accuracy and stale milestone text. Session plan,
state, design and review records provide accepted choices and scoped findings.

Quick fmt/locked all-target-all-feature check and focused suites passed before
incremental final reviews. Most recent frozen full local evidence is bound to OLD
c835ab9/tree15839e69: `.cache/build-checks/all-route-final-1.sh/.log/.status`(0).
Strict all-target/all-feature Clippy and default cargo test passed:433 library
passed/1ignored;148 integration passed/1ignored;581passed/2ignored total.
Do not count nested libtest child twice or use watcher prose as authoritative.
Approved absolute `.cache/review-fix-checks/env.sh` records installed Rust/Cargo1.95,
GCC15.2, offlineUTC and private target/tmp. No new-head suite was executed; exact
tree/ancestry/mapping/hook verification is separately recorded. Do not relabel old
execution as new-head execution or infer general verification reuse from tree
identity alone. Assess any material limitation of the unchanged-source evidence.

Real-Nix fixture is ignored; baseline local lock/disposable Git/one dry-run only
succeeded elsewhere, then STOP at743 needed derivations including builders.
No realization/cases/product invocation/acquisition authorized. Declared devshell
is blocked by tinycc hash mismatch; no retry/update/acquisition. Real API/DNS/TLS/
proxy/site/native/fullPTY/MSRV/devshell and whole-initiative readiness remain
outside evidence. No merge/deployment/Ruby cutover permission exists.

## Complete ordered final series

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
```

## Complete suffix mapping (new <- original)

The inherited five map identically to themselves.

```text
de569fa9990909e78a5d113095b8609ac3fdb3d1 <- 4f1c656b657ca50474e34805cf3b56c16ef706e8 ab015719971abd892b9fd7230daac548e6307704 e426b731546763b33c8883c2e8901ea140ba2683 244040042359479395c0f06f99e42541d44a6265 cb9989adcb4846a7150b019a8f445a961f6efbe0
8dc63b7683288a531dbe3cc4db7cf521d088cd03 <- 3b4b861d5c1ba70077a31efe143f0ee32615f2f4
6af008e2055a7157e27c692a69befa7e34e61433 <- 8a6c15d425878fd3cd5c3bcf5eb4d6531e034700
4b6f4958414782956a8345ec4b4b0077d2ec64bd <- dd97a348595ea7f9cfd157aaada2edcce6e0a56c bb5543d12ebff37a732df49f6747983cdb64d9c6 299eb756530e8c2dc1ec5be993ceb43f9902d6a8
1925ebb10d2972cceaa746e78307988753aa003e <- c115e4fd0d96022ae47b948045e280e71db1d4b1
1882ab724c6baa588884ec413db5a407d1b7fc79 <- ce99f1e08dfcee34b104366d45a7cb7c0c14dbe3
0181fc61d74861d88932901535f03b25b7ce5387 <- b3f7441e32bcb3f54b1ad160562d7f752e0640c6 597a621d0235b1e3fb1ed4ef9b029e4531fa281e
f3b4c936e9f79df141ddce7ff3a2733c4b8e4063 <- b23e70cacb89542c0ea7fbc8022ad9ea276a9a27
2e165cd21c276acb52c0fef30c1f1baf3d858612 <- 75f9b0cf6294f41f582c94aef7585a75119d680f bfa4564a39f1719f382341965c0e6c69f90b1bc0
154e34bfdeaebc5dd1b71e8ffcaa8a70eb3bf5c2 <- d484ba0113b673759fda34a4e0993017acb16f9b
ed4f97e01c00875acfa38701e83d373cee8c4a00 <- efd23c8a56556da825a4d6daa13a167e3ad8afa6
739c98c1a65cdf1e572ef5d1b188eb15c5dab5a1 <- a57df1edb2850009ad0c77cb30c7cea93b0aa5b0 93895ce70dc429454bb2eb502a236bb44b53f4c5
374cf3bd507dd717f3f02e39ad72b0dd12e42499 <- 1ba9b1584c44c60e08766a5217c1fe04ec5cb0f2
13f2d404cf051f24fd1dd826c724d2576fc653ed <- c21dbf652cc8bdcb1c2f66d725f990011c9d46f5 7cc24e9c990c180300752e07696d2185527462cb e91b6328beec36462418e5deda3acaa1dfaccbdf
715f94718035caf12573bbee2729b7acb7f6389c <- acff80ffa162b5715143d9be62888677c3bbec98
8d551c4feae2ec5521e88e296fee83386943369b <- 8ab5c68b4aac32acda8f99add43043ba487fe4a4
8432d1a24341ed9e76059bdaec9eda029005d77c <- 091529b1848e2fe5ce0d8fd8796dd56253ce6cff
2ae1241eed2a66aeee6454351dfaa7d24155adee <- fc37ac80e3ad117ffcb92b05f266e29471cdb5a1
06dbd2bb49a01b16659394aba50ee3ab6abf46ec <- 7fdfb0e2b4bcf977f26c97804c65dcb0eee25a23 ed0f4c39d9fff84ca04f65971507cb7e2e1b8cb8
2f4185dd627d4cad4c317d68f79e8d9b440c37cc <- 5c1d983289a0a9ae470f366a087e640b9359c1e6
a7aeb749c5baaabc1ac02ecb2ee0d45e00c610f9 <- 3151f35952131fc5a4d649bb6a5d4447167a6433 46c777446da4431622f3156472e7ecb274f2f4c4 18074bc70a42f2cdd0e3523033f028fff6b205f9
6391c3aec72311e36401662d00d9c0184eaf4cec <- 67621af572e4eada8dc4fe452a573815235675ed
6effaffceec078abb468f9c356c794f39ff463f6 <- 503c415d682307c23b68a1a246f7970ab237fa5a
51b766e212100e9dd8473f88091ff0d0450e9b13 <- fb5fae0a156fd555bac6586e25539809c379d64e
c33f619979b2a4ccbc2503c072fefb80f08a0719 <- 7755d4aa4c69f023e91733f0e1c3768087c24799 00adacaa4f688dc4492631e018b840bc3d4b61b0
eaa5ff88de054e14d677643db9d94da6bffc2713 <- d63f112e92e8a0d523f0c01a41cba7009c16cf8b
521c6c0f1a1a4a8dd39c0c078272740cf13762b9 <- d19a48253a9bf64118fe0af34fadf27f2a404ba4 eabff976c42dd221a2f160263230deb12c23c456
8b162abba0e62b7b5f2f23cc5c8eb18db01db5a5 <- 73d02a760af06617d2916a6643a299a604a3c117
0a089c7db4a6b548f380fa363c1ecd5cde42f9a2 <- 40a94baa3986c4a3e6a7e1760fc3e7b73b3238c1 33d4d7a8de3b0aa4e683dec043beb4bf187678a4
2dd3b8e3e95004c695becbc4ad9c419f8c27b4ba <- b8b2dbec533f4c81c1099eb0c9fdf538efdd8088 e0ae25fa1b157b4ee5eb48e58c0a3a25e347fcbf
f5cda5c7d6a9a0521105913dc6e5920cb2d147c8 <- 754613272d833dd135058e99df5dec03db055dec
f83a01784e38a8674b8d573475084e575f5f67b9 <- b7f02e4bf91080c35ac3b170e47430709bffeb27 3247e16a2ea83940103c81d70ed23df41c1b2d33
c6b0ee3d42398791d1c593589a99dac3f4628cd4 <- 571f0307d7ad446f5e3fcf34aee6dcb86f8c3914
0e43efc43c47ffd75e6f39c5edf26f44954640d3 <- 8b5e69e9f989c1f0ae45d32e8f329cdb82f1406a c835ab95143cab6d040679e899d3f723cb16c451
```
