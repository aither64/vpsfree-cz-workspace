# Deployment topology for the two-node selective 6.12.113 track

## Scope and conclusion

This is a read-only deployment design. No branch, lock, build, machine,
generation, livepatch module, or production state was changed while preparing
it.

Use one published vpsAdminOS feature revision for both `node5.brq` and
`node25.prg`, and select it through one additional root input in a
vpsFree.cz-configuration feature branch. Keep each node on its existing
`production` channel, then override only its `vpsadminos` role to the new input.
In each node's system configuration, explicitly select the alternate track and
set both automatic loading hooks to false.

This is the smallest topology that isolates the candidate source revision to
the two named nodes. A separate confctl channel is unnecessary: confctl's
per-machine `inputs.overrides` has higher precedence than every selected
channel. The two machines may and should share the same override input, exact
vpsAdminOS revision, alternate track, and captured module artifacts.

A dedicated vpsAdminOS development branch is recommended, and an unmerged
candidate must be published on a retained remote ref so the exact commit is
fetchable. The branch name is not a runtime identity. The durable identity is
the full vpsAdminOS commit, its locked NAR hash and input graph, the production
Nixpkgs revision, the exact configured kernel target, and the captured producer
and module evidence. One branch is sufficient for both nodes. After the generic
capability is integrated and the ordinary production input can safely advance,
the special branch is no longer architecturally necessary, although workspace
policy retains it and the exact deployed revision and closures must remain
available through rollback.

Deploying a dormant generation does not authorize or perform activation. The
current livepatch policy excludes these already-Oopsed boot epochs. Manual
activation therefore remains blocked unless a separate incident-risk decision,
qualification result, production authorization, and applicable policy change
explicitly admit it.

## Exact inspected authorities

Remote-tracking refs were refreshed without pruning on 2026-12-03:

- vpsFree.cz configuration `origin/master`:
  `cd4a33258877b5fca5e92ee40d35dcc005a6dfed`.
- vpsAdminOS `origin/staging`:
  `a136df22632c164e0bcb225bfe20a900c4c41e3d`.
- confctl `origin/master`:
  `d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49`.

At configuration revision `cd4a3325`, `flake.lock` pins:

| Input | Exact revision | NAR hash |
| --- | --- | --- |
| `vpsadminosProduction` | `7019f933390d65284f5a1b0fc4ce51a35de6f55f` | `sha256-mlUAlhda0F80eRTiecXCGsUc+l1thydf4mFqg3mRd1M=` |
| `nixpkgsProduction` | `02c2b5b48355961ddce5bb2b7d5dd1a56449ed65` | `sha256-3bA0YD6HvigPzB3zsjIM2Q7KxflxFDV/+CqQG3n7F08=` |
| `vpsadminProduction` | `ddfc1510b31c5023205f36deb52b47813c86d28a` | `sha256-UGmQXgongh3xOk3IN+b4ImzKDVt3q27nzrK6PgLRXZg=` |
| `confctl` | `d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49` | `sha256-078svbFUIAjS3aZMN4XCkRwUAz0dJf/QtGqZwJxmUxM=` |

The production vpsAdminOS revision `7019f933` is an ancestor of current
`origin/staging`; the refreshed staging head is one commit ahead, an input
update. Building the candidate from a branch based on `7019f933` minimizes the
source delta against the deployed OS. A later rebase onto staging is acceptable
only with the normal review and exact-artifact requalification.

Relevant source contracts are:

- `vpsfree-cz-configuration@cd4a332:flake.nix:51-55` defines
  `vpsadminosProduction` following `nixpkgsProduction` and
  `nixpkgsUnstable`.
- `vpsfree-cz-configuration@cd4a332:flake.nix:100-104` maps the
  `production` channel's `vpsadminos` role to `vpsadminosProduction`.
- `cluster/cz.vpsfree/nodes/brq/node5/module.nix:4-6` and
  `cluster/cz.vpsfree/nodes/prg/node25/module.nix:40-42` both select only the
  `production` channel.
- `confctl@d8ab7d4:nix/modules/cluster/default.nix:46-64` defines
  `inputs.channels` and `inputs.overrides`.
- `confctl@d8ab7d4:nix/flake/mk-confctl-outputs.nix:251-281` folds channels
  left-to-right and then merges `inputs.overrides`, so an override wins.
