# gh-runner5 livepatch-only investigation

Architect: architect0. Investigation completed; the user subsequently authorized
the configuration change. No implementation, registration mutation, machine
startup or deployment performed by the architect. Lead owns plan/state.

## Conclusion and minimum change

Keep the existing VPS/container. Change only
`vpsadminos-org-configuration/cluster/org.vpsadminos/int.gh-runner5/config.nix`:

```nix
services.github-runners.runner = {
  name = "gh-runner5.int.vpsadminos.org";
  noDefaultLabels = true;
  extraLabels = [ "intel-kvm" ];
};
```

This reserves it for the existing Intel livepatch qualification selector.
Adding a custom label alone would leave general `self-hosted` jobs eligible.
No workflow, container inventory, CPU allocation, shared runner service or
input-pin change is required. This changes scheduling, not machine performance.

Rebuild/activate the NixOS configuration and recreate the **GitHub runner
registration**, not the VPS. The NixOS module notices changed labels, clears
local registration state and registers again. It does not remove the old GitHub
record. `replace` defaults to false, so remove that exact old registration
before starting the new one; permanent `replace = true` is unnecessary.

## Source evidence

Read current default-branch source without using another session's worktree.
Organization configuration local object
`1394157498b94f49a32958fa70c996ca87ef5143` is behind remote master
`2ddbd78421772bdf0ae793f64ec609876ba26711`; GitHub compare proved the only changed
file is `flake.lock`. Runner source below is identical in both. Fresh remote
heads were read with `git ls-remote`; no refs were changed.

| Source | Evidence |
| --- | --- |
| Org configuration `cluster/org.vpsadminos/int.gh-runner5/config.nix:9-19` | Imports shared runner module; sets only name `gh-runner5.int.vpsadminos.org`; no custom labels or default-label override. |
| Org configuration `configs/gh-runner.nix:74-101` | Enabled organization runner at `https://github.com/vpsfreecz`, group `vpsAdminOS runners`, token path `/private/gh-runner/token.txt`; persistent registration, one job per service invocation, restart always. |
| Org configuration `cluster/org.vpsadminos/int.gh-runner4/config.nix:15-22` and `int.gh-runner6/config.nix:15-22` | Both AMD runners use `noDefaultLabels = true; extraLabels = [ "amd-livepatch" ];`. |
| vpsAdminOS `28f31fdb8af68ae522c246f1a333f37f33e94b58`, `os/livepatches/qualification.nix:82-89` | Required platforms map AMD to `amd-livepatch`, Intel to `intel-kvm`. |
| Same OS object, `.github/workflows/livepatch.yml:443-456` | Qualification jobs select group `vpsAdminOS runners` and `matrix.runnerClass`, without requiring `self-hosted`. |
| Same OS object, `tools/livepatch/validate-generic-result.sh:116-122` | Validates Intel runner class as `intel-kvm`; inventing `intel-livepatch` would require broader changes. |
| Same OS object, `.github/workflows/ci.yml:105,168`, `image-scripts.yml:33,103`, `kernels.yml:64` | General CI requires `self-hosted`. Livepatch discovery/capture/ordinary regression/result aggregation also use `self-hosted` (`livepatch.yml:18,218,568,850`); they remain on general runners. |
| Site configuration `d1f0f6ebca5e0171aa6e758f16e2a772c37462aa`, `cluster/org.vpsadminos/cluster.nix:63-77`, `data/vpsadmin/containers.nix:92-99` | Existing container 31016, address 172.16.4.41, recorded host node1.stg.vpsfree.cz. That host imports `common/intel.nix` (`cluster/cz.vpsfree/nodes/stg/node1/config.nix:10`). |

Remote organization configuration pins nixpkgs
`3c1b4aef12b6d7161428c0a4caf721a9ebc69277` through root input `nixpkgs_3`.
Authoritative upstream module sources at that exact revision:

