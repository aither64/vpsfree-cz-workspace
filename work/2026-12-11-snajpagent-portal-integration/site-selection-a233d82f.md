# Disabled site selections for runtime a233d82f

Both dated feature checkouts are clean on `2026-12-11-snajpagent-portal-integration` under `worktrees/2026-12-11-snajpagent-portal-integration/`. SSH confirmed the same defaults and exact feature leases before preparation and after the branches were parked. The configuration default advanced from the expected `4790b517` to `c3218b8b`, which includes the default `vpsadminServices` selection `527fb78e`.

| Checkout | SSH master | Prior local head and SSH lease | Prepared head | Prepared tree |
|---|---|---|---|---|
| `workspace` | `9698204d35697f17b13dd38bfe657dcbb9f8c922` | `593ffd6b876526ceeaae845b1ef58dad1aae0133` | `0c2b519b45306da09b3e9b5c2978088defa8b9b2` | `fd4901c2e137f84e92fbb9567005618d3ad938fd` |
| `vpsfree-cz-configuration` | `c3218b8b58cfc93b2990ef3b48fb9f2b2ec9d994` | `704b1aa9e4c658f4fbce65badfef10bb39060e54` | `9c63fc649b46c2605170468ed6ee6ce8d11ee51d` | `f94ba16009874b7261b11cace9b2ab7013e288fc` |

Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, each repository keeps the prior head in `{workspace,configuration}-before-a233d82f-local` and `{workspace,configuration}-before-a233d82f-published` and the new head in `{workspace,configuration}-a233d82f-publication-source`. Earlier refs and registered outputs were preserved, including the prior [site build and rollback](gcroots/site-acceptance-ca0ef3d2.KzdFt7bn/result.md). The lead owns publication of both exact feature heads, using the old SSH values as leases.

## Complete series and migration

| Checkout | Commit | Content |
|---|---|---|
| Workspace | `598d721b67413c6597651522483706a0bbd2d8fb` | Scoped `nix flake update vpsfree-dev-workspace/dev-workspace` with the existing qualified native override and managed revision |
| Workspace | `0c2b519b45306da09b3e9b5c2978088defa8b9b2` | Reviewed deployment checker and tests |
| Configuration | `cd3c011d6ee75617dd0e6d09be348699a4f5d6f5` | Reviewed site declaration and operations guide |
| Configuration | `0c6f9a6d1f54407e64db125e323dd32c21260c0` | Generated `confctl inputs channel set --commit dev-workspace devWorkspace a233d82f70c3eb561d758402917a1e90c2001a81`, with the generated lock and commit message preserved |
| Configuration | `9c63fc649b46c2605170468ed6ee6ce8d11ee51d` | Reviewed disabled host declaration and guide navigation |

Full range diffs reconstructed both final trees. Each stream has one effective portal selection. The checker and tests, Aitherdev host files, `docs/operations/snajpagent-runtime-aitherdev.md`, and MkDocs navigation match the previous tips byte for byte. The guide still points to the selected runtime's `docs/snajpagent-runtime-host.md`. No new user-facing wording or site migration was introduced. The runtime inherits upstream threadless recovery through `15aa4089`, and its assembly retains native migration 0010 and the shared submission migrations in their existing lineage. The resumed cohort decoder reads existing schema 5 evidence alongside schema 4. [Runtime history and recovery documentation](portal-source.md#archive-continuation-assembly-onto-15aa4089)

## Selection evidence

Both locks select published `a233d82f70c3eb561d758402917a1e90c2001a81` on `15aa40893cc33ca51b040e93d43c0306aaf36599` with NAR hash `sha256-hshaRcz8T4SdMvdTEOyXCuF4B1ycyvGI6LnmMfPtGzQ=` and shared `2281f31582aebbf5d142e75d20457cee855b3293`. Semantic comparisons preserved unrelated input identities, follows targets and node sharing. Workspace retains extension `eabf68d8`, Pi 1.5.2, and the default's Team source, with catalog schema 6, `delegated`, nine native child threads and digest `150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a`.

