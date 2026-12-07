# gh-runner5 design and verification brief

Status: runner, DNS, unmanaged monitoring inventory and VPS-to-node mapping
settled for `implementer0`; no remaining design blocker. Lead accepted this scope
extension after the user's monitoring clarification. User confirmed the hosting
node as `node1.stg`; existing node metadata supplies its full identity below.
Design owner: `architect0`. Investigation made no application changes, worktree
mutations, builds or remote host connections, and read no secret values. One bounded
read-only `vpsfreectl -o id,node_id vps show 31016` attempt returned HTTP 401;
no retries or authentication changes were made. User placement supersedes lookup.

## Scope and evidence

Add generic GitHub runner `gh-runner5.int.vpsadminos.org`, IPv4
`172.16.4.41/32`, on user-provided VPS **31016**. User owns deployment and secret
installation; default integration and live DNS changes are not authorized.
The user's later clarification includes the existing vpsFree monitoring/VPS
inventory for this runner. Keep its system configuration in the org repository;
vpsFree configuration holds only its unmanaged metadata, DNS and node mapping.

Inspected canonical repository heads:

- `vpsadminos-org-configuration`: `c1d70e170ec10a5e53f46163f1dec2cbeaaecd5d`.
  No tracked `AGENTS.md`; follow existing files, flake shell and Overcommit hook.
- `vpsfree-cz-configuration`: `86e19685313270d88e4db30038c056ce4b807abd`.
  Read its `AGENTS.md`; DNS belongs to this repository.

Use `cluster/org.vpsadminos/int.gh-runner3/{config,module}.nix` as the template.
Runner 4 is intentionally restricted to `amd-livepatch` with
`noDefaultLabels = true`; those overrides must not be copied. Preserve the
generic defaults inherited by runner 3.

## One implementation package

Execution owner: `implementer0`, allocated by lead. Own the complete
additive change, quick checks, commits, publication evidence and follow-up fixes
across both repositories. DNS and monitoring inventory are small coupled changes,
not separate packages.
Routine technical clarification is with `architect0`; scope changes go to lead.

| Repository | Owned deliverable/files |
| --- | --- |
| `vpsadminos-org-configuration` | New `cluster/org.vpsadminos/int.gh-runner5/config.nix` and `module.nix`; generated `cluster/cluster.nix` |
| `vpsfree-cz-configuration` | `configs/internal-dns/zone.vpsadminos.org.`; one new block in `cluster/org.vpsadminos/cluster.nix`; one new entry in `data/vpsadmin/containers.nix` |

For `config.nix`, retain the three imports (`environments/base.nix`,
`profiles/ct.nix`, `configs/gh-runner.nix`) and `system.stateVersion = "26.05"`;
set runner name to the new FQDN. For metadata, copy runner 3's NixOS spin,
`nixos-stable`/`os-staging` channels, services and tags; change machine key,
hostname and primary IPv4 only. Regenerate discovery using `confctl rediscover`
and inspect that `cluster/cluster.nix` gains exactly the new module.

Add `gh-runner5.int IN A 172.16.4.41` adjacent to existing runner records. Bump
the zone SOA serial monotonically using its `YYYYMMDDNN` convention: inspected
serial `2026081001` becomes `2026120601` if still current, otherwise use the next
appropriate serial above the implementation base. Keep TTL and other records.

In vpsFree's `cluster/org.vpsadminos/cluster.nix`, clone the neighboring
unmanaged runner1/2 metadata with machine key `org.vpsadminos/int.gh-runner5`:

- `managed = false`, `spin = "nixos"`, existing `nixos-stable`/`os-staging`
  channels, and `container.id = 31016`.
- `host.name = "gh-runner5"`, `host.domain = "int.vpsadminos.org"`, primary
  address `172.16.4.41`, prefix `32`.
- `services.node-exporter = { };` only. No `nix-serve` declaration, custom tags,
  alert recipients or monitoring overrides; use the runner1/2 defaults.

