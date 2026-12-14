# Meet monitoring review

Advisory review against remote master `5d10674376173165caa9294222ee87679b72b04e` on 2026-12-14. Source inspection used the canonical bare clone. Merge projections and verification ran in an isolated temporary directory. No project changes, commits, pushes, inline PR comments, deployments or remote host commands were made.

## Recommendations

- **#6 can go first.** Both deployed monitors load `MeetWebDown` and `MeetWebExporterDown` with literal `job="meet-web"`, while the generated and deployed job is `meet-web-vpsfree`. The anchored PromQL regex `meet-web-.+` restores the link. The PR preserves warning severity and the 120s web-probe and 5m exporter-down holds. Its standalone pinned check passes.
- **#7 fills a real Jicofo monitoring gap.** It adds an independent 30s `meet-master` scrape for node exporter on 9100 and Jicofo metrics on 9888, plus a warning for either failed scrape after 5m and a warning after a bridge-count gauge is zero for 2m. Require evidence from both monitors that they can scrape the endpoints and ingest the expected gauge, and settle the missing-signal behavior before merging. A successful scrape without the expected gauge causes neither PR alert. Gauge omission is a separate monitoring-contract failure possible after a metrics version, path or proxy change. A synthetic test reproduced the silence. Use a distinct delayed signal for an absent gauge on a healthy Jicofo scrape if this failure is in scope. An observed zero should keep its own meaning. The initial local-host success and ACL come from the author’s 2026-11-10 report. The live Prometheus reads found neither endpoint nor gauge series and could establish no reachability or exposure policy for these ports. The documentation should qualify its systemd claim. Both monitors see filesystem metrics on all 11 bridge node exporters and no bridge systemd metrics or successful systemd collector series. [Author’s endpoint confirmation](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/7#issuecomment-6781533430)
- **#9 needs maintainer acceptance of the recipient, label scope and ongoing cadence.** It already applies to the deployed JVB target labels. The regex `type=~"meet-.+"` includes every matching warning, critical or fatal alert, including generic alerts such as hourly low-filesystem-space warnings carried by the JVB node-exporter targets. `continue=true` preserves the usual team path. Match precedence gives exclusive machine routes first refusal when an applicable selected identity is present. Current Meet target labels have neither `fqdn` nor `node_fqdn`. `none` goes to the blackhole and unknown or missing severity falls through to team mail. Critical/fatal add Meet email alongside existing team email, Telegram and applicable SMS. Confirm that the configured recipient is authorized to receive ongoing firing and resolved notifications, including generic infrastructure alerts and alert-label or annotation details. Confirm delivery through the existing SMTP relay when testing an approved rollout.
- Existing inhibition remains global. #9 installs no Meet-specific suppression for correlated web, bridge ping, bridge scrape or master failures. Its offline receiver fixtures preserve route selection and replace transports with inert receiver names. They omit inhibition, so a selected route is not proof of notification. Existing severity inhibition can still suppress generic alerts with the same nonempty `alertclass` and instance. Knowingly accepting the same inhibition for the new mail path is a policy choice.
- These are complementary PRs. #6 repairs existing web rules, #7 adds master monitoring, and #9 changes delivery of existing JVB alerts plus labels already emitted by the other changes once active. #8 only changes DNS zones. Its `meet` CNAME changes in the internal view but still resolves to the same configured master address. #6 probes the existing public URL and #7 scrapes the literal IP.

## Revisions and checks

`git -c core.sshCommand='ssh -o BatchMode=yes -o StrictHostKeyChecking=yes -o ConnectTimeout=5' ls-remote --refs origin refs/heads/master refs/pull/6/head refs/pull/7/head refs/pull/8/head refs/pull/9/head` matched all assigned refs.

| PR | Head | Merge base with assigned master | Projected tree |
| --- | --- | --- | --- |
| #6 | `4476f71d220faab98ab291d5cf451b1ac3564c53` | `0c6b844e404ba957c1d48d892479ad704d2b22f0` | `8645f8b2264584872304062ca5b7bfe91fa1d778` |
| #7 | `6a5262b05e011f08b84b3020a152a7f51f66ca63` | `0c6b844e404ba957c1d48d892479ad704d2b22f0` | `e83cb2e5d6e0dd3b92362907a7d02f3f621cfc6f` |
| #8 | `1ac1f153afea9bc226eafda0123140d15b940ab0` | `31c27b7645cb01ba748e7ffc95749406363e217d` | DNS only |
| #9 | `2b1ee4091ae1478b9e6db02a398456beaff2481b` | `31c27b7645cb01ba748e7ffc95749406363e217d` | `8600dfedc064131af0ac63fddc743a720ac4ed8d` |

Created the trees with `git merge-tree --write-tree "$base" "$head"` in an isolated bare clone using the canonical object directory as a read-only alternate. For the cumulative tree, used `git merge-tree --write-tree --merge-base="$(git merge-base "$base" "$head")" "$prior_tree" "$head"` to apply #7 to projected #6 and then #9. All projections were clean and passed `git diff --check "$base" "$tree"`. Combined monitoring tree `e121f6366fb9b27598585a33d28b38c18e2ca59c`. This was a tree-only projection. The reviewed ranges contain no data migrations.

