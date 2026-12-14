# Jitsi Meet configuration branch

## Scope and settled source sequence

Prepare the linear `vpsfree-cz-configuration` branch
`2026-12-14-review-novmar-pull-requests` based on master at
`5d10674376173165caa9294222ee87679b72b04e`. The user accepted the one-step
private DNS cutover, including
the cache window described in the [DNS evidence](dns-evidence.md). This
supersedes the staged recommendation in the [advisory review](review.md).
Delivery ends at a verified, published feature branch. Only after separately
approved integration and remote proof should the lead use the user's requested
`Merged as <commit sha>` comment for each landed PR and close it if still open.
Deployment needs separate direction.

**Released source package.** Implementer0 owns the source import, worktree
index, hooks and commits exclusively during this phase. Apply these four PRs
in order using each PR's cumulative diff, folding its own follow-up into the
same commit. Preserve Marcel Novotny's original author identity and author
date from the first source commit of each row. Keep the four upstream changes
identifiable and record each PR number and original SHA(s) in the message or
trailers. The **final range is four commits**, one per PR. Fold the local
corrections into #7 and #9 before final checks and review. In those commit
bodies identify the local additions explicitly and credit the actual local
contributor where applicable. Keep the original PR ranges, the imported
patch checks, the local delta and the four final SHAs in the review record.
This keeps the user’s one-to-one mapping and avoids an intermediate broad
mail route or inaccurate monitoring promise in the published history.