This gives `monitoring.enable = true` and `machineType = "vps"` through the
existing metadata defaults. `modules/clusterconf/monitor/default.nix` includes
unmanaged hosts in `infra` exporter/ping targets; the endpoint is
`gh-runner5.int.vpsadminos.org:9100`. It does not require managed deployment
ownership or a special tag. The org host already exposes the node exporter to
mon1/mon2 through its unchanged monitoring module.

Required dependency: `modules/clusterconf/alerter/default.nix:45` reads
`confData.vpsadmin.containers.<FQDN>.node.fqdn` for each monitored container to
inhibit container alerts when its host node is down/booting. Add exactly one
`"gh-runner5.int.vpsadminos.org" = { node = { ... }; };` record in
`data/vpsadmin/containers.nix`. User supplied placement `node1.stg`; corroborating
identity is `cluster/cz.vpsfree/nodes/stg/node1/module.nix`, also already used by
the alerts1/grafana entries in the data file. The exact new record is:

```nix
"gh-runner5.int.vpsadminos.org" = {
  node = {
    domain = "vpsfree.cz";
    fqdn = "node1.stg.vpsfree.cz";
    id = 400;
    location = "stg";
    name = "node1";
  };
};
```

Do not run a whole-fleet generated-data refresh or add runners
3/4 as incidental cleanup. No Alertmanager implementation change is needed.

Dependencies: lead-provided own-session worktrees and normal initial tracking,
hooks and commit preparation. Hosting-node identity is resolved; final readiness
requires the single data mapping and successful consumer verification.
Fresh upstream differences affecting these paths require reconciliation by owner.

## Invariants and compatibility

- Shared runner configuration, input pins and all existing runners stay intact.
- Preserve existing runner group `vpsAdminOS runners`, organization URL
  `https://github.com/vpsfreecz`, sandboxing, job cleanup, test state and GC.
- No schema, API, persisted-format or migration change. Existing and new hosts
  can run together; neither a coordinated fleet rollout nor input bump is needed.
- Add monitoring/VPS data for runner5 only. Keep other fleet inventory, public
  DNS and reverse DNS unchanged. Internal forward DNS remains the DNS scope.
- VPS 31016 belongs in vpsFree's existing `container.id` metadata. The org repository's
  cluster extension and pinned confctl `d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49`
  metadata schema have no `container.id` option; do not copy the site-specific
  schema there. Keep the org host managed and the vpsFree counterpart unmanaged.
- Keep credential values out of all source, logs and records.

## Secrets and operator handoff

The host secret explicitly consumed by `configs/gh-runner.nix` is the GitHub
runner token at **`/private/gh-runner/token.txt`**, inside VPS 31016. The service
runs as `github-runner:github-runner`; the operator must provision the token with
permissions compatible with the pinned NixOS runner module before activation.
Exact token type/permissions are a bounded handoff verification item; no existing
token or live host was inspected. Do not copy runner registration/state from
another host. The new host needs its own registration under its new name.

The shared runner config does not enable a Nix cache signing service or reference
a cache private key. The `nix-serve` metadata label inherited from runner 3 alone
does not create that service. The cache's `/private/nix-serve/cache-priv-key.pem`
belongs to the cache host, not this runner. Existing vpsAdminOS workflows receive
`VPSADMINOS_CACHE_SSH_KEY` from GitHub Actions secrets and create temporary job
keys; these are not an additional static runner upload requirement.

User deployment prerequisites remain unverified: correct VPS/IP assignment,
NixOS container bootstrap, SSH reachability and `/dev/kvm` availability for jobs.
DNS must be applied on the internal name servers by the operator before relying
on the FQDN. User must also deploy the monitor and alerter configurations for
the new monitoring target and host-down inhibition to take effect; these source
changes do not update running monitoring services. Existing consumers are
`cz.vpsfree/containers/prg/int.mon{1,2}` and
`cz.vpsfree/containers/prg/int.alerts{1,2}`. A failed initial registration is investigated via
`github-runner-runner.service`; preserve credentials and registration state.
For rollback, user restores the previous system generation after draining any
job. Removing an applied DNS record requires another higher SOA serial, not
restoration of an older serial. No deployment/recovery operation is executed here.

