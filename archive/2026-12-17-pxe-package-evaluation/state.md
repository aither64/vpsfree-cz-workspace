---
lifecycle: archived
---

# PXE evaluation investigation

## Merged and verified remotely

Both requested changes are integrated. The lead has no outstanding merge
or deployment action. The session remains active for broader upstream CI.
No failure seen. Check the linked staging runs for final status. An operator
with the real keys can deploy normally when wanted. No activation was requested.

- [x] Reproduced the production failure and traced the kernel warning.
- [x] Committed and published the fixes and three channel updates.
- [x] Passed quick checks, independent review, the full PXE evaluation,
  runtime samples, and the patched perf build and regression.
- [x] Fast-forwarded both defaults, proved remote heads, released claims,
  removed disposable worktrees and fixtures, and prepared the handoff.
- [ ] Broader upstream CI is still in progress.

The checked-out feature heads, published feature refs and remote defaults
matched after the two ordinary Git pushes over SSH.

| Project | Remote default | Final commit |
| --- | --- | --- |
| [vpsadminos](https://github.com/vpsfreecz/vpsadminos/commit/3ea0a637f204731659893786663529fe1e56b86e) | staging | 3ea0a637f204731659893786663529fe1e56b86e |
| [vpsfree-cz-configuration](https://github.com/vpsfreecz/vpsfree-cz-configuration/commit/24d5ab39dad1cfc6e078285010e3bc639f3e7d93) | master | 24d5ab39dad1cfc6e078285010e3bc639f3e7d93 |

Configuration master has identical production and staging nixpkgs records
at 66c57d8321982360dbdfea29dc7815778ae28b97 on nixos-26.11. The
staging, os-staging and production vpsadminos inputs all point to the OS
commit above. The channels retain separate release controls.

Commit 88781978 changed the production pin. Commit 8a9f7ec4 switched
the branch without refreshing the original ref. The effective source
therefore moved even though confctl still displayed matching revisions.
The full PXE selector includes production vpsAdminOS images, each evaluated
with the node's own channels. Staging-only runtime and PXE evaluation
avoided this production input. The NixOS live entry evaluated successfully.

See the [lock maintenance note](../../notes/vpsfree-cz-configuration/2026-12-17-confctl-release-ref.md),
[configuration porting guide](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/24d5ab39dad1cfc6e078285010e3bc639f3e7d93/docs/operations/porting.md)
and [OS kernel guide](https://github.com/vpsfreecz/vpsadminos/blob/3ea0a637f204731659893786663529fe1e56b86e/docs/os/kernel-updates.md).

## Initial setup

Configuration branch 2026-12-17-pxe-package-evaluation under
worktrees/2026-12-17-pxe-package-evaluation/vpsfree-cz-configuration,
origin/master 8a9f7ec42ebc8d3269dd592d99a7315bc5333dd5.
vpsadminos upstream staging is 1557dc6f02113031a7e7605bba91b6683a92a78a.

Started an isolated no-Codex session for this external conversation. No
retained team thread. The configuration worktree exists at the intended
commit and is registered despite its ambient Overcommit checkout hook
lacking bundled gems. Use the repo shell for hooks.

Nix flake metadata --no-write-lock-file resolves production to c11a2397
despite 66c57d83 in the lock, because the lock's original ref is stale.
The two inputs expose perf 7.3.9 and 7.3.8 respectively. See the project
porting guides for lock maintenance and evaluation. Raw logs are disposable.

## Diagnosis and brief

- [x] Reproduced the exact assert on machines/build#prg/node19. Staging
  gets past perf to a missing external initrd key. Fatal warnings trace to
  the frozen v2 builder with its own Nixpkgs. See [design](design.md).
- [x] Implementation in vpsadminos on the same branch under
  worktrees/2026-12-17-pxe-package-evaluation/vpsadminos from 1557dc6f,
  followed by configuration pins. Hook dependencies prepared in nix develop.

## Scope and approvals

User in this conversation required free nixpkgs updates without perf
restrictions and matching production/staging nixpkgs. Subsequent user
instruction "okay, when verified, merge the fixes and update vpsadminos in
channels staging,os-staging and production in vpsfree-cz-configuration"
directs integration after verification into the two affected defaults,
vpsadminos staging followed by vpsfree-cz-configuration master. No deployment.

The isolated environment removed the unrooted c11a2397 Nixpkgs source
mid-evaluation. Reacquired it and verified roots on the local daemon under
gcroots/newer (lg70yvr5qpdqx3amh4qlwfrmkfidskga-source) and gcroots/stable
(a5i5zvgfqy8vcib1a4hx70hlyx8nacjm-source) for the comparison, release when
testing ends. With inert files in a private bwrap /secrets mount the
production PXE image and rollback evaluate with c11a2397 and warnings fatal.
The kernel tool and both 6.12.122 kernel derivations are unchanged. Tested
the historical 6.12.48 and 6.12.121 perf selections too. Config lock generated
with confctl inputs update then channel set, with the misleading intermediate
changelog corrected to describe the actual ref-only change. The first OS
push refused the ambient hook signature, the signed Nix shell push succeeded.

## Committed scope for final review

All commits are on 2026-12-17-pxe-package-evaluation. Separate changes
address the platform flags (eb65c4929) and the maps patch, with a kernel
consumer regression check (3ea0a637f). Config corrects the original release
ref (dc3cff3a), selects the patched package once (af473118), and sets all
three OS pins in one generated commit (24d5ab39). No migrations, obsolete
approaches or repeated update streams. Hash and ref equality checked via
nix flake metadata --no-update-lock-file. Overcommit passed on all commits.
Confctl's generated message has width advisories. Provider regression check
passed with both host trees and on the committed head. The full tag is
42 entries under 3 carriers, with 11 production nodes, 2 staging nodes and
one NixOS live image per carrier. Review precedes broader checks.

Smoke evaluation on committed 24d5ab39 passed for build#nixos-live,
build#prg/node19 and build#stg/node1 (system and autoRollback) with
abort-on-warn and eval-cache off. Production and staging select the same
66c57d83 and 3ea0a637. The kernel Nixpkgs source is also rooted at
gcroots/kernel pointing at /nix/store/pq1cfy9q5cwsa1k02jmvab13cqsv8pr1-source
for verification. Clean detached merge targets with signed hooks are
prepared in the session worktree group. See the [ref note](../../notes/vpsfree-cz-configuration/2026-12-17-confctl-release-ref.md).

## Independent review and integration checks

High risk classification for node packaging and PXE. No retained team for
the threadless session. Catalog 150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a
selected the default delegated review role. Standalone /root/review,
gpt-6.2-sol xhigh, completed general, architecture, scope and risk review
of 1557dc6f..3ea0a637 and 8a9f7ec4..24d5ab39. No blocking or important
findings, no obsolete history, repeated update streams or migrations.
The 6.12.121 permanent regression fixture is narrower than the runtime
matrix. Accepted given direct v2 6.12.122 and historical 6.12.48 checks.
Source comments explain the kernel and package boundaries. Existing
docs/os/kernel-updates.md and PORTING.md in OS and docs/operations/porting.md
in configuration cover maintainer procedures. No user operation changed.
The incident and execution evidence stay here.

- [x] Independent review, signed clean target preparation and comparison capture.
- [x] Full tag, runtime and patched perf verification, then approved merges.
- [x] Remote proof, cleanup and handoff.

Local verification utility /root/verify, gpt-6-luna low, full access,
dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43 from installed
dev-workspace n8j73jgpzpv239kjmblp2bnis9j92xjl. Local daemon root
gcroots/perf intended for /nix/store/yix7kbgbqbzr4hagw4j54hn2nb78mcwl-perf-linux-7.3.8
until regression testing ends. Existing CI push runs at 3ea0a637 all attempt 1
are 50166887250 (CI), 50166887154 (livepatch) and 50166887209 (kernels).
No configuration push workflow.

## Verification decision

Independent review accepted. The remaining 39 carried systems plus the three
committed smoke samples exactly match confctl ls -t pxe. All 42 systems and
rollback derivations evaluated with warnings fatal and cache disabled,
including 3 NixOS and 39 vpsAdminOS entries on 3 carriers. There are 14
distinct outputs. Representative runtime systems prg/node19 and stg/node1
also passed. These were evaluations with inert fixtures for missing initrd
keys, not production builds. Nix built the real patched perf 7.3.8. The
included 'Test remove interface' passed, 1 subtest, none skipped or failed.
The earlier missing-map messages are emitted by the intentional negative
test cases. The Linux 6.12.122 and perf derivations matched baseline.
Fresh remote bases, series, diff and trees rechecked without changes.
OS tree 566585ee11c5dd82f421d2e17261f1cf18118833, configuration
fc70e4a7411d149aa9cba06e431b1d525da64cd9. No migrations.

The reported evaluation failure and warnings are verified on the requested
selector and on the newer input. Broader self-hosted VM, kernel and livepatch
jobs remain separate CI evidence. No failure observed at this checkpoint.

## Integration and cleanup

The first coordination command inherited the OS Ruby environment and
failed before acquisition. Remote heads and detached targets remained
at their bases. Used the installed dev-session CLI in the workspace shell
and ran project hooks inside nix develop, as in the
[existing note](../../notes/dev-workspace/2026-11-25-coordination-cli-nix-gems.md).
No hook bypass. Rechecked the reviewed full ranges, trees and clean
targets. No intervening commits or migration changes. Held and released
one repository at a time after git merge --ff-only and git ls-remote proof.

- OS claim 5453fade-4f64-48e3-970d-7718f7cffd6c released.
- Configuration claim 1b98a8c0-d1ad-4096-b0d4-02cc3dbb2e2d released.

Removed the temporary merge-vpsadminos and merge-vpsfree-cz-configuration
worktrees, the two inert files and all four session GC roots after verification.
Both feature worktrees and their published branches remain. No machine claims.
Evidence includes smoke.json, pxe.json, runtime.json, retry-newer.json,
kernels-before.json, kernels-after.json and build-perf.log in this directory.

## Broader CI

All OS runs below are push attempt 1 on 3ea0a637. The feature OS build
and cache job succeeded. After the same SHA triggered the staging runs,
canceled the redundant feature CI 50166887250 and requested cancellation
of feature livepatch 50166887154 to avoid duplicate self-hosted suites.
Kept feature kernel run 50166887209 with 15 of 17 jobs already successful.
The staging runs retain the full checks and staging cache publication.

- [CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/50170658975)
- [Kernel versions](https://github.com/vpsfreecz/vpsadminos/actions/runs/50170659047)
- [Livepatch qualification](https://github.com/vpsfreecz/vpsadminos/actions/runs/50170659069)