- `confctl@d8ab7d4:nix/flake/mk-confctl-outputs.nix:457-464` passes the
  selected `vpsadminos` role input to `vpsadminos.lib.vpsadminosSystem` while
  using the separately selected Nixpkgs role.
- `confctl@d8ab7d4:docs/flake-inputs.md` documents that multiple channels may
  override earlier roles and per-machine overrides take precedence over all
  channels.

The exact production vpsAdminOS source has no track selector today:

- `vpsadminos@7019f933:os/modules/services/livepatches/default.nix:32-42`
  filters the registered catalog only by configured kernel version and assigns
  the whole result to `selectedCatalog`.
- Lines 84-104 assert the canonical ordinal, published/rollback release, and
  predecessor chain for every selected member.
- Lines 619-659 expose only `enable`, `autoApproveTaskPause`, `loadOnBoot`, and
  `loadOnSwitch`. Defaults are `enable=true`, `loadOnBoot=true`,
  `loadOnSwitch=false`, and `autoApproveTaskPause=false`.
- `docs/os/livepatches/process.md` requires an exact contiguous root-to-tip
  canonical stack, newest-first rollback, and full convergence at every
  boundary. `docs/os/livepatches/6.12.113.md` makes release 3 convergence a
  semantic prerequisite for release 4 and excludes already-Oopsed boots from
  preventive activation.

The configuration repository currently has no `services.live-patches` setting.
Both nodes therefore inherit the vpsAdminOS defaults, including boot-time
loading. The candidate node configuration must override them explicitly.

## Minimal architecture

### One general vpsAdminOS feature revision

The vpsAdminOS feature must contain no site or node names. It adds a general
explicit track selector and a native-rooted alternate track for Linux 6.12.113:

| Alternate ordinal | Payload source | Required predecessor |
| --- | --- | --- |
| 1 | canonical `6.12.113.2` payload | native 6.12.113 |
| 2 | canonical `6.12.113.3` payload | alternate ordinal 1 |
| 3 | canonical `6.12.113.4` payload | alternate ordinal 2, fully converged |
| 4 | canonical `6.12.113.5` payload | alternate ordinal 3 |

Canonical `.1` through `.5` identities remain immutable. Every alternate batch
has a distinct track identity, module name, digest, predecessor check,
published uname label, rollback uname label, and captured artifact. Its manifest
reports the included fix IDs and explicitly reports
`nfs-sysfs-client-lifetime` as omitted. The alternate track is mutually
exclusive with the canonical track.

The selector should be one new typed option with a canonical default. The exact
option/value name is part of the future vpsAdminOS implementation; this topology
uses the concrete proposed interface:

```nix
services.live-patches.track = "selective-6.12.113-without-nfs-sysfs-client-lifetime";
```

The default value must keep the existing canonical behavior. Merely making the
alternate catalog available must not select or load it.

### One configuration input, overridden on two machines

On a vpsFree.cz-configuration feature branch, add one root input mirroring the
production OS input's dependency follows:

```nix
vpsadminosSelective612113 = {
  url = "github:vpsfreecz/vpsadminos";
  inputs.nixpkgs.follows = "nixpkgsProduction";
  inputs.nixpkgsUnstable.follows = "nixpkgsUnstable";
};
```

Pin it to the full reviewed feature SHA through confctl, never by manually
editing `flake.lock`:

```sh
confctl inputs set --commit vpsadminosSelective612113 \
  FULL_REVIEWED_VPSADMINOS_FEATURE_SHA
```

Keep `inputs.channels = [ "production" ];` unchanged and add the same override
inside each machine's existing cluster declaration:

```nix
inputs.overrides.vpsadminos = "vpsadminosSelective612113";
```

The only consumers are:

- `cluster/cz.vpsfree/nodes/brq/node5/module.nix`
- `cluster/cz.vpsfree/nodes/prg/node25/module.nix`

This established repository pattern was previously used for exact
machine-local vpsAdminOS baselines: configuration commits `6639705f` and
`261c09cb` added dedicated inputs, while `4658fc92` and `ba2fcd76` selected
them with `inputs.overrides`; `8748a60f` and `a310b876` later removed the
temporary overrides. There is no current per-node vpsAdminOS revision override.

In each node's `config.nix`, select the alternate track and disable all
automatic mutation:

```nix
services.live-patches = {
  track = "selective-6.12.113-without-nfs-sysfs-client-lifetime";
  loadOnBoot = false;
  loadOnSwitch = false;
  autoApproveTaskPause = false;
};
```

