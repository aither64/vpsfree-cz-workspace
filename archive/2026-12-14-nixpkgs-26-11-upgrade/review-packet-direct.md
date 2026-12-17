# Review of the first three direct pins

The requested workspace audit and upgrade is recorded in [plan.md](plan.md).
Review this independent batch using the release contract and packages B, C
and S in [design.md](design.md). These are isolated dependency updates.
Later configuration and composed changes will have their own final packet.

| Repository and target | Base | Final head and complete commit series |
| --- | --- | --- |
| blog, main | 87e0667eb542b62a48a6ccedf9c50622698e5354 | c35d6cc90af00b1adce073997cacac5620857499 Move the blog to Nixpkgs 26.11 |
| codex-web, master | aac93d0a3eaaa08b8fde5c9ecb8c051f53d238d2 | 539deca8f9c1aa26132af54ece19fda8974e6441 nix: update nixpkgs to 26.11 |
| vpsfree-sms-gateway, 2026-06-15-vpsadmin-events | af7b3fafb780c849ae03e31712128ecb0749ec0b | af5bba33b031af91c15829b54ec7c70406140267 sms: update nixpkgs to 26.11 |

Each worktree is under `worktrees/2026-12-14-nixpkgs-26-11-upgrade/<repo>`. Use
`git log --reverse BASE..HEAD` and `git diff BASE..HEAD` for the
complete series and diff. Each branch has one commit containing its input
selector and the matching generated lock. The only stream per repository is
root nixpkgs, now stable 26.11 at ff8c1669a92f2e940794464130164ea73ed8c9a6.
There are no repeated update streams, superseded approaches, or migrations.
The heads have not been integrated, released or deployed. Branch gates and
project contracts still apply. Rollback restores the matching selector and
lock. No cross-project interfaces or persistent state changed.

All worktrees passed `git diff --check`, parsing flake.nix, semantic lock
comparison, no-write flake metadata at their exact head, and relevant output
derivation evaluation. Blog validated both Linux site and shell outputs and ran
`nix develop -c bin/check-articles --staged` (125 bundles, including hook).
Codex-web passed `nix flake check --no-build` and built
`checks.x86_64-linux.generic-source`. SMS gateway evaluated both Linux outputs,
passed `nix develop -c go test ./...` with fakes and dry-ran its package build.
The full site, packaged Go/protocol/browser checks and SMS package build follow
review. Feature publication and CI follow workspace policy.

Existing repository README files and blog authoring/deployment guidance still
describe the same entry points with no release-specific instructions. A
version change belongs to each flake and lock. Risk is low for this batch:
isolated reversible build dependencies, with the same supported interfaces
and no activation. Request the general whole-history lane from retained
reviewer0 (GPT-6.2 Sol, xhigh) for readiness.
