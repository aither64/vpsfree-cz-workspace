# Disabled site selections for runtime 14e61cc6

The dated workspace and configuration branches are staged locally for the
lead's two lease pushes. SSH verified the defaults and predecessor feature
heads below. Both worktrees are clean on
`2026-12-11-snajpagent-portal-integration`.

| Repository | SSH default | SSH feature head and lease | Prepared feature head | Prepared tree |
|---|---|---|---|---|
| Workspace | `34ac80c1a0d515b1cdd233ba084b94042f0085a2` | `802be41ac08d3cfff3ab171d563d9dd74091acc6` | `6f5a44af2a1dac8047b8d5cb757249eddc6ea045` | `7de1d588d6e0df46248c5ab57f031c04a32e4cab` |
| Configuration | `efd4ba370002a88d24e87c327f1c9eff8c5b0776` | `ebd10c381bb3d262ec19b0f56addb3eceb95b2da` | `35d2d9282ec53ca8025cbe5543ecd5b4f0344b79` | `690c3122d93c93cb7dce1467daa0c698b4dc452b` |

Both recover under `refs/recovery/2026-12-11-snajpagent-portal-integration/`.
In each repository, the `workspace-` or `configuration-` prefix precedes
`before-14e61cc6-local` and `before-14e61cc6-published` for the
predecessor and `14e61cc6-publication-source` for the prepared head. The
prior site qualification outputs and rollback inputs remain retained.
The workspace tracking-only local master remains at `c1b9d6a418`.

## Complete series

- Workspace uses `c41726095e721024b7f564360699e7163dd85029` for one
  scoped flake update and the two matching native selections. It carries
  the reviewed checker and Ruby test forward byte for byte in
  `6f5a44af2a1dac8047b8d5cb757249eddc6ea045`.
- Configuration carries the reviewed Aitherdev operations guide and
  navigation in `93080f8144a0584108302b3f6c571c71b5346974`, uses the
  generated devWorkspace channel commit
  `84b1a58cfacff0270d7620bff9b3fdf121a6d887`, and carries the reviewed
  disabled machine declaration in `35d2d9282ec53ca8025cbe5543ecd5b4f0344b79`.
  The generated changelog stayed byte for byte as produced by confctl.
- The previous selections are predecessor evidence and recovery refs.
  Each new history contains one effective portal selection. These site
  changes contain no migration or schema conversion. The existing guide
  covers first use, recovery, and separate host and user-profile approvals.

## Selection and checks

- Both graphs select `14e61cc6efe7ec1fb201592fc5ec0ab365fab27f` and
  shared client `2281f31582aebbf5d142e75d20457cee855b3293`. Both retain
  the default Numtide Codex 0.177.3 derivation
  `/nix/store/6xl72hnfwrjs0q8gpsilqxd94i2rb4vh-codex-0.177.3.drv`,
  including the 0177 catalog in the workspace qualification. Workspace
  retains extension `eabf68d87b6a5b966306577697df735627602094` and the
  current Pi inputs and site data. Configuration retains the effective
  Home Manager 26.11 root `3be7d9ff828ecc71ea5f1228ccaa235e59c510a0`.
  Confctl's recursive input metadata lists `c47b2cc6` for Home Manager,
  as on the default rollout. The build plan's source path matches the
  effective 26.11 root.
- Workspace app `#default` evaluates to
  `/nix/store/2dhx8820vghsrd5z52kc7lipb19xzmpw-dev-workspace-0.2.0.drv`
  with expected output
  `/nix/store/z6hkcf1cmsl3qhqrfk66d36g6f48g826-dev-workspace-0.2.0`.
  Its native is the qualified `a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc`.
  The evaluated package uses that binary in its managed-session check and
  marker path. The current schema 6 Team catalog retains Luna 6, Sol 6.2
  and Astra 6.3, the delegated default, and nine native child threads.
  Its digest is `150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a`.
- The Aitherdev-only target evaluates to
  `/nix/store/v6dmvc2qicq4x7mmxq7ga9n9phjw0xn8-nixos-system-aitherdev-26.11.20261211.66c57d8.drv`
  with expected output
  `/nix/store/0b90i3a6rwp5cbv6w39xxbi7sadq875y-nixos-system-aitherdev-26.11.20261211.66c57d8`.
  Its host input carries the runtime's stock native dependency `a7c2d628`.
  The app selects the qualified native through the user-profile package.
  The evaluated host declaration has owner `aither`, UID 1000, runtime
  disabled, and no managed user, worker-unit, or sudo grants.
- The deployment contract and all 6 focused Ruby cases passed (25
  assertions). Graph comparison confirmed follows, unrelated node sharing
  and source identities against both fresh defaults. Nix parsing,
  documentation navigation checks and full diff checks passed.
  Configuration Overcommit passed with width advisories for the generated
  channel message. Exact reconstruction diffs, range comparisons and
  evaluation results are in `/tmp/s5-site-14e61cc6.t6zvs47S`.

This is source and zero-job evaluation evidence. Realization, fresh
installation, profile switching, and service activation remain separate.

[Initiative](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-snajpagent-portal-integration/)
