# Jitsi Meet branch verification

The final review covers the complete `vpsfree-cz-configuration` feature branch for session `2026-12-14-review-novmar-pull-requests`. Compare the [request and plan](plan.md), [settled design and acceptance criteria](design.md), and [session state](state.md).

## Review range

- Repository `vpsfreecz/vpsfree-cz-configuration`, target `master`, exact base `5d10674376173165caa9294222ee87679b72b04e`.
- Local feature branch `2026-12-14-review-novmar-pull-requests`, checkout `worktrees/2026-12-14-review-novmar-pull-requests/vpsfree-cz-configuration`. Consolidated head `a7b194e1b88efe3c916228cc70a657ee559a8620`, tree `dc14e19fd7acbc8107d25bf1c27fa981d31164fb`.
- Independent review covered that exact consolidated head. The narrow Advisory correction moved the candidate to `8937bfbb17fcf10b6d05395ad4b21af83323eb40`, tree `439ab4fdd756ab2b56689fa2bc10f4c629e04ac9`. [Independent review](independent-review.md)
- High risk because the change affects production alert recipients, multiple service replicas and public and private DNS. The general, architecture and repetition, scope and proportionality, and risk and compatibility review lanes apply. The lead selects and invokes the independent reviewer once all quick checks are complete.

## Source and final mapping

