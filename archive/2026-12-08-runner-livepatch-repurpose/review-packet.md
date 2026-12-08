# gh-runner5 configuration review packet

Owner: implementer0. Source package is ready for lead acceptance and final review.
Review/deployment coordination and state.md remain lead-owned; live preparation
and activation/recovery instructions are in [rollout.md](rollout.md).

## Exact scope and history

- Repository: `git@github.com:vpsfreecz/vpsadminos-org-configuration.git`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-08-runner-livepatch-repurpose/vpsadminos-org-configuration`.
- Branch: `2026-12-08-runner-livepatch-repurpose` (published over SSH).
- Fresh base: `2ddbd78421772bdf0ae793f64ec609876ba26711` (`origin/master`).
- Final head: `121793fecde95ab4f4a01d36b88558d158f1cebd`.
- Complete series: one commit, `gh-runner5: reserve for Intel livepatch qualification`.
- Only changed file: `cluster/org.vpsadminos/int.gh-runner5/config.nix`, five added lines.
- Complete diff adds an AMD-convention comment, `noDefaultLabels = true`, and
  `extraLabels = [ "intel-kvm" ]`. Name, group, imports, stateVersion, shared
  configuration, pins and workflows are preserved.
- No superseded approaches, follow-up commits, unused compatibility paths,
  migrations, dependency/channel/input updates or generated-artifact streams.
  No migration merge/release/deployment/external-use provenance applies.
- `git diff --check`, complete `origin/master..HEAD` series and final diff passed
  inspection. Worktree clean. `capture-comparison` saved this exact base/head.
- Fresh `git ls-remote` proved feature head equality and master unchanged at base.

## Acceptance and checks

The existing Intel qualification selector requires `intel-kvm`; generic jobs
require `self-hosted`. Removing defaults excludes this runner from general CI.
Adding only a custom label would leave general jobs eligible. Follow the settled
[design](design.md) and [plan/state](state.md); no design deviation.

Commands executed in the feature worktree:

| Command | Result |
| --- | --- |
| `nix develop -c bash -c 'bundle exec overcommit --install && bundle exec overcommit --sign && bundle exec overcommit --sign pre-commit && nixfmt --check cluster/org.vpsadminos/int.gh-runner5/config.nix'` | Passed; hooks installed and signed. |
| `nix develop -c git commit -F /tmp/runner-livepatch-repurpose-commit.txt` | Passed mandatory pre-commit Nixfmt and commit-msg hooks; advisory body-width warnings above 72 columns only, all lines <=80. |
| `git diff --check` | Passed. |
| `nix eval --json .#confctl.buildPlan --apply 'plan: plan."org.vpsadminos/int.gh-runner5"'` | Passed; correct machine key and input paths. |
| `nix eval --json .#confctl.toplevel.m_org_vpsadminos_int_gh_runner5_13d06be3 --apply 'drv: builtins.attrNames drv'` | Passed module/toplevel evaluation; no build. |
| `nix eval --impure --json --file /home/aither/workspace/ai/vpsfree.cz/work/2026-12-08-runner-livepatch-repurpose/eval-runner.nix` | Passed on final committed head; effective options below. |
| `git push -u origin 2026-12-08-runner-livepatch-repurpose` and `git ls-remote origin refs/heads/master refs/heads/2026-12-08-runner-livepatch-repurpose` | Passed; remote feature equals final head, master equals base. |

Final effective values: `enable=true`, name `gh-runner5.int.vpsadminos.org`,
runnerGroup `vpsAdminOS runners`, `noDefaultLabels=true`, extraLabels exactly
`[ "intel-kvm" ]`, `replace=false`, stateVersion `26.05`.
The disposable option projection repeats confctl's exact declared module list;
both produce the same final-head toplevel derivation:
`/nix/store/i46mws43vfd4zkiqj4hd784a7pba9r1a-nixos-system-gh-runner5-26.05.20261205.3c1b4ae.drv`.
Raw results: local `effective-runner.json`; helper `eval-runner.nix` is untracked,
Git-ignored session evidence, not a new test harness. An initial helper used a
path flake without revision metadata and failed; using explicit `git+file://`
fixed it. No repository code, inputs or tests changed for evaluation.

## Source/input and next build

