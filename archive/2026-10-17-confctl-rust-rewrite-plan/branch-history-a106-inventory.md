# Final history inventory at a106312

Read-only implementer0 preparation for root and the eventual independent whole-branch reviewer. This supplements the accepted 54-commit inventory; it is not an independent review, rewrite, verification run or readiness approval. Only the owning main Git object database was inspected. No protected original/root/evidence reads, index/ref/source mutations, fetch/push, tests, evaluation or builds occurred.

Session `2026-10-17-confctl-rust-rewrite-plan` and environment match; retained roster34 has implementer0 Sol/xhigh/workspace_write. Git procedure and mandatory-change-review whole-history requirements were read. Root owns the later serial assignment and acceptance.

## Exact scope and final diff

- Base: `cc40679d267165aecfa569128438bb55fe910268`; its merge-base with this head is itself.
- Inspected head: `a1063128822affa1dfbeb21d67dc12776a5670e6`; final tree `e62601f932fb2d2e99c2082e66f2f9d8fcfe3345`.
- Exactly **59 commits: 39 unchanged accepted-prefix commits through `0e43efc43c47ffd75e6f39c5edf26f44954640d3` plus 20 tail commits**; tail has no merges.
- Whole base-to-head diff: **769 paths, +103941/-12787**.
- Prefix-to-head tail diff: **175 paths, +8021/-14802**.
- Whole diff includes 138 Rust source paths, 479 test paths, 20 documentation paths, four manuals, 15 Nix paths and the removal of 68 Ruby library and 17 RSpec paths. Counts describe path inventory, not route or test execution proof.
- The five appended commits after e013 are f2 cutover (131 paths, +683/-13906), a4 docs (nine paths, +74/-63), 940 M5 tests (five paths, +301/-1), f2d assertions (one path, +3/-2), a106 TLS fixture (one path, +19/-6).

## Complete base-to-head list and proposed dispositions