| PR | Original commits, oldest first | Exact local source import | Final commit |
| --- | --- | --- | --- |
| [#6](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/6) | `ba583bea2f08df8969ab0c4e42afde4bc80c1c06`, `4476f71d220faab98ab291d5cf451b1ac3564c53` | `700ce258f1c2aaf90bf27654d849260bd130edff` | `700ce258f1c2aaf90bf27654d849260bd130edff` |
| [#7](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/7) | `ecdb389f9de50e3bd8894a001897da6419bde384`, `6a5262b05e011f08b84b3020a152a7f51f66ca63` | `db288ad7f74040aef87d960bb8f2115e7bde7b87` | `0d19250c17934e37106f4f91de07cc4a1d9f71d9` |
| [#8](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/8) | `1ac1f153afea9bc226eafda0123140d15b940ab0` | `c46d7960d39f82bb696157d0490408936ecbbf57` | `707ffcc7aba2c24238d37923f080e18b7caebc06` |
| [#9](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/9) | `2b1ee4091ae1478b9e6db02a398456beaff2481b` | `9486330a7d7fe44e1eb5801a20a67cc56abb7fe9` | `8937bfbb17fcf10b6d05395ad4b21af83323eb40` (reviewed as `a7b194e1b88efe3c916228cc70a657ee559a8620`) |

#6 and #7 forked at `0c6b844e404ba957c1d48d892479ad704d2b22f0`. #8 and #9 forked at `31c27b7645cb01ba748e7ffc95749406363e217d`. The source import applied each cumulative diff with `git apply --3way --index` and independently verified each cumulative tree with `git merge-tree --write-tree` using the original merge base. A zero-context diff comparison, ignoring index IDs and hunk offsets, matched every PR's source patch to its import. Author record and date matched the first original commit of each PR. Import head `9486330a7d7fe44e1eb5801a20a67cc56abb7fe9` has tree `6a989298898affc896bdf08c3d6a12e379de4763`. Both source branches' follow-ups are folded into their owning PR imports.

Temporary correction `421eeb96c3a19eb38768daa7de9ea1eda14763d9` adds the missing-gauge alert, exact firing boundaries and qualified systemd documentation. It was folded into #7. Temporary correction `d562a2943288ce5dbec15aaa3b92a056a0f68a96` restricts mail to the approved job and type sets and extends the routing checks and docs. It was folded into #9. The original source follow-ups and the local corrections have no separate commits in the final series. The final commits preserve every source trailer and Marcel Novotny's original author record and date. #7 and #9 identify their local corrections by SHA and credit Jakub Skokan, the author on both temporary commits. Four separate purposes preserve the requested one-to-one mapping. Each commit keeps its tests and reference changes with the associated behavior.

The consolidation retained #6 byte for byte. It replayed the other imports from the #6 commit, applying each explicit correction immediately after its source delta. #8 has the same message, author, date and zone patch as its import, with a new parent. Projected cumulative trees from `git merge-tree` matched the staged and committed trees after each replay. All recreated commits passed the pinned Overcommit hooks, including subject width for the shortened #7 subject. `git diff --exit-code d562a2943288ce5dbec15aaa3b92a056a0f68a96 a7b194e1b88efe3c916228cc70a657ee559a8620` returned success. The common tree is exactly `dc14e19fd7acbc8107d25bf1c27fa981d31164fb`. The branch is clean and has exactly four non-merge descendants of the exact base.

There are no migrations or changes to lockfiles, dependency pins, generated metadata or repeated dependency streams. `flake.nix` registers two project checks. The DNS zones change operational data and advance their SOA serials. The four source imports and local corrections have only been prepared locally in this session.

## Change inventory

| PR | Changed files and purpose |
| --- | --- |
| #6 | `modules/clusterconf/monitor/rules/meet.nix` fixes the web selectors. `flake.nix`, `tests/prometheus/meet-rules.nix` and `tests/prometheus/meet-rules.yml` register and run hold-time tests. |
| #7 | `data/meet.nix` and `modules/clusterconf/monitor/default.nix` define the two master endpoints and scrape job. `modules/clusterconf/monitor/rules/meet.nix` checks exporter failure, an exported zero and a successful Jicofo scrape with the gauge missing. `flake.nix`, `tests/prometheus/infra-monitoring-config.nix`, `tests/prometheus/meet-master-rules.nix` and `tests/prometheus/meet-master-rules.yml` cover actual configuration and rule cases. `docs/services/monitoring.md` records the three signals and the collector dependency. |
| #8 | `configs/internal-dns/zone.vpsfree.cz.` and `configs/public-dns/zone.vpsfree.cz.` contain the accepted direct cutover, legacy name removals and new serials. |
| #9 | `data/monitoring.nix` and `modules/clusterconf/alerter/default.nix` add the dedicated recipient and scoped route. `tests/prometheus/alert-recipients.nix`, `tests/prometheus/alert-recipients-routing.sh`, `tests/prometheus/infra-monitoring-config.nix` and `tests/prometheus/infra-monitoring-routing.sh` check recipient configuration, route ordering, cadence and coverage. `docs/services/monitoring.md` describes scope and rollout. |

The final range changes 17 files. Use `git log --reverse --format=fuller BASE..HEAD` for the whole series and `git diff --find-renames BASE HEAD` for the complete final patch. Review the cumulative diff and each commit's delta.

## Acceptance, compatibility and rollout

- Monitor configuration is owned by this repository. The rendered Prometheus jobs and rule groups on `prg/int.mon1` and `prg/int.mon2` preserve every existing scrape, relabeling, destination and probe module, with two web expression fixes and one new master job and rule group. The monitor-side access to :9100 and :9888 and ingestion of the expected Jicofo gauge still require checking during an approved rollout. The author's host-local evidence cannot establish access from both monitors.
- Alertmanager configuration is owned by this repository. Both `prg/int.alerts1` and `prg/int.alerts2` receive one additional email receiver and route scoped by severity, job and type. Selected-machine and selected-subject routes keep precedence, and unchanged team routing follows the additive mail route. Existing inhibition still applies. The dedicated email may receive generic warnings carrying both labels. The route and cadence tests use inert receivers and verify configuration and selection. Delivery through the relay remains a rollout check.
- Both monitor replicas and both Alertmanager replicas need their corresponding configuration update to settle behavior after a mixed rollout. Restore the retained prior configurations on both affected replicas for rollback. Upstream exporters, credentials and application state stay on their existing contracts.
- The user accepted the one-step private DNS cutover with the cache window described in the [DNS evidence](dns-evidence.md). Both zone views preserve required Meet, authentication, TURN and test entries. Rollback restores the prior data under a higher serial. Staged DNS transition is outside the accepted plan.
- Delivery is a verified feature branch. The lead owns publication and independent review, plus any separately authorized integration, later PR updates and deployment actions.

## Documentation and evidence placement

| Topic | Intended reader and class | Source and verification |
| --- | --- | --- |
| Master scrape, failures and collector coverage | Site operators, configuration reference | `docs/services/monitoring.md`, the existing Monitoring page in `mkdocs.yml`. Rule checks and [advisory operating evidence](monitoring-evidence.md) support the distinctions. |
| Mail scope, precedence, repeats and replica changes | Site operators, configuration reference and reusable operations | Same Monitoring page. Generated policy and inert receiver checks verify scope and route selection. The planned integration and production checks remain separate evidence. |
| DNS cutover and validation of this exact candidate | Lead and reviewers, individual execution evidence | [DNS evidence](dns-evidence.md) and [design](design.md). DNS resource records live in the two repository zones. No reusable procedure or upgrade path changes. |
| Exact source, verification and rollout assumptions | Lead and reviewers, individual execution evidence | This packet and [state](state.md). Project documentation remains usable without the session records. |

## Quick verification

- Source import hooks recovered with bounded `nix develop --no-write-lock-file --max-jobs 2` in the registered checkout. `bundle check` and `git hook run post-checkout -- "$(git rev-parse HEAD)" "$(git rev-parse HEAD)" 1` passed. Pinned tooling was Ruby 3.4.13, Bundler 4.1.1, Overcommit 0.76.0 and Nixfmt 1.5.0. All import pre-commit and commit-msg hooks returned success, with an advisory 60-character subject warning on the provisional #7 import. The provisional #7 correction passed all hooks.
- On the exact provisional #7 correction `421eeb96c3a19eb38768daa7de9ea1eda14763d9`, the pinned `meet-master-prometheus-rules`, `meet-prometheus-rules` and `infra-monitoring-config` checks passed. Prometheus CLI was 3.16.0. [Earlier source projection checks](monitoring-evidence.md) cover the corresponding import trees only.
- The provisional #9 correction `d562a2943288ce5dbec15aaa3b92a056a0f68a96` passed `alert-recipients` and `infra-monitoring-config` with repository pins, Bash syntax, pinned Nixfmt and normal commit hooks.
- On the reviewed commit `a7b194e1b88efe3c916228cc70a657ee559a8620`, `git diff --check 5d10674376173165caa9294222ee87679b72b04e HEAD`, `bash -n` on each changed routing script, and the pinned quick Nix batch below all passed. Four matching check outputs were already present in the store, and the infrastructure rule check ran its three derivations. The branch retains the exact base `flake.lock` with stable nixpkgs `66c57d8321982360dbdfea29dc7815778ae28b97` and confctl `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`. The output paths below identify the checks and are recorded as evidence. Temporary check roots were removed after use.
- BIND zone checks and the serving serial comparison passed and were bound to both DNS blobs at the reviewed head. The zone blobs equal both original #8 and the provisional import. [DNS verification](dns-evidence.md)
- The independent complete rendered configuration comparison passed for both monitors and both Alertmanager replicas on the reviewed head. The scoped local `confctl` builds follow the [design's verification procedure](design.md#verification-and-release). [Rendered configuration verification](isolation-verification.md)

```sh
timeout --kill-after=3s 45s nix build --no-write-lock-file --max-jobs 2 --out-link "$check_roots" \
  .#checks.x86_64-linux.meet-prometheus-rules \
  .#checks.x86_64-linux.meet-master-prometheus-rules \
  .#checks.x86_64-linux.alert-recipients \
  .#checks.x86_64-linux.infra-monitoring-config \
  .#checks.x86_64-linux.infra-monitoring-rules
```

| Quick check | Derivation and output store basenames |
| --- | --- |
| `meet-prometheus-rules` | `4rp9pbn61w6v98mn0fpwb4pc4mp7s3qr-meet-prometheus-rules.drv` → `ar3pf5sbnqr1dlxqi2ningb0gi8hyxwb-meet-prometheus-rules` |
| `meet-master-prometheus-rules` | `fdchf01g0hvr45aq80ch6a02017zbzdl-meet-master-prometheus-rules.drv` → `b6jqdky0hn7qmcvhjflfr6dg57rnba1b-meet-master-prometheus-rules` |
| `alert-recipients` | `dymwf3spvgarrj38s8g2nyz01b1sdikw-alert-recipients.drv` → `vw0rmnb7h7sp7giymgy702img5brpd62-alert-recipients` |
| `infra-monitoring-config` | `z1rw9n6hw07k5pnvp1cjnwq7x2w4fj39-infra-monitoring-config.drv` → `zkg5b3fqwcn9h1zr1yjd31xsr8n6cz6b-infra-monitoring-config` |
| `infra-monitoring-rules` | `h56wlzli7fqpvrh499lrilfsqwzwxq1x-infra-monitoring-rules.drv` → `nh31am42jqhg23z18z0phgcym5yfsqnh-infra-monitoring-rules` |

## Advisory correction after review

The #9 amendment changes only the comment immediately above `meetRecipients` in `data/monitoring.nix`. The comment now refers to the Meet mail route and leaves its job, severity and type matchers in the owning route declaration. Git reported a one-line replacement in the single path. Comparing the complete blob against the reviewed blob with that one exact substitution confirmed byte equality everywhere else.

The amended commit keeps the parent, original author record and date, and byte-identical message and trailers. The branch still has four non-merge descendants of the exact base. The pinned pre-commit and commit-msg hooks passed. `git diff --check` passed against the reviewed head and the base, and the index and checkout are clean. The base lockfile and reviewed DNS files are unchanged.

On the amended head, `timeout --kill-after=3s 45s nix build --no-write-lock-file --max-jobs 2 --out-link "$check_roots" .#checks.x86_64-linux.alert-recipients` passed with the same derivation and output as the reviewed head. The one-line Nix comment changes no evaluated configuration or DNS inputs. The replica and DNS evidence therefore still applies and retains its exact original tested revision. Acceptance of the narrow remediation remains with the lead.

## Host build and publication

The lead accepted the narrow comment correction and verified the final
four-commit history. Operation `c5b62ba9-9be5-4e1b-984c-258c7e6019bc`
ran the pinned local build on exact head `8937bfbb17fcf10b6d05395ad4b21af83323eb40`.
The GPT-6 Luna/low utility reported exit 0 after 95.9 seconds. Confctl
recorded generation `2026-12-14--13-20-08` for all four candidates.

```sh
nix develop --no-write-lock-file --max-jobs 2 -c confctl build --yes \
  --max-jobs 2 'cz.vpsfree/containers/prg/int.{mon1,mon2,alerts1,alerts2}'
```

The registered worktree has each generation's root at
`.confctl/generations/cz.vpsfree:containers:prg:int.<host>/2026-12-14--13-20-08/toplevel`.
All four roots were verified on aitherdev using `nix-store --query --roots`.
The store outputs below remain available for any authorized rollout of this
exact revision. Release them when the candidate is superseded or its deployment
and rollback requirements are resolved.

| Host | Toplevel under `/nix/store` |
|---|---|
| mon1 | `3kvk5r5d2s02zy6b09bvh4xcsvbn0dap-nixos-system-mon1-26.11.20261211.66c57d8` |
| mon2 | `d9dfvw7aklc3d5dfhbp7sbfaq06p4gn6-nixos-system-mon2-26.11.20261211.66c57d8` |
| alerts1 | `qg9x59cmih53nkjgnac949crlm31dk99-nixos-system-alerts1-26.11.20261211.66c57d8` |
| alerts2 | `cv5h1bwn84svvb64hnagki4plj898jfr-nixos-system-alerts2-26.11.20261211.66c57d8` |

The feature ref was published over SSH. A post-push `git ls-remote`
verified feature head `8937bfbb17fcf10b6d05395ad4b21af83323eb40` and
`master` `5d10674376173165caa9294222ee87679b72b04e`. The branch is four
linear commits ahead and awaits explicit integration approval.
