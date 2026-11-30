# Configuration channel update evidence

Owner: implementer1. Brief: [design.md](design.md#configuration-channel-update-package).
This record covers the generated configuration pin update; the lead owns
acceptance, independent history assessment, publication and integration decisions.
Status: accepted, independently assessed, published and integrated by the lead
into remote configuration/master at exact final head
`627389bd2dbb2da956ba5331fcb0a3cafea8236a`. No deployment performed.

## Scope and source provenance

- Repository: `git@github.com:vpsfreecz/vpsfree-cz-configuration.git`.
- Branch: `2026-11-30-debian-cloud-init-deploy`.
- Worktree: `worktrees/2026-11-30-debian-cloud-init-deploy/vpsfree-cz-configuration`.
- Exact base: `7093211ef3e708ab4e24c4e4055c376a92d2f342`, freshly fetched
  `origin/master` and independently matched by `git ls-remote origin refs/heads/master`.
- The bare clone's local `master` was `86e19685313270d88e4db30038c056ce4b807abd`;
  the new feature uses the published base above and leaves that local ref alone.
- Source repository: `git@github.com:vpsfreecz/vpsadmin.git`; fresh fetch and
  `ls-remote` confirmed published master
  `31586a347d3d99ef75c0fc980b5a8633058f80c1` before configuration preparation.
- Staging and production move from
  `07b9fca3a5d6e54d38aae96b5db6a520840c8e80` to that published source revision.
  The separate services input must retain
  `991c455b1d515886642e680939fc2a5db8d39e87`.

The complete old-pin-to-new-pin source history, oldest first, is:

1. `32ad6647b679d4aba23d055392031de94ef4a7c3`: test node transfer queue readiness.
2. `e1ec33c7090c4d1cb94c0955f945c41a62604e87`: test local API readiness.
3. `426c87cabd524bb37f37d9f2aa80b1eb35fcd601`: WebUI dependencies.
4. `8df386afd5c32d8c03589fa4bd60f77509780a90`: remove backup cleanup perex.
5. `31586a347d3d99ef75c0fc980b5a8633058f80c1`: cloud-init metadata refresh.

`git merge-base --is-ancestor` passed for the old/new source revisions. The
complete per-commit changed-path inventory contains no migrations or flake
changes, including changes later reverted within this range. The final source
diff spans ten files. Source behavioral review/checks remain in the existing
source review packet; this package adds no source edits.

## Environment and hooks

Read configuration `AGENTS.md`, `README.md`, `flake.nix`, `.overcommit.yml`,
the custom Nixfmt hook and pinned confctl `docs/flake-inputs.md` and generated
commit implementation. The declared configuration shell uses confctl
`d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49` and Ruby 3.4.

Initial `dev-session worktree add ... --base origin/master --no-fetch` created
the branch and checkout at the correct base, but exited 78 from the active
post-checkout Overcommit hook because the fresh checkout had no local gems.
No hooks were bypassed. Repeating the idempotent registration command after
shell preparation succeeded; the initial base remains exact and recorded.

Preparation command: `bash config-channel-prep.sh` using the absolute path in
this session directory. Its immutable script SHA256 is
`e4b5f019bbfec6da4d466c83fa1403a5c2a08886b37400b268474783bc66b11c`.
The lead registered monitor `22d898452cbb49ffa16f0fc17f91b81c` with native
Luna/low, full access/never. Logs: `config-channel-prep.log` and
`config-channel-prep.status`; baseline: `config-lock-baseline.json`. These raw
artifacts are Git-ignored and untracked. The preparation command exited 1 after
51 seconds because its optional `confctl --version` probe returned
`version unknown`. Before that probe, the shell and gems were ready, hooks were
installed, configuration trust was recorded, and executable pre-commit,
commit-msg and post-checkout hooks were verified. The shell used Nix 2.34.9,
Ruby 3.4.12 and packaged confctl
`/nix/store/vcxb3mrqcr4yrglwf9fmv7q6gc2igviz-confctl/bin/confctl`. Only the
shell environment derivation was built, with no machine or kernel build.

Overcommit's bare `--sign` trusts the configuration; the separate
`--sign pre-commit` trusts the inspected custom Nixfmt plugin. The remaining
read/sign command is `bash config-channel-check.sh`, immutable SHA256
`6d6198d5c4577d6e7cd75fb2ab1ade4848cbdfeb1b7b46cb1850e8bca39c12b9`.
Lead monitor `519a63f3098d4af6a08b759e91af3951` owns that fresh command,
logging `config-channel-check.log` and `.status`. It repeated no dependency
installation and passed, exit 0 in nine seconds. All plugin signatures verified;
channel mapping and full-revision input listing matched the brief. Both monitor
commands were joined with no outstanding effects before the update.

## Generated update and verification

Shell preparation passed. Executed in the cached repository `nix develop`
shell, with changelog enabled:

```sh
confctl inputs channel update --commit '{staging,production}' vpsadmin
```

The update passed, exit 0, and produced exactly one generated commit:

`627389bd2dbb2da956ba5331fcb0a3cafea8236a`
`inputs: update vpsadminProduction, vpsadminStaging to 31586a34`

The complete configuration base-to-head series is that single commit, whose
parent is the exact base above. Its only file is `flake.lock`, with six
insertions and six deletions. There are no superseded approaches, follow-up
commits, unused compatibility paths, migrations or repeated update streams.
Both channel selections are consolidated into this single logical update;
no intermediate release, deployed state or supported consumer requires a
separate pin commit. The generated message retains one shared changelog for
the complete five-commit source range without edits or rewrapping.

Pre-commit Nixfmt passed; no Ruby files were applicable to RuboCop. Commit-msg
hooks passed with TextWidth warnings for the generated subject and source-range
line. Keeping that generated message unchanged follows repository/workspace
policy. No hooks were bypassed. Hook installation/signature effects are
accounted for; both direct command sessions (update 39801 and final evaluation
11125) completed and were joined with exit 0, with no outstanding command effects.

Quick verification passed:

- `git diff --check HEAD^`.
- `confctl inputs channel ls '{staging,production}'` in the pinned shell:
  both vpsadmin roles select `31586a34`, with their other roles unchanged.
- `confctl inputs ls --json 'vpsadmin*'`: full target revision for both
  selected inputs, services still at `991c455b1d515886642e680939fc2a5db8d39e87`.
- Parse the committed `HEAD:flake.lock` and baseline as JSON; verify all 67
  nodes and every root mapping, follows edge and attribute are equal after
  excluding only the selected inputs' revision, NAR hash and timestamp fields.
  The exact changed-node set is `vpsadminProduction`, `vpsadminStaging`.
- The base/head lock blobs are respectively
  `d4d49508f4c31c9938bf9f8aa29be7b247205303` and
  `f0b5ba6e41137c55a074a1957fc13284d6d27c5a`. The checkout and index are clean.

| Selected metadata | Before, both inputs | After, both inputs |
| --- | --- | --- |
| Revision | `07b9fca3a5d6e54d38aae96b5db6a520840c8e80` | `31586a347d3d99ef75c0fc980b5a8633058f80c1` |
| NAR hash | `sha256-9t4iMqwFk2kzLZR2PPiUOC75rx/bR72GrSyd1UwxxFk=` | `sha256-1E/B+EZts9yi5fSnfyOQLo29T0DY91STNjw36b63vK4=` |
| lastModified | `1795879897` | `1796035153` |

The complete baseline/committed graphs and direct assertion output are retained
in ignored `config-lock-baseline.json`, `config-lock-committed.json` and
`config-channel-verify.log`; the bounded direct verifier is
`config-channel-verify.py`. Final channel/input output is in
`config-channel-final-inputs.log`.

No machine build, deployment or long/full CI wait is part of this package.

Immediately before running the update, fresh `ls-remote` checks again matched
configuration master `7093211ef3e708ab4e24c4e4055c376a92d2f342` and source master
`31586a347d3d99ef75c0fc980b5a8633058f80c1`; the owned checkout and index were clean.
Full generated-update and hook output is retained in `config-channel-update.log`.
An attempted portal comparison capture encountered another active same-session
dev-session command and changed no comparison. The lead can capture it after
its tracking operation; the exact base/head pair above remains available.

## Documentation and recovery rationale

This is a mechanical source selection update and changes no reusable procedure;
configuration policy explicitly needs no separate documentation commit for a
routine channel update. This session record retains the exact rollout-specific
source range, checks and limitations. No API/schema or persistent format change
is introduced, and updating the pins activates no software or guest operation.
Any later pin rollback uses the existing `channel set --commit` workflow;
software deployment and guest package effects require their separate recovery
procedure. No repeated update stream or transitional migration is intended.

## Review and publication receipt

The lead accepted the package. Reviewer0's independent general/history
assessment found no findings and accepted the mechanical content exemption,
complete history, source range, graph preservation, documentation placement,
no-migration and no-repeated-stream conclusions. Its retained report is
[configuration-review.md](configuration-review.md). The lead then explicitly
released feature publication at the exact reviewed head.

Before pushing, a fresh fetch and direct remote-default check still showed
`7093211ef3e708ab4e24c4e4055c376a92d2f342`; the local feature head was exactly
`627389bd2dbb2da956ba5331fcb0a3cafea8236a`, and the checkout/index were clean.
The SSH push URL was verified as
`git@github.com:vpsfreecz/vpsfree-cz-configuration.git`.

Publication used the pinned shell and ordinary active Git hooks, without
rewriting the head or rerunning passing tests:

```sh
nix develop --command git push origin \
  627389bd2dbb2da956ba5331fcb0a3cafea8236a:refs/heads/2026-11-30-debian-cloud-init-deploy
```

Push command session 85910 completed and was joined with exit 0. Full output is
retained in ignored `config-channel-publish.log`. A fresh subsequent
`git ls-remote` independently proved:

- `refs/heads/2026-11-30-debian-cloud-init-deploy` equals
  `627389bd2dbb2da956ba5331fcb0a3cafea8236a`.
- `refs/heads/master` remains
  `7093211ef3e708ab4e24c4e4055c376a92d2f342`.

The final local head remains exact and the checkout/index remain clean. A
single bounded `gh run list` for that full commit returned `[]`, retained in
`config-channel-workflows.json`. The only repository workflow,
`.github/workflows/daily-update.yml`, has manual/schedule triggers and no push
trigger. No workflow was launched, awaited or canceled by this publication.
No PR, default push, configuration merge, machine build or deployment occurred.
All caller-owned command effects are reconciled; no operation remains running.

Next dependency: explicit user direction to integrate configuration into master,
followed by the lead's ordinary fresh-target, comparison and claim procedure.
The session remains open.

## Approved integration preparation

The lead relayed the user's explicit direction, “Merge configuration into
master”, in response to the concrete reviewed-head question. The lead owns the
repository claim, fresh check, merge, push, remote proof and release.

Fresh config fetch and remote checks still matched base
`7093211ef3e708ab4e24c4e4055c376a92d2f342` and feature
`627389bd2dbb2da956ba5331fcb0a3cafea8236a`, preserving the exact reviewed
single-commit range. Implementer1 prepared this clean detached target at the base:

`worktrees/2026-11-30-debian-cloud-init-deploy/vpsfree-cz-configuration-merge-target`

Its ignored `.gems` symlink reuses the complete task-owned feature bundle;
its ignored `.bundle/config` retains the absolute bundle path. Cached feature
`nix develop` supplied the environment. Target checkout and bundle check passed,
Overcommit install/config/plugin trust passed, and executable post-merge/pre-push
hooks were verified along with pre-commit/commit-msg/post-checkout. The target's
checkout/index are clean, HEAD is detached at the exact base, and the reviewed
head is its descendant. No dependency install, new build, repeated test or source
evaluation was needed. Preparation session 55806 completed and was joined with
exit 0; full output is in ignored `config-target-preparation.log`.

Readiness and ordinary commands were returned promptly to the lead. Implementer1
acquired no claim and performed no master merge or push. The concise integration
receipt follows the lead's verified remote result.

## Integration receipt

The user explicitly approved “Merge configuration into master”. The lead
executed the approved integration in
`git@github.com:vpsfreecz/vpsfree-cz-configuration.git`, target
`refs/heads/master`, under repository claim
`e33e02fc-aedc-4462-be5b-b82ec785418f`.

The lead reports that fresh fetch/direct remote checks confirmed target
`7093211ef3e708ab4e24c4e4055c376a92d2f342`, exact reviewed feature
`627389bd2dbb2da956ba5331fcb0a3cafea8236a`, the clean detached target and
unchanged single-commit, `flake.lock`-only range. The cached pinned Nix environment
ran ordinary `git -C <target> merge --ff-only <head>` with active hooks and no
hook error, followed by the successful SSH push `HEAD:master`. Merge session
5775 and push session 89241 completed and were joined with exit 0.

Fresh remote proof then showed `refs/heads/master` exactly equal to
`627389bd2dbb2da956ba5331fcb0a3cafea8236a`, with a clean target. After reconciling
those command effects, the lead inspected the exact held owner, released the
claim and verified its released state **before** records or CI activity.
This receipt preserves that lead-owned execution evidence without repeating
passing checks, builds or source changes.

Configuration package delivery is complete; capacity is available. The target
and feature branches are retained. No deployment, cleanup or session lifecycle
operation was performed; final session tracking remains with the lead.
