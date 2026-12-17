# Monitor successor composition

The runtime and ordinary configuration feature are published. The workspace
selection is a rooted private source artifact. The published configuration
feature retains the disabled declaration from its parent. The enabled
fixed-read comparison is private evidence and has no Git history.

| Item | Exact identity |
| --- | --- |
| Runtime feature | `aither64/dev-workspace:2026-12-14-nixpkgs-26-11-upgrade-monitor-forward` at `570ec81be95797eedb480834cf7c8cd70bf5d05a`, tree `6ab36576bea08ee887f764cc5d68e05736c8cde0` |
| Profile-383 workspace base | `f31ae80a507af7a469b3fb1aa14279ea5ee17baf`, deployed source `/nix/store/k21s9w9fv194j21i6dzm63y371qwaalf-source` |
| Private workspace copy | `/home/aither/workspace/ai/.monitor-forward-composition-570ec81b.Gs7gkdOl/workspace` |
| Immutable workspace artifact | `/nix/store/dchk0hrxfayw1q0p6j3kyfxwfpg4kcll-source`, NAR `sha256-93YeYBxx0pD6umUU+y9bL/J6jFHRaJ+uhXznikN+uXw=` |
| Configuration worktree | `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-14-nixpkgs-26-11-upgrade/vpsfree-cz-configuration` |
| Published config base | `66717d39ad19624e9ddb69992641179b56ee9702`, tree `19f9ef52d142943280a1ef4f53914453d1cdb75e` |
| Published config feature | `vpsfreecz/vpsfree-cz-configuration:2026-12-14-nixpkgs-26-11-upgrade-monitor-forward` at `58c08536ea0f5aef0f810841550175d0c804d77b`, tree `08b4237548ded6522e977d9517ae74acd9bbc43a` |
| Private fixed-read base | `81dbecf3b3c20de3c6c8c42f8b857d2452dbcbd2`, tree `f9eb58b1d88d0b502bd278636b5d6b393bb2e342` |
| Private fixed-read comparison | `/home/aither/workspace/ai/.monitor-forward-composition-570ec81b.Gs7gkdOl/configuration-fixed-read-comparison` |

Both candidate locks select `github:aither64/dev-workspace` at
`570ec81be95797eedb480834cf7c8cd70bf5d05a` with runtime NAR
`sha256-zOQd8bKpG6F+DNDPjjJR6bRQG2ZXl/Axl1ZjNCIcmhw=`. The semantic
comparison normalized only the chosen runtime pin in each original lock.
All other nodes, inputs and follows compare exactly. SDK
`2fb88e148acb1eb17ff89f1bdd228a1ccbab6ffb` and extension
`eabf68d87b6a5b966306577697df735627602094` are unchanged. The app keeps
`vpsfreecz/snajpagent/a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc`. The
host keeps `snajpa/snajpagent/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c`.
[Semantic lock proof](composition-lock-proof.json)

## Commands and results

- Exported workspace `f31ae80a` with `git archive --format=tar` and
  compared all 669 relative paths, modes and file hashes with the selected
  store source. Ran `nix flake update vpsfree-dev-workspace/dev-workspace`
  after changing the direct nested URL. Only `flake.nix` and `flake.lock`
  differ. Copied the resulting source to immutable storage and verified
  a registered root. The root is `workspace-artifact-root` beside this
  packet. The existing `b5ef4d6b` checkout, feature ref and manifest entry
  retain their original identity. [Two-file patch](workspace-artifact.patch)
  [File and mode comparison](workspace-inventory.diff)
  [Registered root proof](workspace-artifact-root-proof.txt)
- Registered the configuration worktree on the exact fresh SSH base.
  The first post-checkout hook found the ambient Ruby was missing the
  locked bundle. Replayed the ordinary hook successfully in the pinned
  configuration Nix shell and reconciled the existing registration.
  `confctl inputs channel set --commit dev-workspace devWorkspace`
  with the full runtime SHA produced the single lock commit. The
  pre-commit and commit-message hooks passed. The generated changelog
  retains its ordinary text-width warning. [Manifest delta](config-registration-manifest.diff)
  [Successful hook replay](config-post-checkout-recovery.log)
  [Confctl log and hooks](config-pin.log)
  [Complete generated history](config-pin-history.txt)
  [Configuration diff](config-pin.diff)
- Exported the channel head separately and restored only the exact
  fixed-read site blob `51156020c4b171548b4ac1fa2bf7e8d7aaf9dece`.
  All 459 files and modes compare with the detached fixed-read base,
  except the same approved channel lock delta. Ran
  `bin/check-dev-workspace-deployment --workspace-root A --configuration-root H`
  from the private workspace source with both the clean registered
  checkout and the private fixed-read comparison. Both passed.
  [Fixed-read file comparison](config-fixed-read-inventory.diff)
  [Registered pair check](deployment-check-published-parent.log)
  [Fixed-read pair check](deployment-check-fixed-read-comparison.log)
- Evaluated the site declarations as data. The committed pin retains
  `enable = false` and omits `gatewayTurns`. The private comparison
  has `enable = true`, Team authority, `codex-lb` and
  `gatewayTurns = "read"`. The unchanged runtime host module emits
  the schema-3 declaration. The installed declaration on system
  generation 383 matches those schema, provider, read mode and helper
  properties. [Installed declaration projection](running-fixed-read-schema.json)
- Pushed the channel-only configuration branch over ordinary SSH with
  no tags. Fresh remote inspection confirmed the exact feature SHA,
  unchanged default/HEAD `b80909dee780ee7422fd944006bc4eda15d58024`, and
  unchanged published site parent. The only configuration workflow is
  scheduled/manual **Daily update**. The push run query returned zero.
  Runtime **Check** `49812519994/1` and both required jobs were green
  before publication. [Remote proof](config-remote-after-push.txt)
  [Config push CI query](config-push-ci.json)
  [Runtime required jobs](runtime-check-jobs-at-composition.json)

The configuration range has one generated channel commit, one lock file
and three changed fields. There are no migrations, obsolete revisions or
repeated update streams in the range. No operational documentation change
was needed for this pin. Keep the existing deployment and recovery
instructions in the initiative design record.

A deployable composition still requires a supported committed selection
that includes the enabled fixed-read declaration, with the appropriate
ownership and fresh output verification. The checker establishes pins and
portal identity for both pairs. The separate declaration comparison
establishes the enabled/read difference. No deployment build, transition,
machine claim or operation recovery was performed.

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-nixpkgs-26-11-upgrade/)