Final source: `/nix/store/dfx8fikcr0bjkcx6l4bf0aynmxhpnrvh-source`,
NAR hash `sha256-mqjL8ZHFZvBWsiSrZ1AHwmzyqQMIFUkO7HeXgCXf+DQ=`.
Complete source/locked input graph is retained locally in `source-inputs.json`
from `nix flake metadata --json --no-write-lock-file` at the final committed head;
the unchanged tracked `flake.lock` owns the durable graph.
Lock SHA256: `5fb4226d400d5803d030636bc95ad1110fc405d4bdace8de41752c814dd46200`.

| Root input / lock node | Exact revision | Source path |
| --- | --- | --- |
| confctl / confctl | d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49 | /nix/store/zh2jpdp1hcllnb761v1n61z2yykdkamq-source |
| nixpkgs / nixpkgs_3 | 3c1b4aef12b6d7161428c0a4caf721a9ebc69277 | /nix/store/1dmnilpl6grwwi8yq449npcpylqpf0jr-source |
| vpsadminos / vpsadminos_2 | 28f31fdb8af68ae522c246f1a333f37f33e94b58 | /nix/store/54lgjrkrf3wganj98mkyws1nw6wjvmc0-source |

Pinned confctl's `buildPlan.inputsInfo` looks up unsuffixed lock node names and
can display older transitive revisions; exact `f.inputs.*.rev/outPath` was used
for this receipt. Effective derivation confirms current nixpkgs 3c1b4ae.
This existing reporting issue is outside this package; no pin/tool edits made.

After final independent review, lead monitors the exact standard build argv
`[ "nix", "develop", "-c", "confctl", "build", "--yes", "org.vpsadminos/int.gh-runner5" ]`
in the feature worktree above. No costly system build was run. No local kernel
build is intended; stop/escalate an unexpected one under verification guidance.
The repository has no AGENTS.md or build mandate beyond its shell/workflow;
this targeted build is needed for the subsequently authorized deployment.

The first monitored attempt (`a7f64c00-7867-4abb-a3dd-21e51d9b6708`)
omitted `--yes` and exited 1 at `Continue? [y/N]` with EOF, before building.
`build.log` records that failure. Pinned confctl `lib/confctl/cli/app.rb:218`
declares the build subcommand's `-y/--yes` switch;
`lib/confctl/cli/command.rb:73` skips confirmation when `opts[:yes]` is true.
The corrected command is `nix develop -c confctl build --yes org.vpsadminos/int.gh-runner5`.
No rerun was performed while preparing this correction; source/reviewed head
and all evaluation evidence remain unchanged.

Confctl prints an exact generation name on successful build. It creates
`.confctl/generations/org.vpsadminos:int.gh-runner5/<GEN>/generation.json` and
links `toplevel`, `auto_rollback`, `nixpkgs.input`, `vpsadminos.input` there.
Registered roots are under
`/nix/var/nix/gcroots/per-user/aither/confctl-d9418290/` with names
`org.vpsadminos:int.gh-runner5-generation-<GEN>-toplevel`, `-auto_rollback`,
`-input.nixpkgs`, `-input.vpsadminos`. Verify actual roots and output paths after
build before relying on them. No build roots were created by this source package.

Set `RUNNER_GENERATION` to that successful exact generation, then the prepared
copy command is `nix develop -c confctl deploy --yes --generation "$RUNNER_GENERATION" --copy-only org.vpsadminos/int.gh-runner5`.
Lead-owned activation uses `nix develop -c confctl deploy --yes --generation "$RUNNER_GENERATION" org.vpsadminos/int.gh-runner5 switch` under machine ownership.
See rollout.md for stopped-service preconditions and one-time registration
replacement. No build/copy/activation, API mutation, machine reservation, merge,
service operation or token read was performed by implementer0.

## Successful build receipt

Corrected monitor `a7f64c00-7867-4abb-a3dd-21e51d9b6709` passed, exit 0,
39 seconds (lead-reported settled result). Exact generation:
`2026-12-08--21-05-56` in the feature worktree above. No second build was run
for this receipt; no copy or activation was performed by implementer0.

Verified `generation.json` and all four existing/resolved generation links:

| Link | Exact output |
| --- | --- |
| toplevel | /nix/store/mdb2iwjzsyrsq1p3g216j1ggp1gacah1-nixos-system-gh-runner5-26.05.20261205.3c1b4ae |
| auto_rollback | /nix/store/qd7nrf1yx0j8b4xgkw395bd8djrdbg61-auto-rollback.rb |
| nixpkgs.input | /nix/store/1dmnilpl6grwwi8yq449npcpylqpf0jr-source |
| vpsadminos.input | /nix/store/54lgjrkrf3wganj98mkyws1nw6wjvmc0-source |

