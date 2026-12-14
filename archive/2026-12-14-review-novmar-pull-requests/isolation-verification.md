# Meet monitoring isolation verification

**Passed offline on both Prometheus and both Alertmanager replicas.** The full
existing configuration was recovered after removing the approved Meet
additions and restoring the two previous Meet web selectors.

- Master `5d10674376173165caa9294222ee87679b72b04e`, tree `374782d42764bf10593078c20865094a134ec23b`.
- Consolidated candidate `a7b194e1b88efe3c916228cc70a657ee559a8620`, tree `dc14e19fd7acbc8107d25bf1c27fa981d31164fb`.
  Verified master ancestry, four commits, equal tree to pre-fold
  `d562a2943288ce5dbec15aaa3b92a056a0f68a96`, and `git diff --check` passed.
- Identical `flake.lock` bytes, SHA-256 `920f796f608c00aec980b0e0473a3d3164be4be62454cca636d309821222f40d`.
  Per-machine evaluated input metadata was equal. All four use `nixpkgsStable`
  at `66c57d8321982360dbdfea29dc7815778ae28b97` and confctl from the same lock.

## Evaluated production configuration

The selectors were `cz.vpsfree/containers/prg/int.{mon1,mon2,alerts1,alerts2}`.
Each run started from a separate `git archive` of the exact commit object.
A temporary copy of pinned confctl's `nix/flake/mk-confctl-outputs.nix`
exposed `evalByName = name: (evalConfigFor machinesAttrs.${name}).evalConfig;`
and used each archive's flake inputs, channels, and exact revision. This
used the normal NixOS machine evaluator and full cluster inventory. The
offline evaluation ran about 19–20 seconds per head:

```sh
timeout --kill-after=3s 45s nix eval --offline --impure --no-write-lock-file \
  --json --expr 'import ./extract.nix { src = toString ./candidate; revision = "a7b194e1b88efe3c916228cc70a657ee559a8620"; }'
```

The extraction followed `systemd.services.prometheus.serviceConfig.ExecStart`
and `systemd.services.alertmanager.serviceConfig.ExecStartPre` to the checked
config derivations. `nix derivation show` supplied the generated Prometheus
object (`structuredAttrs.value`) and the rule, Alertmanager, blackbox and
template contents (`structuredAttrs.text`). The comparison replaced the
checked config and generated-rule store references only after following their
derivation links, and compared referenced file content. It preserved all list
ordering. The parsed configs used JSON, which both pinned YAML readers accept.
Pinned `promtool` 3.16.0 passed `check config` with the generated rule contents
on each replica at each head. Pinned `amtool` 0.35.1 passed `check-config` and
`config routes test --verify.receivers` with inert, name-only receivers and
the real generated template. The full receiver and transport settings were
compared independently on the unmodified Alertmanager objects.

| Per-replica checks | Result |
| --- | --- |
| Prometheus jobs and configured static target entries | 42 to 43 jobs and 318 to 320 target entries on each replica. The sole addition is `meet-master` at 30s, with `37.205.14.113:9100` and `:9888`, alias/type `meet-master`, project `vpsfree`, and `machine_type=vps`. Neither endpoint collides with existing static targets. |
| Prometheus job/type inventory | `meet-jvbs/meet-jvb` 22, `meet-jvbs-ping/meet-jvb` 11, `meet-master/meet-master` 2, and `meet-web-vpsfree/meet-web` 1. No other configured static producer uses a Meet type. The only other job rewrites produce `nodes`. The existing HTTP discovery job and its relabeling compare equal. |
| Prometheus rule files | 25 to 26 groups and 197 to 200 rules. The new group has the exporter-down, no-operational-bridges and missing-gauge warnings with expected expressions, holds of 5m, 2m and 5m, and repeat overrides of default, 5m and hourly respectively. `MeetWebDown` and `MeetWebExporterDown` changed only from literal `job="meet-web"` to `job=~"meet-web-.+"`, preserving 120s and 5m holds. Every other rule and its order compared equal. |
| Other Prometheus settings | Existing scrape jobs, targets, relabeling, alerting references to both Alertmanagers, global and remote settings, launch flags, script exporter, firewall and all 19 blackbox modules compared equal. |
| Alertmanager routing and delivery | Seven to eight ordered top-level routes and six to seven receivers. One additive `meet-mail` sibling follows both selected-machine siblings and precedes the team siblings. It requires the exact Meet job and type allowlists together with warning, critical or fatal. It uses 30s group wait, 2m group interval and 4h default repeat with the same frequency children as team mail, including 5m and hourly. The only new receiver uses the exact email-only contact from source PR #9 with resolved messages enabled. The contact is absent from every existing receiver. |
| Other Alertmanager settings | Existing SMTP and notification transport settings, route order, timings, 58 inhibition entries, two time intervals, Telegram template content, replica peer flags and firewall compared equal. |

All 19 receiver cases passed on each head and replica, or 76 assertions.
The candidate adds Meet mail for six expected cases, including a generic
filesystem warning from a real bridge job/type pair, the master alert with
`frequency=5m`, bridge ping, critical and fatal cases that keep the full team
fan-out, and an unrelated subject that takes precedence over a selected host.
Thirteen cases kept their receiver lists, including a non-Meet scrape with
the same alias and project, an unrelated job with a real Meet type, near-miss
job and type, unknown or missing type, unrelated type on a Meet job, missing
job, selected subject and host, `none`, and missing or unknown severity.

