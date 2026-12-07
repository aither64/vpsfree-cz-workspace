# Current persistence and kernel CI recommendation

implementer1, 2026-12-07. Planning evidence only. Exact remote staging head
**`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`**, verified by SSH
`git ls-remote origin refs/heads/staging` at 20:40 UTC. Canonical bare source
reads only; no tests, builds, Nix evaluation, dispatch, code changes or commits.
Only this file is owned/written by this package.

## Decision in plain language

Keep the persistence transition test, but run it for relevant changes and in
the retained full-suite safety net. Its old baseline is deliberate: it proves
that a healthy existing NixOS guest can adopt today's compatibility module
without changing account IDs or losing persistent data. It is not made obsolete
by installing fixed host userspace.

Keep the kernel umbrella in normal CI and stop selecting its four duplicate
split cases there. The umbrella currently has **two VMs**, not one: cgroups v1
and v2. It contains eight scripts. The separate CPU-view-v2 test and syslogns
test provide additional coverage and must remain.

## Persistence: current purpose and support boundary

The current [test](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/dist-config/nixos-persistence-upgrade.nix)
and [twelve variants](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/fixtures/nixos-persistence-guests.nix#L295)
are unchanged from the November investigation. Introduced by
[d3bf74bc](https://github.com/vpsfreecz/vpsadminos/commit/d3bf74bc92ea0ced100df12ba10e1dadd7fd1ec5),
they protect guest compatibility-module adoption, not a host OS release upgrade.

- [Baseline module source](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/fixtures/nixos-container-persistence.nix):
  immutable `1150e37b1cc997b1728f2fda806a3433ef55b798`.
  Candidate module is the checkout under test. Releases are pinned 25.11,
  the current 26.05 fixture input and unstable; `stateVersion` remains22.11.
- Real old activation establishes healthy allocation maps. A new account
  challenges allocation; candidate adoption, repeated activation and restart
  must preserve original IDs, maps, file ownership, payload checksum,
  machine ID and bind identity. Fresh, root-backed, declared, ancestor,
  dependent/direct bind and failure-refusal layouts cover different contracts.
- The [current guest documentation](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/docs/containers/nixos.md#persistent-allocation-state)
  still supports these compatibility modules and independent guest adoption.
  Healthy guests retain their nixpkgs pin, storage and stateVersion; rollback
  can reintroduce the old ordering defect. Module availability is distinct from
  upstream security support. Nothing inspected declares this transition ended.
- New26.11 module support does not retire25.11/26.05 guest state. This suite is
  not an inventory of which versions currently run in production.

Nearby coverage is complementary:

| Existing current check | What it covers | Why it does not replace this transition |
| --- | --- | --- |
| [`checks.x86_64-linux.nixos-container-persistence`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/nixos-container-persistence-check.nix), retained in CI build | Three-release module evaluation and generated mount/activation shell control flow | [Shell fixtures use mount/allocator doubles](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/nixos-container-persistence-shell.sh#L1), not actual guest legacy allocation and retained data across adoption/restart |
| [`upgrade/impermanence-from-2abbe3cc1c10@v1/@v2`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/upgrade/impermanence-from-2abbe3cc1c10.nix#L1) | Old host userspace writer → candidate host userspace, live run/root/payload continuity, saved daemon state repair and cleanup | Different source boundary and component: keeps guest running on old host kernel while replacing host userspace; does not adopt the guest's compatibility module or challenge guest UID/GID allocation |
| [`dist-config/nixos-resolvers`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/dist-config/nixos-resolvers.nix) and ordinary guest boot tests | Existing guest startup/network/resolver behavior | No old-to-new module transition with challenged allocations and persistent ownership assertions |

The [retirement policy](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/docs/os/testing.md#userspace-upgrade-test-lifecycle)
requires an ended support boundary or verified real-transition replacement;
age, flakes or missing caches are not retirement evidence. The specific
2abbe host-state transition also explicitly records retirement evidence as
unestablished. Do not silently apply that test's retirement header to this
different guest test; the general support/replacement principle still applies.

**Recommended small plan:** retain registration, twelve scenarios and existing
`ci` tag, and keep the pure persistence check in every applicable build.
The workflow selector can omit the costly VM transition on clearly unrelated
pushes while full CI, manual full qualification and the agreed scheduled
safety net still include it. No retag is necessary for that design. This
changes feedback frequency; it does not prove equivalence of omitted checks.

Conservative relevant-change categories supplied to selector owner implementer3:

- Guest modules and exports: `os/lib/nixos-container/**`, `flake.nix`,
  `flake.lock`, `nix/flake/**`; input changes can change guest nixpkgs or
  impermanence behavior even when the test file is untouched.
- Owning fixture/check/test files: `tests/suite/dist-config/nixos-persistence-upgrade.nix`,
  `tests/fixtures/nixos-container-persistence.nix`,
  `tests/fixtures/nixos-persistence-guests.nix`,
  `tests/nixos-container-persistence*`.
- Shared host/guest execution dependencies: `osctld/**`, `osctl/**`,
  `libosctl/**`, OS base/image/build configuration (`os/**` as conservative
  fallback), `osvm/**`, `test-runner/**`, `test-runner.sh`, shared test builders,
  machines/configurations and workflow/selector changes.
- Unknown or unclassified shared changes fall back to full coverage. These are
  planning categories, not an already-verified path allowlist.

**Alternatives:** manual-only retagging loses the promised full `ci` safety net;
deletion loses unique real-transition coverage. Neither is justified merely by
the age of1150e37. If the user intends to end compatibility with old guest
module/state/rollback paths, that is the remaining product support decision.
Retirement should record that decision or replacement proof and remove only
exclusive helpers/docs; preserve the still-supported pure activation checks.

## Kernel: exact current overlap, topology and preferred selectors

[Current umbrella](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/kernel/vpsadminos.nix)
imports only misc, tmpfs and uptime. November's14-script overlap is historical;
**the current overlap is eight scripts**:

| Keep in `kernel/vpsadminos` CI | Duplicate split selector to retain for direct diagnosis, without `ci` |
| --- | --- |
| `misc-attrs`, `misc-mknod`, `misc-nice`, `misc-oom-kill`, `misc-proc` | [`kernel/misc`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/kernel/misc.nix) |
| `tmpfs-cgroups-v1` | [`kernel/tmpfs/cgroups-v1`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/kernel/tmpfs/cgroups-v1.nix) |
| `tmpfs-cgroups-v2` | [`kernel/tmpfs/cgroups-v2`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/kernel/tmpfs/cgroups-v2.nix) |
| `uptime` | [`kernel/uptime`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/kernel/uptime.nix) |

Both forms import the exact same assertion/script owners and
[`common.mkMachine`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/kernel/vpsadminos/common.nix).
Each VM selects unstable,8vCPUs,2sockets×4cores and the tank disk fixture.
The umbrella has cgv1+cgv2 VMs and up to6 concurrent scripts; v1 runs its
tmpfs script, while misc/tmpfs-v2/uptime select cgv2. The four split cases each
have one VM with the corresponding cgroup mode, also `testScriptJobs=6`
(actual script concurrency is capped by their script count).

There is a configuration difference: umbrella cgv2 additionally imports
[`loadavg.machineConfig`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/kernel/vpsadminos/loadavg.nix#L63),
declaring two non-autostart load-generator containers. It no longer selects
the loadavg script, so those declarations add no distinct assertion. Shared VM
execution can affect interference/timing; scripts contain no additional
cross-VM assertion that requires running both umbrella and split forms.

**Prefer retaining umbrella CI:** this preserves its existing shared topology
and script bodies and removes four duplicate configured VMs (32 aggregate
declared vCPUs plus their memory/shared-memory reservations and image work).
The scheduler budgets the sum of declared machine resources, not just active
scripts. These are avoided resource demands, not predicted wall-time savings.
Keeping split CI instead would remove the two-VM umbrella but retain four VMs
for the same eight assertions. It improves isolation at higher fixture cost;
that is a reasonable alternative if future evidence requires isolation, not
the smallest speedup now.

Do **not** remove these distinct current selectors:

- [`kernel/cpu-view/cgroups-v2`](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/suite/kernel/cpu-view/cgroups-v2.nix):
  two VMs, unstable cgv2 semantics plus a stable VM with128-CPU affinity mask
  topology and livepatches disabled. It passes `nativeAffinity` metadata/probes
  absent from umbrella. Added by
  [3bee5e339](https://github.com/vpsfreecz/vpsadminos/commit/3bee5e339dd23fb57d57955f7a63cbb9d0cac03f).
- `kernel/syslogns`: umbrella no longer imports it.
- [Kernel-specific6.18.49 cases](https://github.com/vpsfreecz/vpsadminos/blob/f2b3b9820d7b4d59a28d2b11a506b3ab098bba70/tests/kernel-specific/6.18.49/default.nix),
  including cgroups-v1 CPU view, loadavg, memory view, namespaces/tracing and
  release-owned regressions; also stable/rollback short-affinity cases. They
  are not covered by the current umbrella.

Retain direct split CLI selectors without `-t ci`, e.g.
`./test-runner.sh test kernel/misc`. For CI-filtered focused diagnostics, use
the canonical umbrella script selector, e.g.
`kernel/vpsadminos#misc-attrs`. The current workflow always adds a native tag;
removing a split's `ci` tag means a focused dispatch with that old split pattern
and `test_tag=ci` no longer selects it. The implementation must document this
choice or deliberately preserve a diagnostic dispatch route rather than
silently claiming the old dispatch remains equivalent.

## Future implementation acceptance, not checks executed here

1. Compare discovery lists before/after: default/full CI selects every one of
   the eight kernel assertion keys exactly once; keeps CPU-view-v2's stable and
   unstable assertions, syslogns and kernel-specific ownership unchanged.
2. Verify umbrella generated configurations retain cgroup modes, kernel profiles,
   CPU geometry, machine resources and script bodies; preserve supported
   focused selectors or document their intentional replacement.
3. Exercise selector decisions for relevant/irrelevant pushes, input/shared-path
   changes, full manual override and scheduled full suite. Full selection still
   contains all twelve persistence variants and separate host impermanence cases.
4. Run existing fast persistence evaluation/shell checks after applicable edits,
   then required independent review and representative/native CI under the
   repository workflow. Verify real activation/restart/data assertions remain;
   no timeout, cycle or coverage reductions are part of this recommendation.

No additional support-history investigation is needed to choose this plan.
Deleting the guest transition would require a separate explicit support decision
or verified replacement evidence. Project source is unchanged.