`nix-store --query --roots <output>` passed for each of these four outputs and
reported this session's exact generation link. The four registered root links
under `/nix/var/nix/gcroots/per-user/aither/confctl-d9418290/` are named
`org.vpsadminos:int.gh-runner5-generation-2026-12-08--21-05-56-toplevel`,
`org.vpsadminos:int.gh-runner5-generation-2026-12-08--21-05-56-auto_rollback`,
`org.vpsadminos:int.gh-runner5-generation-2026-12-08--21-05-56-input.nixpkgs`,
and `org.vpsadminos:int.gh-runner5-generation-2026-12-08--21-05-56-input.vpsadminos`.
Each resolves through its generation link to the output in the table.
Store/machine: local aitherdev. Retain all four roots for the lead's copy,
activation, verification and recovery; release condition is completion of those
consumers with no remaining rollback obligation. No root cleanup performed.

`nix-store --query --deriver <toplevel>` equals the final-head `i46m...drv`
recorded above. The built system's `etc/confctl/configuration-info.json` reads
revision `121793fecde95ab4f4a01d36b88558d158f1cebd`, `revisionDirty=false`,
schemaVersion 1. Existing `source-inputs.json` records that same source head;
its complete lock graph equals the unchanged repository lock. Generation
input paths equal the table above and root input revisions already recorded.
Generation `inputs_info` still displays the older transitive node revisions
described above; it is not evidence that the actual build used those revisions.

Exact next copy-only argv, in the feature worktree:
`[ "nix", "develop", "-c", "confctl", "deploy", "--yes", "--generation", "2026-12-08--21-05-56", "--copy-only", "org.vpsadminos/int.gh-runner5" ]`.
Lead owns this copy and later activation. No broader checks were run.

## Local generation retention discharged

After the lead reported verified deployment, remote profile 4 protection,
fresh remote master equality with `121793fecde95ab4f4a01d36b88558d158f1cebd`,
settled effects and released repository/machine claims, implementer0 removed
the no-longer-consumed local build generation with:

```sh
nix develop -c confctl generation rm --local --yes org.vpsadminos/int.gh-runner5 2026-12-08--21-05-56
```

Exit 0: `Removing build generation org.vpsadminos/int.gh-runner5@2026-12-08--21-05-56`.
Confirmed the exact generation directory and all four registered root paths
listed above are absent, including dangling symlinks. Before removal, sibling
`current` pointed exactly to `2026-12-08--21-05-56`; afterward it was verified
to be that same dangling link and only that link was unlinked. Branches,
worktrees, other generations and peer files were preserved. No garbage
collection, store-path deletion, live operation or session lifecycle action
was performed. Historical output/source receipts above remain evidence;
their local build roots are now intentionally released.

## Documentation and review bounds

| Topic | Reader/class | Authoritative path | Evidence |
| --- | --- | --- | --- |
| Routing rationale | Configuration maintainer/reference | Changed source comment | Mirrors AMD runner convention, explains general CI exclusion. |
| Existing cleanup/evidence semantics | Operator/reusable operations | `configs/gh-runner/README.md` (checked, unchanged) | Registration/runtime work cleanup, persistent /ci and evidence recovery remain applicable. |
| This rollout and recovery | Operator/individual execution | [rollout.md](rollout.md) | implementer1 preflight and lead-owned future activation; not yet deployed. |
| Package design/history/checks | Reviewer/session evidence | [design.md](design.md), this packet | Final source and passing checks above. |

No new general product documentation is useful for two existing declarative
options; the nearby comment owns the lasting reason. Repository has no root
README.md/AGENTS.md. Checked flake shell/channels, Overcommit configuration and
custom Nixfmt hook, both AMD runner examples, shared runner service/README and
the sole workflow `.github/workflows/daily-update.yml`. Workflow is scheduled
or manually dispatched on ubuntu-latest; feature push triggers no self-hosted CI.
No new tests, PR, workflow changes or CI dispatch were needed.

Lead selects reviewer0 at saved settings. Configuration routing is bounded and
reversible; deployment/registration recovery warrants risk/compatibility review
alongside general, architecture and scope lanes as selected by lead. Review must
conclude whole-series history, no migrations and no repeated update streams.
Live registration labels/status, new system activation and functional qualification
remain future deployment checks, with limitations stated in rollout.md.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-runner-livepatch-repurpose/).