| # | Original commit | Subject | Proposed disposition |
| --- | --- | --- | --- |
| 1 | `1459128f77127b3936b1845c75e1bbf2d919ce8a` | test: capture site and helper compatibility behavior | Keep exact accepted-prefix commit and ancestry. |
| 2 | `7ced737106e1a8f92aaf506ce27daa1d28079634` | test: preserve executable Ruby compatibility oracle | Keep exact accepted-prefix commit and ancestry. |
| 3 | `c725875f95f6ab9825a94baf43e94cfb3700f701` | core: add typed Rust command and execution foundations | Keep exact accepted-prefix commit and ancestry. |
| 4 | `0ae97539afe2d81ea91ad79887766c55ccc5a4f0` | Add Rust adapters, job control and guarded services | Keep exact accepted-prefix commit and ancestry. |
| 5 | `448cca5ca81cc4cb9f3f75e2ae6b71cf28f02f92` | Implement the Rust channel listing route | Keep exact accepted-prefix commit and ancestry. |
| 6 | `de569fa9990909e78a5d113095b8609ac3fdb3d1` | Implement the Rust remote helpers and qualification fixtures | Keep exact accepted-prefix commit and ancestry. |
| 7 | `8dc63b7683288a531dbe3cc4db7cf521d088cd03` | Retain task and stream attribution in the live presentation | Keep exact accepted-prefix commit and ancestry. |
| 8 | `6af008e2055a7157e27c692a69befa7e34e61433` | Compare candidate behavior by its declared output consumer | Keep exact accepted-prefix commit and ancestry. |
| 9 | `4b6f4958414782956a8345ec4b4b0077d2ec64bd` | Show admitted work separately from executing tasks | Keep exact accepted-prefix commit and ancestry. |
| 10 | `1925ebb10d2972cceaa746e78307988753aa003e` | Wire runtime kernel refresh into the application | Keep exact accepted-prefix commit and ancestry. |
| 11 | `1882ab724c6baa588884ec413db5a407d1b7fc79` | Share local generation reads and preserve selector text | Keep exact accepted-prefix commit and ancestry. |
| 12 | `0181fc61d74861d88932901535f03b25b7ce5387` | Connect build groups to Nix and generation publication | Keep exact accepted-prefix commit and ancestry. |
| 13 | `f3b4c936e9f79df141ddce7ff3a2733c4b8e4063` | Implement machine connection checks | Keep exact accepted-prefix commit and ancestry. |
| 14 | `2e165cd21c276acb52c0fef30c1f1baf3d858612` | List local build generations through the Rust CLI | Keep exact accepted-prefix commit and ancestry. |
| 15 | `154e34bfdeaebc5dd1b71e8ffcaa8a70eb3bf5c2` | Support native stderr merging through one output pipe | Keep exact accepted-prefix commit and ancestry. |
| 16 | `ed4f97e01c00875acfa38701e83d373cee8c4a00` | Share native machine command and shell quoting helpers | Keep exact accepted-prefix commit and ancestry. |
| 17 | `739c98c1a65cdf1e572ef5d1b188eb15c5dab5a1` | Copy saved generations without activation | Keep exact accepted-prefix commit and ancestry. |
| 18 | `374cf3bd507dd717f3f02e39ad72b0dd12e42499` | Implement SSH commands and interactive shells | Keep exact accepted-prefix commit and ancestry. |
| 19 | `13f2d404cf051f24fd1dd826c724d2576fc653ed` | Read remote generation profiles through the Rust CLI | Keep exact accepted-prefix commit and ancestry. |
| 20 | `715f94718035caf12573bbee2729b7acb7f6389c` | Add visible line input for activation choices | Keep exact accepted-prefix commit and ancestry. |
| 21 | `8d551c4feae2ec5521e88e296fee83386943369b` | Prepare saved generations for boot without reboot | Keep exact accepted-prefix commit and ancestry. |
| 22 | `8432d1a24341ed9e76059bdaec9eda029005d77c` | Run dry activation of saved generations | Keep exact accepted-prefix commit and ancestry. |
| 23 | `2ae1241eed2a66aeee6454351dfaa7d24155adee` | Run configured health checks through the Rust CLI | Keep exact accepted-prefix commit and ancestry. |
| 24 | `06dbd2bb49a01b16659394aba50ee3ab6abf46ec` | Show machine status without building a target generation | Keep exact accepted-prefix commit and ancestry. |
| 25 | `2f4185dd627d4cad4c317d68f79e8d9b440c37cc` | Implement the existing rollback helper caller | Keep exact accepted-prefix commit and ancestry. |
| 26 | `a7aeb749c5baaabc1ac02ecb2ee0d45e00c610f9` | Support status against saved generations | Keep exact accepted-prefix commit and ancestry. |
| 27 | `6391c3aec72311e36401662d00d9c0184eaf4cec` | Admit saved test with configured rollback and health checks | Keep exact accepted-prefix commit and ancestry. |
| 28 | `6effaffceec078abb468f9c356c794f39ff463f6` | Complete saved switch activation and carrier profile updates | Keep exact accepted-prefix commit and ancestry. |
| 29 | `51b766e212100e9dd8473f88091ff0d0450e9b13` | Compose new-build deployment and default status | Keep exact accepted-prefix commit and ancestry. |
| 30 | `c33f619979b2a4ccbc2503c072fefb80f08a0719` | Implement the ClusterSSH launcher command | Keep exact accepted-prefix commit and ancestry. |
| 31 | `eaa5ff88de054e14d677643db9d94da6bffc2713` | Add supervised lazy report paging | Keep exact accepted-prefix commit and ancestry. |
| 32 | `521c6c0f1a1a4a8dd39c0c078272740cf13762b9` | Implement input diff and changelog comparisons | Keep exact accepted-prefix commit and ancestry. |
| 33 | `8b162abba0e62b7b5f2f23cc5c8eb18db01db5a5` | Support boot deployment reboot and wait-online | Keep exact accepted-prefix commit and ancestry. |
| 34 | `0a089c7db4a6b548f380fa363c1ecd5cde42f9a2` | Implement local configuration initialization | Keep exact accepted-prefix commit and ancestry. |
| 35 | `2dd3b8e3e95004c695becbc4ad9c419f8c27b4ba` | Implement configuration add, rename and rediscovery | Keep exact accepted-prefix commit and ancestry. |
| 36 | `f5cda5c7d6a9a0521105913dc6e5920cb2d147c8` | Implement guarded root, channel and machine input mutations | Keep exact accepted-prefix commit and ancestry. |
| 37 | `f83a01784e38a8674b8d573475084e575f5f67b9` | Implement generation cleanup and garbage collection | Keep exact accepted-prefix commit and ancestry. |
| 38 | `c6b0ee3d42398791d1c593589a99dac3f4628cd4` | Prepare opt-in real Nix configuration qualification | Keep exact accepted-prefix commit and ancestry. |
| 39 | `0e43efc43c47ffd75e6f39c5edf26f44954640d3` | Implement vpsAdmin data generation | Keep exact accepted-prefix commit and ancestry. |
| 40 | `90e846d942cdf658129f25e0db9cdafe099af4f3` | Share machine endpoint interpretation across probe consumers | Keep endpoint factoring; shared production interpretation. |
| 41 | `5f5b2f1c2a3dfa7ad39533b787294e9a97a6d091` | Correct shared state guidance for integrated mutation routes | Keep shared state guidance; owns mutation-route explanation. |
| 42 | `fd9ac81507d0caebdb9b6567b80944b2b0915ddd` | Add opt-in Rust packaging and hosted checks | Keep opt-in package/hosted-check step; remove only its obsolete 18-line hand-written options-page insertion. |
| 43 | `263cdac52a18d71f7595214b15593283e302e3d8` | tests: resolve native fixture tools before confining PATH | Keep native-tool resolution correction; precedes PATH confinement. |
| 44 | `8d0e3e1ec43f78202ddd8e624d9b3d8ff00ffe96` | tests: observe increasing reboot wait elapsed time | Keep increasing elapsed-time assertion correction. |
| 45 | `f25b54a0dd3efef7c508a359ae9580d0aee13282` | ci: require deliberate native tests off default branch | Keep deliberate native CI scheduling policy. |
| 46 | `897391723424ea025bc75c2f324a07ab9b437be8` | tests: establish native signal fixture preconditions | Keep signal fixture preconditions; separate ownership/signal contract. |
| 47 | `1c94792ba594b304080aa2e98fd1e04ded082e0b` | tests: follow fixture encounter order in netboot captures | Keep encounter-order netboot capture projection. |
| 48 | `6b1af04b542702ceb7ec66c456b7b522162be0e4` | tests: preserve native status in health check fixtures | Keep native signal-versus-exit health-fixture status distinction. |
| 49 | `ac850104542e48f97db39c5594fe80accee6cb9c` | app: retain mutation ownership through checked shutdown | Keep production mutation ownership through checked shutdown. |
| 50 | `a53ac9fa9df19ca7bd3a3ede880883f449129803` | tests: synchronize and retain GC fixture ownership | Keep coherent GC fixture synchronization and ownership. |
| 51 | `e7baa2ee6b8a61f12903ae2e7e17c796c7b39767` | Maintain Rust references without Ruby generation | Keep reference renderer/CLI/kexec manual tooling; use final owning generated-options stream below. |
| 52 | `813dc609a97a69cbf8023e613fbda829078aa592` | Document the options export isolation requirement | Fold with 9023723; eliminate transient offline/isolation prose from final visible series. |
| 53 | `9023723b025d9984a1100f17fa0c5e657924afb5` | Refresh options from the locked module export | Own final locked actual-options refresh and final ordinary export guidance, combined with 813 correction. |
| 54 | `e013a8c982c4a93c32eb3596bbfd36370bad9d69` | Provide portable prerequisites for sandboxed package checks | Keep sandbox CA/portable fixture prerequisites as independent enabling correction. |
| 55 | `f2c5d69ab901d97f46656991e32b36e6a76c9c9d` | Select Rust for confctl and retire the Ruby application | Own coherent Rust default/helper cutover, Ruby retirement, migrated tests, hooks/CI and final matching docs; absorb a4 and f2d. |
| 56 | `a4e0c4ba956a76ac3a79d952ac0303e827153133` | Document Rust defaults and isolate historical oracle setup | Fold nine requested documentation updates into f2c5d69 cutover. |
| 57 | `94009e7a35d99ec1f8d7d887c3ae48e5fcf0577c` | Exercise installed Rust helpers and mixed-version boundaries | Own installed-helper/mixed-version/TLS/proxy VM tests; absorb a106 TLS fixture correction. |
| 58 | `f2d8f225e9355480ba7a3b0f6b5f5f810d49d687` | Compare the shell's selected OpenSSL output and literal PATH | Fold into f2c5d69: repairs two shellSelection assertions introduced there, with no production-shell change. |
| 59 | `a1063128822affa1dfbeb21d67dc12776a5670e6` | Check netboot TLS failure through the public request diagnostic | Fold into 94009e7: explicit CA/server leaf and public request-error assertion complete its TLS fixture. |

