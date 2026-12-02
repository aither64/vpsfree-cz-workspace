# Staging diagnostic pair: refreshed mandatory-review packet

Implementation and combined quick checks are complete. Root owns the refreshed
mandatory independent review, acceptance and any publication/integration.
No VM, full CI, retry, push or merge ran in this preparation package.
The prior installer execution package is terminal and accepted; implementer1
confirmed capacity, exact session identity and retained workspace-write roster
before accepting this package.

## Exact range, ownership and history

- Repository: `git@github.com:vpsfreecz/vpsadminos.git`; target `staging`.
- Freshly fetched `origin/staging` and feature base:
  `a54f3d6722243d122bca65e2b69a0408392860ec`.
- Base tree: `57625271e722b580f8b2fe2e10f138fba2bd28d7`.
- Registered worktree: `vpsadminos-staging-diagnostics`, at
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos-staging-diagnostics`.
- Branch: `2026-11-29-livepatch-staging-diagnostics`.
- Final head: `36f2e581d38ecff760b6319e88159bbae91ba3fc`.
- Final tree: `97c60afce638b1561253347d36aa7714b0f69ff6`.
- Clean index/worktree. Exact base/head portal comparison captured.
- Complete range: exactly the two logical commits below, in the requested order.

| Order | New commit | Reviewed/tested source owner | Equal stable patch ID |
| ---: | --- | --- | --- |
| 1 | `3f39ecea1c8b9f54221ec31fd573993c1d582b7d` | `b3f00a2ed226323950f39b2f25c59cf7b9272bf1` | `4aa8414583a8d175d345f6fc9331947d6f0add0f` |
| 2 | `36f2e581d38ecff760b6319e88159bbae91ba3fc` | `223ac7df3176108b82faf93fa047428bd9797944` | `9e911521d3e68c5842fb231f9cd2ad85e7408d33` |

The fresh branch started at the exact common parent of both reviewed owners.
Each was applied without conflict and committed normally with mandatory hooks.
The original complete message bytes and author name/email/timestamp were
preserved. Committer dates changed normally. Both per-owner `git range-diff`
comparisons show `=`. Original worktrees/branches/commits remain untouched;
these are patch-equivalent successors, not a claim that the old objects are
ancestors of the new series.

Both final owned blobs equal their reviewed source owners:

| Path | Equal final/reviewed blob |
| --- | --- |
| `tests/suite/dist-config/netif-bridge.nix` | `06605ad1b6ef9f11f35a6ff6689c5f865becbd05` |
| `tests/suite/system/install.nix` | `cb12c2e2f349b8b6e7e3a3a572d0167e5c354a7a` |

Full recursive tree-entry comparison proves all **2506 outside entries**,
including modes and object identities, equal staging. Exactly these two paths
differ from base: bridge +39/-1; installer +51/-6; total +90/-7.
`final.diff` SHA256: `ad99b8d020243f1bd984849f25e24ce3fb85a138bba2ce47bec6e4e66c589f7d`.
The base-owned `flake.lock` update from b87e591b to a54f3d67 remains byte-for-byte
unchanged; this range owns no lock or input update.

No obsolete approach, fixup, WIP, revert, merge, unused compatibility path,
generated update stream or repeated pin remains. The two owners stay separate
because they diagnose independent tests and preserve independent evidence.
There are no schema, on-disk, protocol or persisted-state migrations, no
supported path retirement, and no deployment/mixed-version change.

## Exact messages

Commit 1:

```text
tests: retain DHCP readiness failure diagnostics

The Arch DHCP guest can configure its addresses and routes while
systemd remains degraded. The readiness timeout currently loses the
failed unit and useful journal context.

Collect bounded container-exec health, network, journal and image
identity evidence before the failure unwinds. Keep the existing
readiness assertion and budget, and always rethrow its original
exception even if a diagnostic or its logging fails.
```

Commit 2:

```text
tests/system: retain installer output before teardown

Write installer output to the existing shared mount and preserve it
from the host before machine teardown. Keep the original command result
and print a bounded log tail when installation fails, even if its shell
transport cannot reply.

