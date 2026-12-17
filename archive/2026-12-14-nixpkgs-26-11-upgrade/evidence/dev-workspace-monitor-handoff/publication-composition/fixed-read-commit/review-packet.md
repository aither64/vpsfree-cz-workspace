# Aitherdev fixed-read configuration review

The registered configuration checkout is clean on branch
`2026-12-14-nixpkgs-26-11-upgrade-monitor-forward`.

| Revision | Identity |
| --- | --- |
| Published series base | `66717d39ad19624e9ddb69992641179b56ee9702` |
| Published pin and local parent | `58c08536ea0f5aef0f810841550175d0c804d77b` |
| Local fixed-read head | `b58f15f1b7ea958ffaa9acd129821392be5e3bef` |
| Local tree | `b5ac307f4dbfafbf7e0be63694f848d19c8acdf0` |
| Detached fixed-read reference | `81dbecf3b3c20de3c6c8c42f8b857d2452dbcbd2` |
| Exact shared site blob | `51156020c4b171548b4ac1fa2bf7e8d7aaf9dece` |

Worktree
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-14-nixpkgs-26-11-upgrade/vpsfree-cz-configuration`.

The new commit changes only
`cluster/cz.vpsfree/machines/aitherdev/dev-workspace-site.nix`.
It enables the Snajpagent runtime and selects `gatewayTurns = "read"`.
The site blob is byte-identical to the detached fixed-read reference.
The evaluated declaration differs from the published parent only in the
enable flag and gateway-turn mode. Team authority and the rest of the site
configuration are preserved. The published `flake.lock` is byte-identical
to the new head's lock and selects generic runtime `570ec81b`.

[Complete two-commit history](full-series.txt) ·
[Complete two-commit diff](full-series.patch) · [Site-only diff](committed-site.diff)

- The pinned shell passed `bundle check`, `nix-instantiate --parse`,
  `nixfmt --check` and the site evaluation. The pinned runtime's
  `nix/snajpagent-runtime-host-eval.nix` passed with local builds and
  substitution disabled. Its fixture covers schema 3 and read mode.
  [Quick check log](quick.log)
- The rooted private workspace
  `/nix/store/dchk0hrxfayw1q0p6j3kyfxwfpg4kcll-source` passed
  `check-dev-workspace-deployment` against the configuration checkout
  before and after the commit. The final invocation used the clean
  committed checkout. [Committed composition check](committed-composition-check.log)
- Ordinary pinned-shell pre-commit and commit-message hooks passed.
  The committed site diff matches the released reference patch and the
  full series passes `git diff --check`. The final SSH readback shows the
  feature still at `58c08536` and master at `b80909de`.
  [Hook log](commit.log) · [Remote readback](remote-readback.txt)

The published channel commit and the separate declaration commit have
distinct purposes. There are no migrations, schema edits, superseded
fixups or repeated pin updates. Operational context remains in the
existing initiative design. The code check reports compatibility of the
workspace/configuration inputs and declaration. Host output, activation
and live recovery remain outside these checks.

The config affects host behavior and the gateway privilege boundary.
The lead owns independent review and any subsequent publication decision.
Aitherdev remains fenced by the peer claim. The checkout has no attempted
deployment, host build, machine claim or live operation access.

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-nixpkgs-26-11-upgrade/)