## Acceptance, checks and evidence

Quick checks in each repository's declared Nix environment, with hooks intact:

1. `git diff --check`; `nixfmt --check` on changed Nix files. Confirm
   the complete diff is only the three org runner paths, DNS zone, one unmanaged
   metadata block and its one VPS-to-node data entry.
2. `confctl ls`/targeted inventory evaluation confirms the new managed NixOS
   machine, FQDN, IP/prefix, channels and tags alongside unchanged neighbors.
   Evaluate its toplevel derivation path without building, using
   `confctl.machineKeys` and the selected `confctl.build.<key>.toplevel.drvPath`.
   This checks imported NixOS options; source comparison checks generic labels.
3. Validate the DNS zone with `named-checkzone vpsadminos.org` after substituting
   `@fqdn@` as `configs/internal-dns/default.nix` does (e.g.
   `ns1.int.prg.vpsfree.cz`). Confirm exactly one new A record and a larger serial.
4. Evaluate vpsFree inventory: runner5 is unmanaged, monitored, container 31016,
   machine type `vps`, correct FQDN/IP and node-exporter port, with no custom tags
   or alert routing. Evaluate real monitor configuration and confirm exactly one
   new `infra` node-exporter target per monitor with `machine_type = "vps"`.
   Reuse the repository's existing real-module evaluation approach from
   `tests/prometheus/infra-monitoring-config.nix` if a targeted expression is
   needed; do not create a new checked-in harness.
5. After adding the node mapping, force the real Alertmanager configuration
   for both alerters (existing confctl toplevel `drvPath` evaluation is sufficient
   to catch the missing data lookup). Inspect its new inhibition rule: target
   FQDN is runner5; source FQDN is `node1.stg.vpsfree.cz`; existing
   `NodeDownCritical|NodeDownFatal|HypervisorBooting` matching stays unchanged.
6. Record exact base/head for both repositories, changed paths, commands/results,
   secret handoff assumptions and no-migration/whole-history conclusion for lead.

No new test harness or runner job test is needed for an unchanged shared module.
No full system build or long integration test is planned for this additive
inventory/zone change; start with targeted consumer configuration evaluation.
If evaluation exposes a concrete need, report it and use
the monitor workflow for an authorized long check. Stop unexpected kernel builds.
Lead invokes mandatory independent review after all intended commits and quick
checks, before any longer verification. User deployment and live runner/DNS
usability remain explicitly unverified.

No permanent project documentation change is needed: existing runner cleanup
documentation remains accurate, and this one-host bootstrap belongs in session
handoff. Lead owns plan/state/portal updates and implementation allocation.

## Accepted repair addendum: fresh-runner startup

Status: settled for existing owner `implementer0`. User explicitly corrected
runner5 to `system.stateVersion = "26.05"` and directed "merge that fix right
away"; lead owns the approved `vpsadminos-org-configuration` → `master`
integration after quick checks and required independent review. User retains
deployment ownership; no remote mutation is authorized by this repair.

Evidence: [live verification](live-verification.md) establishes that the first
plain `check-cgroup.bash` prestart command fails with `226/NAMESPACE` because
`/var/lib/github-runner/runner/.current-token` is absent on first boot and is a
mandatory `InaccessiblePaths` entry. The later stock privileged unconfigure
step would create it, but is never reached. Original token file and executable
exist; no secret values were read.

