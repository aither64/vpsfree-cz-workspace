# Review of the Terraform provider 26.11 port

Review T and G3 in [design.md](design.md). Worktree
`worktrees/2026-12-14-nixpkgs-26-11-upgrade/terraform-provider-vpsadmin`, target master.
Exact base 94cd1790b98272e68128ade64237bdf740bad684. Complete branch
series in order:

- aef7c5bee8466942afff47b2e88ccbeaa583c1e8 nix: preserve the Intel Mac package set
- c110624a211fec2d112e4155a6a15b23522c17ce flake: vpsadmin c45b205fc -> a2c7a56fd
- d6e8bb8d1063f627d717888dde3be0eed1c5e868 ci: refresh the guarded vpsAdmin updater
- e4c360fb1ff02d6b2e6109ef412114fbf7ae041e nix: preserve the qualified OS during parent refreshes

Inspect base to e4c360f in full. One platform compatibility input,
one generated provider lock update, one CI tool update, and the scoped
explicit nested OS selector required by parent-update automation. The
middle provider lock keeps the isolated generated commit required by
the project; the last commit fixes selector durability, changes only
OS original selector metadata in the lock, preserves all locked source
identities. No superseded pin commits, releases, prior deployments,
migrations, provider API/state schema or Go source changes. The four
paths are flake.nix, flake.lock, README.md, .github/workflows/update-vpsadmin-flake.yml.

Final graph selects vpsAdmin a2c7a56f, exact OS ecec859f, and Linux and Apple Silicon
Nixpkgs 26.11 ff8c1669. Intel Mac alone uses 9338f65d on the last
supported 26.05 Darwin branch. Native macOS builds were not run.
Previous default parent alone resets nested OS to d1ef52fb; that commit
diverges from ecec859f, so the final strict guard rejects it.
The new exact child selector preserves the graph across parent updates,
while the parent remains a moving default input. README explains
retirement once upstream selects a compatible OS. Exact-source offline
parent refresh preserves lock bytes and passes the real strict guard.
The actual helper rejects moving-ref cached metadata as freshness
requires, and succeeds for equal with the exact current parent in
a disposable copy. No publishing workflow was dispatched.
Confctl goes to a5f0d8aa2 (26.11 tool), with its strict final guard.
Action import versions were verified, with Ubuntu moving to installer
v32.1.1. Review whether any other workflow behavior changes.

Quick checks passed: Nix parse/diff, semantic lock and effective
derivations for all four platforms, native runner workflows metadata,
actionlint/ShellCheck, shell syntax and guard checks. Both mocked Go
unit targets passed on d6e8bb8 using 1.26.12 (no live API env).
The trailing shell assertion had a quoting error after the tests,
and was independently verified on the same clean head/digest.
The final selectors and docs do not change Go sources or native
toolchains. Provider .drv path differs with the whole-tree source
while helper/runner/shell, relevant derivation inputs, build commands
and vendor content hash remain equivalent. Build final provider,
helper and check the integration fixture against exact cached kernel
artifacts after review. Project README owns contributor platform
and updater behavior. Source reversal reverts the matched pins and
guard. Risk medium given the multi-project fixture and CI consumer
contract. Review general, architecture, scope and risk.

## Review disposition

No blocking or important findings. The advice to state the override's
equal-or-descendant retirement criterion was resolved in an amend of
the unpublished last commit to b7a363509eae37f221cce64cc97664fb54c587a8.
Only README changed. Lead accepted the narrow correction. Its final
exact range contains the same first three commits and new last commit.
Kernel/ZFS identity preflight passed against the actual workflows fixture.
