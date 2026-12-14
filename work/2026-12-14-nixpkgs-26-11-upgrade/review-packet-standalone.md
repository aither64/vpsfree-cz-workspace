# Review of standalone workspace toolchain pins

Review these completed candidates in packages D and R of [design.md](design.md)
against the upgrade objective in [plan.md](plan.md).

| Repository and target | Base | Final head and complete commit series |
| --- | --- | --- |
| dev-workspace, master | 200bc3ddca3bc5706d9cbd59d07787a10898f9e6 | 467ad2ada3dda976720d1593e184273a7d6ccf85 nix: update the workspace nixpkgs input to 26.11 |
| security-advisories, 2026-07-13-security-advisory-automation | 5edb29b36cde83750663d6810120209932f192be | 957d1ee3e9fcaacf670ade276a54bae7dbaf836a Update development shell to nixpkgs 26.11 |

Each worktree is under `worktrees/2026-12-14-nixpkgs-26-11-upgrade/<repo>`. Use
`git log --reverse BASE..HEAD` and `git diff BASE..HEAD` for the
complete series and diff. Each branch has one commit containing its input
selector and generated lock. The only stream per repository is the root
stable nixpkgs release, now 26.11 at ff8c1669a92f2e940794464130164ea73ed8c9a6.
There are no repeated streams, superseded approaches, migrations, deployment,
release or prior merge. Both preserve the rest of their dependency graphs.
A source revert restores the prior selector and lock together. Installed
profile recovery is forward-only. Retry the original switch or use a newer
compatible candidate while retaining operation ownership and state. Host
system-generation rollback follows its separate procedure. Neither branch authorizes activation or work against live advice
or personal data.

Both branches passed whitespace, Nix parse, semantic lock comparison
and exact-head locked metadata. The runtime package, native Codex, Pi worker,
host module, default check and example system were evaluated. The example
evaluates to NixOS 26.11 with stateVersion 26.05. Its host-module,
Pi host unit (27 runs, 313 assertions) and package-check-separation checks
built successfully. An existing pkgs.system alias warns at evaluation.
Runtime CI and disposable NixOS VM coverage follow review. The development
shell and Ruby/Bundix/Git derivations evaluated on both Linux architectures.
Native Ruby 3.4.13 passed 399 existing RSpec examples with mocked transports
and RuboCop passed for 31 files. Ordinary Overcommit pre-commit and commit-msg
passed with the frozen bundle.

Current workspace-runtime README, portal and Pi development docs and
security-advisories README/setup still describe the supported commands and
contracts. No change belongs to those pages. Keep the operational attempt
evidence in session records. Risk is high for the runtime's eventual
host/activation/rollback behavior and low for the isolated advisory
development shell. No change to code or retained data/protocol contracts.
Consumers for runtime source are the coordination workspace's explicit
nested override, the extension and the CZ configuration channel. Their
composed graph and exact revisions will be verified separately. Retained
reviewer0 (GPT-6.2 Sol, xhigh) covers general, scope and risk.