The existing per-node kernel mechanism is separate. `configs/node/base.nix:35`
selects `boot.kernelVersion` from `configs/node/kernels.nix`; its static maps
are empty and an ignored `kernels.json` may reflect each running kernel. It can
keep a build on 6.12.113, but it cannot select a vpsAdminOS source revision or a
livepatch track. Before building, refresh and record both nodes' exact runtime
kernel values, then require evaluation to select 6.12.113 for both candidates.

## Prepared build and qualification path

All commands below are a future procedure and require the appropriate package,
review, and production authorization. They were not run for this investigation.

1. Implement the general track capability on one vpsAdminOS feature branch
   based on the exact production revision `7019f933...` unless review chooses a
   newer baseline. Publish and retain its exact reviewed head. Both machines use
   this same commit.
2. Complete quick checks and independent review in vpsAdminOS. Build and capture
   all four alternate producers with canonical `.1-.5` artifacts unchanged.
   Prove the alternate root contains only the `.2` payload, the omission record
   is explicit, and every module has the new track/module/digest/uname lineage.
3. On the configuration feature branch, add the root input and the two
   per-machine overrides above, pin the exact vpsAdminOS SHA with
   `confctl inputs set --commit`, and inspect the generated lock diff. Require
   the new input to follow the existing `nixpkgsProduction` and
   `nixpkgsUnstable` roots; no existing production input may move.
4. Refresh the read-only runtime-kernel inventory for exactly the two nodes, or
   otherwise record an authoritative equivalent snapshot. Confirm that each
   evaluated system selects kernel 6.12.113 and the same feature/Nixpkgs input
   tuple. Record both system derivations and all livepatch producer/module store
   paths.
5. Build without deployment:

   ```sh
   confctl build cz.vpsfree/nodes/brq/node5
   confctl build cz.vpsfree/nodes/prg/node25
   ```

   Stop if either starts an unexpected local kernel build; the intended exact
   kernel and livepatch outputs must come from the reviewed build/cache path.
6. Run the full alternate-track capture and qualification against the exact
   final configuration inputs, not merely the vpsAdminOS branch's own default
   lock. Prove native -> alternate 1 -> 2 -> 3 -> 4 and reverse 4 -> 3 -> 2 -> 1
   -> native, with full convergence at every boundary. In particular,
   alternate ordinal 2 (canonical `.3` payload) must fully converge before
   ordinal 3 (canonical `.4` payload). Include exact-build artifact inspection,
   included/omitted coverage, manager mutual-exclusion refusals, failure and
   recovery cases, applicable fix oracles, and held NFS frames outside every
   alternate replacement set.
7. Rebuild both node closures only if the reviewed feature/configuration heads
   or relevant input graph changes. Preserve the exact capture and derivation
   receipts. A successful clean-boot campaign proves mechanics; it does not
   make the current already-Oopsed boots eligible.

## Prepared deployment and activation path

Deployment must be one node at a time under separate machine ownership. Keep
the configuration feature branch unmerged; deployment does not authorize its
integration.

1. Preflight both nodes read-only: exact boot ID, `uname`, configured and booted
   generation, kernel taint/Oops history, active modules, manager receipts,
   livepatch sysfs state, current stuck tasks, and service/workload health. Stop
   on an unknown module, non-native livepatch state, active transition, input or
   artifact mismatch, new warning, or missing recovery route.
2. Copy the already built generation without activation, using its explicit
   generation selector rather than rebuilding from a moving checkout:

   ```sh
   confctl deploy --generation GENERATION --copy-only cz.vpsfree/nodes/brq/node5
   confctl deploy --generation GENERATION --copy-only cz.vpsfree/nodes/prg/node25
   ```

   `--copy-only` copies closures and performs no switch.
3. Run `dry-activate` for node5's exact generation and inspect the plan:

   ```sh
   confctl deploy --generation GENERATION cz.vpsfree/nodes/brq/node5 dry-activate
   ```

   Then switch node5 with `loadOnSwitch=false` and `loadOnBoot=false`:

   ```sh
   confctl deploy --generation GENERATION --dry-activate-first \
     cz.vpsfree/nodes/brq/node5 switch
   ```

   Verify the
   selected input revisions, system generation, manager metadata, module
   inventory, and `live-patches status --json`; kernel livepatch state must
   remain native. Repeat the same dry-activate and switch sequence for node25
   only after node5's dormant deployment is accepted. `dry-activate` never
   loads patches, and successful `switch` does not establish livepatch
   activation.