Combined projection passed pinned checks:

```sh
timeout --kill-after=3s 45s nix build --no-write-lock-file --max-jobs 2 --out-link ../checks \
  path:.#checks.x86_64-linux.meet-prometheus-rules \
  path:.#checks.x86_64-linux.meet-master-prometheus-rules \
  path:.#checks.x86_64-linux.alert-recipients \
  path:.#checks.x86_64-linux.infra-monitoring-config
```

The bounded build used 12 small derivations and the official Nix cache binary for Prometheus CLI 3.16.0. Checks cover Nix configuration and metadata assertions for both monitors, generated rule syntax, synthetic alert firing and thresholds, and inert receiver routing. The projected #6 standalone check also passed using `timeout --kill-after=3s 45s nix build --offline --no-write-lock-file --max-jobs 2 --out-link ../check-6 path:.#checks.x86_64-linux.meet-prometheus-rules`. No full systems were built.

Ran `promtool test rules absent-gauge.yml` against the generated #7 rule JSON. The fixture supplied `up=1` for both master endpoints for ten minutes and supplied no Jicofo bridge series. At 10m both `MeetMasterExporterDown` and `MeetNoOperationalBridges` had empty alert sets. With the generated configuration and inert receivers, `amtool config routes test --config.file="$cfg" --verify.receivers=meet-mail,team-mail alertname=MeetNoOperationalBridges type=meet-master severity=warning frequency=5m` passed. Both email branches set a 2m group interval and a nominal 5m repeat for those labels, so the repeat is ordinarily evaluated at the 6m tick. Hourly labels set 1h, and the default is 4h. No email was sent and no notification timers were exercised.

## Production read-only observations

Used the documented dedicated HTTPS API on mon1 and mon2 with `curl -q --config /home/aither/.config/vpsfree-observability/prometheus.curlrc --max-filesize 32768 --get --data-urlencode "query=$query" --data-urlencode timeout=20s "https://$monitor.prg.vpsfree.cz/codex/api/v1/query"`. Filtered the output to the necessary labels and counts. Times are UTC on 2026-12-14. [Exact-base query access guide](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/5d10674376173165caa9294222ee87679b72b04e/docs/operations/prometheus-query-access.md)

| Time | Both replicas |
| --- | --- |
| 11:40:47 | `meet-web-vpsfree` 1/1 up, `probe_success=1`, `type=meet-web`, `alias=meet.vpsfree.cz`, `instance=https://meet.vpsfree.cz`, with no project label. `meet-jvbs-ping` 11/11 up and `meet-jvbs` 22/22 up, both `type=meet-jvb` and `project=vpsfree`. `meet-jvbs` also carries `machine_type=vps`. |
| 11:41:32 | Filtered `/rules` with `type=alert`, seven exact `rule_name[]` filters, and `exclude_alerts=true`. Found both current literal web selectors and the three existing JVB alerts, no #7 alert rules. A separate 24h presence query found no `meet-master` target, candidate instance or Jicofo gauge. |
| 11:43:54 | 11 distinct bridge exporter instances had `node_filesystem_avail_bytes`, and 11 had filesystem collector success. No `node_systemd_unit_state` or successful systemd collector series under `meet-jvbs`. |
| 11:45:10 | No current firing `ALERTS` series with `type=~"meet-.+"` and no such firing series present in the preceding seven days. The result gives no observed generic-alert names or counts other than zero for that scope. It does not measure mail or mail repeats. |

The instant scrape query used `count by (job,type,project,machine_type) (up{job=~"meet.*"})` and the same grouped count for `up == 1`, together with `probe_success{job=~"meet-web.*"}`, the candidate `up` and gauge selectors below. Each OR branch added a distinct `sample` label with `label_replace`.

```promql
up{instance=~"(37[.]205[.]14[.]113|meet[.]vpsfree[.]cz)(:9100|:9888)?"}
count by (job, instance) (present_over_time(up{instance=~"(37[.]205[.]14[.]113|meet[.]vpsfree[.]cz)(:9100|:9888)?"}[24h]))
count by (job) (present_over_time(jitsi_jicofo_bridge_selector_bridge_count_operational[24h]))
count by (job, type) (present_over_time(up{job=~"meet-master.*"}[24h]))
count(count by (instance) (node_systemd_unit_state{job="meet-jvbs"}))
count(count by (instance) (node_filesystem_avail_bytes{job="meet-jvbs"}))
count by (collector) (node_scrape_collector_success{job="meet-jvbs",collector=~"systemd|filesystem"} == 1)
count by (alertname,frequency,severity,type) (present_over_time(ALERTS{type=~"meet-.+",alertstate="firing"}[7d]))
count by (alertname,frequency,severity,type) (ALERTS{type=~"meet-.+",alertstate="firing"})
```