Exact stock source inspected: locked nixpkgs
`64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`,
`/nix/store/qakjiwj73asprzx1j6zrh44va82qm9nj-source/nixos/modules/services/continuous-integration/github-runner/service.nix`.
It orders `+unconfigureRunner`, unprivileged configure, then work-directory
setup. Unconfigure copies the root-only token into `.new-token` and
`.current-token` and cleans the workspace. Its privileged prefix bypasses
per-command identity/capability/filesystem namespace restrictions. The systemd
`+` semantics apply only to that command; cgroup-wide restrictions still apply.

Permanent change in `configs/gh-runner.nix`: prefix only the existing first
prestart command with `+`:

```nix
ExecStartPre = lib.mkBefore [
  "+${pkgs.bash}/bin/bash ${./gh-runner/check-cgroup.bash} %n"
];
```

Keep the cgroup check first, before stock state/workspace cleanup. Add a short
nearby comment explaining the missing-token bootstrap dependency. The guard
must continue to reject surviving processes before any runner state is touched.
No helper rewrite or reordered stock step is needed. Also change only runner5's
`system.stateVersion` to `26.05`; existing hosts retain their values.

Security rationale and invariants: `check-cgroup.bash` is a trusted immutable
Nix-store script invoked by the immutable Bash path. It reads `/proc/self/cgroup`
and the unit's `cgroup.procs`, compares PIDs with its own, and reports/refuses
survivors. It does not execute job/workspace content, source external scripts,
read token values, write files or contact GitHub. `%n` supplies systemd's unit
name. Root execution and omission of the prestart filesystem namespace are
explicitly limited to this read-only admission check, matching the stock
bootstrap exception. Preserve `User`/`Group`, both `InaccessiblePaths`, all
remaining prestart commands, listener privileges and sandbox settings unchanged.
Do not make the cached token optional, pre-create it, weaken token isolation or
elevate configure/listener commands.

The shared change affects runners1–5 when their operator deploys it, including
runner4's distinct labels. It fixes fresh state and leaves normal restart
ordering intact. Configuration pins, DNS and monitoring inventory are unchanged.
No migration or fleet deployment is required. Rollback restores the previous
unit; a fresh runner can again hit the known namespace failure. Drain jobs before
any operator deployment/rollback and retain original credentials/registration.

Quick acceptance only, no full builds/new test infrastructure:

- `git diff --check`, Nix formatting and shell syntax for the existing guard.
- Evaluate the exact pinned service configuration. Assert prestart[0] is the
  `+`-prefixed immutable Bash/guard command; prestart[1] remains stock
  `+unconfigure`; configure/setup and `ExecStart` stay unprivileged. Assert
  `InaccessiblePaths` still includes both original and cached token paths and
  compare the service settings with the accepted baseline for unintended changes.
- Evaluate runner5's stateVersion as `26.05`; existing runner states/labels stay
  unchanged. Existing pure shared-module/unit evaluation suffices for quick scope.
- The live missing-token evidence plus evaluated corrected ordering and systemd
  semantics directly covers this failure. If a disposable local existing
  system-manager fixture can verify absent-path behavior promptly, use no real
  credentials/network and retain the same sandbox path invariant. Do not start
  a new harness, require host privileges or delay repair for such an optional
  fixture. A user-manager-only guard test does not prove root namespace setup.
- Owner records exact revised head and checks for affected-scope independent
  review. User verifies live bootstrap and runner registration after deploying;
  these runtime outcomes must not be claimed from evaluation alone.

Application files are only `configs/gh-runner.nix` and
`cluster/org.vpsadminos/int.gh-runner5/config.nix`. A short explanatory sentence
in existing `configs/gh-runner/README.md` is allowed if needed; no broader docs,
new scripts, test framework or fleet audit. Architect owns this addendum only.

## Runner6 addendum — 2026-12-07

Status: settled, ready for lead release to existing owner `implementer0`.
Session identity and saved roster verified; current workspace/project guidance
and affected repository conventions checked. No missing input: user supplied
VPS **31023**, IPv4 **172.16.4.42**, AMD behavior like runner4, and hosting node
**node23.prg**. No API lookup, application edit or repository mutation performed.