## Smallest serial cleanup

After root confirms source stability and owner1 has finished overlapping Git work, preserve the exact old final head first under a new ordinary ref, proposed `refs/heads/preserve/2026-10-17-confctl-product-a1063128-before-tail-cleanup` -> `a1063128822affa1dfbeb21d67dc12776a5670e6`. This is a recommendation; **no ref was created**. It keeps all published/evidence/source ancestors, including 813/902/e013/f2/a4/940/f2d, reachable. Preserve both existing 0e43 refs and the independent c835 preservation ref below.

Rewrite only descendants of 0e43; keep all 39 prefix objects and creation-base448 unchanged. Four folds reduce 59 commits to **55 = 39 exact + 16 coherent tail commits**:

1. Keep fd9 packaging/hosted checks, deleting only its hand-written `RUST OPT-IN SETTINGS` insertion in `man/man8/confctl-options.nix.8.md`. The final generated page remains owned by the later actual-options refresh. Do not remove package/helper implementation or its opt-in stage.
2. Combine 813 + 902 into the final actual-options refresh at 902's position, retaining 902's final page and ordinary locked-export guidance. Keep e7's reusable renderer/CLI/kexec work distinct. Do not retain the superseded isolation requirement as a separate final design.
3. Combine f2 + a4 + f2d into the coherent default/helper cutover and Ruby retirement. a4 supplies the requested matching nine-document migration explanation. f2d changes only OpenSSL dev-output selection and Nix string context in two **new assertions introduced by f2**; therefore f2 is the direct owner, rather than the earlier fd9 packaging introduction or independent e013 prerequisites. Keep the production shell bytes unchanged. No reason to retain this failure/fix iteration as an independent capability commit.
4. Combine 940 + a106 into the M5 installed-helper/mixed-version tests. a106 finishes that same TLS fixture's explicit signing CA/serverAuth/IP-SAN setup and checks the public request-error diagnostic rather than an unexposed nested TLS cause. It does not change production HTTP behavior.

