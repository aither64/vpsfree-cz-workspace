# gh-runner5 review packet and operator notes

Implementation owner: implementer0. Design: [design.md](design.md). Scope and
approval: [plan.md](plan.md), [state.md](state.md). User requested generic
gh-runner5 on VPS 31016, IPv4 172.16.4.41, internal DNS, then clarified vpsFree
monitoring inventory and placement on node1.stg. User owns deployment; lead has
explicit approval to merge both repositories to master after quick verification.

## Exact submitted ranges

Branch in both repositories: `2026-12-06-github-runner-configuration`.
Worktrees are beneath
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-06-github-runner-configuration/`.

| Repository / SSH origin | Base | Final head (complete one-commit series) |
| --- | --- | --- |
| `vpsadminos-org-configuration`, `git@github.com:vpsfreecz/vpsadminos-org-configuration.git` | `99f19510bd01eb2e139f330c48b7ec81bba51294` | `6b94c05a5dfd9aa26f464d9a2a3b93c457906cbc` — `cluster: add gh-runner5` |
| `vpsfree-cz-configuration`, `git@github.com:vpsfreecz/vpsfree-cz-configuration.git` | `d77c8c6d665a5a822e352e4f382e428f33f88614` | `bd2ddc98cc6062386b37f3b5dcc2e3684b72540e` — `cluster: add gh-runner5 monitoring and internal DNS` |

Both feature heads are pushed over SSH; fresh `git ls-remote origin
refs/heads/2026-12-06-github-runner-configuration` returned exactly the listed
head in each repository. Working trees and indexes are clean. Fresh fetch found
no upstream advancement after branch creation, so no rebase was needed.

The final diffs are the complete `git diff BASE HEAD` in the matching worktree;
no omitted commits. Inventory:

- Org: new `cluster/org.vpsadminos/int.gh-runner5/config.nix` (20 lines) and
  `module.nix` (26 lines), plus one generated discovery import in
  `cluster/cluster.nix`: 47 insertions total. Runner3 template differs only in
  runner identity and IP; default labels remain enabled, with no AMD restriction.
- vpsFree: `cluster/org.vpsadminos/cluster.nix` adds one unmanaged NixOS
  node-exporter host, VPS 31016, without tags (21 lines);
  `data/vpsadmin/containers.nix` adds one node1.stg mapping (9 lines);
  `configs/internal-dns/zone.vpsadminos.org.` adds its A record and changes SOA
  serial from 2026081001 to 2026120601. Total: 32 insertions, 1 deletion.

History conclusion for independent assessment: no superseded approaches or
follow-up commits, no obsolete compatibility paths, **no migrations** (therefore
no merged/released/deployed/externally consumed migration versions). No input,
dependency, channel or lock changes and no repeated update streams. Discovery
was generated once by `confctl rediscover`. One logical commit per repository
keeps runner configuration separate from coupled DNS/monitoring metadata.

## Verification

Checks used each repository's declared Nix shell. No full build, deployment,
integration test, runner job, live host access or secret-value read occurred.

- `git diff --check`: passed in both repositories.
- `nixfmt --check`: passed for the three org Nix files and the two vpsFree Nix
  files; mandatory Overcommit Nixfmt also passed on both commits. Commit-message
  hooks passed; vpsFree TextWidth warned about a body line over its preferred 72
  columns (all lines remain within the workspace's 80-column limit).
- `confctl rediscover`: generated exactly one new module import. Targeted
  `confctl ls org.vpsadminos/int.gh-runner5` passed and identified NixOS/FQDN.
  The first inventory attempt ran before new files were staged; staging them
  resolved Git-flake visibility, and the unchanged retry passed.
- `sed 's/@fqdn@/ns1.int.prg.vpsfree.cz/g'
  configs/internal-dns/zone.vpsadminos.org. | named-checkzone vpsadminos.org
  /dev/stdin`: passed, loaded serial 2026120601, `OK`. Substitution matches the
  owning internal-DNS module's `replaceVars` convention.
- Watcher-owned command, launched once from the vpsFree worktree:
  `nix develop -c nix eval --impure --json --file
  /home/aither/workspace/ai/vpsfree.cz/work/2026-12-06-github-runner-configuration/consumer-eval.nix`.
  Exit 0 after about 67.7 seconds. Selected package
  `/nix/store/da9kq3ppbl8nzdnwgx92qy0mm6s0wr64-dev-workspace-0.2.0`, catalog
  SHA256 `21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f`,
  verification watcher gpt-6-luna/low, full access; no operation remains running.
  Disposable expression and results: [consumer-eval.nix](consumer-eval.nix),
  [consumer-eval.json](consumer-eval.json), [consumer-eval.log](consumer-eval.log).
  JSON stdout includes the normal Nix shell banner before its JSON object.

Consumer evidence checks actual imported monitor/alerter modules using real
evaluated metadata, following the existing infra-monitoring test's injection
pattern. In mon1 and mon2 the infra target count changes 51 → 52; exactly one
target is `gh-runner5.int.vpsadminos.org:9100`, labeled `machine_type = vps`.
All other infra targets compare equal. Both alerters generate exactly one new
inhibition rule targeting runner5, sourced from node1.stg.vpsfree.cz and matching
`NodeDownCritical|NodeDownFatal|HypervisorBooting`. Real toplevel derivation
evaluation also passed for the runner and both alerters, without building:

| Consumer | Derivation |
| --- | --- |
| gh-runner5 | `/nix/store/290z5zrakkhf54r64cfs2mrn37k7zswp-nixos-system-gh-runner5-26.05.20261204.64ac961.drv` |
| alerts1 | `/nix/store/xpma4bn3sdjdy5a4wk2hkvnbrzr9mpzx-nixos-system-alerts1-26.05.20261204.64ac961.drv` |
| alerts2 | `/nix/store/g6yy29f21y0gghn274w9zrl05yhr5rs8-nixos-system-alerts2-26.05.20261204.64ac961.drv` |

Unchanged lock SHA256: org
`c8074e62e902039e4279a6c02a605488a52c14b70c45f9de7ce53912c6eb8d37`;
vpsFree `5900b1d4191ee62dfdd2a3b52b19d74bb2d73e6eaa967deb852411324d57cb83`.
Both repositories expose only scheduled/manual daily-update workflows, so branch
pushes do not trigger CI. No workflow dispatched or PR created.

Environment recovery: initial vpsFree worktree checkout hook lacked locked gems
in ambient shell. Repository Nix shell supplied them; hooks were installed and
configuration/plugin signatures verified before committing. Manifest registration
already existed after the original command, so no duplicate registration needed.

## Operator handoff: VPS 31016

Provision NixOS with SSH access at 172.16.4.41 on node1.stg, and make `/dev/kvm`
available for jobs. These prerequisites and the live runtime remain unverified.
Use the org repository's `org.vpsadminos/int.gh-runner5` target for the system.
The vpsFree counterpart is deliberately unmanaged, for monitoring only.

Upload **one static runner secret** inside this VPS:

- Destination `/private/gh-runner/token.txt`, owner `root:root`, mode `0600`;
  `/private/gh-runner` owner `root:root`, mode `0700`. Create the parent before
  upload. File contents: exactly the token, no trailing newline. Do not copy
  another host's registration/state.
- Prefer a fine-grained PAT for organization `vpsfreecz`, with read/write access
  to organization self-hosted runners. A classic PAT with `admin:org` also works.
  A runner registration token is accepted but expires in one hour, so future
  configuration changes can fail. The unchanged `tokenType = auto` detects
  PAT prefixes and uses `--pat`; otherwise it uses `--token`.
- Source: org locked nixpkgs revision
  `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`,
  `nixos/modules/services/continuous-integration/github-runner/options.nix:62`
  and `service.nix:126,237`. The pre-start copy runs as root before configuring
  as `github-runner:github-runner`; root-only ownership is sufficient and keeps
  the original token hidden from the service. No credential value was inspected.

No cache private key belongs on this runner. `nix-serve` in org metadata does not
enable the cache signing service. `VPSADMINOS_CACHE_SSH_KEY` is a GitHub Actions
secret supplied to jobs, not an additional static runner upload.

Apply internal DNS on its name servers before relying on the FQDN. Monitoring
requires user deployment of `cz.vpsfree/containers/prg/int.mon{1,2}` and
`cz.vpsfree/containers/prg/int.alerts{1,2}`. Verify
`github-runner-runner.service`, its journal and the new GitHub runner registration
in group `vpsAdminOS runners`. Source checks cannot establish runtime usability.
For rollback, drain jobs before restoring a prior system generation. If removing
an applied DNS record, publish a serial higher than 2026120601.

## Review boundaries and documentation

Suggested risk: high for host configuration and secret/bootstrap instructions;
bounded additive implementation with no shared runner behavior change. Applicable
lanes: general, architecture/repetition, scope/proportionality, risk/compatibility.
Eligible retained reviewer: reviewer0, saved gpt-6.1-sol/xhigh; lead owns invocation.
Request explicit whole-history/no-migration/update-stream conclusions.

Non-goals: deployment, secret writes, public/reverse DNS, new tests/frameworks,
full builds, input changes, runner3/4 monitoring cleanup, shared-module changes.
Keep generic runner defaults; runner4's AMD/livepatch labels are intentionally
excluded. No compatibility or persisted-state transition is introduced.

| Topic → reader/class | Authoritative home → evidence |
| --- | --- |
| Runner behavior → maintainer/reference | Org `configs/gh-runner.nix`, pinned NixOS runner module and neighboring runner3; reused unchanged; configured imports and derivation evaluation pass |
| Monitoring identity/inhibition → maintainer/reference | vpsFree `cluster/org.vpsadminos/cluster.nix`, `data/vpsadmin/containers.nix`, existing monitor/alerter modules; real consumer evaluation passes |
| One-host bootstrap, secrets and rollback → operator/individual execution | This packet; no operation executed; user owns runtime checks |

No permanent project documentation edit was useful for this additive host. Shared
behavior/runbooks remain accurate; one-host execution notes belong here. No docs
were moved or supported recovery paths removed.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-06-github-runner-configuration/

## Prepared merge targets (lead only)

Prepared outside claims: clean detached targets at the listed bases, with the
normal common-directory Overcommit hooks active and locked gem dependencies
available. Config and pre-commit plugin trust verified in both targets. No merges
or repository claims executed by implementer0. Source both environment files only
in dedicated subshells; they contain a whitelist of non-secret tooling variables
(PATH, Ruby/Bundler locations and certificate paths), not a full environment dump.

After independent acceptance, lead owns one short repository claim at a time.
Within each held claim, freshly check feature head, target cleanliness and remote
master against the corresponding base before using the following commands. If
the target moved or hooks need repair, stop and release before repair. Inspect
post-merge hook output before push; Git may report success despite a hook failure.

Org target:

```bash
(
  set -euo pipefail
  source /home/aither/workspace/ai/vpsfree.cz/work/2026-12-06-github-runner-configuration/merge-org.env
  cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-06-github-runner-configuration/merge-vpsadminos-org-configuration
  git merge --ff-only 6b94c05a5dfd9aa26f464d9a2a3b93c457906cbc
)
```

In a separate call, after verifying merge/hook success:

```bash
(
  set -euo pipefail
  source /home/aither/workspace/ai/vpsfree.cz/work/2026-12-06-github-runner-configuration/merge-org.env
  cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-06-github-runner-configuration/merge-vpsadminos-org-configuration
  git push origin HEAD:refs/heads/master
  git ls-remote origin refs/heads/master
)
```

vpsFree target:

```bash
(
  set -euo pipefail
  source /home/aither/workspace/ai/vpsfree.cz/work/2026-12-06-github-runner-configuration/merge-site.env
  cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-06-github-runner-configuration/merge-vpsfree-cz-configuration
  git merge --ff-only bd2ddc98cc6062386b37f3b5dcc2e3684b72540e
)
```

In a separate call, after verifying merge/hook success:

```bash
(
  set -euo pipefail
  source /home/aither/workspace/ai/vpsfree.cz/work/2026-12-06-github-runner-configuration/merge-site.env
  cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-06-github-runner-configuration/merge-vpsfree-cz-configuration
  git push origin HEAD:refs/heads/master
  git ls-remote origin refs/heads/master
)
```

Expected remote master after push is the exact feature head in its command.
Release each claim after remote verification, before records or other work. The
environment files and detached targets remain available; no cleanup or lifecycle
action is requested or performed.

## Committed fresh-host repair for immediate review

New org-only range: base `6b94c05a5dfd9aa26f464d9a2a3b93c457906cbc`
(already merged) → head `bb4927effc203991822e6672238f004ccddae578`, one commit
`gh-runner: fix startup on a fresh host`. Two files, 4 insertions/2 deletions:
`configs/gh-runner.nix` adds `+` only to the first immutable cgroup guard command
and a two-line bootstrap explanation; runner5 `config.nix` sets stateVersion26.05.
Exact diff: `git diff 6b94c05 bb4927e` in the org worktree. No obsolete unmerged
history, migrations, pin/lock changes or repeated update streams. Prior deployed
history remains intact. vpsFree source is unchanged.

User explicitly requested version26.05 and immediate repair merge; later user
authorized deployment of this correction on gh-runner5. Lead owns activation.
Scope/security rationale and recovery are in the design repair addendum;
[live-verification.md](live-verification.md) proves the missing cached-token
namespace failure. Only the trusted read-only guard gains the per-command stock
bootstrap exception; the guard remains first, before cleanup, and does not execute
workspace content. No remote workaround or state/token creation was attempted.

Quick checks passed: diff whitespace, Nixfmt on both files, `bash -n` existing
guard, Overcommit Nixfmt/commit hooks. Commit TextWidth gave a preferred72-column
warning only; max80 remains satisfied. Focused `nix eval --impure --json --file
.../repair-eval.nix` evaluates locked NixOS runner module plus actual shared runner
configuration and runner host values against the clean accepted baseline.
Assertions passed: first guard `+`, second stock unconfigure `+`, later
configure/setup/listener unprivileged, both InaccessiblePaths retained, static
github-runner User/Group, all other serviceConfig fields and remaining prestart
commands exactly equal baseline. Runner5 state26.05; runners1–4 states24.11;
runner4 amd-livepatch/defaultlabels-off and runner5 generic labels unchanged.
The disposable expression initially assumed local flake `.rev` metadata and
expanded `%S` in raw settings; correcting those expression assumptions resolved
both check setup failures without any extra source change. No full build or
integration test was used for this review. A deployment build is authorized only
after independent review; runtime repair success remains unverified.

Existing detached org target remains clean at exact base6b94c05; `merge-org.env`
and verified hook/dependency setup remain applicable. Lead's ff-merge command
uses new head `bb4927effc203991822e6672238f004ccddae578` in the same target.

## Final review and integration receipt

Independent final reviewer0 (retained gpt-6.1-sol/xhigh, read-only) completed
all four lanes on the exact ranges above. No findings. Explicit whole-history
conclusion: no obsolete/superseded history, no migrations, no repeated update
streams or consolidation needed. Documentation placement/preservation and token
bootstrap instructions accepted. No checks were repeated by the reviewer.

User integration approval: "merge it when done, just quick verification".
Lead freshly checked exact feature heads, complete series/diffs, clean prepared
targets and remote master at each recorded base, then fast-forwarded with hooks
intact and pushed over SSH. Fresh remote proof after each successful push:

- `git@github.com:vpsfreecz/vpsadminos-org-configuration.git`,
  `refs/heads/master = 6b94c05a5dfd9aa26f464d9a2a3b93c457906cbc`.
- `git@github.com:vpsfreecz/vpsfree-cz-configuration.git`,
  `refs/heads/master = bd2ddc98cc6062386b37f3b5dcc2e3684b72540e`.

Org claim `ed7c8e8d-8030-43d2-8e15-03f2f4133a51` and final site claim
`ed7c8e8d-8030-43d2-8e15-03f2f4133a53` were each released immediately after
remote proof, and authoritative status verified `released`. An earlier site
claim `ed7c8e8d-8030-43d2-8e15-03f2f4133a52` was released without mutation
when it became held during the org integration; the fresh final site claim
preserved sequential integration ownership. No machine claims, deployment,
secret writes or lifecycle actions occurred. Runtime remains user-owned and
unverified as described above; branches and session remain open.
