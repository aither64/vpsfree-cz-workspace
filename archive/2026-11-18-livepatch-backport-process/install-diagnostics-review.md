# Installer output diagnostics: final review packet

Package I's review finding is remediated and quick checks passed; lead
verification of the narrow fix is pending.
Owner: implementer1. Root owns acceptance, review assignment, publication and
integration. No VM, full CI, retry or push was performed.

Authority remains `design.md:11328–11474`, as root explicitly instructed for
this remediation. SHA256
`1a01aeac50aa00f5079470db0cb3735b7d38f606866468e40b5bdfaa11c3325d`
identifies the original dispatch snapshot; the whole design has since advanced.
This packet does not claim that hash identifies the current whole file, and
implementer1 did not modify the design.
Session/current, retained implementer1 workspace-write access and capacity were
verified before work. Existing plan/state remain authoritative session tracking.

## Exact revisions and history

- Repository: `git@github.com:vpsfreecz/vpsadminos.git`; target `staging`.
- Registered worktree: `vpsadminos-install-diagnostics`, at
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos-install-diagnostics`.
- Branch: `2026-11-29-livepatch-install-diagnostics`.
- Exact feature base/parent: `a54f3d6722243d122bca65e2b69a0408392860ec`.
- Final head: `223ac7df3176108b82faf93fa047428bd9797944`.
- Final tree: `15fc5b68edbc51cf7d62e5d238295762fc1b0d77`.
- Complete base-to-head series: this one commit only.
- Diff: only `tests/suite/system/install.nix`, +51/-6.
- Project index/worktree clean; explicit base/head comparison captured.

Fresh staging had advanced from the initially assigned `b87e591b` to `a54f3d67`.
Root explicitly steered this package to `a54f3d67` before source edits. The
intervening commit changes only `flake.lock`; that drift is base-owned and is
not part of this feature diff. A clean zero-feature rebase applied the steer.
Registration retained its honest creation history; no private metadata was
changed to redefine a historical base.

Exact commit message:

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

No obsolete approaches, follow-up fixups, migrations, persisted-format changes,
dependency/pin/generated-update streams or unused compatibility paths exist.
Already merged history and batch worktrees/payloads were untouched.

## Behavior and acceptance boundary

The exact existing `vpsadminos-install --root /mnt --flake
/mnt/etc/vpsadminos#vpsadminos-installed --no-root-password` command retains
`installer.succeeds` and its 2400-second budget. Only stdout/stderr redirection
is appended, to `/run/osvm/shared-dir/installer-install.log`.

The existing shared-directory host API supplies the source log path;
`installer.send(:tmpdir)` supplies the existing artifact directory, following
the neighboring `fallocate-deadlock` test convention. The example's ensure
copies the full log to artifact-root `installer-install.log` before native
machine teardown destroys the shared mount. It does not call a guest-shell
copy/read command. On failure it prints at most the final 16 KiB from the
captured host file. Copy/read/printing failures cannot replace the pending
original installation exception, and diagnostic failures are reported when
diagnostic output is available.

A local completion flag becomes true only after the installer and its existing
post-install assertions complete. One local prerequisite is the first statement
of all six installed-system examples (five for ext4, six for ZFS): initial
boot, pool initialization, optional ZFS bodies, persistent container, rebuild,
and persistent-state reboot. Each raises when installation is incomplete,
before any installer or installed-machine call. These unexecuted examples remain
failures. Existing successful paths, all post-install assertions and unrelated
examples remain intact.

Review remediation: the first version guarded only immediate boot. Root's
finding established that later shell calls could auto-start `installed` while
the installer still used its disks. The requested narrow fix adds the shared
local prerequisite to every dependent example. The installation command,
2400-second budget and complete diagnostic capture/tail block are byte-identical
to reviewed head `49dffa2cf9f0d80004a2da319af4cadcdc1ec8d7`. The same unpublished
commit was amended; no fixup remains in the final series.

No installer implementation, kernel, ZFS, launcher, runner/configuration,
timeout or polling changes were made. The change provides missing evidence;
it does not establish the cause of the old installer failure or claim the
installation itself is fixed. Revert restores prior test behavior; there is no
production deployment or mixed-version ordering.

## Quick checks and evidence

Used the repository-declared existing Ruby 3.4.12, nixfmt 1.5.0 and Nix tools.
Both actual scripts were evaluated from the new source using
`t = import ./tests/suite/system/install.nix { pkgs = f.inputs.nixpkgs.outPath;
rootFs = "ext4"; }` or `rootFs = "zfs"`, then
`t.config.testScripts.default.script`. `ruby -c` passed for both. Rendered files:

- `/tmp/lp-install-review-fix.0J3ag0/ext4.rb`, SHA256
  `9a0c0bec05e8a385649a6ff929066bc67273ac344fac9a9485500ba20e701711`.
- `/tmp/lp-install-review-fix.0J3ag0/zfs.rb`, SHA256
  `b1338b078e58f6ede851e8767418b2b1243b21122b78a6026ebca80b8bd25018`.

An inline Ruby check captured the actual rendered installation/boot example
blocks and executed ten induced scenarios: five per filesystem variant.
Installer exit 17, an unrecoverable transport IOError, host-copy EACCES,
diagnostic-print IOError, and success all passed their expected checks:

- Exact command/redirection and timeout 2400 remained unchanged.
- Original failure object and exit status survived; failure diagnostics made
  no additional guest calls.
- The full captured log remained readable after removing the temporary shared
  directory, modeling teardown; failure tails retained the final error and
  were bounded to 16 KiB.
- Host-copy/printing failures did not mask the original failure.
- All dependent examples refused before any extra installer call or installed
  access on failure: 44 refusal checks across the four failure modes and both
  variants. The installed-machine trap records any method access that could
  auto-start it; its access list stayed empty, including pool initialization.
  A successful installation permitted the original boot path.

This check used temporary host files and command-boundary stubs only; no guest,
VM, installer process or permanent fixture/launcher was created. It proves the
diagnostic/control-flow boundary, not a successful real installation.

`nixfmt --check tests/suite/system/install.nix`,
`nix-instantiate --parse tests/suite/system/install.nix`, focused and full-range
`git diff --check` all passed. Normal Nixfmt, KernelEntryCorrectness and all
commit-message hooks passed. No hook bypass; maximum message width is 71.

## Review routing and documentation

Proposed risk: low, reversible disposable-test diagnostics and a dependency
guard; no production/public contract or persistent-state change. Applicable
lanes: general plus architecture/repetition. Root assigns the retained eligible
reviewer and saved settings. Review the complete single-commit range and
independently conclude on scope, host-side preservation before teardown,
original-error preservation, dependent refusal, no migrations and no repeated
update streams.

| Topic | Reader/class | Authoritative home | Evidence/fidelity |
| --- | --- | --- | --- |
| Shared log preservation and dependent installation guard | Test maintainers; source rationale | `tests/suite/system/install.nix` | Existing host-path convention and ten actual-rendered-block scenarios |
| Shared mount lifetime and artifact upload | Test maintainers; existing test/runner reference | `docs/os/testing.md`, `osvm/lib/osvm/shared_dir.rb`, `.github/workflows/ci.yml` log glob | Shared data is destroyed at teardown; captured `.log` remains in the ordinary artifact root |
| Individual unresolved installer failure and next observation | Session participants; individual execution | `design.md:11328–11474` and this packet | Earlier CI failure remains at its original head; no new VM claim |

No separate project documentation update was useful: the narrow lifetime
rationale is next to the owning ensure, and existing runner/disk lifecycle
documentation remains accurate. No operational or recovery instructions were
moved or retired.

Session URL:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
