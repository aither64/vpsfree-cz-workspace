# Aitherdev rollout

The user directed deployment and merge after verification in the originating
conversation. The [review packet](review-packet.md) lists the full seven-commit
series and the four repositories targeting master. The exact source graphs are
in each reviewed flake.lock. SHA-256 digests are shown below.

| Repository | Reviewed source selection | Lock SHA-256 |
| --- | --- | --- |
| [Workspace](https://github.com/aither64/vpsfree-cz-workspace/commit/34ac80c1a0d515b1cdd233ba084b94042f0085a2) | 34ac80c1a0d515b1cdd233ba084b94042f0085a2 | 7585a50d485aa2c029d66a55922bdbbdb13c78f2a5a1b209878621a07f1acb59 |
| [Configuration](https://github.com/vpsfreecz/vpsfree-cz-configuration/commit/efd4ba370002a88d24e87c327f1c9eff8c5b0776) | efd4ba370002a88d24e87c327f1c9eff8c5b0776 | 35286ed01d3f8a13e8c940b07e2ad8867b6eae1e6776ed431a6591efdefd2ebc |
| [Runtime](https://github.com/aither64/dev-workspace/commit/200bc3ddca3bc5706d9cbd59d07787a10898f9e6) | 200bc3ddca3bc5706d9cbd59d07787a10898f9e6 | f6504b4116930f4d5cd97646432d2ebdc18a5e95ad59e54d8127df7eee43bd85 |
| [Client](https://github.com/aither64/codex-web/commit/aac93d0a3eaaa08b8fde5c9ecb8c051f53d238d2) | aac93d0a3eaaa08b8fde5c9ecb8c051f53d238d2 | Selected by the runtime in Nix and Go |

The site extension eabf68d87b6a5b966306577697df735627602094 is unchanged.
Both host and user profile consume that runtime's unmodified Numtide Codex
0.177.3 at 92ed3c3ffc6ce4331415c5167b7f84068b9a4d46. NixOS stable
66c57d8321982360dbdfea29dc7815778ae28b97 and Home Manager
3be7d9ff828ecc71ea5f1228ccaa235e59c510a0 both target 26.11.

## Prepared outputs and recovery

Exact machine cz.vpsfree/machines/aitherdev in vpsfree-cz-configuration.
Session-owned GC roots under this initiative's gcroots/ protect the following
local aitherdev outputs until activation and confirmation of installed roots.

| Root | Store path |
| --- | --- |
| acceptance | /nix/store/f8ikypcvssr627jaf5fg9gdh4c38idwp-dev-workspace-0.2.0 |
| acceptance-1 | /nix/store/rxfv0hv62nz54b5g06wq92i4a218hs07-nixos-system-aitherdev-26.11.20261211.66c57d8 |
| vendor-final | /nix/store/mvlfwz9i6qp76gi5i6i25vh4s7f1f0vl-dev-workspace-0.2.0-go-modules |

The original host system was
/nix/store/7xyjhgdca6cf9hpls0d71cxfp6mm8rpw-nixos-system-aitherdev-26.05.20261204.64ac961.
The previous workspace profile was
/nix/store/7f6zjcdgxmqzbjv3vl95nlc3sqgjz4wz-dev-workspace-0.2.0.
Keep both generations and retained Codex roots. Follow the
[host guide](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/efd4ba370002a88d24e87c327f1c9eff8c5b0776/docs/operations/codex-providers-aitherdev.md)
and [forward recovery](https://github.com/aither64/dev-workspace/blob/200bc3ddca3bc5706d9cbd59d07787a10898f9e6/docs/workspace-updates.md)
under the original operation. Old-reader verification does not establish
downgrade write safety. No reboot is planned.

## Activation

After the patch-equivalent configuration rebase described in [state](state.md),
confctl built generation 2026-12-14--13-41-16. Its clean reported revision is
efd4ba370002a88d24e87c327f1c9eff8c5b0776. The final session GC root host-final
points to /nix/store/7r46qwg4lvzs0072k8ay030w958pcl0y-nixos-system-aitherdev-26.11.20261211.66c57d8.
The prior evaluated generation's inputs-info and this one's are identical.
The generation table shows the first recursive Home Manager node. The effective
root input home-manager_2 selects 3be7d9ff. The machine was copied, then
reserved with 75c7691c-3225-47f1-b6d9-efacb6fb1ea8 and verified at that commit
as machine:github.com/vpsfreecz/vpsfree-cz-configuration:cz.vpsfree/machines/aitherdev.
Dry activation succeeded. The host still reported the original system and
profile links, no failed units and the original kernel before activation.

The planned switch included nginx, Nix, Home Manager and Podman restarts.
Configuration activation confirmed SSH connectivity. A concurrent VM test
started on the predecessor Nix 2.34 daemon and retained a shared store lock
while Nix 2.35 required exclusive access for the database upgrade. Home Manager
timed out twice in its initial Nix check. The original confctl process reached
profile publication and waited on the same lock. Kept the unrelated test
running. Restored podman-codex-lb via the new system's unit while waiting and
confirmed the container was up. The portal stayed healthy.

The older VM test completed normally and released the lock. The original
switch published both system links and failed the systemd health check due
to the timed-out Home Manager unit. Restarted only home-manager-aither.service.
Home Manager, nginx, sshd, nix-daemon and podman-codex-lb are active. Zero failed
units. A fresh confctl health-check --yes for aitherdev passed both checks.
Nix is 2.35.6, NixOS is 26.11.20261211.66c57d8, and the clean configuration
revision efd4ba37 matches both original system selections for this new generation.
The running kernel remains 6.18.57. The system CLI and new Home Manager wrapper
select /nix/store/nvhqfhw4m1x6yklk24gxdng0jvpzagwp-codex-package-0.177.3.
One ephemeral strict-config DeepSeek request returned CODEX_UPDATE_OK.
Nix 2.35.6 re-evaluated the reviewed clean workspace to the exact prepared
profile f8ikypcv. Submitted workspace-host switch under the held reservation.

## Portal acceptance

Maintenance 215f09f1-1b02-4251-9150-63c53edc59b9 completed with outcome
updated, five accepted continuations, restoration completed and no blockers.
The selected profile is the exact f8ikypcv package above. The running portal
and router use that output. The App Server and naming socket listener use
/nix/store/ysb5ayhlyp60jd4yjdagcsnpdm4fa6i1-codex-package-0.177.3.
Their actual executable SHA-256 and that of the new system package all match
a7a026cc54e2270db709f2e2f4420eb62c3e2fc3000c077b3044127e49abcfd8.
The native registration points to the chosen profile. Portal health, provider
worker, coordinator and terminal services passed. The tmux session digest
and all 132 OpenAI provider bindings matched the baseline. Read the same three
retained thread identities without submitting turns. OpenAI and codex-lb both
advertise gpt-6.3-astra with high and xhigh on the new version. All six Astra
role defaults are 6.3 xhigh. Authenticated Chromium loaded the index and
session pages with HTTP 200, matched the installed catalog digest, selected
Lead and reviewer and reported zero page errors. The exact native naming
fixture passed before rollout. The live naming check covered the process
and listening socket. No new user session or naming request was needed.

## Remote integration and release

At 13:17 UTC on 14 December, a fresh SSH ls-remote of HEAD, master and the
feature ref in each origin returned exactly the corresponding SHA in the
source table above. Checked each deployed tip's ancestry and rechecked both
system links, the user profile and the completed maintenance operation.
No deployment or recovery effects remain uncertain. All four repository
claims were released individually after their fast-forwards and remote proofs.

The shared workspace remained on master. Under the workspace claim and tracking
lock, retained backup refs under refs/backup/2026-12-14-astra-63-aitherdev/
for the former local tracking tip 3b35a6db10194af84bec9edc5e4c8093545cda8f
and its replay c1b9d6a418f43676f7ccbceeba5f5d73f2679856. Verified equivalent
patches and identical tracking trees for the nine unpublished changes.
The unrelated index and working edits were preserved. Only the two reviewed
workspace commits were pushed to master. The earlier, removed feature ref's
tracking exposure is documented in [state](state.md).
The exact machine claim was still held by this session at the release check.

Released machine claim 75c7691c-3225-47f1-b6d9-efacb6fb1ea8 and verified released status.

## Temporary build references

The following local GC roots in work/2026-12-14-astra-63-aitherdev/gcroots
on aitherdev protected native source and package tests, site verification,
the preceding evaluation and final deployment. After acceptance, nix-store
--query --roots showed installed system generation 377 and user profile 374
protecting the final outputs. Both and codex/current retain the native closure.
The maintenance roots and prior installed generations remain in place. The
session links below have no remaining consumers and can be removed.

| Session link | Output |
| --- | --- |
| acceptance | /nix/store/f8ikypcvssr627jaf5fg9gdh4c38idwp-dev-workspace-0.2.0 |
| acceptance-1 | /nix/store/rxfv0hv62nz54b5g06wq92i4a218hs07-nixos-system-aitherdev-26.11.20261211.66c57d8 |
| host-final | /nix/store/7r46qwg4lvzs0072k8ay030w958pcl0y-nixos-system-aitherdev-26.11.20261211.66c57d8 |
| portal | /nix/store/f8ikypcvssr627jaf5fg9gdh4c38idwp-dev-workspace-0.2.0 |
| raw-codex | /nix/store/0riicvdnsyiz9rv24ghncql5h37m2x7p-codex-0.177.3 |
| runtime-check | /nix/store/r53xqllslcpkqy29x57plxlkj302qndb-dev-workspace-codex-package |
| runtime-check-1 | /nix/store/axlbq0i91mhhwwig2r5psy11anbiqzly-dev-workspace-codex-package-fixture |
| runtime-check-2 | /nix/store/i4s42345lacj3gpifiiddds2cs1m5wga-dev-workspace-0.2.0 |
| site-check | /nix/store/9ljjqdmh4hhs5r5xys8vlhh3zwb5wvrs-workspace-pi-runtime-composition-tests |
| site-check-1 | /nix/store/va72iv7cz4bf2hdj335f03x62y8f17xz-dev-workspace-deployment-contract-tests |
| site-check-2 | /nix/store/a8hdi6iii37zkp96yy0qyan3dhrzw62h-workspace-agent-instructions-tests |
| site-check-3 | /nix/store/539ndxqiy3i1l6hm2qvq6vlj58rpl6aa-workspace-agent-team-policy-tests |
| source | /nix/store/p4vg397j1g089msbncpdg5azjy19pfc6-source |
| system | /nix/store/rxfv0hv62nz54b5g06wq92i4a218hs07-nixos-system-aitherdev-26.11.20261211.66c57d8 |
| vendor-final | /nix/store/mvlfwz9i6qp76gi5i6i25vh4s7f1f0vl-dev-workspace-0.2.0-go-modules |

Removed the 15 session GC links and the three clean detached merge targets
after checking ownership, live consumers and mounts. Removed the generated
schema, scratch home, compiled probe and superseded verbose build log.
Kept compact logs, the probe source, exact reviewed comparisons, feature
worktrees, recovery references and normal installed generations.