## Payload receipts

Hashes for Prometheus, rules and Alertmanager use sorted-key compact JSON
of the generated objects before replacing any store references. Blackbox and
template hashes use their unmodified content bytes.

| Generated payload | Master SHA-256 | Candidate SHA-256 |
| --- | --- | --- |
| mon1 | `b92c20c15ecdb172cd2e881394ba2e4b0b06e4bdb255a72207242d49772b135e` | `da007ca8dbae2e5c26606c72dc4bf9fe8b9537ba0871abbd64004a56a08eff8c` |
| mon2 | `0a2e3c346871f64b602dbe99e44dad656d075cf9a6a6b51608598413212f1864` | `80d822bacccdf1c950aa7e1f5603b90b9676255176cadb43093ae522abcc0fe6` |
| Rules, both monitors | `b089d97a5e0811fac86804e48e130a6fd43e524d6c873e14d5d8568cfe19f102` | `4ec5616d2cdf7571fe7591becc254bc2d8bbf24e9f46cff0831bab9f63d85d1c` |
| Blackbox, both monitors | `0bcb1dafeb04d102c43a89232742e8284afddc9644f6ce56d6c30481a783e357` | Same |
| Alertmanager, both replicas | `7824cfd3d90df4d86994ab3933b5644dc56a33f74cd5574a4c5435df9d5e588d` | `d234d7fd80366e2d1fed34ae35b710ab33311175507a9658eb5e643a93b36df9` |
| Telegram template, both replicas | `0ecc98d793552372d64a3eb54eb28fb1aff0585e70b7baf1b7f76ac095481abd` | Same |

Unwrapped Nix derivation names, all under `/nix/store`:

| Payload | Master | Candidate |
| --- | --- | --- |
| mon1 | `nv713rx5rq7grs44l8jvj6hznrvrkkwl-prometheus.yml.drv` | `04km0yi9g0wlpidnhapnzqklx7qqqasm-prometheus.yml.drv` |
| mon2 | `lzp57gl6lnx91q8jjpf8ap8kwhlfhdpx-prometheus.yml.drv` | `bxiiv04nqcl33kl5plhd1d28wap86j6w-prometheus.yml.drv` |
| Rules | `hjrqs0sahgfrkf9ijb9b6dsrqfzw47db-prometheus-rules.drv` | `sc3k5jw1xcb27nlipwnywy2q2x49s2n1-prometheus-rules.drv` |
| Alertmanager | `734z3c52w7g8kl9sk7w2qylpl78q5y14-alertmanager.yml.drv` | `c6lqygd3v96grs8f1w3y7amjvyxppihh-alertmanager.yml.drv` |

The exact Alertmanager payload had no runtime substitutions or environment
file. The parser and routing checks used inert transports and read no runtime
credentials. The check establishes config and routing equivalence. Delivery,
runtime inhibition, repeat scheduling, dynamic discovery responses and target
reachability were outside this offline check. The package created no project
changes or migrations. The lead owns final review and later host checks.

The private exports, temporary parser inputs and logs, and the two owned Nix
roots for the exact parser binaries were removed after verification.

## PromQL series isolation

Source-only follow-up on `a7b194e1b88efe3c916228cc70a657ee559a8620` found
no path for the two configured scrapes, with their expected exporter metrics,
to change alerts on existing non-Meet series.

- Every unchanged alert selector of bare `up` has a job restriction that
  excludes `meet-master`, including the existing `absent(up{...})` checks.
  The two web rules select the existing `meet-web-vpsfree` job. The Jicofo
  bridge-count metric occurs only in the new master rules. The
  missing-gauge `unless on(job, instance, project)` is confined to that job.
- The CPU, I/O, load and process alerts that use `and on(instance)`
  have an unscoped `node_boot_time_seconds` gate. The other side selects
  `infra`, `nodes`, or hypervisor CPU metrics before any aggregation.
  Neither Meet instance can satisfy the gate for an existing target because
  the two literal address-and-port instances are distinct, and the Meet job
  has no instance rewrite.
- The unscoped `node_load1{location!="stg"}` in
  `NodeOverallCritLoad` can select an unlabeled Meet series. It is the left
  input of `- on(fqdn) group_left()`; the right side aggregates
  `osctl_container_load1` from existing vpsAdminOS exporters carrying host
  FQDNs. A Meet sample cannot change that aggregate or any existing left
  result. `VpsWarnUninterruptibleProcesses` is the reverse risk,
  joining an existing osctl count to unscoped boot samples on `fqdn`.
  Meet has no configured `fqdn`, `node_fqdn`, `role` or `location`.
  The expected node-exporter boot metric adds no FQDN of its own.
- Generic filesystem division uses PromQL's default full-label matching
  for both operands and retains the Meet job and type on any new warning.
  The critical filesystem numerator excludes `machine_type=vps`.
  Unscoped systemd, EDAC and packet-loss expressions can add separate
  Meet-labelled alerts if those collectors export qualifying series.
  The common ZFS error unions ignore job/type while matching, but include
  `instance` in their keys. The new warning identities have no path to
  inhibit an unrelated alert under the existing source selectors or
  same-instance severity inhibition.

This follow-up used the verified generated target evidence and committed
rule source. The metric bodies and their live producer labels were outside
the offline check.