4. Stop here under the currently supported policy. A separate explicit manual
   activation approval would have to name these already-Oopsed boot epochs and
   accept the incident-risk decision. Configuration deployment approval alone
   is insufficient.
5. If that separate gate is ever satisfied, activate one node at a time with
   explicit single-ordinal commands, never the bare aggregate load:

   ```text
   live-patches load 1   # alternate root: canonical .2 payload
   live-patches load 2   # canonical .3 payload
   live-patches load 3   # canonical .4 payload; only after 2 fully converged
   live-patches load 4   # canonical .5 payload
   ```

   After every command require the exact configured track, module and digest;
   `enabled=1`, `transition=0`, `replace=0`; the expected alternate published
   uname label; exact included fixes; and the explicit omitted NFS fix. Run the
   applicable health/workload checks and oracles before continuing. Any
   mismatch, timeout, blocker, warning, Oops, or workload regression stops the
   sequence. Do not force convergence or unload subsystems. Complete node5 and
   its observation window before considering node25.

## Rollback and recovery

Before any module is loaded, rollback is an ordinary generation/configuration
rollback: switch each node back to the retained production generation and
verify its input graph. Because both automatic hooks are false, a dormant
candidate switch has not altered kernel livepatch state.

After any alternate module is loaded, configuration rollback must not happen
first. Retain the candidate generation and its manager until live kernel state
is reconciled. From the active alternate tip, unload only newest first and wait
for full reverse convergence and module removal at every boundary:

```text
live-patches unload 4
live-patches unload 3
live-patches unload 2
live-patches unload 1
```

Start at the actual active tip after a partial rollout. Recheck exact predecessor
identity, exposed-fix oracles, workload health, receipts, and status after each
step. Only after native 6.12.113 is proven and all alternate modules are absent
may the node switch back to the retained ordinary production generation and the
configuration branch remove its override. Disabling automatic loading or
rolling configuration back does not unload modules.

If reverse convergence or manager cleanup cannot be proved, do not switch to a
generation that does not understand the loaded track. Preserve the candidate
generation and receipts, fail over or fence as required, and use the separately
approved reboot path. Reboot must target an exact approved native generation;
the current documentation does not yet qualify Linux 6.12.117 merely because
its source contains the NFS fix.

If configuration was rolled back prematurely, restore the exact selective
generation before attempting managed removal, or recover by the approved
reboot/failover procedure. Never use raw `rmmod`, a forced transition, or a
canonical manager to adopt the alternate modules.

Keep the vpsAdminOS feature ref, configuration branch, exact lock, both built
generations, module capture, and binary-cache closures through the entire
activation and rollback window. Removing the per-machine overrides is a later
reviewed cleanup after both nodes have returned to an ordinary integrated input
and no alternate live kernel state remains.

## Alternatives rejected

### Advance `vpsadminosProduction` and select the track per host

This becomes the preferred steady state only after the general track capability
is integrated, reviewed, and safe as the production OS revision. It is rejected
for the initial two-node experiment because changing `vpsadminosProduction`
changes the source revision used by every production node's next build, even
when the canonical selector leaves their runtime behavior unchanged. The task
does not justify broadening a candidate manager/catalog revision to the fleet.

### Add a dedicated confctl channel

A channel mapping only `vpsadminos` to the new input would work if appended
after `production`, but it adds an unnecessary fleet grouping abstraction.
`inputs.overrides` already supplies stronger, explicit machine-local precedence
and matches established repository practice. Add a channel later only if the
alternate input becomes a maintained cohort rather than a two-node rollout.

### Use two vpsAdminOS branches or inputs

The nodes use the same base kernel, payload set, selector, and transition order.
Splitting them would create duplicate input graphs and artifact identities,
double qualification work, and make drift more likely without isolating a real
compatibility difference.

### Filter `.1` or override module packages only in site configuration

Current `selectedCatalog` contains the complete kernel-version catalog, and the
canonical `.2-.5` modules embed ordinal, predecessor, published-release, digest,
and callback checks. A Nix list filter, raw module package override, `insmod`, or
configuration-only exclusion cannot turn those bytes into a native-rooted
track. It would also bypass manager, monitoring, coverage, and rollback
contracts.

### Reuse canonical release or uname identities

This would falsely report that the NFS correction is present and would collide
with the immutable canonical lineage. The alternate track must have distinct
identities and explicit omitted-fix coverage even though it reuses reviewed
payload source.
