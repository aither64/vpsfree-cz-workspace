# Staging Nix daemon option

## Final CONFIG pin for both OS channels

The operator asked to update `os-staging` as well. The complete candidate
range is `7aaa0058287321a4115fa5651eedfd3e42349af0..217342a677b49794d914f5a778028bf51292d790`,
tree `cc3042e9687bbeb6aac07ffeb396a7c2777120c2` on
`2026-12-14-staging-daemon-fix` in `configuration-staging-daemon`.
The base advanced from `5241d352` by one incoming commit updating only
`devWorkspace` to `afbdcbe4`. Its complete lock tuple is preserved.

- `5f8c427c2beef55ec57a2d3635c16fcf45d4097d` replays the original
  staging Nixpkgs owner. Range-diff marks it equivalent to `529ce95b`.
  The patch hunks are byte-identical. Only the lock blob index IDs
  changed in the patch rendering because of the incoming lock change.
- `217342a677b49794d914f5a778028bf51292d790` sets both OS pins to
  `e1ef62c3c9bdf27148125f480481d7f3654c042f` with
  `confctl inputs channel set --commit --no-editor '{staging,os-staging}' vpsadminos`.
  One generated commit replaces the earlier staged OS pin owner.
- The complete lock check allows only the staging Nixpkgs leaf and
  the two OS locked tuples plus their two independent stable guest
  leaves. Both guests inherit `ff8c1669` from the exact selected OS.
  Both effective host inputs remain `66c57d8321982360dbdfea29dc7815778ae28b97`.
  Production, both vpsAdmin provider pins and all follows edges are
  unchanged. Relative to `e87dc431`, only the new `os-staging` OS and
  nested guest tuple and the incoming base's `devWorkspace` differ.
- Read-only Confctl projection resolved the two staging node names and
  the Prague proxy and builder. All four select the intended OS and
  host Nixpkgs through their existing roles. The direct vpsAdmin provider
  pins remain `a2c7a56f`; their nested OS follows resolve to `e1ef62c3`.
- Normal hooks and range diff checks passed. The generated Confctl
  message has expected width advisories. Two commits, two paths, no
  migrations and no workflow changes. Backup ref
  `refs/session-backups/2026-12-01-vpsadminos-nixpkgs-2611/staging-daemon-e87dc431`
  preserves the previous feature and its build receipts.

The previous two-node build remains attributed to `e87dc431`.
Implementer1 owns output identity checks for the refreshed composition.
The new `os-staging` consumers above have input-selection evidence from
this package. Canonical SSH verified the exact feature head after an
exact lease on `e87dc431`, with master still at `7aaa0058`.
Implementer1 received the exact final head. The portal comparison
capture is waiting on the shared session lock. Lead report delivery
remained unconfirmed after retry (`842ae1f1-c22a-4bb5-8a8b-3907196c96db`).
No merge or deployment from this package.

