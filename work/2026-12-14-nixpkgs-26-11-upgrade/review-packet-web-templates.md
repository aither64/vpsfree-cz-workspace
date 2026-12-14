# Review of the web and notification-template locks

Review W and N in [design.md](design.md). Only generated flake.lock
changes in each worktree. Check the full exact base-to-head series.

| Repository | Default base | Single final commit |
| --- | --- | --- |
| web | 7fec3e3ccc5a1aa41bad7f06f83d01fa6cd15fe9 | ce2ad89cb6a6cfab88c1a3104454120ad179e46b flake: update the web test platform to NixOS 26.11 |
| vpsfree-notification-templates | fae2038d6dedfb94ebfe22bbc31fc483eca1d640 | 3b2941ee798b1d09dd1e88cb33c16a227960eb70 flake: use NixOS 26.11 for notification template tooling |

Both target master, worktrees `worktrees/2026-12-14-nixpkgs-26-11-upgrade/<repo>`.
W updates the published vpsAdmin parent (a2c7a56f) and nested vpsAdminOS
staging (ecec859f) together in one generated commit. N uses provider
source only for the existing runtime tooling, keeps its exact parent
9fc0648a, and updates only the nested OS to ecec859f. Both follow to
Nixpkgs 26.11 at ff8c1669. Verify expected upstream transitive changes
and semantic follows. There are no repeated streams, obsolete commits,
migrations, deployment or release. Source reversal restores the prior
locks. No change to content or app code, schemas, Composer declarations
or template bytes. Each existing repository developer entry point
still applies. Evidence belongs in session records.

W Nix/whitespace/metadata and both Linux packages/shell evaluations
passed. Quick x86 native validator in PHP 8.5.13 passed. Package build
dry plan bounded. Post-review verify actual native package and VM CI,
subject to exact kernel/ZFS cache preflight. N locked metadata,
semantic graph, native flake check, package and standalone checker
passed (77 templates, 393 files). Output templates match source.
Its existing app wrapper lacks a source store reference under lazy Nix,
so exact source prefetch was needed before the normal app check. No
narrow fallback change to the frozen parent or delivery action. N risk
low, W medium for provider service inputs and a disposable VM test.
Retained reviewer0 covers general and applicable dependency/fixture
contract boundaries via scope, architecture and risk.