- [options.nix](https://github.com/NixOS/nixpkgs/blob/3c1b4aef12b6d7161428c0a4caf721a9ebc69277/nixos/modules/services/continuous-integration/github-runner/options.nix#L150):
  lines 150-168 define empty extra labels and `noDefaultLabels = false`, and
  state that either change triggers registration; 171-178 default `replace`
  to false; 62-100 explain PAT versus short-lived registration-token behavior.
- [service.nix](https://github.com/NixOS/nixpkgs/blob/3c1b4aef12b6d7161428c0a4caf721a9ebc69277/nixos/modules/services/continuous-integration/github-runner/service.nix#L105):
  105-115 include both label options in the registration fingerprint;
  139-163 clear local state on configuration/token difference and explicitly
  leave the remote runner record; 170-206 configure only with a new token
  marker, passing `--labels`, optional `--replace`, `--no-default-labels`.

The configured defaults imply standard `self-hosted`, `Linux`, `X64` labels,
with no declarative custom labels. **Actual current GitHub name, labels, group
membership and status were not verified**: the organization runner-list API
returned HTTP 403 (requires runner administration permission). The repository
runner-list API returned zero repository registrations; this does not establish
absence of organization runners. No credentials were read or changed. Offline
status is based on the user's shutdown report, not a live host inspection.

## Proposed activation and recovery

These are future operations, not performed or authorized by this investigation.

1. Prepare the one-file change in this session's own feature worktree. Build
   `confctl build org.vpsadminos/int.gh-runner5` in its declared Nix environment;
   retain the output and previous system generation for recovery. Verify
   effective labels/group and generated service configuration. No kernel build
   is intended for this label change.
2. Before booting, identify and remove the exact old GitHub organization runner
   registration. Confirm removal using authorized runner-management access.
   This invalidates its old registration, so the existing listener cannot use
   those old credentials to obtain general jobs. Do not select by guessed ID.
3. Keep the runner service held while booting and deploying. Removal alone is
   sufficient only if persisted local registration/configuration/token are
   unchanged: the source then skips registration and tries the invalidated
   credentials. Because those live conditions are unverified, use an
   operator-supported pre-boot service mask or hold GitHub connectivity until
   the service can be stopped/masked. Missing state or a changed token/config
   could otherwise cause the old generation to register again with defaults.
4. Boot the existing container with that hold, activate the prepared NixOS
   generation using confctl, then release the service hold and start
   `github-runner-runner.service`. It registers with only `intel-kvm` in the
   existing group. A valid existing PAT suffices; an expired registration token
   must be replaced securely. No new VPS or manual runner installation is needed.
5. Inspect service status/journal and GitHub registration: exact name, group,
   online status, `intel-kvm` present, `self-hosted`/OS/architecture defaults
   absent, no stale duplicate. A targeted Intel qualification run should report
   this runner and real Intel/KVM capability. Do not dispatch a full suite merely
   to prove label exclusion. Existing selectors already prove general CI cannot
   match the intended label set.

On registration failure, keep the service held and repair the registration/token
issue; never re-enable default labels as an incidental recovery. A rollback to
the old generation restores general-CI eligibility if allowed to register, so
keep it stopped/masked unless returning to that role is explicitly intended.
Existing container data, Nix store and the shared `/ci` evidence cache remain;
normal module re-registration clears runner state/work directories. Preserve
needed evidence before activation as required by `configs/gh-runner/README.md`.

## Boundaries, checks and handoff

**Configuration-only package is technically released to implementer0**, subject
to lead allocation/acceptance. Its contracts are settled and there are no design
blockers. The live-state gaps block activation, not this source edit.

- **Owned file/deliverable:** only
  `cluster/org.vpsadminos/int.gh-runner5/config.nix` in a session-owned
  `vpsadminos-org-configuration` feature worktree. Add the two settings above and
  a short comment following runners 4/6, explaining that this Intel runner is
  reserved for livepatch qualification and omits defaults to exclude general CI.
  Preserve name, stateVersion, imports, shared configuration and every other
  runner. No workflow edits, input changes or new label class.
- **Dependencies:** lead supplies/accepts the own-session worktree and normal
  initial tracking prerequisite; inspect current repository instructions and
  current base before editing. No dependence on unavailable GitHub admin access
  or powered-off machine inspection. implementer1 has no overlapping ownership.
- **Acceptance:** generated runner configuration has name
  `gh-runner5.int.vpsadminos.org`, group `vpsAdminOS runners`,
  `noDefaultLabels = true`, and exactly `[ "intel-kvm" ]` extra labels;
  existing Intel qualification matches, generic `self-hosted` jobs cannot.
  Deliver a focused commit and published feature branch with exact base/head,
  changed file, check results and remaining activation limits.
- **Checks/evidence:** normal Nix formatting/hooks and targeted confctl
  evaluation/build for `org.vpsadminos/int.gh-runner5`; inspect effective
  configuration or generated registration arguments. Use the monitor skill
  before a long/uncertain build; no local kernel build is intended. Do not add a
  test subsystem for two declarative values. Report any build failure rather
  than changing unrelated inputs. Normal independent final review follows the
  committed change and quick checks, coordinated by lead.
- **Authority/resource boundary:** feature edit, checks, commit and branch
  publication only. No runner API mutation, machine startup, deployment,
  integration, machine reservation or peer-worktree mutation. Lead retains
  allocation, acceptance, review and any future authorized activation driver.

No schema, API or workflow compatibility change is needed. Activation depends
on confirmed runner identity, valid token and a safe boot/service hold. Merge
approval remains separate from activation. Routine technical clarification is
available from architect0; consequential changes go through lead.

Completed checks: source comparison, exact remote-head reads, pinned module
inspection and bounded GitHub runner API reads. No tests/builds or live mutation
were needed to establish the answer. Future quick checks are Nix formatting,
effective configuration and the targeted build; longer functional acceptance is
one intended Intel qualification row, observed using the normal monitor workflow.
Live registration/deployed generation/KVM capability remain unverified.

Targeted local acceptance sample (from workspace root):

```sh
git --git-dir=repos/vpsadminos-org-configuration.git show 1394157498b94f49a32958fa70c996ca87ef5143:cluster/org.vpsadminos/int.gh-runner5/config.nix
git --git-dir=repos/vpsadminos-org-configuration.git show 1394157498b94f49a32958fa70c996ca87ef5143:cluster/org.vpsadminos/int.gh-runner6/config.nix
git --git-dir=repos/vpsadminos.git show 28f31fdb8af68ae522c246f1a333f37f33e94b58:.github/workflows/livepatch.yml | sed -n '443,456p'
```

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-runner-livepatch-repurpose/).