| PR | Original commits in order | Scope of source import |
| --- | --- | --- |
| [#6](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/6) | `ba583bea2f08df8969ab0c4e42afde4bc80c1c06`, `4476f71d220faab98ab291d5cf451b1ac3564c53` | Web selectors and exact hold-time tests |
| [#7](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/7) | `ecdb389f9de50e3bd8894a001897da6419bde384`, `6a5262b05e011f08b84b3020a152a7f51f66ca63` | Master targets, alerts, tests and documentation |
| [#8](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/8) | `1ac1f153afea9bc226eafda0123140d15b940ab0` | Exactly the two zone files in a single change |
| [#9](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/9) | `2b1ee4091ae1478b9e6db02a398456beaff2481b` | Meet mail route and contact, tests and documentation |

Use the repository's Nix environment, active Overcommit hooks and temporary
message files. Apply source changes without an automatic commit so these
requirements hold. Keep the body factual, particularly about retired DNS names
and service availability. Preserve later changes already on master, including
the existing lock and checks. Compare each imported delta with its original
merge-base-to-head diff and record original to new revisions. Only begin
correction edits once the import owner hands off the tree.

**DNS acceptance is settled.** Implementer1 may compare the exact input zones
now and verify the imported result once available. The final diff must keep
the new `meet-nixos` address, private CNAME switch, intended legacy deletions,
current auth/TURN and test names, current bridges and `ping`. Use a serial
newer than both source and observed serving copies. Verify both zone views
with BIND after substituting every private SOA name and inspect the canonical
record diff. Reuse earlier checks only for proven identical inputs and tools.
No DNS work depends on a monitoring decision.

## Settled correction packages

Implementer0 owns the rules and implementer3 owns routing after the four imports.
Their source and test edits can proceed independently. Implementer0 owns the
master paragraph of `docs/services/monitoring.md` first. Implementer3 edits
the recipient paragraph only after that file is released. The lead sequences
the index and commit windows in that order. After both packages are delivered,
implementer0 alone consolidates the unpublished branch with hooks active,
checks the final tree against the pre-consolidation tree and refreshes the map.

### Monitor rules and coverage

Use the existing `meet-master` group in
`modules/clusterconf/monitor/rules/meet.nix`. Add one warning
`MeetJicofoBridgeMetricMissing` with a five-minute hold and hourly repeat.
Use the existing `unless on` idiom from `NewadminBffNotActive`. Compare
successful Jicofo scrapes against the presence of the bridge count.

```promql
(up{job="meet-master",instance=~".+:9888"} == 1)
  unless on(job, instance, project)
  jitsi_jicofo_bridge_selector_bridge_count_operational{job="meet-master"}
```

Port 9888 identifies the Jicofo target in the new paired job. Port 9100
serves node metrics. Retaining the left-hand series preserves the project,
instance, alias and routing labels. A zero-valued gauge is present and
continues to trigger only the two-minute no-bridges warning. A failed
scrape falls to the existing five-minute exporter warning. Keeping the
signals separate avoids reporting a service outage when a metric was renamed.
Document the three signals and qualify systemd coverage on the upstream
collector. The current [exporter evidence](monitoring-evidence.md) confirms
the filesystem collector and the absence of bridge systemd data.

Extend `tests/prometheus/meet-master-rules.yml` in the existing check. Cover
healthy 9888 without the gauge at 4m and 5m, a failed 9888 scrape without
duplicate warnings, healthy 9100 alone, gauge present at zero and above
zero, and a different producer's gauge that cannot mask the missing one.
Pin the existing zero and down checks at their first firing evaluations
(4m for `9 9 0x10`, 5m for `0x10` in the minute fixture). Verify labels and
annotations. Preserve #6's exact web holds and existing JVB rules.

### Mail routing and isolation

In `modules/clusterconf/alerter/default.nix`, retain one additional
`mkMailRoute` with the shared interval children, `continue = true` and
`mkMailReceiver` with resolutions enabled. Use three simultaneous,
fully matched Alertmanager conditions, keeping the recipient isolated from
unrelated exporters that supply their own `type` label.

| Label | Allowed values |
| --- | --- |
| `severity` | `warning`, `critical`, `fatal` |
| `type` | `meet-jvb`, `meet-master`, `meet-web` |
| `job` | `meet-jvbs`, `meet-jvbs-ping`, `meet-master`, `meet-web-vpsfree` |

Use simple alternations in the existing `match_re` field. The job and type
sets describe the current producers. A new job or project needs a deliberate
recipient decision. Generic rules such as low filesystem space qualify when
they retain both Meet labels. An alert name, a prefix or either label alone
cannot opt an alert into email. Retain the email-only contact from #9 outside
the team list and verify it occurs only in the Meet receiver.

Keep the order of exclusive subject routes, exclusive host routes, additive
Meet mail and the existing team routes. A selected subject wins over the
scrape host. A matched exclusive route stops sibling traversal. Otherwise
warnings reach both email receivers, critical and fatal also follow existing
team Telegram and SMS policies, `none` is silent, and missing or unknown
severity uses the existing fallback. The root group key stays alert name
and alias. Common inhibition rules apply before delivery. Reuse the two-minute
mail group interval, configured five-minute repeats (normally the next
six-minute tick), hourly overrides and four-hour default. Describe the scope,
precedence and replica requirement in the existing monitoring policy.

Update `tests/prometheus/alert-recipients-routing.sh`,
`tests/prometheus/infra-monitoring-routing.sh` and the corresponding Nix
checks `alert-recipients.nix` and `infra-monitoring-config.nix`. Use real
job/type pairs for positives, including bridge ping and a generic filesystem
warning. Cover each severity, a missing severity, selected subject/host
precedence, missing job or type, unknown `meet-*` types, suffix lookalikes,
an unrelated job with a valid Meet type, and an unrelated type on a Meet job.
Keep existing non-Meet controls. Assert one additive route, the exact
receiver, and inherited timing and resolution behavior. Include an actual
frequency child in the inert `amtool` cases.

The three existing bridge warnings select `up` or `probe_success` directly.
The two web warnings and two master outage warnings also use simple vector
comparisons. These preserve `job` and `type`, as does the missing-gauge
warning's left-hand `up` vector. The common filesystem ratio matches both
operand label sets and preserves the same pair. The systemd rules would
preserve it if the collector were enabled. Infrastructure-only CPU rules
select other jobs or roles. Generic alerts that drop either label follow
normal routing. These conditions preserve all eight intended dedicated
warnings and the expected generic Meet warnings without changing any shared
expression, inhibition, recipient selection or scrape label.

## Verification and release

**Implementer2 owns the isolated comparison and session evidence.** Baseline
preparation can run during import. Use the same locked inputs for the exact
base and consolidated candidate and compare each replica to its own baseline.
Use actual rendered service configuration or the corresponding production
module values with full inventory. The small test fixtures alone omit hosts.
Keep local extracts outside tracked source. Record commands, exact heads,
counts, hashes, any normalization and the individual expected differences.

- For `prg/int.mon1` and `prg/int.mon2`, require exactly one new 30s
  `meet-master` scrape for `37.205.14.113:9100` and `:9888` with the
  specified labels. Verify the four job/type pairs above against real targets.
  Remove only that addition from the comparison. Require equality of every
  existing ordered scrape, target, relabeling, blackbox module and alerting
  destination. Compare ordered rule groups, allowing only the two literal
  web selector repairs and one new group containing the three master warnings.
  Verify that the new instances do not collide with existing targets.
- For `prg/int.alerts1` and `prg/int.alerts2`, check the one new receiver,
  exact matcher, inherited timing and position. Removing only those two
  additions must recover the full baseline including route order and children,
  receivers, inhibition rules, schedules, templates and global settings.
  Compare generated file contents where store paths vary. Exercise the
  positive and negative cases above with inert transports. Confirm that
  no existing selected-machine or team destination includes the new address.
- Implementer1 records the exact zone diff and BIND evidence. The source and
  correction owners supply the complete file/commit inventory, test results
  and migration conclusion. These changes have no application, schema or
  stored-state migration. DNS cache compatibility remains the accepted risk.

**Quick checks** on the final head include `git diff --check`, the generated
comparison, DNS checks and pinned x86_64-linux Nix checks
`meet-prometheus-rules`, `meet-master-prometheus-rules`,
`alert-recipients`, `infra-monitoring-config` and `infra-monitoring-rules`.
Use the [previous focused checks](monitoring-evidence.md) as a starting point.
Keep all imports, checks and fixes under the normal project hooks. The lead
requests independent review of the full committed range after quick checks.

**Post-review build.** The full set of systems enabling the changed modules is
`cz.vpsfree/containers/prg/int.mon1`, `int.mon2`, `int.alerts1` and
`int.alerts2` under that same Prague path. In the pinned development shell,
confirm precisely that inventory, then have the lead run the single local
build under the workspace watcher procedure.

```sh
confctl ls 'cz.vpsfree/containers/prg/int.{mon1,mon2,alerts1,alerts2}'
confctl build --yes 'cz.vpsfree/containers/prg/int.{mon1,mon2,alerts1,alerts2}'
```

Pinned confctl `a5f0d8aa` matches one quoted extended glob. Its build path
realizes the toplevel and rollback helper and records local generations.
Copy, activation and remote health checks belong to deployment. These four
NixOS containers use `profiles/ct.nix` with `boot.isContainer`. Kernel tooling
such as `perf` and `cpupower` can occur in the closure. Stop an unexpected
local kernel build and investigate. The Telegram and Sachet file paths are
consumed at runtime. The build needs no access to live credentials. DNS
changes are zone data only. The focused BIND checks cover the public primary
source and all private substitutions, including both monitors. Preserve exact
evaluated inputs and output evidence. Before publication verify remote master
ancestry, refresh checks and review as needed after any rebase, and verify
the published feature SHA. The lead retains integration approval and PR actions.

## Compatibility, rollout and recovery

The producers and receivers use existing Prometheus labels, channels and
configuration formats. A mixed pair of monitors can miss new checks on the
older replica. A mixed Alertmanager pair can delay added mail or form new
notification groups. For a separately authorized rollout, check the two
exporter endpoints and gauge from both monitors, verify loaded rules, jobs
and receiver policy on both replica pairs, and confirm email delivery.
Return both replicas of the affected service to their retained previous
configurations to reverse the change. A one-step DNS update can leave old
aliases or cached negative answers for up to the observed hour. Verify
`meet`, `auth.meet` and `turn.meet` in both views, including the monitors'
local copies. A DNS rollback restores the old records under a newer serial.