Retain the other 12 tail commits as separate coherent changes. In particular, preserve endpoint factoring, CI policy, signal/ordering/status fixture fixes, checked mutation lifetime, GC synchronization, reference generation and e013 prerequisites. Do not fold unrelated fixture corrections merely because each was found during verification.

Require ordinary final tree equality with `e62601f932fb2d2e99c2082e66f2f9d8fcfe3345`, range-diff/patch inspection that explains only these folds and the moved manual hunk, exact retained prefix/448 ancestry, and unchanged raw oracle trees. This recommendation neither runs those future checks nor authorizes a rewrite. No certificate or extra receipt framework is needed. Owner1/root will select commands and bind the actual rewritten head.

## Retained lineage and consumption

Actual existing refs observed:

- `refs/heads/2026-10-17-confctl-rust-rewrite-plan-product-consolidated` -> `0e43efc43c47ffd75e6f39c5edf26f44954640d3`.
- `refs/heads/preserve/2026-10-17-confctl-product-0e43efc4-whole-review` -> `0e43efc43c47ffd75e6f39c5edf26f44954640d3`.
- `refs/heads/preserve/2026-10-17-confctl-product-c835ab95-before-consolidation` -> `c835ab95143cab6d040679e899d3f723cb16c451`.

Creation-base `448cca5ca81cc4cb9f3f75e2ae6b71cf28f02f92` is an actual ancestor of a106 and must remain so. c835 is intentionally a preserved pre-consolidation side lineage, **not** an ancestor of a106; do not claim otherwise or splice it into the accepted prefix.

Root's supplied provenance: post0e43 source was feature-published and CI-consumed in session; no release/deployment/live consumption was reported in session. Outside historical consumption is unknown. Keeping the old exact final ancestor ref preserves source authorities for historical evidence; unknown outside use alone does not forbid ordinary feature-tail cleanup. No global absence of consumers is asserted and no new approval gate is invented. Default-branch integration still follows the normal separate explicit integration rule.

## Migration, defaults and protocol provenance

**No database migrations.** The complete 59-commit touched-path inventory contains no database, SQL or migration tree. Its only schema-named candidate is `src/cli/schema.rs`, inspected as the closed CLI option schema, not a database schema. No migration version requires consolidation or predecessor database repair. This does not erase the filesystem/protocol/selection migration below.