Refuse every dependent installed-system example after an incomplete
installation, so later shell calls cannot auto-start it while the
installer still owns the disks.
```

## Combined quick checks

Both commits ran normal Overcommit Nixfmt and KernelEntryCorrectness hooks,
then every commit-message hook, successfully. The inspected repository hook
framework is installed and executable. Initial new-worktree creation refused
its unsigned hook configuration; standard `overcommit --sign` resolved trust,
then the same existing exact-base worktree registered. No bypass/skip occurred.
Raw hook output and exact Ruby/GEM/PATH environment are retained in
`bridge-hooks.log`, `installer-hooks.log` and `hook-environment.json`.

Checks against the committed combined head:

- Nixfmt 1.5.0 check and `nix-instantiate --parse` pass for both owned Nix files.
- Full base-to-head `git diff --check` passes; both messages are byte-identical
  to the source messages and respect 80 columns.
- One metadata-only `nix eval --impure --json --expr ...` evaluates the actual
  combined source using the repository's locked nixpkgs and normal
  `tests/test-configs/ci.nix`; no derivation is built or VM started. The expression,
  argv, output and stderr are retained. Evaluation completed in 14.58 seconds;
  Nix copied a source from cache and emitted its existing `system` rename warning.
- Declared Ruby 3.4.12 syntax passes for freshly rendered bridge, ext4 installer
  and ZFS installer scripts. All three scripts equal their previously reviewed
  rendered bytes exactly:

| Render | Bytes | SHA256 |
| --- | ---: | --- |
| `bridge.rb` | 7024 | `39370457b88d6ae789ea261b4a5bdfcc6b092384dc1a38373331d6bb910382be` |
| `ext4.rb` | 9809 | `9a0c0bec05e8a385649a6ff929066bc67273ac344fac9a9485500ba20e701711` |
| `zfs.rb` | 11884 | `b1338b078e58f6ede851e8767418b2b1243b21122b78a6026ebca80b8bd25018` |

- The existing bridge fixture executes the readiness fragment extracted from
  the fresh combined render: success leaves diagnostics unused; original
  readiness call/options and exception/backtrace survive nonzero diagnostics,
  transport failure and logging failure. All seven diagnostics retain their
  time/output bounds and visible evidence. Passed.
- The existing installer fixture executes both fresh actual rendered scripts:
  ten status/transport/copy/printing/success scenarios and all 44 dependent
  refusals pass. Original status/error identity, exact installer command and
  2400s budget, bounded tail, host-side preservation after shared teardown and
  refusal before installed-machine access remain intact. No guest call or VM
  executes in these fixtures.

The exact fixture scripts, inputs, complete bounded stdout/stderr and command
receipts are retained at `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.staging-diagnostics-prep.oq9tvcbg`. These are disposable local review evidence;
no product fixture framework or tracking subsystem was added.

## Focused VM receipt reconciliation

Existing runs remain attributed to their original exact revisions. The combined
head was not launched as a VM or CI run. File/blob/patch equality, unchanged
outside source, and actual rendered-script equality establish unchanged source
behavior for each independent selector; they do not assert full image/store-path
identity across commit-version metadata.

| Selector | Exact tested head/tree | Retained result |
| --- | --- | --- |
| `dist-config/netif-bridge` | `b3f00a2ed226323950f39b2f25c59cf7b9272bf1` / `29111f9d25212f1b87ba43e9ded3d064dc9f397e` | One attempt, exit 0, 1/1 test, 514.13s; owned teardown complete |
| `system/install-zfs` | `223ac7df3176108b82faf93fa047428bd9797944` / `15fc5b68edbc51cf7d62e5d238295762fc1b0d77` | One attempt, exit 0, all 9 examples; script 2304.68s, wrapper 2935.51s; owned teardown complete |

Both are **non-reproduction only**. Neither identifies/fixes the original CI
failure's cause, and the original exact-head CI failure remains failed.
No failed diagnostic path fired in either passing VM run; induced fixtures
retain that boundary's evidence.

Bridge authoritative receipt:
`.netif-bridge-vm-resume.3w3h6p27/result.md`, with exact command/environment,
artifact hashes, actual-prepared identity and final-process closure beside it.
The actual normal-CI config was
`/nix/store/5k73wnrnkrbbzhwzqbfy3cskny5szk8x-os-test-dist-config-netif-bridge.json`,
SHA256 `9c6528c0f4bb8c4d432ce1160e78d81df9233a149f1d98d53f3089b77968b79d`.
Its two recorded system/squashfs path differences from preliminary flake metadata
remain in `actual-prepared-identity.json`; the pass binds to the actual native
configuration. The raw store JSON is now unavailable and the native config
symlink is dangling. Retained identity/hash/log/closure receipts remain intact;
this package did not rebuild or rerun it. Bridge source and reviewed/current
render bytes are exact matches; direct rereading of the disappeared raw VM JSON
is not claimed.

Installer authoritative receipt: `install-diagnostics-vm.md` and
`.install-diagnostics-vm/`. Its actual config is retained, SHA256
`e3bacb38bbe4505e5d307566a47faadc88023e28a997b1765f028b6f9bb40248`;
the fresh combined ZFS render was directly compared with that VM config's
actual script and is byte-identical. The ensured 137280-byte installer log
survived native teardown, SHA256
`74eb18e80298e955059dc27d10825c4cde6065e38d2cf366feae26eba907a3a8`.

No foreign process, source, CI, workflow, batch/payload, claim or session lifecycle
state was changed. Source/render/fixture command sessions are terminal, including
Nix evaluation session 84299; no long operation was started in this package.

## Review request and documentation

Proposed risk remains low: two reversible disposable-test diagnostic owners,
with original errors/readiness assertions/deadlines and installed-dependency
refusal preserved. Suggested affected lanes: general plus
architecture/repetition. Root assigns the retained reviewer and saved settings.
Review the full exact two-commit range, patch/message/blob equivalence,
independent logical ownership, migration/history conclusion, unchanged
source-behavior receipt reconciliation and remaining evidence boundary.

No new maintained documentation is useful for this history-only composition.
Owning source comments and complete commit descriptions remain the authoritative
failure/lifetime rationale. This packet is temporary branch/review evidence;
existing project testing/lifecycle documentation and recovery paths are unchanged.
Root owns acceptance, state/manifest tracking, publication and integration.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
