# Production RabbitMQ upgrade check

Read-only snapshot on 13 December 2026, 18:43–18:53 UTC. **Hold the
production rollout at the currently pinned RabbitMQ 4.3.1.** The 4.2.9 to
4.3 series transition supports a rolling upgrade on Erlang 27. The current
pin predates the 4.3.3 fix for premature Raft commits that could cause data
loss and the 4.3.5 fix for quorum-queue queries that could skip consumer
notifications during a mixed 4.2/4.3 rollout. Production has active quorum
queues. All three brokers have Khepri and all reported flags enabled, and
each broker passed the native quorum-stop check at the time sampled.
[4.3.3 Raft fix](https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.3.3) · [4.3.5 mixed-cluster fix](https://github.com/rabbitmq/rabbitmq-server/pull/17128)

## Exact versions

| Production broker | Live NixOS / RabbitMQ / Erlang | CONFIG master target |
| --- | --- | --- |
| `rabbitmq1.int.vpsfree.cz` | 26.05 / 4.2.9 / 27.3.4.19 | 26.11 / 4.3.1 / 27.3.4.20 |
| `rabbitmq2.int.vpsfree.cz` | 26.05 / 4.2.9 / 27.3.4.19 | 26.11 / 4.3.1 / 27.3.4.20 |
| `rabbitmq3.int.vpsfree.cz` | 26.05 / 4.2.9 / 27.3.4.19 | 26.11 / 4.3.1 / 27.3.4.20 |

Live versions are Prometheus `rabbitmq_build_info` and `node_os_info`, grouped
by the three exact FQDNs. All three OS build IDs are
`26.05.20261108.ac588ef`. Historical CONFIG lock `20d0992f` maps its stable
nixpkgs role to `ac588ef1c914865dad517b337ea0eb9694a4021c`. This corroborates
the running OS build ID. The deployed CONFIG Git commit and toplevel
generation remain unobserved by this monitoring interface.

Canonical SSH `git ls-remote --symref` returned CONFIG master
`dc9e236b20d78a53786577976dc40976348a77ad`. All three host modules select
`nixos-stable`, `os-staging` and `vpsadmin` with the same broker module.
The broker's nixpkgs role is `nixpkgsStable`, exact
`66c57d8321982360dbdfea29dc7815778ae28b97` with NAR
`sha256-iymC29jMV29VhmTBraYRszDg0RDEN/sXHIOt4IYfLHE=`. Provider role is
`vpsadminServices` at `528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38`.
All three use the upstream default `services.rabbitmq.package`.
Package-only evaluation of the held stable input, offline and without
IFD, returned `rabbitmq-server.version = 4.3.1` and its Erlang dependency
`27.3.4.20`. Its scripts put that same Erlang on the runtime path.
The host modules keep stateVersion `23.05`.
[CONFIG lock](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/dc9e236b20d78a53786577976dc40976348a77ad/flake.lock) · [RabbitMQ recipe](https://github.com/NixOS/nixpkgs/blob/66c57d8321982360dbdfea29dc7815778ae28b97/pkgs/by-name/ra/rabbitmq-server/package.nix)

## Plugins, policies and health

The target declares the bundled management and Prometheus plugins and
`cluster_partition_handling = "pause_minority"` through the shared provider
module. The source search found no broker-specific package, external-plugin,
queue-policy or flag override. The vpsAdmin source explicitly declares
quorum queues in several consumers. Live delivery counters in the hour before
18:44:53 UTC showed traffic for both classic and quorum queues. Stream and
volatile delivery counters showed no activity in that window. Traffic counters
do not establish the full live queue inventory. The metrics plugin is live on all three.
The native query on broker 1 confirmed running management, management agent,
Prometheus and web-dispatch plugins, all reporting 4.2.9. No additional
running plugin was returned on that broker.
[Shared broker configuration](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/dc9e236b20d78a53786577976dc40976348a77ad/cluster/cz.vpsfree/vpsadmin/common/rabbitmq.nix) · [Provider broker module](https://github.com/vpsfreecz/vpsadmin/blob/528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38/nixos/modules/vpsadmin/rabbitmq.nix)

| Metric | Broker 1 | Broker 2 | Broker 3 |
| --- | ---: | ---: | ---: |
| `up`, minimum over 30 minutes at 18:45:10 UTC | 1 | 1 | 1 |
| Unreachable peer count, maximum over the same interval | 0 | 0 | 0 |
| File-descriptor, memory and disk alarms, maximum over the same interval | 0 | 0 | 0 |
| Erlang distribution peer entries at 18:46:35 UTC | 2 | 2 | 2 |
| Free broker disk at 18:44:30 UTC, approx. GiB | 103.1 | 101.7 | 102.4 |
| Broker-local reported queue aggregate at 18:44:30 UTC | 253 | 0 | 19 |

Disk watermark was 50,000,000 bytes on each broker. Sampled resident memory
was about 310–330 MiB against about 4.8 GiB per broker. The peer and
queue metrics do not establish which replicas or queue leaders can tolerate
any particular broker leaving.

## Native checks through the existing build host

Direct aitherdev SSH stopped at an unknown ED25519 host key. The established
strict SSH route through `build.vpsfree.cz` had trusted keys for all three
brokers and successfully ran the broker CLIs as the existing service account.
All diagnostic connections completed at 18:52:23–30 UTC.

| Native diagnostic | Result |
| --- | --- |
| `rabbitmqctl cluster_status --formatter json` | All three expected brokers running and listed as disk members. Zero reported partitions and alarms. |
| `rabbitmqctl list_feature_flags name state --formatter json` | 28/28 enabled on each broker. Includes `khepri_db`, `rabbitmq_4.0.0`, `rabbitmq_4.1.0`, `rabbitmq_4.2.0`, `quorum_queue_non_voters` and `message_containers_deaths_v2`. |
| `rabbitmq-diagnostics list_deprecated_features --used` | Empty on all three, including no currently reported deprecated queue feature. |
| `rabbitmq-queues check_if_node_is_quorum_critical --formatter json` | Applicable and passed on each broker, with zero quorum queues or streams at their minimum online quorum for that broker. |

The separate bounded queue/policy aggregate stopped at timeout exit 124.
A detailed per-queue replica map, active policy inventory and the client
behavior of classic queues remain unverified. The native stop checks establish
current quorum safety for a single broker. They do not prove classic queue
availability while a broker is down or what clients may declare after restart.

The first flag CLI attempt hit an Erlang logger crash. The login directory was
unwritable for the service user and no crash dump appeared there. Subsequent
commands limited CLI schedulers, disabled crash dumps, and returned valid
JSON with empty stderr for the broker batch. The sanitized native receipt is
`rabbitmq-upgrade-evidence-1/live-summary.json`, SHA256
`313994e1b9ac231d6167a1c1c04d14f6ef909345e5e987f1684fe750e1e14734`.
No credentials, account names, queue names, customer messages or detailed
runtime configuration are recorded. No production mutations, builds or
deployments ran.
[Monitoring access guide](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/dc9e236b20d78a53786577976dc40976348a77ad/docs/operations/prometheus-query-access.md)

## Rollout and script fit

RabbitMQ 4.3 supports an in-place rolling upgrade from 4.2.x with all
required flags enabled. It removes Mnesia and accepts but ignores
`cluster_partition_handling`. The current `pause_minority` setting therefore
provides no policy control on 4.3. Cluster availability relies on a
majority, and replicated queues retain their own quorum requirements.
The target stays on Erlang 27, within the support matrix for 4.3.1 and
outside its Erlang 27-to-28 Khepri upgrade exception.
[4.3.0 upgrade notes](https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.3.0) · [4.3.1 release notes](https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.3.1) · [Erlang compatibility](https://www.rabbitmq.com/docs/which-erlang)

At CONFIG `dc9e236b`, `tools/deploy-infra.sh` selects all three brokers
because they carry `auto-update`. Its first phase builds and copies the
whole auto-update cohort with no activation. Pinned confctl defaults to
five concurrent copy processes. A second phase selects each host's local
`current` build and deploys serially in inventory order. Its default action
is `switch`, which can restart RabbitMQ without a system reboot.
With `--reboot`, it sets `boot`, reboots one host at a time and waits for
online and configured checks. The RabbitMQ check only requires the service
to be active and `rabbitmq-diagnostics check_running` to succeed.
The script includes unrelated infrastructure and has no broker-specific
order, Khepri or quorum gate, controlled pause for classic queue impact,
or verification of complete cluster rejoin between brokers.

For a future rollout, select a 4.3 patch containing both fixes, such as
4.3.8 on Erlang 27, and use the exact candidate generations with explicit
broker selectors. Verify three members and one-node stop safety
before each step, restore and verify all three members and queue health
before moving on, and stop on regression. Keep the 27.x runtime and avoid
enabling 4.3-only flags during the mixed-version interval. Recheck queue
and client behavior around local classic queue restarts. The current snapshot
does not qualify zero downtime. The ordinary infrastructure script is
insufficient as the rollout driver on its own.
[4.3.8 release](https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.3.8) · [Deployment script](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/dc9e236b20d78a53786577976dc40976348a77ad/tools/deploy-infra.sh) · [Configured broker health check](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/dc9e236b20d78a53786577976dc40976348a77ad/health-checks/vpsadmin/rabbitmq.nix) · [confctl deployment loop](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/lib/confctl/cli/cluster.rb#L501)

## CONFIG 4.3.8 overlay implementation

The production assessment above describes the installed cluster and the
original CONFIG baseline. This source package opts the three broker systems
into the patched release. Rollout and any changes to broker state are separate
operator actions.

| Item | Exact identity |
| --- | --- |
| Registered worktree | `worktrees/2026-12-01-vpsadminos-nixpkgs-2611/configuration-rabbitmq-438` |
| Feature branch | `2026-12-13-rabbitmq-4.3.8` |
| Canonical CONFIG `master` at checkout | `dc9e236b20d78a53786577976dc40976348a77ad` |
| Feature head | `6dd6cb5c477783809474d8877115584434e64c78` |
| Feature tree | `35f21202ccd1fda13d9b67f9899b14162342fb22` |

The full range is one commit. The new `overlays/rabbitmq.nix` changes the
upstream package version and source only when `lib.versionOlder` is true.
The fallback returns the existing derivation. Its only import is in
`cluster/cz.vpsfree/vpsadmin/common/rabbitmq.nix`, itself imported by the
three broker configurations. The global overlay list, flake inputs, service
settings, cluster membership and plugin configuration are unchanged. The
single commit includes the management template compiler's build-time shebang
fix described below. No migrations or intermediate pin updates exist.

The official archive's SHA-256 digest published by GitHub matches the
independently downloaded 3,648,124-byte release asset and the fixed-output
hash `sha256-QCNUpu6mqUS3yztBM+LMsphuDHVnhBWK+3HW5BGP/Gc=`.
Its Erlang makefile still contains the expression patched by the retained
Nixpkgs recipe. The amended commit passed Nixfmt, the ordinary
Overcommit pre-commit and commit-message hooks, and `git diff --check`.
[Official archive and metadata](https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.3.8) · [Final hooks](rabbitmq-overlay-evidence-1/commit-shebang.log)

Real package-set evaluation on the committed head selected upstream 4.3.1
with no overlay and verified the patched recipe at 4.3.8. The original build
and native inputs are retained, and the same Erlang 27.3.4.20 output also
supplies the added native `escript`. The post-install wrapper still selects
that Erlang runtime. The independently distinct 4.3.8 fixture has the
same release bytes under a different fixed-output source name. The 4.3.10
fixture changes the version of a real package derivation for evaluation only.
Both fallbacks preserve their incoming derivation and all three output paths.

| Package input or output | Nix store path |
| --- | --- |
| 4.3.8 derivation | `/nix/store/53pjhjyl3g606s4af4gch2rmd45b6ifb-rabbitmq-server-4.3.8.drv` |
| 4.3.8 expected server output | `/nix/store/hddppygnxzjmda2d5rvfa3fzdn1g6f78-rabbitmq-server-4.3.8` |
| Verified release source derivation | `/nix/store/prcsy2m3322hrsnkj6x4c359m35cf7c0-rabbitmq-server-4.3.8.tar.xz.drv` |
| Unchanged Erlang derivation | `/nix/store/hl404v0yclxapb8srs2iq7hv7x1qcfw5-erlang-27.3.4.20.drv` |

[Package evaluator](rabbitmq-overlay-evidence-1/package-check.nix) · [Package identities](rabbitmq-overlay-evidence-1/package-amended.json)

The actual confctl system derivations for all three brokers use
`nixpkgsStable` at `66c57d8321982360dbdfea29dc7815778ae28b97`. All select
the same RabbitMQ systemd unit, whose derivation depends on the exact 4.3.8
server and Erlang 27.3.4.20. The unrelated `int.utils` system on the same
package set has no broker unit or 4.3.8 dependency. `confctl ls` with the
build selector returned exactly the three brokers. The first unrelated-host
probe chose WebUI, where the independent provider source requires IFD. The
replacement check stayed evaluation-only and needed no source build.
[Host selection](rabbitmq-overlay-evidence-1/host-selection-amended.json) · [Selector](rabbitmq-overlay-evidence-1/confctl-selection.log)

The amended dry plan for the three systems and their shared rollback tool has
21 local derivations. The plan selects RabbitMQ and system assembly. It
contains no kernel, image or fleet work. The exact base-to-head comparison is
captured. The lead accepted affected review of `6dd6cb5c` and released this
build. The check uses the normal confctl route from this worktree, then
verifies the packaged CLI and runtime without contacting a broker.

```bash
nix develop --no-write-lock-file -c confctl build --yes --max-jobs 2 --cores 8 'cz.vpsfree/vpsadmin/int.rabbitmq[123]'
```

The review should cover general, architecture, scope, and risk. The source
is small, but the selected version affects persistent queue state and mixing
with the deployed 4.2.9 cluster. The earlier assessment owns future rollout
and recovery considerations. A successful build establishes packaging and host
selection. Mixed-version production operation and rollback remain separate
operational concerns.
[Three-broker build plan](rabbitmq-overlay-evidence-1/three-broker-amended-dry-plan.stderr)

### First build and packaging correction

The historical `61197a54` build selected exactly three brokers and the original
plan of 59 local derivations and 19 cache copies. It exited 1 after the shared
RabbitMQ 4.3.8 build failed.
The management plugin directly ran `scripts/precompile_ejs_templates` and
make reported exit 126 because its `/usr/bin/env escript` interpreter was
unavailable in the Nix sandbox. The dependent systems did not complete.
[First confctl attempt](rabbitmq-overlay-evidence-1/confctl-build.log) · [First package build log](rabbitmq-overlay-evidence-1/first-package-build.log)

The 4.3.8 archive adds a shared EJS precompile rule used by management,
federation management, shovel management, stream management, top and tracing.
The mandatory helper runs as an escript with Erlang stdlib. A separate
JavaScript verification script runs only when Node.js is already present.
Neither the pinned recipe nor this overlay selects Node.js. The other new
executables are Selenium test fixtures outside the package build.

The amended overlay adds native Erlang 27 and uses `patchShebangs --build`
on the exact helper, exclusively in the older-Nixpkgs branch. The candidate
keeps the existing build and runtime Erlang, Elixir, outputs, plugins and
upstream install check. A one-derivation sandbox probe used the official
archive and candidate patch phase, verified that `/usr/bin/env` was absent
and the new shebang used the exact native Erlang 27.3.4.20 `escript`, then
ran that helper on six plugin template sets. It compiled all 77 templates.
The probe's registered root is `gcroots/rabbitmq-overlay-438/ejs-precompiler`
for the affected review, targeting
`/nix/store/7ldkajak8k5q3wmzyzdk0k1w3qmna3m7-rabbitmq-438-ejs-precompiler-check`.
[Sandbox probe](rabbitmq-overlay-evidence-1/ejs-check.stderr)

The amended range is `dc9e236b20d78a53786577976dc40976348a77ad..6dd6cb5c477783809474d8877115584434e64c78`,
tree `35f21202ccd1fda13d9b67f9899b14162342fb22`. The same two files form one
normal-hook commit with no migrations, no dependency lock updates and no
remaining superseded commit in the range. The portal comparison was recaptured.
The amended package derives
`/nix/store/53pjhjyl3g606s4af4gch2rmd45b6ifb-rabbitmq-server-4.3.8.drv`,
with expected output
`/nix/store/hddppygnxzjmda2d5rvfa3fzdn1g6f78-rabbitmq-server-4.3.8`.
The final evaluation repeats exact package checks, including independent equal
and newer fallback identities and the unchanged source, Erlang runtime and
original install-check body. All three broker units depend on the amended
package and `int.utils` still has no opt-in. The amended dry plan requests
21 local derivations with no copies, kernel builds or images. The first
attempt's successful preparatory derivations remain available to that plan.
The lead released the amended build after affected review.
[Amended hooks](rabbitmq-overlay-evidence-1/commit-shebang.log) · [Package identities](rabbitmq-overlay-evidence-1/package-amended.json) · [Host identities](rabbitmq-overlay-evidence-1/host-selection-amended.json) · [Amended dry plan](rabbitmq-overlay-evidence-1/three-broker-amended-dry-plan.stderr)

### Final build and feature publication

The normal confctl build of `6dd6cb5c` exited 0 with all 21 derivations built.
It created generation `2026-12-13--20-52-13` for each of the three exact
broker selectors. The build used two jobs and eight cores per job. No kernel
or image build ran.

| Broker | Exact realized system |
| --- | --- |
| `int.rabbitmq1` | `/nix/store/hwdzgyk27sh2a0k6vw725g0nmwrb6xds-nixos-system-rabbitmq1-26.11.20261211.66c57d8` |
| `int.rabbitmq2` | `/nix/store/gwzfwn6dklblfpykc883ilhzlf6aq41z-nixos-system-rabbitmq2-26.11.20261211.66c57d8` |
| `int.rabbitmq3` | `/nix/store/89pwacwgvvk8068dna7ilpnrj3zbhfxs-nixos-system-rabbitmq3-26.11.20261211.66c57d8` |

Each confctl generation points to the exact system and the common rollback
program `/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb`.
Their normal GC roots on aitherdev reside under
`/nix/var/nix/gcroots/per-user/aither/confctl-0f0a0aa2`. Keep these generations
through the lead's integration and operator handoff. Each realized closure and
its RabbitMQ unit's `ExecStart` select the exact 4.3.8 package above. Its actual
references and `OTP_VERSION` confirm Erlang 27.3.4.20. The package build log
contains the successful upstream `installCheckPhase`. The exact packaged
`rabbitmqctl version` returned `4.3.8` with empty stderr in a disposable local
home. All six compiled management JavaScript assets and the Prometheus plugin
are present. No broker service was contacted, copied to, or started.
[Confctl build](rabbitmq-overlay-evidence-1/confctl-build-amended.log) · [Native and generation checks](rabbitmq-overlay-evidence-1/verify-built.stdout) · [System GC roots](rabbitmq-overlay-evidence-1/registered-toplevel-roots.txt) · [Rollback GC roots](rabbitmq-overlay-evidence-1/registered-rollback-roots.txt)

The declared development shell published the new feature over canonical SSH.
The feature publication check returned `6dd6cb5c477783809474d8877115584434e64c78`
for `refs/heads/2026-12-13-rabbitmq-4.3.8` and
`dc9e236b20d78a53786577976dc40976348a77ad` for `refs/heads/master`. The lead
then fast-forwarded `master` to the verified feature commit under the operator's
integration approval and confirmed canonical remote equality. A production
rollout remains separate. These checks cover packaging and system selection.
Mixed-version production behavior and classic queue availability during a
broker restart remain untested.
[Publication refs](rabbitmq-overlay-evidence-1/published.refs) · [Lead integration receipt](rabbitmq-overlay-evidence-1/integration.log) · [Merged commit](https://github.com/vpsfreecz/vpsfree-cz-configuration/commit/6dd6cb5c477783809474d8877115584434e64c78)