The accepted 39 commits own typed command adapters, generation/input/configuration JSON and file effects, helper protocols, behavioral comparator and live presentation. Keep their exact reviewed ancestry and original Ruby baseline/archive authorities. The entire 20-commit tail has **no modifications under `tests/compat`**; captured raw expected trees, baseline archives and historical observations remain immutable. Candidate transport/TLS/codec/native gaps are not retrospectively qualified by history cleanup.

fd9 is the staged opt-in package/helper/hosted-check introduction. f2 deliberately changes public package `confctl` to the Rust derivation also exposed as `confctl-rust`, defaults configuration implementation and helper selection to Rust, and removes Ruby application/extension/bootstrap/fallbacks with corresponding docs and unique test migration. Explicit Ruby selection, bundled-confctl, legacyCompat=true and rustHelpers=false now fail with migration guidance; minimal/tools modes and independent site Ruby/OpenSSL/Bundler/Gemfile tools remain. This is a real supported-selector/default boundary, so keep fd9's opt-in stage and f2's cutover as separate capability commits rather than collapsing all packaging work.

Helper producers use target-pkgs Rust backends and fixed private wrapper fields. The netboot producer omits the unused `ruby` JSON key; Rust accepts both old and stripped JSON. Returning to Ruby requires restoring wrapper/producer/JSON together. Carrier callbacks, rollback check tokens, ordered argv and HTTP/TFTP payloads remain governed by their existing contracts. The old HTTPS-image plaintext defect and verified TLS policy belong to the earlier accepted helper implementation; a106 is a test-fixture correction, not a new protocol migration. M5's old/new combinations and real transport behavior need their actual assigned results. Selecting this feature does not itself move any site pin, deploy nodes, reverse prior effects or prove mixed-version operation.

## Dependency and generated streams

No tail changes to Cargo.toml, Cargo.lock, rust-toolchain.toml, root flake.lock or example/flake.lock were found. Across the entire range, the Cargo/toolchain stream consists of four accepted-prefix capability commits: c725 foundations/edition2024/MSRV1.88/development1.95, 0ae adapters/signal/sha2/precision support, de569 helper HTTP/decoder/qualification dependencies, and 154e native stderr/user support. They add distinct capabilities, not repeated intermediate channel refreshes. No root/example flake-lock update appears anywhere in the 59 commits. Do not reopen that accepted-prefix grouping.

The redundant generated stream is the options manual: fd9's 18-line hand-written insertion, followed by the actual full locked-export page at 902, with 813's superseded export restrictions. Consolidate as above. CLI/kexec generation at e7 has a separate purpose. Channel/follows expected trees are immutable compatibility observations, not repeated dependency pins. Root Gemfile/lock/gemset deletion in f2 is product Ruby retirement, not a replacement dependency-pin stream; the historical oracle remains separately preserved.

## Evidence dependencies for final review

Reuse the prior full 39-commit review at 0e43 and this inventory's narrow tail findings as context; the eventual independent reviewer must still explicitly assess the **complete final base-to-head series, final diff, obsolete-stream dispositions and no-database-migration conclusion**. This inventory is preparation, not that review. Review must use the actual stabilized/rebased head, not a moving name or a claim that earlier incremental review closes the final duty.

Keep exact old source/test evidence refs. The actual direct Rust1.88 check passed on a4; an object diff a4..a106 contains only these six Ruby/Nix paths, preserving all Rust/Cargo/build/example/C inputs:

- `nix/rust-package.nix`.
- `tests/runner/extensions/confctl_helpers.rb`.
- `tests/suite/auto_rollback.nix`.
- `tests/suite/carrier/deploy.nix`.
- `tests/suite/carrier/netboot.nix`.
- `tests/suite/deploy/base.nix`.

That is a4-bound execution plus explicit subsequent source equivalence, not a claimed a106 compiler launch. Package/check derivation identities, hosted jobs and M5 VM results remain root/owner1's separately bound actual authorities; final tree equality alone is not blanket verification reuse. The installed-backend raw-PTY demo retains its actual package identity and unresolved human visual judgment. Historical incomplete qualification stays incomplete. No new tests/builds or process work occurred for this inventory.

The remaining concrete coordination step is root's exact serial rewrite assignment after owner1 publication/package/CI/VM preparation and source stabilization. Preserve all required old refs first, then perform the ordinary bounded rewrite/check/reviewer sequence. No new source/API decision or user confirmation is requested here.
