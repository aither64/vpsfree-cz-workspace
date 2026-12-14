# Jitsi Meet PR review, 14 December 2026

Prioritize **#6** to restore web outage detection. **#7** adds useful coverage
once the documentation is corrected and the monitor-side scrape is verified.
**#9** can proceed independently when maintainers accept the extra mail.
**#8** needs a staged internal DNS change. All four proposals are still relevant.

## What depends on what

| PR | Exact head | Master divergence | Relationship |
| --- | --- | --- | --- |
| [#6](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/6) | `4476f71d220faab98ab291d5cf451b1ac3564c53` | 216 behind, 2 ahead | Repairs the job selector left behind by the 2021 monitoring refactor. The second commit tightens timing tests. |
| [#7](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/7) | `6a5262b05e011f08b84b3020a152a7f51f66ca63` | 216 behind, 2 ahead | Adds master monitoring alongside the existing bridge and web jobs. The second commit refines the fixture and documents the job. |
| [#8](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/8) | `1ac1f153afea9bc226eafda0123140d15b940ab0` | 31 behind, 1 ahead | Follows the November auth and TURN changes in `0c6b844e`, which deliberately kept the old private route. Independent of monitoring code. |
| [#9](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/9) | `2b1ee4091ae1478b9e6db02a398456beaff2481b` | 31 behind, 1 ahead | Extends October's shared contact and exclusive machine routes (`c9dffde5`, `b17dbea2`). Works immediately for bridge alerts. Picks up web and master alerts when #6 and #7 take effect. |

SSH `git ls-remote` confirmed master `5d10674376173165caa9294222ee87679b72b04e`
and all four pull refs. The merge base for #6 and #7 is
`0c6b844e404ba957c1d48d892479ad704d2b22f0`. For #8 and #9 it is
`31c27b7645cb01ba748e7ffc95749406363e217d`. `git merge-base --independent`
returned all five tips, and `git cherry` found all six PR commits unique
against master. The final diffs retain four distinct changes. No PR replaces
another, and each requires refreshing onto the target before fast-forward
integration. GitHub showed no submitted reviews or check results on these heads.

## #6 — merge first

The refactor changed the web job to `meet-web-${project}` but left two literal
`job="meet-web"` selectors. Both monitors still load those expressions and
scrape `meet-web-vpsfree`, so even a failed probe would return no matching
series. The PR's `meet-web-.+` matcher restores warnings after two minutes of
failed HTTP probes or five minutes of failed exporter scrapes. The tests cover
both timing boundaries and the healthy case. Deploy to both monitors and verify
the loaded expressions against the actual job. [Original refactor](https://github.com/vpsfreecz/vpsfree-cz-configuration/commit/d7eddd7de65f0c22a8a7a3907ef36ec43ccfda64) · [Generated job](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/5d10674376173165caa9294222ee87679b72b04e/modules/clusterconf/monitor/default.nix#L1038-L1062) · [Corrected rules](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/4476f71d220faab98ab291d5cf451b1ac3564c53/modules/clusterconf/monitor/rules/meet.nix#L68-L104)

## #7 — correct the coverage claim and verify both targets

The original prerequisite has a follow-up. On 10 November novmar reported a
production localhost HTTP 200 on port 9888 with 11 operational bridges. The
current Meet source also configures the master at `37.205.14.113`, exposes
Jicofo's `/metrics` on 9888 and enables node_exporter on 9100 for the monitors'
subnet. Both monitors had zero matching target or gauge series in the checked
24 hours. That is consistent with the missing scrape job on master. It leaves
today's connectivity and metric format unverified. [Author's deployment update](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/7#issuecomment-6781533430) · [Master inventory](https://github.com/novmar/meet-vpsfree/blob/2209a4beb3ea5d06e7944c0f9476fa5cd65678cc/meet/cluster/meet-nixos/module.nix#L3-L8) · [Metrics proxy](https://github.com/novmar/meet-vpsfree/blob/2209a4beb3ea5d06e7944c0f9476fa5cd65678cc/meet/environments/meet.nix#L31-L44)

- **Before enabling alerts**, confirm from each monitor that both scrapes work
  and that port 9888 supplies `jitsi_jicofo_bridge_selector_bridge_count_operational`.
  The new warnings detect `up == 0` for five minutes and an explicit bridge
  count of zero for two minutes. A successful scrape missing that gauge stays
  silent in both rules, as reproduced with synthetic series. Check for the
  gauge after rollout too. A missing-metric alert would be a separate improvement.
  [Rules](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/6a5262b05e011f08b84b3020a152a7f51f66ca63/modules/clusterconf/monitor/rules/meet.nix#L67-L106)
- **Correct the systemd wording.** The shared Meet configuration enables
  node_exporter with its systemd collector disabled by default. Both monitors
  saw filesystem metrics from all 11 bridges and zero systemd unit series.
  Remove the systemd example or make it conditional on enabling and checking
  that collector. This affects the documented scope independently of access to
  Jicofo. [PR documentation](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/6a5262b05e011f08b84b3020a152a7f51f66ca63/docs/services/monitoring.md#L20-L23) · [Meet exporter](https://github.com/novmar/meet-vpsfree/blob/2209a4beb3ea5d06e7944c0f9476fa5cd65678cc/meet/environments/base.nix#L30-L39) · [NixOS defaults](https://github.com/NixOS/nixpkgs/blob/66c57d8321982360dbdfea29dc7815778ae28b97/nixos/modules/services/monitoring/prometheus/exporters/node.nix#L25-L32) · [Exporter default](https://github.com/prometheus/node_exporter/blob/v1.13.1/collector/systemd_linux.go#L85-L87)

## #9 — confirm the mail policy

The new route follows exclusive machine routes and continues to the team.
The `type=~"meet-.+"` matcher includes generic alerts that retain a Meet type,
such as `FilesystemLowFreeSpace`, and future Meet types. The offline checks
confirm additive email for warning, critical and fatal, the normal team
channels by severity, silence for `none`, team fallback for unknown severity,
and precedence for selected machines. [Route order](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/2b1ee4091ae1478b9e6db02a398456beaff2481b/modules/clusterconf/alerter/default.nix#L396-L412) · [Bridge routing test](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/2b1ee4091ae1478b9e6db02a398456beaff2481b/tests/prometheus/infra-monitoring-routing.sh#L28-L30)

Confirm that the operator should receive these generic warnings, repeat mail
and resolutions. That scope fits the stated intent and needs a functional
change only if the desired scope is narrower. With the two-minute group
interval, a nominal five-minute repeat normally falls on the six-minute tick.
Filesystem warnings use hourly repeats and unspecified frequencies default to
four hours. Neither monitor showed a firing `type=~"meet-.+"` alert in the
previous seven days. The checks establish eligible routes and configured
cadence. Actual mail volume, delivery and timing remain untested. Update both
Alertmanager replicas for consistent routing. [Mail policy](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/2b1ee4091ae1478b9e6db02a398456beaff2481b/modules/clusterconf/alerter/default.nix#L101-L159)

## #8 — split the internal cutover

The final records validate, and the proposed serial `2026121200` is newer
than every observed `2026120500`. The current private `meet` CNAME targets
`meet-dev` for an hour. All four private copies return NXDOMAIN for the new
`meet-nixos` target with a one-hour negative TTL. Changing the CNAME and
deleting the old A in one step can break cached lookups of both `meet` and
`auth.meet` even though the final IP stays the same. [Earlier DNS change](https://github.com/vpsfreecz/vpsfree-cz-configuration/commit/0c6b844e404ba957c1d48d892479ad704d2b22f0) · [Proposed private records](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/1ac1f153afea9bc226eafda0123140d15b940ab0/configs/internal-dns/zone.vpsfree.cz.#L201-L206)

1. Publish the new private A alongside the current chain. Wait at least one
   hour after both private nameservers and both monitors' local primaries serve it.
2. Switch `meet` and retain `meet-dev` for at least one hour after all four
   switch. Check both `meet` and `auth.meet` before removing the old A.
3. Use a newer serial for every stage and any rollback. While both targets
   exist the old CNAME can be restored without stranding either chain.

The public cleanup can proceed separately. Ask the service owner about direct
private consumers of the retired addresses. The live client uses
`conference.meet` as an XMPP room domain and connects over `meet`; public DNS
already returns NXDOMAIN for the room name. The dev aliases fail normal TLS
hostname checks, and `pad` accepts HTTPS with a mismatched certificate. These
observations support cleanup but cannot establish absence of other clients.
The PR's stale `ns4` observation has cleared. [DNS checks and inventory](dns-evidence.md)

## Verification scope

All four diffs passed `git diff --check`. The monitoring owner combined #6,
#7 and #9 with the current master, including its move to NixOS 26.11. Tree
`e121f6366fb9b27598585a33d28b38c18e2ca59c` passed the pinned Nix checks
`meet-prometheus-rules`, `meet-master-prometheus-rules`, `alert-recipients`
and `infra-monitoring-config`. #6 also passed separately. The DNS owner ran
BIND 9.20.31 `named-checkzone` and compared `named-compilezone` output for
both views against master. This advisory review covered source, PR discussion,
offline checks and bounded reads. Host builds, activation, real notification
delivery and live conference behavior remain outside that evidence.

[Development session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-review-novmar-pull-requests/)