[Final CONFIG comparison](https://github.com/vpsfreecz/vpsfree-cz-configuration/compare/7aaa0058287321a4115fa5651eedfd3e42349af0...217342a677b49794d914f5a778028bf51292d790)

## Previous staging-only succession

CONFIG review found that the first OS feature diverged from canonical
staging. It could not advance through the daily grouped forward-only
updater after adoption. Replaying the same guard change on the actual
staging head makes the successor eligible for a fast-forward. If approved
for integration, integrate OS staging before CONFIG master so the pinned
OS revision is already in the updater's ancestry.

Canonical OS staging was
`ecec859f124a3ceb6df0eced42f7d9993f5a54d5`. The published successor is
`e1ef62c3c9bdf27148125f480481d7f3654c042f`, tree
`65c3f419398dda18c60fdce5694c6fc944497599`, on the existing
`2026-12-14-staging-perf-738` feature. The SSH push used the exact
`4751264e` lease. Staging stayed at `ecec859f`. The one-commit diff
matches the original binary diff byte-for-byte, and range-diff marks it
equivalent. Nixfmt, parse and diff checks passed in the declared shell.
No migrations. The portal captured the successor range. Backup refs
retain `4751264e` and `c3f967af` with their original results.

The new OS base includes two incoming commits. `ce7d6e43` advances the
standalone host and independent stable guest Nixpkgs locks from
`66c57d83` to `ff8c1669`, still on `nixos-26.11`. `ecec859f` refreshes
gem metadata for osctl-env-exec, osctl-exporter, osctl-oomd, osctl and
test-runner, moving reline from 0.7.0 to 0.8.0 and requiring io-console ~> 0.9. The guard
commit changes no pin or package metadata. In CONFIG the host still
follows the exact operator-selected `66c57d83`; the OS's independent
stable guest lock follows its adopted source where not separately pinned
by CONFIG. The generated site lock check below binds the actual result.

Exact standalone evaluation keeps the 6.12.121/1 and 6.12.113/1 kernels,
built-in ZFS and kernel-bound perf 7.3.7 derivations unchanged relative
to both the canonical OS base and the previous feature. Standalone and
site-host `pkgs.perf` both resolve the identical native
`/nix/store/783rfiavnax8s0dm1577dzrqldc8g5s4-perf-linux-7.3.8.drv` and
`/nix/store/yix7kbgbqbzr4hagw4j54hn2nb78mcwl-perf-linux-7.3.8`.
The original exact binary passed maps subtest 56.3. No rebuild was run.

The current CONFIG feature is
`5241d35281dabe0314a8dd66c43a4d23f85e3094..e87dc4318916d8f44f93994d95449c449866220a`,
tree `966e6ef22b58ef14f8e902d7e8808e42842e900e`. Original first commit
`529ce95b` remains byte-identical. The original pin owner is replaced with
one generated Confctl commit for `e1ef62c3`, NAR
`sha256-fN7NnkiXQ4razaURUpGCBR5PJbtfzoTjQyLHiOk/kUg=`. Normal hooks passed
with the generated message's line-width advisory preserved. Two commits,
two files, no migrations.

Complete semantic lock comparison allows exactly three nodes relative to
the CONFIG base: `nixpkgsStaging` at `66c57d83`, `vpsadminosStaging`
at `e1ef62c3`, and the latter input's independent
`nixpkgsContainerStable_4` at `ff8c1669`. The latter matches the adopted
OS's exact guest lock tuple. The separate `os-staging` OS remains
`9f346619` with guests at `66c57d83`. Both vpsAdmin providers remain
`a2c7a56f`; their nested OS follows consume the intended staging OS update.
The stable Services provider still follows stable Nixpkgs directly.
Production and unrelated inputs and all follows edges are identical.
Both original site OS pins are ancestors of the successor. The grouped
workflow itself is unchanged.

Read-only evaluation of the immutable CONFIG inputs and actual
vpsAdminOS and CONFIG package overlays confirmed the exact site
perf derivation `783rfiav…`. Owner1 received the immutable CONFIG
revision for the two system and two rollback output checks. Canonical
SSH verified the refreshed CONFIG feature after an exact lease on
`c3f967af`, with master still at `5241d352`. The portal captured both
successor ranges. Lead report delivery remained unconfirmed after same-ID
retry (`04315eab-9cae-44ee-80fa-e61fd96ed5d1`), and the session state
records both published heads. Same-reviewer affected review belongs to
the lead. No integration or deployment.

[Successor OS comparison](https://github.com/vpsfreecz/vpsadminos/compare/ecec859f124a3ceb6df0eced42f7d9993f5a54d5...e1ef62c3c9bdf27148125f480481d7f3654c042f)
· [Successor CONFIG comparison](https://github.com/vpsfreecz/vpsfree-cz-configuration/compare/5241d35281dabe0314a8dd66c43a4d23f85e3094...e87dc4318916d8f44f93994d95449c449866220a)

## Previous CONFIG candidate (superseded)

The complete CONFIG range is
`5241d35281dabe0314a8dd66c43a4d23f85e3094..c3f967af6225236be3a7a4d7e2754672411698e8`,
tree `081faf4d7088edc4275c56c0734188b8ecc1bbee` in
`configuration-staging-daemon` on `2026-12-14-staging-daemon-fix`.
Two commits change `flake.nix` and `flake.lock`, with no migrations.

- `529ce95b` aligns the independent staging Nixpkgs input to
  `nixos-26.11` at `66c57d8321982360dbdfea29dc7815778ae28b97`.
- `c3f967af` adopts vpsAdminOS
  `4751264eb4ac710d1df05e717db2cbbb82668a58` through the `staging` OS
  role with `confctl inputs channel set --commit --no-editor`.
  The exact provider NAR is
  `sha256-2HTtKxEdX2PsXJwT3zzVAhgYIcwH0xvuyWoktmu/wxE=`.

The complete lock is identical to the base outside the authorized
`nixpkgsStaging` leaf and `vpsadminosStaging` locked tuple. The OS
and staging provider still follow `nixpkgsStaging`. Staging vpsAdmin
and stable vpsAdmin services keep their existing provider revisions
and OS follow. Stable services therefore see the same two intentional
changes through their nested OS input, while their direct Nixpkgs and
provider inputs are unchanged. `vpsadminosOsStaging`, the guest input
graph, production, unstable, kernel and livepatch source pins have
no diff. The two commits retain separate owners for the declaration
and the downstream provider pin.

Pinned shell, normal hooks and full-range diff check passed. The
generated Confctl commit message produced an advisory line-width warning
and was retained as generated. Implementer1 owns the four exact
node output evaluations and build plan. Owner1 received the immutable
candidate. Canonical SSH verified the exact CONFIG feature head after
an exact lease on `529ce95b`, with master still at the original base.
The session portal captured the exact final CONFIG range. Lead report
delivery remained unconfirmed after same-ID retry
(`caafc06c-5889-493b-a6ba-b1a98872a59b`).

[CONFIG comparison](https://github.com/vpsfreecz/vpsfree-cz-configuration/compare/5241d35281dabe0314a8dd66c43a4d23f85e3094...c3f967af6225236be3a7a4d7e2754672411698e8)
· [OS comparison](https://github.com/vpsfreecz/vpsadminos/compare/9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2...4751264eb4ac710d1df05e717db2cbbb82668a58)

No default integration or deployment.

## Perf follow-up

On CONFIG `529ce95b`, both rollback derivations evaluate, while both
system derivations stop at the vpsAdminOS overlay's perf guard. The two
node configurations consume the top-level `pkgs.perf` through the
shared base environment and common node module. With the intended
`66c57d83` input that is 7.3.8, while the existing guard allows 7.3.7.
The exact trace and four local results are in
[staging-daemon-check.md](staging-daemon-check.md).

The provider candidate is based directly on the site-pinned OS to keep
its dependencies exact.

- Registered worktree `vpsadminos-staging-perf-738`, feature
  `2026-12-14-staging-perf-738`.
- Range `9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2..4751264eb4ac710d1df05e717db2cbbb82668a58`,
  tree `ed1c8097e0fca9340db894c738f9ec94d5edcc97`.
- One commit, only `os/overlays/packages.nix`, no migrations. Add 7.3.8
  to the exact-version allowlist and apply the same existing patch once.
  The kernel-bound perf wrapper, kernel, ZFS, livepatch, and flake sources
  retain their previous bytes.
- The canonical OS staging tip `ecec859f` also has `ce7d6e43` (standalone
  host and guest Nixpkgs lock advance) and `ecec859f` (gem metadata refresh).
  Neither incoming commit is in the site candidate. Starting from the
  actual site pin preserves the selected OS inputs and its nested guest
  and provider composition. A future integration onto OS staging must
  verify the patch against that target separately.
- The exact 7.3.7 and 7.3.8 fixed-output source archives contain identical
  bytes for all three patched files. Their SHA-256 digests are
  `0062afaaf07ca111b73a35d139c1c7a65b807856438d04265b46f905f2eaa3af`
  (tests/maps.c),
  `07705260d8c4e4d20fa6fe46ca67c1ea3e89c6b69d629765364d055c58b8ef24`
  (util/machine.c) and
  `c1f4b764b4519b6aa9dfd9d53c7491733069245ebd804c1144c9544f081b59b6`
  (util/maps.c). The same preimages match the upstream Linux tags.
  GNU patch dry-run with zero fuzz succeeds against the actual 7.3.8
  archive. The archive's SHA-256 matches the 7.3.8 Nixpkgs fetcher.
- Nix parse, Nixfmt, normal pre-commit including KernelEntryCorrectness,
  commit-message hooks and range diff checks passed.
- Real Nix evaluation accepts 7.3.8 with exactly one patch and the same
  source as unmodified host perf. The old guard rejects 7.3.8 and the new
  guard rejects an unsupported 7.3.9 probe. The public
  `boot.kernelPackages.perf` for 6.12.121/1 and 6.12.113/1 preserves the
  same 7.3.7 source, derivation and out/debug paths across the two commits.
  Both converge on the selected kernel package set's patched perf.
- Native dry plan for `/nix/store/783rfiavnax8s0dm1577dzrqldc8g5s4-perf-linux-7.3.8.drv^out,debug`
  requests one derivation and 32 cached paths (19.6 MiB download, 178.8 MiB
  unpacked). It schedules no kernel, host system or image build. Prepare
  to run the existing `Maps - per process mmaps abstraction / Test remove
  interface` perf subtest with the exact packaged binary after review.

Reviewer0 returned zero findings on the exact provider range. The
session portal recorded the range. Canonical SSH verified the provider
feature at `4751264eb4ac710d1df05e717db2cbbb82668a58` after publication.
OS staging stayed at `ecec859f124a3ceb6df0eced42f7d9993f5a54d5`.
The lead owns the native perf build and maps subtest. Implementer1 owns
the two node system and rollback outputs and livepatch lineage. No deployment.

## Selected fix and verification

The operator chose staging on 26.11 using the Nixpkgs revision already
pinned by the OS. CONFIG now declares the independent `nixpkgsStaging`
input on `nixos-26.11`, paired with the existing OS and provider. The
staging, stable and production role mappings and follows edges stay
independent.

- Worktree `configuration-staging-daemon`, branch
  `2026-12-14-staging-daemon-fix`.
- Range `5241d35281dabe0314a8dd66c43a4d23f85e3094..529ce95b5b2aeb98bd18d40b3b8b3556fc2a1195`,
  tree `70e3daf7539606309dce40d29c9fe91c6cf5f679`.
- One commit changes `flake.nix` and `flake.lock`. No migrations.

In CONFIG's pinned shell, `confctl inputs update --no-changelog
nixpkgsStaging` generated the branch declaration and locked upstream
branch tip `ff8c1669`. `confctl inputs set --no-changelog nixpkgsStaging
66c57d8321982360dbdfea29dc7815778ae28b97` selected the operator's exact
revision without changing that declaration. Only one line in `flake.nix`
and one leaf in `flake.lock` differ from the base. The final leaf exactly
matches CONFIG stable and the pinned OS host lock tuple, including the
NAR hash and revision date. Removing that one allowed change leaves the
entire lock graph equal, including OS `9f346619`, vpsAdmin `a2c7a56f`,
production, guest, unstable and all other selections. The kernel and
livepatch source pins have no diff.

`nixfmt --check`, `git diff --check`, the pinned Ruby bundle and normal
pre-commit and commit-message hooks passed. On the exact pinned OS source,
the existing `tests/host-nixpkgs-2611-eval.nix` returned `"passed"` with
Nixpkgs `66c57d83`. This checks that the default and explicit enable provide
the runit Nix service, while explicit disable omits it. It also checks
the OS's normal build revision 1 binding. Output included the existing
Nixpkgs `isXen` deprecation warning. This is a module evaluation without
boot or package realization. Exact systems, rollback outputs and selected
host kernel lineage remain with implementer1 under
[staging-daemon-check.md](staging-daemon-check.md).

Canonical SSH verified feature absence and master at the exact base before
publication. The pinned-shell feature-only push used an absence lease. SSH
then verified the exact feature SHA and the same master. The immutable
candidate was sent to implementer1 and delivery was confirmed. Portal
comparison capture initially returned a competing session operation.

[Published comparison](https://github.com/vpsfreecz/vpsfree-cz-configuration/compare/5241d35281dabe0314a8dd66c43a4d23f85e3094...529ce95b5b2aeb98bd18d40b3b8b3556fc2a1195)
· [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)

## Source diagnosis

At canonical CONFIG master `5241d35281dabe0314a8dd66c43a4d23f85e3094`,
both `cz.vpsfree/nodes/stg/node1` and `cz.vpsfree/nodes/stg/node2` select
the `staging` channel. It selects `nixpkgsStaging` at
`64ac961a07ffd23b52f06ae9f6e6fc84dad7906e` (`nixos-26.05`) and
`vpsadminosStaging` at `9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2`.
The site makes the OS input and staging vpsAdmin provider follow
`nixpkgsStaging`. The services provider follows the same OS but uses the
separate `nixpkgsStable` directly.

The pinned OS uses `nixos-26.11` at
`66c57d8321982360dbdfea29dc7815778ae28b97` when used standalone.
Its host port (`bf1562bfe`) removed the local declaration of
`nix.daemon.enable` in favor of the Nixpkgs option. Its runit module still
gates the service and activation script on that option. The 26.11 Nixpkgs
module declares it with default `config.nix.enable`; the selected 26.05
module lacks that option. The current OS staging tip `ecec859f` also
consumes the 26.11 interface. Production uses its independent 26.05 root
and OS `f2b3b982`, whose runit module still declares the option itself.

CONFIG's approved `c13c4d03` port retained the 26.05 staging pairing.
The daily OS update `eb22a8a7` moved the staging OS from `f2b3b982` to
`9f346619` while keeping the staging Nixpkgs revision. Implementer1
reproduced the missing option independently for both systems and both
autoRollback outputs. The original failures are in
`staging-daemon-check-evidence-1/`.

The architect recorded two CONFIG-only routes in `design.md`. A 26.11
staging switch aligns the independent staging Nixpkgs root to the pinned
OS's exact `66c57d83` snapshot. Preserving the 26.05 staging policy would
restore the matched OS and keep stable service consumers attached to the
separate current OS role. The lead has asked the operator to choose.

Implementer1 owns candidate host verification.