The app's evaluated managed-session marker and test recipe use `a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc`. Aitherdev keeps its stock native lock input `a7c2d628`, effective Home Manager `3be7d9ff` and the disabled declaration for owner `aither` at UID 1000, with no grants, authority, helper sudo policy or worker unit. The app remains selected through the user profile. Both use the same previously attested Codex 0.177.3 derivation and output, `6xl72hnfwrjs0q8gpsilqxd94i2rb4vh-codex-0.177.3.drv` and `0riicvdnsyiz9rv24ghncql5h37m2x7p-codex-0.177.3`. The retained 18-path signature proof covers those inputs. The prior installed and first-hop evidence remains scoped to its exact historical packages.

| Zero-job selection | Derivation | Expected output under `/nix/store` |
|---|---|---|
| Workspace `#default` | `2m12v1f5nya0d3r9l2pg7drzzi3ckh8k-dev-workspace-0.2.0.drv` | `43y9n08knlw3zsz8qxpvdhx8g0j7w50d-dev-workspace-0.2.0` |
| Disabled Aitherdev | `fklb8pw3f3361w840v7h25qhnngkv25i-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `gc0v6f6rylvwhx9b0cd3dn1yq2rvpl7i-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Rollback helper | Existing helper | `5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

The deployment checker passed with six Ruby cases and 25 assertions. Nix parsing, graph and guide checks, full-tree reconstruction and both exact committed zero-job evaluations passed. Configuration Overcommit passed with width advisories on the unamended Confctl message. The two saved portal comparisons have the exact heads and bases. New selections have source and evaluation evidence only. [Check logs and complete comparisons](/tmp/s5-site-a233d82f.4nplJETf/)

[Initiative](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-snajpagent-portal-integration/)

## Final site selection for runtime 367e2279

SSH confirmed runtime `367e2279172d4aca835583ddf150738576c5372c`, tree `6a83a00d1c2c489dabebdb3322aa853cc1081244`, at `refs/heads/2026-12-11-snajpagent-portal-integration-managed` on `git@github.com:aither64/dev-workspace.git`. Both consumers use NAR hash `sha256-RljkOq4ot0k+E676+SjnV53u16WmP3MyYFZtEI8LTi8=`. The fresh defaults and published leases below were verified over SSH. Both named local checkouts are clean on `2026-12-11-snajpagent-portal-integration`. The stage island is clean and detached. The lead owns the two lease pushes. [Runtime provenance](portal-source.md#trial-assembly-with-managed-team-admission)

| Worktree under `worktrees/2026-12-11-snajpagent-portal-integration/` | Fetched default | Old published lease | New head | New tree |
|---|---|---|---|---|
| `workspace` | `9698204d35697f17b13dd38bfe657dcbb9f8c922` | `0c2b519b45306da09b3e9b5c2978088defa8b9b2` | `3339066cdcba99b357b5f7a00d34a25cd2a78df0` | `0304af5d626c824064b493a773a288ee446c6ee6` |
| `vpsfree-cz-configuration` | `c3218b8b58cfc93b2990ef3b48fb9f2b2ec9d994` | `9c63fc649b46c2605170468ed6ee6ce8d11ee51d` | `b181e5a0b98fa99c1cf42049c042163635b4e87b` | `5a76f2865875614889532c0f1ea620f7ee051197` |
| `vpsfree-cz-configuration-aitherdev-trial` | `b181e5a0b98fa99c1cf42049c042163635b4e87b` | Private stages retained | Detached at disabled base | `5a76f2865875614889532c0f1ea620f7ee051197` |

Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the old local and remote tips have separate `{workspace,configuration}-before-367e2279-{local,published}` refs. The new named tips have `{workspace,configuration}-367e2279-publication-source` refs. The exact final heads and bases were captured for both comparisons. The ten stage commits and the disabled stage are retained under `aitherdev-2026-12-15-367e2279-<stage>`, alongside the original `aitherdev-2026-12-15-<stage>` refs. Earlier registered app, host and rollback outputs remain retained. [Private stage map](rollout.md#prepared-source-identities-and-evidence) · [Ref and comparison evidence](/tmp/s5-site-367e2279.fVLQIPqK/park.log)

### Complete final series

- Workspace `573fb517d69259cf8e784e403e528414d266403c` selects the exact portal and existing qualified native using `nix flake update vpsfree-dev-workspace/dev-workspace` after updating the nested URL. `3339066cdcba99b357b5f7a00d34a25cd2a78df0` replays the reviewed deployment checker and tests byte-for-byte.
- Configuration `cd3c011d6ee75617dd0e6d09be348699a4f5d6f5` retains the exact guide and runtime path commit. `197a133ea214bb4e040d610ec2e0dd1788819932` is the single generated `confctl inputs channel set --commit dev-workspace devWorkspace 367e2279172d4aca835583ddf150738576c5372c` commit. Its generated message and lock were preserved. `b181e5a0b98fa99c1cf42049c042163635b4e87b` replays the reviewed disabled host wiring and guide navigation.
- Each private stage reapplies the earlier one-file diff to `cluster/cz.vpsfree/machines/aitherdev/dev-workspace-site.nix` with an identical patch and shares the final base lock byte-for-byte. The existing site guide, Aitherdev configuration, other default inputs and navigation retain their reviewed bytes. The final site series adds no migration. Existing native migration 0010 and shared submission migrations retain their original lineage. No new public prose was written. [Range diffs and reconstructed trees](/tmp/s5-site-367e2279.fVLQIPqK/) · [Runtime migration inventory](portal-source.md#trial-assembly-with-managed-team-admission)

### Evaluation and remaining gates

Semantic graphs preserve unrelated defaults, follows targets and node sharing. Against the previous site tips the runtime node is the only semantic change. Shared `2281f315`, extension `eabf68d8`, app native `a78fe113`, stock host native `a7c2d628`, Home Manager `3be7d9ff`, Pi 1.5.2, and the Team catalog are unchanged. The Team catalog remains schema 6, default `delegated`, nine native child threads and digest `150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a`. Both consumers select the exact previously attested Codex 0.177.3 derivation `6xl72hnfwrjs0q8gpsilqxd94i2rb4vh-codex-0.177.3.drv` and output `0riicvdnsyiz9rv24ghncql5h37m2x7p-codex-0.177.3`. [Graph, navigation and deployment contract](/tmp/s5-site-367e2279.fVLQIPqK/quick.log)

| Evaluated selection | Derivation | Expected output under `/nix/store` |
|---|---|---|
| Workspace `#default` | `4axjgifrvap51v5hzprp7l9v4mqa0qr0-dev-workspace-0.2.0.drv` | `ffp3ry83s8x94k2caszk6qcyl157257m-dev-workspace-0.2.0` |
| Disabled Aitherdev | `8flim1fjq3ccjkg4y9gqb8i1bwgagk1a-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `18az6xhkwq2g0anw0d1lzp7bdrwjpai4-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Rollback helper | Existing helper | `5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

Both clean heads passed complete-range reconstruction, Nix parsing, the deployment checker and its six Ruby cases with 25 assertions. The checker passed on all eleven stage pairs. Offline scoped Nix evaluation reproduced all declaration bytes and UID, helper, sudo, systemd and GRUB settings. The disabled selection emits none of the managed declaration, helper or template. The workspace evaluation used the already retained Pi context with builds and substitutes disabled after IFD-disabled evaluation refused that import. No product output was realized here. [Workspace evaluation](/tmp/s5-site-367e2279.fVLQIPqK/workspace-package.json) · [Disabled evaluation](/tmp/s5-site-367e2279.fVLQIPqK/configuration-target.json) · [Stage verification](/tmp/s5-site-367e2279.fVLQIPqK/stage-verification.log)

The full configuration development shell had a cache miss. The lock generator ran the exact Confctl source `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17` with a retained gem bundle whose `Gemfile.lock` and `gemset.nix` matched byte-for-byte, using the Ruby ABI of that bundle. The ordinary Overcommit hooks used the configuration's exact Ruby 3.4.13 and Nixfmt 1.5.0 with its frozen hook bundle. All hooks passed. The generated commit and fallback write replay retained text-width advisories. Restore the ordinary pinned full configuration shell for eventual generation builds. [Generated update and hooks](/tmp/s5-site-367e2279.fVLQIPqK/configuration-prepare.log) · [Stage hooks](/tmp/s5-site-367e2279.fVLQIPqK/stage-replay.log)

The lead's first-use decision remains valid through the observed December 14 lineage. Refresh it during the approved cut and prove the actual writer and boot fence, profile transition and original recovery route. Final artifacts and rooted generations, lead release for those builds, explicit deployment approval, and each separately scoped write/provider permission remain pending. [Rollout checklist](rollout.md#december-15-decision-and-first-use-evidence)