One package, six files, roughly 100 additive lines across the two repositories:

| Repository | File boundary and behavior |
| --- | --- |
| `vpsadminos-org-configuration` | Add `cluster/org.vpsadminos/int.gh-runner6/{config,module}.nix`; regenerate `cluster/cluster.nix` with `confctl rediscover` |
| `vpsfree-cz-configuration` | Add one runner6 block to `cluster/org.vpsadminos/cluster.nix`, one entry to `data/vpsadmin/containers.nix`, and one A record plus serial bump to `configs/internal-dns/zone.vpsadminos.org.` |

Org configuration: copy runner4's imports and runner settings, changing its name
to `gh-runner6.int.vpsadminos.org`. Retain `noDefaultLabels = true` and
`extraLabels = [ "amd-livepatch" ]`; this intentionally keeps ordinary generic
CI jobs from selecting this production-node runner. Set the fresh host's
`system.stateVersion = "26.05"` (the prior explicit user correction applies).
Copy runner4 metadata with key `org.vpsadminos/int.gh-runner6`, host name
`gh-runner6`, domain `int.vpsadminos.org`, and address `172.16.4.42/32`.
Retain NixOS spin, both existing channels, `nix-serve`/`node-exporter` metadata and
`target`/`gh-runner` tags. It remains managed in the org repository.

Site configuration: copy runner5's unmanaged block, changing name, IPv4 and
`container.id = 31023`. Retain `managed = false`, NixOS spin, channels and only
`services.node-exporter`; no extra tags, custom alert routing or explicit
monitoring overrides. Existing defaults provide monitored `machineType = "vps"`.
For `gh-runner6.int.vpsadminos.org`, insert this exact node tuple in the VPS data:

```nix
node = {
  domain = "vpsfree.cz";
  fqdn = "node23.prg.vpsfree.cz";
  id = 124;
  location = "prg";
  name = "node23";
};
```

Placement authority is the user's `node23.prg` answer; the tuple is established
by `cluster/cz.vpsfree/nodes/prg/node23/module.nix`. Add DNS
`gh-runner6.int IN A 172.16.4.42`. Inspected serial `2026120601` becomes
`2026120701` if still current; otherwise select the next monotonic serial under
the existing `YYYYMMDDNN` convention.

Invariants: preserve the shared `+` cgroup-prestart bootstrap repair, all existing
hosts and labels, token isolation, inputs and shared runner behavior. No workflow
changes, new secrets mechanism, fleet refresh or unrelated monitoring rollout.
No schema/API/persisted-state changes or migrations; additive inventory is
compatible with existing hosts. Unchanged token provisioning is still
`/private/gh-runner/token.txt` inside VPS31023; reuse the accepted handoff rather
than re-investigating credentials. No permanent product-doc update is needed.

Quick checks only: formatting/diff and normal hooks; targeted inventory and
runner-option evaluation proving FQDN/IP, AMD labels, no default labels and
stateVersion26.05; rendered `named-checkzone`; reuse the existing real
monitor/alerter evaluation approach to confirm exactly one new infra target per
monitor and inhibition target runner6/source `node23.prg.vpsfree.cz`. Source diff
proves the shared repair remains untouched; do not rerun its unchanged behavioral
checks. No system builds, long tests, new harness or deployment. Owner reports
exact base/head, bounded diff and check results for required independent review;
lead owns review, publication coordination and any separately authorized merge.

User deployment remains separate: host prerequisites/AMD/KVM capability and live
registration are unverified by source work. DNS/monitor/alerter runtime changes
need their own operator rollout, not implied permission here. Recovery follows
the accepted runner procedure: drain jobs before rollback, preserve credentials,
and use a higher SOA serial for any later DNS reversal. No work on another runner
or node is required. Routine package clarification is with `architect0`;
scope/ownership and approval changes go through lead.
